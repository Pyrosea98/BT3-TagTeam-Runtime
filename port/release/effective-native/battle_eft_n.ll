; ModuleID = '/src/port/build/gen/src/src/battle/eft_n.c'
source_filename = "/src/port/build/gen/src/src/battle/eft_n.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftNScr = type { i32, i32, i32, i32 }
%struct.EftAuraDataPart = type { i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftNTexEntry = type { i64, i64 }
%struct.EftAuraArg = type { i32, i32 }
%struct.EftVec = type { float, float, float, float }
%struct.EftBolt = type { i32, i32, i32, i32, i32, i32, i32, float, float, [12 x i8], %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.EftBoltFlash = type { i32, i32, i32, i32, i32, float, float, float, float, float, float, float, %struct.Vec4, %struct.Vec4, float, float, float, float, %struct.Vec4 }
%struct.EftBoltPair = type { i32, i32, float, float, float }

@gEftAuraPrm = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gEftAuraPool = external local_unnamed_addr global i32, align 4
@gEftAuraCfg = external local_unnamed_addr global i32, align 4
@gBattleProf = external global [0 x i8], align 1
@gOtCur = external local_unnamed_addr global i32, align 4
@gEftAuraTaskList = external local_unnamed_addr global i32, align 4
@gEftAuraTaskClass = external global [0 x i32], align 4
@gEftBoltPool = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@switch.table.EftAura_SetType = private unnamed_addr constant [3 x i32] [i32 0, i32 2, i32 3], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @EftAura_GetNodeFade(i32 %0, ptr noundef %1, ptr noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !482 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !502
    #dbg_assign(i1 poison, !491, !DIExpression(), !502, ptr %5, !DIExpression(), !503)
    #dbg_value(i32 poison, !487, !DIExpression(), !503)
    #dbg_value(ptr %1, !488, !DIExpression(), !503)
    #dbg_value(ptr %2, !489, !DIExpression(), !503)
    #dbg_value(float %3, !490, !DIExpression(), !503)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !504
    #dbg_value(float 1.000000e+00, !494, !DIExpression(), !503)
    #dbg_value(float -1.000000e+00, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(i64 0, !496, !DIExpression(), !503)
    #dbg_value(float 0.000000e+00, !493, !DIExpression(), !503)
    #dbg_value(float -1.000000e+00, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef %2) #12, !dbg !505
  %6 = call float @Vec3_LengthSq(ptr noundef nonnull %5) #12, !dbg !506
    #dbg_value(float -1.000000e+00, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(i64 1, !496, !DIExpression(), !503)
    #dbg_value(float %6, !493, !DIExpression(), !503)
    #dbg_value(float %6, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float -1.000000e+00, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(i64 1, !496, !DIExpression(), !503)
    #dbg_value(float %6, !493, !DIExpression(), !503)
    #dbg_value(float %6, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !508
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef nonnull %7) #12, !dbg !505
  %8 = call float @Vec3_LengthSq(ptr noundef nonnull %5) #12, !dbg !509
    #dbg_value(float %8, !497, !DIExpression(), !510)
  %9 = fcmp olt float %8, %6, !dbg !511
  %10 = select i1 %9, float %8, float %6, !dbg !513
    #dbg_value(float %10, !493, !DIExpression(), !503)
  %11 = fcmp olt float %6, 0.000000e+00, !dbg !514
  %12 = select i1 %9, float %8, float %6, !dbg !516
  %13 = select i1 %11, float %10, float %12, !dbg !516
  %14 = select i1 %11, float -1.000000e+00, float %6, !dbg !516
    #dbg_value(float %14, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %13, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %14, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(i64 2, !496, !DIExpression(), !503)
    #dbg_value(float %10, !493, !DIExpression(), !503)
    #dbg_value(float %13, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %14, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %13, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !508
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef nonnull %15) #12, !dbg !505
  %16 = call float @Vec3_LengthSq(ptr noundef nonnull %5) #12, !dbg !517
    #dbg_value(float %16, !497, !DIExpression(), !510)
  %17 = fcmp olt float %16, %10, !dbg !518
  %18 = select i1 %17, float %16, float %10, !dbg !519
    #dbg_value(float %18, !493, !DIExpression(), !503)
  %19 = fcmp olt float %13, 0.000000e+00, !dbg !520
  br i1 %19, label %30, label %20, !dbg !521

20:                                               ; preds = %4
  %21 = fcmp olt float %14, 0.000000e+00, !dbg !522
  %22 = fcmp olt float %18, %13, !dbg !524
  br i1 %21, label %27, label %23, !dbg !525

23:                                               ; preds = %20
  br i1 %22, label %30, label %24, !dbg !526

24:                                               ; preds = %23
  %25 = fcmp olt float %18, %14, !dbg !528
  br i1 %25, label %26, label %30, !dbg !530

26:                                               ; preds = %24
    #dbg_value(float %18, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
  br label %30, !dbg !531

27:                                               ; preds = %20
  %28 = select i1 %22, float %18, float %13
  %29 = select i1 %22, float %13, float %18
  br label %30

30:                                               ; preds = %27, %26, %24, %23, %4
  %31 = phi float [ %13, %24 ], [ %28, %27 ], [ %18, %4 ], [ %13, %26 ], [ %18, %23 ], !dbg !503
  %32 = phi float [ %14, %24 ], [ %29, %27 ], [ %14, %4 ], [ %18, %26 ], [ %13, %23 ], !dbg !503
    #dbg_value(float %32, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %31, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %32, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(i64 3, !496, !DIExpression(), !503)
    #dbg_value(float %18, !493, !DIExpression(), !503)
    #dbg_value(float %31, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %32, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %31, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !508
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef nonnull %33) #12, !dbg !505
  %34 = call float @Vec3_LengthSq(ptr noundef nonnull %5) #12, !dbg !533
    #dbg_value(float %34, !497, !DIExpression(), !510)
  %35 = fcmp olt float %34, %18, !dbg !534
  %36 = select i1 %35, float %34, float %18, !dbg !535
    #dbg_value(float %36, !493, !DIExpression(), !503)
  %37 = fcmp olt float %31, 0.000000e+00, !dbg !536
  br i1 %37, label %48, label %38, !dbg !537

38:                                               ; preds = %30
  %39 = fcmp olt float %32, 0.000000e+00, !dbg !538
  %40 = fcmp olt float %36, %31, !dbg !524
  br i1 %39, label %45, label %41, !dbg !539

41:                                               ; preds = %38
  br i1 %40, label %48, label %42, !dbg !540

42:                                               ; preds = %41
  %43 = fcmp olt float %36, %32, !dbg !541
  br i1 %43, label %44, label %48, !dbg !542

44:                                               ; preds = %42
    #dbg_value(float %36, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
  br label %48, !dbg !531

45:                                               ; preds = %38
  %46 = select i1 %40, float %36, float %31
  %47 = select i1 %40, float %31, float %36
  br label %48

48:                                               ; preds = %45, %44, %42, %41, %30
  %49 = phi float [ %31, %42 ], [ %46, %45 ], [ %36, %30 ], [ %31, %44 ], [ %36, %41 ], !dbg !503
  %50 = phi float [ %32, %42 ], [ %47, %45 ], [ %32, %30 ], [ %36, %44 ], [ %31, %41 ], !dbg !503
    #dbg_value(float %50, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %49, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %50, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(i64 4, !496, !DIExpression(), !503)
    #dbg_value(float %36, !493, !DIExpression(), !503)
    #dbg_value(float %49, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %50, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %49, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !508
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef nonnull %51) #12, !dbg !505
  %52 = call float @Vec3_LengthSq(ptr noundef nonnull %5) #12, !dbg !543
    #dbg_value(float %52, !497, !DIExpression(), !510)
  %53 = fcmp olt float %52, %36, !dbg !544
  %54 = select i1 %53, float %52, float %36, !dbg !545
    #dbg_value(float %54, !493, !DIExpression(), !503)
  %55 = fcmp olt float %49, 0.000000e+00, !dbg !546
  br i1 %55, label %66, label %56, !dbg !547

56:                                               ; preds = %48
  %57 = fcmp olt float %50, 0.000000e+00, !dbg !548
  %58 = fcmp olt float %54, %49, !dbg !524
  br i1 %57, label %63, label %59, !dbg !549

59:                                               ; preds = %56
  br i1 %58, label %66, label %60, !dbg !550

60:                                               ; preds = %59
  %61 = fcmp olt float %54, %50, !dbg !551
  br i1 %61, label %62, label %66, !dbg !552

62:                                               ; preds = %60
    #dbg_value(float %54, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
  br label %66, !dbg !531

63:                                               ; preds = %56
  %64 = select i1 %58, float %54, float %49
  %65 = select i1 %58, float %49, float %54
  br label %66

66:                                               ; preds = %63, %62, %60, %59, %48
  %67 = phi float [ %49, %60 ], [ %64, %63 ], [ %54, %48 ], [ %49, %62 ], [ %54, %59 ], !dbg !503
  %68 = phi float [ %50, %60 ], [ %65, %63 ], [ %50, %48 ], [ %54, %62 ], [ %49, %59 ], !dbg !503
    #dbg_value(float %68, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %67, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %68, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(i64 5, !496, !DIExpression(), !503)
    #dbg_value(float %54, !493, !DIExpression(), !503)
    #dbg_value(float %67, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %68, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %67, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
  %69 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !508
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef nonnull %69) #12, !dbg !505
  %70 = call float @Vec3_LengthSq(ptr noundef nonnull %5) #12, !dbg !553
    #dbg_value(float %70, !497, !DIExpression(), !510)
  %71 = fcmp olt float %70, %54, !dbg !554
  %72 = select i1 %71, float %70, float %54, !dbg !555
    #dbg_value(float %72, !493, !DIExpression(), !503)
  %73 = fcmp olt float %67, 0.000000e+00, !dbg !556
  br i1 %73, label %84, label %74, !dbg !557

74:                                               ; preds = %66
  %75 = fcmp olt float %68, 0.000000e+00, !dbg !558
  %76 = fcmp olt float %72, %67, !dbg !524
  br i1 %75, label %81, label %77, !dbg !559

77:                                               ; preds = %74
  br i1 %76, label %84, label %78, !dbg !560

78:                                               ; preds = %77
  %79 = fcmp olt float %72, %68, !dbg !561
  br i1 %79, label %80, label %84, !dbg !562

80:                                               ; preds = %78
    #dbg_value(float %72, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
  br label %84, !dbg !531

81:                                               ; preds = %74
  %82 = select i1 %76, float %72, float %67
  %83 = select i1 %76, float %67, float %72
  br label %84

84:                                               ; preds = %81, %80, %78, %77, %66
  %85 = phi float [ %67, %78 ], [ %82, %81 ], [ %72, %66 ], [ %67, %80 ], [ %72, %77 ], !dbg !503
  %86 = phi float [ %68, %78 ], [ %83, %81 ], [ %68, %66 ], [ %72, %80 ], [ %67, %77 ], !dbg !503
    #dbg_value(float %86, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %85, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %86, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(i64 6, !496, !DIExpression(), !503)
    #dbg_value(float %72, !493, !DIExpression(), !503)
    #dbg_value(float %85, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %86, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %85, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
  %87 = getelementptr inbounds nuw i8, ptr %2, i64 96, !dbg !508
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef nonnull %87) #12, !dbg !505
  %88 = call float @Vec3_LengthSq(ptr noundef nonnull %5) #12, !dbg !563
    #dbg_value(float %88, !497, !DIExpression(), !510)
  %89 = fcmp olt float %88, %72, !dbg !564
  %90 = select i1 %89, float %88, float %72, !dbg !565
    #dbg_value(float %90, !493, !DIExpression(), !503)
  %91 = fcmp olt float %85, 0.000000e+00, !dbg !566
  br i1 %91, label %102, label %92, !dbg !567

92:                                               ; preds = %84
  %93 = fcmp olt float %86, 0.000000e+00, !dbg !568
  %94 = fcmp olt float %90, %85, !dbg !524
  br i1 %93, label %99, label %95, !dbg !569

95:                                               ; preds = %92
  br i1 %94, label %102, label %96, !dbg !570

96:                                               ; preds = %95
  %97 = fcmp olt float %90, %86, !dbg !571
  br i1 %97, label %98, label %102, !dbg !572

98:                                               ; preds = %96
    #dbg_value(float %90, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
  br label %102, !dbg !531

99:                                               ; preds = %92
  %100 = select i1 %94, float %90, float %85
  %101 = select i1 %94, float %85, float %90
  br label %102

102:                                              ; preds = %99, %98, %96, %95, %84
  %103 = phi float [ %85, %96 ], [ %100, %99 ], [ %90, %84 ], [ %85, %98 ], [ %90, %95 ], !dbg !503
  %104 = phi float [ %86, %96 ], [ %101, %99 ], [ %86, %84 ], [ %90, %98 ], [ %85, %95 ], !dbg !503
    #dbg_value(float %104, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(float %103, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
    #dbg_value(float %104, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
    #dbg_value(i64 7, !496, !DIExpression(), !503)
    #dbg_value(float %90, !493, !DIExpression(), !503)
    #dbg_value(float %103, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
  %105 = call float @Port_sqrtf(float noundef %103) #12, !dbg !573
    #dbg_value(float %105, !492, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !503)
  %106 = call float @Port_sqrtf(float noundef %104) #12, !dbg !574
    #dbg_value(float %106, !492, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !503)
  %107 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !575
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 24, !dbg !576
  %109 = load float, ptr addrspace(271) %108, align 4, !dbg !576
  %110 = fmul float %105, %109, !dbg !577
  %111 = fsub float 1.000000e+00, %109, !dbg !578
  %112 = fmul float %106, %111, !dbg !579
  %113 = fadd float %110, %112, !dbg !580
    #dbg_value(float %113, !493, !DIExpression(), !503)
  %114 = fmul float %3, 4.500000e+00, !dbg !581
    #dbg_value(float %114, !495, !DIExpression(), !503)
  %115 = fcmp olt float %113, %114, !dbg !582
  br i1 %115, label %116, label %123, !dbg !584

116:                                              ; preds = %102
  %117 = fdiv float %113, %114, !dbg !585
    #dbg_value(float %117, !494, !DIExpression(), !503)
  %118 = fmul float %117, %117, !dbg !587
    #dbg_value(float %118, !495, !DIExpression(), !503)
  %119 = fmul float %117, %118, !dbg !588
    #dbg_value(float %119, !495, !DIExpression(), !503)
  %120 = fmul float %119, %119, !dbg !589
    #dbg_value(float %120, !494, !DIExpression(), !503)
  %121 = fmul float %120, 5.000000e-01, !dbg !590
  %122 = fadd float %121, 5.000000e-01, !dbg !591
  br label %123, !dbg !592

123:                                              ; preds = %116, %102
  %124 = phi float [ %122, %116 ], [ 1.000000e+00, %102 ], !dbg !503
    #dbg_value(float %124, !494, !DIExpression(), !503)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !593
  ret float %124, !dbg !594
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !595 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !598 dso_local float @Vec3_LengthSq(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !601 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_DrawFlames(ptr noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !604 {
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !658
    #dbg_assign(i1 poison, !612, !DIExpression(), !658, ptr %4, !DIExpression(), !659)
  %5 = alloca [2 x ptr addrspace(271)], align 4, !DIAssignID !660
    #dbg_assign(i1 poison, !618, !DIExpression(), !660, ptr %5, !DIExpression(), !659)
  %6 = alloca [4 x ptr addrspace(271)], align 16, !DIAssignID !661
    #dbg_assign(i1 poison, !620, !DIExpression(), !661, ptr %6, !DIExpression(), !659)
  %7 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !662
    #dbg_assign(i1 poison, !622, !DIExpression(), !662, ptr %7, !DIExpression(), !659)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !663
    #dbg_assign(i1 poison, !623, !DIExpression(), !663, ptr %8, !DIExpression(), !659)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !664
    #dbg_assign(i1 poison, !624, !DIExpression(), !664, ptr %9, !DIExpression(), !659)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !665
    #dbg_assign(i1 poison, !625, !DIExpression(), !665, ptr %10, !DIExpression(), !659)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !666
    #dbg_assign(i1 poison, !626, !DIExpression(), !666, ptr %11, !DIExpression(), !659)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !667
    #dbg_assign(i1 poison, !627, !DIExpression(), !667, ptr %12, !DIExpression(), !659)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !668
    #dbg_assign(i1 poison, !628, !DIExpression(), !668, ptr %13, !DIExpression(), !659)
  %14 = alloca [4 x %struct.EftNScr], align 16, !DIAssignID !669
    #dbg_assign(i1 poison, !631, !DIExpression(), !669, ptr %14, !DIExpression(), !659)
  %15 = alloca [4 x float], align 16, !DIAssignID !670
    #dbg_assign(i1 poison, !640, !DIExpression(), !670, ptr %15, !DIExpression(), !659)
  %16 = alloca [7 x %struct.Vec4], align 16, !DIAssignID !671
    #dbg_assign(i1 poison, !643, !DIExpression(), !671, ptr %16, !DIExpression(), !659)
    #dbg_value(ptr %0, !609, !DIExpression(), !659)
    #dbg_value(i32 %1, !610, !DIExpression(), !659)
    #dbg_value(float %2, !611, !DIExpression(), !659)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !672
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !673
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !674
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !675
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !676
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !677
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !678
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !679
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !680
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !681
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !682
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !683
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !684
  %17 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !685
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 72, !dbg !685
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !686
  store float %19, ptr %12, align 4, !dbg !687, !DIAssignID !688
    #dbg_assign(float %19, !627, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !688, ptr %12, !DIExpression(), !659)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 88, !dbg !689
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !690
  %22 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !691
  store float %21, ptr %22, align 4, !dbg !692, !DIAssignID !693
    #dbg_assign(float %21, !627, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !693, ptr %22, !DIExpression(), !659)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 104, !dbg !694
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !695
  %25 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !696
  store float %24, ptr %25, align 4, !dbg !697, !DIAssignID !698
    #dbg_assign(float %24, !627, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !698, ptr %25, !DIExpression(), !659)
  %26 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !699
  store float 1.000000e+00, ptr %26, align 4, !dbg !700, !DIAssignID !701
    #dbg_assign(float 1.000000e+00, !627, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !701, ptr %26, !DIExpression(), !659)
  %27 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !702
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 648, !dbg !703
    #dbg_value(ptr addrspace(271) %28, !645, !DIExpression(), !659)
  %29 = load i32, ptr %0, align 8, !dbg !704
  %30 = and i32 %29, 128, !dbg !706
  %31 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !707
    #dbg_assign(ptr addrspace(271) %33, !618, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !708, ptr %5, !DIExpression(), !659)
    #dbg_assign(ptr addrspace(271) %33, !618, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !708, ptr %5, !DIExpression(), !659)
    #dbg_assign(ptr addrspace(271) %35, !618, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !709, ptr %36, !DIExpression(), !659)
    #dbg_assign(ptr addrspace(271) %35, !618, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !709, ptr %36, !DIExpression(), !659)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 %30, !dbg !707
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 528, !dbg !707
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 %30, !dbg !707
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 592, !dbg !707
  store ptr addrspace(271) %33, ptr %5, align 4, !dbg !707, !DIAssignID !708
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !707
  store ptr addrspace(271) %35, ptr %36, align 4, !dbg !707, !DIAssignID !709
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 784, !dbg !710
  store ptr addrspace(271) %37, ptr %6, align 16, !dbg !711, !DIAssignID !712
    #dbg_assign(ptr addrspace(271) %37, !620, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !712, ptr %6, !DIExpression(), !659)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 848, !dbg !713
  %39 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !714
  store ptr addrspace(271) %38, ptr %39, align 4, !dbg !715, !DIAssignID !716
    #dbg_assign(ptr addrspace(271) %38, !620, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !716, ptr %39, !DIExpression(), !659)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 912, !dbg !717
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !718
  store ptr addrspace(271) %40, ptr %41, align 8, !dbg !719, !DIAssignID !720
    #dbg_assign(ptr addrspace(271) %40, !620, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !720, ptr %41, !DIExpression(), !659)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 976, !dbg !721
  %43 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !722
  store ptr addrspace(271) %42, ptr %43, align 4, !dbg !723, !DIAssignID !724
    #dbg_assign(ptr addrspace(271) %42, !620, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !724, ptr %43, !DIExpression(), !659)
    #dbg_value(i64 0, !652, !DIExpression(), !659)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1160, !dbg !725
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !728
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %45, ptr noundef nonnull %16) #12, !dbg !729
    #dbg_value(i64 1, !652, !DIExpression(), !659)
  %46 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !730
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1164, !dbg !728
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !728
  %49 = getelementptr inbounds nuw i8, ptr %16, i64 16, !dbg !731
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %48, ptr noundef nonnull %49) #12, !dbg !729
    #dbg_value(i64 2, !652, !DIExpression(), !659)
  %50 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !730
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1168, !dbg !728
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !728
  %53 = getelementptr inbounds nuw i8, ptr %16, i64 32, !dbg !731
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %52, ptr noundef nonnull %53) #12, !dbg !729
    #dbg_value(i64 3, !652, !DIExpression(), !659)
  %54 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !730
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1172, !dbg !728
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !728
  %57 = getelementptr inbounds nuw i8, ptr %16, i64 48, !dbg !731
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %56, ptr noundef nonnull %57) #12, !dbg !729
    #dbg_value(i64 4, !652, !DIExpression(), !659)
  %58 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !730
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1176, !dbg !728
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !728
  %61 = getelementptr inbounds nuw i8, ptr %16, i64 64, !dbg !731
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %60, ptr noundef nonnull %61) #12, !dbg !729
    #dbg_value(i64 5, !652, !DIExpression(), !659)
  %62 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !730
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1180, !dbg !728
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !728
  %65 = getelementptr inbounds nuw i8, ptr %16, i64 80, !dbg !731
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %64, ptr noundef nonnull %65) #12, !dbg !729
    #dbg_value(i64 6, !652, !DIExpression(), !659)
  %66 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !730
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 1184, !dbg !728
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !728
  %69 = getelementptr inbounds nuw i8, ptr %16, i64 96, !dbg !731
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %68, ptr noundef nonnull %69) #12, !dbg !729
    #dbg_value(i64 7, !652, !DIExpression(), !659)
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !732
  %71 = load float, ptr %70, align 8, !dbg !732
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !733
  %73 = load float, ptr %72, align 8, !dbg !733
  %74 = fmul float %71, %73, !dbg !734
  %75 = fmul float %2, %74, !dbg !735
    #dbg_value(float %75, !654, !DIExpression(), !659)
  call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #12, !dbg !736
  %76 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !737
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 20, !dbg !738
    #dbg_value(ptr addrspace(271) %77, !649, !DIExpression(), !659)
  %78 = load ptr addrspace(271), ptr addrspace(271) %77, align 4, !dbg !739
  %79 = icmp eq ptr addrspace(271) %78, null, !dbg !741
  br i1 %79, label %482, label %80, !dbg !742

80:                                               ; preds = %3
  %81 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %82 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %83 = getelementptr inbounds nuw i8, ptr %8, i64 12
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 624
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 112
  %86 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %87 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %89 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %90 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %91 = getelementptr inbounds nuw i8, ptr %11, i64 12
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %93 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %94 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %95 = getelementptr inbounds nuw i8, ptr %14, i64 24
  %96 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %97 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %98 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %99 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %100 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %101 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %102 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %103 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %104 = getelementptr inbounds nuw i8, ptr %7, i64 40
  %105 = getelementptr inbounds nuw i8, ptr %7, i64 48
  %106 = getelementptr inbounds nuw i8, ptr %7, i64 56
  %107 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %108 = getelementptr inbounds nuw i8, ptr %7, i64 20
  %109 = getelementptr inbounds nuw i8, ptr %7, i64 36
  %110 = getelementptr inbounds nuw i8, ptr %7, i64 52
  %111 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %112 = getelementptr inbounds nuw i8, ptr %14, i64 20
  %113 = getelementptr inbounds nuw i8, ptr %14, i64 36
  %114 = getelementptr inbounds nuw i8, ptr %14, i64 52
  %115 = getelementptr i8, ptr %0, i64 1240
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 1232
  %117 = getelementptr inbounds nuw i8, ptr %15, i64 4
  %118 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %119 = getelementptr inbounds nuw i8, ptr %15, i64 12
  br label %120, !dbg !742

120:                                              ; preds = %80, %478
  %121 = phi ptr addrspace(271) [ %78, %80 ], [ %480, %478 ]
    #dbg_value(ptr addrspace(271) %121, !648, !DIExpression(), !659)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 7, !dbg !743
  %123 = load i8, ptr addrspace(271) %122, align 1, !dbg !743
  %124 = zext i8 %123 to i32, !dbg !746
  %125 = icmp eq i32 %1, %124, !dbg !747
  br i1 %125, label %126, label %478, !dbg !748

126:                                              ; preds = %120
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 128, !dbg !749
  %128 = load float, ptr addrspace(271) %127, align 4, !dbg !750
  store float %128, ptr %8, align 4, !dbg !751, !DIAssignID !752
    #dbg_assign(float %128, !623, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !752, ptr %8, !DIExpression(), !659)
    #dbg_value(i32 0, !647, !DIExpression(), !659)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 132, !dbg !753
  %130 = load float, ptr addrspace(271) %129, align 4, !dbg !754
  store float %130, ptr %81, align 4, !dbg !755, !DIAssignID !756
    #dbg_assign(float %130, !623, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !756, ptr %81, !DIExpression(), !659)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 136, !dbg !757
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !758
  store float %132, ptr %82, align 4, !dbg !759, !DIAssignID !760
    #dbg_assign(float %132, !623, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !760, ptr %82, !DIExpression(), !659)
  store float 1.000000e+00, ptr %83, align 4, !dbg !761, !DIAssignID !762
    #dbg_assign(float 1.000000e+00, !623, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !762, ptr %83, !DIExpression(), !659)
  %133 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !763
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 9, !dbg !765
  %135 = load i8, ptr addrspace(271) %134, align 1, !dbg !765
  %136 = zext i8 %135 to i32, !dbg !766
  %137 = getelementptr inbounds nuw %struct.EftAuraDataPart, ptr addrspace(271) %133, i32 %136, !dbg !766
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 1048, !dbg !767
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !767
  %140 = icmp sgt i32 %139, -1, !dbg !768
  br i1 %140, label %141, label %157, !dbg !769

141:                                              ; preds = %126
  %142 = call float @Vec3_Dot(ptr noundef nonnull %12, ptr noundef nonnull %8) #12, !dbg !770
  %143 = call float @llvm.fabs.f32(float %142), !dbg !772
    #dbg_value(float %143, !657, !DIExpression(), !659)
  %144 = load i8, ptr addrspace(271) %134, align 1, !dbg !773
  %145 = zext i8 %144 to i64, !dbg !774
  %146 = getelementptr inbounds nuw %struct.Vec4, ptr %84, i64 %145, !dbg !774
  call void @Vec4_Sub(ptr noundef nonnull %13, ptr noundef nonnull %146, ptr noundef nonnull %85) #12, !dbg !775
  store float 0.000000e+00, ptr %86, align 4, !dbg !776, !DIAssignID !777
    #dbg_assign(float 0.000000e+00, !628, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !777, ptr %86, !DIExpression(), !659)
  call void @Vec3_Normalize(ptr noundef nonnull %13, ptr noundef nonnull %13) #12, !dbg !778
  %147 = load float, ptr %13, align 4, !dbg !779
  %148 = fmul float %143, %147, !dbg !780
  %149 = fmul float %148, 5.000000e-01, !dbg !781
  %150 = load float, ptr %8, align 4, !dbg !782
  %151 = fadd float %150, %149, !dbg !783
  store float %151, ptr %8, align 4, !dbg !784, !DIAssignID !785
    #dbg_assign(float %151, !623, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !785, ptr %8, !DIExpression(), !659)
  %152 = load float, ptr %87, align 4, !dbg !786
  %153 = fmul float %143, %152, !dbg !787
  %154 = fmul float %153, 5.000000e-01, !dbg !788
  %155 = load float, ptr %82, align 4, !dbg !789
  %156 = fadd float %155, %154, !dbg !790
  store float %156, ptr %82, align 4, !dbg !791, !DIAssignID !792
    #dbg_assign(float %156, !623, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !792, ptr %82, !DIExpression(), !659)
  br label %157, !dbg !793

157:                                              ; preds = %141, %126
  call void @Vec3_Normalize(ptr noundef nonnull %9, ptr noundef nonnull %8) #12, !dbg !794
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 80, !dbg !795
  %159 = addrspacecast ptr addrspace(271) %158 to ptr, !dbg !796
  call void @EftAura_BuildFlameMtx(ptr noundef nonnull %4, ptr noundef nonnull %9, ptr noundef %159) #12, !dbg !797
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 32, !dbg !798
  %161 = load float, ptr addrspace(271) %160, align 4, !dbg !798
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 24, !dbg !799
  %163 = load float, ptr addrspace(271) %162, align 4, !dbg !799
  %164 = fmul float %161, %163, !dbg !800
  %165 = load float, ptr %88, align 8, !dbg !801
  %166 = fmul float %164, %165, !dbg !802
    #dbg_value(float %166, !655, !DIExpression(), !659)
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 28, !dbg !803
  %168 = load float, ptr addrspace(271) %167, align 4, !dbg !803
  %169 = fmul float %163, %168, !dbg !804
  %170 = fmul float %165, %169, !dbg !805
    #dbg_value(float %170, !656, !DIExpression(), !659)
    #dbg_value(i32 0, !652, !DIExpression(), !659)
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 4
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 44
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 10
  br label %174, !dbg !806

174:                                              ; preds = %157, %218
  %175 = phi i64 [ 0, %157 ], [ %240, %218 ]
    #dbg_value(i64 %175, !652, !DIExpression(), !659)
  %176 = load i8, ptr addrspace(271) %171, align 4, !dbg !807
  %177 = zext i8 %176 to i64, !dbg !810
  %178 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %177, !dbg !810
  %179 = load ptr addrspace(271), ptr %178, align 4, !dbg !810
  %180 = trunc nuw nsw i64 %175 to i32, !dbg !810
  %181 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %179, i32 %180, !dbg !810
  %182 = load float, ptr addrspace(271) %181, align 4, !dbg !811
  %183 = fmul float %166, %182, !dbg !812
  store float %183, ptr %11, align 4, !dbg !813, !DIAssignID !814
    #dbg_assign(float %183, !626, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !814, ptr %11, !DIExpression(), !659)
  %184 = load i8, ptr addrspace(271) %171, align 4, !dbg !815
  %185 = zext i8 %184 to i64, !dbg !816
  %186 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %185, !dbg !816
  %187 = load ptr addrspace(271), ptr %186, align 4, !dbg !816
  %188 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %187, i32 %180, !dbg !816
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 4, !dbg !817
  %190 = load float, ptr addrspace(271) %189, align 4, !dbg !817
  %191 = load float, ptr addrspace(271) %162, align 4, !dbg !818
  %192 = fmul float %190, %191, !dbg !819
  store float %192, ptr %89, align 4, !dbg !820, !DIAssignID !821
    #dbg_assign(float %192, !626, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !821, ptr %89, !DIExpression(), !659)
  %193 = load i8, ptr addrspace(271) %171, align 4, !dbg !822
  %194 = zext i8 %193 to i64, !dbg !823
  %195 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %194, !dbg !823
  %196 = load ptr addrspace(271), ptr %195, align 4, !dbg !823
  %197 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %196, i32 %180, !dbg !823
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 8, !dbg !824
  %199 = load float, ptr addrspace(271) %198, align 4, !dbg !824
  %200 = fmul float %170, %199, !dbg !825
  store float %200, ptr %90, align 4, !dbg !826, !DIAssignID !827
    #dbg_assign(float %200, !626, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !827, ptr %90, !DIExpression(), !659)
  store float 1.000000e+00, ptr %91, align 4, !dbg !828, !DIAssignID !829
    #dbg_assign(float 1.000000e+00, !626, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !829, ptr %91, !DIExpression(), !659)
  %201 = icmp samesign ugt i64 %175, 1, !dbg !830
  br i1 %201, label %202, label %205, !dbg !832

202:                                              ; preds = %174
  %203 = load float, ptr addrspace(271) %172, align 4, !dbg !833
  %204 = fmul float %200, %203, !dbg !835
  store float %204, ptr %90, align 4, !dbg !836, !DIAssignID !837
    #dbg_assign(float %204, !626, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !837, ptr %90, !DIExpression(), !659)
  br label %205, !dbg !838

205:                                              ; preds = %202, %174
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef nonnull %4, ptr noundef nonnull %11) #12, !dbg !839
  %206 = getelementptr inbounds nuw %struct.EftNScr, ptr %14, i64 %175, !dbg !840
  %207 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %206, ptr noundef nonnull %10) #12, !dbg !841
  %208 = load i32, ptr %206, align 16, !dbg !842
  %209 = icmp ugt i32 %208, 65520, !dbg !844
  br i1 %209, label %478, label %210, !dbg !845

210:                                              ; preds = %205
  %211 = getelementptr inbounds nuw i8, ptr %206, i64 4, !dbg !846
  %212 = load i32, ptr %211, align 4, !dbg !846
  %213 = icmp ugt i32 %212, 65520, !dbg !848
  br i1 %213, label %478, label %214, !dbg !849

214:                                              ; preds = %210
  %215 = getelementptr inbounds nuw i8, ptr %206, i64 8, !dbg !850
  %216 = load i32, ptr %215, align 8, !dbg !850
  %217 = icmp slt i32 %216, 0, !dbg !852
  br i1 %217, label %478, label %218, !dbg !853

218:                                              ; preds = %214
  %219 = getelementptr inbounds nuw %struct.Vec4, ptr %7, i64 %175, !dbg !854
  %220 = load i8, ptr addrspace(271) %171, align 4, !dbg !855
  %221 = zext i8 %220 to i64, !dbg !856
  %222 = load i8, ptr addrspace(271) %173, align 2, !dbg !857
  %223 = zext i8 %222 to i64, !dbg !858
  %224 = shl nuw nsw i64 %221, 3, !dbg !859
  %225 = getelementptr inbounds nuw i8, ptr %6, i64 %224, !dbg !859
  %226 = getelementptr inbounds nuw ptr addrspace(271), ptr %225, i64 %223, !dbg !859
  %227 = load ptr addrspace(271), ptr %226, align 4, !dbg !859
  %228 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %227, i32 %180, !dbg !859
  %229 = addrspacecast ptr addrspace(271) %228 to ptr, !dbg !860
  %230 = getelementptr inbounds nuw i8, ptr %206, i64 12, !dbg !861
  %231 = load i32, ptr %230, align 4, !dbg !861
  %232 = sitofp i32 %231 to float, !dbg !862
  %233 = fdiv float 1.000000e+00, %232, !dbg !863
  call void @Vec4_Scale(ptr noundef nonnull %219, ptr noundef %229, float noundef %233) #12, !dbg !864
  %234 = load float, ptr %92, align 8, !dbg !865
  %235 = call float @EftAura_GetNodeFade(i32 poison, ptr noundef nonnull %10, ptr noundef nonnull %16, float noundef %234) #13, !dbg !866
  %236 = getelementptr inbounds nuw float, ptr %15, i64 %175, !dbg !867
  %237 = icmp samesign ult i64 %175, 2, !dbg !868
  %238 = fmul float %235, 0x3FB9999980000000
  %239 = select i1 %237, float %238, float %235, !dbg !870
  store float %239, ptr %236, align 4, !dbg !871
  %240 = add nuw nsw i64 %175, 1, !dbg !872
    #dbg_value(i64 %240, !652, !DIExpression(), !659)
  %241 = icmp eq i64 %240, 4, !dbg !873
  br i1 %241, label %242, label %174, !dbg !874, !llvm.loop !875

242:                                              ; preds = %218
  %243 = load i32, ptr %93, align 8, !dbg !878
  %244 = load i32, ptr %95, align 8, !dbg !879
  %245 = load i32, ptr %97, align 8, !dbg !880
  %246 = load i32, ptr %99, align 8, !dbg !881
    #dbg_value(i32 %276, !653, !DIExpression(), !659)
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 96, !dbg !882
  %248 = load float, ptr addrspace(271) %247, align 4, !dbg !883
    #dbg_value(i8 %279, !629, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !659)
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 100, !dbg !884
  %250 = load float, ptr addrspace(271) %249, align 4, !dbg !884
    #dbg_value(i8 %282, !629, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !659)
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 104, !dbg !885
  %252 = load float, ptr addrspace(271) %251, align 4, !dbg !885
    #dbg_value(i8 %285, !629, !DIExpression(DW_OP_LLVM_fragment, 16, 8), !659)
    #dbg_value(i32 0, !652, !DIExpression(), !659)
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 108
  %254 = load float, ptr addrspace(271) %253, align 4
  %255 = fmul float %254, 2.550000e+02
  %256 = fmul float %75, %255
    #dbg_value(i64 0, !652, !DIExpression(), !659)
  %257 = load float, ptr %15, align 16, !dbg !886
  %258 = fmul float %257, %256, !dbg !889
  %259 = fptoui float %258 to i32, !dbg !890
  %260 = trunc i32 %259 to i8, !dbg !891
    #dbg_value(i8 %260, !641, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !659)
    #dbg_value(i64 1, !652, !DIExpression(), !659)
  %261 = load float, ptr %117, align 4, !dbg !886
  %262 = fmul float %261, %256, !dbg !892
  %263 = fptoui float %262 to i32, !dbg !893
  %264 = trunc i32 %263 to i8, !dbg !894
    #dbg_value(i8 %264, !641, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !659)
    #dbg_value(i64 2, !652, !DIExpression(), !659)
  %265 = load float, ptr %118, align 8, !dbg !886
  %266 = fmul float %265, %256, !dbg !895
  %267 = fptoui float %266 to i32, !dbg !896
  %268 = trunc i32 %267 to i8, !dbg !897
    #dbg_value(i8 %268, !641, !DIExpression(DW_OP_LLVM_fragment, 16, 8), !659)
    #dbg_value(i64 3, !652, !DIExpression(), !659)
  %269 = load float, ptr %119, align 4, !dbg !886
  %270 = fmul float %269, %256, !dbg !898
  %271 = fptoui float %270 to i32, !dbg !899
  %272 = trunc i32 %271 to i8, !dbg !900
    #dbg_value(i8 %272, !641, !DIExpression(DW_OP_LLVM_fragment, 24, 8), !659)
    #dbg_value(i64 4, !652, !DIExpression(), !659)
  %273 = add nsw i32 %244, %243, !dbg !901
  %274 = add nsw i32 %273, %245, !dbg !902
  %275 = add nsw i32 %274, %246, !dbg !903
  %276 = ashr i32 %275, 10, !dbg !904
  %277 = fmul float %248, 2.550000e+02, !dbg !905
  %278 = fptoui float %277 to i32, !dbg !906
  %279 = trunc i32 %278 to i8, !dbg !907
  %280 = fmul float %250, 2.550000e+02, !dbg !908
  %281 = fptoui float %280 to i32, !dbg !909
  %282 = trunc i32 %281 to i8, !dbg !910
  %283 = fmul float %252, 2.550000e+02, !dbg !911
  %284 = fptoui float %283 to i32, !dbg !912
  %285 = trunc i32 %284 to i8, !dbg !913
  %286 = addrspacecast ptr addrspace(271) %121 to ptr, !dbg !914
    #dbg_value(ptr %286, !916, !DIExpression(), !923)
    #dbg_value(i32 2048, !922, !DIExpression(), !923)
  %287 = load i32, ptr %286, align 4, !dbg !925
  %288 = and i32 %287, 2048, !dbg !927
  %289 = icmp eq i32 %288, 0, !dbg !927
  br i1 %289, label %290, label %478, !dbg !928

290:                                              ; preds = %242
  %291 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !929
    #dbg_value(ptr addrspace(271) %291, !651, !DIExpression(), !659)
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 144, !dbg !930
  store ptr addrspace(271) %292, ptr @gOtCur, align 4, !dbg !931
  %293 = icmp eq ptr addrspace(271) %291, null, !dbg !932
  br i1 %293, label %483, label %294, !dbg !934

294:                                              ; preds = %290
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 32, !dbg !935
  store i64 92, ptr addrspace(271) %295, align 8, !dbg !936
  store i32 536870920, ptr addrspace(271) %291, align 8, !dbg !937
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 8, !dbg !938
  store i32 268435456, ptr addrspace(271) %296, align 8, !dbg !939
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 12, !dbg !940
  store i32 1342177288, ptr addrspace(271) %297, align 4, !dbg !941
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 16, !dbg !942
  store i64 -2017612633061949439, ptr addrspace(271) %298, align 8, !dbg !943
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 24, !dbg !944
  store i64 18599481537995104, ptr addrspace(271) %299, align 8, !dbg !945
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 4, !dbg !946
  store ptr addrspace(271) null, ptr addrspace(271) %300, align 4, !dbg !947
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 48, !dbg !948
  store i8 %279, ptr addrspace(271) %301, align 8, !dbg !949
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 49, !dbg !950
  store i8 %282, ptr addrspace(271) %302, align 1, !dbg !951
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 50, !dbg !952
  store i8 %285, ptr addrspace(271) %303, align 2, !dbg !953
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 51, !dbg !954
  store i8 %260, ptr addrspace(271) %304, align 1, !dbg !955
  %305 = load float, ptr %100, align 8, !dbg !956
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 52, !dbg !957
  store float %305, ptr addrspace(271) %306, align 4, !dbg !958
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 72, !dbg !959
  store i8 %279, ptr addrspace(271) %307, align 8, !dbg !960
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 73, !dbg !961
  store i8 %282, ptr addrspace(271) %308, align 1, !dbg !962
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 74, !dbg !963
  store i8 %285, ptr addrspace(271) %309, align 2, !dbg !964
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 75, !dbg !965
  store i8 %264, ptr addrspace(271) %310, align 1, !dbg !966
  %311 = load float, ptr %102, align 8, !dbg !967
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 76, !dbg !968
  store float %311, ptr addrspace(271) %312, align 4, !dbg !969
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 96, !dbg !970
  store i8 %279, ptr addrspace(271) %313, align 8, !dbg !971
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 97, !dbg !972
  store i8 %282, ptr addrspace(271) %314, align 1, !dbg !973
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 98, !dbg !974
  store i8 %285, ptr addrspace(271) %315, align 2, !dbg !975
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 99, !dbg !976
  store i8 %268, ptr addrspace(271) %316, align 1, !dbg !977
  %317 = load float, ptr %104, align 8, !dbg !978
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 100, !dbg !979
  store float %317, ptr addrspace(271) %318, align 4, !dbg !980
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 120, !dbg !981
  store i8 %279, ptr addrspace(271) %319, align 8, !dbg !982
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 121, !dbg !983
  store i8 %282, ptr addrspace(271) %320, align 1, !dbg !984
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 122, !dbg !985
  store i8 %285, ptr addrspace(271) %321, align 2, !dbg !986
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 123, !dbg !987
  store i8 %272, ptr addrspace(271) %322, align 1, !dbg !988
  %323 = load float, ptr %106, align 8, !dbg !989
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 124, !dbg !990
  store float %323, ptr addrspace(271) %324, align 4, !dbg !991
  %325 = load float, ptr %7, align 16, !dbg !992
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 56, !dbg !993
  store float %325, ptr addrspace(271) %326, align 8, !dbg !994
  %327 = load float, ptr %107, align 4, !dbg !995
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 60, !dbg !996
  store float %327, ptr addrspace(271) %328, align 4, !dbg !997
  %329 = load float, ptr %101, align 16, !dbg !998
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 80, !dbg !999
  store float %329, ptr addrspace(271) %330, align 8, !dbg !1000
  %331 = load float, ptr %108, align 4, !dbg !1001
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 84, !dbg !1002
  store float %331, ptr addrspace(271) %332, align 4, !dbg !1003
  %333 = load float, ptr %103, align 16, !dbg !1004
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 104, !dbg !1005
  store float %333, ptr addrspace(271) %334, align 8, !dbg !1006
  %335 = load float, ptr %109, align 4, !dbg !1007
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 108, !dbg !1008
  store float %335, ptr addrspace(271) %336, align 4, !dbg !1009
  %337 = load float, ptr %105, align 16, !dbg !1010
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 128, !dbg !1011
  store float %337, ptr addrspace(271) %338, align 8, !dbg !1012
  %339 = load float, ptr %110, align 4, !dbg !1013
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 132, !dbg !1014
  store float %339, ptr addrspace(271) %340, align 4, !dbg !1015
  %341 = load i32, ptr %14, align 16, !dbg !1016
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 64, !dbg !1017
  %343 = load i64, ptr addrspace(271) %342, align 8, !dbg !1018
  %344 = and i32 %341, 65535, !dbg !1018
  %345 = zext nneg i32 %344 to i64, !dbg !1018
  %346 = and i64 %343, -65536, !dbg !1018
  %347 = or disjoint i64 %346, %345, !dbg !1019
  store i64 %347, ptr addrspace(271) %342, align 8, !dbg !1020
  %348 = load i32, ptr %111, align 4, !dbg !1021
  %349 = shl i32 %348, 16, !dbg !1022
  %350 = zext i32 %349 to i64, !dbg !1022
  %351 = and i64 %347, -4294901761, !dbg !1022
  %352 = or disjoint i64 %351, %350, !dbg !1023
  store i64 %352, ptr addrspace(271) %342, align 8, !dbg !1024
  %353 = load i32, ptr %93, align 8, !dbg !1025
  %354 = and i32 %353, 16777215, !dbg !1026
  %355 = zext nneg i32 %354 to i64, !dbg !1026
  %356 = shl nuw nsw i64 %355, 32, !dbg !1026
  %357 = and i64 %352, 4294967295, !dbg !1026
  %358 = or disjoint i64 %356, %357, !dbg !1027
  %359 = or disjoint i64 %358, -72057594037927936, !dbg !1028
  store i64 %359, ptr addrspace(271) %342, align 8, !dbg !1029
  %360 = load i32, ptr %94, align 16, !dbg !1030
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 88, !dbg !1031
  %362 = load i64, ptr addrspace(271) %361, align 8, !dbg !1032
  %363 = and i32 %360, 65535, !dbg !1032
  %364 = zext nneg i32 %363 to i64, !dbg !1032
  %365 = and i64 %362, -65536, !dbg !1032
  %366 = or disjoint i64 %365, %364, !dbg !1033
  store i64 %366, ptr addrspace(271) %361, align 8, !dbg !1034
  %367 = load i32, ptr %112, align 4, !dbg !1035
  %368 = shl i32 %367, 16, !dbg !1036
  %369 = zext i32 %368 to i64, !dbg !1036
  %370 = and i64 %366, -4294901761, !dbg !1036
  %371 = or disjoint i64 %370, %369, !dbg !1037
  store i64 %371, ptr addrspace(271) %361, align 8, !dbg !1038
  %372 = load i32, ptr %95, align 8, !dbg !1039
  %373 = and i32 %372, 16777215, !dbg !1040
  %374 = zext nneg i32 %373 to i64, !dbg !1040
  %375 = shl nuw nsw i64 %374, 32, !dbg !1040
  %376 = and i64 %371, 4294967295, !dbg !1040
  %377 = or disjoint i64 %375, %376, !dbg !1041
  %378 = or disjoint i64 %377, -72057594037927936, !dbg !1042
  store i64 %378, ptr addrspace(271) %361, align 8, !dbg !1043
  %379 = load i32, ptr %96, align 16, !dbg !1044
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 112, !dbg !1045
  %381 = load i64, ptr addrspace(271) %380, align 8, !dbg !1046
  %382 = and i32 %379, 65535, !dbg !1046
  %383 = zext nneg i32 %382 to i64, !dbg !1046
  %384 = and i64 %381, -65536, !dbg !1046
  %385 = or disjoint i64 %384, %383, !dbg !1047
  store i64 %385, ptr addrspace(271) %380, align 8, !dbg !1048
  %386 = load i32, ptr %113, align 4, !dbg !1049
  %387 = shl i32 %386, 16, !dbg !1050
  %388 = zext i32 %387 to i64, !dbg !1050
  %389 = and i64 %385, -4294901761, !dbg !1050
  %390 = or disjoint i64 %389, %388, !dbg !1051
  store i64 %390, ptr addrspace(271) %380, align 8, !dbg !1052
  %391 = load i32, ptr %97, align 8, !dbg !1053
  %392 = and i32 %391, 16777215, !dbg !1054
  %393 = zext nneg i32 %392 to i64, !dbg !1054
  %394 = shl nuw nsw i64 %393, 32, !dbg !1054
  %395 = and i64 %390, 4294967295, !dbg !1054
  %396 = or disjoint i64 %394, %395, !dbg !1055
  %397 = or disjoint i64 %396, -72057594037927936, !dbg !1056
  store i64 %397, ptr addrspace(271) %380, align 8, !dbg !1057
  %398 = load i32, ptr %98, align 16, !dbg !1058
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 136, !dbg !1059
  %400 = load i64, ptr addrspace(271) %399, align 8, !dbg !1060
  %401 = and i32 %398, 65535, !dbg !1060
  %402 = zext nneg i32 %401 to i64, !dbg !1060
  %403 = and i64 %400, -65536, !dbg !1060
  %404 = or disjoint i64 %403, %402, !dbg !1061
  store i64 %404, ptr addrspace(271) %399, align 8, !dbg !1062
  %405 = load i32, ptr %114, align 4, !dbg !1063
  %406 = shl i32 %405, 16, !dbg !1064
  %407 = zext i32 %406 to i64, !dbg !1064
  %408 = and i64 %404, -4294901761, !dbg !1064
  %409 = or disjoint i64 %408, %407, !dbg !1065
  store i64 %409, ptr addrspace(271) %399, align 8, !dbg !1066
  %410 = load i32, ptr %99, align 8, !dbg !1067
  %411 = and i32 %410, 16777215, !dbg !1068
  %412 = zext nneg i32 %411 to i64, !dbg !1068
  %413 = shl nuw nsw i64 %412, 32, !dbg !1068
  %414 = and i64 %409, 4294967295, !dbg !1068
  %415 = or disjoint i64 %413, %414, !dbg !1069
  %416 = or disjoint i64 %415, -72057594037927936, !dbg !1070
  store i64 %416, ptr addrspace(271) %399, align 8, !dbg !1071
    #dbg_value(ptr %286, !916, !DIExpression(), !1072)
    #dbg_value(i32 2048, !922, !DIExpression(), !1072)
  %417 = load i32, ptr %286, align 4, !dbg !1075
  %418 = and i32 %417, 2048, !dbg !1076
  %419 = icmp eq i32 %418, 0, !dbg !1076
  br i1 %419, label %422, label %420, !dbg !1077

420:                                              ; preds = %294
  %421 = load i64, ptr addrspace(271) %28, align 8, !dbg !1078
  br label %434, !dbg !1080

422:                                              ; preds = %294
    #dbg_value(ptr %0, !1081, !DIExpression(), !1087)
    #dbg_value(i32 128, !1086, !DIExpression(), !1087)
  %423 = load i32, ptr %0, align 8, !dbg !1090
  %424 = and i32 %423, 128, !dbg !1092
  %425 = icmp eq i32 %424, 0, !dbg !1092
  br i1 %425, label %432, label %426, !dbg !1093

426:                                              ; preds = %422
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 6, !dbg !1094
  %428 = load i8, ptr addrspace(271) %427, align 2, !dbg !1094
  %429 = zext i8 %428 to i64, !dbg !1096
  %430 = getelementptr i64, ptr %115, i64 %429, !dbg !1097
  %431 = load i64, ptr %430, align 8, !dbg !1098
  br label %434, !dbg !1099

432:                                              ; preds = %422
  %433 = load i64, ptr %116, align 8, !dbg !1100
  br label %434

434:                                              ; preds = %426, %432, %420
  %435 = phi i64 [ %431, %426 ], [ %433, %432 ], [ %421, %420 ]
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 40, !dbg !1102
  store i64 %435, ptr addrspace(271) %436, align 8, !dbg !1102
  %437 = call i32 @BtlScene_IsStageFlagOn() #12, !dbg !1103
  %438 = icmp eq i32 %437, 0, !dbg !1105
  br i1 %438, label %455, label %439, !dbg !1106

439:                                              ; preds = %434
    #dbg_value(ptr poison, !1107, !DIExpression(), !1122)
    #dbg_value(i32 %276, !1113, !DIExpression(), !1122)
    #dbg_value(i32 poison, !1114, !DIExpression(), !1122)
  %440 = icmp slt i32 %276, 0, !dbg !1125
  br i1 %440, label %441, label %443, !dbg !1127

441:                                              ; preds = %439
  %442 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1128
    #dbg_value(ptr addrspace(271) %451, !1115, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1122)
  br label %450, !dbg !1130

443:                                              ; preds = %439
  %444 = icmp samesign ugt i32 %276, 4095, !dbg !1131
  %445 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1133
    #dbg_value(ptr addrspace(271) %451, !1115, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1122)
  br i1 %444, label %446, label %448, !dbg !1134

446:                                              ; preds = %443
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %445, i32 65520, !dbg !1135
  br label %450, !dbg !1137

448:                                              ; preds = %443
  %449 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %445, i32 %276, !dbg !1138
  br label %450

450:                                              ; preds = %441, %446, %448
  %451 = phi ptr addrspace(271) [ %447, %446 ], [ %449, %448 ], [ %442, %441 ]
    #dbg_value(i32 1, !1114, !DIExpression(), !1122)
    #dbg_value(ptr addrspace(271) %451, !1115, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1122)
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 12, !dbg !1140
  %453 = load ptr addrspace(271), ptr addrspace(271) %452, align 4, !dbg !1140
  %454 = getelementptr inbounds nuw i8, ptr addrspace(271) %453, i32 4, !dbg !1141
  store ptr addrspace(271) %291, ptr addrspace(271) %454, align 4, !dbg !1142
  store ptr addrspace(271) %291, ptr addrspace(271) %452, align 4, !dbg !1143
  br label %478, !dbg !1144

455:                                              ; preds = %434
  %456 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 11, !dbg !1145
  %457 = load i8, ptr addrspace(271) %456, align 1, !dbg !1145
  %458 = zext i8 %457 to i32, !dbg !1147
    #dbg_value(ptr poison, !1107, !DIExpression(), !1148)
    #dbg_value(i32 %276, !1113, !DIExpression(), !1148)
    #dbg_value(i32 poison, !1114, !DIExpression(), !1148)
  %459 = icmp slt i32 %276, 0, !dbg !1150
  br i1 %459, label %460, label %462, !dbg !1151

460:                                              ; preds = %455
  %461 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1152
    #dbg_value(ptr addrspace(271) %474, !1115, !DIExpression(), !1148)
  br label %469, !dbg !1153

462:                                              ; preds = %455
  %463 = icmp samesign ugt i32 %276, 4095, !dbg !1154
  %464 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1155
    #dbg_value(ptr addrspace(271) %474, !1115, !DIExpression(), !1148)
  br i1 %463, label %465, label %467, !dbg !1156

465:                                              ; preds = %462
  %466 = getelementptr inbounds nuw i8, ptr addrspace(271) %464, i32 65520, !dbg !1157
  br label %469, !dbg !1158

467:                                              ; preds = %462
  %468 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %464, i32 %276, !dbg !1159
  br label %469

469:                                              ; preds = %460, %465, %467
  %470 = phi ptr addrspace(271) [ %466, %465 ], [ %468, %467 ], [ %461, %460 ]
  %471 = icmp ugt i8 %457, 1, !dbg !1160
  %472 = add nsw i32 %458, -2
  %473 = select i1 %471, i32 %472, i32 %458, !dbg !1162
    #dbg_value(i32 %473, !1114, !DIExpression(), !1148)
  %474 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %470, i32 %473, !dbg !1163
    #dbg_value(ptr addrspace(271) %474, !1115, !DIExpression(), !1148)
  %475 = getelementptr inbounds nuw i8, ptr addrspace(271) %474, i32 4, !dbg !1164
  %476 = load ptr addrspace(271), ptr addrspace(271) %475, align 4, !dbg !1164
  %477 = getelementptr inbounds nuw i8, ptr addrspace(271) %476, i32 4, !dbg !1165
  store ptr addrspace(271) %291, ptr addrspace(271) %477, align 4, !dbg !1166
  store ptr addrspace(271) %291, ptr addrspace(271) %475, align 4, !dbg !1167
  br label %478

478:                                              ; preds = %205, %210, %214, %450, %469, %242, %120
  %479 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 192, !dbg !1168
    #dbg_value(ptr addrspace(271) %479, !649, !DIExpression(), !659)
  %480 = load ptr addrspace(271), ptr addrspace(271) %479, align 4, !dbg !739
  %481 = icmp eq ptr addrspace(271) %480, null, !dbg !1169
  br i1 %481, label %482, label %120, !dbg !1170, !llvm.loop !1171

482:                                              ; preds = %478, %3
  call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2147418113) #12, !dbg !1174
  br label %483, !dbg !1175

483:                                              ; preds = %290, %482
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1175
  ret void, !dbg !1176
}

; Function Attrs: noimplicitfloat
declare !dbg !1177 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1180 dso_local void @Dbg_ProfMark(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1184 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: noimplicitfloat
declare !dbg !1187 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1190 dso_local void @EftAura_BuildFlameMtx(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1194 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1197 dso_local i32 @Vu0Cur_ProjectPoint(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1201 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1204 dso_local i32 @BtlScene_IsStageFlagOn() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1207 dso_local void @Dbg_ProfColor(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_UpdateTextures(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1210 {
    #dbg_value(ptr %0, !1214, !DIExpression(), !1219)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1220
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !1221
    #dbg_value(ptr addrspace(271) %3, !1215, !DIExpression(), !1219)
  %4 = load i32, ptr %0, align 8, !dbg !1222
  %5 = and i32 %4, 128, !dbg !1224
  %6 = icmp eq i32 %5, 0, !dbg !1225
  br i1 %6, label %34, label %7, !dbg !1226

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 216, !dbg !1227
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1229
  %10 = tail call i64 @EftVram_AddImage(ptr noundef %9, i32 noundef 1, i32 noundef 0) #12, !dbg !1230
    #dbg_value(i64 %10, !1217, !DIExpression(), !1219)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1231
    #dbg_value(i32 poison, !1218, !DIExpression(), !1219)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i32, ptr %12, align 8, !dbg !1232
  %14 = icmp sgt i32 %13, 0, !dbg !1234
  br i1 %14, label %15, label %46, !dbg !1235

15:                                               ; preds = %7
  %16 = load i32, ptr %11, align 4, !dbg !1236
    #dbg_value(i32 %16, !1218, !DIExpression(), !1219)
  %17 = addrspacecast ptr %0 to ptr addrspace(271)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1240
  br label %19, !dbg !1235

19:                                               ; preds = %15, %19
  %20 = phi i32 [ %16, %15 ], [ %29, %19 ]
    #dbg_value(i32 %20, !1218, !DIExpression(), !1219)
  %21 = getelementptr inbounds %struct.EftNTexEntry, ptr addrspace(271) %3, i32 %20, !dbg !1237
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1239
  %23 = tail call i64 @EftVram_AddClut(ptr noundef %22) #12, !dbg !1240
  %24 = shl i64 %23, 37, !dbg !1241
  %25 = or i64 %24, %10, !dbg !1242
  %26 = load i32, ptr %11, align 4, !dbg !1243
  %27 = sub nsw i32 %20, %26, !dbg !1244
  %28 = getelementptr inbounds i64, ptr addrspace(271) %18, i32 %27, !dbg !1245
  store i64 %25, ptr addrspace(271) %28, align 8, !dbg !1246
  %29 = add nsw i32 %20, 1, !dbg !1247
    #dbg_value(i32 %29, !1218, !DIExpression(), !1219)
  %30 = load i32, ptr %11, align 4, !dbg !1248
  %31 = load i32, ptr %12, align 8, !dbg !1232
  %32 = add nsw i32 %31, %30, !dbg !1249
  %33 = icmp slt i32 %29, %32, !dbg !1250
  br i1 %33, label %19, label %46, !dbg !1251, !llvm.loop !1252

34:                                               ; preds = %1
  %35 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1255
  %36 = tail call i64 @EftVram_AddImage(ptr noundef %35, i32 noundef 1, i32 noundef 0) #12, !dbg !1257
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 1232, !dbg !1258
  store i64 %36, ptr %37, align 8, !dbg !1259
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1260
  %39 = load i32, ptr %38, align 8, !dbg !1260
  %40 = getelementptr inbounds %struct.EftNTexEntry, ptr addrspace(271) %3, i32 %39, !dbg !1261
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1262
  %42 = tail call i64 @EftVram_AddClut(ptr noundef %41) #12, !dbg !1263
  %43 = shl i64 %42, 37, !dbg !1264
  %44 = load i64, ptr %37, align 8, !dbg !1265
  %45 = or i64 %44, %43, !dbg !1266
  store i64 %45, ptr %37, align 8, !dbg !1267
  br label %46

46:                                               ; preds = %19, %7, %34
  %47 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1268
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 608, !dbg !1269
    #dbg_value(ptr addrspace(271) %48, !1216, !DIExpression(), !1219)
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1270
  %50 = icmp eq i32 %49, 0, !dbg !1272
  br i1 %50, label %51, label %65, !dbg !1273

51:                                               ; preds = %46
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 648, !dbg !1274
    #dbg_value(ptr addrspace(271) %52, !1215, !DIExpression(), !1219)
    #dbg_value(i32 0, !1218, !DIExpression(), !1219)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1160
  %54 = load i32, ptr addrspace(271) %53, align 8, !dbg !1276
  %55 = icmp sgt i32 %54, 0, !dbg !1278
  br i1 %55, label %56, label %64, !dbg !1279

56:                                               ; preds = %51, %56
  %57 = phi i32 [ %61, %56 ], [ 0, %51 ]
    #dbg_value(i32 %57, !1218, !DIExpression(), !1219)
  %58 = getelementptr inbounds nuw %struct.EftNTexEntry, ptr addrspace(271) %52, i32 %57, !dbg !1280
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1282
  %60 = tail call i64 @EftVram_AddTex(ptr noundef %59, i32 noundef 1, i32 noundef 0) #12, !dbg !1283
  store i64 %60, ptr addrspace(271) %58, align 8, !dbg !1284
  %61 = add nuw nsw i32 %57, 1, !dbg !1285
    #dbg_value(i32 %61, !1218, !DIExpression(), !1219)
  %62 = load i32, ptr addrspace(271) %53, align 8, !dbg !1276
  %63 = icmp slt i32 %61, %62, !dbg !1286
  br i1 %63, label %56, label %64, !dbg !1287, !llvm.loop !1288

64:                                               ; preds = %56, %51
  store i32 1, ptr addrspace(271) %48, align 4, !dbg !1291
  br label %65, !dbg !1292

65:                                               ; preds = %64, %46
  ret void, !dbg !1293
}

; Function Attrs: noimplicitfloat
declare !dbg !1294 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1298 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1301 dso_local i64 @EftVram_AddTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_UpdateLightning(i32 noundef %0) local_unnamed_addr #0 !dbg !1302 {
    #dbg_value(i32 %0, !1306, !DIExpression(), !1308)
  %2 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %0) #12, !dbg !1309
    #dbg_value(i32 %2, !1307, !DIExpression(), !1308)
  tail call void @Port_Beta8Ssj4TraceAura(i32 noundef %0, i32 noundef %2) #12, !dbg !1310
  %3 = and i32 %2, 12, !dbg !1312
  %4 = icmp eq i32 %3, 0, !dbg !1314
  br i1 %4, label %6, label %5, !dbg !1315

5:                                                ; preds = %1
  tail call void @EftBolt_Enable(i32 noundef %0) #12, !dbg !1316
  br label %7, !dbg !1318

6:                                                ; preds = %1
  tail call void @EftBolt_Disable(i32 noundef %0) #12, !dbg !1319
  br label %7

7:                                                ; preds = %6, %5
  ret void, !dbg !1321
}

; Function Attrs: noimplicitfloat
declare !dbg !1322 dso_local i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1325 dso_local void @Port_Beta8Ssj4TraceAura(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1328 dso_local void @EftBolt_Enable(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1329 dso_local void @EftBolt_Disable(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_SetType(ptr noundef initializes((16, 28)) %0, i32 %1, i32 noundef %2, i32 %3) local_unnamed_addr #0 !dbg !1330 {
    #dbg_value(ptr %0, !1334, !DIExpression(), !1340)
    #dbg_value(i32 poison, !1335, !DIExpression(), !1340)
    #dbg_value(i32 %2, !1336, !DIExpression(), !1340)
    #dbg_value(i32 poison, !1337, !DIExpression(), !1340)
    #dbg_value(i32 0, !1338, !DIExpression(), !1340)
  %5 = load i32, ptr %0, align 8, !dbg !1341
  %6 = and i32 %5, -129, !dbg !1342
  store i32 %6, ptr %0, align 8, !dbg !1343
  %7 = add i32 %2, -11, !dbg !1344
  %8 = icmp ult i32 %7, -3, !dbg !1344
  br i1 %8, label %13, label %9, !dbg !1346

9:                                                ; preds = %4
  %10 = or i32 %5, 128, !dbg !1347
  store i32 %10, ptr %0, align 8, !dbg !1349
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1350
  store i32 8, ptr %11, align 4, !dbg !1351
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1352
  store i32 2, ptr %12, align 8, !dbg !1353
  br label %13, !dbg !1354

13:                                               ; preds = %9, %4
  %14 = add i32 %2, -8, !dbg !1355
  %15 = icmp ult i32 %14, 3, !dbg !1355
  br i1 %15, label %16, label %29, !dbg !1355

16:                                               ; preds = %13
  %17 = shl nuw nsw i32 %14, 1, !dbg !1355
  %18 = or disjoint i32 %17, 8, !dbg !1355
  %19 = zext nneg i32 %14 to i64, !dbg !1355
  %20 = getelementptr inbounds nuw i32, ptr @switch.table.EftAura_SetType, i64 %19, !dbg !1355
  %21 = load i32, ptr %20, align 4, !dbg !1355
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1356
  store i32 %18, ptr %22, align 4, !dbg !1356
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1356
  store i32 2, ptr %23, align 8, !dbg !1356
    #dbg_value(i32 %21, !1338, !DIExpression(), !1340)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1358
  store i32 %2, ptr %24, align 8, !dbg !1359
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1360
  store i32 %2, ptr %25, align 4, !dbg !1361
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1362
  store i32 2, ptr %26, align 8, !dbg !1363
    #dbg_value(i32 poison, !1339, !DIExpression(), !1340)
    #dbg_value(ptr %0, !1365, !DIExpression(), !1374)
    #dbg_value(i32 %21, !1370, !DIExpression(), !1374)
    #dbg_value(i32 poison, !1371, !DIExpression(), !1374)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 1008, !dbg !1376
  %28 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1376
  br label %36, !dbg !1378

29:                                               ; preds = %13
    #dbg_value(i32 0, !1338, !DIExpression(), !1340)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1358
  store i32 %2, ptr %30, align 8, !dbg !1379
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1360
  store i32 %2, ptr %31, align 4, !dbg !1380
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1362
  %33 = select i1 %8, i32 1, i32 2, !dbg !1381
  store i32 %33, ptr %32, align 8, !dbg !1363
    #dbg_value(i32 poison, !1339, !DIExpression(), !1340)
    #dbg_value(ptr %0, !1365, !DIExpression(), !1374)
    #dbg_value(i32 0, !1370, !DIExpression(), !1374)
    #dbg_value(i32 poison, !1371, !DIExpression(), !1374)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 1008, !dbg !1376
  %35 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1376
  br i1 %8, label %47, label %36, !dbg !1378

36:                                               ; preds = %16, %29
  %37 = phi ptr addrspace(271) [ %28, %16 ], [ %35, %29 ]
  %38 = phi ptr [ %27, %16 ], [ %34, %29 ]
  %39 = phi ptr [ %24, %16 ], [ %30, %29 ]
  %40 = phi i32 [ %21, %16 ], [ 0, %29 ]
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 3168, !dbg !1382
  %42 = getelementptr inbounds nuw [13 x %struct.Vec4], ptr addrspace(271) %41, i32 %40, !dbg !1384
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !1385
  tail call void @Vec4_Scale(ptr noundef nonnull %38, ptr noundef %43, float noundef 0x3F70101000000000) #12, !dbg !1386
  %44 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1387
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 3168, !dbg !1388
  %46 = getelementptr inbounds nuw [13 x %struct.Vec4], ptr addrspace(271) %45, i32 %40, !dbg !1389
  br label %55, !dbg !1390

47:                                               ; preds = %29
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1296, !dbg !1391
  %49 = getelementptr inbounds [13 x %struct.Vec4], ptr addrspace(271) %48, i32 %2, !dbg !1393
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1394
  tail call void @Vec4_Scale(ptr noundef nonnull %34, ptr noundef %50, float noundef 0x3F70101000000000) #12, !dbg !1395
  %51 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1396
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 1296, !dbg !1397
  %53 = load i32, ptr %30, align 8, !dbg !1398
  %54 = getelementptr inbounds [13 x %struct.Vec4], ptr addrspace(271) %52, i32 %53, !dbg !1399
  br label %55

55:                                               ; preds = %47, %36
  %56 = phi ptr [ %30, %47 ], [ %39, %36 ]
  %57 = phi i32 [ 0, %47 ], [ %40, %36 ]
  %58 = phi ptr addrspace(271) [ %54, %47 ], [ %46, %36 ]
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 1024, !dbg !1376
  %60 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1376
  tail call void @Vec4_Scale(ptr noundef nonnull %59, ptr noundef %60, float noundef 0x3F70101000000000) #12, !dbg !1376
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 1036, !dbg !1376
  store float 0.000000e+00, ptr %61, align 4, !dbg !1376
    #dbg_value(i32 0, !1372, !DIExpression(), !1374)
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 1040
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 1104
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 1168
  br label %65, !dbg !1400

65:                                               ; preds = %111, %55
  %66 = phi i64 [ 0, %55 ], [ %115, %111 ]
    #dbg_value(i64 %66, !1372, !DIExpression(), !1374)
  %67 = load i32, ptr %0, align 8, !dbg !1401
  %68 = and i32 %67, 128, !dbg !1405
  %69 = icmp eq i32 %68, 0, !dbg !1406
  br i1 %69, label %88, label %70, !dbg !1407

70:                                               ; preds = %65
  %71 = getelementptr inbounds nuw %struct.Vec4, ptr %62, i64 %66, !dbg !1408
  %72 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1410
  %73 = getelementptr inbounds nuw [13 x %struct.Vec4], ptr addrspace(271) %72, i32 %57, !dbg !1411
  %74 = trunc nuw nsw i64 %66 to i32, !dbg !1411
  %75 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %73, i32 %74, !dbg !1411
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 3184, !dbg !1411
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1412
  tail call void @Vec4_Scale(ptr noundef nonnull %71, ptr noundef %77, float noundef 0x3F70101000000000) #12, !dbg !1413
  %78 = getelementptr inbounds nuw %struct.Vec4, ptr %63, i64 %66, !dbg !1414
  %79 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1415
  %80 = getelementptr inbounds nuw [13 x %struct.Vec4], ptr addrspace(271) %79, i32 %57, !dbg !1416
  %81 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %80, i32 %74, !dbg !1416
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 3248, !dbg !1416
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !1417
  tail call void @Vec4_Scale(ptr noundef nonnull %78, ptr noundef %83, float noundef 0x3F70101000000000) #12, !dbg !1418
  %84 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1419
  %85 = getelementptr inbounds nuw [13 x %struct.Vec4], ptr addrspace(271) %84, i32 %57, !dbg !1420
  %86 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %85, i32 %74, !dbg !1420
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 3312, !dbg !1420
  br label %111, !dbg !1421

88:                                               ; preds = %65
  %89 = load i32, ptr %56, align 8, !dbg !1422
  %90 = icmp slt i32 %89, 8, !dbg !1425
  %91 = trunc nuw nsw i64 %66 to i32
  %92 = select i1 %90, i32 0, i32 %91
    #dbg_value(i32 %92, !1373, !DIExpression(), !1374)
  %93 = getelementptr inbounds nuw %struct.Vec4, ptr %62, i64 %66, !dbg !1426
  %94 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1427
  %95 = getelementptr [13 x %struct.Vec4], ptr addrspace(271) %94, i32 %89, !dbg !1428
  %96 = getelementptr %struct.Vec4, ptr addrspace(271) %95, i32 %92, !dbg !1428
  %97 = getelementptr i8, ptr addrspace(271) %96, i32 1312, !dbg !1428
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !1429
  tail call void @Vec4_Scale(ptr noundef nonnull %93, ptr noundef %98, float noundef 0x3F70101000000000) #12, !dbg !1430
  %99 = getelementptr inbounds nuw %struct.Vec4, ptr %63, i64 %66, !dbg !1431
  %100 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1432
  %101 = load i32, ptr %56, align 8, !dbg !1433
  %102 = getelementptr [13 x %struct.Vec4], ptr addrspace(271) %100, i32 %101, !dbg !1434
  %103 = getelementptr %struct.Vec4, ptr addrspace(271) %102, i32 %92, !dbg !1434
  %104 = getelementptr i8, ptr addrspace(271) %103, i32 1376, !dbg !1434
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1435
  tail call void @Vec4_Scale(ptr noundef nonnull %99, ptr noundef %105, float noundef 0x3F70101000000000) #12, !dbg !1436
  %106 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1437
  %107 = load i32, ptr %56, align 8, !dbg !1438
  %108 = getelementptr [13 x %struct.Vec4], ptr addrspace(271) %106, i32 %107, !dbg !1439
  %109 = getelementptr %struct.Vec4, ptr addrspace(271) %108, i32 %92, !dbg !1439
  %110 = getelementptr i8, ptr addrspace(271) %109, i32 1440, !dbg !1439
  br label %111

111:                                              ; preds = %88, %70
  %112 = phi ptr addrspace(271) [ %87, %70 ], [ %110, %88 ]
  %113 = getelementptr inbounds nuw %struct.Vec4, ptr %64, i64 %66, !dbg !1440
  %114 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !1440
  tail call void @Vec4_Scale(ptr noundef nonnull %113, ptr noundef %114, float noundef 0x3F70101000000000) #12, !dbg !1440
  %115 = add nuw nsw i64 %66, 1, !dbg !1441
    #dbg_value(i64 %115, !1372, !DIExpression(), !1374)
  %116 = icmp eq i64 %115, 4, !dbg !1442
  br i1 %116, label %117, label %65, !dbg !1443, !llvm.loop !1444

117:                                              ; preds = %111
    #dbg_value(i32 0, !1370, !DIExpression(), !1374)
  ret void, !dbg !1447
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_Setup(ptr noundef initializes((16, 28)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1448 {
    #dbg_value(ptr %0, !1452, !DIExpression(), !1460)
    #dbg_value(i32 %1, !1453, !DIExpression(), !1460)
  %3 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %1) #12, !dbg !1461
    #dbg_value(i32 %3, !1454, !DIExpression(), !1460)
    #dbg_value(i32 %3, !1455, !DIExpression(), !1462)
  %4 = tail call i32 @BtlCharApi_GetAuraType(i32 noundef %1) #12, !dbg !1463
    #dbg_value(i32 %4, !1457, !DIExpression(), !1462)
    #dbg_value(i32 %1, !1458, !DIExpression(), !1462)
    #dbg_value(ptr %0, !1459, !DIExpression(), !1462)
  tail call void @EftAura_SetType(ptr noundef %0, i32 poison, i32 noundef %4, i32 poison) #13, !dbg !1464
  %5 = tail call float @BtlCharApi_GetHeight(i32 noundef %1) #12, !dbg !1465
  %6 = fdiv float %5, 0x4033599980000000, !dbg !1466
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1467
  %8 = fcmp olt float %6, 0x3FE6666660000000, !dbg !1468
  %9 = select i1 %8, float 0x3FE6666660000000, float %6, !dbg !1470
  store float %9, ptr %7, align 8, !dbg !1460
  %10 = tail call i32 @BtlCharApi_GetChara(i32 noundef %1) #12, !dbg !1471
  %11 = tail call float @Port_Beta8AuraMultiplier(i32 noundef %10) #12, !dbg !1472
  %12 = tail call float @Port_Beta8ChargeScale(i32 noundef %1) #12, !dbg !1473
  %13 = fmul float %11, %12, !dbg !1474
  %14 = load float, ptr %7, align 8, !dbg !1475
  %15 = fmul float %14, %13, !dbg !1476
  store float %15, ptr %7, align 8, !dbg !1477
  %16 = tail call i32 @Port_StoryExecutionAura(i32 noundef %1) #12, !dbg !1478
  %17 = icmp eq i32 %16, 0, !dbg !1481
  br i1 %17, label %21, label %18, !dbg !1482

18:                                               ; preds = %2
  %19 = load float, ptr %7, align 8, !dbg !1483
  %20 = fmul float %19, 0x3FD9999980000000, !dbg !1484
  store float %20, ptr %7, align 8, !dbg !1485
  br label %21, !dbg !1486

21:                                               ; preds = %18, %2
  %22 = tail call i32 @Port_StoryRescueAura(i32 noundef %1) #12, !dbg !1487
  %23 = icmp eq i32 %22, 0, !dbg !1490
  br i1 %23, label %27, label %24, !dbg !1491

24:                                               ; preds = %21
  %25 = load float, ptr %7, align 8, !dbg !1492
  %26 = fmul float %25, 0x3FE1999980000000, !dbg !1493
  store float %26, ptr %7, align 8, !dbg !1494
  br label %27, !dbg !1495

27:                                               ; preds = %24, %21
  ret void, !dbg !1496
}

; Function Attrs: noimplicitfloat
declare !dbg !1497 dso_local i32 @BtlCharApi_GetAuraType(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1498 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1501 dso_local float @Port_Beta8AuraMultiplier(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local i32 @BtlCharApi_GetChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1506 dso_local float @Port_Beta8ChargeScale(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1507 dso_local i32 @Port_StoryExecutionAura(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1510 dso_local i32 @Port_StoryRescueAura(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAuraTask_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1511 {
    #dbg_value(ptr %0, !1518, !DIExpression(), !1521)
    #dbg_value(ptr %1, !1519, !DIExpression(), !1521)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1522
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1523
    #dbg_value(ptr addrspace(271) %4, !1520, !DIExpression(), !1521)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1524
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 1296) #12, !dbg !1525
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !1526
  %8 = load i64, ptr %1, align 4, !dbg !1527
  store i64 %8, ptr addrspace(271) %7, align 4, !dbg !1527
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !1528
  store float 1.000000e+00, ptr addrspace(271) %9, align 8, !dbg !1529
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !1530
  store float 0.000000e+00, ptr addrspace(271) %10, align 8, !dbg !1531
  %11 = load i32, ptr addrspace(271) %4, align 8, !dbg !1532
  %12 = or i32 %11, 8, !dbg !1533
  store i32 %12, ptr addrspace(271) %4, align 8, !dbg !1534
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1535
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !1536
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !1537
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !1538
  %15 = load i32, ptr %1, align 4, !dbg !1539
  tail call void @EftAura_Setup(ptr noundef %5, i32 noundef %15) #13, !dbg !1540
  tail call void @EftAura_Start(ptr noundef %5, ptr noundef nonnull %1, i32 noundef 1) #12, !dbg !1541
  ret void, !dbg !1542
}

; Function Attrs: noimplicitfloat
declare !dbg !1543 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1546 dso_local void @EftAura_Start(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAuraTask_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1551 {
    #dbg_value(ptr %0, !1555, !DIExpression(), !1558)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1559
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1560
    #dbg_value(ptr addrspace(271) %3, !1556, !DIExpression(), !1558)
  store i32 0, ptr addrspace(271) %3, align 8, !dbg !1561
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !1562
    #dbg_value(ptr addrspace(271) %4, !1557, !DIExpression(), !1558)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1563
  tail call void @EftAura_FreeFlames(i32 noundef %5) #12, !dbg !1564
  %6 = load i32, ptr addrspace(271) %4, align 4, !dbg !1565
  tail call void @EftAura_FreeSparks(i32 noundef %6) #12, !dbg !1566
  %7 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1567
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1168, !dbg !1568
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !1568
  %10 = load i32, ptr addrspace(271) %4, align 4, !dbg !1569
  %11 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %9, i32 %10, !dbg !1570
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !1571
  ret void, !dbg !1572
}

; Function Attrs: noimplicitfloat
declare !dbg !1573 dso_local void @EftAura_FreeFlames(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1574 dso_local void @EftAura_FreeSparks(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAuraTask_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1575 {
    #dbg_value(ptr %0, !1577, !DIExpression(), !1581)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1582
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1583
    #dbg_value(ptr addrspace(271) %3, !1578, !DIExpression(), !1581)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !1584
    #dbg_value(ptr addrspace(271) %4, !1579, !DIExpression(), !1581)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1585
  %6 = tail call i32 @BtlCharApi_IsModelNew(i32 noundef %5) #12, !dbg !1587
  %7 = icmp eq i32 %6, 0, !dbg !1588
  br i1 %7, label %11, label %8, !dbg !1589

8:                                                ; preds = %1
  %9 = load i32, ptr addrspace(271) %3, align 8, !dbg !1590
  %10 = or i32 %9, 64, !dbg !1592
  store i32 %10, ptr addrspace(271) %3, align 8, !dbg !1593
  br label %11, !dbg !1594

11:                                               ; preds = %8, %1
  %12 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1595
  %13 = load i32, ptr addrspace(271) %4, align 4, !dbg !1596
  tail call void @EftAura_Setup(ptr noundef %12, i32 noundef %13) #13, !dbg !1597
  %14 = load i32, ptr addrspace(271) %3, align 8, !dbg !1598
  %15 = and i32 %14, -65, !dbg !1599
  store i32 %15, ptr addrspace(271) %3, align 8, !dbg !1600
  %16 = tail call ptr @Battle_GetWork() #12, !dbg !1601
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 6640, !dbg !1603
  %18 = load i64, ptr %17, align 8, !dbg !1603
  %19 = and i64 %18, 256, !dbg !1604
  %20 = icmp eq i64 %19, 0, !dbg !1605
  br i1 %20, label %21, label %341, !dbg !1606

21:                                               ; preds = %11
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 816
    #dbg_value(i32 0, !1580, !DIExpression(), !1581)
  %23 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %24 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1188, !dbg !1612
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1612
  %27 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %23, i32 noundef %26, ptr noundef %27) #12, !dbg !1614
    #dbg_value(i32 1, !1580, !DIExpression(), !1581)
  %28 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %29 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1196, !dbg !1612
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1612
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 832, !dbg !1615
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %28, i32 noundef %31, ptr noundef %33) #12, !dbg !1614
    #dbg_value(i32 2, !1580, !DIExpression(), !1581)
  %34 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %35 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1204, !dbg !1612
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1612
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 848, !dbg !1615
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %34, i32 noundef %37, ptr noundef %39) #12, !dbg !1614
    #dbg_value(i32 3, !1580, !DIExpression(), !1581)
  %40 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %41 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1212, !dbg !1612
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1612
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 864, !dbg !1615
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %40, i32 noundef %43, ptr noundef %45) #12, !dbg !1614
    #dbg_value(i32 4, !1580, !DIExpression(), !1581)
  %46 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %47 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1220, !dbg !1612
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1612
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 880, !dbg !1615
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %46, i32 noundef %49, ptr noundef %51) #12, !dbg !1614
    #dbg_value(i32 5, !1580, !DIExpression(), !1581)
  %52 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %53 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1228, !dbg !1612
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1612
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 896, !dbg !1615
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %52, i32 noundef %55, ptr noundef %57) #12, !dbg !1614
    #dbg_value(i32 6, !1580, !DIExpression(), !1581)
  %58 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %59 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 1236, !dbg !1612
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1612
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 912, !dbg !1615
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %58, i32 noundef %61, ptr noundef %63) #12, !dbg !1614
    #dbg_value(i32 7, !1580, !DIExpression(), !1581)
  %64 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %65 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 1244, !dbg !1612
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1612
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 928, !dbg !1615
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %64, i32 noundef %67, ptr noundef %69) #12, !dbg !1614
    #dbg_value(i32 8, !1580, !DIExpression(), !1581)
  %70 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %71 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 1252, !dbg !1612
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1612
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 944, !dbg !1615
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %70, i32 noundef %73, ptr noundef %75) #12, !dbg !1614
    #dbg_value(i32 9, !1580, !DIExpression(), !1581)
  %76 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %77 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 1260, !dbg !1612
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1612
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 960, !dbg !1615
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %76, i32 noundef %79, ptr noundef %81) #12, !dbg !1614
    #dbg_value(i32 10, !1580, !DIExpression(), !1581)
  %82 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %83 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1268, !dbg !1612
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1612
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 976, !dbg !1615
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %82, i32 noundef %85, ptr noundef %87) #12, !dbg !1614
    #dbg_value(i32 11, !1580, !DIExpression(), !1581)
  %88 = load i32, ptr addrspace(271) %4, align 4, !dbg !1607
  %89 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1611
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 1276, !dbg !1612
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1612
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 992, !dbg !1615
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !1613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %88, i32 noundef %91, ptr noundef %93) #12, !dbg !1614
    #dbg_value(i32 12, !1580, !DIExpression(), !1581)
  %94 = load i32, ptr addrspace(271) %4, align 4, !dbg !1616
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !1617
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !1618
  tail call void @BtlCharApi_GetNodePos(i32 noundef %94, i32 noundef 3, ptr noundef %96) #12, !dbg !1619
  %97 = load i32, ptr addrspace(271) %4, align 4, !dbg !1620
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 784, !dbg !1621
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !1622
  tail call void @BtlCharApi_GetNodePos(i32 noundef %97, i32 noundef 48, ptr noundef %99) #12, !dbg !1623
  %100 = load i32, ptr addrspace(271) %4, align 4, !dbg !1624
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 800, !dbg !1625
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !1626
  tail call void @BtlCharApi_GetNodePos(i32 noundef %100, i32 noundef 17, ptr noundef %102) #12, !dbg !1627
    #dbg_value(i32 0, !1580, !DIExpression(), !1581)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144
  %104 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %105 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 1040, !dbg !1632
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !1633
  %108 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %104, i32 noundef %107, ptr noundef %108) #12, !dbg !1635
    #dbg_value(i32 1, !1580, !DIExpression(), !1581)
  %109 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %110 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 1052, !dbg !1636
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !1633
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !1637
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %109, i32 noundef %112, ptr noundef %114) #12, !dbg !1635
    #dbg_value(i32 2, !1580, !DIExpression(), !1581)
  %115 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %116 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 1064, !dbg !1636
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !1633
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !1637
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %115, i32 noundef %118, ptr noundef %120) #12, !dbg !1635
    #dbg_value(i32 3, !1580, !DIExpression(), !1581)
  %121 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %122 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 1076, !dbg !1636
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !1633
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !1637
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %121, i32 noundef %124, ptr noundef %126) #12, !dbg !1635
    #dbg_value(i32 4, !1580, !DIExpression(), !1581)
  %127 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %128 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 1088, !dbg !1636
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !1633
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !1637
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %127, i32 noundef %130, ptr noundef %132) #12, !dbg !1635
    #dbg_value(i32 5, !1580, !DIExpression(), !1581)
  %133 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %134 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 1100, !dbg !1636
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !1633
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !1637
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %133, i32 noundef %136, ptr noundef %138) #12, !dbg !1635
    #dbg_value(i32 6, !1580, !DIExpression(), !1581)
  %139 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %140 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1112, !dbg !1636
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !1633
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !1637
  %144 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %139, i32 noundef %142, ptr noundef %144) #12, !dbg !1635
    #dbg_value(i32 7, !1580, !DIExpression(), !1581)
  %145 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %146 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 1124, !dbg !1636
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !1633
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 256, !dbg !1637
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %145, i32 noundef %148, ptr noundef %150) #12, !dbg !1635
    #dbg_value(i32 8, !1580, !DIExpression(), !1581)
  %151 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %152 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 1136, !dbg !1636
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !1633
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 272, !dbg !1637
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %151, i32 noundef %154, ptr noundef %156) #12, !dbg !1635
    #dbg_value(i32 9, !1580, !DIExpression(), !1581)
  %157 = load i32, ptr addrspace(271) %4, align 4, !dbg !1628
  %158 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1631
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 1148, !dbg !1636
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !1633
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 288, !dbg !1637
  %162 = addrspacecast ptr addrspace(271) %161 to ptr, !dbg !1634
  tail call void @BtlCharApi_GetNodePos(i32 noundef %157, i32 noundef %160, ptr noundef %162) #12, !dbg !1635
    #dbg_value(i32 10, !1580, !DIExpression(), !1581)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 464
    #dbg_value(i32 0, !1580, !DIExpression(), !1581)
  %164 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %165 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 1044, !dbg !1642
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !1642
  %168 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %164, i32 noundef %167, ptr noundef %168) #12, !dbg !1644
    #dbg_value(i32 1, !1580, !DIExpression(), !1581)
  %169 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %170 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 1056, !dbg !1642
  %172 = load i32, ptr addrspace(271) %171, align 4, !dbg !1642
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 480, !dbg !1645
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %169, i32 noundef %172, ptr noundef %174) #12, !dbg !1644
    #dbg_value(i32 2, !1580, !DIExpression(), !1581)
  %175 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %176 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1068, !dbg !1642
  %178 = load i32, ptr addrspace(271) %177, align 4, !dbg !1642
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 496, !dbg !1645
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %175, i32 noundef %178, ptr noundef %180) #12, !dbg !1644
    #dbg_value(i32 3, !1580, !DIExpression(), !1581)
  %181 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %182 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 1080, !dbg !1642
  %184 = load i32, ptr addrspace(271) %183, align 4, !dbg !1642
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 512, !dbg !1645
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %181, i32 noundef %184, ptr noundef %186) #12, !dbg !1644
    #dbg_value(i32 4, !1580, !DIExpression(), !1581)
  %187 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %188 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 1092, !dbg !1642
  %190 = load i32, ptr addrspace(271) %189, align 4, !dbg !1642
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 528, !dbg !1645
  %192 = addrspacecast ptr addrspace(271) %191 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %187, i32 noundef %190, ptr noundef %192) #12, !dbg !1644
    #dbg_value(i32 5, !1580, !DIExpression(), !1581)
  %193 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %194 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 1104, !dbg !1642
  %196 = load i32, ptr addrspace(271) %195, align 4, !dbg !1642
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 544, !dbg !1645
  %198 = addrspacecast ptr addrspace(271) %197 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %193, i32 noundef %196, ptr noundef %198) #12, !dbg !1644
    #dbg_value(i32 6, !1580, !DIExpression(), !1581)
  %199 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %200 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 1116, !dbg !1642
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1642
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 560, !dbg !1645
  %204 = addrspacecast ptr addrspace(271) %203 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %199, i32 noundef %202, ptr noundef %204) #12, !dbg !1644
    #dbg_value(i32 7, !1580, !DIExpression(), !1581)
  %205 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %206 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 1128, !dbg !1642
  %208 = load i32, ptr addrspace(271) %207, align 4, !dbg !1642
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 576, !dbg !1645
  %210 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %205, i32 noundef %208, ptr noundef %210) #12, !dbg !1644
    #dbg_value(i32 8, !1580, !DIExpression(), !1581)
  %211 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %212 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 1140, !dbg !1642
  %214 = load i32, ptr addrspace(271) %213, align 4, !dbg !1642
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 592, !dbg !1645
  %216 = addrspacecast ptr addrspace(271) %215 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %211, i32 noundef %214, ptr noundef %216) #12, !dbg !1644
    #dbg_value(i32 9, !1580, !DIExpression(), !1581)
  %217 = load i32, ptr addrspace(271) %4, align 4, !dbg !1638
  %218 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1641
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 1152, !dbg !1642
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1642
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 608, !dbg !1645
  %222 = addrspacecast ptr addrspace(271) %221 to ptr, !dbg !1643
  tail call void @BtlCharApi_GetNodePos(i32 noundef %217, i32 noundef %220, ptr noundef %222) #12, !dbg !1644
    #dbg_value(i32 10, !1580, !DIExpression(), !1581)
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 624
    #dbg_value(i32 0, !1580, !DIExpression(), !1581)
  %224 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %225 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 1048, !dbg !1650
  %227 = load i32, ptr addrspace(271) %226, align 4, !dbg !1650
  %228 = addrspacecast ptr addrspace(271) %223 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %224, i32 noundef %227, ptr noundef %228) #12, !dbg !1652
    #dbg_value(i32 1, !1580, !DIExpression(), !1581)
  %229 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %230 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 1060, !dbg !1650
  %232 = load i32, ptr addrspace(271) %231, align 4, !dbg !1650
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 640, !dbg !1653
  %234 = addrspacecast ptr addrspace(271) %233 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %229, i32 noundef %232, ptr noundef %234) #12, !dbg !1652
    #dbg_value(i32 2, !1580, !DIExpression(), !1581)
  %235 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %236 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 1072, !dbg !1650
  %238 = load i32, ptr addrspace(271) %237, align 4, !dbg !1650
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 656, !dbg !1653
  %240 = addrspacecast ptr addrspace(271) %239 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %235, i32 noundef %238, ptr noundef %240) #12, !dbg !1652
    #dbg_value(i32 3, !1580, !DIExpression(), !1581)
  %241 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %242 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 1084, !dbg !1650
  %244 = load i32, ptr addrspace(271) %243, align 4, !dbg !1650
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 672, !dbg !1653
  %246 = addrspacecast ptr addrspace(271) %245 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %241, i32 noundef %244, ptr noundef %246) #12, !dbg !1652
    #dbg_value(i32 4, !1580, !DIExpression(), !1581)
  %247 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %248 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 1096, !dbg !1650
  %250 = load i32, ptr addrspace(271) %249, align 4, !dbg !1650
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 688, !dbg !1653
  %252 = addrspacecast ptr addrspace(271) %251 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %247, i32 noundef %250, ptr noundef %252) #12, !dbg !1652
    #dbg_value(i32 5, !1580, !DIExpression(), !1581)
  %253 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %254 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 1108, !dbg !1650
  %256 = load i32, ptr addrspace(271) %255, align 4, !dbg !1650
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 704, !dbg !1653
  %258 = addrspacecast ptr addrspace(271) %257 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %253, i32 noundef %256, ptr noundef %258) #12, !dbg !1652
    #dbg_value(i32 6, !1580, !DIExpression(), !1581)
  %259 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %260 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 1120, !dbg !1650
  %262 = load i32, ptr addrspace(271) %261, align 4, !dbg !1650
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 720, !dbg !1653
  %264 = addrspacecast ptr addrspace(271) %263 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %259, i32 noundef %262, ptr noundef %264) #12, !dbg !1652
    #dbg_value(i32 7, !1580, !DIExpression(), !1581)
  %265 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %266 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 1132, !dbg !1650
  %268 = load i32, ptr addrspace(271) %267, align 4, !dbg !1650
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 736, !dbg !1653
  %270 = addrspacecast ptr addrspace(271) %269 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %265, i32 noundef %268, ptr noundef %270) #12, !dbg !1652
    #dbg_value(i32 8, !1580, !DIExpression(), !1581)
  %271 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %272 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 1144, !dbg !1650
  %274 = load i32, ptr addrspace(271) %273, align 4, !dbg !1650
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 752, !dbg !1653
  %276 = addrspacecast ptr addrspace(271) %275 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %271, i32 noundef %274, ptr noundef %276) #12, !dbg !1652
    #dbg_value(i32 9, !1580, !DIExpression(), !1581)
  %277 = load i32, ptr addrspace(271) %4, align 4, !dbg !1646
  %278 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1649
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 1156, !dbg !1650
  %280 = load i32, ptr addrspace(271) %279, align 4, !dbg !1650
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 768, !dbg !1653
  %282 = addrspacecast ptr addrspace(271) %281 to ptr, !dbg !1651
  tail call void @BtlCharApi_GetNodePos(i32 noundef %277, i32 noundef %280, ptr noundef %282) #12, !dbg !1652
    #dbg_value(i32 10, !1580, !DIExpression(), !1581)
  %283 = load i32, ptr addrspace(271) %3, align 8, !dbg !1654
  %284 = and i32 %283, 8, !dbg !1656
  %285 = icmp eq i32 %284, 0, !dbg !1657
  br i1 %285, label %311, label %286, !dbg !1658

286:                                              ; preds = %21
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !1659
  %288 = addrspacecast ptr addrspace(271) %287 to ptr, !dbg !1661
  tail call void @Vec4_Copy(ptr noundef %288, ptr noundef %96) #12, !dbg !1662
    #dbg_value(i32 0, !1580, !DIExpression(), !1581)
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 304
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %290, ptr noundef %108) #12, !dbg !1666
    #dbg_value(i32 1, !1580, !DIExpression(), !1581)
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !1667
  %292 = addrspacecast ptr addrspace(271) %291 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %292, ptr noundef %114) #12, !dbg !1666
    #dbg_value(i32 2, !1580, !DIExpression(), !1581)
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 336, !dbg !1667
  %294 = addrspacecast ptr addrspace(271) %293 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %294, ptr noundef %120) #12, !dbg !1666
    #dbg_value(i32 3, !1580, !DIExpression(), !1581)
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 352, !dbg !1667
  %296 = addrspacecast ptr addrspace(271) %295 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %296, ptr noundef %126) #12, !dbg !1666
    #dbg_value(i32 4, !1580, !DIExpression(), !1581)
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 368, !dbg !1667
  %298 = addrspacecast ptr addrspace(271) %297 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %298, ptr noundef %132) #12, !dbg !1666
    #dbg_value(i32 5, !1580, !DIExpression(), !1581)
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 384, !dbg !1667
  %300 = addrspacecast ptr addrspace(271) %299 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %300, ptr noundef %138) #12, !dbg !1666
    #dbg_value(i32 6, !1580, !DIExpression(), !1581)
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 400, !dbg !1667
  %302 = addrspacecast ptr addrspace(271) %301 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %302, ptr noundef %144) #12, !dbg !1666
    #dbg_value(i32 7, !1580, !DIExpression(), !1581)
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 416, !dbg !1667
  %304 = addrspacecast ptr addrspace(271) %303 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %304, ptr noundef %150) #12, !dbg !1666
    #dbg_value(i32 8, !1580, !DIExpression(), !1581)
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 432, !dbg !1667
  %306 = addrspacecast ptr addrspace(271) %305 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %306, ptr noundef %156) #12, !dbg !1666
    #dbg_value(i32 9, !1580, !DIExpression(), !1581)
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 448, !dbg !1667
  %308 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !1663
  tail call void @Vec4_Copy(ptr noundef %308, ptr noundef %162) #12, !dbg !1666
    #dbg_value(i32 10, !1580, !DIExpression(), !1581)
  %309 = load i32, ptr addrspace(271) %3, align 8, !dbg !1668
  %310 = and i32 %309, -9, !dbg !1669
  store i32 %310, ptr addrspace(271) %3, align 8, !dbg !1670
  br label %311, !dbg !1671

311:                                              ; preds = %21, %286
  %312 = load i32, ptr addrspace(271) %4, align 4, !dbg !1672
  tail call void @EftAura_UpdateState(ptr noundef %12, i32 noundef %312) #12, !dbg !1673
  %313 = load i32, ptr addrspace(271) %4, align 4, !dbg !1674
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1288, !dbg !1675
  %315 = addrspacecast ptr addrspace(271) %314 to ptr, !dbg !1676
  tail call void @EftAura_UpdateSparks(ptr noundef %12, i32 noundef %313, ptr noundef %315) #12, !dbg !1677
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !1678
  %317 = addrspacecast ptr addrspace(271) %316 to ptr, !dbg !1679
  tail call void @Vec4_Copy(ptr noundef %317, ptr noundef %96) #12, !dbg !1680
    #dbg_value(i32 0, !1580, !DIExpression(), !1581)
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 304
  %319 = addrspacecast ptr addrspace(271) %318 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %319, ptr noundef %108) #12, !dbg !1684
    #dbg_value(i32 1, !1580, !DIExpression(), !1581)
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !1685
  %321 = addrspacecast ptr addrspace(271) %320 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %321, ptr noundef %114) #12, !dbg !1684
    #dbg_value(i32 2, !1580, !DIExpression(), !1581)
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 336, !dbg !1685
  %323 = addrspacecast ptr addrspace(271) %322 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %323, ptr noundef %120) #12, !dbg !1684
    #dbg_value(i32 3, !1580, !DIExpression(), !1581)
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 352, !dbg !1685
  %325 = addrspacecast ptr addrspace(271) %324 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %325, ptr noundef %126) #12, !dbg !1684
    #dbg_value(i32 4, !1580, !DIExpression(), !1581)
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 368, !dbg !1685
  %327 = addrspacecast ptr addrspace(271) %326 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %327, ptr noundef %132) #12, !dbg !1684
    #dbg_value(i32 5, !1580, !DIExpression(), !1581)
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 384, !dbg !1685
  %329 = addrspacecast ptr addrspace(271) %328 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %329, ptr noundef %138) #12, !dbg !1684
    #dbg_value(i32 6, !1580, !DIExpression(), !1581)
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 400, !dbg !1685
  %331 = addrspacecast ptr addrspace(271) %330 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %331, ptr noundef %144) #12, !dbg !1684
    #dbg_value(i32 7, !1580, !DIExpression(), !1581)
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 416, !dbg !1685
  %333 = addrspacecast ptr addrspace(271) %332 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %333, ptr noundef %150) #12, !dbg !1684
    #dbg_value(i32 8, !1580, !DIExpression(), !1581)
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 432, !dbg !1685
  %335 = addrspacecast ptr addrspace(271) %334 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %335, ptr noundef %156) #12, !dbg !1684
    #dbg_value(i32 9, !1580, !DIExpression(), !1581)
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 448, !dbg !1685
  %337 = addrspacecast ptr addrspace(271) %336 to ptr, !dbg !1681
  tail call void @Vec4_Copy(ptr noundef %337, ptr noundef %162) #12, !dbg !1684
    #dbg_value(i32 10, !1580, !DIExpression(), !1581)
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !1686
  %339 = load i32, ptr addrspace(271) %338, align 8, !dbg !1687
  %340 = add nsw i32 %339, 1, !dbg !1688
  store i32 %340, ptr addrspace(271) %338, align 8, !dbg !1689
  br label %341, !dbg !1690

341:                                              ; preds = %311, %11
  %342 = load i32, ptr addrspace(271) %3, align 8, !dbg !1691
  %343 = and i32 %342, 2, !dbg !1693
  %344 = icmp eq i32 %343, 0, !dbg !1694
  br i1 %344, label %346, label %345, !dbg !1695

345:                                              ; preds = %341
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !1696
  br label %347, !dbg !1698

346:                                              ; preds = %341
  tail call void @EftAura_UpdateTextures(ptr noundef %12) #13, !dbg !1699
  br label %347

347:                                              ; preds = %346, %345
  ret void, !dbg !1701
}

; Function Attrs: noimplicitfloat
declare !dbg !1702 dso_local i32 @BtlCharApi_IsModelNew(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1703 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1715 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1716 dso_local void @EftAura_UpdateState(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1719 dso_local void @EftAura_UpdateSparks(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1722 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAuraTask_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !1723 {
    #dbg_value(ptr %0, !1725, !DIExpression(), !1726)
  %2 = tail call ptr @Battle_GetWork() #12, !dbg !1727
  ret void, !dbg !1729
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAuraTask_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1730 {
    #dbg_value(ptr %0, !1732, !DIExpression(), !1733)
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !1734
  ret void, !dbg !1735
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAuraTask_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1736 {
    #dbg_value(ptr %0, !1738, !DIExpression(), !1742)
    #dbg_value(float 1.000000e+00, !1739, !DIExpression(), !1742)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1743
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1744
    #dbg_value(ptr addrspace(271) %3, !1740, !DIExpression(), !1742)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !1745
    #dbg_value(ptr addrspace(271) %4, !1741, !DIExpression(), !1742)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1746
  %6 = tail call i32 @BtlCharApi_IsHidden(i32 noundef %5) #12, !dbg !1748
  %7 = icmp eq i32 %6, 0, !dbg !1749
  br i1 %7, label %8, label %44, !dbg !1750

8:                                                ; preds = %1
  %9 = load i32, ptr addrspace(271) %3, align 8, !dbg !1751
  %10 = and i32 %9, 4, !dbg !1753
  %11 = icmp eq i32 %10, 0, !dbg !1754
  br i1 %11, label %12, label %44, !dbg !1755

12:                                               ; preds = %8
  %13 = load i32, ptr addrspace(271) %4, align 4, !dbg !1756
  %14 = tail call i32 @BtlCharApi_IsCamShown(i32 noundef %13) #12, !dbg !1758
  %15 = icmp eq i32 %14, 0, !dbg !1759
  br i1 %15, label %21, label %16, !dbg !1760

16:                                               ; preds = %12
  %17 = load i32, ptr addrspace(271) %4, align 4, !dbg !1761
  %18 = tail call i32 @BtlCharApi_ObjTestFlagBit21(i32 noundef %17) #12, !dbg !1762
  %19 = icmp eq i32 %18, 0, !dbg !1763
  %20 = select i1 %19, float 1.000000e+00, float 0x3FD3333320000000, !dbg !1764
  br label %21, !dbg !1764

21:                                               ; preds = %16, %12
  %22 = phi float [ 1.000000e+00, %12 ], [ %20, %16 ], !dbg !1742
    #dbg_value(float %22, !1739, !DIExpression(), !1742)
  %23 = load i32, ptr addrspace(271) %4, align 4, !dbg !1765
  %24 = tail call i32 @BtlCharApi_IsInTechnique(i32 noundef %23) #12, !dbg !1767
  %25 = icmp eq i32 %24, 0, !dbg !1768
  br i1 %25, label %26, label %44, !dbg !1769

26:                                               ; preds = %21
  %27 = load i32, ptr addrspace(271) %4, align 4, !dbg !1770
  %28 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %27) #12, !dbg !1772
  %29 = icmp eq i32 %28, 0, !dbg !1773
  br i1 %29, label %30, label %44, !dbg !1774

30:                                               ; preds = %26
  %31 = load i32, ptr addrspace(271) %4, align 4, !dbg !1775
  %32 = tail call i32 @EftGlow_IsActive(i32 noundef %31) #12, !dbg !1777
  %33 = icmp eq i32 %32, 0, !dbg !1778
  br i1 %33, label %34, label %44, !dbg !1779

34:                                               ; preds = %30
  %35 = load i32, ptr addrspace(271) %3, align 8, !dbg !1780
  %36 = and i32 %35, 32, !dbg !1782
  %37 = icmp eq i32 %36, 0, !dbg !1783
  br i1 %37, label %38, label %44, !dbg !1784

38:                                               ; preds = %34
  tail call void @Vu0Cur_Push() #12, !dbg !1785
  %39 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1786
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 320, !dbg !1787
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1788
  tail call void @Vu0Cur_LoadMtx(ptr noundef %41) #12, !dbg !1789
  %42 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1790
  %43 = load i32, ptr addrspace(271) %4, align 4, !dbg !1791
  tail call void @EftAura_DrawFlames(ptr noundef %42, i32 noundef %43, float noundef %22) #13, !dbg !1792
  tail call void @Vu0Cur_Pop() #12, !dbg !1793
  br label %44, !dbg !1794

44:                                               ; preds = %34, %30, %26, %21, %8, %1, %38
  ret void, !dbg !1795
}

; Function Attrs: noimplicitfloat
declare !dbg !1796 dso_local i32 @BtlCharApi_IsHidden(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1797 dso_local i32 @BtlCharApi_IsCamShown(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1798 dso_local i32 @BtlCharApi_ObjTestFlagBit21(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1799 dso_local i32 @BtlCharApi_IsInTechnique(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1800 dso_local i32 @BtlCharApi_IsInRushSequence(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1801 dso_local i32 @EftGlow_IsActive(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1802 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1805 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1808 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAuraMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1809 {
    #dbg_value(ptr %0, !1811, !DIExpression(), !1825)
    #dbg_value(i64 1184, !1813, !DIExpression(), !1826)
  %2 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1827
    #dbg_value(i32 %2, !1815, !DIExpression(), !1826)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 1184) #12, !dbg !1828
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1829
  store ptr addrspace(271) %4, ptr @gEftAuraPool, align 4, !dbg !1830
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 1184) #12, !dbg !1831
  %6 = tail call i32 @BtlScene_GetCharCount() #12, !dbg !1832
  %7 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1833
  store i32 %6, ptr addrspace(271) %7, align 8, !dbg !1834
  %8 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1835
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !1836
  %10 = mul nsw i32 %9, 50, !dbg !1837
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1838
  store i32 %10, ptr addrspace(271) %11, align 4, !dbg !1839
  %12 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1840
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !1841
  %14 = mul nsw i32 %13, 18, !dbg !1842
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !1843
  store i32 %14, ptr addrspace(271) %15, align 8, !dbg !1844
  %16 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1845
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !1846
  store ptr addrspace(271) null, ptr addrspace(271) %17, align 8, !dbg !1847
  %18 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1848
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 20, !dbg !1849
  store ptr addrspace(271) null, ptr addrspace(271) %19, align 4, !dbg !1850
  %20 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1851
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 36, !dbg !1852
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !1853
  %22 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1854
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !1855
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1855
  %25 = mul i32 %24, 208, !dbg !1856
    #dbg_value(i32 %24, !1816, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 208, DW_OP_mul, DW_OP_stack_value), !1857)
  %26 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1858
    #dbg_value(i32 %26, !1818, !DIExpression(), !1857)
  %27 = tail call ptr @BtlPool_Alloc(i32 noundef %26, i32 noundef %25) #12, !dbg !1859
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !1860
  %29 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1861
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !1862
  store ptr addrspace(271) %28, ptr addrspace(271) %30, align 4, !dbg !1863
  %31 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1864
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 12, !dbg !1865
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !1865
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1866
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !1867
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1867
  %37 = mul i32 %36, 208, !dbg !1868
  %38 = tail call ptr @memset(ptr noundef %34, i32 noundef 0, i32 noundef %37) #12, !dbg !1869
  %39 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1870
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 28, !dbg !1871
  store ptr addrspace(271) null, ptr addrspace(271) %40, align 4, !dbg !1872
  %41 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1873
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 32, !dbg !1874
  store ptr addrspace(271) null, ptr addrspace(271) %42, align 8, !dbg !1875
  %43 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1876
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 40, !dbg !1877
  store i32 0, ptr addrspace(271) %44, align 8, !dbg !1878
  %45 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1879
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 8, !dbg !1880
  %47 = load i32, ptr addrspace(271) %46, align 8, !dbg !1880
  %48 = mul i32 %47, 176, !dbg !1881
    #dbg_value(i32 %47, !1819, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 176, DW_OP_mul, DW_OP_stack_value), !1882)
  %49 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1883
    #dbg_value(i32 %49, !1821, !DIExpression(), !1882)
  %50 = tail call ptr @BtlPool_Alloc(i32 noundef %49, i32 noundef %48) #12, !dbg !1884
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !1885
  %52 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1886
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 24, !dbg !1887
  store ptr addrspace(271) %51, ptr addrspace(271) %53, align 8, !dbg !1888
  %54 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1889
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 24, !dbg !1890
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 8, !dbg !1890
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1891
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 8, !dbg !1892
  %59 = load i32, ptr addrspace(271) %58, align 8, !dbg !1892
  %60 = mul i32 %59, 176, !dbg !1893
  %61 = tail call ptr @memset(ptr noundef %57, i32 noundef 0, i32 noundef %60) #12, !dbg !1894
  %62 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1895
  %63 = load i32, ptr addrspace(271) %62, align 8, !dbg !1896
  %64 = shl nsw i32 %63, 2, !dbg !1897
    #dbg_value(i32 %64, !1822, !DIExpression(), !1898)
  %65 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1899
    #dbg_value(i32 %65, !1824, !DIExpression(), !1898)
  %66 = tail call ptr @BtlPool_Alloc(i32 noundef %65, i32 noundef %64) #12, !dbg !1900
  %67 = addrspacecast ptr %66 to ptr addrspace(271), !dbg !1901
  %68 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1902
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 1168, !dbg !1903
  store ptr addrspace(271) %67, ptr addrspace(271) %69, align 8, !dbg !1904
  %70 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1905
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 1168, !dbg !1906
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 8, !dbg !1906
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !1907
  %74 = load i32, ptr addrspace(271) %70, align 8, !dbg !1908
  %75 = shl nsw i32 %74, 2, !dbg !1909
  %76 = tail call ptr @memset(ptr noundef %73, i32 noundef 0, i32 noundef %75) #12, !dbg !1910
  %77 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 3) #12, !dbg !1911
  %78 = addrspacecast ptr %77 to ptr addrspace(271), !dbg !1912
  %79 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1913
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 80, !dbg !1914
  store ptr addrspace(271) %78, ptr addrspace(271) %80, align 8, !dbg !1915
  %81 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 2) #12, !dbg !1916
  %82 = addrspacecast ptr %81 to ptr addrspace(271), !dbg !1917
  %83 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1918
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 640, !dbg !1919
  store ptr addrspace(271) %82, ptr addrspace(271) %84, align 8, !dbg !1920
    #dbg_value(i32 0, !1812, !DIExpression(), !1825)
  %85 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1921
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 88, !dbg !1924
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1925
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 80, !dbg !1926
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 8, !dbg !1926
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1927
  tail call void @EftTexSet_Load32(ptr noundef %87, ptr noundef %90) #12, !dbg !1928
    #dbg_value(i32 1, !1812, !DIExpression(), !1825)
  %91 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1921
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 648, !dbg !1924
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !1925
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 640, !dbg !1926
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 8, !dbg !1926
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !1927
  tail call void @EftTexSet_Load32(ptr noundef %93, ptr noundef %96) #12, !dbg !1928
    #dbg_value(i32 2, !1812, !DIExpression(), !1825)
  %97 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 1) #12, !dbg !1929
  %98 = addrspacecast ptr %97 to ptr addrspace(271), !dbg !1930
  %99 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1931
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 1180, !dbg !1932
  store ptr addrspace(271) %98, ptr addrspace(271) %100, align 4, !dbg !1933
  %101 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1934
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 1180, !dbg !1935
  %103 = load ptr addrspace(271), ptr addrspace(271) %102, align 4, !dbg !1936
  store ptr addrspace(271) %103, ptr @gEftAuraCfg, align 4, !dbg !1937
  store ptr addrspace(271) %103, ptr @gEftAuraPrm, align 4, !dbg !1938
    #dbg_value(i32 0, !1812, !DIExpression(), !1825)
  %104 = load i32, ptr addrspace(271) %101, align 8, !dbg !1939
  %105 = icmp sgt i32 %104, 0, !dbg !1941
  br i1 %105, label %106, label %116, !dbg !1942

106:                                              ; preds = %1, %106
  %107 = phi ptr addrspace(271) [ %113, %106 ], [ %101, %1 ]
  %108 = phi i32 [ %112, %106 ], [ 0, %1 ]
    #dbg_value(i32 %108, !1812, !DIExpression(), !1825)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 1168, !dbg !1943
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 8, !dbg !1943
  %111 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %110, i32 %108, !dbg !1945
  store ptr addrspace(271) null, ptr addrspace(271) %111, align 4, !dbg !1946
  %112 = add nuw nsw i32 %108, 1, !dbg !1947
    #dbg_value(i32 %112, !1812, !DIExpression(), !1825)
  %113 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1948
  %114 = load i32, ptr addrspace(271) %113, align 8, !dbg !1939
  %115 = icmp slt i32 %112, %114, !dbg !1949
  br i1 %115, label %106, label %116, !dbg !1950, !llvm.loop !1951

116:                                              ; preds = %106, %1
  %117 = phi i32 [ %104, %1 ], [ %114, %106 ], !dbg !1939
  %118 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef %117, i32 noundef 1296) #12, !dbg !1954
  %119 = addrspacecast ptr %118 to ptr addrspace(271), !dbg !1955
  store ptr addrspace(271) %119, ptr @gEftAuraTaskList, align 4, !dbg !1956
  ret void, !dbg !1957
}

; Function Attrs: noimplicitfloat
declare !dbg !1958 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1959 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1962 dso_local i32 @BtlScene_GetCharCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1963 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1966 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1970 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAuraMgr_Term() local_unnamed_addr #0 !dbg !1973 {
  %1 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2007
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1168, !dbg !2008
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !2009
    #dbg_value(ptr addrspace(271) %3, !1975, !DIExpression(), !2010)
  %4 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !2011
    #dbg_value(i32 %4, !1977, !DIExpression(), !2010)
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2012
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #12, !dbg !2013
  %6 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2014
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !2015
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2016
    #dbg_value(ptr addrspace(271) %8, !1978, !DIExpression(), !2017)
  %9 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !2018
    #dbg_value(i32 %9, !1980, !DIExpression(), !2017)
  %10 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !2019
  tail call void @BtlPool_Free(i32 noundef %9, ptr noundef %10) #12, !dbg !2020
  %11 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2021
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !2022
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 8, !dbg !2023
    #dbg_value(ptr addrspace(271) %13, !1981, !DIExpression(), !2024)
  %14 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !2025
    #dbg_value(i32 %14, !1983, !DIExpression(), !2024)
  %15 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2026
  tail call void @BtlPool_Free(i32 noundef %14, ptr noundef %15) #12, !dbg !2027
  %16 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2028
    #dbg_value(ptr addrspace(271) %16, !1984, !DIExpression(), !2029)
  %17 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !2030
    #dbg_value(i32 %17, !2006, !DIExpression(), !2029)
  %18 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2031
  tail call void @BtlPool_Free(i32 noundef %17, ptr noundef %18) #12, !dbg !2032
  store ptr addrspace(271) null, ptr @gEftAuraPool, align 4, !dbg !2033
  ret void, !dbg !2034
}

; Function Attrs: noimplicitfloat
declare !dbg !2035 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAuraMgr_Update() local_unnamed_addr #0 !dbg !2038 {
    #dbg_value(i32 0, !2040, !DIExpression(), !2047)
  %1 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2048
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !2051
  store i32 0, ptr addrspace(271) %2, align 8, !dbg !2052
    #dbg_value(i32 1, !2040, !DIExpression(), !2047)
  %3 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2048
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 608, !dbg !2053
  store i32 0, ptr addrspace(271) %4, align 8, !dbg !2054
    #dbg_value(i32 2, !2040, !DIExpression(), !2047)
  %5 = tail call i32 @BtlStage_IsReady() #12, !dbg !2055
  %6 = icmp eq i32 %5, 0, !dbg !2057
  br i1 %6, label %7, label %10, !dbg !2058

7:                                                ; preds = %0
  %8 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2059
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1176, !dbg !2061
  store i32 1, ptr addrspace(271) %9, align 8, !dbg !2062
  br label %10, !dbg !2063

10:                                               ; preds = %7, %0
  %11 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2064
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1176, !dbg !2066
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !2066
  %14 = icmp eq i32 %13, 0, !dbg !2067
  br i1 %14, label %24, label %15, !dbg !2068

15:                                               ; preds = %10
  %16 = tail call i32 @BtlStage_IsReady() #12, !dbg !2069
  %17 = icmp eq i32 %16, 0, !dbg !2072
  %18 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2073
  br i1 %17, label %24, label %19, !dbg !2074

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1172, !dbg !2075
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !2077
  %21 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2078
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1176, !dbg !2079
  store i32 0, ptr addrspace(271) %22, align 8, !dbg !2080
  %23 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2073
  br label %24, !dbg !2081

24:                                               ; preds = %15, %19, %10
  %25 = phi ptr addrspace(271) [ %18, %15 ], [ %23, %19 ], [ %11, %10 ], !dbg !2073
    #dbg_value(i32 0, !2040, !DIExpression(), !2047)
  %26 = load i32, ptr addrspace(271) %25, align 8, !dbg !2082
  %27 = icmp sgt i32 %26, 0, !dbg !2083
  br i1 %27, label %28, label %51, !dbg !2084

28:                                               ; preds = %24, %46
  %29 = phi i32 [ %47, %46 ], [ 0, %24 ]
    #dbg_value(i32 %29, !2040, !DIExpression(), !2047)
  %30 = tail call i32 @BtlCharApi_IsModelNew(i32 noundef %29) #12, !dbg !2085
    #dbg_value(i32 %30, !2041, !DIExpression(), !2086)
  %31 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2087
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1172, !dbg !2088
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !2089
    #dbg_value(i32 %33, !2045, !DIExpression(), !2086)
    #dbg_value(i32 %29, !2046, !DIExpression(), !2086)
    #dbg_value(i32 %29, !2090, !DIExpression(), !2097)
    #dbg_value(i32 %33, !2095, !DIExpression(), !2097)
    #dbg_value(i32 %30, !2096, !DIExpression(), !2097)
  %34 = icmp eq i32 %33, 0, !dbg !2099
  %35 = icmp ne i32 %30, 0
  %36 = or i1 %35, %34, !dbg !2101
  br i1 %36, label %40, label %37, !dbg !2101

37:                                               ; preds = %28
  %38 = tail call i32 @Port_Beta8Ssj4Object(i32 noundef %29) #12, !dbg !2102
  %39 = icmp eq i32 %38, 0, !dbg !2103
  br i1 %39, label %46, label %40, !dbg !2104

40:                                               ; preds = %37, %28
    #dbg_value(i32 %29, !1306, !DIExpression(), !2105)
  %41 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %29) #12, !dbg !2107
    #dbg_value(i32 %41, !1307, !DIExpression(), !2105)
  tail call void @Port_Beta8Ssj4TraceAura(i32 noundef %29, i32 noundef %41) #12, !dbg !2108
  %42 = and i32 %41, 12, !dbg !2109
  %43 = icmp eq i32 %42, 0, !dbg !2110
  br i1 %43, label %45, label %44, !dbg !2111

44:                                               ; preds = %40
  tail call void @EftBolt_Enable(i32 noundef %29) #12, !dbg !2112
  br label %46, !dbg !2113

45:                                               ; preds = %40
  tail call void @EftBolt_Disable(i32 noundef %29) #12, !dbg !2114
  br label %46

46:                                               ; preds = %37, %44, %45
  %47 = add nuw nsw i32 %29, 1, !dbg !2115
    #dbg_value(i32 %47, !2040, !DIExpression(), !2047)
  %48 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2073
  %49 = load i32, ptr addrspace(271) %48, align 8, !dbg !2082
  %50 = icmp slt i32 %47, %49, !dbg !2116
  br i1 %50, label %28, label %51, !dbg !2117, !llvm.loop !2118

51:                                               ; preds = %46, %24
  %52 = phi ptr addrspace(271) [ %25, %24 ], [ %48, %46 ], !dbg !2073
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 1172, !dbg !2121
  store i32 1, ptr addrspace(271) %53, align 4, !dbg !2122
  ret void, !dbg !2123
}

; Function Attrs: noimplicitfloat
declare !dbg !2124 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftAuraMgr_Stub() local_unnamed_addr #4 !dbg !2125 {
  ret void, !dbg !2126
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAura_Request(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2127 {
  %3 = alloca %struct.EftAuraArg, align 4, !DIAssignID !2137
    #dbg_assign(i1 poison, !2133, !DIExpression(), !2137, ptr %3, !DIExpression(), !2138)
    #dbg_value(i32 %0, !2131, !DIExpression(), !2138)
    #dbg_value(i32 %1, !2132, !DIExpression(), !2138)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !2139
  %4 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2140
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !2142
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !2142
  %7 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %0, !dbg !2143
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2143
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2144
  br i1 %9, label %10, label %22, !dbg !2145

10:                                               ; preds = %2
  store i32 %0, ptr %3, align 4, !dbg !2146, !DIAssignID !2148
    #dbg_assign(i32 %0, !2133, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2148, ptr %3, !DIExpression(), !2138)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2149
  store i32 %1, ptr %11, align 4, !dbg !2150, !DIAssignID !2151
    #dbg_assign(i32 %1, !2133, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2151, ptr %11, !DIExpression(), !2138)
  %12 = load ptr addrspace(271), ptr @gEftAuraTaskList, align 4, !dbg !2152
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2152
  %14 = call ptr @BtlTaskList_AddTail(ptr noundef %13, ptr noundef nonnull @gEftAuraTaskClass, ptr noundef nonnull %3) #12, !dbg !2153
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !2154
    #dbg_value(ptr addrspace(271) %15, !2134, !DIExpression(), !2138)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !2155
  br i1 %16, label %29, label %17, !dbg !2157

17:                                               ; preds = %10
  %18 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2158
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1168, !dbg !2160
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !2160
  %21 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %20, i32 %0, !dbg !2161
  store ptr addrspace(271) %15, ptr addrspace(271) %21, align 4, !dbg !2162
  br label %29, !dbg !2163

22:                                               ; preds = %2
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !2164
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !2166
    #dbg_value(ptr addrspace(271) %24, !2136, !DIExpression(), !2138)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 100, !dbg !2167
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 104, !dbg !2168
  store i32 %1, ptr addrspace(271) %26, align 4, !dbg !2169
  %27 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2170
  %28 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2171
  tail call void @EftAura_Start(ptr noundef %27, ptr noundef %28, i32 noundef 0) #12, !dbg !2172
  br label %29

29:                                               ; preds = %17, %22, %10
  %30 = phi i32 [ 0, %10 ], [ 1, %22 ], [ 1, %17 ], !dbg !2138
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2173
  ret i32 %30, !dbg !2174
}

; Function Attrs: noimplicitfloat
declare !dbg !2175 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAura_Stop(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !2178 {
    #dbg_value(i32 %0, !2180, !DIExpression(), !2184)
    #dbg_value(i32 %1, !2181, !DIExpression(), !2184)
  %3 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2185
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1168, !dbg !2186
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !2186
  %6 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %5, i32 %0, !dbg !2187
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2188
    #dbg_value(ptr addrspace(271) %7, !2182, !DIExpression(), !2184)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !2189
  br i1 %8, label %30, label %9, !dbg !2191

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !2192
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2194
    #dbg_value(ptr addrspace(271) %11, !2183, !DIExpression(), !2184)
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !2195
  %13 = and i32 %12, 1, !dbg !2197
  %14 = icmp eq i32 %13, 0, !dbg !2198
  br i1 %14, label %30, label %15, !dbg !2199

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 40, !dbg !2200
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !2200
  %18 = icmp eq i32 %17, 3, !dbg !2202
  br i1 %18, label %30, label %19, !dbg !2203

19:                                               ; preds = %15
  %20 = icmp eq i32 %1, 0, !dbg !2204
  %21 = and i32 %12, 32, !dbg !2206
  %22 = icmp eq i32 %21, 0, !dbg !2206
  br i1 %20, label %23, label %27, !dbg !2207

23:                                               ; preds = %19
  br i1 %22, label %24, label %30, !dbg !2208

24:                                               ; preds = %23
  store i32 3, ptr addrspace(271) %16, align 8, !dbg !2211
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !2213
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !2214
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !2215
  store float 0.000000e+00, ptr addrspace(271) %26, align 8, !dbg !2216
  br label %30, !dbg !2217

27:                                               ; preds = %19
  br i1 %22, label %30, label %28, !dbg !2218

28:                                               ; preds = %27
  %29 = and i32 %12, -33, !dbg !2221
  store i32 %29, ptr addrspace(271) %11, align 8, !dbg !2223
  br label %30, !dbg !2224

30:                                               ; preds = %2, %27, %28, %23, %24, %15, %9
  %31 = phi i32 [ 0, %9 ], [ 0, %15 ], [ 1, %24 ], [ 1, %23 ], [ 1, %28 ], [ 1, %27 ], [ 1, %2 ], !dbg !2184
  ret i32 %31, !dbg !2225
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAura_Kill(i32 noundef %0) local_unnamed_addr #5 !dbg !2226 {
    #dbg_value(i32 %0, !2228, !DIExpression(), !2231)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2232
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2233
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2233
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !2234
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2235
    #dbg_value(ptr addrspace(271) %6, !2229, !DIExpression(), !2231)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2236
  br i1 %7, label %15, label %8, !dbg !2238

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !2239
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2241
    #dbg_value(ptr addrspace(271) %10, !2230, !DIExpression(), !2231)
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !2242
  %12 = and i32 %11, 1, !dbg !2244
  %13 = icmp eq i32 %12, 0, !dbg !2245
  br i1 %13, label %15, label %14, !dbg !2246

14:                                               ; preds = %8
  store i32 2, ptr addrspace(271) %10, align 8, !dbg !2247
  br label %15, !dbg !2248

15:                                               ; preds = %1, %14, %8
  %16 = phi i32 [ 0, %8 ], [ 1, %14 ], [ 1, %1 ], !dbg !2231
  ret i32 %16, !dbg !2249
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftAura_SetLevel(i32 noundef %0, float noundef %1) local_unnamed_addr #5 !dbg !2250 {
    #dbg_value(i32 %0, !2254, !DIExpression(), !2257)
    #dbg_value(float %1, !2255, !DIExpression(), !2257)
  %3 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2258
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2260
  br i1 %4, label %15, label %5, !dbg !2261

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1168, !dbg !2262
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !2262
  %8 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %7, i32 %0, !dbg !2264
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2265
    #dbg_value(ptr addrspace(271) %9, !2256, !DIExpression(), !2257)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2266
  br i1 %10, label %15, label %11, !dbg !2268

11:                                               ; preds = %5
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !2269
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2269
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 72, !dbg !2271
  store float %1, ptr addrspace(271) %14, align 8, !dbg !2272
  br label %15, !dbg !2273

15:                                               ; preds = %5, %11, %2
  ret void, !dbg !2274
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAura_IsVisible(i32 noundef %0) local_unnamed_addr #6 !dbg !2275 {
    #dbg_value(i32 %0, !2277, !DIExpression(), !2281)
    #dbg_value(i32 0, !2278, !DIExpression(), !2281)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2282
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2284
  br i1 %3, label %21, label %4, !dbg !2285

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2286
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !2286
  %7 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %0, !dbg !2287
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2288
    #dbg_value(ptr addrspace(271) %8, !2279, !DIExpression(), !2281)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2289
  br i1 %9, label %21, label %10, !dbg !2291

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !2292
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2294
    #dbg_value(ptr addrspace(271) %12, !2280, !DIExpression(), !2281)
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !2295
  %14 = and i32 %13, 1, !dbg !2297
  %15 = icmp eq i32 %14, 0, !dbg !2298
  br i1 %15, label %21, label %16, !dbg !2299

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !2300
  %18 = load float, ptr addrspace(271) %17, align 8, !dbg !2300
  %19 = fcmp ugt float %18, 0.000000e+00, !dbg !2303
  br i1 %19, label %20, label %21, !dbg !2304

20:                                               ; preds = %16
    #dbg_value(i32 1, !2278, !DIExpression(), !2281)
  br label %21, !dbg !2305

21:                                               ; preds = %4, %16, %20, %10, %1
  %22 = phi i32 [ 0, %1 ], [ 0, %16 ], [ 1, %20 ], [ 0, %10 ], [ 0, %4 ], !dbg !2281
  ret i32 %22, !dbg !2307
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAura_IsBurstRising(i32 noundef %0) local_unnamed_addr #6 !dbg !2308 {
    #dbg_value(i32 %0, !2310, !DIExpression(), !2314)
    #dbg_value(i32 0, !2311, !DIExpression(), !2314)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2315
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2317
  br i1 %3, label %25, label %4, !dbg !2318

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2319
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !2319
  %7 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %0, !dbg !2320
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2321
    #dbg_value(ptr addrspace(271) %8, !2312, !DIExpression(), !2314)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2322
  br i1 %9, label %25, label %10, !dbg !2324

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !2325
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2327
    #dbg_value(ptr addrspace(271) %12, !2313, !DIExpression(), !2314)
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !2328
  %14 = and i32 %13, 1, !dbg !2330
  %15 = icmp eq i32 %14, 0, !dbg !2331
  br i1 %15, label %25, label %16, !dbg !2332

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !2333
  %18 = load float, ptr addrspace(271) %17, align 8, !dbg !2333
  %19 = fcmp ugt float %18, 0.000000e+00, !dbg !2336
  br i1 %19, label %20, label %25, !dbg !2337

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 44, !dbg !2338
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2338
  %23 = icmp eq i32 %22, 1, !dbg !2340
  %24 = zext i1 %23 to i32, !dbg !2341
    #dbg_value(i32 %24, !2311, !DIExpression(), !2314)
  br label %25, !dbg !2342

25:                                               ; preds = %4, %16, %20, %10, %1
  %26 = phi i32 [ 0, %1 ], [ 0, %16 ], [ %24, %20 ], [ 0, %10 ], [ 0, %4 ], !dbg !2314
  ret i32 %26, !dbg !2343
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAura_StartBurst(i32 noundef %0) local_unnamed_addr #5 !dbg !2344 {
    #dbg_value(i32 %0, !2346, !DIExpression(), !2349)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2350
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2351
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2351
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !2352
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2353
    #dbg_value(ptr addrspace(271) %6, !2347, !DIExpression(), !2349)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2354
  br i1 %7, label %17, label %8, !dbg !2356

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !2357
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2359
    #dbg_value(ptr addrspace(271) %10, !2348, !DIExpression(), !2349)
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !2360
  %12 = and i32 %11, 1, !dbg !2362
  %13 = icmp eq i32 %12, 0, !dbg !2363
  br i1 %13, label %17, label %14, !dbg !2364

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !2365
  store float 0.000000e+00, ptr addrspace(271) %15, align 8, !dbg !2366
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !2367
  store i32 1, ptr addrspace(271) %16, align 4, !dbg !2368
  br label %17, !dbg !2369

17:                                               ; preds = %1, %14, %8
  %18 = phi i32 [ 0, %8 ], [ 1, %14 ], [ 1, %1 ], !dbg !2349
  ret i32 %18, !dbg !2370
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_EftAuraHoldCharge(i32 noundef %0) local_unnamed_addr #5 !dbg !2371 {
    #dbg_value(i32 %0, !2373, !DIExpression(), !2376)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2377
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2379
  %4 = icmp slt i32 %0, 0
  %5 = or i1 %4, %3, !dbg !2380
  br i1 %5, label %27, label %6, !dbg !2380

6:                                                ; preds = %1
  %7 = load i32, ptr addrspace(271) %2, align 8, !dbg !2381
  %8 = icmp slt i32 %0, %7, !dbg !2382
  br i1 %8, label %9, label %27, !dbg !2383

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2384
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 8, !dbg !2384
  %12 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %0, !dbg !2385
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2386
    #dbg_value(ptr addrspace(271) %13, !2374, !DIExpression(), !2376)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2387
  br i1 %14, label %27, label %15, !dbg !2389

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 56, !dbg !2390
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2391
    #dbg_value(ptr addrspace(271) %17, !2375, !DIExpression(), !2376)
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2392
  %19 = and i32 %18, 1, !dbg !2394
  %20 = icmp eq i32 %19, 0, !dbg !2395
  br i1 %20, label %27, label %21, !dbg !2396

21:                                               ; preds = %15
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 44, !dbg !2397
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2397
  %24 = icmp eq i32 %23, 1, !dbg !2398
  br i1 %24, label %27, label %25, !dbg !2399

25:                                               ; preds = %21
    #dbg_value(i32 %0, !2346, !DIExpression(), !2400)
    #dbg_value(ptr addrspace(271) %13, !2347, !DIExpression(), !2400)
    #dbg_value(ptr addrspace(271) %17, !2348, !DIExpression(), !2400)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 64, !dbg !2402
  store float 0.000000e+00, ptr addrspace(271) %26, align 8, !dbg !2403
  store i32 1, ptr addrspace(271) %22, align 4, !dbg !2404
  br label %27, !dbg !2405

27:                                               ; preds = %15, %21, %25, %9, %1, %6
  ret void, !dbg !2406
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAura_EndBurst(i32 noundef %0) local_unnamed_addr #5 !dbg !2407 {
    #dbg_value(i32 %0, !2409, !DIExpression(), !2412)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2413
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2414
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2414
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !2415
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2416
    #dbg_value(ptr addrspace(271) %6, !2410, !DIExpression(), !2412)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2417
  br i1 %7, label %17, label %8, !dbg !2419

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !2420
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2422
    #dbg_value(ptr addrspace(271) %10, !2411, !DIExpression(), !2412)
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !2423
  %12 = and i32 %11, 1, !dbg !2425
  %13 = icmp eq i32 %12, 0, !dbg !2426
  br i1 %13, label %17, label %14, !dbg !2427

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !2428
  store float 0.000000e+00, ptr addrspace(271) %15, align 8, !dbg !2429
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !2430
  store i32 4, ptr addrspace(271) %16, align 4, !dbg !2431
  br label %17, !dbg !2432

17:                                               ; preds = %1, %14, %8
  %18 = phi i32 [ 0, %8 ], [ 1, %14 ], [ 1, %1 ], !dbg !2412
  ret i32 %18, !dbg !2433
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAura_PeakBurst(i32 noundef %0) local_unnamed_addr #5 !dbg !2434 {
    #dbg_value(i32 %0, !2436, !DIExpression(), !2439)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2440
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2441
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2441
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !2442
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2443
    #dbg_value(ptr addrspace(271) %6, !2437, !DIExpression(), !2439)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2444
  br i1 %7, label %19, label %8, !dbg !2446

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !2447
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2449
    #dbg_value(ptr addrspace(271) %10, !2438, !DIExpression(), !2439)
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !2450
  %12 = and i32 %11, 1, !dbg !2452
  %13 = icmp eq i32 %12, 0, !dbg !2453
  br i1 %13, label %19, label %14, !dbg !2454

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 68, !dbg !2455
  store float 0x3FF3333320000000, ptr addrspace(271) %15, align 4, !dbg !2456
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 76, !dbg !2457
  store float 1.000000e+00, ptr addrspace(271) %16, align 4, !dbg !2458
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !2459
  store float 0.000000e+00, ptr addrspace(271) %17, align 8, !dbg !2460
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !2461
  store i32 2, ptr addrspace(271) %18, align 4, !dbg !2462
  br label %19, !dbg !2463

19:                                               ; preds = %1, %14, %8
  %20 = phi i32 [ 0, %8 ], [ 1, %14 ], [ 1, %1 ], !dbg !2439
  ret i32 %20, !dbg !2464
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAura_FadeIn(i32 noundef %0) local_unnamed_addr #5 !dbg !2465 {
    #dbg_value(i32 %0, !2467, !DIExpression(), !2470)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2471
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2472
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2472
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !2473
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2474
    #dbg_value(ptr addrspace(271) %6, !2468, !DIExpression(), !2470)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2475
  br i1 %7, label %19, label %8, !dbg !2477

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !2478
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2480
    #dbg_value(ptr addrspace(271) %10, !2469, !DIExpression(), !2470)
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !2481
  %12 = and i32 %11, 1, !dbg !2483
  %13 = icmp eq i32 %12, 0, !dbg !2484
  br i1 %13, label %19, label %14, !dbg !2485

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40, !dbg !2486
  %16 = load i32, ptr addrspace(271) %15, align 8, !dbg !2486
  %17 = icmp eq i32 %16, 3, !dbg !2488
  br i1 %17, label %19, label %18, !dbg !2489

18:                                               ; preds = %14
  store i32 1, ptr addrspace(271) %15, align 8, !dbg !2490
  br label %19, !dbg !2491

19:                                               ; preds = %1, %18, %14, %8
  %20 = phi i32 [ 0, %8 ], [ 0, %14 ], [ 1, %18 ], [ 1, %1 ], !dbg !2470
  ret i32 %20, !dbg !2492
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAura_FadeOut(i32 noundef %0) local_unnamed_addr #5 !dbg !2493 {
    #dbg_value(i32 %0, !2495, !DIExpression(), !2498)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2499
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2500
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2500
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !2501
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2502
    #dbg_value(ptr addrspace(271) %6, !2496, !DIExpression(), !2498)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2503
  br i1 %7, label %19, label %8, !dbg !2505

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !2506
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2508
    #dbg_value(ptr addrspace(271) %10, !2497, !DIExpression(), !2498)
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !2509
  %12 = and i32 %11, 1, !dbg !2511
  %13 = icmp eq i32 %12, 0, !dbg !2512
  br i1 %13, label %19, label %14, !dbg !2513

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40, !dbg !2514
  %16 = load i32, ptr addrspace(271) %15, align 8, !dbg !2514
  %17 = icmp eq i32 %16, 3, !dbg !2516
  br i1 %17, label %19, label %18, !dbg !2517

18:                                               ; preds = %14
  store i32 2, ptr addrspace(271) %15, align 8, !dbg !2518
  br label %19, !dbg !2519

19:                                               ; preds = %1, %18, %14, %8
  %20 = phi i32 [ 0, %8 ], [ 0, %14 ], [ 1, %18 ], [ 1, %1 ], !dbg !2498
  ret i32 %20, !dbg !2520
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAura_Command(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2521 {
  %3 = alloca %struct.EftAuraArg, align 4, !DIAssignID !2525
    #dbg_value(i32 %0, !2523, !DIExpression(), !2526)
    #dbg_value(i32 %1, !2524, !DIExpression(), !2526)
  %4 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2527
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2529
  br i1 %5, label %149, label %6, !dbg !2530

6:                                                ; preds = %2
  switch i32 %1, label %149 [
    i32 0, label %7
    i32 1, label %33
    i32 2, label %55
    i32 3, label %70
    i32 4, label %85
    i32 5, label %102
    i32 6, label %119
    i32 7, label %136
  ], !dbg !2531

7:                                                ; preds = %6
    #dbg_assign(i1 poison, !2133, !DIExpression(), !2525, ptr %3, !DIExpression(), !2532)
    #dbg_value(i32 %0, !2131, !DIExpression(), !2532)
    #dbg_value(i32 0, !2132, !DIExpression(), !2532)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !2535
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !2536
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !2536
  %10 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %9, i32 %0, !dbg !2537
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2537
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !2538
  br i1 %12, label %13, label %25, !dbg !2539

13:                                               ; preds = %7
  store i32 %0, ptr %3, align 4, !dbg !2540, !DIAssignID !2541
    #dbg_assign(i32 %0, !2133, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2541, ptr %3, !DIExpression(), !2532)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2542
  store i32 0, ptr %14, align 4, !dbg !2543, !DIAssignID !2544
    #dbg_assign(i32 0, !2133, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2544, ptr %14, !DIExpression(), !2532)
  %15 = load ptr addrspace(271), ptr @gEftAuraTaskList, align 4, !dbg !2545
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !2545
  %17 = call ptr @BtlTaskList_AddTail(ptr noundef %16, ptr noundef nonnull @gEftAuraTaskClass, ptr noundef nonnull %3) #12, !dbg !2546
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !2547
    #dbg_value(ptr addrspace(271) %18, !2134, !DIExpression(), !2532)
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !2548
  br i1 %19, label %32, label %20, !dbg !2549

20:                                               ; preds = %13
  %21 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2550
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1168, !dbg !2551
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !2551
  %24 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %23, i32 %0, !dbg !2552
  store ptr addrspace(271) %18, ptr addrspace(271) %24, align 4, !dbg !2553
  br label %32, !dbg !2554

25:                                               ; preds = %7
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !2555
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !2556
    #dbg_value(ptr addrspace(271) %27, !2136, !DIExpression(), !2532)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 100, !dbg !2557
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 104, !dbg !2558
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !2559
  %30 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !2560
  %31 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2561
  tail call void @EftAura_Start(ptr noundef %30, ptr noundef %31, i32 noundef 0) #12, !dbg !2562
  br label %32

32:                                               ; preds = %13, %20, %25
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2563
  br label %149, !dbg !2564

33:                                               ; preds = %6
    #dbg_value(i32 %0, !2180, !DIExpression(), !2565)
    #dbg_value(i32 0, !2181, !DIExpression(), !2565)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !2567
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 8, !dbg !2567
  %36 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %35, i32 %0, !dbg !2568
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !2569
    #dbg_value(ptr addrspace(271) %37, !2182, !DIExpression(), !2565)
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !2570
  br i1 %38, label %149, label %39, !dbg !2571

39:                                               ; preds = %33
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 56, !dbg !2572
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !2573
    #dbg_value(ptr addrspace(271) %41, !2183, !DIExpression(), !2565)
  %42 = load i32, ptr addrspace(271) %41, align 8, !dbg !2574
  %43 = and i32 %42, 1, !dbg !2575
  %44 = icmp eq i32 %43, 0, !dbg !2576
  br i1 %44, label %149, label %45, !dbg !2577

45:                                               ; preds = %39
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 40, !dbg !2578
  %47 = load i32, ptr addrspace(271) %46, align 8, !dbg !2578
  %48 = icmp ne i32 %47, 3, !dbg !2579
  %49 = and i32 %42, 32
  %50 = icmp eq i32 %49, 0
  %51 = and i1 %50, %48, !dbg !2580
  br i1 %51, label %52, label %149, !dbg !2580

52:                                               ; preds = %45
  store i32 3, ptr addrspace(271) %46, align 8, !dbg !2581
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 44, !dbg !2582
  store i32 0, ptr addrspace(271) %53, align 4, !dbg !2583
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 64, !dbg !2584
  store float 0.000000e+00, ptr addrspace(271) %54, align 8, !dbg !2585
  br label %149, !dbg !2586

55:                                               ; preds = %6
    #dbg_value(i32 %0, !2346, !DIExpression(), !2587)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !2589
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 8, !dbg !2589
  %58 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %57, i32 %0, !dbg !2590
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !2591
    #dbg_value(ptr addrspace(271) %59, !2347, !DIExpression(), !2587)
  %60 = icmp eq ptr addrspace(271) %59, null, !dbg !2592
  br i1 %60, label %149, label %61, !dbg !2593

61:                                               ; preds = %55
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 56, !dbg !2594
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !2595
    #dbg_value(ptr addrspace(271) %63, !2348, !DIExpression(), !2587)
  %64 = load i32, ptr addrspace(271) %63, align 8, !dbg !2596
  %65 = and i32 %64, 1, !dbg !2597
  %66 = icmp eq i32 %65, 0, !dbg !2598
  br i1 %66, label %149, label %67, !dbg !2599

67:                                               ; preds = %61
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 64, !dbg !2600
  store float 0.000000e+00, ptr addrspace(271) %68, align 8, !dbg !2601
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 44, !dbg !2602
  store i32 1, ptr addrspace(271) %69, align 4, !dbg !2603
  br label %149, !dbg !2604

70:                                               ; preds = %6
    #dbg_value(i32 %0, !2409, !DIExpression(), !2605)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !2607
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 8, !dbg !2607
  %73 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %72, i32 %0, !dbg !2608
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !2609
    #dbg_value(ptr addrspace(271) %74, !2410, !DIExpression(), !2605)
  %75 = icmp eq ptr addrspace(271) %74, null, !dbg !2610
  br i1 %75, label %149, label %76, !dbg !2611

76:                                               ; preds = %70
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 56, !dbg !2612
  %78 = load ptr addrspace(271), ptr addrspace(271) %77, align 4, !dbg !2613
    #dbg_value(ptr addrspace(271) %78, !2411, !DIExpression(), !2605)
  %79 = load i32, ptr addrspace(271) %78, align 8, !dbg !2614
  %80 = and i32 %79, 1, !dbg !2615
  %81 = icmp eq i32 %80, 0, !dbg !2616
  br i1 %81, label %149, label %82, !dbg !2617

82:                                               ; preds = %76
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 64, !dbg !2618
  store float 0.000000e+00, ptr addrspace(271) %83, align 8, !dbg !2619
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 44, !dbg !2620
  store i32 4, ptr addrspace(271) %84, align 4, !dbg !2621
  br label %149, !dbg !2622

85:                                               ; preds = %6
    #dbg_value(i32 %0, !2436, !DIExpression(), !2623)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !2625
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 8, !dbg !2625
  %88 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %87, i32 %0, !dbg !2626
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !2627
    #dbg_value(ptr addrspace(271) %89, !2437, !DIExpression(), !2623)
  %90 = icmp eq ptr addrspace(271) %89, null, !dbg !2628
  br i1 %90, label %149, label %91, !dbg !2629

91:                                               ; preds = %85
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 56, !dbg !2630
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !2631
    #dbg_value(ptr addrspace(271) %93, !2438, !DIExpression(), !2623)
  %94 = load i32, ptr addrspace(271) %93, align 8, !dbg !2632
  %95 = and i32 %94, 1, !dbg !2633
  %96 = icmp eq i32 %95, 0, !dbg !2634
  br i1 %96, label %149, label %97, !dbg !2635

97:                                               ; preds = %91
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 68, !dbg !2636
  store float 0x3FF3333320000000, ptr addrspace(271) %98, align 4, !dbg !2637
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 76, !dbg !2638
  store float 1.000000e+00, ptr addrspace(271) %99, align 4, !dbg !2639
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 64, !dbg !2640
  store float 0.000000e+00, ptr addrspace(271) %100, align 8, !dbg !2641
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 44, !dbg !2642
  store i32 2, ptr addrspace(271) %101, align 4, !dbg !2643
  br label %149, !dbg !2644

102:                                              ; preds = %6
    #dbg_value(i32 %0, !2467, !DIExpression(), !2645)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !2647
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 8, !dbg !2647
  %105 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %104, i32 %0, !dbg !2648
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !2649
    #dbg_value(ptr addrspace(271) %106, !2468, !DIExpression(), !2645)
  %107 = icmp eq ptr addrspace(271) %106, null, !dbg !2650
  br i1 %107, label %149, label %108, !dbg !2651

108:                                              ; preds = %102
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 56, !dbg !2652
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !2653
    #dbg_value(ptr addrspace(271) %110, !2469, !DIExpression(), !2645)
  %111 = load i32, ptr addrspace(271) %110, align 8, !dbg !2654
  %112 = and i32 %111, 1, !dbg !2655
  %113 = icmp eq i32 %112, 0, !dbg !2656
  br i1 %113, label %149, label %114, !dbg !2657

114:                                              ; preds = %108
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 40, !dbg !2658
  %116 = load i32, ptr addrspace(271) %115, align 8, !dbg !2658
  %117 = icmp eq i32 %116, 3, !dbg !2659
  br i1 %117, label %149, label %118, !dbg !2660

118:                                              ; preds = %114
  store i32 1, ptr addrspace(271) %115, align 8, !dbg !2661
  br label %149, !dbg !2662

119:                                              ; preds = %6
    #dbg_value(i32 %0, !2495, !DIExpression(), !2663)
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !2665
  %121 = load ptr addrspace(271), ptr addrspace(271) %120, align 8, !dbg !2665
  %122 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %121, i32 %0, !dbg !2666
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !2667
    #dbg_value(ptr addrspace(271) %123, !2496, !DIExpression(), !2663)
  %124 = icmp eq ptr addrspace(271) %123, null, !dbg !2668
  br i1 %124, label %149, label %125, !dbg !2669

125:                                              ; preds = %119
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 56, !dbg !2670
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !2671
    #dbg_value(ptr addrspace(271) %127, !2497, !DIExpression(), !2663)
  %128 = load i32, ptr addrspace(271) %127, align 8, !dbg !2672
  %129 = and i32 %128, 1, !dbg !2673
  %130 = icmp eq i32 %129, 0, !dbg !2674
  br i1 %130, label %149, label %131, !dbg !2675

131:                                              ; preds = %125
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 40, !dbg !2676
  %133 = load i32, ptr addrspace(271) %132, align 8, !dbg !2676
  %134 = icmp eq i32 %133, 3, !dbg !2677
  br i1 %134, label %149, label %135, !dbg !2678

135:                                              ; preds = %131
  store i32 2, ptr addrspace(271) %132, align 8, !dbg !2679
  br label %149, !dbg !2680

136:                                              ; preds = %6
    #dbg_value(i32 %0, !2228, !DIExpression(), !2681)
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !2683
  %138 = load ptr addrspace(271), ptr addrspace(271) %137, align 8, !dbg !2683
  %139 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %138, i32 %0, !dbg !2684
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !2685
    #dbg_value(ptr addrspace(271) %140, !2229, !DIExpression(), !2681)
  %141 = icmp eq ptr addrspace(271) %140, null, !dbg !2686
  br i1 %141, label %149, label %142, !dbg !2687

142:                                              ; preds = %136
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 56, !dbg !2688
  %144 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !2689
    #dbg_value(ptr addrspace(271) %144, !2230, !DIExpression(), !2681)
  %145 = load i32, ptr addrspace(271) %144, align 8, !dbg !2690
  %146 = and i32 %145, 1, !dbg !2691
  %147 = icmp eq i32 %146, 0, !dbg !2692
  br i1 %147, label %149, label %148, !dbg !2693

148:                                              ; preds = %142
  store i32 2, ptr addrspace(271) %144, align 8, !dbg !2694
  br label %149, !dbg !2695

149:                                              ; preds = %148, %142, %136, %135, %131, %125, %119, %118, %114, %108, %102, %97, %91, %85, %82, %76, %70, %67, %61, %55, %52, %45, %39, %33, %32, %6, %2
  %150 = phi i32 [ 0, %2 ], [ 1, %6 ], [ 1, %135 ], [ 1, %118 ], [ 1, %97 ], [ 1, %82 ], [ 1, %67 ], [ 1, %52 ], [ 1, %32 ], [ 1, %33 ], [ 1, %39 ], [ 1, %45 ], [ 1, %148 ], [ 1, %55 ], [ 1, %61 ], [ 1, %70 ], [ 1, %76 ], [ 1, %85 ], [ 1, %91 ], [ 1, %102 ], [ 1, %108 ], [ 1, %114 ], [ 1, %119 ], [ 1, %125 ], [ 1, %131 ], [ 1, %136 ], [ 1, %142 ], !dbg !2526
  ret i32 %150, !dbg !2696
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftAura_Show(i32 noundef %0) local_unnamed_addr #5 !dbg !2697 {
    #dbg_value(i32 %0, !2699, !DIExpression(), !2702)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2703
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !2705
  %4 = icmp slt i32 %0, 2
  %5 = and i1 %4, %3, !dbg !2706
  br i1 %5, label %6, label %20, !dbg !2706

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2707
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !2707
  %9 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %8, i32 %0, !dbg !2709
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2710
    #dbg_value(ptr addrspace(271) %10, !2700, !DIExpression(), !2702)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2711
  br i1 %11, label %20, label %12, !dbg !2713

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !2714
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2716
    #dbg_value(ptr addrspace(271) %14, !2701, !DIExpression(), !2702)
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !2717
  %16 = and i32 %15, 1, !dbg !2719
  %17 = icmp eq i32 %16, 0, !dbg !2720
  br i1 %17, label %20, label %18, !dbg !2721

18:                                               ; preds = %12
  %19 = and i32 %15, -5, !dbg !2722
  store i32 %19, ptr addrspace(271) %14, align 8, !dbg !2724
  br label %20, !dbg !2725

20:                                               ; preds = %6, %18, %12, %1
  ret void, !dbg !2726
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftAura_Hide(i32 noundef %0) local_unnamed_addr #5 !dbg !2727 {
    #dbg_value(i32 %0, !2729, !DIExpression(), !2732)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2733
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !2735
  %4 = icmp slt i32 %0, 2
  %5 = and i1 %4, %3, !dbg !2736
  br i1 %5, label %6, label %20, !dbg !2736

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2737
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !2737
  %9 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %8, i32 %0, !dbg !2739
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2740
    #dbg_value(ptr addrspace(271) %10, !2730, !DIExpression(), !2732)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2741
  br i1 %11, label %20, label %12, !dbg !2743

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !2744
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2746
    #dbg_value(ptr addrspace(271) %14, !2731, !DIExpression(), !2732)
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !2747
  %16 = and i32 %15, 1, !dbg !2749
  %17 = icmp eq i32 %16, 0, !dbg !2750
  br i1 %17, label %20, label %18, !dbg !2751

18:                                               ; preds = %12
  %19 = or i32 %15, 4, !dbg !2752
  store i32 %19, ptr addrspace(271) %14, align 8, !dbg !2754
  br label %20, !dbg !2755

20:                                               ; preds = %6, %18, %12, %1
  ret void, !dbg !2756
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftAura_MarkModelNew(i32 noundef %0) local_unnamed_addr #5 !dbg !2757 {
    #dbg_value(i32 %0, !2759, !DIExpression(), !2762)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2763
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !2765
  %4 = icmp slt i32 %0, 2
  %5 = and i1 %4, %3, !dbg !2766
  br i1 %5, label %6, label %20, !dbg !2766

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2767
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !2767
  %9 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %8, i32 %0, !dbg !2769
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2770
    #dbg_value(ptr addrspace(271) %10, !2760, !DIExpression(), !2762)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2771
  br i1 %11, label %20, label %12, !dbg !2773

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !2774
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2776
    #dbg_value(ptr addrspace(271) %14, !2761, !DIExpression(), !2762)
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !2777
  %16 = and i32 %15, 1, !dbg !2779
  %17 = icmp eq i32 %16, 0, !dbg !2780
  br i1 %17, label %20, label %18, !dbg !2781

18:                                               ; preds = %12
  %19 = or i32 %15, 64, !dbg !2782
  store i32 %19, ptr addrspace(271) %14, align 8, !dbg !2784
  br label %20, !dbg !2785

20:                                               ; preds = %6, %18, %12, %1
  ret void, !dbg !2786
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftAura_ChangeType(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2787 {
    #dbg_value(i32 %0, !2791, !DIExpression(), !2795)
    #dbg_value(i32 %1, !2792, !DIExpression(), !2795)
    #dbg_value(i32 %2, !2793, !DIExpression(), !2795)
  %4 = icmp slt i32 %0, 2, !dbg !2796
  br i1 %4, label %5, label %20, !dbg !2798

5:                                                ; preds = %3
  %6 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2799
  %7 = icmp ne ptr addrspace(271) %6, null, !dbg !2802
  %8 = icmp sgt i32 %1, -1
  %9 = and i1 %8, %7, !dbg !2803
  br i1 %9, label %10, label %20, !dbg !2803

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1168, !dbg !2804
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !2804
  %13 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %12, i32 %0, !dbg !2806
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2807
    #dbg_value(ptr addrspace(271) %14, !2794, !DIExpression(), !2795)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2808
  br i1 %15, label %20, label %16, !dbg !2810

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !2811
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !2811
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2813
  tail call void @EftAura_SetType(ptr noundef %19, i32 poison, i32 noundef %1, i32 poison) #13, !dbg !2814
  br label %20, !dbg !2815

20:                                               ; preds = %5, %16, %10, %3
  ret i32 undef, !dbg !2816
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftAura_GetColors(i32 noundef %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2817 {
    #dbg_value(i32 %0, !2822, !DIExpression(), !2824)
    #dbg_value(i32 %1, !2823, !DIExpression(), !2824)
  %3 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2825
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2827
  %5 = icmp slt i32 %0, 0
  %6 = or i1 %5, %4, !dbg !2828
  br i1 %6, label %24, label %7, !dbg !2828

7:                                                ; preds = %2
  %8 = and i32 %1, 94, !dbg !2829
  %9 = icmp eq i32 %8, 0, !dbg !2831
  br i1 %9, label %10, label %17, !dbg !2832

10:                                               ; preds = %7
  %11 = icmp samesign ugt i32 %0, 8, !dbg !2833
  br i1 %11, label %24, label %12, !dbg !2836

12:                                               ; preds = %10
  %13 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2837
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1296, !dbg !2838
  %15 = getelementptr inbounds nuw [13 x %struct.Vec4], ptr addrspace(271) %14, i32 %0, !dbg !2839
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !2840
  br label %24, !dbg !2841

17:                                               ; preds = %7
  %18 = icmp samesign ugt i32 %0, 4, !dbg !2842
  br i1 %18, label %24, label %19, !dbg !2844

19:                                               ; preds = %17
  %20 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2845
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 3168, !dbg !2846
  %22 = getelementptr inbounds nuw [13 x %struct.Vec4], ptr addrspace(271) %21, i32 %0, !dbg !2847
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2848
  br label %24, !dbg !2849

24:                                               ; preds = %17, %10, %2, %19, %12
  %25 = phi ptr [ %16, %12 ], [ null, %2 ], [ null, %10 ], [ %23, %19 ], [ null, %17 ], !dbg !2824
  ret ptr %25, !dbg !2850
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef i32 @EftAura_Finish(i32 noundef %0) local_unnamed_addr #5 !dbg !2851 {
    #dbg_value(i32 %0, !2853, !DIExpression(), !2855)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2856
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1168, !dbg !2857
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2857
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !2858
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2859
    #dbg_value(ptr addrspace(271) %6, !2854, !DIExpression(), !2855)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2860
  br i1 %7, label %13, label %8, !dbg !2862

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !2863
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2863
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !2865
  %12 = or i32 %11, 2, !dbg !2866
  store i32 %12, ptr addrspace(271) %10, align 8, !dbg !2867
  br label %13, !dbg !2868

13:                                               ; preds = %8, %1
  ret i32 1, !dbg !2869
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @EftAura_CommandAlt(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2870 {
  %3 = alloca %struct.EftAuraArg, align 4, !DIAssignID !2874
    #dbg_value(i32 %0, !2872, !DIExpression(), !2875)
    #dbg_value(i32 %1, !2873, !DIExpression(), !2875)
  switch i32 %1, label %65 [
    i32 0, label %4
    i32 1, label %31
    i32 2, label %53
  ], !dbg !2876

4:                                                ; preds = %2
    #dbg_assign(i1 poison, !2133, !DIExpression(), !2874, ptr %3, !DIExpression(), !2877)
    #dbg_value(i32 %0, !2131, !DIExpression(), !2877)
    #dbg_value(i32 1, !2132, !DIExpression(), !2877)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !2880
  %5 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2881
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1168, !dbg !2882
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !2882
  %8 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %7, i32 %0, !dbg !2883
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2883
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2884
  br i1 %10, label %11, label %23, !dbg !2885

11:                                               ; preds = %4
  store i32 %0, ptr %3, align 4, !dbg !2886, !DIAssignID !2887
    #dbg_assign(i32 %0, !2133, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2887, ptr %3, !DIExpression(), !2877)
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2888
  store i32 1, ptr %12, align 4, !dbg !2889, !DIAssignID !2890
    #dbg_assign(i32 1, !2133, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2890, ptr %12, !DIExpression(), !2877)
  %13 = load ptr addrspace(271), ptr @gEftAuraTaskList, align 4, !dbg !2891
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2891
  %15 = call ptr @BtlTaskList_AddTail(ptr noundef %14, ptr noundef nonnull @gEftAuraTaskClass, ptr noundef nonnull %3) #12, !dbg !2892
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2893
    #dbg_value(ptr addrspace(271) %16, !2134, !DIExpression(), !2877)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2894
  br i1 %17, label %30, label %18, !dbg !2895

18:                                               ; preds = %11
  %19 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2896
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 1168, !dbg !2897
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 8, !dbg !2897
  %22 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %21, i32 %0, !dbg !2898
  store ptr addrspace(271) %16, ptr addrspace(271) %22, align 4, !dbg !2899
  br label %30, !dbg !2900

23:                                               ; preds = %4
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !2901
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !2902
    #dbg_value(ptr addrspace(271) %25, !2136, !DIExpression(), !2877)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 100, !dbg !2903
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 104, !dbg !2904
  store i32 1, ptr addrspace(271) %27, align 4, !dbg !2905
  %28 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2906
  %29 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2907
  tail call void @EftAura_Start(ptr noundef %28, ptr noundef %29, i32 noundef 0) #12, !dbg !2908
  br label %30

30:                                               ; preds = %11, %18, %23
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2909
  br label %65, !dbg !2910

31:                                               ; preds = %2
    #dbg_value(i32 %0, !2180, !DIExpression(), !2911)
    #dbg_value(i32 1, !2181, !DIExpression(), !2911)
  %32 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2913
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1168, !dbg !2914
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 8, !dbg !2914
  %35 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %34, i32 %0, !dbg !2915
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !2916
    #dbg_value(ptr addrspace(271) %36, !2182, !DIExpression(), !2911)
  %37 = icmp eq ptr addrspace(271) %36, null, !dbg !2917
  br i1 %37, label %65, label %38, !dbg !2918

38:                                               ; preds = %31
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 56, !dbg !2919
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !2920
    #dbg_value(ptr addrspace(271) %40, !2183, !DIExpression(), !2911)
  %41 = load i32, ptr addrspace(271) %40, align 8, !dbg !2921
  %42 = and i32 %41, 1, !dbg !2922
  %43 = icmp eq i32 %42, 0, !dbg !2923
  br i1 %43, label %65, label %44, !dbg !2924

44:                                               ; preds = %38
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 40, !dbg !2925
  %46 = load i32, ptr addrspace(271) %45, align 8, !dbg !2925
  %47 = icmp eq i32 %46, 3, !dbg !2926
  %48 = and i32 %41, 32
  %49 = icmp eq i32 %48, 0
  %50 = or i1 %49, %47, !dbg !2927
  br i1 %50, label %65, label %51, !dbg !2927

51:                                               ; preds = %44
  %52 = and i32 %41, -33, !dbg !2928
  store i32 %52, ptr addrspace(271) %40, align 8, !dbg !2929
  br label %65, !dbg !2930

53:                                               ; preds = %2
    #dbg_value(i32 %0, !2853, !DIExpression(), !2931)
  %54 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2933
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1168, !dbg !2934
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 8, !dbg !2934
  %57 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %56, i32 %0, !dbg !2935
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !2936
    #dbg_value(ptr addrspace(271) %58, !2854, !DIExpression(), !2931)
  %59 = icmp eq ptr addrspace(271) %58, null, !dbg !2937
  br i1 %59, label %65, label %60, !dbg !2938

60:                                               ; preds = %53
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 56, !dbg !2939
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !2939
  %63 = load i32, ptr addrspace(271) %62, align 8, !dbg !2940
  %64 = or i32 %63, 2, !dbg !2941
  store i32 %64, ptr addrspace(271) %62, align 8, !dbg !2942
  br label %65, !dbg !2943

65:                                               ; preds = %60, %53, %51, %44, %38, %31, %2, %30
  ret i32 1, !dbg !2944
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef i32 @EftBolt_AllocSegs(ptr noundef writeonly captures(none) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2945 {
    #dbg_value(ptr %0, !2969, !DIExpression(), !2977)
    #dbg_value(i32 %1, !2970, !DIExpression(), !2977)
    #dbg_value(ptr addrspace(271) null, !2971, !DIExpression(), !2977)
    #dbg_value(i32 1, !2972, !DIExpression(), !2977)
    #dbg_value(i32 0, !2974, !DIExpression(), !2977)
  %3 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !2978
    #dbg_value(i32 poison, !2975, !DIExpression(), !2977)
    #dbg_value(i32 0, !2973, !DIExpression(), !2977)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2979
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2979
  %6 = icmp sgt i32 %5, 0, !dbg !2981
  br i1 %6, label %7, label %61, !dbg !2982

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !2983
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2984
    #dbg_value(i32 %9, !2975, !DIExpression(), !2977)
  br label %10, !dbg !2985

10:                                               ; preds = %7, %49
  %11 = phi ptr addrspace(271) [ %51, %49 ], [ %3, %7 ]
  %12 = phi ptr addrspace(271) [ %54, %49 ], [ null, %7 ]
  %13 = phi i32 [ %58, %49 ], [ %9, %7 ]
  %14 = phi i32 [ %53, %49 ], [ 0, %7 ]
  %15 = phi i32 [ %59, %49 ], [ 0, %7 ]
  %16 = phi i32 [ %52, %49 ], [ 1, %7 ]
    #dbg_value(ptr addrspace(271) %12, !2971, !DIExpression(), !2977)
    #dbg_value(i32 %13, !2975, !DIExpression(), !2977)
    #dbg_value(i32 %14, !2974, !DIExpression(), !2977)
    #dbg_value(i32 %15, !2973, !DIExpression(), !2977)
    #dbg_value(i32 %16, !2972, !DIExpression(), !2977)
  %17 = shl i32 %13, 6, !dbg !2986
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !2988
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 8, !dbg !2988
  %20 = ptrtoint ptr addrspace(271) %19 to i32, !dbg !2989
  %21 = add i32 %17, %20, !dbg !2990
  %22 = inttoptr i32 %21 to ptr addrspace(271), !dbg !2991
    #dbg_value(ptr addrspace(271) %22, !2976, !DIExpression(), !2977)
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2992
  %24 = icmp eq i32 %23, 0, !dbg !2994
  br i1 %24, label %27, label %25, !dbg !2995

25:                                               ; preds = %10
  %26 = add nsw i32 %13, 1, !dbg !2996
  br label %49, !dbg !2995

27:                                               ; preds = %10
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 48, !dbg !2997
  store ptr addrspace(271) null, ptr addrspace(271) %28, align 4, !dbg !2999
  %29 = icmp eq i32 %16, 0, !dbg !3000
  br i1 %29, label %31, label %30, !dbg !3002

30:                                               ; preds = %27
  store ptr addrspace(271) %22, ptr %0, align 4, !dbg !3003
    #dbg_value(i32 0, !2972, !DIExpression(), !2977)
  br label %33, !dbg !3005

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !3006
  store ptr addrspace(271) %22, ptr addrspace(271) %32, align 4, !dbg !3008
  br label %33

33:                                               ; preds = %31, %30
    #dbg_value(i32 0, !2972, !DIExpression(), !2977)
    #dbg_value(ptr addrspace(271) %22, !2971, !DIExpression(), !2977)
  %34 = add nsw i32 %13, 1, !dbg !3009
  %35 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !3010
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 12, !dbg !3011
  store i32 %34, ptr addrspace(271) %36, align 4, !dbg !3012
  %37 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !3013
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 12, !dbg !3015
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !3015
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !3016
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !3016
  %42 = icmp slt i32 %39, %41, !dbg !3017
  br i1 %42, label %44, label %43, !dbg !3018

43:                                               ; preds = %33
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !3019
  br label %44, !dbg !3021

44:                                               ; preds = %43, %33
  %45 = add nsw i32 %14, 1, !dbg !3022
    #dbg_value(i32 %45, !2974, !DIExpression(), !2977)
  %46 = icmp slt i32 %45, %1, !dbg !3023
  br i1 %46, label %47, label %61, !dbg !3025

47:                                               ; preds = %44
  %48 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !3026
  br label %49, !dbg !3025

49:                                               ; preds = %25, %47
  %50 = phi i32 [ %26, %25 ], [ %34, %47 ], !dbg !2996
  %51 = phi ptr addrspace(271) [ %11, %25 ], [ %48, %47 ], !dbg !3026
  %52 = phi i32 [ %16, %25 ], [ 0, %47 ], !dbg !2977
  %53 = phi i32 [ %14, %25 ], [ %45, %47 ], !dbg !2977
  %54 = phi ptr addrspace(271) [ %12, %25 ], [ %22, %47 ], !dbg !2977
    #dbg_value(ptr addrspace(271) %54, !2971, !DIExpression(), !2977)
    #dbg_value(i32 %53, !2974, !DIExpression(), !2977)
    #dbg_value(i32 %52, !2972, !DIExpression(), !2977)
    #dbg_value(i32 %50, !2975, !DIExpression(), !2977)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 4, !dbg !3028
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !3028
  %57 = icmp slt i32 %50, %56, !dbg !3029
  %58 = select i1 %57, i32 %50, i32 0, !dbg !3030
    #dbg_value(i32 %58, !2975, !DIExpression(), !2977)
  %59 = add nuw nsw i32 %15, 1, !dbg !3031
    #dbg_value(i32 %59, !2973, !DIExpression(), !2977)
  %60 = icmp slt i32 %59, %56, !dbg !3032
  br i1 %60, label %10, label %61, !dbg !3033, !llvm.loop !3034

61:                                               ; preds = %49, %44, %2
  %62 = phi i32 [ 0, %2 ], [ %45, %44 ], [ %53, %49 ], !dbg !2977
    #dbg_value(i32 %62, !2974, !DIExpression(), !2977)
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3036
  store i32 %62, ptr %63, align 4, !dbg !3037
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3038
  store i32 0, ptr %64, align 4, !dbg !3039
  ret i32 1, !dbg !3040
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftBolt_FreeSegs(ptr noundef captures(none) %0) local_unnamed_addr #8 !dbg !3041 {
    #dbg_value(ptr %0, !3045, !DIExpression(), !3048)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !3049
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3051
  br i1 %3, label %9, label %4, !dbg !3052

4:                                                ; preds = %1, %4
  %5 = phi ptr addrspace(271) [ %7, %4 ], [ %2, %1 ], !dbg !3053
    #dbg_value(ptr addrspace(271) %5, !3046, !DIExpression(), !3048)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !3055
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3057
    #dbg_value(ptr addrspace(271) %7, !3047, !DIExpression(), !3048)
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !3058
    #dbg_value(ptr addrspace(271) %7, !3046, !DIExpression(), !3048)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !3059
  br i1 %8, label %9, label %4, !dbg !3060, !llvm.loop !3061

9:                                                ; preds = %4, %1
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !3064
  ret void, !dbg !3065
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBolt_Shape(ptr noundef %0, ptr dead_on_return noundef %1, ptr dead_on_return noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !3066 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3092
    #dbg_assign(i1 poison, !3074, !DIExpression(), !3092, ptr %5, !DIExpression(), !3093)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !3094
    #dbg_assign(i1 poison, !3075, !DIExpression(), !3094, ptr %6, !DIExpression(), !3093)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !3095
    #dbg_assign(i1 poison, !3076, !DIExpression(), !3095, ptr %7, !DIExpression(), !3093)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !3096
    #dbg_assign(i1 poison, !3077, !DIExpression(), !3096, ptr %8, !DIExpression(), !3093)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !3097
    #dbg_assign(i1 poison, !3078, !DIExpression(), !3097, ptr %9, !DIExpression(), !3093)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !3098
    #dbg_assign(i1 poison, !3079, !DIExpression(), !3098, ptr %10, !DIExpression(), !3093)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !3099
    #dbg_assign(i1 poison, !3080, !DIExpression(), !3099, ptr %11, !DIExpression(), !3093)
    #dbg_value(ptr %0, !3070, !DIExpression(), !3093)
    #dbg_value(ptr %1, !3071, !DIExpression(DW_OP_deref), !3093)
    #dbg_value(ptr %2, !3072, !DIExpression(DW_OP_deref), !3093)
    #dbg_value(float %3, !3073, !DIExpression(), !3093)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !3100
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !3101
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !3102
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !3103
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !3104
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !3105
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !3106
    #dbg_value(float 1.000000e+00, !3081, !DIExpression(), !3093)
    #dbg_value(i32 1, !3087, !DIExpression(), !3093)
    #dbg_value(i32 0, !3088, !DIExpression(), !3093)
  %12 = tail call i32 @Port_Rand() #12, !dbg !3107
  %13 = sitofp i32 %12 to float, !dbg !3108
    #dbg_value(float %13, !3083, !DIExpression(), !3093)
  %14 = tail call i32 @Port_Rand() #12, !dbg !3109
  %15 = sitofp i32 %14 to float, !dbg !3110
    #dbg_value(float %15, !3084, !DIExpression(), !3093)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3111
  %17 = load i32, ptr %16, align 4, !dbg !3112
    #dbg_value(i32 %17, !3086, !DIExpression(), !3093)
  %18 = fdiv float %13, 0x41DFFFFFE0000000, !dbg !3113
    #dbg_value(float %18, !3083, !DIExpression(), !3093)
  call void @Vec4_Sub(ptr noundef nonnull %11, ptr noundef %2, ptr noundef %1) #12, !dbg !3114
  call void @Vec3_Normalize(ptr noundef nonnull %11, ptr noundef nonnull %11) #12, !dbg !3115
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !3116
  call void @Vec3_Cross(ptr noundef nonnull %9, ptr noundef nonnull %11, ptr noundef nonnull %19) #12, !dbg !3117
  %20 = fdiv float %15, 0x41DFFFFFE0000000, !dbg !3118
    #dbg_value(float %20, !3084, !DIExpression(), !3093)
  call void @Vec3_Cross(ptr noundef nonnull %10, ptr noundef nonnull %9, ptr noundef nonnull %11) #12, !dbg !3119
  %21 = fadd float %18, 1.000000e+00, !dbg !3120
    #dbg_value(float %21, !3083, !DIExpression(), !3093)
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %1) #12, !dbg !3121
  %22 = fmul float %3, %21, !dbg !3122
    #dbg_value(float %22, !3083, !DIExpression(), !3093)
  %23 = fadd float %20, 1.000000e+00, !dbg !3123
    #dbg_value(float %23, !3084, !DIExpression(), !3093)
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %2) #12, !dbg !3124
    #dbg_value(float 1.000000e+00, !3082, !DIExpression(), !3093)
    #dbg_value(float %3, !3081, !DIExpression(), !3093)
  %24 = fmul float %3, %23, !dbg !3125
    #dbg_value(float %24, !3084, !DIExpression(), !3093)
  %25 = load float, ptr %10, align 4, !dbg !3126
  %26 = fmul float %22, %25, !dbg !3127
  %27 = load float, ptr %6, align 4, !dbg !3128
  %28 = fadd float %27, %26, !dbg !3129
  store float %28, ptr %6, align 4, !dbg !3130, !DIAssignID !3131
    #dbg_assign(float %28, !3075, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3131, ptr %6, !DIExpression(), !3093)
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !3132
  %30 = load float, ptr %29, align 4, !dbg !3132
  %31 = fmul float %22, %30, !dbg !3133
  %32 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !3134
  %33 = load float, ptr %32, align 4, !dbg !3135
  %34 = fadd float %33, %31, !dbg !3136
  store float %34, ptr %32, align 4, !dbg !3137, !DIAssignID !3138
    #dbg_assign(float %34, !3075, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3138, ptr %32, !DIExpression(), !3093)
  %35 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !3139
  %36 = load float, ptr %35, align 4, !dbg !3139
  %37 = fmul float %22, %36, !dbg !3140
  %38 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !3141
  %39 = load float, ptr %38, align 4, !dbg !3142
  %40 = fadd float %39, %37, !dbg !3143
  store float %40, ptr %38, align 4, !dbg !3144, !DIAssignID !3145
    #dbg_assign(float %40, !3075, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3145, ptr %38, !DIExpression(), !3093)
  %41 = fmul float %24, %25, !dbg !3146
  store float %41, ptr %7, align 4, !dbg !3147, !DIAssignID !3148
    #dbg_assign(float %41, !3076, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3148, ptr %7, !DIExpression(), !3093)
  %42 = fmul float %24, %30, !dbg !3149
  %43 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !3150
  store float %42, ptr %43, align 4, !dbg !3151, !DIAssignID !3152
    #dbg_assign(float %42, !3076, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3152, ptr %43, !DIExpression(), !3093)
  %44 = fmul float %24, %36, !dbg !3153
  %45 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !3154
  store float %44, ptr %45, align 4, !dbg !3155, !DIAssignID !3156
    #dbg_assign(float %44, !3076, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3156, ptr %45, !DIExpression(), !3093)
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !3157
  store float 1.000000e+00, ptr %46, align 4, !dbg !3158, !DIAssignID !3159
    #dbg_assign(float 1.000000e+00, !3076, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3159, ptr %46, !DIExpression(), !3093)
  %47 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3160
    #dbg_value(ptr addrspace(271) %47, !3090, !DIExpression(), !3093)
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !3161
  %49 = icmp eq ptr addrspace(271) %48, null, !dbg !3162
  br i1 %49, label %250, label %50, !dbg !3163

50:                                               ; preds = %4
  %51 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %52 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %53 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %54 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %55 = fmul float %3, 3.000000e+00
  br label %56, !dbg !3163

56:                                               ; preds = %50, %238
  %57 = phi ptr addrspace(271) [ %48, %50 ], [ %248, %238 ]
  %58 = phi float [ %3, %50 ], [ %139, %238 ]
  %59 = phi i32 [ 0, %50 ], [ %242, %238 ]
  %60 = phi i32 [ 1, %50 ], [ %241, %238 ]
  %61 = phi i32 [ %17, %50 ], [ %138, %238 ]
    #dbg_value(float %58, !3081, !DIExpression(), !3093)
    #dbg_value(i32 %59, !3088, !DIExpression(), !3093)
    #dbg_value(i32 %60, !3087, !DIExpression(), !3093)
    #dbg_value(i32 %61, !3086, !DIExpression(), !3093)
    #dbg_value(ptr addrspace(271) %57, !3089, !DIExpression(), !3093)
  %62 = load i32, ptr addrspace(271) %57, align 4, !dbg !3164
  %63 = or i32 %62, 1, !dbg !3166
  store i32 %63, ptr addrspace(271) %57, align 4, !dbg !3167
  %64 = icmp eq i32 %59, 0, !dbg !3168
  %65 = call i32 @Port_Rand() #12, !dbg !3170
  %66 = sitofp i32 %65 to float, !dbg !3170
  %67 = fdiv float %66, 0x41DFFFFFE0000000, !dbg !3170
  br i1 %64, label %68, label %85, !dbg !3171

68:                                               ; preds = %56
  %69 = call i32 @Port_Rand() #12, !dbg !3172
  %70 = sitofp i32 %69 to float, !dbg !3174
  %71 = fdiv float %70, 0x41DFFFFFE0000000, !dbg !3175
  %72 = fsub float %67, %71, !dbg !3176
  %73 = fmul float %72, 0x3FC9999980000000, !dbg !3177
  %74 = fmul float %3, %73, !dbg !3178
    #dbg_value(float %74, !3085, !DIExpression(), !3093)
  %75 = load float, ptr %9, align 4, !dbg !3179
  %76 = fmul float %75, %74, !dbg !3180
  %77 = load float, ptr %7, align 4, !dbg !3181
  %78 = fadd float %77, %76, !dbg !3182
    #dbg_assign(float %78, !3076, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3183, ptr %7, !DIExpression(), !3093)
  %79 = load float, ptr %51, align 4, !dbg !3184
  %80 = fmul float %79, %74, !dbg !3185
  %81 = load float, ptr %43, align 4, !dbg !3186
  %82 = fadd float %81, %80, !dbg !3187
    #dbg_assign(float %82, !3076, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3188, ptr %43, !DIExpression(), !3093)
  %83 = load float, ptr %52, align 4, !dbg !3189
  %84 = fmul float %74, %83, !dbg !3190
    #dbg_assign(float %141, !3076, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3191, ptr %45, !DIExpression(), !3093)
  br label %134, !dbg !3192

85:                                               ; preds = %56
    #dbg_value(i32 %61, !3086, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3093)
  %86 = fmul float %67, 5.000000e-01, !dbg !3193
  %87 = fadd float %86, 0x3FD3333320000000, !dbg !3195
  %88 = fmul float %58, %87, !dbg !3196
    #dbg_value(float %88, !3085, !DIExpression(), !3093)
  %89 = fneg float %58, !dbg !3197
    #dbg_value(float %89, !3081, !DIExpression(), !3093)
  %90 = call i32 @llvm.smax.i32(i32 %61, i32 2), !dbg !3198
  %91 = add nsw i32 %90, -1, !dbg !3198
    #dbg_value(i32 %91, !3086, !DIExpression(), !3093)
  %92 = load float, ptr %9, align 4, !dbg !3200
  %93 = fmul float %92, %88, !dbg !3201
  %94 = load float, ptr %7, align 4, !dbg !3202
  %95 = fadd float %94, %93, !dbg !3203
  store float %95, ptr %7, align 4, !dbg !3204, !DIAssignID !3205
    #dbg_assign(float %95, !3076, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3205, ptr %7, !DIExpression(), !3093)
  %96 = load float, ptr %51, align 4, !dbg !3206
  %97 = fmul float %96, %88, !dbg !3207
  %98 = load float, ptr %43, align 4, !dbg !3208
  %99 = fadd float %98, %97, !dbg !3209
  store float %99, ptr %43, align 4, !dbg !3210, !DIAssignID !3211
    #dbg_assign(float %99, !3076, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3211, ptr %43, !DIExpression(), !3093)
  %100 = load float, ptr %52, align 4, !dbg !3212
  %101 = fmul float %88, %100, !dbg !3213
  %102 = load float, ptr %45, align 4, !dbg !3214
  %103 = fadd float %102, %101, !dbg !3215
  store float %103, ptr %45, align 4, !dbg !3216, !DIAssignID !3217
    #dbg_assign(float %103, !3076, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3217, ptr %45, !DIExpression(), !3093)
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %5, ptr noundef nonnull %7) #12, !dbg !3218
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %6, ptr noundef nonnull %8) #12, !dbg !3219
  %104 = uitofp nneg i32 %91 to float, !dbg !3220
  %105 = load float, ptr %8, align 4, !dbg !3221
  %106 = fdiv float %105, %104, !dbg !3222
  store float %106, ptr %8, align 4, !dbg !3223, !DIAssignID !3224
    #dbg_assign(float %106, !3077, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3224, ptr %8, !DIExpression(), !3093)
  %107 = load float, ptr %53, align 4, !dbg !3225
  %108 = fdiv float %107, %104, !dbg !3226
  store float %108, ptr %53, align 4, !dbg !3227, !DIAssignID !3228
    #dbg_assign(float %108, !3077, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3228, ptr %53, !DIExpression(), !3093)
  %109 = load float, ptr %54, align 4, !dbg !3229
  %110 = fdiv float %109, %104, !dbg !3230
  store float %110, ptr %54, align 4, !dbg !3231, !DIAssignID !3232
    #dbg_assign(float %110, !3077, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3232, ptr %54, !DIExpression(), !3093)
  %111 = add nsw i32 %90, -2, !dbg !3233
  %112 = load i32, ptr %16, align 4, !dbg !3234
  %113 = sdiv i32 %111, %112, !dbg !3235
  %114 = sitofp i32 %113 to float, !dbg !3236
  %115 = fsub float 1.000000e+00, %114, !dbg !3237
  %116 = fmul float %115, 0x3FE3333320000000, !dbg !3238
  %117 = fadd float %116, 0x3FD9999980000000, !dbg !3239
    #dbg_value(float %117, !3085, !DIExpression(), !3093)
  %118 = call i32 @Port_Rand() #12, !dbg !3240
  %119 = sitofp i32 %118 to float, !dbg !3241
  %120 = fdiv float %119, 0x41DFFFFFE0000000, !dbg !3242
  %121 = fmul float %120, 0x3FC9999980000000, !dbg !3243
  %122 = fadd float %121, 0x3FEB333320000000, !dbg !3244
  %123 = fmul float %117, %122, !dbg !3245
    #dbg_value(float %123, !3085, !DIExpression(), !3093)
  %124 = load float, ptr %8, align 4, !dbg !3246
  %125 = fmul float %124, %123, !dbg !3247
  %126 = load float, ptr %7, align 4, !dbg !3248
  %127 = fadd float %126, %125, !dbg !3249
    #dbg_assign(float %127, !3076, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3183, ptr %7, !DIExpression(), !3093)
  %128 = load float, ptr %53, align 4, !dbg !3250
  %129 = fmul float %128, %123, !dbg !3251
  %130 = load float, ptr %43, align 4, !dbg !3252
  %131 = fadd float %130, %129, !dbg !3253
    #dbg_assign(float %131, !3076, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3188, ptr %43, !DIExpression(), !3093)
  %132 = load float, ptr %54, align 4, !dbg !3254
  %133 = fmul float %123, %132, !dbg !3255
    #dbg_assign(float %141, !3076, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3191, ptr %45, !DIExpression(), !3093)
  br label %134

134:                                              ; preds = %85, %68
  %135 = phi float [ %133, %85 ], [ %84, %68 ]
  %136 = phi float [ %127, %85 ], [ %78, %68 ], !dbg !3170
  %137 = phi float [ %131, %85 ], [ %82, %68 ], !dbg !3170
  %138 = phi i32 [ %91, %85 ], [ %61, %68 ], !dbg !3093
  %139 = phi float [ %89, %85 ], [ %58, %68 ], !dbg !3093
  %140 = load float, ptr %45, align 4, !dbg !3170
  %141 = fadd float %140, %135, !dbg !3170
  store float %136, ptr %7, align 4, !dbg !3170, !DIAssignID !3183
  store float %137, ptr %43, align 4, !dbg !3170, !DIAssignID !3188
  store float %141, ptr %45, align 4, !dbg !3170, !DIAssignID !3191
    #dbg_value(float %139, !3081, !DIExpression(), !3093)
    #dbg_value(i32 %138, !3086, !DIExpression(), !3093)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !3256
  store float %136, ptr addrspace(271) %142, align 4, !dbg !3257
  %143 = load float, ptr %43, align 4, !dbg !3258
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 20, !dbg !3259
  store float %143, ptr addrspace(271) %144, align 4, !dbg !3260
  %145 = load float, ptr %45, align 4, !dbg !3261
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 24, !dbg !3262
  store float %145, ptr addrspace(271) %146, align 4, !dbg !3263
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 28, !dbg !3264
  store float 1.000000e+00, ptr addrspace(271) %147, align 4, !dbg !3265
  %148 = load i32, ptr %16, align 4, !dbg !3266
  %149 = sdiv i32 %138, %148, !dbg !3267
  %150 = sitofp i32 %149 to float, !dbg !3268
    #dbg_value(float %150, !3085, !DIExpression(), !3093)
  %151 = call i32 @Port_Rand() #12, !dbg !3269
  %152 = sitofp i32 %151 to float, !dbg !3270
  %153 = fdiv float %152, 0x41DFFFFFE0000000, !dbg !3271
    #dbg_value(float %153, !3083, !DIExpression(), !3093)
    #dbg_value(float %157, !3083, !DIExpression(), !3093)
    #dbg_value(float %157, !3083, !DIExpression(), !3093)
    #dbg_assign(float %161, !3076, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3272, ptr %7, !DIExpression(), !3093)
    #dbg_assign(float %161, !3076, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3272, ptr %7, !DIExpression(), !3093)
    #dbg_assign(float %165, !3076, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3273, ptr %43, !DIExpression(), !3093)
    #dbg_assign(float %165, !3076, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3273, ptr %43, !DIExpression(), !3093)
    #dbg_assign(float %169, !3076, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3274, ptr %45, !DIExpression(), !3093)
    #dbg_assign(float %169, !3076, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3274, ptr %45, !DIExpression(), !3093)
    #dbg_value(float %176, !3083, !DIExpression(), !3093)
    #dbg_value(float %176, !3083, !DIExpression(), !3093)
    #dbg_assign(float %180, !3076, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3275, ptr %7, !DIExpression(), !3093)
    #dbg_assign(float %180, !3076, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3275, ptr %7, !DIExpression(), !3093)
    #dbg_assign(float %184, !3076, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3276, ptr %43, !DIExpression(), !3093)
    #dbg_assign(float %184, !3076, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3276, ptr %43, !DIExpression(), !3093)
    #dbg_assign(float %188, !3076, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3277, ptr %45, !DIExpression(), !3093)
    #dbg_assign(float %188, !3076, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3277, ptr %45, !DIExpression(), !3093)
  %154 = fmul float %153, 5.000000e-01, !dbg !3278
  %155 = fadd float %154, 0x3FD3333320000000, !dbg !3278
  %156 = fmul float %155, %150, !dbg !3278
  %157 = fmul float %139, %156, !dbg !3278
  %158 = load float, ptr %9, align 4, !dbg !3278
  %159 = fmul float %157, %158, !dbg !3278
  %160 = load float, ptr %7, align 4, !dbg !3278
  %161 = fadd float %160, %159, !dbg !3278
  store float %161, ptr %7, align 4, !dbg !3278, !DIAssignID !3272
  %162 = load float, ptr %51, align 4, !dbg !3278
  %163 = fmul float %157, %162, !dbg !3278
  %164 = load float, ptr %43, align 4, !dbg !3278
  %165 = fadd float %164, %163, !dbg !3278
  store float %165, ptr %43, align 4, !dbg !3278, !DIAssignID !3273
  %166 = load float, ptr %52, align 4, !dbg !3278
  %167 = fmul float %157, %166, !dbg !3278
  %168 = load float, ptr %45, align 4, !dbg !3278
  %169 = fadd float %168, %167, !dbg !3278
  store float %169, ptr %45, align 4, !dbg !3278, !DIAssignID !3274
  %170 = call i32 @Port_Rand() #12, !dbg !3278
  %171 = sitofp i32 %170 to float, !dbg !3278
  %172 = fdiv float %171, 0x41DFFFFFE0000000, !dbg !3278
  %173 = fmul float %172, 0x3FD9999980000000, !dbg !3278
  %174 = fadd float %173, 0x3FB9999980000000, !dbg !3278
  %175 = fmul float %174, %150, !dbg !3278
  %176 = fmul float %139, %175, !dbg !3278
  %177 = load float, ptr %10, align 4, !dbg !3278
  %178 = fmul float %177, %176, !dbg !3278
  %179 = load float, ptr %7, align 4, !dbg !3278
  %180 = fadd float %179, %178, !dbg !3278
  %181 = load float, ptr %29, align 4, !dbg !3278
  %182 = fmul float %181, %176, !dbg !3278
  %183 = load float, ptr %43, align 4, !dbg !3278
  %184 = fadd float %183, %182, !dbg !3278
  %185 = load float, ptr %35, align 4, !dbg !3278
  %186 = fmul float %176, %185, !dbg !3278
  %187 = load float, ptr %45, align 4, !dbg !3278
  %188 = fadd float %187, %186, !dbg !3278
  store float %180, ptr %7, align 4, !dbg !3278, !DIAssignID !3275
  store float %184, ptr %43, align 4, !dbg !3278, !DIAssignID !3276
  store float %188, ptr %45, align 4, !dbg !3278, !DIAssignID !3277
  %189 = call i32 @Port_Rand() #12, !dbg !3280
  %190 = sitofp i32 %189 to float, !dbg !3281
  %191 = fdiv float %190, 0x41DFFFFFE0000000, !dbg !3282
  %192 = fmul float %191, 0x3FD9999980000000, !dbg !3283
  %193 = fadd float %192, 0x3FE3333320000000, !dbg !3284
  %194 = fmul float %3, %193, !dbg !3285
    #dbg_value(float %194, !3083, !DIExpression(), !3093)
  %195 = load float, ptr %10, align 4, !dbg !3286
  %196 = fmul float %195, %194, !dbg !3287
  %197 = load float, ptr %7, align 4, !dbg !3288
  %198 = fadd float %197, %196, !dbg !3289
  store float %198, ptr %7, align 4, !dbg !3290, !DIAssignID !3291
    #dbg_assign(float %198, !3076, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3291, ptr %7, !DIExpression(), !3093)
  %199 = load float, ptr %29, align 4, !dbg !3292
  %200 = fmul float %199, %194, !dbg !3293
  %201 = load float, ptr %43, align 4, !dbg !3294
  %202 = fadd float %201, %200, !dbg !3295
  store float %202, ptr %43, align 4, !dbg !3296, !DIAssignID !3297
    #dbg_assign(float %202, !3076, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3297, ptr %43, !DIExpression(), !3093)
  %203 = load float, ptr %35, align 4, !dbg !3298
  %204 = fmul float %194, %203, !dbg !3299
  %205 = load float, ptr %45, align 4, !dbg !3300
  %206 = fadd float %205, %204, !dbg !3301
  store float %206, ptr %45, align 4, !dbg !3302, !DIAssignID !3303
    #dbg_assign(float %206, !3076, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3303, ptr %45, !DIExpression(), !3093)
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 32, !dbg !3304
  store float 0x3FC9191920000000, ptr addrspace(271) %207, align 4, !dbg !3305
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 36, !dbg !3306
  store float 0x3FBE1E1E20000000, ptr addrspace(271) %208, align 4, !dbg !3307
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 40, !dbg !3308
  store float 0x3FE2D2D2E0000000, ptr addrspace(271) %209, align 4, !dbg !3309
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 12, !dbg !3310
  store float 0x3FE2D2D2C0000000, ptr addrspace(271) %210, align 4, !dbg !3311
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 44, !dbg !3312
  store float 0.000000e+00, ptr addrspace(271) %211, align 4, !dbg !3313
  br i1 %64, label %238, label %212, !dbg !3314

212:                                              ; preds = %134
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 48, !dbg !3316
  %214 = load ptr addrspace(271), ptr addrspace(271) %213, align 4, !dbg !3316
  %215 = icmp eq ptr addrspace(271) %214, null, !dbg !3317
  br i1 %215, label %238, label %216, !dbg !3318

216:                                              ; preds = %212
  %217 = add nsw i32 %60, 1, !dbg !3319
    #dbg_value(i32 %217, !3087, !DIExpression(), !3093)
  %218 = load i32, ptr addrspace(271) %57, align 4, !dbg !3321
  %219 = or i32 %218, 32, !dbg !3322
  store i32 %219, ptr addrspace(271) %57, align 4, !dbg !3323
  %220 = icmp eq i32 %60, 0, !dbg !3324
  %221 = call i32 @Port_Rand() #12, !dbg !3326
  %222 = sitofp i32 %221 to float, !dbg !3326
  %223 = fdiv float %222, 0x41DFFFFFE0000000, !dbg !3326
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !3326
  %225 = select i1 %220, float 0x3F9EB851E0000000, float 0x3FA9999980000000
  %226 = select i1 %220, float 0x3FA9999980000000, float 0x3FBC28F5C0000000
  %227 = fmul float %223, %225, !dbg !3326
  %228 = fadd float %227, %226, !dbg !3326
  store float %228, ptr addrspace(271) %224, align 4, !dbg !3326
  %229 = call i32 @Port_Rand() #12, !dbg !3326
  %230 = sitofp i32 %229 to float, !dbg !3326
  %231 = fdiv float %230, 0x41DFFFFFE0000000, !dbg !3326
  %232 = fmul float %231, %225, !dbg !3326
  %233 = fadd float %232, %226, !dbg !3326
  %234 = icmp sgt i32 %60, 1, !dbg !3327
  %235 = select i1 %234, i32 0, i32 %217, !dbg !3329
    #dbg_value(i32 %235, !3087, !DIExpression(), !3093)
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4
  %237 = load float, ptr addrspace(271) %236, align 4, !dbg !3330
  br label %238, !dbg !3331

238:                                              ; preds = %134, %212, %216
  %239 = phi float [ %233, %216 ], [ 0x3F947AE140000000, %212 ], [ 0x3F947AE140000000, %134 ], !dbg !3332
  %240 = phi float [ %237, %216 ], [ 0x3F947AE140000000, %212 ], [ 0x3F947AE140000000, %134 ], !dbg !3330
  %241 = phi i32 [ %235, %216 ], [ %60, %212 ], [ %60, %134 ], !dbg !3093
    #dbg_value(i32 %241, !3087, !DIExpression(), !3093)
  %242 = add nuw nsw i32 %59, 1, !dbg !3333
    #dbg_value(i32 %242, !3088, !DIExpression(), !3093)
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !3334
  %244 = fmul float %55, %240, !dbg !3335
  store float %244, ptr addrspace(271) %243, align 4, !dbg !3336
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 8, !dbg !3337
  %246 = fmul float %55, %239, !dbg !3338
  store float %246, ptr addrspace(271) %245, align 4, !dbg !3339
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 48, !dbg !3340
    #dbg_value(ptr addrspace(271) %247, !3090, !DIExpression(), !3093)
    #dbg_value(float %139, !3081, !DIExpression(), !3093)
    #dbg_value(i32 %138, !3086, !DIExpression(), !3093)
  %248 = load ptr addrspace(271), ptr addrspace(271) %247, align 4, !dbg !3161
  %249 = icmp eq ptr addrspace(271) %248, null, !dbg !3341
  br i1 %249, label %250, label %56, !dbg !3342, !llvm.loop !3343

250:                                              ; preds = %238, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !3346
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !3346
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !3346
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !3346
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !3346
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !3346
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !3346
  ret void, !dbg !3347
}

; Function Attrs: noimplicitfloat
declare !dbg !3348 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3349 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3350 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBolt_Step(ptr noundef readonly captures(none) %0, float noundef %1) local_unnamed_addr #0 !dbg !3351 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3366
    #dbg_assign(i1 poison, !3357, !DIExpression(), !3366, ptr %3, !DIExpression(), !3367)
    #dbg_value(ptr %0, !3355, !DIExpression(), !3367)
    #dbg_value(float %1, !3356, !DIExpression(), !3367)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !3368
    #dbg_value(i32 0, !3361, !DIExpression(), !3367)
    #dbg_value(i32 0, !3362, !DIExpression(), !3367)
  %4 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 16) #12, !dbg !3369
  %5 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3370
    #dbg_value(ptr addrspace(271) %5, !3360, !DIExpression(), !3367)
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3371
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3372
  br i1 %7, label %176, label %8, !dbg !3373

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 112
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 116
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 120
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 128
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 132
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 136
  %20 = fmul float %1, 0x3FF1999980000000
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %22, !dbg !3373

22:                                               ; preds = %8, %171
  %23 = phi ptr addrspace(271) [ %6, %8 ], [ %174, %171 ]
  %24 = phi i32 [ 0, %8 ], [ %173, %171 ]
  %25 = phi i32 [ 0, %8 ], [ %172, %171 ]
    #dbg_value(i32 %24, !3361, !DIExpression(), !3367)
    #dbg_value(i32 %25, !3362, !DIExpression(), !3367)
    #dbg_value(ptr addrspace(271) %23, !3358, !DIExpression(), !3367)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !3374
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !3376
    #dbg_value(ptr addrspace(271) %27, !3359, !DIExpression(), !3367)
  %28 = load i32, ptr %9, align 4, !dbg !3377
  %29 = and i32 %28, 2, !dbg !3379
  %30 = icmp eq i32 %29, 0, !dbg !3380
  br i1 %30, label %43, label %31, !dbg !3381

31:                                               ; preds = %22
  %32 = load i32, ptr addrspace(271) %23, align 4, !dbg !3382
  %33 = or i32 %32, 2, !dbg !3384
  store i32 %33, ptr addrspace(271) %23, align 4, !dbg !3385
  %34 = and i32 %32, 16, !dbg !3386
  %35 = icmp eq i32 %34, 0, !dbg !3388
  br i1 %35, label %36, label %51, !dbg !3389

36:                                               ; preds = %31
  %37 = load i32, ptr %10, align 4, !dbg !3390
  %38 = load i32, ptr %11, align 4, !dbg !3393
  %39 = sub nsw i32 %37, %38, !dbg !3394
  %40 = icmp slt i32 %39, %24, !dbg !3395
  br i1 %40, label %51, label %41, !dbg !3396

41:                                               ; preds = %36
  %42 = or i32 %32, 18, !dbg !3397
  br label %49, !dbg !3399

43:                                               ; preds = %22
  %44 = load i32, ptr %11, align 4, !dbg !3400
  %45 = icmp slt i32 %44, %24, !dbg !3403
  %46 = load i32, ptr addrspace(271) %23, align 4, !dbg !3404
  br i1 %45, label %51, label %47, !dbg !3405

47:                                               ; preds = %43
  %48 = or i32 %46, 2, !dbg !3406
  br label %49, !dbg !3408

49:                                               ; preds = %41, %47
  %50 = phi i32 [ %48, %47 ], [ %42, %41 ]
  store i32 %50, ptr addrspace(271) %23, align 4, !dbg !3409
  br label %51, !dbg !3410

51:                                               ; preds = %49, %43, %31, %36
  %52 = phi i32 [ %46, %43 ], [ %33, %36 ], [ %33, %31 ], [ %50, %49 ], !dbg !3404
    #dbg_value(i32 %52, !3363, !DIExpression(), !3367)
  %53 = and i32 %52, 8, !dbg !3410
  %54 = icmp eq i32 %53, 0, !dbg !3412
  br i1 %54, label %55, label %96, !dbg !3413

55:                                               ; preds = %51
  %56 = and i32 %52, 2, !dbg !3414
  %57 = icmp eq i32 %56, 0, !dbg !3417
  br i1 %57, label %171, label %58, !dbg !3418

58:                                               ; preds = %55
  %59 = and i32 %52, 4, !dbg !3419
  %60 = icmp eq i32 %59, 0, !dbg !3422
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 12, !dbg !3423
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !3423
  br i1 %60, label %63, label %80, !dbg !3424

63:                                               ; preds = %58
  %64 = fmul float %62, 0x3FD6666660000000, !dbg !3425
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 44, !dbg !3427
  store float %64, ptr addrspace(271) %65, align 4, !dbg !3428
  %66 = and i32 %52, 32, !dbg !3429
  %67 = icmp eq i32 %66, 0, !dbg !3431
  br i1 %67, label %78, label %68, !dbg !3432

68:                                               ; preds = %63
  %69 = load i32, ptr %21, align 4, !dbg !3433
  %70 = icmp slt i32 %69, 4, !dbg !3436
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !3437
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !3437
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !3437
  %74 = select i1 %70, float 5.500000e+00, float 2.750000e+00
  %75 = fmul float %72, %74, !dbg !3437
  store float %75, ptr addrspace(271) %71, align 4, !dbg !3437
  %76 = load float, ptr addrspace(271) %73, align 4, !dbg !3437
  %77 = fmul float %76, %74, !dbg !3437
  store float %77, ptr addrspace(271) %73, align 4, !dbg !3437
  br label %78, !dbg !3438

78:                                               ; preds = %68, %63
  %79 = or disjoint i32 %52, 4, !dbg !3438
  store i32 %79, ptr addrspace(271) %23, align 4, !dbg !3439
  br label %171, !dbg !3440

80:                                               ; preds = %58
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 44, !dbg !3441
  store float %62, ptr addrspace(271) %81, align 4, !dbg !3443
  %82 = and i32 %52, 32, !dbg !3444
  %83 = icmp eq i32 %82, 0, !dbg !3446
  br i1 %83, label %94, label %84, !dbg !3447

84:                                               ; preds = %80
  %85 = load i32, ptr %21, align 4, !dbg !3448
  %86 = icmp slt i32 %85, 4, !dbg !3451
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !3452
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !3452
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !3452
  %90 = select i1 %86, float 0x3FD3333320000000, float 0x3FE3851EA0000000
  %91 = fmul float %88, %90, !dbg !3452
  store float %91, ptr addrspace(271) %87, align 4, !dbg !3452
  %92 = load float, ptr addrspace(271) %89, align 4, !dbg !3452
  %93 = fmul float %92, %90, !dbg !3452
  store float %93, ptr addrspace(271) %89, align 4, !dbg !3452
  br label %94, !dbg !3453

94:                                               ; preds = %84, %80
  %95 = or disjoint i32 %52, 8, !dbg !3453
  store i32 %95, ptr addrspace(271) %23, align 4, !dbg !3454
  br label %171

96:                                               ; preds = %51
  %97 = and i32 %52, 16, !dbg !3455
  %98 = icmp eq i32 %97, 0, !dbg !3457
  br i1 %98, label %171, label %99, !dbg !3458

99:                                               ; preds = %96
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !3459
  %101 = load float, ptr addrspace(271) %100, align 4, !dbg !3461
  %102 = fmul float %101, 0x3FE9999980000000, !dbg !3462
  store float %102, ptr addrspace(271) %100, align 4, !dbg !3463
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !3464
  %104 = load float, ptr addrspace(271) %103, align 4, !dbg !3465
  %105 = fmul float %104, 0x3FE9999980000000, !dbg !3466
  store float %105, ptr addrspace(271) %103, align 4, !dbg !3467
  %106 = icmp eq ptr addrspace(271) %27, null, !dbg !3468
  br i1 %106, label %112, label %107, !dbg !3470

107:                                              ; preds = %99
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !3471
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !3473
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !3474
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !3475
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %109, ptr noundef %111) #12, !dbg !3476
  br label %145, !dbg !3477

112:                                              ; preds = %99
  %113 = call i32 @Port_Rand() #12, !dbg !3478
  %114 = sitofp i32 %113 to float, !dbg !3480
  %115 = fdiv float %114, 0x41DFFFFFE0000000, !dbg !3481
  %116 = fmul float %115, 0x3FDCCCCCC0000000, !dbg !3482
    #dbg_value(float %116, !3364, !DIExpression(), !3367)
  %117 = load float, ptr %12, align 4, !dbg !3483
  %118 = fmul float %117, %116, !dbg !3484
  store float %118, ptr %3, align 4, !dbg !3485, !DIAssignID !3486
    #dbg_assign(float %118, !3357, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3486, ptr %3, !DIExpression(), !3367)
  %119 = load float, ptr %13, align 4, !dbg !3487
  %120 = fmul float %119, %116, !dbg !3488
  store float %120, ptr %14, align 4, !dbg !3489, !DIAssignID !3490
    #dbg_assign(float %120, !3357, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3490, ptr %14, !DIExpression(), !3367)
  %121 = load float, ptr %15, align 4, !dbg !3491
  %122 = fmul float %116, %121, !dbg !3492
  store float %122, ptr %16, align 4, !dbg !3493, !DIAssignID !3494
    #dbg_assign(float %122, !3357, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3494, ptr %16, !DIExpression(), !3367)
  %123 = call i32 @Port_Rand() #12, !dbg !3495
  %124 = sitofp i32 %123 to float, !dbg !3496
  %125 = fdiv float %124, 0x41DFFFFFE0000000, !dbg !3497
  %126 = fmul float %125, 0x3FD6666660000000, !dbg !3498
  %127 = call i32 @Port_Rand() #12, !dbg !3499
  %128 = sitofp i32 %127 to float, !dbg !3500
  %129 = fdiv float %128, 0x41DFFFFFE0000000, !dbg !3501
  %130 = fmul float %129, 0x3FD6666660000000, !dbg !3502
  %131 = fsub float %126, %130, !dbg !3503
  %132 = fadd float %131, 0xBFD3333320000000, !dbg !3504
    #dbg_value(float %132, !3364, !DIExpression(), !3367)
  %133 = load float, ptr %17, align 4, !dbg !3505
  %134 = fmul float %133, %132, !dbg !3506
  %135 = load float, ptr %3, align 4, !dbg !3507
  %136 = fadd float %135, %134, !dbg !3508
  store float %136, ptr %3, align 4, !dbg !3509, !DIAssignID !3510
    #dbg_assign(float %136, !3357, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3510, ptr %3, !DIExpression(), !3367)
  %137 = load float, ptr %18, align 4, !dbg !3511
  %138 = fmul float %137, %132, !dbg !3512
  %139 = load float, ptr %14, align 4, !dbg !3513
  %140 = fadd float %139, %138, !dbg !3514
  store float %140, ptr %14, align 4, !dbg !3515, !DIAssignID !3516
    #dbg_assign(float %140, !3357, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3516, ptr %14, !DIExpression(), !3367)
  %141 = load float, ptr %19, align 4, !dbg !3517
  %142 = fmul float %132, %141, !dbg !3518
  %143 = load float, ptr %16, align 4, !dbg !3519
  %144 = fadd float %143, %142, !dbg !3520
  store float %144, ptr %16, align 4, !dbg !3521, !DIAssignID !3522
    #dbg_assign(float %144, !3357, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3522, ptr %16, !DIExpression(), !3367)
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #12, !dbg !3523
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %20) #12, !dbg !3524
  br label %145

145:                                              ; preds = %112, %107
  %146 = load float, ptr %3, align 4, !dbg !3525
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !3526
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !3527
  %149 = fadd float %146, %148, !dbg !3528
  store float %149, ptr addrspace(271) %147, align 4, !dbg !3529
  %150 = load float, ptr %14, align 4, !dbg !3530
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 20, !dbg !3531
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !3532
  %153 = fadd float %150, %152, !dbg !3533
  store float %153, ptr addrspace(271) %151, align 4, !dbg !3534
  %154 = load float, ptr %16, align 4, !dbg !3535
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 24, !dbg !3536
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !3537
  %157 = fadd float %154, %156, !dbg !3538
  store float %157, ptr addrspace(271) %155, align 4, !dbg !3539
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 12, !dbg !3540
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !3540
  %160 = fmul float %159, 2.500000e-01, !dbg !3541
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 44, !dbg !3542
  %162 = load float, ptr addrspace(271) %161, align 4, !dbg !3543
  %163 = fsub float %162, %160, !dbg !3544
  store float %163, ptr addrspace(271) %161, align 4, !dbg !3545
  %164 = fmul float %159, 0x3FB9999980000000, !dbg !3546
    #dbg_value(float %164, !3365, !DIExpression(), !3367)
  %165 = fcmp ugt float %163, %164, !dbg !3547
  br i1 %165, label %171, label %166, !dbg !3549

166:                                              ; preds = %145
  store float %164, ptr addrspace(271) %161, align 4, !dbg !3550
  %167 = load i32, ptr %10, align 4, !dbg !3552
  %168 = add nsw i32 %167, -1, !dbg !3554
  %169 = icmp slt i32 %24, %168, !dbg !3555
  %170 = select i1 %169, i32 %25, i32 1, !dbg !3556
  br label %171, !dbg !3556

171:                                              ; preds = %166, %96, %145, %55, %94, %78
  %172 = phi i32 [ %170, %166 ], [ %25, %55 ], [ %25, %145 ], [ %25, %96 ], [ %25, %94 ], [ %25, %78 ], !dbg !3367
    #dbg_value(i32 %172, !3362, !DIExpression(), !3367)
    #dbg_value(ptr addrspace(271) %26, !3360, !DIExpression(), !3367)
  %173 = add nuw nsw i32 %24, 1, !dbg !3557
    #dbg_value(i32 %173, !3361, !DIExpression(), !3367)
  %174 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !3371
  %175 = icmp eq ptr addrspace(271) %174, null, !dbg !3558
  br i1 %175, label %176, label %22, !dbg !3559, !llvm.loop !3560

176:                                              ; preds = %171, %2
  %177 = phi i32 [ 0, %2 ], [ %172, %171 ], !dbg !3563
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !3564
  ret i32 %177, !dbg !3565
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBolt_Draw(ptr noundef readonly captures(none) %0, ptr noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !3566 {
  %4 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !3643
    #dbg_assign(i1 poison, !3619, !DIExpression(), !3643, ptr %4, !DIExpression(), !3644)
  %5 = alloca [2 x %struct.Vec4], align 16, !DIAssignID !3645
    #dbg_assign(i1 poison, !3620, !DIExpression(), !3645, ptr %5, !DIExpression(), !3644)
  %6 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !3646
    #dbg_assign(i1 poison, !3622, !DIExpression(), !3646, ptr %6, !DIExpression(), !3644)
  %7 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !3647
    #dbg_assign(i1 poison, !3623, !DIExpression(), !3647, ptr %7, !DIExpression(), !3644)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !3648
    #dbg_assign(i1 poison, !3624, !DIExpression(), !3648, ptr %8, !DIExpression(), !3644)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !3649
    #dbg_assign(i1 poison, !3625, !DIExpression(), !3649, ptr %9, !DIExpression(), !3644)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !3650
    #dbg_assign(i1 poison, !3626, !DIExpression(), !3650, ptr %10, !DIExpression(), !3644)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !3651
    #dbg_assign(i1 poison, !3627, !DIExpression(), !3651, ptr %11, !DIExpression(), !3644)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !3652
    #dbg_assign(i1 poison, !3628, !DIExpression(), !3652, ptr %12, !DIExpression(), !3644)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !3653
    #dbg_assign(i1 poison, !3629, !DIExpression(), !3653, ptr %13, !DIExpression(), !3644)
  %14 = alloca [4 x %struct.EftNScr], align 16, !DIAssignID !3654
    #dbg_assign(i1 poison, !3630, !DIExpression(), !3654, ptr %14, !DIExpression(), !3644)
  %15 = alloca [4 x i32], align 16, !DIAssignID !3655
    #dbg_assign(i1 poison, !3631, !DIExpression(), !3655, ptr %15, !DIExpression(), !3644)
  %16 = alloca [4 x i32], align 16, !DIAssignID !3656
    #dbg_assign(i1 poison, !3632, !DIExpression(), !3656, ptr %16, !DIExpression(), !3644)
    #dbg_value(ptr %0, !3616, !DIExpression(), !3644)
    #dbg_value(ptr %1, !3617, !DIExpression(), !3644)
    #dbg_value(float %2, !3618, !DIExpression(), !3644)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !3657
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !3658
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !3659
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !3660
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !3661
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !3662
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !3663
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !3664
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !3665
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !3666
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !3667
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !3668
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !3669
  %17 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3670
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 544, !dbg !3671
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3672
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef %19) #12, !dbg !3673
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3674
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !3675
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %20, ptr noundef nonnull %21) #12, !dbg !3676
    #dbg_value(i32 1, !3634, !DIExpression(), !3644)
    #dbg_value(i32 0, !3635, !DIExpression(), !3644)
  %22 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3677
    #dbg_value(ptr addrspace(271) %22, !3639, !DIExpression(), !3644)
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !3678
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !3680
  br i1 %24, label %399, label %25, !dbg !3681

25:                                               ; preds = %3
  %26 = getelementptr inbounds nuw i8, ptr %9, i64 12
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 44
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 48
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 60
  %35 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %36 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %37 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %38 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %39 = getelementptr inbounds nuw i8, ptr %7, i64 20
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %41 = getelementptr inbounds nuw i8, ptr %7, i64 28
  %42 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %43 = getelementptr inbounds nuw i8, ptr %7, i64 36
  %44 = getelementptr inbounds nuw i8, ptr %7, i64 40
  %45 = getelementptr inbounds nuw i8, ptr %7, i64 44
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 48
  %47 = getelementptr inbounds nuw i8, ptr %7, i64 52
  %48 = getelementptr inbounds nuw i8, ptr %7, i64 56
  %49 = getelementptr inbounds nuw i8, ptr %7, i64 60
  %50 = getelementptr inbounds nuw i8, ptr %15, i64 4
  %51 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %52 = getelementptr inbounds nuw i8, ptr %15, i64 12
  %53 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %54 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %55 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %56 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %57 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %58 = getelementptr inbounds nuw i8, ptr %16, i64 12
  %59 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %60 = getelementptr inbounds nuw i8, ptr %6, i64 40
  %61 = getelementptr inbounds nuw i8, ptr %6, i64 48
  %62 = getelementptr inbounds nuw i8, ptr %6, i64 56
  %63 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %64 = getelementptr inbounds nuw i8, ptr %6, i64 20
  %65 = getelementptr inbounds nuw i8, ptr %6, i64 36
  %66 = getelementptr inbounds nuw i8, ptr %6, i64 52
  %67 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %68 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %69 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %70 = getelementptr inbounds nuw i8, ptr %14, i64 20
  %71 = getelementptr inbounds nuw i8, ptr %14, i64 24
  %72 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %73 = getelementptr inbounds nuw i8, ptr %14, i64 36
  %74 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %75 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %76 = getelementptr inbounds nuw i8, ptr %14, i64 52
  %77 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 3736
  %79 = getelementptr inbounds nuw i8, ptr %14, i64 44
  %80 = getelementptr inbounds nuw i8, ptr %14, i64 12
  %81 = getelementptr inbounds nuw i8, ptr %14, i64 28
  %82 = getelementptr inbounds nuw i8, ptr %14, i64 20
  %83 = getelementptr inbounds nuw i8, ptr %14, i64 24
  %84 = getelementptr inbounds nuw i8, ptr %14, i64 44
  %85 = getelementptr inbounds nuw i8, ptr %14, i64 36
  %86 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %87 = getelementptr inbounds nuw i8, ptr %14, i64 60
  %88 = getelementptr inbounds nuw i8, ptr %14, i64 52
  %89 = getelementptr inbounds nuw i8, ptr %14, i64 56
  br label %90, !dbg !3681

90:                                               ; preds = %25, %394
  %91 = phi ptr addrspace(271) [ %23, %25 ], [ %397, %394 ]
  %92 = phi i32 [ 1, %25 ], [ %396, %394 ]
  %93 = phi i32 [ 0, %25 ], [ %395, %394 ]
    #dbg_value(i32 %92, !3634, !DIExpression(), !3644)
    #dbg_value(i32 %93, !3635, !DIExpression(), !3644)
    #dbg_value(ptr addrspace(271) %91, !3637, !DIExpression(), !3644)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 48, !dbg !3682
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !3684
    #dbg_value(ptr addrspace(271) %95, !3638, !DIExpression(), !3644)
  %96 = icmp eq ptr addrspace(271) %95, null, !dbg !3685
  br i1 %96, label %399, label %97, !dbg !3687

97:                                               ; preds = %90
  %98 = load i32, ptr addrspace(271) %91, align 4, !dbg !3688
  %99 = and i32 %98, 2, !dbg !3690
  %100 = icmp eq i32 %99, 0, !dbg !3691
  br i1 %100, label %394, label %101, !dbg !3692

101:                                              ; preds = %97
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 16, !dbg !3693
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !3694
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 16, !dbg !3695
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !3696
  call void @Vec4_Sub(ptr noundef nonnull %11, ptr noundef %103, ptr noundef %105) #12, !dbg !3697
    #dbg_value(i32 0, !3633, !DIExpression(), !3644)
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef nonnull %8, ptr noundef %105) #12, !dbg !3698
  store float 1.000000e+00, ptr %26, align 4, !dbg !3699, !DIAssignID !3700
    #dbg_assign(float 1.000000e+00, !3625, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3700, ptr %26, !DIExpression(), !3644)
  call void @Vec4_Sub(ptr noundef nonnull %12, ptr noundef nonnull %9, ptr noundef nonnull %10) #12, !dbg !3701
  call void @Vec3_Cross(ptr noundef nonnull %11, ptr noundef nonnull %11, ptr noundef nonnull %12) #12, !dbg !3702
  call void @Vec3_Normalize(ptr noundef nonnull %11, ptr noundef nonnull %11) #12, !dbg !3703
  %106 = icmp eq i32 %92, 0, !dbg !3704
  br i1 %106, label %113, label %107, !dbg !3706

107:                                              ; preds = %101
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 8, !dbg !3707
  %109 = load float, ptr addrspace(271) %108, align 4, !dbg !3707
  call void @Vec3_Scale(ptr noundef nonnull %13, ptr noundef nonnull %11, float noundef %109) #12, !dbg !3709
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %9, ptr noundef nonnull %13) #12, !dbg !3710
  store float 1.000000e+00, ptr %27, align 4, !dbg !3711, !DIAssignID !3712
    #dbg_assign(float 1.000000e+00, !3619, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3712, ptr %27, !DIExpression(), !3644)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 4, !dbg !3713
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !3713
  %112 = fneg float %111, !dbg !3714
  call void @Vec3_Scale(ptr noundef nonnull %13, ptr noundef nonnull %11, float noundef %112) #12, !dbg !3715
  call void @Vec4_Add(ptr noundef nonnull %28, ptr noundef nonnull %9, ptr noundef nonnull %13) #12, !dbg !3716
  store float 1.000000e+00, ptr %29, align 4, !dbg !3717, !DIAssignID !3718
    #dbg_assign(float 1.000000e+00, !3619, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3718, ptr %29, !DIExpression(), !3644)
  br label %114, !dbg !3719

113:                                              ; preds = %101
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %5) #12, !dbg !3720
  call void @Vec4_Copy(ptr noundef nonnull %28, ptr noundef nonnull %30) #12, !dbg !3722
  br label %114

114:                                              ; preds = %113, %107
  %115 = add nsw i32 %93, 1, !dbg !3723
    #dbg_value(i32 %115, !3636, !DIExpression(), !3644)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 8, !dbg !3724
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !3724
  call void @Vec3_Scale(ptr noundef nonnull %13, ptr noundef nonnull %11, float noundef %117) #12, !dbg !3725
  call void @Vec4_Add(ptr noundef nonnull %31, ptr noundef nonnull %9, ptr noundef nonnull %13) #12, !dbg !3726
  store float 1.000000e+00, ptr %32, align 4, !dbg !3727, !DIAssignID !3728
    #dbg_assign(float 1.000000e+00, !3619, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3728, ptr %32, !DIExpression(), !3644)
    #dbg_value(i32 0, !3634, !DIExpression(), !3644)
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 4, !dbg !3729
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !3729
  %120 = fneg float %119, !dbg !3730
  call void @Vec3_Scale(ptr noundef nonnull %13, ptr noundef nonnull %11, float noundef %120) #12, !dbg !3731
  call void @Vec4_Add(ptr noundef nonnull %33, ptr noundef nonnull %9, ptr noundef nonnull %13) #12, !dbg !3732
  store float 1.000000e+00, ptr %34, align 4, !dbg !3733, !DIAssignID !3734
    #dbg_assign(float 1.000000e+00, !3619, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !3734, ptr %34, !DIExpression(), !3644)
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %31) #12, !dbg !3735
  call void @Vec4_Copy(ptr noundef nonnull %30, ptr noundef nonnull %33) #12, !dbg !3736
  %121 = srem i32 %93, 2, !dbg !3737
  %122 = sitofp i32 %121 to float, !dbg !3738
  store float %122, ptr %7, align 16, !dbg !3739, !DIAssignID !3740
    #dbg_assign(float %122, !3623, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740, ptr %7, !DIExpression(), !3644)
  %123 = srem i32 %115, 2, !dbg !3741
  %124 = sitofp i32 %123 to float, !dbg !3742
  store float %124, ptr %35, align 4, !dbg !3743, !DIAssignID !3744
    #dbg_assign(float %124, !3623, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3744, ptr %35, !DIExpression(), !3644)
  store float 1.000000e+00, ptr %36, align 8, !dbg !3745, !DIAssignID !3746
    #dbg_assign(float 1.000000e+00, !3623, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3746, ptr %36, !DIExpression(), !3644)
  store float 0.000000e+00, ptr %37, align 4, !dbg !3747, !DIAssignID !3748
    #dbg_assign(float 0.000000e+00, !3623, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3748, ptr %37, !DIExpression(), !3644)
  store float %122, ptr %38, align 16, !dbg !3749, !DIAssignID !3750
    #dbg_assign(float %122, !3623, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3750, ptr %38, !DIExpression(), !3644)
  store float %122, ptr %39, align 4, !dbg !3751, !DIAssignID !3752
    #dbg_assign(float %122, !3623, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3752, ptr %39, !DIExpression(), !3644)
  store float 1.000000e+00, ptr %40, align 8, !dbg !3753, !DIAssignID !3754
    #dbg_assign(float 1.000000e+00, !3623, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3754, ptr %40, !DIExpression(), !3644)
  store float 0.000000e+00, ptr %41, align 4, !dbg !3755, !DIAssignID !3756
    #dbg_assign(float 0.000000e+00, !3623, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3756, ptr %41, !DIExpression(), !3644)
  store float %124, ptr %42, align 16, !dbg !3757, !DIAssignID !3758
    #dbg_assign(float %124, !3623, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3758, ptr %42, !DIExpression(), !3644)
  store float %124, ptr %43, align 4, !dbg !3759, !DIAssignID !3760
    #dbg_assign(float %124, !3623, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3760, ptr %43, !DIExpression(), !3644)
  store float 1.000000e+00, ptr %44, align 8, !dbg !3761, !DIAssignID !3762
    #dbg_assign(float 1.000000e+00, !3623, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3762, ptr %44, !DIExpression(), !3644)
  store float 0.000000e+00, ptr %45, align 4, !dbg !3763, !DIAssignID !3764
    #dbg_assign(float 0.000000e+00, !3623, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3764, ptr %45, !DIExpression(), !3644)
  store float %124, ptr %46, align 16, !dbg !3765, !DIAssignID !3766
    #dbg_assign(float %124, !3623, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3766, ptr %46, !DIExpression(), !3644)
  store float %122, ptr %47, align 4, !dbg !3767, !DIAssignID !3768
    #dbg_assign(float %122, !3623, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !3768, ptr %47, !DIExpression(), !3644)
  store float 1.000000e+00, ptr %48, align 8, !dbg !3769, !DIAssignID !3770
    #dbg_assign(float 1.000000e+00, !3623, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !3770, ptr %48, !DIExpression(), !3644)
  store float 0.000000e+00, ptr %49, align 4, !dbg !3771, !DIAssignID !3772
    #dbg_assign(float 0.000000e+00, !3623, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !3772, ptr %49, !DIExpression(), !3644)
    #dbg_value(i64 0, !3641, !DIExpression(), !3644)
  %125 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %14, ptr noundef nonnull %4) #12, !dbg !3773
  %126 = load i32, ptr %80, align 4, !dbg !3776
  %127 = sitofp i32 %126 to float, !dbg !3777
  %128 = fdiv float 1.000000e+00, %127, !dbg !3778
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %7, float noundef %128) #12, !dbg !3779
  %129 = load i32, ptr %14, align 16, !dbg !3780
  %130 = icmp ugt i32 %129, 65520, !dbg !3782
  %131 = load i32, ptr %67, align 4
  %132 = icmp ugt i32 %131, 65520
  %133 = select i1 %130, i1 true, i1 %132, !dbg !3783
  %134 = load i32, ptr %68, align 8
  %135 = icmp slt i32 %134, 0
    #dbg_value(i64 0, !3641, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3644)
  %136 = select i1 %133, i1 true, i1 %135, !dbg !3783
  br i1 %136, label %394, label %137, !dbg !3783

137:                                              ; preds = %114
    #dbg_value(i64 1, !3641, !DIExpression(), !3644)
  %138 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %69, ptr noundef nonnull %28) #12, !dbg !3773
  %139 = load i32, ptr %81, align 4, !dbg !3776
  %140 = sitofp i32 %139 to float, !dbg !3777
  %141 = fdiv float 1.000000e+00, %140, !dbg !3778
  call void @Vec4_Scale(ptr noundef nonnull %54, ptr noundef nonnull %38, float noundef %141) #12, !dbg !3779
  %142 = load i32, ptr %69, align 16, !dbg !3780
  %143 = icmp ugt i32 %142, 65520, !dbg !3784
  %144 = load i32, ptr %82, align 4
  %145 = icmp ugt i32 %144, 65520
  %146 = select i1 %143, i1 true, i1 %145, !dbg !3785
  %147 = load i32, ptr %83, align 8
  %148 = icmp slt i32 %147, 0
    #dbg_value(i64 1, !3641, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3644)
  %149 = select i1 %146, i1 true, i1 %148, !dbg !3785
  br i1 %149, label %394, label %150, !dbg !3785

150:                                              ; preds = %137
    #dbg_value(i64 2, !3641, !DIExpression(), !3644)
  %151 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %72, ptr noundef nonnull %31) #12, !dbg !3773
  %152 = load i32, ptr %84, align 4, !dbg !3776
  %153 = sitofp i32 %152 to float, !dbg !3777
  %154 = fdiv float 1.000000e+00, %153, !dbg !3778
  call void @Vec4_Scale(ptr noundef nonnull %59, ptr noundef nonnull %42, float noundef %154) #12, !dbg !3779
  %155 = load i32, ptr %72, align 16, !dbg !3780
  %156 = icmp ugt i32 %155, 65520, !dbg !3786
  %157 = load i32, ptr %85, align 4
  %158 = icmp ugt i32 %157, 65520
  %159 = select i1 %156, i1 true, i1 %158, !dbg !3787
  %160 = load i32, ptr %86, align 8
  %161 = icmp slt i32 %160, 0
    #dbg_value(i64 2, !3641, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3644)
  %162 = select i1 %159, i1 true, i1 %161, !dbg !3787
  br i1 %162, label %394, label %163, !dbg !3787

163:                                              ; preds = %150
    #dbg_value(i64 3, !3641, !DIExpression(), !3644)
  %164 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %75, ptr noundef nonnull %33) #12, !dbg !3773
  %165 = load i32, ptr %87, align 4, !dbg !3776
  %166 = sitofp i32 %165 to float, !dbg !3777
  %167 = fdiv float 1.000000e+00, %166, !dbg !3778
  call void @Vec4_Scale(ptr noundef nonnull %61, ptr noundef nonnull %46, float noundef %167) #12, !dbg !3779
  %168 = load i32, ptr %75, align 16, !dbg !3780
  %169 = icmp ugt i32 %168, 65520, !dbg !3788
  %170 = load i32, ptr %88, align 4
  %171 = icmp ugt i32 %170, 65520
  %172 = select i1 %169, i1 true, i1 %171, !dbg !3789
  %173 = load i32, ptr %89, align 8
  %174 = icmp slt i32 %173, 0
    #dbg_value(i64 3, !3641, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3644)
  %175 = select i1 %172, i1 true, i1 %174, !dbg !3789
  br i1 %175, label %394, label %176, !dbg !3789

176:                                              ; preds = %163
    #dbg_value(i32 poison, !3641, !DIExpression(), !3644)
  %177 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !3790
    #dbg_value(ptr addrspace(271) %177, !3640, !DIExpression(), !3644)
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 144, !dbg !3793
  store ptr addrspace(271) %178, ptr @gOtCur, align 4, !dbg !3794
  %179 = icmp eq ptr addrspace(271) %177, null, !dbg !3795
  br i1 %179, label %399, label %180, !dbg !3797

180:                                              ; preds = %176
  store i32 536870920, ptr addrspace(271) %177, align 8, !dbg !3798
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 12, !dbg !3799
  store i32 1342177288, ptr addrspace(271) %181, align 4, !dbg !3800
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 32, !dbg !3801
  store i64 92, ptr addrspace(271) %182, align 8, !dbg !3802
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 8, !dbg !3803
  store i32 268435456, ptr addrspace(271) %183, align 8, !dbg !3804
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 16, !dbg !3805
  store i64 -2017612633061949439, ptr addrspace(271) %184, align 8, !dbg !3806
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 24, !dbg !3807
  store i64 18599481537995104, ptr addrspace(271) %185, align 8, !dbg !3808
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 4, !dbg !3809
  store ptr addrspace(271) null, ptr addrspace(271) %186, align 4, !dbg !3810
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 32, !dbg !3811
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !3811
  %189 = fmul float %188, 2.550000e+02, !dbg !3812
  %190 = fptosi float %189 to i32, !dbg !3813
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 36, !dbg !3814
  %192 = load float, ptr addrspace(271) %191, align 4, !dbg !3814
  %193 = fmul float %192, 2.550000e+02, !dbg !3815
  %194 = fptosi float %193 to i32, !dbg !3816
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 40, !dbg !3817
  %196 = load float, ptr addrspace(271) %195, align 4, !dbg !3817
  %197 = fmul float %196, 2.550000e+02, !dbg !3818
  %198 = fptosi float %197 to i32, !dbg !3819
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 44, !dbg !3820
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !3820
  %201 = fmul float %200, 2.550000e+02, !dbg !3821
  %202 = fmul float %2, %201, !dbg !3822
  %203 = fptosi float %202 to i32, !dbg !3823
  call void @IVec4_Set(ptr noundef nonnull %15, i32 noundef %190, i32 noundef %194, i32 noundef %198, i32 noundef %203) #12, !dbg !3824
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 32, !dbg !3825
  %205 = load float, ptr addrspace(271) %204, align 4, !dbg !3825
  %206 = fmul float %205, 2.550000e+02, !dbg !3826
  %207 = fptosi float %206 to i32, !dbg !3827
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 36, !dbg !3828
  %209 = load float, ptr addrspace(271) %208, align 4, !dbg !3828
  %210 = fmul float %209, 2.550000e+02, !dbg !3829
  %211 = fptosi float %210 to i32, !dbg !3830
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 40, !dbg !3831
  %213 = load float, ptr addrspace(271) %212, align 4, !dbg !3831
  %214 = fmul float %213, 2.550000e+02, !dbg !3832
  %215 = fptosi float %214 to i32, !dbg !3833
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 44, !dbg !3834
  %217 = load float, ptr addrspace(271) %216, align 4, !dbg !3834
  %218 = fmul float %217, 2.550000e+02, !dbg !3835
  %219 = fmul float %2, %218, !dbg !3836
  %220 = fptosi float %219 to i32, !dbg !3837
  call void @IVec4_Set(ptr noundef nonnull %16, i32 noundef %207, i32 noundef %211, i32 noundef %215, i32 noundef %220) #12, !dbg !3838
  %221 = load i32, ptr %15, align 16, !dbg !3839
  %222 = trunc i32 %221 to i8, !dbg !3840
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 48, !dbg !3841
  store i8 %222, ptr addrspace(271) %223, align 8, !dbg !3842
  %224 = load i32, ptr %50, align 4, !dbg !3843
  %225 = trunc i32 %224 to i8, !dbg !3844
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 49, !dbg !3845
  store i8 %225, ptr addrspace(271) %226, align 1, !dbg !3846
  %227 = load i32, ptr %51, align 8, !dbg !3847
  %228 = trunc i32 %227 to i8, !dbg !3848
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 50, !dbg !3849
  store i8 %228, ptr addrspace(271) %229, align 2, !dbg !3850
  %230 = load i32, ptr %52, align 4, !dbg !3851
  %231 = trunc i32 %230 to i8, !dbg !3852
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 51, !dbg !3853
  store i8 %231, ptr addrspace(271) %232, align 1, !dbg !3854
  %233 = load float, ptr %53, align 8, !dbg !3855
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 52, !dbg !3856
  store float %233, ptr addrspace(271) %234, align 4, !dbg !3857
  %235 = load i32, ptr %15, align 16, !dbg !3858
  %236 = trunc i32 %235 to i8, !dbg !3859
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 72, !dbg !3860
  store i8 %236, ptr addrspace(271) %237, align 8, !dbg !3861
  %238 = load i32, ptr %50, align 4, !dbg !3862
  %239 = trunc i32 %238 to i8, !dbg !3863
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 73, !dbg !3864
  store i8 %239, ptr addrspace(271) %240, align 1, !dbg !3865
  %241 = load i32, ptr %51, align 8, !dbg !3866
  %242 = trunc i32 %241 to i8, !dbg !3867
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 74, !dbg !3868
  store i8 %242, ptr addrspace(271) %243, align 2, !dbg !3869
  %244 = load i32, ptr %52, align 4, !dbg !3870
  %245 = trunc i32 %244 to i8, !dbg !3871
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 75, !dbg !3872
  store i8 %245, ptr addrspace(271) %246, align 1, !dbg !3873
  %247 = load float, ptr %55, align 8, !dbg !3874
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 76, !dbg !3875
  store float %247, ptr addrspace(271) %248, align 4, !dbg !3876
  %249 = load i32, ptr %16, align 16, !dbg !3877
  %250 = trunc i32 %249 to i8, !dbg !3878
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 96, !dbg !3879
  store i8 %250, ptr addrspace(271) %251, align 8, !dbg !3880
  %252 = load i32, ptr %56, align 4, !dbg !3881
  %253 = trunc i32 %252 to i8, !dbg !3882
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 97, !dbg !3883
  store i8 %253, ptr addrspace(271) %254, align 1, !dbg !3884
  %255 = load i32, ptr %57, align 8, !dbg !3885
  %256 = trunc i32 %255 to i8, !dbg !3886
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 98, !dbg !3887
  store i8 %256, ptr addrspace(271) %257, align 2, !dbg !3888
  %258 = load i32, ptr %58, align 4, !dbg !3889
  %259 = trunc i32 %258 to i8, !dbg !3890
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 99, !dbg !3891
  store i8 %259, ptr addrspace(271) %260, align 1, !dbg !3892
  %261 = load float, ptr %60, align 8, !dbg !3893
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 100, !dbg !3894
  store float %261, ptr addrspace(271) %262, align 4, !dbg !3895
  %263 = load i32, ptr %16, align 16, !dbg !3896
  %264 = trunc i32 %263 to i8, !dbg !3897
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 120, !dbg !3898
  store i8 %264, ptr addrspace(271) %265, align 8, !dbg !3899
  %266 = load i32, ptr %56, align 4, !dbg !3900
  %267 = trunc i32 %266 to i8, !dbg !3901
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 121, !dbg !3902
  store i8 %267, ptr addrspace(271) %268, align 1, !dbg !3903
  %269 = load i32, ptr %57, align 8, !dbg !3904
  %270 = trunc i32 %269 to i8, !dbg !3905
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 122, !dbg !3906
  store i8 %270, ptr addrspace(271) %271, align 2, !dbg !3907
  %272 = load i32, ptr %58, align 4, !dbg !3908
  %273 = trunc i32 %272 to i8, !dbg !3909
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 123, !dbg !3910
  store i8 %273, ptr addrspace(271) %274, align 1, !dbg !3911
  %275 = load float, ptr %62, align 8, !dbg !3912
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 124, !dbg !3913
  store float %275, ptr addrspace(271) %276, align 4, !dbg !3914
  %277 = load float, ptr %6, align 16, !dbg !3915
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 56, !dbg !3916
  store float %277, ptr addrspace(271) %278, align 8, !dbg !3917
  %279 = load float, ptr %63, align 4, !dbg !3918
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 60, !dbg !3919
  store float %279, ptr addrspace(271) %280, align 4, !dbg !3920
  %281 = load float, ptr %54, align 16, !dbg !3921
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 80, !dbg !3922
  store float %281, ptr addrspace(271) %282, align 8, !dbg !3923
  %283 = load float, ptr %64, align 4, !dbg !3924
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 84, !dbg !3925
  store float %283, ptr addrspace(271) %284, align 4, !dbg !3926
  %285 = load float, ptr %59, align 16, !dbg !3927
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 104, !dbg !3928
  store float %285, ptr addrspace(271) %286, align 8, !dbg !3929
  %287 = load float, ptr %65, align 4, !dbg !3930
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 108, !dbg !3931
  store float %287, ptr addrspace(271) %288, align 4, !dbg !3932
  %289 = load float, ptr %61, align 16, !dbg !3933
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 128, !dbg !3934
  store float %289, ptr addrspace(271) %290, align 8, !dbg !3935
  %291 = load float, ptr %66, align 4, !dbg !3936
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 132, !dbg !3937
  store float %291, ptr addrspace(271) %292, align 4, !dbg !3938
  %293 = load i32, ptr %14, align 16, !dbg !3939
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 64, !dbg !3940
  %295 = load i64, ptr addrspace(271) %294, align 8, !dbg !3941
  %296 = and i32 %293, 65535, !dbg !3941
  %297 = zext nneg i32 %296 to i64, !dbg !3941
  %298 = and i64 %295, -65536, !dbg !3941
  %299 = or disjoint i64 %298, %297, !dbg !3942
  store i64 %299, ptr addrspace(271) %294, align 8, !dbg !3943
  %300 = load i32, ptr %67, align 4, !dbg !3944
  %301 = shl i32 %300, 16, !dbg !3945
  %302 = zext i32 %301 to i64, !dbg !3945
  %303 = and i64 %299, -4294901761, !dbg !3945
  %304 = or disjoint i64 %303, %302, !dbg !3946
  store i64 %304, ptr addrspace(271) %294, align 8, !dbg !3947
  %305 = load i32, ptr %68, align 8, !dbg !3948
  %306 = and i32 %305, 16777215, !dbg !3949
  %307 = zext nneg i32 %306 to i64, !dbg !3949
  %308 = shl nuw nsw i64 %307, 32, !dbg !3949
  %309 = and i64 %304, 4294967295, !dbg !3949
  %310 = or disjoint i64 %308, %309, !dbg !3950
  %311 = or disjoint i64 %310, -72057594037927936, !dbg !3951
  store i64 %311, ptr addrspace(271) %294, align 8, !dbg !3952
  %312 = load i32, ptr %69, align 16, !dbg !3953
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 88, !dbg !3954
  %314 = load i64, ptr addrspace(271) %313, align 8, !dbg !3955
  %315 = and i32 %312, 65535, !dbg !3955
  %316 = zext nneg i32 %315 to i64, !dbg !3955
  %317 = and i64 %314, -65536, !dbg !3955
  %318 = or disjoint i64 %317, %316, !dbg !3956
  store i64 %318, ptr addrspace(271) %313, align 8, !dbg !3957
  %319 = load i32, ptr %70, align 4, !dbg !3958
  %320 = shl i32 %319, 16, !dbg !3959
  %321 = zext i32 %320 to i64, !dbg !3959
  %322 = and i64 %318, -4294901761, !dbg !3959
  %323 = or disjoint i64 %322, %321, !dbg !3960
  store i64 %323, ptr addrspace(271) %313, align 8, !dbg !3961
  %324 = load i32, ptr %71, align 8, !dbg !3962
  %325 = and i32 %324, 16777215, !dbg !3963
  %326 = zext nneg i32 %325 to i64, !dbg !3963
  %327 = shl nuw nsw i64 %326, 32, !dbg !3963
  %328 = and i64 %323, 4294967295, !dbg !3963
  %329 = or disjoint i64 %327, %328, !dbg !3964
  %330 = or disjoint i64 %329, -72057594037927936, !dbg !3965
  store i64 %330, ptr addrspace(271) %313, align 8, !dbg !3966
  %331 = load i32, ptr %72, align 16, !dbg !3967
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 112, !dbg !3968
  %333 = load i64, ptr addrspace(271) %332, align 8, !dbg !3969
  %334 = and i32 %331, 65535, !dbg !3969
  %335 = zext nneg i32 %334 to i64, !dbg !3969
  %336 = and i64 %333, -65536, !dbg !3969
  %337 = or disjoint i64 %336, %335, !dbg !3970
  store i64 %337, ptr addrspace(271) %332, align 8, !dbg !3971
  %338 = load i32, ptr %73, align 4, !dbg !3972
  %339 = shl i32 %338, 16, !dbg !3973
  %340 = zext i32 %339 to i64, !dbg !3973
  %341 = and i64 %337, -4294901761, !dbg !3973
  %342 = or disjoint i64 %341, %340, !dbg !3974
  store i64 %342, ptr addrspace(271) %332, align 8, !dbg !3975
  %343 = load i32, ptr %74, align 8, !dbg !3976
  %344 = and i32 %343, 16777215, !dbg !3977
  %345 = zext nneg i32 %344 to i64, !dbg !3977
  %346 = shl nuw nsw i64 %345, 32, !dbg !3977
  %347 = and i64 %342, 4294967295, !dbg !3977
  %348 = or disjoint i64 %346, %347, !dbg !3978
  %349 = or disjoint i64 %348, -72057594037927936, !dbg !3979
  store i64 %349, ptr addrspace(271) %332, align 8, !dbg !3980
  %350 = load i32, ptr %75, align 16, !dbg !3981
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 136, !dbg !3982
  %352 = load i64, ptr addrspace(271) %351, align 8, !dbg !3983
  %353 = and i32 %350, 65535, !dbg !3983
  %354 = zext nneg i32 %353 to i64, !dbg !3983
  %355 = and i64 %352, -65536, !dbg !3983
  %356 = or disjoint i64 %355, %354, !dbg !3984
  store i64 %356, ptr addrspace(271) %351, align 8, !dbg !3985
  %357 = load i32, ptr %76, align 4, !dbg !3986
  %358 = shl i32 %357, 16, !dbg !3987
  %359 = zext i32 %358 to i64, !dbg !3987
  %360 = and i64 %356, -4294901761, !dbg !3987
  %361 = or disjoint i64 %360, %359, !dbg !3988
  store i64 %361, ptr addrspace(271) %351, align 8, !dbg !3989
  %362 = load i32, ptr %77, align 8, !dbg !3990
  %363 = and i32 %362, 16777215, !dbg !3991
  %364 = zext nneg i32 %363 to i64, !dbg !3991
  %365 = shl nuw nsw i64 %364, 32, !dbg !3991
  %366 = and i64 %361, 4294967295, !dbg !3991
  %367 = or disjoint i64 %365, %366, !dbg !3992
  %368 = or disjoint i64 %367, -72057594037927936, !dbg !3993
  store i64 %368, ptr addrspace(271) %351, align 8, !dbg !3994
  %369 = load i64, ptr %78, align 8, !dbg !3995
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 40, !dbg !3996
  store i64 %369, ptr addrspace(271) %370, align 8, !dbg !3997
  %371 = load i32, ptr %68, align 8, !dbg !3998
  %372 = load i32, ptr %71, align 8, !dbg !3999
  %373 = add nsw i32 %372, %371, !dbg !4000
  %374 = load i32, ptr %74, align 8, !dbg !4001
  %375 = add nsw i32 %373, %374, !dbg !4002
  %376 = load i32, ptr %79, align 4, !dbg !4003
  %377 = add nsw i32 %375, %376, !dbg !4004
  %378 = ashr i32 %377, 10, !dbg !4005
    #dbg_value(i32 %378, !3642, !DIExpression(), !3644)
    #dbg_value(ptr poison, !1107, !DIExpression(), !4006)
    #dbg_value(i32 %378, !1113, !DIExpression(), !4006)
    #dbg_value(i32 poison, !1114, !DIExpression(), !4006)
  %379 = icmp slt i32 %378, 0, !dbg !4008
  br i1 %379, label %380, label %382, !dbg !4009

380:                                              ; preds = %180
  %381 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4010
    #dbg_value(ptr addrspace(271) %390, !1115, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !4006)
  br label %389, !dbg !4011

382:                                              ; preds = %180
  %383 = icmp samesign ugt i32 %378, 4095, !dbg !4012
  %384 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4013
    #dbg_value(ptr addrspace(271) %390, !1115, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !4006)
  br i1 %383, label %385, label %387, !dbg !4014

385:                                              ; preds = %382
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %384, i32 65520, !dbg !4015
  br label %389, !dbg !4016

387:                                              ; preds = %382
  %388 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %384, i32 %378, !dbg !4017
  br label %389

389:                                              ; preds = %380, %385, %387
  %390 = phi ptr addrspace(271) [ %386, %385 ], [ %388, %387 ], [ %381, %380 ]
    #dbg_value(i32 1, !1114, !DIExpression(), !4006)
    #dbg_value(ptr addrspace(271) %390, !1115, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !4006)
  %391 = getelementptr inbounds nuw i8, ptr addrspace(271) %390, i32 12, !dbg !4018
  %392 = load ptr addrspace(271), ptr addrspace(271) %391, align 4, !dbg !4018
  %393 = getelementptr inbounds nuw i8, ptr addrspace(271) %392, i32 4, !dbg !4019
  store ptr addrspace(271) %177, ptr addrspace(271) %393, align 4, !dbg !4020
  store ptr addrspace(271) %177, ptr addrspace(271) %391, align 4, !dbg !4021
  br label %394, !dbg !4022

394:                                              ; preds = %114, %137, %150, %163, %389, %97
  %395 = phi i32 [ %115, %114 ], [ %115, %163 ], [ %115, %150 ], [ %115, %137 ], [ %93, %97 ], [ %115, %389 ]
  %396 = phi i32 [ 0, %114 ], [ 0, %163 ], [ 0, %150 ], [ 0, %137 ], [ %92, %97 ], [ 0, %389 ]
  %397 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !3678
    #dbg_value(i32 %396, !3634, !DIExpression(), !3644)
    #dbg_value(ptr addrspace(271) %94, !3639, !DIExpression(), !3644)
    #dbg_value(i32 %395, !3635, !DIExpression(), !3644)
  %398 = icmp eq ptr addrspace(271) %397, null, !dbg !4023
  br i1 %398, label %399, label %90, !dbg !4024, !llvm.loop !4025

399:                                              ; preds = %90, %176, %394, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !4028
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !4028
  ret void, !dbg !4029
}

; Function Attrs: noimplicitfloat
declare !dbg !4030 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4031 dso_local void @IVec4_Set(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBolt_Start(ptr noundef captures(none) %0, ptr noundef initializes((16, 32)) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr dead_on_return noundef readonly captures(none) %6, ptr dead_on_return noundef readonly captures(none) %7, float noundef %8, float noundef %9) local_unnamed_addr #0 !dbg !4034 {
  %11 = alloca %struct.Vec4, align 16, !DIAssignID !4058
    #dbg_assign(i1 poison, !4048, !DIExpression(), !4058, ptr %11, !DIExpression(), !4059)
  %12 = alloca %struct.Vec4, align 16, !DIAssignID !4060
    #dbg_assign(i1 poison, !4049, !DIExpression(), !4060, ptr %12, !DIExpression(), !4059)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !4061
    #dbg_assign(i1 poison, !4050, !DIExpression(), !4061, ptr %13, !DIExpression(), !4059)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !4062
    #dbg_assign(i1 poison, !4051, !DIExpression(), !4062, ptr %14, !DIExpression(), !4059)
  %15 = alloca %struct.EftVec, align 16
  %16 = alloca %struct.EftVec, align 16
    #dbg_value(ptr %0, !4038, !DIExpression(), !4059)
    #dbg_value(ptr %1, !4039, !DIExpression(), !4059)
    #dbg_value(i32 %2, !4040, !DIExpression(), !4059)
    #dbg_value(i32 %3, !4041, !DIExpression(), !4059)
    #dbg_value(i32 %4, !4042, !DIExpression(), !4059)
    #dbg_value(i32 %5, !4043, !DIExpression(), !4059)
    #dbg_value(ptr %6, !4044, !DIExpression(DW_OP_deref), !4059)
    #dbg_value(ptr %7, !4045, !DIExpression(DW_OP_deref), !4059)
    #dbg_value(float %8, !4046, !DIExpression(), !4059)
    #dbg_value(float %9, !4047, !DIExpression(), !4059)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !4063
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !4064
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !4065
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !4066
    #dbg_value(float 1.000000e+00, !4052, !DIExpression(), !4059)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !4067
  store i32 %3, ptr %17, align 4, !dbg !4068
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !4069
  store i32 %5, ptr %18, align 4, !dbg !4070
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !4071
  %20 = load i32, ptr %19, align 4, !dbg !4072
  %21 = or i32 %20, 1, !dbg !4073
  store i32 %21, ptr %19, align 4, !dbg !4074
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !4075
  store i32 %4, ptr %22, align 4, !dbg !4076
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !4077
  store float 3.000000e+01, ptr %23, align 4, !dbg !4078
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !4079
  tail call void @BtlCharApi_GetNodePos(i32 noundef %2, i32 noundef %4, ptr noundef nonnull %24) #12, !dbg !4080
  %25 = load float, ptr %6, align 16, !dbg !4081
  %26 = fmul float %8, %25, !dbg !4082
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !4083
  store float %26, ptr %27, align 4, !dbg !4084
  %28 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !4085
  %29 = load float, ptr %28, align 4, !dbg !4085
  %30 = fmul float %8, %29, !dbg !4086
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !4087
  store float %30, ptr %31, align 4, !dbg !4088
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !4089
  store float 1.000000e+00, ptr %32, align 4, !dbg !4090
  %33 = load float, ptr %7, align 16, !dbg !4091
  %34 = fmul float %8, %33, !dbg !4092
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !4093
  store float %34, ptr %35, align 4, !dbg !4094
  %36 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !4095
  %37 = load float, ptr %36, align 4, !dbg !4095
  %38 = fmul float %8, %37, !dbg !4096
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !4097
  store float %38, ptr %39, align 4, !dbg !4098
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !4099
  store float 1.000000e+00, ptr %40, align 4, !dbg !4100
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !4101
  store float %9, ptr %41, align 4, !dbg !4102
  %42 = load i32, ptr %18, align 4, !dbg !4103
  call void @BtlCharApi_GetNodePos(i32 noundef %2, i32 noundef %42, ptr noundef nonnull %13) #12, !dbg !4104
  call void @Vec4_Sub(ptr noundef nonnull %13, ptr noundef nonnull %13, ptr noundef nonnull %24) #12, !dbg !4105
  %43 = load float, ptr %24, align 4, !dbg !4106
  %44 = load float, ptr %13, align 4, !dbg !4107
  %45 = load float, ptr %41, align 4, !dbg !4108
  %46 = fmul float %44, %45, !dbg !4109
  %47 = fadd float %43, %46, !dbg !4110
    #dbg_value(float %47, !4054, !DIExpression(), !4059)
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !4111
  %49 = load float, ptr %48, align 4, !dbg !4111
  %50 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !4112
  %51 = load float, ptr %50, align 4, !dbg !4112
  %52 = fmul float %45, %51, !dbg !4113
  %53 = fadd float %49, %52, !dbg !4114
    #dbg_value(float %53, !4055, !DIExpression(), !4059)
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !4115
  %55 = load float, ptr %54, align 4, !dbg !4115
  %56 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !4116
  %57 = load float, ptr %56, align 4, !dbg !4116
  %58 = fmul float %45, %57, !dbg !4117
  %59 = fadd float %55, %58, !dbg !4118
    #dbg_value(float %59, !4056, !DIExpression(), !4059)
  %60 = load float, ptr %27, align 4, !dbg !4119
  %61 = fadd float %47, %60, !dbg !4120
  store float %61, ptr %11, align 16, !dbg !4121, !DIAssignID !4122
    #dbg_assign(float %61, !4048, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4122, ptr %11, !DIExpression(), !4059)
  %62 = load float, ptr %31, align 4, !dbg !4123
  %63 = fadd float %53, %62, !dbg !4124
  %64 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !4125
  store float %63, ptr %64, align 4, !dbg !4126, !DIAssignID !4127
    #dbg_assign(float %63, !4048, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4127, ptr %64, !DIExpression(), !4059)
  %65 = load float, ptr %32, align 4, !dbg !4128
  %66 = fadd float %59, %65, !dbg !4129
  %67 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !4130
  store float %66, ptr %67, align 8, !dbg !4131, !DIAssignID !4132
    #dbg_assign(float %66, !4048, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4132, ptr %67, !DIExpression(), !4059)
  %68 = getelementptr inbounds nuw i8, ptr %11, i64 12, !dbg !4133
  store float 1.000000e+00, ptr %68, align 4, !dbg !4134, !DIAssignID !4135
    #dbg_assign(float 1.000000e+00, !4048, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4135, ptr %68, !DIExpression(), !4059)
  %69 = load float, ptr %35, align 4, !dbg !4136
  %70 = fadd float %47, %69, !dbg !4137
  store float %70, ptr %12, align 16, !dbg !4138, !DIAssignID !4139
    #dbg_assign(float %70, !4049, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4139, ptr %12, !DIExpression(), !4059)
  %71 = load float, ptr %39, align 4, !dbg !4140
  %72 = fadd float %53, %71, !dbg !4141
  %73 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !4142
  store float %72, ptr %73, align 4, !dbg !4143, !DIAssignID !4144
    #dbg_assign(float %72, !4049, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4144, ptr %73, !DIExpression(), !4059)
  %74 = load float, ptr %40, align 4, !dbg !4145
  %75 = fadd float %59, %74, !dbg !4146
  %76 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !4147
  store float %75, ptr %76, align 8, !dbg !4148, !DIAssignID !4149
    #dbg_assign(float %75, !4049, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4149, ptr %76, !DIExpression(), !4059)
  %77 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !4150
  store float 1.000000e+00, ptr %77, align 4, !dbg !4151, !DIAssignID !4152
    #dbg_assign(float 1.000000e+00, !4049, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4152, ptr %77, !DIExpression(), !4059)
  call void @Vec4_Sub(ptr noundef nonnull %14, ptr noundef nonnull %12, ptr noundef nonnull %11) #12, !dbg !4153
  %78 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !4154
  call void @Vec3_Normalize(ptr noundef nonnull %78, ptr noundef nonnull %14) #12, !dbg !4155
  %79 = load float, ptr %6, align 16, !dbg !4156
  %80 = load float, ptr %7, align 16, !dbg !4157
  %81 = fadd float %79, %80, !dbg !4158
  %82 = fmul float %81, 5.000000e-01, !dbg !4159
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !4160
  store float %82, ptr %83, align 4, !dbg !4161
  %84 = load float, ptr %28, align 4, !dbg !4162
  %85 = load float, ptr %36, align 4, !dbg !4163
  %86 = fadd float %84, %85, !dbg !4164
  %87 = fmul float %86, 5.000000e-01, !dbg !4165
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !4166
  store float %87, ptr %88, align 4, !dbg !4167
  %89 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !4168
  %90 = load float, ptr %89, align 8, !dbg !4168
  %91 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !4169
  %92 = load float, ptr %91, align 8, !dbg !4169
  %93 = fadd float %90, %92, !dbg !4170
  %94 = fmul float %93, 5.000000e-01, !dbg !4171
  %95 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !4172
  store float %94, ptr %95, align 4, !dbg !4173
  %96 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !4174
  store float 1.000000e+00, ptr %96, align 4, !dbg !4175
  call void @Vec3_Normalize(ptr noundef nonnull %83, ptr noundef nonnull %83) #12, !dbg !4176
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 3744, !dbg !4177
  %98 = load float, ptr %97, align 8, !dbg !4177
  %99 = fmul float %98, 0x3FE3333320000000, !dbg !4178
    #dbg_value(float %99, !4053, !DIExpression(), !4059)
  %100 = load float, ptr %83, align 4, !dbg !4179
  %101 = fmul float %100, %99, !dbg !4180
  %102 = load float, ptr %27, align 4, !dbg !4181
  %103 = fsub float %102, %101, !dbg !4182
  store float %103, ptr %27, align 4, !dbg !4183
  %104 = load float, ptr %88, align 4, !dbg !4184
  %105 = fmul float %99, %104, !dbg !4185
  %106 = load float, ptr %31, align 4, !dbg !4186
  %107 = fsub float %106, %105, !dbg !4187
  store float %107, ptr %31, align 4, !dbg !4188
  %108 = load float, ptr %95, align 4, !dbg !4189
  %109 = fmul float %99, %108, !dbg !4190
  %110 = load float, ptr %32, align 4, !dbg !4191
  %111 = fsub float %110, %109, !dbg !4192
  store float %111, ptr %32, align 4, !dbg !4193
  %112 = load float, ptr %35, align 4, !dbg !4194
  %113 = fsub float %112, %101, !dbg !4195
  store float %113, ptr %35, align 4, !dbg !4196
  %114 = load float, ptr %39, align 4, !dbg !4197
  %115 = fsub float %114, %105, !dbg !4198
  store float %115, ptr %39, align 4, !dbg !4199
  %116 = load float, ptr %40, align 4, !dbg !4200
  %117 = fsub float %116, %109, !dbg !4201
  store float %117, ptr %40, align 4, !dbg !4202
  %118 = call float @Vec3_Dot(ptr noundef nonnull %14, ptr noundef nonnull %14) #12, !dbg !4203
  %119 = call float @Port_sqrtf(float noundef %118) #12, !dbg !4204
  %120 = load float, ptr %97, align 8, !dbg !4205
  %121 = fdiv float %119, %120, !dbg !4206
  %122 = fadd float %121, 3.000000e+00, !dbg !4207
  %123 = fptosi float %122 to i32, !dbg !4208
    #dbg_value(i32 %123, !4057, !DIExpression(), !4059)
  %124 = call i32 @llvm.smin.i32(i32 %123, i32 10), !dbg !4209
    #dbg_value(i32 %124, !4057, !DIExpression(), !4059)
    #dbg_value(ptr %1, !2969, !DIExpression(), !4211)
    #dbg_value(i32 %124, !2970, !DIExpression(), !4211)
    #dbg_value(ptr addrspace(271) null, !2971, !DIExpression(), !4211)
    #dbg_value(i32 1, !2972, !DIExpression(), !4211)
    #dbg_value(i32 0, !2974, !DIExpression(), !4211)
  %125 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !4213
    #dbg_value(i32 poison, !2975, !DIExpression(), !4211)
    #dbg_value(i32 0, !2973, !DIExpression(), !4211)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 4, !dbg !4214
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !4214
  %128 = icmp sgt i32 %127, 0, !dbg !4215
  br i1 %128, label %132, label %129, !dbg !4216

129:                                              ; preds = %10
    #dbg_value(i32 0, !2974, !DIExpression(), !4211)
  %130 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4217
  store i32 0, ptr %130, align 4, !dbg !4218
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4219
  store i32 0, ptr %131, align 4, !dbg !4220
  br label %198, !dbg !4221

132:                                              ; preds = %10
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 12, !dbg !4223
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !4224
    #dbg_value(i32 %134, !2975, !DIExpression(), !4211)
  br label %135, !dbg !4225

135:                                              ; preds = %174, %132
  %136 = phi ptr addrspace(271) [ %176, %174 ], [ %125, %132 ]
  %137 = phi ptr addrspace(271) [ %179, %174 ], [ null, %132 ]
  %138 = phi i32 [ %183, %174 ], [ %134, %132 ]
  %139 = phi i32 [ %178, %174 ], [ 0, %132 ]
  %140 = phi i32 [ %184, %174 ], [ 0, %132 ]
  %141 = phi i32 [ %177, %174 ], [ 1, %132 ]
    #dbg_value(ptr addrspace(271) %137, !2971, !DIExpression(), !4211)
    #dbg_value(i32 %138, !2975, !DIExpression(), !4211)
    #dbg_value(i32 %139, !2974, !DIExpression(), !4211)
    #dbg_value(i32 %140, !2973, !DIExpression(), !4211)
    #dbg_value(i32 %141, !2972, !DIExpression(), !4211)
  %142 = shl i32 %138, 6, !dbg !4226
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 8, !dbg !4227
  %144 = load ptr addrspace(271), ptr addrspace(271) %143, align 8, !dbg !4227
  %145 = ptrtoint ptr addrspace(271) %144 to i32, !dbg !4228
  %146 = add i32 %142, %145, !dbg !4229
  %147 = inttoptr i32 %146 to ptr addrspace(271), !dbg !4230
    #dbg_value(ptr addrspace(271) %147, !2976, !DIExpression(), !4211)
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !4231
  %149 = icmp eq i32 %148, 0, !dbg !4232
  br i1 %149, label %152, label %150, !dbg !4233

150:                                              ; preds = %135
  %151 = add nsw i32 %138, 1, !dbg !4234
  br label %174, !dbg !4233

152:                                              ; preds = %135
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 48, !dbg !4235
  store ptr addrspace(271) null, ptr addrspace(271) %153, align 4, !dbg !4236
  %154 = icmp eq i32 %141, 0, !dbg !4237
  br i1 %154, label %156, label %155, !dbg !4238

155:                                              ; preds = %152
  store ptr addrspace(271) %147, ptr %1, align 4, !dbg !4239
    #dbg_value(i32 0, !2972, !DIExpression(), !4211)
  br label %158, !dbg !4240

156:                                              ; preds = %152
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 48, !dbg !4241
  store ptr addrspace(271) %147, ptr addrspace(271) %157, align 4, !dbg !4242
  br label %158

158:                                              ; preds = %156, %155
    #dbg_value(i32 0, !2972, !DIExpression(), !4211)
    #dbg_value(ptr addrspace(271) %147, !2971, !DIExpression(), !4211)
  %159 = add nsw i32 %138, 1, !dbg !4243
  %160 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !4244
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 12, !dbg !4245
  store i32 %159, ptr addrspace(271) %161, align 4, !dbg !4246
  %162 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !4247
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 12, !dbg !4248
  %164 = load i32, ptr addrspace(271) %163, align 4, !dbg !4248
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 4, !dbg !4249
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !4249
  %167 = icmp slt i32 %164, %166, !dbg !4250
  br i1 %167, label %169, label %168, !dbg !4251

168:                                              ; preds = %158
  store i32 0, ptr addrspace(271) %163, align 4, !dbg !4252
  br label %169, !dbg !4253

169:                                              ; preds = %168, %158
  %170 = add nsw i32 %139, 1, !dbg !4254
    #dbg_value(i32 %170, !2974, !DIExpression(), !4211)
  %171 = icmp slt i32 %170, %124, !dbg !4255
  br i1 %171, label %172, label %186, !dbg !4256

172:                                              ; preds = %169
  %173 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !4257
  br label %174, !dbg !4256

174:                                              ; preds = %172, %150
  %175 = phi i32 [ %151, %150 ], [ %159, %172 ], !dbg !4234
  %176 = phi ptr addrspace(271) [ %136, %150 ], [ %173, %172 ], !dbg !4257
  %177 = phi i32 [ %141, %150 ], [ 0, %172 ], !dbg !4211
  %178 = phi i32 [ %139, %150 ], [ %170, %172 ], !dbg !4211
  %179 = phi ptr addrspace(271) [ %137, %150 ], [ %147, %172 ], !dbg !4211
    #dbg_value(ptr addrspace(271) %179, !2971, !DIExpression(), !4211)
    #dbg_value(i32 %178, !2974, !DIExpression(), !4211)
    #dbg_value(i32 %177, !2972, !DIExpression(), !4211)
    #dbg_value(i32 %175, !2975, !DIExpression(), !4211)
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 4, !dbg !4258
  %181 = load i32, ptr addrspace(271) %180, align 4, !dbg !4258
  %182 = icmp slt i32 %175, %181, !dbg !4259
  %183 = select i1 %182, i32 %175, i32 0, !dbg !4260
    #dbg_value(i32 %183, !2975, !DIExpression(), !4211)
  %184 = add nuw nsw i32 %140, 1, !dbg !4261
    #dbg_value(i32 %184, !2973, !DIExpression(), !4211)
  %185 = icmp slt i32 %184, %181, !dbg !4262
  br i1 %185, label %135, label %186, !dbg !4263, !llvm.loop !4264

186:                                              ; preds = %169, %174
  %187 = phi i32 [ %178, %174 ], [ %170, %169 ], !dbg !4211
    #dbg_value(i32 %187, !2974, !DIExpression(), !4211)
  %188 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4217
  store i32 %187, ptr %188, align 4, !dbg !4266
  %189 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4219
  store i32 0, ptr %189, align 4, !dbg !4267
  %190 = icmp sgt i32 %187, 2, !dbg !4268
  br i1 %190, label %191, label %198, !dbg !4269

191:                                              ; preds = %186
  %192 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !4270
  %193 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !4272
  %194 = load float, ptr %97, align 8, !dbg !4273
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !4274
  %p32fix.1 = addrspacecast ptr addrspace(271) %192 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %15, ptr noundef align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !4274
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !4274
  %p32fix.2 = addrspacecast ptr addrspace(271) %193 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef align 4 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !4274
  call void @EftBolt_Shape(ptr noundef nonnull %1, ptr dead_on_return noundef nonnull %15, ptr dead_on_return noundef nonnull %16, float noundef %194) #13, !dbg !4274
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !4274
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !4274
  %195 = getelementptr inbounds nuw i8, ptr %0, i64 3704, !dbg !4275
  %196 = load i32, ptr %195, align 8, !dbg !4276
  %197 = add nsw i32 %196, 1, !dbg !4277
  store i32 %197, ptr %195, align 8, !dbg !4278
  br label %207, !dbg !4279

198:                                              ; preds = %129, %186
    #dbg_value(ptr %1, !3045, !DIExpression(), !4280)
  %199 = load ptr addrspace(271), ptr %1, align 4, !dbg !4283
  %200 = icmp eq ptr addrspace(271) %199, null, !dbg !4284
  br i1 %200, label %206, label %201, !dbg !4285

201:                                              ; preds = %198, %201
  %202 = phi ptr addrspace(271) [ %204, %201 ], [ %199, %198 ], !dbg !4286
    #dbg_value(ptr addrspace(271) %202, !3046, !DIExpression(), !4280)
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 48, !dbg !4287
  %204 = load ptr addrspace(271), ptr addrspace(271) %203, align 4, !dbg !4288
    #dbg_value(ptr addrspace(271) %204, !3047, !DIExpression(), !4280)
  store i32 0, ptr addrspace(271) %202, align 4, !dbg !4289
    #dbg_value(ptr addrspace(271) %204, !3046, !DIExpression(), !4280)
  %205 = icmp eq ptr addrspace(271) %204, null, !dbg !4290
  br i1 %205, label %206, label %201, !dbg !4291, !llvm.loop !4292

206:                                              ; preds = %201, %198
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !4295
  br label %207, !dbg !4296

207:                                              ; preds = %191, %206
  %208 = phi i32 [ 1, %191 ], [ 0, %206 ], !dbg !4059
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !4297
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !4297
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !4297
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !4297
  ret i32 %208, !dbg !4298
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBolt_UpdateAll(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4299 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4309
    #dbg_assign(i1 poison, !4305, !DIExpression(), !4309, ptr %3, !DIExpression(), !4310)
    #dbg_value(ptr %0, !4303, !DIExpression(), !4310)
    #dbg_value(i32 %1, !4304, !DIExpression(), !4310)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !4311
    #dbg_value(i32 0, !4308, !DIExpression(), !4310)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3704
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3744
  br label %9, !dbg !4312

9:                                                ; preds = %2, %92
  %10 = phi i64 [ 0, %2 ], [ %93, %92 ]
    #dbg_value(i64 %10, !4308, !DIExpression(), !4310)
  %11 = getelementptr inbounds nuw %struct.EftBolt, ptr %4, i64 %10, !dbg !4313
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !4316
    #dbg_value(ptr addrspace(271) %12, !4306, !DIExpression(), !4310)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !4317
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !4317
  %15 = and i32 %14, 1, !dbg !4319
  %16 = icmp eq i32 %15, 0, !dbg !4320
  br i1 %16, label %92, label %17, !dbg !4321

17:                                               ; preds = %9
  %18 = and i32 %14, 4, !dbg !4322
  %19 = icmp eq i32 %18, 0, !dbg !4325
  br i1 %19, label %20, label %81, !dbg !4326

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !4327
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !4327
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !4329
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !4330
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %22, ptr noundef %24) #12, !dbg !4331
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24, !dbg !4332
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !4332
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %26, ptr noundef nonnull %3) #12, !dbg !4333
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef %24) #12, !dbg !4334
  %27 = load float, ptr %3, align 4, !dbg !4335
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !4336
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !4336
  %30 = fmul float %27, %29, !dbg !4337
  %31 = load float, ptr addrspace(271) %23, align 4, !dbg !4338
  %32 = fadd float %31, %30, !dbg !4339
  store float %32, ptr addrspace(271) %23, align 4, !dbg !4340
  %33 = load float, ptr %6, align 4, !dbg !4341
  %34 = fmul float %29, %33, !dbg !4342
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 52, !dbg !4343
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !4344
  %37 = fadd float %36, %34, !dbg !4345
  store float %37, ptr addrspace(271) %35, align 4, !dbg !4346
  %38 = load float, ptr %7, align 4, !dbg !4347
  %39 = fmul float %29, %38, !dbg !4348
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !4349
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !4350
  %42 = fadd float %41, %39, !dbg !4351
  store float %42, ptr addrspace(271) %40, align 4, !dbg !4352
  %43 = load float, ptr %8, align 8, !dbg !4353
  %44 = call i32 @EftBolt_Step(ptr noundef nonnull %11, float noundef %43) #13, !dbg !4355
  %45 = icmp eq i32 %44, 0, !dbg !4356
  %46 = load i32, ptr addrspace(271) %13, align 4, !dbg !4357
  br i1 %45, label %49, label %47, !dbg !4359

47:                                               ; preds = %20
  %48 = or i32 %46, 4, !dbg !4360
  store i32 %48, ptr addrspace(271) %13, align 4, !dbg !4362
  br label %49, !dbg !4363

49:                                               ; preds = %47, %20
  %50 = phi i32 [ %48, %47 ], [ %46, %20 ], !dbg !4357
  %51 = and i32 %50, 2, !dbg !4364
  %52 = icmp eq i32 %51, 0, !dbg !4365
  br i1 %52, label %53, label %64, !dbg !4366

53:                                               ; preds = %49
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !4367
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !4367
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !4370
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !4370
  %58 = icmp slt i32 %55, %57, !dbg !4371
  br i1 %58, label %59, label %73, !dbg !4372

59:                                               ; preds = %53
  %60 = add nsw i32 %57, %55, !dbg !4373
  store i32 %60, ptr addrspace(271) %54, align 4, !dbg !4375
  %61 = icmp slt i32 %55, 0, !dbg !4376
  br i1 %61, label %73, label %62, !dbg !4378

62:                                               ; preds = %59
  store i32 %57, ptr addrspace(271) %54, align 4, !dbg !4379
  %63 = or disjoint i32 %50, 2, !dbg !4381
  store i32 %63, ptr addrspace(271) %13, align 4, !dbg !4382
  br label %64, !dbg !4383

64:                                               ; preds = %49, %62
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !4384
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !4384
  %67 = icmp sgt i32 %66, 0, !dbg !4388
  br i1 %67, label %68, label %73, !dbg !4389

68:                                               ; preds = %64
  %69 = call i32 @Port_Rand() #12, !dbg !4390
  %70 = srem i32 %69, 2, !dbg !4392
  %71 = sub nsw i32 %66, %70, !dbg !4393
  %72 = call i32 @llvm.usub.sat.i32(i32 %71, i32 2), !dbg !4394
  store i32 %72, ptr addrspace(271) %65, align 4, !dbg !4396
  br label %73, !dbg !4394

73:                                               ; preds = %59, %53, %68, %64
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 28, !dbg !4397
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !4398
  %76 = fadd float %75, -1.000000e+00, !dbg !4399
  store float %76, ptr addrspace(271) %74, align 4, !dbg !4400
  %77 = fcmp ugt float %76, 0.000000e+00, !dbg !4401
  br i1 %77, label %92, label %78, !dbg !4403

78:                                               ; preds = %73
  %79 = load i32, ptr addrspace(271) %13, align 4, !dbg !4404
  %80 = or i32 %79, 4, !dbg !4406
  store i32 %80, ptr addrspace(271) %13, align 4, !dbg !4407
  br label %92, !dbg !4408

81:                                               ; preds = %17
    #dbg_value(ptr %11, !3045, !DIExpression(), !4409)
  %82 = load ptr addrspace(271), ptr %11, align 4, !dbg !4412
  %83 = icmp eq ptr addrspace(271) %82, null, !dbg !4413
  br i1 %83, label %89, label %84, !dbg !4414

84:                                               ; preds = %81, %84
  %85 = phi ptr addrspace(271) [ %87, %84 ], [ %82, %81 ], !dbg !4415
    #dbg_value(ptr addrspace(271) %85, !3046, !DIExpression(), !4409)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 48, !dbg !4416
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !4417
    #dbg_value(ptr addrspace(271) %87, !3047, !DIExpression(), !4409)
  store i32 0, ptr addrspace(271) %85, align 4, !dbg !4418
    #dbg_value(ptr addrspace(271) %87, !3046, !DIExpression(), !4409)
  %88 = icmp eq ptr addrspace(271) %87, null, !dbg !4419
  br i1 %88, label %89, label %84, !dbg !4420, !llvm.loop !4421

89:                                               ; preds = %84, %81
  store ptr addrspace(271) null, ptr %11, align 4, !dbg !4424
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !4425
  %90 = load i32, ptr %5, align 8, !dbg !4426
  %91 = add nsw i32 %90, -1, !dbg !4427
  store i32 %91, ptr %5, align 8, !dbg !4428
  br label %92

92:                                               ; preds = %9, %73, %78, %89
  %93 = add nuw nsw i64 %10, 1, !dbg !4429
    #dbg_value(i64 %93, !4308, !DIExpression(), !4310)
  %94 = icmp eq i64 %93, 10, !dbg !4430
  br i1 %94, label %95, label %9, !dbg !4431, !llvm.loop !4432

95:                                               ; preds = %92
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !4435
  ret void, !dbg !4436
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBolt_DrawAll(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !4437 {
    #dbg_value(ptr %0, !4441, !DIExpression(), !4445)
    #dbg_value(float %1, !4442, !DIExpression(), !4445)
  tail call void @Vu0Cur_Push() #12, !dbg !4446
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4447
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !4448
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4449
  tail call void @Vu0Cur_LoadMtx(ptr noundef %5) #12, !dbg !4450
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4451
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4452
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(), !4445)
    #dbg_value(i32 0, !4444, !DIExpression(), !4445)
    #dbg_value(i32 0, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(), !4445)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !4453
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !4453
  %10 = and i32 %9, 1, !dbg !4457
  %11 = icmp eq i32 %10, 0, !dbg !4458
  br i1 %11, label %13, label %12, !dbg !4459

12:                                               ; preds = %2
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef nonnull %6, float noundef %1) #13, !dbg !4460
  br label %13, !dbg !4462

13:                                               ; preds = %2, %12
    #dbg_value(i32 1, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !4445)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 156, !dbg !4453
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !4453
  %16 = and i32 %15, 1, !dbg !4457
  %17 = icmp eq i32 %16, 0, !dbg !4463
  br i1 %17, label %21, label %18, !dbg !4464

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144, !dbg !4465
    #dbg_value(ptr addrspace(271) %19, !4443, !DIExpression(), !4445)
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !4466
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef %20, float noundef %1) #13, !dbg !4460
  br label %21, !dbg !4462

21:                                               ; preds = %18, %13
    #dbg_value(i32 2, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 288, DW_OP_stack_value), !4445)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 300, !dbg !4453
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !4453
  %24 = and i32 %23, 1, !dbg !4457
  %25 = icmp eq i32 %24, 0, !dbg !4467
  br i1 %25, label %29, label %26, !dbg !4468

26:                                               ; preds = %21
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 288, !dbg !4469
    #dbg_value(ptr addrspace(271) %27, !4443, !DIExpression(), !4445)
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !4466
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef %28, float noundef %1) #13, !dbg !4460
  br label %29, !dbg !4462

29:                                               ; preds = %26, %21
    #dbg_value(i32 3, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 432, DW_OP_stack_value), !4445)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 444, !dbg !4453
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !4453
  %32 = and i32 %31, 1, !dbg !4457
  %33 = icmp eq i32 %32, 0, !dbg !4470
  br i1 %33, label %37, label %34, !dbg !4471

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 432, !dbg !4472
    #dbg_value(ptr addrspace(271) %35, !4443, !DIExpression(), !4445)
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !4466
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef %36, float noundef %1) #13, !dbg !4460
  br label %37, !dbg !4462

37:                                               ; preds = %34, %29
    #dbg_value(i32 4, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 576, DW_OP_stack_value), !4445)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 588, !dbg !4453
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !4453
  %40 = and i32 %39, 1, !dbg !4457
  %41 = icmp eq i32 %40, 0, !dbg !4473
  br i1 %41, label %45, label %42, !dbg !4474

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 576, !dbg !4475
    #dbg_value(ptr addrspace(271) %43, !4443, !DIExpression(), !4445)
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !4466
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef %44, float noundef %1) #13, !dbg !4460
  br label %45, !dbg !4462

45:                                               ; preds = %42, %37
    #dbg_value(i32 5, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 720, DW_OP_stack_value), !4445)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 732, !dbg !4453
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !4453
  %48 = and i32 %47, 1, !dbg !4457
  %49 = icmp eq i32 %48, 0, !dbg !4476
  br i1 %49, label %53, label %50, !dbg !4477

50:                                               ; preds = %45
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 720, !dbg !4478
    #dbg_value(ptr addrspace(271) %51, !4443, !DIExpression(), !4445)
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !4466
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef %52, float noundef %1) #13, !dbg !4460
  br label %53, !dbg !4462

53:                                               ; preds = %50, %45
    #dbg_value(i32 6, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 864, DW_OP_stack_value), !4445)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 876, !dbg !4453
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !4453
  %56 = and i32 %55, 1, !dbg !4457
  %57 = icmp eq i32 %56, 0, !dbg !4479
  br i1 %57, label %61, label %58, !dbg !4480

58:                                               ; preds = %53
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 864, !dbg !4481
    #dbg_value(ptr addrspace(271) %59, !4443, !DIExpression(), !4445)
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !4466
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef %60, float noundef %1) #13, !dbg !4460
  br label %61, !dbg !4462

61:                                               ; preds = %58, %53
    #dbg_value(i32 7, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 1008, DW_OP_stack_value), !4445)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1020, !dbg !4453
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !4453
  %64 = and i32 %63, 1, !dbg !4457
  %65 = icmp eq i32 %64, 0, !dbg !4482
  br i1 %65, label %69, label %66, !dbg !4483

66:                                               ; preds = %61
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1008, !dbg !4484
    #dbg_value(ptr addrspace(271) %67, !4443, !DIExpression(), !4445)
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !4466
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef %68, float noundef %1) #13, !dbg !4460
  br label %69, !dbg !4462

69:                                               ; preds = %66, %61
    #dbg_value(i32 8, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 1152, DW_OP_stack_value), !4445)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1164, !dbg !4453
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !4453
  %72 = and i32 %71, 1, !dbg !4457
  %73 = icmp eq i32 %72, 0, !dbg !4485
  br i1 %73, label %77, label %74, !dbg !4486

74:                                               ; preds = %69
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1152, !dbg !4487
    #dbg_value(ptr addrspace(271) %75, !4443, !DIExpression(), !4445)
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !4466
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef %76, float noundef %1) #13, !dbg !4460
  br label %77, !dbg !4462

77:                                               ; preds = %74, %69
    #dbg_value(i32 9, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 1296, DW_OP_stack_value), !4445)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1308, !dbg !4453
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !4453
  %80 = and i32 %79, 1, !dbg !4457
  %81 = icmp eq i32 %80, 0, !dbg !4488
  br i1 %81, label %85, label %82, !dbg !4489

82:                                               ; preds = %77
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1296, !dbg !4490
    #dbg_value(ptr addrspace(271) %83, !4443, !DIExpression(), !4445)
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !4466
  tail call void @EftBolt_Draw(ptr noundef %0, ptr noundef %84, float noundef %1) #13, !dbg !4460
  br label %85, !dbg !4462

85:                                               ; preds = %82, %77
    #dbg_value(i32 10, !4444, !DIExpression(), !4445)
    #dbg_value(ptr addrspace(271) %7, !4443, !DIExpression(DW_OP_plus_uconst, 1440, DW_OP_stack_value), !4445)
  tail call void @Vu0Cur_Pop() #12, !dbg !4491
  ret void, !dbg !4492
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBolt_AddFlash(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr dead_on_return noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #0 !dbg !4493 {
    #dbg_value(ptr %0, !4497, !DIExpression(), !4507)
    #dbg_value(i32 %1, !4498, !DIExpression(), !4507)
    #dbg_value(i32 %2, !4499, !DIExpression(), !4507)
    #dbg_value(i32 %3, !4500, !DIExpression(), !4507)
    #dbg_value(ptr %4, !4501, !DIExpression(DW_OP_deref), !4507)
    #dbg_value(float %5, !4502, !DIExpression(), !4507)
    #dbg_value(float %6, !4503, !DIExpression(), !4507)
    #dbg_value(ptr addrspace(271) null, !4504, !DIExpression(), !4507)
    #dbg_value(i32 0, !4506, !DIExpression(), !4507)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 1456
    #dbg_value(i64 0, !4506, !DIExpression(), !4507)
  %9 = load i32, ptr %8, align 8, !dbg !4508
  %10 = icmp eq i32 %9, 0, !dbg !4512
    #dbg_value(i64 0, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %10, label %87, label %11, !dbg !4513

11:                                               ; preds = %7
    #dbg_value(i64 1, !4506, !DIExpression(), !4507)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 1568, !dbg !4514
  %13 = load i32, ptr %12, align 8, !dbg !4508
  %14 = icmp eq i32 %13, 0, !dbg !4515
    #dbg_value(i64 1, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %14, label %87, label %15, !dbg !4516

15:                                               ; preds = %11
    #dbg_value(i64 2, !4506, !DIExpression(), !4507)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 1680, !dbg !4514
  %17 = load i32, ptr %16, align 8, !dbg !4508
  %18 = icmp eq i32 %17, 0, !dbg !4517
    #dbg_value(i64 2, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %18, label %87, label %19, !dbg !4518

19:                                               ; preds = %15
    #dbg_value(i64 3, !4506, !DIExpression(), !4507)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 1792, !dbg !4514
  %21 = load i32, ptr %20, align 8, !dbg !4508
  %22 = icmp eq i32 %21, 0, !dbg !4519
    #dbg_value(i64 3, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %22, label %87, label %23, !dbg !4520

23:                                               ; preds = %19
    #dbg_value(i64 4, !4506, !DIExpression(), !4507)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 1904, !dbg !4514
  %25 = load i32, ptr %24, align 8, !dbg !4508
  %26 = icmp eq i32 %25, 0, !dbg !4521
    #dbg_value(i64 4, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %26, label %87, label %27, !dbg !4522

27:                                               ; preds = %23
    #dbg_value(i64 5, !4506, !DIExpression(), !4507)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 2016, !dbg !4514
  %29 = load i32, ptr %28, align 8, !dbg !4508
  %30 = icmp eq i32 %29, 0, !dbg !4523
    #dbg_value(i64 5, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %30, label %87, label %31, !dbg !4524

31:                                               ; preds = %27
    #dbg_value(i64 6, !4506, !DIExpression(), !4507)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 2128, !dbg !4514
  %33 = load i32, ptr %32, align 8, !dbg !4508
  %34 = icmp eq i32 %33, 0, !dbg !4525
    #dbg_value(i64 6, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %34, label %87, label %35, !dbg !4526

35:                                               ; preds = %31
    #dbg_value(i64 7, !4506, !DIExpression(), !4507)
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 2240, !dbg !4514
  %37 = load i32, ptr %36, align 8, !dbg !4508
  %38 = icmp eq i32 %37, 0, !dbg !4527
    #dbg_value(i64 7, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %38, label %87, label %39, !dbg !4528

39:                                               ; preds = %35
    #dbg_value(i64 8, !4506, !DIExpression(), !4507)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 2352, !dbg !4514
  %41 = load i32, ptr %40, align 8, !dbg !4508
  %42 = icmp eq i32 %41, 0, !dbg !4529
    #dbg_value(i64 8, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %42, label %87, label %43, !dbg !4530

43:                                               ; preds = %39
    #dbg_value(i64 9, !4506, !DIExpression(), !4507)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 2464, !dbg !4514
  %45 = load i32, ptr %44, align 8, !dbg !4508
  %46 = icmp eq i32 %45, 0, !dbg !4531
    #dbg_value(i64 9, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %46, label %87, label %47, !dbg !4532

47:                                               ; preds = %43
    #dbg_value(i64 10, !4506, !DIExpression(), !4507)
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 2576, !dbg !4514
  %49 = load i32, ptr %48, align 8, !dbg !4508
  %50 = icmp eq i32 %49, 0, !dbg !4533
    #dbg_value(i64 10, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %50, label %87, label %51, !dbg !4534

51:                                               ; preds = %47
    #dbg_value(i64 11, !4506, !DIExpression(), !4507)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 2688, !dbg !4514
  %53 = load i32, ptr %52, align 8, !dbg !4508
  %54 = icmp eq i32 %53, 0, !dbg !4535
    #dbg_value(i64 11, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %54, label %87, label %55, !dbg !4536

55:                                               ; preds = %51
    #dbg_value(i64 12, !4506, !DIExpression(), !4507)
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 2800, !dbg !4514
  %57 = load i32, ptr %56, align 8, !dbg !4508
  %58 = icmp eq i32 %57, 0, !dbg !4537
    #dbg_value(i64 12, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %58, label %87, label %59, !dbg !4538

59:                                               ; preds = %55
    #dbg_value(i64 13, !4506, !DIExpression(), !4507)
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 2912, !dbg !4514
  %61 = load i32, ptr %60, align 8, !dbg !4508
  %62 = icmp eq i32 %61, 0, !dbg !4539
    #dbg_value(i64 13, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %62, label %87, label %63, !dbg !4540

63:                                               ; preds = %59
    #dbg_value(i64 14, !4506, !DIExpression(), !4507)
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 3024, !dbg !4514
  %65 = load i32, ptr %64, align 8, !dbg !4508
  %66 = icmp eq i32 %65, 0, !dbg !4541
    #dbg_value(i64 14, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %66, label %87, label %67, !dbg !4542

67:                                               ; preds = %63
    #dbg_value(i64 15, !4506, !DIExpression(), !4507)
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 3136, !dbg !4514
  %69 = load i32, ptr %68, align 8, !dbg !4508
  %70 = icmp eq i32 %69, 0, !dbg !4543
    #dbg_value(i64 15, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %70, label %87, label %71, !dbg !4544

71:                                               ; preds = %67
    #dbg_value(i64 16, !4506, !DIExpression(), !4507)
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !4514
  %73 = load i32, ptr %72, align 8, !dbg !4508
  %74 = icmp eq i32 %73, 0, !dbg !4545
    #dbg_value(i64 16, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %74, label %87, label %75, !dbg !4546

75:                                               ; preds = %71
    #dbg_value(i64 17, !4506, !DIExpression(), !4507)
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 3360, !dbg !4514
  %77 = load i32, ptr %76, align 8, !dbg !4508
  %78 = icmp eq i32 %77, 0, !dbg !4547
    #dbg_value(i64 17, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %78, label %87, label %79, !dbg !4548

79:                                               ; preds = %75
    #dbg_value(i64 18, !4506, !DIExpression(), !4507)
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 3472, !dbg !4514
  %81 = load i32, ptr %80, align 8, !dbg !4508
  %82 = icmp eq i32 %81, 0, !dbg !4549
    #dbg_value(i64 18, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %82, label %87, label %83, !dbg !4550

83:                                               ; preds = %79
    #dbg_value(i64 19, !4506, !DIExpression(), !4507)
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 3584, !dbg !4514
  %85 = load i32, ptr %84, align 8, !dbg !4508
  %86 = icmp eq i32 %85, 0, !dbg !4551
    #dbg_value(i64 19, !4506, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4507)
  br i1 %86, label %87, label %134, !dbg !4552

87:                                               ; preds = %83, %79, %75, %71, %67, %63, %59, %55, %51, %47, %43, %39, %35, %31, %27, %23, %19, %15, %11, %7
  %88 = phi ptr [ %8, %7 ], [ %12, %11 ], [ %16, %15 ], [ %20, %19 ], [ %24, %23 ], [ %28, %27 ], [ %32, %31 ], [ %36, %35 ], [ %40, %39 ], [ %44, %43 ], [ %48, %47 ], [ %52, %51 ], [ %56, %55 ], [ %60, %59 ], [ %64, %63 ], [ %68, %67 ], [ %72, %71 ], [ %76, %75 ], [ %80, %79 ], [ %84, %83 ], !dbg !4514
  %89 = addrspacecast ptr %88 to ptr addrspace(271), !dbg !4553
    #dbg_value(ptr addrspace(271) %89, !4504, !DIExpression(), !4507)
  %90 = icmp eq ptr addrspace(271) %89, null, !dbg !4555
  br i1 %90, label %134, label %91, !dbg !4557

91:                                               ; preds = %87
  %92 = load i32, ptr addrspace(271) %89, align 4, !dbg !4558
  %93 = or i32 %92, 1, !dbg !4559
  store i32 %93, ptr addrspace(271) %89, align 4, !dbg !4560
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 16, !dbg !4561
  store i32 %1, ptr addrspace(271) %94, align 4, !dbg !4562
  %95 = icmp eq i32 %1, 0, !dbg !4563
  br i1 %95, label %97, label %96, !dbg !4565

96:                                               ; preds = %91
  br label %97

97:                                               ; preds = %91, %96
  %98 = phi float [ 3.000000e+00, %96 ], [ 6.000000e+00, %91 ], !dbg !4566
  %99 = phi float [ 0x3FE0101000000000, %96 ], [ 0x3FC9191900000000, %91 ], !dbg !4566
  %100 = phi float [ 0x3FE0101000000000, %96 ], [ 0x3FBE1E1E00000000, %91 ], !dbg !4566
  %101 = phi float [ 0x3FE0101000000000, %96 ], [ 0x3FE2D2D2C0000000, %91 ], !dbg !4566
  %102 = phi float [ 0x3FD8181800000000, %96 ], [ 0x3FE2D2D2C0000000, %91 ], !dbg !4566
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 20, !dbg !4566
  store float %98, ptr addrspace(271) %103, align 4, !dbg !4566
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 80, !dbg !4566
  store float %99, ptr addrspace(271) %104, align 4, !dbg !4566
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 84, !dbg !4566
  store float %100, ptr addrspace(271) %105, align 4, !dbg !4566
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 88, !dbg !4566
  store float %101, ptr addrspace(271) %106, align 4, !dbg !4566
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 92, !dbg !4566
  store float %102, ptr addrspace(271) %107, align 4, !dbg !4566
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4, !dbg !4567
  store i32 %2, ptr addrspace(271) %108, align 4, !dbg !4568
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 8, !dbg !4569
  store i32 %3, ptr addrspace(271) %109, align 4, !dbg !4570
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 64, !dbg !4571
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !4572
  tail call void @Vec4_Copy(ptr noundef %111, ptr noundef %4) #12, !dbg !4573
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 36, !dbg !4574
  store float %6, ptr addrspace(271) %112, align 4, !dbg !4575
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 24, !dbg !4576
  store float %5, ptr addrspace(271) %113, align 4, !dbg !4577
  %114 = fmul float %5, 0xBFC9999980000000, !dbg !4578
  %115 = load float, ptr addrspace(271) %103, align 4, !dbg !4579
  %116 = fdiv float %114, %115, !dbg !4580
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 28, !dbg !4581
  store float %116, ptr addrspace(271) %117, align 4, !dbg !4582
  %118 = load float, ptr addrspace(271) %107, align 4, !dbg !4583
  %119 = fadd float %115, 1.000000e+00, !dbg !4584
  %120 = fneg float %118, !dbg !4585
  %121 = fdiv float %120, %119, !dbg !4585
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 32, !dbg !4586
  store float %121, ptr addrspace(271) %122, align 4, !dbg !4587
  %123 = tail call i32 @Port_Rand() #12, !dbg !4588
  %124 = srem i32 %123, 4, !dbg !4589
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 12, !dbg !4590
  store i32 %124, ptr addrspace(271) %125, align 4, !dbg !4591
  %126 = tail call i32 @Port_Rand() #12, !dbg !4592
  %127 = sitofp i32 %126 to float, !dbg !4593
  %128 = fdiv float %127, 0x41DFFFFFE0000000, !dbg !4594
  %129 = fmul float %128, 0x401921FB40000000, !dbg !4595
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 40, !dbg !4596
  %131 = fcmp ult float %129, 0x400921FB40000000, !dbg !4597
  %132 = fadd float %129, 0xC01921FB40000000, !dbg !4599
  %133 = select i1 %131, float %129, float %132, !dbg !4599
  store float %133, ptr addrspace(271) %130, align 4, !dbg !4507
  br label %134, !dbg !4600

134:                                              ; preds = %83, %87, %97
  %135 = phi i32 [ 1, %97 ], [ 0, %87 ], [ 0, %83 ], !dbg !4507
  ret i32 %135, !dbg !4601
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBolt_UpdateFlashes(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4602 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4609
    #dbg_assign(i1 poison, !4606, !DIExpression(), !4609, ptr %3, !DIExpression(), !4610)
    #dbg_value(ptr %0, !4604, !DIExpression(), !4610)
    #dbg_value(i32 %1, !4605, !DIExpression(), !4610)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !4611
    #dbg_value(i32 0, !4608, !DIExpression(), !4610)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1456
    #dbg_value(i32 0, !4608, !DIExpression(), !4610)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 8
  br label %7, !dbg !4612

7:                                                ; preds = %2, %74
  %8 = phi i64 [ 0, %2 ], [ %75, %74 ]
    #dbg_value(i64 %8, !4608, !DIExpression(), !4610)
  %9 = getelementptr inbounds nuw %struct.EftBoltFlash, ptr %4, i64 %8, !dbg !4613
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !4616
    #dbg_value(ptr addrspace(271) %10, !4607, !DIExpression(), !4610)
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !4617
  %12 = and i32 %11, 1, !dbg !4619
  %13 = icmp eq i32 %12, 0, !dbg !4620
  br i1 %13, label %74, label %14, !dbg !4621

14:                                               ; preds = %7
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !4622
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !4622
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !4624
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !4625
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %16, ptr noundef %18) #12, !dbg !4626
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !4627
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !4627
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %20, ptr noundef nonnull %3) #12, !dbg !4628
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef %18) #12, !dbg !4629
  %21 = load float, ptr %3, align 4, !dbg !4630
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 36, !dbg !4631
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !4631
  %24 = fmul float %21, %23, !dbg !4632
  %25 = load float, ptr addrspace(271) %17, align 4, !dbg !4633
  %26 = fadd float %25, %24, !dbg !4634
  store float %26, ptr addrspace(271) %17, align 4, !dbg !4635
  %27 = load float, ptr %5, align 4, !dbg !4636
  %28 = fmul float %23, %27, !dbg !4637
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52, !dbg !4638
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !4639
  %31 = fadd float %30, %28, !dbg !4640
  store float %31, ptr addrspace(271) %29, align 4, !dbg !4641
  %32 = load float, ptr %6, align 4, !dbg !4642
  %33 = fmul float %23, %32, !dbg !4643
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !4644
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !4645
  %36 = fadd float %35, %33, !dbg !4646
  store float %36, ptr addrspace(271) %34, align 4, !dbg !4647
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !4648
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !4649
  call void @Vec4_Add(ptr noundef %18, ptr noundef %18, ptr noundef %38) #12, !dbg !4650
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !4651
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !4651
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 92, !dbg !4652
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !4653
  %43 = fadd float %40, %42, !dbg !4654
  store float %43, ptr addrspace(271) %41, align 4, !dbg !4655
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !4656
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !4656
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !4657
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !4658
  %48 = fadd float %45, %47, !dbg !4659
  store float %48, ptr addrspace(271) %46, align 4, !dbg !4660
  %49 = fcmp olt float %43, 0.000000e+00, !dbg !4661
  br i1 %49, label %50, label %51, !dbg !4663

50:                                               ; preds = %14
  store float 0.000000e+00, ptr addrspace(271) %41, align 4, !dbg !4664
  br label %51, !dbg !4666

51:                                               ; preds = %50, %14
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !4667
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !4667
  %54 = srem i32 %53, 2, !dbg !4668
  %55 = sitofp i32 %54 to float, !dbg !4669
  %56 = fmul float %55, 5.000000e-01, !dbg !4670
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 96, !dbg !4671
  store float %56, ptr addrspace(271) %57, align 4, !dbg !4672
  %58 = sdiv i32 %53, 2, !dbg !4673
  %59 = sitofp i32 %58 to float, !dbg !4674
  %60 = fmul float %59, 5.000000e-01, !dbg !4675
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 100, !dbg !4676
  store float %60, ptr addrspace(271) %61, align 4, !dbg !4677
  %62 = fadd float %56, 5.000000e-01, !dbg !4678
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 104, !dbg !4679
  store float %62, ptr addrspace(271) %63, align 4, !dbg !4680
  %64 = fadd float %60, 5.000000e-01, !dbg !4681
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 108, !dbg !4682
  store float %64, ptr addrspace(271) %65, align 4, !dbg !4683
  %66 = add nsw i32 %53, 1, !dbg !4684
  %67 = icmp sgt i32 %53, 2, !dbg !4685
  %68 = select i1 %67, i32 0, i32 %66, !dbg !4687
  store i32 %68, ptr addrspace(271) %52, align 4, !dbg !4688
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !4689
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !4690
  %71 = fadd float %70, -1.000000e+00, !dbg !4691
  store float %71, ptr addrspace(271) %69, align 4, !dbg !4692
  %72 = fcmp olt float %71, 0.000000e+00, !dbg !4693
  br i1 %72, label %73, label %74, !dbg !4695

73:                                               ; preds = %51
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !4696
  br label %74, !dbg !4698

74:                                               ; preds = %7, %73, %51
  %75 = add nuw nsw i64 %8, 1, !dbg !4699
    #dbg_value(i64 %75, !4608, !DIExpression(), !4610)
  %76 = icmp eq i64 %75, 20, !dbg !4700
  br i1 %76, label %77, label %7, !dbg !4701, !llvm.loop !4702

77:                                               ; preds = %74
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !4705
  ret void, !dbg !4706
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBolt_DrawFlashes(ptr noundef readonly captures(none) %0, float noundef %1) local_unnamed_addr #0 !dbg !4707 {
    #dbg_value(ptr %0, !4709, !DIExpression(), !4714)
    #dbg_value(float %1, !4710, !DIExpression(), !4714)
  %3 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !4715
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 616, !dbg !4716
    #dbg_value(ptr addrspace(271) %4, !4711, !DIExpression(), !4714)
    #dbg_value(i32 0, !4713, !DIExpression(), !4714)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1456
    #dbg_value(i32 0, !4713, !DIExpression(), !4714)
  br label %6, !dbg !4717

6:                                                ; preds = %2, %59
  %7 = phi i64 [ 0, %2 ], [ %60, %59 ]
    #dbg_value(i64 %7, !4713, !DIExpression(), !4714)
  %8 = getelementptr inbounds nuw %struct.EftBoltFlash, ptr %5, i64 %7, !dbg !4718
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !4721
    #dbg_value(ptr addrspace(271) %9, !4712, !DIExpression(), !4714)
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !4722
  %11 = and i32 %10, 1, !dbg !4724
  %12 = icmp eq i32 %11, 0, !dbg !4725
  br i1 %12, label %59, label %13, !dbg !4726

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !4727
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !4727
  %16 = fmul float %15, 2.550000e+02, !dbg !4729
  %17 = fptoui float %16 to i32, !dbg !4730
  %18 = trunc i32 %17 to i8, !dbg !4730
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !4731
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !4731
  %21 = fmul float %20, 2.550000e+02, !dbg !4732
  %22 = fptoui float %21 to i32, !dbg !4733
  %23 = trunc i32 %22 to i8, !dbg !4733
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88, !dbg !4734
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !4734
  %26 = fmul float %25, 2.550000e+02, !dbg !4735
  %27 = fptoui float %26 to i32, !dbg !4736
  %28 = trunc i32 %27 to i8, !dbg !4736
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 92, !dbg !4737
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !4737
  %31 = fmul float %30, 2.550000e+02, !dbg !4738
  %32 = fmul float %1, %31, !dbg !4739
  %33 = fptoui float %32 to i32, !dbg !4740
  %34 = trunc i32 %33 to i8, !dbg !4740
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !4741
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !4742
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !4743
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !4743
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !4744
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !4744
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 96, !dbg !4745
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !4746
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 100, !dbg !4747
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !4747
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !4748
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !4748
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 108, !dbg !4749
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !4749
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !4750
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !4750
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !4751
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !4751
  %53 = fmul float %52, 4.096000e+03, !dbg !4752
  %54 = fptoui float %53 to i32, !dbg !4753
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !4754
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !4754
  %57 = getelementptr inbounds %struct.EftNTexEntry, ptr addrspace(271) %4, i32 %56, !dbg !4755
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !4756
  tail call void @EftSpr_DrawRot(i8 noundef %18, i8 noundef %23, i8 noundef %28, i8 noundef %34, float noundef %36, float noundef %38, float noundef %40, float noundef %42, float noundef %44, float noundef %46, float noundef %48, float noundef %50, i32 noundef 0, i32 noundef 0, i32 noundef 64, i32 noundef 64, i32 noundef 0, i32 noundef %54, i32 noundef 0, i32 noundef 1, ptr noundef %58) #12, !dbg !4757
  br label %59, !dbg !4758

59:                                               ; preds = %6, %13
  %60 = add nuw nsw i64 %7, 1, !dbg !4759
    #dbg_value(i64 %60, !4713, !DIExpression(), !4714)
  %61 = icmp eq i64 %60, 20, !dbg !4760
  br i1 %61, label %62, label %6, !dbg !4761, !llvm.loop !4762

62:                                               ; preds = %59
  ret void, !dbg !4765
}

; Function Attrs: noimplicitfloat
declare !dbg !4766 dso_local void @EftSpr_DrawRot(i8 noundef, i8 noundef, i8 noundef, i8 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBolt_Spawn(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4769 {
  %3 = alloca [3 x i32], align 4, !DIAssignID !4806
    #dbg_assign(i1 poison, !4773, !DIExpression(), !4806, ptr %3, !DIExpression(), !4807)
  %4 = alloca [4 x i32], align 16, !DIAssignID !4808
    #dbg_assign(i1 poison, !4774, !DIExpression(), !4808, ptr %4, !DIExpression(), !4807)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !4809
    #dbg_assign(i1 poison, !4775, !DIExpression(), !4809, ptr %5, !DIExpression(), !4807)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !4810
    #dbg_assign(i1 poison, !4776, !DIExpression(), !4810, ptr %6, !DIExpression(), !4807)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !4811
    #dbg_assign(i1 poison, !4777, !DIExpression(), !4811, ptr %7, !DIExpression(), !4807)
  %8 = alloca %struct.Vec4, align 16, !DIAssignID !4812
    #dbg_assign(i1 poison, !4778, !DIExpression(), !4812, ptr %8, !DIExpression(), !4807)
  %9 = alloca %struct.Vec4, align 16, !DIAssignID !4813
    #dbg_assign(i1 poison, !4779, !DIExpression(), !4813, ptr %9, !DIExpression(), !4807)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !4814
    #dbg_assign(i1 poison, !4780, !DIExpression(), !4814, ptr %10, !DIExpression(), !4807)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !4815
    #dbg_assign(i1 poison, !4781, !DIExpression(), !4815, ptr %11, !DIExpression(), !4807)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !4816
    #dbg_assign(i1 poison, !4782, !DIExpression(), !4816, ptr %12, !DIExpression(), !4807)
  %13 = alloca %struct.Vec4, align 16, !DIAssignID !4817
    #dbg_assign(i1 poison, !4784, !DIExpression(), !4817, ptr %13, !DIExpression(), !4807)
  %14 = alloca %struct.EftVec, align 16
  %15 = alloca %struct.EftVec, align 16
  %16 = alloca %struct.EftVec, align 16
    #dbg_value(ptr %0, !4771, !DIExpression(), !4807)
    #dbg_value(i32 %1, !4772, !DIExpression(), !4807)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !4818
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !4819
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !4820
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !4821
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !4822
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !4823
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !4824
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !4825
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !4826
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !4827
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !4828
    #dbg_value(i32 0, !4785, !DIExpression(), !4807)
    #dbg_value(i32 0, !4786, !DIExpression(), !4807)
    #dbg_value(i32 0, !4787, !DIExpression(), !4807)
    #dbg_value(i32 0, !4788, !DIExpression(), !4807)
    #dbg_value(i32 %1, !2277, !DIExpression(), !4829)
    #dbg_value(i32 0, !2278, !DIExpression(), !4829)
  %17 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !4832
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !4833
  br i1 %18, label %48, label %19, !dbg !4834

19:                                               ; preds = %2
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1168, !dbg !4835
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 8, !dbg !4835
  %22 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %21, i32 %1, !dbg !4836
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !4837
    #dbg_value(ptr addrspace(271) %23, !2279, !DIExpression(), !4829)
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !4838
  br i1 %24, label %48, label %25, !dbg !4839

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 56, !dbg !4840
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !4841
    #dbg_value(ptr addrspace(271) %27, !2280, !DIExpression(), !4829)
  %28 = load i32, ptr addrspace(271) %27, align 8, !dbg !4842
  %29 = and i32 %28, 1, !dbg !4843
  %30 = icmp eq i32 %29, 0, !dbg !4844
  br i1 %30, label %48, label %31, !dbg !4845

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 56, !dbg !4846
  %33 = load float, ptr addrspace(271) %32, align 8, !dbg !4846
  %34 = fcmp ugt float %33, 0.000000e+00, !dbg !4847
  br i1 %34, label %35, label %48, !dbg !4848

35:                                               ; preds = %31
    #dbg_value(i32 1, !2278, !DIExpression(), !4829)
    #dbg_value(i32 %1, !2310, !DIExpression(), !4849)
    #dbg_value(i32 0, !2311, !DIExpression(), !4849)
    #dbg_value(ptr addrspace(271) %23, !2312, !DIExpression(), !4849)
    #dbg_value(ptr addrspace(271) %27, !2313, !DIExpression(), !4849)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 44, !dbg !4853
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !4853
  %38 = icmp eq i32 %37, 1, !dbg !4854
    #dbg_value(i1 %38, !2311, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4849)
  br i1 %38, label %47, label %39, !dbg !4855

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 3704, !dbg !4856
  %41 = load i32, ptr %40, align 8, !dbg !4856
  %42 = icmp slt i32 %41, 1, !dbg !4857
  br i1 %42, label %47, label %43, !dbg !4858

43:                                               ; preds = %39
  %44 = tail call i32 @Port_Rand() #12, !dbg !4859
  %45 = srem i32 %44, 12, !dbg !4860
  %46 = icmp eq i32 %45, 0, !dbg !4861
  br i1 %46, label %47, label %66, !dbg !4862

47:                                               ; preds = %43, %39, %35
    #dbg_value(i32 3, !4786, !DIExpression(), !4807)
  br label %66, !dbg !4863

48:                                               ; preds = %2, %31, %25, %19
  %49 = tail call i32 @EftGlow_IsActive(i32 noundef %1) #12, !dbg !4865
  %50 = icmp eq i32 %49, 0, !dbg !4867
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 3704, !dbg !4868
  %52 = load i32, ptr %51, align 8, !dbg !4868
  %53 = icmp slt i32 %52, 1, !dbg !4868
  br i1 %50, label %60, label %54, !dbg !4869

54:                                               ; preds = %48
  br i1 %53, label %59, label %55, !dbg !4870

55:                                               ; preds = %54
  %56 = tail call i32 @Port_Rand() #12, !dbg !4873
  %57 = srem i32 %56, 6, !dbg !4874
  %58 = icmp eq i32 %57, 0, !dbg !4875
  br i1 %58, label %59, label %66, !dbg !4876

59:                                               ; preds = %55, %54
    #dbg_value(i32 3, !4786, !DIExpression(), !4807)
  br label %66, !dbg !4877

60:                                               ; preds = %48
  br i1 %53, label %65, label %61, !dbg !4879

61:                                               ; preds = %60
  %62 = tail call i32 @Port_Rand() #12, !dbg !4882
  %63 = srem i32 %62, 18, !dbg !4883
  %64 = icmp eq i32 %63, 0, !dbg !4884
  br i1 %64, label %65, label %66, !dbg !4885

65:                                               ; preds = %61, %60
    #dbg_value(i32 3, !4786, !DIExpression(), !4807)
  br label %66, !dbg !4886

66:                                               ; preds = %59, %55, %65, %61, %43, %47
  %67 = phi i1 [ false, %47 ], [ true, %43 ], [ false, %59 ], [ true, %55 ], [ false, %65 ], [ true, %61 ], !dbg !4807
  %68 = phi i32 [ 3, %47 ], [ 0, %43 ], [ 3, %59 ], [ 0, %55 ], [ 3, %65 ], [ 0, %61 ], !dbg !4807
    #dbg_value(i32 %68, !4786, !DIExpression(), !4807)
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 3696, !dbg !4888
  %70 = load i32, ptr %69, align 8, !dbg !4888
  %71 = and i32 %70, 8, !dbg !4890
  %72 = icmp eq i32 %71, 0, !dbg !4891
  br i1 %72, label %79, label %73, !dbg !4892

73:                                               ; preds = %66
  %74 = tail call i32 @Port_Rand() #12, !dbg !4893
  %75 = srem i32 %74, 20, !dbg !4896
  %76 = icmp ne i32 %75, 0, !dbg !4897
  %77 = and i1 %76, %67, !dbg !4898
  %78 = select i1 %76, i32 %68, i32 3, !dbg !4898
  br i1 %77, label %428, label %80, !dbg !4898

79:                                               ; preds = %66
    #dbg_value(i32 %68, !4786, !DIExpression(), !4807)
  br i1 %67, label %428, label %80, !dbg !4899

80:                                               ; preds = %73, %79
  %81 = phi i32 [ %68, %79 ], [ %78, %73 ]
    #dbg_value(i32 1, !4788, !DIExpression(), !4807)
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 3700, !dbg !4901
  %83 = load i32, ptr %82, align 4, !dbg !4903
    #dbg_value(i32 %83, !4787, !DIExpression(), !4807)
  %84 = xor i32 %83, 1, !dbg !4904
  store i32 %84, ptr %82, align 4, !dbg !4905
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 3708, !dbg !4906
  %86 = load i32, ptr %85, align 4, !dbg !4906
  %87 = icmp eq i32 %86, 0, !dbg !4908
  br i1 %87, label %88, label %214, !dbg !4909

88:                                               ; preds = %80
    #dbg_value(i64 0, !4797, !DIExpression(), !4807)
  store i32 0, ptr %4, align 16, !dbg !4910
    #dbg_value(i64 1, !4797, !DIExpression(), !4807)
  %89 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !4914
  store i32 1, ptr %89, align 4, !dbg !4915
    #dbg_value(i64 2, !4797, !DIExpression(), !4807)
  %90 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !4914
  store i32 2, ptr %90, align 8, !dbg !4916
    #dbg_value(i64 3, !4797, !DIExpression(), !4807)
  %91 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !4914
  store i32 3, ptr %91, align 4, !dbg !4917
    #dbg_value(i64 4, !4797, !DIExpression(), !4807)
    #dbg_value(i32 4, !4798, !DIExpression(), !4807)
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 3712, !dbg !4918
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !4919
    #dbg_value(ptr addrspace(271) %93, !4799, !DIExpression(), !4807)
  %94 = tail call i32 @Port_Rand() #12, !dbg !4920
  %95 = srem i32 %94, 4, !dbg !4923
    #dbg_value(i32 %95, !4785, !DIExpression(), !4807)
  %96 = sext i32 %95 to i64, !dbg !4924
  %97 = getelementptr inbounds i32, ptr %4, i64 %96, !dbg !4924
  %98 = load i32, ptr %97, align 4, !dbg !4925
  store i32 %98, ptr addrspace(271) %93, align 4, !dbg !4926
    #dbg_value(i32 %95, !4797, !DIExpression(), !4807)
  %99 = icmp slt i32 %95, 3, !dbg !4927
  br i1 %99, label %100, label %141, !dbg !4929

100:                                              ; preds = %88
    #dbg_value(i64 %96, !4797, !DIExpression(), !4807)
  %101 = add nsw i64 %96, 1, !dbg !4930
  %102 = getelementptr inbounds i32, ptr %4, i64 %101, !dbg !4932
  %103 = load i32, ptr %102, align 4, !dbg !4933
  %104 = getelementptr inbounds i32, ptr %4, i64 %96, !dbg !4934
  store i32 %103, ptr %104, align 4, !dbg !4935
    #dbg_value(i64 %101, !4797, !DIExpression(), !4807)
  %105 = icmp eq i64 %101, 3, !dbg !4936
  br i1 %105, label %141, label %106, !dbg !4937, !llvm.loop !4938

106:                                              ; preds = %100
    #dbg_value(i64 %101, !4797, !DIExpression(), !4807)
  %107 = add nsw i64 %96, 2, !dbg !4930
  %108 = getelementptr inbounds i32, ptr %4, i64 %107, !dbg !4932
  %109 = load i32, ptr %108, align 4, !dbg !4941
  %110 = getelementptr inbounds i32, ptr %4, i64 %101, !dbg !4934
  store i32 %109, ptr %110, align 4, !dbg !4942
    #dbg_value(i64 %107, !4797, !DIExpression(), !4807)
  %111 = icmp eq i64 %107, 3, !dbg !4943
  br i1 %111, label %141, label %112, !dbg !4944, !llvm.loop !4938

112:                                              ; preds = %106
    #dbg_value(i64 %107, !4797, !DIExpression(), !4807)
  %113 = add nsw i64 %96, 3, !dbg !4930
  %114 = getelementptr inbounds i32, ptr %4, i64 %113, !dbg !4932
  %115 = load i32, ptr %114, align 4, !dbg !4945
  %116 = getelementptr inbounds i32, ptr %4, i64 %107, !dbg !4934
  store i32 %115, ptr %116, align 4, !dbg !4946
    #dbg_value(i64 %113, !4797, !DIExpression(), !4807)
  %117 = icmp eq i32 %95, 0, !dbg !4947
  br i1 %117, label %141, label %118, !dbg !4948, !llvm.loop !4938

118:                                              ; preds = %112
    #dbg_value(i64 %113, !4797, !DIExpression(), !4807)
  %119 = add nsw i64 %96, 4, !dbg !4930
  %120 = getelementptr inbounds i32, ptr %4, i64 %119, !dbg !4932
  %121 = load i32, ptr %120, align 4, !dbg !4949
  %122 = getelementptr inbounds i32, ptr %4, i64 %113, !dbg !4934
  store i32 %121, ptr %122, align 4, !dbg !4950
    #dbg_value(i64 %119, !4797, !DIExpression(), !4807)
  %123 = icmp eq i64 %119, 3, !dbg !4951
  br i1 %123, label %141, label %124, !dbg !4952, !llvm.loop !4938

124:                                              ; preds = %118
    #dbg_value(i64 %119, !4797, !DIExpression(), !4807)
  %125 = add nsw i64 %96, 5, !dbg !4930
  %126 = getelementptr inbounds i32, ptr %4, i64 %125, !dbg !4932
  %127 = load i32, ptr %126, align 4, !dbg !4953
  %128 = getelementptr inbounds i32, ptr %4, i64 %119, !dbg !4934
  store i32 %127, ptr %128, align 4, !dbg !4954
    #dbg_value(i64 %125, !4797, !DIExpression(), !4807)
  %129 = icmp eq i64 %125, 3, !dbg !4955
  br i1 %129, label %141, label %130, !dbg !4956, !llvm.loop !4938

130:                                              ; preds = %124
    #dbg_value(i64 %125, !4797, !DIExpression(), !4807)
  %131 = add nsw i64 %96, 6, !dbg !4930
  %132 = getelementptr inbounds i32, ptr %4, i64 %131, !dbg !4932
  %133 = load i32, ptr %132, align 4, !dbg !4957
  %134 = getelementptr inbounds i32, ptr %4, i64 %125, !dbg !4934
  store i32 %133, ptr %134, align 4, !dbg !4958
    #dbg_value(i64 %131, !4797, !DIExpression(), !4807)
  %135 = icmp eq i64 %131, 3, !dbg !4959
  br i1 %135, label %141, label %136, !dbg !4960, !llvm.loop !4938

136:                                              ; preds = %130
    #dbg_value(i64 %131, !4797, !DIExpression(), !4807)
  %137 = getelementptr i32, ptr %4, i64 %96, !dbg !4932
  %138 = getelementptr i8, ptr %137, i64 28, !dbg !4932
  %139 = load i32, ptr %138, align 4, !dbg !4961
  %140 = getelementptr inbounds i32, ptr %4, i64 %131, !dbg !4934
  store i32 %139, ptr %140, align 4, !dbg !4962
    #dbg_value(i64 %96, !4797, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !4807)
  br label %141, !dbg !4963

141:                                              ; preds = %100, %106, %112, %118, %124, %130, %136, %88
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4, !dbg !4964
    #dbg_value(ptr addrspace(271) %142, !4799, !DIExpression(), !4807)
    #dbg_value(i32 3, !4798, !DIExpression(), !4807)
  %143 = tail call i32 @Port_Rand() #12, !dbg !4920
  %144 = srem i32 %143, 3, !dbg !4965
    #dbg_value(i32 %144, !4785, !DIExpression(), !4807)
  %145 = sext i32 %144 to i64, !dbg !4924
  %146 = getelementptr inbounds i32, ptr %4, i64 %145, !dbg !4924
  %147 = load i32, ptr %146, align 4, !dbg !4966
  store i32 %147, ptr addrspace(271) %142, align 4, !dbg !4967
    #dbg_value(i32 %144, !4797, !DIExpression(), !4807)
  %148 = icmp slt i32 %144, 2, !dbg !4968
  br i1 %148, label %149, label %184, !dbg !4969

149:                                              ; preds = %141
    #dbg_value(i64 %145, !4797, !DIExpression(), !4807)
  %150 = add nsw i64 %145, 1, !dbg !4930
  %151 = getelementptr inbounds i32, ptr %4, i64 %150, !dbg !4932
  %152 = load i32, ptr %151, align 4, !dbg !4970
  %153 = getelementptr inbounds i32, ptr %4, i64 %145, !dbg !4934
  store i32 %152, ptr %153, align 4, !dbg !4971
    #dbg_value(i64 %150, !4797, !DIExpression(), !4807)
  %154 = icmp eq i64 %150, 2, !dbg !4972
  br i1 %154, label %184, label %155, !dbg !4973, !llvm.loop !4938

155:                                              ; preds = %149
    #dbg_value(i64 %150, !4797, !DIExpression(), !4807)
  %156 = add nsw i64 %145, 2, !dbg !4930
  %157 = getelementptr inbounds i32, ptr %4, i64 %156, !dbg !4932
  %158 = load i32, ptr %157, align 4, !dbg !4974
  %159 = getelementptr inbounds i32, ptr %4, i64 %150, !dbg !4934
  store i32 %158, ptr %159, align 4, !dbg !4975
    #dbg_value(i64 %156, !4797, !DIExpression(), !4807)
  %160 = icmp eq i32 %144, 0, !dbg !4976
  br i1 %160, label %184, label %161, !dbg !4977, !llvm.loop !4938

161:                                              ; preds = %155
    #dbg_value(i64 %156, !4797, !DIExpression(), !4807)
  %162 = add nsw i64 %145, 3, !dbg !4930
  %163 = getelementptr inbounds i32, ptr %4, i64 %162, !dbg !4932
  %164 = load i32, ptr %163, align 4, !dbg !4978
  %165 = getelementptr inbounds i32, ptr %4, i64 %156, !dbg !4934
  store i32 %164, ptr %165, align 4, !dbg !4979
    #dbg_value(i64 %162, !4797, !DIExpression(), !4807)
  %166 = icmp eq i64 %162, 2, !dbg !4980
  br i1 %166, label %184, label %167, !dbg !4981, !llvm.loop !4938

167:                                              ; preds = %161
    #dbg_value(i64 %162, !4797, !DIExpression(), !4807)
  %168 = add nsw i64 %145, 4, !dbg !4930
  %169 = getelementptr inbounds i32, ptr %4, i64 %168, !dbg !4932
  %170 = load i32, ptr %169, align 4, !dbg !4982
  %171 = getelementptr inbounds i32, ptr %4, i64 %162, !dbg !4934
  store i32 %170, ptr %171, align 4, !dbg !4983
    #dbg_value(i64 %168, !4797, !DIExpression(), !4807)
  %172 = icmp eq i64 %168, 2, !dbg !4984
  br i1 %172, label %184, label %173, !dbg !4985, !llvm.loop !4938

173:                                              ; preds = %167
    #dbg_value(i64 %168, !4797, !DIExpression(), !4807)
  %174 = add nsw i64 %145, 5, !dbg !4930
  %175 = getelementptr inbounds i32, ptr %4, i64 %174, !dbg !4932
  %176 = load i32, ptr %175, align 4, !dbg !4986
  %177 = getelementptr inbounds i32, ptr %4, i64 %168, !dbg !4934
  store i32 %176, ptr %177, align 4, !dbg !4987
    #dbg_value(i64 %174, !4797, !DIExpression(), !4807)
  %178 = icmp eq i64 %174, 2, !dbg !4988
  br i1 %178, label %184, label %179, !dbg !4989, !llvm.loop !4938

179:                                              ; preds = %173
    #dbg_value(i64 %174, !4797, !DIExpression(), !4807)
  %180 = getelementptr i32, ptr %4, i64 %145, !dbg !4932
  %181 = getelementptr i8, ptr %180, i64 24, !dbg !4932
  %182 = load i32, ptr %181, align 4, !dbg !4990
  %183 = getelementptr inbounds i32, ptr %4, i64 %174, !dbg !4934
  store i32 %182, ptr %183, align 4, !dbg !4991
    #dbg_value(i64 %145, !4797, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !4807)
  br label %184, !dbg !4992

184:                                              ; preds = %149, %155, %161, %167, %173, %179, %141
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 8, !dbg !4993
    #dbg_value(ptr addrspace(271) %185, !4799, !DIExpression(), !4807)
    #dbg_value(i32 2, !4798, !DIExpression(), !4807)
  %186 = tail call i32 @Port_Rand() #12, !dbg !4920
  %187 = srem i32 %186, 2, !dbg !4994
    #dbg_value(i32 %187, !4785, !DIExpression(), !4807)
  %188 = sext i32 %187 to i64, !dbg !4924
  %189 = getelementptr inbounds i32, ptr %4, i64 %188, !dbg !4924
  %190 = load i32, ptr %189, align 4, !dbg !4995
  store i32 %190, ptr addrspace(271) %185, align 4, !dbg !4996
    #dbg_value(i32 %187, !4797, !DIExpression(), !4807)
  %191 = icmp slt i32 %187, 1, !dbg !4997
  br i1 %191, label %192, label %209, !dbg !4998

192:                                              ; preds = %184
    #dbg_value(i64 %188, !4797, !DIExpression(), !4807)
  %193 = add nsw i64 %188, 1, !dbg !4930
  %194 = getelementptr inbounds i32, ptr %4, i64 %193, !dbg !4932
  %195 = load i32, ptr %194, align 4, !dbg !4999
  %196 = getelementptr inbounds i32, ptr %4, i64 %188, !dbg !4934
  store i32 %195, ptr %196, align 4, !dbg !5000
    #dbg_value(i64 %193, !4797, !DIExpression(), !4807)
  %197 = icmp eq i32 %187, 0, !dbg !5001
  br i1 %197, label %209, label %198, !dbg !5002, !llvm.loop !4938

198:                                              ; preds = %192
    #dbg_value(i64 %193, !4797, !DIExpression(), !4807)
  %199 = add nsw i64 %188, 2, !dbg !4930
  %200 = getelementptr inbounds i32, ptr %4, i64 %199, !dbg !4932
  %201 = load i32, ptr %200, align 4, !dbg !5003
  %202 = getelementptr inbounds i32, ptr %4, i64 %193, !dbg !4934
  store i32 %201, ptr %202, align 4, !dbg !5004
    #dbg_value(i64 %199, !4797, !DIExpression(), !4807)
  %203 = icmp eq i64 %193, 0, !dbg !5005
  br i1 %203, label %209, label %204, !dbg !5006, !llvm.loop !4938

204:                                              ; preds = %198
    #dbg_value(i64 %199, !4797, !DIExpression(), !4807)
  %205 = getelementptr i32, ptr %4, i64 %188, !dbg !4932
  %206 = getelementptr i8, ptr %205, i64 12, !dbg !4932
  %207 = load i32, ptr %206, align 4, !dbg !5007
  %208 = getelementptr inbounds i32, ptr %4, i64 %199, !dbg !4934
  store i32 %207, ptr %208, align 4, !dbg !5008
    #dbg_value(i64 %188, !4797, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !4807)
  br label %209, !dbg !5009

209:                                              ; preds = %192, %198, %204, %184
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 12, !dbg !5010
    #dbg_value(ptr addrspace(271) %210, !4799, !DIExpression(), !4807)
    #dbg_value(i32 1, !4798, !DIExpression(), !4807)
  %211 = tail call i32 @Port_Rand() #12, !dbg !4920
    #dbg_value(i32 0, !4785, !DIExpression(), !4807)
  %212 = load i32, ptr %4, align 16, !dbg !5011
  store i32 %212, ptr addrspace(271) %210, align 4, !dbg !5012
    #dbg_value(i32 0, !4797, !DIExpression(), !4807)
    #dbg_value(ptr addrspace(271) %210, !4799, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !4807)
    #dbg_value(i32 0, !4798, !DIExpression(), !4807)
  %213 = load i32, ptr %85, align 4, !dbg !5013
  br label %214, !dbg !5014

214:                                              ; preds = %209, %80
  %215 = phi i32 [ %213, %209 ], [ %86, %80 ], !dbg !5013
  %216 = getelementptr inbounds nuw i8, ptr %0, i64 3712, !dbg !5014
  %217 = sext i32 %215 to i64, !dbg !5015
  %218 = getelementptr inbounds i32, ptr %216, i64 %217, !dbg !5015
  %219 = load i32, ptr %218, align 4, !dbg !5016
  store i32 %219, ptr %3, align 4, !dbg !5017, !DIAssignID !5018
    #dbg_assign(i32 %219, !4773, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5018, ptr %3, !DIExpression(), !4807)
  %220 = icmp eq i32 %83, 0, !dbg !5019
  %221 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !5021
  %222 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !5021
  %223 = select i1 %220, i32 4, i32 5
  %224 = select i1 %220, i32 7, i32 6
  store i32 %223, ptr %221, align 4, !dbg !5021, !DIAssignID !5022
  store i32 %224, ptr %222, align 4, !dbg !5021, !DIAssignID !5023
    #dbg_value(i32 0, !4785, !DIExpression(), !4807)
    #dbg_value(i32 %83, !4787, !DIExpression(), !4807)
    #dbg_value(i32 poison, !4788, !DIExpression(), !4807)
    #dbg_value(i32 %81, !4786, !DIExpression(), !4807)
  %225 = icmp eq i32 %81, 0, !dbg !5024
  br i1 %225, label %422, label %226, !dbg !5025

226:                                              ; preds = %214
  %227 = addrspacecast ptr %0 to ptr addrspace(271)
  %228 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %229 = getelementptr inbounds nuw i8, ptr %0, i64 3732
  %230 = getelementptr inbounds nuw i8, ptr %0, i64 3728
  %231 = getelementptr inbounds nuw i8, ptr %0, i64 3744
  %232 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %233 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %234 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %235 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %236 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %237 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %238 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %239 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %240 = addrspacecast ptr %8 to ptr addrspace(271)
  %241 = addrspacecast ptr %9 to ptr addrspace(271)
  %242 = addrspacecast ptr %13 to ptr addrspace(271)
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 1324, !dbg !5026
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 28
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 172
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 316
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 460
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 604
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 748
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 892
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 1036
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 1180
  br label %253, !dbg !5025

253:                                              ; preds = %226, %418
  %254 = phi i64 [ 0, %226 ], [ %294, %418 ]
  %255 = phi i32 [ %81, %226 ], [ %419, %418 ]
  %256 = phi i32 [ %83, %226 ], [ %420, %418 ]
    #dbg_value(i64 %254, !4785, !DIExpression(), !4807)
    #dbg_value(i32 %255, !4786, !DIExpression(), !4807)
    #dbg_value(i32 %256, !4787, !DIExpression(), !4807)
    #dbg_value(i32 0, !4797, !DIExpression(), !4807)
  %257 = load i32, ptr addrspace(271) %244, align 4, !dbg !5026
  %258 = icmp eq i32 %257, 0, !dbg !5031
  br i1 %258, label %286, label %259, !dbg !5032

259:                                              ; preds = %253
    #dbg_value(i32 1, !4797, !DIExpression(), !4807)
  %260 = load i32, ptr addrspace(271) %245, align 4, !dbg !5026
  %261 = icmp eq i32 %260, 0, !dbg !5033
  br i1 %261, label %286, label %262, !dbg !5034

262:                                              ; preds = %259
    #dbg_value(i32 2, !4797, !DIExpression(), !4807)
  %263 = load i32, ptr addrspace(271) %246, align 4, !dbg !5026
  %264 = icmp eq i32 %263, 0, !dbg !5035
  br i1 %264, label %286, label %265, !dbg !5036

265:                                              ; preds = %262
    #dbg_value(i32 3, !4797, !DIExpression(), !4807)
  %266 = load i32, ptr addrspace(271) %247, align 4, !dbg !5026
  %267 = icmp eq i32 %266, 0, !dbg !5037
  br i1 %267, label %286, label %268, !dbg !5038

268:                                              ; preds = %265
    #dbg_value(i32 4, !4797, !DIExpression(), !4807)
  %269 = load i32, ptr addrspace(271) %248, align 4, !dbg !5026
  %270 = icmp eq i32 %269, 0, !dbg !5039
  br i1 %270, label %286, label %271, !dbg !5040

271:                                              ; preds = %268
    #dbg_value(i32 5, !4797, !DIExpression(), !4807)
  %272 = load i32, ptr addrspace(271) %249, align 4, !dbg !5026
  %273 = icmp eq i32 %272, 0, !dbg !5041
  br i1 %273, label %286, label %274, !dbg !5042

274:                                              ; preds = %271
    #dbg_value(i32 6, !4797, !DIExpression(), !4807)
  %275 = load i32, ptr addrspace(271) %250, align 4, !dbg !5026
  %276 = icmp eq i32 %275, 0, !dbg !5043
  br i1 %276, label %286, label %277, !dbg !5044

277:                                              ; preds = %274
    #dbg_value(i32 7, !4797, !DIExpression(), !4807)
  %278 = load i32, ptr addrspace(271) %251, align 4, !dbg !5026
  %279 = icmp eq i32 %278, 0, !dbg !5045
  br i1 %279, label %286, label %280, !dbg !5046

280:                                              ; preds = %277
    #dbg_value(i32 8, !4797, !DIExpression(), !4807)
  %281 = load i32, ptr addrspace(271) %252, align 4, !dbg !5026
  %282 = icmp eq i32 %281, 0, !dbg !5047
  br i1 %282, label %286, label %283, !dbg !5048

283:                                              ; preds = %280
    #dbg_value(i32 9, !4797, !DIExpression(), !4807)
  %284 = load i32, ptr addrspace(271) %243, align 4, !dbg !5026
  %285 = icmp eq i32 %284, 0, !dbg !5049
  br i1 %285, label %286, label %422, !dbg !5050

286:                                              ; preds = %283, %280, %277, %274, %271, %268, %265, %262, %259, %253
  %287 = phi i64 [ 0, %253 ], [ 1, %259 ], [ 2, %262 ], [ 3, %265 ], [ 4, %268 ], [ 5, %271 ], [ 6, %274 ], [ 7, %277 ], [ 8, %280 ], [ 9, %283 ]
  %288 = getelementptr inbounds nuw %struct.EftBolt, ptr %228, i64 %287, !dbg !5051
  %289 = addrspacecast ptr %288 to ptr addrspace(271), !dbg !5053
    #dbg_value(ptr addrspace(271) %289, !4789, !DIExpression(), !4807)
  %290 = icmp eq ptr addrspace(271) %289, null, !dbg !5054
  br i1 %290, label %422, label %291, !dbg !5056

291:                                              ; preds = %286
  %292 = getelementptr inbounds nuw i32, ptr %3, i64 %254, !dbg !5057
  %293 = load i32, ptr %292, align 4, !dbg !5058
    #dbg_value(i32 %293, !4794, !DIExpression(), !4807)
  %294 = add nuw nsw i64 %254, 1, !dbg !5059
    #dbg_value(i64 %294, !4785, !DIExpression(), !4807)
  %295 = icmp eq i32 %256, 0, !dbg !5060
  br i1 %295, label %296, label %310, !dbg !5062

296:                                              ; preds = %291
  %297 = load float, ptr %230, align 8, !dbg !5063
    #dbg_value(float %297, !4800, !DIExpression(), !4807)
  %298 = call i32 @Port_Rand() #12, !dbg !5065
  %299 = sitofp i32 %298 to float, !dbg !5066
  %300 = fdiv float %299, 0x41DFFFFFE0000000, !dbg !5067
  %301 = fmul float %300, 0x3FD6666660000000, !dbg !5068
  %302 = fadd float %301, 0x3FA9999980000000, !dbg !5069
  %303 = fmul float %302, 0xC00921FB40000000, !dbg !5070
    #dbg_value(float %303, !4801, !DIExpression(), !4807)
  %304 = call i32 @Port_Rand() #12, !dbg !5071
  %305 = sitofp i32 %304 to float, !dbg !5072
  %306 = fdiv float %305, 0x41DFFFFFE0000000, !dbg !5073
  %307 = fmul float %306, 0x3FE41B2F40000000, !dbg !5074
  %308 = fadd float %307, 0x3FF921FB40000000, !dbg !5075
  %309 = fneg float %308, !dbg !5076
    #dbg_value(float %309, !4802, !DIExpression(), !4807)
  br label %323, !dbg !5077

310:                                              ; preds = %291
  %311 = load float, ptr %229, align 4, !dbg !5078
    #dbg_value(float %311, !4800, !DIExpression(), !4807)
  %312 = call i32 @Port_Rand() #12, !dbg !5080
  %313 = sitofp i32 %312 to float, !dbg !5081
  %314 = fdiv float %313, 0x41DFFFFFE0000000, !dbg !5082
  %315 = fmul float %314, 0x3FD6666660000000, !dbg !5083
  %316 = fadd float %315, 0x3FA9999980000000, !dbg !5084
  %317 = fmul float %316, 0x400921FB40000000, !dbg !5085
    #dbg_value(float %317, !4801, !DIExpression(), !4807)
  %318 = call i32 @Port_Rand() #12, !dbg !5086
  %319 = sitofp i32 %318 to float, !dbg !5087
  %320 = fdiv float %319, 0x41DFFFFFE0000000, !dbg !5088
  %321 = fmul float %320, 0x3FE41B2F40000000, !dbg !5089
  %322 = fadd float %321, 0x3FF921FB40000000, !dbg !5090
    #dbg_value(float %322, !4802, !DIExpression(), !4807)
  br label %323

323:                                              ; preds = %310, %296
  %324 = phi float [ %297, %296 ], [ %311, %310 ], !dbg !5091
  %325 = phi float [ %303, %296 ], [ %317, %310 ], !dbg !5091
  %326 = phi float [ %309, %296 ], [ %322, %310 ], !dbg !5091
    #dbg_value(float %326, !4802, !DIExpression(), !4807)
    #dbg_value(float %325, !4801, !DIExpression(), !4807)
    #dbg_value(float %324, !4800, !DIExpression(), !4807)
  %327 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !5092
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 1140, !dbg !5093
  %329 = load ptr addrspace(271), ptr addrspace(271) %328, align 4, !dbg !5093
  %330 = getelementptr inbounds %struct.EftBoltPair, ptr addrspace(271) %329, i32 %293, !dbg !5094
  %331 = load i32, ptr addrspace(271) %330, align 4, !dbg !5095
    #dbg_value(i32 %331, !4795, !DIExpression(), !4807)
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 4, !dbg !5096
  %333 = load i32, ptr addrspace(271) %332, align 4, !dbg !5097
    #dbg_value(i32 %333, !4796, !DIExpression(), !4807)
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 12, !dbg !5098
  %335 = load float, ptr addrspace(271) %334, align 4, !dbg !5098
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 16, !dbg !5099
  %337 = load float, ptr addrspace(271) %336, align 4, !dbg !5099
  %338 = call i32 @Port_Rand() #12, !dbg !5100
  %339 = sitofp i32 %338 to float, !dbg !5101
  %340 = fdiv float %339, 0x41DFFFFFE0000000, !dbg !5102
  %341 = fmul float %337, %340, !dbg !5103
  %342 = fadd float %335, %341, !dbg !5104
    #dbg_value(float %342, !4803, !DIExpression(), !4807)
  %343 = call i32 @EftGlow_IsActive(i32 noundef %1) #12, !dbg !5105
  %344 = icmp eq i32 %343, 0, !dbg !5107
  %345 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !5108
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 1140, !dbg !5108
  %347 = load ptr addrspace(271), ptr addrspace(271) %346, align 4, !dbg !5108
  %348 = getelementptr inbounds %struct.EftBoltPair, ptr addrspace(271) %347, i32 %293, !dbg !5108
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %348, i32 8, !dbg !5108
  %350 = load float, ptr addrspace(271) %349, align 4, !dbg !5108
  %351 = fmul float %350, 0x3FF6666660000000, !dbg !5109
  %352 = select i1 %344, float %350, float %351, !dbg !5109
  %353 = load float, ptr %231, align 8, !dbg !5108
  %354 = fmul float %352, %353, !dbg !5108
    #dbg_value(float %354, !4804, !DIExpression(), !4807)
  store float 0.000000e+00, ptr %6, align 4, !dbg !5110, !DIAssignID !5111
    #dbg_assign(float 0.000000e+00, !4776, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5111, ptr %6, !DIExpression(), !4807)
  store float 1.000000e+00, ptr %232, align 4, !dbg !5112, !DIAssignID !5113
    #dbg_assign(float 1.000000e+00, !4776, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5113, ptr %232, !DIExpression(), !4807)
  %355 = icmp slt i32 %293, 4, !dbg !5114
  %356 = select i1 %355, float 0x3FD3333320000000, float 0x3FB9999980000000, !dbg !5116
  %357 = select i1 %355, float 0xBFECCCCCC0000000, float 0xBFE3333320000000, !dbg !5116
  %358 = call i32 @Port_Rand() #12, !dbg !5117
  %359 = sitofp i32 %358 to float, !dbg !5117
  %360 = fdiv float %359, 0x41DFFFFFE0000000, !dbg !5117
  %361 = fmul float %360, %356, !dbg !5117
  %362 = fadd float %361, %357, !dbg !5117
  store float %362, ptr %233, align 4, !dbg !5117, !DIAssignID !5118
  store float 1.000000e+00, ptr %234, align 4, !dbg !5119, !DIAssignID !5120
    #dbg_assign(float 1.000000e+00, !4776, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5120, ptr %234, !DIExpression(), !4807)
  %363 = fadd float %324, %325, !dbg !5121
    #dbg_value(float %363, !4800, !DIExpression(), !4807)
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #12, !dbg !5122
  call void @Mtx_StoreIdentity(ptr noundef nonnull %5) #12, !dbg !5123
  %364 = fcmp ult float %363, 0x400921FB40000000, !dbg !5124
  br i1 %364, label %367, label %365, !dbg !5126

365:                                              ; preds = %323
  %366 = fadd float %363, 0xC01921FB40000000, !dbg !5127
    #dbg_value(float %366, !4800, !DIExpression(), !4807)
  br label %371, !dbg !5129

367:                                              ; preds = %323
  %368 = fcmp ugt float %363, 0xC00921FB40000000, !dbg !5130
  br i1 %368, label %371, label %369, !dbg !5132

369:                                              ; preds = %367
  %370 = fadd float %363, 0x401921FB40000000, !dbg !5133
    #dbg_value(float %370, !4800, !DIExpression(), !4807)
  br label %371, !dbg !5135

371:                                              ; preds = %367, %369, %365
  %372 = phi float [ %366, %365 ], [ %370, %369 ], [ %363, %367 ], !dbg !5136
    #dbg_value(float %372, !4800, !DIExpression(), !4807)
  call void @Mtx_RotateZ(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %372) #12, !dbg !5137
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %5, ptr noundef nonnull %6) #12, !dbg !5138
  store float 0.000000e+00, ptr %7, align 4, !dbg !5139, !DIAssignID !5140
    #dbg_assign(float 0.000000e+00, !4777, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5140, ptr %7, !DIExpression(), !4807)
  store float 1.000000e+00, ptr %235, align 4, !dbg !5141, !DIAssignID !5142
    #dbg_assign(float 1.000000e+00, !4777, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5142, ptr %235, !DIExpression(), !4807)
  %373 = call i32 @Port_Rand() #12, !dbg !5143
  %374 = sitofp i32 %373 to float, !dbg !5143
  %375 = fdiv float %374, 0x41DFFFFFE0000000, !dbg !5143
    #dbg_assign(float %379, !4777, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5145, ptr %236, !DIExpression(), !4807)
    #dbg_assign(float %379, !4777, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5145, ptr %236, !DIExpression(), !4807)
  %376 = select i1 %355, float 2.500000e-01, float 0x3FC9999980000000
  %377 = select i1 %355, float 0x3FD9999980000000, float 5.000000e-01
  %378 = fmul float %375, %376, !dbg !5143
  %379 = fsub float %377, %378, !dbg !5143
  store float %379, ptr %236, align 4, !dbg !5143, !DIAssignID !5145
  store float 1.000000e+00, ptr %237, align 4, !dbg !5146, !DIAssignID !5147
    #dbg_assign(float 1.000000e+00, !4777, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5147, ptr %237, !DIExpression(), !4807)
  %380 = fadd float %326, %372, !dbg !5148
    #dbg_value(float %380, !4800, !DIExpression(), !4807)
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #12, !dbg !5149
  call void @Mtx_StoreIdentity(ptr noundef nonnull %5) #12, !dbg !5150
  %381 = fcmp ult float %380, 0x400921FB40000000, !dbg !5151
  br i1 %381, label %384, label %382, !dbg !5153

382:                                              ; preds = %371
  %383 = fadd float %380, 0xC01921FB40000000, !dbg !5154
    #dbg_value(float %383, !4800, !DIExpression(), !4807)
  br label %388, !dbg !5156

384:                                              ; preds = %371
  %385 = fcmp ugt float %380, 0xC00921FB40000000, !dbg !5157
  br i1 %385, label %388, label %386, !dbg !5159

386:                                              ; preds = %384
  %387 = fadd float %380, 0x401921FB40000000, !dbg !5160
    #dbg_value(float %387, !4800, !DIExpression(), !4807)
  br label %388, !dbg !5162

388:                                              ; preds = %384, %386, %382
  %389 = phi float [ %383, %382 ], [ %387, %386 ], [ %380, %384 ], !dbg !5136
    #dbg_value(float %389, !4800, !DIExpression(), !4807)
  call void @Mtx_RotateZ(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %389) #12, !dbg !5163
  call void @Mtx_MulVec4(ptr noundef nonnull %9, ptr noundef nonnull %5, ptr noundef nonnull %7) #12, !dbg !5164
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %331, ptr noundef nonnull %10) #12, !dbg !5165
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %333, ptr noundef nonnull %11) #12, !dbg !5166
  call void @Vec4_Sub(ptr noundef nonnull %12, ptr noundef nonnull %10, ptr noundef nonnull %11) #12, !dbg !5167
  call void @Vec3_Normalize(ptr noundef nonnull %12, ptr noundef nonnull %12) #12, !dbg !5168
  call void @Mtx_StoreIdentity(ptr noundef nonnull %5) #12, !dbg !5169
  %390 = load float, ptr %238, align 4, !dbg !5170
  %391 = call float @Port_asinf(float noundef %390) #12, !dbg !5171
    #dbg_value(float %391, !4783, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4807)
  call void @Mtx_RotateX(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %391) #12, !dbg !5172
  %392 = load float, ptr %12, align 4, !dbg !5173
  %393 = load float, ptr %239, align 4, !dbg !5174
  %394 = call float @Port_atan2f(float noundef %392, float noundef %393) #12, !dbg !5175
  %395 = fadd float %394, 0x400921FB40000000, !dbg !5176
    #dbg_value(float %395, !4783, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4807)
  %396 = fcmp ult float %395, 0x400921FB40000000, !dbg !5177
  %397 = fadd float %395, 0xC01921FB40000000, !dbg !5179
  %398 = select i1 %396, float %395, float %397, !dbg !5179
    #dbg_value(float %398, !4783, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4807)
  call void @Mtx_RotateY(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %398) #12, !dbg !5180
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %5, ptr noundef nonnull %8) #12, !dbg !5181
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #12, !dbg !5182
  call void @Mtx_MulVec4(ptr noundef nonnull %9, ptr noundef nonnull %5, ptr noundef nonnull %9) #12, !dbg !5183
  call void @Vec3_Normalize(ptr noundef nonnull %9, ptr noundef nonnull %9) #12, !dbg !5184
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !5185
  %p32fix.3 = addrspacecast ptr addrspace(271) %240 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %14, ptr noundef align 4 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !5185
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !5185
  %p32fix.4 = addrspacecast ptr addrspace(271) %241 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %15, ptr noundef align 4 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !5185
  %399 = call i32 @EftBolt_Start(ptr noundef nonnull %0, ptr noundef nonnull %288, i32 noundef %1, i32 noundef %293, i32 noundef %331, i32 noundef %333, ptr dead_on_return noundef nonnull %14, ptr dead_on_return noundef nonnull %15, float noundef %354, float noundef %342) #13, !dbg !5185
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !5185
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !5185
  %400 = icmp eq i32 %399, 0, !dbg !5187
  br i1 %400, label %422, label %401, !dbg !5188

401:                                              ; preds = %388
  %402 = fmul float %354, 0x3FE9999980000000, !dbg !5189
  call void @Vec4_Scale(ptr noundef nonnull %13, ptr noundef nonnull %8, float noundef %402) #12, !dbg !5190
  %403 = call i32 @EftGlow_IsActive(i32 noundef %1) #12, !dbg !5191
  %404 = icmp eq i32 %403, 0, !dbg !5193
  %405 = call i32 @Port_Rand() #12, !dbg !5194
  %406 = sitofp i32 %405 to float, !dbg !5194
  %407 = fdiv float %406, 0x41DFFFFFE0000000, !dbg !5194
  %408 = fmul float %407, 2.500000e-01, !dbg !5194
  %409 = fadd float %408, 0x3FE6666660000000, !dbg !5194
  %410 = fmul float %409, 0x3FDAE147A0000000, !dbg !5194
  %411 = load float, ptr %231, align 8, !dbg !5194
  %412 = fmul float %411, %410, !dbg !5194
  %413 = fmul float %412, 0x3FF6666660000000, !dbg !5195
  %414 = select i1 %404, float %412, float %413, !dbg !5195
    #dbg_value(float %414, !4805, !DIExpression(), !4807)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !5196
  %p32fix.5 = addrspacecast ptr addrspace(271) %242 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef align 4 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !5196
  %415 = call i32 @EftBolt_AddFlash(ptr noundef nonnull %0, i32 noundef 0, i32 noundef %331, i32 noundef %333, ptr dead_on_return noundef nonnull %16, float noundef %414, float noundef %342) #13, !dbg !5196
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !5196
  br i1 %295, label %416, label %417, !dbg !5197

416:                                              ; preds = %401
  store float %389, ptr %230, align 8, !dbg !5199
  br label %418, !dbg !5201

417:                                              ; preds = %401
  store float %389, ptr %229, align 4, !dbg !5202
  br label %418

418:                                              ; preds = %417, %416
  %419 = add nsw i32 %255, -1, !dbg !5204
    #dbg_value(i32 %419, !4786, !DIExpression(), !4807)
  %420 = xor i32 %256, 1, !dbg !5205
    #dbg_value(i64 %294, !4785, !DIExpression(), !4807)
    #dbg_value(i32 %420, !4787, !DIExpression(), !4807)
  %421 = icmp eq i32 %419, 0, !dbg !5206
  br i1 %421, label %422, label %253, !dbg !5207, !llvm.loop !5208

422:                                              ; preds = %283, %388, %286, %418, %214
  %423 = getelementptr inbounds nuw i8, ptr %0, i64 3708, !dbg !5211
  %424 = load i32, ptr %423, align 4, !dbg !5214
  %425 = add nsw i32 %424, 1, !dbg !5215
  %426 = icmp sgt i32 %424, 2, !dbg !5216
  %427 = select i1 %426, i32 0, i32 %425, !dbg !5218
  store i32 %427, ptr %423, align 4, !dbg !5219
  br label %428, !dbg !5218

428:                                              ; preds = %79, %73, %422
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !5220
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !5220
  ret void, !dbg !5221
}

; Function Attrs: noimplicitfloat
declare !dbg !5222 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5223 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5226 dso_local float @Port_asinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5227 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5228 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5231 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5232 dso_local i32 @Port_Beta8Ssj4Object(i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.usub.sat.i32(i32, i32) #10

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!474, !475, !476, !477, !478, !479, !480}
!llvm.ident = !{!481}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/battle/eft_n.c", directory: "/src")
!2 = !{!3, !151, !32, !256, !258, !299, !264, !126, !300, !359, !360, !114, !407, !408, !416, !432, !433, !441, !458}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraMgr", file: !5, line: 119, baseType: !6)
!5 = !DIFile(filename: "include/battle/eft_n.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraMgr", file: !5, line: 101, size: 9472, elements: !7)
!7 = !{!8, !12, !13, !14, !68, !69, !70, !98, !99, !100, !101, !102, !103, !135, !148, !149, !150}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !6, file: !5, line: 102, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "flameMax", scope: !6, file: !5, line: 103, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "sparkMax", scope: !6, file: !5, line: 104, baseType: !9, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "flames", scope: !6, file: !5, line: 105, baseType: !15, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraFlame", file: !17, line: 191, baseType: !18)
!17 = !DIFile(filename: "include/battle/eft_m.h", directory: "/src")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraFlame", file: !17, line: 156, size: 1664, elements: !19)
!19 = !{!20, !21, !24, !25, !26, !27, !28, !29, !30, !31, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !55, !56, !57, !58, !59, !60, !61, !62, !64}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !18, file: !17, line: 157, baseType: !9, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !18, file: !17, line: 160, baseType: !22, size: 8, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !23)
!23 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !18, file: !17, line: 161, baseType: !22, size: 8, offset: 40)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !18, file: !17, line: 162, baseType: !22, size: 8, offset: 48)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !18, file: !17, line: 163, baseType: !22, size: 8, offset: 56)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !18, file: !17, line: 164, baseType: !22, size: 8, offset: 64)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !18, file: !17, line: 165, baseType: !22, size: 8, offset: 72)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "flip", scope: !18, file: !17, line: 166, baseType: !22, size: 8, offset: 80)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "alt", scope: !18, file: !17, line: 167, baseType: !22, size: 8, offset: 88)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "endTime", scope: !18, file: !17, line: 168, baseType: !32, size: 32, offset: 96)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !33)
!33 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !18, file: !17, line: 169, baseType: !32, size: 32, offset: 128)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !18, file: !17, line: 170, baseType: !32, size: 32, offset: 160)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !18, file: !17, line: 171, baseType: !32, size: 32, offset: 192)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !18, file: !17, line: 172, baseType: !32, size: 32, offset: 224)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "stretch", scope: !18, file: !17, line: 173, baseType: !32, size: 32, offset: 256)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "sizeRate", scope: !18, file: !17, line: 174, baseType: !32, size: 32, offset: 288)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "stretchRate", scope: !18, file: !17, line: 175, baseType: !32, size: 32, offset: 320)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !18, file: !17, line: 176, baseType: !32, size: 32, offset: 352)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !18, file: !17, line: 177, baseType: !32, size: 32, offset: 384)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !18, file: !17, line: 178, baseType: !32, size: 32, offset: 416)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "power", scope: !18, file: !17, line: 179, baseType: !32, size: 32, offset: 448)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !18, file: !17, line: 180, baseType: !32, size: 32, offset: 480)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !18, file: !17, line: 181, baseType: !47, size: 128, offset: 512)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !48, line: 13, baseType: !49)
!48 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !48, line: 8, size: 128, elements: !50)
!50 = !{!51, !52, !53, !54}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !49, file: !48, line: 9, baseType: !33, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !49, file: !48, line: 10, baseType: !33, size: 32, offset: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !49, file: !48, line: 11, baseType: !33, size: 32, offset: 64)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !49, file: !48, line: 12, baseType: !33, size: 32, offset: 96)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !18, file: !17, line: 182, baseType: !47, size: 128, offset: 640)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !18, file: !17, line: 183, baseType: !47, size: 128, offset: 768)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "colorRate", scope: !18, file: !17, line: 184, baseType: !47, size: 128, offset: 896)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !18, file: !17, line: 185, baseType: !47, size: 128, offset: 1024)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "dirStart", scope: !18, file: !17, line: 186, baseType: !47, size: 128, offset: 1152)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "dirTurn", scope: !18, file: !17, line: 187, baseType: !47, size: 128, offset: 1280)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !18, file: !17, line: 188, baseType: !47, size: 128, offset: 1408)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !18, file: !17, line: 189, baseType: !63, size: 32, offset: 1536)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unkC4", scope: !18, file: !17, line: 190, baseType: !65, size: 96, offset: 1568)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 12)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "flameFree", scope: !6, file: !5, line: 106, baseType: !15, size: 32, offset: 128)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "flameUsed", scope: !6, file: !5, line: 107, baseType: !15, size: 32, offset: 160)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "sparks", scope: !6, file: !5, line: 108, baseType: !71, size: 32, offset: 192)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 32)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraSpark", file: !17, line: 217, baseType: !73)
!73 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraSpark", file: !17, line: 194, size: 1408, elements: !74)
!74 = !{!75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !97}
!75 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !73, file: !17, line: 195, baseType: !9, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !73, file: !17, line: 196, baseType: !22, size: 8, offset: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "emitter", scope: !73, file: !17, line: 197, baseType: !22, size: 8, offset: 40)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !73, file: !17, line: 198, baseType: !22, size: 8, offset: 48)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk7", scope: !73, file: !17, line: 199, baseType: !22, size: 8, offset: 56)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !73, file: !17, line: 200, baseType: !32, size: 32, offset: 64)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !73, file: !17, line: 201, baseType: !32, size: 32, offset: 96)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !73, file: !17, line: 202, baseType: !32, size: 32, offset: 128)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "rotSpeed", scope: !73, file: !17, line: 203, baseType: !32, size: 32, offset: 160)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !73, file: !17, line: 204, baseType: !32, size: 32, offset: 192)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !73, file: !17, line: 205, baseType: !32, size: 32, offset: 224)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !73, file: !17, line: 206, baseType: !32, size: 32, offset: 256)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !73, file: !17, line: 207, baseType: !65, size: 96, offset: 288)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !73, file: !17, line: 208, baseType: !47, size: 128, offset: 384)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !73, file: !17, line: 209, baseType: !47, size: 128, offset: 512)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !73, file: !17, line: 210, baseType: !47, size: 128, offset: 640)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !73, file: !17, line: 211, baseType: !47, size: 128, offset: 768)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !73, file: !17, line: 212, baseType: !47, size: 128, offset: 896)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "colorRate", scope: !73, file: !17, line: 213, baseType: !47, size: 128, offset: 1024)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !73, file: !17, line: 214, baseType: !47, size: 128, offset: 1152)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !73, file: !17, line: 215, baseType: !96, size: 32, offset: 1280)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !73, file: !17, line: 216, baseType: !65, size: 96, offset: 1312)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "sparkFree", scope: !6, file: !5, line: 109, baseType: !71, size: 32, offset: 224)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "sparkUsed", scope: !6, file: !5, line: 110, baseType: !71, size: 32, offset: 256)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "flameNext", scope: !6, file: !5, line: 111, baseType: !9, size: 32, offset: 288)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "sparkNext", scope: !6, file: !5, line: 112, baseType: !9, size: 32, offset: 320)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !6, file: !5, line: 113, baseType: !9, size: 32, offset: 352)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !6, file: !5, line: 114, baseType: !104, size: 8960, offset: 384)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 8960, elements: !133)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraTexGroup", file: !5, line: 98, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraTexGroup", file: !5, line: 92, size: 4480, elements: !107)
!107 = !{!108, !109, !113, !115, !116}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "ready", scope: !106, file: !5, line: 93, baseType: !9, size: 32)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !106, file: !5, line: 94, baseType: !110, size: 224, offset: 32)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 224, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 28)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !106, file: !5, line: 95, baseType: !114, size: 32, offset: 256)
!114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !106, file: !5, line: 96, baseType: !9, size: 32, offset: 288)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !106, file: !5, line: 97, baseType: !117, size: 4160, offset: 320)
!117 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftNTexSet", file: !5, line: 89, baseType: !118)
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftNTexSet", file: !5, line: 85, size: 4160, elements: !119)
!119 = !{!120, !131, !132}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !118, file: !5, line: 86, baseType: !121, size: 4096)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 4096, elements: !129)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftNTexEntry", file: !5, line: 83, baseType: !123)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftNTexEntry", file: !5, line: 80, size: 128, elements: !124)
!124 = !{!125, !128}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !123, file: !5, line: 81, baseType: !126, size: 64)
!126 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !127)
!127 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !123, file: !5, line: 82, baseType: !126, size: 64, offset: 64)
!129 = !{!130}
!130 = !DISubrange(count: 32)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !118, file: !5, line: 87, baseType: !9, size: 32, offset: 4096)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !118, file: !5, line: 88, baseType: !9, size: 32, offset: 4128)
!133 = !{!134}
!134 = !DISubrange(count: 2)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !6, file: !5, line: 115, baseType: !136, size: 32, offset: 9344)
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !137, size: 32)
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 32)
!138 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftNTask", file: !139, line: 41, size: 480, elements: !140)
!139 = !DIFile(filename: "port/build/gen/src/src/battle/eft_n.c", directory: "/src")
!140 = !{!141, !142, !146}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !138, file: !139, line: 42, baseType: !22, size: 8)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !138, file: !139, line: 43, baseType: !143, size: 440, offset: 8)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 440, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 55)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !138, file: !139, line: 44, baseType: !147, size: 32, offset: 448)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "started", scope: !6, file: !5, line: 116, baseType: !9, size: 32, offset: 9376)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "waitStage", scope: !6, file: !5, line: 117, baseType: !9, size: 32, offset: 9408)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !6, file: !5, line: 118, baseType: !147, size: 32, offset: 9440)
!151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 32)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraData", file: !5, line: 156, baseType: !153)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraData", file: !5, line: 143, size: 33664, elements: !154)
!154 = !{!155, !213, !217, !220, !221, !224, !234, !236, !243, !247, !252}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "prm", scope: !153, file: !5, line: 144, baseType: !156, size: 3232)
!156 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraPrm", file: !17, line: 318, baseType: !157)
!157 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraPrm", file: !17, line: 286, size: 3232, elements: !158)
!158 = !{!159, !160, !161, !162, !163, !164, !165, !166, !170, !171, !172, !173, !177, !180, !184, !185, !186, !187, !188, !189, !190, !193, !194, !205, !206, !207, !208, !209, !210, !211, !212}
!159 = !DIDerivedType(tag: DW_TAG_member, name: "endRatio", scope: !157, file: !17, line: 287, baseType: !32, size: 32)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "growRatio", scope: !157, file: !17, line: 288, baseType: !32, size: 32, offset: 32)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "startDist", scope: !157, file: !17, line: 289, baseType: !32, size: 32, offset: 64)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "sparkRise", scope: !157, file: !17, line: 290, baseType: !32, size: 32, offset: 96)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "flameStep", scope: !157, file: !17, line: 291, baseType: !32, size: 32, offset: 128)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "lean", scope: !157, file: !17, line: 292, baseType: !32, size: 32, offset: 160)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !157, file: !17, line: 293, baseType: !32, size: 32, offset: 192)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !157, file: !17, line: 294, baseType: !167, size: 96, offset: 224)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 96, elements: !168)
!168 = !{!169}
!169 = !DISubrange(count: 3)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !157, file: !17, line: 295, baseType: !32, size: 32, offset: 320)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !157, file: !17, line: 296, baseType: !32, size: 32, offset: 352)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !157, file: !17, line: 297, baseType: !32, size: 32, offset: 384)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !157, file: !17, line: 298, baseType: !174, size: 192, offset: 416)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 192, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 6)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "speedRand", scope: !157, file: !17, line: 299, baseType: !178, size: 192, offset: 608)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 192, elements: !179)
!179 = !{!169, !134}
!180 = !DIDerivedType(tag: DW_TAG_member, name: "stretch", scope: !157, file: !17, line: 300, baseType: !181, size: 128, offset: 800)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 128, elements: !182)
!182 = !{!183}
!183 = !DISubrange(count: 4)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !157, file: !17, line: 301, baseType: !181, size: 128, offset: 928)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "stretchMul", scope: !157, file: !17, line: 302, baseType: !167, size: 96, offset: 1056)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "sizeMul", scope: !157, file: !17, line: 303, baseType: !167, size: 96, offset: 1152)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "stretchKind", scope: !157, file: !17, line: 304, baseType: !181, size: 128, offset: 1248)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "sizeKind", scope: !157, file: !17, line: 305, baseType: !167, size: 96, offset: 1376)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unkB8", scope: !157, file: !17, line: 306, baseType: !32, size: 32, offset: 1472)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "stretchRand", scope: !157, file: !17, line: 307, baseType: !191, size: 288, offset: 1504)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 288, elements: !192)
!192 = !{!169, !169}
!193 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !157, file: !17, line: 308, baseType: !191, size: 288, offset: 1792)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !157, file: !17, line: 309, baseType: !195, size: 768, offset: 2080)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !196, size: 768, elements: !168)
!196 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraPrmKind", file: !17, line: 283, baseType: !197)
!197 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraPrmKind", file: !17, line: 277, size: 256, elements: !198)
!198 = !{!199, !201, !202, !203, !204}
!199 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !197, file: !17, line: 278, baseType: !200, size: 64)
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 64, elements: !133)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "away", scope: !197, file: !17, line: 279, baseType: !200, size: 64, offset: 64)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !197, file: !17, line: 280, baseType: !200, size: 64, offset: 128)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "turn", scope: !197, file: !17, line: 281, baseType: !32, size: 32, offset: 192)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !197, file: !17, line: 282, baseType: !32, size: 32, offset: 224)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !157, file: !17, line: 310, baseType: !200, size: 64, offset: 2848)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "alphaMul", scope: !157, file: !17, line: 311, baseType: !181, size: 128, offset: 2912)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "sparkVel", scope: !157, file: !17, line: 312, baseType: !32, size: 32, offset: 3040)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "sparkVelAlt", scope: !157, file: !17, line: 313, baseType: !32, size: 32, offset: 3072)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "sideScale", scope: !157, file: !17, line: 314, baseType: !32, size: 32, offset: 3104)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !157, file: !17, line: 315, baseType: !32, size: 32, offset: 3136)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "speedRef", scope: !157, file: !17, line: 316, baseType: !32, size: 32, offset: 3168)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "outRise", scope: !157, file: !17, line: 317, baseType: !32, size: 32, offset: 3200)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unk194", scope: !153, file: !5, line: 145, baseType: !214, size: 992, offset: 3232)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 992, elements: !215)
!215 = !{!216}
!216 = !DISubrange(count: 124)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "corner", scope: !153, file: !5, line: 146, baseType: !218, size: 1024, offset: 4224)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 1024, elements: !219)
!219 = !{!134, !183}
!220 = !DIDerivedType(tag: DW_TAG_member, name: "cornerB", scope: !153, file: !5, line: 147, baseType: !218, size: 1024, offset: 5248)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !153, file: !5, line: 148, baseType: !222, size: 2048, offset: 6272)
!222 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 2048, elements: !223)
!223 = !{!183, !183}
!224 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !153, file: !5, line: 149, baseType: !225, size: 960, offset: 8320)
!225 = !DICompositeType(tag: DW_TAG_array_type, baseType: !226, size: 960, elements: !232)
!226 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraDataPart", file: !5, line: 133, baseType: !227)
!227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraDataPart", file: !5, line: 129, size: 96, elements: !228)
!228 = !{!229, !230, !231}
!229 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !227, file: !5, line: 130, baseType: !9, size: 32)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "nodeEnd", scope: !227, file: !5, line: 131, baseType: !9, size: 32, offset: 32)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "nodeRef", scope: !227, file: !5, line: 132, baseType: !9, size: 32, offset: 64)
!232 = !{!233}
!233 = !DISubrange(count: 10)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "fadeNode", scope: !153, file: !5, line: 150, baseType: !235, size: 192, offset: 9280)
!235 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, elements: !175)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "spark", scope: !153, file: !5, line: 152, baseType: !237, size: 768, offset: 9472)
!237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !238, size: 768, elements: !66)
!238 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraDataSpark", file: !5, line: 140, baseType: !239)
!239 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraDataSpark", file: !5, line: 137, size: 64, elements: !240)
!240 = !{!241, !242}
!241 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !239, file: !5, line: 138, baseType: !9, size: 32)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !239, file: !5, line: 139, baseType: !9, size: 32, offset: 32)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "unk500", scope: !153, file: !5, line: 153, baseType: !244, size: 128, offset: 10240)
!244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !245)
!245 = !{!246}
!246 = !DISubrange(count: 16)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !153, file: !5, line: 154, baseType: !248, size: 14976, offset: 10368)
!248 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 14976, elements: !249)
!249 = !{!250, !251}
!250 = !DISubrange(count: 9)
!251 = !DISubrange(count: 13)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "colorB", scope: !153, file: !5, line: 155, baseType: !253, size: 8320, offset: 25344)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 8320, elements: !254)
!254 = !{!255, !251}
!255 = !DISubrange(count: 5)
!256 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !257)
!257 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!258 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !259, size: 32)
!259 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftNQuadPkt", file: !139, line: 81, baseType: !260)
!260 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftNQuadPkt", file: !139, line: 71, size: 1152, elements: !261)
!261 = !{!262, !263, !277, !278, !279, !280, !281, !282, !283}
!262 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !260, file: !139, line: 72, baseType: !256, size: 32)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !260, file: !139, line: 73, baseType: !264, size: 32, offset: 32)
!264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !265, size: 32)
!265 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !266, line: 24, baseType: !267)
!266 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !266, line: 19, size: 128, elements: !268)
!268 = !{!269, !272, !273, !275}
!269 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !267, file: !266, line: 20, baseType: !270, size: 16)
!270 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !271)
!271 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !267, file: !266, line: 21, baseType: !270, size: 16, offset: 16)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !267, file: !266, line: 22, baseType: !274, size: 32, offset: 32)
!274 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !267, size: 32)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !267, file: !266, line: 23, baseType: !276, size: 64, offset: 64)
!276 = !DICompositeType(tag: DW_TAG_array_type, baseType: !256, size: 64, elements: !133)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !260, file: !139, line: 74, baseType: !256, size: 32, offset: 64)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !260, file: !139, line: 75, baseType: !256, size: 32, offset: 96)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !260, file: !139, line: 76, baseType: !126, size: 64, offset: 128)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !260, file: !139, line: 77, baseType: !126, size: 64, offset: 192)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !260, file: !139, line: 78, baseType: !126, size: 64, offset: 256)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !260, file: !139, line: 79, baseType: !126, size: 64, offset: 320)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !260, file: !139, line: 80, baseType: !284, size: 768, offset: 384)
!284 = !DICompositeType(tag: DW_TAG_array_type, baseType: !285, size: 768, elements: !182)
!285 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftNVtx", file: !139, line: 68, baseType: !286)
!286 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftNVtx", file: !139, line: 56, size: 192, elements: !287)
!287 = !{!288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298}
!288 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !286, file: !139, line: 57, baseType: !22, size: 8)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !286, file: !139, line: 58, baseType: !22, size: 8, offset: 8)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !286, file: !139, line: 59, baseType: !22, size: 8, offset: 16)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !286, file: !139, line: 60, baseType: !22, size: 8, offset: 24)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !286, file: !139, line: 61, baseType: !32, size: 32, offset: 32)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !286, file: !139, line: 62, baseType: !32, size: 32, offset: 64)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !286, file: !139, line: 63, baseType: !32, size: 32, offset: 96)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !286, file: !139, line: 64, baseType: !126, size: 16, offset: 128, flags: DIFlagBitField, extraData: i64 128)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !286, file: !139, line: 65, baseType: !126, size: 16, offset: 144, flags: DIFlagBitField, extraData: i64 128)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !286, file: !139, line: 66, baseType: !126, size: 24, offset: 160, flags: DIFlagBitField, extraData: i64 128)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !286, file: !139, line: 67, baseType: !126, size: 8, offset: 184, flags: DIFlagBitField, extraData: i64 128)
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !256, size: 32)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !301, size: 32)
!301 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraWork", file: !5, line: 77, baseType: !302)
!302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraWork", file: !5, line: 31, size: 10368, elements: !303)
!303 = !{!304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !335, !336, !337, !338, !340, !341, !342, !343, !344, !345, !347, !348, !349, !351, !352, !353, !357, !358}
!304 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !302, file: !5, line: 32, baseType: !9, size: 32)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "altMask", scope: !302, file: !5, line: 34, baseType: !256, size: 32, offset: 32)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "fadeA", scope: !302, file: !5, line: 35, baseType: !9, size: 32, offset: 64)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "fadeB", scope: !302, file: !5, line: 36, baseType: !9, size: 32, offset: 96)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !302, file: !5, line: 37, baseType: !9, size: 32, offset: 128)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !302, file: !5, line: 38, baseType: !9, size: 32, offset: 160)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "colorCount", scope: !302, file: !5, line: 39, baseType: !9, size: 32, offset: 192)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "texFirst", scope: !302, file: !5, line: 40, baseType: !9, size: 32, offset: 224)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !302, file: !5, line: 41, baseType: !9, size: 32, offset: 256)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "partsStarted", scope: !302, file: !5, line: 42, baseType: !9, size: 32, offset: 288)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !302, file: !5, line: 43, baseType: !9, size: 32, offset: 320)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "burst", scope: !302, file: !5, line: 44, baseType: !9, size: 32, offset: 352)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !302, file: !5, line: 45, baseType: !9, size: 32, offset: 384)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "flameCount", scope: !302, file: !5, line: 46, baseType: !9, size: 32, offset: 416)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !302, file: !5, line: 47, baseType: !32, size: 32, offset: 448)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "burstSpeed", scope: !302, file: !5, line: 48, baseType: !32, size: 32, offset: 480)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "burstTime", scope: !302, file: !5, line: 49, baseType: !32, size: 32, offset: 512)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "lifeScale", scope: !302, file: !5, line: 50, baseType: !32, size: 32, offset: 544)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !302, file: !5, line: 51, baseType: !32, size: 32, offset: 576)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "burstLevel", scope: !302, file: !5, line: 52, baseType: !32, size: 32, offset: 608)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !302, file: !5, line: 53, baseType: !32, size: 32, offset: 640)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !302, file: !5, line: 54, baseType: !32, size: 32, offset: 672)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !302, file: !5, line: 55, baseType: !32, size: 32, offset: 704)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !302, file: !5, line: 56, baseType: !32, size: 32, offset: 736)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !302, file: !5, line: 57, baseType: !32, size: 32, offset: 768)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !302, file: !5, line: 58, baseType: !330, size: 64, offset: 800)
!330 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraArg", file: !5, line: 28, baseType: !331)
!331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraArg", file: !5, line: 25, size: 64, elements: !332)
!332 = !{!333, !334}
!333 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !331, file: !5, line: 26, baseType: !9, size: 32)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !331, file: !5, line: 27, baseType: !9, size: 32, offset: 32)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !302, file: !5, line: 59, baseType: !9, size: 32, offset: 864)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !302, file: !5, line: 60, baseType: !47, size: 128, offset: 896)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !302, file: !5, line: 61, baseType: !47, size: 128, offset: 1024)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !302, file: !5, line: 62, baseType: !339, size: 1280, offset: 1152)
!339 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 1280, elements: !232)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "partPrev", scope: !302, file: !5, line: 63, baseType: !339, size: 1280, offset: 2432)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "partEnd", scope: !302, file: !5, line: 64, baseType: !339, size: 1280, offset: 3712)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "partRef", scope: !302, file: !5, line: 65, baseType: !339, size: 1280, offset: 4992)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "unk310", scope: !302, file: !5, line: 66, baseType: !47, size: 128, offset: 6272)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "axis", scope: !302, file: !5, line: 67, baseType: !47, size: 128, offset: 6400)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "sparkPos", scope: !302, file: !5, line: 68, baseType: !346, size: 1536, offset: 6528)
!346 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 1536, elements: !66)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "colorStart", scope: !302, file: !5, line: 69, baseType: !47, size: 128, offset: 8064)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "colorEnd", scope: !302, file: !5, line: 70, baseType: !47, size: 128, offset: 8192)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "colorAlt", scope: !302, file: !5, line: 71, baseType: !350, size: 512, offset: 8320)
!350 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 512, elements: !182)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "sparkColor", scope: !302, file: !5, line: 72, baseType: !350, size: 512, offset: 8832)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "sparkColorAlt", scope: !302, file: !5, line: 73, baseType: !350, size: 512, offset: 9344)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !302, file: !5, line: 74, baseType: !354, size: 448, offset: 9856)
!354 = !DICompositeType(tag: DW_TAG_array_type, baseType: !126, size: 448, elements: !355)
!355 = !{!356}
!356 = !DISubrange(count: 7)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "sparkState", scope: !302, file: !5, line: 75, baseType: !9, size: 32, offset: 10304)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "unk50C", scope: !302, file: !5, line: 76, baseType: !9, size: 32, offset: 10336)
!359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!360 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !361, size: 32)
!361 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAura", file: !17, line: 153, baseType: !362)
!362 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAura", file: !17, line: 112, size: 9856, elements: !363)
!363 = !{!364, !365, !366, !367, !368, !369, !370, !371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395, !399, !400, !401, !402, !403, !404, !405, !406}
!364 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !362, file: !17, line: 113, baseType: !9, size: 32)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "altMask", scope: !362, file: !17, line: 114, baseType: !256, size: 32, offset: 32)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "fadeA", scope: !362, file: !17, line: 115, baseType: !9, size: 32, offset: 64)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "fadeB", scope: !362, file: !17, line: 116, baseType: !9, size: 32, offset: 96)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !362, file: !17, line: 117, baseType: !9, size: 32, offset: 128)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !362, file: !17, line: 118, baseType: !9, size: 32, offset: 160)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "colorCount", scope: !362, file: !17, line: 119, baseType: !9, size: 32, offset: 192)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !362, file: !17, line: 120, baseType: !9, size: 32, offset: 224)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !362, file: !17, line: 121, baseType: !9, size: 32, offset: 256)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "partsStarted", scope: !362, file: !17, line: 122, baseType: !9, size: 32, offset: 288)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !362, file: !17, line: 123, baseType: !9, size: 32, offset: 320)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "burst", scope: !362, file: !17, line: 124, baseType: !9, size: 32, offset: 352)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !362, file: !17, line: 125, baseType: !9, size: 32, offset: 384)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "flameCount", scope: !362, file: !17, line: 126, baseType: !9, size: 32, offset: 416)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !362, file: !17, line: 127, baseType: !32, size: 32, offset: 448)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "burstSpeed", scope: !362, file: !17, line: 128, baseType: !32, size: 32, offset: 480)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "burstTime", scope: !362, file: !17, line: 129, baseType: !32, size: 32, offset: 512)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "lifeScale", scope: !362, file: !17, line: 130, baseType: !32, size: 32, offset: 544)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !362, file: !17, line: 131, baseType: !32, size: 32, offset: 576)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "burstLevel", scope: !362, file: !17, line: 132, baseType: !32, size: 32, offset: 608)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !362, file: !17, line: 133, baseType: !32, size: 32, offset: 640)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !362, file: !17, line: 134, baseType: !32, size: 32, offset: 672)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !362, file: !17, line: 135, baseType: !32, size: 32, offset: 704)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !362, file: !17, line: 136, baseType: !32, size: 32, offset: 736)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !362, file: !17, line: 137, baseType: !32, size: 32, offset: 768)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !362, file: !17, line: 138, baseType: !65, size: 96, offset: 800)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !362, file: !17, line: 139, baseType: !47, size: 128, offset: 896)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !362, file: !17, line: 140, baseType: !47, size: 128, offset: 1024)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !362, file: !17, line: 141, baseType: !339, size: 1280, offset: 1152)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "partPrev", scope: !362, file: !17, line: 142, baseType: !339, size: 1280, offset: 2432)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "partEnd", scope: !362, file: !17, line: 143, baseType: !339, size: 1280, offset: 3712)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "unk270", scope: !362, file: !17, line: 144, baseType: !396, size: 1280, offset: 4992)
!396 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 1280, elements: !397)
!397 = !{!398}
!398 = !DISubrange(count: 160)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "unk310", scope: !362, file: !17, line: 145, baseType: !47, size: 128, offset: 6272)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "axis", scope: !362, file: !17, line: 146, baseType: !47, size: 128, offset: 6400)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "sparkPos", scope: !362, file: !17, line: 147, baseType: !346, size: 1536, offset: 6528)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "colorStart", scope: !362, file: !17, line: 148, baseType: !47, size: 128, offset: 8064)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "colorEnd", scope: !362, file: !17, line: 149, baseType: !47, size: 128, offset: 8192)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "colorAlt", scope: !362, file: !17, line: 150, baseType: !350, size: 512, offset: 8320)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "sparkColor", scope: !362, file: !17, line: 151, baseType: !350, size: 512, offset: 8832)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "sparkColorAlt", scope: !362, file: !17, line: 152, baseType: !350, size: 512, offset: 9344)
!407 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 32)
!408 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !409, size: 32)
!409 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraColors", file: !5, line: 127, baseType: !410)
!410 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraColors", file: !5, line: 122, size: 1664, elements: !411)
!411 = !{!412, !413, !414, !415}
!412 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !410, file: !5, line: 123, baseType: !47, size: 128)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "alt", scope: !410, file: !5, line: 124, baseType: !350, size: 512, offset: 128)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "spark", scope: !410, file: !5, line: 125, baseType: !350, size: 512, offset: 640)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "sparkAlt", scope: !410, file: !5, line: 126, baseType: !350, size: 512, offset: 1152)
!416 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !417, size: 32)
!417 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoltSeg", file: !5, line: 215, baseType: !418)
!418 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoltSeg", file: !5, line: 202, size: 512, elements: !419)
!419 = !{!420, !421, !422, !423, !424, !425, !426, !427, !428, !429, !431}
!420 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !418, file: !5, line: 203, baseType: !9, size: 32)
!421 = !DIDerivedType(tag: DW_TAG_member, name: "widthA", scope: !418, file: !5, line: 205, baseType: !32, size: 32, offset: 32)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "widthB", scope: !418, file: !5, line: 206, baseType: !32, size: 32, offset: 64)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "alphaMax", scope: !418, file: !5, line: 207, baseType: !32, size: 32, offset: 96)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !418, file: !5, line: 208, baseType: !47, size: 128, offset: 128)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !418, file: !5, line: 209, baseType: !32, size: 32, offset: 256)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !418, file: !5, line: 210, baseType: !32, size: 32, offset: 288)
!427 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !418, file: !5, line: 211, baseType: !32, size: 32, offset: 320)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !418, file: !5, line: 212, baseType: !32, size: 32, offset: 352)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !418, file: !5, line: 213, baseType: !430, size: 32, offset: 384)
!430 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !418, size: 32)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !418, file: !5, line: 214, baseType: !65, size: 96, offset: 416)
!432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !434, size: 32)
!434 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVec", file: !17, line: 22, baseType: !435)
!435 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVec", file: !17, line: 17, size: 128, align: 128, elements: !436)
!436 = !{!437, !438, !439, !440}
!437 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !435, file: !17, line: 18, baseType: !32, size: 32)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !435, file: !17, line: 19, baseType: !32, size: 32, offset: 32)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !435, file: !17, line: 20, baseType: !32, size: 32, offset: 64)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !435, file: !17, line: 21, baseType: !32, size: 32, offset: 96)
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !442, size: 32)
!442 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoltWorkA", file: !139, line: 1886, baseType: !443)
!443 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoltWorkA", file: !139, line: 1883, size: 11648, elements: !444)
!444 = !{!445, !446}
!445 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !443, file: !139, line: 1884, baseType: !244, size: 128)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "bolt", scope: !443, file: !139, line: 1885, baseType: !447, size: 11520, align: 128, offset: 128)
!447 = !DICompositeType(tag: DW_TAG_array_type, baseType: !448, size: 11520, align: 128, elements: !232)
!448 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoltA", file: !139, line: 1882, baseType: !449)
!449 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoltA", file: !139, line: 1878, size: 1152, align: 128, elements: !450)
!450 = !{!451, !453, !454}
!451 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !449, file: !139, line: 1879, baseType: !452, size: 96)
!452 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !168)
!453 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !449, file: !139, line: 1880, baseType: !9, size: 32, offset: 96)
!454 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !449, file: !139, line: 1881, baseType: !455, size: 1024, offset: 128)
!455 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 1024, elements: !456)
!456 = !{!457}
!457 = !DISubrange(count: 128)
!458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !459, size: 32)
!459 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoltPairTbl", file: !139, line: 1872, baseType: !460)
!460 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoltPairTbl", file: !139, line: 1870, size: 1280, elements: !461)
!461 = !{!462}
!462 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !460, file: !139, line: 1871, baseType: !463, size: 1280)
!463 = !DICompositeType(tag: DW_TAG_array_type, baseType: !464, size: 1280, elements: !472)
!464 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoltPair", file: !5, line: 286, baseType: !465)
!465 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoltPair", file: !5, line: 280, size: 160, elements: !466)
!466 = !{!467, !468, !469, !470, !471}
!467 = !DIDerivedType(tag: DW_TAG_member, name: "nodeA", scope: !465, file: !5, line: 281, baseType: !9, size: 32)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "nodeB", scope: !465, file: !5, line: 282, baseType: !9, size: 32, offset: 32)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !465, file: !5, line: 283, baseType: !32, size: 32, offset: 64)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !465, file: !5, line: 284, baseType: !32, size: 32, offset: 96)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "followRange", scope: !465, file: !5, line: 285, baseType: !32, size: 32, offset: 128)
!472 = !{!473}
!473 = !DISubrange(count: 8)
!474 = !{i32 7, !"Dwarf Version", i32 4}
!475 = !{i32 2, !"Debug Info Version", i32 3}
!476 = !{i32 1, !"wchar_size", i32 2}
!477 = !{i32 8, !"PIC Level", i32 2}
!478 = !{i32 7, !"uwtable", i32 2}
!479 = !{i32 1, !"MaxTLSAlign", i32 65536}
!480 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!481 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!482 = distinct !DISubprogram(name: "EftAura_GetNodeFade", scope: !139, file: !139, line: 151, type: !483, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !486, keyInstructions: true)
!483 = !DISubroutineType(types: !484)
!484 = !{!32, !9, !485, !485, !32}
!485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!486 = !{!487, !488, !489, !490, !491, !492, !493, !494, !495, !496, !497}
!487 = !DILocalVariable(name: "objId", arg: 1, scope: !482, file: !139, line: 151, type: !9)
!488 = !DILocalVariable(name: "pos", arg: 2, scope: !482, file: !139, line: 151, type: !485)
!489 = !DILocalVariable(name: "nodes", arg: 3, scope: !482, file: !139, line: 151, type: !485)
!490 = !DILocalVariable(name: "scale", arg: 4, scope: !482, file: !139, line: 151, type: !32)
!491 = !DILocalVariable(name: "d", scope: !482, file: !139, line: 152, type: !47)
!492 = !DILocalVariable(name: "best", scope: !482, file: !139, line: 153, type: !200)
!493 = !DILocalVariable(name: "dist", scope: !482, file: !139, line: 154, type: !32)
!494 = !DILocalVariable(name: "ratio", scope: !482, file: !139, line: 155, type: !32)
!495 = !DILocalVariable(name: "limit", scope: !482, file: !139, line: 156, type: !32)
!496 = !DILocalVariable(name: "i", scope: !482, file: !139, line: 157, type: !9)
!497 = !DILocalVariable(name: "t", scope: !498, file: !139, line: 166, type: !32)
!498 = distinct !DILexicalBlock(scope: !499, file: !139, line: 165, column: 16)
!499 = distinct !DILexicalBlock(scope: !500, file: !139, line: 163, column: 13)
!500 = distinct !DILexicalBlock(scope: !501, file: !139, line: 161, column: 29)
!501 = distinct !DILexicalBlock(scope: !482, file: !139, line: 161, column: 5)
!502 = distinct !DIAssignID()
!503 = !DILocation(line: 0, scope: !482)
!504 = !DILocation(line: 152, column: 5, scope: !482)
!505 = !DILocation(line: 162, column: 9, scope: !500)
!506 = !DILocation(line: 164, column: 20, scope: !507, atomGroup: 145, atomRank: 2)
!507 = distinct !DILexicalBlock(scope: !499, file: !139, line: 163, column: 21)
!508 = !DILocation(line: 162, column: 28, scope: !500)
!509 = !DILocation(line: 166, column: 21, scope: !498, atomGroup: 9, atomRank: 2)
!510 = !DILocation(line: 0, scope: !498)
!511 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 10, atomRank: 2)
!512 = distinct !DILexicalBlock(scope: !498, file: !139, line: 167, column: 17)
!513 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 10, atomRank: 1)
!514 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 12, atomRank: 2)
!515 = distinct !DILexicalBlock(scope: !500, file: !139, line: 171, column: 13)
!516 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 12, atomRank: 1)
!517 = !DILocation(line: 166, column: 21, scope: !498, atomGroup: 656, atomRank: 2)
!518 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 657, atomRank: 2)
!519 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 657, atomRank: 1)
!520 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 658, atomRank: 2)
!521 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 658, atomRank: 1)
!522 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 659, atomRank: 2)
!523 = distinct !DILexicalBlock(scope: !515, file: !139, line: 173, column: 20)
!524 = !DILocation(line: 0, scope: !523)
!525 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 659, atomRank: 1)
!526 = !DILocation(line: 180, column: 25, scope: !527, atomGroup: 660, atomRank: 1)
!527 = distinct !DILexicalBlock(scope: !523, file: !139, line: 180, column: 20)
!528 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 661, atomRank: 2)
!529 = distinct !DILexicalBlock(scope: !527, file: !139, line: 183, column: 20)
!530 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 661, atomRank: 1)
!531 = !DILocation(line: 185, column: 9, scope: !532)
!532 = distinct !DILexicalBlock(scope: !529, file: !139, line: 183, column: 36)
!533 = !DILocation(line: 166, column: 21, scope: !498, atomGroup: 665, atomRank: 2)
!534 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 666, atomRank: 2)
!535 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 666, atomRank: 1)
!536 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 667, atomRank: 2)
!537 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 667, atomRank: 1)
!538 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 668, atomRank: 2)
!539 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 668, atomRank: 1)
!540 = !DILocation(line: 180, column: 25, scope: !527, atomGroup: 669, atomRank: 1)
!541 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 670, atomRank: 2)
!542 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 670, atomRank: 1)
!543 = !DILocation(line: 166, column: 21, scope: !498, atomGroup: 674, atomRank: 2)
!544 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 675, atomRank: 2)
!545 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 675, atomRank: 1)
!546 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 676, atomRank: 2)
!547 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 676, atomRank: 1)
!548 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 677, atomRank: 2)
!549 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 677, atomRank: 1)
!550 = !DILocation(line: 180, column: 25, scope: !527, atomGroup: 678, atomRank: 1)
!551 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 679, atomRank: 2)
!552 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 679, atomRank: 1)
!553 = !DILocation(line: 166, column: 21, scope: !498, atomGroup: 683, atomRank: 2)
!554 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 684, atomRank: 2)
!555 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 684, atomRank: 1)
!556 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 685, atomRank: 2)
!557 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 685, atomRank: 1)
!558 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 686, atomRank: 2)
!559 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 686, atomRank: 1)
!560 = !DILocation(line: 180, column: 25, scope: !527, atomGroup: 687, atomRank: 1)
!561 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 688, atomRank: 2)
!562 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 688, atomRank: 1)
!563 = !DILocation(line: 166, column: 21, scope: !498, atomGroup: 692, atomRank: 2)
!564 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 693, atomRank: 2)
!565 = !DILocation(line: 167, column: 19, scope: !512, atomGroup: 693, atomRank: 1)
!566 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 694, atomRank: 2)
!567 = !DILocation(line: 171, column: 21, scope: !515, atomGroup: 694, atomRank: 1)
!568 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 695, atomRank: 2)
!569 = !DILocation(line: 173, column: 28, scope: !523, atomGroup: 695, atomRank: 1)
!570 = !DILocation(line: 180, column: 25, scope: !527, atomGroup: 696, atomRank: 1)
!571 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 697, atomRank: 2)
!572 = !DILocation(line: 183, column: 25, scope: !529, atomGroup: 697, atomRank: 1)
!573 = !DILocation(line: 187, column: 15, scope: !482, atomGroup: 26, atomRank: 2)
!574 = !DILocation(line: 188, column: 15, scope: !482, atomGroup: 27, atomRank: 2)
!575 = !DILocation(line: 189, column: 22, scope: !482)
!576 = !DILocation(line: 189, column: 35, scope: !482)
!577 = !DILocation(line: 189, column: 20, scope: !482)
!578 = !DILocation(line: 189, column: 68, scope: !482)
!579 = !DILocation(line: 189, column: 51, scope: !482)
!580 = !DILocation(line: 189, column: 41, scope: !482, atomGroup: 28, atomRank: 2)
!581 = !DILocation(line: 190, column: 19, scope: !482, atomGroup: 29, atomRank: 2)
!582 = !DILocation(line: 191, column: 14, scope: !583, atomGroup: 30, atomRank: 2)
!583 = distinct !DILexicalBlock(scope: !482, file: !139, line: 191, column: 9)
!584 = !DILocation(line: 191, column: 14, scope: !583, atomGroup: 30, atomRank: 1)
!585 = !DILocation(line: 192, column: 22, scope: !586, atomGroup: 31, atomRank: 2)
!586 = distinct !DILexicalBlock(scope: !583, file: !139, line: 191, column: 23)
!587 = !DILocation(line: 193, column: 23, scope: !586, atomGroup: 32, atomRank: 2)
!588 = !DILocation(line: 194, column: 15, scope: !586, atomGroup: 33, atomRank: 2)
!589 = !DILocation(line: 195, column: 23, scope: !586, atomGroup: 34, atomRank: 2)
!590 = !DILocation(line: 197, column: 18, scope: !482)
!591 = !DILocation(line: 197, column: 34, scope: !482, atomGroup: 36, atomRank: 2)
!592 = !DILocation(line: 196, column: 5, scope: !586)
!593 = !DILocation(line: 198, column: 1, scope: !482)
!594 = !DILocation(line: 197, column: 5, scope: !482, atomGroup: 36, atomRank: 1)
!595 = !DISubprogram(name: "Vec4_Sub", scope: !139, file: !139, line: 99, type: !596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!596 = !DISubroutineType(types: !597)
!597 = !{null, !485, !485, !485}
!598 = !DISubprogram(name: "Vec3_LengthSq", scope: !139, file: !139, line: 105, type: !599, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!599 = !DISubroutineType(types: !600)
!600 = !{!32, !485}
!601 = !DISubprogram(name: "Port_sqrtf", scope: !139, file: !139, line: 94, type: !602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!602 = !DISubroutineType(types: !603)
!603 = !{!33, !32}
!604 = distinct !DISubprogram(name: "EftAura_DrawFlames", scope: !139, file: !139, line: 247, type: !605, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !608, keyInstructions: true)
!605 = !DISubroutineType(types: !606)
!606 = !{null, !607, !9, !32}
!607 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !301, size: 64)
!608 = !{!609, !610, !611, !612, !618, !620, !622, !623, !624, !625, !626, !627, !628, !629, !631, !640, !641, !643, !645, !647, !648, !649, !651, !652, !653, !654, !655, !656, !657}
!609 = !DILocalVariable(name: "aura", arg: 1, scope: !604, file: !139, line: 247, type: !607)
!610 = !DILocalVariable(name: "objId", arg: 2, scope: !604, file: !139, line: 247, type: !9)
!611 = !DILocalVariable(name: "alpha", arg: 3, scope: !604, file: !139, line: 247, type: !32)
!612 = !DILocalVariable(name: "mtx", scope: !604, file: !139, line: 248, type: !613)
!613 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !48, line: 27, baseType: !614)
!614 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !48, line: 25, size: 512, elements: !615)
!615 = !{!616}
!616 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !614, file: !48, line: 26, baseType: !617, size: 512)
!617 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 512, elements: !223)
!618 = !DILocalVariable(name: "corner", scope: !604, file: !139, line: 249, type: !619)
!619 = !DICompositeType(tag: DW_TAG_array_type, baseType: !432, size: 64, elements: !133)
!620 = !DILocalVariable(name: "uv", scope: !604, file: !139, line: 250, type: !621)
!621 = !DICompositeType(tag: DW_TAG_array_type, baseType: !432, size: 128, elements: !182)
!622 = !DILocalVariable(name: "st", scope: !604, file: !139, line: 251, type: !350)
!623 = !DILocalVariable(name: "dir", scope: !604, file: !139, line: 252, type: !47)
!624 = !DILocalVariable(name: "ndir", scope: !604, file: !139, line: 253, type: !47)
!625 = !DILocalVariable(name: "p", scope: !604, file: !139, line: 254, type: !47)
!626 = !DILocalVariable(name: "c", scope: !604, file: !139, line: 255, type: !47)
!627 = !DILocalVariable(name: "camFwd", scope: !604, file: !139, line: 256, type: !47)
!628 = !DILocalVariable(name: "away", scope: !604, file: !139, line: 257, type: !47)
!629 = !DILocalVariable(name: "rgb", scope: !604, file: !139, line: 258, type: !630)
!630 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 24, elements: !168)
!631 = !DILocalVariable(name: "scr", scope: !604, file: !139, line: 259, type: !632)
!632 = !DICompositeType(tag: DW_TAG_array_type, baseType: !633, size: 512, elements: !182)
!633 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftNScr", file: !139, line: 53, baseType: !634)
!634 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftNScr", file: !139, line: 48, size: 128, elements: !635)
!635 = !{!636, !637, !638, !639}
!636 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !634, file: !139, line: 49, baseType: !256, size: 32)
!637 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !634, file: !139, line: 50, baseType: !256, size: 32, offset: 32)
!638 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !634, file: !139, line: 51, baseType: !9, size: 32, offset: 64)
!639 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !634, file: !139, line: 52, baseType: !9, size: 32, offset: 96)
!640 = !DILocalVariable(name: "fade", scope: !604, file: !139, line: 260, type: !181)
!641 = !DILocalVariable(name: "al", scope: !604, file: !139, line: 261, type: !642)
!642 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 32, elements: !182)
!643 = !DILocalVariable(name: "node", scope: !604, file: !139, line: 262, type: !644)
!644 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 896, elements: !355)
!645 = !DILocalVariable(name: "sparkTex", scope: !604, file: !139, line: 263, type: !646)
!646 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!647 = !DILocalVariable(name: "clipped", scope: !604, file: !139, line: 264, type: !9)
!648 = !DILocalVariable(name: "f", scope: !604, file: !139, line: 265, type: !15)
!649 = !DILocalVariable(name: "link", scope: !604, file: !139, line: 266, type: !650)
!650 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!651 = !DILocalVariable(name: "pkt", scope: !604, file: !139, line: 267, type: !258)
!652 = !DILocalVariable(name: "i", scope: !604, file: !139, line: 268, type: !9)
!653 = !DILocalVariable(name: "z", scope: !604, file: !139, line: 269, type: !9)
!654 = !DILocalVariable(name: "a", scope: !604, file: !139, line: 270, type: !32)
!655 = !DILocalVariable(name: "w", scope: !604, file: !139, line: 271, type: !32)
!656 = !DILocalVariable(name: "h", scope: !604, file: !139, line: 272, type: !32)
!657 = !DILocalVariable(name: "d", scope: !604, file: !139, line: 273, type: !32)
!658 = distinct !DIAssignID()
!659 = !DILocation(line: 0, scope: !604)
!660 = distinct !DIAssignID()
!661 = distinct !DIAssignID()
!662 = distinct !DIAssignID()
!663 = distinct !DIAssignID()
!664 = distinct !DIAssignID()
!665 = distinct !DIAssignID()
!666 = distinct !DIAssignID()
!667 = distinct !DIAssignID()
!668 = distinct !DIAssignID()
!669 = distinct !DIAssignID()
!670 = distinct !DIAssignID()
!671 = distinct !DIAssignID()
!672 = !DILocation(line: 248, column: 5, scope: !604)
!673 = !DILocation(line: 249, column: 5, scope: !604)
!674 = !DILocation(line: 250, column: 5, scope: !604)
!675 = !DILocation(line: 251, column: 5, scope: !604)
!676 = !DILocation(line: 252, column: 5, scope: !604)
!677 = !DILocation(line: 253, column: 5, scope: !604)
!678 = !DILocation(line: 254, column: 5, scope: !604)
!679 = !DILocation(line: 255, column: 5, scope: !604)
!680 = !DILocation(line: 256, column: 5, scope: !604)
!681 = !DILocation(line: 257, column: 5, scope: !604)
!682 = !DILocation(line: 259, column: 5, scope: !604)
!683 = !DILocation(line: 260, column: 5, scope: !604)
!684 = !DILocation(line: 262, column: 5, scope: !604)
!685 = !DILocation(line: 275, column: 16, scope: !604)
!686 = !DILocation(line: 275, column: 16, scope: !604, atomGroup: 1, atomRank: 2)
!687 = !DILocation(line: 275, column: 14, scope: !604, atomGroup: 1, atomRank: 1)
!688 = distinct !DIAssignID()
!689 = !DILocation(line: 276, column: 16, scope: !604)
!690 = !DILocation(line: 276, column: 16, scope: !604, atomGroup: 2, atomRank: 2)
!691 = !DILocation(line: 276, column: 12, scope: !604)
!692 = !DILocation(line: 276, column: 14, scope: !604, atomGroup: 2, atomRank: 1)
!693 = distinct !DIAssignID()
!694 = !DILocation(line: 277, column: 16, scope: !604)
!695 = !DILocation(line: 277, column: 16, scope: !604, atomGroup: 3, atomRank: 2)
!696 = !DILocation(line: 277, column: 12, scope: !604)
!697 = !DILocation(line: 277, column: 14, scope: !604, atomGroup: 3, atomRank: 1)
!698 = distinct !DIAssignID()
!699 = !DILocation(line: 278, column: 12, scope: !604)
!700 = !DILocation(line: 278, column: 14, scope: !604, atomGroup: 4, atomRank: 1)
!701 = distinct !DIAssignID()
!702 = !DILocation(line: 279, column: 48, scope: !604)
!703 = !DILocation(line: 279, column: 70, scope: !604, atomGroup: 5, atomRank: 2)
!704 = !DILocation(line: 280, column: 15, scope: !705)
!705 = distinct !DILexicalBlock(scope: !604, file: !139, line: 280, column: 9)
!706 = !DILocation(line: 280, column: 21, scope: !705)
!707 = !DILocation(line: 0, scope: !705)
!708 = distinct !DIAssignID()
!709 = distinct !DIAssignID()
!710 = !DILocation(line: 287, column: 59, scope: !604)
!711 = !DILocation(line: 287, column: 11, scope: !604, atomGroup: 11, atomRank: 1)
!712 = distinct !DIAssignID()
!713 = !DILocation(line: 288, column: 13, scope: !604)
!714 = !DILocation(line: 288, column: 5, scope: !604)
!715 = !DILocation(line: 288, column: 11, scope: !604, atomGroup: 12, atomRank: 1)
!716 = distinct !DIAssignID()
!717 = !DILocation(line: 289, column: 13, scope: !604)
!718 = !DILocation(line: 289, column: 5, scope: !604)
!719 = !DILocation(line: 289, column: 11, scope: !604, atomGroup: 13, atomRank: 1)
!720 = distinct !DIAssignID()
!721 = !DILocation(line: 290, column: 13, scope: !604)
!722 = !DILocation(line: 290, column: 5, scope: !604)
!723 = !DILocation(line: 290, column: 11, scope: !604, atomGroup: 14, atomRank: 1)
!724 = distinct !DIAssignID()
!725 = !DILocation(line: 292, column: 84, scope: !726)
!726 = distinct !DILexicalBlock(scope: !727, file: !139, line: 291, column: 29)
!727 = distinct !DILexicalBlock(scope: !604, file: !139, line: 291, column: 5)
!728 = !DILocation(line: 292, column: 38, scope: !726)
!729 = !DILocation(line: 292, column: 9, scope: !726)
!730 = !DILocation(line: 292, column: 70, scope: !726)
!731 = !DILocation(line: 292, column: 98, scope: !726)
!732 = !DILocation(line: 294, column: 15, scope: !604)
!733 = !DILocation(line: 294, column: 29, scope: !604)
!734 = !DILocation(line: 294, column: 21, scope: !604)
!735 = !DILocation(line: 294, column: 35, scope: !604, atomGroup: 20, atomRank: 2)
!736 = !DILocation(line: 295, column: 5, scope: !604)
!737 = !DILocation(line: 296, column: 49, scope: !604)
!738 = !DILocation(line: 296, column: 64, scope: !604, atomGroup: 21, atomRank: 2)
!739 = !DILocation(line: 296, column: 75, scope: !740)
!740 = distinct !DILexicalBlock(scope: !604, file: !139, line: 296, column: 5)
!741 = !DILocation(line: 296, column: 81, scope: !740, atomGroup: 160, atomRank: 1)
!742 = !DILocation(line: 296, column: 5, scope: !604, atomGroup: 161, atomRank: 1)
!743 = !DILocation(line: 298, column: 16, scope: !744)
!744 = distinct !DILexicalBlock(scope: !745, file: !139, line: 298, column: 13)
!745 = distinct !DILexicalBlock(scope: !740, file: !139, line: 296, column: 104)
!746 = !DILocation(line: 298, column: 13, scope: !744)
!747 = !DILocation(line: 298, column: 22, scope: !744, atomGroup: 25, atomRank: 2)
!748 = !DILocation(line: 298, column: 22, scope: !744, atomGroup: 25, atomRank: 1)
!749 = !DILocation(line: 301, column: 20, scope: !745)
!750 = !DILocation(line: 301, column: 24, scope: !745, atomGroup: 27, atomRank: 2)
!751 = !DILocation(line: 301, column: 15, scope: !745, atomGroup: 27, atomRank: 1)
!752 = distinct !DIAssignID()
!753 = !DILocation(line: 303, column: 24, scope: !745)
!754 = !DILocation(line: 303, column: 24, scope: !745, atomGroup: 29, atomRank: 2)
!755 = !DILocation(line: 303, column: 15, scope: !745, atomGroup: 29, atomRank: 1)
!756 = distinct !DIAssignID()
!757 = !DILocation(line: 304, column: 24, scope: !745)
!758 = !DILocation(line: 304, column: 24, scope: !745, atomGroup: 30, atomRank: 2)
!759 = !DILocation(line: 304, column: 15, scope: !745, atomGroup: 30, atomRank: 1)
!760 = distinct !DIAssignID()
!761 = !DILocation(line: 305, column: 15, scope: !745, atomGroup: 31, atomRank: 1)
!762 = distinct !DIAssignID()
!763 = !DILocation(line: 306, column: 45, scope: !764)
!764 = distinct !DILexicalBlock(scope: !745, file: !139, line: 306, column: 13)
!765 = !DILocation(line: 306, column: 67, scope: !764)
!766 = !DILocation(line: 306, column: 13, scope: !764)
!767 = !DILocation(line: 306, column: 73, scope: !764)
!768 = !DILocation(line: 306, column: 81, scope: !764, atomGroup: 32, atomRank: 2)
!769 = !DILocation(line: 306, column: 81, scope: !764, atomGroup: 32, atomRank: 1)
!770 = !DILocation(line: 307, column: 33, scope: !771)
!771 = distinct !DILexicalBlock(scope: !764, file: !139, line: 306, column: 87)
!772 = !DILocation(line: 307, column: 17, scope: !771, atomGroup: 33, atomRank: 2)
!773 = !DILocation(line: 308, column: 47, scope: !771)
!774 = !DILocation(line: 308, column: 30, scope: !771)
!775 = !DILocation(line: 308, column: 13, scope: !771)
!776 = !DILocation(line: 309, column: 20, scope: !771, atomGroup: 34, atomRank: 1)
!777 = distinct !DIAssignID()
!778 = !DILocation(line: 310, column: 13, scope: !771)
!779 = !DILocation(line: 311, column: 27, scope: !771)
!780 = !DILocation(line: 311, column: 29, scope: !771)
!781 = !DILocation(line: 311, column: 33, scope: !771)
!782 = !DILocation(line: 311, column: 19, scope: !771)
!783 = !DILocation(line: 311, column: 19, scope: !771, atomGroup: 35, atomRank: 2)
!784 = !DILocation(line: 311, column: 19, scope: !771, atomGroup: 35, atomRank: 1)
!785 = distinct !DIAssignID()
!786 = !DILocation(line: 312, column: 27, scope: !771)
!787 = !DILocation(line: 312, column: 29, scope: !771)
!788 = !DILocation(line: 312, column: 33, scope: !771)
!789 = !DILocation(line: 312, column: 19, scope: !771)
!790 = !DILocation(line: 312, column: 19, scope: !771, atomGroup: 36, atomRank: 2)
!791 = !DILocation(line: 312, column: 19, scope: !771, atomGroup: 36, atomRank: 1)
!792 = distinct !DIAssignID()
!793 = !DILocation(line: 313, column: 9, scope: !771)
!794 = !DILocation(line: 314, column: 9, scope: !745)
!795 = !DILocation(line: 315, column: 48, scope: !745)
!796 = !DILocation(line: 315, column: 44, scope: !745)
!797 = !DILocation(line: 315, column: 9, scope: !745)
!798 = !DILocation(line: 316, column: 16, scope: !745)
!799 = !DILocation(line: 316, column: 29, scope: !745)
!800 = !DILocation(line: 316, column: 24, scope: !745)
!801 = !DILocation(line: 316, column: 43, scope: !745)
!802 = !DILocation(line: 316, column: 35, scope: !745, atomGroup: 37, atomRank: 2)
!803 = !DILocation(line: 317, column: 16, scope: !745)
!804 = !DILocation(line: 317, column: 21, scope: !745)
!805 = !DILocation(line: 317, column: 32, scope: !745, atomGroup: 38, atomRank: 2)
!806 = !DILocation(line: 318, column: 9, scope: !745, atomGroup: 157, atomRank: 1)
!807 = !DILocation(line: 319, column: 29, scope: !808)
!808 = distinct !DILexicalBlock(scope: !809, file: !139, line: 318, column: 33)
!809 = distinct !DILexicalBlock(scope: !745, file: !139, line: 318, column: 9)
!810 = !DILocation(line: 319, column: 19, scope: !808)
!811 = !DILocation(line: 319, column: 38, scope: !808)
!812 = !DILocation(line: 319, column: 40, scope: !808, atomGroup: 42, atomRank: 2)
!813 = !DILocation(line: 319, column: 17, scope: !808, atomGroup: 42, atomRank: 1)
!814 = distinct !DIAssignID()
!815 = !DILocation(line: 320, column: 29, scope: !808)
!816 = !DILocation(line: 320, column: 19, scope: !808)
!817 = !DILocation(line: 320, column: 38, scope: !808)
!818 = !DILocation(line: 320, column: 45, scope: !808)
!819 = !DILocation(line: 320, column: 40, scope: !808, atomGroup: 43, atomRank: 2)
!820 = !DILocation(line: 320, column: 17, scope: !808, atomGroup: 43, atomRank: 1)
!821 = distinct !DIAssignID()
!822 = !DILocation(line: 321, column: 29, scope: !808)
!823 = !DILocation(line: 321, column: 19, scope: !808)
!824 = !DILocation(line: 321, column: 38, scope: !808)
!825 = !DILocation(line: 321, column: 40, scope: !808, atomGroup: 44, atomRank: 2)
!826 = !DILocation(line: 321, column: 17, scope: !808, atomGroup: 44, atomRank: 1)
!827 = distinct !DIAssignID()
!828 = !DILocation(line: 322, column: 17, scope: !808, atomGroup: 45, atomRank: 1)
!829 = distinct !DIAssignID()
!830 = !DILocation(line: 323, column: 19, scope: !831, atomGroup: 46, atomRank: 2)
!831 = distinct !DILexicalBlock(scope: !808, file: !139, line: 323, column: 17)
!832 = !DILocation(line: 323, column: 19, scope: !831, atomGroup: 46, atomRank: 1)
!833 = !DILocation(line: 324, column: 27, scope: !834)
!834 = distinct !DILexicalBlock(scope: !831, file: !139, line: 323, column: 25)
!835 = !DILocation(line: 324, column: 21, scope: !834, atomGroup: 47, atomRank: 2)
!836 = !DILocation(line: 324, column: 21, scope: !834, atomGroup: 47, atomRank: 1)
!837 = distinct !DIAssignID()
!838 = !DILocation(line: 325, column: 13, scope: !834)
!839 = !DILocation(line: 326, column: 13, scope: !808)
!840 = !DILocation(line: 327, column: 34, scope: !808)
!841 = !DILocation(line: 327, column: 13, scope: !808)
!842 = !DILocation(line: 328, column: 24, scope: !843)
!843 = distinct !DILexicalBlock(scope: !808, file: !139, line: 328, column: 17)
!844 = !DILocation(line: 328, column: 26, scope: !843, atomGroup: 48, atomRank: 2)
!845 = !DILocation(line: 328, column: 26, scope: !843, atomGroup: 48, atomRank: 1)
!846 = !DILocation(line: 332, column: 24, scope: !847)
!847 = distinct !DILexicalBlock(scope: !808, file: !139, line: 332, column: 17)
!848 = !DILocation(line: 332, column: 26, scope: !847, atomGroup: 51, atomRank: 2)
!849 = !DILocation(line: 332, column: 26, scope: !847, atomGroup: 51, atomRank: 1)
!850 = !DILocation(line: 336, column: 24, scope: !851)
!851 = distinct !DILexicalBlock(scope: !808, file: !139, line: 336, column: 17)
!852 = !DILocation(line: 336, column: 26, scope: !851, atomGroup: 54, atomRank: 2)
!853 = !DILocation(line: 336, column: 26, scope: !851, atomGroup: 54, atomRank: 1)
!854 = !DILocation(line: 340, column: 25, scope: !808)
!855 = !DILocation(line: 340, column: 39, scope: !808)
!856 = !DILocation(line: 340, column: 36, scope: !808)
!857 = !DILocation(line: 340, column: 53, scope: !808)
!858 = !DILocation(line: 340, column: 50, scope: !808)
!859 = !DILocation(line: 340, column: 33, scope: !808)
!860 = !DILocation(line: 340, column: 32, scope: !808)
!861 = !DILocation(line: 340, column: 91, scope: !808)
!862 = !DILocation(line: 340, column: 79, scope: !808)
!863 = !DILocation(line: 340, column: 77, scope: !808)
!864 = !DILocation(line: 340, column: 13, scope: !808)
!865 = !DILocation(line: 341, column: 69, scope: !808)
!866 = !DILocation(line: 341, column: 23, scope: !808, atomGroup: 57, atomRank: 2)
!867 = !DILocation(line: 341, column: 13, scope: !808)
!868 = !DILocation(line: 342, column: 19, scope: !869, atomGroup: 58, atomRank: 2)
!869 = distinct !DILexicalBlock(scope: !808, file: !139, line: 342, column: 17)
!870 = !DILocation(line: 342, column: 19, scope: !869, atomGroup: 58, atomRank: 1)
!871 = !DILocation(line: 0, scope: !808)
!872 = !DILocation(line: 318, column: 29, scope: !809, atomGroup: 60, atomRank: 2)
!873 = !DILocation(line: 318, column: 23, scope: !809, atomGroup: 40, atomRank: 1)
!874 = !DILocation(line: 318, column: 9, scope: !745, atomGroup: 41, atomRank: 1)
!875 = distinct !{!875, !876, !877}
!876 = !DILocation(line: 318, column: 9, scope: !745)
!877 = !DILocation(line: 345, column: 9, scope: !745)
!878 = !DILocation(line: 349, column: 21, scope: !745)
!879 = !DILocation(line: 349, column: 32, scope: !745)
!880 = !DILocation(line: 349, column: 43, scope: !745)
!881 = !DILocation(line: 349, column: 54, scope: !745)
!882 = !DILocation(line: 350, column: 27, scope: !745)
!883 = !DILocation(line: 350, column: 33, scope: !745)
!884 = !DILocation(line: 351, column: 33, scope: !745)
!885 = !DILocation(line: 352, column: 33, scope: !745)
!886 = !DILocation(line: 354, column: 27, scope: !887)
!887 = distinct !DILexicalBlock(scope: !888, file: !139, line: 353, column: 33)
!888 = distinct !DILexicalBlock(scope: !745, file: !139, line: 353, column: 9)
!889 = !DILocation(line: 354, column: 35, scope: !887, atomGroup: 71, atomRank: 4)
!890 = !DILocation(line: 354, column: 21, scope: !887, atomGroup: 71, atomRank: 3)
!891 = !DILocation(line: 354, column: 21, scope: !887, atomGroup: 71, atomRank: 2)
!892 = !DILocation(line: 354, column: 35, scope: !887, atomGroup: 180, atomRank: 4)
!893 = !DILocation(line: 354, column: 21, scope: !887, atomGroup: 180, atomRank: 3)
!894 = !DILocation(line: 354, column: 21, scope: !887, atomGroup: 180, atomRank: 2)
!895 = !DILocation(line: 354, column: 35, scope: !887, atomGroup: 184, atomRank: 4)
!896 = !DILocation(line: 354, column: 21, scope: !887, atomGroup: 184, atomRank: 3)
!897 = !DILocation(line: 354, column: 21, scope: !887, atomGroup: 184, atomRank: 2)
!898 = !DILocation(line: 354, column: 35, scope: !887, atomGroup: 188, atomRank: 4)
!899 = !DILocation(line: 354, column: 21, scope: !887, atomGroup: 188, atomRank: 3)
!900 = !DILocation(line: 354, column: 21, scope: !887, atomGroup: 188, atomRank: 2)
!901 = !DILocation(line: 349, column: 23, scope: !745)
!902 = !DILocation(line: 349, column: 34, scope: !745)
!903 = !DILocation(line: 349, column: 45, scope: !745)
!904 = !DILocation(line: 349, column: 57, scope: !745, atomGroup: 64, atomRank: 2)
!905 = !DILocation(line: 350, column: 35, scope: !745, atomGroup: 65, atomRank: 4)
!906 = !DILocation(line: 350, column: 18, scope: !745, atomGroup: 65, atomRank: 3)
!907 = !DILocation(line: 350, column: 18, scope: !745, atomGroup: 65, atomRank: 2)
!908 = !DILocation(line: 351, column: 35, scope: !745, atomGroup: 66, atomRank: 4)
!909 = !DILocation(line: 351, column: 18, scope: !745, atomGroup: 66, atomRank: 3)
!910 = !DILocation(line: 351, column: 18, scope: !745, atomGroup: 66, atomRank: 2)
!911 = !DILocation(line: 352, column: 35, scope: !745, atomGroup: 67, atomRank: 4)
!912 = !DILocation(line: 352, column: 18, scope: !745, atomGroup: 67, atomRank: 3)
!913 = !DILocation(line: 352, column: 18, scope: !745, atomGroup: 67, atomRank: 2)
!914 = !DILocation(line: 356, column: 34, scope: !915)
!915 = distinct !DILexicalBlock(scope: !745, file: !139, line: 356, column: 13)
!916 = !DILocalVariable(name: "f", arg: 1, scope: !917, file: !139, line: 215, type: !920)
!917 = distinct !DISubprogram(name: "EftAura_FlameFlagInl", scope: !139, file: !139, line: 215, type: !918, scopeLine: 215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !921, keyInstructions: true)
!918 = !DISubroutineType(types: !919)
!919 = !{!9, !920, !256}
!920 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!921 = !{!916, !922}
!922 = !DILocalVariable(name: "bit", arg: 2, scope: !917, file: !139, line: 215, type: !256)
!923 = !DILocation(line: 0, scope: !917, inlinedAt: !924)
!924 = distinct !DILocation(line: 356, column: 13, scope: !915)
!925 = !DILocation(line: 216, column: 12, scope: !926, inlinedAt: !924)
!926 = distinct !DILexicalBlock(scope: !917, file: !139, line: 216, column: 9)
!927 = !DILocation(line: 356, column: 13, scope: !915, atomGroup: 74, atomRank: 2)
!928 = !DILocation(line: 356, column: 13, scope: !915, atomGroup: 74, atomRank: 1)
!929 = !DILocation(line: 359, column: 46, scope: !745, atomGroup: 76, atomRank: 2)
!930 = !DILocation(line: 360, column: 46, scope: !745, atomGroup: 77, atomRank: 2)
!931 = !DILocation(line: 360, column: 16, scope: !745, atomGroup: 77, atomRank: 1)
!932 = !DILocation(line: 361, column: 17, scope: !933, atomGroup: 78, atomRank: 2)
!933 = distinct !DILexicalBlock(scope: !745, file: !139, line: 361, column: 13)
!934 = !DILocation(line: 361, column: 17, scope: !933, atomGroup: 78, atomRank: 1)
!935 = !DILocation(line: 364, column: 14, scope: !745)
!936 = !DILocation(line: 364, column: 19, scope: !745, atomGroup: 80, atomRank: 1)
!937 = !DILocation(line: 365, column: 18, scope: !745, atomGroup: 81, atomRank: 1)
!938 = !DILocation(line: 366, column: 14, scope: !745)
!939 = !DILocation(line: 366, column: 19, scope: !745, atomGroup: 82, atomRank: 1)
!940 = !DILocation(line: 367, column: 14, scope: !745)
!941 = !DILocation(line: 367, column: 19, scope: !745, atomGroup: 83, atomRank: 1)
!942 = !DILocation(line: 368, column: 14, scope: !745)
!943 = !DILocation(line: 368, column: 19, scope: !745, atomGroup: 84, atomRank: 1)
!944 = !DILocation(line: 369, column: 14, scope: !745)
!945 = !DILocation(line: 369, column: 19, scope: !745, atomGroup: 85, atomRank: 1)
!946 = !DILocation(line: 370, column: 14, scope: !745)
!947 = !DILocation(line: 370, column: 19, scope: !745, atomGroup: 86, atomRank: 1)
!948 = !DILocation(line: 371, column: 14, scope: !745)
!949 = !DILocation(line: 371, column: 21, scope: !745, atomGroup: 87, atomRank: 1)
!950 = !DILocation(line: 372, column: 19, scope: !745)
!951 = !DILocation(line: 372, column: 21, scope: !745, atomGroup: 88, atomRank: 1)
!952 = !DILocation(line: 373, column: 19, scope: !745)
!953 = !DILocation(line: 373, column: 21, scope: !745, atomGroup: 89, atomRank: 1)
!954 = !DILocation(line: 374, column: 19, scope: !745)
!955 = !DILocation(line: 374, column: 21, scope: !745, atomGroup: 90, atomRank: 1)
!956 = !DILocation(line: 375, column: 29, scope: !745, atomGroup: 91, atomRank: 2)
!957 = !DILocation(line: 375, column: 19, scope: !745)
!958 = !DILocation(line: 375, column: 21, scope: !745, atomGroup: 91, atomRank: 1)
!959 = !DILocation(line: 376, column: 9, scope: !745)
!960 = !DILocation(line: 376, column: 21, scope: !745, atomGroup: 92, atomRank: 1)
!961 = !DILocation(line: 377, column: 19, scope: !745)
!962 = !DILocation(line: 377, column: 21, scope: !745, atomGroup: 93, atomRank: 1)
!963 = !DILocation(line: 378, column: 19, scope: !745)
!964 = !DILocation(line: 378, column: 21, scope: !745, atomGroup: 94, atomRank: 1)
!965 = !DILocation(line: 379, column: 19, scope: !745)
!966 = !DILocation(line: 379, column: 21, scope: !745, atomGroup: 95, atomRank: 1)
!967 = !DILocation(line: 380, column: 29, scope: !745, atomGroup: 96, atomRank: 2)
!968 = !DILocation(line: 380, column: 19, scope: !745)
!969 = !DILocation(line: 380, column: 21, scope: !745, atomGroup: 96, atomRank: 1)
!970 = !DILocation(line: 381, column: 9, scope: !745)
!971 = !DILocation(line: 381, column: 21, scope: !745, atomGroup: 97, atomRank: 1)
!972 = !DILocation(line: 382, column: 19, scope: !745)
!973 = !DILocation(line: 382, column: 21, scope: !745, atomGroup: 98, atomRank: 1)
!974 = !DILocation(line: 383, column: 19, scope: !745)
!975 = !DILocation(line: 383, column: 21, scope: !745, atomGroup: 99, atomRank: 1)
!976 = !DILocation(line: 384, column: 19, scope: !745)
!977 = !DILocation(line: 384, column: 21, scope: !745, atomGroup: 100, atomRank: 1)
!978 = !DILocation(line: 385, column: 29, scope: !745, atomGroup: 101, atomRank: 2)
!979 = !DILocation(line: 385, column: 19, scope: !745)
!980 = !DILocation(line: 385, column: 21, scope: !745, atomGroup: 101, atomRank: 1)
!981 = !DILocation(line: 386, column: 9, scope: !745)
!982 = !DILocation(line: 386, column: 21, scope: !745, atomGroup: 102, atomRank: 1)
!983 = !DILocation(line: 387, column: 19, scope: !745)
!984 = !DILocation(line: 387, column: 21, scope: !745, atomGroup: 103, atomRank: 1)
!985 = !DILocation(line: 388, column: 19, scope: !745)
!986 = !DILocation(line: 388, column: 21, scope: !745, atomGroup: 104, atomRank: 1)
!987 = !DILocation(line: 389, column: 19, scope: !745)
!988 = !DILocation(line: 389, column: 21, scope: !745, atomGroup: 105, atomRank: 1)
!989 = !DILocation(line: 390, column: 29, scope: !745, atomGroup: 106, atomRank: 2)
!990 = !DILocation(line: 390, column: 19, scope: !745)
!991 = !DILocation(line: 390, column: 21, scope: !745, atomGroup: 106, atomRank: 1)
!992 = !DILocation(line: 391, column: 29, scope: !745, atomGroup: 107, atomRank: 2)
!993 = !DILocation(line: 391, column: 19, scope: !745)
!994 = !DILocation(line: 391, column: 21, scope: !745, atomGroup: 107, atomRank: 1)
!995 = !DILocation(line: 392, column: 29, scope: !745, atomGroup: 108, atomRank: 2)
!996 = !DILocation(line: 392, column: 19, scope: !745)
!997 = !DILocation(line: 392, column: 21, scope: !745, atomGroup: 108, atomRank: 1)
!998 = !DILocation(line: 393, column: 29, scope: !745, atomGroup: 109, atomRank: 2)
!999 = !DILocation(line: 393, column: 19, scope: !745)
!1000 = !DILocation(line: 393, column: 21, scope: !745, atomGroup: 109, atomRank: 1)
!1001 = !DILocation(line: 394, column: 29, scope: !745, atomGroup: 110, atomRank: 2)
!1002 = !DILocation(line: 394, column: 19, scope: !745)
!1003 = !DILocation(line: 394, column: 21, scope: !745, atomGroup: 110, atomRank: 1)
!1004 = !DILocation(line: 395, column: 29, scope: !745, atomGroup: 111, atomRank: 2)
!1005 = !DILocation(line: 395, column: 19, scope: !745)
!1006 = !DILocation(line: 395, column: 21, scope: !745, atomGroup: 111, atomRank: 1)
!1007 = !DILocation(line: 396, column: 29, scope: !745, atomGroup: 112, atomRank: 2)
!1008 = !DILocation(line: 396, column: 19, scope: !745)
!1009 = !DILocation(line: 396, column: 21, scope: !745, atomGroup: 112, atomRank: 1)
!1010 = !DILocation(line: 397, column: 29, scope: !745, atomGroup: 113, atomRank: 2)
!1011 = !DILocation(line: 397, column: 19, scope: !745)
!1012 = !DILocation(line: 397, column: 21, scope: !745, atomGroup: 113, atomRank: 1)
!1013 = !DILocation(line: 398, column: 29, scope: !745, atomGroup: 114, atomRank: 2)
!1014 = !DILocation(line: 398, column: 19, scope: !745)
!1015 = !DILocation(line: 398, column: 21, scope: !745, atomGroup: 114, atomRank: 1)
!1016 = !DILocation(line: 399, column: 30, scope: !745)
!1017 = !DILocation(line: 399, column: 19, scope: !745)
!1018 = !DILocation(line: 399, column: 21, scope: !745)
!1019 = !DILocation(line: 399, column: 21, scope: !745, atomGroup: 115, atomRank: 2)
!1020 = !DILocation(line: 399, column: 21, scope: !745, atomGroup: 115, atomRank: 1)
!1021 = !DILocation(line: 400, column: 30, scope: !745)
!1022 = !DILocation(line: 400, column: 21, scope: !745)
!1023 = !DILocation(line: 400, column: 21, scope: !745, atomGroup: 116, atomRank: 2)
!1024 = !DILocation(line: 400, column: 21, scope: !745, atomGroup: 116, atomRank: 1)
!1025 = !DILocation(line: 401, column: 30, scope: !745)
!1026 = !DILocation(line: 401, column: 21, scope: !745)
!1027 = !DILocation(line: 401, column: 21, scope: !745, atomGroup: 117, atomRank: 2)
!1028 = !DILocation(line: 402, column: 21, scope: !745, atomGroup: 118, atomRank: 2)
!1029 = !DILocation(line: 402, column: 21, scope: !745, atomGroup: 118, atomRank: 1)
!1030 = !DILocation(line: 403, column: 30, scope: !745)
!1031 = !DILocation(line: 403, column: 19, scope: !745)
!1032 = !DILocation(line: 403, column: 21, scope: !745)
!1033 = !DILocation(line: 403, column: 21, scope: !745, atomGroup: 119, atomRank: 2)
!1034 = !DILocation(line: 403, column: 21, scope: !745, atomGroup: 119, atomRank: 1)
!1035 = !DILocation(line: 404, column: 30, scope: !745)
!1036 = !DILocation(line: 404, column: 21, scope: !745)
!1037 = !DILocation(line: 404, column: 21, scope: !745, atomGroup: 120, atomRank: 2)
!1038 = !DILocation(line: 404, column: 21, scope: !745, atomGroup: 120, atomRank: 1)
!1039 = !DILocation(line: 405, column: 30, scope: !745)
!1040 = !DILocation(line: 405, column: 21, scope: !745)
!1041 = !DILocation(line: 405, column: 21, scope: !745, atomGroup: 121, atomRank: 2)
!1042 = !DILocation(line: 406, column: 21, scope: !745, atomGroup: 122, atomRank: 2)
!1043 = !DILocation(line: 406, column: 21, scope: !745, atomGroup: 122, atomRank: 1)
!1044 = !DILocation(line: 407, column: 30, scope: !745)
!1045 = !DILocation(line: 407, column: 19, scope: !745)
!1046 = !DILocation(line: 407, column: 21, scope: !745)
!1047 = !DILocation(line: 407, column: 21, scope: !745, atomGroup: 123, atomRank: 2)
!1048 = !DILocation(line: 407, column: 21, scope: !745, atomGroup: 123, atomRank: 1)
!1049 = !DILocation(line: 408, column: 30, scope: !745)
!1050 = !DILocation(line: 408, column: 21, scope: !745)
!1051 = !DILocation(line: 408, column: 21, scope: !745, atomGroup: 124, atomRank: 2)
!1052 = !DILocation(line: 408, column: 21, scope: !745, atomGroup: 124, atomRank: 1)
!1053 = !DILocation(line: 409, column: 30, scope: !745)
!1054 = !DILocation(line: 409, column: 21, scope: !745)
!1055 = !DILocation(line: 409, column: 21, scope: !745, atomGroup: 125, atomRank: 2)
!1056 = !DILocation(line: 410, column: 21, scope: !745, atomGroup: 126, atomRank: 2)
!1057 = !DILocation(line: 410, column: 21, scope: !745, atomGroup: 126, atomRank: 1)
!1058 = !DILocation(line: 411, column: 30, scope: !745)
!1059 = !DILocation(line: 411, column: 19, scope: !745)
!1060 = !DILocation(line: 411, column: 21, scope: !745)
!1061 = !DILocation(line: 411, column: 21, scope: !745, atomGroup: 127, atomRank: 2)
!1062 = !DILocation(line: 411, column: 21, scope: !745, atomGroup: 127, atomRank: 1)
!1063 = !DILocation(line: 412, column: 30, scope: !745)
!1064 = !DILocation(line: 412, column: 21, scope: !745)
!1065 = !DILocation(line: 412, column: 21, scope: !745, atomGroup: 128, atomRank: 2)
!1066 = !DILocation(line: 412, column: 21, scope: !745, atomGroup: 128, atomRank: 1)
!1067 = !DILocation(line: 413, column: 30, scope: !745)
!1068 = !DILocation(line: 413, column: 21, scope: !745)
!1069 = !DILocation(line: 413, column: 21, scope: !745, atomGroup: 129, atomRank: 2)
!1070 = !DILocation(line: 414, column: 21, scope: !745, atomGroup: 130, atomRank: 2)
!1071 = !DILocation(line: 414, column: 21, scope: !745, atomGroup: 130, atomRank: 1)
!1072 = !DILocation(line: 0, scope: !917, inlinedAt: !1073)
!1073 = distinct !DILocation(line: 415, column: 13, scope: !1074)
!1074 = distinct !DILexicalBlock(scope: !745, file: !139, line: 415, column: 13)
!1075 = !DILocation(line: 216, column: 12, scope: !926, inlinedAt: !1073)
!1076 = !DILocation(line: 415, column: 13, scope: !1074, atomGroup: 131, atomRank: 2)
!1077 = !DILocation(line: 415, column: 13, scope: !1074, atomGroup: 131, atomRank: 1)
!1078 = !DILocation(line: 416, column: 44, scope: !1079, atomGroup: 132, atomRank: 2)
!1079 = distinct !DILexicalBlock(scope: !1074, file: !139, line: 415, column: 45)
!1080 = !DILocation(line: 417, column: 9, scope: !1079)
!1081 = !DILocalVariable(name: "aura", arg: 1, scope: !1082, file: !139, line: 222, type: !607)
!1082 = distinct !DISubprogram(name: "EftAura_WorkFlagInl", scope: !139, file: !139, line: 222, type: !1083, scopeLine: 222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1085, keyInstructions: true)
!1083 = !DISubroutineType(types: !1084)
!1084 = !{!9, !607, !256}
!1085 = !{!1081, !1086}
!1086 = !DILocalVariable(name: "bit", arg: 2, scope: !1082, file: !139, line: 222, type: !256)
!1087 = !DILocation(line: 0, scope: !1082, inlinedAt: !1088)
!1088 = distinct !DILocation(line: 417, column: 20, scope: !1089)
!1089 = distinct !DILexicalBlock(scope: !1074, file: !139, line: 417, column: 20)
!1090 = !DILocation(line: 223, column: 15, scope: !1091, inlinedAt: !1088)
!1091 = distinct !DILexicalBlock(scope: !1082, file: !139, line: 223, column: 9)
!1092 = !DILocation(line: 417, column: 20, scope: !1089, atomGroup: 133, atomRank: 2)
!1093 = !DILocation(line: 417, column: 20, scope: !1089, atomGroup: 133, atomRank: 1)
!1094 = !DILocation(line: 418, column: 38, scope: !1095)
!1095 = distinct !DILexicalBlock(scope: !1089, file: !139, line: 417, column: 53)
!1096 = !DILocation(line: 418, column: 35, scope: !1095)
!1097 = !DILocation(line: 418, column: 25, scope: !1095)
!1098 = !DILocation(line: 418, column: 25, scope: !1095, atomGroup: 134, atomRank: 2)
!1099 = !DILocation(line: 419, column: 9, scope: !1095)
!1100 = !DILocation(line: 420, column: 25, scope: !1101, atomGroup: 135, atomRank: 2)
!1101 = distinct !DILexicalBlock(scope: !1089, file: !139, line: 419, column: 16)
!1102 = !DILocation(line: 0, scope: !1074)
!1103 = !DILocation(line: 422, column: 13, scope: !1104)
!1104 = distinct !DILexicalBlock(scope: !745, file: !139, line: 422, column: 13)
!1105 = !DILocation(line: 422, column: 13, scope: !1104, atomGroup: 136, atomRank: 2)
!1106 = !DILocation(line: 422, column: 13, scope: !1104, atomGroup: 136, atomRank: 1)
!1107 = !DILocalVariable(name: "p", arg: 1, scope: !1108, file: !139, line: 230, type: !1111)
!1108 = distinct !DISubprogram(name: "EftAura_OtAdd", scope: !139, file: !139, line: 230, type: !1109, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1112, keyInstructions: true)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{null, !1111, !9, !9}
!1111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !265, size: 64)
!1112 = !{!1107, !1113, !1114, !1115}
!1113 = !DILocalVariable(name: "z", arg: 2, scope: !1108, file: !139, line: 230, type: !9)
!1114 = !DILocalVariable(name: "layer", arg: 3, scope: !1108, file: !139, line: 230, type: !9)
!1115 = !DILocalVariable(name: "e", scope: !1108, file: !139, line: 231, type: !1116)
!1116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1117, size: 32)
!1117 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !266, line: 30, baseType: !1118)
!1118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !266, line: 27, size: 64, elements: !1119)
!1119 = !{!1120, !1121}
!1120 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1118, file: !266, line: 28, baseType: !264, size: 32)
!1121 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1118, file: !266, line: 29, baseType: !264, size: 32, offset: 32)
!1122 = !DILocation(line: 0, scope: !1108, inlinedAt: !1123)
!1123 = distinct !DILocation(line: 423, column: 13, scope: !1124)
!1124 = distinct !DILexicalBlock(scope: !1104, file: !139, line: 422, column: 39)
!1125 = !DILocation(line: 236, column: 11, scope: !1126, inlinedAt: !1123, atomGroup: 3, atomRank: 2)
!1126 = distinct !DILexicalBlock(scope: !1108, file: !139, line: 236, column: 9)
!1127 = !DILocation(line: 236, column: 11, scope: !1126, inlinedAt: !1123, atomGroup: 3, atomRank: 1)
!1128 = !DILocation(line: 237, column: 14, scope: !1129, inlinedAt: !1123)
!1129 = distinct !DILexicalBlock(scope: !1126, file: !139, line: 236, column: 16)
!1130 = !DILocation(line: 238, column: 5, scope: !1129, inlinedAt: !1123)
!1131 = !DILocation(line: 238, column: 18, scope: !1132, inlinedAt: !1123, atomGroup: 5, atomRank: 2)
!1132 = distinct !DILexicalBlock(scope: !1126, file: !139, line: 238, column: 16)
!1133 = !DILocation(line: 0, scope: !1132, inlinedAt: !1123)
!1134 = !DILocation(line: 238, column: 18, scope: !1132, inlinedAt: !1123, atomGroup: 5, atomRank: 1)
!1135 = !DILocation(line: 239, column: 14, scope: !1136, inlinedAt: !1123)
!1136 = distinct !DILexicalBlock(scope: !1132, file: !139, line: 238, column: 29)
!1137 = !DILocation(line: 240, column: 5, scope: !1136, inlinedAt: !1123)
!1138 = !DILocation(line: 241, column: 14, scope: !1139, inlinedAt: !1123)
!1139 = distinct !DILexicalBlock(scope: !1132, file: !139, line: 240, column: 12)
!1140 = !DILocation(line: 243, column: 8, scope: !1108, inlinedAt: !1123)
!1141 = !DILocation(line: 243, column: 14, scope: !1108, inlinedAt: !1123)
!1142 = !DILocation(line: 243, column: 19, scope: !1108, inlinedAt: !1123, atomGroup: 8, atomRank: 1)
!1143 = !DILocation(line: 244, column: 13, scope: !1108, inlinedAt: !1123, atomGroup: 9, atomRank: 1)
!1144 = !DILocation(line: 424, column: 9, scope: !1124)
!1145 = !DILocation(line: 425, column: 64, scope: !1146)
!1146 = distinct !DILexicalBlock(scope: !1104, file: !139, line: 424, column: 16)
!1147 = !DILocation(line: 425, column: 61, scope: !1146)
!1148 = !DILocation(line: 0, scope: !1108, inlinedAt: !1149)
!1149 = distinct !DILocation(line: 425, column: 13, scope: !1146)
!1150 = !DILocation(line: 236, column: 11, scope: !1126, inlinedAt: !1149, atomGroup: 3, atomRank: 2)
!1151 = !DILocation(line: 236, column: 11, scope: !1126, inlinedAt: !1149, atomGroup: 3, atomRank: 1)
!1152 = !DILocation(line: 237, column: 14, scope: !1129, inlinedAt: !1149)
!1153 = !DILocation(line: 238, column: 5, scope: !1129, inlinedAt: !1149)
!1154 = !DILocation(line: 238, column: 18, scope: !1132, inlinedAt: !1149, atomGroup: 5, atomRank: 2)
!1155 = !DILocation(line: 0, scope: !1132, inlinedAt: !1149)
!1156 = !DILocation(line: 238, column: 18, scope: !1132, inlinedAt: !1149, atomGroup: 5, atomRank: 1)
!1157 = !DILocation(line: 239, column: 14, scope: !1136, inlinedAt: !1149)
!1158 = !DILocation(line: 240, column: 5, scope: !1136, inlinedAt: !1149)
!1159 = !DILocation(line: 241, column: 14, scope: !1139, inlinedAt: !1149)
!1160 = !DILocation(line: 233, column: 15, scope: !1161, inlinedAt: !1149, atomGroup: 1, atomRank: 2)
!1161 = distinct !DILexicalBlock(scope: !1108, file: !139, line: 233, column: 9)
!1162 = !DILocation(line: 233, column: 15, scope: !1161, inlinedAt: !1149, atomGroup: 1, atomRank: 1)
!1163 = !DILocation(line: 0, scope: !1126, inlinedAt: !1149)
!1164 = !DILocation(line: 243, column: 8, scope: !1108, inlinedAt: !1149)
!1165 = !DILocation(line: 243, column: 14, scope: !1108, inlinedAt: !1149)
!1166 = !DILocation(line: 243, column: 19, scope: !1108, inlinedAt: !1149, atomGroup: 8, atomRank: 1)
!1167 = !DILocation(line: 244, column: 13, scope: !1108, inlinedAt: !1149, atomGroup: 9, atomRank: 1)
!1168 = !DILocation(line: 296, column: 98, scope: !740, atomGroup: 137, atomRank: 2)
!1169 = !DILocation(line: 296, column: 81, scope: !740, atomGroup: 22, atomRank: 1)
!1170 = !DILocation(line: 296, column: 5, scope: !604, atomGroup: 23, atomRank: 1)
!1171 = distinct !{!1171, !1172, !1173}
!1172 = !DILocation(line: 296, column: 5, scope: !604)
!1173 = !DILocation(line: 427, column: 5, scope: !604)
!1174 = !DILocation(line: 428, column: 5, scope: !604)
!1175 = !DILocation(line: 429, column: 1, scope: !604)
!1176 = !DILocation(line: 429, column: 1, scope: !604, atomGroup: 139, atomRank: 1)
!1177 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !139, file: !139, line: 141, type: !1178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1178 = !DISubroutineType(types: !1179)
!1179 = !{null, !9, !9, !485}
!1180 = !DISubprogram(name: "Dbg_ProfMark", scope: !139, file: !139, line: 126, type: !1181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1181 = !DISubroutineType(types: !1182)
!1182 = !{null, !1183}
!1183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1184 = !DISubprogram(name: "Vec3_Dot", scope: !139, file: !139, line: 102, type: !1185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1185 = !DISubroutineType(types: !1186)
!1186 = !{!32, !485, !485}
!1187 = !DISubprogram(name: "Vec3_Normalize", scope: !139, file: !139, line: 104, type: !1188, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1188 = !DISubroutineType(types: !1189)
!1189 = !{null, !485, !485}
!1190 = !DISubprogram(name: "EftAura_BuildFlameMtx", scope: !17, file: !17, line: 353, type: !1191, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1191 = !DISubroutineType(types: !1192)
!1192 = !{null, !1193, !485, !485}
!1193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !613, size: 64)
!1194 = !DISubprogram(name: "Mtx_MulVec4", scope: !139, file: !139, line: 107, type: !1195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1195 = !DISubroutineType(types: !1196)
!1196 = !{null, !485, !1193, !485}
!1197 = !DISubprogram(name: "Vu0Cur_ProjectPoint", scope: !139, file: !139, line: 114, type: !1198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1198 = !DISubroutineType(types: !1199)
!1199 = !{!9, !1200, !485}
!1200 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !633, size: 64)
!1201 = !DISubprogram(name: "Vec4_Scale", scope: !139, file: !139, line: 100, type: !1202, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1202 = !DISubroutineType(types: !1203)
!1203 = !{null, !485, !485, !32}
!1204 = !DISubprogram(name: "BtlScene_IsStageFlagOn", scope: !139, file: !139, line: 134, type: !1205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1205 = !DISubroutineType(types: !1206)
!1206 = !{!9}
!1207 = !DISubprogram(name: "Dbg_ProfColor", scope: !139, file: !139, line: 127, type: !1208, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1208 = !DISubroutineType(types: !1209)
!1209 = !{null, !1183, !256}
!1210 = distinct !DISubprogram(name: "EftAura_UpdateTextures", scope: !139, file: !139, line: 432, type: !1211, scopeLine: 432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1213, keyInstructions: true)
!1211 = !DISubroutineType(types: !1212)
!1212 = !{null, !607}
!1213 = !{!1214, !1215, !1216, !1217, !1218}
!1214 = !DILocalVariable(name: "aura", arg: 1, scope: !1210, file: !139, line: 432, type: !607)
!1215 = !DILocalVariable(name: "set", scope: !1210, file: !139, line: 433, type: !646)
!1216 = !DILocalVariable(name: "ready", scope: !1210, file: !139, line: 434, type: !114)
!1217 = !DILocalVariable(name: "base", scope: !1210, file: !139, line: 435, type: !126)
!1218 = !DILocalVariable(name: "i", scope: !1210, file: !139, line: 436, type: !9)
!1219 = !DILocation(line: 0, scope: !1210)
!1220 = !DILocation(line: 433, column: 71, scope: !1210)
!1221 = !DILocation(line: 433, column: 93, scope: !1210, atomGroup: 1, atomRank: 2)
!1222 = !DILocation(line: 438, column: 15, scope: !1223)
!1223 = distinct !DILexicalBlock(scope: !1210, file: !139, line: 438, column: 9)
!1224 = !DILocation(line: 438, column: 21, scope: !1223)
!1225 = !DILocation(line: 438, column: 21, scope: !1223, atomGroup: 2, atomRank: 2)
!1226 = !DILocation(line: 438, column: 21, scope: !1223, atomGroup: 2, atomRank: 1)
!1227 = !DILocation(line: 439, column: 34, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1223, file: !139, line: 438, column: 29)
!1229 = !DILocation(line: 439, column: 33, scope: !1228)
!1230 = !DILocation(line: 439, column: 16, scope: !1228, atomGroup: 3, atomRank: 2)
!1231 = !DILocation(line: 440, column: 24, scope: !1228)
!1232 = !DILocation(line: 440, column: 61, scope: !1233)
!1233 = distinct !DILexicalBlock(scope: !1228, file: !139, line: 440, column: 9)
!1234 = !DILocation(line: 440, column: 36, scope: !1233, atomGroup: 192, atomRank: 1)
!1235 = !DILocation(line: 440, column: 9, scope: !1228, atomGroup: 193, atomRank: 1)
!1236 = !DILocation(line: 440, column: 24, scope: !1228, atomGroup: 4, atomRank: 2)
!1237 = !DILocation(line: 441, column: 136, scope: !1238)
!1238 = distinct !DILexicalBlock(scope: !1233, file: !139, line: 440, column: 76)
!1239 = !DILocation(line: 441, column: 135, scope: !1238)
!1240 = !DILocation(line: 441, column: 119, scope: !1238)
!1241 = !DILocation(line: 441, column: 151, scope: !1238)
!1242 = !DILocation(line: 441, column: 111, scope: !1238, atomGroup: 7, atomRank: 2)
!1243 = !DILocation(line: 441, column: 94, scope: !1238)
!1244 = !DILocation(line: 441, column: 86, scope: !1238)
!1245 = !DILocation(line: 441, column: 13, scope: !1238)
!1246 = !DILocation(line: 441, column: 104, scope: !1238, atomGroup: 7, atomRank: 1)
!1247 = !DILocation(line: 440, column: 72, scope: !1233, atomGroup: 8, atomRank: 2)
!1248 = !DILocation(line: 440, column: 44, scope: !1233)
!1249 = !DILocation(line: 440, column: 53, scope: !1233)
!1250 = !DILocation(line: 440, column: 36, scope: !1233, atomGroup: 5, atomRank: 1)
!1251 = !DILocation(line: 440, column: 9, scope: !1228, atomGroup: 6, atomRank: 1)
!1252 = distinct !{!1252, !1253, !1254}
!1253 = !DILocation(line: 440, column: 9, scope: !1228)
!1254 = !DILocation(line: 442, column: 9, scope: !1228)
!1255 = !DILocation(line: 444, column: 41, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1223, file: !139, line: 443, column: 12)
!1257 = !DILocation(line: 444, column: 24, scope: !1256, atomGroup: 10, atomRank: 2)
!1258 = !DILocation(line: 444, column: 15, scope: !1256)
!1259 = !DILocation(line: 444, column: 22, scope: !1256, atomGroup: 10, atomRank: 1)
!1260 = !DILocation(line: 445, column: 64, scope: !1256)
!1261 = !DILocation(line: 445, column: 47, scope: !1256)
!1262 = !DILocation(line: 445, column: 46, scope: !1256)
!1263 = !DILocation(line: 445, column: 30, scope: !1256)
!1264 = !DILocation(line: 445, column: 71, scope: !1256)
!1265 = !DILocation(line: 445, column: 22, scope: !1256)
!1266 = !DILocation(line: 445, column: 22, scope: !1256, atomGroup: 11, atomRank: 2)
!1267 = !DILocation(line: 445, column: 22, scope: !1256, atomGroup: 11, atomRank: 1)
!1268 = !DILocation(line: 447, column: 45, scope: !1210)
!1269 = !DILocation(line: 447, column: 14, scope: !1210)
!1270 = !DILocation(line: 448, column: 10, scope: !1271)
!1271 = distinct !DILexicalBlock(scope: !1210, file: !139, line: 448, column: 9)
!1272 = !DILocation(line: 448, column: 10, scope: !1271, atomGroup: 13, atomRank: 2)
!1273 = !DILocation(line: 448, column: 9, scope: !1271, atomGroup: 13, atomRank: 1)
!1274 = !DILocation(line: 449, column: 69, scope: !1275, atomGroup: 14, atomRank: 2)
!1275 = distinct !DILexicalBlock(scope: !1271, file: !139, line: 448, column: 18)
!1276 = !DILocation(line: 450, column: 30, scope: !1277)
!1277 = distinct !DILexicalBlock(scope: !1275, file: !139, line: 450, column: 9)
!1278 = !DILocation(line: 450, column: 23, scope: !1277, atomGroup: 194, atomRank: 1)
!1279 = !DILocation(line: 450, column: 9, scope: !1275, atomGroup: 195, atomRank: 1)
!1280 = !DILocation(line: 451, column: 50, scope: !1281)
!1281 = distinct !DILexicalBlock(scope: !1277, file: !139, line: 450, column: 42)
!1282 = !DILocation(line: 451, column: 49, scope: !1281)
!1283 = !DILocation(line: 451, column: 34, scope: !1281, atomGroup: 18, atomRank: 2)
!1284 = !DILocation(line: 451, column: 32, scope: !1281, atomGroup: 18, atomRank: 1)
!1285 = !DILocation(line: 450, column: 38, scope: !1277, atomGroup: 19, atomRank: 2)
!1286 = !DILocation(line: 450, column: 23, scope: !1277, atomGroup: 16, atomRank: 1)
!1287 = !DILocation(line: 450, column: 9, scope: !1275, atomGroup: 17, atomRank: 1)
!1288 = distinct !{!1288, !1289, !1290}
!1289 = !DILocation(line: 450, column: 9, scope: !1275)
!1290 = !DILocation(line: 452, column: 9, scope: !1275)
!1291 = !DILocation(line: 453, column: 16, scope: !1275, atomGroup: 21, atomRank: 1)
!1292 = !DILocation(line: 454, column: 5, scope: !1275)
!1293 = !DILocation(line: 455, column: 1, scope: !1210, atomGroup: 22, atomRank: 1)
!1294 = !DISubprogram(name: "EftVram_AddImage", scope: !139, file: !139, line: 120, type: !1295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1295 = !DISubroutineType(types: !1296)
!1296 = !{!126, !1297, !9, !9}
!1297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 64)
!1298 = !DISubprogram(name: "EftVram_AddClut", scope: !139, file: !139, line: 121, type: !1299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1299 = !DISubroutineType(types: !1300)
!1300 = !{!126, !1297}
!1301 = !DISubprogram(name: "EftVram_AddTex", scope: !139, file: !139, line: 119, type: !1295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1302 = distinct !DISubprogram(name: "EftAura_UpdateLightning", scope: !139, file: !139, line: 458, type: !1303, scopeLine: 458, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1305, keyInstructions: true)
!1303 = !DISubroutineType(types: !1304)
!1304 = !{null, !9}
!1305 = !{!1306, !1307}
!1306 = !DILocalVariable(name: "objId", arg: 1, scope: !1302, file: !139, line: 458, type: !9)
!1307 = !DILocalVariable(name: "flags", scope: !1302, file: !139, line: 459, type: !9)
!1308 = !DILocation(line: 0, scope: !1302)
!1309 = !DILocation(line: 459, column: 15, scope: !1302, atomGroup: 1, atomRank: 2)
!1310 = !DILocation(line: 461, column: 51, scope: !1311)
!1311 = distinct !DILexicalBlock(scope: !1302, file: !139, line: 461, column: 5)
!1312 = !DILocation(line: 463, column: 15, scope: !1313)
!1313 = distinct !DILexicalBlock(scope: !1302, file: !139, line: 463, column: 9)
!1314 = !DILocation(line: 463, column: 15, scope: !1313, atomGroup: 2, atomRank: 2)
!1315 = !DILocation(line: 463, column: 15, scope: !1313, atomGroup: 2, atomRank: 1)
!1316 = !DILocation(line: 464, column: 9, scope: !1317)
!1317 = distinct !DILexicalBlock(scope: !1313, file: !139, line: 463, column: 22)
!1318 = !DILocation(line: 465, column: 5, scope: !1317)
!1319 = !DILocation(line: 466, column: 9, scope: !1320)
!1320 = distinct !DILexicalBlock(scope: !1313, file: !139, line: 465, column: 12)
!1321 = !DILocation(line: 468, column: 1, scope: !1302, atomGroup: 3, atomRank: 1)
!1322 = !DISubprogram(name: "BtlCharApi_ObjGetParamFlags0", scope: !139, file: !139, line: 138, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1323 = !DISubroutineType(types: !1324)
!1324 = !{!9, !9}
!1325 = !DISubprogram(name: "Port_Beta8Ssj4TraceAura", scope: !139, file: !139, line: 461, type: !1326, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1326 = !DISubroutineType(types: !1327)
!1327 = !{null, !11, !11}
!1328 = !DISubprogram(name: "EftBolt_Enable", scope: !139, file: !139, line: 123, type: !1303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1329 = !DISubprogram(name: "EftBolt_Disable", scope: !139, file: !139, line: 124, type: !1303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1330 = distinct !DISubprogram(name: "EftAura_SetType", scope: !139, file: !139, line: 521, type: !1331, scopeLine: 521, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1333, keyInstructions: true)
!1331 = !DISubroutineType(types: !1332)
!1332 = !{null, !607, !9, !9, !9}
!1333 = !{!1334, !1335, !1336, !1337, !1338, !1339}
!1334 = !DILocalVariable(name: "aura", arg: 1, scope: !1330, file: !139, line: 521, type: !607)
!1335 = !DILocalVariable(name: "objId", arg: 2, scope: !1330, file: !139, line: 521, type: !9)
!1336 = !DILocalVariable(name: "type", arg: 3, scope: !1330, file: !139, line: 521, type: !9)
!1337 = !DILocalVariable(name: "paramFlags", arg: 4, scope: !1330, file: !139, line: 521, type: !9)
!1338 = !DILocalVariable(name: "alt", scope: !1330, file: !139, line: 522, type: !9)
!1339 = !DILocalVariable(name: "multi", scope: !1330, file: !139, line: 523, type: !9)
!1340 = !DILocation(line: 0, scope: !1330)
!1341 = !DILocation(line: 525, column: 17, scope: !1330)
!1342 = !DILocation(line: 525, column: 17, scope: !1330, atomGroup: 2, atomRank: 2)
!1343 = !DILocation(line: 525, column: 17, scope: !1330, atomGroup: 2, atomRank: 1)
!1344 = !DILocation(line: 526, column: 25, scope: !1345, atomGroup: 3, atomRank: 2)
!1345 = distinct !DILexicalBlock(scope: !1330, file: !139, line: 526, column: 9)
!1346 = !DILocation(line: 526, column: 25, scope: !1345, atomGroup: 3, atomRank: 1)
!1347 = !DILocation(line: 527, column: 21, scope: !1348, atomGroup: 4, atomRank: 2)
!1348 = distinct !DILexicalBlock(scope: !1345, file: !139, line: 526, column: 30)
!1349 = !DILocation(line: 527, column: 21, scope: !1348, atomGroup: 4, atomRank: 1)
!1350 = !DILocation(line: 528, column: 15, scope: !1348)
!1351 = !DILocation(line: 528, column: 24, scope: !1348, atomGroup: 5, atomRank: 1)
!1352 = !DILocation(line: 529, column: 15, scope: !1348)
!1353 = !DILocation(line: 529, column: 24, scope: !1348, atomGroup: 6, atomRank: 1)
!1354 = !DILocation(line: 530, column: 5, scope: !1348)
!1355 = !DILocation(line: 531, column: 5, scope: !1330, atomGroup: 7, atomRank: 1)
!1356 = !DILocation(line: 0, scope: !1357)
!1357 = distinct !DILexicalBlock(scope: !1330, file: !139, line: 531, column: 19)
!1358 = !DILocation(line: 547, column: 11, scope: !1330)
!1359 = !DILocation(line: 547, column: 16, scope: !1330, atomGroup: 198, atomRank: 1)
!1360 = !DILocation(line: 548, column: 11, scope: !1330)
!1361 = !DILocation(line: 548, column: 17, scope: !1330, atomGroup: 199, atomRank: 1)
!1362 = !DILocation(line: 549, column: 11, scope: !1330)
!1363 = !DILocation(line: 0, scope: !1364)
!1364 = distinct !DILexicalBlock(scope: !1330, file: !139, line: 550, column: 9)
!1365 = !DILocalVariable(name: "aura", arg: 1, scope: !1366, file: !139, line: 489, type: !607)
!1366 = distinct !DISubprogram(name: "EftAura_LoadColors", scope: !139, file: !139, line: 489, type: !1367, scopeLine: 489, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1369, keyInstructions: true)
!1367 = !DISubroutineType(types: !1368)
!1368 = !{null, !607, !9, !9}
!1369 = !{!1365, !1370, !1371, !1372, !1373}
!1370 = !DILocalVariable(name: "alt", arg: 2, scope: !1366, file: !139, line: 489, type: !9)
!1371 = !DILocalVariable(name: "multi", arg: 3, scope: !1366, file: !139, line: 489, type: !9)
!1372 = !DILocalVariable(name: "i", scope: !1366, file: !139, line: 490, type: !9)
!1373 = !DILocalVariable(name: "j", scope: !1366, file: !139, line: 491, type: !9)
!1374 = !DILocation(line: 0, scope: !1366, inlinedAt: !1375)
!1375 = distinct !DILocation(line: 554, column: 5, scope: !1330)
!1376 = !DILocation(line: 0, scope: !1377, inlinedAt: !1375)
!1377 = distinct !DILexicalBlock(scope: !1366, file: !139, line: 493, column: 9)
!1378 = !DILocation(line: 493, column: 9, scope: !1377, inlinedAt: !1375, atomGroup: 1, atomRank: 1)
!1379 = !DILocation(line: 547, column: 16, scope: !1330, atomGroup: 19, atomRank: 1)
!1380 = !DILocation(line: 548, column: 17, scope: !1330, atomGroup: 20, atomRank: 1)
!1381 = !DILocation(line: 550, column: 21, scope: !1364, atomGroup: 22, atomRank: 1)
!1382 = !DILocation(line: 494, column: 86, scope: !1383, inlinedAt: !1375)
!1383 = distinct !DILexicalBlock(scope: !1377, file: !139, line: 493, column: 16)
!1384 = !DILocation(line: 494, column: 40, scope: !1383, inlinedAt: !1375)
!1385 = !DILocation(line: 494, column: 39, scope: !1383, inlinedAt: !1375)
!1386 = !DILocation(line: 494, column: 9, scope: !1383, inlinedAt: !1375)
!1387 = !DILocation(line: 495, column: 70, scope: !1383, inlinedAt: !1375)
!1388 = !DILocation(line: 495, column: 84, scope: !1383, inlinedAt: !1375)
!1389 = !DILocation(line: 495, column: 38, scope: !1383, inlinedAt: !1375)
!1390 = !DILocation(line: 497, column: 5, scope: !1383, inlinedAt: !1375)
!1391 = !DILocation(line: 498, column: 86, scope: !1392, inlinedAt: !1375)
!1392 = distinct !DILexicalBlock(scope: !1377, file: !139, line: 497, column: 12)
!1393 = !DILocation(line: 498, column: 40, scope: !1392, inlinedAt: !1375)
!1394 = !DILocation(line: 498, column: 39, scope: !1392, inlinedAt: !1375)
!1395 = !DILocation(line: 498, column: 9, scope: !1392, inlinedAt: !1375)
!1396 = !DILocation(line: 499, column: 70, scope: !1392, inlinedAt: !1375)
!1397 = !DILocation(line: 499, column: 84, scope: !1392, inlinedAt: !1375)
!1398 = !DILocation(line: 499, column: 96, scope: !1392, inlinedAt: !1375)
!1399 = !DILocation(line: 499, column: 38, scope: !1392, inlinedAt: !1375)
!1400 = !DILocation(line: 502, column: 5, scope: !1366, inlinedAt: !1375, atomGroup: 197, atomRank: 1)
!1401 = !DILocation(line: 503, column: 19, scope: !1402, inlinedAt: !1375)
!1402 = distinct !DILexicalBlock(scope: !1403, file: !139, line: 503, column: 13)
!1403 = distinct !DILexicalBlock(scope: !1404, file: !139, line: 502, column: 29)
!1404 = distinct !DILexicalBlock(scope: !1366, file: !139, line: 502, column: 5)
!1405 = !DILocation(line: 503, column: 25, scope: !1402, inlinedAt: !1375)
!1406 = !DILocation(line: 503, column: 25, scope: !1402, inlinedAt: !1375, atomGroup: 7, atomRank: 2)
!1407 = !DILocation(line: 503, column: 25, scope: !1402, inlinedAt: !1375, atomGroup: 7, atomRank: 1)
!1408 = !DILocation(line: 504, column: 25, scope: !1409, inlinedAt: !1375)
!1409 = distinct !DILexicalBlock(scope: !1402, file: !139, line: 503, column: 33)
!1410 = !DILocation(line: 504, column: 77, scope: !1409, inlinedAt: !1375)
!1411 = !DILocation(line: 504, column: 45, scope: !1409, inlinedAt: !1375)
!1412 = !DILocation(line: 504, column: 44, scope: !1409, inlinedAt: !1375)
!1413 = !DILocation(line: 504, column: 13, scope: !1409, inlinedAt: !1375)
!1414 = !DILocation(line: 505, column: 25, scope: !1409, inlinedAt: !1375)
!1415 = !DILocation(line: 505, column: 79, scope: !1409, inlinedAt: !1375)
!1416 = !DILocation(line: 505, column: 47, scope: !1409, inlinedAt: !1375)
!1417 = !DILocation(line: 505, column: 46, scope: !1409, inlinedAt: !1375)
!1418 = !DILocation(line: 505, column: 13, scope: !1409, inlinedAt: !1375)
!1419 = !DILocation(line: 506, column: 82, scope: !1409, inlinedAt: !1375)
!1420 = !DILocation(line: 506, column: 50, scope: !1409, inlinedAt: !1375)
!1421 = !DILocation(line: 507, column: 9, scope: !1409, inlinedAt: !1375)
!1422 = !DILocation(line: 508, column: 23, scope: !1423, inlinedAt: !1375)
!1423 = distinct !DILexicalBlock(scope: !1424, file: !139, line: 508, column: 17)
!1424 = distinct !DILexicalBlock(scope: !1402, file: !139, line: 507, column: 16)
!1425 = !DILocation(line: 508, column: 28, scope: !1423, inlinedAt: !1375, atomGroup: 8, atomRank: 2)
!1426 = !DILocation(line: 513, column: 25, scope: !1424, inlinedAt: !1375)
!1427 = !DILocation(line: 513, column: 77, scope: !1424, inlinedAt: !1375)
!1428 = !DILocation(line: 513, column: 45, scope: !1424, inlinedAt: !1375)
!1429 = !DILocation(line: 513, column: 44, scope: !1424, inlinedAt: !1375)
!1430 = !DILocation(line: 513, column: 13, scope: !1424, inlinedAt: !1375)
!1431 = !DILocation(line: 514, column: 25, scope: !1424, inlinedAt: !1375)
!1432 = !DILocation(line: 514, column: 79, scope: !1424, inlinedAt: !1375)
!1433 = !DILocation(line: 514, column: 105, scope: !1424, inlinedAt: !1375)
!1434 = !DILocation(line: 514, column: 47, scope: !1424, inlinedAt: !1375)
!1435 = !DILocation(line: 514, column: 46, scope: !1424, inlinedAt: !1375)
!1436 = !DILocation(line: 514, column: 13, scope: !1424, inlinedAt: !1375)
!1437 = !DILocation(line: 515, column: 82, scope: !1424, inlinedAt: !1375)
!1438 = !DILocation(line: 515, column: 108, scope: !1424, inlinedAt: !1375)
!1439 = !DILocation(line: 515, column: 50, scope: !1424, inlinedAt: !1375)
!1440 = !DILocation(line: 0, scope: !1402, inlinedAt: !1375)
!1441 = !DILocation(line: 502, column: 25, scope: !1404, inlinedAt: !1375, atomGroup: 11, atomRank: 2)
!1442 = !DILocation(line: 502, column: 19, scope: !1404, inlinedAt: !1375, atomGroup: 5, atomRank: 1)
!1443 = !DILocation(line: 502, column: 5, scope: !1366, inlinedAt: !1375, atomGroup: 6, atomRank: 1)
!1444 = distinct !{!1444, !1445, !1446}
!1445 = !DILocation(line: 502, column: 5, scope: !1366, inlinedAt: !1375)
!1446 = !DILocation(line: 517, column: 5, scope: !1366, inlinedAt: !1375)
!1447 = !DILocation(line: 555, column: 1, scope: !1330, atomGroup: 25, atomRank: 1)
!1448 = distinct !DISubprogram(name: "EftAura_Setup", scope: !139, file: !139, line: 558, type: !1449, scopeLine: 558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1451, keyInstructions: true)
!1449 = !DISubroutineType(types: !1450)
!1450 = !{null, !607, !9}
!1451 = !{!1452, !1453, !1454, !1455, !1457, !1458, !1459}
!1452 = !DILocalVariable(name: "aura", arg: 1, scope: !1448, file: !139, line: 558, type: !607)
!1453 = !DILocalVariable(name: "objId", arg: 2, scope: !1448, file: !139, line: 558, type: !9)
!1454 = !DILocalVariable(name: "flags", scope: !1448, file: !139, line: 559, type: !9)
!1455 = !DILocalVariable(name: "__r2l1", scope: !1456, file: !139, line: 561, type: !9)
!1456 = distinct !DILexicalBlock(scope: !1448, file: !139, line: 561, column: 6)
!1457 = !DILocalVariable(name: "__r2l2", scope: !1456, file: !139, line: 561, type: !9)
!1458 = !DILocalVariable(name: "__r2l3", scope: !1456, file: !139, line: 561, type: !9)
!1459 = !DILocalVariable(name: "__r2l4", scope: !1456, file: !139, line: 561, type: !607)
!1460 = !DILocation(line: 0, scope: !1448)
!1461 = !DILocation(line: 559, column: 17, scope: !1448, atomGroup: 1, atomRank: 2)
!1462 = !DILocation(line: 0, scope: !1456)
!1463 = !DILocation(line: 561, column: 60, scope: !1456, atomGroup: 3, atomRank: 2)
!1464 = !DILocation(line: 561, column: 151, scope: !1456)
!1465 = !DILocation(line: 562, column: 19, scope: !1448)
!1466 = !DILocation(line: 562, column: 47, scope: !1448, atomGroup: 6, atomRank: 2)
!1467 = !DILocation(line: 562, column: 11, scope: !1448)
!1468 = !DILocation(line: 563, column: 21, scope: !1469, atomGroup: 7, atomRank: 2)
!1469 = distinct !DILexicalBlock(scope: !1448, file: !139, line: 563, column: 9)
!1470 = !DILocation(line: 563, column: 21, scope: !1469, atomGroup: 7, atomRank: 1)
!1471 = !DILocation(line: 567, column: 45, scope: !1448)
!1472 = !DILocation(line: 567, column: 20, scope: !1448)
!1473 = !DILocation(line: 567, column: 73, scope: !1448)
!1474 = !DILocation(line: 567, column: 72, scope: !1448)
!1475 = !DILocation(line: 567, column: 17, scope: !1448)
!1476 = !DILocation(line: 567, column: 17, scope: !1448, atomGroup: 9, atomRank: 2)
!1477 = !DILocation(line: 567, column: 17, scope: !1448, atomGroup: 9, atomRank: 1)
!1478 = !DILocation(line: 568, column: 49, scope: !1479)
!1479 = distinct !DILexicalBlock(scope: !1480, file: !139, line: 568, column: 49)
!1480 = distinct !DILexicalBlock(scope: !1448, file: !139, line: 568, column: 5)
!1481 = !DILocation(line: 568, column: 49, scope: !1479, atomGroup: 10, atomRank: 2)
!1482 = !DILocation(line: 568, column: 49, scope: !1479, atomGroup: 10, atomRank: 1)
!1483 = !DILocation(line: 568, column: 91, scope: !1479)
!1484 = !DILocation(line: 568, column: 91, scope: !1479, atomGroup: 11, atomRank: 2)
!1485 = !DILocation(line: 568, column: 91, scope: !1479, atomGroup: 11, atomRank: 1)
!1486 = !DILocation(line: 568, column: 80, scope: !1479)
!1487 = !DILocation(line: 569, column: 46, scope: !1488)
!1488 = distinct !DILexicalBlock(scope: !1489, file: !139, line: 569, column: 46)
!1489 = distinct !DILexicalBlock(scope: !1448, file: !139, line: 569, column: 5)
!1490 = !DILocation(line: 569, column: 46, scope: !1488, atomGroup: 12, atomRank: 2)
!1491 = !DILocation(line: 569, column: 46, scope: !1488, atomGroup: 12, atomRank: 1)
!1492 = !DILocation(line: 569, column: 85, scope: !1488)
!1493 = !DILocation(line: 569, column: 85, scope: !1488, atomGroup: 13, atomRank: 2)
!1494 = !DILocation(line: 569, column: 85, scope: !1488, atomGroup: 13, atomRank: 1)
!1495 = !DILocation(line: 569, column: 74, scope: !1488)
!1496 = !DILocation(line: 571, column: 1, scope: !1448, atomGroup: 14, atomRank: 1)
!1497 = !DISubprogram(name: "BtlCharApi_GetAuraType", scope: !139, file: !139, line: 139, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1498 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !139, file: !139, line: 140, type: !1499, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1499 = !DISubroutineType(types: !1500)
!1500 = !{!32, !9}
!1501 = !DISubprogram(name: "Port_Beta8AuraMultiplier", scope: !1502, file: !1502, line: 41, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1502 = !DIFile(filename: "port/include/plat_beta8.h", directory: "/src")
!1503 = !DISubroutineType(types: !1504)
!1504 = !{!33, !11}
!1505 = !DISubprogram(name: "BtlCharApi_GetChara", scope: !139, file: !139, line: 4, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = !DISubprogram(name: "Port_Beta8ChargeScale", scope: !1502, file: !1502, line: 44, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1507 = !DISubprogram(name: "Port_StoryExecutionAura", scope: !139, file: !139, line: 568, type: !1508, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1508 = !DISubroutineType(types: !1509)
!1509 = !{!11, !11}
!1510 = !DISubprogram(name: "Port_StoryRescueAura", scope: !139, file: !139, line: 569, type: !1508, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1511 = distinct !DISubprogram(name: "EftAuraTask_Init", scope: !139, file: !139, line: 574, type: !1512, scopeLine: 574, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1517, keyInstructions: true)
!1512 = !DISubroutineType(types: !1513)
!1513 = !{null, !1514, !1516}
!1514 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1515, size: 64)
!1515 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftNTask", file: !139, line: 45, baseType: !138)
!1516 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !330, size: 64)
!1517 = !{!1518, !1519, !1520}
!1518 = !DILocalVariable(name: "task", arg: 1, scope: !1511, file: !139, line: 574, type: !1514)
!1519 = !DILocalVariable(name: "arg", arg: 2, scope: !1511, file: !139, line: 574, type: !1516)
!1520 = !DILocalVariable(name: "aura", scope: !1511, file: !139, line: 575, type: !300)
!1521 = !DILocation(line: 0, scope: !1511)
!1522 = !DILocation(line: 575, column: 47, scope: !1511)
!1523 = !DILocation(line: 575, column: 47, scope: !1511, atomGroup: 1, atomRank: 2)
!1524 = !DILocation(line: 577, column: 12, scope: !1511)
!1525 = !DILocation(line: 577, column: 5, scope: !1511)
!1526 = !DILocation(line: 578, column: 11, scope: !1511)
!1527 = !DILocation(line: 578, column: 17, scope: !1511, atomGroup: 2, atomRank: 1)
!1528 = !DILocation(line: 579, column: 11, scope: !1511)
!1529 = !DILocation(line: 579, column: 17, scope: !1511, atomGroup: 3, atomRank: 1)
!1530 = !DILocation(line: 580, column: 11, scope: !1511)
!1531 = !DILocation(line: 580, column: 17, scope: !1511, atomGroup: 4, atomRank: 1)
!1532 = !DILocation(line: 581, column: 17, scope: !1511)
!1533 = !DILocation(line: 581, column: 17, scope: !1511, atomGroup: 5, atomRank: 2)
!1534 = !DILocation(line: 581, column: 17, scope: !1511, atomGroup: 5, atomRank: 1)
!1535 = !DILocation(line: 582, column: 11, scope: !1511)
!1536 = !DILocation(line: 582, column: 24, scope: !1511, atomGroup: 6, atomRank: 1)
!1537 = !DILocation(line: 583, column: 11, scope: !1511)
!1538 = !DILocation(line: 583, column: 22, scope: !1511, atomGroup: 7, atomRank: 1)
!1539 = !DILocation(line: 584, column: 30, scope: !1511)
!1540 = !DILocation(line: 584, column: 5, scope: !1511)
!1541 = !DILocation(line: 585, column: 5, scope: !1511)
!1542 = !DILocation(line: 586, column: 1, scope: !1511, atomGroup: 8, atomRank: 1)
!1543 = !DISubprogram(name: "memset", scope: !139, file: !139, line: 93, type: !1544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1544 = !DISubroutineType(types: !1545)
!1545 = !{!1183, !1183, !9, !256}
!1546 = !DISubprogram(name: "EftAura_Start", scope: !17, file: !17, line: 349, type: !1547, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1547 = !DISubroutineType(types: !1548)
!1548 = !{null, !1549, !1550, !9}
!1549 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !361, size: 64)
!1550 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!1551 = distinct !DISubprogram(name: "EftAuraTask_Term", scope: !139, file: !139, line: 589, type: !1552, scopeLine: 589, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1554, keyInstructions: true)
!1552 = !DISubroutineType(types: !1553)
!1553 = !{null, !1514}
!1554 = !{!1555, !1556, !1557}
!1555 = !DILocalVariable(name: "task", arg: 1, scope: !1551, file: !139, line: 589, type: !1514)
!1556 = !DILocalVariable(name: "aura", scope: !1551, file: !139, line: 590, type: !300)
!1557 = !DILocalVariable(name: "objId", scope: !1551, file: !139, line: 591, type: !114)
!1558 = !DILocation(line: 0, scope: !1551)
!1559 = !DILocation(line: 590, column: 47, scope: !1551)
!1560 = !DILocation(line: 590, column: 47, scope: !1551, atomGroup: 1, atomRank: 2)
!1561 = !DILocation(line: 593, column: 17, scope: !1551, atomGroup: 2, atomRank: 1)
!1562 = !DILocation(line: 594, column: 20, scope: !1551)
!1563 = !DILocation(line: 595, column: 24, scope: !1551)
!1564 = !DILocation(line: 595, column: 5, scope: !1551)
!1565 = !DILocation(line: 596, column: 24, scope: !1551)
!1566 = !DILocation(line: 596, column: 5, scope: !1551)
!1567 = !DILocation(line: 597, column: 36, scope: !1551)
!1568 = !DILocation(line: 597, column: 51, scope: !1551)
!1569 = !DILocation(line: 597, column: 57, scope: !1551)
!1570 = !DILocation(line: 597, column: 5, scope: !1551)
!1571 = !DILocation(line: 597, column: 65, scope: !1551, atomGroup: 4, atomRank: 1)
!1572 = !DILocation(line: 598, column: 1, scope: !1551, atomGroup: 5, atomRank: 1)
!1573 = !DISubprogram(name: "EftAura_FreeFlames", scope: !17, file: !17, line: 350, type: !1303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1574 = !DISubprogram(name: "EftAura_FreeSparks", scope: !17, file: !17, line: 333, type: !1303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1575 = distinct !DISubprogram(name: "EftAuraTask_Update", scope: !139, file: !139, line: 602, type: !1552, scopeLine: 602, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1576, keyInstructions: true)
!1576 = !{!1577, !1578, !1579, !1580}
!1577 = !DILocalVariable(name: "task", arg: 1, scope: !1575, file: !139, line: 602, type: !1514)
!1578 = !DILocalVariable(name: "aura", scope: !1575, file: !139, line: 603, type: !300)
!1579 = !DILocalVariable(name: "objId", scope: !1575, file: !139, line: 604, type: !114)
!1580 = !DILocalVariable(name: "i", scope: !1575, file: !139, line: 605, type: !9)
!1581 = !DILocation(line: 0, scope: !1575)
!1582 = !DILocation(line: 603, column: 47, scope: !1575)
!1583 = !DILocation(line: 603, column: 47, scope: !1575, atomGroup: 1, atomRank: 2)
!1584 = !DILocation(line: 604, column: 41, scope: !1575)
!1585 = !DILocation(line: 607, column: 31, scope: !1586)
!1586 = distinct !DILexicalBlock(scope: !1575, file: !139, line: 607, column: 9)
!1587 = !DILocation(line: 607, column: 9, scope: !1586)
!1588 = !DILocation(line: 607, column: 9, scope: !1586, atomGroup: 3, atomRank: 2)
!1589 = !DILocation(line: 607, column: 9, scope: !1586, atomGroup: 3, atomRank: 1)
!1590 = !DILocation(line: 608, column: 21, scope: !1591)
!1591 = distinct !DILexicalBlock(scope: !1586, file: !139, line: 607, column: 40)
!1592 = !DILocation(line: 608, column: 21, scope: !1591, atomGroup: 4, atomRank: 2)
!1593 = !DILocation(line: 608, column: 21, scope: !1591, atomGroup: 4, atomRank: 1)
!1594 = !DILocation(line: 609, column: 5, scope: !1591)
!1595 = !DILocation(line: 610, column: 19, scope: !1575)
!1596 = !DILocation(line: 610, column: 25, scope: !1575)
!1597 = !DILocation(line: 610, column: 5, scope: !1575)
!1598 = !DILocation(line: 611, column: 17, scope: !1575)
!1599 = !DILocation(line: 611, column: 17, scope: !1575, atomGroup: 5, atomRank: 2)
!1600 = !DILocation(line: 611, column: 17, scope: !1575, atomGroup: 5, atomRank: 1)
!1601 = !DILocation(line: 612, column: 11, scope: !1602)
!1602 = distinct !DILexicalBlock(scope: !1575, file: !139, line: 612, column: 9)
!1603 = !DILocation(line: 612, column: 29, scope: !1602)
!1604 = !DILocation(line: 612, column: 35, scope: !1602)
!1605 = !DILocation(line: 612, column: 35, scope: !1602, atomGroup: 6, atomRank: 2)
!1606 = !DILocation(line: 612, column: 9, scope: !1602, atomGroup: 6, atomRank: 1)
!1607 = !DILocation(line: 614, column: 35, scope: !1608)
!1608 = distinct !DILexicalBlock(scope: !1609, file: !139, line: 613, column: 34)
!1609 = distinct !DILexicalBlock(scope: !1610, file: !139, line: 613, column: 9)
!1610 = distinct !DILexicalBlock(scope: !1602, file: !139, line: 612, column: 45)
!1611 = !DILocation(line: 614, column: 75, scope: !1608)
!1612 = !DILocation(line: 614, column: 98, scope: !1608)
!1613 = !DILocation(line: 614, column: 104, scope: !1608)
!1614 = !DILocation(line: 614, column: 13, scope: !1608)
!1615 = !DILocation(line: 614, column: 105, scope: !1608)
!1616 = !DILocation(line: 616, column: 31, scope: !1610)
!1617 = !DILocation(line: 616, column: 49, scope: !1610)
!1618 = !DILocation(line: 616, column: 42, scope: !1610)
!1619 = !DILocation(line: 616, column: 9, scope: !1610)
!1620 = !DILocation(line: 617, column: 31, scope: !1610)
!1621 = !DILocation(line: 617, column: 52, scope: !1610)
!1622 = !DILocation(line: 617, column: 45, scope: !1610)
!1623 = !DILocation(line: 617, column: 9, scope: !1610)
!1624 = !DILocation(line: 618, column: 31, scope: !1610)
!1625 = !DILocation(line: 618, column: 52, scope: !1610)
!1626 = !DILocation(line: 618, column: 45, scope: !1610)
!1627 = !DILocation(line: 618, column: 9, scope: !1610)
!1628 = !DILocation(line: 620, column: 35, scope: !1629)
!1629 = distinct !DILexicalBlock(scope: !1630, file: !139, line: 619, column: 34)
!1630 = distinct !DILexicalBlock(scope: !1610, file: !139, line: 619, column: 9)
!1631 = !DILocation(line: 620, column: 75, scope: !1629)
!1632 = !DILocation(line: 620, column: 89, scope: !1629)
!1633 = !DILocation(line: 620, column: 97, scope: !1629)
!1634 = !DILocation(line: 620, column: 103, scope: !1629)
!1635 = !DILocation(line: 620, column: 13, scope: !1629)
!1636 = !DILocation(line: 620, column: 43, scope: !1629)
!1637 = !DILocation(line: 620, column: 104, scope: !1629)
!1638 = !DILocation(line: 623, column: 35, scope: !1639)
!1639 = distinct !DILexicalBlock(scope: !1640, file: !139, line: 622, column: 34)
!1640 = distinct !DILexicalBlock(scope: !1610, file: !139, line: 622, column: 9)
!1641 = !DILocation(line: 623, column: 75, scope: !1639)
!1642 = !DILocation(line: 623, column: 97, scope: !1639)
!1643 = !DILocation(line: 623, column: 106, scope: !1639)
!1644 = !DILocation(line: 623, column: 13, scope: !1639)
!1645 = !DILocation(line: 623, column: 107, scope: !1639)
!1646 = !DILocation(line: 626, column: 35, scope: !1647)
!1647 = distinct !DILexicalBlock(scope: !1648, file: !139, line: 625, column: 34)
!1648 = distinct !DILexicalBlock(scope: !1610, file: !139, line: 625, column: 9)
!1649 = !DILocation(line: 626, column: 75, scope: !1647)
!1650 = !DILocation(line: 626, column: 97, scope: !1647)
!1651 = !DILocation(line: 626, column: 106, scope: !1647)
!1652 = !DILocation(line: 626, column: 13, scope: !1647)
!1653 = !DILocation(line: 626, column: 107, scope: !1647)
!1654 = !DILocation(line: 628, column: 19, scope: !1655)
!1655 = distinct !DILexicalBlock(scope: !1610, file: !139, line: 628, column: 13)
!1656 = !DILocation(line: 628, column: 25, scope: !1655)
!1657 = !DILocation(line: 628, column: 25, scope: !1655, atomGroup: 27, atomRank: 2)
!1658 = !DILocation(line: 628, column: 25, scope: !1655, atomGroup: 27, atomRank: 1)
!1659 = !DILocation(line: 629, column: 30, scope: !1660)
!1660 = distinct !DILexicalBlock(scope: !1655, file: !139, line: 628, column: 30)
!1661 = !DILocation(line: 629, column: 23, scope: !1660)
!1662 = !DILocation(line: 629, column: 13, scope: !1660)
!1663 = !DILocation(line: 631, column: 27, scope: !1664)
!1664 = distinct !DILexicalBlock(scope: !1665, file: !139, line: 630, column: 38)
!1665 = distinct !DILexicalBlock(scope: !1660, file: !139, line: 630, column: 13)
!1666 = !DILocation(line: 631, column: 17, scope: !1664)
!1667 = !DILocation(line: 631, column: 28, scope: !1664)
!1668 = !DILocation(line: 633, column: 25, scope: !1660)
!1669 = !DILocation(line: 633, column: 25, scope: !1660, atomGroup: 33, atomRank: 2)
!1670 = !DILocation(line: 633, column: 25, scope: !1660, atomGroup: 33, atomRank: 1)
!1671 = !DILocation(line: 634, column: 9, scope: !1660)
!1672 = !DILocation(line: 635, column: 62, scope: !1610)
!1673 = !DILocation(line: 635, column: 9, scope: !1610)
!1674 = !DILocation(line: 636, column: 63, scope: !1610)
!1675 = !DILocation(line: 636, column: 78, scope: !1610)
!1676 = !DILocation(line: 636, column: 71, scope: !1610)
!1677 = !DILocation(line: 636, column: 9, scope: !1610)
!1678 = !DILocation(line: 637, column: 26, scope: !1610)
!1679 = !DILocation(line: 637, column: 19, scope: !1610)
!1680 = !DILocation(line: 637, column: 9, scope: !1610)
!1681 = !DILocation(line: 639, column: 23, scope: !1682)
!1682 = distinct !DILexicalBlock(scope: !1683, file: !139, line: 638, column: 34)
!1683 = distinct !DILexicalBlock(scope: !1610, file: !139, line: 638, column: 9)
!1684 = !DILocation(line: 639, column: 13, scope: !1682)
!1685 = !DILocation(line: 639, column: 24, scope: !1682)
!1686 = !DILocation(line: 641, column: 15, scope: !1610)
!1687 = !DILocation(line: 641, column: 20, scope: !1610)
!1688 = !DILocation(line: 641, column: 20, scope: !1610, atomGroup: 39, atomRank: 2)
!1689 = !DILocation(line: 641, column: 20, scope: !1610, atomGroup: 39, atomRank: 1)
!1690 = !DILocation(line: 642, column: 5, scope: !1610)
!1691 = !DILocation(line: 643, column: 15, scope: !1692)
!1692 = distinct !DILexicalBlock(scope: !1575, file: !139, line: 643, column: 9)
!1693 = !DILocation(line: 643, column: 21, scope: !1692)
!1694 = !DILocation(line: 643, column: 21, scope: !1692, atomGroup: 40, atomRank: 2)
!1695 = !DILocation(line: 643, column: 21, scope: !1692, atomGroup: 40, atomRank: 1)
!1696 = !DILocation(line: 644, column: 9, scope: !1697)
!1697 = distinct !DILexicalBlock(scope: !1692, file: !139, line: 643, column: 26)
!1698 = !DILocation(line: 645, column: 5, scope: !1697)
!1699 = !DILocation(line: 646, column: 9, scope: !1700)
!1700 = distinct !DILexicalBlock(scope: !1692, file: !139, line: 645, column: 12)
!1701 = !DILocation(line: 648, column: 1, scope: !1575, atomGroup: 41, atomRank: 1)
!1702 = !DISubprogram(name: "BtlCharApi_IsModelNew", scope: !139, file: !139, line: 142, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1703 = !DISubprogram(name: "Battle_GetWork", scope: !139, file: !139, line: 128, type: !1704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1704 = !DISubroutineType(types: !1705)
!1705 = !{!1706}
!1706 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1707, size: 64)
!1707 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftNBattleWork", file: !139, line: 28, baseType: !1708)
!1708 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftNBattleWork", file: !139, line: 25, size: 53184, elements: !1709)
!1709 = !{!1710, !1714}
!1710 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1708, file: !139, line: 26, baseType: !1711, size: 53120)
!1711 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 53120, elements: !1712)
!1712 = !{!1713}
!1713 = !DISubrange(count: 6640)
!1714 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1708, file: !139, line: 27, baseType: !126, size: 64, offset: 53120)
!1715 = !DISubprogram(name: "Vec4_Copy", scope: !139, file: !139, line: 97, type: !1188, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1716 = !DISubprogram(name: "EftAura_UpdateState", scope: !17, file: !17, line: 352, type: !1717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1717 = !DISubroutineType(types: !1718)
!1718 = !{null, !1549, !9}
!1719 = !DISubprogram(name: "EftAura_UpdateSparks", scope: !17, file: !17, line: 337, type: !1720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1720 = !DISubroutineType(types: !1721)
!1721 = !{null, !1549, !9, !1550}
!1722 = !DISubprogram(name: "BtlTask_SetDead", scope: !139, file: !139, line: 118, type: !1552, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1723 = distinct !DISubprogram(name: "EftAuraTask_PostUpdate", scope: !139, file: !139, line: 651, type: !1552, scopeLine: 651, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1724, keyInstructions: true)
!1724 = !{!1725}
!1725 = !DILocalVariable(name: "task", arg: 1, scope: !1723, file: !139, line: 651, type: !1514)
!1726 = !DILocation(line: 0, scope: !1723)
!1727 = !DILocation(line: 652, column: 9, scope: !1728)
!1728 = distinct !DILexicalBlock(scope: !1723, file: !139, line: 652, column: 9)
!1729 = !DILocation(line: 654, column: 1, scope: !1723, atomGroup: 2, atomRank: 1)
!1730 = distinct !DISubprogram(name: "EftAuraTask_Reset", scope: !139, file: !139, line: 657, type: !1552, scopeLine: 657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1731, keyInstructions: true)
!1731 = !{!1732}
!1732 = !DILocalVariable(name: "task", arg: 1, scope: !1730, file: !139, line: 657, type: !1514)
!1733 = !DILocation(line: 0, scope: !1730)
!1734 = !DILocation(line: 658, column: 5, scope: !1730)
!1735 = !DILocation(line: 659, column: 1, scope: !1730, atomGroup: 1, atomRank: 1)
!1736 = distinct !DISubprogram(name: "EftAuraTask_Draw", scope: !139, file: !139, line: 663, type: !1552, scopeLine: 663, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1737, keyInstructions: true)
!1737 = !{!1738, !1739, !1740, !1741}
!1738 = !DILocalVariable(name: "task", arg: 1, scope: !1736, file: !139, line: 663, type: !1514)
!1739 = !DILocalVariable(name: "alpha", scope: !1736, file: !139, line: 664, type: !32)
!1740 = !DILocalVariable(name: "aura", scope: !1736, file: !139, line: 665, type: !300)
!1741 = !DILocalVariable(name: "objId", scope: !1736, file: !139, line: 666, type: !114)
!1742 = !DILocation(line: 0, scope: !1736)
!1743 = !DILocation(line: 665, column: 47, scope: !1736)
!1744 = !DILocation(line: 665, column: 47, scope: !1736, atomGroup: 2, atomRank: 2)
!1745 = !DILocation(line: 666, column: 41, scope: !1736)
!1746 = !DILocation(line: 668, column: 29, scope: !1747)
!1747 = distinct !DILexicalBlock(scope: !1736, file: !139, line: 668, column: 9)
!1748 = !DILocation(line: 668, column: 9, scope: !1747)
!1749 = !DILocation(line: 668, column: 9, scope: !1747, atomGroup: 4, atomRank: 2)
!1750 = !DILocation(line: 668, column: 9, scope: !1747, atomGroup: 4, atomRank: 1)
!1751 = !DILocation(line: 671, column: 15, scope: !1752)
!1752 = distinct !DILexicalBlock(scope: !1736, file: !139, line: 671, column: 9)
!1753 = !DILocation(line: 671, column: 21, scope: !1752)
!1754 = !DILocation(line: 671, column: 21, scope: !1752, atomGroup: 6, atomRank: 2)
!1755 = !DILocation(line: 671, column: 21, scope: !1752, atomGroup: 6, atomRank: 1)
!1756 = !DILocation(line: 674, column: 31, scope: !1757)
!1757 = distinct !DILexicalBlock(scope: !1736, file: !139, line: 674, column: 9)
!1758 = !DILocation(line: 674, column: 9, scope: !1757)
!1759 = !DILocation(line: 674, column: 9, scope: !1757, atomGroup: 8, atomRank: 2)
!1760 = !DILocation(line: 674, column: 39, scope: !1757, atomGroup: 8, atomRank: 1)
!1761 = !DILocation(line: 674, column: 70, scope: !1757)
!1762 = !DILocation(line: 674, column: 42, scope: !1757)
!1763 = !DILocation(line: 674, column: 42, scope: !1757, atomGroup: 9, atomRank: 2)
!1764 = !DILocation(line: 674, column: 39, scope: !1757, atomGroup: 9, atomRank: 1)
!1765 = !DILocation(line: 677, column: 34, scope: !1766)
!1766 = distinct !DILexicalBlock(scope: !1736, file: !139, line: 677, column: 9)
!1767 = !DILocation(line: 677, column: 9, scope: !1766)
!1768 = !DILocation(line: 677, column: 9, scope: !1766, atomGroup: 11, atomRank: 2)
!1769 = !DILocation(line: 677, column: 9, scope: !1766, atomGroup: 11, atomRank: 1)
!1770 = !DILocation(line: 680, column: 37, scope: !1771)
!1771 = distinct !DILexicalBlock(scope: !1736, file: !139, line: 680, column: 9)
!1772 = !DILocation(line: 680, column: 9, scope: !1771)
!1773 = !DILocation(line: 680, column: 9, scope: !1771, atomGroup: 13, atomRank: 2)
!1774 = !DILocation(line: 680, column: 9, scope: !1771, atomGroup: 13, atomRank: 1)
!1775 = !DILocation(line: 683, column: 26, scope: !1776)
!1776 = distinct !DILexicalBlock(scope: !1736, file: !139, line: 683, column: 9)
!1777 = !DILocation(line: 683, column: 9, scope: !1776)
!1778 = !DILocation(line: 683, column: 9, scope: !1776, atomGroup: 15, atomRank: 2)
!1779 = !DILocation(line: 683, column: 9, scope: !1776, atomGroup: 15, atomRank: 1)
!1780 = !DILocation(line: 686, column: 15, scope: !1781)
!1781 = distinct !DILexicalBlock(scope: !1736, file: !139, line: 686, column: 9)
!1782 = !DILocation(line: 686, column: 21, scope: !1781)
!1783 = !DILocation(line: 686, column: 21, scope: !1781, atomGroup: 17, atomRank: 2)
!1784 = !DILocation(line: 686, column: 21, scope: !1781, atomGroup: 17, atomRank: 1)
!1785 = !DILocation(line: 689, column: 5, scope: !1736)
!1786 = !DILocation(line: 690, column: 21, scope: !1736)
!1787 = !DILocation(line: 690, column: 34, scope: !1736)
!1788 = !DILocation(line: 690, column: 20, scope: !1736)
!1789 = !DILocation(line: 690, column: 5, scope: !1736)
!1790 = !DILocation(line: 691, column: 24, scope: !1736)
!1791 = !DILocation(line: 691, column: 30, scope: !1736)
!1792 = !DILocation(line: 691, column: 5, scope: !1736)
!1793 = !DILocation(line: 692, column: 5, scope: !1736)
!1794 = !DILocation(line: 693, column: 1, scope: !1736)
!1795 = !DILocation(line: 693, column: 1, scope: !1736, atomGroup: 19, atomRank: 1)
!1796 = !DISubprogram(name: "BtlCharApi_IsHidden", scope: !139, file: !139, line: 143, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1797 = !DISubprogram(name: "BtlCharApi_IsCamShown", scope: !139, file: !139, line: 144, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1798 = !DISubprogram(name: "BtlCharApi_ObjTestFlagBit21", scope: !139, file: !139, line: 145, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1799 = !DISubprogram(name: "BtlCharApi_IsInTechnique", scope: !139, file: !139, line: 146, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1800 = !DISubprogram(name: "BtlCharApi_IsInRushSequence", scope: !139, file: !139, line: 147, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1801 = !DISubprogram(name: "EftGlow_IsActive", scope: !139, file: !139, line: 125, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1802 = !DISubprogram(name: "Vu0Cur_Push", scope: !139, file: !139, line: 111, type: !1803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1803 = !DISubroutineType(types: !1804)
!1804 = !{null}
!1805 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !139, file: !139, line: 112, type: !1806, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1806 = !DISubroutineType(types: !1807)
!1807 = !{null, !1193}
!1808 = !DISubprogram(name: "Vu0Cur_Pop", scope: !139, file: !139, line: 113, type: !1803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1809 = distinct !DISubprogram(name: "EftAuraMgr_Init", scope: !139, file: !139, line: 697, type: !1552, scopeLine: 697, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1810, keyInstructions: true)
!1810 = !{!1811, !1812, !1813, !1815, !1816, !1818, !1819, !1821, !1822, !1824}
!1811 = !DILocalVariable(name: "task", arg: 1, scope: !1809, file: !139, line: 697, type: !1514)
!1812 = !DILocalVariable(name: "i", scope: !1809, file: !139, line: 698, type: !9)
!1813 = !DILocalVariable(name: "__r2l5", scope: !1814, file: !139, line: 700, type: !127)
!1814 = distinct !DILexicalBlock(scope: !1809, file: !139, line: 700, column: 21)
!1815 = !DILocalVariable(name: "__r2l6", scope: !1814, file: !139, line: 700, type: !9)
!1816 = !DILocalVariable(name: "__r2l7", scope: !1817, file: !139, line: 708, type: !127)
!1817 = distinct !DILexicalBlock(scope: !1809, file: !139, line: 708, column: 61)
!1818 = !DILocalVariable(name: "__r2l8", scope: !1817, file: !139, line: 708, type: !9)
!1819 = !DILocalVariable(name: "__r2l9", scope: !1820, file: !139, line: 713, type: !127)
!1820 = distinct !DILexicalBlock(scope: !1809, file: !139, line: 713, column: 61)
!1821 = !DILocalVariable(name: "__r2l10", scope: !1820, file: !139, line: 713, type: !9)
!1822 = !DILocalVariable(name: "__r2l11", scope: !1823, file: !139, line: 715, type: !11)
!1823 = distinct !DILexicalBlock(scope: !1809, file: !139, line: 715, column: 60)
!1824 = !DILocalVariable(name: "__r2l12", scope: !1823, file: !139, line: 715, type: !9)
!1825 = !DILocation(line: 0, scope: !1809)
!1826 = !DILocation(line: 0, scope: !1814)
!1827 = !DILocation(line: 700, column: 88, scope: !1814, atomGroup: 3, atomRank: 2)
!1828 = !DILocation(line: 700, column: 111, scope: !1814, atomGroup: 1, atomRank: 2)
!1829 = !DILocation(line: 700, column: 20, scope: !1809, atomGroup: 1, atomRank: 2)
!1830 = !DILocation(line: 700, column: 18, scope: !1809, atomGroup: 1, atomRank: 1)
!1831 = !DILocation(line: 701, column: 5, scope: !1809)
!1832 = !DILocation(line: 702, column: 59, scope: !1809, atomGroup: 4, atomRank: 2)
!1833 = !DILocation(line: 702, column: 36, scope: !1809)
!1834 = !DILocation(line: 702, column: 57, scope: !1809, atomGroup: 4, atomRank: 1)
!1835 = !DILocation(line: 703, column: 93, scope: !1809)
!1836 = !DILocation(line: 703, column: 108, scope: !1809)
!1837 = !DILocation(line: 703, column: 114, scope: !1809, atomGroup: 5, atomRank: 2)
!1838 = !DILocation(line: 703, column: 51, scope: !1809)
!1839 = !DILocation(line: 703, column: 60, scope: !1809, atomGroup: 5, atomRank: 1)
!1840 = !DILocation(line: 704, column: 93, scope: !1809)
!1841 = !DILocation(line: 704, column: 108, scope: !1809)
!1842 = !DILocation(line: 704, column: 114, scope: !1809, atomGroup: 6, atomRank: 2)
!1843 = !DILocation(line: 704, column: 51, scope: !1809)
!1844 = !DILocation(line: 704, column: 60, scope: !1809, atomGroup: 6, atomRank: 1)
!1845 = !DILocation(line: 705, column: 36, scope: !1809)
!1846 = !DILocation(line: 705, column: 51, scope: !1809)
!1847 = !DILocation(line: 705, column: 61, scope: !1809, atomGroup: 7, atomRank: 1)
!1848 = !DILocation(line: 706, column: 36, scope: !1809)
!1849 = !DILocation(line: 706, column: 51, scope: !1809)
!1850 = !DILocation(line: 706, column: 61, scope: !1809, atomGroup: 8, atomRank: 1)
!1851 = !DILocation(line: 707, column: 36, scope: !1809)
!1852 = !DILocation(line: 707, column: 51, scope: !1809)
!1853 = !DILocation(line: 707, column: 61, scope: !1809, atomGroup: 9, atomRank: 1)
!1854 = !DILocation(line: 708, column: 116, scope: !1817)
!1855 = !DILocation(line: 708, column: 131, scope: !1817)
!1856 = !DILocation(line: 708, column: 140, scope: !1817, atomGroup: 11, atomRank: 2)
!1857 = !DILocation(line: 0, scope: !1817)
!1858 = !DILocation(line: 708, column: 187, scope: !1817, atomGroup: 12, atomRank: 2)
!1859 = !DILocation(line: 708, column: 210, scope: !1817, atomGroup: 10, atomRank: 2)
!1860 = !DILocation(line: 708, column: 60, scope: !1809, atomGroup: 10, atomRank: 2)
!1861 = !DILocation(line: 708, column: 36, scope: !1809)
!1862 = !DILocation(line: 708, column: 51, scope: !1809)
!1863 = !DILocation(line: 708, column: 58, scope: !1809, atomGroup: 10, atomRank: 1)
!1864 = !DILocation(line: 709, column: 43, scope: !1809)
!1865 = !DILocation(line: 709, column: 58, scope: !1809)
!1866 = !DILocation(line: 709, column: 12, scope: !1809)
!1867 = !DILocation(line: 709, column: 115, scope: !1809)
!1868 = !DILocation(line: 709, column: 124, scope: !1809)
!1869 = !DILocation(line: 709, column: 5, scope: !1809)
!1870 = !DILocation(line: 710, column: 36, scope: !1809)
!1871 = !DILocation(line: 710, column: 51, scope: !1809)
!1872 = !DILocation(line: 710, column: 61, scope: !1809, atomGroup: 13, atomRank: 1)
!1873 = !DILocation(line: 711, column: 36, scope: !1809)
!1874 = !DILocation(line: 711, column: 51, scope: !1809)
!1875 = !DILocation(line: 711, column: 61, scope: !1809, atomGroup: 14, atomRank: 1)
!1876 = !DILocation(line: 712, column: 36, scope: !1809)
!1877 = !DILocation(line: 712, column: 51, scope: !1809)
!1878 = !DILocation(line: 712, column: 61, scope: !1809, atomGroup: 15, atomRank: 1)
!1879 = !DILocation(line: 713, column: 116, scope: !1820)
!1880 = !DILocation(line: 713, column: 131, scope: !1820)
!1881 = !DILocation(line: 713, column: 140, scope: !1820, atomGroup: 17, atomRank: 2)
!1882 = !DILocation(line: 0, scope: !1820)
!1883 = !DILocation(line: 713, column: 188, scope: !1820, atomGroup: 18, atomRank: 2)
!1884 = !DILocation(line: 713, column: 211, scope: !1820, atomGroup: 16, atomRank: 2)
!1885 = !DILocation(line: 713, column: 60, scope: !1809, atomGroup: 16, atomRank: 2)
!1886 = !DILocation(line: 713, column: 36, scope: !1809)
!1887 = !DILocation(line: 713, column: 51, scope: !1809)
!1888 = !DILocation(line: 713, column: 58, scope: !1809, atomGroup: 16, atomRank: 1)
!1889 = !DILocation(line: 714, column: 43, scope: !1809)
!1890 = !DILocation(line: 714, column: 58, scope: !1809)
!1891 = !DILocation(line: 714, column: 12, scope: !1809)
!1892 = !DILocation(line: 714, column: 115, scope: !1809)
!1893 = !DILocation(line: 714, column: 124, scope: !1809)
!1894 = !DILocation(line: 714, column: 5, scope: !1809)
!1895 = !DILocation(line: 715, column: 116, scope: !1823)
!1896 = !DILocation(line: 715, column: 131, scope: !1823)
!1897 = !DILocation(line: 715, column: 137, scope: !1823, atomGroup: 20, atomRank: 2)
!1898 = !DILocation(line: 0, scope: !1823)
!1899 = !DILocation(line: 715, column: 166, scope: !1823, atomGroup: 21, atomRank: 2)
!1900 = !DILocation(line: 715, column: 189, scope: !1823, atomGroup: 19, atomRank: 2)
!1901 = !DILocation(line: 715, column: 59, scope: !1809, atomGroup: 19, atomRank: 2)
!1902 = !DILocation(line: 715, column: 36, scope: !1809)
!1903 = !DILocation(line: 715, column: 51, scope: !1809)
!1904 = !DILocation(line: 715, column: 57, scope: !1809, atomGroup: 19, atomRank: 1)
!1905 = !DILocation(line: 716, column: 43, scope: !1809)
!1906 = !DILocation(line: 716, column: 58, scope: !1809)
!1907 = !DILocation(line: 716, column: 12, scope: !1809)
!1908 = !DILocation(line: 716, column: 114, scope: !1809)
!1909 = !DILocation(line: 716, column: 120, scope: !1809)
!1910 = !DILocation(line: 716, column: 5, scope: !1809)
!1911 = !DILocation(line: 717, column: 65, scope: !1809, atomGroup: 22, atomRank: 3)
!1912 = !DILocation(line: 717, column: 65, scope: !1809, atomGroup: 22, atomRank: 2)
!1913 = !DILocation(line: 717, column: 36, scope: !1809)
!1914 = !DILocation(line: 717, column: 58, scope: !1809)
!1915 = !DILocation(line: 717, column: 63, scope: !1809, atomGroup: 22, atomRank: 1)
!1916 = !DILocation(line: 718, column: 65, scope: !1809, atomGroup: 23, atomRank: 3)
!1917 = !DILocation(line: 718, column: 65, scope: !1809, atomGroup: 23, atomRank: 2)
!1918 = !DILocation(line: 718, column: 36, scope: !1809)
!1919 = !DILocation(line: 718, column: 58, scope: !1809)
!1920 = !DILocation(line: 718, column: 63, scope: !1809, atomGroup: 23, atomRank: 1)
!1921 = !DILocation(line: 720, column: 58, scope: !1922)
!1922 = distinct !DILexicalBlock(scope: !1923, file: !139, line: 719, column: 29)
!1923 = distinct !DILexicalBlock(scope: !1809, file: !139, line: 719, column: 5)
!1924 = !DILocation(line: 720, column: 80, scope: !1922)
!1925 = !DILocation(line: 720, column: 26, scope: !1922)
!1926 = !DILocation(line: 720, column: 138, scope: !1922)
!1927 = !DILocation(line: 720, column: 85, scope: !1922)
!1928 = !DILocation(line: 720, column: 9, scope: !1922)
!1929 = !DILocation(line: 722, column: 58, scope: !1809, atomGroup: 29, atomRank: 3)
!1930 = !DILocation(line: 722, column: 58, scope: !1809, atomGroup: 29, atomRank: 2)
!1931 = !DILocation(line: 722, column: 36, scope: !1809)
!1932 = !DILocation(line: 722, column: 51, scope: !1809)
!1933 = !DILocation(line: 722, column: 56, scope: !1809, atomGroup: 29, atomRank: 1)
!1934 = !DILocation(line: 723, column: 95, scope: !1809)
!1935 = !DILocation(line: 723, column: 110, scope: !1809)
!1936 = !DILocation(line: 723, column: 110, scope: !1809, atomGroup: 30, atomRank: 2)
!1937 = !DILocation(line: 723, column: 62, scope: !1809, atomGroup: 31, atomRank: 1)
!1938 = !DILocation(line: 723, column: 17, scope: !1809, atomGroup: 30, atomRank: 1)
!1939 = !DILocation(line: 724, column: 67, scope: !1940)
!1940 = distinct !DILexicalBlock(scope: !1809, file: !139, line: 724, column: 5)
!1941 = !DILocation(line: 724, column: 19, scope: !1940, atomGroup: 383, atomRank: 1)
!1942 = !DILocation(line: 724, column: 5, scope: !1809, atomGroup: 384, atomRank: 1)
!1943 = !DILocation(line: 725, column: 55, scope: !1944)
!1944 = distinct !DILexicalBlock(scope: !1940, file: !139, line: 724, column: 79)
!1945 = !DILocation(line: 725, column: 9, scope: !1944)
!1946 = !DILocation(line: 725, column: 64, scope: !1944, atomGroup: 35, atomRank: 1)
!1947 = !DILocation(line: 724, column: 75, scope: !1940, atomGroup: 36, atomRank: 2)
!1948 = !DILocation(line: 724, column: 52, scope: !1940)
!1949 = !DILocation(line: 724, column: 19, scope: !1940, atomGroup: 33, atomRank: 1)
!1950 = !DILocation(line: 724, column: 5, scope: !1809, atomGroup: 34, atomRank: 1)
!1951 = distinct !{!1951, !1952, !1953}
!1952 = !DILocation(line: 724, column: 5, scope: !1809)
!1953 = !DILocation(line: 726, column: 5, scope: !1809)
!1954 = !DILocation(line: 727, column: 24, scope: !1809, atomGroup: 38, atomRank: 3)
!1955 = !DILocation(line: 727, column: 24, scope: !1809, atomGroup: 38, atomRank: 2)
!1956 = !DILocation(line: 727, column: 22, scope: !1809, atomGroup: 38, atomRank: 1)
!1957 = !DILocation(line: 728, column: 1, scope: !1809, atomGroup: 39, atomRank: 1)
!1958 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !139, file: !139, line: 129, type: !1205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1959 = !DISubprogram(name: "BtlPool_Alloc", scope: !139, file: !139, line: 130, type: !1960, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1960 = !DISubroutineType(types: !1961)
!1961 = !{!1183, !9, !9}
!1962 = !DISubprogram(name: "BtlScene_GetCharCount", scope: !139, file: !139, line: 133, type: !1205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1963 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !139, file: !139, line: 132, type: !1964, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1964 = !DISubroutineType(types: !1965)
!1965 = !{!1550, !9}
!1966 = !DISubprogram(name: "EftTexSet_Load32", scope: !139, file: !139, line: 122, type: !1967, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1967 = !DISubroutineType(types: !1968)
!1968 = !{null, !1969, !1550}
!1969 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 64)
!1970 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !139, file: !139, line: 136, type: !1971, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1971 = !DISubroutineType(types: !1972)
!1972 = !{!1183, !1514, !9, !9}
!1973 = distinct !DISubprogram(name: "EftAuraMgr_Term", scope: !139, file: !139, line: 731, type: !1803, scopeLine: 731, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1974, keyInstructions: true)
!1974 = !{!1975, !1977, !1978, !1980, !1981, !1983, !1984, !2006}
!1975 = !DILocalVariable(name: "__r2l13", scope: !1976, file: !139, line: 732, type: !136)
!1976 = distinct !DILexicalBlock(scope: !1973, file: !139, line: 732, column: 6)
!1977 = !DILocalVariable(name: "__r2l14", scope: !1976, file: !139, line: 732, type: !9)
!1978 = !DILocalVariable(name: "__r2l15", scope: !1979, file: !139, line: 733, type: !15)
!1979 = distinct !DILexicalBlock(scope: !1973, file: !139, line: 733, column: 6)
!1980 = !DILocalVariable(name: "__r2l16", scope: !1979, file: !139, line: 733, type: !9)
!1981 = !DILocalVariable(name: "__r2l17", scope: !1982, file: !139, line: 734, type: !71)
!1982 = distinct !DILexicalBlock(scope: !1973, file: !139, line: 734, column: 6)
!1983 = !DILocalVariable(name: "__r2l18", scope: !1982, file: !139, line: 734, type: !9)
!1984 = !DILocalVariable(name: "__r2l19", scope: !1985, file: !139, line: 735, type: !1986)
!1985 = distinct !DILexicalBlock(scope: !1973, file: !139, line: 735, column: 6)
!1986 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1987, size: 32)
!1987 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraPool", file: !17, line: 234, baseType: !1988)
!1988 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraPool", file: !17, line: 220, size: 5216, elements: !1989)
!1989 = !{!1990, !1991, !1992, !1993, !1994, !1995, !1996, !1997, !1998, !1999, !2000, !2001, !2005}
!1990 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1988, file: !17, line: 221, baseType: !9, size: 32)
!1991 = !DIDerivedType(tag: DW_TAG_member, name: "flameMax", scope: !1988, file: !17, line: 222, baseType: !9, size: 32, offset: 32)
!1992 = !DIDerivedType(tag: DW_TAG_member, name: "sparkMax", scope: !1988, file: !17, line: 223, baseType: !9, size: 32, offset: 64)
!1993 = !DIDerivedType(tag: DW_TAG_member, name: "flames", scope: !1988, file: !17, line: 224, baseType: !15, size: 32, offset: 96)
!1994 = !DIDerivedType(tag: DW_TAG_member, name: "flameFree", scope: !1988, file: !17, line: 225, baseType: !15, size: 32, offset: 128)
!1995 = !DIDerivedType(tag: DW_TAG_member, name: "flameUsed", scope: !1988, file: !17, line: 226, baseType: !15, size: 32, offset: 160)
!1996 = !DIDerivedType(tag: DW_TAG_member, name: "sparks", scope: !1988, file: !17, line: 227, baseType: !71, size: 32, offset: 192)
!1997 = !DIDerivedType(tag: DW_TAG_member, name: "sparkFree", scope: !1988, file: !17, line: 228, baseType: !71, size: 32, offset: 224)
!1998 = !DIDerivedType(tag: DW_TAG_member, name: "sparkUsed", scope: !1988, file: !17, line: 229, baseType: !71, size: 32, offset: 256)
!1999 = !DIDerivedType(tag: DW_TAG_member, name: "flameNext", scope: !1988, file: !17, line: 230, baseType: !9, size: 32, offset: 288)
!2000 = !DIDerivedType(tag: DW_TAG_member, name: "sparkNext", scope: !1988, file: !17, line: 231, baseType: !9, size: 32, offset: 320)
!2001 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !1988, file: !17, line: 232, baseType: !2002, size: 4832, offset: 352)
!2002 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 4832, elements: !2003)
!2003 = !{!2004}
!2004 = !DISubrange(count: 604)
!2005 = !DIDerivedType(tag: DW_TAG_member, name: "sparkTex", scope: !1988, file: !17, line: 233, baseType: !9, size: 32, offset: 5184)
!2006 = !DILocalVariable(name: "__r2l20", scope: !1985, file: !139, line: 735, type: !9)
!2007 = !DILocation(line: 732, column: 62, scope: !1976)
!2008 = !DILocation(line: 732, column: 77, scope: !1976)
!2009 = !DILocation(line: 732, column: 77, scope: !1976, atomGroup: 1, atomRank: 2)
!2010 = !DILocation(line: 0, scope: !1976)
!2011 = !DILocation(line: 732, column: 108, scope: !1976, atomGroup: 2, atomRank: 2)
!2012 = !DILocation(line: 732, column: 153, scope: !1976)
!2013 = !DILocation(line: 732, column: 131, scope: !1976)
!2014 = !DILocation(line: 733, column: 62, scope: !1979)
!2015 = !DILocation(line: 733, column: 77, scope: !1979)
!2016 = !DILocation(line: 733, column: 77, scope: !1979, atomGroup: 3, atomRank: 2)
!2017 = !DILocation(line: 0, scope: !1979)
!2018 = !DILocation(line: 733, column: 109, scope: !1979, atomGroup: 4, atomRank: 2)
!2019 = !DILocation(line: 733, column: 154, scope: !1979)
!2020 = !DILocation(line: 733, column: 132, scope: !1979)
!2021 = !DILocation(line: 734, column: 62, scope: !1982)
!2022 = !DILocation(line: 734, column: 77, scope: !1982)
!2023 = !DILocation(line: 734, column: 77, scope: !1982, atomGroup: 5, atomRank: 2)
!2024 = !DILocation(line: 0, scope: !1982)
!2025 = !DILocation(line: 734, column: 109, scope: !1982, atomGroup: 6, atomRank: 2)
!2026 = !DILocation(line: 734, column: 154, scope: !1982)
!2027 = !DILocation(line: 734, column: 132, scope: !1982)
!2028 = !DILocation(line: 735, column: 31, scope: !1985, atomGroup: 7, atomRank: 2)
!2029 = !DILocation(line: 0, scope: !1985)
!2030 = !DILocation(line: 735, column: 69, scope: !1985, atomGroup: 8, atomRank: 2)
!2031 = !DILocation(line: 735, column: 114, scope: !1985)
!2032 = !DILocation(line: 735, column: 92, scope: !1985)
!2033 = !DILocation(line: 736, column: 18, scope: !1973, atomGroup: 9, atomRank: 1)
!2034 = !DILocation(line: 737, column: 1, scope: !1973, atomGroup: 10, atomRank: 1)
!2035 = !DISubprogram(name: "BtlPool_Free", scope: !139, file: !139, line: 131, type: !2036, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2036 = !DISubroutineType(types: !2037)
!2037 = !{null, !9, !1183}
!2038 = distinct !DISubprogram(name: "EftAuraMgr_Update", scope: !139, file: !139, line: 741, type: !1803, scopeLine: 741, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2039, keyInstructions: true)
!2039 = !{!2040, !2041, !2045, !2046}
!2040 = !DILocalVariable(name: "i", scope: !2038, file: !139, line: 742, type: !9)
!2041 = !DILocalVariable(name: "__r2l21", scope: !2042, file: !139, line: 758, type: !9)
!2042 = distinct !DILexicalBlock(scope: !2043, file: !139, line: 758, column: 10)
!2043 = distinct !DILexicalBlock(scope: !2044, file: !139, line: 756, column: 79)
!2044 = distinct !DILexicalBlock(scope: !2038, file: !139, line: 756, column: 5)
!2045 = !DILocalVariable(name: "__r2l22", scope: !2042, file: !139, line: 758, type: !9)
!2046 = !DILocalVariable(name: "__r2l23", scope: !2042, file: !139, line: 758, type: !9)
!2047 = !DILocation(line: 0, scope: !2038)
!2048 = !DILocation(line: 745, column: 40, scope: !2049)
!2049 = distinct !DILexicalBlock(scope: !2050, file: !139, line: 744, column: 29)
!2050 = distinct !DILexicalBlock(scope: !2038, file: !139, line: 744, column: 5)
!2051 = !DILocation(line: 745, column: 55, scope: !2049)
!2052 = !DILocation(line: 745, column: 68, scope: !2049, atomGroup: 4, atomRank: 1)
!2053 = !DILocation(line: 745, column: 9, scope: !2049)
!2054 = !DILocation(line: 745, column: 68, scope: !2049, atomGroup: 392, atomRank: 1)
!2055 = !DILocation(line: 747, column: 10, scope: !2056)
!2056 = distinct !DILexicalBlock(scope: !2038, file: !139, line: 747, column: 9)
!2057 = !DILocation(line: 747, column: 10, scope: !2056, atomGroup: 7, atomRank: 2)
!2058 = !DILocation(line: 747, column: 9, scope: !2056, atomGroup: 7, atomRank: 1)
!2059 = !DILocation(line: 748, column: 40, scope: !2060)
!2060 = distinct !DILexicalBlock(scope: !2056, file: !139, line: 747, column: 30)
!2061 = !DILocation(line: 748, column: 55, scope: !2060)
!2062 = !DILocation(line: 748, column: 65, scope: !2060, atomGroup: 8, atomRank: 1)
!2063 = !DILocation(line: 749, column: 5, scope: !2060)
!2064 = !DILocation(line: 750, column: 40, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !2038, file: !139, line: 750, column: 9)
!2066 = !DILocation(line: 750, column: 55, scope: !2065)
!2067 = !DILocation(line: 750, column: 9, scope: !2065, atomGroup: 9, atomRank: 2)
!2068 = !DILocation(line: 750, column: 9, scope: !2065, atomGroup: 9, atomRank: 1)
!2069 = !DILocation(line: 751, column: 13, scope: !2070)
!2070 = distinct !DILexicalBlock(scope: !2071, file: !139, line: 751, column: 13)
!2071 = distinct !DILexicalBlock(scope: !2065, file: !139, line: 750, column: 66)
!2072 = !DILocation(line: 751, column: 13, scope: !2070, atomGroup: 10, atomRank: 2)
!2073 = !DILocation(line: 756, column: 52, scope: !2044)
!2074 = !DILocation(line: 751, column: 13, scope: !2070, atomGroup: 10, atomRank: 1)
!2075 = !DILocation(line: 752, column: 59, scope: !2076)
!2076 = distinct !DILexicalBlock(scope: !2070, file: !139, line: 751, column: 33)
!2077 = !DILocation(line: 752, column: 67, scope: !2076, atomGroup: 11, atomRank: 1)
!2078 = !DILocation(line: 753, column: 44, scope: !2076)
!2079 = !DILocation(line: 753, column: 59, scope: !2076)
!2080 = !DILocation(line: 753, column: 69, scope: !2076, atomGroup: 12, atomRank: 1)
!2081 = !DILocation(line: 754, column: 9, scope: !2076)
!2082 = !DILocation(line: 756, column: 67, scope: !2044)
!2083 = !DILocation(line: 756, column: 19, scope: !2044, atomGroup: 390, atomRank: 1)
!2084 = !DILocation(line: 756, column: 5, scope: !2038, atomGroup: 391, atomRank: 1)
!2085 = !DILocation(line: 758, column: 35, scope: !2042, atomGroup: 16, atomRank: 2)
!2086 = !DILocation(line: 0, scope: !2042)
!2087 = !DILocation(line: 758, column: 116, scope: !2042)
!2088 = !DILocation(line: 758, column: 131, scope: !2042)
!2089 = !DILocation(line: 758, column: 131, scope: !2042, atomGroup: 17, atomRank: 2)
!2090 = !DILocalVariable(name: "objId", arg: 1, scope: !2091, file: !139, line: 471, type: !9)
!2091 = distinct !DISubprogram(name: "Port_EftAuraRefreshLightning", scope: !139, file: !139, line: 471, type: !2092, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2094, keyInstructions: true)
!2092 = !DISubroutineType(types: !2093)
!2093 = !{null, !9, !9, !9}
!2094 = !{!2090, !2095, !2096}
!2095 = !DILocalVariable(name: "started", arg: 2, scope: !2091, file: !139, line: 471, type: !9)
!2096 = !DILocalVariable(name: "modelNew", arg: 3, scope: !2091, file: !139, line: 471, type: !9)
!2097 = !DILocation(line: 0, scope: !2091, inlinedAt: !2098)
!2098 = distinct !DILocation(line: 758, column: 168, scope: !2042)
!2099 = !DILocation(line: 475, column: 9, scope: !2100, inlinedAt: !2098, atomGroup: 1, atomRank: 2)
!2100 = distinct !DILexicalBlock(scope: !2091, file: !139, line: 475, column: 8)
!2101 = !DILocation(line: 475, column: 16, scope: !2100, inlinedAt: !2098, atomGroup: 1, atomRank: 1)
!2102 = !DILocation(line: 475, column: 28, scope: !2100, inlinedAt: !2098)
!2103 = !DILocation(line: 475, column: 28, scope: !2100, inlinedAt: !2098, atomGroup: 3, atomRank: 2)
!2104 = !DILocation(line: 475, column: 26, scope: !2100, inlinedAt: !2098, atomGroup: 3, atomRank: 1)
!2105 = !DILocation(line: 0, scope: !1302, inlinedAt: !2106)
!2106 = distinct !DILocation(line: 475, column: 56, scope: !2100, inlinedAt: !2098)
!2107 = !DILocation(line: 459, column: 15, scope: !1302, inlinedAt: !2106, atomGroup: 1, atomRank: 2)
!2108 = !DILocation(line: 461, column: 51, scope: !1311, inlinedAt: !2106)
!2109 = !DILocation(line: 463, column: 15, scope: !1313, inlinedAt: !2106)
!2110 = !DILocation(line: 463, column: 15, scope: !1313, inlinedAt: !2106, atomGroup: 2, atomRank: 2)
!2111 = !DILocation(line: 463, column: 15, scope: !1313, inlinedAt: !2106, atomGroup: 2, atomRank: 1)
!2112 = !DILocation(line: 464, column: 9, scope: !1317, inlinedAt: !2106)
!2113 = !DILocation(line: 465, column: 5, scope: !1317, inlinedAt: !2106)
!2114 = !DILocation(line: 466, column: 9, scope: !1320, inlinedAt: !2106)
!2115 = !DILocation(line: 756, column: 75, scope: !2044, atomGroup: 19, atomRank: 2)
!2116 = !DILocation(line: 756, column: 19, scope: !2044, atomGroup: 14, atomRank: 1)
!2117 = !DILocation(line: 756, column: 5, scope: !2038, atomGroup: 15, atomRank: 1)
!2118 = distinct !{!2118, !2119, !2120}
!2119 = !DILocation(line: 756, column: 5, scope: !2038)
!2120 = !DILocation(line: 764, column: 5, scope: !2038)
!2121 = !DILocation(line: 765, column: 51, scope: !2038)
!2122 = !DILocation(line: 765, column: 59, scope: !2038, atomGroup: 21, atomRank: 1)
!2123 = !DILocation(line: 766, column: 1, scope: !2038, atomGroup: 22, atomRank: 1)
!2124 = !DISubprogram(name: "BtlStage_IsReady", scope: !139, file: !139, line: 135, type: !1205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2125 = distinct !DISubprogram(name: "EftAuraMgr_Stub", scope: !139, file: !139, line: 769, type: !1803, scopeLine: 769, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2126 = !DILocation(line: 770, column: 1, scope: !2125, atomGroup: 1, atomRank: 1)
!2127 = distinct !DISubprogram(name: "EftAura_Request", scope: !139, file: !139, line: 774, type: !2128, scopeLine: 774, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2130, keyInstructions: true)
!2128 = !DISubroutineType(types: !2129)
!2129 = !{!9, !9, !9}
!2130 = !{!2131, !2132, !2133, !2134, !2136}
!2131 = !DILocalVariable(name: "objId", arg: 1, scope: !2127, file: !139, line: 774, type: !9)
!2132 = !DILocalVariable(name: "variant", arg: 2, scope: !2127, file: !139, line: 774, type: !9)
!2133 = !DILocalVariable(name: "arg", scope: !2127, file: !139, line: 775, type: !330)
!2134 = !DILocalVariable(name: "task", scope: !2127, file: !139, line: 776, type: !2135)
!2135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1515, size: 32)
!2136 = !DILocalVariable(name: "aura", scope: !2127, file: !139, line: 777, type: !300)
!2137 = distinct !DIAssignID()
!2138 = !DILocation(line: 0, scope: !2127)
!2139 = !DILocation(line: 775, column: 5, scope: !2127)
!2140 = !DILocation(line: 779, column: 40, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2127, file: !139, line: 779, column: 9)
!2142 = !DILocation(line: 779, column: 55, scope: !2141)
!2143 = !DILocation(line: 779, column: 9, scope: !2141)
!2144 = !DILocation(line: 779, column: 68, scope: !2141, atomGroup: 1, atomRank: 2)
!2145 = !DILocation(line: 779, column: 68, scope: !2141, atomGroup: 1, atomRank: 1)
!2146 = !DILocation(line: 780, column: 19, scope: !2147, atomGroup: 2, atomRank: 1)
!2147 = distinct !DILexicalBlock(scope: !2141, file: !139, line: 779, column: 74)
!2148 = distinct !DIAssignID()
!2149 = !DILocation(line: 781, column: 13, scope: !2147)
!2150 = !DILocation(line: 781, column: 21, scope: !2147, atomGroup: 3, atomRank: 1)
!2151 = distinct !DIAssignID()
!2152 = !DILocation(line: 782, column: 36, scope: !2147)
!2153 = !DILocation(line: 782, column: 16, scope: !2147, atomGroup: 4, atomRank: 3)
!2154 = !DILocation(line: 782, column: 16, scope: !2147, atomGroup: 4, atomRank: 2)
!2155 = !DILocation(line: 783, column: 18, scope: !2156, atomGroup: 5, atomRank: 2)
!2156 = distinct !DILexicalBlock(scope: !2147, file: !139, line: 783, column: 13)
!2157 = !DILocation(line: 783, column: 18, scope: !2156, atomGroup: 5, atomRank: 1)
!2158 = !DILocation(line: 784, column: 44, scope: !2159)
!2159 = distinct !DILexicalBlock(scope: !2156, file: !139, line: 783, column: 24)
!2160 = !DILocation(line: 784, column: 59, scope: !2159)
!2161 = !DILocation(line: 784, column: 13, scope: !2159)
!2162 = !DILocation(line: 784, column: 72, scope: !2159, atomGroup: 6, atomRank: 1)
!2163 = !DILocation(line: 788, column: 5, scope: !2147)
!2164 = !DILocation(line: 789, column: 76, scope: !2165)
!2165 = distinct !DILexicalBlock(scope: !2141, file: !139, line: 788, column: 12)
!2166 = !DILocation(line: 789, column: 76, scope: !2165, atomGroup: 8, atomRank: 2)
!2167 = !DILocation(line: 790, column: 15, scope: !2165)
!2168 = !DILocation(line: 790, column: 19, scope: !2165)
!2169 = !DILocation(line: 790, column: 27, scope: !2165, atomGroup: 9, atomRank: 1)
!2170 = !DILocation(line: 791, column: 23, scope: !2165)
!2171 = !DILocation(line: 791, column: 56, scope: !2165)
!2172 = !DILocation(line: 791, column: 9, scope: !2165)
!2173 = !DILocation(line: 794, column: 1, scope: !2127)
!2174 = !DILocation(line: 794, column: 1, scope: !2127, atomGroup: 11, atomRank: 1)
!2175 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !139, file: !139, line: 137, type: !2176, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2176 = !DISubroutineType(types: !2177)
!2177 = !{!1514, !1183, !1183, !1183}
!2178 = distinct !DISubprogram(name: "EftAura_Stop", scope: !139, file: !139, line: 798, type: !2128, scopeLine: 798, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2179, keyInstructions: true)
!2179 = !{!2180, !2181, !2182, !2183}
!2180 = !DILocalVariable(name: "objId", arg: 1, scope: !2178, file: !139, line: 798, type: !9)
!2181 = !DILocalVariable(name: "variant", arg: 2, scope: !2178, file: !139, line: 798, type: !9)
!2182 = !DILocalVariable(name: "task", scope: !2178, file: !139, line: 799, type: !2135)
!2183 = !DILocalVariable(name: "aura", scope: !2178, file: !139, line: 800, type: !300)
!2184 = !DILocation(line: 0, scope: !2178)
!2185 = !DILocation(line: 799, column: 69, scope: !2178)
!2186 = !DILocation(line: 799, column: 84, scope: !2178)
!2187 = !DILocation(line: 799, column: 38, scope: !2178)
!2188 = !DILocation(line: 799, column: 38, scope: !2178, atomGroup: 1, atomRank: 2)
!2189 = !DILocation(line: 802, column: 14, scope: !2190, atomGroup: 2, atomRank: 2)
!2190 = distinct !DILexicalBlock(scope: !2178, file: !139, line: 802, column: 9)
!2191 = !DILocation(line: 802, column: 14, scope: !2190, atomGroup: 2, atomRank: 1)
!2192 = !DILocation(line: 803, column: 22, scope: !2193)
!2193 = distinct !DILexicalBlock(scope: !2190, file: !139, line: 802, column: 20)
!2194 = !DILocation(line: 803, column: 22, scope: !2193, atomGroup: 3, atomRank: 2)
!2195 = !DILocation(line: 804, column: 21, scope: !2196)
!2196 = distinct !DILexicalBlock(scope: !2193, file: !139, line: 804, column: 13)
!2197 = !DILocation(line: 804, column: 27, scope: !2196)
!2198 = !DILocation(line: 804, column: 27, scope: !2196, atomGroup: 4, atomRank: 2)
!2199 = !DILocation(line: 804, column: 13, scope: !2196, atomGroup: 4, atomRank: 1)
!2200 = !DILocation(line: 807, column: 19, scope: !2201)
!2201 = distinct !DILexicalBlock(scope: !2193, file: !139, line: 807, column: 13)
!2202 = !DILocation(line: 807, column: 24, scope: !2201, atomGroup: 6, atomRank: 2)
!2203 = !DILocation(line: 807, column: 24, scope: !2201, atomGroup: 6, atomRank: 1)
!2204 = !DILocation(line: 810, column: 21, scope: !2205, atomGroup: 8, atomRank: 2)
!2205 = distinct !DILexicalBlock(scope: !2193, file: !139, line: 810, column: 13)
!2206 = !DILocation(line: 0, scope: !2205)
!2207 = !DILocation(line: 810, column: 21, scope: !2205, atomGroup: 8, atomRank: 1)
!2208 = !DILocation(line: 811, column: 17, scope: !2209, atomGroup: 9, atomRank: 1)
!2209 = distinct !DILexicalBlock(scope: !2210, file: !139, line: 811, column: 17)
!2210 = distinct !DILexicalBlock(scope: !2205, file: !139, line: 810, column: 27)
!2211 = !DILocation(line: 812, column: 28, scope: !2212, atomGroup: 10, atomRank: 1)
!2212 = distinct !DILexicalBlock(scope: !2209, file: !139, line: 811, column: 40)
!2213 = !DILocation(line: 813, column: 23, scope: !2212)
!2214 = !DILocation(line: 813, column: 29, scope: !2212, atomGroup: 11, atomRank: 1)
!2215 = !DILocation(line: 814, column: 23, scope: !2212)
!2216 = !DILocation(line: 814, column: 33, scope: !2212, atomGroup: 12, atomRank: 1)
!2217 = !DILocation(line: 815, column: 13, scope: !2212)
!2218 = !DILocation(line: 817, column: 29, scope: !2219, atomGroup: 13, atomRank: 1)
!2219 = distinct !DILexicalBlock(scope: !2220, file: !139, line: 817, column: 17)
!2220 = distinct !DILexicalBlock(scope: !2205, file: !139, line: 816, column: 16)
!2221 = !DILocation(line: 818, column: 29, scope: !2222, atomGroup: 14, atomRank: 2)
!2222 = distinct !DILexicalBlock(scope: !2219, file: !139, line: 817, column: 37)
!2223 = !DILocation(line: 818, column: 29, scope: !2222, atomGroup: 14, atomRank: 1)
!2224 = !DILocation(line: 819, column: 13, scope: !2222)
!2225 = !DILocation(line: 823, column: 1, scope: !2178, atomGroup: 16, atomRank: 1)
!2226 = distinct !DISubprogram(name: "EftAura_Kill", scope: !139, file: !139, line: 826, type: !1323, scopeLine: 826, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2227, keyInstructions: true)
!2227 = !{!2228, !2229, !2230}
!2228 = !DILocalVariable(name: "objId", arg: 1, scope: !2226, file: !139, line: 826, type: !9)
!2229 = !DILocalVariable(name: "task", scope: !2226, file: !139, line: 827, type: !2135)
!2230 = !DILocalVariable(name: "aura", scope: !2226, file: !139, line: 828, type: !300)
!2231 = !DILocation(line: 0, scope: !2226)
!2232 = !DILocation(line: 827, column: 69, scope: !2226)
!2233 = !DILocation(line: 827, column: 84, scope: !2226)
!2234 = !DILocation(line: 827, column: 38, scope: !2226)
!2235 = !DILocation(line: 827, column: 38, scope: !2226, atomGroup: 1, atomRank: 2)
!2236 = !DILocation(line: 830, column: 14, scope: !2237, atomGroup: 2, atomRank: 2)
!2237 = distinct !DILexicalBlock(scope: !2226, file: !139, line: 830, column: 9)
!2238 = !DILocation(line: 830, column: 14, scope: !2237, atomGroup: 2, atomRank: 1)
!2239 = !DILocation(line: 831, column: 22, scope: !2240)
!2240 = distinct !DILexicalBlock(scope: !2237, file: !139, line: 830, column: 20)
!2241 = !DILocation(line: 831, column: 22, scope: !2240, atomGroup: 3, atomRank: 2)
!2242 = !DILocation(line: 832, column: 21, scope: !2243)
!2243 = distinct !DILexicalBlock(scope: !2240, file: !139, line: 832, column: 13)
!2244 = !DILocation(line: 832, column: 27, scope: !2243)
!2245 = !DILocation(line: 832, column: 27, scope: !2243, atomGroup: 4, atomRank: 2)
!2246 = !DILocation(line: 832, column: 13, scope: !2243, atomGroup: 4, atomRank: 1)
!2247 = !DILocation(line: 835, column: 21, scope: !2240, atomGroup: 6, atomRank: 1)
!2248 = !DILocation(line: 836, column: 5, scope: !2240)
!2249 = !DILocation(line: 838, column: 1, scope: !2226, atomGroup: 8, atomRank: 1)
!2250 = distinct !DISubprogram(name: "EftAura_SetLevel", scope: !139, file: !139, line: 841, type: !2251, scopeLine: 841, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2253, keyInstructions: true)
!2251 = !DISubroutineType(types: !2252)
!2252 = !{null, !9, !32}
!2253 = !{!2254, !2255, !2256}
!2254 = !DILocalVariable(name: "objId", arg: 1, scope: !2250, file: !139, line: 841, type: !9)
!2255 = !DILocalVariable(name: "level", arg: 2, scope: !2250, file: !139, line: 841, type: !32)
!2256 = !DILocalVariable(name: "task", scope: !2250, file: !139, line: 842, type: !2135)
!2257 = !DILocation(line: 0, scope: !2250)
!2258 = !DILocation(line: 844, column: 9, scope: !2259)
!2259 = distinct !DILexicalBlock(scope: !2250, file: !139, line: 844, column: 9)
!2260 = !DILocation(line: 844, column: 22, scope: !2259, atomGroup: 1, atomRank: 2)
!2261 = !DILocation(line: 844, column: 22, scope: !2259, atomGroup: 1, atomRank: 1)
!2262 = !DILocation(line: 845, column: 62, scope: !2263)
!2263 = distinct !DILexicalBlock(scope: !2259, file: !139, line: 844, column: 28)
!2264 = !DILocation(line: 845, column: 16, scope: !2263)
!2265 = !DILocation(line: 845, column: 16, scope: !2263, atomGroup: 2, atomRank: 2)
!2266 = !DILocation(line: 846, column: 18, scope: !2267, atomGroup: 3, atomRank: 2)
!2267 = distinct !DILexicalBlock(scope: !2263, file: !139, line: 846, column: 13)
!2268 = !DILocation(line: 846, column: 18, scope: !2267, atomGroup: 3, atomRank: 1)
!2269 = !DILocation(line: 847, column: 51, scope: !2270)
!2270 = distinct !DILexicalBlock(scope: !2267, file: !139, line: 846, column: 24)
!2271 = !DILocation(line: 847, column: 58, scope: !2270)
!2272 = !DILocation(line: 847, column: 64, scope: !2270, atomGroup: 4, atomRank: 1)
!2273 = !DILocation(line: 848, column: 9, scope: !2270)
!2274 = !DILocation(line: 850, column: 1, scope: !2250, atomGroup: 5, atomRank: 1)
!2275 = distinct !DISubprogram(name: "EftAura_IsVisible", scope: !139, file: !139, line: 853, type: !1323, scopeLine: 853, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2276, keyInstructions: true)
!2276 = !{!2277, !2278, !2279, !2280}
!2277 = !DILocalVariable(name: "objId", arg: 1, scope: !2275, file: !139, line: 853, type: !9)
!2278 = !DILocalVariable(name: "ret", scope: !2275, file: !139, line: 854, type: !9)
!2279 = !DILocalVariable(name: "task", scope: !2275, file: !139, line: 855, type: !2135)
!2280 = !DILocalVariable(name: "aura", scope: !2275, file: !139, line: 856, type: !300)
!2281 = !DILocation(line: 0, scope: !2275)
!2282 = !DILocation(line: 858, column: 9, scope: !2283)
!2283 = distinct !DILexicalBlock(scope: !2275, file: !139, line: 858, column: 9)
!2284 = !DILocation(line: 858, column: 22, scope: !2283, atomGroup: 2, atomRank: 2)
!2285 = !DILocation(line: 858, column: 22, scope: !2283, atomGroup: 2, atomRank: 1)
!2286 = !DILocation(line: 861, column: 58, scope: !2275)
!2287 = !DILocation(line: 861, column: 12, scope: !2275)
!2288 = !DILocation(line: 861, column: 12, scope: !2275, atomGroup: 4, atomRank: 2)
!2289 = !DILocation(line: 862, column: 14, scope: !2290, atomGroup: 5, atomRank: 2)
!2290 = distinct !DILexicalBlock(scope: !2275, file: !139, line: 862, column: 9)
!2291 = !DILocation(line: 862, column: 14, scope: !2290, atomGroup: 5, atomRank: 1)
!2292 = !DILocation(line: 863, column: 22, scope: !2293)
!2293 = distinct !DILexicalBlock(scope: !2290, file: !139, line: 862, column: 20)
!2294 = !DILocation(line: 863, column: 22, scope: !2293, atomGroup: 6, atomRank: 2)
!2295 = !DILocation(line: 864, column: 19, scope: !2296)
!2296 = distinct !DILexicalBlock(scope: !2293, file: !139, line: 864, column: 13)
!2297 = !DILocation(line: 864, column: 25, scope: !2296)
!2298 = !DILocation(line: 864, column: 25, scope: !2296, atomGroup: 7, atomRank: 2)
!2299 = !DILocation(line: 864, column: 25, scope: !2296, atomGroup: 7, atomRank: 1)
!2300 = !DILocation(line: 865, column: 25, scope: !2301)
!2301 = distinct !DILexicalBlock(scope: !2302, file: !139, line: 865, column: 17)
!2302 = distinct !DILexicalBlock(scope: !2296, file: !139, line: 864, column: 30)
!2303 = !DILocation(line: 865, column: 31, scope: !2301, atomGroup: 8, atomRank: 2)
!2304 = !DILocation(line: 865, column: 17, scope: !2301, atomGroup: 8, atomRank: 1)
!2305 = !DILocation(line: 867, column: 13, scope: !2306)
!2306 = distinct !DILexicalBlock(scope: !2301, file: !139, line: 865, column: 43)
!2307 = !DILocation(line: 871, column: 1, scope: !2275, atomGroup: 11, atomRank: 1)
!2308 = distinct !DISubprogram(name: "EftAura_IsBurstRising", scope: !139, file: !139, line: 874, type: !1323, scopeLine: 874, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2309, keyInstructions: true)
!2309 = !{!2310, !2311, !2312, !2313}
!2310 = !DILocalVariable(name: "objId", arg: 1, scope: !2308, file: !139, line: 874, type: !9)
!2311 = !DILocalVariable(name: "ret", scope: !2308, file: !139, line: 875, type: !9)
!2312 = !DILocalVariable(name: "task", scope: !2308, file: !139, line: 876, type: !2135)
!2313 = !DILocalVariable(name: "aura", scope: !2308, file: !139, line: 877, type: !300)
!2314 = !DILocation(line: 0, scope: !2308)
!2315 = !DILocation(line: 879, column: 9, scope: !2316)
!2316 = distinct !DILexicalBlock(scope: !2308, file: !139, line: 879, column: 9)
!2317 = !DILocation(line: 879, column: 22, scope: !2316, atomGroup: 2, atomRank: 2)
!2318 = !DILocation(line: 879, column: 22, scope: !2316, atomGroup: 2, atomRank: 1)
!2319 = !DILocation(line: 882, column: 58, scope: !2308)
!2320 = !DILocation(line: 882, column: 12, scope: !2308)
!2321 = !DILocation(line: 882, column: 12, scope: !2308, atomGroup: 4, atomRank: 2)
!2322 = !DILocation(line: 883, column: 14, scope: !2323, atomGroup: 5, atomRank: 2)
!2323 = distinct !DILexicalBlock(scope: !2308, file: !139, line: 883, column: 9)
!2324 = !DILocation(line: 883, column: 14, scope: !2323, atomGroup: 5, atomRank: 1)
!2325 = !DILocation(line: 884, column: 22, scope: !2326)
!2326 = distinct !DILexicalBlock(scope: !2323, file: !139, line: 883, column: 20)
!2327 = !DILocation(line: 884, column: 22, scope: !2326, atomGroup: 6, atomRank: 2)
!2328 = !DILocation(line: 885, column: 19, scope: !2329)
!2329 = distinct !DILexicalBlock(scope: !2326, file: !139, line: 885, column: 13)
!2330 = !DILocation(line: 885, column: 25, scope: !2329)
!2331 = !DILocation(line: 885, column: 25, scope: !2329, atomGroup: 7, atomRank: 2)
!2332 = !DILocation(line: 885, column: 25, scope: !2329, atomGroup: 7, atomRank: 1)
!2333 = !DILocation(line: 886, column: 25, scope: !2334)
!2334 = distinct !DILexicalBlock(scope: !2335, file: !139, line: 886, column: 17)
!2335 = distinct !DILexicalBlock(scope: !2329, file: !139, line: 885, column: 30)
!2336 = !DILocation(line: 886, column: 31, scope: !2334, atomGroup: 8, atomRank: 2)
!2337 = !DILocation(line: 886, column: 17, scope: !2334, atomGroup: 8, atomRank: 1)
!2338 = !DILocation(line: 887, column: 29, scope: !2339)
!2339 = distinct !DILexicalBlock(scope: !2334, file: !139, line: 886, column: 43)
!2340 = !DILocation(line: 887, column: 35, scope: !2339, atomGroup: 9, atomRank: 3)
!2341 = !DILocation(line: 887, column: 35, scope: !2339, atomGroup: 9, atomRank: 2)
!2342 = !DILocation(line: 888, column: 13, scope: !2339)
!2343 = !DILocation(line: 892, column: 1, scope: !2308, atomGroup: 11, atomRank: 1)
!2344 = distinct !DISubprogram(name: "EftAura_StartBurst", scope: !139, file: !139, line: 895, type: !1323, scopeLine: 895, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2345, keyInstructions: true)
!2345 = !{!2346, !2347, !2348}
!2346 = !DILocalVariable(name: "objId", arg: 1, scope: !2344, file: !139, line: 895, type: !9)
!2347 = !DILocalVariable(name: "task", scope: !2344, file: !139, line: 896, type: !2135)
!2348 = !DILocalVariable(name: "aura", scope: !2344, file: !139, line: 897, type: !300)
!2349 = !DILocation(line: 0, scope: !2344)
!2350 = !DILocation(line: 896, column: 69, scope: !2344)
!2351 = !DILocation(line: 896, column: 84, scope: !2344)
!2352 = !DILocation(line: 896, column: 38, scope: !2344)
!2353 = !DILocation(line: 896, column: 38, scope: !2344, atomGroup: 1, atomRank: 2)
!2354 = !DILocation(line: 899, column: 14, scope: !2355, atomGroup: 2, atomRank: 2)
!2355 = distinct !DILexicalBlock(scope: !2344, file: !139, line: 899, column: 9)
!2356 = !DILocation(line: 899, column: 14, scope: !2355, atomGroup: 2, atomRank: 1)
!2357 = !DILocation(line: 900, column: 22, scope: !2358)
!2358 = distinct !DILexicalBlock(scope: !2355, file: !139, line: 899, column: 20)
!2359 = !DILocation(line: 900, column: 22, scope: !2358, atomGroup: 3, atomRank: 2)
!2360 = !DILocation(line: 901, column: 21, scope: !2361)
!2361 = distinct !DILexicalBlock(scope: !2358, file: !139, line: 901, column: 13)
!2362 = !DILocation(line: 901, column: 27, scope: !2361)
!2363 = !DILocation(line: 901, column: 27, scope: !2361, atomGroup: 4, atomRank: 2)
!2364 = !DILocation(line: 901, column: 13, scope: !2361, atomGroup: 4, atomRank: 1)
!2365 = !DILocation(line: 904, column: 15, scope: !2358)
!2366 = !DILocation(line: 904, column: 25, scope: !2358, atomGroup: 6, atomRank: 1)
!2367 = !DILocation(line: 905, column: 15, scope: !2358)
!2368 = !DILocation(line: 905, column: 21, scope: !2358, atomGroup: 7, atomRank: 1)
!2369 = !DILocation(line: 906, column: 5, scope: !2358)
!2370 = !DILocation(line: 908, column: 1, scope: !2344, atomGroup: 9, atomRank: 1)
!2371 = distinct !DISubprogram(name: "Port_EftAuraHoldCharge", scope: !139, file: !139, line: 912, type: !1303, scopeLine: 912, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2372, keyInstructions: true)
!2372 = !{!2373, !2374, !2375}
!2373 = !DILocalVariable(name: "objId", arg: 1, scope: !2371, file: !139, line: 912, type: !9)
!2374 = !DILocalVariable(name: "task", scope: !2371, file: !139, line: 913, type: !2135)
!2375 = !DILocalVariable(name: "aura", scope: !2371, file: !139, line: 913, type: !300)
!2376 = !DILocation(line: 0, scope: !2371)
!2377 = !DILocation(line: 914, column: 8, scope: !2378)
!2378 = distinct !DILexicalBlock(scope: !2371, file: !139, line: 914, column: 8)
!2379 = !DILocation(line: 914, column: 20, scope: !2378, atomGroup: 1, atomRank: 2)
!2380 = !DILocation(line: 914, column: 23, scope: !2378, atomGroup: 1, atomRank: 1)
!2381 = !DILocation(line: 914, column: 87, scope: !2378)
!2382 = !DILocation(line: 914, column: 39, scope: !2378, atomGroup: 3, atomRank: 2)
!2383 = !DILocation(line: 914, column: 32, scope: !2378, atomGroup: 3, atomRank: 1)
!2384 = !DILocation(line: 915, column: 56, scope: !2371)
!2385 = !DILocation(line: 915, column: 10, scope: !2371)
!2386 = !DILocation(line: 915, column: 10, scope: !2371, atomGroup: 5, atomRank: 2)
!2387 = !DILocation(line: 915, column: 76, scope: !2388, atomGroup: 6, atomRank: 2)
!2388 = distinct !DILexicalBlock(scope: !2371, file: !139, line: 915, column: 72)
!2389 = !DILocation(line: 915, column: 76, scope: !2388, atomGroup: 6, atomRank: 1)
!2390 = !DILocation(line: 915, column: 98, scope: !2371)
!2391 = !DILocation(line: 915, column: 98, scope: !2371, atomGroup: 8, atomRank: 2)
!2392 = !DILocation(line: 916, column: 15, scope: !2393)
!2393 = distinct !DILexicalBlock(scope: !2371, file: !139, line: 916, column: 8)
!2394 = !DILocation(line: 916, column: 20, scope: !2393)
!2395 = !DILocation(line: 916, column: 20, scope: !2393, atomGroup: 9, atomRank: 2)
!2396 = !DILocation(line: 916, column: 23, scope: !2393, atomGroup: 9, atomRank: 1)
!2397 = !DILocation(line: 916, column: 31, scope: !2393)
!2398 = !DILocation(line: 916, column: 36, scope: !2393, atomGroup: 10, atomRank: 2)
!2399 = !DILocation(line: 916, column: 23, scope: !2393, atomGroup: 10, atomRank: 1)
!2400 = !DILocation(line: 0, scope: !2344, inlinedAt: !2401)
!2401 = distinct !DILocation(line: 916, column: 40, scope: !2393)
!2402 = !DILocation(line: 904, column: 15, scope: !2358, inlinedAt: !2401)
!2403 = !DILocation(line: 904, column: 25, scope: !2358, inlinedAt: !2401, atomGroup: 6, atomRank: 1)
!2404 = !DILocation(line: 905, column: 21, scope: !2358, inlinedAt: !2401, atomGroup: 7, atomRank: 1)
!2405 = !DILocation(line: 916, column: 40, scope: !2393)
!2406 = !DILocation(line: 917, column: 1, scope: !2371, atomGroup: 11, atomRank: 1)
!2407 = distinct !DISubprogram(name: "EftAura_EndBurst", scope: !139, file: !139, line: 921, type: !1323, scopeLine: 921, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2408, keyInstructions: true)
!2408 = !{!2409, !2410, !2411}
!2409 = !DILocalVariable(name: "objId", arg: 1, scope: !2407, file: !139, line: 921, type: !9)
!2410 = !DILocalVariable(name: "task", scope: !2407, file: !139, line: 922, type: !2135)
!2411 = !DILocalVariable(name: "aura", scope: !2407, file: !139, line: 923, type: !300)
!2412 = !DILocation(line: 0, scope: !2407)
!2413 = !DILocation(line: 922, column: 69, scope: !2407)
!2414 = !DILocation(line: 922, column: 84, scope: !2407)
!2415 = !DILocation(line: 922, column: 38, scope: !2407)
!2416 = !DILocation(line: 922, column: 38, scope: !2407, atomGroup: 1, atomRank: 2)
!2417 = !DILocation(line: 925, column: 14, scope: !2418, atomGroup: 2, atomRank: 2)
!2418 = distinct !DILexicalBlock(scope: !2407, file: !139, line: 925, column: 9)
!2419 = !DILocation(line: 925, column: 14, scope: !2418, atomGroup: 2, atomRank: 1)
!2420 = !DILocation(line: 926, column: 22, scope: !2421)
!2421 = distinct !DILexicalBlock(scope: !2418, file: !139, line: 925, column: 20)
!2422 = !DILocation(line: 926, column: 22, scope: !2421, atomGroup: 3, atomRank: 2)
!2423 = !DILocation(line: 927, column: 21, scope: !2424)
!2424 = distinct !DILexicalBlock(scope: !2421, file: !139, line: 927, column: 13)
!2425 = !DILocation(line: 927, column: 27, scope: !2424)
!2426 = !DILocation(line: 927, column: 27, scope: !2424, atomGroup: 4, atomRank: 2)
!2427 = !DILocation(line: 927, column: 13, scope: !2424, atomGroup: 4, atomRank: 1)
!2428 = !DILocation(line: 930, column: 15, scope: !2421)
!2429 = !DILocation(line: 930, column: 25, scope: !2421, atomGroup: 6, atomRank: 1)
!2430 = !DILocation(line: 931, column: 15, scope: !2421)
!2431 = !DILocation(line: 931, column: 21, scope: !2421, atomGroup: 7, atomRank: 1)
!2432 = !DILocation(line: 932, column: 5, scope: !2421)
!2433 = !DILocation(line: 934, column: 1, scope: !2407, atomGroup: 9, atomRank: 1)
!2434 = distinct !DISubprogram(name: "EftAura_PeakBurst", scope: !139, file: !139, line: 937, type: !1323, scopeLine: 937, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2435, keyInstructions: true)
!2435 = !{!2436, !2437, !2438}
!2436 = !DILocalVariable(name: "objId", arg: 1, scope: !2434, file: !139, line: 937, type: !9)
!2437 = !DILocalVariable(name: "task", scope: !2434, file: !139, line: 938, type: !2135)
!2438 = !DILocalVariable(name: "aura", scope: !2434, file: !139, line: 939, type: !300)
!2439 = !DILocation(line: 0, scope: !2434)
!2440 = !DILocation(line: 938, column: 69, scope: !2434)
!2441 = !DILocation(line: 938, column: 84, scope: !2434)
!2442 = !DILocation(line: 938, column: 38, scope: !2434)
!2443 = !DILocation(line: 938, column: 38, scope: !2434, atomGroup: 1, atomRank: 2)
!2444 = !DILocation(line: 941, column: 14, scope: !2445, atomGroup: 2, atomRank: 2)
!2445 = distinct !DILexicalBlock(scope: !2434, file: !139, line: 941, column: 9)
!2446 = !DILocation(line: 941, column: 14, scope: !2445, atomGroup: 2, atomRank: 1)
!2447 = !DILocation(line: 942, column: 22, scope: !2448)
!2448 = distinct !DILexicalBlock(scope: !2445, file: !139, line: 941, column: 20)
!2449 = !DILocation(line: 942, column: 22, scope: !2448, atomGroup: 3, atomRank: 2)
!2450 = !DILocation(line: 943, column: 21, scope: !2451)
!2451 = distinct !DILexicalBlock(scope: !2448, file: !139, line: 943, column: 13)
!2452 = !DILocation(line: 943, column: 27, scope: !2451)
!2453 = !DILocation(line: 943, column: 27, scope: !2451, atomGroup: 4, atomRank: 2)
!2454 = !DILocation(line: 943, column: 13, scope: !2451, atomGroup: 4, atomRank: 1)
!2455 = !DILocation(line: 946, column: 15, scope: !2448)
!2456 = !DILocation(line: 946, column: 25, scope: !2448, atomGroup: 6, atomRank: 1)
!2457 = !DILocation(line: 947, column: 15, scope: !2448)
!2458 = !DILocation(line: 947, column: 26, scope: !2448, atomGroup: 7, atomRank: 1)
!2459 = !DILocation(line: 948, column: 15, scope: !2448)
!2460 = !DILocation(line: 948, column: 25, scope: !2448, atomGroup: 8, atomRank: 1)
!2461 = !DILocation(line: 949, column: 15, scope: !2448)
!2462 = !DILocation(line: 949, column: 21, scope: !2448, atomGroup: 9, atomRank: 1)
!2463 = !DILocation(line: 950, column: 5, scope: !2448)
!2464 = !DILocation(line: 952, column: 1, scope: !2434, atomGroup: 11, atomRank: 1)
!2465 = distinct !DISubprogram(name: "EftAura_FadeIn", scope: !139, file: !139, line: 955, type: !1323, scopeLine: 955, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2466, keyInstructions: true)
!2466 = !{!2467, !2468, !2469}
!2467 = !DILocalVariable(name: "objId", arg: 1, scope: !2465, file: !139, line: 955, type: !9)
!2468 = !DILocalVariable(name: "task", scope: !2465, file: !139, line: 956, type: !2135)
!2469 = !DILocalVariable(name: "aura", scope: !2465, file: !139, line: 957, type: !300)
!2470 = !DILocation(line: 0, scope: !2465)
!2471 = !DILocation(line: 956, column: 69, scope: !2465)
!2472 = !DILocation(line: 956, column: 84, scope: !2465)
!2473 = !DILocation(line: 956, column: 38, scope: !2465)
!2474 = !DILocation(line: 956, column: 38, scope: !2465, atomGroup: 1, atomRank: 2)
!2475 = !DILocation(line: 959, column: 14, scope: !2476, atomGroup: 2, atomRank: 2)
!2476 = distinct !DILexicalBlock(scope: !2465, file: !139, line: 959, column: 9)
!2477 = !DILocation(line: 959, column: 14, scope: !2476, atomGroup: 2, atomRank: 1)
!2478 = !DILocation(line: 960, column: 22, scope: !2479)
!2479 = distinct !DILexicalBlock(scope: !2476, file: !139, line: 959, column: 20)
!2480 = !DILocation(line: 960, column: 22, scope: !2479, atomGroup: 3, atomRank: 2)
!2481 = !DILocation(line: 961, column: 21, scope: !2482)
!2482 = distinct !DILexicalBlock(scope: !2479, file: !139, line: 961, column: 13)
!2483 = !DILocation(line: 961, column: 27, scope: !2482)
!2484 = !DILocation(line: 961, column: 27, scope: !2482, atomGroup: 4, atomRank: 2)
!2485 = !DILocation(line: 961, column: 13, scope: !2482, atomGroup: 4, atomRank: 1)
!2486 = !DILocation(line: 964, column: 19, scope: !2487)
!2487 = distinct !DILexicalBlock(scope: !2479, file: !139, line: 964, column: 13)
!2488 = !DILocation(line: 964, column: 24, scope: !2487, atomGroup: 6, atomRank: 2)
!2489 = !DILocation(line: 964, column: 24, scope: !2487, atomGroup: 6, atomRank: 1)
!2490 = !DILocation(line: 967, column: 20, scope: !2479, atomGroup: 8, atomRank: 1)
!2491 = !DILocation(line: 968, column: 5, scope: !2479)
!2492 = !DILocation(line: 970, column: 1, scope: !2465, atomGroup: 10, atomRank: 1)
!2493 = distinct !DISubprogram(name: "EftAura_FadeOut", scope: !139, file: !139, line: 973, type: !1323, scopeLine: 973, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2494, keyInstructions: true)
!2494 = !{!2495, !2496, !2497}
!2495 = !DILocalVariable(name: "objId", arg: 1, scope: !2493, file: !139, line: 973, type: !9)
!2496 = !DILocalVariable(name: "task", scope: !2493, file: !139, line: 974, type: !2135)
!2497 = !DILocalVariable(name: "aura", scope: !2493, file: !139, line: 975, type: !300)
!2498 = !DILocation(line: 0, scope: !2493)
!2499 = !DILocation(line: 974, column: 69, scope: !2493)
!2500 = !DILocation(line: 974, column: 84, scope: !2493)
!2501 = !DILocation(line: 974, column: 38, scope: !2493)
!2502 = !DILocation(line: 974, column: 38, scope: !2493, atomGroup: 1, atomRank: 2)
!2503 = !DILocation(line: 977, column: 14, scope: !2504, atomGroup: 2, atomRank: 2)
!2504 = distinct !DILexicalBlock(scope: !2493, file: !139, line: 977, column: 9)
!2505 = !DILocation(line: 977, column: 14, scope: !2504, atomGroup: 2, atomRank: 1)
!2506 = !DILocation(line: 978, column: 22, scope: !2507)
!2507 = distinct !DILexicalBlock(scope: !2504, file: !139, line: 977, column: 20)
!2508 = !DILocation(line: 978, column: 22, scope: !2507, atomGroup: 3, atomRank: 2)
!2509 = !DILocation(line: 979, column: 21, scope: !2510)
!2510 = distinct !DILexicalBlock(scope: !2507, file: !139, line: 979, column: 13)
!2511 = !DILocation(line: 979, column: 27, scope: !2510)
!2512 = !DILocation(line: 979, column: 27, scope: !2510, atomGroup: 4, atomRank: 2)
!2513 = !DILocation(line: 979, column: 13, scope: !2510, atomGroup: 4, atomRank: 1)
!2514 = !DILocation(line: 982, column: 19, scope: !2515)
!2515 = distinct !DILexicalBlock(scope: !2507, file: !139, line: 982, column: 13)
!2516 = !DILocation(line: 982, column: 24, scope: !2515, atomGroup: 6, atomRank: 2)
!2517 = !DILocation(line: 982, column: 24, scope: !2515, atomGroup: 6, atomRank: 1)
!2518 = !DILocation(line: 985, column: 20, scope: !2507, atomGroup: 8, atomRank: 1)
!2519 = !DILocation(line: 986, column: 5, scope: !2507)
!2520 = !DILocation(line: 988, column: 1, scope: !2493, atomGroup: 10, atomRank: 1)
!2521 = distinct !DISubprogram(name: "EftAura_Command", scope: !139, file: !139, line: 992, type: !2128, scopeLine: 992, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2522, keyInstructions: true)
!2522 = !{!2523, !2524}
!2523 = !DILocalVariable(name: "objId", arg: 1, scope: !2521, file: !139, line: 992, type: !9)
!2524 = !DILocalVariable(name: "cmd", arg: 2, scope: !2521, file: !139, line: 992, type: !9)
!2525 = distinct !DIAssignID()
!2526 = !DILocation(line: 0, scope: !2521)
!2527 = !DILocation(line: 993, column: 9, scope: !2528)
!2528 = distinct !DILexicalBlock(scope: !2521, file: !139, line: 993, column: 9)
!2529 = !DILocation(line: 993, column: 22, scope: !2528, atomGroup: 1, atomRank: 2)
!2530 = !DILocation(line: 993, column: 22, scope: !2528, atomGroup: 1, atomRank: 1)
!2531 = !DILocation(line: 996, column: 5, scope: !2521, atomGroup: 3, atomRank: 1)
!2532 = !DILocation(line: 0, scope: !2127, inlinedAt: !2533)
!2533 = distinct !DILocation(line: 998, column: 9, scope: !2534)
!2534 = distinct !DILexicalBlock(scope: !2521, file: !139, line: 996, column: 18)
!2535 = !DILocation(line: 775, column: 5, scope: !2127, inlinedAt: !2533)
!2536 = !DILocation(line: 779, column: 55, scope: !2141, inlinedAt: !2533)
!2537 = !DILocation(line: 779, column: 9, scope: !2141, inlinedAt: !2533)
!2538 = !DILocation(line: 779, column: 68, scope: !2141, inlinedAt: !2533, atomGroup: 1, atomRank: 2)
!2539 = !DILocation(line: 779, column: 68, scope: !2141, inlinedAt: !2533, atomGroup: 1, atomRank: 1)
!2540 = !DILocation(line: 780, column: 19, scope: !2147, inlinedAt: !2533, atomGroup: 2, atomRank: 1)
!2541 = distinct !DIAssignID()
!2542 = !DILocation(line: 781, column: 13, scope: !2147, inlinedAt: !2533)
!2543 = !DILocation(line: 781, column: 21, scope: !2147, inlinedAt: !2533, atomGroup: 3, atomRank: 1)
!2544 = distinct !DIAssignID()
!2545 = !DILocation(line: 782, column: 36, scope: !2147, inlinedAt: !2533)
!2546 = !DILocation(line: 782, column: 16, scope: !2147, inlinedAt: !2533, atomGroup: 4, atomRank: 3)
!2547 = !DILocation(line: 782, column: 16, scope: !2147, inlinedAt: !2533, atomGroup: 4, atomRank: 2)
!2548 = !DILocation(line: 783, column: 18, scope: !2156, inlinedAt: !2533, atomGroup: 5, atomRank: 2)
!2549 = !DILocation(line: 783, column: 18, scope: !2156, inlinedAt: !2533, atomGroup: 5, atomRank: 1)
!2550 = !DILocation(line: 784, column: 44, scope: !2159, inlinedAt: !2533)
!2551 = !DILocation(line: 784, column: 59, scope: !2159, inlinedAt: !2533)
!2552 = !DILocation(line: 784, column: 13, scope: !2159, inlinedAt: !2533)
!2553 = !DILocation(line: 784, column: 72, scope: !2159, inlinedAt: !2533, atomGroup: 6, atomRank: 1)
!2554 = !DILocation(line: 788, column: 5, scope: !2147, inlinedAt: !2533)
!2555 = !DILocation(line: 789, column: 76, scope: !2165, inlinedAt: !2533)
!2556 = !DILocation(line: 789, column: 76, scope: !2165, inlinedAt: !2533, atomGroup: 8, atomRank: 2)
!2557 = !DILocation(line: 790, column: 15, scope: !2165, inlinedAt: !2533)
!2558 = !DILocation(line: 790, column: 19, scope: !2165, inlinedAt: !2533)
!2559 = !DILocation(line: 790, column: 27, scope: !2165, inlinedAt: !2533, atomGroup: 9, atomRank: 1)
!2560 = !DILocation(line: 791, column: 23, scope: !2165, inlinedAt: !2533)
!2561 = !DILocation(line: 791, column: 56, scope: !2165, inlinedAt: !2533)
!2562 = !DILocation(line: 791, column: 9, scope: !2165, inlinedAt: !2533)
!2563 = !DILocation(line: 794, column: 1, scope: !2127, inlinedAt: !2533)
!2564 = !DILocation(line: 999, column: 9, scope: !2534, atomGroup: 4, atomRank: 1)
!2565 = !DILocation(line: 0, scope: !2178, inlinedAt: !2566)
!2566 = distinct !DILocation(line: 1001, column: 9, scope: !2534)
!2567 = !DILocation(line: 799, column: 84, scope: !2178, inlinedAt: !2566)
!2568 = !DILocation(line: 799, column: 38, scope: !2178, inlinedAt: !2566)
!2569 = !DILocation(line: 799, column: 38, scope: !2178, inlinedAt: !2566, atomGroup: 1, atomRank: 2)
!2570 = !DILocation(line: 802, column: 14, scope: !2190, inlinedAt: !2566, atomGroup: 2, atomRank: 2)
!2571 = !DILocation(line: 802, column: 14, scope: !2190, inlinedAt: !2566, atomGroup: 2, atomRank: 1)
!2572 = !DILocation(line: 803, column: 22, scope: !2193, inlinedAt: !2566)
!2573 = !DILocation(line: 803, column: 22, scope: !2193, inlinedAt: !2566, atomGroup: 3, atomRank: 2)
!2574 = !DILocation(line: 804, column: 21, scope: !2196, inlinedAt: !2566)
!2575 = !DILocation(line: 804, column: 27, scope: !2196, inlinedAt: !2566)
!2576 = !DILocation(line: 804, column: 27, scope: !2196, inlinedAt: !2566, atomGroup: 4, atomRank: 2)
!2577 = !DILocation(line: 804, column: 13, scope: !2196, inlinedAt: !2566, atomGroup: 4, atomRank: 1)
!2578 = !DILocation(line: 807, column: 19, scope: !2201, inlinedAt: !2566)
!2579 = !DILocation(line: 807, column: 24, scope: !2201, inlinedAt: !2566, atomGroup: 6, atomRank: 2)
!2580 = !DILocation(line: 807, column: 24, scope: !2201, inlinedAt: !2566, atomGroup: 6, atomRank: 1)
!2581 = !DILocation(line: 812, column: 28, scope: !2212, inlinedAt: !2566, atomGroup: 10, atomRank: 1)
!2582 = !DILocation(line: 813, column: 23, scope: !2212, inlinedAt: !2566)
!2583 = !DILocation(line: 813, column: 29, scope: !2212, inlinedAt: !2566, atomGroup: 11, atomRank: 1)
!2584 = !DILocation(line: 814, column: 23, scope: !2212, inlinedAt: !2566)
!2585 = !DILocation(line: 814, column: 33, scope: !2212, inlinedAt: !2566, atomGroup: 12, atomRank: 1)
!2586 = !DILocation(line: 815, column: 13, scope: !2212, inlinedAt: !2566)
!2587 = !DILocation(line: 0, scope: !2344, inlinedAt: !2588)
!2588 = distinct !DILocation(line: 1004, column: 9, scope: !2534)
!2589 = !DILocation(line: 896, column: 84, scope: !2344, inlinedAt: !2588)
!2590 = !DILocation(line: 896, column: 38, scope: !2344, inlinedAt: !2588)
!2591 = !DILocation(line: 896, column: 38, scope: !2344, inlinedAt: !2588, atomGroup: 1, atomRank: 2)
!2592 = !DILocation(line: 899, column: 14, scope: !2355, inlinedAt: !2588, atomGroup: 2, atomRank: 2)
!2593 = !DILocation(line: 899, column: 14, scope: !2355, inlinedAt: !2588, atomGroup: 2, atomRank: 1)
!2594 = !DILocation(line: 900, column: 22, scope: !2358, inlinedAt: !2588)
!2595 = !DILocation(line: 900, column: 22, scope: !2358, inlinedAt: !2588, atomGroup: 3, atomRank: 2)
!2596 = !DILocation(line: 901, column: 21, scope: !2361, inlinedAt: !2588)
!2597 = !DILocation(line: 901, column: 27, scope: !2361, inlinedAt: !2588)
!2598 = !DILocation(line: 901, column: 27, scope: !2361, inlinedAt: !2588, atomGroup: 4, atomRank: 2)
!2599 = !DILocation(line: 901, column: 13, scope: !2361, inlinedAt: !2588, atomGroup: 4, atomRank: 1)
!2600 = !DILocation(line: 904, column: 15, scope: !2358, inlinedAt: !2588)
!2601 = !DILocation(line: 904, column: 25, scope: !2358, inlinedAt: !2588, atomGroup: 6, atomRank: 1)
!2602 = !DILocation(line: 905, column: 15, scope: !2358, inlinedAt: !2588)
!2603 = !DILocation(line: 905, column: 21, scope: !2358, inlinedAt: !2588, atomGroup: 7, atomRank: 1)
!2604 = !DILocation(line: 906, column: 5, scope: !2358, inlinedAt: !2588)
!2605 = !DILocation(line: 0, scope: !2407, inlinedAt: !2606)
!2606 = distinct !DILocation(line: 1007, column: 9, scope: !2534)
!2607 = !DILocation(line: 922, column: 84, scope: !2407, inlinedAt: !2606)
!2608 = !DILocation(line: 922, column: 38, scope: !2407, inlinedAt: !2606)
!2609 = !DILocation(line: 922, column: 38, scope: !2407, inlinedAt: !2606, atomGroup: 1, atomRank: 2)
!2610 = !DILocation(line: 925, column: 14, scope: !2418, inlinedAt: !2606, atomGroup: 2, atomRank: 2)
!2611 = !DILocation(line: 925, column: 14, scope: !2418, inlinedAt: !2606, atomGroup: 2, atomRank: 1)
!2612 = !DILocation(line: 926, column: 22, scope: !2421, inlinedAt: !2606)
!2613 = !DILocation(line: 926, column: 22, scope: !2421, inlinedAt: !2606, atomGroup: 3, atomRank: 2)
!2614 = !DILocation(line: 927, column: 21, scope: !2424, inlinedAt: !2606)
!2615 = !DILocation(line: 927, column: 27, scope: !2424, inlinedAt: !2606)
!2616 = !DILocation(line: 927, column: 27, scope: !2424, inlinedAt: !2606, atomGroup: 4, atomRank: 2)
!2617 = !DILocation(line: 927, column: 13, scope: !2424, inlinedAt: !2606, atomGroup: 4, atomRank: 1)
!2618 = !DILocation(line: 930, column: 15, scope: !2421, inlinedAt: !2606)
!2619 = !DILocation(line: 930, column: 25, scope: !2421, inlinedAt: !2606, atomGroup: 6, atomRank: 1)
!2620 = !DILocation(line: 931, column: 15, scope: !2421, inlinedAt: !2606)
!2621 = !DILocation(line: 931, column: 21, scope: !2421, inlinedAt: !2606, atomGroup: 7, atomRank: 1)
!2622 = !DILocation(line: 932, column: 5, scope: !2421, inlinedAt: !2606)
!2623 = !DILocation(line: 0, scope: !2434, inlinedAt: !2624)
!2624 = distinct !DILocation(line: 1010, column: 9, scope: !2534)
!2625 = !DILocation(line: 938, column: 84, scope: !2434, inlinedAt: !2624)
!2626 = !DILocation(line: 938, column: 38, scope: !2434, inlinedAt: !2624)
!2627 = !DILocation(line: 938, column: 38, scope: !2434, inlinedAt: !2624, atomGroup: 1, atomRank: 2)
!2628 = !DILocation(line: 941, column: 14, scope: !2445, inlinedAt: !2624, atomGroup: 2, atomRank: 2)
!2629 = !DILocation(line: 941, column: 14, scope: !2445, inlinedAt: !2624, atomGroup: 2, atomRank: 1)
!2630 = !DILocation(line: 942, column: 22, scope: !2448, inlinedAt: !2624)
!2631 = !DILocation(line: 942, column: 22, scope: !2448, inlinedAt: !2624, atomGroup: 3, atomRank: 2)
!2632 = !DILocation(line: 943, column: 21, scope: !2451, inlinedAt: !2624)
!2633 = !DILocation(line: 943, column: 27, scope: !2451, inlinedAt: !2624)
!2634 = !DILocation(line: 943, column: 27, scope: !2451, inlinedAt: !2624, atomGroup: 4, atomRank: 2)
!2635 = !DILocation(line: 943, column: 13, scope: !2451, inlinedAt: !2624, atomGroup: 4, atomRank: 1)
!2636 = !DILocation(line: 946, column: 15, scope: !2448, inlinedAt: !2624)
!2637 = !DILocation(line: 946, column: 25, scope: !2448, inlinedAt: !2624, atomGroup: 6, atomRank: 1)
!2638 = !DILocation(line: 947, column: 15, scope: !2448, inlinedAt: !2624)
!2639 = !DILocation(line: 947, column: 26, scope: !2448, inlinedAt: !2624, atomGroup: 7, atomRank: 1)
!2640 = !DILocation(line: 948, column: 15, scope: !2448, inlinedAt: !2624)
!2641 = !DILocation(line: 948, column: 25, scope: !2448, inlinedAt: !2624, atomGroup: 8, atomRank: 1)
!2642 = !DILocation(line: 949, column: 15, scope: !2448, inlinedAt: !2624)
!2643 = !DILocation(line: 949, column: 21, scope: !2448, inlinedAt: !2624, atomGroup: 9, atomRank: 1)
!2644 = !DILocation(line: 950, column: 5, scope: !2448, inlinedAt: !2624)
!2645 = !DILocation(line: 0, scope: !2465, inlinedAt: !2646)
!2646 = distinct !DILocation(line: 1013, column: 9, scope: !2534)
!2647 = !DILocation(line: 956, column: 84, scope: !2465, inlinedAt: !2646)
!2648 = !DILocation(line: 956, column: 38, scope: !2465, inlinedAt: !2646)
!2649 = !DILocation(line: 956, column: 38, scope: !2465, inlinedAt: !2646, atomGroup: 1, atomRank: 2)
!2650 = !DILocation(line: 959, column: 14, scope: !2476, inlinedAt: !2646, atomGroup: 2, atomRank: 2)
!2651 = !DILocation(line: 959, column: 14, scope: !2476, inlinedAt: !2646, atomGroup: 2, atomRank: 1)
!2652 = !DILocation(line: 960, column: 22, scope: !2479, inlinedAt: !2646)
!2653 = !DILocation(line: 960, column: 22, scope: !2479, inlinedAt: !2646, atomGroup: 3, atomRank: 2)
!2654 = !DILocation(line: 961, column: 21, scope: !2482, inlinedAt: !2646)
!2655 = !DILocation(line: 961, column: 27, scope: !2482, inlinedAt: !2646)
!2656 = !DILocation(line: 961, column: 27, scope: !2482, inlinedAt: !2646, atomGroup: 4, atomRank: 2)
!2657 = !DILocation(line: 961, column: 13, scope: !2482, inlinedAt: !2646, atomGroup: 4, atomRank: 1)
!2658 = !DILocation(line: 964, column: 19, scope: !2487, inlinedAt: !2646)
!2659 = !DILocation(line: 964, column: 24, scope: !2487, inlinedAt: !2646, atomGroup: 6, atomRank: 2)
!2660 = !DILocation(line: 964, column: 24, scope: !2487, inlinedAt: !2646, atomGroup: 6, atomRank: 1)
!2661 = !DILocation(line: 967, column: 20, scope: !2479, inlinedAt: !2646, atomGroup: 8, atomRank: 1)
!2662 = !DILocation(line: 968, column: 5, scope: !2479, inlinedAt: !2646)
!2663 = !DILocation(line: 0, scope: !2493, inlinedAt: !2664)
!2664 = distinct !DILocation(line: 1016, column: 9, scope: !2534)
!2665 = !DILocation(line: 974, column: 84, scope: !2493, inlinedAt: !2664)
!2666 = !DILocation(line: 974, column: 38, scope: !2493, inlinedAt: !2664)
!2667 = !DILocation(line: 974, column: 38, scope: !2493, inlinedAt: !2664, atomGroup: 1, atomRank: 2)
!2668 = !DILocation(line: 977, column: 14, scope: !2504, inlinedAt: !2664, atomGroup: 2, atomRank: 2)
!2669 = !DILocation(line: 977, column: 14, scope: !2504, inlinedAt: !2664, atomGroup: 2, atomRank: 1)
!2670 = !DILocation(line: 978, column: 22, scope: !2507, inlinedAt: !2664)
!2671 = !DILocation(line: 978, column: 22, scope: !2507, inlinedAt: !2664, atomGroup: 3, atomRank: 2)
!2672 = !DILocation(line: 979, column: 21, scope: !2510, inlinedAt: !2664)
!2673 = !DILocation(line: 979, column: 27, scope: !2510, inlinedAt: !2664)
!2674 = !DILocation(line: 979, column: 27, scope: !2510, inlinedAt: !2664, atomGroup: 4, atomRank: 2)
!2675 = !DILocation(line: 979, column: 13, scope: !2510, inlinedAt: !2664, atomGroup: 4, atomRank: 1)
!2676 = !DILocation(line: 982, column: 19, scope: !2515, inlinedAt: !2664)
!2677 = !DILocation(line: 982, column: 24, scope: !2515, inlinedAt: !2664, atomGroup: 6, atomRank: 2)
!2678 = !DILocation(line: 982, column: 24, scope: !2515, inlinedAt: !2664, atomGroup: 6, atomRank: 1)
!2679 = !DILocation(line: 985, column: 20, scope: !2507, inlinedAt: !2664, atomGroup: 8, atomRank: 1)
!2680 = !DILocation(line: 986, column: 5, scope: !2507, inlinedAt: !2664)
!2681 = !DILocation(line: 0, scope: !2226, inlinedAt: !2682)
!2682 = distinct !DILocation(line: 1019, column: 9, scope: !2534)
!2683 = !DILocation(line: 827, column: 84, scope: !2226, inlinedAt: !2682)
!2684 = !DILocation(line: 827, column: 38, scope: !2226, inlinedAt: !2682)
!2685 = !DILocation(line: 827, column: 38, scope: !2226, inlinedAt: !2682, atomGroup: 1, atomRank: 2)
!2686 = !DILocation(line: 830, column: 14, scope: !2237, inlinedAt: !2682, atomGroup: 2, atomRank: 2)
!2687 = !DILocation(line: 830, column: 14, scope: !2237, inlinedAt: !2682, atomGroup: 2, atomRank: 1)
!2688 = !DILocation(line: 831, column: 22, scope: !2240, inlinedAt: !2682)
!2689 = !DILocation(line: 831, column: 22, scope: !2240, inlinedAt: !2682, atomGroup: 3, atomRank: 2)
!2690 = !DILocation(line: 832, column: 21, scope: !2243, inlinedAt: !2682)
!2691 = !DILocation(line: 832, column: 27, scope: !2243, inlinedAt: !2682)
!2692 = !DILocation(line: 832, column: 27, scope: !2243, inlinedAt: !2682, atomGroup: 4, atomRank: 2)
!2693 = !DILocation(line: 832, column: 13, scope: !2243, inlinedAt: !2682, atomGroup: 4, atomRank: 1)
!2694 = !DILocation(line: 835, column: 21, scope: !2240, inlinedAt: !2682, atomGroup: 6, atomRank: 1)
!2695 = !DILocation(line: 836, column: 5, scope: !2240, inlinedAt: !2682)
!2696 = !DILocation(line: 1023, column: 1, scope: !2521, atomGroup: 13, atomRank: 1)
!2697 = distinct !DISubprogram(name: "EftAura_Show", scope: !139, file: !139, line: 1026, type: !1303, scopeLine: 1026, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2698, keyInstructions: true)
!2698 = !{!2699, !2700, !2701}
!2699 = !DILocalVariable(name: "objId", arg: 1, scope: !2697, file: !139, line: 1026, type: !9)
!2700 = !DILocalVariable(name: "task", scope: !2697, file: !139, line: 1027, type: !2135)
!2701 = !DILocalVariable(name: "aura", scope: !2697, file: !139, line: 1028, type: !300)
!2702 = !DILocation(line: 0, scope: !2697)
!2703 = !DILocation(line: 1030, column: 9, scope: !2704)
!2704 = distinct !DILexicalBlock(scope: !2697, file: !139, line: 1030, column: 9)
!2705 = !DILocation(line: 1030, column: 22, scope: !2704, atomGroup: 1, atomRank: 2)
!2706 = !DILocation(line: 1030, column: 27, scope: !2704, atomGroup: 1, atomRank: 1)
!2707 = !DILocation(line: 1031, column: 62, scope: !2708)
!2708 = distinct !DILexicalBlock(scope: !2704, file: !139, line: 1030, column: 41)
!2709 = !DILocation(line: 1031, column: 16, scope: !2708)
!2710 = !DILocation(line: 1031, column: 16, scope: !2708, atomGroup: 3, atomRank: 2)
!2711 = !DILocation(line: 1032, column: 18, scope: !2712, atomGroup: 4, atomRank: 2)
!2712 = distinct !DILexicalBlock(scope: !2708, file: !139, line: 1032, column: 13)
!2713 = !DILocation(line: 1032, column: 18, scope: !2712, atomGroup: 4, atomRank: 1)
!2714 = !DILocation(line: 1033, column: 26, scope: !2715)
!2715 = distinct !DILexicalBlock(scope: !2712, file: !139, line: 1032, column: 24)
!2716 = !DILocation(line: 1033, column: 26, scope: !2715, atomGroup: 5, atomRank: 2)
!2717 = !DILocation(line: 1034, column: 23, scope: !2718)
!2718 = distinct !DILexicalBlock(scope: !2715, file: !139, line: 1034, column: 17)
!2719 = !DILocation(line: 1034, column: 29, scope: !2718)
!2720 = !DILocation(line: 1034, column: 29, scope: !2718, atomGroup: 6, atomRank: 2)
!2721 = !DILocation(line: 1034, column: 29, scope: !2718, atomGroup: 6, atomRank: 1)
!2722 = !DILocation(line: 1035, column: 29, scope: !2723, atomGroup: 7, atomRank: 2)
!2723 = distinct !DILexicalBlock(scope: !2718, file: !139, line: 1034, column: 34)
!2724 = !DILocation(line: 1035, column: 29, scope: !2723, atomGroup: 7, atomRank: 1)
!2725 = !DILocation(line: 1036, column: 13, scope: !2723)
!2726 = !DILocation(line: 1039, column: 1, scope: !2697, atomGroup: 8, atomRank: 1)
!2727 = distinct !DISubprogram(name: "EftAura_Hide", scope: !139, file: !139, line: 1042, type: !1303, scopeLine: 1042, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2728, keyInstructions: true)
!2728 = !{!2729, !2730, !2731}
!2729 = !DILocalVariable(name: "objId", arg: 1, scope: !2727, file: !139, line: 1042, type: !9)
!2730 = !DILocalVariable(name: "task", scope: !2727, file: !139, line: 1043, type: !2135)
!2731 = !DILocalVariable(name: "aura", scope: !2727, file: !139, line: 1044, type: !300)
!2732 = !DILocation(line: 0, scope: !2727)
!2733 = !DILocation(line: 1046, column: 9, scope: !2734)
!2734 = distinct !DILexicalBlock(scope: !2727, file: !139, line: 1046, column: 9)
!2735 = !DILocation(line: 1046, column: 22, scope: !2734, atomGroup: 1, atomRank: 2)
!2736 = !DILocation(line: 1046, column: 27, scope: !2734, atomGroup: 1, atomRank: 1)
!2737 = !DILocation(line: 1047, column: 62, scope: !2738)
!2738 = distinct !DILexicalBlock(scope: !2734, file: !139, line: 1046, column: 41)
!2739 = !DILocation(line: 1047, column: 16, scope: !2738)
!2740 = !DILocation(line: 1047, column: 16, scope: !2738, atomGroup: 3, atomRank: 2)
!2741 = !DILocation(line: 1048, column: 18, scope: !2742, atomGroup: 4, atomRank: 2)
!2742 = distinct !DILexicalBlock(scope: !2738, file: !139, line: 1048, column: 13)
!2743 = !DILocation(line: 1048, column: 18, scope: !2742, atomGroup: 4, atomRank: 1)
!2744 = !DILocation(line: 1049, column: 26, scope: !2745)
!2745 = distinct !DILexicalBlock(scope: !2742, file: !139, line: 1048, column: 24)
!2746 = !DILocation(line: 1049, column: 26, scope: !2745, atomGroup: 5, atomRank: 2)
!2747 = !DILocation(line: 1050, column: 23, scope: !2748)
!2748 = distinct !DILexicalBlock(scope: !2745, file: !139, line: 1050, column: 17)
!2749 = !DILocation(line: 1050, column: 29, scope: !2748)
!2750 = !DILocation(line: 1050, column: 29, scope: !2748, atomGroup: 6, atomRank: 2)
!2751 = !DILocation(line: 1050, column: 29, scope: !2748, atomGroup: 6, atomRank: 1)
!2752 = !DILocation(line: 1051, column: 29, scope: !2753, atomGroup: 7, atomRank: 2)
!2753 = distinct !DILexicalBlock(scope: !2748, file: !139, line: 1050, column: 34)
!2754 = !DILocation(line: 1051, column: 29, scope: !2753, atomGroup: 7, atomRank: 1)
!2755 = !DILocation(line: 1052, column: 13, scope: !2753)
!2756 = !DILocation(line: 1055, column: 1, scope: !2727, atomGroup: 8, atomRank: 1)
!2757 = distinct !DISubprogram(name: "EftAura_MarkModelNew", scope: !139, file: !139, line: 1058, type: !1303, scopeLine: 1058, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2758, keyInstructions: true)
!2758 = !{!2759, !2760, !2761}
!2759 = !DILocalVariable(name: "objId", arg: 1, scope: !2757, file: !139, line: 1058, type: !9)
!2760 = !DILocalVariable(name: "task", scope: !2757, file: !139, line: 1059, type: !2135)
!2761 = !DILocalVariable(name: "aura", scope: !2757, file: !139, line: 1060, type: !300)
!2762 = !DILocation(line: 0, scope: !2757)
!2763 = !DILocation(line: 1062, column: 9, scope: !2764)
!2764 = distinct !DILexicalBlock(scope: !2757, file: !139, line: 1062, column: 9)
!2765 = !DILocation(line: 1062, column: 22, scope: !2764, atomGroup: 1, atomRank: 2)
!2766 = !DILocation(line: 1062, column: 27, scope: !2764, atomGroup: 1, atomRank: 1)
!2767 = !DILocation(line: 1063, column: 62, scope: !2768)
!2768 = distinct !DILexicalBlock(scope: !2764, file: !139, line: 1062, column: 41)
!2769 = !DILocation(line: 1063, column: 16, scope: !2768)
!2770 = !DILocation(line: 1063, column: 16, scope: !2768, atomGroup: 3, atomRank: 2)
!2771 = !DILocation(line: 1064, column: 18, scope: !2772, atomGroup: 4, atomRank: 2)
!2772 = distinct !DILexicalBlock(scope: !2768, file: !139, line: 1064, column: 13)
!2773 = !DILocation(line: 1064, column: 18, scope: !2772, atomGroup: 4, atomRank: 1)
!2774 = !DILocation(line: 1065, column: 26, scope: !2775)
!2775 = distinct !DILexicalBlock(scope: !2772, file: !139, line: 1064, column: 24)
!2776 = !DILocation(line: 1065, column: 26, scope: !2775, atomGroup: 5, atomRank: 2)
!2777 = !DILocation(line: 1066, column: 23, scope: !2778)
!2778 = distinct !DILexicalBlock(scope: !2775, file: !139, line: 1066, column: 17)
!2779 = !DILocation(line: 1066, column: 29, scope: !2778)
!2780 = !DILocation(line: 1066, column: 29, scope: !2778, atomGroup: 6, atomRank: 2)
!2781 = !DILocation(line: 1066, column: 29, scope: !2778, atomGroup: 6, atomRank: 1)
!2782 = !DILocation(line: 1067, column: 29, scope: !2783, atomGroup: 7, atomRank: 2)
!2783 = distinct !DILexicalBlock(scope: !2778, file: !139, line: 1066, column: 34)
!2784 = !DILocation(line: 1067, column: 29, scope: !2783, atomGroup: 7, atomRank: 1)
!2785 = !DILocation(line: 1068, column: 13, scope: !2783)
!2786 = !DILocation(line: 1071, column: 1, scope: !2757, atomGroup: 8, atomRank: 1)
!2787 = distinct !DISubprogram(name: "EftAura_ChangeType", scope: !139, file: !139, line: 1076, type: !2788, scopeLine: 1076, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2790, keyInstructions: true)
!2788 = !DISubroutineType(types: !2789)
!2789 = !{!9, !9, !9, !9}
!2790 = !{!2791, !2792, !2793, !2794}
!2791 = !DILocalVariable(name: "objId", arg: 1, scope: !2787, file: !139, line: 1076, type: !9)
!2792 = !DILocalVariable(name: "type", arg: 2, scope: !2787, file: !139, line: 1076, type: !9)
!2793 = !DILocalVariable(name: "paramFlags", arg: 3, scope: !2787, file: !139, line: 1076, type: !9)
!2794 = !DILocalVariable(name: "task", scope: !2787, file: !139, line: 1077, type: !2135)
!2795 = !DILocation(line: 0, scope: !2787)
!2796 = !DILocation(line: 1079, column: 15, scope: !2797, atomGroup: 1, atomRank: 2)
!2797 = distinct !DILexicalBlock(scope: !2787, file: !139, line: 1079, column: 9)
!2798 = !DILocation(line: 1079, column: 15, scope: !2797, atomGroup: 1, atomRank: 1)
!2799 = !DILocation(line: 1080, column: 13, scope: !2800)
!2800 = distinct !DILexicalBlock(scope: !2801, file: !139, line: 1080, column: 13)
!2801 = distinct !DILexicalBlock(scope: !2797, file: !139, line: 1079, column: 20)
!2802 = !DILocation(line: 1080, column: 26, scope: !2800, atomGroup: 2, atomRank: 2)
!2803 = !DILocation(line: 1080, column: 31, scope: !2800, atomGroup: 2, atomRank: 1)
!2804 = !DILocation(line: 1081, column: 66, scope: !2805)
!2805 = distinct !DILexicalBlock(scope: !2800, file: !139, line: 1080, column: 45)
!2806 = !DILocation(line: 1081, column: 20, scope: !2805)
!2807 = !DILocation(line: 1081, column: 20, scope: !2805, atomGroup: 4, atomRank: 2)
!2808 = !DILocation(line: 1082, column: 22, scope: !2809, atomGroup: 5, atomRank: 2)
!2809 = distinct !DILexicalBlock(scope: !2805, file: !139, line: 1082, column: 17)
!2810 = !DILocation(line: 1082, column: 22, scope: !2809, atomGroup: 5, atomRank: 1)
!2811 = !DILocation(line: 1083, column: 39, scope: !2812)
!2812 = distinct !DILexicalBlock(scope: !2809, file: !139, line: 1082, column: 28)
!2813 = !DILocation(line: 1083, column: 33, scope: !2812)
!2814 = !DILocation(line: 1083, column: 17, scope: !2812)
!2815 = !DILocation(line: 1084, column: 13, scope: !2812)
!2816 = !DILocation(line: 1087, column: 1, scope: !2787, atomGroup: 6, atomRank: 1)
!2817 = distinct !DISubprogram(name: "EftAura_GetColors", scope: !139, file: !139, line: 1090, type: !2818, scopeLine: 1090, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2821, keyInstructions: true)
!2818 = !DISubroutineType(types: !2819)
!2819 = !{!2820, !9, !9}
!2820 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !409, size: 64)
!2821 = !{!2822, !2823}
!2822 = !DILocalVariable(name: "type", arg: 1, scope: !2817, file: !139, line: 1090, type: !9)
!2823 = !DILocalVariable(name: "paramFlags", arg: 2, scope: !2817, file: !139, line: 1090, type: !9)
!2824 = !DILocation(line: 0, scope: !2817)
!2825 = !DILocation(line: 1091, column: 9, scope: !2826)
!2826 = distinct !DILexicalBlock(scope: !2817, file: !139, line: 1091, column: 9)
!2827 = !DILocation(line: 1091, column: 22, scope: !2826, atomGroup: 1, atomRank: 2)
!2828 = !DILocation(line: 1091, column: 22, scope: !2826, atomGroup: 1, atomRank: 1)
!2829 = !DILocation(line: 1097, column: 22, scope: !2830)
!2830 = distinct !DILexicalBlock(scope: !2817, file: !139, line: 1097, column: 9)
!2831 = !DILocation(line: 1097, column: 22, scope: !2830, atomGroup: 5, atomRank: 2)
!2832 = !DILocation(line: 1097, column: 9, scope: !2830, atomGroup: 5, atomRank: 1)
!2833 = !DILocation(line: 1098, column: 18, scope: !2834, atomGroup: 6, atomRank: 2)
!2834 = distinct !DILexicalBlock(scope: !2835, file: !139, line: 1098, column: 13)
!2835 = distinct !DILexicalBlock(scope: !2830, file: !139, line: 1097, column: 31)
!2836 = !DILocation(line: 1098, column: 18, scope: !2834, atomGroup: 6, atomRank: 1)
!2837 = !DILocation(line: 1101, column: 81, scope: !2835)
!2838 = !DILocation(line: 1101, column: 95, scope: !2835)
!2839 = !DILocation(line: 1101, column: 49, scope: !2835)
!2840 = !DILocation(line: 1101, column: 16, scope: !2835, atomGroup: 8, atomRank: 2)
!2841 = !DILocation(line: 1101, column: 9, scope: !2835, atomGroup: 8, atomRank: 1)
!2842 = !DILocation(line: 1103, column: 14, scope: !2843, atomGroup: 9, atomRank: 2)
!2843 = distinct !DILexicalBlock(scope: !2817, file: !139, line: 1103, column: 9)
!2844 = !DILocation(line: 1103, column: 14, scope: !2843, atomGroup: 9, atomRank: 1)
!2845 = !DILocation(line: 1106, column: 77, scope: !2817)
!2846 = !DILocation(line: 1106, column: 91, scope: !2817)
!2847 = !DILocation(line: 1106, column: 45, scope: !2817)
!2848 = !DILocation(line: 1106, column: 12, scope: !2817, atomGroup: 11, atomRank: 2)
!2849 = !DILocation(line: 1106, column: 5, scope: !2817, atomGroup: 11, atomRank: 1)
!2850 = !DILocation(line: 1107, column: 1, scope: !2817, atomGroup: 12, atomRank: 1)
!2851 = distinct !DISubprogram(name: "EftAura_Finish", scope: !139, file: !139, line: 1110, type: !1323, scopeLine: 1110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2852, keyInstructions: true)
!2852 = !{!2853, !2854}
!2853 = !DILocalVariable(name: "objId", arg: 1, scope: !2851, file: !139, line: 1110, type: !9)
!2854 = !DILocalVariable(name: "task", scope: !2851, file: !139, line: 1111, type: !2135)
!2855 = !DILocation(line: 0, scope: !2851)
!2856 = !DILocation(line: 1111, column: 69, scope: !2851)
!2857 = !DILocation(line: 1111, column: 84, scope: !2851)
!2858 = !DILocation(line: 1111, column: 38, scope: !2851)
!2859 = !DILocation(line: 1111, column: 38, scope: !2851, atomGroup: 1, atomRank: 2)
!2860 = !DILocation(line: 1113, column: 14, scope: !2861, atomGroup: 2, atomRank: 2)
!2861 = distinct !DILexicalBlock(scope: !2851, file: !139, line: 1113, column: 9)
!2862 = !DILocation(line: 1113, column: 14, scope: !2861, atomGroup: 2, atomRank: 1)
!2863 = !DILocation(line: 1114, column: 47, scope: !2864)
!2864 = distinct !DILexicalBlock(scope: !2861, file: !139, line: 1113, column: 20)
!2865 = !DILocation(line: 1114, column: 60, scope: !2864)
!2866 = !DILocation(line: 1114, column: 60, scope: !2864, atomGroup: 3, atomRank: 2)
!2867 = !DILocation(line: 1114, column: 60, scope: !2864, atomGroup: 3, atomRank: 1)
!2868 = !DILocation(line: 1115, column: 5, scope: !2864)
!2869 = !DILocation(line: 1116, column: 5, scope: !2851, atomGroup: 5, atomRank: 1)
!2870 = distinct !DISubprogram(name: "EftAura_CommandAlt", scope: !139, file: !139, line: 1120, type: !2128, scopeLine: 1120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2871, keyInstructions: true)
!2871 = !{!2872, !2873}
!2872 = !DILocalVariable(name: "objId", arg: 1, scope: !2870, file: !139, line: 1120, type: !9)
!2873 = !DILocalVariable(name: "cmd", arg: 2, scope: !2870, file: !139, line: 1120, type: !9)
!2874 = distinct !DIAssignID()
!2875 = !DILocation(line: 0, scope: !2870)
!2876 = !DILocation(line: 1121, column: 5, scope: !2870, atomGroup: 1, atomRank: 1)
!2877 = !DILocation(line: 0, scope: !2127, inlinedAt: !2878)
!2878 = distinct !DILocation(line: 1123, column: 9, scope: !2879)
!2879 = distinct !DILexicalBlock(scope: !2870, file: !139, line: 1121, column: 18)
!2880 = !DILocation(line: 775, column: 5, scope: !2127, inlinedAt: !2878)
!2881 = !DILocation(line: 779, column: 40, scope: !2141, inlinedAt: !2878)
!2882 = !DILocation(line: 779, column: 55, scope: !2141, inlinedAt: !2878)
!2883 = !DILocation(line: 779, column: 9, scope: !2141, inlinedAt: !2878)
!2884 = !DILocation(line: 779, column: 68, scope: !2141, inlinedAt: !2878, atomGroup: 1, atomRank: 2)
!2885 = !DILocation(line: 779, column: 68, scope: !2141, inlinedAt: !2878, atomGroup: 1, atomRank: 1)
!2886 = !DILocation(line: 780, column: 19, scope: !2147, inlinedAt: !2878, atomGroup: 2, atomRank: 1)
!2887 = distinct !DIAssignID()
!2888 = !DILocation(line: 781, column: 13, scope: !2147, inlinedAt: !2878)
!2889 = !DILocation(line: 781, column: 21, scope: !2147, inlinedAt: !2878, atomGroup: 3, atomRank: 1)
!2890 = distinct !DIAssignID()
!2891 = !DILocation(line: 782, column: 36, scope: !2147, inlinedAt: !2878)
!2892 = !DILocation(line: 782, column: 16, scope: !2147, inlinedAt: !2878, atomGroup: 4, atomRank: 3)
!2893 = !DILocation(line: 782, column: 16, scope: !2147, inlinedAt: !2878, atomGroup: 4, atomRank: 2)
!2894 = !DILocation(line: 783, column: 18, scope: !2156, inlinedAt: !2878, atomGroup: 5, atomRank: 2)
!2895 = !DILocation(line: 783, column: 18, scope: !2156, inlinedAt: !2878, atomGroup: 5, atomRank: 1)
!2896 = !DILocation(line: 784, column: 44, scope: !2159, inlinedAt: !2878)
!2897 = !DILocation(line: 784, column: 59, scope: !2159, inlinedAt: !2878)
!2898 = !DILocation(line: 784, column: 13, scope: !2159, inlinedAt: !2878)
!2899 = !DILocation(line: 784, column: 72, scope: !2159, inlinedAt: !2878, atomGroup: 6, atomRank: 1)
!2900 = !DILocation(line: 788, column: 5, scope: !2147, inlinedAt: !2878)
!2901 = !DILocation(line: 789, column: 76, scope: !2165, inlinedAt: !2878)
!2902 = !DILocation(line: 789, column: 76, scope: !2165, inlinedAt: !2878, atomGroup: 8, atomRank: 2)
!2903 = !DILocation(line: 790, column: 15, scope: !2165, inlinedAt: !2878)
!2904 = !DILocation(line: 790, column: 19, scope: !2165, inlinedAt: !2878)
!2905 = !DILocation(line: 790, column: 27, scope: !2165, inlinedAt: !2878, atomGroup: 9, atomRank: 1)
!2906 = !DILocation(line: 791, column: 23, scope: !2165, inlinedAt: !2878)
!2907 = !DILocation(line: 791, column: 56, scope: !2165, inlinedAt: !2878)
!2908 = !DILocation(line: 791, column: 9, scope: !2165, inlinedAt: !2878)
!2909 = !DILocation(line: 794, column: 1, scope: !2127, inlinedAt: !2878)
!2910 = !DILocation(line: 1124, column: 9, scope: !2879, atomGroup: 2, atomRank: 1)
!2911 = !DILocation(line: 0, scope: !2178, inlinedAt: !2912)
!2912 = distinct !DILocation(line: 1126, column: 9, scope: !2879)
!2913 = !DILocation(line: 799, column: 69, scope: !2178, inlinedAt: !2912)
!2914 = !DILocation(line: 799, column: 84, scope: !2178, inlinedAt: !2912)
!2915 = !DILocation(line: 799, column: 38, scope: !2178, inlinedAt: !2912)
!2916 = !DILocation(line: 799, column: 38, scope: !2178, inlinedAt: !2912, atomGroup: 1, atomRank: 2)
!2917 = !DILocation(line: 802, column: 14, scope: !2190, inlinedAt: !2912, atomGroup: 2, atomRank: 2)
!2918 = !DILocation(line: 802, column: 14, scope: !2190, inlinedAt: !2912, atomGroup: 2, atomRank: 1)
!2919 = !DILocation(line: 803, column: 22, scope: !2193, inlinedAt: !2912)
!2920 = !DILocation(line: 803, column: 22, scope: !2193, inlinedAt: !2912, atomGroup: 3, atomRank: 2)
!2921 = !DILocation(line: 804, column: 21, scope: !2196, inlinedAt: !2912)
!2922 = !DILocation(line: 804, column: 27, scope: !2196, inlinedAt: !2912)
!2923 = !DILocation(line: 804, column: 27, scope: !2196, inlinedAt: !2912, atomGroup: 4, atomRank: 2)
!2924 = !DILocation(line: 804, column: 13, scope: !2196, inlinedAt: !2912, atomGroup: 4, atomRank: 1)
!2925 = !DILocation(line: 807, column: 19, scope: !2201, inlinedAt: !2912)
!2926 = !DILocation(line: 807, column: 24, scope: !2201, inlinedAt: !2912, atomGroup: 6, atomRank: 2)
!2927 = !DILocation(line: 807, column: 24, scope: !2201, inlinedAt: !2912, atomGroup: 6, atomRank: 1)
!2928 = !DILocation(line: 818, column: 29, scope: !2222, inlinedAt: !2912, atomGroup: 14, atomRank: 2)
!2929 = !DILocation(line: 818, column: 29, scope: !2222, inlinedAt: !2912, atomGroup: 14, atomRank: 1)
!2930 = !DILocation(line: 819, column: 13, scope: !2222, inlinedAt: !2912)
!2931 = !DILocation(line: 0, scope: !2851, inlinedAt: !2932)
!2932 = distinct !DILocation(line: 1129, column: 9, scope: !2879)
!2933 = !DILocation(line: 1111, column: 69, scope: !2851, inlinedAt: !2932)
!2934 = !DILocation(line: 1111, column: 84, scope: !2851, inlinedAt: !2932)
!2935 = !DILocation(line: 1111, column: 38, scope: !2851, inlinedAt: !2932)
!2936 = !DILocation(line: 1111, column: 38, scope: !2851, inlinedAt: !2932, atomGroup: 1, atomRank: 2)
!2937 = !DILocation(line: 1113, column: 14, scope: !2861, inlinedAt: !2932, atomGroup: 2, atomRank: 2)
!2938 = !DILocation(line: 1113, column: 14, scope: !2861, inlinedAt: !2932, atomGroup: 2, atomRank: 1)
!2939 = !DILocation(line: 1114, column: 47, scope: !2864, inlinedAt: !2932)
!2940 = !DILocation(line: 1114, column: 60, scope: !2864, inlinedAt: !2932)
!2941 = !DILocation(line: 1114, column: 60, scope: !2864, inlinedAt: !2932, atomGroup: 3, atomRank: 2)
!2942 = !DILocation(line: 1114, column: 60, scope: !2864, inlinedAt: !2932, atomGroup: 3, atomRank: 1)
!2943 = !DILocation(line: 1115, column: 5, scope: !2864, inlinedAt: !2932)
!2944 = !DILocation(line: 1132, column: 5, scope: !2870, atomGroup: 5, atomRank: 1)
!2945 = distinct !DISubprogram(name: "EftBolt_AllocSegs", scope: !139, file: !139, line: 1137, type: !2946, scopeLine: 1137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2968, keyInstructions: true)
!2946 = !DISubroutineType(types: !2947)
!2947 = !{!9, !2948, !9}
!2948 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2949, size: 64)
!2949 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBolt", file: !5, line: 236, baseType: !2950)
!2950 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBolt", file: !5, line: 218, size: 1152, elements: !2951)
!2951 = !{!2952, !2953, !2954, !2955, !2956, !2957, !2958, !2959, !2960, !2961, !2962, !2963, !2964, !2965, !2966, !2967}
!2952 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !2950, file: !5, line: 219, baseType: !416, size: 32)
!2953 = !DIDerivedType(tag: DW_TAG_member, name: "shown", scope: !2950, file: !5, line: 220, baseType: !9, size: 32, offset: 32)
!2954 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2950, file: !5, line: 222, baseType: !9, size: 32, offset: 64)
!2955 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2950, file: !5, line: 223, baseType: !9, size: 32, offset: 96)
!2956 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !2950, file: !5, line: 224, baseType: !9, size: 32, offset: 128)
!2957 = !DIDerivedType(tag: DW_TAG_member, name: "nodeA", scope: !2950, file: !5, line: 225, baseType: !9, size: 32, offset: 160)
!2958 = !DIDerivedType(tag: DW_TAG_member, name: "nodeB", scope: !2950, file: !5, line: 226, baseType: !9, size: 32, offset: 192)
!2959 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !2950, file: !5, line: 227, baseType: !32, size: 32, offset: 224)
!2960 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !2950, file: !5, line: 228, baseType: !32, size: 32, offset: 256)
!2961 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !2950, file: !5, line: 229, baseType: !65, size: 96, offset: 288)
!2962 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2950, file: !5, line: 230, baseType: !47, size: 128, offset: 384)
!2963 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !2950, file: !5, line: 231, baseType: !47, size: 128, offset: 512)
!2964 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !2950, file: !5, line: 232, baseType: !47, size: 128, offset: 640)
!2965 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !2950, file: !5, line: 233, baseType: !47, size: 128, offset: 768)
!2966 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !2950, file: !5, line: 234, baseType: !47, size: 128, offset: 896)
!2967 = !DIDerivedType(tag: DW_TAG_member, name: "normal", scope: !2950, file: !5, line: 235, baseType: !47, size: 128, offset: 1024)
!2968 = !{!2969, !2970, !2971, !2972, !2973, !2974, !2975, !2976}
!2969 = !DILocalVariable(name: "bolt", arg: 1, scope: !2945, file: !139, line: 1137, type: !2948)
!2970 = !DILocalVariable(name: "count", arg: 2, scope: !2945, file: !139, line: 1137, type: !9)
!2971 = !DILocalVariable(name: "prev", scope: !2945, file: !139, line: 1138, type: !416)
!2972 = !DILocalVariable(name: "first", scope: !2945, file: !139, line: 1139, type: !9)
!2973 = !DILocalVariable(name: "tries", scope: !2945, file: !139, line: 1140, type: !9)
!2974 = !DILocalVariable(name: "got", scope: !2945, file: !139, line: 1141, type: !9)
!2975 = !DILocalVariable(name: "idx", scope: !2945, file: !139, line: 1142, type: !9)
!2976 = !DILocalVariable(name: "seg", scope: !2945, file: !139, line: 1143, type: !416)
!2977 = !DILocation(line: 0, scope: !2945)
!2978 = !DILocation(line: 1145, column: 11, scope: !2945)
!2979 = !DILocation(line: 1146, column: 43, scope: !2980)
!2980 = distinct !DILexicalBlock(scope: !2945, file: !139, line: 1146, column: 5)
!2981 = !DILocation(line: 1146, column: 27, scope: !2980, atomGroup: 396, atomRank: 1)
!2982 = !DILocation(line: 1146, column: 5, scope: !2945, atomGroup: 397, atomRank: 1)
!2983 = !DILocation(line: 1145, column: 25, scope: !2945)
!2984 = !DILocation(line: 1145, column: 25, scope: !2945, atomGroup: 4, atomRank: 2)
!2985 = !DILocation(line: 1146, column: 5, scope: !2945)
!2986 = !DILocation(line: 1147, column: 50, scope: !2987)
!2987 = distinct !DILexicalBlock(scope: !2980, file: !139, line: 1146, column: 60)
!2988 = !DILocation(line: 1147, column: 92, scope: !2987)
!2989 = !DILocation(line: 1147, column: 73, scope: !2987)
!2990 = !DILocation(line: 1147, column: 71, scope: !2987, atomGroup: 8, atomRank: 4)
!2991 = !DILocation(line: 1147, column: 15, scope: !2987, atomGroup: 8, atomRank: 2)
!2992 = !DILocation(line: 1148, column: 18, scope: !2993)
!2993 = distinct !DILexicalBlock(scope: !2987, file: !139, line: 1148, column: 13)
!2994 = !DILocation(line: 1148, column: 24, scope: !2993, atomGroup: 9, atomRank: 2)
!2995 = !DILocation(line: 1148, column: 24, scope: !2993, atomGroup: 9, atomRank: 1)
!2996 = !DILocation(line: 1166, column: 12, scope: !2987, atomGroup: 22, atomRank: 2)
!2997 = !DILocation(line: 1149, column: 18, scope: !2998)
!2998 = distinct !DILexicalBlock(scope: !2993, file: !139, line: 1148, column: 30)
!2999 = !DILocation(line: 1149, column: 23, scope: !2998, atomGroup: 10, atomRank: 1)
!3000 = !DILocation(line: 1150, column: 17, scope: !3001, atomGroup: 11, atomRank: 2)
!3001 = distinct !DILexicalBlock(scope: !2998, file: !139, line: 1150, column: 17)
!3002 = !DILocation(line: 1150, column: 17, scope: !3001, atomGroup: 11, atomRank: 1)
!3003 = !DILocation(line: 1151, column: 28, scope: !3004, atomGroup: 12, atomRank: 1)
!3004 = distinct !DILexicalBlock(scope: !3001, file: !139, line: 1150, column: 24)
!3005 = !DILocation(line: 1153, column: 13, scope: !3004)
!3006 = !DILocation(line: 1154, column: 23, scope: !3007)
!3007 = distinct !DILexicalBlock(scope: !3001, file: !139, line: 1153, column: 20)
!3008 = !DILocation(line: 1154, column: 28, scope: !3007, atomGroup: 14, atomRank: 1)
!3009 = !DILocation(line: 1157, column: 41, scope: !2998, atomGroup: 16, atomRank: 2)
!3010 = !DILocation(line: 1157, column: 13, scope: !2998)
!3011 = !DILocation(line: 1157, column: 27, scope: !2998)
!3012 = !DILocation(line: 1157, column: 35, scope: !2998, atomGroup: 16, atomRank: 1)
!3013 = !DILocation(line: 1158, column: 19, scope: !3014)
!3014 = distinct !DILexicalBlock(scope: !2998, file: !139, line: 1158, column: 17)
!3015 = !DILocation(line: 1158, column: 33, scope: !3014)
!3016 = !DILocation(line: 1158, column: 57, scope: !3014)
!3017 = !DILocation(line: 1158, column: 41, scope: !3014, atomGroup: 17, atomRank: 2)
!3018 = !DILocation(line: 1158, column: 17, scope: !3014, atomGroup: 17, atomRank: 1)
!3019 = !DILocation(line: 1159, column: 39, scope: !3020, atomGroup: 18, atomRank: 1)
!3020 = distinct !DILexicalBlock(scope: !3014, file: !139, line: 1158, column: 66)
!3021 = !DILocation(line: 1160, column: 13, scope: !3020)
!3022 = !DILocation(line: 1161, column: 16, scope: !2998, atomGroup: 19, atomRank: 2)
!3023 = !DILocation(line: 1162, column: 21, scope: !3024, atomGroup: 20, atomRank: 2)
!3024 = distinct !DILexicalBlock(scope: !2998, file: !139, line: 1162, column: 17)
!3025 = !DILocation(line: 1162, column: 21, scope: !3024, atomGroup: 20, atomRank: 1)
!3026 = !DILocation(line: 1167, column: 20, scope: !3027)
!3027 = distinct !DILexicalBlock(scope: !2987, file: !139, line: 1167, column: 13)
!3028 = !DILocation(line: 1167, column: 34, scope: !3027)
!3029 = !DILocation(line: 1167, column: 17, scope: !3027, atomGroup: 23, atomRank: 2)
!3030 = !DILocation(line: 1167, column: 17, scope: !3027, atomGroup: 23, atomRank: 1)
!3031 = !DILocation(line: 1146, column: 56, scope: !2980, atomGroup: 25, atomRank: 2)
!3032 = !DILocation(line: 1146, column: 27, scope: !2980, atomGroup: 6, atomRank: 1)
!3033 = !DILocation(line: 1146, column: 5, scope: !2945, atomGroup: 7, atomRank: 1)
!3034 = distinct !{!3034, !2985, !3035}
!3035 = !DILocation(line: 1170, column: 5, scope: !2945)
!3036 = !DILocation(line: 1171, column: 11, scope: !2945)
!3037 = !DILocation(line: 1171, column: 17, scope: !2945, atomGroup: 27, atomRank: 1)
!3038 = !DILocation(line: 1172, column: 11, scope: !2945)
!3039 = !DILocation(line: 1172, column: 17, scope: !2945, atomGroup: 28, atomRank: 1)
!3040 = !DILocation(line: 1173, column: 5, scope: !2945, atomGroup: 30, atomRank: 1)
!3041 = distinct !DISubprogram(name: "EftBolt_FreeSegs", scope: !139, file: !139, line: 1177, type: !3042, scopeLine: 1177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3044, keyInstructions: true)
!3042 = !DISubroutineType(types: !3043)
!3043 = !{null, !2948}
!3044 = !{!3045, !3046, !3047}
!3045 = !DILocalVariable(name: "bolt", arg: 1, scope: !3041, file: !139, line: 1177, type: !2948)
!3046 = !DILocalVariable(name: "seg", scope: !3041, file: !139, line: 1178, type: !416)
!3047 = !DILocalVariable(name: "next", scope: !3041, file: !139, line: 1179, type: !416)
!3048 = !DILocation(line: 0, scope: !3041)
!3049 = !DILocation(line: 1181, column: 15, scope: !3050)
!3050 = distinct !DILexicalBlock(scope: !3041, file: !139, line: 1181, column: 9)
!3051 = !DILocation(line: 1181, column: 20, scope: !3050, atomGroup: 1, atomRank: 2)
!3052 = !DILocation(line: 1181, column: 20, scope: !3050, atomGroup: 1, atomRank: 1)
!3053 = !DILocation(line: 0, scope: !3054)
!3054 = distinct !DILexicalBlock(scope: !3050, file: !139, line: 1181, column: 26)
!3055 = !DILocation(line: 1184, column: 25, scope: !3056)
!3056 = distinct !DILexicalBlock(scope: !3054, file: !139, line: 1183, column: 12)
!3057 = !DILocation(line: 1184, column: 25, scope: !3056, atomGroup: 3, atomRank: 2)
!3058 = !DILocation(line: 1185, column: 24, scope: !3056, atomGroup: 4, atomRank: 1)
!3059 = !DILocation(line: 1187, column: 23, scope: !3054, atomGroup: 6, atomRank: 1)
!3060 = !DILocation(line: 1187, column: 9, scope: !3056, atomGroup: 7, atomRank: 1)
!3061 = distinct !{!3061, !3062, !3063}
!3062 = !DILocation(line: 1183, column: 9, scope: !3054)
!3063 = !DILocation(line: 1187, column: 27, scope: !3054)
!3064 = !DILocation(line: 1189, column: 16, scope: !3041, atomGroup: 8, atomRank: 1)
!3065 = !DILocation(line: 1190, column: 1, scope: !3041, atomGroup: 9, atomRank: 1)
!3066 = distinct !DISubprogram(name: "EftBolt_Shape", scope: !139, file: !139, line: 1199, type: !3067, scopeLine: 1199, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3069, keyInstructions: true)
!3067 = !DISubroutineType(types: !3068)
!3068 = !{null, !2948, !434, !434, !32}
!3069 = !{!3070, !3071, !3072, !3073, !3074, !3075, !3076, !3077, !3078, !3079, !3080, !3081, !3082, !3083, !3084, !3085, !3086, !3087, !3088, !3089, !3090}
!3070 = !DILocalVariable(name: "bolt", arg: 1, scope: !3066, file: !139, line: 1199, type: !2948)
!3071 = !DILocalVariable(name: "start", arg: 2, scope: !3066, file: !139, line: 1199, type: !434)
!3072 = !DILocalVariable(name: "end", arg: 3, scope: !3066, file: !139, line: 1199, type: !434)
!3073 = !DILocalVariable(name: "scale", arg: 4, scope: !3066, file: !139, line: 1199, type: !32)
!3074 = !DILocalVariable(name: "p0", scope: !3066, file: !139, line: 1200, type: !47)
!3075 = !DILocalVariable(name: "p1", scope: !3066, file: !139, line: 1201, type: !47)
!3076 = !DILocalVariable(name: "off", scope: !3066, file: !139, line: 1202, type: !47)
!3077 = !DILocalVariable(name: "step", scope: !3066, file: !139, line: 1203, type: !47)
!3078 = !DILocalVariable(name: "side", scope: !3066, file: !139, line: 1204, type: !47)
!3079 = !DILocalVariable(name: "up", scope: !3066, file: !139, line: 1205, type: !47)
!3080 = !DILocalVariable(name: "dir", scope: !3066, file: !139, line: 1206, type: !47)
!3081 = !DILocalVariable(name: "amp", scope: !3066, file: !139, line: 1207, type: !32)
!3082 = !DILocalVariable(name: "bright", scope: !3066, file: !139, line: 1208, type: !32)
!3083 = !DILocalVariable(name: "r1", scope: !3066, file: !139, line: 1209, type: !32)
!3084 = !DILocalVariable(name: "r2", scope: !3066, file: !139, line: 1210, type: !32)
!3085 = !DILocalVariable(name: "t", scope: !3066, file: !139, line: 1211, type: !32)
!3086 = !DILocalVariable(name: "count", scope: !3066, file: !139, line: 1212, type: !9)
!3087 = !DILocalVariable(name: "thick", scope: !3066, file: !139, line: 1213, type: !9)
!3088 = !DILocalVariable(name: "n", scope: !3066, file: !139, line: 1214, type: !9)
!3089 = !DILocalVariable(name: "seg", scope: !3066, file: !139, line: 1215, type: !416)
!3090 = !DILocalVariable(name: "link", scope: !3066, file: !139, line: 1216, type: !3091)
!3091 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !416, size: 32)
!3092 = distinct !DIAssignID()
!3093 = !DILocation(line: 0, scope: !3066)
!3094 = distinct !DIAssignID()
!3095 = distinct !DIAssignID()
!3096 = distinct !DIAssignID()
!3097 = distinct !DIAssignID()
!3098 = distinct !DIAssignID()
!3099 = distinct !DIAssignID()
!3100 = !DILocation(line: 1200, column: 5, scope: !3066)
!3101 = !DILocation(line: 1201, column: 5, scope: !3066)
!3102 = !DILocation(line: 1202, column: 5, scope: !3066)
!3103 = !DILocation(line: 1203, column: 5, scope: !3066)
!3104 = !DILocation(line: 1204, column: 5, scope: !3066)
!3105 = !DILocation(line: 1205, column: 5, scope: !3066)
!3106 = !DILocation(line: 1206, column: 5, scope: !3066)
!3107 = !DILocation(line: 1218, column: 10, scope: !3066, atomGroup: 4, atomRank: 3)
!3108 = !DILocation(line: 1218, column: 10, scope: !3066, atomGroup: 4, atomRank: 2)
!3109 = !DILocation(line: 1219, column: 10, scope: !3066, atomGroup: 5, atomRank: 3)
!3110 = !DILocation(line: 1219, column: 10, scope: !3066, atomGroup: 5, atomRank: 2)
!3111 = !DILocation(line: 1220, column: 19, scope: !3066)
!3112 = !DILocation(line: 1220, column: 19, scope: !3066, atomGroup: 6, atomRank: 2)
!3113 = !DILocation(line: 1221, column: 8, scope: !3066, atomGroup: 7, atomRank: 2)
!3114 = !DILocation(line: 1222, column: 5, scope: !3066)
!3115 = !DILocation(line: 1223, column: 5, scope: !3066)
!3116 = !DILocation(line: 1224, column: 36, scope: !3066)
!3117 = !DILocation(line: 1224, column: 5, scope: !3066)
!3118 = !DILocation(line: 1225, column: 8, scope: !3066, atomGroup: 8, atomRank: 2)
!3119 = !DILocation(line: 1226, column: 5, scope: !3066)
!3120 = !DILocation(line: 1227, column: 8, scope: !3066, atomGroup: 9, atomRank: 2)
!3121 = !DILocation(line: 1228, column: 5, scope: !3066)
!3122 = !DILocation(line: 1229, column: 8, scope: !3066, atomGroup: 10, atomRank: 2)
!3123 = !DILocation(line: 1230, column: 8, scope: !3066, atomGroup: 11, atomRank: 2)
!3124 = !DILocation(line: 1231, column: 5, scope: !3066)
!3125 = !DILocation(line: 1234, column: 8, scope: !3066, atomGroup: 14, atomRank: 2)
!3126 = !DILocation(line: 1235, column: 16, scope: !3066)
!3127 = !DILocation(line: 1235, column: 18, scope: !3066)
!3128 = !DILocation(line: 1235, column: 10, scope: !3066)
!3129 = !DILocation(line: 1235, column: 10, scope: !3066, atomGroup: 15, atomRank: 2)
!3130 = !DILocation(line: 1235, column: 10, scope: !3066, atomGroup: 15, atomRank: 1)
!3131 = distinct !DIAssignID()
!3132 = !DILocation(line: 1236, column: 16, scope: !3066)
!3133 = !DILocation(line: 1236, column: 18, scope: !3066)
!3134 = !DILocation(line: 1236, column: 8, scope: !3066)
!3135 = !DILocation(line: 1236, column: 10, scope: !3066)
!3136 = !DILocation(line: 1236, column: 10, scope: !3066, atomGroup: 16, atomRank: 2)
!3137 = !DILocation(line: 1236, column: 10, scope: !3066, atomGroup: 16, atomRank: 1)
!3138 = distinct !DIAssignID()
!3139 = !DILocation(line: 1237, column: 16, scope: !3066)
!3140 = !DILocation(line: 1237, column: 18, scope: !3066)
!3141 = !DILocation(line: 1237, column: 8, scope: !3066)
!3142 = !DILocation(line: 1237, column: 10, scope: !3066)
!3143 = !DILocation(line: 1237, column: 10, scope: !3066, atomGroup: 17, atomRank: 2)
!3144 = !DILocation(line: 1237, column: 10, scope: !3066, atomGroup: 17, atomRank: 1)
!3145 = distinct !DIAssignID()
!3146 = !DILocation(line: 1238, column: 18, scope: !3066, atomGroup: 18, atomRank: 2)
!3147 = !DILocation(line: 1238, column: 11, scope: !3066, atomGroup: 18, atomRank: 1)
!3148 = distinct !DIAssignID()
!3149 = !DILocation(line: 1239, column: 18, scope: !3066, atomGroup: 19, atomRank: 2)
!3150 = !DILocation(line: 1239, column: 9, scope: !3066)
!3151 = !DILocation(line: 1239, column: 11, scope: !3066, atomGroup: 19, atomRank: 1)
!3152 = distinct !DIAssignID()
!3153 = !DILocation(line: 1240, column: 18, scope: !3066, atomGroup: 20, atomRank: 2)
!3154 = !DILocation(line: 1240, column: 9, scope: !3066)
!3155 = !DILocation(line: 1240, column: 11, scope: !3066, atomGroup: 20, atomRank: 1)
!3156 = distinct !DIAssignID()
!3157 = !DILocation(line: 1241, column: 9, scope: !3066)
!3158 = !DILocation(line: 1241, column: 11, scope: !3066, atomGroup: 21, atomRank: 1)
!3159 = distinct !DIAssignID()
!3160 = !DILocation(line: 1242, column: 12, scope: !3066, atomGroup: 22, atomRank: 2)
!3161 = !DILocation(line: 1243, column: 12, scope: !3066)
!3162 = !DILocation(line: 1243, column: 18, scope: !3066, atomGroup: 398, atomRank: 1)
!3163 = !DILocation(line: 1243, column: 5, scope: !3066, atomGroup: 399, atomRank: 1)
!3164 = !DILocation(line: 1245, column: 20, scope: !3165)
!3165 = distinct !DILexicalBlock(scope: !3066, file: !139, line: 1243, column: 24)
!3166 = !DILocation(line: 1245, column: 20, scope: !3165, atomGroup: 26, atomRank: 2)
!3167 = !DILocation(line: 1245, column: 20, scope: !3165, atomGroup: 26, atomRank: 1)
!3168 = !DILocation(line: 1246, column: 15, scope: !3169, atomGroup: 27, atomRank: 2)
!3169 = distinct !DILexicalBlock(scope: !3165, file: !139, line: 1246, column: 13)
!3170 = !DILocation(line: 0, scope: !3169)
!3171 = !DILocation(line: 1246, column: 15, scope: !3169, atomGroup: 27, atomRank: 1)
!3172 = !DILocation(line: 1247, column: 59, scope: !3173)
!3173 = distinct !DILexicalBlock(scope: !3169, file: !139, line: 1246, column: 21)
!3174 = !DILocation(line: 1247, column: 54, scope: !3173)
!3175 = !DILocation(line: 1247, column: 71, scope: !3173)
!3176 = !DILocation(line: 1247, column: 51, scope: !3173)
!3177 = !DILocation(line: 1247, column: 87, scope: !3173)
!3178 = !DILocation(line: 1247, column: 103, scope: !3173, atomGroup: 28, atomRank: 2)
!3179 = !DILocation(line: 1248, column: 27, scope: !3173)
!3180 = !DILocation(line: 1248, column: 29, scope: !3173)
!3181 = !DILocation(line: 1248, column: 19, scope: !3173)
!3182 = !DILocation(line: 1248, column: 19, scope: !3173, atomGroup: 29, atomRank: 2)
!3183 = distinct !DIAssignID()
!3184 = !DILocation(line: 1249, column: 27, scope: !3173)
!3185 = !DILocation(line: 1249, column: 29, scope: !3173)
!3186 = !DILocation(line: 1249, column: 19, scope: !3173)
!3187 = !DILocation(line: 1249, column: 19, scope: !3173, atomGroup: 30, atomRank: 2)
!3188 = distinct !DIAssignID()
!3189 = !DILocation(line: 1250, column: 27, scope: !3173)
!3190 = !DILocation(line: 1250, column: 29, scope: !3173)
!3191 = distinct !DIAssignID()
!3192 = !DILocation(line: 1251, column: 9, scope: !3173)
!3193 = !DILocation(line: 1253, column: 51, scope: !3194)
!3194 = distinct !DILexicalBlock(scope: !3169, file: !139, line: 1251, column: 16)
!3195 = !DILocation(line: 1253, column: 67, scope: !3194)
!3196 = !DILocation(line: 1253, column: 84, scope: !3194, atomGroup: 33, atomRank: 2)
!3197 = !DILocation(line: 1254, column: 19, scope: !3194, atomGroup: 34, atomRank: 2)
!3198 = !DILocation(line: 1255, column: 23, scope: !3199, atomGroup: 35, atomRank: 1)
!3199 = distinct !DILexicalBlock(scope: !3194, file: !139, line: 1255, column: 17)
!3200 = !DILocation(line: 1258, column: 27, scope: !3194)
!3201 = !DILocation(line: 1258, column: 29, scope: !3194)
!3202 = !DILocation(line: 1258, column: 19, scope: !3194)
!3203 = !DILocation(line: 1258, column: 19, scope: !3194, atomGroup: 37, atomRank: 2)
!3204 = !DILocation(line: 1258, column: 19, scope: !3194, atomGroup: 37, atomRank: 1)
!3205 = distinct !DIAssignID()
!3206 = !DILocation(line: 1259, column: 27, scope: !3194)
!3207 = !DILocation(line: 1259, column: 29, scope: !3194)
!3208 = !DILocation(line: 1259, column: 19, scope: !3194)
!3209 = !DILocation(line: 1259, column: 19, scope: !3194, atomGroup: 38, atomRank: 2)
!3210 = !DILocation(line: 1259, column: 19, scope: !3194, atomGroup: 38, atomRank: 1)
!3211 = distinct !DIAssignID()
!3212 = !DILocation(line: 1260, column: 27, scope: !3194)
!3213 = !DILocation(line: 1260, column: 29, scope: !3194)
!3214 = !DILocation(line: 1260, column: 19, scope: !3194)
!3215 = !DILocation(line: 1260, column: 19, scope: !3194, atomGroup: 39, atomRank: 2)
!3216 = !DILocation(line: 1260, column: 19, scope: !3194, atomGroup: 39, atomRank: 1)
!3217 = distinct !DIAssignID()
!3218 = !DILocation(line: 1261, column: 13, scope: !3194)
!3219 = !DILocation(line: 1262, column: 13, scope: !3194)
!3220 = !DILocation(line: 1263, column: 23, scope: !3194)
!3221 = !DILocation(line: 1263, column: 20, scope: !3194)
!3222 = !DILocation(line: 1263, column: 20, scope: !3194, atomGroup: 40, atomRank: 2)
!3223 = !DILocation(line: 1263, column: 20, scope: !3194, atomGroup: 40, atomRank: 1)
!3224 = distinct !DIAssignID()
!3225 = !DILocation(line: 1264, column: 20, scope: !3194)
!3226 = !DILocation(line: 1264, column: 20, scope: !3194, atomGroup: 41, atomRank: 2)
!3227 = !DILocation(line: 1264, column: 20, scope: !3194, atomGroup: 41, atomRank: 1)
!3228 = distinct !DIAssignID()
!3229 = !DILocation(line: 1265, column: 20, scope: !3194)
!3230 = !DILocation(line: 1265, column: 20, scope: !3194, atomGroup: 42, atomRank: 2)
!3231 = !DILocation(line: 1265, column: 20, scope: !3194, atomGroup: 42, atomRank: 1)
!3232 = distinct !DIAssignID()
!3233 = !DILocation(line: 1266, column: 47, scope: !3194)
!3234 = !DILocation(line: 1266, column: 60, scope: !3194)
!3235 = !DILocation(line: 1266, column: 52, scope: !3194)
!3236 = !DILocation(line: 1266, column: 34, scope: !3194)
!3237 = !DILocation(line: 1266, column: 32, scope: !3194)
!3238 = !DILocation(line: 1266, column: 68, scope: !3194)
!3239 = !DILocation(line: 1266, column: 84, scope: !3194, atomGroup: 43, atomRank: 2)
!3240 = !DILocation(line: 1267, column: 24, scope: !3194)
!3241 = !DILocation(line: 1267, column: 19, scope: !3194)
!3242 = !DILocation(line: 1267, column: 36, scope: !3194)
!3243 = !DILocation(line: 1267, column: 51, scope: !3194)
!3244 = !DILocation(line: 1267, column: 67, scope: !3194)
!3245 = !DILocation(line: 1267, column: 15, scope: !3194, atomGroup: 44, atomRank: 2)
!3246 = !DILocation(line: 1268, column: 27, scope: !3194)
!3247 = !DILocation(line: 1268, column: 29, scope: !3194)
!3248 = !DILocation(line: 1268, column: 19, scope: !3194)
!3249 = !DILocation(line: 1268, column: 19, scope: !3194, atomGroup: 45, atomRank: 2)
!3250 = !DILocation(line: 1269, column: 27, scope: !3194)
!3251 = !DILocation(line: 1269, column: 29, scope: !3194)
!3252 = !DILocation(line: 1269, column: 19, scope: !3194)
!3253 = !DILocation(line: 1269, column: 19, scope: !3194, atomGroup: 46, atomRank: 2)
!3254 = !DILocation(line: 1270, column: 27, scope: !3194)
!3255 = !DILocation(line: 1270, column: 29, scope: !3194)
!3256 = !DILocation(line: 1272, column: 14, scope: !3165)
!3257 = !DILocation(line: 1272, column: 20, scope: !3165, atomGroup: 48, atomRank: 1)
!3258 = !DILocation(line: 1273, column: 26, scope: !3165, atomGroup: 49, atomRank: 2)
!3259 = !DILocation(line: 1273, column: 18, scope: !3165)
!3260 = !DILocation(line: 1273, column: 20, scope: !3165, atomGroup: 49, atomRank: 1)
!3261 = !DILocation(line: 1274, column: 26, scope: !3165, atomGroup: 50, atomRank: 2)
!3262 = !DILocation(line: 1274, column: 18, scope: !3165)
!3263 = !DILocation(line: 1274, column: 20, scope: !3165, atomGroup: 50, atomRank: 1)
!3264 = !DILocation(line: 1275, column: 18, scope: !3165)
!3265 = !DILocation(line: 1275, column: 20, scope: !3165, atomGroup: 51, atomRank: 1)
!3266 = !DILocation(line: 1276, column: 33, scope: !3165)
!3267 = !DILocation(line: 1276, column: 25, scope: !3165, atomGroup: 52, atomRank: 3)
!3268 = !DILocation(line: 1276, column: 13, scope: !3165, atomGroup: 52, atomRank: 2)
!3269 = !DILocation(line: 1277, column: 20, scope: !3165)
!3270 = !DILocation(line: 1277, column: 15, scope: !3165)
!3271 = !DILocation(line: 1277, column: 32, scope: !3165, atomGroup: 53, atomRank: 2)
!3272 = distinct !DIAssignID()
!3273 = distinct !DIAssignID()
!3274 = distinct !DIAssignID()
!3275 = distinct !DIAssignID()
!3276 = distinct !DIAssignID()
!3277 = distinct !DIAssignID()
!3278 = !DILocation(line: 0, scope: !3279)
!3279 = distinct !DILexicalBlock(scope: !3165, file: !139, line: 1278, column: 13)
!3280 = !DILocation(line: 1297, column: 21, scope: !3165)
!3281 = !DILocation(line: 1297, column: 16, scope: !3165)
!3282 = !DILocation(line: 1297, column: 33, scope: !3165)
!3283 = !DILocation(line: 1297, column: 48, scope: !3165)
!3284 = !DILocation(line: 1297, column: 64, scope: !3165)
!3285 = !DILocation(line: 1297, column: 81, scope: !3165, atomGroup: 71, atomRank: 2)
!3286 = !DILocation(line: 1298, column: 21, scope: !3165)
!3287 = !DILocation(line: 1298, column: 23, scope: !3165)
!3288 = !DILocation(line: 1298, column: 15, scope: !3165)
!3289 = !DILocation(line: 1298, column: 15, scope: !3165, atomGroup: 72, atomRank: 2)
!3290 = !DILocation(line: 1298, column: 15, scope: !3165, atomGroup: 72, atomRank: 1)
!3291 = distinct !DIAssignID()
!3292 = !DILocation(line: 1299, column: 21, scope: !3165)
!3293 = !DILocation(line: 1299, column: 23, scope: !3165)
!3294 = !DILocation(line: 1299, column: 15, scope: !3165)
!3295 = !DILocation(line: 1299, column: 15, scope: !3165, atomGroup: 73, atomRank: 2)
!3296 = !DILocation(line: 1299, column: 15, scope: !3165, atomGroup: 73, atomRank: 1)
!3297 = distinct !DIAssignID()
!3298 = !DILocation(line: 1300, column: 21, scope: !3165)
!3299 = !DILocation(line: 1300, column: 23, scope: !3165)
!3300 = !DILocation(line: 1300, column: 15, scope: !3165)
!3301 = !DILocation(line: 1300, column: 15, scope: !3165, atomGroup: 74, atomRank: 2)
!3302 = !DILocation(line: 1300, column: 15, scope: !3165, atomGroup: 74, atomRank: 1)
!3303 = distinct !DIAssignID()
!3304 = !DILocation(line: 1301, column: 14, scope: !3165)
!3305 = !DILocation(line: 1301, column: 16, scope: !3165, atomGroup: 75, atomRank: 1)
!3306 = !DILocation(line: 1302, column: 14, scope: !3165)
!3307 = !DILocation(line: 1302, column: 16, scope: !3165, atomGroup: 76, atomRank: 1)
!3308 = !DILocation(line: 1303, column: 14, scope: !3165)
!3309 = !DILocation(line: 1303, column: 16, scope: !3165, atomGroup: 77, atomRank: 1)
!3310 = !DILocation(line: 1304, column: 14, scope: !3165)
!3311 = !DILocation(line: 1304, column: 23, scope: !3165, atomGroup: 78, atomRank: 1)
!3312 = !DILocation(line: 1305, column: 14, scope: !3165)
!3313 = !DILocation(line: 1305, column: 20, scope: !3165, atomGroup: 79, atomRank: 1)
!3314 = !DILocation(line: 1306, column: 20, scope: !3315, atomGroup: 80, atomRank: 1)
!3315 = distinct !DILexicalBlock(scope: !3165, file: !139, line: 1306, column: 13)
!3316 = !DILocation(line: 1306, column: 28, scope: !3315)
!3317 = !DILocation(line: 1306, column: 33, scope: !3315, atomGroup: 81, atomRank: 2)
!3318 = !DILocation(line: 1306, column: 20, scope: !3315, atomGroup: 81, atomRank: 1)
!3319 = !DILocation(line: 1307, column: 18, scope: !3320, atomGroup: 82, atomRank: 2)
!3320 = distinct !DILexicalBlock(scope: !3315, file: !139, line: 1306, column: 39)
!3321 = !DILocation(line: 1308, column: 24, scope: !3320)
!3322 = !DILocation(line: 1308, column: 24, scope: !3320, atomGroup: 83, atomRank: 2)
!3323 = !DILocation(line: 1308, column: 24, scope: !3320, atomGroup: 83, atomRank: 1)
!3324 = !DILocation(line: 1309, column: 23, scope: !3325, atomGroup: 84, atomRank: 2)
!3325 = distinct !DILexicalBlock(scope: !3320, file: !139, line: 1309, column: 17)
!3326 = !DILocation(line: 0, scope: !3325)
!3327 = !DILocation(line: 1316, column: 23, scope: !3328, atomGroup: 89, atomRank: 2)
!3328 = distinct !DILexicalBlock(scope: !3320, file: !139, line: 1316, column: 17)
!3329 = !DILocation(line: 1316, column: 23, scope: !3328, atomGroup: 89, atomRank: 1)
!3330 = !DILocation(line: 1323, column: 21, scope: !3165)
!3331 = !DILocation(line: 1319, column: 9, scope: !3320)
!3332 = !DILocation(line: 1324, column: 21, scope: !3165)
!3333 = !DILocation(line: 1322, column: 10, scope: !3165, atomGroup: 93, atomRank: 2)
!3334 = !DILocation(line: 1323, column: 14, scope: !3165)
!3335 = !DILocation(line: 1323, column: 21, scope: !3165, atomGroup: 94, atomRank: 2)
!3336 = !DILocation(line: 1323, column: 21, scope: !3165, atomGroup: 94, atomRank: 1)
!3337 = !DILocation(line: 1324, column: 14, scope: !3165)
!3338 = !DILocation(line: 1324, column: 21, scope: !3165, atomGroup: 95, atomRank: 2)
!3339 = !DILocation(line: 1324, column: 21, scope: !3165, atomGroup: 95, atomRank: 1)
!3340 = !DILocation(line: 1325, column: 22, scope: !3165, atomGroup: 96, atomRank: 2)
!3341 = !DILocation(line: 1243, column: 18, scope: !3066, atomGroup: 23, atomRank: 1)
!3342 = !DILocation(line: 1243, column: 5, scope: !3066, atomGroup: 24, atomRank: 1)
!3343 = distinct !{!3343, !3344, !3345}
!3344 = !DILocation(line: 1243, column: 5, scope: !3066)
!3345 = !DILocation(line: 1326, column: 5, scope: !3066)
!3346 = !DILocation(line: 1327, column: 1, scope: !3066)
!3347 = !DILocation(line: 1327, column: 1, scope: !3066, atomGroup: 97, atomRank: 1)
!3348 = !DISubprogram(name: "Port_Rand", scope: !139, file: !139, line: 92, type: !1205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3349 = !DISubprogram(name: "Vec3_Cross", scope: !139, file: !139, line: 103, type: !596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3350 = !DISubprogram(name: "Vec4_Add", scope: !139, file: !139, line: 98, type: !596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3351 = distinct !DISubprogram(name: "EftBolt_Step", scope: !139, file: !139, line: 1351, type: !3352, scopeLine: 1351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3354, keyInstructions: true)
!3352 = !DISubroutineType(types: !3353)
!3353 = !{!9, !2948, !32}
!3354 = !{!3355, !3356, !3357, !3358, !3359, !3360, !3361, !3362, !3363, !3364, !3365}
!3355 = !DILocalVariable(name: "bolt", arg: 1, scope: !3351, file: !139, line: 1351, type: !2948)
!3356 = !DILocalVariable(name: "scale", arg: 2, scope: !3351, file: !139, line: 1351, type: !32)
!3357 = !DILocalVariable(name: "d", scope: !3351, file: !139, line: 1352, type: !47)
!3358 = !DILocalVariable(name: "seg", scope: !3351, file: !139, line: 1353, type: !416)
!3359 = !DILocalVariable(name: "next", scope: !3351, file: !139, line: 1354, type: !416)
!3360 = !DILocalVariable(name: "link", scope: !3351, file: !139, line: 1355, type: !3091)
!3361 = !DILocalVariable(name: "n", scope: !3351, file: !139, line: 1356, type: !9)
!3362 = !DILocalVariable(name: "done", scope: !3351, file: !139, line: 1357, type: !9)
!3363 = !DILocalVariable(name: "flags", scope: !3351, file: !139, line: 1358, type: !9)
!3364 = !DILocalVariable(name: "t", scope: !3351, file: !139, line: 1359, type: !32)
!3365 = !DILocalVariable(name: "limit", scope: !3351, file: !139, line: 1360, type: !32)
!3366 = distinct !DIAssignID()
!3367 = !DILocation(line: 0, scope: !3351)
!3368 = !DILocation(line: 1352, column: 5, scope: !3351)
!3369 = !DILocation(line: 1362, column: 5, scope: !3351)
!3370 = !DILocation(line: 1363, column: 12, scope: !3351, atomGroup: 3, atomRank: 2)
!3371 = !DILocation(line: 1364, column: 12, scope: !3351)
!3372 = !DILocation(line: 1364, column: 18, scope: !3351, atomGroup: 400, atomRank: 1)
!3373 = !DILocation(line: 1364, column: 5, scope: !3351, atomGroup: 401, atomRank: 1)
!3374 = !DILocation(line: 1366, column: 21, scope: !3375)
!3375 = distinct !DILexicalBlock(scope: !3351, file: !139, line: 1364, column: 24)
!3376 = !DILocation(line: 1366, column: 21, scope: !3375, atomGroup: 7, atomRank: 2)
!3377 = !DILocation(line: 1367, column: 19, scope: !3378)
!3378 = distinct !DILexicalBlock(scope: !3375, file: !139, line: 1367, column: 13)
!3379 = !DILocation(line: 1367, column: 25, scope: !3378)
!3380 = !DILocation(line: 1367, column: 25, scope: !3378, atomGroup: 8, atomRank: 2)
!3381 = !DILocation(line: 1367, column: 25, scope: !3378, atomGroup: 8, atomRank: 1)
!3382 = !DILocation(line: 1368, column: 24, scope: !3383)
!3383 = distinct !DILexicalBlock(scope: !3378, file: !139, line: 1367, column: 30)
!3384 = !DILocation(line: 1368, column: 24, scope: !3383, atomGroup: 9, atomRank: 2)
!3385 = !DILocation(line: 1368, column: 24, scope: !3383, atomGroup: 9, atomRank: 1)
!3386 = !DILocation(line: 1369, column: 30, scope: !3387)
!3387 = distinct !DILexicalBlock(scope: !3383, file: !139, line: 1369, column: 17)
!3388 = !DILocation(line: 1369, column: 30, scope: !3387, atomGroup: 10, atomRank: 2)
!3389 = !DILocation(line: 1369, column: 17, scope: !3387, atomGroup: 10, atomRank: 1)
!3390 = !DILocation(line: 1370, column: 29, scope: !3391)
!3391 = distinct !DILexicalBlock(scope: !3392, file: !139, line: 1370, column: 21)
!3392 = distinct !DILexicalBlock(scope: !3387, file: !139, line: 1369, column: 39)
!3393 = !DILocation(line: 1370, column: 43, scope: !3391)
!3394 = !DILocation(line: 1370, column: 35, scope: !3391)
!3395 = !DILocation(line: 1370, column: 49, scope: !3391, atomGroup: 11, atomRank: 2)
!3396 = !DILocation(line: 1370, column: 21, scope: !3391, atomGroup: 11, atomRank: 1)
!3397 = !DILocation(line: 1371, column: 32, scope: !3398, atomGroup: 12, atomRank: 2)
!3398 = distinct !DILexicalBlock(scope: !3391, file: !139, line: 1370, column: 55)
!3399 = !DILocation(line: 1372, column: 17, scope: !3398)
!3400 = !DILocation(line: 1375, column: 25, scope: !3401)
!3401 = distinct !DILexicalBlock(scope: !3402, file: !139, line: 1375, column: 17)
!3402 = distinct !DILexicalBlock(scope: !3378, file: !139, line: 1374, column: 16)
!3403 = !DILocation(line: 1375, column: 31, scope: !3401, atomGroup: 13, atomRank: 2)
!3404 = !DILocation(line: 1379, column: 22, scope: !3375, atomGroup: 15, atomRank: 2)
!3405 = !DILocation(line: 1375, column: 17, scope: !3401, atomGroup: 13, atomRank: 1)
!3406 = !DILocation(line: 1376, column: 28, scope: !3407, atomGroup: 14, atomRank: 2)
!3407 = distinct !DILexicalBlock(scope: !3401, file: !139, line: 1375, column: 37)
!3408 = !DILocation(line: 1377, column: 13, scope: !3407)
!3409 = !DILocation(line: 0, scope: !3378)
!3410 = !DILocation(line: 1380, column: 21, scope: !3411)
!3411 = distinct !DILexicalBlock(scope: !3375, file: !139, line: 1380, column: 13)
!3412 = !DILocation(line: 1380, column: 21, scope: !3411, atomGroup: 16, atomRank: 2)
!3413 = !DILocation(line: 1380, column: 13, scope: !3411, atomGroup: 16, atomRank: 1)
!3414 = !DILocation(line: 1381, column: 23, scope: !3415)
!3415 = distinct !DILexicalBlock(scope: !3416, file: !139, line: 1381, column: 17)
!3416 = distinct !DILexicalBlock(scope: !3411, file: !139, line: 1380, column: 27)
!3417 = !DILocation(line: 1381, column: 23, scope: !3415, atomGroup: 17, atomRank: 2)
!3418 = !DILocation(line: 1381, column: 23, scope: !3415, atomGroup: 17, atomRank: 1)
!3419 = !DILocation(line: 1382, column: 29, scope: !3420)
!3420 = distinct !DILexicalBlock(scope: !3421, file: !139, line: 1382, column: 21)
!3421 = distinct !DILexicalBlock(scope: !3415, file: !139, line: 1381, column: 28)
!3422 = !DILocation(line: 1382, column: 29, scope: !3420, atomGroup: 18, atomRank: 2)
!3423 = !DILocation(line: 0, scope: !3420)
!3424 = !DILocation(line: 1382, column: 21, scope: !3420, atomGroup: 18, atomRank: 1)
!3425 = !DILocation(line: 1383, column: 48, scope: !3426, atomGroup: 19, atomRank: 2)
!3426 = distinct !DILexicalBlock(scope: !3420, file: !139, line: 1382, column: 35)
!3427 = !DILocation(line: 1383, column: 26, scope: !3426)
!3428 = !DILocation(line: 1383, column: 32, scope: !3426, atomGroup: 19, atomRank: 1)
!3429 = !DILocation(line: 1384, column: 31, scope: !3430)
!3430 = distinct !DILexicalBlock(scope: !3426, file: !139, line: 1384, column: 25)
!3431 = !DILocation(line: 1384, column: 31, scope: !3430, atomGroup: 20, atomRank: 2)
!3432 = !DILocation(line: 1384, column: 31, scope: !3430, atomGroup: 20, atomRank: 1)
!3433 = !DILocation(line: 1385, column: 35, scope: !3434)
!3434 = distinct !DILexicalBlock(scope: !3435, file: !139, line: 1385, column: 29)
!3435 = distinct !DILexicalBlock(scope: !3430, file: !139, line: 1384, column: 39)
!3436 = !DILocation(line: 1385, column: 40, scope: !3434, atomGroup: 21, atomRank: 2)
!3437 = !DILocation(line: 0, scope: !3434)
!3438 = !DILocation(line: 1393, column: 40, scope: !3426, atomGroup: 26, atomRank: 2)
!3439 = !DILocation(line: 1393, column: 32, scope: !3426, atomGroup: 26, atomRank: 1)
!3440 = !DILocation(line: 1394, column: 17, scope: !3426)
!3441 = !DILocation(line: 1395, column: 26, scope: !3442)
!3442 = distinct !DILexicalBlock(scope: !3420, file: !139, line: 1394, column: 24)
!3443 = !DILocation(line: 1395, column: 32, scope: !3442, atomGroup: 27, atomRank: 1)
!3444 = !DILocation(line: 1396, column: 31, scope: !3445)
!3445 = distinct !DILexicalBlock(scope: !3442, file: !139, line: 1396, column: 25)
!3446 = !DILocation(line: 1396, column: 31, scope: !3445, atomGroup: 28, atomRank: 2)
!3447 = !DILocation(line: 1396, column: 31, scope: !3445, atomGroup: 28, atomRank: 1)
!3448 = !DILocation(line: 1397, column: 35, scope: !3449)
!3449 = distinct !DILexicalBlock(scope: !3450, file: !139, line: 1397, column: 29)
!3450 = distinct !DILexicalBlock(scope: !3445, file: !139, line: 1396, column: 39)
!3451 = !DILocation(line: 1397, column: 40, scope: !3449, atomGroup: 29, atomRank: 2)
!3452 = !DILocation(line: 0, scope: !3449)
!3453 = !DILocation(line: 1405, column: 40, scope: !3442, atomGroup: 34, atomRank: 2)
!3454 = !DILocation(line: 1405, column: 32, scope: !3442, atomGroup: 34, atomRank: 1)
!3455 = !DILocation(line: 1408, column: 26, scope: !3456)
!3456 = distinct !DILexicalBlock(scope: !3411, file: !139, line: 1408, column: 20)
!3457 = !DILocation(line: 1408, column: 26, scope: !3456, atomGroup: 35, atomRank: 2)
!3458 = !DILocation(line: 1408, column: 26, scope: !3456, atomGroup: 35, atomRank: 1)
!3459 = !DILocation(line: 1409, column: 18, scope: !3460)
!3460 = distinct !DILexicalBlock(scope: !3456, file: !139, line: 1408, column: 34)
!3461 = !DILocation(line: 1409, column: 25, scope: !3460)
!3462 = !DILocation(line: 1409, column: 25, scope: !3460, atomGroup: 36, atomRank: 2)
!3463 = !DILocation(line: 1409, column: 25, scope: !3460, atomGroup: 36, atomRank: 1)
!3464 = !DILocation(line: 1410, column: 18, scope: !3460)
!3465 = !DILocation(line: 1410, column: 25, scope: !3460)
!3466 = !DILocation(line: 1410, column: 25, scope: !3460, atomGroup: 37, atomRank: 2)
!3467 = !DILocation(line: 1410, column: 25, scope: !3460, atomGroup: 37, atomRank: 1)
!3468 = !DILocation(line: 1411, column: 22, scope: !3469, atomGroup: 38, atomRank: 2)
!3469 = distinct !DILexicalBlock(scope: !3460, file: !139, line: 1411, column: 17)
!3470 = !DILocation(line: 1411, column: 22, scope: !3469, atomGroup: 38, atomRank: 1)
!3471 = !DILocation(line: 1412, column: 37, scope: !3472)
!3472 = distinct !DILexicalBlock(scope: !3469, file: !139, line: 1411, column: 28)
!3473 = !DILocation(line: 1412, column: 30, scope: !3472)
!3474 = !DILocation(line: 1412, column: 48, scope: !3472)
!3475 = !DILocation(line: 1412, column: 42, scope: !3472)
!3476 = !DILocation(line: 1412, column: 17, scope: !3472)
!3477 = !DILocation(line: 1413, column: 13, scope: !3472)
!3478 = !DILocation(line: 1414, column: 27, scope: !3479)
!3479 = distinct !DILexicalBlock(scope: !3469, file: !139, line: 1413, column: 20)
!3480 = !DILocation(line: 1414, column: 22, scope: !3479)
!3481 = !DILocation(line: 1414, column: 39, scope: !3479)
!3482 = !DILocation(line: 1414, column: 54, scope: !3479, atomGroup: 39, atomRank: 2)
!3483 = !DILocation(line: 1415, column: 33, scope: !3479)
!3484 = !DILocation(line: 1415, column: 35, scope: !3479, atomGroup: 40, atomRank: 2)
!3485 = !DILocation(line: 1415, column: 21, scope: !3479, atomGroup: 40, atomRank: 1)
!3486 = distinct !DIAssignID()
!3487 = !DILocation(line: 1416, column: 33, scope: !3479)
!3488 = !DILocation(line: 1416, column: 35, scope: !3479, atomGroup: 41, atomRank: 2)
!3489 = !DILocation(line: 1416, column: 21, scope: !3479, atomGroup: 41, atomRank: 1)
!3490 = distinct !DIAssignID()
!3491 = !DILocation(line: 1417, column: 33, scope: !3479)
!3492 = !DILocation(line: 1417, column: 35, scope: !3479, atomGroup: 42, atomRank: 2)
!3493 = !DILocation(line: 1417, column: 21, scope: !3479, atomGroup: 42, atomRank: 1)
!3494 = distinct !DIAssignID()
!3495 = !DILocation(line: 1418, column: 27, scope: !3479)
!3496 = !DILocation(line: 1418, column: 22, scope: !3479)
!3497 = !DILocation(line: 1418, column: 39, scope: !3479)
!3498 = !DILocation(line: 1418, column: 54, scope: !3479)
!3499 = !DILocation(line: 1418, column: 78, scope: !3479)
!3500 = !DILocation(line: 1418, column: 73, scope: !3479)
!3501 = !DILocation(line: 1418, column: 90, scope: !3479)
!3502 = !DILocation(line: 1418, column: 105, scope: !3479)
!3503 = !DILocation(line: 1418, column: 70, scope: !3479)
!3504 = !DILocation(line: 1418, column: 121, scope: !3479, atomGroup: 43, atomRank: 2)
!3505 = !DILocation(line: 1419, column: 37, scope: !3479)
!3506 = !DILocation(line: 1419, column: 39, scope: !3479)
!3507 = !DILocation(line: 1419, column: 21, scope: !3479)
!3508 = !DILocation(line: 1419, column: 21, scope: !3479, atomGroup: 44, atomRank: 2)
!3509 = !DILocation(line: 1419, column: 21, scope: !3479, atomGroup: 44, atomRank: 1)
!3510 = distinct !DIAssignID()
!3511 = !DILocation(line: 1420, column: 37, scope: !3479)
!3512 = !DILocation(line: 1420, column: 39, scope: !3479)
!3513 = !DILocation(line: 1420, column: 21, scope: !3479)
!3514 = !DILocation(line: 1420, column: 21, scope: !3479, atomGroup: 45, atomRank: 2)
!3515 = !DILocation(line: 1420, column: 21, scope: !3479, atomGroup: 45, atomRank: 1)
!3516 = distinct !DIAssignID()
!3517 = !DILocation(line: 1421, column: 37, scope: !3479)
!3518 = !DILocation(line: 1421, column: 39, scope: !3479)
!3519 = !DILocation(line: 1421, column: 21, scope: !3479)
!3520 = !DILocation(line: 1421, column: 21, scope: !3479, atomGroup: 46, atomRank: 2)
!3521 = !DILocation(line: 1421, column: 21, scope: !3479, atomGroup: 46, atomRank: 1)
!3522 = distinct !DIAssignID()
!3523 = !DILocation(line: 1422, column: 17, scope: !3479)
!3524 = !DILocation(line: 1423, column: 17, scope: !3479)
!3525 = !DILocation(line: 1425, column: 29, scope: !3460)
!3526 = !DILocation(line: 1425, column: 18, scope: !3460)
!3527 = !DILocation(line: 1425, column: 24, scope: !3460)
!3528 = !DILocation(line: 1425, column: 24, scope: !3460, atomGroup: 47, atomRank: 2)
!3529 = !DILocation(line: 1425, column: 24, scope: !3460, atomGroup: 47, atomRank: 1)
!3530 = !DILocation(line: 1426, column: 29, scope: !3460)
!3531 = !DILocation(line: 1426, column: 22, scope: !3460)
!3532 = !DILocation(line: 1426, column: 24, scope: !3460)
!3533 = !DILocation(line: 1426, column: 24, scope: !3460, atomGroup: 48, atomRank: 2)
!3534 = !DILocation(line: 1426, column: 24, scope: !3460, atomGroup: 48, atomRank: 1)
!3535 = !DILocation(line: 1427, column: 29, scope: !3460)
!3536 = !DILocation(line: 1427, column: 22, scope: !3460)
!3537 = !DILocation(line: 1427, column: 24, scope: !3460)
!3538 = !DILocation(line: 1427, column: 24, scope: !3460, atomGroup: 49, atomRank: 2)
!3539 = !DILocation(line: 1427, column: 24, scope: !3460, atomGroup: 49, atomRank: 1)
!3540 = !DILocation(line: 1428, column: 32, scope: !3460)
!3541 = !DILocation(line: 1428, column: 41, scope: !3460)
!3542 = !DILocation(line: 1428, column: 18, scope: !3460)
!3543 = !DILocation(line: 1428, column: 24, scope: !3460)
!3544 = !DILocation(line: 1428, column: 24, scope: !3460, atomGroup: 50, atomRank: 2)
!3545 = !DILocation(line: 1428, column: 24, scope: !3460, atomGroup: 50, atomRank: 1)
!3546 = !DILocation(line: 1429, column: 35, scope: !3460, atomGroup: 51, atomRank: 2)
!3547 = !DILocation(line: 1430, column: 28, scope: !3548, atomGroup: 52, atomRank: 2)
!3548 = distinct !DILexicalBlock(scope: !3460, file: !139, line: 1430, column: 17)
!3549 = !DILocation(line: 1430, column: 28, scope: !3548, atomGroup: 52, atomRank: 1)
!3550 = !DILocation(line: 1431, column: 28, scope: !3551, atomGroup: 53, atomRank: 1)
!3551 = distinct !DILexicalBlock(scope: !3548, file: !139, line: 1430, column: 38)
!3552 = !DILocation(line: 1432, column: 33, scope: !3553)
!3553 = distinct !DILexicalBlock(scope: !3551, file: !139, line: 1432, column: 21)
!3554 = !DILocation(line: 1432, column: 39, scope: !3553)
!3555 = !DILocation(line: 1432, column: 25, scope: !3553, atomGroup: 54, atomRank: 2)
!3556 = !DILocation(line: 1432, column: 21, scope: !3553, atomGroup: 54, atomRank: 1)
!3557 = !DILocation(line: 1438, column: 10, scope: !3375, atomGroup: 57, atomRank: 2)
!3558 = !DILocation(line: 1364, column: 18, scope: !3351, atomGroup: 4, atomRank: 1)
!3559 = !DILocation(line: 1364, column: 5, scope: !3351, atomGroup: 5, atomRank: 1)
!3560 = distinct !{!3560, !3561, !3562}
!3561 = !DILocation(line: 1364, column: 5, scope: !3351)
!3562 = !DILocation(line: 1439, column: 5, scope: !3351)
!3563 = !DILocation(line: 1357, column: 9, scope: !3351, atomGroup: 2, atomRank: 1)
!3564 = !DILocation(line: 1441, column: 1, scope: !3351)
!3565 = !DILocation(line: 1440, column: 5, scope: !3351, atomGroup: 59, atomRank: 1)
!3566 = distinct !DISubprogram(name: "EftBolt_Draw", scope: !139, file: !139, line: 1460, type: !3567, scopeLine: 1460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3615, keyInstructions: true)
!3567 = !DISubroutineType(types: !3568)
!3568 = !{null, !3569, !2948, !32}
!3569 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3570, size: 64)
!3570 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoltWork", file: !5, line: 277, baseType: !3571)
!3571 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoltWork", file: !5, line: 262, size: 30080, elements: !3572)
!3572 = !{!3573, !3574, !3575, !3577, !3579, !3605, !3606, !3607, !3608, !3609, !3611, !3612, !3613, !3614}
!3573 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3571, file: !5, line: 263, baseType: !9, size: 32)
!3574 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3571, file: !5, line: 264, baseType: !9, size: 32, offset: 32)
!3575 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !3571, file: !5, line: 265, baseType: !3576, size: 64, offset: 64)
!3576 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 64, elements: !472)
!3577 = !DIDerivedType(tag: DW_TAG_member, name: "bolt", scope: !3571, file: !5, line: 266, baseType: !3578, size: 11520, offset: 128)
!3578 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2949, size: 11520, elements: !232)
!3579 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !3571, file: !5, line: 267, baseType: !3580, size: 17920, offset: 11648)
!3580 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3581, size: 17920, elements: !3603)
!3581 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoltFlash", file: !5, line: 259, baseType: !3582)
!3582 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoltFlash", file: !5, line: 239, size: 896, elements: !3583)
!3583 = !{!3584, !3585, !3586, !3587, !3588, !3589, !3590, !3591, !3592, !3593, !3594, !3595, !3596, !3597, !3598, !3599, !3600, !3601, !3602}
!3584 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3582, file: !5, line: 240, baseType: !9, size: 32)
!3585 = !DIDerivedType(tag: DW_TAG_member, name: "nodeA", scope: !3582, file: !5, line: 241, baseType: !9, size: 32, offset: 32)
!3586 = !DIDerivedType(tag: DW_TAG_member, name: "nodeB", scope: !3582, file: !5, line: 242, baseType: !9, size: 32, offset: 64)
!3587 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !3582, file: !5, line: 243, baseType: !9, size: 32, offset: 96)
!3588 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !3582, file: !5, line: 244, baseType: !9, size: 32, offset: 128)
!3589 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !3582, file: !5, line: 245, baseType: !32, size: 32, offset: 160)
!3590 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3582, file: !5, line: 246, baseType: !32, size: 32, offset: 192)
!3591 = !DIDerivedType(tag: DW_TAG_member, name: "sizeRate", scope: !3582, file: !5, line: 247, baseType: !32, size: 32, offset: 224)
!3592 = !DIDerivedType(tag: DW_TAG_member, name: "alphaRate", scope: !3582, file: !5, line: 248, baseType: !32, size: 32, offset: 256)
!3593 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !3582, file: !5, line: 249, baseType: !32, size: 32, offset: 288)
!3594 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !3582, file: !5, line: 250, baseType: !32, size: 32, offset: 320)
!3595 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !3582, file: !5, line: 251, baseType: !32, size: 32, offset: 352)
!3596 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3582, file: !5, line: 252, baseType: !47, size: 128, offset: 384)
!3597 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !3582, file: !5, line: 253, baseType: !47, size: 128, offset: 512)
!3598 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !3582, file: !5, line: 254, baseType: !32, size: 32, offset: 640)
!3599 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !3582, file: !5, line: 255, baseType: !32, size: 32, offset: 672)
!3600 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !3582, file: !5, line: 256, baseType: !32, size: 32, offset: 704)
!3601 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !3582, file: !5, line: 257, baseType: !32, size: 32, offset: 736)
!3602 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !3582, file: !5, line: 258, baseType: !47, size: 128, offset: 768)
!3603 = !{!3604}
!3604 = !DISubrange(count: 20)
!3605 = !DIDerivedType(tag: DW_TAG_member, name: "paramFlags", scope: !3571, file: !5, line: 268, baseType: !9, size: 32, offset: 29568)
!3606 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !3571, file: !5, line: 269, baseType: !9, size: 32, offset: 29600)
!3607 = !DIDerivedType(tag: DW_TAG_member, name: "boltCount", scope: !3571, file: !5, line: 270, baseType: !9, size: 32, offset: 29632)
!3608 = !DIDerivedType(tag: DW_TAG_member, name: "orderPos", scope: !3571, file: !5, line: 271, baseType: !9, size: 32, offset: 29664)
!3609 = !DIDerivedType(tag: DW_TAG_member, name: "order", scope: !3571, file: !5, line: 272, baseType: !3610, size: 128, offset: 29696)
!3610 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !182)
!3611 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !3571, file: !5, line: 273, baseType: !200, size: 64, offset: 29824)
!3612 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !3571, file: !5, line: 274, baseType: !126, size: 64, offset: 29888)
!3613 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !3571, file: !5, line: 275, baseType: !32, size: 32, offset: 29952)
!3614 = !DIDerivedType(tag: DW_TAG_member, name: "unkEA4", scope: !3571, file: !5, line: 276, baseType: !65, size: 96, offset: 29984)
!3615 = !{!3616, !3617, !3618, !3619, !3620, !3622, !3623, !3624, !3625, !3626, !3627, !3628, !3629, !3630, !3631, !3632, !3633, !3634, !3635, !3636, !3637, !3638, !3639, !3640, !3641, !3642}
!3616 = !DILocalVariable(name: "work", arg: 1, scope: !3566, file: !139, line: 1460, type: !3569)
!3617 = !DILocalVariable(name: "bolt", arg: 2, scope: !3566, file: !139, line: 1460, type: !2948)
!3618 = !DILocalVariable(name: "alpha", arg: 3, scope: !3566, file: !139, line: 1460, type: !32)
!3619 = !DILocalVariable(name: "quad", scope: !3566, file: !139, line: 1461, type: !350)
!3620 = !DILocalVariable(name: "prev", scope: !3566, file: !139, line: 1462, type: !3621)
!3621 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 256, elements: !133)
!3622 = !DILocalVariable(name: "st", scope: !3566, file: !139, line: 1463, type: !350)
!3623 = !DILocalVariable(name: "uv", scope: !3566, file: !139, line: 1464, type: !350)
!3624 = !DILocalVariable(name: "org", scope: !3566, file: !139, line: 1465, type: !47)
!3625 = !DILocalVariable(name: "p", scope: !3566, file: !139, line: 1466, type: !47)
!3626 = !DILocalVariable(name: "cam", scope: !3566, file: !139, line: 1467, type: !47)
!3627 = !DILocalVariable(name: "side", scope: !3566, file: !139, line: 1468, type: !47)
!3628 = !DILocalVariable(name: "toCam", scope: !3566, file: !139, line: 1469, type: !47)
!3629 = !DILocalVariable(name: "tmp", scope: !3566, file: !139, line: 1470, type: !47)
!3630 = !DILocalVariable(name: "scr", scope: !3566, file: !139, line: 1471, type: !632)
!3631 = !DILocalVariable(name: "col0", scope: !3566, file: !139, line: 1472, type: !3610)
!3632 = !DILocalVariable(name: "col1", scope: !3566, file: !139, line: 1473, type: !3610)
!3633 = !DILocalVariable(name: "clipped", scope: !3566, file: !139, line: 1474, type: !9)
!3634 = !DILocalVariable(name: "first", scope: !3566, file: !139, line: 1475, type: !9)
!3635 = !DILocalVariable(name: "n", scope: !3566, file: !139, line: 1476, type: !9)
!3636 = !DILocalVariable(name: "n1", scope: !3566, file: !139, line: 1477, type: !9)
!3637 = !DILocalVariable(name: "seg", scope: !3566, file: !139, line: 1478, type: !416)
!3638 = !DILocalVariable(name: "next", scope: !3566, file: !139, line: 1479, type: !416)
!3639 = !DILocalVariable(name: "link", scope: !3566, file: !139, line: 1480, type: !3091)
!3640 = !DILocalVariable(name: "pkt", scope: !3566, file: !139, line: 1481, type: !258)
!3641 = !DILocalVariable(name: "i", scope: !3566, file: !139, line: 1482, type: !9)
!3642 = !DILocalVariable(name: "z", scope: !3566, file: !139, line: 1483, type: !9)
!3643 = distinct !DIAssignID()
!3644 = !DILocation(line: 0, scope: !3566)
!3645 = distinct !DIAssignID()
!3646 = distinct !DIAssignID()
!3647 = distinct !DIAssignID()
!3648 = distinct !DIAssignID()
!3649 = distinct !DIAssignID()
!3650 = distinct !DIAssignID()
!3651 = distinct !DIAssignID()
!3652 = distinct !DIAssignID()
!3653 = distinct !DIAssignID()
!3654 = distinct !DIAssignID()
!3655 = distinct !DIAssignID()
!3656 = distinct !DIAssignID()
!3657 = !DILocation(line: 1461, column: 5, scope: !3566)
!3658 = !DILocation(line: 1462, column: 5, scope: !3566)
!3659 = !DILocation(line: 1463, column: 5, scope: !3566)
!3660 = !DILocation(line: 1464, column: 5, scope: !3566)
!3661 = !DILocation(line: 1465, column: 5, scope: !3566)
!3662 = !DILocation(line: 1466, column: 5, scope: !3566)
!3663 = !DILocation(line: 1467, column: 5, scope: !3566)
!3664 = !DILocation(line: 1468, column: 5, scope: !3566)
!3665 = !DILocation(line: 1469, column: 5, scope: !3566)
!3666 = !DILocation(line: 1470, column: 5, scope: !3566)
!3667 = !DILocation(line: 1471, column: 5, scope: !3566)
!3668 = !DILocation(line: 1472, column: 5, scope: !3566)
!3669 = !DILocation(line: 1473, column: 5, scope: !3566)
!3670 = !DILocation(line: 1485, column: 22, scope: !3566)
!3671 = !DILocation(line: 1485, column: 35, scope: !3566)
!3672 = !DILocation(line: 1485, column: 21, scope: !3566)
!3673 = !DILocation(line: 1485, column: 5, scope: !3566)
!3674 = !DILocation(line: 1486, column: 27, scope: !3566)
!3675 = !DILocation(line: 1486, column: 39, scope: !3566)
!3676 = !DILocation(line: 1486, column: 5, scope: !3566)
!3677 = !DILocation(line: 1489, column: 17, scope: !3566, atomGroup: 3, atomRank: 2)
!3678 = !DILocation(line: 1489, column: 30, scope: !3679)
!3679 = distinct !DILexicalBlock(scope: !3566, file: !139, line: 1489, column: 5)
!3680 = !DILocation(line: 1489, column: 36, scope: !3679, atomGroup: 404, atomRank: 1)
!3681 = !DILocation(line: 1489, column: 5, scope: !3566, atomGroup: 405, atomRank: 1)
!3682 = !DILocation(line: 1491, column: 21, scope: !3683)
!3683 = distinct !DILexicalBlock(scope: !3679, file: !139, line: 1489, column: 61)
!3684 = !DILocation(line: 1491, column: 21, scope: !3683, atomGroup: 7, atomRank: 2)
!3685 = !DILocation(line: 1492, column: 18, scope: !3686, atomGroup: 8, atomRank: 2)
!3686 = distinct !DILexicalBlock(scope: !3683, file: !139, line: 1492, column: 13)
!3687 = !DILocation(line: 1492, column: 18, scope: !3686, atomGroup: 8, atomRank: 1)
!3688 = !DILocation(line: 1495, column: 20, scope: !3689)
!3689 = distinct !DILexicalBlock(scope: !3683, file: !139, line: 1495, column: 13)
!3690 = !DILocation(line: 1495, column: 26, scope: !3689)
!3691 = !DILocation(line: 1495, column: 26, scope: !3689, atomGroup: 10, atomRank: 2)
!3692 = !DILocation(line: 1495, column: 13, scope: !3689, atomGroup: 10, atomRank: 1)
!3693 = !DILocation(line: 1498, column: 32, scope: !3683)
!3694 = !DILocation(line: 1498, column: 25, scope: !3683)
!3695 = !DILocation(line: 1498, column: 43, scope: !3683)
!3696 = !DILocation(line: 1498, column: 37, scope: !3683)
!3697 = !DILocation(line: 1498, column: 9, scope: !3683)
!3698 = !DILocation(line: 1500, column: 9, scope: !3683)
!3699 = !DILocation(line: 1501, column: 13, scope: !3683, atomGroup: 13, atomRank: 1)
!3700 = distinct !DIAssignID()
!3701 = !DILocation(line: 1502, column: 9, scope: !3683)
!3702 = !DILocation(line: 1503, column: 9, scope: !3683)
!3703 = !DILocation(line: 1504, column: 9, scope: !3683)
!3704 = !DILocation(line: 1505, column: 13, scope: !3705, atomGroup: 14, atomRank: 2)
!3705 = distinct !DILexicalBlock(scope: !3683, file: !139, line: 1505, column: 13)
!3706 = !DILocation(line: 1505, column: 13, scope: !3705, atomGroup: 14, atomRank: 1)
!3707 = !DILocation(line: 1506, column: 42, scope: !3708)
!3708 = distinct !DILexicalBlock(scope: !3705, file: !139, line: 1505, column: 20)
!3709 = !DILocation(line: 1506, column: 13, scope: !3708)
!3710 = !DILocation(line: 1507, column: 13, scope: !3708)
!3711 = !DILocation(line: 1508, column: 23, scope: !3708, atomGroup: 15, atomRank: 1)
!3712 = distinct !DIAssignID()
!3713 = !DILocation(line: 1509, column: 43, scope: !3708)
!3714 = !DILocation(line: 1509, column: 37, scope: !3708)
!3715 = !DILocation(line: 1509, column: 13, scope: !3708)
!3716 = !DILocation(line: 1510, column: 13, scope: !3708)
!3717 = !DILocation(line: 1511, column: 23, scope: !3708, atomGroup: 16, atomRank: 1)
!3718 = distinct !DIAssignID()
!3719 = !DILocation(line: 1512, column: 9, scope: !3708)
!3720 = !DILocation(line: 1513, column: 13, scope: !3721)
!3721 = distinct !DILexicalBlock(scope: !3705, file: !139, line: 1512, column: 16)
!3722 = !DILocation(line: 1514, column: 13, scope: !3721)
!3723 = !DILocation(line: 1516, column: 16, scope: !3683, atomGroup: 17, atomRank: 2)
!3724 = !DILocation(line: 1517, column: 39, scope: !3683)
!3725 = !DILocation(line: 1517, column: 9, scope: !3683)
!3726 = !DILocation(line: 1518, column: 9, scope: !3683)
!3727 = !DILocation(line: 1519, column: 19, scope: !3683, atomGroup: 18, atomRank: 1)
!3728 = distinct !DIAssignID()
!3729 = !DILocation(line: 1521, column: 40, scope: !3683)
!3730 = !DILocation(line: 1521, column: 33, scope: !3683)
!3731 = !DILocation(line: 1521, column: 9, scope: !3683)
!3732 = !DILocation(line: 1522, column: 9, scope: !3683)
!3733 = !DILocation(line: 1523, column: 19, scope: !3683, atomGroup: 20, atomRank: 1)
!3734 = distinct !DIAssignID()
!3735 = !DILocation(line: 1524, column: 9, scope: !3683)
!3736 = !DILocation(line: 1525, column: 9, scope: !3683)
!3737 = !DILocation(line: 1526, column: 21, scope: !3683, atomGroup: 21, atomRank: 3)
!3738 = !DILocation(line: 1526, column: 19, scope: !3683, atomGroup: 21, atomRank: 2)
!3739 = !DILocation(line: 1526, column: 17, scope: !3683, atomGroup: 21, atomRank: 1)
!3740 = distinct !DIAssignID()
!3741 = !DILocation(line: 1527, column: 22, scope: !3683, atomGroup: 22, atomRank: 3)
!3742 = !DILocation(line: 1527, column: 19, scope: !3683, atomGroup: 22, atomRank: 2)
!3743 = !DILocation(line: 1527, column: 17, scope: !3683, atomGroup: 22, atomRank: 1)
!3744 = distinct !DIAssignID()
!3745 = !DILocation(line: 1528, column: 17, scope: !3683, atomGroup: 23, atomRank: 1)
!3746 = distinct !DIAssignID()
!3747 = !DILocation(line: 1529, column: 17, scope: !3683, atomGroup: 24, atomRank: 1)
!3748 = distinct !DIAssignID()
!3749 = !DILocation(line: 1530, column: 17, scope: !3683, atomGroup: 25, atomRank: 1)
!3750 = distinct !DIAssignID()
!3751 = !DILocation(line: 1531, column: 17, scope: !3683, atomGroup: 26, atomRank: 1)
!3752 = distinct !DIAssignID()
!3753 = !DILocation(line: 1532, column: 17, scope: !3683, atomGroup: 27, atomRank: 1)
!3754 = distinct !DIAssignID()
!3755 = !DILocation(line: 1533, column: 17, scope: !3683, atomGroup: 28, atomRank: 1)
!3756 = distinct !DIAssignID()
!3757 = !DILocation(line: 1534, column: 17, scope: !3683, atomGroup: 29, atomRank: 1)
!3758 = distinct !DIAssignID()
!3759 = !DILocation(line: 1535, column: 17, scope: !3683, atomGroup: 30, atomRank: 1)
!3760 = distinct !DIAssignID()
!3761 = !DILocation(line: 1536, column: 17, scope: !3683, atomGroup: 31, atomRank: 1)
!3762 = distinct !DIAssignID()
!3763 = !DILocation(line: 1537, column: 17, scope: !3683, atomGroup: 32, atomRank: 1)
!3764 = distinct !DIAssignID()
!3765 = !DILocation(line: 1538, column: 17, scope: !3683, atomGroup: 33, atomRank: 1)
!3766 = distinct !DIAssignID()
!3767 = !DILocation(line: 1539, column: 17, scope: !3683, atomGroup: 34, atomRank: 1)
!3768 = distinct !DIAssignID()
!3769 = !DILocation(line: 1540, column: 17, scope: !3683, atomGroup: 35, atomRank: 1)
!3770 = distinct !DIAssignID()
!3771 = !DILocation(line: 1541, column: 17, scope: !3683, atomGroup: 36, atomRank: 1)
!3772 = distinct !DIAssignID()
!3773 = !DILocation(line: 1543, column: 13, scope: !3774)
!3774 = distinct !DILexicalBlock(scope: !3775, file: !139, line: 1542, column: 33)
!3775 = distinct !DILexicalBlock(scope: !3683, file: !139, line: 1542, column: 9)
!3776 = !DILocation(line: 1544, column: 68, scope: !3774)
!3777 = !DILocation(line: 1544, column: 56, scope: !3774)
!3778 = !DILocation(line: 1544, column: 54, scope: !3774)
!3779 = !DILocation(line: 1544, column: 13, scope: !3774)
!3780 = !DILocation(line: 1545, column: 24, scope: !3781)
!3781 = distinct !DILexicalBlock(scope: !3774, file: !139, line: 1545, column: 17)
!3782 = !DILocation(line: 1545, column: 26, scope: !3781, atomGroup: 40, atomRank: 2)
!3783 = !DILocation(line: 1545, column: 26, scope: !3781, atomGroup: 40, atomRank: 1)
!3784 = !DILocation(line: 1545, column: 26, scope: !3781, atomGroup: 406, atomRank: 2)
!3785 = !DILocation(line: 1545, column: 26, scope: !3781, atomGroup: 406, atomRank: 1)
!3786 = !DILocation(line: 1545, column: 26, scope: !3781, atomGroup: 412, atomRank: 2)
!3787 = !DILocation(line: 1545, column: 26, scope: !3781, atomGroup: 412, atomRank: 1)
!3788 = !DILocation(line: 1545, column: 26, scope: !3781, atomGroup: 418, atomRank: 2)
!3789 = !DILocation(line: 1545, column: 26, scope: !3781, atomGroup: 418, atomRank: 1)
!3790 = !DILocation(line: 1559, column: 50, scope: !3791, atomGroup: 52, atomRank: 2)
!3791 = distinct !DILexicalBlock(scope: !3792, file: !139, line: 1558, column: 23)
!3792 = distinct !DILexicalBlock(scope: !3683, file: !139, line: 1558, column: 13)
!3793 = !DILocation(line: 1560, column: 50, scope: !3791, atomGroup: 53, atomRank: 2)
!3794 = !DILocation(line: 1560, column: 20, scope: !3791, atomGroup: 53, atomRank: 1)
!3795 = !DILocation(line: 1561, column: 21, scope: !3796, atomGroup: 54, atomRank: 2)
!3796 = distinct !DILexicalBlock(scope: !3791, file: !139, line: 1561, column: 17)
!3797 = !DILocation(line: 1561, column: 21, scope: !3796, atomGroup: 54, atomRank: 1)
!3798 = !DILocation(line: 1564, column: 22, scope: !3791, atomGroup: 56, atomRank: 1)
!3799 = !DILocation(line: 1565, column: 18, scope: !3791)
!3800 = !DILocation(line: 1565, column: 23, scope: !3791, atomGroup: 57, atomRank: 1)
!3801 = !DILocation(line: 1566, column: 18, scope: !3791)
!3802 = !DILocation(line: 1566, column: 23, scope: !3791, atomGroup: 58, atomRank: 1)
!3803 = !DILocation(line: 1567, column: 18, scope: !3791)
!3804 = !DILocation(line: 1567, column: 23, scope: !3791, atomGroup: 59, atomRank: 1)
!3805 = !DILocation(line: 1568, column: 18, scope: !3791)
!3806 = !DILocation(line: 1568, column: 23, scope: !3791, atomGroup: 60, atomRank: 1)
!3807 = !DILocation(line: 1569, column: 18, scope: !3791)
!3808 = !DILocation(line: 1569, column: 23, scope: !3791, atomGroup: 61, atomRank: 1)
!3809 = !DILocation(line: 1570, column: 18, scope: !3791)
!3810 = !DILocation(line: 1570, column: 23, scope: !3791, atomGroup: 62, atomRank: 1)
!3811 = !DILocation(line: 1571, column: 34, scope: !3791)
!3812 = !DILocation(line: 1571, column: 36, scope: !3791)
!3813 = !DILocation(line: 1571, column: 29, scope: !3791)
!3814 = !DILocation(line: 1571, column: 58, scope: !3791)
!3815 = !DILocation(line: 1571, column: 60, scope: !3791)
!3816 = !DILocation(line: 1571, column: 53, scope: !3791)
!3817 = !DILocation(line: 1571, column: 82, scope: !3791)
!3818 = !DILocation(line: 1571, column: 84, scope: !3791)
!3819 = !DILocation(line: 1571, column: 77, scope: !3791)
!3820 = !DILocation(line: 1571, column: 106, scope: !3791)
!3821 = !DILocation(line: 1571, column: 112, scope: !3791)
!3822 = !DILocation(line: 1571, column: 128, scope: !3791)
!3823 = !DILocation(line: 1571, column: 101, scope: !3791)
!3824 = !DILocation(line: 1571, column: 13, scope: !3791)
!3825 = !DILocation(line: 1572, column: 35, scope: !3791)
!3826 = !DILocation(line: 1572, column: 37, scope: !3791)
!3827 = !DILocation(line: 1572, column: 29, scope: !3791)
!3828 = !DILocation(line: 1572, column: 60, scope: !3791)
!3829 = !DILocation(line: 1572, column: 62, scope: !3791)
!3830 = !DILocation(line: 1572, column: 54, scope: !3791)
!3831 = !DILocation(line: 1572, column: 85, scope: !3791)
!3832 = !DILocation(line: 1572, column: 87, scope: !3791)
!3833 = !DILocation(line: 1572, column: 79, scope: !3791)
!3834 = !DILocation(line: 1573, column: 33, scope: !3791)
!3835 = !DILocation(line: 1573, column: 39, scope: !3791)
!3836 = !DILocation(line: 1573, column: 55, scope: !3791)
!3837 = !DILocation(line: 1573, column: 27, scope: !3791)
!3838 = !DILocation(line: 1572, column: 13, scope: !3791)
!3839 = !DILocation(line: 1574, column: 27, scope: !3791, atomGroup: 63, atomRank: 3)
!3840 = !DILocation(line: 1574, column: 27, scope: !3791, atomGroup: 63, atomRank: 2)
!3841 = !DILocation(line: 1574, column: 18, scope: !3791)
!3842 = !DILocation(line: 1574, column: 25, scope: !3791, atomGroup: 63, atomRank: 1)
!3843 = !DILocation(line: 1575, column: 27, scope: !3791, atomGroup: 64, atomRank: 3)
!3844 = !DILocation(line: 1575, column: 27, scope: !3791, atomGroup: 64, atomRank: 2)
!3845 = !DILocation(line: 1575, column: 23, scope: !3791)
!3846 = !DILocation(line: 1575, column: 25, scope: !3791, atomGroup: 64, atomRank: 1)
!3847 = !DILocation(line: 1576, column: 27, scope: !3791, atomGroup: 65, atomRank: 3)
!3848 = !DILocation(line: 1576, column: 27, scope: !3791, atomGroup: 65, atomRank: 2)
!3849 = !DILocation(line: 1576, column: 23, scope: !3791)
!3850 = !DILocation(line: 1576, column: 25, scope: !3791, atomGroup: 65, atomRank: 1)
!3851 = !DILocation(line: 1577, column: 27, scope: !3791, atomGroup: 66, atomRank: 3)
!3852 = !DILocation(line: 1577, column: 27, scope: !3791, atomGroup: 66, atomRank: 2)
!3853 = !DILocation(line: 1577, column: 23, scope: !3791)
!3854 = !DILocation(line: 1577, column: 25, scope: !3791, atomGroup: 66, atomRank: 1)
!3855 = !DILocation(line: 1578, column: 33, scope: !3791, atomGroup: 67, atomRank: 2)
!3856 = !DILocation(line: 1578, column: 23, scope: !3791)
!3857 = !DILocation(line: 1578, column: 25, scope: !3791, atomGroup: 67, atomRank: 1)
!3858 = !DILocation(line: 1579, column: 27, scope: !3791, atomGroup: 68, atomRank: 3)
!3859 = !DILocation(line: 1579, column: 27, scope: !3791, atomGroup: 68, atomRank: 2)
!3860 = !DILocation(line: 1579, column: 13, scope: !3791)
!3861 = !DILocation(line: 1579, column: 25, scope: !3791, atomGroup: 68, atomRank: 1)
!3862 = !DILocation(line: 1580, column: 27, scope: !3791, atomGroup: 69, atomRank: 3)
!3863 = !DILocation(line: 1580, column: 27, scope: !3791, atomGroup: 69, atomRank: 2)
!3864 = !DILocation(line: 1580, column: 23, scope: !3791)
!3865 = !DILocation(line: 1580, column: 25, scope: !3791, atomGroup: 69, atomRank: 1)
!3866 = !DILocation(line: 1581, column: 27, scope: !3791, atomGroup: 70, atomRank: 3)
!3867 = !DILocation(line: 1581, column: 27, scope: !3791, atomGroup: 70, atomRank: 2)
!3868 = !DILocation(line: 1581, column: 23, scope: !3791)
!3869 = !DILocation(line: 1581, column: 25, scope: !3791, atomGroup: 70, atomRank: 1)
!3870 = !DILocation(line: 1582, column: 27, scope: !3791, atomGroup: 71, atomRank: 3)
!3871 = !DILocation(line: 1582, column: 27, scope: !3791, atomGroup: 71, atomRank: 2)
!3872 = !DILocation(line: 1582, column: 23, scope: !3791)
!3873 = !DILocation(line: 1582, column: 25, scope: !3791, atomGroup: 71, atomRank: 1)
!3874 = !DILocation(line: 1583, column: 33, scope: !3791, atomGroup: 72, atomRank: 2)
!3875 = !DILocation(line: 1583, column: 23, scope: !3791)
!3876 = !DILocation(line: 1583, column: 25, scope: !3791, atomGroup: 72, atomRank: 1)
!3877 = !DILocation(line: 1584, column: 27, scope: !3791, atomGroup: 73, atomRank: 3)
!3878 = !DILocation(line: 1584, column: 27, scope: !3791, atomGroup: 73, atomRank: 2)
!3879 = !DILocation(line: 1584, column: 13, scope: !3791)
!3880 = !DILocation(line: 1584, column: 25, scope: !3791, atomGroup: 73, atomRank: 1)
!3881 = !DILocation(line: 1585, column: 27, scope: !3791, atomGroup: 74, atomRank: 3)
!3882 = !DILocation(line: 1585, column: 27, scope: !3791, atomGroup: 74, atomRank: 2)
!3883 = !DILocation(line: 1585, column: 23, scope: !3791)
!3884 = !DILocation(line: 1585, column: 25, scope: !3791, atomGroup: 74, atomRank: 1)
!3885 = !DILocation(line: 1586, column: 27, scope: !3791, atomGroup: 75, atomRank: 3)
!3886 = !DILocation(line: 1586, column: 27, scope: !3791, atomGroup: 75, atomRank: 2)
!3887 = !DILocation(line: 1586, column: 23, scope: !3791)
!3888 = !DILocation(line: 1586, column: 25, scope: !3791, atomGroup: 75, atomRank: 1)
!3889 = !DILocation(line: 1587, column: 27, scope: !3791, atomGroup: 76, atomRank: 3)
!3890 = !DILocation(line: 1587, column: 27, scope: !3791, atomGroup: 76, atomRank: 2)
!3891 = !DILocation(line: 1587, column: 23, scope: !3791)
!3892 = !DILocation(line: 1587, column: 25, scope: !3791, atomGroup: 76, atomRank: 1)
!3893 = !DILocation(line: 1588, column: 33, scope: !3791, atomGroup: 77, atomRank: 2)
!3894 = !DILocation(line: 1588, column: 23, scope: !3791)
!3895 = !DILocation(line: 1588, column: 25, scope: !3791, atomGroup: 77, atomRank: 1)
!3896 = !DILocation(line: 1589, column: 27, scope: !3791, atomGroup: 78, atomRank: 3)
!3897 = !DILocation(line: 1589, column: 27, scope: !3791, atomGroup: 78, atomRank: 2)
!3898 = !DILocation(line: 1589, column: 13, scope: !3791)
!3899 = !DILocation(line: 1589, column: 25, scope: !3791, atomGroup: 78, atomRank: 1)
!3900 = !DILocation(line: 1590, column: 27, scope: !3791, atomGroup: 79, atomRank: 3)
!3901 = !DILocation(line: 1590, column: 27, scope: !3791, atomGroup: 79, atomRank: 2)
!3902 = !DILocation(line: 1590, column: 23, scope: !3791)
!3903 = !DILocation(line: 1590, column: 25, scope: !3791, atomGroup: 79, atomRank: 1)
!3904 = !DILocation(line: 1591, column: 27, scope: !3791, atomGroup: 80, atomRank: 3)
!3905 = !DILocation(line: 1591, column: 27, scope: !3791, atomGroup: 80, atomRank: 2)
!3906 = !DILocation(line: 1591, column: 23, scope: !3791)
!3907 = !DILocation(line: 1591, column: 25, scope: !3791, atomGroup: 80, atomRank: 1)
!3908 = !DILocation(line: 1592, column: 27, scope: !3791, atomGroup: 81, atomRank: 3)
!3909 = !DILocation(line: 1592, column: 27, scope: !3791, atomGroup: 81, atomRank: 2)
!3910 = !DILocation(line: 1592, column: 23, scope: !3791)
!3911 = !DILocation(line: 1592, column: 25, scope: !3791, atomGroup: 81, atomRank: 1)
!3912 = !DILocation(line: 1593, column: 33, scope: !3791, atomGroup: 82, atomRank: 2)
!3913 = !DILocation(line: 1593, column: 23, scope: !3791)
!3914 = !DILocation(line: 1593, column: 25, scope: !3791, atomGroup: 82, atomRank: 1)
!3915 = !DILocation(line: 1594, column: 33, scope: !3791, atomGroup: 83, atomRank: 2)
!3916 = !DILocation(line: 1594, column: 23, scope: !3791)
!3917 = !DILocation(line: 1594, column: 25, scope: !3791, atomGroup: 83, atomRank: 1)
!3918 = !DILocation(line: 1595, column: 33, scope: !3791, atomGroup: 84, atomRank: 2)
!3919 = !DILocation(line: 1595, column: 23, scope: !3791)
!3920 = !DILocation(line: 1595, column: 25, scope: !3791, atomGroup: 84, atomRank: 1)
!3921 = !DILocation(line: 1596, column: 33, scope: !3791, atomGroup: 85, atomRank: 2)
!3922 = !DILocation(line: 1596, column: 23, scope: !3791)
!3923 = !DILocation(line: 1596, column: 25, scope: !3791, atomGroup: 85, atomRank: 1)
!3924 = !DILocation(line: 1597, column: 33, scope: !3791, atomGroup: 86, atomRank: 2)
!3925 = !DILocation(line: 1597, column: 23, scope: !3791)
!3926 = !DILocation(line: 1597, column: 25, scope: !3791, atomGroup: 86, atomRank: 1)
!3927 = !DILocation(line: 1598, column: 33, scope: !3791, atomGroup: 87, atomRank: 2)
!3928 = !DILocation(line: 1598, column: 23, scope: !3791)
!3929 = !DILocation(line: 1598, column: 25, scope: !3791, atomGroup: 87, atomRank: 1)
!3930 = !DILocation(line: 1599, column: 33, scope: !3791, atomGroup: 88, atomRank: 2)
!3931 = !DILocation(line: 1599, column: 23, scope: !3791)
!3932 = !DILocation(line: 1599, column: 25, scope: !3791, atomGroup: 88, atomRank: 1)
!3933 = !DILocation(line: 1600, column: 33, scope: !3791, atomGroup: 89, atomRank: 2)
!3934 = !DILocation(line: 1600, column: 23, scope: !3791)
!3935 = !DILocation(line: 1600, column: 25, scope: !3791, atomGroup: 89, atomRank: 1)
!3936 = !DILocation(line: 1601, column: 33, scope: !3791, atomGroup: 90, atomRank: 2)
!3937 = !DILocation(line: 1601, column: 23, scope: !3791)
!3938 = !DILocation(line: 1601, column: 25, scope: !3791, atomGroup: 90, atomRank: 1)
!3939 = !DILocation(line: 1602, column: 34, scope: !3791)
!3940 = !DILocation(line: 1602, column: 23, scope: !3791)
!3941 = !DILocation(line: 1602, column: 25, scope: !3791)
!3942 = !DILocation(line: 1602, column: 25, scope: !3791, atomGroup: 91, atomRank: 2)
!3943 = !DILocation(line: 1602, column: 25, scope: !3791, atomGroup: 91, atomRank: 1)
!3944 = !DILocation(line: 1603, column: 34, scope: !3791)
!3945 = !DILocation(line: 1603, column: 25, scope: !3791)
!3946 = !DILocation(line: 1603, column: 25, scope: !3791, atomGroup: 92, atomRank: 2)
!3947 = !DILocation(line: 1603, column: 25, scope: !3791, atomGroup: 92, atomRank: 1)
!3948 = !DILocation(line: 1604, column: 34, scope: !3791)
!3949 = !DILocation(line: 1604, column: 25, scope: !3791)
!3950 = !DILocation(line: 1604, column: 25, scope: !3791, atomGroup: 93, atomRank: 2)
!3951 = !DILocation(line: 1605, column: 25, scope: !3791, atomGroup: 94, atomRank: 2)
!3952 = !DILocation(line: 1605, column: 25, scope: !3791, atomGroup: 94, atomRank: 1)
!3953 = !DILocation(line: 1606, column: 34, scope: !3791)
!3954 = !DILocation(line: 1606, column: 23, scope: !3791)
!3955 = !DILocation(line: 1606, column: 25, scope: !3791)
!3956 = !DILocation(line: 1606, column: 25, scope: !3791, atomGroup: 95, atomRank: 2)
!3957 = !DILocation(line: 1606, column: 25, scope: !3791, atomGroup: 95, atomRank: 1)
!3958 = !DILocation(line: 1607, column: 34, scope: !3791)
!3959 = !DILocation(line: 1607, column: 25, scope: !3791)
!3960 = !DILocation(line: 1607, column: 25, scope: !3791, atomGroup: 96, atomRank: 2)
!3961 = !DILocation(line: 1607, column: 25, scope: !3791, atomGroup: 96, atomRank: 1)
!3962 = !DILocation(line: 1608, column: 34, scope: !3791)
!3963 = !DILocation(line: 1608, column: 25, scope: !3791)
!3964 = !DILocation(line: 1608, column: 25, scope: !3791, atomGroup: 97, atomRank: 2)
!3965 = !DILocation(line: 1609, column: 25, scope: !3791, atomGroup: 98, atomRank: 2)
!3966 = !DILocation(line: 1609, column: 25, scope: !3791, atomGroup: 98, atomRank: 1)
!3967 = !DILocation(line: 1610, column: 34, scope: !3791)
!3968 = !DILocation(line: 1610, column: 23, scope: !3791)
!3969 = !DILocation(line: 1610, column: 25, scope: !3791)
!3970 = !DILocation(line: 1610, column: 25, scope: !3791, atomGroup: 99, atomRank: 2)
!3971 = !DILocation(line: 1610, column: 25, scope: !3791, atomGroup: 99, atomRank: 1)
!3972 = !DILocation(line: 1611, column: 34, scope: !3791)
!3973 = !DILocation(line: 1611, column: 25, scope: !3791)
!3974 = !DILocation(line: 1611, column: 25, scope: !3791, atomGroup: 100, atomRank: 2)
!3975 = !DILocation(line: 1611, column: 25, scope: !3791, atomGroup: 100, atomRank: 1)
!3976 = !DILocation(line: 1612, column: 34, scope: !3791)
!3977 = !DILocation(line: 1612, column: 25, scope: !3791)
!3978 = !DILocation(line: 1612, column: 25, scope: !3791, atomGroup: 101, atomRank: 2)
!3979 = !DILocation(line: 1613, column: 25, scope: !3791, atomGroup: 102, atomRank: 2)
!3980 = !DILocation(line: 1613, column: 25, scope: !3791, atomGroup: 102, atomRank: 1)
!3981 = !DILocation(line: 1614, column: 34, scope: !3791)
!3982 = !DILocation(line: 1614, column: 23, scope: !3791)
!3983 = !DILocation(line: 1614, column: 25, scope: !3791)
!3984 = !DILocation(line: 1614, column: 25, scope: !3791, atomGroup: 103, atomRank: 2)
!3985 = !DILocation(line: 1614, column: 25, scope: !3791, atomGroup: 103, atomRank: 1)
!3986 = !DILocation(line: 1615, column: 34, scope: !3791)
!3987 = !DILocation(line: 1615, column: 25, scope: !3791)
!3988 = !DILocation(line: 1615, column: 25, scope: !3791, atomGroup: 104, atomRank: 2)
!3989 = !DILocation(line: 1615, column: 25, scope: !3791, atomGroup: 104, atomRank: 1)
!3990 = !DILocation(line: 1616, column: 34, scope: !3791)
!3991 = !DILocation(line: 1616, column: 25, scope: !3791)
!3992 = !DILocation(line: 1616, column: 25, scope: !3791, atomGroup: 105, atomRank: 2)
!3993 = !DILocation(line: 1617, column: 25, scope: !3791, atomGroup: 106, atomRank: 2)
!3994 = !DILocation(line: 1617, column: 25, scope: !3791, atomGroup: 106, atomRank: 1)
!3995 = !DILocation(line: 1618, column: 31, scope: !3791, atomGroup: 107, atomRank: 2)
!3996 = !DILocation(line: 1618, column: 18, scope: !3791)
!3997 = !DILocation(line: 1618, column: 23, scope: !3791, atomGroup: 107, atomRank: 1)
!3998 = !DILocation(line: 1620, column: 25, scope: !3791)
!3999 = !DILocation(line: 1620, column: 36, scope: !3791)
!4000 = !DILocation(line: 1620, column: 27, scope: !3791)
!4001 = !DILocation(line: 1620, column: 47, scope: !3791)
!4002 = !DILocation(line: 1620, column: 38, scope: !3791)
!4003 = !DILocation(line: 1620, column: 58, scope: !3791)
!4004 = !DILocation(line: 1620, column: 49, scope: !3791)
!4005 = !DILocation(line: 1620, column: 61, scope: !3791, atomGroup: 108, atomRank: 2)
!4006 = !DILocation(line: 0, scope: !1108, inlinedAt: !4007)
!4007 = distinct !DILocation(line: 1621, column: 13, scope: !3791)
!4008 = !DILocation(line: 236, column: 11, scope: !1126, inlinedAt: !4007, atomGroup: 3, atomRank: 2)
!4009 = !DILocation(line: 236, column: 11, scope: !1126, inlinedAt: !4007, atomGroup: 3, atomRank: 1)
!4010 = !DILocation(line: 237, column: 14, scope: !1129, inlinedAt: !4007)
!4011 = !DILocation(line: 238, column: 5, scope: !1129, inlinedAt: !4007)
!4012 = !DILocation(line: 238, column: 18, scope: !1132, inlinedAt: !4007, atomGroup: 5, atomRank: 2)
!4013 = !DILocation(line: 0, scope: !1132, inlinedAt: !4007)
!4014 = !DILocation(line: 238, column: 18, scope: !1132, inlinedAt: !4007, atomGroup: 5, atomRank: 1)
!4015 = !DILocation(line: 239, column: 14, scope: !1136, inlinedAt: !4007)
!4016 = !DILocation(line: 240, column: 5, scope: !1136, inlinedAt: !4007)
!4017 = !DILocation(line: 241, column: 14, scope: !1139, inlinedAt: !4007)
!4018 = !DILocation(line: 243, column: 8, scope: !1108, inlinedAt: !4007)
!4019 = !DILocation(line: 243, column: 14, scope: !1108, inlinedAt: !4007)
!4020 = !DILocation(line: 243, column: 19, scope: !1108, inlinedAt: !4007, atomGroup: 8, atomRank: 1)
!4021 = !DILocation(line: 244, column: 13, scope: !1108, inlinedAt: !4007, atomGroup: 9, atomRank: 1)
!4022 = !DILocation(line: 1622, column: 9, scope: !3791)
!4023 = !DILocation(line: 1489, column: 36, scope: !3679, atomGroup: 4, atomRank: 1)
!4024 = !DILocation(line: 1489, column: 5, scope: !3566, atomGroup: 5, atomRank: 1)
!4025 = distinct !{!4025, !4026, !4027}
!4026 = !DILocation(line: 1489, column: 5, scope: !3566)
!4027 = !DILocation(line: 1624, column: 5, scope: !3566)
!4028 = !DILocation(line: 1625, column: 1, scope: !3566)
!4029 = !DILocation(line: 1625, column: 1, scope: !3566, atomGroup: 112, atomRank: 1)
!4030 = !DISubprogram(name: "Vec3_Scale", scope: !139, file: !139, line: 101, type: !1202, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4031 = !DISubprogram(name: "IVec4_Set", scope: !139, file: !139, line: 115, type: !4032, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4032 = !DISubroutineType(types: !4033)
!4033 = !{null, !1550, !9, !9, !9, !9}
!4034 = distinct !DISubprogram(name: "EftBolt_Start", scope: !139, file: !139, line: 1632, type: !4035, scopeLine: 1633, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4037, keyInstructions: true)
!4035 = !DISubroutineType(types: !4036)
!4036 = !{!9, !3569, !2948, !9, !9, !9, !9, !434, !434, !32, !32}
!4037 = !{!4038, !4039, !4040, !4041, !4042, !4043, !4044, !4045, !4046, !4047, !4048, !4049, !4050, !4051, !4052, !4053, !4054, !4055, !4056, !4057}
!4038 = !DILocalVariable(name: "work", arg: 1, scope: !4034, file: !139, line: 1632, type: !3569)
!4039 = !DILocalVariable(name: "bolt", arg: 2, scope: !4034, file: !139, line: 1632, type: !2948)
!4040 = !DILocalVariable(name: "objId", arg: 3, scope: !4034, file: !139, line: 1632, type: !9)
!4041 = !DILocalVariable(name: "kind", arg: 4, scope: !4034, file: !139, line: 1632, type: !9)
!4042 = !DILocalVariable(name: "nodeA", arg: 5, scope: !4034, file: !139, line: 1632, type: !9)
!4043 = !DILocalVariable(name: "nodeB", arg: 6, scope: !4034, file: !139, line: 1632, type: !9)
!4044 = !DILocalVariable(name: "dirA", arg: 7, scope: !4034, file: !139, line: 1632, type: !434)
!4045 = !DILocalVariable(name: "dirB", arg: 8, scope: !4034, file: !139, line: 1633, type: !434)
!4046 = !DILocalVariable(name: "length", arg: 9, scope: !4034, file: !139, line: 1633, type: !32)
!4047 = !DILocalVariable(name: "follow", arg: 10, scope: !4034, file: !139, line: 1633, type: !32)
!4048 = !DILocalVariable(name: "p0", scope: !4034, file: !139, line: 1634, type: !47)
!4049 = !DILocalVariable(name: "p1", scope: !4034, file: !139, line: 1635, type: !47)
!4050 = !DILocalVariable(name: "tmp", scope: !4034, file: !139, line: 1636, type: !47)
!4051 = !DILocalVariable(name: "d", scope: !4034, file: !139, line: 1637, type: !47)
!4052 = !DILocalVariable(name: "one", scope: !4034, file: !139, line: 1638, type: !32)
!4053 = !DILocalVariable(name: "t", scope: !4034, file: !139, line: 1639, type: !32)
!4054 = !DILocalVariable(name: "x", scope: !4034, file: !139, line: 1640, type: !32)
!4055 = !DILocalVariable(name: "y", scope: !4034, file: !139, line: 1641, type: !32)
!4056 = !DILocalVariable(name: "z", scope: !4034, file: !139, line: 1642, type: !32)
!4057 = !DILocalVariable(name: "n", scope: !4034, file: !139, line: 1643, type: !9)
!4058 = distinct !DIAssignID()
!4059 = !DILocation(line: 0, scope: !4034)
!4060 = distinct !DIAssignID()
!4061 = distinct !DIAssignID()
!4062 = distinct !DIAssignID()
!4063 = !DILocation(line: 1634, column: 5, scope: !4034)
!4064 = !DILocation(line: 1635, column: 5, scope: !4034)
!4065 = !DILocation(line: 1636, column: 5, scope: !4034)
!4066 = !DILocation(line: 1637, column: 5, scope: !4034)
!4067 = !DILocation(line: 1645, column: 11, scope: !4034)
!4068 = !DILocation(line: 1645, column: 16, scope: !4034, atomGroup: 2, atomRank: 1)
!4069 = !DILocation(line: 1646, column: 11, scope: !4034)
!4070 = !DILocation(line: 1646, column: 17, scope: !4034, atomGroup: 3, atomRank: 1)
!4071 = !DILocation(line: 1647, column: 11, scope: !4034)
!4072 = !DILocation(line: 1647, column: 17, scope: !4034)
!4073 = !DILocation(line: 1647, column: 17, scope: !4034, atomGroup: 4, atomRank: 2)
!4074 = !DILocation(line: 1647, column: 17, scope: !4034, atomGroup: 4, atomRank: 1)
!4075 = !DILocation(line: 1648, column: 11, scope: !4034)
!4076 = !DILocation(line: 1648, column: 17, scope: !4034, atomGroup: 5, atomRank: 1)
!4077 = !DILocation(line: 1649, column: 11, scope: !4034)
!4078 = !DILocation(line: 1649, column: 16, scope: !4034, atomGroup: 6, atomRank: 1)
!4079 = !DILocation(line: 1650, column: 48, scope: !4034)
!4080 = !DILocation(line: 1650, column: 5, scope: !4034)
!4081 = !DILocation(line: 1651, column: 26, scope: !4034)
!4082 = !DILocation(line: 1651, column: 28, scope: !4034, atomGroup: 7, atomRank: 2)
!4083 = !DILocation(line: 1651, column: 11, scope: !4034)
!4084 = !DILocation(line: 1651, column: 19, scope: !4034, atomGroup: 7, atomRank: 1)
!4085 = !DILocation(line: 1652, column: 26, scope: !4034)
!4086 = !DILocation(line: 1652, column: 28, scope: !4034, atomGroup: 8, atomRank: 2)
!4087 = !DILocation(line: 1652, column: 17, scope: !4034)
!4088 = !DILocation(line: 1652, column: 19, scope: !4034, atomGroup: 8, atomRank: 1)
!4089 = !DILocation(line: 1653, column: 17, scope: !4034)
!4090 = !DILocation(line: 1653, column: 19, scope: !4034, atomGroup: 9, atomRank: 1)
!4091 = !DILocation(line: 1654, column: 24, scope: !4034)
!4092 = !DILocation(line: 1654, column: 26, scope: !4034, atomGroup: 10, atomRank: 2)
!4093 = !DILocation(line: 1654, column: 11, scope: !4034)
!4094 = !DILocation(line: 1654, column: 17, scope: !4034, atomGroup: 10, atomRank: 1)
!4095 = !DILocation(line: 1655, column: 24, scope: !4034)
!4096 = !DILocation(line: 1655, column: 26, scope: !4034, atomGroup: 11, atomRank: 2)
!4097 = !DILocation(line: 1655, column: 15, scope: !4034)
!4098 = !DILocation(line: 1655, column: 17, scope: !4034, atomGroup: 11, atomRank: 1)
!4099 = !DILocation(line: 1656, column: 15, scope: !4034)
!4100 = !DILocation(line: 1656, column: 17, scope: !4034, atomGroup: 12, atomRank: 1)
!4101 = !DILocation(line: 1657, column: 11, scope: !4034)
!4102 = !DILocation(line: 1657, column: 18, scope: !4034, atomGroup: 13, atomRank: 1)
!4103 = !DILocation(line: 1658, column: 40, scope: !4034)
!4104 = !DILocation(line: 1658, column: 5, scope: !4034)
!4105 = !DILocation(line: 1659, column: 5, scope: !4034)
!4106 = !DILocation(line: 1660, column: 19, scope: !4034)
!4107 = !DILocation(line: 1660, column: 27, scope: !4034)
!4108 = !DILocation(line: 1660, column: 37, scope: !4034)
!4109 = !DILocation(line: 1660, column: 29, scope: !4034)
!4110 = !DILocation(line: 1660, column: 21, scope: !4034, atomGroup: 14, atomRank: 2)
!4111 = !DILocation(line: 1661, column: 19, scope: !4034)
!4112 = !DILocation(line: 1661, column: 27, scope: !4034)
!4113 = !DILocation(line: 1661, column: 29, scope: !4034)
!4114 = !DILocation(line: 1661, column: 21, scope: !4034, atomGroup: 15, atomRank: 2)
!4115 = !DILocation(line: 1662, column: 19, scope: !4034)
!4116 = !DILocation(line: 1662, column: 27, scope: !4034)
!4117 = !DILocation(line: 1662, column: 29, scope: !4034)
!4118 = !DILocation(line: 1662, column: 21, scope: !4034, atomGroup: 16, atomRank: 2)
!4119 = !DILocation(line: 1663, column: 28, scope: !4034)
!4120 = !DILocation(line: 1663, column: 14, scope: !4034, atomGroup: 17, atomRank: 2)
!4121 = !DILocation(line: 1663, column: 10, scope: !4034, atomGroup: 17, atomRank: 1)
!4122 = distinct !DIAssignID()
!4123 = !DILocation(line: 1664, column: 28, scope: !4034)
!4124 = !DILocation(line: 1664, column: 14, scope: !4034, atomGroup: 18, atomRank: 2)
!4125 = !DILocation(line: 1664, column: 8, scope: !4034)
!4126 = !DILocation(line: 1664, column: 10, scope: !4034, atomGroup: 18, atomRank: 1)
!4127 = distinct !DIAssignID()
!4128 = !DILocation(line: 1665, column: 28, scope: !4034)
!4129 = !DILocation(line: 1665, column: 14, scope: !4034, atomGroup: 19, atomRank: 2)
!4130 = !DILocation(line: 1665, column: 8, scope: !4034)
!4131 = !DILocation(line: 1665, column: 10, scope: !4034, atomGroup: 19, atomRank: 1)
!4132 = distinct !DIAssignID()
!4133 = !DILocation(line: 1666, column: 8, scope: !4034)
!4134 = !DILocation(line: 1666, column: 10, scope: !4034, atomGroup: 20, atomRank: 1)
!4135 = distinct !DIAssignID()
!4136 = !DILocation(line: 1667, column: 26, scope: !4034)
!4137 = !DILocation(line: 1667, column: 14, scope: !4034, atomGroup: 21, atomRank: 2)
!4138 = !DILocation(line: 1667, column: 10, scope: !4034, atomGroup: 21, atomRank: 1)
!4139 = distinct !DIAssignID()
!4140 = !DILocation(line: 1668, column: 26, scope: !4034)
!4141 = !DILocation(line: 1668, column: 14, scope: !4034, atomGroup: 22, atomRank: 2)
!4142 = !DILocation(line: 1668, column: 8, scope: !4034)
!4143 = !DILocation(line: 1668, column: 10, scope: !4034, atomGroup: 22, atomRank: 1)
!4144 = distinct !DIAssignID()
!4145 = !DILocation(line: 1669, column: 26, scope: !4034)
!4146 = !DILocation(line: 1669, column: 14, scope: !4034, atomGroup: 23, atomRank: 2)
!4147 = !DILocation(line: 1669, column: 8, scope: !4034)
!4148 = !DILocation(line: 1669, column: 10, scope: !4034, atomGroup: 23, atomRank: 1)
!4149 = distinct !DIAssignID()
!4150 = !DILocation(line: 1670, column: 8, scope: !4034)
!4151 = !DILocation(line: 1670, column: 10, scope: !4034, atomGroup: 24, atomRank: 1)
!4152 = distinct !DIAssignID()
!4153 = !DILocation(line: 1671, column: 5, scope: !4034)
!4154 = !DILocation(line: 1672, column: 27, scope: !4034)
!4155 = !DILocation(line: 1672, column: 5, scope: !4034)
!4156 = !DILocation(line: 1673, column: 28, scope: !4034)
!4157 = !DILocation(line: 1673, column: 37, scope: !4034)
!4158 = !DILocation(line: 1673, column: 30, scope: !4034)
!4159 = !DILocation(line: 1673, column: 40, scope: !4034, atomGroup: 25, atomRank: 2)
!4160 = !DILocation(line: 1673, column: 11, scope: !4034)
!4161 = !DILocation(line: 1673, column: 20, scope: !4034, atomGroup: 25, atomRank: 1)
!4162 = !DILocation(line: 1674, column: 28, scope: !4034)
!4163 = !DILocation(line: 1674, column: 37, scope: !4034)
!4164 = !DILocation(line: 1674, column: 30, scope: !4034)
!4165 = !DILocation(line: 1674, column: 40, scope: !4034, atomGroup: 26, atomRank: 2)
!4166 = !DILocation(line: 1674, column: 18, scope: !4034)
!4167 = !DILocation(line: 1674, column: 20, scope: !4034, atomGroup: 26, atomRank: 1)
!4168 = !DILocation(line: 1675, column: 28, scope: !4034)
!4169 = !DILocation(line: 1675, column: 37, scope: !4034)
!4170 = !DILocation(line: 1675, column: 30, scope: !4034)
!4171 = !DILocation(line: 1675, column: 40, scope: !4034, atomGroup: 27, atomRank: 2)
!4172 = !DILocation(line: 1675, column: 18, scope: !4034)
!4173 = !DILocation(line: 1675, column: 20, scope: !4034, atomGroup: 27, atomRank: 1)
!4174 = !DILocation(line: 1676, column: 18, scope: !4034)
!4175 = !DILocation(line: 1676, column: 20, scope: !4034, atomGroup: 28, atomRank: 1)
!4176 = !DILocation(line: 1677, column: 5, scope: !4034)
!4177 = !DILocation(line: 1678, column: 15, scope: !4034)
!4178 = !DILocation(line: 1678, column: 21, scope: !4034, atomGroup: 29, atomRank: 2)
!4179 = !DILocation(line: 1679, column: 35, scope: !4034)
!4180 = !DILocation(line: 1679, column: 37, scope: !4034)
!4181 = !DILocation(line: 1679, column: 19, scope: !4034)
!4182 = !DILocation(line: 1679, column: 19, scope: !4034, atomGroup: 30, atomRank: 2)
!4183 = !DILocation(line: 1679, column: 19, scope: !4034, atomGroup: 30, atomRank: 1)
!4184 = !DILocation(line: 1680, column: 35, scope: !4034)
!4185 = !DILocation(line: 1680, column: 37, scope: !4034)
!4186 = !DILocation(line: 1680, column: 19, scope: !4034)
!4187 = !DILocation(line: 1680, column: 19, scope: !4034, atomGroup: 31, atomRank: 2)
!4188 = !DILocation(line: 1680, column: 19, scope: !4034, atomGroup: 31, atomRank: 1)
!4189 = !DILocation(line: 1681, column: 35, scope: !4034)
!4190 = !DILocation(line: 1681, column: 37, scope: !4034)
!4191 = !DILocation(line: 1681, column: 19, scope: !4034)
!4192 = !DILocation(line: 1681, column: 19, scope: !4034, atomGroup: 32, atomRank: 2)
!4193 = !DILocation(line: 1681, column: 19, scope: !4034, atomGroup: 32, atomRank: 1)
!4194 = !DILocation(line: 1682, column: 17, scope: !4034)
!4195 = !DILocation(line: 1682, column: 17, scope: !4034, atomGroup: 33, atomRank: 2)
!4196 = !DILocation(line: 1682, column: 17, scope: !4034, atomGroup: 33, atomRank: 1)
!4197 = !DILocation(line: 1683, column: 17, scope: !4034)
!4198 = !DILocation(line: 1683, column: 17, scope: !4034, atomGroup: 34, atomRank: 2)
!4199 = !DILocation(line: 1683, column: 17, scope: !4034, atomGroup: 34, atomRank: 1)
!4200 = !DILocation(line: 1684, column: 17, scope: !4034)
!4201 = !DILocation(line: 1684, column: 17, scope: !4034, atomGroup: 35, atomRank: 2)
!4202 = !DILocation(line: 1684, column: 17, scope: !4034, atomGroup: 35, atomRank: 1)
!4203 = !DILocation(line: 1685, column: 20, scope: !4034)
!4204 = !DILocation(line: 1685, column: 9, scope: !4034)
!4205 = !DILocation(line: 1685, column: 46, scope: !4034)
!4206 = !DILocation(line: 1685, column: 38, scope: !4034)
!4207 = !DILocation(line: 1685, column: 52, scope: !4034, atomGroup: 36, atomRank: 3)
!4208 = !DILocation(line: 1685, column: 9, scope: !4034, atomGroup: 36, atomRank: 2)
!4209 = !DILocation(line: 1686, column: 11, scope: !4210, atomGroup: 37, atomRank: 1)
!4210 = distinct !DILexicalBlock(scope: !4034, file: !139, line: 1686, column: 9)
!4211 = !DILocation(line: 0, scope: !2945, inlinedAt: !4212)
!4212 = distinct !DILocation(line: 1689, column: 5, scope: !4034)
!4213 = !DILocation(line: 1145, column: 11, scope: !2945, inlinedAt: !4212)
!4214 = !DILocation(line: 1146, column: 43, scope: !2980, inlinedAt: !4212)
!4215 = !DILocation(line: 1146, column: 27, scope: !2980, inlinedAt: !4212, atomGroup: 396, atomRank: 1)
!4216 = !DILocation(line: 1146, column: 5, scope: !2945, inlinedAt: !4212, atomGroup: 397, atomRank: 1)
!4217 = !DILocation(line: 1171, column: 11, scope: !2945, inlinedAt: !4212)
!4218 = !DILocation(line: 1171, column: 17, scope: !2945, inlinedAt: !4212, atomGroup: 425, atomRank: 1)
!4219 = !DILocation(line: 1172, column: 11, scope: !2945, inlinedAt: !4212)
!4220 = !DILocation(line: 1172, column: 17, scope: !2945, inlinedAt: !4212, atomGroup: 426, atomRank: 1)
!4221 = !DILocation(line: 1690, column: 21, scope: !4222, atomGroup: 427, atomRank: 1)
!4222 = distinct !DILexicalBlock(scope: !4034, file: !139, line: 1690, column: 9)
!4223 = !DILocation(line: 1145, column: 25, scope: !2945, inlinedAt: !4212)
!4224 = !DILocation(line: 1145, column: 25, scope: !2945, inlinedAt: !4212, atomGroup: 4, atomRank: 2)
!4225 = !DILocation(line: 1146, column: 5, scope: !2945, inlinedAt: !4212)
!4226 = !DILocation(line: 1147, column: 50, scope: !2987, inlinedAt: !4212)
!4227 = !DILocation(line: 1147, column: 92, scope: !2987, inlinedAt: !4212)
!4228 = !DILocation(line: 1147, column: 73, scope: !2987, inlinedAt: !4212)
!4229 = !DILocation(line: 1147, column: 71, scope: !2987, inlinedAt: !4212, atomGroup: 8, atomRank: 4)
!4230 = !DILocation(line: 1147, column: 15, scope: !2987, inlinedAt: !4212, atomGroup: 8, atomRank: 2)
!4231 = !DILocation(line: 1148, column: 18, scope: !2993, inlinedAt: !4212)
!4232 = !DILocation(line: 1148, column: 24, scope: !2993, inlinedAt: !4212, atomGroup: 9, atomRank: 2)
!4233 = !DILocation(line: 1148, column: 24, scope: !2993, inlinedAt: !4212, atomGroup: 9, atomRank: 1)
!4234 = !DILocation(line: 1166, column: 12, scope: !2987, inlinedAt: !4212, atomGroup: 22, atomRank: 2)
!4235 = !DILocation(line: 1149, column: 18, scope: !2998, inlinedAt: !4212)
!4236 = !DILocation(line: 1149, column: 23, scope: !2998, inlinedAt: !4212, atomGroup: 10, atomRank: 1)
!4237 = !DILocation(line: 1150, column: 17, scope: !3001, inlinedAt: !4212, atomGroup: 11, atomRank: 2)
!4238 = !DILocation(line: 1150, column: 17, scope: !3001, inlinedAt: !4212, atomGroup: 11, atomRank: 1)
!4239 = !DILocation(line: 1151, column: 28, scope: !3004, inlinedAt: !4212, atomGroup: 12, atomRank: 1)
!4240 = !DILocation(line: 1153, column: 13, scope: !3004, inlinedAt: !4212)
!4241 = !DILocation(line: 1154, column: 23, scope: !3007, inlinedAt: !4212)
!4242 = !DILocation(line: 1154, column: 28, scope: !3007, inlinedAt: !4212, atomGroup: 14, atomRank: 1)
!4243 = !DILocation(line: 1157, column: 41, scope: !2998, inlinedAt: !4212, atomGroup: 16, atomRank: 2)
!4244 = !DILocation(line: 1157, column: 13, scope: !2998, inlinedAt: !4212)
!4245 = !DILocation(line: 1157, column: 27, scope: !2998, inlinedAt: !4212)
!4246 = !DILocation(line: 1157, column: 35, scope: !2998, inlinedAt: !4212, atomGroup: 16, atomRank: 1)
!4247 = !DILocation(line: 1158, column: 19, scope: !3014, inlinedAt: !4212)
!4248 = !DILocation(line: 1158, column: 33, scope: !3014, inlinedAt: !4212)
!4249 = !DILocation(line: 1158, column: 57, scope: !3014, inlinedAt: !4212)
!4250 = !DILocation(line: 1158, column: 41, scope: !3014, inlinedAt: !4212, atomGroup: 17, atomRank: 2)
!4251 = !DILocation(line: 1158, column: 17, scope: !3014, inlinedAt: !4212, atomGroup: 17, atomRank: 1)
!4252 = !DILocation(line: 1159, column: 39, scope: !3020, inlinedAt: !4212, atomGroup: 18, atomRank: 1)
!4253 = !DILocation(line: 1160, column: 13, scope: !3020, inlinedAt: !4212)
!4254 = !DILocation(line: 1161, column: 16, scope: !2998, inlinedAt: !4212, atomGroup: 19, atomRank: 2)
!4255 = !DILocation(line: 1162, column: 21, scope: !3024, inlinedAt: !4212, atomGroup: 20, atomRank: 2)
!4256 = !DILocation(line: 1162, column: 21, scope: !3024, inlinedAt: !4212, atomGroup: 20, atomRank: 1)
!4257 = !DILocation(line: 1167, column: 20, scope: !3027, inlinedAt: !4212)
!4258 = !DILocation(line: 1167, column: 34, scope: !3027, inlinedAt: !4212)
!4259 = !DILocation(line: 1167, column: 17, scope: !3027, inlinedAt: !4212, atomGroup: 23, atomRank: 2)
!4260 = !DILocation(line: 1167, column: 17, scope: !3027, inlinedAt: !4212, atomGroup: 23, atomRank: 1)
!4261 = !DILocation(line: 1146, column: 56, scope: !2980, inlinedAt: !4212, atomGroup: 25, atomRank: 2)
!4262 = !DILocation(line: 1146, column: 27, scope: !2980, inlinedAt: !4212, atomGroup: 6, atomRank: 1)
!4263 = !DILocation(line: 1146, column: 5, scope: !2945, inlinedAt: !4212, atomGroup: 7, atomRank: 1)
!4264 = distinct !{!4264, !4225, !4265}
!4265 = !DILocation(line: 1170, column: 5, scope: !2945, inlinedAt: !4212)
!4266 = !DILocation(line: 1171, column: 17, scope: !2945, inlinedAt: !4212, atomGroup: 27, atomRank: 1)
!4267 = !DILocation(line: 1172, column: 17, scope: !2945, inlinedAt: !4212, atomGroup: 28, atomRank: 1)
!4268 = !DILocation(line: 1690, column: 21, scope: !4222, atomGroup: 39, atomRank: 2)
!4269 = !DILocation(line: 1690, column: 21, scope: !4222, atomGroup: 39, atomRank: 1)
!4270 = !DILocation(line: 1691, column: 29, scope: !4271)
!4271 = distinct !DILexicalBlock(scope: !4222, file: !139, line: 1690, column: 27)
!4272 = !DILocation(line: 1691, column: 61, scope: !4271)
!4273 = !DILocation(line: 1691, column: 99, scope: !4271)
!4274 = !DILocation(line: 1691, column: 9, scope: !4271)
!4275 = !DILocation(line: 1696, column: 11, scope: !4034)
!4276 = !DILocation(line: 1696, column: 20, scope: !4034)
!4277 = !DILocation(line: 1696, column: 20, scope: !4034, atomGroup: 41, atomRank: 2)
!4278 = !DILocation(line: 1696, column: 20, scope: !4034, atomGroup: 41, atomRank: 1)
!4279 = !DILocation(line: 1697, column: 5, scope: !4034, atomGroup: 42, atomRank: 1)
!4280 = !DILocation(line: 0, scope: !3041, inlinedAt: !4281)
!4281 = distinct !DILocation(line: 1693, column: 9, scope: !4282)
!4282 = distinct !DILexicalBlock(scope: !4222, file: !139, line: 1692, column: 12)
!4283 = !DILocation(line: 1181, column: 15, scope: !3050, inlinedAt: !4281)
!4284 = !DILocation(line: 1181, column: 20, scope: !3050, inlinedAt: !4281, atomGroup: 1, atomRank: 2)
!4285 = !DILocation(line: 1181, column: 20, scope: !3050, inlinedAt: !4281, atomGroup: 1, atomRank: 1)
!4286 = !DILocation(line: 0, scope: !3054, inlinedAt: !4281)
!4287 = !DILocation(line: 1184, column: 25, scope: !3056, inlinedAt: !4281)
!4288 = !DILocation(line: 1184, column: 25, scope: !3056, inlinedAt: !4281, atomGroup: 3, atomRank: 2)
!4289 = !DILocation(line: 1185, column: 24, scope: !3056, inlinedAt: !4281, atomGroup: 4, atomRank: 1)
!4290 = !DILocation(line: 1187, column: 23, scope: !3054, inlinedAt: !4281, atomGroup: 6, atomRank: 1)
!4291 = !DILocation(line: 1187, column: 9, scope: !3056, inlinedAt: !4281, atomGroup: 7, atomRank: 1)
!4292 = distinct !{!4292, !4293, !4294}
!4293 = !DILocation(line: 1183, column: 9, scope: !3054, inlinedAt: !4281)
!4294 = !DILocation(line: 1187, column: 27, scope: !3054, inlinedAt: !4281)
!4295 = !DILocation(line: 1189, column: 16, scope: !3041, inlinedAt: !4281, atomGroup: 8, atomRank: 1)
!4296 = !DILocation(line: 1694, column: 9, scope: !4282, atomGroup: 40, atomRank: 1)
!4297 = !DILocation(line: 1698, column: 1, scope: !4034)
!4298 = !DILocation(line: 1698, column: 1, scope: !4034, atomGroup: 43, atomRank: 1)
!4299 = distinct !DISubprogram(name: "EftBolt_UpdateAll", scope: !139, file: !139, line: 1702, type: !4300, scopeLine: 1702, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4302, keyInstructions: true)
!4300 = !DISubroutineType(types: !4301)
!4301 = !{null, !3569, !9}
!4302 = !{!4303, !4304, !4305, !4306, !4308}
!4303 = !DILocalVariable(name: "work", arg: 1, scope: !4299, file: !139, line: 1702, type: !3569)
!4304 = !DILocalVariable(name: "objId", arg: 2, scope: !4299, file: !139, line: 1702, type: !9)
!4305 = !DILocalVariable(name: "tmp", scope: !4299, file: !139, line: 1703, type: !47)
!4306 = !DILocalVariable(name: "bolt", scope: !4299, file: !139, line: 1704, type: !4307)
!4307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2949, size: 32)
!4308 = !DILocalVariable(name: "i", scope: !4299, file: !139, line: 1705, type: !9)
!4309 = distinct !DIAssignID()
!4310 = !DILocation(line: 0, scope: !4299)
!4311 = !DILocation(line: 1703, column: 5, scope: !4299)
!4312 = !DILocation(line: 1707, column: 5, scope: !4299, atomGroup: 429, atomRank: 1)
!4313 = !DILocation(line: 1708, column: 17, scope: !4314, atomGroup: 4, atomRank: 3)
!4314 = distinct !DILexicalBlock(scope: !4315, file: !139, line: 1707, column: 30)
!4315 = distinct !DILexicalBlock(scope: !4299, file: !139, line: 1707, column: 5)
!4316 = !DILocation(line: 1708, column: 16, scope: !4314, atomGroup: 4, atomRank: 2)
!4317 = !DILocation(line: 1709, column: 19, scope: !4318)
!4318 = distinct !DILexicalBlock(scope: !4314, file: !139, line: 1709, column: 13)
!4319 = !DILocation(line: 1709, column: 25, scope: !4318)
!4320 = !DILocation(line: 1709, column: 25, scope: !4318, atomGroup: 5, atomRank: 2)
!4321 = !DILocation(line: 1709, column: 25, scope: !4318, atomGroup: 5, atomRank: 1)
!4322 = !DILocation(line: 1710, column: 31, scope: !4323)
!4323 = distinct !DILexicalBlock(scope: !4324, file: !139, line: 1710, column: 17)
!4324 = distinct !DILexicalBlock(scope: !4318, file: !139, line: 1709, column: 30)
!4325 = !DILocation(line: 1710, column: 31, scope: !4323, atomGroup: 6, atomRank: 2)
!4326 = !DILocation(line: 1710, column: 17, scope: !4323, atomGroup: 6, atomRank: 1)
!4327 = !DILocation(line: 1711, column: 52, scope: !4328)
!4328 = distinct !DILexicalBlock(scope: !4323, file: !139, line: 1710, column: 37)
!4329 = !DILocation(line: 1711, column: 66, scope: !4328)
!4330 = !DILocation(line: 1711, column: 59, scope: !4328)
!4331 = !DILocation(line: 1711, column: 17, scope: !4328)
!4332 = !DILocation(line: 1712, column: 52, scope: !4328)
!4333 = !DILocation(line: 1712, column: 17, scope: !4328)
!4334 = !DILocation(line: 1713, column: 17, scope: !4328)
!4335 = !DILocation(line: 1714, column: 36, scope: !4328)
!4336 = !DILocation(line: 1714, column: 46, scope: !4328)
!4337 = !DILocation(line: 1714, column: 38, scope: !4328)
!4338 = !DILocation(line: 1714, column: 29, scope: !4328)
!4339 = !DILocation(line: 1714, column: 29, scope: !4328, atomGroup: 7, atomRank: 2)
!4340 = !DILocation(line: 1714, column: 29, scope: !4328, atomGroup: 7, atomRank: 1)
!4341 = !DILocation(line: 1715, column: 36, scope: !4328)
!4342 = !DILocation(line: 1715, column: 38, scope: !4328)
!4343 = !DILocation(line: 1715, column: 27, scope: !4328)
!4344 = !DILocation(line: 1715, column: 29, scope: !4328)
!4345 = !DILocation(line: 1715, column: 29, scope: !4328, atomGroup: 8, atomRank: 2)
!4346 = !DILocation(line: 1715, column: 29, scope: !4328, atomGroup: 8, atomRank: 1)
!4347 = !DILocation(line: 1716, column: 36, scope: !4328)
!4348 = !DILocation(line: 1716, column: 38, scope: !4328)
!4349 = !DILocation(line: 1716, column: 27, scope: !4328)
!4350 = !DILocation(line: 1716, column: 29, scope: !4328)
!4351 = !DILocation(line: 1716, column: 29, scope: !4328, atomGroup: 9, atomRank: 2)
!4352 = !DILocation(line: 1716, column: 29, scope: !4328, atomGroup: 9, atomRank: 1)
!4353 = !DILocation(line: 1717, column: 46, scope: !4354)
!4354 = distinct !DILexicalBlock(scope: !4328, file: !139, line: 1717, column: 21)
!4355 = !DILocation(line: 1717, column: 21, scope: !4354)
!4356 = !DILocation(line: 1717, column: 21, scope: !4354, atomGroup: 10, atomRank: 2)
!4357 = !DILocation(line: 1720, column: 29, scope: !4358)
!4358 = distinct !DILexicalBlock(scope: !4328, file: !139, line: 1720, column: 21)
!4359 = !DILocation(line: 1717, column: 21, scope: !4354, atomGroup: 10, atomRank: 1)
!4360 = !DILocation(line: 1718, column: 33, scope: !4361, atomGroup: 11, atomRank: 2)
!4361 = distinct !DILexicalBlock(scope: !4354, file: !139, line: 1717, column: 54)
!4362 = !DILocation(line: 1718, column: 33, scope: !4361, atomGroup: 11, atomRank: 1)
!4363 = !DILocation(line: 1719, column: 17, scope: !4361)
!4364 = !DILocation(line: 1720, column: 35, scope: !4358)
!4365 = !DILocation(line: 1720, column: 35, scope: !4358, atomGroup: 12, atomRank: 2)
!4366 = !DILocation(line: 1720, column: 21, scope: !4358, atomGroup: 12, atomRank: 1)
!4367 = !DILocation(line: 1721, column: 31, scope: !4368)
!4368 = distinct !DILexicalBlock(scope: !4369, file: !139, line: 1721, column: 25)
!4369 = distinct !DILexicalBlock(scope: !4358, file: !139, line: 1720, column: 41)
!4370 = !DILocation(line: 1721, column: 45, scope: !4368)
!4371 = !DILocation(line: 1721, column: 37, scope: !4368, atomGroup: 13, atomRank: 2)
!4372 = !DILocation(line: 1721, column: 37, scope: !4368, atomGroup: 13, atomRank: 1)
!4373 = !DILocation(line: 1722, column: 37, scope: !4374, atomGroup: 14, atomRank: 2)
!4374 = distinct !DILexicalBlock(scope: !4368, file: !139, line: 1721, column: 52)
!4375 = !DILocation(line: 1722, column: 37, scope: !4374, atomGroup: 14, atomRank: 1)
!4376 = !DILocation(line: 1723, column: 43, scope: !4377, atomGroup: 15, atomRank: 2)
!4377 = distinct !DILexicalBlock(scope: !4374, file: !139, line: 1723, column: 29)
!4378 = !DILocation(line: 1723, column: 29, scope: !4377, atomGroup: 15, atomRank: 1)
!4379 = !DILocation(line: 1724, column: 41, scope: !4380, atomGroup: 16, atomRank: 1)
!4380 = distinct !DILexicalBlock(scope: !4377, file: !139, line: 1723, column: 59)
!4381 = !DILocation(line: 1725, column: 41, scope: !4380, atomGroup: 17, atomRank: 2)
!4382 = !DILocation(line: 1725, column: 41, scope: !4380, atomGroup: 17, atomRank: 1)
!4383 = !DILocation(line: 1726, column: 25, scope: !4380)
!4384 = !DILocation(line: 1730, column: 31, scope: !4385)
!4385 = distinct !DILexicalBlock(scope: !4386, file: !139, line: 1730, column: 25)
!4386 = distinct !DILexicalBlock(scope: !4387, file: !139, line: 1729, column: 38)
!4387 = distinct !DILexicalBlock(scope: !4328, file: !139, line: 1729, column: 21)
!4388 = !DILocation(line: 1730, column: 37, scope: !4385, atomGroup: 19, atomRank: 2)
!4389 = !DILocation(line: 1730, column: 37, scope: !4385, atomGroup: 19, atomRank: 1)
!4390 = !DILocation(line: 1731, column: 53, scope: !4391)
!4391 = distinct !DILexicalBlock(scope: !4385, file: !139, line: 1730, column: 42)
!4392 = !DILocation(line: 1731, column: 65, scope: !4391)
!4393 = !DILocation(line: 1731, column: 51, scope: !4391)
!4394 = !DILocation(line: 1732, column: 41, scope: !4395, atomGroup: 21, atomRank: 1)
!4395 = distinct !DILexicalBlock(scope: !4391, file: !139, line: 1732, column: 29)
!4396 = !DILocation(line: 0, scope: !4395)
!4397 = !DILocation(line: 1737, column: 23, scope: !4328)
!4398 = !DILocation(line: 1737, column: 28, scope: !4328)
!4399 = !DILocation(line: 1737, column: 28, scope: !4328, atomGroup: 23, atomRank: 2)
!4400 = !DILocation(line: 1737, column: 28, scope: !4328, atomGroup: 23, atomRank: 1)
!4401 = !DILocation(line: 1738, column: 32, scope: !4402, atomGroup: 24, atomRank: 2)
!4402 = distinct !DILexicalBlock(scope: !4328, file: !139, line: 1738, column: 21)
!4403 = !DILocation(line: 1738, column: 32, scope: !4402, atomGroup: 24, atomRank: 1)
!4404 = !DILocation(line: 1739, column: 33, scope: !4405)
!4405 = distinct !DILexicalBlock(scope: !4402, file: !139, line: 1738, column: 43)
!4406 = !DILocation(line: 1739, column: 33, scope: !4405, atomGroup: 25, atomRank: 2)
!4407 = !DILocation(line: 1739, column: 33, scope: !4405, atomGroup: 25, atomRank: 1)
!4408 = !DILocation(line: 1740, column: 17, scope: !4405)
!4409 = !DILocation(line: 0, scope: !3041, inlinedAt: !4410)
!4410 = distinct !DILocation(line: 1742, column: 17, scope: !4411)
!4411 = distinct !DILexicalBlock(scope: !4323, file: !139, line: 1741, column: 20)
!4412 = !DILocation(line: 1181, column: 15, scope: !3050, inlinedAt: !4410)
!4413 = !DILocation(line: 1181, column: 20, scope: !3050, inlinedAt: !4410, atomGroup: 1, atomRank: 2)
!4414 = !DILocation(line: 1181, column: 20, scope: !3050, inlinedAt: !4410, atomGroup: 1, atomRank: 1)
!4415 = !DILocation(line: 0, scope: !3054, inlinedAt: !4410)
!4416 = !DILocation(line: 1184, column: 25, scope: !3056, inlinedAt: !4410)
!4417 = !DILocation(line: 1184, column: 25, scope: !3056, inlinedAt: !4410, atomGroup: 3, atomRank: 2)
!4418 = !DILocation(line: 1185, column: 24, scope: !3056, inlinedAt: !4410, atomGroup: 4, atomRank: 1)
!4419 = !DILocation(line: 1187, column: 23, scope: !3054, inlinedAt: !4410, atomGroup: 6, atomRank: 1)
!4420 = !DILocation(line: 1187, column: 9, scope: !3056, inlinedAt: !4410, atomGroup: 7, atomRank: 1)
!4421 = distinct !{!4421, !4422, !4423}
!4422 = !DILocation(line: 1183, column: 9, scope: !3054, inlinedAt: !4410)
!4423 = !DILocation(line: 1187, column: 27, scope: !3054, inlinedAt: !4410)
!4424 = !DILocation(line: 1189, column: 16, scope: !3041, inlinedAt: !4410, atomGroup: 8, atomRank: 1)
!4425 = !DILocation(line: 1743, column: 29, scope: !4411, atomGroup: 26, atomRank: 1)
!4426 = !DILocation(line: 1744, column: 32, scope: !4411)
!4427 = !DILocation(line: 1744, column: 32, scope: !4411, atomGroup: 27, atomRank: 2)
!4428 = !DILocation(line: 1744, column: 32, scope: !4411, atomGroup: 27, atomRank: 1)
!4429 = !DILocation(line: 1707, column: 26, scope: !4315, atomGroup: 28, atomRank: 2)
!4430 = !DILocation(line: 1707, column: 19, scope: !4315, atomGroup: 2, atomRank: 1)
!4431 = !DILocation(line: 1707, column: 5, scope: !4299, atomGroup: 3, atomRank: 1)
!4432 = distinct !{!4432, !4433, !4434}
!4433 = !DILocation(line: 1707, column: 5, scope: !4299)
!4434 = !DILocation(line: 1747, column: 5, scope: !4299)
!4435 = !DILocation(line: 1748, column: 1, scope: !4299)
!4436 = !DILocation(line: 1748, column: 1, scope: !4299, atomGroup: 30, atomRank: 1)
!4437 = distinct !DISubprogram(name: "EftBolt_DrawAll", scope: !139, file: !139, line: 1751, type: !4438, scopeLine: 1751, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4440, keyInstructions: true)
!4438 = !DISubroutineType(types: !4439)
!4439 = !{null, !3569, !32}
!4440 = !{!4441, !4442, !4443, !4444}
!4441 = !DILocalVariable(name: "work", arg: 1, scope: !4437, file: !139, line: 1751, type: !3569)
!4442 = !DILocalVariable(name: "alpha", arg: 2, scope: !4437, file: !139, line: 1751, type: !32)
!4443 = !DILocalVariable(name: "bolt", scope: !4437, file: !139, line: 1752, type: !4307)
!4444 = !DILocalVariable(name: "i", scope: !4437, file: !139, line: 1753, type: !9)
!4445 = !DILocation(line: 0, scope: !4437)
!4446 = !DILocation(line: 1755, column: 5, scope: !4437)
!4447 = !DILocation(line: 1756, column: 21, scope: !4437)
!4448 = !DILocation(line: 1756, column: 34, scope: !4437)
!4449 = !DILocation(line: 1756, column: 20, scope: !4437)
!4450 = !DILocation(line: 1756, column: 5, scope: !4437)
!4451 = !DILocation(line: 1757, column: 18, scope: !4437)
!4452 = !DILocation(line: 1757, column: 12, scope: !4437, atomGroup: 1, atomRank: 2)
!4453 = !DILocation(line: 1759, column: 19, scope: !4454)
!4454 = distinct !DILexicalBlock(scope: !4455, file: !139, line: 1759, column: 13)
!4455 = distinct !DILexicalBlock(scope: !4456, file: !139, line: 1758, column: 38)
!4456 = distinct !DILexicalBlock(scope: !4437, file: !139, line: 1758, column: 5)
!4457 = !DILocation(line: 1759, column: 25, scope: !4454)
!4458 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 5, atomRank: 2)
!4459 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 5, atomRank: 1)
!4460 = !DILocation(line: 1760, column: 13, scope: !4461)
!4461 = distinct !DILexicalBlock(scope: !4454, file: !139, line: 1759, column: 30)
!4462 = !DILocation(line: 1761, column: 9, scope: !4461)
!4463 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 432, atomRank: 2)
!4464 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 432, atomRank: 1)
!4465 = !DILocation(line: 1758, column: 34, scope: !4456, atomGroup: 7, atomRank: 2)
!4466 = !DILocation(line: 1760, column: 32, scope: !4461)
!4467 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 437, atomRank: 2)
!4468 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 437, atomRank: 1)
!4469 = !DILocation(line: 1758, column: 34, scope: !4456, atomGroup: 434, atomRank: 2)
!4470 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 442, atomRank: 2)
!4471 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 442, atomRank: 1)
!4472 = !DILocation(line: 1758, column: 34, scope: !4456, atomGroup: 439, atomRank: 2)
!4473 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 447, atomRank: 2)
!4474 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 447, atomRank: 1)
!4475 = !DILocation(line: 1758, column: 34, scope: !4456, atomGroup: 444, atomRank: 2)
!4476 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 452, atomRank: 2)
!4477 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 452, atomRank: 1)
!4478 = !DILocation(line: 1758, column: 34, scope: !4456, atomGroup: 449, atomRank: 2)
!4479 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 457, atomRank: 2)
!4480 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 457, atomRank: 1)
!4481 = !DILocation(line: 1758, column: 34, scope: !4456, atomGroup: 454, atomRank: 2)
!4482 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 462, atomRank: 2)
!4483 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 462, atomRank: 1)
!4484 = !DILocation(line: 1758, column: 34, scope: !4456, atomGroup: 459, atomRank: 2)
!4485 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 467, atomRank: 2)
!4486 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 467, atomRank: 1)
!4487 = !DILocation(line: 1758, column: 34, scope: !4456, atomGroup: 464, atomRank: 2)
!4488 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 472, atomRank: 2)
!4489 = !DILocation(line: 1759, column: 25, scope: !4454, atomGroup: 472, atomRank: 1)
!4490 = !DILocation(line: 1758, column: 34, scope: !4456, atomGroup: 469, atomRank: 2)
!4491 = !DILocation(line: 1763, column: 5, scope: !4437)
!4492 = !DILocation(line: 1764, column: 1, scope: !4437, atomGroup: 9, atomRank: 1)
!4493 = distinct !DISubprogram(name: "EftBolt_AddFlash", scope: !139, file: !139, line: 1768, type: !4494, scopeLine: 1768, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4496, keyInstructions: true)
!4494 = !DISubroutineType(types: !4495)
!4495 = !{!9, !3569, !9, !9, !9, !434, !32, !32}
!4496 = !{!4497, !4498, !4499, !4500, !4501, !4502, !4503, !4504, !4506}
!4497 = !DILocalVariable(name: "work", arg: 1, scope: !4493, file: !139, line: 1768, type: !3569)
!4498 = !DILocalVariable(name: "kind", arg: 2, scope: !4493, file: !139, line: 1768, type: !9)
!4499 = !DILocalVariable(name: "nodeA", arg: 3, scope: !4493, file: !139, line: 1768, type: !9)
!4500 = !DILocalVariable(name: "nodeB", arg: 4, scope: !4493, file: !139, line: 1768, type: !9)
!4501 = !DILocalVariable(name: "vel", arg: 5, scope: !4493, file: !139, line: 1768, type: !434)
!4502 = !DILocalVariable(name: "size", arg: 6, scope: !4493, file: !139, line: 1768, type: !32)
!4503 = !DILocalVariable(name: "follow", arg: 7, scope: !4493, file: !139, line: 1768, type: !32)
!4504 = !DILocalVariable(name: "f", scope: !4493, file: !139, line: 1769, type: !4505)
!4505 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3581, size: 32)
!4506 = !DILocalVariable(name: "i", scope: !4493, file: !139, line: 1770, type: !9)
!4507 = !DILocation(line: 0, scope: !4493)
!4508 = !DILocation(line: 1773, column: 28, scope: !4509)
!4509 = distinct !DILexicalBlock(scope: !4510, file: !139, line: 1773, column: 13)
!4510 = distinct !DILexicalBlock(scope: !4511, file: !139, line: 1772, column: 30)
!4511 = distinct !DILexicalBlock(scope: !4493, file: !139, line: 1772, column: 5)
!4512 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 5, atomRank: 2)
!4513 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 5, atomRank: 1)
!4514 = !DILocation(line: 1773, column: 13, scope: !4509)
!4515 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 480, atomRank: 2)
!4516 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 480, atomRank: 1)
!4517 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 484, atomRank: 2)
!4518 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 484, atomRank: 1)
!4519 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 488, atomRank: 2)
!4520 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 488, atomRank: 1)
!4521 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 492, atomRank: 2)
!4522 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 492, atomRank: 1)
!4523 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 496, atomRank: 2)
!4524 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 496, atomRank: 1)
!4525 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 500, atomRank: 2)
!4526 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 500, atomRank: 1)
!4527 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 504, atomRank: 2)
!4528 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 504, atomRank: 1)
!4529 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 508, atomRank: 2)
!4530 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 508, atomRank: 1)
!4531 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 512, atomRank: 2)
!4532 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 512, atomRank: 1)
!4533 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 516, atomRank: 2)
!4534 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 516, atomRank: 1)
!4535 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 520, atomRank: 2)
!4536 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 520, atomRank: 1)
!4537 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 524, atomRank: 2)
!4538 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 524, atomRank: 1)
!4539 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 528, atomRank: 2)
!4540 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 528, atomRank: 1)
!4541 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 532, atomRank: 2)
!4542 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 532, atomRank: 1)
!4543 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 536, atomRank: 2)
!4544 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 536, atomRank: 1)
!4545 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 540, atomRank: 2)
!4546 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 540, atomRank: 1)
!4547 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 544, atomRank: 2)
!4548 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 544, atomRank: 1)
!4549 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 548, atomRank: 2)
!4550 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 548, atomRank: 1)
!4551 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 552, atomRank: 2)
!4552 = !DILocation(line: 1773, column: 34, scope: !4509, atomGroup: 552, atomRank: 1)
!4553 = !DILocation(line: 1774, column: 17, scope: !4554, atomGroup: 6, atomRank: 2)
!4554 = distinct !DILexicalBlock(scope: !4509, file: !139, line: 1773, column: 40)
!4555 = !DILocation(line: 1778, column: 11, scope: !4556, atomGroup: 10, atomRank: 2)
!4556 = distinct !DILexicalBlock(scope: !4493, file: !139, line: 1778, column: 9)
!4557 = !DILocation(line: 1778, column: 11, scope: !4556, atomGroup: 10, atomRank: 1)
!4558 = !DILocation(line: 1781, column: 14, scope: !4493)
!4559 = !DILocation(line: 1781, column: 14, scope: !4493, atomGroup: 12, atomRank: 2)
!4560 = !DILocation(line: 1781, column: 14, scope: !4493, atomGroup: 12, atomRank: 1)
!4561 = !DILocation(line: 1782, column: 8, scope: !4493)
!4562 = !DILocation(line: 1782, column: 13, scope: !4493, atomGroup: 13, atomRank: 1)
!4563 = !DILocation(line: 1783, column: 14, scope: !4564, atomGroup: 14, atomRank: 2)
!4564 = distinct !DILexicalBlock(scope: !4493, file: !139, line: 1783, column: 9)
!4565 = !DILocation(line: 1783, column: 14, scope: !4564, atomGroup: 14, atomRank: 1)
!4566 = !DILocation(line: 0, scope: !4564)
!4567 = !DILocation(line: 1793, column: 8, scope: !4493)
!4568 = !DILocation(line: 1793, column: 14, scope: !4493, atomGroup: 25, atomRank: 1)
!4569 = !DILocation(line: 1794, column: 8, scope: !4493)
!4570 = !DILocation(line: 1794, column: 14, scope: !4493, atomGroup: 26, atomRank: 1)
!4571 = !DILocation(line: 1795, column: 19, scope: !4493)
!4572 = !DILocation(line: 1795, column: 15, scope: !4493)
!4573 = !DILocation(line: 1795, column: 5, scope: !4493)
!4574 = !DILocation(line: 1796, column: 8, scope: !4493)
!4575 = !DILocation(line: 1796, column: 15, scope: !4493, atomGroup: 27, atomRank: 1)
!4576 = !DILocation(line: 1797, column: 8, scope: !4493)
!4577 = !DILocation(line: 1797, column: 13, scope: !4493, atomGroup: 28, atomRank: 1)
!4578 = !DILocation(line: 1798, column: 19, scope: !4493)
!4579 = !DILocation(line: 1798, column: 48, scope: !4493)
!4580 = !DILocation(line: 1798, column: 43, scope: !4493, atomGroup: 29, atomRank: 2)
!4581 = !DILocation(line: 1798, column: 8, scope: !4493)
!4582 = !DILocation(line: 1798, column: 17, scope: !4493, atomGroup: 29, atomRank: 1)
!4583 = !DILocation(line: 1799, column: 25, scope: !4493)
!4584 = !DILocation(line: 1799, column: 38, scope: !4493)
!4585 = !DILocation(line: 1799, column: 20, scope: !4493, atomGroup: 30, atomRank: 2)
!4586 = !DILocation(line: 1799, column: 8, scope: !4493)
!4587 = !DILocation(line: 1799, column: 18, scope: !4493, atomGroup: 30, atomRank: 1)
!4588 = !DILocation(line: 1800, column: 16, scope: !4493)
!4589 = !DILocation(line: 1800, column: 28, scope: !4493, atomGroup: 31, atomRank: 2)
!4590 = !DILocation(line: 1800, column: 8, scope: !4493)
!4591 = !DILocation(line: 1800, column: 14, scope: !4493, atomGroup: 31, atomRank: 1)
!4592 = !DILocation(line: 1801, column: 20, scope: !4493)
!4593 = !DILocation(line: 1801, column: 15, scope: !4493)
!4594 = !DILocation(line: 1801, column: 32, scope: !4493)
!4595 = !DILocation(line: 1801, column: 47, scope: !4493, atomGroup: 32, atomRank: 2)
!4596 = !DILocation(line: 1801, column: 8, scope: !4493)
!4597 = !DILocation(line: 1802, column: 16, scope: !4598, atomGroup: 33, atomRank: 2)
!4598 = distinct !DILexicalBlock(scope: !4493, file: !139, line: 1802, column: 9)
!4599 = !DILocation(line: 1802, column: 16, scope: !4598, atomGroup: 33, atomRank: 1)
!4600 = !DILocation(line: 1805, column: 5, scope: !4493, atomGroup: 35, atomRank: 1)
!4601 = !DILocation(line: 1806, column: 1, scope: !4493, atomGroup: 36, atomRank: 1)
!4602 = distinct !DISubprogram(name: "EftBolt_UpdateFlashes", scope: !139, file: !139, line: 1810, type: !4300, scopeLine: 1810, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4603, keyInstructions: true)
!4603 = !{!4604, !4605, !4606, !4607, !4608}
!4604 = !DILocalVariable(name: "work", arg: 1, scope: !4602, file: !139, line: 1810, type: !3569)
!4605 = !DILocalVariable(name: "objId", arg: 2, scope: !4602, file: !139, line: 1810, type: !9)
!4606 = !DILocalVariable(name: "tmp", scope: !4602, file: !139, line: 1811, type: !47)
!4607 = !DILocalVariable(name: "f", scope: !4602, file: !139, line: 1812, type: !4505)
!4608 = !DILocalVariable(name: "i", scope: !4602, file: !139, line: 1813, type: !9)
!4609 = distinct !DIAssignID()
!4610 = !DILocation(line: 0, scope: !4602)
!4611 = !DILocation(line: 1811, column: 5, scope: !4602)
!4612 = !DILocation(line: 1815, column: 5, scope: !4602, atomGroup: 557, atomRank: 1)
!4613 = !DILocation(line: 1816, column: 14, scope: !4614, atomGroup: 4, atomRank: 3)
!4614 = distinct !DILexicalBlock(scope: !4615, file: !139, line: 1815, column: 30)
!4615 = distinct !DILexicalBlock(scope: !4602, file: !139, line: 1815, column: 5)
!4616 = !DILocation(line: 1816, column: 13, scope: !4614, atomGroup: 4, atomRank: 2)
!4617 = !DILocation(line: 1817, column: 16, scope: !4618)
!4618 = distinct !DILexicalBlock(scope: !4614, file: !139, line: 1817, column: 13)
!4619 = !DILocation(line: 1817, column: 22, scope: !4618)
!4620 = !DILocation(line: 1817, column: 22, scope: !4618, atomGroup: 5, atomRank: 2)
!4621 = !DILocation(line: 1817, column: 22, scope: !4618, atomGroup: 5, atomRank: 1)
!4622 = !DILocation(line: 1818, column: 45, scope: !4623)
!4623 = distinct !DILexicalBlock(scope: !4618, file: !139, line: 1817, column: 27)
!4624 = !DILocation(line: 1818, column: 56, scope: !4623)
!4625 = !DILocation(line: 1818, column: 52, scope: !4623)
!4626 = !DILocation(line: 1818, column: 13, scope: !4623)
!4627 = !DILocation(line: 1819, column: 45, scope: !4623)
!4628 = !DILocation(line: 1819, column: 13, scope: !4623)
!4629 = !DILocation(line: 1820, column: 13, scope: !4623)
!4630 = !DILocation(line: 1821, column: 29, scope: !4623)
!4631 = !DILocation(line: 1821, column: 36, scope: !4623)
!4632 = !DILocation(line: 1821, column: 31, scope: !4623)
!4633 = !DILocation(line: 1821, column: 22, scope: !4623)
!4634 = !DILocation(line: 1821, column: 22, scope: !4623, atomGroup: 6, atomRank: 2)
!4635 = !DILocation(line: 1821, column: 22, scope: !4623, atomGroup: 6, atomRank: 1)
!4636 = !DILocation(line: 1822, column: 29, scope: !4623)
!4637 = !DILocation(line: 1822, column: 31, scope: !4623)
!4638 = !DILocation(line: 1822, column: 20, scope: !4623)
!4639 = !DILocation(line: 1822, column: 22, scope: !4623)
!4640 = !DILocation(line: 1822, column: 22, scope: !4623, atomGroup: 7, atomRank: 2)
!4641 = !DILocation(line: 1822, column: 22, scope: !4623, atomGroup: 7, atomRank: 1)
!4642 = !DILocation(line: 1823, column: 29, scope: !4623)
!4643 = !DILocation(line: 1823, column: 31, scope: !4623)
!4644 = !DILocation(line: 1823, column: 20, scope: !4623)
!4645 = !DILocation(line: 1823, column: 22, scope: !4623)
!4646 = !DILocation(line: 1823, column: 22, scope: !4623, atomGroup: 8, atomRank: 2)
!4647 = !DILocation(line: 1823, column: 22, scope: !4623, atomGroup: 8, atomRank: 1)
!4648 = !DILocation(line: 1824, column: 44, scope: !4623)
!4649 = !DILocation(line: 1824, column: 40, scope: !4623)
!4650 = !DILocation(line: 1824, column: 13, scope: !4623)
!4651 = !DILocation(line: 1825, column: 24, scope: !4623)
!4652 = !DILocation(line: 1825, column: 16, scope: !4623)
!4653 = !DILocation(line: 1825, column: 18, scope: !4623)
!4654 = !DILocation(line: 1825, column: 18, scope: !4623, atomGroup: 9, atomRank: 2)
!4655 = !DILocation(line: 1825, column: 18, scope: !4623, atomGroup: 9, atomRank: 1)
!4656 = !DILocation(line: 1826, column: 27, scope: !4623)
!4657 = !DILocation(line: 1826, column: 16, scope: !4623)
!4658 = !DILocation(line: 1826, column: 21, scope: !4623)
!4659 = !DILocation(line: 1826, column: 21, scope: !4623, atomGroup: 10, atomRank: 2)
!4660 = !DILocation(line: 1826, column: 21, scope: !4623, atomGroup: 10, atomRank: 1)
!4661 = !DILocation(line: 1827, column: 22, scope: !4662, atomGroup: 11, atomRank: 2)
!4662 = distinct !DILexicalBlock(scope: !4623, file: !139, line: 1827, column: 17)
!4663 = !DILocation(line: 1827, column: 22, scope: !4662, atomGroup: 11, atomRank: 1)
!4664 = !DILocation(line: 1828, column: 22, scope: !4665, atomGroup: 12, atomRank: 1)
!4665 = distinct !DILexicalBlock(scope: !4662, file: !139, line: 1827, column: 32)
!4666 = !DILocation(line: 1829, column: 13, scope: !4665)
!4667 = !DILocation(line: 1830, column: 32, scope: !4623)
!4668 = !DILocation(line: 1830, column: 38, scope: !4623)
!4669 = !DILocation(line: 1830, column: 23, scope: !4623)
!4670 = !DILocation(line: 1830, column: 43, scope: !4623, atomGroup: 13, atomRank: 2)
!4671 = !DILocation(line: 1830, column: 16, scope: !4623)
!4672 = !DILocation(line: 1830, column: 21, scope: !4623, atomGroup: 13, atomRank: 1)
!4673 = !DILocation(line: 1831, column: 38, scope: !4623)
!4674 = !DILocation(line: 1831, column: 23, scope: !4623)
!4675 = !DILocation(line: 1831, column: 43, scope: !4623, atomGroup: 14, atomRank: 2)
!4676 = !DILocation(line: 1831, column: 19, scope: !4623)
!4677 = !DILocation(line: 1831, column: 21, scope: !4623, atomGroup: 14, atomRank: 1)
!4678 = !DILocation(line: 1832, column: 31, scope: !4623, atomGroup: 15, atomRank: 2)
!4679 = !DILocation(line: 1832, column: 19, scope: !4623)
!4680 = !DILocation(line: 1832, column: 21, scope: !4623, atomGroup: 15, atomRank: 1)
!4681 = !DILocation(line: 1833, column: 31, scope: !4623, atomGroup: 16, atomRank: 2)
!4682 = !DILocation(line: 1833, column: 19, scope: !4623)
!4683 = !DILocation(line: 1833, column: 21, scope: !4623, atomGroup: 16, atomRank: 1)
!4684 = !DILocation(line: 1834, column: 21, scope: !4623, atomGroup: 17, atomRank: 2)
!4685 = !DILocation(line: 1835, column: 26, scope: !4686, atomGroup: 18, atomRank: 2)
!4686 = distinct !DILexicalBlock(scope: !4623, file: !139, line: 1835, column: 17)
!4687 = !DILocation(line: 1835, column: 26, scope: !4686, atomGroup: 18, atomRank: 1)
!4688 = !DILocation(line: 0, scope: !4623)
!4689 = !DILocation(line: 1838, column: 16, scope: !4623)
!4690 = !DILocation(line: 1838, column: 21, scope: !4623)
!4691 = !DILocation(line: 1838, column: 21, scope: !4623, atomGroup: 20, atomRank: 2)
!4692 = !DILocation(line: 1838, column: 21, scope: !4623, atomGroup: 20, atomRank: 1)
!4693 = !DILocation(line: 1839, column: 25, scope: !4694, atomGroup: 21, atomRank: 2)
!4694 = distinct !DILexicalBlock(scope: !4623, file: !139, line: 1839, column: 17)
!4695 = !DILocation(line: 1839, column: 25, scope: !4694, atomGroup: 21, atomRank: 1)
!4696 = !DILocation(line: 1840, column: 26, scope: !4697, atomGroup: 22, atomRank: 1)
!4697 = distinct !DILexicalBlock(scope: !4694, file: !139, line: 1839, column: 35)
!4698 = !DILocation(line: 1841, column: 13, scope: !4697)
!4699 = !DILocation(line: 1815, column: 26, scope: !4615, atomGroup: 23, atomRank: 2)
!4700 = !DILocation(line: 1815, column: 19, scope: !4615, atomGroup: 2, atomRank: 1)
!4701 = !DILocation(line: 1815, column: 5, scope: !4602, atomGroup: 3, atomRank: 1)
!4702 = distinct !{!4702, !4703, !4704}
!4703 = !DILocation(line: 1815, column: 5, scope: !4602)
!4704 = !DILocation(line: 1843, column: 5, scope: !4602)
!4705 = !DILocation(line: 1844, column: 1, scope: !4602)
!4706 = !DILocation(line: 1844, column: 1, scope: !4602, atomGroup: 25, atomRank: 1)
!4707 = distinct !DISubprogram(name: "EftBolt_DrawFlashes", scope: !139, file: !139, line: 1847, type: !4438, scopeLine: 1847, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4708, keyInstructions: true)
!4708 = !{!4709, !4710, !4711, !4712, !4713}
!4709 = !DILocalVariable(name: "work", arg: 1, scope: !4707, file: !139, line: 1847, type: !3569)
!4710 = !DILocalVariable(name: "alpha", arg: 2, scope: !4707, file: !139, line: 1847, type: !32)
!4711 = !DILocalVariable(name: "tex", scope: !4707, file: !139, line: 1848, type: !646)
!4712 = !DILocalVariable(name: "f", scope: !4707, file: !139, line: 1849, type: !4505)
!4713 = !DILocalVariable(name: "i", scope: !4707, file: !139, line: 1850, type: !9)
!4714 = !DILocation(line: 0, scope: !4707)
!4715 = !DILocation(line: 1848, column: 40, scope: !4707)
!4716 = !DILocation(line: 1848, column: 54, scope: !4707, atomGroup: 1, atomRank: 2)
!4717 = !DILocation(line: 1852, column: 5, scope: !4707, atomGroup: 559, atomRank: 1)
!4718 = !DILocation(line: 1853, column: 14, scope: !4719, atomGroup: 5, atomRank: 3)
!4719 = distinct !DILexicalBlock(scope: !4720, file: !139, line: 1852, column: 30)
!4720 = distinct !DILexicalBlock(scope: !4707, file: !139, line: 1852, column: 5)
!4721 = !DILocation(line: 1853, column: 13, scope: !4719, atomGroup: 5, atomRank: 2)
!4722 = !DILocation(line: 1854, column: 16, scope: !4723)
!4723 = distinct !DILexicalBlock(scope: !4719, file: !139, line: 1854, column: 13)
!4724 = !DILocation(line: 1854, column: 22, scope: !4723)
!4725 = !DILocation(line: 1854, column: 22, scope: !4723, atomGroup: 6, atomRank: 2)
!4726 = !DILocation(line: 1854, column: 22, scope: !4723, atomGroup: 6, atomRank: 1)
!4727 = !DILocation(line: 1855, column: 37, scope: !4728)
!4728 = distinct !DILexicalBlock(scope: !4723, file: !139, line: 1854, column: 27)
!4729 = !DILocation(line: 1855, column: 39, scope: !4728)
!4730 = !DILocation(line: 1855, column: 28, scope: !4728)
!4731 = !DILocation(line: 1855, column: 66, scope: !4728)
!4732 = !DILocation(line: 1855, column: 68, scope: !4728)
!4733 = !DILocation(line: 1855, column: 57, scope: !4728)
!4734 = !DILocation(line: 1855, column: 95, scope: !4728)
!4735 = !DILocation(line: 1855, column: 97, scope: !4728)
!4736 = !DILocation(line: 1855, column: 86, scope: !4728)
!4737 = !DILocation(line: 1856, column: 36, scope: !4728)
!4738 = !DILocation(line: 1856, column: 38, scope: !4728)
!4739 = !DILocation(line: 1856, column: 54, scope: !4728)
!4740 = !DILocation(line: 1856, column: 27, scope: !4728)
!4741 = !DILocation(line: 1856, column: 67, scope: !4728)
!4742 = !DILocation(line: 1856, column: 71, scope: !4728)
!4743 = !DILocation(line: 1856, column: 81, scope: !4728)
!4744 = !DILocation(line: 1856, column: 91, scope: !4728)
!4745 = !DILocation(line: 1856, column: 97, scope: !4728)
!4746 = !DILocation(line: 1856, column: 100, scope: !4728)
!4747 = !DILocation(line: 1856, column: 109, scope: !4728)
!4748 = !DILocation(line: 1856, column: 118, scope: !4728)
!4749 = !DILocation(line: 1857, column: 33, scope: !4728)
!4750 = !DILocation(line: 1857, column: 39, scope: !4728)
!4751 = !DILocation(line: 1857, column: 74, scope: !4728)
!4752 = !DILocation(line: 1857, column: 79, scope: !4728)
!4753 = !DILocation(line: 1857, column: 65, scope: !4728)
!4754 = !DILocation(line: 1858, column: 42, scope: !4728)
!4755 = !DILocation(line: 1858, column: 28, scope: !4728)
!4756 = !DILocation(line: 1858, column: 27, scope: !4728)
!4757 = !DILocation(line: 1855, column: 13, scope: !4728)
!4758 = !DILocation(line: 1859, column: 9, scope: !4728)
!4759 = !DILocation(line: 1852, column: 26, scope: !4720, atomGroup: 7, atomRank: 2)
!4760 = !DILocation(line: 1852, column: 19, scope: !4720, atomGroup: 3, atomRank: 1)
!4761 = !DILocation(line: 1852, column: 5, scope: !4707, atomGroup: 4, atomRank: 1)
!4762 = distinct !{!4762, !4763, !4764}
!4763 = !DILocation(line: 1852, column: 5, scope: !4707)
!4764 = !DILocation(line: 1860, column: 5, scope: !4707)
!4765 = !DILocation(line: 1861, column: 1, scope: !4707, atomGroup: 9, atomRank: 1)
!4766 = !DISubprogram(name: "EftSpr_DrawRot", scope: !139, file: !139, line: 116, type: !4767, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4767 = !DISubroutineType(types: !4768)
!4768 = !{null, !22, !22, !22, !22, !32, !32, !32, !32, !32, !32, !32, !32, !9, !9, !9, !9, !9, !256, !9, !9, !1183}
!4769 = distinct !DISubprogram(name: "EftBolt_Spawn", scope: !139, file: !139, line: 1888, type: !4300, scopeLine: 1888, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4770, keyInstructions: true)
!4770 = !{!4771, !4772, !4773, !4774, !4775, !4776, !4777, !4778, !4779, !4780, !4781, !4782, !4783, !4784, !4785, !4786, !4787, !4788, !4789, !4790, !4792, !4793, !4794, !4795, !4796, !4797, !4798, !4799, !4800, !4801, !4802, !4803, !4804, !4805}
!4771 = !DILocalVariable(name: "work", arg: 1, scope: !4769, file: !139, line: 1888, type: !3569)
!4772 = !DILocalVariable(name: "objId", arg: 2, scope: !4769, file: !139, line: 1888, type: !9)
!4773 = !DILocalVariable(name: "kinds", scope: !4769, file: !139, line: 1889, type: !452)
!4774 = !DILocalVariable(name: "pick", scope: !4769, file: !139, line: 1890, type: !3610)
!4775 = !DILocalVariable(name: "m", scope: !4769, file: !139, line: 1891, type: !613)
!4776 = !DILocalVariable(name: "a", scope: !4769, file: !139, line: 1892, type: !47)
!4777 = !DILocalVariable(name: "b", scope: !4769, file: !139, line: 1893, type: !47)
!4778 = !DILocalVariable(name: "dirA", scope: !4769, file: !139, line: 1894, type: !47)
!4779 = !DILocalVariable(name: "dirB", scope: !4769, file: !139, line: 1895, type: !47)
!4780 = !DILocalVariable(name: "posA", scope: !4769, file: !139, line: 1896, type: !47)
!4781 = !DILocalVariable(name: "posB", scope: !4769, file: !139, line: 1897, type: !47)
!4782 = !DILocalVariable(name: "d", scope: !4769, file: !139, line: 1898, type: !47)
!4783 = !DILocalVariable(name: "rot", scope: !4769, file: !139, line: 1899, type: !47)
!4784 = !DILocalVariable(name: "vel", scope: !4769, file: !139, line: 1900, type: !47)
!4785 = !DILocalVariable(name: "n", scope: !4769, file: !139, line: 1901, type: !9)
!4786 = !DILocalVariable(name: "count", scope: !4769, file: !139, line: 1902, type: !9)
!4787 = !DILocalVariable(name: "side", scope: !4769, file: !139, line: 1903, type: !9)
!4788 = !DILocalVariable(name: "spawned", scope: !4769, file: !139, line: 1904, type: !9)
!4789 = !DILocalVariable(name: "bolt", scope: !4769, file: !139, line: 1905, type: !4307)
!4790 = !DILocalVariable(name: "pair", scope: !4769, file: !139, line: 1906, type: !4791)
!4791 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !464, size: 32)
!4792 = !DILocalVariable(name: "node", scope: !4769, file: !139, line: 1907, type: !114)
!4793 = !DILocalVariable(name: "t", scope: !4769, file: !139, line: 1908, type: !32)
!4794 = !DILocalVariable(name: "kind", scope: !4769, file: !139, line: 1909, type: !9)
!4795 = !DILocalVariable(name: "nodeA", scope: !4769, file: !139, line: 1910, type: !9)
!4796 = !DILocalVariable(name: "nodeB", scope: !4769, file: !139, line: 1911, type: !9)
!4797 = !DILocalVariable(name: "i", scope: !4769, file: !139, line: 1912, type: !9)
!4798 = !DILocalVariable(name: "left", scope: !4769, file: !139, line: 1913, type: !9)
!4799 = !DILocalVariable(name: "out", scope: !4769, file: !139, line: 1914, type: !114)
!4800 = !DILocalVariable(name: "ang", scope: !4769, file: !139, line: 1915, type: !32)
!4801 = !DILocalVariable(name: "dAng", scope: !4769, file: !139, line: 1916, type: !32)
!4802 = !DILocalVariable(name: "turn", scope: !4769, file: !139, line: 1917, type: !32)
!4803 = !DILocalVariable(name: "follow", scope: !4769, file: !139, line: 1918, type: !32)
!4804 = !DILocalVariable(name: "length", scope: !4769, file: !139, line: 1919, type: !32)
!4805 = !DILocalVariable(name: "size", scope: !4769, file: !139, line: 1920, type: !32)
!4806 = distinct !DIAssignID()
!4807 = !DILocation(line: 0, scope: !4769)
!4808 = distinct !DIAssignID()
!4809 = distinct !DIAssignID()
!4810 = distinct !DIAssignID()
!4811 = distinct !DIAssignID()
!4812 = distinct !DIAssignID()
!4813 = distinct !DIAssignID()
!4814 = distinct !DIAssignID()
!4815 = distinct !DIAssignID()
!4816 = distinct !DIAssignID()
!4817 = distinct !DIAssignID()
!4818 = !DILocation(line: 1889, column: 5, scope: !4769)
!4819 = !DILocation(line: 1890, column: 5, scope: !4769)
!4820 = !DILocation(line: 1891, column: 5, scope: !4769)
!4821 = !DILocation(line: 1892, column: 5, scope: !4769)
!4822 = !DILocation(line: 1893, column: 5, scope: !4769)
!4823 = !DILocation(line: 1894, column: 5, scope: !4769)
!4824 = !DILocation(line: 1895, column: 5, scope: !4769)
!4825 = !DILocation(line: 1896, column: 5, scope: !4769)
!4826 = !DILocation(line: 1897, column: 5, scope: !4769)
!4827 = !DILocation(line: 1898, column: 5, scope: !4769)
!4828 = !DILocation(line: 1900, column: 5, scope: !4769)
!4829 = !DILocation(line: 0, scope: !2275, inlinedAt: !4830)
!4830 = distinct !DILocation(line: 1922, column: 9, scope: !4831)
!4831 = distinct !DILexicalBlock(scope: !4769, file: !139, line: 1922, column: 9)
!4832 = !DILocation(line: 858, column: 9, scope: !2283, inlinedAt: !4830)
!4833 = !DILocation(line: 858, column: 22, scope: !2283, inlinedAt: !4830, atomGroup: 2, atomRank: 2)
!4834 = !DILocation(line: 858, column: 22, scope: !2283, inlinedAt: !4830, atomGroup: 2, atomRank: 1)
!4835 = !DILocation(line: 861, column: 58, scope: !2275, inlinedAt: !4830)
!4836 = !DILocation(line: 861, column: 12, scope: !2275, inlinedAt: !4830)
!4837 = !DILocation(line: 861, column: 12, scope: !2275, inlinedAt: !4830, atomGroup: 4, atomRank: 2)
!4838 = !DILocation(line: 862, column: 14, scope: !2290, inlinedAt: !4830, atomGroup: 5, atomRank: 2)
!4839 = !DILocation(line: 862, column: 14, scope: !2290, inlinedAt: !4830, atomGroup: 5, atomRank: 1)
!4840 = !DILocation(line: 863, column: 22, scope: !2293, inlinedAt: !4830)
!4841 = !DILocation(line: 863, column: 22, scope: !2293, inlinedAt: !4830, atomGroup: 6, atomRank: 2)
!4842 = !DILocation(line: 864, column: 19, scope: !2296, inlinedAt: !4830)
!4843 = !DILocation(line: 864, column: 25, scope: !2296, inlinedAt: !4830)
!4844 = !DILocation(line: 864, column: 25, scope: !2296, inlinedAt: !4830, atomGroup: 7, atomRank: 2)
!4845 = !DILocation(line: 864, column: 25, scope: !2296, inlinedAt: !4830, atomGroup: 7, atomRank: 1)
!4846 = !DILocation(line: 865, column: 25, scope: !2301, inlinedAt: !4830)
!4847 = !DILocation(line: 865, column: 31, scope: !2301, inlinedAt: !4830, atomGroup: 8, atomRank: 2)
!4848 = !DILocation(line: 865, column: 17, scope: !2301, inlinedAt: !4830, atomGroup: 8, atomRank: 1)
!4849 = !DILocation(line: 0, scope: !2308, inlinedAt: !4850)
!4850 = distinct !DILocation(line: 1923, column: 13, scope: !4851)
!4851 = distinct !DILexicalBlock(scope: !4852, file: !139, line: 1923, column: 13)
!4852 = distinct !DILexicalBlock(scope: !4831, file: !139, line: 1922, column: 35)
!4853 = !DILocation(line: 887, column: 29, scope: !2339, inlinedAt: !4850)
!4854 = !DILocation(line: 887, column: 35, scope: !2339, inlinedAt: !4850, atomGroup: 9, atomRank: 3)
!4855 = !DILocation(line: 1923, column: 42, scope: !4851, atomGroup: 6, atomRank: 1)
!4856 = !DILocation(line: 1923, column: 51, scope: !4851)
!4857 = !DILocation(line: 1923, column: 61, scope: !4851, atomGroup: 7, atomRank: 2)
!4858 = !DILocation(line: 1923, column: 66, scope: !4851, atomGroup: 7, atomRank: 1)
!4859 = !DILocation(line: 1923, column: 69, scope: !4851)
!4860 = !DILocation(line: 1923, column: 81, scope: !4851)
!4861 = !DILocation(line: 1923, column: 86, scope: !4851, atomGroup: 8, atomRank: 2)
!4862 = !DILocation(line: 1923, column: 66, scope: !4851, atomGroup: 8, atomRank: 1)
!4863 = !DILocation(line: 1925, column: 9, scope: !4864)
!4864 = distinct !DILexicalBlock(scope: !4851, file: !139, line: 1923, column: 92)
!4865 = !DILocation(line: 1926, column: 16, scope: !4866)
!4866 = distinct !DILexicalBlock(scope: !4831, file: !139, line: 1926, column: 16)
!4867 = !DILocation(line: 1926, column: 16, scope: !4866, atomGroup: 10, atomRank: 2)
!4868 = !DILocation(line: 0, scope: !4866)
!4869 = !DILocation(line: 1926, column: 16, scope: !4866, atomGroup: 10, atomRank: 1)
!4870 = !DILocation(line: 1927, column: 34, scope: !4871, atomGroup: 11, atomRank: 1)
!4871 = distinct !DILexicalBlock(scope: !4872, file: !139, line: 1927, column: 13)
!4872 = distinct !DILexicalBlock(scope: !4866, file: !139, line: 1926, column: 41)
!4873 = !DILocation(line: 1927, column: 37, scope: !4871)
!4874 = !DILocation(line: 1927, column: 49, scope: !4871)
!4875 = !DILocation(line: 1927, column: 53, scope: !4871, atomGroup: 12, atomRank: 2)
!4876 = !DILocation(line: 1927, column: 34, scope: !4871, atomGroup: 12, atomRank: 1)
!4877 = !DILocation(line: 1929, column: 9, scope: !4878)
!4878 = distinct !DILexicalBlock(scope: !4871, file: !139, line: 1927, column: 59)
!4879 = !DILocation(line: 1931, column: 34, scope: !4880, atomGroup: 14, atomRank: 1)
!4880 = distinct !DILexicalBlock(scope: !4881, file: !139, line: 1931, column: 13)
!4881 = distinct !DILexicalBlock(scope: !4866, file: !139, line: 1930, column: 12)
!4882 = !DILocation(line: 1931, column: 37, scope: !4880)
!4883 = !DILocation(line: 1931, column: 49, scope: !4880)
!4884 = !DILocation(line: 1931, column: 54, scope: !4880, atomGroup: 15, atomRank: 2)
!4885 = !DILocation(line: 1931, column: 34, scope: !4880, atomGroup: 15, atomRank: 1)
!4886 = !DILocation(line: 1933, column: 9, scope: !4887)
!4887 = distinct !DILexicalBlock(scope: !4880, file: !139, line: 1931, column: 60)
!4888 = !DILocation(line: 1935, column: 15, scope: !4889)
!4889 = distinct !DILexicalBlock(scope: !4769, file: !139, line: 1935, column: 9)
!4890 = !DILocation(line: 1935, column: 26, scope: !4889)
!4891 = !DILocation(line: 1935, column: 26, scope: !4889, atomGroup: 17, atomRank: 2)
!4892 = !DILocation(line: 1935, column: 26, scope: !4889, atomGroup: 17, atomRank: 1)
!4893 = !DILocation(line: 1936, column: 13, scope: !4894)
!4894 = distinct !DILexicalBlock(scope: !4895, file: !139, line: 1936, column: 13)
!4895 = distinct !DILexicalBlock(scope: !4889, file: !139, line: 1935, column: 31)
!4896 = !DILocation(line: 1936, column: 25, scope: !4894)
!4897 = !DILocation(line: 1936, column: 30, scope: !4894, atomGroup: 18, atomRank: 2)
!4898 = !DILocation(line: 1936, column: 30, scope: !4894, atomGroup: 18, atomRank: 1)
!4899 = !DILocation(line: 1940, column: 15, scope: !4900, atomGroup: 20, atomRank: 1)
!4900 = distinct !DILexicalBlock(scope: !4769, file: !139, line: 1940, column: 9)
!4901 = !DILocation(line: 1942, column: 22, scope: !4902)
!4902 = distinct !DILexicalBlock(scope: !4900, file: !139, line: 1940, column: 20)
!4903 = !DILocation(line: 1942, column: 22, scope: !4902, atomGroup: 22, atomRank: 2)
!4904 = !DILocation(line: 1943, column: 27, scope: !4902, atomGroup: 23, atomRank: 2)
!4905 = !DILocation(line: 1943, column: 20, scope: !4902, atomGroup: 23, atomRank: 1)
!4906 = !DILocation(line: 1944, column: 19, scope: !4907)
!4907 = distinct !DILexicalBlock(scope: !4902, file: !139, line: 1944, column: 13)
!4908 = !DILocation(line: 1944, column: 28, scope: !4907, atomGroup: 24, atomRank: 2)
!4909 = !DILocation(line: 1944, column: 28, scope: !4907, atomGroup: 24, atomRank: 1)
!4910 = !DILocation(line: 1946, column: 25, scope: !4911, atomGroup: 28, atomRank: 1)
!4911 = distinct !DILexicalBlock(scope: !4912, file: !139, line: 1945, column: 37)
!4912 = distinct !DILexicalBlock(scope: !4913, file: !139, line: 1945, column: 13)
!4913 = distinct !DILexicalBlock(scope: !4907, file: !139, line: 1944, column: 34)
!4914 = !DILocation(line: 1946, column: 17, scope: !4911)
!4915 = !DILocation(line: 1946, column: 25, scope: !4911, atomGroup: 574, atomRank: 1)
!4916 = !DILocation(line: 1946, column: 25, scope: !4911, atomGroup: 578, atomRank: 1)
!4917 = !DILocation(line: 1946, column: 25, scope: !4911, atomGroup: 582, atomRank: 1)
!4918 = !DILocation(line: 1948, column: 40, scope: !4913)
!4919 = !DILocation(line: 1948, column: 34, scope: !4913, atomGroup: 32, atomRank: 2)
!4920 = !DILocation(line: 1949, column: 21, scope: !4921)
!4921 = distinct !DILexicalBlock(scope: !4922, file: !139, line: 1948, column: 66)
!4922 = distinct !DILexicalBlock(scope: !4913, file: !139, line: 1948, column: 13)
!4923 = !DILocation(line: 1949, column: 33, scope: !4921, atomGroup: 35, atomRank: 2)
!4924 = !DILocation(line: 1950, column: 24, scope: !4921)
!4925 = !DILocation(line: 1950, column: 24, scope: !4921, atomGroup: 36, atomRank: 2)
!4926 = !DILocation(line: 1950, column: 22, scope: !4921, atomGroup: 36, atomRank: 1)
!4927 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 566, atomRank: 1)
!4928 = distinct !DILexicalBlock(scope: !4921, file: !139, line: 1951, column: 17)
!4929 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 567, atomRank: 1)
!4930 = !DILocation(line: 1952, column: 38, scope: !4931)
!4931 = distinct !DILexicalBlock(scope: !4928, file: !139, line: 1951, column: 48)
!4932 = !DILocation(line: 1952, column: 31, scope: !4931)
!4933 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 40, atomRank: 2)
!4934 = !DILocation(line: 1952, column: 21, scope: !4931)
!4935 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 40, atomRank: 1)
!4936 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 38, atomRank: 1)
!4937 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 39, atomRank: 1)
!4938 = distinct !{!4938, !4939, !4940}
!4939 = !DILocation(line: 1951, column: 17, scope: !4921)
!4940 = !DILocation(line: 1953, column: 17, scope: !4921)
!4941 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 701, atomRank: 2)
!4942 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 701, atomRank: 1)
!4943 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 702, atomRank: 1)
!4944 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 703, atomRank: 1)
!4945 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 704, atomRank: 2)
!4946 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 704, atomRank: 1)
!4947 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 705, atomRank: 1)
!4948 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 706, atomRank: 1)
!4949 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 707, atomRank: 2)
!4950 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 707, atomRank: 1)
!4951 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 708, atomRank: 1)
!4952 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 709, atomRank: 1)
!4953 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 710, atomRank: 2)
!4954 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 710, atomRank: 1)
!4955 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 711, atomRank: 1)
!4956 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 712, atomRank: 1)
!4957 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 713, atomRank: 2)
!4958 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 713, atomRank: 1)
!4959 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 714, atomRank: 1)
!4960 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 715, atomRank: 1)
!4961 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 716, atomRank: 2)
!4962 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 716, atomRank: 1)
!4963 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 718, atomRank: 1)
!4964 = !DILocation(line: 1954, column: 20, scope: !4921, atomGroup: 43, atomRank: 2)
!4965 = !DILocation(line: 1949, column: 33, scope: !4921, atomGroup: 586, atomRank: 2)
!4966 = !DILocation(line: 1950, column: 24, scope: !4921, atomGroup: 587, atomRank: 2)
!4967 = !DILocation(line: 1950, column: 22, scope: !4921, atomGroup: 587, atomRank: 1)
!4968 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 588, atomRank: 1)
!4969 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 589, atomRank: 1)
!4970 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 590, atomRank: 2)
!4971 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 590, atomRank: 1)
!4972 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 591, atomRank: 1)
!4973 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 592, atomRank: 1)
!4974 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 719, atomRank: 2)
!4975 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 719, atomRank: 1)
!4976 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 720, atomRank: 1)
!4977 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 721, atomRank: 1)
!4978 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 722, atomRank: 2)
!4979 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 722, atomRank: 1)
!4980 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 723, atomRank: 1)
!4981 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 724, atomRank: 1)
!4982 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 725, atomRank: 2)
!4983 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 725, atomRank: 1)
!4984 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 726, atomRank: 1)
!4985 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 727, atomRank: 1)
!4986 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 728, atomRank: 2)
!4987 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 728, atomRank: 1)
!4988 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 729, atomRank: 1)
!4989 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 730, atomRank: 1)
!4990 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 731, atomRank: 2)
!4991 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 731, atomRank: 1)
!4992 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 733, atomRank: 1)
!4993 = !DILocation(line: 1954, column: 20, scope: !4921, atomGroup: 594, atomRank: 2)
!4994 = !DILocation(line: 1949, column: 33, scope: !4921, atomGroup: 597, atomRank: 2)
!4995 = !DILocation(line: 1950, column: 24, scope: !4921, atomGroup: 598, atomRank: 2)
!4996 = !DILocation(line: 1950, column: 22, scope: !4921, atomGroup: 598, atomRank: 1)
!4997 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 599, atomRank: 1)
!4998 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 600, atomRank: 1)
!4999 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 601, atomRank: 2)
!5000 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 601, atomRank: 1)
!5001 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 602, atomRank: 1)
!5002 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 603, atomRank: 1)
!5003 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 734, atomRank: 2)
!5004 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 734, atomRank: 1)
!5005 = !DILocation(line: 1951, column: 31, scope: !4928, atomGroup: 735, atomRank: 1)
!5006 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 736, atomRank: 1)
!5007 = !DILocation(line: 1952, column: 31, scope: !4931, atomGroup: 737, atomRank: 2)
!5008 = !DILocation(line: 1952, column: 29, scope: !4931, atomGroup: 737, atomRank: 1)
!5009 = !DILocation(line: 1951, column: 17, scope: !4921, atomGroup: 739, atomRank: 1)
!5010 = !DILocation(line: 1954, column: 20, scope: !4921, atomGroup: 605, atomRank: 2)
!5011 = !DILocation(line: 1950, column: 24, scope: !4921, atomGroup: 609, atomRank: 2)
!5012 = !DILocation(line: 1950, column: 22, scope: !4921, atomGroup: 609, atomRank: 1)
!5013 = !DILocation(line: 1957, column: 38, scope: !4902)
!5014 = !DILocation(line: 1957, column: 26, scope: !4902)
!5015 = !DILocation(line: 1957, column: 20, scope: !4902)
!5016 = !DILocation(line: 1957, column: 20, scope: !4902, atomGroup: 46, atomRank: 2)
!5017 = !DILocation(line: 1957, column: 18, scope: !4902, atomGroup: 46, atomRank: 1)
!5018 = distinct !DIAssignID()
!5019 = !DILocation(line: 1958, column: 18, scope: !5020, atomGroup: 47, atomRank: 2)
!5020 = distinct !DILexicalBlock(scope: !4902, file: !139, line: 1958, column: 13)
!5021 = !DILocation(line: 0, scope: !5020)
!5022 = distinct !DIAssignID()
!5023 = distinct !DIAssignID()
!5024 = !DILocation(line: 1967, column: 18, scope: !4769, atomGroup: 572, atomRank: 1)
!5025 = !DILocation(line: 1967, column: 5, scope: !4769, atomGroup: 573, atomRank: 1)
!5026 = !DILocation(line: 1970, column: 67, scope: !5027)
!5027 = distinct !DILexicalBlock(scope: !5028, file: !139, line: 1970, column: 17)
!5028 = distinct !DILexicalBlock(scope: !5029, file: !139, line: 1969, column: 34)
!5029 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 1969, column: 9)
!5030 = distinct !DILexicalBlock(scope: !4769, file: !139, line: 1967, column: 24)
!5031 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 59, atomRank: 2)
!5032 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 59, atomRank: 1)
!5033 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 619, atomRank: 2)
!5034 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 619, atomRank: 1)
!5035 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 623, atomRank: 2)
!5036 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 623, atomRank: 1)
!5037 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 627, atomRank: 2)
!5038 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 627, atomRank: 1)
!5039 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 631, atomRank: 2)
!5040 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 631, atomRank: 1)
!5041 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 635, atomRank: 2)
!5042 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 635, atomRank: 1)
!5043 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 639, atomRank: 2)
!5044 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 639, atomRank: 1)
!5045 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 643, atomRank: 2)
!5046 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 643, atomRank: 1)
!5047 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 647, atomRank: 2)
!5048 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 647, atomRank: 1)
!5049 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 651, atomRank: 2)
!5050 = !DILocation(line: 1970, column: 73, scope: !5027, atomGroup: 651, atomRank: 1)
!5051 = !DILocation(line: 1971, column: 25, scope: !5052, atomGroup: 60, atomRank: 3)
!5052 = distinct !DILexicalBlock(scope: !5027, file: !139, line: 1970, column: 79)
!5053 = !DILocation(line: 1971, column: 24, scope: !5052, atomGroup: 60, atomRank: 2)
!5054 = !DILocation(line: 1975, column: 18, scope: !5055, atomGroup: 64, atomRank: 2)
!5055 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 1975, column: 13)
!5056 = !DILocation(line: 1975, column: 18, scope: !5055, atomGroup: 64, atomRank: 1)
!5057 = !DILocation(line: 1978, column: 16, scope: !5030)
!5058 = !DILocation(line: 1978, column: 16, scope: !5030, atomGroup: 66, atomRank: 2)
!5059 = !DILocation(line: 1979, column: 10, scope: !5030, atomGroup: 67, atomRank: 2)
!5060 = !DILocation(line: 1980, column: 18, scope: !5061, atomGroup: 68, atomRank: 2)
!5061 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 1980, column: 13)
!5062 = !DILocation(line: 1980, column: 18, scope: !5061, atomGroup: 68, atomRank: 1)
!5063 = !DILocation(line: 1981, column: 19, scope: !5064, atomGroup: 69, atomRank: 2)
!5064 = distinct !DILexicalBlock(scope: !5061, file: !139, line: 1980, column: 24)
!5065 = !DILocation(line: 1982, column: 28, scope: !5064)
!5066 = !DILocation(line: 1982, column: 23, scope: !5064)
!5067 = !DILocation(line: 1982, column: 40, scope: !5064)
!5068 = !DILocation(line: 1982, column: 55, scope: !5064)
!5069 = !DILocation(line: 1982, column: 71, scope: !5064)
!5070 = !DILocation(line: 1982, column: 88, scope: !5064, atomGroup: 70, atomRank: 2)
!5071 = !DILocation(line: 1983, column: 28, scope: !5064)
!5072 = !DILocation(line: 1983, column: 23, scope: !5064)
!5073 = !DILocation(line: 1983, column: 40, scope: !5064)
!5074 = !DILocation(line: 1983, column: 55, scope: !5064)
!5075 = !DILocation(line: 1983, column: 71, scope: !5064)
!5076 = !DILocation(line: 1983, column: 20, scope: !5064, atomGroup: 71, atomRank: 2)
!5077 = !DILocation(line: 1984, column: 9, scope: !5064)
!5078 = !DILocation(line: 1985, column: 19, scope: !5079, atomGroup: 72, atomRank: 2)
!5079 = distinct !DILexicalBlock(scope: !5061, file: !139, line: 1984, column: 16)
!5080 = !DILocation(line: 1986, column: 27, scope: !5079)
!5081 = !DILocation(line: 1986, column: 22, scope: !5079)
!5082 = !DILocation(line: 1986, column: 39, scope: !5079)
!5083 = !DILocation(line: 1986, column: 54, scope: !5079)
!5084 = !DILocation(line: 1986, column: 70, scope: !5079)
!5085 = !DILocation(line: 1986, column: 87, scope: !5079, atomGroup: 73, atomRank: 2)
!5086 = !DILocation(line: 1987, column: 26, scope: !5079)
!5087 = !DILocation(line: 1987, column: 21, scope: !5079)
!5088 = !DILocation(line: 1987, column: 38, scope: !5079)
!5089 = !DILocation(line: 1987, column: 53, scope: !5079)
!5090 = !DILocation(line: 1987, column: 69, scope: !5079, atomGroup: 74, atomRank: 2)
!5091 = !DILocation(line: 0, scope: !5061)
!5092 = !DILocation(line: 1989, column: 53, scope: !5030)
!5093 = !DILocation(line: 1989, column: 67, scope: !5030)
!5094 = !DILocation(line: 1989, column: 17, scope: !5030)
!5095 = !DILocation(line: 1989, column: 84, scope: !5030, atomGroup: 75, atomRank: 2)
!5096 = !DILocation(line: 1990, column: 84, scope: !5030)
!5097 = !DILocation(line: 1990, column: 84, scope: !5030, atomGroup: 76, atomRank: 2)
!5098 = !DILocation(line: 1991, column: 85, scope: !5030)
!5099 = !DILocation(line: 1991, column: 161, scope: !5030)
!5100 = !DILocation(line: 1991, column: 181, scope: !5030)
!5101 = !DILocation(line: 1991, column: 176, scope: !5030)
!5102 = !DILocation(line: 1991, column: 193, scope: !5030)
!5103 = !DILocation(line: 1991, column: 173, scope: !5030)
!5104 = !DILocation(line: 1991, column: 92, scope: !5030, atomGroup: 77, atomRank: 2)
!5105 = !DILocation(line: 1992, column: 13, scope: !5106)
!5106 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 1992, column: 13)
!5107 = !DILocation(line: 1992, column: 13, scope: !5106, atomGroup: 78, atomRank: 2)
!5108 = !DILocation(line: 0, scope: !5106)
!5109 = !DILocation(line: 1992, column: 13, scope: !5106, atomGroup: 78, atomRank: 1)
!5110 = !DILocation(line: 1997, column: 13, scope: !5030, atomGroup: 81, atomRank: 1)
!5111 = distinct !DIAssignID()
!5112 = !DILocation(line: 1998, column: 13, scope: !5030, atomGroup: 82, atomRank: 1)
!5113 = distinct !DIAssignID()
!5114 = !DILocation(line: 1999, column: 18, scope: !5115, atomGroup: 83, atomRank: 2)
!5115 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 1999, column: 13)
!5116 = !DILocation(line: 1999, column: 18, scope: !5115, atomGroup: 83, atomRank: 1)
!5117 = !DILocation(line: 0, scope: !5115)
!5118 = distinct !DIAssignID()
!5119 = !DILocation(line: 2004, column: 13, scope: !5030, atomGroup: 86, atomRank: 1)
!5120 = distinct !DIAssignID()
!5121 = !DILocation(line: 2005, column: 13, scope: !5030, atomGroup: 87, atomRank: 2)
!5122 = !DILocation(line: 2006, column: 9, scope: !5030)
!5123 = !DILocation(line: 2007, column: 9, scope: !5030)
!5124 = !DILocation(line: 2008, column: 17, scope: !5125, atomGroup: 88, atomRank: 2)
!5125 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 2008, column: 13)
!5126 = !DILocation(line: 2008, column: 17, scope: !5125, atomGroup: 88, atomRank: 1)
!5127 = !DILocation(line: 2009, column: 17, scope: !5128, atomGroup: 89, atomRank: 2)
!5128 = distinct !DILexicalBlock(scope: !5125, file: !139, line: 2008, column: 35)
!5129 = !DILocation(line: 2010, column: 9, scope: !5128)
!5130 = !DILocation(line: 2010, column: 24, scope: !5131, atomGroup: 90, atomRank: 2)
!5131 = distinct !DILexicalBlock(scope: !5125, file: !139, line: 2010, column: 20)
!5132 = !DILocation(line: 2010, column: 24, scope: !5131, atomGroup: 90, atomRank: 1)
!5133 = !DILocation(line: 2011, column: 17, scope: !5134, atomGroup: 91, atomRank: 2)
!5134 = distinct !DILexicalBlock(scope: !5131, file: !139, line: 2010, column: 45)
!5135 = !DILocation(line: 2012, column: 9, scope: !5134)
!5136 = !DILocation(line: 0, scope: !5030)
!5137 = !DILocation(line: 2013, column: 9, scope: !5030)
!5138 = !DILocation(line: 2014, column: 9, scope: !5030)
!5139 = !DILocation(line: 2015, column: 13, scope: !5030, atomGroup: 92, atomRank: 1)
!5140 = distinct !DIAssignID()
!5141 = !DILocation(line: 2016, column: 13, scope: !5030, atomGroup: 93, atomRank: 1)
!5142 = distinct !DIAssignID()
!5143 = !DILocation(line: 0, scope: !5144)
!5144 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 2017, column: 13)
!5145 = distinct !DIAssignID()
!5146 = !DILocation(line: 2022, column: 13, scope: !5030, atomGroup: 97, atomRank: 1)
!5147 = distinct !DIAssignID()
!5148 = !DILocation(line: 2023, column: 13, scope: !5030, atomGroup: 98, atomRank: 2)
!5149 = !DILocation(line: 2024, column: 9, scope: !5030)
!5150 = !DILocation(line: 2025, column: 9, scope: !5030)
!5151 = !DILocation(line: 2026, column: 17, scope: !5152, atomGroup: 99, atomRank: 2)
!5152 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 2026, column: 13)
!5153 = !DILocation(line: 2026, column: 17, scope: !5152, atomGroup: 99, atomRank: 1)
!5154 = !DILocation(line: 2027, column: 17, scope: !5155, atomGroup: 100, atomRank: 2)
!5155 = distinct !DILexicalBlock(scope: !5152, file: !139, line: 2026, column: 35)
!5156 = !DILocation(line: 2028, column: 9, scope: !5155)
!5157 = !DILocation(line: 2028, column: 24, scope: !5158, atomGroup: 101, atomRank: 2)
!5158 = distinct !DILexicalBlock(scope: !5152, file: !139, line: 2028, column: 20)
!5159 = !DILocation(line: 2028, column: 24, scope: !5158, atomGroup: 101, atomRank: 1)
!5160 = !DILocation(line: 2029, column: 17, scope: !5161, atomGroup: 102, atomRank: 2)
!5161 = distinct !DILexicalBlock(scope: !5158, file: !139, line: 2028, column: 45)
!5162 = !DILocation(line: 2030, column: 9, scope: !5161)
!5163 = !DILocation(line: 2031, column: 9, scope: !5030)
!5164 = !DILocation(line: 2032, column: 9, scope: !5030)
!5165 = !DILocation(line: 2033, column: 9, scope: !5030)
!5166 = !DILocation(line: 2034, column: 9, scope: !5030)
!5167 = !DILocation(line: 2035, column: 9, scope: !5030)
!5168 = !DILocation(line: 2036, column: 9, scope: !5030)
!5169 = !DILocation(line: 2037, column: 9, scope: !5030)
!5170 = !DILocation(line: 2038, column: 30, scope: !5030)
!5171 = !DILocation(line: 2038, column: 17, scope: !5030, atomGroup: 103, atomRank: 2)
!5172 = !DILocation(line: 2039, column: 9, scope: !5030)
!5173 = !DILocation(line: 2040, column: 31, scope: !5030)
!5174 = !DILocation(line: 2040, column: 36, scope: !5030)
!5175 = !DILocation(line: 2040, column: 17, scope: !5030)
!5176 = !DILocation(line: 2040, column: 39, scope: !5030, atomGroup: 104, atomRank: 2)
!5177 = !DILocation(line: 2041, column: 19, scope: !5178, atomGroup: 105, atomRank: 2)
!5178 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 2041, column: 13)
!5179 = !DILocation(line: 2041, column: 19, scope: !5178, atomGroup: 105, atomRank: 1)
!5180 = !DILocation(line: 2044, column: 9, scope: !5030)
!5181 = !DILocation(line: 2045, column: 9, scope: !5030)
!5182 = !DILocation(line: 2046, column: 9, scope: !5030)
!5183 = !DILocation(line: 2047, column: 9, scope: !5030)
!5184 = !DILocation(line: 2048, column: 9, scope: !5030)
!5185 = !DILocation(line: 2049, column: 14, scope: !5186)
!5186 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 2049, column: 13)
!5187 = !DILocation(line: 2049, column: 14, scope: !5186, atomGroup: 107, atomRank: 2)
!5188 = !DILocation(line: 2049, column: 13, scope: !5186, atomGroup: 107, atomRank: 1)
!5189 = !DILocation(line: 2053, column: 40, scope: !5030)
!5190 = !DILocation(line: 2053, column: 9, scope: !5030)
!5191 = !DILocation(line: 2054, column: 13, scope: !5192)
!5192 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 2054, column: 13)
!5193 = !DILocation(line: 2054, column: 13, scope: !5192, atomGroup: 109, atomRank: 2)
!5194 = !DILocation(line: 0, scope: !5192)
!5195 = !DILocation(line: 2054, column: 13, scope: !5192, atomGroup: 109, atomRank: 1)
!5196 = !DILocation(line: 2059, column: 9, scope: !5030)
!5197 = !DILocation(line: 2060, column: 18, scope: !5198, atomGroup: 112, atomRank: 1)
!5198 = distinct !DILexicalBlock(scope: !5030, file: !139, line: 2060, column: 13)
!5199 = !DILocation(line: 2061, column: 28, scope: !5200, atomGroup: 113, atomRank: 1)
!5200 = distinct !DILexicalBlock(scope: !5198, file: !139, line: 2060, column: 24)
!5201 = !DILocation(line: 2062, column: 9, scope: !5200)
!5202 = !DILocation(line: 2063, column: 28, scope: !5203, atomGroup: 114, atomRank: 1)
!5203 = distinct !DILexicalBlock(scope: !5198, file: !139, line: 2062, column: 16)
!5204 = !DILocation(line: 2065, column: 14, scope: !5030, atomGroup: 115, atomRank: 2)
!5205 = !DILocation(line: 2066, column: 14, scope: !5030, atomGroup: 116, atomRank: 2)
!5206 = !DILocation(line: 1967, column: 18, scope: !4769, atomGroup: 53, atomRank: 1)
!5207 = !DILocation(line: 1967, column: 5, scope: !4769, atomGroup: 54, atomRank: 1)
!5208 = distinct !{!5208, !5209, !5210}
!5209 = !DILocation(line: 1967, column: 5, scope: !4769)
!5210 = !DILocation(line: 2067, column: 5, scope: !4769)
!5211 = !DILocation(line: 2069, column: 15, scope: !5212)
!5212 = distinct !DILexicalBlock(scope: !5213, file: !139, line: 2068, column: 18)
!5213 = distinct !DILexicalBlock(scope: !4769, file: !139, line: 2068, column: 9)
!5214 = !DILocation(line: 2069, column: 23, scope: !5212)
!5215 = !DILocation(line: 2069, column: 23, scope: !5212, atomGroup: 118, atomRank: 2)
!5216 = !DILocation(line: 2070, column: 28, scope: !5217, atomGroup: 119, atomRank: 2)
!5217 = distinct !DILexicalBlock(scope: !5212, file: !139, line: 2070, column: 13)
!5218 = !DILocation(line: 2070, column: 28, scope: !5217, atomGroup: 119, atomRank: 1)
!5219 = !DILocation(line: 0, scope: !5217)
!5220 = !DILocation(line: 2074, column: 1, scope: !4769)
!5221 = !DILocation(line: 2074, column: 1, scope: !4769, atomGroup: 121, atomRank: 1)
!5222 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !139, file: !139, line: 106, type: !1806, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5223 = !DISubprogram(name: "Mtx_RotateZ", scope: !139, file: !139, line: 108, type: !5224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5224 = !DISubroutineType(types: !5225)
!5225 = !{null, !1193, !1193, !32}
!5226 = !DISubprogram(name: "Port_asinf", scope: !139, file: !139, line: 95, type: !602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5227 = !DISubprogram(name: "Mtx_RotateX", scope: !139, file: !139, line: 109, type: !5224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5228 = !DISubprogram(name: "Port_atan2f", scope: !139, file: !139, line: 96, type: !5229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5229 = !DISubroutineType(types: !5230)
!5230 = !{!33, !32, !32}
!5231 = !DISubprogram(name: "Mtx_RotateY", scope: !139, file: !139, line: 110, type: !5224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5232 = !DISubprogram(name: "Port_Beta8Ssj4Object", scope: !139, file: !139, line: 472, type: !1508, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

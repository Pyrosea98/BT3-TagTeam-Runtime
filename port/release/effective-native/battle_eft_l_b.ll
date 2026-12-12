; ModuleID = '/src/src/battle/eft_l_b.c'
source_filename = "/src/src/battle/eft_l_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftShotArg = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, float, float, float }
%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftRingShotOne = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, i32, i32, float, float, float, i32, [8 x i8] }
%struct.EftModelPart = type { i32, i32, i8, [7 x i8] }

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRingShot_AllocShot(ptr noundef %0) local_unnamed_addr #0 !dbg !32 {
    #dbg_value(ptr %0, !228, !DIExpression(), !233)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1520, !dbg !234
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !235
    #dbg_value(ptr addrspace(271) null, !231, !DIExpression(), !233)
    #dbg_value(ptr addrspace(271) %3, !229, !DIExpression(), !233)
    #dbg_value(i32 0, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !236
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !236
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !239
  br i1 %6, label %7, label %11, !dbg !240

7:                                                ; preds = %101, %96, %91, %86, %81, %76, %71, %66, %61, %56, %51, %46, %41, %36, %31, %26, %21, %16, %11, %1
  %8 = phi ptr addrspace(271) [ %3, %1 ], [ %12, %11 ], [ %17, %16 ], [ %22, %21 ], [ %27, %26 ], [ %32, %31 ], [ %37, %36 ], [ %42, %41 ], [ %47, %46 ], [ %52, %51 ], [ %57, %56 ], [ %62, %61 ], [ %67, %66 ], [ %72, %71 ], [ %77, %76 ], [ %82, %81 ], [ %87, %86 ], [ %92, %91 ], [ %97, %96 ], [ %102, %101 ]
    #dbg_value(ptr addrspace(271) %8, !231, !DIExpression(), !233)
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !241
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 112) #6, !dbg !243
  br label %106, !dbg !244

11:                                               ; preds = %1
    #dbg_value(i32 1, !232, !DIExpression(), !233)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !245
    #dbg_value(ptr addrspace(271) %12, !229, !DIExpression(), !233)
    #dbg_value(i32 1, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 212, !dbg !236
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !236
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !246
  br i1 %15, label %7, label %16, !dbg !247

16:                                               ; preds = %11
    #dbg_value(i32 2, !232, !DIExpression(), !233)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !248
    #dbg_value(ptr addrspace(271) %17, !229, !DIExpression(), !233)
    #dbg_value(i32 2, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 324, !dbg !236
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !236
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !249
  br i1 %20, label %7, label %21, !dbg !250

21:                                               ; preds = %16
    #dbg_value(i32 3, !232, !DIExpression(), !233)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 336, !dbg !251
    #dbg_value(ptr addrspace(271) %22, !229, !DIExpression(), !233)
    #dbg_value(i32 3, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 436, !dbg !236
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !236
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !252
  br i1 %25, label %7, label %26, !dbg !253

26:                                               ; preds = %21
    #dbg_value(i32 4, !232, !DIExpression(), !233)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 448, !dbg !254
    #dbg_value(ptr addrspace(271) %27, !229, !DIExpression(), !233)
    #dbg_value(i32 4, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 548, !dbg !236
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !236
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !255
  br i1 %30, label %7, label %31, !dbg !256

31:                                               ; preds = %26
    #dbg_value(i32 5, !232, !DIExpression(), !233)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 560, !dbg !257
    #dbg_value(ptr addrspace(271) %32, !229, !DIExpression(), !233)
    #dbg_value(i32 5, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 660, !dbg !236
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !236
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !258
  br i1 %35, label %7, label %36, !dbg !259

36:                                               ; preds = %31
    #dbg_value(i32 6, !232, !DIExpression(), !233)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 672, !dbg !260
    #dbg_value(ptr addrspace(271) %37, !229, !DIExpression(), !233)
    #dbg_value(i32 6, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 772, !dbg !236
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !236
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !261
  br i1 %40, label %7, label %41, !dbg !262

41:                                               ; preds = %36
    #dbg_value(i32 7, !232, !DIExpression(), !233)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 784, !dbg !263
    #dbg_value(ptr addrspace(271) %42, !229, !DIExpression(), !233)
    #dbg_value(i32 7, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 884, !dbg !236
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !236
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !264
  br i1 %45, label %7, label %46, !dbg !265

46:                                               ; preds = %41
    #dbg_value(i32 8, !232, !DIExpression(), !233)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 896, !dbg !266
    #dbg_value(ptr addrspace(271) %47, !229, !DIExpression(), !233)
    #dbg_value(i32 8, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 996, !dbg !236
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !236
  %50 = icmp eq ptr addrspace(271) %49, null, !dbg !267
  br i1 %50, label %7, label %51, !dbg !268

51:                                               ; preds = %46
    #dbg_value(i32 9, !232, !DIExpression(), !233)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1008, !dbg !269
    #dbg_value(ptr addrspace(271) %52, !229, !DIExpression(), !233)
    #dbg_value(i32 9, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1108, !dbg !236
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !236
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !270
  br i1 %55, label %7, label %56, !dbg !271

56:                                               ; preds = %51
    #dbg_value(i32 10, !232, !DIExpression(), !233)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1120, !dbg !272
    #dbg_value(ptr addrspace(271) %57, !229, !DIExpression(), !233)
    #dbg_value(i32 10, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1220, !dbg !236
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !236
  %60 = icmp eq ptr addrspace(271) %59, null, !dbg !273
  br i1 %60, label %7, label %61, !dbg !274

61:                                               ; preds = %56
    #dbg_value(i32 11, !232, !DIExpression(), !233)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1232, !dbg !275
    #dbg_value(ptr addrspace(271) %62, !229, !DIExpression(), !233)
    #dbg_value(i32 11, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1332, !dbg !236
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !236
  %65 = icmp eq ptr addrspace(271) %64, null, !dbg !276
  br i1 %65, label %7, label %66, !dbg !277

66:                                               ; preds = %61
    #dbg_value(i32 12, !232, !DIExpression(), !233)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !278
    #dbg_value(ptr addrspace(271) %67, !229, !DIExpression(), !233)
    #dbg_value(i32 12, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1444, !dbg !236
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !236
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !279
  br i1 %70, label %7, label %71, !dbg !280

71:                                               ; preds = %66
    #dbg_value(i32 13, !232, !DIExpression(), !233)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !281
    #dbg_value(ptr addrspace(271) %72, !229, !DIExpression(), !233)
    #dbg_value(i32 13, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1556, !dbg !236
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !236
  %75 = icmp eq ptr addrspace(271) %74, null, !dbg !282
  br i1 %75, label %7, label %76, !dbg !283

76:                                               ; preds = %71
    #dbg_value(i32 14, !232, !DIExpression(), !233)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1568, !dbg !284
    #dbg_value(ptr addrspace(271) %77, !229, !DIExpression(), !233)
    #dbg_value(i32 14, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1668, !dbg !236
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !236
  %80 = icmp eq ptr addrspace(271) %79, null, !dbg !285
  br i1 %80, label %7, label %81, !dbg !286

81:                                               ; preds = %76
    #dbg_value(i32 15, !232, !DIExpression(), !233)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1680, !dbg !287
    #dbg_value(ptr addrspace(271) %82, !229, !DIExpression(), !233)
    #dbg_value(i32 15, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1780, !dbg !236
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !236
  %85 = icmp eq ptr addrspace(271) %84, null, !dbg !288
  br i1 %85, label %7, label %86, !dbg !289

86:                                               ; preds = %81
    #dbg_value(i32 16, !232, !DIExpression(), !233)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1792, !dbg !290
    #dbg_value(ptr addrspace(271) %87, !229, !DIExpression(), !233)
    #dbg_value(i32 16, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1892, !dbg !236
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !236
  %90 = icmp eq ptr addrspace(271) %89, null, !dbg !291
  br i1 %90, label %7, label %91, !dbg !292

91:                                               ; preds = %86
    #dbg_value(i32 17, !232, !DIExpression(), !233)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1904, !dbg !293
    #dbg_value(ptr addrspace(271) %92, !229, !DIExpression(), !233)
    #dbg_value(i32 17, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2004, !dbg !236
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !236
  %95 = icmp eq ptr addrspace(271) %94, null, !dbg !294
  br i1 %95, label %7, label %96, !dbg !295

96:                                               ; preds = %91
    #dbg_value(i32 18, !232, !DIExpression(), !233)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2016, !dbg !296
    #dbg_value(ptr addrspace(271) %97, !229, !DIExpression(), !233)
    #dbg_value(i32 18, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2116, !dbg !236
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !236
  %100 = icmp eq ptr addrspace(271) %99, null, !dbg !297
  br i1 %100, label %7, label %101, !dbg !298

101:                                              ; preds = %96
    #dbg_value(i32 19, !232, !DIExpression(), !233)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2128, !dbg !299
    #dbg_value(ptr addrspace(271) %102, !229, !DIExpression(), !233)
    #dbg_value(i32 19, !232, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !233)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2228, !dbg !236
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !236
  %105 = icmp eq ptr addrspace(271) %104, null, !dbg !300
  br i1 %105, label %7, label %106, !dbg !301

106:                                              ; preds = %101, %7
  %107 = phi ptr addrspace(271) [ %8, %7 ], [ null, %101 ], !dbg !233
    #dbg_value(ptr addrspace(271) %107, !231, !DIExpression(), !233)
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !302
  ret ptr %108, !dbg !303
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !304 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_Fire(i32 noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !308 {
  %6 = alloca %struct.EftShotArg, align 4, !DIAssignID !413
    #dbg_assign(i1 poison, !337, !DIExpression(), !413, ptr %6, !DIExpression(), !414)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !415
    #dbg_assign(i1 poison, !368, !DIExpression(), !415, ptr %7, !DIExpression(), !416)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !417
    #dbg_assign(i1 poison, !373, !DIExpression(), !417, ptr %8, !DIExpression(), !416)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !418
    #dbg_assign(i1 poison, !374, !DIExpression(), !418, ptr %9, !DIExpression(), !416)
  %10 = alloca %struct.Mtx44, align 4, !DIAssignID !419
    #dbg_assign(i1 poison, !375, !DIExpression(), !419, ptr %10, !DIExpression(), !416)
  %11 = alloca %struct.Mtx44, align 4, !DIAssignID !420
    #dbg_assign(i1 poison, !394, !DIExpression(), !420, ptr %11, !DIExpression(), !421)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !422
    #dbg_assign(i1 poison, !396, !DIExpression(), !422, ptr %12, !DIExpression(), !421)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !423
    #dbg_assign(i1 poison, !397, !DIExpression(), !423, ptr %13, !DIExpression(), !421)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !424
    #dbg_assign(i1 poison, !398, !DIExpression(), !424, ptr %14, !DIExpression(), !421)
  %15 = alloca %struct.Mtx44, align 4, !DIAssignID !425
    #dbg_assign(i1 poison, !406, !DIExpression(), !425, ptr %15, !DIExpression(), !426)
  %16 = alloca %struct.Vec4, align 4, !DIAssignID !427
    #dbg_assign(i1 poison, !408, !DIExpression(), !427, ptr %16, !DIExpression(), !426)
    #dbg_value(i32 %0, !332, !DIExpression(), !414)
    #dbg_value(ptr %1, !333, !DIExpression(), !414)
    #dbg_value(i32 %2, !334, !DIExpression(), !414)
    #dbg_value(i32 %3, !335, !DIExpression(), !414)
    #dbg_value(i32 %4, !336, !DIExpression(), !414)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !428
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !429
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !430
    #dbg_value(ptr addrspace(271) %18, !354, !DIExpression(), !414)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1316, !dbg !431
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !432
    #dbg_value(ptr addrspace(271) %20, !356, !DIExpression(), !414)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 36, !dbg !433
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !434
    #dbg_value(ptr addrspace(271) %22, !357, !DIExpression(), !414)
    #dbg_value(i32 1, !358, !DIExpression(), !414)
  %23 = icmp eq i32 %4, 0, !dbg !435
  br i1 %23, label %29, label %24, !dbg !437

24:                                               ; preds = %5
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 68, !dbg !438
  %26 = load i16, ptr addrspace(271) %25, align 4, !dbg !440
    #dbg_value(i16 %26, !358, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !414)
  %27 = tail call i16 @llvm.smax.i16(i16 %26, i16 1), !dbg !441
  %28 = zext nneg i16 %27 to i32, !dbg !441
    #dbg_value(i32 %28, !358, !DIExpression(), !414)
  br label %29, !dbg !443

29:                                               ; preds = %24, %5
  %30 = phi i32 [ %28, %24 ], [ 1, %5 ], !dbg !414
    #dbg_value(i32 %30, !358, !DIExpression(), !414)
    #dbg_value(i32 0, !359, !DIExpression(), !414)
  %31 = addrspacecast ptr addrspace(271) %18 to ptr
    #dbg_value(i32 0, !359, !DIExpression(), !414)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1312
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 720
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 3760
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 3764
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1492
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1480
  %38 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %39 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %40 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %42 = getelementptr inbounds nuw i8, ptr %6, i64 20
  %43 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %44 = getelementptr inbounds nuw i8, ptr %6, i64 28
  %45 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 36
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 40
  %48 = getelementptr inbounds nuw i8, ptr %6, i64 44
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1392
  %50 = addrspacecast ptr addrspace(271) %49 to ptr
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1476
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1344
  %53 = addrspacecast ptr addrspace(271) %52 to ptr
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 800
  %55 = uitofp nneg i32 %30 to float
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1328
  %57 = addrspacecast ptr addrspace(271) %56 to ptr
  %58 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %59 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %60 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 52
  %62 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %63 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %64 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1472
  br label %66, !dbg !444

66:                                               ; preds = %29, %315
  %67 = phi i32 [ 0, %29 ], [ %316, %315 ]
    #dbg_value(i32 %67, !359, !DIExpression(), !414)
  %68 = call ptr @EftRingShot_AllocShot(ptr noundef %31) #8, !dbg !445
  %69 = addrspacecast ptr %68 to ptr addrspace(271), !dbg !446
    #dbg_value(ptr addrspace(271) %69, !365, !DIExpression(), !447)
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !448
  br i1 %70, label %315, label %71, !dbg !449

71:                                               ; preds = %66
  %72 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !450
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 40, !dbg !451
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !451
    #dbg_value(float poison, !360, !DIExpression(), !414)
  %75 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !452
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !453
  %77 = load i32, ptr addrspace(271) %34, align 4, !dbg !454
  %78 = load i32, ptr addrspace(271) %35, align 4, !dbg !455
  %79 = load float, ptr addrspace(271) %36, align 4, !dbg !456
  %80 = load float, ptr addrspace(271) %37, align 4, !dbg !457
  store ptr addrspace(271) %20, ptr %6, align 4, !dbg !458, !DIAssignID !459
  store ptr addrspace(271) %75, ptr %38, align 4, !dbg !458, !DIAssignID !460
  store ptr addrspace(271) %33, ptr %39, align 4, !dbg !458, !DIAssignID !461
  store ptr addrspace(271) %69, ptr %40, align 4, !dbg !458, !DIAssignID !462
  store ptr addrspace(271) %76, ptr %41, align 4, !dbg !458, !DIAssignID !463
  store i32 %77, ptr %42, align 4, !dbg !458, !DIAssignID !464
  store i32 %78, ptr %43, align 4, !dbg !458, !DIAssignID !465
  store i32 %2, ptr %44, align 4, !dbg !458, !DIAssignID !466
  store i32 %3, ptr %45, align 4, !dbg !458, !DIAssignID !467
  store float 0.000000e+00, ptr %46, align 4, !dbg !458, !DIAssignID !468
  store float %79, ptr %47, align 4, !dbg !458, !DIAssignID !469
  store float %80, ptr %48, align 4, !dbg !458, !DIAssignID !470
    #dbg_assign(ptr addrspace(271) %20, !337, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !459, ptr %6, !DIExpression(), !414)
    #dbg_assign(ptr addrspace(271) %75, !337, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !460, ptr %38, !DIExpression(), !414)
    #dbg_assign(ptr addrspace(271) %33, !337, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !461, ptr %39, !DIExpression(), !414)
    #dbg_assign(ptr addrspace(271) %69, !337, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !462, ptr %40, !DIExpression(), !414)
    #dbg_assign(ptr addrspace(271) %76, !337, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !463, ptr %41, !DIExpression(), !414)
    #dbg_assign(i32 %77, !337, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !464, ptr %42, !DIExpression(), !414)
    #dbg_assign(i32 %78, !337, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !465, ptr %43, !DIExpression(), !414)
    #dbg_assign(i32 %2, !337, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !466, ptr %44, !DIExpression(), !414)
    #dbg_assign(i32 %3, !337, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !467, ptr %45, !DIExpression(), !414)
    #dbg_assign(float 0.000000e+00, !337, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !468, ptr %46, !DIExpression(), !414)
    #dbg_assign(float %79, !337, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !469, ptr %47, !DIExpression(), !414)
    #dbg_assign(float %80, !337, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !470, ptr %48, !DIExpression(), !414)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 84, !dbg !471
  store i32 %77, ptr addrspace(271) %81, align 4, !dbg !472
  %82 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !473
  call void @Vec4_Copy(ptr noundef %82, ptr noundef %50) #6, !dbg !474
  %83 = load i32, ptr addrspace(271) %51, align 4, !dbg !475
  switch i32 %83, label %99 [
    i32 0, label %84
    i32 1, label %84
    i32 2, label %88
  ], !dbg !476

84:                                               ; preds = %71, %71
  %85 = load i32, ptr addrspace(271) %54, align 4, !dbg !477
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %85, ptr noundef %68) #6, !dbg !479
  %86 = load i32, ptr addrspace(271) %34, align 4, !dbg !480
  %87 = icmp eq i32 %86, 0, !dbg !482
  br i1 %87, label %93, label %97, !dbg !483

88:                                               ; preds = %71
  %89 = sitofp i32 %74 to float, !dbg !484
  %90 = fdiv float %89, 3.000000e+01, !dbg !485
    #dbg_value(float %90, !360, !DIExpression(), !414)
  store float %90, ptr %46, align 4, !dbg !486, !DIAssignID !487
    #dbg_assign(float %90, !337, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !487, ptr %46, !DIExpression(), !414)
  call void @Vec4_Copy(ptr noundef %68, ptr noundef %53) #6, !dbg !488
  %91 = add nuw nsw i32 %67, 1, !dbg !489
  %92 = icmp samesign ult i32 %91, %30, !dbg !491
  br i1 %92, label %97, label %93, !dbg !492

93:                                               ; preds = %88, %84
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 80, !dbg !493
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !493
  %96 = or i32 %95, 4, !dbg !493
  store i32 %96, ptr addrspace(271) %94, align 4, !dbg !493
  br label %97, !dbg !494

97:                                               ; preds = %93, %84, %88
  %98 = load i32, ptr addrspace(271) %51, align 4, !dbg !494
  br label %99, !dbg !494

99:                                               ; preds = %97, %71
  %100 = phi i32 [ %98, %97 ], [ %83, %71 ], !dbg !494
  switch i32 %100, label %289 [
    i32 0, label %101
    i32 1, label %180
    i32 2, label %263
  ], !dbg !495

101:                                              ; preds = %99
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !496
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #7, !dbg !497
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #7, !dbg !498
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #7, !dbg !499
    #dbg_value(float 0x3FE6666660000000, !360, !DIExpression(), !414)
    #dbg_value(float 1.000000e+00, !361, !DIExpression(), !414)
  %102 = load i32, ptr addrspace(271) %20, align 4, !dbg !500
  %103 = call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %102) #6, !dbg !501
    #dbg_value(i32 %103, !383, !DIExpression(), !416)
  %104 = load i32, ptr addrspace(271) %35, align 4, !dbg !502
  %105 = sdiv i32 %104, 2, !dbg !503
    #dbg_value(i32 %105, !384, !DIExpression(), !416)
    #dbg_value(float 1.000000e+00, !364, !DIExpression(), !414)
  %106 = sitofp i32 %105 to float, !dbg !504
  %107 = fmul float %106, 0x3FD9999980000000, !dbg !505
  %108 = fptosi float %107 to i32, !dbg !506
    #dbg_value(i32 %108, !385, !DIExpression(), !416)
  %109 = call i32 @llvm.smax.i32(i32 %108, i32 1), !dbg !507
    #dbg_value(i32 %109, !385, !DIExpression(), !416)
  call void @BtlCharApi_GetNodePos(i32 noundef %103, i32 noundef 17, ptr noundef nonnull %7) #6, !dbg !509
  %110 = call float @BtlScene_GetCharScale(i32 noundef %103) #6, !dbg !510
    #dbg_value(float %110, !362, !DIExpression(), !414)
  %111 = sub nsw i32 %105, %109, !dbg !511
    #dbg_value(i32 %111, !386, !DIExpression(), !416)
  %112 = fcmp olt float %110, 0x3FE6666660000000, !dbg !512
  %113 = select i1 %112, float 0x3FE6666660000000, float %110, !dbg !514
    #dbg_value(float %113, !362, !DIExpression(), !414)
  call void @Vec4_Set(ptr noundef nonnull %8, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 1.000000e+00) #6, !dbg !515
  call void @Mtx_StoreIdentity(ptr noundef nonnull %10) #6, !dbg !516
  %114 = load i32, ptr addrspace(271) %34, align 4, !dbg !517
  %115 = icmp slt i32 %114, %105, !dbg !519
  br i1 %115, label %116, label %127, !dbg !520

116:                                              ; preds = %101
  %117 = icmp slt i32 %114, %109, !dbg !521
  br i1 %117, label %118, label %122, !dbg !524

118:                                              ; preds = %116
    #dbg_value(float 2.000000e+00, !361, !DIExpression(), !414)
    #dbg_value(float 5.000000e-01, !364, !DIExpression(), !414)
  %119 = sitofp i32 %114 to float, !dbg !525
  %120 = uitofp nneg i32 %109 to float, !dbg !527
  %121 = fdiv float %119, %120, !dbg !528
    #dbg_value(float poison, !360, !DIExpression(), !414)
  br label %142, !dbg !529

122:                                              ; preds = %116
    #dbg_value(float 0x3FE6666660000000, !361, !DIExpression(), !414)
  %123 = sub nsw i32 %114, %109, !dbg !530
  %124 = sitofp i32 %123 to float, !dbg !532
  %125 = sitofp i32 %111 to float, !dbg !533
  %126 = fdiv float %124, %125, !dbg !534
    #dbg_value(float poison, !360, !DIExpression(), !414)
  br label %142

127:                                              ; preds = %101
  %128 = sub nsw i32 %114, %105, !dbg !535
  %129 = icmp slt i32 %128, %109, !dbg !538
  br i1 %129, label %130, label %135, !dbg !539

130:                                              ; preds = %127
    #dbg_value(float -2.000000e+00, !361, !DIExpression(), !414)
    #dbg_value(float 5.000000e-01, !364, !DIExpression(), !414)
  %131 = add nsw i32 %128, 1, !dbg !540
  %132 = sitofp i32 %131 to float, !dbg !542
  %133 = uitofp nneg i32 %109 to float, !dbg !543
  %134 = fdiv float %132, %133, !dbg !544
    #dbg_value(float poison, !360, !DIExpression(), !414)
  br label %142, !dbg !545

135:                                              ; preds = %127
    #dbg_value(float 0xBFE6666660000000, !361, !DIExpression(), !414)
  %136 = add i32 %105, %109, !dbg !546
  %137 = sub i32 %114, %136, !dbg !548
  %138 = add i32 %137, 1, !dbg !548
  %139 = sitofp i32 %138 to float, !dbg !549
  %140 = sitofp i32 %111 to float, !dbg !550
  %141 = fdiv float %139, %140, !dbg !551
    #dbg_value(float poison, !360, !DIExpression(), !414)
  br label %142

142:                                              ; preds = %130, %135, %118, %122
  %143 = phi float [ 5.000000e-01, %118 ], [ 1.000000e+00, %122 ], [ 5.000000e-01, %130 ], [ 1.000000e+00, %135 ], !dbg !416
  %144 = phi float [ 2.000000e+00, %118 ], [ 0x3FE6666660000000, %122 ], [ -2.000000e+00, %130 ], [ 0xBFE6666660000000, %135 ], !dbg !552
  %145 = phi float [ %121, %118 ], [ %126, %122 ], [ %134, %130 ], [ %141, %135 ]
  %146 = fmul float %145, 0x401921FB40000000, !dbg !552
    #dbg_value(float %146, !360, !DIExpression(), !414)
    #dbg_value(float %144, !361, !DIExpression(), !414)
    #dbg_value(float %143, !364, !DIExpression(), !414)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 48, !dbg !553
    #dbg_value(ptr addrspace(271) %147, !387, !DIExpression(), !416)
  %148 = call float @EftMath_WrapAngle(float noundef %146) #6, !dbg !554
    #dbg_value(float %148, !389, !DIExpression(), !555)
    #dbg_value(ptr %10, !391, !DIExpression(), !555)
    #dbg_value(ptr %10, !393, !DIExpression(), !555)
  call void @Mtx_RotateY(ptr noundef nonnull %10, ptr noundef nonnull %10, float noundef %148) #6, !dbg !556
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %10, ptr noundef nonnull %8) #6, !dbg !557
    #dbg_value(float 1.000000e+01, !363, !DIExpression(), !414)
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 64, !dbg !558
    #dbg_value(ptr addrspace(271) %149, !388, !DIExpression(), !416)
  call void @Vec3_Sub(ptr noundef nonnull %9, ptr noundef nonnull %7, ptr noundef %57) #6, !dbg !559
  %150 = load float, ptr %9, align 4, !dbg !560
  %151 = load float, ptr %62, align 4, !dbg !561
  %152 = call float @Port_atan2f(float noundef %150, float noundef %151) #6, !dbg !562
    #dbg_value(float %152, !360, !DIExpression(), !414)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %10) #6, !dbg !563
  call void @Mtx_RotateY(ptr noundef nonnull %10, ptr noundef nonnull %10, float noundef %152) #6, !dbg !564
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %10, ptr noundef nonnull %8) #6, !dbg !565
  %153 = fmul float %113, 7.000000e+01, !dbg !566
  %154 = fmul float %153, %143, !dbg !567
  %155 = load float, ptr %8, align 4, !dbg !568
  %156 = fmul float %154, %155, !dbg !569
  store float %156, ptr %8, align 4, !dbg !570, !DIAssignID !571
    #dbg_assign(float %156, !373, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !571, ptr %8, !DIExpression(), !416)
  %157 = fmul float %113, 3.500000e+01, !dbg !572
  %158 = fmul float %157, %144, !dbg !573
  %159 = load float, ptr %63, align 4, !dbg !574
  %160 = fsub float %159, %158, !dbg !575
  store float %160, ptr %63, align 4, !dbg !576, !DIAssignID !577
    #dbg_assign(float %160, !373, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !577, ptr %63, !DIExpression(), !416)
  %161 = load float, ptr %64, align 4, !dbg !578
  %162 = fmul float %154, %161, !dbg !579
  store float %162, ptr %64, align 4, !dbg !580, !DIAssignID !581
    #dbg_assign(float %162, !373, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !581, ptr %64, !DIExpression(), !416)
  %163 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !582
  call void @Vec3_Add(ptr noundef %163, ptr noundef nonnull %7, ptr noundef nonnull %8) #6, !dbg !583
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef %163) #6, !dbg !584
  %164 = call float @BtlScene_RandF() #6, !dbg !585
  %165 = fmul float %164, 0x400921FB40000000, !dbg !586
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 88, !dbg !587
  store float %165, ptr addrspace(271) %166, align 4, !dbg !588
  %167 = call float @Port_sinf(float noundef %165) #6, !dbg !589
  %168 = fmul float %167, 1.000000e+01, !dbg !590
  %169 = load float, ptr %63, align 4, !dbg !591
  %170 = fadd float %169, %168, !dbg !592
  store float %170, ptr %63, align 4, !dbg !593, !DIAssignID !594
    #dbg_assign(float %170, !373, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !594, ptr %63, !DIExpression(), !416)
  %171 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !595
  call void @Vec3_Sub(ptr noundef %171, ptr noundef nonnull %8, ptr noundef %57) #6, !dbg !596
  %172 = call float @Vec3_Dot(ptr noundef %171, ptr noundef %171) #6, !dbg !597
  %173 = call float @Port_sqrtf(float noundef %172) #6, !dbg !598
  %174 = load float, ptr addrspace(271) %61, align 4, !dbg !599
  %175 = fdiv float %173, %174, !dbg !600
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 96, !dbg !601
  %177 = fcmp olt float %175, 1.000000e+01, !dbg !602
  %178 = select i1 %177, float 1.000000e+01, float %175, !dbg !604
  store float %178, ptr addrspace(271) %176, align 4, !dbg !416
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 92, !dbg !605
  store float 0.000000e+00, ptr addrspace(271) %179, align 4, !dbg !606
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #7, !dbg !607
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #7, !dbg !607
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #7, !dbg !607
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !607
  br label %289

180:                                              ; preds = %99
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #7, !dbg !608
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #7, !dbg !609
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #7, !dbg !610
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #7, !dbg !611
  %181 = load i32, ptr addrspace(271) %35, align 4, !dbg !612
  %182 = sdiv i32 %181, 2, !dbg !613
    #dbg_value(i32 %182, !399, !DIExpression(), !421)
    #dbg_value(float 1.000000e+00, !361, !DIExpression(), !414)
    #dbg_value(float 1.000000e+00, !363, !DIExpression(), !414)
  %183 = sitofp i32 %182 to float, !dbg !614
  %184 = fmul float %183, 0x3FD9999980000000, !dbg !615
  %185 = fptosi float %184 to i32, !dbg !616
    #dbg_value(i32 %185, !400, !DIExpression(), !421)
  %186 = call i32 @llvm.smax.i32(i32 %185, i32 1), !dbg !617
    #dbg_value(i32 %186, !400, !DIExpression(), !421)
  %187 = load i32, ptr addrspace(271) %20, align 4, !dbg !619
  call void @BtlCharApi_GetNodePos(i32 noundef %187, i32 noundef 17, ptr noundef nonnull %12) #6, !dbg !620
  %188 = sub nsw i32 %182, %186, !dbg !621
    #dbg_value(i32 %188, !401, !DIExpression(), !421)
  %189 = load i32, ptr addrspace(271) %20, align 4, !dbg !622
  %190 = call float @BtlScene_GetCharScale(i32 noundef %189) #6, !dbg !623
    #dbg_value(float %190, !362, !DIExpression(), !414)
  %191 = fcmp olt float %190, 0x3FE6666660000000, !dbg !624
  %192 = select i1 %191, float 0x3FE6666660000000, float %190, !dbg !626
    #dbg_value(float %192, !362, !DIExpression(), !414)
  call void @Vec4_Set(ptr noundef nonnull %13, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 1.000000e+00) #6, !dbg !627
  call void @Mtx_StoreIdentity(ptr noundef nonnull %11) #6, !dbg !628
  %193 = load i32, ptr addrspace(271) %34, align 4, !dbg !629
  %194 = icmp slt i32 %193, %182, !dbg !631
  br i1 %194, label %195, label %208, !dbg !632

195:                                              ; preds = %180
  %196 = icmp slt i32 %193, %186, !dbg !633
  br i1 %196, label %197, label %203, !dbg !636

197:                                              ; preds = %195
    #dbg_value(float 2.000000e+00, !361, !DIExpression(), !414)
    #dbg_value(float 0.000000e+00, !363, !DIExpression(), !414)
  %198 = sitofp i32 %193 to float, !dbg !637
  %199 = uitofp nneg i32 %186 to float, !dbg !639
  %200 = fdiv float %198, %199, !dbg !640
    #dbg_value(float poison, !360, !DIExpression(), !414)
  %201 = icmp sgt i32 %185, 1, !dbg !641
  %202 = select i1 %201, float 5.000000e-01, float 0.000000e+00, !dbg !643
  br label %225, !dbg !643

203:                                              ; preds = %195
  %204 = sub nsw i32 %193, %186, !dbg !644
  %205 = sitofp i32 %204 to float, !dbg !646
  %206 = sitofp i32 %188 to float, !dbg !647
  %207 = fdiv float %205, %206, !dbg !648
    #dbg_value(float poison, !360, !DIExpression(), !414)
  br label %225

208:                                              ; preds = %180
  %209 = sub nsw i32 %193, %182, !dbg !649
  %210 = icmp slt i32 %209, %186, !dbg !652
  br i1 %210, label %211, label %218, !dbg !653

211:                                              ; preds = %208
    #dbg_value(float -2.000000e+00, !361, !DIExpression(), !414)
    #dbg_value(float 0.000000e+00, !363, !DIExpression(), !414)
  %212 = add nsw i32 %209, 1, !dbg !654
  %213 = sitofp i32 %212 to float, !dbg !656
  %214 = uitofp nneg i32 %186 to float, !dbg !657
  %215 = fdiv float %213, %214, !dbg !658
    #dbg_value(float poison, !360, !DIExpression(), !414)
  %216 = icmp sgt i32 %185, 1, !dbg !659
  %217 = select i1 %216, float 5.000000e-01, float 0.000000e+00, !dbg !661
  br label %225, !dbg !661

218:                                              ; preds = %208
    #dbg_value(float -1.000000e+00, !361, !DIExpression(), !414)
  %219 = add i32 %182, %186, !dbg !662
  %220 = sub i32 %193, %219, !dbg !664
  %221 = add i32 %220, 1, !dbg !664
  %222 = sitofp i32 %221 to float, !dbg !665
  %223 = sitofp i32 %188 to float, !dbg !666
  %224 = fdiv float %222, %223, !dbg !667
    #dbg_value(float poison, !360, !DIExpression(), !414)
  br label %225

225:                                              ; preds = %211, %197, %218, %203
  %226 = phi float [ 1.000000e+00, %218 ], [ %217, %211 ], [ 1.000000e+00, %203 ], [ %202, %197 ], !dbg !421
  %227 = phi float [ -1.000000e+00, %218 ], [ -2.000000e+00, %211 ], [ 1.000000e+00, %203 ], [ 2.000000e+00, %197 ], !dbg !421
  %228 = phi float [ %224, %218 ], [ %215, %211 ], [ %207, %203 ], [ %200, %197 ]
  %229 = fmul float %228, 0x401921FB40000000, !dbg !668
    #dbg_value(float %229, !360, !DIExpression(), !414)
    #dbg_value(float %227, !361, !DIExpression(), !414)
    #dbg_value(float %226, !363, !DIExpression(), !414)
  %230 = call float @EftMath_WrapAngle(float noundef %229) #6, !dbg !669
    #dbg_value(float %230, !402, !DIExpression(), !670)
    #dbg_value(ptr %11, !404, !DIExpression(), !670)
    #dbg_value(ptr %11, !405, !DIExpression(), !670)
  call void @Mtx_RotateY(ptr noundef nonnull %11, ptr noundef nonnull %11, float noundef %230) #6, !dbg !671
  call void @Mtx_MulVec4(ptr noundef nonnull %13, ptr noundef nonnull %11, ptr noundef nonnull %13) #6, !dbg !672
  call void @Vec3_Sub(ptr noundef nonnull %14, ptr noundef nonnull %12, ptr noundef %57) #6, !dbg !673
  %231 = load float, ptr %14, align 4, !dbg !674
  %232 = load float, ptr %58, align 4, !dbg !675
  %233 = call float @Port_atan2f(float noundef %231, float noundef %232) #6, !dbg !676
    #dbg_value(float %233, !360, !DIExpression(), !414)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %11) #6, !dbg !677
  call void @Mtx_RotateY(ptr noundef nonnull %11, ptr noundef nonnull %11, float noundef %233) #6, !dbg !678
  call void @Mtx_MulVec4(ptr noundef nonnull %13, ptr noundef nonnull %11, ptr noundef nonnull %13) #6, !dbg !679
  %234 = fmul float %192, 3.000000e+01, !dbg !680
  %235 = fmul float %234, %226, !dbg !681
  %236 = load float, ptr %13, align 4, !dbg !682
  %237 = fmul float %235, %236, !dbg !683
  store float %237, ptr %13, align 4, !dbg !684, !DIAssignID !685
    #dbg_assign(float %237, !397, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !685, ptr %13, !DIExpression(), !421)
  %238 = fmul float %192, 1.500000e+01, !dbg !686
  %239 = fmul float %238, %227, !dbg !687
  %240 = load float, ptr %59, align 4, !dbg !688
  %241 = fsub float %240, %239, !dbg !689
  store float %241, ptr %59, align 4, !dbg !690, !DIAssignID !691
    #dbg_assign(float %241, !397, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !691, ptr %59, !DIExpression(), !421)
  %242 = load float, ptr %60, align 4, !dbg !692
  %243 = fmul float %235, %242, !dbg !693
  store float %243, ptr %60, align 4, !dbg !694, !DIAssignID !695
    #dbg_assign(float %243, !397, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !695, ptr %60, !DIExpression(), !421)
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 48, !dbg !696
  %245 = addrspacecast ptr addrspace(271) %244 to ptr, !dbg !697
  call void @Vec3_Add(ptr noundef %245, ptr noundef nonnull %12, ptr noundef nonnull %13) #6, !dbg !698
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef %245) #6, !dbg !699
  %246 = call float @BtlScene_RandF() #6, !dbg !700
  %247 = fmul float %246, 0x400921FB40000000, !dbg !701
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 88, !dbg !702
  store float %247, ptr addrspace(271) %248, align 4, !dbg !703
  %249 = call float @Port_sinf(float noundef %247) #6, !dbg !704
  %250 = fmul float %249, 1.000000e+01, !dbg !705
  %251 = load float, ptr %59, align 4, !dbg !706
  %252 = fadd float %251, %250, !dbg !707
  store float %252, ptr %59, align 4, !dbg !708, !DIAssignID !709
    #dbg_assign(float %252, !397, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !709, ptr %59, !DIExpression(), !421)
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 64, !dbg !710
  %254 = addrspacecast ptr addrspace(271) %253 to ptr, !dbg !711
  call void @Vec3_Sub(ptr noundef %254, ptr noundef nonnull %13, ptr noundef %57) #6, !dbg !712
  %255 = call float @Vec3_Dot(ptr noundef %254, ptr noundef %254) #6, !dbg !713
  %256 = call float @Port_sqrtf(float noundef %255) #6, !dbg !714
  %257 = load float, ptr addrspace(271) %61, align 4, !dbg !715
  %258 = fdiv float %256, %257, !dbg !716
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 96, !dbg !717
  %260 = fcmp olt float %258, 1.000000e+00, !dbg !718
  %261 = select i1 %260, float 1.000000e+00, float %258, !dbg !720
  store float %261, ptr addrspace(271) %259, align 4, !dbg !421
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 92, !dbg !721
  store float 0.000000e+00, ptr addrspace(271) %262, align 4, !dbg !722
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #7, !dbg !723
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #7, !dbg !723
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #7, !dbg !723
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #7, !dbg !723
  br label %289

263:                                              ; preds = %99
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #7, !dbg !724
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #7, !dbg !725
  %264 = call float @BtlScene_RandF() #6, !dbg !726
    #dbg_value(float poison, !361, !DIExpression(), !414)
    #dbg_value(ptr addrspace(271) %76, !410, !DIExpression(), !727)
  %265 = load i32, ptr addrspace(271) %20, align 4, !dbg !728
  %266 = call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %265) #6, !dbg !729
    #dbg_value(i32 %266, !412, !DIExpression(), !727)
  call void @BtlCharApi_GetNodePos(i32 noundef %266, i32 noundef 17, ptr noundef %82) #6, !dbg !730
  call void @Vec3_Sub(ptr noundef %82, ptr noundef %82, ptr noundef %68) #6, !dbg !731
  call void @Vec3_Normalize(ptr noundef %82, ptr noundef %82) #6, !dbg !732
  %267 = add nuw nsw i32 %67, 1, !dbg !733
  %268 = icmp samesign uge i32 %267, %30, !dbg !735
    #dbg_value(i32 3, !409, !DIExpression(), !426)
  %269 = urem i32 %67, 3
  %270 = icmp eq i32 %269, 0
  %271 = or i1 %268, %270, !dbg !736
  br i1 %271, label %288, label %272, !dbg !736

272:                                              ; preds = %263
  %273 = fmul float %264, 0x3FD6666660000000, !dbg !737
  %274 = fadd float %273, 0x3FC3333320000000, !dbg !738
    #dbg_value(float %274, !361, !DIExpression(), !414)
  %275 = uitofp nneg i32 %67 to float, !dbg !739
  %276 = fdiv float %275, %55, !dbg !743
  %277 = fmul float %276, 0x401921FB40000000, !dbg !744
  %278 = call float @EftMath_WrapAngle(float noundef %277) #6, !dbg !745
    #dbg_value(float %278, !360, !DIExpression(), !414)
  %279 = fsub float 1.000000e+00, %274, !dbg !746
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef 0.000000e+00, float noundef %274, float noundef %279, float noundef 1.000000e+00) #6, !dbg !747
  call void @Mtx_StoreIdentity(ptr noundef nonnull %15) #6, !dbg !748
  call void @Mtx_RotateZ(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef %278) #6, !dbg !749
  call void @Mtx_MulVec4(ptr noundef nonnull %16, ptr noundef nonnull %15, ptr noundef nonnull %16) #6, !dbg !750
  call void @Vec3_Clamp(ptr noundef %82, ptr noundef %82, float noundef -1.000000e+00, float noundef 1.000000e+00) #6, !dbg !751
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 20, !dbg !752
  %281 = load float, ptr addrspace(271) %280, align 4, !dbg !752
  %282 = fneg float %281, !dbg !753
  %283 = call float @Port_asinf(float noundef %282) #6, !dbg !754
    #dbg_value(float %283, !360, !DIExpression(), !414)
  %284 = load float, ptr addrspace(271) %76, align 4, !dbg !755
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 24, !dbg !756
  %286 = load float, ptr addrspace(271) %285, align 4, !dbg !756
  %287 = call float @Port_atan2f(float noundef %284, float noundef %286) #6, !dbg !757
    #dbg_value(float %287, !361, !DIExpression(), !414)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %15) #6, !dbg !758
  call void @Mtx_RotateX(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef %283) #6, !dbg !759
  call void @Mtx_RotateY(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef %287) #6, !dbg !760
  call void @Mtx_MulVec4(ptr noundef %82, ptr noundef nonnull %15, ptr noundef nonnull %16) #6, !dbg !761
  call void @Vec3_Normalize(ptr noundef %82, ptr noundef %82) #6, !dbg !762
  br label %288, !dbg !763

288:                                              ; preds = %272, %263
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #7, !dbg !764
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #7, !dbg !764
  br label %289

289:                                              ; preds = %99, %288, %225, %142
  %290 = call ptr @EftBlastObj_Create(ptr noundef nonnull %6) #6, !dbg !765
  %291 = addrspacecast ptr %290 to ptr addrspace(271), !dbg !766
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 100, !dbg !767
  store ptr addrspace(271) %291, ptr addrspace(271) %292, align 4, !dbg !768
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 80, !dbg !769
  %294 = load i32, ptr addrspace(271) %293, align 4, !dbg !770
  %295 = or i32 %294, 1, !dbg !771
  store i32 %295, ptr addrspace(271) %293, align 4, !dbg !772
  %296 = load i32, ptr addrspace(271) %51, align 4, !dbg !773
  switch i32 %296, label %303 [
    i32 0, label %297
    i32 1, label %297
    i32 2, label %298
  ], !dbg !774

297:                                              ; preds = %289, %289
  call void @EftBlastObj_SetHeld(ptr noundef %290, i32 noundef 1) #6, !dbg !775
  br label %303, !dbg !777

298:                                              ; preds = %289
  %299 = uitofp nneg i32 %67 to float, !dbg !778
  %300 = fmul float %299, 3.000000e+00, !dbg !779
  call void @EftBlastObj_SetDelay(ptr noundef %290, float noundef %300) #6, !dbg !780
  %301 = load ptr addrspace(271), ptr addrspace(271) %292, align 4, !dbg !781
  %302 = addrspacecast ptr addrspace(271) %301 to ptr, !dbg !782
  call void @EftBlastObj_SetPrevPos(ptr noundef %302, ptr noundef %68) #6, !dbg !783
  br label %303, !dbg !784

303:                                              ; preds = %289, %298, %297
  %304 = load i32, ptr addrspace(271) %293, align 4, !dbg !785
  %305 = and i32 %304, 4, !dbg !787
  %306 = icmp eq i32 %305, 0, !dbg !788
  br i1 %306, label %310, label %307, !dbg !789

307:                                              ; preds = %303
  %308 = load ptr addrspace(271), ptr addrspace(271) %292, align 4, !dbg !790
  %309 = addrspacecast ptr addrspace(271) %308 to ptr, !dbg !792
  call void @EftBlastObj_MarkLast(ptr noundef %309) #6, !dbg !793
  br label %310, !dbg !794

310:                                              ; preds = %307, %303
  %311 = load i32, ptr addrspace(271) %65, align 4, !dbg !795
  %312 = or i32 %311, 256, !dbg !796
  store i32 %312, ptr addrspace(271) %65, align 4, !dbg !797
  %313 = load i32, ptr addrspace(271) %34, align 4, !dbg !798
  %314 = add nsw i32 %313, 1, !dbg !799
  store i32 %314, ptr addrspace(271) %34, align 4, !dbg !800
  br label %315, !dbg !801

315:                                              ; preds = %310, %66
  %316 = add nuw nsw i32 %67, 1, !dbg !802
    #dbg_value(i32 %316, !359, !DIExpression(), !414)
  %317 = icmp eq i32 %316, %30, !dbg !803
  br i1 %317, label %318, label %66, !dbg !804, !llvm.loop !805

318:                                              ; preds = %315
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !808
  ret void, !dbg !809
}

; Function Attrs: noimplicitfloat
declare !dbg !810 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !814 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !817 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !820 dso_local float @BtlScene_GetCharScale(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !823 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !826 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !829 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !832 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !835 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !838 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !841 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !844 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !845 dso_local float @BtlScene_RandF() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !848 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !851 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !852 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !855 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !856 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !857 dso_local void @Vec3_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !860 dso_local float @Port_asinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !861 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !862 dso_local ptr @EftBlastObj_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !866 dso_local void @EftBlastObj_SetHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !869 dso_local void @EftBlastObj_SetDelay(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !872 dso_local void @EftBlastObj_SetPrevPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !875 dso_local void @EftBlastObj_MarkLast(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_BobShot(ptr noundef %0) local_unnamed_addr #0 !dbg !878 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !884
    #dbg_assign(i1 poison, !883, !DIExpression(), !884, ptr %2, !DIExpression(), !885)
    #dbg_value(ptr %0, !882, !DIExpression(), !885)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !886
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !887
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !888
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !889
  %5 = load float, ptr %4, align 4, !dbg !889
  %6 = call float @Port_sinf(float noundef %5) #6, !dbg !890
  %7 = fmul float %6, 1.000000e+01, !dbg !891
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !892
  %9 = load float, ptr %8, align 4, !dbg !893
  %10 = fadd float %9, %7, !dbg !894
  store float %10, ptr %8, align 4, !dbg !895, !DIAssignID !896
    #dbg_assign(float %10, !883, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !896, ptr %8, !DIExpression(), !885)
  %11 = load float, ptr %4, align 4, !dbg !897
  %12 = fadd float %11, 0x3FC8209F20000000, !dbg !898
  %13 = fcmp ult float %12, 0x400921FB40000000, !dbg !899
  %14 = fadd float %12, 0xC01921FB40000000, !dbg !901
  %15 = select i1 %13, float %12, float %14, !dbg !901
  store float %15, ptr %4, align 4, !dbg !885
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !902
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !902
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !903
  call void @EftBlastObj_SetTarget(ptr noundef %18, i32 noundef 1, ptr noundef nonnull %2) #6, !dbg !904
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !905
  ret void, !dbg !906
}

; Function Attrs: noimplicitfloat
declare !dbg !907 dso_local void @EftBlastObj_SetTarget(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_UpdateRing(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !910 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !946
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !947
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !948
    #dbg_assign(i1 poison, !925, !DIExpression(), !948, ptr %5, !DIExpression(), !949)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !950
    #dbg_assign(i1 poison, !926, !DIExpression(), !950, ptr %6, !DIExpression(), !949)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !951
    #dbg_assign(i1 poison, !927, !DIExpression(), !951, ptr %7, !DIExpression(), !949)
    #dbg_value(i32 %0, !914, !DIExpression(), !949)
    #dbg_value(ptr %1, !915, !DIExpression(), !949)
    #dbg_value(i32 -1, !916, !DIExpression(), !949)
    #dbg_value(i32 0, !917, !DIExpression(), !949)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !952
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !953
    #dbg_value(ptr addrspace(271) %9, !918, !DIExpression(), !949)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !954
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !955
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !956
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1316, !dbg !957
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !958
    #dbg_value(ptr addrspace(271) %11, !919, !DIExpression(), !949)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1472, !dbg !959
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !960
    #dbg_value(i32 %13, !924, !DIExpression(), !949)
  %14 = and i32 %13, 1024, !dbg !961
  %15 = icmp eq i32 %14, 0, !dbg !962
  br i1 %15, label %16, label %135, !dbg !963

16:                                               ; preds = %2
    #dbg_value(i32 1, !920, !DIExpression(), !949)
    #dbg_value(i32 0, !921, !DIExpression(), !949)
  %17 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 4) #6, !dbg !964
  %18 = icmp eq i32 %17, 0, !dbg !966
    #dbg_value(i32 poison, !916, !DIExpression(), !949)
    #dbg_value(i32 poison, !917, !DIExpression(), !949)
    #dbg_value(i32 poison, !921, !DIExpression(), !949)
  br i1 %18, label %28, label %19, !dbg !967

19:                                               ; preds = %16
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1312, !dbg !969
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !969
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !972
  %23 = tail call i32 @EftEmit_GetPhaseMask(ptr noundef %22) #6, !dbg !973
  %24 = and i32 %23, 2, !dbg !974
  %25 = icmp eq i32 %24, 0, !dbg !974
  br i1 %25, label %28, label %26, !dbg !975

26:                                               ; preds = %19
  tail call void @EftRingShot_Fire(i32 noundef %0, ptr noundef nonnull %1, i32 noundef 1, i32 noundef 1, i32 noundef 1) #8, !dbg !976
  %27 = load i32, ptr addrspace(271) %11, align 4, !dbg !978
  tail call void @EftTechEvt_RequestRestart(i32 noundef %27) #6, !dbg !979
  br label %28, !dbg !980

28:                                               ; preds = %19, %26, %16
    #dbg_value(i32 0, !923, !DIExpression(), !949)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1520
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1328
  %32 = addrspacecast ptr addrspace(271) %31 to ptr
  br label %33, !dbg !981

33:                                               ; preds = %28, %89
  %34 = phi i32 [ 0, %28 ], [ %90, %89 ]
    #dbg_value(i32 %34, !923, !DIExpression(), !949)
  %35 = getelementptr inbounds nuw %struct.EftRingShotOne, ptr addrspace(271) %29, i32 %34, !dbg !982
    #dbg_value(ptr addrspace(271) %35, !922, !DIExpression(), !949)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 100, !dbg !983
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !983
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !984
  %39 = call i32 @EftBlastObj_IsAlive(ptr noundef %38) #6, !dbg !985
  %40 = icmp eq i32 %39, 0, !dbg !986
  br i1 %40, label %82, label %41, !dbg !987

41:                                               ; preds = %33
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 92, !dbg !988
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !988
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 96, !dbg !990
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !990
  %46 = fcmp ogt float %43, %45, !dbg !991
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 80
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !992
  br i1 %46, label %49, label %51, !dbg !993

49:                                               ; preds = %41
  %50 = or i32 %48, 2, !dbg !994
  store i32 %50, ptr addrspace(271) %47, align 4, !dbg !996
  br label %62, !dbg !997

51:                                               ; preds = %41
  %52 = and i32 %48, 2, !dbg !998
  %53 = icmp eq i32 %52, 0, !dbg !999
  br i1 %53, label %54, label %62, !dbg !997

54:                                               ; preds = %51
  %55 = fdiv float %43, %45, !dbg !1000
    #dbg_value(float %55, !928, !DIExpression(), !1001)
  %56 = fcmp ogt float %55, 1.000000e+00, !dbg !1002
  %57 = select i1 %56, float 1.000000e+00, float %55, !dbg !1004
    #dbg_value(float %57, !928, !DIExpression(), !1001)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 64, !dbg !1005
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1006
  call void @Vec3_ScaleAdd(ptr noundef nonnull %5, ptr noundef %59, ptr noundef %32, float noundef %57) #6, !dbg !1007
  %60 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !1008
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1009
  call void @EftBlastObj_SetTarget(ptr noundef %61, i32 noundef 1, ptr noundef nonnull %5) #6, !dbg !1010
  br label %79, !dbg !1011

62:                                               ; preds = %49, %51
  %63 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1012
    #dbg_assign(i1 poison, !883, !DIExpression(), !947, ptr %4, !DIExpression(), !1014)
    #dbg_value(ptr %63, !882, !DIExpression(), !1014)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !1016
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 48, !dbg !1017
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %64) #6, !dbg !1018
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 88, !dbg !1019
  %66 = load float, ptr %65, align 4, !dbg !1019
  %67 = call float @Port_sinf(float noundef %66) #6, !dbg !1020
  %68 = fmul float %67, 1.000000e+01, !dbg !1021
  %69 = load float, ptr %30, align 4, !dbg !1022
  %70 = fadd float %69, %68, !dbg !1023
  store float %70, ptr %30, align 4, !dbg !1024, !DIAssignID !1025
    #dbg_assign(float %70, !883, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1025, ptr %30, !DIExpression(), !1014)
  %71 = load float, ptr %65, align 4, !dbg !1026
  %72 = fadd float %71, 0x3FC8209F20000000, !dbg !1027
  %73 = fcmp ult float %72, 0x400921FB40000000, !dbg !1028
  %74 = fadd float %72, 0xC01921FB40000000, !dbg !1029
  %75 = select i1 %73, float %72, float %74, !dbg !1029
  store float %75, ptr %65, align 4, !dbg !1014
  %76 = getelementptr inbounds nuw i8, ptr %63, i64 100, !dbg !1030
  %77 = load ptr addrspace(271), ptr %76, align 4, !dbg !1030
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1031
  call void @EftBlastObj_SetTarget(ptr noundef %78, i32 noundef 1, ptr noundef nonnull %4) #6, !dbg !1032
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !1033
  br label %79

79:                                               ; preds = %62, %54
  %80 = load float, ptr addrspace(271) %42, align 4, !dbg !1034
  %81 = fadd float %80, 1.000000e+00, !dbg !1035
  store float %81, ptr addrspace(271) %42, align 4, !dbg !1036
  br label %89, !dbg !1037

82:                                               ; preds = %33
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 80, !dbg !1038
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1038
  %85 = and i32 %84, 1, !dbg !1040
  %86 = icmp eq i32 %85, 0, !dbg !1041
  br i1 %86, label %89, label %87, !dbg !1042

87:                                               ; preds = %82
  %88 = or i32 %84, 2, !dbg !1043
  store i32 %88, ptr addrspace(271) %83, align 4, !dbg !1045
  br label %89, !dbg !1046

89:                                               ; preds = %79, %87, %82
  %90 = add nuw nsw i32 %34, 1, !dbg !1047
    #dbg_value(i32 %90, !923, !DIExpression(), !949)
  %91 = icmp eq i32 %90, 20, !dbg !1048
  br i1 %91, label %92, label %33, !dbg !1049, !llvm.loop !1050

92:                                               ; preds = %89
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3760, !dbg !1053
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !1053
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3764, !dbg !1054
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1054
  %97 = icmp slt i32 %94, %96, !dbg !1055
  br i1 %97, label %201, label %98, !dbg !1056

98:                                               ; preds = %92, %119
  %99 = phi i32 [ %120, %119 ], [ 0, %92 ], !dbg !1057
  %100 = getelementptr inbounds nuw %struct.EftRingShotOne, ptr addrspace(271) %29, i32 %99, !dbg !1058
    #dbg_value(i32 %99, !923, !DIExpression(), !949)
    #dbg_value(ptr addrspace(271) %100, !922, !DIExpression(), !949)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 100, !dbg !1058
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !1058
  %103 = icmp eq ptr addrspace(271) %102, null, !dbg !1059
  br i1 %103, label %109, label %104, !dbg !1060

104:                                              ; preds = %98
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 80, !dbg !1061
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1061
  %107 = and i32 %106, 2, !dbg !1062
  %108 = icmp eq i32 %107, 0, !dbg !1063
  br i1 %108, label %201, label %109, !dbg !1064

109:                                              ; preds = %98, %104
    #dbg_value(i32 %99, !923, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !949)
    #dbg_value(i32 %99, !923, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !949)
    #dbg_value(!DIArgList(ptr addrspace(271) %29, i32 %99), !922, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_or, DW_OP_constu, 112, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !949)
  %110 = getelementptr inbounds nuw %struct.EftRingShotOne, ptr addrspace(271) %29, i32 %99, !dbg !1058
    #dbg_value(ptr addrspace(271) %110, !922, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !949)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 212, !dbg !1058
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !1058
  %113 = icmp eq ptr addrspace(271) %112, null, !dbg !1065
  br i1 %113, label %119, label %114, !dbg !1066

114:                                              ; preds = %109
    #dbg_value(ptr addrspace(271) %110, !922, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !949)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 192, !dbg !1061
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1061
  %117 = and i32 %116, 2, !dbg !1062
  %118 = icmp eq i32 %117, 0, !dbg !1063
  br i1 %118, label %201, label %119, !dbg !1067

119:                                              ; preds = %114, %109
    #dbg_value(i32 %99, !923, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !949)
  %120 = add nuw nsw i32 %99, 2, !dbg !1068
    #dbg_value(i32 %120, !923, !DIExpression(), !949)
    #dbg_value(!DIArgList(ptr addrspace(271) %29, i32 %120), !922, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 112, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !949)
  %121 = icmp eq i32 %120, 20, !dbg !1070
  br i1 %121, label %122, label %98, !dbg !1072, !llvm.loop !1073

122:                                              ; preds = %119, %130
  %123 = phi i32 [ %131, %130 ], [ 0, %119 ]
    #dbg_value(i32 %123, !923, !DIExpression(), !949)
  %124 = getelementptr inbounds nuw %struct.EftRingShotOne, ptr addrspace(271) %29, i32 %123, !dbg !1076
    #dbg_value(ptr addrspace(271) %124, !922, !DIExpression(), !949)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 100, !dbg !1081
  %126 = load ptr addrspace(271), ptr addrspace(271) %125, align 4, !dbg !1081
  %127 = icmp eq ptr addrspace(271) %126, null, !dbg !1083
  br i1 %127, label %130, label %128, !dbg !1084

128:                                              ; preds = %122
  %129 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !1085
  call void @EftBlastObj_SetHeld(ptr noundef %129, i32 noundef 0) #6, !dbg !1087
  br label %130, !dbg !1088

130:                                              ; preds = %122, %128
  %131 = add nuw nsw i32 %123, 1, !dbg !1089
    #dbg_value(i32 %131, !923, !DIExpression(), !949)
  %132 = icmp eq i32 %131, 20, !dbg !1090
  br i1 %132, label %133, label %122, !dbg !1091, !llvm.loop !1092

133:                                              ; preds = %130
  %134 = load i32, ptr addrspace(271) %11, align 4, !dbg !1095
  call void @EftShot_SetHeldFlagA8(i32 noundef %134) #6, !dbg !1096
  br label %197, !dbg !1097

135:                                              ; preds = %2
  %136 = and i32 %13, 512, !dbg !1098
  %137 = icmp eq i32 %136, 0, !dbg !1100
  br i1 %137, label %138, label %167, !dbg !1101

138:                                              ; preds = %135
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1520
    #dbg_value(i32 0, !923, !DIExpression(), !949)
  %140 = getelementptr inbounds nuw i8, ptr %3, i64 4
  br label %141, !dbg !1102

141:                                              ; preds = %138, %164
  %142 = phi i32 [ 0, %138 ], [ %165, %164 ]
    #dbg_value(i32 %142, !923, !DIExpression(), !949)
  %143 = getelementptr inbounds nuw %struct.EftRingShotOne, ptr addrspace(271) %139, i32 %142, !dbg !1104
    #dbg_value(ptr addrspace(271) %143, !922, !DIExpression(), !949)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 100, !dbg !1107
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !1107
  %146 = icmp eq ptr addrspace(271) %145, null, !dbg !1109
  br i1 %146, label %164, label %147, !dbg !1110

147:                                              ; preds = %141
  %148 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !1111
    #dbg_assign(i1 poison, !883, !DIExpression(), !946, ptr %3, !DIExpression(), !1113)
    #dbg_value(ptr %148, !882, !DIExpression(), !1113)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !1115
  %149 = getelementptr inbounds nuw i8, ptr %148, i64 48, !dbg !1116
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %149) #6, !dbg !1117
  %150 = getelementptr inbounds nuw i8, ptr %148, i64 88, !dbg !1118
  %151 = load float, ptr %150, align 4, !dbg !1118
  %152 = call float @Port_sinf(float noundef %151) #6, !dbg !1119
  %153 = fmul float %152, 1.000000e+01, !dbg !1120
  %154 = load float, ptr %140, align 4, !dbg !1121
  %155 = fadd float %154, %153, !dbg !1122
  store float %155, ptr %140, align 4, !dbg !1123, !DIAssignID !1124
    #dbg_assign(float %155, !883, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1124, ptr %140, !DIExpression(), !1113)
  %156 = load float, ptr %150, align 4, !dbg !1125
  %157 = fadd float %156, 0x3FC8209F20000000, !dbg !1126
  %158 = fcmp ult float %157, 0x400921FB40000000, !dbg !1127
  %159 = fadd float %157, 0xC01921FB40000000, !dbg !1128
  %160 = select i1 %158, float %157, float %159, !dbg !1128
  store float %160, ptr %150, align 4, !dbg !1113
  %161 = getelementptr inbounds nuw i8, ptr %148, i64 100, !dbg !1129
  %162 = load ptr addrspace(271), ptr %161, align 4, !dbg !1129
  %163 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !1130
  call void @EftBlastObj_SetTarget(ptr noundef %163, i32 noundef 1, ptr noundef nonnull %3) #6, !dbg !1131
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !1132
  br label %164, !dbg !1133

164:                                              ; preds = %141, %147
  %165 = add nuw nsw i32 %142, 1, !dbg !1134
    #dbg_value(i32 %165, !923, !DIExpression(), !949)
  %166 = icmp eq i32 %165, 20, !dbg !1135
  br i1 %166, label %167, label %141, !dbg !1136, !llvm.loop !1137

167:                                              ; preds = %164, %135
  %168 = load i32, ptr addrspace(271) %11, align 4, !dbg !1140
  %169 = call i32 @EftShot_TestBits(i32 noundef %168, i32 noundef 64) #6, !dbg !1141
  %170 = icmp eq i32 %169, 0, !dbg !1142
  br i1 %170, label %201, label %171, !dbg !1143

171:                                              ; preds = %167
    #dbg_value(ptr %6, !940, !DIExpression(), !1144)
  %172 = load i32, ptr addrspace(271) %11, align 4, !dbg !1145
  %173 = call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %172) #6, !dbg !1146
    #dbg_value(i32 %173, !945, !DIExpression(), !1144)
  call void @BtlCharApi_GetNodePos(i32 noundef %173, i32 noundef 17, ptr noundef nonnull %6) #6, !dbg !1147
    #dbg_value(i32 0, !923, !DIExpression(), !949)
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1520
  br label %175, !dbg !1148

175:                                              ; preds = %171, %194
  %176 = phi i32 [ 0, %171 ], [ %195, %194 ]
    #dbg_value(i32 %176, !923, !DIExpression(), !949)
  %177 = getelementptr inbounds nuw %struct.EftRingShotOne, ptr addrspace(271) %174, i32 %176, !dbg !1149
    #dbg_value(ptr addrspace(271) %177, !922, !DIExpression(), !949)
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 100, !dbg !1152
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1152
  %180 = icmp eq ptr addrspace(271) %179, null, !dbg !1154
  br i1 %180, label %194, label %181, !dbg !1155

181:                                              ; preds = %175
  %182 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !1156
  call void @EftBlastObj_SetTarget(ptr noundef %182, i32 noundef 0, ptr noundef null) #6, !dbg !1158
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 48, !dbg !1159
  %184 = addrspacecast ptr addrspace(271) %183 to ptr, !dbg !1160
  call void @Vec3_Sub(ptr noundef nonnull %7, ptr noundef nonnull %6, ptr noundef %184) #6, !dbg !1161
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #6, !dbg !1162
  %185 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1163
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !1164
  call void @EftBlastObj_SetDir(ptr noundef %186, ptr noundef nonnull %7) #6, !dbg !1165
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 84, !dbg !1166
  %188 = load i32, ptr addrspace(271) %187, align 4, !dbg !1167
    #dbg_value(i32 %188, !924, !DIExpression(), !949)
  %189 = sub nsw i32 20, %188, !dbg !1168
    #dbg_value(i32 %189, !924, !DIExpression(), !949)
  %190 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1169
  %191 = addrspacecast ptr addrspace(271) %190 to ptr, !dbg !1170
  %192 = sitofp i32 %189 to float, !dbg !1171
  %193 = fmul float %192, 7.500000e-01, !dbg !1172
  call void @EftBlastObj_SetDelay(ptr noundef %191, float noundef %193) #6, !dbg !1173
  br label %194, !dbg !1174

194:                                              ; preds = %175, %181
  %195 = add nuw nsw i32 %176, 1, !dbg !1175
    #dbg_value(i32 %195, !923, !DIExpression(), !949)
  %196 = icmp eq i32 %195, 20, !dbg !1176
  br i1 %196, label %197, label %175, !dbg !1177, !llvm.loop !1178

197:                                              ; preds = %194, %133
  %198 = phi i32 [ 1024, %133 ], [ 512, %194 ]
  %199 = load i32, ptr addrspace(271) %12, align 4, !dbg !1181
  %200 = or i32 %199, %198, !dbg !1181
  store i32 %200, ptr addrspace(271) %12, align 4, !dbg !1181
  br label %201, !dbg !1182

201:                                              ; preds = %104, %114, %197, %167, %92
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !1182
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !1182
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !1182
  ret void, !dbg !1183
}

; Function Attrs: noimplicitfloat
declare !dbg !1184 dso_local i32 @EftShot_TestBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1187 dso_local i32 @EftEmit_GetPhaseMask(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1191 dso_local void @EftTechEvt_RequestRestart(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1194 dso_local i32 @EftBlastObj_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1197 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1200 dso_local void @EftShot_SetHeldFlagA8(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1201 dso_local void @EftBlastObj_SetDir(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_UpdatePath(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1202 {
    #dbg_value(i32 %0, !1204, !DIExpression(), !1223)
    #dbg_value(ptr %1, !1205, !DIExpression(), !1223)
    #dbg_value(i32 -1, !1206, !DIExpression(), !1223)
    #dbg_value(i32 0, !1207, !DIExpression(), !1223)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1224
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1225
    #dbg_value(ptr addrspace(271) %4, !1208, !DIExpression(), !1223)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1316, !dbg !1226
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1227
    #dbg_value(ptr addrspace(271) %6, !1209, !DIExpression(), !1223)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1472, !dbg !1228
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1228
  %9 = and i32 %8, 1024, !dbg !1229
  %10 = icmp eq i32 %9, 0, !dbg !1230
  br i1 %10, label %11, label %76, !dbg !1231

11:                                               ; preds = %2
  %12 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 4) #6, !dbg !1232
  %13 = icmp eq i32 %12, 0, !dbg !1233
  br i1 %13, label %43, label %14, !dbg !1234

14:                                               ; preds = %11
  %15 = load i32, ptr addrspace(271) %6, align 4, !dbg !1235
  %16 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %15) #6, !dbg !1236
    #dbg_value(i32 %16, !1210, !DIExpression(), !1237)
  %17 = tail call float @BtlScene_GetCharScale(i32 noundef %16) #6, !dbg !1238
    #dbg_value(float %17, !1215, !DIExpression(), !1237)
  %18 = fcmp olt float %17, 0x3FE3333320000000, !dbg !1239
  %19 = select i1 %18, float 0x3FE3333320000000, float %17, !dbg !1241
    #dbg_value(float %19, !1215, !DIExpression(), !1237)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1408, !dbg !1242
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1243
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1328, !dbg !1244
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1245
  tail call void @Vec4_Copy(ptr noundef %21, ptr noundef %23) #6, !dbg !1246
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1440, !dbg !1247
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1248
  tail call void @BtlCharApi_GetNodePos(i32 noundef %16, i32 noundef 17, ptr noundef %25) #6, !dbg !1249
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1424, !dbg !1250
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1251
  tail call void @Vec3_Sub(ptr noundef %27, ptr noundef %25, ptr noundef %21) #6, !dbg !1252
  tail call void @Vec3_Scale(ptr noundef %27, ptr noundef %27, float noundef 5.000000e-01) #6, !dbg !1253
  tail call void @Vec3_Add(ptr noundef %27, ptr noundef %27, ptr noundef %21) #6, !dbg !1254
  %28 = fmul float %19, 1.000000e+01, !dbg !1255
  %29 = fadd float %28, 4.000000e+01, !dbg !1256
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1428, !dbg !1257
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !1258
  %32 = fsub float %31, %29, !dbg !1259
  store float %32, ptr addrspace(271) %30, align 4, !dbg !1260
  %33 = fmul float %19, 2.500000e+01, !dbg !1261
  %34 = fadd float %33, 1.450000e+02, !dbg !1262
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1444, !dbg !1263
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !1264
  %37 = fsub float %36, %34, !dbg !1265
  store float %37, ptr addrspace(271) %35, align 4, !dbg !1266
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1436, !dbg !1267
  store float 1.000000e+00, ptr addrspace(271) %38, align 4, !dbg !1268
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1456, !dbg !1269
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !1270
  tail call void @Vec4_Copy(ptr noundef %40, ptr noundef %25) #6, !dbg !1271
  %41 = load i32, ptr addrspace(271) %7, align 4, !dbg !1272
  %42 = or i32 %41, 2048, !dbg !1273
  store i32 %42, ptr addrspace(271) %7, align 4, !dbg !1274
  br label %47, !dbg !1275

43:                                               ; preds = %11
  %44 = load i32, ptr addrspace(271) %7, align 4, !dbg !1276
  %45 = and i32 %44, 2048, !dbg !1277
  %46 = icmp eq i32 %45, 0, !dbg !1278
  br i1 %46, label %84, label %47, !dbg !1275

47:                                               ; preds = %14, %43
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1512, !dbg !1279
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !1280
    #dbg_value(float %49, !1216, !DIExpression(), !1281)
  %50 = fcmp ogt float %49, 1.800000e+01, !dbg !1282
  %51 = select i1 %50, float 1.800000e+01, float %49, !dbg !1284
    #dbg_value(float %51, !1216, !DIExpression(), !1281)
  %52 = fcmp olt float %51, 9.000000e+00, !dbg !1285
  br i1 %52, label %53, label %59, !dbg !1287

53:                                               ; preds = %47
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1344, !dbg !1288
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1290
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1408, !dbg !1291
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1292
  %58 = fdiv float %51, 9.000000e+00, !dbg !1293
  tail call void @EftMath_Spline3(ptr noundef %55, ptr noundef %57, float noundef %58) #6, !dbg !1294
  br label %68, !dbg !1295

59:                                               ; preds = %47
  %60 = fadd float %51, -9.000000e+00, !dbg !1296
  %61 = fdiv float %60, 9.000000e+00, !dbg !1298
    #dbg_value(float %61, !1219, !DIExpression(), !1281)
  %62 = fcmp ogt float %61, 1.000000e+00, !dbg !1299
  %63 = select i1 %62, float 1.000000e+00, float %61, !dbg !1301
    #dbg_value(float %63, !1219, !DIExpression(), !1281)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1344, !dbg !1302
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1303
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1424, !dbg !1304
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1305
  tail call void @EftMath_Spline3(ptr noundef %65, ptr noundef %67, float noundef %63) #6, !dbg !1306
  br label %68

68:                                               ; preds = %59, %53
  %69 = load float, ptr addrspace(271) %48, align 4, !dbg !1307
  %70 = fadd float %69, 1.000000e+00, !dbg !1308
  store float %70, ptr addrspace(271) %48, align 4, !dbg !1309
  %71 = fcmp ult float %70, 2.000000e+01, !dbg !1310
  br i1 %71, label %84, label %72, !dbg !1312

72:                                               ; preds = %68
  %73 = load i32, ptr addrspace(271) %6, align 4, !dbg !1313
  tail call void @EftShot_SetHeldFlagA8(i32 noundef %73) #6, !dbg !1315
  %74 = load i32, ptr addrspace(271) %7, align 4, !dbg !1316
  %75 = or i32 %74, 1024, !dbg !1317
  store i32 %75, ptr addrspace(271) %7, align 4, !dbg !1318
  br label %84, !dbg !1319

76:                                               ; preds = %2
  %77 = and i32 %8, 256, !dbg !1320
  %78 = icmp eq i32 %77, 0, !dbg !1321
  br i1 %78, label %79, label %84, !dbg !1322

79:                                               ; preds = %76
    #dbg_value(i32 0, !1220, !DIExpression(), !1323)
  %80 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 16) #6, !dbg !1324
  %81 = icmp eq i32 %80, 0, !dbg !1326
    #dbg_value(i32 poison, !1220, !DIExpression(), !1323)
    #dbg_value(i32 poison, !1206, !DIExpression(), !1223)
    #dbg_value(i32 poison, !1207, !DIExpression(), !1223)
  br i1 %81, label %84, label %82, !dbg !1327

82:                                               ; preds = %79
  tail call void @EftRingShot_Fire(i32 noundef %0, ptr noundef nonnull %1, i32 noundef 3, i32 noundef 3, i32 noundef 1) #8, !dbg !1329
  %83 = load i32, ptr addrspace(271) %6, align 4, !dbg !1331
  tail call void @EftTechEvt_RequestRestart(i32 noundef %83) #6, !dbg !1332
  br label %84, !dbg !1333

84:                                               ; preds = %79, %82, %68, %72, %76, %43
  ret void, !dbg !1334
}

; Function Attrs: noimplicitfloat
declare !dbg !1335 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1338 dso_local void @EftMath_Spline3(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_UpdateFixed(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1339 {
    #dbg_value(i32 %0, !1341, !DIExpression(), !1350)
    #dbg_value(ptr %1, !1342, !DIExpression(), !1350)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1351
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1352
    #dbg_value(ptr addrspace(271) %4, !1343, !DIExpression(), !1350)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1316, !dbg !1353
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1354
    #dbg_value(ptr addrspace(271) %6, !1344, !DIExpression(), !1350)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1472, !dbg !1355
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1355
  %9 = and i32 %8, 1024, !dbg !1356
  %10 = icmp eq i32 %9, 0, !dbg !1357
  br i1 %10, label %11, label %24, !dbg !1358

11:                                               ; preds = %2
  %12 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 16) #6, !dbg !1359
  %13 = icmp eq i32 %12, 0, !dbg !1360
  br i1 %13, label %27, label %14, !dbg !1361

14:                                               ; preds = %11
  %15 = load i32, ptr addrspace(271) %6, align 4, !dbg !1362
  %16 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %15) #6, !dbg !1363
    #dbg_value(i32 %16, !1345, !DIExpression(), !1364)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1344, !dbg !1365
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1366
  tail call void @BtlCharApi_GetNodePos(i32 noundef %16, i32 noundef 3, ptr noundef %18) #6, !dbg !1367
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !1368
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1369
  tail call void @BtlCharApi_GetNodePos(i32 noundef %16, i32 noundef 3, ptr noundef %20) #6, !dbg !1370
  %21 = load i32, ptr addrspace(271) %6, align 4, !dbg !1371
  tail call void @EftShot_SetHeldFlagA8(i32 noundef %21) #6, !dbg !1372
  %22 = load i32, ptr addrspace(271) %7, align 4, !dbg !1373
  %23 = or i32 %22, 1024, !dbg !1374
  store i32 %23, ptr addrspace(271) %7, align 4, !dbg !1375
  br label %27, !dbg !1376

24:                                               ; preds = %2
  %25 = load i32, ptr addrspace(271) %6, align 4, !dbg !1377
  %26 = tail call i32 @EftShot_TestBits(i32 noundef %25, i32 noundef 4) #6, !dbg !1379
  br label %27

27:                                               ; preds = %11, %14, %24
  ret void, !dbg !1380
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftRingShot_ReapShots(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1381 {
    #dbg_value(ptr %0, !1385, !DIExpression(), !1390)
    #dbg_value(i32 0, !1386, !DIExpression(), !1390)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1391
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1392
    #dbg_value(ptr addrspace(271) %3, !1387, !DIExpression(), !1390)
    #dbg_value(i32 19, !1389, !DIExpression(), !1390)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1520, !dbg !1393
    #dbg_value(ptr addrspace(271) %4, !1388, !DIExpression(), !1390)
    #dbg_value(i32 19, !1389, !DIExpression(), !1390)
    #dbg_value(i32 0, !1386, !DIExpression(), !1390)
  br label %5, !dbg !1394

5:                                                ; preds = %1, %15
  %6 = phi i32 [ 19, %1 ], [ %17, %15 ]
  %7 = phi ptr addrspace(271) [ %4, %1 ], [ %18, %15 ]
  %8 = phi i32 [ 0, %1 ], [ %16, %15 ]
    #dbg_value(i32 %6, !1389, !DIExpression(), !1390)
    #dbg_value(ptr addrspace(271) %7, !1388, !DIExpression(), !1390)
    #dbg_value(i32 %8, !1386, !DIExpression(), !1390)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 100, !dbg !1395
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1395
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1399
  %12 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %11) #6, !dbg !1400
  %13 = icmp eq i32 %12, 0, !dbg !1401
  br i1 %13, label %14, label %15, !dbg !1402

14:                                               ; preds = %5
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 4, !dbg !1403
  br label %15

15:                                               ; preds = %5, %14
  %16 = phi i32 [ %8, %14 ], [ 1, %5 ], !dbg !1390
    #dbg_value(i32 %16, !1386, !DIExpression(), !1390)
  %17 = add nsw i32 %6, -1, !dbg !1405
    #dbg_value(i32 %17, !1389, !DIExpression(), !1390)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 112, !dbg !1406
    #dbg_value(ptr addrspace(271) %18, !1388, !DIExpression(), !1390)
  %19 = icmp eq i32 %6, 0, !dbg !1407
  br i1 %19, label %20, label %5, !dbg !1408, !llvm.loop !1409

20:                                               ; preds = %15
  ret i32 %16, !dbg !1412
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftRingShot_UpdateShots(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1413 {
    #dbg_value(i32 %0, !1417, !DIExpression(), !1420)
    #dbg_value(ptr %1, !1418, !DIExpression(), !1420)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1421
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1422
    #dbg_value(ptr addrspace(271) %4, !1419, !DIExpression(), !1420)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1476, !dbg !1423
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1424
  switch i32 %6, label %11 [
    i32 0, label %7
    i32 1, label %8
    i32 2, label %9
    i32 3, label %10
  ], !dbg !1425

7:                                                ; preds = %2
  tail call void @EftRingShot_UpdateRing(i32 noundef %0, ptr noundef nonnull %1) #8, !dbg !1426
  br label %11, !dbg !1428

8:                                                ; preds = %2
  tail call void @EftRingShot_UpdateRing(i32 noundef %0, ptr noundef nonnull %1) #8, !dbg !1429
  br label %11, !dbg !1430

9:                                                ; preds = %2
  tail call void @EftRingShot_UpdatePath(i32 noundef %0, ptr noundef nonnull %1) #8, !dbg !1431
  br label %11, !dbg !1432

10:                                               ; preds = %2
  tail call void @EftRingShot_UpdateFixed(i32 noundef %0, ptr noundef nonnull %1) #8, !dbg !1433
  br label %11, !dbg !1434

11:                                               ; preds = %2, %10, %9, %8, %7
    #dbg_value(ptr %1, !1385, !DIExpression(), !1435)
    #dbg_value(i32 0, !1386, !DIExpression(), !1435)
  %12 = load ptr addrspace(271), ptr %3, align 4, !dbg !1437
    #dbg_value(ptr addrspace(271) %12, !1387, !DIExpression(), !1435)
    #dbg_value(i32 19, !1389, !DIExpression(), !1435)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1520, !dbg !1438
    #dbg_value(ptr addrspace(271) %13, !1388, !DIExpression(), !1435)
    #dbg_value(i32 19, !1389, !DIExpression(), !1435)
    #dbg_value(i32 0, !1386, !DIExpression(), !1435)
  br label %14, !dbg !1439

14:                                               ; preds = %24, %11
  %15 = phi i32 [ 19, %11 ], [ %26, %24 ]
  %16 = phi ptr addrspace(271) [ %13, %11 ], [ %27, %24 ]
  %17 = phi i32 [ 0, %11 ], [ %25, %24 ]
    #dbg_value(i32 %15, !1389, !DIExpression(), !1435)
    #dbg_value(ptr addrspace(271) %16, !1388, !DIExpression(), !1435)
    #dbg_value(i32 %17, !1386, !DIExpression(), !1435)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 100, !dbg !1440
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !1440
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1441
  %21 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %20) #6, !dbg !1442
  %22 = icmp eq i32 %21, 0, !dbg !1443
  br i1 %22, label %23, label %24, !dbg !1444

23:                                               ; preds = %14
  store ptr addrspace(271) null, ptr addrspace(271) %18, align 4, !dbg !1445
  br label %24

24:                                               ; preds = %23, %14
  %25 = phi i32 [ %17, %23 ], [ 1, %14 ], !dbg !1435
    #dbg_value(i32 %25, !1386, !DIExpression(), !1435)
  %26 = add nsw i32 %15, -1, !dbg !1446
    #dbg_value(i32 %26, !1389, !DIExpression(), !1435)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 112, !dbg !1447
    #dbg_value(ptr addrspace(271) %27, !1388, !DIExpression(), !1435)
  %28 = icmp eq i32 %15, 0, !dbg !1448
  br i1 %28, label %29, label %14, !dbg !1449, !llvm.loop !1450

29:                                               ; preds = %24
  ret i32 %25, !dbg !1453
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_AddHit(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1454 {
    #dbg_value(ptr %0, !1458, !DIExpression(), !1487)
    #dbg_value(i32 %1, !1459, !DIExpression(), !1487)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1488
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1489
    #dbg_value(ptr addrspace(271) %4, !1478, !DIExpression(), !1487)
  %5 = tail call ptr @EftHit_GetNew() #6, !dbg !1490
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1491
    #dbg_value(ptr addrspace(271) %6, !1460, !DIExpression(), !1487)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1496, !dbg !1492
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !1492
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1493
  %10 = tail call float @EftEmit_GetTrailWidth(ptr noundef %9) #6, !dbg !1494
  %11 = fmul float %8, %10, !dbg !1495
    #dbg_value(float %11, !1479, !DIExpression(), !1487)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !1496
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1328, !dbg !1497
  %p32fix.1 = addrspacecast ptr addrspace(271) %12 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %13 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(64) %p32fix.1, ptr noundef nonnull align 4 dereferenceable(64) %p32fix.2, i64 64, i1 false), !dbg !1498
  %14 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1499
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !1500
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 8, !dbg !1501
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1316, !dbg !1502
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !1503
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 100, !dbg !1504
  store ptr addrspace(271) %17, ptr addrspace(271) %18, align 4, !dbg !1505
  %19 = icmp eq i32 %1, 0, !dbg !1506
  br i1 %19, label %25, label %20, !dbg !1508

20:                                               ; preds = %2
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !1509
  %22 = load i32, ptr addrspace(271) %21, align 8, !dbg !1511
  %23 = or i32 %22, 128, !dbg !1512
  store i32 %23, ptr addrspace(271) %21, align 8, !dbg !1513
  %24 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !1514
  br label %25, !dbg !1515

25:                                               ; preds = %20, %2
  %26 = phi ptr addrspace(271) [ %24, %20 ], [ %17, %2 ], !dbg !1514
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 36, !dbg !1516
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1516
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !1517
  %30 = load i8, ptr addrspace(271) %29, align 4, !dbg !1518
  switch i8 %30, label %48 [
    i8 1, label %31
    i8 0, label %40
  ], !dbg !1519

31:                                               ; preds = %25
  %32 = tail call ptr @EftHitArena_AllocBox() #6, !dbg !1520
    #dbg_value(ptr addrspace(271) poison, !1480, !DIExpression(), !1521)
  %33 = tail call ptr @EftHitArena_AllocBox() #6, !dbg !1522
    #dbg_value(ptr addrspace(271) poison, !1483, !DIExpression(), !1521)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 816, !dbg !1523
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1524
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1344, !dbg !1525
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1526
  tail call void @ColCapsule_Set(ptr noundef %32, ptr noundef %35, ptr noundef %37, float noundef %11) #6, !dbg !1527
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !1528
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !1529
  tail call void @ColCapsule_Set(ptr noundef %33, ptr noundef %35, ptr noundef %39, float noundef %11) #6, !dbg !1530
  tail call void @EftHit_SetShapeBoxes(ptr noundef %5, ptr noundef %32, ptr noundef %33) #6, !dbg !1531
  br label %47

40:                                               ; preds = %25
  %41 = tail call ptr @EftHitArena_AllocSphere() #6, !dbg !1532
    #dbg_value(ptr addrspace(271) poison, !1484, !DIExpression(), !1533)
  %42 = tail call ptr @EftHitArena_AllocSphere() #6, !dbg !1534
    #dbg_value(ptr addrspace(271) poison, !1486, !DIExpression(), !1533)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1344, !dbg !1535
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !1536
  tail call void @ColSphere_Set(ptr noundef %41, ptr noundef %44, float noundef %11) #6, !dbg !1537
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !1538
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !1539
  tail call void @ColSphere_Set(ptr noundef %42, ptr noundef %46, float noundef %11) #6, !dbg !1540
  tail call void @EftHit_SetShapeSpheres(ptr noundef %5, ptr noundef %41, ptr noundef %42) #6, !dbg !1541
  br label %47

47:                                               ; preds = %40, %31
  tail call void @EftHit_Add(ptr noundef %5) #6, !dbg !1542
  br label %48, !dbg !1543

48:                                               ; preds = %25, %47
  ret void, !dbg !1544
}

; Function Attrs: noimplicitfloat
declare !dbg !1545 dso_local ptr @EftHit_GetNew() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1548 dso_local float @EftEmit_GetTrailWidth(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !1552 dso_local ptr @EftHitArena_AllocBox() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1553 dso_local void @ColCapsule_Set(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1556 dso_local void @EftHit_SetShapeBoxes(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1559 dso_local ptr @EftHitArena_AllocSphere() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1560 dso_local void @ColSphere_Set(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1563 dso_local void @EftHit_SetShapeSpheres(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1564 dso_local void @EftHit_Add(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_Draw(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !1565 {
    #dbg_value(i32 %0, !1569, !DIExpression(), !1584)
    #dbg_value(ptr %1, !1570, !DIExpression(), !1584)
    #dbg_value(ptr %2, !1571, !DIExpression(), !1584)
    #dbg_value(i32 %3, !1572, !DIExpression(), !1584)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1585
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1586
    #dbg_value(ptr addrspace(271) %6, !1573, !DIExpression(), !1584)
    #dbg_value(i32 0, !1574, !DIExpression(), !1584)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = icmp eq i32 %3, 0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1472
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 720
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1344
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1392
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1492
  br label %18, !dbg !1587

18:                                               ; preds = %4, %60
  %19 = phi i64 [ 0, %4 ], [ %61, %60 ]
    #dbg_value(i64 %19, !1574, !DIExpression(), !1584)
  %20 = load ptr addrspace(271), ptr %2, align 4, !dbg !1588
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1589
  %22 = trunc nuw nsw i64 %19 to i32, !dbg !1590
  %23 = shl nuw nsw i32 1, %22, !dbg !1590
  %24 = and i32 %21, %23, !dbg !1591
  %25 = icmp eq i32 %24, 0, !dbg !1592
  br i1 %25, label %60, label %26, !dbg !1593

26:                                               ; preds = %18
  %27 = getelementptr inbounds nuw %struct.EftModelPart, ptr %7, i64 %19, !dbg !1594
  %28 = load ptr addrspace(271), ptr %27, align 4, !dbg !1595
    #dbg_value(ptr addrspace(271) %28, !1576, !DIExpression(), !1596)
    #dbg_value(i32 0, !1575, !DIExpression(), !1584)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !1597
  %31 = icmp eq i8 %30, 0, !dbg !1598
  br i1 %31, label %60, label %32, !dbg !1599

32:                                               ; preds = %26, %55
  %33 = phi i32 [ %56, %55 ], [ 0, %26 ]
    #dbg_value(i32 %33, !1575, !DIExpression(), !1584)
  %34 = load i8, ptr addrspace(271) %28, align 1, !dbg !1600
  %35 = zext i8 %34 to i32, !dbg !1602
  %36 = tail call i32 @EftEmit_IsPartDeferred(ptr noundef nonnull %2, i32 noundef %35, i32 noundef %33) #6, !dbg !1603
  %37 = icmp eq i32 %36, 0, !dbg !1604
  br i1 %37, label %38, label %55, !dbg !1605

38:                                               ; preds = %32
  br i1 %8, label %39, label %44, !dbg !1606

39:                                               ; preds = %38
  %40 = load i32, ptr addrspace(271) %10, align 4, !dbg !1608
  %41 = and i32 %40, 1, !dbg !1610
  %42 = and i32 %40, 4, !dbg !1611
  %43 = tail call i32 @EftEmit_GetFlagsFromReq(ptr noundef nonnull %2, ptr noundef %9, i32 noundef %0, i32 noundef %22, i32 noundef %33, i32 noundef %41, i32 noundef %42) #6, !dbg !1612
    #dbg_value(i32 %43, !1581, !DIExpression(), !1613)
  br label %46, !dbg !1614

44:                                               ; preds = %38
  %45 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %2, ptr noundef %9, i32 noundef %22, i32 noundef %33) #6, !dbg !1615
    #dbg_value(i32 %45, !1581, !DIExpression(), !1613)
  br label %46

46:                                               ; preds = %44, %39
  %47 = phi i32 [ %43, %39 ], [ %45, %44 ], !dbg !1617
    #dbg_value(i32 %47, !1581, !DIExpression(), !1613)
  %48 = load i32, ptr addrspace(271) %10, align 4, !dbg !1618
  %49 = and i32 %48, 128, !dbg !1620
  %50 = icmp eq i32 %49, 0, !dbg !1621
  %51 = select i1 %50, i32 %47, i32 2, !dbg !1622
    #dbg_value(i32 %51, !1581, !DIExpression(), !1613)
  %52 = icmp eq i32 %51, 0, !dbg !1623
  br i1 %52, label %55, label %53, !dbg !1625

53:                                               ; preds = %46
  %54 = load float, ptr addrspace(271) %17, align 4, !dbg !1626
  tail call void @EftEmit_SpawnOwn(ptr noundef nonnull %2, ptr noundef %9, ptr noundef %12, ptr noundef %14, ptr noundef %16, i32 noundef %22, i32 noundef %33, i32 noundef %51, float noundef %54) #6, !dbg !1628
  br label %55, !dbg !1629

55:                                               ; preds = %46, %53, %32
  %56 = add nuw nsw i32 %33, 1, !dbg !1630
    #dbg_value(i32 %56, !1575, !DIExpression(), !1584)
  %57 = load i8, ptr addrspace(271) %29, align 1, !dbg !1597
  %58 = zext i8 %57 to i32, !dbg !1631
  %59 = icmp samesign ult i32 %56, %58, !dbg !1632
  br i1 %59, label %32, label %60, !dbg !1633, !llvm.loop !1634

60:                                               ; preds = %55, %26, %18
  %61 = add nuw nsw i64 %19, 1, !dbg !1637
    #dbg_value(i64 %61, !1574, !DIExpression(), !1584)
  %62 = icmp eq i64 %61, 19, !dbg !1638
  br i1 %62, label %63, label %18, !dbg !1639, !llvm.loop !1640

63:                                               ; preds = %60
  ret void, !dbg !1643
}

; Function Attrs: noimplicitfloat
declare !dbg !1644 dso_local i32 @EftEmit_IsPartDeferred(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1647 dso_local i32 @EftEmit_GetFlagsFromReq(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1650 dso_local i32 @EftEmit_GetResetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1653 dso_local void @EftEmit_SpawnOwn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1656 {
    #dbg_value(ptr %0, !1661, !DIExpression(), !1675)
    #dbg_value(ptr %1, !1662, !DIExpression(), !1675)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #6, !dbg !1676
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !1677
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1678
    #dbg_value(ptr addrspace(271) %5, !1663, !DIExpression(), !1675)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1679
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1680
    #dbg_value(ptr addrspace(271) %7, !1671, !DIExpression(), !1675)
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1681
  %9 = tail call ptr @memset(ptr noundef %8, i32 noundef 0, i32 noundef 3776) #6, !dbg !1682
  %10 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1683
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1316, !dbg !1684
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !1685
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1686
    #dbg_value(ptr addrspace(271) %12, !1672, !DIExpression(), !1675)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1687
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !1688
    #dbg_value(ptr addrspace(271) %14, !1673, !DIExpression(), !1675)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 52, !dbg !1689
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !1690
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1480, !dbg !1691
  store float %16, ptr addrspace(271) %17, align 4, !dbg !1692
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !1693
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1694
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1484, !dbg !1695
  store float %19, ptr addrspace(271) %20, align 4, !dbg !1696
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !1697
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !1698
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1488, !dbg !1699
  store float %22, ptr addrspace(271) %23, align 4, !dbg !1700
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1492, !dbg !1701
  store float %22, ptr addrspace(271) %24, align 4, !dbg !1702
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 9, !dbg !1703
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !1703
  %27 = sext i8 %26 to i32, !dbg !1704
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 68, !dbg !1705
  %29 = load i16, ptr addrspace(271) %28, align 4, !dbg !1705
  %30 = sext i16 %29 to i32, !dbg !1706
  %31 = mul nsw i32 %30, %27, !dbg !1707
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3764, !dbg !1708
  store i32 %31, ptr addrspace(271) %32, align 4, !dbg !1709
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1496, !dbg !1710
  store float %22, ptr addrspace(271) %33, align 4, !dbg !1711
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1312, !dbg !1712
  store ptr addrspace(271) %12, ptr addrspace(271) %34, align 4, !dbg !1713
  %35 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1714
  tail call void @EftEmit_InitState(ptr noundef %35, ptr noundef %8) #6, !dbg !1715
  %36 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !1716
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1717
  %38 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %37) #6, !dbg !1718
  %39 = sitofp i32 %38 to float, !dbg !1719
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1508, !dbg !1720
  store float %39, ptr addrspace(271) %40, align 4, !dbg !1721
  %41 = load i16, ptr addrspace(271) %14, align 4, !dbg !1722
    #dbg_value(i16 %41, !1674, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1675)
  switch i16 %41, label %48 [
    i16 621, label %45
    i16 397, label %42
    i16 342, label %43
    i16 476, label %43
    i16 748, label %43
    i16 407, label %44
    i16 408, label %44
    i16 512, label %44
    i16 676, label %44
  ], !dbg !1723

42:                                               ; preds = %2
  br label %45, !dbg !1725

43:                                               ; preds = %2, %2, %2
  br label %45, !dbg !1728

44:                                               ; preds = %2, %2, %2, %2
  br label %45, !dbg !1731

45:                                               ; preds = %2, %43, %44, %42
  %46 = phi i32 [ 1, %42 ], [ 0, %2 ], [ 3, %44 ], [ 2, %43 ]
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1476, !dbg !1736
  store i32 %46, ptr addrspace(271) %47, align 4, !dbg !1736
  br label %48, !dbg !1737

48:                                               ; preds = %45, %2
  %49 = load i32, ptr %1, align 4, !dbg !1737
  %50 = icmp eq i32 %49, 0, !dbg !1738
  br i1 %50, label %57, label %51, !dbg !1739

51:                                               ; preds = %48
  %52 = add i32 %49, -2, !dbg !1740
  %53 = icmp ult i32 %52, 14, !dbg !1741
  br i1 %53, label %54, label %57, !dbg !1742

54:                                               ; preds = %51
  %55 = shl nuw nsw i32 %49, 20, !dbg !1743
  %56 = add nsw i32 %55, -1048576, !dbg !1743
  br label %57, !dbg !1744

57:                                               ; preds = %54, %51, %48
  %58 = phi i32 [ 2048, %48 ], [ %56, %54 ], [ 4096, %51 ], !dbg !1745
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %58) #6, !dbg !1746
  ret void, !dbg !1747
}

; Function Attrs: noimplicitfloat
declare !dbg !1748 dso_local ptr @BtlTask_GetParent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1751 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1754 dso_local i32 @EftEmit_GetEndFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1755 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1756 {
    #dbg_value(ptr %0, !1760, !DIExpression(), !1763)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1764
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1765
    #dbg_value(ptr addrspace(271) %3, !1761, !DIExpression(), !1763)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1316, !dbg !1766
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1767
    #dbg_value(ptr addrspace(271) %5, !1762, !DIExpression(), !1763)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1312, !dbg !1768
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1768
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1769
  %9 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1770
  tail call void @EftEmit_TermState(ptr noundef %8, ptr noundef %9) #6, !dbg !1771
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1472, !dbg !1772
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1772
  %12 = and i32 %11, 1024, !dbg !1774
  %13 = icmp eq i32 %12, 0, !dbg !1775
  br i1 %13, label %14, label %16, !dbg !1776

14:                                               ; preds = %1
  %15 = load i32, ptr addrspace(271) %5, align 4, !dbg !1777
  tail call void @EftShot_SetHeldFlagA8(i32 noundef %15) #6, !dbg !1779
  br label %16, !dbg !1780

16:                                               ; preds = %14, %1
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !1781
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !1781
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !1783
  %20 = load i8, ptr addrspace(271) %19, align 4, !dbg !1783
  %21 = icmp eq i8 %20, 0, !dbg !1784
  br i1 %21, label %24, label %22, !dbg !1785

22:                                               ; preds = %16
  %23 = load i32, ptr addrspace(271) %5, align 4, !dbg !1786
  tail call void @EftShot_SetHeldFlagA9(i32 noundef %23) #6, !dbg !1788
  br label %24, !dbg !1789

24:                                               ; preds = %22, %16
  ret void, !dbg !1790
}

; Function Attrs: noimplicitfloat
declare !dbg !1791 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1794 dso_local void @EftShot_SetHeldFlagA9(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1795 {
    #dbg_value(ptr %0, !1797, !DIExpression(), !1802)
    #dbg_value(i32 0, !1798, !DIExpression(), !1802)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1803
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1804
    #dbg_value(ptr addrspace(271) %3, !1799, !DIExpression(), !1802)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1316, !dbg !1805
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1806
    #dbg_value(ptr addrspace(271) %5, !1800, !DIExpression(), !1802)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1807
  %7 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %6) #6, !dbg !1809
  %8 = icmp eq i32 %7, 0, !dbg !1810
  br i1 %8, label %9, label %174, !dbg !1811

9:                                                ; preds = %1
  %10 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1812
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 720, !dbg !1813
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1814
  tail call void @EftEmit_UpdateNodesReq(ptr noundef %10, ptr noundef %12) #6, !dbg !1815
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1472, !dbg !1816
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1816
  %15 = and i32 %14, 64, !dbg !1818
  %16 = icmp eq i32 %15, 0, !dbg !1819
  br i1 %16, label %17, label %40, !dbg !1820

17:                                               ; preds = %9
  %18 = load i32, ptr addrspace(271) %5, align 4, !dbg !1821
  %19 = tail call i32 @EftShot_TestBits(i32 noundef %18, i32 noundef 2) #6, !dbg !1824
  %20 = icmp eq i32 %19, 0, !dbg !1825
  br i1 %20, label %30, label %21, !dbg !1826

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1392, !dbg !1827
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1829
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 752, !dbg !1830
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1831
  %26 = load i32, ptr addrspace(271) %5, align 4, !dbg !1832
  tail call void @EftAim_GetDir(ptr noundef %23, ptr noundef %25, i32 noundef %26) #6, !dbg !1833
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1834
  store i8 0, ptr %27, align 1, !dbg !1835
  %28 = load i32, ptr addrspace(271) %13, align 4, !dbg !1836
  %29 = or i32 %28, 64, !dbg !1837
  store i32 %29, ptr addrspace(271) %13, align 4, !dbg !1838
  br label %40, !dbg !1839

30:                                               ; preds = %17
  %31 = load i32, ptr addrspace(271) %5, align 4, !dbg !1840
  %32 = tail call i32 @EftShot_TestBits(i32 noundef %31, i32 noundef 4) #6, !dbg !1842
  %33 = icmp eq i32 %32, 0, !dbg !1843
  br i1 %33, label %34, label %36, !dbg !1844

34:                                               ; preds = %30
  %35 = load i32, ptr addrspace(271) %13, align 4, !dbg !1845
  br label %40, !dbg !1844

36:                                               ; preds = %30
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1847
  store i8 0, ptr %37, align 1, !dbg !1849
  %38 = load i32, ptr addrspace(271) %13, align 4, !dbg !1850
  %39 = or i32 %38, 64, !dbg !1851
  store i32 %39, ptr addrspace(271) %13, align 4, !dbg !1852
  br label %40, !dbg !1853

40:                                               ; preds = %34, %21, %36, %9
  %41 = phi i32 [ %35, %34 ], [ %29, %21 ], [ %39, %36 ], [ %14, %9 ], !dbg !1845
  %42 = and i32 %41, 64, !dbg !1854
  %43 = icmp eq i32 %42, 0, !dbg !1855
  br i1 %43, label %96, label %44, !dbg !1856

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1857
  %46 = load i8, ptr %45, align 1, !dbg !1859
  switch i8 %46, label %96 [
    i8 0, label %47
    i8 2, label %80
    i8 1, label %95
    i8 3, label %95
  ], !dbg !1860

47:                                               ; preds = %44
  %48 = load i32, ptr addrspace(271) %5, align 4, !dbg !1861
  %49 = tail call i32 @EftShot_TestBits(i32 noundef %48, i32 noundef 4) #6, !dbg !1864
  %50 = icmp eq i32 %49, 0, !dbg !1865
  br i1 %50, label %96, label %51, !dbg !1866

51:                                               ; preds = %47
  %52 = load i32, ptr addrspace(271) %13, align 4, !dbg !1867
  %53 = or i32 %52, 16, !dbg !1869
  store i32 %53, ptr addrspace(271) %13, align 4, !dbg !1870
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1476, !dbg !1871
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1872
  switch i32 %55, label %79 [
    i32 0, label %56
    i32 1, label %56
    i32 2, label %60
  ], !dbg !1873

56:                                               ; preds = %51, %51
  %57 = load i32, ptr addrspace(271) %5, align 4, !dbg !1874
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1328, !dbg !1876
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1877
  tail call void @BtlCharApi_GetNodePos(i32 noundef %57, i32 noundef 17, ptr noundef %59) #6, !dbg !1878
  br label %65, !dbg !1879

60:                                               ; preds = %51
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1328, !dbg !1880
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1881
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 816, !dbg !1882
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !1883
  tail call void @Vec4_Copy(ptr noundef %62, ptr noundef %64) #6, !dbg !1884
  br label %65, !dbg !1885

65:                                               ; preds = %56, %60
  %66 = phi ptr [ %62, %60 ], [ %59, %56 ]
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !1886
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1886
  tail call void @Vec4_Copy(ptr noundef %68, ptr noundef %66) #6, !dbg !1886
  %69 = load i32, ptr addrspace(271) %5, align 4, !dbg !1886
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !1886
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !1886
  tail call void @BtlCharApi_GetNodePos(i32 noundef %69, i32 noundef 17, ptr noundef %71) #6, !dbg !1886
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1392, !dbg !1886
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !1886
  %74 = load i32, ptr addrspace(271) %5, align 4, !dbg !1886
  tail call void @EftAim_GetDirKeep(ptr noundef %10, ptr noundef %73, ptr noundef %68, i32 noundef %74) #6, !dbg !1886
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1376, !dbg !1886
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !1886
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1480, !dbg !1886
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !1886
  tail call void @Vec3_Scale(ptr noundef %76, ptr noundef %73, float noundef %78) #6, !dbg !1886
  br label %79, !dbg !1887

79:                                               ; preds = %65, %51
  store i8 1, ptr %45, align 1, !dbg !1887
  br label %96, !dbg !1888

80:                                               ; preds = %44
  %81 = and i32 %41, 32, !dbg !1889
  %82 = icmp eq i32 %81, 0, !dbg !1891
  br i1 %82, label %83, label %88, !dbg !1892

83:                                               ; preds = %80
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !1893
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !1895
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !1896
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1897
  tail call void @Vec4_Copy(ptr noundef %85, ptr noundef %87) #6, !dbg !1898
  br label %88, !dbg !1899

88:                                               ; preds = %83, %80
  %89 = load i32, ptr addrspace(271) %5, align 4, !dbg !1900
  %90 = tail call i32 @EftShot_TestBits(i32 noundef %89, i32 noundef 8) #6, !dbg !1902
  %91 = icmp eq i32 %90, 0, !dbg !1903
  br i1 %91, label %96, label %92, !dbg !1904

92:                                               ; preds = %88
  %93 = load i32, ptr addrspace(271) %13, align 4, !dbg !1905
  %94 = or i32 %93, 9, !dbg !1907
  store i32 %94, ptr addrspace(271) %13, align 4, !dbg !1908
  store i8 3, ptr %45, align 1, !dbg !1909
  br label %96, !dbg !1910

95:                                               ; preds = %44, %44
    #dbg_value(i32 1, !1798, !DIExpression(), !1802)
  br label %96, !dbg !1911

96:                                               ; preds = %95, %44, %79, %47, %92, %88, %40
  %97 = phi i1 [ true, %44 ], [ true, %79 ], [ true, %47 ], [ true, %92 ], [ true, %88 ], [ false, %95 ], [ true, %40 ], !dbg !1802
    #dbg_value(i32 poison, !1798, !DIExpression(), !1802)
  %98 = load i32, ptr addrspace(271) %5, align 4, !dbg !1912
  %99 = tail call i32 @EftRingShot_UpdateShots(i32 noundef %98, ptr noundef nonnull %0) #8, !dbg !1913
    #dbg_value(i32 %99, !1801, !DIExpression(), !1802)
  %100 = icmp ne i32 %99, 0, !dbg !1914
  br i1 %100, label %107, label %101, !dbg !1916

101:                                              ; preds = %96
  %102 = load i32, ptr addrspace(271) %13, align 4, !dbg !1917
  %103 = and i32 %102, 256, !dbg !1920
  %104 = icmp eq i32 %103, 0, !dbg !1921
  br i1 %104, label %107, label %105, !dbg !1922

105:                                              ; preds = %101
  %106 = or i32 %102, 1, !dbg !1923
  store i32 %106, ptr addrspace(271) %13, align 4, !dbg !1925
  br label %107, !dbg !1926

107:                                              ; preds = %101, %105, %96
  %108 = load i32, ptr addrspace(271) %5, align 4, !dbg !1927
  %109 = tail call i32 @EftShot_TestBits(i32 noundef %108, i32 noundef 1024) #6, !dbg !1929
  %110 = icmp eq i32 %109, 0, !dbg !1930
  br i1 %110, label %118, label %111, !dbg !1931

111:                                              ; preds = %107
  %112 = load i32, ptr addrspace(271) %13, align 4, !dbg !1932
  %113 = lshr i32 %112, 1, !dbg !1935
  %114 = and i32 %113, 4, !dbg !1935
  %115 = xor i32 %114, 4, !dbg !1935
  %116 = or i32 %112, %115, !dbg !1935
  %117 = or i32 %116, 1, !dbg !1936
  store i32 %117, ptr addrspace(271) %13, align 4, !dbg !1937
  br label %118, !dbg !1938

118:                                              ; preds = %111, %107
  %119 = load i32, ptr addrspace(271) %5, align 4, !dbg !1939
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1312, !dbg !1940
  %121 = load ptr addrspace(271), ptr addrspace(271) %120, align 4, !dbg !1940
  %122 = addrspacecast ptr addrspace(271) %121 to ptr, !dbg !1941
  tail call void @EftRingShot_Draw(i32 noundef %119, ptr noundef nonnull %0, ptr noundef %122, i32 noundef 0) #8, !dbg !1942
  br i1 %97, label %127, label %123, !dbg !1943

123:                                              ; preds = %118
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1945
  %125 = load i8, ptr %124, align 1, !dbg !1947
  %126 = add i8 %125, 1, !dbg !1948
  store i8 %126, ptr %124, align 1, !dbg !1949
  br label %127, !dbg !1950

127:                                              ; preds = %123, %118
  %128 = load i32, ptr addrspace(271) %13, align 4, !dbg !1951
  %129 = and i32 %128, 1, !dbg !1953
  %130 = icmp eq i32 %129, 0, !dbg !1954
  br i1 %130, label %135, label %131, !dbg !1955

131:                                              ; preds = %127
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1504, !dbg !1956
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !1958
  %134 = fadd float %133, 1.000000e+00, !dbg !1959
  store float %134, ptr addrspace(271) %132, align 4, !dbg !1960
  br label %135, !dbg !1961

135:                                              ; preds = %131, %127
  %136 = and i32 %128, 2
  %137 = icmp eq i32 %136, 0
  %138 = or i1 %100, %137, !dbg !1962
  br i1 %138, label %140, label %139, !dbg !1962

139:                                              ; preds = %135
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #6, !dbg !1964
  br label %174, !dbg !1966

140:                                              ; preds = %135
  br i1 %130, label %152, label %141, !dbg !1967

141:                                              ; preds = %140
  %142 = and i32 %128, 4, !dbg !1969
  %143 = icmp eq i32 %142, 0, !dbg !1972
  br i1 %143, label %144, label %150, !dbg !1973

144:                                              ; preds = %141
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1504, !dbg !1974
  %146 = load float, ptr addrspace(271) %145, align 4, !dbg !1974
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1508, !dbg !1975
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !1975
  %149 = fcmp ult float %146, %148, !dbg !1976
  br i1 %149, label %174, label %150, !dbg !1977

150:                                              ; preds = %144, %141
  %151 = or i32 %128, 2, !dbg !1978
  store i32 %151, ptr addrspace(271) %13, align 4, !dbg !1980
  br label %174, !dbg !1981

152:                                              ; preds = %140
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !1982
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !1982
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 60, !dbg !1984
  %156 = load i32, ptr addrspace(271) %155, align 4, !dbg !1984
  %157 = and i32 %156, 1, !dbg !1985
  %158 = icmp eq i32 %157, 0, !dbg !1986
  %159 = and i32 %128, 16
  %160 = icmp eq i32 %159, 0
  %161 = or i1 %160, %158, !dbg !1987
  br i1 %161, label %174, label %162, !dbg !1987

162:                                              ; preds = %152
  %163 = load ptr addrspace(271), ptr addrspace(271) %120, align 4, !dbg !1988
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !1992
  %165 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1993
  tail call void @EftEmit_UpdateTrailWidth(ptr noundef %164, ptr noundef %165) #6, !dbg !1994
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1476, !dbg !1995
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !1996
  switch i32 %167, label %174 [
    i32 3, label %173
    i32 2, label %168
  ], !dbg !1997

168:                                              ; preds = %162
  %169 = load i32, ptr addrspace(271) %13, align 4, !dbg !1998
  %170 = and i32 %169, 1024, !dbg !2001
  %171 = icmp eq i32 %170, 0, !dbg !2002
  br i1 %171, label %172, label %174, !dbg !2003

172:                                              ; preds = %168
  tail call void @EftRingShot_AddHit(ptr noundef nonnull %0, i32 noundef 1) #8, !dbg !2004
  br label %174, !dbg !2006

173:                                              ; preds = %162
  tail call void @EftRingShot_AddHit(ptr noundef nonnull %0, i32 noundef 0) #8, !dbg !2007
  br label %174, !dbg !2008

174:                                              ; preds = %139, %152, %173, %162, %172, %168, %144, %150, %1
  ret void, !dbg !2009
}

; Function Attrs: noimplicitfloat
declare !dbg !2010 dso_local i32 @BtlScene_IsCharStopped(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2011 dso_local void @EftEmit_UpdateNodesReq(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2014 dso_local void @EftAim_GetDir(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2017 dso_local void @EftAim_GetDirKeep(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2020 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2021 dso_local void @EftEmit_UpdateTrailWidth(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_PostUpdate(ptr noundef %0) local_unnamed_addr #0 !dbg !2022 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2027
    #dbg_assign(i1 poison, !2026, !DIExpression(), !2027, ptr %2, !DIExpression(), !2028)
    #dbg_value(ptr %0, !2024, !DIExpression(), !2028)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2029
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2030
    #dbg_value(ptr addrspace(271) %4, !2025, !DIExpression(), !2028)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !2031
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1316, !dbg !2032
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2032
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2034
  %8 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %7) #6, !dbg !2035
  %9 = icmp eq i32 %8, 0, !dbg !2036
  br i1 %9, label %10, label %60, !dbg !2037

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1312, !dbg !2038
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2038
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2039
  %14 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2040
  %15 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %13, ptr noundef %14) #6, !dbg !2041
    #dbg_value(ptr %0, !1385, !DIExpression(), !2042)
    #dbg_value(i32 0, !1386, !DIExpression(), !2042)
  %16 = load ptr addrspace(271), ptr %3, align 4, !dbg !2044
    #dbg_value(ptr addrspace(271) %16, !1387, !DIExpression(), !2042)
    #dbg_value(i32 19, !1389, !DIExpression(), !2042)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1520, !dbg !2045
    #dbg_value(ptr addrspace(271) %17, !1388, !DIExpression(), !2042)
    #dbg_value(i32 19, !1389, !DIExpression(), !2042)
    #dbg_value(i32 0, !1386, !DIExpression(), !2042)
  br label %18, !dbg !2046

18:                                               ; preds = %27, %10
  %19 = phi i32 [ 19, %10 ], [ %28, %27 ]
  %20 = phi ptr addrspace(271) [ %17, %10 ], [ %29, %27 ]
    #dbg_value(i32 %19, !1389, !DIExpression(), !2042)
    #dbg_value(ptr addrspace(271) %20, !1388, !DIExpression(), !2042)
    #dbg_value(i32 poison, !1386, !DIExpression(), !2042)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 100, !dbg !2047
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2047
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2048
  %24 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %23) #6, !dbg !2049
  %25 = icmp eq i32 %24, 0, !dbg !2050
  br i1 %25, label %26, label %27, !dbg !2051

26:                                               ; preds = %18
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !2052
  br label %27

27:                                               ; preds = %26, %18
    #dbg_value(i32 poison, !1386, !DIExpression(), !2042)
  %28 = add nsw i32 %19, -1, !dbg !2053
    #dbg_value(i32 %28, !1389, !DIExpression(), !2042)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 112, !dbg !2054
    #dbg_value(ptr addrspace(271) %29, !1388, !DIExpression(), !2042)
  %30 = icmp eq i32 %19, 0, !dbg !2055
  br i1 %30, label %31, label %18, !dbg !2056, !llvm.loop !2057

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2060
  %33 = load i16, ptr %32, align 4, !dbg !2060
  %34 = and i16 %33, 1, !dbg !2062
  %35 = icmp eq i16 %34, 0, !dbg !2063
  br i1 %35, label %48, label %36, !dbg !2064

36:                                               ; preds = %31
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2065
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1344, !dbg !2067
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !2068
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef nonnull %37, ptr noundef %39) #6, !dbg !2069
  call void @Vec3_Copy(ptr noundef %39, ptr noundef nonnull %37) #6, !dbg !2070
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !2071
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !2072
  call void @Vec3_Add(ptr noundef %41, ptr noundef %41, ptr noundef nonnull %2) #6, !dbg !2073
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1472, !dbg !2074
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2074
  %44 = and i32 %43, 32, !dbg !2076
  %45 = icmp eq i32 %44, 0, !dbg !2077
  br i1 %45, label %46, label %52, !dbg !2078

46:                                               ; preds = %36
  %47 = or disjoint i32 %43, 32, !dbg !2079
  store i32 %47, ptr addrspace(271) %42, align 4, !dbg !2081
  br label %52, !dbg !2082

48:                                               ; preds = %31
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1472, !dbg !2083
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !2085
  %51 = and i32 %50, -33, !dbg !2086
  store i32 %51, ptr addrspace(271) %49, align 4, !dbg !2087
  br label %52

52:                                               ; preds = %36, %46, %48
  %53 = phi i32 [ %43, %36 ], [ %47, %46 ], [ %51, %48 ]
  %54 = load i16, ptr %32, align 4, !dbg !2088
  %55 = and i16 %54, 4, !dbg !2090
  %56 = icmp eq i16 %55, 0, !dbg !2091
  br i1 %56, label %60, label %57, !dbg !2092

57:                                               ; preds = %52
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1472, !dbg !2093
  %59 = or i32 %53, 1, !dbg !2095
  store i32 %59, ptr addrspace(271) %58, align 4, !dbg !2096
  br label %60, !dbg !2097

60:                                               ; preds = %52, %57, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !2098
  ret void, !dbg !2099
}

; Function Attrs: noimplicitfloat
declare !dbg !2100 dso_local i32 @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2103 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShot_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !2104 {
    #dbg_value(ptr %0, !2106, !DIExpression(), !2108)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2109
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2110
    #dbg_value(ptr addrspace(271) %3, !2107, !DIExpression(), !2108)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1472, !dbg !2111
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2111
  %6 = and i32 %5, 128, !dbg !2113
  %7 = icmp eq i32 %6, 0, !dbg !2114
  br i1 %7, label %8, label %14, !dbg !2115

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 128, !dbg !2116
  store i32 %9, ptr addrspace(271) %4, align 4, !dbg !2118
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1312, !dbg !2119
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2119
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2120
  %13 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2121
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %13) #6, !dbg !2122
  br label %14, !dbg !2123

14:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #6, !dbg !2124
  ret void, !dbg !2125
}

; Function Attrs: noimplicitfloat
declare !dbg !2126 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftRingShot_Nop() local_unnamed_addr #4 !dbg !2127 {
  ret void, !dbg !2130
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShotMgr_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2131 {
    #dbg_value(ptr %0, !2133, !DIExpression(), !2136)
    #dbg_value(ptr %1, !2134, !DIExpression(), !2136)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2137
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2138
    #dbg_value(ptr addrspace(271) %4, !2135, !DIExpression(), !2136)
  tail call void @EftShot_Nop(i32 noundef 804) #6, !dbg !2139
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2140
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 804) #6, !dbg !2141
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2142
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2143
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !2144
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2144
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2145
  tail call void @EftEmit_LoadSet(ptr noundef %1, ptr noundef %8, i32 noundef 0, ptr noundef %11, i32 noundef 0, i32 noundef 4) #6, !dbg !2146
  tail call void @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 3776) #6, !dbg !2147
  ret void, !dbg !2148
}

; Function Attrs: noimplicitfloat
declare !dbg !2149 dso_local void @EftShot_Nop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2150 dso_local void @EftEmit_LoadSet(ptr noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2154 dso_local void @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShotMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2157 {
    #dbg_value(ptr %0, !2159, !DIExpression(), !2161)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2162
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2163
    #dbg_value(ptr addrspace(271) %3, !2160, !DIExpression(), !2161)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2164
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2165
  tail call void @EftEmit_FreeSet(ptr noundef %5) #6, !dbg !2166
  ret void, !dbg !2167
}

; Function Attrs: noimplicitfloat
declare !dbg !2168 dso_local void @EftEmit_FreeSet(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRingShotMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2169 {
    #dbg_value(ptr %0, !2171, !DIExpression(), !2173)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2174
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2175
    #dbg_value(ptr addrspace(271) %3, !2172, !DIExpression(), !2173)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2176
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2177
  tail call void @EftEmit_BeginFrame(ptr noundef %5) #6, !dbg !2178
  ret void, !dbg !2179
}

; Function Attrs: noimplicitfloat
declare !dbg !2180 dso_local void @EftEmit_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftRingShotMgr_Reset() local_unnamed_addr #4 !dbg !2181 {
  ret void, !dbg !2182
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.smax.i16(i16, i16) #5

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!24, !25, !26, !27, !28, !29, !30}
!llvm.ident = !{!31}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_l_b.c", directory: "/src")
!2 = !{!3, !6, !23}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRingShotPath", file: !8, line: 106, baseType: !9)
!8 = !DIFile(filename: "src/battle/eft_l_b.c", directory: "/src")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRingShotPath", file: !8, line: 101, size: 512, elements: !10)
!10 = !{!11, !20, !21, !22}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !9, file: !8, line: 102, baseType: !12, size: 128, align: 128)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVec", file: !13, line: 28, baseType: !14)
!13 = !DIFile(filename: "include/battle/eft_l.h", directory: "/src")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVec", file: !13, line: 26, size: 128, align: 128, elements: !15)
!15 = !{!16, !17, !18, !19}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !14, file: !13, line: 27, baseType: !3, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !14, file: !13, line: 27, baseType: !3, size: 32, offset: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !14, file: !13, line: 27, baseType: !3, size: 32, offset: 64)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !14, file: !13, line: 27, baseType: !3, size: 32, offset: 96)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !9, file: !8, line: 103, baseType: !12, size: 128, align: 128, offset: 128)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !9, file: !8, line: 104, baseType: !12, size: 128, align: 128, offset: 256)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !9, file: !8, line: 105, baseType: !12, size: 128, align: 128, offset: 384)
!23 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!24 = !{i32 7, !"Dwarf Version", i32 4}
!25 = !{i32 2, !"Debug Info Version", i32 3}
!26 = !{i32 1, !"wchar_size", i32 2}
!27 = !{i32 8, !"PIC Level", i32 2}
!28 = !{i32 7, !"uwtable", i32 2}
!29 = !{i32 1, !"MaxTLSAlign", i32 65536}
!30 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!31 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!32 = distinct !DISubprogram(name: "EftRingShot_AllocShot", scope: !8, file: !8, line: 118, type: !33, scopeLine: 118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !227, keyInstructions: true)
!33 = !DISubroutineType(types: !34)
!34 = !{!35, !68}
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRingShotOne", file: !13, line: 213, baseType: !37)
!37 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRingShotOne", file: !13, line: 200, size: 896, elements: !38)
!38 = !{!39, !48, !49, !50, !51, !52, !54, !57, !58, !59, !60, !62}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !37, file: !13, line: 201, baseType: !40, size: 128)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !41, line: 13, baseType: !42)
!41 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !41, line: 8, size: 128, elements: !43)
!43 = !{!44, !45, !46, !47}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !42, file: !41, line: 9, baseType: !5, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !42, file: !41, line: 10, baseType: !5, size: 32, offset: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !42, file: !41, line: 11, baseType: !5, size: 32, offset: 64)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !42, file: !41, line: 12, baseType: !5, size: 32, offset: 96)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !37, file: !13, line: 202, baseType: !40, size: 128, offset: 128)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !37, file: !13, line: 203, baseType: !40, size: 128, offset: 256)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "home", scope: !37, file: !13, line: 204, baseType: !40, size: 128, offset: 384)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "from", scope: !37, file: !13, line: 205, baseType: !40, size: 128, offset: 512)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !37, file: !13, line: 206, baseType: !53, size: 32, offset: 640)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !23)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !37, file: !13, line: 207, baseType: !55, size: 32, offset: 672)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !56)
!56 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !37, file: !13, line: 208, baseType: !3, size: 32, offset: 704)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !37, file: !13, line: 209, baseType: !3, size: 32, offset: 736)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "slideTime", scope: !37, file: !13, line: 210, baseType: !3, size: 32, offset: 768)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "shot", scope: !37, file: !13, line: 211, baseType: !61, size: 32, offset: 800)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk68", scope: !37, file: !13, line: 212, baseType: !63, size: 64, offset: 832)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 64, elements: !66)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !65)
!65 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!66 = !{!67}
!67 = !DISubrange(count: 8)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRingShot", file: !13, line: 253, baseType: !70)
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRingShot", file: !13, line: 216, size: 30208, elements: !71)
!71 = !{!72, !80, !81, !85, !89, !90, !94, !95, !99, !147, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !224, !225, !226}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "inst", scope: !70, file: !13, line: 217, baseType: !73, size: 5728)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModelInst", file: !13, line: 86, baseType: !74)
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModelInst", file: !13, line: 84, size: 5728, elements: !75)
!75 = !{!76}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !74, file: !13, line: 85, baseType: !77, size: 5728)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 5728, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 716)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk2CC", scope: !70, file: !13, line: 218, baseType: !55, size: 32, offset: 5728)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk2D0", scope: !70, file: !13, line: 219, baseType: !82, size: 256, offset: 5760)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 256, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 32)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk2F0", scope: !70, file: !13, line: 220, baseType: !86, size: 384, offset: 6016)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 384, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 48)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !70, file: !13, line: 221, baseType: !55, size: 32, offset: 6400)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk324", scope: !70, file: !13, line: 222, baseType: !91, size: 96, offset: 6432)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 96, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 12)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk330", scope: !70, file: !13, line: 223, baseType: !40, size: 128, offset: 6528)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk340", scope: !70, file: !13, line: 224, baseType: !96, size: 3840, offset: 6656)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 3840, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 480)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !70, file: !13, line: 225, baseType: !100, size: 32, offset: 10496)
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModel", file: !13, line: 115, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModel", file: !13, line: 109, size: 6368, elements: !103)
!103 = !{!104, !106, !107, !126, !146}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !102, file: !13, line: 110, baseType: !105, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !102, file: !13, line: 111, baseType: !55, size: 32, offset: 32)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !102, file: !13, line: 112, baseType: !108, size: 32, offset: 64)
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 32)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModelNode", file: !13, line: 100, baseType: !110)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModelNode", file: !13, line: 94, size: 512, elements: !111)
!111 = !{!112, !116, !117, !121, !122}
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !110, file: !13, line: 95, baseType: !113, size: 72)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 72, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 9)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !110, file: !13, line: 96, baseType: !64, size: 8, offset: 72)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !110, file: !13, line: 97, baseType: !118, size: 112, offset: 80)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 112, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 14)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !110, file: !13, line: 98, baseType: !3, size: 32, offset: 192)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !110, file: !13, line: 99, baseType: !123, size: 288, offset: 224)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 288, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 36)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !102, file: !13, line: 113, baseType: !127, size: 2432, offset: 96)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !128, size: 2432, elements: !144)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModelPart", file: !13, line: 107, baseType: !129)
!129 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModelPart", file: !13, line: 102, size: 128, elements: !130)
!130 = !{!131, !138, !139, !140}
!131 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !129, file: !13, line: 103, baseType: !132, size: 32)
!132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 32)
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModelPartDef", file: !13, line: 92, baseType: !134)
!134 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModelPartDef", file: !13, line: 89, size: 16, elements: !135)
!135 = !{!136, !137}
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !134, file: !13, line: 90, baseType: !64, size: 8)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !134, file: !13, line: 91, baseType: !64, size: 8, offset: 8)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !129, file: !13, line: 104, baseType: !55, size: 32, offset: 32)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !129, file: !13, line: 105, baseType: !64, size: 8, offset: 64)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !129, file: !13, line: 106, baseType: !141, size: 56, offset: 72)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 56, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 7)
!144 = !{!145}
!145 = !DISubrange(count: 19)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !102, file: !13, line: 114, baseType: !96, size: 3840, offset: 2528)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !70, file: !13, line: 226, baseType: !148, size: 32, offset: 10528)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 32)
!149 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTechArg", file: !13, line: 81, baseType: !150)
!150 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTechArg", file: !13, line: 74, size: 320, elements: !151)
!151 = !{!152, !153, !154, !158, !160, !161}
!152 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !150, file: !13, line: 75, baseType: !55, size: 32)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !150, file: !13, line: 76, baseType: !55, size: 32, offset: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !150, file: !13, line: 77, baseType: !155, size: 160, offset: 64)
!155 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 160, elements: !156)
!156 = !{!157}
!157 = !DISubrange(count: 20)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !150, file: !13, line: 78, baseType: !159, size: 32, offset: 224)
!159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !150, file: !13, line: 79, baseType: !55, size: 32, offset: 256)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !150, file: !13, line: 80, baseType: !162, size: 32, offset: 288)
!162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !163, size: 32)
!163 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTechDef", file: !13, line: 71, baseType: !164)
!164 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTechDef", file: !13, line: 48, size: 1056, elements: !165)
!165 = !{!166, !169, !170, !173, !177, !178, !179, !183, !184, !185, !186, !187, !188, !189, !190, !191, !195, !197, !199}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !164, file: !13, line: 49, baseType: !167, size: 16)
!167 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !168)
!168 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !164, file: !13, line: 50, baseType: !167, size: 16, offset: 16)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !164, file: !13, line: 51, baseType: !171, size: 8, offset: 32)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !172)
!172 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !164, file: !13, line: 53, baseType: !174, size: 24, offset: 40)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 24, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 3)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "hitShape", scope: !164, file: !13, line: 54, baseType: !171, size: 8, offset: 64)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !164, file: !13, line: 56, baseType: !171, size: 8, offset: 72)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !164, file: !13, line: 57, baseType: !180, size: 240, offset: 80)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 240, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 30)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !164, file: !13, line: 58, baseType: !55, size: 32, offset: 320)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !164, file: !13, line: 59, baseType: !55, size: 32, offset: 352)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !164, file: !13, line: 60, baseType: !3, size: 32, offset: 384)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !164, file: !13, line: 61, baseType: !3, size: 32, offset: 416)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !164, file: !13, line: 62, baseType: !3, size: 32, offset: 448)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !164, file: !13, line: 63, baseType: !53, size: 32, offset: 480)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !164, file: !13, line: 65, baseType: !55, size: 32, offset: 512)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !164, file: !13, line: 66, baseType: !167, size: 16, offset: 544)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "unk46", scope: !164, file: !13, line: 67, baseType: !192, size: 144, offset: 560)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 144, elements: !193)
!193 = !{!194}
!194 = !DISubrange(count: 18)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !164, file: !13, line: 68, baseType: !196, size: 64, offset: 704)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !171, size: 64, elements: !66)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !164, file: !13, line: 69, baseType: !198, size: 256, offset: 768)
!198 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 256, elements: !66)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !164, file: !13, line: 70, baseType: !167, size: 16, offset: 1024)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "unk528", scope: !70, file: !13, line: 227, baseType: !63, size: 64, offset: 10560)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !70, file: !13, line: 228, baseType: !40, size: 128, offset: 10624)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !70, file: !13, line: 229, baseType: !40, size: 128, offset: 10752)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !70, file: !13, line: 230, baseType: !40, size: 128, offset: 10880)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !70, file: !13, line: 231, baseType: !40, size: 128, offset: 11008)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !70, file: !13, line: 232, baseType: !40, size: 128, offset: 11136)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "path0", scope: !70, file: !13, line: 233, baseType: !40, size: 128, offset: 11264)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "path1", scope: !70, file: !13, line: 234, baseType: !40, size: 128, offset: 11392)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "path2", scope: !70, file: !13, line: 235, baseType: !40, size: 128, offset: 11520)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "path3", scope: !70, file: !13, line: 236, baseType: !40, size: 128, offset: 11648)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !70, file: !13, line: 237, baseType: !53, size: 32, offset: 11776)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !70, file: !13, line: 238, baseType: !55, size: 32, offset: 11808)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !70, file: !13, line: 239, baseType: !3, size: 32, offset: 11840)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unk5CC", scope: !70, file: !13, line: 240, baseType: !3, size: 32, offset: 11872)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !70, file: !13, line: 241, baseType: !3, size: 32, offset: 11904)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "drawSize", scope: !70, file: !13, line: 242, baseType: !3, size: 32, offset: 11936)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "hitSize", scope: !70, file: !13, line: 243, baseType: !3, size: 32, offset: 11968)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "unk5DC", scope: !70, file: !13, line: 244, baseType: !3, size: 32, offset: 12000)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !70, file: !13, line: 245, baseType: !3, size: 32, offset: 12032)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !70, file: !13, line: 246, baseType: !3, size: 32, offset: 12064)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "pathTime", scope: !70, file: !13, line: 247, baseType: !3, size: 32, offset: 12096)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "unk5EC", scope: !70, file: !13, line: 248, baseType: !3, size: 32, offset: 12128)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "shot", scope: !70, file: !13, line: 249, baseType: !223, size: 17920, offset: 12160)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 17920, elements: !156)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "fired", scope: !70, file: !13, line: 250, baseType: !55, size: 32, offset: 30080)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !70, file: !13, line: 251, baseType: !55, size: 32, offset: 30112)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "unkEB8", scope: !70, file: !13, line: 252, baseType: !63, size: 64, offset: 30144)
!227 = !{!228, !229, !231, !232}
!228 = !DILocalVariable(name: "w", arg: 1, scope: !32, file: !8, line: 118, type: !68)
!229 = !DILocalVariable(name: "shot", scope: !32, file: !8, line: 119, type: !230)
!230 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!231 = !DILocalVariable(name: "found", scope: !32, file: !8, line: 120, type: !230)
!232 = !DILocalVariable(name: "i", scope: !32, file: !8, line: 121, type: !55)
!233 = !DILocation(line: 0, scope: !32)
!234 = !DILocation(line: 119, column: 47, scope: !32)
!235 = !DILocation(line: 119, column: 44, scope: !32, atomGroup: 1, atomRank: 2)
!236 = !DILocation(line: 125, column: 19, scope: !237)
!237 = distinct !DILexicalBlock(scope: !238, file: !8, line: 125, column: 13)
!238 = distinct !DILexicalBlock(scope: !32, file: !8, line: 123, column: 20)
!239 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 7, atomRank: 2)
!240 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 7, atomRank: 1)
!241 = !DILocation(line: 127, column: 20, scope: !242)
!242 = distinct !DILexicalBlock(scope: !237, file: !8, line: 125, column: 30)
!243 = !DILocation(line: 127, column: 13, scope: !242)
!244 = !DILocation(line: 128, column: 13, scope: !242, atomGroup: 9, atomRank: 1)
!245 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 10, atomRank: 2)
!246 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 131, atomRank: 2)
!247 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 131, atomRank: 1)
!248 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 133, atomRank: 2)
!249 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 136, atomRank: 2)
!250 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 136, atomRank: 1)
!251 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 138, atomRank: 2)
!252 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 141, atomRank: 2)
!253 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 141, atomRank: 1)
!254 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 143, atomRank: 2)
!255 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 146, atomRank: 2)
!256 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 146, atomRank: 1)
!257 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 148, atomRank: 2)
!258 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 151, atomRank: 2)
!259 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 151, atomRank: 1)
!260 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 153, atomRank: 2)
!261 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 156, atomRank: 2)
!262 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 156, atomRank: 1)
!263 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 158, atomRank: 2)
!264 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 161, atomRank: 2)
!265 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 161, atomRank: 1)
!266 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 163, atomRank: 2)
!267 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 166, atomRank: 2)
!268 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 166, atomRank: 1)
!269 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 168, atomRank: 2)
!270 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 171, atomRank: 2)
!271 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 171, atomRank: 1)
!272 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 173, atomRank: 2)
!273 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 176, atomRank: 2)
!274 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 176, atomRank: 1)
!275 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 178, atomRank: 2)
!276 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 181, atomRank: 2)
!277 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 181, atomRank: 1)
!278 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 183, atomRank: 2)
!279 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 186, atomRank: 2)
!280 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 186, atomRank: 1)
!281 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 188, atomRank: 2)
!282 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 191, atomRank: 2)
!283 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 191, atomRank: 1)
!284 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 193, atomRank: 2)
!285 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 196, atomRank: 2)
!286 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 196, atomRank: 1)
!287 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 198, atomRank: 2)
!288 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 201, atomRank: 2)
!289 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 201, atomRank: 1)
!290 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 203, atomRank: 2)
!291 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 206, atomRank: 2)
!292 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 206, atomRank: 1)
!293 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 208, atomRank: 2)
!294 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 211, atomRank: 2)
!295 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 211, atomRank: 1)
!296 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 213, atomRank: 2)
!297 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 216, atomRank: 2)
!298 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 216, atomRank: 1)
!299 = !DILocation(line: 130, column: 13, scope: !238, atomGroup: 218, atomRank: 2)
!300 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 221, atomRank: 2)
!301 = !DILocation(line: 125, column: 24, scope: !237, atomGroup: 221, atomRank: 1)
!302 = !DILocation(line: 132, column: 12, scope: !32, atomGroup: 12, atomRank: 2)
!303 = !DILocation(line: 132, column: 5, scope: !32, atomGroup: 12, atomRank: 1)
!304 = !DISubprogram(name: "memset", scope: !8, file: !8, line: 24, type: !305, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!305 = !DISubroutineType(types: !306)
!306 = !{!307, !307, !55, !53}
!307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!308 = distinct !DISubprogram(name: "EftRingShot_Fire", scope: !8, file: !8, line: 137, type: !309, scopeLine: 137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !331, keyInstructions: true)
!309 = !DISubroutineType(types: !310)
!310 = !{null, !55, !311, !55, !55, !55}
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !312, size: 64)
!312 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTask", file: !13, line: 45, baseType: !313)
!313 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTask", file: !13, line: 31, size: 512, elements: !314)
!314 = !{!315, !316, !317, !320, !321, !322, !323, !324, !325, !329, !330}
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !313, file: !13, line: 32, baseType: !64, size: 8)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !313, file: !13, line: 33, baseType: !64, size: 8, offset: 8)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !313, file: !13, line: 34, baseType: !318, size: 16, offset: 16)
!318 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !319)
!319 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !313, file: !13, line: 35, baseType: !53, size: 32, offset: 32)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !313, file: !13, line: 37, baseType: !318, size: 16, offset: 64)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !313, file: !13, line: 39, baseType: !318, size: 16, offset: 80)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !313, file: !13, line: 40, baseType: !55, size: 32, offset: 96)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "hitPos", scope: !313, file: !13, line: 41, baseType: !40, size: 128, offset: 128)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !313, file: !13, line: 42, baseType: !326, size: 192, offset: 256)
!326 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 192, elements: !327)
!327 = !{!328}
!328 = !DISubrange(count: 24)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !313, file: !13, line: 43, baseType: !61, size: 32, offset: 448)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !313, file: !13, line: 44, baseType: !55, size: 32, offset: 480)
!331 = !{!332, !333, !334, !335, !336, !337, !354, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !368, !373, !374, !375, !383, !384, !385, !386, !387, !388, !389, !391, !393, !394, !396, !397, !398, !399, !400, !401, !402, !404, !405, !406, !408, !409, !410, !412}
!332 = !DILocalVariable(name: "objId", arg: 1, scope: !308, file: !8, line: 137, type: !55)
!333 = !DILocalVariable(name: "task", arg: 2, scope: !308, file: !8, line: 137, type: !311)
!334 = !DILocalVariable(name: "node", arg: 3, scope: !308, file: !8, line: 137, type: !55)
!335 = !DILocalVariable(name: "arg3", arg: 4, scope: !308, file: !8, line: 137, type: !55)
!336 = !DILocalVariable(name: "volley", arg: 5, scope: !308, file: !8, line: 137, type: !55)
!337 = !DILocalVariable(name: "sarg", scope: !308, file: !8, line: 138, type: !338)
!338 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotArg", file: !13, line: 283, baseType: !339)
!339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotArg", file: !13, line: 270, size: 384, elements: !340)
!340 = !{!341, !342, !343, !344, !346, !347, !348, !349, !350, !351, !352, !353}
!341 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !339, file: !13, line: 271, baseType: !148, size: 32)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !339, file: !13, line: 272, baseType: !100, size: 32, offset: 32)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !339, file: !13, line: 273, baseType: !61, size: 32, offset: 64)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !339, file: !13, line: 274, baseType: !345, size: 32, offset: 96)
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !339, file: !13, line: 275, baseType: !345, size: 32, offset: 128)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !339, file: !13, line: 276, baseType: !55, size: 32, offset: 160)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !339, file: !13, line: 277, baseType: !55, size: 32, offset: 192)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !339, file: !13, line: 278, baseType: !55, size: 32, offset: 224)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !339, file: !13, line: 279, baseType: !55, size: 32, offset: 256)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !339, file: !13, line: 280, baseType: !3, size: 32, offset: 288)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !339, file: !13, line: 281, baseType: !3, size: 32, offset: 320)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !339, file: !13, line: 282, baseType: !3, size: 32, offset: 352)
!354 = !DILocalVariable(name: "w", scope: !308, file: !8, line: 139, type: !355)
!355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 32)
!356 = !DILocalVariable(name: "arg", scope: !308, file: !8, line: 140, type: !148)
!357 = !DILocalVariable(name: "def", scope: !308, file: !8, line: 141, type: !162)
!358 = !DILocalVariable(name: "count", scope: !308, file: !8, line: 142, type: !55)
!359 = !DILocalVariable(name: "i", scope: !308, file: !8, line: 143, type: !55)
!360 = !DILocalVariable(name: "t", scope: !308, file: !8, line: 144, type: !3)
!361 = !DILocalVariable(name: "h", scope: !308, file: !8, line: 145, type: !3)
!362 = !DILocalVariable(name: "scale", scope: !308, file: !8, line: 146, type: !3)
!363 = !DILocalVariable(name: "r", scope: !308, file: !8, line: 147, type: !3)
!364 = !DILocalVariable(name: "r0", scope: !308, file: !8, line: 148, type: !3)
!365 = !DILocalVariable(name: "shot", scope: !366, file: !8, line: 157, type: !230)
!366 = distinct !DILexicalBlock(scope: !367, file: !8, line: 156, column: 33)
!367 = distinct !DILexicalBlock(scope: !308, file: !8, line: 156, column: 5)
!368 = !DILocalVariable(name: "center", scope: !369, file: !8, line: 184, type: !40)
!369 = distinct !DILexicalBlock(scope: !370, file: !8, line: 183, column: 25)
!370 = distinct !DILexicalBlock(scope: !371, file: !8, line: 182, column: 30)
!371 = distinct !DILexicalBlock(scope: !372, file: !8, line: 159, column: 24)
!372 = distinct !DILexicalBlock(scope: !366, file: !8, line: 159, column: 13)
!373 = !DILocalVariable(name: "v", scope: !369, file: !8, line: 185, type: !40)
!374 = !DILocalVariable(name: "d", scope: !369, file: !8, line: 186, type: !40)
!375 = !DILocalVariable(name: "m", scope: !369, file: !8, line: 187, type: !376)
!376 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !41, line: 27, baseType: !377)
!377 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !41, line: 25, size: 512, elements: !378)
!378 = !{!379}
!379 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !377, file: !41, line: 26, baseType: !380, size: 512)
!380 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !381)
!381 = !{!382, !382}
!382 = !DISubrange(count: 4)
!383 = !DILocalVariable(name: "opp", scope: !369, file: !8, line: 188, type: !55)
!384 = !DILocalVariable(name: "half", scope: !369, file: !8, line: 189, type: !55)
!385 = !DILocalVariable(name: "inner", scope: !369, file: !8, line: 190, type: !55)
!386 = !DILocalVariable(name: "outer", scope: !369, file: !8, line: 191, type: !55)
!387 = !DILocalVariable(name: "home", scope: !369, file: !8, line: 192, type: !345)
!388 = !DILocalVariable(name: "from", scope: !369, file: !8, line: 193, type: !345)
!389 = !DILocalVariable(name: "__r2l1", scope: !390, file: !8, line: 233, type: !3)
!390 = distinct !DILexicalBlock(scope: !369, file: !8, line: 233, column: 22)
!391 = !DILocalVariable(name: "__r2l2", scope: !390, file: !8, line: 233, type: !392)
!392 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !376, size: 64)
!393 = !DILocalVariable(name: "__r2l3", scope: !390, file: !8, line: 233, type: !392)
!394 = !DILocalVariable(name: "m", scope: !395, file: !8, line: 258, type: !376)
!395 = distinct !DILexicalBlock(scope: !370, file: !8, line: 257, column: 25)
!396 = !DILocalVariable(name: "center", scope: !395, file: !8, line: 259, type: !40)
!397 = !DILocalVariable(name: "v", scope: !395, file: !8, line: 260, type: !40)
!398 = !DILocalVariable(name: "d", scope: !395, file: !8, line: 261, type: !40)
!399 = !DILocalVariable(name: "half", scope: !395, file: !8, line: 262, type: !55)
!400 = !DILocalVariable(name: "inner", scope: !395, file: !8, line: 263, type: !55)
!401 = !DILocalVariable(name: "outer", scope: !395, file: !8, line: 264, type: !55)
!402 = !DILocalVariable(name: "__r2l4", scope: !403, file: !8, line: 305, type: !3)
!403 = distinct !DILexicalBlock(scope: !395, file: !8, line: 305, column: 22)
!404 = !DILocalVariable(name: "__r2l5", scope: !403, file: !8, line: 305, type: !392)
!405 = !DILocalVariable(name: "__r2l6", scope: !403, file: !8, line: 305, type: !392)
!406 = !DILocalVariable(name: "m", scope: !407, file: !8, line: 328, type: !376)
!407 = distinct !DILexicalBlock(scope: !370, file: !8, line: 327, column: 25)
!408 = !DILocalVariable(name: "v", scope: !407, file: !8, line: 329, type: !40)
!409 = !DILocalVariable(name: "three", scope: !407, file: !8, line: 330, type: !55)
!410 = !DILocalVariable(name: "__r2l7", scope: !411, file: !8, line: 333, type: !345)
!411 = distinct !DILexicalBlock(scope: !407, file: !8, line: 333, column: 22)
!412 = !DILocalVariable(name: "__r2l8", scope: !411, file: !8, line: 333, type: !55)
!413 = distinct !DIAssignID()
!414 = !DILocation(line: 0, scope: !308)
!415 = distinct !DIAssignID()
!416 = !DILocation(line: 0, scope: !369)
!417 = distinct !DIAssignID()
!418 = distinct !DIAssignID()
!419 = distinct !DIAssignID()
!420 = distinct !DIAssignID()
!421 = !DILocation(line: 0, scope: !395)
!422 = distinct !DIAssignID()
!423 = distinct !DIAssignID()
!424 = distinct !DIAssignID()
!425 = distinct !DIAssignID()
!426 = !DILocation(line: 0, scope: !407)
!427 = distinct !DIAssignID()
!428 = !DILocation(line: 138, column: 5, scope: !308)
!429 = !DILocation(line: 139, column: 44, scope: !308)
!430 = !DILocation(line: 139, column: 44, scope: !308, atomGroup: 1, atomRank: 2)
!431 = !DILocation(line: 140, column: 42, scope: !308)
!432 = !DILocation(line: 140, column: 42, scope: !308, atomGroup: 2, atomRank: 2)
!433 = !DILocation(line: 141, column: 44, scope: !308)
!434 = !DILocation(line: 141, column: 44, scope: !308, atomGroup: 3, atomRank: 2)
!435 = !DILocation(line: 150, column: 9, scope: !436, atomGroup: 5, atomRank: 2)
!436 = distinct !DILexicalBlock(scope: !308, file: !8, line: 150, column: 9)
!437 = !DILocation(line: 150, column: 9, scope: !436, atomGroup: 5, atomRank: 1)
!438 = !DILocation(line: 151, column: 22, scope: !439)
!439 = distinct !DILexicalBlock(scope: !436, file: !8, line: 150, column: 17)
!440 = !DILocation(line: 151, column: 22, scope: !439, atomGroup: 6, atomRank: 3)
!441 = !DILocation(line: 152, column: 19, scope: !442, atomGroup: 7, atomRank: 1)
!442 = distinct !DILexicalBlock(scope: !439, file: !8, line: 152, column: 13)
!443 = !DILocation(line: 155, column: 5, scope: !439)
!444 = !DILocation(line: 156, column: 5, scope: !308, atomGroup: 227, atomRank: 1)
!445 = !DILocation(line: 157, column: 48, scope: !366, atomGroup: 12, atomRank: 3)
!446 = !DILocation(line: 157, column: 48, scope: !366, atomGroup: 12, atomRank: 2)
!447 = !DILocation(line: 0, scope: !366)
!448 = !DILocation(line: 159, column: 18, scope: !372, atomGroup: 13, atomRank: 2)
!449 = !DILocation(line: 159, column: 18, scope: !372, atomGroup: 13, atomRank: 1)
!450 = !DILocation(line: 160, column: 27, scope: !371)
!451 = !DILocation(line: 160, column: 32, scope: !371)
!452 = !DILocation(line: 162, column: 25, scope: !371, atomGroup: 15, atomRank: 2)
!453 = !DILocation(line: 162, column: 62, scope: !371, atomGroup: 15, atomRank: 2)
!454 = !DILocation(line: 162, column: 70, scope: !371, atomGroup: 15, atomRank: 2)
!455 = !DILocation(line: 162, column: 80, scope: !371, atomGroup: 15, atomRank: 2)
!456 = !DILocation(line: 162, column: 105, scope: !371, atomGroup: 15, atomRank: 2)
!457 = !DILocation(line: 162, column: 118, scope: !371, atomGroup: 15, atomRank: 2)
!458 = !DILocation(line: 161, column: 20, scope: !371, atomGroup: 15, atomRank: 1)
!459 = distinct !DIAssignID()
!460 = distinct !DIAssignID()
!461 = distinct !DIAssignID()
!462 = distinct !DIAssignID()
!463 = distinct !DIAssignID()
!464 = distinct !DIAssignID()
!465 = distinct !DIAssignID()
!466 = distinct !DIAssignID()
!467 = distinct !DIAssignID()
!468 = distinct !DIAssignID()
!469 = distinct !DIAssignID()
!470 = distinct !DIAssignID()
!471 = !DILocation(line: 164, column: 19, scope: !371)
!472 = !DILocation(line: 164, column: 25, scope: !371, atomGroup: 16, atomRank: 1)
!473 = !DILocation(line: 165, column: 23, scope: !371)
!474 = !DILocation(line: 165, column: 13, scope: !371)
!475 = !DILocation(line: 166, column: 24, scope: !371, atomGroup: 17, atomRank: 2)
!476 = !DILocation(line: 166, column: 13, scope: !371, atomGroup: 17, atomRank: 1)
!477 = !DILocation(line: 169, column: 53, scope: !478)
!478 = distinct !DILexicalBlock(scope: !371, file: !8, line: 166, column: 30)
!479 = !DILocation(line: 169, column: 21, scope: !478)
!480 = !DILocation(line: 170, column: 28, scope: !481)
!481 = distinct !DILexicalBlock(scope: !478, file: !8, line: 170, column: 25)
!482 = !DILocation(line: 170, column: 34, scope: !481, atomGroup: 18, atomRank: 2)
!483 = !DILocation(line: 170, column: 34, scope: !481, atomGroup: 18, atomRank: 1)
!484 = !DILocation(line: 160, column: 17, scope: !371)
!485 = !DILocation(line: 160, column: 38, scope: !371, atomGroup: 14, atomRank: 2)
!486 = !DILocation(line: 175, column: 32, scope: !478, atomGroup: 21, atomRank: 1)
!487 = distinct !DIAssignID()
!488 = !DILocation(line: 176, column: 21, scope: !478)
!489 = !DILocation(line: 177, column: 29, scope: !490)
!490 = distinct !DILexicalBlock(scope: !478, file: !8, line: 177, column: 25)
!491 = !DILocation(line: 177, column: 33, scope: !490, atomGroup: 22, atomRank: 2)
!492 = !DILocation(line: 177, column: 25, scope: !490, atomGroup: 22, atomRank: 1)
!493 = !DILocation(line: 0, scope: !478)
!494 = !DILocation(line: 182, column: 24, scope: !371, atomGroup: 25, atomRank: 2)
!495 = !DILocation(line: 182, column: 13, scope: !371, atomGroup: 25, atomRank: 1)
!496 = !DILocation(line: 184, column: 21, scope: !369)
!497 = !DILocation(line: 185, column: 21, scope: !369)
!498 = !DILocation(line: 186, column: 21, scope: !369)
!499 = !DILocation(line: 187, column: 21, scope: !369)
!500 = !DILocation(line: 197, column: 60, scope: !369)
!501 = !DILocation(line: 197, column: 27, scope: !369, atomGroup: 28, atomRank: 2)
!502 = !DILocation(line: 198, column: 31, scope: !369)
!503 = !DILocation(line: 198, column: 37, scope: !369, atomGroup: 29, atomRank: 2)
!504 = !DILocation(line: 200, column: 29, scope: !369)
!505 = !DILocation(line: 200, column: 39, scope: !369, atomGroup: 31, atomRank: 3)
!506 = !DILocation(line: 200, column: 29, scope: !369, atomGroup: 31, atomRank: 2)
!507 = !DILocation(line: 202, column: 31, scope: !508, atomGroup: 32, atomRank: 1)
!508 = distinct !DILexicalBlock(scope: !369, file: !8, line: 202, column: 25)
!509 = !DILocation(line: 205, column: 21, scope: !369)
!510 = !DILocation(line: 206, column: 29, scope: !369, atomGroup: 34, atomRank: 2)
!511 = !DILocation(line: 207, column: 34, scope: !369, atomGroup: 35, atomRank: 2)
!512 = !DILocation(line: 208, column: 31, scope: !513, atomGroup: 36, atomRank: 2)
!513 = distinct !DILexicalBlock(scope: !369, file: !8, line: 208, column: 25)
!514 = !DILocation(line: 208, column: 31, scope: !513, atomGroup: 36, atomRank: 1)
!515 = !DILocation(line: 211, column: 21, scope: !369)
!516 = !DILocation(line: 212, column: 21, scope: !369)
!517 = !DILocation(line: 213, column: 28, scope: !518)
!518 = distinct !DILexicalBlock(scope: !369, file: !8, line: 213, column: 25)
!519 = !DILocation(line: 213, column: 34, scope: !518, atomGroup: 38, atomRank: 2)
!520 = !DILocation(line: 213, column: 34, scope: !518, atomGroup: 38, atomRank: 1)
!521 = !DILocation(line: 214, column: 38, scope: !522, atomGroup: 39, atomRank: 2)
!522 = distinct !DILexicalBlock(scope: !523, file: !8, line: 214, column: 29)
!523 = distinct !DILexicalBlock(scope: !518, file: !8, line: 213, column: 42)
!524 = !DILocation(line: 214, column: 38, scope: !522, atomGroup: 39, atomRank: 1)
!525 = !DILocation(line: 217, column: 33, scope: !526)
!526 = distinct !DILexicalBlock(scope: !522, file: !8, line: 214, column: 47)
!527 = !DILocation(line: 217, column: 49, scope: !526)
!528 = !DILocation(line: 217, column: 47, scope: !526)
!529 = !DILocation(line: 218, column: 25, scope: !526)
!530 = !DILocation(line: 220, column: 48, scope: !531)
!531 = distinct !DILexicalBlock(scope: !522, file: !8, line: 218, column: 32)
!532 = !DILocation(line: 220, column: 33, scope: !531)
!533 = !DILocation(line: 220, column: 59, scope: !531)
!534 = !DILocation(line: 220, column: 57, scope: !531)
!535 = !DILocation(line: 223, column: 38, scope: !536)
!536 = distinct !DILexicalBlock(scope: !537, file: !8, line: 223, column: 29)
!537 = distinct !DILexicalBlock(scope: !518, file: !8, line: 222, column: 28)
!538 = !DILocation(line: 223, column: 45, scope: !536, atomGroup: 45, atomRank: 2)
!539 = !DILocation(line: 223, column: 45, scope: !536, atomGroup: 45, atomRank: 1)
!540 = !DILocation(line: 226, column: 55, scope: !541)
!541 = distinct !DILexicalBlock(scope: !536, file: !8, line: 223, column: 54)
!542 = !DILocation(line: 226, column: 33, scope: !541)
!543 = !DILocation(line: 226, column: 62, scope: !541)
!544 = !DILocation(line: 226, column: 60, scope: !541)
!545 = !DILocation(line: 227, column: 25, scope: !541)
!546 = !DILocation(line: 229, column: 48, scope: !547)
!547 = distinct !DILexicalBlock(scope: !536, file: !8, line: 227, column: 32)
!548 = !DILocation(line: 229, column: 65, scope: !547)
!549 = !DILocation(line: 229, column: 33, scope: !547)
!550 = !DILocation(line: 229, column: 72, scope: !547)
!551 = !DILocation(line: 229, column: 70, scope: !547)
!552 = !DILocation(line: 0, scope: !518)
!553 = !DILocation(line: 232, column: 35, scope: !369, atomGroup: 51, atomRank: 2)
!554 = !DILocation(line: 233, column: 46, scope: !390, atomGroup: 52, atomRank: 2)
!555 = !DILocation(line: 0, scope: !390)
!556 = !DILocation(line: 233, column: 123, scope: !390)
!557 = !DILocation(line: 234, column: 21, scope: !369)
!558 = !DILocation(line: 236, column: 35, scope: !369, atomGroup: 56, atomRank: 2)
!559 = !DILocation(line: 237, column: 21, scope: !369)
!560 = !DILocation(line: 238, column: 39, scope: !369)
!561 = !DILocation(line: 238, column: 44, scope: !369)
!562 = !DILocation(line: 238, column: 25, scope: !369, atomGroup: 57, atomRank: 2)
!563 = !DILocation(line: 239, column: 21, scope: !369)
!564 = !DILocation(line: 240, column: 21, scope: !369)
!565 = !DILocation(line: 241, column: 21, scope: !369)
!566 = !DILocation(line: 242, column: 34, scope: !369)
!567 = !DILocation(line: 242, column: 50, scope: !369)
!568 = !DILocation(line: 242, column: 25, scope: !369)
!569 = !DILocation(line: 242, column: 25, scope: !369, atomGroup: 58, atomRank: 2)
!570 = !DILocation(line: 242, column: 25, scope: !369, atomGroup: 58, atomRank: 1)
!571 = distinct !DIAssignID()
!572 = !DILocation(line: 243, column: 34, scope: !369)
!573 = !DILocation(line: 243, column: 50, scope: !369)
!574 = !DILocation(line: 243, column: 25, scope: !369)
!575 = !DILocation(line: 243, column: 25, scope: !369, atomGroup: 59, atomRank: 2)
!576 = !DILocation(line: 243, column: 25, scope: !369, atomGroup: 59, atomRank: 1)
!577 = distinct !DIAssignID()
!578 = !DILocation(line: 244, column: 25, scope: !369)
!579 = !DILocation(line: 244, column: 25, scope: !369, atomGroup: 60, atomRank: 2)
!580 = !DILocation(line: 244, column: 25, scope: !369, atomGroup: 60, atomRank: 1)
!581 = distinct !DIAssignID()
!582 = !DILocation(line: 245, column: 30, scope: !369)
!583 = !DILocation(line: 245, column: 21, scope: !369)
!584 = !DILocation(line: 246, column: 21, scope: !369)
!585 = !DILocation(line: 247, column: 35, scope: !369)
!586 = !DILocation(line: 247, column: 52, scope: !369, atomGroup: 61, atomRank: 2)
!587 = !DILocation(line: 247, column: 27, scope: !369)
!588 = !DILocation(line: 247, column: 33, scope: !369, atomGroup: 61, atomRank: 1)
!589 = !DILocation(line: 248, column: 28, scope: !369)
!590 = !DILocation(line: 248, column: 51, scope: !369)
!591 = !DILocation(line: 248, column: 25, scope: !369)
!592 = !DILocation(line: 248, column: 25, scope: !369, atomGroup: 62, atomRank: 2)
!593 = !DILocation(line: 248, column: 25, scope: !369, atomGroup: 62, atomRank: 1)
!594 = distinct !DIAssignID()
!595 = !DILocation(line: 249, column: 30, scope: !369)
!596 = !DILocation(line: 249, column: 21, scope: !369)
!597 = !DILocation(line: 250, column: 50, scope: !369)
!598 = !DILocation(line: 250, column: 39, scope: !369)
!599 = !DILocation(line: 250, column: 79, scope: !369)
!600 = !DILocation(line: 250, column: 72, scope: !369, atomGroup: 63, atomRank: 2)
!601 = !DILocation(line: 250, column: 27, scope: !369)
!602 = !DILocation(line: 251, column: 41, scope: !603, atomGroup: 64, atomRank: 2)
!603 = distinct !DILexicalBlock(scope: !369, file: !8, line: 251, column: 25)
!604 = !DILocation(line: 251, column: 41, scope: !603, atomGroup: 64, atomRank: 1)
!605 = !DILocation(line: 254, column: 27, scope: !369)
!606 = !DILocation(line: 254, column: 32, scope: !369, atomGroup: 66, atomRank: 1)
!607 = !DILocation(line: 256, column: 17, scope: !370)
!608 = !DILocation(line: 258, column: 21, scope: !395)
!609 = !DILocation(line: 259, column: 21, scope: !395)
!610 = !DILocation(line: 260, column: 21, scope: !395)
!611 = !DILocation(line: 261, column: 21, scope: !395)
!612 = !DILocation(line: 262, column: 35, scope: !395)
!613 = !DILocation(line: 262, column: 41, scope: !395, atomGroup: 68, atomRank: 2)
!614 = !DILocation(line: 268, column: 29, scope: !395)
!615 = !DILocation(line: 268, column: 39, scope: !395, atomGroup: 71, atomRank: 3)
!616 = !DILocation(line: 268, column: 29, scope: !395, atomGroup: 71, atomRank: 2)
!617 = !DILocation(line: 270, column: 31, scope: !618, atomGroup: 72, atomRank: 1)
!618 = distinct !DILexicalBlock(scope: !395, file: !8, line: 270, column: 25)
!619 = !DILocation(line: 273, column: 48, scope: !395)
!620 = !DILocation(line: 273, column: 21, scope: !395)
!621 = !DILocation(line: 274, column: 34, scope: !395, atomGroup: 74, atomRank: 2)
!622 = !DILocation(line: 275, column: 56, scope: !395)
!623 = !DILocation(line: 275, column: 29, scope: !395, atomGroup: 75, atomRank: 2)
!624 = !DILocation(line: 276, column: 31, scope: !625, atomGroup: 76, atomRank: 2)
!625 = distinct !DILexicalBlock(scope: !395, file: !8, line: 276, column: 25)
!626 = !DILocation(line: 276, column: 31, scope: !625, atomGroup: 76, atomRank: 1)
!627 = !DILocation(line: 279, column: 21, scope: !395)
!628 = !DILocation(line: 280, column: 21, scope: !395)
!629 = !DILocation(line: 281, column: 28, scope: !630)
!630 = distinct !DILexicalBlock(scope: !395, file: !8, line: 281, column: 25)
!631 = !DILocation(line: 281, column: 34, scope: !630, atomGroup: 78, atomRank: 2)
!632 = !DILocation(line: 281, column: 34, scope: !630, atomGroup: 78, atomRank: 1)
!633 = !DILocation(line: 282, column: 38, scope: !634, atomGroup: 79, atomRank: 2)
!634 = distinct !DILexicalBlock(scope: !635, file: !8, line: 282, column: 29)
!635 = distinct !DILexicalBlock(scope: !630, file: !8, line: 281, column: 42)
!636 = !DILocation(line: 282, column: 38, scope: !634, atomGroup: 79, atomRank: 1)
!637 = !DILocation(line: 285, column: 33, scope: !638)
!638 = distinct !DILexicalBlock(scope: !634, file: !8, line: 282, column: 47)
!639 = !DILocation(line: 285, column: 49, scope: !638)
!640 = !DILocation(line: 285, column: 47, scope: !638)
!641 = !DILocation(line: 286, column: 39, scope: !642, atomGroup: 83, atomRank: 2)
!642 = distinct !DILexicalBlock(scope: !638, file: !8, line: 286, column: 33)
!643 = !DILocation(line: 286, column: 39, scope: !642, atomGroup: 83, atomRank: 1)
!644 = !DILocation(line: 290, column: 48, scope: !645)
!645 = distinct !DILexicalBlock(scope: !634, file: !8, line: 289, column: 32)
!646 = !DILocation(line: 290, column: 33, scope: !645)
!647 = !DILocation(line: 290, column: 59, scope: !645)
!648 = !DILocation(line: 290, column: 57, scope: !645)
!649 = !DILocation(line: 293, column: 38, scope: !650)
!650 = distinct !DILexicalBlock(scope: !651, file: !8, line: 293, column: 29)
!651 = distinct !DILexicalBlock(scope: !630, file: !8, line: 292, column: 28)
!652 = !DILocation(line: 293, column: 45, scope: !650, atomGroup: 86, atomRank: 2)
!653 = !DILocation(line: 293, column: 45, scope: !650, atomGroup: 86, atomRank: 1)
!654 = !DILocation(line: 296, column: 55, scope: !655)
!655 = distinct !DILexicalBlock(scope: !650, file: !8, line: 293, column: 54)
!656 = !DILocation(line: 296, column: 33, scope: !655)
!657 = !DILocation(line: 296, column: 62, scope: !655)
!658 = !DILocation(line: 296, column: 60, scope: !655)
!659 = !DILocation(line: 297, column: 39, scope: !660, atomGroup: 90, atomRank: 2)
!660 = distinct !DILexicalBlock(scope: !655, file: !8, line: 297, column: 33)
!661 = !DILocation(line: 297, column: 39, scope: !660, atomGroup: 90, atomRank: 1)
!662 = !DILocation(line: 302, column: 48, scope: !663)
!663 = distinct !DILexicalBlock(scope: !650, file: !8, line: 300, column: 32)
!664 = !DILocation(line: 302, column: 65, scope: !663)
!665 = !DILocation(line: 302, column: 33, scope: !663)
!666 = !DILocation(line: 302, column: 72, scope: !663)
!667 = !DILocation(line: 302, column: 70, scope: !663)
!668 = !DILocation(line: 0, scope: !630)
!669 = !DILocation(line: 305, column: 46, scope: !403, atomGroup: 94, atomRank: 2)
!670 = !DILocation(line: 0, scope: !403)
!671 = !DILocation(line: 305, column: 123, scope: !403)
!672 = !DILocation(line: 306, column: 21, scope: !395)
!673 = !DILocation(line: 307, column: 21, scope: !395)
!674 = !DILocation(line: 308, column: 39, scope: !395)
!675 = !DILocation(line: 308, column: 44, scope: !395)
!676 = !DILocation(line: 308, column: 25, scope: !395, atomGroup: 97, atomRank: 2)
!677 = !DILocation(line: 309, column: 21, scope: !395)
!678 = !DILocation(line: 310, column: 21, scope: !395)
!679 = !DILocation(line: 311, column: 21, scope: !395)
!680 = !DILocation(line: 312, column: 34, scope: !395)
!681 = !DILocation(line: 312, column: 50, scope: !395)
!682 = !DILocation(line: 312, column: 25, scope: !395)
!683 = !DILocation(line: 312, column: 25, scope: !395, atomGroup: 98, atomRank: 2)
!684 = !DILocation(line: 312, column: 25, scope: !395, atomGroup: 98, atomRank: 1)
!685 = distinct !DIAssignID()
!686 = !DILocation(line: 313, column: 34, scope: !395)
!687 = !DILocation(line: 313, column: 50, scope: !395)
!688 = !DILocation(line: 313, column: 25, scope: !395)
!689 = !DILocation(line: 313, column: 25, scope: !395, atomGroup: 99, atomRank: 2)
!690 = !DILocation(line: 313, column: 25, scope: !395, atomGroup: 99, atomRank: 1)
!691 = distinct !DIAssignID()
!692 = !DILocation(line: 314, column: 25, scope: !395)
!693 = !DILocation(line: 314, column: 25, scope: !395, atomGroup: 100, atomRank: 2)
!694 = !DILocation(line: 314, column: 25, scope: !395, atomGroup: 100, atomRank: 1)
!695 = distinct !DIAssignID()
!696 = !DILocation(line: 315, column: 37, scope: !395)
!697 = !DILocation(line: 315, column: 30, scope: !395)
!698 = !DILocation(line: 315, column: 21, scope: !395)
!699 = !DILocation(line: 316, column: 21, scope: !395)
!700 = !DILocation(line: 317, column: 35, scope: !395)
!701 = !DILocation(line: 317, column: 52, scope: !395, atomGroup: 101, atomRank: 2)
!702 = !DILocation(line: 317, column: 27, scope: !395)
!703 = !DILocation(line: 317, column: 33, scope: !395, atomGroup: 101, atomRank: 1)
!704 = !DILocation(line: 318, column: 28, scope: !395)
!705 = !DILocation(line: 318, column: 51, scope: !395)
!706 = !DILocation(line: 318, column: 25, scope: !395)
!707 = !DILocation(line: 318, column: 25, scope: !395, atomGroup: 102, atomRank: 2)
!708 = !DILocation(line: 318, column: 25, scope: !395, atomGroup: 102, atomRank: 1)
!709 = distinct !DIAssignID()
!710 = !DILocation(line: 319, column: 37, scope: !395)
!711 = !DILocation(line: 319, column: 30, scope: !395)
!712 = !DILocation(line: 319, column: 21, scope: !395)
!713 = !DILocation(line: 320, column: 50, scope: !395)
!714 = !DILocation(line: 320, column: 39, scope: !395)
!715 = !DILocation(line: 320, column: 93, scope: !395)
!716 = !DILocation(line: 320, column: 86, scope: !395, atomGroup: 103, atomRank: 2)
!717 = !DILocation(line: 320, column: 27, scope: !395)
!718 = !DILocation(line: 321, column: 41, scope: !719, atomGroup: 104, atomRank: 2)
!719 = distinct !DILexicalBlock(scope: !395, file: !8, line: 321, column: 25)
!720 = !DILocation(line: 321, column: 41, scope: !719, atomGroup: 104, atomRank: 1)
!721 = !DILocation(line: 324, column: 27, scope: !395)
!722 = !DILocation(line: 324, column: 32, scope: !395, atomGroup: 106, atomRank: 1)
!723 = !DILocation(line: 326, column: 17, scope: !370)
!724 = !DILocation(line: 328, column: 21, scope: !407)
!725 = !DILocation(line: 329, column: 21, scope: !407)
!726 = !DILocation(line: 332, column: 25, scope: !407)
!727 = !DILocation(line: 0, scope: !411)
!728 = !DILocation(line: 333, column: 114, scope: !411)
!729 = !DILocation(line: 333, column: 81, scope: !411, atomGroup: 110, atomRank: 2)
!730 = !DILocation(line: 333, column: 123, scope: !411)
!731 = !DILocation(line: 334, column: 21, scope: !407)
!732 = !DILocation(line: 335, column: 21, scope: !407)
!733 = !DILocation(line: 336, column: 27, scope: !734)
!734 = distinct !DILexicalBlock(scope: !407, file: !8, line: 336, column: 25)
!735 = !DILocation(line: 336, column: 31, scope: !734, atomGroup: 111, atomRank: 2)
!736 = !DILocation(line: 336, column: 31, scope: !734, atomGroup: 111, atomRank: 1)
!737 = !DILocation(line: 332, column: 42, scope: !407)
!738 = !DILocation(line: 332, column: 58, scope: !407, atomGroup: 108, atomRank: 2)
!739 = !DILocation(line: 339, column: 51, scope: !740)
!740 = distinct !DILexicalBlock(scope: !741, file: !8, line: 338, column: 45)
!741 = distinct !DILexicalBlock(scope: !742, file: !8, line: 338, column: 29)
!742 = distinct !DILexicalBlock(scope: !734, file: !8, line: 336, column: 40)
!743 = !DILocation(line: 339, column: 58, scope: !740)
!744 = !DILocation(line: 339, column: 71, scope: !740)
!745 = !DILocation(line: 339, column: 33, scope: !740, atomGroup: 114, atomRank: 2)
!746 = !DILocation(line: 340, column: 67, scope: !740)
!747 = !DILocation(line: 340, column: 29, scope: !740)
!748 = !DILocation(line: 341, column: 29, scope: !740)
!749 = !DILocation(line: 342, column: 29, scope: !740)
!750 = !DILocation(line: 343, column: 29, scope: !740)
!751 = !DILocation(line: 344, column: 29, scope: !740)
!752 = !DILocation(line: 345, column: 55, scope: !740)
!753 = !DILocation(line: 345, column: 44, scope: !740)
!754 = !DILocation(line: 345, column: 33, scope: !740, atomGroup: 115, atomRank: 2)
!755 = !DILocation(line: 346, column: 55, scope: !740)
!756 = !DILocation(line: 346, column: 68, scope: !740)
!757 = !DILocation(line: 346, column: 33, scope: !740, atomGroup: 116, atomRank: 2)
!758 = !DILocation(line: 347, column: 29, scope: !740)
!759 = !DILocation(line: 348, column: 29, scope: !740)
!760 = !DILocation(line: 349, column: 29, scope: !740)
!761 = !DILocation(line: 350, column: 29, scope: !740)
!762 = !DILocation(line: 351, column: 29, scope: !740)
!763 = !DILocation(line: 352, column: 25, scope: !740)
!764 = !DILocation(line: 355, column: 17, scope: !370)
!765 = !DILocation(line: 357, column: 26, scope: !371, atomGroup: 118, atomRank: 3)
!766 = !DILocation(line: 357, column: 26, scope: !371, atomGroup: 118, atomRank: 2)
!767 = !DILocation(line: 357, column: 19, scope: !371)
!768 = !DILocation(line: 357, column: 24, scope: !371, atomGroup: 118, atomRank: 1)
!769 = !DILocation(line: 358, column: 19, scope: !371)
!770 = !DILocation(line: 358, column: 25, scope: !371)
!771 = !DILocation(line: 358, column: 25, scope: !371, atomGroup: 119, atomRank: 2)
!772 = !DILocation(line: 358, column: 25, scope: !371, atomGroup: 119, atomRank: 1)
!773 = !DILocation(line: 359, column: 24, scope: !371, atomGroup: 120, atomRank: 2)
!774 = !DILocation(line: 359, column: 13, scope: !371, atomGroup: 120, atomRank: 1)
!775 = !DILocation(line: 362, column: 21, scope: !776)
!776 = distinct !DILexicalBlock(scope: !371, file: !8, line: 359, column: 30)
!777 = !DILocation(line: 363, column: 21, scope: !776, atomGroup: 121, atomRank: 1)
!778 = !DILocation(line: 365, column: 54, scope: !776)
!779 = !DILocation(line: 365, column: 61, scope: !776)
!780 = !DILocation(line: 365, column: 21, scope: !776)
!781 = !DILocation(line: 366, column: 50, scope: !776)
!782 = !DILocation(line: 366, column: 44, scope: !776)
!783 = !DILocation(line: 366, column: 21, scope: !776)
!784 = !DILocation(line: 367, column: 21, scope: !776, atomGroup: 122, atomRank: 1)
!785 = !DILocation(line: 369, column: 23, scope: !786)
!786 = distinct !DILexicalBlock(scope: !371, file: !8, line: 369, column: 17)
!787 = !DILocation(line: 369, column: 29, scope: !786)
!788 = !DILocation(line: 369, column: 29, scope: !786, atomGroup: 123, atomRank: 2)
!789 = !DILocation(line: 369, column: 29, scope: !786, atomGroup: 123, atomRank: 1)
!790 = !DILocation(line: 370, column: 44, scope: !791)
!791 = distinct !DILexicalBlock(scope: !786, file: !8, line: 369, column: 34)
!792 = !DILocation(line: 370, column: 38, scope: !791)
!793 = !DILocation(line: 370, column: 17, scope: !791)
!794 = !DILocation(line: 371, column: 13, scope: !791)
!795 = !DILocation(line: 372, column: 22, scope: !371)
!796 = !DILocation(line: 372, column: 22, scope: !371, atomGroup: 124, atomRank: 2)
!797 = !DILocation(line: 372, column: 22, scope: !371, atomGroup: 124, atomRank: 1)
!798 = !DILocation(line: 373, column: 21, scope: !371)
!799 = !DILocation(line: 373, column: 21, scope: !371, atomGroup: 125, atomRank: 2)
!800 = !DILocation(line: 373, column: 21, scope: !371, atomGroup: 125, atomRank: 1)
!801 = !DILocation(line: 374, column: 9, scope: !371)
!802 = !DILocation(line: 156, column: 29, scope: !367, atomGroup: 126, atomRank: 2)
!803 = !DILocation(line: 156, column: 19, scope: !367, atomGroup: 10, atomRank: 1)
!804 = !DILocation(line: 156, column: 5, scope: !308, atomGroup: 11, atomRank: 1)
!805 = distinct !{!805, !806, !807}
!806 = !DILocation(line: 156, column: 5, scope: !308)
!807 = !DILocation(line: 375, column: 5, scope: !308)
!808 = !DILocation(line: 376, column: 1, scope: !308)
!809 = !DILocation(line: 376, column: 1, scope: !308, atomGroup: 128, atomRank: 1)
!810 = !DISubprogram(name: "Vec4_Copy", scope: !8, file: !8, line: 31, type: !811, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!811 = !DISubroutineType(types: !812)
!812 = !{null, !813, !813}
!813 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!814 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !8, file: !8, line: 52, type: !815, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!815 = !DISubroutineType(types: !816)
!816 = !{null, !55, !55, !813}
!817 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !8, file: !8, line: 51, type: !818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!818 = !DISubroutineType(types: !819)
!819 = !{!55, !55}
!820 = !DISubprogram(name: "BtlScene_GetCharScale", scope: !8, file: !8, line: 47, type: !821, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!821 = !DISubroutineType(types: !822)
!822 = !{!3, !55}
!823 = !DISubprogram(name: "Vec4_Set", scope: !8, file: !8, line: 30, type: !824, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!824 = !DISubroutineType(types: !825)
!825 = !{null, !813, !3, !3, !3, !3}
!826 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !8, file: !8, line: 37, type: !827, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!827 = !DISubroutineType(types: !828)
!828 = !{null, !392}
!829 = !DISubprogram(name: "EftMath_WrapAngle", scope: !8, file: !8, line: 60, type: !830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!830 = !DISubroutineType(types: !831)
!831 = !{!3, !3}
!832 = !DISubprogram(name: "Mtx_RotateY", scope: !8, file: !8, line: 41, type: !833, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!833 = !DISubroutineType(types: !834)
!834 = !{null, !392, !392, !3}
!835 = !DISubprogram(name: "Mtx_MulVec4", scope: !8, file: !8, line: 38, type: !836, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!836 = !DISubroutineType(types: !837)
!837 = !{null, !813, !392, !813}
!838 = !DISubprogram(name: "Vec3_Sub", scope: !8, file: !8, line: 33, type: !839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!839 = !DISubroutineType(types: !840)
!840 = !{null, !813, !813, !813}
!841 = !DISubprogram(name: "Port_atan2f", scope: !8, file: !8, line: 28, type: !842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!842 = !DISubroutineType(types: !843)
!843 = !{!5, !3, !3}
!844 = !DISubprogram(name: "Vec3_Add", scope: !8, file: !8, line: 32, type: !839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!845 = !DISubprogram(name: "BtlScene_RandF", scope: !8, file: !8, line: 48, type: !846, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!846 = !DISubroutineType(types: !847)
!847 = !{!3}
!848 = !DISubprogram(name: "Port_sinf", scope: !8, file: !8, line: 25, type: !849, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!849 = !DISubroutineType(types: !850)
!850 = !{!5, !3}
!851 = !DISubprogram(name: "Port_sqrtf", scope: !8, file: !8, line: 26, type: !849, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!852 = !DISubprogram(name: "Vec3_Dot", scope: !8, file: !8, line: 36, type: !853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = !DISubroutineType(types: !854)
!854 = !{!3, !813, !813}
!855 = !DISubprogram(name: "Vec3_Normalize", scope: !8, file: !8, line: 35, type: !811, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!856 = !DISubprogram(name: "Mtx_RotateZ", scope: !8, file: !8, line: 39, type: !833, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!857 = !DISubprogram(name: "Vec3_Clamp", scope: !8, file: !8, line: 43, type: !858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!858 = !DISubroutineType(types: !859)
!859 = !{null, !813, !813, !3, !3}
!860 = !DISubprogram(name: "Port_asinf", scope: !8, file: !8, line: 27, type: !849, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!861 = !DISubprogram(name: "Mtx_RotateX", scope: !8, file: !8, line: 40, type: !833, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!862 = !DISubprogram(name: "EftBlastObj_Create", scope: !8, file: !8, line: 86, type: !863, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!863 = !DISubroutineType(types: !864)
!864 = !{!307, !865}
!865 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !338, size: 64)
!866 = !DISubprogram(name: "EftBlastObj_SetHeld", scope: !8, file: !8, line: 91, type: !867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!867 = !DISubroutineType(types: !868)
!868 = !{null, !307, !55}
!869 = !DISubprogram(name: "EftBlastObj_SetDelay", scope: !8, file: !8, line: 93, type: !870, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!870 = !DISubroutineType(types: !871)
!871 = !{null, !307, !3}
!872 = !DISubprogram(name: "EftBlastObj_SetPrevPos", scope: !8, file: !8, line: 89, type: !873, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!873 = !DISubroutineType(types: !874)
!874 = !{null, !307, !813}
!875 = !DISubprogram(name: "EftBlastObj_MarkLast", scope: !8, file: !8, line: 92, type: !876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!876 = !DISubroutineType(types: !877)
!877 = !{null, !307}
!878 = distinct !DISubprogram(name: "EftRingShot_BobShot", scope: !8, file: !8, line: 379, type: !879, scopeLine: 379, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !881, keyInstructions: true)
!879 = !DISubroutineType(types: !880)
!880 = !{null, !35}
!881 = !{!882, !883}
!882 = !DILocalVariable(name: "shot", arg: 1, scope: !878, file: !8, line: 379, type: !35)
!883 = !DILocalVariable(name: "pos", scope: !878, file: !8, line: 380, type: !40)
!884 = distinct !DIAssignID()
!885 = !DILocation(line: 0, scope: !878)
!886 = !DILocation(line: 380, column: 5, scope: !878)
!887 = !DILocation(line: 382, column: 28, scope: !878)
!888 = !DILocation(line: 382, column: 5, scope: !878)
!889 = !DILocation(line: 383, column: 30, scope: !878)
!890 = !DILocation(line: 383, column: 14, scope: !878)
!891 = !DILocation(line: 383, column: 37, scope: !878)
!892 = !DILocation(line: 383, column: 9, scope: !878)
!893 = !DILocation(line: 383, column: 11, scope: !878)
!894 = !DILocation(line: 383, column: 11, scope: !878, atomGroup: 1, atomRank: 2)
!895 = !DILocation(line: 383, column: 11, scope: !878, atomGroup: 1, atomRank: 1)
!896 = distinct !DIAssignID()
!897 = !DILocation(line: 384, column: 17, scope: !878)
!898 = !DILocation(line: 384, column: 17, scope: !878, atomGroup: 2, atomRank: 2)
!899 = !DILocation(line: 385, column: 21, scope: !900, atomGroup: 3, atomRank: 2)
!900 = distinct !DILexicalBlock(scope: !878, file: !8, line: 385, column: 9)
!901 = !DILocation(line: 385, column: 21, scope: !900, atomGroup: 3, atomRank: 1)
!902 = !DILocation(line: 388, column: 33, scope: !878)
!903 = !DILocation(line: 388, column: 27, scope: !878)
!904 = !DILocation(line: 388, column: 5, scope: !878)
!905 = !DILocation(line: 389, column: 1, scope: !878)
!906 = !DILocation(line: 389, column: 1, scope: !878, atomGroup: 5, atomRank: 1)
!907 = !DISubprogram(name: "EftBlastObj_SetTarget", scope: !8, file: !8, line: 88, type: !908, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!908 = !DISubroutineType(types: !909)
!909 = !{null, !307, !55, !813}
!910 = distinct !DISubprogram(name: "EftRingShot_UpdateRing", scope: !8, file: !8, line: 393, type: !911, scopeLine: 393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !913, keyInstructions: true)
!911 = !DISubroutineType(types: !912)
!912 = !{null, !55, !311}
!913 = !{!914, !915, !916, !917, !918, !919, !920, !921, !922, !923, !924, !925, !926, !927, !928, !937, !940, !945}
!914 = !DILocalVariable(name: "objId", arg: 1, scope: !910, file: !8, line: 393, type: !55)
!915 = !DILocalVariable(name: "task", arg: 2, scope: !910, file: !8, line: 393, type: !311)
!916 = !DILocalVariable(name: "node", scope: !910, file: !8, line: 394, type: !55)
!917 = !DILocalVariable(name: "arg3", scope: !910, file: !8, line: 395, type: !55)
!918 = !DILocalVariable(name: "w", scope: !910, file: !8, line: 396, type: !355)
!919 = !DILocalVariable(name: "arg", scope: !910, file: !8, line: 397, type: !148)
!920 = !DILocalVariable(name: "allArrived", scope: !910, file: !8, line: 398, type: !55)
!921 = !DILocalVariable(name: "volley", scope: !910, file: !8, line: 399, type: !55)
!922 = !DILocalVariable(name: "shot", scope: !910, file: !8, line: 400, type: !230)
!923 = !DILocalVariable(name: "i", scope: !910, file: !8, line: 401, type: !55)
!924 = !DILocalVariable(name: "tmp", scope: !910, file: !8, line: 402, type: !55)
!925 = !DILocalVariable(name: "pos", scope: !910, file: !8, line: 403, type: !40)
!926 = !DILocalVariable(name: "target", scope: !910, file: !8, line: 404, type: !40)
!927 = !DILocalVariable(name: "dir", scope: !910, file: !8, line: 405, type: !40)
!928 = !DILocalVariable(name: "t", scope: !929, file: !8, line: 430, type: !3)
!929 = distinct !DILexicalBlock(scope: !930, file: !8, line: 429, column: 41)
!930 = distinct !DILexicalBlock(scope: !931, file: !8, line: 429, column: 21)
!931 = distinct !DILexicalBlock(scope: !932, file: !8, line: 425, column: 50)
!932 = distinct !DILexicalBlock(scope: !933, file: !8, line: 425, column: 17)
!933 = distinct !DILexicalBlock(scope: !934, file: !8, line: 423, column: 34)
!934 = distinct !DILexicalBlock(scope: !935, file: !8, line: 423, column: 9)
!935 = distinct !DILexicalBlock(scope: !936, file: !8, line: 409, column: 25)
!936 = distinct !DILexicalBlock(scope: !910, file: !8, line: 409, column: 9)
!937 = !DILabel(scope: !938, name: "checked", file: !8, line: 456, column: 1)
!938 = distinct !DILexicalBlock(scope: !939, file: !8, line: 445, column: 35)
!939 = distinct !DILexicalBlock(scope: !935, file: !8, line: 445, column: 13)
!940 = !DILocalVariable(name: "__r2l9", scope: !941, file: !8, line: 478, type: !813)
!941 = distinct !DILexicalBlock(scope: !942, file: !8, line: 478, column: 14)
!942 = distinct !DILexicalBlock(scope: !943, file: !8, line: 477, column: 49)
!943 = distinct !DILexicalBlock(scope: !944, file: !8, line: 477, column: 13)
!944 = distinct !DILexicalBlock(scope: !936, file: !8, line: 468, column: 12)
!945 = !DILocalVariable(name: "__r2l10", scope: !941, file: !8, line: 478, type: !55)
!946 = distinct !DIAssignID()
!947 = distinct !DIAssignID()
!948 = distinct !DIAssignID()
!949 = !DILocation(line: 0, scope: !910)
!950 = distinct !DIAssignID()
!951 = distinct !DIAssignID()
!952 = !DILocation(line: 396, column: 44, scope: !910)
!953 = !DILocation(line: 396, column: 44, scope: !910, atomGroup: 3, atomRank: 2)
!954 = !DILocation(line: 403, column: 5, scope: !910)
!955 = !DILocation(line: 404, column: 5, scope: !910)
!956 = !DILocation(line: 405, column: 5, scope: !910)
!957 = !DILocation(line: 407, column: 14, scope: !910)
!958 = !DILocation(line: 407, column: 14, scope: !910, atomGroup: 4, atomRank: 2)
!959 = !DILocation(line: 408, column: 14, scope: !910)
!960 = !DILocation(line: 408, column: 14, scope: !910, atomGroup: 5, atomRank: 2)
!961 = !DILocation(line: 409, column: 15, scope: !936)
!962 = !DILocation(line: 409, column: 15, scope: !936, atomGroup: 6, atomRank: 2)
!963 = !DILocation(line: 409, column: 9, scope: !936, atomGroup: 6, atomRank: 1)
!964 = !DILocation(line: 412, column: 13, scope: !965)
!965 = distinct !DILexicalBlock(scope: !935, file: !8, line: 412, column: 13)
!966 = !DILocation(line: 412, column: 13, scope: !965, atomGroup: 9, atomRank: 2)
!967 = !DILocation(line: 417, column: 18, scope: !968, atomGroup: 13, atomRank: 1)
!968 = distinct !DILexicalBlock(scope: !935, file: !8, line: 417, column: 13)
!969 = !DILocation(line: 418, column: 42, scope: !970)
!970 = distinct !DILexicalBlock(scope: !971, file: !8, line: 418, column: 17)
!971 = distinct !DILexicalBlock(scope: !968, file: !8, line: 417, column: 24)
!972 = !DILocation(line: 418, column: 39, scope: !970)
!973 = !DILocation(line: 418, column: 18, scope: !970)
!974 = !DILocation(line: 418, column: 58, scope: !970, atomGroup: 14, atomRank: 2)
!975 = !DILocation(line: 418, column: 58, scope: !970, atomGroup: 14, atomRank: 1)
!976 = !DILocation(line: 419, column: 17, scope: !977)
!977 = distinct !DILexicalBlock(scope: !970, file: !8, line: 418, column: 63)
!978 = !DILocation(line: 420, column: 48, scope: !977)
!979 = !DILocation(line: 420, column: 17, scope: !977)
!980 = !DILocation(line: 421, column: 13, scope: !977)
!981 = !DILocation(line: 423, column: 9, scope: !935, atomGroup: 233, atomRank: 1)
!982 = !DILocation(line: 424, column: 21, scope: !933, atomGroup: 18, atomRank: 2)
!983 = !DILocation(line: 425, column: 43, scope: !932)
!984 = !DILocation(line: 425, column: 37, scope: !932)
!985 = !DILocation(line: 425, column: 17, scope: !932)
!986 = !DILocation(line: 425, column: 17, scope: !932, atomGroup: 19, atomRank: 2)
!987 = !DILocation(line: 425, column: 17, scope: !932, atomGroup: 19, atomRank: 1)
!988 = !DILocation(line: 426, column: 27, scope: !989)
!989 = distinct !DILexicalBlock(scope: !931, file: !8, line: 426, column: 21)
!990 = !DILocation(line: 426, column: 40, scope: !989)
!991 = !DILocation(line: 426, column: 32, scope: !989, atomGroup: 20, atomRank: 2)
!992 = !DILocation(line: 0, scope: !931)
!993 = !DILocation(line: 426, column: 32, scope: !989, atomGroup: 20, atomRank: 1)
!994 = !DILocation(line: 427, column: 33, scope: !995, atomGroup: 21, atomRank: 2)
!995 = distinct !DILexicalBlock(scope: !989, file: !8, line: 426, column: 51)
!996 = !DILocation(line: 427, column: 33, scope: !995, atomGroup: 21, atomRank: 1)
!997 = !DILocation(line: 429, column: 21, scope: !930, atomGroup: 22, atomRank: 1)
!998 = !DILocation(line: 429, column: 35, scope: !930)
!999 = !DILocation(line: 429, column: 35, scope: !930, atomGroup: 22, atomRank: 2)
!1000 = !DILocation(line: 430, column: 40, scope: !929, atomGroup: 23, atomRank: 2)
!1001 = !DILocation(line: 0, scope: !929)
!1002 = !DILocation(line: 432, column: 27, scope: !1003, atomGroup: 24, atomRank: 2)
!1003 = distinct !DILexicalBlock(scope: !929, file: !8, line: 432, column: 25)
!1004 = !DILocation(line: 432, column: 27, scope: !1003, atomGroup: 24, atomRank: 1)
!1005 = !DILocation(line: 435, column: 48, scope: !929)
!1006 = !DILocation(line: 435, column: 41, scope: !929)
!1007 = !DILocation(line: 435, column: 21, scope: !929)
!1008 = !DILocation(line: 436, column: 49, scope: !929)
!1009 = !DILocation(line: 436, column: 43, scope: !929)
!1010 = !DILocation(line: 436, column: 21, scope: !929)
!1011 = !DILocation(line: 437, column: 17, scope: !929)
!1012 = !DILocation(line: 438, column: 41, scope: !1013)
!1013 = distinct !DILexicalBlock(scope: !930, file: !8, line: 437, column: 24)
!1014 = !DILocation(line: 0, scope: !878, inlinedAt: !1015)
!1015 = distinct !DILocation(line: 438, column: 21, scope: !1013)
!1016 = !DILocation(line: 380, column: 5, scope: !878, inlinedAt: !1015)
!1017 = !DILocation(line: 382, column: 28, scope: !878, inlinedAt: !1015)
!1018 = !DILocation(line: 382, column: 5, scope: !878, inlinedAt: !1015)
!1019 = !DILocation(line: 383, column: 30, scope: !878, inlinedAt: !1015)
!1020 = !DILocation(line: 383, column: 14, scope: !878, inlinedAt: !1015)
!1021 = !DILocation(line: 383, column: 37, scope: !878, inlinedAt: !1015)
!1022 = !DILocation(line: 383, column: 11, scope: !878, inlinedAt: !1015)
!1023 = !DILocation(line: 383, column: 11, scope: !878, inlinedAt: !1015, atomGroup: 1, atomRank: 2)
!1024 = !DILocation(line: 383, column: 11, scope: !878, inlinedAt: !1015, atomGroup: 1, atomRank: 1)
!1025 = distinct !DIAssignID()
!1026 = !DILocation(line: 384, column: 17, scope: !878, inlinedAt: !1015)
!1027 = !DILocation(line: 384, column: 17, scope: !878, inlinedAt: !1015, atomGroup: 2, atomRank: 2)
!1028 = !DILocation(line: 385, column: 21, scope: !900, inlinedAt: !1015, atomGroup: 3, atomRank: 2)
!1029 = !DILocation(line: 385, column: 21, scope: !900, inlinedAt: !1015, atomGroup: 3, atomRank: 1)
!1030 = !DILocation(line: 388, column: 33, scope: !878, inlinedAt: !1015)
!1031 = !DILocation(line: 388, column: 27, scope: !878, inlinedAt: !1015)
!1032 = !DILocation(line: 388, column: 5, scope: !878, inlinedAt: !1015)
!1033 = !DILocation(line: 389, column: 1, scope: !878, inlinedAt: !1015)
!1034 = !DILocation(line: 440, column: 28, scope: !931)
!1035 = !DILocation(line: 440, column: 28, scope: !931, atomGroup: 26, atomRank: 2)
!1036 = !DILocation(line: 440, column: 28, scope: !931, atomGroup: 26, atomRank: 1)
!1037 = !DILocation(line: 441, column: 13, scope: !931)
!1038 = !DILocation(line: 441, column: 30, scope: !1039)
!1039 = distinct !DILexicalBlock(scope: !932, file: !8, line: 441, column: 24)
!1040 = !DILocation(line: 441, column: 36, scope: !1039)
!1041 = !DILocation(line: 441, column: 36, scope: !1039, atomGroup: 27, atomRank: 2)
!1042 = !DILocation(line: 441, column: 36, scope: !1039, atomGroup: 27, atomRank: 1)
!1043 = !DILocation(line: 442, column: 29, scope: !1044, atomGroup: 28, atomRank: 2)
!1044 = distinct !DILexicalBlock(scope: !1039, file: !8, line: 441, column: 41)
!1045 = !DILocation(line: 442, column: 29, scope: !1044, atomGroup: 28, atomRank: 1)
!1046 = !DILocation(line: 443, column: 13, scope: !1044)
!1047 = !DILocation(line: 423, column: 30, scope: !934, atomGroup: 29, atomRank: 2)
!1048 = !DILocation(line: 423, column: 23, scope: !934, atomGroup: 16, atomRank: 1)
!1049 = !DILocation(line: 423, column: 9, scope: !935, atomGroup: 17, atomRank: 1)
!1050 = distinct !{!1050, !1051, !1052}
!1051 = !DILocation(line: 423, column: 9, scope: !935)
!1052 = !DILocation(line: 444, column: 9, scope: !935)
!1053 = !DILocation(line: 445, column: 16, scope: !939)
!1054 = !DILocation(line: 445, column: 28, scope: !939)
!1055 = !DILocation(line: 445, column: 22, scope: !939, atomGroup: 31, atomRank: 2)
!1056 = !DILocation(line: 445, column: 22, scope: !939, atomGroup: 31, atomRank: 1)
!1057 = !DILocation(line: 0, scope: !938)
!1058 = !DILocation(line: 448, column: 26, scope: !938)
!1059 = !DILocation(line: 448, column: 31, scope: !938, atomGroup: 34, atomRank: 2)
!1060 = !DILocation(line: 448, column: 36, scope: !938, atomGroup: 34, atomRank: 1)
!1061 = !DILocation(line: 448, column: 46, scope: !938)
!1062 = !DILocation(line: 448, column: 52, scope: !938)
!1063 = !DILocation(line: 448, column: 36, scope: !938)
!1064 = !DILocation(line: 448, column: 13, scope: !938, atomGroup: 35, atomRank: 1)
!1065 = !DILocation(line: 448, column: 31, scope: !938, atomGroup: 242, atomRank: 2)
!1066 = !DILocation(line: 448, column: 36, scope: !938, atomGroup: 242, atomRank: 1)
!1067 = !DILocation(line: 448, column: 13, scope: !938, atomGroup: 243, atomRank: 1)
!1068 = !DILocation(line: 449, column: 18, scope: !1069, atomGroup: 244, atomRank: 2)
!1069 = distinct !DILexicalBlock(scope: !938, file: !8, line: 448, column: 58)
!1070 = !DILocation(line: 450, column: 23, scope: !1071, atomGroup: 245, atomRank: 2)
!1071 = distinct !DILexicalBlock(scope: !1069, file: !8, line: 450, column: 21)
!1072 = !DILocation(line: 450, column: 23, scope: !1071, atomGroup: 245, atomRank: 1)
!1073 = distinct !{!1073, !1074, !1075}
!1074 = !DILocation(line: 448, column: 13, scope: !938)
!1075 = !DILocation(line: 454, column: 13, scope: !938)
!1076 = !DILocation(line: 459, column: 29, scope: !1077, atomGroup: 45, atomRank: 2)
!1077 = distinct !DILexicalBlock(scope: !1078, file: !8, line: 458, column: 42)
!1078 = distinct !DILexicalBlock(scope: !1079, file: !8, line: 458, column: 17)
!1079 = distinct !DILexicalBlock(scope: !1080, file: !8, line: 457, column: 29)
!1080 = distinct !DILexicalBlock(scope: !938, file: !8, line: 457, column: 17)
!1081 = !DILocation(line: 460, column: 31, scope: !1082)
!1082 = distinct !DILexicalBlock(scope: !1077, file: !8, line: 460, column: 25)
!1083 = !DILocation(line: 460, column: 36, scope: !1082, atomGroup: 46, atomRank: 2)
!1084 = !DILocation(line: 460, column: 36, scope: !1082, atomGroup: 46, atomRank: 1)
!1085 = !DILocation(line: 461, column: 45, scope: !1086)
!1086 = distinct !DILexicalBlock(scope: !1082, file: !8, line: 460, column: 42)
!1087 = !DILocation(line: 461, column: 25, scope: !1086)
!1088 = !DILocation(line: 462, column: 21, scope: !1086)
!1089 = !DILocation(line: 458, column: 38, scope: !1078, atomGroup: 47, atomRank: 2)
!1090 = !DILocation(line: 458, column: 31, scope: !1078, atomGroup: 43, atomRank: 1)
!1091 = !DILocation(line: 458, column: 17, scope: !1079, atomGroup: 44, atomRank: 1)
!1092 = distinct !{!1092, !1093, !1094}
!1093 = !DILocation(line: 458, column: 17, scope: !1079)
!1094 = !DILocation(line: 463, column: 17, scope: !1079)
!1095 = !DILocation(line: 464, column: 44, scope: !1079)
!1096 = !DILocation(line: 464, column: 17, scope: !1079)
!1097 = !DILocation(line: 466, column: 13, scope: !1079)
!1098 = !DILocation(line: 469, column: 19, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !944, file: !8, line: 469, column: 13)
!1100 = !DILocation(line: 469, column: 19, scope: !1099, atomGroup: 50, atomRank: 2)
!1101 = !DILocation(line: 469, column: 13, scope: !1099, atomGroup: 50, atomRank: 1)
!1102 = !DILocation(line: 470, column: 13, scope: !1103, atomGroup: 229, atomRank: 1)
!1103 = distinct !DILexicalBlock(scope: !1099, file: !8, line: 469, column: 29)
!1104 = !DILocation(line: 471, column: 25, scope: !1105, atomGroup: 54, atomRank: 2)
!1105 = distinct !DILexicalBlock(scope: !1106, file: !8, line: 470, column: 38)
!1106 = distinct !DILexicalBlock(scope: !1103, file: !8, line: 470, column: 13)
!1107 = !DILocation(line: 472, column: 27, scope: !1108)
!1108 = distinct !DILexicalBlock(scope: !1105, file: !8, line: 472, column: 21)
!1109 = !DILocation(line: 472, column: 32, scope: !1108, atomGroup: 55, atomRank: 2)
!1110 = !DILocation(line: 472, column: 32, scope: !1108, atomGroup: 55, atomRank: 1)
!1111 = !DILocation(line: 473, column: 41, scope: !1112)
!1112 = distinct !DILexicalBlock(scope: !1108, file: !8, line: 472, column: 38)
!1113 = !DILocation(line: 0, scope: !878, inlinedAt: !1114)
!1114 = distinct !DILocation(line: 473, column: 21, scope: !1112)
!1115 = !DILocation(line: 380, column: 5, scope: !878, inlinedAt: !1114)
!1116 = !DILocation(line: 382, column: 28, scope: !878, inlinedAt: !1114)
!1117 = !DILocation(line: 382, column: 5, scope: !878, inlinedAt: !1114)
!1118 = !DILocation(line: 383, column: 30, scope: !878, inlinedAt: !1114)
!1119 = !DILocation(line: 383, column: 14, scope: !878, inlinedAt: !1114)
!1120 = !DILocation(line: 383, column: 37, scope: !878, inlinedAt: !1114)
!1121 = !DILocation(line: 383, column: 11, scope: !878, inlinedAt: !1114)
!1122 = !DILocation(line: 383, column: 11, scope: !878, inlinedAt: !1114, atomGroup: 1, atomRank: 2)
!1123 = !DILocation(line: 383, column: 11, scope: !878, inlinedAt: !1114, atomGroup: 1, atomRank: 1)
!1124 = distinct !DIAssignID()
!1125 = !DILocation(line: 384, column: 17, scope: !878, inlinedAt: !1114)
!1126 = !DILocation(line: 384, column: 17, scope: !878, inlinedAt: !1114, atomGroup: 2, atomRank: 2)
!1127 = !DILocation(line: 385, column: 21, scope: !900, inlinedAt: !1114, atomGroup: 3, atomRank: 2)
!1128 = !DILocation(line: 385, column: 21, scope: !900, inlinedAt: !1114, atomGroup: 3, atomRank: 1)
!1129 = !DILocation(line: 388, column: 33, scope: !878, inlinedAt: !1114)
!1130 = !DILocation(line: 388, column: 27, scope: !878, inlinedAt: !1114)
!1131 = !DILocation(line: 388, column: 5, scope: !878, inlinedAt: !1114)
!1132 = !DILocation(line: 389, column: 1, scope: !878, inlinedAt: !1114)
!1133 = !DILocation(line: 474, column: 17, scope: !1112)
!1134 = !DILocation(line: 470, column: 34, scope: !1106, atomGroup: 56, atomRank: 2)
!1135 = !DILocation(line: 470, column: 27, scope: !1106, atomGroup: 52, atomRank: 1)
!1136 = !DILocation(line: 470, column: 13, scope: !1103, atomGroup: 53, atomRank: 1)
!1137 = distinct !{!1137, !1138, !1139}
!1138 = !DILocation(line: 470, column: 13, scope: !1103)
!1139 = !DILocation(line: 475, column: 13, scope: !1103)
!1140 = !DILocation(line: 477, column: 35, scope: !943)
!1141 = !DILocation(line: 477, column: 13, scope: !943)
!1142 = !DILocation(line: 477, column: 13, scope: !943, atomGroup: 58, atomRank: 2)
!1143 = !DILocation(line: 477, column: 13, scope: !943, atomGroup: 58, atomRank: 1)
!1144 = !DILocation(line: 0, scope: !941)
!1145 = !DILocation(line: 478, column: 104, scope: !941)
!1146 = !DILocation(line: 478, column: 71, scope: !941, atomGroup: 60, atomRank: 2)
!1147 = !DILocation(line: 478, column: 113, scope: !941)
!1148 = !DILocation(line: 479, column: 13, scope: !942, atomGroup: 231, atomRank: 1)
!1149 = !DILocation(line: 480, column: 25, scope: !1150, atomGroup: 64, atomRank: 2)
!1150 = distinct !DILexicalBlock(scope: !1151, file: !8, line: 479, column: 38)
!1151 = distinct !DILexicalBlock(scope: !942, file: !8, line: 479, column: 13)
!1152 = !DILocation(line: 481, column: 27, scope: !1153)
!1153 = distinct !DILexicalBlock(scope: !1150, file: !8, line: 481, column: 21)
!1154 = !DILocation(line: 481, column: 32, scope: !1153, atomGroup: 65, atomRank: 2)
!1155 = !DILocation(line: 481, column: 32, scope: !1153, atomGroup: 65, atomRank: 1)
!1156 = !DILocation(line: 482, column: 43, scope: !1157)
!1157 = distinct !DILexicalBlock(scope: !1153, file: !8, line: 481, column: 38)
!1158 = !DILocation(line: 482, column: 21, scope: !1157)
!1159 = !DILocation(line: 483, column: 52, scope: !1157)
!1160 = !DILocation(line: 483, column: 45, scope: !1157)
!1161 = !DILocation(line: 483, column: 21, scope: !1157)
!1162 = !DILocation(line: 484, column: 21, scope: !1157)
!1163 = !DILocation(line: 485, column: 46, scope: !1157)
!1164 = !DILocation(line: 485, column: 40, scope: !1157)
!1165 = !DILocation(line: 485, column: 21, scope: !1157)
!1166 = !DILocation(line: 486, column: 33, scope: !1157)
!1167 = !DILocation(line: 486, column: 33, scope: !1157, atomGroup: 66, atomRank: 2)
!1168 = !DILocation(line: 487, column: 30, scope: !1157, atomGroup: 67, atomRank: 2)
!1169 = !DILocation(line: 488, column: 48, scope: !1157)
!1170 = !DILocation(line: 488, column: 42, scope: !1157)
!1171 = !DILocation(line: 488, column: 54, scope: !1157)
!1172 = !DILocation(line: 488, column: 58, scope: !1157)
!1173 = !DILocation(line: 488, column: 21, scope: !1157)
!1174 = !DILocation(line: 489, column: 17, scope: !1157)
!1175 = !DILocation(line: 479, column: 34, scope: !1151, atomGroup: 68, atomRank: 2)
!1176 = !DILocation(line: 479, column: 27, scope: !1151, atomGroup: 62, atomRank: 1)
!1177 = !DILocation(line: 479, column: 13, scope: !942, atomGroup: 63, atomRank: 1)
!1178 = distinct !{!1178, !1179, !1180}
!1179 = !DILocation(line: 479, column: 13, scope: !942)
!1180 = !DILocation(line: 490, column: 13, scope: !942)
!1181 = !DILocation(line: 0, scope: !936)
!1182 = !DILocation(line: 494, column: 1, scope: !910)
!1183 = !DILocation(line: 494, column: 1, scope: !910, atomGroup: 71, atomRank: 1)
!1184 = !DISubprogram(name: "EftShot_TestBits", scope: !8, file: !8, line: 64, type: !1185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1185 = !DISubroutineType(types: !1186)
!1186 = !{!55, !55, !55}
!1187 = !DISubprogram(name: "EftEmit_GetPhaseMask", scope: !8, file: !8, line: 72, type: !1188, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1188 = !DISubroutineType(types: !1189)
!1189 = !{!55, !1190}
!1190 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 64)
!1191 = !DISubprogram(name: "EftTechEvt_RequestRestart", scope: !8, file: !8, line: 85, type: !1192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1192 = !DISubroutineType(types: !1193)
!1193 = !{null, !55}
!1194 = !DISubprogram(name: "EftBlastObj_IsAlive", scope: !8, file: !8, line: 87, type: !1195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1195 = !DISubroutineType(types: !1196)
!1196 = !{!55, !307}
!1197 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !8, file: !8, line: 44, type: !1198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1198 = !DISubroutineType(types: !1199)
!1199 = !{null, !813, !813, !813, !3}
!1200 = !DISubprogram(name: "EftShot_SetHeldFlagA8", scope: !8, file: !8, line: 65, type: !1192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1201 = !DISubprogram(name: "EftBlastObj_SetDir", scope: !8, file: !8, line: 90, type: !873, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1202 = distinct !DISubprogram(name: "EftRingShot_UpdatePath", scope: !8, file: !8, line: 498, type: !911, scopeLine: 498, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1203, keyInstructions: true)
!1203 = !{!1204, !1205, !1206, !1207, !1208, !1209, !1210, !1215, !1216, !1219, !1220}
!1204 = !DILocalVariable(name: "objId", arg: 1, scope: !1202, file: !8, line: 498, type: !55)
!1205 = !DILocalVariable(name: "task", arg: 2, scope: !1202, file: !8, line: 498, type: !311)
!1206 = !DILocalVariable(name: "node", scope: !1202, file: !8, line: 499, type: !55)
!1207 = !DILocalVariable(name: "arg3", scope: !1202, file: !8, line: 500, type: !55)
!1208 = !DILocalVariable(name: "w", scope: !1202, file: !8, line: 501, type: !355)
!1209 = !DILocalVariable(name: "arg", scope: !1202, file: !8, line: 502, type: !148)
!1210 = !DILocalVariable(name: "opp", scope: !1211, file: !8, line: 506, type: !55)
!1211 = distinct !DILexicalBlock(scope: !1212, file: !8, line: 505, column: 41)
!1212 = distinct !DILexicalBlock(scope: !1213, file: !8, line: 505, column: 13)
!1213 = distinct !DILexicalBlock(scope: !1214, file: !8, line: 504, column: 30)
!1214 = distinct !DILexicalBlock(scope: !1202, file: !8, line: 504, column: 9)
!1215 = !DILocalVariable(name: "scale", scope: !1211, file: !8, line: 507, type: !3)
!1216 = !DILocalVariable(name: "t", scope: !1217, file: !8, line: 524, type: !3)
!1217 = distinct !DILexicalBlock(scope: !1218, file: !8, line: 523, column: 31)
!1218 = distinct !DILexicalBlock(scope: !1213, file: !8, line: 523, column: 13)
!1219 = !DILocalVariable(name: "u", scope: !1217, file: !8, line: 525, type: !3)
!1220 = !DILocalVariable(name: "volley", scope: !1221, file: !8, line: 546, type: !55)
!1221 = distinct !DILexicalBlock(scope: !1222, file: !8, line: 545, column: 37)
!1222 = distinct !DILexicalBlock(scope: !1214, file: !8, line: 545, column: 16)
!1223 = !DILocation(line: 0, scope: !1202)
!1224 = !DILocation(line: 501, column: 44, scope: !1202)
!1225 = !DILocation(line: 501, column: 44, scope: !1202, atomGroup: 3, atomRank: 2)
!1226 = !DILocation(line: 502, column: 42, scope: !1202)
!1227 = !DILocation(line: 502, column: 42, scope: !1202, atomGroup: 4, atomRank: 2)
!1228 = !DILocation(line: 504, column: 14, scope: !1214)
!1229 = !DILocation(line: 504, column: 20, scope: !1214)
!1230 = !DILocation(line: 504, column: 20, scope: !1214, atomGroup: 5, atomRank: 2)
!1231 = !DILocation(line: 504, column: 9, scope: !1214, atomGroup: 5, atomRank: 1)
!1232 = !DILocation(line: 505, column: 13, scope: !1212)
!1233 = !DILocation(line: 505, column: 13, scope: !1212, atomGroup: 6, atomRank: 2)
!1234 = !DILocation(line: 505, column: 13, scope: !1212, atomGroup: 6, atomRank: 1)
!1235 = !DILocation(line: 506, column: 56, scope: !1211)
!1236 = !DILocation(line: 506, column: 23, scope: !1211, atomGroup: 7, atomRank: 2)
!1237 = !DILocation(line: 0, scope: !1211)
!1238 = !DILocation(line: 507, column: 25, scope: !1211, atomGroup: 8, atomRank: 2)
!1239 = !DILocation(line: 509, column: 23, scope: !1240, atomGroup: 9, atomRank: 2)
!1240 = distinct !DILexicalBlock(scope: !1211, file: !8, line: 509, column: 17)
!1241 = !DILocation(line: 509, column: 23, scope: !1240, atomGroup: 9, atomRank: 1)
!1242 = !DILocation(line: 512, column: 27, scope: !1211)
!1243 = !DILocation(line: 512, column: 23, scope: !1211)
!1244 = !DILocation(line: 512, column: 38, scope: !1211)
!1245 = !DILocation(line: 512, column: 34, scope: !1211)
!1246 = !DILocation(line: 512, column: 13, scope: !1211)
!1247 = !DILocation(line: 513, column: 50, scope: !1211)
!1248 = !DILocation(line: 513, column: 46, scope: !1211)
!1249 = !DILocation(line: 513, column: 13, scope: !1211)
!1250 = !DILocation(line: 514, column: 26, scope: !1211)
!1251 = !DILocation(line: 514, column: 22, scope: !1211)
!1252 = !DILocation(line: 514, column: 13, scope: !1211)
!1253 = !DILocation(line: 515, column: 13, scope: !1211)
!1254 = !DILocation(line: 516, column: 13, scope: !1211)
!1255 = !DILocation(line: 517, column: 33, scope: !1211)
!1256 = !DILocation(line: 517, column: 49, scope: !1211)
!1257 = !DILocation(line: 517, column: 22, scope: !1211)
!1258 = !DILocation(line: 517, column: 24, scope: !1211)
!1259 = !DILocation(line: 517, column: 24, scope: !1211, atomGroup: 11, atomRank: 2)
!1260 = !DILocation(line: 517, column: 24, scope: !1211, atomGroup: 11, atomRank: 1)
!1261 = !DILocation(line: 518, column: 33, scope: !1211)
!1262 = !DILocation(line: 518, column: 49, scope: !1211)
!1263 = !DILocation(line: 518, column: 22, scope: !1211)
!1264 = !DILocation(line: 518, column: 24, scope: !1211)
!1265 = !DILocation(line: 518, column: 24, scope: !1211, atomGroup: 12, atomRank: 2)
!1266 = !DILocation(line: 518, column: 24, scope: !1211, atomGroup: 12, atomRank: 1)
!1267 = !DILocation(line: 519, column: 22, scope: !1211)
!1268 = !DILocation(line: 519, column: 24, scope: !1211, atomGroup: 13, atomRank: 1)
!1269 = !DILocation(line: 520, column: 27, scope: !1211)
!1270 = !DILocation(line: 520, column: 23, scope: !1211)
!1271 = !DILocation(line: 520, column: 13, scope: !1211)
!1272 = !DILocation(line: 521, column: 22, scope: !1211)
!1273 = !DILocation(line: 521, column: 22, scope: !1211, atomGroup: 14, atomRank: 2)
!1274 = !DILocation(line: 521, column: 22, scope: !1211, atomGroup: 14, atomRank: 1)
!1275 = !DILocation(line: 523, column: 22, scope: !1218, atomGroup: 15, atomRank: 1)
!1276 = !DILocation(line: 523, column: 16, scope: !1218)
!1277 = !DILocation(line: 523, column: 22, scope: !1218)
!1278 = !DILocation(line: 523, column: 22, scope: !1218, atomGroup: 15, atomRank: 2)
!1279 = !DILocation(line: 524, column: 24, scope: !1217)
!1280 = !DILocation(line: 524, column: 24, scope: !1217, atomGroup: 16, atomRank: 2)
!1281 = !DILocation(line: 0, scope: !1217)
!1282 = !DILocation(line: 527, column: 19, scope: !1283, atomGroup: 17, atomRank: 2)
!1283 = distinct !DILexicalBlock(scope: !1217, file: !8, line: 527, column: 17)
!1284 = !DILocation(line: 527, column: 19, scope: !1283, atomGroup: 17, atomRank: 1)
!1285 = !DILocation(line: 530, column: 19, scope: !1286, atomGroup: 19, atomRank: 2)
!1286 = distinct !DILexicalBlock(scope: !1217, file: !8, line: 530, column: 17)
!1287 = !DILocation(line: 530, column: 19, scope: !1286, atomGroup: 19, atomRank: 1)
!1288 = !DILocation(line: 531, column: 37, scope: !1289)
!1289 = distinct !DILexicalBlock(scope: !1286, file: !8, line: 530, column: 36)
!1290 = !DILocation(line: 531, column: 33, scope: !1289)
!1291 = !DILocation(line: 531, column: 46, scope: !1289)
!1292 = !DILocation(line: 531, column: 42, scope: !1289)
!1293 = !DILocation(line: 531, column: 55, scope: !1289)
!1294 = !DILocation(line: 531, column: 17, scope: !1289)
!1295 = !DILocation(line: 532, column: 13, scope: !1289)
!1296 = !DILocation(line: 533, column: 24, scope: !1297)
!1297 = distinct !DILexicalBlock(scope: !1286, file: !8, line: 532, column: 20)
!1298 = !DILocation(line: 533, column: 41, scope: !1297, atomGroup: 20, atomRank: 2)
!1299 = !DILocation(line: 534, column: 23, scope: !1300, atomGroup: 21, atomRank: 2)
!1300 = distinct !DILexicalBlock(scope: !1297, file: !8, line: 534, column: 21)
!1301 = !DILocation(line: 534, column: 23, scope: !1300, atomGroup: 21, atomRank: 1)
!1302 = !DILocation(line: 537, column: 37, scope: !1297)
!1303 = !DILocation(line: 537, column: 33, scope: !1297)
!1304 = !DILocation(line: 537, column: 46, scope: !1297)
!1305 = !DILocation(line: 537, column: 42, scope: !1297)
!1306 = !DILocation(line: 537, column: 17, scope: !1297)
!1307 = !DILocation(line: 539, column: 25, scope: !1217)
!1308 = !DILocation(line: 539, column: 25, scope: !1217, atomGroup: 23, atomRank: 2)
!1309 = !DILocation(line: 539, column: 25, scope: !1217, atomGroup: 23, atomRank: 1)
!1310 = !DILocation(line: 540, column: 29, scope: !1311, atomGroup: 24, atomRank: 2)
!1311 = distinct !DILexicalBlock(scope: !1217, file: !8, line: 540, column: 17)
!1312 = !DILocation(line: 540, column: 29, scope: !1311, atomGroup: 24, atomRank: 1)
!1313 = !DILocation(line: 541, column: 44, scope: !1314)
!1314 = distinct !DILexicalBlock(scope: !1311, file: !8, line: 540, column: 47)
!1315 = !DILocation(line: 541, column: 17, scope: !1314)
!1316 = !DILocation(line: 542, column: 26, scope: !1314)
!1317 = !DILocation(line: 542, column: 26, scope: !1314, atomGroup: 25, atomRank: 2)
!1318 = !DILocation(line: 542, column: 26, scope: !1314, atomGroup: 25, atomRank: 1)
!1319 = !DILocation(line: 543, column: 13, scope: !1314)
!1320 = !DILocation(line: 545, column: 27, scope: !1222)
!1321 = !DILocation(line: 545, column: 27, scope: !1222, atomGroup: 26, atomRank: 2)
!1322 = !DILocation(line: 545, column: 16, scope: !1222, atomGroup: 26, atomRank: 1)
!1323 = !DILocation(line: 0, scope: !1221)
!1324 = !DILocation(line: 548, column: 13, scope: !1325)
!1325 = distinct !DILexicalBlock(scope: !1221, file: !8, line: 548, column: 13)
!1326 = !DILocation(line: 548, column: 13, scope: !1325, atomGroup: 28, atomRank: 2)
!1327 = !DILocation(line: 553, column: 18, scope: !1328, atomGroup: 32, atomRank: 1)
!1328 = distinct !DILexicalBlock(scope: !1221, file: !8, line: 553, column: 13)
!1329 = !DILocation(line: 554, column: 13, scope: !1330)
!1330 = distinct !DILexicalBlock(scope: !1328, file: !8, line: 553, column: 24)
!1331 = !DILocation(line: 555, column: 44, scope: !1330)
!1332 = !DILocation(line: 555, column: 13, scope: !1330)
!1333 = !DILocation(line: 556, column: 9, scope: !1330)
!1334 = !DILocation(line: 558, column: 1, scope: !1202, atomGroup: 33, atomRank: 1)
!1335 = !DISubprogram(name: "Vec3_Scale", scope: !8, file: !8, line: 34, type: !1336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1336 = !DISubroutineType(types: !1337)
!1337 = !{null, !813, !813, !3}
!1338 = !DISubprogram(name: "EftMath_Spline3", scope: !8, file: !8, line: 61, type: !1336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1339 = distinct !DISubprogram(name: "EftRingShot_UpdateFixed", scope: !8, file: !8, line: 561, type: !911, scopeLine: 561, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1340, keyInstructions: true)
!1340 = !{!1341, !1342, !1343, !1344, !1345}
!1341 = !DILocalVariable(name: "objId", arg: 1, scope: !1339, file: !8, line: 561, type: !55)
!1342 = !DILocalVariable(name: "task", arg: 2, scope: !1339, file: !8, line: 561, type: !311)
!1343 = !DILocalVariable(name: "w", scope: !1339, file: !8, line: 562, type: !355)
!1344 = !DILocalVariable(name: "arg", scope: !1339, file: !8, line: 563, type: !148)
!1345 = !DILocalVariable(name: "opp", scope: !1346, file: !8, line: 567, type: !55)
!1346 = distinct !DILexicalBlock(scope: !1347, file: !8, line: 566, column: 44)
!1347 = distinct !DILexicalBlock(scope: !1348, file: !8, line: 566, column: 13)
!1348 = distinct !DILexicalBlock(scope: !1349, file: !8, line: 565, column: 30)
!1349 = distinct !DILexicalBlock(scope: !1339, file: !8, line: 565, column: 9)
!1350 = !DILocation(line: 0, scope: !1339)
!1351 = !DILocation(line: 562, column: 44, scope: !1339)
!1352 = !DILocation(line: 562, column: 44, scope: !1339, atomGroup: 1, atomRank: 2)
!1353 = !DILocation(line: 563, column: 42, scope: !1339)
!1354 = !DILocation(line: 563, column: 42, scope: !1339, atomGroup: 2, atomRank: 2)
!1355 = !DILocation(line: 565, column: 14, scope: !1349)
!1356 = !DILocation(line: 565, column: 20, scope: !1349)
!1357 = !DILocation(line: 565, column: 20, scope: !1349, atomGroup: 3, atomRank: 2)
!1358 = !DILocation(line: 565, column: 9, scope: !1349, atomGroup: 3, atomRank: 1)
!1359 = !DILocation(line: 566, column: 13, scope: !1347)
!1360 = !DILocation(line: 566, column: 13, scope: !1347, atomGroup: 4, atomRank: 2)
!1361 = !DILocation(line: 566, column: 13, scope: !1347, atomGroup: 4, atomRank: 1)
!1362 = !DILocation(line: 567, column: 56, scope: !1346)
!1363 = !DILocation(line: 567, column: 23, scope: !1346, atomGroup: 5, atomRank: 2)
!1364 = !DILocation(line: 0, scope: !1346)
!1365 = !DILocation(line: 569, column: 47, scope: !1346)
!1366 = !DILocation(line: 569, column: 43, scope: !1346)
!1367 = !DILocation(line: 569, column: 13, scope: !1346)
!1368 = !DILocation(line: 570, column: 47, scope: !1346)
!1369 = !DILocation(line: 570, column: 43, scope: !1346)
!1370 = !DILocation(line: 570, column: 13, scope: !1346)
!1371 = !DILocation(line: 571, column: 40, scope: !1346)
!1372 = !DILocation(line: 571, column: 13, scope: !1346)
!1373 = !DILocation(line: 572, column: 22, scope: !1346)
!1374 = !DILocation(line: 572, column: 22, scope: !1346, atomGroup: 6, atomRank: 2)
!1375 = !DILocation(line: 572, column: 22, scope: !1346, atomGroup: 6, atomRank: 1)
!1376 = !DILocation(line: 573, column: 9, scope: !1346)
!1377 = !DILocation(line: 575, column: 31, scope: !1378)
!1378 = distinct !DILexicalBlock(scope: !1349, file: !8, line: 574, column: 12)
!1379 = !DILocation(line: 575, column: 9, scope: !1378)
!1380 = !DILocation(line: 577, column: 1, scope: !1339, atomGroup: 7, atomRank: 1)
!1381 = distinct !DISubprogram(name: "EftRingShot_ReapShots", scope: !8, file: !8, line: 580, type: !1382, scopeLine: 580, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1384, keyInstructions: true)
!1382 = !DISubroutineType(types: !1383)
!1383 = !{!55, !311}
!1384 = !{!1385, !1386, !1387, !1388, !1389}
!1385 = !DILocalVariable(name: "task", arg: 1, scope: !1381, file: !8, line: 580, type: !311)
!1386 = !DILocalVariable(name: "alive", scope: !1381, file: !8, line: 581, type: !55)
!1387 = !DILocalVariable(name: "w", scope: !1381, file: !8, line: 582, type: !355)
!1388 = !DILocalVariable(name: "shot", scope: !1381, file: !8, line: 583, type: !230)
!1389 = !DILocalVariable(name: "i", scope: !1381, file: !8, line: 584, type: !55)
!1390 = !DILocation(line: 0, scope: !1381)
!1391 = !DILocation(line: 582, column: 44, scope: !1381)
!1392 = !DILocation(line: 582, column: 44, scope: !1381, atomGroup: 2, atomRank: 2)
!1393 = !DILocation(line: 586, column: 28, scope: !1381)
!1394 = !DILocation(line: 586, column: 5, scope: !1381, atomGroup: 237, atomRank: 1)
!1395 = !DILocation(line: 587, column: 39, scope: !1396)
!1396 = distinct !DILexicalBlock(scope: !1397, file: !8, line: 587, column: 13)
!1397 = distinct !DILexicalBlock(scope: !1398, file: !8, line: 586, column: 55)
!1398 = distinct !DILexicalBlock(scope: !1381, file: !8, line: 586, column: 5)
!1399 = !DILocation(line: 587, column: 33, scope: !1396)
!1400 = !DILocation(line: 587, column: 13, scope: !1396)
!1401 = !DILocation(line: 587, column: 13, scope: !1396, atomGroup: 7, atomRank: 2)
!1402 = !DILocation(line: 587, column: 13, scope: !1396, atomGroup: 7, atomRank: 1)
!1403 = !DILocation(line: 590, column: 24, scope: !1404, atomGroup: 9, atomRank: 1)
!1404 = distinct !DILexicalBlock(scope: !1396, file: !8, line: 589, column: 16)
!1405 = !DILocation(line: 586, column: 43, scope: !1398, atomGroup: 10, atomRank: 2)
!1406 = !DILocation(line: 586, column: 51, scope: !1398, atomGroup: 11, atomRank: 2)
!1407 = !DILocation(line: 586, column: 36, scope: !1398, atomGroup: 5, atomRank: 1)
!1408 = !DILocation(line: 586, column: 5, scope: !1381, atomGroup: 6, atomRank: 1)
!1409 = distinct !{!1409, !1410, !1411}
!1410 = !DILocation(line: 586, column: 5, scope: !1381)
!1411 = !DILocation(line: 592, column: 5, scope: !1381)
!1412 = !DILocation(line: 593, column: 5, scope: !1381, atomGroup: 14, atomRank: 1)
!1413 = distinct !DISubprogram(name: "EftRingShot_UpdateShots", scope: !8, file: !8, line: 597, type: !1414, scopeLine: 597, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1416, keyInstructions: true)
!1414 = !DISubroutineType(types: !1415)
!1415 = !{!55, !55, !311}
!1416 = !{!1417, !1418, !1419}
!1417 = !DILocalVariable(name: "objId", arg: 1, scope: !1413, file: !8, line: 597, type: !55)
!1418 = !DILocalVariable(name: "task", arg: 2, scope: !1413, file: !8, line: 597, type: !311)
!1419 = !DILocalVariable(name: "w", scope: !1413, file: !8, line: 598, type: !355)
!1420 = !DILocation(line: 0, scope: !1413)
!1421 = !DILocation(line: 598, column: 44, scope: !1413)
!1422 = !DILocation(line: 598, column: 44, scope: !1413, atomGroup: 1, atomRank: 2)
!1423 = !DILocation(line: 600, column: 16, scope: !1413)
!1424 = !DILocation(line: 600, column: 16, scope: !1413, atomGroup: 2, atomRank: 2)
!1425 = !DILocation(line: 600, column: 5, scope: !1413, atomGroup: 2, atomRank: 1)
!1426 = !DILocation(line: 602, column: 13, scope: !1427)
!1427 = distinct !DILexicalBlock(scope: !1413, file: !8, line: 600, column: 22)
!1428 = !DILocation(line: 603, column: 13, scope: !1427, atomGroup: 3, atomRank: 1)
!1429 = !DILocation(line: 605, column: 13, scope: !1427)
!1430 = !DILocation(line: 606, column: 13, scope: !1427, atomGroup: 4, atomRank: 1)
!1431 = !DILocation(line: 608, column: 13, scope: !1427)
!1432 = !DILocation(line: 609, column: 13, scope: !1427, atomGroup: 5, atomRank: 1)
!1433 = !DILocation(line: 611, column: 13, scope: !1427)
!1434 = !DILocation(line: 612, column: 13, scope: !1427, atomGroup: 6, atomRank: 1)
!1435 = !DILocation(line: 0, scope: !1381, inlinedAt: !1436)
!1436 = distinct !DILocation(line: 614, column: 12, scope: !1413)
!1437 = !DILocation(line: 582, column: 44, scope: !1381, inlinedAt: !1436, atomGroup: 2, atomRank: 2)
!1438 = !DILocation(line: 586, column: 28, scope: !1381, inlinedAt: !1436)
!1439 = !DILocation(line: 586, column: 5, scope: !1381, inlinedAt: !1436, atomGroup: 237, atomRank: 1)
!1440 = !DILocation(line: 587, column: 39, scope: !1396, inlinedAt: !1436)
!1441 = !DILocation(line: 587, column: 33, scope: !1396, inlinedAt: !1436)
!1442 = !DILocation(line: 587, column: 13, scope: !1396, inlinedAt: !1436)
!1443 = !DILocation(line: 587, column: 13, scope: !1396, inlinedAt: !1436, atomGroup: 7, atomRank: 2)
!1444 = !DILocation(line: 587, column: 13, scope: !1396, inlinedAt: !1436, atomGroup: 7, atomRank: 1)
!1445 = !DILocation(line: 590, column: 24, scope: !1404, inlinedAt: !1436, atomGroup: 9, atomRank: 1)
!1446 = !DILocation(line: 586, column: 43, scope: !1398, inlinedAt: !1436, atomGroup: 10, atomRank: 2)
!1447 = !DILocation(line: 586, column: 51, scope: !1398, inlinedAt: !1436, atomGroup: 11, atomRank: 2)
!1448 = !DILocation(line: 586, column: 36, scope: !1398, inlinedAt: !1436, atomGroup: 5, atomRank: 1)
!1449 = !DILocation(line: 586, column: 5, scope: !1381, inlinedAt: !1436, atomGroup: 6, atomRank: 1)
!1450 = distinct !{!1450, !1451, !1452}
!1451 = !DILocation(line: 586, column: 5, scope: !1381, inlinedAt: !1436)
!1452 = !DILocation(line: 592, column: 5, scope: !1381, inlinedAt: !1436)
!1453 = !DILocation(line: 614, column: 5, scope: !1413, atomGroup: 8, atomRank: 1)
!1454 = distinct !DISubprogram(name: "EftRingShot_AddHit", scope: !8, file: !8, line: 619, type: !1455, scopeLine: 619, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1457, keyInstructions: true)
!1455 = !DISubroutineType(types: !1456)
!1456 = !{null, !311, !55}
!1457 = !{!1458, !1459, !1460, !1478, !1479, !1480, !1483, !1484, !1486}
!1458 = !DILocalVariable(name: "task", arg: 1, scope: !1454, file: !8, line: 619, type: !311)
!1459 = !DILocalVariable(name: "last", arg: 2, scope: !1454, file: !8, line: 619, type: !55)
!1460 = !DILocalVariable(name: "rec", scope: !1454, file: !8, line: 620, type: !1461)
!1461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1462, size: 32)
!1462 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftHitRec", file: !8, line: 115, baseType: !1463)
!1463 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftHitRec", file: !8, line: 108, size: 832, elements: !1464)
!1464 = !{!1465, !1469, !1473, !1474, !1475, !1477}
!1465 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1463, file: !8, line: 109, baseType: !1466, size: 128)
!1466 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 128, elements: !1467)
!1467 = !{!1468}
!1468 = !DISubrange(count: 16)
!1469 = !DIDerivedType(tag: DW_TAG_member, name: "path", scope: !1463, file: !8, line: 110, baseType: !1470, size: 512, offset: 128)
!1470 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1471, size: 512, elements: !66)
!1471 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !1472)
!1472 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1473 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1463, file: !8, line: 111, baseType: !53, size: 32, offset: 640)
!1474 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !1463, file: !8, line: 112, baseType: !91, size: 96, offset: 672)
!1475 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1463, file: !8, line: 113, baseType: !1476, size: 32, offset: 768)
!1476 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !312, size: 32)
!1477 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !1463, file: !8, line: 114, baseType: !148, size: 32, offset: 800)
!1478 = !DILocalVariable(name: "w", scope: !1454, file: !8, line: 621, type: !355)
!1479 = !DILocalVariable(name: "radius", scope: !1454, file: !8, line: 622, type: !3)
!1480 = !DILocalVariable(name: "a", scope: !1481, file: !8, line: 634, type: !61)
!1481 = distinct !DILexicalBlock(scope: !1482, file: !8, line: 633, column: 17)
!1482 = distinct !DILexicalBlock(scope: !1454, file: !8, line: 632, column: 36)
!1483 = !DILocalVariable(name: "b", scope: !1481, file: !8, line: 635, type: !61)
!1484 = !DILocalVariable(name: "a", scope: !1485, file: !8, line: 643, type: !61)
!1485 = distinct !DILexicalBlock(scope: !1482, file: !8, line: 642, column: 17)
!1486 = !DILocalVariable(name: "b", scope: !1485, file: !8, line: 644, type: !61)
!1487 = !DILocation(line: 0, scope: !1454)
!1488 = !DILocation(line: 621, column: 44, scope: !1454)
!1489 = !DILocation(line: 621, column: 44, scope: !1454, atomGroup: 1, atomRank: 2)
!1490 = !DILocation(line: 624, column: 11, scope: !1454, atomGroup: 2, atomRank: 3)
!1491 = !DILocation(line: 624, column: 11, scope: !1454, atomGroup: 2, atomRank: 2)
!1492 = !DILocation(line: 625, column: 17, scope: !1454)
!1493 = !DILocation(line: 625, column: 49, scope: !1454)
!1494 = !DILocation(line: 625, column: 27, scope: !1454)
!1495 = !DILocation(line: 625, column: 25, scope: !1454, atomGroup: 3, atomRank: 2)
!1496 = !DILocation(line: 626, column: 46, scope: !1454)
!1497 = !DILocation(line: 626, column: 93, scope: !1454)
!1498 = !DILocation(line: 626, column: 53, scope: !1454, atomGroup: 4, atomRank: 1)
!1499 = !DILocation(line: 627, column: 17, scope: !1454, atomGroup: 5, atomRank: 2)
!1500 = !DILocation(line: 627, column: 10, scope: !1454)
!1501 = !DILocation(line: 627, column: 15, scope: !1454, atomGroup: 5, atomRank: 1)
!1502 = !DILocation(line: 628, column: 19, scope: !1454)
!1503 = !DILocation(line: 628, column: 19, scope: !1454, atomGroup: 6, atomRank: 2)
!1504 = !DILocation(line: 628, column: 10, scope: !1454)
!1505 = !DILocation(line: 628, column: 14, scope: !1454, atomGroup: 6, atomRank: 1)
!1506 = !DILocation(line: 629, column: 9, scope: !1507, atomGroup: 7, atomRank: 2)
!1507 = distinct !DILexicalBlock(scope: !1454, file: !8, line: 629, column: 9)
!1508 = !DILocation(line: 629, column: 9, scope: !1507, atomGroup: 7, atomRank: 1)
!1509 = !DILocation(line: 630, column: 14, scope: !1510)
!1510 = distinct !DILexicalBlock(scope: !1507, file: !8, line: 629, column: 15)
!1511 = !DILocation(line: 630, column: 20, scope: !1510)
!1512 = !DILocation(line: 630, column: 20, scope: !1510, atomGroup: 8, atomRank: 2)
!1513 = !DILocation(line: 630, column: 20, scope: !1510, atomGroup: 8, atomRank: 1)
!1514 = !DILocation(line: 632, column: 16, scope: !1454)
!1515 = !DILocation(line: 631, column: 5, scope: !1510)
!1516 = !DILocation(line: 632, column: 21, scope: !1454)
!1517 = !DILocation(line: 632, column: 26, scope: !1454)
!1518 = !DILocation(line: 632, column: 26, scope: !1454, atomGroup: 9, atomRank: 3)
!1519 = !DILocation(line: 632, column: 5, scope: !1454, atomGroup: 9, atomRank: 1)
!1520 = !DILocation(line: 634, column: 39, scope: !1481, atomGroup: 10, atomRank: 3)
!1521 = !DILocation(line: 0, scope: !1481)
!1522 = !DILocation(line: 635, column: 39, scope: !1481, atomGroup: 11, atomRank: 3)
!1523 = !DILocation(line: 637, column: 35, scope: !1481)
!1524 = !DILocation(line: 637, column: 31, scope: !1481)
!1525 = !DILocation(line: 637, column: 47, scope: !1481)
!1526 = !DILocation(line: 637, column: 43, scope: !1481)
!1527 = !DILocation(line: 637, column: 13, scope: !1481)
!1528 = !DILocation(line: 638, column: 47, scope: !1481)
!1529 = !DILocation(line: 638, column: 43, scope: !1481)
!1530 = !DILocation(line: 638, column: 13, scope: !1481)
!1531 = !DILocation(line: 639, column: 13, scope: !1481)
!1532 = !DILocation(line: 643, column: 39, scope: !1485, atomGroup: 13, atomRank: 3)
!1533 = !DILocation(line: 0, scope: !1485)
!1534 = !DILocation(line: 644, column: 39, scope: !1485, atomGroup: 14, atomRank: 3)
!1535 = !DILocation(line: 646, column: 34, scope: !1485)
!1536 = !DILocation(line: 646, column: 30, scope: !1485)
!1537 = !DILocation(line: 646, column: 13, scope: !1485)
!1538 = !DILocation(line: 647, column: 34, scope: !1485)
!1539 = !DILocation(line: 647, column: 30, scope: !1485)
!1540 = !DILocation(line: 647, column: 13, scope: !1485)
!1541 = !DILocation(line: 648, column: 13, scope: !1485)
!1542 = !DILocation(line: 654, column: 5, scope: !1454)
!1543 = !DILocation(line: 655, column: 1, scope: !1454)
!1544 = !DILocation(line: 655, column: 1, scope: !1454, atomGroup: 17, atomRank: 1)
!1545 = !DISubprogram(name: "EftHit_GetNew", scope: !8, file: !8, line: 54, type: !1546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1546 = !DISubroutineType(types: !1547)
!1547 = !{!307}
!1548 = !DISubprogram(name: "EftEmit_GetTrailWidth", scope: !8, file: !8, line: 84, type: !1549, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1549 = !DISubroutineType(types: !1550)
!1550 = !{!3, !1551}
!1551 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 64)
!1552 = !DISubprogram(name: "EftHitArena_AllocBox", scope: !8, file: !8, line: 57, type: !1546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1553 = !DISubprogram(name: "ColCapsule_Set", scope: !8, file: !8, line: 97, type: !1554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1554 = !DISubroutineType(types: !1555)
!1555 = !{null, !307, !813, !813, !3}
!1556 = !DISubprogram(name: "EftHit_SetShapeBoxes", scope: !8, file: !8, line: 59, type: !1557, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1557 = !DISubroutineType(types: !1558)
!1558 = !{null, !307, !307, !307}
!1559 = !DISubprogram(name: "EftHitArena_AllocSphere", scope: !8, file: !8, line: 56, type: !1546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1560 = !DISubprogram(name: "ColSphere_Set", scope: !8, file: !8, line: 98, type: !1561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1561 = !DISubroutineType(types: !1562)
!1562 = !{null, !307, !813, !3}
!1563 = !DISubprogram(name: "EftHit_SetShapeSpheres", scope: !8, file: !8, line: 58, type: !1557, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1564 = !DISubprogram(name: "EftHit_Add", scope: !8, file: !8, line: 55, type: !876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1565 = distinct !DISubprogram(name: "EftRingShot_Draw", scope: !8, file: !8, line: 658, type: !1566, scopeLine: 658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1568, keyInstructions: true)
!1566 = !DISubroutineType(types: !1567)
!1567 = !{null, !55, !311, !1190, !55}
!1568 = !{!1569, !1570, !1571, !1572, !1573, !1574, !1575, !1576, !1581}
!1569 = !DILocalVariable(name: "objId", arg: 1, scope: !1565, file: !8, line: 658, type: !55)
!1570 = !DILocalVariable(name: "task", arg: 2, scope: !1565, file: !8, line: 658, type: !311)
!1571 = !DILocalVariable(name: "model", arg: 3, scope: !1565, file: !8, line: 658, type: !1190)
!1572 = !DILocalVariable(name: "mode", arg: 4, scope: !1565, file: !8, line: 658, type: !55)
!1573 = !DILocalVariable(name: "w", scope: !1565, file: !8, line: 659, type: !355)
!1574 = !DILocalVariable(name: "part", scope: !1565, file: !8, line: 660, type: !55)
!1575 = !DILocalVariable(name: "sub", scope: !1565, file: !8, line: 661, type: !55)
!1576 = !DILocalVariable(name: "def", scope: !1577, file: !8, line: 665, type: !132)
!1577 = distinct !DILexicalBlock(scope: !1578, file: !8, line: 664, column: 41)
!1578 = distinct !DILexicalBlock(scope: !1579, file: !8, line: 664, column: 13)
!1579 = distinct !DILexicalBlock(scope: !1580, file: !8, line: 663, column: 41)
!1580 = distinct !DILexicalBlock(scope: !1565, file: !8, line: 663, column: 5)
!1581 = !DILocalVariable(name: "spawn", scope: !1582, file: !8, line: 668, type: !55)
!1582 = distinct !DILexicalBlock(scope: !1583, file: !8, line: 667, column: 52)
!1583 = distinct !DILexicalBlock(scope: !1577, file: !8, line: 667, column: 13)
!1584 = !DILocation(line: 0, scope: !1565)
!1585 = !DILocation(line: 659, column: 44, scope: !1565)
!1586 = !DILocation(line: 659, column: 44, scope: !1565, atomGroup: 1, atomRank: 2)
!1587 = !DILocation(line: 663, column: 5, scope: !1565, atomGroup: 241, atomRank: 1)
!1588 = !DILocation(line: 664, column: 21, scope: !1578)
!1589 = !DILocation(line: 664, column: 13, scope: !1578)
!1590 = !DILocation(line: 664, column: 31, scope: !1578)
!1591 = !DILocation(line: 664, column: 26, scope: !1578)
!1592 = !DILocation(line: 664, column: 26, scope: !1578, atomGroup: 5, atomRank: 2)
!1593 = !DILocation(line: 664, column: 26, scope: !1578, atomGroup: 5, atomRank: 1)
!1594 = !DILocation(line: 665, column: 52, scope: !1577)
!1595 = !DILocation(line: 665, column: 70, scope: !1577, atomGroup: 6, atomRank: 2)
!1596 = !DILocation(line: 0, scope: !1577)
!1597 = !DILocation(line: 667, column: 38, scope: !1583)
!1598 = !DILocation(line: 667, column: 31, scope: !1583, atomGroup: 238, atomRank: 1)
!1599 = !DILocation(line: 667, column: 13, scope: !1577, atomGroup: 239, atomRank: 1)
!1600 = !DILocation(line: 670, column: 56, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1582, file: !8, line: 670, column: 21)
!1602 = !DILocation(line: 670, column: 51, scope: !1601)
!1603 = !DILocation(line: 670, column: 21, scope: !1601)
!1604 = !DILocation(line: 670, column: 21, scope: !1601, atomGroup: 10, atomRank: 2)
!1605 = !DILocation(line: 670, column: 21, scope: !1601, atomGroup: 10, atomRank: 1)
!1606 = !DILocation(line: 673, column: 26, scope: !1607, atomGroup: 12, atomRank: 1)
!1607 = distinct !DILexicalBlock(scope: !1582, file: !8, line: 673, column: 21)
!1608 = !DILocation(line: 674, column: 91, scope: !1609)
!1609 = distinct !DILexicalBlock(scope: !1607, file: !8, line: 673, column: 32)
!1610 = !DILocation(line: 674, column: 97, scope: !1609)
!1611 = !DILocation(line: 675, column: 52, scope: !1609)
!1612 = !DILocation(line: 674, column: 29, scope: !1609, atomGroup: 13, atomRank: 2)
!1613 = !DILocation(line: 0, scope: !1582)
!1614 = !DILocation(line: 676, column: 17, scope: !1609)
!1615 = !DILocation(line: 677, column: 29, scope: !1616, atomGroup: 14, atomRank: 2)
!1616 = distinct !DILexicalBlock(scope: !1607, file: !8, line: 676, column: 24)
!1617 = !DILocation(line: 0, scope: !1607)
!1618 = !DILocation(line: 679, column: 24, scope: !1619)
!1619 = distinct !DILexicalBlock(scope: !1582, file: !8, line: 679, column: 21)
!1620 = !DILocation(line: 679, column: 30, scope: !1619)
!1621 = !DILocation(line: 679, column: 30, scope: !1619, atomGroup: 15, atomRank: 2)
!1622 = !DILocation(line: 679, column: 30, scope: !1619, atomGroup: 15, atomRank: 1)
!1623 = !DILocation(line: 682, column: 27, scope: !1624, atomGroup: 17, atomRank: 2)
!1624 = distinct !DILexicalBlock(scope: !1582, file: !8, line: 682, column: 21)
!1625 = !DILocation(line: 682, column: 27, scope: !1624, atomGroup: 17, atomRank: 1)
!1626 = !DILocation(line: 683, column: 105, scope: !1627)
!1627 = distinct !DILexicalBlock(scope: !1624, file: !8, line: 682, column: 33)
!1628 = !DILocation(line: 683, column: 21, scope: !1627)
!1629 = !DILocation(line: 684, column: 17, scope: !1627)
!1630 = !DILocation(line: 667, column: 48, scope: !1583, atomGroup: 18, atomRank: 2)
!1631 = !DILocation(line: 667, column: 33, scope: !1583)
!1632 = !DILocation(line: 667, column: 31, scope: !1583, atomGroup: 8, atomRank: 1)
!1633 = !DILocation(line: 667, column: 13, scope: !1577, atomGroup: 9, atomRank: 1)
!1634 = distinct !{!1634, !1635, !1636}
!1635 = !DILocation(line: 667, column: 13, scope: !1577)
!1636 = !DILocation(line: 685, column: 13, scope: !1577)
!1637 = !DILocation(line: 663, column: 37, scope: !1580, atomGroup: 20, atomRank: 2)
!1638 = !DILocation(line: 663, column: 25, scope: !1580, atomGroup: 3, atomRank: 1)
!1639 = !DILocation(line: 663, column: 5, scope: !1565, atomGroup: 4, atomRank: 1)
!1640 = distinct !{!1640, !1641, !1642}
!1641 = !DILocation(line: 663, column: 5, scope: !1565)
!1642 = !DILocation(line: 687, column: 5, scope: !1565)
!1643 = !DILocation(line: 688, column: 1, scope: !1565, atomGroup: 22, atomRank: 1)
!1644 = !DISubprogram(name: "EftEmit_IsPartDeferred", scope: !8, file: !8, line: 73, type: !1645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1645 = !DISubroutineType(types: !1646)
!1646 = !{!55, !1190, !55, !55}
!1647 = !DISubprogram(name: "EftEmit_GetFlagsFromReq", scope: !8, file: !8, line: 76, type: !1648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1648 = !DISubroutineType(types: !1649)
!1649 = !{!55, !1190, !1551, !55, !55, !55, !55, !55}
!1650 = !DISubprogram(name: "EftEmit_GetResetFlags", scope: !8, file: !8, line: 77, type: !1651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1651 = !DISubroutineType(types: !1652)
!1652 = !{!55, !1190, !1551, !55, !55}
!1653 = !DISubprogram(name: "EftEmit_SpawnOwn", scope: !8, file: !8, line: 78, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1654 = !DISubroutineType(types: !1655)
!1655 = !{null, !1190, !1551, !307, !813, !813, !55, !55, !55, !3}
!1656 = distinct !DISubprogram(name: "EftRingShot_Init", scope: !8, file: !8, line: 691, type: !1657, scopeLine: 691, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1660, keyInstructions: true)
!1657 = !DISubroutineType(types: !1658)
!1658 = !{null, !311, !1659}
!1659 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 64)
!1660 = !{!1661, !1662, !1663, !1671, !1672, !1673, !1674}
!1661 = !DILocalVariable(name: "task", arg: 1, scope: !1656, file: !8, line: 691, type: !311)
!1662 = !DILocalVariable(name: "arg", arg: 2, scope: !1656, file: !8, line: 691, type: !1659)
!1663 = !DILocalVariable(name: "mgr", scope: !1656, file: !8, line: 692, type: !1664)
!1664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1665, size: 32)
!1665 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRingShotMgr", file: !13, line: 197, baseType: !1666)
!1666 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRingShotMgr", file: !13, line: 193, size: 6432, elements: !1667)
!1667 = !{!1668, !1669, !1670}
!1668 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1666, file: !13, line: 194, baseType: !55, size: 32)
!1669 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !1666, file: !13, line: 195, baseType: !101, size: 6368, offset: 32)
!1670 = !DIDerivedType(tag: DW_TAG_member, name: "unk320", scope: !1666, file: !13, line: 196, baseType: !55, size: 32, offset: 6400)
!1671 = !DILocalVariable(name: "w", scope: !1656, file: !8, line: 693, type: !355)
!1672 = !DILocalVariable(name: "model", scope: !1656, file: !8, line: 694, type: !100)
!1673 = !DILocalVariable(name: "def", scope: !1656, file: !8, line: 695, type: !162)
!1674 = !DILocalVariable(name: "id", scope: !1656, file: !8, line: 696, type: !55)
!1675 = !DILocation(line: 0, scope: !1656)
!1676 = !DILocation(line: 692, column: 43, scope: !1656)
!1677 = !DILocation(line: 692, column: 68, scope: !1656)
!1678 = !DILocation(line: 692, column: 68, scope: !1656, atomGroup: 1, atomRank: 2)
!1679 = !DILocation(line: 693, column: 44, scope: !1656)
!1680 = !DILocation(line: 693, column: 44, scope: !1656, atomGroup: 2, atomRank: 2)
!1681 = !DILocation(line: 698, column: 12, scope: !1656)
!1682 = !DILocation(line: 698, column: 5, scope: !1656)
!1683 = !DILocation(line: 699, column: 14, scope: !1656, atomGroup: 3, atomRank: 2)
!1684 = !DILocation(line: 699, column: 8, scope: !1656)
!1685 = !DILocation(line: 699, column: 12, scope: !1656, atomGroup: 3, atomRank: 1)
!1686 = !DILocation(line: 700, column: 19, scope: !1656, atomGroup: 4, atomRank: 2)
!1687 = !DILocation(line: 701, column: 16, scope: !1656)
!1688 = !DILocation(line: 701, column: 16, scope: !1656, atomGroup: 5, atomRank: 2)
!1689 = !DILocation(line: 702, column: 21, scope: !1656)
!1690 = !DILocation(line: 702, column: 21, scope: !1656, atomGroup: 6, atomRank: 2)
!1691 = !DILocation(line: 702, column: 8, scope: !1656)
!1692 = !DILocation(line: 702, column: 14, scope: !1656, atomGroup: 6, atomRank: 1)
!1693 = !DILocation(line: 703, column: 22, scope: !1656)
!1694 = !DILocation(line: 703, column: 22, scope: !1656, atomGroup: 7, atomRank: 2)
!1695 = !DILocation(line: 703, column: 8, scope: !1656)
!1696 = !DILocation(line: 703, column: 15, scope: !1656, atomGroup: 7, atomRank: 1)
!1697 = !DILocation(line: 704, column: 20, scope: !1656)
!1698 = !DILocation(line: 704, column: 20, scope: !1656, atomGroup: 8, atomRank: 2)
!1699 = !DILocation(line: 704, column: 8, scope: !1656)
!1700 = !DILocation(line: 704, column: 13, scope: !1656, atomGroup: 8, atomRank: 1)
!1701 = !DILocation(line: 705, column: 8, scope: !1656)
!1702 = !DILocation(line: 705, column: 17, scope: !1656, atomGroup: 9, atomRank: 1)
!1703 = !DILocation(line: 706, column: 21, scope: !1656)
!1704 = !DILocation(line: 706, column: 16, scope: !1656)
!1705 = !DILocation(line: 706, column: 33, scope: !1656)
!1706 = !DILocation(line: 706, column: 28, scope: !1656)
!1707 = !DILocation(line: 706, column: 26, scope: !1656, atomGroup: 10, atomRank: 2)
!1708 = !DILocation(line: 706, column: 8, scope: !1656)
!1709 = !DILocation(line: 706, column: 14, scope: !1656, atomGroup: 10, atomRank: 1)
!1710 = !DILocation(line: 707, column: 8, scope: !1656)
!1711 = !DILocation(line: 707, column: 16, scope: !1656, atomGroup: 11, atomRank: 1)
!1712 = !DILocation(line: 708, column: 8, scope: !1656)
!1713 = !DILocation(line: 708, column: 14, scope: !1656, atomGroup: 12, atomRank: 1)
!1714 = !DILocation(line: 709, column: 23, scope: !1656)
!1715 = !DILocation(line: 709, column: 5, scope: !1656)
!1716 = !DILocation(line: 710, column: 39, scope: !1656)
!1717 = !DILocation(line: 710, column: 36, scope: !1656)
!1718 = !DILocation(line: 710, column: 15, scope: !1656, atomGroup: 13, atomRank: 3)
!1719 = !DILocation(line: 710, column: 15, scope: !1656, atomGroup: 13, atomRank: 2)
!1720 = !DILocation(line: 710, column: 8, scope: !1656)
!1721 = !DILocation(line: 710, column: 13, scope: !1656, atomGroup: 13, atomRank: 1)
!1722 = !DILocation(line: 711, column: 15, scope: !1656, atomGroup: 14, atomRank: 3)
!1723 = !DILocation(line: 712, column: 12, scope: !1724, atomGroup: 15, atomRank: 1)
!1724 = distinct !DILexicalBlock(scope: !1656, file: !8, line: 712, column: 9)
!1725 = !DILocation(line: 716, column: 5, scope: !1726)
!1726 = distinct !DILexicalBlock(scope: !1727, file: !8, line: 714, column: 29)
!1727 = distinct !DILexicalBlock(scope: !1724, file: !8, line: 714, column: 16)
!1728 = !DILocation(line: 718, column: 5, scope: !1729)
!1729 = distinct !DILexicalBlock(scope: !1730, file: !8, line: 716, column: 29)
!1730 = distinct !DILexicalBlock(scope: !1727, file: !8, line: 716, column: 16)
!1731 = !DILocation(line: 724, column: 5, scope: !1732)
!1732 = distinct !DILexicalBlock(scope: !1733, file: !8, line: 722, column: 29)
!1733 = distinct !DILexicalBlock(scope: !1734, file: !8, line: 722, column: 16)
!1734 = distinct !DILexicalBlock(scope: !1735, file: !8, line: 720, column: 16)
!1735 = distinct !DILexicalBlock(scope: !1730, file: !8, line: 718, column: 16)
!1736 = !DILocation(line: 0, scope: !1724)
!1737 = !DILocation(line: 731, column: 38, scope: !1656)
!1738 = !DILocation(line: 731, column: 44, scope: !1656, atomGroup: 33, atomRank: 2)
!1739 = !DILocation(line: 731, column: 32, scope: !1656, atomGroup: 33, atomRank: 1)
!1740 = !DILocation(line: 731, column: 82, scope: !1656)
!1741 = !DILocation(line: 731, column: 84, scope: !1656, atomGroup: 34, atomRank: 2)
!1742 = !DILocation(line: 731, column: 59, scope: !1656, atomGroup: 34, atomRank: 1)
!1743 = !DILocation(line: 731, column: 118, scope: !1656)
!1744 = !DILocation(line: 731, column: 59, scope: !1656)
!1745 = !DILocation(line: 731, column: 32, scope: !1656)
!1746 = !DILocation(line: 731, column: 5, scope: !1656)
!1747 = !DILocation(line: 732, column: 1, scope: !1656, atomGroup: 35, atomRank: 1)
!1748 = !DISubprogram(name: "BtlTask_GetParent", scope: !8, file: !8, line: 96, type: !1749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1749 = !DISubroutineType(types: !1750)
!1750 = !{!311, !311}
!1751 = !DISubprogram(name: "EftEmit_InitState", scope: !8, file: !8, line: 74, type: !1752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1752 = !DISubroutineType(types: !1753)
!1753 = !{null, !307, !1551}
!1754 = !DISubprogram(name: "EftEmit_GetEndFrames", scope: !8, file: !8, line: 71, type: !1188, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1755 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !8, file: !8, line: 95, type: !1455, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1756 = distinct !DISubprogram(name: "EftRingShot_Term", scope: !8, file: !8, line: 735, type: !1757, scopeLine: 735, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1759, keyInstructions: true)
!1757 = !DISubroutineType(types: !1758)
!1758 = !{null, !311}
!1759 = !{!1760, !1761, !1762}
!1760 = !DILocalVariable(name: "task", arg: 1, scope: !1756, file: !8, line: 735, type: !311)
!1761 = !DILocalVariable(name: "w", scope: !1756, file: !8, line: 736, type: !355)
!1762 = !DILocalVariable(name: "arg", scope: !1756, file: !8, line: 737, type: !148)
!1763 = !DILocation(line: 0, scope: !1756)
!1764 = !DILocation(line: 736, column: 44, scope: !1756)
!1765 = !DILocation(line: 736, column: 44, scope: !1756, atomGroup: 1, atomRank: 2)
!1766 = !DILocation(line: 737, column: 42, scope: !1756)
!1767 = !DILocation(line: 737, column: 42, scope: !1756, atomGroup: 2, atomRank: 2)
!1768 = !DILocation(line: 739, column: 26, scope: !1756)
!1769 = !DILocation(line: 739, column: 23, scope: !1756)
!1770 = !DILocation(line: 739, column: 33, scope: !1756)
!1771 = !DILocation(line: 739, column: 5, scope: !1756)
!1772 = !DILocation(line: 740, column: 14, scope: !1773)
!1773 = distinct !DILexicalBlock(scope: !1756, file: !8, line: 740, column: 9)
!1774 = !DILocation(line: 740, column: 20, scope: !1773)
!1775 = !DILocation(line: 740, column: 20, scope: !1773, atomGroup: 3, atomRank: 2)
!1776 = !DILocation(line: 740, column: 9, scope: !1773, atomGroup: 3, atomRank: 1)
!1777 = !DILocation(line: 741, column: 36, scope: !1778)
!1778 = distinct !DILexicalBlock(scope: !1773, file: !8, line: 740, column: 30)
!1779 = !DILocation(line: 741, column: 9, scope: !1778)
!1780 = !DILocation(line: 742, column: 5, scope: !1778)
!1781 = !DILocation(line: 743, column: 14, scope: !1782)
!1782 = distinct !DILexicalBlock(scope: !1756, file: !8, line: 743, column: 9)
!1783 = !DILocation(line: 743, column: 19, scope: !1782)
!1784 = !DILocation(line: 743, column: 24, scope: !1782, atomGroup: 4, atomRank: 2)
!1785 = !DILocation(line: 743, column: 24, scope: !1782, atomGroup: 4, atomRank: 1)
!1786 = !DILocation(line: 744, column: 36, scope: !1787)
!1787 = distinct !DILexicalBlock(scope: !1782, file: !8, line: 743, column: 30)
!1788 = !DILocation(line: 744, column: 9, scope: !1787)
!1789 = !DILocation(line: 745, column: 5, scope: !1787)
!1790 = !DILocation(line: 746, column: 1, scope: !1756, atomGroup: 5, atomRank: 1)
!1791 = !DISubprogram(name: "EftEmit_TermState", scope: !8, file: !8, line: 75, type: !1792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1792 = !DISubroutineType(types: !1793)
!1793 = !{null, !1190, !1551}
!1794 = !DISubprogram(name: "EftShot_SetHeldFlagA9", scope: !8, file: !8, line: 66, type: !1192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1795 = distinct !DISubprogram(name: "EftRingShot_Update", scope: !8, file: !8, line: 749, type: !1757, scopeLine: 749, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1796, keyInstructions: true)
!1796 = !{!1797, !1798, !1799, !1800, !1801}
!1797 = !DILocalVariable(name: "task", arg: 1, scope: !1795, file: !8, line: 749, type: !311)
!1798 = !DILocalVariable(name: "advance", scope: !1795, file: !8, line: 750, type: !55)
!1799 = !DILocalVariable(name: "w", scope: !1795, file: !8, line: 751, type: !355)
!1800 = !DILocalVariable(name: "arg", scope: !1795, file: !8, line: 752, type: !148)
!1801 = !DILocalVariable(name: "alive", scope: !1795, file: !8, line: 753, type: !55)
!1802 = !DILocation(line: 0, scope: !1795)
!1803 = !DILocation(line: 751, column: 44, scope: !1795)
!1804 = !DILocation(line: 751, column: 44, scope: !1795, atomGroup: 2, atomRank: 2)
!1805 = !DILocation(line: 752, column: 42, scope: !1795)
!1806 = !DILocation(line: 752, column: 42, scope: !1795, atomGroup: 3, atomRank: 2)
!1807 = !DILocation(line: 755, column: 37, scope: !1808)
!1808 = distinct !DILexicalBlock(scope: !1795, file: !8, line: 755, column: 9)
!1809 = !DILocation(line: 755, column: 9, scope: !1808)
!1810 = !DILocation(line: 755, column: 9, scope: !1808, atomGroup: 4, atomRank: 2)
!1811 = !DILocation(line: 755, column: 9, scope: !1808, atomGroup: 4, atomRank: 1)
!1812 = !DILocation(line: 758, column: 28, scope: !1795)
!1813 = !DILocation(line: 758, column: 36, scope: !1795)
!1814 = !DILocation(line: 758, column: 33, scope: !1795)
!1815 = !DILocation(line: 758, column: 5, scope: !1795)
!1816 = !DILocation(line: 759, column: 14, scope: !1817)
!1817 = distinct !DILexicalBlock(scope: !1795, file: !8, line: 759, column: 9)
!1818 = !DILocation(line: 759, column: 20, scope: !1817)
!1819 = !DILocation(line: 759, column: 20, scope: !1817, atomGroup: 6, atomRank: 2)
!1820 = !DILocation(line: 759, column: 9, scope: !1817, atomGroup: 6, atomRank: 1)
!1821 = !DILocation(line: 760, column: 35, scope: !1822)
!1822 = distinct !DILexicalBlock(scope: !1823, file: !8, line: 760, column: 13)
!1823 = distinct !DILexicalBlock(scope: !1817, file: !8, line: 759, column: 29)
!1824 = !DILocation(line: 760, column: 13, scope: !1822)
!1825 = !DILocation(line: 760, column: 13, scope: !1822, atomGroup: 7, atomRank: 2)
!1826 = !DILocation(line: 760, column: 13, scope: !1822, atomGroup: 7, atomRank: 1)
!1827 = !DILocation(line: 761, column: 31, scope: !1828)
!1828 = distinct !DILexicalBlock(scope: !1822, file: !8, line: 760, column: 46)
!1829 = !DILocation(line: 761, column: 27, scope: !1828)
!1830 = !DILocation(line: 761, column: 39, scope: !1828)
!1831 = !DILocation(line: 761, column: 36, scope: !1828)
!1832 = !DILocation(line: 761, column: 52, scope: !1828)
!1833 = !DILocation(line: 761, column: 13, scope: !1828)
!1834 = !DILocation(line: 762, column: 19, scope: !1828)
!1835 = !DILocation(line: 762, column: 24, scope: !1828, atomGroup: 8, atomRank: 1)
!1836 = !DILocation(line: 763, column: 22, scope: !1828)
!1837 = !DILocation(line: 763, column: 22, scope: !1828, atomGroup: 9, atomRank: 2)
!1838 = !DILocation(line: 763, column: 22, scope: !1828, atomGroup: 9, atomRank: 1)
!1839 = !DILocation(line: 764, column: 9, scope: !1828)
!1840 = !DILocation(line: 764, column: 42, scope: !1841)
!1841 = distinct !DILexicalBlock(scope: !1822, file: !8, line: 764, column: 20)
!1842 = !DILocation(line: 764, column: 20, scope: !1841)
!1843 = !DILocation(line: 764, column: 20, scope: !1841, atomGroup: 10, atomRank: 2)
!1844 = !DILocation(line: 764, column: 20, scope: !1841, atomGroup: 10, atomRank: 1)
!1845 = !DILocation(line: 769, column: 12, scope: !1846)
!1846 = distinct !DILexicalBlock(scope: !1795, file: !8, line: 769, column: 9)
!1847 = !DILocation(line: 765, column: 19, scope: !1848)
!1848 = distinct !DILexicalBlock(scope: !1841, file: !8, line: 764, column: 53)
!1849 = !DILocation(line: 765, column: 24, scope: !1848, atomGroup: 11, atomRank: 1)
!1850 = !DILocation(line: 766, column: 22, scope: !1848)
!1851 = !DILocation(line: 766, column: 22, scope: !1848, atomGroup: 12, atomRank: 2)
!1852 = !DILocation(line: 766, column: 22, scope: !1848, atomGroup: 12, atomRank: 1)
!1853 = !DILocation(line: 767, column: 9, scope: !1848)
!1854 = !DILocation(line: 769, column: 18, scope: !1846)
!1855 = !DILocation(line: 769, column: 18, scope: !1846, atomGroup: 13, atomRank: 2)
!1856 = !DILocation(line: 769, column: 18, scope: !1846, atomGroup: 13, atomRank: 1)
!1857 = !DILocation(line: 770, column: 23, scope: !1858)
!1858 = distinct !DILexicalBlock(scope: !1846, file: !8, line: 769, column: 26)
!1859 = !DILocation(line: 770, column: 23, scope: !1858, atomGroup: 14, atomRank: 3)
!1860 = !DILocation(line: 770, column: 9, scope: !1858, atomGroup: 14, atomRank: 1)
!1861 = !DILocation(line: 772, column: 43, scope: !1862)
!1862 = distinct !DILexicalBlock(scope: !1863, file: !8, line: 772, column: 21)
!1863 = distinct !DILexicalBlock(scope: !1858, file: !8, line: 770, column: 29)
!1864 = !DILocation(line: 772, column: 21, scope: !1862)
!1865 = !DILocation(line: 772, column: 21, scope: !1862, atomGroup: 15, atomRank: 2)
!1866 = !DILocation(line: 772, column: 21, scope: !1862, atomGroup: 15, atomRank: 1)
!1867 = !DILocation(line: 773, column: 30, scope: !1868)
!1868 = distinct !DILexicalBlock(scope: !1862, file: !8, line: 772, column: 54)
!1869 = !DILocation(line: 773, column: 30, scope: !1868, atomGroup: 16, atomRank: 2)
!1870 = !DILocation(line: 773, column: 30, scope: !1868, atomGroup: 16, atomRank: 1)
!1871 = !DILocation(line: 774, column: 32, scope: !1868)
!1872 = !DILocation(line: 774, column: 32, scope: !1868, atomGroup: 17, atomRank: 2)
!1873 = !DILocation(line: 774, column: 21, scope: !1868, atomGroup: 17, atomRank: 1)
!1874 = !DILocation(line: 777, column: 56, scope: !1875)
!1875 = distinct !DILexicalBlock(scope: !1868, file: !8, line: 774, column: 38)
!1876 = !DILocation(line: 777, column: 73, scope: !1875)
!1877 = !DILocation(line: 777, column: 69, scope: !1875)
!1878 = !DILocation(line: 777, column: 29, scope: !1875)
!1879 = !DILocation(line: 782, column: 29, scope: !1875, atomGroup: 18, atomRank: 1)
!1880 = !DILocation(line: 784, column: 43, scope: !1875)
!1881 = !DILocation(line: 784, column: 39, scope: !1875)
!1882 = !DILocation(line: 784, column: 54, scope: !1875)
!1883 = !DILocation(line: 784, column: 50, scope: !1875)
!1884 = !DILocation(line: 784, column: 29, scope: !1875)
!1885 = !DILocation(line: 789, column: 29, scope: !1875, atomGroup: 19, atomRank: 1)
!1886 = !DILocation(line: 0, scope: !1875)
!1887 = !DILocation(line: 793, column: 32, scope: !1868, atomGroup: 20, atomRank: 1)
!1888 = !DILocation(line: 794, column: 17, scope: !1868)
!1889 = !DILocation(line: 797, column: 32, scope: !1890)
!1890 = distinct !DILexicalBlock(scope: !1863, file: !8, line: 797, column: 21)
!1891 = !DILocation(line: 797, column: 32, scope: !1890, atomGroup: 22, atomRank: 2)
!1892 = !DILocation(line: 797, column: 21, scope: !1890, atomGroup: 22, atomRank: 1)
!1893 = !DILocation(line: 798, column: 35, scope: !1894)
!1894 = distinct !DILexicalBlock(scope: !1890, file: !8, line: 797, column: 41)
!1895 = !DILocation(line: 798, column: 31, scope: !1894)
!1896 = !DILocation(line: 798, column: 45, scope: !1894)
!1897 = !DILocation(line: 798, column: 41, scope: !1894)
!1898 = !DILocation(line: 798, column: 21, scope: !1894)
!1899 = !DILocation(line: 799, column: 17, scope: !1894)
!1900 = !DILocation(line: 800, column: 43, scope: !1901)
!1901 = distinct !DILexicalBlock(scope: !1863, file: !8, line: 800, column: 21)
!1902 = !DILocation(line: 800, column: 21, scope: !1901)
!1903 = !DILocation(line: 800, column: 21, scope: !1901, atomGroup: 23, atomRank: 2)
!1904 = !DILocation(line: 800, column: 21, scope: !1901, atomGroup: 23, atomRank: 1)
!1905 = !DILocation(line: 801, column: 30, scope: !1906)
!1906 = distinct !DILexicalBlock(scope: !1901, file: !8, line: 800, column: 54)
!1907 = !DILocation(line: 801, column: 30, scope: !1906, atomGroup: 24, atomRank: 2)
!1908 = !DILocation(line: 801, column: 30, scope: !1906, atomGroup: 24, atomRank: 1)
!1909 = !DILocation(line: 802, column: 32, scope: !1906, atomGroup: 25, atomRank: 1)
!1910 = !DILocation(line: 803, column: 17, scope: !1906)
!1911 = !DILocation(line: 807, column: 17, scope: !1863, atomGroup: 28, atomRank: 1)
!1912 = !DILocation(line: 813, column: 42, scope: !1795)
!1913 = !DILocation(line: 813, column: 13, scope: !1795, atomGroup: 31, atomRank: 2)
!1914 = !DILocation(line: 814, column: 10, scope: !1915, atomGroup: 32, atomRank: 2)
!1915 = distinct !DILexicalBlock(scope: !1795, file: !8, line: 814, column: 9)
!1916 = !DILocation(line: 814, column: 9, scope: !1915, atomGroup: 32, atomRank: 1)
!1917 = !DILocation(line: 815, column: 16, scope: !1918)
!1918 = distinct !DILexicalBlock(scope: !1919, file: !8, line: 815, column: 13)
!1919 = distinct !DILexicalBlock(scope: !1915, file: !8, line: 814, column: 17)
!1920 = !DILocation(line: 815, column: 22, scope: !1918)
!1921 = !DILocation(line: 815, column: 22, scope: !1918, atomGroup: 33, atomRank: 2)
!1922 = !DILocation(line: 815, column: 22, scope: !1918, atomGroup: 33, atomRank: 1)
!1923 = !DILocation(line: 816, column: 22, scope: !1924, atomGroup: 34, atomRank: 2)
!1924 = distinct !DILexicalBlock(scope: !1918, file: !8, line: 815, column: 31)
!1925 = !DILocation(line: 816, column: 22, scope: !1924, atomGroup: 34, atomRank: 1)
!1926 = !DILocation(line: 817, column: 9, scope: !1924)
!1927 = !DILocation(line: 819, column: 31, scope: !1928)
!1928 = distinct !DILexicalBlock(scope: !1795, file: !8, line: 819, column: 9)
!1929 = !DILocation(line: 819, column: 9, scope: !1928)
!1930 = !DILocation(line: 819, column: 9, scope: !1928, atomGroup: 35, atomRank: 2)
!1931 = !DILocation(line: 819, column: 9, scope: !1928, atomGroup: 35, atomRank: 1)
!1932 = !DILocation(line: 820, column: 18, scope: !1933)
!1933 = distinct !DILexicalBlock(scope: !1934, file: !8, line: 820, column: 13)
!1934 = distinct !DILexicalBlock(scope: !1928, file: !8, line: 819, column: 46)
!1935 = !DILocation(line: 820, column: 13, scope: !1933, atomGroup: 36, atomRank: 1)
!1936 = !DILocation(line: 823, column: 18, scope: !1934, atomGroup: 38, atomRank: 2)
!1937 = !DILocation(line: 823, column: 18, scope: !1934, atomGroup: 38, atomRank: 1)
!1938 = !DILocation(line: 824, column: 5, scope: !1934)
!1939 = !DILocation(line: 825, column: 27, scope: !1795)
!1940 = !DILocation(line: 825, column: 43, scope: !1795)
!1941 = !DILocation(line: 825, column: 40, scope: !1795)
!1942 = !DILocation(line: 825, column: 5, scope: !1795)
!1943 = !DILocation(line: 826, column: 9, scope: !1944, atomGroup: 39, atomRank: 1)
!1944 = distinct !DILexicalBlock(scope: !1795, file: !8, line: 826, column: 9)
!1945 = !DILocation(line: 827, column: 15, scope: !1946)
!1946 = distinct !DILexicalBlock(scope: !1944, file: !8, line: 826, column: 18)
!1947 = !DILocation(line: 827, column: 19, scope: !1946)
!1948 = !DILocation(line: 827, column: 19, scope: !1946, atomGroup: 40, atomRank: 2)
!1949 = !DILocation(line: 827, column: 19, scope: !1946, atomGroup: 40, atomRank: 1)
!1950 = !DILocation(line: 828, column: 5, scope: !1946)
!1951 = !DILocation(line: 829, column: 12, scope: !1952)
!1952 = distinct !DILexicalBlock(scope: !1795, file: !8, line: 829, column: 9)
!1953 = !DILocation(line: 829, column: 18, scope: !1952)
!1954 = !DILocation(line: 829, column: 18, scope: !1952, atomGroup: 41, atomRank: 2)
!1955 = !DILocation(line: 829, column: 18, scope: !1952, atomGroup: 41, atomRank: 1)
!1956 = !DILocation(line: 830, column: 12, scope: !1957)
!1957 = distinct !DILexicalBlock(scope: !1952, file: !8, line: 829, column: 25)
!1958 = !DILocation(line: 830, column: 18, scope: !1957)
!1959 = !DILocation(line: 830, column: 18, scope: !1957, atomGroup: 42, atomRank: 2)
!1960 = !DILocation(line: 830, column: 18, scope: !1957, atomGroup: 42, atomRank: 1)
!1961 = !DILocation(line: 831, column: 5, scope: !1957)
!1962 = !DILocation(line: 832, column: 16, scope: !1963, atomGroup: 43, atomRank: 1)
!1963 = distinct !DILexicalBlock(scope: !1795, file: !8, line: 832, column: 9)
!1964 = !DILocation(line: 833, column: 9, scope: !1965)
!1965 = distinct !DILexicalBlock(scope: !1963, file: !8, line: 832, column: 37)
!1966 = !DILocation(line: 834, column: 5, scope: !1965)
!1967 = !DILocation(line: 834, column: 25, scope: !1968, atomGroup: 45, atomRank: 1)
!1968 = distinct !DILexicalBlock(scope: !1963, file: !8, line: 834, column: 16)
!1969 = !DILocation(line: 835, column: 23, scope: !1970)
!1970 = distinct !DILexicalBlock(scope: !1971, file: !8, line: 835, column: 13)
!1971 = distinct !DILexicalBlock(scope: !1968, file: !8, line: 834, column: 32)
!1972 = !DILocation(line: 835, column: 23, scope: !1970, atomGroup: 46, atomRank: 2)
!1973 = !DILocation(line: 835, column: 30, scope: !1970, atomGroup: 46, atomRank: 1)
!1974 = !DILocation(line: 835, column: 36, scope: !1970)
!1975 = !DILocation(line: 835, column: 48, scope: !1970)
!1976 = !DILocation(line: 835, column: 42, scope: !1970, atomGroup: 47, atomRank: 2)
!1977 = !DILocation(line: 835, column: 30, scope: !1970, atomGroup: 47, atomRank: 1)
!1978 = !DILocation(line: 836, column: 22, scope: !1979, atomGroup: 48, atomRank: 2)
!1979 = distinct !DILexicalBlock(scope: !1970, file: !8, line: 835, column: 54)
!1980 = !DILocation(line: 836, column: 22, scope: !1979, atomGroup: 48, atomRank: 1)
!1981 = !DILocation(line: 837, column: 9, scope: !1979)
!1982 = !DILocation(line: 838, column: 21, scope: !1983)
!1983 = distinct !DILexicalBlock(scope: !1968, file: !8, line: 838, column: 16)
!1984 = !DILocation(line: 838, column: 26, scope: !1983)
!1985 = !DILocation(line: 838, column: 32, scope: !1983)
!1986 = !DILocation(line: 838, column: 32, scope: !1983, atomGroup: 49, atomRank: 2)
!1987 = !DILocation(line: 838, column: 32, scope: !1983, atomGroup: 49, atomRank: 1)
!1988 = !DILocation(line: 840, column: 41, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1990, file: !8, line: 839, column: 30)
!1990 = distinct !DILexicalBlock(scope: !1991, file: !8, line: 839, column: 13)
!1991 = distinct !DILexicalBlock(scope: !1983, file: !8, line: 838, column: 37)
!1992 = !DILocation(line: 840, column: 38, scope: !1989)
!1993 = !DILocation(line: 840, column: 48, scope: !1989)
!1994 = !DILocation(line: 840, column: 13, scope: !1989)
!1995 = !DILocation(line: 841, column: 24, scope: !1989)
!1996 = !DILocation(line: 841, column: 24, scope: !1989, atomGroup: 51, atomRank: 2)
!1997 = !DILocation(line: 841, column: 13, scope: !1989, atomGroup: 51, atomRank: 1)
!1998 = !DILocation(line: 846, column: 30, scope: !1999)
!1999 = distinct !DILexicalBlock(scope: !2000, file: !8, line: 846, column: 25)
!2000 = distinct !DILexicalBlock(scope: !1989, file: !8, line: 841, column: 30)
!2001 = !DILocation(line: 846, column: 36, scope: !1999)
!2002 = !DILocation(line: 846, column: 36, scope: !1999, atomGroup: 53, atomRank: 2)
!2003 = !DILocation(line: 846, column: 25, scope: !1999, atomGroup: 53, atomRank: 1)
!2004 = !DILocation(line: 847, column: 25, scope: !2005)
!2005 = distinct !DILexicalBlock(scope: !1999, file: !8, line: 846, column: 46)
!2006 = !DILocation(line: 848, column: 21, scope: !2005)
!2007 = !DILocation(line: 851, column: 21, scope: !2000)
!2008 = !DILocation(line: 852, column: 21, scope: !2000, atomGroup: 55, atomRank: 1)
!2009 = !DILocation(line: 856, column: 1, scope: !1795, atomGroup: 56, atomRank: 1)
!2010 = !DISubprogram(name: "BtlScene_IsCharStopped", scope: !8, file: !8, line: 46, type: !818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2011 = !DISubprogram(name: "EftEmit_UpdateNodesReq", scope: !8, file: !8, line: 82, type: !2012, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2012 = !DISubroutineType(types: !2013)
!2013 = !{null, !1659, !307}
!2014 = !DISubprogram(name: "EftAim_GetDir", scope: !8, file: !8, line: 62, type: !2015, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2015 = !DISubroutineType(types: !2016)
!2016 = !{null, !307, !307, !55}
!2017 = !DISubprogram(name: "EftAim_GetDirKeep", scope: !8, file: !8, line: 63, type: !2018, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2018 = !DISubroutineType(types: !2019)
!2019 = !{null, !1659, !813, !813, !55}
!2020 = !DISubprogram(name: "BtlTask_SetDead", scope: !8, file: !8, line: 94, type: !1757, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2021 = !DISubprogram(name: "EftEmit_UpdateTrailWidth", scope: !8, file: !8, line: 83, type: !1792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2022 = distinct !DISubprogram(name: "EftRingShot_PostUpdate", scope: !8, file: !8, line: 859, type: !1757, scopeLine: 859, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2023, keyInstructions: true)
!2023 = !{!2024, !2025, !2026}
!2024 = !DILocalVariable(name: "task", arg: 1, scope: !2022, file: !8, line: 859, type: !311)
!2025 = !DILocalVariable(name: "w", scope: !2022, file: !8, line: 860, type: !355)
!2026 = !DILocalVariable(name: "move", scope: !2022, file: !8, line: 861, type: !40)
!2027 = distinct !DIAssignID()
!2028 = !DILocation(line: 0, scope: !2022)
!2029 = !DILocation(line: 860, column: 44, scope: !2022)
!2030 = !DILocation(line: 860, column: 44, scope: !2022, atomGroup: 1, atomRank: 2)
!2031 = !DILocation(line: 861, column: 5, scope: !2022)
!2032 = !DILocation(line: 863, column: 35, scope: !2033)
!2033 = distinct !DILexicalBlock(scope: !2022, file: !8, line: 863, column: 9)
!2034 = !DILocation(line: 863, column: 40, scope: !2033)
!2035 = !DILocation(line: 863, column: 9, scope: !2033)
!2036 = !DILocation(line: 863, column: 9, scope: !2033, atomGroup: 2, atomRank: 2)
!2037 = !DILocation(line: 863, column: 9, scope: !2033, atomGroup: 2, atomRank: 1)
!2038 = !DILocation(line: 866, column: 28, scope: !2022)
!2039 = !DILocation(line: 866, column: 25, scope: !2022)
!2040 = !DILocation(line: 866, column: 35, scope: !2022)
!2041 = !DILocation(line: 866, column: 5, scope: !2022)
!2042 = !DILocation(line: 0, scope: !1381, inlinedAt: !2043)
!2043 = distinct !DILocation(line: 867, column: 5, scope: !2022)
!2044 = !DILocation(line: 582, column: 44, scope: !1381, inlinedAt: !2043, atomGroup: 2, atomRank: 2)
!2045 = !DILocation(line: 586, column: 28, scope: !1381, inlinedAt: !2043)
!2046 = !DILocation(line: 586, column: 5, scope: !1381, inlinedAt: !2043, atomGroup: 237, atomRank: 1)
!2047 = !DILocation(line: 587, column: 39, scope: !1396, inlinedAt: !2043)
!2048 = !DILocation(line: 587, column: 33, scope: !1396, inlinedAt: !2043)
!2049 = !DILocation(line: 587, column: 13, scope: !1396, inlinedAt: !2043)
!2050 = !DILocation(line: 587, column: 13, scope: !1396, inlinedAt: !2043, atomGroup: 7, atomRank: 2)
!2051 = !DILocation(line: 587, column: 13, scope: !1396, inlinedAt: !2043, atomGroup: 7, atomRank: 1)
!2052 = !DILocation(line: 590, column: 24, scope: !1404, inlinedAt: !2043, atomGroup: 9, atomRank: 1)
!2053 = !DILocation(line: 586, column: 43, scope: !1398, inlinedAt: !2043, atomGroup: 10, atomRank: 2)
!2054 = !DILocation(line: 586, column: 51, scope: !1398, inlinedAt: !2043, atomGroup: 11, atomRank: 2)
!2055 = !DILocation(line: 586, column: 36, scope: !1398, inlinedAt: !2043, atomGroup: 5, atomRank: 1)
!2056 = !DILocation(line: 586, column: 5, scope: !1381, inlinedAt: !2043, atomGroup: 6, atomRank: 1)
!2057 = distinct !{!2057, !2058, !2059}
!2058 = !DILocation(line: 586, column: 5, scope: !1381, inlinedAt: !2043)
!2059 = !DILocation(line: 592, column: 5, scope: !1381, inlinedAt: !2043)
!2060 = !DILocation(line: 868, column: 15, scope: !2061)
!2061 = distinct !DILexicalBlock(scope: !2022, file: !8, line: 868, column: 9)
!2062 = !DILocation(line: 868, column: 19, scope: !2061)
!2063 = !DILocation(line: 868, column: 19, scope: !2061, atomGroup: 4, atomRank: 2)
!2064 = !DILocation(line: 868, column: 19, scope: !2061, atomGroup: 4, atomRank: 1)
!2065 = !DILocation(line: 869, column: 32, scope: !2066)
!2066 = distinct !DILexicalBlock(scope: !2061, file: !8, line: 868, column: 24)
!2067 = !DILocation(line: 869, column: 44, scope: !2066)
!2068 = !DILocation(line: 869, column: 40, scope: !2066)
!2069 = !DILocation(line: 869, column: 9, scope: !2066)
!2070 = !DILocation(line: 870, column: 9, scope: !2066)
!2071 = !DILocation(line: 871, column: 22, scope: !2066)
!2072 = !DILocation(line: 871, column: 18, scope: !2066)
!2073 = !DILocation(line: 871, column: 9, scope: !2066)
!2074 = !DILocation(line: 872, column: 18, scope: !2075)
!2075 = distinct !DILexicalBlock(scope: !2066, file: !8, line: 872, column: 13)
!2076 = !DILocation(line: 872, column: 24, scope: !2075)
!2077 = !DILocation(line: 872, column: 24, scope: !2075, atomGroup: 5, atomRank: 2)
!2078 = !DILocation(line: 872, column: 13, scope: !2075, atomGroup: 5, atomRank: 1)
!2079 = !DILocation(line: 873, column: 22, scope: !2080, atomGroup: 6, atomRank: 2)
!2080 = distinct !DILexicalBlock(scope: !2075, file: !8, line: 872, column: 33)
!2081 = !DILocation(line: 873, column: 22, scope: !2080, atomGroup: 6, atomRank: 1)
!2082 = !DILocation(line: 874, column: 9, scope: !2080)
!2083 = !DILocation(line: 876, column: 12, scope: !2084)
!2084 = distinct !DILexicalBlock(scope: !2061, file: !8, line: 875, column: 12)
!2085 = !DILocation(line: 876, column: 18, scope: !2084)
!2086 = !DILocation(line: 876, column: 18, scope: !2084, atomGroup: 7, atomRank: 2)
!2087 = !DILocation(line: 876, column: 18, scope: !2084, atomGroup: 7, atomRank: 1)
!2088 = !DILocation(line: 878, column: 15, scope: !2089)
!2089 = distinct !DILexicalBlock(scope: !2022, file: !8, line: 878, column: 9)
!2090 = !DILocation(line: 878, column: 19, scope: !2089)
!2091 = !DILocation(line: 878, column: 19, scope: !2089, atomGroup: 8, atomRank: 2)
!2092 = !DILocation(line: 878, column: 19, scope: !2089, atomGroup: 8, atomRank: 1)
!2093 = !DILocation(line: 879, column: 12, scope: !2094)
!2094 = distinct !DILexicalBlock(scope: !2089, file: !8, line: 878, column: 24)
!2095 = !DILocation(line: 879, column: 18, scope: !2094, atomGroup: 9, atomRank: 2)
!2096 = !DILocation(line: 879, column: 18, scope: !2094, atomGroup: 9, atomRank: 1)
!2097 = !DILocation(line: 880, column: 5, scope: !2094)
!2098 = !DILocation(line: 881, column: 1, scope: !2022)
!2099 = !DILocation(line: 881, column: 1, scope: !2022, atomGroup: 10, atomRank: 1)
!2100 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !8, file: !8, line: 81, type: !2101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2101 = !DISubroutineType(types: !2102)
!2102 = !{!55, !1190, !1551}
!2103 = !DISubprogram(name: "Vec3_Copy", scope: !8, file: !8, line: 42, type: !811, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2104 = distinct !DISubprogram(name: "EftRingShot_Reset", scope: !8, file: !8, line: 884, type: !1757, scopeLine: 884, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2105, keyInstructions: true)
!2105 = !{!2106, !2107}
!2106 = !DILocalVariable(name: "task", arg: 1, scope: !2104, file: !8, line: 884, type: !311)
!2107 = !DILocalVariable(name: "w", scope: !2104, file: !8, line: 885, type: !355)
!2108 = !DILocation(line: 0, scope: !2104)
!2109 = !DILocation(line: 885, column: 44, scope: !2104)
!2110 = !DILocation(line: 885, column: 44, scope: !2104, atomGroup: 1, atomRank: 2)
!2111 = !DILocation(line: 887, column: 14, scope: !2112)
!2112 = distinct !DILexicalBlock(scope: !2104, file: !8, line: 887, column: 9)
!2113 = !DILocation(line: 887, column: 20, scope: !2112)
!2114 = !DILocation(line: 887, column: 20, scope: !2112, atomGroup: 2, atomRank: 2)
!2115 = !DILocation(line: 887, column: 9, scope: !2112, atomGroup: 2, atomRank: 1)
!2116 = !DILocation(line: 888, column: 18, scope: !2117, atomGroup: 3, atomRank: 2)
!2117 = distinct !DILexicalBlock(scope: !2112, file: !8, line: 887, column: 29)
!2118 = !DILocation(line: 888, column: 18, scope: !2117, atomGroup: 3, atomRank: 1)
!2119 = !DILocation(line: 889, column: 28, scope: !2117)
!2120 = !DILocation(line: 889, column: 25, scope: !2117)
!2121 = !DILocation(line: 889, column: 35, scope: !2117)
!2122 = !DILocation(line: 889, column: 9, scope: !2117)
!2123 = !DILocation(line: 890, column: 5, scope: !2117)
!2124 = !DILocation(line: 891, column: 5, scope: !2104)
!2125 = !DILocation(line: 892, column: 1, scope: !2104, atomGroup: 4, atomRank: 1)
!2126 = !DISubprogram(name: "EftEmit_KillAll", scope: !8, file: !8, line: 80, type: !1792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2127 = distinct !DISubprogram(name: "EftRingShot_Nop", scope: !8, file: !8, line: 895, type: !2128, scopeLine: 895, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2128 = !DISubroutineType(types: !2129)
!2129 = !{null}
!2130 = !DILocation(line: 896, column: 1, scope: !2127, atomGroup: 1, atomRank: 1)
!2131 = distinct !DISubprogram(name: "EftRingShotMgr_Init", scope: !8, file: !8, line: 899, type: !1657, scopeLine: 899, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2132, keyInstructions: true)
!2132 = !{!2133, !2134, !2135}
!2133 = !DILocalVariable(name: "task", arg: 1, scope: !2131, file: !8, line: 899, type: !311)
!2134 = !DILocalVariable(name: "arg", arg: 2, scope: !2131, file: !8, line: 899, type: !1659)
!2135 = !DILocalVariable(name: "mgr", scope: !2131, file: !8, line: 900, type: !1664)
!2136 = !DILocation(line: 0, scope: !2131)
!2137 = !DILocation(line: 900, column: 49, scope: !2131)
!2138 = !DILocation(line: 900, column: 49, scope: !2131, atomGroup: 1, atomRank: 2)
!2139 = !DILocation(line: 902, column: 5, scope: !2131)
!2140 = !DILocation(line: 903, column: 12, scope: !2131)
!2141 = !DILocation(line: 903, column: 5, scope: !2131)
!2142 = !DILocation(line: 904, column: 32, scope: !2131)
!2143 = !DILocation(line: 904, column: 26, scope: !2131)
!2144 = !DILocation(line: 904, column: 47, scope: !2131)
!2145 = !DILocation(line: 904, column: 42, scope: !2131)
!2146 = !DILocation(line: 904, column: 5, scope: !2131)
!2147 = !DILocation(line: 905, column: 5, scope: !2131)
!2148 = !DILocation(line: 906, column: 1, scope: !2131, atomGroup: 2, atomRank: 1)
!2149 = !DISubprogram(name: "EftShot_Nop", scope: !8, file: !8, line: 67, type: !1192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2150 = !DISubprogram(name: "EftEmit_LoadSet", scope: !8, file: !8, line: 68, type: !2151, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2151 = !DISubroutineType(types: !2152)
!2152 = !{null, !1659, !307, !55, !2153, !55, !55}
!2153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!2154 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !8, file: !8, line: 49, type: !2155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2155 = !DISubroutineType(types: !2156)
!2156 = !{null, !311, !55, !55}
!2157 = distinct !DISubprogram(name: "EftRingShotMgr_Term", scope: !8, file: !8, line: 909, type: !1757, scopeLine: 909, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2158, keyInstructions: true)
!2158 = !{!2159, !2160}
!2159 = !DILocalVariable(name: "task", arg: 1, scope: !2157, file: !8, line: 909, type: !311)
!2160 = !DILocalVariable(name: "mgr", scope: !2157, file: !8, line: 910, type: !1664)
!2161 = !DILocation(line: 0, scope: !2157)
!2162 = !DILocation(line: 910, column: 49, scope: !2157)
!2163 = !DILocation(line: 910, column: 49, scope: !2157, atomGroup: 1, atomRank: 2)
!2164 = !DILocation(line: 912, column: 27, scope: !2157)
!2165 = !DILocation(line: 912, column: 21, scope: !2157)
!2166 = !DILocation(line: 912, column: 5, scope: !2157)
!2167 = !DILocation(line: 913, column: 1, scope: !2157, atomGroup: 2, atomRank: 1)
!2168 = !DISubprogram(name: "EftEmit_FreeSet", scope: !8, file: !8, line: 69, type: !876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2169 = distinct !DISubprogram(name: "EftRingShotMgr_Update", scope: !8, file: !8, line: 916, type: !1757, scopeLine: 916, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2170, keyInstructions: true)
!2170 = !{!2171, !2172}
!2171 = !DILocalVariable(name: "task", arg: 1, scope: !2169, file: !8, line: 916, type: !311)
!2172 = !DILocalVariable(name: "mgr", scope: !2169, file: !8, line: 917, type: !1664)
!2173 = !DILocation(line: 0, scope: !2169)
!2174 = !DILocation(line: 917, column: 49, scope: !2169)
!2175 = !DILocation(line: 917, column: 49, scope: !2169, atomGroup: 1, atomRank: 2)
!2176 = !DILocation(line: 919, column: 30, scope: !2169)
!2177 = !DILocation(line: 919, column: 24, scope: !2169)
!2178 = !DILocation(line: 919, column: 5, scope: !2169)
!2179 = !DILocation(line: 920, column: 1, scope: !2169, atomGroup: 2, atomRank: 1)
!2180 = !DISubprogram(name: "EftEmit_BeginFrame", scope: !8, file: !8, line: 70, type: !876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2181 = distinct !DISubprogram(name: "EftRingShotMgr_Reset", scope: !8, file: !8, line: 923, type: !2128, scopeLine: 923, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2182 = !DILocation(line: 924, column: 1, scope: !2181, atomGroup: 1, atomRank: 1)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

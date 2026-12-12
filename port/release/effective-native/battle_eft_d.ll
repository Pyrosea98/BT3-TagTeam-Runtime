; ModuleID = '/src/src/battle/eft_d.c'
source_filename = "/src/src/battle/eft_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftSurfVtxD = type { %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.Vec4 = type { float, float, float, float }
%struct.EftScrPos = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }

@gEftSurf = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawPolyOtClipped(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #0 !dbg !118 {
  %6 = alloca [16 x %struct.EftSurfVtxD], align 16, !DIAssignID !155
    #dbg_assign(i1 poison, !136, !DIExpression(), !155, ptr %6, !DIExpression(), !156)
  %7 = alloca [9 x [4 x i32]], align 16, !DIAssignID !157
    #dbg_assign(i1 poison, !140, !DIExpression(), !157, ptr %7, !DIExpression(), !156)
  %8 = alloca [9 x [4 x float]], align 16, !DIAssignID !158
    #dbg_assign(i1 poison, !148, !DIExpression(), !158, ptr %8, !DIExpression(), !156)
    #dbg_value(ptr %0, !131, !DIExpression(), !156)
    #dbg_value(i32 %1, !132, !DIExpression(), !156)
    #dbg_value(ptr %2, !133, !DIExpression(), !156)
    #dbg_value(ptr %3, !134, !DIExpression(), !156)
    #dbg_value(i32 %4, !135, !DIExpression(), !156)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !159
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %6, ptr noundef nonnull align 4 dereferenceable(144) %0, i64 144, i1 false), !dbg !160, !DIAssignID !161
    #dbg_assign(i1 poison, !136, !DIExpression(DW_OP_LLVM_fragment, 0, 1152), !161, ptr %6, !DIExpression(), !156)
    #dbg_value(ptr %6, !131, !DIExpression(), !156)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !162
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #7, !dbg !163
  %9 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !164
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !165
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !166
    #dbg_value(i32 4, !154, !DIExpression(), !156)
    #dbg_value(i32 3, !153, !DIExpression(), !156)
    #dbg_value(ptr addrspace(271) %11, !152, !DIExpression(), !156)
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !167
  %13 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %12, i32 noundef 3) #8, !dbg !170
    #dbg_value(i32 %13, !153, !DIExpression(), !156)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !171
    #dbg_value(ptr addrspace(271) %14, !152, !DIExpression(), !156)
    #dbg_value(i32 3, !154, !DIExpression(), !156)
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !167
  %16 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %15, i32 noundef %13) #8, !dbg !172
    #dbg_value(i32 %16, !153, !DIExpression(), !156)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !173
    #dbg_value(ptr addrspace(271) %17, !152, !DIExpression(), !156)
    #dbg_value(i32 2, !154, !DIExpression(), !156)
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !167
  %19 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %18, i32 noundef %16) #8, !dbg !174
    #dbg_value(i32 %19, !153, !DIExpression(), !156)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !175
    #dbg_value(ptr addrspace(271) %20, !152, !DIExpression(), !156)
    #dbg_value(i32 1, !154, !DIExpression(), !156)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !167
  %22 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %21, i32 noundef %19) #8, !dbg !176
    #dbg_value(i32 %22, !153, !DIExpression(), !156)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !177
    #dbg_value(ptr addrspace(271) %23, !152, !DIExpression(), !156)
    #dbg_value(i32 0, !154, !DIExpression(), !156)
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !167
  %25 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %24, i32 noundef %22) #8, !dbg !178
    #dbg_value(i32 %25, !153, !DIExpression(), !156)
    #dbg_value(ptr addrspace(271) %23, !152, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !156)
    #dbg_value(i32 -1, !154, !DIExpression(), !156)
  %26 = icmp eq i32 %25, 0, !dbg !179
  br i1 %26, label %49, label %27, !dbg !181

27:                                               ; preds = %5
  call void @ClipPoly_ProjectCur(ptr noundef nonnull %7, ptr noundef nonnull %8, ptr noundef nonnull %6, i32 noundef %25) #8, !dbg !182
    #dbg_value(i32 2, !154, !DIExpression(), !156)
  %28 = icmp sgt i32 %25, 2, !dbg !184
  br i1 %28, label %29, label %49, !dbg !186

29:                                               ; preds = %27
  %30 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %31 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %32 = zext nneg i32 %25 to i64, !dbg !187
  br label %33, !dbg !186

33:                                               ; preds = %29, %33
  %34 = phi i64 [ 2, %29 ], [ %47, %33 ]
    #dbg_value(i64 %34, !154, !DIExpression(), !156)
  %35 = add nsw i64 %34, -1, !dbg !188
  %36 = getelementptr inbounds [4 x i32], ptr %7, i64 %35, !dbg !190
  %37 = getelementptr inbounds nuw [4 x i32], ptr %7, i64 %34, !dbg !191
  %38 = getelementptr inbounds %struct.EftSurfVtxD, ptr %6, i64 %35, !dbg !192
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 32, !dbg !193
  %40 = getelementptr inbounds nuw %struct.EftSurfVtxD, ptr %6, i64 %34, !dbg !194
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 32, !dbg !195
  %42 = getelementptr inbounds [4 x float], ptr %8, i64 %35, !dbg !196
  %43 = getelementptr inbounds nuw [4 x float], ptr %8, i64 %34, !dbg !197
  %44 = load i32, ptr %31, align 8, !dbg !198
  %45 = ashr i32 %44, 8, !dbg !199
  %46 = sub nsw i32 %45, %4, !dbg !200
  call fastcc void @EftSurf_QueueTri(ptr noundef nonnull %7, ptr noundef nonnull %36, ptr noundef nonnull %37, ptr noundef nonnull %30, ptr noundef nonnull %39, ptr noundef nonnull %41, ptr noundef nonnull %8, ptr noundef nonnull %42, ptr noundef nonnull %43, i32 noundef %46, ptr noundef %2, ptr noundef %3, i32 noundef 2) #9, !dbg !201
  %47 = add nuw nsw i64 %34, 1, !dbg !202
    #dbg_value(i64 %47, !154, !DIExpression(), !156)
  %48 = icmp eq i64 %47, %32, !dbg !187
  br i1 %48, label %49, label %33, !dbg !203, !llvm.loop !204

49:                                               ; preds = %33, %27, %5
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #7, !dbg !207
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !207
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !207
  ret void, !dbg !208
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: noimplicitfloat
declare !dbg !209 dso_local i32 @ClipPoly_ClipPlane(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !212 dso_local void @ClipPoly_ProjectCur(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal fastcc void @EftSurf_QueueTri(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, i32 noundef %9, ptr noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i32 noundef %12) unnamed_addr #4 !dbg !217 {
  %14 = alloca [6 x %struct.Vec4], align 16, !DIAssignID !262
    #dbg_assign(i1 poison, !236, !DIExpression(), !262, ptr %14, !DIExpression(), !263)
  %15 = alloca [3 x %struct.EftScrPos], align 16, !DIAssignID !264
    #dbg_assign(i1 poison, !252, !DIExpression(), !264, ptr %15, !DIExpression(), !263)
    #dbg_value(ptr %0, !222, !DIExpression(), !263)
    #dbg_value(ptr %1, !223, !DIExpression(), !263)
    #dbg_value(ptr %2, !224, !DIExpression(), !263)
    #dbg_value(ptr %3, !225, !DIExpression(), !263)
    #dbg_value(ptr %4, !226, !DIExpression(), !263)
    #dbg_value(ptr %5, !227, !DIExpression(), !263)
    #dbg_value(ptr %6, !228, !DIExpression(), !263)
    #dbg_value(ptr %7, !229, !DIExpression(), !263)
    #dbg_value(ptr %8, !230, !DIExpression(), !263)
    #dbg_value(i32 poison, !231, !DIExpression(), !263)
    #dbg_value(i32 %9, !232, !DIExpression(), !263)
    #dbg_value(ptr %10, !233, !DIExpression(), !263)
    #dbg_value(ptr %11, !234, !DIExpression(), !263)
    #dbg_value(i32 %12, !235, !DIExpression(), !263)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #7, !dbg !265
    #dbg_value(i64 1, !251, !DIExpression(), !263)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #7, !dbg !266
  %16 = tail call i32 @Battle_GetStage() #8, !dbg !267
  %17 = tail call i32 @PortStages_GrandTournamentIsland() #8, !dbg !268
  %18 = icmp eq i32 %16, %17, !dbg !269
  br i1 %18, label %19, label %45, !dbg !270

19:                                               ; preds = %13
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %15, ptr noundef nonnull align 4 dereferenceable(16) %0, i64 16, i1 false), !dbg !271, !DIAssignID !272
    #dbg_assign(i1 poison, !252, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !272, ptr %15, !DIExpression(), !263)
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !273
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %20, ptr noundef nonnull align 4 dereferenceable(16) %1, i64 16, i1 false), !dbg !274, !DIAssignID !275
    #dbg_assign(i1 poison, !252, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !275, ptr %20, !DIExpression(), !263)
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !276
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %21, ptr noundef nonnull align 4 dereferenceable(16) %2, i64 16, i1 false), !dbg !277, !DIAssignID !278
    #dbg_assign(i1 poison, !252, !DIExpression(DW_OP_LLVM_fragment, 256, 128), !278, ptr %21, !DIExpression(), !263)
    #dbg_value(i64 0, !254, !DIExpression(), !279)
  %22 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !280
  %23 = load i32, ptr %22, align 8, !dbg !280
  %24 = icmp slt i32 %23, 0, !dbg !284
  br i1 %24, label %27, label %25, !dbg !285

25:                                               ; preds = %19
  %26 = icmp samesign ugt i32 %23, 16777215, !dbg !286
  br i1 %26, label %27, label %29, !dbg !288

27:                                               ; preds = %25, %19
  %28 = phi i32 [ 0, %19 ], [ 16777215, %25 ]
  store i32 %28, ptr %22, align 8, !dbg !289
  br label %29, !dbg !280

29:                                               ; preds = %27, %25
    #dbg_value(i64 1, !254, !DIExpression(), !279)
  %30 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !280
  %31 = load i32, ptr %30, align 8, !dbg !280
  %32 = icmp slt i32 %31, 0, !dbg !290
  br i1 %32, label %35, label %33, !dbg !291

33:                                               ; preds = %29
  %34 = icmp samesign ugt i32 %31, 16777215, !dbg !292
  br i1 %34, label %35, label %37, !dbg !293

35:                                               ; preds = %29, %33
  %36 = phi i32 [ 16777215, %33 ], [ 0, %29 ]
  store i32 %36, ptr %30, align 8, !dbg !294
  br label %37, !dbg !280

37:                                               ; preds = %35, %33
    #dbg_value(i64 2, !254, !DIExpression(), !279)
  %38 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !280
  %39 = load i32, ptr %38, align 8, !dbg !280
  %40 = icmp slt i32 %39, 0, !dbg !295
  br i1 %40, label %43, label %41, !dbg !296

41:                                               ; preds = %37
  %42 = icmp samesign ugt i32 %39, 16777215, !dbg !297
  br i1 %42, label %43, label %45, !dbg !298

43:                                               ; preds = %37, %41
  %44 = phi i32 [ 16777215, %41 ], [ 0, %37 ]
  store i32 %44, ptr %38, align 8, !dbg !299
  br label %45, !dbg !300

45:                                               ; preds = %43, %41, %13
  %46 = phi ptr [ %2, %13 ], [ %21, %41 ], [ %21, %43 ]
  %47 = phi ptr [ %1, %13 ], [ %20, %41 ], [ %20, %43 ]
  %48 = phi ptr [ %0, %13 ], [ %15, %41 ], [ %15, %43 ]
    #dbg_value(ptr %48, !222, !DIExpression(), !263)
    #dbg_value(ptr %47, !223, !DIExpression(), !263)
    #dbg_value(ptr %46, !224, !DIExpression(), !263)
  %49 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !300
  %50 = load float, ptr %49, align 4, !dbg !300
  %51 = fcmp ugt float %50, 0.000000e+00, !dbg !302
  br i1 %51, label %60, label %52, !dbg !303

52:                                               ; preds = %45
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !304
  %54 = load float, ptr %53, align 4, !dbg !304
  %55 = fcmp ugt float %54, 0.000000e+00, !dbg !305
  br i1 %55, label %60, label %56, !dbg !306

56:                                               ; preds = %52
  %57 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !307
  %58 = load float, ptr %57, align 4, !dbg !307
  %59 = fcmp ugt float %58, 0.000000e+00, !dbg !308
  br i1 %59, label %60, label %282, !dbg !309

60:                                               ; preds = %56, %52, %45
  %61 = getelementptr inbounds nuw i8, ptr %11, i64 12, !dbg !310
  %62 = load float, ptr %61, align 4, !dbg !310
  %63 = fcmp ugt float %62, 0x3F847AE140000000, !dbg !312
  br i1 %63, label %73, label %64, !dbg !313

64:                                               ; preds = %60
  %65 = getelementptr inbounds nuw i8, ptr %11, i64 28, !dbg !314
  %66 = load float, ptr %65, align 4, !dbg !314
  %67 = fcmp ugt float %66, 0x3F847AE140000000, !dbg !315
  br i1 %67, label %73, label %68, !dbg !316

68:                                               ; preds = %64
  %69 = getelementptr inbounds nuw i8, ptr %11, i64 44, !dbg !317
  %70 = load float, ptr %69, align 4, !dbg !317
  %71 = fcmp ugt float %70, 0x3F847AE140000000, !dbg !318
  br i1 %71, label %73, label %72, !dbg !319

72:                                               ; preds = %68
    #dbg_value(i32 1, !235, !DIExpression(), !263)
  br label %73, !dbg !320

73:                                               ; preds = %72, %68, %64, %60
  %74 = phi i32 [ 1, %72 ], [ %12, %68 ], [ %12, %64 ], [ %12, %60 ]
    #dbg_value(i32 %74, !235, !DIExpression(), !263)
  call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef nonnull %3) #8, !dbg !322
  %75 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !323
  call void @Vec4_Copy(ptr noundef nonnull %75, ptr noundef %4) #8, !dbg !324
  %76 = getelementptr inbounds nuw i8, ptr %14, i64 32, !dbg !325
  call void @Vec4_Copy(ptr noundef nonnull %76, ptr noundef %5) #8, !dbg !326
  %77 = getelementptr inbounds nuw i8, ptr %14, i64 48, !dbg !327
  call void @Vec4_Copy(ptr noundef nonnull %77, ptr noundef nonnull %3) #8, !dbg !328
  %78 = getelementptr inbounds nuw i8, ptr %14, i64 64, !dbg !329
  call void @Vec4_Copy(ptr noundef nonnull %78, ptr noundef %4) #8, !dbg !330
  %79 = getelementptr inbounds nuw i8, ptr %14, i64 80, !dbg !331
  call void @Vec4_Copy(ptr noundef nonnull %79, ptr noundef %5) #8, !dbg !332
  %80 = load float, ptr %61, align 4, !dbg !333
  %81 = getelementptr inbounds nuw i8, ptr %14, i64 60, !dbg !334
  %82 = load float, ptr %81, align 4, !dbg !335
  %83 = fmul float %80, %82, !dbg !336
  store float %83, ptr %81, align 4, !dbg !337, !DIAssignID !338
    #dbg_assign(float %83, !236, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !338, ptr %81, !DIExpression(), !263)
  %84 = getelementptr inbounds nuw i8, ptr %11, i64 28, !dbg !339
  %85 = load float, ptr %84, align 4, !dbg !339
  %86 = getelementptr inbounds nuw i8, ptr %14, i64 76, !dbg !340
  %87 = load float, ptr %86, align 4, !dbg !341
  %88 = fmul float %85, %87, !dbg !342
  store float %88, ptr %86, align 4, !dbg !343, !DIAssignID !344
    #dbg_assign(float %88, !236, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !344, ptr %86, !DIExpression(), !263)
  %89 = getelementptr inbounds nuw i8, ptr %11, i64 44, !dbg !345
  %90 = load float, ptr %89, align 4, !dbg !345
  %91 = getelementptr inbounds nuw i8, ptr %14, i64 92, !dbg !346
  %92 = load float, ptr %91, align 4, !dbg !347
  %93 = fmul float %90, %92, !dbg !348
  store float %93, ptr %91, align 4, !dbg !349, !DIAssignID !350
    #dbg_assign(float %93, !236, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !350, ptr %91, !DIExpression(), !263)
    #dbg_value(i32 0, !241, !DIExpression(), !263)
    #dbg_value(i32 0, !243, !DIExpression(), !263)
  %94 = icmp sgt i32 %74, 0, !dbg !351
  br i1 %94, label %95, label %282, !dbg !352

95:                                               ; preds = %73
  %96 = icmp eq i32 %74, 1
  %97 = addrspacecast ptr %6 to ptr addrspace(271)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 8
  %99 = addrspacecast ptr %7 to ptr addrspace(271)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 8
  %101 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 4
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 4
  %104 = addrspacecast ptr %8 to ptr addrspace(271)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 4
  %106 = addrspacecast ptr %48 to ptr addrspace(271)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 4
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 8
  %109 = addrspacecast ptr %47 to ptr addrspace(271)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 4
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 8
  %112 = addrspacecast ptr %46 to ptr addrspace(271)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 4
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 8
  %115 = icmp slt i32 %9, 0
  %116 = icmp samesign ugt i32 %9, 4095
  %117 = zext nneg i32 %74 to i64, !dbg !353
  br label %118, !dbg !352

118:                                              ; preds = %95, %278
  %119 = phi i64 [ 0, %95 ], [ %280, %278 ]
  %120 = phi i32 [ 0, %95 ], [ %279, %278 ]
    #dbg_value(i64 %119, !243, !DIExpression(), !263)
    #dbg_value(i32 %120, !241, !DIExpression(), !263)
  %121 = mul nuw nsw i64 %119, 48, !dbg !354
  %122 = getelementptr inbounds nuw i8, ptr %14, i64 %121, !dbg !354
  %123 = addrspacecast ptr %122 to ptr addrspace(271), !dbg !355
    #dbg_value(ptr addrspace(271) %123, !258, !DIExpression(), !356)
  br i1 %96, label %124, label %127, !dbg !357

124:                                              ; preds = %118
  %125 = call i32 @StgTint_IsOn(i32 noundef 0) #8, !dbg !359
  %126 = icmp eq i32 %125, 0, !dbg !360
  br i1 %126, label %127, label %278, !dbg !361

127:                                              ; preds = %124, %118
  %128 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !362
    #dbg_value(ptr addrspace(271) %128, !240, !DIExpression(), !263)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 128, !dbg !363
  store ptr addrspace(271) %129, ptr @gOtCur, align 4, !dbg !364
    #dbg_value(i64 91, !261, !DIExpression(), !356)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 32, !dbg !365
  store i64 91, ptr addrspace(271) %130, align 8, !dbg !366
  store i32 536870919, ptr addrspace(271) %128, align 8, !dbg !367
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 8, !dbg !368
  store i32 268435456, ptr addrspace(271) %131, align 8, !dbg !369
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 12, !dbg !370
  store i32 1342177287, ptr addrspace(271) %132, align 4, !dbg !371
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !372
  store i64 -4323455642275643391, ptr addrspace(271) %133, align 8, !dbg !373
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 24, !dbg !374
  store i64 268423679713632, ptr addrspace(271) %134, align 8, !dbg !375
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 4, !dbg !376
  store i32 0, ptr addrspace(271) %135, align 4, !dbg !377
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 120, !dbg !378
  store i64 0, ptr addrspace(271) %136, align 8, !dbg !379
  %137 = load float, ptr addrspace(271) %123, align 4, !dbg !380
  %138 = fptoui float %137 to i8, !dbg !381
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 48, !dbg !382
  store i8 %138, ptr addrspace(271) %139, align 8, !dbg !383
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 4, !dbg !384
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !385
  %142 = fptoui float %141 to i8, !dbg !386
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 49, !dbg !387
  store i8 %142, ptr addrspace(271) %143, align 1, !dbg !388
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 8, !dbg !389
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !390
  %146 = fptoui float %145 to i8, !dbg !391
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 50, !dbg !392
  store i8 %146, ptr addrspace(271) %147, align 2, !dbg !393
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 12, !dbg !394
  %149 = load float, ptr addrspace(271) %148, align 4, !dbg !395
  %150 = fptoui float %149 to i8, !dbg !396
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 51, !dbg !397
  store i8 %150, ptr addrspace(271) %151, align 1, !dbg !398
  %152 = load float, ptr addrspace(271) %98, align 4, !dbg !399
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 52, !dbg !400
  store float %152, ptr addrspace(271) %153, align 4, !dbg !401
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 16, !dbg !402
  %155 = load float, ptr addrspace(271) %154, align 4, !dbg !403
  %156 = fptoui float %155 to i8, !dbg !404
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 72, !dbg !405
  store i8 %156, ptr addrspace(271) %157, align 8, !dbg !406
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 20, !dbg !407
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !408
  %160 = fptoui float %159 to i8, !dbg !409
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 73, !dbg !410
  store i8 %160, ptr addrspace(271) %161, align 1, !dbg !411
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 24, !dbg !412
  %163 = load float, ptr addrspace(271) %162, align 4, !dbg !413
  %164 = fptoui float %163 to i8, !dbg !414
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 74, !dbg !415
  store i8 %164, ptr addrspace(271) %165, align 2, !dbg !416
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 28, !dbg !417
  %167 = load float, ptr addrspace(271) %166, align 4, !dbg !418
  %168 = fptoui float %167 to i8, !dbg !419
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 75, !dbg !420
  store i8 %168, ptr addrspace(271) %169, align 1, !dbg !421
  %170 = load float, ptr addrspace(271) %100, align 4, !dbg !422
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 76, !dbg !423
  store float %170, ptr addrspace(271) %171, align 4, !dbg !424
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 32, !dbg !425
  %173 = load float, ptr addrspace(271) %172, align 4, !dbg !426
  %174 = fptoui float %173 to i8, !dbg !427
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 96, !dbg !428
  store i8 %174, ptr addrspace(271) %175, align 8, !dbg !429
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 36, !dbg !430
  %177 = load float, ptr addrspace(271) %176, align 4, !dbg !431
  %178 = fptoui float %177 to i8, !dbg !432
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 97, !dbg !433
  store i8 %178, ptr addrspace(271) %179, align 1, !dbg !434
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 40, !dbg !435
  %181 = load float, ptr addrspace(271) %180, align 4, !dbg !436
  %182 = fptoui float %181 to i8, !dbg !437
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 98, !dbg !438
  store i8 %182, ptr addrspace(271) %183, align 2, !dbg !439
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 44, !dbg !440
  %185 = load float, ptr addrspace(271) %184, align 4, !dbg !441
  %186 = fptoui float %185 to i8, !dbg !442
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 99, !dbg !443
  store i8 %186, ptr addrspace(271) %187, align 1, !dbg !444
    #dbg_value(i32 %120, !242, !DIExpression(), !263)
  %188 = load float, ptr %101, align 4, !dbg !445
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 100, !dbg !446
  store float %188, ptr addrspace(271) %189, align 4, !dbg !447
  %190 = icmp slt i32 %120, 2, !dbg !448
  %191 = add nsw i32 %120, -2
  %192 = select i1 %190, i32 %120, i32 %191, !dbg !450
    #dbg_value(i32 %192, !242, !DIExpression(), !263)
  %193 = getelementptr inbounds nuw i64, ptr %10, i64 %119, !dbg !451
  %194 = load i64, ptr %193, align 8, !dbg !452
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 40, !dbg !453
  store i64 %194, ptr addrspace(271) %195, align 8, !dbg !454
  %196 = load float, ptr addrspace(271) %97, align 4, !dbg !455
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 56, !dbg !456
  store float %196, ptr addrspace(271) %197, align 8, !dbg !457
  %198 = load float, ptr addrspace(271) %102, align 4, !dbg !458
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 60, !dbg !459
  store float %198, ptr addrspace(271) %199, align 4, !dbg !460
  %200 = load float, ptr addrspace(271) %99, align 4, !dbg !461
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 80, !dbg !462
  store float %200, ptr addrspace(271) %201, align 8, !dbg !463
  %202 = load float, ptr addrspace(271) %103, align 4, !dbg !464
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 84, !dbg !465
  store float %202, ptr addrspace(271) %203, align 4, !dbg !466
  %204 = load float, ptr addrspace(271) %104, align 4, !dbg !467
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 104, !dbg !468
  store float %204, ptr addrspace(271) %205, align 8, !dbg !469
  %206 = load float, ptr addrspace(271) %105, align 4, !dbg !470
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 108, !dbg !471
  store float %206, ptr addrspace(271) %207, align 4, !dbg !472
  %208 = load i32, ptr addrspace(271) %106, align 4, !dbg !473
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 64, !dbg !474
  %210 = load i64, ptr addrspace(271) %209, align 8, !dbg !475
  %211 = and i32 %208, 65535, !dbg !475
  %212 = zext nneg i32 %211 to i64, !dbg !475
  %213 = and i64 %210, -65536, !dbg !475
  %214 = or disjoint i64 %213, %212, !dbg !476
  store i64 %214, ptr addrspace(271) %209, align 8, !dbg !477
  %215 = load i32, ptr addrspace(271) %107, align 4, !dbg !478
  %216 = shl i32 %215, 16, !dbg !479
  %217 = zext i32 %216 to i64, !dbg !479
  %218 = and i64 %214, -4294901761, !dbg !479
  %219 = or disjoint i64 %218, %217, !dbg !480
  store i64 %219, ptr addrspace(271) %209, align 8, !dbg !481
  %220 = load i32, ptr addrspace(271) %108, align 4, !dbg !482
  %221 = and i32 %220, 16777215, !dbg !483
  %222 = zext nneg i32 %221 to i64, !dbg !483
  %223 = shl nuw nsw i64 %222, 32, !dbg !483
  %224 = and i64 %219, 4294967295, !dbg !483
  %225 = or disjoint i64 %223, %224, !dbg !484
  %226 = or disjoint i64 %225, -72057594037927936, !dbg !485
  store i64 %226, ptr addrspace(271) %209, align 8, !dbg !486
  %227 = load i32, ptr addrspace(271) %109, align 4, !dbg !487
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 88, !dbg !488
  %229 = load i64, ptr addrspace(271) %228, align 8, !dbg !489
  %230 = and i32 %227, 65535, !dbg !489
  %231 = zext nneg i32 %230 to i64, !dbg !489
  %232 = and i64 %229, -65536, !dbg !489
  %233 = or disjoint i64 %232, %231, !dbg !490
  store i64 %233, ptr addrspace(271) %228, align 8, !dbg !491
  %234 = load i32, ptr addrspace(271) %110, align 4, !dbg !492
  %235 = shl i32 %234, 16, !dbg !493
  %236 = zext i32 %235 to i64, !dbg !493
  %237 = and i64 %233, -4294901761, !dbg !493
  %238 = or disjoint i64 %237, %236, !dbg !494
  store i64 %238, ptr addrspace(271) %228, align 8, !dbg !495
  %239 = load i32, ptr addrspace(271) %111, align 4, !dbg !496
  %240 = and i32 %239, 16777215, !dbg !497
  %241 = zext nneg i32 %240 to i64, !dbg !497
  %242 = shl nuw nsw i64 %241, 32, !dbg !497
  %243 = and i64 %238, 4294967295, !dbg !497
  %244 = or disjoint i64 %242, %243, !dbg !498
  %245 = or disjoint i64 %244, -72057594037927936, !dbg !499
  store i64 %245, ptr addrspace(271) %228, align 8, !dbg !500
  %246 = load i32, ptr addrspace(271) %112, align 4, !dbg !501
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 112, !dbg !502
  %248 = load i64, ptr addrspace(271) %247, align 8, !dbg !503
  %249 = and i32 %246, 65535, !dbg !503
  %250 = zext nneg i32 %249 to i64, !dbg !503
  %251 = and i64 %248, -65536, !dbg !503
  %252 = or disjoint i64 %251, %250, !dbg !504
  store i64 %252, ptr addrspace(271) %247, align 8, !dbg !505
  %253 = load i32, ptr addrspace(271) %113, align 4, !dbg !506
  %254 = shl i32 %253, 16, !dbg !507
  %255 = zext i32 %254 to i64, !dbg !507
  %256 = and i64 %252, -4294901761, !dbg !507
  %257 = or disjoint i64 %256, %255, !dbg !508
  store i64 %257, ptr addrspace(271) %247, align 8, !dbg !509
  %258 = load i32, ptr addrspace(271) %114, align 4, !dbg !510
  %259 = and i32 %258, 16777215, !dbg !511
  %260 = zext nneg i32 %259 to i64, !dbg !511
  %261 = shl nuw nsw i64 %260, 32, !dbg !511
  %262 = and i64 %257, 4294967295, !dbg !511
  %263 = or disjoint i64 %261, %262, !dbg !512
  %264 = or disjoint i64 %263, -72057594037927936, !dbg !513
  store i64 %264, ptr addrspace(271) %247, align 8, !dbg !514
  %265 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !515
  br i1 %115, label %271, label %266, !dbg !517

266:                                              ; preds = %127
    #dbg_value(ptr addrspace(271) %273, !244, !DIExpression(), !263)
    #dbg_value(ptr addrspace(271) %273, !244, !DIExpression(), !263)
  br i1 %116, label %267, label %269, !dbg !518

267:                                              ; preds = %266
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 65520, !dbg !520
  br label %271, !dbg !522

269:                                              ; preds = %266
  %270 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %265, i32 %9, !dbg !523
  br label %271

271:                                              ; preds = %127, %267, %269
  %272 = phi ptr addrspace(271) [ %268, %267 ], [ %270, %269 ], [ %265, %127 ]
  %273 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %272, i32 %192, !dbg !525
    #dbg_value(ptr addrspace(271) %273, !244, !DIExpression(), !263)
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %273, i32 4, !dbg !526
  %275 = load ptr addrspace(271), ptr addrspace(271) %274, align 4, !dbg !526
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 4, !dbg !527
  store ptr addrspace(271) %128, ptr addrspace(271) %276, align 4, !dbg !528
  store ptr addrspace(271) %128, ptr addrspace(271) %274, align 4, !dbg !529
  %277 = add nsw i32 %120, 1, !dbg !530
    #dbg_value(i32 %277, !241, !DIExpression(), !263)
  br label %278, !dbg !531

278:                                              ; preds = %124, %271
  %279 = phi i32 [ %277, %271 ], [ %120, %124 ], !dbg !263
    #dbg_value(i32 %279, !241, !DIExpression(), !263)
  %280 = add nuw nsw i64 %119, 1, !dbg !532
    #dbg_value(i64 %280, !243, !DIExpression(), !263)
  %281 = icmp eq i64 %280, %117, !dbg !353
  br i1 %281, label %282, label %118, !dbg !533, !llvm.loop !534

282:                                              ; preds = %278, %73, %56
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #7, !dbg !537
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #7, !dbg !537
  ret void, !dbg !538
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_SetColorA(ptr dead_on_return noundef %0) local_unnamed_addr #0 !dbg !539 {
    #dbg_value(ptr %0, !547, !DIExpression(DW_OP_deref), !548)
  %2 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !549
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4800, !dbg !550
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !551
  tail call void @Vec4_Copy(ptr noundef %4, ptr noundef %0) #8, !dbg !552
  ret void, !dbg !553
}

; Function Attrs: noimplicitfloat
declare !dbg !554 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_SetColorB(ptr dead_on_return noundef %0) local_unnamed_addr #0 !dbg !557 {
    #dbg_value(ptr %0, !559, !DIExpression(DW_OP_deref), !560)
  %2 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !561
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4816, !dbg !562
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !563
  tail call void @Vec4_Copy(ptr noundef %4, ptr noundef %0) #8, !dbg !564
  ret void, !dbg !565
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_SetLightDir(ptr dead_on_return noundef %0) local_unnamed_addr #0 !dbg !566 {
    #dbg_value(ptr %0, !568, !DIExpression(DW_OP_deref), !569)
  %2 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !570
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4832, !dbg !571
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !572
  tail call void @Vec4_Copy(ptr noundef %4, ptr noundef %0) #8, !dbg !573
  ret void, !dbg !574
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftSurf_SetAnimFrames(float noundef %0) local_unnamed_addr #5 !dbg !575 {
    #dbg_value(float %0, !579, !DIExpression(), !580)
  %2 = fptosi float %0 to i32, !dbg !581
  %3 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !582
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4852, !dbg !583
  store i32 %2, ptr addrspace(271) %4, align 4, !dbg !584
  ret void, !dbg !585
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftSurf_SetParam30(float noundef %0) local_unnamed_addr #5 !dbg !586 {
    #dbg_value(float %0, !588, !DIExpression(), !589)
  %2 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !590
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4848, !dbg !591
  store float %0, ptr addrspace(271) %3, align 4, !dbg !592
  ret void, !dbg !593
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftSurf_GetParam() local_unnamed_addr #6 !dbg !594 {
  %1 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !597
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !599
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4800, !dbg !600
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !600
  %5 = select i1 %2, ptr null, ptr %4, !dbg !600
  ret ptr %5, !dbg !601
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawTriOt(ptr noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #0 !dbg !602 {
  %6 = alloca [3 x [4 x i32]], align 16, !DIAssignID !613
    #dbg_assign(i1 poison, !609, !DIExpression(), !613, ptr %6, !DIExpression(), !614)
  %7 = alloca [3 x [4 x float]], align 16, !DIAssignID !615
    #dbg_assign(i1 poison, !611, !DIExpression(), !615, ptr %7, !DIExpression(), !614)
    #dbg_value(ptr %0, !604, !DIExpression(), !614)
    #dbg_value(i32 %1, !605, !DIExpression(), !614)
    #dbg_value(ptr %2, !606, !DIExpression(), !614)
    #dbg_value(ptr %3, !607, !DIExpression(), !614)
    #dbg_value(i32 %4, !608, !DIExpression(), !614)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !616
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !617
  call void @ClipPoly_ProjectCur(ptr noundef nonnull %6, ptr noundef nonnull %7, ptr noundef %0, i32 noundef 3) #8, !dbg !618
    #dbg_value(ptr %6, !619, !DIExpression(), !630)
    #dbg_value(i32 1776, !625, !DIExpression(), !630)
    #dbg_value(i32 2320, !626, !DIExpression(), !630)
    #dbg_value(i32 2288, !627, !DIExpression(), !630)
    #dbg_value(i32 1808, !628, !DIExpression(), !630)
  %8 = call i32 @BtlScene_IsSingleView() #8, !dbg !633
  %9 = icmp eq i32 %8, 0, !dbg !635
  br i1 %9, label %10, label %15, !dbg !636

10:                                               ; preds = %5
  %11 = call i32 @BtlScene_IsSecondView() #8, !dbg !637
  %12 = icmp eq i32 %11, 0, !dbg !640
  %13 = select i1 %12, i32 33024, i32 37120
  %14 = select i1 %12, i32 28416, i32 32512
  br label %15

15:                                               ; preds = %10, %5
  %16 = phi i32 [ 37120, %5 ], [ %13, %10 ], !dbg !630
  %17 = phi i32 [ 28416, %5 ], [ %14, %10 ], !dbg !630
    #dbg_value(i32 %17, !625, !DIExpression(), !630)
    #dbg_value(i32 %16, !626, !DIExpression(), !630)
    #dbg_value(i32 1, !629, !DIExpression(), !630)
  %18 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !641
  %19 = load i32, ptr %18, align 8, !dbg !641
  %20 = icmp sgt i32 %19, 0, !dbg !643
  br i1 %20, label %21, label %31, !dbg !644

21:                                               ; preds = %15
  %22 = load i32, ptr %6, align 16, !dbg !645
  %23 = icmp slt i32 %22, %16, !dbg !646
  %24 = icmp sgt i32 %22, %17
  %25 = select i1 %23, i1 %24, i1 false, !dbg !647
  br i1 %25, label %26, label %31, !dbg !647

26:                                               ; preds = %21
  %27 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !648
  %28 = load i32, ptr %27, align 4, !dbg !648
  %29 = add i32 %28, -28929, !dbg !649
  %30 = icmp ult i32 %29, 7679, !dbg !649
    #dbg_value(i1 %30, !629, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !630)
  br i1 %30, label %81, label %31, !dbg !650

31:                                               ; preds = %21, %15, %26
  %32 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !651
    #dbg_value(ptr %32, !619, !DIExpression(), !652)
    #dbg_value(i32 1776, !625, !DIExpression(), !652)
    #dbg_value(i32 2320, !626, !DIExpression(), !652)
    #dbg_value(i32 2288, !627, !DIExpression(), !652)
    #dbg_value(i32 1808, !628, !DIExpression(), !652)
  %33 = call i32 @BtlScene_IsSingleView() #8, !dbg !654
  %34 = icmp eq i32 %33, 0, !dbg !655
  br i1 %34, label %35, label %40, !dbg !656

35:                                               ; preds = %31
  %36 = call i32 @BtlScene_IsSecondView() #8, !dbg !657
  %37 = icmp eq i32 %36, 0, !dbg !658
  %38 = select i1 %37, i32 33024, i32 37120
  %39 = select i1 %37, i32 28416, i32 32512
  br label %40

40:                                               ; preds = %35, %31
  %41 = phi i32 [ 37120, %31 ], [ %38, %35 ], !dbg !652
  %42 = phi i32 [ 28416, %31 ], [ %39, %35 ], !dbg !652
    #dbg_value(i32 %42, !625, !DIExpression(), !652)
    #dbg_value(i32 %41, !626, !DIExpression(), !652)
    #dbg_value(i32 1, !629, !DIExpression(), !652)
  %43 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !659
  %44 = load i32, ptr %43, align 8, !dbg !659
  %45 = icmp sgt i32 %44, 0, !dbg !660
  br i1 %45, label %46, label %56, !dbg !661

46:                                               ; preds = %40
  %47 = load i32, ptr %32, align 16, !dbg !662
  %48 = icmp slt i32 %47, %41, !dbg !663
  %49 = icmp sgt i32 %47, %42
  %50 = select i1 %48, i1 %49, i1 false, !dbg !664
  br i1 %50, label %51, label %56, !dbg !664

51:                                               ; preds = %46
  %52 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !665
  %53 = load i32, ptr %52, align 4, !dbg !665
  %54 = add i32 %53, -28929, !dbg !666
  %55 = icmp ult i32 %54, 7679, !dbg !666
    #dbg_value(i1 %55, !629, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !652)
  br i1 %55, label %81, label %56, !dbg !667

56:                                               ; preds = %46, %40, %51
  %57 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !668
    #dbg_value(ptr %57, !619, !DIExpression(), !669)
    #dbg_value(i32 1776, !625, !DIExpression(), !669)
    #dbg_value(i32 2320, !626, !DIExpression(), !669)
    #dbg_value(i32 2288, !627, !DIExpression(), !669)
    #dbg_value(i32 1808, !628, !DIExpression(), !669)
  %58 = call i32 @BtlScene_IsSingleView() #8, !dbg !671
  %59 = icmp eq i32 %58, 0, !dbg !672
  br i1 %59, label %60, label %65, !dbg !673

60:                                               ; preds = %56
  %61 = call i32 @BtlScene_IsSecondView() #8, !dbg !674
  %62 = icmp eq i32 %61, 0, !dbg !675
  %63 = select i1 %62, i32 33024, i32 37120
  %64 = select i1 %62, i32 28416, i32 32512
  br label %65

65:                                               ; preds = %60, %56
  %66 = phi i32 [ 37120, %56 ], [ %63, %60 ], !dbg !669
  %67 = phi i32 [ 28416, %56 ], [ %64, %60 ], !dbg !669
    #dbg_value(i32 %67, !625, !DIExpression(), !669)
    #dbg_value(i32 %66, !626, !DIExpression(), !669)
    #dbg_value(i32 1, !629, !DIExpression(), !669)
  %68 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !676
  %69 = load i32, ptr %68, align 8, !dbg !676
  %70 = icmp sgt i32 %69, 0, !dbg !677
  br i1 %70, label %71, label %92, !dbg !678

71:                                               ; preds = %65
  %72 = load i32, ptr %57, align 16, !dbg !679
  %73 = icmp slt i32 %72, %66, !dbg !680
  %74 = icmp sgt i32 %72, %67
  %75 = select i1 %73, i1 %74, i1 false, !dbg !681
  br i1 %75, label %76, label %92, !dbg !681

76:                                               ; preds = %71
  %77 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !682
  %78 = load i32, ptr %77, align 4, !dbg !682
  %79 = add i32 %78, -28929, !dbg !683
  %80 = icmp ult i32 %79, 7679, !dbg !683
    #dbg_value(i1 %80, !629, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !669)
  br i1 %80, label %81, label %92, !dbg !684

81:                                               ; preds = %76, %51, %26
  %82 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !685
  %83 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !686
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !687
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !688
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !689
  %87 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !690
  %88 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !691
  %89 = load i32, ptr %18, align 8, !dbg !692
  %90 = ashr i32 %89, 8, !dbg !693
  %91 = sub nsw i32 %90, %4, !dbg !694
  call fastcc void @EftSurf_QueueTri(ptr noundef nonnull %6, ptr noundef nonnull %82, ptr noundef nonnull %83, ptr noundef nonnull %84, ptr noundef nonnull %85, ptr noundef nonnull %86, ptr noundef nonnull %7, ptr noundef nonnull %87, ptr noundef nonnull %88, i32 noundef %91, ptr noundef %2, ptr noundef %3, i32 noundef 2) #9, !dbg !695
  br label %92, !dbg !696

92:                                               ; preds = %71, %65, %76, %81
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !696
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !696
  ret void, !dbg !697
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawTriOtEx(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, i32 noundef %9, i32 noundef %10, ptr noundef readonly captures(none) %11, ptr noundef readonly captures(none) %12, i32 noundef %13) local_unnamed_addr #0 !dbg !698 {
    #dbg_value(ptr %0, !701, !DIExpression(), !715)
    #dbg_value(ptr %1, !702, !DIExpression(), !715)
    #dbg_value(ptr %2, !703, !DIExpression(), !715)
    #dbg_value(ptr %3, !704, !DIExpression(), !715)
    #dbg_value(ptr %4, !705, !DIExpression(), !715)
    #dbg_value(ptr %5, !706, !DIExpression(), !715)
    #dbg_value(ptr %6, !707, !DIExpression(), !715)
    #dbg_value(ptr %7, !708, !DIExpression(), !715)
    #dbg_value(ptr %8, !709, !DIExpression(), !715)
    #dbg_value(i32 %9, !710, !DIExpression(), !715)
    #dbg_value(i32 %10, !711, !DIExpression(), !715)
    #dbg_value(ptr %11, !712, !DIExpression(), !715)
    #dbg_value(ptr %12, !713, !DIExpression(), !715)
    #dbg_value(i32 %13, !714, !DIExpression(), !715)
  tail call fastcc void @EftSurf_QueueTri(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, i32 noundef %10, ptr noundef %11, ptr noundef %12, i32 noundef %13) #9, !dbg !716
  ret void, !dbg !717
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawTriDirect(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, i32 noundef %9, ptr noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i32 noundef %12) local_unnamed_addr #0 !dbg !718 {
  %14 = alloca [2 x i64], align 16, !DIAssignID !747
    #dbg_assign(i1 poison, !735, !DIExpression(), !747, ptr %14, !DIExpression(), !748)
  %15 = alloca [6 x [4 x i32]], align 16, !DIAssignID !749
    #dbg_assign(i1 poison, !736, !DIExpression(), !749, ptr %15, !DIExpression(), !748)
    #dbg_value(ptr %0, !722, !DIExpression(), !748)
    #dbg_value(ptr %1, !723, !DIExpression(), !748)
    #dbg_value(ptr %2, !724, !DIExpression(), !748)
    #dbg_value(ptr %3, !725, !DIExpression(), !748)
    #dbg_value(ptr %4, !726, !DIExpression(), !748)
    #dbg_value(ptr %5, !727, !DIExpression(), !748)
    #dbg_value(ptr %6, !728, !DIExpression(), !748)
    #dbg_value(ptr %7, !729, !DIExpression(), !748)
    #dbg_value(ptr %8, !730, !DIExpression(), !748)
    #dbg_value(i32 %9, !731, !DIExpression(), !748)
    #dbg_value(ptr %10, !732, !DIExpression(), !748)
    #dbg_value(ptr %11, !733, !DIExpression(), !748)
    #dbg_value(i32 %12, !734, !DIExpression(), !748)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #7, !dbg !750
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #7, !dbg !751
    #dbg_value(i32 1, !740, !DIExpression(), !748)
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !752
  %17 = load float, ptr %16, align 4, !dbg !752
  %18 = fcmp ugt float %17, 0.000000e+00, !dbg !754
  br i1 %18, label %27, label %19, !dbg !755

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !756
  %21 = load float, ptr %20, align 4, !dbg !756
  %22 = fcmp ugt float %21, 0.000000e+00, !dbg !757
  br i1 %22, label %27, label %23, !dbg !758

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !759
  %25 = load float, ptr %24, align 4, !dbg !759
  %26 = fcmp ugt float %25, 0.000000e+00, !dbg !760
  br i1 %26, label %27, label %235, !dbg !761

27:                                               ; preds = %23, %19, %13
  %28 = getelementptr inbounds nuw i8, ptr %11, i64 12, !dbg !762
  %29 = load float, ptr %28, align 4, !dbg !762
  %30 = fcmp ugt float %29, 0x3F847AE140000000, !dbg !764
  br i1 %30, label %40, label %31, !dbg !765

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %11, i64 28, !dbg !766
  %33 = load float, ptr %32, align 4, !dbg !766
  %34 = fcmp ugt float %33, 0x3F847AE140000000, !dbg !767
  br i1 %34, label %40, label %35, !dbg !768

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr %11, i64 44, !dbg !769
  %37 = load float, ptr %36, align 4, !dbg !769
  %38 = fcmp ugt float %37, 0x3F847AE140000000, !dbg !770
  br i1 %38, label %40, label %39, !dbg !771

39:                                               ; preds = %35
    #dbg_value(i32 1, !734, !DIExpression(), !748)
  br label %40, !dbg !772

40:                                               ; preds = %39, %35, %31, %27
  %41 = phi i32 [ 1, %39 ], [ %12, %35 ], [ %12, %31 ], [ %12, %27 ]
    #dbg_value(i32 %41, !734, !DIExpression(), !748)
  %42 = load i64, ptr %10, align 8, !dbg !774
  store i64 %42, ptr %14, align 16, !dbg !775, !DIAssignID !776
    #dbg_assign(i64 %42, !735, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !776, ptr %14, !DIExpression(), !748)
  %43 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !777
  %44 = load i64, ptr %43, align 8, !dbg !778
  %45 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !779
  store i64 %44, ptr %45, align 8, !dbg !780, !DIAssignID !781
    #dbg_assign(i64 %44, !735, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !781, ptr %45, !DIExpression(), !748)
  %46 = icmp slt i32 %9, 0, !dbg !782
  %47 = select i1 %46, i64 27, i64 91, !dbg !784
    #dbg_value(i64 %47, !740, !DIExpression(), !748)
  call void @Vec4_ToInt(ptr noundef nonnull %15, ptr noundef nonnull %3) #8, !dbg !785
  %48 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !786
  call void @Vec4_ToInt(ptr noundef nonnull %48, ptr noundef %4) #8, !dbg !787
  %49 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !788
  call void @Vec4_ToInt(ptr noundef nonnull %49, ptr noundef %5) #8, !dbg !789
  %50 = getelementptr inbounds nuw i8, ptr %15, i64 48, !dbg !790
  call void @Vec4_ToInt(ptr noundef nonnull %50, ptr noundef nonnull %3) #8, !dbg !791
  %51 = getelementptr inbounds nuw i8, ptr %15, i64 64, !dbg !792
  call void @Vec4_ToInt(ptr noundef nonnull %51, ptr noundef %4) #8, !dbg !793
  %52 = getelementptr inbounds nuw i8, ptr %15, i64 80, !dbg !794
  call void @Vec4_ToInt(ptr noundef nonnull %52, ptr noundef %5) #8, !dbg !795
  %53 = getelementptr inbounds nuw i8, ptr %15, i64 60, !dbg !796
  %54 = load i32, ptr %53, align 4, !dbg !796
  %55 = sitofp i32 %54 to float, !dbg !797
  %56 = load float, ptr %28, align 4, !dbg !798
  %57 = fmul float %56, %55, !dbg !799
  %58 = fptosi float %57 to i32, !dbg !800
  store i32 %58, ptr %53, align 4, !dbg !801, !DIAssignID !802
    #dbg_assign(i32 %58, !736, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !802, ptr %53, !DIExpression(), !748)
  %59 = getelementptr inbounds nuw i8, ptr %15, i64 76, !dbg !803
  %60 = load i32, ptr %59, align 4, !dbg !803
  %61 = sitofp i32 %60 to float, !dbg !804
  %62 = getelementptr inbounds nuw i8, ptr %11, i64 28, !dbg !805
  %63 = load float, ptr %62, align 4, !dbg !805
  %64 = fmul float %63, %61, !dbg !806
  %65 = fptosi float %64 to i32, !dbg !807
  store i32 %65, ptr %59, align 4, !dbg !808, !DIAssignID !809
    #dbg_assign(i32 %65, !736, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !809, ptr %59, !DIExpression(), !748)
  %66 = getelementptr inbounds nuw i8, ptr %15, i64 92, !dbg !810
  %67 = load i32, ptr %66, align 4, !dbg !810
  %68 = sitofp i32 %67 to float, !dbg !811
  %69 = getelementptr inbounds nuw i8, ptr %11, i64 44, !dbg !812
  %70 = load float, ptr %69, align 4, !dbg !812
  %71 = fmul float %70, %68, !dbg !813
  %72 = fptosi float %71 to i32, !dbg !814
  store i32 %72, ptr %66, align 4, !dbg !815, !DIAssignID !816
    #dbg_assign(i32 %72, !736, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !816, ptr %66, !DIExpression(), !748)
    #dbg_value(i32 0, !739, !DIExpression(), !748)
  %73 = icmp sgt i32 %41, 0, !dbg !817
  br i1 %73, label %74, label %235, !dbg !818

74:                                               ; preds = %40
  %75 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %76 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %78 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %79 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %80 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %85 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %86 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %87 = zext nneg i32 %41 to i64, !dbg !819
  br label %88, !dbg !818

88:                                               ; preds = %74, %88
  %89 = phi i64 [ 0, %74 ], [ %233, %88 ]
    #dbg_value(i64 %89, !739, !DIExpression(), !748)
  %90 = mul nuw nsw i64 %89, 48, !dbg !820
  %91 = getelementptr inbounds nuw i8, ptr %15, i64 %90, !dbg !820
  %92 = addrspacecast ptr %91 to ptr addrspace(271), !dbg !821
    #dbg_value(ptr addrspace(271) %92, !741, !DIExpression(), !822)
  %93 = call ptr @Dma_BeginDirect() #8, !dbg !823
  %94 = addrspacecast ptr %93 to ptr addrspace(271), !dbg !824
    #dbg_value(ptr addrspace(271) %94, !738, !DIExpression(), !748)
    #dbg_value(i64 %89, !744, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !822)
  %95 = shl i64 %89, 56, !dbg !825
  %96 = ashr exact i64 %95, 47, !dbg !826
  %97 = or disjoint i64 %96, %47, !dbg !827
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 16, !dbg !828
  store i64 %97, ptr addrspace(271) %98, align 8, !dbg !829
  store i64 -4323455642275643391, ptr addrspace(271) %94, align 8, !dbg !830
  %99 = trunc nuw nsw i64 %89 to i32, !dbg !831
  %100 = shl i32 %99, 24, !dbg !831
  %101 = ashr exact i32 %100, 20, !dbg !832
  %102 = sext i32 %101 to i64, !dbg !833
  %103 = add nsw i64 %102, 268423679713632, !dbg !834
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 8, !dbg !835
  store i64 %103, ptr addrspace(271) %104, align 8, !dbg !836
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 104, !dbg !837
  store i64 0, ptr addrspace(271) %105, align 8, !dbg !838
  %106 = load i32, ptr addrspace(271) %92, align 4, !dbg !839
  %107 = trunc i32 %106 to i8, !dbg !840
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 32, !dbg !841
  store i8 %107, ptr addrspace(271) %108, align 8, !dbg !842
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 4, !dbg !843
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !844
  %111 = trunc i32 %110 to i8, !dbg !845
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 33, !dbg !846
  store i8 %111, ptr addrspace(271) %112, align 1, !dbg !847
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 8, !dbg !848
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !849
  %115 = trunc i32 %114 to i8, !dbg !850
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 34, !dbg !851
  store i8 %115, ptr addrspace(271) %116, align 2, !dbg !852
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 12, !dbg !853
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !854
  %119 = trunc i32 %118 to i8, !dbg !855
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 35, !dbg !856
  store i8 %119, ptr addrspace(271) %120, align 1, !dbg !857
  %121 = load float, ptr %75, align 4, !dbg !858
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 36, !dbg !859
  store float %121, ptr addrspace(271) %122, align 4, !dbg !860
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !861
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !862
  %125 = trunc i32 %124 to i8, !dbg !863
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 56, !dbg !864
  store i8 %125, ptr addrspace(271) %126, align 8, !dbg !865
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 20, !dbg !866
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !867
  %129 = trunc i32 %128 to i8, !dbg !868
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 57, !dbg !869
  store i8 %129, ptr addrspace(271) %130, align 1, !dbg !870
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 24, !dbg !871
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !872
  %133 = trunc i32 %132 to i8, !dbg !873
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 58, !dbg !874
  store i8 %133, ptr addrspace(271) %134, align 2, !dbg !875
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 28, !dbg !876
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !877
  %137 = trunc i32 %136 to i8, !dbg !878
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 59, !dbg !879
  store i8 %137, ptr addrspace(271) %138, align 1, !dbg !880
  %139 = load float, ptr %76, align 4, !dbg !881
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 60, !dbg !882
  store float %139, ptr addrspace(271) %140, align 4, !dbg !883
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 32, !dbg !884
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !885
  %143 = trunc i32 %142 to i8, !dbg !886
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 80, !dbg !887
  store i8 %143, ptr addrspace(271) %144, align 8, !dbg !888
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 36, !dbg !889
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !890
  %147 = trunc i32 %146 to i8, !dbg !891
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 81, !dbg !892
  store i8 %147, ptr addrspace(271) %148, align 1, !dbg !893
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 40, !dbg !894
  %150 = load i32, ptr addrspace(271) %149, align 4, !dbg !895
  %151 = trunc i32 %150 to i8, !dbg !896
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 82, !dbg !897
  store i8 %151, ptr addrspace(271) %152, align 2, !dbg !898
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 44, !dbg !899
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !900
  %155 = trunc i32 %154 to i8, !dbg !901
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 83, !dbg !902
  store i8 %155, ptr addrspace(271) %156, align 1, !dbg !903
  %157 = load float, ptr %77, align 4, !dbg !904
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 84, !dbg !905
  store float %157, ptr addrspace(271) %158, align 4, !dbg !906
  %159 = getelementptr inbounds nuw i64, ptr %14, i64 %89, !dbg !907
  %160 = load i64, ptr %159, align 8, !dbg !908
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 24, !dbg !909
  store i64 %160, ptr addrspace(271) %161, align 8, !dbg !910
  %162 = load float, ptr %6, align 4, !dbg !911
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 40, !dbg !912
  store float %162, ptr addrspace(271) %163, align 8, !dbg !913
  %164 = load float, ptr %78, align 4, !dbg !914
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 44, !dbg !915
  store float %164, ptr addrspace(271) %165, align 4, !dbg !916
  %166 = load float, ptr %7, align 4, !dbg !917
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 64, !dbg !918
  store float %166, ptr addrspace(271) %167, align 8, !dbg !919
  %168 = load float, ptr %79, align 4, !dbg !920
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 68, !dbg !921
  store float %168, ptr addrspace(271) %169, align 4, !dbg !922
  %170 = load float, ptr %8, align 4, !dbg !923
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 88, !dbg !924
  store float %170, ptr addrspace(271) %171, align 8, !dbg !925
  %172 = load float, ptr %80, align 4, !dbg !926
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 92, !dbg !927
  store float %172, ptr addrspace(271) %173, align 4, !dbg !928
  %174 = load i32, ptr %0, align 4, !dbg !929
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 48, !dbg !930
  %176 = load i64, ptr addrspace(271) %175, align 8, !dbg !931
  %177 = and i32 %174, 65535, !dbg !931
  %178 = zext nneg i32 %177 to i64, !dbg !931
  %179 = and i64 %176, -65536, !dbg !931
  %180 = or disjoint i64 %179, %178, !dbg !932
  store i64 %180, ptr addrspace(271) %175, align 8, !dbg !933
  %181 = load i32, ptr %81, align 4, !dbg !934
  %182 = shl i32 %181, 16, !dbg !935
  %183 = zext i32 %182 to i64, !dbg !935
  %184 = and i64 %180, -4294901761, !dbg !935
  %185 = or disjoint i64 %184, %183, !dbg !936
  store i64 %185, ptr addrspace(271) %175, align 8, !dbg !937
  %186 = load i32, ptr %82, align 4, !dbg !938
  %187 = and i32 %186, 16777215, !dbg !939
  %188 = zext nneg i32 %187 to i64, !dbg !939
  %189 = shl nuw nsw i64 %188, 32, !dbg !939
  %190 = and i64 %185, 4294967295, !dbg !939
  %191 = or disjoint i64 %189, %190, !dbg !940
  %192 = or disjoint i64 %191, -72057594037927936, !dbg !941
  store i64 %192, ptr addrspace(271) %175, align 8, !dbg !942
  %193 = load i32, ptr %1, align 4, !dbg !943
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 72, !dbg !944
  %195 = load i64, ptr addrspace(271) %194, align 8, !dbg !945
  %196 = and i32 %193, 65535, !dbg !945
  %197 = zext nneg i32 %196 to i64, !dbg !945
  %198 = and i64 %195, -65536, !dbg !945
  %199 = or disjoint i64 %198, %197, !dbg !946
  store i64 %199, ptr addrspace(271) %194, align 8, !dbg !947
  %200 = load i32, ptr %83, align 4, !dbg !948
  %201 = shl i32 %200, 16, !dbg !949
  %202 = zext i32 %201 to i64, !dbg !949
  %203 = and i64 %199, -4294901761, !dbg !949
  %204 = or disjoint i64 %203, %202, !dbg !950
  store i64 %204, ptr addrspace(271) %194, align 8, !dbg !951
  %205 = load i32, ptr %84, align 4, !dbg !952
  %206 = and i32 %205, 16777215, !dbg !953
  %207 = zext nneg i32 %206 to i64, !dbg !953
  %208 = shl nuw nsw i64 %207, 32, !dbg !953
  %209 = and i64 %204, 4294967295, !dbg !953
  %210 = or disjoint i64 %208, %209, !dbg !954
  %211 = or disjoint i64 %210, -72057594037927936, !dbg !955
  store i64 %211, ptr addrspace(271) %194, align 8, !dbg !956
  %212 = load i32, ptr %2, align 4, !dbg !957
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 96, !dbg !958
  %214 = load i64, ptr addrspace(271) %213, align 8, !dbg !959
  %215 = and i32 %212, 65535, !dbg !959
  %216 = zext nneg i32 %215 to i64, !dbg !959
  %217 = and i64 %214, -65536, !dbg !959
  %218 = or disjoint i64 %217, %216, !dbg !960
  store i64 %218, ptr addrspace(271) %213, align 8, !dbg !961
  %219 = load i32, ptr %85, align 4, !dbg !962
  %220 = shl i32 %219, 16, !dbg !963
  %221 = zext i32 %220 to i64, !dbg !963
  %222 = and i64 %218, -4294901761, !dbg !963
  %223 = or disjoint i64 %222, %221, !dbg !964
  store i64 %223, ptr addrspace(271) %213, align 8, !dbg !965
  %224 = load i32, ptr %86, align 4, !dbg !966
  %225 = and i32 %224, 16777215, !dbg !967
  %226 = zext nneg i32 %225 to i64, !dbg !967
  %227 = shl nuw nsw i64 %226, 32, !dbg !967
  %228 = and i64 %223, 4294967295, !dbg !967
  %229 = or disjoint i64 %227, %228, !dbg !968
  %230 = or disjoint i64 %229, -72057594037927936, !dbg !969
  store i64 %230, ptr addrspace(271) %213, align 8, !dbg !970
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 112, !dbg !971
  %232 = addrspacecast ptr addrspace(271) %231 to ptr, !dbg !972
  call void @Dma_EndDirect(ptr noundef %232) #8, !dbg !973
  %233 = add nuw nsw i64 %89, 1, !dbg !974
    #dbg_value(i64 %233, !739, !DIExpression(), !748)
  %234 = icmp eq i64 %233, %87, !dbg !819
  br i1 %234, label %235, label %88, !dbg !975, !llvm.loop !976

235:                                              ; preds = %88, %40, %23
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #7, !dbg !979
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #7, !dbg !979
  ret void, !dbg !980
}

; Function Attrs: noimplicitfloat
declare !dbg !981 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !984 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !988 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !991 dso_local i32 @Battle_GetStage() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !994 dso_local i32 @PortStages_GrandTournamentIsland() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !995 dso_local i32 @StgTint_IsOn(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !998 dso_local i32 @BtlScene_IsSingleView() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1001 dso_local i32 @BtlScene_IsSecondView() local_unnamed_addr #3

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!110, !111, !112, !113, !114, !115, !116}
!llvm.ident = !{!117}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_d.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!2 = !{!3, !15, !25, !26, !33, !64, !65, !80, !81, !95, !96, !97}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftScrPos", file: !5, line: 33, baseType: !6)
!5 = !DIFile(filename: "include/battle/eft_d.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftScrPos", file: !5, line: 28, size: 128, elements: !7)
!7 = !{!8, !12, !13, !14}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !6, file: !5, line: 29, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !6, file: !5, line: 30, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !6, file: !5, line: 31, baseType: !9, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !6, file: !5, line: 32, baseType: !9, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !17, line: 13, baseType: !18)
!17 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !17, line: 8, size: 128, elements: !19)
!19 = !{!20, !22, !23, !24}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !18, file: !17, line: 9, baseType: !21, size: 32)
!21 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !18, file: !17, line: 10, baseType: !21, size: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !18, file: !17, line: 11, baseType: !21, size: 32, offset: 64)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !18, file: !17, line: 12, baseType: !21, size: 32, offset: 96)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !21)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTriGs", file: !28, line: 103, baseType: !29)
!28 = !DIFile(filename: "/src/src/battle/eft_d.c", directory: "")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTriGs", file: !28, line: 97, size: 896, elements: !30)
!30 = !{!31, !37, !38, !39, !63}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "giftag", scope: !29, file: !28, line: 98, baseType: !32, size: 128)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 128, elements: !35)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !34)
!34 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!35 = !{!36}
!36 = !DISubrange(count: 2)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !29, file: !28, line: 99, baseType: !33, size: 64, offset: 128)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !29, file: !28, line: 100, baseType: !33, size: 64, offset: 192)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !29, file: !28, line: 101, baseType: !40, size: 576, offset: 256)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 576, elements: !61)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTriVtx", file: !28, line: 67, baseType: !42)
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTriVtx", file: !28, line: 58, size: 192, elements: !43)
!43 = !{!44, !47, !48, !49, !50, !51, !52, !53}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !42, file: !28, line: 59, baseType: !45, size: 8)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !46)
!46 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !42, file: !28, line: 60, baseType: !45, size: 8, offset: 8)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !42, file: !28, line: 61, baseType: !45, size: 8, offset: 16)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !42, file: !28, line: 62, baseType: !45, size: 8, offset: 24)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !42, file: !28, line: 63, baseType: !25, size: 32, offset: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !42, file: !28, line: 64, baseType: !25, size: 32, offset: 64)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !42, file: !28, line: 65, baseType: !25, size: 32, offset: 96)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "xyzf", scope: !42, file: !28, line: 66, baseType: !54, size: 64, offset: 128)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXyzf", file: !28, line: 55, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXyzf", file: !28, line: 50, size: 64, elements: !56)
!56 = !{!57, !58, !59, !60}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !55, file: !28, line: 51, baseType: !33, size: 16, flags: DIFlagBitField, extraData: i64 0)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !55, file: !28, line: 52, baseType: !33, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !55, file: !28, line: 53, baseType: !33, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !55, file: !28, line: 54, baseType: !33, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!61 = !{!62}
!62 = !DISubrange(count: 3)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !29, file: !28, line: 102, baseType: !33, size: 64, offset: 832)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTriPkt", file: !28, line: 80, baseType: !67)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTriPkt", file: !28, line: 70, size: 1024, elements: !68)
!68 = !{!69, !72, !73, !74, !75, !76, !77, !78, !79}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !67, file: !28, line: 71, baseType: !70, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !71)
!71 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !67, file: !28, line: 72, baseType: !70, size: 32, offset: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !67, file: !28, line: 73, baseType: !70, size: 32, offset: 64)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !67, file: !28, line: 74, baseType: !70, size: 32, offset: 96)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "giftag", scope: !67, file: !28, line: 75, baseType: !32, size: 128, offset: 128)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !67, file: !28, line: 76, baseType: !33, size: 64, offset: 256)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !67, file: !28, line: 77, baseType: !33, size: 64, offset: 320)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !67, file: !28, line: 78, baseType: !40, size: 576, offset: 384)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !67, file: !28, line: 79, baseType: !33, size: 64, offset: 960)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 32)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPrim", file: !28, line: 94, baseType: !83)
!83 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPrim", file: !28, line: 83, size: 64, elements: !84)
!84 = !{!85, !86, !87, !88, !89, !90, !91, !92, !93, !94}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !83, file: !28, line: 84, baseType: !33, size: 3, flags: DIFlagBitField, extraData: i64 0)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "iip", scope: !83, file: !28, line: 85, baseType: !33, size: 1, offset: 3, flags: DIFlagBitField, extraData: i64 0)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "tme", scope: !83, file: !28, line: 86, baseType: !33, size: 1, offset: 4, flags: DIFlagBitField, extraData: i64 0)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "fge", scope: !83, file: !28, line: 87, baseType: !33, size: 1, offset: 5, flags: DIFlagBitField, extraData: i64 0)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "abe", scope: !83, file: !28, line: 88, baseType: !33, size: 1, offset: 6, flags: DIFlagBitField, extraData: i64 0)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "aa1", scope: !83, file: !28, line: 89, baseType: !33, size: 1, offset: 7, flags: DIFlagBitField, extraData: i64 0)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "fst", scope: !83, file: !28, line: 90, baseType: !33, size: 1, offset: 8, flags: DIFlagBitField, extraData: i64 0)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "ctxt", scope: !83, file: !28, line: 91, baseType: !33, size: 1, offset: 9, flags: DIFlagBitField, extraData: i64 0)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "fix", scope: !83, file: !28, line: 92, baseType: !33, size: 1, offset: 10, flags: DIFlagBitField, extraData: i64 0)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !83, file: !28, line: 93, baseType: !33, size: 53, offset: 11, flags: DIFlagBitField, extraData: i64 0)
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !99, line: 24, baseType: !100)
!99 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !99, line: 19, size: 128, elements: !101)
!101 = !{!102, !105, !106, !108}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !100, file: !99, line: 20, baseType: !103, size: 16)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !104)
!104 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !100, file: !99, line: 21, baseType: !103, size: 16, offset: 16)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !100, file: !99, line: 22, baseType: !107, size: 32, offset: 32)
!107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 32)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !100, file: !99, line: 23, baseType: !109, size: 64, offset: 64)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 64, elements: !35)
!110 = !{i32 7, !"Dwarf Version", i32 4}
!111 = !{i32 2, !"Debug Info Version", i32 3}
!112 = !{i32 1, !"wchar_size", i32 2}
!113 = !{i32 8, !"PIC Level", i32 2}
!114 = !{i32 7, !"uwtable", i32 2}
!115 = !{i32 1, !"MaxTLSAlign", i32 65536}
!116 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!117 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!118 = distinct !DISubprogram(name: "EftSurf_DrawPolyOtClipped", scope: !28, file: !28, line: 229, type: !119, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !130, keyInstructions: true)
!119 = !DISubroutineType(types: !120)
!120 = !{null, !121, !9, !128, !129, !9}
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 64)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfVtxD", file: !5, line: 41, baseType: !123)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfVtxD", file: !5, line: 37, size: 384, elements: !124)
!124 = !{!125, !126, !127}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !123, file: !5, line: 38, baseType: !16, size: 128)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !123, file: !5, line: 39, baseType: !16, size: 128, offset: 128)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !123, file: !5, line: 40, baseType: !16, size: 128, offset: 256)
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!130 = !{!131, !132, !133, !134, !135, !136, !140, !148, !152, !153, !154}
!131 = !DILocalVariable(name: "poly", arg: 1, scope: !118, file: !28, line: 229, type: !121)
!132 = !DILocalVariable(name: "unused", arg: 2, scope: !118, file: !28, line: 229, type: !9)
!133 = !DILocalVariable(name: "tex", arg: 3, scope: !118, file: !28, line: 229, type: !128)
!134 = !DILocalVariable(name: "fog", arg: 4, scope: !118, file: !28, line: 229, type: !129)
!135 = !DILocalVariable(name: "zBias", arg: 5, scope: !118, file: !28, line: 229, type: !9)
!136 = !DILocalVariable(name: "portPoly", scope: !118, file: !28, line: 234, type: !137)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 6144, elements: !138)
!138 = !{!139}
!139 = !DISubrange(count: 16)
!140 = !DILocalVariable(name: "scr", scope: !118, file: !28, line: 238, type: !141)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !142, size: 1152, align: 128, elements: !146)
!142 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftIVec", file: !28, line: 35, baseType: !143, align: 128)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 4)
!146 = !{!147}
!147 = !DISubrange(count: 9)
!148 = !DILocalVariable(name: "st", scope: !118, file: !28, line: 239, type: !149)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !150, size: 1152, align: 128, elements: !146)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftFVec", file: !28, line: 34, baseType: !151, align: 128)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 128, elements: !144)
!152 = !DILocalVariable(name: "plane", scope: !118, file: !28, line: 240, type: !15)
!153 = !DILocalVariable(name: "count", scope: !118, file: !28, line: 241, type: !9)
!154 = !DILocalVariable(name: "k", scope: !118, file: !28, line: 242, type: !9)
!155 = distinct !DIAssignID()
!156 = !DILocation(line: 0, scope: !118)
!157 = distinct !DIAssignID()
!158 = distinct !DIAssignID()
!159 = !DILocation(line: 234, column: 5, scope: !118)
!160 = !DILocation(line: 235, column: 5, scope: !118, atomGroup: 1, atomRank: 1)
!161 = distinct !DIAssignID()
!162 = !DILocation(line: 238, column: 5, scope: !118)
!163 = !DILocation(line: 239, column: 5, scope: !118)
!164 = !DILocation(line: 240, column: 35, scope: !118)
!165 = !DILocation(line: 240, column: 45, scope: !118)
!166 = !DILocation(line: 240, column: 45, scope: !118, atomGroup: 3, atomRank: 2)
!167 = !DILocation(line: 245, column: 42, scope: !168)
!168 = distinct !DILexicalBlock(scope: !169, file: !28, line: 244, column: 30)
!169 = distinct !DILexicalBlock(scope: !118, file: !28, line: 244, column: 5)
!170 = !DILocation(line: 245, column: 17, scope: !168, atomGroup: 8, atomRank: 2)
!171 = !DILocation(line: 246, column: 14, scope: !168, atomGroup: 9, atomRank: 2)
!172 = !DILocation(line: 245, column: 17, scope: !168, atomGroup: 119, atomRank: 2)
!173 = !DILocation(line: 246, column: 14, scope: !168, atomGroup: 120, atomRank: 2)
!174 = !DILocation(line: 245, column: 17, scope: !168, atomGroup: 124, atomRank: 2)
!175 = !DILocation(line: 246, column: 14, scope: !168, atomGroup: 125, atomRank: 2)
!176 = !DILocation(line: 245, column: 17, scope: !168, atomGroup: 129, atomRank: 2)
!177 = !DILocation(line: 246, column: 14, scope: !168, atomGroup: 130, atomRank: 2)
!178 = !DILocation(line: 245, column: 17, scope: !168, atomGroup: 134, atomRank: 2)
!179 = !DILocation(line: 248, column: 15, scope: !180, atomGroup: 12, atomRank: 2)
!180 = distinct !DILexicalBlock(scope: !118, file: !28, line: 248, column: 9)
!181 = !DILocation(line: 248, column: 15, scope: !180, atomGroup: 12, atomRank: 1)
!182 = !DILocation(line: 249, column: 9, scope: !183)
!183 = distinct !DILexicalBlock(scope: !180, file: !28, line: 248, column: 21)
!184 = !DILocation(line: 250, column: 23, scope: !185, atomGroup: 117, atomRank: 1)
!185 = distinct !DILexicalBlock(scope: !183, file: !28, line: 250, column: 9)
!186 = !DILocation(line: 250, column: 9, scope: !183, atomGroup: 118, atomRank: 1)
!187 = !DILocation(line: 250, column: 23, scope: !185, atomGroup: 14, atomRank: 1)
!188 = !DILocation(line: 251, column: 102, scope: !189)
!189 = distinct !DILexicalBlock(scope: !185, file: !28, line: 250, column: 37)
!190 = !DILocation(line: 251, column: 96, scope: !189)
!191 = !DILocation(line: 251, column: 137, scope: !189)
!192 = !DILocation(line: 252, column: 31, scope: !189)
!193 = !DILocation(line: 252, column: 43, scope: !189)
!194 = !DILocation(line: 252, column: 49, scope: !189)
!195 = !DILocation(line: 252, column: 57, scope: !189)
!196 = !DILocation(line: 252, column: 117, scope: !189)
!197 = !DILocation(line: 252, column: 152, scope: !189)
!198 = !DILocation(line: 253, column: 31, scope: !189)
!199 = !DILocation(line: 253, column: 41, scope: !189)
!200 = !DILocation(line: 253, column: 47, scope: !189)
!201 = !DILocation(line: 251, column: 13, scope: !189)
!202 = !DILocation(line: 250, column: 33, scope: !185, atomGroup: 16, atomRank: 2)
!203 = !DILocation(line: 250, column: 9, scope: !183, atomGroup: 15, atomRank: 1)
!204 = distinct !{!204, !205, !206}
!205 = !DILocation(line: 250, column: 9, scope: !183)
!206 = !DILocation(line: 254, column: 9, scope: !183)
!207 = !DILocation(line: 256, column: 1, scope: !118)
!208 = !DILocation(line: 256, column: 1, scope: !118, atomGroup: 18, atomRank: 1)
!209 = !DISubprogram(name: "ClipPoly_ClipPlane", scope: !28, file: !28, line: 45, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!210 = !DISubroutineType(types: !211)
!211 = !{!9, !121, !129, !9}
!212 = !DISubprogram(name: "ClipPoly_ProjectCur", scope: !28, file: !28, line: 46, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!213 = !DISubroutineType(types: !214)
!214 = !{null, !215, !216, !121, !9}
!215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !142, size: 64)
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64)
!217 = distinct !DISubprogram(name: "EftSurf_QueueTri", scope: !28, file: !28, line: 170, type: !218, scopeLine: 171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !221, keyInstructions: true)
!218 = !DISubroutineType(cc: DW_CC_nocall, types: !219)
!219 = !{null, !220, !220, !220, !129, !129, !129, !129, !129, !129, !9, !9, !128, !129, !9}
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!221 = !{!222, !223, !224, !225, !226, !227, !228, !229, !230, !231, !232, !233, !234, !235, !236, !240, !241, !242, !243, !244, !251, !252, !254, !258, !261}
!222 = !DILocalVariable(name: "scr0", arg: 1, scope: !217, file: !28, line: 170, type: !220)
!223 = !DILocalVariable(name: "scr1", arg: 2, scope: !217, file: !28, line: 170, type: !220)
!224 = !DILocalVariable(name: "scr2", arg: 3, scope: !217, file: !28, line: 170, type: !220)
!225 = !DILocalVariable(name: "col0", arg: 4, scope: !217, file: !28, line: 170, type: !129)
!226 = !DILocalVariable(name: "col1", arg: 5, scope: !217, file: !28, line: 170, type: !129)
!227 = !DILocalVariable(name: "col2", arg: 6, scope: !217, file: !28, line: 170, type: !129)
!228 = !DILocalVariable(name: "st0", arg: 7, scope: !217, file: !28, line: 171, type: !129)
!229 = !DILocalVariable(name: "st1", arg: 8, scope: !217, file: !28, line: 171, type: !129)
!230 = !DILocalVariable(name: "st2", arg: 9, scope: !217, file: !28, line: 171, type: !129)
!231 = !DILocalVariable(name: "unused", arg: 10, scope: !217, file: !28, line: 171, type: !9)
!232 = !DILocalVariable(name: "z", arg: 11, scope: !217, file: !28, line: 171, type: !9)
!233 = !DILocalVariable(name: "tex", arg: 12, scope: !217, file: !28, line: 171, type: !128)
!234 = !DILocalVariable(name: "fog", arg: 13, scope: !217, file: !28, line: 171, type: !129)
!235 = !DILocalVariable(name: "count", arg: 14, scope: !217, file: !28, line: 171, type: !9)
!236 = !DILocalVariable(name: "col", scope: !217, file: !28, line: 172, type: !237)
!237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 768, elements: !238)
!238 = !{!239}
!239 = !DISubrange(count: 6)
!240 = !DILocalVariable(name: "pkt", scope: !217, file: !28, line: 173, type: !65)
!241 = !DILocalVariable(name: "layer", scope: !217, file: !28, line: 174, type: !9)
!242 = !DILocalVariable(name: "l", scope: !217, file: !28, line: 175, type: !9)
!243 = !DILocalVariable(name: "i", scope: !217, file: !28, line: 176, type: !9)
!244 = !DILocalVariable(name: "entry", scope: !217, file: !28, line: 177, type: !245)
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !246, size: 32)
!246 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !99, line: 30, baseType: !247)
!247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !99, line: 27, size: 64, elements: !248)
!248 = !{!249, !250}
!249 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !247, file: !99, line: 28, baseType: !97, size: 32)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !247, file: !99, line: 29, baseType: !97, size: 32, offset: 32)
!251 = !DILocalVariable(name: "abe", scope: !217, file: !28, line: 178, type: !33)
!252 = !DILocalVariable(name: "portDepth", scope: !217, file: !28, line: 180, type: !253)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 384, elements: !61)
!254 = !DILocalVariable(name: "j", scope: !255, file: !28, line: 183, type: !11)
!255 = distinct !DILexicalBlock(scope: !256, file: !28, line: 182, column: 63)
!256 = distinct !DILexicalBlock(scope: !257, file: !28, line: 182, column: 9)
!257 = distinct !DILexicalBlock(scope: !217, file: !28, line: 181, column: 5)
!258 = !DILocalVariable(name: "c", scope: !259, file: !28, line: 206, type: !15)
!259 = distinct !DILexicalBlock(scope: !260, file: !28, line: 205, column: 33)
!260 = distinct !DILexicalBlock(scope: !217, file: !28, line: 205, column: 5)
!261 = !DILocalVariable(name: "prim", scope: !259, file: !28, line: 207, type: !33)
!262 = distinct !DIAssignID()
!263 = !DILocation(line: 0, scope: !217)
!264 = distinct !DIAssignID()
!265 = !DILocation(line: 172, column: 5, scope: !217)
!266 = !DILocation(line: 180, column: 5, scope: !217)
!267 = !DILocation(line: 182, column: 9, scope: !256)
!268 = !DILocation(line: 182, column: 28, scope: !256)
!269 = !DILocation(line: 182, column: 26, scope: !256, atomGroup: 2, atomRank: 2)
!270 = !DILocation(line: 182, column: 26, scope: !256, atomGroup: 2, atomRank: 1)
!271 = !DILocation(line: 184, column: 20, scope: !255, atomGroup: 3, atomRank: 1)
!272 = distinct !DIAssignID()
!273 = !DILocation(line: 184, column: 26, scope: !255)
!274 = !DILocation(line: 184, column: 39, scope: !255, atomGroup: 4, atomRank: 1)
!275 = distinct !DIAssignID()
!276 = !DILocation(line: 184, column: 45, scope: !255)
!277 = !DILocation(line: 184, column: 58, scope: !255, atomGroup: 5, atomRank: 1)
!278 = distinct !DIAssignID()
!279 = !DILocation(line: 0, scope: !255)
!280 = !DILocation(line: 185, column: 40, scope: !281)
!281 = distinct !DILexicalBlock(scope: !282, file: !28, line: 185, column: 27)
!282 = distinct !DILexicalBlock(scope: !283, file: !28, line: 185, column: 23)
!283 = distinct !DILexicalBlock(scope: !255, file: !28, line: 185, column: 7)
!284 = !DILocation(line: 185, column: 41, scope: !281, atomGroup: 9, atomRank: 2)
!285 = !DILocation(line: 185, column: 41, scope: !281, atomGroup: 9, atomRank: 1)
!286 = !DILocation(line: 185, column: 85, scope: !287, atomGroup: 11, atomRank: 2)
!287 = distinct !DILexicalBlock(scope: !281, file: !28, line: 185, column: 71)
!288 = !DILocation(line: 185, column: 85, scope: !287, atomGroup: 11, atomRank: 1)
!289 = !DILocation(line: 185, scope: !281, atomGroup: 10, atomRank: 1)
!290 = !DILocation(line: 185, column: 41, scope: !281, atomGroup: 101, atomRank: 2)
!291 = !DILocation(line: 185, column: 41, scope: !281, atomGroup: 101, atomRank: 1)
!292 = !DILocation(line: 185, column: 85, scope: !287, atomGroup: 102, atomRank: 2)
!293 = !DILocation(line: 185, column: 85, scope: !287, atomGroup: 102, atomRank: 1)
!294 = !DILocation(line: 185, scope: !281, atomGroup: 103, atomRank: 1)
!295 = !DILocation(line: 185, column: 41, scope: !281, atomGroup: 108, atomRank: 2)
!296 = !DILocation(line: 185, column: 41, scope: !281, atomGroup: 108, atomRank: 1)
!297 = !DILocation(line: 185, column: 85, scope: !287, atomGroup: 109, atomRank: 2)
!298 = !DILocation(line: 185, column: 85, scope: !287, atomGroup: 109, atomRank: 1)
!299 = !DILocation(line: 185, scope: !281, atomGroup: 110, atomRank: 1)
!300 = !DILocation(line: 189, column: 15, scope: !301)
!301 = distinct !DILexicalBlock(scope: !217, file: !28, line: 189, column: 9)
!302 = !DILocation(line: 189, column: 17, scope: !301, atomGroup: 18, atomRank: 2)
!303 = !DILocation(line: 189, column: 27, scope: !301, atomGroup: 18, atomRank: 1)
!304 = !DILocation(line: 189, column: 36, scope: !301)
!305 = !DILocation(line: 189, column: 38, scope: !301, atomGroup: 19, atomRank: 2)
!306 = !DILocation(line: 189, column: 48, scope: !301, atomGroup: 19, atomRank: 1)
!307 = !DILocation(line: 189, column: 57, scope: !301)
!308 = !DILocation(line: 189, column: 59, scope: !301, atomGroup: 20, atomRank: 2)
!309 = !DILocation(line: 189, column: 48, scope: !301, atomGroup: 20, atomRank: 1)
!310 = !DILocation(line: 192, column: 16, scope: !311)
!311 = distinct !DILexicalBlock(scope: !217, file: !28, line: 192, column: 9)
!312 = !DILocation(line: 192, column: 18, scope: !311, atomGroup: 22, atomRank: 2)
!313 = !DILocation(line: 192, column: 35, scope: !311, atomGroup: 22, atomRank: 1)
!314 = !DILocation(line: 192, column: 45, scope: !311)
!315 = !DILocation(line: 192, column: 47, scope: !311, atomGroup: 23, atomRank: 2)
!316 = !DILocation(line: 192, column: 64, scope: !311, atomGroup: 23, atomRank: 1)
!317 = !DILocation(line: 192, column: 74, scope: !311)
!318 = !DILocation(line: 192, column: 76, scope: !311, atomGroup: 24, atomRank: 2)
!319 = !DILocation(line: 192, column: 64, scope: !311, atomGroup: 24, atomRank: 1)
!320 = !DILocation(line: 194, column: 5, scope: !321)
!321 = distinct !DILexicalBlock(scope: !311, file: !28, line: 192, column: 94)
!322 = !DILocation(line: 195, column: 5, scope: !217)
!323 = !DILocation(line: 196, column: 16, scope: !217)
!324 = !DILocation(line: 196, column: 5, scope: !217)
!325 = !DILocation(line: 197, column: 16, scope: !217)
!326 = !DILocation(line: 197, column: 5, scope: !217)
!327 = !DILocation(line: 198, column: 16, scope: !217)
!328 = !DILocation(line: 198, column: 5, scope: !217)
!329 = !DILocation(line: 199, column: 16, scope: !217)
!330 = !DILocation(line: 199, column: 5, scope: !217)
!331 = !DILocation(line: 200, column: 16, scope: !217)
!332 = !DILocation(line: 200, column: 5, scope: !217)
!333 = !DILocation(line: 201, column: 24, scope: !217)
!334 = !DILocation(line: 201, column: 12, scope: !217)
!335 = !DILocation(line: 201, column: 14, scope: !217)
!336 = !DILocation(line: 201, column: 14, scope: !217, atomGroup: 26, atomRank: 2)
!337 = !DILocation(line: 201, column: 14, scope: !217, atomGroup: 26, atomRank: 1)
!338 = distinct !DIAssignID()
!339 = !DILocation(line: 202, column: 24, scope: !217)
!340 = !DILocation(line: 202, column: 12, scope: !217)
!341 = !DILocation(line: 202, column: 14, scope: !217)
!342 = !DILocation(line: 202, column: 14, scope: !217, atomGroup: 27, atomRank: 2)
!343 = !DILocation(line: 202, column: 14, scope: !217, atomGroup: 27, atomRank: 1)
!344 = distinct !DIAssignID()
!345 = !DILocation(line: 203, column: 24, scope: !217)
!346 = !DILocation(line: 203, column: 12, scope: !217)
!347 = !DILocation(line: 203, column: 14, scope: !217)
!348 = !DILocation(line: 203, column: 14, scope: !217, atomGroup: 28, atomRank: 2)
!349 = !DILocation(line: 203, column: 14, scope: !217, atomGroup: 28, atomRank: 1)
!350 = distinct !DIAssignID()
!351 = !DILocation(line: 205, column: 19, scope: !260, atomGroup: 99, atomRank: 1)
!352 = !DILocation(line: 205, column: 5, scope: !217, atomGroup: 100, atomRank: 1)
!353 = !DILocation(line: 205, column: 19, scope: !260, atomGroup: 31, atomRank: 1)
!354 = !DILocation(line: 206, column: 36, scope: !259, atomGroup: 33, atomRank: 3)
!355 = !DILocation(line: 206, column: 35, scope: !259, atomGroup: 33, atomRank: 2)
!356 = !DILocation(line: 0, scope: !259)
!357 = !DILocation(line: 209, column: 24, scope: !358, atomGroup: 34, atomRank: 1)
!358 = distinct !DILexicalBlock(scope: !259, file: !28, line: 209, column: 13)
!359 = !DILocation(line: 209, column: 27, scope: !358)
!360 = !DILocation(line: 209, column: 27, scope: !358, atomGroup: 35, atomRank: 2)
!361 = !DILocation(line: 209, column: 24, scope: !358, atomGroup: 35, atomRank: 1)
!362 = !DILocation(line: 212, column: 44, scope: !259, atomGroup: 37, atomRank: 2)
!363 = !DILocation(line: 213, column: 46, scope: !259, atomGroup: 38, atomRank: 2)
!364 = !DILocation(line: 213, column: 16, scope: !259, atomGroup: 38, atomRank: 1)
!365 = !DILocation(line: 214, column: 78, scope: !259)
!366 = !DILocation(line: 214, column: 83, scope: !259, atomGroup: 41, atomRank: 1)
!367 = !DILocation(line: 214, column: 102, scope: !259, atomGroup: 42, atomRank: 1)
!368 = !DILocation(line: 214, column: 123, scope: !259)
!369 = !DILocation(line: 214, column: 128, scope: !259, atomGroup: 43, atomRank: 1)
!370 = !DILocation(line: 214, column: 149, scope: !259)
!371 = !DILocation(line: 214, column: 154, scope: !259, atomGroup: 44, atomRank: 1)
!372 = !DILocation(line: 214, column: 175, scope: !259)
!373 = !DILocation(line: 214, column: 185, scope: !259, atomGroup: 45, atomRank: 1)
!374 = !DILocation(line: 214, column: 207, scope: !259)
!375 = !DILocation(line: 214, column: 224, scope: !259, atomGroup: 46, atomRank: 1)
!376 = !DILocation(line: 214, column: 249, scope: !259)
!377 = !DILocation(line: 214, column: 254, scope: !259, atomGroup: 47, atomRank: 1)
!378 = !DILocation(line: 214, column: 266, scope: !259)
!379 = !DILocation(line: 214, column: 270, scope: !259, atomGroup: 48, atomRank: 1)
!380 = !DILocation(line: 214, column: 298, scope: !259, atomGroup: 49, atomRank: 3)
!381 = !DILocation(line: 214, column: 291, scope: !259, atomGroup: 49, atomRank: 2)
!382 = !DILocation(line: 214, column: 282, scope: !259)
!383 = !DILocation(line: 214, column: 289, scope: !259, atomGroup: 49, atomRank: 1)
!384 = !DILocation(line: 214, column: 324, scope: !259)
!385 = !DILocation(line: 214, column: 324, scope: !259, atomGroup: 50, atomRank: 3)
!386 = !DILocation(line: 214, column: 317, scope: !259, atomGroup: 50, atomRank: 2)
!387 = !DILocation(line: 214, column: 313, scope: !259)
!388 = !DILocation(line: 214, column: 315, scope: !259, atomGroup: 50, atomRank: 1)
!389 = !DILocation(line: 214, column: 350, scope: !259)
!390 = !DILocation(line: 214, column: 350, scope: !259, atomGroup: 51, atomRank: 3)
!391 = !DILocation(line: 214, column: 343, scope: !259, atomGroup: 51, atomRank: 2)
!392 = !DILocation(line: 214, column: 339, scope: !259)
!393 = !DILocation(line: 214, column: 341, scope: !259, atomGroup: 51, atomRank: 1)
!394 = !DILocation(line: 214, column: 376, scope: !259)
!395 = !DILocation(line: 214, column: 376, scope: !259, atomGroup: 52, atomRank: 3)
!396 = !DILocation(line: 214, column: 369, scope: !259, atomGroup: 52, atomRank: 2)
!397 = !DILocation(line: 214, column: 365, scope: !259)
!398 = !DILocation(line: 214, column: 367, scope: !259, atomGroup: 52, atomRank: 1)
!399 = !DILocation(line: 214, column: 395, scope: !259, atomGroup: 53, atomRank: 2)
!400 = !DILocation(line: 214, column: 391, scope: !259)
!401 = !DILocation(line: 214, column: 393, scope: !259, atomGroup: 53, atomRank: 1)
!402 = !DILocation(line: 214, column: 444, scope: !259)
!403 = !DILocation(line: 214, column: 451, scope: !259, atomGroup: 54, atomRank: 3)
!404 = !DILocation(line: 214, column: 444, scope: !259, atomGroup: 54, atomRank: 2)
!405 = !DILocation(line: 214, column: 428, scope: !259)
!406 = !DILocation(line: 214, column: 442, scope: !259, atomGroup: 54, atomRank: 1)
!407 = !DILocation(line: 214, column: 477, scope: !259)
!408 = !DILocation(line: 214, column: 477, scope: !259, atomGroup: 55, atomRank: 3)
!409 = !DILocation(line: 214, column: 470, scope: !259, atomGroup: 55, atomRank: 2)
!410 = !DILocation(line: 214, column: 466, scope: !259)
!411 = !DILocation(line: 214, column: 468, scope: !259, atomGroup: 55, atomRank: 1)
!412 = !DILocation(line: 214, column: 503, scope: !259)
!413 = !DILocation(line: 214, column: 503, scope: !259, atomGroup: 56, atomRank: 3)
!414 = !DILocation(line: 214, column: 496, scope: !259, atomGroup: 56, atomRank: 2)
!415 = !DILocation(line: 214, column: 492, scope: !259)
!416 = !DILocation(line: 214, column: 494, scope: !259, atomGroup: 56, atomRank: 1)
!417 = !DILocation(line: 214, column: 529, scope: !259)
!418 = !DILocation(line: 214, column: 529, scope: !259, atomGroup: 57, atomRank: 3)
!419 = !DILocation(line: 214, column: 522, scope: !259, atomGroup: 57, atomRank: 2)
!420 = !DILocation(line: 214, column: 518, scope: !259)
!421 = !DILocation(line: 214, column: 520, scope: !259, atomGroup: 57, atomRank: 1)
!422 = !DILocation(line: 214, column: 548, scope: !259, atomGroup: 58, atomRank: 2)
!423 = !DILocation(line: 214, column: 544, scope: !259)
!424 = !DILocation(line: 214, column: 546, scope: !259, atomGroup: 58, atomRank: 1)
!425 = !DILocation(line: 214, column: 597, scope: !259)
!426 = !DILocation(line: 214, column: 604, scope: !259, atomGroup: 59, atomRank: 3)
!427 = !DILocation(line: 214, column: 597, scope: !259, atomGroup: 59, atomRank: 2)
!428 = !DILocation(line: 214, column: 581, scope: !259)
!429 = !DILocation(line: 214, column: 595, scope: !259, atomGroup: 59, atomRank: 1)
!430 = !DILocation(line: 214, column: 630, scope: !259)
!431 = !DILocation(line: 214, column: 630, scope: !259, atomGroup: 60, atomRank: 3)
!432 = !DILocation(line: 214, column: 623, scope: !259, atomGroup: 60, atomRank: 2)
!433 = !DILocation(line: 214, column: 619, scope: !259)
!434 = !DILocation(line: 214, column: 621, scope: !259, atomGroup: 60, atomRank: 1)
!435 = !DILocation(line: 214, column: 656, scope: !259)
!436 = !DILocation(line: 214, column: 656, scope: !259, atomGroup: 61, atomRank: 3)
!437 = !DILocation(line: 214, column: 649, scope: !259, atomGroup: 61, atomRank: 2)
!438 = !DILocation(line: 214, column: 645, scope: !259)
!439 = !DILocation(line: 214, column: 647, scope: !259, atomGroup: 61, atomRank: 1)
!440 = !DILocation(line: 214, column: 682, scope: !259)
!441 = !DILocation(line: 214, column: 682, scope: !259, atomGroup: 62, atomRank: 3)
!442 = !DILocation(line: 214, column: 675, scope: !259, atomGroup: 62, atomRank: 2)
!443 = !DILocation(line: 214, column: 671, scope: !259)
!444 = !DILocation(line: 214, column: 673, scope: !259, atomGroup: 62, atomRank: 1)
!445 = !DILocation(line: 216, column: 28, scope: !259, atomGroup: 64, atomRank: 2)
!446 = !DILocation(line: 216, column: 19, scope: !259)
!447 = !DILocation(line: 216, column: 21, scope: !259, atomGroup: 64, atomRank: 1)
!448 = !DILocation(line: 217, column: 21, scope: !449, atomGroup: 65, atomRank: 2)
!449 = distinct !DILexicalBlock(scope: !259, file: !28, line: 217, column: 13)
!450 = !DILocation(line: 217, column: 13, scope: !449, atomGroup: 65, atomRank: 1)
!451 = !DILocation(line: 220, column: 21, scope: !259)
!452 = !DILocation(line: 220, column: 21, scope: !259, atomGroup: 67, atomRank: 2)
!453 = !DILocation(line: 220, column: 14, scope: !259)
!454 = !DILocation(line: 220, column: 19, scope: !259, atomGroup: 67, atomRank: 1)
!455 = !DILocation(line: 221, column: 25, scope: !259, atomGroup: 68, atomRank: 2)
!456 = !DILocation(line: 221, column: 21, scope: !259)
!457 = !DILocation(line: 221, column: 23, scope: !259, atomGroup: 68, atomRank: 1)
!458 = !DILocation(line: 221, column: 74, scope: !259, atomGroup: 69, atomRank: 2)
!459 = !DILocation(line: 221, column: 70, scope: !259)
!460 = !DILocation(line: 221, column: 72, scope: !259, atomGroup: 69, atomRank: 1)
!461 = !DILocation(line: 221, column: 123, scope: !259, atomGroup: 70, atomRank: 2)
!462 = !DILocation(line: 221, column: 119, scope: !259)
!463 = !DILocation(line: 221, column: 121, scope: !259, atomGroup: 70, atomRank: 1)
!464 = !DILocation(line: 221, column: 172, scope: !259, atomGroup: 71, atomRank: 2)
!465 = !DILocation(line: 221, column: 168, scope: !259)
!466 = !DILocation(line: 221, column: 170, scope: !259, atomGroup: 71, atomRank: 1)
!467 = !DILocation(line: 221, column: 221, scope: !259, atomGroup: 72, atomRank: 2)
!468 = !DILocation(line: 221, column: 217, scope: !259)
!469 = !DILocation(line: 221, column: 219, scope: !259, atomGroup: 72, atomRank: 1)
!470 = !DILocation(line: 221, column: 270, scope: !259, atomGroup: 73, atomRank: 2)
!471 = !DILocation(line: 221, column: 266, scope: !259)
!472 = !DILocation(line: 221, column: 268, scope: !259, atomGroup: 73, atomRank: 1)
!473 = !DILocation(line: 221, column: 324, scope: !259)
!474 = !DILocation(line: 221, column: 315, scope: !259)
!475 = !DILocation(line: 221, column: 322, scope: !259)
!476 = !DILocation(line: 221, column: 322, scope: !259, atomGroup: 74, atomRank: 2)
!477 = !DILocation(line: 221, column: 322, scope: !259, atomGroup: 74, atomRank: 1)
!478 = !DILocation(line: 221, column: 379, scope: !259)
!479 = !DILocation(line: 221, column: 377, scope: !259)
!480 = !DILocation(line: 221, column: 377, scope: !259, atomGroup: 75, atomRank: 2)
!481 = !DILocation(line: 221, column: 377, scope: !259, atomGroup: 75, atomRank: 1)
!482 = !DILocation(line: 221, column: 434, scope: !259)
!483 = !DILocation(line: 221, column: 432, scope: !259)
!484 = !DILocation(line: 221, column: 432, scope: !259, atomGroup: 76, atomRank: 2)
!485 = !DILocation(line: 221, column: 487, scope: !259, atomGroup: 77, atomRank: 2)
!486 = !DILocation(line: 221, column: 487, scope: !259, atomGroup: 77, atomRank: 1)
!487 = !DILocation(line: 221, column: 516, scope: !259)
!488 = !DILocation(line: 221, column: 507, scope: !259)
!489 = !DILocation(line: 221, column: 514, scope: !259)
!490 = !DILocation(line: 221, column: 514, scope: !259, atomGroup: 78, atomRank: 2)
!491 = !DILocation(line: 221, column: 514, scope: !259, atomGroup: 78, atomRank: 1)
!492 = !DILocation(line: 221, column: 571, scope: !259)
!493 = !DILocation(line: 221, column: 569, scope: !259)
!494 = !DILocation(line: 221, column: 569, scope: !259, atomGroup: 79, atomRank: 2)
!495 = !DILocation(line: 221, column: 569, scope: !259, atomGroup: 79, atomRank: 1)
!496 = !DILocation(line: 221, column: 626, scope: !259)
!497 = !DILocation(line: 221, column: 624, scope: !259)
!498 = !DILocation(line: 221, column: 624, scope: !259, atomGroup: 80, atomRank: 2)
!499 = !DILocation(line: 221, column: 679, scope: !259, atomGroup: 81, atomRank: 2)
!500 = !DILocation(line: 221, column: 679, scope: !259, atomGroup: 81, atomRank: 1)
!501 = !DILocation(line: 221, column: 708, scope: !259)
!502 = !DILocation(line: 221, column: 699, scope: !259)
!503 = !DILocation(line: 221, column: 706, scope: !259)
!504 = !DILocation(line: 221, column: 706, scope: !259, atomGroup: 82, atomRank: 2)
!505 = !DILocation(line: 221, column: 706, scope: !259, atomGroup: 82, atomRank: 1)
!506 = !DILocation(line: 221, column: 763, scope: !259)
!507 = !DILocation(line: 221, column: 761, scope: !259)
!508 = !DILocation(line: 221, column: 761, scope: !259, atomGroup: 83, atomRank: 2)
!509 = !DILocation(line: 221, column: 761, scope: !259, atomGroup: 83, atomRank: 1)
!510 = !DILocation(line: 221, column: 818, scope: !259)
!511 = !DILocation(line: 221, column: 816, scope: !259)
!512 = !DILocation(line: 221, column: 816, scope: !259, atomGroup: 84, atomRank: 2)
!513 = !DILocation(line: 221, column: 871, scope: !259, atomGroup: 85, atomRank: 2)
!514 = !DILocation(line: 221, column: 871, scope: !259, atomGroup: 85, atomRank: 1)
!515 = !DILocation(line: 222, scope: !516)
!516 = distinct !DILexicalBlock(scope: !259, file: !28, line: 222, column: 13)
!517 = !DILocation(line: 222, column: 17, scope: !516, atomGroup: 86, atomRank: 1)
!518 = !DILocation(line: 222, column: 68, scope: !519, atomGroup: 88, atomRank: 1)
!519 = distinct !DILexicalBlock(scope: !516, file: !28, line: 222, column: 64)
!520 = !DILocation(line: 222, column: 92, scope: !521)
!521 = distinct !DILexicalBlock(scope: !519, file: !28, line: 222, column: 79)
!522 = !DILocation(line: 222, column: 114, scope: !521)
!523 = !DILocation(line: 222, column: 134, scope: !524)
!524 = distinct !DILexicalBlock(scope: !519, file: !28, line: 222, column: 121)
!525 = !DILocation(line: 222, scope: !516, atomGroup: 87, atomRank: 2)
!526 = !DILocation(line: 222, column: 163, scope: !259)
!527 = !DILocation(line: 222, column: 169, scope: !259)
!528 = !DILocation(line: 222, column: 174, scope: !259, atomGroup: 91, atomRank: 1)
!529 = !DILocation(line: 222, column: 223, scope: !259, atomGroup: 92, atomRank: 1)
!530 = !DILocation(line: 223, column: 14, scope: !259, atomGroup: 93, atomRank: 2)
!531 = !DILocation(line: 224, column: 5, scope: !260)
!532 = !DILocation(line: 205, column: 29, scope: !260, atomGroup: 94, atomRank: 2)
!533 = !DILocation(line: 205, column: 5, scope: !217, atomGroup: 32, atomRank: 1)
!534 = distinct !{!534, !535, !536}
!535 = !DILocation(line: 205, column: 5, scope: !217)
!536 = !DILocation(line: 224, column: 5, scope: !217)
!537 = !DILocation(line: 225, column: 1, scope: !217)
!538 = !DILocation(line: 225, column: 1, scope: !217, atomGroup: 96, atomRank: 1)
!539 = distinct !DISubprogram(name: "EftSurf_SetColorA", scope: !28, file: !28, line: 259, type: !540, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !546, keyInstructions: true)
!540 = !DISubroutineType(types: !541)
!541 = !{null, !542}
!542 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVec16", file: !28, line: 40, baseType: !543)
!543 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVec16", file: !28, line: 38, size: 128, align: 128, elements: !544)
!544 = !{!545}
!545 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !543, file: !28, line: 39, baseType: !151, size: 128)
!546 = !{!547}
!547 = !DILocalVariable(name: "v", arg: 1, scope: !539, file: !28, line: 259, type: !542)
!548 = !DILocation(line: 0, scope: !539)
!549 = !DILocation(line: 260, column: 16, scope: !539)
!550 = !DILocation(line: 260, column: 26, scope: !539)
!551 = !DILocation(line: 260, column: 15, scope: !539)
!552 = !DILocation(line: 260, column: 5, scope: !539)
!553 = !DILocation(line: 261, column: 1, scope: !539, atomGroup: 1, atomRank: 1)
!554 = !DISubprogram(name: "Vec4_Copy", scope: !28, file: !28, line: 30, type: !555, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!555 = !DISubroutineType(types: !556)
!556 = !{null, !129, !129}
!557 = distinct !DISubprogram(name: "EftSurf_SetColorB", scope: !28, file: !28, line: 264, type: !540, scopeLine: 264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !558, keyInstructions: true)
!558 = !{!559}
!559 = !DILocalVariable(name: "v", arg: 1, scope: !557, file: !28, line: 264, type: !542)
!560 = !DILocation(line: 0, scope: !557)
!561 = !DILocation(line: 265, column: 16, scope: !557)
!562 = !DILocation(line: 265, column: 26, scope: !557)
!563 = !DILocation(line: 265, column: 15, scope: !557)
!564 = !DILocation(line: 265, column: 5, scope: !557)
!565 = !DILocation(line: 266, column: 1, scope: !557, atomGroup: 1, atomRank: 1)
!566 = distinct !DISubprogram(name: "EftSurf_SetLightDir", scope: !28, file: !28, line: 269, type: !540, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !567, keyInstructions: true)
!567 = !{!568}
!568 = !DILocalVariable(name: "v", arg: 1, scope: !566, file: !28, line: 269, type: !542)
!569 = !DILocation(line: 0, scope: !566)
!570 = !DILocation(line: 270, column: 16, scope: !566)
!571 = !DILocation(line: 270, column: 26, scope: !566)
!572 = !DILocation(line: 270, column: 15, scope: !566)
!573 = !DILocation(line: 270, column: 5, scope: !566)
!574 = !DILocation(line: 271, column: 1, scope: !566, atomGroup: 1, atomRank: 1)
!575 = distinct !DISubprogram(name: "EftSurf_SetAnimFrames", scope: !28, file: !28, line: 274, type: !576, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !578, keyInstructions: true)
!576 = !DISubroutineType(types: !577)
!577 = !{null, !25}
!578 = !{!579}
!579 = !DILocalVariable(name: "v", arg: 1, scope: !575, file: !28, line: 274, type: !25)
!580 = !DILocation(line: 0, scope: !575)
!581 = !DILocation(line: 275, column: 28, scope: !575, atomGroup: 1, atomRank: 2)
!582 = !DILocation(line: 275, column: 5, scope: !575)
!583 = !DILocation(line: 275, column: 15, scope: !575)
!584 = !DILocation(line: 275, column: 26, scope: !575, atomGroup: 1, atomRank: 1)
!585 = !DILocation(line: 276, column: 1, scope: !575, atomGroup: 2, atomRank: 1)
!586 = distinct !DISubprogram(name: "EftSurf_SetParam30", scope: !28, file: !28, line: 279, type: !576, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !587, keyInstructions: true)
!587 = !{!588}
!588 = !DILocalVariable(name: "v", arg: 1, scope: !586, file: !28, line: 279, type: !25)
!589 = !DILocation(line: 0, scope: !586)
!590 = !DILocation(line: 280, column: 5, scope: !586)
!591 = !DILocation(line: 280, column: 15, scope: !586)
!592 = !DILocation(line: 280, column: 23, scope: !586, atomGroup: 1, atomRank: 1)
!593 = !DILocation(line: 281, column: 1, scope: !586, atomGroup: 2, atomRank: 1)
!594 = distinct !DISubprogram(name: "EftSurf_GetParam", scope: !28, file: !28, line: 284, type: !595, scopeLine: 284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!595 = !DISubroutineType(types: !596)
!596 = !{!129}
!597 = !DILocation(line: 285, column: 9, scope: !598)
!598 = distinct !DILexicalBlock(scope: !594, file: !28, line: 285, column: 9)
!599 = !DILocation(line: 285, column: 18, scope: !598, atomGroup: 1, atomRank: 2)
!600 = !DILocation(line: 285, column: 18, scope: !598, atomGroup: 1, atomRank: 1)
!601 = !DILocation(line: 289, column: 1, scope: !594, atomGroup: 4, atomRank: 1)
!602 = distinct !DISubprogram(name: "EftSurf_DrawTriOt", scope: !28, file: !28, line: 316, type: !119, scopeLine: 316, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !603, keyInstructions: true)
!603 = !{!604, !605, !606, !607, !608, !609, !611}
!604 = !DILocalVariable(name: "tri", arg: 1, scope: !602, file: !28, line: 316, type: !121)
!605 = !DILocalVariable(name: "unused", arg: 2, scope: !602, file: !28, line: 316, type: !9)
!606 = !DILocalVariable(name: "tex", arg: 3, scope: !602, file: !28, line: 316, type: !128)
!607 = !DILocalVariable(name: "fog", arg: 4, scope: !602, file: !28, line: 316, type: !129)
!608 = !DILocalVariable(name: "zBias", arg: 5, scope: !602, file: !28, line: 316, type: !9)
!609 = !DILocalVariable(name: "scr", scope: !602, file: !28, line: 317, type: !610)
!610 = !DICompositeType(tag: DW_TAG_array_type, baseType: !142, size: 384, align: 128, elements: !61)
!611 = !DILocalVariable(name: "st", scope: !602, file: !28, line: 318, type: !612)
!612 = !DICompositeType(tag: DW_TAG_array_type, baseType: !150, size: 384, align: 128, elements: !61)
!613 = distinct !DIAssignID()
!614 = !DILocation(line: 0, scope: !602)
!615 = distinct !DIAssignID()
!616 = !DILocation(line: 317, column: 5, scope: !602)
!617 = !DILocation(line: 318, column: 5, scope: !602)
!618 = !DILocation(line: 320, column: 5, scope: !602)
!619 = !DILocalVariable(name: "xyz", arg: 1, scope: !620, file: !28, line: 293, type: !623)
!620 = distinct !DISubprogram(name: "EftSurf_IsOffScreen", scope: !28, file: !28, line: 293, type: !621, scopeLine: 293, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !624, keyInstructions: true)
!621 = !DISubroutineType(types: !622)
!622 = !{!9, !623}
!623 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!624 = !{!619, !625, !626, !627, !628, !629}
!625 = !DILocalVariable(name: "xMin", scope: !620, file: !28, line: 294, type: !9)
!626 = !DILocalVariable(name: "xMax", scope: !620, file: !28, line: 295, type: !9)
!627 = !DILocalVariable(name: "yMax", scope: !620, file: !28, line: 296, type: !9)
!628 = !DILocalVariable(name: "yMin", scope: !620, file: !28, line: 297, type: !9)
!629 = !DILocalVariable(name: "ret", scope: !620, file: !28, line: 298, type: !9)
!630 = !DILocation(line: 0, scope: !620, inlinedAt: !631)
!631 = distinct !DILocation(line: 321, column: 9, scope: !632)
!632 = distinct !DILexicalBlock(scope: !602, file: !28, line: 321, column: 9)
!633 = !DILocation(line: 300, column: 10, scope: !634, inlinedAt: !631)
!634 = distinct !DILexicalBlock(scope: !620, file: !28, line: 300, column: 9)
!635 = !DILocation(line: 300, column: 10, scope: !634, inlinedAt: !631, atomGroup: 5, atomRank: 2)
!636 = !DILocation(line: 300, column: 9, scope: !634, inlinedAt: !631, atomGroup: 5, atomRank: 1)
!637 = !DILocation(line: 301, column: 14, scope: !638, inlinedAt: !631)
!638 = distinct !DILexicalBlock(scope: !639, file: !28, line: 301, column: 13)
!639 = distinct !DILexicalBlock(scope: !634, file: !28, line: 300, column: 35)
!640 = !DILocation(line: 301, column: 14, scope: !638, inlinedAt: !631, atomGroup: 6, atomRank: 2)
!641 = !DILocation(line: 308, column: 9, scope: !642, inlinedAt: !631)
!642 = distinct !DILexicalBlock(scope: !620, file: !28, line: 308, column: 9)
!643 = !DILocation(line: 308, column: 16, scope: !642, inlinedAt: !631, atomGroup: 10, atomRank: 2)
!644 = !DILocation(line: 308, column: 20, scope: !642, inlinedAt: !631, atomGroup: 10, atomRank: 1)
!645 = !DILocation(line: 308, column: 23, scope: !642, inlinedAt: !631)
!646 = !DILocation(line: 308, column: 30, scope: !642, inlinedAt: !631, atomGroup: 11, atomRank: 2)
!647 = !DILocation(line: 308, column: 42, scope: !642, inlinedAt: !631, atomGroup: 11, atomRank: 1)
!648 = !DILocation(line: 308, column: 67, scope: !642, inlinedAt: !631)
!649 = !DILocation(line: 308, column: 86, scope: !642, inlinedAt: !631, atomGroup: 13, atomRank: 1)
!650 = !DILocation(line: 321, column: 37, scope: !632, atomGroup: 1, atomRank: 1)
!651 = !DILocation(line: 321, column: 60, scope: !632)
!652 = !DILocation(line: 0, scope: !620, inlinedAt: !653)
!653 = distinct !DILocation(line: 321, column: 40, scope: !632)
!654 = !DILocation(line: 300, column: 10, scope: !634, inlinedAt: !653)
!655 = !DILocation(line: 300, column: 10, scope: !634, inlinedAt: !653, atomGroup: 5, atomRank: 2)
!656 = !DILocation(line: 300, column: 9, scope: !634, inlinedAt: !653, atomGroup: 5, atomRank: 1)
!657 = !DILocation(line: 301, column: 14, scope: !638, inlinedAt: !653)
!658 = !DILocation(line: 301, column: 14, scope: !638, inlinedAt: !653, atomGroup: 6, atomRank: 2)
!659 = !DILocation(line: 308, column: 9, scope: !642, inlinedAt: !653)
!660 = !DILocation(line: 308, column: 16, scope: !642, inlinedAt: !653, atomGroup: 10, atomRank: 2)
!661 = !DILocation(line: 308, column: 20, scope: !642, inlinedAt: !653, atomGroup: 10, atomRank: 1)
!662 = !DILocation(line: 308, column: 23, scope: !642, inlinedAt: !653)
!663 = !DILocation(line: 308, column: 30, scope: !642, inlinedAt: !653, atomGroup: 11, atomRank: 2)
!664 = !DILocation(line: 308, column: 42, scope: !642, inlinedAt: !653, atomGroup: 11, atomRank: 1)
!665 = !DILocation(line: 308, column: 67, scope: !642, inlinedAt: !653)
!666 = !DILocation(line: 308, column: 86, scope: !642, inlinedAt: !653, atomGroup: 13, atomRank: 1)
!667 = !DILocation(line: 321, column: 68, scope: !632, atomGroup: 2, atomRank: 1)
!668 = !DILocation(line: 321, column: 91, scope: !632)
!669 = !DILocation(line: 0, scope: !620, inlinedAt: !670)
!670 = distinct !DILocation(line: 321, column: 71, scope: !632)
!671 = !DILocation(line: 300, column: 10, scope: !634, inlinedAt: !670)
!672 = !DILocation(line: 300, column: 10, scope: !634, inlinedAt: !670, atomGroup: 5, atomRank: 2)
!673 = !DILocation(line: 300, column: 9, scope: !634, inlinedAt: !670, atomGroup: 5, atomRank: 1)
!674 = !DILocation(line: 301, column: 14, scope: !638, inlinedAt: !670)
!675 = !DILocation(line: 301, column: 14, scope: !638, inlinedAt: !670, atomGroup: 6, atomRank: 2)
!676 = !DILocation(line: 308, column: 9, scope: !642, inlinedAt: !670)
!677 = !DILocation(line: 308, column: 16, scope: !642, inlinedAt: !670, atomGroup: 10, atomRank: 2)
!678 = !DILocation(line: 308, column: 20, scope: !642, inlinedAt: !670, atomGroup: 10, atomRank: 1)
!679 = !DILocation(line: 308, column: 23, scope: !642, inlinedAt: !670)
!680 = !DILocation(line: 308, column: 30, scope: !642, inlinedAt: !670, atomGroup: 11, atomRank: 2)
!681 = !DILocation(line: 308, column: 42, scope: !642, inlinedAt: !670, atomGroup: 11, atomRank: 1)
!682 = !DILocation(line: 308, column: 67, scope: !642, inlinedAt: !670)
!683 = !DILocation(line: 308, column: 86, scope: !642, inlinedAt: !670, atomGroup: 13, atomRank: 1)
!684 = !DILocation(line: 321, column: 68, scope: !632, atomGroup: 3, atomRank: 1)
!685 = !DILocation(line: 324, column: 88, scope: !602)
!686 = !DILocation(line: 324, column: 125, scope: !602)
!687 = !DILocation(line: 324, column: 141, scope: !602)
!688 = !DILocation(line: 324, column: 154, scope: !602)
!689 = !DILocation(line: 325, column: 30, scope: !602)
!690 = !DILocation(line: 325, column: 90, scope: !602)
!691 = !DILocation(line: 325, column: 121, scope: !602)
!692 = !DILocation(line: 325, column: 137, scope: !602)
!693 = !DILocation(line: 325, column: 147, scope: !602)
!694 = !DILocation(line: 325, column: 153, scope: !602)
!695 = !DILocation(line: 324, column: 5, scope: !602)
!696 = !DILocation(line: 327, column: 1, scope: !602)
!697 = !DILocation(line: 327, column: 1, scope: !602, atomGroup: 5, atomRank: 1)
!698 = distinct !DISubprogram(name: "EftSurf_DrawTriOtEx", scope: !28, file: !28, line: 331, type: !699, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !700, keyInstructions: true)
!699 = !DISubroutineType(types: !219)
!700 = !{!701, !702, !703, !704, !705, !706, !707, !708, !709, !710, !711, !712, !713, !714}
!701 = !DILocalVariable(name: "scr0", arg: 1, scope: !698, file: !28, line: 331, type: !220)
!702 = !DILocalVariable(name: "scr1", arg: 2, scope: !698, file: !28, line: 331, type: !220)
!703 = !DILocalVariable(name: "scr2", arg: 3, scope: !698, file: !28, line: 331, type: !220)
!704 = !DILocalVariable(name: "col0", arg: 4, scope: !698, file: !28, line: 331, type: !129)
!705 = !DILocalVariable(name: "col1", arg: 5, scope: !698, file: !28, line: 331, type: !129)
!706 = !DILocalVariable(name: "col2", arg: 6, scope: !698, file: !28, line: 331, type: !129)
!707 = !DILocalVariable(name: "st0", arg: 7, scope: !698, file: !28, line: 332, type: !129)
!708 = !DILocalVariable(name: "st1", arg: 8, scope: !698, file: !28, line: 332, type: !129)
!709 = !DILocalVariable(name: "st2", arg: 9, scope: !698, file: !28, line: 332, type: !129)
!710 = !DILocalVariable(name: "unused", arg: 10, scope: !698, file: !28, line: 332, type: !9)
!711 = !DILocalVariable(name: "z", arg: 11, scope: !698, file: !28, line: 332, type: !9)
!712 = !DILocalVariable(name: "tex", arg: 12, scope: !698, file: !28, line: 332, type: !128)
!713 = !DILocalVariable(name: "fog", arg: 13, scope: !698, file: !28, line: 332, type: !129)
!714 = !DILocalVariable(name: "count", arg: 14, scope: !698, file: !28, line: 332, type: !9)
!715 = !DILocation(line: 0, scope: !698)
!716 = !DILocation(line: 333, column: 5, scope: !698)
!717 = !DILocation(line: 334, column: 1, scope: !698, atomGroup: 1, atomRank: 1)
!718 = distinct !DISubprogram(name: "EftSurf_DrawTriDirect", scope: !28, file: !28, line: 335, type: !719, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !721, keyInstructions: true)
!719 = !DISubroutineType(types: !720)
!720 = !{null, !220, !220, !220, !129, !129, !129, !129, !129, !129, !9, !128, !129, !9}
!721 = !{!722, !723, !724, !725, !726, !727, !728, !729, !730, !731, !732, !733, !734, !735, !736, !738, !739, !740, !741, !744}
!722 = !DILocalVariable(name: "scr0", arg: 1, scope: !718, file: !28, line: 335, type: !220)
!723 = !DILocalVariable(name: "scr1", arg: 2, scope: !718, file: !28, line: 335, type: !220)
!724 = !DILocalVariable(name: "scr2", arg: 3, scope: !718, file: !28, line: 335, type: !220)
!725 = !DILocalVariable(name: "col0", arg: 4, scope: !718, file: !28, line: 335, type: !129)
!726 = !DILocalVariable(name: "col1", arg: 5, scope: !718, file: !28, line: 335, type: !129)
!727 = !DILocalVariable(name: "col2", arg: 6, scope: !718, file: !28, line: 335, type: !129)
!728 = !DILocalVariable(name: "st0", arg: 7, scope: !718, file: !28, line: 336, type: !129)
!729 = !DILocalVariable(name: "st1", arg: 8, scope: !718, file: !28, line: 336, type: !129)
!730 = !DILocalVariable(name: "st2", arg: 9, scope: !718, file: !28, line: 336, type: !129)
!731 = !DILocalVariable(name: "blend", arg: 10, scope: !718, file: !28, line: 336, type: !9)
!732 = !DILocalVariable(name: "tex", arg: 11, scope: !718, file: !28, line: 336, type: !128)
!733 = !DILocalVariable(name: "fog", arg: 12, scope: !718, file: !28, line: 336, type: !129)
!734 = !DILocalVariable(name: "count", arg: 13, scope: !718, file: !28, line: 336, type: !9)
!735 = !DILocalVariable(name: "tex0", scope: !718, file: !28, line: 337, type: !32)
!736 = !DILocalVariable(name: "col", scope: !718, file: !28, line: 338, type: !737)
!737 = !DICompositeType(tag: DW_TAG_array_type, baseType: !142, size: 768, align: 128, elements: !238)
!738 = !DILocalVariable(name: "p", scope: !718, file: !28, line: 339, type: !26)
!739 = !DILocalVariable(name: "i", scope: !718, file: !28, line: 340, type: !9)
!740 = !DILocalVariable(name: "abe", scope: !718, file: !28, line: 341, type: !9)
!741 = !DILocalVariable(name: "c", scope: !742, file: !28, line: 365, type: !96)
!742 = distinct !DILexicalBlock(scope: !743, file: !28, line: 364, column: 33)
!743 = distinct !DILexicalBlock(scope: !718, file: !28, line: 364, column: 5)
!744 = !DILocalVariable(name: "ctxt", scope: !742, file: !28, line: 366, type: !745)
!745 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !10, line: 13, baseType: !746)
!746 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!747 = distinct !DIAssignID()
!748 = !DILocation(line: 0, scope: !718)
!749 = distinct !DIAssignID()
!750 = !DILocation(line: 337, column: 5, scope: !718)
!751 = !DILocation(line: 338, column: 5, scope: !718)
!752 = !DILocation(line: 343, column: 15, scope: !753)
!753 = distinct !DILexicalBlock(scope: !718, file: !28, line: 343, column: 9)
!754 = !DILocation(line: 343, column: 17, scope: !753, atomGroup: 2, atomRank: 2)
!755 = !DILocation(line: 343, column: 27, scope: !753, atomGroup: 2, atomRank: 1)
!756 = !DILocation(line: 343, column: 36, scope: !753)
!757 = !DILocation(line: 343, column: 38, scope: !753, atomGroup: 3, atomRank: 2)
!758 = !DILocation(line: 343, column: 48, scope: !753, atomGroup: 3, atomRank: 1)
!759 = !DILocation(line: 343, column: 57, scope: !753)
!760 = !DILocation(line: 343, column: 59, scope: !753, atomGroup: 4, atomRank: 2)
!761 = !DILocation(line: 343, column: 48, scope: !753, atomGroup: 4, atomRank: 1)
!762 = !DILocation(line: 346, column: 16, scope: !763)
!763 = distinct !DILexicalBlock(scope: !718, file: !28, line: 346, column: 9)
!764 = !DILocation(line: 346, column: 18, scope: !763, atomGroup: 6, atomRank: 2)
!765 = !DILocation(line: 346, column: 35, scope: !763, atomGroup: 6, atomRank: 1)
!766 = !DILocation(line: 346, column: 45, scope: !763)
!767 = !DILocation(line: 346, column: 47, scope: !763, atomGroup: 7, atomRank: 2)
!768 = !DILocation(line: 346, column: 64, scope: !763, atomGroup: 7, atomRank: 1)
!769 = !DILocation(line: 346, column: 74, scope: !763)
!770 = !DILocation(line: 346, column: 76, scope: !763, atomGroup: 8, atomRank: 2)
!771 = !DILocation(line: 346, column: 64, scope: !763, atomGroup: 8, atomRank: 1)
!772 = !DILocation(line: 348, column: 5, scope: !773)
!773 = distinct !DILexicalBlock(scope: !763, file: !28, line: 346, column: 94)
!774 = !DILocation(line: 349, column: 15, scope: !718, atomGroup: 10, atomRank: 2)
!775 = !DILocation(line: 349, column: 13, scope: !718, atomGroup: 10, atomRank: 1)
!776 = distinct !DIAssignID()
!777 = !DILocation(line: 350, column: 15, scope: !718)
!778 = !DILocation(line: 350, column: 15, scope: !718, atomGroup: 11, atomRank: 2)
!779 = !DILocation(line: 350, column: 5, scope: !718)
!780 = !DILocation(line: 350, column: 13, scope: !718, atomGroup: 11, atomRank: 1)
!781 = distinct !DIAssignID()
!782 = !DILocation(line: 351, column: 15, scope: !783, atomGroup: 12, atomRank: 2)
!783 = distinct !DILexicalBlock(scope: !718, file: !28, line: 351, column: 9)
!784 = !DILocation(line: 351, column: 15, scope: !783, atomGroup: 12, atomRank: 1)
!785 = !DILocation(line: 355, column: 5, scope: !718)
!786 = !DILocation(line: 356, column: 16, scope: !718)
!787 = !DILocation(line: 356, column: 5, scope: !718)
!788 = !DILocation(line: 357, column: 16, scope: !718)
!789 = !DILocation(line: 357, column: 5, scope: !718)
!790 = !DILocation(line: 358, column: 16, scope: !718)
!791 = !DILocation(line: 358, column: 5, scope: !718)
!792 = !DILocation(line: 359, column: 16, scope: !718)
!793 = !DILocation(line: 359, column: 5, scope: !718)
!794 = !DILocation(line: 360, column: 16, scope: !718)
!795 = !DILocation(line: 360, column: 5, scope: !718)
!796 = !DILocation(line: 361, column: 22, scope: !718)
!797 = !DILocation(line: 361, column: 17, scope: !718)
!798 = !DILocation(line: 361, column: 41, scope: !718)
!799 = !DILocation(line: 361, column: 32, scope: !718, atomGroup: 15, atomRank: 3)
!800 = !DILocation(line: 361, column: 17, scope: !718, atomGroup: 15, atomRank: 2)
!801 = !DILocation(line: 361, column: 15, scope: !718, atomGroup: 15, atomRank: 1)
!802 = distinct !DIAssignID()
!803 = !DILocation(line: 362, column: 22, scope: !718)
!804 = !DILocation(line: 362, column: 17, scope: !718)
!805 = !DILocation(line: 362, column: 41, scope: !718)
!806 = !DILocation(line: 362, column: 32, scope: !718, atomGroup: 16, atomRank: 3)
!807 = !DILocation(line: 362, column: 17, scope: !718, atomGroup: 16, atomRank: 2)
!808 = !DILocation(line: 362, column: 15, scope: !718, atomGroup: 16, atomRank: 1)
!809 = distinct !DIAssignID()
!810 = !DILocation(line: 363, column: 22, scope: !718)
!811 = !DILocation(line: 363, column: 17, scope: !718)
!812 = !DILocation(line: 363, column: 41, scope: !718)
!813 = !DILocation(line: 363, column: 32, scope: !718, atomGroup: 17, atomRank: 3)
!814 = !DILocation(line: 363, column: 17, scope: !718, atomGroup: 17, atomRank: 2)
!815 = !DILocation(line: 363, column: 15, scope: !718, atomGroup: 17, atomRank: 1)
!816 = distinct !DIAssignID()
!817 = !DILocation(line: 364, column: 19, scope: !743, atomGroup: 142, atomRank: 1)
!818 = !DILocation(line: 364, column: 5, scope: !718, atomGroup: 143, atomRank: 1)
!819 = !DILocation(line: 364, column: 19, scope: !743, atomGroup: 19, atomRank: 1)
!820 = !DILocation(line: 365, column: 34, scope: !742)
!821 = !DILocation(line: 365, column: 34, scope: !742, atomGroup: 21, atomRank: 2)
!822 = !DILocation(line: 0, scope: !742)
!823 = !DILocation(line: 368, column: 41, scope: !742, atomGroup: 22, atomRank: 3)
!824 = !DILocation(line: 368, column: 13, scope: !742, atomGroup: 22, atomRank: 2)
!825 = !DILocation(line: 370, column: 45, scope: !742)
!826 = !DILocation(line: 370, column: 55, scope: !742)
!827 = !DILocation(line: 370, column: 42, scope: !742, atomGroup: 24, atomRank: 2)
!828 = !DILocation(line: 370, column: 12, scope: !742)
!829 = !DILocation(line: 370, column: 17, scope: !742, atomGroup: 24, atomRank: 1)
!830 = !DILocation(line: 371, column: 22, scope: !742, atomGroup: 25, atomRank: 1)
!831 = !DILocation(line: 372, column: 42, scope: !742)
!832 = !DILocation(line: 372, column: 47, scope: !742)
!833 = !DILocation(line: 372, column: 41, scope: !742)
!834 = !DILocation(line: 372, column: 39, scope: !742, atomGroup: 26, atomRank: 2)
!835 = !DILocation(line: 372, column: 9, scope: !742)
!836 = !DILocation(line: 372, column: 22, scope: !742, atomGroup: 26, atomRank: 1)
!837 = !DILocation(line: 373, column: 12, scope: !742)
!838 = !DILocation(line: 373, column: 16, scope: !742, atomGroup: 27, atomRank: 1)
!839 = !DILocation(line: 374, column: 21, scope: !742, atomGroup: 28, atomRank: 3)
!840 = !DILocation(line: 374, column: 21, scope: !742, atomGroup: 28, atomRank: 2)
!841 = !DILocation(line: 374, column: 12, scope: !742)
!842 = !DILocation(line: 374, column: 19, scope: !742, atomGroup: 28, atomRank: 1)
!843 = !DILocation(line: 375, column: 21, scope: !742)
!844 = !DILocation(line: 375, column: 21, scope: !742, atomGroup: 29, atomRank: 3)
!845 = !DILocation(line: 375, column: 21, scope: !742, atomGroup: 29, atomRank: 2)
!846 = !DILocation(line: 375, column: 17, scope: !742)
!847 = !DILocation(line: 375, column: 19, scope: !742, atomGroup: 29, atomRank: 1)
!848 = !DILocation(line: 376, column: 21, scope: !742)
!849 = !DILocation(line: 376, column: 21, scope: !742, atomGroup: 30, atomRank: 3)
!850 = !DILocation(line: 376, column: 21, scope: !742, atomGroup: 30, atomRank: 2)
!851 = !DILocation(line: 376, column: 17, scope: !742)
!852 = !DILocation(line: 376, column: 19, scope: !742, atomGroup: 30, atomRank: 1)
!853 = !DILocation(line: 377, column: 21, scope: !742)
!854 = !DILocation(line: 377, column: 21, scope: !742, atomGroup: 31, atomRank: 3)
!855 = !DILocation(line: 377, column: 21, scope: !742, atomGroup: 31, atomRank: 2)
!856 = !DILocation(line: 377, column: 17, scope: !742)
!857 = !DILocation(line: 377, column: 19, scope: !742, atomGroup: 31, atomRank: 1)
!858 = !DILocation(line: 378, column: 26, scope: !742, atomGroup: 32, atomRank: 2)
!859 = !DILocation(line: 378, column: 17, scope: !742)
!860 = !DILocation(line: 378, column: 19, scope: !742, atomGroup: 32, atomRank: 1)
!861 = !DILocation(line: 379, column: 21, scope: !742)
!862 = !DILocation(line: 379, column: 21, scope: !742, atomGroup: 33, atomRank: 3)
!863 = !DILocation(line: 379, column: 21, scope: !742, atomGroup: 33, atomRank: 2)
!864 = !DILocation(line: 379, column: 9, scope: !742)
!865 = !DILocation(line: 379, column: 19, scope: !742, atomGroup: 33, atomRank: 1)
!866 = !DILocation(line: 380, column: 21, scope: !742)
!867 = !DILocation(line: 380, column: 21, scope: !742, atomGroup: 34, atomRank: 3)
!868 = !DILocation(line: 380, column: 21, scope: !742, atomGroup: 34, atomRank: 2)
!869 = !DILocation(line: 380, column: 17, scope: !742)
!870 = !DILocation(line: 380, column: 19, scope: !742, atomGroup: 34, atomRank: 1)
!871 = !DILocation(line: 381, column: 21, scope: !742)
!872 = !DILocation(line: 381, column: 21, scope: !742, atomGroup: 35, atomRank: 3)
!873 = !DILocation(line: 381, column: 21, scope: !742, atomGroup: 35, atomRank: 2)
!874 = !DILocation(line: 381, column: 17, scope: !742)
!875 = !DILocation(line: 381, column: 19, scope: !742, atomGroup: 35, atomRank: 1)
!876 = !DILocation(line: 382, column: 21, scope: !742)
!877 = !DILocation(line: 382, column: 21, scope: !742, atomGroup: 36, atomRank: 3)
!878 = !DILocation(line: 382, column: 21, scope: !742, atomGroup: 36, atomRank: 2)
!879 = !DILocation(line: 382, column: 17, scope: !742)
!880 = !DILocation(line: 382, column: 19, scope: !742, atomGroup: 36, atomRank: 1)
!881 = !DILocation(line: 383, column: 26, scope: !742, atomGroup: 37, atomRank: 2)
!882 = !DILocation(line: 383, column: 17, scope: !742)
!883 = !DILocation(line: 383, column: 19, scope: !742, atomGroup: 37, atomRank: 1)
!884 = !DILocation(line: 384, column: 21, scope: !742)
!885 = !DILocation(line: 384, column: 21, scope: !742, atomGroup: 38, atomRank: 3)
!886 = !DILocation(line: 384, column: 21, scope: !742, atomGroup: 38, atomRank: 2)
!887 = !DILocation(line: 384, column: 9, scope: !742)
!888 = !DILocation(line: 384, column: 19, scope: !742, atomGroup: 38, atomRank: 1)
!889 = !DILocation(line: 385, column: 21, scope: !742)
!890 = !DILocation(line: 385, column: 21, scope: !742, atomGroup: 39, atomRank: 3)
!891 = !DILocation(line: 385, column: 21, scope: !742, atomGroup: 39, atomRank: 2)
!892 = !DILocation(line: 385, column: 17, scope: !742)
!893 = !DILocation(line: 385, column: 19, scope: !742, atomGroup: 39, atomRank: 1)
!894 = !DILocation(line: 386, column: 21, scope: !742)
!895 = !DILocation(line: 386, column: 21, scope: !742, atomGroup: 40, atomRank: 3)
!896 = !DILocation(line: 386, column: 21, scope: !742, atomGroup: 40, atomRank: 2)
!897 = !DILocation(line: 386, column: 17, scope: !742)
!898 = !DILocation(line: 386, column: 19, scope: !742, atomGroup: 40, atomRank: 1)
!899 = !DILocation(line: 387, column: 21, scope: !742)
!900 = !DILocation(line: 387, column: 21, scope: !742, atomGroup: 41, atomRank: 3)
!901 = !DILocation(line: 387, column: 21, scope: !742, atomGroup: 41, atomRank: 2)
!902 = !DILocation(line: 387, column: 17, scope: !742)
!903 = !DILocation(line: 387, column: 19, scope: !742, atomGroup: 41, atomRank: 1)
!904 = !DILocation(line: 388, column: 26, scope: !742, atomGroup: 42, atomRank: 2)
!905 = !DILocation(line: 388, column: 17, scope: !742)
!906 = !DILocation(line: 388, column: 19, scope: !742, atomGroup: 42, atomRank: 1)
!907 = !DILocation(line: 389, column: 19, scope: !742)
!908 = !DILocation(line: 389, column: 19, scope: !742, atomGroup: 43, atomRank: 2)
!909 = !DILocation(line: 389, column: 12, scope: !742)
!910 = !DILocation(line: 389, column: 17, scope: !742, atomGroup: 43, atomRank: 1)
!911 = !DILocation(line: 390, column: 26, scope: !742, atomGroup: 44, atomRank: 2)
!912 = !DILocation(line: 390, column: 17, scope: !742)
!913 = !DILocation(line: 390, column: 19, scope: !742, atomGroup: 44, atomRank: 1)
!914 = !DILocation(line: 391, column: 26, scope: !742, atomGroup: 45, atomRank: 2)
!915 = !DILocation(line: 391, column: 17, scope: !742)
!916 = !DILocation(line: 391, column: 19, scope: !742, atomGroup: 45, atomRank: 1)
!917 = !DILocation(line: 392, column: 26, scope: !742, atomGroup: 46, atomRank: 2)
!918 = !DILocation(line: 392, column: 17, scope: !742)
!919 = !DILocation(line: 392, column: 19, scope: !742, atomGroup: 46, atomRank: 1)
!920 = !DILocation(line: 393, column: 26, scope: !742, atomGroup: 47, atomRank: 2)
!921 = !DILocation(line: 393, column: 17, scope: !742)
!922 = !DILocation(line: 393, column: 19, scope: !742, atomGroup: 47, atomRank: 1)
!923 = !DILocation(line: 394, column: 26, scope: !742, atomGroup: 48, atomRank: 2)
!924 = !DILocation(line: 394, column: 17, scope: !742)
!925 = !DILocation(line: 394, column: 19, scope: !742, atomGroup: 48, atomRank: 1)
!926 = !DILocation(line: 395, column: 26, scope: !742, atomGroup: 49, atomRank: 2)
!927 = !DILocation(line: 395, column: 17, scope: !742)
!928 = !DILocation(line: 395, column: 19, scope: !742, atomGroup: 49, atomRank: 1)
!929 = !DILocation(line: 396, column: 32, scope: !742)
!930 = !DILocation(line: 396, column: 17, scope: !742)
!931 = !DILocation(line: 396, column: 24, scope: !742)
!932 = !DILocation(line: 396, column: 24, scope: !742, atomGroup: 50, atomRank: 2)
!933 = !DILocation(line: 396, column: 24, scope: !742, atomGroup: 50, atomRank: 1)
!934 = !DILocation(line: 397, column: 32, scope: !742)
!935 = !DILocation(line: 397, column: 24, scope: !742)
!936 = !DILocation(line: 397, column: 24, scope: !742, atomGroup: 51, atomRank: 2)
!937 = !DILocation(line: 397, column: 24, scope: !742, atomGroup: 51, atomRank: 1)
!938 = !DILocation(line: 398, column: 32, scope: !742)
!939 = !DILocation(line: 398, column: 24, scope: !742)
!940 = !DILocation(line: 398, column: 24, scope: !742, atomGroup: 52, atomRank: 2)
!941 = !DILocation(line: 399, column: 24, scope: !742, atomGroup: 53, atomRank: 2)
!942 = !DILocation(line: 399, column: 24, scope: !742, atomGroup: 53, atomRank: 1)
!943 = !DILocation(line: 400, column: 32, scope: !742)
!944 = !DILocation(line: 400, column: 17, scope: !742)
!945 = !DILocation(line: 400, column: 24, scope: !742)
!946 = !DILocation(line: 400, column: 24, scope: !742, atomGroup: 54, atomRank: 2)
!947 = !DILocation(line: 400, column: 24, scope: !742, atomGroup: 54, atomRank: 1)
!948 = !DILocation(line: 401, column: 32, scope: !742)
!949 = !DILocation(line: 401, column: 24, scope: !742)
!950 = !DILocation(line: 401, column: 24, scope: !742, atomGroup: 55, atomRank: 2)
!951 = !DILocation(line: 401, column: 24, scope: !742, atomGroup: 55, atomRank: 1)
!952 = !DILocation(line: 402, column: 32, scope: !742)
!953 = !DILocation(line: 402, column: 24, scope: !742)
!954 = !DILocation(line: 402, column: 24, scope: !742, atomGroup: 56, atomRank: 2)
!955 = !DILocation(line: 403, column: 24, scope: !742, atomGroup: 57, atomRank: 2)
!956 = !DILocation(line: 403, column: 24, scope: !742, atomGroup: 57, atomRank: 1)
!957 = !DILocation(line: 404, column: 32, scope: !742)
!958 = !DILocation(line: 404, column: 17, scope: !742)
!959 = !DILocation(line: 404, column: 24, scope: !742)
!960 = !DILocation(line: 404, column: 24, scope: !742, atomGroup: 58, atomRank: 2)
!961 = !DILocation(line: 404, column: 24, scope: !742, atomGroup: 58, atomRank: 1)
!962 = !DILocation(line: 405, column: 32, scope: !742)
!963 = !DILocation(line: 405, column: 24, scope: !742)
!964 = !DILocation(line: 405, column: 24, scope: !742, atomGroup: 59, atomRank: 2)
!965 = !DILocation(line: 405, column: 24, scope: !742, atomGroup: 59, atomRank: 1)
!966 = !DILocation(line: 406, column: 32, scope: !742)
!967 = !DILocation(line: 406, column: 24, scope: !742)
!968 = !DILocation(line: 406, column: 24, scope: !742, atomGroup: 60, atomRank: 2)
!969 = !DILocation(line: 407, column: 24, scope: !742, atomGroup: 61, atomRank: 2)
!970 = !DILocation(line: 407, column: 24, scope: !742, atomGroup: 61, atomRank: 1)
!971 = !DILocation(line: 408, column: 49, scope: !742)
!972 = !DILocation(line: 408, column: 23, scope: !742)
!973 = !DILocation(line: 408, column: 9, scope: !742)
!974 = !DILocation(line: 364, column: 29, scope: !743, atomGroup: 62, atomRank: 2)
!975 = !DILocation(line: 364, column: 5, scope: !718, atomGroup: 20, atomRank: 1)
!976 = distinct !{!976, !977, !978}
!977 = !DILocation(line: 364, column: 5, scope: !718)
!978 = !DILocation(line: 409, column: 5, scope: !718)
!979 = !DILocation(line: 410, column: 1, scope: !718)
!980 = !DILocation(line: 410, column: 1, scope: !718, atomGroup: 64, atomRank: 1)
!981 = !DISubprogram(name: "Vec4_ToInt", scope: !28, file: !28, line: 47, type: !982, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!982 = !DISubroutineType(types: !983)
!983 = !{null, !623, !129}
!984 = !DISubprogram(name: "Dma_BeginDirect", scope: !985, file: !985, line: 125, type: !986, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!985 = !DIFile(filename: "include/sys/dma.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!986 = !DISubroutineType(types: !987)
!987 = !{!128}
!988 = !DISubprogram(name: "Dma_EndDirect", scope: !985, file: !985, line: 126, type: !989, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!989 = !DISubroutineType(types: !990)
!990 = !{null, !128}
!991 = !DISubprogram(name: "Battle_GetStage", scope: !28, file: !28, line: 181, type: !992, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!992 = !DISubroutineType(types: !993)
!993 = !{!11}
!994 = !DISubprogram(name: "PortStages_GrandTournamentIsland", scope: !28, file: !28, line: 181, type: !992, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!995 = !DISubprogram(name: "StgTint_IsOn", scope: !28, file: !28, line: 42, type: !996, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!996 = !DISubroutineType(types: !997)
!997 = !{!9, !9}
!998 = !DISubprogram(name: "BtlScene_IsSingleView", scope: !28, file: !28, line: 43, type: !999, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!999 = !DISubroutineType(types: !1000)
!1000 = !{!9}
!1001 = !DISubprogram(name: "BtlScene_IsSecondView", scope: !28, file: !28, line: 44, type: !999, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

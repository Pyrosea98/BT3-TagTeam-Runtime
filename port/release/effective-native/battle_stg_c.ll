; ModuleID = '/src/src/battle/stg_c.c'
source_filename = "/src/src/battle/stg_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.StgTintWork = type { [4 x %struct.StgTint], i32, [3 x i32] }
%struct.StgTint = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Ramp, i8, [7 x i8] }
%struct.Vec4 = type { float, float, float, float }
%struct.Ramp = type { i32, i32, float, float, float, float }
%struct.StgTintColor = type { float, float, float, float }
%struct.BtlCamView = type { %struct.View, %struct.Vec4, %struct.Vec4, i32, i32, i32, i32 }
%struct.View = type { %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, i32, i32, i32, i32, %struct.Vec4, %struct.Vec4, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.StgHazeDraw = type { i32 }
%struct.StgHaze = type { [1168 x i8], i32, [32 x i8], i16, [10 x i8], [50 x [20 x i8]], [50 x [20 x i8]], [50 x [20 x i8]], [50 x [20 x i8]], i32, i32, i32, i32, i32, i32, i32, float, %struct.StgCurve, [48 x i8] }
%struct.StgCurve = type { [3 x %struct.StgCurveKey], i32, [3 x i32] }
%struct.StgCurveKey = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.StgBlur = type { i32, [3 x i32], %struct.Vec4, float, i32, float, float, i64, i32, i32, i32, [3 x i32] }
%struct.StgBlurDraw = type { i32 }

@gStgFog = external local_unnamed_addr global i32, align 4
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@gStgHaze = external local_unnamed_addr global i32, align 4
@gBtlCam = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gStgFx = external local_unnamed_addr global i32, align 4
@gStgTint = external global %struct.StgTintWork, align 4
@gStgTintColor0 = external local_unnamed_addr global [4 x i32], align 16
@__const.StgTint_Start.colors = private unnamed_addr constant [4 x [2 x %struct.StgTintColor]] [[2 x %struct.StgTintColor] [%struct.StgTintColor zeroinitializer, %struct.StgTintColor { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+02 }], [2 x %struct.StgTintColor] [%struct.StgTintColor { float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 0.000000e+00 }, %struct.StgTintColor { float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 1.280000e+02 }], [2 x %struct.StgTintColor] [%struct.StgTintColor { float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 0.000000e+00 }, %struct.StgTintColor { float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 1.280000e+02 }], [2 x %struct.StgTintColor] [%struct.StgTintColor { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.280000e+02 }, %struct.StgTintColor zeroinitializer]], align 16
@gStgBlur = external local_unnamed_addr global i32, align 4
@__const.StgBlur_Draw.tbp = private unnamed_addr constant [2 x i32] [i32 10752, i32 11648], align 4
@__const.StgBlur_Draw.fbp = private unnamed_addr constant [2 x i32] [i32 336, i32 364], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgFog_SetColor(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !50 {
    #dbg_value(i32 %0, !55, !DIExpression(), !59)
    #dbg_value(i32 %1, !56, !DIExpression(), !59)
    #dbg_value(i32 %2, !57, !DIExpression(), !59)
    #dbg_value(i32 %3, !58, !DIExpression(), !59)
  %5 = shl i32 %1, 8, !dbg !60
  %6 = or i32 %5, %0, !dbg !61
  %7 = shl i32 %2, 16, !dbg !62
  %8 = or i32 %6, %7, !dbg !63
  %9 = shl i32 %3, 24, !dbg !64
  %10 = or i32 %8, %9, !dbg !65
  %11 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !66
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1488, !dbg !67
  store i32 %10, ptr addrspace(271) %12, align 4, !dbg !68
  ret void, !dbg !69
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @StgFog_GetCurve() local_unnamed_addr #1 !dbg !70 {
  %1 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !92
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1280, !dbg !93
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !94
  ret ptr %3, !dbg !95
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFog_RebuildClut() local_unnamed_addr #2 !dbg !96 {
  %1 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !114
    #dbg_value(ptr addrspace(271) %1, !100, !DIExpression(), !115)
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !116
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1280, !dbg !117
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !118
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1492, !dbg !119
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !119
  tail call void @StgFog_BuildClut(ptr noundef %2, ptr noundef %4, i32 noundef %6, float noundef 1.000000e+00) #12, !dbg !120
  ret void, !dbg !121
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !122 dso_local void @StgFog_BuildClut(ptr noundef, ptr noundef, i32 noundef, float noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @StgCurve_AddSegment(ptr noundef captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #2 !dbg !126 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !143
    #dbg_assign(i1 poison, !137, !DIExpression(), !143, ptr %6, !DIExpression(), !144)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !145
    #dbg_assign(i1 poison, !138, !DIExpression(), !145, ptr %7, !DIExpression(), !144)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !146
    #dbg_assign(i1 poison, !139, !DIExpression(), !146, ptr %8, !DIExpression(), !144)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !147
    #dbg_assign(i1 poison, !140, !DIExpression(), !147, ptr %9, !DIExpression(), !144)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !148
    #dbg_assign(i1 poison, !141, !DIExpression(), !148, ptr %10, !DIExpression(), !144)
    #dbg_value(ptr %0, !132, !DIExpression(), !144)
    #dbg_value(ptr %1, !133, !DIExpression(), !144)
    #dbg_value(ptr %2, !134, !DIExpression(), !144)
    #dbg_value(ptr %3, !135, !DIExpression(), !144)
    #dbg_value(i32 %4, !136, !DIExpression(), !144)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !149
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !150
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !151
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !152
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #13, !dbg !153
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %2) #12, !dbg !154
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef %3) #12, !dbg !155
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !156
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %11) #12, !dbg !157
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !158
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %12) #12, !dbg !159
  %13 = load float, ptr %8, align 4, !dbg !160
  %14 = fneg float %13, !dbg !161
  store float %14, ptr %8, align 4, !dbg !162, !DIAssignID !163
    #dbg_assign(float %14, !139, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !163, ptr %8, !DIExpression(), !144)
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !164
  %16 = load float, ptr %15, align 4, !dbg !164
  %17 = fneg float %16, !dbg !165
  store float %17, ptr %15, align 4, !dbg !166, !DIAssignID !167
    #dbg_assign(float %17, !139, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !167, ptr %15, !DIExpression(), !144)
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !168
  %19 = load float, ptr %18, align 4, !dbg !168
  %20 = fneg float %19, !dbg !169
  store float %20, ptr %18, align 4, !dbg !170, !DIAssignID !171
    #dbg_assign(float %20, !139, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !171, ptr %18, !DIExpression(), !144)
    #dbg_value(i32 0, !142, !DIExpression(), !144)
  %21 = icmp slt i32 %4, 0, !dbg !172
  br i1 %21, label %56, label %22, !dbg !174

22:                                               ; preds = %5
  %23 = uitofp nneg i32 %4 to float
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 192
  br label %26, !dbg !174

26:                                               ; preds = %22, %53
  %27 = phi i32 [ 0, %22 ], [ %54, %53 ]
    #dbg_value(i32 %27, !142, !DIExpression(), !144)
  %28 = uitofp nneg i32 %27 to float, !dbg !175
  %29 = fdiv float %28, %23, !dbg !177
  call void @Vec3_Hermite(ptr noundef nonnull %10, ptr noundef nonnull %6, ptr noundef nonnull %7, ptr noundef nonnull %8, ptr noundef nonnull %9, float noundef %29) #12, !dbg !178
  %30 = load float, ptr %10, align 4, !dbg !179
  %31 = fcmp olt float %30, 0.000000e+00, !dbg !181
  br i1 %31, label %34, label %32, !dbg !182

32:                                               ; preds = %26
  %33 = fcmp ogt float %30, 2.550000e+02, !dbg !183
  br i1 %33, label %34, label %36, !dbg !185

34:                                               ; preds = %32, %26
  %35 = phi float [ 0.000000e+00, %26 ], [ 2.550000e+02, %32 ]
  store float %35, ptr %10, align 4, !dbg !186, !DIAssignID !187
  br label %36, !dbg !188

36:                                               ; preds = %34, %32
  %37 = load float, ptr %24, align 4, !dbg !188
  %38 = fcmp olt float %37, 0.000000e+00, !dbg !190
  br i1 %38, label %41, label %39, !dbg !191

39:                                               ; preds = %36
  %40 = fcmp ogt float %37, 2.550000e+02, !dbg !192
  br i1 %40, label %41, label %43, !dbg !194

41:                                               ; preds = %39, %36
  %42 = phi float [ 0.000000e+00, %36 ], [ 2.550000e+02, %39 ]
  store float %42, ptr %24, align 4, !dbg !186, !DIAssignID !195
  br label %43, !dbg !196

43:                                               ; preds = %41, %39
  %44 = phi float [ %37, %39 ], [ %42, %41 ], !dbg !197
  %45 = fdiv float %44, 2.550000e+02, !dbg !196
  %46 = load i32, ptr %25, align 4, !dbg !198
  %47 = sext i32 %46 to i64, !dbg !199
  %48 = getelementptr inbounds float, ptr %1, i64 %47, !dbg !199
  store float %45, ptr %48, align 4, !dbg !200
  %49 = load i32, ptr %25, align 4, !dbg !201
  %50 = icmp slt i32 %49, 255, !dbg !203
  br i1 %50, label %51, label %53, !dbg !204

51:                                               ; preds = %43
  %52 = add nsw i32 %49, 1, !dbg !205
  store i32 %52, ptr %25, align 4, !dbg !207
  br label %53, !dbg !208

53:                                               ; preds = %43, %51
  %54 = add nuw i32 %27, 1, !dbg !209
    #dbg_value(i32 %54, !142, !DIExpression(), !144)
  %55 = icmp eq i32 %27, %4, !dbg !210
  br i1 %55, label %56, label %26, !dbg !211, !llvm.loop !212

56:                                               ; preds = %53, %5
  %57 = phi float [ undef, %5 ], [ %44, %53 ], !dbg !215
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #13, !dbg !216
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !216
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !216
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !216
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !216
  ret float %57, !dbg !217
}

; Function Attrs: noimplicitfloat
declare !dbg !218 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !222 dso_local void @Vec3_Hermite(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCurve_Build(ptr noundef %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #2 !dbg !225 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !256
    #dbg_assign(i1 poison, !231, !DIExpression(), !256, ptr %3, !DIExpression(), !257)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !258
    #dbg_assign(i1 poison, !232, !DIExpression(), !258, ptr %4, !DIExpression(), !257)
    #dbg_value(ptr %0, !229, !DIExpression(), !257)
    #dbg_value(ptr %1, !230, !DIExpression(), !257)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !259
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !260
    #dbg_value(ptr addrspace(271) poison, !235, !DIExpression(), !257)
    #dbg_value(i64 1, !233, !DIExpression(), !257)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !261
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !261
    #dbg_value(ptr addrspace(271) poison, !237, !DIExpression(), !262)
    #dbg_value(ptr addrspace(271) poison, !244, !DIExpression(), !262)
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %6, ptr noundef nonnull %5) #12, !dbg !263
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %6, ptr noundef %0) #12, !dbg !264
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !265
  %7 = call float @Vec3_Length(ptr noundef nonnull %3) #12, !dbg !266
    #dbg_value(float %7, !245, !DIExpression(), !267)
    #dbg_value(ptr %4, !247, !DIExpression(), !267)
    #dbg_value(ptr %4, !248, !DIExpression(), !267)
  call void @Vec3_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %7) #12, !dbg !268
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !269
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %4) #12, !dbg !270
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %0, ptr noundef nonnull %5) #12, !dbg !271
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %0, ptr noundef nonnull %6) #12, !dbg !272
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !273
  %9 = call float @Vec3_Length(ptr noundef nonnull %3) #12, !dbg !274
    #dbg_value(float %9, !249, !DIExpression(), !275)
    #dbg_value(ptr %4, !251, !DIExpression(), !275)
    #dbg_value(ptr %4, !252, !DIExpression(), !275)
  call void @Vec3_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %9) #12, !dbg !276
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !277
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef nonnull %4) #12, !dbg !278
    #dbg_value(i64 2, !233, !DIExpression(), !257)
  %11 = load float, ptr %0, align 4, !dbg !279
    #dbg_value(i64 3, !233, !DIExpression(), !257)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !281
  store i32 0, ptr %12, align 4, !dbg !282
    #dbg_value(i32 0, !233, !DIExpression(), !257)
  %13 = fptosi float %11 to i32, !dbg !283
  %14 = icmp sgt i32 %13, 0, !dbg !284
  br i1 %14, label %15, label %25, !dbg !285

15:                                               ; preds = %2, %15
  %16 = phi i64 [ %20, %15 ], [ 0, %2 ]
    #dbg_value(i64 %16, !233, !DIExpression(), !257)
  %17 = getelementptr inbounds nuw float, ptr %1, i64 %16, !dbg !286
  store float 0.000000e+00, ptr %17, align 4, !dbg !288
  %18 = load i32, ptr %12, align 4, !dbg !289
  %19 = add nsw i32 %18, 1, !dbg !290
  store i32 %19, ptr %12, align 4, !dbg !291
  %20 = add nuw nsw i64 %16, 1, !dbg !292
    #dbg_value(i64 %20, !233, !DIExpression(), !257)
  %21 = load float, ptr %0, align 4, !dbg !279
  %22 = fptosi float %21 to i32, !dbg !283
  %23 = sext i32 %22 to i64, !dbg !293
  %24 = icmp slt i64 %20, %23, !dbg !293
  br i1 %24, label %15, label %25, !dbg !294, !llvm.loop !295

25:                                               ; preds = %15, %2
  %26 = phi float [ %11, %2 ], [ %21, %15 ]
    #dbg_value(i32 0, !233, !DIExpression(), !257)
    #dbg_value(float undef, !234, !DIExpression(), !257)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 128
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 64
    #dbg_value(i64 0, !233, !DIExpression(), !257)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !253, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !298)
  %29 = load float, ptr %28, align 4, !dbg !299
  %30 = fptosi float %29 to i32, !dbg !302
  %31 = fptosi float %26 to i32, !dbg !303
    #dbg_value(!DIArgList(i32 %30, i32 %31), !253, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !298)
  %32 = sub nsw i32 %30, %31, !dbg !304
    #dbg_value(i32 %32, !253, !DIExpression(), !298)
  %33 = call float @StgCurve_AddSegment(ptr noundef nonnull %0, ptr noundef %1, ptr noundef nonnull %0, ptr noundef nonnull %28, i32 noundef %32) #14, !dbg !305
    #dbg_value(i64 1, !233, !DIExpression(), !257)
    #dbg_value(float %33, !234, !DIExpression(), !257)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !253, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !298)
  %34 = load float, ptr %27, align 4, !dbg !306
  %35 = fptosi float %34 to i32, !dbg !308
  %36 = load float, ptr %28, align 4, !dbg !309
  %37 = fptosi float %36 to i32, !dbg !310
    #dbg_value(!DIArgList(i32 %35, i32 %37), !253, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !298)
  %38 = sub nsw i32 %35, %37, !dbg !311
    #dbg_value(i32 %38, !253, !DIExpression(), !298)
  %39 = call float @StgCurve_AddSegment(ptr noundef nonnull %0, ptr noundef %1, ptr noundef nonnull %28, ptr noundef nonnull %27, i32 noundef %38) #14, !dbg !312
    #dbg_value(i64 2, !233, !DIExpression(), !257)
    #dbg_value(float %39, !234, !DIExpression(), !257)
  %40 = load i32, ptr %12, align 4, !dbg !313
    #dbg_value(i32 %40, !233, !DIExpression(), !257)
  %41 = icmp slt i32 %40, 256, !dbg !314
  br i1 %41, label %42, label %51, !dbg !316

42:                                               ; preds = %25
  %43 = fdiv float %39, 2.550000e+02
  %44 = sext i32 %40 to i64, !dbg !316
  br label %45, !dbg !316

45:                                               ; preds = %42, %45
  %46 = phi i64 [ %44, %42 ], [ %48, %45 ]
    #dbg_value(i64 %46, !233, !DIExpression(), !257)
  %47 = getelementptr inbounds float, ptr %1, i64 %46, !dbg !317
  store float %43, ptr %47, align 4, !dbg !319
  %48 = add nsw i64 %46, 1, !dbg !320
    #dbg_value(i64 %48, !233, !DIExpression(), !257)
  %49 = and i64 %48, 4294967295, !dbg !321
  %50 = icmp eq i64 %49, 256, !dbg !321
  br i1 %50, label %51, label %45, !dbg !322, !llvm.loop !323

51:                                               ; preds = %45, %25
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !326
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !326
  ret void, !dbg !327
}

; Function Attrs: noimplicitfloat
declare !dbg !328 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !331 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !332 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !335 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_BeginDraw(ptr noundef initializes((0, 4)) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #2 !dbg !338 {
    #dbg_value(ptr %0, !391, !DIExpression(), !399)
    #dbg_value(ptr %1, !392, !DIExpression(), !399)
    #dbg_value(i32 %2, !393, !DIExpression(), !399)
    #dbg_value(i32 %3, !394, !DIExpression(), !399)
    #dbg_value(i32 %4, !395, !DIExpression(), !399)
    #dbg_value(i32 %5, !396, !DIExpression(), !399)
    #dbg_value(i32 %6, !397, !DIExpression(), !399)
    #dbg_value(i32 %7, !398, !DIExpression(), !399)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 1172, !dbg !400
  tail call void @Dma_AddData(ptr noundef nonnull %9, i32 noundef 16) #12, !dbg !401
  tail call void @Dma_AddTexFlush() #12, !dbg !402
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !403
  %11 = and i32 %10, 1, !dbg !404
  %12 = icmp eq i32 %11, 0, !dbg !405
  %13 = select i1 %12, i32 112, i32 0, !dbg !405
  tail call void @Dma_AddFrame(i32 noundef %13, i32 noundef 8, i32 noundef 16777215) #12, !dbg !406
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #12, !dbg !407
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 1204, !dbg !408
  %15 = load i16, ptr %14, align 4, !dbg !408
  %16 = zext i16 %15 to i32, !dbg !409
  tail call void @GfxPost_DrawDepthClut(i32 noundef 0, i32 noundef 7168, i32 noundef %16, i64 noundef 68) #12, !dbg !410
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #12, !dbg !411
  %17 = tail call ptr @Dma_BeginDirect() #12, !dbg !412
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !413
  store ptr addrspace(271) %18, ptr %0, align 4, !dbg !414
  tail call void @Gfx_PutDefaultEnv(ptr noundef %0) #12, !dbg !415
  %19 = load ptr addrspace(271), ptr %0, align 4, !dbg !416
  store i64 1152921504606846982, ptr addrspace(271) %19, align 16, !dbg !417
  %20 = load ptr addrspace(271), ptr %0, align 4, !dbg !418
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !419
  store i64 14, ptr addrspace(271) %21, align 8, !dbg !420
  %22 = load ptr addrspace(271), ptr %0, align 4, !dbg !421
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !422
  store ptr addrspace(271) %23, ptr %0, align 4, !dbg !423
  store i64 196608, ptr addrspace(271) %23, align 16, !dbg !424
  %24 = load ptr addrspace(271), ptr %0, align 4, !dbg !425
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !426
  store i64 71, ptr addrspace(271) %25, align 8, !dbg !427
  %26 = load ptr addrspace(271), ptr %0, align 4, !dbg !428
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !429
  store ptr addrspace(271) %27, ptr %0, align 4, !dbg !430
  store i64 5117051104, ptr addrspace(271) %27, align 16, !dbg !431
  %28 = load ptr addrspace(271), ptr %0, align 4, !dbg !432
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !433
  store i64 78, ptr addrspace(271) %29, align 8, !dbg !434
  %30 = load ptr addrspace(271), ptr %0, align 4, !dbg !435
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !436
  store ptr addrspace(271) %31, ptr %0, align 4, !dbg !437
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !438
  %33 = and i32 %32, 1, !dbg !439
  %34 = icmp eq i32 %33, 0, !dbg !440
  %35 = select i1 %34, i64 10267790848, i64 10267787264, !dbg !441
  store i64 %35, ptr addrspace(271) %31, align 16, !dbg !442
  %36 = load ptr addrspace(271), ptr %0, align 4, !dbg !443
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 8, !dbg !444
  store i64 6, ptr addrspace(271) %37, align 8, !dbg !445
  %38 = load ptr addrspace(271), ptr %0, align 4, !dbg !446
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !447
  store ptr addrspace(271) %39, ptr %0, align 4, !dbg !448
  store i64 524624, ptr addrspace(271) %39, align 16, !dbg !449
  %40 = load ptr addrspace(271), ptr %0, align 4, !dbg !450
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !451
  store i64 76, ptr addrspace(271) %41, align 8, !dbg !452
  %42 = load ptr addrspace(271), ptr %0, align 4, !dbg !453
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !454
  store ptr addrspace(271) %43, ptr %0, align 4, !dbg !455
  %44 = add nsw i32 %6, -1, !dbg !456
  %45 = sext i32 %44 to i64, !dbg !457
  %46 = shl nsw i64 %45, 16, !dbg !458
  %47 = add nsw i32 %7, -1, !dbg !459
  %48 = zext i32 %47 to i64, !dbg !460
  %49 = shl i64 %48, 48, !dbg !461
  %50 = or i64 %49, %46, !dbg !462
  store i64 %50, ptr addrspace(271) %43, align 16, !dbg !463
  %51 = load ptr addrspace(271), ptr %0, align 4, !dbg !464
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8, !dbg !465
  store i64 64, ptr addrspace(271) %52, align 8, !dbg !466
  %53 = load ptr addrspace(271), ptr %0, align 4, !dbg !467
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 16, !dbg !468
  store ptr addrspace(271) %54, ptr %0, align 4, !dbg !469
  %55 = sext i32 %2 to i64, !dbg !470
  %56 = shl nsw i64 %55, 4, !dbg !471
  %57 = add nsw i32 %3, -1, !dbg !472
  %58 = sext i32 %57 to i64, !dbg !473
  %59 = shl nsw i64 %58, 14, !dbg !474
  %60 = add nsw i32 %5, -1, !dbg !475
  %61 = zext i32 %60 to i64, !dbg !476
  %62 = shl i64 %61, 34, !dbg !477
  %63 = or i64 %56, %59, !dbg !478
  %64 = or i64 %63, %62, !dbg !478
  %65 = or disjoint i64 %64, 10, !dbg !478
  store i64 %65, ptr addrspace(271) %54, align 16, !dbg !479
  %66 = load ptr addrspace(271), ptr %0, align 4, !dbg !480
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 8, !dbg !481
  store i64 8, ptr addrspace(271) %67, align 8, !dbg !482
  %68 = load ptr addrspace(271), ptr %0, align 4, !dbg !483
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !484
  store ptr addrspace(271) %69, ptr %0, align 4, !dbg !485
  %70 = add nsw i32 %4, %2, !dbg !486
  tail call void @Dma_PutTexStrips(ptr noundef %0, i32 noundef 0, i32 noundef 0, i32 noundef %6, i32 noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef %2, i32 noundef 0, i32 noundef %70, i32 noundef %5, i32 noundef 0, i32 noundef 0, i32 noundef -2139062144, i32 noundef 0) #12, !dbg !487
  %71 = load ptr addrspace(271), ptr %0, align 4, !dbg !488
  store i64 1152921504606846981, ptr addrspace(271) %71, align 16, !dbg !489
  %72 = load ptr addrspace(271), ptr %0, align 4, !dbg !490
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 8, !dbg !491
  store i64 14, ptr addrspace(271) %73, align 8, !dbg !492
  %74 = load ptr addrspace(271), ptr %0, align 4, !dbg !493
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !494
  store ptr addrspace(271) %75, ptr %0, align 4, !dbg !495
  store i64 10267798016, ptr addrspace(271) %75, align 16, !dbg !496
  %76 = load ptr addrspace(271), ptr %0, align 4, !dbg !497
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 8, !dbg !498
  store i64 6, ptr addrspace(271) %77, align 8, !dbg !499
  %78 = load ptr addrspace(271), ptr %0, align 4, !dbg !500
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 16, !dbg !501
  store ptr addrspace(271) %79, ptr %0, align 4, !dbg !502
  %80 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !503
  %81 = and i32 %80, 1, !dbg !504
  %82 = icmp eq i32 %81, 0, !dbg !505
  %83 = select i1 %82, i64 524400, i64 524288, !dbg !506
  store i64 %83, ptr addrspace(271) %79, align 16, !dbg !507
  %84 = load ptr addrspace(271), ptr %0, align 4, !dbg !508
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 8, !dbg !509
  store i64 76, ptr addrspace(271) %85, align 8, !dbg !510
  %86 = load ptr addrspace(271), ptr %0, align 4, !dbg !511
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !512
  store ptr addrspace(271) %87, ptr %0, align 4, !dbg !513
  %88 = shl nsw i64 %58, 16, !dbg !514
  %89 = shl i64 %61, 48, !dbg !515
  %90 = or i64 %88, %89, !dbg !516
  %91 = or i64 %90, %55, !dbg !516
  store i64 %91, ptr addrspace(271) %87, align 16, !dbg !517
  %92 = load ptr addrspace(271), ptr %0, align 4, !dbg !518
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 8, !dbg !519
  store i64 64, ptr addrspace(271) %93, align 8, !dbg !520
  %94 = load ptr addrspace(271), ptr %0, align 4, !dbg !521
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 16, !dbg !522
  store ptr addrspace(271) %95, ptr %0, align 4, !dbg !523
  %96 = shl nsw i64 %45, 14, !dbg !524
  %97 = shl i64 %48, 34, !dbg !525
  %98 = or i64 %96, %97, !dbg !526
  %99 = or disjoint i64 %98, 10, !dbg !526
  store i64 %99, ptr addrspace(271) %95, align 16, !dbg !527
  %100 = load ptr addrspace(271), ptr %0, align 4, !dbg !528
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 8, !dbg !529
  store i64 8, ptr addrspace(271) %101, align 8, !dbg !530
  %102 = load ptr addrspace(271), ptr %0, align 4, !dbg !531
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !532
  store ptr addrspace(271) %103, ptr %0, align 4, !dbg !533
  store i64 84, ptr addrspace(271) %103, align 16, !dbg !534
  %104 = load ptr addrspace(271), ptr %0, align 4, !dbg !535
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 8, !dbg !536
  store i64 66, ptr addrspace(271) %105, align 8, !dbg !537
  %106 = load ptr addrspace(271), ptr %0, align 4, !dbg !538
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 16, !dbg !539
  store ptr addrspace(271) %107, ptr %0, align 4, !dbg !540
  ret void, !dbg !541
}

; Function Attrs: noimplicitfloat
declare !dbg !542 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !546 dso_local void @Dma_AddTexFlush() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !547 dso_local void @Dma_AddFrame(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !550 dso_local void @Dma_AddZbuf(i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !553 dso_local void @GfxPost_DrawDepthClut(i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !556 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !560 dso_local void @Gfx_PutDefaultEnv(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !565 dso_local void @Dma_PutTexStrips(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_EndDraw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !568 {
    #dbg_value(ptr %0, !572, !DIExpression(), !573)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !574
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !575
  tail call void @Dma_EndDirect(ptr noundef %3) #12, !dbg !576
  ret void, !dbg !577
}

; Function Attrs: noimplicitfloat
declare !dbg !578 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgHaze_PutStripTag(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #5 !dbg !581 {
    #dbg_value(ptr %0, !585, !DIExpression(), !588)
    #dbg_value(ptr %1, !586, !DIExpression(), !588)
    #dbg_value(i32 %2, !587, !DIExpression(), !588)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !589
  store i64 2594073385365405697, ptr addrspace(271) %4, align 16, !dbg !590
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !591
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !592
  store i64 16, ptr addrspace(271) %6, align 8, !dbg !593
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !594
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !595
  store ptr addrspace(271) %8, ptr %0, align 4, !dbg !596
  store i64 340, ptr addrspace(271) %8, align 16, !dbg !597
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 5232, !dbg !598
  %10 = load i32, ptr %9, align 4, !dbg !598
  %11 = zext i32 %10 to i64, !dbg !599
  %12 = or disjoint i64 %11, 4575657221408423936, !dbg !600
  %13 = load ptr addrspace(271), ptr %0, align 4, !dbg !601
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !602
  store i64 %12, ptr addrspace(271) %14, align 8, !dbg !603
  %15 = load ptr addrspace(271), ptr %0, align 4, !dbg !604
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !605
  store ptr addrspace(271) %16, ptr %0, align 4, !dbg !606
  %17 = sext i32 %2 to i64, !dbg !607
  %18 = or i64 %17, 2594073385365405696, !dbg !608
  store i64 %18, ptr addrspace(271) %16, align 16, !dbg !609
  %19 = load ptr addrspace(271), ptr %0, align 4, !dbg !610
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !611
  store i64 83, ptr addrspace(271) %20, align 8, !dbg !612
  %21 = load ptr addrspace(271), ptr %0, align 4, !dbg !613
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !614
  store ptr addrspace(271) %22, ptr %0, align 4, !dbg !615
  ret void, !dbg !616
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @StgHaze_EndStrip(ptr noundef readnone captures(none) %0) local_unnamed_addr #6 !dbg !617 {
    #dbg_value(ptr %0, !619, !DIExpression(), !620)
  ret void, !dbg !621
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgHaze_PutVertex(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #5 !dbg !622 {
    #dbg_value(ptr %0, !626, !DIExpression(), !631)
    #dbg_value(i32 %1, !627, !DIExpression(), !631)
    #dbg_value(i32 %2, !628, !DIExpression(), !631)
    #dbg_value(i32 %3, !629, !DIExpression(), !631)
    #dbg_value(i32 %4, !630, !DIExpression(), !631)
  %6 = add nsw i32 %3, 8, !dbg !632
  %7 = sext i32 %6 to i64, !dbg !633
  %8 = add nsw i32 %4, 8, !dbg !634
  %9 = sext i32 %8 to i64, !dbg !635
  %10 = shl nsw i64 %9, 16, !dbg !636
  %11 = or i64 %10, %7, !dbg !637
  %12 = load ptr addrspace(271), ptr %0, align 4, !dbg !638
  store i64 %11, ptr addrspace(271) %12, align 16, !dbg !639
  %13 = shl i32 %1, 4, !dbg !640
  %14 = add nsw i32 %13, 28672, !dbg !641
  %15 = sext i32 %14 to i64, !dbg !642
  %16 = shl i32 %2, 4, !dbg !643
  %17 = add nsw i32 %16, 29184, !dbg !644
  %18 = sext i32 %17 to i64, !dbg !645
  %19 = shl nsw i64 %18, 16, !dbg !646
  %20 = or i64 %19, %15, !dbg !647
  %21 = load ptr addrspace(271), ptr %0, align 4, !dbg !648
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !649
  store i64 %20, ptr addrspace(271) %22, align 8, !dbg !650
  %23 = load ptr addrspace(271), ptr %0, align 4, !dbg !651
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !652
  store ptr addrspace(271) %24, ptr %0, align 4, !dbg !653
  ret void, !dbg !654
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_Create(ptr noundef %0, i16 noundef %1) local_unnamed_addr #2 !dbg !655 {
    #dbg_value(ptr %0, !659, !DIExpression(), !661)
    #dbg_value(i16 %1, !660, !DIExpression(), !661)
  tail call void @GfxClut_InitPacket(ptr noundef %0, i16 noundef %1) #12, !dbg !662
  ret void, !dbg !663
}

; Function Attrs: noimplicitfloat
declare !dbg !664 dso_local void @GfxClut_InitPacket(ptr noundef, i16 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_BuildClut(ptr noundef readonly captures(none) %0, ptr noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !665 {
  %4 = alloca [256 x float], align 16, !DIAssignID !681
    #dbg_assign(i1 poison, !672, !DIExpression(), !681, ptr %4, !DIExpression(), !682)
    #dbg_value(ptr %0, !669, !DIExpression(), !682)
    #dbg_value(ptr %1, !670, !DIExpression(), !682)
    #dbg_value(float %2, !671, !DIExpression(), !682)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !683
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1168, !dbg !684
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !685
    #dbg_value(ptr addrspace(271) %6, !676, !DIExpression(), !682)
  %7 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 1024) #12, !dbg !686
  call void @StgCurve_Build(ptr noundef %1, ptr noundef nonnull %4) #14, !dbg !687
    #dbg_value(i32 0, !677, !DIExpression(), !682)
  br label %8, !dbg !688

8:                                                ; preds = %3, %8
  %9 = phi i64 [ 0, %3 ], [ %30, %8 ]
    #dbg_value(i64 %9, !677, !DIExpression(), !682)
  %10 = trunc nuw nsw i64 %9 to i32, !dbg !689
  %11 = and i32 %10, 231, !dbg !689
  %12 = trunc i64 %9 to i32, !dbg !690
  %13 = shl i32 %12, 1, !dbg !690
  %14 = and i32 %13, 16, !dbg !690
  %15 = or disjoint i32 %11, %14, !dbg !691
  %16 = lshr i32 %10, 1, !dbg !692
  %17 = and i32 %16, 8, !dbg !692
  %18 = or disjoint i32 %15, %17, !dbg !693
    #dbg_value(i32 %18, !678, !DIExpression(), !694)
  %19 = shl nuw nsw i32 %18, 2, !dbg !695
    #dbg_value(i32 %19, !678, !DIExpression(), !694)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %19, !dbg !696
  store i8 0, ptr addrspace(271) %20, align 1, !dbg !697
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1, !dbg !698
  store i8 0, ptr addrspace(271) %21, align 1, !dbg !699
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 2, !dbg !700
  store i8 0, ptr addrspace(271) %22, align 1, !dbg !701
  %23 = getelementptr inbounds nuw float, ptr %4, i64 %9, !dbg !702
  %24 = load float, ptr %23, align 4, !dbg !702
  %25 = fmul float %24, 1.280000e+02, !dbg !703
  %26 = fmul float %2, %25, !dbg !704
  %27 = fptoui float %26 to i32, !dbg !705
  %28 = trunc i32 %27 to i8, !dbg !706
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 3, !dbg !707
  store i8 %28, ptr addrspace(271) %29, align 1, !dbg !708
  %30 = add nuw nsw i64 %9, 1, !dbg !709
    #dbg_value(i64 %30, !677, !DIExpression(), !682)
  %31 = icmp eq i64 %30, 256, !dbg !710
  br i1 %31, label %32, label %8, !dbg !711, !llvm.loop !712

32:                                               ; preds = %8
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !715
  ret void, !dbg !716
}

; Function Attrs: noimplicitfloat
declare !dbg !717 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_Init(i16 noundef %0) local_unnamed_addr #2 !dbg !720 {
    #dbg_value(i16 %0, !724, !DIExpression(), !726)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 11008, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !727
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !728
  store ptr addrspace(271) %3, ptr @gStgHaze, align 4, !dbg !729
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 11008) #12, !dbg !730
    #dbg_value(i32 0, !725, !DIExpression(), !726)
    #dbg_value(i32 0, !725, !DIExpression(), !726)
  %5 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !731
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !734
    #dbg_value(ptr %6, !659, !DIExpression(), !735)
    #dbg_value(i16 %0, !660, !DIExpression(), !735)
  tail call void @GfxClut_InitPacket(ptr noundef %6, i16 noundef %0) #12, !dbg !737
    #dbg_value(i32 1, !725, !DIExpression(), !726)
  %7 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !731
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 5504, !dbg !731
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !734
    #dbg_value(ptr %9, !659, !DIExpression(), !735)
  tail call void @GfxClut_InitPacket(ptr noundef %9, i16 noundef %0) #12, !dbg !737
    #dbg_value(i32 2, !725, !DIExpression(), !726)
  %10 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !738
    #dbg_value(i32 0, !743, !DIExpression(), !745)
    #dbg_value(ptr addrspace(271) %10, !741, !DIExpression(), !745)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 5216, !dbg !746
  store i32 20, ptr addrspace(271) %11, align 4, !dbg !749
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 5220, !dbg !750
  store i32 50, ptr addrspace(271) %12, align 4, !dbg !751
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 5224, !dbg !752
  store i32 128, ptr addrspace(271) %13, align 4, !dbg !753
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 5228, !dbg !754
  store i32 128, ptr addrspace(271) %14, align 4, !dbg !755
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 5232, !dbg !756
  store i32 -2139062144, ptr addrspace(271) %15, align 4, !dbg !757
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 5236, !dbg !758
  store i32 1, ptr addrspace(271) %16, align 4, !dbg !759
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 5240, !dbg !760
  store i32 0, ptr addrspace(271) %17, align 4, !dbg !761
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 5244, !dbg !762
  store float 0x3FB9999980000000, ptr addrspace(271) %18, align 4, !dbg !763
    #dbg_value(i32 1, !743, !DIExpression(), !745)
    #dbg_value(ptr addrspace(271) %10, !741, !DIExpression(DW_OP_plus_uconst, 5504, DW_OP_stack_value), !745)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10720, !dbg !746
  store i32 20, ptr addrspace(271) %19, align 4, !dbg !764
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10724, !dbg !750
  store i32 50, ptr addrspace(271) %20, align 4, !dbg !765
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10728, !dbg !752
  store i32 128, ptr addrspace(271) %21, align 4, !dbg !766
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10732, !dbg !754
  store i32 128, ptr addrspace(271) %22, align 4, !dbg !767
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10736, !dbg !756
  store i32 -2139062144, ptr addrspace(271) %23, align 4, !dbg !768
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10740, !dbg !758
  store i32 1, ptr addrspace(271) %24, align 4, !dbg !769
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10744, !dbg !760
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !770
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 10748, !dbg !762
  store float 0x3FB9999980000000, ptr addrspace(271) %26, align 4, !dbg !771
    #dbg_value(i32 2, !743, !DIExpression(), !745)
    #dbg_value(ptr addrspace(271) %10, !741, !DIExpression(DW_OP_plus_uconst, 11008, DW_OP_stack_value), !745)
  ret void, !dbg !772
}

; Function Attrs: noimplicitfloat
declare !dbg !773 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgHaze_Reset() local_unnamed_addr #0 !dbg !739 {
  %1 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !777
    #dbg_value(ptr addrspace(271) %1, !741, !DIExpression(), !778)
    #dbg_value(i32 0, !743, !DIExpression(), !778)
    #dbg_value(i32 0, !743, !DIExpression(), !778)
    #dbg_value(ptr addrspace(271) %1, !741, !DIExpression(), !778)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5216, !dbg !779
  store i32 20, ptr addrspace(271) %2, align 4, !dbg !780
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5220, !dbg !781
  store i32 50, ptr addrspace(271) %3, align 4, !dbg !782
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5224, !dbg !783
  store i32 128, ptr addrspace(271) %4, align 4, !dbg !784
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5228, !dbg !785
  store i32 128, ptr addrspace(271) %5, align 4, !dbg !786
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5232, !dbg !787
  store i32 -2139062144, ptr addrspace(271) %6, align 4, !dbg !788
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5236, !dbg !789
  store i32 1, ptr addrspace(271) %7, align 4, !dbg !790
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5240, !dbg !791
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !792
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5244, !dbg !793
  store float 0x3FB9999980000000, ptr addrspace(271) %9, align 4, !dbg !794
    #dbg_value(i32 1, !743, !DIExpression(), !778)
    #dbg_value(ptr addrspace(271) %1, !741, !DIExpression(DW_OP_plus_uconst, 5504, DW_OP_stack_value), !778)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 10720, !dbg !779
  store i32 20, ptr addrspace(271) %10, align 4, !dbg !795
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 10724, !dbg !781
  store i32 50, ptr addrspace(271) %11, align 4, !dbg !796
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 10728, !dbg !783
  store i32 128, ptr addrspace(271) %12, align 4, !dbg !797
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 10732, !dbg !785
  store i32 128, ptr addrspace(271) %13, align 4, !dbg !798
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 10736, !dbg !787
  store i32 -2139062144, ptr addrspace(271) %14, align 4, !dbg !799
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 10740, !dbg !789
  store i32 1, ptr addrspace(271) %15, align 4, !dbg !800
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 10744, !dbg !791
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !801
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 10748, !dbg !793
  store float 0x3FB9999980000000, ptr addrspace(271) %17, align 4, !dbg !802
    #dbg_value(i32 2, !743, !DIExpression(), !778)
    #dbg_value(ptr addrspace(271) %1, !741, !DIExpression(DW_OP_plus_uconst, 11008, DW_OP_stack_value), !778)
  ret void, !dbg !803
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_Term() local_unnamed_addr #2 !dbg !804 {
  %1 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !805
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !807
  br i1 %2, label %5, label %3, !dbg !808

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !809
  tail call void @Heap_Free(ptr noundef %4) #12, !dbg !811
  store ptr addrspace(271) null, ptr @gStgHaze, align 4, !dbg !812
  br label %5, !dbg !813

5:                                                ; preds = %3, %0
  ret void, !dbg !814
}

; Function Attrs: noimplicitfloat
declare !dbg !815 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_UpdateClut(ptr noundef %0, i32 %1, i32 noundef %2) local_unnamed_addr #2 !dbg !818 {
  %4 = alloca [256 x float], align 16, !DIAssignID !827
    #dbg_value(ptr %0, !822, !DIExpression(), !828)
    #dbg_value(i32 poison, !823, !DIExpression(), !828)
    #dbg_value(i32 %2, !824, !DIExpression(), !828)
  %5 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !829
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !831
  %7 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !832
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 548, !dbg !832
  %9 = getelementptr %struct.BtlCamView, ptr addrspace(271) %5, i32 %2, !dbg !832
  %10 = getelementptr i8, ptr addrspace(271) %9, i32 2436, !dbg !832
  %11 = select i1 %6, ptr addrspace(271) %8, ptr addrspace(271) %10, !dbg !832
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !833
    #dbg_value(float %12, !825, !DIExpression(), !828)
  %13 = tail call float @BtlStage_GetTop() #12, !dbg !834
    #dbg_value(float poison, !826, !DIExpression(), !828)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 5248, !dbg !835
  %15 = fdiv float %12, %13, !dbg !836
  %16 = fmul float %15, 5.000000e-01, !dbg !837
  %17 = fsub float 1.000000e+00, %16, !dbg !838
    #dbg_assign(i1 poison, !672, !DIExpression(), !827, ptr %4, !DIExpression(), !839)
    #dbg_value(ptr %0, !669, !DIExpression(), !839)
    #dbg_value(ptr %14, !670, !DIExpression(), !839)
    #dbg_value(float %17, !671, !DIExpression(), !839)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !841
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 1168, !dbg !842
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !843
    #dbg_value(ptr addrspace(271) %19, !676, !DIExpression(), !839)
  %20 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 1024) #12, !dbg !844
  call void @StgCurve_Build(ptr noundef nonnull %14, ptr noundef nonnull %4) #14, !dbg !845
    #dbg_value(i32 0, !677, !DIExpression(), !839)
  br label %21, !dbg !846

21:                                               ; preds = %21, %3
  %22 = phi i64 [ 0, %3 ], [ %42, %21 ]
    #dbg_value(i64 %22, !677, !DIExpression(), !839)
  %23 = trunc nuw nsw i64 %22 to i32, !dbg !847
  %24 = and i32 %23, 231, !dbg !847
  %25 = shl i32 %23, 1, !dbg !848
  %26 = and i32 %25, 16, !dbg !848
  %27 = or disjoint i32 %24, %26, !dbg !849
  %28 = lshr i32 %23, 1, !dbg !850
  %29 = and i32 %28, 8, !dbg !850
  %30 = or disjoint i32 %27, %29, !dbg !851
    #dbg_value(i32 %30, !678, !DIExpression(), !852)
  %31 = shl nuw nsw i32 %30, 2, !dbg !853
    #dbg_value(i32 %31, !678, !DIExpression(), !852)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 %31, !dbg !854
  store i8 0, ptr addrspace(271) %32, align 1, !dbg !855
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1, !dbg !856
  store i8 0, ptr addrspace(271) %33, align 1, !dbg !857
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 2, !dbg !858
  store i8 0, ptr addrspace(271) %34, align 1, !dbg !859
  %35 = getelementptr inbounds nuw float, ptr %4, i64 %22, !dbg !860
  %36 = load float, ptr %35, align 4, !dbg !860
  %37 = fmul float %36, 1.280000e+02, !dbg !861
  %38 = fmul float %17, %37, !dbg !862
  %39 = fptoui float %38 to i32, !dbg !863
  %40 = trunc i32 %39 to i8, !dbg !864
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 3, !dbg !865
  store i8 %40, ptr addrspace(271) %41, align 1, !dbg !866
  %42 = add nuw nsw i64 %22, 1, !dbg !867
    #dbg_value(i64 %42, !677, !DIExpression(), !839)
  %43 = icmp eq i64 %42, 256, !dbg !868
  br i1 %43, label %44, label %21, !dbg !869, !llvm.loop !870

44:                                               ; preds = %21
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !873
  ret void, !dbg !874
}

; Function Attrs: noimplicitfloat
declare !dbg !875 dso_local float @BtlStage_GetTop() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_Step(ptr noundef captures(none) %0, i32 noundef %1, i32 %2) local_unnamed_addr #2 !dbg !878 {
    #dbg_value(ptr %0, !880, !DIExpression(), !892)
    #dbg_value(i32 %1, !881, !DIExpression(), !892)
    #dbg_value(i32 poison, !882, !DIExpression(), !892)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5216, !dbg !893
  %5 = load i32, ptr %4, align 4, !dbg !894
    #dbg_value(i32 %5, !883, !DIExpression(), !892)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 5220, !dbg !895
  %7 = load i32, ptr %6, align 4, !dbg !896
    #dbg_value(i32 %7, !884, !DIExpression(), !892)
  %8 = icmp eq i32 %1, 0, !dbg !897
  %9 = sdiv i32 %5, 2, !dbg !899
  %10 = select i1 %8, i32 %5, i32 %9, !dbg !899
    #dbg_value(i32 %10, !883, !DIExpression(), !892)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 5240, !dbg !900
  %12 = load i32, ptr %11, align 4, !dbg !900
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 5236, !dbg !902
  %14 = load i32, ptr %13, align 4, !dbg !902
  %15 = srem i32 %12, %14, !dbg !903
  %16 = icmp eq i32 %15, 0, !dbg !904
    #dbg_value(i32 0, !885, !DIExpression(), !892)
  %17 = icmp sgt i32 %7, 0
  %18 = select i1 %16, i1 %17, i1 false, !dbg !905
  br i1 %18, label %19, label %52, !dbg !905

19:                                               ; preds = %3
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 1216
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 2216
  %22 = icmp sgt i32 %10, 0
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 5224
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 5228
  %25 = zext nneg i32 %7 to i64, !dbg !906
  br label %26, !dbg !909

26:                                               ; preds = %19, %49
  %27 = phi i64 [ 0, %19 ], [ %50, %49 ]
    #dbg_value(i64 %27, !885, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) poison, !889, !DIExpression(), !892)
    #dbg_value(i32 0, !886, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) poison, !887, !DIExpression(), !892)
  br i1 %22, label %28, label %49, !dbg !910

28:                                               ; preds = %26
  %29 = getelementptr inbounds nuw [20 x i8], ptr %21, i64 %27, !dbg !912
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !913
    #dbg_value(ptr addrspace(271) %30, !889, !DIExpression(), !892)
  %31 = getelementptr inbounds nuw [20 x i8], ptr %20, i64 %27, !dbg !914
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !915
    #dbg_value(ptr addrspace(271) %32, !887, !DIExpression(), !892)
  br label %33, !dbg !916

33:                                               ; preds = %28, %33
  %34 = phi ptr addrspace(271) [ %46, %33 ], [ %30, %28 ]
  %35 = phi ptr addrspace(271) [ %41, %33 ], [ %32, %28 ]
  %36 = phi i32 [ %47, %33 ], [ 0, %28 ]
    #dbg_value(ptr addrspace(271) %34, !889, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) %35, !887, !DIExpression(), !892)
    #dbg_value(i32 %36, !886, !DIExpression(), !892)
  %37 = load i32, ptr %23, align 4, !dbg !917
  %38 = sub nsw i32 0, %37, !dbg !920
  %39 = tail call i32 @Rand_IntRange(i32 noundef %38, i32 noundef %37) #12, !dbg !921
  %40 = trunc i32 %39 to i8, !dbg !922
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1, !dbg !923
    #dbg_value(ptr addrspace(271) %41, !887, !DIExpression(), !892)
  store i8 %40, ptr addrspace(271) %35, align 1, !dbg !924
  %42 = load i32, ptr %24, align 4, !dbg !925
  %43 = sub nsw i32 0, %42, !dbg !926
  %44 = tail call i32 @Rand_IntRange(i32 noundef %43, i32 noundef %42) #12, !dbg !927
  %45 = trunc i32 %44 to i8, !dbg !928
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 1, !dbg !929
    #dbg_value(ptr addrspace(271) %46, !889, !DIExpression(), !892)
  store i8 %45, ptr addrspace(271) %34, align 1, !dbg !930
  %47 = add nuw nsw i32 %36, 1, !dbg !931
    #dbg_value(i32 %47, !886, !DIExpression(), !892)
  %48 = icmp eq i32 %47, %10, !dbg !932
  br i1 %48, label %49, label %33, !dbg !933, !llvm.loop !934

49:                                               ; preds = %33, %26
  %50 = add nuw nsw i64 %27, 1, !dbg !936
    #dbg_value(i64 %50, !885, !DIExpression(), !892)
  %51 = icmp eq i64 %50, %25, !dbg !906
  br i1 %51, label %52, label %26, !dbg !937, !llvm.loop !938

52:                                               ; preds = %49, %3
    #dbg_value(i32 0, !885, !DIExpression(), !892)
  br i1 %17, label %53, label %109, !dbg !941

53:                                               ; preds = %52
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 1216
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 2216
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 3216
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 4216
  %58 = icmp sgt i32 %10, 0
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 5244
  %60 = zext nneg i32 %7 to i64, !dbg !942
  br label %61, !dbg !941

61:                                               ; preds = %53, %106
  %62 = phi i64 [ 0, %53 ], [ %107, %106 ]
    #dbg_value(i64 %62, !885, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) poison, !891, !DIExpression(), !892)
    #dbg_value(i32 0, !886, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) poison, !890, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) poison, !889, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) poison, !887, !DIExpression(), !892)
  br i1 %58, label %63, label %106, !dbg !944

63:                                               ; preds = %61
  %64 = getelementptr inbounds nuw [20 x i8], ptr %57, i64 %62, !dbg !946
  %65 = addrspacecast ptr %64 to ptr addrspace(271), !dbg !947
    #dbg_value(ptr addrspace(271) %65, !891, !DIExpression(), !892)
  %66 = getelementptr inbounds nuw [20 x i8], ptr %56, i64 %62, !dbg !948
  %67 = addrspacecast ptr %66 to ptr addrspace(271), !dbg !949
    #dbg_value(ptr addrspace(271) %67, !890, !DIExpression(), !892)
  %68 = getelementptr inbounds nuw [20 x i8], ptr %55, i64 %62, !dbg !950
  %69 = addrspacecast ptr %68 to ptr addrspace(271), !dbg !951
    #dbg_value(ptr addrspace(271) %69, !889, !DIExpression(), !892)
  %70 = getelementptr inbounds nuw [20 x i8], ptr %54, i64 %62, !dbg !952
  %71 = addrspacecast ptr %70 to ptr addrspace(271), !dbg !953
    #dbg_value(ptr addrspace(271) %71, !887, !DIExpression(), !892)
  br label %72, !dbg !954

72:                                               ; preds = %63, %72
  %73 = phi ptr addrspace(271) [ %103, %72 ], [ %65, %63 ]
  %74 = phi ptr addrspace(271) [ %90, %72 ], [ %67, %63 ]
  %75 = phi ptr addrspace(271) [ %102, %72 ], [ %69, %63 ]
  %76 = phi ptr addrspace(271) [ %89, %72 ], [ %71, %63 ]
  %77 = phi i32 [ %104, %72 ], [ 0, %63 ]
    #dbg_value(ptr addrspace(271) %73, !891, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) %74, !890, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) %75, !889, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) %76, !887, !DIExpression(), !892)
    #dbg_value(i32 %77, !886, !DIExpression(), !892)
  %78 = load i8, ptr addrspace(271) %76, align 1, !dbg !955
  %79 = sext i8 %78 to i32, !dbg !955
  %80 = load i8, ptr addrspace(271) %74, align 1, !dbg !958
  %81 = sext i8 %80 to i32, !dbg !958
  %82 = sub nsw i32 %79, %81, !dbg !959
  %83 = sitofp i32 %82 to float, !dbg !960
  %84 = load float, ptr %59, align 4, !dbg !961
  %85 = fmul float %84, %83, !dbg !962
  %86 = fptosi float %85 to i32, !dbg !963
  %87 = trunc i32 %86 to i8, !dbg !964
  %88 = add i8 %80, %87, !dbg !964
  store i8 %88, ptr addrspace(271) %74, align 1, !dbg !965
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 1, !dbg !966
    #dbg_value(ptr addrspace(271) %89, !887, !DIExpression(), !892)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1, !dbg !967
    #dbg_value(ptr addrspace(271) %90, !890, !DIExpression(), !892)
  %91 = load i8, ptr addrspace(271) %75, align 1, !dbg !968
  %92 = sext i8 %91 to i32, !dbg !968
  %93 = load i8, ptr addrspace(271) %73, align 1, !dbg !969
  %94 = sext i8 %93 to i32, !dbg !969
  %95 = sub nsw i32 %92, %94, !dbg !970
  %96 = sitofp i32 %95 to float, !dbg !971
  %97 = load float, ptr %59, align 4, !dbg !972
  %98 = fmul float %97, %96, !dbg !973
  %99 = fptosi float %98 to i32, !dbg !974
  %100 = trunc i32 %99 to i8, !dbg !975
  %101 = add i8 %93, %100, !dbg !975
  store i8 %101, ptr addrspace(271) %73, align 1, !dbg !976
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 1, !dbg !977
    #dbg_value(ptr addrspace(271) %102, !889, !DIExpression(), !892)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 1, !dbg !978
    #dbg_value(ptr addrspace(271) %103, !891, !DIExpression(), !892)
  %104 = add nuw nsw i32 %77, 1, !dbg !979
    #dbg_value(i32 %104, !886, !DIExpression(), !892)
  %105 = icmp eq i32 %104, %10, !dbg !980
  br i1 %105, label %106, label %72, !dbg !981, !llvm.loop !982

106:                                              ; preds = %72, %61
  %107 = add nuw nsw i64 %62, 1, !dbg !984
    #dbg_value(i64 %107, !885, !DIExpression(), !892)
  %108 = icmp eq i64 %107, %60, !dbg !942
  br i1 %108, label %109, label %61, !dbg !985, !llvm.loop !986

109:                                              ; preds = %106, %52
  %110 = load i32, ptr %11, align 4, !dbg !989
  %111 = add nsw i32 %110, 1, !dbg !990
  store i32 %111, ptr %11, align 4, !dbg !991
  ret void, !dbg !992
}

; Function Attrs: noimplicitfloat
declare !dbg !993 dso_local i32 @Rand_IntRange(i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_Draw(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !997 {
  %4 = alloca %struct.StgHazeDraw, align 4, !DIAssignID !1023
    #dbg_assign(i1 poison, !1002, !DIExpression(), !1023, ptr %4, !DIExpression(), !1024)
    #dbg_value(ptr %0, !999, !DIExpression(), !1024)
    #dbg_value(i32 %1, !1000, !DIExpression(), !1024)
    #dbg_value(i32 %2, !1001, !DIExpression(), !1024)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1025
    #dbg_value(i32 224, !1019, !DIExpression(), !1024)
    #dbg_value(i32 448, !1020, !DIExpression(), !1024)
    #dbg_value(i32 512, !1003, !DIExpression(), !1024)
    #dbg_value(i32 512, !1004, !DIExpression(), !1024)
    #dbg_value(i32 0, !1005, !DIExpression(), !1024)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 5216, !dbg !1026
  %6 = load i32, ptr %5, align 4, !dbg !1027
    #dbg_value(i32 %6, !1006, !DIExpression(), !1024)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 5220, !dbg !1028
  %8 = load i32, ptr %7, align 4, !dbg !1029
    #dbg_value(i32 %8, !1012, !DIExpression(), !1024)
    #dbg_value(i16 512, !1011, !DIExpression(), !1024)
  %9 = icmp eq i32 %1, 0, !dbg !1030
  br i1 %9, label %15, label %10, !dbg !1032

10:                                               ; preds = %3
    #dbg_value(i32 256, !1003, !DIExpression(), !1024)
  %11 = icmp eq i32 %2, 1, !dbg !1033
  %12 = select i1 %11, i32 256, i32 0, !dbg !1035
    #dbg_value(i32 %12, !1005, !DIExpression(), !1024)
  %13 = add nuw nsw i32 %12, 256, !dbg !1036
    #dbg_value(i32 %12, !1011, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_plus_uconst, 256, DW_OP_stack_value), !1024)
  %14 = sdiv i32 %6, 2, !dbg !1037
    #dbg_value(i32 %14, !1006, !DIExpression(), !1024)
    #dbg_value(i32 256, !1004, !DIExpression(), !1024)
  br label %15, !dbg !1038

15:                                               ; preds = %10, %3
  %16 = phi i32 [ %13, %10 ], [ 512, %3 ], !dbg !1024
  %17 = phi i32 [ %14, %10 ], [ %6, %3 ], !dbg !1024
  %18 = phi i32 [ %12, %10 ], [ 0, %3 ], !dbg !1024
  %19 = phi i32 [ 256, %10 ], [ 512, %3 ], !dbg !1024
    #dbg_value(i32 %19, !1003, !DIExpression(), !1024)
    #dbg_value(i32 %19, !1004, !DIExpression(), !1024)
    #dbg_value(i32 %18, !1005, !DIExpression(), !1024)
    #dbg_value(i32 %17, !1006, !DIExpression(), !1024)
    #dbg_value(i32 %16, !1011, !DIExpression(), !1024)
  call void @StgHaze_BeginDraw(ptr noundef nonnull %4, ptr noundef nonnull %0, i32 noundef %18, i32 noundef %16, i32 noundef %19, i32 noundef 448, i32 noundef %19, i32 noundef 224) #14, !dbg !1039
    #dbg_value(i32 0, !1013, !DIExpression(), !1024)
  %20 = add i32 %8, -1
  %21 = icmp sgt i32 %8, 1, !dbg !1040
  %22 = load ptr addrspace(271), ptr %4, align 4
  br i1 %21, label %23, label %134, !dbg !1042

23:                                               ; preds = %15
  %24 = shl nsw i32 %17, 1
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 5232
  %26 = sext i32 %24 to i64
  %27 = or i64 %26, 2594073385365405696
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 3216
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 4216
  %30 = icmp sgt i32 %17, 0
  %31 = add nsw i32 %17, -1
  %32 = shl nuw nsw i32 %19, 4
  %33 = zext nneg i32 %20 to i64, !dbg !1043
  br label %37, !dbg !1042

34:                                               ; preds = %77, %37
  %35 = phi ptr addrspace(271) [ %48, %37 ], [ %130, %77 ]
    #dbg_value(i64 %53, !1013, !DIExpression(), !1024)
  %36 = icmp eq i64 %53, %33, !dbg !1043
  br i1 %36, label %133, label %37, !dbg !1044

37:                                               ; preds = %23, %34
  %38 = phi i64 [ 0, %23 ], [ %53, %34 ]
  %39 = phi ptr addrspace(271) [ %22, %23 ], [ %35, %34 ]
    #dbg_value(i64 %38, !1013, !DIExpression(), !1024)
    #dbg_value(ptr %4, !585, !DIExpression(), !1045)
    #dbg_value(ptr %0, !586, !DIExpression(), !1045)
    #dbg_value(i32 %24, !587, !DIExpression(), !1045)
  store i64 2594073385365405697, ptr addrspace(271) %39, align 16, !dbg !1048
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8, !dbg !1049
  store i64 16, ptr addrspace(271) %40, align 8, !dbg !1050
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 16, !dbg !1051
    #dbg_assign(ptr addrspace(271) %41, !1002, !DIExpression(), !1052, ptr %4, !DIExpression(), !1024)
  store i64 340, ptr addrspace(271) %41, align 16, !dbg !1053
  %42 = load i32, ptr %25, align 4, !dbg !1054
  %43 = zext i32 %42 to i64, !dbg !1055
  %44 = or disjoint i64 %43, 4575657221408423936, !dbg !1056
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 24, !dbg !1057
  store i64 %44, ptr addrspace(271) %45, align 8, !dbg !1058
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 32, !dbg !1059
    #dbg_assign(ptr addrspace(271) %46, !1002, !DIExpression(), !1052, ptr %4, !DIExpression(), !1024)
  store i64 %27, ptr addrspace(271) %46, align 16, !dbg !1060
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 40, !dbg !1061
  store i64 83, ptr addrspace(271) %47, align 8, !dbg !1062
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 48, !dbg !1063
    #dbg_assign(ptr addrspace(271) %48, !1002, !DIExpression(), !1052, ptr %4, !DIExpression(), !1024)
    #dbg_value(ptr addrspace(271) poison, !1021, !DIExpression(), !1024)
    #dbg_value(ptr addrspace(271) poison, !1022, !DIExpression(), !1024)
  %49 = trunc i64 %38 to i32, !dbg !1064
  %50 = mul i32 %49, 224, !dbg !1064
  %51 = sdiv i32 %50, %20, !dbg !1064
  %52 = shl i32 %51, 4, !dbg !1065
    #dbg_value(i32 %52, !1007, !DIExpression(), !1024)
    #dbg_value(!DIArgList(i64 %38, i32 %20), !1009, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 448, DW_OP_mul, DW_OP_LLVM_arg, 1, DW_OP_div, DW_OP_stack_value), !1024)
  %53 = add nuw nsw i64 %38, 1, !dbg !1066
  %54 = trunc i64 %53 to i32, !dbg !1067
  %55 = mul i32 %54, 224, !dbg !1067
  %56 = sdiv i32 %55, %20, !dbg !1067
  %57 = shl i32 %56, 4, !dbg !1068
    #dbg_value(i32 %57, !1008, !DIExpression(), !1024)
    #dbg_value(!DIArgList(i64 %53, i32 %20), !1010, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 448, DW_OP_mul, DW_OP_LLVM_arg, 1, DW_OP_div, DW_OP_stack_value), !1024)
    #dbg_value(i32 0, !1014, !DIExpression(), !1024)
  br i1 %30, label %58, label %34, !dbg !1069

58:                                               ; preds = %37
    #dbg_value(!DIArgList(i64 %53, i32 %20), !1010, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 448, DW_OP_mul, DW_OP_LLVM_arg, 1, DW_OP_div, DW_OP_stack_value), !1024)
  %59 = trunc i64 %53 to i32, !dbg !1070
  %60 = mul i32 %59, 448, !dbg !1070
  %61 = sdiv i32 %60, %20, !dbg !1070
    #dbg_value(i32 %61, !1010, !DIExpression(), !1024)
    #dbg_value(!DIArgList(i64 %38, i32 %20), !1009, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 448, DW_OP_mul, DW_OP_LLVM_arg, 1, DW_OP_div, DW_OP_stack_value), !1024)
  %62 = trunc i64 %38 to i32, !dbg !1071
  %63 = mul i32 %62, 448, !dbg !1071
  %64 = sdiv i32 %63, %20, !dbg !1071
    #dbg_value(i32 %64, !1009, !DIExpression(), !1024)
  %65 = getelementptr inbounds nuw [20 x i8], ptr %29, i64 %38, !dbg !1072
  %66 = addrspacecast ptr %65 to ptr addrspace(271), !dbg !1073
    #dbg_value(ptr addrspace(271) %66, !1022, !DIExpression(), !1024)
  %67 = getelementptr inbounds nuw [20 x i8], ptr %28, i64 %38, !dbg !1074
  %68 = addrspacecast ptr %67 to ptr addrspace(271), !dbg !1075
    #dbg_value(ptr addrspace(271) %68, !1021, !DIExpression(), !1024)
  %69 = shl i32 %64, 4
  %70 = add nsw i32 %69, 29184
  %71 = sext i32 %70 to i64
  %72 = shl nsw i64 %71, 16
  %73 = shl i32 %61, 4
  %74 = add nsw i32 %73, 29184
  %75 = sext i32 %74 to i64
  %76 = shl nsw i64 %75, 16
  br label %77, !dbg !1069

77:                                               ; preds = %58, %77
  %78 = phi ptr addrspace(271) [ %66, %58 ], [ %113, %77 ]
  %79 = phi ptr addrspace(271) [ %68, %58 ], [ %109, %77 ]
  %80 = phi i32 [ 0, %58 ], [ %131, %77 ]
  %81 = phi ptr addrspace(271) [ %48, %58 ], [ %130, %77 ]
    #dbg_value(ptr addrspace(271) %78, !1022, !DIExpression(), !1024)
    #dbg_value(ptr addrspace(271) %79, !1021, !DIExpression(), !1024)
    #dbg_value(i32 %80, !1014, !DIExpression(), !1024)
  %82 = mul nuw nsw i32 %80, %19, !dbg !1076
  %83 = sdiv i32 %82, %31, !dbg !1079
  %84 = add nsw i32 %83, %18, !dbg !1080
    #dbg_value(i32 %84, !1016, !DIExpression(), !1024)
  %85 = shl i32 %83, 4, !dbg !1081
    #dbg_value(i32 %85, !1015, !DIExpression(), !1024)
  %86 = load i8, ptr addrspace(271) %79, align 1, !dbg !1082
  %87 = sext i8 %86 to i32, !dbg !1082
  %88 = add nsw i32 %85, %87, !dbg !1083
    #dbg_value(i32 %88, !1017, !DIExpression(), !1024)
  %89 = load i8, ptr addrspace(271) %78, align 1, !dbg !1084
  %90 = sext i8 %89 to i32, !dbg !1084
  %91 = add nsw i32 %52, %90, !dbg !1085
    #dbg_value(i32 %91, !1018, !DIExpression(), !1024)
  %92 = icmp slt i32 %88, 0, !dbg !1086
  %93 = call i32 @llvm.smin.i32(i32 %88, i32 %32), !dbg !1087
    #dbg_value(i32 poison, !1017, !DIExpression(), !1024)
  %94 = call i32 @llvm.smax.i32(i32 %91, i32 0), !dbg !1088
  %95 = call i32 @llvm.umin.i32(i32 %94, i32 3584), !dbg !1088
    #dbg_value(i32 %95, !1018, !DIExpression(), !1024)
    #dbg_value(ptr %4, !626, !DIExpression(), !1089)
    #dbg_value(i32 %84, !627, !DIExpression(), !1089)
    #dbg_value(!DIArgList(i64 %38, i32 %20), !628, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 448, DW_OP_mul, DW_OP_LLVM_arg, 1, DW_OP_div, DW_OP_stack_value), !1089)
    #dbg_value(i32 poison, !629, !DIExpression(), !1089)
    #dbg_value(i32 %95, !630, !DIExpression(), !1089)
  %96 = add nsw i32 %93, 8, !dbg !1091
  %97 = select i1 %92, i32 8, i32 %96, !dbg !1087
  %98 = sext i32 %97 to i64, !dbg !1092
  %99 = shl nuw nsw i32 %95, 16, !dbg !1093
  %100 = add nuw nsw i32 %99, 524288, !dbg !1093
  %101 = zext nneg i32 %100 to i64, !dbg !1093
  %102 = or i64 %101, %98, !dbg !1094
  store i64 %102, ptr addrspace(271) %81, align 16, !dbg !1095
  %103 = shl i32 %84, 4, !dbg !1096
  %104 = add nsw i32 %103, 28672, !dbg !1097
  %105 = sext i32 %104 to i64, !dbg !1098
  %106 = or i64 %72, %105, !dbg !1099
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 8, !dbg !1100
  store i64 %106, ptr addrspace(271) %107, align 8, !dbg !1101
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 16, !dbg !1102
    #dbg_assign(ptr addrspace(271) %108, !1002, !DIExpression(), !1052, ptr %4, !DIExpression(), !1024)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1, !dbg !1103
  %110 = load i8, ptr addrspace(271) %109, align 1, !dbg !1103
  %111 = sext i8 %110 to i32, !dbg !1103
  %112 = add nsw i32 %85, %111, !dbg !1104
    #dbg_value(i32 %112, !1017, !DIExpression(), !1024)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 1, !dbg !1105
  %114 = load i8, ptr addrspace(271) %113, align 1, !dbg !1105
  %115 = sext i8 %114 to i32, !dbg !1105
  %116 = add nsw i32 %57, %115, !dbg !1106
    #dbg_value(i32 %116, !1018, !DIExpression(), !1024)
  %117 = icmp slt i32 %112, 0, !dbg !1107
  %118 = call i32 @llvm.smin.i32(i32 %112, i32 %32), !dbg !1108
    #dbg_value(i32 poison, !1017, !DIExpression(), !1024)
  %119 = call i32 @llvm.smax.i32(i32 %116, i32 0), !dbg !1109
  %120 = call i32 @llvm.umin.i32(i32 %119, i32 3584), !dbg !1109
    #dbg_value(i32 %120, !1018, !DIExpression(), !1024)
    #dbg_value(ptr %4, !626, !DIExpression(), !1110)
    #dbg_value(i32 %84, !627, !DIExpression(), !1110)
    #dbg_value(!DIArgList(i64 %53, i32 %20), !628, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 448, DW_OP_mul, DW_OP_LLVM_arg, 1, DW_OP_div, DW_OP_stack_value), !1110)
    #dbg_value(i32 poison, !629, !DIExpression(), !1110)
    #dbg_value(i32 %120, !630, !DIExpression(), !1110)
  %121 = add nsw i32 %118, 8, !dbg !1112
  %122 = select i1 %117, i32 8, i32 %121, !dbg !1108
  %123 = sext i32 %122 to i64, !dbg !1113
  %124 = shl nuw nsw i32 %120, 16, !dbg !1114
  %125 = add nuw nsw i32 %124, 524288, !dbg !1114
  %126 = zext nneg i32 %125 to i64, !dbg !1114
  %127 = or i64 %126, %123, !dbg !1115
  store i64 %127, ptr addrspace(271) %108, align 16, !dbg !1116
  %128 = or i64 %76, %105, !dbg !1117
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 24, !dbg !1118
  store i64 %128, ptr addrspace(271) %129, align 8, !dbg !1119
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 32, !dbg !1120
    #dbg_assign(ptr addrspace(271) %130, !1002, !DIExpression(), !1052, ptr %4, !DIExpression(), !1024)
    #dbg_value(ptr addrspace(271) %109, !1021, !DIExpression(), !1024)
    #dbg_value(ptr addrspace(271) %113, !1022, !DIExpression(), !1024)
  %131 = add nuw nsw i32 %80, 1, !dbg !1121
    #dbg_value(i32 %131, !1014, !DIExpression(), !1024)
  %132 = icmp eq i32 %131, %17, !dbg !1122
  br i1 %132, label %34, label %77, !dbg !1123, !llvm.loop !1124

133:                                              ; preds = %34
  store ptr addrspace(271) %35, ptr %4, align 4, !dbg !1127, !DIAssignID !1052
  br label %134, !dbg !1044

134:                                              ; preds = %15, %133
  %135 = phi ptr addrspace(271) [ %35, %133 ], [ %22, %15 ], !dbg !1128
    #dbg_value(ptr %4, !572, !DIExpression(), !1130)
  %136 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !1131
  call void @Dma_EndDirect(ptr noundef %136) #12, !dbg !1132
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1133
  ret void, !dbg !1134
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_DrawView(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !1135 {
    #dbg_value(i32 %0, !1137, !DIExpression(), !1140)
    #dbg_value(i32 %1, !1138, !DIExpression(), !1140)
  %3 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1141
  %4 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %3, i32 %1, !dbg !1142
    #dbg_value(ptr addrspace(271) %4, !1139, !DIExpression(), !1140)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1143
  tail call void @StgHaze_UpdateClut(ptr noundef %5, i32 poison, i32 noundef %1) #14, !dbg !1144
  %6 = tail call ptr @Battle_GetWork() #12, !dbg !1145
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 6640, !dbg !1147
  %8 = load i64, ptr %7, align 8, !dbg !1147
  %9 = and i64 %8, 256, !dbg !1148
  %10 = icmp eq i64 %9, 0, !dbg !1149
  br i1 %10, label %11, label %12, !dbg !1150

11:                                               ; preds = %2
  tail call void @StgHaze_Step(ptr noundef %5, i32 noundef %0, i32 poison) #14, !dbg !1151
  br label %12, !dbg !1153

12:                                               ; preds = %11, %2
  tail call void @StgHaze_Draw(ptr noundef %5, i32 noundef %0, i32 noundef %1) #14, !dbg !1154
  ret void, !dbg !1155
}

; Function Attrs: noimplicitfloat
declare !dbg !1156 dso_local ptr @Battle_GetWork() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_DrawAll() local_unnamed_addr #2 !dbg !1313 {
  %1 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1314
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1316
  br i1 %2, label %3, label %13, !dbg !1317

3:                                                ; preds = %0
    #dbg_value(i32 0, !1137, !DIExpression(), !1318)
    #dbg_value(i32 0, !1138, !DIExpression(), !1318)
  %4 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1321
    #dbg_value(ptr addrspace(271) %4, !1139, !DIExpression(), !1318)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1322
  tail call void @StgHaze_UpdateClut(ptr noundef %5, i32 poison, i32 noundef 0) #14, !dbg !1323
  %6 = tail call ptr @Battle_GetWork() #12, !dbg !1324
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 6640, !dbg !1325
  %8 = load i64, ptr %7, align 8, !dbg !1325
  %9 = and i64 %8, 256, !dbg !1326
  %10 = icmp eq i64 %9, 0, !dbg !1327
  br i1 %10, label %11, label %12, !dbg !1328

11:                                               ; preds = %3
  tail call void @StgHaze_Step(ptr noundef %5, i32 noundef 0, i32 poison) #14, !dbg !1329
  br label %12, !dbg !1330

12:                                               ; preds = %3, %11
  tail call void @StgHaze_Draw(ptr noundef %5, i32 noundef 0, i32 noundef 0) #14, !dbg !1331
  br label %85, !dbg !1332

13:                                               ; preds = %0
  %14 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !1333
  %15 = icmp eq i32 %14, 0, !dbg !1335
  br i1 %15, label %69, label %16, !dbg !1336

16:                                               ; preds = %13
  %17 = tail call i32 @DemoCam_IsActive() #12, !dbg !1337
  %18 = icmp eq i32 %17, 0, !dbg !1340
  br i1 %18, label %29, label %19, !dbg !1341

19:                                               ; preds = %16
    #dbg_value(i32 0, !1137, !DIExpression(), !1342)
    #dbg_value(i32 0, !1138, !DIExpression(), !1342)
  %20 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1345
    #dbg_value(ptr addrspace(271) %20, !1139, !DIExpression(), !1342)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1346
  tail call void @StgHaze_UpdateClut(ptr noundef %21, i32 poison, i32 noundef 0) #14, !dbg !1347
  %22 = tail call ptr @Battle_GetWork() #12, !dbg !1348
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 6640, !dbg !1349
  %24 = load i64, ptr %23, align 8, !dbg !1349
  %25 = and i64 %24, 256, !dbg !1350
  %26 = icmp eq i64 %25, 0, !dbg !1351
  br i1 %26, label %27, label %28, !dbg !1352

27:                                               ; preds = %19
  tail call void @StgHaze_Step(ptr noundef %21, i32 noundef 0, i32 poison) #14, !dbg !1353
  br label %28, !dbg !1354

28:                                               ; preds = %19, %27
  tail call void @StgHaze_Draw(ptr noundef %21, i32 noundef 0, i32 noundef 0) #14, !dbg !1355
  br label %85, !dbg !1356

29:                                               ; preds = %16
  %30 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1357
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 3136, !dbg !1359
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 16, !dbg !1359
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 640, !dbg !1360
  %34 = load i32, ptr addrspace(271) %33, align 16, !dbg !1360
  %35 = icmp eq i32 %34, 0, !dbg !1361
  br i1 %35, label %36, label %49, !dbg !1362

36:                                               ; preds = %29
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 644, !dbg !1363
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1363
    #dbg_value(i32 0, !1137, !DIExpression(), !1365)
    #dbg_value(i32 %38, !1138, !DIExpression(), !1365)
  %39 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1367
  %40 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %39, i32 %38, !dbg !1368
    #dbg_value(ptr addrspace(271) %40, !1139, !DIExpression(), !1365)
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1369
  tail call void @StgHaze_UpdateClut(ptr noundef %41, i32 poison, i32 noundef %38) #14, !dbg !1370
  %42 = tail call ptr @Battle_GetWork() #12, !dbg !1371
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 6640, !dbg !1372
  %44 = load i64, ptr %43, align 8, !dbg !1372
  %45 = and i64 %44, 256, !dbg !1373
  %46 = icmp eq i64 %45, 0, !dbg !1374
  br i1 %46, label %47, label %48, !dbg !1375

47:                                               ; preds = %36
  tail call void @StgHaze_Step(ptr noundef %41, i32 noundef 0, i32 poison) #14, !dbg !1376
  br label %48, !dbg !1377

48:                                               ; preds = %36, %47
  tail call void @StgHaze_Draw(ptr noundef %41, i32 noundef 0, i32 noundef %38) #14, !dbg !1378
  br label %85, !dbg !1379

49:                                               ; preds = %29
    #dbg_value(i32 1, !1137, !DIExpression(), !1380)
    #dbg_value(i32 0, !1138, !DIExpression(), !1380)
  %50 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1383
    #dbg_value(ptr addrspace(271) %50, !1139, !DIExpression(), !1380)
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1384
  tail call void @StgHaze_UpdateClut(ptr noundef %51, i32 poison, i32 noundef 0) #14, !dbg !1385
  %52 = tail call ptr @Battle_GetWork() #12, !dbg !1386
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 6640, !dbg !1387
  %54 = load i64, ptr %53, align 8, !dbg !1387
  %55 = and i64 %54, 256, !dbg !1388
  %56 = icmp eq i64 %55, 0, !dbg !1389
  br i1 %56, label %57, label %58, !dbg !1390

57:                                               ; preds = %49
  tail call void @StgHaze_Step(ptr noundef %51, i32 noundef 1, i32 poison) #14, !dbg !1391
  br label %58, !dbg !1392

58:                                               ; preds = %49, %57
  tail call void @StgHaze_Draw(ptr noundef %51, i32 noundef 1, i32 noundef 0) #14, !dbg !1393
    #dbg_value(i32 1, !1137, !DIExpression(), !1394)
    #dbg_value(i32 1, !1138, !DIExpression(), !1394)
  %59 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1396
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 5504, !dbg !1397
    #dbg_value(ptr addrspace(271) %60, !1139, !DIExpression(), !1394)
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1398
  tail call void @StgHaze_UpdateClut(ptr noundef %61, i32 poison, i32 noundef 1) #14, !dbg !1399
  %62 = tail call ptr @Battle_GetWork() #12, !dbg !1400
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 6640, !dbg !1401
  %64 = load i64, ptr %63, align 8, !dbg !1401
  %65 = and i64 %64, 256, !dbg !1402
  %66 = icmp eq i64 %65, 0, !dbg !1403
  br i1 %66, label %67, label %68, !dbg !1404

67:                                               ; preds = %58
  tail call void @StgHaze_Step(ptr noundef %61, i32 noundef 1, i32 poison) #14, !dbg !1405
  br label %68, !dbg !1406

68:                                               ; preds = %58, %67
  tail call void @StgHaze_Draw(ptr noundef %61, i32 noundef 1, i32 noundef 1) #14, !dbg !1407
  br label %85

69:                                               ; preds = %13
  %70 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1408
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 3136, !dbg !1410
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 16, !dbg !1410
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 644, !dbg !1411
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1411
    #dbg_value(i32 0, !1137, !DIExpression(), !1412)
    #dbg_value(i32 %74, !1138, !DIExpression(), !1412)
  %75 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1414
  %76 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %75, i32 %74, !dbg !1415
    #dbg_value(ptr addrspace(271) %76, !1139, !DIExpression(), !1412)
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1416
  tail call void @StgHaze_UpdateClut(ptr noundef %77, i32 poison, i32 noundef %74) #14, !dbg !1417
  %78 = tail call ptr @Battle_GetWork() #12, !dbg !1418
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 6640, !dbg !1419
  %80 = load i64, ptr %79, align 8, !dbg !1419
  %81 = and i64 %80, 256, !dbg !1420
  %82 = icmp eq i64 %81, 0, !dbg !1421
  br i1 %82, label %83, label %84, !dbg !1422

83:                                               ; preds = %69
  tail call void @StgHaze_Step(ptr noundef %77, i32 noundef 0, i32 poison) #14, !dbg !1423
  br label %84, !dbg !1424

84:                                               ; preds = %69, %83
  tail call void @StgHaze_Draw(ptr noundef %77, i32 noundef 0, i32 noundef %74) #14, !dbg !1425
  br label %85

85:                                               ; preds = %28, %68, %48, %12, %84
  ret void, !dbg !1426
}

; Function Attrs: noimplicitfloat
declare !dbg !1427 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1430 dso_local i32 @DemoCam_IsActive() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_SetParams(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !1432 {
    #dbg_value(ptr %0, !1453, !DIExpression(), !1457)
    #dbg_value(ptr addrspace(271) poison, !1454, !DIExpression(), !1457)
  %2 = icmp eq ptr %0, null, !dbg !1458
  br i1 %2, label %3, label %17, !dbg !1460

3:                                                ; preds = %1
  %4 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1461
    #dbg_value(ptr addrspace(271) %4, !1454, !DIExpression(), !1457)
    #dbg_value(i32 0, !1455, !DIExpression(), !1457)
    #dbg_value(ptr addrspace(271) %4, !1454, !DIExpression(), !1457)
    #dbg_value(i32 0, !1455, !DIExpression(), !1457)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5248, !dbg !1462
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1466
  tail call void @Vec4_Set(ptr noundef %6, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.280000e+02, float noundef 1.000000e+00) #12, !dbg !1467
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5312, !dbg !1468
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1469
  tail call void @Vec4_Set(ptr noundef %8, float noundef 2.000000e+02, float noundef 0.000000e+00, float noundef 1.280000e+02, float noundef 1.000000e+00) #12, !dbg !1470
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5376, !dbg !1471
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1472
  tail call void @Vec4_Set(ptr noundef %10, float noundef 2.550000e+02, float noundef 0.000000e+00, float noundef 2.550000e+02, float noundef 1.000000e+00) #12, !dbg !1473
    #dbg_value(i32 1, !1455, !DIExpression(), !1457)
    #dbg_value(ptr addrspace(271) %4, !1454, !DIExpression(DW_OP_plus_uconst, 5504, DW_OP_stack_value), !1457)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10752, !dbg !1462
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1466
  tail call void @Vec4_Set(ptr noundef %12, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.280000e+02, float noundef 1.000000e+00) #12, !dbg !1467
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10816, !dbg !1468
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1469
  tail call void @Vec4_Set(ptr noundef %14, float noundef 2.000000e+02, float noundef 0.000000e+00, float noundef 1.280000e+02, float noundef 1.000000e+00) #12, !dbg !1470
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10880, !dbg !1471
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1472
  tail call void @Vec4_Set(ptr noundef %16, float noundef 2.550000e+02, float noundef 0.000000e+00, float noundef 2.550000e+02, float noundef 1.000000e+00) #12, !dbg !1473
    #dbg_value(i32 2, !1455, !DIExpression(), !1457)
    #dbg_value(ptr addrspace(271) %4, !1454, !DIExpression(DW_OP_plus_uconst, 11008, DW_OP_stack_value), !1457)
  br label %126, !dbg !1474

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1475
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !1477
    #dbg_value(ptr addrspace(271) %19, !1456, !DIExpression(), !1457)
    #dbg_value(i32 0, !1455, !DIExpression(), !1457)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 14
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 15
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 17
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 18
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 1
    #dbg_value(i32 0, !1455, !DIExpression(), !1457)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 2
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 3
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 5
    #dbg_value(i32 0, !1455, !DIExpression(), !1457)
  %32 = load i8, ptr %20, align 2, !dbg !1478
  %33 = zext i8 %32 to i32, !dbg !1481
  %34 = load i8, ptr %21, align 1, !dbg !1482
  %35 = zext i8 %34 to i32, !dbg !1483
    #dbg_value(i32 0, !1484, !DIExpression(), !1489)
    #dbg_value(i32 %33, !1487, !DIExpression(), !1489)
    #dbg_value(i32 %35, !1488, !DIExpression(), !1489)
  %36 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1491
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 5216, !dbg !1492
  store i32 %33, ptr addrspace(271) %37, align 4, !dbg !1493
  %38 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1494
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 5220, !dbg !1495
  store i32 %35, ptr addrspace(271) %39, align 4, !dbg !1496
  %40 = load i8, ptr %22, align 4, !dbg !1497
  %41 = zext i8 %40 to i32, !dbg !1498
  %42 = load i8, ptr %23, align 1, !dbg !1499
  %43 = zext i8 %42 to i32, !dbg !1500
    #dbg_value(i32 0, !1501, !DIExpression(), !1506)
    #dbg_value(i32 %41, !1504, !DIExpression(), !1506)
    #dbg_value(i32 %43, !1505, !DIExpression(), !1506)
  %44 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1508
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 5224, !dbg !1509
  store i32 %41, ptr addrspace(271) %45, align 4, !dbg !1510
  %46 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1511
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 5228, !dbg !1512
  store i32 %43, ptr addrspace(271) %47, align 4, !dbg !1513
  %48 = load i32, ptr %24, align 4, !dbg !1514
    #dbg_value(i32 0, !1515, !DIExpression(), !1524)
    #dbg_value(i8 poison, !1520, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1524)
    #dbg_value(i8 poison, !1521, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1524)
    #dbg_value(i8 poison, !1522, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1524)
    #dbg_value(i8 poison, !1523, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1524)
  %49 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1526
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 5232, !dbg !1527
  store i32 %48, ptr addrspace(271) %50, align 4, !dbg !1528
  %51 = load i8, ptr %25, align 2, !dbg !1529
  %52 = zext i8 %51 to i32, !dbg !1530
  %53 = load float, ptr %26, align 4, !dbg !1531
    #dbg_value(i32 0, !1532, !DIExpression(), !1539)
    #dbg_value(i32 %52, !1537, !DIExpression(), !1539)
    #dbg_value(float %53, !1538, !DIExpression(), !1539)
  %54 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1541
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 5236, !dbg !1542
  store i32 %52, ptr addrspace(271) %55, align 4, !dbg !1543
  %56 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1544
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 5244, !dbg !1545
  store float %53, ptr addrspace(271) %57, align 4, !dbg !1546
  %58 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1547
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 5248, !dbg !1548
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !1549
  %61 = load i8, ptr addrspace(271) %19, align 4, !dbg !1550
  %62 = uitofp i8 %61 to float, !dbg !1550
  %63 = load i8, ptr addrspace(271) %27, align 1, !dbg !1551
  %64 = uitofp i8 %63 to float, !dbg !1551
  tail call void @Vec4_Set(ptr noundef %60, float noundef %62, float noundef 0.000000e+00, float noundef %64, float noundef 1.000000e+00) #12, !dbg !1552
  %65 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1553
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 5312, !dbg !1553
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1554
  %68 = load i8, ptr addrspace(271) %28, align 2, !dbg !1555
  %69 = uitofp i8 %68 to float, !dbg !1555
  %70 = load i8, ptr addrspace(271) %29, align 1, !dbg !1556
  %71 = uitofp i8 %70 to float, !dbg !1556
  tail call void @Vec4_Set(ptr noundef %67, float noundef %69, float noundef 0.000000e+00, float noundef %71, float noundef 1.000000e+00) #12, !dbg !1557
  %72 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1558
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 5376, !dbg !1558
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !1559
  %75 = load i8, ptr addrspace(271) %30, align 4, !dbg !1560
  %76 = uitofp i8 %75 to float, !dbg !1560
  %77 = load i8, ptr addrspace(271) %31, align 1, !dbg !1561
  %78 = uitofp i8 %77 to float, !dbg !1561
  tail call void @Vec4_Set(ptr noundef %74, float noundef %76, float noundef 0.000000e+00, float noundef %78, float noundef 1.000000e+00) #12, !dbg !1562
    #dbg_value(i32 1, !1455, !DIExpression(), !1457)
  %79 = load i8, ptr %20, align 2, !dbg !1478
  %80 = zext i8 %79 to i32, !dbg !1481
  %81 = load i8, ptr %21, align 1, !dbg !1482
  %82 = zext i8 %81 to i32, !dbg !1483
    #dbg_value(i32 1, !1484, !DIExpression(), !1489)
    #dbg_value(i32 %80, !1487, !DIExpression(), !1489)
    #dbg_value(i32 %82, !1488, !DIExpression(), !1489)
  %83 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1491
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 10720, !dbg !1492
  store i32 %80, ptr addrspace(271) %84, align 4, !dbg !1563
  %85 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1494
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 10724, !dbg !1495
  store i32 %82, ptr addrspace(271) %86, align 4, !dbg !1564
  %87 = load i8, ptr %22, align 4, !dbg !1497
  %88 = zext i8 %87 to i32, !dbg !1498
  %89 = load i8, ptr %23, align 1, !dbg !1499
  %90 = zext i8 %89 to i32, !dbg !1500
    #dbg_value(i32 1, !1501, !DIExpression(), !1506)
    #dbg_value(i32 %88, !1504, !DIExpression(), !1506)
    #dbg_value(i32 %90, !1505, !DIExpression(), !1506)
  %91 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1508
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 10728, !dbg !1509
  store i32 %88, ptr addrspace(271) %92, align 4, !dbg !1565
  %93 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1511
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 10732, !dbg !1512
  store i32 %90, ptr addrspace(271) %94, align 4, !dbg !1566
  %95 = load i32, ptr %24, align 4, !dbg !1514
    #dbg_value(i32 1, !1515, !DIExpression(), !1524)
  %96 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1526
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 10736, !dbg !1527
  store i32 %95, ptr addrspace(271) %97, align 4, !dbg !1567
  %98 = load i8, ptr %25, align 2, !dbg !1529
  %99 = zext i8 %98 to i32, !dbg !1530
  %100 = load float, ptr %26, align 4, !dbg !1531
    #dbg_value(i32 1, !1532, !DIExpression(), !1539)
    #dbg_value(i32 %99, !1537, !DIExpression(), !1539)
    #dbg_value(float %100, !1538, !DIExpression(), !1539)
  %101 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1541
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 10740, !dbg !1542
  store i32 %99, ptr addrspace(271) %102, align 4, !dbg !1568
  %103 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1544
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 10748, !dbg !1545
  store float %100, ptr addrspace(271) %104, align 4, !dbg !1569
  %105 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1547
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 5248, !dbg !1548
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !1549
  %108 = load i8, ptr addrspace(271) %19, align 4, !dbg !1550
  %109 = uitofp i8 %108 to float, !dbg !1550
  %110 = load i8, ptr addrspace(271) %27, align 1, !dbg !1551
  %111 = uitofp i8 %110 to float, !dbg !1551
  tail call void @Vec4_Set(ptr noundef %107, float noundef %109, float noundef 0.000000e+00, float noundef %111, float noundef 1.000000e+00) #12, !dbg !1552
  %112 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1553
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 5312, !dbg !1553
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !1554
  %115 = load i8, ptr addrspace(271) %28, align 2, !dbg !1555
  %116 = uitofp i8 %115 to float, !dbg !1555
  %117 = load i8, ptr addrspace(271) %29, align 1, !dbg !1556
  %118 = uitofp i8 %117 to float, !dbg !1556
  tail call void @Vec4_Set(ptr noundef %114, float noundef %116, float noundef 0.000000e+00, float noundef %118, float noundef 1.000000e+00) #12, !dbg !1557
  %119 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1558
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 5376, !dbg !1558
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1559
  %122 = load i8, ptr addrspace(271) %30, align 4, !dbg !1560
  %123 = uitofp i8 %122 to float, !dbg !1560
  %124 = load i8, ptr addrspace(271) %31, align 1, !dbg !1561
  %125 = uitofp i8 %124 to float, !dbg !1561
  tail call void @Vec4_Set(ptr noundef %121, float noundef %123, float noundef 0.000000e+00, float noundef %125, float noundef 1.000000e+00) #12, !dbg !1562
    #dbg_value(i32 2, !1455, !DIExpression(), !1457)
  br label %126, !dbg !1474

126:                                              ; preds = %17, %3
  ret void, !dbg !1474
}

; Function Attrs: noimplicitfloat
declare !dbg !1570 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgHaze_SetGrid(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1485 {
    #dbg_value(i32 %0, !1484, !DIExpression(), !1573)
    #dbg_value(i32 %1, !1487, !DIExpression(), !1573)
    #dbg_value(i32 %2, !1488, !DIExpression(), !1573)
  %4 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1574
  %5 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %4, i32 %0, !dbg !1574
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 5216, !dbg !1575
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !1576
  %7 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1577
  %8 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %7, i32 %0, !dbg !1577
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 5220, !dbg !1578
  store i32 %2, ptr addrspace(271) %9, align 4, !dbg !1579
  ret void, !dbg !1580
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgHaze_SetAmplitude(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1502 {
    #dbg_value(i32 %0, !1501, !DIExpression(), !1581)
    #dbg_value(i32 %1, !1504, !DIExpression(), !1581)
    #dbg_value(i32 %2, !1505, !DIExpression(), !1581)
  %4 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1582
  %5 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %4, i32 %0, !dbg !1582
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 5224, !dbg !1583
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !1584
  %7 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1585
  %8 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %7, i32 %0, !dbg !1585
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 5228, !dbg !1586
  store i32 %2, ptr addrspace(271) %9, align 4, !dbg !1587
  ret void, !dbg !1588
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgHaze_SetColor(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !1516 {
    #dbg_value(i32 %0, !1515, !DIExpression(), !1589)
    #dbg_value(i32 %1, !1520, !DIExpression(), !1589)
    #dbg_value(i32 %2, !1521, !DIExpression(), !1589)
    #dbg_value(i32 %3, !1522, !DIExpression(), !1589)
    #dbg_value(i32 %4, !1523, !DIExpression(), !1589)
  %6 = shl i32 %2, 8, !dbg !1590
  %7 = or i32 %6, %1, !dbg !1591
  %8 = shl i32 %3, 16, !dbg !1592
  %9 = or i32 %7, %8, !dbg !1593
  %10 = shl i32 %4, 24, !dbg !1594
  %11 = or i32 %9, %10, !dbg !1595
  %12 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1596
  %13 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %12, i32 %0, !dbg !1596
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 5232, !dbg !1597
  store i32 %11, ptr addrspace(271) %14, align 4, !dbg !1598
  ret void, !dbg !1599
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgHaze_SetSpeed(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !1533 {
    #dbg_value(i32 %0, !1532, !DIExpression(), !1600)
    #dbg_value(i32 %1, !1537, !DIExpression(), !1600)
    #dbg_value(float %2, !1538, !DIExpression(), !1600)
  %4 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1601
  %5 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %4, i32 %0, !dbg !1601
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 5236, !dbg !1602
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !1603
  %7 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1604
  %8 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %7, i32 %0, !dbg !1604
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 5244, !dbg !1605
  store float %2, ptr addrspace(271) %9, align 4, !dbg !1606
  ret void, !dbg !1607
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @StgHaze_GetCurve(i32 noundef %0) local_unnamed_addr #1 !dbg !1608 {
    #dbg_value(i32 %0, !1612, !DIExpression(), !1613)
  %2 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1614
  %3 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %2, i32 %0, !dbg !1614
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5248, !dbg !1615
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1616
  ret ptr %5, !dbg !1617
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgHaze_RebuildClut(i32 noundef %0) local_unnamed_addr #2 !dbg !1618 {
    #dbg_value(i32 %0, !1622, !DIExpression(), !1623)
  %2 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1624
  %3 = getelementptr inbounds %struct.StgHaze, ptr addrspace(271) %2, i32 %0, !dbg !1624
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1625
  tail call void @StgHaze_UpdateClut(ptr noundef %4, i32 poison, i32 noundef 0) #14, !dbg !1626
  ret void, !dbg !1627
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgFx_SetDisabled(i32 noundef %0) local_unnamed_addr #0 !dbg !1628 {
    #dbg_value(i32 %0, !1630, !DIExpression(), !1631)
  %2 = load ptr addrspace(271), ptr @gStgFx, align 4, !dbg !1632
  store i32 %0, ptr addrspace(271) %2, align 4, !dbg !1633
  ret void, !dbg !1634
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFx_Reset() local_unnamed_addr #2 !dbg !1635 {
  %1 = load ptr addrspace(271), ptr @gStgFx, align 4, !dbg !1636
  store i32 0, ptr addrspace(271) %1, align 4, !dbg !1637
  %2 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1638
    #dbg_value(ptr addrspace(271) %2, !741, !DIExpression(), !1640)
    #dbg_value(i32 0, !743, !DIExpression(), !1640)
    #dbg_value(i32 0, !743, !DIExpression(), !1640)
    #dbg_value(ptr addrspace(271) %2, !741, !DIExpression(), !1640)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5216, !dbg !1641
  store i32 20, ptr addrspace(271) %3, align 4, !dbg !1642
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5220, !dbg !1643
  store i32 50, ptr addrspace(271) %4, align 4, !dbg !1644
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5224, !dbg !1645
  store i32 128, ptr addrspace(271) %5, align 4, !dbg !1646
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5228, !dbg !1647
  store i32 128, ptr addrspace(271) %6, align 4, !dbg !1648
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5232, !dbg !1649
  store i32 -2139062144, ptr addrspace(271) %7, align 4, !dbg !1650
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5236, !dbg !1651
  store i32 1, ptr addrspace(271) %8, align 4, !dbg !1652
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5240, !dbg !1653
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !1654
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5244, !dbg !1655
  store float 0x3FB9999980000000, ptr addrspace(271) %10, align 4, !dbg !1656
    #dbg_value(i32 1, !743, !DIExpression(), !1640)
    #dbg_value(ptr addrspace(271) %2, !741, !DIExpression(DW_OP_plus_uconst, 5504, DW_OP_stack_value), !1640)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10720, !dbg !1641
  store i32 20, ptr addrspace(271) %11, align 4, !dbg !1657
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10724, !dbg !1643
  store i32 50, ptr addrspace(271) %12, align 4, !dbg !1658
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10728, !dbg !1645
  store i32 128, ptr addrspace(271) %13, align 4, !dbg !1659
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10732, !dbg !1647
  store i32 128, ptr addrspace(271) %14, align 4, !dbg !1660
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10736, !dbg !1649
  store i32 -2139062144, ptr addrspace(271) %15, align 4, !dbg !1661
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10740, !dbg !1651
  store i32 1, ptr addrspace(271) %16, align 4, !dbg !1662
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10744, !dbg !1653
  store i32 0, ptr addrspace(271) %17, align 4, !dbg !1663
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10748, !dbg !1655
  store float 0x3FB9999980000000, ptr addrspace(271) %18, align 4, !dbg !1664
    #dbg_value(i32 2, !743, !DIExpression(), !1640)
    #dbg_value(ptr addrspace(271) %2, !741, !DIExpression(DW_OP_plus_uconst, 11008, DW_OP_stack_value), !1640)
  %19 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1665
    #dbg_value(ptr addrspace(271) %19, !1668, !DIExpression(), !1687)
    #dbg_value(i32 0, !1685, !DIExpression(), !1687)
    #dbg_value(i32 0, !1685, !DIExpression(), !1687)
    #dbg_value(ptr addrspace(271) %19, !1668, !DIExpression(), !1687)
  store i32 0, ptr addrspace(271) %19, align 8, !dbg !1688
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !1691
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1692
  tail call void @Vec4_Set(ptr noundef %21, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !1693
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 36, !dbg !1694
  store i32 3, ptr addrspace(271) %22, align 4, !dbg !1695
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !1696
  store float 2.000000e+00, ptr addrspace(271) %23, align 8, !dbg !1697
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 40, !dbg !1698
  store float 2.000000e+00, ptr addrspace(271) %24, align 8, !dbg !1699
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 44, !dbg !1700
  store float 2.000000e+00, ptr addrspace(271) %25, align 4, !dbg !1701
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 64, !dbg !1702
  store i32 1, ptr addrspace(271) %26, align 8, !dbg !1703
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 80, !dbg !1704
    #dbg_value(ptr addrspace(271) %27, !1668, !DIExpression(), !1687)
    #dbg_value(i32 0, !1705, !DIExpression(), !1714)
    #dbg_value(i8 -128, !1710, !DIExpression(), !1714)
    #dbg_value(i8 -128, !1711, !DIExpression(), !1714)
    #dbg_value(i8 -128, !1712, !DIExpression(), !1714)
    #dbg_value(i8 0, !1713, !DIExpression(), !1714)
    #dbg_value(i32 0, !1716, !DIExpression(), !1722)
    #dbg_value(i32 8421504, !1721, !DIExpression(), !1722)
  %28 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1724
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 48, !dbg !1725
  store i32 8421504, ptr addrspace(271) %29, align 8, !dbg !1726
    #dbg_value(i32 0, !1727, !DIExpression(), !1734)
    #dbg_value(i8 -128, !1730, !DIExpression(), !1734)
    #dbg_value(i8 -128, !1731, !DIExpression(), !1734)
    #dbg_value(i8 -128, !1732, !DIExpression(), !1734)
    #dbg_value(i8 0, !1733, !DIExpression(), !1734)
    #dbg_value(i32 0, !1736, !DIExpression(), !1740)
    #dbg_value(i32 8421504, !1739, !DIExpression(), !1740)
  %30 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1742
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 52, !dbg !1743
  store i32 8421504, ptr addrspace(271) %31, align 4, !dbg !1744
    #dbg_value(i32 0, !1745, !DIExpression(), !1752)
    #dbg_value(i8 -128, !1748, !DIExpression(), !1752)
    #dbg_value(i8 -128, !1749, !DIExpression(), !1752)
    #dbg_value(i8 -128, !1750, !DIExpression(), !1752)
    #dbg_value(i8 0, !1751, !DIExpression(), !1752)
    #dbg_value(i32 0, !1754, !DIExpression(), !1758)
    #dbg_value(i32 8421504, !1757, !DIExpression(), !1758)
  %32 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1760
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 56, !dbg !1761
  store i32 8421504, ptr addrspace(271) %33, align 8, !dbg !1762
    #dbg_value(i32 0, !1763, !DIExpression(), !1770)
    #dbg_value(i8 -128, !1766, !DIExpression(), !1770)
    #dbg_value(i8 -128, !1767, !DIExpression(), !1770)
    #dbg_value(i8 -128, !1768, !DIExpression(), !1770)
    #dbg_value(i8 0, !1769, !DIExpression(), !1770)
    #dbg_value(i32 0, !1772, !DIExpression(), !1776)
    #dbg_value(i32 8421504, !1775, !DIExpression(), !1776)
  %34 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1778
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 60, !dbg !1779
  store i32 8421504, ptr addrspace(271) %35, align 4, !dbg !1780
    #dbg_value(i32 1, !1685, !DIExpression(), !1687)
  store i32 0, ptr addrspace(271) %27, align 8, !dbg !1781
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !1691
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1692
  tail call void @Vec4_Set(ptr noundef %37, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !1693
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 116, !dbg !1694
  store i32 3, ptr addrspace(271) %38, align 4, !dbg !1782
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 112, !dbg !1696
  store float 2.000000e+00, ptr addrspace(271) %39, align 8, !dbg !1783
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 120, !dbg !1698
  store float 2.000000e+00, ptr addrspace(271) %40, align 8, !dbg !1784
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 124, !dbg !1700
  store float 2.000000e+00, ptr addrspace(271) %41, align 4, !dbg !1785
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 144, !dbg !1702
  store i32 1, ptr addrspace(271) %42, align 8, !dbg !1786
    #dbg_value(ptr addrspace(271) %27, !1668, !DIExpression(DW_OP_plus_uconst, 80, DW_OP_stack_value), !1687)
    #dbg_value(i32 1, !1705, !DIExpression(), !1714)
    #dbg_value(i32 1, !1716, !DIExpression(), !1722)
  %43 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1724
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 128, !dbg !1725
  store i32 8421504, ptr addrspace(271) %44, align 8, !dbg !1787
    #dbg_value(i32 1, !1727, !DIExpression(), !1734)
    #dbg_value(i32 1, !1736, !DIExpression(), !1740)
  %45 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1742
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 132, !dbg !1743
  store i32 8421504, ptr addrspace(271) %46, align 4, !dbg !1788
    #dbg_value(i32 1, !1745, !DIExpression(), !1752)
    #dbg_value(i32 1, !1754, !DIExpression(), !1758)
  %47 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1760
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 136, !dbg !1761
  store i32 8421504, ptr addrspace(271) %48, align 8, !dbg !1789
    #dbg_value(i32 1, !1763, !DIExpression(), !1770)
    #dbg_value(i32 1, !1772, !DIExpression(), !1776)
  %49 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1778
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 140, !dbg !1779
  store i32 8421504, ptr addrspace(271) %50, align 4, !dbg !1790
    #dbg_value(i32 2, !1685, !DIExpression(), !1687)
  tail call void @ScrXfade_Reset() #12, !dbg !1791
  tail call void @StgFog_ResetColor() #12, !dbg !1792
  tail call void @ScrWarp_Reset() #12, !dbg !1793
  tail call void @StgDepthTint_Rebuild() #12, !dbg !1794
  tail call void @StgGlare_Reset() #12, !dbg !1795
  tail call void @GfxLens_Clear() #12, !dbg !1796
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !1797, !DIExpression(), !1836)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 384), align 4, !dbg !1838
    #dbg_value(i32 0, !1800, !DIExpression(), !1836)
    #dbg_value(i32 0, !1800, !DIExpression(), !1836)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !1801, !DIExpression(), !1839)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !1840
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 64) to ptr)) #12, !dbg !1841
    #dbg_value(i32 1, !1800, !DIExpression(), !1836)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 96), !1801, !DIExpression(), !1839)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !1842
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 160) to ptr)) #12, !dbg !1841
    #dbg_value(i32 2, !1800, !DIExpression(), !1836)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 192), !1801, !DIExpression(), !1839)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !1843
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 256) to ptr)) #12, !dbg !1841
    #dbg_value(i32 3, !1800, !DIExpression(), !1836)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 288), !1801, !DIExpression(), !1839)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !1844
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 352) to ptr)) #12, !dbg !1841
    #dbg_value(i32 4, !1800, !DIExpression(), !1836)
  %51 = tail call ptr @BtlStage_GetListA0() #12, !dbg !1845
  tail call void @StgHaze_SetParams(ptr noundef %51) #14, !dbg !1846
  %52 = tail call ptr @BtlStage_GetList50() #12, !dbg !1847
  tail call void @StgFog_SetParams(ptr noundef %52) #12, !dbg !1848
  tail call void @StgDepthTint_LoadParams() #12, !dbg !1849
  tail call void @GfxWater_LoadStageColor() #12, !dbg !1850
  tail call void @StgGlare_LoadParams() #12, !dbg !1851
  ret void, !dbg !1852
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgBlur_Reset() local_unnamed_addr #2 !dbg !1666 {
  %1 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1853
    #dbg_value(ptr addrspace(271) %1, !1668, !DIExpression(), !1854)
    #dbg_value(i32 0, !1685, !DIExpression(), !1854)
    #dbg_value(i32 0, !1685, !DIExpression(), !1854)
    #dbg_value(ptr addrspace(271) %1, !1668, !DIExpression(), !1854)
  store i32 0, ptr addrspace(271) %1, align 8, !dbg !1855
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !1856
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1857
  tail call void @Vec4_Set(ptr noundef %3, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !1858
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1859
  store i32 3, ptr addrspace(271) %4, align 4, !dbg !1860
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 32, !dbg !1861
  store float 2.000000e+00, ptr addrspace(271) %5, align 8, !dbg !1862
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !1863
  store float 2.000000e+00, ptr addrspace(271) %6, align 8, !dbg !1864
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 44, !dbg !1865
  store float 2.000000e+00, ptr addrspace(271) %7, align 4, !dbg !1866
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !1867
  store i32 1, ptr addrspace(271) %8, align 8, !dbg !1868
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 80, !dbg !1869
    #dbg_value(ptr addrspace(271) %9, !1668, !DIExpression(), !1854)
    #dbg_value(i32 0, !1705, !DIExpression(), !1870)
    #dbg_value(i8 -128, !1710, !DIExpression(), !1870)
    #dbg_value(i8 -128, !1711, !DIExpression(), !1870)
    #dbg_value(i8 -128, !1712, !DIExpression(), !1870)
    #dbg_value(i8 0, !1713, !DIExpression(), !1870)
    #dbg_value(i32 0, !1716, !DIExpression(), !1872)
    #dbg_value(i32 8421504, !1721, !DIExpression(), !1872)
  %10 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1874
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !1875
  store i32 8421504, ptr addrspace(271) %11, align 8, !dbg !1876
    #dbg_value(i32 0, !1727, !DIExpression(), !1877)
    #dbg_value(i8 -128, !1730, !DIExpression(), !1877)
    #dbg_value(i8 -128, !1731, !DIExpression(), !1877)
    #dbg_value(i8 -128, !1732, !DIExpression(), !1877)
    #dbg_value(i8 0, !1733, !DIExpression(), !1877)
    #dbg_value(i32 0, !1736, !DIExpression(), !1879)
    #dbg_value(i32 8421504, !1739, !DIExpression(), !1879)
  %12 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1881
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 52, !dbg !1882
  store i32 8421504, ptr addrspace(271) %13, align 4, !dbg !1883
    #dbg_value(i32 0, !1745, !DIExpression(), !1884)
    #dbg_value(i8 -128, !1748, !DIExpression(), !1884)
    #dbg_value(i8 -128, !1749, !DIExpression(), !1884)
    #dbg_value(i8 -128, !1750, !DIExpression(), !1884)
    #dbg_value(i8 0, !1751, !DIExpression(), !1884)
    #dbg_value(i32 0, !1754, !DIExpression(), !1886)
    #dbg_value(i32 8421504, !1757, !DIExpression(), !1886)
  %14 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1888
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !1889
  store i32 8421504, ptr addrspace(271) %15, align 8, !dbg !1890
    #dbg_value(i32 0, !1763, !DIExpression(), !1891)
    #dbg_value(i8 -128, !1766, !DIExpression(), !1891)
    #dbg_value(i8 -128, !1767, !DIExpression(), !1891)
    #dbg_value(i8 -128, !1768, !DIExpression(), !1891)
    #dbg_value(i8 0, !1769, !DIExpression(), !1891)
    #dbg_value(i32 0, !1772, !DIExpression(), !1893)
    #dbg_value(i32 8421504, !1775, !DIExpression(), !1893)
  %16 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1895
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 60, !dbg !1896
  store i32 8421504, ptr addrspace(271) %17, align 4, !dbg !1897
    #dbg_value(i32 1, !1685, !DIExpression(), !1854)
  store i32 0, ptr addrspace(271) %9, align 8, !dbg !1898
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 96, !dbg !1856
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1857
  tail call void @Vec4_Set(ptr noundef %19, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !1858
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 116, !dbg !1859
  store i32 3, ptr addrspace(271) %20, align 4, !dbg !1899
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 112, !dbg !1861
  store float 2.000000e+00, ptr addrspace(271) %21, align 8, !dbg !1900
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 120, !dbg !1863
  store float 2.000000e+00, ptr addrspace(271) %22, align 8, !dbg !1901
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 124, !dbg !1865
  store float 2.000000e+00, ptr addrspace(271) %23, align 4, !dbg !1902
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 144, !dbg !1867
  store i32 1, ptr addrspace(271) %24, align 8, !dbg !1903
    #dbg_value(ptr addrspace(271) %9, !1668, !DIExpression(DW_OP_plus_uconst, 80, DW_OP_stack_value), !1854)
    #dbg_value(i32 1, !1705, !DIExpression(), !1870)
    #dbg_value(i32 1, !1716, !DIExpression(), !1872)
  %25 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1874
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 128, !dbg !1875
  store i32 8421504, ptr addrspace(271) %26, align 8, !dbg !1904
    #dbg_value(i32 1, !1727, !DIExpression(), !1877)
    #dbg_value(i32 1, !1736, !DIExpression(), !1879)
  %27 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1881
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 132, !dbg !1882
  store i32 8421504, ptr addrspace(271) %28, align 4, !dbg !1905
    #dbg_value(i32 1, !1745, !DIExpression(), !1884)
    #dbg_value(i32 1, !1754, !DIExpression(), !1886)
  %29 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1888
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 136, !dbg !1889
  store i32 8421504, ptr addrspace(271) %30, align 8, !dbg !1906
    #dbg_value(i32 1, !1763, !DIExpression(), !1891)
    #dbg_value(i32 1, !1772, !DIExpression(), !1893)
  %31 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !1895
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 140, !dbg !1896
  store i32 8421504, ptr addrspace(271) %32, align 4, !dbg !1907
    #dbg_value(i32 2, !1685, !DIExpression(), !1854)
  ret void, !dbg !1908
}

; Function Attrs: noimplicitfloat
declare !dbg !1909 dso_local void @ScrXfade_Reset() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1910 dso_local void @StgFog_ResetColor() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1911 dso_local void @ScrWarp_Reset() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1912 dso_local void @StgDepthTint_Rebuild() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1913 dso_local void @StgGlare_Reset() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1914 dso_local void @GfxLens_Clear() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgTint_Reset() local_unnamed_addr #2 !dbg !1798 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !1797, !DIExpression(), !1915)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 384), align 4, !dbg !1916
    #dbg_value(i32 0, !1800, !DIExpression(), !1915)
    #dbg_value(i32 0, !1800, !DIExpression(), !1915)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !1801, !DIExpression(), !1917)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !1918
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 64) to ptr)) #12, !dbg !1919
    #dbg_value(i32 1, !1800, !DIExpression(), !1915)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 96), !1801, !DIExpression(), !1917)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !1920
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 160) to ptr)) #12, !dbg !1919
    #dbg_value(i32 2, !1800, !DIExpression(), !1915)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 192), !1801, !DIExpression(), !1917)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !1921
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 256) to ptr)) #12, !dbg !1919
    #dbg_value(i32 3, !1800, !DIExpression(), !1915)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 288), !1801, !DIExpression(), !1917)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !1922
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 352) to ptr)) #12, !dbg !1919
    #dbg_value(i32 4, !1800, !DIExpression(), !1915)
  ret void, !dbg !1923
}

; Function Attrs: noimplicitfloat
declare !dbg !1924 dso_local ptr @BtlStage_GetListA0() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1927 dso_local void @StgFog_SetParams(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1928 dso_local ptr @BtlStage_GetList50() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1931 dso_local void @StgDepthTint_LoadParams() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1932 dso_local void @GfxWater_LoadStageColor() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1933 dso_local void @StgGlare_LoadParams() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFx_Init() local_unnamed_addr #2 !dbg !1934 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !1935
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1936
  store ptr addrspace(271) %2, ptr @gStgFx, align 4, !dbg !1937
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !1938
  tail call void @GfxPost_InitNop() #12, !dbg !1939
    #dbg_value(i16 16028, !724, !DIExpression(), !1940)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 11008, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !1942
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1943
  store ptr addrspace(271) %4, ptr @gStgHaze, align 4, !dbg !1944
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 11008) #12, !dbg !1945
    #dbg_value(i32 0, !725, !DIExpression(), !1940)
    #dbg_value(i32 0, !725, !DIExpression(), !1940)
  %6 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1946
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1947
    #dbg_value(ptr %7, !659, !DIExpression(), !1948)
    #dbg_value(i16 16028, !660, !DIExpression(), !1948)
  tail call void @GfxClut_InitPacket(ptr noundef %7, i16 noundef 16028) #12, !dbg !1950
    #dbg_value(i32 1, !725, !DIExpression(), !1940)
  %8 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1946
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 5504, !dbg !1946
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1947
    #dbg_value(ptr %10, !659, !DIExpression(), !1948)
  tail call void @GfxClut_InitPacket(ptr noundef %10, i16 noundef 16028) #12, !dbg !1950
    #dbg_value(i32 2, !725, !DIExpression(), !1940)
  %11 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !1951
    #dbg_value(i32 0, !743, !DIExpression(), !1953)
    #dbg_value(ptr addrspace(271) %11, !741, !DIExpression(), !1953)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5216, !dbg !1954
  store i32 20, ptr addrspace(271) %12, align 4, !dbg !1955
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5220, !dbg !1956
  store i32 50, ptr addrspace(271) %13, align 4, !dbg !1957
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5224, !dbg !1958
  store i32 128, ptr addrspace(271) %14, align 4, !dbg !1959
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5228, !dbg !1960
  store i32 128, ptr addrspace(271) %15, align 4, !dbg !1961
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5232, !dbg !1962
  store i32 -2139062144, ptr addrspace(271) %16, align 4, !dbg !1963
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5236, !dbg !1964
  store i32 1, ptr addrspace(271) %17, align 4, !dbg !1965
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5240, !dbg !1966
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !1967
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5244, !dbg !1968
  store float 0x3FB9999980000000, ptr addrspace(271) %19, align 4, !dbg !1969
    #dbg_value(i32 1, !743, !DIExpression(), !1953)
    #dbg_value(ptr addrspace(271) %11, !741, !DIExpression(DW_OP_plus_uconst, 5504, DW_OP_stack_value), !1953)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 10720, !dbg !1954
  store i32 20, ptr addrspace(271) %20, align 4, !dbg !1970
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 10724, !dbg !1956
  store i32 50, ptr addrspace(271) %21, align 4, !dbg !1971
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 10728, !dbg !1958
  store i32 128, ptr addrspace(271) %22, align 4, !dbg !1972
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 10732, !dbg !1960
  store i32 128, ptr addrspace(271) %23, align 4, !dbg !1973
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 10736, !dbg !1962
  store i32 -2139062144, ptr addrspace(271) %24, align 4, !dbg !1974
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 10740, !dbg !1964
  store i32 1, ptr addrspace(271) %25, align 4, !dbg !1975
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 10744, !dbg !1966
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !1976
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 10748, !dbg !1968
  store float 0x3FB9999980000000, ptr addrspace(271) %27, align 4, !dbg !1977
    #dbg_value(i32 2, !743, !DIExpression(), !1953)
    #dbg_value(ptr addrspace(271) %11, !741, !DIExpression(DW_OP_plus_uconst, 11008, DW_OP_stack_value), !1953)
  tail call void @StgBlur_Init() #14, !dbg !1978
  tail call void @ScrXfade_Init() #12, !dbg !1979
  tail call void @StgFog_Init(i32 noundef 16004) #12, !dbg !1980
  tail call void @ScrWarp_Init() #12, !dbg !1981
  tail call void @GfxWater_Init() #12, !dbg !1982
  tail call void @GfxDepthFog_Init(i16 noundef 16000) #12, !dbg !1983
  tail call void @StgDepthTint_Init(i16 noundef 15968) #12, !dbg !1984
  tail call void @StgGlare_Init(i16 noundef 16008) #12, !dbg !1985
  tail call void @GfxLens_Init() #12, !dbg !1986
  tail call void @StgPanBlur_Init(i32 noundef 16024) #12, !dbg !1987
  %28 = tail call ptr @memset(ptr noundef nonnull @gStgTint, i32 noundef 0, i32 noundef 400) #12, !dbg !1988
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !1797, !DIExpression(), !1991)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 384), align 4, !dbg !1993
    #dbg_value(i32 0, !1800, !DIExpression(), !1991)
    #dbg_value(i32 0, !1800, !DIExpression(), !1991)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !1801, !DIExpression(), !1994)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !1995
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 64) to ptr)) #12, !dbg !1996
    #dbg_value(i32 1, !1800, !DIExpression(), !1991)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 96), !1801, !DIExpression(), !1994)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !1997
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 160) to ptr)) #12, !dbg !1996
    #dbg_value(i32 2, !1800, !DIExpression(), !1991)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 192), !1801, !DIExpression(), !1994)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !1998
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 256) to ptr)) #12, !dbg !1996
    #dbg_value(i32 3, !1800, !DIExpression(), !1991)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 288), !1801, !DIExpression(), !1994)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !1999
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 352) to ptr)) #12, !dbg !1996
    #dbg_value(i32 4, !1800, !DIExpression(), !1991)
  tail call void @StgFx_Reset() #14, !dbg !2000
  ret void, !dbg !2001
}

; Function Attrs: noimplicitfloat
declare !dbg !2002 dso_local void @GfxPost_InitNop() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgBlur_Init() local_unnamed_addr #2 !dbg !2003 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 160, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !2006
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2007
    #dbg_value(ptr addrspace(271) %2, !2005, !DIExpression(), !2008)
  store ptr addrspace(271) %2, ptr @gStgBlur, align 4, !dbg !2009
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 160) #12, !dbg !2010
  %4 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2011
    #dbg_value(ptr addrspace(271) %4, !1668, !DIExpression(), !2013)
    #dbg_value(i32 0, !1685, !DIExpression(), !2013)
    #dbg_value(i32 0, !1685, !DIExpression(), !2013)
    #dbg_value(ptr addrspace(271) %4, !1668, !DIExpression(), !2013)
  store i32 0, ptr addrspace(271) %4, align 8, !dbg !2014
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2015
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2016
  tail call void @Vec4_Set(ptr noundef %6, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !2017
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !2018
  store i32 3, ptr addrspace(271) %7, align 4, !dbg !2019
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !2020
  store float 2.000000e+00, ptr addrspace(271) %8, align 8, !dbg !2021
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !2022
  store float 2.000000e+00, ptr addrspace(271) %9, align 8, !dbg !2023
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !2024
  store float 2.000000e+00, ptr addrspace(271) %10, align 4, !dbg !2025
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !2026
  store i32 1, ptr addrspace(271) %11, align 8, !dbg !2027
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2028
    #dbg_value(ptr addrspace(271) %12, !1668, !DIExpression(), !2013)
    #dbg_value(i32 0, !1705, !DIExpression(), !2029)
    #dbg_value(i8 -128, !1710, !DIExpression(), !2029)
    #dbg_value(i8 -128, !1711, !DIExpression(), !2029)
    #dbg_value(i8 -128, !1712, !DIExpression(), !2029)
    #dbg_value(i8 0, !1713, !DIExpression(), !2029)
    #dbg_value(i32 0, !1716, !DIExpression(), !2031)
    #dbg_value(i32 8421504, !1721, !DIExpression(), !2031)
  %13 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2033
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !2034
  store i32 8421504, ptr addrspace(271) %14, align 8, !dbg !2035
    #dbg_value(i32 0, !1727, !DIExpression(), !2036)
    #dbg_value(i8 -128, !1730, !DIExpression(), !2036)
    #dbg_value(i8 -128, !1731, !DIExpression(), !2036)
    #dbg_value(i8 -128, !1732, !DIExpression(), !2036)
    #dbg_value(i8 0, !1733, !DIExpression(), !2036)
    #dbg_value(i32 0, !1736, !DIExpression(), !2038)
    #dbg_value(i32 8421504, !1739, !DIExpression(), !2038)
  %15 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2040
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 52, !dbg !2041
  store i32 8421504, ptr addrspace(271) %16, align 4, !dbg !2042
    #dbg_value(i32 0, !1745, !DIExpression(), !2043)
    #dbg_value(i8 -128, !1748, !DIExpression(), !2043)
    #dbg_value(i8 -128, !1749, !DIExpression(), !2043)
    #dbg_value(i8 -128, !1750, !DIExpression(), !2043)
    #dbg_value(i8 0, !1751, !DIExpression(), !2043)
    #dbg_value(i32 0, !1754, !DIExpression(), !2045)
    #dbg_value(i32 8421504, !1757, !DIExpression(), !2045)
  %17 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2047
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 56, !dbg !2048
  store i32 8421504, ptr addrspace(271) %18, align 8, !dbg !2049
    #dbg_value(i32 0, !1763, !DIExpression(), !2050)
    #dbg_value(i8 -128, !1766, !DIExpression(), !2050)
    #dbg_value(i8 -128, !1767, !DIExpression(), !2050)
    #dbg_value(i8 -128, !1768, !DIExpression(), !2050)
    #dbg_value(i8 0, !1769, !DIExpression(), !2050)
    #dbg_value(i32 0, !1772, !DIExpression(), !2052)
    #dbg_value(i32 8421504, !1775, !DIExpression(), !2052)
  %19 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2054
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 60, !dbg !2055
  store i32 8421504, ptr addrspace(271) %20, align 4, !dbg !2056
    #dbg_value(i32 1, !1685, !DIExpression(), !2013)
  store i32 0, ptr addrspace(271) %12, align 8, !dbg !2057
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !2015
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2016
  tail call void @Vec4_Set(ptr noundef %22, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !2017
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 116, !dbg !2018
  store i32 3, ptr addrspace(271) %23, align 4, !dbg !2058
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !2020
  store float 2.000000e+00, ptr addrspace(271) %24, align 8, !dbg !2059
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !2022
  store float 2.000000e+00, ptr addrspace(271) %25, align 8, !dbg !2060
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 124, !dbg !2024
  store float 2.000000e+00, ptr addrspace(271) %26, align 4, !dbg !2061
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !2026
  store i32 1, ptr addrspace(271) %27, align 8, !dbg !2062
    #dbg_value(ptr addrspace(271) %12, !1668, !DIExpression(DW_OP_plus_uconst, 80, DW_OP_stack_value), !2013)
    #dbg_value(i32 1, !1705, !DIExpression(), !2029)
    #dbg_value(i32 1, !1716, !DIExpression(), !2031)
  %28 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2033
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 128, !dbg !2034
  store i32 8421504, ptr addrspace(271) %29, align 8, !dbg !2063
    #dbg_value(i32 1, !1727, !DIExpression(), !2036)
    #dbg_value(i32 1, !1736, !DIExpression(), !2038)
  %30 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2040
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 132, !dbg !2041
  store i32 8421504, ptr addrspace(271) %31, align 4, !dbg !2064
    #dbg_value(i32 1, !1745, !DIExpression(), !2043)
    #dbg_value(i32 1, !1754, !DIExpression(), !2045)
  %32 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2047
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 136, !dbg !2048
  store i32 8421504, ptr addrspace(271) %33, align 8, !dbg !2065
    #dbg_value(i32 1, !1763, !DIExpression(), !2050)
    #dbg_value(i32 1, !1772, !DIExpression(), !2052)
  %34 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2054
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 140, !dbg !2055
  store i32 8421504, ptr addrspace(271) %35, align 4, !dbg !2066
    #dbg_value(i32 2, !1685, !DIExpression(), !2013)
  ret void, !dbg !2067
}

; Function Attrs: noimplicitfloat
declare !dbg !2068 dso_local void @ScrXfade_Init() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2069 dso_local void @StgFog_Init(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2070 dso_local void @ScrWarp_Init() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2071 dso_local void @GfxWater_Init() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2072 dso_local void @GfxDepthFog_Init(i16 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2073 dso_local void @StgDepthTint_Init(i16 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2074 dso_local void @StgGlare_Init(i16 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2075 dso_local void @GfxLens_Init() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2076 dso_local void @StgPanBlur_Init(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgTint_Init() local_unnamed_addr #2 !dbg !1989 {
  %1 = tail call ptr @memset(ptr noundef nonnull @gStgTint, i32 noundef 0, i32 noundef 400) #12, !dbg !2077
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !1797, !DIExpression(), !2078)
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 384), align 4, !dbg !2080
    #dbg_value(i32 0, !1800, !DIExpression(), !2078)
    #dbg_value(i32 0, !1800, !DIExpression(), !2078)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !1801, !DIExpression(), !2081)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !2082
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 64) to ptr)) #12, !dbg !2083
    #dbg_value(i32 1, !1800, !DIExpression(), !2078)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 96), !1801, !DIExpression(), !2081)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !2084
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 160) to ptr)) #12, !dbg !2083
    #dbg_value(i32 2, !1800, !DIExpression(), !2078)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 192), !1801, !DIExpression(), !2081)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !2085
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 256) to ptr)) #12, !dbg !2083
    #dbg_value(i32 3, !1800, !DIExpression(), !2078)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 288), !1801, !DIExpression(), !2081)
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !2086
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 352) to ptr)) #12, !dbg !2083
    #dbg_value(i32 4, !1800, !DIExpression(), !2078)
  ret void, !dbg !2087
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFx_Term() local_unnamed_addr #2 !dbg !2088 {
  %1 = load ptr addrspace(271), ptr @gStgHaze, align 4, !dbg !2089
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2091
  br i1 %2, label %5, label %3, !dbg !2092

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2093
  tail call void @Heap_Free(ptr noundef %4) #12, !dbg !2094
  store ptr addrspace(271) null, ptr @gStgHaze, align 4, !dbg !2095
  br label %5, !dbg !2096

5:                                                ; preds = %0, %3
  %6 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2097
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2101
  br i1 %7, label %10, label %8, !dbg !2102

8:                                                ; preds = %5
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2103
  tail call void @Heap_Free(ptr noundef %9) #12, !dbg !2105
  store ptr addrspace(271) null, ptr @gStgBlur, align 4, !dbg !2106
  br label %10, !dbg !2107

10:                                               ; preds = %5, %8
  tail call void @ScrXfade_Term() #12, !dbg !2108
  tail call void @StgFog_Term() #12, !dbg !2109
  tail call void @ScrWarp_Term() #12, !dbg !2110
  tail call void @GfxWater_Term() #12, !dbg !2111
  tail call void @StgDepthTint_Term() #12, !dbg !2112
  tail call void @StgGlare_Term() #12, !dbg !2113
  tail call void @GfxLens_Stub107758() #12, !dbg !2114
  tail call void @StgPanBlur_Term() #12, !dbg !2115
  tail call void @GfxPost_TermNop() #12, !dbg !2116
  %11 = load ptr addrspace(271), ptr @gStgFx, align 4, !dbg !2117
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2117
  tail call void @Heap_Free(ptr noundef %12) #12, !dbg !2118
  store ptr addrspace(271) null, ptr @gStgFx, align 4, !dbg !2119
  ret void, !dbg !2120
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgBlur_Term() local_unnamed_addr #2 !dbg !2099 {
  %1 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2121
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2122
  br i1 %2, label %5, label %3, !dbg !2123

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2124
  tail call void @Heap_Free(ptr noundef %4) #12, !dbg !2125
  store ptr addrspace(271) null, ptr @gStgBlur, align 4, !dbg !2126
  br label %5, !dbg !2127

5:                                                ; preds = %3, %0
  ret void, !dbg !2128
}

; Function Attrs: noimplicitfloat
declare !dbg !2129 dso_local void @ScrXfade_Term() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2130 dso_local void @StgFog_Term() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2131 dso_local void @ScrWarp_Term() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2132 dso_local void @GfxWater_Term() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2133 dso_local void @StgDepthTint_Term() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2134 dso_local void @StgGlare_Term() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2135 dso_local void @GfxLens_Stub107758() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2136 dso_local void @StgPanBlur_Term() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2137 dso_local void @GfxPost_TermNop() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFx_DrawPre() local_unnamed_addr #2 !dbg !2138 {
  %1 = load ptr addrspace(271), ptr @gStgFx, align 4, !dbg !2139
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !2141
  %3 = icmp eq i32 %2, 0, !dbg !2142
  br i1 %3, label %4, label %30, !dbg !2143

4:                                                ; preds = %0
  tail call void @StgTint_Update() #14, !dbg !2144
  tail call void @GfxDepthFog_Draw() #12, !dbg !2146
  tail call void @StgDepthTint_Draw() #12, !dbg !2147
  %5 = tail call ptr @Battle_GetWork() #12, !dbg !2148
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 6640, !dbg !2150
  %7 = load i64, ptr %6, align 8, !dbg !2150
  %8 = and i64 %7, 288230376151711744, !dbg !2151
  %9 = icmp eq i64 %8, 0, !dbg !2152
  br i1 %9, label %10, label %11, !dbg !2153

10:                                               ; preds = %4
  tail call void @StgGlare_Update() #12, !dbg !2154
  tail call void @StgGlare_Draw() #12, !dbg !2156
  br label %11, !dbg !2157

11:                                               ; preds = %10, %4
  %12 = tail call i32 @BtlStage_HasFeature(i32 noundef 3) #12, !dbg !2158
  %13 = icmp eq i32 %12, 0, !dbg !2160
  br i1 %13, label %21, label %14, !dbg !2161

14:                                               ; preds = %11
  %15 = tail call ptr @Battle_GetWork() #12, !dbg !2162
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 6640, !dbg !2163
  %17 = load i64, ptr %16, align 8, !dbg !2163
  %18 = and i64 %17, 288230376151711744, !dbg !2164
  %19 = icmp eq i64 %18, 0, !dbg !2165
  br i1 %19, label %20, label %21, !dbg !2166

20:                                               ; preds = %14
  tail call void @StgFog_Draw() #12, !dbg !2167
  br label %21, !dbg !2169

21:                                               ; preds = %20, %14, %11
  %22 = tail call i32 @BtlStage_HasFeature(i32 noundef 13) #12, !dbg !2170
  %23 = icmp eq i32 %22, 0, !dbg !2172
  br i1 %23, label %25, label %24, !dbg !2173

24:                                               ; preds = %21
  tail call void @StgPanBlur_Draw() #12, !dbg !2174
  br label %25, !dbg !2176

25:                                               ; preds = %24, %21
  %26 = tail call i32 @BtlStage_HasFeature(i32 noundef 9) #12, !dbg !2177
  %27 = icmp eq i32 %26, 0, !dbg !2179
  br i1 %27, label %29, label %28, !dbg !2180

28:                                               ; preds = %25
  tail call void @StgHaze_DrawAll() #14, !dbg !2181
  br label %29, !dbg !2183

29:                                               ; preds = %28, %25
  tail call void @StgTint_DrawBack() #14, !dbg !2184
  br label %30, !dbg !2185

30:                                               ; preds = %29, %0
  ret void, !dbg !2186
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgTint_Update() local_unnamed_addr #2 !dbg !2187 {
    #dbg_value(i32 0, !2190, !DIExpression(), !2191)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !2189, !DIExpression(), !2191)
  %1 = tail call ptr @Battle_GetWork() #12, !dbg !2192
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !2196
  %3 = load i64, ptr %2, align 8, !dbg !2196
  %4 = and i64 %3, 256, !dbg !2197
  %5 = icmp eq i64 %4, 0, !dbg !2198
  br i1 %5, label %6, label %19, !dbg !2199

6:                                                ; preds = %0
  %7 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !2200
  %8 = and i8 %7, 1, !dbg !2202
  %9 = icmp eq i8 %8, 0, !dbg !2203
  br i1 %9, label %19, label %10, !dbg !2204

10:                                               ; preds = %6
  %11 = tail call i32 @Ramp_Step(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 64) to ptr)) #12, !dbg !2205
  %12 = icmp eq i32 %11, 1, !dbg !2208
  br i1 %12, label %13, label %19, !dbg !2209

13:                                               ; preds = %10
  %14 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !2210
  %15 = and i8 %14, 4, !dbg !2213
  %16 = icmp eq i8 %15, 0, !dbg !2214
  br i1 %16, label %19, label %17, !dbg !2215

17:                                               ; preds = %13
  %18 = or i8 %14, 8, !dbg !2216
  store i8 %18, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !2218
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 64) to ptr)) #12, !dbg !2219
  br label %19, !dbg !2220

19:                                               ; preds = %0, %10, %17, %13, %6
    #dbg_value(i32 1, !2190, !DIExpression(), !2191)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 96), !2189, !DIExpression(), !2191)
  %20 = tail call ptr @Battle_GetWork() #12, !dbg !2192
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 6640, !dbg !2196
  %22 = load i64, ptr %21, align 8, !dbg !2196
  %23 = and i64 %22, 256, !dbg !2197
  %24 = icmp eq i64 %23, 0, !dbg !2221
  br i1 %24, label %25, label %38, !dbg !2222

25:                                               ; preds = %19
  %26 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !2200
  %27 = and i8 %26, 1, !dbg !2202
  %28 = icmp eq i8 %27, 0, !dbg !2223
  br i1 %28, label %38, label %29, !dbg !2224

29:                                               ; preds = %25
  %30 = tail call i32 @Ramp_Step(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 160) to ptr)) #12, !dbg !2205
  %31 = icmp eq i32 %30, 1, !dbg !2225
  br i1 %31, label %32, label %38, !dbg !2226

32:                                               ; preds = %29
  %33 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !2210
  %34 = and i8 %33, 4, !dbg !2213
  %35 = icmp eq i8 %34, 0, !dbg !2227
  br i1 %35, label %38, label %36, !dbg !2228

36:                                               ; preds = %32
  %37 = or i8 %33, 8, !dbg !2229
  store i8 %37, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !2230
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 160) to ptr)) #12, !dbg !2219
  br label %38, !dbg !2220

38:                                               ; preds = %19, %25, %29, %32, %36
    #dbg_value(i32 2, !2190, !DIExpression(), !2191)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 192), !2189, !DIExpression(), !2191)
  %39 = tail call ptr @Battle_GetWork() #12, !dbg !2192
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 6640, !dbg !2196
  %41 = load i64, ptr %40, align 8, !dbg !2196
  %42 = and i64 %41, 256, !dbg !2197
  %43 = icmp eq i64 %42, 0, !dbg !2231
  br i1 %43, label %44, label %57, !dbg !2232

44:                                               ; preds = %38
  %45 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !2200
  %46 = and i8 %45, 1, !dbg !2202
  %47 = icmp eq i8 %46, 0, !dbg !2233
  br i1 %47, label %57, label %48, !dbg !2234

48:                                               ; preds = %44
  %49 = tail call i32 @Ramp_Step(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 256) to ptr)) #12, !dbg !2205
  %50 = icmp eq i32 %49, 1, !dbg !2235
  br i1 %50, label %51, label %57, !dbg !2236

51:                                               ; preds = %48
  %52 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !2210
  %53 = and i8 %52, 4, !dbg !2213
  %54 = icmp eq i8 %53, 0, !dbg !2237
  br i1 %54, label %57, label %55, !dbg !2238

55:                                               ; preds = %51
  %56 = or i8 %52, 8, !dbg !2239
  store i8 %56, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !2240
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 256) to ptr)) #12, !dbg !2219
  br label %57, !dbg !2220

57:                                               ; preds = %55, %51, %48, %44, %38
    #dbg_value(i32 3, !2190, !DIExpression(), !2191)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 288), !2189, !DIExpression(), !2191)
  %58 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !2200
  %59 = and i8 %58, 1, !dbg !2202
  %60 = icmp eq i8 %59, 0, !dbg !2241
  br i1 %60, label %70, label %61, !dbg !2242

61:                                               ; preds = %57
  %62 = tail call i32 @Ramp_Step(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 352) to ptr)) #12, !dbg !2205
  %63 = icmp eq i32 %62, 1, !dbg !2243
  br i1 %63, label %64, label %70, !dbg !2244

64:                                               ; preds = %61
  %65 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !2210
  %66 = and i8 %65, 4, !dbg !2213
  %67 = icmp eq i8 %66, 0, !dbg !2245
  br i1 %67, label %70, label %68, !dbg !2246

68:                                               ; preds = %64
  %69 = or i8 %65, 8, !dbg !2247
  store i8 %69, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !2248
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 352) to ptr)) #12, !dbg !2219
  br label %70, !dbg !2220

70:                                               ; preds = %68, %64, %61, %57
    #dbg_value(i32 4, !2190, !DIExpression(), !2191)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 384), !2189, !DIExpression(), !2191)
  ret void, !dbg !2249
}

; Function Attrs: noimplicitfloat
declare !dbg !2250 dso_local void @GfxDepthFog_Draw() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2251 dso_local void @StgDepthTint_Draw() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2252 dso_local void @StgGlare_Update() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2253 dso_local void @StgGlare_Draw() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2254 dso_local i32 @BtlStage_HasFeature(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2257 dso_local void @StgFog_Draw() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2258 dso_local void @StgPanBlur_Draw() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgTint_DrawBack() local_unnamed_addr #2 !dbg !2259 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !2272
    #dbg_assign(i1 poison, !2262, !DIExpression(), !2272, ptr %1, !DIExpression(), !2273)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2274
    #dbg_assign(i1 poison, !2269, !DIExpression(), !2274, ptr %2, !DIExpression(), !2275)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !2261, !DIExpression(), !2276)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !2277
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %1, i8 0, i64 16, i1 false), !dbg !2278, !DIAssignID !2279
    #dbg_assign(i8 0, !2262, !DIExpression(), !2279, ptr %1, !DIExpression(), !2273)
  %3 = tail call i32 @Port_GroundChargeSkyLevel() #12, !dbg !2280
    #dbg_value(i32 %3, !2264, !DIExpression(), !2273)
  %4 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !2281
  %5 = and i8 %4, 1, !dbg !2283
  %6 = icmp eq i8 %5, 0, !dbg !2284
  br i1 %6, label %27, label %7, !dbg !2285

7:                                                ; preds = %0
    #dbg_value(ptr @gStgTint, !2286, !DIExpression(), !2293)
  %8 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 80), align 4, !dbg !2296
    #dbg_value(float %8, !2292, !DIExpression(), !2293)
  %9 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 16), align 4, !dbg !2297
  %10 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 48), align 4, !dbg !2298
  %11 = fmul float %8, %10, !dbg !2299
  %12 = fadd float %9, %11, !dbg !2300
  store float %12, ptr @gStgTint, align 4, !dbg !2301
  %13 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 20), align 4, !dbg !2302
  %14 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 52), align 4, !dbg !2303
  %15 = fmul float %8, %14, !dbg !2304
  %16 = fadd float %13, %15, !dbg !2305
  store float %16, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 4), align 4, !dbg !2306
  %17 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 24), align 4, !dbg !2307
  %18 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 56), align 4, !dbg !2308
  %19 = fmul float %8, %18, !dbg !2309
  %20 = fadd float %17, %19, !dbg !2310
  store float %20, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 8), align 4, !dbg !2311
  %21 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 28), align 4, !dbg !2312
  %22 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 60), align 4, !dbg !2313
  %23 = fmul float %8, %22, !dbg !2314
  %24 = fadd float %21, %23, !dbg !2315
  store float %24, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 12), align 4, !dbg !2316
  %p32fix.1 = addrspacecast ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)) to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %1, ptr noundef align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !2317, !DIAssignID !2318
    #dbg_assign(i1 poison, !2262, !DIExpression(), !2318, ptr %1, !DIExpression(), !2273)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %26 = load float, ptr %25, align 4, !dbg !2319
  br label %27, !dbg !2321

27:                                               ; preds = %7, %0
  %28 = phi float [ %26, %7 ], [ 0.000000e+00, %0 ], !dbg !2319
  %29 = sitofp i32 %3 to float, !dbg !2322
  %30 = fmul float %29, 0x3FB70A3D60000000, !dbg !2323
    #dbg_value(float %30, !2265, !DIExpression(), !2273)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2319
  %32 = fcmp ogt float %30, %28, !dbg !2324
  br i1 %32, label %33, label %36, !dbg !2325

33:                                               ; preds = %27
  store float 0.000000e+00, ptr %1, align 4, !dbg !2326, !DIAssignID !2327
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2326
  store float 0.000000e+00, ptr %34, align 4, !dbg !2326, !DIAssignID !2328
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2326
  store float 0.000000e+00, ptr %35, align 4, !dbg !2326, !DIAssignID !2329
  store float %30, ptr %31, align 4, !dbg !2326, !DIAssignID !2330
    #dbg_assign(float 0.000000e+00, !2262, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2327, ptr %1, !DIExpression(), !2273)
    #dbg_assign(float 0.000000e+00, !2262, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2328, ptr %34, !DIExpression(), !2273)
    #dbg_assign(float 0.000000e+00, !2262, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2329, ptr %35, !DIExpression(), !2273)
    #dbg_assign(float %30, !2262, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2330, ptr %31, !DIExpression(), !2273)
  br label %36, !dbg !2331

36:                                               ; preds = %33, %27
  %37 = phi float [ %30, %33 ], [ %28, %27 ], !dbg !2332
  %38 = fcmp ogt float %37, 0.000000e+00, !dbg !2334
  br i1 %38, label %39, label %40, !dbg !2335

39:                                               ; preds = %36
  call void @GfxPost_DrawTintRect(i64 noundef 68, ptr noundef nonnull %1) #12, !dbg !2336
  br label %40, !dbg !2336

40:                                               ; preds = %39, %36
  %41 = call i32 @Port_GroundChargeStormLevel() #12, !dbg !2337
    #dbg_value(i32 %41, !2266, !DIExpression(), !2338)
  %42 = call i32 @BtlChar_FrameMod(i32 noundef 240) #12, !dbg !2339
    #dbg_value(i32 %42, !2268, !DIExpression(), !2338)
  %43 = icmp sgt i32 %41, 0, !dbg !2340
  br i1 %43, label %44, label %52, !dbg !2341

44:                                               ; preds = %40
  switch i32 %42, label %52 [
    i32 5, label %45
    i32 1, label %45
    i32 0, label %45
  ], !dbg !2342

45:                                               ; preds = %44, %44, %44
  %46 = icmp eq i32 %42, 5
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2343
  store float 2.550000e+02, ptr %2, align 4, !dbg !2344, !DIAssignID !2345
    #dbg_assign(float 2.550000e+02, !2269, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2345, ptr %2, !DIExpression(), !2275)
  %47 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2346
  store float 2.550000e+02, ptr %47, align 4, !dbg !2344, !DIAssignID !2347
    #dbg_assign(float 2.550000e+02, !2269, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2347, ptr %47, !DIExpression(), !2275)
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2346
  store float 2.550000e+02, ptr %48, align 4, !dbg !2344, !DIAssignID !2348
    #dbg_assign(float 2.550000e+02, !2269, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2348, ptr %48, !DIExpression(), !2275)
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2346
  %50 = select i1 %46, i32 18, i32 38, !dbg !2349
  %51 = uitofp nneg i32 %50 to float, !dbg !2350
  store float %51, ptr %49, align 4, !dbg !2344, !DIAssignID !2351
    #dbg_assign(float %51, !2269, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2351, ptr %49, !DIExpression(), !2275)
  call void @GfxPost_DrawTintRect(i64 noundef 68, ptr noundef nonnull %2) #12, !dbg !2352
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2353
  br label %52, !dbg !2354

52:                                               ; preds = %44, %45, %40
  %53 = load float, ptr %1, align 4, !dbg !2355
  %54 = fptosi float %53 to i32, !dbg !2356
  store i32 %54, ptr @gStgTintColor0, align 16, !dbg !2357
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2358
  %56 = load float, ptr %55, align 4, !dbg !2359
  %57 = fptosi float %56 to i32, !dbg !2360
  store i32 %57, ptr getelementptr inbounds nuw (i8, ptr @gStgTintColor0, i64 4), align 4, !dbg !2361
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2362
  %59 = load float, ptr %58, align 4, !dbg !2363
  %60 = fptosi float %59 to i32, !dbg !2364
  store i32 %60, ptr getelementptr inbounds nuw (i8, ptr @gStgTintColor0, i64 8), align 8, !dbg !2365
  %61 = load float, ptr %31, align 4, !dbg !2366
  %62 = fptosi float %61 to i32, !dbg !2367
  store i32 %62, ptr getelementptr inbounds nuw (i8, ptr @gStgTintColor0, i64 12), align 4, !dbg !2368
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !2369
    #dbg_value(ptr addrspace(271) poison, !2261, !DIExpression(), !2276)
  %63 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 96) to ptr addrspace(271)), i32 88), align 4, !dbg !2370
  %64 = and i8 %63, 1, !dbg !2372
  %65 = icmp eq i8 %64, 0, !dbg !2373
  br i1 %65, label %84, label %66, !dbg !2374

66:                                               ; preds = %52
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 96), !2286, !DIExpression(), !2375)
  %67 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 176), align 4, !dbg !2378
    #dbg_value(float %67, !2292, !DIExpression(), !2375)
  %68 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 112), align 4, !dbg !2379
  %69 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 144), align 4, !dbg !2380
  %70 = fmul float %67, %69, !dbg !2381
  %71 = fadd float %68, %70, !dbg !2382
  store float %71, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 96), align 4, !dbg !2383
  %72 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 116), align 4, !dbg !2384
  %73 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 148), align 4, !dbg !2385
  %74 = fmul float %67, %73, !dbg !2386
  %75 = fadd float %72, %74, !dbg !2387
  store float %75, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 100), align 4, !dbg !2388
  %76 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 120), align 4, !dbg !2389
  %77 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 152), align 4, !dbg !2390
  %78 = fmul float %67, %77, !dbg !2391
  %79 = fadd float %76, %78, !dbg !2392
  store float %79, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 104), align 4, !dbg !2393
  %80 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 124), align 4, !dbg !2394
  %81 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 156), align 4, !dbg !2395
  %82 = fmul float %67, %81, !dbg !2396
  %83 = fadd float %80, %82, !dbg !2397
  store float %83, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 108), align 4, !dbg !2398
  call void @GfxPost_DrawTintRect(i64 noundef 68, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgTint, i64 96)) #12, !dbg !2399
  br label %84, !dbg !2400

84:                                               ; preds = %66, %52
  ret void, !dbg !2401
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @StgFx_DrawNop() local_unnamed_addr #6 !dbg !2402 {
  ret void, !dbg !2403
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @StgTint_Nop() local_unnamed_addr #6 !dbg !2404 {
  ret void, !dbg !2405
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFx_DrawPost() local_unnamed_addr #2 !dbg !2406 {
  tail call void @Fade_DrawSlot2() #12, !dbg !2407
  %1 = load ptr addrspace(271), ptr @gStgFx, align 4, !dbg !2408
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !2410
  %3 = icmp eq i32 %2, 0, !dbg !2411
  br i1 %3, label %4, label %5, !dbg !2412

4:                                                ; preds = %0
  tail call void @GfxWater_Draw() #12, !dbg !2413
  tail call void @StgBlur_DrawAll() #14, !dbg !2415
  tail call void @GfxLens_DrawFull() #12, !dbg !2416
  tail call void @ScrWarp_Update() #12, !dbg !2417
  br label %5, !dbg !2418

5:                                                ; preds = %4, %0
  ret void, !dbg !2419
}

; Function Attrs: noimplicitfloat
declare !dbg !2420 dso_local void @Fade_DrawSlot2() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2422 dso_local void @GfxWater_Draw() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgBlur_DrawAll() local_unnamed_addr #2 !dbg !2423 {
  %1 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2424
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2426
  br i1 %2, label %3, label %7, !dbg !2427

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2428
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !2430
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2431
  tail call void @StgBlur_Draw(i32 noundef 0, i32 noundef 0, ptr noundef %6) #14, !dbg !2432
  br label %47, !dbg !2433

7:                                                ; preds = %0
  %8 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !2434
  %9 = icmp eq i32 %8, 0, !dbg !2436
  %10 = tail call i32 @DemoCam_IsActive() #12, !dbg !2437
  %11 = icmp eq i32 %10, 0, !dbg !2437
  %12 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2437
  br i1 %9, label %35, label %13, !dbg !2438

13:                                               ; preds = %7
  br i1 %11, label %17, label %14, !dbg !2439

14:                                               ; preds = %13
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1888, !dbg !2442
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !2444
  tail call void @StgBlur_Draw(i32 noundef 0, i32 noundef 0, ptr noundef %16) #14, !dbg !2445
  br label %47, !dbg !2446

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 3136, !dbg !2447
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 16, !dbg !2447
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 640, !dbg !2449
  %21 = load i32, ptr addrspace(271) %20, align 16, !dbg !2449
  %22 = icmp eq i32 %21, 0, !dbg !2450
  br i1 %22, label %23, label %29, !dbg !2451

23:                                               ; preds = %17
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 644, !dbg !2452
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !2452
  %26 = getelementptr %struct.BtlCamView, ptr addrspace(271) %12, i32 %25, !dbg !2454
  %27 = getelementptr i8, ptr addrspace(271) %26, i32 1888, !dbg !2455
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !2456
  tail call void @StgBlur_Draw(i32 noundef 0, i32 noundef %25, ptr noundef %28) #14, !dbg !2457
  br label %47, !dbg !2458

29:                                               ; preds = %17
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1888, !dbg !2459
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2460
  tail call void @StgBlur_Draw(i32 noundef 1, i32 noundef 0, ptr noundef %31) #14, !dbg !2461
  %32 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2462
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 2544, !dbg !2463
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !2464
  tail call void @StgBlur_Draw(i32 noundef 1, i32 noundef 1, ptr noundef %34) #14, !dbg !2465
  br label %47, !dbg !2466

35:                                               ; preds = %7
  br i1 %11, label %39, label %36, !dbg !2467

36:                                               ; preds = %35
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1888, !dbg !2469
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2471
  tail call void @StgBlur_Draw(i32 noundef 0, i32 noundef 0, ptr noundef %38) #14, !dbg !2472
  br label %47, !dbg !2473

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 3136, !dbg !2474
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 16, !dbg !2474
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 644, !dbg !2475
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2475
  %44 = getelementptr %struct.BtlCamView, ptr addrspace(271) %12, i32 %43, !dbg !2476
  %45 = getelementptr i8, ptr addrspace(271) %44, i32 1888, !dbg !2477
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2478
  tail call void @StgBlur_Draw(i32 noundef 0, i32 noundef %43, ptr noundef %46) #14, !dbg !2479
  br label %47, !dbg !2480

47:                                               ; preds = %39, %36, %29, %23, %14, %3
  ret void, !dbg !2481
}

; Function Attrs: noimplicitfloat
declare !dbg !2482 dso_local void @GfxLens_DrawFull() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2483 dso_local void @ScrWarp_Update() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFx_DrawOverlay() local_unnamed_addr #2 !dbg !2484 {
  %1 = load ptr addrspace(271), ptr @gStgFx, align 4, !dbg !2485
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !2487
  %3 = icmp eq i32 %2, 0, !dbg !2488
  br i1 %3, label %4, label %24, !dbg !2489

4:                                                ; preds = %0
  tail call void @ScrXfade_PostDraw() #12, !dbg !2490
  tail call void @ScrXfade_Update() #12, !dbg !2492
  tail call void @StgTint_DrawFront() #14, !dbg !2493
    #dbg_value(i32 0, !2494, !DIExpression(), !2498)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !2497, !DIExpression(), !2498)
  %5 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !2500
  %6 = and i8 %5, 9, !dbg !2504
  %7 = icmp eq i8 %6, 9, !dbg !2504
  br i1 %7, label %8, label %9, !dbg !2504

8:                                                ; preds = %4
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !2505
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 64) to ptr)) #12, !dbg !2507
  br label %9, !dbg !2508

9:                                                ; preds = %8, %4
    #dbg_value(i32 1, !2494, !DIExpression(), !2498)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 96), !2497, !DIExpression(), !2498)
  %10 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !2500
  %11 = and i8 %10, 9, !dbg !2509
  %12 = icmp eq i8 %11, 9, !dbg !2509
  br i1 %12, label %13, label %14, !dbg !2509

13:                                               ; preds = %9
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !2510
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 160) to ptr)) #12, !dbg !2507
  br label %14, !dbg !2508

14:                                               ; preds = %13, %9
    #dbg_value(i32 2, !2494, !DIExpression(), !2498)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 192), !2497, !DIExpression(), !2498)
  %15 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !2500
  %16 = and i8 %15, 9, !dbg !2511
  %17 = icmp eq i8 %16, 9, !dbg !2511
  br i1 %17, label %18, label %19, !dbg !2511

18:                                               ; preds = %14
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !2512
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 256) to ptr)) #12, !dbg !2507
  br label %19, !dbg !2508

19:                                               ; preds = %18, %14
    #dbg_value(i32 3, !2494, !DIExpression(), !2498)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 288), !2497, !DIExpression(), !2498)
  %20 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !2500
  %21 = and i8 %20, 9, !dbg !2513
  %22 = icmp eq i8 %21, 9, !dbg !2513
  br i1 %22, label %23, label %24, !dbg !2513

23:                                               ; preds = %19
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !2514
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 352) to ptr)) #12, !dbg !2507
  br label %24, !dbg !2508

24:                                               ; preds = %23, %19, %0
  ret void, !dbg !2515
}

; Function Attrs: noimplicitfloat
declare !dbg !2516 dso_local void @ScrXfade_PostDraw() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2517 dso_local void @ScrXfade_Update() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgTint_DrawFront() local_unnamed_addr #2 !dbg !2518 {
    #dbg_value(ptr addrspace(271) poison, !2520, !DIExpression(), !2521)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288), !2286, !DIExpression(), !2522)
  %1 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 368), align 4, !dbg !2524
    #dbg_value(float %1, !2292, !DIExpression(), !2522)
  %2 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 304), align 4, !dbg !2525
  %3 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 336), align 4, !dbg !2526
  %4 = fmul float %1, %3, !dbg !2527
  %5 = fadd float %2, %4, !dbg !2528
  store float %5, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288), align 4, !dbg !2529
  %6 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 308), align 4, !dbg !2530
  %7 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 340), align 4, !dbg !2531
  %8 = fmul float %1, %7, !dbg !2532
  %9 = fadd float %6, %8, !dbg !2533
  store float %9, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 292), align 4, !dbg !2534
  %10 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 312), align 4, !dbg !2535
  %11 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 344), align 4, !dbg !2536
  %12 = fmul float %1, %11, !dbg !2537
  %13 = fadd float %10, %12, !dbg !2538
  store float %13, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 296), align 4, !dbg !2539
  %14 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 316), align 4, !dbg !2540
  %15 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 348), align 4, !dbg !2541
  %16 = fmul float %1, %15, !dbg !2542
  %17 = fadd float %14, %16, !dbg !2543
  store float %17, ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 300), align 4, !dbg !2544
  %18 = fcmp ogt float %17, 0x3F50624DC0000000, !dbg !2545
  br i1 %18, label %19, label %20, !dbg !2547

19:                                               ; preds = %0
  tail call void @GfxPost_DrawTintRect(i64 noundef 68, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288)) #12, !dbg !2548
  br label %20, !dbg !2550

20:                                               ; preds = %19, %0
    #dbg_value(ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96), !2520, !DIExpression(), !2521)
    #dbg_value(ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), !2286, !DIExpression(), !2551)
  %21 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 80), align 4, !dbg !2553
    #dbg_value(float %21, !2292, !DIExpression(), !2551)
  %22 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 16), align 4, !dbg !2554
  %23 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 48), align 4, !dbg !2555
  %24 = fmul float %21, %23, !dbg !2556
  %25 = fadd float %22, %24, !dbg !2557
  store float %25, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), align 4, !dbg !2558
  %26 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 20), align 4, !dbg !2559
  %27 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 52), align 4, !dbg !2560
  %28 = fmul float %21, %27, !dbg !2561
  %29 = fadd float %26, %28, !dbg !2562
  store float %29, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 4), align 4, !dbg !2563
  %30 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 24), align 4, !dbg !2564
  %31 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 56), align 4, !dbg !2565
  %32 = fmul float %21, %31, !dbg !2566
  %33 = fadd float %30, %32, !dbg !2567
  store float %33, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 8), align 4, !dbg !2568
  %34 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 28), align 4, !dbg !2569
  %35 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 60), align 4, !dbg !2570
  %36 = fmul float %21, %35, !dbg !2571
  %37 = fadd float %34, %36, !dbg !2572
  store float %37, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr), i64 12), align 4, !dbg !2573
  %38 = fcmp ogt float %37, 0x3F50624DC0000000, !dbg !2574
  br i1 %38, label %39, label %40, !dbg !2576

39:                                               ; preds = %20
  tail call void @GfxPost_DrawTintRect(i64 noundef 68, ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gStgTint, i64 288) to ptr addrspace(271)), i32 -96) to ptr)) #12, !dbg !2577
  br label %40, !dbg !2579

40:                                               ; preds = %39, %20
  ret void, !dbg !2580
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgTint_Release() local_unnamed_addr #2 !dbg !2495 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !2497, !DIExpression(), !2581)
    #dbg_value(i32 0, !2494, !DIExpression(), !2581)
    #dbg_value(i32 0, !2494, !DIExpression(), !2581)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), !2497, !DIExpression(), !2581)
  %1 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !2582
  %2 = and i8 %1, 9, !dbg !2583
  %3 = icmp eq i8 %2, 9, !dbg !2583
  br i1 %3, label %4, label %5, !dbg !2583

4:                                                ; preds = %0
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 88), align 4, !dbg !2584
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 64) to ptr)) #12, !dbg !2585
  br label %5, !dbg !2586

5:                                                ; preds = %0, %4
    #dbg_value(i32 1, !2494, !DIExpression(), !2581)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 96), !2497, !DIExpression(), !2581)
  %6 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !2582
  %7 = and i8 %6, 9, !dbg !2587
  %8 = icmp eq i8 %7, 9, !dbg !2587
  br i1 %8, label %9, label %10, !dbg !2587

9:                                                ; preds = %5
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 184), align 4, !dbg !2588
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 160) to ptr)) #12, !dbg !2585
  br label %10, !dbg !2586

10:                                               ; preds = %9, %5
    #dbg_value(i32 2, !2494, !DIExpression(), !2581)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 192), !2497, !DIExpression(), !2581)
  %11 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !2582
  %12 = and i8 %11, 9, !dbg !2589
  %13 = icmp eq i8 %12, 9, !dbg !2589
  br i1 %13, label %14, label %15, !dbg !2589

14:                                               ; preds = %10
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 280), align 4, !dbg !2590
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 256) to ptr)) #12, !dbg !2585
  br label %15, !dbg !2586

15:                                               ; preds = %14, %10
    #dbg_value(i32 3, !2494, !DIExpression(), !2581)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 288), !2497, !DIExpression(), !2581)
  %16 = load i8, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !2582
  %17 = and i8 %16, 9, !dbg !2591
  %18 = icmp eq i8 %17, 9, !dbg !2591
  br i1 %18, label %19, label %20, !dbg !2591

19:                                               ; preds = %15
  store i8 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 376), align 4, !dbg !2592
  tail call void @Ramp_Stop(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 352) to ptr)) #12, !dbg !2585
  br label %20, !dbg !2586

20:                                               ; preds = %19, %15
    #dbg_value(i32 4, !2494, !DIExpression(), !2581)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgTint to ptr addrspace(271)), i32 384), !2497, !DIExpression(), !2581)
  ret void, !dbg !2593
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFx_DrawPreNoCheck() local_unnamed_addr #2 !dbg !2594 {
  %1 = load ptr addrspace(271), ptr @gStgFx, align 4, !dbg !2595
  %2 = load i32, ptr addrspace(271) %1, align 4, !dbg !2597
  %3 = icmp eq i32 %2, 0, !dbg !2598
  br i1 %3, label %4, label %5, !dbg !2599

4:                                                ; preds = %0
  tail call void @StgTint_Update() #14, !dbg !2600
  tail call void @GfxDepthFog_Draw() #12, !dbg !2602
  tail call void @StgDepthTint_Draw() #12, !dbg !2603
  tail call void @StgGlare_Update() #12, !dbg !2604
  tail call void @StgGlare_Draw() #12, !dbg !2605
  tail call void @StgFog_Draw() #12, !dbg !2606
  br label %5, !dbg !2607

5:                                                ; preds = %4, %0
  ret void, !dbg !2608
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @StgTint_CalcColor(ptr noundef captures(none) initializes((0, 16)) %0) local_unnamed_addr #7 !dbg !2287 {
    #dbg_value(ptr %0, !2286, !DIExpression(), !2609)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2610
  %3 = load float, ptr %2, align 4, !dbg !2611
    #dbg_value(float %3, !2292, !DIExpression(), !2609)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2612
  %5 = load float, ptr %4, align 4, !dbg !2613
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2614
  %7 = load float, ptr %6, align 4, !dbg !2615
  %8 = fmul float %3, %7, !dbg !2616
  %9 = fadd float %5, %8, !dbg !2617
  store float %9, ptr %0, align 4, !dbg !2618
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2619
  %11 = load float, ptr %10, align 4, !dbg !2619
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2620
  %13 = load float, ptr %12, align 4, !dbg !2620
  %14 = fmul float %3, %13, !dbg !2621
  %15 = fadd float %11, %14, !dbg !2622
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2623
  store float %15, ptr %16, align 4, !dbg !2624
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2625
  %18 = load float, ptr %17, align 4, !dbg !2625
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2626
  %20 = load float, ptr %19, align 4, !dbg !2626
  %21 = fmul float %3, %20, !dbg !2627
  %22 = fadd float %18, %21, !dbg !2628
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2629
  store float %22, ptr %23, align 4, !dbg !2630
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2631
  %25 = load float, ptr %24, align 4, !dbg !2631
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2632
  %27 = load float, ptr %26, align 4, !dbg !2632
  %28 = fmul float %3, %27, !dbg !2633
  %29 = fadd float %25, %28, !dbg !2634
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2635
  store float %29, ptr %30, align 4, !dbg !2636
  ret void, !dbg !2637
}

; Function Attrs: noimplicitfloat
declare !dbg !2638 dso_local void @Ramp_Stop(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2642 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #8

; Function Attrs: noimplicitfloat
declare !dbg !2645 dso_local i32 @Port_GroundChargeSkyLevel() local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: noimplicitfloat
declare !dbg !2648 dso_local void @GfxPost_DrawTintRect(i64 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2651 dso_local i32 @Port_GroundChargeStormLevel() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2652 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgTint_Start(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !2655 {
  %4 = alloca [4 x [2 x %struct.StgTintColor]], align 16, !DIAssignID !2674
    #dbg_assign(i1 poison, !2662, !DIExpression(), !2674, ptr %4, !DIExpression(), !2675)
    #dbg_value(i32 %0, !2659, !DIExpression(), !2675)
    #dbg_value(i32 %1, !2660, !DIExpression(), !2675)
    #dbg_value(float %2, !2661, !DIExpression(), !2675)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2676
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(128) %4, ptr noundef nonnull align 16 dereferenceable(128) @__const.StgTint_Start.colors, i64 128, i1 false), !dbg !2677, !DIAssignID !2678
    #dbg_assign(i1 poison, !2662, !DIExpression(), !2678, ptr %4, !DIExpression(), !2675)
  %5 = tail call ptr @BtlStage_GetList80() #12, !dbg !2679
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2680
    #dbg_value(ptr addrspace(271) %6, !2672, !DIExpression(), !2675)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2681
  br i1 %7, label %39, label %8, !dbg !2683

8:                                                ; preds = %3
  %9 = load i8, ptr addrspace(271) %6, align 1, !dbg !2684
  %10 = uitofp i8 %9 to float, !dbg !2686
  store float %10, ptr %4, align 16, !dbg !2687, !DIAssignID !2688
    #dbg_assign(float %10, !2662, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2688, ptr %4, !DIExpression(), !2675)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1, !dbg !2689
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !2690
  %13 = uitofp i8 %12 to float, !dbg !2691
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2692
  store float %13, ptr %14, align 4, !dbg !2693, !DIAssignID !2694
    #dbg_assign(float %13, !2662, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2694, ptr %14, !DIExpression(), !2675)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2, !dbg !2695
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !2696
  %17 = uitofp i8 %16 to float, !dbg !2697
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2698
  store float %17, ptr %18, align 8, !dbg !2699, !DIAssignID !2700
    #dbg_assign(float %17, !2662, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2700, ptr %18, !DIExpression(), !2675)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3, !dbg !2701
  %20 = load i8, ptr addrspace(271) %19, align 1, !dbg !2702
  %21 = uitofp i8 %20 to float, !dbg !2703
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2704
  store float %21, ptr %22, align 4, !dbg !2705, !DIAssignID !2706
    #dbg_assign(float %21, !2662, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2706, ptr %22, !DIExpression(), !2675)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !2707
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !2708
  %25 = uitofp i8 %24 to float, !dbg !2709
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2710
  store float %25, ptr %26, align 16, !dbg !2711, !DIAssignID !2712
    #dbg_assign(float %25, !2662, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2712, ptr %26, !DIExpression(), !2675)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5, !dbg !2713
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !2714
  %29 = uitofp i8 %28 to float, !dbg !2715
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !2716
  store float %29, ptr %30, align 4, !dbg !2717, !DIAssignID !2718
    #dbg_assign(float %29, !2662, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2718, ptr %30, !DIExpression(), !2675)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 6, !dbg !2719
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !2720
  %33 = uitofp i8 %32 to float, !dbg !2721
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !2722
  store float %33, ptr %34, align 8, !dbg !2723, !DIAssignID !2724
    #dbg_assign(float %33, !2662, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2724, ptr %34, !DIExpression(), !2675)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 7, !dbg !2725
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !2726
  %37 = uitofp i8 %36 to float, !dbg !2727
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !2728
  store float %37, ptr %38, align 4, !dbg !2729, !DIAssignID !2730
    #dbg_assign(float %37, !2662, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2730, ptr %38, !DIExpression(), !2675)
  br label %39, !dbg !2731

39:                                               ; preds = %8, %3
  %40 = icmp ugt i32 %0, 3, !dbg !2732
  %41 = select i1 %40, i32 0, i32 %0, !dbg !2734
    #dbg_value(i32 %41, !2659, !DIExpression(), !2675)
  %42 = zext nneg i32 %41 to i64, !dbg !2735
  %43 = getelementptr inbounds nuw %struct.StgTint, ptr @gStgTint, i64 %42, !dbg !2736
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !2737
    #dbg_value(ptr addrspace(271) %44, !2673, !DIExpression(), !2675)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 88, !dbg !2738
  %46 = load i8, ptr addrspace(271) %45, align 4, !dbg !2738
  %47 = zext i8 %46 to i32, !dbg !2740
  %48 = and i32 %47, 1, !dbg !2741
  %49 = icmp eq i32 %48, 0, !dbg !2742
  br i1 %49, label %50, label %65, !dbg !2743

50:                                               ; preds = %39
  %51 = icmp eq i32 %1, 1, !dbg !2744
  br i1 %51, label %88, label %52, !dbg !2747

52:                                               ; preds = %50
  store i8 3, ptr addrspace(271) %45, align 4, !dbg !2748
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !2749
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !2750
  %55 = getelementptr inbounds nuw [2 x %struct.StgTintColor], ptr %4, i64 %42, !dbg !2751
  %56 = sext i32 %1 to i64, !dbg !2751
  %57 = getelementptr inbounds %struct.StgTintColor, ptr %55, i64 %56, !dbg !2751
  call void @Vec4_Copy(ptr noundef %54, ptr noundef nonnull %57) #12, !dbg !2752
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !2753
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !2754
  %60 = xor i32 %1, 1, !dbg !2755
  %61 = sext i32 %60 to i64, !dbg !2756
  %62 = getelementptr inbounds %struct.StgTintColor, ptr %55, i64 %61, !dbg !2756
  call void @Vec4_Copy(ptr noundef %59, ptr noundef nonnull %62) #12, !dbg !2757
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !2758
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !2759
  call void @Vec4_Sub(ptr noundef %64, ptr noundef %59, ptr noundef %54) #12, !dbg !2760
  br label %85, !dbg !2761

65:                                               ; preds = %39
  %66 = icmp eq i32 %1, 0, !dbg !2762
  br i1 %66, label %67, label %70, !dbg !2765

67:                                               ; preds = %65
  %68 = and i32 %47, 2, !dbg !2766
  %69 = icmp eq i32 %68, 0, !dbg !2769
  br i1 %69, label %73, label %88, !dbg !2770

70:                                               ; preds = %65
  %71 = and i32 %47, 4, !dbg !2771
  %72 = icmp eq i32 %71, 0, !dbg !2774
  br i1 %72, label %73, label %88, !dbg !2775

73:                                               ; preds = %70, %67
  %74 = phi i8 [ 3, %67 ], [ 5, %70 ], !dbg !2776
  store i8 %74, ptr addrspace(271) %45, align 4, !dbg !2776
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !2777
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !2778
  tail call void @Vec4_Copy(ptr noundef %76, ptr noundef nonnull %43) #12, !dbg !2779
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !2780
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !2781
  %79 = getelementptr inbounds nuw [2 x %struct.StgTintColor], ptr %4, i64 %42, !dbg !2782
  %80 = xor i32 %1, 1, !dbg !2783
  %81 = sext i32 %80 to i64, !dbg !2782
  %82 = getelementptr inbounds %struct.StgTintColor, ptr %79, i64 %81, !dbg !2782
  call void @Vec4_Copy(ptr noundef %78, ptr noundef nonnull %82) #12, !dbg !2784
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !2785
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !2786
  call void @Vec4_Sub(ptr noundef %84, ptr noundef %78, ptr noundef %76) #12, !dbg !2787
  br label %85

85:                                               ; preds = %73, %52
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !2788
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !2789
  call void @Ramp_Start(ptr noundef %87, float noundef %2, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !2790
  br label %88, !dbg !2791

88:                                               ; preds = %70, %67, %50, %85
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2791
  ret void, !dbg !2792
}

; Function Attrs: noimplicitfloat
declare !dbg !2793 dso_local ptr @BtlStage_GetList80() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2797 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgTint_GetColor0(ptr noundef writeonly captures(none) initializes((0, 16)) %0) local_unnamed_addr #10 !dbg !2800 {
    #dbg_value(ptr %0, !2805, !DIExpression(), !2806)
  %2 = load i32, ptr @gStgTintColor0, align 16, !dbg !2807
  store i32 %2, ptr %0, align 4, !dbg !2808
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgTintColor0, i64 4), align 4, !dbg !2809
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2810
  store i32 %3, ptr %4, align 4, !dbg !2811
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgTintColor0, i64 8), align 8, !dbg !2812
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2813
  store i32 %5, ptr %6, align 4, !dbg !2814
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgTintColor0, i64 12), align 4, !dbg !2815
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2816
  store i32 %7, ptr %8, align 4, !dbg !2817
  ret void, !dbg !2818
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @StgTint_GetWork() local_unnamed_addr #6 !dbg !2819 {
  ret ptr @gStgTint, !dbg !2823
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @StgTint_IsOn(i32 noundef %0) local_unnamed_addr #1 !dbg !2824 {
    #dbg_value(i32 %0, !2828, !DIExpression(), !2829)
  %2 = icmp ugt i32 %0, 3, !dbg !2830
  %3 = select i1 %2, i32 0, i32 %0, !dbg !2832
    #dbg_value(i32 %3, !2828, !DIExpression(), !2829)
  %4 = zext nneg i32 %3 to i64, !dbg !2833
  %5 = getelementptr inbounds nuw %struct.StgTint, ptr @gStgTint, i64 %4, !dbg !2833
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 88, !dbg !2834
  %7 = load i8, ptr %6, align 4, !dbg !2834
  %8 = and i8 %7, 1, !dbg !2835
  %9 = zext nneg i8 %8 to i32, !dbg !2835
  ret i32 %9, !dbg !2836
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgBlur_BeginDraw(ptr noundef initializes((0, 4)) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #2 !dbg !2837 {
    #dbg_value(ptr %0, !2846, !DIExpression(), !2853)
    #dbg_value(i32 %1, !2847, !DIExpression(), !2853)
    #dbg_value(i32 %2, !2848, !DIExpression(), !2853)
    #dbg_value(i32 %3, !2849, !DIExpression(), !2853)
    #dbg_value(i32 %4, !2850, !DIExpression(), !2853)
    #dbg_value(i32 %5, !2851, !DIExpression(), !2853)
    #dbg_value(i32 %6, !2852, !DIExpression(), !2853)
  %8 = tail call ptr @Dma_BeginDirect() #12, !dbg !2854
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2855
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !2856
  tail call void @Gfx_PutDefaultEnv(ptr noundef %0) #12, !dbg !2857
  %10 = load ptr addrspace(271), ptr %0, align 4, !dbg !2858
  store i64 1152921504606846982, ptr addrspace(271) %10, align 16, !dbg !2859
  %11 = load ptr addrspace(271), ptr %0, align 4, !dbg !2860
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !2861
  store i64 14, ptr addrspace(271) %12, align 8, !dbg !2862
  %13 = load ptr addrspace(271), ptr %0, align 4, !dbg !2863
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !2864
  store ptr addrspace(271) %14, ptr %0, align 4, !dbg !2865
  store i64 196608, ptr addrspace(271) %14, align 16, !dbg !2866
  %15 = load ptr addrspace(271), ptr %0, align 4, !dbg !2867
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !2868
  store i64 71, ptr addrspace(271) %16, align 8, !dbg !2869
  %17 = load ptr addrspace(271), ptr %0, align 4, !dbg !2870
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !2871
  store ptr addrspace(271) %18, ptr %0, align 4, !dbg !2872
  store i64 5117051104, ptr addrspace(271) %18, align 16, !dbg !2873
  %19 = load ptr addrspace(271), ptr %0, align 4, !dbg !2874
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !2875
  store i64 78, ptr addrspace(271) %20, align 8, !dbg !2876
  %21 = load ptr addrspace(271), ptr %0, align 4, !dbg !2877
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !2878
  store ptr addrspace(271) %22, ptr %0, align 4, !dbg !2879
  %23 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2880
  %24 = and i32 %23, 1, !dbg !2881
  %25 = icmp eq i32 %24, 0, !dbg !2882
  %26 = select i1 %25, i64 10267790848, i64 10267787264, !dbg !2883
  store i64 %26, ptr addrspace(271) %22, align 16, !dbg !2884
  %27 = load ptr addrspace(271), ptr %0, align 4, !dbg !2885
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !2886
  store i64 6, ptr addrspace(271) %28, align 8, !dbg !2887
  %29 = load ptr addrspace(271), ptr %0, align 4, !dbg !2888
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !2889
  store ptr addrspace(271) %30, ptr %0, align 4, !dbg !2890
  store i64 262480, ptr addrspace(271) %30, align 16, !dbg !2891
  %31 = load ptr addrspace(271), ptr %0, align 4, !dbg !2892
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !2893
  store i64 76, ptr addrspace(271) %32, align 8, !dbg !2894
  %33 = load ptr addrspace(271), ptr %0, align 4, !dbg !2895
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !2896
  store ptr addrspace(271) %34, ptr %0, align 4, !dbg !2897
  %35 = add nsw i32 %5, -1, !dbg !2898
  %36 = sext i32 %35 to i64, !dbg !2899
  %37 = shl nsw i64 %36, 16, !dbg !2900
  %38 = add i32 %6, 65535, !dbg !2901
  %39 = zext i32 %38 to i64, !dbg !2902
  %40 = shl i64 %39, 48, !dbg !2903
  %41 = or i64 %40, %37, !dbg !2904
  store i64 %41, ptr addrspace(271) %34, align 16, !dbg !2905
  %42 = load ptr addrspace(271), ptr %0, align 4, !dbg !2906
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !2907
  store i64 64, ptr addrspace(271) %43, align 8, !dbg !2908
  %44 = load ptr addrspace(271), ptr %0, align 4, !dbg !2909
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !2910
  store ptr addrspace(271) %45, ptr %0, align 4, !dbg !2911
  %46 = add nsw i32 %2, -1, !dbg !2912
  %47 = sext i32 %46 to i64, !dbg !2913
  %48 = shl nsw i64 %47, 14, !dbg !2914
  %49 = add i32 %4, 1073741823, !dbg !2915
  %50 = zext i32 %49 to i64, !dbg !2916
  %51 = shl i64 %50, 34, !dbg !2917
  %52 = or i64 %48, %51, !dbg !2918
  %53 = or disjoint i64 %52, 10, !dbg !2918
  store i64 %53, ptr addrspace(271) %45, align 16, !dbg !2919
  %54 = load ptr addrspace(271), ptr %0, align 4, !dbg !2920
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 8, !dbg !2921
  store i64 8, ptr addrspace(271) %55, align 8, !dbg !2922
  %56 = load ptr addrspace(271), ptr %0, align 4, !dbg !2923
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 16, !dbg !2924
  store ptr addrspace(271) %57, ptr %0, align 4, !dbg !2925
  ret void, !dbg !2926
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgBlur_EndDraw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !2927 {
    #dbg_value(ptr %0, !2931, !DIExpression(), !2932)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !2933
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2934
  tail call void @Dma_EndDirect(ptr noundef %3) #12, !dbg !2935
  ret void, !dbg !2936
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_PutStripTag(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #5 !dbg !2937 {
    #dbg_value(ptr %0, !2941, !DIExpression(), !2944)
    #dbg_value(i32 %1, !2942, !DIExpression(), !2944)
    #dbg_value(i32 %2, !2943, !DIExpression(), !2944)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !2945
  store i64 1152921504606846977, ptr addrspace(271) %4, align 16, !dbg !2946
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !2947
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2948
  store i64 14, ptr addrspace(271) %6, align 8, !dbg !2949
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !2950
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !2951
  store ptr addrspace(271) %8, ptr %0, align 4, !dbg !2952
  store i64 348, ptr addrspace(271) %8, align 16, !dbg !2953
  %9 = load ptr addrspace(271), ptr %0, align 4, !dbg !2954
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !2955
  store i64 0, ptr addrspace(271) %10, align 8, !dbg !2956
  %11 = load ptr addrspace(271), ptr %0, align 4, !dbg !2957
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !2958
  store ptr addrspace(271) %12, ptr %0, align 4, !dbg !2959
  %13 = or i32 %1, 32768, !dbg !2960
  %14 = sext i32 %13 to i64, !dbg !2961
  %15 = or i64 %14, 4899916394579099648, !dbg !2962
  store i64 %15, ptr addrspace(271) %12, align 16, !dbg !2963
  %16 = load ptr addrspace(271), ptr %0, align 4, !dbg !2964
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !2965
  store i64 21279, ptr addrspace(271) %17, align 8, !dbg !2966
  %18 = load ptr addrspace(271), ptr %0, align 4, !dbg !2967
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !2968
  store ptr addrspace(271) %19, ptr %0, align 4, !dbg !2969
  ret void, !dbg !2970
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @StgBlur_Nop(ptr noundef readnone captures(none) %0) local_unnamed_addr #6 !dbg !2971 {
    #dbg_value(ptr %0, !2973, !DIExpression(), !2974)
  ret void, !dbg !2975
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetColor0Rgba(i32 noundef %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, i8 noundef %4) local_unnamed_addr #0 !dbg !1706 {
    #dbg_value(i32 %0, !1705, !DIExpression(), !2976)
    #dbg_value(i8 %1, !1710, !DIExpression(), !2976)
    #dbg_value(i8 %2, !1711, !DIExpression(), !2976)
    #dbg_value(i8 %3, !1712, !DIExpression(), !2976)
    #dbg_value(i8 %4, !1713, !DIExpression(), !2976)
  %6 = zext i8 %1 to i32, !dbg !2977
  %7 = zext i8 %2 to i32, !dbg !2978
  %8 = shl nuw nsw i32 %7, 8, !dbg !2979
  %9 = or disjoint i32 %8, %6, !dbg !2980
  %10 = zext i8 %3 to i32, !dbg !2981
  %11 = shl nuw nsw i32 %10, 16, !dbg !2982
  %12 = or disjoint i32 %9, %11, !dbg !2983
  %13 = zext i8 %4 to i32, !dbg !2984
  %14 = shl nuw i32 %13, 24, !dbg !2985
  %15 = or disjoint i32 %12, %14, !dbg !2986
    #dbg_value(i32 %0, !1716, !DIExpression(), !2987)
    #dbg_value(i32 %15, !1721, !DIExpression(), !2987)
  %16 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !2989
  %17 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %16, i32 %0, !dbg !2989
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !2990
  store i32 %15, ptr addrspace(271) %18, align 8, !dbg !2991
  ret void, !dbg !2992
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetColor1Rgba(i32 noundef %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, i8 noundef %4) local_unnamed_addr #0 !dbg !1728 {
    #dbg_value(i32 %0, !1727, !DIExpression(), !2993)
    #dbg_value(i8 %1, !1730, !DIExpression(), !2993)
    #dbg_value(i8 %2, !1731, !DIExpression(), !2993)
    #dbg_value(i8 %3, !1732, !DIExpression(), !2993)
    #dbg_value(i8 %4, !1733, !DIExpression(), !2993)
  %6 = zext i8 %1 to i32, !dbg !2994
  %7 = zext i8 %2 to i32, !dbg !2995
  %8 = shl nuw nsw i32 %7, 8, !dbg !2996
  %9 = or disjoint i32 %8, %6, !dbg !2997
  %10 = zext i8 %3 to i32, !dbg !2998
  %11 = shl nuw nsw i32 %10, 16, !dbg !2999
  %12 = or disjoint i32 %9, %11, !dbg !3000
  %13 = zext i8 %4 to i32, !dbg !3001
  %14 = shl nuw i32 %13, 24, !dbg !3002
  %15 = or disjoint i32 %12, %14, !dbg !3003
    #dbg_value(i32 %0, !1736, !DIExpression(), !3004)
    #dbg_value(i32 %15, !1739, !DIExpression(), !3004)
  %16 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3006
  %17 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %16, i32 %0, !dbg !3006
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 52, !dbg !3007
  store i32 %15, ptr addrspace(271) %18, align 4, !dbg !3008
  ret void, !dbg !3009
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetColor2Rgba(i32 noundef %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, i8 noundef %4) local_unnamed_addr #0 !dbg !1746 {
    #dbg_value(i32 %0, !1745, !DIExpression(), !3010)
    #dbg_value(i8 %1, !1748, !DIExpression(), !3010)
    #dbg_value(i8 %2, !1749, !DIExpression(), !3010)
    #dbg_value(i8 %3, !1750, !DIExpression(), !3010)
    #dbg_value(i8 %4, !1751, !DIExpression(), !3010)
  %6 = zext i8 %1 to i32, !dbg !3011
  %7 = zext i8 %2 to i32, !dbg !3012
  %8 = shl nuw nsw i32 %7, 8, !dbg !3013
  %9 = or disjoint i32 %8, %6, !dbg !3014
  %10 = zext i8 %3 to i32, !dbg !3015
  %11 = shl nuw nsw i32 %10, 16, !dbg !3016
  %12 = or disjoint i32 %9, %11, !dbg !3017
  %13 = zext i8 %4 to i32, !dbg !3018
  %14 = shl nuw i32 %13, 24, !dbg !3019
  %15 = or disjoint i32 %12, %14, !dbg !3020
    #dbg_value(i32 %0, !1754, !DIExpression(), !3021)
    #dbg_value(i32 %15, !1757, !DIExpression(), !3021)
  %16 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3023
  %17 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %16, i32 %0, !dbg !3023
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 56, !dbg !3024
  store i32 %15, ptr addrspace(271) %18, align 8, !dbg !3025
  ret void, !dbg !3026
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetColor3Rgba(i32 noundef %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, i8 noundef %4) local_unnamed_addr #0 !dbg !1764 {
    #dbg_value(i32 %0, !1763, !DIExpression(), !3027)
    #dbg_value(i8 %1, !1766, !DIExpression(), !3027)
    #dbg_value(i8 %2, !1767, !DIExpression(), !3027)
    #dbg_value(i8 %3, !1768, !DIExpression(), !3027)
    #dbg_value(i8 %4, !1769, !DIExpression(), !3027)
  %6 = zext i8 %1 to i32, !dbg !3028
  %7 = zext i8 %2 to i32, !dbg !3029
  %8 = shl nuw nsw i32 %7, 8, !dbg !3030
  %9 = or disjoint i32 %8, %6, !dbg !3031
  %10 = zext i8 %3 to i32, !dbg !3032
  %11 = shl nuw nsw i32 %10, 16, !dbg !3033
  %12 = or disjoint i32 %9, %11, !dbg !3034
  %13 = zext i8 %4 to i32, !dbg !3035
  %14 = shl nuw i32 %13, 24, !dbg !3036
  %15 = or disjoint i32 %12, %14, !dbg !3037
    #dbg_value(i32 %0, !1772, !DIExpression(), !3038)
    #dbg_value(i32 %15, !1775, !DIExpression(), !3038)
  %16 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3040
  %17 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %16, i32 %0, !dbg !3040
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 60, !dbg !3041
  store i32 %15, ptr addrspace(271) %18, align 4, !dbg !3042
  ret void, !dbg !3043
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgBlur_Draw(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !3044 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3099
    #dbg_assign(i1 poison, !3058, !DIExpression(), !3099, ptr %4, !DIExpression(), !3100)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !3101
    #dbg_assign(i1 poison, !3059, !DIExpression(), !3101, ptr %5, !DIExpression(), !3100)
  %6 = alloca %struct.StgBlurDraw, align 4, !DIAssignID !3102
    #dbg_assign(i1 poison, !3060, !DIExpression(), !3102, ptr %6, !DIExpression(), !3100)
  %7 = alloca [4 x [4 x i32]], align 16, !DIAssignID !3103
    #dbg_assign(i1 poison, !3087, !DIExpression(), !3103, ptr %7, !DIExpression(), !3104)
  %8 = alloca [4 x [4 x i32]], align 16, !DIAssignID !3105
    #dbg_assign(i1 poison, !3090, !DIExpression(), !3105, ptr %8, !DIExpression(), !3104)
    #dbg_value(i32 %0, !3055, !DIExpression(), !3100)
    #dbg_value(i32 %1, !3056, !DIExpression(), !3100)
    #dbg_value(ptr %2, !3057, !DIExpression(), !3100)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3106
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3107
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3108
  %9 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3109
  %10 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %9, i32 %1, !dbg !3110
    #dbg_value(ptr addrspace(271) %10, !3061, !DIExpression(), !3100)
    #dbg_value(i32 512, !3062, !DIExpression(), !3100)
    #dbg_value(i32 256, !3063, !DIExpression(), !3100)
    #dbg_value(i32 448, !3065, !DIExpression(), !3100)
    #dbg_value(i32 224, !3066, !DIExpression(), !3100)
    #dbg_value(i32 0, !3067, !DIExpression(), !3100)
    #dbg_value(i32 0, !3064, !DIExpression(), !3100)
    #dbg_value(i32 512, !3068, !DIExpression(), !3100)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !3111
  %12 = load i64, ptr addrspace(271) %11, align 8, !dbg !3111
  %13 = and i64 %12, -72057589759737856, !dbg !3113
  %14 = icmp eq i64 %13, 0, !dbg !3114
  br i1 %14, label %15, label %19, !dbg !3115

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !3116
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !3116
  %18 = icmp ult i32 %17, 16777216, !dbg !3117
  br i1 %18, label %402, label %19, !dbg !3118

19:                                               ; preds = %15, %3
  %20 = icmp eq i32 %0, 0, !dbg !3119
  br i1 %20, label %25, label %21, !dbg !3121

21:                                               ; preds = %19
    #dbg_value(i32 256, !3062, !DIExpression(), !3100)
    #dbg_value(i32 128, !3063, !DIExpression(), !3100)
  %22 = icmp eq i32 %1, 1, !dbg !3122
  %23 = select i1 %22, i32 256, i32 0, !dbg !3124
    #dbg_value(i32 %23, !3064, !DIExpression(), !3100)
  %24 = add nuw nsw i32 %23, 256, !dbg !3125
    #dbg_value(i32 %24, !3068, !DIExpression(), !3100)
    #dbg_value(i32 %24, !3069, !DIExpression(), !3100)
  br label %25, !dbg !3126

25:                                               ; preds = %19, %21
  %26 = phi i32 [ %24, %21 ], [ 512, %19 ], !dbg !3100
  %27 = phi i32 [ %23, %21 ], [ 0, %19 ], !dbg !3100
  %28 = phi i32 [ 128, %21 ], [ 256, %19 ], !dbg !3100
  %29 = phi i32 [ 256, %21 ], [ 512, %19 ], !dbg !3100
    #dbg_value(i32 %29, !3062, !DIExpression(), !3100)
    #dbg_value(i32 %28, !3063, !DIExpression(), !3100)
    #dbg_value(i32 %27, !3064, !DIExpression(), !3100)
    #dbg_value(i32 %26, !3068, !DIExpression(), !3100)
    #dbg_value(i32 %26, !3069, !DIExpression(), !3100)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !3127
  %31 = load i32, ptr addrspace(271) %30, align 8, !dbg !3127
  %32 = icmp eq i32 %31, 0, !dbg !3129
  br i1 %32, label %36, label %33, !dbg !3130

33:                                               ; preds = %25
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !3131
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !3133
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %35) #12, !dbg !3134
  br label %39, !dbg !3135

36:                                               ; preds = %25
  call void @Mtx_Copy(ptr noundef nonnull %5, ptr noundef %2) #12, !dbg !3136
  call void @Mtx_ClearTrans(ptr noundef nonnull %5) #12, !dbg !3138
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !3139
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !3140
  call void @Mtx_MulVec4(ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef %38) #12, !dbg !3141
  br label %39

39:                                               ; preds = %36, %33
    #dbg_value(ptr %6, !2846, !DIExpression(), !3142)
    #dbg_value(i32 %27, !2847, !DIExpression(), !3142)
    #dbg_value(i32 %26, !2848, !DIExpression(), !3142)
    #dbg_value(i32 %29, !2849, !DIExpression(), !3142)
    #dbg_value(i32 448, !2850, !DIExpression(), !3142)
    #dbg_value(i32 %28, !2851, !DIExpression(), !3142)
    #dbg_value(i32 224, !2852, !DIExpression(), !3142)
  %40 = call ptr @Dma_BeginDirect() #12, !dbg !3144
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !3145
  store ptr addrspace(271) %41, ptr %6, align 4, !dbg !3146, !DIAssignID !3147
    #dbg_assign(ptr addrspace(271) %41, !3060, !DIExpression(), !3147, ptr %6, !DIExpression(), !3100)
  call void @Gfx_PutDefaultEnv(ptr noundef nonnull %6) #12, !dbg !3148
  %42 = load ptr addrspace(271), ptr %6, align 4, !dbg !3149
  store i64 1152921504606846982, ptr addrspace(271) %42, align 16, !dbg !3150
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !3151
  store i64 14, ptr addrspace(271) %43, align 8, !dbg !3152
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !3153
    #dbg_assign(ptr addrspace(271) %44, !3060, !DIExpression(), !3154, ptr %6, !DIExpression(), !3100)
  store i64 196608, ptr addrspace(271) %44, align 16, !dbg !3155
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !3156
  store i64 71, ptr addrspace(271) %45, align 8, !dbg !3157
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 32, !dbg !3158
    #dbg_assign(ptr addrspace(271) %46, !3060, !DIExpression(), !3159, ptr %6, !DIExpression(), !3100)
  store i64 5117051104, ptr addrspace(271) %46, align 16, !dbg !3160
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 40, !dbg !3161
  store i64 78, ptr addrspace(271) %47, align 8, !dbg !3162
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 48, !dbg !3163
    #dbg_assign(ptr addrspace(271) %48, !3060, !DIExpression(), !3164, ptr %6, !DIExpression(), !3100)
  %49 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3165
  %50 = and i32 %49, 1, !dbg !3166
  %51 = icmp eq i32 %50, 0, !dbg !3167
  %52 = select i1 %51, i64 10267790848, i64 10267787264, !dbg !3168
  store i64 %52, ptr addrspace(271) %48, align 16, !dbg !3169
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 56, !dbg !3170
  store i64 6, ptr addrspace(271) %53, align 8, !dbg !3171
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 64, !dbg !3172
    #dbg_assign(ptr addrspace(271) %54, !3060, !DIExpression(), !3173, ptr %6, !DIExpression(), !3100)
  store i64 262480, ptr addrspace(271) %54, align 16, !dbg !3174
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 72, !dbg !3175
  store i64 76, ptr addrspace(271) %55, align 8, !dbg !3176
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 80, !dbg !3177
    #dbg_assign(ptr addrspace(271) %56, !3060, !DIExpression(), !3178, ptr %6, !DIExpression(), !3100)
  %57 = add nsw i32 %28, -1, !dbg !3179
  %58 = zext nneg i32 %57 to i64, !dbg !3180
  %59 = shl nuw nsw i64 %58, 16, !dbg !3181
  %60 = or disjoint i64 %59, 62768919806476288, !dbg !3182
  store i64 %60, ptr addrspace(271) %56, align 16, !dbg !3183
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 88, !dbg !3184
  store i64 64, ptr addrspace(271) %61, align 8, !dbg !3185
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 96, !dbg !3186
    #dbg_assign(ptr addrspace(271) %62, !3060, !DIExpression(), !3187, ptr %6, !DIExpression(), !3100)
  %63 = add nsw i32 %26, -1, !dbg !3188
  %64 = zext nneg i32 %63 to i64, !dbg !3189
  %65 = shl nuw nsw i64 %64, 14, !dbg !3190
  %66 = or i64 %65, 7679401525258, !dbg !3191
  store i64 %66, ptr addrspace(271) %62, align 16, !dbg !3192
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 104, !dbg !3193
  store i64 8, ptr addrspace(271) %67, align 8, !dbg !3194
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 112, !dbg !3195
  store ptr addrspace(271) %68, ptr %6, align 4, !dbg !3196, !DIAssignID !3197
    #dbg_assign(ptr addrspace(271) %68, !3060, !DIExpression(), !3197, ptr %6, !DIExpression(), !3100)
    #dbg_assign(i1 poison, !3072, !DIExpression(), !3198, ptr @__const.StgBlur_Draw.tbp, !DIExpression(), !3199)
    #dbg_assign(i1 poison, !3075, !DIExpression(), !3200, ptr @__const.StgBlur_Draw.fbp, !DIExpression(), !3199)
  call void @Dma_PutTexStrips(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 0, i32 noundef %28, i32 noundef 224, i32 noundef 0, i32 noundef 0, i32 noundef %27, i32 noundef 0, i32 noundef %26, i32 noundef 448, i32 noundef 0, i32 noundef 0, i32 noundef -2139062144, i32 noundef 0) #12, !dbg !3201
    #dbg_value(float 1.000000e+00, !3071, !DIExpression(), !3100)
    #dbg_value(i32 0, !3070, !DIExpression(), !3100)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 36
    #dbg_value(i32 0, !3067, !DIExpression(), !3100)
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !3202
  %71 = icmp sgt i32 %70, 0, !dbg !3203
  %72 = load ptr addrspace(271), ptr %6, align 4, !dbg !3204
  br i1 %71, label %73, label %170, !dbg !3205

73:                                               ; preds = %39
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44
  %77 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 60
  %79 = shl nuw nsw i32 %28, 4
  %80 = add nuw nsw i32 %79, -2147454976
  %81 = zext i32 %80 to i64
  br label %82, !dbg !3205

82:                                               ; preds = %73, %82
  %83 = phi ptr addrspace(271) [ %72, %73 ], [ %159, %82 ], !dbg !3206
  %84 = phi i32 [ 0, %73 ], [ %160, %82 ]
  %85 = phi float [ 1.000000e+00, %73 ], [ %161, %82 ]
    #dbg_value(i32 %84, !3070, !DIExpression(), !3100)
    #dbg_value(float %85, !3071, !DIExpression(), !3100)
  %86 = load float, ptr addrspace(271) %74, align 8, !dbg !3207
  %87 = fmul float %85, %86, !dbg !3208
  %88 = fptosi float %87 to i32, !dbg !3209
    #dbg_value(i32 %88, !3076, !DIExpression(), !3210)
  %89 = fptosi float %85 to i32, !dbg !3211
  %90 = sitofp i32 %89 to float, !dbg !3212
  %91 = load float, ptr addrspace(271) %75, align 8, !dbg !3213
  %92 = fmul float %91, %90, !dbg !3214
  %93 = load float, ptr %4, align 4, !dbg !3215
  %94 = fmul float %92, %93, !dbg !3216
  %95 = fptosi float %94 to i32, !dbg !3217
    #dbg_value(i32 %95, !3079, !DIExpression(), !3210)
  %96 = load float, ptr addrspace(271) %76, align 4, !dbg !3218
  %97 = fmul float %85, %96, !dbg !3219
  %98 = load float, ptr %77, align 4, !dbg !3220
  %99 = fmul float %97, %98, !dbg !3221
  %100 = fptosi float %99 to i32, !dbg !3222
    #dbg_value(i32 %100, !3080, !DIExpression(), !3210)
    #dbg_value(i32 0, !3081, !DIExpression(), !3210)
    #dbg_value(i32 0, !3082, !DIExpression(), !3210)
  %101 = call i32 @llvm.smax.i32(i32 %95, i32 0), !dbg !3223
    #dbg_value(i32 %101, !3079, !DIExpression(), !3210)
    #dbg_value(i32 poison, !3081, !DIExpression(), !3210)
  %102 = call i32 @llvm.smax.i32(i32 %100, i32 0), !dbg !3225
    #dbg_value(i32 %102, !3080, !DIExpression(), !3210)
    #dbg_value(i32 poison, !3082, !DIExpression(), !3210)
  %103 = add nsw i32 %101, %88, !dbg !3227
    #dbg_value(i32 %103, !3083, !DIExpression(), !3210)
  %104 = call i32 @llvm.smin.i32(i32 %95, i32 0), !dbg !3228
    #dbg_value(!DIArgList(i32 %88, i32 %104), !3084, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !3210)
  %105 = add nsw i32 %102, %88, !dbg !3229
    #dbg_value(i32 %105, !3086, !DIExpression(), !3210)
  %106 = call i32 @llvm.smin.i32(i32 %100, i32 0), !dbg !3230
  %107 = sub i32 %106, %88, !dbg !3230
    #dbg_value(!DIArgList(i32 %88, i32 %106), !3085, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !3210)
  store i64 1152921504606846978, ptr addrspace(271) %83, align 16, !dbg !3231
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 8, !dbg !3232
  store i64 14, ptr addrspace(271) %108, align 8, !dbg !3233
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 16, !dbg !3234
    #dbg_assign(ptr addrspace(271) %109, !3060, !DIExpression(), !3235, ptr %6, !DIExpression(), !3100)
  %110 = and i32 %84, 1, !dbg !3236
  %111 = zext nneg i32 %110 to i64, !dbg !3237
  %112 = getelementptr inbounds nuw i32, ptr @__const.StgBlur_Draw.tbp, i64 %111, !dbg !3237
  %113 = load i32, ptr %112, align 4, !dbg !3237
  %114 = zext i32 %113 to i64, !dbg !3238
  %115 = or i64 %114, 9126871040, !dbg !3239
  store i64 %115, ptr addrspace(271) %109, align 16, !dbg !3240
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 24, !dbg !3241
  store i64 6, ptr addrspace(271) %116, align 8, !dbg !3242
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 32, !dbg !3243
    #dbg_assign(ptr addrspace(271) %117, !3060, !DIExpression(), !3244, ptr %6, !DIExpression(), !3100)
  %118 = xor i32 %110, 1, !dbg !3245
  %119 = zext nneg i32 %118 to i64, !dbg !3246
  %120 = getelementptr inbounds nuw i32, ptr @__const.StgBlur_Draw.fbp, i64 %119, !dbg !3246
  %121 = load i32, ptr %120, align 4, !dbg !3246
  %122 = or i32 %121, 262144, !dbg !3247
  %123 = zext i32 %122 to i64, !dbg !3248
  store i64 %123, ptr addrspace(271) %117, align 16, !dbg !3249
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 40, !dbg !3250
  store i64 76, ptr addrspace(271) %124, align 8, !dbg !3251
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 48, !dbg !3252
  store ptr addrspace(271) %125, ptr %6, align 4, !dbg !3253, !DIAssignID !3254
    #dbg_assign(ptr addrspace(271) %125, !3060, !DIExpression(), !3254, ptr %6, !DIExpression(), !3100)
    #dbg_value(i32 poison, !3067, !DIExpression(), !3100)
  call void @Dma_PutTexStrips(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 0, i32 noundef %28, i32 noundef 224, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %28, i32 noundef 224, i32 noundef 8, i32 noundef 8, i32 noundef -2139062144, i32 noundef 0) #12, !dbg !3255
  %126 = load ptr addrspace(271), ptr %6, align 4, !dbg !3256
  store i64 1152921504606846978, ptr addrspace(271) %126, align 16, !dbg !3257
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 8, !dbg !3258
  store i64 14, ptr addrspace(271) %127, align 8, !dbg !3259
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 16, !dbg !3260
    #dbg_assign(ptr addrspace(271) %128, !3060, !DIExpression(), !3261, ptr %6, !DIExpression(), !3100)
  store i64 342, ptr addrspace(271) %128, align 16, !dbg !3262
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 24, !dbg !3263
  store i64 0, ptr addrspace(271) %129, align 8, !dbg !3264
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 32, !dbg !3265
    #dbg_assign(ptr addrspace(271) %130, !3060, !DIExpression(), !3266, ptr %6, !DIExpression(), !3100)
  %131 = load i32, ptr addrspace(271) %78, align 4, !dbg !3267
  %132 = zext i32 %131 to i64, !dbg !3268
  %133 = or disjoint i64 %132, 4575657221408423936, !dbg !3269
  store i64 %133, ptr addrspace(271) %130, align 16, !dbg !3270
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 40, !dbg !3271
  store i64 1, ptr addrspace(271) %134, align 8, !dbg !3272
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 48, !dbg !3273
    #dbg_assign(ptr addrspace(271) %135, !3060, !DIExpression(), !3274, ptr %6, !DIExpression(), !3100)
  store i64 4899916394579132417, ptr addrspace(271) %135, align 16, !dbg !3275
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 56, !dbg !3276
  store i64 21331, ptr addrspace(271) %136, align 8, !dbg !3277
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 64, !dbg !3278
    #dbg_assign(ptr addrspace(271) %137, !3060, !DIExpression(), !3279, ptr %6, !DIExpression(), !3100)
  %138 = shl i32 %103, 4, !dbg !3280
  %139 = or disjoint i32 %138, 8, !dbg !3281
  %140 = sext i32 %139 to i64, !dbg !3282
  %141 = shl i32 %105, 4, !dbg !3283
  %142 = or disjoint i32 %141, 8, !dbg !3284
  %143 = sext i32 %142 to i64, !dbg !3285
  %144 = shl nsw i64 %143, 16, !dbg !3286
  %145 = or i64 %144, %140, !dbg !3287
  store i64 %145, ptr addrspace(271) %137, align 16, !dbg !3288
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 72, !dbg !3289
  store i64 1912631296, ptr addrspace(271) %146, align 8, !dbg !3290
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 80, !dbg !3291
    #dbg_assign(ptr addrspace(271) %147, !3060, !DIExpression(), !3292, ptr %6, !DIExpression(), !3100)
  %148 = sub i32 %28, %88, !dbg !3228
  %149 = add i32 %148, %104, !dbg !3293
  %150 = shl i32 %149, 4, !dbg !3294
  %151 = or disjoint i32 %150, 8, !dbg !3295
  %152 = sext i32 %151 to i64, !dbg !3296
  %153 = shl i32 %107, 4, !dbg !3297
  %154 = add i32 %153, 3592, !dbg !3298
  %155 = sext i32 %154 to i64, !dbg !3299
  %156 = shl nsw i64 %155, 16, !dbg !3300
  %157 = or i64 %156, %152, !dbg !3301
  store i64 %157, ptr addrspace(271) %147, align 16, !dbg !3302
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 88, !dbg !3303
  store i64 %81, ptr addrspace(271) %158, align 8, !dbg !3304
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 96, !dbg !3305
  store ptr addrspace(271) %159, ptr %6, align 4, !dbg !3306, !DIAssignID !3307
    #dbg_assign(ptr addrspace(271) %159, !3060, !DIExpression(), !3307, ptr %6, !DIExpression(), !3100)
  %160 = add nuw nsw i32 %84, 1, !dbg !3308
    #dbg_value(i32 %160, !3070, !DIExpression(), !3100)
  %161 = fadd float %85, %85, !dbg !3309
    #dbg_value(float %161, !3071, !DIExpression(), !3100)
  %162 = load i32, ptr addrspace(271) %69, align 4, !dbg !3202
  %163 = icmp slt i32 %160, %162, !dbg !3310
  br i1 %163, label %82, label %164, !dbg !3311, !llvm.loop !3312

164:                                              ; preds = %82
  %165 = getelementptr inbounds nuw i32, ptr @__const.StgBlur_Draw.tbp, i64 %119
  %166 = load i32, ptr %165, align 4
  %167 = or i32 %166, 536936448, !dbg !3315
  %168 = sext i32 %167 to i64, !dbg !3316
  %169 = or i64 %168, 8589934592, !dbg !3317
  br label %170, !dbg !3311

170:                                              ; preds = %164, %39
  %171 = phi ptr addrspace(271) [ %159, %164 ], [ %72, %39 ], !dbg !3204
  %172 = phi i64 [ %169, %164 ], [ 9126871040, %39 ], !dbg !3100
  store i64 1152921504606846980, ptr addrspace(271) %171, align 16, !dbg !3318
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 8, !dbg !3319
  store i64 14, ptr addrspace(271) %173, align 8, !dbg !3320
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 16, !dbg !3321
    #dbg_assign(ptr addrspace(271) %174, !3060, !DIExpression(), !3322, ptr %6, !DIExpression(), !3100)
  %175 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3323
  %176 = and i32 %175, 1, !dbg !3324
  %177 = icmp eq i32 %176, 0, !dbg !3325
  %178 = select i1 %177, i64 524400, i64 524288, !dbg !3326
  store i64 %178, ptr addrspace(271) %174, align 16, !dbg !3327
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 24, !dbg !3328
  store i64 76, ptr addrspace(271) %179, align 8, !dbg !3329
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 32, !dbg !3330
    #dbg_assign(ptr addrspace(271) %180, !3060, !DIExpression(), !3331, ptr %6, !DIExpression(), !3100)
  %181 = zext nneg i32 %27 to i64, !dbg !3332
  %182 = shl nuw nsw i64 %64, 16, !dbg !3333
  %183 = or disjoint i64 %182, %181, !dbg !3334
  %184 = or disjoint i64 %183, 125819314589663232, !dbg !3335
  store i64 %184, ptr addrspace(271) %180, align 16, !dbg !3336
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 40, !dbg !3337
  store i64 64, ptr addrspace(271) %185, align 8, !dbg !3338
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 48, !dbg !3339
    #dbg_assign(ptr addrspace(271) %186, !3060, !DIExpression(), !3340, ptr %6, !DIExpression(), !3100)
  store i64 %172, ptr addrspace(271) %186, align 16, !dbg !3341
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 56, !dbg !3342
  store i64 6, ptr addrspace(271) %187, align 8, !dbg !3343
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 64, !dbg !3344
    #dbg_assign(ptr addrspace(271) %188, !3060, !DIExpression(), !3345, ptr %6, !DIExpression(), !3100)
  %189 = shl nuw nsw i64 %58, 14, !dbg !3346
  %190 = or i64 %189, 3831110828042, !dbg !3347
  store i64 %190, ptr addrspace(271) %188, align 16, !dbg !3348
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 72, !dbg !3349
  store i64 8, ptr addrspace(271) %191, align 8, !dbg !3350
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 80, !dbg !3351
  store ptr addrspace(271) %192, ptr %6, align 4, !dbg !3352, !DIAssignID !3353
    #dbg_assign(ptr addrspace(271) %192, !3060, !DIExpression(), !3353, ptr %6, !DIExpression(), !3100)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !3354
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !3355
  %193 = load float, ptr %4, align 4, !dbg !3356
  %194 = fmul float %193, 5.000000e-01, !dbg !3357
  %195 = fadd float %194, 5.000000e-01, !dbg !3358
  %196 = uitofp nneg i32 %29 to float, !dbg !3359
  %197 = fmul float %195, %196, !dbg !3360
  %198 = fptosi float %197 to i32, !dbg !3361
    #dbg_value(i32 %198, !3091, !DIExpression(), !3104)
  %199 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3362
  %200 = load float, ptr %199, align 4, !dbg !3362
  %201 = fmul float %200, 5.000000e-01, !dbg !3363
  %202 = fadd float %201, 5.000000e-01, !dbg !3364
  %203 = fmul float %202, 4.480000e+02, !dbg !3365
  %204 = fptosi float %203 to i32, !dbg !3366
    #dbg_value(i32 %204, !3092, !DIExpression(), !3104)
  %205 = sdiv i32 %198, 2, !dbg !3367
    #dbg_value(i32 %205, !3093, !DIExpression(), !3104)
  %206 = sdiv i32 %204, 2, !dbg !3368
    #dbg_value(i32 %206, !3094, !DIExpression(), !3104)
  %207 = sub nsw i32 %29, %198, !dbg !3369
    #dbg_value(i32 %207, !3095, !DIExpression(), !3104)
  %208 = sub nsw i32 448, %204, !dbg !3370
    #dbg_value(i32 %208, !3096, !DIExpression(), !3104)
  %209 = sub nsw i32 %28, %205, !dbg !3371
    #dbg_value(i32 %209, !3097, !DIExpression(), !3104)
  %210 = sub nsw i32 224, %206, !dbg !3372
    #dbg_value(i32 %210, !3098, !DIExpression(), !3104)
  store i32 0, ptr %8, align 16, !dbg !3373, !DIAssignID !3374
    #dbg_assign(i32 0, !3090, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3374, ptr %8, !DIExpression(), !3104)
  %211 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !3375
  store i32 0, ptr %211, align 4, !dbg !3376, !DIAssignID !3377
    #dbg_assign(i32 0, !3090, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3377, ptr %211, !DIExpression(), !3104)
  %212 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !3378
  store i32 0, ptr %212, align 8, !dbg !3379, !DIAssignID !3380
    #dbg_assign(i32 0, !3090, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3380, ptr %212, !DIExpression(), !3104)
  %213 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !3381
  store i32 0, ptr %213, align 4, !dbg !3382, !DIAssignID !3383
    #dbg_assign(i32 0, !3090, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3383, ptr %213, !DIExpression(), !3104)
  %214 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !3384
  store i32 %29, ptr %214, align 16, !dbg !3385, !DIAssignID !3386
    #dbg_assign(i32 %29, !3090, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3386, ptr %214, !DIExpression(), !3104)
  %215 = getelementptr inbounds nuw i8, ptr %8, i64 20, !dbg !3387
  store i32 0, ptr %215, align 4, !dbg !3388, !DIAssignID !3389
    #dbg_assign(i32 0, !3090, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3389, ptr %215, !DIExpression(), !3104)
  %216 = getelementptr inbounds nuw i8, ptr %8, i64 24, !dbg !3390
  store i32 %28, ptr %216, align 8, !dbg !3391, !DIAssignID !3392
    #dbg_assign(i32 %28, !3090, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3392, ptr %216, !DIExpression(), !3104)
  %217 = getelementptr inbounds nuw i8, ptr %8, i64 28, !dbg !3393
  store i32 0, ptr %217, align 4, !dbg !3394, !DIAssignID !3395
    #dbg_assign(i32 0, !3090, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3395, ptr %217, !DIExpression(), !3104)
  %218 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !3396
  store i32 %29, ptr %218, align 16, !dbg !3397, !DIAssignID !3398
    #dbg_assign(i32 %29, !3090, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3398, ptr %218, !DIExpression(), !3104)
  %219 = getelementptr inbounds nuw i8, ptr %8, i64 36, !dbg !3399
  store i32 448, ptr %219, align 4, !dbg !3400, !DIAssignID !3401
    #dbg_assign(i32 448, !3090, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3401, ptr %219, !DIExpression(), !3104)
  %220 = getelementptr inbounds nuw i8, ptr %8, i64 40, !dbg !3402
  store i32 %28, ptr %220, align 8, !dbg !3403, !DIAssignID !3404
    #dbg_assign(i32 %28, !3090, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3404, ptr %220, !DIExpression(), !3104)
  %221 = getelementptr inbounds nuw i8, ptr %8, i64 44, !dbg !3405
  store i32 224, ptr %221, align 4, !dbg !3406, !DIAssignID !3407
    #dbg_assign(i32 224, !3090, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3407, ptr %221, !DIExpression(), !3104)
  %222 = getelementptr inbounds nuw i8, ptr %8, i64 48, !dbg !3408
  store i32 0, ptr %222, align 16, !dbg !3409, !DIAssignID !3410
    #dbg_assign(i32 0, !3090, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3410, ptr %222, !DIExpression(), !3104)
  %223 = getelementptr inbounds nuw i8, ptr %8, i64 52, !dbg !3411
  store i32 448, ptr %223, align 4, !dbg !3412, !DIAssignID !3413
    #dbg_assign(i32 448, !3090, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !3413, ptr %223, !DIExpression(), !3104)
  %224 = getelementptr inbounds nuw i8, ptr %8, i64 56, !dbg !3414
  store i32 0, ptr %224, align 8, !dbg !3415, !DIAssignID !3416
    #dbg_assign(i32 0, !3090, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !3416, ptr %224, !DIExpression(), !3104)
  %225 = getelementptr inbounds nuw i8, ptr %8, i64 60, !dbg !3417
  store i32 224, ptr %225, align 4, !dbg !3418, !DIAssignID !3419
    #dbg_assign(i32 224, !3090, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !3419, ptr %225, !DIExpression(), !3104)
  store i32 %205, ptr %7, align 16, !dbg !3420, !DIAssignID !3421
    #dbg_assign(i32 %205, !3087, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3421, ptr %7, !DIExpression(), !3104)
  %226 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !3422
  store i32 %206, ptr %226, align 4, !dbg !3423, !DIAssignID !3424
    #dbg_assign(i32 %206, !3087, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3424, ptr %226, !DIExpression(), !3104)
  %227 = sdiv i32 %198, 4, !dbg !3425
  %228 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !3426
  store i32 %227, ptr %228, align 8, !dbg !3427, !DIAssignID !3428
    #dbg_assign(i32 %227, !3087, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3428, ptr %228, !DIExpression(), !3104)
  %229 = sdiv i32 %204, 4, !dbg !3429
  %230 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !3430
  store i32 %229, ptr %230, align 4, !dbg !3431, !DIAssignID !3432
    #dbg_assign(i32 %229, !3087, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3432, ptr %230, !DIExpression(), !3104)
  %231 = sdiv i32 %207, 2, !dbg !3433
  %232 = add nsw i32 %231, %198, !dbg !3434
  %233 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !3435
  store i32 %232, ptr %233, align 16, !dbg !3436, !DIAssignID !3437
    #dbg_assign(i32 %232, !3087, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3437, ptr %233, !DIExpression(), !3104)
  %234 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !3438
  store i32 %206, ptr %234, align 4, !dbg !3439, !DIAssignID !3440
    #dbg_assign(i32 %206, !3087, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3440, ptr %234, !DIExpression(), !3104)
  %235 = sdiv i32 %209, 2, !dbg !3441
  %236 = add nsw i32 %235, %205, !dbg !3442
  %237 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !3443
  store i32 %236, ptr %237, align 8, !dbg !3444, !DIAssignID !3445
    #dbg_assign(i32 %236, !3087, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3445, ptr %237, !DIExpression(), !3104)
  %238 = getelementptr inbounds nuw i8, ptr %7, i64 28, !dbg !3446
  store i32 %229, ptr %238, align 4, !dbg !3447, !DIAssignID !3448
    #dbg_assign(i32 %229, !3087, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3448, ptr %238, !DIExpression(), !3104)
  %239 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !3449
  store i32 %232, ptr %239, align 16, !dbg !3450, !DIAssignID !3451
    #dbg_assign(i32 %232, !3087, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3451, ptr %239, !DIExpression(), !3104)
  %240 = sdiv i32 %208, 2, !dbg !3452
  %241 = add nsw i32 %240, %204, !dbg !3453
  %242 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !3454
  store i32 %241, ptr %242, align 4, !dbg !3455, !DIAssignID !3456
    #dbg_assign(i32 %241, !3087, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3456, ptr %242, !DIExpression(), !3104)
  %243 = getelementptr inbounds nuw i8, ptr %7, i64 40, !dbg !3457
  store i32 %236, ptr %243, align 8, !dbg !3458, !DIAssignID !3459
    #dbg_assign(i32 %236, !3087, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3459, ptr %243, !DIExpression(), !3104)
  %244 = sdiv i32 %210, 2, !dbg !3460
  %245 = add nsw i32 %244, %206, !dbg !3461
  %246 = getelementptr inbounds nuw i8, ptr %7, i64 44, !dbg !3462
  store i32 %245, ptr %246, align 4, !dbg !3463, !DIAssignID !3464
    #dbg_assign(i32 %245, !3087, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3464, ptr %246, !DIExpression(), !3104)
  %247 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !3465
  store i32 %205, ptr %247, align 16, !dbg !3466, !DIAssignID !3467
    #dbg_assign(i32 %205, !3087, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3467, ptr %247, !DIExpression(), !3104)
  %248 = getelementptr inbounds nuw i8, ptr %7, i64 52, !dbg !3468
  store i32 %241, ptr %248, align 4, !dbg !3469, !DIAssignID !3470
    #dbg_assign(i32 %241, !3087, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !3470, ptr %248, !DIExpression(), !3104)
  %249 = getelementptr inbounds nuw i8, ptr %7, i64 56, !dbg !3471
  store i32 %227, ptr %249, align 8, !dbg !3472, !DIAssignID !3473
    #dbg_assign(i32 %227, !3087, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !3473, ptr %249, !DIExpression(), !3104)
  %250 = getelementptr inbounds nuw i8, ptr %7, i64 60, !dbg !3474
  store i32 %245, ptr %250, align 4, !dbg !3475, !DIAssignID !3476
    #dbg_assign(i32 %245, !3087, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !3476, ptr %250, !DIExpression(), !3104)
    #dbg_value(ptr %6, !2941, !DIExpression(), !3477)
    #dbg_value(i32 10, !2942, !DIExpression(), !3477)
    #dbg_value(i32 1, !2943, !DIExpression(), !3477)
  store i64 1152921504606846977, ptr addrspace(271) %192, align 16, !dbg !3479
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 88, !dbg !3480
  store i64 14, ptr addrspace(271) %251, align 8, !dbg !3481
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 96, !dbg !3482
    #dbg_assign(ptr addrspace(271) %252, !3060, !DIExpression(), !3483, ptr %6, !DIExpression(), !3100)
  store i64 348, ptr addrspace(271) %252, align 16, !dbg !3484
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 104, !dbg !3485
  store i64 0, ptr addrspace(271) %253, align 8, !dbg !3486
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 112, !dbg !3487
    #dbg_assign(ptr addrspace(271) %254, !3060, !DIExpression(), !3488, ptr %6, !DIExpression(), !3100)
  store i64 4899916394579132426, ptr addrspace(271) %254, align 16, !dbg !3489
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 120, !dbg !3490
  store i64 21279, ptr addrspace(271) %255, align 8, !dbg !3491
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 128, !dbg !3492
    #dbg_assign(ptr addrspace(271) %256, !3060, !DIExpression(), !3493, ptr %6, !DIExpression(), !3100)
    #dbg_value(i32 0, !3070, !DIExpression(), !3100)
  %257 = add nsw i32 %27, %198
  %258 = shl i32 %205, 4
  %259 = or disjoint i32 %258, 8
  %260 = sext i32 %259 to i64
  %261 = shl i32 %206, 4
  %262 = or disjoint i32 %261, 8
  %263 = sext i32 %262 to i64
  %264 = shl nsw i64 %263, 16
  %265 = or i64 %264, %260
  %266 = shl i32 %257, 4
  %267 = add nsw i32 %266, 28672
  %268 = sext i32 %267 to i64
  %269 = shl i32 %204, 4
  %270 = add nsw i32 %269, 29184
  %271 = sext i32 %270 to i64
  %272 = shl nsw i64 %271, 16
  %273 = or i64 %272, %268
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52
  br label %275, !dbg !3494

275:                                              ; preds = %170, %275
  %276 = phi ptr addrspace(271) [ %256, %170 ], [ %318, %275 ], !dbg !3495
  %277 = phi i32 [ 0, %170 ], [ %319, %275 ]
    #dbg_value(i32 %277, !3070, !DIExpression(), !3100)
  %278 = load i64, ptr addrspace(271) %11, align 8, !dbg !3509
    #dbg_value(ptr %6, !3500, !DIExpression(), !3510)
    #dbg_value(i64 %278, !3501, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3510)
    #dbg_value(i32 %257, !3502, !DIExpression(), !3510)
    #dbg_value(i32 %204, !3503, !DIExpression(), !3510)
    #dbg_value(i32 %205, !3504, !DIExpression(), !3510)
    #dbg_value(i32 %206, !3505, !DIExpression(), !3510)
  store i64 0, ptr addrspace(271) %276, align 16, !dbg !3511
  %279 = and i64 %278, 4294967295, !dbg !3512
  %280 = or disjoint i64 %279, 4575657221408423936, !dbg !3513
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 8, !dbg !3514
  store i64 %280, ptr addrspace(271) %281, align 8, !dbg !3515
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 16, !dbg !3516
    #dbg_assign(ptr addrspace(271) %282, !3060, !DIExpression(), !3517, ptr %6, !DIExpression(), !3100)
  store i64 %265, ptr addrspace(271) %282, align 16, !dbg !3518
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 24, !dbg !3519
  store i64 %273, ptr addrspace(271) %283, align 8, !dbg !3520
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 32, !dbg !3521
    #dbg_assign(ptr addrspace(271) %284, !3060, !DIExpression(), !3522, ptr %6, !DIExpression(), !3100)
  %285 = load i32, ptr addrspace(271) %274, align 4, !dbg !3523
  %286 = and i32 %277, 3, !dbg !3524
  %287 = zext nneg i32 %286 to i64, !dbg !3525
  %288 = getelementptr inbounds nuw [4 x i32], ptr %7, i64 %287, !dbg !3525
  %289 = load i32, ptr %288, align 16, !dbg !3525
  %290 = add nsw i32 %289, %27, !dbg !3526
  %291 = getelementptr inbounds nuw i8, ptr %288, i64 4, !dbg !3527
  %292 = load i32, ptr %291, align 4, !dbg !3527
  %293 = getelementptr inbounds nuw i8, ptr %288, i64 8, !dbg !3528
  %294 = load i32, ptr %293, align 8, !dbg !3528
  %295 = getelementptr inbounds nuw i8, ptr %288, i64 12, !dbg !3529
  %296 = load i32, ptr %295, align 4, !dbg !3529
    #dbg_value(ptr %6, !3500, !DIExpression(), !3530)
    #dbg_value(i32 %285, !3501, !DIExpression(), !3530)
    #dbg_value(i32 %290, !3502, !DIExpression(), !3530)
    #dbg_value(i32 %292, !3503, !DIExpression(), !3530)
    #dbg_value(i32 %294, !3504, !DIExpression(), !3530)
    #dbg_value(i32 %296, !3505, !DIExpression(), !3530)
  store i64 0, ptr addrspace(271) %284, align 16, !dbg !3532
  %297 = zext i32 %285 to i64, !dbg !3533
  %298 = or disjoint i64 %297, 4575657221408423936, !dbg !3534
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 40, !dbg !3535
  store i64 %298, ptr addrspace(271) %299, align 8, !dbg !3536
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 48, !dbg !3537
    #dbg_assign(ptr addrspace(271) %300, !3060, !DIExpression(), !3538, ptr %6, !DIExpression(), !3100)
  %301 = shl i32 %294, 4, !dbg !3539
  %302 = or disjoint i32 %301, 8, !dbg !3540
  %303 = sext i32 %302 to i64, !dbg !3541
  %304 = shl i32 %296, 4, !dbg !3542
  %305 = or disjoint i32 %304, 8, !dbg !3543
  %306 = sext i32 %305 to i64, !dbg !3544
  %307 = shl nsw i64 %306, 16, !dbg !3545
  %308 = or i64 %307, %303, !dbg !3546
  store i64 %308, ptr addrspace(271) %300, align 16, !dbg !3547
  %309 = shl i32 %290, 4, !dbg !3548
  %310 = add nsw i32 %309, 28672, !dbg !3549
  %311 = sext i32 %310 to i64, !dbg !3550
  %312 = shl i32 %292, 4, !dbg !3551
  %313 = add nsw i32 %312, 29184, !dbg !3552
  %314 = sext i32 %313 to i64, !dbg !3553
  %315 = shl nsw i64 %314, 16, !dbg !3554
  %316 = or i64 %315, %311, !dbg !3555
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 56, !dbg !3556
  store i64 %316, ptr addrspace(271) %317, align 8, !dbg !3557
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 64, !dbg !3558
  store ptr addrspace(271) %318, ptr %6, align 4, !dbg !3559, !DIAssignID !3560
    #dbg_assign(ptr addrspace(271) %318, !3060, !DIExpression(), !3560, ptr %6, !DIExpression(), !3100)
  %319 = add nuw nsw i32 %277, 1, !dbg !3561
    #dbg_value(i32 %319, !3070, !DIExpression(), !3100)
  %320 = icmp eq i32 %319, 5, !dbg !3562
  br i1 %320, label %321, label %275, !dbg !3563, !llvm.loop !3564

321:                                              ; preds = %275
    #dbg_value(ptr %6, !2941, !DIExpression(), !3567)
    #dbg_value(i32 10, !2942, !DIExpression(), !3567)
    #dbg_value(i32 1, !2943, !DIExpression(), !3567)
  store i64 1152921504606846977, ptr addrspace(271) %318, align 16, !dbg !3569
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 72, !dbg !3570
  store i64 14, ptr addrspace(271) %322, align 8, !dbg !3571
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 80, !dbg !3572
    #dbg_assign(ptr addrspace(271) %323, !3060, !DIExpression(), !3573, ptr %6, !DIExpression(), !3100)
  store i64 348, ptr addrspace(271) %323, align 16, !dbg !3574
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 88, !dbg !3575
  store i64 0, ptr addrspace(271) %324, align 8, !dbg !3576
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 96, !dbg !3577
    #dbg_assign(ptr addrspace(271) %325, !3060, !DIExpression(), !3578, ptr %6, !DIExpression(), !3100)
  store i64 4899916394579132426, ptr addrspace(271) %325, align 16, !dbg !3579
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 104, !dbg !3580
  store i64 21279, ptr addrspace(271) %326, align 8, !dbg !3581
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 112, !dbg !3582
    #dbg_assign(ptr addrspace(271) %327, !3060, !DIExpression(), !3583, ptr %6, !DIExpression(), !3100)
    #dbg_value(i32 0, !3070, !DIExpression(), !3100)
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56
  br label %329, !dbg !3584

329:                                              ; preds = %321, %329
  %330 = phi ptr addrspace(271) [ %327, %321 ], [ %397, %329 ], !dbg !3585
  %331 = phi i32 [ 0, %321 ], [ %398, %329 ]
    #dbg_value(i32 %331, !3070, !DIExpression(), !3100)
  %332 = load i32, ptr addrspace(271) %274, align 4, !dbg !3589
  %333 = and i32 %331, 3, !dbg !3590
  %334 = zext nneg i32 %333 to i64, !dbg !3591
  %335 = getelementptr inbounds nuw [4 x i32], ptr %7, i64 %334, !dbg !3591
  %336 = load i32, ptr %335, align 16, !dbg !3591
  %337 = add nsw i32 %336, %27, !dbg !3592
  %338 = getelementptr inbounds nuw i8, ptr %335, i64 4, !dbg !3593
  %339 = load i32, ptr %338, align 4, !dbg !3593
  %340 = getelementptr inbounds nuw i8, ptr %335, i64 8, !dbg !3594
  %341 = load i32, ptr %340, align 8, !dbg !3594
  %342 = getelementptr inbounds nuw i8, ptr %335, i64 12, !dbg !3595
  %343 = load i32, ptr %342, align 4, !dbg !3595
    #dbg_value(ptr %6, !3500, !DIExpression(), !3596)
    #dbg_value(i32 %332, !3501, !DIExpression(), !3596)
    #dbg_value(i32 %337, !3502, !DIExpression(), !3596)
    #dbg_value(i32 %339, !3503, !DIExpression(), !3596)
    #dbg_value(i32 %341, !3504, !DIExpression(), !3596)
    #dbg_value(i32 %343, !3505, !DIExpression(), !3596)
  store i64 0, ptr addrspace(271) %330, align 16, !dbg !3597
  %344 = zext i32 %332 to i64, !dbg !3598
  %345 = or disjoint i64 %344, 4575657221408423936, !dbg !3599
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 8, !dbg !3600
  store i64 %345, ptr addrspace(271) %346, align 8, !dbg !3601
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 16, !dbg !3602
    #dbg_assign(ptr addrspace(271) %347, !3060, !DIExpression(), !3603, ptr %6, !DIExpression(), !3100)
  %348 = shl i32 %341, 4, !dbg !3604
  %349 = or disjoint i32 %348, 8, !dbg !3605
  %350 = sext i32 %349 to i64, !dbg !3606
  %351 = shl i32 %343, 4, !dbg !3607
  %352 = or disjoint i32 %351, 8, !dbg !3608
  %353 = sext i32 %352 to i64, !dbg !3609
  %354 = shl nsw i64 %353, 16, !dbg !3610
  %355 = or i64 %354, %350, !dbg !3611
  store i64 %355, ptr addrspace(271) %347, align 16, !dbg !3612
  %356 = shl i32 %337, 4, !dbg !3613
  %357 = add nsw i32 %356, 28672, !dbg !3614
  %358 = sext i32 %357 to i64, !dbg !3615
  %359 = shl i32 %339, 4, !dbg !3616
  %360 = add nsw i32 %359, 29184, !dbg !3617
  %361 = sext i32 %360 to i64, !dbg !3618
  %362 = shl nsw i64 %361, 16, !dbg !3619
  %363 = or i64 %362, %358, !dbg !3620
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 24, !dbg !3621
  store i64 %363, ptr addrspace(271) %364, align 8, !dbg !3622
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 32, !dbg !3623
    #dbg_assign(ptr addrspace(271) %365, !3060, !DIExpression(), !3624, ptr %6, !DIExpression(), !3100)
  %366 = load i32, ptr addrspace(271) %328, align 8, !dbg !3625
  %367 = getelementptr inbounds nuw [4 x i32], ptr %8, i64 %334, !dbg !3626
  %368 = load i32, ptr %367, align 16, !dbg !3626
  %369 = add nsw i32 %368, %27, !dbg !3627
  %370 = getelementptr inbounds nuw i8, ptr %367, i64 4, !dbg !3628
  %371 = load i32, ptr %370, align 4, !dbg !3628
  %372 = getelementptr inbounds nuw i8, ptr %367, i64 8, !dbg !3629
  %373 = load i32, ptr %372, align 8, !dbg !3629
  %374 = getelementptr inbounds nuw i8, ptr %367, i64 12, !dbg !3630
  %375 = load i32, ptr %374, align 4, !dbg !3630
    #dbg_value(ptr %6, !3500, !DIExpression(), !3631)
    #dbg_value(i32 %366, !3501, !DIExpression(), !3631)
    #dbg_value(i32 %369, !3502, !DIExpression(), !3631)
    #dbg_value(i32 %371, !3503, !DIExpression(), !3631)
    #dbg_value(i32 %373, !3504, !DIExpression(), !3631)
    #dbg_value(i32 %375, !3505, !DIExpression(), !3631)
  store i64 0, ptr addrspace(271) %365, align 16, !dbg !3633
  %376 = zext i32 %366 to i64, !dbg !3634
  %377 = or disjoint i64 %376, 4575657221408423936, !dbg !3635
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 40, !dbg !3636
  store i64 %377, ptr addrspace(271) %378, align 8, !dbg !3637
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 48, !dbg !3638
    #dbg_assign(ptr addrspace(271) %379, !3060, !DIExpression(), !3639, ptr %6, !DIExpression(), !3100)
  %380 = shl i32 %373, 4, !dbg !3640
  %381 = or disjoint i32 %380, 8, !dbg !3641
  %382 = sext i32 %381 to i64, !dbg !3642
  %383 = shl i32 %375, 4, !dbg !3643
  %384 = or disjoint i32 %383, 8, !dbg !3644
  %385 = sext i32 %384 to i64, !dbg !3645
  %386 = shl nsw i64 %385, 16, !dbg !3646
  %387 = or i64 %386, %382, !dbg !3647
  store i64 %387, ptr addrspace(271) %379, align 16, !dbg !3648
  %388 = shl i32 %369, 4, !dbg !3649
  %389 = add nsw i32 %388, 28672, !dbg !3650
  %390 = sext i32 %389 to i64, !dbg !3651
  %391 = shl i32 %371, 4, !dbg !3652
  %392 = add nsw i32 %391, 29184, !dbg !3653
  %393 = sext i32 %392 to i64, !dbg !3654
  %394 = shl nsw i64 %393, 16, !dbg !3655
  %395 = or i64 %394, %390, !dbg !3656
  %396 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 56, !dbg !3657
  store i64 %395, ptr addrspace(271) %396, align 8, !dbg !3658
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 64, !dbg !3659
  store ptr addrspace(271) %397, ptr %6, align 4, !dbg !3660, !DIAssignID !3661
    #dbg_assign(ptr addrspace(271) %397, !3060, !DIExpression(), !3661, ptr %6, !DIExpression(), !3100)
  %398 = add nuw nsw i32 %331, 1, !dbg !3662
    #dbg_value(i32 %398, !3070, !DIExpression(), !3100)
  %399 = icmp eq i32 %398, 5, !dbg !3663
  br i1 %399, label %400, label %329, !dbg !3664, !llvm.loop !3665

400:                                              ; preds = %329
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !3668
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !3668
    #dbg_value(ptr %6, !2931, !DIExpression(), !3669)
  %401 = addrspacecast ptr addrspace(271) %397 to ptr, !dbg !3671
  call void @Dma_EndDirect(ptr noundef %401) #12, !dbg !3672
  br label %402, !dbg !3673

402:                                              ; preds = %15, %400
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !3673
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3673
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3673
  ret void, !dbg !3674
}

; Function Attrs: noimplicitfloat
declare !dbg !3675 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !3678 dso_local void @Mtx_ClearTrans(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !3681 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetPasses(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3684 {
    #dbg_value(i32 %0, !3686, !DIExpression(), !3688)
    #dbg_value(i32 %1, !3687, !DIExpression(), !3688)
  %3 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3689
  %4 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %3, i32 %0, !dbg !3689
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !3690
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !3691
  ret void, !dbg !3692
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetScale(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !3693 {
    #dbg_value(i32 %0, !3697, !DIExpression(), !3701)
    #dbg_value(float %1, !3698, !DIExpression(), !3701)
    #dbg_value(float %2, !3699, !DIExpression(), !3701)
    #dbg_value(float %3, !3700, !DIExpression(), !3701)
  %5 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3702
  %6 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %5, i32 %0, !dbg !3702
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !3703
  store float %1, ptr addrspace(271) %7, align 8, !dbg !3704
  %8 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3705
  %9 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %8, i32 %0, !dbg !3705
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !3706
  store float %2, ptr addrspace(271) %10, align 8, !dbg !3707
  %11 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3708
  %12 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %11, i32 %0, !dbg !3708
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 44, !dbg !3709
  store float %3, ptr addrspace(271) %13, align 4, !dbg !3710
  ret void, !dbg !3711
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgBlur_SetCenter(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !3712 {
    #dbg_value(i32 %0, !3716, !DIExpression(), !3719)
    #dbg_value(ptr %1, !3717, !DIExpression(), !3719)
    #dbg_value(i32 %2, !3718, !DIExpression(), !3719)
  %4 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3720
  %5 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %4, i32 %0, !dbg !3720
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !3721
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3722
  tail call void @Vec3_Normalize(ptr noundef %7, ptr noundef %1) #12, !dbg !3723
  %8 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3724
  %9 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %8, i32 %0, !dbg !3724
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !3725
  store i32 %2, ptr addrspace(271) %10, align 8, !dbg !3726
  ret void, !dbg !3727
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetColor0(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1717 {
    #dbg_value(i32 %0, !1716, !DIExpression(), !3728)
    #dbg_value(i32 %1, !1721, !DIExpression(), !3728)
  %3 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3729
  %4 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %3, i32 %0, !dbg !3729
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !3730
  store i32 %1, ptr addrspace(271) %5, align 8, !dbg !3731
  ret void, !dbg !3732
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetColor1(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1737 {
    #dbg_value(i32 %0, !1736, !DIExpression(), !3733)
    #dbg_value(i32 %1, !1739, !DIExpression(), !3733)
  %3 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3734
  %4 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %3, i32 %0, !dbg !3734
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !3735
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !3736
  ret void, !dbg !3737
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetColor2(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1755 {
    #dbg_value(i32 %0, !1754, !DIExpression(), !3738)
    #dbg_value(i32 %1, !1757, !DIExpression(), !3738)
  %3 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3739
  %4 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %3, i32 %0, !dbg !3739
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !3740
  store i32 %1, ptr addrspace(271) %5, align 8, !dbg !3741
  ret void, !dbg !3742
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgBlur_SetColor3(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1773 {
    #dbg_value(i32 %0, !1772, !DIExpression(), !3743)
    #dbg_value(i32 %1, !1775, !DIExpression(), !3743)
  %3 = load ptr addrspace(271), ptr @gStgBlur, align 4, !dbg !3744
  %4 = getelementptr inbounds %struct.StgBlur, ptr addrspace(271) %3, i32 %0, !dbg !3744
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 60, !dbg !3745
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !3746
  ret void, !dbg !3747
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #11

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!42, !43, !44, !45, !46, !47, !48}
!llvm.ident = !{!49}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/stg_c.c", directory: "/src")
!2 = !{!3, !6, !8, !18, !31, !27, !5, !32, !41}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !7)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "GsQword", file: !10, line: 109, baseType: !11)
!10 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!11 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "GsQword", file: !10, line: 105, size: 128, elements: !12)
!12 = !{!13, !21, !25}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !11, file: !10, line: 106, baseType: !14, size: 128, align: 128)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "u128", file: !10, line: 9, baseType: !15)
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !10, line: 9, size: 128, align: 128, elements: !16)
!16 = !{!17, !20}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "lo", scope: !15, file: !10, line: 9, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !19)
!19 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "hi", scope: !15, file: !10, line: 9, baseType: !18, size: 64, offset: 64)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !11, file: !10, line: 107, baseType: !22, size: 128)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 128, elements: !23)
!23 = !{!24}
!24 = !DISubrange(count: 2)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !11, file: !10, line: 108, baseType: !26, size: 128)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 128, elements: !29)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !28)
!28 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!29 = !{!30}
!30 = !DISubrange(count: 4)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !34, line: 13, baseType: !35)
!34 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !34, line: 8, size: 128, elements: !36)
!36 = !{!37, !38, !39, !40}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !35, file: !34, line: 9, baseType: !5, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !35, file: !34, line: 10, baseType: !5, size: 32, offset: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !35, file: !34, line: 11, baseType: !5, size: 32, offset: 64)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !35, file: !34, line: 12, baseType: !5, size: 32, offset: 96)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!42 = !{i32 7, !"Dwarf Version", i32 4}
!43 = !{i32 2, !"Debug Info Version", i32 3}
!44 = !{i32 1, !"wchar_size", i32 2}
!45 = !{i32 8, !"PIC Level", i32 2}
!46 = !{i32 7, !"uwtable", i32 2}
!47 = !{i32 1, !"MaxTLSAlign", i32 65536}
!48 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!49 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!50 = distinct !DISubprogram(name: "StgFog_SetColor", scope: !51, file: !51, line: 107, type: !52, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !54, keyInstructions: true)
!51 = !DIFile(filename: "src/battle/stg_c.c", directory: "/src")
!52 = !DISubroutineType(types: !53)
!53 = !{null, !6, !6, !6, !6}
!54 = !{!55, !56, !57, !58}
!55 = !DILocalVariable(name: "r", arg: 1, scope: !50, file: !51, line: 107, type: !6)
!56 = !DILocalVariable(name: "g", arg: 2, scope: !50, file: !51, line: 107, type: !6)
!57 = !DILocalVariable(name: "b", arg: 3, scope: !50, file: !51, line: 107, type: !6)
!58 = !DILocalVariable(name: "a", arg: 4, scope: !50, file: !51, line: 107, type: !6)
!59 = !DILocation(line: 0, scope: !50)
!60 = !DILocation(line: 108, column: 29, scope: !50)
!61 = !DILocation(line: 108, column: 24, scope: !50)
!62 = !DILocation(line: 108, column: 40, scope: !50)
!63 = !DILocation(line: 108, column: 35, scope: !50)
!64 = !DILocation(line: 108, column: 52, scope: !50)
!65 = !DILocation(line: 108, column: 47, scope: !50, atomGroup: 1, atomRank: 2)
!66 = !DILocation(line: 108, column: 5, scope: !50)
!67 = !DILocation(line: 108, column: 14, scope: !50)
!68 = !DILocation(line: 108, column: 20, scope: !50, atomGroup: 1, atomRank: 1)
!69 = !DILocation(line: 109, column: 1, scope: !50, atomGroup: 2, atomRank: 1)
!70 = distinct !DISubprogram(name: "StgFog_GetCurve", scope: !51, file: !51, line: 112, type: !71, scopeLine: 112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!71 = !DISubroutineType(types: !72)
!72 = !{!73}
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgCurve", file: !75, line: 51, baseType: !76)
!75 = !DIFile(filename: "include/battle/stg_c.h", directory: "/src")
!76 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgCurve", file: !75, line: 47, size: 1664, elements: !77)
!77 = !{!78, !89, !90}
!78 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !76, file: !75, line: 48, baseType: !79, size: 1536)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !80, size: 1536, elements: !87)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgCurveKey", file: !75, line: 44, baseType: !81)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgCurveKey", file: !75, line: 39, size: 512, elements: !82)
!82 = !{!83, !84, !85, !86}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !81, file: !75, line: 40, baseType: !33, size: 128)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "tanOut", scope: !81, file: !75, line: 41, baseType: !33, size: 128, offset: 128)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "tanIn", scope: !81, file: !75, line: 42, baseType: !33, size: 128, offset: 256)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !81, file: !75, line: 43, baseType: !33, size: 128, offset: 384)
!87 = !{!88}
!88 = !DISubrange(count: 3)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !76, file: !75, line: 49, baseType: !6, size: 32, offset: 1536)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "padC4", scope: !76, file: !75, line: 50, baseType: !91, size: 96, offset: 1568)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 96, elements: !87)
!92 = !DILocation(line: 113, column: 13, scope: !70)
!93 = !DILocation(line: 113, column: 22, scope: !70, atomGroup: 1, atomRank: 3)
!94 = !DILocation(line: 113, column: 12, scope: !70, atomGroup: 1, atomRank: 2)
!95 = !DILocation(line: 113, column: 5, scope: !70, atomGroup: 1, atomRank: 1)
!96 = distinct !DISubprogram(name: "StgFog_RebuildClut", scope: !51, file: !51, line: 117, type: !97, scopeLine: 117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !99, keyInstructions: true)
!97 = !DISubroutineType(types: !98)
!98 = !{null}
!99 = !{!100}
!100 = !DILocalVariable(name: "fog", scope: !96, file: !51, line: 118, type: !101)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 32)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgFogView", file: !51, line: 35, baseType: !103)
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgFogView", file: !51, line: 30, size: 11968, elements: !104)
!104 = !{!105, !111, !112, !113}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !103, file: !51, line: 31, baseType: !106, size: 10240)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 10240, elements: !109)
!107 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !108)
!108 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!109 = !{!110}
!110 = !DISubrange(count: 1280)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "curve", scope: !103, file: !51, line: 32, baseType: !74, size: 1664, offset: 10240)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !103, file: !51, line: 33, baseType: !27, size: 32, offset: 11904)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "clearLast", scope: !103, file: !51, line: 34, baseType: !6, size: 32, offset: 11936)
!114 = !DILocation(line: 118, column: 39, scope: !96, atomGroup: 1, atomRank: 2)
!115 = !DILocation(line: 0, scope: !96)
!116 = !DILocation(line: 120, column: 22, scope: !96)
!117 = !DILocation(line: 120, column: 33, scope: !96)
!118 = !DILocation(line: 120, column: 27, scope: !96)
!119 = !DILocation(line: 120, column: 45, scope: !96)
!120 = !DILocation(line: 120, column: 5, scope: !96)
!121 = !DILocation(line: 121, column: 1, scope: !96, atomGroup: 2, atomRank: 1)
!122 = !DISubprogram(name: "StgFog_BuildClut", scope: !51, file: !51, line: 38, type: !123, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!123 = !DISubroutineType(types: !124)
!124 = !{null, !125, !73, !6, !3}
!125 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!126 = distinct !DISubprogram(name: "StgCurve_AddSegment", scope: !51, file: !51, line: 124, type: !127, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !131, keyInstructions: true)
!127 = !DISubroutineType(types: !128)
!128 = !{!3, !73, !129, !130, !130, !6}
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 64)
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!131 = !{!132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142}
!132 = !DILocalVariable(name: "curve", arg: 1, scope: !126, file: !51, line: 124, type: !73)
!133 = !DILocalVariable(name: "table", arg: 2, scope: !126, file: !51, line: 124, type: !129)
!134 = !DILocalVariable(name: "k0", arg: 3, scope: !126, file: !51, line: 124, type: !130)
!135 = !DILocalVariable(name: "k1", arg: 4, scope: !126, file: !51, line: 124, type: !130)
!136 = !DILocalVariable(name: "steps", arg: 5, scope: !126, file: !51, line: 124, type: !6)
!137 = !DILocalVariable(name: "p0", scope: !126, file: !51, line: 125, type: !33)
!138 = !DILocalVariable(name: "p1", scope: !126, file: !51, line: 126, type: !33)
!139 = !DILocalVariable(name: "t0", scope: !126, file: !51, line: 127, type: !33)
!140 = !DILocalVariable(name: "t1", scope: !126, file: !51, line: 128, type: !33)
!141 = !DILocalVariable(name: "out", scope: !126, file: !51, line: 129, type: !33)
!142 = !DILocalVariable(name: "i", scope: !126, file: !51, line: 130, type: !6)
!143 = distinct !DIAssignID()
!144 = !DILocation(line: 0, scope: !126)
!145 = distinct !DIAssignID()
!146 = distinct !DIAssignID()
!147 = distinct !DIAssignID()
!148 = distinct !DIAssignID()
!149 = !DILocation(line: 125, column: 5, scope: !126)
!150 = !DILocation(line: 126, column: 5, scope: !126)
!151 = !DILocation(line: 127, column: 5, scope: !126)
!152 = !DILocation(line: 128, column: 5, scope: !126)
!153 = !DILocation(line: 129, column: 5, scope: !126)
!154 = !DILocation(line: 132, column: 5, scope: !126)
!155 = !DILocation(line: 133, column: 5, scope: !126)
!156 = !DILocation(line: 134, column: 25, scope: !126)
!157 = !DILocation(line: 134, column: 5, scope: !126)
!158 = !DILocation(line: 135, column: 25, scope: !126)
!159 = !DILocation(line: 135, column: 5, scope: !126)
!160 = !DILocation(line: 136, column: 16, scope: !126)
!161 = !DILocation(line: 136, column: 12, scope: !126, atomGroup: 1, atomRank: 2)
!162 = !DILocation(line: 136, column: 10, scope: !126, atomGroup: 1, atomRank: 1)
!163 = distinct !DIAssignID()
!164 = !DILocation(line: 137, column: 16, scope: !126)
!165 = !DILocation(line: 137, column: 12, scope: !126, atomGroup: 2, atomRank: 2)
!166 = !DILocation(line: 137, column: 10, scope: !126, atomGroup: 2, atomRank: 1)
!167 = distinct !DIAssignID()
!168 = !DILocation(line: 138, column: 16, scope: !126)
!169 = !DILocation(line: 138, column: 12, scope: !126, atomGroup: 3, atomRank: 2)
!170 = !DILocation(line: 138, column: 10, scope: !126, atomGroup: 3, atomRank: 1)
!171 = distinct !DIAssignID()
!172 = !DILocation(line: 139, column: 19, scope: !173, atomGroup: 140, atomRank: 1)
!173 = distinct !DILexicalBlock(scope: !126, file: !51, line: 139, column: 5)
!174 = !DILocation(line: 139, column: 5, scope: !126, atomGroup: 141, atomRank: 1)
!175 = !DILocation(line: 140, column: 48, scope: !176)
!176 = distinct !DILexicalBlock(scope: !173, file: !51, line: 139, column: 34)
!177 = !DILocation(line: 140, column: 55, scope: !176)
!178 = !DILocation(line: 140, column: 9, scope: !176)
!179 = !DILocation(line: 141, column: 17, scope: !180)
!180 = distinct !DILexicalBlock(scope: !176, file: !51, line: 141, column: 13)
!181 = !DILocation(line: 141, column: 19, scope: !180, atomGroup: 7, atomRank: 2)
!182 = !DILocation(line: 141, column: 19, scope: !180, atomGroup: 7, atomRank: 1)
!183 = !DILocation(line: 144, column: 19, scope: !184, atomGroup: 9, atomRank: 2)
!184 = distinct !DILexicalBlock(scope: !176, file: !51, line: 144, column: 13)
!185 = !DILocation(line: 144, column: 19, scope: !184, atomGroup: 9, atomRank: 1)
!186 = !DILocation(line: 0, scope: !176)
!187 = distinct !DIAssignID()
!188 = !DILocation(line: 147, column: 17, scope: !189)
!189 = distinct !DILexicalBlock(scope: !176, file: !51, line: 147, column: 13)
!190 = !DILocation(line: 147, column: 19, scope: !189, atomGroup: 11, atomRank: 2)
!191 = !DILocation(line: 147, column: 19, scope: !189, atomGroup: 11, atomRank: 1)
!192 = !DILocation(line: 150, column: 19, scope: !193, atomGroup: 13, atomRank: 2)
!193 = distinct !DILexicalBlock(scope: !176, file: !51, line: 150, column: 13)
!194 = !DILocation(line: 150, column: 19, scope: !193, atomGroup: 13, atomRank: 1)
!195 = distinct !DIAssignID()
!196 = !DILocation(line: 153, column: 37, scope: !176, atomGroup: 15, atomRank: 2)
!197 = !DILocation(line: 153, column: 35, scope: !176)
!198 = !DILocation(line: 153, column: 22, scope: !176)
!199 = !DILocation(line: 153, column: 9, scope: !176)
!200 = !DILocation(line: 153, column: 29, scope: !176, atomGroup: 15, atomRank: 1)
!201 = !DILocation(line: 154, column: 20, scope: !202)
!202 = distinct !DILexicalBlock(scope: !176, file: !51, line: 154, column: 13)
!203 = !DILocation(line: 154, column: 26, scope: !202, atomGroup: 16, atomRank: 2)
!204 = !DILocation(line: 154, column: 26, scope: !202, atomGroup: 16, atomRank: 1)
!205 = !DILocation(line: 155, column: 25, scope: !206, atomGroup: 17, atomRank: 2)
!206 = distinct !DILexicalBlock(scope: !202, file: !51, line: 154, column: 34)
!207 = !DILocation(line: 155, column: 25, scope: !206, atomGroup: 17, atomRank: 1)
!208 = !DILocation(line: 156, column: 9, scope: !206)
!209 = !DILocation(line: 139, column: 30, scope: !173, atomGroup: 18, atomRank: 2)
!210 = !DILocation(line: 139, column: 19, scope: !173, atomGroup: 5, atomRank: 1)
!211 = !DILocation(line: 139, column: 5, scope: !126, atomGroup: 6, atomRank: 1)
!212 = distinct !{!212, !213, !214}
!213 = !DILocation(line: 139, column: 5, scope: !126)
!214 = !DILocation(line: 157, column: 5, scope: !126)
!215 = !DILocation(line: 158, column: 16, scope: !126, atomGroup: 21, atomRank: 2)
!216 = !DILocation(line: 159, column: 1, scope: !126)
!217 = !DILocation(line: 158, column: 5, scope: !126, atomGroup: 21, atomRank: 1)
!218 = !DISubprogram(name: "Vec4_Copy", scope: !51, file: !51, line: 21, type: !219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!219 = !DISubroutineType(types: !220)
!220 = !{null, !221, !221}
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!222 = !DISubprogram(name: "Vec3_Hermite", scope: !34, file: !34, line: 29, type: !223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!223 = !DISubroutineType(types: !224)
!224 = !{null, !221, !221, !221, !221, !221, !5}
!225 = distinct !DISubprogram(name: "StgCurve_Build", scope: !51, file: !51, line: 162, type: !226, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !228, keyInstructions: true)
!226 = !DISubroutineType(types: !227)
!227 = !{null, !73, !129}
!228 = !{!229, !230, !231, !232, !233, !234, !235, !237, !244, !245, !247, !248, !249, !251, !252, !253}
!229 = !DILocalVariable(name: "curve", arg: 1, scope: !225, file: !51, line: 162, type: !73)
!230 = !DILocalVariable(name: "table", arg: 2, scope: !225, file: !51, line: 162, type: !129)
!231 = !DILocalVariable(name: "d", scope: !225, file: !51, line: 163, type: !33)
!232 = !DILocalVariable(name: "t", scope: !225, file: !51, line: 164, type: !33)
!233 = !DILocalVariable(name: "i", scope: !225, file: !51, line: 165, type: !6)
!234 = !DILocalVariable(name: "last", scope: !225, file: !51, line: 166, type: !3)
!235 = !DILocalVariable(name: "key", scope: !225, file: !51, line: 167, type: !236)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 32)
!237 = !DILocalVariable(name: "next", scope: !238, file: !51, line: 173, type: !236)
!238 = distinct !DILexicalBlock(scope: !239, file: !51, line: 172, column: 25)
!239 = distinct !DILexicalBlock(scope: !240, file: !51, line: 172, column: 17)
!240 = distinct !DILexicalBlock(scope: !241, file: !51, line: 171, column: 21)
!241 = distinct !DILexicalBlock(scope: !242, file: !51, line: 171, column: 13)
!242 = distinct !DILexicalBlock(scope: !243, file: !51, line: 170, column: 29)
!243 = distinct !DILexicalBlock(scope: !225, file: !51, line: 170, column: 5)
!244 = !DILocalVariable(name: "prev", scope: !238, file: !51, line: 174, type: !236)
!245 = !DILocalVariable(name: "__r2l1", scope: !246, file: !51, line: 178, type: !3)
!246 = distinct !DILexicalBlock(scope: !238, file: !51, line: 178, column: 14)
!247 = !DILocalVariable(name: "__r2l2", scope: !246, file: !51, line: 178, type: !221)
!248 = !DILocalVariable(name: "__r2l3", scope: !246, file: !51, line: 178, type: !221)
!249 = !DILocalVariable(name: "__r2l4", scope: !250, file: !51, line: 183, type: !3)
!250 = distinct !DILexicalBlock(scope: !238, file: !51, line: 183, column: 14)
!251 = !DILocalVariable(name: "__r2l5", scope: !250, file: !51, line: 183, type: !221)
!252 = !DILocalVariable(name: "__r2l6", scope: !250, file: !51, line: 183, type: !221)
!253 = !DILocalVariable(name: "steps", scope: !254, file: !51, line: 194, type: !6)
!254 = distinct !DILexicalBlock(scope: !255, file: !51, line: 193, column: 29)
!255 = distinct !DILexicalBlock(scope: !225, file: !51, line: 193, column: 5)
!256 = distinct !DIAssignID()
!257 = !DILocation(line: 0, scope: !225)
!258 = distinct !DIAssignID()
!259 = !DILocation(line: 163, column: 5, scope: !225)
!260 = !DILocation(line: 164, column: 5, scope: !225)
!261 = !DILocation(line: 173, column: 50, scope: !238, atomGroup: 151, atomRank: 3)
!262 = !DILocation(line: 0, scope: !238)
!263 = !DILocation(line: 175, column: 13, scope: !238)
!264 = !DILocation(line: 176, column: 13, scope: !238)
!265 = !DILocation(line: 177, column: 13, scope: !238)
!266 = !DILocation(line: 178, column: 38, scope: !246, atomGroup: 153, atomRank: 2)
!267 = !DILocation(line: 0, scope: !246)
!268 = !DILocation(line: 178, column: 110, scope: !246)
!269 = !DILocation(line: 179, column: 38, scope: !238)
!270 = !DILocation(line: 179, column: 13, scope: !238)
!271 = !DILocation(line: 180, column: 13, scope: !238)
!272 = !DILocation(line: 181, column: 13, scope: !238)
!273 = !DILocation(line: 182, column: 13, scope: !238)
!274 = !DILocation(line: 183, column: 38, scope: !250, atomGroup: 154, atomRank: 2)
!275 = !DILocation(line: 0, scope: !250)
!276 = !DILocation(line: 183, column: 110, scope: !250)
!277 = !DILocation(line: 184, column: 38, scope: !238)
!278 = !DILocation(line: 184, column: 13, scope: !238)
!279 = !DILocation(line: 189, column: 44, scope: !280)
!280 = distinct !DILexicalBlock(scope: !225, file: !51, line: 189, column: 5)
!281 = !DILocation(line: 188, column: 12, scope: !225)
!282 = !DILocation(line: 188, column: 18, scope: !225, atomGroup: 17, atomRank: 1)
!283 = !DILocation(line: 189, column: 21, scope: !280)
!284 = !DILocation(line: 189, column: 19, scope: !280, atomGroup: 144, atomRank: 1)
!285 = !DILocation(line: 189, column: 5, scope: !225, atomGroup: 145, atomRank: 1)
!286 = !DILocation(line: 190, column: 9, scope: !287)
!287 = distinct !DILexicalBlock(scope: !280, file: !51, line: 189, column: 52)
!288 = !DILocation(line: 190, column: 18, scope: !287, atomGroup: 21, atomRank: 1)
!289 = !DILocation(line: 191, column: 21, scope: !287)
!290 = !DILocation(line: 191, column: 21, scope: !287, atomGroup: 22, atomRank: 2)
!291 = !DILocation(line: 191, column: 21, scope: !287, atomGroup: 22, atomRank: 1)
!292 = !DILocation(line: 189, column: 48, scope: !280, atomGroup: 23, atomRank: 2)
!293 = !DILocation(line: 189, column: 19, scope: !280, atomGroup: 19, atomRank: 1)
!294 = !DILocation(line: 189, column: 5, scope: !225, atomGroup: 20, atomRank: 1)
!295 = distinct !{!295, !296, !297}
!296 = !DILocation(line: 189, column: 5, scope: !225)
!297 = !DILocation(line: 192, column: 5, scope: !225)
!298 = !DILocation(line: 0, scope: !254)
!299 = !DILocation(line: 197, column: 44, scope: !300)
!300 = distinct !DILexicalBlock(scope: !301, file: !51, line: 196, column: 21)
!301 = distinct !DILexicalBlock(scope: !254, file: !51, line: 196, column: 13)
!302 = !DILocation(line: 197, column: 21, scope: !300)
!303 = !DILocation(line: 197, column: 48, scope: !300)
!304 = !DILocation(line: 197, column: 46, scope: !300, atomGroup: 29, atomRank: 2)
!305 = !DILocation(line: 201, column: 16, scope: !254, atomGroup: 31, atomRank: 2)
!306 = !DILocation(line: 199, column: 44, scope: !307)
!307 = distinct !DILexicalBlock(scope: !301, file: !51, line: 198, column: 16)
!308 = !DILocation(line: 199, column: 21, scope: !307)
!309 = !DILocation(line: 199, column: 71, scope: !307)
!310 = !DILocation(line: 199, column: 48, scope: !307)
!311 = !DILocation(line: 199, column: 46, scope: !307, atomGroup: 167, atomRank: 2)
!312 = !DILocation(line: 201, column: 16, scope: !254, atomGroup: 169, atomRank: 2)
!313 = !DILocation(line: 203, column: 21, scope: !225, atomGroup: 34, atomRank: 2)
!314 = !DILocation(line: 203, column: 30, scope: !315, atomGroup: 148, atomRank: 1)
!315 = distinct !DILexicalBlock(scope: !225, file: !51, line: 203, column: 5)
!316 = !DILocation(line: 203, column: 5, scope: !225, atomGroup: 149, atomRank: 1)
!317 = !DILocation(line: 204, column: 9, scope: !318)
!318 = distinct !DILexicalBlock(scope: !315, file: !51, line: 203, column: 44)
!319 = !DILocation(line: 204, column: 18, scope: !318, atomGroup: 37, atomRank: 1)
!320 = !DILocation(line: 203, column: 40, scope: !315, atomGroup: 38, atomRank: 2)
!321 = !DILocation(line: 203, column: 30, scope: !315, atomGroup: 35, atomRank: 1)
!322 = !DILocation(line: 203, column: 5, scope: !225, atomGroup: 36, atomRank: 1)
!323 = distinct !{!323, !324, !325}
!324 = !DILocation(line: 203, column: 5, scope: !225)
!325 = !DILocation(line: 205, column: 5, scope: !225)
!326 = !DILocation(line: 206, column: 1, scope: !225)
!327 = !DILocation(line: 206, column: 1, scope: !225, atomGroup: 40, atomRank: 1)
!328 = !DISubprogram(name: "Vec4_Sub", scope: !51, file: !51, line: 22, type: !329, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!329 = !DISubroutineType(types: !330)
!330 = !{null, !221, !221, !221}
!331 = !DISubprogram(name: "Vec3_Normalize", scope: !51, file: !51, line: 24, type: !219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!332 = !DISubprogram(name: "Vec3_Length", scope: !51, file: !51, line: 25, type: !333, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!333 = !DISubroutineType(types: !334)
!334 = !{!3, !221}
!335 = !DISubprogram(name: "Vec3_Scale", scope: !51, file: !51, line: 26, type: !336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!336 = !DISubroutineType(types: !337)
!337 = !{null, !221, !221, !3}
!338 = distinct !DISubprogram(name: "StgHaze_BeginDraw", scope: !51, file: !51, line: 209, type: !339, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !390, keyInstructions: true)
!339 = !DISubroutineType(types: !340)
!340 = !{null, !341, !346, !6, !6, !6, !6, !6, !6}
!341 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !342, size: 64)
!342 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgHazeDraw", file: !75, line: 98, baseType: !343)
!343 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgHazeDraw", file: !75, line: 96, size: 32, elements: !344)
!344 = !{!345}
!345 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !343, file: !75, line: 97, baseType: !8, size: 32)
!346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 64)
!347 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgHaze", file: !75, line: 77, baseType: !348)
!348 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgHaze", file: !75, line: 57, size: 44032, elements: !349)
!349 = !{!350, !354, !356, !360, !363, !367, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386}
!350 = !DIDerivedType(tag: DW_TAG_member, name: "packet", scope: !348, file: !75, line: 58, baseType: !351, size: 9344)
!351 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 9344, elements: !352)
!352 = !{!353}
!353 = !DISubrange(count: 1168)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !348, file: !75, line: 59, baseType: !355, size: 32, offset: 9344)
!355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !107, size: 32)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "upload", scope: !348, file: !75, line: 60, baseType: !357, size: 256, offset: 9376)
!357 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 256, elements: !358)
!358 = !{!359}
!359 = !DISubrange(count: 32)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "clutBase", scope: !348, file: !75, line: 61, baseType: !361, size: 16, offset: 9632)
!361 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !362)
!362 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "pad4B6", scope: !348, file: !75, line: 62, baseType: !364, size: 80, offset: 9648)
!364 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 80, elements: !365)
!365 = !{!366}
!366 = !DISubrange(count: 10)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "targetX", scope: !348, file: !75, line: 63, baseType: !368, size: 8000, offset: 9728)
!368 = !DICompositeType(tag: DW_TAG_array_type, baseType: !369, size: 8000, elements: !371)
!369 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !370)
!370 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!371 = !{!372, !373}
!372 = !DISubrange(count: 50)
!373 = !DISubrange(count: 20)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "targetY", scope: !348, file: !75, line: 64, baseType: !368, size: 8000, offset: 17728)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "curX", scope: !348, file: !75, line: 65, baseType: !368, size: 8000, offset: 25728)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "curY", scope: !348, file: !75, line: 66, baseType: !368, size: 8000, offset: 33728)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "cols", scope: !348, file: !75, line: 67, baseType: !6, size: 32, offset: 41728)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !348, file: !75, line: 68, baseType: !6, size: 32, offset: 41760)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "ampX", scope: !348, file: !75, line: 69, baseType: !6, size: 32, offset: 41792)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "ampY", scope: !348, file: !75, line: 70, baseType: !6, size: 32, offset: 41824)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !348, file: !75, line: 71, baseType: !27, size: 32, offset: 41856)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "period", scope: !348, file: !75, line: 72, baseType: !6, size: 32, offset: 41888)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !348, file: !75, line: 73, baseType: !6, size: 32, offset: 41920)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !348, file: !75, line: 74, baseType: !3, size: 32, offset: 41952)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "curve", scope: !348, file: !75, line: 75, baseType: !74, size: 1664, offset: 41984)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "pad1550", scope: !348, file: !75, line: 76, baseType: !387, size: 384, offset: 43648)
!387 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 384, elements: !388)
!388 = !{!389}
!389 = !DISubrange(count: 48)
!390 = !{!391, !392, !393, !394, !395, !396, !397, !398}
!391 = !DILocalVariable(name: "d", arg: 1, scope: !338, file: !51, line: 209, type: !341)
!392 = !DILocalVariable(name: "haze", arg: 2, scope: !338, file: !51, line: 209, type: !346)
!393 = !DILocalVariable(name: "x0", arg: 3, scope: !338, file: !51, line: 209, type: !6)
!394 = !DILocalVariable(name: "x1", arg: 4, scope: !338, file: !51, line: 209, type: !6)
!395 = !DILocalVariable(name: "width", arg: 5, scope: !338, file: !51, line: 209, type: !6)
!396 = !DILocalVariable(name: "h", arg: 6, scope: !338, file: !51, line: 209, type: !6)
!397 = !DILocalVariable(name: "tmpW", arg: 7, scope: !338, file: !51, line: 209, type: !6)
!398 = !DILocalVariable(name: "tmpH", arg: 8, scope: !338, file: !51, line: 209, type: !6)
!399 = !DILocation(line: 0, scope: !338)
!400 = !DILocation(line: 210, column: 23, scope: !338)
!401 = !DILocation(line: 210, column: 5, scope: !338)
!402 = !DILocation(line: 211, column: 5, scope: !338)
!403 = !DILocation(line: 212, column: 24, scope: !338)
!404 = !DILocation(line: 212, column: 30, scope: !338)
!405 = !DILocation(line: 212, column: 18, scope: !338)
!406 = !DILocation(line: 212, column: 5, scope: !338)
!407 = !DILocation(line: 213, column: 5, scope: !338)
!408 = !DILocation(line: 214, column: 44, scope: !338)
!409 = !DILocation(line: 214, column: 38, scope: !338)
!410 = !DILocation(line: 214, column: 5, scope: !338)
!411 = !DILocation(line: 215, column: 5, scope: !338)
!412 = !DILocation(line: 216, column: 39, scope: !338, atomGroup: 1, atomRank: 3)
!413 = !DILocation(line: 216, column: 12, scope: !338, atomGroup: 1, atomRank: 2)
!414 = !DILocation(line: 216, column: 10, scope: !338, atomGroup: 1, atomRank: 1)
!415 = !DILocation(line: 217, column: 5, scope: !338)
!416 = !DILocation(line: 218, column: 8, scope: !338)
!417 = !DILocation(line: 218, column: 16, scope: !338, atomGroup: 2, atomRank: 1)
!418 = !DILocation(line: 219, column: 8, scope: !338)
!419 = !DILocation(line: 219, column: 5, scope: !338)
!420 = !DILocation(line: 219, column: 16, scope: !338, atomGroup: 3, atomRank: 1)
!421 = !DILocation(line: 220, column: 9, scope: !338)
!422 = !DILocation(line: 220, column: 9, scope: !338, atomGroup: 4, atomRank: 2)
!423 = !DILocation(line: 220, column: 9, scope: !338, atomGroup: 4, atomRank: 1)
!424 = !DILocation(line: 221, column: 16, scope: !338, atomGroup: 5, atomRank: 1)
!425 = !DILocation(line: 222, column: 8, scope: !338)
!426 = !DILocation(line: 222, column: 5, scope: !338)
!427 = !DILocation(line: 222, column: 16, scope: !338, atomGroup: 6, atomRank: 1)
!428 = !DILocation(line: 223, column: 9, scope: !338)
!429 = !DILocation(line: 223, column: 9, scope: !338, atomGroup: 7, atomRank: 2)
!430 = !DILocation(line: 223, column: 9, scope: !338, atomGroup: 7, atomRank: 1)
!431 = !DILocation(line: 224, column: 16, scope: !338, atomGroup: 8, atomRank: 1)
!432 = !DILocation(line: 225, column: 8, scope: !338)
!433 = !DILocation(line: 225, column: 5, scope: !338)
!434 = !DILocation(line: 225, column: 16, scope: !338, atomGroup: 9, atomRank: 1)
!435 = !DILocation(line: 226, column: 9, scope: !338)
!436 = !DILocation(line: 226, column: 9, scope: !338, atomGroup: 10, atomRank: 2)
!437 = !DILocation(line: 226, column: 9, scope: !338, atomGroup: 10, atomRank: 1)
!438 = !DILocation(line: 227, column: 25, scope: !338)
!439 = !DILocation(line: 227, column: 31, scope: !338)
!440 = !DILocation(line: 227, column: 18, scope: !338)
!441 = !DILocation(line: 227, column: 18, scope: !338, atomGroup: 11, atomRank: 2)
!442 = !DILocation(line: 227, column: 16, scope: !338, atomGroup: 11, atomRank: 1)
!443 = !DILocation(line: 228, column: 8, scope: !338)
!444 = !DILocation(line: 228, column: 5, scope: !338)
!445 = !DILocation(line: 228, column: 16, scope: !338, atomGroup: 12, atomRank: 1)
!446 = !DILocation(line: 229, column: 9, scope: !338)
!447 = !DILocation(line: 229, column: 9, scope: !338, atomGroup: 13, atomRank: 2)
!448 = !DILocation(line: 229, column: 9, scope: !338, atomGroup: 13, atomRank: 1)
!449 = !DILocation(line: 230, column: 16, scope: !338, atomGroup: 14, atomRank: 1)
!450 = !DILocation(line: 231, column: 8, scope: !338)
!451 = !DILocation(line: 231, column: 5, scope: !338)
!452 = !DILocation(line: 231, column: 16, scope: !338, atomGroup: 15, atomRank: 1)
!453 = !DILocation(line: 232, column: 9, scope: !338)
!454 = !DILocation(line: 232, column: 9, scope: !338, atomGroup: 16, atomRank: 2)
!455 = !DILocation(line: 232, column: 9, scope: !338, atomGroup: 16, atomRank: 1)
!456 = !DILocation(line: 233, column: 42, scope: !338)
!457 = !DILocation(line: 233, column: 31, scope: !338)
!458 = !DILocation(line: 233, column: 47, scope: !338)
!459 = !DILocation(line: 233, column: 87, scope: !338)
!460 = !DILocation(line: 233, column: 76, scope: !338)
!461 = !DILocation(line: 233, column: 92, scope: !338)
!462 = !DILocation(line: 233, column: 73, scope: !338, atomGroup: 17, atomRank: 2)
!463 = !DILocation(line: 233, column: 16, scope: !338, atomGroup: 17, atomRank: 1)
!464 = !DILocation(line: 234, column: 8, scope: !338)
!465 = !DILocation(line: 234, column: 5, scope: !338)
!466 = !DILocation(line: 234, column: 16, scope: !338, atomGroup: 18, atomRank: 1)
!467 = !DILocation(line: 235, column: 9, scope: !338)
!468 = !DILocation(line: 235, column: 9, scope: !338, atomGroup: 19, atomRank: 2)
!469 = !DILocation(line: 235, column: 9, scope: !338, atomGroup: 19, atomRank: 1)
!470 = !DILocation(line: 236, column: 49, scope: !338)
!471 = !DILocation(line: 236, column: 59, scope: !338)
!472 = !DILocation(line: 236, column: 77, scope: !338)
!473 = !DILocation(line: 236, column: 68, scope: !338)
!474 = !DILocation(line: 236, column: 82, scope: !338)
!475 = !DILocation(line: 236, column: 119, scope: !338)
!476 = !DILocation(line: 236, column: 111, scope: !338)
!477 = !DILocation(line: 236, column: 124, scope: !338)
!478 = !DILocation(line: 236, column: 108, scope: !338, atomGroup: 20, atomRank: 2)
!479 = !DILocation(line: 236, column: 16, scope: !338, atomGroup: 20, atomRank: 1)
!480 = !DILocation(line: 237, column: 8, scope: !338)
!481 = !DILocation(line: 237, column: 5, scope: !338)
!482 = !DILocation(line: 237, column: 16, scope: !338, atomGroup: 21, atomRank: 1)
!483 = !DILocation(line: 238, column: 9, scope: !338)
!484 = !DILocation(line: 238, column: 9, scope: !338, atomGroup: 22, atomRank: 2)
!485 = !DILocation(line: 238, column: 9, scope: !338, atomGroup: 22, atomRank: 1)
!486 = !DILocation(line: 239, column: 66, scope: !338)
!487 = !DILocation(line: 239, column: 5, scope: !338)
!488 = !DILocation(line: 240, column: 8, scope: !338)
!489 = !DILocation(line: 240, column: 16, scope: !338, atomGroup: 23, atomRank: 1)
!490 = !DILocation(line: 241, column: 8, scope: !338)
!491 = !DILocation(line: 241, column: 5, scope: !338)
!492 = !DILocation(line: 241, column: 16, scope: !338, atomGroup: 24, atomRank: 1)
!493 = !DILocation(line: 242, column: 9, scope: !338)
!494 = !DILocation(line: 242, column: 9, scope: !338, atomGroup: 25, atomRank: 2)
!495 = !DILocation(line: 242, column: 9, scope: !338, atomGroup: 25, atomRank: 1)
!496 = !DILocation(line: 243, column: 16, scope: !338, atomGroup: 26, atomRank: 1)
!497 = !DILocation(line: 244, column: 8, scope: !338)
!498 = !DILocation(line: 244, column: 5, scope: !338)
!499 = !DILocation(line: 244, column: 16, scope: !338, atomGroup: 27, atomRank: 1)
!500 = !DILocation(line: 245, column: 9, scope: !338)
!501 = !DILocation(line: 245, column: 9, scope: !338, atomGroup: 28, atomRank: 2)
!502 = !DILocation(line: 245, column: 9, scope: !338, atomGroup: 28, atomRank: 1)
!503 = !DILocation(line: 246, column: 25, scope: !338)
!504 = !DILocation(line: 246, column: 31, scope: !338)
!505 = !DILocation(line: 246, column: 18, scope: !338)
!506 = !DILocation(line: 246, column: 18, scope: !338, atomGroup: 29, atomRank: 3)
!507 = !DILocation(line: 246, column: 16, scope: !338, atomGroup: 29, atomRank: 1)
!508 = !DILocation(line: 247, column: 8, scope: !338)
!509 = !DILocation(line: 247, column: 5, scope: !338)
!510 = !DILocation(line: 247, column: 16, scope: !338, atomGroup: 30, atomRank: 1)
!511 = !DILocation(line: 248, column: 9, scope: !338)
!512 = !DILocation(line: 248, column: 9, scope: !338, atomGroup: 31, atomRank: 2)
!513 = !DILocation(line: 248, column: 9, scope: !338, atomGroup: 31, atomRank: 1)
!514 = !DILocation(line: 249, column: 46, scope: !338)
!515 = !DILocation(line: 249, column: 88, scope: !338)
!516 = !DILocation(line: 249, column: 72, scope: !338, atomGroup: 32, atomRank: 2)
!517 = !DILocation(line: 249, column: 16, scope: !338, atomGroup: 32, atomRank: 1)
!518 = !DILocation(line: 250, column: 8, scope: !338)
!519 = !DILocation(line: 250, column: 5, scope: !338)
!520 = !DILocation(line: 250, column: 16, scope: !338, atomGroup: 33, atomRank: 1)
!521 = !DILocation(line: 251, column: 9, scope: !338)
!522 = !DILocation(line: 251, column: 9, scope: !338, atomGroup: 34, atomRank: 2)
!523 = !DILocation(line: 251, column: 9, scope: !338, atomGroup: 34, atomRank: 1)
!524 = !DILocation(line: 252, column: 83, scope: !338)
!525 = !DILocation(line: 252, column: 128, scope: !338)
!526 = !DILocation(line: 252, column: 109, scope: !338, atomGroup: 35, atomRank: 2)
!527 = !DILocation(line: 252, column: 16, scope: !338, atomGroup: 35, atomRank: 1)
!528 = !DILocation(line: 253, column: 8, scope: !338)
!529 = !DILocation(line: 253, column: 5, scope: !338)
!530 = !DILocation(line: 253, column: 16, scope: !338, atomGroup: 36, atomRank: 1)
!531 = !DILocation(line: 254, column: 9, scope: !338)
!532 = !DILocation(line: 254, column: 9, scope: !338, atomGroup: 37, atomRank: 2)
!533 = !DILocation(line: 254, column: 9, scope: !338, atomGroup: 37, atomRank: 1)
!534 = !DILocation(line: 255, column: 16, scope: !338, atomGroup: 38, atomRank: 1)
!535 = !DILocation(line: 256, column: 8, scope: !338)
!536 = !DILocation(line: 256, column: 5, scope: !338)
!537 = !DILocation(line: 256, column: 16, scope: !338, atomGroup: 39, atomRank: 1)
!538 = !DILocation(line: 257, column: 9, scope: !338)
!539 = !DILocation(line: 257, column: 9, scope: !338, atomGroup: 40, atomRank: 2)
!540 = !DILocation(line: 257, column: 9, scope: !338, atomGroup: 40, atomRank: 1)
!541 = !DILocation(line: 258, column: 1, scope: !338, atomGroup: 41, atomRank: 1)
!542 = !DISubprogram(name: "Dma_AddData", scope: !10, file: !10, line: 120, type: !543, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!543 = !DISubroutineType(types: !544)
!544 = !{null, !545, !6}
!545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!546 = !DISubprogram(name: "Dma_AddTexFlush", scope: !10, file: !10, line: 146, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!547 = !DISubprogram(name: "Dma_AddFrame", scope: !10, file: !10, line: 147, type: !548, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!548 = !DISubroutineType(types: !549)
!549 = !{null, !6, !6, !6}
!550 = !DISubprogram(name: "Dma_AddZbuf", scope: !10, file: !10, line: 155, type: !551, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!551 = !DISubroutineType(types: !552)
!552 = !{null, !6, !6}
!553 = !DISubprogram(name: "GfxPost_DrawDepthClut", scope: !51, file: !51, line: 65, type: !554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!554 = !DISubroutineType(types: !555)
!555 = !{null, !6, !6, !6, !18}
!556 = !DISubprogram(name: "Dma_BeginDirect", scope: !10, file: !10, line: 125, type: !557, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!557 = !DISubroutineType(types: !558)
!558 = !{!559}
!559 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!560 = !DISubprogram(name: "Gfx_PutDefaultEnv", scope: !561, file: !561, line: 122, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!561 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!562 = !DISubroutineType(types: !563)
!563 = !{null, !564}
!564 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!565 = !DISubprogram(name: "Dma_PutTexStrips", scope: !10, file: !10, line: 159, type: !566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!566 = !DISubroutineType(types: !567)
!567 = !{null, !564, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !27, !6}
!568 = distinct !DISubprogram(name: "StgHaze_EndDraw", scope: !51, file: !51, line: 261, type: !569, scopeLine: 261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !571, keyInstructions: true)
!569 = !DISubroutineType(types: !570)
!570 = !{null, !341}
!571 = !{!572}
!572 = !DILocalVariable(name: "d", arg: 1, scope: !568, file: !51, line: 261, type: !341)
!573 = !DILocation(line: 0, scope: !568)
!574 = !DILocation(line: 262, column: 45, scope: !568)
!575 = !DILocation(line: 262, column: 19, scope: !568)
!576 = !DILocation(line: 262, column: 5, scope: !568)
!577 = !DILocation(line: 263, column: 1, scope: !568, atomGroup: 1, atomRank: 1)
!578 = !DISubprogram(name: "Dma_EndDirect", scope: !10, file: !10, line: 126, type: !579, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!579 = !DISubroutineType(types: !580)
!580 = !{null, !559}
!581 = distinct !DISubprogram(name: "StgHaze_PutStripTag", scope: !51, file: !51, line: 266, type: !582, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !584, keyInstructions: true)
!582 = !DISubroutineType(types: !583)
!583 = !{null, !341, !346, !6}
!584 = !{!585, !586, !587}
!585 = !DILocalVariable(name: "d", arg: 1, scope: !581, file: !51, line: 266, type: !341)
!586 = !DILocalVariable(name: "haze", arg: 2, scope: !581, file: !51, line: 266, type: !346)
!587 = !DILocalVariable(name: "nVerts", arg: 3, scope: !581, file: !51, line: 266, type: !6)
!588 = !DILocation(line: 0, scope: !581)
!589 = !DILocation(line: 267, column: 8, scope: !581)
!590 = !DILocation(line: 267, column: 16, scope: !581, atomGroup: 1, atomRank: 1)
!591 = !DILocation(line: 268, column: 8, scope: !581)
!592 = !DILocation(line: 268, column: 5, scope: !581)
!593 = !DILocation(line: 268, column: 16, scope: !581, atomGroup: 2, atomRank: 1)
!594 = !DILocation(line: 269, column: 9, scope: !581)
!595 = !DILocation(line: 269, column: 9, scope: !581, atomGroup: 3, atomRank: 2)
!596 = !DILocation(line: 269, column: 9, scope: !581, atomGroup: 3, atomRank: 1)
!597 = !DILocation(line: 270, column: 16, scope: !581, atomGroup: 4, atomRank: 1)
!598 = !DILocation(line: 271, column: 29, scope: !581)
!599 = !DILocation(line: 271, column: 18, scope: !581)
!600 = !DILocation(line: 271, column: 35, scope: !581, atomGroup: 5, atomRank: 2)
!601 = !DILocation(line: 271, column: 8, scope: !581)
!602 = !DILocation(line: 271, column: 5, scope: !581)
!603 = !DILocation(line: 271, column: 16, scope: !581, atomGroup: 5, atomRank: 1)
!604 = !DILocation(line: 272, column: 9, scope: !581)
!605 = !DILocation(line: 272, column: 9, scope: !581, atomGroup: 6, atomRank: 2)
!606 = !DILocation(line: 272, column: 9, scope: !581, atomGroup: 6, atomRank: 1)
!607 = !DILocation(line: 273, column: 18, scope: !581)
!608 = !DILocation(line: 273, column: 30, scope: !581, atomGroup: 7, atomRank: 2)
!609 = !DILocation(line: 273, column: 16, scope: !581, atomGroup: 7, atomRank: 1)
!610 = !DILocation(line: 274, column: 8, scope: !581)
!611 = !DILocation(line: 274, column: 5, scope: !581)
!612 = !DILocation(line: 274, column: 16, scope: !581, atomGroup: 8, atomRank: 1)
!613 = !DILocation(line: 275, column: 9, scope: !581)
!614 = !DILocation(line: 275, column: 9, scope: !581, atomGroup: 9, atomRank: 2)
!615 = !DILocation(line: 275, column: 9, scope: !581, atomGroup: 9, atomRank: 1)
!616 = !DILocation(line: 276, column: 1, scope: !581, atomGroup: 10, atomRank: 1)
!617 = distinct !DISubprogram(name: "StgHaze_EndStrip", scope: !51, file: !51, line: 279, type: !569, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !618, keyInstructions: true)
!618 = !{!619}
!619 = !DILocalVariable(name: "d", arg: 1, scope: !617, file: !51, line: 279, type: !341)
!620 = !DILocation(line: 0, scope: !617)
!621 = !DILocation(line: 280, column: 1, scope: !617, atomGroup: 1, atomRank: 1)
!622 = distinct !DISubprogram(name: "StgHaze_PutVertex", scope: !51, file: !51, line: 283, type: !623, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !625, keyInstructions: true)
!623 = !DISubroutineType(types: !624)
!624 = !{null, !341, !6, !6, !6, !6}
!625 = !{!626, !627, !628, !629, !630}
!626 = !DILocalVariable(name: "d", arg: 1, scope: !622, file: !51, line: 283, type: !341)
!627 = !DILocalVariable(name: "u", arg: 2, scope: !622, file: !51, line: 283, type: !6)
!628 = !DILocalVariable(name: "v", arg: 3, scope: !622, file: !51, line: 283, type: !6)
!629 = !DILocalVariable(name: "x", arg: 4, scope: !622, file: !51, line: 283, type: !6)
!630 = !DILocalVariable(name: "y", arg: 5, scope: !622, file: !51, line: 283, type: !6)
!631 = !DILocation(line: 0, scope: !622)
!632 = !DILocation(line: 284, column: 26, scope: !622)
!633 = !DILocation(line: 284, column: 18, scope: !622)
!634 = !DILocation(line: 284, column: 42, scope: !622)
!635 = !DILocation(line: 284, column: 34, scope: !622)
!636 = !DILocation(line: 284, column: 47, scope: !622)
!637 = !DILocation(line: 284, column: 31, scope: !622, atomGroup: 1, atomRank: 2)
!638 = !DILocation(line: 284, column: 8, scope: !622)
!639 = !DILocation(line: 284, column: 16, scope: !622, atomGroup: 1, atomRank: 1)
!640 = !DILocation(line: 285, column: 27, scope: !622)
!641 = !DILocation(line: 285, column: 33, scope: !622)
!642 = !DILocation(line: 285, column: 18, scope: !622)
!643 = !DILocation(line: 285, column: 55, scope: !622)
!644 = !DILocation(line: 285, column: 61, scope: !622)
!645 = !DILocation(line: 285, column: 46, scope: !622)
!646 = !DILocation(line: 285, column: 71, scope: !622)
!647 = !DILocation(line: 285, column: 43, scope: !622, atomGroup: 2, atomRank: 2)
!648 = !DILocation(line: 285, column: 8, scope: !622)
!649 = !DILocation(line: 285, column: 5, scope: !622)
!650 = !DILocation(line: 285, column: 16, scope: !622, atomGroup: 2, atomRank: 1)
!651 = !DILocation(line: 286, column: 9, scope: !622)
!652 = !DILocation(line: 286, column: 9, scope: !622, atomGroup: 3, atomRank: 2)
!653 = !DILocation(line: 286, column: 9, scope: !622, atomGroup: 3, atomRank: 1)
!654 = !DILocation(line: 287, column: 1, scope: !622, atomGroup: 4, atomRank: 1)
!655 = distinct !DISubprogram(name: "StgHaze_Create", scope: !51, file: !51, line: 290, type: !656, scopeLine: 290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !658, keyInstructions: true)
!656 = !DISubroutineType(types: !657)
!657 = !{null, !346, !361}
!658 = !{!659, !660}
!659 = !DILocalVariable(name: "haze", arg: 1, scope: !655, file: !51, line: 290, type: !346)
!660 = !DILocalVariable(name: "clutBase", arg: 2, scope: !655, file: !51, line: 290, type: !361)
!661 = !DILocation(line: 0, scope: !655)
!662 = !DILocation(line: 291, column: 5, scope: !655)
!663 = !DILocation(line: 292, column: 1, scope: !655, atomGroup: 1, atomRank: 1)
!664 = !DISubprogram(name: "GfxClut_InitPacket", scope: !51, file: !51, line: 77, type: !656, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!665 = distinct !DISubprogram(name: "StgHaze_BuildClut", scope: !51, file: !51, line: 295, type: !666, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !668, keyInstructions: true)
!666 = !DISubroutineType(types: !667)
!667 = !{null, !346, !73, !3}
!668 = !{!669, !670, !671, !672, !676, !677, !678}
!669 = !DILocalVariable(name: "haze", arg: 1, scope: !665, file: !51, line: 295, type: !346)
!670 = !DILocalVariable(name: "curve", arg: 2, scope: !665, file: !51, line: 295, type: !73)
!671 = !DILocalVariable(name: "scale", arg: 3, scope: !665, file: !51, line: 295, type: !3)
!672 = !DILocalVariable(name: "table", scope: !665, file: !51, line: 296, type: !673)
!673 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 8192, elements: !674)
!674 = !{!675}
!675 = !DISubrange(count: 256)
!676 = !DILocalVariable(name: "clut", scope: !665, file: !51, line: 297, type: !355)
!677 = !DILocalVariable(name: "i", scope: !665, file: !51, line: 298, type: !6)
!678 = !DILocalVariable(name: "k", scope: !679, file: !51, line: 304, type: !6)
!679 = distinct !DILexicalBlock(scope: !680, file: !51, line: 303, column: 33)
!680 = distinct !DILexicalBlock(scope: !665, file: !51, line: 303, column: 5)
!681 = distinct !DIAssignID()
!682 = !DILocation(line: 0, scope: !665)
!683 = !DILocation(line: 296, column: 5, scope: !665)
!684 = !DILocation(line: 300, column: 18, scope: !665)
!685 = !DILocation(line: 300, column: 18, scope: !665, atomGroup: 1, atomRank: 2)
!686 = !DILocation(line: 301, column: 5, scope: !665)
!687 = !DILocation(line: 302, column: 5, scope: !665)
!688 = !DILocation(line: 303, column: 5, scope: !665, atomGroup: 173, atomRank: 1)
!689 = !DILocation(line: 304, column: 20, scope: !679)
!690 = !DILocation(line: 304, column: 39, scope: !679)
!691 = !DILocation(line: 304, column: 28, scope: !679)
!692 = !DILocation(line: 304, column: 59, scope: !679)
!693 = !DILocation(line: 304, column: 45, scope: !679, atomGroup: 5, atomRank: 2)
!694 = !DILocation(line: 0, scope: !679)
!695 = !DILocation(line: 306, column: 11, scope: !679, atomGroup: 6, atomRank: 2)
!696 = !DILocation(line: 307, column: 9, scope: !679)
!697 = !DILocation(line: 307, column: 21, scope: !679, atomGroup: 7, atomRank: 1)
!698 = !DILocation(line: 308, column: 9, scope: !679)
!699 = !DILocation(line: 308, column: 21, scope: !679, atomGroup: 8, atomRank: 1)
!700 = !DILocation(line: 309, column: 9, scope: !679)
!701 = !DILocation(line: 309, column: 21, scope: !679, atomGroup: 9, atomRank: 1)
!702 = !DILocation(line: 310, column: 29, scope: !679)
!703 = !DILocation(line: 310, column: 38, scope: !679)
!704 = !DILocation(line: 310, column: 54, scope: !679, atomGroup: 10, atomRank: 4)
!705 = !DILocation(line: 310, column: 23, scope: !679, atomGroup: 10, atomRank: 3)
!706 = !DILocation(line: 310, column: 23, scope: !679, atomGroup: 10, atomRank: 2)
!707 = !DILocation(line: 310, column: 9, scope: !679)
!708 = !DILocation(line: 310, column: 21, scope: !679, atomGroup: 10, atomRank: 1)
!709 = !DILocation(line: 303, column: 29, scope: !680, atomGroup: 11, atomRank: 2)
!710 = !DILocation(line: 303, column: 19, scope: !680, atomGroup: 3, atomRank: 1)
!711 = !DILocation(line: 303, column: 5, scope: !665, atomGroup: 4, atomRank: 1)
!712 = distinct !{!712, !713, !714}
!713 = !DILocation(line: 303, column: 5, scope: !665)
!714 = !DILocation(line: 311, column: 5, scope: !665)
!715 = !DILocation(line: 312, column: 1, scope: !665)
!716 = !DILocation(line: 312, column: 1, scope: !665, atomGroup: 13, atomRank: 1)
!717 = !DISubprogram(name: "memset", scope: !51, file: !51, line: 20, type: !718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!718 = !DISubroutineType(types: !719)
!719 = !{!545, !545, !6, !27}
!720 = distinct !DISubprogram(name: "StgHaze_Init", scope: !51, file: !51, line: 315, type: !721, scopeLine: 315, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !723, keyInstructions: true)
!721 = !DISubroutineType(types: !722)
!722 = !{null, !361}
!723 = !{!724, !725}
!724 = !DILocalVariable(name: "clutBase", arg: 1, scope: !720, file: !51, line: 315, type: !361)
!725 = !DILocalVariable(name: "i", scope: !720, file: !51, line: 316, type: !6)
!726 = !DILocation(line: 0, scope: !720)
!727 = !DILocation(line: 318, column: 16, scope: !720, atomGroup: 1, atomRank: 3)
!728 = !DILocation(line: 318, column: 16, scope: !720, atomGroup: 1, atomRank: 2)
!729 = !DILocation(line: 318, column: 14, scope: !720, atomGroup: 1, atomRank: 1)
!730 = !DILocation(line: 319, column: 5, scope: !720)
!731 = !DILocation(line: 321, column: 25, scope: !732)
!732 = distinct !DILexicalBlock(scope: !733, file: !51, line: 320, column: 29)
!733 = distinct !DILexicalBlock(scope: !720, file: !51, line: 320, column: 5)
!734 = !DILocation(line: 321, column: 24, scope: !732)
!735 = !DILocation(line: 0, scope: !655, inlinedAt: !736)
!736 = distinct !DILocation(line: 321, column: 9, scope: !732)
!737 = !DILocation(line: 291, column: 5, scope: !655, inlinedAt: !736)
!738 = !DILocation(line: 336, column: 37, scope: !739, inlinedAt: !744, atomGroup: 1, atomRank: 2)
!739 = distinct !DISubprogram(name: "StgHaze_Reset", scope: !51, file: !51, line: 335, type: !97, scopeLine: 335, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !740, keyInstructions: true)
!740 = !{!741, !743}
!741 = !DILocalVariable(name: "haze", scope: !739, file: !51, line: 336, type: !742)
!742 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 32)
!743 = !DILocalVariable(name: "i", scope: !739, file: !51, line: 337, type: !6)
!744 = distinct !DILocation(line: 323, column: 5, scope: !720)
!745 = !DILocation(line: 0, scope: !739, inlinedAt: !744)
!746 = !DILocation(line: 340, column: 15, scope: !747, inlinedAt: !744)
!747 = distinct !DILexicalBlock(scope: !748, file: !51, line: 339, column: 37)
!748 = distinct !DILexicalBlock(scope: !739, file: !51, line: 339, column: 5)
!749 = !DILocation(line: 340, column: 20, scope: !747, inlinedAt: !744, atomGroup: 5, atomRank: 1)
!750 = !DILocation(line: 341, column: 15, scope: !747, inlinedAt: !744)
!751 = !DILocation(line: 341, column: 20, scope: !747, inlinedAt: !744, atomGroup: 6, atomRank: 1)
!752 = !DILocation(line: 342, column: 15, scope: !747, inlinedAt: !744)
!753 = !DILocation(line: 342, column: 20, scope: !747, inlinedAt: !744, atomGroup: 7, atomRank: 1)
!754 = !DILocation(line: 343, column: 15, scope: !747, inlinedAt: !744)
!755 = !DILocation(line: 343, column: 20, scope: !747, inlinedAt: !744, atomGroup: 8, atomRank: 1)
!756 = !DILocation(line: 344, column: 15, scope: !747, inlinedAt: !744)
!757 = !DILocation(line: 344, column: 21, scope: !747, inlinedAt: !744, atomGroup: 9, atomRank: 1)
!758 = !DILocation(line: 345, column: 15, scope: !747, inlinedAt: !744)
!759 = !DILocation(line: 345, column: 22, scope: !747, inlinedAt: !744, atomGroup: 10, atomRank: 1)
!760 = !DILocation(line: 346, column: 15, scope: !747, inlinedAt: !744)
!761 = !DILocation(line: 346, column: 21, scope: !747, inlinedAt: !744, atomGroup: 11, atomRank: 1)
!762 = !DILocation(line: 347, column: 15, scope: !747, inlinedAt: !744)
!763 = !DILocation(line: 347, column: 22, scope: !747, inlinedAt: !744, atomGroup: 12, atomRank: 1)
!764 = !DILocation(line: 340, column: 20, scope: !747, inlinedAt: !744, atomGroup: 176, atomRank: 1)
!765 = !DILocation(line: 341, column: 20, scope: !747, inlinedAt: !744, atomGroup: 177, atomRank: 1)
!766 = !DILocation(line: 342, column: 20, scope: !747, inlinedAt: !744, atomGroup: 178, atomRank: 1)
!767 = !DILocation(line: 343, column: 20, scope: !747, inlinedAt: !744, atomGroup: 179, atomRank: 1)
!768 = !DILocation(line: 344, column: 21, scope: !747, inlinedAt: !744, atomGroup: 180, atomRank: 1)
!769 = !DILocation(line: 345, column: 22, scope: !747, inlinedAt: !744, atomGroup: 181, atomRank: 1)
!770 = !DILocation(line: 346, column: 21, scope: !747, inlinedAt: !744, atomGroup: 182, atomRank: 1)
!771 = !DILocation(line: 347, column: 22, scope: !747, inlinedAt: !744, atomGroup: 183, atomRank: 1)
!772 = !DILocation(line: 324, column: 1, scope: !720, atomGroup: 7, atomRank: 1)
!773 = !DISubprogram(name: "Heap_Alloc", scope: !774, file: !774, line: 23, type: !775, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!774 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!775 = !DISubroutineType(types: !776)
!776 = !{!545, !6, !27, !6, !6}
!777 = !DILocation(line: 336, column: 37, scope: !739, atomGroup: 1, atomRank: 2)
!778 = !DILocation(line: 0, scope: !739)
!779 = !DILocation(line: 340, column: 15, scope: !747)
!780 = !DILocation(line: 340, column: 20, scope: !747, atomGroup: 5, atomRank: 1)
!781 = !DILocation(line: 341, column: 15, scope: !747)
!782 = !DILocation(line: 341, column: 20, scope: !747, atomGroup: 6, atomRank: 1)
!783 = !DILocation(line: 342, column: 15, scope: !747)
!784 = !DILocation(line: 342, column: 20, scope: !747, atomGroup: 7, atomRank: 1)
!785 = !DILocation(line: 343, column: 15, scope: !747)
!786 = !DILocation(line: 343, column: 20, scope: !747, atomGroup: 8, atomRank: 1)
!787 = !DILocation(line: 344, column: 15, scope: !747)
!788 = !DILocation(line: 344, column: 21, scope: !747, atomGroup: 9, atomRank: 1)
!789 = !DILocation(line: 345, column: 15, scope: !747)
!790 = !DILocation(line: 345, column: 22, scope: !747, atomGroup: 10, atomRank: 1)
!791 = !DILocation(line: 346, column: 15, scope: !747)
!792 = !DILocation(line: 346, column: 21, scope: !747, atomGroup: 11, atomRank: 1)
!793 = !DILocation(line: 347, column: 15, scope: !747)
!794 = !DILocation(line: 347, column: 22, scope: !747, atomGroup: 12, atomRank: 1)
!795 = !DILocation(line: 340, column: 20, scope: !747, atomGroup: 176, atomRank: 1)
!796 = !DILocation(line: 341, column: 20, scope: !747, atomGroup: 177, atomRank: 1)
!797 = !DILocation(line: 342, column: 20, scope: !747, atomGroup: 178, atomRank: 1)
!798 = !DILocation(line: 343, column: 20, scope: !747, atomGroup: 179, atomRank: 1)
!799 = !DILocation(line: 344, column: 21, scope: !747, atomGroup: 180, atomRank: 1)
!800 = !DILocation(line: 345, column: 22, scope: !747, atomGroup: 181, atomRank: 1)
!801 = !DILocation(line: 346, column: 21, scope: !747, atomGroup: 182, atomRank: 1)
!802 = !DILocation(line: 347, column: 22, scope: !747, atomGroup: 183, atomRank: 1)
!803 = !DILocation(line: 349, column: 1, scope: !739, atomGroup: 16, atomRank: 1)
!804 = distinct !DISubprogram(name: "StgHaze_Term", scope: !51, file: !51, line: 327, type: !97, scopeLine: 327, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!805 = !DILocation(line: 328, column: 9, scope: !806)
!806 = distinct !DILexicalBlock(scope: !804, file: !51, line: 328, column: 9)
!807 = !DILocation(line: 328, column: 18, scope: !806, atomGroup: 1, atomRank: 2)
!808 = !DILocation(line: 328, column: 18, scope: !806, atomGroup: 1, atomRank: 1)
!809 = !DILocation(line: 329, column: 19, scope: !810)
!810 = distinct !DILexicalBlock(scope: !806, file: !51, line: 328, column: 24)
!811 = !DILocation(line: 329, column: 9, scope: !810)
!812 = !DILocation(line: 330, column: 18, scope: !810, atomGroup: 2, atomRank: 1)
!813 = !DILocation(line: 331, column: 5, scope: !810)
!814 = !DILocation(line: 332, column: 1, scope: !804, atomGroup: 3, atomRank: 1)
!815 = !DISubprogram(name: "Heap_Free", scope: !774, file: !774, line: 24, type: !816, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!816 = !DISubroutineType(types: !817)
!817 = !{null, !545}
!818 = distinct !DISubprogram(name: "StgHaze_UpdateClut", scope: !51, file: !51, line: 353, type: !819, scopeLine: 353, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !821, keyInstructions: true)
!819 = !DISubroutineType(types: !820)
!820 = !{null, !346, !6, !6}
!821 = !{!822, !823, !824, !825, !826}
!822 = !DILocalVariable(name: "haze", arg: 1, scope: !818, file: !51, line: 353, type: !346)
!823 = !DILocalVariable(name: "split", arg: 2, scope: !818, file: !51, line: 353, type: !6)
!824 = !DILocalVariable(name: "view", arg: 3, scope: !818, file: !51, line: 353, type: !6)
!825 = !DILocalVariable(name: "y", scope: !818, file: !51, line: 354, type: !3)
!826 = !DILocalVariable(name: "top", scope: !818, file: !51, line: 355, type: !3)
!827 = distinct !DIAssignID()
!828 = !DILocation(line: 0, scope: !818)
!829 = !DILocation(line: 357, column: 9, scope: !830)
!830 = distinct !DILexicalBlock(scope: !818, file: !51, line: 357, column: 9)
!831 = !DILocation(line: 357, column: 17, scope: !830, atomGroup: 1, atomRank: 2)
!832 = !DILocation(line: 357, column: 17, scope: !830, atomGroup: 1, atomRank: 1)
!833 = !DILocation(line: 0, scope: !830)
!834 = !DILocation(line: 362, column: 12, scope: !818)
!835 = !DILocation(line: 363, column: 36, scope: !818)
!836 = !DILocation(line: 363, column: 62, scope: !818)
!837 = !DILocation(line: 363, column: 68, scope: !818)
!838 = !DILocation(line: 363, column: 57, scope: !818)
!839 = !DILocation(line: 0, scope: !665, inlinedAt: !840)
!840 = distinct !DILocation(line: 363, column: 5, scope: !818)
!841 = !DILocation(line: 296, column: 5, scope: !665, inlinedAt: !840)
!842 = !DILocation(line: 300, column: 18, scope: !665, inlinedAt: !840)
!843 = !DILocation(line: 300, column: 18, scope: !665, inlinedAt: !840, atomGroup: 1, atomRank: 2)
!844 = !DILocation(line: 301, column: 5, scope: !665, inlinedAt: !840)
!845 = !DILocation(line: 302, column: 5, scope: !665, inlinedAt: !840)
!846 = !DILocation(line: 303, column: 5, scope: !665, inlinedAt: !840, atomGroup: 173, atomRank: 1)
!847 = !DILocation(line: 304, column: 20, scope: !679, inlinedAt: !840)
!848 = !DILocation(line: 304, column: 39, scope: !679, inlinedAt: !840)
!849 = !DILocation(line: 304, column: 28, scope: !679, inlinedAt: !840)
!850 = !DILocation(line: 304, column: 59, scope: !679, inlinedAt: !840)
!851 = !DILocation(line: 304, column: 45, scope: !679, inlinedAt: !840, atomGroup: 5, atomRank: 2)
!852 = !DILocation(line: 0, scope: !679, inlinedAt: !840)
!853 = !DILocation(line: 306, column: 11, scope: !679, inlinedAt: !840, atomGroup: 6, atomRank: 2)
!854 = !DILocation(line: 307, column: 9, scope: !679, inlinedAt: !840)
!855 = !DILocation(line: 307, column: 21, scope: !679, inlinedAt: !840, atomGroup: 7, atomRank: 1)
!856 = !DILocation(line: 308, column: 9, scope: !679, inlinedAt: !840)
!857 = !DILocation(line: 308, column: 21, scope: !679, inlinedAt: !840, atomGroup: 8, atomRank: 1)
!858 = !DILocation(line: 309, column: 9, scope: !679, inlinedAt: !840)
!859 = !DILocation(line: 309, column: 21, scope: !679, inlinedAt: !840, atomGroup: 9, atomRank: 1)
!860 = !DILocation(line: 310, column: 29, scope: !679, inlinedAt: !840)
!861 = !DILocation(line: 310, column: 38, scope: !679, inlinedAt: !840)
!862 = !DILocation(line: 310, column: 54, scope: !679, inlinedAt: !840, atomGroup: 10, atomRank: 4)
!863 = !DILocation(line: 310, column: 23, scope: !679, inlinedAt: !840, atomGroup: 10, atomRank: 3)
!864 = !DILocation(line: 310, column: 23, scope: !679, inlinedAt: !840, atomGroup: 10, atomRank: 2)
!865 = !DILocation(line: 310, column: 9, scope: !679, inlinedAt: !840)
!866 = !DILocation(line: 310, column: 21, scope: !679, inlinedAt: !840, atomGroup: 10, atomRank: 1)
!867 = !DILocation(line: 303, column: 29, scope: !680, inlinedAt: !840, atomGroup: 11, atomRank: 2)
!868 = !DILocation(line: 303, column: 19, scope: !680, inlinedAt: !840, atomGroup: 3, atomRank: 1)
!869 = !DILocation(line: 303, column: 5, scope: !665, inlinedAt: !840, atomGroup: 4, atomRank: 1)
!870 = distinct !{!870, !871, !872}
!871 = !DILocation(line: 303, column: 5, scope: !665, inlinedAt: !840)
!872 = !DILocation(line: 311, column: 5, scope: !665, inlinedAt: !840)
!873 = !DILocation(line: 312, column: 1, scope: !665, inlinedAt: !840)
!874 = !DILocation(line: 364, column: 1, scope: !818, atomGroup: 5, atomRank: 1)
!875 = !DISubprogram(name: "BtlStage_GetTop", scope: !51, file: !51, line: 46, type: !876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!876 = !DISubroutineType(types: !877)
!877 = !{!3}
!878 = distinct !DISubprogram(name: "StgHaze_Step", scope: !51, file: !51, line: 367, type: !819, scopeLine: 367, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !879, keyInstructions: true)
!879 = !{!880, !881, !882, !883, !884, !885, !886, !887, !889, !890, !891}
!880 = !DILocalVariable(name: "haze", arg: 1, scope: !878, file: !51, line: 367, type: !346)
!881 = !DILocalVariable(name: "split", arg: 2, scope: !878, file: !51, line: 367, type: !6)
!882 = !DILocalVariable(name: "view", arg: 3, scope: !878, file: !51, line: 367, type: !6)
!883 = !DILocalVariable(name: "cols", scope: !878, file: !51, line: 368, type: !6)
!884 = !DILocalVariable(name: "rows", scope: !878, file: !51, line: 369, type: !6)
!885 = !DILocalVariable(name: "i", scope: !878, file: !51, line: 370, type: !6)
!886 = !DILocalVariable(name: "j", scope: !878, file: !51, line: 371, type: !6)
!887 = !DILocalVariable(name: "tx", scope: !878, file: !51, line: 372, type: !888)
!888 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !369, size: 32)
!889 = !DILocalVariable(name: "ty", scope: !878, file: !51, line: 373, type: !888)
!890 = !DILocalVariable(name: "cx", scope: !878, file: !51, line: 374, type: !888)
!891 = !DILocalVariable(name: "cy", scope: !878, file: !51, line: 375, type: !888)
!892 = !DILocation(line: 0, scope: !878)
!893 = !DILocation(line: 377, column: 18, scope: !878)
!894 = !DILocation(line: 377, column: 18, scope: !878, atomGroup: 1, atomRank: 2)
!895 = !DILocation(line: 378, column: 18, scope: !878)
!896 = !DILocation(line: 378, column: 18, scope: !878, atomGroup: 2, atomRank: 2)
!897 = !DILocation(line: 379, column: 9, scope: !898, atomGroup: 3, atomRank: 2)
!898 = distinct !DILexicalBlock(scope: !878, file: !51, line: 379, column: 9)
!899 = !DILocation(line: 379, column: 9, scope: !898, atomGroup: 3, atomRank: 1)
!900 = !DILocation(line: 382, column: 15, scope: !901)
!901 = distinct !DILexicalBlock(scope: !878, file: !51, line: 382, column: 9)
!902 = !DILocation(line: 382, column: 29, scope: !901)
!903 = !DILocation(line: 382, column: 21, scope: !901)
!904 = !DILocation(line: 382, column: 36, scope: !901, atomGroup: 5, atomRank: 2)
!905 = !DILocation(line: 382, column: 36, scope: !901, atomGroup: 5, atomRank: 1)
!906 = !DILocation(line: 383, column: 23, scope: !907, atomGroup: 7, atomRank: 1)
!907 = distinct !DILexicalBlock(scope: !908, file: !51, line: 383, column: 9)
!908 = distinct !DILexicalBlock(scope: !901, file: !51, line: 382, column: 42)
!909 = !DILocation(line: 383, column: 9, scope: !908, atomGroup: 196, atomRank: 1)
!910 = !DILocation(line: 386, column: 13, scope: !911, atomGroup: 194, atomRank: 1)
!911 = distinct !DILexicalBlock(scope: !907, file: !51, line: 383, column: 36)
!912 = !DILocation(line: 385, column: 18, scope: !911)
!913 = !DILocation(line: 385, column: 18, scope: !911, atomGroup: 10, atomRank: 2)
!914 = !DILocation(line: 384, column: 18, scope: !911)
!915 = !DILocation(line: 384, column: 18, scope: !911, atomGroup: 9, atomRank: 2)
!916 = !DILocation(line: 386, column: 13, scope: !911)
!917 = !DILocation(line: 387, column: 46, scope: !918)
!918 = distinct !DILexicalBlock(scope: !919, file: !51, line: 386, column: 40)
!919 = distinct !DILexicalBlock(scope: !911, file: !51, line: 386, column: 13)
!920 = !DILocation(line: 387, column: 39, scope: !918)
!921 = !DILocation(line: 387, column: 25, scope: !918, atomGroup: 14, atomRank: 3)
!922 = !DILocation(line: 387, column: 25, scope: !918, atomGroup: 14, atomRank: 2)
!923 = !DILocation(line: 387, column: 20, scope: !918, atomGroup: 15, atomRank: 2)
!924 = !DILocation(line: 387, column: 23, scope: !918, atomGroup: 14, atomRank: 1)
!925 = !DILocation(line: 388, column: 46, scope: !918)
!926 = !DILocation(line: 388, column: 39, scope: !918)
!927 = !DILocation(line: 388, column: 25, scope: !918, atomGroup: 16, atomRank: 3)
!928 = !DILocation(line: 388, column: 25, scope: !918, atomGroup: 16, atomRank: 2)
!929 = !DILocation(line: 388, column: 20, scope: !918, atomGroup: 17, atomRank: 2)
!930 = !DILocation(line: 388, column: 23, scope: !918, atomGroup: 16, atomRank: 1)
!931 = !DILocation(line: 386, column: 36, scope: !919, atomGroup: 18, atomRank: 2)
!932 = !DILocation(line: 386, column: 27, scope: !919, atomGroup: 12, atomRank: 1)
!933 = !DILocation(line: 386, column: 13, scope: !911, atomGroup: 13, atomRank: 1)
!934 = distinct !{!934, !916, !935}
!935 = !DILocation(line: 389, column: 13, scope: !911)
!936 = !DILocation(line: 383, column: 32, scope: !907, atomGroup: 20, atomRank: 2)
!937 = !DILocation(line: 383, column: 9, scope: !908, atomGroup: 8, atomRank: 1)
!938 = distinct !{!938, !939, !940}
!939 = !DILocation(line: 383, column: 9, scope: !908)
!940 = !DILocation(line: 390, column: 9, scope: !908)
!941 = !DILocation(line: 392, column: 5, scope: !878, atomGroup: 200, atomRank: 1)
!942 = !DILocation(line: 392, column: 19, scope: !943, atomGroup: 23, atomRank: 1)
!943 = distinct !DILexicalBlock(scope: !878, file: !51, line: 392, column: 5)
!944 = !DILocation(line: 397, column: 9, scope: !945, atomGroup: 198, atomRank: 1)
!945 = distinct !DILexicalBlock(scope: !943, file: !51, line: 392, column: 32)
!946 = !DILocation(line: 396, column: 14, scope: !945)
!947 = !DILocation(line: 396, column: 14, scope: !945, atomGroup: 28, atomRank: 2)
!948 = !DILocation(line: 395, column: 14, scope: !945)
!949 = !DILocation(line: 395, column: 14, scope: !945, atomGroup: 27, atomRank: 2)
!950 = !DILocation(line: 394, column: 14, scope: !945)
!951 = !DILocation(line: 394, column: 14, scope: !945, atomGroup: 26, atomRank: 2)
!952 = !DILocation(line: 393, column: 14, scope: !945)
!953 = !DILocation(line: 393, column: 14, scope: !945, atomGroup: 25, atomRank: 2)
!954 = !DILocation(line: 397, column: 9, scope: !945)
!955 = !DILocation(line: 398, column: 32, scope: !956)
!956 = distinct !DILexicalBlock(scope: !957, file: !51, line: 397, column: 36)
!957 = distinct !DILexicalBlock(scope: !945, file: !51, line: 397, column: 9)
!958 = !DILocation(line: 398, column: 38, scope: !956)
!959 = !DILocation(line: 398, column: 36, scope: !956)
!960 = !DILocation(line: 398, column: 26, scope: !956)
!961 = !DILocation(line: 398, column: 51, scope: !956)
!962 = !DILocation(line: 398, column: 43, scope: !956)
!963 = !DILocation(line: 398, column: 20, scope: !956)
!964 = !DILocation(line: 398, column: 17, scope: !956, atomGroup: 32, atomRank: 2)
!965 = !DILocation(line: 398, column: 17, scope: !956, atomGroup: 32, atomRank: 1)
!966 = !DILocation(line: 399, column: 15, scope: !956, atomGroup: 33, atomRank: 2)
!967 = !DILocation(line: 400, column: 15, scope: !956, atomGroup: 34, atomRank: 2)
!968 = !DILocation(line: 401, column: 32, scope: !956)
!969 = !DILocation(line: 401, column: 38, scope: !956)
!970 = !DILocation(line: 401, column: 36, scope: !956)
!971 = !DILocation(line: 401, column: 26, scope: !956)
!972 = !DILocation(line: 401, column: 51, scope: !956)
!973 = !DILocation(line: 401, column: 43, scope: !956)
!974 = !DILocation(line: 401, column: 20, scope: !956)
!975 = !DILocation(line: 401, column: 17, scope: !956, atomGroup: 35, atomRank: 2)
!976 = !DILocation(line: 401, column: 17, scope: !956, atomGroup: 35, atomRank: 1)
!977 = !DILocation(line: 402, column: 15, scope: !956, atomGroup: 36, atomRank: 2)
!978 = !DILocation(line: 403, column: 15, scope: !956, atomGroup: 37, atomRank: 2)
!979 = !DILocation(line: 397, column: 32, scope: !957, atomGroup: 38, atomRank: 2)
!980 = !DILocation(line: 397, column: 23, scope: !957, atomGroup: 30, atomRank: 1)
!981 = !DILocation(line: 397, column: 9, scope: !945, atomGroup: 31, atomRank: 1)
!982 = distinct !{!982, !954, !983}
!983 = !DILocation(line: 404, column: 9, scope: !945)
!984 = !DILocation(line: 392, column: 28, scope: !943, atomGroup: 40, atomRank: 2)
!985 = !DILocation(line: 392, column: 5, scope: !878, atomGroup: 24, atomRank: 1)
!986 = distinct !{!986, !987, !988}
!987 = !DILocation(line: 392, column: 5, scope: !878)
!988 = !DILocation(line: 405, column: 5, scope: !878)
!989 = !DILocation(line: 406, column: 16, scope: !878)
!990 = !DILocation(line: 406, column: 16, scope: !878, atomGroup: 42, atomRank: 2)
!991 = !DILocation(line: 406, column: 16, scope: !878, atomGroup: 42, atomRank: 1)
!992 = !DILocation(line: 407, column: 1, scope: !878, atomGroup: 43, atomRank: 1)
!993 = !DISubprogram(name: "Rand_IntRange", scope: !994, file: !994, line: 12, type: !995, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!994 = !DIFile(filename: "include/sys/randf.h", directory: "/src")
!995 = !DISubroutineType(types: !996)
!996 = !{!6, !6, !6}
!997 = distinct !DISubprogram(name: "StgHaze_Draw", scope: !51, file: !51, line: 426, type: !819, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !998, keyInstructions: true)
!998 = !{!999, !1000, !1001, !1002, !1003, !1004, !1005, !1006, !1007, !1008, !1009, !1010, !1011, !1012, !1013, !1014, !1015, !1016, !1017, !1018, !1019, !1020, !1021, !1022}
!999 = !DILocalVariable(name: "haze", arg: 1, scope: !997, file: !51, line: 426, type: !346)
!1000 = !DILocalVariable(name: "split", arg: 2, scope: !997, file: !51, line: 426, type: !6)
!1001 = !DILocalVariable(name: "view", arg: 3, scope: !997, file: !51, line: 426, type: !6)
!1002 = !DILocalVariable(name: "d", scope: !997, file: !51, line: 427, type: !342)
!1003 = !DILocalVariable(name: "width", scope: !997, file: !51, line: 428, type: !6)
!1004 = !DILocalVariable(name: "widthPx", scope: !997, file: !51, line: 429, type: !6)
!1005 = !DILocalVariable(name: "xOffset", scope: !997, file: !51, line: 430, type: !6)
!1006 = !DILocalVariable(name: "cols", scope: !997, file: !51, line: 431, type: !6)
!1007 = !DILocalVariable(name: "y0", scope: !997, file: !51, line: 432, type: !6)
!1008 = !DILocalVariable(name: "y1", scope: !997, file: !51, line: 433, type: !6)
!1009 = !DILocalVariable(name: "v0", scope: !997, file: !51, line: 434, type: !6)
!1010 = !DILocalVariable(name: "v1", scope: !997, file: !51, line: 435, type: !6)
!1011 = !DILocalVariable(name: "x1", scope: !997, file: !51, line: 436, type: !361)
!1012 = !DILocalVariable(name: "rows", scope: !997, file: !51, line: 437, type: !6)
!1013 = !DILocalVariable(name: "row", scope: !997, file: !51, line: 438, type: !6)
!1014 = !DILocalVariable(name: "col", scope: !997, file: !51, line: 439, type: !6)
!1015 = !DILocalVariable(name: "px", scope: !997, file: !51, line: 440, type: !6)
!1016 = !DILocalVariable(name: "u", scope: !997, file: !51, line: 441, type: !6)
!1017 = !DILocalVariable(name: "x", scope: !997, file: !51, line: 442, type: !6)
!1018 = !DILocalVariable(name: "y", scope: !997, file: !51, line: 443, type: !6)
!1019 = !DILocalVariable(name: "h", scope: !997, file: !51, line: 444, type: !6)
!1020 = !DILocalVariable(name: "srcH", scope: !997, file: !51, line: 445, type: !6)
!1021 = !DILocalVariable(name: "cx", scope: !997, file: !51, line: 446, type: !888)
!1022 = !DILocalVariable(name: "cy", scope: !997, file: !51, line: 447, type: !888)
!1023 = distinct !DIAssignID()
!1024 = !DILocation(line: 0, scope: !997)
!1025 = !DILocation(line: 427, column: 5, scope: !997)
!1026 = !DILocation(line: 452, column: 18, scope: !997)
!1027 = !DILocation(line: 452, column: 18, scope: !997, atomGroup: 6, atomRank: 2)
!1028 = !DILocation(line: 453, column: 18, scope: !997)
!1029 = !DILocation(line: 453, column: 18, scope: !997, atomGroup: 7, atomRank: 2)
!1030 = !DILocation(line: 455, column: 9, scope: !1031, atomGroup: 9, atomRank: 2)
!1031 = distinct !DILexicalBlock(scope: !997, file: !51, line: 455, column: 9)
!1032 = !DILocation(line: 455, column: 9, scope: !1031, atomGroup: 9, atomRank: 1)
!1033 = !DILocation(line: 457, column: 25, scope: !1034)
!1034 = distinct !DILexicalBlock(scope: !1031, file: !51, line: 455, column: 16)
!1035 = !DILocation(line: 457, column: 19, scope: !1034, atomGroup: 11, atomRank: 2)
!1036 = !DILocation(line: 458, column: 14, scope: !1034, atomGroup: 12, atomRank: 2)
!1037 = !DILocation(line: 459, column: 14, scope: !1034, atomGroup: 13, atomRank: 2)
!1038 = !DILocation(line: 461, column: 5, scope: !1034)
!1039 = !DILocation(line: 462, column: 5, scope: !997)
!1040 = !DILocation(line: 463, column: 23, scope: !1041, atomGroup: 205, atomRank: 1)
!1041 = distinct !DILexicalBlock(scope: !997, file: !51, line: 463, column: 5)
!1042 = !DILocation(line: 463, column: 5, scope: !997, atomGroup: 206, atomRank: 1)
!1043 = !DILocation(line: 463, column: 23, scope: !1041, atomGroup: 16, atomRank: 1)
!1044 = !DILocation(line: 463, column: 5, scope: !997, atomGroup: 17, atomRank: 1)
!1045 = !DILocation(line: 0, scope: !581, inlinedAt: !1046)
!1046 = distinct !DILocation(line: 464, column: 9, scope: !1047)
!1047 = distinct !DILexicalBlock(scope: !1041, file: !51, line: 463, column: 42)
!1048 = !DILocation(line: 267, column: 16, scope: !581, inlinedAt: !1046, atomGroup: 1, atomRank: 1)
!1049 = !DILocation(line: 268, column: 5, scope: !581, inlinedAt: !1046)
!1050 = !DILocation(line: 268, column: 16, scope: !581, inlinedAt: !1046, atomGroup: 2, atomRank: 1)
!1051 = !DILocation(line: 269, column: 9, scope: !581, inlinedAt: !1046, atomGroup: 3, atomRank: 2)
!1052 = distinct !DIAssignID()
!1053 = !DILocation(line: 270, column: 16, scope: !581, inlinedAt: !1046, atomGroup: 4, atomRank: 1)
!1054 = !DILocation(line: 271, column: 29, scope: !581, inlinedAt: !1046)
!1055 = !DILocation(line: 271, column: 18, scope: !581, inlinedAt: !1046)
!1056 = !DILocation(line: 271, column: 35, scope: !581, inlinedAt: !1046, atomGroup: 5, atomRank: 2)
!1057 = !DILocation(line: 271, column: 5, scope: !581, inlinedAt: !1046)
!1058 = !DILocation(line: 271, column: 16, scope: !581, inlinedAt: !1046, atomGroup: 5, atomRank: 1)
!1059 = !DILocation(line: 272, column: 9, scope: !581, inlinedAt: !1046, atomGroup: 6, atomRank: 2)
!1060 = !DILocation(line: 273, column: 16, scope: !581, inlinedAt: !1046, atomGroup: 7, atomRank: 1)
!1061 = !DILocation(line: 274, column: 5, scope: !581, inlinedAt: !1046)
!1062 = !DILocation(line: 274, column: 16, scope: !581, inlinedAt: !1046, atomGroup: 8, atomRank: 1)
!1063 = !DILocation(line: 275, column: 9, scope: !581, inlinedAt: !1046, atomGroup: 9, atomRank: 2)
!1064 = !DILocation(line: 467, column: 23, scope: !1047)
!1065 = !DILocation(line: 467, column: 37, scope: !1047, atomGroup: 20, atomRank: 2)
!1066 = !DILocation(line: 469, column: 24, scope: !1047)
!1067 = !DILocation(line: 469, column: 29, scope: !1047)
!1068 = !DILocation(line: 469, column: 43, scope: !1047, atomGroup: 22, atomRank: 2)
!1069 = !DILocation(line: 471, column: 9, scope: !1047, atomGroup: 203, atomRank: 1)
!1070 = !DILocation(line: 470, column: 31, scope: !1047, atomGroup: 23, atomRank: 2)
!1071 = !DILocation(line: 468, column: 25, scope: !1047, atomGroup: 21, atomRank: 2)
!1072 = !DILocation(line: 466, column: 14, scope: !1047)
!1073 = !DILocation(line: 466, column: 14, scope: !1047, atomGroup: 19, atomRank: 2)
!1074 = !DILocation(line: 465, column: 14, scope: !1047)
!1075 = !DILocation(line: 465, column: 14, scope: !1047, atomGroup: 18, atomRank: 2)
!1076 = !DILocation(line: 472, column: 21, scope: !1077)
!1077 = distinct !DILexicalBlock(scope: !1078, file: !51, line: 471, column: 42)
!1078 = distinct !DILexicalBlock(scope: !1047, file: !51, line: 471, column: 9)
!1079 = !DILocation(line: 472, column: 29, scope: !1077)
!1080 = !DILocation(line: 472, column: 42, scope: !1077, atomGroup: 27, atomRank: 2)
!1081 = !DILocation(line: 473, column: 47, scope: !1077, atomGroup: 28, atomRank: 2)
!1082 = !DILocation(line: 474, column: 22, scope: !1077)
!1083 = !DILocation(line: 474, column: 20, scope: !1077, atomGroup: 29, atomRank: 2)
!1084 = !DILocation(line: 475, column: 22, scope: !1077)
!1085 = !DILocation(line: 475, column: 20, scope: !1077, atomGroup: 30, atomRank: 2)
!1086 = !DILocation(line: 476, column: 20, scope: !1077, atomGroup: 32, atomRank: 2)
!1087 = !DILocation(line: 476, column: 17, scope: !1077, atomGroup: 32, atomRank: 1)
!1088 = !DILocation(line: 477, column: 17, scope: !1077, atomGroup: 35, atomRank: 1)
!1089 = !DILocation(line: 0, scope: !622, inlinedAt: !1090)
!1090 = distinct !DILocation(line: 478, column: 13, scope: !1077)
!1091 = !DILocation(line: 284, column: 26, scope: !622, inlinedAt: !1090)
!1092 = !DILocation(line: 284, column: 18, scope: !622, inlinedAt: !1090)
!1093 = !DILocation(line: 284, column: 47, scope: !622, inlinedAt: !1090)
!1094 = !DILocation(line: 284, column: 31, scope: !622, inlinedAt: !1090, atomGroup: 1, atomRank: 2)
!1095 = !DILocation(line: 284, column: 16, scope: !622, inlinedAt: !1090, atomGroup: 1, atomRank: 1)
!1096 = !DILocation(line: 285, column: 27, scope: !622, inlinedAt: !1090)
!1097 = !DILocation(line: 285, column: 33, scope: !622, inlinedAt: !1090)
!1098 = !DILocation(line: 285, column: 18, scope: !622, inlinedAt: !1090)
!1099 = !DILocation(line: 285, column: 43, scope: !622, inlinedAt: !1090, atomGroup: 2, atomRank: 2)
!1100 = !DILocation(line: 285, column: 5, scope: !622, inlinedAt: !1090)
!1101 = !DILocation(line: 285, column: 16, scope: !622, inlinedAt: !1090, atomGroup: 2, atomRank: 1)
!1102 = !DILocation(line: 286, column: 9, scope: !622, inlinedAt: !1090, atomGroup: 3, atomRank: 2)
!1103 = !DILocation(line: 479, column: 22, scope: !1077)
!1104 = !DILocation(line: 479, column: 20, scope: !1077, atomGroup: 37, atomRank: 2)
!1105 = !DILocation(line: 480, column: 22, scope: !1077)
!1106 = !DILocation(line: 480, column: 20, scope: !1077, atomGroup: 38, atomRank: 2)
!1107 = !DILocation(line: 481, column: 20, scope: !1077, atomGroup: 40, atomRank: 2)
!1108 = !DILocation(line: 481, column: 17, scope: !1077, atomGroup: 40, atomRank: 1)
!1109 = !DILocation(line: 482, column: 17, scope: !1077, atomGroup: 43, atomRank: 1)
!1110 = !DILocation(line: 0, scope: !622, inlinedAt: !1111)
!1111 = distinct !DILocation(line: 483, column: 13, scope: !1077)
!1112 = !DILocation(line: 284, column: 26, scope: !622, inlinedAt: !1111)
!1113 = !DILocation(line: 284, column: 18, scope: !622, inlinedAt: !1111)
!1114 = !DILocation(line: 284, column: 47, scope: !622, inlinedAt: !1111)
!1115 = !DILocation(line: 284, column: 31, scope: !622, inlinedAt: !1111, atomGroup: 1, atomRank: 2)
!1116 = !DILocation(line: 284, column: 16, scope: !622, inlinedAt: !1111, atomGroup: 1, atomRank: 1)
!1117 = !DILocation(line: 285, column: 43, scope: !622, inlinedAt: !1111, atomGroup: 2, atomRank: 2)
!1118 = !DILocation(line: 285, column: 5, scope: !622, inlinedAt: !1111)
!1119 = !DILocation(line: 285, column: 16, scope: !622, inlinedAt: !1111, atomGroup: 2, atomRank: 1)
!1120 = !DILocation(line: 286, column: 9, scope: !622, inlinedAt: !1111, atomGroup: 3, atomRank: 2)
!1121 = !DILocation(line: 471, column: 38, scope: !1078, atomGroup: 47, atomRank: 2)
!1122 = !DILocation(line: 471, column: 27, scope: !1078, atomGroup: 25, atomRank: 1)
!1123 = !DILocation(line: 471, column: 9, scope: !1047, atomGroup: 26, atomRank: 1)
!1124 = distinct !{!1124, !1125, !1126}
!1125 = !DILocation(line: 471, column: 9, scope: !1047)
!1126 = !DILocation(line: 486, column: 9, scope: !1047)
!1127 = !DILocation(line: 0, scope: !1047)
!1128 = !DILocation(line: 262, column: 45, scope: !568, inlinedAt: !1129)
!1129 = distinct !DILocation(line: 489, column: 5, scope: !997)
!1130 = !DILocation(line: 0, scope: !568, inlinedAt: !1129)
!1131 = !DILocation(line: 262, column: 19, scope: !568, inlinedAt: !1129)
!1132 = !DILocation(line: 262, column: 5, scope: !568, inlinedAt: !1129)
!1133 = !DILocation(line: 490, column: 1, scope: !997)
!1134 = !DILocation(line: 490, column: 1, scope: !997, atomGroup: 51, atomRank: 1)
!1135 = distinct !DISubprogram(name: "StgHaze_DrawView", scope: !51, file: !51, line: 493, type: !551, scopeLine: 493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1136, keyInstructions: true)
!1136 = !{!1137, !1138, !1139}
!1137 = !DILocalVariable(name: "split", arg: 1, scope: !1135, file: !51, line: 493, type: !6)
!1138 = !DILocalVariable(name: "view", arg: 2, scope: !1135, file: !51, line: 493, type: !6)
!1139 = !DILocalVariable(name: "haze", scope: !1135, file: !51, line: 494, type: !742)
!1140 = !DILocation(line: 0, scope: !1135)
!1141 = !DILocation(line: 494, column: 38, scope: !1135)
!1142 = !DILocation(line: 494, column: 38, scope: !1135, atomGroup: 1, atomRank: 2)
!1143 = !DILocation(line: 496, column: 24, scope: !1135)
!1144 = !DILocation(line: 496, column: 5, scope: !1135)
!1145 = !DILocation(line: 497, column: 11, scope: !1146)
!1146 = distinct !DILexicalBlock(scope: !1135, file: !51, line: 497, column: 9)
!1147 = !DILocation(line: 497, column: 29, scope: !1146)
!1148 = !DILocation(line: 497, column: 35, scope: !1146)
!1149 = !DILocation(line: 497, column: 35, scope: !1146, atomGroup: 2, atomRank: 2)
!1150 = !DILocation(line: 497, column: 9, scope: !1146, atomGroup: 2, atomRank: 1)
!1151 = !DILocation(line: 498, column: 9, scope: !1152)
!1152 = distinct !DILexicalBlock(scope: !1146, file: !51, line: 497, column: 45)
!1153 = !DILocation(line: 499, column: 5, scope: !1152)
!1154 = !DILocation(line: 500, column: 5, scope: !1135)
!1155 = !DILocation(line: 501, column: 1, scope: !1135, atomGroup: 3, atomRank: 1)
!1156 = !DISubprogram(name: "Battle_GetWork", scope: !1157, file: !1157, line: 263, type: !1158, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1157 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!1158 = !DISubroutineType(types: !1159)
!1159 = !{!1160}
!1160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1161, size: 64)
!1161 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !1157, line: 260, baseType: !1162)
!1162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !1157, line: 252, size: 53248, elements: !1163)
!1163 = !{!1164, !1257, !1266, !1294, !1310, !1311, !1312}
!1164 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !1162, file: !1157, line: 253, baseType: !1165, size: 11584)
!1165 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !1157, line: 210, baseType: !1166)
!1166 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !1157, line: 201, size: 11584, elements: !1167)
!1167 = !{!1168, !1170, !1171, !1184, !1197, !1198, !1255, !1256}
!1168 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !1166, file: !1157, line: 202, baseType: !1169, size: 32)
!1169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 32, elements: !29)
!1170 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !1166, file: !1157, line: 203, baseType: !6, size: 32, offset: 32)
!1171 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1166, file: !1157, line: 204, baseType: !1172, size: 288, offset: 64)
!1172 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !1157, line: 189, baseType: !1173)
!1173 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !1157, line: 179, size: 288, elements: !1174)
!1174 = !{!1175, !1176, !1177, !1178, !1179, !1180, !1181, !1182, !1183}
!1175 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1173, file: !1157, line: 180, baseType: !6, size: 32)
!1176 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !1173, file: !1157, line: 181, baseType: !6, size: 32, offset: 32)
!1177 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !1173, file: !1157, line: 182, baseType: !6, size: 32, offset: 64)
!1178 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !1173, file: !1157, line: 183, baseType: !6, size: 32, offset: 96)
!1179 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1173, file: !1157, line: 184, baseType: !6, size: 32, offset: 128)
!1180 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !1173, file: !1157, line: 185, baseType: !6, size: 32, offset: 160)
!1181 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1173, file: !1157, line: 186, baseType: !6, size: 32, offset: 192)
!1182 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !1173, file: !1157, line: 187, baseType: !6, size: 32, offset: 224)
!1183 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !1173, file: !1157, line: 188, baseType: !6, size: 32, offset: 256)
!1184 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !1166, file: !1157, line: 205, baseType: !1185, size: 1152, offset: 352)
!1185 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !1157, line: 198, baseType: !1186)
!1186 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !1157, line: 192, size: 1152, elements: !1187)
!1187 = !{!1188, !1189, !1191, !1192, !1193}
!1188 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !1186, file: !1157, line: 193, baseType: !6, size: 32)
!1189 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !1186, file: !1157, line: 194, baseType: !1190, size: 64, offset: 32)
!1190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 64, elements: !23)
!1191 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !1186, file: !1157, line: 195, baseType: !1190, size: 64, offset: 96)
!1192 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1186, file: !1157, line: 196, baseType: !6, size: 32, offset: 160)
!1193 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1186, file: !1157, line: 197, baseType: !1194, size: 960, offset: 192)
!1194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 960, elements: !1195)
!1195 = !{!1196}
!1196 = !DISubrange(count: 120)
!1197 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1166, file: !1157, line: 206, baseType: !6, size: 32, offset: 1504)
!1198 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !1166, file: !1157, line: 207, baseType: !1199, size: 9984, offset: 1536)
!1199 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1200, size: 9984, elements: !23)
!1200 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !1157, line: 176, baseType: !1201)
!1201 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !1157, line: 162, size: 4992, elements: !1202)
!1202 = !{!1203, !1204, !1233, !1234, !1235, !1236, !1237, !1238, !1239, !1245, !1252, !1253, !1254}
!1203 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !1201, file: !1157, line: 163, baseType: !6, size: 32)
!1204 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1201, file: !1157, line: 164, baseType: !1205, size: 4000, offset: 32)
!1205 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1206, size: 4000, elements: !1231)
!1206 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !1157, line: 147, baseType: !1207)
!1207 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !1157, line: 132, size: 800, elements: !1208)
!1208 = !{!1209, !1210, !1211, !1212, !1213, !1214, !1222, !1224, !1225, !1227, !1229}
!1209 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1207, file: !1157, line: 133, baseType: !6, size: 32)
!1210 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1207, file: !1157, line: 134, baseType: !6, size: 32, offset: 32)
!1211 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1207, file: !1157, line: 135, baseType: !6, size: 32, offset: 64)
!1212 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1207, file: !1157, line: 136, baseType: !6, size: 32, offset: 96)
!1213 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1207, file: !1157, line: 137, baseType: !3, size: 32, offset: 128)
!1214 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1207, file: !1157, line: 138, baseType: !1215, size: 128, offset: 160)
!1215 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !1157, line: 129, baseType: !1216)
!1216 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !1157, line: 127, size: 128, elements: !1217)
!1217 = !{!1218}
!1218 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1216, file: !1157, line: 128, baseType: !1219, size: 128)
!1219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !361, size: 128, elements: !1220)
!1220 = !{!1221}
!1221 = !DISubrange(count: 8)
!1222 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !1207, file: !1157, line: 139, baseType: !1223, size: 256, offset: 288)
!1223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 256, elements: !1220)
!1224 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1207, file: !1157, line: 141, baseType: !6, size: 32, offset: 544)
!1225 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !1207, file: !1157, line: 143, baseType: !1226, size: 128, offset: 576)
!1226 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 128, elements: !29)
!1227 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1207, file: !1157, line: 144, baseType: !1228, size: 32, offset: 704)
!1228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!1229 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !1207, file: !1157, line: 146, baseType: !1230, size: 64, offset: 736)
!1230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1228, size: 64, elements: !23)
!1231 = !{!1232}
!1232 = !DISubrange(count: 5)
!1233 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !1201, file: !1157, line: 165, baseType: !6, size: 32, offset: 4032)
!1234 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !1201, file: !1157, line: 166, baseType: !6, size: 32, offset: 4064)
!1235 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !1201, file: !1157, line: 167, baseType: !6, size: 32, offset: 4096)
!1236 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1201, file: !1157, line: 168, baseType: !6, size: 32, offset: 4128)
!1237 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !1201, file: !1157, line: 169, baseType: !6, size: 32, offset: 4160)
!1238 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !1201, file: !1157, line: 170, baseType: !6, size: 32, offset: 4192)
!1239 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !1201, file: !1157, line: 171, baseType: !1240, size: 512, offset: 4224)
!1240 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !1157, line: 159, baseType: !1241)
!1241 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !1157, line: 157, size: 512, elements: !1242)
!1242 = !{!1243}
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1241, file: !1157, line: 158, baseType: !1244, size: 512)
!1244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 512, elements: !1220)
!1245 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !1201, file: !1157, line: 172, baseType: !1246, size: 96, offset: 4736)
!1246 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !1157, line: 154, baseType: !1247)
!1247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !1157, line: 150, size: 96, elements: !1248)
!1248 = !{!1249, !1250, !1251}
!1249 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1247, file: !1157, line: 151, baseType: !6, size: 32)
!1250 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1247, file: !1157, line: 152, baseType: !6, size: 32, offset: 32)
!1251 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1247, file: !1157, line: 153, baseType: !6, size: 32, offset: 64)
!1252 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !1201, file: !1157, line: 173, baseType: !1246, size: 96, offset: 4832)
!1253 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1201, file: !1157, line: 174, baseType: !6, size: 32, offset: 4928)
!1254 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !1201, file: !1157, line: 175, baseType: !6, size: 32, offset: 4960)
!1255 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !1166, file: !1157, line: 208, baseType: !6, size: 32, offset: 11520)
!1256 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !1166, file: !1157, line: 209, baseType: !6, size: 32, offset: 11552)
!1257 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !1162, file: !1157, line: 254, baseType: !1258, size: 40064, offset: 11584)
!1258 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !1157, line: 217, baseType: !1259)
!1259 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !1157, line: 213, size: 40064, elements: !1260)
!1260 = !{!1261, !1262, !1263}
!1261 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !1259, file: !1157, line: 214, baseType: !6, size: 32)
!1262 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1259, file: !1157, line: 215, baseType: !6, size: 32, offset: 32)
!1263 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1259, file: !1157, line: 216, baseType: !1264, size: 40000, offset: 64)
!1264 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1206, size: 40000, elements: !1265)
!1265 = !{!372}
!1266 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !1162, file: !1157, line: 255, baseType: !1267, size: 576, offset: 51648)
!1267 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !1157, line: 233, baseType: !1268)
!1268 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !1157, line: 221, size: 576, elements: !1269)
!1269 = !{!1270, !1271, !1272, !1273, !1274, !1275, !1276, !1277, !1278, !1280, !1293}
!1270 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1268, file: !1157, line: 222, baseType: !6, size: 32)
!1271 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1268, file: !1157, line: 223, baseType: !6, size: 32, offset: 32)
!1272 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1268, file: !1157, line: 224, baseType: !6, size: 32, offset: 64)
!1273 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1268, file: !1157, line: 225, baseType: !6, size: 32, offset: 96)
!1274 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1268, file: !1157, line: 226, baseType: !18, size: 64, offset: 128)
!1275 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1268, file: !1157, line: 227, baseType: !6, size: 32, offset: 192)
!1276 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1268, file: !1157, line: 228, baseType: !1190, size: 64, offset: 224)
!1277 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1268, file: !1157, line: 229, baseType: !1190, size: 64, offset: 288)
!1278 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1268, file: !1157, line: 230, baseType: !1279, size: 64, offset: 352)
!1279 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 64, elements: !23)
!1280 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1268, file: !1157, line: 231, baseType: !1281, size: 128, offset: 416)
!1281 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !1157, line: 124, baseType: !1282)
!1282 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !1157, line: 116, size: 128, elements: !1283)
!1283 = !{!1284, !1285, !1288, !1289, !1290, !1291, !1292}
!1284 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1282, file: !1157, line: 117, baseType: !27, size: 32)
!1285 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1282, file: !1157, line: 118, baseType: !1286, size: 16, offset: 32)
!1286 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !1287)
!1287 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1288 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1282, file: !1157, line: 119, baseType: !1286, size: 16, offset: 48)
!1289 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1282, file: !1157, line: 120, baseType: !1286, size: 16, offset: 64)
!1290 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1282, file: !1157, line: 121, baseType: !1286, size: 16, offset: 80)
!1291 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1282, file: !1157, line: 122, baseType: !1286, size: 16, offset: 96)
!1292 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1282, file: !1157, line: 123, baseType: !1286, size: 16, offset: 112)
!1293 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1268, file: !1157, line: 232, baseType: !6, size: 32, offset: 544)
!1294 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1162, file: !1157, line: 256, baseType: !1295, size: 896, offset: 52224)
!1295 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !1157, line: 249, baseType: !1296)
!1296 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !1157, line: 243, size: 896, elements: !1297)
!1297 = !{!1298, !1299, !1300, !1308, !1309}
!1298 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1296, file: !1157, line: 244, baseType: !6, size: 32)
!1299 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1296, file: !1157, line: 245, baseType: !6, size: 32, offset: 32)
!1300 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1296, file: !1157, line: 246, baseType: !1301, size: 768, offset: 64)
!1301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1302, size: 768, elements: !23)
!1302 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !1157, line: 240, baseType: !1303)
!1303 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !1157, line: 236, size: 384, elements: !1304)
!1304 = !{!1305, !1306, !1307}
!1305 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1303, file: !1157, line: 237, baseType: !22, size: 128)
!1306 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1303, file: !1157, line: 238, baseType: !22, size: 128, offset: 128)
!1307 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1303, file: !1157, line: 239, baseType: !22, size: 128, offset: 256)
!1308 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !1296, file: !1157, line: 247, baseType: !6, size: 32, offset: 832)
!1309 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !1296, file: !1157, line: 248, baseType: !6, size: 32, offset: 864)
!1310 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1162, file: !1157, line: 257, baseType: !18, size: 64, offset: 53120)
!1311 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1162, file: !1157, line: 258, baseType: !6, size: 32, offset: 53184)
!1312 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !1162, file: !1157, line: 259, baseType: !6, size: 32, offset: 53216)
!1313 = distinct !DISubprogram(name: "StgHaze_DrawAll", scope: !51, file: !51, line: 504, type: !97, scopeLine: 504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1314 = !DILocation(line: 505, column: 9, scope: !1315)
!1315 = distinct !DILexicalBlock(scope: !1313, file: !51, line: 505, column: 9)
!1316 = !DILocation(line: 505, column: 17, scope: !1315, atomGroup: 1, atomRank: 2)
!1317 = !DILocation(line: 505, column: 17, scope: !1315, atomGroup: 1, atomRank: 1)
!1318 = !DILocation(line: 0, scope: !1135, inlinedAt: !1319)
!1319 = distinct !DILocation(line: 506, column: 9, scope: !1320)
!1320 = distinct !DILexicalBlock(scope: !1315, file: !51, line: 505, column: 23)
!1321 = !DILocation(line: 494, column: 38, scope: !1135, inlinedAt: !1319)
!1322 = !DILocation(line: 496, column: 24, scope: !1135, inlinedAt: !1319)
!1323 = !DILocation(line: 496, column: 5, scope: !1135, inlinedAt: !1319)
!1324 = !DILocation(line: 497, column: 11, scope: !1146, inlinedAt: !1319)
!1325 = !DILocation(line: 497, column: 29, scope: !1146, inlinedAt: !1319)
!1326 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1319)
!1327 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1319, atomGroup: 2, atomRank: 2)
!1328 = !DILocation(line: 497, column: 9, scope: !1146, inlinedAt: !1319, atomGroup: 2, atomRank: 1)
!1329 = !DILocation(line: 498, column: 9, scope: !1152, inlinedAt: !1319)
!1330 = !DILocation(line: 499, column: 5, scope: !1152, inlinedAt: !1319)
!1331 = !DILocation(line: 500, column: 5, scope: !1135, inlinedAt: !1319)
!1332 = !DILocation(line: 507, column: 9, scope: !1320, atomGroup: 2, atomRank: 1)
!1333 = !DILocation(line: 509, column: 9, scope: !1334)
!1334 = distinct !DILexicalBlock(scope: !1313, file: !51, line: 509, column: 9)
!1335 = !DILocation(line: 509, column: 9, scope: !1334, atomGroup: 3, atomRank: 2)
!1336 = !DILocation(line: 509, column: 9, scope: !1334, atomGroup: 3, atomRank: 1)
!1337 = !DILocation(line: 510, column: 13, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1339, file: !51, line: 510, column: 13)
!1339 = distinct !DILexicalBlock(scope: !1334, file: !51, line: 509, column: 33)
!1340 = !DILocation(line: 510, column: 13, scope: !1338, atomGroup: 4, atomRank: 2)
!1341 = !DILocation(line: 510, column: 13, scope: !1338, atomGroup: 4, atomRank: 1)
!1342 = !DILocation(line: 0, scope: !1135, inlinedAt: !1343)
!1343 = distinct !DILocation(line: 511, column: 13, scope: !1344)
!1344 = distinct !DILexicalBlock(scope: !1338, file: !51, line: 510, column: 33)
!1345 = !DILocation(line: 494, column: 38, scope: !1135, inlinedAt: !1343)
!1346 = !DILocation(line: 496, column: 24, scope: !1135, inlinedAt: !1343)
!1347 = !DILocation(line: 496, column: 5, scope: !1135, inlinedAt: !1343)
!1348 = !DILocation(line: 497, column: 11, scope: !1146, inlinedAt: !1343)
!1349 = !DILocation(line: 497, column: 29, scope: !1146, inlinedAt: !1343)
!1350 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1343)
!1351 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1343, atomGroup: 2, atomRank: 2)
!1352 = !DILocation(line: 497, column: 9, scope: !1146, inlinedAt: !1343, atomGroup: 2, atomRank: 1)
!1353 = !DILocation(line: 498, column: 9, scope: !1152, inlinedAt: !1343)
!1354 = !DILocation(line: 499, column: 5, scope: !1152, inlinedAt: !1343)
!1355 = !DILocation(line: 500, column: 5, scope: !1135, inlinedAt: !1343)
!1356 = !DILocation(line: 512, column: 9, scope: !1344)
!1357 = !DILocation(line: 512, column: 20, scope: !1358)
!1358 = distinct !DILexicalBlock(scope: !1338, file: !51, line: 512, column: 20)
!1359 = !DILocation(line: 512, column: 29, scope: !1358)
!1360 = !DILocation(line: 512, column: 34, scope: !1358)
!1361 = !DILocation(line: 512, column: 40, scope: !1358, atomGroup: 5, atomRank: 2)
!1362 = !DILocation(line: 512, column: 40, scope: !1358, atomGroup: 5, atomRank: 1)
!1363 = !DILocation(line: 513, column: 47, scope: !1364)
!1364 = distinct !DILexicalBlock(scope: !1358, file: !51, line: 512, column: 46)
!1365 = !DILocation(line: 0, scope: !1135, inlinedAt: !1366)
!1366 = distinct !DILocation(line: 513, column: 13, scope: !1364)
!1367 = !DILocation(line: 494, column: 38, scope: !1135, inlinedAt: !1366)
!1368 = !DILocation(line: 494, column: 38, scope: !1135, inlinedAt: !1366, atomGroup: 1, atomRank: 2)
!1369 = !DILocation(line: 496, column: 24, scope: !1135, inlinedAt: !1366)
!1370 = !DILocation(line: 496, column: 5, scope: !1135, inlinedAt: !1366)
!1371 = !DILocation(line: 497, column: 11, scope: !1146, inlinedAt: !1366)
!1372 = !DILocation(line: 497, column: 29, scope: !1146, inlinedAt: !1366)
!1373 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1366)
!1374 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1366, atomGroup: 2, atomRank: 2)
!1375 = !DILocation(line: 497, column: 9, scope: !1146, inlinedAt: !1366, atomGroup: 2, atomRank: 1)
!1376 = !DILocation(line: 498, column: 9, scope: !1152, inlinedAt: !1366)
!1377 = !DILocation(line: 499, column: 5, scope: !1152, inlinedAt: !1366)
!1378 = !DILocation(line: 500, column: 5, scope: !1135, inlinedAt: !1366)
!1379 = !DILocation(line: 514, column: 9, scope: !1364)
!1380 = !DILocation(line: 0, scope: !1135, inlinedAt: !1381)
!1381 = distinct !DILocation(line: 515, column: 13, scope: !1382)
!1382 = distinct !DILexicalBlock(scope: !1358, file: !51, line: 514, column: 16)
!1383 = !DILocation(line: 494, column: 38, scope: !1135, inlinedAt: !1381)
!1384 = !DILocation(line: 496, column: 24, scope: !1135, inlinedAt: !1381)
!1385 = !DILocation(line: 496, column: 5, scope: !1135, inlinedAt: !1381)
!1386 = !DILocation(line: 497, column: 11, scope: !1146, inlinedAt: !1381)
!1387 = !DILocation(line: 497, column: 29, scope: !1146, inlinedAt: !1381)
!1388 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1381)
!1389 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1381, atomGroup: 2, atomRank: 2)
!1390 = !DILocation(line: 497, column: 9, scope: !1146, inlinedAt: !1381, atomGroup: 2, atomRank: 1)
!1391 = !DILocation(line: 498, column: 9, scope: !1152, inlinedAt: !1381)
!1392 = !DILocation(line: 499, column: 5, scope: !1152, inlinedAt: !1381)
!1393 = !DILocation(line: 500, column: 5, scope: !1135, inlinedAt: !1381)
!1394 = !DILocation(line: 0, scope: !1135, inlinedAt: !1395)
!1395 = distinct !DILocation(line: 516, column: 13, scope: !1382)
!1396 = !DILocation(line: 494, column: 38, scope: !1135, inlinedAt: !1395)
!1397 = !DILocation(line: 494, column: 38, scope: !1135, inlinedAt: !1395, atomGroup: 1, atomRank: 2)
!1398 = !DILocation(line: 496, column: 24, scope: !1135, inlinedAt: !1395)
!1399 = !DILocation(line: 496, column: 5, scope: !1135, inlinedAt: !1395)
!1400 = !DILocation(line: 497, column: 11, scope: !1146, inlinedAt: !1395)
!1401 = !DILocation(line: 497, column: 29, scope: !1146, inlinedAt: !1395)
!1402 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1395)
!1403 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1395, atomGroup: 2, atomRank: 2)
!1404 = !DILocation(line: 497, column: 9, scope: !1146, inlinedAt: !1395, atomGroup: 2, atomRank: 1)
!1405 = !DILocation(line: 498, column: 9, scope: !1152, inlinedAt: !1395)
!1406 = !DILocation(line: 499, column: 5, scope: !1152, inlinedAt: !1395)
!1407 = !DILocation(line: 500, column: 5, scope: !1135, inlinedAt: !1395)
!1408 = !DILocation(line: 519, column: 29, scope: !1409)
!1409 = distinct !DILexicalBlock(scope: !1334, file: !51, line: 518, column: 12)
!1410 = !DILocation(line: 519, column: 38, scope: !1409)
!1411 = !DILocation(line: 519, column: 43, scope: !1409)
!1412 = !DILocation(line: 0, scope: !1135, inlinedAt: !1413)
!1413 = distinct !DILocation(line: 519, column: 9, scope: !1409)
!1414 = !DILocation(line: 494, column: 38, scope: !1135, inlinedAt: !1413)
!1415 = !DILocation(line: 494, column: 38, scope: !1135, inlinedAt: !1413, atomGroup: 1, atomRank: 2)
!1416 = !DILocation(line: 496, column: 24, scope: !1135, inlinedAt: !1413)
!1417 = !DILocation(line: 496, column: 5, scope: !1135, inlinedAt: !1413)
!1418 = !DILocation(line: 497, column: 11, scope: !1146, inlinedAt: !1413)
!1419 = !DILocation(line: 497, column: 29, scope: !1146, inlinedAt: !1413)
!1420 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1413)
!1421 = !DILocation(line: 497, column: 35, scope: !1146, inlinedAt: !1413, atomGroup: 2, atomRank: 2)
!1422 = !DILocation(line: 497, column: 9, scope: !1146, inlinedAt: !1413, atomGroup: 2, atomRank: 1)
!1423 = !DILocation(line: 498, column: 9, scope: !1152, inlinedAt: !1413)
!1424 = !DILocation(line: 499, column: 5, scope: !1152, inlinedAt: !1413)
!1425 = !DILocation(line: 500, column: 5, scope: !1135, inlinedAt: !1413)
!1426 = !DILocation(line: 521, column: 1, scope: !1313, atomGroup: 6, atomRank: 1)
!1427 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !1157, file: !1157, line: 269, type: !1428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1428 = !DISubroutineType(types: !1429)
!1429 = !{!6}
!1430 = !DISubprogram(name: "DemoCam_IsActive", scope: !1431, file: !1431, line: 106, type: !1428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1431 = !DIFile(filename: "include/battle/btl_demo_cam.h", directory: "/src")
!1432 = distinct !DISubprogram(name: "StgHaze_SetParams", scope: !51, file: !51, line: 524, type: !1433, scopeLine: 524, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1452, keyInstructions: true)
!1433 = !DISubroutineType(types: !1434)
!1434 = !{null, !1435}
!1435 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1436, size: 64)
!1436 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgHazeParam", file: !75, line: 91, baseType: !1437)
!1437 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgHazeParam", file: !75, line: 80, size: 192, elements: !1438)
!1438 = !{!1439, !1440, !1441, !1445, !1446, !1447, !1448, !1449, !1450, !1451}
!1439 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1437, file: !75, line: 81, baseType: !6, size: 32)
!1440 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1437, file: !75, line: 82, baseType: !1169, size: 32, offset: 32)
!1441 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !1437, file: !75, line: 83, baseType: !1442, size: 48, offset: 64)
!1442 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 48, elements: !1443)
!1443 = !{!1444}
!1444 = !DISubrange(count: 6)
!1445 = !DIDerivedType(tag: DW_TAG_member, name: "cols", scope: !1437, file: !75, line: 84, baseType: !107, size: 8, offset: 112)
!1446 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !1437, file: !75, line: 85, baseType: !107, size: 8, offset: 120)
!1447 = !DIDerivedType(tag: DW_TAG_member, name: "ampX", scope: !1437, file: !75, line: 86, baseType: !107, size: 8, offset: 128)
!1448 = !DIDerivedType(tag: DW_TAG_member, name: "ampY", scope: !1437, file: !75, line: 87, baseType: !107, size: 8, offset: 136)
!1449 = !DIDerivedType(tag: DW_TAG_member, name: "period", scope: !1437, file: !75, line: 88, baseType: !107, size: 8, offset: 144)
!1450 = !DIDerivedType(tag: DW_TAG_member, name: "pad13", scope: !1437, file: !75, line: 89, baseType: !107, size: 8, offset: 152)
!1451 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !1437, file: !75, line: 90, baseType: !3, size: 32, offset: 160)
!1452 = !{!1453, !1454, !1455, !1456}
!1453 = !DILocalVariable(name: "param", arg: 1, scope: !1432, file: !51, line: 524, type: !1435)
!1454 = !DILocalVariable(name: "haze", scope: !1432, file: !51, line: 525, type: !742)
!1455 = !DILocalVariable(name: "i", scope: !1432, file: !51, line: 526, type: !6)
!1456 = !DILocalVariable(name: "key", scope: !1432, file: !51, line: 527, type: !355)
!1457 = !DILocation(line: 0, scope: !1432)
!1458 = !DILocation(line: 530, column: 15, scope: !1459, atomGroup: 2, atomRank: 2)
!1459 = distinct !DILexicalBlock(scope: !1432, file: !51, line: 530, column: 9)
!1460 = !DILocation(line: 530, column: 15, scope: !1459, atomGroup: 2, atomRank: 1)
!1461 = !DILocation(line: 529, column: 12, scope: !1432, atomGroup: 1, atomRank: 2)
!1462 = !DILocation(line: 532, column: 29, scope: !1463)
!1463 = distinct !DILexicalBlock(scope: !1464, file: !51, line: 531, column: 41)
!1464 = distinct !DILexicalBlock(scope: !1465, file: !51, line: 531, column: 9)
!1465 = distinct !DILexicalBlock(scope: !1459, file: !51, line: 530, column: 21)
!1466 = !DILocation(line: 532, column: 22, scope: !1463)
!1467 = !DILocation(line: 532, column: 13, scope: !1463)
!1468 = !DILocation(line: 533, column: 23, scope: !1463)
!1469 = !DILocation(line: 533, column: 22, scope: !1463)
!1470 = !DILocation(line: 533, column: 13, scope: !1463)
!1471 = !DILocation(line: 534, column: 23, scope: !1463)
!1472 = !DILocation(line: 534, column: 22, scope: !1463)
!1473 = !DILocation(line: 534, column: 13, scope: !1463)
!1474 = !DILocation(line: 548, column: 1, scope: !1432, atomGroup: 15, atomRank: 1)
!1475 = !DILocation(line: 537, column: 22, scope: !1476)
!1476 = distinct !DILexicalBlock(scope: !1459, file: !51, line: 536, column: 12)
!1477 = !DILocation(line: 537, column: 15, scope: !1476, atomGroup: 9, atomRank: 2)
!1478 = !DILocation(line: 539, column: 39, scope: !1479)
!1479 = distinct !DILexicalBlock(scope: !1480, file: !51, line: 538, column: 33)
!1480 = distinct !DILexicalBlock(scope: !1476, file: !51, line: 538, column: 9)
!1481 = !DILocation(line: 539, column: 32, scope: !1479)
!1482 = !DILocation(line: 539, column: 52, scope: !1479)
!1483 = !DILocation(line: 539, column: 45, scope: !1479)
!1484 = !DILocalVariable(name: "view", arg: 1, scope: !1485, file: !51, line: 551, type: !6)
!1485 = distinct !DISubprogram(name: "StgHaze_SetGrid", scope: !51, file: !51, line: 551, type: !548, scopeLine: 551, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1486, keyInstructions: true)
!1486 = !{!1484, !1487, !1488}
!1487 = !DILocalVariable(name: "cols", arg: 2, scope: !1485, file: !51, line: 551, type: !6)
!1488 = !DILocalVariable(name: "rows", arg: 3, scope: !1485, file: !51, line: 551, type: !6)
!1489 = !DILocation(line: 0, scope: !1485, inlinedAt: !1490)
!1490 = distinct !DILocation(line: 539, column: 13, scope: !1479)
!1491 = !DILocation(line: 552, column: 5, scope: !1485, inlinedAt: !1490)
!1492 = !DILocation(line: 552, column: 20, scope: !1485, inlinedAt: !1490)
!1493 = !DILocation(line: 552, column: 25, scope: !1485, inlinedAt: !1490, atomGroup: 1, atomRank: 1)
!1494 = !DILocation(line: 553, column: 5, scope: !1485, inlinedAt: !1490)
!1495 = !DILocation(line: 553, column: 20, scope: !1485, inlinedAt: !1490)
!1496 = !DILocation(line: 553, column: 25, scope: !1485, inlinedAt: !1490, atomGroup: 2, atomRank: 1)
!1497 = !DILocation(line: 540, column: 44, scope: !1479)
!1498 = !DILocation(line: 540, column: 37, scope: !1479)
!1499 = !DILocation(line: 540, column: 57, scope: !1479)
!1500 = !DILocation(line: 540, column: 50, scope: !1479)
!1501 = !DILocalVariable(name: "view", arg: 1, scope: !1502, file: !51, line: 557, type: !6)
!1502 = distinct !DISubprogram(name: "StgHaze_SetAmplitude", scope: !51, file: !51, line: 557, type: !548, scopeLine: 557, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1503, keyInstructions: true)
!1503 = !{!1501, !1504, !1505}
!1504 = !DILocalVariable(name: "ampX", arg: 2, scope: !1502, file: !51, line: 557, type: !6)
!1505 = !DILocalVariable(name: "ampY", arg: 3, scope: !1502, file: !51, line: 557, type: !6)
!1506 = !DILocation(line: 0, scope: !1502, inlinedAt: !1507)
!1507 = distinct !DILocation(line: 540, column: 13, scope: !1479)
!1508 = !DILocation(line: 558, column: 5, scope: !1502, inlinedAt: !1507)
!1509 = !DILocation(line: 558, column: 20, scope: !1502, inlinedAt: !1507)
!1510 = !DILocation(line: 558, column: 25, scope: !1502, inlinedAt: !1507, atomGroup: 1, atomRank: 1)
!1511 = !DILocation(line: 559, column: 5, scope: !1502, inlinedAt: !1507)
!1512 = !DILocation(line: 559, column: 20, scope: !1502, inlinedAt: !1507)
!1513 = !DILocation(line: 559, column: 25, scope: !1502, inlinedAt: !1507, atomGroup: 2, atomRank: 1)
!1514 = !DILocation(line: 541, column: 33, scope: !1479)
!1515 = !DILocalVariable(name: "view", arg: 1, scope: !1516, file: !51, line: 563, type: !6)
!1516 = distinct !DISubprogram(name: "StgHaze_SetColor", scope: !51, file: !51, line: 563, type: !1517, scopeLine: 563, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1519, keyInstructions: true)
!1517 = !DISubroutineType(types: !1518)
!1518 = !{null, !6, !6, !6, !6, !6}
!1519 = !{!1515, !1520, !1521, !1522, !1523}
!1520 = !DILocalVariable(name: "r", arg: 2, scope: !1516, file: !51, line: 563, type: !6)
!1521 = !DILocalVariable(name: "g", arg: 3, scope: !1516, file: !51, line: 563, type: !6)
!1522 = !DILocalVariable(name: "b", arg: 4, scope: !1516, file: !51, line: 563, type: !6)
!1523 = !DILocalVariable(name: "a", arg: 5, scope: !1516, file: !51, line: 563, type: !6)
!1524 = !DILocation(line: 0, scope: !1516, inlinedAt: !1525)
!1525 = distinct !DILocation(line: 541, column: 13, scope: !1479)
!1526 = !DILocation(line: 564, column: 5, scope: !1516, inlinedAt: !1525)
!1527 = !DILocation(line: 564, column: 20, scope: !1516, inlinedAt: !1525)
!1528 = !DILocation(line: 564, column: 26, scope: !1516, inlinedAt: !1525, atomGroup: 1, atomRank: 1)
!1529 = !DILocation(line: 542, column: 40, scope: !1479)
!1530 = !DILocation(line: 542, column: 33, scope: !1479)
!1531 = !DILocation(line: 542, column: 55, scope: !1479)
!1532 = !DILocalVariable(name: "view", arg: 1, scope: !1533, file: !51, line: 568, type: !6)
!1533 = distinct !DISubprogram(name: "StgHaze_SetSpeed", scope: !51, file: !51, line: 568, type: !1534, scopeLine: 568, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1536, keyInstructions: true)
!1534 = !DISubroutineType(types: !1535)
!1535 = !{null, !6, !6, !3}
!1536 = !{!1532, !1537, !1538}
!1537 = !DILocalVariable(name: "period", arg: 2, scope: !1533, file: !51, line: 568, type: !6)
!1538 = !DILocalVariable(name: "follow", arg: 3, scope: !1533, file: !51, line: 568, type: !3)
!1539 = !DILocation(line: 0, scope: !1533, inlinedAt: !1540)
!1540 = distinct !DILocation(line: 542, column: 13, scope: !1479)
!1541 = !DILocation(line: 569, column: 5, scope: !1533, inlinedAt: !1540)
!1542 = !DILocation(line: 569, column: 20, scope: !1533, inlinedAt: !1540)
!1543 = !DILocation(line: 569, column: 27, scope: !1533, inlinedAt: !1540, atomGroup: 1, atomRank: 1)
!1544 = !DILocation(line: 570, column: 5, scope: !1533, inlinedAt: !1540)
!1545 = !DILocation(line: 570, column: 20, scope: !1533, inlinedAt: !1540)
!1546 = !DILocation(line: 570, column: 27, scope: !1533, inlinedAt: !1540, atomGroup: 2, atomRank: 1)
!1547 = !DILocation(line: 543, column: 23, scope: !1479)
!1548 = !DILocation(line: 543, column: 33, scope: !1479)
!1549 = !DILocation(line: 543, column: 22, scope: !1479)
!1550 = !DILocation(line: 543, column: 51, scope: !1479)
!1551 = !DILocation(line: 543, column: 67, scope: !1479)
!1552 = !DILocation(line: 543, column: 13, scope: !1479)
!1553 = !DILocation(line: 544, column: 23, scope: !1479)
!1554 = !DILocation(line: 544, column: 22, scope: !1479)
!1555 = !DILocation(line: 544, column: 51, scope: !1479)
!1556 = !DILocation(line: 544, column: 67, scope: !1479)
!1557 = !DILocation(line: 544, column: 13, scope: !1479)
!1558 = !DILocation(line: 545, column: 23, scope: !1479)
!1559 = !DILocation(line: 545, column: 22, scope: !1479)
!1560 = !DILocation(line: 545, column: 51, scope: !1479)
!1561 = !DILocation(line: 545, column: 67, scope: !1479)
!1562 = !DILocation(line: 545, column: 13, scope: !1479)
!1563 = !DILocation(line: 552, column: 25, scope: !1485, inlinedAt: !1490, atomGroup: 211, atomRank: 1)
!1564 = !DILocation(line: 553, column: 25, scope: !1485, inlinedAt: !1490, atomGroup: 212, atomRank: 1)
!1565 = !DILocation(line: 558, column: 25, scope: !1502, inlinedAt: !1507, atomGroup: 213, atomRank: 1)
!1566 = !DILocation(line: 559, column: 25, scope: !1502, inlinedAt: !1507, atomGroup: 214, atomRank: 1)
!1567 = !DILocation(line: 564, column: 26, scope: !1516, inlinedAt: !1525, atomGroup: 215, atomRank: 1)
!1568 = !DILocation(line: 569, column: 27, scope: !1533, inlinedAt: !1540, atomGroup: 216, atomRank: 1)
!1569 = !DILocation(line: 570, column: 27, scope: !1533, inlinedAt: !1540, atomGroup: 217, atomRank: 1)
!1570 = !DISubprogram(name: "Vec4_Set", scope: !51, file: !51, line: 23, type: !1571, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1571 = !DISubroutineType(types: !1572)
!1572 = !{null, !221, !3, !3, !3, !3}
!1573 = !DILocation(line: 0, scope: !1485)
!1574 = !DILocation(line: 552, column: 5, scope: !1485)
!1575 = !DILocation(line: 552, column: 20, scope: !1485)
!1576 = !DILocation(line: 552, column: 25, scope: !1485, atomGroup: 1, atomRank: 1)
!1577 = !DILocation(line: 553, column: 5, scope: !1485)
!1578 = !DILocation(line: 553, column: 20, scope: !1485)
!1579 = !DILocation(line: 553, column: 25, scope: !1485, atomGroup: 2, atomRank: 1)
!1580 = !DILocation(line: 554, column: 1, scope: !1485, atomGroup: 3, atomRank: 1)
!1581 = !DILocation(line: 0, scope: !1502)
!1582 = !DILocation(line: 558, column: 5, scope: !1502)
!1583 = !DILocation(line: 558, column: 20, scope: !1502)
!1584 = !DILocation(line: 558, column: 25, scope: !1502, atomGroup: 1, atomRank: 1)
!1585 = !DILocation(line: 559, column: 5, scope: !1502)
!1586 = !DILocation(line: 559, column: 20, scope: !1502)
!1587 = !DILocation(line: 559, column: 25, scope: !1502, atomGroup: 2, atomRank: 1)
!1588 = !DILocation(line: 560, column: 1, scope: !1502, atomGroup: 3, atomRank: 1)
!1589 = !DILocation(line: 0, scope: !1516)
!1590 = !DILocation(line: 564, column: 35, scope: !1516)
!1591 = !DILocation(line: 564, column: 30, scope: !1516)
!1592 = !DILocation(line: 564, column: 46, scope: !1516)
!1593 = !DILocation(line: 564, column: 41, scope: !1516)
!1594 = !DILocation(line: 564, column: 58, scope: !1516)
!1595 = !DILocation(line: 564, column: 53, scope: !1516, atomGroup: 1, atomRank: 2)
!1596 = !DILocation(line: 564, column: 5, scope: !1516)
!1597 = !DILocation(line: 564, column: 20, scope: !1516)
!1598 = !DILocation(line: 564, column: 26, scope: !1516, atomGroup: 1, atomRank: 1)
!1599 = !DILocation(line: 565, column: 1, scope: !1516, atomGroup: 2, atomRank: 1)
!1600 = !DILocation(line: 0, scope: !1533)
!1601 = !DILocation(line: 569, column: 5, scope: !1533)
!1602 = !DILocation(line: 569, column: 20, scope: !1533)
!1603 = !DILocation(line: 569, column: 27, scope: !1533, atomGroup: 1, atomRank: 1)
!1604 = !DILocation(line: 570, column: 5, scope: !1533)
!1605 = !DILocation(line: 570, column: 20, scope: !1533)
!1606 = !DILocation(line: 570, column: 27, scope: !1533, atomGroup: 2, atomRank: 1)
!1607 = !DILocation(line: 571, column: 1, scope: !1533, atomGroup: 3, atomRank: 1)
!1608 = distinct !DISubprogram(name: "StgHaze_GetCurve", scope: !51, file: !51, line: 574, type: !1609, scopeLine: 574, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1611, keyInstructions: true)
!1609 = !DISubroutineType(types: !1610)
!1610 = !{!73, !6}
!1611 = !{!1612}
!1612 = !DILocalVariable(name: "view", arg: 1, scope: !1608, file: !51, line: 574, type: !6)
!1613 = !DILocation(line: 0, scope: !1608)
!1614 = !DILocation(line: 575, column: 13, scope: !1608)
!1615 = !DILocation(line: 575, column: 28, scope: !1608, atomGroup: 1, atomRank: 3)
!1616 = !DILocation(line: 575, column: 12, scope: !1608, atomGroup: 1, atomRank: 2)
!1617 = !DILocation(line: 575, column: 5, scope: !1608, atomGroup: 1, atomRank: 1)
!1618 = distinct !DISubprogram(name: "StgHaze_RebuildClut", scope: !51, file: !51, line: 579, type: !1619, scopeLine: 579, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1621, keyInstructions: true)
!1619 = !DISubroutineType(types: !1620)
!1620 = !{null, !6}
!1621 = !{!1622}
!1622 = !DILocalVariable(name: "view", arg: 1, scope: !1618, file: !51, line: 579, type: !6)
!1623 = !DILocation(line: 0, scope: !1618)
!1624 = !DILocation(line: 580, column: 25, scope: !1618)
!1625 = !DILocation(line: 580, column: 24, scope: !1618)
!1626 = !DILocation(line: 580, column: 5, scope: !1618)
!1627 = !DILocation(line: 581, column: 1, scope: !1618, atomGroup: 1, atomRank: 1)
!1628 = distinct !DISubprogram(name: "StgFx_SetDisabled", scope: !51, file: !51, line: 584, type: !1619, scopeLine: 584, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1629, keyInstructions: true)
!1629 = !{!1630}
!1630 = !DILocalVariable(name: "disabled", arg: 1, scope: !1628, file: !51, line: 584, type: !6)
!1631 = !DILocation(line: 0, scope: !1628)
!1632 = !DILocation(line: 585, column: 6, scope: !1628)
!1633 = !DILocation(line: 585, column: 13, scope: !1628, atomGroup: 1, atomRank: 1)
!1634 = !DILocation(line: 586, column: 1, scope: !1628, atomGroup: 2, atomRank: 1)
!1635 = distinct !DISubprogram(name: "StgFx_Reset", scope: !51, file: !51, line: 589, type: !97, scopeLine: 589, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1636 = !DILocation(line: 590, column: 6, scope: !1635)
!1637 = !DILocation(line: 590, column: 13, scope: !1635, atomGroup: 1, atomRank: 1)
!1638 = !DILocation(line: 336, column: 37, scope: !739, inlinedAt: !1639, atomGroup: 1, atomRank: 2)
!1639 = distinct !DILocation(line: 591, column: 5, scope: !1635)
!1640 = !DILocation(line: 0, scope: !739, inlinedAt: !1639)
!1641 = !DILocation(line: 340, column: 15, scope: !747, inlinedAt: !1639)
!1642 = !DILocation(line: 340, column: 20, scope: !747, inlinedAt: !1639, atomGroup: 5, atomRank: 1)
!1643 = !DILocation(line: 341, column: 15, scope: !747, inlinedAt: !1639)
!1644 = !DILocation(line: 341, column: 20, scope: !747, inlinedAt: !1639, atomGroup: 6, atomRank: 1)
!1645 = !DILocation(line: 342, column: 15, scope: !747, inlinedAt: !1639)
!1646 = !DILocation(line: 342, column: 20, scope: !747, inlinedAt: !1639, atomGroup: 7, atomRank: 1)
!1647 = !DILocation(line: 343, column: 15, scope: !747, inlinedAt: !1639)
!1648 = !DILocation(line: 343, column: 20, scope: !747, inlinedAt: !1639, atomGroup: 8, atomRank: 1)
!1649 = !DILocation(line: 344, column: 15, scope: !747, inlinedAt: !1639)
!1650 = !DILocation(line: 344, column: 21, scope: !747, inlinedAt: !1639, atomGroup: 9, atomRank: 1)
!1651 = !DILocation(line: 345, column: 15, scope: !747, inlinedAt: !1639)
!1652 = !DILocation(line: 345, column: 22, scope: !747, inlinedAt: !1639, atomGroup: 10, atomRank: 1)
!1653 = !DILocation(line: 346, column: 15, scope: !747, inlinedAt: !1639)
!1654 = !DILocation(line: 346, column: 21, scope: !747, inlinedAt: !1639, atomGroup: 11, atomRank: 1)
!1655 = !DILocation(line: 347, column: 15, scope: !747, inlinedAt: !1639)
!1656 = !DILocation(line: 347, column: 22, scope: !747, inlinedAt: !1639, atomGroup: 12, atomRank: 1)
!1657 = !DILocation(line: 340, column: 20, scope: !747, inlinedAt: !1639, atomGroup: 176, atomRank: 1)
!1658 = !DILocation(line: 341, column: 20, scope: !747, inlinedAt: !1639, atomGroup: 177, atomRank: 1)
!1659 = !DILocation(line: 342, column: 20, scope: !747, inlinedAt: !1639, atomGroup: 178, atomRank: 1)
!1660 = !DILocation(line: 343, column: 20, scope: !747, inlinedAt: !1639, atomGroup: 179, atomRank: 1)
!1661 = !DILocation(line: 344, column: 21, scope: !747, inlinedAt: !1639, atomGroup: 180, atomRank: 1)
!1662 = !DILocation(line: 345, column: 22, scope: !747, inlinedAt: !1639, atomGroup: 181, atomRank: 1)
!1663 = !DILocation(line: 346, column: 21, scope: !747, inlinedAt: !1639, atomGroup: 182, atomRank: 1)
!1664 = !DILocation(line: 347, column: 22, scope: !747, inlinedAt: !1639, atomGroup: 183, atomRank: 1)
!1665 = !DILocation(line: 972, column: 37, scope: !1666, inlinedAt: !1686, atomGroup: 1, atomRank: 2)
!1666 = distinct !DISubprogram(name: "StgBlur_Reset", scope: !51, file: !51, line: 971, type: !97, scopeLine: 971, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1667, keyInstructions: true)
!1667 = !{!1668, !1685}
!1668 = !DILocalVariable(name: "blur", scope: !1666, file: !51, line: 972, type: !1669)
!1669 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1670, size: 32)
!1670 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgBlur", file: !75, line: 145, baseType: !1671)
!1671 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgBlur", file: !75, line: 132, size: 640, elements: !1672)
!1672 = !{!1673, !1674, !1675, !1676, !1677, !1678, !1679, !1680, !1681, !1682, !1683, !1684}
!1673 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1671, file: !75, line: 133, baseType: !6, size: 32)
!1674 = !DIDerivedType(tag: DW_TAG_member, name: "pad4", scope: !1671, file: !75, line: 134, baseType: !91, size: 96, offset: 32)
!1675 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !1671, file: !75, line: 135, baseType: !33, size: 128, offset: 128)
!1676 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1671, file: !75, line: 136, baseType: !3, size: 32, offset: 256)
!1677 = !DIDerivedType(tag: DW_TAG_member, name: "passes", scope: !1671, file: !75, line: 137, baseType: !6, size: 32, offset: 288)
!1678 = !DIDerivedType(tag: DW_TAG_member, name: "shiftX", scope: !1671, file: !75, line: 138, baseType: !3, size: 32, offset: 320)
!1679 = !DIDerivedType(tag: DW_TAG_member, name: "shiftY", scope: !1671, file: !75, line: 139, baseType: !3, size: 32, offset: 352)
!1680 = !DIDerivedType(tag: DW_TAG_member, name: "color01", scope: !1671, file: !75, line: 140, baseType: !18, size: 64, offset: 384)
!1681 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !1671, file: !75, line: 141, baseType: !27, size: 32, offset: 448)
!1682 = !DIDerivedType(tag: DW_TAG_member, name: "color3", scope: !1671, file: !75, line: 142, baseType: !27, size: 32, offset: 480)
!1683 = !DIDerivedType(tag: DW_TAG_member, name: "screenSpace", scope: !1671, file: !75, line: 143, baseType: !6, size: 32, offset: 512)
!1684 = !DIDerivedType(tag: DW_TAG_member, name: "pad44", scope: !1671, file: !75, line: 144, baseType: !91, size: 96, offset: 544)
!1685 = !DILocalVariable(name: "i", scope: !1666, file: !51, line: 973, type: !6)
!1686 = distinct !DILocation(line: 592, column: 5, scope: !1635)
!1687 = !DILocation(line: 0, scope: !1666, inlinedAt: !1686)
!1688 = !DILocation(line: 976, column: 20, scope: !1689, inlinedAt: !1686, atomGroup: 5, atomRank: 1)
!1689 = distinct !DILexicalBlock(scope: !1690, file: !51, line: 975, column: 29)
!1690 = distinct !DILexicalBlock(scope: !1666, file: !51, line: 975, column: 5)
!1691 = !DILocation(line: 977, column: 25, scope: !1689, inlinedAt: !1686)
!1692 = !DILocation(line: 977, column: 18, scope: !1689, inlinedAt: !1686)
!1693 = !DILocation(line: 977, column: 9, scope: !1689, inlinedAt: !1686)
!1694 = !DILocation(line: 978, column: 15, scope: !1689, inlinedAt: !1686)
!1695 = !DILocation(line: 978, column: 22, scope: !1689, inlinedAt: !1686, atomGroup: 6, atomRank: 1)
!1696 = !DILocation(line: 979, column: 15, scope: !1689, inlinedAt: !1686)
!1697 = !DILocation(line: 979, column: 21, scope: !1689, inlinedAt: !1686, atomGroup: 7, atomRank: 1)
!1698 = !DILocation(line: 980, column: 15, scope: !1689, inlinedAt: !1686)
!1699 = !DILocation(line: 980, column: 22, scope: !1689, inlinedAt: !1686, atomGroup: 8, atomRank: 1)
!1700 = !DILocation(line: 981, column: 15, scope: !1689, inlinedAt: !1686)
!1701 = !DILocation(line: 981, column: 22, scope: !1689, inlinedAt: !1686, atomGroup: 9, atomRank: 1)
!1702 = !DILocation(line: 982, column: 15, scope: !1689, inlinedAt: !1686)
!1703 = !DILocation(line: 982, column: 27, scope: !1689, inlinedAt: !1686, atomGroup: 10, atomRank: 1)
!1704 = !DILocation(line: 983, column: 13, scope: !1689, inlinedAt: !1686, atomGroup: 11, atomRank: 2)
!1705 = !DILocalVariable(name: "view", arg: 1, scope: !1706, file: !51, line: 1266, type: !6)
!1706 = distinct !DISubprogram(name: "StgBlur_SetColor0Rgba", scope: !51, file: !51, line: 1266, type: !1707, scopeLine: 1266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1709, keyInstructions: true)
!1707 = !DISubroutineType(types: !1708)
!1708 = !{null, !6, !107, !107, !107, !107}
!1709 = !{!1705, !1710, !1711, !1712, !1713}
!1710 = !DILocalVariable(name: "r", arg: 2, scope: !1706, file: !51, line: 1266, type: !107)
!1711 = !DILocalVariable(name: "g", arg: 3, scope: !1706, file: !51, line: 1266, type: !107)
!1712 = !DILocalVariable(name: "b", arg: 4, scope: !1706, file: !51, line: 1266, type: !107)
!1713 = !DILocalVariable(name: "a", arg: 5, scope: !1706, file: !51, line: 1266, type: !107)
!1714 = !DILocation(line: 0, scope: !1706, inlinedAt: !1715)
!1715 = distinct !DILocation(line: 984, column: 9, scope: !1689, inlinedAt: !1686)
!1716 = !DILocalVariable(name: "view", arg: 1, scope: !1717, file: !51, line: 1271, type: !6)
!1717 = distinct !DISubprogram(name: "StgBlur_SetColor0", scope: !51, file: !51, line: 1271, type: !1718, scopeLine: 1271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1720, keyInstructions: true)
!1718 = !DISubroutineType(types: !1719)
!1719 = !{null, !6, !27}
!1720 = !{!1716, !1721}
!1721 = !DILocalVariable(name: "rgba", arg: 2, scope: !1717, file: !51, line: 1271, type: !27)
!1722 = !DILocation(line: 0, scope: !1717, inlinedAt: !1723)
!1723 = distinct !DILocation(line: 1267, column: 5, scope: !1706, inlinedAt: !1715)
!1724 = !DILocation(line: 1272, column: 30, scope: !1717, inlinedAt: !1723)
!1725 = !DILocation(line: 1272, column: 45, scope: !1717, inlinedAt: !1723)
!1726 = !DILocation(line: 1272, column: 53, scope: !1717, inlinedAt: !1723, atomGroup: 1, atomRank: 1)
!1727 = !DILocalVariable(name: "view", arg: 1, scope: !1728, file: !51, line: 1276, type: !6)
!1728 = distinct !DISubprogram(name: "StgBlur_SetColor1Rgba", scope: !51, file: !51, line: 1276, type: !1707, scopeLine: 1276, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1729, keyInstructions: true)
!1729 = !{!1727, !1730, !1731, !1732, !1733}
!1730 = !DILocalVariable(name: "r", arg: 2, scope: !1728, file: !51, line: 1276, type: !107)
!1731 = !DILocalVariable(name: "g", arg: 3, scope: !1728, file: !51, line: 1276, type: !107)
!1732 = !DILocalVariable(name: "b", arg: 4, scope: !1728, file: !51, line: 1276, type: !107)
!1733 = !DILocalVariable(name: "a", arg: 5, scope: !1728, file: !51, line: 1276, type: !107)
!1734 = !DILocation(line: 0, scope: !1728, inlinedAt: !1735)
!1735 = distinct !DILocation(line: 985, column: 9, scope: !1689, inlinedAt: !1686)
!1736 = !DILocalVariable(name: "view", arg: 1, scope: !1737, file: !51, line: 1281, type: !6)
!1737 = distinct !DISubprogram(name: "StgBlur_SetColor1", scope: !51, file: !51, line: 1281, type: !1718, scopeLine: 1281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1738, keyInstructions: true)
!1738 = !{!1736, !1739}
!1739 = !DILocalVariable(name: "rgba", arg: 2, scope: !1737, file: !51, line: 1281, type: !27)
!1740 = !DILocation(line: 0, scope: !1737, inlinedAt: !1741)
!1741 = distinct !DILocation(line: 1277, column: 5, scope: !1728, inlinedAt: !1735)
!1742 = !DILocation(line: 1282, column: 30, scope: !1737, inlinedAt: !1741)
!1743 = !DILocation(line: 1282, column: 5, scope: !1737, inlinedAt: !1741)
!1744 = !DILocation(line: 1282, column: 57, scope: !1737, inlinedAt: !1741, atomGroup: 1, atomRank: 1)
!1745 = !DILocalVariable(name: "view", arg: 1, scope: !1746, file: !51, line: 1286, type: !6)
!1746 = distinct !DISubprogram(name: "StgBlur_SetColor2Rgba", scope: !51, file: !51, line: 1286, type: !1707, scopeLine: 1286, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1747, keyInstructions: true)
!1747 = !{!1745, !1748, !1749, !1750, !1751}
!1748 = !DILocalVariable(name: "r", arg: 2, scope: !1746, file: !51, line: 1286, type: !107)
!1749 = !DILocalVariable(name: "g", arg: 3, scope: !1746, file: !51, line: 1286, type: !107)
!1750 = !DILocalVariable(name: "b", arg: 4, scope: !1746, file: !51, line: 1286, type: !107)
!1751 = !DILocalVariable(name: "a", arg: 5, scope: !1746, file: !51, line: 1286, type: !107)
!1752 = !DILocation(line: 0, scope: !1746, inlinedAt: !1753)
!1753 = distinct !DILocation(line: 986, column: 9, scope: !1689, inlinedAt: !1686)
!1754 = !DILocalVariable(name: "view", arg: 1, scope: !1755, file: !51, line: 1291, type: !6)
!1755 = distinct !DISubprogram(name: "StgBlur_SetColor2", scope: !51, file: !51, line: 1291, type: !1718, scopeLine: 1291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1756, keyInstructions: true)
!1756 = !{!1754, !1757}
!1757 = !DILocalVariable(name: "rgba", arg: 2, scope: !1755, file: !51, line: 1291, type: !27)
!1758 = !DILocation(line: 0, scope: !1755, inlinedAt: !1759)
!1759 = distinct !DILocation(line: 1287, column: 5, scope: !1746, inlinedAt: !1753)
!1760 = !DILocation(line: 1292, column: 5, scope: !1755, inlinedAt: !1759)
!1761 = !DILocation(line: 1292, column: 20, scope: !1755, inlinedAt: !1759)
!1762 = !DILocation(line: 1292, column: 27, scope: !1755, inlinedAt: !1759, atomGroup: 1, atomRank: 1)
!1763 = !DILocalVariable(name: "view", arg: 1, scope: !1764, file: !51, line: 1296, type: !6)
!1764 = distinct !DISubprogram(name: "StgBlur_SetColor3Rgba", scope: !51, file: !51, line: 1296, type: !1707, scopeLine: 1296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1765, keyInstructions: true)
!1765 = !{!1763, !1766, !1767, !1768, !1769}
!1766 = !DILocalVariable(name: "r", arg: 2, scope: !1764, file: !51, line: 1296, type: !107)
!1767 = !DILocalVariable(name: "g", arg: 3, scope: !1764, file: !51, line: 1296, type: !107)
!1768 = !DILocalVariable(name: "b", arg: 4, scope: !1764, file: !51, line: 1296, type: !107)
!1769 = !DILocalVariable(name: "a", arg: 5, scope: !1764, file: !51, line: 1296, type: !107)
!1770 = !DILocation(line: 0, scope: !1764, inlinedAt: !1771)
!1771 = distinct !DILocation(line: 987, column: 9, scope: !1689, inlinedAt: !1686)
!1772 = !DILocalVariable(name: "view", arg: 1, scope: !1773, file: !51, line: 1301, type: !6)
!1773 = distinct !DISubprogram(name: "StgBlur_SetColor3", scope: !51, file: !51, line: 1301, type: !1718, scopeLine: 1301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1774, keyInstructions: true)
!1774 = !{!1772, !1775}
!1775 = !DILocalVariable(name: "rgba", arg: 2, scope: !1773, file: !51, line: 1301, type: !27)
!1776 = !DILocation(line: 0, scope: !1773, inlinedAt: !1777)
!1777 = distinct !DILocation(line: 1297, column: 5, scope: !1764, inlinedAt: !1771)
!1778 = !DILocation(line: 1302, column: 5, scope: !1773, inlinedAt: !1777)
!1779 = !DILocation(line: 1302, column: 20, scope: !1773, inlinedAt: !1777)
!1780 = !DILocation(line: 1302, column: 27, scope: !1773, inlinedAt: !1777, atomGroup: 1, atomRank: 1)
!1781 = !DILocation(line: 976, column: 20, scope: !1689, inlinedAt: !1686, atomGroup: 227, atomRank: 1)
!1782 = !DILocation(line: 978, column: 22, scope: !1689, inlinedAt: !1686, atomGroup: 228, atomRank: 1)
!1783 = !DILocation(line: 979, column: 21, scope: !1689, inlinedAt: !1686, atomGroup: 229, atomRank: 1)
!1784 = !DILocation(line: 980, column: 22, scope: !1689, inlinedAt: !1686, atomGroup: 230, atomRank: 1)
!1785 = !DILocation(line: 981, column: 22, scope: !1689, inlinedAt: !1686, atomGroup: 231, atomRank: 1)
!1786 = !DILocation(line: 982, column: 27, scope: !1689, inlinedAt: !1686, atomGroup: 232, atomRank: 1)
!1787 = !DILocation(line: 1272, column: 53, scope: !1717, inlinedAt: !1723, atomGroup: 234, atomRank: 1)
!1788 = !DILocation(line: 1282, column: 57, scope: !1737, inlinedAt: !1741, atomGroup: 235, atomRank: 1)
!1789 = !DILocation(line: 1292, column: 27, scope: !1755, inlinedAt: !1759, atomGroup: 236, atomRank: 1)
!1790 = !DILocation(line: 1302, column: 27, scope: !1773, inlinedAt: !1777, atomGroup: 237, atomRank: 1)
!1791 = !DILocation(line: 593, column: 5, scope: !1635)
!1792 = !DILocation(line: 594, column: 5, scope: !1635)
!1793 = !DILocation(line: 595, column: 5, scope: !1635)
!1794 = !DILocation(line: 596, column: 5, scope: !1635)
!1795 = !DILocation(line: 597, column: 5, scope: !1635)
!1796 = !DILocation(line: 598, column: 5, scope: !1635)
!1797 = !DILocalVariable(name: "work", scope: !1798, file: !51, line: 719, type: !1828)
!1798 = distinct !DISubprogram(name: "StgTint_Reset", scope: !51, file: !51, line: 718, type: !97, scopeLine: 718, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1799, keyInstructions: true)
!1799 = !{!1797, !1800, !1801}
!1800 = !DILocalVariable(name: "i", scope: !1798, file: !51, line: 720, type: !6)
!1801 = !DILocalVariable(name: "tint", scope: !1802, file: !51, line: 724, type: !1804)
!1802 = distinct !DILexicalBlock(scope: !1803, file: !51, line: 723, column: 29)
!1803 = distinct !DILexicalBlock(scope: !1798, file: !51, line: 723, column: 5)
!1804 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1805, size: 32)
!1805 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgTint", file: !75, line: 115, baseType: !1806)
!1806 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgTint", file: !75, line: 107, size: 768, elements: !1807)
!1807 = !{!1808, !1809, !1810, !1811, !1812, !1823, !1824}
!1808 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1806, file: !75, line: 108, baseType: !33, size: 128)
!1809 = !DIDerivedType(tag: DW_TAG_member, name: "from", scope: !1806, file: !75, line: 109, baseType: !33, size: 128, offset: 128)
!1810 = !DIDerivedType(tag: DW_TAG_member, name: "to", scope: !1806, file: !75, line: 110, baseType: !33, size: 128, offset: 256)
!1811 = !DIDerivedType(tag: DW_TAG_member, name: "delta", scope: !1806, file: !75, line: 111, baseType: !33, size: 128, offset: 384)
!1812 = !DIDerivedType(tag: DW_TAG_member, name: "ramp", scope: !1806, file: !75, line: 112, baseType: !1813, size: 192, offset: 512)
!1813 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !1814, line: 37, baseType: !1815)
!1814 = !DIFile(filename: "include/sys/ramp.h", directory: "/src")
!1815 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !1814, line: 30, size: 192, elements: !1816)
!1816 = !{!1817, !1818, !1819, !1820, !1821, !1822}
!1817 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1815, file: !1814, line: 31, baseType: !6, size: 32)
!1818 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1815, file: !1814, line: 32, baseType: !6, size: 32, offset: 32)
!1819 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1815, file: !1814, line: 33, baseType: !3, size: 32, offset: 64)
!1820 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !1815, file: !1814, line: 34, baseType: !3, size: 32, offset: 96)
!1821 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1815, file: !1814, line: 35, baseType: !3, size: 32, offset: 128)
!1822 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !1815, file: !1814, line: 36, baseType: !3, size: 32, offset: 160)
!1823 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1806, file: !75, line: 113, baseType: !107, size: 8, offset: 704)
!1824 = !DIDerivedType(tag: DW_TAG_member, name: "pad59", scope: !1806, file: !75, line: 114, baseType: !1825, size: 56, offset: 712)
!1825 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 56, elements: !1826)
!1826 = !{!1827}
!1827 = !DISubrange(count: 7)
!1828 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1829, size: 32)
!1829 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgTintWork", file: !75, line: 123, baseType: !1830)
!1830 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgTintWork", file: !75, line: 119, size: 3200, elements: !1831)
!1831 = !{!1832, !1834, !1835}
!1832 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !1830, file: !75, line: 120, baseType: !1833, size: 3072)
!1833 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1805, size: 3072, elements: !29)
!1834 = !DIDerivedType(tag: DW_TAG_member, name: "unk180", scope: !1830, file: !75, line: 121, baseType: !6, size: 32, offset: 3072)
!1835 = !DIDerivedType(tag: DW_TAG_member, name: "pad184", scope: !1830, file: !75, line: 122, baseType: !91, size: 96, offset: 3104)
!1836 = !DILocation(line: 0, scope: !1798, inlinedAt: !1837)
!1837 = distinct !DILocation(line: 599, column: 5, scope: !1635)
!1838 = !DILocation(line: 722, column: 18, scope: !1798, inlinedAt: !1837, atomGroup: 2, atomRank: 1)
!1839 = !DILocation(line: 0, scope: !1802, inlinedAt: !1837)
!1840 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !1837, atomGroup: 7, atomRank: 1)
!1841 = !DILocation(line: 727, column: 9, scope: !1802, inlinedAt: !1837)
!1842 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !1837, atomGroup: 244, atomRank: 1)
!1843 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !1837, atomGroup: 249, atomRank: 1)
!1844 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !1837, atomGroup: 254, atomRank: 1)
!1845 = !DILocation(line: 600, column: 23, scope: !1635)
!1846 = !DILocation(line: 600, column: 5, scope: !1635)
!1847 = !DILocation(line: 601, column: 22, scope: !1635)
!1848 = !DILocation(line: 601, column: 5, scope: !1635)
!1849 = !DILocation(line: 602, column: 5, scope: !1635)
!1850 = !DILocation(line: 603, column: 5, scope: !1635)
!1851 = !DILocation(line: 604, column: 5, scope: !1635)
!1852 = !DILocation(line: 605, column: 1, scope: !1635, atomGroup: 2, atomRank: 1)
!1853 = !DILocation(line: 972, column: 37, scope: !1666, atomGroup: 1, atomRank: 2)
!1854 = !DILocation(line: 0, scope: !1666)
!1855 = !DILocation(line: 976, column: 20, scope: !1689, atomGroup: 5, atomRank: 1)
!1856 = !DILocation(line: 977, column: 25, scope: !1689)
!1857 = !DILocation(line: 977, column: 18, scope: !1689)
!1858 = !DILocation(line: 977, column: 9, scope: !1689)
!1859 = !DILocation(line: 978, column: 15, scope: !1689)
!1860 = !DILocation(line: 978, column: 22, scope: !1689, atomGroup: 6, atomRank: 1)
!1861 = !DILocation(line: 979, column: 15, scope: !1689)
!1862 = !DILocation(line: 979, column: 21, scope: !1689, atomGroup: 7, atomRank: 1)
!1863 = !DILocation(line: 980, column: 15, scope: !1689)
!1864 = !DILocation(line: 980, column: 22, scope: !1689, atomGroup: 8, atomRank: 1)
!1865 = !DILocation(line: 981, column: 15, scope: !1689)
!1866 = !DILocation(line: 981, column: 22, scope: !1689, atomGroup: 9, atomRank: 1)
!1867 = !DILocation(line: 982, column: 15, scope: !1689)
!1868 = !DILocation(line: 982, column: 27, scope: !1689, atomGroup: 10, atomRank: 1)
!1869 = !DILocation(line: 983, column: 13, scope: !1689, atomGroup: 11, atomRank: 2)
!1870 = !DILocation(line: 0, scope: !1706, inlinedAt: !1871)
!1871 = distinct !DILocation(line: 984, column: 9, scope: !1689)
!1872 = !DILocation(line: 0, scope: !1717, inlinedAt: !1873)
!1873 = distinct !DILocation(line: 1267, column: 5, scope: !1706, inlinedAt: !1871)
!1874 = !DILocation(line: 1272, column: 30, scope: !1717, inlinedAt: !1873)
!1875 = !DILocation(line: 1272, column: 45, scope: !1717, inlinedAt: !1873)
!1876 = !DILocation(line: 1272, column: 53, scope: !1717, inlinedAt: !1873, atomGroup: 1, atomRank: 1)
!1877 = !DILocation(line: 0, scope: !1728, inlinedAt: !1878)
!1878 = distinct !DILocation(line: 985, column: 9, scope: !1689)
!1879 = !DILocation(line: 0, scope: !1737, inlinedAt: !1880)
!1880 = distinct !DILocation(line: 1277, column: 5, scope: !1728, inlinedAt: !1878)
!1881 = !DILocation(line: 1282, column: 30, scope: !1737, inlinedAt: !1880)
!1882 = !DILocation(line: 1282, column: 5, scope: !1737, inlinedAt: !1880)
!1883 = !DILocation(line: 1282, column: 57, scope: !1737, inlinedAt: !1880, atomGroup: 1, atomRank: 1)
!1884 = !DILocation(line: 0, scope: !1746, inlinedAt: !1885)
!1885 = distinct !DILocation(line: 986, column: 9, scope: !1689)
!1886 = !DILocation(line: 0, scope: !1755, inlinedAt: !1887)
!1887 = distinct !DILocation(line: 1287, column: 5, scope: !1746, inlinedAt: !1885)
!1888 = !DILocation(line: 1292, column: 5, scope: !1755, inlinedAt: !1887)
!1889 = !DILocation(line: 1292, column: 20, scope: !1755, inlinedAt: !1887)
!1890 = !DILocation(line: 1292, column: 27, scope: !1755, inlinedAt: !1887, atomGroup: 1, atomRank: 1)
!1891 = !DILocation(line: 0, scope: !1764, inlinedAt: !1892)
!1892 = distinct !DILocation(line: 987, column: 9, scope: !1689)
!1893 = !DILocation(line: 0, scope: !1773, inlinedAt: !1894)
!1894 = distinct !DILocation(line: 1297, column: 5, scope: !1764, inlinedAt: !1892)
!1895 = !DILocation(line: 1302, column: 5, scope: !1773, inlinedAt: !1894)
!1896 = !DILocation(line: 1302, column: 20, scope: !1773, inlinedAt: !1894)
!1897 = !DILocation(line: 1302, column: 27, scope: !1773, inlinedAt: !1894, atomGroup: 1, atomRank: 1)
!1898 = !DILocation(line: 976, column: 20, scope: !1689, atomGroup: 227, atomRank: 1)
!1899 = !DILocation(line: 978, column: 22, scope: !1689, atomGroup: 228, atomRank: 1)
!1900 = !DILocation(line: 979, column: 21, scope: !1689, atomGroup: 229, atomRank: 1)
!1901 = !DILocation(line: 980, column: 22, scope: !1689, atomGroup: 230, atomRank: 1)
!1902 = !DILocation(line: 981, column: 22, scope: !1689, atomGroup: 231, atomRank: 1)
!1903 = !DILocation(line: 982, column: 27, scope: !1689, atomGroup: 232, atomRank: 1)
!1904 = !DILocation(line: 1272, column: 53, scope: !1717, inlinedAt: !1873, atomGroup: 234, atomRank: 1)
!1905 = !DILocation(line: 1282, column: 57, scope: !1737, inlinedAt: !1880, atomGroup: 235, atomRank: 1)
!1906 = !DILocation(line: 1292, column: 27, scope: !1755, inlinedAt: !1887, atomGroup: 236, atomRank: 1)
!1907 = !DILocation(line: 1302, column: 27, scope: !1773, inlinedAt: !1894, atomGroup: 237, atomRank: 1)
!1908 = !DILocation(line: 989, column: 1, scope: !1666, atomGroup: 14, atomRank: 1)
!1909 = !DISubprogram(name: "ScrXfade_Reset", scope: !51, file: !51, line: 82, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1910 = !DISubprogram(name: "StgFog_ResetColor", scope: !51, file: !51, line: 91, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1911 = !DISubprogram(name: "ScrWarp_Reset", scope: !51, file: !51, line: 87, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1912 = !DISubprogram(name: "StgDepthTint_Rebuild", scope: !51, file: !51, line: 58, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1913 = !DISubprogram(name: "StgGlare_Reset", scope: !51, file: !51, line: 53, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1914 = !DISubprogram(name: "GfxLens_Clear", scope: !51, file: !51, line: 69, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1915 = !DILocation(line: 0, scope: !1798)
!1916 = !DILocation(line: 722, column: 18, scope: !1798, atomGroup: 2, atomRank: 1)
!1917 = !DILocation(line: 0, scope: !1802)
!1918 = !DILocation(line: 726, column: 21, scope: !1802, atomGroup: 7, atomRank: 1)
!1919 = !DILocation(line: 727, column: 9, scope: !1802)
!1920 = !DILocation(line: 726, column: 21, scope: !1802, atomGroup: 244, atomRank: 1)
!1921 = !DILocation(line: 726, column: 21, scope: !1802, atomGroup: 249, atomRank: 1)
!1922 = !DILocation(line: 726, column: 21, scope: !1802, atomGroup: 254, atomRank: 1)
!1923 = !DILocation(line: 729, column: 1, scope: !1798, atomGroup: 10, atomRank: 1)
!1924 = !DISubprogram(name: "BtlStage_GetListA0", scope: !51, file: !51, line: 43, type: !1925, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1925 = !DISubroutineType(types: !1926)
!1926 = !{!1435}
!1927 = !DISubprogram(name: "StgFog_SetParams", scope: !51, file: !51, line: 93, type: !816, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1928 = !DISubprogram(name: "BtlStage_GetList50", scope: !51, file: !51, line: 42, type: !1929, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1929 = !DISubroutineType(types: !1930)
!1930 = !{!545}
!1931 = !DISubprogram(name: "StgDepthTint_LoadParams", scope: !51, file: !51, line: 62, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1932 = !DISubprogram(name: "GfxWater_LoadStageColor", scope: !51, file: !51, line: 73, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1933 = !DISubprogram(name: "StgGlare_LoadParams", scope: !51, file: !51, line: 57, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1934 = distinct !DISubprogram(name: "StgFx_Init", scope: !51, file: !51, line: 608, type: !97, scopeLine: 608, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1935 = !DILocation(line: 609, column: 14, scope: !1934, atomGroup: 1, atomRank: 3)
!1936 = !DILocation(line: 609, column: 14, scope: !1934, atomGroup: 1, atomRank: 2)
!1937 = !DILocation(line: 609, column: 12, scope: !1934, atomGroup: 1, atomRank: 1)
!1938 = !DILocation(line: 610, column: 13, scope: !1934, atomGroup: 2, atomRank: 1)
!1939 = !DILocation(line: 611, column: 5, scope: !1934)
!1940 = !DILocation(line: 0, scope: !720, inlinedAt: !1941)
!1941 = distinct !DILocation(line: 612, column: 5, scope: !1934)
!1942 = !DILocation(line: 318, column: 16, scope: !720, inlinedAt: !1941, atomGroup: 1, atomRank: 3)
!1943 = !DILocation(line: 318, column: 16, scope: !720, inlinedAt: !1941, atomGroup: 1, atomRank: 2)
!1944 = !DILocation(line: 318, column: 14, scope: !720, inlinedAt: !1941, atomGroup: 1, atomRank: 1)
!1945 = !DILocation(line: 319, column: 5, scope: !720, inlinedAt: !1941)
!1946 = !DILocation(line: 321, column: 25, scope: !732, inlinedAt: !1941)
!1947 = !DILocation(line: 321, column: 24, scope: !732, inlinedAt: !1941)
!1948 = !DILocation(line: 0, scope: !655, inlinedAt: !1949)
!1949 = distinct !DILocation(line: 321, column: 9, scope: !732, inlinedAt: !1941)
!1950 = !DILocation(line: 291, column: 5, scope: !655, inlinedAt: !1949)
!1951 = !DILocation(line: 336, column: 37, scope: !739, inlinedAt: !1952, atomGroup: 1, atomRank: 2)
!1952 = distinct !DILocation(line: 323, column: 5, scope: !720, inlinedAt: !1941)
!1953 = !DILocation(line: 0, scope: !739, inlinedAt: !1952)
!1954 = !DILocation(line: 340, column: 15, scope: !747, inlinedAt: !1952)
!1955 = !DILocation(line: 340, column: 20, scope: !747, inlinedAt: !1952, atomGroup: 5, atomRank: 1)
!1956 = !DILocation(line: 341, column: 15, scope: !747, inlinedAt: !1952)
!1957 = !DILocation(line: 341, column: 20, scope: !747, inlinedAt: !1952, atomGroup: 6, atomRank: 1)
!1958 = !DILocation(line: 342, column: 15, scope: !747, inlinedAt: !1952)
!1959 = !DILocation(line: 342, column: 20, scope: !747, inlinedAt: !1952, atomGroup: 7, atomRank: 1)
!1960 = !DILocation(line: 343, column: 15, scope: !747, inlinedAt: !1952)
!1961 = !DILocation(line: 343, column: 20, scope: !747, inlinedAt: !1952, atomGroup: 8, atomRank: 1)
!1962 = !DILocation(line: 344, column: 15, scope: !747, inlinedAt: !1952)
!1963 = !DILocation(line: 344, column: 21, scope: !747, inlinedAt: !1952, atomGroup: 9, atomRank: 1)
!1964 = !DILocation(line: 345, column: 15, scope: !747, inlinedAt: !1952)
!1965 = !DILocation(line: 345, column: 22, scope: !747, inlinedAt: !1952, atomGroup: 10, atomRank: 1)
!1966 = !DILocation(line: 346, column: 15, scope: !747, inlinedAt: !1952)
!1967 = !DILocation(line: 346, column: 21, scope: !747, inlinedAt: !1952, atomGroup: 11, atomRank: 1)
!1968 = !DILocation(line: 347, column: 15, scope: !747, inlinedAt: !1952)
!1969 = !DILocation(line: 347, column: 22, scope: !747, inlinedAt: !1952, atomGroup: 12, atomRank: 1)
!1970 = !DILocation(line: 340, column: 20, scope: !747, inlinedAt: !1952, atomGroup: 176, atomRank: 1)
!1971 = !DILocation(line: 341, column: 20, scope: !747, inlinedAt: !1952, atomGroup: 177, atomRank: 1)
!1972 = !DILocation(line: 342, column: 20, scope: !747, inlinedAt: !1952, atomGroup: 178, atomRank: 1)
!1973 = !DILocation(line: 343, column: 20, scope: !747, inlinedAt: !1952, atomGroup: 179, atomRank: 1)
!1974 = !DILocation(line: 344, column: 21, scope: !747, inlinedAt: !1952, atomGroup: 180, atomRank: 1)
!1975 = !DILocation(line: 345, column: 22, scope: !747, inlinedAt: !1952, atomGroup: 181, atomRank: 1)
!1976 = !DILocation(line: 346, column: 21, scope: !747, inlinedAt: !1952, atomGroup: 182, atomRank: 1)
!1977 = !DILocation(line: 347, column: 22, scope: !747, inlinedAt: !1952, atomGroup: 183, atomRank: 1)
!1978 = !DILocation(line: 613, column: 5, scope: !1934)
!1979 = !DILocation(line: 614, column: 5, scope: !1934)
!1980 = !DILocation(line: 615, column: 5, scope: !1934)
!1981 = !DILocation(line: 616, column: 5, scope: !1934)
!1982 = !DILocation(line: 617, column: 5, scope: !1934)
!1983 = !DILocation(line: 618, column: 5, scope: !1934)
!1984 = !DILocation(line: 619, column: 5, scope: !1934)
!1985 = !DILocation(line: 620, column: 5, scope: !1934)
!1986 = !DILocation(line: 621, column: 5, scope: !1934)
!1987 = !DILocation(line: 622, column: 5, scope: !1934)
!1988 = !DILocation(line: 733, column: 5, scope: !1989, inlinedAt: !1990)
!1989 = distinct !DISubprogram(name: "StgTint_Init", scope: !51, file: !51, line: 732, type: !97, scopeLine: 732, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1990 = distinct !DILocation(line: 623, column: 5, scope: !1934)
!1991 = !DILocation(line: 0, scope: !1798, inlinedAt: !1992)
!1992 = distinct !DILocation(line: 734, column: 5, scope: !1989, inlinedAt: !1990)
!1993 = !DILocation(line: 722, column: 18, scope: !1798, inlinedAt: !1992, atomGroup: 2, atomRank: 1)
!1994 = !DILocation(line: 0, scope: !1802, inlinedAt: !1992)
!1995 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !1992, atomGroup: 7, atomRank: 1)
!1996 = !DILocation(line: 727, column: 9, scope: !1802, inlinedAt: !1992)
!1997 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !1992, atomGroup: 244, atomRank: 1)
!1998 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !1992, atomGroup: 249, atomRank: 1)
!1999 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !1992, atomGroup: 254, atomRank: 1)
!2000 = !DILocation(line: 624, column: 5, scope: !1934)
!2001 = !DILocation(line: 625, column: 1, scope: !1934, atomGroup: 3, atomRank: 1)
!2002 = !DISubprogram(name: "GfxPost_InitNop", scope: !51, file: !51, line: 63, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2003 = distinct !DISubprogram(name: "StgBlur_Init", scope: !51, file: !51, line: 954, type: !97, scopeLine: 954, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2004, keyInstructions: true)
!2004 = !{!2005}
!2005 = !DILocalVariable(name: "blur", scope: !2003, file: !51, line: 955, type: !1669)
!2006 = !DILocation(line: 955, column: 37, scope: !2003, atomGroup: 1, atomRank: 3)
!2007 = !DILocation(line: 955, column: 37, scope: !2003, atomGroup: 1, atomRank: 2)
!2008 = !DILocation(line: 0, scope: !2003)
!2009 = !DILocation(line: 957, column: 14, scope: !2003, atomGroup: 2, atomRank: 1)
!2010 = !DILocation(line: 958, column: 5, scope: !2003)
!2011 = !DILocation(line: 972, column: 37, scope: !1666, inlinedAt: !2012, atomGroup: 1, atomRank: 2)
!2012 = distinct !DILocation(line: 959, column: 5, scope: !2003)
!2013 = !DILocation(line: 0, scope: !1666, inlinedAt: !2012)
!2014 = !DILocation(line: 976, column: 20, scope: !1689, inlinedAt: !2012, atomGroup: 5, atomRank: 1)
!2015 = !DILocation(line: 977, column: 25, scope: !1689, inlinedAt: !2012)
!2016 = !DILocation(line: 977, column: 18, scope: !1689, inlinedAt: !2012)
!2017 = !DILocation(line: 977, column: 9, scope: !1689, inlinedAt: !2012)
!2018 = !DILocation(line: 978, column: 15, scope: !1689, inlinedAt: !2012)
!2019 = !DILocation(line: 978, column: 22, scope: !1689, inlinedAt: !2012, atomGroup: 6, atomRank: 1)
!2020 = !DILocation(line: 979, column: 15, scope: !1689, inlinedAt: !2012)
!2021 = !DILocation(line: 979, column: 21, scope: !1689, inlinedAt: !2012, atomGroup: 7, atomRank: 1)
!2022 = !DILocation(line: 980, column: 15, scope: !1689, inlinedAt: !2012)
!2023 = !DILocation(line: 980, column: 22, scope: !1689, inlinedAt: !2012, atomGroup: 8, atomRank: 1)
!2024 = !DILocation(line: 981, column: 15, scope: !1689, inlinedAt: !2012)
!2025 = !DILocation(line: 981, column: 22, scope: !1689, inlinedAt: !2012, atomGroup: 9, atomRank: 1)
!2026 = !DILocation(line: 982, column: 15, scope: !1689, inlinedAt: !2012)
!2027 = !DILocation(line: 982, column: 27, scope: !1689, inlinedAt: !2012, atomGroup: 10, atomRank: 1)
!2028 = !DILocation(line: 983, column: 13, scope: !1689, inlinedAt: !2012, atomGroup: 11, atomRank: 2)
!2029 = !DILocation(line: 0, scope: !1706, inlinedAt: !2030)
!2030 = distinct !DILocation(line: 984, column: 9, scope: !1689, inlinedAt: !2012)
!2031 = !DILocation(line: 0, scope: !1717, inlinedAt: !2032)
!2032 = distinct !DILocation(line: 1267, column: 5, scope: !1706, inlinedAt: !2030)
!2033 = !DILocation(line: 1272, column: 30, scope: !1717, inlinedAt: !2032)
!2034 = !DILocation(line: 1272, column: 45, scope: !1717, inlinedAt: !2032)
!2035 = !DILocation(line: 1272, column: 53, scope: !1717, inlinedAt: !2032, atomGroup: 1, atomRank: 1)
!2036 = !DILocation(line: 0, scope: !1728, inlinedAt: !2037)
!2037 = distinct !DILocation(line: 985, column: 9, scope: !1689, inlinedAt: !2012)
!2038 = !DILocation(line: 0, scope: !1737, inlinedAt: !2039)
!2039 = distinct !DILocation(line: 1277, column: 5, scope: !1728, inlinedAt: !2037)
!2040 = !DILocation(line: 1282, column: 30, scope: !1737, inlinedAt: !2039)
!2041 = !DILocation(line: 1282, column: 5, scope: !1737, inlinedAt: !2039)
!2042 = !DILocation(line: 1282, column: 57, scope: !1737, inlinedAt: !2039, atomGroup: 1, atomRank: 1)
!2043 = !DILocation(line: 0, scope: !1746, inlinedAt: !2044)
!2044 = distinct !DILocation(line: 986, column: 9, scope: !1689, inlinedAt: !2012)
!2045 = !DILocation(line: 0, scope: !1755, inlinedAt: !2046)
!2046 = distinct !DILocation(line: 1287, column: 5, scope: !1746, inlinedAt: !2044)
!2047 = !DILocation(line: 1292, column: 5, scope: !1755, inlinedAt: !2046)
!2048 = !DILocation(line: 1292, column: 20, scope: !1755, inlinedAt: !2046)
!2049 = !DILocation(line: 1292, column: 27, scope: !1755, inlinedAt: !2046, atomGroup: 1, atomRank: 1)
!2050 = !DILocation(line: 0, scope: !1764, inlinedAt: !2051)
!2051 = distinct !DILocation(line: 987, column: 9, scope: !1689, inlinedAt: !2012)
!2052 = !DILocation(line: 0, scope: !1773, inlinedAt: !2053)
!2053 = distinct !DILocation(line: 1297, column: 5, scope: !1764, inlinedAt: !2051)
!2054 = !DILocation(line: 1302, column: 5, scope: !1773, inlinedAt: !2053)
!2055 = !DILocation(line: 1302, column: 20, scope: !1773, inlinedAt: !2053)
!2056 = !DILocation(line: 1302, column: 27, scope: !1773, inlinedAt: !2053, atomGroup: 1, atomRank: 1)
!2057 = !DILocation(line: 976, column: 20, scope: !1689, inlinedAt: !2012, atomGroup: 227, atomRank: 1)
!2058 = !DILocation(line: 978, column: 22, scope: !1689, inlinedAt: !2012, atomGroup: 228, atomRank: 1)
!2059 = !DILocation(line: 979, column: 21, scope: !1689, inlinedAt: !2012, atomGroup: 229, atomRank: 1)
!2060 = !DILocation(line: 980, column: 22, scope: !1689, inlinedAt: !2012, atomGroup: 230, atomRank: 1)
!2061 = !DILocation(line: 981, column: 22, scope: !1689, inlinedAt: !2012, atomGroup: 231, atomRank: 1)
!2062 = !DILocation(line: 982, column: 27, scope: !1689, inlinedAt: !2012, atomGroup: 232, atomRank: 1)
!2063 = !DILocation(line: 1272, column: 53, scope: !1717, inlinedAt: !2032, atomGroup: 234, atomRank: 1)
!2064 = !DILocation(line: 1282, column: 57, scope: !1737, inlinedAt: !2039, atomGroup: 235, atomRank: 1)
!2065 = !DILocation(line: 1292, column: 27, scope: !1755, inlinedAt: !2046, atomGroup: 236, atomRank: 1)
!2066 = !DILocation(line: 1302, column: 27, scope: !1773, inlinedAt: !2053, atomGroup: 237, atomRank: 1)
!2067 = !DILocation(line: 960, column: 1, scope: !2003, atomGroup: 3, atomRank: 1)
!2068 = !DISubprogram(name: "ScrXfade_Init", scope: !51, file: !51, line: 80, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2069 = !DISubprogram(name: "StgFog_Init", scope: !51, file: !51, line: 89, type: !1619, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2070 = !DISubprogram(name: "ScrWarp_Init", scope: !51, file: !51, line: 85, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2071 = !DISubprogram(name: "GfxWater_Init", scope: !51, file: !51, line: 71, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2072 = !DISubprogram(name: "GfxDepthFog_Init", scope: !51, file: !51, line: 75, type: !721, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2073 = !DISubprogram(name: "StgDepthTint_Init", scope: !51, file: !51, line: 59, type: !721, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2074 = !DISubprogram(name: "StgGlare_Init", scope: !51, file: !51, line: 54, type: !721, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2075 = !DISubprogram(name: "GfxLens_Init", scope: !51, file: !51, line: 67, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2076 = !DISubprogram(name: "StgPanBlur_Init", scope: !51, file: !51, line: 49, type: !1619, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2077 = !DILocation(line: 733, column: 5, scope: !1989)
!2078 = !DILocation(line: 0, scope: !1798, inlinedAt: !2079)
!2079 = distinct !DILocation(line: 734, column: 5, scope: !1989)
!2080 = !DILocation(line: 722, column: 18, scope: !1798, inlinedAt: !2079, atomGroup: 2, atomRank: 1)
!2081 = !DILocation(line: 0, scope: !1802, inlinedAt: !2079)
!2082 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !2079, atomGroup: 7, atomRank: 1)
!2083 = !DILocation(line: 727, column: 9, scope: !1802, inlinedAt: !2079)
!2084 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !2079, atomGroup: 244, atomRank: 1)
!2085 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !2079, atomGroup: 249, atomRank: 1)
!2086 = !DILocation(line: 726, column: 21, scope: !1802, inlinedAt: !2079, atomGroup: 254, atomRank: 1)
!2087 = !DILocation(line: 735, column: 1, scope: !1989, atomGroup: 1, atomRank: 1)
!2088 = distinct !DISubprogram(name: "StgFx_Term", scope: !51, file: !51, line: 628, type: !97, scopeLine: 628, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2089 = !DILocation(line: 328, column: 9, scope: !806, inlinedAt: !2090)
!2090 = distinct !DILocation(line: 629, column: 5, scope: !2088)
!2091 = !DILocation(line: 328, column: 18, scope: !806, inlinedAt: !2090, atomGroup: 1, atomRank: 2)
!2092 = !DILocation(line: 328, column: 18, scope: !806, inlinedAt: !2090, atomGroup: 1, atomRank: 1)
!2093 = !DILocation(line: 329, column: 19, scope: !810, inlinedAt: !2090)
!2094 = !DILocation(line: 329, column: 9, scope: !810, inlinedAt: !2090)
!2095 = !DILocation(line: 330, column: 18, scope: !810, inlinedAt: !2090, atomGroup: 2, atomRank: 1)
!2096 = !DILocation(line: 331, column: 5, scope: !810, inlinedAt: !2090)
!2097 = !DILocation(line: 964, column: 9, scope: !2098, inlinedAt: !2100)
!2098 = distinct !DILexicalBlock(scope: !2099, file: !51, line: 964, column: 9)
!2099 = distinct !DISubprogram(name: "StgBlur_Term", scope: !51, file: !51, line: 963, type: !97, scopeLine: 963, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2100 = distinct !DILocation(line: 630, column: 5, scope: !2088)
!2101 = !DILocation(line: 964, column: 18, scope: !2098, inlinedAt: !2100, atomGroup: 1, atomRank: 2)
!2102 = !DILocation(line: 964, column: 18, scope: !2098, inlinedAt: !2100, atomGroup: 1, atomRank: 1)
!2103 = !DILocation(line: 965, column: 19, scope: !2104, inlinedAt: !2100)
!2104 = distinct !DILexicalBlock(scope: !2098, file: !51, line: 964, column: 24)
!2105 = !DILocation(line: 965, column: 9, scope: !2104, inlinedAt: !2100)
!2106 = !DILocation(line: 966, column: 18, scope: !2104, inlinedAt: !2100, atomGroup: 2, atomRank: 1)
!2107 = !DILocation(line: 967, column: 5, scope: !2104, inlinedAt: !2100)
!2108 = !DILocation(line: 631, column: 5, scope: !2088)
!2109 = !DILocation(line: 632, column: 5, scope: !2088)
!2110 = !DILocation(line: 633, column: 5, scope: !2088)
!2111 = !DILocation(line: 634, column: 5, scope: !2088)
!2112 = !DILocation(line: 635, column: 5, scope: !2088)
!2113 = !DILocation(line: 636, column: 5, scope: !2088)
!2114 = !DILocation(line: 637, column: 5, scope: !2088)
!2115 = !DILocation(line: 638, column: 5, scope: !2088)
!2116 = !DILocation(line: 639, column: 5, scope: !2088)
!2117 = !DILocation(line: 640, column: 15, scope: !2088)
!2118 = !DILocation(line: 640, column: 5, scope: !2088)
!2119 = !DILocation(line: 641, column: 12, scope: !2088, atomGroup: 1, atomRank: 1)
!2120 = !DILocation(line: 642, column: 1, scope: !2088, atomGroup: 2, atomRank: 1)
!2121 = !DILocation(line: 964, column: 9, scope: !2098)
!2122 = !DILocation(line: 964, column: 18, scope: !2098, atomGroup: 1, atomRank: 2)
!2123 = !DILocation(line: 964, column: 18, scope: !2098, atomGroup: 1, atomRank: 1)
!2124 = !DILocation(line: 965, column: 19, scope: !2104)
!2125 = !DILocation(line: 965, column: 9, scope: !2104)
!2126 = !DILocation(line: 966, column: 18, scope: !2104, atomGroup: 2, atomRank: 1)
!2127 = !DILocation(line: 967, column: 5, scope: !2104)
!2128 = !DILocation(line: 968, column: 1, scope: !2099, atomGroup: 3, atomRank: 1)
!2129 = !DISubprogram(name: "ScrXfade_Term", scope: !51, file: !51, line: 81, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2130 = !DISubprogram(name: "StgFog_Term", scope: !51, file: !51, line: 90, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2131 = !DISubprogram(name: "ScrWarp_Term", scope: !51, file: !51, line: 86, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2132 = !DISubprogram(name: "GfxWater_Term", scope: !51, file: !51, line: 72, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2133 = !DISubprogram(name: "StgDepthTint_Term", scope: !51, file: !51, line: 60, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2134 = !DISubprogram(name: "StgGlare_Term", scope: !51, file: !51, line: 55, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2135 = !DISubprogram(name: "GfxLens_Stub107758", scope: !51, file: !51, line: 68, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2136 = !DISubprogram(name: "StgPanBlur_Term", scope: !51, file: !51, line: 51, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2137 = !DISubprogram(name: "GfxPost_TermNop", scope: !51, file: !51, line: 64, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2138 = distinct !DISubprogram(name: "StgFx_DrawPre", scope: !51, file: !51, line: 645, type: !97, scopeLine: 645, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2139 = !DILocation(line: 646, column: 10, scope: !2140)
!2140 = distinct !DILexicalBlock(scope: !2138, file: !51, line: 646, column: 9)
!2141 = !DILocation(line: 646, column: 9, scope: !2140)
!2142 = !DILocation(line: 646, column: 17, scope: !2140, atomGroup: 1, atomRank: 2)
!2143 = !DILocation(line: 646, column: 17, scope: !2140, atomGroup: 1, atomRank: 1)
!2144 = !DILocation(line: 647, column: 9, scope: !2145)
!2145 = distinct !DILexicalBlock(scope: !2140, file: !51, line: 646, column: 23)
!2146 = !DILocation(line: 648, column: 9, scope: !2145)
!2147 = !DILocation(line: 649, column: 9, scope: !2145)
!2148 = !DILocation(line: 650, column: 15, scope: !2149)
!2149 = distinct !DILexicalBlock(scope: !2145, file: !51, line: 650, column: 13)
!2150 = !DILocation(line: 650, column: 33, scope: !2149)
!2151 = !DILocation(line: 650, column: 39, scope: !2149)
!2152 = !DILocation(line: 650, column: 39, scope: !2149, atomGroup: 2, atomRank: 2)
!2153 = !DILocation(line: 650, column: 13, scope: !2149, atomGroup: 2, atomRank: 1)
!2154 = !DILocation(line: 651, column: 13, scope: !2155)
!2155 = distinct !DILexicalBlock(scope: !2149, file: !51, line: 650, column: 61)
!2156 = !DILocation(line: 652, column: 13, scope: !2155)
!2157 = !DILocation(line: 653, column: 9, scope: !2155)
!2158 = !DILocation(line: 654, column: 13, scope: !2159)
!2159 = distinct !DILexicalBlock(scope: !2145, file: !51, line: 654, column: 13)
!2160 = !DILocation(line: 654, column: 13, scope: !2159, atomGroup: 3, atomRank: 2)
!2161 = !DILocation(line: 654, column: 36, scope: !2159, atomGroup: 3, atomRank: 1)
!2162 = !DILocation(line: 654, column: 41, scope: !2159)
!2163 = !DILocation(line: 654, column: 59, scope: !2159)
!2164 = !DILocation(line: 654, column: 65, scope: !2159)
!2165 = !DILocation(line: 654, column: 65, scope: !2159, atomGroup: 4, atomRank: 2)
!2166 = !DILocation(line: 654, column: 36, scope: !2159, atomGroup: 4, atomRank: 1)
!2167 = !DILocation(line: 655, column: 13, scope: !2168)
!2168 = distinct !DILexicalBlock(scope: !2159, file: !51, line: 654, column: 87)
!2169 = !DILocation(line: 656, column: 9, scope: !2168)
!2170 = !DILocation(line: 657, column: 13, scope: !2171)
!2171 = distinct !DILexicalBlock(scope: !2145, file: !51, line: 657, column: 13)
!2172 = !DILocation(line: 657, column: 13, scope: !2171, atomGroup: 5, atomRank: 2)
!2173 = !DILocation(line: 657, column: 13, scope: !2171, atomGroup: 5, atomRank: 1)
!2174 = !DILocation(line: 658, column: 13, scope: !2175)
!2175 = distinct !DILexicalBlock(scope: !2171, file: !51, line: 657, column: 39)
!2176 = !DILocation(line: 659, column: 9, scope: !2175)
!2177 = !DILocation(line: 660, column: 13, scope: !2178)
!2178 = distinct !DILexicalBlock(scope: !2145, file: !51, line: 660, column: 13)
!2179 = !DILocation(line: 660, column: 13, scope: !2178, atomGroup: 6, atomRank: 2)
!2180 = !DILocation(line: 660, column: 13, scope: !2178, atomGroup: 6, atomRank: 1)
!2181 = !DILocation(line: 661, column: 13, scope: !2182)
!2182 = distinct !DILexicalBlock(scope: !2178, file: !51, line: 660, column: 37)
!2183 = !DILocation(line: 662, column: 9, scope: !2182)
!2184 = !DILocation(line: 663, column: 9, scope: !2145)
!2185 = !DILocation(line: 664, column: 5, scope: !2145)
!2186 = !DILocation(line: 665, column: 1, scope: !2138, atomGroup: 7, atomRank: 1)
!2187 = distinct !DISubprogram(name: "StgTint_Update", scope: !51, file: !51, line: 738, type: !97, scopeLine: 738, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2188, keyInstructions: true)
!2188 = !{!2189, !2190}
!2189 = !DILocalVariable(name: "tint", scope: !2187, file: !51, line: 739, type: !1804)
!2190 = !DILocalVariable(name: "i", scope: !2187, file: !51, line: 740, type: !6)
!2191 = !DILocation(line: 0, scope: !2187)
!2192 = !DILocation(line: 743, column: 24, scope: !2193)
!2193 = distinct !DILexicalBlock(scope: !2194, file: !51, line: 743, column: 13)
!2194 = distinct !DILexicalBlock(scope: !2195, file: !51, line: 742, column: 37)
!2195 = distinct !DILexicalBlock(scope: !2187, file: !51, line: 742, column: 5)
!2196 = !DILocation(line: 743, column: 42, scope: !2193)
!2197 = !DILocation(line: 743, column: 48, scope: !2193)
!2198 = !DILocation(line: 743, column: 48, scope: !2193, atomGroup: 6, atomRank: 2)
!2199 = !DILocation(line: 743, column: 20, scope: !2193, atomGroup: 6, atomRank: 1)
!2200 = !DILocation(line: 746, column: 19, scope: !2201)
!2201 = distinct !DILexicalBlock(scope: !2194, file: !51, line: 746, column: 13)
!2202 = !DILocation(line: 746, column: 25, scope: !2201)
!2203 = !DILocation(line: 746, column: 25, scope: !2201, atomGroup: 8, atomRank: 2)
!2204 = !DILocation(line: 746, column: 25, scope: !2201, atomGroup: 8, atomRank: 1)
!2205 = !DILocation(line: 747, column: 17, scope: !2206)
!2206 = distinct !DILexicalBlock(scope: !2207, file: !51, line: 747, column: 17)
!2207 = distinct !DILexicalBlock(scope: !2201, file: !51, line: 746, column: 30)
!2208 = !DILocation(line: 747, column: 40, scope: !2206, atomGroup: 9, atomRank: 2)
!2209 = !DILocation(line: 747, column: 40, scope: !2206, atomGroup: 9, atomRank: 1)
!2210 = !DILocation(line: 748, column: 27, scope: !2211)
!2211 = distinct !DILexicalBlock(scope: !2212, file: !51, line: 748, column: 21)
!2212 = distinct !DILexicalBlock(scope: !2206, file: !51, line: 747, column: 46)
!2213 = !DILocation(line: 748, column: 33, scope: !2211)
!2214 = !DILocation(line: 748, column: 33, scope: !2211, atomGroup: 10, atomRank: 2)
!2215 = !DILocation(line: 748, column: 33, scope: !2211, atomGroup: 10, atomRank: 1)
!2216 = !DILocation(line: 749, column: 33, scope: !2217, atomGroup: 11, atomRank: 3)
!2217 = distinct !DILexicalBlock(scope: !2211, file: !51, line: 748, column: 38)
!2218 = !DILocation(line: 749, column: 33, scope: !2217, atomGroup: 11, atomRank: 1)
!2219 = !DILocation(line: 750, column: 21, scope: !2217)
!2220 = !DILocation(line: 751, column: 17, scope: !2217)
!2221 = !DILocation(line: 743, column: 48, scope: !2193, atomGroup: 261, atomRank: 2)
!2222 = !DILocation(line: 743, column: 20, scope: !2193, atomGroup: 261, atomRank: 1)
!2223 = !DILocation(line: 746, column: 25, scope: !2201, atomGroup: 262, atomRank: 2)
!2224 = !DILocation(line: 746, column: 25, scope: !2201, atomGroup: 262, atomRank: 1)
!2225 = !DILocation(line: 747, column: 40, scope: !2206, atomGroup: 263, atomRank: 2)
!2226 = !DILocation(line: 747, column: 40, scope: !2206, atomGroup: 263, atomRank: 1)
!2227 = !DILocation(line: 748, column: 33, scope: !2211, atomGroup: 264, atomRank: 2)
!2228 = !DILocation(line: 748, column: 33, scope: !2211, atomGroup: 264, atomRank: 1)
!2229 = !DILocation(line: 749, column: 33, scope: !2217, atomGroup: 265, atomRank: 3)
!2230 = !DILocation(line: 749, column: 33, scope: !2217, atomGroup: 265, atomRank: 1)
!2231 = !DILocation(line: 743, column: 48, scope: !2193, atomGroup: 271, atomRank: 2)
!2232 = !DILocation(line: 743, column: 20, scope: !2193, atomGroup: 271, atomRank: 1)
!2233 = !DILocation(line: 746, column: 25, scope: !2201, atomGroup: 272, atomRank: 2)
!2234 = !DILocation(line: 746, column: 25, scope: !2201, atomGroup: 272, atomRank: 1)
!2235 = !DILocation(line: 747, column: 40, scope: !2206, atomGroup: 273, atomRank: 2)
!2236 = !DILocation(line: 747, column: 40, scope: !2206, atomGroup: 273, atomRank: 1)
!2237 = !DILocation(line: 748, column: 33, scope: !2211, atomGroup: 274, atomRank: 2)
!2238 = !DILocation(line: 748, column: 33, scope: !2211, atomGroup: 274, atomRank: 1)
!2239 = !DILocation(line: 749, column: 33, scope: !2217, atomGroup: 275, atomRank: 3)
!2240 = !DILocation(line: 749, column: 33, scope: !2217, atomGroup: 275, atomRank: 1)
!2241 = !DILocation(line: 746, column: 25, scope: !2201, atomGroup: 282, atomRank: 2)
!2242 = !DILocation(line: 746, column: 25, scope: !2201, atomGroup: 282, atomRank: 1)
!2243 = !DILocation(line: 747, column: 40, scope: !2206, atomGroup: 283, atomRank: 2)
!2244 = !DILocation(line: 747, column: 40, scope: !2206, atomGroup: 283, atomRank: 1)
!2245 = !DILocation(line: 748, column: 33, scope: !2211, atomGroup: 284, atomRank: 2)
!2246 = !DILocation(line: 748, column: 33, scope: !2211, atomGroup: 284, atomRank: 1)
!2247 = !DILocation(line: 749, column: 33, scope: !2217, atomGroup: 285, atomRank: 3)
!2248 = !DILocation(line: 749, column: 33, scope: !2217, atomGroup: 285, atomRank: 1)
!2249 = !DILocation(line: 755, column: 1, scope: !2187, atomGroup: 15, atomRank: 1)
!2250 = !DISubprogram(name: "GfxDepthFog_Draw", scope: !51, file: !51, line: 76, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2251 = !DISubprogram(name: "StgDepthTint_Draw", scope: !51, file: !51, line: 61, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2252 = !DISubprogram(name: "StgGlare_Update", scope: !51, file: !51, line: 52, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2253 = !DISubprogram(name: "StgGlare_Draw", scope: !51, file: !51, line: 56, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2254 = !DISubprogram(name: "BtlStage_HasFeature", scope: !51, file: !51, line: 45, type: !2255, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2255 = !DISubroutineType(types: !2256)
!2256 = !{!6, !6}
!2257 = !DISubprogram(name: "StgFog_Draw", scope: !51, file: !51, line: 92, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2258 = !DISubprogram(name: "StgPanBlur_Draw", scope: !51, file: !51, line: 50, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2259 = distinct !DISubprogram(name: "StgTint_DrawBack", scope: !51, file: !51, line: 771, type: !97, scopeLine: 771, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2260, keyInstructions: true)
!2260 = !{!2261, !2262, !2264, !2265, !2266, !2268, !2269}
!2261 = !DILocalVariable(name: "tint", scope: !2259, file: !51, line: 772, type: !1804)
!2262 = !DILocalVariable(name: "color", scope: !2263, file: !51, line: 776, type: !33)
!2263 = distinct !DILexicalBlock(scope: !2259, file: !51, line: 776, column: 5)
!2264 = !DILocalVariable(name: "level", scope: !2263, file: !51, line: 776, type: !7)
!2265 = !DILocalVariable(name: "alpha", scope: !2263, file: !51, line: 778, type: !5)
!2266 = !DILocalVariable(name: "storm", scope: !2267, file: !51, line: 781, type: !7)
!2267 = distinct !DILexicalBlock(scope: !2263, file: !51, line: 781, column: 6)
!2268 = !DILocalVariable(name: "tick", scope: !2267, file: !51, line: 781, type: !7)
!2269 = !DILocalVariable(name: "flash", scope: !2270, file: !51, line: 781, type: !33)
!2270 = distinct !DILexicalBlock(scope: !2271, file: !51, line: 781, column: 181)
!2271 = distinct !DILexicalBlock(scope: !2267, file: !51, line: 781, column: 144)
!2272 = distinct !DIAssignID()
!2273 = !DILocation(line: 0, scope: !2263)
!2274 = distinct !DIAssignID()
!2275 = !DILocation(line: 0, scope: !2270)
!2276 = !DILocation(line: 0, scope: !2259)
!2277 = !DILocation(line: 776, column: 49, scope: !2263)
!2278 = !DILocation(line: 776, column: 54, scope: !2263, atomGroup: 2, atomRank: 1)
!2279 = distinct !DIAssignID()
!2280 = !DILocation(line: 776, column: 80, scope: !2263, atomGroup: 3, atomRank: 2)
!2281 = !DILocation(line: 777, column: 15, scope: !2282)
!2282 = distinct !DILexicalBlock(scope: !2263, file: !51, line: 777, column: 9)
!2283 = !DILocation(line: 777, column: 20, scope: !2282)
!2284 = !DILocation(line: 777, column: 20, scope: !2282, atomGroup: 4, atomRank: 2)
!2285 = !DILocation(line: 777, column: 20, scope: !2282, atomGroup: 4, atomRank: 1)
!2286 = !DILocalVariable(name: "tint", arg: 1, scope: !2287, file: !51, line: 708, type: !2290)
!2287 = distinct !DISubprogram(name: "StgTint_CalcColor", scope: !51, file: !51, line: 708, type: !2288, scopeLine: 708, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2291, keyInstructions: true)
!2288 = !DISubroutineType(types: !2289)
!2289 = !{null, !2290}
!2290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1805, size: 64)
!2291 = !{!2286, !2292}
!2292 = !DILocalVariable(name: "t", scope: !2287, file: !51, line: 709, type: !3)
!2293 = !DILocation(line: 0, scope: !2287, inlinedAt: !2294)
!2294 = distinct !DILocation(line: 777, column: 24, scope: !2295)
!2295 = distinct !DILexicalBlock(scope: !2282, file: !51, line: 777, column: 23)
!2296 = !DILocation(line: 709, column: 24, scope: !2287, inlinedAt: !2294, atomGroup: 1, atomRank: 2)
!2297 = !DILocation(line: 711, column: 32, scope: !2287, inlinedAt: !2294)
!2298 = !DILocation(line: 711, column: 52, scope: !2287, inlinedAt: !2294)
!2299 = !DILocation(line: 711, column: 38, scope: !2287, inlinedAt: !2294)
!2300 = !DILocation(line: 711, column: 34, scope: !2287, inlinedAt: !2294, atomGroup: 2, atomRank: 2)
!2301 = !DILocation(line: 711, column: 19, scope: !2287, inlinedAt: !2294, atomGroup: 2, atomRank: 1)
!2302 = !DILocation(line: 712, column: 32, scope: !2287, inlinedAt: !2294)
!2303 = !DILocation(line: 712, column: 52, scope: !2287, inlinedAt: !2294)
!2304 = !DILocation(line: 712, column: 38, scope: !2287, inlinedAt: !2294)
!2305 = !DILocation(line: 712, column: 34, scope: !2287, inlinedAt: !2294, atomGroup: 3, atomRank: 2)
!2306 = !DILocation(line: 712, column: 19, scope: !2287, inlinedAt: !2294, atomGroup: 3, atomRank: 1)
!2307 = !DILocation(line: 713, column: 32, scope: !2287, inlinedAt: !2294)
!2308 = !DILocation(line: 713, column: 52, scope: !2287, inlinedAt: !2294)
!2309 = !DILocation(line: 713, column: 38, scope: !2287, inlinedAt: !2294)
!2310 = !DILocation(line: 713, column: 34, scope: !2287, inlinedAt: !2294, atomGroup: 4, atomRank: 2)
!2311 = !DILocation(line: 713, column: 19, scope: !2287, inlinedAt: !2294, atomGroup: 4, atomRank: 1)
!2312 = !DILocation(line: 714, column: 32, scope: !2287, inlinedAt: !2294)
!2313 = !DILocation(line: 714, column: 52, scope: !2287, inlinedAt: !2294)
!2314 = !DILocation(line: 714, column: 38, scope: !2287, inlinedAt: !2294)
!2315 = !DILocation(line: 714, column: 34, scope: !2287, inlinedAt: !2294, atomGroup: 5, atomRank: 2)
!2316 = !DILocation(line: 714, column: 19, scope: !2287, inlinedAt: !2294, atomGroup: 5, atomRank: 1)
!2317 = !DILocation(line: 777, column: 60, scope: !2295, atomGroup: 5, atomRank: 1)
!2318 = distinct !DIAssignID()
!2319 = !DILocation(line: 779, column: 21, scope: !2320)
!2320 = distinct !DILexicalBlock(scope: !2263, file: !51, line: 779, column: 9)
!2321 = !DILocation(line: 777, column: 66, scope: !2295)
!2322 = !DILocation(line: 778, column: 18, scope: !2263)
!2323 = !DILocation(line: 778, column: 30, scope: !2263, atomGroup: 6, atomRank: 2)
!2324 = !DILocation(line: 779, column: 14, scope: !2320, atomGroup: 7, atomRank: 2)
!2325 = !DILocation(line: 779, column: 14, scope: !2320, atomGroup: 7, atomRank: 1)
!2326 = !DILocation(line: 779, column: 29, scope: !2320, atomGroup: 8, atomRank: 1)
!2327 = distinct !DIAssignID()
!2328 = distinct !DIAssignID()
!2329 = distinct !DIAssignID()
!2330 = distinct !DIAssignID()
!2331 = !DILocation(line: 779, column: 23, scope: !2320)
!2332 = !DILocation(line: 780, column: 15, scope: !2333)
!2333 = distinct !DILexicalBlock(scope: !2263, file: !51, line: 780, column: 9)
!2334 = !DILocation(line: 780, column: 16, scope: !2333, atomGroup: 9, atomRank: 2)
!2335 = !DILocation(line: 780, column: 16, scope: !2333, atomGroup: 9, atomRank: 1)
!2336 = !DILocation(line: 780, column: 19, scope: !2333)
!2337 = !DILocation(line: 781, column: 84, scope: !2267, atomGroup: 10, atomRank: 2)
!2338 = !DILocation(line: 0, scope: !2267)
!2339 = !DILocation(line: 781, column: 119, scope: !2267, atomGroup: 11, atomRank: 2)
!2340 = !DILocation(line: 781, column: 149, scope: !2271, atomGroup: 12, atomRank: 2)
!2341 = !DILocation(line: 781, column: 151, scope: !2271, atomGroup: 12, atomRank: 1)
!2342 = !DILocation(line: 781, column: 161, scope: !2271, atomGroup: 13, atomRank: 1)
!2343 = !DILocation(line: 781, column: 182, scope: !2270)
!2344 = !DILocation(line: 781, column: 193, scope: !2270, atomGroup: 16, atomRank: 1)
!2345 = distinct !DIAssignID()
!2346 = !DILocation(line: 781, column: 193, scope: !2270)
!2347 = distinct !DIAssignID()
!2348 = distinct !DIAssignID()
!2349 = !DILocation(line: 781, column: 206, scope: !2270, atomGroup: 16, atomRank: 3)
!2350 = !DILocation(line: 781, column: 206, scope: !2270, atomGroup: 16, atomRank: 2)
!2351 = distinct !DIAssignID()
!2352 = !DILocation(line: 781, column: 221, scope: !2270)
!2353 = !DILocation(line: 781, column: 255, scope: !2271)
!2354 = !DILocation(line: 781, column: 255, scope: !2270)
!2355 = !DILocation(line: 783, column: 30, scope: !2263, atomGroup: 17, atomRank: 3)
!2356 = !DILocation(line: 783, column: 24, scope: !2263, atomGroup: 17, atomRank: 2)
!2357 = !DILocation(line: 783, column: 23, scope: !2263, atomGroup: 17, atomRank: 1)
!2358 = !DILocation(line: 783, column: 56, scope: !2263)
!2359 = !DILocation(line: 783, column: 56, scope: !2263, atomGroup: 18, atomRank: 3)
!2360 = !DILocation(line: 783, column: 50, scope: !2263, atomGroup: 18, atomRank: 2)
!2361 = !DILocation(line: 783, column: 49, scope: !2263, atomGroup: 18, atomRank: 1)
!2362 = !DILocation(line: 783, column: 82, scope: !2263)
!2363 = !DILocation(line: 783, column: 82, scope: !2263, atomGroup: 19, atomRank: 3)
!2364 = !DILocation(line: 783, column: 76, scope: !2263, atomGroup: 19, atomRank: 2)
!2365 = !DILocation(line: 783, column: 75, scope: !2263, atomGroup: 19, atomRank: 1)
!2366 = !DILocation(line: 783, column: 108, scope: !2263, atomGroup: 20, atomRank: 3)
!2367 = !DILocation(line: 783, column: 102, scope: !2263, atomGroup: 20, atomRank: 2)
!2368 = !DILocation(line: 783, column: 101, scope: !2263, atomGroup: 20, atomRank: 1)
!2369 = !DILocation(line: 784, column: 5, scope: !2259)
!2370 = !DILocation(line: 801, column: 15, scope: !2371)
!2371 = distinct !DILexicalBlock(scope: !2259, file: !51, line: 801, column: 9)
!2372 = !DILocation(line: 801, column: 21, scope: !2371)
!2373 = !DILocation(line: 801, column: 21, scope: !2371, atomGroup: 22, atomRank: 2)
!2374 = !DILocation(line: 801, column: 21, scope: !2371, atomGroup: 22, atomRank: 1)
!2375 = !DILocation(line: 0, scope: !2287, inlinedAt: !2376)
!2376 = distinct !DILocation(line: 802, column: 9, scope: !2377)
!2377 = distinct !DILexicalBlock(scope: !2371, file: !51, line: 801, column: 26)
!2378 = !DILocation(line: 709, column: 24, scope: !2287, inlinedAt: !2376, atomGroup: 1, atomRank: 2)
!2379 = !DILocation(line: 711, column: 32, scope: !2287, inlinedAt: !2376)
!2380 = !DILocation(line: 711, column: 52, scope: !2287, inlinedAt: !2376)
!2381 = !DILocation(line: 711, column: 38, scope: !2287, inlinedAt: !2376)
!2382 = !DILocation(line: 711, column: 34, scope: !2287, inlinedAt: !2376, atomGroup: 2, atomRank: 2)
!2383 = !DILocation(line: 711, column: 19, scope: !2287, inlinedAt: !2376, atomGroup: 2, atomRank: 1)
!2384 = !DILocation(line: 712, column: 32, scope: !2287, inlinedAt: !2376)
!2385 = !DILocation(line: 712, column: 52, scope: !2287, inlinedAt: !2376)
!2386 = !DILocation(line: 712, column: 38, scope: !2287, inlinedAt: !2376)
!2387 = !DILocation(line: 712, column: 34, scope: !2287, inlinedAt: !2376, atomGroup: 3, atomRank: 2)
!2388 = !DILocation(line: 712, column: 19, scope: !2287, inlinedAt: !2376, atomGroup: 3, atomRank: 1)
!2389 = !DILocation(line: 713, column: 32, scope: !2287, inlinedAt: !2376)
!2390 = !DILocation(line: 713, column: 52, scope: !2287, inlinedAt: !2376)
!2391 = !DILocation(line: 713, column: 38, scope: !2287, inlinedAt: !2376)
!2392 = !DILocation(line: 713, column: 34, scope: !2287, inlinedAt: !2376, atomGroup: 4, atomRank: 2)
!2393 = !DILocation(line: 713, column: 19, scope: !2287, inlinedAt: !2376, atomGroup: 4, atomRank: 1)
!2394 = !DILocation(line: 714, column: 32, scope: !2287, inlinedAt: !2376)
!2395 = !DILocation(line: 714, column: 52, scope: !2287, inlinedAt: !2376)
!2396 = !DILocation(line: 714, column: 38, scope: !2287, inlinedAt: !2376)
!2397 = !DILocation(line: 714, column: 34, scope: !2287, inlinedAt: !2376, atomGroup: 5, atomRank: 2)
!2398 = !DILocation(line: 714, column: 19, scope: !2287, inlinedAt: !2376, atomGroup: 5, atomRank: 1)
!2399 = !DILocation(line: 803, column: 9, scope: !2377)
!2400 = !DILocation(line: 804, column: 5, scope: !2377)
!2401 = !DILocation(line: 805, column: 1, scope: !2259, atomGroup: 23, atomRank: 1)
!2402 = distinct !DISubprogram(name: "StgFx_DrawNop", scope: !51, file: !51, line: 668, type: !97, scopeLine: 668, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2403 = !DILocation(line: 672, column: 1, scope: !2402, atomGroup: 2, atomRank: 1)
!2404 = distinct !DISubprogram(name: "StgTint_Nop", scope: !51, file: !51, line: 808, type: !97, scopeLine: 808, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2405 = !DILocation(line: 809, column: 1, scope: !2404, atomGroup: 1, atomRank: 1)
!2406 = distinct !DISubprogram(name: "StgFx_DrawPost", scope: !51, file: !51, line: 675, type: !97, scopeLine: 675, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2407 = !DILocation(line: 676, column: 5, scope: !2406)
!2408 = !DILocation(line: 677, column: 10, scope: !2409)
!2409 = distinct !DILexicalBlock(scope: !2406, file: !51, line: 677, column: 9)
!2410 = !DILocation(line: 677, column: 9, scope: !2409)
!2411 = !DILocation(line: 677, column: 17, scope: !2409, atomGroup: 1, atomRank: 2)
!2412 = !DILocation(line: 677, column: 17, scope: !2409, atomGroup: 1, atomRank: 1)
!2413 = !DILocation(line: 678, column: 9, scope: !2414)
!2414 = distinct !DILexicalBlock(scope: !2409, file: !51, line: 677, column: 23)
!2415 = !DILocation(line: 679, column: 9, scope: !2414)
!2416 = !DILocation(line: 680, column: 9, scope: !2414)
!2417 = !DILocation(line: 681, column: 9, scope: !2414)
!2418 = !DILocation(line: 682, column: 5, scope: !2414)
!2419 = !DILocation(line: 683, column: 1, scope: !2406, atomGroup: 2, atomRank: 1)
!2420 = !DISubprogram(name: "Fade_DrawSlot2", scope: !2421, file: !2421, line: 90, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2421 = !DIFile(filename: "include/sys/fade.h", directory: "/src")
!2422 = !DISubprogram(name: "GfxWater_Draw", scope: !51, file: !51, line: 74, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2423 = distinct !DISubprogram(name: "StgBlur_DrawAll", scope: !51, file: !51, line: 1222, type: !97, scopeLine: 1222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2424 = !DILocation(line: 1223, column: 9, scope: !2425)
!2425 = distinct !DILexicalBlock(scope: !2423, file: !51, line: 1223, column: 9)
!2426 = !DILocation(line: 1223, column: 17, scope: !2425, atomGroup: 1, atomRank: 2)
!2427 = !DILocation(line: 1223, column: 17, scope: !2425, atomGroup: 1, atomRank: 1)
!2428 = !DILocation(line: 1224, column: 29, scope: !2429)
!2429 = distinct !DILexicalBlock(scope: !2425, file: !51, line: 1223, column: 23)
!2430 = !DILocation(line: 1224, column: 42, scope: !2429)
!2431 = !DILocation(line: 1224, column: 28, scope: !2429)
!2432 = !DILocation(line: 1224, column: 9, scope: !2429)
!2433 = !DILocation(line: 1225, column: 9, scope: !2429, atomGroup: 2, atomRank: 1)
!2434 = !DILocation(line: 1227, column: 9, scope: !2435)
!2435 = distinct !DILexicalBlock(scope: !2423, file: !51, line: 1227, column: 9)
!2436 = !DILocation(line: 1227, column: 9, scope: !2435, atomGroup: 3, atomRank: 2)
!2437 = !DILocation(line: 0, scope: !2423)
!2438 = !DILocation(line: 1227, column: 9, scope: !2435, atomGroup: 3, atomRank: 1)
!2439 = !DILocation(line: 1228, column: 13, scope: !2440, atomGroup: 4, atomRank: 1)
!2440 = distinct !DILexicalBlock(scope: !2441, file: !51, line: 1228, column: 13)
!2441 = distinct !DILexicalBlock(scope: !2435, file: !51, line: 1227, column: 33)
!2442 = !DILocation(line: 1229, column: 56, scope: !2443)
!2443 = distinct !DILexicalBlock(scope: !2440, file: !51, line: 1228, column: 33)
!2444 = !DILocation(line: 1229, column: 32, scope: !2443)
!2445 = !DILocation(line: 1229, column: 13, scope: !2443)
!2446 = !DILocation(line: 1230, column: 13, scope: !2443, atomGroup: 5, atomRank: 1)
!2447 = !DILocation(line: 1232, column: 22, scope: !2448)
!2448 = distinct !DILexicalBlock(scope: !2441, file: !51, line: 1232, column: 13)
!2449 = !DILocation(line: 1232, column: 27, scope: !2448)
!2450 = !DILocation(line: 1232, column: 33, scope: !2448, atomGroup: 6, atomRank: 2)
!2451 = !DILocation(line: 1232, column: 33, scope: !2448, atomGroup: 6, atomRank: 1)
!2452 = !DILocation(line: 1233, column: 43, scope: !2453)
!2453 = distinct !DILexicalBlock(scope: !2448, file: !51, line: 1232, column: 39)
!2454 = !DILocation(line: 1233, column: 51, scope: !2453)
!2455 = !DILocation(line: 1233, column: 92, scope: !2453)
!2456 = !DILocation(line: 1233, column: 50, scope: !2453)
!2457 = !DILocation(line: 1233, column: 13, scope: !2453)
!2458 = !DILocation(line: 1234, column: 13, scope: !2453, atomGroup: 7, atomRank: 1)
!2459 = !DILocation(line: 1236, column: 52, scope: !2441)
!2460 = !DILocation(line: 1236, column: 28, scope: !2441)
!2461 = !DILocation(line: 1236, column: 9, scope: !2441)
!2462 = !DILocation(line: 1237, column: 29, scope: !2441)
!2463 = !DILocation(line: 1237, column: 52, scope: !2441)
!2464 = !DILocation(line: 1237, column: 28, scope: !2441)
!2465 = !DILocation(line: 1237, column: 9, scope: !2441)
!2466 = !DILocation(line: 1238, column: 9, scope: !2441, atomGroup: 8, atomRank: 1)
!2467 = !DILocation(line: 1240, column: 9, scope: !2468, atomGroup: 9, atomRank: 1)
!2468 = distinct !DILexicalBlock(scope: !2423, file: !51, line: 1240, column: 9)
!2469 = !DILocation(line: 1241, column: 52, scope: !2470)
!2470 = distinct !DILexicalBlock(scope: !2468, file: !51, line: 1240, column: 29)
!2471 = !DILocation(line: 1241, column: 28, scope: !2470)
!2472 = !DILocation(line: 1241, column: 9, scope: !2470)
!2473 = !DILocation(line: 1242, column: 9, scope: !2470, atomGroup: 10, atomRank: 1)
!2474 = !DILocation(line: 1244, column: 30, scope: !2423)
!2475 = !DILocation(line: 1244, column: 35, scope: !2423)
!2476 = !DILocation(line: 1244, column: 43, scope: !2423)
!2477 = !DILocation(line: 1244, column: 84, scope: !2423)
!2478 = !DILocation(line: 1244, column: 42, scope: !2423)
!2479 = !DILocation(line: 1244, column: 5, scope: !2423)
!2480 = !DILocation(line: 1245, column: 1, scope: !2423)
!2481 = !DILocation(line: 1245, column: 1, scope: !2423, atomGroup: 11, atomRank: 1)
!2482 = !DISubprogram(name: "GfxLens_DrawFull", scope: !51, file: !51, line: 70, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2483 = !DISubprogram(name: "ScrWarp_Update", scope: !51, file: !51, line: 88, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2484 = distinct !DISubprogram(name: "StgFx_DrawOverlay", scope: !51, file: !51, line: 686, type: !97, scopeLine: 686, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2485 = !DILocation(line: 687, column: 10, scope: !2486)
!2486 = distinct !DILexicalBlock(scope: !2484, file: !51, line: 687, column: 9)
!2487 = !DILocation(line: 687, column: 9, scope: !2486)
!2488 = !DILocation(line: 687, column: 17, scope: !2486, atomGroup: 1, atomRank: 2)
!2489 = !DILocation(line: 687, column: 17, scope: !2486, atomGroup: 1, atomRank: 1)
!2490 = !DILocation(line: 688, column: 9, scope: !2491)
!2491 = distinct !DILexicalBlock(scope: !2486, file: !51, line: 687, column: 23)
!2492 = !DILocation(line: 689, column: 9, scope: !2491)
!2493 = !DILocation(line: 690, column: 9, scope: !2491)
!2494 = !DILocalVariable(name: "i", scope: !2495, file: !51, line: 760, type: !6)
!2495 = distinct !DISubprogram(name: "StgTint_Release", scope: !51, file: !51, line: 758, type: !97, scopeLine: 758, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2496, keyInstructions: true)
!2496 = !{!2497, !2494}
!2497 = !DILocalVariable(name: "tint", scope: !2495, file: !51, line: 759, type: !1804)
!2498 = !DILocation(line: 0, scope: !2495, inlinedAt: !2499)
!2499 = distinct !DILocation(line: 691, column: 9, scope: !2491)
!2500 = !DILocation(line: 763, column: 20, scope: !2501, inlinedAt: !2499)
!2501 = distinct !DILexicalBlock(scope: !2502, file: !51, line: 763, column: 13)
!2502 = distinct !DILexicalBlock(scope: !2503, file: !51, line: 762, column: 37)
!2503 = distinct !DILexicalBlock(scope: !2495, file: !51, line: 762, column: 5)
!2504 = !DILocation(line: 763, column: 31, scope: !2501, inlinedAt: !2499, atomGroup: 5, atomRank: 1)
!2505 = !DILocation(line: 764, column: 25, scope: !2506, inlinedAt: !2499, atomGroup: 7, atomRank: 1)
!2506 = distinct !DILexicalBlock(scope: !2501, file: !51, line: 763, column: 53)
!2507 = !DILocation(line: 765, column: 13, scope: !2506, inlinedAt: !2499)
!2508 = !DILocation(line: 766, column: 9, scope: !2506, inlinedAt: !2499)
!2509 = !DILocation(line: 763, column: 31, scope: !2501, inlinedAt: !2499, atomGroup: 298, atomRank: 1)
!2510 = !DILocation(line: 764, column: 25, scope: !2506, inlinedAt: !2499, atomGroup: 299, atomRank: 1)
!2511 = !DILocation(line: 763, column: 31, scope: !2501, inlinedAt: !2499, atomGroup: 304, atomRank: 1)
!2512 = !DILocation(line: 764, column: 25, scope: !2506, inlinedAt: !2499, atomGroup: 305, atomRank: 1)
!2513 = !DILocation(line: 763, column: 31, scope: !2501, inlinedAt: !2499, atomGroup: 310, atomRank: 1)
!2514 = !DILocation(line: 764, column: 25, scope: !2506, inlinedAt: !2499, atomGroup: 311, atomRank: 1)
!2515 = !DILocation(line: 693, column: 1, scope: !2484, atomGroup: 2, atomRank: 1)
!2516 = !DISubprogram(name: "ScrXfade_PostDraw", scope: !51, file: !51, line: 84, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2517 = !DISubprogram(name: "ScrXfade_Update", scope: !51, file: !51, line: 83, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2518 = distinct !DISubprogram(name: "StgTint_DrawFront", scope: !51, file: !51, line: 812, type: !97, scopeLine: 812, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2519, keyInstructions: true)
!2519 = !{!2520}
!2520 = !DILocalVariable(name: "tint", scope: !2518, file: !51, line: 813, type: !1804)
!2521 = !DILocation(line: 0, scope: !2518)
!2522 = !DILocation(line: 0, scope: !2287, inlinedAt: !2523)
!2523 = distinct !DILocation(line: 815, column: 5, scope: !2518)
!2524 = !DILocation(line: 709, column: 24, scope: !2287, inlinedAt: !2523, atomGroup: 1, atomRank: 2)
!2525 = !DILocation(line: 711, column: 32, scope: !2287, inlinedAt: !2523)
!2526 = !DILocation(line: 711, column: 52, scope: !2287, inlinedAt: !2523)
!2527 = !DILocation(line: 711, column: 38, scope: !2287, inlinedAt: !2523)
!2528 = !DILocation(line: 711, column: 34, scope: !2287, inlinedAt: !2523, atomGroup: 2, atomRank: 2)
!2529 = !DILocation(line: 711, column: 19, scope: !2287, inlinedAt: !2523, atomGroup: 2, atomRank: 1)
!2530 = !DILocation(line: 712, column: 32, scope: !2287, inlinedAt: !2523)
!2531 = !DILocation(line: 712, column: 52, scope: !2287, inlinedAt: !2523)
!2532 = !DILocation(line: 712, column: 38, scope: !2287, inlinedAt: !2523)
!2533 = !DILocation(line: 712, column: 34, scope: !2287, inlinedAt: !2523, atomGroup: 3, atomRank: 2)
!2534 = !DILocation(line: 712, column: 19, scope: !2287, inlinedAt: !2523, atomGroup: 3, atomRank: 1)
!2535 = !DILocation(line: 713, column: 32, scope: !2287, inlinedAt: !2523)
!2536 = !DILocation(line: 713, column: 52, scope: !2287, inlinedAt: !2523)
!2537 = !DILocation(line: 713, column: 38, scope: !2287, inlinedAt: !2523)
!2538 = !DILocation(line: 713, column: 34, scope: !2287, inlinedAt: !2523, atomGroup: 4, atomRank: 2)
!2539 = !DILocation(line: 713, column: 19, scope: !2287, inlinedAt: !2523, atomGroup: 4, atomRank: 1)
!2540 = !DILocation(line: 714, column: 32, scope: !2287, inlinedAt: !2523)
!2541 = !DILocation(line: 714, column: 52, scope: !2287, inlinedAt: !2523)
!2542 = !DILocation(line: 714, column: 38, scope: !2287, inlinedAt: !2523)
!2543 = !DILocation(line: 714, column: 34, scope: !2287, inlinedAt: !2523, atomGroup: 5, atomRank: 2)
!2544 = !DILocation(line: 714, column: 19, scope: !2287, inlinedAt: !2523, atomGroup: 5, atomRank: 1)
!2545 = !DILocation(line: 816, column: 23, scope: !2546, atomGroup: 2, atomRank: 2)
!2546 = distinct !DILexicalBlock(scope: !2518, file: !51, line: 816, column: 9)
!2547 = !DILocation(line: 816, column: 23, scope: !2546, atomGroup: 2, atomRank: 1)
!2548 = !DILocation(line: 817, column: 9, scope: !2549)
!2549 = distinct !DILexicalBlock(scope: !2546, file: !51, line: 816, column: 40)
!2550 = !DILocation(line: 818, column: 5, scope: !2549)
!2551 = !DILocation(line: 0, scope: !2287, inlinedAt: !2552)
!2552 = distinct !DILocation(line: 820, column: 5, scope: !2518)
!2553 = !DILocation(line: 709, column: 24, scope: !2287, inlinedAt: !2552, atomGroup: 1, atomRank: 2)
!2554 = !DILocation(line: 711, column: 32, scope: !2287, inlinedAt: !2552)
!2555 = !DILocation(line: 711, column: 52, scope: !2287, inlinedAt: !2552)
!2556 = !DILocation(line: 711, column: 38, scope: !2287, inlinedAt: !2552)
!2557 = !DILocation(line: 711, column: 34, scope: !2287, inlinedAt: !2552, atomGroup: 2, atomRank: 2)
!2558 = !DILocation(line: 711, column: 19, scope: !2287, inlinedAt: !2552, atomGroup: 2, atomRank: 1)
!2559 = !DILocation(line: 712, column: 32, scope: !2287, inlinedAt: !2552)
!2560 = !DILocation(line: 712, column: 52, scope: !2287, inlinedAt: !2552)
!2561 = !DILocation(line: 712, column: 38, scope: !2287, inlinedAt: !2552)
!2562 = !DILocation(line: 712, column: 34, scope: !2287, inlinedAt: !2552, atomGroup: 3, atomRank: 2)
!2563 = !DILocation(line: 712, column: 19, scope: !2287, inlinedAt: !2552, atomGroup: 3, atomRank: 1)
!2564 = !DILocation(line: 713, column: 32, scope: !2287, inlinedAt: !2552)
!2565 = !DILocation(line: 713, column: 52, scope: !2287, inlinedAt: !2552)
!2566 = !DILocation(line: 713, column: 38, scope: !2287, inlinedAt: !2552)
!2567 = !DILocation(line: 713, column: 34, scope: !2287, inlinedAt: !2552, atomGroup: 4, atomRank: 2)
!2568 = !DILocation(line: 713, column: 19, scope: !2287, inlinedAt: !2552, atomGroup: 4, atomRank: 1)
!2569 = !DILocation(line: 714, column: 32, scope: !2287, inlinedAt: !2552)
!2570 = !DILocation(line: 714, column: 52, scope: !2287, inlinedAt: !2552)
!2571 = !DILocation(line: 714, column: 38, scope: !2287, inlinedAt: !2552)
!2572 = !DILocation(line: 714, column: 34, scope: !2287, inlinedAt: !2552, atomGroup: 5, atomRank: 2)
!2573 = !DILocation(line: 714, column: 19, scope: !2287, inlinedAt: !2552, atomGroup: 5, atomRank: 1)
!2574 = !DILocation(line: 821, column: 23, scope: !2575, atomGroup: 4, atomRank: 2)
!2575 = distinct !DILexicalBlock(scope: !2518, file: !51, line: 821, column: 9)
!2576 = !DILocation(line: 821, column: 23, scope: !2575, atomGroup: 4, atomRank: 1)
!2577 = !DILocation(line: 822, column: 9, scope: !2578)
!2578 = distinct !DILexicalBlock(scope: !2575, file: !51, line: 821, column: 40)
!2579 = !DILocation(line: 823, column: 5, scope: !2578)
!2580 = !DILocation(line: 824, column: 1, scope: !2518, atomGroup: 5, atomRank: 1)
!2581 = !DILocation(line: 0, scope: !2495)
!2582 = !DILocation(line: 763, column: 20, scope: !2501)
!2583 = !DILocation(line: 763, column: 31, scope: !2501, atomGroup: 5, atomRank: 1)
!2584 = !DILocation(line: 764, column: 25, scope: !2506, atomGroup: 7, atomRank: 1)
!2585 = !DILocation(line: 765, column: 13, scope: !2506)
!2586 = !DILocation(line: 766, column: 9, scope: !2506)
!2587 = !DILocation(line: 763, column: 31, scope: !2501, atomGroup: 298, atomRank: 1)
!2588 = !DILocation(line: 764, column: 25, scope: !2506, atomGroup: 299, atomRank: 1)
!2589 = !DILocation(line: 763, column: 31, scope: !2501, atomGroup: 304, atomRank: 1)
!2590 = !DILocation(line: 764, column: 25, scope: !2506, atomGroup: 305, atomRank: 1)
!2591 = !DILocation(line: 763, column: 31, scope: !2501, atomGroup: 310, atomRank: 1)
!2592 = !DILocation(line: 764, column: 25, scope: !2506, atomGroup: 311, atomRank: 1)
!2593 = !DILocation(line: 768, column: 1, scope: !2495, atomGroup: 11, atomRank: 1)
!2594 = distinct !DISubprogram(name: "StgFx_DrawPreNoCheck", scope: !51, file: !51, line: 696, type: !97, scopeLine: 696, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2595 = !DILocation(line: 697, column: 10, scope: !2596)
!2596 = distinct !DILexicalBlock(scope: !2594, file: !51, line: 697, column: 9)
!2597 = !DILocation(line: 697, column: 9, scope: !2596)
!2598 = !DILocation(line: 697, column: 17, scope: !2596, atomGroup: 1, atomRank: 2)
!2599 = !DILocation(line: 697, column: 17, scope: !2596, atomGroup: 1, atomRank: 1)
!2600 = !DILocation(line: 698, column: 9, scope: !2601)
!2601 = distinct !DILexicalBlock(scope: !2596, file: !51, line: 697, column: 23)
!2602 = !DILocation(line: 699, column: 9, scope: !2601)
!2603 = !DILocation(line: 700, column: 9, scope: !2601)
!2604 = !DILocation(line: 701, column: 9, scope: !2601)
!2605 = !DILocation(line: 702, column: 9, scope: !2601)
!2606 = !DILocation(line: 703, column: 9, scope: !2601)
!2607 = !DILocation(line: 704, column: 5, scope: !2601)
!2608 = !DILocation(line: 705, column: 1, scope: !2594, atomGroup: 2, atomRank: 1)
!2609 = !DILocation(line: 0, scope: !2287)
!2610 = !DILocation(line: 709, column: 24, scope: !2287)
!2611 = !DILocation(line: 709, column: 24, scope: !2287, atomGroup: 1, atomRank: 2)
!2612 = !DILocation(line: 711, column: 27, scope: !2287)
!2613 = !DILocation(line: 711, column: 32, scope: !2287)
!2614 = !DILocation(line: 711, column: 46, scope: !2287)
!2615 = !DILocation(line: 711, column: 52, scope: !2287)
!2616 = !DILocation(line: 711, column: 38, scope: !2287)
!2617 = !DILocation(line: 711, column: 34, scope: !2287, atomGroup: 2, atomRank: 2)
!2618 = !DILocation(line: 711, column: 19, scope: !2287, atomGroup: 2, atomRank: 1)
!2619 = !DILocation(line: 712, column: 32, scope: !2287)
!2620 = !DILocation(line: 712, column: 52, scope: !2287)
!2621 = !DILocation(line: 712, column: 38, scope: !2287)
!2622 = !DILocation(line: 712, column: 34, scope: !2287, atomGroup: 3, atomRank: 2)
!2623 = !DILocation(line: 712, column: 17, scope: !2287)
!2624 = !DILocation(line: 712, column: 19, scope: !2287, atomGroup: 3, atomRank: 1)
!2625 = !DILocation(line: 713, column: 32, scope: !2287)
!2626 = !DILocation(line: 713, column: 52, scope: !2287)
!2627 = !DILocation(line: 713, column: 38, scope: !2287)
!2628 = !DILocation(line: 713, column: 34, scope: !2287, atomGroup: 4, atomRank: 2)
!2629 = !DILocation(line: 713, column: 17, scope: !2287)
!2630 = !DILocation(line: 713, column: 19, scope: !2287, atomGroup: 4, atomRank: 1)
!2631 = !DILocation(line: 714, column: 32, scope: !2287)
!2632 = !DILocation(line: 714, column: 52, scope: !2287)
!2633 = !DILocation(line: 714, column: 38, scope: !2287)
!2634 = !DILocation(line: 714, column: 34, scope: !2287, atomGroup: 5, atomRank: 2)
!2635 = !DILocation(line: 714, column: 17, scope: !2287)
!2636 = !DILocation(line: 714, column: 19, scope: !2287, atomGroup: 5, atomRank: 1)
!2637 = !DILocation(line: 715, column: 1, scope: !2287, atomGroup: 6, atomRank: 1)
!2638 = !DISubprogram(name: "Ramp_Stop", scope: !1814, file: !1814, line: 39, type: !2639, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2639 = !DISubroutineType(types: !2640)
!2640 = !{null, !2641}
!2641 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1813, size: 64)
!2642 = !DISubprogram(name: "Ramp_Step", scope: !1814, file: !1814, line: 41, type: !2643, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2643 = !DISubroutineType(types: !2644)
!2644 = !{!6, !2641}
!2645 = !DISubprogram(name: "Port_GroundChargeSkyLevel", scope: !51, file: !51, line: 776, type: !2646, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2646 = !DISubroutineType(types: !2647)
!2647 = !{!7}
!2648 = !DISubprogram(name: "GfxPost_DrawTintRect", scope: !51, file: !51, line: 66, type: !2649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2649 = !DISubroutineType(types: !2650)
!2650 = !{null, !18, !221}
!2651 = !DISubprogram(name: "Port_GroundChargeStormLevel", scope: !51, file: !51, line: 781, type: !2646, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2652 = !DISubprogram(name: "BtlChar_FrameMod", scope: !51, file: !51, line: 781, type: !2653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2653 = !DISubroutineType(types: !2654)
!2654 = !{!7, !7}
!2655 = distinct !DISubprogram(name: "StgTint_Start", scope: !51, file: !51, line: 830, type: !2656, scopeLine: 830, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2658, keyInstructions: true)
!2656 = !DISubroutineType(types: !2657)
!2657 = !{null, !27, !6, !3}
!2658 = !{!2659, !2660, !2661, !2662, !2672, !2673}
!2659 = !DILocalVariable(name: "slot", arg: 1, scope: !2655, file: !51, line: 830, type: !27)
!2660 = !DILocalVariable(name: "dir", arg: 2, scope: !2655, file: !51, line: 830, type: !6)
!2661 = !DILocalVariable(name: "seconds", arg: 3, scope: !2655, file: !51, line: 830, type: !3)
!2662 = !DILocalVariable(name: "colors", scope: !2655, file: !51, line: 831, type: !2663)
!2663 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2664, size: 1024, align: 128, elements: !2671)
!2664 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgTintColor", file: !75, line: 129, baseType: !2665)
!2665 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgTintColor", file: !75, line: 127, size: 128, align: 128, elements: !2666)
!2666 = !{!2667, !2668, !2669, !2670}
!2667 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2665, file: !75, line: 128, baseType: !3, size: 32)
!2668 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2665, file: !75, line: 128, baseType: !3, size: 32, offset: 32)
!2669 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !2665, file: !75, line: 128, baseType: !3, size: 32, offset: 64)
!2670 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2665, file: !75, line: 128, baseType: !3, size: 32, offset: 96)
!2671 = !{!30, !24}
!2672 = !DILocalVariable(name: "stage", scope: !2655, file: !51, line: 837, type: !355)
!2673 = !DILocalVariable(name: "tint", scope: !2655, file: !51, line: 838, type: !1804)
!2674 = distinct !DIAssignID()
!2675 = !DILocation(line: 0, scope: !2655)
!2676 = !DILocation(line: 831, column: 5, scope: !2655)
!2677 = !DILocation(line: 831, column: 18, scope: !2655, atomGroup: 1, atomRank: 1)
!2678 = distinct !DIAssignID()
!2679 = !DILocation(line: 840, column: 13, scope: !2655, atomGroup: 2, atomRank: 3)
!2680 = !DILocation(line: 840, column: 13, scope: !2655, atomGroup: 2, atomRank: 2)
!2681 = !DILocation(line: 841, column: 15, scope: !2682, atomGroup: 3, atomRank: 2)
!2682 = distinct !DILexicalBlock(scope: !2655, file: !51, line: 841, column: 9)
!2683 = !DILocation(line: 841, column: 15, scope: !2682, atomGroup: 3, atomRank: 1)
!2684 = !DILocation(line: 842, column: 26, scope: !2685, atomGroup: 4, atomRank: 3)
!2685 = distinct !DILexicalBlock(scope: !2682, file: !51, line: 841, column: 21)
!2686 = !DILocation(line: 842, column: 26, scope: !2685, atomGroup: 4, atomRank: 2)
!2687 = !DILocation(line: 842, column: 24, scope: !2685, atomGroup: 4, atomRank: 1)
!2688 = distinct !DIAssignID()
!2689 = !DILocation(line: 843, column: 26, scope: !2685)
!2690 = !DILocation(line: 843, column: 26, scope: !2685, atomGroup: 5, atomRank: 3)
!2691 = !DILocation(line: 843, column: 26, scope: !2685, atomGroup: 5, atomRank: 2)
!2692 = !DILocation(line: 843, column: 22, scope: !2685)
!2693 = !DILocation(line: 843, column: 24, scope: !2685, atomGroup: 5, atomRank: 1)
!2694 = distinct !DIAssignID()
!2695 = !DILocation(line: 844, column: 26, scope: !2685)
!2696 = !DILocation(line: 844, column: 26, scope: !2685, atomGroup: 6, atomRank: 3)
!2697 = !DILocation(line: 844, column: 26, scope: !2685, atomGroup: 6, atomRank: 2)
!2698 = !DILocation(line: 844, column: 22, scope: !2685)
!2699 = !DILocation(line: 844, column: 24, scope: !2685, atomGroup: 6, atomRank: 1)
!2700 = distinct !DIAssignID()
!2701 = !DILocation(line: 845, column: 26, scope: !2685)
!2702 = !DILocation(line: 845, column: 26, scope: !2685, atomGroup: 7, atomRank: 3)
!2703 = !DILocation(line: 845, column: 26, scope: !2685, atomGroup: 7, atomRank: 2)
!2704 = !DILocation(line: 845, column: 22, scope: !2685)
!2705 = !DILocation(line: 845, column: 24, scope: !2685, atomGroup: 7, atomRank: 1)
!2706 = distinct !DIAssignID()
!2707 = !DILocation(line: 846, column: 26, scope: !2685)
!2708 = !DILocation(line: 846, column: 26, scope: !2685, atomGroup: 8, atomRank: 3)
!2709 = !DILocation(line: 846, column: 26, scope: !2685, atomGroup: 8, atomRank: 2)
!2710 = !DILocation(line: 846, column: 9, scope: !2685)
!2711 = !DILocation(line: 846, column: 24, scope: !2685, atomGroup: 8, atomRank: 1)
!2712 = distinct !DIAssignID()
!2713 = !DILocation(line: 847, column: 26, scope: !2685)
!2714 = !DILocation(line: 847, column: 26, scope: !2685, atomGroup: 9, atomRank: 3)
!2715 = !DILocation(line: 847, column: 26, scope: !2685, atomGroup: 9, atomRank: 2)
!2716 = !DILocation(line: 847, column: 22, scope: !2685)
!2717 = !DILocation(line: 847, column: 24, scope: !2685, atomGroup: 9, atomRank: 1)
!2718 = distinct !DIAssignID()
!2719 = !DILocation(line: 848, column: 26, scope: !2685)
!2720 = !DILocation(line: 848, column: 26, scope: !2685, atomGroup: 10, atomRank: 3)
!2721 = !DILocation(line: 848, column: 26, scope: !2685, atomGroup: 10, atomRank: 2)
!2722 = !DILocation(line: 848, column: 22, scope: !2685)
!2723 = !DILocation(line: 848, column: 24, scope: !2685, atomGroup: 10, atomRank: 1)
!2724 = distinct !DIAssignID()
!2725 = !DILocation(line: 849, column: 26, scope: !2685)
!2726 = !DILocation(line: 849, column: 26, scope: !2685, atomGroup: 11, atomRank: 3)
!2727 = !DILocation(line: 849, column: 26, scope: !2685, atomGroup: 11, atomRank: 2)
!2728 = !DILocation(line: 849, column: 22, scope: !2685)
!2729 = !DILocation(line: 849, column: 24, scope: !2685, atomGroup: 11, atomRank: 1)
!2730 = distinct !DIAssignID()
!2731 = !DILocation(line: 850, column: 5, scope: !2685)
!2732 = !DILocation(line: 851, column: 14, scope: !2733, atomGroup: 12, atomRank: 2)
!2733 = distinct !DILexicalBlock(scope: !2655, file: !51, line: 851, column: 9)
!2734 = !DILocation(line: 851, column: 14, scope: !2733, atomGroup: 12, atomRank: 1)
!2735 = !DILocation(line: 854, column: 13, scope: !2655)
!2736 = !DILocation(line: 854, column: 13, scope: !2655, atomGroup: 14, atomRank: 3)
!2737 = !DILocation(line: 854, column: 12, scope: !2655, atomGroup: 14, atomRank: 2)
!2738 = !DILocation(line: 855, column: 17, scope: !2739)
!2739 = distinct !DILexicalBlock(scope: !2655, file: !51, line: 855, column: 9)
!2740 = !DILocation(line: 855, column: 11, scope: !2739)
!2741 = !DILocation(line: 855, column: 23, scope: !2739)
!2742 = !DILocation(line: 855, column: 23, scope: !2739, atomGroup: 15, atomRank: 2)
!2743 = !DILocation(line: 855, column: 9, scope: !2739, atomGroup: 15, atomRank: 1)
!2744 = !DILocation(line: 856, column: 17, scope: !2745, atomGroup: 16, atomRank: 2)
!2745 = distinct !DILexicalBlock(scope: !2746, file: !51, line: 856, column: 13)
!2746 = distinct !DILexicalBlock(scope: !2739, file: !51, line: 855, column: 29)
!2747 = !DILocation(line: 856, column: 17, scope: !2745, atomGroup: 16, atomRank: 1)
!2748 = !DILocation(line: 859, column: 21, scope: !2746, atomGroup: 18, atomRank: 1)
!2749 = !DILocation(line: 860, column: 26, scope: !2746)
!2750 = !DILocation(line: 860, column: 19, scope: !2746)
!2751 = !DILocation(line: 860, column: 57, scope: !2746)
!2752 = !DILocation(line: 860, column: 9, scope: !2746)
!2753 = !DILocation(line: 861, column: 26, scope: !2746)
!2754 = !DILocation(line: 861, column: 19, scope: !2746)
!2755 = !DILocation(line: 861, column: 72, scope: !2746)
!2756 = !DILocation(line: 861, column: 55, scope: !2746)
!2757 = !DILocation(line: 861, column: 9, scope: !2746)
!2758 = !DILocation(line: 862, column: 25, scope: !2746)
!2759 = !DILocation(line: 862, column: 18, scope: !2746)
!2760 = !DILocation(line: 862, column: 9, scope: !2746)
!2761 = !DILocation(line: 863, column: 5, scope: !2746)
!2762 = !DILocation(line: 864, column: 17, scope: !2763, atomGroup: 19, atomRank: 2)
!2763 = distinct !DILexicalBlock(scope: !2764, file: !51, line: 864, column: 13)
!2764 = distinct !DILexicalBlock(scope: !2739, file: !51, line: 863, column: 12)
!2765 = !DILocation(line: 864, column: 17, scope: !2763, atomGroup: 19, atomRank: 1)
!2766 = !DILocation(line: 865, column: 29, scope: !2767)
!2767 = distinct !DILexicalBlock(scope: !2768, file: !51, line: 865, column: 17)
!2768 = distinct !DILexicalBlock(scope: !2763, file: !51, line: 864, column: 23)
!2769 = !DILocation(line: 865, column: 29, scope: !2767, atomGroup: 20, atomRank: 2)
!2770 = !DILocation(line: 865, column: 29, scope: !2767, atomGroup: 20, atomRank: 1)
!2771 = !DILocation(line: 870, column: 29, scope: !2772)
!2772 = distinct !DILexicalBlock(scope: !2773, file: !51, line: 870, column: 17)
!2773 = distinct !DILexicalBlock(scope: !2763, file: !51, line: 869, column: 16)
!2774 = !DILocation(line: 870, column: 29, scope: !2772, atomGroup: 23, atomRank: 2)
!2775 = !DILocation(line: 870, column: 29, scope: !2772, atomGroup: 23, atomRank: 1)
!2776 = !DILocation(line: 0, scope: !2763)
!2777 = !DILocation(line: 875, column: 26, scope: !2764)
!2778 = !DILocation(line: 875, column: 19, scope: !2764)
!2779 = !DILocation(line: 875, column: 9, scope: !2764)
!2780 = !DILocation(line: 876, column: 26, scope: !2764)
!2781 = !DILocation(line: 876, column: 19, scope: !2764)
!2782 = !DILocation(line: 876, column: 55, scope: !2764)
!2783 = !DILocation(line: 876, column: 72, scope: !2764)
!2784 = !DILocation(line: 876, column: 9, scope: !2764)
!2785 = !DILocation(line: 877, column: 25, scope: !2764)
!2786 = !DILocation(line: 877, column: 18, scope: !2764)
!2787 = !DILocation(line: 877, column: 9, scope: !2764)
!2788 = !DILocation(line: 879, column: 23, scope: !2655)
!2789 = !DILocation(line: 879, column: 16, scope: !2655)
!2790 = !DILocation(line: 879, column: 5, scope: !2655)
!2791 = !DILocation(line: 880, column: 1, scope: !2655)
!2792 = !DILocation(line: 880, column: 1, scope: !2655, atomGroup: 26, atomRank: 1)
!2793 = !DISubprogram(name: "BtlStage_GetList80", scope: !51, file: !51, line: 44, type: !2794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2794 = !DISubroutineType(types: !2795)
!2795 = !{!2796}
!2796 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !107, size: 64)
!2797 = !DISubprogram(name: "Ramp_Start", scope: !1814, file: !1814, line: 40, type: !2798, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2798 = !DISubroutineType(types: !2799)
!2799 = !{null, !2641, !3, !3, !3}
!2800 = distinct !DISubprogram(name: "StgTint_GetColor0", scope: !51, file: !51, line: 883, type: !2801, scopeLine: 883, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2804, keyInstructions: true)
!2801 = !DISubroutineType(types: !2802)
!2802 = !{null, !2803}
!2803 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!2804 = !{!2805}
!2805 = !DILocalVariable(name: "out", arg: 1, scope: !2800, file: !51, line: 883, type: !2803)
!2806 = !DILocation(line: 0, scope: !2800)
!2807 = !DILocation(line: 884, column: 14, scope: !2800, atomGroup: 1, atomRank: 2)
!2808 = !DILocation(line: 884, column: 12, scope: !2800, atomGroup: 1, atomRank: 1)
!2809 = !DILocation(line: 885, column: 14, scope: !2800, atomGroup: 2, atomRank: 2)
!2810 = !DILocation(line: 885, column: 5, scope: !2800)
!2811 = !DILocation(line: 885, column: 12, scope: !2800, atomGroup: 2, atomRank: 1)
!2812 = !DILocation(line: 886, column: 14, scope: !2800, atomGroup: 3, atomRank: 2)
!2813 = !DILocation(line: 886, column: 5, scope: !2800)
!2814 = !DILocation(line: 886, column: 12, scope: !2800, atomGroup: 3, atomRank: 1)
!2815 = !DILocation(line: 887, column: 14, scope: !2800, atomGroup: 4, atomRank: 2)
!2816 = !DILocation(line: 887, column: 5, scope: !2800)
!2817 = !DILocation(line: 887, column: 12, scope: !2800, atomGroup: 4, atomRank: 1)
!2818 = !DILocation(line: 888, column: 1, scope: !2800, atomGroup: 5, atomRank: 1)
!2819 = distinct !DISubprogram(name: "StgTint_GetWork", scope: !51, file: !51, line: 891, type: !2820, scopeLine: 891, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2820 = !DISubroutineType(types: !2821)
!2821 = !{!2822}
!2822 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1829, size: 64)
!2823 = !DILocation(line: 892, column: 5, scope: !2819, atomGroup: 1, atomRank: 1)
!2824 = distinct !DISubprogram(name: "StgTint_IsOn", scope: !51, file: !51, line: 896, type: !2825, scopeLine: 896, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2827, keyInstructions: true)
!2825 = !DISubroutineType(types: !2826)
!2826 = !{!6, !27}
!2827 = !{!2828}
!2828 = !DILocalVariable(name: "slot", arg: 1, scope: !2824, file: !51, line: 896, type: !27)
!2829 = !DILocation(line: 0, scope: !2824)
!2830 = !DILocation(line: 897, column: 14, scope: !2831, atomGroup: 1, atomRank: 2)
!2831 = distinct !DILexicalBlock(scope: !2824, file: !51, line: 897, column: 9)
!2832 = !DILocation(line: 897, column: 14, scope: !2831, atomGroup: 1, atomRank: 1)
!2833 = !DILocation(line: 900, column: 12, scope: !2824)
!2834 = !DILocation(line: 900, column: 32, scope: !2824)
!2835 = !DILocation(line: 900, column: 38, scope: !2824, atomGroup: 3, atomRank: 2)
!2836 = !DILocation(line: 900, column: 5, scope: !2824, atomGroup: 3, atomRank: 1)
!2837 = distinct !DISubprogram(name: "StgBlur_BeginDraw", scope: !51, file: !51, line: 904, type: !2838, scopeLine: 904, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2845, keyInstructions: true)
!2838 = !DISubroutineType(types: !2839)
!2839 = !{null, !2840, !6, !6, !6, !6, !6, !6}
!2840 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2841, size: 64)
!2841 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgBlurDraw", file: !75, line: 152, baseType: !2842)
!2842 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgBlurDraw", file: !75, line: 150, size: 32, elements: !2843)
!2843 = !{!2844}
!2844 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !2842, file: !75, line: 151, baseType: !8, size: 32)
!2845 = !{!2846, !2847, !2848, !2849, !2850, !2851, !2852}
!2846 = !DILocalVariable(name: "d", arg: 1, scope: !2837, file: !51, line: 904, type: !2840)
!2847 = !DILocalVariable(name: "x0", arg: 2, scope: !2837, file: !51, line: 904, type: !6)
!2848 = !DILocalVariable(name: "srcW", arg: 3, scope: !2837, file: !51, line: 904, type: !6)
!2849 = !DILocalVariable(name: "width", arg: 4, scope: !2837, file: !51, line: 904, type: !6)
!2850 = !DILocalVariable(name: "srcH", arg: 5, scope: !2837, file: !51, line: 904, type: !6)
!2851 = !DILocalVariable(name: "dstW", arg: 6, scope: !2837, file: !51, line: 904, type: !6)
!2852 = !DILocalVariable(name: "dstH", arg: 7, scope: !2837, file: !51, line: 904, type: !6)
!2853 = !DILocation(line: 0, scope: !2837)
!2854 = !DILocation(line: 905, column: 39, scope: !2837, atomGroup: 1, atomRank: 3)
!2855 = !DILocation(line: 905, column: 12, scope: !2837, atomGroup: 1, atomRank: 2)
!2856 = !DILocation(line: 905, column: 10, scope: !2837, atomGroup: 1, atomRank: 1)
!2857 = !DILocation(line: 906, column: 5, scope: !2837)
!2858 = !DILocation(line: 907, column: 8, scope: !2837)
!2859 = !DILocation(line: 907, column: 16, scope: !2837, atomGroup: 2, atomRank: 1)
!2860 = !DILocation(line: 908, column: 8, scope: !2837)
!2861 = !DILocation(line: 908, column: 5, scope: !2837)
!2862 = !DILocation(line: 908, column: 16, scope: !2837, atomGroup: 3, atomRank: 1)
!2863 = !DILocation(line: 909, column: 9, scope: !2837)
!2864 = !DILocation(line: 909, column: 9, scope: !2837, atomGroup: 4, atomRank: 2)
!2865 = !DILocation(line: 909, column: 9, scope: !2837, atomGroup: 4, atomRank: 1)
!2866 = !DILocation(line: 910, column: 16, scope: !2837, atomGroup: 5, atomRank: 1)
!2867 = !DILocation(line: 911, column: 8, scope: !2837)
!2868 = !DILocation(line: 911, column: 5, scope: !2837)
!2869 = !DILocation(line: 911, column: 16, scope: !2837, atomGroup: 6, atomRank: 1)
!2870 = !DILocation(line: 912, column: 9, scope: !2837)
!2871 = !DILocation(line: 912, column: 9, scope: !2837, atomGroup: 7, atomRank: 2)
!2872 = !DILocation(line: 912, column: 9, scope: !2837, atomGroup: 7, atomRank: 1)
!2873 = !DILocation(line: 913, column: 16, scope: !2837, atomGroup: 8, atomRank: 1)
!2874 = !DILocation(line: 914, column: 8, scope: !2837)
!2875 = !DILocation(line: 914, column: 5, scope: !2837)
!2876 = !DILocation(line: 914, column: 16, scope: !2837, atomGroup: 9, atomRank: 1)
!2877 = !DILocation(line: 915, column: 9, scope: !2837)
!2878 = !DILocation(line: 915, column: 9, scope: !2837, atomGroup: 10, atomRank: 2)
!2879 = !DILocation(line: 915, column: 9, scope: !2837, atomGroup: 10, atomRank: 1)
!2880 = !DILocation(line: 916, column: 25, scope: !2837)
!2881 = !DILocation(line: 916, column: 31, scope: !2837)
!2882 = !DILocation(line: 916, column: 18, scope: !2837)
!2883 = !DILocation(line: 916, column: 18, scope: !2837, atomGroup: 11, atomRank: 2)
!2884 = !DILocation(line: 916, column: 16, scope: !2837, atomGroup: 11, atomRank: 1)
!2885 = !DILocation(line: 917, column: 8, scope: !2837)
!2886 = !DILocation(line: 917, column: 5, scope: !2837)
!2887 = !DILocation(line: 917, column: 16, scope: !2837, atomGroup: 12, atomRank: 1)
!2888 = !DILocation(line: 918, column: 9, scope: !2837)
!2889 = !DILocation(line: 918, column: 9, scope: !2837, atomGroup: 13, atomRank: 2)
!2890 = !DILocation(line: 918, column: 9, scope: !2837, atomGroup: 13, atomRank: 1)
!2891 = !DILocation(line: 919, column: 16, scope: !2837, atomGroup: 14, atomRank: 1)
!2892 = !DILocation(line: 920, column: 8, scope: !2837)
!2893 = !DILocation(line: 920, column: 5, scope: !2837)
!2894 = !DILocation(line: 920, column: 16, scope: !2837, atomGroup: 15, atomRank: 1)
!2895 = !DILocation(line: 921, column: 9, scope: !2837)
!2896 = !DILocation(line: 921, column: 9, scope: !2837, atomGroup: 16, atomRank: 2)
!2897 = !DILocation(line: 921, column: 9, scope: !2837, atomGroup: 16, atomRank: 1)
!2898 = !DILocation(line: 922, column: 42, scope: !2837)
!2899 = !DILocation(line: 922, column: 31, scope: !2837)
!2900 = !DILocation(line: 922, column: 47, scope: !2837)
!2901 = !DILocation(line: 922, column: 87, scope: !2837)
!2902 = !DILocation(line: 922, column: 76, scope: !2837)
!2903 = !DILocation(line: 922, column: 92, scope: !2837)
!2904 = !DILocation(line: 922, column: 73, scope: !2837, atomGroup: 17, atomRank: 2)
!2905 = !DILocation(line: 922, column: 16, scope: !2837, atomGroup: 17, atomRank: 1)
!2906 = !DILocation(line: 923, column: 8, scope: !2837)
!2907 = !DILocation(line: 923, column: 5, scope: !2837)
!2908 = !DILocation(line: 923, column: 16, scope: !2837, atomGroup: 18, atomRank: 1)
!2909 = !DILocation(line: 924, column: 9, scope: !2837)
!2910 = !DILocation(line: 924, column: 9, scope: !2837, atomGroup: 19, atomRank: 2)
!2911 = !DILocation(line: 924, column: 9, scope: !2837, atomGroup: 19, atomRank: 1)
!2912 = !DILocation(line: 925, column: 78, scope: !2837)
!2913 = !DILocation(line: 925, column: 67, scope: !2837)
!2914 = !DILocation(line: 925, column: 83, scope: !2837)
!2915 = !DILocation(line: 925, column: 123, scope: !2837)
!2916 = !DILocation(line: 925, column: 112, scope: !2837)
!2917 = !DILocation(line: 925, column: 128, scope: !2837)
!2918 = !DILocation(line: 925, column: 109, scope: !2837, atomGroup: 20, atomRank: 2)
!2919 = !DILocation(line: 925, column: 16, scope: !2837, atomGroup: 20, atomRank: 1)
!2920 = !DILocation(line: 926, column: 8, scope: !2837)
!2921 = !DILocation(line: 926, column: 5, scope: !2837)
!2922 = !DILocation(line: 926, column: 16, scope: !2837, atomGroup: 21, atomRank: 1)
!2923 = !DILocation(line: 927, column: 9, scope: !2837)
!2924 = !DILocation(line: 927, column: 9, scope: !2837, atomGroup: 22, atomRank: 2)
!2925 = !DILocation(line: 927, column: 9, scope: !2837, atomGroup: 22, atomRank: 1)
!2926 = !DILocation(line: 928, column: 1, scope: !2837, atomGroup: 23, atomRank: 1)
!2927 = distinct !DISubprogram(name: "StgBlur_EndDraw", scope: !51, file: !51, line: 931, type: !2928, scopeLine: 931, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2930, keyInstructions: true)
!2928 = !DISubroutineType(types: !2929)
!2929 = !{null, !2840}
!2930 = !{!2931}
!2931 = !DILocalVariable(name: "d", arg: 1, scope: !2927, file: !51, line: 931, type: !2840)
!2932 = !DILocation(line: 0, scope: !2927)
!2933 = !DILocation(line: 932, column: 45, scope: !2927)
!2934 = !DILocation(line: 932, column: 19, scope: !2927)
!2935 = !DILocation(line: 932, column: 5, scope: !2927)
!2936 = !DILocation(line: 933, column: 1, scope: !2927, atomGroup: 1, atomRank: 1)
!2937 = distinct !DISubprogram(name: "StgBlur_PutStripTag", scope: !51, file: !51, line: 937, type: !2938, scopeLine: 937, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2940, keyInstructions: true)
!2938 = !DISubroutineType(types: !2939)
!2939 = !{null, !2840, !6, !6}
!2940 = !{!2941, !2942, !2943}
!2941 = !DILocalVariable(name: "d", arg: 1, scope: !2937, file: !51, line: 937, type: !2840)
!2942 = !DILocalVariable(name: "nVerts", arg: 2, scope: !2937, file: !51, line: 937, type: !6)
!2943 = !DILocalVariable(name: "unused", arg: 3, scope: !2937, file: !51, line: 937, type: !6)
!2944 = !DILocation(line: 0, scope: !2937)
!2945 = !DILocation(line: 938, column: 8, scope: !2937)
!2946 = !DILocation(line: 938, column: 16, scope: !2937, atomGroup: 1, atomRank: 1)
!2947 = !DILocation(line: 939, column: 8, scope: !2937)
!2948 = !DILocation(line: 939, column: 5, scope: !2937)
!2949 = !DILocation(line: 939, column: 16, scope: !2937, atomGroup: 2, atomRank: 1)
!2950 = !DILocation(line: 940, column: 9, scope: !2937)
!2951 = !DILocation(line: 940, column: 9, scope: !2937, atomGroup: 3, atomRank: 2)
!2952 = !DILocation(line: 940, column: 9, scope: !2937, atomGroup: 3, atomRank: 1)
!2953 = !DILocation(line: 941, column: 16, scope: !2937, atomGroup: 4, atomRank: 1)
!2954 = !DILocation(line: 942, column: 8, scope: !2937)
!2955 = !DILocation(line: 942, column: 5, scope: !2937)
!2956 = !DILocation(line: 942, column: 16, scope: !2937, atomGroup: 5, atomRank: 1)
!2957 = !DILocation(line: 943, column: 9, scope: !2937)
!2958 = !DILocation(line: 943, column: 9, scope: !2937, atomGroup: 6, atomRank: 2)
!2959 = !DILocation(line: 943, column: 9, scope: !2937, atomGroup: 6, atomRank: 1)
!2960 = !DILocation(line: 944, column: 31, scope: !2937)
!2961 = !DILocation(line: 944, column: 18, scope: !2937)
!2962 = !DILocation(line: 944, column: 41, scope: !2937, atomGroup: 7, atomRank: 2)
!2963 = !DILocation(line: 944, column: 16, scope: !2937, atomGroup: 7, atomRank: 1)
!2964 = !DILocation(line: 945, column: 8, scope: !2937)
!2965 = !DILocation(line: 945, column: 5, scope: !2937)
!2966 = !DILocation(line: 945, column: 16, scope: !2937, atomGroup: 8, atomRank: 1)
!2967 = !DILocation(line: 946, column: 9, scope: !2937)
!2968 = !DILocation(line: 946, column: 9, scope: !2937, atomGroup: 9, atomRank: 2)
!2969 = !DILocation(line: 946, column: 9, scope: !2937, atomGroup: 9, atomRank: 1)
!2970 = !DILocation(line: 947, column: 1, scope: !2937, atomGroup: 10, atomRank: 1)
!2971 = distinct !DISubprogram(name: "StgBlur_Nop", scope: !51, file: !51, line: 950, type: !2928, scopeLine: 950, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2972, keyInstructions: true)
!2972 = !{!2973}
!2973 = !DILocalVariable(name: "d", arg: 1, scope: !2971, file: !51, line: 950, type: !2840)
!2974 = !DILocation(line: 0, scope: !2971)
!2975 = !DILocation(line: 951, column: 1, scope: !2971, atomGroup: 1, atomRank: 1)
!2976 = !DILocation(line: 0, scope: !1706)
!2977 = !DILocation(line: 1267, column: 29, scope: !1706)
!2978 = !DILocation(line: 1267, column: 34, scope: !1706)
!2979 = !DILocation(line: 1267, column: 36, scope: !1706)
!2980 = !DILocation(line: 1267, column: 31, scope: !1706)
!2981 = !DILocation(line: 1267, column: 45, scope: !1706)
!2982 = !DILocation(line: 1267, column: 47, scope: !1706)
!2983 = !DILocation(line: 1267, column: 42, scope: !1706)
!2984 = !DILocation(line: 1267, column: 57, scope: !1706)
!2985 = !DILocation(line: 1267, column: 59, scope: !1706)
!2986 = !DILocation(line: 1267, column: 54, scope: !1706)
!2987 = !DILocation(line: 0, scope: !1717, inlinedAt: !2988)
!2988 = distinct !DILocation(line: 1267, column: 5, scope: !1706)
!2989 = !DILocation(line: 1272, column: 30, scope: !1717, inlinedAt: !2988)
!2990 = !DILocation(line: 1272, column: 45, scope: !1717, inlinedAt: !2988)
!2991 = !DILocation(line: 1272, column: 53, scope: !1717, inlinedAt: !2988, atomGroup: 1, atomRank: 1)
!2992 = !DILocation(line: 1268, column: 1, scope: !1706, atomGroup: 1, atomRank: 1)
!2993 = !DILocation(line: 0, scope: !1728)
!2994 = !DILocation(line: 1277, column: 29, scope: !1728)
!2995 = !DILocation(line: 1277, column: 34, scope: !1728)
!2996 = !DILocation(line: 1277, column: 36, scope: !1728)
!2997 = !DILocation(line: 1277, column: 31, scope: !1728)
!2998 = !DILocation(line: 1277, column: 45, scope: !1728)
!2999 = !DILocation(line: 1277, column: 47, scope: !1728)
!3000 = !DILocation(line: 1277, column: 42, scope: !1728)
!3001 = !DILocation(line: 1277, column: 57, scope: !1728)
!3002 = !DILocation(line: 1277, column: 59, scope: !1728)
!3003 = !DILocation(line: 1277, column: 54, scope: !1728)
!3004 = !DILocation(line: 0, scope: !1737, inlinedAt: !3005)
!3005 = distinct !DILocation(line: 1277, column: 5, scope: !1728)
!3006 = !DILocation(line: 1282, column: 30, scope: !1737, inlinedAt: !3005)
!3007 = !DILocation(line: 1282, column: 5, scope: !1737, inlinedAt: !3005)
!3008 = !DILocation(line: 1282, column: 57, scope: !1737, inlinedAt: !3005, atomGroup: 1, atomRank: 1)
!3009 = !DILocation(line: 1278, column: 1, scope: !1728, atomGroup: 1, atomRank: 1)
!3010 = !DILocation(line: 0, scope: !1746)
!3011 = !DILocation(line: 1287, column: 29, scope: !1746)
!3012 = !DILocation(line: 1287, column: 34, scope: !1746)
!3013 = !DILocation(line: 1287, column: 36, scope: !1746)
!3014 = !DILocation(line: 1287, column: 31, scope: !1746)
!3015 = !DILocation(line: 1287, column: 45, scope: !1746)
!3016 = !DILocation(line: 1287, column: 47, scope: !1746)
!3017 = !DILocation(line: 1287, column: 42, scope: !1746)
!3018 = !DILocation(line: 1287, column: 57, scope: !1746)
!3019 = !DILocation(line: 1287, column: 59, scope: !1746)
!3020 = !DILocation(line: 1287, column: 54, scope: !1746)
!3021 = !DILocation(line: 0, scope: !1755, inlinedAt: !3022)
!3022 = distinct !DILocation(line: 1287, column: 5, scope: !1746)
!3023 = !DILocation(line: 1292, column: 5, scope: !1755, inlinedAt: !3022)
!3024 = !DILocation(line: 1292, column: 20, scope: !1755, inlinedAt: !3022)
!3025 = !DILocation(line: 1292, column: 27, scope: !1755, inlinedAt: !3022, atomGroup: 1, atomRank: 1)
!3026 = !DILocation(line: 1288, column: 1, scope: !1746, atomGroup: 1, atomRank: 1)
!3027 = !DILocation(line: 0, scope: !1764)
!3028 = !DILocation(line: 1297, column: 29, scope: !1764)
!3029 = !DILocation(line: 1297, column: 34, scope: !1764)
!3030 = !DILocation(line: 1297, column: 36, scope: !1764)
!3031 = !DILocation(line: 1297, column: 31, scope: !1764)
!3032 = !DILocation(line: 1297, column: 45, scope: !1764)
!3033 = !DILocation(line: 1297, column: 47, scope: !1764)
!3034 = !DILocation(line: 1297, column: 42, scope: !1764)
!3035 = !DILocation(line: 1297, column: 57, scope: !1764)
!3036 = !DILocation(line: 1297, column: 59, scope: !1764)
!3037 = !DILocation(line: 1297, column: 54, scope: !1764)
!3038 = !DILocation(line: 0, scope: !1773, inlinedAt: !3039)
!3039 = distinct !DILocation(line: 1297, column: 5, scope: !1764)
!3040 = !DILocation(line: 1302, column: 5, scope: !1773, inlinedAt: !3039)
!3041 = !DILocation(line: 1302, column: 20, scope: !1773, inlinedAt: !3039)
!3042 = !DILocation(line: 1302, column: 27, scope: !1773, inlinedAt: !3039, atomGroup: 1, atomRank: 1)
!3043 = !DILocation(line: 1298, column: 1, scope: !1764, atomGroup: 1, atomRank: 1)
!3044 = distinct !DISubprogram(name: "StgBlur_Draw", scope: !51, file: !51, line: 1026, type: !3045, scopeLine: 1026, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3054, keyInstructions: true)
!3045 = !DISubroutineType(types: !3046)
!3046 = !{null, !6, !6, !3047}
!3047 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3048, size: 64)
!3048 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !34, line: 27, baseType: !3049)
!3049 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !34, line: 25, size: 512, elements: !3050)
!3050 = !{!3051}
!3051 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !3049, file: !34, line: 26, baseType: !3052, size: 512)
!3052 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !3053)
!3053 = !{!30, !30}
!3054 = !{!3055, !3056, !3057, !3058, !3059, !3060, !3061, !3062, !3063, !3064, !3065, !3066, !3067, !3068, !3069, !3070, !3071, !3072, !3075, !3076, !3079, !3080, !3081, !3082, !3083, !3084, !3085, !3086, !3087, !3090, !3091, !3092, !3093, !3094, !3095, !3096, !3097, !3098}
!3055 = !DILocalVariable(name: "split", arg: 1, scope: !3044, file: !51, line: 1026, type: !6)
!3056 = !DILocalVariable(name: "view", arg: 2, scope: !3044, file: !51, line: 1026, type: !6)
!3057 = !DILocalVariable(name: "viewMtx", arg: 3, scope: !3044, file: !51, line: 1026, type: !3047)
!3058 = !DILocalVariable(name: "c", scope: !3044, file: !51, line: 1027, type: !33)
!3059 = !DILocalVariable(name: "m", scope: !3044, file: !51, line: 1028, type: !3048)
!3060 = !DILocalVariable(name: "d", scope: !3044, file: !51, line: 1029, type: !2841)
!3061 = !DILocalVariable(name: "blur", scope: !3044, file: !51, line: 1030, type: !1669)
!3062 = !DILocalVariable(name: "width", scope: !3044, file: !51, line: 1031, type: !6)
!3063 = !DILocalVariable(name: "half", scope: !3044, file: !51, line: 1032, type: !6)
!3064 = !DILocalVariable(name: "xOffset", scope: !3044, file: !51, line: 1033, type: !6)
!3065 = !DILocalVariable(name: "srcH", scope: !3044, file: !51, line: 1034, type: !6)
!3066 = !DILocalVariable(name: "h", scope: !3044, file: !51, line: 1035, type: !6)
!3067 = !DILocalVariable(name: "lastTbp", scope: !3044, file: !51, line: 1036, type: !6)
!3068 = !DILocalVariable(name: "x1", scope: !3044, file: !51, line: 1037, type: !6)
!3069 = !DILocalVariable(name: "u1", scope: !3044, file: !51, line: 1038, type: !6)
!3070 = !DILocalVariable(name: "i", scope: !3044, file: !51, line: 1039, type: !6)
!3071 = !DILocalVariable(name: "f", scope: !3044, file: !51, line: 1040, type: !3)
!3072 = !DILocalVariable(name: "tbp", scope: !3073, file: !51, line: 1071, type: !3074)
!3073 = distinct !DILexicalBlock(scope: !3044, file: !51, line: 1070, column: 5)
!3074 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 64, elements: !23)
!3075 = !DILocalVariable(name: "fbp", scope: !3073, file: !51, line: 1072, type: !3074)
!3076 = !DILocalVariable(name: "grow", scope: !3077, file: !51, line: 1077, type: !6)
!3077 = distinct !DILexicalBlock(scope: !3078, file: !51, line: 1076, column: 52)
!3078 = distinct !DILexicalBlock(scope: !3073, file: !51, line: 1076, column: 9)
!3079 = !DILocalVariable(name: "dx", scope: !3077, file: !51, line: 1078, type: !6)
!3080 = !DILocalVariable(name: "dy", scope: !3077, file: !51, line: 1079, type: !6)
!3081 = !DILocalVariable(name: "nx", scope: !3077, file: !51, line: 1080, type: !6)
!3082 = !DILocalVariable(name: "ny", scope: !3077, file: !51, line: 1081, type: !6)
!3083 = !DILocalVariable(name: "ua", scope: !3077, file: !51, line: 1082, type: !6)
!3084 = !DILocalVariable(name: "ub", scope: !3077, file: !51, line: 1083, type: !6)
!3085 = !DILocalVariable(name: "vb", scope: !3077, file: !51, line: 1084, type: !6)
!3086 = !DILocalVariable(name: "va", scope: !3077, file: !51, line: 1085, type: !6)
!3087 = !DILocalVariable(name: "in", scope: !3088, file: !51, line: 1150, type: !3089)
!3088 = distinct !DILexicalBlock(scope: !3073, file: !51, line: 1149, column: 9)
!3089 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 512, elements: !3053)
!3090 = !DILocalVariable(name: "out", scope: !3088, file: !51, line: 1151, type: !3089)
!3091 = !DILocalVariable(name: "cx", scope: !3088, file: !51, line: 1152, type: !6)
!3092 = !DILocalVariable(name: "cy", scope: !3088, file: !51, line: 1153, type: !6)
!3093 = !DILocalVariable(name: "hx", scope: !3088, file: !51, line: 1154, type: !6)
!3094 = !DILocalVariable(name: "hy", scope: !3088, file: !51, line: 1155, type: !6)
!3095 = !DILocalVariable(name: "rx", scope: !3088, file: !51, line: 1156, type: !6)
!3096 = !DILocalVariable(name: "ry", scope: !3088, file: !51, line: 1157, type: !6)
!3097 = !DILocalVariable(name: "ru", scope: !3088, file: !51, line: 1158, type: !6)
!3098 = !DILocalVariable(name: "rv", scope: !3088, file: !51, line: 1159, type: !6)
!3099 = distinct !DIAssignID()
!3100 = !DILocation(line: 0, scope: !3044)
!3101 = distinct !DIAssignID()
!3102 = distinct !DIAssignID()
!3103 = distinct !DIAssignID()
!3104 = !DILocation(line: 0, scope: !3088)
!3105 = distinct !DIAssignID()
!3106 = !DILocation(line: 1027, column: 5, scope: !3044)
!3107 = !DILocation(line: 1028, column: 5, scope: !3044)
!3108 = !DILocation(line: 1029, column: 5, scope: !3044)
!3109 = !DILocation(line: 1042, column: 13, scope: !3044)
!3110 = !DILocation(line: 1042, column: 13, scope: !3044, atomGroup: 1, atomRank: 2)
!3111 = !DILocation(line: 1050, column: 16, scope: !3112)
!3112 = distinct !DILexicalBlock(scope: !3044, file: !51, line: 1050, column: 9)
!3113 = !DILocation(line: 1050, column: 24, scope: !3112)
!3114 = !DILocation(line: 1050, column: 46, scope: !3112, atomGroup: 9, atomRank: 2)
!3115 = !DILocation(line: 1050, column: 51, scope: !3112, atomGroup: 9, atomRank: 1)
!3116 = !DILocation(line: 1050, column: 61, scope: !3112)
!3117 = !DILocation(line: 1050, column: 82, scope: !3112, atomGroup: 10, atomRank: 2)
!3118 = !DILocation(line: 1050, column: 51, scope: !3112, atomGroup: 10, atomRank: 1)
!3119 = !DILocation(line: 1053, column: 9, scope: !3120, atomGroup: 12, atomRank: 2)
!3120 = distinct !DILexicalBlock(scope: !3044, file: !51, line: 1053, column: 9)
!3121 = !DILocation(line: 1053, column: 9, scope: !3120, atomGroup: 12, atomRank: 1)
!3122 = !DILocation(line: 1056, column: 25, scope: !3123)
!3123 = distinct !DILexicalBlock(scope: !3120, file: !51, line: 1053, column: 16)
!3124 = !DILocation(line: 1056, column: 19, scope: !3123, atomGroup: 15, atomRank: 2)
!3125 = !DILocation(line: 1057, column: 22, scope: !3123, atomGroup: 16, atomRank: 2)
!3126 = !DILocation(line: 1059, column: 5, scope: !3123)
!3127 = !DILocation(line: 1062, column: 15, scope: !3128)
!3128 = distinct !DILexicalBlock(scope: !3044, file: !51, line: 1062, column: 9)
!3129 = !DILocation(line: 1062, column: 9, scope: !3128, atomGroup: 19, atomRank: 2)
!3130 = !DILocation(line: 1062, column: 9, scope: !3128, atomGroup: 19, atomRank: 1)
!3131 = !DILocation(line: 1063, column: 30, scope: !3132)
!3132 = distinct !DILexicalBlock(scope: !3128, file: !51, line: 1062, column: 28)
!3133 = !DILocation(line: 1063, column: 23, scope: !3132)
!3134 = !DILocation(line: 1063, column: 9, scope: !3132)
!3135 = !DILocation(line: 1064, column: 5, scope: !3132)
!3136 = !DILocation(line: 1065, column: 9, scope: !3137)
!3137 = distinct !DILexicalBlock(scope: !3128, file: !51, line: 1064, column: 12)
!3138 = !DILocation(line: 1066, column: 9, scope: !3137)
!3139 = !DILocation(line: 1067, column: 36, scope: !3137)
!3140 = !DILocation(line: 1067, column: 29, scope: !3137)
!3141 = !DILocation(line: 1067, column: 9, scope: !3137)
!3142 = !DILocation(line: 0, scope: !2837, inlinedAt: !3143)
!3143 = distinct !DILocation(line: 1069, column: 5, scope: !3044)
!3144 = !DILocation(line: 905, column: 39, scope: !2837, inlinedAt: !3143, atomGroup: 1, atomRank: 3)
!3145 = !DILocation(line: 905, column: 12, scope: !2837, inlinedAt: !3143, atomGroup: 1, atomRank: 2)
!3146 = !DILocation(line: 905, column: 10, scope: !2837, inlinedAt: !3143, atomGroup: 1, atomRank: 1)
!3147 = distinct !DIAssignID()
!3148 = !DILocation(line: 906, column: 5, scope: !2837, inlinedAt: !3143)
!3149 = !DILocation(line: 907, column: 8, scope: !2837, inlinedAt: !3143)
!3150 = !DILocation(line: 907, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 2, atomRank: 1)
!3151 = !DILocation(line: 908, column: 5, scope: !2837, inlinedAt: !3143)
!3152 = !DILocation(line: 908, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 3, atomRank: 1)
!3153 = !DILocation(line: 909, column: 9, scope: !2837, inlinedAt: !3143, atomGroup: 4, atomRank: 2)
!3154 = distinct !DIAssignID()
!3155 = !DILocation(line: 910, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 5, atomRank: 1)
!3156 = !DILocation(line: 911, column: 5, scope: !2837, inlinedAt: !3143)
!3157 = !DILocation(line: 911, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 6, atomRank: 1)
!3158 = !DILocation(line: 912, column: 9, scope: !2837, inlinedAt: !3143, atomGroup: 7, atomRank: 2)
!3159 = distinct !DIAssignID()
!3160 = !DILocation(line: 913, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 8, atomRank: 1)
!3161 = !DILocation(line: 914, column: 5, scope: !2837, inlinedAt: !3143)
!3162 = !DILocation(line: 914, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 9, atomRank: 1)
!3163 = !DILocation(line: 915, column: 9, scope: !2837, inlinedAt: !3143, atomGroup: 10, atomRank: 2)
!3164 = distinct !DIAssignID()
!3165 = !DILocation(line: 916, column: 25, scope: !2837, inlinedAt: !3143)
!3166 = !DILocation(line: 916, column: 31, scope: !2837, inlinedAt: !3143)
!3167 = !DILocation(line: 916, column: 18, scope: !2837, inlinedAt: !3143)
!3168 = !DILocation(line: 916, column: 18, scope: !2837, inlinedAt: !3143, atomGroup: 11, atomRank: 2)
!3169 = !DILocation(line: 916, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 11, atomRank: 1)
!3170 = !DILocation(line: 917, column: 5, scope: !2837, inlinedAt: !3143)
!3171 = !DILocation(line: 917, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 12, atomRank: 1)
!3172 = !DILocation(line: 918, column: 9, scope: !2837, inlinedAt: !3143, atomGroup: 13, atomRank: 2)
!3173 = distinct !DIAssignID()
!3174 = !DILocation(line: 919, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 14, atomRank: 1)
!3175 = !DILocation(line: 920, column: 5, scope: !2837, inlinedAt: !3143)
!3176 = !DILocation(line: 920, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 15, atomRank: 1)
!3177 = !DILocation(line: 921, column: 9, scope: !2837, inlinedAt: !3143, atomGroup: 16, atomRank: 2)
!3178 = distinct !DIAssignID()
!3179 = !DILocation(line: 922, column: 42, scope: !2837, inlinedAt: !3143)
!3180 = !DILocation(line: 922, column: 31, scope: !2837, inlinedAt: !3143)
!3181 = !DILocation(line: 922, column: 47, scope: !2837, inlinedAt: !3143)
!3182 = !DILocation(line: 922, column: 73, scope: !2837, inlinedAt: !3143, atomGroup: 17, atomRank: 2)
!3183 = !DILocation(line: 922, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 17, atomRank: 1)
!3184 = !DILocation(line: 923, column: 5, scope: !2837, inlinedAt: !3143)
!3185 = !DILocation(line: 923, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 18, atomRank: 1)
!3186 = !DILocation(line: 924, column: 9, scope: !2837, inlinedAt: !3143, atomGroup: 19, atomRank: 2)
!3187 = distinct !DIAssignID()
!3188 = !DILocation(line: 925, column: 78, scope: !2837, inlinedAt: !3143)
!3189 = !DILocation(line: 925, column: 67, scope: !2837, inlinedAt: !3143)
!3190 = !DILocation(line: 925, column: 83, scope: !2837, inlinedAt: !3143)
!3191 = !DILocation(line: 925, column: 109, scope: !2837, inlinedAt: !3143, atomGroup: 20, atomRank: 2)
!3192 = !DILocation(line: 925, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 20, atomRank: 1)
!3193 = !DILocation(line: 926, column: 5, scope: !2837, inlinedAt: !3143)
!3194 = !DILocation(line: 926, column: 16, scope: !2837, inlinedAt: !3143, atomGroup: 21, atomRank: 1)
!3195 = !DILocation(line: 927, column: 9, scope: !2837, inlinedAt: !3143, atomGroup: 22, atomRank: 2)
!3196 = !DILocation(line: 927, column: 9, scope: !2837, inlinedAt: !3143, atomGroup: 22, atomRank: 1)
!3197 = distinct !DIAssignID()
!3198 = distinct !DIAssignID()
!3199 = !DILocation(line: 0, scope: !3073)
!3200 = distinct !DIAssignID()
!3201 = !DILocation(line: 1074, column: 9, scope: !3073)
!3202 = !DILocation(line: 1076, column: 31, scope: !3078)
!3203 = !DILocation(line: 1076, column: 23, scope: !3078, atomGroup: 290, atomRank: 1)
!3204 = !DILocation(line: 1134, column: 11, scope: !3073)
!3205 = !DILocation(line: 1076, column: 9, scope: !3073, atomGroup: 291, atomRank: 1)
!3206 = !DILocation(line: 1104, column: 15, scope: !3077)
!3207 = !DILocation(line: 1087, column: 30, scope: !3077)
!3208 = !DILocation(line: 1087, column: 22, scope: !3077, atomGroup: 26, atomRank: 3)
!3209 = !DILocation(line: 1087, column: 20, scope: !3077, atomGroup: 26, atomRank: 2)
!3210 = !DILocation(line: 0, scope: !3077)
!3211 = !DILocation(line: 1088, column: 23, scope: !3077)
!3212 = !DILocation(line: 1088, column: 18, scope: !3077)
!3213 = !DILocation(line: 1088, column: 38, scope: !3077)
!3214 = !DILocation(line: 1088, column: 30, scope: !3077)
!3215 = !DILocation(line: 1088, column: 49, scope: !3077)
!3216 = !DILocation(line: 1088, column: 45, scope: !3077, atomGroup: 27, atomRank: 3)
!3217 = !DILocation(line: 1088, column: 18, scope: !3077, atomGroup: 27, atomRank: 2)
!3218 = !DILocation(line: 1089, column: 28, scope: !3077)
!3219 = !DILocation(line: 1089, column: 20, scope: !3077)
!3220 = !DILocation(line: 1089, column: 39, scope: !3077)
!3221 = !DILocation(line: 1089, column: 35, scope: !3077, atomGroup: 28, atomRank: 3)
!3222 = !DILocation(line: 1089, column: 18, scope: !3077, atomGroup: 28, atomRank: 2)
!3223 = !DILocation(line: 1092, column: 20, scope: !3224, atomGroup: 31, atomRank: 1)
!3224 = distinct !DILexicalBlock(scope: !3077, file: !51, line: 1092, column: 17)
!3225 = !DILocation(line: 1096, column: 20, scope: !3226, atomGroup: 34, atomRank: 1)
!3226 = distinct !DILexicalBlock(scope: !3077, file: !51, line: 1096, column: 17)
!3227 = !DILocation(line: 1100, column: 23, scope: !3077, atomGroup: 37, atomRank: 2)
!3228 = !DILocation(line: 1101, column: 23, scope: !3077, atomGroup: 38, atomRank: 2)
!3229 = !DILocation(line: 1102, column: 23, scope: !3077, atomGroup: 39, atomRank: 2)
!3230 = !DILocation(line: 1103, column: 23, scope: !3077, atomGroup: 40, atomRank: 2)
!3231 = !DILocation(line: 1104, column: 23, scope: !3077, atomGroup: 41, atomRank: 1)
!3232 = !DILocation(line: 1105, column: 13, scope: !3077)
!3233 = !DILocation(line: 1105, column: 23, scope: !3077, atomGroup: 42, atomRank: 1)
!3234 = !DILocation(line: 1106, column: 16, scope: !3077, atomGroup: 43, atomRank: 2)
!3235 = distinct !DIAssignID()
!3236 = !DILocation(line: 1107, column: 37, scope: !3077)
!3237 = !DILocation(line: 1107, column: 31, scope: !3077)
!3238 = !DILocation(line: 1107, column: 25, scope: !3077)
!3239 = !DILocation(line: 1107, column: 56, scope: !3077, atomGroup: 44, atomRank: 2)
!3240 = !DILocation(line: 1107, column: 23, scope: !3077, atomGroup: 44, atomRank: 1)
!3241 = !DILocation(line: 1108, column: 13, scope: !3077)
!3242 = !DILocation(line: 1108, column: 23, scope: !3077, atomGroup: 45, atomRank: 1)
!3243 = !DILocation(line: 1109, column: 16, scope: !3077, atomGroup: 46, atomRank: 2)
!3244 = distinct !DIAssignID()
!3245 = !DILocation(line: 1110, column: 35, scope: !3077)
!3246 = !DILocation(line: 1110, column: 31, scope: !3077)
!3247 = !DILocation(line: 1110, column: 52, scope: !3077, atomGroup: 47, atomRank: 3)
!3248 = !DILocation(line: 1110, column: 25, scope: !3077, atomGroup: 47, atomRank: 2)
!3249 = !DILocation(line: 1110, column: 23, scope: !3077, atomGroup: 47, atomRank: 1)
!3250 = !DILocation(line: 1111, column: 13, scope: !3077)
!3251 = !DILocation(line: 1111, column: 23, scope: !3077, atomGroup: 48, atomRank: 1)
!3252 = !DILocation(line: 1112, column: 16, scope: !3077, atomGroup: 49, atomRank: 2)
!3253 = !DILocation(line: 1112, column: 16, scope: !3077, atomGroup: 49, atomRank: 1)
!3254 = distinct !DIAssignID()
!3255 = !DILocation(line: 1114, column: 13, scope: !3077)
!3256 = !DILocation(line: 1115, column: 15, scope: !3077)
!3257 = !DILocation(line: 1115, column: 23, scope: !3077, atomGroup: 51, atomRank: 1)
!3258 = !DILocation(line: 1116, column: 13, scope: !3077)
!3259 = !DILocation(line: 1116, column: 23, scope: !3077, atomGroup: 52, atomRank: 1)
!3260 = !DILocation(line: 1117, column: 16, scope: !3077, atomGroup: 53, atomRank: 2)
!3261 = distinct !DIAssignID()
!3262 = !DILocation(line: 1118, column: 23, scope: !3077, atomGroup: 54, atomRank: 1)
!3263 = !DILocation(line: 1119, column: 13, scope: !3077)
!3264 = !DILocation(line: 1119, column: 23, scope: !3077, atomGroup: 55, atomRank: 1)
!3265 = !DILocation(line: 1120, column: 16, scope: !3077, atomGroup: 56, atomRank: 2)
!3266 = distinct !DIAssignID()
!3267 = !DILocation(line: 1121, column: 36, scope: !3077)
!3268 = !DILocation(line: 1121, column: 25, scope: !3077)
!3269 = !DILocation(line: 1121, column: 43, scope: !3077, atomGroup: 57, atomRank: 2)
!3270 = !DILocation(line: 1121, column: 23, scope: !3077, atomGroup: 57, atomRank: 1)
!3271 = !DILocation(line: 1122, column: 13, scope: !3077)
!3272 = !DILocation(line: 1122, column: 23, scope: !3077, atomGroup: 58, atomRank: 1)
!3273 = !DILocation(line: 1123, column: 16, scope: !3077, atomGroup: 59, atomRank: 2)
!3274 = distinct !DIAssignID()
!3275 = !DILocation(line: 1124, column: 23, scope: !3077, atomGroup: 60, atomRank: 1)
!3276 = !DILocation(line: 1125, column: 13, scope: !3077)
!3277 = !DILocation(line: 1125, column: 23, scope: !3077, atomGroup: 61, atomRank: 1)
!3278 = !DILocation(line: 1126, column: 16, scope: !3077, atomGroup: 62, atomRank: 2)
!3279 = distinct !DIAssignID()
!3280 = !DILocation(line: 1127, column: 35, scope: !3077)
!3281 = !DILocation(line: 1127, column: 41, scope: !3077)
!3282 = !DILocation(line: 1127, column: 25, scope: !3077)
!3283 = !DILocation(line: 1127, column: 59, scope: !3077)
!3284 = !DILocation(line: 1127, column: 65, scope: !3077)
!3285 = !DILocation(line: 1127, column: 49, scope: !3077)
!3286 = !DILocation(line: 1127, column: 70, scope: !3077)
!3287 = !DILocation(line: 1127, column: 46, scope: !3077, atomGroup: 63, atomRank: 2)
!3288 = !DILocation(line: 1127, column: 23, scope: !3077, atomGroup: 63, atomRank: 1)
!3289 = !DILocation(line: 1128, column: 13, scope: !3077)
!3290 = !DILocation(line: 1128, column: 23, scope: !3077, atomGroup: 64, atomRank: 1)
!3291 = !DILocation(line: 1129, column: 16, scope: !3077, atomGroup: 65, atomRank: 2)
!3292 = distinct !DIAssignID()
!3293 = !DILocation(line: 1130, column: 38, scope: !3077)
!3294 = !DILocation(line: 1130, column: 44, scope: !3077)
!3295 = !DILocation(line: 1130, column: 50, scope: !3077)
!3296 = !DILocation(line: 1130, column: 25, scope: !3077)
!3297 = !DILocation(line: 1130, column: 74, scope: !3077)
!3298 = !DILocation(line: 1130, column: 80, scope: !3077)
!3299 = !DILocation(line: 1130, column: 58, scope: !3077)
!3300 = !DILocation(line: 1130, column: 85, scope: !3077)
!3301 = !DILocation(line: 1130, column: 55, scope: !3077, atomGroup: 66, atomRank: 2)
!3302 = !DILocation(line: 1130, column: 23, scope: !3077, atomGroup: 66, atomRank: 1)
!3303 = !DILocation(line: 1131, column: 13, scope: !3077)
!3304 = !DILocation(line: 1131, column: 23, scope: !3077, atomGroup: 67, atomRank: 1)
!3305 = !DILocation(line: 1132, column: 16, scope: !3077, atomGroup: 68, atomRank: 2)
!3306 = !DILocation(line: 1132, column: 16, scope: !3077, atomGroup: 68, atomRank: 1)
!3307 = distinct !DIAssignID()
!3308 = !DILocation(line: 1076, column: 40, scope: !3078, atomGroup: 69, atomRank: 2)
!3309 = !DILocation(line: 1076, column: 46, scope: !3078, atomGroup: 70, atomRank: 2)
!3310 = !DILocation(line: 1076, column: 23, scope: !3078, atomGroup: 24, atomRank: 1)
!3311 = !DILocation(line: 1076, column: 9, scope: !3073, atomGroup: 25, atomRank: 1)
!3312 = distinct !{!3312, !3313, !3314}
!3313 = !DILocation(line: 1076, column: 9, scope: !3073)
!3314 = !DILocation(line: 1133, column: 9, scope: !3073)
!3315 = !DILocation(line: 1143, column: 35, scope: !3073)
!3316 = !DILocation(line: 1143, column: 21, scope: !3073)
!3317 = !DILocation(line: 1143, column: 49, scope: !3073, atomGroup: 81, atomRank: 2)
!3318 = !DILocation(line: 1134, column: 19, scope: !3073, atomGroup: 72, atomRank: 1)
!3319 = !DILocation(line: 1135, column: 9, scope: !3073)
!3320 = !DILocation(line: 1135, column: 19, scope: !3073, atomGroup: 73, atomRank: 1)
!3321 = !DILocation(line: 1136, column: 12, scope: !3073, atomGroup: 74, atomRank: 2)
!3322 = distinct !DIAssignID()
!3323 = !DILocation(line: 1137, column: 28, scope: !3073)
!3324 = !DILocation(line: 1137, column: 34, scope: !3073)
!3325 = !DILocation(line: 1137, column: 21, scope: !3073)
!3326 = !DILocation(line: 1137, column: 21, scope: !3073, atomGroup: 75, atomRank: 3)
!3327 = !DILocation(line: 1137, column: 19, scope: !3073, atomGroup: 75, atomRank: 1)
!3328 = !DILocation(line: 1138, column: 9, scope: !3073)
!3329 = !DILocation(line: 1138, column: 19, scope: !3073, atomGroup: 76, atomRank: 1)
!3330 = !DILocation(line: 1139, column: 12, scope: !3073, atomGroup: 77, atomRank: 2)
!3331 = distinct !DIAssignID()
!3332 = !DILocation(line: 1140, column: 22, scope: !3073)
!3333 = !DILocation(line: 1140, column: 54, scope: !3073)
!3334 = !DILocation(line: 1140, column: 37, scope: !3073)
!3335 = !DILocation(line: 1140, column: 80, scope: !3073, atomGroup: 78, atomRank: 2)
!3336 = !DILocation(line: 1140, column: 19, scope: !3073, atomGroup: 78, atomRank: 1)
!3337 = !DILocation(line: 1141, column: 9, scope: !3073)
!3338 = !DILocation(line: 1141, column: 19, scope: !3073, atomGroup: 79, atomRank: 1)
!3339 = !DILocation(line: 1142, column: 12, scope: !3073, atomGroup: 80, atomRank: 2)
!3340 = distinct !DIAssignID()
!3341 = !DILocation(line: 1143, column: 19, scope: !3073, atomGroup: 81, atomRank: 1)
!3342 = !DILocation(line: 1144, column: 9, scope: !3073)
!3343 = !DILocation(line: 1144, column: 19, scope: !3073, atomGroup: 82, atomRank: 1)
!3344 = !DILocation(line: 1145, column: 12, scope: !3073, atomGroup: 83, atomRank: 2)
!3345 = distinct !DIAssignID()
!3346 = !DILocation(line: 1146, column: 86, scope: !3073)
!3347 = !DILocation(line: 1146, column: 112, scope: !3073, atomGroup: 84, atomRank: 2)
!3348 = !DILocation(line: 1146, column: 19, scope: !3073, atomGroup: 84, atomRank: 1)
!3349 = !DILocation(line: 1147, column: 9, scope: !3073)
!3350 = !DILocation(line: 1147, column: 19, scope: !3073, atomGroup: 85, atomRank: 1)
!3351 = !DILocation(line: 1148, column: 12, scope: !3073, atomGroup: 86, atomRank: 2)
!3352 = !DILocation(line: 1148, column: 12, scope: !3073, atomGroup: 86, atomRank: 1)
!3353 = distinct !DIAssignID()
!3354 = !DILocation(line: 1150, column: 13, scope: !3088)
!3355 = !DILocation(line: 1151, column: 13, scope: !3088)
!3356 = !DILocation(line: 1161, column: 21, scope: !3088)
!3357 = !DILocation(line: 1161, column: 23, scope: !3088)
!3358 = !DILocation(line: 1161, column: 39, scope: !3088)
!3359 = !DILocation(line: 1161, column: 58, scope: !3088)
!3360 = !DILocation(line: 1161, column: 56, scope: !3088, atomGroup: 87, atomRank: 3)
!3361 = !DILocation(line: 1161, column: 18, scope: !3088, atomGroup: 87, atomRank: 2)
!3362 = !DILocation(line: 1162, column: 21, scope: !3088)
!3363 = !DILocation(line: 1162, column: 23, scope: !3088)
!3364 = !DILocation(line: 1162, column: 39, scope: !3088)
!3365 = !DILocation(line: 1162, column: 56, scope: !3088, atomGroup: 88, atomRank: 3)
!3366 = !DILocation(line: 1162, column: 18, scope: !3088, atomGroup: 88, atomRank: 2)
!3367 = !DILocation(line: 1163, column: 21, scope: !3088, atomGroup: 89, atomRank: 2)
!3368 = !DILocation(line: 1164, column: 21, scope: !3088, atomGroup: 90, atomRank: 2)
!3369 = !DILocation(line: 1165, column: 24, scope: !3088, atomGroup: 91, atomRank: 2)
!3370 = !DILocation(line: 1166, column: 23, scope: !3088, atomGroup: 92, atomRank: 2)
!3371 = !DILocation(line: 1167, column: 23, scope: !3088, atomGroup: 93, atomRank: 2)
!3372 = !DILocation(line: 1168, column: 20, scope: !3088, atomGroup: 94, atomRank: 2)
!3373 = !DILocation(line: 1169, column: 23, scope: !3088, atomGroup: 95, atomRank: 1)
!3374 = distinct !DIAssignID()
!3375 = !DILocation(line: 1170, column: 13, scope: !3088)
!3376 = !DILocation(line: 1170, column: 23, scope: !3088, atomGroup: 96, atomRank: 1)
!3377 = distinct !DIAssignID()
!3378 = !DILocation(line: 1171, column: 13, scope: !3088)
!3379 = !DILocation(line: 1171, column: 23, scope: !3088, atomGroup: 97, atomRank: 1)
!3380 = distinct !DIAssignID()
!3381 = !DILocation(line: 1172, column: 13, scope: !3088)
!3382 = !DILocation(line: 1172, column: 23, scope: !3088, atomGroup: 98, atomRank: 1)
!3383 = distinct !DIAssignID()
!3384 = !DILocation(line: 1173, column: 13, scope: !3088)
!3385 = !DILocation(line: 1173, column: 23, scope: !3088, atomGroup: 99, atomRank: 1)
!3386 = distinct !DIAssignID()
!3387 = !DILocation(line: 1174, column: 13, scope: !3088)
!3388 = !DILocation(line: 1174, column: 23, scope: !3088, atomGroup: 100, atomRank: 1)
!3389 = distinct !DIAssignID()
!3390 = !DILocation(line: 1175, column: 13, scope: !3088)
!3391 = !DILocation(line: 1175, column: 23, scope: !3088, atomGroup: 101, atomRank: 1)
!3392 = distinct !DIAssignID()
!3393 = !DILocation(line: 1176, column: 13, scope: !3088)
!3394 = !DILocation(line: 1176, column: 23, scope: !3088, atomGroup: 102, atomRank: 1)
!3395 = distinct !DIAssignID()
!3396 = !DILocation(line: 1177, column: 13, scope: !3088)
!3397 = !DILocation(line: 1177, column: 23, scope: !3088, atomGroup: 103, atomRank: 1)
!3398 = distinct !DIAssignID()
!3399 = !DILocation(line: 1178, column: 13, scope: !3088)
!3400 = !DILocation(line: 1178, column: 23, scope: !3088, atomGroup: 104, atomRank: 1)
!3401 = distinct !DIAssignID()
!3402 = !DILocation(line: 1179, column: 13, scope: !3088)
!3403 = !DILocation(line: 1179, column: 23, scope: !3088, atomGroup: 105, atomRank: 1)
!3404 = distinct !DIAssignID()
!3405 = !DILocation(line: 1180, column: 13, scope: !3088)
!3406 = !DILocation(line: 1180, column: 23, scope: !3088, atomGroup: 106, atomRank: 1)
!3407 = distinct !DIAssignID()
!3408 = !DILocation(line: 1181, column: 13, scope: !3088)
!3409 = !DILocation(line: 1181, column: 23, scope: !3088, atomGroup: 107, atomRank: 1)
!3410 = distinct !DIAssignID()
!3411 = !DILocation(line: 1182, column: 13, scope: !3088)
!3412 = !DILocation(line: 1182, column: 23, scope: !3088, atomGroup: 108, atomRank: 1)
!3413 = distinct !DIAssignID()
!3414 = !DILocation(line: 1183, column: 13, scope: !3088)
!3415 = !DILocation(line: 1183, column: 23, scope: !3088, atomGroup: 109, atomRank: 1)
!3416 = distinct !DIAssignID()
!3417 = !DILocation(line: 1184, column: 13, scope: !3088)
!3418 = !DILocation(line: 1184, column: 23, scope: !3088, atomGroup: 110, atomRank: 1)
!3419 = distinct !DIAssignID()
!3420 = !DILocation(line: 1185, column: 22, scope: !3088, atomGroup: 111, atomRank: 1)
!3421 = distinct !DIAssignID()
!3422 = !DILocation(line: 1186, column: 13, scope: !3088)
!3423 = !DILocation(line: 1186, column: 22, scope: !3088, atomGroup: 112, atomRank: 1)
!3424 = distinct !DIAssignID()
!3425 = !DILocation(line: 1187, column: 27, scope: !3088, atomGroup: 113, atomRank: 2)
!3426 = !DILocation(line: 1187, column: 13, scope: !3088)
!3427 = !DILocation(line: 1187, column: 22, scope: !3088, atomGroup: 113, atomRank: 1)
!3428 = distinct !DIAssignID()
!3429 = !DILocation(line: 1188, column: 27, scope: !3088, atomGroup: 114, atomRank: 2)
!3430 = !DILocation(line: 1188, column: 13, scope: !3088)
!3431 = !DILocation(line: 1188, column: 22, scope: !3088, atomGroup: 114, atomRank: 1)
!3432 = distinct !DIAssignID()
!3433 = !DILocation(line: 1189, column: 32, scope: !3088)
!3434 = !DILocation(line: 1189, column: 27, scope: !3088, atomGroup: 115, atomRank: 2)
!3435 = !DILocation(line: 1189, column: 13, scope: !3088)
!3436 = !DILocation(line: 1189, column: 22, scope: !3088, atomGroup: 115, atomRank: 1)
!3437 = distinct !DIAssignID()
!3438 = !DILocation(line: 1190, column: 13, scope: !3088)
!3439 = !DILocation(line: 1190, column: 22, scope: !3088, atomGroup: 116, atomRank: 1)
!3440 = distinct !DIAssignID()
!3441 = !DILocation(line: 1191, column: 32, scope: !3088)
!3442 = !DILocation(line: 1191, column: 27, scope: !3088, atomGroup: 117, atomRank: 2)
!3443 = !DILocation(line: 1191, column: 13, scope: !3088)
!3444 = !DILocation(line: 1191, column: 22, scope: !3088, atomGroup: 117, atomRank: 1)
!3445 = distinct !DIAssignID()
!3446 = !DILocation(line: 1192, column: 13, scope: !3088)
!3447 = !DILocation(line: 1192, column: 22, scope: !3088, atomGroup: 118, atomRank: 1)
!3448 = distinct !DIAssignID()
!3449 = !DILocation(line: 1193, column: 13, scope: !3088)
!3450 = !DILocation(line: 1193, column: 22, scope: !3088, atomGroup: 119, atomRank: 1)
!3451 = distinct !DIAssignID()
!3452 = !DILocation(line: 1194, column: 32, scope: !3088)
!3453 = !DILocation(line: 1194, column: 27, scope: !3088, atomGroup: 120, atomRank: 2)
!3454 = !DILocation(line: 1194, column: 13, scope: !3088)
!3455 = !DILocation(line: 1194, column: 22, scope: !3088, atomGroup: 120, atomRank: 1)
!3456 = distinct !DIAssignID()
!3457 = !DILocation(line: 1195, column: 13, scope: !3088)
!3458 = !DILocation(line: 1195, column: 22, scope: !3088, atomGroup: 121, atomRank: 1)
!3459 = distinct !DIAssignID()
!3460 = !DILocation(line: 1196, column: 32, scope: !3088)
!3461 = !DILocation(line: 1196, column: 27, scope: !3088, atomGroup: 122, atomRank: 2)
!3462 = !DILocation(line: 1196, column: 13, scope: !3088)
!3463 = !DILocation(line: 1196, column: 22, scope: !3088, atomGroup: 122, atomRank: 1)
!3464 = distinct !DIAssignID()
!3465 = !DILocation(line: 1197, column: 13, scope: !3088)
!3466 = !DILocation(line: 1197, column: 22, scope: !3088, atomGroup: 123, atomRank: 1)
!3467 = distinct !DIAssignID()
!3468 = !DILocation(line: 1198, column: 13, scope: !3088)
!3469 = !DILocation(line: 1198, column: 22, scope: !3088, atomGroup: 124, atomRank: 1)
!3470 = distinct !DIAssignID()
!3471 = !DILocation(line: 1199, column: 13, scope: !3088)
!3472 = !DILocation(line: 1199, column: 22, scope: !3088, atomGroup: 125, atomRank: 1)
!3473 = distinct !DIAssignID()
!3474 = !DILocation(line: 1200, column: 13, scope: !3088)
!3475 = !DILocation(line: 1200, column: 22, scope: !3088, atomGroup: 126, atomRank: 1)
!3476 = distinct !DIAssignID()
!3477 = !DILocation(line: 0, scope: !2937, inlinedAt: !3478)
!3478 = distinct !DILocation(line: 1201, column: 13, scope: !3088)
!3479 = !DILocation(line: 938, column: 16, scope: !2937, inlinedAt: !3478, atomGroup: 1, atomRank: 1)
!3480 = !DILocation(line: 939, column: 5, scope: !2937, inlinedAt: !3478)
!3481 = !DILocation(line: 939, column: 16, scope: !2937, inlinedAt: !3478, atomGroup: 2, atomRank: 1)
!3482 = !DILocation(line: 940, column: 9, scope: !2937, inlinedAt: !3478, atomGroup: 3, atomRank: 2)
!3483 = distinct !DIAssignID()
!3484 = !DILocation(line: 941, column: 16, scope: !2937, inlinedAt: !3478, atomGroup: 4, atomRank: 1)
!3485 = !DILocation(line: 942, column: 5, scope: !2937, inlinedAt: !3478)
!3486 = !DILocation(line: 942, column: 16, scope: !2937, inlinedAt: !3478, atomGroup: 5, atomRank: 1)
!3487 = !DILocation(line: 943, column: 9, scope: !2937, inlinedAt: !3478, atomGroup: 6, atomRank: 2)
!3488 = distinct !DIAssignID()
!3489 = !DILocation(line: 944, column: 16, scope: !2937, inlinedAt: !3478, atomGroup: 7, atomRank: 1)
!3490 = !DILocation(line: 945, column: 5, scope: !2937, inlinedAt: !3478)
!3491 = !DILocation(line: 945, column: 16, scope: !2937, inlinedAt: !3478, atomGroup: 8, atomRank: 1)
!3492 = !DILocation(line: 946, column: 9, scope: !2937, inlinedAt: !3478, atomGroup: 9, atomRank: 2)
!3493 = distinct !DIAssignID()
!3494 = !DILocation(line: 1202, column: 13, scope: !3088, atomGroup: 293, atomRank: 1)
!3495 = !DILocation(line: 993, column: 8, scope: !3496, inlinedAt: !3506)
!3496 = distinct !DISubprogram(name: "StgBlur_PutVertex", scope: !51, file: !51, line: 992, type: !3497, scopeLine: 992, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3499, keyInstructions: true)
!3497 = !DISubroutineType(types: !3498)
!3498 = !{null, !2840, !27, !6, !6, !6, !6}
!3499 = !{!3500, !3501, !3502, !3503, !3504, !3505}
!3500 = !DILocalVariable(name: "d", arg: 1, scope: !3496, file: !51, line: 992, type: !2840)
!3501 = !DILocalVariable(name: "rgba", arg: 2, scope: !3496, file: !51, line: 992, type: !27)
!3502 = !DILocalVariable(name: "x", arg: 3, scope: !3496, file: !51, line: 992, type: !6)
!3503 = !DILocalVariable(name: "y", arg: 4, scope: !3496, file: !51, line: 992, type: !6)
!3504 = !DILocalVariable(name: "u", arg: 5, scope: !3496, file: !51, line: 992, type: !6)
!3505 = !DILocalVariable(name: "v", arg: 6, scope: !3496, file: !51, line: 992, type: !6)
!3506 = distinct !DILocation(line: 1203, column: 17, scope: !3507)
!3507 = distinct !DILexicalBlock(scope: !3508, file: !51, line: 1202, column: 37)
!3508 = distinct !DILexicalBlock(scope: !3088, file: !51, line: 1202, column: 13)
!3509 = !DILocation(line: 1203, column: 50, scope: !3507)
!3510 = !DILocation(line: 0, scope: !3496, inlinedAt: !3506)
!3511 = !DILocation(line: 993, column: 16, scope: !3496, inlinedAt: !3506, atomGroup: 1, atomRank: 1)
!3512 = !DILocation(line: 994, column: 18, scope: !3496, inlinedAt: !3506)
!3513 = !DILocation(line: 994, column: 28, scope: !3496, inlinedAt: !3506, atomGroup: 2, atomRank: 2)
!3514 = !DILocation(line: 994, column: 5, scope: !3496, inlinedAt: !3506)
!3515 = !DILocation(line: 994, column: 16, scope: !3496, inlinedAt: !3506, atomGroup: 2, atomRank: 1)
!3516 = !DILocation(line: 995, column: 9, scope: !3496, inlinedAt: !3506, atomGroup: 3, atomRank: 2)
!3517 = distinct !DIAssignID()
!3518 = !DILocation(line: 996, column: 16, scope: !3496, inlinedAt: !3506, atomGroup: 4, atomRank: 1)
!3519 = !DILocation(line: 997, column: 5, scope: !3496, inlinedAt: !3506)
!3520 = !DILocation(line: 997, column: 16, scope: !3496, inlinedAt: !3506, atomGroup: 5, atomRank: 1)
!3521 = !DILocation(line: 998, column: 9, scope: !3496, inlinedAt: !3506, atomGroup: 6, atomRank: 2)
!3522 = distinct !DIAssignID()
!3523 = !DILocation(line: 1204, column: 39, scope: !3507)
!3524 = !DILocation(line: 1204, column: 88, scope: !3507)
!3525 = !DILocation(line: 1204, column: 83, scope: !3507)
!3526 = !DILocation(line: 1204, column: 96, scope: !3507)
!3527 = !DILocation(line: 1204, column: 107, scope: !3507)
!3528 = !DILocation(line: 1204, column: 121, scope: !3507)
!3529 = !DILocation(line: 1205, column: 35, scope: !3507)
!3530 = !DILocation(line: 0, scope: !3496, inlinedAt: !3531)
!3531 = distinct !DILocation(line: 1204, column: 17, scope: !3507)
!3532 = !DILocation(line: 993, column: 16, scope: !3496, inlinedAt: !3531, atomGroup: 1, atomRank: 1)
!3533 = !DILocation(line: 994, column: 18, scope: !3496, inlinedAt: !3531)
!3534 = !DILocation(line: 994, column: 28, scope: !3496, inlinedAt: !3531, atomGroup: 2, atomRank: 2)
!3535 = !DILocation(line: 994, column: 5, scope: !3496, inlinedAt: !3531)
!3536 = !DILocation(line: 994, column: 16, scope: !3496, inlinedAt: !3531, atomGroup: 2, atomRank: 1)
!3537 = !DILocation(line: 995, column: 9, scope: !3496, inlinedAt: !3531, atomGroup: 3, atomRank: 2)
!3538 = distinct !DIAssignID()
!3539 = !DILocation(line: 996, column: 27, scope: !3496, inlinedAt: !3531)
!3540 = !DILocation(line: 996, column: 33, scope: !3496, inlinedAt: !3531)
!3541 = !DILocation(line: 996, column: 18, scope: !3496, inlinedAt: !3531)
!3542 = !DILocation(line: 996, column: 50, scope: !3496, inlinedAt: !3531)
!3543 = !DILocation(line: 996, column: 56, scope: !3496, inlinedAt: !3531)
!3544 = !DILocation(line: 996, column: 41, scope: !3496, inlinedAt: !3531)
!3545 = !DILocation(line: 996, column: 61, scope: !3496, inlinedAt: !3531)
!3546 = !DILocation(line: 996, column: 38, scope: !3496, inlinedAt: !3531, atomGroup: 4, atomRank: 2)
!3547 = !DILocation(line: 996, column: 16, scope: !3496, inlinedAt: !3531, atomGroup: 4, atomRank: 1)
!3548 = !DILocation(line: 997, column: 27, scope: !3496, inlinedAt: !3531)
!3549 = !DILocation(line: 997, column: 33, scope: !3496, inlinedAt: !3531)
!3550 = !DILocation(line: 997, column: 18, scope: !3496, inlinedAt: !3531)
!3551 = !DILocation(line: 997, column: 55, scope: !3496, inlinedAt: !3531)
!3552 = !DILocation(line: 997, column: 61, scope: !3496, inlinedAt: !3531)
!3553 = !DILocation(line: 997, column: 46, scope: !3496, inlinedAt: !3531)
!3554 = !DILocation(line: 997, column: 71, scope: !3496, inlinedAt: !3531)
!3555 = !DILocation(line: 997, column: 43, scope: !3496, inlinedAt: !3531, atomGroup: 5, atomRank: 2)
!3556 = !DILocation(line: 997, column: 5, scope: !3496, inlinedAt: !3531)
!3557 = !DILocation(line: 997, column: 16, scope: !3496, inlinedAt: !3531, atomGroup: 5, atomRank: 1)
!3558 = !DILocation(line: 998, column: 9, scope: !3496, inlinedAt: !3531, atomGroup: 6, atomRank: 2)
!3559 = !DILocation(line: 998, column: 9, scope: !3496, inlinedAt: !3531, atomGroup: 6, atomRank: 1)
!3560 = distinct !DIAssignID()
!3561 = !DILocation(line: 1202, column: 33, scope: !3508, atomGroup: 130, atomRank: 2)
!3562 = !DILocation(line: 1202, column: 27, scope: !3508, atomGroup: 128, atomRank: 1)
!3563 = !DILocation(line: 1202, column: 13, scope: !3088, atomGroup: 129, atomRank: 1)
!3564 = distinct !{!3564, !3565, !3566}
!3565 = !DILocation(line: 1202, column: 13, scope: !3088)
!3566 = !DILocation(line: 1206, column: 13, scope: !3088)
!3567 = !DILocation(line: 0, scope: !2937, inlinedAt: !3568)
!3568 = distinct !DILocation(line: 1208, column: 13, scope: !3088)
!3569 = !DILocation(line: 938, column: 16, scope: !2937, inlinedAt: !3568, atomGroup: 1, atomRank: 1)
!3570 = !DILocation(line: 939, column: 5, scope: !2937, inlinedAt: !3568)
!3571 = !DILocation(line: 939, column: 16, scope: !2937, inlinedAt: !3568, atomGroup: 2, atomRank: 1)
!3572 = !DILocation(line: 940, column: 9, scope: !2937, inlinedAt: !3568, atomGroup: 3, atomRank: 2)
!3573 = distinct !DIAssignID()
!3574 = !DILocation(line: 941, column: 16, scope: !2937, inlinedAt: !3568, atomGroup: 4, atomRank: 1)
!3575 = !DILocation(line: 942, column: 5, scope: !2937, inlinedAt: !3568)
!3576 = !DILocation(line: 942, column: 16, scope: !2937, inlinedAt: !3568, atomGroup: 5, atomRank: 1)
!3577 = !DILocation(line: 943, column: 9, scope: !2937, inlinedAt: !3568, atomGroup: 6, atomRank: 2)
!3578 = distinct !DIAssignID()
!3579 = !DILocation(line: 944, column: 16, scope: !2937, inlinedAt: !3568, atomGroup: 7, atomRank: 1)
!3580 = !DILocation(line: 945, column: 5, scope: !2937, inlinedAt: !3568)
!3581 = !DILocation(line: 945, column: 16, scope: !2937, inlinedAt: !3568, atomGroup: 8, atomRank: 1)
!3582 = !DILocation(line: 946, column: 9, scope: !2937, inlinedAt: !3568, atomGroup: 9, atomRank: 2)
!3583 = distinct !DIAssignID()
!3584 = !DILocation(line: 1209, column: 13, scope: !3088, atomGroup: 295, atomRank: 1)
!3585 = !DILocation(line: 993, column: 8, scope: !3496, inlinedAt: !3586)
!3586 = distinct !DILocation(line: 1210, column: 17, scope: !3587)
!3587 = distinct !DILexicalBlock(scope: !3588, file: !51, line: 1209, column: 37)
!3588 = distinct !DILexicalBlock(scope: !3088, file: !51, line: 1209, column: 13)
!3589 = !DILocation(line: 1210, column: 39, scope: !3587)
!3590 = !DILocation(line: 1210, column: 88, scope: !3587)
!3591 = !DILocation(line: 1210, column: 83, scope: !3587)
!3592 = !DILocation(line: 1210, column: 96, scope: !3587)
!3593 = !DILocation(line: 1210, column: 107, scope: !3587)
!3594 = !DILocation(line: 1210, column: 121, scope: !3587)
!3595 = !DILocation(line: 1211, column: 35, scope: !3587)
!3596 = !DILocation(line: 0, scope: !3496, inlinedAt: !3586)
!3597 = !DILocation(line: 993, column: 16, scope: !3496, inlinedAt: !3586, atomGroup: 1, atomRank: 1)
!3598 = !DILocation(line: 994, column: 18, scope: !3496, inlinedAt: !3586)
!3599 = !DILocation(line: 994, column: 28, scope: !3496, inlinedAt: !3586, atomGroup: 2, atomRank: 2)
!3600 = !DILocation(line: 994, column: 5, scope: !3496, inlinedAt: !3586)
!3601 = !DILocation(line: 994, column: 16, scope: !3496, inlinedAt: !3586, atomGroup: 2, atomRank: 1)
!3602 = !DILocation(line: 995, column: 9, scope: !3496, inlinedAt: !3586, atomGroup: 3, atomRank: 2)
!3603 = distinct !DIAssignID()
!3604 = !DILocation(line: 996, column: 27, scope: !3496, inlinedAt: !3586)
!3605 = !DILocation(line: 996, column: 33, scope: !3496, inlinedAt: !3586)
!3606 = !DILocation(line: 996, column: 18, scope: !3496, inlinedAt: !3586)
!3607 = !DILocation(line: 996, column: 50, scope: !3496, inlinedAt: !3586)
!3608 = !DILocation(line: 996, column: 56, scope: !3496, inlinedAt: !3586)
!3609 = !DILocation(line: 996, column: 41, scope: !3496, inlinedAt: !3586)
!3610 = !DILocation(line: 996, column: 61, scope: !3496, inlinedAt: !3586)
!3611 = !DILocation(line: 996, column: 38, scope: !3496, inlinedAt: !3586, atomGroup: 4, atomRank: 2)
!3612 = !DILocation(line: 996, column: 16, scope: !3496, inlinedAt: !3586, atomGroup: 4, atomRank: 1)
!3613 = !DILocation(line: 997, column: 27, scope: !3496, inlinedAt: !3586)
!3614 = !DILocation(line: 997, column: 33, scope: !3496, inlinedAt: !3586)
!3615 = !DILocation(line: 997, column: 18, scope: !3496, inlinedAt: !3586)
!3616 = !DILocation(line: 997, column: 55, scope: !3496, inlinedAt: !3586)
!3617 = !DILocation(line: 997, column: 61, scope: !3496, inlinedAt: !3586)
!3618 = !DILocation(line: 997, column: 46, scope: !3496, inlinedAt: !3586)
!3619 = !DILocation(line: 997, column: 71, scope: !3496, inlinedAt: !3586)
!3620 = !DILocation(line: 997, column: 43, scope: !3496, inlinedAt: !3586, atomGroup: 5, atomRank: 2)
!3621 = !DILocation(line: 997, column: 5, scope: !3496, inlinedAt: !3586)
!3622 = !DILocation(line: 997, column: 16, scope: !3496, inlinedAt: !3586, atomGroup: 5, atomRank: 1)
!3623 = !DILocation(line: 998, column: 9, scope: !3496, inlinedAt: !3586, atomGroup: 6, atomRank: 2)
!3624 = distinct !DIAssignID()
!3625 = !DILocation(line: 1212, column: 45, scope: !3587)
!3626 = !DILocation(line: 1212, column: 53, scope: !3587)
!3627 = !DILocation(line: 1212, column: 67, scope: !3587)
!3628 = !DILocation(line: 1212, column: 78, scope: !3587)
!3629 = !DILocation(line: 1212, column: 93, scope: !3587)
!3630 = !DILocation(line: 1213, column: 35, scope: !3587)
!3631 = !DILocation(line: 0, scope: !3496, inlinedAt: !3632)
!3632 = distinct !DILocation(line: 1212, column: 17, scope: !3587)
!3633 = !DILocation(line: 993, column: 16, scope: !3496, inlinedAt: !3632, atomGroup: 1, atomRank: 1)
!3634 = !DILocation(line: 994, column: 18, scope: !3496, inlinedAt: !3632)
!3635 = !DILocation(line: 994, column: 28, scope: !3496, inlinedAt: !3632, atomGroup: 2, atomRank: 2)
!3636 = !DILocation(line: 994, column: 5, scope: !3496, inlinedAt: !3632)
!3637 = !DILocation(line: 994, column: 16, scope: !3496, inlinedAt: !3632, atomGroup: 2, atomRank: 1)
!3638 = !DILocation(line: 995, column: 9, scope: !3496, inlinedAt: !3632, atomGroup: 3, atomRank: 2)
!3639 = distinct !DIAssignID()
!3640 = !DILocation(line: 996, column: 27, scope: !3496, inlinedAt: !3632)
!3641 = !DILocation(line: 996, column: 33, scope: !3496, inlinedAt: !3632)
!3642 = !DILocation(line: 996, column: 18, scope: !3496, inlinedAt: !3632)
!3643 = !DILocation(line: 996, column: 50, scope: !3496, inlinedAt: !3632)
!3644 = !DILocation(line: 996, column: 56, scope: !3496, inlinedAt: !3632)
!3645 = !DILocation(line: 996, column: 41, scope: !3496, inlinedAt: !3632)
!3646 = !DILocation(line: 996, column: 61, scope: !3496, inlinedAt: !3632)
!3647 = !DILocation(line: 996, column: 38, scope: !3496, inlinedAt: !3632, atomGroup: 4, atomRank: 2)
!3648 = !DILocation(line: 996, column: 16, scope: !3496, inlinedAt: !3632, atomGroup: 4, atomRank: 1)
!3649 = !DILocation(line: 997, column: 27, scope: !3496, inlinedAt: !3632)
!3650 = !DILocation(line: 997, column: 33, scope: !3496, inlinedAt: !3632)
!3651 = !DILocation(line: 997, column: 18, scope: !3496, inlinedAt: !3632)
!3652 = !DILocation(line: 997, column: 55, scope: !3496, inlinedAt: !3632)
!3653 = !DILocation(line: 997, column: 61, scope: !3496, inlinedAt: !3632)
!3654 = !DILocation(line: 997, column: 46, scope: !3496, inlinedAt: !3632)
!3655 = !DILocation(line: 997, column: 71, scope: !3496, inlinedAt: !3632)
!3656 = !DILocation(line: 997, column: 43, scope: !3496, inlinedAt: !3632, atomGroup: 5, atomRank: 2)
!3657 = !DILocation(line: 997, column: 5, scope: !3496, inlinedAt: !3632)
!3658 = !DILocation(line: 997, column: 16, scope: !3496, inlinedAt: !3632, atomGroup: 5, atomRank: 1)
!3659 = !DILocation(line: 998, column: 9, scope: !3496, inlinedAt: !3632, atomGroup: 6, atomRank: 2)
!3660 = !DILocation(line: 998, column: 9, scope: !3496, inlinedAt: !3632, atomGroup: 6, atomRank: 1)
!3661 = distinct !DIAssignID()
!3662 = !DILocation(line: 1209, column: 33, scope: !3588, atomGroup: 135, atomRank: 2)
!3663 = !DILocation(line: 1209, column: 27, scope: !3588, atomGroup: 133, atomRank: 1)
!3664 = !DILocation(line: 1209, column: 13, scope: !3088, atomGroup: 134, atomRank: 1)
!3665 = distinct !{!3665, !3666, !3667}
!3666 = !DILocation(line: 1209, column: 13, scope: !3088)
!3667 = !DILocation(line: 1214, column: 13, scope: !3088)
!3668 = !DILocation(line: 1216, column: 9, scope: !3073)
!3669 = !DILocation(line: 0, scope: !2927, inlinedAt: !3670)
!3670 = distinct !DILocation(line: 1218, column: 5, scope: !3044)
!3671 = !DILocation(line: 932, column: 19, scope: !2927, inlinedAt: !3670)
!3672 = !DILocation(line: 932, column: 5, scope: !2927, inlinedAt: !3670)
!3673 = !DILocation(line: 1219, column: 1, scope: !3044)
!3674 = !DILocation(line: 1219, column: 1, scope: !3044, atomGroup: 137, atomRank: 1)
!3675 = !DISubprogram(name: "Mtx_Copy", scope: !51, file: !51, line: 78, type: !3676, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3676 = !DISubroutineType(types: !3677)
!3677 = !{null, !3047, !3047}
!3678 = !DISubprogram(name: "Mtx_ClearTrans", scope: !51, file: !51, line: 79, type: !3679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3679 = !DISubroutineType(types: !3680)
!3680 = !{null, !3047}
!3681 = !DISubprogram(name: "Mtx_MulVec4", scope: !51, file: !51, line: 27, type: !3682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3682 = !DISubroutineType(types: !3683)
!3683 = !{null, !221, !3047, !221}
!3684 = distinct !DISubprogram(name: "StgBlur_SetPasses", scope: !51, file: !51, line: 1248, type: !551, scopeLine: 1248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3685, keyInstructions: true)
!3685 = !{!3686, !3687}
!3686 = !DILocalVariable(name: "view", arg: 1, scope: !3684, file: !51, line: 1248, type: !6)
!3687 = !DILocalVariable(name: "passes", arg: 2, scope: !3684, file: !51, line: 1248, type: !6)
!3688 = !DILocation(line: 0, scope: !3684)
!3689 = !DILocation(line: 1249, column: 5, scope: !3684)
!3690 = !DILocation(line: 1249, column: 20, scope: !3684)
!3691 = !DILocation(line: 1249, column: 27, scope: !3684, atomGroup: 1, atomRank: 1)
!3692 = !DILocation(line: 1250, column: 1, scope: !3684, atomGroup: 2, atomRank: 1)
!3693 = distinct !DISubprogram(name: "StgBlur_SetScale", scope: !51, file: !51, line: 1253, type: !3694, scopeLine: 1253, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3696, keyInstructions: true)
!3694 = !DISubroutineType(types: !3695)
!3695 = !{null, !6, !3, !3, !3}
!3696 = !{!3697, !3698, !3699, !3700}
!3697 = !DILocalVariable(name: "view", arg: 1, scope: !3693, file: !51, line: 1253, type: !6)
!3698 = !DILocalVariable(name: "scale", arg: 2, scope: !3693, file: !51, line: 1253, type: !3)
!3699 = !DILocalVariable(name: "shiftX", arg: 3, scope: !3693, file: !51, line: 1253, type: !3)
!3700 = !DILocalVariable(name: "shiftY", arg: 4, scope: !3693, file: !51, line: 1253, type: !3)
!3701 = !DILocation(line: 0, scope: !3693)
!3702 = !DILocation(line: 1254, column: 5, scope: !3693)
!3703 = !DILocation(line: 1254, column: 20, scope: !3693)
!3704 = !DILocation(line: 1254, column: 26, scope: !3693, atomGroup: 1, atomRank: 1)
!3705 = !DILocation(line: 1255, column: 5, scope: !3693)
!3706 = !DILocation(line: 1255, column: 20, scope: !3693)
!3707 = !DILocation(line: 1255, column: 27, scope: !3693, atomGroup: 2, atomRank: 1)
!3708 = !DILocation(line: 1256, column: 5, scope: !3693)
!3709 = !DILocation(line: 1256, column: 20, scope: !3693)
!3710 = !DILocation(line: 1256, column: 27, scope: !3693, atomGroup: 3, atomRank: 1)
!3711 = !DILocation(line: 1257, column: 1, scope: !3693, atomGroup: 4, atomRank: 1)
!3712 = distinct !DISubprogram(name: "StgBlur_SetCenter", scope: !51, file: !51, line: 1260, type: !3713, scopeLine: 1260, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3715, keyInstructions: true)
!3713 = !DISubroutineType(types: !3714)
!3714 = !{null, !6, !221, !6}
!3715 = !{!3716, !3717, !3718}
!3716 = !DILocalVariable(name: "view", arg: 1, scope: !3712, file: !51, line: 1260, type: !6)
!3717 = !DILocalVariable(name: "center", arg: 2, scope: !3712, file: !51, line: 1260, type: !221)
!3718 = !DILocalVariable(name: "screenSpace", arg: 3, scope: !3712, file: !51, line: 1260, type: !6)
!3719 = !DILocation(line: 0, scope: !3712)
!3720 = !DILocation(line: 1261, column: 21, scope: !3712)
!3721 = !DILocation(line: 1261, column: 36, scope: !3712)
!3722 = !DILocation(line: 1261, column: 20, scope: !3712)
!3723 = !DILocation(line: 1261, column: 5, scope: !3712)
!3724 = !DILocation(line: 1262, column: 5, scope: !3712)
!3725 = !DILocation(line: 1262, column: 20, scope: !3712)
!3726 = !DILocation(line: 1262, column: 32, scope: !3712, atomGroup: 1, atomRank: 1)
!3727 = !DILocation(line: 1263, column: 1, scope: !3712, atomGroup: 2, atomRank: 1)
!3728 = !DILocation(line: 0, scope: !1717)
!3729 = !DILocation(line: 1272, column: 30, scope: !1717)
!3730 = !DILocation(line: 1272, column: 45, scope: !1717)
!3731 = !DILocation(line: 1272, column: 53, scope: !1717, atomGroup: 1, atomRank: 1)
!3732 = !DILocation(line: 1273, column: 1, scope: !1717, atomGroup: 2, atomRank: 1)
!3733 = !DILocation(line: 0, scope: !1737)
!3734 = !DILocation(line: 1282, column: 30, scope: !1737)
!3735 = !DILocation(line: 1282, column: 5, scope: !1737)
!3736 = !DILocation(line: 1282, column: 57, scope: !1737, atomGroup: 1, atomRank: 1)
!3737 = !DILocation(line: 1283, column: 1, scope: !1737, atomGroup: 2, atomRank: 1)
!3738 = !DILocation(line: 0, scope: !1755)
!3739 = !DILocation(line: 1292, column: 5, scope: !1755)
!3740 = !DILocation(line: 1292, column: 20, scope: !1755)
!3741 = !DILocation(line: 1292, column: 27, scope: !1755, atomGroup: 1, atomRank: 1)
!3742 = !DILocation(line: 1293, column: 1, scope: !1755, atomGroup: 2, atomRank: 1)
!3743 = !DILocation(line: 0, scope: !1773)
!3744 = !DILocation(line: 1302, column: 5, scope: !1773)
!3745 = !DILocation(line: 1302, column: 20, scope: !1773)
!3746 = !DILocation(line: 1302, column: 27, scope: !1773, atomGroup: 1, atomRank: 1)
!3747 = !DILocation(line: 1303, column: 1, scope: !1773, atomGroup: 2, atomRank: 1)

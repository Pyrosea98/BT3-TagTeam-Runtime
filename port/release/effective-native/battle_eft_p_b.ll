; ModuleID = '/src/src/battle/eft_p_b.c'
source_filename = "/src/src/battle/eft_p_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftPMtx = type { [4 x %union.EftPVec] }
%union.EftPVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.EftPVecU = type { float, float, float, float }
%struct.EftPGlowNodeB = type { float, float, float, float }
%struct.EftPGlowNode = type { i32, i32, float, float, float, float }
%struct.EftPGlowPart = type { i32, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, float, float, float, float, float, float, float, float, float, float, float, float, %union.EftPVec, %union.EftPVec, %union.EftPVec, %union.EftPVec, %union.EftPVec, %union.EftPVec, %union.EftPVec, i32, [12 x i8] }
%struct.EftPGlowKind = type { [2 x float], [2 x float], [2 x float], [2 x float], [2 x float], [2 x float], [3 x float] }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftPScr = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }

@gEftGlowCfg = external local_unnamed_addr global i32, align 4
@gEftGlow = external local_unnamed_addr global i32, align 4
@gEftGlowCfg2 = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_Spline3(ptr noundef %0, ptr noundef readonly captures(none) %1, float noundef %2) local_unnamed_addr #0 !dbg !100 {
  %4 = alloca %struct.EftPMtx, align 16, !DIAssignID !129
    #dbg_assign(i1 poison, !121, !DIExpression(), !129, ptr %4, !DIExpression(), !130)
  %5 = alloca %struct.EftPMtx, align 16, !DIAssignID !131
    #dbg_assign(i1 poison, !127, !DIExpression(), !131, ptr %5, !DIExpression(), !130)
  %6 = alloca %union.EftPVec, align 16, !DIAssignID !132
    #dbg_assign(i1 poison, !128, !DIExpression(), !132, ptr %6, !DIExpression(), !130)
    #dbg_value(ptr %0, !118, !DIExpression(), !130)
    #dbg_value(ptr %1, !119, !DIExpression(), !130)
    #dbg_value(float %2, !120, !DIExpression(), !130)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !133
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !134
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !135
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #9, !dbg !136
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !137
  call void @Vec4_Set(ptr noundef nonnull %7, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef -2.000000e+00, float noundef 1.000000e+00) #9, !dbg !138
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !139
  call void @Vec4_Set(ptr noundef nonnull %8, float noundef 0.000000e+00, float noundef -3.000000e+00, float noundef 4.000000e+00, float noundef -1.000000e+00) #9, !dbg !140
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !141
  call void @Vec4_Set(ptr noundef nonnull %9, float noundef 0.000000e+00, float noundef 2.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #9, !dbg !142
  call void @Vec4_Set(ptr noundef nonnull %5, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #9, !dbg !143
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !144
  %11 = load float, ptr %1, align 16, !dbg !145
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !146
  %13 = load float, ptr %12, align 4, !dbg !146
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !147
  %15 = load float, ptr %14, align 8, !dbg !147
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !148
  %17 = load float, ptr %16, align 4, !dbg !148
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef %11, float noundef %13, float noundef %15, float noundef %17) #9, !dbg !149
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !150
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !151
  %20 = load float, ptr %19, align 16, !dbg !152
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !153
  %22 = load float, ptr %21, align 4, !dbg !153
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !154
  %24 = load float, ptr %23, align 8, !dbg !154
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !155
  %26 = load float, ptr %25, align 4, !dbg !155
  call void @Vec4_Set(ptr noundef nonnull %18, float noundef %20, float noundef %22, float noundef %24, float noundef %26) #9, !dbg !156
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !157
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !158
  %29 = load float, ptr %28, align 16, !dbg !159
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !160
  %31 = load float, ptr %30, align 4, !dbg !160
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !161
  %33 = load float, ptr %32, align 8, !dbg !161
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !162
  %35 = load float, ptr %34, align 4, !dbg !162
  call void @Vec4_Set(ptr noundef nonnull %27, float noundef %29, float noundef %31, float noundef %33, float noundef %35) #9, !dbg !163
  %36 = fmul float %2, %2, !dbg !164
  %37 = fmul float %2, %36, !dbg !165
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef %37, float noundef %36, float noundef %2, float noundef 1.000000e+00) #9, !dbg !166
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %4, ptr noundef nonnull %6) #9, !dbg !167
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !168
  call void @Vec4_Div(ptr noundef %0, ptr noundef nonnull %6, float noundef 2.000000e+00) #9, !dbg !169
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !170
  store float 1.000000e+00, ptr %38, align 4, !dbg !171
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !172
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !172
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !172
  ret void, !dbg !173
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !174 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !177 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !181 dso_local void @Vec4_Div(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_BuildTables() local_unnamed_addr #0 !dbg !182 {
  %1 = alloca [13 x %union.EftPVec], align 16, !DIAssignID !200
    #dbg_assign(i1 poison, !186, !DIExpression(), !200, ptr %1, !DIExpression(), !201)
  %2 = alloca [4 x %union.EftPVec], align 16, !DIAssignID !202
    #dbg_assign(i1 poison, !190, !DIExpression(), !202, ptr %2, !DIExpression(), !201)
  %3 = alloca %union.EftPVec, align 16, !DIAssignID !203
    #dbg_assign(i1 poison, !191, !DIExpression(), !203, ptr %3, !DIExpression(), !201)
  %4 = alloca [20 x float], align 16, !DIAssignID !204
    #dbg_assign(i1 poison, !192, !DIExpression(), !204, ptr %4, !DIExpression(), !201)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !205
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !206
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !207
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !208
    #dbg_value(float 2.000000e+01, !194, !DIExpression(), !201)
    #dbg_value(float 9.500000e+01, !195, !DIExpression(), !201)
    #dbg_value(float 2.000000e+01, !196, !DIExpression(), !201)
    #dbg_value(float 9.500000e+01, !197, !DIExpression(), !201)
    #dbg_value(i64 0, !198, !DIExpression(), !201)
  %5 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 448, !dbg !212
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !213
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 420, !dbg !214
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %1, ptr noundef %7, float noundef %9) #9, !dbg !215
    #dbg_value(i64 1, !198, !DIExpression(), !201)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !216
  %11 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 464, !dbg !209
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !213
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 420, !dbg !214
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %10, ptr noundef %13, float noundef %15) #9, !dbg !215
    #dbg_value(i64 2, !198, !DIExpression(), !201)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !216
  %17 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 480, !dbg !209
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !213
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 420, !dbg !214
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %16, ptr noundef %19, float noundef %21) #9, !dbg !215
    #dbg_value(i64 3, !198, !DIExpression(), !201)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !216
  %23 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 496, !dbg !209
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !213
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 420, !dbg !214
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %22, ptr noundef %25, float noundef %27) #9, !dbg !215
    #dbg_value(i64 4, !198, !DIExpression(), !201)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !216
  %29 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 512, !dbg !209
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !213
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 420, !dbg !214
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %28, ptr noundef %31, float noundef %33) #9, !dbg !215
    #dbg_value(i64 5, !198, !DIExpression(), !201)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !216
  %35 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 528, !dbg !209
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !213
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 420, !dbg !214
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %34, ptr noundef %37, float noundef %39) #9, !dbg !215
    #dbg_value(i64 6, !198, !DIExpression(), !201)
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !216
  %41 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 544, !dbg !209
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !213
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 420, !dbg !214
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %40, ptr noundef %43, float noundef %45) #9, !dbg !215
    #dbg_value(i64 7, !198, !DIExpression(), !201)
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !216
  %47 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 560, !dbg !209
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !213
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 420, !dbg !214
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %46, ptr noundef %49, float noundef %51) #9, !dbg !215
    #dbg_value(i64 8, !198, !DIExpression(), !201)
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !216
  %53 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 576, !dbg !209
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !213
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 420, !dbg !214
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %52, ptr noundef %55, float noundef %57) #9, !dbg !215
    #dbg_value(i64 9, !198, !DIExpression(), !201)
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !216
  %59 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 592, !dbg !209
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !213
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 420, !dbg !214
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %58, ptr noundef %61, float noundef %63) #9, !dbg !215
    #dbg_value(i64 10, !198, !DIExpression(), !201)
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !216
  %65 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 608, !dbg !209
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !213
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 420, !dbg !214
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %64, ptr noundef %67, float noundef %69) #9, !dbg !215
    #dbg_value(i64 11, !198, !DIExpression(), !201)
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !216
  %71 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 624, !dbg !209
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !213
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 420, !dbg !214
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %70, ptr noundef %73, float noundef %75) #9, !dbg !215
    #dbg_value(i64 12, !198, !DIExpression(), !201)
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !216
  %77 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !209
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 640, !dbg !209
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !213
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 420, !dbg !214
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !214
  call void @Vec3_Scale(ptr noundef nonnull %76, ptr noundef %79, float noundef %81) #9, !dbg !215
    #dbg_value(i64 13, !198, !DIExpression(), !201)
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %1) #9, !dbg !217
  %82 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !218
  call void @Vec4_Copy(ptr noundef nonnull %82, ptr noundef nonnull %10) #9, !dbg !219
  %83 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !220
  call void @Vec4_Copy(ptr noundef nonnull %83, ptr noundef nonnull %16) #9, !dbg !221
  %84 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !222
  call void @Vec4_Copy(ptr noundef nonnull %84, ptr noundef nonnull %22) #9, !dbg !223
    #dbg_value(i32 0, !198, !DIExpression(), !201)
  br label %85, !dbg !224

85:                                               ; preds = %0, %85
  %86 = phi i64 [ 0, %0 ], [ %99, %85 ]
    #dbg_value(i64 %86, !198, !DIExpression(), !201)
    #dbg_value(i32 0, !199, !DIExpression(), !201)
  call void @EftGlow_Spline3(ptr noundef nonnull %3, ptr noundef nonnull %2, float noundef 0.000000e+00) #10, !dbg !225
  %87 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !230
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 32, !dbg !231
  %89 = trunc i64 %86 to i32, !dbg !230
  %90 = shl i32 %89, 5, !dbg !230
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 %90, !dbg !230
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !232
  call void @Vec4_Copy(ptr noundef %92, ptr noundef nonnull %3) #9, !dbg !233
    #dbg_value(i32 1, !199, !DIExpression(), !201)
  call void @EftGlow_Spline3(ptr noundef nonnull %3, ptr noundef nonnull %2, float noundef 5.000000e-01) #10, !dbg !225
  %93 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !230
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 %90, !dbg !230
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 48, !dbg !230
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !232
  call void @Vec4_Copy(ptr noundef %96, ptr noundef nonnull %3) #9, !dbg !233
    #dbg_value(i32 2, !199, !DIExpression(), !201)
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %82) #9, !dbg !234
  call void @Vec4_Copy(ptr noundef nonnull %82, ptr noundef nonnull %83) #9, !dbg !235
  call void @Vec4_Copy(ptr noundef nonnull %83, ptr noundef nonnull %84) #9, !dbg !236
  %97 = getelementptr inbounds nuw %union.EftPVec, ptr %1, i64 %86, !dbg !237
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 64, !dbg !237
  call void @Vec4_Copy(ptr noundef nonnull %84, ptr noundef nonnull %98) #9, !dbg !238
  %99 = add nuw nsw i64 %86, 1, !dbg !239
    #dbg_value(i64 %99, !198, !DIExpression(), !201)
  %100 = icmp eq i64 %99, 10, !dbg !240
  br i1 %100, label %101, label %85, !dbg !241, !llvm.loop !242

101:                                              ; preds = %85
    #dbg_value(i64 0, !198, !DIExpression(), !201)
  store float 0.000000e+00, ptr %4, align 16, !dbg !245
    #dbg_value(i64 1, !198, !DIExpression(), !201)
  %102 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !248
  store float 0x3FB5555560000000, ptr %102, align 4, !dbg !249
    #dbg_value(i64 2, !198, !DIExpression(), !201)
  %103 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !248
  store float 0x3FC5555560000000, ptr %103, align 8, !dbg !250
    #dbg_value(i64 3, !198, !DIExpression(), !201)
  %104 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !248
  store float 2.500000e-01, ptr %104, align 4, !dbg !251
    #dbg_value(i64 4, !198, !DIExpression(), !201)
  %105 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !248
  store float 0x3FD5555560000000, ptr %105, align 16, !dbg !252
    #dbg_value(i64 5, !198, !DIExpression(), !201)
  %106 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !248
  store float 0x3FDAAAAAA0000000, ptr %106, align 4, !dbg !253
    #dbg_value(i64 6, !198, !DIExpression(), !201)
  %107 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !254
  store float 5.000000e-01, ptr %107, align 8, !dbg !257
    #dbg_value(i64 7, !198, !DIExpression(), !201)
  %108 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !254
  store float 0x3FE1249240000000, ptr %108, align 4, !dbg !258
    #dbg_value(i64 8, !198, !DIExpression(), !201)
  %109 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !254
  store float 0x3FE24924A0000000, ptr %109, align 16, !dbg !259
    #dbg_value(i64 9, !198, !DIExpression(), !201)
  %110 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !254
  store float 0x3FE36DB6E0000000, ptr %110, align 4, !dbg !260
    #dbg_value(i64 10, !198, !DIExpression(), !201)
  %111 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !254
  store float 0x3FE4924920000000, ptr %111, align 8, !dbg !261
    #dbg_value(i64 11, !198, !DIExpression(), !201)
  %112 = getelementptr inbounds nuw i8, ptr %4, i64 44, !dbg !254
  store float 0x3FE5B6DB80000000, ptr %112, align 4, !dbg !262
    #dbg_value(i64 12, !198, !DIExpression(), !201)
  %113 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !254
  store float 0x3FE6DB6DC0000000, ptr %113, align 16, !dbg !263
    #dbg_value(i64 13, !198, !DIExpression(), !201)
  %114 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !254
  store float 7.500000e-01, ptr %114, align 4, !dbg !264
    #dbg_value(i64 14, !198, !DIExpression(), !201)
  %115 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !254
  store float 0x3FE9249240000000, ptr %115, align 8, !dbg !265
    #dbg_value(i64 15, !198, !DIExpression(), !201)
  %116 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !254
  store float 0x3FEA492480000000, ptr %116, align 4, !dbg !266
    #dbg_value(i64 16, !198, !DIExpression(), !201)
  %117 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !254
  store float 0x3FEB6DB6E0000000, ptr %117, align 16, !dbg !267
    #dbg_value(i64 17, !198, !DIExpression(), !201)
  %118 = getelementptr inbounds nuw i8, ptr %4, i64 68, !dbg !254
  store float 0x3FEC924920000000, ptr %118, align 4, !dbg !268
    #dbg_value(i64 18, !198, !DIExpression(), !201)
  %119 = getelementptr inbounds nuw i8, ptr %4, i64 72, !dbg !254
  store float 0x3FEDB6DB80000000, ptr %119, align 8, !dbg !269
    #dbg_value(i64 19, !198, !DIExpression(), !201)
  %120 = getelementptr inbounds nuw i8, ptr %4, i64 76, !dbg !254
  store float 0x3FEEDB6DC0000000, ptr %120, align 4, !dbg !270
    #dbg_value(i64 20, !198, !DIExpression(), !201)
  br label %121, !dbg !271

121:                                              ; preds = %101, %121
  %122 = phi i64 [ 0, %101 ], [ %149, %121 ]
    #dbg_value(i64 %122, !198, !DIExpression(), !201)
  %123 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !272
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 352, !dbg !275
  %125 = trunc nuw nsw i64 %122 to i32, !dbg !276
  %126 = getelementptr inbounds nuw %struct.EftPVecU, ptr addrspace(271) %124, i32 %125, !dbg !276
  store float 0.000000e+00, ptr addrspace(271) %126, align 4, !dbg !277
  %127 = getelementptr inbounds nuw float, ptr %4, i64 %122, !dbg !278
  %128 = load float, ptr %127, align 4, !dbg !278
  %129 = fmul float %128, 9.500000e+01, !dbg !279
  %130 = fadd float %129, 2.000000e+01, !dbg !280
  %131 = fmul float %130, 0x400921FB40000000, !dbg !281
  %132 = fdiv float %131, 1.800000e+02, !dbg !282
  %133 = call float @Port_cosf(float noundef %132) #9, !dbg !283
  %134 = fneg float %133, !dbg !284
  %135 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !285
  %136 = getelementptr inbounds nuw %struct.EftPVecU, ptr addrspace(271) %135, i32 %125, !dbg !286
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 356, !dbg !287
  store float %134, ptr addrspace(271) %137, align 4, !dbg !288
  %138 = call float @Port_sinf(float noundef %132) #9, !dbg !289
  %139 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !290
  %140 = getelementptr inbounds nuw %struct.EftPVecU, ptr addrspace(271) %139, i32 %125, !dbg !291
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 360, !dbg !292
  store float %138, ptr addrspace(271) %141, align 4, !dbg !293
  %142 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !294
  %143 = getelementptr inbounds nuw %struct.EftPVecU, ptr addrspace(271) %142, i32 %125, !dbg !295
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 364, !dbg !296
  store float 1.000000e+00, ptr addrspace(271) %144, align 4, !dbg !297
  %145 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !298
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 352, !dbg !299
  %147 = getelementptr inbounds nuw %union.EftPVec, ptr addrspace(271) %146, i32 %125, !dbg !298
  %148 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !300
  call void @Vec3_Normalize(ptr noundef %148, ptr noundef %148) #9, !dbg !301
  %149 = add nuw nsw i64 %122, 1, !dbg !302
    #dbg_value(i64 %149, !198, !DIExpression(), !201)
  %150 = icmp eq i64 %149, 20, !dbg !303
  br i1 %150, label %151, label %121, !dbg !304, !llvm.loop !305

151:                                              ; preds = %121
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !307
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !307
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !307
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !307
  ret void, !dbg !308
}

; Function Attrs: noimplicitfloat
declare !dbg !309 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !310 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !313 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !316 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !317 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_GetShapePoint(ptr noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !320 {
    #dbg_value(ptr %0, !324, !DIExpression(), !328)
    #dbg_value(i32 %1, !325, !DIExpression(), !328)
    #dbg_value(i32 %2, !326, !DIExpression(), !328)
    #dbg_value(float %3, !327, !DIExpression(), !328)
  %5 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !329
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !330
  %7 = getelementptr inbounds %union.EftPVec, ptr addrspace(271) %6, i32 %2, !dbg !329
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !331
  tail call void @Vec3_Scale(ptr noundef %0, ptr noundef %8, float noundef %3) #9, !dbg !332
  %9 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !333
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !334
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !334
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !335
  %13 = load float, ptr %12, align 4, !dbg !336
  %14 = fmul float %11, %13, !dbg !337
  store float %14, ptr %12, align 4, !dbg !338
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !339
  store float 1.000000e+00, ptr %15, align 4, !dbg !340
  ret void, !dbg !341
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_GetShapeDir(ptr noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !342 {
    #dbg_value(ptr %0, !344, !DIExpression(), !348)
    #dbg_value(i32 %1, !345, !DIExpression(), !348)
    #dbg_value(i32 %2, !346, !DIExpression(), !348)
    #dbg_value(float %3, !347, !DIExpression(), !348)
  %5 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !349
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 352, !dbg !350
  %7 = getelementptr inbounds %union.EftPVec, ptr addrspace(271) %6, i32 %2, !dbg !349
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !351
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %8) #9, !dbg !352
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !353
  %10 = load float, ptr %9, align 4, !dbg !354
  %11 = fmul float %3, %10, !dbg !355
  store float %11, ptr %9, align 4, !dbg !356
  ret void, !dbg !357
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_CalcFrame(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !358 {
  %4 = alloca %union.EftPVec, align 16, !DIAssignID !376
    #dbg_assign(i1 poison, !373, !DIExpression(), !376, ptr %4, !DIExpression(), !377)
  %5 = alloca %union.EftPVec, align 16, !DIAssignID !378
    #dbg_assign(i1 poison, !374, !DIExpression(), !378, ptr %5, !DIExpression(), !377)
  %6 = alloca %union.EftPVec, align 16, !DIAssignID !379
    #dbg_assign(i1 poison, !375, !DIExpression(), !379, ptr %6, !DIExpression(), !377)
    #dbg_value(ptr %0, !370, !DIExpression(), !377)
    #dbg_value(i32 %1, !371, !DIExpression(), !377)
    #dbg_value(i32 %2, !372, !DIExpression(), !377)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !380
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !381
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !382
  tail call void @Mtx_StoreIdentity(ptr noundef %0) #9, !dbg !383
  %7 = icmp eq i32 %2, 5, !dbg !384
  br i1 %7, label %27, label %8, !dbg !386

8:                                                ; preds = %3
  call void @BtlCharApi_GetDir(i32 noundef %1, ptr noundef nonnull %4) #9, !dbg !387
  switch i32 %2, label %17 [
    i32 3, label %10
    i32 4, label %9
  ], !dbg !389

9:                                                ; preds = %8
    #dbg_assign(float %16, !373, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !391, ptr %14, !DIExpression(), !377)
  br label %10, !dbg !392

10:                                               ; preds = %8, %9
  %11 = phi float [ 1.000000e+00, %9 ], [ -1.000000e+00, %8 ]
  %12 = call float @BtlCharApi_GetFallSpeed(i32 noundef %1) #9, !dbg !395
  %13 = fadd float %12, %11, !dbg !395
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !395
  %15 = load float, ptr %14, align 4, !dbg !395
  %16 = fadd float %15, %13, !dbg !395
  store float %16, ptr %14, align 4, !dbg !395, !DIAssignID !391
  br label %17, !dbg !396

17:                                               ; preds = %10, %8
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #9, !dbg !396
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !397
  %19 = load float, ptr %18, align 4, !dbg !397
  %20 = call float @Port_asinf(float noundef %19) #9, !dbg !398
  store float %20, ptr %6, align 16, !dbg !399, !DIAssignID !400
    #dbg_assign(float %20, !375, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !400, ptr %6, !DIExpression(), !377)
  call void @Mtx_RotateX(ptr noundef %0, ptr noundef %0, float noundef %20) #9, !dbg !401
  call void @BtlCharApi_GetRot(i32 noundef %1, ptr noundef nonnull %6) #9, !dbg !402
  %21 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !403
  %22 = load float, ptr %21, align 4, !dbg !404
  %23 = fadd float %22, 0x400921FB40000000, !dbg !405
    #dbg_assign(float %23, !375, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !406, ptr %21, !DIExpression(), !377)
  %24 = fcmp ogt float %23, 0x400921FB40000000, !dbg !407
  %25 = fadd float %23, 0xC01921FB40000000, !dbg !409
  %26 = select i1 %24, float %25, float %23, !dbg !409
  store float %26, ptr %21, align 4, !dbg !410, !DIAssignID !406
  br label %36, !dbg !411

27:                                               ; preds = %3
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef 46, ptr noundef nonnull %5) #9, !dbg !412
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef 3, ptr noundef nonnull %4) #9, !dbg !414
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %5) #9, !dbg !415
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #9, !dbg !416
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !417
  %29 = load float, ptr %28, align 4, !dbg !417
  %30 = fneg float %29, !dbg !418
  %31 = call float @Port_asinf(float noundef %30) #9, !dbg !419
    #dbg_assign(float %31, !375, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !420, ptr %6, !DIExpression(), !377)
  %32 = load float, ptr %4, align 16, !dbg !421
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !422
  %34 = load float, ptr %33, align 8, !dbg !422
  %35 = call float @Port_atan2f(float noundef %32, float noundef %34) #9, !dbg !423
    #dbg_assign(float %35, !375, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !424, ptr %6, !DIExpression(DW_OP_plus_uconst, 4), !377)
  call void @Mtx_RotateX(ptr noundef %0, ptr noundef %0, float noundef %31) #9, !dbg !425
  br label %36

36:                                               ; preds = %27, %17
  %37 = phi float [ %35, %27 ], [ %26, %17 ]
  call void @Mtx_RotateY(ptr noundef %0, ptr noundef %0, float noundef %37) #9, !dbg !426
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !427
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !427
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !427
  ret void, !dbg !428
}

; Function Attrs: noimplicitfloat
declare !dbg !429 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local void @BtlCharApi_GetDir(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local float @BtlCharApi_GetFallSpeed(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !438 dso_local float @Port_asinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !439 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !442 dso_local void @BtlCharApi_GetRot(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !443 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !444 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !447 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !450 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_CalcDrift(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !453 {
  %3 = alloca %union.EftPVec, align 16, !DIAssignID !463
    #dbg_assign(i1 poison, !459, !DIExpression(), !463, ptr %3, !DIExpression(), !464)
  %4 = alloca %union.EftPVec, align 16, !DIAssignID !465
    #dbg_assign(i1 poison, !460, !DIExpression(), !465, ptr %4, !DIExpression(), !464)
  %5 = alloca %union.EftPVec, align 16, !DIAssignID !466
    #dbg_assign(i1 poison, !461, !DIExpression(), !466, ptr %5, !DIExpression(), !464)
    #dbg_value(ptr %0, !457, !DIExpression(), !464)
    #dbg_value(i32 %1, !458, !DIExpression(), !464)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !467
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !468
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !469
  %6 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !470
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !471
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !471
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !472
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !472
  %11 = tail call i32 @Port_Rand() #9, !dbg !473
  %12 = sitofp i32 %11 to float, !dbg !474
  %13 = fdiv float %12, 0x41DFFFFFE0000000, !dbg !475
  %14 = fmul float %10, %13, !dbg !476
  %15 = fadd float %8, %14, !dbg !477
    #dbg_value(float %15, !462, !DIExpression(), !464)
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef 48, ptr noundef nonnull %3) #9, !dbg !478
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !479
  store float 0.000000e+00, ptr %16, align 4, !dbg !480, !DIAssignID !481
    #dbg_assign(float 0.000000e+00, !459, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !481, ptr %16, !DIExpression(), !464)
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef 3, ptr noundef nonnull %4) #9, !dbg !482
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !483
  store float 0.000000e+00, ptr %17, align 4, !dbg !484, !DIAssignID !485
    #dbg_assign(float 0.000000e+00, !460, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !485, ptr %17, !DIExpression(), !464)
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %3) #9, !dbg !486
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #9, !dbg !487
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %15) #9, !dbg !488
  call void @BtlCharApi_GetFrameMove(i32 noundef %1, ptr noundef %0) #9, !dbg !489
  %18 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !490
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 20, !dbg !491
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !491
  call void @Vec3_Scale(ptr noundef %0, ptr noundef %0, float noundef %20) #9, !dbg !492
  call void @Vec4_Clamp(ptr noundef %0, ptr noundef %0, float noundef -5.000000e-01, float noundef 5.000000e-01) #9, !dbg !493
  call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %5) #9, !dbg !494
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !495
  store float 0.000000e+00, ptr %21, align 4, !dbg !496
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !497
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !497
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !497
  ret void, !dbg !498
}

; Function Attrs: noimplicitfloat
declare !dbg !499 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !502 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !503 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !504 dso_local void @BtlCharApi_GetFrameMove(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !505 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !508 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 384) i32 @EftGlow_CalcPartFlags(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !509 {
    #dbg_value(ptr %0, !553, !DIExpression(), !558)
    #dbg_value(i32 %1, !554, !DIExpression(), !558)
    #dbg_value(i32 %2, !555, !DIExpression(), !558)
  %4 = load i32, ptr %0, align 16, !dbg !559
  %5 = and i32 %4, 2, !dbg !560
    #dbg_value(i32 %5, !556, !DIExpression(), !558)
    #dbg_value(i32 %4, !557, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !558)
  %6 = icmp eq i32 %1, 0, !dbg !561
  %7 = or disjoint i32 %5, 32, !dbg !563
  %8 = icmp eq i32 %2, 0, !dbg !563
  %9 = or disjoint i32 %5, 64, !dbg !563
  %10 = select i1 %8, i32 %5, i32 %9, !dbg !563
  %11 = select i1 %6, i32 %10, i32 %7, !dbg !563
    #dbg_value(i32 %11, !556, !DIExpression(), !558)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !564
  %13 = load i32, ptr %12, align 4, !dbg !564
  switch i32 %13, label %18 [
    i32 3, label %14
    i32 4, label %16
  ], !dbg !566

14:                                               ; preds = %3
  %15 = or disjoint i32 %11, 128, !dbg !567
    #dbg_value(i32 %15, !556, !DIExpression(), !558)
  br label %18, !dbg !569

16:                                               ; preds = %3
  %17 = or disjoint i32 %11, 256, !dbg !570
    #dbg_value(i32 %17, !556, !DIExpression(), !558)
  br label %18, !dbg !573

18:                                               ; preds = %3, %16, %14
  %19 = phi i32 [ %15, %14 ], [ %17, %16 ], [ %11, %3 ], !dbg !558
    #dbg_value(i32 %4, !557, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !558)
    #dbg_value(i32 %19, !556, !DIExpression(), !558)
  %20 = lshr i32 %4, 1, !dbg !574
  %21 = and i32 %20, 16, !dbg !574
  %22 = or i32 %19, %21, !dbg !574
    #dbg_value(i32 %22, !556, !DIExpression(), !558)
  ret i32 %22, !dbg !576
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @EftGlow_GetAlpha(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !577 {
    #dbg_value(ptr %0, !581, !DIExpression(), !585)
    #dbg_value(i32 %1, !582, !DIExpression(), !585)
    #dbg_value(i32 %2, !583, !DIExpression(), !585)
  %4 = and i32 %1, 2, !dbg !586
  %5 = icmp eq i32 %4, 0, !dbg !588
  %6 = and i32 %1, 32, !dbg !589
  %7 = icmp eq i32 %6, 0, !dbg !589
  br i1 %5, label %13, label %8, !dbg !590

8:                                                ; preds = %3
    #dbg_value(float poison, !584, !DIExpression(), !585)
    #dbg_value(float poison, !584, !DIExpression(), !585)
  br i1 %7, label %11, label %9, !dbg !591

9:                                                ; preds = %8
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !594
  br label %20, !dbg !596

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !597
  br label %20

13:                                               ; preds = %3
  br i1 %7, label %18, label %14, !dbg !599

14:                                               ; preds = %13
  %15 = sext i32 %2 to i64, !dbg !601
  %16 = getelementptr %union.EftPVec, ptr %0, i64 %15, !dbg !601
  %17 = getelementptr i8, ptr %16, i64 620, !dbg !603
    #dbg_value(float poison, !584, !DIExpression(), !585)
  br label %20, !dbg !604

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 412, !dbg !605
    #dbg_value(float poison, !584, !DIExpression(), !585)
  br label %20

20:                                               ; preds = %14, %18, %9, %11
  %21 = phi ptr [ %10, %9 ], [ %12, %11 ], [ %17, %14 ], [ %19, %18 ]
  %22 = load float, ptr %21, align 4, !dbg !589
    #dbg_value(float %22, !584, !DIExpression(), !585)
  %23 = and i32 %1, 8, !dbg !607
  %24 = icmp eq i32 %23, 0, !dbg !609
  %25 = fmul float %22, 0x3FF1999980000000
  %26 = select i1 %24, float %22, float %25, !dbg !610
    #dbg_value(float %26, !584, !DIExpression(), !585)
  ret float %26, !dbg !611
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftGlow_CalcLength(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !612 {
    #dbg_value(ptr %0, !658, !DIExpression(), !707)
    #dbg_value(i32 %1, !659, !DIExpression(), !707)
  %3 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !708
    #dbg_value(ptr addrspace(271) %3, !660, !DIExpression(), !707)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !709
  %5 = getelementptr inbounds float, ptr addrspace(271) %4, i32 %1, !dbg !710
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !711
    #dbg_value(float %6, !703, !DIExpression(), !707)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !712
    #dbg_value(ptr addrspace(271) %7, !704, !DIExpression(), !707)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !713
    #dbg_value(ptr addrspace(271) %8, !706, !DIExpression(), !707)
  %9 = load i32, ptr %0, align 16, !dbg !714
  %10 = and i32 %9, 2, !dbg !716
  %11 = icmp eq i32 %10, 0, !dbg !717
  br i1 %11, label %23, label %12, !dbg !718

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !719
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !721
    #dbg_value(float %14, !703, !DIExpression(), !707)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !722
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !723
  %17 = load i8, ptr %16, align 4, !dbg !723
  %18 = zext i8 %17 to i32, !dbg !724
  %19 = getelementptr inbounds nuw [4 x float], ptr addrspace(271) %15, i32 %18, !dbg !724
  %20 = getelementptr inbounds float, ptr addrspace(271) %19, i32 %1, !dbg !724
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !724
  %22 = fmul float %14, %21, !dbg !725
    #dbg_value(float %22, !703, !DIExpression(), !707)
  br label %73, !dbg !726

23:                                               ; preds = %2
  %24 = and i32 %9, 32, !dbg !727
  %25 = icmp eq i32 %24, 0, !dbg !729
  br i1 %25, label %46, label %26, !dbg !730

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !731
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !731
  %29 = fmul float %6, %28, !dbg !733
    #dbg_value(float %29, !703, !DIExpression(), !707)
  %30 = and i32 %9, 384, !dbg !734
  %31 = icmp eq i32 %30, 0, !dbg !734
  %32 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !736
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 13, !dbg !736
  %34 = load i8, ptr %33, align 1, !dbg !736
  %35 = zext i8 %34 to i32, !dbg !736
  br i1 %31, label %41, label %36, !dbg !734

36:                                               ; preds = %26
  %37 = getelementptr inbounds nuw %struct.EftPGlowNodeB, ptr addrspace(271) %32, i32 %35, !dbg !737
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1416, !dbg !739
  %39 = load float, ptr addrspace(271) %38, align 8, !dbg !739
  %40 = fmul float %29, %39, !dbg !740
    #dbg_value(float %40, !703, !DIExpression(), !707)
  br label %73, !dbg !741

41:                                               ; preds = %26
  %42 = getelementptr inbounds nuw %struct.EftPGlowNode, ptr addrspace(271) %32, i32 %35, !dbg !742
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 1184, !dbg !744
  %44 = load float, ptr addrspace(271) %43, align 8, !dbg !744
  %45 = fmul float %29, %44, !dbg !745
    #dbg_value(float %45, !703, !DIExpression(), !707)
  br label %73

46:                                               ; preds = %23
  %47 = and i32 %9, 64, !dbg !746
  %48 = icmp eq i32 %47, 0, !dbg !749
  br i1 %48, label %49, label %52, !dbg !750

49:                                               ; preds = %46
  %50 = load float, ptr addrspace(271) %8, align 4, !dbg !751
  %51 = fmul float %6, %50, !dbg !753
    #dbg_value(float %51, !703, !DIExpression(), !707)
  br label %52, !dbg !754

52:                                               ; preds = %49, %46
  %53 = phi float [ %6, %46 ], [ %51, %49 ], !dbg !707
    #dbg_value(float %53, !703, !DIExpression(), !707)
  %54 = and i32 %9, 384, !dbg !755
  %55 = icmp eq i32 %54, 0, !dbg !755
  %56 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !757
  br i1 %55, label %65, label %57, !dbg !755

57:                                               ; preds = %52
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1408, !dbg !758
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 13, !dbg !760
  %60 = load i8, ptr %59, align 1, !dbg !760
  %61 = zext i8 %60 to i32, !dbg !761
  %62 = getelementptr inbounds nuw %struct.EftPGlowNodeB, ptr addrspace(271) %58, i32 %61, !dbg !761
  %63 = load float, ptr addrspace(271) %62, align 16, !dbg !762
  %64 = fmul float %53, %63, !dbg !763
    #dbg_value(float %64, !703, !DIExpression(), !707)
  br label %73, !dbg !764

65:                                               ; preds = %52
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 13, !dbg !765
  %67 = load i8, ptr %66, align 1, !dbg !765
  %68 = zext i8 %67 to i32, !dbg !767
  %69 = getelementptr inbounds nuw %struct.EftPGlowNode, ptr addrspace(271) %56, i32 %68, !dbg !767
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1176, !dbg !768
  %71 = load float, ptr addrspace(271) %70, align 8, !dbg !768
  %72 = fmul float %53, %71, !dbg !769
    #dbg_value(float %72, !703, !DIExpression(), !707)
  br label %73

73:                                               ; preds = %41, %36, %65, %57, %12
  %74 = phi float [ %22, %12 ], [ %40, %36 ], [ %45, %41 ], [ %64, %57 ], [ %72, %65 ], !dbg !770
    #dbg_value(float %74, !703, !DIExpression(), !707)
  %75 = and i32 %9, 16, !dbg !771
  %76 = icmp eq i32 %75, 0, !dbg !773
  br i1 %76, label %80, label %77, !dbg !774

77:                                               ; preds = %73
  %78 = load float, ptr addrspace(271) %7, align 4, !dbg !775
  %79 = fmul float %74, %78, !dbg !777
    #dbg_value(float %79, !703, !DIExpression(), !707)
  br label %80, !dbg !778

80:                                               ; preds = %77, %73
  %81 = phi float [ %79, %77 ], [ %74, %73 ], !dbg !707
    #dbg_value(float %81, !703, !DIExpression(), !707)
  %82 = and i32 %9, 8, !dbg !779
  %83 = icmp eq i32 %82, 0, !dbg !781
  br i1 %83, label %88, label %84, !dbg !782

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !783
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !783
  %87 = fmul float %81, %86, !dbg !785
    #dbg_value(float %87, !703, !DIExpression(), !707)
  br label %88, !dbg !786

88:                                               ; preds = %84, %80
  %89 = phi float [ %87, %84 ], [ %81, %80 ], !dbg !707
    #dbg_value(float %89, !703, !DIExpression(), !707)
  ret float %89, !dbg !787
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftGlow_CalcWidth(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !788 {
    #dbg_value(ptr %0, !790, !DIExpression(), !796)
    #dbg_value(i32 %1, !791, !DIExpression(), !796)
  %3 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !797
    #dbg_value(ptr addrspace(271) %3, !792, !DIExpression(), !796)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !798
  %5 = getelementptr inbounds float, ptr addrspace(271) %4, i32 %1, !dbg !799
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !800
    #dbg_value(float %6, !793, !DIExpression(), !796)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !801
    #dbg_value(ptr addrspace(271) %7, !794, !DIExpression(), !796)
    #dbg_value(ptr addrspace(271) %3, !795, !DIExpression(DW_OP_plus_uconst, 92, DW_OP_stack_value), !796)
  %8 = load i32, ptr %0, align 16, !dbg !802
  %9 = and i32 %8, 2, !dbg !804
  %10 = icmp eq i32 %9, 0, !dbg !805
  br i1 %10, label %22, label %11, !dbg !806

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !807
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !809
    #dbg_value(float %13, !793, !DIExpression(), !796)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 116, !dbg !810
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !811
  %16 = load i8, ptr %15, align 4, !dbg !811
  %17 = zext i8 %16 to i32, !dbg !812
  %18 = getelementptr inbounds nuw [4 x float], ptr addrspace(271) %14, i32 %17, !dbg !812
  %19 = getelementptr inbounds float, ptr addrspace(271) %18, i32 %1, !dbg !812
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !812
  %21 = fmul float %13, %20, !dbg !813
    #dbg_value(float %21, !793, !DIExpression(), !796)
  br label %68, !dbg !814

22:                                               ; preds = %2
  %23 = and i32 %8, 32, !dbg !815
  %24 = icmp eq i32 %23, 0, !dbg !817
  br i1 %24, label %45, label %25, !dbg !818

25:                                               ; preds = %22
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !819
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !819
  %28 = fmul float %6, %27, !dbg !821
    #dbg_value(float %28, !793, !DIExpression(), !796)
  %29 = and i32 %8, 384, !dbg !822
  %30 = icmp eq i32 %29, 0, !dbg !822
  %31 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !824
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 13, !dbg !824
  %33 = load i8, ptr %32, align 1, !dbg !824
  %34 = zext i8 %33 to i32, !dbg !824
  br i1 %30, label %40, label %35, !dbg !822

35:                                               ; preds = %25
  %36 = getelementptr inbounds nuw %struct.EftPGlowNodeB, ptr addrspace(271) %31, i32 %34, !dbg !825
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1420, !dbg !827
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !827
  %39 = fmul float %28, %38, !dbg !828
    #dbg_value(float %39, !793, !DIExpression(), !796)
  br label %68, !dbg !829

40:                                               ; preds = %25
  %41 = getelementptr inbounds nuw %struct.EftPGlowNode, ptr addrspace(271) %31, i32 %34, !dbg !830
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1188, !dbg !832
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !832
  %44 = fmul float %28, %43, !dbg !833
    #dbg_value(float %44, !793, !DIExpression(), !796)
  br label %68

45:                                               ; preds = %22
  %46 = and i32 %8, 64, !dbg !834
  %47 = icmp eq i32 %46, 0, !dbg !837
  %48 = select i1 %47, i32 96, i32 92, !dbg !838
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %48, !dbg !838
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !839
  %51 = fmul float %6, %50, !dbg !839
    #dbg_value(float %51, !793, !DIExpression(), !796)
  %52 = and i32 %8, 384, !dbg !840
  %53 = icmp eq i32 %52, 0, !dbg !840
  %54 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !842
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 13, !dbg !842
  %56 = load i8, ptr %55, align 1, !dbg !842
  %57 = zext i8 %56 to i32, !dbg !842
  br i1 %53, label %63, label %58, !dbg !840

58:                                               ; preds = %45
  %59 = getelementptr inbounds nuw %struct.EftPGlowNodeB, ptr addrspace(271) %54, i32 %57, !dbg !843
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 1412, !dbg !845
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !845
  %62 = fmul float %51, %61, !dbg !846
    #dbg_value(float %62, !793, !DIExpression(), !796)
  br label %68, !dbg !847

63:                                               ; preds = %45
  %64 = getelementptr inbounds nuw %struct.EftPGlowNode, ptr addrspace(271) %54, i32 %57, !dbg !848
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 1180, !dbg !850
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !850
  %67 = fmul float %51, %66, !dbg !851
    #dbg_value(float %67, !793, !DIExpression(), !796)
  br label %68

68:                                               ; preds = %40, %35, %63, %58, %11
  %69 = phi float [ %21, %11 ], [ %39, %35 ], [ %44, %40 ], [ %62, %58 ], [ %67, %63 ], !dbg !852
    #dbg_value(float %69, !793, !DIExpression(), !796)
  %70 = and i32 %8, 16, !dbg !853
  %71 = icmp eq i32 %70, 0, !dbg !855
  br i1 %71, label %75, label %72, !dbg !856

72:                                               ; preds = %68
  %73 = load float, ptr addrspace(271) %7, align 4, !dbg !857
  %74 = fmul float %69, %73, !dbg !859
    #dbg_value(float %74, !793, !DIExpression(), !796)
  br label %75, !dbg !860

75:                                               ; preds = %72, %68
  %76 = phi float [ %74, %72 ], [ %69, %68 ], !dbg !796
    #dbg_value(float %76, !793, !DIExpression(), !796)
  %77 = and i32 %8, 8, !dbg !861
  %78 = icmp eq i32 %77, 0, !dbg !863
  br i1 %78, label %83, label %79, !dbg !864

79:                                               ; preds = %75
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !865
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !865
  %82 = fmul float %76, %81, !dbg !867
    #dbg_value(float %82, !793, !DIExpression(), !796)
  br label %83, !dbg !868

83:                                               ; preds = %79, %75
  %84 = phi float [ %82, %79 ], [ %76, %75 ], !dbg !796
    #dbg_value(float %84, !793, !DIExpression(), !796)
  ret float %84, !dbg !869
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftGlow_AllocPart() local_unnamed_addr #5 !dbg !870 {
  %1 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !876
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !878
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !878
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !879
  br i1 %4, label %8, label %5, !dbg !880

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %3, !874, !DIExpression(), !881)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !882
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 16, !dbg !884
  store ptr addrspace(271) %7, ptr addrspace(271) %2, align 4, !dbg !885
  br label %17, !dbg !886

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !887
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !887
  %11 = icmp slt i32 %10, 70, !dbg !889
  br i1 %11, label %12, label %26, !dbg !890

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !891
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 8, !dbg !891
  %15 = add nsw i32 %10, 1, !dbg !893
  store i32 %15, ptr addrspace(271) %9, align 4, !dbg !894
  %16 = getelementptr inbounds %struct.EftPGlowPart, ptr addrspace(271) %14, i32 %10, !dbg !895
    #dbg_value(ptr addrspace(271) %16, !874, !DIExpression(), !881)
  br label %17

17:                                               ; preds = %12, %5
  %18 = phi ptr addrspace(271) [ %3, %5 ], [ %16, %12 ], !dbg !896
    #dbg_value(ptr addrspace(271) %18, !874, !DIExpression(), !881)
  %19 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !897
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !898
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 16, !dbg !899
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 176, !dbg !900
  store ptr addrspace(271) %21, ptr addrspace(271) %22, align 16, !dbg !901
  %23 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !902
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !903
  store ptr addrspace(271) %18, ptr addrspace(271) %24, align 16, !dbg !904
  store i32 0, ptr addrspace(271) %18, align 16, !dbg !905
  %25 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !906
  br label %26, !dbg !907

26:                                               ; preds = %8, %17
  %27 = phi ptr [ %25, %17 ], [ null, %8 ], !dbg !881
  ret ptr %27, !dbg !908
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftGlow_SpawnPart(ptr noundef %0, i32 noundef %1, float noundef %2, ptr noundef readonly captures(none) %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !909 {
  %7 = alloca %union.EftPVec, align 16, !DIAssignID !938
    #dbg_assign(i1 poison, !919, !DIExpression(), !938, ptr %7, !DIExpression(), !939)
    #dbg_value(ptr %0, !913, !DIExpression(), !939)
    #dbg_value(i32 %1, !914, !DIExpression(), !939)
    #dbg_value(float %2, !915, !DIExpression(), !939)
    #dbg_value(ptr %3, !916, !DIExpression(), !939)
    #dbg_value(i32 %4, !917, !DIExpression(), !939)
    #dbg_value(i32 %5, !918, !DIExpression(), !939)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !940
  %8 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !941
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !943
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !943
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !944
  br i1 %11, label %15, label %12, !dbg !945

12:                                               ; preds = %6
    #dbg_value(ptr addrspace(271) %10, !874, !DIExpression(), !946)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 176, !dbg !947
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 16, !dbg !948
  store ptr addrspace(271) %14, ptr addrspace(271) %9, align 4, !dbg !949
  br label %24, !dbg !950

15:                                               ; preds = %6
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !951
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !951
  %18 = icmp slt i32 %17, 70, !dbg !952
  br i1 %18, label %19, label %33, !dbg !953

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !954
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 8, !dbg !954
  %22 = add nsw i32 %17, 1, !dbg !955
  store i32 %22, ptr addrspace(271) %16, align 4, !dbg !956
  %23 = getelementptr inbounds %struct.EftPGlowPart, ptr addrspace(271) %21, i32 %17, !dbg !957
    #dbg_value(ptr addrspace(271) %23, !874, !DIExpression(), !946)
  br label %24

24:                                               ; preds = %19, %12
  %25 = phi ptr addrspace(271) [ %10, %12 ], [ %23, %19 ], !dbg !958
    #dbg_value(ptr addrspace(271) %25, !874, !DIExpression(), !946)
  %26 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !959
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !960
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !961
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 176, !dbg !962
  store ptr addrspace(271) %28, ptr addrspace(271) %29, align 16, !dbg !963
  %30 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !964
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !965
  store ptr addrspace(271) %25, ptr addrspace(271) %31, align 16, !dbg !966
  store i32 0, ptr addrspace(271) %25, align 16, !dbg !967
  %32 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !968
  br label %33, !dbg !969

33:                                               ; preds = %15, %24
  %34 = phi ptr [ %32, %24 ], [ null, %15 ], !dbg !946
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !970
    #dbg_value(ptr addrspace(271) %35, !920, !DIExpression(), !939)
  %36 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !971
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !972
  %38 = load i32, ptr %37, align 4, !dbg !972
  %39 = getelementptr %struct.EftPGlowNode, ptr addrspace(271) %36, i32 %38, !dbg !971
  %40 = getelementptr i8, ptr addrspace(271) %39, i32 1172, !dbg !973
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !974
    #dbg_value(i32 %41, !921, !DIExpression(), !939)
  %42 = tail call i32 @Port_Rand() #9, !dbg !975
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !976
  %44 = load i32, ptr %43, align 4, !dbg !976
  %45 = srem i32 %42, %44, !dbg !977
    #dbg_value(i32 %45, !922, !DIExpression(), !939)
  %46 = icmp eq ptr addrspace(271) %35, null, !dbg !978
  br i1 %46, label %428, label %47, !dbg !980

47:                                               ; preds = %33
    #dbg_value(ptr %0, !553, !DIExpression(), !981)
    #dbg_value(i32 %5, !554, !DIExpression(), !981)
    #dbg_value(i32 %4, !555, !DIExpression(), !981)
  %48 = load i32, ptr %0, align 16, !dbg !983
  %49 = and i32 %48, 2, !dbg !984
    #dbg_value(i32 %49, !556, !DIExpression(), !981)
    #dbg_value(i32 %48, !557, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !981)
  %50 = icmp ne i32 %5, 0, !dbg !985
  %51 = or disjoint i32 %49, 32, !dbg !986
  %52 = icmp eq i32 %4, 0, !dbg !986
  %53 = or disjoint i32 %49, 64, !dbg !986
  %54 = select i1 %52, i32 %49, i32 %53, !dbg !986
  %55 = select i1 %50, i32 %51, i32 %54, !dbg !986
    #dbg_value(i32 %55, !556, !DIExpression(), !981)
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !987
  %57 = load i32, ptr %56, align 4, !dbg !987
  switch i32 %57, label %62 [
    i32 3, label %58
    i32 4, label %60
  ], !dbg !988

58:                                               ; preds = %47
  %59 = or disjoint i32 %55, 128, !dbg !989
    #dbg_value(i32 %59, !556, !DIExpression(), !981)
  br label %62, !dbg !990

60:                                               ; preds = %47
  %61 = or disjoint i32 %55, 256, !dbg !991
    #dbg_value(i32 %61, !556, !DIExpression(), !981)
  br label %62, !dbg !992

62:                                               ; preds = %47, %58, %60
  %63 = phi i32 [ %59, %58 ], [ %61, %60 ], [ %55, %47 ], !dbg !981
    #dbg_value(i32 %48, !557, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !981)
    #dbg_value(i32 %63, !556, !DIExpression(), !981)
  %64 = lshr i32 %48, 1, !dbg !993
  %65 = and i32 %64, 16, !dbg !993
  %66 = or i32 %63, %65, !dbg !993
    #dbg_value(i32 %66, !556, !DIExpression(), !981)
  store i32 %66, ptr addrspace(271) %35, align 16, !dbg !994
  %67 = zext i1 %50 to i8, !dbg !995
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !997
  store i8 %67, ptr addrspace(271) %68, align 4, !dbg !997
  %69 = load i32, ptr addrspace(271) %35, align 16, !dbg !998
  %70 = and i32 %69, 2, !dbg !1000
  %71 = icmp eq i32 %70, 0, !dbg !1001
  br i1 %71, label %74, label %72, !dbg !1002

72:                                               ; preds = %62
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 5, !dbg !1003
  store i8 3, ptr addrspace(271) %73, align 1, !dbg !1005
  br label %85, !dbg !1006

74:                                               ; preds = %62
  %75 = and i32 %69, 32, !dbg !1007
  %76 = icmp eq i32 %75, 0, !dbg !1009
  br i1 %76, label %79, label %77, !dbg !1010

77:                                               ; preds = %74
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 5, !dbg !1011
  store i8 2, ptr addrspace(271) %78, align 1, !dbg !1013
  br label %85, !dbg !1014

79:                                               ; preds = %74
  %80 = and i32 %69, 64, !dbg !1015
  %81 = icmp eq i32 %80, 0, !dbg !1017
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 5, !dbg !1018
  br i1 %81, label %84, label %83, !dbg !1019

83:                                               ; preds = %79
  store i8 0, ptr addrspace(271) %82, align 1, !dbg !1020
  br label %85, !dbg !1022

84:                                               ; preds = %79
  store i8 1, ptr addrspace(271) %82, align 1, !dbg !1023
  br label %85

85:                                               ; preds = %77, %84, %83, %72
  %86 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !1025
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 28, !dbg !1026
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !1026
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 32, !dbg !1027
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !1027
  %91 = tail call i32 @Port_Rand() #9, !dbg !1028
  %92 = sitofp i32 %91 to float, !dbg !1029
  %93 = fdiv float %92, 0x41DFFFFFE0000000, !dbg !1030
  %94 = fmul float %90, %93, !dbg !1031
  %95 = fadd float %88, %94, !dbg !1032
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !1033
  store float %95, ptr addrspace(271) %96, align 16, !dbg !1034
  %97 = load i32, ptr addrspace(271) %35, align 16, !dbg !1035
  %98 = and i32 %97, 8, !dbg !1037
  %99 = icmp eq i32 %98, 0, !dbg !1038
  br i1 %99, label %102, label %100, !dbg !1039

100:                                              ; preds = %85
  %101 = fmul float %95, 0x3FECCCCCC0000000, !dbg !1040
  store float %101, ptr addrspace(271) %96, align 16, !dbg !1042
  br label %102, !dbg !1043

102:                                              ; preds = %100, %85
  %103 = phi float [ %101, %100 ], [ %95, %85 ], !dbg !1044
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 20, !dbg !1045
  store float %103, ptr addrspace(271) %104, align 4, !dbg !1046
  %105 = trunc i32 %1 to i8, !dbg !1047
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 7, !dbg !1048
  store i8 %105, ptr addrspace(271) %106, align 1, !dbg !1049
  %107 = load i32, ptr %37, align 4, !dbg !1050
  %108 = trunc i32 %107 to i8, !dbg !1051
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 13, !dbg !1052
  store i8 %108, ptr addrspace(271) %109, align 1, !dbg !1053
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 56, !dbg !1054
  store float %2, ptr addrspace(271) %110, align 8, !dbg !1055
    #dbg_value(float 0.000000e+00, !926, !DIExpression(), !939)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 128, !dbg !1056
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !1057
  tail call void @Vec4_Set(ptr noundef %112, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #9, !dbg !1058
  %113 = tail call float @EftGlow_CalcWidth(ptr noundef %34, i32 noundef 0) #10, !dbg !1059
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 28, !dbg !1060
  store float %113, ptr addrspace(271) %114, align 4, !dbg !1061
  %115 = tail call float @EftGlow_CalcLength(ptr noundef %34, i32 noundef 0) #10, !dbg !1062
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 32, !dbg !1063
  store float %115, ptr addrspace(271) %116, align 16, !dbg !1064
  %117 = tail call float @EftGlow_CalcWidth(ptr noundef %34, i32 noundef 1) #10, !dbg !1065
  %118 = fsub float %117, %113, !dbg !1066
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 44, !dbg !1067
  store float %118, ptr addrspace(271) %119, align 4, !dbg !1068
  %120 = load float, ptr addrspace(271) %96, align 16, !dbg !1069
  %121 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !1070
  %122 = load float, ptr addrspace(271) %121, align 4, !dbg !1071
  %123 = fmul float %120, %122, !dbg !1072
  %124 = fdiv float %118, %123, !dbg !1073
  store float %124, ptr addrspace(271) %119, align 4, !dbg !1074
  %125 = tail call float @EftGlow_CalcLength(ptr noundef %34, i32 noundef 1) #10, !dbg !1075
  %126 = fsub float %125, %115, !dbg !1076
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 48, !dbg !1077
  store float %126, ptr addrspace(271) %127, align 16, !dbg !1078
  %128 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !1079
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !1080
  %130 = fmul float %120, %129, !dbg !1081
  %131 = fdiv float %126, %130, !dbg !1082
  store float %131, ptr addrspace(271) %127, align 16, !dbg !1083
  %132 = load i32, ptr addrspace(271) %35, align 16, !dbg !1084
  %133 = and i32 %132, 16, !dbg !1086
  %134 = icmp eq i32 %133, 0, !dbg !1087
  br i1 %134, label %143, label %135, !dbg !1088

135:                                              ; preds = %102
  %136 = tail call i32 @Port_Rand() #9, !dbg !1089
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1091
  %138 = load i32, ptr %137, align 4, !dbg !1091
  %139 = srem i32 %136, %138, !dbg !1092
  %140 = trunc i32 %139 to i8, !dbg !1093
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 6, !dbg !1094
  store i8 %140, ptr addrspace(271) %141, align 2, !dbg !1095
  %142 = load i32, ptr addrspace(271) %35, align 16, !dbg !1096
  br label %143, !dbg !1097

143:                                              ; preds = %135, %102
  %144 = phi i32 [ %142, %135 ], [ %132, %102 ], !dbg !1096
    #dbg_value(ptr %0, !581, !DIExpression(), !1098)
    #dbg_value(i32 %144, !582, !DIExpression(), !1098)
    #dbg_value(i32 %45, !583, !DIExpression(), !1098)
  %145 = and i32 %144, 2, !dbg !1100
  %146 = icmp eq i32 %145, 0, !dbg !1101
  %147 = and i32 %144, 32, !dbg !1102
  %148 = icmp eq i32 %147, 0, !dbg !1102
  br i1 %146, label %154, label %149, !dbg !1103

149:                                              ; preds = %143
    #dbg_value(float poison, !584, !DIExpression(), !1098)
  br i1 %148, label %152, label %150, !dbg !1104

150:                                              ; preds = %149
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1105
  br label %161, !dbg !1106

152:                                              ; preds = %149
  %153 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1107
  br label %161

154:                                              ; preds = %143
  br i1 %148, label %159, label %155, !dbg !1108

155:                                              ; preds = %154
  %156 = sext i32 %45 to i64, !dbg !1109
  %157 = getelementptr %union.EftPVec, ptr %0, i64 %156, !dbg !1109
  %158 = getelementptr i8, ptr %157, i64 620, !dbg !1110
    #dbg_value(float poison, !584, !DIExpression(), !1098)
  br label %161, !dbg !1111

159:                                              ; preds = %154
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 412, !dbg !1112
    #dbg_value(float poison, !584, !DIExpression(), !1098)
  br label %161

161:                                              ; preds = %150, %152, %155, %159
  %162 = phi ptr [ %151, %150 ], [ %153, %152 ], [ %158, %155 ], [ %160, %159 ]
  %163 = load float, ptr %162, align 4, !dbg !1102
    #dbg_value(float %163, !584, !DIExpression(), !1098)
  %164 = and i32 %144, 8, !dbg !1113
  %165 = icmp eq i32 %164, 0, !dbg !1114
  %166 = fmul float %163, 0x3FF1999980000000
  %167 = select i1 %165, float %163, float %166, !dbg !1115
    #dbg_value(float %167, !584, !DIExpression(), !1098)
    #dbg_value(float %167, !925, !DIExpression(), !939)
  %168 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !1116
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 180, !dbg !1117
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 5, !dbg !1118
  %171 = load i8, ptr addrspace(271) %170, align 1, !dbg !1118
  %172 = zext i8 %171 to i32, !dbg !1119
  %173 = getelementptr inbounds nuw %struct.EftPGlowKind, ptr addrspace(271) %169, i32 %172, !dbg !1119
    #dbg_value(ptr addrspace(271) %173, !923, !DIExpression(), !939)
  %174 = load float, ptr addrspace(271) %173, align 4, !dbg !1120
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 4, !dbg !1121
  %176 = load float, ptr addrspace(271) %175, align 4, !dbg !1121
  %177 = tail call i32 @Port_Rand() #9, !dbg !1122
  %178 = sitofp i32 %177 to float, !dbg !1123
  %179 = fdiv float %178, 0x41DFFFFFE0000000, !dbg !1124
  %180 = fmul float %176, %179, !dbg !1125
  %181 = fadd float %174, %180, !dbg !1126
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 60, !dbg !1127
  store float %181, ptr addrspace(271) %182, align 4, !dbg !1128
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 8, !dbg !1129
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !1130
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 12, !dbg !1131
  %186 = load float, ptr addrspace(271) %185, align 4, !dbg !1131
  %187 = tail call i32 @Port_Rand() #9, !dbg !1132
  %188 = sitofp i32 %187 to float, !dbg !1133
  %189 = fdiv float %188, 0x41DFFFFFE0000000, !dbg !1134
  %190 = fmul float %186, %189, !dbg !1135
  %191 = fadd float %184, %190, !dbg !1136
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 52, !dbg !1137
  store float %191, ptr addrspace(271) %192, align 4, !dbg !1138
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 16, !dbg !1139
  %194 = load float, ptr addrspace(271) %193, align 4, !dbg !1140
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 20, !dbg !1141
  %196 = load float, ptr addrspace(271) %195, align 4, !dbg !1141
  %197 = tail call i32 @Port_Rand() #9, !dbg !1142
  %198 = sitofp i32 %197 to float, !dbg !1143
  %199 = fdiv float %198, 0x41DFFFFFE0000000, !dbg !1144
  %200 = fmul float %196, %199, !dbg !1145
  %201 = fadd float %194, %200, !dbg !1146
  %202 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1147
  %203 = load float, ptr %202, align 8, !dbg !1147
  %204 = fmul float %203, %201, !dbg !1148
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 24, !dbg !1149
  store float %204, ptr addrspace(271) %205, align 8, !dbg !1150
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 24, !dbg !1151
  %207 = load float, ptr addrspace(271) %206, align 4, !dbg !1152
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 28, !dbg !1153
  %209 = load float, ptr addrspace(271) %208, align 4, !dbg !1153
  %210 = tail call i32 @Port_Rand() #9, !dbg !1154
  %211 = sitofp i32 %210 to float, !dbg !1155
  %212 = fdiv float %211, 0x41DFFFFFE0000000, !dbg !1156
  %213 = fmul float %209, %212, !dbg !1157
  %214 = fadd float %207, %213, !dbg !1158
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 36, !dbg !1159
  store float %214, ptr addrspace(271) %215, align 4, !dbg !1160
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 32, !dbg !1161
  %217 = load float, ptr addrspace(271) %216, align 4, !dbg !1162
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 36, !dbg !1163
  %219 = load float, ptr addrspace(271) %218, align 4, !dbg !1163
  %220 = tail call i32 @Port_Rand() #9, !dbg !1164
  %221 = sitofp i32 %220 to float, !dbg !1165
  %222 = fdiv float %221, 0x41DFFFFFE0000000, !dbg !1166
  %223 = fmul float %219, %222, !dbg !1167
  %224 = fadd float %217, %223, !dbg !1168
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 40, !dbg !1169
  store float %224, ptr addrspace(271) %225, align 8, !dbg !1170
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 40, !dbg !1171
  %227 = load float, ptr addrspace(271) %226, align 4, !dbg !1172
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 44, !dbg !1173
  %229 = load float, ptr addrspace(271) %228, align 4, !dbg !1173
  %230 = tail call i32 @Port_Rand() #9, !dbg !1174
  %231 = sitofp i32 %230 to float, !dbg !1175
  %232 = fdiv float %231, 0x41DFFFFFE0000000, !dbg !1176
  %233 = fmul float %229, %232, !dbg !1177
  %234 = fadd float %227, %233, !dbg !1178
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 112, !dbg !1179
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 124, !dbg !1180
  store float %234, ptr addrspace(271) %236, align 4, !dbg !1181
  %237 = load float, ptr %3, align 16, !dbg !1182
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 48, !dbg !1183
  %239 = load float, ptr addrspace(271) %238, align 4, !dbg !1184
  %240 = fmul float %237, %239, !dbg !1185
  store float %240, ptr addrspace(271) %235, align 16, !dbg !1186
  %241 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1187
  %242 = load float, ptr %241, align 4, !dbg !1187
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 52, !dbg !1188
  %244 = load float, ptr addrspace(271) %243, align 4, !dbg !1188
  %245 = fmul float %242, %244, !dbg !1189
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 116, !dbg !1190
  store float %245, ptr addrspace(271) %246, align 4, !dbg !1191
  %247 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1192
  %248 = load float, ptr %247, align 8, !dbg !1192
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 56, !dbg !1193
  %250 = load float, ptr addrspace(271) %249, align 4, !dbg !1193
  %251 = fmul float %248, %250, !dbg !1194
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 120, !dbg !1195
  store float %251, ptr addrspace(271) %252, align 8, !dbg !1196
  %253 = load i32, ptr addrspace(271) %35, align 16, !dbg !1197
  %254 = and i32 %253, 2, !dbg !1198
  %255 = icmp eq i32 %254, 0, !dbg !1199
  %256 = and i32 %253, 32, !dbg !1200
  %257 = icmp eq i32 %256, 0, !dbg !1200
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 12, !dbg !1200
  br i1 %255, label %294, label %259, !dbg !1201

259:                                              ; preds = %161
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 80, !dbg !1202
  %261 = addrspacecast ptr addrspace(271) %260 to ptr, !dbg !1202
  br i1 %257, label %267, label %262, !dbg !1205

262:                                              ; preds = %259
    #dbg_value(float 1.000000e+00, !915, !DIExpression(), !939)
  store i8 1, ptr addrspace(271) %258, align 4, !dbg !1206
  %263 = getelementptr inbounds nuw i8, ptr %0, i64 608, !dbg !1208
  %264 = sext i32 %45 to i64, !dbg !1209
  %265 = getelementptr inbounds %union.EftPVec, ptr %263, i64 %264, !dbg !1209
  tail call void @Vec3_Scale(ptr noundef %261, ptr noundef nonnull %265, float noundef 1.000000e+00) #9, !dbg !1210
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 92, !dbg !1211
  store float 0.000000e+00, ptr addrspace(271) %266, align 4, !dbg !1212
    #dbg_value(float poison, !926, !DIExpression(), !939)
  br label %271, !dbg !1213

267:                                              ; preds = %259
  store i8 0, ptr addrspace(271) %258, align 4, !dbg !1214
  %268 = getelementptr inbounds nuw i8, ptr %0, i64 400, !dbg !1216
  tail call void @Vec4_Copy(ptr noundef %261, ptr noundef nonnull %268) #9, !dbg !1217
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 92, !dbg !1218
  store float 0.000000e+00, ptr addrspace(271) %269, align 4, !dbg !1219
    #dbg_value(float 1.000000e+00, !915, !DIExpression(), !939)
  %270 = getelementptr inbounds nuw i8, ptr %0, i64 416, !dbg !1220
    #dbg_value(float poison, !926, !DIExpression(), !939)
  br label %271

271:                                              ; preds = %267, %262
  %272 = phi ptr [ %270, %267 ], [ %265, %262 ]
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %272, ptr noundef %261) #9, !dbg !1202
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 96, !dbg !1202
  %274 = addrspacecast ptr addrspace(271) %273 to ptr, !dbg !1202
  %275 = load float, ptr addrspace(271) %104, align 4, !dbg !1202
  %276 = fdiv float 1.000000e+00, %275, !dbg !1202
  call void @Vec3_Scale(ptr noundef %274, ptr noundef nonnull %7, float noundef %276) #9, !dbg !1202
  %277 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1202
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 424, !dbg !1202
  %279 = load float, ptr addrspace(271) %278, align 8, !dbg !1202
  %280 = fdiv float 1.000000e+00, %279, !dbg !1202
  %281 = fmul float %167, %280, !dbg !1202
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 108, !dbg !1202
  store float %281, ptr addrspace(271) %282, align 4, !dbg !1202
  %283 = load float, ptr addrspace(271) %252, align 8, !dbg !1221
  %284 = call i32 @Port_Rand() #9, !dbg !1222
  %285 = sitofp i32 %284 to float, !dbg !1223
  %286 = fdiv float %285, 0x41DFFFFFE0000000, !dbg !1224
  %287 = fmul float %286, 1.500000e+00, !dbg !1225
  %288 = fadd float %287, 1.000000e+00, !dbg !1226
  %289 = fmul float %283, %288, !dbg !1227
  store float %289, ptr addrspace(271) %252, align 8, !dbg !1228
  %290 = sdiv i32 %41, 2, !dbg !1229
  %291 = call i32 @Port_Rand() #9, !dbg !1230
  %292 = srem i32 %291, 2, !dbg !1231
  %293 = add nsw i32 %292, %290, !dbg !1232
  br label %391, !dbg !1233

294:                                              ; preds = %161
  br i1 %257, label %335, label %295, !dbg !1234

295:                                              ; preds = %294
  store i8 1, ptr addrspace(271) %258, align 4, !dbg !1235
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 80, !dbg !1236
  %297 = addrspacecast ptr addrspace(271) %296 to ptr, !dbg !1237
  %298 = getelementptr inbounds nuw i8, ptr %0, i64 608, !dbg !1238
  %299 = sext i32 %45 to i64, !dbg !1239
  %300 = getelementptr inbounds %union.EftPVec, ptr %298, i64 %299, !dbg !1239
  tail call void @Vec4_Copy(ptr noundef %297, ptr noundef nonnull %300) #9, !dbg !1240
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 92, !dbg !1241
  store float 0.000000e+00, ptr addrspace(271) %301, align 4, !dbg !1242
    #dbg_value(float 0.000000e+00, !927, !DIExpression(), !1243)
  %302 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1244
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 424, !dbg !1245
  %304 = load float, ptr addrspace(271) %303, align 8, !dbg !1245
  %305 = fdiv float 1.000000e+00, %304, !dbg !1246
    #dbg_value(float %305, !926, !DIExpression(), !939)
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 96, !dbg !1247
  %307 = addrspacecast ptr addrspace(271) %306 to ptr, !dbg !1248
  %308 = fmul float %167, %305, !dbg !1249
  tail call void @Vec4_Set(ptr noundef %307, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %308) #9, !dbg !1250
  %309 = load i32, ptr %56, align 4, !dbg !1251
  %310 = add nsw i32 %309, -3, !dbg !1253
  %311 = icmp ult i32 %310, 2, !dbg !1254
  %312 = load float, ptr addrspace(271) %192, align 4, !dbg !1255
  br i1 %311, label %313, label %327, !dbg !1256

313:                                              ; preds = %295
  %314 = fmul float %312, 0x3FD3333320000000, !dbg !1257
  %315 = load i8, ptr addrspace(271) %109, align 1, !dbg !1259
  switch i8 %315, label %320 [
    i8 0, label %316
    i8 1, label %318
  ], !dbg !1261

316:                                              ; preds = %313
  %317 = fmul float %314, 5.000000e-01, !dbg !1262
  br label %327, !dbg !1264

318:                                              ; preds = %313
  %319 = fmul float %314, 0x3FE4CCCCC0000000, !dbg !1265
  br label %327, !dbg !1268

320:                                              ; preds = %313
  %321 = add i8 %315, -3, !dbg !1269
  %322 = icmp ult i8 %321, 2, !dbg !1271
  br i1 %322, label %323, label %327, !dbg !1272

323:                                              ; preds = %320
  %324 = load float, ptr addrspace(271) %252, align 8, !dbg !1273
  %325 = fmul float %324, 0x3FE4CCCCC0000000, !dbg !1275
  store float %325, ptr addrspace(271) %252, align 8, !dbg !1276
  %326 = fmul float %314, 5.000000e-01, !dbg !1277
  br label %327, !dbg !1278

327:                                              ; preds = %316, %320, %323, %318, %295
  %328 = phi float [ %317, %316 ], [ %314, %320 ], [ %326, %323 ], [ %319, %318 ], [ %312, %295 ], !dbg !1255
  %329 = fadd float %328, 0x3FB9999980000000, !dbg !1279
  store float %329, ptr addrspace(271) %192, align 4, !dbg !1280
  %330 = load float, ptr addrspace(271) %205, align 8, !dbg !1281
  %331 = fmul float %330, 0x3FF4CCCCC0000000, !dbg !1282
  store float %331, ptr addrspace(271) %205, align 8, !dbg !1283
  %332 = tail call i32 @Port_Rand() #9, !dbg !1284
  %333 = srem i32 %332, 3, !dbg !1285
  %334 = add nsw i32 %333, %41, !dbg !1286
  br label %391, !dbg !1287

335:                                              ; preds = %294
  store i8 0, ptr addrspace(271) %258, align 4, !dbg !1288
    #dbg_value(float 1.000000e+00, !915, !DIExpression(), !939)
  %336 = tail call i32 @Port_Rand() #9, !dbg !1289
  %337 = sitofp i32 %336 to float, !dbg !1290
  %338 = fdiv float %337, 0x41DFFFFFE0000000, !dbg !1291
  %339 = fmul float %338, 0x3FC9999980000000, !dbg !1292
  %340 = fadd float %339, 1.000000e+00, !dbg !1293
    #dbg_value(float %340, !932, !DIExpression(), !1294)
  %341 = getelementptr inbounds nuw i8, ptr %0, i64 400, !dbg !1295
    #dbg_value(ptr %341, !935, !DIExpression(), !1294)
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 80, !dbg !1296
    #dbg_value(ptr addrspace(271) %342, !936, !DIExpression(), !1294)
  %343 = addrspacecast ptr addrspace(271) %342 to ptr, !dbg !1297
  tail call void @Vec3_Scale(ptr noundef %343, ptr noundef nonnull %341, float noundef %340) #9, !dbg !1298
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 92, !dbg !1299
  store float 0.000000e+00, ptr addrspace(271) %344, align 4, !dbg !1300
  %345 = load float, ptr addrspace(271) %104, align 4, !dbg !1301
  %346 = fdiv float 1.000000e+00, %345, !dbg !1302
    #dbg_value(float %346, !926, !DIExpression(), !939)
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 96, !dbg !1303
  %348 = addrspacecast ptr addrspace(271) %347 to ptr, !dbg !1304
  %349 = getelementptr inbounds nuw i8, ptr %0, i64 416, !dbg !1305
  tail call void @Vec3_Sub(ptr noundef %348, ptr noundef nonnull %349, ptr noundef %343) #9, !dbg !1306
  tail call void @Vec3_Scale(ptr noundef %348, ptr noundef %348, float noundef %346) #9, !dbg !1307
  %350 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1308
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 424, !dbg !1309
  %352 = load float, ptr addrspace(271) %351, align 8, !dbg !1309
  %353 = fdiv float 1.000000e+00, %352, !dbg !1310
    #dbg_value(float %353, !926, !DIExpression(), !939)
  %354 = fmul float %167, %353, !dbg !1311
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 108, !dbg !1312
  store float %354, ptr addrspace(271) %355, align 4, !dbg !1313
  %356 = load i32, ptr %56, align 4, !dbg !1314
  %357 = add nsw i32 %356, -3, !dbg !1316
  %358 = icmp ult i32 %357, 2, !dbg !1317
  br i1 %358, label %359, label %376, !dbg !1318

359:                                              ; preds = %335
  %360 = load float, ptr addrspace(271) %182, align 4, !dbg !1319
  %361 = fmul float %360, 0x3FFB333320000000, !dbg !1321
  store float %361, ptr addrspace(271) %182, align 4, !dbg !1322
  %362 = load float, ptr addrspace(271) %192, align 4, !dbg !1323
  %363 = fmul float %362, 0x3FECCCCCC0000000, !dbg !1324
  %364 = load i8, ptr addrspace(271) %109, align 1, !dbg !1325
  switch i8 %364, label %369 [
    i8 0, label %365
    i8 1, label %367
  ], !dbg !1327

365:                                              ; preds = %359
  %366 = fmul float %363, 5.000000e-01, !dbg !1328
  br label %383, !dbg !1330

367:                                              ; preds = %359
  %368 = fmul float %363, 0x3FE4CCCCC0000000, !dbg !1331
  br label %383, !dbg !1334

369:                                              ; preds = %359
  %370 = add i8 %364, -3, !dbg !1335
  %371 = icmp ult i8 %370, 2, !dbg !1337
  br i1 %371, label %372, label %383, !dbg !1338

372:                                              ; preds = %369
  %373 = load float, ptr addrspace(271) %252, align 8, !dbg !1339
  %374 = fmul float %373, 0x3FE4CCCCC0000000, !dbg !1341
  store float %374, ptr addrspace(271) %252, align 8, !dbg !1342
  %375 = fmul float %363, 5.000000e-01, !dbg !1343
  br label %383, !dbg !1344

376:                                              ; preds = %335
  %377 = load i8, ptr addrspace(271) %109, align 1, !dbg !1345
  %378 = add i8 %377, -3, !dbg !1347
  %379 = icmp ult i8 %378, 2, !dbg !1348
  %380 = load float, ptr addrspace(271) %192, align 4, !dbg !1349
  %381 = fmul float %380, 0x3FE6666660000000
  %382 = select i1 %379, float %381, float %380, !dbg !1350
  br label %383, !dbg !1350

383:                                              ; preds = %376, %365, %369, %372, %367
  %384 = phi float [ %382, %376 ], [ %368, %367 ], [ %366, %365 ], [ %363, %369 ], [ %375, %372 ], !dbg !1349
  %385 = fmul float %384, 0x3FEB333320000000, !dbg !1351
  store float %385, ptr addrspace(271) %192, align 4, !dbg !1352
  %386 = load float, ptr addrspace(271) %205, align 8, !dbg !1353
  %387 = fmul float %386, 0x3FF9999980000000, !dbg !1354
  store float %387, ptr addrspace(271) %205, align 8, !dbg !1355
  %388 = tail call i32 @Port_Rand() #9, !dbg !1356
  %389 = srem i32 %388, 4, !dbg !1357
  %390 = add nsw i32 %389, %41, !dbg !1358
  br label %391

391:                                              ; preds = %327, %383, %271
  %392 = phi i32 [ %334, %327 ], [ %390, %383 ], [ %293, %271 ]
  %393 = trunc i32 %392 to i8, !dbg !1200
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 14, !dbg !1200
  store i8 %393, ptr addrspace(271) %394, align 2, !dbg !1200
  %395 = icmp ugt i8 %393, 19, !dbg !1359
  br i1 %395, label %396, label %398, !dbg !1361

396:                                              ; preds = %391
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 14, !dbg !1362
  store i8 19, ptr addrspace(271) %397, align 2, !dbg !1363
  br label %398, !dbg !1365

398:                                              ; preds = %396, %391
  %399 = phi i32 [ 19, %396 ], [ %392, %391 ], !dbg !1366
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 144, !dbg !1367
  %401 = addrspacecast ptr addrspace(271) %400 to ptr, !dbg !1368
  %402 = and i32 %399, 255, !dbg !1369
  %403 = load float, ptr addrspace(271) %182, align 4, !dbg !1370
    #dbg_value(ptr %401, !344, !DIExpression(), !1371)
    #dbg_value(i32 %1, !345, !DIExpression(), !1371)
    #dbg_value(i32 %402, !346, !DIExpression(), !1371)
    #dbg_value(float %403, !347, !DIExpression(), !1371)
  %404 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !1373
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %404, i32 352, !dbg !1374
  %406 = getelementptr inbounds nuw %union.EftPVec, ptr addrspace(271) %405, i32 %402, !dbg !1373
  %407 = addrspacecast ptr addrspace(271) %406 to ptr, !dbg !1375
  call void @Vec4_Copy(ptr noundef %401, ptr noundef %407) #9, !dbg !1376
  %408 = getelementptr inbounds nuw i8, ptr %401, i64 4, !dbg !1377
  %409 = load float, ptr %408, align 4, !dbg !1378
  %410 = fmul float %403, %409, !dbg !1379
  store float %410, ptr %408, align 4, !dbg !1380
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !1381
  store i8 0, ptr addrspace(271) %411, align 8, !dbg !1382
  %412 = call i32 @Port_Rand() #9, !dbg !1383
  %413 = srem i32 %412, 2, !dbg !1384
  %414 = trunc nsw i32 %413 to i8, !dbg !1385
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 9, !dbg !1386
  store i8 %414, ptr addrspace(271) %415, align 1, !dbg !1387
  %416 = call i32 @Port_Rand() #9, !dbg !1388
  %417 = srem i32 %416, 2, !dbg !1389
  %418 = trunc nsw i32 %417 to i8, !dbg !1390
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 10, !dbg !1391
  store i8 %418, ptr addrspace(271) %419, align 2, !dbg !1392
  %420 = call i32 @Port_Rand() #9, !dbg !1393
  %421 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !1394
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %421, i32 4, !dbg !1395
  %423 = load float, ptr addrspace(271) %422, align 4, !dbg !1395
  %424 = fptosi float %423 to i32, !dbg !1396
  %425 = srem i32 %420, %424, !dbg !1397
  %426 = trunc i32 %425 to i8, !dbg !1398
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 11, !dbg !1399
  store i8 %426, ptr addrspace(271) %427, align 1, !dbg !1400
  br label %428, !dbg !1401

428:                                              ; preds = %33, %398
  %429 = phi ptr [ %34, %398 ], [ null, %33 ], !dbg !939
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !1402
  ret ptr %429, !dbg !1403
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_PairPart(ptr noundef readonly captures(none) %0, ptr noundef initializes((9, 10), (14, 15), (16, 24)) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1404 {
    #dbg_value(ptr %0, !1408, !DIExpression(), !1413)
    #dbg_value(ptr %1, !1409, !DIExpression(), !1413)
    #dbg_value(ptr %2, !1410, !DIExpression(), !1413)
  %4 = tail call i32 @Port_Rand() #9, !dbg !1414
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1415
  %6 = load i32, ptr %5, align 4, !dbg !1415
  %7 = srem i32 %4, %6, !dbg !1416
    #dbg_value(i32 %7, !1411, !DIExpression(), !1413)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 9, !dbg !1417
  %9 = load i8, ptr %8, align 1, !dbg !1418
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 9, !dbg !1419
  store i8 %9, ptr %10, align 1, !dbg !1420
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 14, !dbg !1421
  %12 = load i8, ptr %11, align 2, !dbg !1422
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 14, !dbg !1423
  store i8 %12, ptr %13, align 2, !dbg !1424
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1425
  %15 = load float, ptr %14, align 16, !dbg !1425
  %16 = fmul float %15, 1.500000e+00, !dbg !1426
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1427
  store float %16, ptr %17, align 16, !dbg !1428
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1429
  %19 = load float, ptr %18, align 4, !dbg !1429
  %20 = fmul float %19, 1.500000e+00, !dbg !1430
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1431
  store float %20, ptr %21, align 4, !dbg !1432
  %22 = tail call float @EftGlow_CalcWidth(ptr noundef %1, i32 noundef 1) #10, !dbg !1433
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1434
  %24 = load float, ptr %23, align 4, !dbg !1434
  %25 = fsub float %22, %24, !dbg !1435
  %26 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !1436
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !1437
  %28 = fmul float %16, %27, !dbg !1438
  %29 = fdiv float %25, %28, !dbg !1439
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !1440
  store float %29, ptr %30, align 4, !dbg !1441
  %31 = tail call float @EftGlow_CalcLength(ptr noundef %1, i32 noundef 1) #10, !dbg !1442
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1443
  %33 = load float, ptr %32, align 16, !dbg !1443
  %34 = fsub float %31, %33, !dbg !1444
  %35 = load float, ptr addrspace(271) %26, align 4, !dbg !1445
  %36 = fmul float %16, %35, !dbg !1446
  %37 = fdiv float %34, %36, !dbg !1447
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1448
  store float %37, ptr %38, align 16, !dbg !1449
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !1450
  %40 = load float, ptr %39, align 4, !dbg !1451
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1452
  store float %40, ptr %41, align 4, !dbg !1453
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !1454
  %43 = load float, ptr %42, align 4, !dbg !1455
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1456
  store float %43, ptr %44, align 4, !dbg !1457
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !1458
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 144, !dbg !1459
  tail call void @Vec4_Copy(ptr noundef nonnull %45, ptr noundef nonnull %46) #9, !dbg !1460
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !1461
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !1462
  tail call void @Vec4_Copy(ptr noundef nonnull %47, ptr noundef nonnull %48) #9, !dbg !1463
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1464
  %50 = load float, ptr %49, align 8, !dbg !1464
  %51 = fmul float %50, 4.000000e+00, !dbg !1465
    #dbg_value(float %51, !1412, !DIExpression(), !1413)
  %52 = load float, ptr %45, align 16, !dbg !1466
  %53 = fmul float %52, %51, !dbg !1467
  %54 = load float, ptr %47, align 16, !dbg !1468
  %55 = fsub float %54, %53, !dbg !1469
  store float %55, ptr %47, align 16, !dbg !1470
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !1471
  %57 = load float, ptr %56, align 4, !dbg !1471
  %58 = fmul float %51, %57, !dbg !1472
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !1473
  %60 = load float, ptr %59, align 4, !dbg !1474
  %61 = fsub float %60, %58, !dbg !1475
  store float %61, ptr %59, align 4, !dbg !1476
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !1477
  %63 = load float, ptr %62, align 8, !dbg !1477
  %64 = fmul float %51, %63, !dbg !1478
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !1479
  %66 = load float, ptr %65, align 8, !dbg !1480
  %67 = fsub float %66, %64, !dbg !1481
  store float %67, ptr %65, align 8, !dbg !1482
  %68 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1483
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 608, !dbg !1483
  %70 = getelementptr inbounds %struct.EftPVecU, ptr addrspace(271) %69, i32 %7, !dbg !1484
  %71 = load float, ptr addrspace(271) %70, align 4, !dbg !1485
  %72 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !1486
  %73 = load float, ptr %72, align 16, !dbg !1487
  %74 = fsub float %71, %73, !dbg !1488
  %75 = load float, ptr %21, align 4, !dbg !1489
  %76 = fdiv float %74, %75, !dbg !1490
  %77 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !1491
  store float %76, ptr %77, align 16, !dbg !1492
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 4, !dbg !1493
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !1493
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !1494
  %81 = load float, ptr %80, align 4, !dbg !1494
  %82 = fsub float %79, %81, !dbg !1495
  %83 = fdiv float %82, %75, !dbg !1496
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !1497
  store float %83, ptr %84, align 4, !dbg !1498
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 8, !dbg !1499
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !1499
  %87 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !1500
  %88 = load float, ptr %87, align 8, !dbg !1500
  %89 = fsub float %86, %88, !dbg !1501
  %90 = fdiv float %89, %75, !dbg !1502
  %91 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !1503
  store float %90, ptr %91, align 8, !dbg !1504
  ret void, !dbg !1505
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_SpawnNext(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1506 {
  %3 = alloca %union.EftPVec, align 16, !DIAssignID !1525
    #dbg_assign(i1 poison, !1512, !DIExpression(), !1525, ptr %3, !DIExpression(), !1526)
  %4 = alloca %union.EftPVec, align 16, !DIAssignID !1527
    #dbg_assign(i1 poison, !1513, !DIExpression(), !1527, ptr %4, !DIExpression(), !1526)
    #dbg_value(ptr %0, !1510, !DIExpression(), !1526)
    #dbg_value(i32 %1, !1511, !DIExpression(), !1526)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1528
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1529
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1530
  %6 = load i32, ptr %5, align 8, !dbg !1531
    #dbg_value(i32 %6, !1514, !DIExpression(), !1526)
    #dbg_value(i32 3, !1523, !DIExpression(), !1526)
    #dbg_value(i32 4, !1524, !DIExpression(), !1526)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1532
  %8 = load i32, ptr %7, align 4, !dbg !1532
  %9 = sitofp i32 %6 to float, !dbg !1534
  %10 = tail call i32 @Port_Rand() #9, !dbg !1534
  %11 = sitofp i32 %10 to float, !dbg !1534
  %12 = fdiv float %11, 0x41DFFFFFE0000000, !dbg !1534
  switch i32 %8, label %45 [
    i32 3, label %13
    i32 4, label %21
    i32 6, label %29
    i32 8, label %29
    i32 7, label %37
    i32 9, label %37
  ], !dbg !1535

13:                                               ; preds = %2
    #dbg_value(float -2.500000e+01, !1516, !DIExpression(), !1526)
  %14 = fmul float %9, 2.500000e+01, !dbg !1536
  %15 = fsub float -4.000000e+01, %14, !dbg !1538
  %16 = fmul float %12, 2.500000e+01, !dbg !1539
  %17 = fsub float %15, %16, !dbg !1540
    #dbg_value(float %17, !1515, !DIExpression(), !1526)
  %18 = fcmp ugt float %17, -1.800000e+02, !dbg !1541
  br i1 %18, label %56, label %19, !dbg !1543

19:                                               ; preds = %13
  %20 = fadd float %17, 3.600000e+02, !dbg !1544
    #dbg_value(float %20, !1515, !DIExpression(), !1526)
  br label %56, !dbg !1546

21:                                               ; preds = %2
    #dbg_value(float 2.500000e+01, !1516, !DIExpression(), !1526)
  %22 = fmul float %9, 2.500000e+01, !dbg !1547
  %23 = fadd float %22, 4.000000e+01, !dbg !1550
  %24 = fmul float %12, 2.500000e+01, !dbg !1551
  %25 = fadd float %23, %24, !dbg !1552
    #dbg_value(float %25, !1515, !DIExpression(), !1526)
  %26 = fcmp ult float %25, 1.800000e+02, !dbg !1553
  br i1 %26, label %56, label %27, !dbg !1555

27:                                               ; preds = %21
  %28 = fadd float %25, -3.600000e+02, !dbg !1556
    #dbg_value(float %28, !1515, !DIExpression(), !1526)
  br label %56, !dbg !1558

29:                                               ; preds = %2, %2
    #dbg_value(float -3.500000e+01, !1516, !DIExpression(), !1526)
  %30 = fmul float %9, 3.500000e+01, !dbg !1559
  %31 = fsub float -2.000000e+01, %30, !dbg !1562
  %32 = fmul float %12, 3.500000e+01, !dbg !1563
  %33 = fsub float %31, %32, !dbg !1564
    #dbg_value(float %33, !1515, !DIExpression(), !1526)
  %34 = fcmp ugt float %33, -1.800000e+02, !dbg !1565
  br i1 %34, label %56, label %35, !dbg !1567

35:                                               ; preds = %29
  %36 = fadd float %33, 3.600000e+02, !dbg !1568
    #dbg_value(float %36, !1515, !DIExpression(), !1526)
  br label %56, !dbg !1570

37:                                               ; preds = %2, %2
    #dbg_value(float 3.500000e+01, !1516, !DIExpression(), !1526)
  %38 = fmul float %9, 3.500000e+01, !dbg !1571
  %39 = fadd float %38, 2.000000e+01, !dbg !1574
  %40 = fmul float %12, 3.500000e+01, !dbg !1575
  %41 = fadd float %39, %40, !dbg !1576
    #dbg_value(float %41, !1515, !DIExpression(), !1526)
  %42 = fcmp ult float %41, 1.800000e+02, !dbg !1577
  br i1 %42, label %56, label %43, !dbg !1579

43:                                               ; preds = %37
  %44 = fadd float %41, -3.600000e+02, !dbg !1580
    #dbg_value(float %44, !1515, !DIExpression(), !1526)
  br label %56, !dbg !1582

45:                                               ; preds = %2
    #dbg_value(float 2.500000e+01, !1516, !DIExpression(), !1526)
  %46 = fmul float %9, 2.500000e+01, !dbg !1583
  %47 = fadd float %46, -2.500000e+01, !dbg !1585
  %48 = fmul float %12, 2.500000e+01, !dbg !1586
  %49 = fadd float %47, %48, !dbg !1587
    #dbg_value(float %49, !1515, !DIExpression(), !1526)
  %50 = icmp sgt i32 %6, 1, !dbg !1588
  %51 = fadd float %49, 1.300000e+02
  %52 = select i1 %50, float %51, float %49, !dbg !1590
    #dbg_value(float %52, !1515, !DIExpression(), !1526)
  %53 = fcmp ult float %52, 1.800000e+02, !dbg !1591
  br i1 %53, label %56, label %54, !dbg !1593

54:                                               ; preds = %45
  %55 = fadd float %52, -3.600000e+02, !dbg !1594
    #dbg_value(float %55, !1515, !DIExpression(), !1526)
  br label %56, !dbg !1596

56:                                               ; preds = %27, %21, %43, %37, %54, %45, %29, %35, %13, %19
  %57 = phi float [ %20, %19 ], [ %17, %13 ], [ %28, %27 ], [ %25, %21 ], [ %36, %35 ], [ %33, %29 ], [ %44, %43 ], [ %41, %37 ], [ %55, %54 ], [ %52, %45 ], !dbg !1534
    #dbg_value(float %57, !1515, !DIExpression(), !1526)
  call void @Vec3_Set(ptr noundef nonnull %4, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #9, !dbg !1597
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #9, !dbg !1598
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !1599
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1600
  %60 = load float, ptr %59, align 8, !dbg !1600
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef nonnull %58, float noundef %60) #9, !dbg !1601
  %61 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1602
  store float 1.000000e+00, ptr %61, align 4, !dbg !1603, !DIAssignID !1604
    #dbg_assign(float 1.000000e+00, !1512, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1604, ptr %61, !DIExpression(), !1526)
  %62 = load i32, ptr %7, align 4, !dbg !1605
  %63 = shl nuw i32 1, %62, !dbg !1606
    #dbg_value(i32 %63, !1521, !DIExpression(), !1526)
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1607
  %65 = load i32, ptr %64, align 4, !dbg !1607
  %66 = and i32 %65, %63, !dbg !1609
  %67 = icmp ne i32 %66, 0, !dbg !1610
  %68 = or i32 %65, %63, !dbg !1611
  %69 = xor i32 %63, -1, !dbg !1611
  %70 = and i32 %65, %69, !dbg !1611
  %71 = select i1 %67, i32 %70, i32 %68, !dbg !1611
  store i32 %71, ptr %64, align 4, !dbg !1612
    #dbg_value(i1 %67, !1519, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1526)
    #dbg_value(i32 0, !1522, !DIExpression(), !1526)
  %72 = load i32, ptr %0, align 16, !dbg !1613
  %73 = and i32 %72, 2, !dbg !1615
  %74 = icmp eq i32 %73, 0, !dbg !1616
  %75 = select i1 %74, i1 %67, i1 false, !dbg !1617
  %76 = zext i1 %75 to i32, !dbg !1617
    #dbg_value(i32 %76, !1522, !DIExpression(), !1526)
  %77 = call ptr @EftGlow_SpawnPart(ptr noundef nonnull %0, i32 noundef %1, float noundef %57, ptr noundef nonnull %3, i32 noundef %76, i32 noundef 0) #10, !dbg !1618
  %78 = addrspacecast ptr %77 to ptr addrspace(271), !dbg !1619
    #dbg_value(ptr addrspace(271) %78, !1517, !DIExpression(), !1526)
  %79 = icmp eq ptr addrspace(271) %78, null, !dbg !1620
  br i1 %79, label %154, label %80, !dbg !1622

80:                                               ; preds = %56
    #dbg_value(i32 0, !1520, !DIExpression(), !1526)
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1623
  %82 = load i32, ptr %81, align 16, !dbg !1623
  %83 = icmp slt i32 %82, 65, !dbg !1625
  br i1 %83, label %84, label %112, !dbg !1626

84:                                               ; preds = %80
  %85 = load i32, ptr %0, align 16, !dbg !1627
  %86 = and i32 %85, 2, !dbg !1630
  %87 = icmp eq i32 %86, 0, !dbg !1631
  br i1 %87, label %88, label %102, !dbg !1632

88:                                               ; preds = %84
  %89 = and i32 %85, 8, !dbg !1633
  %90 = icmp eq i32 %89, 0, !dbg !1635
  br i1 %90, label %91, label %98, !dbg !1636

91:                                               ; preds = %88
  %92 = load i32, ptr %5, align 8, !dbg !1637
  %93 = icmp slt i32 %92, 3, !dbg !1640
  br i1 %93, label %94, label %102, !dbg !1641

94:                                               ; preds = %91
  %95 = call i32 @Port_Rand() #9, !dbg !1642
  %96 = and i32 %95, 1, !dbg !1645
  %97 = icmp eq i32 %96, 0, !dbg !1646
    #dbg_value(i32 poison, !1520, !DIExpression(), !1526)
  br i1 %97, label %102, label %112, !dbg !1647

98:                                               ; preds = %88
  %99 = call i32 @Port_Rand() #9, !dbg !1649
  %100 = srem i32 %99, 5, !dbg !1651
  %101 = icmp eq i32 %100, 0, !dbg !1652
    #dbg_value(i32 poison, !1520, !DIExpression(), !1526)
  br i1 %101, label %102, label %112, !dbg !1653

102:                                              ; preds = %94, %84, %91, %98
  %103 = call ptr @EftGlow_SpawnPart(ptr noundef nonnull %0, i32 noundef %1, float noundef %57, ptr noundef nonnull %3, i32 noundef 0, i32 noundef 1) #10, !dbg !1654
  %104 = addrspacecast ptr %103 to ptr addrspace(271), !dbg !1656
    #dbg_value(ptr addrspace(271) %104, !1518, !DIExpression(), !1526)
  %105 = icmp eq ptr addrspace(271) %104, null, !dbg !1657
  br i1 %105, label %112, label %106, !dbg !1659

106:                                              ; preds = %102
  %107 = load i32, ptr %0, align 16, !dbg !1660
  %108 = or i32 %107, 8, !dbg !1662
  store i32 %108, ptr %0, align 16, !dbg !1663
  %109 = and i32 %107, 2, !dbg !1664
  %110 = icmp eq i32 %109, 0, !dbg !1666
  br i1 %110, label %112, label %111, !dbg !1667

111:                                              ; preds = %106
  call void @EftGlow_PairPart(ptr noundef nonnull %0, ptr noundef %103, ptr noundef %77) #10, !dbg !1668
  br label %112, !dbg !1670

112:                                              ; preds = %94, %98, %106, %111, %102, %80
  %113 = load i32, ptr %5, align 8, !dbg !1671
  %114 = add nsw i32 %113, 1, !dbg !1672
  store i32 %114, ptr %5, align 8, !dbg !1673
  %115 = icmp sgt i32 %113, 2, !dbg !1674
  br i1 %115, label %116, label %154, !dbg !1676

116:                                              ; preds = %112
  store i32 0, ptr %5, align 8, !dbg !1677
  %117 = load i32, ptr %0, align 16, !dbg !1679
  %118 = and i32 %117, 2, !dbg !1681
  %119 = icmp eq i32 %118, 0, !dbg !1682
  br i1 %119, label %125, label %120, !dbg !1683

120:                                              ; preds = %116
  %121 = load i32, ptr %7, align 4, !dbg !1684
  %122 = add nsw i32 %121, -1, !dbg !1686
  %123 = icmp slt i32 %121, 1, !dbg !1687
  %124 = select i1 %123, i32 7, i32 %122, !dbg !1689
  store i32 %124, ptr %7, align 4, !dbg !1690
  br label %154, !dbg !1689

125:                                              ; preds = %116
  %126 = and i32 %117, -11, !dbg !1691
  store i32 %126, ptr %0, align 16, !dbg !1693
  %127 = load i32, ptr %7, align 4, !dbg !1694
  %128 = add nsw i32 %127, 1, !dbg !1695
  store i32 %128, ptr %7, align 4, !dbg !1696
  %129 = icmp sgt i32 %127, 8, !dbg !1697
  br i1 %129, label %130, label %154, !dbg !1699

130:                                              ; preds = %125
  store i32 0, ptr %7, align 4, !dbg !1700
  %131 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1702
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 432, !dbg !1703
  %133 = load float, ptr addrspace(271) %132, align 16, !dbg !1703
  %134 = call i32 @Port_Rand() #9, !dbg !1704
  %135 = sitofp i32 %134 to float, !dbg !1705
  %136 = fdiv float %135, 0x41DFFFFFE0000000, !dbg !1706
  %137 = call i32 @Port_Rand() #9, !dbg !1707
  %138 = sitofp i32 %137 to float, !dbg !1708
  %139 = fdiv float %138, 0x41DFFFFFE0000000, !dbg !1709
  %140 = fsub float %136, %139, !dbg !1710
  %141 = fmul float %133, %140, !dbg !1711
  store float %141, ptr %58, align 16, !dbg !1712
  %142 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1713
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 436, !dbg !1714
  %144 = load float, ptr addrspace(271) %143, align 4, !dbg !1714
  %145 = call i32 @Port_Rand() #9, !dbg !1715
  %146 = sitofp i32 %145 to float, !dbg !1716
  %147 = fdiv float %146, 0x41DFFFFFE0000000, !dbg !1717
  %148 = call i32 @Port_Rand() #9, !dbg !1718
  %149 = sitofp i32 %148 to float, !dbg !1719
  %150 = fdiv float %149, 0x41DFFFFFE0000000, !dbg !1720
  %151 = fsub float %147, %150, !dbg !1721
  %152 = fmul float %144, %151, !dbg !1722
  %153 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !1723
  store float %152, ptr %153, align 4, !dbg !1724
  br label %154, !dbg !1725

154:                                              ; preds = %120, %112, %125, %130, %56
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1726
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1726
  ret void, !dbg !1727
}

; Function Attrs: noimplicitfloat
declare !dbg !1728 dso_local void @Vec3_Set(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_Begin(ptr noundef initializes((0, 4), (12, 20), (24, 28), (64, 72), (76, 80)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1731 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !1741
    #dbg_assign(i1 poison, !1738, !DIExpression(), !1741, ptr %3, !DIExpression(), !1742)
    #dbg_value(ptr %0, !1736, !DIExpression(), !1742)
    #dbg_value(ptr %1, !1737, !DIExpression(), !1742)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1743
  store i32 1, ptr %0, align 16, !dbg !1744
  %4 = load i32, ptr %1, align 4, !dbg !1745
  %5 = tail call i32 @BtlCharApi_GetActionFxKind(i32 noundef %4) #9, !dbg !1746
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1747
  store i32 %5, ptr %6, align 4, !dbg !1748
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1749
  store i32 0, ptr %7, align 16, !dbg !1750
  %8 = load i32, ptr %1, align 4, !dbg !1751
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !1752
  store i32 %8, ptr %9, align 4, !dbg !1753
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1754
  store float 0x3FC8181800000000, ptr %10, align 16, !dbg !1755
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1756
  store float 0x3FC0101000000000, ptr %11, align 4, !dbg !1757
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1758
  store i32 0, ptr %12, align 8, !dbg !1759
    #dbg_value(i32 0, !1740, !DIExpression(), !1742)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 432
    #dbg_value(i32 0, !1740, !DIExpression(), !1742)
    #dbg_value(i64 0, !1740, !DIExpression(), !1742)
  %14 = load i32, ptr %1, align 4, !dbg !1760
  %15 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1168, !dbg !1764
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !1765
  tail call void @BtlCharApi_GetNodePos(i32 noundef %14, i32 noundef %17, ptr noundef nonnull %13) #9, !dbg !1766
    #dbg_value(i64 1, !1740, !DIExpression(), !1742)
  %18 = load i32, ptr %1, align 4, !dbg !1760
  %19 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 1192, !dbg !1763
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !1765
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !1767
  tail call void @BtlCharApi_GetNodePos(i32 noundef %18, i32 noundef %21, ptr noundef nonnull %22) #9, !dbg !1766
    #dbg_value(i64 2, !1740, !DIExpression(), !1742)
  %23 = load i32, ptr %1, align 4, !dbg !1760
  %24 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1216, !dbg !1763
  %26 = load i32, ptr addrspace(271) %25, align 8, !dbg !1765
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1767
  tail call void @BtlCharApi_GetNodePos(i32 noundef %23, i32 noundef %26, ptr noundef nonnull %27) #9, !dbg !1766
    #dbg_value(i64 3, !1740, !DIExpression(), !1742)
  %28 = load i32, ptr %1, align 4, !dbg !1760
  %29 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1240, !dbg !1763
  %31 = load i32, ptr addrspace(271) %30, align 8, !dbg !1765
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !1767
  tail call void @BtlCharApi_GetNodePos(i32 noundef %28, i32 noundef %31, ptr noundef nonnull %32) #9, !dbg !1766
    #dbg_value(i64 4, !1740, !DIExpression(), !1742)
  %33 = load i32, ptr %1, align 4, !dbg !1760
  %34 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 1264, !dbg !1763
  %36 = load i32, ptr addrspace(271) %35, align 8, !dbg !1765
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !1767
  tail call void @BtlCharApi_GetNodePos(i32 noundef %33, i32 noundef %36, ptr noundef nonnull %37) #9, !dbg !1766
    #dbg_value(i64 5, !1740, !DIExpression(), !1742)
  %38 = load i32, ptr %1, align 4, !dbg !1760
  %39 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 1288, !dbg !1763
  %41 = load i32, ptr addrspace(271) %40, align 8, !dbg !1765
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !1767
  tail call void @BtlCharApi_GetNodePos(i32 noundef %38, i32 noundef %41, ptr noundef nonnull %42) #9, !dbg !1766
    #dbg_value(i64 6, !1740, !DIExpression(), !1742)
  %43 = load i32, ptr %1, align 4, !dbg !1760
  %44 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1312, !dbg !1763
  %46 = load i32, ptr addrspace(271) %45, align 8, !dbg !1765
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !1767
  tail call void @BtlCharApi_GetNodePos(i32 noundef %43, i32 noundef %46, ptr noundef nonnull %47) #9, !dbg !1766
    #dbg_value(i64 7, !1740, !DIExpression(), !1742)
  %48 = load i32, ptr %1, align 4, !dbg !1760
  %49 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 1336, !dbg !1763
  %51 = load i32, ptr addrspace(271) %50, align 8, !dbg !1765
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 544, !dbg !1767
  tail call void @BtlCharApi_GetNodePos(i32 noundef %48, i32 noundef %51, ptr noundef nonnull %52) #9, !dbg !1766
    #dbg_value(i64 8, !1740, !DIExpression(), !1742)
  %53 = load i32, ptr %1, align 4, !dbg !1760
  %54 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1360, !dbg !1763
  %56 = load i32, ptr addrspace(271) %55, align 8, !dbg !1765
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 560, !dbg !1767
  tail call void @BtlCharApi_GetNodePos(i32 noundef %53, i32 noundef %56, ptr noundef nonnull %57) #9, !dbg !1766
    #dbg_value(i64 9, !1740, !DIExpression(), !1742)
  %58 = load i32, ptr %1, align 4, !dbg !1760
  %59 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1763
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 1384, !dbg !1763
  %61 = load i32, ptr addrspace(271) %60, align 8, !dbg !1765
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !1767
  tail call void @BtlCharApi_GetNodePos(i32 noundef %58, i32 noundef %61, ptr noundef nonnull %62) #9, !dbg !1766
    #dbg_value(i64 10, !1740, !DIExpression(), !1742)
  %63 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1768
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 432, !dbg !1769
  %65 = load float, ptr addrspace(271) %64, align 16, !dbg !1769
  %66 = tail call i32 @Port_Rand() #9, !dbg !1770
  %67 = sitofp i32 %66 to float, !dbg !1771
  %68 = fdiv float %67, 0x41DFFFFFE0000000, !dbg !1772
  %69 = tail call i32 @Port_Rand() #9, !dbg !1773
  %70 = sitofp i32 %69 to float, !dbg !1774
  %71 = fdiv float %70, 0x41DFFFFFE0000000, !dbg !1775
  %72 = fsub float %68, %71, !dbg !1776
  %73 = fmul float %65, %72, !dbg !1777
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !1778
  store float %73, ptr %74, align 16, !dbg !1779
  %75 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1780
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 436, !dbg !1781
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !1781
  %78 = tail call i32 @Port_Rand() #9, !dbg !1782
  %79 = sitofp i32 %78 to float, !dbg !1783
  %80 = fdiv float %79, 0x41DFFFFFE0000000, !dbg !1784
  %81 = tail call i32 @Port_Rand() #9, !dbg !1785
  %82 = sitofp i32 %81 to float, !dbg !1786
  %83 = fdiv float %82, 0x41DFFFFFE0000000, !dbg !1787
  %84 = fsub float %80, %83, !dbg !1788
  %85 = fmul float %77, %84, !dbg !1789
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !1790
  store float %85, ptr %86, align 4, !dbg !1791
  %87 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1792
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 440, !dbg !1793
  %89 = load float, ptr addrspace(271) %88, align 8, !dbg !1794
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !1795
  store float %89, ptr %90, align 8, !dbg !1796
  %91 = load i32, ptr %1, align 4, !dbg !1797
  %92 = load i32, ptr %6, align 4, !dbg !1798
  call void @EftGlow_CalcFrame(ptr noundef nonnull %3, i32 noundef %91, i32 noundef %92) #10, !dbg !1799
    #dbg_value(i32 4, !1739, !DIExpression(), !1742)
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 80
    #dbg_value(i64 4, !1739, !DIExpression(), !1742)
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !1800
  call void @Mtx_Copy(ptr noundef nonnull %94, ptr noundef nonnull %3) #9, !dbg !1803
    #dbg_value(i64 3, !1739, !DIExpression(), !1742)
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !1800
  call void @Mtx_Copy(ptr noundef nonnull %95, ptr noundef nonnull %3) #9, !dbg !1803
    #dbg_value(i64 2, !1739, !DIExpression(), !1742)
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1800
  call void @Mtx_Copy(ptr noundef nonnull %96, ptr noundef nonnull %3) #9, !dbg !1803
    #dbg_value(i64 1, !1739, !DIExpression(), !1742)
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1800
  call void @Mtx_Copy(ptr noundef nonnull %97, ptr noundef nonnull %3) #9, !dbg !1803
    #dbg_value(i64 0, !1739, !DIExpression(), !1742)
  call void @Mtx_Copy(ptr noundef nonnull %93, ptr noundef nonnull %3) #9, !dbg !1803
    #dbg_value(i64 -1, !1739, !DIExpression(), !1742)
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1804
  store i32 1, ptr %98, align 4, !dbg !1805
  %99 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1806
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 424, !dbg !1807
  %101 = load float, ptr addrspace(271) %100, align 8, !dbg !1808
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1809
  store float %101, ptr %102, align 8, !dbg !1810
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1811
  store float 0.000000e+00, ptr %103, align 4, !dbg !1812
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1813
  store i32 0, ptr %104, align 16, !dbg !1814
  %105 = load i32, ptr %1, align 4, !dbg !1815
  %106 = call float @BtlCharApi_GetHeight(i32 noundef %105) #9, !dbg !1816
  %107 = fdiv float %106, 0x4033599980000000, !dbg !1817
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1818
  store float %107, ptr %108, align 8, !dbg !1819
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1820
  ret void, !dbg !1821
}

; Function Attrs: noimplicitfloat
declare !dbg !1822 dso_local i32 @BtlCharApi_GetActionFxKind(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1825 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1828 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_UpdateFrames(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1829 {
    #dbg_value(ptr %0, !1831, !DIExpression(), !1834)
    #dbg_value(i32 %1, !1832, !DIExpression(), !1834)
  %3 = load i32, ptr %0, align 16, !dbg !1835
  %4 = and i32 %3, 2, !dbg !1837
  %5 = icmp eq i32 %4, 0, !dbg !1838
  br i1 %5, label %6, label %10, !dbg !1839

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1840
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1842
  %9 = load i32, ptr %8, align 4, !dbg !1842
  tail call void @EftGlow_CalcFrame(ptr noundef nonnull %7, i32 noundef %1, i32 noundef %9) #10, !dbg !1843
    #dbg_value(i32 4, !1833, !DIExpression(), !1834)
    #dbg_value(i64 4, !1833, !DIExpression(), !1834)
    #dbg_value(i64 3, !1833, !DIExpression(), !1834)
    #dbg_value(i64 2, !1833, !DIExpression(), !1834)
    #dbg_value(i64 1, !1833, !DIExpression(), !1834)
    #dbg_value(i64 0, !1833, !DIExpression(), !1834)
  br label %10, !dbg !1844

10:                                               ; preds = %2, %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !1845
  %12 = getelementptr i8, ptr %0, i64 272, !dbg !1845
  tail call void @Mtx_Copy(ptr noundef nonnull %11, ptr noundef %12) #9, !dbg !1845
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !1845
  %14 = getelementptr i8, ptr %0, i64 208, !dbg !1845
  tail call void @Mtx_Copy(ptr noundef nonnull %13, ptr noundef %14) #9, !dbg !1845
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1845
  %16 = getelementptr i8, ptr %0, i64 144, !dbg !1845
  tail call void @Mtx_Copy(ptr noundef nonnull %15, ptr noundef %16) #9, !dbg !1845
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1845
  %18 = getelementptr i8, ptr %0, i64 80, !dbg !1845
  tail call void @Mtx_Copy(ptr noundef nonnull %17, ptr noundef %18) #9, !dbg !1845
  ret void, !dbg !1844
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_Emit(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1846 {
    #dbg_value(ptr %0, !1848, !DIExpression(), !1852)
    #dbg_value(i32 %1, !1849, !DIExpression(), !1852)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1853
  %4 = load i32, ptr %3, align 16, !dbg !1853
  %5 = icmp slt i32 %4, 65, !dbg !1855
  br i1 %5, label %6, label %14, !dbg !1856

6:                                                ; preds = %2
    #dbg_value(i32 poison, !1850, !DIExpression(), !1852)
  %7 = icmp sgt i32 %4, 51, !dbg !1857
  %8 = sub nsw i32 65, %4
  %9 = select i1 %7, i32 %8, i32 14, !dbg !1860
  br label %10, !dbg !1861

10:                                               ; preds = %6, %10
  %11 = phi i32 [ %12, %10 ], [ %9, %6 ]
    #dbg_value(i32 %11, !1850, !DIExpression(), !1852)
  tail call void @EftGlow_SpawnNext(ptr noundef nonnull %0, i32 noundef %1) #10, !dbg !1862
  %12 = add nsw i32 %11, -1, !dbg !1864
    #dbg_value(i32 %12, !1850, !DIExpression(), !1852)
  %13 = icmp samesign ugt i32 %11, 1, !dbg !1865
  br i1 %13, label %10, label %14, !dbg !1866, !llvm.loop !1867

14:                                               ; preds = %10, %2
  ret void, !dbg !1869
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_Step(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1870 {
    #dbg_value(ptr %0, !1872, !DIExpression(), !1876)
    #dbg_value(i32 %1, !1873, !DIExpression(), !1876)
  %3 = load i32, ptr %0, align 16, !dbg !1877
  %4 = and i32 %3, 2, !dbg !1879
  %5 = icmp eq i32 %4, 0, !dbg !1880
  br i1 %5, label %6, label %8, !dbg !1881

6:                                                ; preds = %2
  %7 = tail call i32 @EftAura_IsVisible(i32 noundef %1) #9, !dbg !1882
  br label %8, !dbg !1884

8:                                                ; preds = %6, %2
    #dbg_value(i32 0, !1874, !DIExpression(), !1876)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 432
    #dbg_value(i64 0, !1874, !DIExpression(), !1876)
  %10 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1168, !dbg !1888
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !1889
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %12, ptr noundef nonnull %9) #9, !dbg !1890
    #dbg_value(i64 1, !1874, !DIExpression(), !1876)
  %13 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1192, !dbg !1885
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !1889
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !1891
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %15, ptr noundef nonnull %16) #9, !dbg !1890
    #dbg_value(i64 2, !1874, !DIExpression(), !1876)
  %17 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1216, !dbg !1885
  %19 = load i32, ptr addrspace(271) %18, align 8, !dbg !1889
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1891
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %19, ptr noundef nonnull %20) #9, !dbg !1890
    #dbg_value(i64 3, !1874, !DIExpression(), !1876)
  %21 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1240, !dbg !1885
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !1889
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !1891
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %23, ptr noundef nonnull %24) #9, !dbg !1890
    #dbg_value(i64 4, !1874, !DIExpression(), !1876)
  %25 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 1264, !dbg !1885
  %27 = load i32, ptr addrspace(271) %26, align 8, !dbg !1889
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !1891
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %27, ptr noundef nonnull %28) #9, !dbg !1890
    #dbg_value(i64 5, !1874, !DIExpression(), !1876)
  %29 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1288, !dbg !1885
  %31 = load i32, ptr addrspace(271) %30, align 8, !dbg !1889
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !1891
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %31, ptr noundef nonnull %32) #9, !dbg !1890
    #dbg_value(i64 6, !1874, !DIExpression(), !1876)
  %33 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1312, !dbg !1885
  %35 = load i32, ptr addrspace(271) %34, align 8, !dbg !1889
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !1891
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %35, ptr noundef nonnull %36) #9, !dbg !1890
    #dbg_value(i64 7, !1874, !DIExpression(), !1876)
  %37 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1336, !dbg !1885
  %39 = load i32, ptr addrspace(271) %38, align 8, !dbg !1889
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 544, !dbg !1891
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %39, ptr noundef nonnull %40) #9, !dbg !1890
    #dbg_value(i64 8, !1874, !DIExpression(), !1876)
  %41 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1360, !dbg !1885
  %43 = load i32, ptr addrspace(271) %42, align 8, !dbg !1889
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 560, !dbg !1891
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %43, ptr noundef nonnull %44) #9, !dbg !1890
    #dbg_value(i64 9, !1874, !DIExpression(), !1876)
  %45 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1885
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1384, !dbg !1885
  %47 = load i32, ptr addrspace(271) %46, align 8, !dbg !1889
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !1891
  tail call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %47, ptr noundef nonnull %48) #9, !dbg !1890
    #dbg_value(i64 10, !1874, !DIExpression(), !1876)
    #dbg_value(ptr %0, !1831, !DIExpression(), !1892)
    #dbg_value(i32 %1, !1832, !DIExpression(), !1892)
  %49 = load i32, ptr %0, align 16, !dbg !1894
  %50 = and i32 %49, 2, !dbg !1895
  %51 = icmp eq i32 %50, 0, !dbg !1896
  br i1 %51, label %52, label %56, !dbg !1897

52:                                               ; preds = %8
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1898
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1899
  %55 = load i32, ptr %54, align 4, !dbg !1899
  tail call void @EftGlow_CalcFrame(ptr noundef nonnull %53, i32 noundef %1, i32 noundef %55) #10, !dbg !1900
    #dbg_value(i64 0, !1833, !DIExpression(), !1892)
  br label %56, !dbg !1901

56:                                               ; preds = %8, %52
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !1902
  %58 = getelementptr i8, ptr %0, i64 272, !dbg !1902
  tail call void @Mtx_Copy(ptr noundef nonnull %57, ptr noundef %58) #9, !dbg !1902
  %59 = getelementptr i8, ptr %0, i64 208, !dbg !1902
  tail call void @Mtx_Copy(ptr noundef nonnull %58, ptr noundef %59) #9, !dbg !1902
  %60 = getelementptr i8, ptr %0, i64 144, !dbg !1902
  tail call void @Mtx_Copy(ptr noundef nonnull %59, ptr noundef %60) #9, !dbg !1902
  %61 = getelementptr i8, ptr %0, i64 80, !dbg !1902
  tail call void @Mtx_Copy(ptr noundef nonnull %60, ptr noundef %61) #9, !dbg !1902
    #dbg_value(ptr %0, !1848, !DIExpression(), !1903)
    #dbg_value(i32 %1, !1849, !DIExpression(), !1903)
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1905
  %63 = load i32, ptr %62, align 16, !dbg !1905
  %64 = icmp slt i32 %63, 65, !dbg !1906
  br i1 %64, label %65, label %73, !dbg !1907

65:                                               ; preds = %56
    #dbg_value(i32 poison, !1850, !DIExpression(), !1903)
  %66 = icmp sgt i32 %63, 51, !dbg !1908
  %67 = sub nsw i32 65, %63
  %68 = select i1 %66, i32 %67, i32 14, !dbg !1909
  br label %69, !dbg !1910

69:                                               ; preds = %65, %69
  %70 = phi i32 [ %71, %69 ], [ %68, %65 ]
    #dbg_value(i32 %70, !1850, !DIExpression(), !1903)
  tail call void @EftGlow_SpawnNext(ptr noundef nonnull %0, i32 noundef %1) #10, !dbg !1911
  %71 = add nsw i32 %70, -1, !dbg !1912
    #dbg_value(i32 %71, !1850, !DIExpression(), !1903)
  %72 = icmp samesign ugt i32 %70, 1, !dbg !1913
  br i1 %72, label %69, label %73, !dbg !1914, !llvm.loop !1915

73:                                               ; preds = %69, %56
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1917
  %75 = load i32, ptr %74, align 4, !dbg !1917
  switch i32 %75, label %86 [
    i32 0, label %99
    i32 1, label %76
  ], !dbg !1919

76:                                               ; preds = %73
  %77 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1920
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 424, !dbg !1924
  %79 = load float, ptr addrspace(271) %78, align 8, !dbg !1924
  %80 = fdiv float 1.000000e+00, %79, !dbg !1925
    #dbg_value(float %80, !1875, !DIExpression(), !1876)
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1926
  %82 = load float, ptr %81, align 4, !dbg !1927
  %83 = fadd float %82, %80, !dbg !1928
  store float %83, ptr %81, align 4, !dbg !1929
  %84 = fcmp ult float %83, 1.000000e+00, !dbg !1930
  br i1 %84, label %99, label %85, !dbg !1932

85:                                               ; preds = %76
  store float 1.000000e+00, ptr %81, align 4, !dbg !1933
  br label %98, !dbg !1935

86:                                               ; preds = %73
  %87 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1936
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 428, !dbg !1938
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !1938
  %90 = fdiv float 1.000000e+00, %89, !dbg !1939
    #dbg_value(float %90, !1875, !DIExpression(), !1876)
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1940
  %92 = load float, ptr %91, align 4, !dbg !1941
  %93 = fsub float %92, %90, !dbg !1942
  store float %93, ptr %91, align 4, !dbg !1943
  %94 = fcmp ugt float %93, 0.000000e+00, !dbg !1944
  br i1 %94, label %99, label %95, !dbg !1946

95:                                               ; preds = %86
  store float 0.000000e+00, ptr %91, align 4, !dbg !1947
  %96 = load i32, ptr %0, align 16, !dbg !1949
  %97 = or i32 %96, 4, !dbg !1950
  store i32 %97, ptr %0, align 16, !dbg !1951
  br label %98, !dbg !1952

98:                                               ; preds = %95, %85
  store i32 0, ptr %74, align 4, !dbg !1953
  br label %99, !dbg !1954

99:                                               ; preds = %98, %73, %76, %86
  ret void, !dbg !1954
}

; Function Attrs: noimplicitfloat
declare !dbg !1955 dso_local i32 @EftAura_IsVisible(i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftGlow_FreeParts(i32 noundef %0) local_unnamed_addr #6 !dbg !1956 {
    #dbg_value(i32 %0, !1960, !DIExpression(), !1964)
  %2 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !1965
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !1966
    #dbg_value(ptr addrspace(271) %3, !1961, !DIExpression(), !1964)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1967
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1968
  br i1 %5, label %25, label %6, !dbg !1969

6:                                                ; preds = %1, %21
  %7 = phi ptr addrspace(271) [ %23, %21 ], [ %4, %1 ]
  %8 = phi ptr addrspace(271) [ %22, %21 ], [ %3, %1 ]
    #dbg_value(ptr addrspace(271) %8, !1961, !DIExpression(), !1964)
    #dbg_value(ptr addrspace(271) %7, !1963, !DIExpression(), !1964)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 7, !dbg !1970
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !1970
  %11 = zext i8 %10 to i32, !dbg !1973
  %12 = icmp eq i32 %0, %11, !dbg !1974
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 176, !dbg !1975
  br i1 %12, label %14, label %21, !dbg !1976

14:                                               ; preds = %6
  %15 = load ptr addrspace(271), ptr addrspace(271) %13, align 16, !dbg !1977
  store ptr addrspace(271) %15, ptr addrspace(271) %8, align 4, !dbg !1979
  %16 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !1980
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !1981
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !1982
  store ptr addrspace(271) %18, ptr addrspace(271) %13, align 16, !dbg !1983
  %19 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !1984
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !1985
  store ptr addrspace(271) %7, ptr addrspace(271) %20, align 4, !dbg !1986
  br label %21

21:                                               ; preds = %6, %14
  %22 = phi ptr addrspace(271) [ %8, %14 ], [ %13, %6 ], !dbg !1964
    #dbg_value(ptr addrspace(271) %22, !1961, !DIExpression(), !1964)
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1967
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !1987
  br i1 %24, label %25, label %6, !dbg !1988, !llvm.loop !1989

25:                                               ; preds = %21, %1
  ret void, !dbg !1992
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_StepParts(ptr noundef initializes((48, 52)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1993 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !2021
    #dbg_assign(i1 poison, !1997, !DIExpression(), !2021, ptr %3, !DIExpression(), !2022)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !2023
    #dbg_assign(i1 poison, !1998, !DIExpression(), !2023, ptr %4, !DIExpression(), !2022)
  %5 = alloca %union.EftPVec, align 16, !DIAssignID !2024
    #dbg_assign(i1 poison, !1999, !DIExpression(), !2024, ptr %5, !DIExpression(), !2022)
  %6 = alloca %union.EftPVec, align 16, !DIAssignID !2025
    #dbg_assign(i1 poison, !2000, !DIExpression(), !2025, ptr %6, !DIExpression(), !2022)
  %7 = alloca %union.EftPVec, align 16, !DIAssignID !2026
    #dbg_assign(i1 poison, !2001, !DIExpression(), !2026, ptr %7, !DIExpression(), !2022)
  %8 = alloca %union.EftPVec, align 16, !DIAssignID !2027
    #dbg_assign(i1 poison, !2002, !DIExpression(), !2027, ptr %8, !DIExpression(), !2022)
    #dbg_value(ptr %0, !1995, !DIExpression(), !2022)
    #dbg_value(i32 %1, !1996, !DIExpression(), !2022)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !2028
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !2029
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !2030
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !2031
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !2032
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !2033
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2034
  store i32 0, ptr %9, align 16, !dbg !2035
  call void @EftGlow_CalcDrift(ptr noundef nonnull %7, i32 noundef %1) #10, !dbg !2036
  %10 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !2037
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !2038
    #dbg_value(ptr addrspace(271) %11, !2003, !DIExpression(), !2022)
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2039
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !2040
  br i1 %13, label %221, label %14, !dbg !2041

14:                                               ; preds = %2
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 432
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 428
  br label %19, !dbg !2041

19:                                               ; preds = %14, %217
  %20 = phi ptr addrspace(271) [ %12, %14 ], [ %219, %217 ]
  %21 = phi ptr addrspace(271) [ %11, %14 ], [ %218, %217 ]
    #dbg_value(ptr addrspace(271) %21, !2003, !DIExpression(), !2022)
    #dbg_value(ptr addrspace(271) %20, !2004, !DIExpression(), !2022)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 7, !dbg !2042
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !2042
  %24 = zext i8 %23 to i32, !dbg !2043
  %25 = icmp eq i32 %1, %24, !dbg !2044
  br i1 %25, label %26, label %215, !dbg !2045

26:                                               ; preds = %19
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !2046
  %28 = load float, ptr addrspace(271) %27, align 16, !dbg !2046
  %29 = fcmp ogt float %28, 0.000000e+00, !dbg !2047
  br i1 %29, label %38, label %30, !dbg !2048

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 176, !dbg !2049
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 16, !dbg !2051
  store ptr addrspace(271) %32, ptr addrspace(271) %21, align 4, !dbg !2052
  %33 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !2053
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !2054
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2055
  store ptr addrspace(271) %35, ptr addrspace(271) %31, align 16, !dbg !2056
  %36 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !2057
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 12, !dbg !2058
  store ptr addrspace(271) %20, ptr addrspace(271) %37, align 4, !dbg !2059
  br label %217, !dbg !2060

38:                                               ; preds = %26
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !2061
  %40 = load i8, ptr addrspace(271) %39, align 8, !dbg !2061
  %41 = zext i8 %40 to i64, !dbg !2062
  %42 = getelementptr inbounds nuw %struct.Mtx44, ptr %15, i64 %41, !dbg !2062
  call void @Mtx_Copy(ptr noundef nonnull %4, ptr noundef nonnull %42) #9, !dbg !2063
  %43 = load i8, ptr addrspace(271) %39, align 8, !dbg !2064
  %44 = add i8 %43, 1, !dbg !2065
  %45 = call i8 @llvm.umin.i8(i8 %44, i8 4), !dbg !2066
  store i8 %45, ptr addrspace(271) %39, align 8, !dbg !2068
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 112, !dbg !2069
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !2070
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef %47) #9, !dbg !2071
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !2072
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !2073
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 13, !dbg !2074
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !2074
  %52 = zext i8 %51 to i64, !dbg !2075
  %53 = getelementptr inbounds nuw %union.EftPVec, ptr %16, i64 %52, !dbg !2075
  call void @Vec4_Add(ptr noundef %49, ptr noundef nonnull %53, ptr noundef nonnull %5) #9, !dbg !2076
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 128, !dbg !2077
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !2078
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 14, !dbg !2079
  %57 = load i8, ptr addrspace(271) %56, align 2, !dbg !2079
  %58 = zext i8 %57 to i32, !dbg !2080
  %59 = load float, ptr %17, align 8, !dbg !2081
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 52, !dbg !2082
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !2082
  %62 = fmul float %59, %61, !dbg !2083
    #dbg_value(ptr %55, !324, !DIExpression(), !2084)
    #dbg_value(i32 %1, !325, !DIExpression(), !2084)
    #dbg_value(i32 %58, !326, !DIExpression(), !2084)
    #dbg_value(float %62, !327, !DIExpression(), !2084)
  %63 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !2086
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 32, !dbg !2087
  %65 = getelementptr inbounds nuw %union.EftPVec, ptr addrspace(271) %64, i32 %58, !dbg !2086
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !2088
  call void @Vec3_Scale(ptr noundef %55, ptr noundef %66, float noundef %62) #9, !dbg !2089
  %67 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !2090
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 8, !dbg !2091
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !2091
  %70 = getelementptr inbounds nuw i8, ptr %55, i64 4, !dbg !2092
  %71 = load float, ptr %70, align 4, !dbg !2093
  %72 = fmul float %69, %71, !dbg !2094
  store float %72, ptr %70, align 4, !dbg !2095
  %73 = getelementptr inbounds nuw i8, ptr %55, i64 12, !dbg !2096
  store float 1.000000e+00, ptr %73, align 4, !dbg !2097
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 144, !dbg !2098
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !2099
  %76 = load i8, ptr addrspace(271) %56, align 2, !dbg !2100
  %77 = zext i8 %76 to i32, !dbg !2101
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 60, !dbg !2102
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !2102
    #dbg_value(ptr %75, !344, !DIExpression(), !2103)
    #dbg_value(i32 %1, !345, !DIExpression(), !2103)
    #dbg_value(i32 %77, !346, !DIExpression(), !2103)
    #dbg_value(float %79, !347, !DIExpression(), !2103)
  %80 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !2105
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 352, !dbg !2106
  %82 = getelementptr inbounds nuw %union.EftPVec, ptr addrspace(271) %81, i32 %77, !dbg !2105
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !2107
  call void @Vec4_Copy(ptr noundef %75, ptr noundef %83) #9, !dbg !2108
  %84 = getelementptr inbounds nuw i8, ptr %75, i64 4, !dbg !2109
  %85 = load float, ptr %84, align 4, !dbg !2110
  %86 = fmul float %79, %85, !dbg !2111
  store float %86, ptr %84, align 4, !dbg !2112
  call void @Mtx_StoreIdentity(ptr noundef nonnull %3) #9, !dbg !2113
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 56, !dbg !2114
  %88 = load float, ptr addrspace(271) %87, align 8, !dbg !2114
  %89 = fmul float %88, 0x400921FB40000000, !dbg !2115
  %90 = fdiv float %89, 1.800000e+02, !dbg !2116
  call void @Mtx_RotateZ(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %90) #9, !dbg !2117
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %3, ptr noundef %55) #9, !dbg !2118
  call void @Mtx_MulVec4(ptr noundef %75, ptr noundef nonnull %3, ptr noundef %75) #9, !dbg !2119
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %4, ptr noundef nonnull %6) #9, !dbg !2120
  call void @Vec4_Add(ptr noundef %49, ptr noundef %49, ptr noundef nonnull %6) #9, !dbg !2121
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 76, !dbg !2122
  store float 1.000000e+00, ptr addrspace(271) %91, align 4, !dbg !2123
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 160, !dbg !2124
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !2125
  call void @Mtx_MulVec4(ptr noundef %93, ptr noundef nonnull %4, ptr noundef %75) #9, !dbg !2126
  %94 = load i32, ptr addrspace(271) %20, align 16, !dbg !2127
  %95 = and i32 %94, 2, !dbg !2129
  %96 = icmp eq i32 %95, 0, !dbg !2130
  br i1 %96, label %97, label %98, !dbg !2131

97:                                               ; preds = %38
  call void @Vec4_Add(ptr noundef nonnull %93, ptr noundef nonnull %93, ptr noundef nonnull %7) #9, !dbg !2132
  call void @Vec3_Normalize(ptr noundef nonnull %93, ptr noundef nonnull %93) #9, !dbg !2134
  br label %98, !dbg !2135

98:                                               ; preds = %97, %38
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 44, !dbg !2136
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !2136
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 28, !dbg !2137
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !2138
  %103 = fadd float %100, %102, !dbg !2139
  store float %103, ptr addrspace(271) %101, align 4, !dbg !2140
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 48, !dbg !2141
  %105 = load float, ptr addrspace(271) %104, align 16, !dbg !2141
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !2142
  %107 = load float, ptr addrspace(271) %106, align 16, !dbg !2143
  %108 = fadd float %105, %107, !dbg !2144
  store float %108, ptr addrspace(271) %106, align 16, !dbg !2145
  %109 = fcmp olt float %103, 0.000000e+00, !dbg !2146
  br i1 %109, label %110, label %111, !dbg !2148

110:                                              ; preds = %98
  store float 0.000000e+00, ptr addrspace(271) %101, align 4, !dbg !2149
  br label %111, !dbg !2151

111:                                              ; preds = %110, %98
  %112 = phi float [ 0.000000e+00, %110 ], [ %103, %98 ]
  %113 = fcmp olt float %108, 0.000000e+00, !dbg !2152
  br i1 %113, label %114, label %115, !dbg !2154

114:                                              ; preds = %111
  store float 0.000000e+00, ptr addrspace(271) %106, align 16, !dbg !2155
  br label %115, !dbg !2157

115:                                              ; preds = %114, %111
  %116 = phi float [ 0.000000e+00, %114 ], [ %108, %111 ]
  %117 = load i32, ptr addrspace(271) %20, align 16, !dbg !2158
  %118 = and i32 %117, 4, !dbg !2160
  %119 = icmp eq i32 %118, 0, !dbg !2161
  %120 = load float, ptr addrspace(271) %27, align 16, !dbg !2068
  br i1 %119, label %124, label %121, !dbg !2162

121:                                              ; preds = %115
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 20
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !2163
  br label %141, !dbg !2162

124:                                              ; preds = %115
  %125 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !2164
  %126 = load float, ptr addrspace(271) %125, align 4, !dbg !2167
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 20, !dbg !2168
  %128 = load float, ptr addrspace(271) %127, align 4, !dbg !2168
  %129 = fdiv float %120, %128, !dbg !2169
  %130 = fsub float 1.000000e+00, %129, !dbg !2170
  %131 = fcmp olt float %126, %130, !dbg !2171
  br i1 %131, label %132, label %141, !dbg !2172

132:                                              ; preds = %124
  %133 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2173
  %134 = call float @EftGlow_CalcWidth(ptr noundef %133, i32 noundef 2) #10, !dbg !2175
  %135 = fsub float %134, %112, !dbg !2176
  %136 = fdiv float %135, %120, !dbg !2177
  store float %136, ptr addrspace(271) %99, align 4, !dbg !2178
  %137 = call float @EftGlow_CalcLength(ptr noundef %133, i32 noundef 2) #10, !dbg !2179
  %138 = fsub float %137, %116, !dbg !2180
  %139 = fdiv float %138, %120, !dbg !2181
  store float %139, ptr addrspace(271) %104, align 16, !dbg !2182
  %140 = or disjoint i32 %117, 4, !dbg !2183
  store i32 %140, ptr addrspace(271) %20, align 16, !dbg !2184
  br label %141, !dbg !2185

141:                                              ; preds = %121, %124, %132
  %142 = phi i32 [ %117, %121 ], [ %117, %124 ], [ %140, %132 ]
  %143 = phi float [ %123, %121 ], [ %128, %124 ], [ %128, %132 ], !dbg !2163
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 20, !dbg !2163
  %145 = fsub float %143, %120, !dbg !2186
  %146 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !2187
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 424, !dbg !2188
  %148 = load float, ptr addrspace(271) %147, align 8, !dbg !2188
  %149 = fcmp olt float %145, %148, !dbg !2189
  br i1 %149, label %170, label %150, !dbg !2190

150:                                              ; preds = %141
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 428, !dbg !2191
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !2191
  %153 = fcmp ugt float %120, %152, !dbg !2192
  br i1 %153, label %167, label %154, !dbg !2193

154:                                              ; preds = %150
  %155 = and i32 %142, 1, !dbg !2194
  %156 = icmp eq i32 %155, 0, !dbg !2195
  br i1 %156, label %157, label %170, !dbg !2196

157:                                              ; preds = %154
  %158 = fadd float %120, 1.000000e+00, !dbg !2197
  %159 = fdiv float 1.000000e+00, %158, !dbg !2198
    #dbg_value(float %159, !2005, !DIExpression(), !2199)
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 92, !dbg !2200
  %161 = load float, ptr addrspace(271) %160, align 4, !dbg !2200
  %162 = load float, ptr %18, align 4, !dbg !2201
  %163 = fsub float %161, %162, !dbg !2202
    #dbg_value(float %163, !2017, !DIExpression(), !2199)
  %164 = or disjoint i32 %142, 1, !dbg !2203
  store i32 %164, ptr addrspace(271) %20, align 16, !dbg !2204
  %165 = fneg float %163, !dbg !2205
  %166 = fmul float %159, %165, !dbg !2206
  br label %167, !dbg !2207

167:                                              ; preds = %150, %157
  %168 = phi float [ %166, %157 ], [ 0.000000e+00, %150 ]
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 108, !dbg !2208
  store float %168, ptr addrspace(271) %169, align 4, !dbg !2208
  br label %170, !dbg !2209

170:                                              ; preds = %167, %154, %141
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 80, !dbg !2209
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !2210
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 96, !dbg !2211
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !2212
  call void @Vec4_Add(ptr noundef %172, ptr noundef %172, ptr noundef %174) #9, !dbg !2213
  call void @Vec4_Clamp(ptr noundef %172, ptr noundef %172, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !2214
  %175 = load i32, ptr addrspace(271) %20, align 16, !dbg !2215
  %176 = and i32 %175, 2, !dbg !2216
  %177 = icmp eq i32 %176, 0, !dbg !2217
  br i1 %177, label %194, label %178, !dbg !2218

178:                                              ; preds = %170
  %179 = load float, ptr addrspace(271) %27, align 16, !dbg !2219
  %180 = load float, ptr addrspace(271) %144, align 4, !dbg !2220
  %181 = fdiv float %179, %180, !dbg !2221
    #dbg_value(float %181, !2018, !DIExpression(), !2222)
  %182 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !2223
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 24, !dbg !2224
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !2224
  %185 = fmul float %181, %181, !dbg !2225
  %186 = fmul float %181, %185, !dbg !2226
  %187 = fmul float %181, %186, !dbg !2227
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 124, !dbg !2228
  %189 = load float, ptr addrspace(271) %188, align 4, !dbg !2228
  %190 = load float, ptr %17, align 8, !dbg !2229
  %191 = fmul float %189, %190, !dbg !2230
  %192 = fmul float %187, %191, !dbg !2231
  %193 = fmul float %184, %192, !dbg !2232
  call void @Vec3_Scale(ptr noundef nonnull %8, ptr noundef nonnull %75, float noundef %193) #9, !dbg !2233
  call void @Vec4_Add(ptr noundef nonnull %47, ptr noundef nonnull %47, ptr noundef nonnull %8) #9, !dbg !2234
  br label %194, !dbg !2235

194:                                              ; preds = %178, %170
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 11, !dbg !2236
  %196 = load i8, ptr addrspace(271) %195, align 1, !dbg !2237
  %197 = add i8 %196, 1, !dbg !2238
  store i8 %197, ptr addrspace(271) %195, align 1, !dbg !2239
  %198 = uitofp i8 %197 to float, !dbg !2240
  %199 = load ptr addrspace(271), ptr @gEftGlowCfg2, align 4, !dbg !2242
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 4, !dbg !2243
  %201 = load float, ptr addrspace(271) %200, align 4, !dbg !2243
  %202 = fcmp ugt float %201, %198, !dbg !2244
  br i1 %202, label %209, label %203, !dbg !2245

203:                                              ; preds = %194
  store i8 0, ptr addrspace(271) %195, align 1, !dbg !2246
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 10, !dbg !2248
  %205 = load i8, ptr addrspace(271) %204, align 2, !dbg !2249
  %206 = add i8 %205, 1, !dbg !2250
  %207 = icmp ugt i8 %206, 1, !dbg !2251
  %208 = select i1 %207, i8 0, i8 %206, !dbg !2253
  store i8 %208, ptr addrspace(271) %204, align 2, !dbg !2254
  br label %209, !dbg !2253

209:                                              ; preds = %203, %194
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 176, !dbg !2255
    #dbg_value(ptr addrspace(271) %210, !2003, !DIExpression(), !2022)
  %211 = load float, ptr addrspace(271) %27, align 16, !dbg !2256
  %212 = fadd float %211, -1.000000e+00, !dbg !2257
  store float %212, ptr addrspace(271) %27, align 16, !dbg !2258
  %213 = load i32, ptr %9, align 16, !dbg !2259
  %214 = add nsw i32 %213, 1, !dbg !2260
  store i32 %214, ptr %9, align 16, !dbg !2261
  br label %217

215:                                              ; preds = %19
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 176, !dbg !2262
    #dbg_value(ptr addrspace(271) %216, !2003, !DIExpression(), !2022)
  br label %217

217:                                              ; preds = %30, %209, %215
  %218 = phi ptr addrspace(271) [ %210, %209 ], [ %21, %30 ], [ %216, %215 ], !dbg !2022
    #dbg_value(ptr addrspace(271) %218, !2003, !DIExpression(), !2022)
  %219 = load ptr addrspace(271), ptr addrspace(271) %218, align 4, !dbg !2039
  %220 = icmp eq ptr addrspace(271) %219, null, !dbg !2264
  br i1 %220, label %221, label %19, !dbg !2265, !llvm.loop !2266

221:                                              ; preds = %217, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !2269
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !2269
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !2269
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !2269
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !2269
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !2269
  ret void, !dbg !2270
}

; Function Attrs: noimplicitfloat
declare !dbg !2271 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_MakeFacingMtx(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !2272 {
  %4 = alloca %union.EftPVec, align 16, !DIAssignID !2286
    #dbg_assign(i1 poison, !2279, !DIExpression(), !2286, ptr %4, !DIExpression(), !2287)
  %5 = alloca %union.EftPVec, align 16, !DIAssignID !2288
    #dbg_assign(i1 poison, !2280, !DIExpression(), !2288, ptr %5, !DIExpression(), !2287)
  %6 = alloca %union.EftPVec, align 16, !DIAssignID !2289
    #dbg_assign(i1 poison, !2281, !DIExpression(), !2289, ptr %6, !DIExpression(), !2287)
  %7 = alloca %union.EftPVec, align 16, !DIAssignID !2290
    #dbg_assign(i1 poison, !2282, !DIExpression(), !2290, ptr %7, !DIExpression(), !2287)
  %8 = alloca %union.EftPVec, align 16, !DIAssignID !2291
    #dbg_assign(i1 poison, !2283, !DIExpression(), !2291, ptr %8, !DIExpression(), !2287)
    #dbg_value(ptr %0, !2276, !DIExpression(), !2287)
    #dbg_value(ptr %1, !2277, !DIExpression(), !2287)
    #dbg_value(ptr %2, !2278, !DIExpression(), !2287)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !2292
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !2293
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !2294
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !2295
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !2296
    #dbg_value(float 0.000000e+00, !2285, !DIExpression(), !2287)
  %9 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2297
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !2297
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !2298
  store float %11, ptr %7, align 16, !dbg !2299, !DIAssignID !2300
    #dbg_assign(float %11, !2282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2300, ptr %7, !DIExpression(), !2287)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88, !dbg !2301
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !2302
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !2303
  store float %13, ptr %14, align 4, !dbg !2304, !DIAssignID !2305
    #dbg_assign(float %13, !2282, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2305, ptr %14, !DIExpression(), !2287)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !2306
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !2307
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2308
  store float %16, ptr %17, align 8, !dbg !2309, !DIAssignID !2310
    #dbg_assign(float %16, !2282, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2310, ptr %17, !DIExpression(), !2287)
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !2311
  store float 1.000000e+00, ptr %18, align 4, !dbg !2312, !DIAssignID !2313
    #dbg_assign(float 1.000000e+00, !2282, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2313, ptr %18, !DIExpression(), !2287)
  %19 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef %1) #9, !dbg !2314
    #dbg_value(float %19, !2284, !DIExpression(), !2287)
  %20 = fcmp olt float %19, 0.000000e+00, !dbg !2315
  %21 = load float, ptr %7, align 16, !dbg !2317
  br i1 %20, label %22, label %29, !dbg !2318

22:                                               ; preds = %3
  %23 = fmul float %19, 0xBFD9999980000000, !dbg !2319
    #dbg_value(float %23, !2285, !DIExpression(), !2287)
  %24 = fneg float %21, !dbg !2321
  %25 = load float, ptr %14, align 4, !dbg !2322
  %26 = fneg float %25, !dbg !2323
  %27 = load float, ptr %17, align 8, !dbg !2324
  %28 = fneg float %27, !dbg !2325
  call void @Vec3_Set(ptr noundef nonnull %8, float noundef %24, float noundef %26, float noundef %28) #9, !dbg !2326
  br label %33, !dbg !2327

29:                                               ; preds = %3
  %30 = fmul float %19, 0x3FD9999980000000, !dbg !2328
    #dbg_value(float %30, !2285, !DIExpression(), !2287)
  %31 = load float, ptr %14, align 4, !dbg !2330
  %32 = load float, ptr %17, align 8, !dbg !2331
  call void @Vec3_Set(ptr noundef nonnull %8, float noundef %21, float noundef %31, float noundef %32) #9, !dbg !2332
  br label %33

33:                                               ; preds = %29, %22
  %34 = phi float [ %23, %22 ], [ %30, %29 ], !dbg !2317
    #dbg_value(float %34, !2285, !DIExpression(), !2287)
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef %1, ptr noundef nonnull %8) #9, !dbg !2333
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #9, !dbg !2334
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %34) #9, !dbg !2335
  call void @Vec4_Add(ptr noundef nonnull %6, ptr noundef %1, ptr noundef nonnull %8) #9, !dbg !2336
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #9, !dbg !2337
  call void @Vec3_Cross(ptr noundef nonnull %4, ptr noundef nonnull %7, ptr noundef nonnull %6) #9, !dbg !2338
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #9, !dbg !2339
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %4) #9, !dbg !2340
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #9, !dbg !2341
  call void @Mtx_StoreIdentity(ptr noundef %0) #9, !dbg !2342
  %35 = load float, ptr %4, align 16, !dbg !2343
  store float %35, ptr %0, align 4, !dbg !2344
  %36 = load float, ptr %5, align 16, !dbg !2345
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2346
  store float %36, ptr %37, align 4, !dbg !2347
  %38 = load float, ptr %6, align 16, !dbg !2348
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2349
  store float %38, ptr %39, align 4, !dbg !2350
  %40 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2351
  %41 = load float, ptr %40, align 4, !dbg !2352
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2353
  store float %41, ptr %42, align 4, !dbg !2354
  %43 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2355
  %44 = load float, ptr %43, align 4, !dbg !2356
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2357
  store float %44, ptr %45, align 4, !dbg !2358
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2359
  %47 = load float, ptr %46, align 4, !dbg !2360
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2361
  store float %47, ptr %48, align 4, !dbg !2362
  %49 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2363
  %50 = load float, ptr %49, align 8, !dbg !2364
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2365
  store float %50, ptr %51, align 4, !dbg !2366
  %52 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2367
  %53 = load float, ptr %52, align 8, !dbg !2368
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2369
  store float %53, ptr %54, align 4, !dbg !2370
  %55 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2371
  %56 = load float, ptr %55, align 8, !dbg !2372
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2373
  store float %56, ptr %57, align 4, !dbg !2374
  %58 = load float, ptr %2, align 16, !dbg !2375
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2376
  store float %58, ptr %59, align 4, !dbg !2377
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2378
  %61 = load float, ptr %60, align 4, !dbg !2379
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2380
  store float %61, ptr %62, align 4, !dbg !2381
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2382
  %64 = load float, ptr %63, align 8, !dbg !2383
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2384
  store float %64, ptr %65, align 4, !dbg !2385
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !2386
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !2386
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !2386
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !2386
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !2386
  ret void, !dbg !2387
}

; Function Attrs: noimplicitfloat
declare !dbg !2388 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2391 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_DrawParts(ptr noundef readonly captures(none) %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !2392 {
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !2433
    #dbg_assign(i1 poison, !2399, !DIExpression(), !2433, ptr %4, !DIExpression(), !2434)
  %5 = alloca [2 x ptr addrspace(271)], align 4, !DIAssignID !2435
    #dbg_assign(i1 poison, !2400, !DIExpression(), !2435, ptr %5, !DIExpression(), !2434)
  %6 = alloca [4 x ptr addrspace(271)], align 16, !DIAssignID !2436
    #dbg_assign(i1 poison, !2402, !DIExpression(), !2436, ptr %6, !DIExpression(), !2434)
  %7 = alloca [2 x ptr addrspace(271)], align 4, !DIAssignID !2437
    #dbg_assign(i1 poison, !2404, !DIExpression(), !2437, ptr %7, !DIExpression(), !2434)
  %8 = alloca [4 x %union.EftPVec], align 16, !DIAssignID !2438
    #dbg_assign(i1 poison, !2405, !DIExpression(), !2438, ptr %8, !DIExpression(), !2434)
  %9 = alloca %union.EftPVec, align 16, !DIAssignID !2439
    #dbg_assign(i1 poison, !2406, !DIExpression(), !2439, ptr %9, !DIExpression(), !2434)
  %10 = alloca %union.EftPVec, align 16, !DIAssignID !2440
    #dbg_assign(i1 poison, !2407, !DIExpression(), !2440, ptr %10, !DIExpression(), !2434)
  %11 = alloca [4 x %struct.EftPScr], align 16, !DIAssignID !2441
    #dbg_assign(i1 poison, !2408, !DIExpression(), !2441, ptr %11, !DIExpression(), !2434)
    #dbg_value(ptr %0, !2396, !DIExpression(), !2434)
    #dbg_value(i32 %1, !2397, !DIExpression(), !2434)
    #dbg_value(float %2, !2398, !DIExpression(), !2434)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !2442
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !2443
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !2444
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !2445
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !2446
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #8, !dbg !2447
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #8, !dbg !2448
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #8, !dbg !2449
  %12 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !2450
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 656, !dbg !2451
  store ptr addrspace(271) %13, ptr %5, align 4, !dbg !2452, !DIAssignID !2453
    #dbg_assign(ptr addrspace(271) %13, !2400, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2453, ptr %5, !DIExpression(), !2434)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 720, !dbg !2454
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2455
  store ptr addrspace(271) %14, ptr %15, align 4, !dbg !2456, !DIAssignID !2457
    #dbg_assign(ptr addrspace(271) %14, !2400, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2457, ptr %15, !DIExpression(), !2434)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 784, !dbg !2458
  store ptr addrspace(271) %16, ptr %6, align 16, !dbg !2459, !DIAssignID !2460
    #dbg_assign(ptr addrspace(271) %16, !2402, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2460, ptr %6, !DIExpression(), !2434)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 912, !dbg !2461
  %18 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2462
  store ptr addrspace(271) %17, ptr %18, align 4, !dbg !2463, !DIAssignID !2464
    #dbg_assign(ptr addrspace(271) %17, !2402, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2464, ptr %18, !DIExpression(), !2434)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 848, !dbg !2465
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2466
  store ptr addrspace(271) %19, ptr %20, align 8, !dbg !2467, !DIAssignID !2468
    #dbg_assign(ptr addrspace(271) %19, !2402, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2468, ptr %20, !DIExpression(), !2434)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 976, !dbg !2469
  %22 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !2470
  store ptr addrspace(271) %21, ptr %22, align 4, !dbg !2471, !DIAssignID !2472
    #dbg_assign(ptr addrspace(271) %21, !2402, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2472, ptr %22, !DIExpression(), !2434)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1040, !dbg !2473
  store ptr addrspace(271) %23, ptr %7, align 4, !dbg !2474, !DIAssignID !2475
    #dbg_assign(ptr addrspace(271) %23, !2404, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2475, ptr %7, !DIExpression(), !2434)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1104, !dbg !2476
  %25 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !2477
  store ptr addrspace(271) %24, ptr %25, align 4, !dbg !2478, !DIAssignID !2479
    #dbg_assign(ptr addrspace(271) %24, !2404, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2479, ptr %25, !DIExpression(), !2434)
  %26 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !2480
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1256, !dbg !2481
    #dbg_value(ptr addrspace(271) %27, !2422, !DIExpression(), !2434)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !2482
    #dbg_value(ptr addrspace(271) %28, !2419, !DIExpression(), !2434)
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !2483
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !2484
  br i1 %30, label %405, label %31, !dbg !2485

31:                                               ; preds = %3
  %32 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %33 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 12
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 60
  %36 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %37 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %38 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %39 = getelementptr inbounds nuw i8, ptr %8, i64 32
  %40 = getelementptr inbounds nuw i8, ptr %8, i64 40
  %41 = getelementptr inbounds nuw i8, ptr %8, i64 48
  %42 = getelementptr inbounds nuw i8, ptr %8, i64 56
  %43 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %44 = getelementptr inbounds nuw i8, ptr %8, i64 20
  %45 = getelementptr inbounds nuw i8, ptr %8, i64 36
  %46 = getelementptr inbounds nuw i8, ptr %8, i64 52
  %47 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %48 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %49 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %50 = getelementptr inbounds nuw i8, ptr %11, i64 20
  %51 = getelementptr inbounds nuw i8, ptr %11, i64 24
  %52 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %53 = getelementptr inbounds nuw i8, ptr %11, i64 36
  %54 = getelementptr inbounds nuw i8, ptr %11, i64 40
  %55 = getelementptr inbounds nuw i8, ptr %11, i64 48
  %56 = getelementptr inbounds nuw i8, ptr %11, i64 52
  %57 = getelementptr inbounds nuw i8, ptr %11, i64 56
  %58 = getelementptr i8, ptr %0, i64 680
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 672
  br label %60, !dbg !2485

60:                                               ; preds = %31, %401
  %61 = phi ptr addrspace(271) [ %29, %31 ], [ %403, %401 ]
    #dbg_value(ptr addrspace(271) %61, !2420, !DIExpression(), !2434)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 7, !dbg !2486
  %63 = load i8, ptr addrspace(271) %62, align 1, !dbg !2486
  %64 = zext i8 %63 to i32, !dbg !2488
  %65 = icmp eq i32 %1, %64, !dbg !2489
  br i1 %65, label %66, label %401, !dbg !2490

66:                                               ; preds = %60
    #dbg_value(i32 0, !2424, !DIExpression(), !2434)
  %67 = load i32, ptr addrspace(271) %61, align 16, !dbg !2491
  %68 = and i32 %67, 2, !dbg !2493
  %69 = icmp eq i32 %68, 0, !dbg !2494
    #dbg_value(i32 %68, !2424, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_stack_value), !2434)
  br i1 %69, label %70, label %401, !dbg !2495

70:                                               ; preds = %66
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 160, !dbg !2497
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2498
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 64, !dbg !2499
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !2500
  call void @EftGlow_MakeFacingMtx(ptr noundef nonnull %4, ptr noundef %72, ptr noundef %74) #10, !dbg !2501
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 24, !dbg !2502
  %76 = load float, ptr addrspace(271) %75, align 8, !dbg !2502
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 28, !dbg !2503
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !2503
  %79 = fmul float %76, %78, !dbg !2504
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 36, !dbg !2505
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !2505
  %82 = fmul float %79, %81, !dbg !2506
    #dbg_value(float %82, !2427, !DIExpression(), !2434)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 32, !dbg !2507
  %84 = load float, ptr addrspace(271) %83, align 16, !dbg !2507
  %85 = fmul float %76, %84, !dbg !2508
    #dbg_value(float %85, !2428, !DIExpression(), !2434)
    #dbg_value(i32 0, !2425, !DIExpression(), !2434)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 40
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 9
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 10
  br label %90, !dbg !2509

90:                                               ; preds = %70, %155
  %91 = phi i64 [ 0, %70 ], [ %160, %155 ]
    #dbg_value(i64 %91, !2425, !DIExpression(), !2434)
  %92 = load i8, ptr addrspace(271) %86, align 4, !dbg !2510
  %93 = zext i8 %92 to i64, !dbg !2513
  %94 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %93, !dbg !2513
  %95 = load ptr addrspace(271), ptr %94, align 4, !dbg !2513
  %96 = trunc nuw nsw i64 %91 to i32, !dbg !2513
  %97 = getelementptr inbounds nuw %union.EftPVec, ptr addrspace(271) %95, i32 %96, !dbg !2513
  %98 = load float, ptr addrspace(271) %97, align 16, !dbg !2514
  %99 = fmul float %82, %98, !dbg !2515
  store float %99, ptr %10, align 16, !dbg !2516, !DIAssignID !2517
    #dbg_assign(float %99, !2407, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2517, ptr %10, !DIExpression(), !2434)
  %100 = load i8, ptr addrspace(271) %86, align 4, !dbg !2518
  %101 = zext i8 %100 to i64, !dbg !2519
  %102 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %101, !dbg !2519
  %103 = load ptr addrspace(271), ptr %102, align 4, !dbg !2519
  %104 = getelementptr inbounds nuw %union.EftPVec, ptr addrspace(271) %103, i32 %96, !dbg !2519
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 4, !dbg !2520
  %106 = load float, ptr addrspace(271) %105, align 4, !dbg !2520
  %107 = load float, ptr addrspace(271) %75, align 8, !dbg !2521
  %108 = fmul float %106, %107, !dbg !2522
  store float %108, ptr %32, align 4, !dbg !2523, !DIAssignID !2524
    #dbg_assign(float %108, !2407, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2524, ptr %32, !DIExpression(), !2434)
  %109 = load i8, ptr addrspace(271) %86, align 4, !dbg !2525
  %110 = zext i8 %109 to i64, !dbg !2526
  %111 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %110, !dbg !2526
  %112 = load ptr addrspace(271), ptr %111, align 4, !dbg !2526
  %113 = getelementptr inbounds nuw %union.EftPVec, ptr addrspace(271) %112, i32 %96, !dbg !2526
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 8, !dbg !2527
  %115 = load float, ptr addrspace(271) %114, align 8, !dbg !2527
  %116 = fmul float %85, %115, !dbg !2528
  store float %116, ptr %33, align 8, !dbg !2529, !DIAssignID !2530
    #dbg_assign(float %116, !2407, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2530, ptr %33, !DIExpression(), !2434)
  store float 1.000000e+00, ptr %34, align 4, !dbg !2531, !DIAssignID !2532
    #dbg_assign(float 1.000000e+00, !2407, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2532, ptr %34, !DIExpression(), !2434)
  %117 = icmp samesign ugt i64 %91, 1, !dbg !2533
  br i1 %117, label %118, label %121, !dbg !2535

118:                                              ; preds = %90
  %119 = load float, ptr addrspace(271) %87, align 8, !dbg !2536
  %120 = fmul float %116, %119, !dbg !2538
  store float %120, ptr %33, align 8, !dbg !2539, !DIAssignID !2540
    #dbg_assign(float %120, !2407, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2540, ptr %33, !DIExpression(), !2434)
  br label %121, !dbg !2541

121:                                              ; preds = %118, %90
  call void @Mtx_MulVec4(ptr noundef nonnull %9, ptr noundef nonnull %4, ptr noundef nonnull %10) #9, !dbg !2542
  %122 = getelementptr inbounds nuw %struct.EftPScr, ptr %11, i64 %91, !dbg !2543
  %123 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %122, ptr noundef nonnull %9) #9, !dbg !2544
  %124 = load i32, ptr %122, align 16, !dbg !2545
  %125 = icmp ugt i32 %124, 65520, !dbg !2547
  br i1 %125, label %401, label %126, !dbg !2548

126:                                              ; preds = %121
  %127 = getelementptr inbounds nuw i8, ptr %122, i64 4, !dbg !2549
  %128 = load i32, ptr %127, align 4, !dbg !2549
  %129 = icmp ugt i32 %128, 65520, !dbg !2551
  br i1 %129, label %401, label %130, !dbg !2552

130:                                              ; preds = %126
  %131 = getelementptr inbounds nuw i8, ptr %122, i64 8, !dbg !2553
  %132 = load i32, ptr %131, align 8, !dbg !2553
  %133 = icmp slt i32 %132, 0, !dbg !2555
  br i1 %133, label %401, label %134, !dbg !2556

134:                                              ; preds = %130
  %135 = getelementptr inbounds nuw i8, ptr %122, i64 12, !dbg !2557
  %136 = load i32, ptr %135, align 4, !dbg !2557
  %137 = sitofp i32 %136 to float, !dbg !2558
  %138 = fdiv float 1.000000e+00, %137, !dbg !2559
    #dbg_value(float %138, !2430, !DIExpression(), !2434)
  %139 = load i32, ptr addrspace(271) %61, align 16, !dbg !2560
  %140 = and i32 %139, 32, !dbg !2562
  %141 = icmp eq i32 %140, 0, !dbg !2563
  %142 = getelementptr inbounds nuw %union.EftPVec, ptr %8, i64 %91, !dbg !2564
  br i1 %141, label %147, label %143, !dbg !2565

143:                                              ; preds = %134
  %144 = load i8, ptr addrspace(271) %88, align 1, !dbg !2566
  %145 = zext i8 %144 to i64, !dbg !2568
  %146 = getelementptr inbounds nuw ptr addrspace(271), ptr %7, i64 %145, !dbg !2568
  br label %155, !dbg !2569

147:                                              ; preds = %134
  %148 = load i8, ptr addrspace(271) %89, align 2, !dbg !2570
  %149 = zext i8 %148 to i64, !dbg !2572
  %150 = load i8, ptr addrspace(271) %88, align 1, !dbg !2573
  %151 = zext i8 %150 to i64, !dbg !2574
  %152 = shl nuw nsw i64 %149, 3, !dbg !2575
  %153 = getelementptr inbounds nuw i8, ptr %6, i64 %152, !dbg !2575
  %154 = getelementptr inbounds nuw ptr addrspace(271), ptr %153, i64 %151, !dbg !2575
  br label %155

155:                                              ; preds = %143, %147
  %156 = phi ptr [ %146, %143 ], [ %154, %147 ]
  %157 = load ptr addrspace(271), ptr %156, align 4, !dbg !2564
  %158 = getelementptr inbounds nuw %union.EftPVec, ptr addrspace(271) %157, i32 %96, !dbg !2564
  %159 = addrspacecast ptr addrspace(271) %158 to ptr, !dbg !2564
  call void @Vec4_Scale(ptr noundef nonnull %142, ptr noundef %159, float noundef %138) #9, !dbg !2564
  %160 = add nuw nsw i64 %91, 1, !dbg !2576
    #dbg_value(i64 %160, !2425, !DIExpression(), !2434)
  %161 = icmp eq i64 %160, 4, !dbg !2577
  br i1 %161, label %162, label %90, !dbg !2578, !llvm.loop !2579

162:                                              ; preds = %155
    #dbg_value(i32 %68, !2424, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_stack_value), !2434)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 80, !dbg !2582
  %164 = load float, ptr addrspace(271) %163, align 16, !dbg !2583
    #dbg_value(i32 poison, !2417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2434)
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 84, !dbg !2584
  %166 = load float, ptr addrspace(271) %165, align 4, !dbg !2584
    #dbg_value(i32 poison, !2417, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2434)
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 88, !dbg !2585
  %168 = load float, ptr addrspace(271) %167, align 8, !dbg !2585
    #dbg_value(i32 poison, !2417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2434)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 92, !dbg !2586
  %170 = load float, ptr addrspace(271) %169, align 4, !dbg !2586
  %171 = load float, ptr %35, align 4, !dbg !2587
    #dbg_value(float poison, !2429, !DIExpression(), !2434)
  %172 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !2588
    #dbg_value(ptr addrspace(271) %172, !2421, !DIExpression(), !2434)
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 144, !dbg !2589
  store ptr addrspace(271) %173, ptr @gOtCur, align 4, !dbg !2590
  %174 = icmp eq ptr addrspace(271) %172, null, !dbg !2591
  br i1 %174, label %405, label %175, !dbg !2593

175:                                              ; preds = %162
  %176 = fmul float %170, 2.550000e+02, !dbg !2594
  %177 = fmul float %176, %171, !dbg !2595
  %178 = fmul float %2, %177, !dbg !2596
    #dbg_value(float %178, !2429, !DIExpression(), !2434)
  %179 = fmul float %168, 2.550000e+02, !dbg !2597
  %180 = fptosi float %179 to i32, !dbg !2598
    #dbg_value(i32 %180, !2417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2434)
  %181 = fmul float %166, 2.550000e+02, !dbg !2599
  %182 = fptosi float %181 to i32, !dbg !2600
    #dbg_value(i32 %182, !2417, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2434)
  %183 = fmul float %164, 2.550000e+02, !dbg !2601
  %184 = fptosi float %183 to i32, !dbg !2602
    #dbg_value(i32 %184, !2417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2434)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 32, !dbg !2603
  store i64 92, ptr addrspace(271) %185, align 8, !dbg !2604
  store i32 536870920, ptr addrspace(271) %172, align 8, !dbg !2605
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 8, !dbg !2606
  store i32 268435456, ptr addrspace(271) %186, align 8, !dbg !2607
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 12, !dbg !2608
  store i32 1342177288, ptr addrspace(271) %187, align 4, !dbg !2609
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 16, !dbg !2610
  store i64 -2017612633061949439, ptr addrspace(271) %188, align 8, !dbg !2611
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 24, !dbg !2612
  store i64 18599481537995104, ptr addrspace(271) %189, align 8, !dbg !2613
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 4, !dbg !2614
  store i32 0, ptr addrspace(271) %190, align 4, !dbg !2615
  %191 = trunc i32 %184 to i8, !dbg !2616
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 48, !dbg !2617
  store i8 %191, ptr addrspace(271) %192, align 8, !dbg !2618
  %193 = trunc i32 %182 to i8, !dbg !2619
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 49, !dbg !2620
  store i8 %193, ptr addrspace(271) %194, align 1, !dbg !2621
  %195 = trunc i32 %180 to i8, !dbg !2622
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 50, !dbg !2623
  store i8 %195, ptr addrspace(271) %196, align 2, !dbg !2624
  %197 = fptoui float %178 to i8, !dbg !2625
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 51, !dbg !2626
  store i8 %197, ptr addrspace(271) %198, align 1, !dbg !2627
  %199 = load float, ptr %36, align 8, !dbg !2628
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 52, !dbg !2629
  store float %199, ptr addrspace(271) %200, align 4, !dbg !2630
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 72, !dbg !2631
  store i8 %191, ptr addrspace(271) %201, align 8, !dbg !2632
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 73, !dbg !2633
  store i8 %193, ptr addrspace(271) %202, align 1, !dbg !2634
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 74, !dbg !2635
  store i8 %195, ptr addrspace(271) %203, align 2, !dbg !2636
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 75, !dbg !2637
  store i8 %197, ptr addrspace(271) %204, align 1, !dbg !2638
  %205 = load float, ptr %38, align 8, !dbg !2639
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 76, !dbg !2640
  store float %205, ptr addrspace(271) %206, align 4, !dbg !2641
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 96, !dbg !2642
  store i8 %191, ptr addrspace(271) %207, align 8, !dbg !2643
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 97, !dbg !2644
  store i8 %193, ptr addrspace(271) %208, align 1, !dbg !2645
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 98, !dbg !2646
  store i8 %195, ptr addrspace(271) %209, align 2, !dbg !2647
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 99, !dbg !2648
  store i8 %197, ptr addrspace(271) %210, align 1, !dbg !2649
  %211 = load float, ptr %40, align 8, !dbg !2650
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 100, !dbg !2651
  store float %211, ptr addrspace(271) %212, align 4, !dbg !2652
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 120, !dbg !2653
  store i8 %191, ptr addrspace(271) %213, align 8, !dbg !2654
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 121, !dbg !2655
  store i8 %193, ptr addrspace(271) %214, align 1, !dbg !2656
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 122, !dbg !2657
  store i8 %195, ptr addrspace(271) %215, align 2, !dbg !2658
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 123, !dbg !2659
  store i8 %197, ptr addrspace(271) %216, align 1, !dbg !2660
  %217 = load float, ptr %42, align 8, !dbg !2661
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 124, !dbg !2662
  store float %217, ptr addrspace(271) %218, align 4, !dbg !2663
  %219 = load float, ptr %8, align 16, !dbg !2664
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 56, !dbg !2665
  store float %219, ptr addrspace(271) %220, align 8, !dbg !2666
  %221 = load float, ptr %43, align 4, !dbg !2667
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 60, !dbg !2668
  store float %221, ptr addrspace(271) %222, align 4, !dbg !2669
  %223 = load float, ptr %37, align 16, !dbg !2670
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 80, !dbg !2671
  store float %223, ptr addrspace(271) %224, align 8, !dbg !2672
  %225 = load float, ptr %44, align 4, !dbg !2673
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 84, !dbg !2674
  store float %225, ptr addrspace(271) %226, align 4, !dbg !2675
  %227 = load float, ptr %39, align 16, !dbg !2676
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 104, !dbg !2677
  store float %227, ptr addrspace(271) %228, align 8, !dbg !2678
  %229 = load float, ptr %45, align 4, !dbg !2679
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 108, !dbg !2680
  store float %229, ptr addrspace(271) %230, align 4, !dbg !2681
  %231 = load float, ptr %41, align 16, !dbg !2682
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 128, !dbg !2683
  store float %231, ptr addrspace(271) %232, align 8, !dbg !2684
  %233 = load float, ptr %46, align 4, !dbg !2685
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 132, !dbg !2686
  store float %233, ptr addrspace(271) %234, align 4, !dbg !2687
  %235 = load i32, ptr %11, align 16, !dbg !2688
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 64, !dbg !2689
  %237 = load i64, ptr addrspace(271) %236, align 8, !dbg !2690
  %238 = and i32 %235, 65535, !dbg !2690
  %239 = zext nneg i32 %238 to i64, !dbg !2690
  %240 = and i64 %237, -65536, !dbg !2690
  %241 = or disjoint i64 %240, %239, !dbg !2691
  store i64 %241, ptr addrspace(271) %236, align 8, !dbg !2692
  %242 = load i32, ptr %47, align 4, !dbg !2693
  %243 = shl i32 %242, 16, !dbg !2694
  %244 = zext i32 %243 to i64, !dbg !2694
  %245 = and i64 %241, -4294901761, !dbg !2694
  %246 = or disjoint i64 %245, %244, !dbg !2695
  store i64 %246, ptr addrspace(271) %236, align 8, !dbg !2696
  %247 = load i32, ptr %48, align 8, !dbg !2697
  %248 = and i32 %247, 16777215, !dbg !2698
  %249 = zext nneg i32 %248 to i64, !dbg !2698
  %250 = shl nuw nsw i64 %249, 32, !dbg !2698
  %251 = and i64 %246, 4294967295, !dbg !2698
  %252 = or disjoint i64 %250, %251, !dbg !2699
  %253 = or disjoint i64 %252, -72057594037927936, !dbg !2700
  store i64 %253, ptr addrspace(271) %236, align 8, !dbg !2701
  %254 = load i32, ptr %49, align 16, !dbg !2702
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 88, !dbg !2703
  %256 = load i64, ptr addrspace(271) %255, align 8, !dbg !2704
  %257 = and i32 %254, 65535, !dbg !2704
  %258 = zext nneg i32 %257 to i64, !dbg !2704
  %259 = and i64 %256, -65536, !dbg !2704
  %260 = or disjoint i64 %259, %258, !dbg !2705
  store i64 %260, ptr addrspace(271) %255, align 8, !dbg !2706
  %261 = load i32, ptr %50, align 4, !dbg !2707
  %262 = shl i32 %261, 16, !dbg !2708
  %263 = zext i32 %262 to i64, !dbg !2708
  %264 = and i64 %260, -4294901761, !dbg !2708
  %265 = or disjoint i64 %264, %263, !dbg !2709
  store i64 %265, ptr addrspace(271) %255, align 8, !dbg !2710
  %266 = load i32, ptr %51, align 8, !dbg !2711
  %267 = and i32 %266, 16777215, !dbg !2712
  %268 = zext nneg i32 %267 to i64, !dbg !2712
  %269 = shl nuw nsw i64 %268, 32, !dbg !2712
  %270 = and i64 %265, 4294967295, !dbg !2712
  %271 = or disjoint i64 %269, %270, !dbg !2713
  %272 = or disjoint i64 %271, -72057594037927936, !dbg !2714
  store i64 %272, ptr addrspace(271) %255, align 8, !dbg !2715
  %273 = load i32, ptr %52, align 16, !dbg !2716
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 112, !dbg !2717
  %275 = load i64, ptr addrspace(271) %274, align 8, !dbg !2718
  %276 = and i32 %273, 65535, !dbg !2718
  %277 = zext nneg i32 %276 to i64, !dbg !2718
  %278 = and i64 %275, -65536, !dbg !2718
  %279 = or disjoint i64 %278, %277, !dbg !2719
  store i64 %279, ptr addrspace(271) %274, align 8, !dbg !2720
  %280 = load i32, ptr %53, align 4, !dbg !2721
  %281 = shl i32 %280, 16, !dbg !2722
  %282 = zext i32 %281 to i64, !dbg !2722
  %283 = and i64 %279, -4294901761, !dbg !2722
  %284 = or disjoint i64 %283, %282, !dbg !2723
  store i64 %284, ptr addrspace(271) %274, align 8, !dbg !2724
  %285 = load i32, ptr %54, align 8, !dbg !2725
  %286 = and i32 %285, 16777215, !dbg !2726
  %287 = zext nneg i32 %286 to i64, !dbg !2726
  %288 = shl nuw nsw i64 %287, 32, !dbg !2726
  %289 = and i64 %284, 4294967295, !dbg !2726
  %290 = or disjoint i64 %288, %289, !dbg !2727
  %291 = or disjoint i64 %290, -72057594037927936, !dbg !2728
  store i64 %291, ptr addrspace(271) %274, align 8, !dbg !2729
  %292 = load i32, ptr %55, align 16, !dbg !2730
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 136, !dbg !2731
  %294 = load i64, ptr addrspace(271) %293, align 8, !dbg !2732
  %295 = and i32 %292, 65535, !dbg !2732
  %296 = zext nneg i32 %295 to i64, !dbg !2732
  %297 = and i64 %294, -65536, !dbg !2732
  %298 = or disjoint i64 %297, %296, !dbg !2733
  store i64 %298, ptr addrspace(271) %293, align 8, !dbg !2734
  %299 = load i32, ptr %56, align 4, !dbg !2735
  %300 = shl i32 %299, 16, !dbg !2736
  %301 = zext i32 %300 to i64, !dbg !2736
  %302 = and i64 %298, -4294901761, !dbg !2736
  %303 = or disjoint i64 %302, %301, !dbg !2737
  store i64 %303, ptr addrspace(271) %293, align 8, !dbg !2738
  %304 = load i32, ptr %57, align 8, !dbg !2739
  %305 = and i32 %304, 16777215, !dbg !2740
  %306 = zext nneg i32 %305 to i64, !dbg !2740
  %307 = shl nuw nsw i64 %306, 32, !dbg !2740
  %308 = and i64 %303, 4294967295, !dbg !2740
  %309 = or disjoint i64 %307, %308, !dbg !2741
  %310 = or disjoint i64 %309, -72057594037927936, !dbg !2742
  store i64 %310, ptr addrspace(271) %293, align 8, !dbg !2743
  %311 = load i32, ptr addrspace(271) %61, align 16, !dbg !2744
  %312 = and i32 %311, 32, !dbg !2746
  %313 = icmp eq i32 %312, 0, !dbg !2747
  br i1 %313, label %316, label %314, !dbg !2748

314:                                              ; preds = %175
  %315 = load i64, ptr addrspace(271) %27, align 8, !dbg !2749
  br label %328, !dbg !2751

316:                                              ; preds = %175
  %317 = load i32, ptr %0, align 16, !dbg !2752
  %318 = and i32 %317, 32, !dbg !2754
  %319 = icmp eq i32 %318, 0, !dbg !2755
  br i1 %319, label %326, label %320, !dbg !2756

320:                                              ; preds = %316
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 6, !dbg !2757
  %322 = load i8, ptr addrspace(271) %321, align 2, !dbg !2757
  %323 = zext i8 %322 to i64, !dbg !2759
  %324 = getelementptr i64, ptr %58, i64 %323, !dbg !2760
  %325 = load i64, ptr %324, align 8, !dbg !2761
  br label %328, !dbg !2762

326:                                              ; preds = %316
  %327 = load i64, ptr %59, align 16, !dbg !2763
  br label %328

328:                                              ; preds = %320, %326, %314
  %329 = phi i64 [ %325, %320 ], [ %327, %326 ], [ %315, %314 ]
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 40, !dbg !2765
  store i64 %329, ptr addrspace(271) %330, align 8, !dbg !2765
  %331 = load i32, ptr %48, align 8, !dbg !2766
  %332 = load i32, ptr %51, align 8, !dbg !2767
  %333 = add nsw i32 %332, %331, !dbg !2768
  %334 = load i32, ptr %54, align 8, !dbg !2769
  %335 = add nsw i32 %333, %334, !dbg !2770
  %336 = load i32, ptr %57, align 8, !dbg !2771
  %337 = add nsw i32 %335, %336, !dbg !2772
  %338 = ashr i32 %337, 10, !dbg !2773
    #dbg_value(i32 %338, !2426, !DIExpression(), !2434)
  %339 = load i8, ptr addrspace(271) %62, align 1, !dbg !2774
  %340 = zext i8 %339 to i32, !dbg !2776
  %341 = call i32 @BtlCharApi_IsCircleDash(i32 noundef %340) #9, !dbg !2777
  %342 = icmp eq i32 %341, 0, !dbg !2778
  br i1 %342, label %359, label %343, !dbg !2779

343:                                              ; preds = %328
    #dbg_value(ptr poison, !2780, !DIExpression(), !2795)
    #dbg_value(i32 %338, !2786, !DIExpression(), !2795)
    #dbg_value(i32 poison, !2787, !DIExpression(), !2795)
  %344 = icmp slt i32 %338, 0, !dbg !2798
  br i1 %344, label %345, label %347, !dbg !2800

345:                                              ; preds = %343
  %346 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2801
    #dbg_value(ptr addrspace(271) %355, !2788, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2795)
  br label %354, !dbg !2803

347:                                              ; preds = %343
  %348 = icmp samesign ugt i32 %338, 4095, !dbg !2804
  %349 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2806
    #dbg_value(ptr addrspace(271) %355, !2788, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2795)
  br i1 %348, label %350, label %352, !dbg !2807

350:                                              ; preds = %347
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 65520, !dbg !2808
  br label %354, !dbg !2810

352:                                              ; preds = %347
  %353 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %349, i32 %338, !dbg !2811
  br label %354

354:                                              ; preds = %345, %350, %352
  %355 = phi ptr addrspace(271) [ %351, %350 ], [ %353, %352 ], [ %346, %345 ]
    #dbg_value(i32 1, !2787, !DIExpression(), !2795)
    #dbg_value(ptr addrspace(271) %355, !2788, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2795)
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %355, i32 12, !dbg !2813
  %357 = load ptr addrspace(271), ptr addrspace(271) %356, align 4, !dbg !2813
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %357, i32 4, !dbg !2814
  store ptr addrspace(271) %172, ptr addrspace(271) %358, align 4, !dbg !2815
  store ptr addrspace(271) %172, ptr addrspace(271) %356, align 4, !dbg !2816
  br label %401, !dbg !2817

359:                                              ; preds = %328
  %360 = call i32 @BtlScene_GetStageFlag() #9, !dbg !2818
  %361 = icmp eq i32 %360, 0, !dbg !2820
  br i1 %361, label %378, label %362, !dbg !2821

362:                                              ; preds = %359
    #dbg_value(ptr poison, !2780, !DIExpression(), !2822)
    #dbg_value(i32 %338, !2786, !DIExpression(), !2822)
    #dbg_value(i32 poison, !2787, !DIExpression(), !2822)
  %363 = icmp slt i32 %338, 0, !dbg !2825
  br i1 %363, label %364, label %366, !dbg !2826

364:                                              ; preds = %362
  %365 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2827
    #dbg_value(ptr addrspace(271) %374, !2788, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2822)
  br label %373, !dbg !2828

366:                                              ; preds = %362
  %367 = icmp samesign ugt i32 %338, 4095, !dbg !2829
  %368 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2830
    #dbg_value(ptr addrspace(271) %374, !2788, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2822)
  br i1 %367, label %369, label %371, !dbg !2831

369:                                              ; preds = %366
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 65520, !dbg !2832
  br label %373, !dbg !2833

371:                                              ; preds = %366
  %372 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %368, i32 %338, !dbg !2834
  br label %373

373:                                              ; preds = %364, %369, %371
  %374 = phi ptr addrspace(271) [ %370, %369 ], [ %372, %371 ], [ %365, %364 ]
    #dbg_value(i32 1, !2787, !DIExpression(), !2822)
    #dbg_value(ptr addrspace(271) %374, !2788, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2822)
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %374, i32 12, !dbg !2835
  %376 = load ptr addrspace(271), ptr addrspace(271) %375, align 4, !dbg !2835
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 4, !dbg !2836
  store ptr addrspace(271) %172, ptr addrspace(271) %377, align 4, !dbg !2837
  store ptr addrspace(271) %172, ptr addrspace(271) %375, align 4, !dbg !2838
  br label %401, !dbg !2839

378:                                              ; preds = %359
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 12, !dbg !2840
  %380 = load i8, ptr addrspace(271) %379, align 4, !dbg !2840
  %381 = zext i8 %380 to i32, !dbg !2842
    #dbg_value(ptr poison, !2780, !DIExpression(), !2843)
    #dbg_value(i32 %338, !2786, !DIExpression(), !2843)
    #dbg_value(i32 poison, !2787, !DIExpression(), !2843)
  %382 = icmp slt i32 %338, 0, !dbg !2845
  br i1 %382, label %383, label %385, !dbg !2846

383:                                              ; preds = %378
  %384 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2847
    #dbg_value(ptr addrspace(271) %397, !2788, !DIExpression(), !2843)
  br label %392, !dbg !2848

385:                                              ; preds = %378
  %386 = icmp samesign ugt i32 %338, 4095, !dbg !2849
  %387 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2850
    #dbg_value(ptr addrspace(271) %397, !2788, !DIExpression(), !2843)
  br i1 %386, label %388, label %390, !dbg !2851

388:                                              ; preds = %385
  %389 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 65520, !dbg !2852
  br label %392, !dbg !2853

390:                                              ; preds = %385
  %391 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %387, i32 %338, !dbg !2854
  br label %392

392:                                              ; preds = %383, %388, %390
  %393 = phi ptr addrspace(271) [ %389, %388 ], [ %391, %390 ], [ %384, %383 ]
  %394 = icmp ugt i8 %380, 1, !dbg !2855
  %395 = add nsw i32 %381, -2
  %396 = select i1 %394, i32 %395, i32 %381, !dbg !2857
    #dbg_value(i32 %396, !2787, !DIExpression(), !2843)
  %397 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %393, i32 %396, !dbg !2858
    #dbg_value(ptr addrspace(271) %397, !2788, !DIExpression(), !2843)
  %398 = getelementptr inbounds nuw i8, ptr addrspace(271) %397, i32 4, !dbg !2859
  %399 = load ptr addrspace(271), ptr addrspace(271) %398, align 4, !dbg !2859
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 4, !dbg !2860
  store ptr addrspace(271) %172, ptr addrspace(271) %400, align 4, !dbg !2861
  store ptr addrspace(271) %172, ptr addrspace(271) %398, align 4, !dbg !2862
  br label %401

401:                                              ; preds = %130, %126, %121, %354, %392, %373, %66, %60
    #dbg_label(!2431, !2863)
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 176, !dbg !2864
    #dbg_value(ptr addrspace(271) %402, !2419, !DIExpression(), !2434)
  %403 = load ptr addrspace(271), ptr addrspace(271) %402, align 4, !dbg !2483
  %404 = icmp eq ptr addrspace(271) %403, null, !dbg !2865
  br i1 %404, label %405, label %60, !dbg !2866, !llvm.loop !2867

405:                                              ; preds = %162, %401, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #8, !dbg !2870
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #8, !dbg !2870
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !2870
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !2870
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !2870
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !2870
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !2870
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !2870
  ret void, !dbg !2871
}

; Function Attrs: noimplicitfloat
declare !dbg !2872 dso_local i32 @Vu0Cur_ProjectPoint(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2876 dso_local i32 @BtlCharApi_IsCircleDash(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2877 dso_local i32 @BtlScene_GetStageFlag() local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.umin.i8(i8, i8) #7

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!92, !93, !94, !95, !96, !97, !98}
!llvm.ident = !{!99}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_p_b.c", directory: "/src")
!2 = !{!3, !6, !28, !13, !30, !32, !44, !76, !77}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPGlowDirView", file: !8, line: 160, baseType: !9)
!8 = !DIFile(filename: "src/battle/eft_p_b.c", directory: "/src")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPGlowDirView", file: !8, line: 157, size: 5376, elements: !10)
!10 = !{!11, !17}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !9, file: !8, line: 158, baseType: !12, size: 2816)
!12 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 2816, elements: !15)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !14)
!14 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!15 = !{!16}
!16 = !DISubrange(count: 352)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !9, file: !8, line: 159, baseType: !18, size: 2560, offset: 2816)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 2560, elements: !26)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPVecU", file: !8, line: 156, baseType: !20)
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPVecU", file: !8, line: 151, size: 128, elements: !21)
!21 = !{!22, !23, !24, !25}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !20, file: !8, line: 152, baseType: !3, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !20, file: !8, line: 153, baseType: !3, size: 32, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !20, file: !8, line: 154, baseType: !3, size: 32, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !20, file: !8, line: 155, baseType: !3, size: 32, offset: 96)
!26 = !{!27}
!27 = !DISubrange(count: 20)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !29)
!29 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !31)
!31 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPGlowColorView", file: !8, line: 568, baseType: !34)
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPGlowColorView", file: !8, line: 565, size: 5376, elements: !35)
!35 = !{!36, !40}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !34, file: !8, line: 566, baseType: !37, size: 4864)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 4864, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 608)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !34, file: !8, line: 567, baseType: !41, size: 512, offset: 4864)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 512, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 4)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPQuadPkt", file: !8, line: 105, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPQuadPkt", file: !8, line: 95, size: 1152, elements: !47)
!47 = !{!48, !49, !50, !51, !52, !55, !56, !57, !58}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !46, file: !8, line: 96, baseType: !28, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !46, file: !8, line: 97, baseType: !28, size: 32, offset: 32)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !46, file: !8, line: 98, baseType: !28, size: 32, offset: 64)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !46, file: !8, line: 99, baseType: !28, size: 32, offset: 96)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !46, file: !8, line: 100, baseType: !53, size: 64, offset: 128)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !54)
!54 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !46, file: !8, line: 101, baseType: !53, size: 64, offset: 192)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !46, file: !8, line: 102, baseType: !53, size: 64, offset: 256)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !46, file: !8, line: 103, baseType: !53, size: 64, offset: 320)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !46, file: !8, line: 104, baseType: !59, size: 768, offset: 384)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 768, elements: !42)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPGsVtx", file: !8, line: 92, baseType: !61)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPGsVtx", file: !8, line: 86, size: 192, elements: !62)
!62 = !{!63, !65, !66, !67, !68}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !61, file: !8, line: 87, baseType: !64, size: 32)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 32, elements: !42)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !61, file: !8, line: 88, baseType: !3, size: 32, offset: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !61, file: !8, line: 89, baseType: !3, size: 32, offset: 64)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !61, file: !8, line: 90, baseType: !3, size: 32, offset: 96)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !61, file: !8, line: 91, baseType: !69, size: 64, offset: 128)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPXyzf", file: !8, line: 84, baseType: !70)
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPXyzf", file: !8, line: 79, size: 64, elements: !71)
!71 = !{!72, !73, !74, !75}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !70, file: !8, line: 80, baseType: !53, size: 16, flags: DIFlagBitField, extraData: i64 0)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !70, file: !8, line: 81, baseType: !53, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !70, file: !8, line: 82, baseType: !53, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !70, file: !8, line: 83, baseType: !53, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !79, line: 24, baseType: !80)
!79 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!80 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !79, line: 19, size: 128, elements: !81)
!81 = !{!82, !85, !86, !88}
!82 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !80, file: !79, line: 20, baseType: !83, size: 16)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !84)
!84 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !80, file: !79, line: 21, baseType: !83, size: 16, offset: 16)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !80, file: !79, line: 22, baseType: !87, size: 32, offset: 32)
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !80, file: !79, line: 23, baseType: !89, size: 64, offset: 64)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 64, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 2)
!92 = !{i32 7, !"Dwarf Version", i32 4}
!93 = !{i32 2, !"Debug Info Version", i32 3}
!94 = !{i32 1, !"wchar_size", i32 2}
!95 = !{i32 8, !"PIC Level", i32 2}
!96 = !{i32 7, !"uwtable", i32 2}
!97 = !{i32 1, !"MaxTLSAlign", i32 65536}
!98 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!99 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!100 = distinct !DISubprogram(name: "EftGlow_Spline3", scope: !8, file: !8, line: 126, type: !101, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !117, keyInstructions: true)
!101 = !DISubroutineType(types: !102)
!102 = !{null, !103, !103, !3}
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPVec", file: !105, line: 22, baseType: !106)
!105 = !DIFile(filename: "include/battle/eft_p.h", directory: "/src")
!106 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftPVec", file: !105, line: 14, size: 128, align: 128, elements: !107)
!107 = !{!108, !115}
!108 = !DIDerivedType(tag: DW_TAG_member, scope: !106, file: !105, line: 15, baseType: !109, size: 128)
!109 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !106, file: !105, line: 15, size: 128, elements: !110)
!110 = !{!111, !112, !113, !114}
!111 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !109, file: !105, line: 16, baseType: !3, size: 32)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !109, file: !105, line: 17, baseType: !3, size: 32, offset: 32)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !109, file: !105, line: 18, baseType: !3, size: 32, offset: 64)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !109, file: !105, line: 19, baseType: !3, size: 32, offset: 96)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !106, file: !105, line: 21, baseType: !116, size: 128)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 128, elements: !42)
!117 = !{!118, !119, !120, !121, !127, !128}
!118 = !DILocalVariable(name: "out", arg: 1, scope: !100, file: !8, line: 126, type: !103)
!119 = !DILocalVariable(name: "p", arg: 2, scope: !100, file: !8, line: 126, type: !103)
!120 = !DILocalVariable(name: "t", arg: 3, scope: !100, file: !8, line: 126, type: !3)
!121 = !DILocalVariable(name: "basis", scope: !100, file: !8, line: 127, type: !122)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPMtx", file: !105, line: 247, baseType: !123)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPMtx", file: !105, line: 245, size: 512, elements: !124)
!124 = !{!125}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !123, file: !105, line: 246, baseType: !126, size: 512, align: 128)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 512, align: 128, elements: !42)
!127 = !DILocalVariable(name: "pts", scope: !100, file: !8, line: 128, type: !122)
!128 = !DILocalVariable(name: "tv", scope: !100, file: !8, line: 129, type: !104)
!129 = distinct !DIAssignID()
!130 = !DILocation(line: 0, scope: !100)
!131 = distinct !DIAssignID()
!132 = distinct !DIAssignID()
!133 = !DILocation(line: 127, column: 5, scope: !100)
!134 = !DILocation(line: 128, column: 5, scope: !100)
!135 = !DILocation(line: 129, column: 5, scope: !100)
!136 = !DILocation(line: 131, column: 5, scope: !100)
!137 = !DILocation(line: 132, column: 15, scope: !100)
!138 = !DILocation(line: 132, column: 5, scope: !100)
!139 = !DILocation(line: 133, column: 15, scope: !100)
!140 = !DILocation(line: 133, column: 5, scope: !100)
!141 = !DILocation(line: 134, column: 15, scope: !100)
!142 = !DILocation(line: 134, column: 5, scope: !100)
!143 = !DILocation(line: 135, column: 5, scope: !100)
!144 = !DILocation(line: 136, column: 15, scope: !100)
!145 = !DILocation(line: 136, column: 32, scope: !100)
!146 = !DILocation(line: 136, column: 40, scope: !100)
!147 = !DILocation(line: 136, column: 48, scope: !100)
!148 = !DILocation(line: 136, column: 56, scope: !100)
!149 = !DILocation(line: 136, column: 5, scope: !100)
!150 = !DILocation(line: 137, column: 15, scope: !100)
!151 = !DILocation(line: 137, column: 27, scope: !100)
!152 = !DILocation(line: 137, column: 32, scope: !100)
!153 = !DILocation(line: 137, column: 40, scope: !100)
!154 = !DILocation(line: 137, column: 48, scope: !100)
!155 = !DILocation(line: 137, column: 56, scope: !100)
!156 = !DILocation(line: 137, column: 5, scope: !100)
!157 = !DILocation(line: 138, column: 15, scope: !100)
!158 = !DILocation(line: 138, column: 27, scope: !100)
!159 = !DILocation(line: 138, column: 32, scope: !100)
!160 = !DILocation(line: 138, column: 40, scope: !100)
!161 = !DILocation(line: 138, column: 48, scope: !100)
!162 = !DILocation(line: 138, column: 56, scope: !100)
!163 = !DILocation(line: 138, column: 5, scope: !100)
!164 = !DILocation(line: 139, column: 21, scope: !100)
!165 = !DILocation(line: 139, column: 25, scope: !100)
!166 = !DILocation(line: 139, column: 5, scope: !100)
!167 = !DILocation(line: 140, column: 5, scope: !100)
!168 = !DILocation(line: 141, column: 5, scope: !100)
!169 = !DILocation(line: 142, column: 5, scope: !100)
!170 = !DILocation(line: 143, column: 10, scope: !100)
!171 = !DILocation(line: 143, column: 12, scope: !100, atomGroup: 1, atomRank: 1)
!172 = !DILocation(line: 144, column: 1, scope: !100)
!173 = !DILocation(line: 144, column: 1, scope: !100, atomGroup: 2, atomRank: 1)
!174 = !DISubprogram(name: "Vec4_Set", scope: !8, file: !8, line: 39, type: !175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!175 = !DISubroutineType(types: !176)
!176 = !{null, !103, !3, !3, !3, !3}
!177 = !DISubprogram(name: "Mtx_MulVec4", scope: !8, file: !8, line: 49, type: !178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!178 = !DISubroutineType(types: !179)
!179 = !{null, !103, !180, !103}
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!181 = !DISubprogram(name: "Vec4_Div", scope: !8, file: !8, line: 55, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!182 = distinct !DISubprogram(name: "EftGlow_BuildTables", scope: !8, file: !8, line: 164, type: !183, scopeLine: 164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !185, keyInstructions: true)
!183 = !DISubroutineType(types: !184)
!184 = !{null}
!185 = !{!186, !190, !191, !192, !194, !195, !196, !197, !198, !199}
!186 = !DILocalVariable(name: "pts", scope: !182, file: !8, line: 165, type: !187)
!187 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 1664, align: 128, elements: !188)
!188 = !{!189}
!189 = !DISubrange(count: 13)
!190 = !DILocalVariable(name: "win", scope: !182, file: !8, line: 166, type: !126)
!191 = !DILocalVariable(name: "v", scope: !182, file: !8, line: 167, type: !104)
!192 = !DILocalVariable(name: "tbl", scope: !182, file: !8, line: 168, type: !193)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 640, elements: !26)
!194 = !DILocalVariable(name: "yMin", scope: !182, file: !8, line: 169, type: !3)
!195 = !DILocalVariable(name: "yRange", scope: !182, file: !8, line: 170, type: !3)
!196 = !DILocalVariable(name: "zMin", scope: !182, file: !8, line: 171, type: !3)
!197 = !DILocalVariable(name: "zRange", scope: !182, file: !8, line: 172, type: !3)
!198 = !DILocalVariable(name: "i", scope: !182, file: !8, line: 173, type: !30)
!199 = !DILocalVariable(name: "j", scope: !182, file: !8, line: 174, type: !30)
!200 = distinct !DIAssignID()
!201 = !DILocation(line: 0, scope: !182)
!202 = distinct !DIAssignID()
!203 = distinct !DIAssignID()
!204 = distinct !DIAssignID()
!205 = !DILocation(line: 165, column: 5, scope: !182)
!206 = !DILocation(line: 166, column: 5, scope: !182)
!207 = !DILocation(line: 167, column: 5, scope: !182)
!208 = !DILocation(line: 168, column: 5, scope: !182)
!209 = !DILocation(line: 177, column: 30, scope: !210)
!210 = distinct !DILexicalBlock(scope: !211, file: !8, line: 176, column: 30)
!211 = distinct !DILexicalBlock(scope: !182, file: !8, line: 176, column: 5)
!212 = !DILocation(line: 177, column: 43, scope: !210)
!213 = !DILocation(line: 177, column: 29, scope: !210)
!214 = !DILocation(line: 177, column: 64, scope: !210)
!215 = !DILocation(line: 177, column: 9, scope: !210)
!216 = !DILocation(line: 177, column: 21, scope: !210)
!217 = !DILocation(line: 179, column: 5, scope: !182)
!218 = !DILocation(line: 180, column: 16, scope: !182)
!219 = !DILocation(line: 180, column: 5, scope: !182)
!220 = !DILocation(line: 181, column: 16, scope: !182)
!221 = !DILocation(line: 181, column: 5, scope: !182)
!222 = !DILocation(line: 182, column: 16, scope: !182)
!223 = !DILocation(line: 182, column: 5, scope: !182)
!224 = !DILocation(line: 183, column: 5, scope: !182, atomGroup: 121, atomRank: 1)
!225 = !DILocation(line: 185, column: 13, scope: !226)
!226 = distinct !DILexicalBlock(scope: !227, file: !8, line: 184, column: 33)
!227 = distinct !DILexicalBlock(scope: !228, file: !8, line: 184, column: 9)
!228 = distinct !DILexicalBlock(scope: !229, file: !8, line: 183, column: 30)
!229 = distinct !DILexicalBlock(scope: !182, file: !8, line: 183, column: 5)
!230 = !DILocation(line: 186, column: 24, scope: !226)
!231 = !DILocation(line: 186, column: 34, scope: !226)
!232 = !DILocation(line: 186, column: 23, scope: !226)
!233 = !DILocation(line: 186, column: 13, scope: !226)
!234 = !DILocation(line: 188, column: 9, scope: !228)
!235 = !DILocation(line: 189, column: 9, scope: !228)
!236 = !DILocation(line: 190, column: 9, scope: !228)
!237 = !DILocation(line: 191, column: 29, scope: !228)
!238 = !DILocation(line: 191, column: 9, scope: !228)
!239 = !DILocation(line: 183, column: 26, scope: !229, atomGroup: 18, atomRank: 2)
!240 = !DILocation(line: 183, column: 19, scope: !229, atomGroup: 11, atomRank: 1)
!241 = !DILocation(line: 183, column: 5, scope: !182, atomGroup: 12, atomRank: 1)
!242 = distinct !{!242, !243, !244}
!243 = !DILocation(line: 183, column: 5, scope: !182)
!244 = !DILocation(line: 192, column: 5, scope: !182)
!245 = !DILocation(line: 194, column: 16, scope: !246, atomGroup: 23, atomRank: 1)
!246 = distinct !DILexicalBlock(scope: !247, file: !8, line: 193, column: 29)
!247 = distinct !DILexicalBlock(scope: !182, file: !8, line: 193, column: 5)
!248 = !DILocation(line: 194, column: 9, scope: !246)
!249 = !DILocation(line: 194, column: 16, scope: !246, atomGroup: 167, atomRank: 1)
!250 = !DILocation(line: 194, column: 16, scope: !246, atomGroup: 171, atomRank: 1)
!251 = !DILocation(line: 194, column: 16, scope: !246, atomGroup: 175, atomRank: 1)
!252 = !DILocation(line: 194, column: 16, scope: !246, atomGroup: 179, atomRank: 1)
!253 = !DILocation(line: 194, column: 16, scope: !246, atomGroup: 183, atomRank: 1)
!254 = !DILocation(line: 197, column: 9, scope: !255)
!255 = distinct !DILexicalBlock(scope: !256, file: !8, line: 196, column: 30)
!256 = distinct !DILexicalBlock(scope: !182, file: !8, line: 196, column: 5)
!257 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 29, atomRank: 1)
!258 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 187, atomRank: 1)
!259 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 191, atomRank: 1)
!260 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 195, atomRank: 1)
!261 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 199, atomRank: 1)
!262 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 203, atomRank: 1)
!263 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 207, atomRank: 1)
!264 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 211, atomRank: 1)
!265 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 215, atomRank: 1)
!266 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 219, atomRank: 1)
!267 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 223, atomRank: 1)
!268 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 227, atomRank: 1)
!269 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 231, atomRank: 1)
!270 = !DILocation(line: 197, column: 16, scope: !255, atomGroup: 235, atomRank: 1)
!271 = !DILocation(line: 199, column: 5, scope: !182)
!272 = !DILocation(line: 200, column: 46, scope: !273)
!273 = distinct !DILexicalBlock(scope: !274, file: !8, line: 199, column: 30)
!274 = distinct !DILexicalBlock(scope: !182, file: !8, line: 199, column: 5)
!275 = !DILocation(line: 200, column: 57, scope: !273)
!276 = !DILocation(line: 200, column: 9, scope: !273)
!277 = !DILocation(line: 200, column: 67, scope: !273, atomGroup: 35, atomRank: 1)
!278 = !DILocation(line: 201, column: 88, scope: !273)
!279 = !DILocation(line: 201, column: 95, scope: !273)
!280 = !DILocation(line: 201, column: 86, scope: !273)
!281 = !DILocation(line: 201, column: 105, scope: !273)
!282 = !DILocation(line: 201, column: 121, scope: !273)
!283 = !DILocation(line: 201, column: 70, scope: !273)
!284 = !DILocation(line: 201, column: 69, scope: !273, atomGroup: 36, atomRank: 2)
!285 = !DILocation(line: 201, column: 46, scope: !273)
!286 = !DILocation(line: 201, column: 9, scope: !273)
!287 = !DILocation(line: 201, column: 65, scope: !273)
!288 = !DILocation(line: 201, column: 67, scope: !273, atomGroup: 36, atomRank: 1)
!289 = !DILocation(line: 202, column: 69, scope: !273, atomGroup: 37, atomRank: 2)
!290 = !DILocation(line: 202, column: 46, scope: !273)
!291 = !DILocation(line: 202, column: 9, scope: !273)
!292 = !DILocation(line: 202, column: 65, scope: !273)
!293 = !DILocation(line: 202, column: 67, scope: !273, atomGroup: 37, atomRank: 1)
!294 = !DILocation(line: 203, column: 46, scope: !273)
!295 = !DILocation(line: 203, column: 9, scope: !273)
!296 = !DILocation(line: 203, column: 65, scope: !273)
!297 = !DILocation(line: 203, column: 67, scope: !273, atomGroup: 38, atomRank: 1)
!298 = !DILocation(line: 204, column: 25, scope: !273)
!299 = !DILocation(line: 204, column: 35, scope: !273)
!300 = !DILocation(line: 204, column: 24, scope: !273)
!301 = !DILocation(line: 204, column: 9, scope: !273)
!302 = !DILocation(line: 199, column: 26, scope: !274, atomGroup: 39, atomRank: 2)
!303 = !DILocation(line: 199, column: 19, scope: !274, atomGroup: 33, atomRank: 1)
!304 = !DILocation(line: 199, column: 5, scope: !182, atomGroup: 34, atomRank: 1)
!305 = distinct !{!305, !271, !306}
!306 = !DILocation(line: 205, column: 5, scope: !182)
!307 = !DILocation(line: 206, column: 1, scope: !182)
!308 = !DILocation(line: 206, column: 1, scope: !182, atomGroup: 41, atomRank: 1)
!309 = !DISubprogram(name: "Vec3_Scale", scope: !8, file: !8, line: 44, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!310 = !DISubprogram(name: "Vec4_Copy", scope: !8, file: !8, line: 38, type: !311, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!311 = !DISubroutineType(types: !312)
!312 = !{null, !180, !180}
!313 = !DISubprogram(name: "Port_cosf", scope: !8, file: !8, line: 34, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!314 = !DISubroutineType(types: !315)
!315 = !{!5, !3}
!316 = !DISubprogram(name: "Port_sinf", scope: !8, file: !8, line: 33, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!317 = !DISubprogram(name: "Vec3_Normalize", scope: !8, file: !8, line: 45, type: !318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!318 = !DISubroutineType(types: !319)
!319 = !{null, !103, !103}
!320 = distinct !DISubprogram(name: "EftGlow_GetShapePoint", scope: !8, file: !8, line: 209, type: !321, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !323, keyInstructions: true)
!321 = !DISubroutineType(types: !322)
!322 = !{null, !103, !30, !30, !3}
!323 = !{!324, !325, !326, !327}
!324 = !DILocalVariable(name: "out", arg: 1, scope: !320, file: !8, line: 209, type: !103)
!325 = !DILocalVariable(name: "objId", arg: 2, scope: !320, file: !8, line: 209, type: !30)
!326 = !DILocalVariable(name: "idx", arg: 3, scope: !320, file: !8, line: 209, type: !30)
!327 = !DILocalVariable(name: "scale", arg: 4, scope: !320, file: !8, line: 209, type: !3)
!328 = !DILocation(line: 0, scope: !320)
!329 = !DILocation(line: 210, column: 22, scope: !320)
!330 = !DILocation(line: 210, column: 32, scope: !320)
!331 = !DILocation(line: 210, column: 21, scope: !320)
!332 = !DILocation(line: 210, column: 5, scope: !320)
!333 = !DILocation(line: 211, column: 15, scope: !320)
!334 = !DILocation(line: 211, column: 29, scope: !320)
!335 = !DILocation(line: 211, column: 10, scope: !320)
!336 = !DILocation(line: 211, column: 12, scope: !320)
!337 = !DILocation(line: 211, column: 12, scope: !320, atomGroup: 1, atomRank: 2)
!338 = !DILocation(line: 211, column: 12, scope: !320, atomGroup: 1, atomRank: 1)
!339 = !DILocation(line: 212, column: 10, scope: !320)
!340 = !DILocation(line: 212, column: 12, scope: !320, atomGroup: 2, atomRank: 1)
!341 = !DILocation(line: 213, column: 1, scope: !320, atomGroup: 3, atomRank: 1)
!342 = distinct !DISubprogram(name: "EftGlow_GetShapeDir", scope: !8, file: !8, line: 216, type: !321, scopeLine: 216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !343, keyInstructions: true)
!343 = !{!344, !345, !346, !347}
!344 = !DILocalVariable(name: "out", arg: 1, scope: !342, file: !8, line: 216, type: !103)
!345 = !DILocalVariable(name: "objId", arg: 2, scope: !342, file: !8, line: 216, type: !30)
!346 = !DILocalVariable(name: "idx", arg: 3, scope: !342, file: !8, line: 216, type: !30)
!347 = !DILocalVariable(name: "y", arg: 4, scope: !342, file: !8, line: 216, type: !3)
!348 = !DILocation(line: 0, scope: !342)
!349 = !DILocation(line: 217, column: 21, scope: !342)
!350 = !DILocation(line: 217, column: 31, scope: !342)
!351 = !DILocation(line: 217, column: 20, scope: !342)
!352 = !DILocation(line: 217, column: 5, scope: !342)
!353 = !DILocation(line: 218, column: 10, scope: !342)
!354 = !DILocation(line: 218, column: 12, scope: !342)
!355 = !DILocation(line: 218, column: 12, scope: !342, atomGroup: 1, atomRank: 2)
!356 = !DILocation(line: 218, column: 12, scope: !342, atomGroup: 1, atomRank: 1)
!357 = !DILocation(line: 219, column: 1, scope: !342, atomGroup: 2, atomRank: 1)
!358 = distinct !DISubprogram(name: "EftGlow_CalcFrame", scope: !8, file: !8, line: 225, type: !359, scopeLine: 225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !369, keyInstructions: true)
!359 = !DISubroutineType(types: !360)
!360 = !{null, !361, !30, !30}
!361 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !362, size: 64)
!362 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !363, line: 27, baseType: !364)
!363 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!364 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !363, line: 25, size: 512, elements: !365)
!365 = !{!366}
!366 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !364, file: !363, line: 26, baseType: !367, size: 512)
!367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !368)
!368 = !{!43, !43}
!369 = !{!370, !371, !372, !373, !374, !375}
!370 = !DILocalVariable(name: "m", arg: 1, scope: !358, file: !8, line: 225, type: !361)
!371 = !DILocalVariable(name: "objId", arg: 2, scope: !358, file: !8, line: 225, type: !30)
!372 = !DILocalVariable(name: "kind", arg: 3, scope: !358, file: !8, line: 225, type: !30)
!373 = !DILocalVariable(name: "dir", scope: !358, file: !8, line: 226, type: !104)
!374 = !DILocalVariable(name: "a", scope: !358, file: !8, line: 227, type: !104)
!375 = !DILocalVariable(name: "rot", scope: !358, file: !8, line: 228, type: !104)
!376 = distinct !DIAssignID()
!377 = !DILocation(line: 0, scope: !358)
!378 = distinct !DIAssignID()
!379 = distinct !DIAssignID()
!380 = !DILocation(line: 226, column: 5, scope: !358)
!381 = !DILocation(line: 227, column: 5, scope: !358)
!382 = !DILocation(line: 228, column: 5, scope: !358)
!383 = !DILocation(line: 230, column: 5, scope: !358)
!384 = !DILocation(line: 231, column: 14, scope: !385, atomGroup: 1, atomRank: 2)
!385 = distinct !DILexicalBlock(scope: !358, file: !8, line: 231, column: 9)
!386 = !DILocation(line: 231, column: 14, scope: !385, atomGroup: 1, atomRank: 1)
!387 = !DILocation(line: 232, column: 9, scope: !388)
!388 = distinct !DILexicalBlock(scope: !385, file: !8, line: 231, column: 20)
!389 = !DILocation(line: 233, column: 18, scope: !390, atomGroup: 2, atomRank: 1)
!390 = distinct !DILexicalBlock(scope: !388, file: !8, line: 233, column: 13)
!391 = distinct !DIAssignID()
!392 = !DILocation(line: 237, column: 9, scope: !393)
!393 = distinct !DILexicalBlock(scope: !394, file: !8, line: 235, column: 31)
!394 = distinct !DILexicalBlock(scope: !390, file: !8, line: 235, column: 20)
!395 = !DILocation(line: 0, scope: !390)
!396 = !DILocation(line: 238, column: 9, scope: !388)
!397 = !DILocation(line: 239, column: 32, scope: !388)
!398 = !DILocation(line: 239, column: 17, scope: !388, atomGroup: 6, atomRank: 2)
!399 = !DILocation(line: 239, column: 15, scope: !388, atomGroup: 6, atomRank: 1)
!400 = distinct !DIAssignID()
!401 = !DILocation(line: 240, column: 9, scope: !388)
!402 = !DILocation(line: 241, column: 9, scope: !388)
!403 = !DILocation(line: 242, column: 13, scope: !388)
!404 = !DILocation(line: 242, column: 15, scope: !388)
!405 = !DILocation(line: 242, column: 15, scope: !388, atomGroup: 7, atomRank: 2)
!406 = distinct !DIAssignID()
!407 = !DILocation(line: 243, column: 19, scope: !408, atomGroup: 8, atomRank: 2)
!408 = distinct !DILexicalBlock(scope: !388, file: !8, line: 243, column: 13)
!409 = !DILocation(line: 243, column: 19, scope: !408, atomGroup: 8, atomRank: 1)
!410 = !DILocation(line: 0, scope: !388)
!411 = !DILocation(line: 247, column: 5, scope: !388)
!412 = !DILocation(line: 248, column: 9, scope: !413)
!413 = distinct !DILexicalBlock(scope: !385, file: !8, line: 247, column: 12)
!414 = !DILocation(line: 249, column: 9, scope: !413)
!415 = !DILocation(line: 250, column: 9, scope: !413)
!416 = !DILocation(line: 251, column: 9, scope: !413)
!417 = !DILocation(line: 252, column: 33, scope: !413)
!418 = !DILocation(line: 252, column: 28, scope: !413)
!419 = !DILocation(line: 252, column: 17, scope: !413, atomGroup: 10, atomRank: 2)
!420 = distinct !DIAssignID()
!421 = !DILocation(line: 253, column: 33, scope: !413)
!422 = !DILocation(line: 253, column: 40, scope: !413)
!423 = !DILocation(line: 253, column: 17, scope: !413, atomGroup: 11, atomRank: 2)
!424 = distinct !DIAssignID()
!425 = !DILocation(line: 254, column: 9, scope: !413)
!426 = !DILocation(line: 0, scope: !385)
!427 = !DILocation(line: 257, column: 1, scope: !358)
!428 = !DILocation(line: 257, column: 1, scope: !358, atomGroup: 12, atomRank: 1)
!429 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !8, file: !8, line: 48, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!430 = !DISubroutineType(types: !431)
!431 = !{null, !361}
!432 = !DISubprogram(name: "BtlCharApi_GetDir", scope: !8, file: !8, line: 60, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = !DISubroutineType(types: !434)
!434 = !{null, !30, !103}
!435 = !DISubprogram(name: "BtlCharApi_GetFallSpeed", scope: !8, file: !8, line: 63, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = !DISubroutineType(types: !437)
!437 = !{!3, !30}
!438 = !DISubprogram(name: "Port_asinf", scope: !8, file: !8, line: 35, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!439 = !DISubprogram(name: "Mtx_RotateX", scope: !8, file: !8, line: 52, type: !440, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!440 = !DISubroutineType(types: !441)
!441 = !{null, !361, !361, !3}
!442 = !DISubprogram(name: "BtlCharApi_GetRot", scope: !8, file: !8, line: 61, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!443 = !DISubprogram(name: "Mtx_RotateY", scope: !8, file: !8, line: 53, type: !440, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!444 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !8, file: !8, line: 59, type: !445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!445 = !DISubroutineType(types: !446)
!446 = !{null, !30, !30, !103}
!447 = !DISubprogram(name: "Vec3_Sub", scope: !8, file: !8, line: 43, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!448 = !DISubroutineType(types: !449)
!449 = !{null, !103, !103, !103}
!450 = !DISubprogram(name: "Port_atan2f", scope: !8, file: !8, line: 36, type: !451, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!451 = !DISubroutineType(types: !452)
!452 = !{!5, !3, !3}
!453 = distinct !DISubprogram(name: "EftGlow_CalcDrift", scope: !8, file: !8, line: 261, type: !454, scopeLine: 261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !456, keyInstructions: true)
!454 = !DISubroutineType(types: !455)
!455 = !{null, !103, !30}
!456 = !{!457, !458, !459, !460, !461, !462}
!457 = !DILocalVariable(name: "out", arg: 1, scope: !453, file: !8, line: 261, type: !103)
!458 = !DILocalVariable(name: "objId", arg: 2, scope: !453, file: !8, line: 261, type: !30)
!459 = !DILocalVariable(name: "a", scope: !453, file: !8, line: 262, type: !104)
!460 = !DILocalVariable(name: "b", scope: !453, file: !8, line: 263, type: !104)
!461 = !DILocalVariable(name: "d", scope: !453, file: !8, line: 264, type: !104)
!462 = !DILocalVariable(name: "s", scope: !453, file: !8, line: 265, type: !3)
!463 = distinct !DIAssignID()
!464 = !DILocation(line: 0, scope: !453)
!465 = distinct !DIAssignID()
!466 = distinct !DIAssignID()
!467 = !DILocation(line: 262, column: 5, scope: !453)
!468 = !DILocation(line: 263, column: 5, scope: !453)
!469 = !DILocation(line: 264, column: 5, scope: !453)
!470 = !DILocation(line: 265, column: 13, scope: !453)
!471 = !DILocation(line: 265, column: 27, scope: !453)
!472 = !DILocation(line: 265, column: 53, scope: !453)
!473 = !DILocation(line: 265, column: 71, scope: !453)
!474 = !DILocation(line: 265, column: 66, scope: !453)
!475 = !DILocation(line: 265, column: 83, scope: !453)
!476 = !DILocation(line: 265, column: 63, scope: !453)
!477 = !DILocation(line: 265, column: 37, scope: !453, atomGroup: 1, atomRank: 2)
!478 = !DILocation(line: 267, column: 5, scope: !453)
!479 = !DILocation(line: 268, column: 7, scope: !453)
!480 = !DILocation(line: 268, column: 9, scope: !453, atomGroup: 2, atomRank: 1)
!481 = distinct !DIAssignID()
!482 = !DILocation(line: 269, column: 5, scope: !453)
!483 = !DILocation(line: 270, column: 7, scope: !453)
!484 = !DILocation(line: 270, column: 9, scope: !453, atomGroup: 3, atomRank: 1)
!485 = distinct !DIAssignID()
!486 = !DILocation(line: 271, column: 5, scope: !453)
!487 = !DILocation(line: 272, column: 5, scope: !453)
!488 = !DILocation(line: 273, column: 5, scope: !453)
!489 = !DILocation(line: 274, column: 5, scope: !453)
!490 = !DILocation(line: 275, column: 26, scope: !453)
!491 = !DILocation(line: 275, column: 40, scope: !453)
!492 = !DILocation(line: 275, column: 5, scope: !453)
!493 = !DILocation(line: 276, column: 5, scope: !453)
!494 = !DILocation(line: 277, column: 5, scope: !453)
!495 = !DILocation(line: 278, column: 10, scope: !453)
!496 = !DILocation(line: 278, column: 12, scope: !453, atomGroup: 4, atomRank: 1)
!497 = !DILocation(line: 279, column: 1, scope: !453)
!498 = !DILocation(line: 279, column: 1, scope: !453, atomGroup: 5, atomRank: 1)
!499 = !DISubprogram(name: "Port_Rand", scope: !8, file: !8, line: 32, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!500 = !DISubroutineType(types: !501)
!501 = !{!30}
!502 = !DISubprogram(name: "Vec4_Sub", scope: !8, file: !8, line: 41, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!503 = !DISubprogram(name: "Vec4_Scale", scope: !8, file: !8, line: 42, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!504 = !DISubprogram(name: "BtlCharApi_GetFrameMove", scope: !8, file: !8, line: 62, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!505 = !DISubprogram(name: "Vec4_Clamp", scope: !8, file: !8, line: 56, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!506 = !DISubroutineType(types: !507)
!507 = !{null, !103, !103, !3, !3}
!508 = !DISubprogram(name: "Vec4_Add", scope: !8, file: !8, line: 40, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!509 = distinct !DISubprogram(name: "EftGlow_CalcPartFlags", scope: !8, file: !8, line: 282, type: !510, scopeLine: 282, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !552, keyInstructions: true)
!510 = !DISubroutineType(types: !511)
!511 = !{!30, !512, !30, !30}
!512 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !513, size: 64)
!513 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPGlow", file: !105, line: 286, baseType: !514)
!514 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPGlow", file: !105, line: 258, size: 5888, elements: !515)
!515 = !{!516, !517, !518, !519, !520, !521, !522, !523, !525, !526, !527, !528, !529, !530, !531, !532, !533, !534, !535, !536, !540, !541, !542, !546, !547, !548}
!516 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !514, file: !105, line: 259, baseType: !30, size: 32)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "nodeMask", scope: !514, file: !105, line: 261, baseType: !30, size: 32, offset: 32)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !514, file: !105, line: 262, baseType: !30, size: 32, offset: 64)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !514, file: !105, line: 263, baseType: !30, size: 32, offset: 96)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !514, file: !105, line: 264, baseType: !30, size: 32, offset: 128)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !514, file: !105, line: 265, baseType: !30, size: 32, offset: 160)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !514, file: !105, line: 266, baseType: !30, size: 32, offset: 192)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !514, file: !105, line: 267, baseType: !524, size: 64, offset: 224)
!524 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 64, elements: !90)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "layers", scope: !514, file: !105, line: 268, baseType: !30, size: 32, offset: 288)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !514, file: !105, line: 269, baseType: !30, size: 32, offset: 320)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !514, file: !105, line: 270, baseType: !30, size: 32, offset: 352)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "live", scope: !514, file: !105, line: 271, baseType: !30, size: 32, offset: 384)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !514, file: !105, line: 272, baseType: !30, size: 32, offset: 416)
!530 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !514, file: !105, line: 273, baseType: !3, size: 32, offset: 448)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !514, file: !105, line: 274, baseType: !3, size: 32, offset: 480)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "alphaA", scope: !514, file: !105, line: 275, baseType: !3, size: 32, offset: 512)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "alphaB", scope: !514, file: !105, line: 276, baseType: !3, size: 32, offset: 544)
!534 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !514, file: !105, line: 277, baseType: !3, size: 32, offset: 576)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !514, file: !105, line: 278, baseType: !30, size: 32, offset: 608)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !514, file: !105, line: 279, baseType: !537, size: 2560, offset: 640)
!537 = !DICompositeType(tag: DW_TAG_array_type, baseType: !362, size: 2560, elements: !538)
!538 = !{!539}
!539 = !DISubrange(count: 5)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "colorA", scope: !514, file: !105, line: 280, baseType: !104, size: 128, align: 128, offset: 3200)
!541 = !DIDerivedType(tag: DW_TAG_member, name: "colorB", scope: !514, file: !105, line: 281, baseType: !104, size: 128, align: 128, offset: 3328)
!542 = !DIDerivedType(tag: DW_TAG_member, name: "nodePos", scope: !514, file: !105, line: 282, baseType: !543, size: 1280, align: 128, offset: 3456)
!543 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 1280, align: 128, elements: !544)
!544 = !{!545}
!545 = !DISubrange(count: 10)
!546 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !514, file: !105, line: 283, baseType: !104, size: 128, align: 128, offset: 4736)
!547 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !514, file: !105, line: 284, baseType: !126, size: 512, align: 128, offset: 4864)
!548 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !514, file: !105, line: 285, baseType: !549, size: 512, offset: 5376)
!549 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 512, elements: !550)
!550 = !{!551}
!551 = !DISubrange(count: 8)
!552 = !{!553, !554, !555, !556, !557}
!553 = !DILocalVariable(name: "e", arg: 1, scope: !509, file: !8, line: 282, type: !512)
!554 = !DILocalVariable(name: "pair", arg: 2, scope: !509, file: !8, line: 282, type: !30)
!555 = !DILocalVariable(name: "odd", arg: 3, scope: !509, file: !8, line: 282, type: !30)
!556 = !DILocalVariable(name: "f", scope: !509, file: !8, line: 283, type: !30)
!557 = !DILocalVariable(name: "tex", scope: !509, file: !8, line: 284, type: !30)
!558 = !DILocation(line: 0, scope: !509)
!559 = !DILocation(line: 283, column: 16, scope: !509)
!560 = !DILocation(line: 283, column: 22, scope: !509, atomGroup: 1, atomRank: 2)
!561 = !DILocation(line: 286, column: 9, scope: !562, atomGroup: 3, atomRank: 2)
!562 = distinct !DILexicalBlock(scope: !509, file: !8, line: 286, column: 9)
!563 = !DILocation(line: 286, column: 9, scope: !562, atomGroup: 3, atomRank: 1)
!564 = !DILocation(line: 291, column: 12, scope: !565)
!565 = distinct !DILexicalBlock(scope: !509, file: !8, line: 291, column: 9)
!566 = !DILocation(line: 291, column: 17, scope: !565, atomGroup: 7, atomRank: 1)
!567 = !DILocation(line: 292, column: 11, scope: !568, atomGroup: 8, atomRank: 2)
!568 = distinct !DILexicalBlock(scope: !565, file: !8, line: 291, column: 23)
!569 = !DILocation(line: 293, column: 5, scope: !568)
!570 = !DILocation(line: 294, column: 11, scope: !571, atomGroup: 10, atomRank: 2)
!571 = distinct !DILexicalBlock(scope: !572, file: !8, line: 293, column: 30)
!572 = distinct !DILexicalBlock(scope: !565, file: !8, line: 293, column: 16)
!573 = !DILocation(line: 295, column: 5, scope: !571)
!574 = !DILocation(line: 296, column: 9, scope: !575, atomGroup: 11, atomRank: 1)
!575 = distinct !DILexicalBlock(scope: !509, file: !8, line: 296, column: 9)
!576 = !DILocation(line: 299, column: 5, scope: !509, atomGroup: 14, atomRank: 1)
!577 = distinct !DISubprogram(name: "EftGlow_GetAlpha", scope: !8, file: !8, line: 303, type: !578, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !580, keyInstructions: true)
!578 = !DISubroutineType(types: !579)
!579 = !{!3, !512, !30, !30}
!580 = !{!581, !582, !583, !584}
!581 = !DILocalVariable(name: "e", arg: 1, scope: !577, file: !8, line: 303, type: !512)
!582 = !DILocalVariable(name: "flags", arg: 2, scope: !577, file: !8, line: 303, type: !30)
!583 = !DILocalVariable(name: "idx", arg: 3, scope: !577, file: !8, line: 303, type: !30)
!584 = !DILocalVariable(name: "a", scope: !577, file: !8, line: 304, type: !3)
!585 = !DILocation(line: 0, scope: !577)
!586 = !DILocation(line: 306, column: 15, scope: !587)
!587 = distinct !DILexicalBlock(scope: !577, file: !8, line: 306, column: 9)
!588 = !DILocation(line: 306, column: 15, scope: !587, atomGroup: 1, atomRank: 2)
!589 = !DILocation(line: 0, scope: !587)
!590 = !DILocation(line: 306, column: 15, scope: !587, atomGroup: 1, atomRank: 1)
!591 = !DILocation(line: 307, column: 19, scope: !592, atomGroup: 2, atomRank: 1)
!592 = distinct !DILexicalBlock(scope: !593, file: !8, line: 307, column: 13)
!593 = distinct !DILexicalBlock(scope: !587, file: !8, line: 306, column: 20)
!594 = !DILocation(line: 308, column: 20, scope: !595)
!595 = distinct !DILexicalBlock(scope: !592, file: !8, line: 307, column: 27)
!596 = !DILocation(line: 309, column: 9, scope: !595)
!597 = !DILocation(line: 310, column: 20, scope: !598)
!598 = distinct !DILexicalBlock(scope: !592, file: !8, line: 309, column: 16)
!599 = !DILocation(line: 312, column: 22, scope: !600, atomGroup: 5, atomRank: 1)
!600 = distinct !DILexicalBlock(scope: !587, file: !8, line: 312, column: 16)
!601 = !DILocation(line: 313, column: 13, scope: !602)
!602 = distinct !DILexicalBlock(scope: !600, file: !8, line: 312, column: 30)
!603 = !DILocation(line: 313, column: 27, scope: !602)
!604 = !DILocation(line: 314, column: 5, scope: !602)
!605 = !DILocation(line: 315, column: 23, scope: !606)
!606 = distinct !DILexicalBlock(scope: !600, file: !8, line: 314, column: 12)
!607 = !DILocation(line: 317, column: 15, scope: !608)
!608 = distinct !DILexicalBlock(scope: !577, file: !8, line: 317, column: 9)
!609 = !DILocation(line: 317, column: 15, scope: !608, atomGroup: 8, atomRank: 2)
!610 = !DILocation(line: 317, column: 15, scope: !608, atomGroup: 8, atomRank: 1)
!611 = !DILocation(line: 320, column: 5, scope: !577, atomGroup: 11, atomRank: 1)
!612 = distinct !DISubprogram(name: "EftGlow_CalcLength", scope: !8, file: !8, line: 324, type: !613, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !657, keyInstructions: true)
!613 = !DISubroutineType(types: !614)
!614 = !{!3, !615, !30}
!615 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !616, size: 64)
!616 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPGlowPart", file: !105, line: 327, baseType: !617)
!617 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPGlowPart", file: !105, line: 289, size: 1536, elements: !618)
!618 = !{!619, !620, !621, !622, !623, !624, !625, !626, !627, !628, !629, !630, !631, !632, !633, !634, !635, !636, !637, !638, !639, !640, !641, !642, !643, !644, !645, !646, !647, !648, !649, !650, !651, !653}
!619 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !617, file: !105, line: 290, baseType: !30, size: 32)
!620 = !DIDerivedType(tag: DW_TAG_member, name: "pair", scope: !617, file: !105, line: 293, baseType: !13, size: 8, offset: 32)
!621 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !617, file: !105, line: 294, baseType: !13, size: 8, offset: 40)
!622 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !617, file: !105, line: 295, baseType: !13, size: 8, offset: 48)
!623 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !617, file: !105, line: 296, baseType: !13, size: 8, offset: 56)
!624 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !617, file: !105, line: 297, baseType: !13, size: 8, offset: 64)
!625 = !DIDerivedType(tag: DW_TAG_member, name: "flipA", scope: !617, file: !105, line: 298, baseType: !13, size: 8, offset: 72)
!626 = !DIDerivedType(tag: DW_TAG_member, name: "flipB", scope: !617, file: !105, line: 299, baseType: !13, size: 8, offset: 80)
!627 = !DIDerivedType(tag: DW_TAG_member, name: "animTimer", scope: !617, file: !105, line: 300, baseType: !13, size: 8, offset: 88)
!628 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !617, file: !105, line: 301, baseType: !13, size: 8, offset: 96)
!629 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !617, file: !105, line: 302, baseType: !13, size: 8, offset: 104)
!630 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !617, file: !105, line: 303, baseType: !13, size: 8, offset: 112)
!631 = !DIDerivedType(tag: DW_TAG_member, name: "unkF", scope: !617, file: !105, line: 304, baseType: !13, size: 8, offset: 120)
!632 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !617, file: !105, line: 305, baseType: !3, size: 32, offset: 128)
!633 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMax", scope: !617, file: !105, line: 306, baseType: !3, size: 32, offset: 160)
!634 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !617, file: !105, line: 307, baseType: !3, size: 32, offset: 192)
!635 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !617, file: !105, line: 308, baseType: !3, size: 32, offset: 224)
!636 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !617, file: !105, line: 309, baseType: !3, size: 32, offset: 256)
!637 = !DIDerivedType(tag: DW_TAG_member, name: "widthScale", scope: !617, file: !105, line: 310, baseType: !3, size: 32, offset: 288)
!638 = !DIDerivedType(tag: DW_TAG_member, name: "taper", scope: !617, file: !105, line: 311, baseType: !3, size: 32, offset: 320)
!639 = !DIDerivedType(tag: DW_TAG_member, name: "dWidth", scope: !617, file: !105, line: 312, baseType: !3, size: 32, offset: 352)
!640 = !DIDerivedType(tag: DW_TAG_member, name: "dLength", scope: !617, file: !105, line: 313, baseType: !3, size: 32, offset: 384)
!641 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !617, file: !105, line: 314, baseType: !3, size: 32, offset: 416)
!642 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !617, file: !105, line: 315, baseType: !3, size: 32, offset: 448)
!643 = !DIDerivedType(tag: DW_TAG_member, name: "dirY", scope: !617, file: !105, line: 316, baseType: !3, size: 32, offset: 480)
!644 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !617, file: !105, line: 317, baseType: !104, size: 128, align: 128, offset: 512)
!645 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !617, file: !105, line: 318, baseType: !104, size: 128, align: 128, offset: 640)
!646 = !DIDerivedType(tag: DW_TAG_member, name: "dColor", scope: !617, file: !105, line: 319, baseType: !104, size: 128, align: 128, offset: 768)
!647 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !617, file: !105, line: 320, baseType: !104, size: 128, align: 128, offset: 896)
!648 = !DIDerivedType(tag: DW_TAG_member, name: "point", scope: !617, file: !105, line: 322, baseType: !104, size: 128, align: 128, offset: 1024)
!649 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !617, file: !105, line: 323, baseType: !104, size: 128, align: 128, offset: 1152)
!650 = !DIDerivedType(tag: DW_TAG_member, name: "worldDir", scope: !617, file: !105, line: 324, baseType: !104, size: 128, align: 128, offset: 1280)
!651 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !617, file: !105, line: 325, baseType: !652, size: 32, offset: 1408)
!652 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !617, size: 32)
!653 = !DIDerivedType(tag: DW_TAG_member, name: "unkB4", scope: !617, file: !105, line: 326, baseType: !654, size: 96, offset: 1440)
!654 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 96, elements: !655)
!655 = !{!656}
!656 = !DISubrange(count: 12)
!657 = !{!658, !659, !660, !703, !704, !706}
!658 = !DILocalVariable(name: "p", arg: 1, scope: !612, file: !8, line: 324, type: !615)
!659 = !DILocalVariable(name: "stage", arg: 2, scope: !612, file: !8, line: 324, type: !30)
!660 = !DILocalVariable(name: "cfg", scope: !612, file: !8, line: 325, type: !661)
!661 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !662, size: 32)
!662 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPGlowCfg2", file: !105, line: 414, baseType: !663)
!663 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPGlowCfg2", file: !105, line: 392, size: 3360, elements: !664)
!664 = !{!665, !666, !667, !668, !669, !670, !671, !672, !673, !674, !676, !680, !681, !682, !683, !684, !685, !686, !687, !690, !691}
!665 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !663, file: !105, line: 393, baseType: !3, size: 32)
!666 = !DIDerivedType(tag: DW_TAG_member, name: "animFrames", scope: !663, file: !105, line: 394, baseType: !3, size: 32, offset: 32)
!667 = !DIDerivedType(tag: DW_TAG_member, name: "pointY", scope: !663, file: !105, line: 395, baseType: !3, size: 32, offset: 64)
!668 = !DIDerivedType(tag: DW_TAG_member, name: "driftBase", scope: !663, file: !105, line: 396, baseType: !3, size: 32, offset: 96)
!669 = !DIDerivedType(tag: DW_TAG_member, name: "driftRand", scope: !663, file: !105, line: 397, baseType: !3, size: 32, offset: 128)
!670 = !DIDerivedType(tag: DW_TAG_member, name: "moveScale", scope: !663, file: !105, line: 398, baseType: !3, size: 32, offset: 160)
!671 = !DIDerivedType(tag: DW_TAG_member, name: "trailPush", scope: !663, file: !105, line: 399, baseType: !3, size: 32, offset: 192)
!672 = !DIDerivedType(tag: DW_TAG_member, name: "lifeBase", scope: !663, file: !105, line: 400, baseType: !3, size: 32, offset: 224)
!673 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRand", scope: !663, file: !105, line: 401, baseType: !3, size: 32, offset: 256)
!674 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !663, file: !105, line: 402, baseType: !675, size: 64, offset: 288)
!675 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 64, elements: !90)
!676 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !663, file: !105, line: 403, baseType: !677, size: 96, offset: 352)
!677 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 96, elements: !678)
!678 = !{!679}
!679 = !DISubrange(count: 3)
!680 = !DIDerivedType(tag: DW_TAG_member, name: "trailWidth", scope: !663, file: !105, line: 404, baseType: !3, size: 32, offset: 448)
!681 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !663, file: !105, line: 405, baseType: !677, size: 96, offset: 480)
!682 = !DIDerivedType(tag: DW_TAG_member, name: "trailLength", scope: !663, file: !105, line: 406, baseType: !3, size: 32, offset: 576)
!683 = !DIDerivedType(tag: DW_TAG_member, name: "widthMul", scope: !663, file: !105, line: 407, baseType: !675, size: 64, offset: 608)
!684 = !DIDerivedType(tag: DW_TAG_member, name: "lengthMul", scope: !663, file: !105, line: 408, baseType: !675, size: 64, offset: 672)
!685 = !DIDerivedType(tag: DW_TAG_member, name: "widthSide", scope: !663, file: !105, line: 409, baseType: !677, size: 96, offset: 736)
!686 = !DIDerivedType(tag: DW_TAG_member, name: "lengthSide", scope: !663, file: !105, line: 410, baseType: !677, size: 96, offset: 832)
!687 = !DIDerivedType(tag: DW_TAG_member, name: "trailWidthBy", scope: !663, file: !105, line: 411, baseType: !688, size: 256, offset: 928)
!688 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 256, elements: !689)
!689 = !{!91, !43}
!690 = !DIDerivedType(tag: DW_TAG_member, name: "trailLengthBy", scope: !663, file: !105, line: 412, baseType: !688, size: 256, offset: 1184)
!691 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !663, file: !105, line: 413, baseType: !692, size: 1920, offset: 1440)
!692 = !DICompositeType(tag: DW_TAG_array_type, baseType: !693, size: 1920, elements: !42)
!693 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPGlowKind", file: !105, line: 389, baseType: !694)
!694 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPGlowKind", file: !105, line: 381, size: 480, elements: !695)
!695 = !{!696, !697, !698, !699, !700, !701, !702}
!696 = !DIDerivedType(tag: DW_TAG_member, name: "dirY", scope: !694, file: !105, line: 382, baseType: !675, size: 64)
!697 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !694, file: !105, line: 383, baseType: !675, size: 64, offset: 64)
!698 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !694, file: !105, line: 384, baseType: !675, size: 64, offset: 128)
!699 = !DIDerivedType(tag: DW_TAG_member, name: "widthScale", scope: !694, file: !105, line: 385, baseType: !675, size: 64, offset: 192)
!700 = !DIDerivedType(tag: DW_TAG_member, name: "taper", scope: !694, file: !105, line: 386, baseType: !675, size: 64, offset: 256)
!701 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !694, file: !105, line: 387, baseType: !675, size: 64, offset: 320)
!702 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !694, file: !105, line: 388, baseType: !677, size: 96, offset: 384)
!703 = !DILocalVariable(name: "r", scope: !612, file: !8, line: 326, type: !3)
!704 = !DILocalVariable(name: "mul", scope: !612, file: !8, line: 327, type: !705)
!705 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!706 = !DILocalVariable(name: "side", scope: !612, file: !8, line: 328, type: !705)
!707 = !DILocation(line: 0, scope: !612)
!708 = !DILocation(line: 325, column: 41, scope: !612, atomGroup: 1, atomRank: 2)
!709 = !DILocation(line: 326, column: 18, scope: !612)
!710 = !DILocation(line: 326, column: 13, scope: !612)
!711 = !DILocation(line: 326, column: 13, scope: !612, atomGroup: 2, atomRank: 2)
!712 = !DILocation(line: 327, column: 37, scope: !612)
!713 = !DILocation(line: 328, column: 38, scope: !612)
!714 = !DILocation(line: 330, column: 12, scope: !715)
!715 = distinct !DILexicalBlock(scope: !612, file: !8, line: 330, column: 9)
!716 = !DILocation(line: 330, column: 18, scope: !715)
!717 = !DILocation(line: 330, column: 18, scope: !715, atomGroup: 5, atomRank: 2)
!718 = !DILocation(line: 330, column: 18, scope: !715, atomGroup: 5, atomRank: 1)
!719 = !DILocation(line: 331, column: 18, scope: !720)
!720 = distinct !DILexicalBlock(scope: !715, file: !8, line: 330, column: 23)
!721 = !DILocation(line: 331, column: 18, scope: !720, atomGroup: 6, atomRank: 2)
!722 = !DILocation(line: 332, column: 19, scope: !720)
!723 = !DILocation(line: 332, column: 36, scope: !720)
!724 = !DILocation(line: 332, column: 14, scope: !720)
!725 = !DILocation(line: 332, column: 11, scope: !720, atomGroup: 7, atomRank: 2)
!726 = !DILocation(line: 333, column: 5, scope: !720)
!727 = !DILocation(line: 333, column: 25, scope: !728)
!728 = distinct !DILexicalBlock(scope: !715, file: !8, line: 333, column: 16)
!729 = !DILocation(line: 333, column: 25, scope: !728, atomGroup: 8, atomRank: 2)
!730 = !DILocation(line: 333, column: 25, scope: !728, atomGroup: 8, atomRank: 1)
!731 = !DILocation(line: 334, column: 14, scope: !732)
!732 = distinct !DILexicalBlock(scope: !728, file: !8, line: 333, column: 33)
!733 = !DILocation(line: 334, column: 11, scope: !732, atomGroup: 9, atomRank: 2)
!734 = !DILocation(line: 335, column: 31, scope: !735, atomGroup: 10, atomRank: 1)
!735 = distinct !DILexicalBlock(scope: !732, file: !8, line: 335, column: 13)
!736 = !DILocation(line: 0, scope: !735)
!737 = !DILocation(line: 336, column: 18, scope: !738)
!738 = distinct !DILexicalBlock(scope: !735, file: !8, line: 335, column: 54)
!739 = !DILocation(line: 336, column: 46, scope: !738)
!740 = !DILocation(line: 336, column: 15, scope: !738, atomGroup: 12, atomRank: 2)
!741 = !DILocation(line: 337, column: 9, scope: !738)
!742 = !DILocation(line: 338, column: 18, scope: !743)
!743 = distinct !DILexicalBlock(scope: !735, file: !8, line: 337, column: 16)
!744 = !DILocation(line: 338, column: 45, scope: !743)
!745 = !DILocation(line: 338, column: 15, scope: !743, atomGroup: 13, atomRank: 2)
!746 = !DILocation(line: 341, column: 24, scope: !747)
!747 = distinct !DILexicalBlock(scope: !748, file: !8, line: 341, column: 13)
!748 = distinct !DILexicalBlock(scope: !728, file: !8, line: 340, column: 12)
!749 = !DILocation(line: 341, column: 24, scope: !747, atomGroup: 14, atomRank: 2)
!750 = !DILocation(line: 341, column: 13, scope: !747, atomGroup: 14, atomRank: 1)
!751 = !DILocation(line: 342, column: 18, scope: !752)
!752 = distinct !DILexicalBlock(scope: !747, file: !8, line: 341, column: 33)
!753 = !DILocation(line: 342, column: 15, scope: !752, atomGroup: 15, atomRank: 2)
!754 = !DILocation(line: 343, column: 9, scope: !752)
!755 = !DILocation(line: 344, column: 31, scope: !756, atomGroup: 16, atomRank: 1)
!756 = distinct !DILexicalBlock(scope: !748, file: !8, line: 344, column: 13)
!757 = !DILocation(line: 0, scope: !756)
!758 = !DILocation(line: 345, column: 31, scope: !759)
!759 = distinct !DILexicalBlock(scope: !756, file: !8, line: 344, column: 54)
!760 = !DILocation(line: 345, column: 40, scope: !759)
!761 = !DILocation(line: 345, column: 18, scope: !759)
!762 = !DILocation(line: 345, column: 46, scope: !759)
!763 = !DILocation(line: 345, column: 15, scope: !759, atomGroup: 18, atomRank: 2)
!764 = !DILocation(line: 346, column: 9, scope: !759)
!765 = !DILocation(line: 347, column: 39, scope: !766)
!766 = distinct !DILexicalBlock(scope: !756, file: !8, line: 346, column: 16)
!767 = !DILocation(line: 347, column: 18, scope: !766)
!768 = !DILocation(line: 347, column: 45, scope: !766)
!769 = !DILocation(line: 347, column: 15, scope: !766, atomGroup: 19, atomRank: 2)
!770 = !DILocation(line: 0, scope: !715)
!771 = !DILocation(line: 350, column: 18, scope: !772)
!772 = distinct !DILexicalBlock(scope: !612, file: !8, line: 350, column: 9)
!773 = !DILocation(line: 350, column: 18, scope: !772, atomGroup: 20, atomRank: 2)
!774 = !DILocation(line: 350, column: 18, scope: !772, atomGroup: 20, atomRank: 1)
!775 = !DILocation(line: 351, column: 14, scope: !776)
!776 = distinct !DILexicalBlock(scope: !772, file: !8, line: 350, column: 26)
!777 = !DILocation(line: 351, column: 11, scope: !776, atomGroup: 21, atomRank: 2)
!778 = !DILocation(line: 352, column: 5, scope: !776)
!779 = !DILocation(line: 353, column: 18, scope: !780)
!780 = distinct !DILexicalBlock(scope: !612, file: !8, line: 353, column: 9)
!781 = !DILocation(line: 353, column: 18, scope: !780, atomGroup: 22, atomRank: 2)
!782 = !DILocation(line: 353, column: 18, scope: !780, atomGroup: 22, atomRank: 1)
!783 = !DILocation(line: 354, column: 14, scope: !784)
!784 = distinct !DILexicalBlock(scope: !780, file: !8, line: 353, column: 23)
!785 = !DILocation(line: 354, column: 11, scope: !784, atomGroup: 23, atomRank: 2)
!786 = !DILocation(line: 355, column: 5, scope: !784)
!787 = !DILocation(line: 356, column: 5, scope: !612, atomGroup: 25, atomRank: 1)
!788 = distinct !DISubprogram(name: "EftGlow_CalcWidth", scope: !8, file: !8, line: 360, type: !613, scopeLine: 360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !789, keyInstructions: true)
!789 = !{!790, !791, !792, !793, !794, !795}
!790 = !DILocalVariable(name: "p", arg: 1, scope: !788, file: !8, line: 360, type: !615)
!791 = !DILocalVariable(name: "stage", arg: 2, scope: !788, file: !8, line: 360, type: !30)
!792 = !DILocalVariable(name: "cfg", scope: !788, file: !8, line: 361, type: !661)
!793 = !DILocalVariable(name: "r", scope: !788, file: !8, line: 362, type: !3)
!794 = !DILocalVariable(name: "mul", scope: !788, file: !8, line: 363, type: !705)
!795 = !DILocalVariable(name: "side", scope: !788, file: !8, line: 364, type: !705)
!796 = !DILocation(line: 0, scope: !788)
!797 = !DILocation(line: 361, column: 41, scope: !788, atomGroup: 1, atomRank: 2)
!798 = !DILocation(line: 362, column: 18, scope: !788)
!799 = !DILocation(line: 362, column: 13, scope: !788)
!800 = !DILocation(line: 362, column: 13, scope: !788, atomGroup: 2, atomRank: 2)
!801 = !DILocation(line: 363, column: 37, scope: !788)
!802 = !DILocation(line: 366, column: 12, scope: !803)
!803 = distinct !DILexicalBlock(scope: !788, file: !8, line: 366, column: 9)
!804 = !DILocation(line: 366, column: 18, scope: !803)
!805 = !DILocation(line: 366, column: 18, scope: !803, atomGroup: 5, atomRank: 2)
!806 = !DILocation(line: 366, column: 18, scope: !803, atomGroup: 5, atomRank: 1)
!807 = !DILocation(line: 367, column: 18, scope: !808)
!808 = distinct !DILexicalBlock(scope: !803, file: !8, line: 366, column: 23)
!809 = !DILocation(line: 367, column: 18, scope: !808, atomGroup: 6, atomRank: 2)
!810 = !DILocation(line: 368, column: 19, scope: !808)
!811 = !DILocation(line: 368, column: 35, scope: !808)
!812 = !DILocation(line: 368, column: 14, scope: !808)
!813 = !DILocation(line: 368, column: 11, scope: !808, atomGroup: 7, atomRank: 2)
!814 = !DILocation(line: 369, column: 5, scope: !808)
!815 = !DILocation(line: 369, column: 25, scope: !816)
!816 = distinct !DILexicalBlock(scope: !803, file: !8, line: 369, column: 16)
!817 = !DILocation(line: 369, column: 25, scope: !816, atomGroup: 8, atomRank: 2)
!818 = !DILocation(line: 369, column: 25, scope: !816, atomGroup: 8, atomRank: 1)
!819 = !DILocation(line: 370, column: 14, scope: !820)
!820 = distinct !DILexicalBlock(scope: !816, file: !8, line: 369, column: 33)
!821 = !DILocation(line: 370, column: 11, scope: !820, atomGroup: 9, atomRank: 2)
!822 = !DILocation(line: 371, column: 31, scope: !823, atomGroup: 10, atomRank: 1)
!823 = distinct !DILexicalBlock(scope: !820, file: !8, line: 371, column: 13)
!824 = !DILocation(line: 0, scope: !823)
!825 = !DILocation(line: 372, column: 18, scope: !826)
!826 = distinct !DILexicalBlock(scope: !823, file: !8, line: 371, column: 54)
!827 = !DILocation(line: 372, column: 46, scope: !826)
!828 = !DILocation(line: 372, column: 15, scope: !826, atomGroup: 12, atomRank: 2)
!829 = !DILocation(line: 373, column: 9, scope: !826)
!830 = !DILocation(line: 374, column: 18, scope: !831)
!831 = distinct !DILexicalBlock(scope: !823, file: !8, line: 373, column: 16)
!832 = !DILocation(line: 374, column: 45, scope: !831)
!833 = !DILocation(line: 374, column: 15, scope: !831, atomGroup: 13, atomRank: 2)
!834 = !DILocation(line: 377, column: 22, scope: !835)
!835 = distinct !DILexicalBlock(scope: !836, file: !8, line: 377, column: 13)
!836 = distinct !DILexicalBlock(scope: !816, file: !8, line: 376, column: 12)
!837 = !DILocation(line: 377, column: 22, scope: !835, atomGroup: 14, atomRank: 2)
!838 = !DILocation(line: 377, column: 22, scope: !835, atomGroup: 14, atomRank: 1)
!839 = !DILocation(line: 0, scope: !835)
!840 = !DILocation(line: 382, column: 31, scope: !841, atomGroup: 17, atomRank: 1)
!841 = distinct !DILexicalBlock(scope: !836, file: !8, line: 382, column: 13)
!842 = !DILocation(line: 0, scope: !841)
!843 = !DILocation(line: 383, column: 18, scope: !844)
!844 = distinct !DILexicalBlock(scope: !841, file: !8, line: 382, column: 54)
!845 = !DILocation(line: 383, column: 46, scope: !844)
!846 = !DILocation(line: 383, column: 15, scope: !844, atomGroup: 19, atomRank: 2)
!847 = !DILocation(line: 384, column: 9, scope: !844)
!848 = !DILocation(line: 385, column: 18, scope: !849)
!849 = distinct !DILexicalBlock(scope: !841, file: !8, line: 384, column: 16)
!850 = !DILocation(line: 385, column: 45, scope: !849)
!851 = !DILocation(line: 385, column: 15, scope: !849, atomGroup: 20, atomRank: 2)
!852 = !DILocation(line: 0, scope: !803)
!853 = !DILocation(line: 388, column: 18, scope: !854)
!854 = distinct !DILexicalBlock(scope: !788, file: !8, line: 388, column: 9)
!855 = !DILocation(line: 388, column: 18, scope: !854, atomGroup: 21, atomRank: 2)
!856 = !DILocation(line: 388, column: 18, scope: !854, atomGroup: 21, atomRank: 1)
!857 = !DILocation(line: 389, column: 14, scope: !858)
!858 = distinct !DILexicalBlock(scope: !854, file: !8, line: 388, column: 26)
!859 = !DILocation(line: 389, column: 11, scope: !858, atomGroup: 22, atomRank: 2)
!860 = !DILocation(line: 390, column: 5, scope: !858)
!861 = !DILocation(line: 391, column: 18, scope: !862)
!862 = distinct !DILexicalBlock(scope: !788, file: !8, line: 391, column: 9)
!863 = !DILocation(line: 391, column: 18, scope: !862, atomGroup: 23, atomRank: 2)
!864 = !DILocation(line: 391, column: 18, scope: !862, atomGroup: 23, atomRank: 1)
!865 = !DILocation(line: 392, column: 14, scope: !866)
!866 = distinct !DILexicalBlock(scope: !862, file: !8, line: 391, column: 23)
!867 = !DILocation(line: 392, column: 11, scope: !866, atomGroup: 24, atomRank: 2)
!868 = !DILocation(line: 393, column: 5, scope: !866)
!869 = !DILocation(line: 394, column: 5, scope: !788, atomGroup: 26, atomRank: 1)
!870 = distinct !DISubprogram(name: "EftGlow_AllocPart", scope: !8, file: !8, line: 398, type: !871, scopeLine: 398, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !873, keyInstructions: true)
!871 = !DISubroutineType(types: !872)
!872 = !{!615}
!873 = !{!874}
!874 = !DILocalVariable(name: "p", scope: !870, file: !8, line: 399, type: !875)
!875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !616, size: 32)
!876 = !DILocation(line: 401, column: 9, scope: !877)
!877 = distinct !DILexicalBlock(scope: !870, file: !8, line: 401, column: 9)
!878 = !DILocation(line: 401, column: 19, scope: !877)
!879 = !DILocation(line: 401, column: 24, scope: !877, atomGroup: 1, atomRank: 2)
!880 = !DILocation(line: 401, column: 24, scope: !877, atomGroup: 1, atomRank: 1)
!881 = !DILocation(line: 0, scope: !870)
!882 = !DILocation(line: 403, column: 29, scope: !883)
!883 = distinct !DILexicalBlock(scope: !877, file: !8, line: 401, column: 30)
!884 = !DILocation(line: 403, column: 29, scope: !883, atomGroup: 3, atomRank: 2)
!885 = !DILocation(line: 403, column: 24, scope: !883, atomGroup: 3, atomRank: 1)
!886 = !DILocation(line: 404, column: 5, scope: !883)
!887 = !DILocation(line: 404, column: 26, scope: !888)
!888 = distinct !DILexicalBlock(scope: !877, file: !8, line: 404, column: 16)
!889 = !DILocation(line: 404, column: 31, scope: !888, atomGroup: 4, atomRank: 2)
!890 = !DILocation(line: 404, column: 31, scope: !888, atomGroup: 4, atomRank: 1)
!891 = !DILocation(line: 405, column: 24, scope: !892)
!892 = distinct !DILexicalBlock(scope: !888, file: !8, line: 404, column: 37)
!893 = !DILocation(line: 405, column: 44, scope: !892, atomGroup: 6, atomRank: 2)
!894 = !DILocation(line: 405, column: 44, scope: !892, atomGroup: 6, atomRank: 1)
!895 = !DILocation(line: 405, column: 14, scope: !892, atomGroup: 5, atomRank: 2)
!896 = !DILocation(line: 0, scope: !877)
!897 = !DILocation(line: 409, column: 15, scope: !870)
!898 = !DILocation(line: 409, column: 25, scope: !870)
!899 = !DILocation(line: 409, column: 25, scope: !870, atomGroup: 8, atomRank: 2)
!900 = !DILocation(line: 409, column: 8, scope: !870)
!901 = !DILocation(line: 409, column: 13, scope: !870, atomGroup: 8, atomRank: 1)
!902 = !DILocation(line: 410, column: 5, scope: !870)
!903 = !DILocation(line: 410, column: 15, scope: !870)
!904 = !DILocation(line: 410, column: 22, scope: !870, atomGroup: 9, atomRank: 1)
!905 = !DILocation(line: 411, column: 14, scope: !870, atomGroup: 10, atomRank: 1)
!906 = !DILocation(line: 412, column: 12, scope: !870, atomGroup: 11, atomRank: 2)
!907 = !DILocation(line: 412, column: 5, scope: !870, atomGroup: 11, atomRank: 1)
!908 = !DILocation(line: 413, column: 1, scope: !870, atomGroup: 12, atomRank: 1)
!909 = distinct !DISubprogram(name: "EftGlow_SpawnPart", scope: !8, file: !8, line: 420, type: !910, scopeLine: 420, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !912, keyInstructions: true)
!910 = !DISubroutineType(types: !911)
!911 = !{!615, !512, !30, !3, !103, !30, !30}
!912 = !{!913, !914, !915, !916, !917, !918, !919, !920, !921, !922, !923, !925, !926, !927, !932, !935, !936}
!913 = !DILocalVariable(name: "e", arg: 1, scope: !909, file: !8, line: 420, type: !512)
!914 = !DILocalVariable(name: "objId", arg: 2, scope: !909, file: !8, line: 420, type: !30)
!915 = !DILocalVariable(name: "angle", arg: 3, scope: !909, file: !8, line: 420, type: !3)
!916 = !DILocalVariable(name: "scale", arg: 4, scope: !909, file: !8, line: 420, type: !103)
!917 = !DILocalVariable(name: "odd", arg: 5, scope: !909, file: !8, line: 420, type: !30)
!918 = !DILocalVariable(name: "pair", arg: 6, scope: !909, file: !8, line: 420, type: !30)
!919 = !DILocalVariable(name: "d", scope: !909, file: !8, line: 421, type: !104)
!920 = !DILocalVariable(name: "p", scope: !909, file: !8, line: 422, type: !875)
!921 = !DILocalVariable(name: "shape", scope: !909, file: !8, line: 423, type: !30)
!922 = !DILocalVariable(name: "idx", scope: !909, file: !8, line: 424, type: !30)
!923 = !DILocalVariable(name: "k", scope: !909, file: !8, line: 425, type: !924)
!924 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !693, size: 32)
!925 = !DILocalVariable(name: "alpha", scope: !909, file: !8, line: 426, type: !3)
!926 = !DILocalVariable(name: "inv", scope: !909, file: !8, line: 427, type: !3)
!927 = !DILocalVariable(name: "z", scope: !928, file: !8, line: 504, type: !3)
!928 = distinct !DILexicalBlock(scope: !929, file: !8, line: 503, column: 9)
!929 = distinct !DILexicalBlock(scope: !930, file: !8, line: 499, column: 33)
!930 = distinct !DILexicalBlock(scope: !931, file: !8, line: 499, column: 16)
!931 = distinct !DILexicalBlock(scope: !909, file: !8, line: 477, column: 9)
!932 = !DILocalVariable(name: "__r2l1", scope: !933, file: !8, line: 526, type: !5)
!933 = distinct !DILexicalBlock(scope: !934, file: !8, line: 526, column: 10)
!934 = distinct !DILexicalBlock(scope: !930, file: !8, line: 523, column: 12)
!935 = !DILocalVariable(name: "__r2l2", scope: !933, file: !8, line: 526, type: !103)
!936 = !DILocalVariable(name: "__r2l3", scope: !933, file: !8, line: 526, type: !937)
!937 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 32)
!938 = distinct !DIAssignID()
!939 = !DILocation(line: 0, scope: !909)
!940 = !DILocation(line: 421, column: 5, scope: !909)
!941 = !DILocation(line: 401, column: 9, scope: !877, inlinedAt: !942)
!942 = distinct !DILocation(line: 422, column: 39, scope: !909)
!943 = !DILocation(line: 401, column: 19, scope: !877, inlinedAt: !942)
!944 = !DILocation(line: 401, column: 24, scope: !877, inlinedAt: !942, atomGroup: 1, atomRank: 2)
!945 = !DILocation(line: 401, column: 24, scope: !877, inlinedAt: !942, atomGroup: 1, atomRank: 1)
!946 = !DILocation(line: 0, scope: !870, inlinedAt: !942)
!947 = !DILocation(line: 403, column: 29, scope: !883, inlinedAt: !942)
!948 = !DILocation(line: 403, column: 29, scope: !883, inlinedAt: !942, atomGroup: 3, atomRank: 2)
!949 = !DILocation(line: 403, column: 24, scope: !883, inlinedAt: !942, atomGroup: 3, atomRank: 1)
!950 = !DILocation(line: 404, column: 5, scope: !883, inlinedAt: !942)
!951 = !DILocation(line: 404, column: 26, scope: !888, inlinedAt: !942)
!952 = !DILocation(line: 404, column: 31, scope: !888, inlinedAt: !942, atomGroup: 4, atomRank: 2)
!953 = !DILocation(line: 404, column: 31, scope: !888, inlinedAt: !942, atomGroup: 4, atomRank: 1)
!954 = !DILocation(line: 405, column: 24, scope: !892, inlinedAt: !942)
!955 = !DILocation(line: 405, column: 44, scope: !892, inlinedAt: !942, atomGroup: 6, atomRank: 2)
!956 = !DILocation(line: 405, column: 44, scope: !892, inlinedAt: !942, atomGroup: 6, atomRank: 1)
!957 = !DILocation(line: 405, column: 14, scope: !892, inlinedAt: !942, atomGroup: 5, atomRank: 2)
!958 = !DILocation(line: 0, scope: !877, inlinedAt: !942)
!959 = !DILocation(line: 409, column: 15, scope: !870, inlinedAt: !942)
!960 = !DILocation(line: 409, column: 25, scope: !870, inlinedAt: !942)
!961 = !DILocation(line: 409, column: 25, scope: !870, inlinedAt: !942, atomGroup: 8, atomRank: 2)
!962 = !DILocation(line: 409, column: 8, scope: !870, inlinedAt: !942)
!963 = !DILocation(line: 409, column: 13, scope: !870, inlinedAt: !942, atomGroup: 8, atomRank: 1)
!964 = !DILocation(line: 410, column: 5, scope: !870, inlinedAt: !942)
!965 = !DILocation(line: 410, column: 15, scope: !870, inlinedAt: !942)
!966 = !DILocation(line: 410, column: 22, scope: !870, inlinedAt: !942, atomGroup: 9, atomRank: 1)
!967 = !DILocation(line: 411, column: 14, scope: !870, inlinedAt: !942, atomGroup: 10, atomRank: 1)
!968 = !DILocation(line: 412, column: 12, scope: !870, inlinedAt: !942, atomGroup: 11, atomRank: 2)
!969 = !DILocation(line: 412, column: 5, scope: !870, inlinedAt: !942, atomGroup: 11, atomRank: 1)
!970 = !DILocation(line: 422, column: 39, scope: !909, atomGroup: 1, atomRank: 2)
!971 = !DILocation(line: 423, column: 17, scope: !909)
!972 = !DILocation(line: 423, column: 38, scope: !909)
!973 = !DILocation(line: 423, column: 44, scope: !909)
!974 = !DILocation(line: 423, column: 44, scope: !909, atomGroup: 2, atomRank: 2)
!975 = !DILocation(line: 424, column: 15, scope: !909)
!976 = !DILocation(line: 424, column: 32, scope: !909)
!977 = !DILocation(line: 424, column: 27, scope: !909, atomGroup: 3, atomRank: 2)
!978 = !DILocation(line: 429, column: 11, scope: !979, atomGroup: 4, atomRank: 2)
!979 = distinct !DILexicalBlock(scope: !909, file: !8, line: 429, column: 9)
!980 = !DILocation(line: 429, column: 11, scope: !979, atomGroup: 4, atomRank: 1)
!981 = !DILocation(line: 0, scope: !509, inlinedAt: !982)
!982 = distinct !DILocation(line: 432, column: 16, scope: !909)
!983 = !DILocation(line: 283, column: 16, scope: !509, inlinedAt: !982)
!984 = !DILocation(line: 283, column: 22, scope: !509, inlinedAt: !982, atomGroup: 1, atomRank: 2)
!985 = !DILocation(line: 286, column: 9, scope: !562, inlinedAt: !982, atomGroup: 3, atomRank: 2)
!986 = !DILocation(line: 286, column: 9, scope: !562, inlinedAt: !982, atomGroup: 3, atomRank: 1)
!987 = !DILocation(line: 291, column: 12, scope: !565, inlinedAt: !982)
!988 = !DILocation(line: 291, column: 17, scope: !565, inlinedAt: !982, atomGroup: 7, atomRank: 1)
!989 = !DILocation(line: 292, column: 11, scope: !568, inlinedAt: !982, atomGroup: 8, atomRank: 2)
!990 = !DILocation(line: 293, column: 5, scope: !568, inlinedAt: !982)
!991 = !DILocation(line: 294, column: 11, scope: !571, inlinedAt: !982, atomGroup: 10, atomRank: 2)
!992 = !DILocation(line: 295, column: 5, scope: !571, inlinedAt: !982)
!993 = !DILocation(line: 296, column: 9, scope: !575, inlinedAt: !982, atomGroup: 11, atomRank: 1)
!994 = !DILocation(line: 432, column: 14, scope: !909, atomGroup: 6, atomRank: 1)
!995 = !DILocation(line: 433, column: 14, scope: !996, atomGroup: 7, atomRank: 1)
!996 = distinct !DILexicalBlock(scope: !909, file: !8, line: 433, column: 9)
!997 = !DILocation(line: 0, scope: !996)
!998 = !DILocation(line: 438, column: 12, scope: !999)
!999 = distinct !DILexicalBlock(scope: !909, file: !8, line: 438, column: 9)
!1000 = !DILocation(line: 438, column: 18, scope: !999)
!1001 = !DILocation(line: 438, column: 18, scope: !999, atomGroup: 10, atomRank: 2)
!1002 = !DILocation(line: 438, column: 18, scope: !999, atomGroup: 10, atomRank: 1)
!1003 = !DILocation(line: 439, column: 12, scope: !1004)
!1004 = distinct !DILexicalBlock(scope: !999, file: !8, line: 438, column: 23)
!1005 = !DILocation(line: 439, column: 17, scope: !1004, atomGroup: 11, atomRank: 1)
!1006 = !DILocation(line: 440, column: 5, scope: !1004)
!1007 = !DILocation(line: 440, column: 25, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !999, file: !8, line: 440, column: 16)
!1009 = !DILocation(line: 440, column: 25, scope: !1008, atomGroup: 12, atomRank: 2)
!1010 = !DILocation(line: 440, column: 25, scope: !1008, atomGroup: 12, atomRank: 1)
!1011 = !DILocation(line: 441, column: 12, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1008, file: !8, line: 440, column: 33)
!1013 = !DILocation(line: 441, column: 17, scope: !1012, atomGroup: 13, atomRank: 1)
!1014 = !DILocation(line: 442, column: 5, scope: !1012)
!1015 = !DILocation(line: 442, column: 25, scope: !1016)
!1016 = distinct !DILexicalBlock(scope: !1008, file: !8, line: 442, column: 16)
!1017 = !DILocation(line: 442, column: 25, scope: !1016, atomGroup: 14, atomRank: 2)
!1018 = !DILocation(line: 0, scope: !1016)
!1019 = !DILocation(line: 442, column: 25, scope: !1016, atomGroup: 14, atomRank: 1)
!1020 = !DILocation(line: 443, column: 17, scope: !1021, atomGroup: 15, atomRank: 1)
!1021 = distinct !DILexicalBlock(scope: !1016, file: !8, line: 442, column: 33)
!1022 = !DILocation(line: 444, column: 5, scope: !1021)
!1023 = !DILocation(line: 445, column: 17, scope: !1024, atomGroup: 16, atomRank: 1)
!1024 = distinct !DILexicalBlock(scope: !1016, file: !8, line: 444, column: 12)
!1025 = !DILocation(line: 447, column: 15, scope: !909)
!1026 = !DILocation(line: 447, column: 29, scope: !909)
!1027 = !DILocation(line: 447, column: 54, scope: !909)
!1028 = !DILocation(line: 447, column: 71, scope: !909)
!1029 = !DILocation(line: 447, column: 66, scope: !909)
!1030 = !DILocation(line: 447, column: 83, scope: !909)
!1031 = !DILocation(line: 447, column: 63, scope: !909)
!1032 = !DILocation(line: 447, column: 38, scope: !909, atomGroup: 17, atomRank: 2)
!1033 = !DILocation(line: 447, column: 8, scope: !909)
!1034 = !DILocation(line: 447, column: 13, scope: !909, atomGroup: 17, atomRank: 1)
!1035 = !DILocation(line: 448, column: 12, scope: !1036)
!1036 = distinct !DILexicalBlock(scope: !909, file: !8, line: 448, column: 9)
!1037 = !DILocation(line: 448, column: 18, scope: !1036)
!1038 = !DILocation(line: 448, column: 18, scope: !1036, atomGroup: 18, atomRank: 2)
!1039 = !DILocation(line: 448, column: 18, scope: !1036, atomGroup: 18, atomRank: 1)
!1040 = !DILocation(line: 449, column: 27, scope: !1041, atomGroup: 19, atomRank: 2)
!1041 = distinct !DILexicalBlock(scope: !1036, file: !8, line: 448, column: 23)
!1042 = !DILocation(line: 449, column: 17, scope: !1041, atomGroup: 19, atomRank: 1)
!1043 = !DILocation(line: 450, column: 5, scope: !1041)
!1044 = !DILocation(line: 451, column: 21, scope: !909, atomGroup: 20, atomRank: 2)
!1045 = !DILocation(line: 451, column: 8, scope: !909)
!1046 = !DILocation(line: 451, column: 16, scope: !909, atomGroup: 20, atomRank: 1)
!1047 = !DILocation(line: 452, column: 16, scope: !909, atomGroup: 21, atomRank: 2)
!1048 = !DILocation(line: 452, column: 8, scope: !909)
!1049 = !DILocation(line: 452, column: 14, scope: !909, atomGroup: 21, atomRank: 1)
!1050 = !DILocation(line: 453, column: 18, scope: !909, atomGroup: 22, atomRank: 3)
!1051 = !DILocation(line: 453, column: 15, scope: !909, atomGroup: 22, atomRank: 2)
!1052 = !DILocation(line: 453, column: 8, scope: !909)
!1053 = !DILocation(line: 453, column: 13, scope: !909, atomGroup: 22, atomRank: 1)
!1054 = !DILocation(line: 454, column: 8, scope: !909)
!1055 = !DILocation(line: 454, column: 14, scope: !909, atomGroup: 23, atomRank: 1)
!1056 = !DILocation(line: 456, column: 18, scope: !909)
!1057 = !DILocation(line: 456, column: 14, scope: !909)
!1058 = !DILocation(line: 456, column: 5, scope: !909)
!1059 = !DILocation(line: 457, column: 16, scope: !909, atomGroup: 25, atomRank: 2)
!1060 = !DILocation(line: 457, column: 8, scope: !909)
!1061 = !DILocation(line: 457, column: 14, scope: !909, atomGroup: 25, atomRank: 1)
!1062 = !DILocation(line: 458, column: 17, scope: !909, atomGroup: 26, atomRank: 2)
!1063 = !DILocation(line: 458, column: 8, scope: !909)
!1064 = !DILocation(line: 458, column: 15, scope: !909, atomGroup: 26, atomRank: 1)
!1065 = !DILocation(line: 459, column: 17, scope: !909)
!1066 = !DILocation(line: 459, column: 41, scope: !909, atomGroup: 27, atomRank: 2)
!1067 = !DILocation(line: 459, column: 8, scope: !909)
!1068 = !DILocation(line: 459, column: 15, scope: !909, atomGroup: 27, atomRank: 1)
!1069 = !DILocation(line: 460, column: 33, scope: !909)
!1070 = !DILocation(line: 460, column: 40, scope: !909)
!1071 = !DILocation(line: 460, column: 54, scope: !909)
!1072 = !DILocation(line: 460, column: 38, scope: !909)
!1073 = !DILocation(line: 460, column: 27, scope: !909, atomGroup: 28, atomRank: 2)
!1074 = !DILocation(line: 460, column: 15, scope: !909, atomGroup: 28, atomRank: 1)
!1075 = !DILocation(line: 461, column: 18, scope: !909)
!1076 = !DILocation(line: 461, column: 43, scope: !909, atomGroup: 29, atomRank: 2)
!1077 = !DILocation(line: 461, column: 8, scope: !909)
!1078 = !DILocation(line: 461, column: 16, scope: !909, atomGroup: 29, atomRank: 1)
!1079 = !DILocation(line: 462, column: 42, scope: !909)
!1080 = !DILocation(line: 462, column: 56, scope: !909)
!1081 = !DILocation(line: 462, column: 40, scope: !909)
!1082 = !DILocation(line: 462, column: 29, scope: !909, atomGroup: 30, atomRank: 2)
!1083 = !DILocation(line: 462, column: 16, scope: !909, atomGroup: 30, atomRank: 1)
!1084 = !DILocation(line: 463, column: 12, scope: !1085)
!1085 = distinct !DILexicalBlock(scope: !909, file: !8, line: 463, column: 9)
!1086 = !DILocation(line: 463, column: 18, scope: !1085)
!1087 = !DILocation(line: 463, column: 18, scope: !1085, atomGroup: 31, atomRank: 2)
!1088 = !DILocation(line: 463, column: 18, scope: !1085, atomGroup: 31, atomRank: 1)
!1089 = !DILocation(line: 464, column: 18, scope: !1090)
!1090 = distinct !DILexicalBlock(scope: !1085, file: !8, line: 463, column: 26)
!1091 = !DILocation(line: 464, column: 35, scope: !1090)
!1092 = !DILocation(line: 464, column: 30, scope: !1090, atomGroup: 32, atomRank: 3)
!1093 = !DILocation(line: 464, column: 18, scope: !1090, atomGroup: 32, atomRank: 2)
!1094 = !DILocation(line: 464, column: 12, scope: !1090)
!1095 = !DILocation(line: 464, column: 16, scope: !1090, atomGroup: 32, atomRank: 1)
!1096 = !DILocation(line: 466, column: 36, scope: !909)
!1097 = !DILocation(line: 465, column: 5, scope: !1090)
!1098 = !DILocation(line: 0, scope: !577, inlinedAt: !1099)
!1099 = distinct !DILocation(line: 466, column: 13, scope: !909)
!1100 = !DILocation(line: 306, column: 15, scope: !587, inlinedAt: !1099)
!1101 = !DILocation(line: 306, column: 15, scope: !587, inlinedAt: !1099, atomGroup: 1, atomRank: 2)
!1102 = !DILocation(line: 0, scope: !587, inlinedAt: !1099)
!1103 = !DILocation(line: 306, column: 15, scope: !587, inlinedAt: !1099, atomGroup: 1, atomRank: 1)
!1104 = !DILocation(line: 307, column: 19, scope: !592, inlinedAt: !1099, atomGroup: 2, atomRank: 1)
!1105 = !DILocation(line: 308, column: 20, scope: !595, inlinedAt: !1099)
!1106 = !DILocation(line: 309, column: 9, scope: !595, inlinedAt: !1099)
!1107 = !DILocation(line: 310, column: 20, scope: !598, inlinedAt: !1099)
!1108 = !DILocation(line: 312, column: 22, scope: !600, inlinedAt: !1099, atomGroup: 5, atomRank: 1)
!1109 = !DILocation(line: 313, column: 13, scope: !602, inlinedAt: !1099)
!1110 = !DILocation(line: 313, column: 27, scope: !602, inlinedAt: !1099)
!1111 = !DILocation(line: 314, column: 5, scope: !602, inlinedAt: !1099)
!1112 = !DILocation(line: 315, column: 23, scope: !606, inlinedAt: !1099)
!1113 = !DILocation(line: 317, column: 15, scope: !608, inlinedAt: !1099)
!1114 = !DILocation(line: 317, column: 15, scope: !608, inlinedAt: !1099, atomGroup: 8, atomRank: 2)
!1115 = !DILocation(line: 317, column: 15, scope: !608, inlinedAt: !1099, atomGroup: 8, atomRank: 1)
!1116 = !DILocation(line: 467, column: 10, scope: !909)
!1117 = !DILocation(line: 467, column: 24, scope: !909)
!1118 = !DILocation(line: 467, column: 32, scope: !909)
!1119 = !DILocation(line: 467, column: 10, scope: !909, atomGroup: 34, atomRank: 2)
!1120 = !DILocation(line: 468, column: 15, scope: !909)
!1121 = !DILocation(line: 468, column: 28, scope: !909)
!1122 = !DILocation(line: 468, column: 47, scope: !909)
!1123 = !DILocation(line: 468, column: 42, scope: !909)
!1124 = !DILocation(line: 468, column: 59, scope: !909)
!1125 = !DILocation(line: 468, column: 39, scope: !909)
!1126 = !DILocation(line: 468, column: 26, scope: !909, atomGroup: 35, atomRank: 2)
!1127 = !DILocation(line: 468, column: 8, scope: !909)
!1128 = !DILocation(line: 468, column: 13, scope: !909, atomGroup: 35, atomRank: 1)
!1129 = !DILocation(line: 469, column: 18, scope: !909)
!1130 = !DILocation(line: 469, column: 15, scope: !909)
!1131 = !DILocation(line: 469, column: 28, scope: !909)
!1132 = !DILocation(line: 469, column: 47, scope: !909)
!1133 = !DILocation(line: 469, column: 42, scope: !909)
!1134 = !DILocation(line: 469, column: 59, scope: !909)
!1135 = !DILocation(line: 469, column: 39, scope: !909)
!1136 = !DILocation(line: 469, column: 26, scope: !909, atomGroup: 36, atomRank: 2)
!1137 = !DILocation(line: 469, column: 8, scope: !909)
!1138 = !DILocation(line: 469, column: 13, scope: !909, atomGroup: 36, atomRank: 1)
!1139 = !DILocation(line: 470, column: 19, scope: !909)
!1140 = !DILocation(line: 470, column: 16, scope: !909)
!1141 = !DILocation(line: 470, column: 29, scope: !909)
!1142 = !DILocation(line: 470, column: 48, scope: !909)
!1143 = !DILocation(line: 470, column: 43, scope: !909)
!1144 = !DILocation(line: 470, column: 60, scope: !909)
!1145 = !DILocation(line: 470, column: 40, scope: !909)
!1146 = !DILocation(line: 470, column: 27, scope: !909)
!1147 = !DILocation(line: 470, column: 81, scope: !909)
!1148 = !DILocation(line: 470, column: 76, scope: !909, atomGroup: 37, atomRank: 2)
!1149 = !DILocation(line: 470, column: 8, scope: !909)
!1150 = !DILocation(line: 470, column: 13, scope: !909, atomGroup: 37, atomRank: 1)
!1151 = !DILocation(line: 471, column: 24, scope: !909)
!1152 = !DILocation(line: 471, column: 21, scope: !909)
!1153 = !DILocation(line: 471, column: 40, scope: !909)
!1154 = !DILocation(line: 471, column: 65, scope: !909)
!1155 = !DILocation(line: 471, column: 60, scope: !909)
!1156 = !DILocation(line: 471, column: 77, scope: !909)
!1157 = !DILocation(line: 471, column: 57, scope: !909)
!1158 = !DILocation(line: 471, column: 38, scope: !909, atomGroup: 38, atomRank: 2)
!1159 = !DILocation(line: 471, column: 8, scope: !909)
!1160 = !DILocation(line: 471, column: 19, scope: !909, atomGroup: 38, atomRank: 1)
!1161 = !DILocation(line: 472, column: 19, scope: !909)
!1162 = !DILocation(line: 472, column: 16, scope: !909)
!1163 = !DILocation(line: 472, column: 30, scope: !909)
!1164 = !DILocation(line: 472, column: 50, scope: !909)
!1165 = !DILocation(line: 472, column: 45, scope: !909)
!1166 = !DILocation(line: 472, column: 62, scope: !909)
!1167 = !DILocation(line: 472, column: 42, scope: !909)
!1168 = !DILocation(line: 472, column: 28, scope: !909, atomGroup: 39, atomRank: 2)
!1169 = !DILocation(line: 472, column: 8, scope: !909)
!1170 = !DILocation(line: 472, column: 14, scope: !909, atomGroup: 39, atomRank: 1)
!1171 = !DILocation(line: 473, column: 22, scope: !909)
!1172 = !DILocation(line: 473, column: 19, scope: !909)
!1173 = !DILocation(line: 473, column: 33, scope: !909)
!1174 = !DILocation(line: 473, column: 53, scope: !909)
!1175 = !DILocation(line: 473, column: 48, scope: !909)
!1176 = !DILocation(line: 473, column: 65, scope: !909)
!1177 = !DILocation(line: 473, column: 45, scope: !909)
!1178 = !DILocation(line: 473, column: 31, scope: !909, atomGroup: 40, atomRank: 2)
!1179 = !DILocation(line: 473, column: 8, scope: !909)
!1180 = !DILocation(line: 473, column: 15, scope: !909)
!1181 = !DILocation(line: 473, column: 17, scope: !909, atomGroup: 40, atomRank: 1)
!1182 = !DILocation(line: 474, column: 26, scope: !909)
!1183 = !DILocation(line: 474, column: 33, scope: !909)
!1184 = !DILocation(line: 474, column: 30, scope: !909)
!1185 = !DILocation(line: 474, column: 28, scope: !909, atomGroup: 41, atomRank: 2)
!1186 = !DILocation(line: 474, column: 17, scope: !909, atomGroup: 41, atomRank: 1)
!1187 = !DILocation(line: 475, column: 26, scope: !909)
!1188 = !DILocation(line: 475, column: 30, scope: !909)
!1189 = !DILocation(line: 475, column: 28, scope: !909, atomGroup: 42, atomRank: 2)
!1190 = !DILocation(line: 475, column: 15, scope: !909)
!1191 = !DILocation(line: 475, column: 17, scope: !909, atomGroup: 42, atomRank: 1)
!1192 = !DILocation(line: 476, column: 26, scope: !909)
!1193 = !DILocation(line: 476, column: 30, scope: !909)
!1194 = !DILocation(line: 476, column: 28, scope: !909, atomGroup: 43, atomRank: 2)
!1195 = !DILocation(line: 476, column: 15, scope: !909)
!1196 = !DILocation(line: 476, column: 17, scope: !909, atomGroup: 43, atomRank: 1)
!1197 = !DILocation(line: 477, column: 12, scope: !931)
!1198 = !DILocation(line: 477, column: 18, scope: !931)
!1199 = !DILocation(line: 477, column: 18, scope: !931, atomGroup: 44, atomRank: 2)
!1200 = !DILocation(line: 0, scope: !931)
!1201 = !DILocation(line: 477, column: 18, scope: !931, atomGroup: 44, atomRank: 1)
!1202 = !DILocation(line: 0, scope: !1203)
!1203 = distinct !DILexicalBlock(scope: !1204, file: !8, line: 478, column: 13)
!1204 = distinct !DILexicalBlock(scope: !931, file: !8, line: 477, column: 23)
!1205 = !DILocation(line: 478, column: 22, scope: !1203, atomGroup: 45, atomRank: 1)
!1206 = !DILocation(line: 480, column: 22, scope: !1207, atomGroup: 47, atomRank: 1)
!1207 = distinct !DILexicalBlock(scope: !1203, file: !8, line: 478, column: 30)
!1208 = !DILocation(line: 481, column: 39, scope: !1207)
!1209 = !DILocation(line: 481, column: 36, scope: !1207)
!1210 = !DILocation(line: 481, column: 13, scope: !1207)
!1211 = !DILocation(line: 482, column: 22, scope: !1207)
!1212 = !DILocation(line: 482, column: 24, scope: !1207, atomGroup: 48, atomRank: 1)
!1213 = !DILocation(line: 487, column: 9, scope: !1207)
!1214 = !DILocation(line: 488, column: 22, scope: !1215, atomGroup: 51, atomRank: 1)
!1215 = distinct !DILexicalBlock(scope: !1203, file: !8, line: 487, column: 16)
!1216 = !DILocation(line: 489, column: 38, scope: !1215)
!1217 = !DILocation(line: 489, column: 13, scope: !1215)
!1218 = !DILocation(line: 490, column: 22, scope: !1215)
!1219 = !DILocation(line: 490, column: 24, scope: !1215, atomGroup: 52, atomRank: 1)
!1220 = !DILocation(line: 492, column: 30, scope: !1215)
!1221 = !DILocation(line: 497, column: 33, scope: !1204)
!1222 = !DILocation(line: 497, column: 43, scope: !1204)
!1223 = !DILocation(line: 497, column: 38, scope: !1204)
!1224 = !DILocation(line: 497, column: 55, scope: !1204)
!1225 = !DILocation(line: 497, column: 69, scope: !1204)
!1226 = !DILocation(line: 497, column: 85, scope: !1204)
!1227 = !DILocation(line: 497, column: 35, scope: !1204, atomGroup: 56, atomRank: 2)
!1228 = !DILocation(line: 497, column: 21, scope: !1204, atomGroup: 56, atomRank: 1)
!1229 = !DILocation(line: 498, column: 26, scope: !1204)
!1230 = !DILocation(line: 498, column: 32, scope: !1204)
!1231 = !DILocation(line: 498, column: 44, scope: !1204)
!1232 = !DILocation(line: 498, column: 30, scope: !1204, atomGroup: 57, atomRank: 3)
!1233 = !DILocation(line: 499, column: 5, scope: !1204)
!1234 = !DILocation(line: 499, column: 25, scope: !930, atomGroup: 58, atomRank: 1)
!1235 = !DILocation(line: 500, column: 18, scope: !929, atomGroup: 59, atomRank: 1)
!1236 = !DILocation(line: 501, column: 23, scope: !929)
!1237 = !DILocation(line: 501, column: 19, scope: !929)
!1238 = !DILocation(line: 501, column: 34, scope: !929)
!1239 = !DILocation(line: 501, column: 31, scope: !929)
!1240 = !DILocation(line: 501, column: 9, scope: !929)
!1241 = !DILocation(line: 502, column: 18, scope: !929)
!1242 = !DILocation(line: 502, column: 20, scope: !929, atomGroup: 60, atomRank: 1)
!1243 = !DILocation(line: 0, scope: !928)
!1244 = !DILocation(line: 506, column: 35, scope: !928)
!1245 = !DILocation(line: 506, column: 48, scope: !928)
!1246 = !DILocation(line: 506, column: 33, scope: !928, atomGroup: 62, atomRank: 2)
!1247 = !DILocation(line: 507, column: 26, scope: !928)
!1248 = !DILocation(line: 507, column: 22, scope: !928)
!1249 = !DILocation(line: 507, column: 49, scope: !928)
!1250 = !DILocation(line: 507, column: 13, scope: !928)
!1251 = !DILocation(line: 509, column: 22, scope: !1252)
!1252 = distinct !DILexicalBlock(scope: !929, file: !8, line: 509, column: 13)
!1253 = !DILocation(line: 509, column: 27, scope: !1252)
!1254 = !DILocation(line: 509, column: 32, scope: !1252, atomGroup: 63, atomRank: 2)
!1255 = !DILocation(line: 520, column: 17, scope: !929)
!1256 = !DILocation(line: 509, column: 32, scope: !1252, atomGroup: 63, atomRank: 1)
!1257 = !DILocation(line: 510, column: 21, scope: !1258, atomGroup: 64, atomRank: 2)
!1258 = distinct !DILexicalBlock(scope: !1252, file: !8, line: 509, column: 37)
!1259 = !DILocation(line: 511, column: 20, scope: !1260)
!1260 = distinct !DILexicalBlock(scope: !1258, file: !8, line: 511, column: 17)
!1261 = !DILocation(line: 511, column: 25, scope: !1260, atomGroup: 65, atomRank: 1)
!1262 = !DILocation(line: 512, column: 35, scope: !1263, atomGroup: 66, atomRank: 2)
!1263 = distinct !DILexicalBlock(scope: !1260, file: !8, line: 511, column: 31)
!1264 = !DILocation(line: 513, column: 13, scope: !1263)
!1265 = !DILocation(line: 514, column: 35, scope: !1266, atomGroup: 68, atomRank: 2)
!1266 = distinct !DILexicalBlock(scope: !1267, file: !8, line: 513, column: 38)
!1267 = distinct !DILexicalBlock(scope: !1260, file: !8, line: 513, column: 24)
!1268 = !DILocation(line: 515, column: 13, scope: !1266)
!1269 = !DILocation(line: 515, column: 37, scope: !1270)
!1270 = distinct !DILexicalBlock(scope: !1267, file: !8, line: 515, column: 24)
!1271 = !DILocation(line: 515, column: 42, scope: !1270, atomGroup: 69, atomRank: 2)
!1272 = !DILocation(line: 515, column: 42, scope: !1270, atomGroup: 69, atomRank: 1)
!1273 = !DILocation(line: 516, column: 29, scope: !1274)
!1274 = distinct !DILexicalBlock(scope: !1270, file: !8, line: 515, column: 47)
!1275 = !DILocation(line: 516, column: 29, scope: !1274, atomGroup: 70, atomRank: 2)
!1276 = !DILocation(line: 516, column: 29, scope: !1274, atomGroup: 70, atomRank: 1)
!1277 = !DILocation(line: 517, column: 25, scope: !1274, atomGroup: 71, atomRank: 2)
!1278 = !DILocation(line: 518, column: 13, scope: !1274)
!1279 = !DILocation(line: 520, column: 17, scope: !929, atomGroup: 72, atomRank: 2)
!1280 = !DILocation(line: 520, column: 17, scope: !929, atomGroup: 72, atomRank: 1)
!1281 = !DILocation(line: 521, column: 17, scope: !929)
!1282 = !DILocation(line: 521, column: 17, scope: !929, atomGroup: 73, atomRank: 2)
!1283 = !DILocation(line: 521, column: 17, scope: !929, atomGroup: 73, atomRank: 1)
!1284 = !DILocation(line: 522, column: 28, scope: !929)
!1285 = !DILocation(line: 522, column: 40, scope: !929)
!1286 = !DILocation(line: 522, column: 26, scope: !929, atomGroup: 74, atomRank: 3)
!1287 = !DILocation(line: 523, column: 5, scope: !929)
!1288 = !DILocation(line: 524, column: 18, scope: !934, atomGroup: 75, atomRank: 1)
!1289 = !DILocation(line: 526, column: 39, scope: !933)
!1290 = !DILocation(line: 526, column: 34, scope: !933)
!1291 = !DILocation(line: 526, column: 51, scope: !933)
!1292 = !DILocation(line: 526, column: 65, scope: !933)
!1293 = !DILocation(line: 526, column: 81, scope: !933, atomGroup: 77, atomRank: 2)
!1294 = !DILocation(line: 0, scope: !933)
!1295 = !DILocation(line: 526, column: 117, scope: !933, atomGroup: 78, atomRank: 2)
!1296 = !DILocation(line: 526, column: 152, scope: !933, atomGroup: 79, atomRank: 2)
!1297 = !DILocation(line: 526, column: 171, scope: !933)
!1298 = !DILocation(line: 526, column: 160, scope: !933)
!1299 = !DILocation(line: 527, column: 18, scope: !934)
!1300 = !DILocation(line: 527, column: 20, scope: !934, atomGroup: 80, atomRank: 1)
!1301 = !DILocation(line: 528, column: 26, scope: !934)
!1302 = !DILocation(line: 528, column: 21, scope: !934, atomGroup: 81, atomRank: 2)
!1303 = !DILocation(line: 529, column: 22, scope: !934)
!1304 = !DILocation(line: 529, column: 18, scope: !934)
!1305 = !DILocation(line: 529, column: 34, scope: !934)
!1306 = !DILocation(line: 529, column: 9, scope: !934)
!1307 = !DILocation(line: 530, column: 9, scope: !934)
!1308 = !DILocation(line: 531, column: 23, scope: !934)
!1309 = !DILocation(line: 531, column: 36, scope: !934)
!1310 = !DILocation(line: 531, column: 21, scope: !934, atomGroup: 82, atomRank: 2)
!1311 = !DILocation(line: 532, column: 29, scope: !934, atomGroup: 83, atomRank: 2)
!1312 = !DILocation(line: 532, column: 19, scope: !934)
!1313 = !DILocation(line: 532, column: 21, scope: !934, atomGroup: 83, atomRank: 1)
!1314 = !DILocation(line: 533, column: 22, scope: !1315)
!1315 = distinct !DILexicalBlock(scope: !934, file: !8, line: 533, column: 13)
!1316 = !DILocation(line: 533, column: 27, scope: !1315)
!1317 = !DILocation(line: 533, column: 32, scope: !1315, atomGroup: 84, atomRank: 2)
!1318 = !DILocation(line: 533, column: 32, scope: !1315, atomGroup: 84, atomRank: 1)
!1319 = !DILocation(line: 534, column: 21, scope: !1320)
!1320 = distinct !DILexicalBlock(scope: !1315, file: !8, line: 533, column: 37)
!1321 = !DILocation(line: 534, column: 21, scope: !1320, atomGroup: 85, atomRank: 2)
!1322 = !DILocation(line: 534, column: 21, scope: !1320, atomGroup: 85, atomRank: 1)
!1323 = !DILocation(line: 535, column: 21, scope: !1320)
!1324 = !DILocation(line: 535, column: 21, scope: !1320, atomGroup: 86, atomRank: 2)
!1325 = !DILocation(line: 536, column: 20, scope: !1326)
!1326 = distinct !DILexicalBlock(scope: !1320, file: !8, line: 536, column: 17)
!1327 = !DILocation(line: 536, column: 25, scope: !1326, atomGroup: 87, atomRank: 1)
!1328 = !DILocation(line: 537, column: 35, scope: !1329, atomGroup: 88, atomRank: 2)
!1329 = distinct !DILexicalBlock(scope: !1326, file: !8, line: 536, column: 31)
!1330 = !DILocation(line: 538, column: 13, scope: !1329)
!1331 = !DILocation(line: 539, column: 35, scope: !1332, atomGroup: 90, atomRank: 2)
!1332 = distinct !DILexicalBlock(scope: !1333, file: !8, line: 538, column: 38)
!1333 = distinct !DILexicalBlock(scope: !1326, file: !8, line: 538, column: 24)
!1334 = !DILocation(line: 540, column: 13, scope: !1332)
!1335 = !DILocation(line: 540, column: 37, scope: !1336)
!1336 = distinct !DILexicalBlock(scope: !1333, file: !8, line: 540, column: 24)
!1337 = !DILocation(line: 540, column: 42, scope: !1336, atomGroup: 91, atomRank: 2)
!1338 = !DILocation(line: 540, column: 42, scope: !1336, atomGroup: 91, atomRank: 1)
!1339 = !DILocation(line: 541, column: 29, scope: !1340)
!1340 = distinct !DILexicalBlock(scope: !1336, file: !8, line: 540, column: 47)
!1341 = !DILocation(line: 541, column: 29, scope: !1340, atomGroup: 92, atomRank: 2)
!1342 = !DILocation(line: 541, column: 29, scope: !1340, atomGroup: 92, atomRank: 1)
!1343 = !DILocation(line: 542, column: 25, scope: !1340, atomGroup: 93, atomRank: 2)
!1344 = !DILocation(line: 543, column: 13, scope: !1340)
!1345 = !DILocation(line: 544, column: 28, scope: !1346)
!1346 = distinct !DILexicalBlock(scope: !1315, file: !8, line: 544, column: 20)
!1347 = !DILocation(line: 544, column: 33, scope: !1346)
!1348 = !DILocation(line: 544, column: 38, scope: !1346, atomGroup: 94, atomRank: 2)
!1349 = !DILocation(line: 547, column: 17, scope: !934)
!1350 = !DILocation(line: 544, column: 38, scope: !1346, atomGroup: 94, atomRank: 1)
!1351 = !DILocation(line: 547, column: 17, scope: !934, atomGroup: 96, atomRank: 2)
!1352 = !DILocation(line: 547, column: 17, scope: !934, atomGroup: 96, atomRank: 1)
!1353 = !DILocation(line: 548, column: 17, scope: !934)
!1354 = !DILocation(line: 548, column: 17, scope: !934, atomGroup: 97, atomRank: 2)
!1355 = !DILocation(line: 548, column: 17, scope: !934, atomGroup: 97, atomRank: 1)
!1356 = !DILocation(line: 549, column: 28, scope: !934)
!1357 = !DILocation(line: 549, column: 40, scope: !934)
!1358 = !DILocation(line: 549, column: 26, scope: !934, atomGroup: 98, atomRank: 3)
!1359 = !DILocation(line: 551, column: 18, scope: !1360, atomGroup: 99, atomRank: 2)
!1360 = distinct !DILexicalBlock(scope: !909, file: !8, line: 551, column: 9)
!1361 = !DILocation(line: 551, column: 18, scope: !1360, atomGroup: 99, atomRank: 1)
!1362 = !DILocation(line: 551, column: 12, scope: !1360)
!1363 = !DILocation(line: 552, column: 18, scope: !1364, atomGroup: 100, atomRank: 1)
!1364 = distinct !DILexicalBlock(scope: !1360, file: !8, line: 551, column: 25)
!1365 = !DILocation(line: 553, column: 5, scope: !1364)
!1366 = !DILocation(line: 554, column: 44, scope: !909)
!1367 = !DILocation(line: 554, column: 29, scope: !909)
!1368 = !DILocation(line: 554, column: 25, scope: !909)
!1369 = !DILocation(line: 554, column: 41, scope: !909)
!1370 = !DILocation(line: 554, column: 54, scope: !909)
!1371 = !DILocation(line: 0, scope: !342, inlinedAt: !1372)
!1372 = distinct !DILocation(line: 554, column: 5, scope: !909)
!1373 = !DILocation(line: 217, column: 21, scope: !342, inlinedAt: !1372)
!1374 = !DILocation(line: 217, column: 31, scope: !342, inlinedAt: !1372)
!1375 = !DILocation(line: 217, column: 20, scope: !342, inlinedAt: !1372)
!1376 = !DILocation(line: 217, column: 5, scope: !342, inlinedAt: !1372)
!1377 = !DILocation(line: 218, column: 10, scope: !342, inlinedAt: !1372)
!1378 = !DILocation(line: 218, column: 12, scope: !342, inlinedAt: !1372)
!1379 = !DILocation(line: 218, column: 12, scope: !342, inlinedAt: !1372, atomGroup: 1, atomRank: 2)
!1380 = !DILocation(line: 218, column: 12, scope: !342, inlinedAt: !1372, atomGroup: 1, atomRank: 1)
!1381 = !DILocation(line: 555, column: 8, scope: !909)
!1382 = !DILocation(line: 555, column: 14, scope: !909, atomGroup: 101, atomRank: 1)
!1383 = !DILocation(line: 556, column: 16, scope: !909)
!1384 = !DILocation(line: 556, column: 28, scope: !909, atomGroup: 102, atomRank: 3)
!1385 = !DILocation(line: 556, column: 16, scope: !909, atomGroup: 102, atomRank: 2)
!1386 = !DILocation(line: 556, column: 8, scope: !909)
!1387 = !DILocation(line: 556, column: 14, scope: !909, atomGroup: 102, atomRank: 1)
!1388 = !DILocation(line: 557, column: 16, scope: !909)
!1389 = !DILocation(line: 557, column: 28, scope: !909, atomGroup: 103, atomRank: 3)
!1390 = !DILocation(line: 557, column: 16, scope: !909, atomGroup: 103, atomRank: 2)
!1391 = !DILocation(line: 557, column: 8, scope: !909)
!1392 = !DILocation(line: 557, column: 14, scope: !909, atomGroup: 103, atomRank: 1)
!1393 = !DILocation(line: 558, column: 20, scope: !909)
!1394 = !DILocation(line: 558, column: 39, scope: !909)
!1395 = !DILocation(line: 558, column: 53, scope: !909)
!1396 = !DILocation(line: 558, column: 34, scope: !909)
!1397 = !DILocation(line: 558, column: 32, scope: !909, atomGroup: 104, atomRank: 3)
!1398 = !DILocation(line: 558, column: 20, scope: !909, atomGroup: 104, atomRank: 2)
!1399 = !DILocation(line: 558, column: 8, scope: !909)
!1400 = !DILocation(line: 558, column: 18, scope: !909, atomGroup: 104, atomRank: 1)
!1401 = !DILocation(line: 559, column: 5, scope: !909, atomGroup: 105, atomRank: 1)
!1402 = !DILocation(line: 560, column: 1, scope: !909)
!1403 = !DILocation(line: 560, column: 1, scope: !909, atomGroup: 106, atomRank: 1)
!1404 = distinct !DISubprogram(name: "EftGlow_PairPart", scope: !8, file: !8, line: 573, type: !1405, scopeLine: 573, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1407, keyInstructions: true)
!1405 = !DISubroutineType(types: !1406)
!1406 = !{null, !512, !615, !615}
!1407 = !{!1408, !1409, !1410, !1411, !1412}
!1408 = !DILocalVariable(name: "e", arg: 1, scope: !1404, file: !8, line: 573, type: !512)
!1409 = !DILocalVariable(name: "p", arg: 2, scope: !1404, file: !8, line: 573, type: !615)
!1410 = !DILocalVariable(name: "src", arg: 3, scope: !1404, file: !8, line: 573, type: !615)
!1411 = !DILocalVariable(name: "idx", scope: !1404, file: !8, line: 574, type: !30)
!1412 = !DILocalVariable(name: "s", scope: !1404, file: !8, line: 575, type: !3)
!1413 = !DILocation(line: 0, scope: !1404)
!1414 = !DILocation(line: 574, column: 15, scope: !1404)
!1415 = !DILocation(line: 574, column: 32, scope: !1404)
!1416 = !DILocation(line: 574, column: 27, scope: !1404, atomGroup: 1, atomRank: 2)
!1417 = !DILocation(line: 577, column: 21, scope: !1404)
!1418 = !DILocation(line: 577, column: 21, scope: !1404, atomGroup: 2, atomRank: 2)
!1419 = !DILocation(line: 577, column: 8, scope: !1404)
!1420 = !DILocation(line: 577, column: 14, scope: !1404, atomGroup: 2, atomRank: 1)
!1421 = !DILocation(line: 578, column: 21, scope: !1404)
!1422 = !DILocation(line: 578, column: 21, scope: !1404, atomGroup: 3, atomRank: 2)
!1423 = !DILocation(line: 578, column: 8, scope: !1404)
!1424 = !DILocation(line: 578, column: 14, scope: !1404, atomGroup: 3, atomRank: 1)
!1425 = !DILocation(line: 579, column: 20, scope: !1404)
!1426 = !DILocation(line: 579, column: 25, scope: !1404, atomGroup: 4, atomRank: 2)
!1427 = !DILocation(line: 579, column: 8, scope: !1404)
!1428 = !DILocation(line: 579, column: 13, scope: !1404, atomGroup: 4, atomRank: 1)
!1429 = !DILocation(line: 580, column: 23, scope: !1404)
!1430 = !DILocation(line: 580, column: 31, scope: !1404, atomGroup: 5, atomRank: 2)
!1431 = !DILocation(line: 580, column: 8, scope: !1404)
!1432 = !DILocation(line: 580, column: 16, scope: !1404, atomGroup: 5, atomRank: 1)
!1433 = !DILocation(line: 581, column: 18, scope: !1404)
!1434 = !DILocation(line: 581, column: 47, scope: !1404)
!1435 = !DILocation(line: 581, column: 42, scope: !1404)
!1436 = !DILocation(line: 581, column: 67, scope: !1404)
!1437 = !DILocation(line: 581, column: 81, scope: !1404)
!1438 = !DILocation(line: 581, column: 65, scope: !1404)
!1439 = !DILocation(line: 581, column: 54, scope: !1404, atomGroup: 6, atomRank: 2)
!1440 = !DILocation(line: 581, column: 8, scope: !1404)
!1441 = !DILocation(line: 581, column: 15, scope: !1404, atomGroup: 6, atomRank: 1)
!1442 = !DILocation(line: 582, column: 19, scope: !1404)
!1443 = !DILocation(line: 582, column: 49, scope: !1404)
!1444 = !DILocation(line: 582, column: 44, scope: !1404)
!1445 = !DILocation(line: 582, column: 84, scope: !1404)
!1446 = !DILocation(line: 582, column: 68, scope: !1404)
!1447 = !DILocation(line: 582, column: 57, scope: !1404, atomGroup: 7, atomRank: 2)
!1448 = !DILocation(line: 582, column: 8, scope: !1404)
!1449 = !DILocation(line: 582, column: 16, scope: !1404, atomGroup: 7, atomRank: 1)
!1450 = !DILocation(line: 583, column: 20, scope: !1404)
!1451 = !DILocation(line: 583, column: 20, scope: !1404, atomGroup: 8, atomRank: 2)
!1452 = !DILocation(line: 583, column: 8, scope: !1404)
!1453 = !DILocation(line: 583, column: 13, scope: !1404, atomGroup: 8, atomRank: 1)
!1454 = !DILocation(line: 584, column: 20, scope: !1404)
!1455 = !DILocation(line: 584, column: 20, scope: !1404, atomGroup: 9, atomRank: 2)
!1456 = !DILocation(line: 584, column: 8, scope: !1404)
!1457 = !DILocation(line: 584, column: 13, scope: !1404, atomGroup: 9, atomRank: 1)
!1458 = !DILocation(line: 585, column: 19, scope: !1404)
!1459 = !DILocation(line: 585, column: 30, scope: !1404)
!1460 = !DILocation(line: 585, column: 5, scope: !1404)
!1461 = !DILocation(line: 586, column: 19, scope: !1404)
!1462 = !DILocation(line: 586, column: 33, scope: !1404)
!1463 = !DILocation(line: 586, column: 5, scope: !1404)
!1464 = !DILocation(line: 587, column: 12, scope: !1404)
!1465 = !DILocation(line: 587, column: 18, scope: !1404, atomGroup: 10, atomRank: 2)
!1466 = !DILocation(line: 588, column: 27, scope: !1404)
!1467 = !DILocation(line: 588, column: 29, scope: !1404)
!1468 = !DILocation(line: 588, column: 17, scope: !1404)
!1469 = !DILocation(line: 588, column: 17, scope: !1404, atomGroup: 11, atomRank: 2)
!1470 = !DILocation(line: 588, column: 17, scope: !1404, atomGroup: 11, atomRank: 1)
!1471 = !DILocation(line: 589, column: 27, scope: !1404)
!1472 = !DILocation(line: 589, column: 29, scope: !1404)
!1473 = !DILocation(line: 589, column: 15, scope: !1404)
!1474 = !DILocation(line: 589, column: 17, scope: !1404)
!1475 = !DILocation(line: 589, column: 17, scope: !1404, atomGroup: 12, atomRank: 2)
!1476 = !DILocation(line: 589, column: 17, scope: !1404, atomGroup: 12, atomRank: 1)
!1477 = !DILocation(line: 590, column: 27, scope: !1404)
!1478 = !DILocation(line: 590, column: 29, scope: !1404)
!1479 = !DILocation(line: 590, column: 15, scope: !1404)
!1480 = !DILocation(line: 590, column: 17, scope: !1404)
!1481 = !DILocation(line: 590, column: 17, scope: !1404, atomGroup: 13, atomRank: 2)
!1482 = !DILocation(line: 590, column: 17, scope: !1404, atomGroup: 13, atomRank: 1)
!1483 = !DILocation(line: 591, column: 65, scope: !1404)
!1484 = !DILocation(line: 591, column: 20, scope: !1404)
!1485 = !DILocation(line: 591, column: 77, scope: !1404)
!1486 = !DILocation(line: 591, column: 84, scope: !1404)
!1487 = !DILocation(line: 591, column: 90, scope: !1404)
!1488 = !DILocation(line: 591, column: 79, scope: !1404)
!1489 = !DILocation(line: 591, column: 98, scope: !1404)
!1490 = !DILocation(line: 591, column: 93, scope: !1404, atomGroup: 14, atomRank: 2)
!1491 = !DILocation(line: 591, column: 8, scope: !1404)
!1492 = !DILocation(line: 591, column: 17, scope: !1404, atomGroup: 14, atomRank: 1)
!1493 = !DILocation(line: 592, column: 77, scope: !1404)
!1494 = !DILocation(line: 592, column: 90, scope: !1404)
!1495 = !DILocation(line: 592, column: 79, scope: !1404)
!1496 = !DILocation(line: 592, column: 93, scope: !1404, atomGroup: 15, atomRank: 2)
!1497 = !DILocation(line: 592, column: 15, scope: !1404)
!1498 = !DILocation(line: 592, column: 17, scope: !1404, atomGroup: 15, atomRank: 1)
!1499 = !DILocation(line: 593, column: 77, scope: !1404)
!1500 = !DILocation(line: 593, column: 90, scope: !1404)
!1501 = !DILocation(line: 593, column: 79, scope: !1404)
!1502 = !DILocation(line: 593, column: 93, scope: !1404, atomGroup: 16, atomRank: 2)
!1503 = !DILocation(line: 593, column: 15, scope: !1404)
!1504 = !DILocation(line: 593, column: 17, scope: !1404, atomGroup: 16, atomRank: 1)
!1505 = !DILocation(line: 594, column: 1, scope: !1404, atomGroup: 17, atomRank: 1)
!1506 = distinct !DISubprogram(name: "EftGlow_SpawnNext", scope: !8, file: !8, line: 599, type: !1507, scopeLine: 599, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1509, keyInstructions: true)
!1507 = !DISubroutineType(types: !1508)
!1508 = !{null, !512, !30}
!1509 = !{!1510, !1511, !1512, !1513, !1514, !1515, !1516, !1517, !1518, !1519, !1520, !1521, !1522, !1523, !1524}
!1510 = !DILocalVariable(name: "e", arg: 1, scope: !1506, file: !8, line: 599, type: !512)
!1511 = !DILocalVariable(name: "objId", arg: 2, scope: !1506, file: !8, line: 599, type: !30)
!1512 = !DILocalVariable(name: "off", scope: !1506, file: !8, line: 600, type: !104)
!1513 = !DILocalVariable(name: "v", scope: !1506, file: !8, line: 601, type: !104)
!1514 = !DILocalVariable(name: "n", scope: !1506, file: !8, line: 602, type: !30)
!1515 = !DILocalVariable(name: "angle", scope: !1506, file: !8, line: 603, type: !3)
!1516 = !DILocalVariable(name: "step", scope: !1506, file: !8, line: 604, type: !3)
!1517 = !DILocalVariable(name: "p", scope: !1506, file: !8, line: 605, type: !875)
!1518 = !DILocalVariable(name: "q", scope: !1506, file: !8, line: 606, type: !875)
!1519 = !DILocalVariable(name: "odd", scope: !1506, file: !8, line: 607, type: !30)
!1520 = !DILocalVariable(name: "pair", scope: !1506, file: !8, line: 608, type: !30)
!1521 = !DILocalVariable(name: "bit", scope: !1506, file: !8, line: 609, type: !30)
!1522 = !DILocalVariable(name: "side", scope: !1506, file: !8, line: 610, type: !30)
!1523 = !DILocalVariable(name: "armL", scope: !1506, file: !8, line: 611, type: !30)
!1524 = !DILocalVariable(name: "armR", scope: !1506, file: !8, line: 612, type: !30)
!1525 = distinct !DIAssignID()
!1526 = !DILocation(line: 0, scope: !1506)
!1527 = distinct !DIAssignID()
!1528 = !DILocation(line: 600, column: 5, scope: !1506)
!1529 = !DILocation(line: 601, column: 5, scope: !1506)
!1530 = !DILocation(line: 602, column: 16, scope: !1506)
!1531 = !DILocation(line: 602, column: 16, scope: !1506, atomGroup: 1, atomRank: 2)
!1532 = !DILocation(line: 614, column: 12, scope: !1533)
!1533 = distinct !DILexicalBlock(scope: !1506, file: !8, line: 614, column: 9)
!1534 = !DILocation(line: 0, scope: !1533)
!1535 = !DILocation(line: 614, column: 17, scope: !1533, atomGroup: 4, atomRank: 1)
!1536 = !DILocation(line: 616, column: 24, scope: !1537)
!1537 = distinct !DILexicalBlock(scope: !1533, file: !8, line: 614, column: 26)
!1538 = !DILocation(line: 616, column: 31, scope: !1537)
!1539 = !DILocation(line: 616, column: 83, scope: !1537)
!1540 = !DILocation(line: 616, column: 50, scope: !1537, atomGroup: 6, atomRank: 2)
!1541 = !DILocation(line: 617, column: 19, scope: !1542, atomGroup: 7, atomRank: 2)
!1542 = distinct !DILexicalBlock(scope: !1537, file: !8, line: 617, column: 13)
!1543 = !DILocation(line: 617, column: 19, scope: !1542, atomGroup: 7, atomRank: 1)
!1544 = !DILocation(line: 618, column: 19, scope: !1545, atomGroup: 8, atomRank: 2)
!1545 = distinct !DILexicalBlock(scope: !1542, file: !8, line: 617, column: 40)
!1546 = !DILocation(line: 619, column: 9, scope: !1545)
!1547 = !DILocation(line: 622, column: 24, scope: !1548)
!1548 = distinct !DILexicalBlock(scope: !1549, file: !8, line: 620, column: 33)
!1549 = distinct !DILexicalBlock(scope: !1533, file: !8, line: 620, column: 16)
!1550 = !DILocation(line: 622, column: 31, scope: !1548)
!1551 = !DILocation(line: 622, column: 80, scope: !1548)
!1552 = !DILocation(line: 622, column: 47, scope: !1548, atomGroup: 11, atomRank: 2)
!1553 = !DILocation(line: 623, column: 19, scope: !1554, atomGroup: 12, atomRank: 2)
!1554 = distinct !DILexicalBlock(scope: !1548, file: !8, line: 623, column: 13)
!1555 = !DILocation(line: 623, column: 19, scope: !1554, atomGroup: 12, atomRank: 1)
!1556 = !DILocation(line: 624, column: 19, scope: !1557, atomGroup: 13, atomRank: 2)
!1557 = distinct !DILexicalBlock(scope: !1554, file: !8, line: 623, column: 37)
!1558 = !DILocation(line: 625, column: 9, scope: !1557)
!1559 = !DILocation(line: 628, column: 24, scope: !1560)
!1560 = distinct !DILexicalBlock(scope: !1561, file: !8, line: 626, column: 62)
!1561 = distinct !DILexicalBlock(scope: !1549, file: !8, line: 626, column: 16)
!1562 = !DILocation(line: 628, column: 31, scope: !1560)
!1563 = !DILocation(line: 628, column: 83, scope: !1560)
!1564 = !DILocation(line: 628, column: 50, scope: !1560, atomGroup: 18, atomRank: 2)
!1565 = !DILocation(line: 629, column: 19, scope: !1566, atomGroup: 19, atomRank: 2)
!1566 = distinct !DILexicalBlock(scope: !1560, file: !8, line: 629, column: 13)
!1567 = !DILocation(line: 629, column: 19, scope: !1566, atomGroup: 19, atomRank: 1)
!1568 = !DILocation(line: 630, column: 19, scope: !1569, atomGroup: 20, atomRank: 2)
!1569 = distinct !DILexicalBlock(scope: !1566, file: !8, line: 629, column: 40)
!1570 = !DILocation(line: 631, column: 9, scope: !1569)
!1571 = !DILocation(line: 634, column: 24, scope: !1572)
!1572 = distinct !DILexicalBlock(scope: !1573, file: !8, line: 632, column: 62)
!1573 = distinct !DILexicalBlock(scope: !1561, file: !8, line: 632, column: 16)
!1574 = !DILocation(line: 634, column: 31, scope: !1572)
!1575 = !DILocation(line: 634, column: 80, scope: !1572)
!1576 = !DILocation(line: 634, column: 47, scope: !1572, atomGroup: 25, atomRank: 2)
!1577 = !DILocation(line: 635, column: 19, scope: !1578, atomGroup: 26, atomRank: 2)
!1578 = distinct !DILexicalBlock(scope: !1572, file: !8, line: 635, column: 13)
!1579 = !DILocation(line: 635, column: 19, scope: !1578, atomGroup: 26, atomRank: 1)
!1580 = !DILocation(line: 636, column: 19, scope: !1581, atomGroup: 27, atomRank: 2)
!1581 = distinct !DILexicalBlock(scope: !1578, file: !8, line: 635, column: 37)
!1582 = !DILocation(line: 637, column: 9, scope: !1581)
!1583 = !DILocation(line: 640, column: 24, scope: !1584)
!1584 = distinct !DILexicalBlock(scope: !1573, file: !8, line: 638, column: 12)
!1585 = !DILocation(line: 640, column: 31, scope: !1584)
!1586 = !DILocation(line: 640, column: 83, scope: !1584)
!1587 = !DILocation(line: 640, column: 50, scope: !1584, atomGroup: 29, atomRank: 2)
!1588 = !DILocation(line: 641, column: 15, scope: !1589, atomGroup: 30, atomRank: 2)
!1589 = distinct !DILexicalBlock(scope: !1584, file: !8, line: 641, column: 13)
!1590 = !DILocation(line: 641, column: 15, scope: !1589, atomGroup: 30, atomRank: 1)
!1591 = !DILocation(line: 644, column: 19, scope: !1592, atomGroup: 32, atomRank: 2)
!1592 = distinct !DILexicalBlock(scope: !1584, file: !8, line: 644, column: 13)
!1593 = !DILocation(line: 644, column: 19, scope: !1592, atomGroup: 32, atomRank: 1)
!1594 = !DILocation(line: 645, column: 19, scope: !1595, atomGroup: 33, atomRank: 2)
!1595 = distinct !DILexicalBlock(scope: !1592, file: !8, line: 644, column: 37)
!1596 = !DILocation(line: 646, column: 9, scope: !1595)
!1597 = !DILocation(line: 648, column: 5, scope: !1506)
!1598 = !DILocation(line: 649, column: 5, scope: !1506)
!1599 = !DILocation(line: 650, column: 26, scope: !1506)
!1600 = !DILocation(line: 650, column: 37, scope: !1506)
!1601 = !DILocation(line: 650, column: 5, scope: !1506)
!1602 = !DILocation(line: 651, column: 9, scope: !1506)
!1603 = !DILocation(line: 651, column: 11, scope: !1506, atomGroup: 34, atomRank: 1)
!1604 = distinct !DIAssignID()
!1605 = !DILocation(line: 652, column: 19, scope: !1506)
!1606 = !DILocation(line: 652, column: 13, scope: !1506, atomGroup: 35, atomRank: 2)
!1607 = !DILocation(line: 653, column: 12, scope: !1608)
!1608 = distinct !DILexicalBlock(scope: !1506, file: !8, line: 653, column: 9)
!1609 = !DILocation(line: 653, column: 21, scope: !1608)
!1610 = !DILocation(line: 653, column: 21, scope: !1608, atomGroup: 36, atomRank: 2)
!1611 = !DILocation(line: 653, column: 21, scope: !1608, atomGroup: 36, atomRank: 1)
!1612 = !DILocation(line: 0, scope: !1608)
!1613 = !DILocation(line: 661, column: 14, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1506, file: !8, line: 661, column: 9)
!1615 = !DILocation(line: 661, column: 20, scope: !1614)
!1616 = !DILocation(line: 661, column: 20, scope: !1614, atomGroup: 42, atomRank: 2)
!1617 = !DILocation(line: 661, column: 9, scope: !1614, atomGroup: 42, atomRank: 1)
!1618 = !DILocation(line: 664, column: 9, scope: !1506, atomGroup: 44, atomRank: 3)
!1619 = !DILocation(line: 664, column: 9, scope: !1506, atomGroup: 44, atomRank: 2)
!1620 = !DILocation(line: 665, column: 11, scope: !1621, atomGroup: 45, atomRank: 2)
!1621 = distinct !DILexicalBlock(scope: !1506, file: !8, line: 665, column: 9)
!1622 = !DILocation(line: 665, column: 11, scope: !1621, atomGroup: 45, atomRank: 1)
!1623 = !DILocation(line: 669, column: 12, scope: !1624)
!1624 = distinct !DILexicalBlock(scope: !1506, file: !8, line: 669, column: 9)
!1625 = !DILocation(line: 669, column: 17, scope: !1624, atomGroup: 48, atomRank: 2)
!1626 = !DILocation(line: 669, column: 17, scope: !1624, atomGroup: 48, atomRank: 1)
!1627 = !DILocation(line: 670, column: 16, scope: !1628)
!1628 = distinct !DILexicalBlock(scope: !1629, file: !8, line: 670, column: 13)
!1629 = distinct !DILexicalBlock(scope: !1624, file: !8, line: 669, column: 25)
!1630 = !DILocation(line: 670, column: 22, scope: !1628)
!1631 = !DILocation(line: 670, column: 22, scope: !1628, atomGroup: 49, atomRank: 2)
!1632 = !DILocation(line: 670, column: 22, scope: !1628, atomGroup: 49, atomRank: 1)
!1633 = !DILocation(line: 672, column: 31, scope: !1634)
!1634 = distinct !DILexicalBlock(scope: !1628, file: !8, line: 672, column: 20)
!1635 = !DILocation(line: 672, column: 31, scope: !1634, atomGroup: 51, atomRank: 2)
!1636 = !DILocation(line: 672, column: 20, scope: !1634, atomGroup: 51, atomRank: 1)
!1637 = !DILocation(line: 673, column: 20, scope: !1638)
!1638 = distinct !DILexicalBlock(scope: !1639, file: !8, line: 673, column: 17)
!1639 = distinct !DILexicalBlock(scope: !1634, file: !8, line: 672, column: 37)
!1640 = !DILocation(line: 673, column: 26, scope: !1638, atomGroup: 52, atomRank: 2)
!1641 = !DILocation(line: 673, column: 26, scope: !1638, atomGroup: 52, atomRank: 1)
!1642 = !DILocation(line: 674, column: 23, scope: !1643)
!1643 = distinct !DILexicalBlock(scope: !1644, file: !8, line: 674, column: 21)
!1644 = distinct !DILexicalBlock(scope: !1638, file: !8, line: 673, column: 31)
!1645 = !DILocation(line: 674, column: 35, scope: !1643)
!1646 = !DILocation(line: 674, column: 35, scope: !1643, atomGroup: 53, atomRank: 2)
!1647 = !DILocation(line: 683, column: 13, scope: !1648, atomGroup: 239, atomRank: 1)
!1648 = distinct !DILexicalBlock(scope: !1629, file: !8, line: 683, column: 13)
!1649 = !DILocation(line: 681, column: 20, scope: !1650)
!1650 = distinct !DILexicalBlock(scope: !1634, file: !8, line: 680, column: 16)
!1651 = !DILocation(line: 681, column: 32, scope: !1650)
!1652 = !DILocation(line: 681, column: 36, scope: !1650, atomGroup: 56, atomRank: 3)
!1653 = !DILocation(line: 683, column: 13, scope: !1648, atomGroup: 57, atomRank: 1)
!1654 = !DILocation(line: 684, column: 17, scope: !1655, atomGroup: 58, atomRank: 3)
!1655 = distinct !DILexicalBlock(scope: !1648, file: !8, line: 683, column: 19)
!1656 = !DILocation(line: 684, column: 17, scope: !1655, atomGroup: 58, atomRank: 2)
!1657 = !DILocation(line: 685, column: 19, scope: !1658, atomGroup: 59, atomRank: 2)
!1658 = distinct !DILexicalBlock(scope: !1655, file: !8, line: 685, column: 17)
!1659 = !DILocation(line: 685, column: 19, scope: !1658, atomGroup: 59, atomRank: 1)
!1660 = !DILocation(line: 686, column: 26, scope: !1661)
!1661 = distinct !DILexicalBlock(scope: !1658, file: !8, line: 685, column: 25)
!1662 = !DILocation(line: 686, column: 26, scope: !1661, atomGroup: 60, atomRank: 2)
!1663 = !DILocation(line: 686, column: 26, scope: !1661, atomGroup: 60, atomRank: 1)
!1664 = !DILocation(line: 687, column: 30, scope: !1665)
!1665 = distinct !DILexicalBlock(scope: !1661, file: !8, line: 687, column: 21)
!1666 = !DILocation(line: 687, column: 30, scope: !1665, atomGroup: 61, atomRank: 2)
!1667 = !DILocation(line: 687, column: 30, scope: !1665, atomGroup: 61, atomRank: 1)
!1668 = !DILocation(line: 688, column: 21, scope: !1669)
!1669 = distinct !DILexicalBlock(scope: !1665, file: !8, line: 687, column: 35)
!1670 = !DILocation(line: 689, column: 17, scope: !1669)
!1671 = !DILocation(line: 693, column: 13, scope: !1506)
!1672 = !DILocation(line: 693, column: 13, scope: !1506, atomGroup: 62, atomRank: 2)
!1673 = !DILocation(line: 693, column: 13, scope: !1506, atomGroup: 62, atomRank: 1)
!1674 = !DILocation(line: 694, column: 18, scope: !1675, atomGroup: 63, atomRank: 2)
!1675 = distinct !DILexicalBlock(scope: !1506, file: !8, line: 694, column: 9)
!1676 = !DILocation(line: 694, column: 18, scope: !1675, atomGroup: 63, atomRank: 1)
!1677 = !DILocation(line: 695, column: 18, scope: !1678, atomGroup: 64, atomRank: 1)
!1678 = distinct !DILexicalBlock(scope: !1675, file: !8, line: 694, column: 24)
!1679 = !DILocation(line: 696, column: 16, scope: !1680)
!1680 = distinct !DILexicalBlock(scope: !1678, file: !8, line: 696, column: 13)
!1681 = !DILocation(line: 696, column: 22, scope: !1680)
!1682 = !DILocation(line: 696, column: 22, scope: !1680, atomGroup: 65, atomRank: 2)
!1683 = !DILocation(line: 696, column: 22, scope: !1680, atomGroup: 65, atomRank: 1)
!1684 = !DILocation(line: 697, column: 20, scope: !1685)
!1685 = distinct !DILexicalBlock(scope: !1680, file: !8, line: 696, column: 27)
!1686 = !DILocation(line: 697, column: 20, scope: !1685, atomGroup: 66, atomRank: 2)
!1687 = !DILocation(line: 698, column: 25, scope: !1688, atomGroup: 67, atomRank: 2)
!1688 = distinct !DILexicalBlock(scope: !1685, file: !8, line: 698, column: 17)
!1689 = !DILocation(line: 698, column: 25, scope: !1688, atomGroup: 67, atomRank: 1)
!1690 = !DILocation(line: 0, scope: !1688)
!1691 = !DILocation(line: 702, column: 22, scope: !1692, atomGroup: 69, atomRank: 2)
!1692 = distinct !DILexicalBlock(scope: !1680, file: !8, line: 701, column: 16)
!1693 = !DILocation(line: 702, column: 22, scope: !1692, atomGroup: 69, atomRank: 1)
!1694 = !DILocation(line: 703, column: 20, scope: !1692)
!1695 = !DILocation(line: 703, column: 20, scope: !1692, atomGroup: 70, atomRank: 2)
!1696 = !DILocation(line: 703, column: 20, scope: !1692, atomGroup: 70, atomRank: 1)
!1697 = !DILocation(line: 704, column: 25, scope: !1698, atomGroup: 71, atomRank: 2)
!1698 = distinct !DILexicalBlock(scope: !1692, file: !8, line: 704, column: 17)
!1699 = !DILocation(line: 704, column: 25, scope: !1698, atomGroup: 71, atomRank: 1)
!1700 = !DILocation(line: 705, column: 25, scope: !1701, atomGroup: 72, atomRank: 1)
!1701 = distinct !DILexicalBlock(scope: !1698, file: !8, line: 704, column: 32)
!1702 = !DILocation(line: 706, column: 31, scope: !1701)
!1703 = !DILocation(line: 706, column: 44, scope: !1701)
!1704 = !DILocation(line: 706, column: 57, scope: !1701)
!1705 = !DILocation(line: 706, column: 52, scope: !1701)
!1706 = !DILocation(line: 706, column: 69, scope: !1701)
!1707 = !DILocation(line: 706, column: 90, scope: !1701)
!1708 = !DILocation(line: 706, column: 85, scope: !1701)
!1709 = !DILocation(line: 706, column: 102, scope: !1701)
!1710 = !DILocation(line: 706, column: 83, scope: !1701)
!1711 = !DILocation(line: 706, column: 49, scope: !1701, atomGroup: 73, atomRank: 2)
!1712 = !DILocation(line: 706, column: 29, scope: !1701, atomGroup: 73, atomRank: 1)
!1713 = !DILocation(line: 707, column: 31, scope: !1701)
!1714 = !DILocation(line: 707, column: 44, scope: !1701)
!1715 = !DILocation(line: 707, column: 57, scope: !1701)
!1716 = !DILocation(line: 707, column: 52, scope: !1701)
!1717 = !DILocation(line: 707, column: 69, scope: !1701)
!1718 = !DILocation(line: 707, column: 90, scope: !1701)
!1719 = !DILocation(line: 707, column: 85, scope: !1701)
!1720 = !DILocation(line: 707, column: 102, scope: !1701)
!1721 = !DILocation(line: 707, column: 83, scope: !1701)
!1722 = !DILocation(line: 707, column: 49, scope: !1701, atomGroup: 74, atomRank: 2)
!1723 = !DILocation(line: 707, column: 27, scope: !1701)
!1724 = !DILocation(line: 707, column: 29, scope: !1701, atomGroup: 74, atomRank: 1)
!1725 = !DILocation(line: 708, column: 13, scope: !1701)
!1726 = !DILocation(line: 711, column: 1, scope: !1506)
!1727 = !DILocation(line: 711, column: 1, scope: !1506, atomGroup: 75, atomRank: 1)
!1728 = !DISubprogram(name: "Vec3_Set", scope: !8, file: !8, line: 54, type: !1729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1729 = !DISubroutineType(types: !1730)
!1730 = !{null, !103, !3, !3, !3}
!1731 = distinct !DISubprogram(name: "EftGlow_Begin", scope: !8, file: !8, line: 714, type: !1732, scopeLine: 714, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1735, keyInstructions: true)
!1732 = !DISubroutineType(types: !1733)
!1733 = !{null, !512, !1734}
!1734 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!1735 = !{!1736, !1737, !1738, !1739, !1740}
!1736 = !DILocalVariable(name: "e", arg: 1, scope: !1731, file: !8, line: 714, type: !512)
!1737 = !DILocalVariable(name: "arg", arg: 2, scope: !1731, file: !8, line: 714, type: !1734)
!1738 = !DILocalVariable(name: "m", scope: !1731, file: !8, line: 715, type: !362)
!1739 = !DILocalVariable(name: "i", scope: !1731, file: !8, line: 716, type: !30)
!1740 = !DILocalVariable(name: "j", scope: !1731, file: !8, line: 717, type: !30)
!1741 = distinct !DIAssignID()
!1742 = !DILocation(line: 0, scope: !1731)
!1743 = !DILocation(line: 715, column: 5, scope: !1731)
!1744 = !DILocation(line: 719, column: 14, scope: !1731, atomGroup: 1, atomRank: 1)
!1745 = !DILocation(line: 720, column: 42, scope: !1731)
!1746 = !DILocation(line: 720, column: 15, scope: !1731, atomGroup: 2, atomRank: 2)
!1747 = !DILocation(line: 720, column: 8, scope: !1731)
!1748 = !DILocation(line: 720, column: 13, scope: !1731, atomGroup: 2, atomRank: 1)
!1749 = !DILocation(line: 721, column: 8, scope: !1731)
!1750 = !DILocation(line: 721, column: 13, scope: !1731, atomGroup: 3, atomRank: 1)
!1751 = !DILocation(line: 722, column: 16, scope: !1731, atomGroup: 4, atomRank: 2)
!1752 = !DILocation(line: 722, column: 8, scope: !1731)
!1753 = !DILocation(line: 722, column: 14, scope: !1731, atomGroup: 4, atomRank: 1)
!1754 = !DILocation(line: 723, column: 8, scope: !1731)
!1755 = !DILocation(line: 723, column: 15, scope: !1731, atomGroup: 5, atomRank: 1)
!1756 = !DILocation(line: 724, column: 8, scope: !1731)
!1757 = !DILocation(line: 724, column: 15, scope: !1731, atomGroup: 6, atomRank: 1)
!1758 = !DILocation(line: 725, column: 8, scope: !1731)
!1759 = !DILocation(line: 725, column: 14, scope: !1731, atomGroup: 7, atomRank: 1)
!1760 = !DILocation(line: 727, column: 31, scope: !1761)
!1761 = distinct !DILexicalBlock(scope: !1762, file: !8, line: 726, column: 30)
!1762 = distinct !DILexicalBlock(scope: !1731, file: !8, line: 726, column: 5)
!1763 = !DILocation(line: 727, column: 39, scope: !1761)
!1764 = !DILocation(line: 727, column: 52, scope: !1761)
!1765 = !DILocation(line: 727, column: 60, scope: !1761)
!1766 = !DILocation(line: 727, column: 9, scope: !1761)
!1767 = !DILocation(line: 727, column: 67, scope: !1761)
!1768 = !DILocation(line: 729, column: 19, scope: !1731)
!1769 = !DILocation(line: 729, column: 32, scope: !1731)
!1770 = !DILocation(line: 729, column: 45, scope: !1731)
!1771 = !DILocation(line: 729, column: 40, scope: !1731)
!1772 = !DILocation(line: 729, column: 57, scope: !1731)
!1773 = !DILocation(line: 729, column: 78, scope: !1731)
!1774 = !DILocation(line: 729, column: 73, scope: !1731)
!1775 = !DILocation(line: 729, column: 90, scope: !1731)
!1776 = !DILocation(line: 729, column: 71, scope: !1731)
!1777 = !DILocation(line: 729, column: 37, scope: !1731, atomGroup: 13, atomRank: 2)
!1778 = !DILocation(line: 729, column: 8, scope: !1731)
!1779 = !DILocation(line: 729, column: 17, scope: !1731, atomGroup: 13, atomRank: 1)
!1780 = !DILocation(line: 730, column: 19, scope: !1731)
!1781 = !DILocation(line: 730, column: 32, scope: !1731)
!1782 = !DILocation(line: 730, column: 45, scope: !1731)
!1783 = !DILocation(line: 730, column: 40, scope: !1731)
!1784 = !DILocation(line: 730, column: 57, scope: !1731)
!1785 = !DILocation(line: 730, column: 78, scope: !1731)
!1786 = !DILocation(line: 730, column: 73, scope: !1731)
!1787 = !DILocation(line: 730, column: 90, scope: !1731)
!1788 = !DILocation(line: 730, column: 71, scope: !1731)
!1789 = !DILocation(line: 730, column: 37, scope: !1731, atomGroup: 14, atomRank: 2)
!1790 = !DILocation(line: 730, column: 15, scope: !1731)
!1791 = !DILocation(line: 730, column: 17, scope: !1731, atomGroup: 14, atomRank: 1)
!1792 = !DILocation(line: 731, column: 19, scope: !1731)
!1793 = !DILocation(line: 731, column: 32, scope: !1731)
!1794 = !DILocation(line: 731, column: 32, scope: !1731, atomGroup: 15, atomRank: 2)
!1795 = !DILocation(line: 731, column: 15, scope: !1731)
!1796 = !DILocation(line: 731, column: 17, scope: !1731, atomGroup: 15, atomRank: 1)
!1797 = !DILocation(line: 732, column: 27, scope: !1731)
!1798 = !DILocation(line: 732, column: 38, scope: !1731)
!1799 = !DILocation(line: 732, column: 5, scope: !1731)
!1800 = !DILocation(line: 734, column: 19, scope: !1801)
!1801 = distinct !DILexicalBlock(scope: !1802, file: !8, line: 733, column: 30)
!1802 = distinct !DILexicalBlock(scope: !1731, file: !8, line: 733, column: 5)
!1803 = !DILocation(line: 734, column: 9, scope: !1801)
!1804 = !DILocation(line: 736, column: 8, scope: !1731)
!1805 = !DILocation(line: 736, column: 13, scope: !1731, atomGroup: 21, atomRank: 1)
!1806 = !DILocation(line: 737, column: 19, scope: !1731)
!1807 = !DILocation(line: 737, column: 32, scope: !1731)
!1808 = !DILocation(line: 737, column: 32, scope: !1731, atomGroup: 22, atomRank: 2)
!1809 = !DILocation(line: 737, column: 8, scope: !1731)
!1810 = !DILocation(line: 737, column: 17, scope: !1731, atomGroup: 22, atomRank: 1)
!1811 = !DILocation(line: 738, column: 8, scope: !1731)
!1812 = !DILocation(line: 738, column: 14, scope: !1731, atomGroup: 23, atomRank: 1)
!1813 = !DILocation(line: 739, column: 8, scope: !1731)
!1814 = !DILocation(line: 739, column: 13, scope: !1731, atomGroup: 24, atomRank: 1)
!1815 = !DILocation(line: 740, column: 37, scope: !1731)
!1816 = !DILocation(line: 740, column: 16, scope: !1731)
!1817 = !DILocation(line: 740, column: 45, scope: !1731, atomGroup: 25, atomRank: 2)
!1818 = !DILocation(line: 740, column: 8, scope: !1731)
!1819 = !DILocation(line: 740, column: 14, scope: !1731, atomGroup: 25, atomRank: 1)
!1820 = !DILocation(line: 741, column: 1, scope: !1731)
!1821 = !DILocation(line: 741, column: 1, scope: !1731, atomGroup: 26, atomRank: 1)
!1822 = !DISubprogram(name: "BtlCharApi_GetActionFxKind", scope: !8, file: !8, line: 65, type: !1823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1823 = !DISubroutineType(types: !1824)
!1824 = !{!30, !30}
!1825 = !DISubprogram(name: "Mtx_Copy", scope: !8, file: !8, line: 50, type: !1826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1826 = !DISubroutineType(types: !1827)
!1827 = !{null, !361, !361}
!1828 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !8, file: !8, line: 64, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1829 = distinct !DISubprogram(name: "EftGlow_UpdateFrames", scope: !8, file: !8, line: 744, type: !1507, scopeLine: 744, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1830, keyInstructions: true)
!1830 = !{!1831, !1832, !1833}
!1831 = !DILocalVariable(name: "e", arg: 1, scope: !1829, file: !8, line: 744, type: !512)
!1832 = !DILocalVariable(name: "objId", arg: 2, scope: !1829, file: !8, line: 744, type: !30)
!1833 = !DILocalVariable(name: "i", scope: !1829, file: !8, line: 745, type: !30)
!1834 = !DILocation(line: 0, scope: !1829)
!1835 = !DILocation(line: 747, column: 12, scope: !1836)
!1836 = distinct !DILexicalBlock(scope: !1829, file: !8, line: 747, column: 9)
!1837 = !DILocation(line: 747, column: 18, scope: !1836)
!1838 = !DILocation(line: 747, column: 18, scope: !1836, atomGroup: 1, atomRank: 2)
!1839 = !DILocation(line: 747, column: 18, scope: !1836, atomGroup: 1, atomRank: 1)
!1840 = !DILocation(line: 752, column: 31, scope: !1841)
!1841 = distinct !DILexicalBlock(scope: !1836, file: !8, line: 751, column: 12)
!1842 = !DILocation(line: 752, column: 51, scope: !1841)
!1843 = !DILocation(line: 752, column: 9, scope: !1841)
!1844 = !DILocation(line: 757, column: 1, scope: !1829, atomGroup: 12, atomRank: 1)
!1845 = !DILocation(line: 0, scope: !1836)
!1846 = distinct !DISubprogram(name: "EftGlow_Emit", scope: !8, file: !8, line: 760, type: !1507, scopeLine: 760, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1847, keyInstructions: true)
!1847 = !{!1848, !1849, !1850, !1851}
!1848 = !DILocalVariable(name: "e", arg: 1, scope: !1846, file: !8, line: 760, type: !512)
!1849 = !DILocalVariable(name: "objId", arg: 2, scope: !1846, file: !8, line: 760, type: !30)
!1850 = !DILocalVariable(name: "n", scope: !1846, file: !8, line: 761, type: !30)
!1851 = !DILocalVariable(name: "i", scope: !1846, file: !8, line: 762, type: !30)
!1852 = !DILocation(line: 0, scope: !1846)
!1853 = !DILocation(line: 764, column: 12, scope: !1854)
!1854 = distinct !DILexicalBlock(scope: !1846, file: !8, line: 764, column: 9)
!1855 = !DILocation(line: 764, column: 17, scope: !1854, atomGroup: 1, atomRank: 2)
!1856 = !DILocation(line: 764, column: 17, scope: !1854, atomGroup: 1, atomRank: 1)
!1857 = !DILocation(line: 766, column: 25, scope: !1858, atomGroup: 3, atomRank: 2)
!1858 = distinct !DILexicalBlock(scope: !1859, file: !8, line: 766, column: 13)
!1859 = distinct !DILexicalBlock(scope: !1854, file: !8, line: 764, column: 25)
!1860 = !DILocation(line: 0, scope: !1859)
!1861 = !DILocation(line: 769, column: 9, scope: !1859)
!1862 = !DILocation(line: 770, column: 13, scope: !1863)
!1863 = distinct !DILexicalBlock(scope: !1859, file: !8, line: 769, column: 23)
!1864 = !DILocation(line: 771, column: 14, scope: !1863, atomGroup: 7, atomRank: 2)
!1865 = !DILocation(line: 769, column: 18, scope: !1859, atomGroup: 5, atomRank: 1)
!1866 = !DILocation(line: 769, column: 9, scope: !1859, atomGroup: 6, atomRank: 1)
!1867 = distinct !{!1867, !1861, !1868}
!1868 = !DILocation(line: 772, column: 9, scope: !1859)
!1869 = !DILocation(line: 774, column: 1, scope: !1846, atomGroup: 8, atomRank: 1)
!1870 = distinct !DISubprogram(name: "EftGlow_Step", scope: !8, file: !8, line: 777, type: !1507, scopeLine: 777, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1871, keyInstructions: true)
!1871 = !{!1872, !1873, !1874, !1875}
!1872 = !DILocalVariable(name: "e", arg: 1, scope: !1870, file: !8, line: 777, type: !512)
!1873 = !DILocalVariable(name: "objId", arg: 2, scope: !1870, file: !8, line: 777, type: !30)
!1874 = !DILocalVariable(name: "i", scope: !1870, file: !8, line: 778, type: !30)
!1875 = !DILocalVariable(name: "step", scope: !1870, file: !8, line: 779, type: !3)
!1876 = !DILocation(line: 0, scope: !1870)
!1877 = !DILocation(line: 781, column: 14, scope: !1878)
!1878 = distinct !DILexicalBlock(scope: !1870, file: !8, line: 781, column: 9)
!1879 = !DILocation(line: 781, column: 20, scope: !1878)
!1880 = !DILocation(line: 781, column: 20, scope: !1878, atomGroup: 1, atomRank: 2)
!1881 = !DILocation(line: 781, column: 9, scope: !1878, atomGroup: 1, atomRank: 1)
!1882 = !DILocation(line: 782, column: 9, scope: !1883)
!1883 = distinct !DILexicalBlock(scope: !1878, file: !8, line: 781, column: 26)
!1884 = !DILocation(line: 783, column: 5, scope: !1883)
!1885 = !DILocation(line: 785, column: 38, scope: !1886)
!1886 = distinct !DILexicalBlock(scope: !1887, file: !8, line: 784, column: 30)
!1887 = distinct !DILexicalBlock(scope: !1870, file: !8, line: 784, column: 5)
!1888 = !DILocation(line: 785, column: 51, scope: !1886)
!1889 = !DILocation(line: 785, column: 59, scope: !1886)
!1890 = !DILocation(line: 785, column: 9, scope: !1886)
!1891 = !DILocation(line: 785, column: 66, scope: !1886)
!1892 = !DILocation(line: 0, scope: !1829, inlinedAt: !1893)
!1893 = distinct !DILocation(line: 787, column: 5, scope: !1870)
!1894 = !DILocation(line: 747, column: 12, scope: !1836, inlinedAt: !1893)
!1895 = !DILocation(line: 747, column: 18, scope: !1836, inlinedAt: !1893)
!1896 = !DILocation(line: 747, column: 18, scope: !1836, inlinedAt: !1893, atomGroup: 1, atomRank: 2)
!1897 = !DILocation(line: 747, column: 18, scope: !1836, inlinedAt: !1893, atomGroup: 1, atomRank: 1)
!1898 = !DILocation(line: 752, column: 31, scope: !1841, inlinedAt: !1893)
!1899 = !DILocation(line: 752, column: 51, scope: !1841, inlinedAt: !1893)
!1900 = !DILocation(line: 752, column: 9, scope: !1841, inlinedAt: !1893)
!1901 = !DILocation(line: 757, column: 1, scope: !1829, inlinedAt: !1893, atomGroup: 12, atomRank: 1)
!1902 = !DILocation(line: 0, scope: !1836, inlinedAt: !1893)
!1903 = !DILocation(line: 0, scope: !1846, inlinedAt: !1904)
!1904 = distinct !DILocation(line: 788, column: 5, scope: !1870)
!1905 = !DILocation(line: 764, column: 12, scope: !1854, inlinedAt: !1904)
!1906 = !DILocation(line: 764, column: 17, scope: !1854, inlinedAt: !1904, atomGroup: 1, atomRank: 2)
!1907 = !DILocation(line: 764, column: 17, scope: !1854, inlinedAt: !1904, atomGroup: 1, atomRank: 1)
!1908 = !DILocation(line: 766, column: 25, scope: !1858, inlinedAt: !1904, atomGroup: 3, atomRank: 2)
!1909 = !DILocation(line: 0, scope: !1859, inlinedAt: !1904)
!1910 = !DILocation(line: 769, column: 9, scope: !1859, inlinedAt: !1904)
!1911 = !DILocation(line: 770, column: 13, scope: !1863, inlinedAt: !1904)
!1912 = !DILocation(line: 771, column: 14, scope: !1863, inlinedAt: !1904, atomGroup: 7, atomRank: 2)
!1913 = !DILocation(line: 769, column: 18, scope: !1859, inlinedAt: !1904, atomGroup: 5, atomRank: 1)
!1914 = !DILocation(line: 769, column: 9, scope: !1859, inlinedAt: !1904, atomGroup: 6, atomRank: 1)
!1915 = distinct !{!1915, !1910, !1916}
!1916 = !DILocation(line: 772, column: 9, scope: !1859, inlinedAt: !1904)
!1917 = !DILocation(line: 789, column: 12, scope: !1918)
!1918 = distinct !DILexicalBlock(scope: !1870, file: !8, line: 789, column: 9)
!1919 = !DILocation(line: 789, column: 17, scope: !1918, atomGroup: 7, atomRank: 1)
!1920 = !DILocation(line: 791, column: 36, scope: !1921)
!1921 = distinct !DILexicalBlock(scope: !1922, file: !8, line: 790, column: 27)
!1922 = distinct !DILexicalBlock(scope: !1923, file: !8, line: 790, column: 13)
!1923 = distinct !DILexicalBlock(scope: !1918, file: !8, line: 789, column: 23)
!1924 = !DILocation(line: 791, column: 49, scope: !1921)
!1925 = !DILocation(line: 791, column: 34, scope: !1921, atomGroup: 9, atomRank: 2)
!1926 = !DILocation(line: 792, column: 16, scope: !1921)
!1927 = !DILocation(line: 792, column: 22, scope: !1921)
!1928 = !DILocation(line: 792, column: 22, scope: !1921, atomGroup: 10, atomRank: 2)
!1929 = !DILocation(line: 792, column: 22, scope: !1921, atomGroup: 10, atomRank: 1)
!1930 = !DILocation(line: 793, column: 26, scope: !1931, atomGroup: 11, atomRank: 2)
!1931 = distinct !DILexicalBlock(scope: !1921, file: !8, line: 793, column: 17)
!1932 = !DILocation(line: 793, column: 26, scope: !1931, atomGroup: 11, atomRank: 1)
!1933 = !DILocation(line: 794, column: 26, scope: !1934, atomGroup: 12, atomRank: 1)
!1934 = distinct !DILexicalBlock(scope: !1931, file: !8, line: 793, column: 44)
!1935 = !DILocation(line: 796, column: 13, scope: !1934)
!1936 = !DILocation(line: 798, column: 36, scope: !1937)
!1937 = distinct !DILexicalBlock(scope: !1922, file: !8, line: 797, column: 16)
!1938 = !DILocation(line: 798, column: 49, scope: !1937)
!1939 = !DILocation(line: 798, column: 34, scope: !1937, atomGroup: 14, atomRank: 2)
!1940 = !DILocation(line: 799, column: 16, scope: !1937)
!1941 = !DILocation(line: 799, column: 22, scope: !1937)
!1942 = !DILocation(line: 799, column: 22, scope: !1937, atomGroup: 15, atomRank: 2)
!1943 = !DILocation(line: 799, column: 22, scope: !1937, atomGroup: 15, atomRank: 1)
!1944 = !DILocation(line: 800, column: 26, scope: !1945, atomGroup: 16, atomRank: 2)
!1945 = distinct !DILexicalBlock(scope: !1937, file: !8, line: 800, column: 17)
!1946 = !DILocation(line: 800, column: 26, scope: !1945, atomGroup: 16, atomRank: 1)
!1947 = !DILocation(line: 801, column: 26, scope: !1948, atomGroup: 17, atomRank: 1)
!1948 = distinct !DILexicalBlock(scope: !1945, file: !8, line: 800, column: 37)
!1949 = !DILocation(line: 802, column: 26, scope: !1948)
!1950 = !DILocation(line: 802, column: 26, scope: !1948, atomGroup: 18, atomRank: 2)
!1951 = !DILocation(line: 802, column: 26, scope: !1948, atomGroup: 18, atomRank: 1)
!1952 = !DILocation(line: 804, column: 13, scope: !1948)
!1953 = !DILocation(line: 0, scope: !1922)
!1954 = !DILocation(line: 807, column: 1, scope: !1870, atomGroup: 20, atomRank: 1)
!1955 = !DISubprogram(name: "EftAura_IsVisible", scope: !8, file: !8, line: 68, type: !1823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1956 = distinct !DISubprogram(name: "EftGlow_FreeParts", scope: !8, file: !8, line: 810, type: !1957, scopeLine: 810, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1959, keyInstructions: true)
!1957 = !DISubroutineType(types: !1958)
!1958 = !{null, !30}
!1959 = !{!1960, !1961, !1963}
!1960 = !DILocalVariable(name: "objId", arg: 1, scope: !1956, file: !8, line: 810, type: !30)
!1961 = !DILocalVariable(name: "link", scope: !1956, file: !8, line: 811, type: !1962)
!1962 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !875, size: 32)
!1963 = !DILocalVariable(name: "p", scope: !1956, file: !8, line: 812, type: !875)
!1964 = !DILocation(line: 0, scope: !1956)
!1965 = !DILocation(line: 811, column: 60, scope: !1956)
!1966 = !DILocation(line: 811, column: 70, scope: !1956, atomGroup: 1, atomRank: 2)
!1967 = !DILocation(line: 814, column: 12, scope: !1956)
!1968 = !DILocation(line: 814, column: 18, scope: !1956, atomGroup: 336, atomRank: 1)
!1969 = !DILocation(line: 814, column: 5, scope: !1956, atomGroup: 337, atomRank: 1)
!1970 = !DILocation(line: 816, column: 16, scope: !1971)
!1971 = distinct !DILexicalBlock(scope: !1972, file: !8, line: 816, column: 13)
!1972 = distinct !DILexicalBlock(scope: !1956, file: !8, line: 814, column: 24)
!1973 = !DILocation(line: 816, column: 13, scope: !1971)
!1974 = !DILocation(line: 816, column: 22, scope: !1971, atomGroup: 5, atomRank: 2)
!1975 = !DILocation(line: 0, scope: !1971)
!1976 = !DILocation(line: 816, column: 22, scope: !1971, atomGroup: 5, atomRank: 1)
!1977 = !DILocation(line: 819, column: 24, scope: !1978, atomGroup: 7, atomRank: 2)
!1978 = distinct !DILexicalBlock(scope: !1971, file: !8, line: 818, column: 16)
!1979 = !DILocation(line: 819, column: 19, scope: !1978, atomGroup: 7, atomRank: 1)
!1980 = !DILocation(line: 820, column: 23, scope: !1978)
!1981 = !DILocation(line: 820, column: 33, scope: !1978)
!1982 = !DILocation(line: 820, column: 33, scope: !1978, atomGroup: 8, atomRank: 2)
!1983 = !DILocation(line: 820, column: 21, scope: !1978, atomGroup: 8, atomRank: 1)
!1984 = !DILocation(line: 821, column: 13, scope: !1978)
!1985 = !DILocation(line: 821, column: 23, scope: !1978)
!1986 = !DILocation(line: 821, column: 28, scope: !1978, atomGroup: 9, atomRank: 1)
!1987 = !DILocation(line: 814, column: 18, scope: !1956, atomGroup: 2, atomRank: 1)
!1988 = !DILocation(line: 814, column: 5, scope: !1956, atomGroup: 3, atomRank: 1)
!1989 = distinct !{!1989, !1990, !1991}
!1990 = !DILocation(line: 814, column: 5, scope: !1956)
!1991 = !DILocation(line: 823, column: 5, scope: !1956)
!1992 = !DILocation(line: 824, column: 1, scope: !1956, atomGroup: 10, atomRank: 1)
!1993 = distinct !DISubprogram(name: "EftGlow_StepParts", scope: !8, file: !8, line: 827, type: !1507, scopeLine: 827, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1994, keyInstructions: true)
!1994 = !{!1995, !1996, !1997, !1998, !1999, !2000, !2001, !2002, !2003, !2004, !2005, !2017, !2018}
!1995 = !DILocalVariable(name: "e", arg: 1, scope: !1993, file: !8, line: 827, type: !512)
!1996 = !DILocalVariable(name: "objId", arg: 2, scope: !1993, file: !8, line: 827, type: !30)
!1997 = !DILocalVariable(name: "rot", scope: !1993, file: !8, line: 828, type: !362)
!1998 = !DILocalVariable(name: "frame", scope: !1993, file: !8, line: 829, type: !362)
!1999 = !DILocalVariable(name: "a", scope: !1993, file: !8, line: 830, type: !104)
!2000 = !DILocalVariable(name: "b", scope: !1993, file: !8, line: 831, type: !104)
!2001 = !DILocalVariable(name: "drift", scope: !1993, file: !8, line: 832, type: !104)
!2002 = !DILocalVariable(name: "c", scope: !1993, file: !8, line: 833, type: !104)
!2003 = !DILocalVariable(name: "link", scope: !1993, file: !8, line: 834, type: !1962)
!2004 = !DILocalVariable(name: "p", scope: !1993, file: !8, line: 835, type: !875)
!2005 = !DILocalVariable(name: "inv", scope: !2006, file: !8, line: 887, type: !3)
!2006 = distinct !DILexicalBlock(scope: !2007, file: !8, line: 886, column: 38)
!2007 = distinct !DILexicalBlock(scope: !2008, file: !8, line: 886, column: 21)
!2008 = distinct !DILexicalBlock(scope: !2009, file: !8, line: 885, column: 50)
!2009 = distinct !DILexicalBlock(scope: !2010, file: !8, line: 885, column: 17)
!2010 = distinct !DILexicalBlock(scope: !2011, file: !8, line: 884, column: 60)
!2011 = distinct !DILexicalBlock(scope: !2012, file: !8, line: 884, column: 13)
!2012 = distinct !DILexicalBlock(scope: !2013, file: !8, line: 847, column: 20)
!2013 = distinct !DILexicalBlock(scope: !2014, file: !8, line: 843, column: 17)
!2014 = distinct !DILexicalBlock(scope: !2015, file: !8, line: 842, column: 32)
!2015 = distinct !DILexicalBlock(scope: !2016, file: !8, line: 842, column: 13)
!2016 = distinct !DILexicalBlock(scope: !1993, file: !8, line: 840, column: 24)
!2017 = !DILocalVariable(name: "d", scope: !2006, file: !8, line: 888, type: !3)
!2018 = !DILocalVariable(name: "t", scope: !2019, file: !8, line: 900, type: !3)
!2019 = distinct !DILexicalBlock(scope: !2020, file: !8, line: 899, column: 27)
!2020 = distinct !DILexicalBlock(scope: !2012, file: !8, line: 899, column: 13)
!2021 = distinct !DIAssignID()
!2022 = !DILocation(line: 0, scope: !1993)
!2023 = distinct !DIAssignID()
!2024 = distinct !DIAssignID()
!2025 = distinct !DIAssignID()
!2026 = distinct !DIAssignID()
!2027 = distinct !DIAssignID()
!2028 = !DILocation(line: 828, column: 5, scope: !1993)
!2029 = !DILocation(line: 829, column: 5, scope: !1993)
!2030 = !DILocation(line: 830, column: 5, scope: !1993)
!2031 = !DILocation(line: 831, column: 5, scope: !1993)
!2032 = !DILocation(line: 832, column: 5, scope: !1993)
!2033 = !DILocation(line: 833, column: 5, scope: !1993)
!2034 = !DILocation(line: 837, column: 8, scope: !1993)
!2035 = !DILocation(line: 837, column: 13, scope: !1993, atomGroup: 1, atomRank: 1)
!2036 = !DILocation(line: 838, column: 5, scope: !1993)
!2037 = !DILocation(line: 839, column: 13, scope: !1993)
!2038 = !DILocation(line: 839, column: 23, scope: !1993, atomGroup: 2, atomRank: 2)
!2039 = !DILocation(line: 840, column: 12, scope: !1993)
!2040 = !DILocation(line: 840, column: 18, scope: !1993, atomGroup: 338, atomRank: 1)
!2041 = !DILocation(line: 840, column: 5, scope: !1993, atomGroup: 339, atomRank: 1)
!2042 = !DILocation(line: 842, column: 16, scope: !2015)
!2043 = !DILocation(line: 842, column: 13, scope: !2015)
!2044 = !DILocation(line: 842, column: 22, scope: !2015, atomGroup: 6, atomRank: 2)
!2045 = !DILocation(line: 842, column: 22, scope: !2015, atomGroup: 6, atomRank: 1)
!2046 = !DILocation(line: 843, column: 22, scope: !2013)
!2047 = !DILocation(line: 843, column: 27, scope: !2013, atomGroup: 7, atomRank: 2)
!2048 = !DILocation(line: 843, column: 17, scope: !2013, atomGroup: 7, atomRank: 1)
!2049 = !DILocation(line: 844, column: 28, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2013, file: !8, line: 843, column: 38)
!2051 = !DILocation(line: 844, column: 28, scope: !2050, atomGroup: 8, atomRank: 2)
!2052 = !DILocation(line: 844, column: 23, scope: !2050, atomGroup: 8, atomRank: 1)
!2053 = !DILocation(line: 845, column: 27, scope: !2050)
!2054 = !DILocation(line: 845, column: 37, scope: !2050)
!2055 = !DILocation(line: 845, column: 37, scope: !2050, atomGroup: 9, atomRank: 2)
!2056 = !DILocation(line: 845, column: 25, scope: !2050, atomGroup: 9, atomRank: 1)
!2057 = !DILocation(line: 846, column: 17, scope: !2050)
!2058 = !DILocation(line: 846, column: 27, scope: !2050)
!2059 = !DILocation(line: 846, column: 32, scope: !2050, atomGroup: 10, atomRank: 1)
!2060 = !DILocation(line: 847, column: 13, scope: !2050)
!2061 = !DILocation(line: 848, column: 39, scope: !2012)
!2062 = !DILocation(line: 848, column: 27, scope: !2012)
!2063 = !DILocation(line: 848, column: 9, scope: !2012)
!2064 = !DILocation(line: 849, column: 17, scope: !2012)
!2065 = !DILocation(line: 849, column: 17, scope: !2012, atomGroup: 11, atomRank: 2)
!2066 = !DILocation(line: 850, column: 22, scope: !2067, atomGroup: 12, atomRank: 1)
!2067 = distinct !DILexicalBlock(scope: !2012, file: !8, line: 850, column: 13)
!2068 = !DILocation(line: 0, scope: !2012)
!2069 = !DILocation(line: 853, column: 37, scope: !2012)
!2070 = !DILocation(line: 853, column: 33, scope: !2012)
!2071 = !DILocation(line: 853, column: 9, scope: !2012)
!2072 = !DILocation(line: 854, column: 22, scope: !2012)
!2073 = !DILocation(line: 854, column: 18, scope: !2012)
!2074 = !DILocation(line: 854, column: 42, scope: !2012)
!2075 = !DILocation(line: 854, column: 28, scope: !2012)
!2076 = !DILocation(line: 854, column: 9, scope: !2012)
!2077 = !DILocation(line: 855, column: 35, scope: !2012)
!2078 = !DILocation(line: 855, column: 31, scope: !2012)
!2079 = !DILocation(line: 855, column: 52, scope: !2012)
!2080 = !DILocation(line: 855, column: 49, scope: !2012)
!2081 = !DILocation(line: 855, column: 62, scope: !2012)
!2082 = !DILocation(line: 855, column: 73, scope: !2012)
!2083 = !DILocation(line: 855, column: 68, scope: !2012)
!2084 = !DILocation(line: 0, scope: !320, inlinedAt: !2085)
!2085 = distinct !DILocation(line: 855, column: 9, scope: !2012)
!2086 = !DILocation(line: 210, column: 22, scope: !320, inlinedAt: !2085)
!2087 = !DILocation(line: 210, column: 32, scope: !320, inlinedAt: !2085)
!2088 = !DILocation(line: 210, column: 21, scope: !320, inlinedAt: !2085)
!2089 = !DILocation(line: 210, column: 5, scope: !320, inlinedAt: !2085)
!2090 = !DILocation(line: 211, column: 15, scope: !320, inlinedAt: !2085)
!2091 = !DILocation(line: 211, column: 29, scope: !320, inlinedAt: !2085)
!2092 = !DILocation(line: 211, column: 10, scope: !320, inlinedAt: !2085)
!2093 = !DILocation(line: 211, column: 12, scope: !320, inlinedAt: !2085)
!2094 = !DILocation(line: 211, column: 12, scope: !320, inlinedAt: !2085, atomGroup: 1, atomRank: 2)
!2095 = !DILocation(line: 211, column: 12, scope: !320, inlinedAt: !2085, atomGroup: 1, atomRank: 1)
!2096 = !DILocation(line: 212, column: 10, scope: !320, inlinedAt: !2085)
!2097 = !DILocation(line: 212, column: 12, scope: !320, inlinedAt: !2085, atomGroup: 2, atomRank: 1)
!2098 = !DILocation(line: 856, column: 33, scope: !2012)
!2099 = !DILocation(line: 856, column: 29, scope: !2012)
!2100 = !DILocation(line: 856, column: 48, scope: !2012)
!2101 = !DILocation(line: 856, column: 45, scope: !2012)
!2102 = !DILocation(line: 856, column: 58, scope: !2012)
!2103 = !DILocation(line: 0, scope: !342, inlinedAt: !2104)
!2104 = distinct !DILocation(line: 856, column: 9, scope: !2012)
!2105 = !DILocation(line: 217, column: 21, scope: !342, inlinedAt: !2104)
!2106 = !DILocation(line: 217, column: 31, scope: !342, inlinedAt: !2104)
!2107 = !DILocation(line: 217, column: 20, scope: !342, inlinedAt: !2104)
!2108 = !DILocation(line: 217, column: 5, scope: !342, inlinedAt: !2104)
!2109 = !DILocation(line: 218, column: 10, scope: !342, inlinedAt: !2104)
!2110 = !DILocation(line: 218, column: 12, scope: !342, inlinedAt: !2104)
!2111 = !DILocation(line: 218, column: 12, scope: !342, inlinedAt: !2104, atomGroup: 1, atomRank: 2)
!2112 = !DILocation(line: 218, column: 12, scope: !342, inlinedAt: !2104, atomGroup: 1, atomRank: 1)
!2113 = !DILocation(line: 857, column: 9, scope: !2012)
!2114 = !DILocation(line: 858, column: 36, scope: !2012)
!2115 = !DILocation(line: 858, column: 42, scope: !2012)
!2116 = !DILocation(line: 858, column: 58, scope: !2012)
!2117 = !DILocation(line: 858, column: 9, scope: !2012)
!2118 = !DILocation(line: 859, column: 9, scope: !2012)
!2119 = !DILocation(line: 860, column: 9, scope: !2012)
!2120 = !DILocation(line: 861, column: 9, scope: !2012)
!2121 = !DILocation(line: 862, column: 9, scope: !2012)
!2122 = !DILocation(line: 863, column: 16, scope: !2012)
!2123 = !DILocation(line: 863, column: 18, scope: !2012, atomGroup: 14, atomRank: 1)
!2124 = !DILocation(line: 864, column: 25, scope: !2012)
!2125 = !DILocation(line: 864, column: 21, scope: !2012)
!2126 = !DILocation(line: 864, column: 9, scope: !2012)
!2127 = !DILocation(line: 865, column: 18, scope: !2128)
!2128 = distinct !DILexicalBlock(scope: !2012, file: !8, line: 865, column: 13)
!2129 = !DILocation(line: 865, column: 24, scope: !2128)
!2130 = !DILocation(line: 865, column: 24, scope: !2128, atomGroup: 15, atomRank: 2)
!2131 = !DILocation(line: 865, column: 13, scope: !2128, atomGroup: 15, atomRank: 1)
!2132 = !DILocation(line: 866, column: 13, scope: !2133)
!2133 = distinct !DILexicalBlock(scope: !2128, file: !8, line: 865, column: 30)
!2134 = !DILocation(line: 867, column: 13, scope: !2133)
!2135 = !DILocation(line: 868, column: 9, scope: !2133)
!2136 = !DILocation(line: 869, column: 24, scope: !2012)
!2137 = !DILocation(line: 869, column: 12, scope: !2012)
!2138 = !DILocation(line: 869, column: 18, scope: !2012)
!2139 = !DILocation(line: 869, column: 18, scope: !2012, atomGroup: 16, atomRank: 2)
!2140 = !DILocation(line: 869, column: 18, scope: !2012, atomGroup: 16, atomRank: 1)
!2141 = !DILocation(line: 870, column: 25, scope: !2012)
!2142 = !DILocation(line: 870, column: 12, scope: !2012)
!2143 = !DILocation(line: 870, column: 19, scope: !2012)
!2144 = !DILocation(line: 870, column: 19, scope: !2012, atomGroup: 17, atomRank: 2)
!2145 = !DILocation(line: 870, column: 19, scope: !2012, atomGroup: 17, atomRank: 1)
!2146 = !DILocation(line: 871, column: 22, scope: !2147, atomGroup: 18, atomRank: 2)
!2147 = distinct !DILexicalBlock(scope: !2012, file: !8, line: 871, column: 13)
!2148 = !DILocation(line: 871, column: 22, scope: !2147, atomGroup: 18, atomRank: 1)
!2149 = !DILocation(line: 872, column: 22, scope: !2150, atomGroup: 19, atomRank: 1)
!2150 = distinct !DILexicalBlock(scope: !2147, file: !8, line: 871, column: 32)
!2151 = !DILocation(line: 873, column: 9, scope: !2150)
!2152 = !DILocation(line: 874, column: 23, scope: !2153, atomGroup: 20, atomRank: 2)
!2153 = distinct !DILexicalBlock(scope: !2012, file: !8, line: 874, column: 13)
!2154 = !DILocation(line: 874, column: 23, scope: !2153, atomGroup: 20, atomRank: 1)
!2155 = !DILocation(line: 875, column: 23, scope: !2156, atomGroup: 21, atomRank: 1)
!2156 = distinct !DILexicalBlock(scope: !2153, file: !8, line: 874, column: 33)
!2157 = !DILocation(line: 876, column: 9, scope: !2156)
!2158 = !DILocation(line: 877, column: 18, scope: !2159)
!2159 = distinct !DILexicalBlock(scope: !2012, file: !8, line: 877, column: 13)
!2160 = !DILocation(line: 877, column: 24, scope: !2159)
!2161 = !DILocation(line: 877, column: 24, scope: !2159, atomGroup: 22, atomRank: 2)
!2162 = !DILocation(line: 877, column: 13, scope: !2159, atomGroup: 22, atomRank: 1)
!2163 = !DILocation(line: 884, column: 18, scope: !2011)
!2164 = !DILocation(line: 878, column: 17, scope: !2165)
!2165 = distinct !DILexicalBlock(scope: !2166, file: !8, line: 878, column: 17)
!2166 = distinct !DILexicalBlock(scope: !2159, file: !8, line: 877, column: 30)
!2167 = !DILocation(line: 878, column: 31, scope: !2165)
!2168 = !DILocation(line: 878, column: 68, scope: !2165)
!2169 = !DILocation(line: 878, column: 63, scope: !2165)
!2170 = !DILocation(line: 878, column: 53, scope: !2165)
!2171 = !DILocation(line: 878, column: 37, scope: !2165, atomGroup: 23, atomRank: 2)
!2172 = !DILocation(line: 878, column: 37, scope: !2165, atomGroup: 23, atomRank: 1)
!2173 = !DILocation(line: 879, column: 48, scope: !2174)
!2174 = distinct !DILexicalBlock(scope: !2165, file: !8, line: 878, column: 77)
!2175 = !DILocation(line: 879, column: 30, scope: !2174)
!2176 = !DILocation(line: 879, column: 54, scope: !2174)
!2177 = !DILocation(line: 879, column: 66, scope: !2174, atomGroup: 24, atomRank: 2)
!2178 = !DILocation(line: 879, column: 27, scope: !2174, atomGroup: 24, atomRank: 1)
!2179 = !DILocation(line: 880, column: 31, scope: !2174)
!2180 = !DILocation(line: 880, column: 56, scope: !2174)
!2181 = !DILocation(line: 880, column: 69, scope: !2174, atomGroup: 25, atomRank: 2)
!2182 = !DILocation(line: 880, column: 28, scope: !2174, atomGroup: 25, atomRank: 1)
!2183 = !DILocation(line: 881, column: 26, scope: !2174, atomGroup: 26, atomRank: 2)
!2184 = !DILocation(line: 881, column: 26, scope: !2174, atomGroup: 26, atomRank: 1)
!2185 = !DILocation(line: 882, column: 13, scope: !2174)
!2186 = !DILocation(line: 884, column: 26, scope: !2011)
!2187 = !DILocation(line: 884, column: 38, scope: !2011)
!2188 = !DILocation(line: 884, column: 51, scope: !2011)
!2189 = !DILocation(line: 884, column: 36, scope: !2011, atomGroup: 27, atomRank: 2)
!2190 = !DILocation(line: 884, column: 13, scope: !2011, atomGroup: 27, atomRank: 1)
!2191 = !DILocation(line: 885, column: 41, scope: !2009)
!2192 = !DILocation(line: 885, column: 25, scope: !2009, atomGroup: 28, atomRank: 2)
!2193 = !DILocation(line: 885, column: 25, scope: !2009, atomGroup: 28, atomRank: 1)
!2194 = !DILocation(line: 886, column: 32, scope: !2007)
!2195 = !DILocation(line: 886, column: 32, scope: !2007, atomGroup: 29, atomRank: 2)
!2196 = !DILocation(line: 886, column: 21, scope: !2007, atomGroup: 29, atomRank: 1)
!2197 = !DILocation(line: 887, column: 56, scope: !2006)
!2198 = !DILocation(line: 887, column: 45, scope: !2006, atomGroup: 30, atomRank: 2)
!2199 = !DILocation(line: 0, scope: !2006)
!2200 = !DILocation(line: 888, column: 38, scope: !2006)
!2201 = !DILocation(line: 888, column: 52, scope: !2006)
!2202 = !DILocation(line: 888, column: 40, scope: !2006, atomGroup: 31, atomRank: 2)
!2203 = !DILocation(line: 890, column: 30, scope: !2006, atomGroup: 32, atomRank: 2)
!2204 = !DILocation(line: 890, column: 30, scope: !2006, atomGroup: 32, atomRank: 1)
!2205 = !DILocation(line: 891, column: 35, scope: !2006)
!2206 = !DILocation(line: 891, column: 38, scope: !2006, atomGroup: 33, atomRank: 2)
!2207 = !DILocation(line: 892, column: 17, scope: !2006)
!2208 = !DILocation(line: 0, scope: !2009)
!2209 = !DILocation(line: 897, column: 22, scope: !2012)
!2210 = !DILocation(line: 897, column: 18, scope: !2012)
!2211 = !DILocation(line: 897, column: 44, scope: !2012)
!2212 = !DILocation(line: 897, column: 40, scope: !2012)
!2213 = !DILocation(line: 897, column: 9, scope: !2012)
!2214 = !DILocation(line: 898, column: 9, scope: !2012)
!2215 = !DILocation(line: 899, column: 16, scope: !2020)
!2216 = !DILocation(line: 899, column: 22, scope: !2020)
!2217 = !DILocation(line: 899, column: 22, scope: !2020, atomGroup: 35, atomRank: 2)
!2218 = !DILocation(line: 899, column: 22, scope: !2020, atomGroup: 35, atomRank: 1)
!2219 = !DILocation(line: 900, column: 24, scope: !2019)
!2220 = !DILocation(line: 900, column: 34, scope: !2019)
!2221 = !DILocation(line: 900, column: 29, scope: !2019, atomGroup: 36, atomRank: 2)
!2222 = !DILocation(line: 0, scope: !2019)
!2223 = !DILocation(line: 902, column: 37, scope: !2019)
!2224 = !DILocation(line: 902, column: 51, scope: !2019)
!2225 = !DILocation(line: 902, column: 71, scope: !2019)
!2226 = !DILocation(line: 902, column: 75, scope: !2019)
!2227 = !DILocation(line: 902, column: 66, scope: !2019)
!2228 = !DILocation(line: 902, column: 93, scope: !2019)
!2229 = !DILocation(line: 902, column: 100, scope: !2019)
!2230 = !DILocation(line: 902, column: 95, scope: !2019)
!2231 = !DILocation(line: 902, column: 80, scope: !2019)
!2232 = !DILocation(line: 902, column: 61, scope: !2019)
!2233 = !DILocation(line: 902, column: 13, scope: !2019)
!2234 = !DILocation(line: 903, column: 13, scope: !2019)
!2235 = !DILocation(line: 904, column: 9, scope: !2019)
!2236 = !DILocation(line: 905, column: 12, scope: !2012)
!2237 = !DILocation(line: 905, column: 21, scope: !2012)
!2238 = !DILocation(line: 905, column: 21, scope: !2012, atomGroup: 37, atomRank: 2)
!2239 = !DILocation(line: 905, column: 21, scope: !2012, atomGroup: 37, atomRank: 1)
!2240 = !DILocation(line: 906, column: 13, scope: !2241)
!2241 = distinct !DILexicalBlock(scope: !2012, file: !8, line: 906, column: 13)
!2242 = !DILocation(line: 906, column: 29, scope: !2241)
!2243 = !DILocation(line: 906, column: 43, scope: !2241)
!2244 = !DILocation(line: 906, column: 26, scope: !2241, atomGroup: 38, atomRank: 2)
!2245 = !DILocation(line: 906, column: 26, scope: !2241, atomGroup: 38, atomRank: 1)
!2246 = !DILocation(line: 907, column: 26, scope: !2247, atomGroup: 39, atomRank: 1)
!2247 = distinct !DILexicalBlock(scope: !2241, file: !8, line: 906, column: 55)
!2248 = !DILocation(line: 908, column: 16, scope: !2247)
!2249 = !DILocation(line: 908, column: 21, scope: !2247)
!2250 = !DILocation(line: 908, column: 21, scope: !2247, atomGroup: 40, atomRank: 2)
!2251 = !DILocation(line: 909, column: 26, scope: !2252, atomGroup: 41, atomRank: 2)
!2252 = distinct !DILexicalBlock(scope: !2247, file: !8, line: 909, column: 17)
!2253 = !DILocation(line: 909, column: 26, scope: !2252, atomGroup: 41, atomRank: 1)
!2254 = !DILocation(line: 0, scope: !2252)
!2255 = !DILocation(line: 913, column: 20, scope: !2012, atomGroup: 43, atomRank: 2)
!2256 = !DILocation(line: 914, column: 17, scope: !2012)
!2257 = !DILocation(line: 914, column: 17, scope: !2012, atomGroup: 44, atomRank: 2)
!2258 = !DILocation(line: 914, column: 17, scope: !2012, atomGroup: 44, atomRank: 1)
!2259 = !DILocation(line: 915, column: 16, scope: !2012)
!2260 = !DILocation(line: 915, column: 16, scope: !2012, atomGroup: 45, atomRank: 2)
!2261 = !DILocation(line: 915, column: 16, scope: !2012, atomGroup: 45, atomRank: 1)
!2262 = !DILocation(line: 918, column: 24, scope: !2263, atomGroup: 46, atomRank: 2)
!2263 = distinct !DILexicalBlock(scope: !2015, file: !8, line: 917, column: 16)
!2264 = !DILocation(line: 840, column: 18, scope: !1993, atomGroup: 3, atomRank: 1)
!2265 = !DILocation(line: 840, column: 5, scope: !1993, atomGroup: 4, atomRank: 1)
!2266 = distinct !{!2266, !2267, !2268}
!2267 = !DILocation(line: 840, column: 5, scope: !1993)
!2268 = !DILocation(line: 920, column: 5, scope: !1993)
!2269 = !DILocation(line: 921, column: 1, scope: !1993)
!2270 = !DILocation(line: 921, column: 1, scope: !1993, atomGroup: 47, atomRank: 1)
!2271 = !DISubprogram(name: "Mtx_RotateZ", scope: !8, file: !8, line: 51, type: !440, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2272 = distinct !DISubprogram(name: "EftGlow_MakeFacingMtx", scope: !8, file: !8, line: 925, type: !2273, scopeLine: 925, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2275, keyInstructions: true)
!2273 = !DISubroutineType(types: !2274)
!2274 = !{null, !361, !103, !103}
!2275 = !{!2276, !2277, !2278, !2279, !2280, !2281, !2282, !2283, !2284, !2285}
!2276 = !DILocalVariable(name: "m", arg: 1, scope: !2272, file: !8, line: 925, type: !361)
!2277 = !DILocalVariable(name: "dir", arg: 2, scope: !2272, file: !8, line: 925, type: !103)
!2278 = !DILocalVariable(name: "pos", arg: 3, scope: !2272, file: !8, line: 925, type: !103)
!2279 = !DILocalVariable(name: "x", scope: !2272, file: !8, line: 926, type: !104)
!2280 = !DILocalVariable(name: "y", scope: !2272, file: !8, line: 927, type: !104)
!2281 = !DILocalVariable(name: "z", scope: !2272, file: !8, line: 928, type: !104)
!2282 = !DILocalVariable(name: "cam", scope: !2272, file: !8, line: 929, type: !104)
!2283 = !DILocalVariable(name: "t", scope: !2272, file: !8, line: 930, type: !104)
!2284 = !DILocalVariable(name: "d", scope: !2272, file: !8, line: 931, type: !3)
!2285 = !DILocalVariable(name: "s", scope: !2272, file: !8, line: 932, type: !3)
!2286 = distinct !DIAssignID()
!2287 = !DILocation(line: 0, scope: !2272)
!2288 = distinct !DIAssignID()
!2289 = distinct !DIAssignID()
!2290 = distinct !DIAssignID()
!2291 = distinct !DIAssignID()
!2292 = !DILocation(line: 926, column: 5, scope: !2272)
!2293 = !DILocation(line: 927, column: 5, scope: !2272)
!2294 = !DILocation(line: 928, column: 5, scope: !2272)
!2295 = !DILocation(line: 929, column: 5, scope: !2272)
!2296 = !DILocation(line: 930, column: 5, scope: !2272)
!2297 = !DILocation(line: 934, column: 13, scope: !2272)
!2298 = !DILocation(line: 934, column: 13, scope: !2272, atomGroup: 2, atomRank: 2)
!2299 = !DILocation(line: 934, column: 11, scope: !2272, atomGroup: 2, atomRank: 1)
!2300 = distinct !DIAssignID()
!2301 = !DILocation(line: 935, column: 13, scope: !2272)
!2302 = !DILocation(line: 935, column: 13, scope: !2272, atomGroup: 3, atomRank: 2)
!2303 = !DILocation(line: 935, column: 9, scope: !2272)
!2304 = !DILocation(line: 935, column: 11, scope: !2272, atomGroup: 3, atomRank: 1)
!2305 = distinct !DIAssignID()
!2306 = !DILocation(line: 936, column: 13, scope: !2272)
!2307 = !DILocation(line: 936, column: 13, scope: !2272, atomGroup: 4, atomRank: 2)
!2308 = !DILocation(line: 936, column: 9, scope: !2272)
!2309 = !DILocation(line: 936, column: 11, scope: !2272, atomGroup: 4, atomRank: 1)
!2310 = distinct !DIAssignID()
!2311 = !DILocation(line: 937, column: 9, scope: !2272)
!2312 = !DILocation(line: 937, column: 11, scope: !2272, atomGroup: 5, atomRank: 1)
!2313 = distinct !DIAssignID()
!2314 = !DILocation(line: 938, column: 9, scope: !2272, atomGroup: 6, atomRank: 2)
!2315 = !DILocation(line: 939, column: 11, scope: !2316, atomGroup: 7, atomRank: 2)
!2316 = distinct !DILexicalBlock(scope: !2272, file: !8, line: 939, column: 9)
!2317 = !DILocation(line: 0, scope: !2316)
!2318 = !DILocation(line: 939, column: 11, scope: !2316, atomGroup: 7, atomRank: 1)
!2319 = !DILocation(line: 940, column: 16, scope: !2320, atomGroup: 8, atomRank: 2)
!2320 = distinct !DILexicalBlock(scope: !2316, file: !8, line: 939, column: 16)
!2321 = !DILocation(line: 941, column: 22, scope: !2320)
!2322 = !DILocation(line: 941, column: 35, scope: !2320)
!2323 = !DILocation(line: 941, column: 30, scope: !2320)
!2324 = !DILocation(line: 941, column: 43, scope: !2320)
!2325 = !DILocation(line: 941, column: 38, scope: !2320)
!2326 = !DILocation(line: 941, column: 9, scope: !2320)
!2327 = !DILocation(line: 942, column: 5, scope: !2320)
!2328 = !DILocation(line: 943, column: 15, scope: !2329, atomGroup: 9, atomRank: 2)
!2329 = distinct !DILexicalBlock(scope: !2316, file: !8, line: 942, column: 12)
!2330 = !DILocation(line: 944, column: 33, scope: !2329)
!2331 = !DILocation(line: 944, column: 40, scope: !2329)
!2332 = !DILocation(line: 944, column: 9, scope: !2329)
!2333 = !DILocation(line: 946, column: 5, scope: !2272)
!2334 = !DILocation(line: 947, column: 5, scope: !2272)
!2335 = !DILocation(line: 948, column: 5, scope: !2272)
!2336 = !DILocation(line: 949, column: 5, scope: !2272)
!2337 = !DILocation(line: 950, column: 5, scope: !2272)
!2338 = !DILocation(line: 951, column: 5, scope: !2272)
!2339 = !DILocation(line: 952, column: 5, scope: !2272)
!2340 = !DILocation(line: 953, column: 5, scope: !2272)
!2341 = !DILocation(line: 954, column: 5, scope: !2272)
!2342 = !DILocation(line: 955, column: 5, scope: !2272)
!2343 = !DILocation(line: 956, column: 20, scope: !2272, atomGroup: 10, atomRank: 2)
!2344 = !DILocation(line: 956, column: 16, scope: !2272, atomGroup: 10, atomRank: 1)
!2345 = !DILocation(line: 957, column: 20, scope: !2272, atomGroup: 11, atomRank: 2)
!2346 = !DILocation(line: 957, column: 5, scope: !2272)
!2347 = !DILocation(line: 957, column: 16, scope: !2272, atomGroup: 11, atomRank: 1)
!2348 = !DILocation(line: 958, column: 20, scope: !2272, atomGroup: 12, atomRank: 2)
!2349 = !DILocation(line: 958, column: 5, scope: !2272)
!2350 = !DILocation(line: 958, column: 16, scope: !2272, atomGroup: 12, atomRank: 1)
!2351 = !DILocation(line: 959, column: 20, scope: !2272)
!2352 = !DILocation(line: 959, column: 20, scope: !2272, atomGroup: 13, atomRank: 2)
!2353 = !DILocation(line: 959, column: 5, scope: !2272)
!2354 = !DILocation(line: 959, column: 16, scope: !2272, atomGroup: 13, atomRank: 1)
!2355 = !DILocation(line: 960, column: 20, scope: !2272)
!2356 = !DILocation(line: 960, column: 20, scope: !2272, atomGroup: 14, atomRank: 2)
!2357 = !DILocation(line: 960, column: 5, scope: !2272)
!2358 = !DILocation(line: 960, column: 16, scope: !2272, atomGroup: 14, atomRank: 1)
!2359 = !DILocation(line: 961, column: 20, scope: !2272)
!2360 = !DILocation(line: 961, column: 20, scope: !2272, atomGroup: 15, atomRank: 2)
!2361 = !DILocation(line: 961, column: 5, scope: !2272)
!2362 = !DILocation(line: 961, column: 16, scope: !2272, atomGroup: 15, atomRank: 1)
!2363 = !DILocation(line: 962, column: 20, scope: !2272)
!2364 = !DILocation(line: 962, column: 20, scope: !2272, atomGroup: 16, atomRank: 2)
!2365 = !DILocation(line: 962, column: 5, scope: !2272)
!2366 = !DILocation(line: 962, column: 16, scope: !2272, atomGroup: 16, atomRank: 1)
!2367 = !DILocation(line: 963, column: 20, scope: !2272)
!2368 = !DILocation(line: 963, column: 20, scope: !2272, atomGroup: 17, atomRank: 2)
!2369 = !DILocation(line: 963, column: 5, scope: !2272)
!2370 = !DILocation(line: 963, column: 16, scope: !2272, atomGroup: 17, atomRank: 1)
!2371 = !DILocation(line: 964, column: 20, scope: !2272)
!2372 = !DILocation(line: 964, column: 20, scope: !2272, atomGroup: 18, atomRank: 2)
!2373 = !DILocation(line: 964, column: 5, scope: !2272)
!2374 = !DILocation(line: 964, column: 16, scope: !2272, atomGroup: 18, atomRank: 1)
!2375 = !DILocation(line: 965, column: 23, scope: !2272, atomGroup: 19, atomRank: 2)
!2376 = !DILocation(line: 965, column: 5, scope: !2272)
!2377 = !DILocation(line: 965, column: 16, scope: !2272, atomGroup: 19, atomRank: 1)
!2378 = !DILocation(line: 966, column: 23, scope: !2272)
!2379 = !DILocation(line: 966, column: 23, scope: !2272, atomGroup: 20, atomRank: 2)
!2380 = !DILocation(line: 966, column: 5, scope: !2272)
!2381 = !DILocation(line: 966, column: 16, scope: !2272, atomGroup: 20, atomRank: 1)
!2382 = !DILocation(line: 967, column: 23, scope: !2272)
!2383 = !DILocation(line: 967, column: 23, scope: !2272, atomGroup: 21, atomRank: 2)
!2384 = !DILocation(line: 967, column: 5, scope: !2272)
!2385 = !DILocation(line: 967, column: 16, scope: !2272, atomGroup: 21, atomRank: 1)
!2386 = !DILocation(line: 968, column: 1, scope: !2272)
!2387 = !DILocation(line: 968, column: 1, scope: !2272, atomGroup: 22, atomRank: 1)
!2388 = !DISubprogram(name: "Vec3_Dot", scope: !8, file: !8, line: 47, type: !2389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2389 = !DISubroutineType(types: !2390)
!2390 = !{!3, !103, !103}
!2391 = !DISubprogram(name: "Vec3_Cross", scope: !8, file: !8, line: 46, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2392 = distinct !DISubprogram(name: "EftGlow_DrawParts", scope: !8, file: !8, line: 976, type: !2393, scopeLine: 976, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2395, keyInstructions: true)
!2393 = !DISubroutineType(types: !2394)
!2394 = !{null, !512, !30, !3}
!2395 = !{!2396, !2397, !2398, !2399, !2400, !2402, !2404, !2405, !2406, !2407, !2408, !2417, !2419, !2420, !2421, !2422, !2424, !2425, !2426, !2427, !2428, !2429, !2430, !2431}
!2396 = !DILocalVariable(name: "e", arg: 1, scope: !2392, file: !8, line: 976, type: !512)
!2397 = !DILocalVariable(name: "objId", arg: 2, scope: !2392, file: !8, line: 976, type: !30)
!2398 = !DILocalVariable(name: "alpha", arg: 3, scope: !2392, file: !8, line: 976, type: !3)
!2399 = !DILocalVariable(name: "m", scope: !2392, file: !8, line: 977, type: !362)
!2400 = !DILocalVariable(name: "vtx", scope: !2392, file: !8, line: 978, type: !2401)
!2401 = !DICompositeType(tag: DW_TAG_array_type, baseType: !937, size: 64, elements: !90)
!2402 = !DILocalVariable(name: "uvA", scope: !2392, file: !8, line: 979, type: !2403)
!2403 = !DICompositeType(tag: DW_TAG_array_type, baseType: !937, size: 128, elements: !42)
!2404 = !DILocalVariable(name: "uvB", scope: !2392, file: !8, line: 980, type: !2401)
!2405 = !DILocalVariable(name: "uv", scope: !2392, file: !8, line: 981, type: !126)
!2406 = !DILocalVariable(name: "w", scope: !2392, file: !8, line: 982, type: !104)
!2407 = !DILocalVariable(name: "v", scope: !2392, file: !8, line: 983, type: !104)
!2408 = !DILocalVariable(name: "scr", scope: !2392, file: !8, line: 984, type: !2409)
!2409 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2410, size: 512, elements: !42)
!2410 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPScr", file: !105, line: 255, baseType: !2411)
!2411 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPScr", file: !105, line: 250, size: 128, elements: !2412)
!2412 = !{!2413, !2414, !2415, !2416}
!2413 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2411, file: !105, line: 251, baseType: !30, size: 32)
!2414 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2411, file: !105, line: 252, baseType: !30, size: 32, offset: 32)
!2415 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !2411, file: !105, line: 253, baseType: !30, size: 32, offset: 64)
!2416 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2411, file: !105, line: 254, baseType: !30, size: 32, offset: 96)
!2417 = !DILocalVariable(name: "col", scope: !2392, file: !8, line: 985, type: !2418)
!2418 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 96, elements: !678)
!2419 = !DILocalVariable(name: "link", scope: !2392, file: !8, line: 986, type: !1962)
!2420 = !DILocalVariable(name: "p", scope: !2392, file: !8, line: 987, type: !875)
!2421 = !DILocalVariable(name: "pkt", scope: !2392, file: !8, line: 988, type: !44)
!2422 = !DILocalVariable(name: "pairTex", scope: !2392, file: !8, line: 989, type: !2423)
!2423 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!2424 = !DILocalVariable(name: "clip", scope: !2392, file: !8, line: 990, type: !30)
!2425 = !DILocalVariable(name: "i", scope: !2392, file: !8, line: 991, type: !30)
!2426 = !DILocalVariable(name: "z", scope: !2392, file: !8, line: 992, type: !30)
!2427 = !DILocalVariable(name: "sx", scope: !2392, file: !8, line: 993, type: !3)
!2428 = !DILocalVariable(name: "sz", scope: !2392, file: !8, line: 994, type: !3)
!2429 = !DILocalVariable(name: "a", scope: !2392, file: !8, line: 995, type: !3)
!2430 = !DILocalVariable(name: "q", scope: !2392, file: !8, line: 996, type: !3)
!2431 = !DILabel(scope: !2432, name: "next", file: !8, line: 1130, column: 5)
!2432 = distinct !DILexicalBlock(scope: !2392, file: !8, line: 1008, column: 24)
!2433 = distinct !DIAssignID()
!2434 = !DILocation(line: 0, scope: !2392)
!2435 = distinct !DIAssignID()
!2436 = distinct !DIAssignID()
!2437 = distinct !DIAssignID()
!2438 = distinct !DIAssignID()
!2439 = distinct !DIAssignID()
!2440 = distinct !DIAssignID()
!2441 = distinct !DIAssignID()
!2442 = !DILocation(line: 977, column: 5, scope: !2392)
!2443 = !DILocation(line: 978, column: 5, scope: !2392)
!2444 = !DILocation(line: 979, column: 5, scope: !2392)
!2445 = !DILocation(line: 980, column: 5, scope: !2392)
!2446 = !DILocation(line: 981, column: 5, scope: !2392)
!2447 = !DILocation(line: 982, column: 5, scope: !2392)
!2448 = !DILocation(line: 983, column: 5, scope: !2392)
!2449 = !DILocation(line: 984, column: 5, scope: !2392)
!2450 = !DILocation(line: 998, column: 14, scope: !2392)
!2451 = !DILocation(line: 998, column: 27, scope: !2392)
!2452 = !DILocation(line: 998, column: 12, scope: !2392, atomGroup: 1, atomRank: 1)
!2453 = distinct !DIAssignID()
!2454 = !DILocation(line: 999, column: 14, scope: !2392)
!2455 = !DILocation(line: 999, column: 5, scope: !2392)
!2456 = !DILocation(line: 999, column: 12, scope: !2392, atomGroup: 2, atomRank: 1)
!2457 = distinct !DIAssignID()
!2458 = !DILocation(line: 1000, column: 27, scope: !2392)
!2459 = !DILocation(line: 1000, column: 12, scope: !2392, atomGroup: 3, atomRank: 1)
!2460 = distinct !DIAssignID()
!2461 = !DILocation(line: 1001, column: 27, scope: !2392)
!2462 = !DILocation(line: 1001, column: 5, scope: !2392)
!2463 = !DILocation(line: 1001, column: 12, scope: !2392, atomGroup: 4, atomRank: 1)
!2464 = distinct !DIAssignID()
!2465 = !DILocation(line: 1002, column: 27, scope: !2392)
!2466 = !DILocation(line: 1002, column: 5, scope: !2392)
!2467 = !DILocation(line: 1002, column: 12, scope: !2392, atomGroup: 5, atomRank: 1)
!2468 = distinct !DIAssignID()
!2469 = !DILocation(line: 1003, column: 27, scope: !2392)
!2470 = !DILocation(line: 1003, column: 5, scope: !2392)
!2471 = !DILocation(line: 1003, column: 12, scope: !2392, atomGroup: 6, atomRank: 1)
!2472 = distinct !DIAssignID()
!2473 = !DILocation(line: 1004, column: 27, scope: !2392)
!2474 = !DILocation(line: 1004, column: 12, scope: !2392, atomGroup: 7, atomRank: 1)
!2475 = distinct !DIAssignID()
!2476 = !DILocation(line: 1005, column: 14, scope: !2392)
!2477 = !DILocation(line: 1005, column: 5, scope: !2392)
!2478 = !DILocation(line: 1005, column: 12, scope: !2392, atomGroup: 8, atomRank: 1)
!2479 = distinct !DIAssignID()
!2480 = !DILocation(line: 1006, column: 16, scope: !2392)
!2481 = !DILocation(line: 1006, column: 26, scope: !2392, atomGroup: 9, atomRank: 2)
!2482 = !DILocation(line: 1007, column: 23, scope: !2392, atomGroup: 10, atomRank: 2)
!2483 = !DILocation(line: 1008, column: 12, scope: !2392)
!2484 = !DILocation(line: 1008, column: 18, scope: !2392, atomGroup: 343, atomRank: 1)
!2485 = !DILocation(line: 1008, column: 5, scope: !2392, atomGroup: 344, atomRank: 1)
!2486 = !DILocation(line: 1010, column: 16, scope: !2487)
!2487 = distinct !DILexicalBlock(scope: !2432, file: !8, line: 1010, column: 13)
!2488 = !DILocation(line: 1010, column: 13, scope: !2487)
!2489 = !DILocation(line: 1010, column: 22, scope: !2487, atomGroup: 14, atomRank: 2)
!2490 = !DILocation(line: 1010, column: 22, scope: !2487, atomGroup: 14, atomRank: 1)
!2491 = !DILocation(line: 1014, column: 16, scope: !2492)
!2492 = distinct !DILexicalBlock(scope: !2432, file: !8, line: 1014, column: 13)
!2493 = !DILocation(line: 1014, column: 22, scope: !2492)
!2494 = !DILocation(line: 1014, column: 22, scope: !2492, atomGroup: 17, atomRank: 2)
!2495 = !DILocation(line: 1017, column: 13, scope: !2496, atomGroup: 19, atomRank: 1)
!2496 = distinct !DILexicalBlock(scope: !2432, file: !8, line: 1017, column: 13)
!2497 = !DILocation(line: 1020, column: 39, scope: !2432)
!2498 = !DILocation(line: 1020, column: 35, scope: !2432)
!2499 = !DILocation(line: 1020, column: 53, scope: !2432)
!2500 = !DILocation(line: 1020, column: 49, scope: !2432)
!2501 = !DILocation(line: 1020, column: 9, scope: !2432)
!2502 = !DILocation(line: 1021, column: 17, scope: !2432)
!2503 = !DILocation(line: 1021, column: 27, scope: !2432)
!2504 = !DILocation(line: 1021, column: 22, scope: !2432)
!2505 = !DILocation(line: 1021, column: 38, scope: !2432)
!2506 = !DILocation(line: 1021, column: 33, scope: !2432, atomGroup: 21, atomRank: 2)
!2507 = !DILocation(line: 1022, column: 27, scope: !2432)
!2508 = !DILocation(line: 1022, column: 22, scope: !2432, atomGroup: 22, atomRank: 2)
!2509 = !DILocation(line: 1023, column: 9, scope: !2432, atomGroup: 342, atomRank: 1)
!2510 = !DILocation(line: 1024, column: 26, scope: !2511)
!2511 = distinct !DILexicalBlock(scope: !2512, file: !8, line: 1023, column: 33)
!2512 = distinct !DILexicalBlock(scope: !2432, file: !8, line: 1023, column: 9)
!2513 = !DILocation(line: 1024, column: 19, scope: !2511)
!2514 = !DILocation(line: 1024, column: 35, scope: !2511)
!2515 = !DILocation(line: 1024, column: 37, scope: !2511, atomGroup: 26, atomRank: 2)
!2516 = !DILocation(line: 1024, column: 17, scope: !2511, atomGroup: 26, atomRank: 1)
!2517 = distinct !DIAssignID()
!2518 = !DILocation(line: 1025, column: 26, scope: !2511)
!2519 = !DILocation(line: 1025, column: 19, scope: !2511)
!2520 = !DILocation(line: 1025, column: 35, scope: !2511)
!2521 = !DILocation(line: 1025, column: 42, scope: !2511)
!2522 = !DILocation(line: 1025, column: 37, scope: !2511, atomGroup: 27, atomRank: 2)
!2523 = !DILocation(line: 1025, column: 17, scope: !2511, atomGroup: 27, atomRank: 1)
!2524 = distinct !DIAssignID()
!2525 = !DILocation(line: 1026, column: 26, scope: !2511)
!2526 = !DILocation(line: 1026, column: 19, scope: !2511)
!2527 = !DILocation(line: 1026, column: 35, scope: !2511)
!2528 = !DILocation(line: 1026, column: 37, scope: !2511, atomGroup: 28, atomRank: 2)
!2529 = !DILocation(line: 1026, column: 17, scope: !2511, atomGroup: 28, atomRank: 1)
!2530 = distinct !DIAssignID()
!2531 = !DILocation(line: 1027, column: 17, scope: !2511, atomGroup: 29, atomRank: 1)
!2532 = distinct !DIAssignID()
!2533 = !DILocation(line: 1028, column: 19, scope: !2534, atomGroup: 30, atomRank: 2)
!2534 = distinct !DILexicalBlock(scope: !2511, file: !8, line: 1028, column: 17)
!2535 = !DILocation(line: 1028, column: 19, scope: !2534, atomGroup: 30, atomRank: 1)
!2536 = !DILocation(line: 1029, column: 27, scope: !2537)
!2537 = distinct !DILexicalBlock(scope: !2534, file: !8, line: 1028, column: 25)
!2538 = !DILocation(line: 1029, column: 21, scope: !2537, atomGroup: 31, atomRank: 2)
!2539 = !DILocation(line: 1029, column: 21, scope: !2537, atomGroup: 31, atomRank: 1)
!2540 = distinct !DIAssignID()
!2541 = !DILocation(line: 1030, column: 13, scope: !2537)
!2542 = !DILocation(line: 1031, column: 13, scope: !2511)
!2543 = !DILocation(line: 1032, column: 34, scope: !2511)
!2544 = !DILocation(line: 1032, column: 13, scope: !2511)
!2545 = !DILocation(line: 1033, column: 29, scope: !2546)
!2546 = distinct !DILexicalBlock(scope: !2511, file: !8, line: 1033, column: 17)
!2547 = !DILocation(line: 1033, column: 31, scope: !2546, atomGroup: 32, atomRank: 2)
!2548 = !DILocation(line: 1033, column: 31, scope: !2546, atomGroup: 32, atomRank: 1)
!2549 = !DILocation(line: 1037, column: 29, scope: !2550)
!2550 = distinct !DILexicalBlock(scope: !2511, file: !8, line: 1037, column: 17)
!2551 = !DILocation(line: 1037, column: 31, scope: !2550, atomGroup: 35, atomRank: 2)
!2552 = !DILocation(line: 1037, column: 31, scope: !2550, atomGroup: 35, atomRank: 1)
!2553 = !DILocation(line: 1041, column: 24, scope: !2554)
!2554 = distinct !DILexicalBlock(scope: !2511, file: !8, line: 1041, column: 17)
!2555 = !DILocation(line: 1041, column: 26, scope: !2554, atomGroup: 38, atomRank: 2)
!2556 = !DILocation(line: 1041, column: 26, scope: !2554, atomGroup: 38, atomRank: 1)
!2557 = !DILocation(line: 1045, column: 45, scope: !2511)
!2558 = !DILocation(line: 1045, column: 33, scope: !2511)
!2559 = !DILocation(line: 1045, column: 31, scope: !2511, atomGroup: 41, atomRank: 2)
!2560 = !DILocation(line: 1046, column: 20, scope: !2561)
!2561 = distinct !DILexicalBlock(scope: !2511, file: !8, line: 1046, column: 17)
!2562 = !DILocation(line: 1046, column: 26, scope: !2561)
!2563 = !DILocation(line: 1046, column: 26, scope: !2561, atomGroup: 42, atomRank: 2)
!2564 = !DILocation(line: 0, scope: !2561)
!2565 = !DILocation(line: 1046, column: 26, scope: !2561, atomGroup: 42, atomRank: 1)
!2566 = !DILocation(line: 1047, column: 44, scope: !2567)
!2567 = distinct !DILexicalBlock(scope: !2561, file: !8, line: 1046, column: 34)
!2568 = !DILocation(line: 1047, column: 37, scope: !2567)
!2569 = !DILocation(line: 1048, column: 13, scope: !2567)
!2570 = !DILocation(line: 1049, column: 44, scope: !2571)
!2571 = distinct !DILexicalBlock(scope: !2561, file: !8, line: 1048, column: 20)
!2572 = !DILocation(line: 1049, column: 41, scope: !2571)
!2573 = !DILocation(line: 1049, column: 59, scope: !2571)
!2574 = !DILocation(line: 1049, column: 56, scope: !2571)
!2575 = !DILocation(line: 1049, column: 37, scope: !2571)
!2576 = !DILocation(line: 1023, column: 29, scope: !2512, atomGroup: 43, atomRank: 2)
!2577 = !DILocation(line: 1023, column: 23, scope: !2512, atomGroup: 24, atomRank: 1)
!2578 = !DILocation(line: 1023, column: 9, scope: !2432, atomGroup: 25, atomRank: 1)
!2579 = distinct !{!2579, !2580, !2581}
!2580 = !DILocation(line: 1023, column: 9, scope: !2432)
!2581 = !DILocation(line: 1051, column: 9, scope: !2432)
!2582 = !DILocation(line: 1055, column: 21, scope: !2432)
!2583 = !DILocation(line: 1055, column: 27, scope: !2432)
!2584 = !DILocation(line: 1056, column: 27, scope: !2432)
!2585 = !DILocation(line: 1057, column: 27, scope: !2432)
!2586 = !DILocation(line: 1058, column: 22, scope: !2432)
!2587 = !DILocation(line: 1058, column: 45, scope: !2432)
!2588 = !DILocation(line: 1059, column: 46, scope: !2432, atomGroup: 51, atomRank: 2)
!2589 = !DILocation(line: 1060, column: 46, scope: !2432, atomGroup: 52, atomRank: 2)
!2590 = !DILocation(line: 1060, column: 16, scope: !2432, atomGroup: 52, atomRank: 1)
!2591 = !DILocation(line: 1061, column: 17, scope: !2592, atomGroup: 53, atomRank: 2)
!2592 = distinct !DILexicalBlock(scope: !2432, file: !8, line: 1061, column: 13)
!2593 = !DILocation(line: 1061, column: 17, scope: !2592, atomGroup: 53, atomRank: 1)
!2594 = !DILocation(line: 1058, column: 24, scope: !2432)
!2595 = !DILocation(line: 1058, column: 40, scope: !2432)
!2596 = !DILocation(line: 1058, column: 51, scope: !2432, atomGroup: 50, atomRank: 2)
!2597 = !DILocation(line: 1057, column: 29, scope: !2432, atomGroup: 49, atomRank: 3)
!2598 = !DILocation(line: 1057, column: 18, scope: !2432, atomGroup: 49, atomRank: 2)
!2599 = !DILocation(line: 1056, column: 29, scope: !2432, atomGroup: 48, atomRank: 3)
!2600 = !DILocation(line: 1056, column: 18, scope: !2432, atomGroup: 48, atomRank: 2)
!2601 = !DILocation(line: 1055, column: 29, scope: !2432, atomGroup: 47, atomRank: 3)
!2602 = !DILocation(line: 1055, column: 18, scope: !2432, atomGroup: 47, atomRank: 2)
!2603 = !DILocation(line: 1064, column: 14, scope: !2432)
!2604 = !DILocation(line: 1064, column: 19, scope: !2432, atomGroup: 55, atomRank: 1)
!2605 = !DILocation(line: 1065, column: 18, scope: !2432, atomGroup: 56, atomRank: 1)
!2606 = !DILocation(line: 1066, column: 14, scope: !2432)
!2607 = !DILocation(line: 1066, column: 19, scope: !2432, atomGroup: 57, atomRank: 1)
!2608 = !DILocation(line: 1067, column: 14, scope: !2432)
!2609 = !DILocation(line: 1067, column: 19, scope: !2432, atomGroup: 58, atomRank: 1)
!2610 = !DILocation(line: 1068, column: 14, scope: !2432)
!2611 = !DILocation(line: 1068, column: 19, scope: !2432, atomGroup: 59, atomRank: 1)
!2612 = !DILocation(line: 1069, column: 14, scope: !2432)
!2613 = !DILocation(line: 1069, column: 19, scope: !2432, atomGroup: 60, atomRank: 1)
!2614 = !DILocation(line: 1070, column: 14, scope: !2432)
!2615 = !DILocation(line: 1070, column: 19, scope: !2432, atomGroup: 61, atomRank: 1)
!2616 = !DILocation(line: 1071, column: 29, scope: !2432, atomGroup: 62, atomRank: 2)
!2617 = !DILocation(line: 1071, column: 14, scope: !2432)
!2618 = !DILocation(line: 1071, column: 27, scope: !2432, atomGroup: 62, atomRank: 1)
!2619 = !DILocation(line: 1072, column: 29, scope: !2432, atomGroup: 63, atomRank: 2)
!2620 = !DILocation(line: 1072, column: 9, scope: !2432)
!2621 = !DILocation(line: 1072, column: 27, scope: !2432, atomGroup: 63, atomRank: 1)
!2622 = !DILocation(line: 1073, column: 29, scope: !2432, atomGroup: 64, atomRank: 2)
!2623 = !DILocation(line: 1073, column: 9, scope: !2432)
!2624 = !DILocation(line: 1073, column: 27, scope: !2432, atomGroup: 64, atomRank: 1)
!2625 = !DILocation(line: 1074, column: 29, scope: !2432, atomGroup: 65, atomRank: 2)
!2626 = !DILocation(line: 1074, column: 9, scope: !2432)
!2627 = !DILocation(line: 1074, column: 27, scope: !2432, atomGroup: 65, atomRank: 1)
!2628 = !DILocation(line: 1075, column: 29, scope: !2432, atomGroup: 66, atomRank: 2)
!2629 = !DILocation(line: 1075, column: 19, scope: !2432)
!2630 = !DILocation(line: 1075, column: 21, scope: !2432, atomGroup: 66, atomRank: 1)
!2631 = !DILocation(line: 1076, column: 9, scope: !2432)
!2632 = !DILocation(line: 1076, column: 27, scope: !2432, atomGroup: 67, atomRank: 1)
!2633 = !DILocation(line: 1077, column: 9, scope: !2432)
!2634 = !DILocation(line: 1077, column: 27, scope: !2432, atomGroup: 68, atomRank: 1)
!2635 = !DILocation(line: 1078, column: 9, scope: !2432)
!2636 = !DILocation(line: 1078, column: 27, scope: !2432, atomGroup: 69, atomRank: 1)
!2637 = !DILocation(line: 1079, column: 9, scope: !2432)
!2638 = !DILocation(line: 1079, column: 27, scope: !2432, atomGroup: 70, atomRank: 1)
!2639 = !DILocation(line: 1080, column: 29, scope: !2432, atomGroup: 71, atomRank: 2)
!2640 = !DILocation(line: 1080, column: 19, scope: !2432)
!2641 = !DILocation(line: 1080, column: 21, scope: !2432, atomGroup: 71, atomRank: 1)
!2642 = !DILocation(line: 1081, column: 9, scope: !2432)
!2643 = !DILocation(line: 1081, column: 27, scope: !2432, atomGroup: 72, atomRank: 1)
!2644 = !DILocation(line: 1082, column: 9, scope: !2432)
!2645 = !DILocation(line: 1082, column: 27, scope: !2432, atomGroup: 73, atomRank: 1)
!2646 = !DILocation(line: 1083, column: 9, scope: !2432)
!2647 = !DILocation(line: 1083, column: 27, scope: !2432, atomGroup: 74, atomRank: 1)
!2648 = !DILocation(line: 1084, column: 9, scope: !2432)
!2649 = !DILocation(line: 1084, column: 27, scope: !2432, atomGroup: 75, atomRank: 1)
!2650 = !DILocation(line: 1085, column: 29, scope: !2432, atomGroup: 76, atomRank: 2)
!2651 = !DILocation(line: 1085, column: 19, scope: !2432)
!2652 = !DILocation(line: 1085, column: 21, scope: !2432, atomGroup: 76, atomRank: 1)
!2653 = !DILocation(line: 1086, column: 9, scope: !2432)
!2654 = !DILocation(line: 1086, column: 27, scope: !2432, atomGroup: 77, atomRank: 1)
!2655 = !DILocation(line: 1087, column: 9, scope: !2432)
!2656 = !DILocation(line: 1087, column: 27, scope: !2432, atomGroup: 78, atomRank: 1)
!2657 = !DILocation(line: 1088, column: 9, scope: !2432)
!2658 = !DILocation(line: 1088, column: 27, scope: !2432, atomGroup: 79, atomRank: 1)
!2659 = !DILocation(line: 1089, column: 9, scope: !2432)
!2660 = !DILocation(line: 1089, column: 27, scope: !2432, atomGroup: 80, atomRank: 1)
!2661 = !DILocation(line: 1090, column: 29, scope: !2432, atomGroup: 81, atomRank: 2)
!2662 = !DILocation(line: 1090, column: 19, scope: !2432)
!2663 = !DILocation(line: 1090, column: 21, scope: !2432, atomGroup: 81, atomRank: 1)
!2664 = !DILocation(line: 1091, column: 29, scope: !2432, atomGroup: 82, atomRank: 2)
!2665 = !DILocation(line: 1091, column: 19, scope: !2432)
!2666 = !DILocation(line: 1091, column: 21, scope: !2432, atomGroup: 82, atomRank: 1)
!2667 = !DILocation(line: 1092, column: 29, scope: !2432, atomGroup: 83, atomRank: 2)
!2668 = !DILocation(line: 1092, column: 19, scope: !2432)
!2669 = !DILocation(line: 1092, column: 21, scope: !2432, atomGroup: 83, atomRank: 1)
!2670 = !DILocation(line: 1093, column: 29, scope: !2432, atomGroup: 84, atomRank: 2)
!2671 = !DILocation(line: 1093, column: 19, scope: !2432)
!2672 = !DILocation(line: 1093, column: 21, scope: !2432, atomGroup: 84, atomRank: 1)
!2673 = !DILocation(line: 1094, column: 29, scope: !2432, atomGroup: 85, atomRank: 2)
!2674 = !DILocation(line: 1094, column: 19, scope: !2432)
!2675 = !DILocation(line: 1094, column: 21, scope: !2432, atomGroup: 85, atomRank: 1)
!2676 = !DILocation(line: 1095, column: 29, scope: !2432, atomGroup: 86, atomRank: 2)
!2677 = !DILocation(line: 1095, column: 19, scope: !2432)
!2678 = !DILocation(line: 1095, column: 21, scope: !2432, atomGroup: 86, atomRank: 1)
!2679 = !DILocation(line: 1096, column: 29, scope: !2432, atomGroup: 87, atomRank: 2)
!2680 = !DILocation(line: 1096, column: 19, scope: !2432)
!2681 = !DILocation(line: 1096, column: 21, scope: !2432, atomGroup: 87, atomRank: 1)
!2682 = !DILocation(line: 1097, column: 29, scope: !2432, atomGroup: 88, atomRank: 2)
!2683 = !DILocation(line: 1097, column: 19, scope: !2432)
!2684 = !DILocation(line: 1097, column: 21, scope: !2432, atomGroup: 88, atomRank: 1)
!2685 = !DILocation(line: 1098, column: 29, scope: !2432, atomGroup: 89, atomRank: 2)
!2686 = !DILocation(line: 1098, column: 19, scope: !2432)
!2687 = !DILocation(line: 1098, column: 21, scope: !2432, atomGroup: 89, atomRank: 1)
!2688 = !DILocation(line: 1099, column: 34, scope: !2432)
!2689 = !DILocation(line: 1099, column: 19, scope: !2432)
!2690 = !DILocation(line: 1099, column: 25, scope: !2432)
!2691 = !DILocation(line: 1099, column: 25, scope: !2432, atomGroup: 90, atomRank: 2)
!2692 = !DILocation(line: 1099, column: 25, scope: !2432, atomGroup: 90, atomRank: 1)
!2693 = !DILocation(line: 1100, column: 34, scope: !2432)
!2694 = !DILocation(line: 1100, column: 25, scope: !2432)
!2695 = !DILocation(line: 1100, column: 25, scope: !2432, atomGroup: 91, atomRank: 2)
!2696 = !DILocation(line: 1100, column: 25, scope: !2432, atomGroup: 91, atomRank: 1)
!2697 = !DILocation(line: 1101, column: 34, scope: !2432)
!2698 = !DILocation(line: 1101, column: 25, scope: !2432)
!2699 = !DILocation(line: 1101, column: 25, scope: !2432, atomGroup: 92, atomRank: 2)
!2700 = !DILocation(line: 1102, column: 25, scope: !2432, atomGroup: 93, atomRank: 2)
!2701 = !DILocation(line: 1102, column: 25, scope: !2432, atomGroup: 93, atomRank: 1)
!2702 = !DILocation(line: 1103, column: 34, scope: !2432)
!2703 = !DILocation(line: 1103, column: 19, scope: !2432)
!2704 = !DILocation(line: 1103, column: 25, scope: !2432)
!2705 = !DILocation(line: 1103, column: 25, scope: !2432, atomGroup: 94, atomRank: 2)
!2706 = !DILocation(line: 1103, column: 25, scope: !2432, atomGroup: 94, atomRank: 1)
!2707 = !DILocation(line: 1104, column: 34, scope: !2432)
!2708 = !DILocation(line: 1104, column: 25, scope: !2432)
!2709 = !DILocation(line: 1104, column: 25, scope: !2432, atomGroup: 95, atomRank: 2)
!2710 = !DILocation(line: 1104, column: 25, scope: !2432, atomGroup: 95, atomRank: 1)
!2711 = !DILocation(line: 1105, column: 34, scope: !2432)
!2712 = !DILocation(line: 1105, column: 25, scope: !2432)
!2713 = !DILocation(line: 1105, column: 25, scope: !2432, atomGroup: 96, atomRank: 2)
!2714 = !DILocation(line: 1106, column: 25, scope: !2432, atomGroup: 97, atomRank: 2)
!2715 = !DILocation(line: 1106, column: 25, scope: !2432, atomGroup: 97, atomRank: 1)
!2716 = !DILocation(line: 1107, column: 34, scope: !2432)
!2717 = !DILocation(line: 1107, column: 19, scope: !2432)
!2718 = !DILocation(line: 1107, column: 25, scope: !2432)
!2719 = !DILocation(line: 1107, column: 25, scope: !2432, atomGroup: 98, atomRank: 2)
!2720 = !DILocation(line: 1107, column: 25, scope: !2432, atomGroup: 98, atomRank: 1)
!2721 = !DILocation(line: 1108, column: 34, scope: !2432)
!2722 = !DILocation(line: 1108, column: 25, scope: !2432)
!2723 = !DILocation(line: 1108, column: 25, scope: !2432, atomGroup: 99, atomRank: 2)
!2724 = !DILocation(line: 1108, column: 25, scope: !2432, atomGroup: 99, atomRank: 1)
!2725 = !DILocation(line: 1109, column: 34, scope: !2432)
!2726 = !DILocation(line: 1109, column: 25, scope: !2432)
!2727 = !DILocation(line: 1109, column: 25, scope: !2432, atomGroup: 100, atomRank: 2)
!2728 = !DILocation(line: 1110, column: 25, scope: !2432, atomGroup: 101, atomRank: 2)
!2729 = !DILocation(line: 1110, column: 25, scope: !2432, atomGroup: 101, atomRank: 1)
!2730 = !DILocation(line: 1111, column: 34, scope: !2432)
!2731 = !DILocation(line: 1111, column: 19, scope: !2432)
!2732 = !DILocation(line: 1111, column: 25, scope: !2432)
!2733 = !DILocation(line: 1111, column: 25, scope: !2432, atomGroup: 102, atomRank: 2)
!2734 = !DILocation(line: 1111, column: 25, scope: !2432, atomGroup: 102, atomRank: 1)
!2735 = !DILocation(line: 1112, column: 34, scope: !2432)
!2736 = !DILocation(line: 1112, column: 25, scope: !2432)
!2737 = !DILocation(line: 1112, column: 25, scope: !2432, atomGroup: 103, atomRank: 2)
!2738 = !DILocation(line: 1112, column: 25, scope: !2432, atomGroup: 103, atomRank: 1)
!2739 = !DILocation(line: 1113, column: 34, scope: !2432)
!2740 = !DILocation(line: 1113, column: 25, scope: !2432)
!2741 = !DILocation(line: 1113, column: 25, scope: !2432, atomGroup: 104, atomRank: 2)
!2742 = !DILocation(line: 1114, column: 25, scope: !2432, atomGroup: 105, atomRank: 2)
!2743 = !DILocation(line: 1114, column: 25, scope: !2432, atomGroup: 105, atomRank: 1)
!2744 = !DILocation(line: 1115, column: 16, scope: !2745)
!2745 = distinct !DILexicalBlock(scope: !2432, file: !8, line: 1115, column: 13)
!2746 = !DILocation(line: 1115, column: 22, scope: !2745)
!2747 = !DILocation(line: 1115, column: 22, scope: !2745, atomGroup: 106, atomRank: 2)
!2748 = !DILocation(line: 1115, column: 22, scope: !2745, atomGroup: 106, atomRank: 1)
!2749 = !DILocation(line: 1116, column: 25, scope: !2750, atomGroup: 107, atomRank: 2)
!2750 = distinct !DILexicalBlock(scope: !2745, file: !8, line: 1115, column: 30)
!2751 = !DILocation(line: 1117, column: 9, scope: !2750)
!2752 = !DILocation(line: 1117, column: 23, scope: !2753)
!2753 = distinct !DILexicalBlock(scope: !2745, file: !8, line: 1117, column: 20)
!2754 = !DILocation(line: 1117, column: 29, scope: !2753)
!2755 = !DILocation(line: 1117, column: 29, scope: !2753, atomGroup: 108, atomRank: 2)
!2756 = !DILocation(line: 1117, column: 29, scope: !2753, atomGroup: 108, atomRank: 1)
!2757 = !DILocation(line: 1118, column: 39, scope: !2758)
!2758 = distinct !DILexicalBlock(scope: !2753, file: !8, line: 1117, column: 37)
!2759 = !DILocation(line: 1118, column: 36, scope: !2758)
!2760 = !DILocation(line: 1118, column: 25, scope: !2758)
!2761 = !DILocation(line: 1118, column: 25, scope: !2758, atomGroup: 109, atomRank: 2)
!2762 = !DILocation(line: 1119, column: 9, scope: !2758)
!2763 = !DILocation(line: 1120, column: 25, scope: !2764, atomGroup: 110, atomRank: 2)
!2764 = distinct !DILexicalBlock(scope: !2753, file: !8, line: 1119, column: 16)
!2765 = !DILocation(line: 0, scope: !2745)
!2766 = !DILocation(line: 1122, column: 21, scope: !2432)
!2767 = !DILocation(line: 1122, column: 32, scope: !2432)
!2768 = !DILocation(line: 1122, column: 23, scope: !2432)
!2769 = !DILocation(line: 1122, column: 43, scope: !2432)
!2770 = !DILocation(line: 1122, column: 34, scope: !2432)
!2771 = !DILocation(line: 1122, column: 54, scope: !2432)
!2772 = !DILocation(line: 1122, column: 45, scope: !2432)
!2773 = !DILocation(line: 1122, column: 57, scope: !2432, atomGroup: 111, atomRank: 2)
!2774 = !DILocation(line: 1123, column: 40, scope: !2775)
!2775 = distinct !DILexicalBlock(scope: !2432, file: !8, line: 1123, column: 13)
!2776 = !DILocation(line: 1123, column: 37, scope: !2775)
!2777 = !DILocation(line: 1123, column: 13, scope: !2775)
!2778 = !DILocation(line: 1123, column: 13, scope: !2775, atomGroup: 112, atomRank: 2)
!2779 = !DILocation(line: 1123, column: 13, scope: !2775, atomGroup: 112, atomRank: 1)
!2780 = !DILocalVariable(name: "p", arg: 1, scope: !2781, file: !8, line: 108, type: !2784)
!2781 = distinct !DISubprogram(name: "EftPOt_Add", scope: !8, file: !8, line: 108, type: !2782, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2785, keyInstructions: true)
!2782 = !DISubroutineType(types: !2783)
!2783 = !{null, !2784, !30, !30}
!2784 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 64)
!2785 = !{!2780, !2786, !2787, !2788}
!2786 = !DILocalVariable(name: "z", arg: 2, scope: !2781, file: !8, line: 108, type: !30)
!2787 = !DILocalVariable(name: "layer", arg: 3, scope: !2781, file: !8, line: 108, type: !30)
!2788 = !DILocalVariable(name: "e", scope: !2781, file: !8, line: 109, type: !2789)
!2789 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2790, size: 32)
!2790 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !79, line: 30, baseType: !2791)
!2791 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !79, line: 27, size: 64, elements: !2792)
!2792 = !{!2793, !2794}
!2793 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !2791, file: !79, line: 28, baseType: !77, size: 32)
!2794 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !2791, file: !79, line: 29, baseType: !77, size: 32, offset: 32)
!2795 = !DILocation(line: 0, scope: !2781, inlinedAt: !2796)
!2796 = distinct !DILocation(line: 1124, column: 13, scope: !2797)
!2797 = distinct !DILexicalBlock(scope: !2775, file: !8, line: 1123, column: 48)
!2798 = !DILocation(line: 114, column: 11, scope: !2799, inlinedAt: !2796, atomGroup: 3, atomRank: 2)
!2799 = distinct !DILexicalBlock(scope: !2781, file: !8, line: 114, column: 9)
!2800 = !DILocation(line: 114, column: 11, scope: !2799, inlinedAt: !2796, atomGroup: 3, atomRank: 1)
!2801 = !DILocation(line: 115, column: 14, scope: !2802, inlinedAt: !2796)
!2802 = distinct !DILexicalBlock(scope: !2799, file: !8, line: 114, column: 16)
!2803 = !DILocation(line: 116, column: 5, scope: !2802, inlinedAt: !2796)
!2804 = !DILocation(line: 116, column: 18, scope: !2805, inlinedAt: !2796, atomGroup: 5, atomRank: 2)
!2805 = distinct !DILexicalBlock(scope: !2799, file: !8, line: 116, column: 16)
!2806 = !DILocation(line: 0, scope: !2805, inlinedAt: !2796)
!2807 = !DILocation(line: 116, column: 18, scope: !2805, inlinedAt: !2796, atomGroup: 5, atomRank: 1)
!2808 = !DILocation(line: 117, column: 14, scope: !2809, inlinedAt: !2796)
!2809 = distinct !DILexicalBlock(scope: !2805, file: !8, line: 116, column: 29)
!2810 = !DILocation(line: 118, column: 5, scope: !2809, inlinedAt: !2796)
!2811 = !DILocation(line: 119, column: 14, scope: !2812, inlinedAt: !2796)
!2812 = distinct !DILexicalBlock(scope: !2805, file: !8, line: 118, column: 12)
!2813 = !DILocation(line: 121, column: 8, scope: !2781, inlinedAt: !2796)
!2814 = !DILocation(line: 121, column: 14, scope: !2781, inlinedAt: !2796)
!2815 = !DILocation(line: 121, column: 19, scope: !2781, inlinedAt: !2796, atomGroup: 8, atomRank: 1)
!2816 = !DILocation(line: 122, column: 13, scope: !2781, inlinedAt: !2796, atomGroup: 9, atomRank: 1)
!2817 = !DILocation(line: 1125, column: 9, scope: !2797)
!2818 = !DILocation(line: 1125, column: 20, scope: !2819)
!2819 = distinct !DILexicalBlock(scope: !2775, file: !8, line: 1125, column: 20)
!2820 = !DILocation(line: 1125, column: 20, scope: !2819, atomGroup: 113, atomRank: 2)
!2821 = !DILocation(line: 1125, column: 20, scope: !2819, atomGroup: 113, atomRank: 1)
!2822 = !DILocation(line: 0, scope: !2781, inlinedAt: !2823)
!2823 = distinct !DILocation(line: 1126, column: 13, scope: !2824)
!2824 = distinct !DILexicalBlock(scope: !2819, file: !8, line: 1125, column: 45)
!2825 = !DILocation(line: 114, column: 11, scope: !2799, inlinedAt: !2823, atomGroup: 3, atomRank: 2)
!2826 = !DILocation(line: 114, column: 11, scope: !2799, inlinedAt: !2823, atomGroup: 3, atomRank: 1)
!2827 = !DILocation(line: 115, column: 14, scope: !2802, inlinedAt: !2823)
!2828 = !DILocation(line: 116, column: 5, scope: !2802, inlinedAt: !2823)
!2829 = !DILocation(line: 116, column: 18, scope: !2805, inlinedAt: !2823, atomGroup: 5, atomRank: 2)
!2830 = !DILocation(line: 0, scope: !2805, inlinedAt: !2823)
!2831 = !DILocation(line: 116, column: 18, scope: !2805, inlinedAt: !2823, atomGroup: 5, atomRank: 1)
!2832 = !DILocation(line: 117, column: 14, scope: !2809, inlinedAt: !2823)
!2833 = !DILocation(line: 118, column: 5, scope: !2809, inlinedAt: !2823)
!2834 = !DILocation(line: 119, column: 14, scope: !2812, inlinedAt: !2823)
!2835 = !DILocation(line: 121, column: 8, scope: !2781, inlinedAt: !2823)
!2836 = !DILocation(line: 121, column: 14, scope: !2781, inlinedAt: !2823)
!2837 = !DILocation(line: 121, column: 19, scope: !2781, inlinedAt: !2823, atomGroup: 8, atomRank: 1)
!2838 = !DILocation(line: 122, column: 13, scope: !2781, inlinedAt: !2823, atomGroup: 9, atomRank: 1)
!2839 = !DILocation(line: 1127, column: 9, scope: !2824)
!2840 = !DILocation(line: 1128, column: 61, scope: !2841)
!2841 = distinct !DILexicalBlock(scope: !2819, file: !8, line: 1127, column: 16)
!2842 = !DILocation(line: 1128, column: 58, scope: !2841)
!2843 = !DILocation(line: 0, scope: !2781, inlinedAt: !2844)
!2844 = distinct !DILocation(line: 1128, column: 13, scope: !2841)
!2845 = !DILocation(line: 114, column: 11, scope: !2799, inlinedAt: !2844, atomGroup: 3, atomRank: 2)
!2846 = !DILocation(line: 114, column: 11, scope: !2799, inlinedAt: !2844, atomGroup: 3, atomRank: 1)
!2847 = !DILocation(line: 115, column: 14, scope: !2802, inlinedAt: !2844)
!2848 = !DILocation(line: 116, column: 5, scope: !2802, inlinedAt: !2844)
!2849 = !DILocation(line: 116, column: 18, scope: !2805, inlinedAt: !2844, atomGroup: 5, atomRank: 2)
!2850 = !DILocation(line: 0, scope: !2805, inlinedAt: !2844)
!2851 = !DILocation(line: 116, column: 18, scope: !2805, inlinedAt: !2844, atomGroup: 5, atomRank: 1)
!2852 = !DILocation(line: 117, column: 14, scope: !2809, inlinedAt: !2844)
!2853 = !DILocation(line: 118, column: 5, scope: !2809, inlinedAt: !2844)
!2854 = !DILocation(line: 119, column: 14, scope: !2812, inlinedAt: !2844)
!2855 = !DILocation(line: 111, column: 15, scope: !2856, inlinedAt: !2844, atomGroup: 1, atomRank: 2)
!2856 = distinct !DILexicalBlock(scope: !2781, file: !8, line: 111, column: 9)
!2857 = !DILocation(line: 111, column: 15, scope: !2856, inlinedAt: !2844, atomGroup: 1, atomRank: 1)
!2858 = !DILocation(line: 0, scope: !2799, inlinedAt: !2844)
!2859 = !DILocation(line: 121, column: 8, scope: !2781, inlinedAt: !2844)
!2860 = !DILocation(line: 121, column: 14, scope: !2781, inlinedAt: !2844)
!2861 = !DILocation(line: 121, column: 19, scope: !2781, inlinedAt: !2844, atomGroup: 8, atomRank: 1)
!2862 = !DILocation(line: 122, column: 13, scope: !2781, inlinedAt: !2844, atomGroup: 9, atomRank: 1)
!2863 = !DILocation(line: 1130, column: 5, scope: !2432)
!2864 = !DILocation(line: 1131, column: 20, scope: !2432, atomGroup: 114, atomRank: 2)
!2865 = !DILocation(line: 1008, column: 18, scope: !2392, atomGroup: 11, atomRank: 1)
!2866 = !DILocation(line: 1008, column: 5, scope: !2392, atomGroup: 12, atomRank: 1)
!2867 = distinct !{!2867, !2868, !2869}
!2868 = !DILocation(line: 1008, column: 5, scope: !2392)
!2869 = !DILocation(line: 1132, column: 5, scope: !2392)
!2870 = !DILocation(line: 1133, column: 1, scope: !2392)
!2871 = !DILocation(line: 1133, column: 1, scope: !2392, atomGroup: 115, atomRank: 1)
!2872 = !DISubprogram(name: "Vu0Cur_ProjectPoint", scope: !8, file: !8, line: 57, type: !2873, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2873 = !DISubroutineType(types: !2874)
!2874 = !{!30, !2875, !103}
!2875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2410, size: 64)
!2876 = !DISubprogram(name: "BtlCharApi_IsCircleDash", scope: !8, file: !8, line: 66, type: !1823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2877 = !DISubprogram(name: "BtlScene_GetStageFlag", scope: !8, file: !8, line: 67, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

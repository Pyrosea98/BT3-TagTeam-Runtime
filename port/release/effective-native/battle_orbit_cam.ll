; ModuleID = '/src/src/battle/orbit_cam.c'
source_filename = "/src/src/battle/orbit_cam.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.Vec4 = type { float, float, float, float }

@gOrbitCam = external local_unnamed_addr global i32, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @OrbitCam_Reset() local_unnamed_addr #0 !dbg !10 {
  %1 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !14
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !14
  %3 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 688) #7, !dbg !15
  %4 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !16
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !17
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !18
  tail call void @View_InitLayout(ptr noundef %6, i32 noundef 0) #7, !dbg !19
    #dbg_value(float 2.100000e+01, !20, !DIExpression(), !28)
  %7 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !30
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !31
  store float 2.100000e+01, ptr addrspace(271) %8, align 16, !dbg !32
    #dbg_value(float 5.000000e+00, !33, !DIExpression(), !39)
    #dbg_value(float 5.000000e+02, !38, !DIExpression(), !39)
  %9 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !41
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !42
  store float 5.000000e+00, ptr addrspace(271) %10, align 4, !dbg !43
  %11 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !44
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !45
  store float 5.000000e+02, ptr addrspace(271) %12, align 8, !dbg !46
    #dbg_value(float 0x3FF921FB40000000, !47, !DIExpression(), !50)
  %13 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !52
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 60, !dbg !53
  store float 0x3FF921FB40000000, ptr addrspace(271) %14, align 4, !dbg !54
    #dbg_value(float 0.000000e+00, !55, !DIExpression(), !62)
    #dbg_value(float 0xC020947AE0000000, !60, !DIExpression(), !62)
    #dbg_value(float 0.000000e+00, !61, !DIExpression(), !62)
  %15 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !64
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 32, !dbg !65
  store float 0.000000e+00, ptr addrspace(271) %16, align 16, !dbg !66
  %17 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !67
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 36, !dbg !68
  store float 0xC020947AE0000000, ptr addrspace(271) %18, align 4, !dbg !69
  %19 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !70
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 40, !dbg !71
  store float 0.000000e+00, ptr addrspace(271) %20, align 8, !dbg !72
  %21 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !73
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !74
  store float 1.000000e+00, ptr addrspace(271) %22, align 4, !dbg !75
    #dbg_value(float 0.000000e+00, !76, !DIExpression(), !81)
    #dbg_value(float 0x400921FB40000000, !79, !DIExpression(), !81)
    #dbg_value(float 0.000000e+00, !80, !DIExpression(), !81)
  %23 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !83
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !84
  store float 0.000000e+00, ptr addrspace(271) %24, align 16, !dbg !85
  %25 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !86
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 20, !dbg !87
  store float 0x400921FB40000000, ptr addrspace(271) %26, align 4, !dbg !88
  %27 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !89
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 24, !dbg !90
  store float 0.000000e+00, ptr addrspace(271) %28, align 8, !dbg !91
  %29 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !92
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 28, !dbg !93
  store float 1.000000e+00, ptr addrspace(271) %30, align 4, !dbg !94
  ret void, !dbg !95
}

; Function Attrs: noimplicitfloat
declare !dbg !96 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !104 dso_local void @View_InitLayout(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OrbitCam_SetDist(float noundef %0) local_unnamed_addr #2 !dbg !21 {
    #dbg_value(float %0, !20, !DIExpression(), !153)
  %2 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !154
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !155
  store float %0, ptr addrspace(271) %3, align 16, !dbg !156
  ret void, !dbg !157
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OrbitCam_SetDistRange(float noundef %0, float noundef %1) local_unnamed_addr #2 !dbg !34 {
    #dbg_value(float %0, !33, !DIExpression(), !158)
    #dbg_value(float %1, !38, !DIExpression(), !158)
  %3 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !159
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !160
  store float %0, ptr addrspace(271) %4, align 4, !dbg !161
  %5 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !162
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !163
  store float %1, ptr addrspace(271) %6, align 8, !dbg !164
  ret void, !dbg !165
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OrbitCam_SetPitchLimit(float noundef %0) local_unnamed_addr #2 !dbg !48 {
    #dbg_value(float %0, !47, !DIExpression(), !166)
  %2 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !167
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 60, !dbg !168
  store float %0, ptr addrspace(271) %3, align 4, !dbg !169
  ret void, !dbg !170
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OrbitCam_SetTarget(float noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !56 {
    #dbg_value(float %0, !55, !DIExpression(), !171)
    #dbg_value(float %1, !60, !DIExpression(), !171)
    #dbg_value(float %2, !61, !DIExpression(), !171)
  %4 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !172
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !173
  store float %0, ptr addrspace(271) %5, align 16, !dbg !174
  %6 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !175
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !176
  store float %1, ptr addrspace(271) %7, align 4, !dbg !177
  %8 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !178
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !179
  store float %2, ptr addrspace(271) %9, align 8, !dbg !180
  %10 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !181
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !182
  store float 1.000000e+00, ptr addrspace(271) %11, align 4, !dbg !183
  ret void, !dbg !184
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OrbitCam_SetAngles(float noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !77 {
    #dbg_value(float %0, !76, !DIExpression(), !185)
    #dbg_value(float %1, !79, !DIExpression(), !185)
    #dbg_value(float %2, !80, !DIExpression(), !185)
  %4 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !186
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !187
  store float %0, ptr addrspace(271) %5, align 16, !dbg !188
  %6 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !189
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !190
  store float %1, ptr addrspace(271) %7, align 4, !dbg !191
  %8 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !192
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !193
  store float %2, ptr addrspace(271) %9, align 8, !dbg !194
  %10 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !195
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !196
  store float 1.000000e+00, ptr addrspace(271) %11, align 4, !dbg !197
  ret void, !dbg !198
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @OrbitCam_Init() local_unnamed_addr #0 !dbg !199 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 688, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !200
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !201
  store ptr addrspace(271) %2, ptr @gOrbitCam, align 4, !dbg !202
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 688) #7, !dbg !203
  %4 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !205
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !206
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !207
  tail call void @View_InitLayout(ptr noundef %6, i32 noundef 0) #7, !dbg !208
    #dbg_value(float 2.100000e+01, !20, !DIExpression(), !209)
  %7 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !211
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !212
  store float 2.100000e+01, ptr addrspace(271) %8, align 16, !dbg !213
    #dbg_value(float 5.000000e+00, !33, !DIExpression(), !214)
    #dbg_value(float 5.000000e+02, !38, !DIExpression(), !214)
  %9 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !216
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !217
  store float 5.000000e+00, ptr addrspace(271) %10, align 4, !dbg !218
  %11 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !219
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !220
  store float 5.000000e+02, ptr addrspace(271) %12, align 8, !dbg !221
    #dbg_value(float 0x3FF921FB40000000, !47, !DIExpression(), !222)
  %13 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !224
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 60, !dbg !225
  store float 0x3FF921FB40000000, ptr addrspace(271) %14, align 4, !dbg !226
    #dbg_value(float 0.000000e+00, !55, !DIExpression(), !227)
    #dbg_value(float 0xC020947AE0000000, !60, !DIExpression(), !227)
    #dbg_value(float 0.000000e+00, !61, !DIExpression(), !227)
  %15 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !229
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 32, !dbg !230
  store float 0.000000e+00, ptr addrspace(271) %16, align 16, !dbg !231
  %17 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !232
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 36, !dbg !233
  store float 0xC020947AE0000000, ptr addrspace(271) %18, align 4, !dbg !234
  %19 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !235
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 40, !dbg !236
  store float 0.000000e+00, ptr addrspace(271) %20, align 8, !dbg !237
  %21 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !238
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !239
  store float 1.000000e+00, ptr addrspace(271) %22, align 4, !dbg !240
    #dbg_value(float 0.000000e+00, !76, !DIExpression(), !241)
    #dbg_value(float 0x400921FB40000000, !79, !DIExpression(), !241)
    #dbg_value(float 0.000000e+00, !80, !DIExpression(), !241)
  %23 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !243
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !244
  store float 0.000000e+00, ptr addrspace(271) %24, align 16, !dbg !245
  %25 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !246
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 20, !dbg !247
  store float 0x400921FB40000000, ptr addrspace(271) %26, align 4, !dbg !248
  %27 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !249
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 24, !dbg !250
  store float 0.000000e+00, ptr addrspace(271) %28, align 8, !dbg !251
  %29 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !252
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 28, !dbg !253
  store float 1.000000e+00, ptr addrspace(271) %30, align 4, !dbg !254
  ret void, !dbg !255
}

; Function Attrs: noimplicitfloat
declare !dbg !256 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @OrbitCam_Term() local_unnamed_addr #0 !dbg !260 {
  %1 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !261
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !261
  tail call void @Heap_Free(ptr noundef %2) #7, !dbg !262
  store ptr addrspace(271) null, ptr @gOrbitCam, align 4, !dbg !263
  ret void, !dbg !264
}

; Function Attrs: noimplicitfloat
declare !dbg !265 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @OrbitCam_Update(i32 noundef %0) local_unnamed_addr #0 !dbg !268 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !348
    #dbg_assign(i1 poison, !273, !DIExpression(), !348, ptr %2, !DIExpression(), !349)
    #dbg_value(i32 %0, !272, !DIExpression(), !349)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !350
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), !276, !DIExpression(), !349)
  %3 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !351
    #dbg_value(ptr addrspace(271) %3, !339, !DIExpression(DW_OP_plus_uconst, 80, DW_OP_stack_value), !349)
    #dbg_value(float 0.000000e+00, !345, !DIExpression(), !349)
    #dbg_value(float 0.000000e+00, !346, !DIExpression(), !349)
    #dbg_value(float 0.000000e+00, !347, !DIExpression(), !349)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !352
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !352
  %6 = icmp ne i32 %5, 0, !dbg !354
    #dbg_value(i32 poison, !272, !DIExpression(), !349)
  %7 = icmp eq i32 %0, 0, !dbg !355
  %8 = or i1 %7, %6, !dbg !355
  br i1 %8, label %25, label %9, !dbg !357

9:                                                ; preds = %1
  %10 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 420), align 4, !dbg !358
  %11 = tail call float @llvm.fabs.f32(float %10), !dbg !361
  %12 = fcmp ogt float %11, 0x3FB9999980000000, !dbg !361
    #dbg_value(float poison, !345, !DIExpression(), !349)
  %13 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 424), align 4, !dbg !362
  %14 = tail call float @llvm.fabs.f32(float %13), !dbg !364
  %15 = fcmp ogt float %14, 0x3FB9999980000000, !dbg !364
    #dbg_value(float poison, !346, !DIExpression(), !349)
  %16 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 432), align 4, !dbg !365
  %17 = tail call float @llvm.fabs.f32(float %16), !dbg !367
  %18 = fcmp ogt float %17, 0x3FB9999980000000, !dbg !367
  %19 = fmul float %16, 5.000000e-01
  %20 = select i1 %18, float %19, float 0.000000e+00, !dbg !367
  %21 = fmul float %10, 0x3FB9999980000000, !dbg !368
  %22 = select i1 %12, float %21, float 0.000000e+00, !dbg !361
  %23 = fmul float %13, 0x3FB9999980000000, !dbg !369
  %24 = select i1 %15, float %23, float 0.000000e+00, !dbg !364
  br label %25, !dbg !367

25:                                               ; preds = %9, %1
  %26 = phi float [ 0.000000e+00, %1 ], [ %22, %9 ], !dbg !349
  %27 = phi float [ 0.000000e+00, %1 ], [ %24, %9 ], !dbg !349
  %28 = phi float [ 0.000000e+00, %1 ], [ %20, %9 ], !dbg !349
    #dbg_value(float %28, !347, !DIExpression(), !349)
    #dbg_value(float %27, !346, !DIExpression(), !349)
    #dbg_value(float %26, !345, !DIExpression(), !349)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !370
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !371
  %31 = fadd float %26, %30, !dbg !372
  store float %31, ptr addrspace(271) %29, align 4, !dbg !373
  %32 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !374
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 20, !dbg !376
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !376
  %35 = fcmp olt float %34, 0xC00921FB40000000, !dbg !377
  br i1 %35, label %36, label %41, !dbg !378

36:                                               ; preds = %25
  %37 = fadd float %34, 0x401921FB40000000, !dbg !379
  store float %37, ptr addrspace(271) %33, align 4, !dbg !381
  %38 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !382
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 20
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !384
  br label %41, !dbg !385

41:                                               ; preds = %36, %25
  %42 = phi float [ %40, %36 ], [ %34, %25 ], !dbg !384
  %43 = phi ptr addrspace(271) [ %38, %36 ], [ %32, %25 ], !dbg !382
  %44 = fcmp ogt float %42, 0x400921FB40000000, !dbg !386
  br i1 %44, label %45, label %49, !dbg !387

45:                                               ; preds = %41
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 20, !dbg !384
  %47 = fadd float %42, 0xC01921FB40000000, !dbg !388
  store float %47, ptr addrspace(271) %46, align 4, !dbg !390
  %48 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !391
  br label %49, !dbg !392

49:                                               ; preds = %45, %41
  %50 = phi ptr addrspace(271) [ %48, %45 ], [ %43, %41 ], !dbg !391
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !393
  %52 = load float, ptr addrspace(271) %51, align 16, !dbg !394
  %53 = fsub float %52, %27, !dbg !395
  store float %53, ptr addrspace(271) %51, align 16, !dbg !396
  %54 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !397
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 68, !dbg !399
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !399
  %57 = icmp eq i32 %56, 0, !dbg !400
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 16, !dbg !401
  %59 = load float, ptr addrspace(271) %58, align 16, !dbg !401
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 60, !dbg !401
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !401
  %62 = fneg float %61, !dbg !401
  %63 = fcmp olt float %59, %62, !dbg !401
  br i1 %57, label %67, label %64, !dbg !402

64:                                               ; preds = %49
  br i1 %63, label %65, label %72, !dbg !403

65:                                               ; preds = %64
  store float %62, ptr addrspace(271) %58, align 16, !dbg !406
  %66 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !408
  br label %72, !dbg !409

67:                                               ; preds = %49
  br i1 %63, label %68, label %72, !dbg !410

68:                                               ; preds = %67
  store float %62, ptr addrspace(271) %58, align 16, !dbg !413
  %69 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !415
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 60
  %71 = load float, ptr addrspace(271) %70, align 4, !dbg !416
  br label %72, !dbg !417

72:                                               ; preds = %67, %68, %64, %65
  %73 = phi float [ 0.000000e+00, %64 ], [ 0.000000e+00, %65 ], [ %71, %68 ], [ %61, %67 ], !dbg !401
  %74 = phi ptr addrspace(271) [ %54, %64 ], [ %66, %65 ], [ %69, %68 ], [ %54, %67 ]
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !401
  %76 = load float, ptr addrspace(271) %75, align 16, !dbg !401
    #dbg_value(float %76, !344, !DIExpression(), !349)
    #dbg_value(float %73, !343, !DIExpression(), !349)
    #dbg_value(ptr addrspace(271) %3, !341, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !349)
  %77 = fcmp ogt float %76, %73, !dbg !418
  br i1 %77, label %78, label %80, !dbg !420

78:                                               ; preds = %72
  store float %73, ptr addrspace(271) %75, align 16, !dbg !421
  %79 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !423
  br label %80, !dbg !424

80:                                               ; preds = %78, %72
  %81 = phi ptr addrspace(271) [ %79, %78 ], [ %74, %72 ], !dbg !423
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 48, !dbg !425
  %83 = load float, ptr addrspace(271) %82, align 16, !dbg !426
  %84 = fadd float %28, %83, !dbg !427
  store float %84, ptr addrspace(271) %82, align 16, !dbg !428
  %85 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !429
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 48, !dbg !431
  %87 = load float, ptr addrspace(271) %86, align 16, !dbg !431
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 52, !dbg !432
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !432
  %90 = fcmp olt float %87, %89, !dbg !433
  br i1 %90, label %91, label %95, !dbg !434

91:                                               ; preds = %80
  store float %89, ptr addrspace(271) %86, align 16, !dbg !435
  %92 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !437
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 48
  %94 = load float, ptr addrspace(271) %93, align 16, !dbg !439
  br label %95, !dbg !440

95:                                               ; preds = %91, %80
  %96 = phi float [ %94, %91 ], [ %87, %80 ], !dbg !439
  %97 = phi ptr addrspace(271) [ %92, %91 ], [ %85, %80 ], !dbg !437
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 56, !dbg !441
  %99 = load float, ptr addrspace(271) %98, align 8, !dbg !441
  %100 = fcmp ogt float %96, %99, !dbg !442
  br i1 %100, label %101, label %104, !dbg !443

101:                                              ; preds = %95
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 48, !dbg !439
  store float %99, ptr addrspace(271) %102, align 16, !dbg !444
  %103 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !446
  br label %104, !dbg !447

104:                                              ; preds = %101, %95
  %105 = phi ptr addrspace(271) [ %103, %101 ], [ %97, %95 ], !dbg !446
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !448
    #dbg_value(ptr addrspace(271) %106, !339, !DIExpression(), !349)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !449
    #dbg_value(ptr addrspace(271) %107, !341, !DIExpression(), !349)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 16, !dbg !450
  %109 = load float, ptr addrspace(271) %108, align 16, !dbg !451
  %110 = tail call float @Port_cosf(float noundef %109) #7, !dbg !452
  %111 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !453
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 20, !dbg !454
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !454
  %114 = tail call float @Port_sinf(float noundef %113) #7, !dbg !455
  %115 = fmul float %110, %114, !dbg !456
  store float %115, ptr %2, align 4, !dbg !457, !DIAssignID !458
    #dbg_assign(float %115, !273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !458, ptr %2, !DIExpression(), !349)
  %116 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !459
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !460
  %118 = load float, ptr addrspace(271) %117, align 16, !dbg !461
  %119 = tail call float @Port_sinf(float noundef %118) #7, !dbg !462
  %120 = fneg float %119, !dbg !463
  %121 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !464
  store float %120, ptr %121, align 4, !dbg !465, !DIAssignID !466
    #dbg_assign(float %120, !273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !466, ptr %121, !DIExpression(), !349)
  %122 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !467
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !468
  %124 = load float, ptr addrspace(271) %123, align 16, !dbg !469
  %125 = tail call float @Port_cosf(float noundef %124) #7, !dbg !470
  %126 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !471
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 20, !dbg !472
  %128 = load float, ptr addrspace(271) %127, align 4, !dbg !472
  %129 = tail call float @Port_cosf(float noundef %128) #7, !dbg !473
  %130 = fmul float %125, %129, !dbg !474
  %131 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !475
  store float %130, ptr %131, align 4, !dbg !476, !DIAssignID !477
    #dbg_assign(float %130, !273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !477, ptr %131, !DIExpression(), !349)
  %132 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !478
  store float 1.000000e+00, ptr %132, align 4, !dbg !479, !DIAssignID !480
    #dbg_assign(float 1.000000e+00, !273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !480, ptr %132, !DIExpression(), !349)
  %133 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !481
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 48, !dbg !482
  %135 = load float, ptr addrspace(271) %134, align 16, !dbg !482
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %135) #7, !dbg !483
  %136 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !484
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 32, !dbg !485
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !486
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %138, ptr noundef nonnull %2) #7, !dbg !487
  %139 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !488
  %140 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !489
  %141 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !490
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 16, !dbg !491
  %143 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !492
  call void @View_SetTransform(ptr noundef %139, ptr noundef %140, ptr noundef nonnull %2, ptr noundef %143) #7, !dbg !493
  call void @View_UpdateMatrices(ptr noundef %139, ptr noundef nonnull %2) #7, !dbg !494
  call void @View_Apply(ptr noundef %139, i32 noundef 1) #7, !dbg !495
  %144 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !496
  %145 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !497
  call void @Vec4_Copy(ptr noundef %145, ptr noundef nonnull %2) #7, !dbg !498
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !499
  ret void, !dbg !500
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !501 dso_local float @Port_cosf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !504 dso_local float @Port_sinf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !505 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !509 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !512 dso_local void @View_SetTransform(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !516 dso_local void @View_UpdateMatrices(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !519 dso_local void @View_Apply(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !520 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @OrbitCam_GetTarget(ptr noundef %0) local_unnamed_addr #0 !dbg !523 {
    #dbg_value(ptr %0, !527, !DIExpression(), !528)
  %2 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !529
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !530
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !531
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %4) #7, !dbg !532
  ret void, !dbg !533
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @OrbitCam_GetAngles(ptr noundef %0) local_unnamed_addr #0 !dbg !534 {
    #dbg_value(ptr %0, !536, !DIExpression(), !537)
  %2 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !538
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !539
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !540
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %4) #7, !dbg !541
  ret void, !dbg !542
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @OrbitCam_GetDist() local_unnamed_addr #4 !dbg !543 {
  %1 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !546
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !547
  %3 = load float, ptr addrspace(271) %2, align 16, !dbg !548
  ret float %3, !dbg !549
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OrbitCam_GetDistRange(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #5 !dbg !550 {
    #dbg_value(ptr %0, !555, !DIExpression(), !557)
    #dbg_value(ptr %1, !556, !DIExpression(), !557)
  %3 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !558
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !559
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !560
  store float %5, ptr %0, align 4, !dbg !561
  %6 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !562
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !563
  %8 = load float, ptr addrspace(271) %7, align 8, !dbg !564
  store float %8, ptr %1, align 4, !dbg !565
  ret void, !dbg !566
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @OrbitCam_GetPitchLimit() local_unnamed_addr #4 !dbg !567 {
  %1 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !568
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 60, !dbg !569
  %3 = load float, ptr addrspace(271) %2, align 4, !dbg !570
  ret float %3, !dbg !571
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OrbitCam_ClearAngles() local_unnamed_addr #2 !dbg !572 {
  %1 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !573
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !574
  store float 0.000000e+00, ptr addrspace(271) %2, align 16, !dbg !575
  %3 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !576
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !577
  store float 0.000000e+00, ptr addrspace(271) %4, align 4, !dbg !578
  ret void, !dbg !579
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OrbitCam_SetPadLocked(i32 noundef %0) local_unnamed_addr #2 !dbg !580 {
    #dbg_value(i32 %0, !582, !DIExpression(), !583)
  %2 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !584
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !585
  store i32 %0, ptr addrspace(271) %3, align 16, !dbg !586
  ret void, !dbg !587
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OrbitCam_SetFloorClamp(i32 noundef %0) local_unnamed_addr #2 !dbg !588 {
    #dbg_value(i32 %0, !590, !DIExpression(), !591)
  %2 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !592
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 68, !dbg !593
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !594
  ret void, !dbg !595
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #6

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/orbit_cam.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "OrbitCam_Reset", scope: !11, file: !11, line: 23, type: !12, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/orbit_cam.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null}
!14 = !DILocation(line: 24, column: 12, scope: !10)
!15 = !DILocation(line: 24, column: 5, scope: !10)
!16 = !DILocation(line: 25, column: 22, scope: !10)
!17 = !DILocation(line: 25, column: 33, scope: !10)
!18 = !DILocation(line: 25, column: 21, scope: !10)
!19 = !DILocation(line: 25, column: 5, scope: !10)
!20 = !DILocalVariable(name: "dist", arg: 1, scope: !21, file: !11, line: 136, type: !24)
!21 = distinct !DISubprogram(name: "OrbitCam_SetDist", scope: !11, file: !11, line: 136, type: !22, scopeLine: 136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !27, keyInstructions: true)
!22 = !DISubroutineType(types: !23)
!23 = !{null, !24}
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !25, line: 21, baseType: !26)
!25 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!26 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!27 = !{!20}
!28 = !DILocation(line: 0, scope: !21, inlinedAt: !29)
!29 = distinct !DILocation(line: 26, column: 5, scope: !10)
!30 = !DILocation(line: 137, column: 5, scope: !21, inlinedAt: !29)
!31 = !DILocation(line: 137, column: 16, scope: !21, inlinedAt: !29)
!32 = !DILocation(line: 137, column: 21, scope: !21, inlinedAt: !29, atomGroup: 1, atomRank: 1)
!33 = !DILocalVariable(name: "min", arg: 1, scope: !34, file: !11, line: 141, type: !24)
!34 = distinct !DISubprogram(name: "OrbitCam_SetDistRange", scope: !11, file: !11, line: 141, type: !35, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !37, keyInstructions: true)
!35 = !DISubroutineType(types: !36)
!36 = !{null, !24, !24}
!37 = !{!33, !38}
!38 = !DILocalVariable(name: "max", arg: 2, scope: !34, file: !11, line: 141, type: !24)
!39 = !DILocation(line: 0, scope: !34, inlinedAt: !40)
!40 = distinct !DILocation(line: 27, column: 5, scope: !10)
!41 = !DILocation(line: 142, column: 5, scope: !34, inlinedAt: !40)
!42 = !DILocation(line: 142, column: 16, scope: !34, inlinedAt: !40)
!43 = !DILocation(line: 142, column: 24, scope: !34, inlinedAt: !40, atomGroup: 1, atomRank: 1)
!44 = !DILocation(line: 143, column: 5, scope: !34, inlinedAt: !40)
!45 = !DILocation(line: 143, column: 16, scope: !34, inlinedAt: !40)
!46 = !DILocation(line: 143, column: 24, scope: !34, inlinedAt: !40, atomGroup: 2, atomRank: 1)
!47 = !DILocalVariable(name: "limit", arg: 1, scope: !48, file: !11, line: 147, type: !24)
!48 = distinct !DISubprogram(name: "OrbitCam_SetPitchLimit", scope: !11, file: !11, line: 147, type: !22, scopeLine: 147, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !49, keyInstructions: true)
!49 = !{!47}
!50 = !DILocation(line: 0, scope: !48, inlinedAt: !51)
!51 = distinct !DILocation(line: 28, column: 5, scope: !10)
!52 = !DILocation(line: 148, column: 5, scope: !48, inlinedAt: !51)
!53 = !DILocation(line: 148, column: 16, scope: !48, inlinedAt: !51)
!54 = !DILocation(line: 148, column: 27, scope: !48, inlinedAt: !51, atomGroup: 1, atomRank: 1)
!55 = !DILocalVariable(name: "x", arg: 1, scope: !56, file: !11, line: 120, type: !24)
!56 = distinct !DISubprogram(name: "OrbitCam_SetTarget", scope: !11, file: !11, line: 120, type: !57, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !59, keyInstructions: true)
!57 = !DISubroutineType(types: !58)
!58 = !{null, !24, !24, !24}
!59 = !{!55, !60, !61}
!60 = !DILocalVariable(name: "y", arg: 2, scope: !56, file: !11, line: 120, type: !24)
!61 = !DILocalVariable(name: "z", arg: 3, scope: !56, file: !11, line: 120, type: !24)
!62 = !DILocation(line: 0, scope: !56, inlinedAt: !63)
!63 = distinct !DILocation(line: 29, column: 5, scope: !10)
!64 = !DILocation(line: 121, column: 5, scope: !56, inlinedAt: !63)
!65 = !DILocation(line: 121, column: 16, scope: !56, inlinedAt: !63)
!66 = !DILocation(line: 121, column: 25, scope: !56, inlinedAt: !63, atomGroup: 1, atomRank: 1)
!67 = !DILocation(line: 122, column: 5, scope: !56, inlinedAt: !63)
!68 = !DILocation(line: 122, column: 23, scope: !56, inlinedAt: !63)
!69 = !DILocation(line: 122, column: 25, scope: !56, inlinedAt: !63, atomGroup: 2, atomRank: 1)
!70 = !DILocation(line: 123, column: 5, scope: !56, inlinedAt: !63)
!71 = !DILocation(line: 123, column: 23, scope: !56, inlinedAt: !63)
!72 = !DILocation(line: 123, column: 25, scope: !56, inlinedAt: !63, atomGroup: 3, atomRank: 1)
!73 = !DILocation(line: 124, column: 5, scope: !56, inlinedAt: !63)
!74 = !DILocation(line: 124, column: 23, scope: !56, inlinedAt: !63)
!75 = !DILocation(line: 124, column: 25, scope: !56, inlinedAt: !63, atomGroup: 4, atomRank: 1)
!76 = !DILocalVariable(name: "pitch", arg: 1, scope: !77, file: !11, line: 128, type: !24)
!77 = distinct !DISubprogram(name: "OrbitCam_SetAngles", scope: !11, file: !11, line: 128, type: !57, scopeLine: 128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !78, keyInstructions: true)
!78 = !{!76, !79, !80}
!79 = !DILocalVariable(name: "yaw", arg: 2, scope: !77, file: !11, line: 128, type: !24)
!80 = !DILocalVariable(name: "roll", arg: 3, scope: !77, file: !11, line: 128, type: !24)
!81 = !DILocation(line: 0, scope: !77, inlinedAt: !82)
!82 = distinct !DILocation(line: 30, column: 5, scope: !10)
!83 = !DILocation(line: 129, column: 5, scope: !77, inlinedAt: !82)
!84 = !DILocation(line: 129, column: 16, scope: !77, inlinedAt: !82)
!85 = !DILocation(line: 129, column: 25, scope: !77, inlinedAt: !82, atomGroup: 1, atomRank: 1)
!86 = !DILocation(line: 130, column: 5, scope: !77, inlinedAt: !82)
!87 = !DILocation(line: 130, column: 23, scope: !77, inlinedAt: !82)
!88 = !DILocation(line: 130, column: 25, scope: !77, inlinedAt: !82, atomGroup: 2, atomRank: 1)
!89 = !DILocation(line: 131, column: 5, scope: !77, inlinedAt: !82)
!90 = !DILocation(line: 131, column: 23, scope: !77, inlinedAt: !82)
!91 = !DILocation(line: 131, column: 25, scope: !77, inlinedAt: !82, atomGroup: 3, atomRank: 1)
!92 = !DILocation(line: 132, column: 5, scope: !77, inlinedAt: !82)
!93 = !DILocation(line: 132, column: 23, scope: !77, inlinedAt: !82)
!94 = !DILocation(line: 132, column: 25, scope: !77, inlinedAt: !82, atomGroup: 4, atomRank: 1)
!95 = !DILocation(line: 31, column: 1, scope: !10, atomGroup: 1, atomRank: 1)
!96 = !DISubprogram(name: "memset", scope: !11, file: !11, line: 12, type: !97, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!97 = !DISubroutineType(types: !98)
!98 = !{!99, !99, !100, !102}
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !25, line: 17, baseType: !101)
!101 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !25, line: 18, baseType: !103)
!103 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!104 = !DISubprogram(name: "View_InitLayout", scope: !105, file: !105, line: 134, type: !106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!105 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/src")
!106 = !DISubroutineType(types: !107)
!107 = !{null, !108, !100}
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 64)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "View", file: !105, line: 92, baseType: !110)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "View", file: !105, line: 65, size: 4864, align: 128, elements: !111)
!111 = !{!112, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152}
!112 = !DIDerivedType(tag: DW_TAG_member, name: "world2view", scope: !110, file: !105, line: 66, baseType: !113, size: 512)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !114, line: 27, baseType: !115)
!114 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !114, line: 25, size: 512, elements: !116)
!116 = !{!117}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !115, file: !114, line: 26, baseType: !118, size: 512)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 512, elements: !119)
!119 = !{!120, !120}
!120 = !DISubrange(count: 4)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "world2view2", scope: !110, file: !105, line: 67, baseType: !113, size: 512, offset: 512)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "view2screen", scope: !110, file: !105, line: 68, baseType: !113, size: 512, offset: 1024)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "view2clip", scope: !110, file: !105, line: 69, baseType: !113, size: 512, offset: 1536)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !110, file: !105, line: 70, baseType: !113, size: 512, offset: 2048)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !110, file: !105, line: 71, baseType: !113, size: 512, offset: 2560)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "world2clip", scope: !110, file: !105, line: 72, baseType: !113, size: 512, offset: 3072)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C0", scope: !110, file: !105, line: 73, baseType: !113, size: 512, offset: 3584)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX0", scope: !110, file: !105, line: 74, baseType: !100, size: 32, offset: 4096)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX1", scope: !110, file: !105, line: 75, baseType: !100, size: 32, offset: 4128)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY0", scope: !110, file: !105, line: 76, baseType: !100, size: 32, offset: 4160)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY1", scope: !110, file: !105, line: 77, baseType: !100, size: 32, offset: 4192)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "screenSize", scope: !110, file: !105, line: 78, baseType: !133, size: 128, offset: 4224)
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !114, line: 13, baseType: !134)
!134 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !114, line: 8, size: 128, elements: !135)
!135 = !{!136, !137, !138, !139}
!136 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !134, file: !114, line: 9, baseType: !26, size: 32)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !134, file: !114, line: 10, baseType: !26, size: 32, offset: 32)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !134, file: !114, line: 11, baseType: !26, size: 32, offset: 64)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !134, file: !114, line: 12, baseType: !26, size: 32, offset: 96)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !110, file: !105, line: 79, baseType: !133, size: 128, offset: 4352)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "aspect", scope: !110, file: !105, line: 80, baseType: !24, size: 32, offset: 4480)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "screenDist", scope: !110, file: !105, line: 81, baseType: !24, size: 32, offset: 4512)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "aspectX", scope: !110, file: !105, line: 82, baseType: !24, size: 32, offset: 4544)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "aspectY", scope: !110, file: !105, line: 83, baseType: !24, size: 32, offset: 4576)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "centerX", scope: !110, file: !105, line: 84, baseType: !24, size: 32, offset: 4608)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "centerY", scope: !110, file: !105, line: 85, baseType: !24, size: 32, offset: 4640)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "zMin", scope: !110, file: !105, line: 86, baseType: !24, size: 32, offset: 4672)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "zMax", scope: !110, file: !105, line: 87, baseType: !24, size: 32, offset: 4704)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "nearZ", scope: !110, file: !105, line: 88, baseType: !24, size: 32, offset: 4736)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "farZ", scope: !110, file: !105, line: 89, baseType: !24, size: 32, offset: 4768)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk258", scope: !110, file: !105, line: 90, baseType: !24, size: 32, offset: 4800)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk25C", scope: !110, file: !105, line: 91, baseType: !24, size: 32, offset: 4832)
!153 = !DILocation(line: 0, scope: !21)
!154 = !DILocation(line: 137, column: 5, scope: !21)
!155 = !DILocation(line: 137, column: 16, scope: !21)
!156 = !DILocation(line: 137, column: 21, scope: !21, atomGroup: 1, atomRank: 1)
!157 = !DILocation(line: 138, column: 1, scope: !21, atomGroup: 2, atomRank: 1)
!158 = !DILocation(line: 0, scope: !34)
!159 = !DILocation(line: 142, column: 5, scope: !34)
!160 = !DILocation(line: 142, column: 16, scope: !34)
!161 = !DILocation(line: 142, column: 24, scope: !34, atomGroup: 1, atomRank: 1)
!162 = !DILocation(line: 143, column: 5, scope: !34)
!163 = !DILocation(line: 143, column: 16, scope: !34)
!164 = !DILocation(line: 143, column: 24, scope: !34, atomGroup: 2, atomRank: 1)
!165 = !DILocation(line: 144, column: 1, scope: !34, atomGroup: 3, atomRank: 1)
!166 = !DILocation(line: 0, scope: !48)
!167 = !DILocation(line: 148, column: 5, scope: !48)
!168 = !DILocation(line: 148, column: 16, scope: !48)
!169 = !DILocation(line: 148, column: 27, scope: !48, atomGroup: 1, atomRank: 1)
!170 = !DILocation(line: 149, column: 1, scope: !48, atomGroup: 2, atomRank: 1)
!171 = !DILocation(line: 0, scope: !56)
!172 = !DILocation(line: 121, column: 5, scope: !56)
!173 = !DILocation(line: 121, column: 16, scope: !56)
!174 = !DILocation(line: 121, column: 25, scope: !56, atomGroup: 1, atomRank: 1)
!175 = !DILocation(line: 122, column: 5, scope: !56)
!176 = !DILocation(line: 122, column: 23, scope: !56)
!177 = !DILocation(line: 122, column: 25, scope: !56, atomGroup: 2, atomRank: 1)
!178 = !DILocation(line: 123, column: 5, scope: !56)
!179 = !DILocation(line: 123, column: 23, scope: !56)
!180 = !DILocation(line: 123, column: 25, scope: !56, atomGroup: 3, atomRank: 1)
!181 = !DILocation(line: 124, column: 5, scope: !56)
!182 = !DILocation(line: 124, column: 23, scope: !56)
!183 = !DILocation(line: 124, column: 25, scope: !56, atomGroup: 4, atomRank: 1)
!184 = !DILocation(line: 125, column: 1, scope: !56, atomGroup: 5, atomRank: 1)
!185 = !DILocation(line: 0, scope: !77)
!186 = !DILocation(line: 129, column: 5, scope: !77)
!187 = !DILocation(line: 129, column: 16, scope: !77)
!188 = !DILocation(line: 129, column: 25, scope: !77, atomGroup: 1, atomRank: 1)
!189 = !DILocation(line: 130, column: 5, scope: !77)
!190 = !DILocation(line: 130, column: 23, scope: !77)
!191 = !DILocation(line: 130, column: 25, scope: !77, atomGroup: 2, atomRank: 1)
!192 = !DILocation(line: 131, column: 5, scope: !77)
!193 = !DILocation(line: 131, column: 23, scope: !77)
!194 = !DILocation(line: 131, column: 25, scope: !77, atomGroup: 3, atomRank: 1)
!195 = !DILocation(line: 132, column: 5, scope: !77)
!196 = !DILocation(line: 132, column: 23, scope: !77)
!197 = !DILocation(line: 132, column: 25, scope: !77, atomGroup: 4, atomRank: 1)
!198 = !DILocation(line: 133, column: 1, scope: !77, atomGroup: 5, atomRank: 1)
!199 = distinct !DISubprogram(name: "OrbitCam_Init", scope: !11, file: !11, line: 34, type: !12, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!200 = !DILocation(line: 35, column: 17, scope: !199, atomGroup: 1, atomRank: 3)
!201 = !DILocation(line: 35, column: 17, scope: !199, atomGroup: 1, atomRank: 2)
!202 = !DILocation(line: 35, column: 15, scope: !199, atomGroup: 1, atomRank: 1)
!203 = !DILocation(line: 24, column: 5, scope: !10, inlinedAt: !204)
!204 = distinct !DILocation(line: 36, column: 5, scope: !199)
!205 = !DILocation(line: 25, column: 22, scope: !10, inlinedAt: !204)
!206 = !DILocation(line: 25, column: 33, scope: !10, inlinedAt: !204)
!207 = !DILocation(line: 25, column: 21, scope: !10, inlinedAt: !204)
!208 = !DILocation(line: 25, column: 5, scope: !10, inlinedAt: !204)
!209 = !DILocation(line: 0, scope: !21, inlinedAt: !210)
!210 = distinct !DILocation(line: 26, column: 5, scope: !10, inlinedAt: !204)
!211 = !DILocation(line: 137, column: 5, scope: !21, inlinedAt: !210)
!212 = !DILocation(line: 137, column: 16, scope: !21, inlinedAt: !210)
!213 = !DILocation(line: 137, column: 21, scope: !21, inlinedAt: !210, atomGroup: 1, atomRank: 1)
!214 = !DILocation(line: 0, scope: !34, inlinedAt: !215)
!215 = distinct !DILocation(line: 27, column: 5, scope: !10, inlinedAt: !204)
!216 = !DILocation(line: 142, column: 5, scope: !34, inlinedAt: !215)
!217 = !DILocation(line: 142, column: 16, scope: !34, inlinedAt: !215)
!218 = !DILocation(line: 142, column: 24, scope: !34, inlinedAt: !215, atomGroup: 1, atomRank: 1)
!219 = !DILocation(line: 143, column: 5, scope: !34, inlinedAt: !215)
!220 = !DILocation(line: 143, column: 16, scope: !34, inlinedAt: !215)
!221 = !DILocation(line: 143, column: 24, scope: !34, inlinedAt: !215, atomGroup: 2, atomRank: 1)
!222 = !DILocation(line: 0, scope: !48, inlinedAt: !223)
!223 = distinct !DILocation(line: 28, column: 5, scope: !10, inlinedAt: !204)
!224 = !DILocation(line: 148, column: 5, scope: !48, inlinedAt: !223)
!225 = !DILocation(line: 148, column: 16, scope: !48, inlinedAt: !223)
!226 = !DILocation(line: 148, column: 27, scope: !48, inlinedAt: !223, atomGroup: 1, atomRank: 1)
!227 = !DILocation(line: 0, scope: !56, inlinedAt: !228)
!228 = distinct !DILocation(line: 29, column: 5, scope: !10, inlinedAt: !204)
!229 = !DILocation(line: 121, column: 5, scope: !56, inlinedAt: !228)
!230 = !DILocation(line: 121, column: 16, scope: !56, inlinedAt: !228)
!231 = !DILocation(line: 121, column: 25, scope: !56, inlinedAt: !228, atomGroup: 1, atomRank: 1)
!232 = !DILocation(line: 122, column: 5, scope: !56, inlinedAt: !228)
!233 = !DILocation(line: 122, column: 23, scope: !56, inlinedAt: !228)
!234 = !DILocation(line: 122, column: 25, scope: !56, inlinedAt: !228, atomGroup: 2, atomRank: 1)
!235 = !DILocation(line: 123, column: 5, scope: !56, inlinedAt: !228)
!236 = !DILocation(line: 123, column: 23, scope: !56, inlinedAt: !228)
!237 = !DILocation(line: 123, column: 25, scope: !56, inlinedAt: !228, atomGroup: 3, atomRank: 1)
!238 = !DILocation(line: 124, column: 5, scope: !56, inlinedAt: !228)
!239 = !DILocation(line: 124, column: 23, scope: !56, inlinedAt: !228)
!240 = !DILocation(line: 124, column: 25, scope: !56, inlinedAt: !228, atomGroup: 4, atomRank: 1)
!241 = !DILocation(line: 0, scope: !77, inlinedAt: !242)
!242 = distinct !DILocation(line: 30, column: 5, scope: !10, inlinedAt: !204)
!243 = !DILocation(line: 129, column: 5, scope: !77, inlinedAt: !242)
!244 = !DILocation(line: 129, column: 16, scope: !77, inlinedAt: !242)
!245 = !DILocation(line: 129, column: 25, scope: !77, inlinedAt: !242, atomGroup: 1, atomRank: 1)
!246 = !DILocation(line: 130, column: 5, scope: !77, inlinedAt: !242)
!247 = !DILocation(line: 130, column: 23, scope: !77, inlinedAt: !242)
!248 = !DILocation(line: 130, column: 25, scope: !77, inlinedAt: !242, atomGroup: 2, atomRank: 1)
!249 = !DILocation(line: 131, column: 5, scope: !77, inlinedAt: !242)
!250 = !DILocation(line: 131, column: 23, scope: !77, inlinedAt: !242)
!251 = !DILocation(line: 131, column: 25, scope: !77, inlinedAt: !242, atomGroup: 3, atomRank: 1)
!252 = !DILocation(line: 132, column: 5, scope: !77, inlinedAt: !242)
!253 = !DILocation(line: 132, column: 23, scope: !77, inlinedAt: !242)
!254 = !DILocation(line: 132, column: 25, scope: !77, inlinedAt: !242, atomGroup: 4, atomRank: 1)
!255 = !DILocation(line: 37, column: 1, scope: !199, atomGroup: 2, atomRank: 1)
!256 = !DISubprogram(name: "Heap_Alloc", scope: !257, file: !257, line: 23, type: !258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!257 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!258 = !DISubroutineType(types: !259)
!259 = !{!99, !100, !102, !100, !100}
!260 = distinct !DISubprogram(name: "OrbitCam_Term", scope: !11, file: !11, line: 40, type: !12, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!261 = !DILocation(line: 41, column: 15, scope: !260)
!262 = !DILocation(line: 41, column: 5, scope: !260)
!263 = !DILocation(line: 42, column: 15, scope: !260, atomGroup: 1, atomRank: 1)
!264 = !DILocation(line: 43, column: 1, scope: !260, atomGroup: 2, atomRank: 1)
!265 = !DISubprogram(name: "Heap_Free", scope: !257, file: !257, line: 24, type: !266, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!266 = !DISubroutineType(types: !267)
!267 = !{null, !99}
!268 = distinct !DISubprogram(name: "OrbitCam_Update", scope: !11, file: !11, line: 46, type: !269, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !271, keyInstructions: true)
!269 = !DISubroutineType(types: !270)
!270 = !{null, !100}
!271 = !{!272, !273, !274, !275, !276, !339, !341, !343, !344, !345, !346, !347}
!272 = !DILocalVariable(name: "usePad", arg: 1, scope: !268, file: !11, line: 46, type: !100)
!273 = !DILocalVariable(name: "eye", scope: !268, file: !11, line: 47, type: !133)
!274 = !DILocalVariable(name: "unused", scope: !268, file: !11, line: 48, type: !113)
!275 = !DILocalVariable(name: "unused2", scope: !268, file: !11, line: 49, type: !133)
!276 = !DILocalVariable(name: "p", scope: !268, file: !11, line: 50, type: !277)
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !278, size: 32)
!278 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !279, line: 129, baseType: !280)
!279 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!280 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !279, line: 93, size: 3584, align: 128, elements: !281)
!281 = !{!282, !288, !289, !290, !291, !294, !295, !299, !300, !303, !307, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335}
!282 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !280, file: !279, line: 94, baseType: !283, size: 2048)
!283 = !DICompositeType(tag: DW_TAG_array_type, baseType: !284, size: 2048, elements: !286)
!284 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !25, line: 14, baseType: !285)
!285 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!286 = !{!287}
!287 = !DISubrange(count: 256)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !280, file: !279, line: 95, baseType: !100, size: 32, offset: 2048)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !280, file: !279, line: 96, baseType: !100, size: 32, offset: 2080)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !280, file: !279, line: 97, baseType: !100, size: 32, offset: 2112)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !280, file: !279, line: 98, baseType: !292, size: 32, offset: 2144)
!292 = !DICompositeType(tag: DW_TAG_array_type, baseType: !284, size: 32, elements: !293)
!293 = !{!120}
!294 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !280, file: !279, line: 99, baseType: !100, size: 32, offset: 2176)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !280, file: !279, line: 100, baseType: !296, size: 144, offset: 2208)
!296 = !DICompositeType(tag: DW_TAG_array_type, baseType: !284, size: 144, elements: !297)
!297 = !{!298}
!298 = !DISubrange(count: 18)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !280, file: !279, line: 101, baseType: !100, size: 32, offset: 2368)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !280, file: !279, line: 102, baseType: !301, size: 16, offset: 2400)
!301 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !25, line: 16, baseType: !302)
!302 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !280, file: !279, line: 103, baseType: !304, size: 16, offset: 2416)
!304 = !DICompositeType(tag: DW_TAG_array_type, baseType: !284, size: 16, elements: !305)
!305 = !{!306}
!306 = !DISubrange(count: 2)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !280, file: !279, line: 104, baseType: !308, size: 64, offset: 2432)
!308 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 64, elements: !305)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !280, file: !279, line: 105, baseType: !308, size: 64, offset: 2496)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !280, file: !279, line: 106, baseType: !100, size: 32, offset: 2560)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !280, file: !279, line: 107, baseType: !100, size: 32, offset: 2592)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !280, file: !279, line: 108, baseType: !102, size: 32, offset: 2624)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !280, file: !279, line: 109, baseType: !102, size: 32, offset: 2656)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !280, file: !279, line: 110, baseType: !102, size: 32, offset: 2688)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !280, file: !279, line: 111, baseType: !102, size: 32, offset: 2720)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !280, file: !279, line: 112, baseType: !100, size: 32, offset: 2752)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !280, file: !279, line: 113, baseType: !102, size: 32, offset: 2784)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !280, file: !279, line: 114, baseType: !24, size: 32, offset: 2816)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !280, file: !279, line: 115, baseType: !100, size: 32, offset: 2848)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !280, file: !279, line: 116, baseType: !321, size: 192, offset: 2880)
!321 = !DICompositeType(tag: DW_TAG_array_type, baseType: !284, size: 192, elements: !322)
!322 = !{!323}
!323 = !DISubrange(count: 24)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !280, file: !279, line: 117, baseType: !100, size: 32, offset: 3072)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !280, file: !279, line: 118, baseType: !100, size: 32, offset: 3104)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !280, file: !279, line: 119, baseType: !102, size: 32, offset: 3136)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !280, file: !279, line: 120, baseType: !102, size: 32, offset: 3168)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !280, file: !279, line: 121, baseType: !102, size: 32, offset: 3200)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !280, file: !279, line: 122, baseType: !100, size: 32, offset: 3232)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !280, file: !279, line: 123, baseType: !102, size: 32, offset: 3264)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !280, file: !279, line: 124, baseType: !100, size: 32, offset: 3296)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !280, file: !279, line: 125, baseType: !100, size: 32, offset: 3328)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !280, file: !279, line: 126, baseType: !308, size: 64, offset: 3360)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !280, file: !279, line: 127, baseType: !308, size: 64, offset: 3424)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !280, file: !279, line: 128, baseType: !336, size: 96, offset: 3488)
!336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !284, size: 96, elements: !337)
!337 = !{!338}
!338 = !DISubrange(count: 12)
!339 = !DILocalVariable(name: "view", scope: !268, file: !11, line: 51, type: !340)
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 32)
!341 = !DILocalVariable(name: "m", scope: !268, file: !11, line: 52, type: !342)
!342 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 32)
!343 = !DILocalVariable(name: "max", scope: !268, file: !11, line: 53, type: !24)
!344 = !DILocalVariable(name: "cur", scope: !268, file: !11, line: 54, type: !24)
!345 = !DILocalVariable(name: "x", scope: !268, file: !11, line: 55, type: !24)
!346 = !DILocalVariable(name: "y", scope: !268, file: !11, line: 56, type: !24)
!347 = !DILocalVariable(name: "z", scope: !268, file: !11, line: 57, type: !24)
!348 = distinct !DIAssignID()
!349 = !DILocation(line: 0, scope: !268)
!350 = !DILocation(line: 47, column: 5, scope: !268)
!351 = !DILocation(line: 51, column: 35, scope: !268)
!352 = !DILocation(line: 59, column: 20, scope: !353)
!353 = distinct !DILexicalBlock(scope: !268, file: !11, line: 59, column: 9)
!354 = !DILocation(line: 59, column: 30, scope: !353, atomGroup: 6, atomRank: 2)
!355 = !DILocation(line: 62, column: 16, scope: !356, atomGroup: 8, atomRank: 2)
!356 = distinct !DILexicalBlock(scope: !268, file: !11, line: 62, column: 9)
!357 = !DILocation(line: 62, column: 16, scope: !356, atomGroup: 8, atomRank: 1)
!358 = !DILocation(line: 63, column: 13, scope: !359)
!359 = distinct !DILexicalBlock(scope: !360, file: !11, line: 63, column: 13)
!360 = distinct !DILexicalBlock(scope: !356, file: !11, line: 62, column: 22)
!361 = !DILocation(line: 63, column: 44, scope: !359, atomGroup: 9, atomRank: 1)
!362 = !DILocation(line: 66, column: 13, scope: !363)
!363 = distinct !DILexicalBlock(scope: !360, file: !11, line: 66, column: 13)
!364 = !DILocation(line: 66, column: 44, scope: !363, atomGroup: 12, atomRank: 1)
!365 = !DILocation(line: 69, column: 13, scope: !366)
!366 = distinct !DILexicalBlock(scope: !360, file: !11, line: 69, column: 13)
!367 = !DILocation(line: 69, column: 45, scope: !366, atomGroup: 15, atomRank: 1)
!368 = !DILocation(line: 73, column: 30, scope: !268)
!369 = !DILocation(line: 80, column: 30, scope: !268)
!370 = !DILocation(line: 73, column: 23, scope: !268)
!371 = !DILocation(line: 73, column: 25, scope: !268)
!372 = !DILocation(line: 73, column: 25, scope: !268, atomGroup: 18, atomRank: 2)
!373 = !DILocation(line: 73, column: 25, scope: !268, atomGroup: 18, atomRank: 1)
!374 = !DILocation(line: 74, column: 9, scope: !375)
!375 = distinct !DILexicalBlock(scope: !268, file: !11, line: 74, column: 9)
!376 = !DILocation(line: 74, column: 27, scope: !375)
!377 = !DILocation(line: 74, column: 29, scope: !375, atomGroup: 19, atomRank: 2)
!378 = !DILocation(line: 74, column: 29, scope: !375, atomGroup: 19, atomRank: 1)
!379 = !DILocation(line: 75, column: 29, scope: !380, atomGroup: 20, atomRank: 2)
!380 = distinct !DILexicalBlock(scope: !375, file: !11, line: 74, column: 49)
!381 = !DILocation(line: 75, column: 29, scope: !380, atomGroup: 20, atomRank: 1)
!382 = !DILocation(line: 77, column: 9, scope: !383)
!383 = distinct !DILexicalBlock(scope: !268, file: !11, line: 77, column: 9)
!384 = !DILocation(line: 77, column: 27, scope: !383)
!385 = !DILocation(line: 76, column: 5, scope: !380)
!386 = !DILocation(line: 77, column: 29, scope: !383, atomGroup: 21, atomRank: 2)
!387 = !DILocation(line: 77, column: 29, scope: !383, atomGroup: 21, atomRank: 1)
!388 = !DILocation(line: 78, column: 29, scope: !389, atomGroup: 22, atomRank: 2)
!389 = distinct !DILexicalBlock(scope: !383, file: !11, line: 77, column: 46)
!390 = !DILocation(line: 78, column: 29, scope: !389, atomGroup: 22, atomRank: 1)
!391 = !DILocation(line: 80, column: 5, scope: !268)
!392 = !DILocation(line: 79, column: 5, scope: !389)
!393 = !DILocation(line: 80, column: 16, scope: !268)
!394 = !DILocation(line: 80, column: 25, scope: !268)
!395 = !DILocation(line: 80, column: 25, scope: !268, atomGroup: 23, atomRank: 2)
!396 = !DILocation(line: 80, column: 25, scope: !268, atomGroup: 23, atomRank: 1)
!397 = !DILocation(line: 81, column: 9, scope: !398)
!398 = distinct !DILexicalBlock(scope: !268, file: !11, line: 81, column: 9)
!399 = !DILocation(line: 81, column: 20, scope: !398)
!400 = !DILocation(line: 81, column: 31, scope: !398, atomGroup: 24, atomRank: 2)
!401 = !DILocation(line: 0, scope: !398)
!402 = !DILocation(line: 81, column: 31, scope: !398, atomGroup: 24, atomRank: 1)
!403 = !DILocation(line: 82, column: 33, scope: !404, atomGroup: 25, atomRank: 1)
!404 = distinct !DILexicalBlock(scope: !405, file: !11, line: 82, column: 13)
!405 = distinct !DILexicalBlock(scope: !398, file: !11, line: 81, column: 37)
!406 = !DILocation(line: 83, column: 33, scope: !407, atomGroup: 26, atomRank: 1)
!407 = distinct !DILexicalBlock(scope: !404, file: !11, line: 82, column: 59)
!408 = !DILocation(line: 86, column: 15, scope: !405)
!409 = !DILocation(line: 84, column: 9, scope: !407)
!410 = !DILocation(line: 88, column: 33, scope: !411, atomGroup: 29, atomRank: 1)
!411 = distinct !DILexicalBlock(scope: !412, file: !11, line: 88, column: 13)
!412 = distinct !DILexicalBlock(scope: !398, file: !11, line: 87, column: 12)
!413 = !DILocation(line: 89, column: 33, scope: !414, atomGroup: 30, atomRank: 1)
!414 = distinct !DILexicalBlock(scope: !411, file: !11, line: 88, column: 59)
!415 = !DILocation(line: 91, column: 15, scope: !412)
!416 = !DILocation(line: 92, column: 26, scope: !412, atomGroup: 32, atomRank: 2)
!417 = !DILocation(line: 90, column: 9, scope: !414)
!418 = !DILocation(line: 95, column: 13, scope: !419, atomGroup: 34, atomRank: 2)
!419 = distinct !DILexicalBlock(scope: !268, file: !11, line: 95, column: 9)
!420 = !DILocation(line: 95, column: 13, scope: !419, atomGroup: 34, atomRank: 1)
!421 = !DILocation(line: 96, column: 29, scope: !422, atomGroup: 35, atomRank: 1)
!422 = distinct !DILexicalBlock(scope: !419, file: !11, line: 95, column: 20)
!423 = !DILocation(line: 98, column: 5, scope: !268)
!424 = !DILocation(line: 97, column: 5, scope: !422)
!425 = !DILocation(line: 98, column: 16, scope: !268)
!426 = !DILocation(line: 98, column: 21, scope: !268)
!427 = !DILocation(line: 98, column: 21, scope: !268, atomGroup: 36, atomRank: 2)
!428 = !DILocation(line: 98, column: 21, scope: !268, atomGroup: 36, atomRank: 1)
!429 = !DILocation(line: 99, column: 9, scope: !430)
!430 = distinct !DILexicalBlock(scope: !268, file: !11, line: 99, column: 9)
!431 = !DILocation(line: 99, column: 20, scope: !430)
!432 = !DILocation(line: 99, column: 38, scope: !430)
!433 = !DILocation(line: 99, column: 25, scope: !430, atomGroup: 37, atomRank: 2)
!434 = !DILocation(line: 99, column: 25, scope: !430, atomGroup: 37, atomRank: 1)
!435 = !DILocation(line: 100, column: 25, scope: !436, atomGroup: 38, atomRank: 1)
!436 = distinct !DILexicalBlock(scope: !430, file: !11, line: 99, column: 47)
!437 = !DILocation(line: 102, column: 9, scope: !438)
!438 = distinct !DILexicalBlock(scope: !268, file: !11, line: 102, column: 9)
!439 = !DILocation(line: 102, column: 20, scope: !438)
!440 = !DILocation(line: 101, column: 5, scope: !436)
!441 = !DILocation(line: 102, column: 38, scope: !438)
!442 = !DILocation(line: 102, column: 25, scope: !438, atomGroup: 39, atomRank: 2)
!443 = !DILocation(line: 102, column: 25, scope: !438, atomGroup: 39, atomRank: 1)
!444 = !DILocation(line: 103, column: 25, scope: !445, atomGroup: 40, atomRank: 1)
!445 = distinct !DILexicalBlock(scope: !438, file: !11, line: 102, column: 47)
!446 = !DILocation(line: 105, column: 23, scope: !268)
!447 = !DILocation(line: 104, column: 5, scope: !445)
!448 = !DILocation(line: 51, column: 46, scope: !268, atomGroup: 2, atomRank: 2)
!449 = !DILocation(line: 94, column: 16, scope: !268, atomGroup: 33, atomRank: 2)
!450 = !DILocation(line: 105, column: 34, scope: !268)
!451 = !DILocation(line: 105, column: 41, scope: !268)
!452 = !DILocation(line: 105, column: 13, scope: !268)
!453 = !DILocation(line: 105, column: 56, scope: !268)
!454 = !DILocation(line: 105, column: 74, scope: !268)
!455 = !DILocation(line: 105, column: 46, scope: !268)
!456 = !DILocation(line: 105, column: 44, scope: !268, atomGroup: 41, atomRank: 2)
!457 = !DILocation(line: 105, column: 11, scope: !268, atomGroup: 41, atomRank: 1)
!458 = distinct !DIAssignID()
!459 = !DILocation(line: 106, column: 24, scope: !268)
!460 = !DILocation(line: 106, column: 35, scope: !268)
!461 = !DILocation(line: 106, column: 42, scope: !268)
!462 = !DILocation(line: 106, column: 14, scope: !268)
!463 = !DILocation(line: 106, column: 13, scope: !268, atomGroup: 42, atomRank: 2)
!464 = !DILocation(line: 106, column: 9, scope: !268)
!465 = !DILocation(line: 106, column: 11, scope: !268, atomGroup: 42, atomRank: 1)
!466 = distinct !DIAssignID()
!467 = !DILocation(line: 107, column: 23, scope: !268)
!468 = !DILocation(line: 107, column: 34, scope: !268)
!469 = !DILocation(line: 107, column: 41, scope: !268)
!470 = !DILocation(line: 107, column: 13, scope: !268)
!471 = !DILocation(line: 107, column: 56, scope: !268)
!472 = !DILocation(line: 107, column: 74, scope: !268)
!473 = !DILocation(line: 107, column: 46, scope: !268)
!474 = !DILocation(line: 107, column: 44, scope: !268, atomGroup: 43, atomRank: 2)
!475 = !DILocation(line: 107, column: 9, scope: !268)
!476 = !DILocation(line: 107, column: 11, scope: !268, atomGroup: 43, atomRank: 1)
!477 = distinct !DIAssignID()
!478 = !DILocation(line: 108, column: 9, scope: !268)
!479 = !DILocation(line: 108, column: 11, scope: !268, atomGroup: 44, atomRank: 1)
!480 = distinct !DIAssignID()
!481 = !DILocation(line: 109, column: 28, scope: !268)
!482 = !DILocation(line: 109, column: 39, scope: !268)
!483 = !DILocation(line: 109, column: 5, scope: !268)
!484 = !DILocation(line: 110, column: 21, scope: !268)
!485 = !DILocation(line: 110, column: 32, scope: !268)
!486 = !DILocation(line: 110, column: 20, scope: !268)
!487 = !DILocation(line: 110, column: 5, scope: !268)
!488 = !DILocation(line: 111, column: 23, scope: !268)
!489 = !DILocation(line: 111, column: 42, scope: !268)
!490 = !DILocation(line: 111, column: 52, scope: !268)
!491 = !DILocation(line: 111, column: 63, scope: !268)
!492 = !DILocation(line: 111, column: 51, scope: !268)
!493 = !DILocation(line: 111, column: 5, scope: !268)
!494 = !DILocation(line: 114, column: 5, scope: !268)
!495 = !DILocation(line: 115, column: 5, scope: !268)
!496 = !DILocation(line: 116, column: 16, scope: !268)
!497 = !DILocation(line: 116, column: 15, scope: !268)
!498 = !DILocation(line: 116, column: 5, scope: !268)
!499 = !DILocation(line: 117, column: 1, scope: !268)
!500 = !DILocation(line: 117, column: 1, scope: !268, atomGroup: 45, atomRank: 1)
!501 = !DISubprogram(name: "Port_cosf", scope: !11, file: !11, line: 14, type: !502, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!502 = !DISubroutineType(types: !503)
!503 = !{!26, !24}
!504 = !DISubprogram(name: "Port_sinf", scope: !11, file: !11, line: 13, type: !502, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!505 = !DISubprogram(name: "Vec4_Scale", scope: !11, file: !11, line: 18, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!506 = !DISubroutineType(types: !507)
!507 = !{null, !508, !508, !24}
!508 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 64)
!509 = !DISubprogram(name: "Vec4_Sub", scope: !11, file: !11, line: 17, type: !510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!510 = !DISubroutineType(types: !511)
!511 = !{null, !508, !508, !508}
!512 = !DISubprogram(name: "View_SetTransform", scope: !105, file: !105, line: 131, type: !513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!513 = !DISubroutineType(types: !514)
!514 = !{null, !515, !515, !508, !508}
!515 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!516 = !DISubprogram(name: "View_UpdateMatrices", scope: !105, file: !105, line: 130, type: !517, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!517 = !DISubroutineType(types: !518)
!518 = !{null, !108, !508}
!519 = !DISubprogram(name: "View_Apply", scope: !105, file: !105, line: 132, type: !106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!520 = !DISubprogram(name: "Vec4_Copy", scope: !11, file: !11, line: 16, type: !521, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!521 = !DISubroutineType(types: !522)
!522 = !{null, !508, !508}
!523 = distinct !DISubprogram(name: "OrbitCam_GetTarget", scope: !11, file: !11, line: 152, type: !524, scopeLine: 152, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !526, keyInstructions: true)
!524 = !DISubroutineType(types: !525)
!525 = !{null, !508}
!526 = !{!527}
!527 = !DILocalVariable(name: "out", arg: 1, scope: !523, file: !11, line: 152, type: !508)
!528 = !DILocation(line: 0, scope: !523)
!529 = !DILocation(line: 153, column: 21, scope: !523)
!530 = !DILocation(line: 153, column: 32, scope: !523)
!531 = !DILocation(line: 153, column: 20, scope: !523)
!532 = !DILocation(line: 153, column: 5, scope: !523)
!533 = !DILocation(line: 154, column: 1, scope: !523, atomGroup: 1, atomRank: 1)
!534 = distinct !DISubprogram(name: "OrbitCam_GetAngles", scope: !11, file: !11, line: 157, type: !524, scopeLine: 157, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !535, keyInstructions: true)
!535 = !{!536}
!536 = !DILocalVariable(name: "out", arg: 1, scope: !534, file: !11, line: 157, type: !508)
!537 = !DILocation(line: 0, scope: !534)
!538 = !DILocation(line: 158, column: 21, scope: !534)
!539 = !DILocation(line: 158, column: 32, scope: !534)
!540 = !DILocation(line: 158, column: 20, scope: !534)
!541 = !DILocation(line: 158, column: 5, scope: !534)
!542 = !DILocation(line: 159, column: 1, scope: !534, atomGroup: 1, atomRank: 1)
!543 = distinct !DISubprogram(name: "OrbitCam_GetDist", scope: !11, file: !11, line: 162, type: !544, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!544 = !DISubroutineType(types: !545)
!545 = !{!24}
!546 = !DILocation(line: 163, column: 12, scope: !543)
!547 = !DILocation(line: 163, column: 23, scope: !543)
!548 = !DILocation(line: 163, column: 23, scope: !543, atomGroup: 1, atomRank: 2)
!549 = !DILocation(line: 163, column: 5, scope: !543, atomGroup: 1, atomRank: 1)
!550 = distinct !DISubprogram(name: "OrbitCam_GetDistRange", scope: !11, file: !11, line: 167, type: !551, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !554, keyInstructions: true)
!551 = !DISubroutineType(types: !552)
!552 = !{null, !553, !553}
!553 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!554 = !{!555, !556}
!555 = !DILocalVariable(name: "min", arg: 1, scope: !550, file: !11, line: 167, type: !553)
!556 = !DILocalVariable(name: "max", arg: 2, scope: !550, file: !11, line: 167, type: !553)
!557 = !DILocation(line: 0, scope: !550)
!558 = !DILocation(line: 168, column: 12, scope: !550)
!559 = !DILocation(line: 168, column: 23, scope: !550)
!560 = !DILocation(line: 168, column: 23, scope: !550, atomGroup: 1, atomRank: 2)
!561 = !DILocation(line: 168, column: 10, scope: !550, atomGroup: 1, atomRank: 1)
!562 = !DILocation(line: 169, column: 12, scope: !550)
!563 = !DILocation(line: 169, column: 23, scope: !550)
!564 = !DILocation(line: 169, column: 23, scope: !550, atomGroup: 2, atomRank: 2)
!565 = !DILocation(line: 169, column: 10, scope: !550, atomGroup: 2, atomRank: 1)
!566 = !DILocation(line: 170, column: 1, scope: !550, atomGroup: 3, atomRank: 1)
!567 = distinct !DISubprogram(name: "OrbitCam_GetPitchLimit", scope: !11, file: !11, line: 173, type: !544, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!568 = !DILocation(line: 174, column: 12, scope: !567)
!569 = !DILocation(line: 174, column: 23, scope: !567)
!570 = !DILocation(line: 174, column: 23, scope: !567, atomGroup: 1, atomRank: 2)
!571 = !DILocation(line: 174, column: 5, scope: !567, atomGroup: 1, atomRank: 1)
!572 = distinct !DISubprogram(name: "OrbitCam_ClearAngles", scope: !11, file: !11, line: 178, type: !12, scopeLine: 178, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!573 = !DILocation(line: 179, column: 5, scope: !572)
!574 = !DILocation(line: 179, column: 16, scope: !572)
!575 = !DILocation(line: 179, column: 25, scope: !572, atomGroup: 1, atomRank: 1)
!576 = !DILocation(line: 180, column: 5, scope: !572)
!577 = !DILocation(line: 180, column: 23, scope: !572)
!578 = !DILocation(line: 180, column: 25, scope: !572, atomGroup: 2, atomRank: 1)
!579 = !DILocation(line: 181, column: 1, scope: !572, atomGroup: 3, atomRank: 1)
!580 = distinct !DISubprogram(name: "OrbitCam_SetPadLocked", scope: !11, file: !11, line: 184, type: !269, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !581, keyInstructions: true)
!581 = !{!582}
!582 = !DILocalVariable(name: "locked", arg: 1, scope: !580, file: !11, line: 184, type: !100)
!583 = !DILocation(line: 0, scope: !580)
!584 = !DILocation(line: 185, column: 5, scope: !580)
!585 = !DILocation(line: 185, column: 16, scope: !580)
!586 = !DILocation(line: 185, column: 26, scope: !580, atomGroup: 1, atomRank: 1)
!587 = !DILocation(line: 186, column: 1, scope: !580, atomGroup: 2, atomRank: 1)
!588 = distinct !DISubprogram(name: "OrbitCam_SetFloorClamp", scope: !11, file: !11, line: 189, type: !269, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !589, keyInstructions: true)
!589 = !{!590}
!590 = !DILocalVariable(name: "clamp", arg: 1, scope: !588, file: !11, line: 189, type: !100)
!591 = !DILocation(line: 0, scope: !588)
!592 = !DILocation(line: 190, column: 5, scope: !588)
!593 = !DILocation(line: 190, column: 16, scope: !588)
!594 = !DILocation(line: 190, column: 27, scope: !588, atomGroup: 1, atomRank: 1)
!595 = !DILocation(line: 191, column: 1, scope: !588, atomGroup: 2, atomRank: 1)

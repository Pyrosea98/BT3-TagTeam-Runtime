; ModuleID = '/src/src/sys/math3d.c'
source_filename = "/src/src/sys/math3d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.Quat = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Vec3_Hermite(ptr noundef writeonly captures(none) initializes((0, 12)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, float noundef %5) local_unnamed_addr #0 !dbg !16 {
    #dbg_value(ptr %0, !31, !DIExpression(), !41)
    #dbg_value(ptr %1, !32, !DIExpression(), !41)
    #dbg_value(ptr %2, !33, !DIExpression(), !41)
    #dbg_value(ptr %3, !34, !DIExpression(), !41)
    #dbg_value(ptr %4, !35, !DIExpression(), !41)
    #dbg_value(float %5, !36, !DIExpression(), !41)
  %7 = fadd float %5, -1.000000e+00, !dbg !42
  %8 = fmul float %7, %7, !dbg !43
  %9 = fmul float %5, 2.000000e+00, !dbg !44
  %10 = fadd float %9, 1.000000e+00, !dbg !45
  %11 = fmul float %8, %10, !dbg !46
    #dbg_value(float %11, !37, !DIExpression(), !41)
  %12 = fmul float %5, %5, !dbg !47
  %13 = fsub float 3.000000e+00, %9, !dbg !48
  %14 = fmul float %12, %13, !dbg !49
    #dbg_value(float %14, !38, !DIExpression(), !41)
  %15 = fsub float 1.000000e+00, %5, !dbg !50
  %16 = fmul float %15, %15, !dbg !51
  %17 = fmul float %5, %16, !dbg !52
    #dbg_value(float %17, !39, !DIExpression(), !41)
  %18 = fmul float %5, %7, !dbg !53
  %19 = fmul float %5, %18, !dbg !54
    #dbg_value(float %19, !40, !DIExpression(), !41)
  %20 = load float, ptr %1, align 4, !dbg !55
  %21 = fmul float %11, %20, !dbg !56
  %22 = load float, ptr %2, align 4, !dbg !57
  %23 = fmul float %14, %22, !dbg !58
  %24 = fadd float %21, %23, !dbg !59
  %25 = load float, ptr %3, align 4, !dbg !60
  %26 = fmul float %17, %25, !dbg !61
  %27 = fadd float %24, %26, !dbg !62
  %28 = load float, ptr %4, align 4, !dbg !63
  %29 = fmul float %19, %28, !dbg !64
  %30 = fadd float %27, %29, !dbg !65
  store float %30, ptr %0, align 4, !dbg !66
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !67
  %32 = load float, ptr %31, align 4, !dbg !67
  %33 = fmul float %11, %32, !dbg !68
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !69
  %35 = load float, ptr %34, align 4, !dbg !69
  %36 = fmul float %14, %35, !dbg !70
  %37 = fadd float %33, %36, !dbg !71
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !72
  %39 = load float, ptr %38, align 4, !dbg !72
  %40 = fmul float %17, %39, !dbg !73
  %41 = fadd float %37, %40, !dbg !74
  %42 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !75
  %43 = load float, ptr %42, align 4, !dbg !75
  %44 = fmul float %19, %43, !dbg !76
  %45 = fadd float %41, %44, !dbg !77
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !78
  store float %45, ptr %46, align 4, !dbg !79
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !80
  %48 = load float, ptr %47, align 4, !dbg !80
  %49 = fmul float %11, %48, !dbg !81
  %50 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !82
  %51 = load float, ptr %50, align 4, !dbg !82
  %52 = fmul float %14, %51, !dbg !83
  %53 = fadd float %49, %52, !dbg !84
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !85
  %55 = load float, ptr %54, align 4, !dbg !85
  %56 = fmul float %17, %55, !dbg !86
  %57 = fadd float %53, %56, !dbg !87
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !88
  %59 = load float, ptr %58, align 4, !dbg !88
  %60 = fmul float %19, %59, !dbg !89
  %61 = fadd float %57, %60, !dbg !90
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !91
  store float %61, ptr %62, align 4, !dbg !92
  ret void, !dbg !93
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @Quat_SetIdentity(ptr noundef writeonly captures(none) initializes((0, 16)) %0) local_unnamed_addr #2 !dbg !94 {
    #dbg_value(ptr %0, !106, !DIExpression(), !107)
  store float 0.000000e+00, ptr %0, align 4, !dbg !108
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !109
  store float 0.000000e+00, ptr %2, align 4, !dbg !110
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !111
  store float 0.000000e+00, ptr %3, align 4, !dbg !112
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !113
  store float 1.000000e+00, ptr %4, align 4, !dbg !114
  ret void, !dbg !115
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_FromAxisAngle(ptr noundef writeonly captures(none) initializes((0, 16)) %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #3 !dbg !116 {
    #dbg_value(ptr %0, !120, !DIExpression(), !131)
    #dbg_value(float %1, !121, !DIExpression(), !131)
    #dbg_value(float %2, !122, !DIExpression(), !131)
    #dbg_value(float %3, !123, !DIExpression(), !131)
    #dbg_value(float %4, !124, !DIExpression(), !131)
  %6 = fmul float %1, %1, !dbg !132
  %7 = fmul float %2, %2, !dbg !133
  %8 = fadd float %6, %7, !dbg !134
  %9 = fmul float %3, %3, !dbg !135
  %10 = fadd float %8, %9, !dbg !136
  %11 = tail call float @Port_sqrtf(float noundef %10) #7, !dbg !137
    #dbg_value(float %11, !125, !DIExpression(), !131)
  %12 = fcmp ogt float %11, 0x3EB0C6F7A0000000, !dbg !138
  br i1 %12, label %13, label %26, !dbg !139

13:                                               ; preds = %5
  %14 = fmul float %4, 5.000000e-01, !dbg !140
    #dbg_value(float %14, !126, !DIExpression(), !141)
  %15 = tail call float @Port_sinf(float noundef %14) #7, !dbg !142
    #dbg_value(float %15, !129, !DIExpression(), !141)
  %16 = fdiv float 1.000000e+00, %11, !dbg !143
    #dbg_value(float %16, !130, !DIExpression(), !141)
  %17 = fmul float %1, %16, !dbg !144
  %18 = fmul float %17, %15, !dbg !145
  store float %18, ptr %0, align 4, !dbg !146
  %19 = fmul float %2, %16, !dbg !147
  %20 = fmul float %19, %15, !dbg !148
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !149
  store float %20, ptr %21, align 4, !dbg !150
  %22 = fmul float %3, %16, !dbg !151
  %23 = fmul float %22, %15, !dbg !152
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !153
  store float %23, ptr %24, align 4, !dbg !154
  %25 = tail call float @Port_cosf(float noundef %14) #7, !dbg !155
  br label %29, !dbg !156

26:                                               ; preds = %5
  store float 0.000000e+00, ptr %0, align 4, !dbg !157
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !159
  store float 0.000000e+00, ptr %27, align 4, !dbg !160
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !161
  store float 0.000000e+00, ptr %28, align 4, !dbg !162
  br label %29

29:                                               ; preds = %26, %13
  %30 = phi float [ %25, %13 ], [ 1.000000e+00, %26 ], !dbg !163
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !163
  store float %30, ptr %31, align 4, !dbg !163
  ret void, !dbg !164
}

; Function Attrs: noimplicitfloat
declare !dbg !165 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !168 dso_local float @Port_sinf(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !169 dso_local float @Port_cosf(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_FromVectors(ptr noundef captures(none) initializes((0, 16)) %0, ptr noundef %1, ptr noundef %2, float noundef %3) local_unnamed_addr #3 !dbg !170 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !183
    #dbg_assign(i1 poison, !178, !DIExpression(), !183, ptr %5, !DIExpression(), !184)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !185
    #dbg_assign(i1 poison, !179, !DIExpression(), !185, ptr %6, !DIExpression(), !184)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !186
    #dbg_assign(i1 poison, !180, !DIExpression(), !186, ptr %7, !DIExpression(), !184)
    #dbg_value(ptr %0, !174, !DIExpression(), !184)
    #dbg_value(ptr %1, !175, !DIExpression(), !184)
    #dbg_value(ptr %2, !176, !DIExpression(), !184)
    #dbg_value(float %3, !177, !DIExpression(), !184)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !187
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !188
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !189
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef %1) #7, !dbg !190
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef %2) #7, !dbg !191
  call void @Vec3_Cross(ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !192
  %8 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !193
  %9 = fadd float %8, 1.000000e+00, !dbg !194
  %10 = fmul float %9, 2.000000e+00, !dbg !195
  %11 = call float @Port_sqrtf(float noundef %10) #7, !dbg !196
    #dbg_value(float %11, !181, !DIExpression(), !184)
  %12 = fdiv float 1.000000e+00, %11, !dbg !197
    #dbg_value(float %12, !182, !DIExpression(), !184)
  %13 = load float, ptr %7, align 4, !dbg !198
  %14 = fmul float %13, %12, !dbg !199
  store float %14, ptr %0, align 4, !dbg !200
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !201
  %16 = load float, ptr %15, align 4, !dbg !201
  %17 = fmul float %12, %16, !dbg !202
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !203
  store float %17, ptr %18, align 4, !dbg !204
  %19 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !205
  %20 = load float, ptr %19, align 4, !dbg !205
  %21 = fmul float %12, %20, !dbg !206
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !207
  store float %21, ptr %22, align 4, !dbg !208
  %23 = fmul float %11, 5.000000e-01, !dbg !209
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !210
  store float %23, ptr %24, align 4, !dbg !211
  %25 = fcmp une float %3, 1.000000e+00, !dbg !212
  br i1 %25, label %26, label %27, !dbg !214

26:                                               ; preds = %4
  call void @Quat_SlerpIdentity(ptr noundef nonnull %0, ptr noundef nonnull %0, float noundef %3) #9, !dbg !215
  br label %27, !dbg !217

27:                                               ; preds = %26, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !218
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !218
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !218
  ret void, !dbg !219
}

; Function Attrs: noimplicitfloat
declare !dbg !220 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !223 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !226 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_SlerpIdentity(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1, float noundef %2) local_unnamed_addr #3 !dbg !229 {
    #dbg_value(ptr %0, !233, !DIExpression(), !244)
    #dbg_value(ptr %1, !234, !DIExpression(), !244)
    #dbg_value(float %2, !235, !DIExpression(), !244)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !245
  %5 = load float, ptr %4, align 4, !dbg !245
  %6 = tail call float @Port_fabsf(float noundef %5) #7, !dbg !246
    #dbg_value(float %6, !236, !DIExpression(), !244)
  %7 = fcmp ogt float %6, 1.000000e+00, !dbg !247
  %8 = select i1 %7, float 1.000000e+00, float %6, !dbg !249
    #dbg_value(float %8, !236, !DIExpression(), !244)
  %9 = tail call float @Mathf_Acos(float noundef %8) #7, !dbg !250
    #dbg_value(float %9, !237, !DIExpression(), !244)
  %10 = tail call float @Port_sinf(float noundef %9) #7, !dbg !251
    #dbg_value(float %10, !238, !DIExpression(), !244)
  %11 = fcmp olt float %10, 0x3EB0C6F7A0000000, !dbg !252
  br i1 %11, label %12, label %15, !dbg !253

12:                                               ; preds = %3
  store float 0.000000e+00, ptr %0, align 4, !dbg !254
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !256
  store float 0.000000e+00, ptr %13, align 4, !dbg !257
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !258
  store float 0.000000e+00, ptr %14, align 4, !dbg !259
  br label %37, !dbg !260

15:                                               ; preds = %3
  %16 = fdiv float 1.000000e+00, %10, !dbg !261
    #dbg_value(float %16, !239, !DIExpression(), !262)
  %17 = fsub float 1.000000e+00, %2, !dbg !263
  %18 = fmul float %17, %9, !dbg !264
  %19 = tail call float @Port_sinf(float noundef %18) #7, !dbg !265
  %20 = fmul float %16, %19, !dbg !266
    #dbg_value(float %20, !242, !DIExpression(), !262)
  %21 = fmul float %2, %9, !dbg !267
  %22 = tail call float @Port_sinf(float noundef %21) #7, !dbg !268
  %23 = fmul float %16, %22, !dbg !269
    #dbg_value(float %23, !243, !DIExpression(), !262)
  %24 = load float, ptr %1, align 4, !dbg !270
  %25 = fmul float %24, %23, !dbg !271
  store float %25, ptr %0, align 4, !dbg !272
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !273
  %27 = load float, ptr %26, align 4, !dbg !273
  %28 = fmul float %23, %27, !dbg !274
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !275
  store float %28, ptr %29, align 4, !dbg !276
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !277
  %31 = load float, ptr %30, align 4, !dbg !277
  %32 = fmul float %23, %31, !dbg !278
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !279
  store float %32, ptr %33, align 4, !dbg !280
  %34 = load float, ptr %4, align 4, !dbg !281
  %35 = fmul float %23, %34, !dbg !282
  %36 = fadd float %20, %35, !dbg !283
  br label %37

37:                                               ; preds = %15, %12
  %38 = phi float [ 1.000000e+00, %12 ], [ %36, %15 ], !dbg !284
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !284
  store float %38, ptr %39, align 4, !dbg !284
  ret void, !dbg !285
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @Quat_LengthSq(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !286 {
    #dbg_value(ptr %0, !290, !DIExpression(), !291)
  %2 = load float, ptr %0, align 4, !dbg !292
  %3 = fmul float %2, %2, !dbg !293
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !294
  %5 = load float, ptr %4, align 4, !dbg !294
  %6 = fmul float %5, %5, !dbg !295
  %7 = fadd float %3, %6, !dbg !296
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !297
  %9 = load float, ptr %8, align 4, !dbg !297
  %10 = fmul float %9, %9, !dbg !298
  %11 = fadd float %7, %10, !dbg !299
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !300
  %13 = load float, ptr %12, align 4, !dbg !300
  %14 = fmul float %13, %13, !dbg !301
  %15 = fadd float %11, %14, !dbg !302
  ret float %15, !dbg !303
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Quat_Length(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !304 {
    #dbg_value(ptr %0, !306, !DIExpression(), !307)
    #dbg_value(ptr %0, !290, !DIExpression(), !308)
  %2 = load float, ptr %0, align 4, !dbg !310
  %3 = fmul float %2, %2, !dbg !311
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !312
  %5 = load float, ptr %4, align 4, !dbg !312
  %6 = fmul float %5, %5, !dbg !313
  %7 = fadd float %3, %6, !dbg !314
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !315
  %9 = load float, ptr %8, align 4, !dbg !315
  %10 = fmul float %9, %9, !dbg !316
  %11 = fadd float %7, %10, !dbg !317
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !318
  %13 = load float, ptr %12, align 4, !dbg !318
  %14 = fmul float %13, %13, !dbg !319
  %15 = fadd float %11, %14, !dbg !320
  %16 = tail call float @Port_sqrtf(float noundef %15) #7, !dbg !321
  ret float %16, !dbg !322
}

; Function Attrs: noimplicitfloat
declare !dbg !323 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !324 dso_local float @Mathf_Acos(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Quat_GetAngle(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !325 {
    #dbg_value(ptr %0, !327, !DIExpression(), !329)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !330
  %3 = load float, ptr %2, align 4, !dbg !331
    #dbg_value(float %3, !328, !DIExpression(), !329)
  %4 = fcmp olt float %3, -1.000000e+00, !dbg !332
  %5 = select i1 %4, float -1.000000e+00, float %3, !dbg !334
    #dbg_value(float %5, !328, !DIExpression(), !329)
  %6 = fcmp ogt float %5, 1.000000e+00, !dbg !335
  %7 = select i1 %6, float 1.000000e+00, float %5, !dbg !337
    #dbg_value(float %7, !328, !DIExpression(), !329)
  %8 = tail call float @Mathf_Acos(float noundef %7) #7, !dbg !338
  %9 = fmul float %8, 2.000000e+00, !dbg !339
  ret float %9, !dbg !340
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Quat_Conjugate(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !341 {
    #dbg_value(ptr %0, !345, !DIExpression(), !347)
    #dbg_value(ptr %1, !346, !DIExpression(), !347)
  %3 = load float, ptr %1, align 4, !dbg !348
  %4 = fneg float %3, !dbg !349
  store float %4, ptr %0, align 4, !dbg !350
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !351
  %6 = load float, ptr %5, align 4, !dbg !351
  %7 = fneg float %6, !dbg !352
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !353
  store float %7, ptr %8, align 4, !dbg !354
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !355
  %10 = load float, ptr %9, align 4, !dbg !355
  %11 = fneg float %10, !dbg !356
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !357
  store float %11, ptr %12, align 4, !dbg !358
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !359
  %14 = load float, ptr %13, align 4, !dbg !360
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !361
  store float %14, ptr %15, align 4, !dbg !362
  ret void, !dbg !363
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Quat_Inverse(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !364 {
    #dbg_value(ptr %0, !366, !DIExpression(), !369)
    #dbg_value(ptr %1, !367, !DIExpression(), !369)
    #dbg_value(ptr %1, !290, !DIExpression(), !370)
  %3 = load float, ptr %1, align 4, !dbg !372
  %4 = fmul float %3, %3, !dbg !373
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !374
  %6 = load float, ptr %5, align 4, !dbg !374
  %7 = fmul float %6, %6, !dbg !375
  %8 = fadd float %4, %7, !dbg !376
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !377
  %10 = load float, ptr %9, align 4, !dbg !377
  %11 = fmul float %10, %10, !dbg !378
  %12 = fadd float %8, %11, !dbg !379
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !380
  %14 = load float, ptr %13, align 4, !dbg !380
  %15 = fmul float %14, %14, !dbg !381
  %16 = fadd float %12, %15, !dbg !382
  %17 = fdiv float 1.000000e+00, %16, !dbg !383
    #dbg_value(float %17, !368, !DIExpression(), !369)
  %18 = fneg float %3, !dbg !384
  %19 = fmul float %17, %18, !dbg !385
  store float %19, ptr %0, align 4, !dbg !386
  %20 = load float, ptr %5, align 4, !dbg !387
  %21 = fneg float %20, !dbg !388
  %22 = fmul float %17, %21, !dbg !389
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !390
  store float %22, ptr %23, align 4, !dbg !391
  %24 = load float, ptr %9, align 4, !dbg !392
  %25 = fneg float %24, !dbg !393
  %26 = fmul float %17, %25, !dbg !394
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !395
  store float %26, ptr %27, align 4, !dbg !396
  %28 = load float, ptr %13, align 4, !dbg !397
  %29 = fmul float %17, %28, !dbg !398
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !399
  store float %29, ptr %30, align 4, !dbg !400
  ret void, !dbg !401
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Quat_Mul(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !402 {
    #dbg_value(ptr %0, !406, !DIExpression(), !414)
    #dbg_value(ptr %1, !407, !DIExpression(), !414)
    #dbg_value(ptr %2, !408, !DIExpression(), !414)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !415
  %5 = load float, ptr %4, align 4, !dbg !415
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !416
  %7 = load float, ptr %6, align 4, !dbg !416
  %8 = fmul float %5, %7, !dbg !417
  %9 = load float, ptr %1, align 4, !dbg !418
  %10 = load float, ptr %2, align 4, !dbg !419
  %11 = fmul float %9, %10, !dbg !420
  %12 = fsub float %8, %11, !dbg !421
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !422
  %14 = load float, ptr %13, align 4, !dbg !422
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !423
  %16 = load float, ptr %15, align 4, !dbg !423
  %17 = fmul float %14, %16, !dbg !424
  %18 = fsub float %12, %17, !dbg !425
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !426
  %20 = load float, ptr %19, align 4, !dbg !426
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !427
  %22 = load float, ptr %21, align 4, !dbg !427
  %23 = fmul float %20, %22, !dbg !428
  %24 = fsub float %18, %23, !dbg !429
    #dbg_value(float %24, !413, !DIExpression(), !414)
  %25 = fmul float %5, %10, !dbg !430
  %26 = fmul float %7, %9, !dbg !431
  %27 = fadd float %26, %25, !dbg !432
  %28 = fmul float %14, %22, !dbg !433
  %29 = fadd float %27, %28, !dbg !434
  %30 = fmul float %16, %20, !dbg !435
  %31 = fsub float %29, %30, !dbg !436
    #dbg_value(float %31, !410, !DIExpression(), !414)
  %32 = fmul float %5, %16, !dbg !437
  %33 = fmul float %9, %22, !dbg !438
  %34 = fsub float %32, %33, !dbg !439
  %35 = fmul float %7, %14, !dbg !440
  %36 = fadd float %35, %34, !dbg !441
  %37 = fmul float %10, %20, !dbg !442
  %38 = fadd float %37, %36, !dbg !443
    #dbg_value(float %38, !411, !DIExpression(), !414)
  %39 = fmul float %5, %22, !dbg !444
  %40 = fmul float %9, %16, !dbg !445
  %41 = fadd float %40, %39, !dbg !446
  %42 = fmul float %10, %14, !dbg !447
  %43 = fsub float %41, %42, !dbg !448
  %44 = fmul float %7, %20, !dbg !449
  %45 = fadd float %44, %43, !dbg !450
    #dbg_value(float %45, !412, !DIExpression(), !414)
  store float %31, ptr %0, align 4, !dbg !451
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !452
  store float %38, ptr %46, align 4, !dbg !453
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !454
  store float %45, ptr %47, align 4, !dbg !455
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !456
  store float %24, ptr %48, align 4, !dbg !457
  ret void, !dbg !458
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_Slerp(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef %1, ptr noundef %2, float noundef %3) local_unnamed_addr #3 !dbg !459 {
  %5 = alloca %struct.Quat, align 4, !DIAssignID !478
    #dbg_assign(i1 poison, !467, !DIExpression(), !478, ptr %5, !DIExpression(), !479)
  %6 = alloca %struct.Quat, align 4, !DIAssignID !480
    #dbg_assign(i1 poison, !468, !DIExpression(), !480, ptr %6, !DIExpression(), !479)
    #dbg_value(ptr %0, !463, !DIExpression(), !479)
    #dbg_value(ptr %1, !464, !DIExpression(), !479)
    #dbg_value(ptr %2, !465, !DIExpression(), !479)
    #dbg_value(float %3, !466, !DIExpression(), !479)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !481
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !482
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %1) #7, !dbg !483
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %2) #7, !dbg !484
    #dbg_value(ptr %5, !485, !DIExpression(), !491)
    #dbg_value(ptr %6, !490, !DIExpression(), !491)
  %7 = load float, ptr %5, align 4, !dbg !493
  %8 = load float, ptr %6, align 4, !dbg !494
  %9 = fmul float %7, %8, !dbg !495
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !496
  %11 = load float, ptr %10, align 4, !dbg !496
  %12 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !497
  %13 = load float, ptr %12, align 4, !dbg !497
  %14 = fmul float %11, %13, !dbg !498
  %15 = fadd float %9, %14, !dbg !499
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !500
  %17 = load float, ptr %16, align 4, !dbg !500
  %18 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !501
  %19 = load float, ptr %18, align 4, !dbg !501
  %20 = fmul float %17, %19, !dbg !502
  %21 = fadd float %15, %20, !dbg !503
  %22 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !504
  %23 = load float, ptr %22, align 4, !dbg !504
  %24 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !505
  %25 = load float, ptr %24, align 4, !dbg !505
  %26 = fmul float %23, %25, !dbg !506
  %27 = fadd float %21, %26, !dbg !507
    #dbg_value(float %27, !469, !DIExpression(), !479)
  %28 = fcmp olt float %27, 0.000000e+00, !dbg !508
  br i1 %28, label %29, label %38, !dbg !510

29:                                               ; preds = %4
  %30 = fneg float %8, !dbg !511
  store float %30, ptr %6, align 4, !dbg !513, !DIAssignID !514
    #dbg_assign(float %30, !468, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !514, ptr %6, !DIExpression(), !479)
  %31 = fneg float %13, !dbg !515
  store float %31, ptr %12, align 4, !dbg !516, !DIAssignID !517
    #dbg_assign(float %31, !468, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !517, ptr %12, !DIExpression(), !479)
  %32 = fneg float %19, !dbg !518
  store float %32, ptr %18, align 4, !dbg !519, !DIAssignID !520
    #dbg_assign(float %32, !468, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !520, ptr %18, !DIExpression(), !479)
  %33 = fneg float %25, !dbg !521
  store float %33, ptr %24, align 4, !dbg !522, !DIAssignID !523
    #dbg_assign(float %33, !468, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !523, ptr %24, !DIExpression(), !479)
    #dbg_value(ptr %5, !485, !DIExpression(), !524)
    #dbg_value(ptr %6, !490, !DIExpression(), !524)
  %34 = fmul float %11, %31, !dbg !526
  %35 = fsub float %34, %9, !dbg !527
  %36 = fsub float %35, %20, !dbg !528
  %37 = fsub float %36, %26, !dbg !529
    #dbg_value(float %37, !470, !DIExpression(), !479)
  br label %38, !dbg !530

38:                                               ; preds = %4, %29
  %39 = phi float [ %37, %29 ], [ %27, %4 ], !dbg !531
    #dbg_value(float %39, !470, !DIExpression(), !479)
  %40 = fcmp ogt float %39, 1.000000e+00, !dbg !532
  %41 = select i1 %40, float 1.000000e+00, float %39, !dbg !534
    #dbg_value(float %41, !470, !DIExpression(), !479)
  %42 = call float @Mathf_Acos(float noundef %41) #7, !dbg !535
    #dbg_value(float %42, !471, !DIExpression(), !479)
  %43 = call float @Port_sinf(float noundef %42) #7, !dbg !536
    #dbg_value(float %43, !472, !DIExpression(), !479)
  %44 = fcmp olt float %43, 0x3EB0C6F7A0000000, !dbg !537
  br i1 %44, label %45, label %50, !dbg !538

45:                                               ; preds = %38
  %46 = load float, ptr %5, align 4, !dbg !539
  %47 = load float, ptr %10, align 4, !dbg !541
  %48 = load float, ptr %16, align 4, !dbg !542
  %49 = load float, ptr %22, align 4, !dbg !543
  br label %79, !dbg !544

50:                                               ; preds = %38
  %51 = fdiv float 1.000000e+00, %43, !dbg !545
    #dbg_value(float %51, !473, !DIExpression(), !546)
  %52 = fsub float 1.000000e+00, %3, !dbg !547
  %53 = fmul float %52, %42, !dbg !548
  %54 = call float @Port_sinf(float noundef %53) #7, !dbg !549
  %55 = fmul float %51, %54, !dbg !550
    #dbg_value(float %55, !476, !DIExpression(), !546)
  %56 = fmul float %3, %42, !dbg !551
  %57 = call float @Port_sinf(float noundef %56) #7, !dbg !552
  %58 = fmul float %51, %57, !dbg !553
    #dbg_value(float %58, !477, !DIExpression(), !546)
  %59 = load float, ptr %5, align 4, !dbg !554
  %60 = fmul float %55, %59, !dbg !555
  %61 = load float, ptr %6, align 4, !dbg !556
  %62 = fmul float %58, %61, !dbg !557
  %63 = fadd float %60, %62, !dbg !558
  %64 = load float, ptr %10, align 4, !dbg !559
  %65 = fmul float %55, %64, !dbg !560
  %66 = load float, ptr %12, align 4, !dbg !561
  %67 = fmul float %58, %66, !dbg !562
  %68 = fadd float %65, %67, !dbg !563
  %69 = load float, ptr %16, align 4, !dbg !564
  %70 = fmul float %55, %69, !dbg !565
  %71 = load float, ptr %18, align 4, !dbg !566
  %72 = fmul float %58, %71, !dbg !567
  %73 = fadd float %70, %72, !dbg !568
  %74 = load float, ptr %22, align 4, !dbg !569
  %75 = fmul float %55, %74, !dbg !570
  %76 = load float, ptr %24, align 4, !dbg !571
  %77 = fmul float %58, %76, !dbg !572
  %78 = fadd float %75, %77, !dbg !573
  br label %79

79:                                               ; preds = %50, %45
  %80 = phi float [ %46, %45 ], [ %63, %50 ], !dbg !574
  %81 = phi float [ %47, %45 ], [ %68, %50 ], !dbg !574
  %82 = phi float [ %48, %45 ], [ %73, %50 ], !dbg !574
  %83 = phi float [ %49, %45 ], [ %78, %50 ], !dbg !574
  store float %80, ptr %0, align 4, !dbg !574
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !574
  store float %81, ptr %84, align 4, !dbg !574
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !574
  store float %82, ptr %85, align 4, !dbg !574
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !574
  store float %83, ptr %86, align 4, !dbg !574
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !575
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !575
  ret void, !dbg !576
}

; Function Attrs: noimplicitfloat
declare !dbg !577 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Quat_ConjugateBy(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !581 {
  %4 = alloca %struct.Quat, align 4, !DIAssignID !588
    #dbg_assign(i1 poison, !586, !DIExpression(), !588, ptr %4, !DIExpression(), !589)
  %5 = alloca %struct.Quat, align 4, !DIAssignID !590
    #dbg_assign(i1 poison, !587, !DIExpression(), !590, ptr %5, !DIExpression(), !589)
    #dbg_value(ptr %0, !583, !DIExpression(), !589)
    #dbg_value(ptr %1, !584, !DIExpression(), !589)
    #dbg_value(ptr %2, !585, !DIExpression(), !589)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !591
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !592
  call void @Quat_Inverse(ptr noundef nonnull %4, ptr noundef %2) #9, !dbg !593
  call void @Quat_Mul(ptr noundef nonnull %5, ptr noundef %1, ptr noundef nonnull %4) #9, !dbg !594
  call void @Quat_Mul(ptr noundef nonnull %5, ptr noundef %2, ptr noundef nonnull %5) #9, !dbg !595
  %6 = load float, ptr %5, align 4, !dbg !596
  store float %6, ptr %0, align 4, !dbg !597
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !598
  %8 = load float, ptr %7, align 4, !dbg !599
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !600
  store float %8, ptr %9, align 4, !dbg !601
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !602
  %11 = load float, ptr %10, align 4, !dbg !603
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !604
  store float %11, ptr %12, align 4, !dbg !605
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !606
  %14 = load float, ptr %13, align 4, !dbg !607
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !608
  store float %14, ptr %15, align 4, !dbg !609
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !610
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !610
  ret void, !dbg !611
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_LimitAngle(ptr noundef %0, ptr noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !612 {
    #dbg_value(ptr %0, !614, !DIExpression(), !617)
    #dbg_value(ptr %1, !615, !DIExpression(), !617)
    #dbg_value(float %2, !616, !DIExpression(), !617)
  %4 = tail call float @Port_fabsf(float noundef %2) #7, !dbg !618
  %5 = fcmp ult float %4, 0x400921FB40000000, !dbg !620
  br i1 %5, label %7, label %6, !dbg !621

6:                                                ; preds = %3
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %1) #7, !dbg !622
  br label %25, !dbg !624

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !625
  %9 = load float, ptr %8, align 4, !dbg !625
  %10 = tail call float @Port_fabsf(float noundef %9) #7, !dbg !627
  %11 = fcmp ogt float %10, 0x3FEFFFFDE0000000, !dbg !628
  br i1 %11, label %12, label %13, !dbg !629

12:                                               ; preds = %7
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %1) #7, !dbg !630
  br label %25, !dbg !632

13:                                               ; preds = %7
  %14 = fmul float %2, 5.000000e-01, !dbg !633
  %15 = tail call float @Port_cosf(float noundef %14) #7, !dbg !635
  %16 = load float, ptr %8, align 4, !dbg !636
  %17 = fcmp olt float %15, %16, !dbg !637
  br i1 %17, label %18, label %19, !dbg !638

18:                                               ; preds = %13
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %1) #7, !dbg !639
  br label %25, !dbg !641

19:                                               ; preds = %13
  %20 = load float, ptr %1, align 4, !dbg !642
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !643
  %22 = load float, ptr %21, align 4, !dbg !643
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !644
  %24 = load float, ptr %23, align 4, !dbg !644
  tail call void @Quat_FromAxisAngle(ptr noundef %0, float noundef %20, float noundef %22, float noundef %24, float noundef %2) #9, !dbg !645
  br label %25, !dbg !646

25:                                               ; preds = %19, %18, %12, %6
  ret void, !dbg !647
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_Normalize(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !648 {
  %3 = alloca %struct.Quat, align 4, !DIAssignID !654
    #dbg_assign(i1 poison, !652, !DIExpression(), !654, ptr %3, !DIExpression(), !655)
    #dbg_value(ptr %0, !650, !DIExpression(), !655)
    #dbg_value(ptr %1, !651, !DIExpression(), !655)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !656
    #dbg_value(ptr %0, !306, !DIExpression(), !657)
    #dbg_value(ptr %0, !290, !DIExpression(), !659)
  %4 = load float, ptr %0, align 4, !dbg !661
  %5 = fmul float %4, %4, !dbg !662
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !663
  %7 = load float, ptr %6, align 4, !dbg !663
  %8 = fmul float %7, %7, !dbg !664
  %9 = fadd float %5, %8, !dbg !665
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !666
  %11 = load float, ptr %10, align 4, !dbg !666
  %12 = fmul float %11, %11, !dbg !667
  %13 = fadd float %9, %12, !dbg !668
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !669
  %15 = load float, ptr %14, align 4, !dbg !669
  %16 = fmul float %15, %15, !dbg !670
  %17 = fadd float %13, %16, !dbg !671
  %18 = tail call float @Port_sqrtf(float noundef %17) #7, !dbg !672
  %19 = fdiv float 1.000000e+00, %18, !dbg !673
    #dbg_value(float %19, !653, !DIExpression(), !655)
  %20 = load float, ptr %1, align 4, !dbg !674
  %21 = fmul float %20, %19, !dbg !675
  store float %21, ptr %3, align 4, !dbg !676, !DIAssignID !677
    #dbg_assign(float %21, !652, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !677, ptr %3, !DIExpression(), !655)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !678
  %23 = load float, ptr %22, align 4, !dbg !678
  %24 = fmul float %19, %23, !dbg !679
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !680
  store float %24, ptr %25, align 4, !dbg !681, !DIAssignID !682
    #dbg_assign(float %24, !652, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !682, ptr %25, !DIExpression(), !655)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !683
  %27 = load float, ptr %26, align 4, !dbg !683
  %28 = fmul float %19, %27, !dbg !684
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !685
  store float %28, ptr %29, align 4, !dbg !686, !DIAssignID !687
    #dbg_assign(float %28, !652, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !687, ptr %29, !DIExpression(), !655)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !688
  %31 = load float, ptr %30, align 4, !dbg !688
  %32 = fmul float %19, %31, !dbg !689
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !690
  store float %32, ptr %33, align 4, !dbg !691, !DIAssignID !692
    #dbg_assign(float %32, !652, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !692, ptr %33, !DIExpression(), !655)
  call void @Vec4_Copy(ptr noundef nonnull %0, ptr noundef nonnull %3) #7, !dbg !693
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !694
  ret void, !dbg !695
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i64 0, 4611686018427387904) i64 @Quat_Pack(ptr noundef %0) local_unnamed_addr #3 !dbg !696 {
  %2 = alloca [4 x float], align 16, !DIAssignID !714
    #dbg_assign(i1 poison, !701, !DIExpression(), !714, ptr %2, !DIExpression(), !715)
    #dbg_value(ptr %0, !700, !DIExpression(), !715)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !716
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %0) #7, !dbg !717
    #dbg_value(i32 0, !705, !DIExpression(), !715)
  %3 = load float, ptr %2, align 16, !dbg !718
  %4 = call float @Port_fabsf(float noundef %3) #7, !dbg !719
    #dbg_value(float %4, !709, !DIExpression(), !715)
    #dbg_value(i64 1, !708, !DIExpression(), !715)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !720
  %6 = load float, ptr %5, align 4, !dbg !720
  %7 = call float @Port_fabsf(float noundef %6) #7, !dbg !724
  %8 = fcmp olt float %4, %7, !dbg !725
  br i1 %8, label %9, label %12, !dbg !726

9:                                                ; preds = %1
  %10 = load float, ptr %5, align 4, !dbg !727
  %11 = call float @Port_fabsf(float noundef %10) #7, !dbg !729
    #dbg_value(float %11, !709, !DIExpression(), !715)
    #dbg_value(i64 1, !705, !DIExpression(), !715)
  br label %12, !dbg !730

12:                                               ; preds = %1, %9
  %13 = phi float [ %11, %9 ], [ %4, %1 ], !dbg !715
  %14 = phi i32 [ 1, %9 ], [ 0, %1 ], !dbg !715
    #dbg_value(i32 %14, !705, !DIExpression(), !715)
    #dbg_value(float %13, !709, !DIExpression(), !715)
    #dbg_value(i64 2, !708, !DIExpression(), !715)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !720
  %16 = load float, ptr %15, align 8, !dbg !720
  %17 = call float @Port_fabsf(float noundef %16) #7, !dbg !724
  %18 = fcmp olt float %13, %17, !dbg !731
  br i1 %18, label %19, label %22, !dbg !732

19:                                               ; preds = %12
  %20 = load float, ptr %15, align 8, !dbg !727
  %21 = call float @Port_fabsf(float noundef %20) #7, !dbg !733
    #dbg_value(float %21, !709, !DIExpression(), !715)
    #dbg_value(i64 2, !705, !DIExpression(), !715)
  br label %22, !dbg !730

22:                                               ; preds = %19, %12
  %23 = phi float [ %21, %19 ], [ %13, %12 ], !dbg !715
  %24 = phi i32 [ 2, %19 ], [ %14, %12 ], !dbg !715
    #dbg_value(i32 %24, !705, !DIExpression(), !715)
    #dbg_value(float %23, !709, !DIExpression(), !715)
    #dbg_value(i64 3, !708, !DIExpression(), !715)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !720
  %26 = load float, ptr %25, align 4, !dbg !720
  %27 = call float @Port_fabsf(float noundef %26) #7, !dbg !724
  %28 = fcmp olt float %23, %27, !dbg !734
  br i1 %28, label %29, label %32, !dbg !735

29:                                               ; preds = %22
  %30 = load float, ptr %25, align 4, !dbg !727
  %31 = call float @Port_fabsf(float noundef %30) #7, !dbg !736
    #dbg_value(float %31, !709, !DIExpression(), !715)
    #dbg_value(i64 3, !705, !DIExpression(), !715)
  br label %32, !dbg !730

32:                                               ; preds = %29, %22
  %33 = phi i32 [ 3, %29 ], [ %24, %22 ], !dbg !715
    #dbg_value(i32 %33, !705, !DIExpression(), !715)
    #dbg_value(float poison, !709, !DIExpression(), !715)
    #dbg_value(i64 4, !708, !DIExpression(), !715)
  %34 = zext nneg i32 %33 to i64, !dbg !737
  %35 = getelementptr inbounds nuw float, ptr %2, i64 %34, !dbg !737
  %36 = load float, ptr %35, align 4, !dbg !737
  %37 = fcmp olt float %36, 0.000000e+00, !dbg !739
  br i1 %37, label %38, label %47, !dbg !740

38:                                               ; preds = %32
  %39 = load float, ptr %2, align 16, !dbg !741
  %40 = fneg float %39, !dbg !743
  store float %40, ptr %2, align 16, !dbg !744, !DIAssignID !745
    #dbg_assign(float %40, !701, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !745, ptr %2, !DIExpression(), !715)
  %41 = load float, ptr %5, align 4, !dbg !746
  %42 = fneg float %41, !dbg !747
  store float %42, ptr %5, align 4, !dbg !748, !DIAssignID !749
    #dbg_assign(float %42, !701, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !749, ptr %5, !DIExpression(), !715)
  %43 = load float, ptr %15, align 8, !dbg !750
  %44 = fneg float %43, !dbg !751
  store float %44, ptr %15, align 8, !dbg !752, !DIAssignID !753
    #dbg_assign(float %44, !701, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !753, ptr %15, !DIExpression(), !715)
  %45 = load float, ptr %25, align 4, !dbg !754
  %46 = fneg float %45, !dbg !755
  store float %46, ptr %25, align 4, !dbg !756, !DIAssignID !757
    #dbg_assign(float %46, !701, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !757, ptr %25, !DIExpression(), !715)
  br label %47, !dbg !758

47:                                               ; preds = %38, %32
    #dbg_value(i32 %33, !708, !DIExpression(), !715)
  %48 = icmp samesign ult i32 %33, 3, !dbg !759
  br i1 %48, label %80, label %49, !dbg !761

49:                                               ; preds = %80, %86, %92, %47
    #dbg_value(i64 0, !710, !DIExpression(), !715)
    #dbg_value(i64 0, !708, !DIExpression(), !715)
  %50 = load float, ptr %2, align 16, !dbg !762
  %51 = fmul float %50, 0x3FE6A09E60000000, !dbg !763
  %52 = fadd float %51, 5.000000e-01, !dbg !764
  %53 = fmul float %52, 0x412FFFFE00000000, !dbg !765
  %54 = fptosi float %53 to i32, !dbg !766
    #dbg_value(i32 %54, !711, !DIExpression(), !767)
  %55 = call i32 @llvm.smax.i32(i32 %54, i32 0), !dbg !768
    #dbg_value(i32 %55, !711, !DIExpression(), !767)
  %56 = call i32 @llvm.umin.i32(i32 %55, i32 1048575), !dbg !770
    #dbg_value(i32 %56, !711, !DIExpression(), !767)
  %57 = zext nneg i32 %56 to i64, !dbg !772
    #dbg_value(i64 %57, !710, !DIExpression(), !715)
    #dbg_value(i64 1, !708, !DIExpression(), !715)
  %58 = load float, ptr %5, align 4, !dbg !762
  %59 = fmul float %58, 0x3FE6A09E60000000, !dbg !763
  %60 = fadd float %59, 5.000000e-01, !dbg !764
  %61 = fmul float %60, 0x412FFFFE00000000, !dbg !773
  %62 = fptosi float %61 to i32, !dbg !774
    #dbg_value(i32 %62, !711, !DIExpression(), !767)
  %63 = call i32 @llvm.smax.i32(i32 %62, i32 0), !dbg !775
    #dbg_value(i32 %63, !711, !DIExpression(), !767)
  %64 = call i32 @llvm.umin.i32(i32 %63, i32 1048575), !dbg !776
    #dbg_value(i32 %64, !711, !DIExpression(), !767)
  %65 = zext nneg i32 %64 to i64, !dbg !772
  %66 = shl nuw nsw i64 %65, 20, !dbg !777
  %67 = or disjoint i64 %66, %57, !dbg !778
    #dbg_value(i64 %67, !710, !DIExpression(), !715)
    #dbg_value(i64 2, !708, !DIExpression(), !715)
  %68 = load float, ptr %15, align 8, !dbg !762
  %69 = fmul float %68, 0x3FE6A09E60000000, !dbg !763
  %70 = fadd float %69, 5.000000e-01, !dbg !764
  %71 = fmul float %70, 0x412FFFFE00000000, !dbg !779
  %72 = fptosi float %71 to i32, !dbg !780
    #dbg_value(i32 %72, !711, !DIExpression(), !767)
  %73 = call i32 @llvm.smax.i32(i32 %72, i32 0), !dbg !781
    #dbg_value(i32 %73, !711, !DIExpression(), !767)
  %74 = call i32 @llvm.umin.i32(i32 %73, i32 1048575), !dbg !782
    #dbg_value(i32 %74, !711, !DIExpression(), !767)
  %75 = zext nneg i32 %74 to i64, !dbg !772
  %76 = shl nuw nsw i64 %75, 40, !dbg !777
  %77 = or disjoint i64 %76, %67, !dbg !783
    #dbg_value(i64 %77, !710, !DIExpression(), !715)
    #dbg_value(i64 3, !708, !DIExpression(), !715)
  %78 = shl nuw nsw i64 %34, 60, !dbg !784
  %79 = or disjoint i64 %77, %78, !dbg !785
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !786
  ret i64 %79, !dbg !787

80:                                               ; preds = %47
    #dbg_value(i64 %34, !708, !DIExpression(), !715)
  %81 = add nuw nsw i64 %34, 1, !dbg !788
  %82 = getelementptr inbounds nuw float, ptr %2, i64 %81, !dbg !790
  %83 = load float, ptr %82, align 4, !dbg !791
  %84 = getelementptr inbounds nuw float, ptr %2, i64 %34, !dbg !792
  store float %83, ptr %84, align 4, !dbg !793
    #dbg_value(i64 %81, !708, !DIExpression(), !715)
  %85 = icmp eq i64 %81, 3, !dbg !794
  br i1 %85, label %49, label %86, !dbg !795, !llvm.loop !796

86:                                               ; preds = %80
    #dbg_value(i64 %81, !708, !DIExpression(), !715)
  %87 = add nuw nsw i64 %34, 2, !dbg !788
  %88 = getelementptr inbounds nuw float, ptr %2, i64 %87, !dbg !790
  %89 = load float, ptr %88, align 4, !dbg !799
  %90 = getelementptr inbounds nuw float, ptr %2, i64 %81, !dbg !792
  store float %89, ptr %90, align 4, !dbg !800
    #dbg_value(i64 %87, !708, !DIExpression(), !715)
  %91 = icmp eq i64 %87, 3, !dbg !801
  br i1 %91, label %49, label %92, !dbg !802, !llvm.loop !796

92:                                               ; preds = %86
    #dbg_value(i64 %87, !708, !DIExpression(), !715)
  %93 = getelementptr inbounds nuw float, ptr %2, i64 %34, !dbg !790
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 12, !dbg !790
  %95 = load float, ptr %94, align 4, !dbg !803
  %96 = getelementptr inbounds nuw float, ptr %2, i64 %87, !dbg !792
  store float %95, ptr %96, align 4, !dbg !804
    #dbg_value(i64 %34, !708, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !715)
  br label %49, !dbg !805
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_Unpack(ptr noundef %0, i64 noundef %1) local_unnamed_addr #3 !dbg !806 {
  %3 = alloca [4 x float], align 16, !DIAssignID !817
    #dbg_assign(i1 poison, !812, !DIExpression(), !817, ptr %3, !DIExpression(), !818)
    #dbg_value(ptr %0, !810, !DIExpression(), !818)
    #dbg_value(i64 %1, !811, !DIExpression(), !818)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !819
  %4 = lshr i64 %1, 60, !dbg !820
    #dbg_value(i64 %4, !813, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !818)
  %5 = icmp ugt i64 %1, 4611686018427387903, !dbg !821
  br i1 %5, label %37, label %6, !dbg !823

6:                                                ; preds = %2
    #dbg_value(i64 0, !814, !DIExpression(), !818)
  %7 = trunc i64 %1 to i32, !dbg !824
  %8 = and i32 %7, 1048575, !dbg !827
  %9 = uitofp nneg i32 %8 to float, !dbg !828
    #dbg_value(float %9, !815, !DIExpression(), !818)
  %10 = fmul float %9, 0x3EB0000100000000, !dbg !829
  %11 = fadd float %10, -5.000000e-01, !dbg !830
  %12 = fmul float %11, 0x3FF6A09E60000000, !dbg !831
  store float %12, ptr %3, align 16, !dbg !832
    #dbg_value(i64 1, !814, !DIExpression(), !818)
  %13 = lshr i64 %1, 20, !dbg !833
  %14 = trunc i64 %13 to i32, !dbg !824
  %15 = and i32 %14, 1048575, !dbg !834
  %16 = uitofp nneg i32 %15 to float, !dbg !835
    #dbg_value(float %16, !815, !DIExpression(), !818)
  %17 = fmul float %16, 0x3EB0000100000000, !dbg !829
  %18 = fadd float %17, -5.000000e-01, !dbg !830
  %19 = fmul float %18, 0x3FF6A09E60000000, !dbg !836
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !837
  store float %19, ptr %20, align 4, !dbg !838
    #dbg_value(i64 2, !814, !DIExpression(), !818)
  %21 = lshr i64 %1, 40, !dbg !833
  %22 = trunc nuw nsw i64 %21 to i32, !dbg !824
  %23 = and i32 %22, 1048575, !dbg !839
  %24 = uitofp nneg i32 %23 to float, !dbg !840
    #dbg_value(float %24, !815, !DIExpression(), !818)
  %25 = fmul float %24, 0x3EB0000100000000, !dbg !829
  %26 = fadd float %25, -5.000000e-01, !dbg !830
  %27 = fmul float %26, 0x3FF6A09E60000000, !dbg !841
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !837
  store float %27, ptr %28, align 8, !dbg !842
    #dbg_value(i64 0, !814, !DIExpression(), !818)
    #dbg_value(float 0.000000e+00, !815, !DIExpression(), !818)
  %29 = fmul float %12, %12, !dbg !843
    #dbg_value(float %29, !815, !DIExpression(), !818)
    #dbg_value(i64 1, !814, !DIExpression(), !818)
  %30 = fmul float %19, %19, !dbg !843
  %31 = fadd float %29, %30, !dbg !846
    #dbg_value(float %31, !815, !DIExpression(), !818)
    #dbg_value(i64 2, !814, !DIExpression(), !818)
  %32 = fmul float %27, %27, !dbg !843
  %33 = fadd float %31, %32, !dbg !847
    #dbg_value(float %33, !815, !DIExpression(), !818)
    #dbg_value(i64 3, !814, !DIExpression(), !818)
  %34 = fcmp oge float %33, 0.000000e+00, !dbg !848
  %35 = fcmp ole float %33, 0x3FF0000A60000000
  %36 = and i1 %34, %35, !dbg !850
  br i1 %36, label %45, label %41, !dbg !850

37:                                               ; preds = %2
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !851
  store float 0.000000e+00, ptr %38, align 4, !dbg !853
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !854
  store float 0.000000e+00, ptr %39, align 4, !dbg !855
  store float 0.000000e+00, ptr %0, align 4, !dbg !856
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !857
  store float 1.000000e+00, ptr %40, align 4, !dbg !858
  br label %66, !dbg !859

41:                                               ; preds = %6
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !860
  store float 0.000000e+00, ptr %42, align 4, !dbg !862
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !863
  store float 0.000000e+00, ptr %43, align 4, !dbg !864
  store float 0.000000e+00, ptr %0, align 4, !dbg !865
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !866
  store float 1.000000e+00, ptr %44, align 4, !dbg !867
  br label %66, !dbg !868

45:                                               ; preds = %6
  %46 = fcmp ogt float %33, 1.000000e+00, !dbg !869
  %47 = select i1 %46, float 1.000000e+00, float %33, !dbg !871
    #dbg_value(float %47, !815, !DIExpression(), !818)
  %48 = fsub float 1.000000e+00, %47, !dbg !872
  %49 = tail call float @Port_sqrtf(float noundef %48) #7, !dbg !873
    #dbg_value(float %49, !816, !DIExpression(), !818)
    #dbg_value(i32 3, !814, !DIExpression(), !818)
  %50 = icmp samesign ult i64 %1, 3458764513820540928, !dbg !874
  br i1 %50, label %51, label %64, !dbg !876

51:                                               ; preds = %45
    #dbg_value(i64 3, !814, !DIExpression(), !818)
  %52 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !877
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !877
  %54 = load float, ptr %53, align 8, !dbg !879
  store float %54, ptr %52, align 4, !dbg !880
    #dbg_value(i64 2, !814, !DIExpression(), !818)
  %55 = icmp ult i64 %1, 2305843009213693952, !dbg !881
  br i1 %55, label %56, label %64, !dbg !882, !llvm.loop !883

56:                                               ; preds = %51
    #dbg_value(i64 2, !814, !DIExpression(), !818)
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !877
  %58 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !877
  %59 = load float, ptr %58, align 4, !dbg !886
  store float %59, ptr %57, align 8, !dbg !887
    #dbg_value(i64 1, !814, !DIExpression(), !818)
  %60 = icmp eq i64 %4, 0, !dbg !888
  br i1 %60, label %61, label %64, !dbg !889, !llvm.loop !883

61:                                               ; preds = %56
    #dbg_value(i64 1, !814, !DIExpression(), !818)
  %62 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !877
  %63 = load float, ptr %3, align 16, !dbg !890
  store float %63, ptr %62, align 4, !dbg !891
    #dbg_value(i64 0, !814, !DIExpression(), !818)
  br label %64, !dbg !892

64:                                               ; preds = %51, %56, %61, %45
  %65 = getelementptr inbounds nuw float, ptr %3, i64 %4, !dbg !893
  store float %49, ptr %65, align 4, !dbg !894
  call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !895
  br label %66, !dbg !896

66:                                               ; preds = %64, %41, %37
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !896
  ret void, !dbg !897
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_ToMtx(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !898 {
    #dbg_value(ptr %0, !909, !DIExpression(), !917)
    #dbg_value(ptr %1, !910, !DIExpression(), !917)
  %3 = load float, ptr %1, align 4, !dbg !918
    #dbg_value(float %3, !911, !DIExpression(), !917)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !919
  %5 = load float, ptr %4, align 4, !dbg !920
    #dbg_value(float %5, !912, !DIExpression(), !917)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !921
  %7 = load float, ptr %6, align 4, !dbg !922
    #dbg_value(float %7, !913, !DIExpression(), !917)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !923
  %9 = load float, ptr %8, align 4, !dbg !924
    #dbg_value(float %9, !914, !DIExpression(), !917)
  %10 = fmul float %3, %3, !dbg !925
    #dbg_value(float %10, !915, !DIExpression(), !917)
  %11 = fmul float %5, %5, !dbg !926
    #dbg_value(float %11, !916, !DIExpression(), !917)
  tail call void @Mtx_StoreIdentity(ptr noundef %0) #7, !dbg !927
  %12 = fmul float %11, 2.000000e+00, !dbg !928
  %13 = fsub float 1.000000e+00, %12, !dbg !929
  %14 = fmul float %7, %7, !dbg !930
  %15 = fmul float %14, 2.000000e+00, !dbg !931
  %16 = fsub float %13, %15, !dbg !932
  store float %16, ptr %0, align 4, !dbg !933
  %17 = fmul float %3, 2.000000e+00, !dbg !934
  %18 = fmul float %17, %5, !dbg !935
  %19 = fmul float %9, 2.000000e+00, !dbg !936
  %20 = fmul float %7, %19, !dbg !937
  %21 = fadd float %18, %20, !dbg !938
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !939
  store float %21, ptr %22, align 4, !dbg !940
  %23 = fmul float %17, %7, !dbg !941
  %24 = fmul float %5, %19, !dbg !942
  %25 = fsub float %23, %24, !dbg !943
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !944
  store float %25, ptr %26, align 4, !dbg !945
  %27 = fsub float %18, %20, !dbg !946
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !947
  store float %27, ptr %28, align 4, !dbg !948
  %29 = fmul float %10, 2.000000e+00, !dbg !949
  %30 = fsub float 1.000000e+00, %29, !dbg !950
  %31 = fsub float %30, %15, !dbg !951
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !952
  store float %31, ptr %32, align 4, !dbg !953
  %33 = fmul float %5, 2.000000e+00, !dbg !954
  %34 = fmul float %33, %7, !dbg !955
  %35 = fmul float %3, %19, !dbg !956
  %36 = fadd float %34, %35, !dbg !957
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !958
  store float %36, ptr %37, align 4, !dbg !959
  %38 = fadd float %23, %24, !dbg !960
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !961
  store float %38, ptr %39, align 4, !dbg !962
  %40 = fsub float %34, %35, !dbg !963
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !964
  store float %40, ptr %41, align 4, !dbg !965
  %42 = fsub float %30, %12, !dbg !966
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !967
  store float %42, ptr %43, align 4, !dbg !968
  ret void, !dbg !969
}

; Function Attrs: noimplicitfloat
declare !dbg !970 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_FromEuler(ptr noundef captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !973 {
  %3 = alloca %struct.Quat, align 4, !DIAssignID !982
    #dbg_assign(i1 poison, !979, !DIExpression(), !982, ptr %3, !DIExpression(), !983)
  %4 = alloca %struct.Quat, align 4, !DIAssignID !984
    #dbg_assign(i1 poison, !980, !DIExpression(), !984, ptr %4, !DIExpression(), !983)
  %5 = alloca %struct.Quat, align 4, !DIAssignID !985
    #dbg_assign(i1 poison, !981, !DIExpression(), !985, ptr %5, !DIExpression(), !983)
    #dbg_value(ptr %0, !977, !DIExpression(), !983)
    #dbg_value(ptr %1, !978, !DIExpression(), !983)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !986
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !987
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !988
  %6 = load float, ptr %1, align 4, !dbg !989
  call void @Quat_FromAxisAngle(ptr noundef nonnull %3, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %6) #9, !dbg !990
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !991
  %8 = load float, ptr %7, align 4, !dbg !991
  call void @Quat_FromAxisAngle(ptr noundef nonnull %4, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef %8) #9, !dbg !992
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !993
  %10 = load float, ptr %9, align 4, !dbg !993
  call void @Quat_FromAxisAngle(ptr noundef nonnull %5, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef %10) #9, !dbg !994
  call void @Quat_Mul(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %5) #9, !dbg !995
  call void @Quat_Mul(ptr noundef %0, ptr noundef nonnull %4, ptr noundef %0) #9, !dbg !996
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !997
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !997
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !997
  ret void, !dbg !998
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Mtx_ToEuler(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !999 {
    #dbg_value(ptr %0, !1003, !DIExpression(), !1006)
    #dbg_value(ptr %1, !1004, !DIExpression(), !1006)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1007
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1007
  %5 = load float, ptr %4, align 4, !dbg !1007
  %6 = fneg float %5, !dbg !1008
    #dbg_value(float %6, !1005, !DIExpression(), !1006)
  %7 = fcmp ogt float %5, 1.000000e+00, !dbg !1009
  %8 = select i1 %7, float -1.000000e+00, float %6, !dbg !1011
    #dbg_value(float %8, !1005, !DIExpression(), !1006)
  %9 = fcmp ogt float %8, 1.000000e+00, !dbg !1012
  %10 = select i1 %9, float 1.000000e+00, float %8, !dbg !1014
    #dbg_value(float %10, !1005, !DIExpression(), !1006)
  %11 = tail call float @Mathf_Asin(float noundef %10) #7, !dbg !1015
  store float %11, ptr %0, align 4, !dbg !1016
  %12 = load float, ptr %4, align 4, !dbg !1017
  %13 = fcmp olt float %12, 0x3FEFFF2E40000000, !dbg !1019
  br i1 %13, label %14, label %32, !dbg !1020

14:                                               ; preds = %2
  %15 = fcmp ogt float %12, 0xBFEFFF2E40000000, !dbg !1021
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1024
  br i1 %15, label %17, label %27, !dbg !1025

17:                                               ; preds = %14
  %18 = load float, ptr %3, align 4, !dbg !1026
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1028
  %20 = load float, ptr %19, align 4, !dbg !1028
  %21 = tail call float @Port_atan2f(float noundef %18, float noundef %20) #7, !dbg !1029
  store float %21, ptr %16, align 4, !dbg !1030
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1031
  %23 = load float, ptr %22, align 4, !dbg !1031
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1032
  %25 = load float, ptr %24, align 4, !dbg !1032
  %26 = tail call float @Port_atan2f(float noundef %23, float noundef %25) #7, !dbg !1033
  br label %39, !dbg !1034

27:                                               ; preds = %14
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1035
  %29 = load float, ptr %28, align 4, !dbg !1035
  %30 = load float, ptr %1, align 4, !dbg !1037
  %31 = tail call float @Port_atan2f(float noundef %29, float noundef %30) #7, !dbg !1038
  store float %31, ptr %16, align 4, !dbg !1039
  br label %39

32:                                               ; preds = %2
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1040
  %34 = load float, ptr %33, align 4, !dbg !1040
  %35 = load float, ptr %1, align 4, !dbg !1042
  %36 = tail call float @Port_atan2f(float noundef %34, float noundef %35) #7, !dbg !1043
  %37 = fneg float %36, !dbg !1044
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1045
  store float %37, ptr %38, align 4, !dbg !1046
  br label %39

39:                                               ; preds = %17, %27, %32
  %40 = phi float [ %26, %17 ], [ 0.000000e+00, %27 ], [ 0.000000e+00, %32 ]
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1047
  store float %40, ptr %41, align 4, !dbg !1047
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1048
  store float 0.000000e+00, ptr %42, align 4, !dbg !1049
  ret void, !dbg !1050
}

; Function Attrs: noimplicitfloat
declare !dbg !1051 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1052 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_ToEuler(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !1055 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !1062
    #dbg_assign(i1 poison, !1061, !DIExpression(), !1062, ptr %3, !DIExpression(), !1063)
    #dbg_value(ptr %0, !1059, !DIExpression(), !1063)
    #dbg_value(ptr %1, !1060, !DIExpression(), !1063)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1064
  call void @Quat_ToMtx(ptr noundef nonnull %3, ptr noundef %1) #9, !dbg !1065
  call void @Mtx_ToEuler(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !1066
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1067
  ret void, !dbg !1068
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Quat_FromMtx(ptr noundef writeonly captures(none) initializes((0, 8)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !1069 {
    #dbg_value(ptr %0, !1073, !DIExpression(), !1077)
    #dbg_value(ptr %1, !1074, !DIExpression(), !1077)
  %3 = load float, ptr %1, align 4, !dbg !1078
  %4 = fadd float %3, 1.000000e+00, !dbg !1079
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1080
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1080
  %7 = load float, ptr %6, align 4, !dbg !1080
  %8 = fadd float %4, %7, !dbg !1081
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1082
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1082
  %11 = load float, ptr %10, align 4, !dbg !1082
  %12 = fadd float %8, %11, !dbg !1083
    #dbg_value(float %12, !1075, !DIExpression(), !1077)
  %13 = fcmp ogt float %12, 0x3F1A36E2E0000000, !dbg !1084
  br i1 %13, label %14, label %36, !dbg !1086

14:                                               ; preds = %2
  %15 = tail call float @Port_sqrtf(float noundef %12) #7, !dbg !1087
  %16 = fdiv float 5.000000e-01, %15, !dbg !1089
    #dbg_value(float %16, !1076, !DIExpression(), !1077)
  %17 = fdiv float 2.500000e-01, %16, !dbg !1090
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1091
  store float %17, ptr %18, align 4, !dbg !1092
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1093
  %20 = load float, ptr %19, align 4, !dbg !1093
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1094
  %22 = load float, ptr %21, align 4, !dbg !1094
  %23 = fsub float %20, %22, !dbg !1095
  %24 = fmul float %16, %23, !dbg !1096
  store float %24, ptr %0, align 4, !dbg !1097
  %25 = load float, ptr %9, align 4, !dbg !1098
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1099
  %27 = load float, ptr %26, align 4, !dbg !1099
  %28 = fsub float %25, %27, !dbg !1100
  %29 = fmul float %16, %28, !dbg !1101
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1102
  store float %29, ptr %30, align 4, !dbg !1103
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1104
  %32 = load float, ptr %31, align 4, !dbg !1104
  %33 = load float, ptr %5, align 4, !dbg !1105
  %34 = fsub float %32, %33, !dbg !1106
  %35 = fmul float %16, %34, !dbg !1107
  br label %115, !dbg !1108

36:                                               ; preds = %2
  %37 = fcmp ogt float %3, %7, !dbg !1109
  %38 = fcmp ogt float %3, %11
  %39 = and i1 %37, %38, !dbg !1111
  br i1 %39, label %40, label %64, !dbg !1111

40:                                               ; preds = %36
  %41 = fsub float %4, %7, !dbg !1112
  %42 = fsub float %41, %11, !dbg !1114
  %43 = tail call float @Port_sqrtf(float noundef %42) #7, !dbg !1115
  %44 = fmul float %43, 2.000000e+00, !dbg !1116
    #dbg_value(float %44, !1076, !DIExpression(), !1077)
  %45 = fmul float %44, 2.500000e-01, !dbg !1117
  store float %45, ptr %0, align 4, !dbg !1118
  %46 = load float, ptr %5, align 4, !dbg !1119
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1120
  %48 = load float, ptr %47, align 4, !dbg !1120
  %49 = fadd float %46, %48, !dbg !1121
  %50 = fdiv float %49, %44, !dbg !1122
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1123
  store float %50, ptr %51, align 4, !dbg !1124
  %52 = load float, ptr %9, align 4, !dbg !1125
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1126
  %54 = load float, ptr %53, align 4, !dbg !1126
  %55 = fadd float %52, %54, !dbg !1127
  %56 = fdiv float %55, %44, !dbg !1128
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1129
  store float %56, ptr %57, align 4, !dbg !1130
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1131
  %59 = load float, ptr %58, align 4, !dbg !1131
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1132
  %61 = load float, ptr %60, align 4, !dbg !1132
  %62 = fsub float %59, %61, !dbg !1133
  %63 = fdiv float %62, %44, !dbg !1134
  br label %115, !dbg !1135

64:                                               ; preds = %36
  %65 = fcmp ogt float %7, %11, !dbg !1136
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1138
  br i1 %65, label %67, label %91, !dbg !1139

67:                                               ; preds = %64
  %68 = fadd float %7, 1.000000e+00, !dbg !1140
  %69 = fsub float %68, %3, !dbg !1142
  %70 = fsub float %69, %11, !dbg !1143
  %71 = tail call float @Port_sqrtf(float noundef %70) #7, !dbg !1144
  %72 = fmul float %71, 2.000000e+00, !dbg !1145
    #dbg_value(float %72, !1076, !DIExpression(), !1077)
  %73 = load float, ptr %5, align 4, !dbg !1146
  %74 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1147
  %75 = load float, ptr %74, align 4, !dbg !1147
  %76 = fadd float %73, %75, !dbg !1148
  %77 = fdiv float %76, %72, !dbg !1149
  store float %77, ptr %0, align 4, !dbg !1150
  %78 = fmul float %72, 2.500000e-01, !dbg !1151
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1152
  store float %78, ptr %79, align 4, !dbg !1153
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1154
  %81 = load float, ptr %80, align 4, !dbg !1154
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1155
  %83 = load float, ptr %82, align 4, !dbg !1155
  %84 = fadd float %81, %83, !dbg !1156
  %85 = fdiv float %84, %72, !dbg !1157
  store float %85, ptr %66, align 4, !dbg !1158
  %86 = load float, ptr %9, align 4, !dbg !1159
  %87 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1160
  %88 = load float, ptr %87, align 4, !dbg !1160
  %89 = fsub float %86, %88, !dbg !1161
  %90 = fdiv float %89, %72, !dbg !1162
  br label %115, !dbg !1163

91:                                               ; preds = %64
  %92 = fadd float %11, 1.000000e+00, !dbg !1164
  %93 = fsub float %92, %3, !dbg !1166
  %94 = fsub float %93, %7, !dbg !1167
  %95 = tail call float @Port_sqrtf(float noundef %94) #7, !dbg !1168
  %96 = fmul float %95, 2.000000e+00, !dbg !1169
    #dbg_value(float %96, !1076, !DIExpression(), !1077)
  %97 = load float, ptr %9, align 4, !dbg !1170
  %98 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1171
  %99 = load float, ptr %98, align 4, !dbg !1171
  %100 = fadd float %97, %99, !dbg !1172
  %101 = fdiv float %100, %96, !dbg !1173
  store float %101, ptr %0, align 4, !dbg !1174
  %102 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1175
  %103 = load float, ptr %102, align 4, !dbg !1175
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1176
  %105 = load float, ptr %104, align 4, !dbg !1176
  %106 = fadd float %103, %105, !dbg !1177
  %107 = fdiv float %106, %96, !dbg !1178
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1179
  store float %107, ptr %108, align 4, !dbg !1180
  %109 = fmul float %96, 2.500000e-01, !dbg !1181
  store float %109, ptr %66, align 4, !dbg !1182
  %110 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1183
  %111 = load float, ptr %110, align 4, !dbg !1183
  %112 = load float, ptr %5, align 4, !dbg !1184
  %113 = fsub float %111, %112, !dbg !1185
  %114 = fdiv float %113, %96, !dbg !1186
  br label %115

115:                                              ; preds = %40, %91, %67, %14
  %116 = phi i64 [ 12, %40 ], [ 12, %91 ], [ 12, %67 ], [ 8, %14 ]
  %117 = phi float [ %63, %40 ], [ %114, %91 ], [ %90, %67 ], [ %35, %14 ]
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 %116, !dbg !1187
  store float %117, ptr %118, align 4, !dbg !1187
  ret void, !dbg !1188
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #6

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!8, !9, !10, !11, !12, !13, !14}
!llvm.ident = !{!15}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/math3d.c", directory: "/src")
!2 = !{!3, !6}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !7)
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!15 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!16 = distinct !DISubprogram(name: "Vec3_Hermite", scope: !17, file: !17, line: 19, type: !18, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !30, keyInstructions: true)
!17 = !DIFile(filename: "src/sys/math3d.c", directory: "/src")
!18 = !DISubroutineType(types: !19)
!19 = !{null, !20, !20, !20, !20, !20, !26}
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !22, line: 13, baseType: !23)
!22 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !22, line: 8, size: 128, elements: !24)
!24 = !{!25, !27, !28, !29}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !23, file: !22, line: 9, baseType: !26, size: 32)
!26 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !23, file: !22, line: 10, baseType: !26, size: 32, offset: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !23, file: !22, line: 11, baseType: !26, size: 32, offset: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !23, file: !22, line: 12, baseType: !26, size: 32, offset: 96)
!30 = !{!31, !32, !33, !34, !35, !36, !37, !38, !39, !40}
!31 = !DILocalVariable(name: "out", arg: 1, scope: !16, file: !17, line: 19, type: !20)
!32 = !DILocalVariable(name: "p0", arg: 2, scope: !16, file: !17, line: 19, type: !20)
!33 = !DILocalVariable(name: "p1", arg: 3, scope: !16, file: !17, line: 19, type: !20)
!34 = !DILocalVariable(name: "t0", arg: 4, scope: !16, file: !17, line: 19, type: !20)
!35 = !DILocalVariable(name: "t1", arg: 5, scope: !16, file: !17, line: 19, type: !20)
!36 = !DILocalVariable(name: "t", arg: 6, scope: !16, file: !17, line: 19, type: !26)
!37 = !DILocalVariable(name: "h0", scope: !16, file: !17, line: 20, type: !26)
!38 = !DILocalVariable(name: "h1", scope: !16, file: !17, line: 21, type: !26)
!39 = !DILocalVariable(name: "h2", scope: !16, file: !17, line: 22, type: !26)
!40 = !DILocalVariable(name: "h3", scope: !16, file: !17, line: 23, type: !26)
!41 = !DILocation(line: 0, scope: !16)
!42 = !DILocation(line: 20, column: 19, scope: !16)
!43 = !DILocation(line: 20, column: 36, scope: !16)
!44 = !DILocation(line: 20, column: 75, scope: !16)
!45 = !DILocation(line: 20, column: 79, scope: !16)
!46 = !DILocation(line: 20, column: 58, scope: !16, atomGroup: 1, atomRank: 2)
!47 = !DILocation(line: 21, column: 18, scope: !16)
!48 = !DILocation(line: 21, column: 39, scope: !16)
!49 = !DILocation(line: 21, column: 22, scope: !16, atomGroup: 2, atomRank: 2)
!50 = !DILocation(line: 22, column: 31, scope: !16)
!51 = !DILocation(line: 22, column: 36, scope: !16)
!52 = !DILocation(line: 22, column: 58, scope: !16, atomGroup: 3, atomRank: 2)
!53 = !DILocation(line: 23, column: 36, scope: !16)
!54 = !DILocation(line: 23, column: 40, scope: !16, atomGroup: 4, atomRank: 2)
!55 = !DILocation(line: 25, column: 23, scope: !16)
!56 = !DILocation(line: 25, column: 17, scope: !16)
!57 = !DILocation(line: 25, column: 36, scope: !16)
!58 = !DILocation(line: 25, column: 30, scope: !16)
!59 = !DILocation(line: 25, column: 25, scope: !16)
!60 = !DILocation(line: 25, column: 49, scope: !16)
!61 = !DILocation(line: 25, column: 43, scope: !16)
!62 = !DILocation(line: 25, column: 38, scope: !16)
!63 = !DILocation(line: 25, column: 62, scope: !16)
!64 = !DILocation(line: 25, column: 56, scope: !16)
!65 = !DILocation(line: 25, column: 51, scope: !16, atomGroup: 5, atomRank: 2)
!66 = !DILocation(line: 25, column: 12, scope: !16, atomGroup: 5, atomRank: 1)
!67 = !DILocation(line: 26, column: 23, scope: !16)
!68 = !DILocation(line: 26, column: 17, scope: !16)
!69 = !DILocation(line: 26, column: 36, scope: !16)
!70 = !DILocation(line: 26, column: 30, scope: !16)
!71 = !DILocation(line: 26, column: 25, scope: !16)
!72 = !DILocation(line: 26, column: 49, scope: !16)
!73 = !DILocation(line: 26, column: 43, scope: !16)
!74 = !DILocation(line: 26, column: 38, scope: !16)
!75 = !DILocation(line: 26, column: 62, scope: !16)
!76 = !DILocation(line: 26, column: 56, scope: !16)
!77 = !DILocation(line: 26, column: 51, scope: !16, atomGroup: 6, atomRank: 2)
!78 = !DILocation(line: 26, column: 10, scope: !16)
!79 = !DILocation(line: 26, column: 12, scope: !16, atomGroup: 6, atomRank: 1)
!80 = !DILocation(line: 27, column: 23, scope: !16)
!81 = !DILocation(line: 27, column: 17, scope: !16)
!82 = !DILocation(line: 27, column: 36, scope: !16)
!83 = !DILocation(line: 27, column: 30, scope: !16)
!84 = !DILocation(line: 27, column: 25, scope: !16)
!85 = !DILocation(line: 27, column: 49, scope: !16)
!86 = !DILocation(line: 27, column: 43, scope: !16)
!87 = !DILocation(line: 27, column: 38, scope: !16)
!88 = !DILocation(line: 27, column: 62, scope: !16)
!89 = !DILocation(line: 27, column: 56, scope: !16)
!90 = !DILocation(line: 27, column: 51, scope: !16, atomGroup: 7, atomRank: 2)
!91 = !DILocation(line: 27, column: 10, scope: !16)
!92 = !DILocation(line: 27, column: 12, scope: !16, atomGroup: 7, atomRank: 1)
!93 = !DILocation(line: 28, column: 1, scope: !16, atomGroup: 8, atomRank: 1)
!94 = distinct !DISubprogram(name: "Quat_SetIdentity", scope: !17, file: !17, line: 31, type: !95, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !105, keyInstructions: true)
!95 = !DISubroutineType(types: !96)
!96 = !{null, !97}
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 64)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "Quat", file: !22, line: 21, baseType: !99)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Quat", file: !22, line: 16, size: 128, elements: !100)
!100 = !{!101, !102, !103, !104}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !99, file: !22, line: 17, baseType: !26, size: 32)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !99, file: !22, line: 18, baseType: !26, size: 32, offset: 32)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !99, file: !22, line: 19, baseType: !26, size: 32, offset: 64)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !99, file: !22, line: 20, baseType: !26, size: 32, offset: 96)
!105 = !{!106}
!106 = !DILocalVariable(name: "q", arg: 1, scope: !94, file: !17, line: 31, type: !97)
!107 = !DILocation(line: 0, scope: !94)
!108 = !DILocation(line: 32, column: 10, scope: !94, atomGroup: 1, atomRank: 1)
!109 = !DILocation(line: 33, column: 8, scope: !94)
!110 = !DILocation(line: 33, column: 10, scope: !94, atomGroup: 2, atomRank: 1)
!111 = !DILocation(line: 34, column: 8, scope: !94)
!112 = !DILocation(line: 34, column: 10, scope: !94, atomGroup: 3, atomRank: 1)
!113 = !DILocation(line: 35, column: 8, scope: !94)
!114 = !DILocation(line: 35, column: 10, scope: !94, atomGroup: 4, atomRank: 1)
!115 = !DILocation(line: 36, column: 1, scope: !94, atomGroup: 5, atomRank: 1)
!116 = distinct !DISubprogram(name: "Quat_FromAxisAngle", scope: !17, file: !17, line: 39, type: !117, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !119, keyInstructions: true)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !97, !26, !26, !26, !26}
!119 = !{!120, !121, !122, !123, !124, !125, !126, !129, !130}
!120 = !DILocalVariable(name: "out", arg: 1, scope: !116, file: !17, line: 39, type: !97)
!121 = !DILocalVariable(name: "x", arg: 2, scope: !116, file: !17, line: 39, type: !26)
!122 = !DILocalVariable(name: "y", arg: 3, scope: !116, file: !17, line: 39, type: !26)
!123 = !DILocalVariable(name: "z", arg: 4, scope: !116, file: !17, line: 39, type: !26)
!124 = !DILocalVariable(name: "angle", arg: 5, scope: !116, file: !17, line: 39, type: !26)
!125 = !DILocalVariable(name: "len", scope: !116, file: !17, line: 40, type: !26)
!126 = !DILocalVariable(name: "half", scope: !127, file: !17, line: 43, type: !26)
!127 = distinct !DILexicalBlock(scope: !128, file: !17, line: 42, column: 30)
!128 = distinct !DILexicalBlock(scope: !116, file: !17, line: 42, column: 9)
!129 = !DILocalVariable(name: "s", scope: !127, file: !17, line: 44, type: !26)
!130 = !DILocalVariable(name: "inv", scope: !127, file: !17, line: 45, type: !26)
!131 = !DILocation(line: 0, scope: !116)
!132 = !DILocation(line: 40, column: 30, scope: !116)
!133 = !DILocation(line: 40, column: 38, scope: !116)
!134 = !DILocation(line: 40, column: 34, scope: !116)
!135 = !DILocation(line: 40, column: 46, scope: !116)
!136 = !DILocation(line: 40, column: 42, scope: !116)
!137 = !DILocation(line: 40, column: 17, scope: !116, atomGroup: 1, atomRank: 2)
!138 = !DILocation(line: 42, column: 13, scope: !128, atomGroup: 2, atomRank: 2)
!139 = !DILocation(line: 42, column: 13, scope: !128, atomGroup: 2, atomRank: 1)
!140 = !DILocation(line: 43, column: 28, scope: !127, atomGroup: 3, atomRank: 2)
!141 = !DILocation(line: 0, scope: !127)
!142 = !DILocation(line: 44, column: 19, scope: !127, atomGroup: 4, atomRank: 2)
!143 = !DILocation(line: 45, column: 35, scope: !127, atomGroup: 5, atomRank: 2)
!144 = !DILocation(line: 47, column: 20, scope: !127)
!145 = !DILocation(line: 47, column: 26, scope: !127, atomGroup: 6, atomRank: 2)
!146 = !DILocation(line: 47, column: 16, scope: !127, atomGroup: 6, atomRank: 1)
!147 = !DILocation(line: 48, column: 20, scope: !127)
!148 = !DILocation(line: 48, column: 26, scope: !127, atomGroup: 7, atomRank: 2)
!149 = !DILocation(line: 48, column: 14, scope: !127)
!150 = !DILocation(line: 48, column: 16, scope: !127, atomGroup: 7, atomRank: 1)
!151 = !DILocation(line: 49, column: 20, scope: !127)
!152 = !DILocation(line: 49, column: 26, scope: !127, atomGroup: 8, atomRank: 2)
!153 = !DILocation(line: 49, column: 14, scope: !127)
!154 = !DILocation(line: 49, column: 16, scope: !127, atomGroup: 8, atomRank: 1)
!155 = !DILocation(line: 50, column: 18, scope: !127, atomGroup: 9, atomRank: 2)
!156 = !DILocation(line: 51, column: 5, scope: !127)
!157 = !DILocation(line: 52, column: 16, scope: !158, atomGroup: 10, atomRank: 1)
!158 = distinct !DILexicalBlock(scope: !128, file: !17, line: 51, column: 12)
!159 = !DILocation(line: 53, column: 14, scope: !158)
!160 = !DILocation(line: 53, column: 16, scope: !158, atomGroup: 11, atomRank: 1)
!161 = !DILocation(line: 54, column: 14, scope: !158)
!162 = !DILocation(line: 54, column: 16, scope: !158, atomGroup: 12, atomRank: 1)
!163 = !DILocation(line: 0, scope: !128)
!164 = !DILocation(line: 57, column: 1, scope: !116, atomGroup: 14, atomRank: 1)
!165 = !DISubprogram(name: "Port_sqrtf", scope: !17, file: !17, line: 4, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!166 = !DISubroutineType(types: !167)
!167 = !{!26, !26}
!168 = !DISubprogram(name: "Port_sinf", scope: !17, file: !17, line: 6, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!169 = !DISubprogram(name: "Port_cosf", scope: !17, file: !17, line: 7, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!170 = distinct !DISubprogram(name: "Quat_FromVectors", scope: !17, file: !17, line: 60, type: !171, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !173, keyInstructions: true)
!171 = !DISubroutineType(types: !172)
!172 = !{null, !97, !20, !20, !26}
!173 = !{!174, !175, !176, !177, !178, !179, !180, !181, !182}
!174 = !DILocalVariable(name: "out", arg: 1, scope: !170, file: !17, line: 60, type: !97)
!175 = !DILocalVariable(name: "from", arg: 2, scope: !170, file: !17, line: 60, type: !20)
!176 = !DILocalVariable(name: "to", arg: 3, scope: !170, file: !17, line: 60, type: !20)
!177 = !DILocalVariable(name: "t", arg: 4, scope: !170, file: !17, line: 60, type: !26)
!178 = !DILocalVariable(name: "a", scope: !170, file: !17, line: 61, type: !21)
!179 = !DILocalVariable(name: "b", scope: !170, file: !17, line: 62, type: !21)
!180 = !DILocalVariable(name: "axis", scope: !170, file: !17, line: 63, type: !21)
!181 = !DILocalVariable(name: "s", scope: !170, file: !17, line: 64, type: !26)
!182 = !DILocalVariable(name: "inv", scope: !170, file: !17, line: 65, type: !26)
!183 = distinct !DIAssignID()
!184 = !DILocation(line: 0, scope: !170)
!185 = distinct !DIAssignID()
!186 = distinct !DIAssignID()
!187 = !DILocation(line: 61, column: 5, scope: !170)
!188 = !DILocation(line: 62, column: 5, scope: !170)
!189 = !DILocation(line: 63, column: 5, scope: !170)
!190 = !DILocation(line: 67, column: 5, scope: !170)
!191 = !DILocation(line: 68, column: 5, scope: !170)
!192 = !DILocation(line: 69, column: 5, scope: !170)
!193 = !DILocation(line: 70, column: 21, scope: !170)
!194 = !DILocation(line: 70, column: 38, scope: !170)
!195 = !DILocation(line: 70, column: 55, scope: !170)
!196 = !DILocation(line: 70, column: 9, scope: !170, atomGroup: 1, atomRank: 2)
!197 = !DILocation(line: 71, column: 25, scope: !170, atomGroup: 2, atomRank: 2)
!198 = !DILocation(line: 72, column: 19, scope: !170)
!199 = !DILocation(line: 72, column: 21, scope: !170, atomGroup: 3, atomRank: 2)
!200 = !DILocation(line: 72, column: 12, scope: !170, atomGroup: 3, atomRank: 1)
!201 = !DILocation(line: 73, column: 19, scope: !170)
!202 = !DILocation(line: 73, column: 21, scope: !170, atomGroup: 4, atomRank: 2)
!203 = !DILocation(line: 73, column: 10, scope: !170)
!204 = !DILocation(line: 73, column: 12, scope: !170, atomGroup: 4, atomRank: 1)
!205 = !DILocation(line: 74, column: 19, scope: !170)
!206 = !DILocation(line: 74, column: 21, scope: !170, atomGroup: 5, atomRank: 2)
!207 = !DILocation(line: 74, column: 10, scope: !170)
!208 = !DILocation(line: 74, column: 12, scope: !170, atomGroup: 5, atomRank: 1)
!209 = !DILocation(line: 75, column: 16, scope: !170, atomGroup: 6, atomRank: 2)
!210 = !DILocation(line: 75, column: 10, scope: !170)
!211 = !DILocation(line: 75, column: 12, scope: !170, atomGroup: 6, atomRank: 1)
!212 = !DILocation(line: 76, column: 11, scope: !213, atomGroup: 7, atomRank: 2)
!213 = distinct !DILexicalBlock(scope: !170, file: !17, line: 76, column: 9)
!214 = !DILocation(line: 76, column: 11, scope: !213, atomGroup: 7, atomRank: 1)
!215 = !DILocation(line: 77, column: 9, scope: !216)
!216 = distinct !DILexicalBlock(scope: !213, file: !17, line: 76, column: 29)
!217 = !DILocation(line: 78, column: 5, scope: !216)
!218 = !DILocation(line: 79, column: 1, scope: !170)
!219 = !DILocation(line: 79, column: 1, scope: !170, atomGroup: 8, atomRank: 1)
!220 = !DISubprogram(name: "Vec3_Normalize", scope: !17, file: !17, line: 13, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!221 = !DISubroutineType(types: !222)
!222 = !{null, !20, !20}
!223 = !DISubprogram(name: "Vec3_Cross", scope: !17, file: !17, line: 14, type: !224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!224 = !DISubroutineType(types: !225)
!225 = !{null, !20, !20, !20}
!226 = !DISubprogram(name: "Vec3_Dot", scope: !17, file: !17, line: 15, type: !227, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!227 = !DISubroutineType(types: !228)
!228 = !{!26, !20, !20}
!229 = distinct !DISubprogram(name: "Quat_SlerpIdentity", scope: !17, file: !17, line: 92, type: !230, scopeLine: 92, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !232, keyInstructions: true)
!230 = !DISubroutineType(types: !231)
!231 = !{null, !97, !97, !26}
!232 = !{!233, !234, !235, !236, !237, !238, !239, !242, !243}
!233 = !DILocalVariable(name: "out", arg: 1, scope: !229, file: !17, line: 92, type: !97)
!234 = !DILocalVariable(name: "q", arg: 2, scope: !229, file: !17, line: 92, type: !97)
!235 = !DILocalVariable(name: "t", arg: 3, scope: !229, file: !17, line: 92, type: !26)
!236 = !DILocalVariable(name: "w", scope: !229, file: !17, line: 93, type: !26)
!237 = !DILocalVariable(name: "angle", scope: !229, file: !17, line: 94, type: !26)
!238 = !DILocalVariable(name: "s", scope: !229, file: !17, line: 95, type: !26)
!239 = !DILocalVariable(name: "inv", scope: !240, file: !17, line: 109, type: !26)
!240 = distinct !DILexicalBlock(scope: !241, file: !17, line: 108, column: 12)
!241 = distinct !DILexicalBlock(scope: !229, file: !17, line: 103, column: 9)
!242 = !DILocalVariable(name: "ka", scope: !240, file: !17, line: 110, type: !26)
!243 = !DILocalVariable(name: "kb", scope: !240, file: !17, line: 111, type: !26)
!244 = !DILocation(line: 0, scope: !229)
!245 = !DILocation(line: 97, column: 23, scope: !229)
!246 = !DILocation(line: 97, column: 9, scope: !229, atomGroup: 1, atomRank: 2)
!247 = !DILocation(line: 98, column: 11, scope: !248, atomGroup: 2, atomRank: 2)
!248 = distinct !DILexicalBlock(scope: !229, file: !17, line: 98, column: 9)
!249 = !DILocation(line: 98, column: 11, scope: !248, atomGroup: 2, atomRank: 1)
!250 = !DILocation(line: 101, column: 13, scope: !229, atomGroup: 4, atomRank: 2)
!251 = !DILocation(line: 102, column: 9, scope: !229, atomGroup: 5, atomRank: 2)
!252 = !DILocation(line: 103, column: 11, scope: !241, atomGroup: 6, atomRank: 2)
!253 = !DILocation(line: 103, column: 11, scope: !241, atomGroup: 6, atomRank: 1)
!254 = !DILocation(line: 104, column: 16, scope: !255, atomGroup: 7, atomRank: 1)
!255 = distinct !DILexicalBlock(scope: !241, file: !17, line: 103, column: 28)
!256 = !DILocation(line: 105, column: 14, scope: !255)
!257 = !DILocation(line: 105, column: 16, scope: !255, atomGroup: 8, atomRank: 1)
!258 = !DILocation(line: 106, column: 14, scope: !255)
!259 = !DILocation(line: 106, column: 16, scope: !255, atomGroup: 9, atomRank: 1)
!260 = !DILocation(line: 108, column: 5, scope: !255)
!261 = !DILocation(line: 109, column: 35, scope: !240, atomGroup: 11, atomRank: 2)
!262 = !DILocation(line: 0, scope: !240)
!263 = !DILocation(line: 110, column: 53, scope: !240)
!264 = !DILocation(line: 110, column: 36, scope: !240)
!265 = !DILocation(line: 110, column: 20, scope: !240)
!266 = !DILocation(line: 110, column: 59, scope: !240, atomGroup: 12, atomRank: 2)
!267 = !DILocation(line: 111, column: 36, scope: !240)
!268 = !DILocation(line: 111, column: 20, scope: !240)
!269 = !DILocation(line: 111, column: 41, scope: !240, atomGroup: 13, atomRank: 2)
!270 = !DILocation(line: 113, column: 21, scope: !240)
!271 = !DILocation(line: 113, column: 23, scope: !240, atomGroup: 14, atomRank: 2)
!272 = !DILocation(line: 113, column: 16, scope: !240, atomGroup: 14, atomRank: 1)
!273 = !DILocation(line: 114, column: 21, scope: !240)
!274 = !DILocation(line: 114, column: 23, scope: !240, atomGroup: 15, atomRank: 2)
!275 = !DILocation(line: 114, column: 14, scope: !240)
!276 = !DILocation(line: 114, column: 16, scope: !240, atomGroup: 15, atomRank: 1)
!277 = !DILocation(line: 115, column: 21, scope: !240)
!278 = !DILocation(line: 115, column: 23, scope: !240, atomGroup: 16, atomRank: 2)
!279 = !DILocation(line: 115, column: 14, scope: !240)
!280 = !DILocation(line: 115, column: 16, scope: !240, atomGroup: 16, atomRank: 1)
!281 = !DILocation(line: 116, column: 26, scope: !240)
!282 = !DILocation(line: 116, column: 28, scope: !240)
!283 = !DILocation(line: 116, column: 21, scope: !240, atomGroup: 17, atomRank: 2)
!284 = !DILocation(line: 0, scope: !241)
!285 = !DILocation(line: 118, column: 1, scope: !229, atomGroup: 18, atomRank: 1)
!286 = distinct !DISubprogram(name: "Quat_LengthSq", scope: !17, file: !17, line: 82, type: !287, scopeLine: 82, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !289, keyInstructions: true)
!287 = !DISubroutineType(types: !288)
!288 = !{!26, !97}
!289 = !{!290}
!290 = !DILocalVariable(name: "q", arg: 1, scope: !286, file: !17, line: 82, type: !97)
!291 = !DILocation(line: 0, scope: !286)
!292 = !DILocation(line: 83, column: 15, scope: !286)
!293 = !DILocation(line: 83, column: 17, scope: !286)
!294 = !DILocation(line: 83, column: 29, scope: !286)
!295 = !DILocation(line: 83, column: 31, scope: !286)
!296 = !DILocation(line: 83, column: 24, scope: !286)
!297 = !DILocation(line: 83, column: 43, scope: !286)
!298 = !DILocation(line: 83, column: 45, scope: !286)
!299 = !DILocation(line: 83, column: 38, scope: !286)
!300 = !DILocation(line: 83, column: 57, scope: !286)
!301 = !DILocation(line: 83, column: 59, scope: !286)
!302 = !DILocation(line: 83, column: 52, scope: !286, atomGroup: 1, atomRank: 2)
!303 = !DILocation(line: 83, column: 5, scope: !286, atomGroup: 1, atomRank: 1)
!304 = distinct !DISubprogram(name: "Quat_Length", scope: !17, file: !17, line: 87, type: !287, scopeLine: 87, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !305, keyInstructions: true)
!305 = !{!306}
!306 = !DILocalVariable(name: "q", arg: 1, scope: !304, file: !17, line: 87, type: !97)
!307 = !DILocation(line: 0, scope: !304)
!308 = !DILocation(line: 0, scope: !286, inlinedAt: !309)
!309 = distinct !DILocation(line: 88, column: 23, scope: !304)
!310 = !DILocation(line: 83, column: 15, scope: !286, inlinedAt: !309)
!311 = !DILocation(line: 83, column: 17, scope: !286, inlinedAt: !309)
!312 = !DILocation(line: 83, column: 29, scope: !286, inlinedAt: !309)
!313 = !DILocation(line: 83, column: 31, scope: !286, inlinedAt: !309)
!314 = !DILocation(line: 83, column: 24, scope: !286, inlinedAt: !309)
!315 = !DILocation(line: 83, column: 43, scope: !286, inlinedAt: !309)
!316 = !DILocation(line: 83, column: 45, scope: !286, inlinedAt: !309)
!317 = !DILocation(line: 83, column: 38, scope: !286, inlinedAt: !309)
!318 = !DILocation(line: 83, column: 57, scope: !286, inlinedAt: !309)
!319 = !DILocation(line: 83, column: 59, scope: !286, inlinedAt: !309)
!320 = !DILocation(line: 83, column: 52, scope: !286, inlinedAt: !309, atomGroup: 1, atomRank: 2)
!321 = !DILocation(line: 88, column: 12, scope: !304, atomGroup: 1, atomRank: 2)
!322 = !DILocation(line: 88, column: 5, scope: !304, atomGroup: 1, atomRank: 1)
!323 = !DISubprogram(name: "Port_fabsf", scope: !17, file: !17, line: 5, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!324 = !DISubprogram(name: "Mathf_Acos", scope: !17, file: !17, line: 9, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!325 = distinct !DISubprogram(name: "Quat_GetAngle", scope: !17, file: !17, line: 121, type: !287, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !326, keyInstructions: true)
!326 = !{!327, !328}
!327 = !DILocalVariable(name: "q", arg: 1, scope: !325, file: !17, line: 121, type: !97)
!328 = !DILocalVariable(name: "w", scope: !325, file: !17, line: 122, type: !26)
!329 = !DILocation(line: 0, scope: !325)
!330 = !DILocation(line: 122, column: 18, scope: !325)
!331 = !DILocation(line: 122, column: 18, scope: !325, atomGroup: 1, atomRank: 2)
!332 = !DILocation(line: 124, column: 11, scope: !333, atomGroup: 2, atomRank: 2)
!333 = distinct !DILexicalBlock(scope: !325, file: !17, line: 124, column: 9)
!334 = !DILocation(line: 124, column: 11, scope: !333, atomGroup: 2, atomRank: 1)
!335 = !DILocation(line: 127, column: 11, scope: !336, atomGroup: 4, atomRank: 2)
!336 = distinct !DILexicalBlock(scope: !325, file: !17, line: 127, column: 9)
!337 = !DILocation(line: 127, column: 11, scope: !336, atomGroup: 4, atomRank: 1)
!338 = !DILocation(line: 130, column: 12, scope: !325)
!339 = !DILocation(line: 130, column: 26, scope: !325, atomGroup: 7, atomRank: 2)
!340 = !DILocation(line: 130, column: 5, scope: !325, atomGroup: 7, atomRank: 1)
!341 = distinct !DISubprogram(name: "Quat_Conjugate", scope: !17, file: !17, line: 134, type: !342, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !344, keyInstructions: true)
!342 = !DISubroutineType(types: !343)
!343 = !{null, !97, !97}
!344 = !{!345, !346}
!345 = !DILocalVariable(name: "out", arg: 1, scope: !341, file: !17, line: 134, type: !97)
!346 = !DILocalVariable(name: "q", arg: 2, scope: !341, file: !17, line: 134, type: !97)
!347 = !DILocation(line: 0, scope: !341)
!348 = !DILocation(line: 135, column: 18, scope: !341)
!349 = !DILocation(line: 135, column: 14, scope: !341, atomGroup: 1, atomRank: 2)
!350 = !DILocation(line: 135, column: 12, scope: !341, atomGroup: 1, atomRank: 1)
!351 = !DILocation(line: 136, column: 18, scope: !341)
!352 = !DILocation(line: 136, column: 14, scope: !341, atomGroup: 2, atomRank: 2)
!353 = !DILocation(line: 136, column: 10, scope: !341)
!354 = !DILocation(line: 136, column: 12, scope: !341, atomGroup: 2, atomRank: 1)
!355 = !DILocation(line: 137, column: 18, scope: !341)
!356 = !DILocation(line: 137, column: 14, scope: !341, atomGroup: 3, atomRank: 2)
!357 = !DILocation(line: 137, column: 10, scope: !341)
!358 = !DILocation(line: 137, column: 12, scope: !341, atomGroup: 3, atomRank: 1)
!359 = !DILocation(line: 138, column: 17, scope: !341)
!360 = !DILocation(line: 138, column: 17, scope: !341, atomGroup: 4, atomRank: 2)
!361 = !DILocation(line: 138, column: 10, scope: !341)
!362 = !DILocation(line: 138, column: 12, scope: !341, atomGroup: 4, atomRank: 1)
!363 = !DILocation(line: 139, column: 1, scope: !341, atomGroup: 5, atomRank: 1)
!364 = distinct !DISubprogram(name: "Quat_Inverse", scope: !17, file: !17, line: 142, type: !342, scopeLine: 142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !365, keyInstructions: true)
!365 = !{!366, !367, !368}
!366 = !DILocalVariable(name: "out", arg: 1, scope: !364, file: !17, line: 142, type: !97)
!367 = !DILocalVariable(name: "q", arg: 2, scope: !364, file: !17, line: 142, type: !97)
!368 = !DILocalVariable(name: "inv", scope: !364, file: !17, line: 143, type: !26)
!369 = !DILocation(line: 0, scope: !364)
!370 = !DILocation(line: 0, scope: !286, inlinedAt: !371)
!371 = distinct !DILocation(line: 143, column: 33, scope: !364)
!372 = !DILocation(line: 83, column: 15, scope: !286, inlinedAt: !371)
!373 = !DILocation(line: 83, column: 17, scope: !286, inlinedAt: !371)
!374 = !DILocation(line: 83, column: 29, scope: !286, inlinedAt: !371)
!375 = !DILocation(line: 83, column: 31, scope: !286, inlinedAt: !371)
!376 = !DILocation(line: 83, column: 24, scope: !286, inlinedAt: !371)
!377 = !DILocation(line: 83, column: 43, scope: !286, inlinedAt: !371)
!378 = !DILocation(line: 83, column: 45, scope: !286, inlinedAt: !371)
!379 = !DILocation(line: 83, column: 38, scope: !286, inlinedAt: !371)
!380 = !DILocation(line: 83, column: 57, scope: !286, inlinedAt: !371)
!381 = !DILocation(line: 83, column: 59, scope: !286, inlinedAt: !371)
!382 = !DILocation(line: 83, column: 52, scope: !286, inlinedAt: !371, atomGroup: 1, atomRank: 2)
!383 = !DILocation(line: 143, column: 31, scope: !364, atomGroup: 1, atomRank: 2)
!384 = !DILocation(line: 145, column: 14, scope: !364)
!385 = !DILocation(line: 145, column: 20, scope: !364, atomGroup: 2, atomRank: 2)
!386 = !DILocation(line: 145, column: 12, scope: !364, atomGroup: 2, atomRank: 1)
!387 = !DILocation(line: 146, column: 18, scope: !364)
!388 = !DILocation(line: 146, column: 14, scope: !364)
!389 = !DILocation(line: 146, column: 20, scope: !364, atomGroup: 3, atomRank: 2)
!390 = !DILocation(line: 146, column: 10, scope: !364)
!391 = !DILocation(line: 146, column: 12, scope: !364, atomGroup: 3, atomRank: 1)
!392 = !DILocation(line: 147, column: 18, scope: !364)
!393 = !DILocation(line: 147, column: 14, scope: !364)
!394 = !DILocation(line: 147, column: 20, scope: !364, atomGroup: 4, atomRank: 2)
!395 = !DILocation(line: 147, column: 10, scope: !364)
!396 = !DILocation(line: 147, column: 12, scope: !364, atomGroup: 4, atomRank: 1)
!397 = !DILocation(line: 148, column: 17, scope: !364)
!398 = !DILocation(line: 148, column: 19, scope: !364, atomGroup: 5, atomRank: 2)
!399 = !DILocation(line: 148, column: 10, scope: !364)
!400 = !DILocation(line: 148, column: 12, scope: !364, atomGroup: 5, atomRank: 1)
!401 = !DILocation(line: 149, column: 1, scope: !364, atomGroup: 6, atomRank: 1)
!402 = distinct !DISubprogram(name: "Quat_Mul", scope: !17, file: !17, line: 152, type: !403, scopeLine: 152, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !405, keyInstructions: true)
!403 = !DISubroutineType(types: !404)
!404 = !{null, !97, !97, !97}
!405 = !{!406, !407, !408, !409, !410, !411, !412, !413}
!406 = !DILocalVariable(name: "out", arg: 1, scope: !402, file: !17, line: 152, type: !97)
!407 = !DILocalVariable(name: "a", arg: 2, scope: !402, file: !17, line: 152, type: !97)
!408 = !DILocalVariable(name: "b", arg: 3, scope: !402, file: !17, line: 152, type: !97)
!409 = !DILocalVariable(name: "unused", scope: !402, file: !17, line: 153, type: !98)
!410 = !DILocalVariable(name: "x", scope: !402, file: !17, line: 154, type: !26)
!411 = !DILocalVariable(name: "y", scope: !402, file: !17, line: 154, type: !26)
!412 = !DILocalVariable(name: "z", scope: !402, file: !17, line: 154, type: !26)
!413 = !DILocalVariable(name: "w", scope: !402, file: !17, line: 154, type: !26)
!414 = !DILocation(line: 0, scope: !402)
!415 = !DILocation(line: 156, column: 12, scope: !402)
!416 = !DILocation(line: 156, column: 19, scope: !402)
!417 = !DILocation(line: 156, column: 14, scope: !402)
!418 = !DILocation(line: 156, column: 26, scope: !402)
!419 = !DILocation(line: 156, column: 33, scope: !402)
!420 = !DILocation(line: 156, column: 28, scope: !402)
!421 = !DILocation(line: 156, column: 21, scope: !402)
!422 = !DILocation(line: 156, column: 40, scope: !402)
!423 = !DILocation(line: 156, column: 47, scope: !402)
!424 = !DILocation(line: 156, column: 42, scope: !402)
!425 = !DILocation(line: 156, column: 35, scope: !402)
!426 = !DILocation(line: 156, column: 54, scope: !402)
!427 = !DILocation(line: 156, column: 61, scope: !402)
!428 = !DILocation(line: 156, column: 56, scope: !402)
!429 = !DILocation(line: 156, column: 49, scope: !402, atomGroup: 1, atomRank: 2)
!430 = !DILocation(line: 157, column: 14, scope: !402)
!431 = !DILocation(line: 157, column: 28, scope: !402)
!432 = !DILocation(line: 157, column: 21, scope: !402)
!433 = !DILocation(line: 157, column: 42, scope: !402)
!434 = !DILocation(line: 157, column: 35, scope: !402)
!435 = !DILocation(line: 157, column: 56, scope: !402)
!436 = !DILocation(line: 157, column: 49, scope: !402, atomGroup: 2, atomRank: 2)
!437 = !DILocation(line: 158, column: 14, scope: !402)
!438 = !DILocation(line: 158, column: 28, scope: !402)
!439 = !DILocation(line: 158, column: 21, scope: !402)
!440 = !DILocation(line: 158, column: 42, scope: !402)
!441 = !DILocation(line: 158, column: 35, scope: !402)
!442 = !DILocation(line: 158, column: 56, scope: !402)
!443 = !DILocation(line: 158, column: 49, scope: !402, atomGroup: 3, atomRank: 2)
!444 = !DILocation(line: 159, column: 14, scope: !402)
!445 = !DILocation(line: 159, column: 28, scope: !402)
!446 = !DILocation(line: 159, column: 21, scope: !402)
!447 = !DILocation(line: 159, column: 42, scope: !402)
!448 = !DILocation(line: 159, column: 35, scope: !402)
!449 = !DILocation(line: 159, column: 56, scope: !402)
!450 = !DILocation(line: 159, column: 49, scope: !402, atomGroup: 4, atomRank: 2)
!451 = !DILocation(line: 160, column: 12, scope: !402, atomGroup: 5, atomRank: 1)
!452 = !DILocation(line: 161, column: 10, scope: !402)
!453 = !DILocation(line: 161, column: 12, scope: !402, atomGroup: 6, atomRank: 1)
!454 = !DILocation(line: 162, column: 10, scope: !402)
!455 = !DILocation(line: 162, column: 12, scope: !402, atomGroup: 7, atomRank: 1)
!456 = !DILocation(line: 163, column: 10, scope: !402)
!457 = !DILocation(line: 163, column: 12, scope: !402, atomGroup: 8, atomRank: 1)
!458 = !DILocation(line: 164, column: 1, scope: !402, atomGroup: 9, atomRank: 1)
!459 = distinct !DISubprogram(name: "Quat_Slerp", scope: !17, file: !17, line: 172, type: !460, scopeLine: 172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !462, keyInstructions: true)
!460 = !DISubroutineType(types: !461)
!461 = !{null, !97, !97, !97, !26}
!462 = !{!463, !464, !465, !466, !467, !468, !469, !470, !471, !472, !473, !476, !477}
!463 = !DILocalVariable(name: "out", arg: 1, scope: !459, file: !17, line: 172, type: !97)
!464 = !DILocalVariable(name: "a", arg: 2, scope: !459, file: !17, line: 172, type: !97)
!465 = !DILocalVariable(name: "b", arg: 3, scope: !459, file: !17, line: 172, type: !97)
!466 = !DILocalVariable(name: "t", arg: 4, scope: !459, file: !17, line: 172, type: !26)
!467 = !DILocalVariable(name: "qa", scope: !459, file: !17, line: 173, type: !98)
!468 = !DILocalVariable(name: "qb", scope: !459, file: !17, line: 174, type: !98)
!469 = !DILocalVariable(name: "dot", scope: !459, file: !17, line: 175, type: !26)
!470 = !DILocalVariable(name: "c", scope: !459, file: !17, line: 176, type: !26)
!471 = !DILocalVariable(name: "angle", scope: !459, file: !17, line: 177, type: !26)
!472 = !DILocalVariable(name: "s", scope: !459, file: !17, line: 178, type: !26)
!473 = !DILocalVariable(name: "inv", scope: !474, file: !17, line: 203, type: !26)
!474 = distinct !DILexicalBlock(scope: !475, file: !17, line: 202, column: 12)
!475 = distinct !DILexicalBlock(scope: !459, file: !17, line: 197, column: 9)
!476 = !DILocalVariable(name: "ka", scope: !474, file: !17, line: 204, type: !26)
!477 = !DILocalVariable(name: "kb", scope: !474, file: !17, line: 205, type: !26)
!478 = distinct !DIAssignID()
!479 = !DILocation(line: 0, scope: !459)
!480 = distinct !DIAssignID()
!481 = !DILocation(line: 173, column: 5, scope: !459)
!482 = !DILocation(line: 174, column: 5, scope: !459)
!483 = !DILocation(line: 180, column: 5, scope: !459)
!484 = !DILocation(line: 181, column: 5, scope: !459)
!485 = !DILocalVariable(name: "a", arg: 1, scope: !486, file: !17, line: 167, type: !97)
!486 = distinct !DISubprogram(name: "Quat_Dot", scope: !17, file: !17, line: 167, type: !487, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !489, keyInstructions: true)
!487 = !DISubroutineType(types: !488)
!488 = !{!26, !97, !97}
!489 = !{!485, !490}
!490 = !DILocalVariable(name: "b", arg: 2, scope: !486, file: !17, line: 167, type: !97)
!491 = !DILocation(line: 0, scope: !486, inlinedAt: !492)
!492 = distinct !DILocation(line: 182, column: 11, scope: !459)
!493 = !DILocation(line: 168, column: 15, scope: !486, inlinedAt: !492)
!494 = !DILocation(line: 168, column: 22, scope: !486, inlinedAt: !492)
!495 = !DILocation(line: 168, column: 17, scope: !486, inlinedAt: !492)
!496 = !DILocation(line: 168, column: 29, scope: !486, inlinedAt: !492)
!497 = !DILocation(line: 168, column: 36, scope: !486, inlinedAt: !492)
!498 = !DILocation(line: 168, column: 31, scope: !486, inlinedAt: !492)
!499 = !DILocation(line: 168, column: 24, scope: !486, inlinedAt: !492)
!500 = !DILocation(line: 168, column: 43, scope: !486, inlinedAt: !492)
!501 = !DILocation(line: 168, column: 50, scope: !486, inlinedAt: !492)
!502 = !DILocation(line: 168, column: 45, scope: !486, inlinedAt: !492)
!503 = !DILocation(line: 168, column: 38, scope: !486, inlinedAt: !492)
!504 = !DILocation(line: 168, column: 57, scope: !486, inlinedAt: !492)
!505 = !DILocation(line: 168, column: 64, scope: !486, inlinedAt: !492)
!506 = !DILocation(line: 168, column: 59, scope: !486, inlinedAt: !492)
!507 = !DILocation(line: 168, column: 52, scope: !486, inlinedAt: !492, atomGroup: 1, atomRank: 2)
!508 = !DILocation(line: 183, column: 13, scope: !509, atomGroup: 2, atomRank: 2)
!509 = distinct !DILexicalBlock(scope: !459, file: !17, line: 183, column: 9)
!510 = !DILocation(line: 183, column: 13, scope: !509, atomGroup: 2, atomRank: 1)
!511 = !DILocation(line: 184, column: 16, scope: !512, atomGroup: 3, atomRank: 2)
!512 = distinct !DILexicalBlock(scope: !509, file: !17, line: 183, column: 23)
!513 = !DILocation(line: 184, column: 14, scope: !512, atomGroup: 3, atomRank: 1)
!514 = distinct !DIAssignID()
!515 = !DILocation(line: 185, column: 16, scope: !512, atomGroup: 4, atomRank: 2)
!516 = !DILocation(line: 185, column: 14, scope: !512, atomGroup: 4, atomRank: 1)
!517 = distinct !DIAssignID()
!518 = !DILocation(line: 186, column: 16, scope: !512, atomGroup: 5, atomRank: 2)
!519 = !DILocation(line: 186, column: 14, scope: !512, atomGroup: 5, atomRank: 1)
!520 = distinct !DIAssignID()
!521 = !DILocation(line: 187, column: 16, scope: !512, atomGroup: 6, atomRank: 2)
!522 = !DILocation(line: 187, column: 14, scope: !512, atomGroup: 6, atomRank: 1)
!523 = distinct !DIAssignID()
!524 = !DILocation(line: 0, scope: !486, inlinedAt: !525)
!525 = distinct !DILocation(line: 188, column: 13, scope: !512)
!526 = !DILocation(line: 168, column: 31, scope: !486, inlinedAt: !525)
!527 = !DILocation(line: 168, column: 24, scope: !486, inlinedAt: !525)
!528 = !DILocation(line: 168, column: 38, scope: !486, inlinedAt: !525)
!529 = !DILocation(line: 168, column: 52, scope: !486, inlinedAt: !525, atomGroup: 1, atomRank: 2)
!530 = !DILocation(line: 189, column: 5, scope: !512)
!531 = !DILocation(line: 0, scope: !509)
!532 = !DILocation(line: 192, column: 11, scope: !533, atomGroup: 9, atomRank: 2)
!533 = distinct !DILexicalBlock(scope: !459, file: !17, line: 192, column: 9)
!534 = !DILocation(line: 192, column: 11, scope: !533, atomGroup: 9, atomRank: 1)
!535 = !DILocation(line: 195, column: 13, scope: !459, atomGroup: 11, atomRank: 2)
!536 = !DILocation(line: 196, column: 9, scope: !459, atomGroup: 12, atomRank: 2)
!537 = !DILocation(line: 197, column: 11, scope: !475, atomGroup: 13, atomRank: 2)
!538 = !DILocation(line: 197, column: 11, scope: !475, atomGroup: 13, atomRank: 1)
!539 = !DILocation(line: 198, column: 21, scope: !540, atomGroup: 14, atomRank: 2)
!540 = distinct !DILexicalBlock(scope: !475, file: !17, line: 197, column: 28)
!541 = !DILocation(line: 199, column: 21, scope: !540, atomGroup: 15, atomRank: 2)
!542 = !DILocation(line: 200, column: 21, scope: !540, atomGroup: 16, atomRank: 2)
!543 = !DILocation(line: 201, column: 21, scope: !540, atomGroup: 17, atomRank: 2)
!544 = !DILocation(line: 202, column: 5, scope: !540)
!545 = !DILocation(line: 203, column: 35, scope: !474, atomGroup: 18, atomRank: 2)
!546 = !DILocation(line: 0, scope: !474)
!547 = !DILocation(line: 204, column: 53, scope: !474)
!548 = !DILocation(line: 204, column: 36, scope: !474)
!549 = !DILocation(line: 204, column: 20, scope: !474)
!550 = !DILocation(line: 204, column: 59, scope: !474, atomGroup: 19, atomRank: 2)
!551 = !DILocation(line: 205, column: 36, scope: !474)
!552 = !DILocation(line: 205, column: 20, scope: !474)
!553 = !DILocation(line: 205, column: 41, scope: !474, atomGroup: 20, atomRank: 2)
!554 = !DILocation(line: 207, column: 21, scope: !474)
!555 = !DILocation(line: 207, column: 23, scope: !474)
!556 = !DILocation(line: 207, column: 33, scope: !474)
!557 = !DILocation(line: 207, column: 35, scope: !474)
!558 = !DILocation(line: 207, column: 28, scope: !474, atomGroup: 21, atomRank: 2)
!559 = !DILocation(line: 208, column: 21, scope: !474)
!560 = !DILocation(line: 208, column: 23, scope: !474)
!561 = !DILocation(line: 208, column: 33, scope: !474)
!562 = !DILocation(line: 208, column: 35, scope: !474)
!563 = !DILocation(line: 208, column: 28, scope: !474, atomGroup: 22, atomRank: 2)
!564 = !DILocation(line: 209, column: 21, scope: !474)
!565 = !DILocation(line: 209, column: 23, scope: !474)
!566 = !DILocation(line: 209, column: 33, scope: !474)
!567 = !DILocation(line: 209, column: 35, scope: !474)
!568 = !DILocation(line: 209, column: 28, scope: !474, atomGroup: 23, atomRank: 2)
!569 = !DILocation(line: 210, column: 21, scope: !474)
!570 = !DILocation(line: 210, column: 23, scope: !474)
!571 = !DILocation(line: 210, column: 33, scope: !474)
!572 = !DILocation(line: 210, column: 35, scope: !474)
!573 = !DILocation(line: 210, column: 28, scope: !474, atomGroup: 24, atomRank: 2)
!574 = !DILocation(line: 0, scope: !475)
!575 = !DILocation(line: 212, column: 1, scope: !459)
!576 = !DILocation(line: 212, column: 1, scope: !459, atomGroup: 25, atomRank: 1)
!577 = !DISubprogram(name: "Vec4_Copy", scope: !17, file: !17, line: 12, type: !578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!578 = !DISubroutineType(types: !579)
!579 = !{null, !580, !580}
!580 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!581 = distinct !DISubprogram(name: "Quat_ConjugateBy", scope: !17, file: !17, line: 215, type: !403, scopeLine: 215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !582, keyInstructions: true)
!582 = !{!583, !584, !585, !586, !587}
!583 = !DILocalVariable(name: "out", arg: 1, scope: !581, file: !17, line: 215, type: !97)
!584 = !DILocalVariable(name: "q", arg: 2, scope: !581, file: !17, line: 215, type: !97)
!585 = !DILocalVariable(name: "r", arg: 3, scope: !581, file: !17, line: 215, type: !97)
!586 = !DILocalVariable(name: "inv", scope: !581, file: !17, line: 216, type: !98)
!587 = !DILocalVariable(name: "tmp", scope: !581, file: !17, line: 217, type: !98)
!588 = distinct !DIAssignID()
!589 = !DILocation(line: 0, scope: !581)
!590 = distinct !DIAssignID()
!591 = !DILocation(line: 216, column: 5, scope: !581)
!592 = !DILocation(line: 217, column: 5, scope: !581)
!593 = !DILocation(line: 219, column: 5, scope: !581)
!594 = !DILocation(line: 220, column: 5, scope: !581)
!595 = !DILocation(line: 221, column: 5, scope: !581)
!596 = !DILocation(line: 222, column: 18, scope: !581, atomGroup: 1, atomRank: 2)
!597 = !DILocation(line: 222, column: 12, scope: !581, atomGroup: 1, atomRank: 1)
!598 = !DILocation(line: 223, column: 18, scope: !581)
!599 = !DILocation(line: 223, column: 18, scope: !581, atomGroup: 2, atomRank: 2)
!600 = !DILocation(line: 223, column: 10, scope: !581)
!601 = !DILocation(line: 223, column: 12, scope: !581, atomGroup: 2, atomRank: 1)
!602 = !DILocation(line: 224, column: 18, scope: !581)
!603 = !DILocation(line: 224, column: 18, scope: !581, atomGroup: 3, atomRank: 2)
!604 = !DILocation(line: 224, column: 10, scope: !581)
!605 = !DILocation(line: 224, column: 12, scope: !581, atomGroup: 3, atomRank: 1)
!606 = !DILocation(line: 225, column: 18, scope: !581)
!607 = !DILocation(line: 225, column: 18, scope: !581, atomGroup: 4, atomRank: 2)
!608 = !DILocation(line: 225, column: 10, scope: !581)
!609 = !DILocation(line: 225, column: 12, scope: !581, atomGroup: 4, atomRank: 1)
!610 = !DILocation(line: 226, column: 1, scope: !581)
!611 = !DILocation(line: 226, column: 1, scope: !581, atomGroup: 5, atomRank: 1)
!612 = distinct !DISubprogram(name: "Quat_LimitAngle", scope: !17, file: !17, line: 229, type: !230, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !613, keyInstructions: true)
!613 = !{!614, !615, !616}
!614 = !DILocalVariable(name: "out", arg: 1, scope: !612, file: !17, line: 229, type: !97)
!615 = !DILocalVariable(name: "q", arg: 2, scope: !612, file: !17, line: 229, type: !97)
!616 = !DILocalVariable(name: "maxAngle", arg: 3, scope: !612, file: !17, line: 229, type: !26)
!617 = !DILocation(line: 0, scope: !612)
!618 = !DILocation(line: 230, column: 9, scope: !619)
!619 = distinct !DILexicalBlock(scope: !612, file: !17, line: 230, column: 9)
!620 = !DILocation(line: 230, column: 30, scope: !619, atomGroup: 1, atomRank: 2)
!621 = !DILocation(line: 230, column: 30, scope: !619, atomGroup: 1, atomRank: 1)
!622 = !DILocation(line: 231, column: 9, scope: !623)
!623 = distinct !DILexicalBlock(scope: !619, file: !17, line: 230, column: 48)
!624 = !DILocation(line: 232, column: 9, scope: !623, atomGroup: 2, atomRank: 1)
!625 = !DILocation(line: 234, column: 23, scope: !626)
!626 = distinct !DILexicalBlock(scope: !612, file: !17, line: 234, column: 9)
!627 = !DILocation(line: 234, column: 9, scope: !626)
!628 = !DILocation(line: 234, column: 26, scope: !626, atomGroup: 3, atomRank: 2)
!629 = !DILocation(line: 234, column: 26, scope: !626, atomGroup: 3, atomRank: 1)
!630 = !DILocation(line: 235, column: 9, scope: !631)
!631 = distinct !DILexicalBlock(scope: !626, file: !17, line: 234, column: 43)
!632 = !DILocation(line: 236, column: 9, scope: !631, atomGroup: 4, atomRank: 1)
!633 = !DILocation(line: 238, column: 28, scope: !634)
!634 = distinct !DILexicalBlock(scope: !612, file: !17, line: 238, column: 9)
!635 = !DILocation(line: 238, column: 9, scope: !634)
!636 = !DILocation(line: 238, column: 50, scope: !634)
!637 = !DILocation(line: 238, column: 45, scope: !634, atomGroup: 5, atomRank: 2)
!638 = !DILocation(line: 238, column: 45, scope: !634, atomGroup: 5, atomRank: 1)
!639 = !DILocation(line: 239, column: 9, scope: !640)
!640 = distinct !DILexicalBlock(scope: !634, file: !17, line: 238, column: 53)
!641 = !DILocation(line: 240, column: 9, scope: !640, atomGroup: 6, atomRank: 1)
!642 = !DILocation(line: 242, column: 32, scope: !612)
!643 = !DILocation(line: 242, column: 38, scope: !612)
!644 = !DILocation(line: 242, column: 44, scope: !612)
!645 = !DILocation(line: 242, column: 5, scope: !612)
!646 = !DILocation(line: 243, column: 1, scope: !612)
!647 = !DILocation(line: 243, column: 1, scope: !612, atomGroup: 7, atomRank: 1)
!648 = distinct !DISubprogram(name: "Quat_Normalize", scope: !17, file: !17, line: 246, type: !342, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !649, keyInstructions: true)
!649 = !{!650, !651, !652, !653}
!650 = !DILocalVariable(name: "out", arg: 1, scope: !648, file: !17, line: 246, type: !97)
!651 = !DILocalVariable(name: "q", arg: 2, scope: !648, file: !17, line: 246, type: !97)
!652 = !DILocalVariable(name: "tmp", scope: !648, file: !17, line: 247, type: !98)
!653 = !DILocalVariable(name: "inv", scope: !648, file: !17, line: 248, type: !26)
!654 = distinct !DIAssignID()
!655 = !DILocation(line: 0, scope: !648)
!656 = !DILocation(line: 247, column: 5, scope: !648)
!657 = !DILocation(line: 0, scope: !304, inlinedAt: !658)
!658 = distinct !DILocation(line: 248, column: 33, scope: !648)
!659 = !DILocation(line: 0, scope: !286, inlinedAt: !660)
!660 = distinct !DILocation(line: 88, column: 23, scope: !304, inlinedAt: !658)
!661 = !DILocation(line: 83, column: 15, scope: !286, inlinedAt: !660)
!662 = !DILocation(line: 83, column: 17, scope: !286, inlinedAt: !660)
!663 = !DILocation(line: 83, column: 29, scope: !286, inlinedAt: !660)
!664 = !DILocation(line: 83, column: 31, scope: !286, inlinedAt: !660)
!665 = !DILocation(line: 83, column: 24, scope: !286, inlinedAt: !660)
!666 = !DILocation(line: 83, column: 43, scope: !286, inlinedAt: !660)
!667 = !DILocation(line: 83, column: 45, scope: !286, inlinedAt: !660)
!668 = !DILocation(line: 83, column: 38, scope: !286, inlinedAt: !660)
!669 = !DILocation(line: 83, column: 57, scope: !286, inlinedAt: !660)
!670 = !DILocation(line: 83, column: 59, scope: !286, inlinedAt: !660)
!671 = !DILocation(line: 83, column: 52, scope: !286, inlinedAt: !660, atomGroup: 1, atomRank: 2)
!672 = !DILocation(line: 88, column: 12, scope: !304, inlinedAt: !658, atomGroup: 1, atomRank: 2)
!673 = !DILocation(line: 248, column: 31, scope: !648, atomGroup: 1, atomRank: 2)
!674 = !DILocation(line: 250, column: 16, scope: !648)
!675 = !DILocation(line: 250, column: 18, scope: !648, atomGroup: 2, atomRank: 2)
!676 = !DILocation(line: 250, column: 11, scope: !648, atomGroup: 2, atomRank: 1)
!677 = distinct !DIAssignID()
!678 = !DILocation(line: 251, column: 16, scope: !648)
!679 = !DILocation(line: 251, column: 18, scope: !648, atomGroup: 3, atomRank: 2)
!680 = !DILocation(line: 251, column: 9, scope: !648)
!681 = !DILocation(line: 251, column: 11, scope: !648, atomGroup: 3, atomRank: 1)
!682 = distinct !DIAssignID()
!683 = !DILocation(line: 252, column: 16, scope: !648)
!684 = !DILocation(line: 252, column: 18, scope: !648, atomGroup: 4, atomRank: 2)
!685 = !DILocation(line: 252, column: 9, scope: !648)
!686 = !DILocation(line: 252, column: 11, scope: !648, atomGroup: 4, atomRank: 1)
!687 = distinct !DIAssignID()
!688 = !DILocation(line: 253, column: 16, scope: !648)
!689 = !DILocation(line: 253, column: 18, scope: !648, atomGroup: 5, atomRank: 2)
!690 = !DILocation(line: 253, column: 9, scope: !648)
!691 = !DILocation(line: 253, column: 11, scope: !648, atomGroup: 5, atomRank: 1)
!692 = distinct !DIAssignID()
!693 = !DILocation(line: 254, column: 5, scope: !648)
!694 = !DILocation(line: 255, column: 1, scope: !648)
!695 = !DILocation(line: 255, column: 1, scope: !648, atomGroup: 6, atomRank: 1)
!696 = distinct !DISubprogram(name: "Quat_Pack", scope: !17, file: !17, line: 259, type: !697, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !699, keyInstructions: true)
!697 = !DISubroutineType(types: !698)
!698 = !{!3, !97}
!699 = !{!700, !701, !705, !708, !709, !710, !711}
!700 = !DILocalVariable(name: "q", arg: 1, scope: !696, file: !17, line: 259, type: !97)
!701 = !DILocalVariable(name: "v", scope: !696, file: !17, line: 260, type: !702)
!702 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 128, elements: !703)
!703 = !{!704}
!704 = !DISubrange(count: 4)
!705 = !DILocalVariable(name: "largest", scope: !696, file: !17, line: 261, type: !706)
!706 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !707)
!707 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!708 = !DILocalVariable(name: "i", scope: !696, file: !17, line: 262, type: !706)
!709 = !DILocalVariable(name: "best", scope: !696, file: !17, line: 263, type: !26)
!710 = !DILocalVariable(name: "packed", scope: !696, file: !17, line: 264, type: !3)
!711 = !DILocalVariable(name: "n", scope: !712, file: !17, line: 286, type: !706)
!712 = distinct !DILexicalBlock(scope: !713, file: !17, line: 285, column: 29)
!713 = distinct !DILexicalBlock(scope: !696, file: !17, line: 285, column: 5)
!714 = distinct !DIAssignID()
!715 = !DILocation(line: 0, scope: !696)
!716 = !DILocation(line: 260, column: 5, scope: !696)
!717 = !DILocation(line: 266, column: 5, scope: !696)
!718 = !DILocation(line: 268, column: 23, scope: !696)
!719 = !DILocation(line: 268, column: 12, scope: !696, atomGroup: 2, atomRank: 2)
!720 = !DILocation(line: 270, column: 31, scope: !721)
!721 = distinct !DILexicalBlock(scope: !722, file: !17, line: 270, column: 13)
!722 = distinct !DILexicalBlock(scope: !723, file: !17, line: 269, column: 29)
!723 = distinct !DILexicalBlock(scope: !696, file: !17, line: 269, column: 5)
!724 = !DILocation(line: 270, column: 20, scope: !721)
!725 = !DILocation(line: 270, column: 18, scope: !721, atomGroup: 6, atomRank: 2)
!726 = !DILocation(line: 270, column: 18, scope: !721, atomGroup: 6, atomRank: 1)
!727 = !DILocation(line: 271, column: 31, scope: !728)
!728 = distinct !DILexicalBlock(scope: !721, file: !17, line: 270, column: 38)
!729 = !DILocation(line: 271, column: 20, scope: !728, atomGroup: 7, atomRank: 2)
!730 = !DILocation(line: 273, column: 9, scope: !728)
!731 = !DILocation(line: 270, column: 18, scope: !721, atomGroup: 46, atomRank: 2)
!732 = !DILocation(line: 270, column: 18, scope: !721, atomGroup: 46, atomRank: 1)
!733 = !DILocation(line: 271, column: 20, scope: !728, atomGroup: 47, atomRank: 2)
!734 = !DILocation(line: 270, column: 18, scope: !721, atomGroup: 51, atomRank: 2)
!735 = !DILocation(line: 270, column: 18, scope: !721, atomGroup: 51, atomRank: 1)
!736 = !DILocation(line: 271, column: 20, scope: !728, atomGroup: 52, atomRank: 2)
!737 = !DILocation(line: 275, column: 9, scope: !738)
!738 = distinct !DILexicalBlock(scope: !696, file: !17, line: 275, column: 9)
!739 = !DILocation(line: 275, column: 20, scope: !738, atomGroup: 11, atomRank: 2)
!740 = !DILocation(line: 275, column: 20, scope: !738, atomGroup: 11, atomRank: 1)
!741 = !DILocation(line: 276, column: 17, scope: !742)
!742 = distinct !DILexicalBlock(scope: !738, file: !17, line: 275, column: 30)
!743 = !DILocation(line: 276, column: 16, scope: !742, atomGroup: 12, atomRank: 2)
!744 = !DILocation(line: 276, column: 14, scope: !742, atomGroup: 12, atomRank: 1)
!745 = distinct !DIAssignID()
!746 = !DILocation(line: 277, column: 17, scope: !742)
!747 = !DILocation(line: 277, column: 16, scope: !742, atomGroup: 13, atomRank: 2)
!748 = !DILocation(line: 277, column: 14, scope: !742, atomGroup: 13, atomRank: 1)
!749 = distinct !DIAssignID()
!750 = !DILocation(line: 278, column: 17, scope: !742)
!751 = !DILocation(line: 278, column: 16, scope: !742, atomGroup: 14, atomRank: 2)
!752 = !DILocation(line: 278, column: 14, scope: !742, atomGroup: 14, atomRank: 1)
!753 = distinct !DIAssignID()
!754 = !DILocation(line: 279, column: 17, scope: !742)
!755 = !DILocation(line: 279, column: 16, scope: !742, atomGroup: 15, atomRank: 2)
!756 = !DILocation(line: 279, column: 14, scope: !742, atomGroup: 15, atomRank: 1)
!757 = distinct !DIAssignID()
!758 = !DILocation(line: 280, column: 5, scope: !742)
!759 = !DILocation(line: 281, column: 25, scope: !760, atomGroup: 42, atomRank: 1)
!760 = distinct !DILexicalBlock(scope: !696, file: !17, line: 281, column: 5)
!761 = !DILocation(line: 281, column: 5, scope: !696, atomGroup: 43, atomRank: 1)
!762 = !DILocation(line: 286, column: 18, scope: !712)
!763 = !DILocation(line: 286, column: 23, scope: !712)
!764 = !DILocation(line: 286, column: 39, scope: !712)
!765 = !DILocation(line: 286, column: 56, scope: !712, atomGroup: 26, atomRank: 3)
!766 = !DILocation(line: 286, column: 17, scope: !712, atomGroup: 26, atomRank: 2)
!767 = !DILocation(line: 0, scope: !712)
!768 = !DILocation(line: 288, column: 15, scope: !769, atomGroup: 27, atomRank: 1)
!769 = distinct !DILexicalBlock(scope: !712, file: !17, line: 288, column: 13)
!770 = !DILocation(line: 291, column: 15, scope: !771, atomGroup: 29, atomRank: 1)
!771 = distinct !DILexicalBlock(scope: !712, file: !17, line: 291, column: 13)
!772 = !DILocation(line: 294, column: 19, scope: !712)
!773 = !DILocation(line: 286, column: 56, scope: !712, atomGroup: 56, atomRank: 3)
!774 = !DILocation(line: 286, column: 17, scope: !712, atomGroup: 56, atomRank: 2)
!775 = !DILocation(line: 288, column: 15, scope: !769, atomGroup: 57, atomRank: 1)
!776 = !DILocation(line: 291, column: 15, scope: !771, atomGroup: 58, atomRank: 1)
!777 = !DILocation(line: 294, column: 26, scope: !712)
!778 = !DILocation(line: 294, column: 16, scope: !712, atomGroup: 59, atomRank: 2)
!779 = !DILocation(line: 286, column: 56, scope: !712, atomGroup: 63, atomRank: 3)
!780 = !DILocation(line: 286, column: 17, scope: !712, atomGroup: 63, atomRank: 2)
!781 = !DILocation(line: 288, column: 15, scope: !769, atomGroup: 64, atomRank: 1)
!782 = !DILocation(line: 291, column: 15, scope: !771, atomGroup: 65, atomRank: 1)
!783 = !DILocation(line: 294, column: 16, scope: !712, atomGroup: 66, atomRank: 2)
!784 = !DILocation(line: 296, column: 35, scope: !696)
!785 = !DILocation(line: 296, column: 19, scope: !696, atomGroup: 35, atomRank: 2)
!786 = !DILocation(line: 297, column: 1, scope: !696)
!787 = !DILocation(line: 296, column: 5, scope: !696, atomGroup: 35, atomRank: 1)
!788 = !DILocation(line: 282, column: 20, scope: !789)
!789 = distinct !DILexicalBlock(scope: !760, file: !17, line: 281, column: 35)
!790 = !DILocation(line: 282, column: 16, scope: !789)
!791 = !DILocation(line: 282, column: 16, scope: !789, atomGroup: 19, atomRank: 2)
!792 = !DILocation(line: 282, column: 9, scope: !789)
!793 = !DILocation(line: 282, column: 14, scope: !789, atomGroup: 19, atomRank: 1)
!794 = !DILocation(line: 281, column: 25, scope: !760, atomGroup: 17, atomRank: 1)
!795 = !DILocation(line: 281, column: 5, scope: !696, atomGroup: 18, atomRank: 1)
!796 = distinct !{!796, !797, !798}
!797 = !DILocation(line: 281, column: 5, scope: !696)
!798 = !DILocation(line: 283, column: 5, scope: !696)
!799 = !DILocation(line: 282, column: 16, scope: !789, atomGroup: 94, atomRank: 2)
!800 = !DILocation(line: 282, column: 14, scope: !789, atomGroup: 94, atomRank: 1)
!801 = !DILocation(line: 281, column: 25, scope: !760, atomGroup: 95, atomRank: 1)
!802 = !DILocation(line: 281, column: 5, scope: !696, atomGroup: 96, atomRank: 1)
!803 = !DILocation(line: 282, column: 16, scope: !789, atomGroup: 97, atomRank: 2)
!804 = !DILocation(line: 282, column: 14, scope: !789, atomGroup: 97, atomRank: 1)
!805 = !DILocation(line: 281, column: 5, scope: !696, atomGroup: 99, atomRank: 1)
!806 = distinct !DISubprogram(name: "Quat_Unpack", scope: !17, file: !17, line: 300, type: !807, scopeLine: 300, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !809, keyInstructions: true)
!807 = !DISubroutineType(types: !808)
!808 = !{null, !97, !3}
!809 = !{!810, !811, !812, !813, !814, !815, !816}
!810 = !DILocalVariable(name: "out", arg: 1, scope: !806, file: !17, line: 300, type: !97)
!811 = !DILocalVariable(name: "packed", arg: 2, scope: !806, file: !17, line: 300, type: !3)
!812 = !DILocalVariable(name: "v", scope: !806, file: !17, line: 301, type: !702)
!813 = !DILocalVariable(name: "largest", scope: !806, file: !17, line: 302, type: !706)
!814 = !DILocalVariable(name: "i", scope: !806, file: !17, line: 303, type: !706)
!815 = !DILocalVariable(name: "sum", scope: !806, file: !17, line: 304, type: !26)
!816 = !DILocalVariable(name: "w", scope: !806, file: !17, line: 305, type: !26)
!817 = distinct !DIAssignID()
!818 = !DILocation(line: 0, scope: !806)
!819 = !DILocation(line: 301, column: 5, scope: !806)
!820 = !DILocation(line: 307, column: 22, scope: !806, atomGroup: 1, atomRank: 3)
!821 = !DILocation(line: 311, column: 15, scope: !822, atomGroup: 2, atomRank: 2)
!822 = distinct !DILexicalBlock(scope: !806, file: !17, line: 311, column: 8)
!823 = !DILocation(line: 311, column: 15, scope: !822, atomGroup: 2, atomRank: 1)
!824 = !DILocation(line: 314, column: 15, scope: !825)
!825 = distinct !DILexicalBlock(scope: !826, file: !17, line: 313, column: 29)
!826 = distinct !DILexicalBlock(scope: !806, file: !17, line: 313, column: 5)
!827 = !DILocation(line: 314, column: 41, scope: !825, atomGroup: 11, atomRank: 3)
!828 = !DILocation(line: 314, column: 15, scope: !825, atomGroup: 11, atomRank: 2)
!829 = !DILocation(line: 315, column: 21, scope: !825)
!830 = !DILocation(line: 315, column: 37, scope: !825)
!831 = !DILocation(line: 315, column: 54, scope: !825, atomGroup: 12, atomRank: 2)
!832 = !DILocation(line: 315, column: 14, scope: !825, atomGroup: 12, atomRank: 1)
!833 = !DILocation(line: 314, column: 28, scope: !825)
!834 = !DILocation(line: 314, column: 41, scope: !825, atomGroup: 76, atomRank: 3)
!835 = !DILocation(line: 314, column: 15, scope: !825, atomGroup: 76, atomRank: 2)
!836 = !DILocation(line: 315, column: 54, scope: !825, atomGroup: 77, atomRank: 2)
!837 = !DILocation(line: 315, column: 9, scope: !825)
!838 = !DILocation(line: 315, column: 14, scope: !825, atomGroup: 77, atomRank: 1)
!839 = !DILocation(line: 314, column: 41, scope: !825, atomGroup: 81, atomRank: 3)
!840 = !DILocation(line: 314, column: 15, scope: !825, atomGroup: 81, atomRank: 2)
!841 = !DILocation(line: 315, column: 54, scope: !825, atomGroup: 82, atomRank: 2)
!842 = !DILocation(line: 315, column: 14, scope: !825, atomGroup: 82, atomRank: 1)
!843 = !DILocation(line: 319, column: 21, scope: !844)
!844 = distinct !DILexicalBlock(scope: !845, file: !17, line: 318, column: 29)
!845 = distinct !DILexicalBlock(scope: !806, file: !17, line: 318, column: 5)
!846 = !DILocation(line: 319, column: 13, scope: !844, atomGroup: 86, atomRank: 2)
!847 = !DILocation(line: 319, column: 13, scope: !844, atomGroup: 90, atomRank: 2)
!848 = !DILocation(line: 323, column: 13, scope: !849, atomGroup: 22, atomRank: 2)
!849 = distinct !DILexicalBlock(scope: !806, file: !17, line: 323, column: 8)
!850 = !DILocation(line: 323, column: 21, scope: !849, atomGroup: 22, atomRank: 1)
!851 = !DILocation(line: 311, column: 38, scope: !852)
!852 = distinct !DILexicalBlock(scope: !822, file: !17, line: 311, column: 18)
!853 = !DILocation(line: 311, column: 39, scope: !852, atomGroup: 5, atomRank: 1)
!854 = !DILocation(line: 311, column: 31, scope: !852)
!855 = !DILocation(line: 311, column: 32, scope: !852, atomGroup: 4, atomRank: 1)
!856 = !DILocation(line: 311, column: 25, scope: !852, atomGroup: 3, atomRank: 1)
!857 = !DILocation(line: 311, column: 52, scope: !852)
!858 = !DILocation(line: 311, column: 53, scope: !852, atomGroup: 6, atomRank: 1)
!859 = !DILocation(line: 311, column: 68, scope: !852, atomGroup: 7, atomRank: 1)
!860 = !DILocation(line: 323, column: 63, scope: !861)
!861 = distinct !DILexicalBlock(scope: !849, file: !17, line: 323, column: 43)
!862 = !DILocation(line: 323, column: 64, scope: !861, atomGroup: 26, atomRank: 1)
!863 = !DILocation(line: 323, column: 56, scope: !861)
!864 = !DILocation(line: 323, column: 57, scope: !861, atomGroup: 25, atomRank: 1)
!865 = !DILocation(line: 323, column: 50, scope: !861, atomGroup: 24, atomRank: 1)
!866 = !DILocation(line: 323, column: 77, scope: !861)
!867 = !DILocation(line: 323, column: 78, scope: !861, atomGroup: 27, atomRank: 1)
!868 = !DILocation(line: 323, column: 93, scope: !861, atomGroup: 28, atomRank: 1)
!869 = !DILocation(line: 324, column: 11, scope: !870, atomGroup: 29, atomRank: 2)
!870 = distinct !DILexicalBlock(scope: !806, file: !17, line: 324, column: 8)
!871 = !DILocation(line: 324, column: 11, scope: !870, atomGroup: 29, atomRank: 1)
!872 = !DILocation(line: 326, column: 34, scope: !806)
!873 = !DILocation(line: 326, column: 9, scope: !806, atomGroup: 31, atomRank: 2)
!874 = !DILocation(line: 327, column: 19, scope: !875, atomGroup: 74, atomRank: 1)
!875 = distinct !DILexicalBlock(scope: !806, file: !17, line: 327, column: 5)
!876 = !DILocation(line: 327, column: 5, scope: !806, atomGroup: 75, atomRank: 1)
!877 = !DILocation(line: 328, column: 16, scope: !878)
!878 = distinct !DILexicalBlock(scope: !875, file: !17, line: 327, column: 35)
!879 = !DILocation(line: 328, column: 16, scope: !878, atomGroup: 35, atomRank: 2)
!880 = !DILocation(line: 328, column: 14, scope: !878, atomGroup: 35, atomRank: 1)
!881 = !DILocation(line: 327, column: 19, scope: !875, atomGroup: 33, atomRank: 1)
!882 = !DILocation(line: 327, column: 5, scope: !806, atomGroup: 34, atomRank: 1)
!883 = distinct !{!883, !884, !885}
!884 = !DILocation(line: 327, column: 5, scope: !806)
!885 = !DILocation(line: 329, column: 5, scope: !806)
!886 = !DILocation(line: 328, column: 16, scope: !878, atomGroup: 100, atomRank: 2)
!887 = !DILocation(line: 328, column: 14, scope: !878, atomGroup: 100, atomRank: 1)
!888 = !DILocation(line: 327, column: 19, scope: !875, atomGroup: 102, atomRank: 1)
!889 = !DILocation(line: 327, column: 5, scope: !806, atomGroup: 103, atomRank: 1)
!890 = !DILocation(line: 328, column: 16, scope: !878, atomGroup: 104, atomRank: 2)
!891 = !DILocation(line: 328, column: 14, scope: !878, atomGroup: 104, atomRank: 1)
!892 = !DILocation(line: 327, column: 5, scope: !806, atomGroup: 107, atomRank: 1)
!893 = !DILocation(line: 330, column: 5, scope: !806)
!894 = !DILocation(line: 330, column: 16, scope: !806, atomGroup: 38, atomRank: 1)
!895 = !DILocation(line: 331, column: 5, scope: !806)
!896 = !DILocation(line: 332, column: 1, scope: !806)
!897 = !DILocation(line: 332, column: 1, scope: !806, atomGroup: 39, atomRank: 1)
!898 = distinct !DISubprogram(name: "Quat_ToMtx", scope: !17, file: !17, line: 335, type: !899, scopeLine: 335, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !908, keyInstructions: true)
!899 = !DISubroutineType(types: !900)
!900 = !{null, !901, !97}
!901 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !902, size: 64)
!902 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !22, line: 27, baseType: !903)
!903 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !22, line: 25, size: 512, elements: !904)
!904 = !{!905}
!905 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !903, file: !22, line: 26, baseType: !906, size: 512)
!906 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 512, elements: !907)
!907 = !{!704, !704}
!908 = !{!909, !910, !911, !912, !913, !914, !915, !916}
!909 = !DILocalVariable(name: "out", arg: 1, scope: !898, file: !17, line: 335, type: !901)
!910 = !DILocalVariable(name: "q", arg: 2, scope: !898, file: !17, line: 335, type: !97)
!911 = !DILocalVariable(name: "x", scope: !898, file: !17, line: 336, type: !26)
!912 = !DILocalVariable(name: "y", scope: !898, file: !17, line: 337, type: !26)
!913 = !DILocalVariable(name: "z", scope: !898, file: !17, line: 338, type: !26)
!914 = !DILocalVariable(name: "w", scope: !898, file: !17, line: 339, type: !26)
!915 = !DILocalVariable(name: "xx", scope: !898, file: !17, line: 340, type: !26)
!916 = !DILocalVariable(name: "yy", scope: !898, file: !17, line: 341, type: !26)
!917 = !DILocation(line: 0, scope: !898)
!918 = !DILocation(line: 336, column: 18, scope: !898, atomGroup: 1, atomRank: 2)
!919 = !DILocation(line: 337, column: 18, scope: !898)
!920 = !DILocation(line: 337, column: 18, scope: !898, atomGroup: 2, atomRank: 2)
!921 = !DILocation(line: 338, column: 18, scope: !898)
!922 = !DILocation(line: 338, column: 18, scope: !898, atomGroup: 3, atomRank: 2)
!923 = !DILocation(line: 339, column: 18, scope: !898)
!924 = !DILocation(line: 339, column: 18, scope: !898, atomGroup: 4, atomRank: 2)
!925 = !DILocation(line: 340, column: 18, scope: !898, atomGroup: 5, atomRank: 2)
!926 = !DILocation(line: 341, column: 18, scope: !898, atomGroup: 6, atomRank: 2)
!927 = !DILocation(line: 343, column: 5, scope: !898)
!928 = !DILocation(line: 344, column: 50, scope: !898)
!929 = !DILocation(line: 344, column: 34, scope: !898)
!930 = !DILocation(line: 344, column: 76, scope: !898)
!931 = !DILocation(line: 344, column: 71, scope: !898)
!932 = !DILocation(line: 344, column: 55, scope: !898, atomGroup: 7, atomRank: 2)
!933 = !DILocation(line: 344, column: 18, scope: !898, atomGroup: 7, atomRank: 1)
!934 = !DILocation(line: 345, column: 34, scope: !898)
!935 = !DILocation(line: 345, column: 38, scope: !898)
!936 = !DILocation(line: 345, column: 58, scope: !898)
!937 = !DILocation(line: 345, column: 62, scope: !898)
!938 = !DILocation(line: 345, column: 42, scope: !898, atomGroup: 8, atomRank: 2)
!939 = !DILocation(line: 345, column: 5, scope: !898)
!940 = !DILocation(line: 345, column: 18, scope: !898, atomGroup: 8, atomRank: 1)
!941 = !DILocation(line: 346, column: 38, scope: !898)
!942 = !DILocation(line: 346, column: 62, scope: !898)
!943 = !DILocation(line: 346, column: 42, scope: !898, atomGroup: 9, atomRank: 2)
!944 = !DILocation(line: 346, column: 5, scope: !898)
!945 = !DILocation(line: 346, column: 18, scope: !898, atomGroup: 9, atomRank: 1)
!946 = !DILocation(line: 347, column: 42, scope: !898, atomGroup: 10, atomRank: 2)
!947 = !DILocation(line: 347, column: 5, scope: !898)
!948 = !DILocation(line: 347, column: 18, scope: !898, atomGroup: 10, atomRank: 1)
!949 = !DILocation(line: 348, column: 50, scope: !898)
!950 = !DILocation(line: 348, column: 34, scope: !898)
!951 = !DILocation(line: 348, column: 55, scope: !898, atomGroup: 11, atomRank: 2)
!952 = !DILocation(line: 348, column: 5, scope: !898)
!953 = !DILocation(line: 348, column: 18, scope: !898, atomGroup: 11, atomRank: 1)
!954 = !DILocation(line: 349, column: 34, scope: !898)
!955 = !DILocation(line: 349, column: 38, scope: !898)
!956 = !DILocation(line: 349, column: 62, scope: !898)
!957 = !DILocation(line: 349, column: 42, scope: !898, atomGroup: 12, atomRank: 2)
!958 = !DILocation(line: 349, column: 5, scope: !898)
!959 = !DILocation(line: 349, column: 18, scope: !898, atomGroup: 12, atomRank: 1)
!960 = !DILocation(line: 350, column: 42, scope: !898, atomGroup: 13, atomRank: 2)
!961 = !DILocation(line: 350, column: 5, scope: !898)
!962 = !DILocation(line: 350, column: 18, scope: !898, atomGroup: 13, atomRank: 1)
!963 = !DILocation(line: 351, column: 42, scope: !898, atomGroup: 14, atomRank: 2)
!964 = !DILocation(line: 351, column: 5, scope: !898)
!965 = !DILocation(line: 351, column: 18, scope: !898, atomGroup: 14, atomRank: 1)
!966 = !DILocation(line: 352, column: 55, scope: !898, atomGroup: 15, atomRank: 2)
!967 = !DILocation(line: 352, column: 5, scope: !898)
!968 = !DILocation(line: 352, column: 18, scope: !898, atomGroup: 15, atomRank: 1)
!969 = !DILocation(line: 353, column: 1, scope: !898, atomGroup: 16, atomRank: 1)
!970 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !17, file: !17, line: 16, type: !971, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!971 = !DISubroutineType(types: !972)
!972 = !{null, !901}
!973 = distinct !DISubprogram(name: "Quat_FromEuler", scope: !17, file: !17, line: 356, type: !974, scopeLine: 356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !976, keyInstructions: true)
!974 = !DISubroutineType(types: !975)
!975 = !{null, !97, !20}
!976 = !{!977, !978, !979, !980, !981}
!977 = !DILocalVariable(name: "out", arg: 1, scope: !973, file: !17, line: 356, type: !97)
!978 = !DILocalVariable(name: "angles", arg: 2, scope: !973, file: !17, line: 356, type: !20)
!979 = !DILocalVariable(name: "qx", scope: !973, file: !17, line: 357, type: !98)
!980 = !DILocalVariable(name: "qy", scope: !973, file: !17, line: 358, type: !98)
!981 = !DILocalVariable(name: "qz", scope: !973, file: !17, line: 359, type: !98)
!982 = distinct !DIAssignID()
!983 = !DILocation(line: 0, scope: !973)
!984 = distinct !DIAssignID()
!985 = distinct !DIAssignID()
!986 = !DILocation(line: 357, column: 5, scope: !973)
!987 = !DILocation(line: 358, column: 5, scope: !973)
!988 = !DILocation(line: 359, column: 5, scope: !973)
!989 = !DILocation(line: 361, column: 68, scope: !973)
!990 = !DILocation(line: 361, column: 5, scope: !973)
!991 = !DILocation(line: 362, column: 68, scope: !973)
!992 = !DILocation(line: 362, column: 5, scope: !973)
!993 = !DILocation(line: 363, column: 68, scope: !973)
!994 = !DILocation(line: 363, column: 5, scope: !973)
!995 = !DILocation(line: 364, column: 5, scope: !973)
!996 = !DILocation(line: 365, column: 5, scope: !973)
!997 = !DILocation(line: 366, column: 1, scope: !973)
!998 = !DILocation(line: 366, column: 1, scope: !973, atomGroup: 1, atomRank: 1)
!999 = distinct !DISubprogram(name: "Mtx_ToEuler", scope: !17, file: !17, line: 369, type: !1000, scopeLine: 369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1002, keyInstructions: true)
!1000 = !DISubroutineType(types: !1001)
!1001 = !{null, !20, !901}
!1002 = !{!1003, !1004, !1005}
!1003 = !DILocalVariable(name: "out", arg: 1, scope: !999, file: !17, line: 369, type: !20)
!1004 = !DILocalVariable(name: "m", arg: 2, scope: !999, file: !17, line: 369, type: !901)
!1005 = !DILocalVariable(name: "s", scope: !999, file: !17, line: 370, type: !26)
!1006 = !DILocation(line: 0, scope: !999)
!1007 = !DILocation(line: 370, column: 16, scope: !999)
!1008 = !DILocation(line: 370, column: 15, scope: !999, atomGroup: 1, atomRank: 2)
!1009 = !DILocation(line: 372, column: 11, scope: !1010, atomGroup: 2, atomRank: 2)
!1010 = distinct !DILexicalBlock(scope: !999, file: !17, line: 372, column: 9)
!1011 = !DILocation(line: 372, column: 11, scope: !1010, atomGroup: 2, atomRank: 1)
!1012 = !DILocation(line: 375, column: 11, scope: !1013, atomGroup: 4, atomRank: 2)
!1013 = distinct !DILexicalBlock(scope: !999, file: !17, line: 375, column: 9)
!1014 = !DILocation(line: 375, column: 11, scope: !1013, atomGroup: 4, atomRank: 1)
!1015 = !DILocation(line: 378, column: 14, scope: !999, atomGroup: 6, atomRank: 2)
!1016 = !DILocation(line: 378, column: 12, scope: !999, atomGroup: 6, atomRank: 1)
!1017 = !DILocation(line: 379, column: 9, scope: !1018)
!1018 = distinct !DILexicalBlock(scope: !999, file: !17, line: 379, column: 9)
!1019 = !DILocation(line: 379, column: 20, scope: !1018, atomGroup: 7, atomRank: 2)
!1020 = !DILocation(line: 379, column: 20, scope: !1018, atomGroup: 7, atomRank: 1)
!1021 = !DILocation(line: 380, column: 24, scope: !1022, atomGroup: 8, atomRank: 2)
!1022 = distinct !DILexicalBlock(scope: !1023, file: !17, line: 380, column: 13)
!1023 = distinct !DILexicalBlock(scope: !1018, file: !17, line: 379, column: 37)
!1024 = !DILocation(line: 0, scope: !1022)
!1025 = !DILocation(line: 380, column: 24, scope: !1022, atomGroup: 8, atomRank: 1)
!1026 = !DILocation(line: 381, column: 34, scope: !1027)
!1027 = distinct !DILexicalBlock(scope: !1022, file: !17, line: 380, column: 44)
!1028 = !DILocation(line: 381, column: 46, scope: !1027)
!1029 = !DILocation(line: 381, column: 22, scope: !1027, atomGroup: 9, atomRank: 2)
!1030 = !DILocation(line: 381, column: 20, scope: !1027, atomGroup: 9, atomRank: 1)
!1031 = !DILocation(line: 382, column: 34, scope: !1027)
!1032 = !DILocation(line: 382, column: 46, scope: !1027)
!1033 = !DILocation(line: 382, column: 22, scope: !1027, atomGroup: 10, atomRank: 2)
!1034 = !DILocation(line: 383, column: 9, scope: !1027)
!1035 = !DILocation(line: 384, column: 34, scope: !1036)
!1036 = distinct !DILexicalBlock(scope: !1022, file: !17, line: 383, column: 16)
!1037 = !DILocation(line: 384, column: 46, scope: !1036)
!1038 = !DILocation(line: 384, column: 22, scope: !1036, atomGroup: 11, atomRank: 2)
!1039 = !DILocation(line: 384, column: 20, scope: !1036, atomGroup: 11, atomRank: 1)
!1040 = !DILocation(line: 388, column: 31, scope: !1041)
!1041 = distinct !DILexicalBlock(scope: !1018, file: !17, line: 387, column: 12)
!1042 = !DILocation(line: 388, column: 43, scope: !1041)
!1043 = !DILocation(line: 388, column: 19, scope: !1041)
!1044 = !DILocation(line: 388, column: 18, scope: !1041, atomGroup: 13, atomRank: 2)
!1045 = !DILocation(line: 388, column: 14, scope: !1041)
!1046 = !DILocation(line: 388, column: 16, scope: !1041, atomGroup: 13, atomRank: 1)
!1047 = !DILocation(line: 0, scope: !1018)
!1048 = !DILocation(line: 391, column: 10, scope: !999)
!1049 = !DILocation(line: 391, column: 12, scope: !999, atomGroup: 15, atomRank: 1)
!1050 = !DILocation(line: 392, column: 1, scope: !999, atomGroup: 16, atomRank: 1)
!1051 = !DISubprogram(name: "Mathf_Asin", scope: !17, file: !17, line: 10, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1052 = !DISubprogram(name: "Port_atan2f", scope: !17, file: !17, line: 8, type: !1053, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1053 = !DISubroutineType(types: !1054)
!1054 = !{!26, !26, !26}
!1055 = distinct !DISubprogram(name: "Quat_ToEuler", scope: !17, file: !17, line: 395, type: !1056, scopeLine: 395, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1058, keyInstructions: true)
!1056 = !DISubroutineType(types: !1057)
!1057 = !{null, !20, !97}
!1058 = !{!1059, !1060, !1061}
!1059 = !DILocalVariable(name: "out", arg: 1, scope: !1055, file: !17, line: 395, type: !20)
!1060 = !DILocalVariable(name: "q", arg: 2, scope: !1055, file: !17, line: 395, type: !97)
!1061 = !DILocalVariable(name: "m", scope: !1055, file: !17, line: 396, type: !902)
!1062 = distinct !DIAssignID()
!1063 = !DILocation(line: 0, scope: !1055)
!1064 = !DILocation(line: 396, column: 5, scope: !1055)
!1065 = !DILocation(line: 398, column: 5, scope: !1055)
!1066 = !DILocation(line: 399, column: 5, scope: !1055)
!1067 = !DILocation(line: 400, column: 1, scope: !1055)
!1068 = !DILocation(line: 400, column: 1, scope: !1055, atomGroup: 1, atomRank: 1)
!1069 = distinct !DISubprogram(name: "Quat_FromMtx", scope: !17, file: !17, line: 403, type: !1070, scopeLine: 403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1072, keyInstructions: true)
!1070 = !DISubroutineType(types: !1071)
!1071 = !{null, !97, !901}
!1072 = !{!1073, !1074, !1075, !1076}
!1073 = !DILocalVariable(name: "out", arg: 1, scope: !1069, file: !17, line: 403, type: !97)
!1074 = !DILocalVariable(name: "m", arg: 2, scope: !1069, file: !17, line: 403, type: !901)
!1075 = !DILocalVariable(name: "tr", scope: !1069, file: !17, line: 404, type: !26)
!1076 = !DILocalVariable(name: "s", scope: !1069, file: !17, line: 405, type: !26)
!1077 = !DILocation(line: 0, scope: !1069)
!1078 = !DILocation(line: 404, column: 16, scope: !1069)
!1079 = !DILocation(line: 404, column: 27, scope: !1069)
!1080 = !DILocation(line: 404, column: 45, scope: !1069)
!1081 = !DILocation(line: 404, column: 43, scope: !1069)
!1082 = !DILocation(line: 404, column: 58, scope: !1069)
!1083 = !DILocation(line: 404, column: 56, scope: !1069, atomGroup: 1, atomRank: 2)
!1084 = !DILocation(line: 407, column: 12, scope: !1085, atomGroup: 2, atomRank: 2)
!1085 = distinct !DILexicalBlock(scope: !1069, file: !17, line: 407, column: 9)
!1086 = !DILocation(line: 407, column: 12, scope: !1085, atomGroup: 2, atomRank: 1)
!1087 = !DILocation(line: 408, column: 29, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !1085, file: !17, line: 407, column: 29)
!1089 = !DILocation(line: 408, column: 27, scope: !1088, atomGroup: 3, atomRank: 2)
!1090 = !DILocation(line: 409, column: 32, scope: !1088, atomGroup: 4, atomRank: 2)
!1091 = !DILocation(line: 409, column: 14, scope: !1088)
!1092 = !DILocation(line: 409, column: 16, scope: !1088, atomGroup: 4, atomRank: 1)
!1093 = !DILocation(line: 410, column: 19, scope: !1088)
!1094 = !DILocation(line: 410, column: 32, scope: !1088)
!1095 = !DILocation(line: 410, column: 30, scope: !1088)
!1096 = !DILocation(line: 410, column: 44, scope: !1088, atomGroup: 5, atomRank: 2)
!1097 = !DILocation(line: 410, column: 16, scope: !1088, atomGroup: 5, atomRank: 1)
!1098 = !DILocation(line: 411, column: 19, scope: !1088)
!1099 = !DILocation(line: 411, column: 32, scope: !1088)
!1100 = !DILocation(line: 411, column: 30, scope: !1088)
!1101 = !DILocation(line: 411, column: 44, scope: !1088, atomGroup: 6, atomRank: 2)
!1102 = !DILocation(line: 411, column: 14, scope: !1088)
!1103 = !DILocation(line: 411, column: 16, scope: !1088, atomGroup: 6, atomRank: 1)
!1104 = !DILocation(line: 412, column: 19, scope: !1088)
!1105 = !DILocation(line: 412, column: 32, scope: !1088)
!1106 = !DILocation(line: 412, column: 30, scope: !1088)
!1107 = !DILocation(line: 412, column: 44, scope: !1088, atomGroup: 7, atomRank: 2)
!1108 = !DILocation(line: 413, column: 5, scope: !1088)
!1109 = !DILocation(line: 413, column: 27, scope: !1110, atomGroup: 8, atomRank: 2)
!1110 = distinct !DILexicalBlock(scope: !1085, file: !17, line: 413, column: 16)
!1111 = !DILocation(line: 413, column: 40, scope: !1110, atomGroup: 8, atomRank: 1)
!1112 = !DILocation(line: 414, column: 51, scope: !1113)
!1113 = distinct !DILexicalBlock(scope: !1110, file: !17, line: 413, column: 68)
!1114 = !DILocation(line: 414, column: 64, scope: !1113)
!1115 = !DILocation(line: 414, column: 13, scope: !1113)
!1116 = !DILocation(line: 414, column: 78, scope: !1113, atomGroup: 10, atomRank: 2)
!1117 = !DILocation(line: 415, column: 20, scope: !1113, atomGroup: 11, atomRank: 2)
!1118 = !DILocation(line: 415, column: 16, scope: !1113, atomGroup: 11, atomRank: 1)
!1119 = !DILocation(line: 416, column: 19, scope: !1113)
!1120 = !DILocation(line: 416, column: 32, scope: !1113)
!1121 = !DILocation(line: 416, column: 30, scope: !1113)
!1122 = !DILocation(line: 416, column: 44, scope: !1113, atomGroup: 12, atomRank: 2)
!1123 = !DILocation(line: 416, column: 14, scope: !1113)
!1124 = !DILocation(line: 416, column: 16, scope: !1113, atomGroup: 12, atomRank: 1)
!1125 = !DILocation(line: 417, column: 19, scope: !1113)
!1126 = !DILocation(line: 417, column: 32, scope: !1113)
!1127 = !DILocation(line: 417, column: 30, scope: !1113)
!1128 = !DILocation(line: 417, column: 44, scope: !1113, atomGroup: 13, atomRank: 2)
!1129 = !DILocation(line: 417, column: 14, scope: !1113)
!1130 = !DILocation(line: 417, column: 16, scope: !1113, atomGroup: 13, atomRank: 1)
!1131 = !DILocation(line: 418, column: 19, scope: !1113)
!1132 = !DILocation(line: 418, column: 32, scope: !1113)
!1133 = !DILocation(line: 418, column: 30, scope: !1113)
!1134 = !DILocation(line: 418, column: 44, scope: !1113, atomGroup: 14, atomRank: 2)
!1135 = !DILocation(line: 419, column: 5, scope: !1113)
!1136 = !DILocation(line: 419, column: 27, scope: !1137, atomGroup: 15, atomRank: 2)
!1137 = distinct !DILexicalBlock(scope: !1110, file: !17, line: 419, column: 16)
!1138 = !DILocation(line: 0, scope: !1137)
!1139 = !DILocation(line: 419, column: 27, scope: !1137, atomGroup: 15, atomRank: 1)
!1140 = !DILocation(line: 420, column: 35, scope: !1141)
!1141 = distinct !DILexicalBlock(scope: !1137, file: !17, line: 419, column: 41)
!1142 = !DILocation(line: 420, column: 51, scope: !1141)
!1143 = !DILocation(line: 420, column: 64, scope: !1141)
!1144 = !DILocation(line: 420, column: 13, scope: !1141)
!1145 = !DILocation(line: 420, column: 78, scope: !1141, atomGroup: 16, atomRank: 2)
!1146 = !DILocation(line: 421, column: 19, scope: !1141)
!1147 = !DILocation(line: 421, column: 32, scope: !1141)
!1148 = !DILocation(line: 421, column: 30, scope: !1141)
!1149 = !DILocation(line: 421, column: 44, scope: !1141, atomGroup: 17, atomRank: 2)
!1150 = !DILocation(line: 421, column: 16, scope: !1141, atomGroup: 17, atomRank: 1)
!1151 = !DILocation(line: 422, column: 20, scope: !1141, atomGroup: 18, atomRank: 2)
!1152 = !DILocation(line: 422, column: 14, scope: !1141)
!1153 = !DILocation(line: 422, column: 16, scope: !1141, atomGroup: 18, atomRank: 1)
!1154 = !DILocation(line: 423, column: 19, scope: !1141)
!1155 = !DILocation(line: 423, column: 32, scope: !1141)
!1156 = !DILocation(line: 423, column: 30, scope: !1141)
!1157 = !DILocation(line: 423, column: 44, scope: !1141, atomGroup: 19, atomRank: 2)
!1158 = !DILocation(line: 423, column: 16, scope: !1141, atomGroup: 19, atomRank: 1)
!1159 = !DILocation(line: 424, column: 19, scope: !1141)
!1160 = !DILocation(line: 424, column: 32, scope: !1141)
!1161 = !DILocation(line: 424, column: 30, scope: !1141)
!1162 = !DILocation(line: 424, column: 44, scope: !1141, atomGroup: 20, atomRank: 2)
!1163 = !DILocation(line: 425, column: 5, scope: !1141)
!1164 = !DILocation(line: 426, column: 35, scope: !1165)
!1165 = distinct !DILexicalBlock(scope: !1137, file: !17, line: 425, column: 12)
!1166 = !DILocation(line: 426, column: 51, scope: !1165)
!1167 = !DILocation(line: 426, column: 64, scope: !1165)
!1168 = !DILocation(line: 426, column: 13, scope: !1165)
!1169 = !DILocation(line: 426, column: 78, scope: !1165, atomGroup: 21, atomRank: 2)
!1170 = !DILocation(line: 427, column: 19, scope: !1165)
!1171 = !DILocation(line: 427, column: 32, scope: !1165)
!1172 = !DILocation(line: 427, column: 30, scope: !1165)
!1173 = !DILocation(line: 427, column: 44, scope: !1165, atomGroup: 22, atomRank: 2)
!1174 = !DILocation(line: 427, column: 16, scope: !1165, atomGroup: 22, atomRank: 1)
!1175 = !DILocation(line: 428, column: 19, scope: !1165)
!1176 = !DILocation(line: 428, column: 32, scope: !1165)
!1177 = !DILocation(line: 428, column: 30, scope: !1165)
!1178 = !DILocation(line: 428, column: 44, scope: !1165, atomGroup: 23, atomRank: 2)
!1179 = !DILocation(line: 428, column: 14, scope: !1165)
!1180 = !DILocation(line: 428, column: 16, scope: !1165, atomGroup: 23, atomRank: 1)
!1181 = !DILocation(line: 429, column: 20, scope: !1165, atomGroup: 24, atomRank: 2)
!1182 = !DILocation(line: 429, column: 16, scope: !1165, atomGroup: 24, atomRank: 1)
!1183 = !DILocation(line: 430, column: 19, scope: !1165)
!1184 = !DILocation(line: 430, column: 32, scope: !1165)
!1185 = !DILocation(line: 430, column: 30, scope: !1165)
!1186 = !DILocation(line: 430, column: 44, scope: !1165, atomGroup: 25, atomRank: 2)
!1187 = !DILocation(line: 0, scope: !1085)
!1188 = !DILocation(line: 432, column: 1, scope: !1069, atomGroup: 26, atomRank: 1)

; ModuleID = '/src/src/battle/btl_char_cam_modes.c'
source_filename = "/src/src/battle/btl_char_cam_modes.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.ChrCamCutDef = type { i8, i8, i8, i8, float, float, float, float, float, float, float, i16, i16 }

@gBtlChars = external local_unnamed_addr global i32, align 4
@D_002EC2A0 = external global [2 x %struct.Vec4], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_CalcFixed(ptr noundef %0, ptr noundef captures(none) initializes((0, 16)) %1, ptr noundef writeonly captures(none) initializes((0, 16)) %2, ptr noundef %3) local_unnamed_addr #0 !dbg !48 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !184
    #dbg_assign(i1 poison, !157, !DIExpression(), !184, ptr %5, !DIExpression(), !185)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !186
    #dbg_assign(i1 poison, !158, !DIExpression(), !186, ptr %6, !DIExpression(), !185)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !187
    #dbg_assign(i1 poison, !159, !DIExpression(), !187, ptr %7, !DIExpression(), !185)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !188
    #dbg_assign(i1 poison, !160, !DIExpression(), !188, ptr %8, !DIExpression(), !185)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !189
    #dbg_assign(i1 poison, !161, !DIExpression(), !189, ptr %9, !DIExpression(), !185)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !190
    #dbg_assign(i1 poison, !163, !DIExpression(), !190, ptr %10, !DIExpression(), !185)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !191
    #dbg_assign(i1 poison, !164, !DIExpression(), !191, ptr %11, !DIExpression(), !185)
    #dbg_value(ptr %0, !151, !DIExpression(), !185)
    #dbg_value(ptr %1, !152, !DIExpression(), !185)
    #dbg_value(ptr %2, !153, !DIExpression(), !185)
    #dbg_value(ptr %3, !154, !DIExpression(), !185)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !192
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !193
    #dbg_value(ptr addrspace(271) %13, !155, !DIExpression(), !185)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !194
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !195
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !196
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !197
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !198
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !199
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #5, !dbg !200
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !201
  %15 = load i32, ptr %14, align 4, !dbg !201
  %16 = tail call float @BtlCharApi_GetHeight(i32 noundef %15) #6, !dbg !202
    #dbg_value(float %16, !165, !DIExpression(), !185)
  %17 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !203
    #dbg_value(ptr %17, !181, !DIExpression(), !204)
    #dbg_value(ptr %5, !183, !DIExpression(), !204)
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %17) #6, !dbg !205
  call void @BtlOpp_GetTargetPos(ptr noundef %0, ptr noundef nonnull %6) #6, !dbg !206
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %6, ptr noundef nonnull %5) #6, !dbg !207
  %18 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef %0) #6, !dbg !208
  %19 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !209
  %20 = load float, ptr %19, align 4, !dbg !210
  %21 = fadd float %18, %20, !dbg !211
  store float %21, ptr %19, align 4, !dbg !212, !DIAssignID !213
    #dbg_assign(float %21, !159, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !213, ptr %19, !DIExpression(), !185)
  %22 = call float @Vec3_Length(ptr noundef nonnull %7) #6, !dbg !214
    #dbg_value(float %22, !166, !DIExpression(), !185)
  %23 = fcmp olt float %22, 0x3F847AE140000000, !dbg !215
  br i1 %23, label %24, label %25, !dbg !217

24:                                               ; preds = %4
  call void @Vec4_Set(ptr noundef nonnull %8, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #6, !dbg !218
  br label %27, !dbg !220

25:                                               ; preds = %4
  %26 = fdiv float 1.000000e+00, %22, !dbg !221
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %7, float noundef %26) #6, !dbg !223
  br label %27

27:                                               ; preds = %25, %24
  %28 = fmul float %16, 0xBFE6666660000000, !dbg !224
    #dbg_value(float %28, !176, !DIExpression(), !185)
    #dbg_value(float 0x3FF197C960000000, !177, !DIExpression(), !185)
    #dbg_value(float 0x3FD9999980000000, !179, !DIExpression(), !185)
    #dbg_value(float 0xBFB9999980000000, !180, !DIExpression(), !185)
  call void @Vec4_Set(ptr noundef %3, float noundef 0.000000e+00, float noundef %28, float noundef 0.000000e+00, float noundef 1.000000e+00) #6, !dbg !225
  store float 0.000000e+00, ptr %9, align 4, !dbg !226, !DIAssignID !227
    #dbg_assign(float 0.000000e+00, !161, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !227, ptr %9, !DIExpression(), !185)
  %29 = load i32, ptr %14, align 4, !dbg !228
  %30 = call float @BtlCharApi_GetHeight(i32 noundef %29) #6, !dbg !229
  %31 = fmul float %30, 0x3FD9999980000000, !dbg !230
  %32 = fsub float -1.000000e+01, %31, !dbg !231
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !232
  store float %32, ptr %33, align 4, !dbg !233, !DIAssignID !234
    #dbg_assign(float %32, !161, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !234, ptr %33, !DIExpression(), !185)
  %34 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !235
  store float -3.500000e+01, ptr %34, align 4, !dbg !236, !DIAssignID !237
    #dbg_assign(float -3.500000e+01, !161, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !237, ptr %34, !DIExpression(), !185)
  call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef %3) #6, !dbg !238
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128, !dbg !239
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !240
    #dbg_value(float %36, !170, !DIExpression(), !185)
    #dbg_value(float %36, !171, !DIExpression(), !185)
  %37 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !241
  %38 = load float, ptr %37, align 4, !dbg !241
  %39 = fcmp ogt float %38, 1.000000e+00, !dbg !243
  br i1 %39, label %42, label %40, !dbg !244

40:                                               ; preds = %27
  %41 = fcmp olt float %38, -1.000000e+00, !dbg !245
  br i1 %41, label %42, label %44, !dbg !247

42:                                               ; preds = %40, %27
  %43 = phi float [ 1.000000e+00, %27 ], [ -1.000000e+00, %40 ]
  store float %43, ptr %37, align 4, !dbg !185, !DIAssignID !248
  br label %44, !dbg !249

44:                                               ; preds = %42, %40
  %45 = phi float [ %38, %40 ], [ %43, %42 ], !dbg !250
  %46 = call float @Mathf_Asin(float noundef %45) #6, !dbg !249
  %47 = fdiv float %46, 0xBFF197C960000000, !dbg !251
    #dbg_value(float %47, !167, !DIExpression(), !185)
  %48 = fcmp ogt float %47, 1.000000e+00, !dbg !252
  %49 = select i1 %48, float 1.000000e+00, float %47, !dbg !254
    #dbg_value(float %49, !167, !DIExpression(), !185)
  %50 = fcmp olt float %49, -1.000000e+00, !dbg !255
  %51 = select i1 %50, float -1.000000e+00, float %49, !dbg !257
    #dbg_value(float %51, !167, !DIExpression(), !185)
    #dbg_value(float %51, !168, !DIExpression(), !185)
  %52 = fcmp olt float %51, 0.000000e+00, !dbg !258
  %53 = select i1 %52, float 0.000000e+00, float %51, !dbg !260
    #dbg_value(float %53, !168, !DIExpression(), !185)
  %54 = fmul float %53, 2.000000e+00, !dbg !261
  %55 = fadd float %54, -1.000000e+00, !dbg !262
    #dbg_value(float %55, !168, !DIExpression(), !185)
  %56 = call float @llvm.fabs.f32(float %51), !dbg !263
  %57 = fmul float %51, 2.000000e+00, !dbg !264
  %58 = fmul float %51, %56, !dbg !265
  %59 = fsub float %57, %58, !dbg !265
    #dbg_value(float %59, !167, !DIExpression(), !185)
  %60 = call float @llvm.fabs.f32(float %55), !dbg !266
  %61 = fmul float %55, 2.000000e+00, !dbg !267
  %62 = fmul float %55, %60, !dbg !268
  %63 = fsub float %61, %62, !dbg !268
    #dbg_value(float %63, !168, !DIExpression(), !185)
  %64 = fmul float %59, 0x3FF197C960000000, !dbg !269
  %65 = fmul float %64, 0x3FD9999980000000, !dbg !270
    #dbg_value(float %65, !178, !DIExpression(), !185)
  %66 = fmul float %63, 5.000000e-01, !dbg !271
  %67 = fadd float %66, 5.000000e-01, !dbg !272
    #dbg_value(float %67, !168, !DIExpression(), !185)
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef %65, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #6, !dbg !273
  %68 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !274
  store float 0.000000e+00, ptr %68, align 4, !dbg !275, !DIAssignID !276
    #dbg_assign(float 0.000000e+00, !161, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !276, ptr %68, !DIExpression(), !185)
  call void @Vec4_RotateEuler(ptr noundef nonnull %9, ptr noundef nonnull %10, ptr noundef nonnull %9) #6, !dbg !277
  %69 = fmul float %67, 0x3FD3333320000000, !dbg !278
  %70 = fsub float 1.000000e+00, %69, !dbg !279
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef %70) #6, !dbg !280
    #dbg_value(float poison, !180, !DIExpression(), !185)
  %71 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %7) #6, !dbg !281
    #dbg_value(float %71, !169, !DIExpression(), !185)
    #dbg_value(float 1.000000e+00, !172, !DIExpression(), !185)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 136, !dbg !282
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !282
  %74 = fcmp olt float %73, 0.000000e+00, !dbg !284
  %75 = select i1 %74, float 0xBFF41B2F40000000, float 0x3FF41B2F40000000, !dbg !285
  %76 = fmul float %67, 0x3FB9999980000000, !dbg !286
  %77 = fadd float %65, %76, !dbg !287
  %78 = fadd float %77, 0xBFB9999980000000, !dbg !288
    #dbg_value(float %78, !180, !DIExpression(), !185)
    #dbg_value(float %75, !172, !DIExpression(), !185)
  call void @Vec4_Set(ptr noundef nonnull %11, float noundef 0.000000e+00, float noundef %75, float noundef 0.000000e+00, float noundef 0.000000e+00) #6, !dbg !289
  store float 0.000000e+00, ptr %68, align 4, !dbg !290, !DIAssignID !291
    #dbg_assign(float 0.000000e+00, !161, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !291, ptr %68, !DIExpression(), !185)
  call void @Vec4_RotateEuler(ptr noundef nonnull %9, ptr noundef nonnull %11, ptr noundef nonnull %9) #6, !dbg !292
  %79 = load float, ptr %9, align 4, !dbg !293
  %80 = fneg float %79, !dbg !294
  %81 = fmul float %71, 5.000000e-01, !dbg !295
  %82 = load float, ptr %34, align 4, !dbg !296
  %83 = fsub float %81, %82, !dbg !297
  %84 = call float @Port_atan2f(float noundef %80, float noundef %83) #6, !dbg !298
    #dbg_value(float %84, !175, !DIExpression(), !185)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 140, !dbg !299
  store float %84, ptr addrspace(271) %85, align 4, !dbg !300
  %86 = fsub float %36, %84, !dbg !301
  %87 = call float @BtlUtil_WrapAngle(float noundef %86) #6, !dbg !302
    #dbg_value(float %87, !170, !DIExpression(), !185)
  %88 = load float, ptr %5, align 4, !dbg !303
  %89 = load float, ptr %3, align 4, !dbg !304
  %90 = fadd float %88, %89, !dbg !305
  store float %90, ptr %3, align 4, !dbg !306
  %91 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !307
  %92 = load float, ptr %91, align 4, !dbg !307
  %93 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !308
  %94 = load float, ptr %93, align 4, !dbg !309
  %95 = fadd float %92, %94, !dbg !310
  store float %95, ptr %93, align 4, !dbg !311
  %96 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !312
  %97 = load float, ptr %96, align 4, !dbg !312
  %98 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !313
  %99 = load float, ptr %98, align 4, !dbg !314
  %100 = fadd float %97, %99, !dbg !315
  store float %100, ptr %98, align 4, !dbg !316
  %101 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !317
  store float 1.000000e+00, ptr %101, align 4, !dbg !318
  %102 = call float @Mathf_Sin(float noundef %36) #6, !dbg !319
    #dbg_value(float %102, !173, !DIExpression(), !185)
  %103 = call float @Mathf_Cos(float noundef %36) #6, !dbg !320
    #dbg_value(float %103, !174, !DIExpression(), !185)
  %104 = load float, ptr %9, align 4, !dbg !321
  %105 = load float, ptr %34, align 4, !dbg !322
  %106 = fmul float %102, %105, !dbg !323
  %107 = fmul float %103, %104, !dbg !324
  %108 = fsub float %106, %107, !dbg !324
    #dbg_value(float %108, !162, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !185)
  %109 = load float, ptr %33, align 4, !dbg !325
    #dbg_value(float %109, !162, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !185)
  %110 = fmul float %102, %104, !dbg !326
  %111 = fmul float %103, %105, !dbg !327
  %112 = fadd float %110, %111, !dbg !328
    #dbg_value(float %112, !162, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !185)
    #dbg_value(float 1.000000e+00, !162, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !185)
  %113 = load float, ptr %3, align 4, !dbg !329
  %114 = fadd float %113, %108, !dbg !330
  store float %114, ptr %1, align 4, !dbg !331
  %115 = load float, ptr %93, align 4, !dbg !332
  %116 = fadd float %109, %115, !dbg !333
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !334
  store float %116, ptr %117, align 4, !dbg !335
  %118 = load float, ptr %98, align 4, !dbg !336
  %119 = fadd float %112, %118, !dbg !337
  %120 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !338
  store float %119, ptr %120, align 4, !dbg !339
  %121 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !340
  store float 1.000000e+00, ptr %121, align 4, !dbg !341
  store float %78, ptr %2, align 4, !dbg !342
  %122 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !343
  store float %87, ptr %122, align 4, !dbg !344
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !345
  store float 0.000000e+00, ptr %123, align 4, !dbg !346
  %124 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !347
  store float 0.000000e+00, ptr %124, align 4, !dbg !348
  %125 = call float @ChrCam_GetBob(ptr noundef nonnull %0) #6, !dbg !349
  %126 = load float, ptr %117, align 4, !dbg !350
  %127 = fadd float %125, %126, !dbg !351
  store float %127, ptr %117, align 4, !dbg !352
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #5, !dbg !353
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !353
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !353
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !353
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !353
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !353
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !353
  ret void, !dbg !354
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !355 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !359 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !363 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !366 dso_local void @BtlOpp_GetTargetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !369 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local float @BtlOpp_GetHalfHeightDiff(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !375 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !381 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !384 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: noimplicitfloat
declare !dbg !387 dso_local void @Vec4_RotateEuler(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !388 dso_local float @BtlUtil_LengthXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !389 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !392 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !393 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !394 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local float @ChrCam_GetBob(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_CalcLockOn(ptr noundef %0, ptr noundef captures(none) initializes((0, 16)) %1, ptr noundef writeonly captures(none) initializes((0, 16)) %2, ptr noundef %3) local_unnamed_addr #0 !dbg !396 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !441
    #dbg_assign(i1 poison, !403, !DIExpression(), !441, ptr %5, !DIExpression(), !442)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !443
    #dbg_assign(i1 poison, !404, !DIExpression(), !443, ptr %6, !DIExpression(), !442)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !444
    #dbg_assign(i1 poison, !405, !DIExpression(), !444, ptr %7, !DIExpression(), !442)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !445
    #dbg_assign(i1 poison, !406, !DIExpression(), !445, ptr %8, !DIExpression(), !442)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !446
    #dbg_assign(i1 poison, !407, !DIExpression(), !446, ptr %9, !DIExpression(), !442)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !447
    #dbg_assign(i1 poison, !409, !DIExpression(), !447, ptr %10, !DIExpression(), !442)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !448
    #dbg_assign(i1 poison, !410, !DIExpression(), !448, ptr %11, !DIExpression(), !442)
    #dbg_value(ptr %0, !398, !DIExpression(), !442)
    #dbg_value(ptr %1, !399, !DIExpression(), !442)
    #dbg_value(ptr %2, !400, !DIExpression(), !442)
    #dbg_value(ptr %3, !401, !DIExpression(), !442)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !449
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !450
    #dbg_value(ptr addrspace(271) %13, !402, !DIExpression(), !442)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !451
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !452
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !453
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !454
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !455
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !456
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #5, !dbg !457
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !458
  %15 = load i32, ptr %14, align 4, !dbg !458
  %16 = tail call float @BtlCharApi_GetHeight(i32 noundef %15) #6, !dbg !459
    #dbg_value(float %16, !411, !DIExpression(), !442)
  %17 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !460
    #dbg_value(ptr %17, !436, !DIExpression(), !461)
    #dbg_value(ptr %5, !438, !DIExpression(), !461)
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %17) #6, !dbg !462
  %18 = call float @BtlStage_GetBottom() #6, !dbg !463
  %19 = fmul float %16, 5.000000e-01, !dbg !464
  %20 = fadd float %19, %18, !dbg !465
    #dbg_value(float %20, !425, !DIExpression(), !442)
  %21 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !466
  %22 = load float, ptr %21, align 4, !dbg !466
  %23 = fcmp olt float %20, %22, !dbg !468
  br i1 %23, label %24, label %25, !dbg !469

24:                                               ; preds = %4
  store float %20, ptr %21, align 4, !dbg !470, !DIAssignID !472
    #dbg_assign(float %20, !403, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !472, ptr %21, !DIExpression(), !442)
  br label %25, !dbg !473

25:                                               ; preds = %24, %4
  call void @BtlOpp_GetTargetPos(ptr noundef nonnull %0, ptr noundef nonnull %6) #6, !dbg !474
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %6, ptr noundef nonnull %5) #6, !dbg !475
  %26 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef nonnull %0) #6, !dbg !476
  %27 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !477
  %28 = load float, ptr %27, align 4, !dbg !478
  %29 = fadd float %26, %28, !dbg !479
  store float %29, ptr %27, align 4, !dbg !480, !DIAssignID !481
    #dbg_assign(float %29, !405, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !481, ptr %27, !DIExpression(), !442)
  %30 = call float @Vec3_Length(ptr noundef nonnull %7) #6, !dbg !482
    #dbg_value(float %30, !412, !DIExpression(), !442)
  %31 = fcmp olt float %30, 0x3F847AE140000000, !dbg !483
  br i1 %31, label %32, label %33, !dbg !485

32:                                               ; preds = %25
  call void @Vec4_Set(ptr noundef nonnull %8, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #6, !dbg !486
  br label %35, !dbg !488

33:                                               ; preds = %25
  %34 = fdiv float 1.000000e+00, %30, !dbg !489
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %7, float noundef %34) #6, !dbg !491
  br label %35

35:                                               ; preds = %33, %32
  %36 = fmul float %16, 0xBFE6666660000000, !dbg !492
  call void @Vec4_Set(ptr noundef %3, float noundef 0.000000e+00, float noundef %36, float noundef 0.000000e+00, float noundef 1.000000e+00) #6, !dbg !493
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 124, !dbg !494
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !494
  %39 = call float @ChrCam_GetOffset(ptr noundef nonnull %0, ptr noundef nonnull %9, i32 noundef %38) #6, !dbg !495
    #dbg_value(float %39, !424, !DIExpression(), !442)
  call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef %3) #6, !dbg !496
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128, !dbg !497
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !498
    #dbg_value(float %41, !418, !DIExpression(), !442)
    #dbg_value(float %41, !419, !DIExpression(), !442)
  %42 = fcmp olt float %30, 0.000000e+00, !dbg !499
  br i1 %42, label %49, label %43, !dbg !501

43:                                               ; preds = %35
  %44 = fcmp olt float %30, 1.000000e+02, !dbg !502
  br i1 %44, label %45, label %49, !dbg !504

45:                                               ; preds = %43
  %46 = fdiv float %30, 1.000000e+02, !dbg !505
    #dbg_value(float %46, !415, !DIExpression(), !442)
  %47 = fmul float %46, 2.000000e+00, !dbg !507
  %48 = fadd float %47, -1.000000e+00, !dbg !508
  br label %49, !dbg !509

49:                                               ; preds = %43, %35, %45
  %50 = phi float [ -1.000000e+00, %35 ], [ %48, %45 ], [ 1.000000e+00, %43 ], !dbg !510
    #dbg_value(float %50, !415, !DIExpression(), !442)
  %51 = call float @llvm.fabs.f32(float %50), !dbg !511
  %52 = fmul float %50, 2.000000e+00, !dbg !512
  %53 = fmul float %50, %51, !dbg !513
  %54 = fsub float %52, %53, !dbg !513
    #dbg_value(float %54, !415, !DIExpression(), !442)
  %55 = fmul float %54, 5.000000e-01, !dbg !514
  %56 = fadd float %55, 5.000000e-01, !dbg !515
    #dbg_value(float %56, !415, !DIExpression(), !442)
  %57 = fmul float %56, 0x3FC9999980000000, !dbg !516
  %58 = fadd float %57, 0x3FE9999980000000, !dbg !517
    #dbg_value(float %58, !415, !DIExpression(), !442)
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef %58) #6, !dbg !518
  %59 = fsub float 1.000000e+00, %58, !dbg !519
  %60 = fmul float %59, 5.000000e-01, !dbg !520
  %61 = fsub float 1.000000e+00, %60, !dbg !521
  call void @Vec4_Scale(ptr noundef %3, ptr noundef %3, float noundef %61) #6, !dbg !522
    #dbg_value(float 0x3FF197C960000000, !422, !DIExpression(), !442)
  %62 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 214) #6, !dbg !523
  %63 = icmp eq i32 %62, 0, !dbg !525
  %64 = select i1 %63, float 0x3FF197C960000000, float 0x4008E1A420000000, !dbg !526
    #dbg_value(float %64, !422, !DIExpression(), !442)
  %65 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !527
  %66 = load float, ptr %65, align 4, !dbg !527
  %67 = fcmp ogt float %66, 1.000000e+00, !dbg !529
  br i1 %67, label %70, label %68, !dbg !530

68:                                               ; preds = %49
  %69 = fcmp olt float %66, -1.000000e+00, !dbg !531
  br i1 %69, label %70, label %72, !dbg !533

70:                                               ; preds = %68, %49
  %71 = phi float [ 1.000000e+00, %49 ], [ -1.000000e+00, %68 ]
  store float %71, ptr %65, align 4, !dbg !442, !DIAssignID !534
  br label %72, !dbg !535

72:                                               ; preds = %70, %68
  %73 = phi float [ %66, %68 ], [ %71, %70 ], !dbg !536
  %74 = call float @Mathf_Asin(float noundef %73) #6, !dbg !535
  %75 = fneg float %74, !dbg !537
  %76 = fdiv float %75, %64, !dbg !538
    #dbg_value(float %76, !413, !DIExpression(), !442)
  %77 = fcmp ogt float %76, 1.000000e+00, !dbg !539
  %78 = select i1 %77, float 1.000000e+00, float %76, !dbg !541
    #dbg_value(float %78, !413, !DIExpression(), !442)
  %79 = fcmp olt float %78, -1.000000e+00, !dbg !542
  %80 = select i1 %79, float -1.000000e+00, float %78, !dbg !544
    #dbg_value(float %80, !413, !DIExpression(), !442)
    #dbg_value(float %80, !414, !DIExpression(), !442)
  %81 = fcmp olt float %80, 0.000000e+00, !dbg !545
  %82 = select i1 %81, float 0.000000e+00, float %80, !dbg !547
    #dbg_value(float %82, !414, !DIExpression(), !442)
  %83 = fmul float %82, 2.000000e+00, !dbg !548
  %84 = fadd float %83, -1.000000e+00, !dbg !549
    #dbg_value(float %84, !414, !DIExpression(), !442)
  %85 = call float @llvm.fabs.f32(float %80), !dbg !550
  %86 = fmul float %80, 2.000000e+00, !dbg !551
  %87 = fmul float %80, %85, !dbg !552
  %88 = fsub float %86, %87, !dbg !552
    #dbg_value(float %88, !413, !DIExpression(), !442)
  %89 = call float @llvm.fabs.f32(float %84), !dbg !553
  %90 = fmul float %84, 2.000000e+00, !dbg !554
  %91 = fmul float %84, %89, !dbg !555
  %92 = fsub float %90, %91, !dbg !555
    #dbg_value(float %92, !414, !DIExpression(), !442)
  %93 = fmul float %64, %88, !dbg !556
  %94 = fmul float %93, 0x3FD9999980000000, !dbg !557
    #dbg_value(float %94, !423, !DIExpression(), !442)
  %95 = fmul float %92, 5.000000e-01, !dbg !558
  %96 = fadd float %95, 5.000000e-01, !dbg !559
    #dbg_value(float %96, !414, !DIExpression(), !442)
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef %94, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #6, !dbg !560
  %97 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !561
  store float 0.000000e+00, ptr %97, align 4, !dbg !562, !DIAssignID !563
    #dbg_assign(float 0.000000e+00, !407, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !563, ptr %97, !DIExpression(), !442)
  call void @Vec4_RotateEuler(ptr noundef nonnull %9, ptr noundef nonnull %10, ptr noundef nonnull %9) #6, !dbg !564
  %98 = fmul float %96, 0x3FD3333320000000, !dbg !565
  %99 = fsub float 1.000000e+00, %98, !dbg !566
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef %99) #6, !dbg !567
    #dbg_value(float poison, !424, !DIExpression(), !442)
    #dbg_value(ptr %0, !568, !DIExpression(), !572)
  %100 = load i32, ptr %14, align 4, !dbg !574
  %101 = call float @BtlCharApi_GetBodyUnk1000(i32 noundef %100) #6, !dbg !575
  %102 = call float @Mathf_Atan(float noundef %101) #6, !dbg !576
    #dbg_value(float %102, !571, !DIExpression(), !572)
    #dbg_value(float poison, !571, !DIExpression(), !572)
    #dbg_value(float poison, !426, !DIExpression(), !442)
  %103 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %7) #6, !dbg !577
    #dbg_value(float %103, !416, !DIExpression(), !442)
  %104 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %9) #6, !dbg !578
    #dbg_value(float %104, !417, !DIExpression(), !442)
  %105 = call i32 @Battle_IsSplitScreen() #6, !dbg !579
  %106 = icmp eq i32 %105, 0, !dbg !579
    #dbg_value(float poison, !427, !DIExpression(), !442)
  %107 = select i1 %106, float 0x3FE2EB4EA0000000, float 0x3FD2EB4EA0000000, !dbg !580
  %108 = call float @Mathf_Atan(float noundef %107) #6, !dbg !581
  %109 = fmul float %108, 2.000000e+00, !dbg !582
    #dbg_value(float %109, !428, !DIExpression(), !442)
  %110 = fmul float %109, 0x3FE6666660000000, !dbg !583
    #dbg_value(float %110, !429, !DIExpression(), !442)
  %111 = call float @Mathf_Tan(float noundef %110) #6, !dbg !584
    #dbg_value(float %111, !430, !DIExpression(), !442)
  %112 = fcmp ogt float %103, 0x3F847AE140000000, !dbg !585
  br i1 %112, label %113, label %117, !dbg !587

113:                                              ; preds = %72
  %114 = fdiv float %104, %103, !dbg !588
  %115 = fmul float %114, %111, !dbg !590
  %116 = call float @Mathf_Atan(float noundef %115) #6, !dbg !591
    #dbg_value(float %116, !431, !DIExpression(), !442)
  br label %122, !dbg !592

117:                                              ; preds = %72
    #dbg_value(float 0x3FF921FB40000000, !431, !DIExpression(), !442)
  %118 = fmul float %104, %111, !dbg !593
  %119 = fmul float %103, %118, !dbg !596
  %120 = fcmp ogt float %119, 0.000000e+00, !dbg !597
  br i1 %120, label %122, label %121, !dbg !598

121:                                              ; preds = %117
    #dbg_value(float 0xBFF921FB40000000, !431, !DIExpression(), !442)
  br label %122, !dbg !599

122:                                              ; preds = %117, %121, %113
  %123 = phi float [ %116, %113 ], [ 0x3FF921FB40000000, %117 ], [ 0xBFF921FB40000000, %121 ], !dbg !601
  %124 = fcmp olt float %102, 0x3FE921FB40000000, !dbg !602
  %125 = select i1 %124, float 0x3FE921FB40000000, float %102, !dbg !604
    #dbg_value(float %125, !571, !DIExpression(), !572)
    #dbg_value(float %125, !426, !DIExpression(), !442)
  %126 = fmul float %39, %96, !dbg !605
  %127 = fsub float %94, %126, !dbg !606
  %128 = fadd float %39, %127, !dbg !607
    #dbg_value(float %128, !424, !DIExpression(), !442)
    #dbg_value(float %123, !431, !DIExpression(), !442)
  %129 = fsub float %125, %109, !dbg !608
    #dbg_value(float %129, !434, !DIExpression(), !442)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 136, !dbg !609
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !609
  %132 = fdiv float %131, %125, !dbg !610
    #dbg_value(float %132, !432, !DIExpression(), !442)
  %133 = fmul float %129, %123, !dbg !611
    #dbg_value(float %133, !435, !DIExpression(), !442)
  %134 = fdiv float %133, %125, !dbg !612
    #dbg_value(float %134, !435, !DIExpression(), !442)
  %135 = fadd float %110, %134, !dbg !613
    #dbg_value(float %135, !433, !DIExpression(), !442)
  %136 = fmul float %132, %135, !dbg !614
  call void @Vec4_Set(ptr noundef nonnull %11, float noundef 0.000000e+00, float noundef %136, float noundef 0.000000e+00, float noundef 0.000000e+00) #6, !dbg !615
  store float 0.000000e+00, ptr %97, align 4, !dbg !616, !DIAssignID !617
    #dbg_assign(float 0.000000e+00, !407, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !617, ptr %97, !DIExpression(), !442)
  call void @Vec4_RotateEuler(ptr noundef nonnull %9, ptr noundef nonnull %11, ptr noundef nonnull %9) #6, !dbg !618
  %137 = fdiv float %125, 0x3FF921FB40000000, !dbg !619
  %138 = fmul float %137, %123, !dbg !620
  %139 = fadd float %138, %135, !dbg !621
    #dbg_value(float %139, !433, !DIExpression(), !442)
  %140 = fmul float %139, 5.000000e-01, !dbg !622
    #dbg_value(float %140, !433, !DIExpression(), !442)
  %141 = fmul float %132, %140, !dbg !623
    #dbg_value(float %141, !433, !DIExpression(), !442)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 140, !dbg !624
  store float %141, ptr addrspace(271) %142, align 4, !dbg !625
  %143 = fsub float %41, %141, !dbg !626
  %144 = call float @BtlUtil_WrapAngle(float noundef %143) #6, !dbg !627
    #dbg_value(float %144, !418, !DIExpression(), !442)
  %145 = load float, ptr %5, align 4, !dbg !628
  %146 = load float, ptr %3, align 4, !dbg !629
  %147 = fadd float %145, %146, !dbg !630
  store float %147, ptr %3, align 4, !dbg !631
  %148 = load float, ptr %21, align 4, !dbg !632
  %149 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !633
  %150 = load float, ptr %149, align 4, !dbg !634
  %151 = fadd float %148, %150, !dbg !635
  store float %151, ptr %149, align 4, !dbg !636
  %152 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !637
  %153 = load float, ptr %152, align 4, !dbg !637
  %154 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !638
  %155 = load float, ptr %154, align 4, !dbg !639
  %156 = fadd float %153, %155, !dbg !640
  store float %156, ptr %154, align 4, !dbg !641
  %157 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !642
  store float 1.000000e+00, ptr %157, align 4, !dbg !643
  %158 = call float @Mathf_Sin(float noundef %41) #6, !dbg !644
    #dbg_value(float %158, !420, !DIExpression(), !442)
  %159 = call float @Mathf_Cos(float noundef %41) #6, !dbg !645
    #dbg_value(float %159, !421, !DIExpression(), !442)
  %160 = load float, ptr %9, align 4, !dbg !646
  %161 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !647
  %162 = load float, ptr %161, align 4, !dbg !647
  %163 = fmul float %158, %162, !dbg !648
  %164 = fmul float %159, %160, !dbg !649
  %165 = fsub float %163, %164, !dbg !649
    #dbg_value(float %165, !408, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !442)
  %166 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !650
  %167 = load float, ptr %166, align 4, !dbg !651
    #dbg_value(float %167, !408, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !442)
  %168 = fmul float %158, %160, !dbg !652
  %169 = fmul float %159, %162, !dbg !653
  %170 = fadd float %168, %169, !dbg !654
    #dbg_value(float %170, !408, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !442)
    #dbg_value(float 1.000000e+00, !408, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !442)
  %171 = load float, ptr %3, align 4, !dbg !655
  %172 = fadd float %171, %165, !dbg !656
  store float %172, ptr %1, align 4, !dbg !657
  %173 = load float, ptr %149, align 4, !dbg !658
  %174 = fadd float %167, %173, !dbg !659
  %175 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !660
  store float %174, ptr %175, align 4, !dbg !661
  %176 = load float, ptr %154, align 4, !dbg !662
  %177 = fadd float %170, %176, !dbg !663
  %178 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !664
  store float %177, ptr %178, align 4, !dbg !665
  %179 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !666
  store float 1.000000e+00, ptr %179, align 4, !dbg !667
  store float %128, ptr %2, align 4, !dbg !668
  %180 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !669
  store float %144, ptr %180, align 4, !dbg !670
  %181 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !671
  store float 0.000000e+00, ptr %181, align 4, !dbg !672
  %182 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !673
  store float 0.000000e+00, ptr %182, align 4, !dbg !674
  %183 = call float @ChrCam_GetBob(ptr noundef nonnull %0) #6, !dbg !675
  %184 = load float, ptr %175, align 4, !dbg !676
  %185 = fadd float %183, %184, !dbg !677
  store float %185, ptr %175, align 4, !dbg !678
  %186 = call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #6, !dbg !679
  %187 = call float @Port_GiantCameraScale(ptr noundef %186) #6, !dbg !680
    #dbg_value(float %187, !439, !DIExpression(), !681)
  %188 = load float, ptr %3, align 4, !dbg !682
  %189 = load float, ptr %1, align 4, !dbg !683
  %190 = fsub float %189, %188, !dbg !684
  %191 = fmul float %187, %190, !dbg !685
  %192 = fadd float %188, %191, !dbg !686
  store float %192, ptr %1, align 4, !dbg !687
  %193 = load float, ptr %149, align 4, !dbg !688
  %194 = load float, ptr %175, align 4, !dbg !689
  %195 = fsub float %194, %193, !dbg !690
  %196 = fmul float %187, %195, !dbg !691
  %197 = fadd float %193, %196, !dbg !692
  store float %197, ptr %175, align 4, !dbg !693
  %198 = load float, ptr %154, align 4, !dbg !694
  %199 = load float, ptr %178, align 4, !dbg !695
  %200 = fsub float %199, %198, !dbg !696
  %201 = fmul float %187, %200, !dbg !697
  %202 = fadd float %198, %201, !dbg !698
  store float %202, ptr %178, align 4, !dbg !699
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #5, !dbg !700
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !700
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !700
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !700
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !700
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !700
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !700
  ret void, !dbg !701
}

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local float @BtlStage_GetBottom() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local float @ChrCam_GetOffset(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !708 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ChrCam_GetSideLimit(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !569 {
    #dbg_value(ptr %0, !568, !DIExpression(), !711)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !712
  %3 = load i32, ptr %2, align 4, !dbg !712
  %4 = tail call float @BtlCharApi_GetBodyUnk1000(i32 noundef %3) #6, !dbg !713
  %5 = tail call float @Mathf_Atan(float noundef %4) #6, !dbg !714
    #dbg_value(float %5, !571, !DIExpression(), !711)
  %6 = fcmp olt float %5, 0x3FE921FB40000000, !dbg !715
  %7 = select i1 %6, float 0x3FE921FB40000000, float %5, !dbg !716
    #dbg_value(float %7, !571, !DIExpression(), !711)
  ret float %7, !dbg !717
}

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !721 dso_local float @Mathf_Atan(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !722 dso_local float @Mathf_Tan(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !723 dso_local float @Port_GiantCameraScale(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !728 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_CalcFree(ptr noundef %0, ptr noundef captures(none) initializes((0, 16)) %1, ptr noundef writeonly captures(none) initializes((0, 16)) %2, ptr noundef captures(none) initializes((0, 16)) %3) local_unnamed_addr #0 !dbg !732 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !752
    #dbg_assign(i1 poison, !739, !DIExpression(), !752, ptr %5, !DIExpression(), !753)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !754
    #dbg_assign(i1 poison, !740, !DIExpression(), !754, ptr %6, !DIExpression(), !753)
    #dbg_value(ptr %0, !734, !DIExpression(), !753)
    #dbg_value(ptr %1, !735, !DIExpression(), !753)
    #dbg_value(ptr %2, !736, !DIExpression(), !753)
    #dbg_value(ptr %3, !737, !DIExpression(), !753)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !755
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !756
    #dbg_value(ptr addrspace(271) %8, !738, !DIExpression(), !753)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !757
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !758
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !759
    #dbg_value(ptr addrspace(271) poison, !748, !DIExpression(), !753)
    #dbg_value(float 1.000000e+00, !742, !DIExpression(), !753)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !760
  %11 = load i32, ptr %10, align 4, !dbg !760
  %12 = tail call float @BtlCharApi_GetHeight(i32 noundef %11) #6, !dbg !761
    #dbg_value(float %12, !743, !DIExpression(), !753)
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %9) #6, !dbg !762
    #dbg_value(float poison, !743, !DIExpression(), !753)
    #dbg_value(float 1.000000e+00, !741, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !753)
    #dbg_value(float 0.000000e+00, !741, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !753)
    #dbg_value(float 0.000000e+00, !741, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !753)
  %13 = fmul float %12, 0xBFE6666660000000, !dbg !763
    #dbg_value(float %13, !741, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !753)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 124, !dbg !764
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !764
  %16 = call float @ChrCam_GetOffset(ptr noundef %0, ptr noundef nonnull %6, i32 noundef %15) #6, !dbg !765
    #dbg_value(float %16, !744, !DIExpression(), !753)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 128, !dbg !766
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !767
    #dbg_value(float %18, !745, !DIExpression(), !753)
  %19 = call float @Mathf_Sin(float noundef %18) #6, !dbg !768
    #dbg_value(float %19, !746, !DIExpression(), !753)
  %20 = load float, ptr %5, align 4, !dbg !769
  %21 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !770
  %22 = load float, ptr %21, align 4, !dbg !770
  %23 = fmul float %19, %22, !dbg !771
  %24 = fadd float %20, %23, !dbg !772
  %25 = fadd float %24, 0.000000e+00, !dbg !773
  store float %25, ptr %1, align 4, !dbg !774
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !775
  %27 = load float, ptr %26, align 4, !dbg !775
  %28 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !776
  %29 = load float, ptr %28, align 4, !dbg !776
  %30 = fsub float %29, %13, !dbg !777
  %31 = fadd float %27, %30, !dbg !778
  %32 = fadd float %13, %31, !dbg !779
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !780
  store float %32, ptr %33, align 4, !dbg !781
  %34 = call float @Mathf_Cos(float noundef %18) #6, !dbg !782
    #dbg_value(float %34, !747, !DIExpression(), !753)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !783
  store float 1.000000e+00, ptr %35, align 4, !dbg !784
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !785
  %37 = load float, ptr %36, align 4, !dbg !785
  %38 = load float, ptr %21, align 4, !dbg !786
  %39 = fmul float %34, %38, !dbg !787
  %40 = fadd float %37, %39, !dbg !788
  %41 = fadd float %40, 0.000000e+00, !dbg !789
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !790
  store float %41, ptr %42, align 4, !dbg !791
  %43 = load float, ptr %5, align 4, !dbg !792
  %44 = fadd float %43, 0.000000e+00, !dbg !793
  store float %44, ptr %3, align 4, !dbg !794
  %45 = load float, ptr %26, align 4, !dbg !795
  %46 = fadd float %13, %45, !dbg !796
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !797
  store float %46, ptr %47, align 4, !dbg !798
  %48 = fadd float %37, 0.000000e+00, !dbg !799
  %49 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !800
  store float %48, ptr %49, align 4, !dbg !801
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !802
  store float 1.000000e+00, ptr %50, align 4, !dbg !803
  store float %16, ptr %2, align 4, !dbg !804
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !805
  store float %18, ptr %51, align 4, !dbg !806
  %52 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !807
  store float 0.000000e+00, ptr %52, align 4, !dbg !808
  %53 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !809
  store float 0.000000e+00, ptr %53, align 4, !dbg !810
  %54 = call float @ChrCam_GetBob(ptr noundef %0) #6, !dbg !811
  %55 = load float, ptr %33, align 4, !dbg !812
  %56 = fadd float %54, %55, !dbg !813
  store float %56, ptr %33, align 4, !dbg !814
  %57 = call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !815
  %58 = call float @Port_GiantCameraScale(ptr noundef %57) #6, !dbg !816
    #dbg_value(float %58, !750, !DIExpression(), !817)
  %59 = load float, ptr %3, align 4, !dbg !818
  %60 = load float, ptr %1, align 4, !dbg !819
  %61 = fsub float %60, %59, !dbg !820
  %62 = fmul float %58, %61, !dbg !821
  %63 = fadd float %59, %62, !dbg !822
  store float %63, ptr %1, align 4, !dbg !823
  %64 = load float, ptr %47, align 4, !dbg !824
  %65 = load float, ptr %33, align 4, !dbg !825
  %66 = fsub float %65, %64, !dbg !826
  %67 = fmul float %58, %66, !dbg !827
  %68 = fadd float %64, %67, !dbg !828
  store float %68, ptr %33, align 4, !dbg !829
  %69 = load float, ptr %49, align 4, !dbg !830
  %70 = load float, ptr %42, align 4, !dbg !831
  %71 = fsub float %70, %69, !dbg !832
  %72 = fmul float %58, %71, !dbg !833
  %73 = fadd float %69, %72, !dbg !834
  store float %73, ptr %42, align 4, !dbg !835
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !836
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !836
  ret void, !dbg !837
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_KeepBehindHead(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !838 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !852
    #dbg_assign(i1 poison, !845, !DIExpression(), !852, ptr %4, !DIExpression(), !853)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !854
    #dbg_assign(i1 poison, !846, !DIExpression(), !854, ptr %5, !DIExpression(), !853)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !855
    #dbg_assign(i1 poison, !847, !DIExpression(), !855, ptr %6, !DIExpression(), !853)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !856
    #dbg_assign(i1 poison, !848, !DIExpression(), !856, ptr %7, !DIExpression(), !853)
    #dbg_value(ptr %0, !842, !DIExpression(), !853)
    #dbg_value(ptr %1, !843, !DIExpression(), !853)
    #dbg_value(ptr %2, !844, !DIExpression(), !853)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !857
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !858
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !859
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !860
    #dbg_value(float 1.000000e+00, !849, !DIExpression(), !853)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !861
  %9 = load i32, ptr %8, align 4, !dbg !861
  call void @BtlCharApi_GetNodePos(i32 noundef %9, i32 noundef 48, ptr noundef nonnull %5) #6, !dbg !862
  %10 = load i32, ptr %8, align 4, !dbg !863
  %11 = call float @BtlCharApi_GetHeight(i32 noundef %10) #6, !dbg !864
  %12 = fmul float %11, 0x3FC3333320000000, !dbg !865
    #dbg_value(float %12, !850, !DIExpression(), !853)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !866
  %14 = load float, ptr %13, align 4, !dbg !866
  %15 = call float @Mathf_Sin(float noundef %14) #6, !dbg !867
  store float %15, ptr %6, align 4, !dbg !868, !DIAssignID !869
    #dbg_assign(float %15, !847, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !869, ptr %6, !DIExpression(), !853)
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !870
  store float 0.000000e+00, ptr %16, align 4, !dbg !871, !DIAssignID !872
    #dbg_assign(float 0.000000e+00, !847, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !872, ptr %16, !DIExpression(), !853)
  %17 = load float, ptr %13, align 4, !dbg !873
  %18 = call float @Mathf_Cos(float noundef %17) #6, !dbg !874
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !875
  store float %18, ptr %19, align 4, !dbg !876, !DIAssignID !877
    #dbg_assign(float %18, !847, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !877, ptr %19, !DIExpression(), !853)
  store float %15, ptr %4, align 4, !dbg !878, !DIAssignID !879
    #dbg_assign(float %15, !845, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !879, ptr %4, !DIExpression(), !853)
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !880
  store float 0.000000e+00, ptr %20, align 4, !dbg !881, !DIAssignID !882
    #dbg_assign(float 0.000000e+00, !845, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !882, ptr %20, !DIExpression(), !853)
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !883
  store float %18, ptr %21, align 4, !dbg !884, !DIAssignID !885
    #dbg_assign(float %18, !845, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !885, ptr %21, !DIExpression(), !853)
  %22 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !886
  store float 0.000000e+00, ptr %22, align 4, !dbg !887, !DIAssignID !888
    #dbg_assign(float 0.000000e+00, !847, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !888, ptr %22, !DIExpression(), !853)
  %23 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %5) #6, !dbg !889
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !890
    #dbg_assign(float poison, !845, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !891, ptr %24, !DIExpression(), !853)
  %25 = load float, ptr %2, align 4, !dbg !892
  %26 = call float @Mathf_Cos(float noundef %25) #6, !dbg !893
  %27 = fadd float %26, 1.000000e+00, !dbg !894
  %28 = fmul float %12, %27, !dbg !895
  %29 = fsub float %28, %23, !dbg !896
  %30 = fadd float %29, 1.000000e+01, !dbg !897
  store float %30, ptr %24, align 4, !dbg !898, !DIAssignID !899
    #dbg_assign(float %30, !845, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !899, ptr %24, !DIExpression(), !853)
  %31 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef %1) #6, !dbg !900
  %32 = load float, ptr %24, align 4, !dbg !901
  %33 = fadd float %31, %32, !dbg !902
    #dbg_value(float %33, !851, !DIExpression(), !853)
  %34 = fcmp ogt float %33, 0.000000e+00, !dbg !903
  br i1 %34, label %35, label %37, !dbg !905

35:                                               ; preds = %3
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %4, float noundef %33) #6, !dbg !906
  call void @Vec4_Sub(ptr noundef %1, ptr noundef %1, ptr noundef nonnull %7) #6, !dbg !908
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !909
  store float 1.000000e+00, ptr %36, align 4, !dbg !910
  br label %37, !dbg !911

37:                                               ; preds = %35, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !912
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !912
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !912
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !912
  ret void, !dbg !913
}

; Function Attrs: noimplicitfloat
declare !dbg !914 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !917 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_UpdateLockOnYaw(ptr noundef %0) local_unnamed_addr #0 !dbg !920 {
    #dbg_value(ptr %0, !924, !DIExpression(), !934)
  %2 = tail call float @BtlOpp_GetYaw(ptr noundef %0) #6, !dbg !935
    #dbg_value(float %2, !926, !DIExpression(), !934)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !936
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !937
    #dbg_value(ptr addrspace(271) %4, !925, !DIExpression(), !934)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !938
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !938
  %7 = fsub float %2, %6, !dbg !939
  %8 = tail call float @BtlUtil_WrapAngle(float noundef %7) #6, !dbg !940
    #dbg_value(float %8, !926, !DIExpression(), !934)
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 205) #6, !dbg !941
  %10 = icmp eq i32 %9, 0, !dbg !943
  %11 = fmul float %8, 2.500000e-01
  %12 = select i1 %10, float %11, float %8, !dbg !944
    #dbg_value(float %12, !926, !DIExpression(), !934)
  %13 = load float, ptr addrspace(271) %5, align 4, !dbg !945
  %14 = fadd float %13, %12, !dbg !946
  %15 = tail call float @BtlUtil_WrapAngle(float noundef %14) #6, !dbg !947
  store float %15, ptr addrspace(271) %5, align 4, !dbg !948
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !949
  store float %12, ptr addrspace(271) %16, align 4, !dbg !950
  %17 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 210) #6, !dbg !951
  %18 = icmp eq i32 %17, 0, !dbg !953
  br i1 %18, label %19, label %71, !dbg !954

19:                                               ; preds = %1
    #dbg_value(ptr %0, !568, !DIExpression(), !955)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !957
  %21 = load i32, ptr %20, align 4, !dbg !957
  %22 = tail call float @BtlCharApi_GetBodyUnk1000(i32 noundef %21) #6, !dbg !958
  %23 = tail call float @Mathf_Atan(float noundef %22) #6, !dbg !959
    #dbg_value(float %23, !571, !DIExpression(), !955)
  %24 = fcmp olt float %23, 0x3FE921FB40000000, !dbg !960
  %25 = select i1 %24, float 0x3FE921FB40000000, float %23, !dbg !961
    #dbg_value(float %25, !571, !DIExpression(), !955)
    #dbg_value(float %25, !927, !DIExpression(), !934)
  %26 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef %0, i32 noundef 5) #6, !dbg !962
  %27 = icmp eq i32 %26, 0, !dbg !964
  br i1 %27, label %28, label %48, !dbg !965

28:                                               ; preds = %19
  %29 = tail call i32 @BtlChar_GetCount() #6, !dbg !966
  %30 = icmp slt i32 %29, 3, !dbg !967
  br i1 %30, label %31, label %37, !dbg !968

31:                                               ; preds = %28
  %32 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 256) #6, !dbg !969
  %33 = icmp eq i32 %32, 0, !dbg !970
  br i1 %33, label %37, label %34, !dbg !971

34:                                               ; preds = %31
  %35 = fneg float %25, !dbg !972
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !974
  store float %35, ptr addrspace(271) %36, align 4, !dbg !975
  br label %71, !dbg !976

37:                                               ; preds = %31, %28
  %38 = tail call i32 @BtlChar_GetCount() #6, !dbg !977
  %39 = icmp slt i32 %38, 3, !dbg !978
  br i1 %39, label %40, label %45, !dbg !979

40:                                               ; preds = %37
  %41 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 1024) #6, !dbg !980
  %42 = icmp eq i32 %41, 0, !dbg !981
  br i1 %42, label %45, label %43, !dbg !982

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !983
  store float %25, ptr addrspace(271) %44, align 4, !dbg !985
  br label %71, !dbg !986

45:                                               ; preds = %40, %37
  %46 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 213) #6, !dbg !987
  %47 = icmp eq i32 %46, 0, !dbg !988
  br i1 %47, label %55, label %48, !dbg !989

48:                                               ; preds = %45, %19
    #dbg_label(!929, !990)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !991
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !991
  %51 = fcmp ogt float %50, 0.000000e+00, !dbg !993
  br i1 %51, label %52, label %53, !dbg !994

52:                                               ; preds = %48
  store float %25, ptr addrspace(271) %49, align 4, !dbg !995
  br label %71, !dbg !997

53:                                               ; preds = %48
  %54 = fneg float %25, !dbg !998
  store float %54, ptr addrspace(271) %49, align 4, !dbg !1000
  br label %71

55:                                               ; preds = %45
  %56 = load float, ptr addrspace(271) %16, align 4, !dbg !1001
    #dbg_value(float %56, !928, !DIExpression(), !934)
  %57 = fcmp ogt float %56, 0x3FF921FB40000000, !dbg !1003
  %58 = fadd float %56, 0xC00921FB40000000, !dbg !1005
  %59 = select i1 %57, float %58, float %56, !dbg !1005
    #dbg_value(float %59, !928, !DIExpression(), !934)
  %60 = fcmp olt float %59, 0xBFF921FB40000000, !dbg !1006
  %61 = fadd float %59, 0x400921FB40000000, !dbg !1008
  %62 = select i1 %60, float %61, float %59, !dbg !1008
    #dbg_value(float %62, !928, !DIExpression(), !934)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !1009
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !1010
  %65 = fadd float %64, %62, !dbg !1011
  %66 = fneg float %25, !dbg !1012
  %67 = fcmp olt float %65, %66, !dbg !1014
  %68 = select i1 %67, float %66, float %65, !dbg !1015
  store float %68, ptr addrspace(271) %63, align 4, !dbg !1016
  %69 = fcmp olt float %25, %68, !dbg !1017
  br i1 %69, label %70, label %71, !dbg !1019

70:                                               ; preds = %55
  store float %25, ptr addrspace(271) %63, align 4, !dbg !1020
  br label %71, !dbg !1022

71:                                               ; preds = %34, %53, %52, %70, %55, %43, %1
  ret void, !dbg !1023
}

; Function Attrs: noimplicitfloat
declare !dbg !1024 dso_local float @BtlOpp_GetYaw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1025 dso_local i32 @BtlChar_IsFlagRaised(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1026 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1027 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_UpdateFreeYaw(ptr noundef %0) local_unnamed_addr #0 !dbg !1032 {
    #dbg_value(ptr %0, !1034, !DIExpression(), !1047)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !1048
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1049
    #dbg_value(ptr addrspace(271) %3, !1035, !DIExpression(), !1047)
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 201) #6, !dbg !1050
  %5 = icmp eq i32 %4, 0, !dbg !1051
  br i1 %5, label %24, label %6, !dbg !1052

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !1053
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !1053
  %9 = tail call float @BtlInput_GetStickX(ptr noundef %0) #6, !dbg !1055
  %10 = fmul float %9, 0x3FA1111100000000, !dbg !1056
  %11 = fadd float %8, %10, !dbg !1057
  %12 = tail call float @BtlUtil_WrapAngle(float noundef %11) #6, !dbg !1058
  store float %12, ptr addrspace(271) %7, align 4, !dbg !1059
  %13 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 97, i32 noundef 1) #6, !dbg !1060
  %14 = icmp eq i32 %13, 0, !dbg !1062
  br i1 %14, label %18, label %15, !dbg !1063

15:                                               ; preds = %6
  %16 = load float, ptr addrspace(271) %7, align 4, !dbg !1064
  %17 = fadd float %16, 0xBFAACEE9C0000000, !dbg !1066
  store float %17, ptr addrspace(271) %7, align 4, !dbg !1067
  br label %18, !dbg !1068

18:                                               ; preds = %15, %6
  %19 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 98, i32 noundef 1) #6, !dbg !1069
  %20 = icmp eq i32 %19, 0, !dbg !1071
  br i1 %20, label %43, label %21, !dbg !1072

21:                                               ; preds = %18
  %22 = load float, ptr addrspace(271) %7, align 4, !dbg !1073
  %23 = fadd float %22, 0x3FAACEE9C0000000, !dbg !1075
  store float %23, ptr addrspace(271) %7, align 4, !dbg !1076
  br label %43, !dbg !1077

24:                                               ; preds = %1
  %25 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 202) #6, !dbg !1078
  %26 = icmp eq i32 %25, 0, !dbg !1079
  br i1 %26, label %43, label %27, !dbg !1080

27:                                               ; preds = %24
  %28 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !1081
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 148, !dbg !1082
  %30 = load float, ptr %29, align 4, !dbg !1082
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !1083
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !1083
  %33 = fsub float %30, %32, !dbg !1084
  %34 = tail call float @BtlUtil_WrapAngle(float noundef %33) #6, !dbg !1085
    #dbg_value(float %34, !1036, !DIExpression(), !1047)
    #dbg_value(float 0x3FA1111100000000, !1042, !DIExpression(), !1086)
  %35 = tail call float @llvm.fabs.f32(float %34), !dbg !1087
  %36 = tail call float @Mathf_Sin(float noundef %35) #6, !dbg !1088
  %37 = fmul float %36, 0x3FA9999980000000, !dbg !1089
    #dbg_value(float %37, !1044, !DIExpression(), !1086)
  %38 = tail call float @BtlUtil_MinF(float noundef %37, float noundef 0x3FA1111100000000) #6, !dbg !1090
    #dbg_value(float %38, !1037, !DIExpression(), !1091)
  %39 = load float, ptr addrspace(271) %31, align 4, !dbg !1092
  %40 = fadd float %34, %39, !dbg !1093
    #dbg_value(float %40, !1045, !DIExpression(), !1091)
    #dbg_value(float %39, !1046, !DIExpression(), !1091)
  %41 = tail call float @BtlUtil_ApproachF(float noundef %39, float noundef %40, float noundef %38) #6, !dbg !1094
  %42 = tail call float @BtlUtil_WrapAngle(float noundef %41) #6, !dbg !1095
  store float %42, ptr addrspace(271) %31, align 4, !dbg !1096
  br label %43, !dbg !1097

43:                                               ; preds = %24, %27, %18, %21
  ret void, !dbg !1098
}

; Function Attrs: noimplicitfloat
declare !dbg !1099 dso_local float @BtlInput_GetStickX(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1100 dso_local i32 @BtlInput_TestAction(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1103 dso_local float @BtlUtil_MinF(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1106 dso_local float @BtlUtil_ApproachF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_TurnToOpponent(ptr noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !1109 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1124
    #dbg_assign(i1 poison, !1113, !DIExpression(), !1124, ptr %3, !DIExpression(), !1125)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1126
    #dbg_assign(i1 poison, !1114, !DIExpression(), !1126, ptr %4, !DIExpression(), !1125)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1127
    #dbg_assign(i1 poison, !1115, !DIExpression(), !1127, ptr %5, !DIExpression(), !1125)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1128
    #dbg_assign(i1 poison, !1116, !DIExpression(), !1128, ptr %6, !DIExpression(), !1125)
    #dbg_value(ptr %0, !1111, !DIExpression(), !1125)
    #dbg_value(ptr %1, !1112, !DIExpression(), !1125)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1129
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1130
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1131
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !1132
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !1133
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 1072, !dbg !1134
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %8) #6, !dbg !1135
  %9 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1136
    #dbg_value(ptr addrspace(271) %9, !1117, !DIExpression(), !1125)
  %10 = call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !1137
    #dbg_value(ptr %10, !1121, !DIExpression(), !1138)
    #dbg_value(ptr %4, !1123, !DIExpression(), !1138)
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %10) #6, !dbg !1139
  call void @BtlOpp_GetTargetPos(ptr noundef %0, ptr noundef nonnull %5) #6, !dbg !1140
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull %3) #6, !dbg !1141
  %11 = load float, ptr %6, align 4, !dbg !1142
  %12 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1143
  %13 = load float, ptr %12, align 4, !dbg !1143
  %14 = call float @Port_atan2f(float noundef %11, float noundef %13) #6, !dbg !1144
    #dbg_value(float %14, !1119, !DIExpression(), !1125)
  %15 = call float @BtlOpp_GetDistance(ptr noundef %0) #6, !dbg !1145
    #dbg_value(float %15, !1120, !DIExpression(), !1125)
  %16 = fcmp olt float %15, 5.000000e+01, !dbg !1146
  br i1 %16, label %25, label %17, !dbg !1148

17:                                               ; preds = %2
  %18 = fcmp olt float %15, 1.000000e+03, !dbg !1149
  br i1 %18, label %19, label %25, !dbg !1151

19:                                               ; preds = %17
  %20 = fadd float %15, -5.000000e+01, !dbg !1152
  %21 = fdiv float %20, 9.500000e+02, !dbg !1154
  %22 = fsub float 1.000000e+00, %21, !dbg !1155
    #dbg_value(float %22, !1118, !DIExpression(), !1125)
  %23 = fmul float %22, 2.000000e+00, !dbg !1156
  %24 = fadd float %23, -1.000000e+00, !dbg !1157
  br label %25, !dbg !1158

25:                                               ; preds = %17, %2, %19
  %26 = phi float [ 1.000000e+00, %2 ], [ %24, %19 ], [ -1.000000e+00, %17 ], !dbg !1159
    #dbg_value(float %26, !1118, !DIExpression(), !1125)
    #dbg_value(float %26, !1118, !DIExpression(), !1125)
  %27 = call float @llvm.fabs.f32(float %26), !dbg !1160
  %28 = fmul float %26, 2.000000e+00, !dbg !1161
  %29 = fmul float %26, %27, !dbg !1162
  %30 = fsub float %28, %29, !dbg !1162
    #dbg_value(float %30, !1118, !DIExpression(), !1125)
  %31 = fmul float %30, 5.000000e-01, !dbg !1163
  %32 = fadd float %31, 5.000000e-01, !dbg !1164
    #dbg_value(float %32, !1118, !DIExpression(), !1125)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 120, !dbg !1165
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !1165
  %35 = fsub float 1.000000e+00, %34, !dbg !1166
  %36 = fmul float %35, %32, !dbg !1167
    #dbg_value(float %36, !1118, !DIExpression(), !1125)
  %37 = fcmp ogt float %36, 0.000000e+00, !dbg !1168
  br i1 %37, label %38, label %46, !dbg !1170

38:                                               ; preds = %25
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1171
  %40 = load float, ptr %39, align 4, !dbg !1171
  %41 = fsub float %14, %40, !dbg !1173
  %42 = call float @BtlUtil_WrapAngle(float noundef %41) #6, !dbg !1174
  %43 = fmul float %36, %42, !dbg !1175
  %44 = fadd float %40, %43, !dbg !1176
  %45 = call float @BtlUtil_WrapAngle(float noundef %44) #6, !dbg !1177
  store float %45, ptr %39, align 4, !dbg !1178
  br label %46, !dbg !1179

46:                                               ; preds = %38, %25
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !1180
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1180
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1180
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1180
  ret void, !dbg !1181
}

; Function Attrs: noimplicitfloat
declare !dbg !1182 dso_local float @BtlOpp_GetDistance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_UpdateInput(ptr noundef %0) local_unnamed_addr #0 !dbg !1183 {
    #dbg_value(ptr %0, !1185, !DIExpression(), !1190)
    #dbg_value(ptr addrspace(271) poison, !1186, !DIExpression(), !1190)
  %2 = tail call i32 @BtlInput_IsPressed(ptr noundef %0, i32 noundef 8388608) #6, !dbg !1191
  %3 = icmp eq i32 %2, 0, !dbg !1193
  br i1 %3, label %9, label %4, !dbg !1194

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1180, !dbg !1195
  %6 = load i32, ptr %5, align 4, !dbg !1197
  %7 = add nsw i32 %6, 1, !dbg !1198
  %8 = srem i32 %7, 3, !dbg !1199
  store i32 %8, ptr %5, align 4, !dbg !1200
  br label %9, !dbg !1201

9:                                                ; preds = %4, %1
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #6, !dbg !1202
  %11 = icmp eq i32 %10, 0, !dbg !1204
  br i1 %11, label %13, label %12, !dbg !1205

12:                                               ; preds = %9
  tail call void @ChrCam_UpdateLockOnYaw(ptr noundef %0) #7, !dbg !1206
  br label %14, !dbg !1208

13:                                               ; preds = %9
  tail call void @ChrCam_UpdateFreeYaw(ptr noundef %0) #7, !dbg !1209
  br label %14

14:                                               ; preds = %13, %12
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 1120, !dbg !1211
  %16 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !1212
  %17 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !1213
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1214
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4000, !dbg !1215
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !1216
    #dbg_value(ptr addrspace(271) %20, !1187, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) poison, !1189, !DIExpression(), !1217)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1218
  tail call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %21) #6, !dbg !1219
  ret void, !dbg !1220
}

; Function Attrs: noimplicitfloat
declare !dbg !1221 dso_local i32 @BtlInput_IsPressed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1222 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1225 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1248
    #dbg_assign(i1 poison, !1229, !DIExpression(), !1248, ptr %2, !DIExpression(), !1249)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1250
    #dbg_assign(i1 poison, !1230, !DIExpression(), !1250, ptr %3, !DIExpression(), !1249)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1251
    #dbg_assign(i1 poison, !1231, !DIExpression(), !1251, ptr %4, !DIExpression(), !1249)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1252
    #dbg_assign(i1 poison, !1232, !DIExpression(), !1252, ptr %5, !DIExpression(), !1249)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1253
    #dbg_assign(i1 poison, !1233, !DIExpression(), !1253, ptr %6, !DIExpression(), !1249)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1254
    #dbg_assign(i1 poison, !1234, !DIExpression(), !1254, ptr %7, !DIExpression(), !1249)
    #dbg_value(ptr %0, !1227, !DIExpression(), !1249)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !1255
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1256
    #dbg_value(ptr addrspace(271) %9, !1228, !DIExpression(), !1249)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1257
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1258
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1259
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1260
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !1261
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !1262
    #dbg_value(i32 0, !1235, !DIExpression(), !1249)
    #dbg_value(i32 0, !1236, !DIExpression(), !1249)
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 204) #6, !dbg !1263
  %11 = icmp eq i32 %10, 0, !dbg !1265
  br i1 %11, label %19, label %12, !dbg !1266

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 1072, !dbg !1267
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %13) #6, !dbg !1269
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 1088, !dbg !1270
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %14) #6, !dbg !1271
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 1104, !dbg !1272
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %15) #6, !dbg !1273
  %16 = call i32 @BtlChar_TestPrevFlag(ptr noundef %0, i32 noundef 211) #6, !dbg !1274
  %17 = icmp eq i32 %16, 0, !dbg !1276
  br i1 %17, label %46, label %18, !dbg !1277

18:                                               ; preds = %12
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 211) #6, !dbg !1278
  br label %46, !dbg !1280

19:                                               ; preds = %1
    #dbg_value(ptr %0, !1281, !DIExpression(), !1286)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !1289
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !1290
    #dbg_value(ptr addrspace(271) %21, !1284, !DIExpression(), !1286)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 152, !dbg !1291
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1291
  %24 = icmp sgt i32 %23, 0, !dbg !1293
  br i1 %24, label %33, label %25, !dbg !1294

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 160, !dbg !1295
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1295
  %28 = and i32 %27, 128, !dbg !1296
  %29 = icmp eq i32 %28, 0, !dbg !1297
  br i1 %29, label %30, label %33, !dbg !1298

30:                                               ; preds = %25
  %31 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 219) #6, !dbg !1299
  %32 = icmp eq i32 %31, 0, !dbg !1300
  br i1 %32, label %34, label %33, !dbg !1301

33:                                               ; preds = %19, %25, %30
  call void @ChrCam_CalcCut(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4) #6, !dbg !1302
  br label %46, !dbg !1304

34:                                               ; preds = %30
  %35 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 220) #6, !dbg !1305
  %36 = icmp eq i32 %35, 0, !dbg !1307
  br i1 %36, label %37, label %40, !dbg !1308

37:                                               ; preds = %34
  %38 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 184) #6, !dbg !1309
  %39 = icmp eq i32 %38, 0, !dbg !1310
  br i1 %39, label %41, label %40, !dbg !1311

40:                                               ; preds = %37, %34
  call void @ChrCam_CalcFixed(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4) #7, !dbg !1312
    #dbg_value(i32 1, !1236, !DIExpression(), !1249)
  br label %46, !dbg !1314

41:                                               ; preds = %37
  %42 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #6, !dbg !1315
  %43 = icmp eq i32 %42, 0, !dbg !1317
    #dbg_value(i32 1, !1235, !DIExpression(), !1249)
    #dbg_value(i32 1, !1235, !DIExpression(), !1249)
  br i1 %43, label %45, label %44, !dbg !1318

44:                                               ; preds = %41
  call void @ChrCam_CalcLockOn(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4) #7, !dbg !1319
    #dbg_value(i32 1, !1236, !DIExpression(), !1249)
  br label %46, !dbg !1321

45:                                               ; preds = %41
  call void @ChrCam_CalcFree(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4) #7, !dbg !1322
  br label %46

46:                                               ; preds = %12, %40, %45, %44, %33, %18
  %47 = phi i1 [ false, %18 ], [ false, %12 ], [ false, %33 ], [ true, %40 ], [ true, %44 ], [ false, %45 ], !dbg !1249
  %48 = phi i1 [ true, %18 ], [ true, %12 ], [ true, %33 ], [ true, %40 ], [ false, %44 ], [ false, %45 ], !dbg !1249
    #dbg_value(i32 poison, !1235, !DIExpression(), !1249)
    #dbg_value(i32 poison, !1236, !DIExpression(), !1249)
    #dbg_label(!1241, !1324)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !1325
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1326
  call void @CamShake_Calc(ptr noundef %50, ptr noundef nonnull %5, ptr noundef nonnull %6) #6, !dbg !1327
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %5) #6, !dbg !1328
  call void @CamShake_Tick(ptr noundef %50) #6, !dbg !1329
  %51 = call float @BtlStage_GetRadius() #6, !dbg !1330
    #dbg_value(float %51, !1238, !DIExpression(), !1249)
  %52 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %2) #6, !dbg !1331
    #dbg_value(float %52, !1239, !DIExpression(), !1249)
  %53 = fcmp olt float %51, %52, !dbg !1332
  br i1 %53, label %54, label %61, !dbg !1333

54:                                               ; preds = %46
  %55 = fdiv float %51, %52, !dbg !1334
    #dbg_value(float %55, !1242, !DIExpression(), !1335)
  %56 = load float, ptr %2, align 4, !dbg !1336
  %57 = fmul float %55, %56, !dbg !1337
  store float %57, ptr %2, align 4, !dbg !1338, !DIAssignID !1339
    #dbg_assign(float %57, !1229, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1339, ptr %2, !DIExpression(), !1249)
  %58 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1340
  %59 = load float, ptr %58, align 4, !dbg !1341
  %60 = fmul float %55, %59, !dbg !1342
  store float %60, ptr %58, align 4, !dbg !1343, !DIAssignID !1344
    #dbg_assign(float %60, !1229, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1344, ptr %58, !DIExpression(), !1249)
  br label %61, !dbg !1345

61:                                               ; preds = %54, %46
  %62 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %4) #6, !dbg !1346
    #dbg_value(float %62, !1239, !DIExpression(), !1249)
  %63 = fcmp olt float %51, %62, !dbg !1347
  br i1 %63, label %64, label %71, !dbg !1348

64:                                               ; preds = %61
  %65 = fdiv float %51, %62, !dbg !1349
    #dbg_value(float %65, !1245, !DIExpression(), !1350)
  %66 = load float, ptr %4, align 4, !dbg !1351
  %67 = fmul float %65, %66, !dbg !1352
  store float %67, ptr %4, align 4, !dbg !1353, !DIAssignID !1354
    #dbg_assign(float %67, !1231, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1354, ptr %4, !DIExpression(), !1249)
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1355
  %69 = load float, ptr %68, align 4, !dbg !1356
  %70 = fmul float %65, %69, !dbg !1357
  store float %70, ptr %68, align 4, !dbg !1358, !DIAssignID !1359
    #dbg_assign(float %70, !1231, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1359, ptr %68, !DIExpression(), !1249)
  br label %71, !dbg !1360

71:                                               ; preds = %64, %61
  %72 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 205) #6, !dbg !1361
  %73 = icmp ne i32 %72, 0, !dbg !1362
    #dbg_value(i1 %73, !1237, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1249)
  %74 = call i32 @BtlChar_TestPrevFlag(ptr noundef %0, i32 noundef 206) #6, !dbg !1363
  %75 = icmp ne i32 %74, 0, !dbg !1365
  %76 = select i1 %75, i1 true, i1 %73, !dbg !1366
    #dbg_value(i32 poison, !1237, !DIExpression(), !1249)
  %77 = call float @ChrCam_GetRate(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %4) #6, !dbg !1367
    #dbg_value(float %77, !1240, !DIExpression(), !1249)
  br i1 %76, label %79, label %78, !dbg !1368

78:                                               ; preds = %71
  call void @Vec4_Lerp(ptr noundef nonnull %8, ptr noundef nonnull %2, ptr noundef nonnull %8, float noundef %77) #6, !dbg !1370
  br label %82, !dbg !1372

79:                                               ; preds = %71
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %2) #6, !dbg !1373
  %80 = call float @ChrCam_CalcRate(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %4) #6, !dbg !1375
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 148, !dbg !1376
  store float %80, ptr addrspace(271) %81, align 4, !dbg !1377
  br label %82

82:                                               ; preds = %79, %78
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !1378
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !1379
  call void @Vec4_Copy(ptr noundef %84, ptr noundef nonnull %4) #6, !dbg !1380
  br i1 %48, label %86, label %85, !dbg !1381

85:                                               ; preds = %82
  call void @ChrCam_KeepBehindHead(ptr noundef nonnull %0, ptr noundef nonnull %8, ptr noundef nonnull %3) #7, !dbg !1383
  br label %86, !dbg !1385

86:                                               ; preds = %85, %82
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !1386
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !1387
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 120, !dbg !1388
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1389
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 112, !dbg !1390
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !1391
  %93 = call i32 @BtlCam_TraceStage(ptr noundef %88, ptr noundef nonnull %8, ptr noundef %84, ptr noundef %90, ptr noundef %92) #6, !dbg !1392
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 116, !dbg !1393
  store i32 %93, ptr addrspace(271) %94, align 4, !dbg !1394
  %95 = icmp ne i32 %93, 0, !dbg !1395
  %96 = and i1 %47, %95, !dbg !1397
  br i1 %96, label %97, label %98, !dbg !1397

97:                                               ; preds = %86
  call void @ChrCam_TurnToOpponent(ptr noundef nonnull %0, ptr noundef nonnull %3) #7, !dbg !1398
  br label %98, !dbg !1400

98:                                               ; preds = %97, %86
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !1401
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !1401
  br i1 %76, label %102, label %101, !dbg !1403

101:                                              ; preds = %98
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %3, ptr noundef %100) #6, !dbg !1404
  call void @BtlUtil_WrapAngles(ptr noundef nonnull %7, ptr noundef nonnull %7) #6, !dbg !1406
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %77) #6, !dbg !1407
  call void @Vec4_Add(ptr noundef %100, ptr noundef %100, ptr noundef nonnull %7) #6, !dbg !1408
  call void @BtlUtil_WrapAngles(ptr noundef %100, ptr noundef %100) #6, !dbg !1409
  br label %103, !dbg !1410

102:                                              ; preds = %98
  call void @Vec4_Copy(ptr noundef %100, ptr noundef nonnull %3) #6, !dbg !1411
  br label %103

103:                                              ; preds = %102, %101
  call void @Vec4_Add(ptr noundef %100, ptr noundef %100, ptr noundef nonnull %6) #6, !dbg !1413
  call void @BtlUtil_WrapAngles(ptr noundef %100, ptr noundef %100) #6, !dbg !1414
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1415
  store float 1.000000e+00, ptr addrspace(271) %104, align 4, !dbg !1416
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !1417
  store float 0.000000e+00, ptr addrspace(271) %105, align 4, !dbg !1418
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !1419
  store float 1.000000e+00, ptr addrspace(271) %106, align 4, !dbg !1420
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 60, !dbg !1421
  store float 1.000000e+00, ptr addrspace(271) %107, align 4, !dbg !1422
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !1423
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !1423
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1423
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1423
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1423
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1423
  ret void, !dbg !1424
}

; Function Attrs: noimplicitfloat
declare !dbg !1425 dso_local i32 @BtlChar_TestPrevFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1426 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ChrCam_IsCutActive(ptr noundef %0) local_unnamed_addr #0 !dbg !1282 {
    #dbg_value(ptr %0, !1281, !DIExpression(), !1429)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !1430
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1431
    #dbg_value(ptr addrspace(271) %3, !1284, !DIExpression(), !1429)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 152, !dbg !1432
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1432
  %6 = icmp sgt i32 %5, 0, !dbg !1433
  br i1 %6, label %16, label %7, !dbg !1434

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !1435
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1435
  %10 = and i32 %9, 128, !dbg !1436
  %11 = icmp eq i32 %10, 0, !dbg !1437
  br i1 %11, label %12, label %16, !dbg !1438

12:                                               ; preds = %7
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 219) #6, !dbg !1439
  %14 = icmp ne i32 %13, 0, !dbg !1440
  %15 = zext i1 %14 to i32, !dbg !1441
  br label %16, !dbg !1442

16:                                               ; preds = %1, %7, %12
  %17 = phi i32 [ %15, %12 ], [ 1, %7 ], [ 1, %1 ], !dbg !1429
  ret i32 %17, !dbg !1443
}

; Function Attrs: noimplicitfloat
declare !dbg !1444 dso_local void @ChrCam_CalcCut(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1445 dso_local void @CamShake_Calc(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1449 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1450 dso_local void @CamShake_Tick(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1453 dso_local float @BtlStage_GetRadius() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1454 dso_local float @ChrCam_GetRate(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1457 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1460 dso_local float @ChrCam_CalcRate(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1461 dso_local i32 @BtlCam_TraceStage(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1466 dso_local void @BtlUtil_WrapAngles(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1467 dso_local float @BtlCharApi_GetBodyUnk1000(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_AddShake(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !1468 {
    #dbg_value(ptr %0, !1472, !DIExpression(), !1475)
    #dbg_value(float %1, !1473, !DIExpression(), !1475)
    #dbg_value(float %2, !1474, !DIExpression(), !1475)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1208, !dbg !1476
  %5 = load i32, ptr %4, align 4, !dbg !1476
  %6 = icmp eq i32 %5, 0, !dbg !1478
  br i1 %6, label %9, label %7, !dbg !1479

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 1136, !dbg !1480
  tail call void @CamShake_Add(ptr noundef nonnull %8, float noundef %1, float noundef %2) #6, !dbg !1482
  br label %9, !dbg !1483

9:                                                ; preds = %7, %3
  ret void, !dbg !1484
}

; Function Attrs: noimplicitfloat
declare !dbg !1485 dso_local void @CamShake_Add(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_UpdateDemo(ptr noundef %0) local_unnamed_addr #0 !dbg !1488 {
    #dbg_value(ptr %0, !1490, !DIExpression(), !1491)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 218) #6, !dbg !1492
  %3 = icmp eq i32 %2, 0, !dbg !1494
  br i1 %3, label %5, label %4, !dbg !1495

4:                                                ; preds = %1
  tail call void @DemoCam_Stop() #6, !dbg !1496
  br label %5, !dbg !1498

5:                                                ; preds = %4, %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 215) #6, !dbg !1499
  %7 = icmp eq i32 %6, 0, !dbg !1501
  br i1 %7, label %10, label %8, !dbg !1502

8:                                                ; preds = %5
  %9 = load i32, ptr %0, align 4, !dbg !1503
  tail call void @DemoCam_PlayCharAnim0(i32 noundef %9) #6, !dbg !1505
  br label %10, !dbg !1506

10:                                               ; preds = %8, %5
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 216) #6, !dbg !1507
  %12 = icmp eq i32 %11, 0, !dbg !1509
  br i1 %12, label %15, label %13, !dbg !1510

13:                                               ; preds = %10
  %14 = load i32, ptr %0, align 4, !dbg !1511
  tail call void @DemoCam_PlayCharAnim1(i32 noundef %14) #6, !dbg !1513
  br label %15, !dbg !1514

15:                                               ; preds = %13, %10
  %16 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 217) #6, !dbg !1515
  %17 = icmp eq i32 %16, 0, !dbg !1517
  br i1 %17, label %20, label %18, !dbg !1518

18:                                               ; preds = %15
  %19 = load i32, ptr %0, align 4, !dbg !1519
  tail call void @DemoCam_PlayCharAnim2(i32 noundef %19) #6, !dbg !1521
  br label %20, !dbg !1522

20:                                               ; preds = %18, %15
  ret void, !dbg !1523
}

; Function Attrs: noimplicitfloat
declare !dbg !1524 dso_local void @DemoCam_Stop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1528 dso_local void @DemoCam_PlayCharAnim0(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1531 dso_local void @DemoCam_PlayCharAnim1(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1532 dso_local void @DemoCam_PlayCharAnim2(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_SetCut(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, i32 noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11, float noundef %12, float noundef %13, i32 noundef %14, i32 noundef %15, i32 noundef %16, i32 noundef %17, i32 noundef %18) local_unnamed_addr #0 !dbg !1533 {
    #dbg_value(ptr %0, !1537, !DIExpression(), !1557)
    #dbg_value(ptr %1, !1538, !DIExpression(), !1557)
    #dbg_value(ptr %2, !1539, !DIExpression(), !1557)
    #dbg_value(ptr %3, !1540, !DIExpression(), !1557)
    #dbg_value(ptr %4, !1541, !DIExpression(), !1557)
    #dbg_value(ptr %5, !1542, !DIExpression(), !1557)
    #dbg_value(ptr %6, !1543, !DIExpression(), !1557)
    #dbg_value(i32 %7, !1544, !DIExpression(), !1557)
    #dbg_value(float %8, !1545, !DIExpression(), !1557)
    #dbg_value(float %9, !1546, !DIExpression(), !1557)
    #dbg_value(float %10, !1547, !DIExpression(), !1557)
    #dbg_value(float %11, !1548, !DIExpression(), !1557)
    #dbg_value(float %12, !1549, !DIExpression(), !1557)
    #dbg_value(float %13, !1550, !DIExpression(), !1557)
    #dbg_value(i32 %14, !1551, !DIExpression(), !1557)
    #dbg_value(i32 %15, !1552, !DIExpression(), !1557)
    #dbg_value(i32 %16, !1553, !DIExpression(), !1557)
    #dbg_value(i32 %17, !1554, !DIExpression(), !1557)
    #dbg_value(i32 %18, !1555, !DIExpression(), !1557)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !1558
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !1559
    #dbg_value(ptr addrspace(271) %21, !1556, !DIExpression(), !1557)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 1232, !dbg !1560
  tail call void @Vec4_Copy(ptr noundef nonnull %22, ptr noundef %1) #6, !dbg !1561
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 1248, !dbg !1562
  tail call void @Vec4_Copy(ptr noundef nonnull %23, ptr noundef %2) #6, !dbg !1563
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 1264, !dbg !1564
  tail call void @Vec4_Copy(ptr noundef nonnull %24, ptr noundef %3) #6, !dbg !1565
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 1280, !dbg !1566
  tail call void @Vec4_Copy(ptr noundef nonnull %25, ptr noundef %4) #6, !dbg !1567
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 1296, !dbg !1568
  tail call void @Vec4_Copy(ptr noundef nonnull %26, ptr noundef %5) #6, !dbg !1569
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 1312, !dbg !1570
  tail call void @Vec4_Copy(ptr noundef nonnull %27, ptr noundef %6) #6, !dbg !1571
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 136, !dbg !1572
  store i32 %7, ptr addrspace(271) %28, align 4, !dbg !1573
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 140, !dbg !1574
  store i32 %14, ptr addrspace(271) %29, align 4, !dbg !1575
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 144, !dbg !1576
  store i32 %15, ptr addrspace(271) %30, align 4, !dbg !1577
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 148, !dbg !1578
  store i32 %16, ptr addrspace(271) %31, align 4, !dbg !1579
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 112, !dbg !1580
  store float %8, ptr addrspace(271) %32, align 4, !dbg !1581
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 116, !dbg !1582
  store float %9, ptr addrspace(271) %33, align 4, !dbg !1583
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 120, !dbg !1584
  store float %10, ptr addrspace(271) %34, align 4, !dbg !1585
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 124, !dbg !1586
  store float %11, ptr addrspace(271) %35, align 4, !dbg !1587
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 128, !dbg !1588
  store float %12, ptr addrspace(271) %36, align 4, !dbg !1589
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 132, !dbg !1590
  store float %13, ptr addrspace(271) %37, align 4, !dbg !1591
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 152, !dbg !1592
  store i32 %17, ptr addrspace(271) %38, align 4, !dbg !1593
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 156, !dbg !1594
  store i32 %17, ptr addrspace(271) %39, align 4, !dbg !1595
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 160, !dbg !1596
  store i32 %18, ptr addrspace(271) %40, align 4, !dbg !1597
  %41 = and i32 %18, 1, !dbg !1598
  %42 = icmp eq i32 %41, 0, !dbg !1600
  br i1 %42, label %44, label %43, !dbg !1601

43:                                               ; preds = %19
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 205) #6, !dbg !1602
  br label %44, !dbg !1604

44:                                               ; preds = %43, %19
  %45 = and i32 %18, 8, !dbg !1605
  %46 = icmp eq i32 %45, 0, !dbg !1607
  br i1 %46, label %48, label %47, !dbg !1608

47:                                               ; preds = %44
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 209) #6, !dbg !1609
  br label %48, !dbg !1611

48:                                               ; preds = %47, %44
  ret void, !dbg !1612
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_BlendToCut(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #0 !dbg !1613 {
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !1643
    #dbg_assign(i1 poison, !1628, !DIExpression(), !1643, ptr %12, !DIExpression(), !1644)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !1645
    #dbg_assign(i1 poison, !1629, !DIExpression(), !1645, ptr %13, !DIExpression(), !1644)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !1646
    #dbg_assign(i1 poison, !1630, !DIExpression(), !1646, ptr %14, !DIExpression(), !1644)
  %15 = alloca %struct.Vec4, align 4, !DIAssignID !1647
    #dbg_assign(i1 poison, !1631, !DIExpression(), !1647, ptr %15, !DIExpression(), !1644)
    #dbg_value(ptr %0, !1617, !DIExpression(), !1644)
    #dbg_value(ptr %1, !1618, !DIExpression(), !1644)
    #dbg_value(ptr %2, !1619, !DIExpression(), !1644)
    #dbg_value(ptr %3, !1620, !DIExpression(), !1644)
    #dbg_value(i32 %4, !1621, !DIExpression(), !1644)
    #dbg_value(i32 %5, !1622, !DIExpression(), !1644)
    #dbg_value(float %6, !1623, !DIExpression(), !1644)
    #dbg_value(float %7, !1624, !DIExpression(), !1644)
    #dbg_value(float %8, !1625, !DIExpression(), !1644)
    #dbg_value(i32 %9, !1626, !DIExpression(), !1644)
    #dbg_value(i32 %10, !1627, !DIExpression(), !1644)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #5, !dbg !1648
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #5, !dbg !1649
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #5, !dbg !1650
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #5, !dbg !1651
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !1652
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1653
    #dbg_value(ptr addrspace(271) %17, !1636, !DIExpression(), !1644)
    #dbg_value(float 0.000000e+00, !1642, !DIExpression(), !1644)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 152, !dbg !1654
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1654
  %20 = icmp sgt i32 %19, 0, !dbg !1656
  br i1 %20, label %26, label %21, !dbg !1657

21:                                               ; preds = %11
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 160, !dbg !1658
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1658
  %24 = and i32 %23, 128, !dbg !1659
  %25 = icmp eq i32 %24, 0, !dbg !1660
  br i1 %25, label %65, label %26, !dbg !1661

26:                                               ; preds = %21, %11
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 156, !dbg !1662
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1662
  %29 = icmp sgt i32 %28, 0, !dbg !1665
  br i1 %29, label %30, label %35, !dbg !1666

30:                                               ; preds = %26
  %31 = sitofp i32 %19 to float, !dbg !1667
  %32 = uitofp nneg i32 %28 to float, !dbg !1669
  %33 = fdiv float %31, %32, !dbg !1670
  %34 = fsub float 1.000000e+00, %33, !dbg !1671
    #dbg_value(float %34, !1642, !DIExpression(), !1644)
  br label %35, !dbg !1672

35:                                               ; preds = %30, %26
  %36 = phi float [ %34, %30 ], [ 0.000000e+00, %26 ], !dbg !1644
    #dbg_value(float %36, !1642, !DIExpression(), !1644)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 1248, !dbg !1673
  call void @Vec4_Scale(ptr noundef nonnull %12, ptr noundef nonnull %37, float noundef %36) #6, !dbg !1674
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 1232, !dbg !1675
  call void @Vec4_Add(ptr noundef nonnull %12, ptr noundef nonnull %38, ptr noundef nonnull %12) #6, !dbg !1676
    #dbg_value(ptr addrspace(271) poison, !1638, !DIExpression(), !1644)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 1280, !dbg !1677
  call void @Vec4_Scale(ptr noundef nonnull %13, ptr noundef nonnull %39, float noundef %36) #6, !dbg !1678
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 1264, !dbg !1679
  call void @Vec4_Add(ptr noundef nonnull %13, ptr noundef nonnull %40, ptr noundef nonnull %13) #6, !dbg !1680
    #dbg_value(ptr addrspace(271) poison, !1639, !DIExpression(), !1644)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 1312, !dbg !1681
  call void @Vec4_Scale(ptr noundef nonnull %14, ptr noundef nonnull %41, float noundef %36) #6, !dbg !1682
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 1296, !dbg !1683
  call void @Vec4_Add(ptr noundef nonnull %14, ptr noundef nonnull %42, ptr noundef nonnull %14) #6, !dbg !1684
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 136, !dbg !1685
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1686
    #dbg_value(i32 %44, !1640, !DIExpression(), !1644)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 112, !dbg !1687
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !1687
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 116, !dbg !1688
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !1688
  %49 = fmul float %36, %48, !dbg !1689
  %50 = fadd float %46, %49, !dbg !1690
    #dbg_value(float %50, !1632, !DIExpression(), !1644)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 120, !dbg !1691
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !1691
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 124, !dbg !1692
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !1692
  %55 = fmul float %36, %54, !dbg !1693
  %56 = fadd float %52, %55, !dbg !1694
    #dbg_value(float %56, !1633, !DIExpression(), !1644)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 144, !dbg !1695
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1696
    #dbg_value(i32 %58, !1641, !DIExpression(), !1644)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 128, !dbg !1697
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !1697
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 132, !dbg !1698
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !1698
  %63 = fmul float %36, %62, !dbg !1699
  %64 = fadd float %60, %63, !dbg !1700
    #dbg_value(float %64, !1634, !DIExpression(), !1644)
  br label %84, !dbg !1701

65:                                               ; preds = %21
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !1702
  %67 = addrspacecast ptr %66 to ptr addrspace(271), !dbg !1704
    #dbg_value(ptr addrspace(271) %67, !1637, !DIExpression(), !1644)
    #dbg_value(i32 -1, !1641, !DIExpression(), !1644)
    #dbg_value(i32 -1, !1640, !DIExpression(), !1644)
    #dbg_value(ptr addrspace(271) poison, !1638, !DIExpression(), !1644)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 32, !dbg !1705
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !1706
    #dbg_value(float %69, !1633, !DIExpression(), !1644)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 36, !dbg !1707
  %71 = load float, ptr addrspace(271) %70, align 4, !dbg !1708
    #dbg_value(float %71, !1632, !DIExpression(), !1644)
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 1104, !dbg !1709
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %72) #6, !dbg !1710
  %73 = fneg float %69, !dbg !1711
    #dbg_value(float %73, !1635, !DIExpression(), !1644)
  call void @Vec4_Sub(ptr noundef nonnull %15, ptr noundef nonnull %72, ptr noundef nonnull %66) #6, !dbg !1712
  %74 = call float @Vec3_Length(ptr noundef nonnull %15) #6, !dbg !1713
    #dbg_value(float %74, !1634, !DIExpression(), !1644)
  %75 = call float @Mathf_Cos(float noundef %73) #6, !dbg !1714
  %76 = call float @Mathf_Sin(float noundef %71) #6, !dbg !1715
  %77 = fmul float %75, %76, !dbg !1716
  store float %77, ptr %15, align 4, !dbg !1717, !DIAssignID !1718
    #dbg_assign(float %77, !1631, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1718, ptr %15, !DIExpression(), !1644)
  %78 = call float @Mathf_Sin(float noundef %73) #6, !dbg !1719
  %79 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !1720
  store float %78, ptr %79, align 4, !dbg !1721, !DIAssignID !1722
    #dbg_assign(float %78, !1631, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1722, ptr %79, !DIExpression(), !1644)
  %80 = call float @Mathf_Cos(float noundef %73) #6, !dbg !1723
  %81 = call float @Mathf_Cos(float noundef %71) #6, !dbg !1724
  %82 = fmul float %80, %81, !dbg !1725
  %83 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !1726
  store float %82, ptr %83, align 4, !dbg !1727, !DIAssignID !1728
    #dbg_assign(float %82, !1631, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1728, ptr %83, !DIExpression(), !1644)
  call void @Vec4_Scale(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef %74) #6, !dbg !1729
  call void @Vec4_Add(ptr noundef nonnull %12, ptr noundef nonnull %66, ptr noundef nonnull %15) #6, !dbg !1730
    #dbg_value(ptr addrspace(271) poison, !1639, !DIExpression(), !1644)
  call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef nonnull %12) #6, !dbg !1731
  br label %84

84:                                               ; preds = %65, %35
  %85 = phi float [ %64, %35 ], [ %74, %65 ], !dbg !1732
  %86 = phi float [ %56, %35 ], [ %69, %65 ], !dbg !1732
  %87 = phi float [ %50, %35 ], [ %71, %65 ], !dbg !1732
  %88 = phi i32 [ %44, %35 ], [ -1, %65 ], !dbg !1732
  %89 = phi i32 [ %58, %35 ], [ -1, %65 ], !dbg !1732
    #dbg_value(i32 %89, !1641, !DIExpression(), !1644)
    #dbg_value(i32 %88, !1640, !DIExpression(), !1644)
    #dbg_value(ptr addrspace(271) poison, !1639, !DIExpression(), !1644)
    #dbg_value(ptr addrspace(271) poison, !1638, !DIExpression(), !1644)
    #dbg_value(float %87, !1632, !DIExpression(), !1644)
    #dbg_value(float %86, !1633, !DIExpression(), !1644)
    #dbg_value(float %85, !1634, !DIExpression(), !1644)
  %90 = and i32 %10, -10, !dbg !1733
    #dbg_value(i32 %90, !1627, !DIExpression(), !1644)
  call void @ChrCam_SetCut(ptr noundef nonnull %0, ptr noundef nonnull %12, ptr noundef %1, ptr noundef nonnull %13, ptr noundef %2, ptr noundef nonnull %14, ptr noundef %3, i32 noundef %88, float noundef %87, float noundef %6, float noundef %86, float noundef %7, float noundef %85, float noundef %8, i32 noundef %4, i32 noundef %89, i32 noundef %5, i32 noundef %9, i32 noundef %90) #7, !dbg !1734
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #5, !dbg !1735
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #5, !dbg !1735
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #5, !dbg !1735
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #5, !dbg !1735
  ret void, !dbg !1736
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_RequestCut(ptr noundef initializes((1216, 1224)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1737 {
    #dbg_value(ptr %0, !1741, !DIExpression(), !1744)
    #dbg_value(i32 %1, !1742, !DIExpression(), !1744)
    #dbg_value(i32 %2, !1743, !DIExpression(), !1744)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !1745
  store i32 %1, ptr %4, align 4, !dbg !1746
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1220, !dbg !1747
  store i32 %2, ptr %5, align 4, !dbg !1748
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 219) #6, !dbg !1749
  ret void, !dbg !1750
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_StartCut(ptr noundef %0) local_unnamed_addr #0 !dbg !1751 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1801
    #dbg_assign(i1 poison, !1754, !DIExpression(), !1801, ptr %2, !DIExpression(), !1802)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1803
    #dbg_assign(i1 poison, !1755, !DIExpression(), !1803, ptr %3, !DIExpression(), !1802)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1804
    #dbg_assign(i1 poison, !1756, !DIExpression(), !1804, ptr %4, !DIExpression(), !1802)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1805
    #dbg_assign(i1 poison, !1757, !DIExpression(), !1805, ptr %5, !DIExpression(), !1802)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1806
    #dbg_assign(i1 poison, !1758, !DIExpression(), !1806, ptr %6, !DIExpression(), !1802)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1807
    #dbg_assign(i1 poison, !1759, !DIExpression(), !1807, ptr %7, !DIExpression(), !1802)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1808
    #dbg_assign(i1 poison, !1760, !DIExpression(), !1808, ptr %8, !DIExpression(), !1802)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1809
    #dbg_assign(i1 poison, !1761, !DIExpression(), !1809, ptr %9, !DIExpression(), !1802)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !1810
    #dbg_assign(i1 poison, !1762, !DIExpression(), !1810, ptr %10, !DIExpression(), !1802)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !1811
    #dbg_assign(i1 poison, !1763, !DIExpression(), !1811, ptr %11, !DIExpression(), !1802)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !1812
    #dbg_assign(i1 poison, !1768, !DIExpression(), !1812, ptr %12, !DIExpression(), !1802)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !1813
    #dbg_assign(i1 poison, !1769, !DIExpression(), !1813, ptr %13, !DIExpression(), !1802)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !1814
    #dbg_assign(i1 poison, !1770, !DIExpression(), !1814, ptr %14, !DIExpression(), !1802)
  %15 = alloca %struct.Vec4, align 4, !DIAssignID !1815
    #dbg_assign(i1 poison, !1771, !DIExpression(), !1815, ptr %15, !DIExpression(), !1802)
    #dbg_value(ptr %0, !1753, !DIExpression(), !1802)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1816
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1817
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1818
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1819
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !1820
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !1821
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !1822
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !1823
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !1824
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #5, !dbg !1825
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #5, !dbg !1826
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #5, !dbg !1827
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #5, !dbg !1828
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #5, !dbg !1829
    #dbg_value(ptr addrspace(271) null, !1772, !DIExpression(), !1802)
  %16 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !1830
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1831
    #dbg_value(ptr addrspace(271) %17, !1774, !DIExpression(), !1802)
  %18 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 219) #6, !dbg !1832
  %19 = icmp eq i32 %18, 0, !dbg !1834
  br i1 %19, label %256, label %20, !dbg !1835

20:                                               ; preds = %1
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !1836
  %22 = load i32, ptr %21, align 4, !dbg !1837
  switch i32 %22, label %256 [
    i32 0, label %23
    i32 1, label %25
  ], !dbg !1838

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2360, !dbg !1839
    #dbg_value(ptr addrspace(271) %33, !1772, !DIExpression(), !1802)
  br label %28, !dbg !1841

25:                                               ; preds = %20
  %26 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1842
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 36, !dbg !1843
    #dbg_value(ptr addrspace(271) %33, !1772, !DIExpression(), !1802)
  br label %28, !dbg !1844

28:                                               ; preds = %25, %23
  %29 = phi ptr addrspace(271) [ %27, %25 ], [ %24, %23 ]
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !1845
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 1220, !dbg !1845
  %32 = load i32, ptr %31, align 4, !dbg !1845
  %33 = getelementptr inbounds %struct.ChrCamCutDef, ptr addrspace(271) %30, i32 %32, !dbg !1845
    #dbg_value(ptr addrspace(271) %33, !1772, !DIExpression(), !1802)
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !1846
  br i1 %34, label %256, label %35, !dbg !1848

35:                                               ; preds = %28
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 34, !dbg !1849
  %37 = load i16, ptr addrspace(271) %36, align 2, !dbg !1850
    #dbg_value(i16 %37, !1775, !DIExpression(), !1802)
  %38 = zext i16 %37 to i32, !dbg !1851
  %39 = and i32 %38, 2, !dbg !1852
  %40 = icmp eq i32 %39, 0, !dbg !1853
  br i1 %40, label %69, label %41, !dbg !1854

41:                                               ; preds = %35
  call void @BtlOpp_GetTargetRot(ptr noundef nonnull %0, ptr noundef nonnull %7) #6, !dbg !1855
  %42 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1856
  %43 = load float, ptr %42, align 4, !dbg !1857
    #dbg_value(float %43, !1779, !DIExpression(), !1802)
  %44 = call float @BtlOpp_GetHeight(ptr noundef nonnull %0) #6, !dbg !1858
    #dbg_value(float %44, !1780, !DIExpression(), !1802)
  %45 = and i32 %38, 1, !dbg !1859
  %46 = icmp eq i32 %45, 0, !dbg !1861
  br i1 %46, label %55, label %47, !dbg !1862

47:                                               ; preds = %41
  call void @Vec4_SetZeroW1(ptr noundef nonnull %2) #6, !dbg !1863
  call void @Vec4_SetZeroW1(ptr noundef nonnull %3) #6, !dbg !1865
  %48 = load i8, ptr addrspace(271) %33, align 4, !dbg !1866
  %49 = zext i8 %48 to i32, !dbg !1867
  %50 = or disjoint i32 %49, 1073741824, !dbg !1868
    #dbg_value(i32 %50, !1773, !DIExpression(), !1802)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1, !dbg !1869
  %52 = load i8, ptr addrspace(271) %51, align 1, !dbg !1869
  %53 = zext i8 %52 to i32, !dbg !1870
  %54 = or disjoint i32 %53, 1073741824, !dbg !1871
    #dbg_value(i32 %54, !1776, !DIExpression(), !1802)
  br label %61, !dbg !1872

55:                                               ; preds = %41
    #dbg_value(i32 -1, !1773, !DIExpression(), !1802)
  %56 = load i8, ptr addrspace(271) %33, align 4, !dbg !1873
  %57 = zext i8 %56 to i32, !dbg !1875
  call void @BtlOpp_GetNodePos(ptr noundef nonnull %0, i32 noundef %57, ptr noundef nonnull %2) #6, !dbg !1876
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1, !dbg !1877
  %59 = load i8, ptr addrspace(271) %58, align 1, !dbg !1877
  %60 = zext i8 %59 to i32, !dbg !1878
  call void @BtlOpp_GetNodePos(ptr noundef nonnull %0, i32 noundef %60, ptr noundef nonnull %8) #6, !dbg !1879
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %8, ptr noundef nonnull %2) #6, !dbg !1880
    #dbg_value(i32 -1, !1776, !DIExpression(), !1802)
  br label %61

61:                                               ; preds = %55, %47
  %62 = phi i32 [ %54, %47 ], [ -1, %55 ], !dbg !1881
  %63 = phi i32 [ %50, %47 ], [ -1, %55 ], !dbg !1881
    #dbg_value(i32 %63, !1773, !DIExpression(), !1802)
    #dbg_value(i32 %62, !1776, !DIExpression(), !1802)
  %64 = call ptr @BtlOpp_GetObj(ptr noundef nonnull %0) #6, !dbg !1882
  %65 = addrspacecast ptr %64 to ptr addrspace(271), !dbg !1883
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4000, !dbg !1884
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !1885
    #dbg_value(ptr addrspace(271) %67, !1791, !DIExpression(), !1886)
    #dbg_value(ptr %4, !1795, !DIExpression(), !1886)
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1887
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %68) #6, !dbg !1888
  br label %127, !dbg !1889

69:                                               ; preds = %35
  %70 = and i32 %38, 128, !dbg !1890
  %71 = icmp eq i32 %70, 0, !dbg !1891
  %72 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !1892
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 148, !dbg !1892
  %74 = load float, ptr %73, align 4, !dbg !1892
    #dbg_value(float %74, !1779, !DIExpression(), !1802)
    #dbg_value(float %74, !1779, !DIExpression(), !1802)
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1892
  %76 = load i32, ptr %75, align 4, !dbg !1892
  %77 = tail call float @BtlCharApi_GetHeight(i32 noundef %76) #6, !dbg !1892
  br i1 %71, label %102, label %78, !dbg !1893

78:                                               ; preds = %69
    #dbg_value(float %77, !1764, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1802)
  %79 = tail call float @BtlOpp_GetHeight(ptr noundef nonnull %0) #6, !dbg !1894
    #dbg_value(float %79, !1764, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1802)
  %80 = fcmp olt float %79, %77, !dbg !1896
  %81 = select i1 %80, float %77, float %79, !dbg !1897
    #dbg_value(float %81, !1780, !DIExpression(), !1802)
    #dbg_value(i32 -1, !1773, !DIExpression(), !1802)
  %82 = load i32, ptr %75, align 4, !dbg !1898
  %83 = load i8, ptr addrspace(271) %33, align 4, !dbg !1899
  %84 = zext i8 %83 to i32, !dbg !1900
  call void @BtlCharApi_GetNodePos(i32 noundef %82, i32 noundef %84, ptr noundef nonnull %9) #6, !dbg !1901
    #dbg_value(float 5.000000e-01, !1782, !DIExpression(), !1802)
  %85 = load i8, ptr addrspace(271) %33, align 4, !dbg !1902
  %86 = zext i8 %85 to i32, !dbg !1903
  call void @BtlOpp_GetNodePos(ptr noundef nonnull %0, i32 noundef %86, ptr noundef nonnull %10) #6, !dbg !1904
  call void @Vec4_Lerp(ptr noundef nonnull %2, ptr noundef nonnull %9, ptr noundef nonnull %10, float noundef 5.000000e-01) #6, !dbg !1905
    #dbg_value(i32 -1, !1776, !DIExpression(), !1802)
  %87 = load i32, ptr %75, align 4, !dbg !1906
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1, !dbg !1907
  %89 = load i8, ptr addrspace(271) %88, align 1, !dbg !1907
  %90 = zext i8 %89 to i32, !dbg !1908
  call void @BtlCharApi_GetNodePos(i32 noundef %87, i32 noundef %90, ptr noundef nonnull %9) #6, !dbg !1909
  %91 = load i8, ptr addrspace(271) %88, align 1, !dbg !1910
  %92 = zext i8 %91 to i32, !dbg !1911
  call void @BtlOpp_GetNodePos(ptr noundef nonnull %0, i32 noundef %92, ptr noundef nonnull %10) #6, !dbg !1912
  call void @Vec4_Lerp(ptr noundef nonnull %11, ptr noundef nonnull %9, ptr noundef nonnull %10, float noundef 5.000000e-01) #6, !dbg !1913
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %11, ptr noundef nonnull %2) #6, !dbg !1914
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %2) #6, !dbg !1915
  %93 = and i32 %38, 1, !dbg !1916
  %94 = icmp eq i32 %93, 0, !dbg !1918
  br i1 %94, label %127, label %95, !dbg !1919

95:                                               ; preds = %78
  call void @Vec4_SetZeroW1(ptr noundef nonnull %2) #6, !dbg !1920
  call void @Vec4_SetZeroW1(ptr noundef nonnull %3) #6, !dbg !1922
  %96 = load i8, ptr addrspace(271) %33, align 4, !dbg !1923
  %97 = zext i8 %96 to i32, !dbg !1924
  %98 = or disjoint i32 %97, 536870912, !dbg !1925
    #dbg_value(i32 %98, !1773, !DIExpression(), !1802)
  %99 = load i8, ptr addrspace(271) %88, align 1, !dbg !1926
  %100 = zext i8 %99 to i32, !dbg !1927
  %101 = or disjoint i32 %100, 536870912, !dbg !1928
    #dbg_value(i32 %101, !1776, !DIExpression(), !1802)
  br label %127, !dbg !1929

102:                                              ; preds = %69
    #dbg_value(float %77, !1780, !DIExpression(), !1802)
  %103 = and i32 %38, 1, !dbg !1930
  %104 = icmp eq i32 %103, 0, !dbg !1932
  br i1 %104, label %111, label %105, !dbg !1933

105:                                              ; preds = %102
  call void @Vec4_SetZeroW1(ptr noundef nonnull %2) #6, !dbg !1934
  call void @Vec4_SetZeroW1(ptr noundef nonnull %3) #6, !dbg !1936
  %106 = load i8, ptr addrspace(271) %33, align 4, !dbg !1937
  %107 = zext i8 %106 to i32, !dbg !1938
    #dbg_value(i32 %107, !1773, !DIExpression(), !1802)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1, !dbg !1939
  %109 = load i8, ptr addrspace(271) %108, align 1, !dbg !1940
  %110 = zext i8 %109 to i32, !dbg !1941
    #dbg_value(i32 %110, !1776, !DIExpression(), !1802)
  br label %119, !dbg !1942

111:                                              ; preds = %102
    #dbg_value(i32 -1, !1773, !DIExpression(), !1802)
  %112 = load i32, ptr %75, align 4, !dbg !1943
  %113 = load i8, ptr addrspace(271) %33, align 4, !dbg !1945
  %114 = zext i8 %113 to i32, !dbg !1946
  call void @BtlCharApi_GetNodePos(i32 noundef %112, i32 noundef %114, ptr noundef nonnull %2) #6, !dbg !1947
    #dbg_value(i32 -1, !1776, !DIExpression(), !1802)
  %115 = load i32, ptr %75, align 4, !dbg !1948
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1, !dbg !1949
  %117 = load i8, ptr addrspace(271) %116, align 1, !dbg !1949
  %118 = zext i8 %117 to i32, !dbg !1950
  call void @BtlCharApi_GetNodePos(i32 noundef %115, i32 noundef %118, ptr noundef nonnull %12) #6, !dbg !1951
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %12, ptr noundef nonnull %2) #6, !dbg !1952
  br label %119

119:                                              ; preds = %111, %105
  %120 = phi i32 [ %110, %105 ], [ -1, %111 ], !dbg !1953
  %121 = phi i32 [ %107, %105 ], [ -1, %111 ], !dbg !1953
    #dbg_value(i32 %121, !1773, !DIExpression(), !1802)
    #dbg_value(i32 %120, !1776, !DIExpression(), !1802)
  %122 = call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #6, !dbg !1954
  %123 = addrspacecast ptr %122 to ptr addrspace(271), !dbg !1955
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 4000, !dbg !1956
  %125 = load ptr addrspace(271), ptr addrspace(271) %124, align 4, !dbg !1957
    #dbg_value(ptr addrspace(271) %125, !1796, !DIExpression(), !1958)
    #dbg_value(ptr %4, !1800, !DIExpression(), !1958)
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !1959
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %126) #6, !dbg !1960
  br label %127

127:                                              ; preds = %119, %95, %78, %61
  %128 = phi float [ %44, %61 ], [ %81, %95 ], [ %81, %78 ], [ %77, %119 ], !dbg !1961
  %129 = phi float [ %43, %61 ], [ %74, %95 ], [ %74, %78 ], [ %74, %119 ], !dbg !1961
  %130 = phi i32 [ %62, %61 ], [ %101, %95 ], [ -1, %78 ], [ %120, %119 ], !dbg !1961
  %131 = phi i32 [ %63, %61 ], [ %98, %95 ], [ -1, %78 ], [ %121, %119 ], !dbg !1961
    #dbg_value(i32 %131, !1773, !DIExpression(), !1802)
    #dbg_value(i32 %130, !1776, !DIExpression(), !1802)
    #dbg_value(float %129, !1779, !DIExpression(), !1802)
    #dbg_value(float %128, !1780, !DIExpression(), !1802)
  %132 = and i32 %38, 8, !dbg !1962
  %133 = icmp eq i32 %132, 0, !dbg !1964
  br i1 %133, label %146, label %134, !dbg !1965

134:                                              ; preds = %127
  %135 = and i32 %38, 4, !dbg !1966
  %136 = icmp eq i32 %135, 0, !dbg !1969
  br i1 %136, label %142, label %137, !dbg !1970

137:                                              ; preds = %134
  call void @Vec4_SetZeroW1(ptr noundef nonnull %5) #6, !dbg !1971
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 2, !dbg !1973
  %139 = load i8, ptr addrspace(271) %138, align 2, !dbg !1973
  %140 = zext i8 %139 to i32, !dbg !1974
  %141 = or disjoint i32 %140, 1073741824, !dbg !1975
    #dbg_value(i32 %141, !1777, !DIExpression(), !1802)
  br label %171, !dbg !1976

142:                                              ; preds = %134
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 2, !dbg !1977
  %144 = load i8, ptr addrspace(271) %143, align 2, !dbg !1977
  %145 = zext i8 %144 to i32, !dbg !1979
  call void @BtlOpp_GetNodePos(ptr noundef nonnull %0, i32 noundef %145, ptr noundef nonnull %5) #6, !dbg !1980
    #dbg_value(i32 -1, !1777, !DIExpression(), !1802)
  br label %171

146:                                              ; preds = %127
  %147 = and i32 %38, 256, !dbg !1981
  %148 = icmp eq i32 %147, 0, !dbg !1983
  %149 = and i32 %38, 4, !dbg !1984
  %150 = icmp eq i32 %149, 0, !dbg !1984
  br i1 %148, label %160, label %151, !dbg !1985

151:                                              ; preds = %146
  br i1 %150, label %157, label %152, !dbg !1986

152:                                              ; preds = %151
  call void @Vec4_SetZeroW1(ptr noundef nonnull %5) #6, !dbg !1989
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 2, !dbg !1991
  %154 = load i8, ptr addrspace(271) %153, align 2, !dbg !1991
  %155 = zext i8 %154 to i32, !dbg !1992
  %156 = or disjoint i32 %155, 536870912, !dbg !1993
    #dbg_value(i32 %156, !1777, !DIExpression(), !1802)
  br label %171, !dbg !1994

157:                                              ; preds = %151
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1995
  %159 = load i32, ptr %158, align 4, !dbg !1995
  call void @BtlCharApi_GetNodePos(i32 noundef %159, i32 noundef 3, ptr noundef nonnull %13) #6, !dbg !1997
  call void @BtlOpp_GetNodePos(ptr noundef nonnull %0, i32 noundef 3, ptr noundef nonnull %14) #6, !dbg !1998
    #dbg_value(i32 -1, !1777, !DIExpression(), !1802)
  call void @Vec4_Lerp(ptr noundef nonnull %5, ptr noundef nonnull %13, ptr noundef nonnull %14, float noundef 5.000000e-01) #6, !dbg !1999
  br label %171

160:                                              ; preds = %146
  br i1 %150, label %165, label %161, !dbg !2000

161:                                              ; preds = %160
  call void @Vec4_SetZeroW1(ptr noundef nonnull %5) #6, !dbg !2003
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 2, !dbg !2005
  %163 = load i8, ptr addrspace(271) %162, align 2, !dbg !2006
  %164 = zext i8 %163 to i32, !dbg !2007
    #dbg_value(i32 %164, !1777, !DIExpression(), !1802)
  br label %171, !dbg !2008

165:                                              ; preds = %160
  %166 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2009
  %167 = load i32, ptr %166, align 4, !dbg !2009
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 2, !dbg !2011
  %169 = load i8, ptr addrspace(271) %168, align 2, !dbg !2011
  %170 = zext i8 %169 to i32, !dbg !2012
  call void @BtlCharApi_GetNodePos(i32 noundef %167, i32 noundef %170, ptr noundef nonnull %5) #6, !dbg !2013
    #dbg_value(i32 -1, !1777, !DIExpression(), !1802)
  br label %171

171:                                              ; preds = %157, %152, %165, %161, %137, %142
  %172 = phi i32 [ %141, %137 ], [ -1, %142 ], [ %156, %152 ], [ -1, %157 ], [ %164, %161 ], [ -1, %165 ], !dbg !2014
    #dbg_value(i32 %172, !1777, !DIExpression(), !1802)
  %173 = and i32 %38, 32, !dbg !2015
  %174 = icmp eq i32 %173, 0, !dbg !2017
  br i1 %174, label %187, label %175, !dbg !2018

175:                                              ; preds = %171
  %176 = and i32 %38, 16, !dbg !2019
  %177 = icmp eq i32 %176, 0, !dbg !2022
  br i1 %177, label %183, label %178, !dbg !2023

178:                                              ; preds = %175
  call void @Vec4_SetZeroW1(ptr noundef nonnull %6) #6, !dbg !2024
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 3, !dbg !2026
  %180 = load i8, ptr addrspace(271) %179, align 1, !dbg !2026
  %181 = zext i8 %180 to i32, !dbg !2027
  %182 = or disjoint i32 %181, 1073741824, !dbg !2028
    #dbg_value(i32 %182, !1778, !DIExpression(), !1802)
  br label %212, !dbg !2029

183:                                              ; preds = %175
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 3, !dbg !2030
  %185 = load i8, ptr addrspace(271) %184, align 1, !dbg !2030
  %186 = zext i8 %185 to i32, !dbg !2032
  call void @BtlOpp_GetNodePos(ptr noundef nonnull %0, i32 noundef %186, ptr noundef nonnull %13) #6, !dbg !2033
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %13, ptr noundef nonnull %5) #6, !dbg !2034
    #dbg_value(i32 -1, !1778, !DIExpression(), !1802)
  br label %212

187:                                              ; preds = %171
  %188 = and i32 %38, 512, !dbg !2035
  %189 = icmp eq i32 %188, 0, !dbg !2037
  %190 = and i32 %38, 16, !dbg !2038
  %191 = icmp eq i32 %190, 0, !dbg !2038
  br i1 %189, label %201, label %192, !dbg !2039

192:                                              ; preds = %187
  br i1 %191, label %198, label %193, !dbg !2040

193:                                              ; preds = %192
  call void @Vec4_SetZeroW1(ptr noundef nonnull %6) #6, !dbg !2043
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 3, !dbg !2045
  %195 = load i8, ptr addrspace(271) %194, align 1, !dbg !2045
  %196 = zext i8 %195 to i32, !dbg !2046
  %197 = or disjoint i32 %196, 536870912, !dbg !2047
    #dbg_value(i32 %197, !1778, !DIExpression(), !1802)
  br label %212, !dbg !2048

198:                                              ; preds = %192
  %199 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2049
  %200 = load i32, ptr %199, align 4, !dbg !2049
  call void @BtlCharApi_GetNodePos(i32 noundef %200, i32 noundef 3, ptr noundef nonnull %13) #6, !dbg !2051
  call void @BtlOpp_GetNodePos(ptr noundef nonnull %0, i32 noundef 3, ptr noundef nonnull %14) #6, !dbg !2052
    #dbg_value(i32 -1, !1778, !DIExpression(), !1802)
  call void @Vec4_Lerp(ptr noundef nonnull %15, ptr noundef nonnull %13, ptr noundef nonnull %14, float noundef 5.000000e-01) #6, !dbg !2053
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %15, ptr noundef nonnull %5) #6, !dbg !2054
  br label %212

201:                                              ; preds = %187
  br i1 %191, label %206, label %202, !dbg !2055

202:                                              ; preds = %201
  call void @Vec4_SetZeroW1(ptr noundef nonnull %6) #6, !dbg !2058
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 3, !dbg !2060
  %204 = load i8, ptr addrspace(271) %203, align 1, !dbg !2061
  %205 = zext i8 %204 to i32, !dbg !2062
    #dbg_value(i32 %205, !1778, !DIExpression(), !1802)
  br label %212, !dbg !2063

206:                                              ; preds = %201
  %207 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2064
  %208 = load i32, ptr %207, align 4, !dbg !2064
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 3, !dbg !2066
  %210 = load i8, ptr addrspace(271) %209, align 1, !dbg !2066
  %211 = zext i8 %210 to i32, !dbg !2067
  call void @BtlCharApi_GetNodePos(i32 noundef %208, i32 noundef %211, ptr noundef nonnull %13) #6, !dbg !2068
    #dbg_value(i32 -1, !1778, !DIExpression(), !1802)
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %13, ptr noundef nonnull %5) #6, !dbg !2069
  br label %212

212:                                              ; preds = %198, %193, %206, %202, %178, %183
  %213 = phi i32 [ %182, %178 ], [ -1, %183 ], [ %197, %193 ], [ -1, %198 ], [ %205, %202 ], [ -1, %206 ], !dbg !2070
    #dbg_value(i32 %213, !1778, !DIExpression(), !1802)
  %214 = and i32 %38, 1024, !dbg !2071
  %215 = icmp eq i32 %214, 0, !dbg !2073
  br i1 %215, label %218, label %216, !dbg !2074

216:                                              ; preds = %212
  %217 = call float @BtlUtil_MaxF(float noundef %128, float noundef 1.500000e+01) #6, !dbg !2075
    #dbg_value(float %217, !1780, !DIExpression(), !1802)
  br label %218, !dbg !2077

218:                                              ; preds = %216, %212
  %219 = phi float [ %217, %216 ], [ %128, %212 ], !dbg !1802
    #dbg_value(float %219, !1780, !DIExpression(), !1802)
    #dbg_value(float 0x400921FB40000000, !1781, !DIExpression(), !1802)
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !2078
  %221 = load float, ptr addrspace(271) %220, align 4, !dbg !2078
  %222 = fmul float %221, 0x400921FB40000000, !dbg !2079
  %223 = fdiv float %222, 1.800000e+02, !dbg !2080
  %224 = fadd float %129, %223, !dbg !2081
  %225 = call float @BtlUtil_WrapAngle(float noundef %224) #6, !dbg !2082
    #dbg_value(float %225, !1783, !DIExpression(), !1802)
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 8, !dbg !2083
  %227 = load float, ptr addrspace(271) %226, align 4, !dbg !2083
  %228 = fmul float %227, 0x400921FB40000000, !dbg !2084
  %229 = fdiv float %228, 1.800000e+02, !dbg !2085
    #dbg_value(float %229, !1784, !DIExpression(), !1802)
    #dbg_value(float poison, !1785, !DIExpression(), !1802)
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !2086
  %231 = load float, ptr addrspace(271) %230, align 4, !dbg !2086
  %232 = fmul float %231, 0x400921FB40000000, !dbg !2087
  %233 = fdiv float %232, 1.800000e+02, !dbg !2088
    #dbg_value(float %233, !1786, !DIExpression(), !1802)
    #dbg_value(float poison, !1787, !DIExpression(), !1802)
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24, !dbg !2089
  %235 = load float, ptr addrspace(271) %234, align 4, !dbg !2089
  %236 = fmul float %219, %235, !dbg !2090
    #dbg_value(float %236, !1788, !DIExpression(), !1802)
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 28, !dbg !2091
  %238 = load float, ptr addrspace(271) %237, align 4, !dbg !2091
  %239 = fmul float %238, 3.000000e+01, !dbg !2092
  %240 = fptosi float %239 to i32, !dbg !2093
    #dbg_value(i32 %240, !1789, !DIExpression(), !1802)
  %241 = call i32 @llvm.smax.i32(i32 %240, i32 1), !dbg !2094
    #dbg_value(i32 %241, !1789, !DIExpression(), !1802)
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !2096
  %243 = load i16, ptr addrspace(271) %242, align 4, !dbg !2097
  %244 = zext i16 %243 to i32, !dbg !2098
    #dbg_value(i32 %244, !1790, !DIExpression(), !1802)
  %245 = and i32 %38, 64, !dbg !2099
  %246 = icmp eq i32 %245, 0, !dbg !2101
  br i1 %246, label %248, label %247, !dbg !2102

247:                                              ; preds = %218
  call void @ChrCam_BlendToCut(ptr noundef nonnull %0, ptr noundef nonnull %3, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %6, i32 noundef %130, i32 noundef %213, float noundef %229, float noundef %233, float noundef %236, i32 noundef %241, i32 noundef %244) #7, !dbg !2103
  br label %256, !dbg !2105

248:                                              ; preds = %218
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 20, !dbg !2106
  %250 = load float, ptr addrspace(271) %249, align 4, !dbg !2106
  %251 = fmul float %219, %250, !dbg !2107
    #dbg_value(float %251, !1787, !DIExpression(), !1802)
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !2108
  %253 = load float, ptr addrspace(271) %252, align 4, !dbg !2108
  %254 = fmul float %253, 0x400921FB40000000, !dbg !2109
  %255 = fdiv float %254, 1.800000e+02, !dbg !2110
    #dbg_value(float %255, !1785, !DIExpression(), !1802)
  call void @ChrCam_SetCut(ptr noundef nonnull %0, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %5, ptr noundef nonnull %6, i32 noundef %131, float noundef %225, float noundef %229, float noundef %255, float noundef %233, float noundef %251, float noundef %236, i32 noundef %130, i32 noundef %172, i32 noundef %213, i32 noundef %241, i32 noundef %244) #7, !dbg !2111
  br label %256

256:                                              ; preds = %20, %247, %248, %28, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !2113
  ret void, !dbg !2114
}

; Function Attrs: noimplicitfloat
declare !dbg !2115 dso_local void @BtlOpp_GetTargetRot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2116 dso_local float @BtlOpp_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2117 dso_local void @Vec4_SetZeroW1(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2120 dso_local void @BtlOpp_GetNodePos(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2123 dso_local ptr @BtlOpp_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2124 dso_local float @BtlUtil_MaxF(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_EndCut(ptr noundef %0) local_unnamed_addr #0 !dbg !2125 {
    #dbg_value(ptr %0, !2127, !DIExpression(), !2129)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !2130
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2131
    #dbg_value(ptr addrspace(271) %3, !2128, !DIExpression(), !2129)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !2132
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2132
  %6 = and i32 %5, 4, !dbg !2134
  %7 = icmp eq i32 %6, 0, !dbg !2135
  br i1 %7, label %10, label %8, !dbg !2136

8:                                                ; preds = %1
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #6, !dbg !2137
  %9 = load i32, ptr addrspace(271) %4, align 4, !dbg !2139
  br label %10, !dbg !2141

10:                                               ; preds = %8, %1
  %11 = phi i32 [ %9, %8 ], [ %5, %1 ], !dbg !2139
  %12 = and i32 %11, 32, !dbg !2142
  %13 = icmp eq i32 %12, 0, !dbg !2143
  br i1 %13, label %15, label %14, !dbg !2144

14:                                               ; preds = %10
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 209) #6, !dbg !2145
  br label %15, !dbg !2147

15:                                               ; preds = %14, %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 152, !dbg !2148
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !2149
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2150
  ret void, !dbg !2151
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!40, !41, !42, !43, !44, !45, !46}
!llvm.ident = !{!47}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_char_cam_modes.c", directory: "/src")
!2 = !{!3, !14, !18, !19, !4}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !6, line: 13, baseType: !7)
!6 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !6, line: 8, size: 128, elements: !8)
!8 = !{!9, !11, !12, !13}
!9 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !7, file: !6, line: 9, baseType: !10, size: 32)
!10 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!11 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !7, file: !6, line: 10, baseType: !10, size: 32, offset: 32)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !7, file: !6, line: 11, baseType: !10, size: 32, offset: 64)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !7, file: !6, line: 12, baseType: !10, size: 32, offset: 96)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !16, line: 14, baseType: !17)
!16 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!17 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !16, line: 21, baseType: !10)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamCutDef", file: !22, line: 143, baseType: !23)
!22 = !DIFile(filename: "include/battle/btl_char_cam.h", directory: "/src")
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamCutDef", file: !22, line: 129, size: 288, elements: !24)
!24 = !{!25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !39}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "nodeA", scope: !23, file: !22, line: 130, baseType: !15, size: 8)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "nodeA2", scope: !23, file: !22, line: 131, baseType: !15, size: 8, offset: 8)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "nodeC", scope: !23, file: !22, line: 132, baseType: !15, size: 8, offset: 16)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "nodeC2", scope: !23, file: !22, line: 133, baseType: !15, size: 8, offset: 24)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !23, file: !22, line: 134, baseType: !18, size: 32, offset: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "yawDelta", scope: !23, file: !22, line: 135, baseType: !18, size: 32, offset: 64)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !23, file: !22, line: 136, baseType: !18, size: 32, offset: 96)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "pitchDelta", scope: !23, file: !22, line: 137, baseType: !18, size: 32, offset: 128)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !23, file: !22, line: 138, baseType: !18, size: 32, offset: 160)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "distDelta", scope: !23, file: !22, line: 139, baseType: !18, size: 32, offset: 192)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !23, file: !22, line: 140, baseType: !18, size: 32, offset: 224)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "cutFlags", scope: !23, file: !22, line: 141, baseType: !37, size: 16, offset: 256)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !16, line: 16, baseType: !38)
!38 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !23, file: !22, line: 142, baseType: !37, size: 16, offset: 272)
!40 = !{i32 7, !"Dwarf Version", i32 4}
!41 = !{i32 2, !"Debug Info Version", i32 3}
!42 = !{i32 1, !"wchar_size", i32 2}
!43 = !{i32 8, !"PIC Level", i32 2}
!44 = !{i32 7, !"uwtable", i32 2}
!45 = !{i32 1, !"MaxTLSAlign", i32 65536}
!46 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!47 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!48 = distinct !DISubprogram(name: "ChrCam_CalcFixed", scope: !49, file: !49, line: 11, type: !50, scopeLine: 11, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !150, keyInstructions: true)
!49 = !DIFile(filename: "src/battle/btl_char_cam_modes.c", directory: "/src")
!50 = !DISubroutineType(types: !51)
!51 = !{null, !52, !149, !149, !149}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamChr", file: !22, line: 173, baseType: !54)
!54 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamChr", file: !22, line: 161, size: 45056, elements: !55)
!55 = !{!56, !59, !60, !61, !62, !72, !76, !107, !140, !144, !145}
!56 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !54, file: !22, line: 162, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !16, line: 17, baseType: !58)
!58 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !54, file: !22, line: 163, baseType: !57, size: 32, offset: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !54, file: !22, line: 164, baseType: !57, size: 32, offset: 64)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !54, file: !22, line: 165, baseType: !57, size: 32, offset: 96)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !54, file: !22, line: 166, baseType: !63, size: 1216, offset: 128)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamBody", file: !22, line: 158, baseType: !64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamBody", file: !22, line: 154, size: 1216, elements: !65)
!65 = !{!66, !67, !71}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !64, file: !22, line: 155, baseType: !5, size: 128)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !64, file: !22, line: 156, baseType: !68, size: 1056, offset: 128)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 1056, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 132)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !64, file: !22, line: 157, baseType: !18, size: 32, offset: 1184)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !54, file: !22, line: 167, baseType: !73, size: 7104, offset: 1344)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 7104, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 888)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "cam", scope: !54, file: !22, line: 168, baseType: !77, size: 1280, offset: 8448)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCam", file: !22, line: 69, baseType: !78)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCam", file: !22, line: 50, size: 1280, elements: !79)
!79 = !{!80, !81, !82, !83, !84, !85, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "eye", scope: !78, file: !22, line: 51, baseType: !5, size: 128)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !78, file: !22, line: 52, baseType: !5, size: 128, offset: 128)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !78, file: !22, line: 53, baseType: !5, size: 128, offset: 256)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !78, file: !22, line: 54, baseType: !5, size: 128, offset: 384)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !78, file: !22, line: 55, baseType: !5, size: 128, offset: 512)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "shake", scope: !78, file: !22, line: 56, baseType: !86, size: 256, offset: 640)
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "CamShake", file: !87, line: 122, baseType: !88)
!87 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/src")
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CamShake", file: !87, line: 119, size: 256, elements: !89)
!89 = !{!90, !94}
!90 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !88, file: !87, line: 120, baseType: !91, size: 128)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 128, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 4)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "strength", scope: !88, file: !87, line: 121, baseType: !91, size: 128, offset: 128)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "hitObj", scope: !78, file: !22, line: 57, baseType: !57, size: 32, offset: 896)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !78, file: !22, line: 58, baseType: !57, size: 32, offset: 928)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "hitFrac", scope: !78, file: !22, line: 59, baseType: !18, size: 32, offset: 960)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "distMode", scope: !78, file: !22, line: 60, baseType: !57, size: 32, offset: 992)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !78, file: !22, line: 61, baseType: !18, size: 32, offset: 1024)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "yawStep", scope: !78, file: !22, line: 62, baseType: !18, size: 32, offset: 1056)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !78, file: !22, line: 63, baseType: !18, size: 32, offset: 1088)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "yawOfs", scope: !78, file: !22, line: 64, baseType: !18, size: 32, offset: 1120)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "bob", scope: !78, file: !22, line: 65, baseType: !18, size: 32, offset: 1152)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !78, file: !22, line: 66, baseType: !18, size: 32, offset: 1184)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !78, file: !22, line: 67, baseType: !57, size: 32, offset: 1216)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !78, file: !22, line: 68, baseType: !57, size: 32, offset: 1248)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "cut", scope: !54, file: !22, line: 169, baseType: !108, size: 1408, offset: 9728)
!108 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamCut", file: !22, line: 108, baseType: !109)
!109 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamCut", file: !22, line: 84, size: 1408, elements: !110)
!110 = !{!111, !112, !113, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136}
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !109, file: !22, line: 85, baseType: !57, size: 32)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !109, file: !22, line: 86, baseType: !57, size: 32, offset: 32)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !109, file: !22, line: 87, baseType: !114, size: 64, offset: 64)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 64, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 8)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "vecA", scope: !109, file: !22, line: 88, baseType: !5, size: 128, offset: 128)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "vecADelta", scope: !109, file: !22, line: 89, baseType: !5, size: 128, offset: 256)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "vecB", scope: !109, file: !22, line: 90, baseType: !5, size: 128, offset: 384)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "vecBDelta", scope: !109, file: !22, line: 91, baseType: !5, size: 128, offset: 512)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "vecC", scope: !109, file: !22, line: 92, baseType: !5, size: 128, offset: 640)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "vecCDelta", scope: !109, file: !22, line: 93, baseType: !5, size: 128, offset: 768)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "valA", scope: !109, file: !22, line: 94, baseType: !18, size: 32, offset: 896)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "valADelta", scope: !109, file: !22, line: 95, baseType: !18, size: 32, offset: 928)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "valB", scope: !109, file: !22, line: 96, baseType: !18, size: 32, offset: 960)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "valBDelta", scope: !109, file: !22, line: 97, baseType: !18, size: 32, offset: 992)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "valC", scope: !109, file: !22, line: 98, baseType: !18, size: 32, offset: 1024)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "valCDelta", scope: !109, file: !22, line: 99, baseType: !18, size: 32, offset: 1056)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk88", scope: !109, file: !22, line: 100, baseType: !57, size: 32, offset: 1088)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !109, file: !22, line: 101, baseType: !57, size: 32, offset: 1120)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !109, file: !22, line: 102, baseType: !57, size: 32, offset: 1152)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk94", scope: !109, file: !22, line: 103, baseType: !57, size: 32, offset: 1184)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !109, file: !22, line: 104, baseType: !57, size: 32, offset: 1216)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !109, file: !22, line: 105, baseType: !57, size: 32, offset: 1248)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !109, file: !22, line: 106, baseType: !57, size: 32, offset: 1280)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !109, file: !22, line: 107, baseType: !137, size: 96, offset: 1312)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 96, elements: !138)
!138 = !{!139}
!139 = !DISubrange(count: 12)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk570", scope: !54, file: !22, line: 170, baseType: !141, size: 8224, offset: 11136)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 8224, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 1028)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unk974", scope: !54, file: !22, line: 171, baseType: !57, size: 32, offset: 19360)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk978", scope: !54, file: !22, line: 172, baseType: !146, size: 25664, offset: 19392)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 25664, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 3208)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!150 = !{!151, !152, !153, !154, !155, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !183}
!151 = !DILocalVariable(name: "chr", arg: 1, scope: !48, file: !49, line: 11, type: !52)
!152 = !DILocalVariable(name: "eye", arg: 2, scope: !48, file: !49, line: 11, type: !149)
!153 = !DILocalVariable(name: "rot", arg: 3, scope: !48, file: !49, line: 11, type: !149)
!154 = !DILocalVariable(name: "target", arg: 4, scope: !48, file: !49, line: 11, type: !149)
!155 = !DILocalVariable(name: "cam", scope: !48, file: !49, line: 12, type: !156)
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!157 = !DILocalVariable(name: "pos", scope: !48, file: !49, line: 13, type: !5)
!158 = !DILocalVariable(name: "opp", scope: !48, file: !49, line: 14, type: !5)
!159 = !DILocalVariable(name: "toOpp", scope: !48, file: !49, line: 15, type: !5)
!160 = !DILocalVariable(name: "dir", scope: !48, file: !49, line: 16, type: !5)
!161 = !DILocalVariable(name: "ofs", scope: !48, file: !49, line: 17, type: !5)
!162 = !DILocalVariable(name: "out", scope: !48, file: !49, line: 18, type: !5)
!163 = !DILocalVariable(name: "ang", scope: !48, file: !49, line: 19, type: !5)
!164 = !DILocalVariable(name: "ang2", scope: !48, file: !49, line: 20, type: !5)
!165 = !DILocalVariable(name: "scale", scope: !48, file: !49, line: 21, type: !18)
!166 = !DILocalVariable(name: "len", scope: !48, file: !49, line: 22, type: !18)
!167 = !DILocalVariable(name: "a", scope: !48, file: !49, line: 23, type: !18)
!168 = !DILocalVariable(name: "b", scope: !48, file: !49, line: 24, type: !18)
!169 = !DILocalVariable(name: "horiz", scope: !48, file: !49, line: 25, type: !18)
!170 = !DILocalVariable(name: "yaw", scope: !48, file: !49, line: 26, type: !18)
!171 = !DILocalVariable(name: "camYaw", scope: !48, file: !49, line: 27, type: !18)
!172 = !DILocalVariable(name: "sign", scope: !48, file: !49, line: 28, type: !18)
!173 = !DILocalVariable(name: "s", scope: !48, file: !49, line: 29, type: !18)
!174 = !DILocalVariable(name: "c", scope: !48, file: !49, line: 30, type: !18)
!175 = !DILocalVariable(name: "t", scope: !48, file: !49, line: 31, type: !18)
!176 = !DILocalVariable(name: "y", scope: !48, file: !49, line: 32, type: !18)
!177 = !DILocalVariable(name: "maxPitch", scope: !48, file: !49, line: 33, type: !18)
!178 = !DILocalVariable(name: "pitch", scope: !48, file: !49, line: 34, type: !18)
!179 = !DILocalVariable(name: "k", scope: !48, file: !49, line: 35, type: !18)
!180 = !DILocalVariable(name: "base", scope: !48, file: !49, line: 36, type: !18)
!181 = !DILocalVariable(name: "__r2l1", scope: !182, file: !49, line: 39, type: !149)
!182 = distinct !DILexicalBlock(scope: !48, file: !49, line: 39, column: 6)
!183 = !DILocalVariable(name: "__r2l2", scope: !182, file: !49, line: 39, type: !149)
!184 = distinct !DIAssignID()
!185 = !DILocation(line: 0, scope: !48)
!186 = distinct !DIAssignID()
!187 = distinct !DIAssignID()
!188 = distinct !DIAssignID()
!189 = distinct !DIAssignID()
!190 = distinct !DIAssignID()
!191 = distinct !DIAssignID()
!192 = !DILocation(line: 12, column: 41, scope: !48, atomGroup: 1, atomRank: 3)
!193 = !DILocation(line: 12, column: 35, scope: !48, atomGroup: 1, atomRank: 2)
!194 = !DILocation(line: 13, column: 5, scope: !48)
!195 = !DILocation(line: 14, column: 5, scope: !48)
!196 = !DILocation(line: 15, column: 5, scope: !48)
!197 = !DILocation(line: 16, column: 5, scope: !48)
!198 = !DILocation(line: 17, column: 5, scope: !48)
!199 = !DILocation(line: 19, column: 5, scope: !48)
!200 = !DILocation(line: 20, column: 5, scope: !48)
!201 = !DILocation(line: 38, column: 39, scope: !48)
!202 = !DILocation(line: 38, column: 13, scope: !48, atomGroup: 2, atomRank: 2)
!203 = !DILocation(line: 39, column: 31, scope: !182)
!204 = !DILocation(line: 0, scope: !182)
!205 = !DILocation(line: 39, column: 87, scope: !182)
!206 = !DILocation(line: 40, column: 5, scope: !48)
!207 = !DILocation(line: 41, column: 5, scope: !48)
!208 = !DILocation(line: 42, column: 16, scope: !48)
!209 = !DILocation(line: 42, column: 11, scope: !48)
!210 = !DILocation(line: 42, column: 13, scope: !48)
!211 = !DILocation(line: 42, column: 13, scope: !48, atomGroup: 5, atomRank: 2)
!212 = !DILocation(line: 42, column: 13, scope: !48, atomGroup: 5, atomRank: 1)
!213 = distinct !DIAssignID()
!214 = !DILocation(line: 43, column: 11, scope: !48, atomGroup: 6, atomRank: 2)
!215 = !DILocation(line: 44, column: 13, scope: !216, atomGroup: 7, atomRank: 2)
!216 = distinct !DILexicalBlock(scope: !48, file: !49, line: 44, column: 9)
!217 = !DILocation(line: 44, column: 13, scope: !216, atomGroup: 7, atomRank: 1)
!218 = !DILocation(line: 45, column: 9, scope: !219)
!219 = distinct !DILexicalBlock(scope: !216, file: !49, line: 44, column: 30)
!220 = !DILocation(line: 46, column: 5, scope: !219)
!221 = !DILocation(line: 47, column: 48, scope: !222)
!222 = distinct !DILexicalBlock(scope: !216, file: !49, line: 46, column: 12)
!223 = !DILocation(line: 47, column: 9, scope: !222)
!224 = !DILocation(line: 49, column: 9, scope: !48, atomGroup: 8, atomRank: 2)
!225 = !DILocation(line: 53, column: 5, scope: !48)
!226 = !DILocation(line: 54, column: 11, scope: !48, atomGroup: 12, atomRank: 1)
!227 = distinct !DIAssignID()
!228 = !DILocation(line: 55, column: 40, scope: !48)
!229 = !DILocation(line: 55, column: 14, scope: !48)
!230 = !DILocation(line: 55, column: 47, scope: !48)
!231 = !DILocation(line: 55, column: 51, scope: !48, atomGroup: 13, atomRank: 2)
!232 = !DILocation(line: 55, column: 9, scope: !48)
!233 = !DILocation(line: 55, column: 11, scope: !48, atomGroup: 13, atomRank: 1)
!234 = distinct !DIAssignID()
!235 = !DILocation(line: 56, column: 9, scope: !48)
!236 = !DILocation(line: 56, column: 11, scope: !48, atomGroup: 14, atomRank: 1)
!237 = distinct !DIAssignID()
!238 = !DILocation(line: 57, column: 5, scope: !48)
!239 = !DILocation(line: 58, column: 16, scope: !48)
!240 = !DILocation(line: 58, column: 16, scope: !48, atomGroup: 15, atomRank: 2)
!241 = !DILocation(line: 60, column: 29, scope: !242)
!242 = distinct !DILexicalBlock(scope: !48, file: !49, line: 60, column: 9)
!243 = !DILocation(line: 60, column: 23, scope: !242, atomGroup: 17, atomRank: 2)
!244 = !DILocation(line: 60, column: 23, scope: !242, atomGroup: 17, atomRank: 1)
!245 = !DILocation(line: 63, column: 15, scope: !246, atomGroup: 19, atomRank: 2)
!246 = distinct !DILexicalBlock(scope: !48, file: !49, line: 63, column: 9)
!247 = !DILocation(line: 63, column: 15, scope: !246, atomGroup: 19, atomRank: 1)
!248 = distinct !DIAssignID()
!249 = !DILocation(line: 66, column: 10, scope: !48)
!250 = !DILocation(line: 66, column: 25, scope: !48)
!251 = !DILocation(line: 66, column: 28, scope: !48, atomGroup: 21, atomRank: 2)
!252 = !DILocation(line: 67, column: 23, scope: !253, atomGroup: 22, atomRank: 2)
!253 = distinct !DILexicalBlock(scope: !48, file: !49, line: 67, column: 9)
!254 = !DILocation(line: 67, column: 23, scope: !253, atomGroup: 22, atomRank: 1)
!255 = !DILocation(line: 70, column: 11, scope: !256, atomGroup: 24, atomRank: 2)
!256 = distinct !DILexicalBlock(scope: !48, file: !49, line: 70, column: 9)
!257 = !DILocation(line: 70, column: 11, scope: !256, atomGroup: 24, atomRank: 1)
!258 = !DILocation(line: 74, column: 11, scope: !259, atomGroup: 27, atomRank: 2)
!259 = distinct !DILexicalBlock(scope: !48, file: !49, line: 74, column: 9)
!260 = !DILocation(line: 74, column: 11, scope: !259, atomGroup: 27, atomRank: 1)
!261 = !DILocation(line: 77, column: 11, scope: !48)
!262 = !DILocation(line: 77, column: 27, scope: !48, atomGroup: 29, atomRank: 2)
!263 = !DILocation(line: 78, column: 14, scope: !48)
!264 = !DILocation(line: 78, column: 37, scope: !48)
!265 = !DILocation(line: 78, column: 33, scope: !48, atomGroup: 30, atomRank: 2)
!266 = !DILocation(line: 79, column: 14, scope: !48)
!267 = !DILocation(line: 79, column: 37, scope: !48)
!268 = !DILocation(line: 79, column: 33, scope: !48, atomGroup: 31, atomRank: 2)
!269 = !DILocation(line: 80, column: 15, scope: !48)
!270 = !DILocation(line: 80, column: 26, scope: !48, atomGroup: 32, atomRank: 2)
!271 = !DILocation(line: 81, column: 11, scope: !48)
!272 = !DILocation(line: 81, column: 27, scope: !48, atomGroup: 33, atomRank: 2)
!273 = !DILocation(line: 82, column: 5, scope: !48)
!274 = !DILocation(line: 83, column: 9, scope: !48)
!275 = !DILocation(line: 83, column: 11, scope: !48, atomGroup: 34, atomRank: 1)
!276 = distinct !DIAssignID()
!277 = !DILocation(line: 84, column: 5, scope: !48)
!278 = !DILocation(line: 85, column: 46, scope: !48)
!279 = !DILocation(line: 85, column: 42, scope: !48)
!280 = !DILocation(line: 85, column: 5, scope: !48)
!281 = !DILocation(line: 87, column: 13, scope: !48, atomGroup: 36, atomRank: 2)
!282 = !DILocation(line: 89, column: 14, scope: !283)
!283 = distinct !DILexicalBlock(scope: !48, file: !49, line: 89, column: 9)
!284 = !DILocation(line: 89, column: 19, scope: !283, atomGroup: 38, atomRank: 2)
!285 = !DILocation(line: 89, column: 19, scope: !283, atomGroup: 38, atomRank: 1)
!286 = !DILocation(line: 86, column: 22, scope: !48)
!287 = !DILocation(line: 86, column: 18, scope: !48)
!288 = !DILocation(line: 86, column: 29, scope: !48, atomGroup: 35, atomRank: 2)
!289 = !DILocation(line: 92, column: 5, scope: !48)
!290 = !DILocation(line: 93, column: 11, scope: !48, atomGroup: 40, atomRank: 1)
!291 = distinct !DIAssignID()
!292 = !DILocation(line: 94, column: 5, scope: !48)
!293 = !DILocation(line: 95, column: 26, scope: !48)
!294 = !DILocation(line: 95, column: 21, scope: !48)
!295 = !DILocation(line: 95, column: 35, scope: !48)
!296 = !DILocation(line: 95, column: 57, scope: !48)
!297 = !DILocation(line: 95, column: 51, scope: !48)
!298 = !DILocation(line: 95, column: 9, scope: !48, atomGroup: 41, atomRank: 2)
!299 = !DILocation(line: 96, column: 10, scope: !48)
!300 = !DILocation(line: 96, column: 17, scope: !48, atomGroup: 42, atomRank: 1)
!301 = !DILocation(line: 97, column: 33, scope: !48)
!302 = !DILocation(line: 97, column: 11, scope: !48, atomGroup: 43, atomRank: 2)
!303 = !DILocation(line: 98, column: 22, scope: !48)
!304 = !DILocation(line: 98, column: 15, scope: !48)
!305 = !DILocation(line: 98, column: 15, scope: !48, atomGroup: 44, atomRank: 2)
!306 = !DILocation(line: 98, column: 15, scope: !48, atomGroup: 44, atomRank: 1)
!307 = !DILocation(line: 99, column: 22, scope: !48)
!308 = !DILocation(line: 99, column: 13, scope: !48)
!309 = !DILocation(line: 99, column: 15, scope: !48)
!310 = !DILocation(line: 99, column: 15, scope: !48, atomGroup: 45, atomRank: 2)
!311 = !DILocation(line: 99, column: 15, scope: !48, atomGroup: 45, atomRank: 1)
!312 = !DILocation(line: 100, column: 22, scope: !48)
!313 = !DILocation(line: 100, column: 13, scope: !48)
!314 = !DILocation(line: 100, column: 15, scope: !48)
!315 = !DILocation(line: 100, column: 15, scope: !48, atomGroup: 46, atomRank: 2)
!316 = !DILocation(line: 100, column: 15, scope: !48, atomGroup: 46, atomRank: 1)
!317 = !DILocation(line: 101, column: 13, scope: !48)
!318 = !DILocation(line: 101, column: 15, scope: !48, atomGroup: 47, atomRank: 1)
!319 = !DILocation(line: 102, column: 9, scope: !48, atomGroup: 48, atomRank: 2)
!320 = !DILocation(line: 103, column: 9, scope: !48, atomGroup: 49, atomRank: 2)
!321 = !DILocation(line: 104, column: 22, scope: !48)
!322 = !DILocation(line: 104, column: 34, scope: !48)
!323 = !DILocation(line: 104, column: 28, scope: !48)
!324 = !DILocation(line: 104, column: 24, scope: !48, atomGroup: 50, atomRank: 2)
!325 = !DILocation(line: 105, column: 17, scope: !48, atomGroup: 51, atomRank: 2)
!326 = !DILocation(line: 106, column: 15, scope: !48)
!327 = !DILocation(line: 106, column: 27, scope: !48)
!328 = !DILocation(line: 106, column: 23, scope: !48, atomGroup: 52, atomRank: 2)
!329 = !DILocation(line: 108, column: 22, scope: !48)
!330 = !DILocation(line: 108, column: 24, scope: !48, atomGroup: 54, atomRank: 2)
!331 = !DILocation(line: 108, column: 12, scope: !48, atomGroup: 54, atomRank: 1)
!332 = !DILocation(line: 109, column: 22, scope: !48)
!333 = !DILocation(line: 109, column: 24, scope: !48, atomGroup: 55, atomRank: 2)
!334 = !DILocation(line: 109, column: 10, scope: !48)
!335 = !DILocation(line: 109, column: 12, scope: !48, atomGroup: 55, atomRank: 1)
!336 = !DILocation(line: 110, column: 22, scope: !48)
!337 = !DILocation(line: 110, column: 24, scope: !48, atomGroup: 56, atomRank: 2)
!338 = !DILocation(line: 110, column: 10, scope: !48)
!339 = !DILocation(line: 110, column: 12, scope: !48, atomGroup: 56, atomRank: 1)
!340 = !DILocation(line: 111, column: 10, scope: !48)
!341 = !DILocation(line: 111, column: 12, scope: !48, atomGroup: 57, atomRank: 1)
!342 = !DILocation(line: 112, column: 12, scope: !48, atomGroup: 58, atomRank: 1)
!343 = !DILocation(line: 113, column: 10, scope: !48)
!344 = !DILocation(line: 113, column: 12, scope: !48, atomGroup: 59, atomRank: 1)
!345 = !DILocation(line: 114, column: 10, scope: !48)
!346 = !DILocation(line: 114, column: 12, scope: !48, atomGroup: 60, atomRank: 1)
!347 = !DILocation(line: 115, column: 10, scope: !48)
!348 = !DILocation(line: 115, column: 12, scope: !48, atomGroup: 61, atomRank: 1)
!349 = !DILocation(line: 116, column: 15, scope: !48)
!350 = !DILocation(line: 116, column: 12, scope: !48)
!351 = !DILocation(line: 116, column: 12, scope: !48, atomGroup: 62, atomRank: 2)
!352 = !DILocation(line: 116, column: 12, scope: !48, atomGroup: 62, atomRank: 1)
!353 = !DILocation(line: 117, column: 1, scope: !48)
!354 = !DILocation(line: 117, column: 1, scope: !48, atomGroup: 63, atomRank: 1)
!355 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !356, file: !356, line: 69, type: !357, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!356 = !DIFile(filename: "include/battle/btl_char_cam_int.h", directory: "/src")
!357 = !DISubroutineType(types: !358)
!358 = !{!18, !57}
!359 = !DISubprogram(name: "BtlChar_GetPos", scope: !356, file: !356, line: 48, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!360 = !DISubroutineType(types: !361)
!361 = !{!362, !52}
!362 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!363 = !DISubprogram(name: "Vec4_Copy", scope: !356, file: !356, line: 14, type: !364, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!364 = !DISubroutineType(types: !365)
!365 = !{null, !149, !149}
!366 = !DISubprogram(name: "BtlOpp_GetTargetPos", scope: !356, file: !356, line: 52, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!367 = !DISubroutineType(types: !368)
!368 = !{null, !52, !149}
!369 = !DISubprogram(name: "Vec4_Sub", scope: !356, file: !356, line: 16, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !149, !149, !149}
!372 = !DISubprogram(name: "BtlOpp_GetHalfHeightDiff", scope: !356, file: !356, line: 56, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubroutineType(types: !374)
!374 = !{!18, !52}
!375 = !DISubprogram(name: "Vec3_Length", scope: !356, file: !356, line: 19, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!376 = !DISubroutineType(types: !377)
!377 = !{!18, !149}
!378 = !DISubprogram(name: "Vec4_Set", scope: !356, file: !356, line: 13, type: !379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubroutineType(types: !380)
!380 = !{null, !149, !18, !18, !18, !18}
!381 = !DISubprogram(name: "Vec4_Scale", scope: !356, file: !356, line: 17, type: !382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!382 = !DISubroutineType(types: !383)
!383 = !{null, !149, !149, !18}
!384 = !DISubprogram(name: "Mathf_Asin", scope: !356, file: !356, line: 28, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!385 = !DISubroutineType(types: !386)
!386 = !{!18, !18}
!387 = !DISubprogram(name: "Vec4_RotateEuler", scope: !356, file: !356, line: 23, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!388 = !DISubprogram(name: "BtlUtil_LengthXZ", scope: !356, file: !356, line: 35, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!389 = !DISubprogram(name: "Port_atan2f", scope: !356, file: !356, line: 10, type: !390, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = !DISubroutineType(types: !391)
!391 = !{!10, !18, !18}
!392 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !356, file: !356, line: 33, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!393 = !DISubprogram(name: "Mathf_Sin", scope: !356, file: !356, line: 25, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!394 = !DISubprogram(name: "Mathf_Cos", scope: !356, file: !356, line: 26, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!395 = !DISubprogram(name: "ChrCam_GetBob", scope: !22, file: !22, line: 178, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = distinct !DISubprogram(name: "ChrCam_CalcLockOn", scope: !49, file: !49, line: 120, type: !50, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !397, keyInstructions: true)
!397 = !{!398, !399, !400, !401, !402, !403, !404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415, !416, !417, !418, !419, !420, !421, !422, !423, !424, !425, !426, !427, !428, !429, !430, !431, !432, !433, !434, !435, !436, !438, !439}
!398 = !DILocalVariable(name: "chr", arg: 1, scope: !396, file: !49, line: 120, type: !52)
!399 = !DILocalVariable(name: "eye", arg: 2, scope: !396, file: !49, line: 120, type: !149)
!400 = !DILocalVariable(name: "rot", arg: 3, scope: !396, file: !49, line: 120, type: !149)
!401 = !DILocalVariable(name: "target", arg: 4, scope: !396, file: !49, line: 120, type: !149)
!402 = !DILocalVariable(name: "cam", scope: !396, file: !49, line: 121, type: !156)
!403 = !DILocalVariable(name: "pos", scope: !396, file: !49, line: 122, type: !5)
!404 = !DILocalVariable(name: "opp", scope: !396, file: !49, line: 123, type: !5)
!405 = !DILocalVariable(name: "toOpp", scope: !396, file: !49, line: 124, type: !5)
!406 = !DILocalVariable(name: "dir", scope: !396, file: !49, line: 125, type: !5)
!407 = !DILocalVariable(name: "ofs", scope: !396, file: !49, line: 126, type: !5)
!408 = !DILocalVariable(name: "out", scope: !396, file: !49, line: 127, type: !5)
!409 = !DILocalVariable(name: "ang", scope: !396, file: !49, line: 128, type: !5)
!410 = !DILocalVariable(name: "ang2", scope: !396, file: !49, line: 129, type: !5)
!411 = !DILocalVariable(name: "scale", scope: !396, file: !49, line: 130, type: !18)
!412 = !DILocalVariable(name: "len", scope: !396, file: !49, line: 131, type: !18)
!413 = !DILocalVariable(name: "a", scope: !396, file: !49, line: 132, type: !18)
!414 = !DILocalVariable(name: "b", scope: !396, file: !49, line: 133, type: !18)
!415 = !DILocalVariable(name: "u", scope: !396, file: !49, line: 134, type: !18)
!416 = !DILocalVariable(name: "horiz", scope: !396, file: !49, line: 135, type: !18)
!417 = !DILocalVariable(name: "ofsLen", scope: !396, file: !49, line: 136, type: !18)
!418 = !DILocalVariable(name: "yaw", scope: !396, file: !49, line: 137, type: !18)
!419 = !DILocalVariable(name: "camYaw", scope: !396, file: !49, line: 138, type: !18)
!420 = !DILocalVariable(name: "s", scope: !396, file: !49, line: 139, type: !18)
!421 = !DILocalVariable(name: "c", scope: !396, file: !49, line: 140, type: !18)
!422 = !DILocalVariable(name: "maxPitch", scope: !396, file: !49, line: 141, type: !18)
!423 = !DILocalVariable(name: "pitch", scope: !396, file: !49, line: 142, type: !18)
!424 = !DILocalVariable(name: "base", scope: !396, file: !49, line: 143, type: !18)
!425 = !DILocalVariable(name: "floorY", scope: !396, file: !49, line: 144, type: !18)
!426 = !DILocalVariable(name: "limit", scope: !396, file: !49, line: 145, type: !18)
!427 = !DILocalVariable(name: "width", scope: !396, file: !49, line: 146, type: !18)
!428 = !DILocalVariable(name: "fov", scope: !396, file: !49, line: 147, type: !18)
!429 = !DILocalVariable(name: "half", scope: !396, file: !49, line: 148, type: !18)
!430 = !DILocalVariable(name: "tn", scope: !396, file: !49, line: 149, type: !18)
!431 = !DILocalVariable(name: "spread", scope: !396, file: !49, line: 150, type: !18)
!432 = !DILocalVariable(name: "side", scope: !396, file: !49, line: 151, type: !18)
!433 = !DILocalVariable(name: "turn", scope: !396, file: !49, line: 152, type: !18)
!434 = !DILocalVariable(name: "d", scope: !396, file: !49, line: 153, type: !18)
!435 = !DILocalVariable(name: "m", scope: !396, file: !49, line: 154, type: !18)
!436 = !DILocalVariable(name: "__r2l3", scope: !437, file: !49, line: 157, type: !149)
!437 = distinct !DILexicalBlock(scope: !396, file: !49, line: 157, column: 6)
!438 = !DILocalVariable(name: "__r2l4", scope: !437, file: !49, line: 157, type: !149)
!439 = !DILocalVariable(name: "f", scope: !440, file: !49, line: 268, type: !18)
!440 = distinct !DILexicalBlock(scope: !396, file: !49, line: 268, column: 5)
!441 = distinct !DIAssignID()
!442 = !DILocation(line: 0, scope: !396)
!443 = distinct !DIAssignID()
!444 = distinct !DIAssignID()
!445 = distinct !DIAssignID()
!446 = distinct !DIAssignID()
!447 = distinct !DIAssignID()
!448 = distinct !DIAssignID()
!449 = !DILocation(line: 121, column: 41, scope: !396, atomGroup: 1, atomRank: 3)
!450 = !DILocation(line: 121, column: 35, scope: !396, atomGroup: 1, atomRank: 2)
!451 = !DILocation(line: 122, column: 5, scope: !396)
!452 = !DILocation(line: 123, column: 5, scope: !396)
!453 = !DILocation(line: 124, column: 5, scope: !396)
!454 = !DILocation(line: 125, column: 5, scope: !396)
!455 = !DILocation(line: 126, column: 5, scope: !396)
!456 = !DILocation(line: 128, column: 5, scope: !396)
!457 = !DILocation(line: 129, column: 5, scope: !396)
!458 = !DILocation(line: 156, column: 39, scope: !396)
!459 = !DILocation(line: 156, column: 13, scope: !396, atomGroup: 2, atomRank: 2)
!460 = !DILocation(line: 157, column: 31, scope: !437)
!461 = !DILocation(line: 0, scope: !437)
!462 = !DILocation(line: 157, column: 87, scope: !437)
!463 = !DILocation(line: 158, column: 14, scope: !396)
!464 = !DILocation(line: 158, column: 43, scope: !396)
!465 = !DILocation(line: 158, column: 35, scope: !396, atomGroup: 5, atomRank: 2)
!466 = !DILocation(line: 159, column: 22, scope: !467)
!467 = distinct !DILexicalBlock(scope: !396, file: !49, line: 159, column: 9)
!468 = !DILocation(line: 159, column: 16, scope: !467, atomGroup: 6, atomRank: 2)
!469 = !DILocation(line: 159, column: 16, scope: !467, atomGroup: 6, atomRank: 1)
!470 = !DILocation(line: 160, column: 15, scope: !471, atomGroup: 7, atomRank: 1)
!471 = distinct !DILexicalBlock(scope: !467, file: !49, line: 159, column: 25)
!472 = distinct !DIAssignID()
!473 = !DILocation(line: 161, column: 5, scope: !471)
!474 = !DILocation(line: 162, column: 5, scope: !396)
!475 = !DILocation(line: 163, column: 5, scope: !396)
!476 = !DILocation(line: 164, column: 16, scope: !396)
!477 = !DILocation(line: 164, column: 11, scope: !396)
!478 = !DILocation(line: 164, column: 13, scope: !396)
!479 = !DILocation(line: 164, column: 13, scope: !396, atomGroup: 8, atomRank: 2)
!480 = !DILocation(line: 164, column: 13, scope: !396, atomGroup: 8, atomRank: 1)
!481 = distinct !DIAssignID()
!482 = !DILocation(line: 165, column: 11, scope: !396, atomGroup: 9, atomRank: 2)
!483 = !DILocation(line: 166, column: 13, scope: !484, atomGroup: 10, atomRank: 2)
!484 = distinct !DILexicalBlock(scope: !396, file: !49, line: 166, column: 9)
!485 = !DILocation(line: 166, column: 13, scope: !484, atomGroup: 10, atomRank: 1)
!486 = !DILocation(line: 167, column: 9, scope: !487)
!487 = distinct !DILexicalBlock(scope: !484, file: !49, line: 166, column: 30)
!488 = !DILocation(line: 168, column: 5, scope: !487)
!489 = !DILocation(line: 169, column: 48, scope: !490)
!490 = distinct !DILexicalBlock(scope: !484, file: !49, line: 168, column: 12)
!491 = !DILocation(line: 169, column: 9, scope: !490)
!492 = !DILocation(line: 171, column: 30, scope: !396)
!493 = !DILocation(line: 171, column: 5, scope: !396)
!494 = !DILocation(line: 172, column: 45, scope: !396)
!495 = !DILocation(line: 172, column: 12, scope: !396, atomGroup: 11, atomRank: 2)
!496 = !DILocation(line: 173, column: 5, scope: !396)
!497 = !DILocation(line: 174, column: 16, scope: !396)
!498 = !DILocation(line: 174, column: 16, scope: !396, atomGroup: 12, atomRank: 2)
!499 = !DILocation(line: 176, column: 13, scope: !500, atomGroup: 14, atomRank: 2)
!500 = distinct !DILexicalBlock(scope: !396, file: !49, line: 176, column: 9)
!501 = !DILocation(line: 176, column: 13, scope: !500, atomGroup: 14, atomRank: 1)
!502 = !DILocation(line: 178, column: 20, scope: !503, atomGroup: 16, atomRank: 2)
!503 = distinct !DILexicalBlock(scope: !500, file: !49, line: 178, column: 16)
!504 = !DILocation(line: 178, column: 20, scope: !503, atomGroup: 16, atomRank: 1)
!505 = !DILocation(line: 179, column: 28, scope: !506, atomGroup: 17, atomRank: 2)
!506 = distinct !DILexicalBlock(scope: !503, file: !49, line: 178, column: 37)
!507 = !DILocation(line: 183, column: 11, scope: !396)
!508 = !DILocation(line: 183, column: 27, scope: !396, atomGroup: 19, atomRank: 2)
!509 = !DILocation(line: 180, column: 5, scope: !506)
!510 = !DILocation(line: 0, scope: !500)
!511 = !DILocation(line: 184, column: 14, scope: !396)
!512 = !DILocation(line: 184, column: 37, scope: !396)
!513 = !DILocation(line: 184, column: 33, scope: !396, atomGroup: 20, atomRank: 2)
!514 = !DILocation(line: 185, column: 11, scope: !396)
!515 = !DILocation(line: 185, column: 27, scope: !396, atomGroup: 21, atomRank: 2)
!516 = !DILocation(line: 186, column: 11, scope: !396)
!517 = !DILocation(line: 186, column: 27, scope: !396, atomGroup: 22, atomRank: 2)
!518 = !DILocation(line: 187, column: 5, scope: !396)
!519 = !DILocation(line: 188, column: 63, scope: !396)
!520 = !DILocation(line: 188, column: 68, scope: !396)
!521 = !DILocation(line: 188, column: 46, scope: !396)
!522 = !DILocation(line: 188, column: 5, scope: !396)
!523 = !DILocation(line: 190, column: 9, scope: !524)
!524 = distinct !DILexicalBlock(scope: !396, file: !49, line: 190, column: 9)
!525 = !DILocation(line: 190, column: 9, scope: !524, atomGroup: 24, atomRank: 2)
!526 = !DILocation(line: 190, column: 9, scope: !524, atomGroup: 24, atomRank: 1)
!527 = !DILocation(line: 193, column: 29, scope: !528)
!528 = distinct !DILexicalBlock(scope: !396, file: !49, line: 193, column: 9)
!529 = !DILocation(line: 193, column: 23, scope: !528, atomGroup: 26, atomRank: 2)
!530 = !DILocation(line: 193, column: 23, scope: !528, atomGroup: 26, atomRank: 1)
!531 = !DILocation(line: 196, column: 15, scope: !532, atomGroup: 28, atomRank: 2)
!532 = distinct !DILexicalBlock(scope: !396, file: !49, line: 196, column: 9)
!533 = !DILocation(line: 196, column: 15, scope: !532, atomGroup: 28, atomRank: 1)
!534 = distinct !DIAssignID()
!535 = !DILocation(line: 199, column: 10, scope: !396)
!536 = !DILocation(line: 199, column: 25, scope: !396)
!537 = !DILocation(line: 199, column: 9, scope: !396)
!538 = !DILocation(line: 199, column: 28, scope: !396, atomGroup: 30, atomRank: 2)
!539 = !DILocation(line: 200, column: 23, scope: !540, atomGroup: 31, atomRank: 2)
!540 = distinct !DILexicalBlock(scope: !396, file: !49, line: 200, column: 9)
!541 = !DILocation(line: 200, column: 23, scope: !540, atomGroup: 31, atomRank: 1)
!542 = !DILocation(line: 203, column: 11, scope: !543, atomGroup: 33, atomRank: 2)
!543 = distinct !DILexicalBlock(scope: !396, file: !49, line: 203, column: 9)
!544 = !DILocation(line: 203, column: 11, scope: !543, atomGroup: 33, atomRank: 1)
!545 = !DILocation(line: 207, column: 11, scope: !546, atomGroup: 36, atomRank: 2)
!546 = distinct !DILexicalBlock(scope: !396, file: !49, line: 207, column: 9)
!547 = !DILocation(line: 207, column: 11, scope: !546, atomGroup: 36, atomRank: 1)
!548 = !DILocation(line: 210, column: 11, scope: !396)
!549 = !DILocation(line: 210, column: 27, scope: !396, atomGroup: 38, atomRank: 2)
!550 = !DILocation(line: 211, column: 14, scope: !396)
!551 = !DILocation(line: 211, column: 37, scope: !396)
!552 = !DILocation(line: 211, column: 33, scope: !396, atomGroup: 39, atomRank: 2)
!553 = !DILocation(line: 212, column: 14, scope: !396)
!554 = !DILocation(line: 212, column: 37, scope: !396)
!555 = !DILocation(line: 212, column: 33, scope: !396, atomGroup: 40, atomRank: 2)
!556 = !DILocation(line: 213, column: 22, scope: !396)
!557 = !DILocation(line: 213, column: 26, scope: !396, atomGroup: 41, atomRank: 2)
!558 = !DILocation(line: 214, column: 11, scope: !396)
!559 = !DILocation(line: 214, column: 27, scope: !396, atomGroup: 42, atomRank: 2)
!560 = !DILocation(line: 215, column: 5, scope: !396)
!561 = !DILocation(line: 216, column: 9, scope: !396)
!562 = !DILocation(line: 216, column: 11, scope: !396, atomGroup: 43, atomRank: 1)
!563 = distinct !DIAssignID()
!564 = !DILocation(line: 217, column: 5, scope: !396)
!565 = !DILocation(line: 218, column: 46, scope: !396)
!566 = !DILocation(line: 218, column: 42, scope: !396)
!567 = !DILocation(line: 218, column: 5, scope: !396)
!568 = !DILocalVariable(name: "chr", arg: 1, scope: !569, file: !49, line: 571, type: !52)
!569 = distinct !DISubprogram(name: "ChrCam_GetSideLimit", scope: !49, file: !49, line: 571, type: !373, scopeLine: 571, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !570, keyInstructions: true)
!570 = !{!568, !571}
!571 = !DILocalVariable(name: "a", scope: !569, file: !49, line: 572, type: !18)
!572 = !DILocation(line: 0, scope: !569, inlinedAt: !573)
!573 = distinct !DILocation(line: 220, column: 13, scope: !396)
!574 = !DILocation(line: 574, column: 51, scope: !569, inlinedAt: !573)
!575 = !DILocation(line: 574, column: 20, scope: !569, inlinedAt: !573)
!576 = !DILocation(line: 574, column: 9, scope: !569, inlinedAt: !573, atomGroup: 1, atomRank: 2)
!577 = !DILocation(line: 221, column: 13, scope: !396, atomGroup: 46, atomRank: 2)
!578 = !DILocation(line: 222, column: 14, scope: !396, atomGroup: 47, atomRank: 2)
!579 = !DILocation(line: 223, column: 13, scope: !396)
!580 = !DILocation(line: 223, column: 13, scope: !396, atomGroup: 48, atomRank: 2)
!581 = !DILocation(line: 224, column: 11, scope: !396)
!582 = !DILocation(line: 224, column: 61, scope: !396, atomGroup: 49, atomRank: 2)
!583 = !DILocation(line: 225, column: 16, scope: !396, atomGroup: 50, atomRank: 2)
!584 = !DILocation(line: 226, column: 10, scope: !396, atomGroup: 51, atomRank: 2)
!585 = !DILocation(line: 227, column: 23, scope: !586, atomGroup: 52, atomRank: 2)
!586 = distinct !DILexicalBlock(scope: !396, file: !49, line: 227, column: 9)
!587 = !DILocation(line: 227, column: 23, scope: !586, atomGroup: 52, atomRank: 1)
!588 = !DILocation(line: 228, column: 42, scope: !589)
!589 = distinct !DILexicalBlock(scope: !586, file: !49, line: 227, column: 32)
!590 = !DILocation(line: 228, column: 32, scope: !589)
!591 = !DILocation(line: 228, column: 18, scope: !589, atomGroup: 53, atomRank: 2)
!592 = !DILocation(line: 229, column: 5, scope: !589)
!593 = !DILocation(line: 231, column: 27, scope: !594)
!594 = distinct !DILexicalBlock(scope: !595, file: !49, line: 231, column: 13)
!595 = distinct !DILexicalBlock(scope: !586, file: !49, line: 229, column: 12)
!596 = !DILocation(line: 231, column: 36, scope: !594)
!597 = !DILocation(line: 231, column: 22, scope: !594, atomGroup: 55, atomRank: 2)
!598 = !DILocation(line: 231, column: 13, scope: !594, atomGroup: 55, atomRank: 1)
!599 = !DILocation(line: 233, column: 9, scope: !600)
!600 = distinct !DILexicalBlock(scope: !594, file: !49, line: 231, column: 46)
!601 = !DILocation(line: 0, scope: !586)
!602 = !DILocation(line: 575, column: 11, scope: !603, inlinedAt: !573, atomGroup: 2, atomRank: 2)
!603 = distinct !DILexicalBlock(scope: !569, file: !49, line: 575, column: 9)
!604 = !DILocation(line: 575, column: 11, scope: !603, inlinedAt: !573, atomGroup: 2, atomRank: 1)
!605 = !DILocation(line: 219, column: 33, scope: !396)
!606 = !DILocation(line: 219, column: 26, scope: !396)
!607 = !DILocation(line: 219, column: 17, scope: !396, atomGroup: 44, atomRank: 2)
!608 = !DILocation(line: 235, column: 15, scope: !396, atomGroup: 57, atomRank: 2)
!609 = !DILocation(line: 236, column: 17, scope: !396)
!610 = !DILocation(line: 236, column: 22, scope: !396, atomGroup: 58, atomRank: 2)
!611 = !DILocation(line: 237, column: 16, scope: !396, atomGroup: 59, atomRank: 2)
!612 = !DILocation(line: 238, column: 11, scope: !396, atomGroup: 60, atomRank: 2)
!613 = !DILocation(line: 239, column: 17, scope: !396, atomGroup: 61, atomRank: 2)
!614 = !DILocation(line: 240, column: 34, scope: !396)
!615 = !DILocation(line: 240, column: 5, scope: !396)
!616 = !DILocation(line: 241, column: 11, scope: !396, atomGroup: 62, atomRank: 1)
!617 = distinct !DIAssignID()
!618 = !DILocation(line: 242, column: 5, scope: !396)
!619 = !DILocation(line: 243, column: 35, scope: !396)
!620 = !DILocation(line: 243, column: 26, scope: !396)
!621 = !DILocation(line: 243, column: 17, scope: !396, atomGroup: 63, atomRank: 2)
!622 = !DILocation(line: 244, column: 17, scope: !396, atomGroup: 64, atomRank: 2)
!623 = !DILocation(line: 245, column: 17, scope: !396, atomGroup: 65, atomRank: 2)
!624 = !DILocation(line: 246, column: 10, scope: !396)
!625 = !DILocation(line: 246, column: 17, scope: !396, atomGroup: 66, atomRank: 1)
!626 = !DILocation(line: 247, column: 33, scope: !396)
!627 = !DILocation(line: 247, column: 11, scope: !396, atomGroup: 67, atomRank: 2)
!628 = !DILocation(line: 248, column: 22, scope: !396)
!629 = !DILocation(line: 248, column: 15, scope: !396)
!630 = !DILocation(line: 248, column: 15, scope: !396, atomGroup: 68, atomRank: 2)
!631 = !DILocation(line: 248, column: 15, scope: !396, atomGroup: 68, atomRank: 1)
!632 = !DILocation(line: 249, column: 22, scope: !396)
!633 = !DILocation(line: 249, column: 13, scope: !396)
!634 = !DILocation(line: 249, column: 15, scope: !396)
!635 = !DILocation(line: 249, column: 15, scope: !396, atomGroup: 69, atomRank: 2)
!636 = !DILocation(line: 249, column: 15, scope: !396, atomGroup: 69, atomRank: 1)
!637 = !DILocation(line: 250, column: 22, scope: !396)
!638 = !DILocation(line: 250, column: 13, scope: !396)
!639 = !DILocation(line: 250, column: 15, scope: !396)
!640 = !DILocation(line: 250, column: 15, scope: !396, atomGroup: 70, atomRank: 2)
!641 = !DILocation(line: 250, column: 15, scope: !396, atomGroup: 70, atomRank: 1)
!642 = !DILocation(line: 251, column: 13, scope: !396)
!643 = !DILocation(line: 251, column: 15, scope: !396, atomGroup: 71, atomRank: 1)
!644 = !DILocation(line: 252, column: 9, scope: !396, atomGroup: 72, atomRank: 2)
!645 = !DILocation(line: 253, column: 9, scope: !396, atomGroup: 73, atomRank: 2)
!646 = !DILocation(line: 254, column: 22, scope: !396)
!647 = !DILocation(line: 254, column: 34, scope: !396)
!648 = !DILocation(line: 254, column: 28, scope: !396)
!649 = !DILocation(line: 254, column: 24, scope: !396, atomGroup: 74, atomRank: 2)
!650 = !DILocation(line: 255, column: 17, scope: !396)
!651 = !DILocation(line: 255, column: 17, scope: !396, atomGroup: 75, atomRank: 2)
!652 = !DILocation(line: 256, column: 15, scope: !396)
!653 = !DILocation(line: 256, column: 27, scope: !396)
!654 = !DILocation(line: 256, column: 23, scope: !396, atomGroup: 76, atomRank: 2)
!655 = !DILocation(line: 258, column: 22, scope: !396)
!656 = !DILocation(line: 258, column: 24, scope: !396, atomGroup: 78, atomRank: 2)
!657 = !DILocation(line: 258, column: 12, scope: !396, atomGroup: 78, atomRank: 1)
!658 = !DILocation(line: 259, column: 22, scope: !396)
!659 = !DILocation(line: 259, column: 24, scope: !396, atomGroup: 79, atomRank: 2)
!660 = !DILocation(line: 259, column: 10, scope: !396)
!661 = !DILocation(line: 259, column: 12, scope: !396, atomGroup: 79, atomRank: 1)
!662 = !DILocation(line: 260, column: 22, scope: !396)
!663 = !DILocation(line: 260, column: 24, scope: !396, atomGroup: 80, atomRank: 2)
!664 = !DILocation(line: 260, column: 10, scope: !396)
!665 = !DILocation(line: 260, column: 12, scope: !396, atomGroup: 80, atomRank: 1)
!666 = !DILocation(line: 261, column: 10, scope: !396)
!667 = !DILocation(line: 261, column: 12, scope: !396, atomGroup: 81, atomRank: 1)
!668 = !DILocation(line: 262, column: 12, scope: !396, atomGroup: 82, atomRank: 1)
!669 = !DILocation(line: 263, column: 10, scope: !396)
!670 = !DILocation(line: 263, column: 12, scope: !396, atomGroup: 83, atomRank: 1)
!671 = !DILocation(line: 264, column: 10, scope: !396)
!672 = !DILocation(line: 264, column: 12, scope: !396, atomGroup: 84, atomRank: 1)
!673 = !DILocation(line: 265, column: 10, scope: !396)
!674 = !DILocation(line: 265, column: 12, scope: !396, atomGroup: 85, atomRank: 1)
!675 = !DILocation(line: 266, column: 15, scope: !396)
!676 = !DILocation(line: 266, column: 12, scope: !396)
!677 = !DILocation(line: 266, column: 12, scope: !396, atomGroup: 86, atomRank: 2)
!678 = !DILocation(line: 266, column: 12, scope: !396, atomGroup: 86, atomRank: 1)
!679 = !DILocation(line: 268, column: 82, scope: !440)
!680 = !DILocation(line: 268, column: 60, scope: !440, atomGroup: 87, atomRank: 2)
!681 = !DILocation(line: 0, scope: !440)
!682 = !DILocation(line: 269, column: 21, scope: !440)
!683 = !DILocation(line: 269, column: 29, scope: !440)
!684 = !DILocation(line: 269, column: 30, scope: !440)
!685 = !DILocation(line: 269, column: 41, scope: !440)
!686 = !DILocation(line: 269, column: 22, scope: !440, atomGroup: 88, atomRank: 2)
!687 = !DILocation(line: 269, column: 12, scope: !440, atomGroup: 88, atomRank: 1)
!688 = !DILocation(line: 269, column: 59, scope: !440)
!689 = !DILocation(line: 269, column: 67, scope: !440)
!690 = !DILocation(line: 269, column: 68, scope: !440)
!691 = !DILocation(line: 269, column: 79, scope: !440)
!692 = !DILocation(line: 269, column: 60, scope: !440, atomGroup: 89, atomRank: 2)
!693 = !DILocation(line: 269, column: 50, scope: !440, atomGroup: 89, atomRank: 1)
!694 = !DILocation(line: 269, column: 97, scope: !440)
!695 = !DILocation(line: 269, column: 105, scope: !440)
!696 = !DILocation(line: 269, column: 106, scope: !440)
!697 = !DILocation(line: 269, column: 117, scope: !440)
!698 = !DILocation(line: 269, column: 98, scope: !440, atomGroup: 90, atomRank: 2)
!699 = !DILocation(line: 269, column: 88, scope: !440, atomGroup: 90, atomRank: 1)
!700 = !DILocation(line: 271, column: 1, scope: !396)
!701 = !DILocation(line: 271, column: 1, scope: !396, atomGroup: 91, atomRank: 1)
!702 = !DISubprogram(name: "BtlStage_GetBottom", scope: !356, file: !356, line: 73, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubroutineType(types: !704)
!704 = !{!18}
!705 = !DISubprogram(name: "ChrCam_GetOffset", scope: !22, file: !22, line: 175, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{!18, !52, !149, !57}
!708 = !DISubprogram(name: "BtlChar_TestFlag", scope: !356, file: !356, line: 44, type: !709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!709 = !DISubroutineType(types: !710)
!710 = !{!57, !52, !57}
!711 = !DILocation(line: 0, scope: !569)
!712 = !DILocation(line: 574, column: 51, scope: !569)
!713 = !DILocation(line: 574, column: 20, scope: !569)
!714 = !DILocation(line: 574, column: 9, scope: !569, atomGroup: 1, atomRank: 2)
!715 = !DILocation(line: 575, column: 11, scope: !603, atomGroup: 2, atomRank: 2)
!716 = !DILocation(line: 575, column: 11, scope: !603, atomGroup: 2, atomRank: 1)
!717 = !DILocation(line: 578, column: 5, scope: !569, atomGroup: 5, atomRank: 1)
!718 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !356, file: !356, line: 74, type: !719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubroutineType(types: !720)
!720 = !{!57}
!721 = !DISubprogram(name: "Mathf_Atan", scope: !356, file: !356, line: 29, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!722 = !DISubprogram(name: "Mathf_Tan", scope: !356, file: !356, line: 27, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!723 = !DISubprogram(name: "Port_GiantCameraScale", scope: !49, file: !49, line: 268, type: !724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!724 = !DISubroutineType(types: !725)
!725 = !{!10, !726}
!726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !727, size: 64)
!727 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!728 = !DISubprogram(name: "BtlChar_GetObj", scope: !356, file: !356, line: 49, type: !729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!729 = !DISubroutineType(types: !730)
!730 = !{!731, !52}
!731 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!732 = distinct !DISubprogram(name: "ChrCam_CalcFree", scope: !49, file: !49, line: 274, type: !50, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !733, keyInstructions: true)
!733 = !{!734, !735, !736, !737, !738, !739, !740, !741, !742, !743, !744, !745, !746, !747, !748, !750}
!734 = !DILocalVariable(name: "chr", arg: 1, scope: !732, file: !49, line: 274, type: !52)
!735 = !DILocalVariable(name: "eye", arg: 2, scope: !732, file: !49, line: 274, type: !149)
!736 = !DILocalVariable(name: "rot", arg: 3, scope: !732, file: !49, line: 274, type: !149)
!737 = !DILocalVariable(name: "target", arg: 4, scope: !732, file: !49, line: 274, type: !149)
!738 = !DILocalVariable(name: "cam", scope: !732, file: !49, line: 275, type: !156)
!739 = !DILocalVariable(name: "pos", scope: !732, file: !49, line: 276, type: !5)
!740 = !DILocalVariable(name: "ofs", scope: !732, file: !49, line: 277, type: !5)
!741 = !DILocalVariable(name: "look", scope: !732, file: !49, line: 278, type: !5)
!742 = !DILocalVariable(name: "one", scope: !732, file: !49, line: 279, type: !18)
!743 = !DILocalVariable(name: "scale", scope: !732, file: !49, line: 280, type: !18)
!744 = !DILocalVariable(name: "pitch", scope: !732, file: !49, line: 281, type: !18)
!745 = !DILocalVariable(name: "yaw", scope: !732, file: !49, line: 282, type: !18)
!746 = !DILocalVariable(name: "s", scope: !732, file: !49, line: 283, type: !18)
!747 = !DILocalVariable(name: "c", scope: !732, file: !49, line: 284, type: !18)
!748 = !DILocalVariable(name: "body", scope: !732, file: !49, line: 285, type: !749)
!749 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!750 = !DILocalVariable(name: "f", scope: !751, file: !49, line: 314, type: !18)
!751 = distinct !DILexicalBlock(scope: !732, file: !49, line: 314, column: 5)
!752 = distinct !DIAssignID()
!753 = !DILocation(line: 0, scope: !732)
!754 = distinct !DIAssignID()
!755 = !DILocation(line: 275, column: 41, scope: !732, atomGroup: 1, atomRank: 3)
!756 = !DILocation(line: 275, column: 35, scope: !732, atomGroup: 1, atomRank: 2)
!757 = !DILocation(line: 276, column: 5, scope: !732)
!758 = !DILocation(line: 277, column: 5, scope: !732)
!759 = !DILocation(line: 287, column: 12, scope: !732, atomGroup: 2, atomRank: 3)
!760 = !DILocation(line: 289, column: 39, scope: !732)
!761 = !DILocation(line: 289, column: 13, scope: !732, atomGroup: 4, atomRank: 2)
!762 = !DILocation(line: 290, column: 5, scope: !732)
!763 = !DILocation(line: 295, column: 14, scope: !732, atomGroup: 9, atomRank: 2)
!764 = !DILocation(line: 296, column: 46, scope: !732)
!765 = !DILocation(line: 296, column: 13, scope: !732, atomGroup: 10, atomRank: 2)
!766 = !DILocation(line: 297, column: 16, scope: !732)
!767 = !DILocation(line: 297, column: 16, scope: !732, atomGroup: 11, atomRank: 2)
!768 = !DILocation(line: 298, column: 9, scope: !732, atomGroup: 12, atomRank: 2)
!769 = !DILocation(line: 299, column: 18, scope: !732)
!770 = !DILocation(line: 299, column: 31, scope: !732)
!771 = !DILocation(line: 299, column: 24, scope: !732)
!772 = !DILocation(line: 299, column: 20, scope: !732)
!773 = !DILocation(line: 299, column: 43, scope: !732, atomGroup: 13, atomRank: 2)
!774 = !DILocation(line: 299, column: 12, scope: !732, atomGroup: 13, atomRank: 1)
!775 = !DILocation(line: 300, column: 18, scope: !732)
!776 = !DILocation(line: 300, column: 27, scope: !732)
!777 = !DILocation(line: 300, column: 29, scope: !732)
!778 = !DILocation(line: 300, column: 20, scope: !732)
!779 = !DILocation(line: 300, column: 39, scope: !732, atomGroup: 14, atomRank: 2)
!780 = !DILocation(line: 300, column: 10, scope: !732)
!781 = !DILocation(line: 300, column: 12, scope: !732, atomGroup: 14, atomRank: 1)
!782 = !DILocation(line: 301, column: 9, scope: !732, atomGroup: 15, atomRank: 2)
!783 = !DILocation(line: 302, column: 10, scope: !732)
!784 = !DILocation(line: 302, column: 12, scope: !732, atomGroup: 16, atomRank: 1)
!785 = !DILocation(line: 303, column: 18, scope: !732)
!786 = !DILocation(line: 303, column: 31, scope: !732)
!787 = !DILocation(line: 303, column: 24, scope: !732)
!788 = !DILocation(line: 303, column: 20, scope: !732)
!789 = !DILocation(line: 303, column: 43, scope: !732, atomGroup: 17, atomRank: 2)
!790 = !DILocation(line: 303, column: 10, scope: !732)
!791 = !DILocation(line: 303, column: 12, scope: !732, atomGroup: 17, atomRank: 1)
!792 = !DILocation(line: 304, column: 30, scope: !732)
!793 = !DILocation(line: 304, column: 24, scope: !732, atomGroup: 18, atomRank: 2)
!794 = !DILocation(line: 304, column: 15, scope: !732, atomGroup: 18, atomRank: 1)
!795 = !DILocation(line: 305, column: 30, scope: !732)
!796 = !DILocation(line: 305, column: 24, scope: !732, atomGroup: 19, atomRank: 2)
!797 = !DILocation(line: 305, column: 13, scope: !732)
!798 = !DILocation(line: 305, column: 15, scope: !732, atomGroup: 19, atomRank: 1)
!799 = !DILocation(line: 306, column: 24, scope: !732, atomGroup: 20, atomRank: 2)
!800 = !DILocation(line: 306, column: 13, scope: !732)
!801 = !DILocation(line: 306, column: 15, scope: !732, atomGroup: 20, atomRank: 1)
!802 = !DILocation(line: 307, column: 13, scope: !732)
!803 = !DILocation(line: 307, column: 15, scope: !732, atomGroup: 21, atomRank: 1)
!804 = !DILocation(line: 308, column: 12, scope: !732, atomGroup: 22, atomRank: 1)
!805 = !DILocation(line: 309, column: 10, scope: !732)
!806 = !DILocation(line: 309, column: 12, scope: !732, atomGroup: 23, atomRank: 1)
!807 = !DILocation(line: 310, column: 10, scope: !732)
!808 = !DILocation(line: 310, column: 12, scope: !732, atomGroup: 24, atomRank: 1)
!809 = !DILocation(line: 311, column: 10, scope: !732)
!810 = !DILocation(line: 311, column: 12, scope: !732, atomGroup: 25, atomRank: 1)
!811 = !DILocation(line: 312, column: 15, scope: !732)
!812 = !DILocation(line: 312, column: 12, scope: !732)
!813 = !DILocation(line: 312, column: 12, scope: !732, atomGroup: 26, atomRank: 2)
!814 = !DILocation(line: 312, column: 12, scope: !732, atomGroup: 26, atomRank: 1)
!815 = !DILocation(line: 314, column: 82, scope: !751)
!816 = !DILocation(line: 314, column: 60, scope: !751, atomGroup: 27, atomRank: 2)
!817 = !DILocation(line: 0, scope: !751)
!818 = !DILocation(line: 315, column: 21, scope: !751)
!819 = !DILocation(line: 315, column: 29, scope: !751)
!820 = !DILocation(line: 315, column: 30, scope: !751)
!821 = !DILocation(line: 315, column: 41, scope: !751)
!822 = !DILocation(line: 315, column: 22, scope: !751, atomGroup: 28, atomRank: 2)
!823 = !DILocation(line: 315, column: 12, scope: !751, atomGroup: 28, atomRank: 1)
!824 = !DILocation(line: 315, column: 59, scope: !751)
!825 = !DILocation(line: 315, column: 67, scope: !751)
!826 = !DILocation(line: 315, column: 68, scope: !751)
!827 = !DILocation(line: 315, column: 79, scope: !751)
!828 = !DILocation(line: 315, column: 60, scope: !751, atomGroup: 29, atomRank: 2)
!829 = !DILocation(line: 315, column: 50, scope: !751, atomGroup: 29, atomRank: 1)
!830 = !DILocation(line: 315, column: 97, scope: !751)
!831 = !DILocation(line: 315, column: 105, scope: !751)
!832 = !DILocation(line: 315, column: 106, scope: !751)
!833 = !DILocation(line: 315, column: 117, scope: !751)
!834 = !DILocation(line: 315, column: 98, scope: !751, atomGroup: 30, atomRank: 2)
!835 = !DILocation(line: 315, column: 88, scope: !751, atomGroup: 30, atomRank: 1)
!836 = !DILocation(line: 317, column: 1, scope: !732)
!837 = !DILocation(line: 317, column: 1, scope: !732, atomGroup: 31, atomRank: 1)
!838 = distinct !DISubprogram(name: "ChrCam_KeepBehindHead", scope: !49, file: !49, line: 320, type: !839, scopeLine: 320, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !841, keyInstructions: true)
!839 = !DISubroutineType(types: !840)
!840 = !{null, !52, !149, !149}
!841 = !{!842, !843, !844, !845, !846, !847, !848, !849, !850, !851}
!842 = !DILocalVariable(name: "chr", arg: 1, scope: !838, file: !49, line: 320, type: !52)
!843 = !DILocalVariable(name: "eye", arg: 2, scope: !838, file: !49, line: 320, type: !149)
!844 = !DILocalVariable(name: "rot", arg: 3, scope: !838, file: !49, line: 320, type: !149)
!845 = !DILocalVariable(name: "plane", scope: !838, file: !49, line: 321, type: !5)
!846 = !DILocalVariable(name: "node", scope: !838, file: !49, line: 322, type: !5)
!847 = !DILocalVariable(name: "dir", scope: !838, file: !49, line: 323, type: !5)
!848 = !DILocalVariable(name: "push", scope: !838, file: !49, line: 324, type: !5)
!849 = !DILocalVariable(name: "one", scope: !838, file: !49, line: 325, type: !18)
!850 = !DILocalVariable(name: "margin", scope: !838, file: !49, line: 326, type: !18)
!851 = !DILocalVariable(name: "d", scope: !838, file: !49, line: 327, type: !18)
!852 = distinct !DIAssignID()
!853 = !DILocation(line: 0, scope: !838)
!854 = distinct !DIAssignID()
!855 = distinct !DIAssignID()
!856 = distinct !DIAssignID()
!857 = !DILocation(line: 321, column: 5, scope: !838)
!858 = !DILocation(line: 322, column: 5, scope: !838)
!859 = !DILocation(line: 323, column: 5, scope: !838)
!860 = !DILocation(line: 324, column: 5, scope: !838)
!861 = !DILocation(line: 330, column: 32, scope: !838)
!862 = !DILocation(line: 330, column: 5, scope: !838)
!863 = !DILocation(line: 331, column: 40, scope: !838)
!864 = !DILocation(line: 331, column: 14, scope: !838)
!865 = !DILocation(line: 331, column: 47, scope: !838, atomGroup: 2, atomRank: 2)
!866 = !DILocation(line: 332, column: 28, scope: !838)
!867 = !DILocation(line: 332, column: 13, scope: !838, atomGroup: 3, atomRank: 2)
!868 = !DILocation(line: 332, column: 11, scope: !838, atomGroup: 3, atomRank: 1)
!869 = distinct !DIAssignID()
!870 = !DILocation(line: 333, column: 9, scope: !838)
!871 = !DILocation(line: 333, column: 11, scope: !838, atomGroup: 4, atomRank: 1)
!872 = distinct !DIAssignID()
!873 = !DILocation(line: 334, column: 28, scope: !838)
!874 = !DILocation(line: 334, column: 13, scope: !838, atomGroup: 5, atomRank: 2)
!875 = !DILocation(line: 334, column: 9, scope: !838)
!876 = !DILocation(line: 334, column: 11, scope: !838, atomGroup: 5, atomRank: 1)
!877 = distinct !DIAssignID()
!878 = !DILocation(line: 335, column: 13, scope: !838, atomGroup: 6, atomRank: 1)
!879 = distinct !DIAssignID()
!880 = !DILocation(line: 336, column: 11, scope: !838)
!881 = !DILocation(line: 336, column: 13, scope: !838, atomGroup: 7, atomRank: 1)
!882 = distinct !DIAssignID()
!883 = !DILocation(line: 337, column: 11, scope: !838)
!884 = !DILocation(line: 337, column: 13, scope: !838, atomGroup: 8, atomRank: 1)
!885 = distinct !DIAssignID()
!886 = !DILocation(line: 338, column: 9, scope: !838)
!887 = !DILocation(line: 338, column: 11, scope: !838, atomGroup: 9, atomRank: 1)
!888 = distinct !DIAssignID()
!889 = !DILocation(line: 339, column: 16, scope: !838)
!890 = !DILocation(line: 339, column: 11, scope: !838)
!891 = distinct !DIAssignID()
!892 = !DILocation(line: 340, column: 50, scope: !838)
!893 = !DILocation(line: 340, column: 35, scope: !838)
!894 = !DILocation(line: 340, column: 53, scope: !838)
!895 = !DILocation(line: 340, column: 32, scope: !838)
!896 = !DILocation(line: 340, column: 23, scope: !838)
!897 = !DILocation(line: 340, column: 60, scope: !838, atomGroup: 11, atomRank: 2)
!898 = !DILocation(line: 340, column: 13, scope: !838, atomGroup: 11, atomRank: 1)
!899 = distinct !DIAssignID()
!900 = !DILocation(line: 341, column: 9, scope: !838)
!901 = !DILocation(line: 341, column: 39, scope: !838)
!902 = !DILocation(line: 341, column: 31, scope: !838, atomGroup: 12, atomRank: 2)
!903 = !DILocation(line: 342, column: 16, scope: !904, atomGroup: 13, atomRank: 2)
!904 = distinct !DILexicalBlock(scope: !838, file: !49, line: 342, column: 9)
!905 = !DILocation(line: 342, column: 16, scope: !904, atomGroup: 13, atomRank: 1)
!906 = !DILocation(line: 343, column: 9, scope: !907)
!907 = distinct !DILexicalBlock(scope: !904, file: !49, line: 342, column: 21)
!908 = !DILocation(line: 344, column: 9, scope: !907)
!909 = !DILocation(line: 345, column: 14, scope: !907)
!910 = !DILocation(line: 345, column: 16, scope: !907, atomGroup: 14, atomRank: 1)
!911 = !DILocation(line: 346, column: 5, scope: !907)
!912 = !DILocation(line: 347, column: 1, scope: !838)
!913 = !DILocation(line: 347, column: 1, scope: !838, atomGroup: 15, atomRank: 1)
!914 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !356, file: !356, line: 71, type: !915, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!915 = !DISubroutineType(types: !916)
!916 = !{null, !57, !57, !149}
!917 = !DISubprogram(name: "Vec3_Dot", scope: !356, file: !356, line: 18, type: !918, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!918 = !DISubroutineType(types: !919)
!919 = !{!18, !149, !149}
!920 = distinct !DISubprogram(name: "ChrCam_UpdateLockOnYaw", scope: !49, file: !49, line: 350, type: !921, scopeLine: 350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !923, keyInstructions: true)
!921 = !DISubroutineType(types: !922)
!922 = !{null, !52}
!923 = !{!924, !925, !926, !927, !928, !929}
!924 = !DILocalVariable(name: "chr", arg: 1, scope: !920, file: !49, line: 350, type: !52)
!925 = !DILocalVariable(name: "cam", scope: !920, file: !49, line: 351, type: !156)
!926 = !DILocalVariable(name: "step", scope: !920, file: !49, line: 352, type: !18)
!927 = !DILocalVariable(name: "limit", scope: !920, file: !49, line: 353, type: !18)
!928 = !DILocalVariable(name: "d", scope: !920, file: !49, line: 354, type: !18)
!929 = !DILabel(scope: !930, name: "keep", file: !49, line: 383, column: 5)
!930 = distinct !DILexicalBlock(scope: !931, file: !49, line: 382, column: 45)
!931 = distinct !DILexicalBlock(scope: !932, file: !49, line: 382, column: 16)
!932 = distinct !DILexicalBlock(scope: !933, file: !49, line: 375, column: 16)
!933 = distinct !DILexicalBlock(scope: !920, file: !49, line: 373, column: 9)
!934 = !DILocation(line: 0, scope: !920)
!935 = !DILocation(line: 356, column: 12, scope: !920, atomGroup: 1, atomRank: 2)
!936 = !DILocation(line: 357, column: 17, scope: !920, atomGroup: 2, atomRank: 3)
!937 = !DILocation(line: 357, column: 11, scope: !920, atomGroup: 2, atomRank: 2)
!938 = !DILocation(line: 358, column: 42, scope: !920)
!939 = !DILocation(line: 358, column: 35, scope: !920)
!940 = !DILocation(line: 358, column: 12, scope: !920, atomGroup: 3, atomRank: 2)
!941 = !DILocation(line: 359, column: 10, scope: !942)
!942 = distinct !DILexicalBlock(scope: !920, file: !49, line: 359, column: 9)
!943 = !DILocation(line: 359, column: 10, scope: !942, atomGroup: 4, atomRank: 2)
!944 = !DILocation(line: 359, column: 9, scope: !942, atomGroup: 4, atomRank: 1)
!945 = !DILocation(line: 362, column: 39, scope: !920)
!946 = !DILocation(line: 362, column: 43, scope: !920)
!947 = !DILocation(line: 362, column: 16, scope: !920, atomGroup: 6, atomRank: 2)
!948 = !DILocation(line: 362, column: 14, scope: !920, atomGroup: 6, atomRank: 1)
!949 = !DILocation(line: 363, column: 10, scope: !920)
!950 = !DILocation(line: 363, column: 18, scope: !920, atomGroup: 7, atomRank: 1)
!951 = !DILocation(line: 364, column: 9, scope: !952)
!952 = distinct !DILexicalBlock(scope: !920, file: !49, line: 364, column: 9)
!953 = !DILocation(line: 364, column: 9, scope: !952, atomGroup: 8, atomRank: 2)
!954 = !DILocation(line: 364, column: 9, scope: !952, atomGroup: 8, atomRank: 1)
!955 = !DILocation(line: 0, scope: !569, inlinedAt: !956)
!956 = distinct !DILocation(line: 367, column: 13, scope: !920)
!957 = !DILocation(line: 574, column: 51, scope: !569, inlinedAt: !956)
!958 = !DILocation(line: 574, column: 20, scope: !569, inlinedAt: !956)
!959 = !DILocation(line: 574, column: 9, scope: !569, inlinedAt: !956, atomGroup: 1, atomRank: 2)
!960 = !DILocation(line: 575, column: 11, scope: !603, inlinedAt: !956, atomGroup: 2, atomRank: 2)
!961 = !DILocation(line: 575, column: 11, scope: !603, inlinedAt: !956, atomGroup: 2, atomRank: 1)
!962 = !DILocation(line: 368, column: 9, scope: !963)
!963 = distinct !DILexicalBlock(scope: !920, file: !49, line: 368, column: 9)
!964 = !DILocation(line: 368, column: 9, scope: !963, atomGroup: 11, atomRank: 2)
!965 = !DILocation(line: 368, column: 9, scope: !963, atomGroup: 11, atomRank: 1)
!966 = !DILocation(line: 373, column: 9, scope: !933)
!967 = !DILocation(line: 373, column: 28, scope: !933, atomGroup: 13, atomRank: 2)
!968 = !DILocation(line: 373, column: 32, scope: !933, atomGroup: 13, atomRank: 1)
!969 = !DILocation(line: 373, column: 35, scope: !933)
!970 = !DILocation(line: 373, column: 35, scope: !933, atomGroup: 14, atomRank: 2)
!971 = !DILocation(line: 373, column: 32, scope: !933, atomGroup: 14, atomRank: 1)
!972 = !DILocation(line: 374, column: 21, scope: !973, atomGroup: 15, atomRank: 2)
!973 = distinct !DILexicalBlock(scope: !933, file: !49, line: 373, column: 64)
!974 = !DILocation(line: 374, column: 14, scope: !973)
!975 = !DILocation(line: 374, column: 19, scope: !973, atomGroup: 15, atomRank: 1)
!976 = !DILocation(line: 375, column: 5, scope: !973)
!977 = !DILocation(line: 375, column: 16, scope: !932)
!978 = !DILocation(line: 375, column: 35, scope: !932, atomGroup: 16, atomRank: 2)
!979 = !DILocation(line: 375, column: 39, scope: !932, atomGroup: 16, atomRank: 1)
!980 = !DILocation(line: 375, column: 42, scope: !932)
!981 = !DILocation(line: 375, column: 42, scope: !932, atomGroup: 17, atomRank: 2)
!982 = !DILocation(line: 375, column: 39, scope: !932, atomGroup: 17, atomRank: 1)
!983 = !DILocation(line: 381, column: 14, scope: !984)
!984 = distinct !DILexicalBlock(scope: !932, file: !49, line: 375, column: 71)
!985 = !DILocation(line: 381, column: 19, scope: !984, atomGroup: 18, atomRank: 1)
!986 = !DILocation(line: 382, column: 5, scope: !984)
!987 = !DILocation(line: 382, column: 16, scope: !931)
!988 = !DILocation(line: 382, column: 16, scope: !931, atomGroup: 19, atomRank: 2)
!989 = !DILocation(line: 382, column: 16, scope: !931, atomGroup: 19, atomRank: 1)
!990 = !DILocation(line: 383, column: 5, scope: !930)
!991 = !DILocation(line: 384, column: 27, scope: !992)
!992 = distinct !DILexicalBlock(scope: !930, file: !49, line: 384, column: 13)
!993 = !DILocation(line: 384, column: 20, scope: !992, atomGroup: 20, atomRank: 2)
!994 = !DILocation(line: 384, column: 20, scope: !992, atomGroup: 20, atomRank: 1)
!995 = !DILocation(line: 385, column: 23, scope: !996, atomGroup: 21, atomRank: 1)
!996 = distinct !DILexicalBlock(scope: !992, file: !49, line: 384, column: 33)
!997 = !DILocation(line: 386, column: 9, scope: !996)
!998 = !DILocation(line: 387, column: 25, scope: !999, atomGroup: 22, atomRank: 2)
!999 = distinct !DILexicalBlock(scope: !992, file: !49, line: 386, column: 16)
!1000 = !DILocation(line: 387, column: 23, scope: !999, atomGroup: 22, atomRank: 1)
!1001 = !DILocation(line: 390, column: 18, scope: !1002, atomGroup: 23, atomRank: 2)
!1002 = distinct !DILexicalBlock(scope: !931, file: !49, line: 389, column: 12)
!1003 = !DILocation(line: 391, column: 27, scope: !1004, atomGroup: 24, atomRank: 2)
!1004 = distinct !DILexicalBlock(scope: !1002, file: !49, line: 391, column: 13)
!1005 = !DILocation(line: 391, column: 27, scope: !1004, atomGroup: 24, atomRank: 1)
!1006 = !DILocation(line: 394, column: 15, scope: !1007, atomGroup: 26, atomRank: 2)
!1007 = distinct !DILexicalBlock(scope: !1002, file: !49, line: 394, column: 13)
!1008 = !DILocation(line: 394, column: 15, scope: !1007, atomGroup: 26, atomRank: 1)
!1009 = !DILocation(line: 397, column: 14, scope: !1002)
!1010 = !DILocation(line: 397, column: 19, scope: !1002)
!1011 = !DILocation(line: 397, column: 19, scope: !1002, atomGroup: 28, atomRank: 2)
!1012 = !DILocation(line: 398, column: 25, scope: !1013)
!1013 = distinct !DILexicalBlock(scope: !1002, file: !49, line: 398, column: 13)
!1014 = !DILocation(line: 398, column: 23, scope: !1013, atomGroup: 29, atomRank: 2)
!1015 = !DILocation(line: 398, column: 23, scope: !1013, atomGroup: 29, atomRank: 1)
!1016 = !DILocation(line: 0, scope: !1002)
!1017 = !DILocation(line: 401, column: 19, scope: !1018, atomGroup: 31, atomRank: 2)
!1018 = distinct !DILexicalBlock(scope: !1002, file: !49, line: 401, column: 13)
!1019 = !DILocation(line: 401, column: 19, scope: !1018, atomGroup: 31, atomRank: 1)
!1020 = !DILocation(line: 402, column: 23, scope: !1021, atomGroup: 32, atomRank: 1)
!1021 = distinct !DILexicalBlock(scope: !1018, file: !49, line: 401, column: 32)
!1022 = !DILocation(line: 403, column: 9, scope: !1021)
!1023 = !DILocation(line: 405, column: 1, scope: !920, atomGroup: 33, atomRank: 1)
!1024 = !DISubprogram(name: "BtlOpp_GetYaw", scope: !356, file: !356, line: 55, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1025 = !DISubprogram(name: "BtlChar_IsFlagRaised", scope: !356, file: !356, line: 47, type: !709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1026 = !DISubprogram(name: "BtlChar_GetCount", scope: !49, file: !49, line: 4, type: !719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1027 = !DISubprogram(name: "BtlInput_IsHeld", scope: !356, file: !356, line: 64, type: !1028, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1028 = !DISubroutineType(types: !1029)
!1029 = !{!57, !52, !1030}
!1030 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !16, line: 18, baseType: !1031)
!1031 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!1032 = distinct !DISubprogram(name: "ChrCam_UpdateFreeYaw", scope: !49, file: !49, line: 408, type: !921, scopeLine: 408, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1033, keyInstructions: true)
!1033 = !{!1034, !1035, !1036, !1037, !1042, !1044, !1045, !1046}
!1034 = !DILocalVariable(name: "chr", arg: 1, scope: !1032, file: !49, line: 408, type: !52)
!1035 = !DILocalVariable(name: "cam", scope: !1032, file: !49, line: 409, type: !156)
!1036 = !DILocalVariable(name: "d", scope: !1032, file: !49, line: 410, type: !18)
!1037 = !DILocalVariable(name: "__r2l15", scope: !1038, file: !49, line: 422, type: !18)
!1038 = distinct !DILexicalBlock(scope: !1039, file: !49, line: 422, column: 39)
!1039 = distinct !DILexicalBlock(scope: !1040, file: !49, line: 420, column: 45)
!1040 = distinct !DILexicalBlock(scope: !1041, file: !49, line: 420, column: 16)
!1041 = distinct !DILexicalBlock(scope: !1032, file: !49, line: 412, column: 9)
!1042 = !DILocalVariable(name: "__r2l5", scope: !1043, file: !49, line: 422, type: !10)
!1043 = distinct !DILexicalBlock(scope: !1038, file: !49, line: 422, column: 65)
!1044 = !DILocalVariable(name: "__r2l6", scope: !1043, file: !49, line: 422, type: !10)
!1045 = !DILocalVariable(name: "__r2l16", scope: !1038, file: !49, line: 422, type: !18)
!1046 = !DILocalVariable(name: "__r2l17", scope: !1038, file: !49, line: 422, type: !18)
!1047 = !DILocation(line: 0, scope: !1032)
!1048 = !DILocation(line: 409, column: 41, scope: !1032, atomGroup: 1, atomRank: 3)
!1049 = !DILocation(line: 409, column: 35, scope: !1032, atomGroup: 1, atomRank: 2)
!1050 = !DILocation(line: 412, column: 9, scope: !1041)
!1051 = !DILocation(line: 412, column: 9, scope: !1041, atomGroup: 2, atomRank: 2)
!1052 = !DILocation(line: 412, column: 9, scope: !1041, atomGroup: 2, atomRank: 1)
!1053 = !DILocation(line: 413, column: 43, scope: !1054)
!1054 = distinct !DILexicalBlock(scope: !1041, file: !49, line: 412, column: 38)
!1055 = !DILocation(line: 413, column: 49, scope: !1054)
!1056 = !DILocation(line: 413, column: 73, scope: !1054)
!1057 = !DILocation(line: 413, column: 47, scope: !1054)
!1058 = !DILocation(line: 413, column: 20, scope: !1054, atomGroup: 3, atomRank: 2)
!1059 = !DILocation(line: 413, column: 18, scope: !1054, atomGroup: 3, atomRank: 1)
!1060 = !DILocation(line: 414, column: 13, scope: !1061)
!1061 = distinct !DILexicalBlock(scope: !1054, file: !49, line: 414, column: 13)
!1062 = !DILocation(line: 414, column: 13, scope: !1061, atomGroup: 4, atomRank: 2)
!1063 = !DILocation(line: 414, column: 13, scope: !1061, atomGroup: 4, atomRank: 1)
!1064 = !DILocation(line: 415, column: 22, scope: !1065)
!1065 = distinct !DILexicalBlock(scope: !1061, file: !49, line: 414, column: 48)
!1066 = !DILocation(line: 415, column: 22, scope: !1065, atomGroup: 5, atomRank: 2)
!1067 = !DILocation(line: 415, column: 22, scope: !1065, atomGroup: 5, atomRank: 1)
!1068 = !DILocation(line: 416, column: 9, scope: !1065)
!1069 = !DILocation(line: 417, column: 13, scope: !1070)
!1070 = distinct !DILexicalBlock(scope: !1054, file: !49, line: 417, column: 13)
!1071 = !DILocation(line: 417, column: 13, scope: !1070, atomGroup: 6, atomRank: 2)
!1072 = !DILocation(line: 417, column: 13, scope: !1070, atomGroup: 6, atomRank: 1)
!1073 = !DILocation(line: 418, column: 22, scope: !1074)
!1074 = distinct !DILexicalBlock(scope: !1070, file: !49, line: 417, column: 48)
!1075 = !DILocation(line: 418, column: 22, scope: !1074, atomGroup: 7, atomRank: 2)
!1076 = !DILocation(line: 418, column: 22, scope: !1074, atomGroup: 7, atomRank: 1)
!1077 = !DILocation(line: 419, column: 9, scope: !1074)
!1078 = !DILocation(line: 420, column: 16, scope: !1040)
!1079 = !DILocation(line: 420, column: 16, scope: !1040, atomGroup: 8, atomRank: 2)
!1080 = !DILocation(line: 420, column: 16, scope: !1040, atomGroup: 8, atomRank: 1)
!1081 = !DILocation(line: 421, column: 31, scope: !1039)
!1082 = !DILocation(line: 421, column: 52, scope: !1039)
!1083 = !DILocation(line: 421, column: 63, scope: !1039)
!1084 = !DILocation(line: 421, column: 56, scope: !1039)
!1085 = !DILocation(line: 421, column: 13, scope: !1039, atomGroup: 9, atomRank: 2)
!1086 = !DILocation(line: 0, scope: !1043)
!1087 = !DILocation(line: 422, column: 137, scope: !1043)
!1088 = !DILocation(line: 422, column: 127, scope: !1043)
!1089 = !DILocation(line: 422, column: 157, scope: !1043, atomGroup: 13, atomRank: 2)
!1090 = !DILocation(line: 422, column: 175, scope: !1043, atomGroup: 11, atomRank: 2)
!1091 = !DILocation(line: 0, scope: !1038)
!1092 = !DILocation(line: 422, column: 238, scope: !1038)
!1093 = !DILocation(line: 422, column: 242, scope: !1038, atomGroup: 14, atomRank: 2)
!1094 = !DILocation(line: 422, column: 282, scope: !1038, atomGroup: 10, atomRank: 2)
!1095 = !DILocation(line: 422, column: 20, scope: !1039, atomGroup: 10, atomRank: 2)
!1096 = !DILocation(line: 422, column: 18, scope: !1039, atomGroup: 10, atomRank: 1)
!1097 = !DILocation(line: 423, column: 5, scope: !1039)
!1098 = !DILocation(line: 424, column: 1, scope: !1032, atomGroup: 16, atomRank: 1)
!1099 = !DISubprogram(name: "BtlInput_GetStickX", scope: !356, file: !356, line: 65, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1100 = !DISubprogram(name: "BtlInput_TestAction", scope: !356, file: !356, line: 66, type: !1101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1101 = !DISubroutineType(types: !1102)
!1102 = !{!57, !52, !57, !57}
!1103 = !DISubprogram(name: "BtlUtil_MinF", scope: !356, file: !356, line: 38, type: !1104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1104 = !DISubroutineType(types: !1105)
!1105 = !{!18, !18, !18}
!1106 = !DISubprogram(name: "BtlUtil_ApproachF", scope: !356, file: !356, line: 36, type: !1107, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1107 = !DISubroutineType(types: !1108)
!1108 = !{!18, !18, !18, !18}
!1109 = distinct !DISubprogram(name: "ChrCam_TurnToOpponent", scope: !49, file: !49, line: 427, type: !367, scopeLine: 427, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1110, keyInstructions: true)
!1110 = !{!1111, !1112, !1113, !1114, !1115, !1116, !1117, !1118, !1119, !1120, !1121, !1123}
!1111 = !DILocalVariable(name: "chr", arg: 1, scope: !1109, file: !49, line: 427, type: !52)
!1112 = !DILocalVariable(name: "rot", arg: 2, scope: !1109, file: !49, line: 427, type: !149)
!1113 = !DILocalVariable(name: "camPos", scope: !1109, file: !49, line: 428, type: !5)
!1114 = !DILocalVariable(name: "pos", scope: !1109, file: !49, line: 429, type: !5)
!1115 = !DILocalVariable(name: "opp", scope: !1109, file: !49, line: 430, type: !5)
!1116 = !DILocalVariable(name: "d", scope: !1109, file: !49, line: 431, type: !5)
!1117 = !DILocalVariable(name: "cam", scope: !1109, file: !49, line: 432, type: !156)
!1118 = !DILocalVariable(name: "t", scope: !1109, file: !49, line: 433, type: !18)
!1119 = !DILocalVariable(name: "yaw", scope: !1109, file: !49, line: 434, type: !18)
!1120 = !DILocalVariable(name: "dist", scope: !1109, file: !49, line: 435, type: !18)
!1121 = !DILocalVariable(name: "__r2l7", scope: !1122, file: !49, line: 441, type: !149)
!1122 = distinct !DILexicalBlock(scope: !1109, file: !49, line: 441, column: 6)
!1123 = !DILocalVariable(name: "__r2l8", scope: !1122, file: !49, line: 441, type: !149)
!1124 = distinct !DIAssignID()
!1125 = !DILocation(line: 0, scope: !1109)
!1126 = distinct !DIAssignID()
!1127 = distinct !DIAssignID()
!1128 = distinct !DIAssignID()
!1129 = !DILocation(line: 428, column: 5, scope: !1109)
!1130 = !DILocation(line: 429, column: 5, scope: !1109)
!1131 = !DILocation(line: 430, column: 5, scope: !1109)
!1132 = !DILocation(line: 431, column: 5, scope: !1109)
!1133 = !DILocation(line: 438, column: 30, scope: !1109)
!1134 = !DILocation(line: 438, column: 34, scope: !1109)
!1135 = !DILocation(line: 438, column: 5, scope: !1109)
!1136 = !DILocation(line: 439, column: 11, scope: !1109, atomGroup: 1, atomRank: 2)
!1137 = !DILocation(line: 441, column: 31, scope: !1122)
!1138 = !DILocation(line: 0, scope: !1122)
!1139 = !DILocation(line: 441, column: 87, scope: !1122)
!1140 = !DILocation(line: 442, column: 5, scope: !1109)
!1141 = !DILocation(line: 443, column: 5, scope: !1109)
!1142 = !DILocation(line: 444, column: 25, scope: !1109)
!1143 = !DILocation(line: 444, column: 30, scope: !1109)
!1144 = !DILocation(line: 444, column: 11, scope: !1109, atomGroup: 4, atomRank: 2)
!1145 = !DILocation(line: 445, column: 12, scope: !1109, atomGroup: 5, atomRank: 2)
!1146 = !DILocation(line: 446, column: 14, scope: !1147, atomGroup: 6, atomRank: 2)
!1147 = distinct !DILexicalBlock(scope: !1109, file: !49, line: 446, column: 9)
!1148 = !DILocation(line: 446, column: 14, scope: !1147, atomGroup: 6, atomRank: 1)
!1149 = !DILocation(line: 448, column: 21, scope: !1150, atomGroup: 8, atomRank: 2)
!1150 = distinct !DILexicalBlock(scope: !1147, file: !49, line: 448, column: 16)
!1151 = !DILocation(line: 448, column: 21, scope: !1150, atomGroup: 8, atomRank: 1)
!1152 = !DILocation(line: 449, column: 35, scope: !1153)
!1153 = distinct !DILexicalBlock(scope: !1150, file: !49, line: 448, column: 38)
!1154 = !DILocation(line: 449, column: 52, scope: !1153)
!1155 = !DILocation(line: 449, column: 27, scope: !1153, atomGroup: 9, atomRank: 2)
!1156 = !DILocation(line: 453, column: 11, scope: !1109)
!1157 = !DILocation(line: 453, column: 27, scope: !1109, atomGroup: 11, atomRank: 2)
!1158 = !DILocation(line: 450, column: 5, scope: !1153)
!1159 = !DILocation(line: 0, scope: !1147)
!1160 = !DILocation(line: 454, column: 14, scope: !1109)
!1161 = !DILocation(line: 454, column: 37, scope: !1109)
!1162 = !DILocation(line: 454, column: 33, scope: !1109, atomGroup: 12, atomRank: 2)
!1163 = !DILocation(line: 455, column: 11, scope: !1109)
!1164 = !DILocation(line: 455, column: 27, scope: !1109, atomGroup: 13, atomRank: 2)
!1165 = !DILocation(line: 456, column: 31, scope: !1109)
!1166 = !DILocation(line: 456, column: 24, scope: !1109)
!1167 = !DILocation(line: 456, column: 7, scope: !1109, atomGroup: 14, atomRank: 2)
!1168 = !DILocation(line: 457, column: 16, scope: !1169, atomGroup: 15, atomRank: 2)
!1169 = distinct !DILexicalBlock(scope: !1109, file: !49, line: 457, column: 9)
!1170 = !DILocation(line: 457, column: 16, scope: !1169, atomGroup: 15, atomRank: 1)
!1171 = !DILocation(line: 458, column: 41, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1169, file: !49, line: 457, column: 21)
!1173 = !DILocation(line: 458, column: 67, scope: !1172)
!1174 = !DILocation(line: 458, column: 45, scope: !1172)
!1175 = !DILocation(line: 458, column: 77, scope: !1172)
!1176 = !DILocation(line: 458, column: 43, scope: !1172)
!1177 = !DILocation(line: 458, column: 18, scope: !1172, atomGroup: 16, atomRank: 2)
!1178 = !DILocation(line: 458, column: 16, scope: !1172, atomGroup: 16, atomRank: 1)
!1179 = !DILocation(line: 459, column: 5, scope: !1172)
!1180 = !DILocation(line: 460, column: 1, scope: !1109)
!1181 = !DILocation(line: 460, column: 1, scope: !1109, atomGroup: 17, atomRank: 1)
!1182 = !DISubprogram(name: "BtlOpp_GetDistance", scope: !356, file: !356, line: 54, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1183 = distinct !DISubprogram(name: "ChrCam_UpdateInput", scope: !49, file: !49, line: 463, type: !921, scopeLine: 463, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1184, keyInstructions: true)
!1184 = !{!1185, !1186, !1187, !1189}
!1185 = !DILocalVariable(name: "chr", arg: 1, scope: !1183, file: !49, line: 463, type: !52)
!1186 = !DILocalVariable(name: "dst", scope: !1183, file: !49, line: 464, type: !4)
!1187 = !DILocalVariable(name: "__r2l9", scope: !1188, file: !49, line: 476, type: !4)
!1188 = distinct !DILexicalBlock(scope: !1183, file: !49, line: 476, column: 6)
!1189 = !DILocalVariable(name: "__r2l10", scope: !1188, file: !49, line: 476, type: !4)
!1190 = !DILocation(line: 0, scope: !1183)
!1191 = !DILocation(line: 466, column: 9, scope: !1192)
!1192 = distinct !DILexicalBlock(scope: !1183, file: !49, line: 466, column: 9)
!1193 = !DILocation(line: 466, column: 9, scope: !1192, atomGroup: 2, atomRank: 2)
!1194 = !DILocation(line: 466, column: 9, scope: !1192, atomGroup: 2, atomRank: 1)
!1195 = !DILocation(line: 467, column: 18, scope: !1196)
!1196 = distinct !DILexicalBlock(scope: !1192, file: !49, line: 466, column: 44)
!1197 = !DILocation(line: 467, column: 26, scope: !1196)
!1198 = !DILocation(line: 467, column: 26, scope: !1196, atomGroup: 3, atomRank: 2)
!1199 = !DILocation(line: 468, column: 27, scope: !1196, atomGroup: 4, atomRank: 2)
!1200 = !DILocation(line: 468, column: 27, scope: !1196, atomGroup: 4, atomRank: 1)
!1201 = !DILocation(line: 469, column: 5, scope: !1196)
!1202 = !DILocation(line: 470, column: 9, scope: !1203)
!1203 = distinct !DILexicalBlock(scope: !1183, file: !49, line: 470, column: 9)
!1204 = !DILocation(line: 470, column: 9, scope: !1203, atomGroup: 5, atomRank: 2)
!1205 = !DILocation(line: 470, column: 9, scope: !1203, atomGroup: 5, atomRank: 1)
!1206 = !DILocation(line: 471, column: 9, scope: !1207)
!1207 = distinct !DILexicalBlock(scope: !1203, file: !49, line: 470, column: 35)
!1208 = !DILocation(line: 472, column: 5, scope: !1207)
!1209 = !DILocation(line: 473, column: 9, scope: !1210)
!1210 = distinct !DILexicalBlock(scope: !1203, file: !49, line: 472, column: 12)
!1211 = !DILocation(line: 464, column: 43, scope: !1183, atomGroup: 1, atomRank: 3)
!1212 = !DILocation(line: 475, column: 5, scope: !1183)
!1213 = !DILocation(line: 476, column: 95, scope: !1188)
!1214 = !DILocation(line: 476, column: 73, scope: !1188)
!1215 = !DILocation(line: 476, column: 30, scope: !1188)
!1216 = !DILocation(line: 476, column: 30, scope: !1188, atomGroup: 6, atomRank: 2)
!1217 = !DILocation(line: 0, scope: !1188)
!1218 = !DILocation(line: 476, column: 174, scope: !1188)
!1219 = !DILocation(line: 476, column: 155, scope: !1188)
!1220 = !DILocation(line: 477, column: 1, scope: !1183, atomGroup: 8, atomRank: 1)
!1221 = !DISubprogram(name: "BtlInput_IsPressed", scope: !356, file: !356, line: 63, type: !1028, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1222 = !DISubprogram(name: "BtlAnim_GetId", scope: !356, file: !356, line: 50, type: !1223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1223 = !DISubroutineType(types: !1224)
!1224 = !{!57, !52}
!1225 = distinct !DISubprogram(name: "ChrCam_Update", scope: !49, file: !49, line: 480, type: !921, scopeLine: 480, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1226, keyInstructions: true)
!1226 = !{!1227, !1228, !1229, !1230, !1231, !1232, !1233, !1234, !1235, !1236, !1237, !1238, !1239, !1240, !1241, !1242, !1245}
!1227 = !DILocalVariable(name: "chr", arg: 1, scope: !1225, file: !49, line: 480, type: !52)
!1228 = !DILocalVariable(name: "cam", scope: !1225, file: !49, line: 481, type: !156)
!1229 = !DILocalVariable(name: "eye", scope: !1225, file: !49, line: 482, type: !5)
!1230 = !DILocalVariable(name: "rot", scope: !1225, file: !49, line: 483, type: !5)
!1231 = !DILocalVariable(name: "target", scope: !1225, file: !49, line: 484, type: !5)
!1232 = !DILocalVariable(name: "shakePos", scope: !1225, file: !49, line: 485, type: !5)
!1233 = !DILocalVariable(name: "shakeRot", scope: !1225, file: !49, line: 486, type: !5)
!1234 = !DILocalVariable(name: "d", scope: !1225, file: !49, line: 487, type: !5)
!1235 = !DILocalVariable(name: "keepBehind", scope: !1225, file: !49, line: 488, type: !57)
!1236 = !DILocalVariable(name: "turn", scope: !1225, file: !49, line: 489, type: !57)
!1237 = !DILocalVariable(name: "smooth", scope: !1225, file: !49, line: 490, type: !57)
!1238 = !DILocalVariable(name: "limit", scope: !1225, file: !49, line: 491, type: !18)
!1239 = !DILocalVariable(name: "len", scope: !1225, file: !49, line: 492, type: !18)
!1240 = !DILocalVariable(name: "rate", scope: !1225, file: !49, line: 493, type: !18)
!1241 = !DILabel(scope: !1225, name: "shake", file: !49, line: 517, column: 1)
!1242 = !DILocalVariable(name: "k", scope: !1243, file: !49, line: 524, type: !18)
!1243 = distinct !DILexicalBlock(scope: !1244, file: !49, line: 523, column: 22)
!1244 = distinct !DILexicalBlock(scope: !1225, file: !49, line: 523, column: 9)
!1245 = !DILocalVariable(name: "k", scope: !1246, file: !49, line: 530, type: !18)
!1246 = distinct !DILexicalBlock(scope: !1247, file: !49, line: 529, column: 22)
!1247 = distinct !DILexicalBlock(scope: !1225, file: !49, line: 529, column: 9)
!1248 = distinct !DIAssignID()
!1249 = !DILocation(line: 0, scope: !1225)
!1250 = distinct !DIAssignID()
!1251 = distinct !DIAssignID()
!1252 = distinct !DIAssignID()
!1253 = distinct !DIAssignID()
!1254 = distinct !DIAssignID()
!1255 = !DILocation(line: 481, column: 41, scope: !1225, atomGroup: 1, atomRank: 3)
!1256 = !DILocation(line: 481, column: 35, scope: !1225, atomGroup: 1, atomRank: 2)
!1257 = !DILocation(line: 482, column: 5, scope: !1225)
!1258 = !DILocation(line: 483, column: 5, scope: !1225)
!1259 = !DILocation(line: 484, column: 5, scope: !1225)
!1260 = !DILocation(line: 485, column: 5, scope: !1225)
!1261 = !DILocation(line: 486, column: 5, scope: !1225)
!1262 = !DILocation(line: 487, column: 5, scope: !1225)
!1263 = !DILocation(line: 495, column: 9, scope: !1264)
!1264 = distinct !DILexicalBlock(scope: !1225, file: !49, line: 495, column: 9)
!1265 = !DILocation(line: 495, column: 9, scope: !1264, atomGroup: 4, atomRank: 2)
!1266 = !DILocation(line: 495, column: 9, scope: !1264, atomGroup: 4, atomRank: 1)
!1267 = !DILocation(line: 496, column: 35, scope: !1268)
!1268 = distinct !DILexicalBlock(scope: !1264, file: !49, line: 495, column: 38)
!1269 = !DILocation(line: 496, column: 9, scope: !1268)
!1270 = !DILocation(line: 497, column: 35, scope: !1268)
!1271 = !DILocation(line: 497, column: 9, scope: !1268)
!1272 = !DILocation(line: 498, column: 38, scope: !1268)
!1273 = !DILocation(line: 498, column: 9, scope: !1268)
!1274 = !DILocation(line: 499, column: 13, scope: !1275)
!1275 = distinct !DILexicalBlock(scope: !1268, file: !49, line: 499, column: 13)
!1276 = !DILocation(line: 499, column: 13, scope: !1275, atomGroup: 5, atomRank: 2)
!1277 = !DILocation(line: 499, column: 13, scope: !1275, atomGroup: 5, atomRank: 1)
!1278 = !DILocation(line: 500, column: 13, scope: !1279)
!1279 = distinct !DILexicalBlock(scope: !1275, file: !49, line: 499, column: 46)
!1280 = !DILocation(line: 501, column: 13, scope: !1279, atomGroup: 6, atomRank: 1)
!1281 = !DILocalVariable(name: "chr", arg: 1, scope: !1282, file: !49, line: 909, type: !52)
!1282 = distinct !DISubprogram(name: "ChrCam_IsCutActive", scope: !49, file: !49, line: 909, type: !1223, scopeLine: 909, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1283, keyInstructions: true)
!1283 = !{!1281, !1284}
!1284 = !DILocalVariable(name: "cut", scope: !1282, file: !49, line: 910, type: !1285)
!1285 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 32)
!1286 = !DILocation(line: 0, scope: !1282, inlinedAt: !1287)
!1287 = distinct !DILocation(line: 503, column: 16, scope: !1288)
!1288 = distinct !DILexicalBlock(scope: !1264, file: !49, line: 503, column: 16)
!1289 = !DILocation(line: 910, column: 44, scope: !1282, inlinedAt: !1287, atomGroup: 1, atomRank: 3)
!1290 = !DILocation(line: 910, column: 38, scope: !1282, inlinedAt: !1287, atomGroup: 1, atomRank: 2)
!1291 = !DILocation(line: 912, column: 14, scope: !1292, inlinedAt: !1287)
!1292 = distinct !DILexicalBlock(scope: !1282, file: !49, line: 912, column: 9)
!1293 = !DILocation(line: 912, column: 20, scope: !1292, inlinedAt: !1287, atomGroup: 2, atomRank: 2)
!1294 = !DILocation(line: 912, column: 24, scope: !1292, inlinedAt: !1287, atomGroup: 2, atomRank: 1)
!1295 = !DILocation(line: 912, column: 33, scope: !1292, inlinedAt: !1287)
!1296 = !DILocation(line: 912, column: 39, scope: !1292, inlinedAt: !1287)
!1297 = !DILocation(line: 912, column: 39, scope: !1292, inlinedAt: !1287, atomGroup: 3, atomRank: 2)
!1298 = !DILocation(line: 912, column: 24, scope: !1292, inlinedAt: !1287, atomGroup: 3, atomRank: 1)
!1299 = !DILocation(line: 915, column: 12, scope: !1282, inlinedAt: !1287)
!1300 = !DILocation(line: 915, column: 40, scope: !1282, inlinedAt: !1287, atomGroup: 5, atomRank: 3)
!1301 = !DILocation(line: 503, column: 16, scope: !1288, atomGroup: 7, atomRank: 1)
!1302 = !DILocation(line: 504, column: 9, scope: !1303)
!1303 = distinct !DILexicalBlock(scope: !1288, file: !49, line: 503, column: 41)
!1304 = !DILocation(line: 505, column: 9, scope: !1303, atomGroup: 8, atomRank: 1)
!1305 = !DILocation(line: 506, column: 16, scope: !1306)
!1306 = distinct !DILexicalBlock(scope: !1288, file: !49, line: 506, column: 16)
!1307 = !DILocation(line: 506, column: 16, scope: !1306, atomGroup: 9, atomRank: 2)
!1308 = !DILocation(line: 506, column: 44, scope: !1306, atomGroup: 9, atomRank: 1)
!1309 = !DILocation(line: 506, column: 47, scope: !1306)
!1310 = !DILocation(line: 506, column: 47, scope: !1306, atomGroup: 10, atomRank: 2)
!1311 = !DILocation(line: 506, column: 44, scope: !1306, atomGroup: 10, atomRank: 1)
!1312 = !DILocation(line: 507, column: 9, scope: !1313)
!1313 = distinct !DILexicalBlock(scope: !1306, file: !49, line: 506, column: 76)
!1314 = !DILocation(line: 509, column: 5, scope: !1313)
!1315 = !DILocation(line: 509, column: 16, scope: !1316)
!1316 = distinct !DILexicalBlock(scope: !1306, file: !49, line: 509, column: 16)
!1317 = !DILocation(line: 509, column: 16, scope: !1316, atomGroup: 12, atomRank: 2)
!1318 = !DILocation(line: 509, column: 16, scope: !1316, atomGroup: 12, atomRank: 1)
!1319 = !DILocation(line: 510, column: 9, scope: !1320)
!1320 = distinct !DILexicalBlock(scope: !1316, file: !49, line: 509, column: 42)
!1321 = !DILocation(line: 513, column: 5, scope: !1320)
!1322 = !DILocation(line: 514, column: 9, scope: !1323)
!1323 = distinct !DILexicalBlock(scope: !1316, file: !49, line: 513, column: 12)
!1324 = !DILocation(line: 517, column: 1, scope: !1225)
!1325 = !DILocation(line: 518, column: 25, scope: !1225)
!1326 = !DILocation(line: 518, column: 19, scope: !1225)
!1327 = !DILocation(line: 518, column: 5, scope: !1225)
!1328 = !DILocation(line: 519, column: 5, scope: !1225)
!1329 = !DILocation(line: 520, column: 5, scope: !1225)
!1330 = !DILocation(line: 521, column: 13, scope: !1225, atomGroup: 16, atomRank: 2)
!1331 = !DILocation(line: 522, column: 11, scope: !1225, atomGroup: 17, atomRank: 2)
!1332 = !DILocation(line: 523, column: 15, scope: !1244, atomGroup: 18, atomRank: 2)
!1333 = !DILocation(line: 523, column: 15, scope: !1244, atomGroup: 18, atomRank: 1)
!1334 = !DILocation(line: 524, column: 23, scope: !1243, atomGroup: 19, atomRank: 2)
!1335 = !DILocation(line: 0, scope: !1243)
!1336 = !DILocation(line: 525, column: 15, scope: !1243)
!1337 = !DILocation(line: 525, column: 15, scope: !1243, atomGroup: 20, atomRank: 2)
!1338 = !DILocation(line: 525, column: 15, scope: !1243, atomGroup: 20, atomRank: 1)
!1339 = distinct !DIAssignID()
!1340 = !DILocation(line: 526, column: 13, scope: !1243)
!1341 = !DILocation(line: 526, column: 15, scope: !1243)
!1342 = !DILocation(line: 526, column: 15, scope: !1243, atomGroup: 21, atomRank: 2)
!1343 = !DILocation(line: 526, column: 15, scope: !1243, atomGroup: 21, atomRank: 1)
!1344 = distinct !DIAssignID()
!1345 = !DILocation(line: 527, column: 5, scope: !1243)
!1346 = !DILocation(line: 528, column: 11, scope: !1225, atomGroup: 22, atomRank: 2)
!1347 = !DILocation(line: 529, column: 15, scope: !1247, atomGroup: 23, atomRank: 2)
!1348 = !DILocation(line: 529, column: 15, scope: !1247, atomGroup: 23, atomRank: 1)
!1349 = !DILocation(line: 530, column: 23, scope: !1246, atomGroup: 24, atomRank: 2)
!1350 = !DILocation(line: 0, scope: !1246)
!1351 = !DILocation(line: 531, column: 18, scope: !1246)
!1352 = !DILocation(line: 531, column: 18, scope: !1246, atomGroup: 25, atomRank: 2)
!1353 = !DILocation(line: 531, column: 18, scope: !1246, atomGroup: 25, atomRank: 1)
!1354 = distinct !DIAssignID()
!1355 = !DILocation(line: 532, column: 16, scope: !1246)
!1356 = !DILocation(line: 532, column: 18, scope: !1246)
!1357 = !DILocation(line: 532, column: 18, scope: !1246, atomGroup: 26, atomRank: 2)
!1358 = !DILocation(line: 532, column: 18, scope: !1246, atomGroup: 26, atomRank: 1)
!1359 = distinct !DIAssignID()
!1360 = !DILocation(line: 533, column: 5, scope: !1246)
!1361 = !DILocation(line: 534, column: 14, scope: !1225)
!1362 = !DILocation(line: 534, column: 42, scope: !1225, atomGroup: 27, atomRank: 3)
!1363 = !DILocation(line: 535, column: 9, scope: !1364)
!1364 = distinct !DILexicalBlock(scope: !1225, file: !49, line: 535, column: 9)
!1365 = !DILocation(line: 535, column: 9, scope: !1364, atomGroup: 28, atomRank: 2)
!1366 = !DILocation(line: 535, column: 9, scope: !1364, atomGroup: 28, atomRank: 1)
!1367 = !DILocation(line: 538, column: 12, scope: !1225, atomGroup: 30, atomRank: 2)
!1368 = !DILocation(line: 539, column: 9, scope: !1369, atomGroup: 31, atomRank: 1)
!1369 = distinct !DILexicalBlock(scope: !1225, file: !49, line: 539, column: 9)
!1370 = !DILocation(line: 540, column: 9, scope: !1371)
!1371 = distinct !DILexicalBlock(scope: !1369, file: !49, line: 539, column: 17)
!1372 = !DILocation(line: 541, column: 5, scope: !1371)
!1373 = !DILocation(line: 542, column: 9, scope: !1374)
!1374 = distinct !DILexicalBlock(scope: !1369, file: !49, line: 541, column: 12)
!1375 = !DILocation(line: 543, column: 21, scope: !1374, atomGroup: 32, atomRank: 2)
!1376 = !DILocation(line: 543, column: 14, scope: !1374)
!1377 = !DILocation(line: 543, column: 19, scope: !1374, atomGroup: 32, atomRank: 1)
!1378 = !DILocation(line: 545, column: 21, scope: !1225)
!1379 = !DILocation(line: 545, column: 15, scope: !1225)
!1380 = !DILocation(line: 545, column: 5, scope: !1225)
!1381 = !DILocation(line: 546, column: 9, scope: !1382, atomGroup: 33, atomRank: 1)
!1382 = distinct !DILexicalBlock(scope: !1225, file: !49, line: 546, column: 9)
!1383 = !DILocation(line: 547, column: 9, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !1382, file: !49, line: 546, column: 21)
!1385 = !DILocation(line: 548, column: 5, scope: !1384)
!1386 = !DILocation(line: 549, column: 40, scope: !1225)
!1387 = !DILocation(line: 549, column: 34, scope: !1225)
!1388 = !DILocation(line: 549, column: 76, scope: !1225)
!1389 = !DILocation(line: 549, column: 70, scope: !1225)
!1390 = !DILocation(line: 549, column: 91, scope: !1225)
!1391 = !DILocation(line: 549, column: 85, scope: !1225)
!1392 = !DILocation(line: 549, column: 16, scope: !1225, atomGroup: 34, atomRank: 2)
!1393 = !DILocation(line: 549, column: 10, scope: !1225)
!1394 = !DILocation(line: 549, column: 14, scope: !1225, atomGroup: 34, atomRank: 1)
!1395 = !DILocation(line: 550, column: 9, scope: !1396, atomGroup: 35, atomRank: 2)
!1396 = distinct !DILexicalBlock(scope: !1225, file: !49, line: 550, column: 9)
!1397 = !DILocation(line: 550, column: 18, scope: !1396, atomGroup: 35, atomRank: 1)
!1398 = !DILocation(line: 551, column: 9, scope: !1399)
!1399 = distinct !DILexicalBlock(scope: !1396, file: !49, line: 550, column: 27)
!1400 = !DILocation(line: 552, column: 5, scope: !1399)
!1401 = !DILocation(line: 0, scope: !1402)
!1402 = distinct !DILexicalBlock(scope: !1225, file: !49, line: 553, column: 9)
!1403 = !DILocation(line: 553, column: 9, scope: !1402, atomGroup: 37, atomRank: 1)
!1404 = !DILocation(line: 554, column: 9, scope: !1405)
!1405 = distinct !DILexicalBlock(scope: !1402, file: !49, line: 553, column: 17)
!1406 = !DILocation(line: 555, column: 9, scope: !1405)
!1407 = !DILocation(line: 556, column: 9, scope: !1405)
!1408 = !DILocation(line: 557, column: 9, scope: !1405)
!1409 = !DILocation(line: 558, column: 9, scope: !1405)
!1410 = !DILocation(line: 559, column: 5, scope: !1405)
!1411 = !DILocation(line: 560, column: 9, scope: !1412)
!1412 = distinct !DILexicalBlock(scope: !1402, file: !49, line: 559, column: 12)
!1413 = !DILocation(line: 562, column: 5, scope: !1225)
!1414 = !DILocation(line: 563, column: 5, scope: !1225)
!1415 = !DILocation(line: 564, column: 14, scope: !1225)
!1416 = !DILocation(line: 564, column: 16, scope: !1225, atomGroup: 38, atomRank: 1)
!1417 = !DILocation(line: 565, column: 14, scope: !1225)
!1418 = !DILocation(line: 565, column: 16, scope: !1225, atomGroup: 39, atomRank: 1)
!1419 = !DILocation(line: 566, column: 14, scope: !1225)
!1420 = !DILocation(line: 566, column: 16, scope: !1225, atomGroup: 40, atomRank: 1)
!1421 = !DILocation(line: 567, column: 17, scope: !1225)
!1422 = !DILocation(line: 567, column: 19, scope: !1225, atomGroup: 41, atomRank: 1)
!1423 = !DILocation(line: 568, column: 1, scope: !1225)
!1424 = !DILocation(line: 568, column: 1, scope: !1225, atomGroup: 42, atomRank: 1)
!1425 = !DISubprogram(name: "BtlChar_TestPrevFlag", scope: !356, file: !356, line: 46, type: !709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1426 = !DISubprogram(name: "BtlChar_SetFlag", scope: !356, file: !356, line: 45, type: !1427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1427 = !DISubroutineType(types: !1428)
!1428 = !{null, !52, !57}
!1429 = !DILocation(line: 0, scope: !1282)
!1430 = !DILocation(line: 910, column: 44, scope: !1282, atomGroup: 1, atomRank: 3)
!1431 = !DILocation(line: 910, column: 38, scope: !1282, atomGroup: 1, atomRank: 2)
!1432 = !DILocation(line: 912, column: 14, scope: !1292)
!1433 = !DILocation(line: 912, column: 20, scope: !1292, atomGroup: 2, atomRank: 2)
!1434 = !DILocation(line: 912, column: 24, scope: !1292, atomGroup: 2, atomRank: 1)
!1435 = !DILocation(line: 912, column: 33, scope: !1292)
!1436 = !DILocation(line: 912, column: 39, scope: !1292)
!1437 = !DILocation(line: 912, column: 39, scope: !1292, atomGroup: 3, atomRank: 2)
!1438 = !DILocation(line: 912, column: 24, scope: !1292, atomGroup: 3, atomRank: 1)
!1439 = !DILocation(line: 915, column: 12, scope: !1282)
!1440 = !DILocation(line: 915, column: 40, scope: !1282, atomGroup: 5, atomRank: 3)
!1441 = !DILocation(line: 915, column: 40, scope: !1282, atomGroup: 5, atomRank: 2)
!1442 = !DILocation(line: 915, column: 5, scope: !1282, atomGroup: 5, atomRank: 1)
!1443 = !DILocation(line: 916, column: 1, scope: !1282, atomGroup: 6, atomRank: 1)
!1444 = !DISubprogram(name: "ChrCam_CalcCut", scope: !22, file: !22, line: 179, type: !50, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1445 = !DISubprogram(name: "CamShake_Calc", scope: !87, file: !87, line: 157, type: !1446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1446 = !DISubroutineType(types: !1447)
!1447 = !{null, !1448, !149, !149}
!1448 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !86, size: 64)
!1449 = !DISubprogram(name: "Vec4_Add", scope: !356, file: !356, line: 15, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1450 = !DISubprogram(name: "CamShake_Tick", scope: !87, file: !87, line: 156, type: !1451, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1451 = !DISubroutineType(types: !1452)
!1452 = !{null, !1448}
!1453 = !DISubprogram(name: "BtlStage_GetRadius", scope: !356, file: !356, line: 72, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1454 = !DISubprogram(name: "ChrCam_GetRate", scope: !22, file: !22, line: 177, type: !1455, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1455 = !DISubroutineType(types: !1456)
!1456 = !{!18, !52, !149, !149}
!1457 = !DISubprogram(name: "Vec4_Lerp", scope: !356, file: !356, line: 22, type: !1458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1458 = !DISubroutineType(types: !1459)
!1459 = !{null, !149, !149, !149, !18}
!1460 = !DISubprogram(name: "ChrCam_CalcRate", scope: !22, file: !22, line: 176, type: !1455, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1461 = !DISubprogram(name: "BtlCam_TraceStage", scope: !87, file: !87, line: 143, type: !1462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1462 = !DISubroutineType(types: !1463)
!1463 = !{!57, !149, !149, !149, !1464, !1465}
!1464 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!1465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!1466 = !DISubprogram(name: "BtlUtil_WrapAngles", scope: !356, file: !356, line: 34, type: !364, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1467 = !DISubprogram(name: "BtlCharApi_GetBodyUnk1000", scope: !356, file: !356, line: 70, type: !357, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1468 = distinct !DISubprogram(name: "ChrCam_AddShake", scope: !49, file: !49, line: 582, type: !1469, scopeLine: 582, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1471, keyInstructions: true)
!1469 = !DISubroutineType(types: !1470)
!1470 = !{null, !52, !18, !18}
!1471 = !{!1472, !1473, !1474}
!1472 = !DILocalVariable(name: "chr", arg: 1, scope: !1468, file: !49, line: 582, type: !52)
!1473 = !DILocalVariable(name: "strength", arg: 2, scope: !1468, file: !49, line: 582, type: !18)
!1474 = !DILocalVariable(name: "time", arg: 3, scope: !1468, file: !49, line: 582, type: !18)
!1475 = !DILocation(line: 0, scope: !1468)
!1476 = !DILocation(line: 583, column: 18, scope: !1477)
!1477 = distinct !DILexicalBlock(scope: !1468, file: !49, line: 583, column: 9)
!1478 = !DILocation(line: 583, column: 24, scope: !1477, atomGroup: 1, atomRank: 2)
!1479 = !DILocation(line: 583, column: 24, scope: !1477, atomGroup: 1, atomRank: 1)
!1480 = !DILocation(line: 584, column: 32, scope: !1481)
!1481 = distinct !DILexicalBlock(scope: !1477, file: !49, line: 583, column: 30)
!1482 = !DILocation(line: 584, column: 9, scope: !1481)
!1483 = !DILocation(line: 585, column: 5, scope: !1481)
!1484 = !DILocation(line: 586, column: 1, scope: !1468, atomGroup: 2, atomRank: 1)
!1485 = !DISubprogram(name: "CamShake_Add", scope: !87, file: !87, line: 155, type: !1486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1486 = !DISubroutineType(types: !1487)
!1487 = !{null, !1448, !18, !18}
!1488 = distinct !DISubprogram(name: "ChrCam_UpdateDemo", scope: !49, file: !49, line: 589, type: !921, scopeLine: 589, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1489, keyInstructions: true)
!1489 = !{!1490}
!1490 = !DILocalVariable(name: "chr", arg: 1, scope: !1488, file: !49, line: 589, type: !52)
!1491 = !DILocation(line: 0, scope: !1488)
!1492 = !DILocation(line: 590, column: 9, scope: !1493)
!1493 = distinct !DILexicalBlock(scope: !1488, file: !49, line: 590, column: 9)
!1494 = !DILocation(line: 590, column: 9, scope: !1493, atomGroup: 1, atomRank: 2)
!1495 = !DILocation(line: 590, column: 9, scope: !1493, atomGroup: 1, atomRank: 1)
!1496 = !DILocation(line: 591, column: 9, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1493, file: !49, line: 590, column: 38)
!1498 = !DILocation(line: 592, column: 5, scope: !1497)
!1499 = !DILocation(line: 593, column: 9, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1488, file: !49, line: 593, column: 9)
!1501 = !DILocation(line: 593, column: 9, scope: !1500, atomGroup: 2, atomRank: 2)
!1502 = !DILocation(line: 593, column: 9, scope: !1500, atomGroup: 2, atomRank: 1)
!1503 = !DILocation(line: 594, column: 36, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1500, file: !49, line: 593, column: 38)
!1505 = !DILocation(line: 594, column: 9, scope: !1504)
!1506 = !DILocation(line: 595, column: 5, scope: !1504)
!1507 = !DILocation(line: 596, column: 9, scope: !1508)
!1508 = distinct !DILexicalBlock(scope: !1488, file: !49, line: 596, column: 9)
!1509 = !DILocation(line: 596, column: 9, scope: !1508, atomGroup: 3, atomRank: 2)
!1510 = !DILocation(line: 596, column: 9, scope: !1508, atomGroup: 3, atomRank: 1)
!1511 = !DILocation(line: 597, column: 36, scope: !1512)
!1512 = distinct !DILexicalBlock(scope: !1508, file: !49, line: 596, column: 38)
!1513 = !DILocation(line: 597, column: 9, scope: !1512)
!1514 = !DILocation(line: 598, column: 5, scope: !1512)
!1515 = !DILocation(line: 599, column: 9, scope: !1516)
!1516 = distinct !DILexicalBlock(scope: !1488, file: !49, line: 599, column: 9)
!1517 = !DILocation(line: 599, column: 9, scope: !1516, atomGroup: 4, atomRank: 2)
!1518 = !DILocation(line: 599, column: 9, scope: !1516, atomGroup: 4, atomRank: 1)
!1519 = !DILocation(line: 600, column: 36, scope: !1520)
!1520 = distinct !DILexicalBlock(scope: !1516, file: !49, line: 599, column: 38)
!1521 = !DILocation(line: 600, column: 9, scope: !1520)
!1522 = !DILocation(line: 601, column: 5, scope: !1520)
!1523 = !DILocation(line: 602, column: 1, scope: !1488, atomGroup: 5, atomRank: 1)
!1524 = !DISubprogram(name: "DemoCam_Stop", scope: !1525, file: !1525, line: 111, type: !1526, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1525 = !DIFile(filename: "include/battle/btl_demo_cam.h", directory: "/src")
!1526 = !DISubroutineType(types: !1527)
!1527 = !{null}
!1528 = !DISubprogram(name: "DemoCam_PlayCharAnim0", scope: !1525, file: !1525, line: 122, type: !1529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1529 = !DISubroutineType(types: !1530)
!1530 = !{null, !57}
!1531 = !DISubprogram(name: "DemoCam_PlayCharAnim1", scope: !1525, file: !1525, line: 123, type: !1529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1532 = !DISubprogram(name: "DemoCam_PlayCharAnim2", scope: !1525, file: !1525, line: 124, type: !1529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1533 = distinct !DISubprogram(name: "ChrCam_SetCut", scope: !49, file: !49, line: 605, type: !1534, scopeLine: 607, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1536, keyInstructions: true)
!1534 = !DISubroutineType(types: !1535)
!1535 = !{null, !52, !149, !149, !149, !149, !149, !149, !57, !18, !18, !18, !18, !18, !18, !57, !57, !57, !57, !57}
!1536 = !{!1537, !1538, !1539, !1540, !1541, !1542, !1543, !1544, !1545, !1546, !1547, !1548, !1549, !1550, !1551, !1552, !1553, !1554, !1555, !1556}
!1537 = !DILocalVariable(name: "chr", arg: 1, scope: !1533, file: !49, line: 605, type: !52)
!1538 = !DILocalVariable(name: "vecA", arg: 2, scope: !1533, file: !49, line: 605, type: !149)
!1539 = !DILocalVariable(name: "vecADelta", arg: 3, scope: !1533, file: !49, line: 605, type: !149)
!1540 = !DILocalVariable(name: "vecB", arg: 4, scope: !1533, file: !49, line: 605, type: !149)
!1541 = !DILocalVariable(name: "vecBDelta", arg: 5, scope: !1533, file: !49, line: 605, type: !149)
!1542 = !DILocalVariable(name: "vecC", arg: 6, scope: !1533, file: !49, line: 605, type: !149)
!1543 = !DILocalVariable(name: "vecCDelta", arg: 7, scope: !1533, file: !49, line: 606, type: !149)
!1544 = !DILocalVariable(name: "unk88", arg: 8, scope: !1533, file: !49, line: 606, type: !57)
!1545 = !DILocalVariable(name: "valA", arg: 9, scope: !1533, file: !49, line: 606, type: !18)
!1546 = !DILocalVariable(name: "valADelta", arg: 10, scope: !1533, file: !49, line: 606, type: !18)
!1547 = !DILocalVariable(name: "valB", arg: 11, scope: !1533, file: !49, line: 606, type: !18)
!1548 = !DILocalVariable(name: "valBDelta", arg: 12, scope: !1533, file: !49, line: 606, type: !18)
!1549 = !DILocalVariable(name: "valC", arg: 13, scope: !1533, file: !49, line: 606, type: !18)
!1550 = !DILocalVariable(name: "valCDelta", arg: 14, scope: !1533, file: !49, line: 607, type: !18)
!1551 = !DILocalVariable(name: "unk8C", arg: 15, scope: !1533, file: !49, line: 607, type: !57)
!1552 = !DILocalVariable(name: "unk90", arg: 16, scope: !1533, file: !49, line: 607, type: !57)
!1553 = !DILocalVariable(name: "unk94", arg: 17, scope: !1533, file: !49, line: 607, type: !57)
!1554 = !DILocalVariable(name: "time", arg: 18, scope: !1533, file: !49, line: 607, type: !57)
!1555 = !DILocalVariable(name: "flags", arg: 19, scope: !1533, file: !49, line: 607, type: !57)
!1556 = !DILocalVariable(name: "cut", scope: !1533, file: !49, line: 608, type: !1285)
!1557 = !DILocation(line: 0, scope: !1533)
!1558 = !DILocation(line: 608, column: 44, scope: !1533, atomGroup: 1, atomRank: 3)
!1559 = !DILocation(line: 608, column: 38, scope: !1533, atomGroup: 1, atomRank: 2)
!1560 = !DILocation(line: 610, column: 25, scope: !1533)
!1561 = !DILocation(line: 610, column: 5, scope: !1533)
!1562 = !DILocation(line: 611, column: 25, scope: !1533)
!1563 = !DILocation(line: 611, column: 5, scope: !1533)
!1564 = !DILocation(line: 612, column: 25, scope: !1533)
!1565 = !DILocation(line: 612, column: 5, scope: !1533)
!1566 = !DILocation(line: 613, column: 25, scope: !1533)
!1567 = !DILocation(line: 613, column: 5, scope: !1533)
!1568 = !DILocation(line: 614, column: 25, scope: !1533)
!1569 = !DILocation(line: 614, column: 5, scope: !1533)
!1570 = !DILocation(line: 615, column: 25, scope: !1533)
!1571 = !DILocation(line: 615, column: 5, scope: !1533)
!1572 = !DILocation(line: 616, column: 10, scope: !1533)
!1573 = !DILocation(line: 616, column: 16, scope: !1533, atomGroup: 2, atomRank: 1)
!1574 = !DILocation(line: 617, column: 10, scope: !1533)
!1575 = !DILocation(line: 617, column: 16, scope: !1533, atomGroup: 3, atomRank: 1)
!1576 = !DILocation(line: 618, column: 10, scope: !1533)
!1577 = !DILocation(line: 618, column: 16, scope: !1533, atomGroup: 4, atomRank: 1)
!1578 = !DILocation(line: 619, column: 10, scope: !1533)
!1579 = !DILocation(line: 619, column: 16, scope: !1533, atomGroup: 5, atomRank: 1)
!1580 = !DILocation(line: 620, column: 10, scope: !1533)
!1581 = !DILocation(line: 620, column: 15, scope: !1533, atomGroup: 6, atomRank: 1)
!1582 = !DILocation(line: 621, column: 10, scope: !1533)
!1583 = !DILocation(line: 621, column: 20, scope: !1533, atomGroup: 7, atomRank: 1)
!1584 = !DILocation(line: 622, column: 10, scope: !1533)
!1585 = !DILocation(line: 622, column: 15, scope: !1533, atomGroup: 8, atomRank: 1)
!1586 = !DILocation(line: 623, column: 10, scope: !1533)
!1587 = !DILocation(line: 623, column: 20, scope: !1533, atomGroup: 9, atomRank: 1)
!1588 = !DILocation(line: 624, column: 10, scope: !1533)
!1589 = !DILocation(line: 624, column: 15, scope: !1533, atomGroup: 10, atomRank: 1)
!1590 = !DILocation(line: 625, column: 10, scope: !1533)
!1591 = !DILocation(line: 625, column: 20, scope: !1533, atomGroup: 11, atomRank: 1)
!1592 = !DILocation(line: 626, column: 10, scope: !1533)
!1593 = !DILocation(line: 626, column: 16, scope: !1533, atomGroup: 12, atomRank: 1)
!1594 = !DILocation(line: 627, column: 10, scope: !1533)
!1595 = !DILocation(line: 627, column: 16, scope: !1533, atomGroup: 13, atomRank: 1)
!1596 = !DILocation(line: 628, column: 10, scope: !1533)
!1597 = !DILocation(line: 628, column: 16, scope: !1533, atomGroup: 14, atomRank: 1)
!1598 = !DILocation(line: 629, column: 15, scope: !1599)
!1599 = distinct !DILexicalBlock(scope: !1533, file: !49, line: 629, column: 9)
!1600 = !DILocation(line: 629, column: 15, scope: !1599, atomGroup: 15, atomRank: 2)
!1601 = !DILocation(line: 629, column: 15, scope: !1599, atomGroup: 15, atomRank: 1)
!1602 = !DILocation(line: 630, column: 9, scope: !1603)
!1603 = distinct !DILexicalBlock(scope: !1599, file: !49, line: 629, column: 24)
!1604 = !DILocation(line: 631, column: 5, scope: !1603)
!1605 = !DILocation(line: 632, column: 15, scope: !1606)
!1606 = distinct !DILexicalBlock(scope: !1533, file: !49, line: 632, column: 9)
!1607 = !DILocation(line: 632, column: 15, scope: !1606, atomGroup: 16, atomRank: 2)
!1608 = !DILocation(line: 632, column: 15, scope: !1606, atomGroup: 16, atomRank: 1)
!1609 = !DILocation(line: 633, column: 9, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1606, file: !49, line: 632, column: 24)
!1611 = !DILocation(line: 634, column: 5, scope: !1610)
!1612 = !DILocation(line: 635, column: 1, scope: !1533, atomGroup: 17, atomRank: 1)
!1613 = distinct !DISubprogram(name: "ChrCam_BlendToCut", scope: !49, file: !49, line: 638, type: !1614, scopeLine: 639, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1616, keyInstructions: true)
!1614 = !DISubroutineType(types: !1615)
!1615 = !{null, !52, !149, !149, !149, !57, !57, !18, !18, !18, !57, !57}
!1616 = !{!1617, !1618, !1619, !1620, !1621, !1622, !1623, !1624, !1625, !1626, !1627, !1628, !1629, !1630, !1631, !1632, !1633, !1634, !1635, !1636, !1637, !1638, !1639, !1640, !1641, !1642}
!1617 = !DILocalVariable(name: "chr", arg: 1, scope: !1613, file: !49, line: 638, type: !52)
!1618 = !DILocalVariable(name: "vecADelta", arg: 2, scope: !1613, file: !49, line: 638, type: !149)
!1619 = !DILocalVariable(name: "vecBDelta", arg: 3, scope: !1613, file: !49, line: 638, type: !149)
!1620 = !DILocalVariable(name: "vecCDelta", arg: 4, scope: !1613, file: !49, line: 638, type: !149)
!1621 = !DILocalVariable(name: "unk8C", arg: 5, scope: !1613, file: !49, line: 638, type: !57)
!1622 = !DILocalVariable(name: "unk94", arg: 6, scope: !1613, file: !49, line: 638, type: !57)
!1623 = !DILocalVariable(name: "valADelta", arg: 7, scope: !1613, file: !49, line: 639, type: !18)
!1624 = !DILocalVariable(name: "valBDelta", arg: 8, scope: !1613, file: !49, line: 639, type: !18)
!1625 = !DILocalVariable(name: "valCDelta", arg: 9, scope: !1613, file: !49, line: 639, type: !18)
!1626 = !DILocalVariable(name: "time", arg: 10, scope: !1613, file: !49, line: 639, type: !57)
!1627 = !DILocalVariable(name: "flags", arg: 11, scope: !1613, file: !49, line: 639, type: !57)
!1628 = !DILocalVariable(name: "vecA", scope: !1613, file: !49, line: 640, type: !5)
!1629 = !DILocalVariable(name: "vecB", scope: !1613, file: !49, line: 641, type: !5)
!1630 = !DILocalVariable(name: "vecC", scope: !1613, file: !49, line: 642, type: !5)
!1631 = !DILocalVariable(name: "dir", scope: !1613, file: !49, line: 643, type: !5)
!1632 = !DILocalVariable(name: "valA", scope: !1613, file: !49, line: 644, type: !18)
!1633 = !DILocalVariable(name: "valB", scope: !1613, file: !49, line: 645, type: !18)
!1634 = !DILocalVariable(name: "valC", scope: !1613, file: !49, line: 646, type: !18)
!1635 = !DILocalVariable(name: "pitch", scope: !1613, file: !49, line: 647, type: !18)
!1636 = !DILocalVariable(name: "cut", scope: !1613, file: !49, line: 648, type: !1285)
!1637 = !DILocalVariable(name: "cam", scope: !1613, file: !49, line: 649, type: !156)
!1638 = !DILocalVariable(name: "pb", scope: !1613, file: !49, line: 650, type: !4)
!1639 = !DILocalVariable(name: "pc", scope: !1613, file: !49, line: 651, type: !4)
!1640 = !DILocalVariable(name: "unk88", scope: !1613, file: !49, line: 652, type: !57)
!1641 = !DILocalVariable(name: "unk90", scope: !1613, file: !49, line: 653, type: !57)
!1642 = !DILocalVariable(name: "t", scope: !1613, file: !49, line: 654, type: !18)
!1643 = distinct !DIAssignID()
!1644 = !DILocation(line: 0, scope: !1613)
!1645 = distinct !DIAssignID()
!1646 = distinct !DIAssignID()
!1647 = distinct !DIAssignID()
!1648 = !DILocation(line: 640, column: 5, scope: !1613)
!1649 = !DILocation(line: 641, column: 5, scope: !1613)
!1650 = !DILocation(line: 642, column: 5, scope: !1613)
!1651 = !DILocation(line: 643, column: 5, scope: !1613)
!1652 = !DILocation(line: 648, column: 44, scope: !1613, atomGroup: 1, atomRank: 3)
!1653 = !DILocation(line: 648, column: 38, scope: !1613, atomGroup: 1, atomRank: 2)
!1654 = !DILocation(line: 656, column: 14, scope: !1655)
!1655 = distinct !DILexicalBlock(scope: !1613, file: !49, line: 656, column: 9)
!1656 = !DILocation(line: 656, column: 20, scope: !1655, atomGroup: 3, atomRank: 2)
!1657 = !DILocation(line: 656, column: 24, scope: !1655, atomGroup: 3, atomRank: 1)
!1658 = !DILocation(line: 656, column: 33, scope: !1655)
!1659 = !DILocation(line: 656, column: 39, scope: !1655)
!1660 = !DILocation(line: 656, column: 39, scope: !1655, atomGroup: 4, atomRank: 2)
!1661 = !DILocation(line: 656, column: 24, scope: !1655, atomGroup: 4, atomRank: 1)
!1662 = !DILocation(line: 657, column: 18, scope: !1663)
!1663 = distinct !DILexicalBlock(scope: !1664, file: !49, line: 657, column: 13)
!1664 = distinct !DILexicalBlock(scope: !1655, file: !49, line: 656, column: 49)
!1665 = !DILocation(line: 657, column: 24, scope: !1663, atomGroup: 5, atomRank: 2)
!1666 = !DILocation(line: 657, column: 24, scope: !1663, atomGroup: 5, atomRank: 1)
!1667 = !DILocation(line: 658, column: 33, scope: !1668)
!1668 = distinct !DILexicalBlock(scope: !1663, file: !49, line: 657, column: 29)
!1669 = !DILocation(line: 658, column: 51, scope: !1668)
!1670 = !DILocation(line: 658, column: 49, scope: !1668)
!1671 = !DILocation(line: 658, column: 31, scope: !1668, atomGroup: 6, atomRank: 2)
!1672 = !DILocation(line: 659, column: 9, scope: !1668)
!1673 = !DILocation(line: 660, column: 37, scope: !1664)
!1674 = !DILocation(line: 660, column: 9, scope: !1664)
!1675 = !DILocation(line: 661, column: 35, scope: !1664)
!1676 = !DILocation(line: 661, column: 9, scope: !1664)
!1677 = !DILocation(line: 663, column: 34, scope: !1664)
!1678 = !DILocation(line: 663, column: 9, scope: !1664)
!1679 = !DILocation(line: 664, column: 32, scope: !1664)
!1680 = !DILocation(line: 664, column: 9, scope: !1664)
!1681 = !DILocation(line: 666, column: 34, scope: !1664)
!1682 = !DILocation(line: 666, column: 9, scope: !1664)
!1683 = !DILocation(line: 667, column: 32, scope: !1664)
!1684 = !DILocation(line: 667, column: 9, scope: !1664)
!1685 = !DILocation(line: 668, column: 22, scope: !1664)
!1686 = !DILocation(line: 668, column: 22, scope: !1664, atomGroup: 9, atomRank: 2)
!1687 = !DILocation(line: 669, column: 21, scope: !1664)
!1688 = !DILocation(line: 669, column: 33, scope: !1664)
!1689 = !DILocation(line: 669, column: 43, scope: !1664)
!1690 = !DILocation(line: 669, column: 26, scope: !1664, atomGroup: 10, atomRank: 2)
!1691 = !DILocation(line: 670, column: 21, scope: !1664)
!1692 = !DILocation(line: 670, column: 33, scope: !1664)
!1693 = !DILocation(line: 670, column: 43, scope: !1664)
!1694 = !DILocation(line: 670, column: 26, scope: !1664, atomGroup: 11, atomRank: 2)
!1695 = !DILocation(line: 671, column: 22, scope: !1664)
!1696 = !DILocation(line: 671, column: 22, scope: !1664, atomGroup: 12, atomRank: 2)
!1697 = !DILocation(line: 672, column: 21, scope: !1664)
!1698 = !DILocation(line: 672, column: 33, scope: !1664)
!1699 = !DILocation(line: 672, column: 43, scope: !1664)
!1700 = !DILocation(line: 672, column: 26, scope: !1664, atomGroup: 13, atomRank: 2)
!1701 = !DILocation(line: 673, column: 5, scope: !1664)
!1702 = !DILocation(line: 674, column: 21, scope: !1703, atomGroup: 14, atomRank: 3)
!1703 = distinct !DILexicalBlock(scope: !1655, file: !49, line: 673, column: 12)
!1704 = !DILocation(line: 674, column: 15, scope: !1703, atomGroup: 14, atomRank: 2)
!1705 = !DILocation(line: 678, column: 21, scope: !1703)
!1706 = !DILocation(line: 678, column: 25, scope: !1703, atomGroup: 18, atomRank: 2)
!1707 = !DILocation(line: 679, column: 25, scope: !1703)
!1708 = !DILocation(line: 679, column: 25, scope: !1703, atomGroup: 19, atomRank: 2)
!1709 = !DILocation(line: 680, column: 33, scope: !1703)
!1710 = !DILocation(line: 680, column: 9, scope: !1703)
!1711 = !DILocation(line: 681, column: 17, scope: !1703, atomGroup: 20, atomRank: 2)
!1712 = !DILocation(line: 682, column: 9, scope: !1703)
!1713 = !DILocation(line: 683, column: 16, scope: !1703, atomGroup: 21, atomRank: 2)
!1714 = !DILocation(line: 684, column: 17, scope: !1703)
!1715 = !DILocation(line: 684, column: 36, scope: !1703)
!1716 = !DILocation(line: 684, column: 34, scope: !1703, atomGroup: 22, atomRank: 2)
!1717 = !DILocation(line: 684, column: 15, scope: !1703, atomGroup: 22, atomRank: 1)
!1718 = distinct !DIAssignID()
!1719 = !DILocation(line: 685, column: 17, scope: !1703, atomGroup: 23, atomRank: 2)
!1720 = !DILocation(line: 685, column: 13, scope: !1703)
!1721 = !DILocation(line: 685, column: 15, scope: !1703, atomGroup: 23, atomRank: 1)
!1722 = distinct !DIAssignID()
!1723 = !DILocation(line: 686, column: 17, scope: !1703)
!1724 = !DILocation(line: 686, column: 36, scope: !1703)
!1725 = !DILocation(line: 686, column: 34, scope: !1703, atomGroup: 24, atomRank: 2)
!1726 = !DILocation(line: 686, column: 13, scope: !1703)
!1727 = !DILocation(line: 686, column: 15, scope: !1703, atomGroup: 24, atomRank: 1)
!1728 = distinct !DIAssignID()
!1729 = !DILocation(line: 687, column: 9, scope: !1703)
!1730 = !DILocation(line: 688, column: 9, scope: !1703)
!1731 = !DILocation(line: 690, column: 9, scope: !1703)
!1732 = !DILocation(line: 0, scope: !1655)
!1733 = !DILocation(line: 692, column: 11, scope: !1613, atomGroup: 26, atomRank: 2)
!1734 = !DILocation(line: 693, column: 5, scope: !1613)
!1735 = !DILocation(line: 695, column: 1, scope: !1613)
!1736 = !DILocation(line: 695, column: 1, scope: !1613, atomGroup: 27, atomRank: 1)
!1737 = distinct !DISubprogram(name: "ChrCam_RequestCut", scope: !49, file: !49, line: 698, type: !1738, scopeLine: 698, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1740, keyInstructions: true)
!1738 = !DISubroutineType(types: !1739)
!1739 = !{null, !52, !57, !57}
!1740 = !{!1741, !1742, !1743}
!1741 = !DILocalVariable(name: "chr", arg: 1, scope: !1737, file: !49, line: 698, type: !52)
!1742 = !DILocalVariable(name: "table", arg: 2, scope: !1737, file: !49, line: 698, type: !57)
!1743 = !DILocalVariable(name: "index", arg: 3, scope: !1737, file: !49, line: 698, type: !57)
!1744 = !DILocation(line: 0, scope: !1737)
!1745 = !DILocation(line: 699, column: 10, scope: !1737)
!1746 = !DILocation(line: 699, column: 19, scope: !1737, atomGroup: 1, atomRank: 1)
!1747 = !DILocation(line: 700, column: 14, scope: !1737)
!1748 = !DILocation(line: 700, column: 19, scope: !1737, atomGroup: 2, atomRank: 1)
!1749 = !DILocation(line: 701, column: 5, scope: !1737)
!1750 = !DILocation(line: 702, column: 1, scope: !1737, atomGroup: 3, atomRank: 1)
!1751 = distinct !DISubprogram(name: "ChrCam_StartCut", scope: !49, file: !49, line: 705, type: !921, scopeLine: 705, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1752, keyInstructions: true)
!1752 = !{!1753, !1754, !1755, !1756, !1757, !1758, !1759, !1760, !1761, !1762, !1763, !1764, !1768, !1769, !1770, !1771, !1772, !1773, !1774, !1775, !1776, !1777, !1778, !1779, !1780, !1781, !1782, !1783, !1784, !1785, !1786, !1787, !1788, !1789, !1790, !1791, !1795, !1796, !1800}
!1753 = !DILocalVariable(name: "chr", arg: 1, scope: !1751, file: !49, line: 705, type: !52)
!1754 = !DILocalVariable(name: "vecA", scope: !1751, file: !49, line: 706, type: !5)
!1755 = !DILocalVariable(name: "vecADelta", scope: !1751, file: !49, line: 707, type: !5)
!1756 = !DILocalVariable(name: "vecB", scope: !1751, file: !49, line: 708, type: !5)
!1757 = !DILocalVariable(name: "vecC", scope: !1751, file: !49, line: 709, type: !5)
!1758 = !DILocalVariable(name: "vecCDelta", scope: !1751, file: !49, line: 710, type: !5)
!1759 = !DILocalVariable(name: "oppRot", scope: !1751, file: !49, line: 711, type: !5)
!1760 = !DILocalVariable(name: "tmpA", scope: !1751, file: !49, line: 712, type: !5)
!1761 = !DILocalVariable(name: "own", scope: !1751, file: !49, line: 713, type: !5)
!1762 = !DILocalVariable(name: "opp", scope: !1751, file: !49, line: 714, type: !5)
!1763 = !DILocalVariable(name: "mid", scope: !1751, file: !49, line: 715, type: !5)
!1764 = !DILocalVariable(name: "scales", scope: !1751, file: !49, line: 716, type: !1765)
!1765 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 64, elements: !1766)
!1766 = !{!1767}
!1767 = !DISubrange(count: 2)
!1768 = !DILocalVariable(name: "tmpB", scope: !1751, file: !49, line: 717, type: !5)
!1769 = !DILocalVariable(name: "own2", scope: !1751, file: !49, line: 718, type: !5)
!1770 = !DILocalVariable(name: "opp2", scope: !1751, file: !49, line: 719, type: !5)
!1771 = !DILocalVariable(name: "mid2", scope: !1751, file: !49, line: 720, type: !5)
!1772 = !DILocalVariable(name: "def", scope: !1751, file: !49, line: 721, type: !20)
!1773 = !DILocalVariable(name: "unk88", scope: !1751, file: !49, line: 722, type: !57)
!1774 = !DILocalVariable(name: "obj", scope: !1751, file: !49, line: 723, type: !14)
!1775 = !DILocalVariable(name: "flags", scope: !1751, file: !49, line: 724, type: !37)
!1776 = !DILocalVariable(name: "unk8C", scope: !1751, file: !49, line: 725, type: !57)
!1777 = !DILocalVariable(name: "unk90", scope: !1751, file: !49, line: 726, type: !57)
!1778 = !DILocalVariable(name: "unk94", scope: !1751, file: !49, line: 727, type: !57)
!1779 = !DILocalVariable(name: "yaw", scope: !1751, file: !49, line: 728, type: !18)
!1780 = !DILocalVariable(name: "scale", scope: !1751, file: !49, line: 729, type: !18)
!1781 = !DILocalVariable(name: "pi", scope: !1751, file: !49, line: 730, type: !18)
!1782 = !DILocalVariable(name: "half", scope: !1751, file: !49, line: 731, type: !18)
!1783 = !DILocalVariable(name: "valA", scope: !1751, file: !49, line: 732, type: !18)
!1784 = !DILocalVariable(name: "valADelta", scope: !1751, file: !49, line: 733, type: !18)
!1785 = !DILocalVariable(name: "valB", scope: !1751, file: !49, line: 734, type: !18)
!1786 = !DILocalVariable(name: "valBDelta", scope: !1751, file: !49, line: 735, type: !18)
!1787 = !DILocalVariable(name: "valC", scope: !1751, file: !49, line: 736, type: !18)
!1788 = !DILocalVariable(name: "valCDelta", scope: !1751, file: !49, line: 737, type: !18)
!1789 = !DILocalVariable(name: "time", scope: !1751, file: !49, line: 738, type: !57)
!1790 = !DILocalVariable(name: "cutFlags", scope: !1751, file: !49, line: 739, type: !57)
!1791 = !DILocalVariable(name: "__r2l11", scope: !1792, file: !49, line: 773, type: !4)
!1792 = distinct !DILexicalBlock(scope: !1793, file: !49, line: 773, column: 10)
!1793 = distinct !DILexicalBlock(scope: !1794, file: !49, line: 757, column: 25)
!1794 = distinct !DILexicalBlock(scope: !1751, file: !49, line: 757, column: 9)
!1795 = !DILocalVariable(name: "__r2l12", scope: !1792, file: !49, line: 773, type: !149)
!1796 = !DILocalVariable(name: "__r2l13", scope: !1797, file: !49, line: 811, type: !4)
!1797 = distinct !DILexicalBlock(scope: !1798, file: !49, line: 811, column: 10)
!1798 = distinct !DILexicalBlock(scope: !1799, file: !49, line: 796, column: 12)
!1799 = distinct !DILexicalBlock(scope: !1794, file: !49, line: 774, column: 16)
!1800 = !DILocalVariable(name: "__r2l14", scope: !1797, file: !49, line: 811, type: !149)
!1801 = distinct !DIAssignID()
!1802 = !DILocation(line: 0, scope: !1751)
!1803 = distinct !DIAssignID()
!1804 = distinct !DIAssignID()
!1805 = distinct !DIAssignID()
!1806 = distinct !DIAssignID()
!1807 = distinct !DIAssignID()
!1808 = distinct !DIAssignID()
!1809 = distinct !DIAssignID()
!1810 = distinct !DIAssignID()
!1811 = distinct !DIAssignID()
!1812 = distinct !DIAssignID()
!1813 = distinct !DIAssignID()
!1814 = distinct !DIAssignID()
!1815 = distinct !DIAssignID()
!1816 = !DILocation(line: 706, column: 5, scope: !1751)
!1817 = !DILocation(line: 707, column: 5, scope: !1751)
!1818 = !DILocation(line: 708, column: 5, scope: !1751)
!1819 = !DILocation(line: 709, column: 5, scope: !1751)
!1820 = !DILocation(line: 710, column: 5, scope: !1751)
!1821 = !DILocation(line: 711, column: 5, scope: !1751)
!1822 = !DILocation(line: 712, column: 5, scope: !1751)
!1823 = !DILocation(line: 713, column: 5, scope: !1751)
!1824 = !DILocation(line: 714, column: 5, scope: !1751)
!1825 = !DILocation(line: 715, column: 5, scope: !1751)
!1826 = !DILocation(line: 717, column: 5, scope: !1751)
!1827 = !DILocation(line: 718, column: 5, scope: !1751)
!1828 = !DILocation(line: 719, column: 5, scope: !1751)
!1829 = !DILocation(line: 720, column: 5, scope: !1751)
!1830 = !DILocation(line: 741, column: 11, scope: !1751, atomGroup: 2, atomRank: 3)
!1831 = !DILocation(line: 741, column: 11, scope: !1751, atomGroup: 2, atomRank: 2)
!1832 = !DILocation(line: 742, column: 10, scope: !1833)
!1833 = distinct !DILexicalBlock(scope: !1751, file: !49, line: 742, column: 9)
!1834 = !DILocation(line: 742, column: 10, scope: !1833, atomGroup: 3, atomRank: 2)
!1835 = !DILocation(line: 742, column: 9, scope: !1833, atomGroup: 3, atomRank: 1)
!1836 = !DILocation(line: 745, column: 18, scope: !1751)
!1837 = !DILocation(line: 745, column: 22, scope: !1751, atomGroup: 5, atomRank: 2)
!1838 = !DILocation(line: 745, column: 5, scope: !1751, atomGroup: 5, atomRank: 1)
!1839 = !DILocation(line: 747, column: 21, scope: !1840)
!1840 = distinct !DILexicalBlock(scope: !1751, file: !49, line: 745, column: 28)
!1841 = !DILocation(line: 748, column: 13, scope: !1840, atomGroup: 7, atomRank: 1)
!1842 = !DILocation(line: 750, column: 20, scope: !1840)
!1843 = !DILocation(line: 750, column: 31, scope: !1840)
!1844 = !DILocation(line: 751, column: 13, scope: !1840, atomGroup: 9, atomRank: 1)
!1845 = !DILocation(line: 0, scope: !1840)
!1846 = !DILocation(line: 753, column: 13, scope: !1847, atomGroup: 10, atomRank: 2)
!1847 = distinct !DILexicalBlock(scope: !1751, file: !49, line: 753, column: 9)
!1848 = !DILocation(line: 753, column: 13, scope: !1847, atomGroup: 10, atomRank: 1)
!1849 = !DILocation(line: 756, column: 18, scope: !1751)
!1850 = !DILocation(line: 756, column: 18, scope: !1751, atomGroup: 12, atomRank: 2)
!1851 = !DILocation(line: 757, column: 9, scope: !1794)
!1852 = !DILocation(line: 757, column: 15, scope: !1794)
!1853 = !DILocation(line: 757, column: 15, scope: !1794, atomGroup: 13, atomRank: 2)
!1854 = !DILocation(line: 757, column: 15, scope: !1794, atomGroup: 13, atomRank: 1)
!1855 = !DILocation(line: 758, column: 9, scope: !1793)
!1856 = !DILocation(line: 759, column: 22, scope: !1793)
!1857 = !DILocation(line: 759, column: 22, scope: !1793, atomGroup: 14, atomRank: 2)
!1858 = !DILocation(line: 760, column: 17, scope: !1793, atomGroup: 15, atomRank: 2)
!1859 = !DILocation(line: 761, column: 19, scope: !1860)
!1860 = distinct !DILexicalBlock(scope: !1793, file: !49, line: 761, column: 13)
!1861 = !DILocation(line: 761, column: 19, scope: !1860, atomGroup: 16, atomRank: 2)
!1862 = !DILocation(line: 761, column: 19, scope: !1860, atomGroup: 16, atomRank: 1)
!1863 = !DILocation(line: 762, column: 13, scope: !1864)
!1864 = distinct !DILexicalBlock(scope: !1860, file: !49, line: 761, column: 29)
!1865 = !DILocation(line: 763, column: 13, scope: !1864)
!1866 = !DILocation(line: 764, column: 26, scope: !1864)
!1867 = !DILocation(line: 764, column: 21, scope: !1864)
!1868 = !DILocation(line: 764, column: 32, scope: !1864, atomGroup: 17, atomRank: 2)
!1869 = !DILocation(line: 765, column: 26, scope: !1864)
!1870 = !DILocation(line: 765, column: 21, scope: !1864)
!1871 = !DILocation(line: 765, column: 33, scope: !1864, atomGroup: 18, atomRank: 2)
!1872 = !DILocation(line: 766, column: 9, scope: !1864)
!1873 = !DILocation(line: 768, column: 41, scope: !1874)
!1874 = distinct !DILexicalBlock(scope: !1860, file: !49, line: 766, column: 16)
!1875 = !DILocation(line: 768, column: 36, scope: !1874)
!1876 = !DILocation(line: 768, column: 13, scope: !1874)
!1877 = !DILocation(line: 769, column: 41, scope: !1874)
!1878 = !DILocation(line: 769, column: 36, scope: !1874)
!1879 = !DILocation(line: 769, column: 13, scope: !1874)
!1880 = !DILocation(line: 770, column: 13, scope: !1874)
!1881 = !DILocation(line: 0, scope: !1860)
!1882 = !DILocation(line: 773, column: 100, scope: !1792)
!1883 = !DILocation(line: 773, column: 78, scope: !1792)
!1884 = !DILocation(line: 773, column: 35, scope: !1792)
!1885 = !DILocation(line: 773, column: 35, scope: !1792, atomGroup: 21, atomRank: 2)
!1886 = !DILocation(line: 0, scope: !1792)
!1887 = !DILocation(line: 773, column: 180, scope: !1792)
!1888 = !DILocation(line: 773, column: 161, scope: !1792)
!1889 = !DILocation(line: 774, column: 5, scope: !1793)
!1890 = !DILocation(line: 774, column: 22, scope: !1799)
!1891 = !DILocation(line: 774, column: 22, scope: !1799, atomGroup: 23, atomRank: 2)
!1892 = !DILocation(line: 0, scope: !1799)
!1893 = !DILocation(line: 774, column: 22, scope: !1799, atomGroup: 23, atomRank: 1)
!1894 = !DILocation(line: 777, column: 21, scope: !1895, atomGroup: 26, atomRank: 2)
!1895 = distinct !DILexicalBlock(scope: !1799, file: !49, line: 774, column: 32)
!1896 = !DILocation(line: 778, column: 28, scope: !1895, atomGroup: 28, atomRank: 2)
!1897 = !DILocation(line: 778, column: 17, scope: !1895, atomGroup: 28, atomRank: 1)
!1898 = !DILocation(line: 780, column: 36, scope: !1895)
!1899 = !DILocation(line: 780, column: 48, scope: !1895)
!1900 = !DILocation(line: 780, column: 43, scope: !1895)
!1901 = !DILocation(line: 780, column: 9, scope: !1895)
!1902 = !DILocation(line: 782, column: 37, scope: !1895)
!1903 = !DILocation(line: 782, column: 32, scope: !1895)
!1904 = !DILocation(line: 782, column: 9, scope: !1895)
!1905 = !DILocation(line: 783, column: 9, scope: !1895)
!1906 = !DILocation(line: 785, column: 36, scope: !1895)
!1907 = !DILocation(line: 785, column: 48, scope: !1895)
!1908 = !DILocation(line: 785, column: 43, scope: !1895)
!1909 = !DILocation(line: 785, column: 9, scope: !1895)
!1910 = !DILocation(line: 786, column: 37, scope: !1895)
!1911 = !DILocation(line: 786, column: 32, scope: !1895)
!1912 = !DILocation(line: 786, column: 9, scope: !1895)
!1913 = !DILocation(line: 787, column: 9, scope: !1895)
!1914 = !DILocation(line: 788, column: 9, scope: !1895)
!1915 = !DILocation(line: 789, column: 9, scope: !1895)
!1916 = !DILocation(line: 790, column: 19, scope: !1917)
!1917 = distinct !DILexicalBlock(scope: !1895, file: !49, line: 790, column: 13)
!1918 = !DILocation(line: 790, column: 19, scope: !1917, atomGroup: 32, atomRank: 2)
!1919 = !DILocation(line: 790, column: 19, scope: !1917, atomGroup: 32, atomRank: 1)
!1920 = !DILocation(line: 791, column: 13, scope: !1921)
!1921 = distinct !DILexicalBlock(scope: !1917, file: !49, line: 790, column: 29)
!1922 = !DILocation(line: 792, column: 13, scope: !1921)
!1923 = !DILocation(line: 793, column: 26, scope: !1921)
!1924 = !DILocation(line: 793, column: 21, scope: !1921)
!1925 = !DILocation(line: 793, column: 32, scope: !1921, atomGroup: 33, atomRank: 2)
!1926 = !DILocation(line: 794, column: 26, scope: !1921)
!1927 = !DILocation(line: 794, column: 21, scope: !1921)
!1928 = !DILocation(line: 794, column: 33, scope: !1921, atomGroup: 34, atomRank: 2)
!1929 = !DILocation(line: 795, column: 9, scope: !1921)
!1930 = !DILocation(line: 799, column: 19, scope: !1931)
!1931 = distinct !DILexicalBlock(scope: !1798, file: !49, line: 799, column: 13)
!1932 = !DILocation(line: 799, column: 19, scope: !1931, atomGroup: 37, atomRank: 2)
!1933 = !DILocation(line: 799, column: 19, scope: !1931, atomGroup: 37, atomRank: 1)
!1934 = !DILocation(line: 800, column: 13, scope: !1935)
!1935 = distinct !DILexicalBlock(scope: !1931, file: !49, line: 799, column: 29)
!1936 = !DILocation(line: 801, column: 13, scope: !1935)
!1937 = !DILocation(line: 802, column: 26, scope: !1935, atomGroup: 38, atomRank: 3)
!1938 = !DILocation(line: 802, column: 21, scope: !1935, atomGroup: 38, atomRank: 2)
!1939 = !DILocation(line: 803, column: 26, scope: !1935)
!1940 = !DILocation(line: 803, column: 26, scope: !1935, atomGroup: 39, atomRank: 3)
!1941 = !DILocation(line: 803, column: 21, scope: !1935, atomGroup: 39, atomRank: 2)
!1942 = !DILocation(line: 804, column: 9, scope: !1935)
!1943 = !DILocation(line: 806, column: 40, scope: !1944)
!1944 = distinct !DILexicalBlock(scope: !1931, file: !49, line: 804, column: 16)
!1945 = !DILocation(line: 806, column: 52, scope: !1944)
!1946 = !DILocation(line: 806, column: 47, scope: !1944)
!1947 = !DILocation(line: 806, column: 13, scope: !1944)
!1948 = !DILocation(line: 808, column: 40, scope: !1944)
!1949 = !DILocation(line: 808, column: 52, scope: !1944)
!1950 = !DILocation(line: 808, column: 47, scope: !1944)
!1951 = !DILocation(line: 808, column: 13, scope: !1944)
!1952 = !DILocation(line: 809, column: 13, scope: !1944)
!1953 = !DILocation(line: 0, scope: !1931)
!1954 = !DILocation(line: 811, column: 100, scope: !1797)
!1955 = !DILocation(line: 811, column: 78, scope: !1797)
!1956 = !DILocation(line: 811, column: 35, scope: !1797)
!1957 = !DILocation(line: 811, column: 35, scope: !1797, atomGroup: 42, atomRank: 2)
!1958 = !DILocation(line: 0, scope: !1797)
!1959 = !DILocation(line: 811, column: 181, scope: !1797)
!1960 = !DILocation(line: 811, column: 162, scope: !1797)
!1961 = !DILocation(line: 0, scope: !1794)
!1962 = !DILocation(line: 813, column: 15, scope: !1963)
!1963 = distinct !DILexicalBlock(scope: !1751, file: !49, line: 813, column: 9)
!1964 = !DILocation(line: 813, column: 15, scope: !1963, atomGroup: 44, atomRank: 2)
!1965 = !DILocation(line: 813, column: 15, scope: !1963, atomGroup: 44, atomRank: 1)
!1966 = !DILocation(line: 814, column: 19, scope: !1967)
!1967 = distinct !DILexicalBlock(scope: !1968, file: !49, line: 814, column: 13)
!1968 = distinct !DILexicalBlock(scope: !1963, file: !49, line: 813, column: 25)
!1969 = !DILocation(line: 814, column: 19, scope: !1967, atomGroup: 45, atomRank: 2)
!1970 = !DILocation(line: 814, column: 19, scope: !1967, atomGroup: 45, atomRank: 1)
!1971 = !DILocation(line: 815, column: 13, scope: !1972)
!1972 = distinct !DILexicalBlock(scope: !1967, file: !49, line: 814, column: 29)
!1973 = !DILocation(line: 816, column: 26, scope: !1972)
!1974 = !DILocation(line: 816, column: 21, scope: !1972)
!1975 = !DILocation(line: 816, column: 32, scope: !1972, atomGroup: 46, atomRank: 2)
!1976 = !DILocation(line: 817, column: 9, scope: !1972)
!1977 = !DILocation(line: 818, column: 41, scope: !1978)
!1978 = distinct !DILexicalBlock(scope: !1967, file: !49, line: 817, column: 16)
!1979 = !DILocation(line: 818, column: 36, scope: !1978)
!1980 = !DILocation(line: 818, column: 13, scope: !1978)
!1981 = !DILocation(line: 821, column: 22, scope: !1982)
!1982 = distinct !DILexicalBlock(scope: !1963, file: !49, line: 821, column: 16)
!1983 = !DILocation(line: 821, column: 22, scope: !1982, atomGroup: 48, atomRank: 2)
!1984 = !DILocation(line: 0, scope: !1982)
!1985 = !DILocation(line: 821, column: 22, scope: !1982, atomGroup: 48, atomRank: 1)
!1986 = !DILocation(line: 822, column: 19, scope: !1987, atomGroup: 49, atomRank: 1)
!1987 = distinct !DILexicalBlock(scope: !1988, file: !49, line: 822, column: 13)
!1988 = distinct !DILexicalBlock(scope: !1982, file: !49, line: 821, column: 32)
!1989 = !DILocation(line: 823, column: 13, scope: !1990)
!1990 = distinct !DILexicalBlock(scope: !1987, file: !49, line: 822, column: 29)
!1991 = !DILocation(line: 824, column: 26, scope: !1990)
!1992 = !DILocation(line: 824, column: 21, scope: !1990)
!1993 = !DILocation(line: 824, column: 32, scope: !1990, atomGroup: 50, atomRank: 2)
!1994 = !DILocation(line: 825, column: 9, scope: !1990)
!1995 = !DILocation(line: 826, column: 40, scope: !1996)
!1996 = distinct !DILexicalBlock(scope: !1987, file: !49, line: 825, column: 16)
!1997 = !DILocation(line: 826, column: 13, scope: !1996)
!1998 = !DILocation(line: 827, column: 13, scope: !1996)
!1999 = !DILocation(line: 829, column: 13, scope: !1996)
!2000 = !DILocation(line: 832, column: 19, scope: !2001, atomGroup: 52, atomRank: 1)
!2001 = distinct !DILexicalBlock(scope: !2002, file: !49, line: 832, column: 13)
!2002 = distinct !DILexicalBlock(scope: !1982, file: !49, line: 831, column: 12)
!2003 = !DILocation(line: 833, column: 13, scope: !2004)
!2004 = distinct !DILexicalBlock(scope: !2001, file: !49, line: 832, column: 29)
!2005 = !DILocation(line: 834, column: 26, scope: !2004)
!2006 = !DILocation(line: 834, column: 26, scope: !2004, atomGroup: 53, atomRank: 3)
!2007 = !DILocation(line: 834, column: 21, scope: !2004, atomGroup: 53, atomRank: 2)
!2008 = !DILocation(line: 835, column: 9, scope: !2004)
!2009 = !DILocation(line: 836, column: 40, scope: !2010)
!2010 = distinct !DILexicalBlock(scope: !2001, file: !49, line: 835, column: 16)
!2011 = !DILocation(line: 836, column: 52, scope: !2010)
!2012 = !DILocation(line: 836, column: 47, scope: !2010)
!2013 = !DILocation(line: 836, column: 13, scope: !2010)
!2014 = !DILocation(line: 0, scope: !1963)
!2015 = !DILocation(line: 840, column: 15, scope: !2016)
!2016 = distinct !DILexicalBlock(scope: !1751, file: !49, line: 840, column: 9)
!2017 = !DILocation(line: 840, column: 15, scope: !2016, atomGroup: 55, atomRank: 2)
!2018 = !DILocation(line: 840, column: 15, scope: !2016, atomGroup: 55, atomRank: 1)
!2019 = !DILocation(line: 841, column: 19, scope: !2020)
!2020 = distinct !DILexicalBlock(scope: !2021, file: !49, line: 841, column: 13)
!2021 = distinct !DILexicalBlock(scope: !2016, file: !49, line: 840, column: 25)
!2022 = !DILocation(line: 841, column: 19, scope: !2020, atomGroup: 56, atomRank: 2)
!2023 = !DILocation(line: 841, column: 19, scope: !2020, atomGroup: 56, atomRank: 1)
!2024 = !DILocation(line: 842, column: 13, scope: !2025)
!2025 = distinct !DILexicalBlock(scope: !2020, file: !49, line: 841, column: 29)
!2026 = !DILocation(line: 843, column: 26, scope: !2025)
!2027 = !DILocation(line: 843, column: 21, scope: !2025)
!2028 = !DILocation(line: 843, column: 33, scope: !2025, atomGroup: 57, atomRank: 2)
!2029 = !DILocation(line: 844, column: 9, scope: !2025)
!2030 = !DILocation(line: 845, column: 41, scope: !2031)
!2031 = distinct !DILexicalBlock(scope: !2020, file: !49, line: 844, column: 16)
!2032 = !DILocation(line: 845, column: 36, scope: !2031)
!2033 = !DILocation(line: 845, column: 13, scope: !2031)
!2034 = !DILocation(line: 846, column: 13, scope: !2031)
!2035 = !DILocation(line: 849, column: 22, scope: !2036)
!2036 = distinct !DILexicalBlock(scope: !2016, file: !49, line: 849, column: 16)
!2037 = !DILocation(line: 849, column: 22, scope: !2036, atomGroup: 59, atomRank: 2)
!2038 = !DILocation(line: 0, scope: !2036)
!2039 = !DILocation(line: 849, column: 22, scope: !2036, atomGroup: 59, atomRank: 1)
!2040 = !DILocation(line: 850, column: 19, scope: !2041, atomGroup: 60, atomRank: 1)
!2041 = distinct !DILexicalBlock(scope: !2042, file: !49, line: 850, column: 13)
!2042 = distinct !DILexicalBlock(scope: !2036, file: !49, line: 849, column: 32)
!2043 = !DILocation(line: 851, column: 13, scope: !2044)
!2044 = distinct !DILexicalBlock(scope: !2041, file: !49, line: 850, column: 29)
!2045 = !DILocation(line: 852, column: 26, scope: !2044)
!2046 = !DILocation(line: 852, column: 21, scope: !2044)
!2047 = !DILocation(line: 852, column: 33, scope: !2044, atomGroup: 61, atomRank: 2)
!2048 = !DILocation(line: 853, column: 9, scope: !2044)
!2049 = !DILocation(line: 854, column: 40, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2041, file: !49, line: 853, column: 16)
!2051 = !DILocation(line: 854, column: 13, scope: !2050)
!2052 = !DILocation(line: 855, column: 13, scope: !2050)
!2053 = !DILocation(line: 857, column: 13, scope: !2050)
!2054 = !DILocation(line: 858, column: 13, scope: !2050)
!2055 = !DILocation(line: 861, column: 19, scope: !2056, atomGroup: 63, atomRank: 1)
!2056 = distinct !DILexicalBlock(scope: !2057, file: !49, line: 861, column: 13)
!2057 = distinct !DILexicalBlock(scope: !2036, file: !49, line: 860, column: 12)
!2058 = !DILocation(line: 862, column: 13, scope: !2059)
!2059 = distinct !DILexicalBlock(scope: !2056, file: !49, line: 861, column: 29)
!2060 = !DILocation(line: 863, column: 26, scope: !2059)
!2061 = !DILocation(line: 863, column: 26, scope: !2059, atomGroup: 64, atomRank: 3)
!2062 = !DILocation(line: 863, column: 21, scope: !2059, atomGroup: 64, atomRank: 2)
!2063 = !DILocation(line: 864, column: 9, scope: !2059)
!2064 = !DILocation(line: 865, column: 40, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !2056, file: !49, line: 864, column: 16)
!2066 = !DILocation(line: 865, column: 52, scope: !2065)
!2067 = !DILocation(line: 865, column: 47, scope: !2065)
!2068 = !DILocation(line: 865, column: 13, scope: !2065)
!2069 = !DILocation(line: 867, column: 13, scope: !2065)
!2070 = !DILocation(line: 0, scope: !2016)
!2071 = !DILocation(line: 870, column: 15, scope: !2072)
!2072 = distinct !DILexicalBlock(scope: !1751, file: !49, line: 870, column: 9)
!2073 = !DILocation(line: 870, column: 15, scope: !2072, atomGroup: 66, atomRank: 2)
!2074 = !DILocation(line: 870, column: 15, scope: !2072, atomGroup: 66, atomRank: 1)
!2075 = !DILocation(line: 871, column: 17, scope: !2076, atomGroup: 67, atomRank: 2)
!2076 = distinct !DILexicalBlock(scope: !2072, file: !49, line: 870, column: 25)
!2077 = !DILocation(line: 872, column: 5, scope: !2076)
!2078 = !DILocation(line: 874, column: 41, scope: !1751)
!2079 = !DILocation(line: 874, column: 45, scope: !1751)
!2080 = !DILocation(line: 874, column: 50, scope: !1751)
!2081 = !DILocation(line: 874, column: 34, scope: !1751)
!2082 = !DILocation(line: 874, column: 12, scope: !1751, atomGroup: 69, atomRank: 2)
!2083 = !DILocation(line: 875, column: 22, scope: !1751)
!2084 = !DILocation(line: 875, column: 31, scope: !1751)
!2085 = !DILocation(line: 875, column: 36, scope: !1751, atomGroup: 70, atomRank: 2)
!2086 = !DILocation(line: 877, column: 22, scope: !1751)
!2087 = !DILocation(line: 877, column: 33, scope: !1751)
!2088 = !DILocation(line: 877, column: 38, scope: !1751, atomGroup: 72, atomRank: 2)
!2089 = !DILocation(line: 879, column: 22, scope: !1751)
!2090 = !DILocation(line: 879, column: 32, scope: !1751, atomGroup: 74, atomRank: 2)
!2091 = !DILocation(line: 880, column: 17, scope: !1751)
!2092 = !DILocation(line: 880, column: 25, scope: !1751, atomGroup: 75, atomRank: 3)
!2093 = !DILocation(line: 880, column: 12, scope: !1751, atomGroup: 75, atomRank: 2)
!2094 = !DILocation(line: 881, column: 14, scope: !2095, atomGroup: 76, atomRank: 1)
!2095 = distinct !DILexicalBlock(scope: !1751, file: !49, line: 881, column: 9)
!2096 = !DILocation(line: 884, column: 21, scope: !1751)
!2097 = !DILocation(line: 884, column: 21, scope: !1751, atomGroup: 78, atomRank: 3)
!2098 = !DILocation(line: 884, column: 16, scope: !1751, atomGroup: 78, atomRank: 2)
!2099 = !DILocation(line: 885, column: 15, scope: !2100)
!2100 = distinct !DILexicalBlock(scope: !1751, file: !49, line: 885, column: 9)
!2101 = !DILocation(line: 885, column: 15, scope: !2100, atomGroup: 79, atomRank: 2)
!2102 = !DILocation(line: 885, column: 15, scope: !2100, atomGroup: 79, atomRank: 1)
!2103 = !DILocation(line: 886, column: 9, scope: !2104)
!2104 = distinct !DILexicalBlock(scope: !2100, file: !49, line: 885, column: 25)
!2105 = !DILocation(line: 888, column: 5, scope: !2104)
!2106 = !DILocation(line: 878, column: 17, scope: !1751)
!2107 = !DILocation(line: 878, column: 22, scope: !1751, atomGroup: 73, atomRank: 2)
!2108 = !DILocation(line: 876, column: 17, scope: !1751)
!2109 = !DILocation(line: 876, column: 23, scope: !1751)
!2110 = !DILocation(line: 876, column: 28, scope: !1751, atomGroup: 71, atomRank: 2)
!2111 = !DILocation(line: 889, column: 9, scope: !2112)
!2112 = distinct !DILexicalBlock(scope: !2100, file: !49, line: 888, column: 12)
!2113 = !DILocation(line: 892, column: 1, scope: !1751)
!2114 = !DILocation(line: 892, column: 1, scope: !1751, atomGroup: 80, atomRank: 1)
!2115 = !DISubprogram(name: "BtlOpp_GetTargetRot", scope: !356, file: !356, line: 53, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2116 = !DISubprogram(name: "BtlOpp_GetHeight", scope: !356, file: !356, line: 57, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2117 = !DISubprogram(name: "Vec4_SetZeroW1", scope: !356, file: !356, line: 20, type: !2118, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2118 = !DISubroutineType(types: !2119)
!2119 = !{null, !149}
!2120 = !DISubprogram(name: "BtlOpp_GetNodePos", scope: !356, file: !356, line: 60, type: !2121, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2121 = !DISubroutineType(types: !2122)
!2122 = !{null, !52, !57, !149}
!2123 = !DISubprogram(name: "BtlOpp_GetObj", scope: !356, file: !356, line: 59, type: !729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2124 = !DISubprogram(name: "BtlUtil_MaxF", scope: !356, file: !356, line: 39, type: !1104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2125 = distinct !DISubprogram(name: "ChrCam_EndCut", scope: !49, file: !49, line: 895, type: !921, scopeLine: 895, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2126, keyInstructions: true)
!2126 = !{!2127, !2128}
!2127 = !DILocalVariable(name: "chr", arg: 1, scope: !2125, file: !49, line: 895, type: !52)
!2128 = !DILocalVariable(name: "cut", scope: !2125, file: !49, line: 896, type: !1285)
!2129 = !DILocation(line: 0, scope: !2125)
!2130 = !DILocation(line: 896, column: 44, scope: !2125, atomGroup: 1, atomRank: 3)
!2131 = !DILocation(line: 896, column: 38, scope: !2125, atomGroup: 1, atomRank: 2)
!2132 = !DILocation(line: 898, column: 14, scope: !2133)
!2133 = distinct !DILexicalBlock(scope: !2125, file: !49, line: 898, column: 9)
!2134 = !DILocation(line: 898, column: 20, scope: !2133)
!2135 = !DILocation(line: 898, column: 20, scope: !2133, atomGroup: 2, atomRank: 2)
!2136 = !DILocation(line: 898, column: 20, scope: !2133, atomGroup: 2, atomRank: 1)
!2137 = !DILocation(line: 899, column: 9, scope: !2138)
!2138 = distinct !DILexicalBlock(scope: !2133, file: !49, line: 898, column: 29)
!2139 = !DILocation(line: 901, column: 14, scope: !2140)
!2140 = distinct !DILexicalBlock(scope: !2125, file: !49, line: 901, column: 9)
!2141 = !DILocation(line: 900, column: 5, scope: !2138)
!2142 = !DILocation(line: 901, column: 20, scope: !2140)
!2143 = !DILocation(line: 901, column: 20, scope: !2140, atomGroup: 3, atomRank: 2)
!2144 = !DILocation(line: 901, column: 20, scope: !2140, atomGroup: 3, atomRank: 1)
!2145 = !DILocation(line: 902, column: 9, scope: !2146)
!2146 = distinct !DILexicalBlock(scope: !2140, file: !49, line: 901, column: 29)
!2147 = !DILocation(line: 903, column: 5, scope: !2146)
!2148 = !DILocation(line: 904, column: 10, scope: !2125)
!2149 = !DILocation(line: 904, column: 16, scope: !2125, atomGroup: 4, atomRank: 1)
!2150 = !DILocation(line: 905, column: 16, scope: !2125, atomGroup: 5, atomRank: 1)
!2151 = !DILocation(line: 906, column: 1, scope: !2125, atomGroup: 6, atomRank: 1)

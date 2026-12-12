; ModuleID = '/src/src/battle/eft_z_c.c'
source_filename = "/src/src/battle/eft_z_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.List = type { i32, i32, %union.anon }
%union.anon = type { i32 }

@gEftGndDust = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustImpact_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !72 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !210
    #dbg_assign(i1 poison, !169, !DIExpression(), !210, ptr %3, !DIExpression(), !211)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !212
    #dbg_assign(i1 poison, !170, !DIExpression(), !212, ptr %4, !DIExpression(), !211)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !213
    #dbg_assign(i1 poison, !171, !DIExpression(), !213, ptr %5, !DIExpression(), !211)
    #dbg_value(ptr %0, !94, !DIExpression(), !211)
    #dbg_value(ptr %1, !95, !DIExpression(), !211)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !214
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !215
    #dbg_value(ptr addrspace(271) %7, !96, !DIExpression(), !211)
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !216
    #dbg_value(ptr addrspace(271) %8, !167, !DIExpression(), !211)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !217
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !218
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !219
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !220
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 224) #7, !dbg !221
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 204, !dbg !222
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !223
  tail call void @List_Init(ptr noundef %12) #7, !dbg !224
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 57, !dbg !225
  %14 = load i8, ptr addrspace(271) %13, align 1, !dbg !225
  %15 = sext i8 %14 to i32, !dbg !226
    #dbg_value(i32 %15, !227, !DIExpression(), !233)
  %16 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !235
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24576, !dbg !236
  %18 = getelementptr inbounds %struct.List, ptr addrspace(271) %17, i32 %15, !dbg !237
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 200, !dbg !238
  store ptr addrspace(271) %18, ptr addrspace(271) %19, align 8, !dbg !239
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !240
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !241
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 52, !dbg !242
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !243
  tail call void @EftGndDust_GetLightColors(ptr noundef %21, ptr noundef %23) #7, !dbg !244
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !245
  %25 = load i8, ptr addrspace(271) %24, align 8, !dbg !245
  %26 = sext i8 %25 to i32, !dbg !246
  %27 = tail call float @BtlScene_GetCharScale(i32 noundef %26) #7, !dbg !247
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !248
  %29 = fcmp olt float %27, 0x3FE9999980000000, !dbg !249
  %30 = select i1 %29, float 0x3FE9999980000000, float %27, !dbg !251
  store float %30, ptr addrspace(271) %28, align 16, !dbg !211
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !252
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !253
  tail call void @Vec4_Set(ptr noundef %32, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !254
  store i8 1, ptr addrspace(271) %13, align 1, !dbg !255
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 59, !dbg !256
  store i8 2, ptr addrspace(271) %33, align 1, !dbg !257
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !258
  store float 0x3FB9999980000000, ptr addrspace(271) %34, align 8, !dbg !259
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 60, !dbg !260
  store i16 10, ptr addrspace(271) %35, align 4, !dbg !261
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 62, !dbg !262
  store i16 15, ptr addrspace(271) %36, align 2, !dbg !263
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !264
  store i16 5, ptr addrspace(271) %37, align 16, !dbg !265
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 58, !dbg !266
  store i8 0, ptr addrspace(271) %38, align 2, !dbg !267
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 68, !dbg !268
  store i16 0, ptr addrspace(271) %39, align 4, !dbg !269
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 70, !dbg !270
  store i16 0, ptr addrspace(271) %40, align 2, !dbg !271
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 66, !dbg !272
  store i16 0, ptr addrspace(271) %41, align 2, !dbg !273
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !274
  store float 0.000000e+00, ptr addrspace(271) %42, align 16, !dbg !275
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 84, !dbg !276
  store float 0.000000e+00, ptr addrspace(271) %43, align 4, !dbg !277
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 88, !dbg !278
  store float 1.000000e+00, ptr addrspace(271) %44, align 8, !dbg !279
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 92, !dbg !280
  store float 0.000000e+00, ptr addrspace(271) %45, align 4, !dbg !281
    #dbg_value(float 0x4000C15220000000, !176, !DIExpression(), !211)
  %46 = tail call i32 @Port_Rand() #7, !dbg !282
  %47 = sitofp i32 %46 to float, !dbg !283
  %48 = fdiv float %47, 0x41DFFFFFE0000000, !dbg !284
  %49 = fmul float %48, 0x401921FB40000000, !dbg !285
    #dbg_value(float %49, !175, !DIExpression(), !211)
    #dbg_value(i32 0, !172, !DIExpression(), !211)
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 4
  br label %51, !dbg !286

51:                                               ; preds = %2, %51
  %52 = phi i1 [ true, %2 ], [ false, %51 ]
  %53 = phi float [ 0.000000e+00, %2 ], [ 0x4000C15220000000, %51 ]
    #dbg_value(i32 poison, !172, !DIExpression(), !211)
  %54 = fadd float %49, %53, !dbg !287
  %55 = call float @EftMath_WrapAngle(float noundef %54) #7, !dbg !288
    #dbg_value(float %55, !177, !DIExpression(), !211)
  %56 = call float @Mathf_SinFast(float noundef %55) #7, !dbg !289
    #dbg_value(float %56, !178, !DIExpression(), !211)
    #dbg_value(float 1.000000e+00, !181, !DIExpression(), !290)
  %57 = call float @Mathf_CosFast(float noundef %55) #7, !dbg !291
    #dbg_value(float %57, !185, !DIExpression(), !290)
    #dbg_value(float 0.000000e+00, !186, !DIExpression(), !290)
    #dbg_value(float %56, !187, !DIExpression(), !290)
    #dbg_value(ptr %4, !188, !DIExpression(), !290)
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef %56, float noundef 0.000000e+00, float noundef %57, float noundef 1.000000e+00) #7, !dbg !292
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #7, !dbg !293
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %4, float noundef 2.000000e+00) #7, !dbg !294
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef %1, ptr noundef nonnull %5) #7, !dbg !295
  %58 = call i32 @Port_Rand() #7, !dbg !296
  %59 = sitofp i32 %58 to float, !dbg !297
  %60 = fdiv float %59, 0x41DFFFFFE0000000, !dbg !298
  %61 = fmul float %60, 3.000000e+00, !dbg !299
  %62 = load float, ptr %50, align 4, !dbg !300
  %63 = fsub float %62, %61, !dbg !301
  store float %63, ptr %50, align 4, !dbg !302, !DIAssignID !303
    #dbg_assign(float %63, !169, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !303, ptr %50, !DIExpression(), !211)
  %64 = load i16, ptr addrspace(271) %36, align 2, !dbg !304
  %65 = call i32 @Port_Rand() #7, !dbg !305
  %66 = srem i32 %65, 5, !dbg !306
    #dbg_value(!DIArgList(i32 %66, i16 %64), !173, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !211)
  %67 = load i16, ptr addrspace(271) %37, align 16, !dbg !307
  %68 = call i32 @Port_Rand() #7, !dbg !308
  %69 = srem i32 %68, 5, !dbg !309
    #dbg_value(!DIArgList(i32 %69, i16 %67), !174, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !211)
  %70 = call i32 @Port_Rand() #7, !dbg !310
  %71 = sitofp i32 %70 to float, !dbg !311
  %72 = fdiv float %71, 0x41DFFFFFE0000000, !dbg !312
  %73 = fmul float %72, 0x401921FB40000000, !dbg !313
    #dbg_value(float %73, !179, !DIExpression(), !211)
  %74 = call i32 @Port_Rand() #7, !dbg !314
  %75 = sitofp i32 %74 to float, !dbg !315
  %76 = fdiv float %75, 0x41DFFFFFE0000000, !dbg !316
  %77 = fmul float %76, 0x3F747AE140000000, !dbg !317
  %78 = fadd float %77, 0x3F747AE140000000, !dbg !318
  %79 = load float, ptr addrspace(271) %28, align 16, !dbg !319
  %80 = fmul float %79, %78, !dbg !320
    #dbg_value(float %80, !180, !DIExpression(), !211)
    #dbg_value(float %80, !190, !DIExpression(), !321)
    #dbg_value(float 1.000000e+00, !192, !DIExpression(), !321)
  %81 = call i32 @Port_Rand() #7, !dbg !322
  %82 = srem i32 %81, 10, !dbg !323
    #dbg_value(i32 %82, !193, !DIExpression(DW_OP_plus_uconst, 25, DW_OP_stack_value), !321)
    #dbg_value(float poison, !194, !DIExpression(), !321)
    #dbg_value(float poison, !195, !DIExpression(), !321)
    #dbg_value(float 0x3FD3333320000000, !196, !DIExpression(), !321)
    #dbg_value(float %73, !197, !DIExpression(), !321)
    #dbg_value(float 0x3FE9999980000000, !198, !DIExpression(), !321)
  %83 = load float, ptr addrspace(271) %28, align 16, !dbg !324
  %84 = fmul float %83, 0x3FD3333320000000, !dbg !325
    #dbg_value(float %84, !199, !DIExpression(), !321)
    #dbg_value(float 0x3FA9999980000000, !200, !DIExpression(), !321)
    #dbg_value(float 0x3FA9999980000000, !201, !DIExpression(), !321)
    #dbg_value(float 1.000000e+00, !202, !DIExpression(), !321)
    #dbg_value(float 1.000000e+00, !203, !DIExpression(), !321)
    #dbg_value(ptr addrspace(271) %22, !204, !DIExpression(), !321)
    #dbg_value(ptr addrspace(271) %20, !206, !DIExpression(), !321)
    #dbg_value(ptr %4, !207, !DIExpression(), !321)
    #dbg_value(ptr %3, !208, !DIExpression(), !321)
    #dbg_value(ptr addrspace(271) %7, !209, !DIExpression(), !321)
  %85 = trunc nsw i32 %66 to i16, !dbg !326
  %86 = add i16 %64, %85, !dbg !326
  %87 = trunc nsw i32 %69 to i16, !dbg !327
  %88 = add i16 %67, %87, !dbg !327
  %89 = trunc nsw i32 %82 to i16, !dbg !328
  %90 = add nsw i16 %89, 25, !dbg !328
  %91 = call ptr @EftGndDust_SpawnPieceEx(ptr noundef %9, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %21, ptr noundef %23, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0x3FA9999980000000, float noundef 0x3FA9999980000000, float noundef %84, float noundef 0x3FE9999980000000, float noundef %73, float noundef 0x3FD3333320000000, i16 noundef %86, i16 noundef %88, i16 noundef %90, float noundef 1.000000e+00, float noundef %80, i32 noundef 0) #7, !dbg !329
    #dbg_value(i32 poison, !172, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !211)
  br i1 %52, label %51, label %92, !dbg !330, !llvm.loop !331

92:                                               ; preds = %51
  %p32fix.1 = addrspacecast ptr addrspace(271) %7 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %8 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(112) %p32fix.1, ptr noundef align 16 dereferenceable(112) %p32fix.2, i64 112, i1 false), !dbg !334
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !335
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !335
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !335
  ret void, !dbg !336
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !337 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !342 dso_local void @List_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @EftGndDust_GetFreeList(i32 noundef %0) local_unnamed_addr #3 !dbg !228 {
    #dbg_value(i32 %0, !227, !DIExpression(), !345)
  %2 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !346
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24576, !dbg !347
  %4 = getelementptr inbounds %struct.List, ptr addrspace(271) %3, i32 %0, !dbg !348
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !349
  ret ptr %5, !dbg !350
}

; Function Attrs: noimplicitfloat
declare !dbg !351 dso_local void @EftGndDust_GetLightColors(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !355 dso_local float @BtlScene_GetCharScale(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !358 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !361 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !364 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !367 dso_local float @Mathf_SinFast(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local float @Mathf_CosFast(float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !369 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !375 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local ptr @EftGndDust_SpawnPieceEx(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i16 noundef, i16 noundef, i16 noundef, float noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustImpact_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !383 {
    #dbg_value(ptr %0, !387, !DIExpression(), !389)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !390
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !391
    #dbg_value(ptr addrspace(271) %3, !388, !DIExpression(), !389)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !392
    #dbg_value(ptr %4, !393, !DIExpression(), !399)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 204, !dbg !401
  %6 = tail call ptr @List_GetHead(ptr noundef nonnull %5) #7, !dbg !402
    #dbg_value(ptr addrspace(271) poison, !398, !DIExpression(), !399)
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !399
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !403
  br i1 %8, label %26, label %9, !dbg !404

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 200
  br label %11, !dbg !404

11:                                               ; preds = %11, %9
  %12 = phi ptr addrspace(271) [ %7, %9 ], [ %24, %11 ]
  %13 = phi ptr [ %6, %9 ], [ %19, %11 ]
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 188, !dbg !405
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !407
  %16 = and i32 %15, -3, !dbg !408
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !409
  %17 = load ptr addrspace(271), ptr %10, align 8, !dbg !410
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !411
  %19 = tail call ptr @EftGndDust_MoveNode(ptr noundef nonnull %5, ptr noundef %18, ptr noundef %13) #7, !dbg !412
    #dbg_value(ptr addrspace(271) poison, !398, !DIExpression(), !399)
  %20 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !413
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 25268, !dbg !414
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !415
  %23 = add nsw i32 %22, -1, !dbg !416
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !417
  %24 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !399
    #dbg_value(ptr addrspace(271) %24, !398, !DIExpression(), !399)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !418
  br i1 %25, label %26, label %11, !dbg !419, !llvm.loop !420

26:                                               ; preds = %11, %1
  ret void, !dbg !423
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustImpact_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !424 {
    #dbg_value(ptr %0, !426, !DIExpression(), !427)
  tail call void @BtlTask_SetDead(ptr noundef %0) #7, !dbg !428
  ret void, !dbg !429
}

; Function Attrs: noimplicitfloat
declare !dbg !430 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustImpact_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !431 {
    #dbg_value(ptr %0, !433, !DIExpression(), !435)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !436
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !437
    #dbg_value(ptr addrspace(271) %3, !434, !DIExpression(), !435)
  %4 = tail call i32 @BtlScene_IsTimeStopped() #7, !dbg !438
  %5 = icmp eq i32 %4, 0, !dbg !440
  br i1 %5, label %6, label %17, !dbg !441

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !442
  %8 = load i8, ptr addrspace(271) %7, align 8, !dbg !442
  %9 = sext i8 %8 to i32, !dbg !444
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !445
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !446
  tail call void @BtlCharApi_GetPos(i32 noundef %9, ptr noundef %11) #7, !dbg !447
  %12 = load i8, ptr addrspace(271) %7, align 8, !dbg !448
  %13 = sext i8 %12 to i32, !dbg !449
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !450
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !451
  tail call void @BtlCharApi_GetDir(i32 noundef %13, ptr noundef %15) #7, !dbg !452
  tail call void @Vec3_Scale(ptr noundef %15, ptr noundef %15, float noundef -1.000000e+00) #7, !dbg !453
  tail call void @Vec3_Normalize(ptr noundef %15, ptr noundef %15) #7, !dbg !454
  %16 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !455
  tail call void @EftGndDust_UpdateParts(ptr noundef %16) #8, !dbg !456
  br label %17, !dbg !457

17:                                               ; preds = %6, %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 204, !dbg !458
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !460
  %20 = tail call ptr @List_GetHead(ptr noundef %19) #7, !dbg !461
  %21 = icmp eq ptr %20, null, !dbg !462
  br i1 %21, label %29, label %22, !dbg !463

22:                                               ; preds = %17
  %23 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !464
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 25264, !dbg !466
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 16, !dbg !466
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !464
  %27 = tail call i64 @EftGndDust_GetTex(ptr noundef %26, i32 noundef 0) #7, !dbg !467
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 184, !dbg !468
  store i64 %27, ptr addrspace(271) %28, align 8, !dbg !469
  br label %30, !dbg !470

29:                                               ; preds = %17
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #7, !dbg !471
  br label %30

30:                                               ; preds = %29, %22
  ret void, !dbg !473
}

; Function Attrs: noimplicitfloat
declare !dbg !474 dso_local i32 @BtlScene_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !475 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local void @BtlCharApi_GetDir(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !479 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_UpdateParts(ptr noundef %0) local_unnamed_addr #0 !dbg !480 {
    #dbg_value(ptr %0, !482, !DIExpression(), !484)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !485
  %3 = tail call ptr @List_GetHead(ptr noundef nonnull %2) #7, !dbg !486
    #dbg_value(ptr addrspace(271) poison, !483, !DIExpression(), !484)
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !484
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !487
  br i1 %5, label %132, label %6, !dbg !488

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 144
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 160
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 180
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 176
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 200
  br label %12, !dbg !488

12:                                               ; preds = %6, %128
  %13 = phi ptr addrspace(271) [ %4, %6 ], [ %130, %128 ]
  %14 = phi ptr [ %3, %6 ], [ %129, %128 ]
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 152, !dbg !489
  %16 = load i16, ptr addrspace(271) %15, align 4, !dbg !491
  %17 = add i16 %16, -1, !dbg !492
  store i16 %17, ptr addrspace(271) %15, align 4, !dbg !493
  %18 = icmp slt i16 %17, 1, !dbg !494
  br i1 %18, label %22, label %19, !dbg !496

19:                                               ; preds = %12
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 188
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !497
  br label %26, !dbg !496

22:                                               ; preds = %12
  store i16 0, ptr addrspace(271) %15, align 4, !dbg !499
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 188, !dbg !501
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !502
  %25 = or i32 %24, 4, !dbg !503
  store i32 %25, ptr addrspace(271) %23, align 4, !dbg !504
  br label %26, !dbg !505

26:                                               ; preds = %19, %22
  %27 = phi i32 [ %21, %19 ], [ %25, %22 ], !dbg !497
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 188, !dbg !497
  %29 = and i32 %27, 16, !dbg !506
  %30 = icmp eq i32 %29, 0, !dbg !507
  br i1 %30, label %35, label %31, !dbg !508

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !509
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !511
  tail call void @Vec4_Copy(ptr noundef %33, ptr noundef nonnull %7) #7, !dbg !512
  %34 = load i32, ptr addrspace(271) %28, align 4, !dbg !513
  br label %35, !dbg !515

35:                                               ; preds = %31, %26
  %36 = phi i32 [ %34, %31 ], [ %27, %26 ], !dbg !513
  %37 = and i32 %36, 32, !dbg !516
  %38 = icmp eq i32 %37, 0, !dbg !517
  br i1 %38, label %46, label %39, !dbg !518

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !519
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !521
  tail call void @Vec4_Copy(ptr noundef %41, ptr noundef nonnull %8) #7, !dbg !522
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80, !dbg !523
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !524
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 172, !dbg !525
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !525
  tail call void @Vec3_Scale(ptr noundef %43, ptr noundef %41, float noundef %45) #7, !dbg !526
  br label %46, !dbg !527

46:                                               ; preds = %35, %39
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !528
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !529
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 144, !dbg !530
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !531
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 148, !dbg !532
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !533
  %53 = load i16, ptr addrspace(271) %15, align 4, !dbg !534
  %54 = sitofp i16 %53 to float, !dbg !535
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 154, !dbg !536
  %56 = load i16, ptr addrspace(271) %55, align 2, !dbg !536
  %57 = sitofp i16 %56 to float, !dbg !537
  %58 = fdiv float %54, %57, !dbg !538
  tail call void @EftGndDust_LerpColor(ptr noundef %48, ptr noundef %50, ptr noundef %52, float noundef %58) #8, !dbg !539
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96, !dbg !540
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !541
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 112, !dbg !542
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !543
  tail call void @Vec3_Add(ptr noundef %60, ptr noundef %60, ptr noundef %62) #7, !dbg !544
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 184, !dbg !545
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !545
  tail call void @Vec3_Scale(ptr noundef %62, ptr noundef %62, float noundef %64) #7, !dbg !546
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 168, !dbg !547
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !547
  %67 = fmul float %66, 0x400921FB40000000, !dbg !548
  %68 = fdiv float %67, 1.800000e+02, !dbg !549
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 164, !dbg !550
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !551
  %71 = fadd float %70, %68, !dbg !552
  store float %71, ptr addrspace(271) %69, align 4, !dbg !553
  %72 = tail call float @EftMath_WrapAngle(float noundef %71) #7, !dbg !554
  store float %72, ptr addrspace(271) %69, align 4, !dbg !555
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80, !dbg !556
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !557
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 176, !dbg !558
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !558
  tail call void @Vec3_Scale(ptr noundef %74, ptr noundef %74, float noundef %76) #7, !dbg !559
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128, !dbg !560
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !561
  tail call void @Vec3_Add(ptr noundef %74, ptr noundef %74, ptr noundef %78) #7, !dbg !562
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !563
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !564
  tail call void @Vec3_Add(ptr noundef %80, ptr noundef %80, ptr noundef %74) #7, !dbg !565
  %81 = load i32, ptr %9, align 4, !dbg !566
  %82 = and i32 %81, 8, !dbg !568
  %83 = icmp eq i32 %82, 0, !dbg !569
  br i1 %83, label %93, label %84, !dbg !570

84:                                               ; preds = %46
  %85 = load i32, ptr %10, align 16, !dbg !571
  %86 = and i32 %85, 16, !dbg !574
  %87 = icmp eq i32 %86, 0, !dbg !575
  br i1 %87, label %93, label %88, !dbg !576

88:                                               ; preds = %84
  %89 = load i32, ptr addrspace(271) %28, align 4, !dbg !577
  %90 = and i32 %89, -17, !dbg !579
  store i32 %90, ptr addrspace(271) %28, align 4, !dbg !580
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !581
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !582
  tail call void @Vec3_Add(ptr noundef %80, ptr noundef %80, ptr noundef %92) #7, !dbg !583
  tail call void @Vec4_Set(ptr noundef %92, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !584
  br label %93, !dbg !585

93:                                               ; preds = %84, %88, %46
  %94 = load i32, ptr addrspace(271) %28, align 4, !dbg !586
  %95 = and i32 %94, 4, !dbg !588
  %96 = icmp eq i32 %95, 0, !dbg !589
  br i1 %96, label %113, label %97, !dbg !590

97:                                               ; preds = %93
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 158, !dbg !591
  %99 = load i16, ptr addrspace(271) %98, align 2, !dbg !591
  %100 = icmp sgt i16 %99, 0, !dbg !595
  br i1 %100, label %101, label %111, !dbg !596

101:                                              ; preds = %97
  %102 = add nsw i16 %99, -1, !dbg !597
  store i16 %102, ptr addrspace(271) %98, align 2, !dbg !599
  %103 = uitofp nneg i16 %102 to float, !dbg !600
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 156, !dbg !601
  %105 = load i16, ptr addrspace(271) %104, align 4, !dbg !601
  %106 = sitofp i16 %105 to float, !dbg !602
  %107 = fdiv float %103, %106, !dbg !603
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 180, !dbg !604
  store float %107, ptr addrspace(271) %108, align 4, !dbg !605
  %109 = icmp eq i16 %102, 0, !dbg !606
  br i1 %109, label %110, label %113, !dbg !608

110:                                              ; preds = %101
  store float 0.000000e+00, ptr addrspace(271) %108, align 4, !dbg !609
  br label %111, !dbg !610

111:                                              ; preds = %110, %97
  %112 = or i32 %94, 8, !dbg !611
  store i32 %112, ptr addrspace(271) %28, align 4, !dbg !612
  br label %113, !dbg !613

113:                                              ; preds = %111, %101, %93
  %114 = phi i32 [ %112, %111 ], [ %94, %101 ], [ %94, %93 ], !dbg !614
  %115 = and i32 %114, 8, !dbg !616
  %116 = icmp eq i32 %115, 0, !dbg !617
  br i1 %116, label %126, label %117, !dbg !618

117:                                              ; preds = %113
  %118 = and i32 %114, -3, !dbg !619
  store i32 %118, ptr addrspace(271) %28, align 4, !dbg !621
  %119 = load ptr addrspace(271), ptr %11, align 8, !dbg !622
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !623
  %121 = tail call ptr @EftGndDust_MoveNode(ptr noundef nonnull %2, ptr noundef %120, ptr noundef %14) #7, !dbg !624
    #dbg_value(ptr addrspace(271) poison, !483, !DIExpression(), !484)
  %122 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !625
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 25268, !dbg !626
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !627
  %125 = add nsw i32 %124, -1, !dbg !628
  store i32 %125, ptr addrspace(271) %123, align 4, !dbg !629
  br label %128, !dbg !630

126:                                              ; preds = %113
  %127 = tail call ptr @List_GetNext(ptr noundef %14) #7, !dbg !631
    #dbg_value(ptr addrspace(271) poison, !483, !DIExpression(), !484)
  br label %128

128:                                              ; preds = %126, %117
  %129 = phi ptr [ %121, %117 ], [ %127, %126 ]
    #dbg_value(ptr addrspace(271) poison, !483, !DIExpression(), !484)
  %130 = addrspacecast ptr %129 to ptr addrspace(271), !dbg !484
    #dbg_value(ptr addrspace(271) %130, !483, !DIExpression(), !484)
  %131 = icmp eq ptr addrspace(271) %130, null, !dbg !633
  br i1 %131, label %132, label %12, !dbg !634, !llvm.loop !635

132:                                              ; preds = %128, %1
  ret void, !dbg !638
}

; Function Attrs: noimplicitfloat
declare !dbg !639 dso_local ptr @List_GetHead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !643 dso_local i64 @EftGndDust_GetTex(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustImpact_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !655 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !661
    #dbg_assign(i1 poison, !660, !DIExpression(), !661, ptr %2, !DIExpression(), !662)
    #dbg_value(ptr %0, !657, !DIExpression(), !662)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !663
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !664
    #dbg_value(ptr addrspace(271) %4, !658, !DIExpression(), !662)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !665
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !666
  %7 = tail call ptr @List_GetHead(ptr noundef %6) #7, !dbg !667
    #dbg_value(ptr addrspace(271) poison, !659, !DIExpression(), !662)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !668
  tail call void @Vu0Cur_Push() #7, !dbg !669
  %8 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !670
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 320, !dbg !671
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !672
  tail call void @Vu0Cur_LoadMtx(ptr noundef %10) #7, !dbg !673
  %11 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !662
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !674
  br i1 %12, label %59, label %13, !dbg !675

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 58
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96
  br label %18, !dbg !675

18:                                               ; preds = %13, %18
  %19 = phi ptr addrspace(271) [ %11, %13 ], [ %57, %18 ]
  %20 = phi ptr [ %7, %13 ], [ %56, %18 ]
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 64, !dbg !676
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !678
  %23 = load float, ptr addrspace(271) %14, align 4, !dbg !679
  %24 = fmul float %22, %23, !dbg !680
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 68, !dbg !681
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !681
  %27 = fmul float %23, %26, !dbg !682
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 72, !dbg !683
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !683
  %30 = fmul float %23, %29, !dbg !684
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 76, !dbg !685
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !685
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 180, !dbg !686
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !686
  %35 = fmul float %32, %34, !dbg !687
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %24, float noundef %27, float noundef %30, float noundef %35) #7, !dbg !688
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !689
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !690
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !691
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !692
  %40 = load i8, ptr addrspace(271) %15, align 2, !dbg !693
  %41 = sext i8 %40 to i32, !dbg !694
  %42 = load i64, ptr addrspace(271) %16, align 8, !dbg !695
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 160, !dbg !696
  %44 = load i16, ptr addrspace(271) %43, align 4, !dbg !696
  %45 = sitofp i16 %44 to float, !dbg !697
  %46 = load float, ptr addrspace(271) %17, align 16, !dbg !698
  %47 = fmul float %46, %45, !dbg !699
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !700
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !701
  %50 = fmul float %47, %49, !dbg !702
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 100, !dbg !703
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !703
  %53 = fmul float %47, %52, !dbg !704
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 164, !dbg !705
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !705
  call void @EftGndDust_DrawPiece(ptr noundef %37, ptr noundef nonnull %2, ptr noundef %39, i32 noundef %41, i64 noundef %42, i32 noundef 0, float noundef %50, float noundef %53, float noundef %55) #7, !dbg !706
  %56 = call ptr @List_GetNext(ptr noundef %20) #7, !dbg !707
    #dbg_value(ptr addrspace(271) poison, !659, !DIExpression(), !662)
  %57 = addrspacecast ptr %56 to ptr addrspace(271), !dbg !662
    #dbg_value(ptr addrspace(271) %57, !659, !DIExpression(), !662)
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !708
  br i1 %58, label %59, label %18, !dbg !709, !llvm.loop !710

59:                                               ; preds = %18, %1
  call void @Vu0Cur_Pop() #7, !dbg !713
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !714
  ret void, !dbg !715
}

; Function Attrs: noimplicitfloat
declare !dbg !716 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !719 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !729 dso_local void @EftGndDust_DrawPiece(ptr noundef, ptr noundef, ptr noundef, i32 noundef, i64 noundef, i32 noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !732 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !735 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !736 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftGndDust_LerpColor(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, float noundef %3) local_unnamed_addr #5 !dbg !737 {
    #dbg_value(ptr %0, !741, !DIExpression(), !746)
    #dbg_value(ptr %1, !742, !DIExpression(), !746)
    #dbg_value(ptr %2, !743, !DIExpression(), !746)
    #dbg_value(float %3, !744, !DIExpression(), !746)
  %5 = fsub float 1.000000e+00, %3, !dbg !747
    #dbg_value(float %5, !745, !DIExpression(), !746)
  %6 = load i8, ptr %1, align 1, !dbg !748
  %7 = uitofp i8 %6 to float, !dbg !748
  %8 = fmul float %3, %7, !dbg !749
  %9 = load i8, ptr %2, align 1, !dbg !750
  %10 = uitofp i8 %9 to float, !dbg !750
  %11 = fmul float %5, %10, !dbg !751
  %12 = fadd float %8, %11, !dbg !752
  store float %12, ptr %0, align 4, !dbg !753
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 1, !dbg !754
  %14 = load i8, ptr %13, align 1, !dbg !754
  %15 = uitofp i8 %14 to float, !dbg !754
  %16 = fmul float %3, %15, !dbg !755
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !756
  %18 = load i8, ptr %17, align 1, !dbg !756
  %19 = uitofp i8 %18 to float, !dbg !756
  %20 = fmul float %5, %19, !dbg !757
  %21 = fadd float %16, %20, !dbg !758
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !759
  store float %21, ptr %22, align 4, !dbg !760
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 2, !dbg !761
  %24 = load i8, ptr %23, align 1, !dbg !761
  %25 = uitofp i8 %24 to float, !dbg !761
  %26 = fmul float %3, %25, !dbg !762
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 2, !dbg !763
  %28 = load i8, ptr %27, align 1, !dbg !763
  %29 = uitofp i8 %28 to float, !dbg !763
  %30 = fmul float %5, %29, !dbg !764
  %31 = fadd float %26, %30, !dbg !765
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !766
  store float %31, ptr %32, align 4, !dbg !767
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 3, !dbg !768
  %34 = load i8, ptr %33, align 1, !dbg !768
  %35 = uitofp i8 %34 to float, !dbg !768
  %36 = fmul float %3, %35, !dbg !769
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 3, !dbg !770
  %38 = load i8, ptr %37, align 1, !dbg !770
  %39 = uitofp i8 %38 to float, !dbg !770
  %40 = fmul float %5, %39, !dbg !771
  %41 = fadd float %36, %40, !dbg !772
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !773
  store float %41, ptr %42, align 4, !dbg !774
  ret void, !dbg !775
}

; Function Attrs: noimplicitfloat
declare !dbg !776 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !777 dso_local ptr @EftGndDust_MoveNode(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftGndDust_AllocPart(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !780 {
    #dbg_value(ptr %0, !784, !DIExpression(), !789)
    #dbg_value(ptr %1, !785, !DIExpression(), !789)
  %3 = tail call ptr @List_PopFront(ptr noundef %1) #7, !dbg !790
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !791
    #dbg_value(ptr addrspace(271) %4, !786, !DIExpression(), !789)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !792
  br i1 %5, label %11, label %6, !dbg !794

6:                                                ; preds = %2
  tail call void @List_PushBack(ptr noundef %0, ptr noundef %3) #7, !dbg !795
  %7 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !797
    #dbg_value(ptr addrspace(271) %7, !787, !DIExpression(), !789)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !798
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !799
    #dbg_value(ptr addrspace(271) %9, !788, !DIExpression(), !789)
  %10 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 192) #7, !dbg !800
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !801
  store ptr addrspace(271) %9, ptr addrspace(271) %8, align 4, !dbg !802
  br label %11, !dbg !803

11:                                               ; preds = %2, %6
  ret ptr %3, !dbg !804
}

; Function Attrs: noimplicitfloat
declare !dbg !805 dso_local ptr @List_PopFront(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !806 dso_local void @List_PushBack(ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!64, !65, !66, !67, !68, !69, !70}
!llvm.ident = !{!71}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_z_c.c", directory: "/src")
!2 = !{!3, !13, !15}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !5, line: 13, baseType: !6)
!5 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !5, line: 8, size: 128, elements: !7)
!7 = !{!8, !10, !11, !12}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !6, file: !5, line: 9, baseType: !9, size: 32)
!9 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!10 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !6, file: !5, line: 10, baseType: !9, size: 32, offset: 32)
!11 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !6, file: !5, line: 11, baseType: !9, size: 32, offset: 64)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !6, file: !5, line: 12, baseType: !9, size: 32, offset: 96)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !14, line: 21, baseType: !9)
!14 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustPart", file: !17, line: 211, baseType: !18)
!17 = !DIFile(filename: "include/battle/eft_z.h", directory: "/src")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustPart", file: !17, line: 185, size: 1536, elements: !19)
!19 = !{!20, !28, !34, !35, !36, !37, !38, !39, !40, !41, !42, !46, !47, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !18, file: !17, line: 186, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !22, line: 10, baseType: !23)
!22 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !22, line: 7, size: 64, elements: !24)
!24 = !{!25, !27}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !23, file: !22, line: 8, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !23, file: !22, line: 9, baseType: !26, size: 32, offset: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !18, file: !17, line: 187, baseType: !29, size: 64, offset: 64)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 64, elements: !32)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !14, line: 14, baseType: !31)
!31 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!32 = !{!33}
!33 = !DISubrange(count: 8)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !18, file: !17, line: 188, baseType: !4, size: 128, offset: 128)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !18, file: !17, line: 189, baseType: !4, size: 128, offset: 256)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !18, file: !17, line: 190, baseType: !4, size: 128, offset: 384)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !18, file: !17, line: 191, baseType: !4, size: 128, offset: 512)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !18, file: !17, line: 192, baseType: !4, size: 128, offset: 640)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !18, file: !17, line: 193, baseType: !4, size: 128, offset: 768)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !18, file: !17, line: 194, baseType: !4, size: 128, offset: 896)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !18, file: !17, line: 195, baseType: !4, size: 128, offset: 1024)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !18, file: !17, line: 196, baseType: !43, size: 32, offset: 1152)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 32, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 4)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !18, file: !17, line: 197, baseType: !43, size: 32, offset: 1184)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !18, file: !17, line: 198, baseType: !48, size: 16, offset: 1216)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !14, line: 15, baseType: !49)
!49 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMax", scope: !18, file: !17, line: 199, baseType: !48, size: 16, offset: 1232)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "fadeLen", scope: !18, file: !17, line: 200, baseType: !48, size: 16, offset: 1248)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !18, file: !17, line: 201, baseType: !48, size: 16, offset: 1264)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !18, file: !17, line: 202, baseType: !48, size: 16, offset: 1280)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unkA2", scope: !18, file: !17, line: 203, baseType: !48, size: 16, offset: 1296)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !18, file: !17, line: 204, baseType: !13, size: 32, offset: 1312)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !18, file: !17, line: 205, baseType: !13, size: 32, offset: 1344)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !18, file: !17, line: 206, baseType: !13, size: 32, offset: 1376)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !18, file: !17, line: 207, baseType: !13, size: 32, offset: 1408)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !18, file: !17, line: 208, baseType: !13, size: 32, offset: 1440)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "growDamp", scope: !18, file: !17, line: 209, baseType: !13, size: 32, offset: 1472)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !18, file: !17, line: 210, baseType: !62, size: 32, offset: 1504)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !14, line: 17, baseType: !63)
!63 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!64 = !{i32 7, !"Dwarf Version", i32 4}
!65 = !{i32 2, !"Debug Info Version", i32 3}
!66 = !{i32 1, !"wchar_size", i32 2}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"uwtable", i32 2}
!69 = !{i32 1, !"MaxTLSAlign", i32 65536}
!70 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!71 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!72 = distinct !DISubprogram(name: "EftGndDustImpact_Init", scope: !73, file: !73, line: 25, type: !74, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !93, keyInstructions: true)
!73 = !DIFile(filename: "src/battle/eft_z_c.c", directory: "/src")
!74 = !DISubroutineType(types: !75)
!75 = !{null, !76, !92}
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 64)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZTask", file: !17, line: 41, baseType: !78)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZTask", file: !17, line: 36, size: 480, elements: !79)
!79 = !{!80, !84, !87, !91}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !78, file: !17, line: 37, baseType: !81, size: 320)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 320, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 40)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !78, file: !17, line: 38, baseType: !85, size: 32, offset: 320)
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !86, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !78, file: !17, line: 39, baseType: !88, size: 96, offset: 352)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 96, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 12)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !78, file: !17, line: 40, baseType: !86, size: 32, offset: 448)
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!93 = !{!94, !95, !96, !167, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !185, !186, !187, !188, !190, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !206, !207, !208, !209}
!94 = !DILocalVariable(name: "task", arg: 1, scope: !72, file: !73, line: 25, type: !76)
!95 = !DILocalVariable(name: "param", arg: 2, scope: !72, file: !73, line: 25, type: !92)
!96 = !DILocalVariable(name: "w", scope: !72, file: !73, line: 26, type: !97)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustEmit", file: !17, line: 232, baseType: !99)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustEmit", file: !17, line: 218, size: 1792, elements: !100)
!100 = !{!101, !141, !142, !143, !144, !145, !146, !147, !148, !151, !152, !165, !166}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !99, file: !17, line: 219, baseType: !102, size: 896)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustArg", file: !17, line: 176, baseType: !103)
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustArg", file: !17, line: 153, size: 896, elements: !104)
!104 = !{!105, !118, !119, !120, !121, !122, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !103, file: !17, line: 154, baseType: !106, size: 128, align: 128)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZVec", file: !17, line: 33, baseType: !107)
!107 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftZVec", file: !17, line: 25, size: 128, align: 128, elements: !108)
!108 = !{!109, !111}
!109 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !107, file: !17, line: 26, baseType: !110, size: 128)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 128, elements: !44)
!111 = !DIDerivedType(tag: DW_TAG_member, scope: !107, file: !17, line: 27, baseType: !112, size: 128)
!112 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !107, file: !17, line: 27, size: 128, elements: !113)
!113 = !{!114, !115, !116, !117}
!114 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !112, file: !17, line: 28, baseType: !13, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !112, file: !17, line: 29, baseType: !13, size: 32, offset: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !112, file: !17, line: 30, baseType: !13, size: 32, offset: 64)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !112, file: !17, line: 31, baseType: !13, size: 32, offset: 96)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !103, file: !17, line: 155, baseType: !106, size: 128, align: 128, offset: 128)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !103, file: !17, line: 156, baseType: !106, size: 128, align: 128, offset: 256)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !103, file: !17, line: 157, baseType: !43, size: 32, offset: 384)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !103, file: !17, line: 158, baseType: !43, size: 32, offset: 416)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !103, file: !17, line: 159, baseType: !123, size: 8, offset: 448)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !14, line: 13, baseType: !124)
!124 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !103, file: !17, line: 160, baseType: !123, size: 8, offset: 456)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !103, file: !17, line: 161, baseType: !123, size: 8, offset: 464)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !103, file: !17, line: 162, baseType: !123, size: 8, offset: 472)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !103, file: !17, line: 163, baseType: !48, size: 16, offset: 480)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !103, file: !17, line: 164, baseType: !48, size: 16, offset: 496)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !103, file: !17, line: 165, baseType: !48, size: 16, offset: 512)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !103, file: !17, line: 166, baseType: !48, size: 16, offset: 528)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "rMin", scope: !103, file: !17, line: 167, baseType: !48, size: 16, offset: 544)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "rMax", scope: !103, file: !17, line: 168, baseType: !48, size: 16, offset: 560)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !103, file: !17, line: 169, baseType: !13, size: 32, offset: 576)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "bright", scope: !103, file: !17, line: 170, baseType: !13, size: 32, offset: 608)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !103, file: !17, line: 171, baseType: !13, size: 32, offset: 640)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !103, file: !17, line: 172, baseType: !13, size: 32, offset: 672)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !103, file: !17, line: 173, baseType: !13, size: 32, offset: 704)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !103, file: !17, line: 174, baseType: !13, size: 32, offset: 736)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !103, file: !17, line: 175, baseType: !13, size: 32, offset: 768)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "tick", scope: !99, file: !17, line: 220, baseType: !62, size: 32, offset: 896)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk74", scope: !99, file: !17, line: 221, baseType: !88, size: 96, offset: 928)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !99, file: !17, line: 222, baseType: !4, size: 128, offset: 1024)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !99, file: !17, line: 223, baseType: !4, size: 128, offset: 1152)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !99, file: !17, line: 224, baseType: !4, size: 128, offset: 1280)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "partFlags", scope: !99, file: !17, line: 225, baseType: !62, size: 32, offset: 1408)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !99, file: !17, line: 226, baseType: !62, size: 32, offset: 1440)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !99, file: !17, line: 227, baseType: !149, size: 64, offset: 1472)
!149 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !14, line: 20, baseType: !150)
!150 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "texFar", scope: !99, file: !17, line: 228, baseType: !149, size: 64, offset: 1536)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !99, file: !17, line: 229, baseType: !153, size: 32, offset: 1600)
!153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !154, size: 32)
!154 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !22, line: 20, baseType: !155)
!155 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !22, line: 16, size: 96, elements: !156)
!156 = !{!157, !159, !160}
!157 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !155, file: !22, line: 17, baseType: !158, size: 32)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !155, file: !22, line: 18, baseType: !158, size: 32, offset: 32)
!160 = !DIDerivedType(tag: DW_TAG_member, scope: !155, file: !22, line: 19, baseType: !161, size: 32, offset: 64)
!161 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !155, file: !22, line: 19, size: 32, elements: !162)
!162 = !{!163, !164}
!163 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !161, file: !22, line: 19, baseType: !62, size: 32)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !161, file: !22, line: 19, baseType: !158, size: 32)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !99, file: !17, line: 230, baseType: !154, size: 96, offset: 1632)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !99, file: !17, line: 231, baseType: !29, size: 64, offset: 1728)
!167 = !DILocalVariable(name: "arg", scope: !72, file: !73, line: 27, type: !168)
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 32)
!169 = !DILocalVariable(name: "pos", scope: !72, file: !73, line: 28, type: !4)
!170 = !DILocalVariable(name: "dir", scope: !72, file: !73, line: 29, type: !4)
!171 = !DILocalVariable(name: "off", scope: !72, file: !73, line: 30, type: !4)
!172 = !DILocalVariable(name: "i", scope: !72, file: !73, line: 31, type: !62)
!173 = !DILocalVariable(name: "life", scope: !72, file: !73, line: 32, type: !62)
!174 = !DILocalVariable(name: "fade", scope: !72, file: !73, line: 33, type: !62)
!175 = !DILocalVariable(name: "start", scope: !72, file: !73, line: 34, type: !13)
!176 = !DILocalVariable(name: "step", scope: !72, file: !73, line: 35, type: !13)
!177 = !DILocalVariable(name: "ang", scope: !72, file: !73, line: 36, type: !13)
!178 = !DILocalVariable(name: "s", scope: !72, file: !73, line: 37, type: !13)
!179 = !DILocalVariable(name: "spin", scope: !72, file: !73, line: 38, type: !13)
!180 = !DILocalVariable(name: "grow", scope: !72, file: !73, line: 39, type: !13)
!181 = !DILocalVariable(name: "__r2l1", scope: !182, file: !73, line: 69, type: !9)
!182 = distinct !DILexicalBlock(scope: !183, file: !73, line: 69, column: 10)
!183 = distinct !DILexicalBlock(scope: !184, file: !73, line: 66, column: 29)
!184 = distinct !DILexicalBlock(scope: !72, file: !73, line: 66, column: 5)
!185 = !DILocalVariable(name: "__r2l2", scope: !182, file: !73, line: 69, type: !13)
!186 = !DILocalVariable(name: "__r2l3", scope: !182, file: !73, line: 69, type: !9)
!187 = !DILocalVariable(name: "__r2l4", scope: !182, file: !73, line: 69, type: !13)
!188 = !DILocalVariable(name: "__r2l5", scope: !182, file: !73, line: 69, type: !189)
!189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!190 = !DILocalVariable(name: "__r2l6", scope: !191, file: !73, line: 78, type: !13)
!191 = distinct !DILexicalBlock(scope: !183, file: !73, line: 78, column: 10)
!192 = !DILocalVariable(name: "__r2l7", scope: !191, file: !73, line: 78, type: !9)
!193 = !DILocalVariable(name: "__r2l8", scope: !191, file: !73, line: 78, type: !63)
!194 = !DILocalVariable(name: "__r2l9", scope: !191, file: !73, line: 78, type: !13)
!195 = !DILocalVariable(name: "__r2l10", scope: !191, file: !73, line: 78, type: !13)
!196 = !DILocalVariable(name: "__r2l11", scope: !191, file: !73, line: 78, type: !9)
!197 = !DILocalVariable(name: "__r2l12", scope: !191, file: !73, line: 78, type: !13)
!198 = !DILocalVariable(name: "__r2l13", scope: !191, file: !73, line: 78, type: !9)
!199 = !DILocalVariable(name: "__r2l14", scope: !191, file: !73, line: 78, type: !9)
!200 = !DILocalVariable(name: "__r2l15", scope: !191, file: !73, line: 78, type: !9)
!201 = !DILocalVariable(name: "__r2l16", scope: !191, file: !73, line: 78, type: !9)
!202 = !DILocalVariable(name: "__r2l17", scope: !191, file: !73, line: 78, type: !9)
!203 = !DILocalVariable(name: "__r2l18", scope: !191, file: !73, line: 78, type: !9)
!204 = !DILocalVariable(name: "__r2l19", scope: !191, file: !73, line: 78, type: !205)
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 32)
!206 = !DILocalVariable(name: "__r2l20", scope: !191, file: !73, line: 78, type: !205)
!207 = !DILocalVariable(name: "__r2l21", scope: !191, file: !73, line: 78, type: !189)
!208 = !DILocalVariable(name: "__r2l22", scope: !191, file: !73, line: 78, type: !189)
!209 = !DILocalVariable(name: "__r2l23", scope: !191, file: !73, line: 78, type: !97)
!210 = distinct !DIAssignID()
!211 = !DILocation(line: 0, scope: !72)
!212 = distinct !DIAssignID()
!213 = distinct !DIAssignID()
!214 = !DILocation(line: 26, column: 47, scope: !72)
!215 = !DILocation(line: 26, column: 47, scope: !72, atomGroup: 1, atomRank: 2)
!216 = !DILocation(line: 27, column: 42, scope: !72, atomGroup: 2, atomRank: 2)
!217 = !DILocation(line: 28, column: 5, scope: !72)
!218 = !DILocation(line: 29, column: 5, scope: !72)
!219 = !DILocation(line: 30, column: 5, scope: !72)
!220 = !DILocation(line: 41, column: 12, scope: !72)
!221 = !DILocation(line: 41, column: 5, scope: !72)
!222 = !DILocation(line: 42, column: 19, scope: !72)
!223 = !DILocation(line: 42, column: 15, scope: !72)
!224 = !DILocation(line: 42, column: 5, scope: !72)
!225 = !DILocation(line: 43, column: 43, scope: !72)
!226 = !DILocation(line: 43, column: 38, scope: !72)
!227 = !DILocalVariable(name: "pool", arg: 1, scope: !228, file: !73, line: 198, type: !62)
!228 = distinct !DISubprogram(name: "EftGndDust_GetFreeList", scope: !73, file: !73, line: 198, type: !229, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !232, keyInstructions: true)
!229 = !DISubroutineType(types: !230)
!230 = !{!231, !62}
!231 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !154, size: 64)
!232 = !{!227}
!233 = !DILocation(line: 0, scope: !228, inlinedAt: !234)
!234 = distinct !DILocation(line: 43, column: 15, scope: !72)
!235 = !DILocation(line: 199, column: 13, scope: !228, inlinedAt: !234)
!236 = !DILocation(line: 199, column: 26, scope: !228, inlinedAt: !234)
!237 = !DILocation(line: 199, column: 13, scope: !228, inlinedAt: !234, atomGroup: 1, atomRank: 3)
!238 = !DILocation(line: 43, column: 8, scope: !72)
!239 = !DILocation(line: 43, column: 13, scope: !72, atomGroup: 3, atomRank: 1)
!240 = !DILocation(line: 44, column: 36, scope: !72)
!241 = !DILocation(line: 44, column: 31, scope: !72)
!242 = !DILocation(line: 44, column: 47, scope: !72)
!243 = !DILocation(line: 44, column: 42, scope: !72)
!244 = !DILocation(line: 44, column: 5, scope: !72)
!245 = !DILocation(line: 45, column: 45, scope: !72)
!246 = !DILocation(line: 45, column: 40, scope: !72)
!247 = !DILocation(line: 45, column: 18, scope: !72, atomGroup: 4, atomRank: 2)
!248 = !DILocation(line: 45, column: 10, scope: !72)
!249 = !DILocation(line: 46, column: 20, scope: !250, atomGroup: 5, atomRank: 2)
!250 = distinct !DILexicalBlock(scope: !72, file: !73, line: 46, column: 9)
!251 = !DILocation(line: 46, column: 20, scope: !250, atomGroup: 5, atomRank: 1)
!252 = !DILocation(line: 49, column: 46, scope: !72)
!253 = !DILocation(line: 49, column: 14, scope: !72)
!254 = !DILocation(line: 49, column: 5, scope: !72)
!255 = !DILocation(line: 50, column: 15, scope: !72, atomGroup: 7, atomRank: 1)
!256 = !DILocation(line: 51, column: 10, scope: !72)
!257 = !DILocation(line: 51, column: 14, scope: !72, atomGroup: 8, atomRank: 1)
!258 = !DILocation(line: 52, column: 10, scope: !72)
!259 = !DILocation(line: 52, column: 15, scope: !72, atomGroup: 9, atomRank: 1)
!260 = !DILocation(line: 53, column: 10, scope: !72)
!261 = !DILocation(line: 53, column: 15, scope: !72, atomGroup: 10, atomRank: 1)
!262 = !DILocation(line: 54, column: 10, scope: !72)
!263 = !DILocation(line: 54, column: 15, scope: !72, atomGroup: 11, atomRank: 1)
!264 = !DILocation(line: 55, column: 10, scope: !72)
!265 = !DILocation(line: 55, column: 15, scope: !72, atomGroup: 12, atomRank: 1)
!266 = !DILocation(line: 56, column: 10, scope: !72)
!267 = !DILocation(line: 56, column: 16, scope: !72, atomGroup: 13, atomRank: 1)
!268 = !DILocation(line: 57, column: 10, scope: !72)
!269 = !DILocation(line: 57, column: 15, scope: !72, atomGroup: 14, atomRank: 1)
!270 = !DILocation(line: 58, column: 10, scope: !72)
!271 = !DILocation(line: 58, column: 15, scope: !72, atomGroup: 15, atomRank: 1)
!272 = !DILocation(line: 59, column: 10, scope: !72)
!273 = !DILocation(line: 59, column: 15, scope: !72, atomGroup: 16, atomRank: 1)
!274 = !DILocation(line: 60, column: 10, scope: !72)
!275 = !DILocation(line: 60, column: 16, scope: !72, atomGroup: 17, atomRank: 1)
!276 = !DILocation(line: 61, column: 10, scope: !72)
!277 = !DILocation(line: 61, column: 16, scope: !72, atomGroup: 18, atomRank: 1)
!278 = !DILocation(line: 62, column: 10, scope: !72)
!279 = !DILocation(line: 62, column: 15, scope: !72, atomGroup: 19, atomRank: 1)
!280 = !DILocation(line: 63, column: 10, scope: !72)
!281 = !DILocation(line: 63, column: 16, scope: !72, atomGroup: 20, atomRank: 1)
!282 = !DILocation(line: 65, column: 19, scope: !72)
!283 = !DILocation(line: 65, column: 14, scope: !72)
!284 = !DILocation(line: 65, column: 31, scope: !72)
!285 = !DILocation(line: 65, column: 46, scope: !72, atomGroup: 22, atomRank: 2)
!286 = !DILocation(line: 66, column: 5, scope: !72, atomGroup: 61, atomRank: 1)
!287 = !DILocation(line: 67, column: 39, scope: !183)
!288 = !DILocation(line: 67, column: 15, scope: !183, atomGroup: 26, atomRank: 2)
!289 = !DILocation(line: 68, column: 13, scope: !183, atomGroup: 27, atomRank: 2)
!290 = !DILocation(line: 0, scope: !182)
!291 = !DILocation(line: 69, column: 72, scope: !182, atomGroup: 29, atomRank: 2)
!292 = !DILocation(line: 69, column: 179, scope: !182)
!293 = !DILocation(line: 70, column: 9, scope: !183)
!294 = !DILocation(line: 71, column: 9, scope: !183)
!295 = !DILocation(line: 72, column: 9, scope: !183)
!296 = !DILocation(line: 73, column: 24, scope: !183)
!297 = !DILocation(line: 73, column: 19, scope: !183)
!298 = !DILocation(line: 73, column: 36, scope: !183)
!299 = !DILocation(line: 73, column: 51, scope: !183)
!300 = !DILocation(line: 73, column: 15, scope: !183)
!301 = !DILocation(line: 73, column: 15, scope: !183, atomGroup: 33, atomRank: 2)
!302 = !DILocation(line: 73, column: 15, scope: !183, atomGroup: 33, atomRank: 1)
!303 = distinct !DIAssignID()
!304 = !DILocation(line: 74, column: 21, scope: !183)
!305 = !DILocation(line: 74, column: 28, scope: !183)
!306 = !DILocation(line: 74, column: 40, scope: !183)
!307 = !DILocation(line: 75, column: 21, scope: !183)
!308 = !DILocation(line: 75, column: 28, scope: !183)
!309 = !DILocation(line: 75, column: 40, scope: !183)
!310 = !DILocation(line: 76, column: 22, scope: !183)
!311 = !DILocation(line: 76, column: 17, scope: !183)
!312 = !DILocation(line: 76, column: 34, scope: !183)
!313 = !DILocation(line: 76, column: 49, scope: !183, atomGroup: 36, atomRank: 2)
!314 = !DILocation(line: 77, column: 23, scope: !183)
!315 = !DILocation(line: 77, column: 18, scope: !183)
!316 = !DILocation(line: 77, column: 35, scope: !183)
!317 = !DILocation(line: 77, column: 50, scope: !183)
!318 = !DILocation(line: 77, column: 66, scope: !183)
!319 = !DILocation(line: 77, column: 90, scope: !183)
!320 = !DILocation(line: 77, column: 83, scope: !183, atomGroup: 37, atomRank: 2)
!321 = !DILocation(line: 0, scope: !191)
!322 = !DILocation(line: 78, column: 101, scope: !191)
!323 = !DILocation(line: 78, column: 113, scope: !191)
!324 = !DILocation(line: 78, column: 330, scope: !191)
!325 = !DILocation(line: 78, column: 336, scope: !191, atomGroup: 46, atomRank: 2)
!326 = !DILocation(line: 78, column: 807, scope: !191)
!327 = !DILocation(line: 78, column: 816, scope: !191)
!328 = !DILocation(line: 78, column: 824, scope: !191)
!329 = !DILocation(line: 78, column: 667, scope: !191)
!330 = !DILocation(line: 66, column: 5, scope: !72, atomGroup: 25, atomRank: 1)
!331 = distinct !{!331, !332, !333}
!332 = !DILocation(line: 66, column: 5, scope: !72)
!333 = !DILocation(line: 79, column: 5, scope: !72)
!334 = !DILocation(line: 80, column: 14, scope: !72, atomGroup: 58, atomRank: 1)
!335 = !DILocation(line: 81, column: 1, scope: !72)
!336 = !DILocation(line: 81, column: 1, scope: !72, atomGroup: 59, atomRank: 1)
!337 = !DISubprogram(name: "memset", scope: !17, file: !17, line: 348, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!338 = !DISubroutineType(types: !339)
!339 = !{!92, !92, !62, !340}
!340 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !14, line: 18, baseType: !341)
!341 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!342 = !DISubprogram(name: "List_Init", scope: !22, file: !22, line: 37, type: !343, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!343 = !DISubroutineType(types: !344)
!344 = !{null, !231}
!345 = !DILocation(line: 0, scope: !228)
!346 = !DILocation(line: 199, column: 13, scope: !228)
!347 = !DILocation(line: 199, column: 26, scope: !228)
!348 = !DILocation(line: 199, column: 13, scope: !228, atomGroup: 1, atomRank: 3)
!349 = !DILocation(line: 199, column: 12, scope: !228, atomGroup: 1, atomRank: 2)
!350 = !DILocation(line: 199, column: 5, scope: !228, atomGroup: 1, atomRank: 1)
!351 = !DISubprogram(name: "EftGndDust_GetLightColors", scope: !17, file: !17, line: 406, type: !352, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!352 = !DISubroutineType(types: !353)
!353 = !{null, !354, !354}
!354 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!355 = !DISubprogram(name: "BtlScene_GetCharScale", scope: !17, file: !17, line: 389, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!356 = !DISubroutineType(types: !357)
!357 = !{!13, !62}
!358 = !DISubprogram(name: "Vec4_Set", scope: !17, file: !17, line: 352, type: !359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!359 = !DISubroutineType(types: !360)
!360 = !{null, !189, !13, !13, !13, !13}
!361 = !DISubprogram(name: "Port_Rand", scope: !17, file: !17, line: 347, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!362 = !DISubroutineType(types: !363)
!363 = !{!62}
!364 = !DISubprogram(name: "EftMath_WrapAngle", scope: !17, file: !17, line: 367, type: !365, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!365 = !DISubroutineType(types: !366)
!366 = !{!13, !13}
!367 = !DISubprogram(name: "Mathf_SinFast", scope: !17, file: !17, line: 350, type: !365, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!368 = !DISubprogram(name: "Mathf_CosFast", scope: !17, file: !17, line: 351, type: !365, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = !DISubprogram(name: "Vec3_Normalize", scope: !17, file: !17, line: 361, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !189, !189}
!372 = !DISubprogram(name: "Vec4_Scale", scope: !17, file: !17, line: 358, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubroutineType(types: !374)
!374 = !{null, !189, !189, !13}
!375 = !DISubprogram(name: "Vec4_Add", scope: !17, file: !17, line: 355, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!376 = !DISubroutineType(types: !377)
!377 = !{null, !189, !189, !189}
!378 = !DISubprogram(name: "EftGndDust_SpawnPieceX", linkageName: "EftGndDust_SpawnPieceEx", scope: !73, file: !73, line: 14, type: !379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubroutineType(types: !380)
!380 = !{!381, !382, !189, !189, !354, !354, !13, !13, !13, !13, !13, !13, !13, !13, !48, !48, !48, !13, !13, !62}
!381 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!382 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 64)
!383 = distinct !DISubprogram(name: "EftGndDustImpact_Term", scope: !73, file: !73, line: 84, type: !384, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !386, keyInstructions: true)
!384 = !DISubroutineType(types: !385)
!385 = !{null, !76}
!386 = !{!387, !388}
!387 = !DILocalVariable(name: "task", arg: 1, scope: !383, file: !73, line: 84, type: !76)
!388 = !DILocalVariable(name: "w", scope: !383, file: !73, line: 85, type: !97)
!389 = !DILocation(line: 0, scope: !383)
!390 = !DILocation(line: 85, column: 47, scope: !383)
!391 = !DILocation(line: 85, column: 47, scope: !383, atomGroup: 1, atomRank: 2)
!392 = !DILocation(line: 87, column: 26, scope: !383)
!393 = !DILocalVariable(name: "w", arg: 1, scope: !394, file: !17, line: 422, type: !382)
!394 = distinct !DISubprogram(name: "EftGndDust_FreeParts", scope: !17, file: !17, line: 422, type: !395, scopeLine: 422, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !397, keyInstructions: true)
!395 = !DISubroutineType(types: !396)
!396 = !{null, !382}
!397 = !{!393, !398}
!398 = !DILocalVariable(name: "p", scope: !394, file: !17, line: 423, type: !15)
!399 = !DILocation(line: 0, scope: !394, inlinedAt: !400)
!400 = distinct !DILocation(line: 87, column: 5, scope: !383)
!401 = !DILocation(line: 423, column: 92, scope: !394, inlinedAt: !400)
!402 = !DILocation(line: 423, column: 75, scope: !394, inlinedAt: !400, atomGroup: 1, atomRank: 3)
!403 = !DILocation(line: 425, column: 14, scope: !394, inlinedAt: !400, atomGroup: 62, atomRank: 1)
!404 = !DILocation(line: 425, column: 5, scope: !394, inlinedAt: !400, atomGroup: 63, atomRank: 1)
!405 = !DILocation(line: 426, column: 12, scope: !406, inlinedAt: !400)
!406 = distinct !DILexicalBlock(scope: !394, file: !17, line: 425, column: 20)
!407 = !DILocation(line: 426, column: 18, scope: !406, inlinedAt: !400)
!408 = !DILocation(line: 426, column: 18, scope: !406, inlinedAt: !400, atomGroup: 4, atomRank: 2)
!409 = !DILocation(line: 426, column: 18, scope: !406, inlinedAt: !400, atomGroup: 4, atomRank: 1)
!410 = !DILocation(line: 427, column: 47, scope: !406, inlinedAt: !400)
!411 = !DILocation(line: 427, column: 44, scope: !406, inlinedAt: !400)
!412 = !DILocation(line: 427, column: 13, scope: !406, inlinedAt: !400, atomGroup: 5, atomRank: 3)
!413 = !DILocation(line: 428, column: 9, scope: !406, inlinedAt: !400)
!414 = !DILocation(line: 428, column: 22, scope: !406, inlinedAt: !400)
!415 = !DILocation(line: 428, column: 27, scope: !406, inlinedAt: !400)
!416 = !DILocation(line: 428, column: 27, scope: !406, inlinedAt: !400, atomGroup: 6, atomRank: 2)
!417 = !DILocation(line: 428, column: 27, scope: !406, inlinedAt: !400, atomGroup: 6, atomRank: 1)
!418 = !DILocation(line: 425, column: 14, scope: !394, inlinedAt: !400, atomGroup: 2, atomRank: 1)
!419 = !DILocation(line: 425, column: 5, scope: !394, inlinedAt: !400, atomGroup: 3, atomRank: 1)
!420 = distinct !{!420, !421, !422}
!421 = !DILocation(line: 425, column: 5, scope: !394, inlinedAt: !400)
!422 = !DILocation(line: 429, column: 5, scope: !394, inlinedAt: !400)
!423 = !DILocation(line: 88, column: 1, scope: !383, atomGroup: 2, atomRank: 1)
!424 = distinct !DISubprogram(name: "EftGndDustImpact_Reset", scope: !73, file: !73, line: 91, type: !384, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !425, keyInstructions: true)
!425 = !{!426}
!426 = !DILocalVariable(name: "task", arg: 1, scope: !424, file: !73, line: 91, type: !76)
!427 = !DILocation(line: 0, scope: !424)
!428 = !DILocation(line: 92, column: 5, scope: !424)
!429 = !DILocation(line: 93, column: 1, scope: !424, atomGroup: 1, atomRank: 1)
!430 = !DISubprogram(name: "BtlTask_SetDead", scope: !17, file: !17, line: 382, type: !384, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!431 = distinct !DISubprogram(name: "EftGndDustImpact_Update", scope: !73, file: !73, line: 96, type: !384, scopeLine: 96, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !432, keyInstructions: true)
!432 = !{!433, !434}
!433 = !DILocalVariable(name: "task", arg: 1, scope: !431, file: !73, line: 96, type: !76)
!434 = !DILocalVariable(name: "w", scope: !431, file: !73, line: 97, type: !97)
!435 = !DILocation(line: 0, scope: !431)
!436 = !DILocation(line: 97, column: 47, scope: !431)
!437 = !DILocation(line: 97, column: 47, scope: !431, atomGroup: 1, atomRank: 2)
!438 = !DILocation(line: 99, column: 10, scope: !439)
!439 = distinct !DILexicalBlock(scope: !431, file: !73, line: 99, column: 9)
!440 = !DILocation(line: 99, column: 10, scope: !439, atomGroup: 2, atomRank: 2)
!441 = !DILocation(line: 99, column: 9, scope: !439, atomGroup: 2, atomRank: 1)
!442 = !DILocation(line: 100, column: 34, scope: !443)
!443 = distinct !DILexicalBlock(scope: !439, file: !73, line: 99, column: 36)
!444 = !DILocation(line: 100, column: 27, scope: !443)
!445 = !DILocation(line: 100, column: 43, scope: !443)
!446 = !DILocation(line: 100, column: 39, scope: !443)
!447 = !DILocation(line: 100, column: 9, scope: !443)
!448 = !DILocation(line: 101, column: 34, scope: !443)
!449 = !DILocation(line: 101, column: 27, scope: !443)
!450 = !DILocation(line: 101, column: 43, scope: !443)
!451 = !DILocation(line: 101, column: 39, scope: !443)
!452 = !DILocation(line: 101, column: 9, scope: !443)
!453 = !DILocation(line: 102, column: 9, scope: !443)
!454 = !DILocation(line: 103, column: 9, scope: !443)
!455 = !DILocation(line: 104, column: 32, scope: !443)
!456 = !DILocation(line: 104, column: 9, scope: !443)
!457 = !DILocation(line: 105, column: 5, scope: !443)
!458 = !DILocation(line: 106, column: 26, scope: !459)
!459 = distinct !DILexicalBlock(scope: !431, file: !73, line: 106, column: 9)
!460 = !DILocation(line: 106, column: 22, scope: !459)
!461 = !DILocation(line: 106, column: 9, scope: !459)
!462 = !DILocation(line: 106, column: 33, scope: !459, atomGroup: 3, atomRank: 2)
!463 = !DILocation(line: 106, column: 33, scope: !459, atomGroup: 3, atomRank: 1)
!464 = !DILocation(line: 107, column: 36, scope: !465)
!465 = distinct !DILexicalBlock(scope: !459, file: !73, line: 106, column: 39)
!466 = !DILocation(line: 107, column: 49, scope: !465)
!467 = !DILocation(line: 107, column: 18, scope: !465, atomGroup: 4, atomRank: 2)
!468 = !DILocation(line: 107, column: 12, scope: !465)
!469 = !DILocation(line: 107, column: 16, scope: !465, atomGroup: 4, atomRank: 1)
!470 = !DILocation(line: 108, column: 5, scope: !465)
!471 = !DILocation(line: 109, column: 9, scope: !472)
!472 = distinct !DILexicalBlock(scope: !459, file: !73, line: 108, column: 12)
!473 = !DILocation(line: 111, column: 1, scope: !431, atomGroup: 5, atomRank: 1)
!474 = !DISubprogram(name: "BtlScene_IsTimeStopped", scope: !17, file: !17, line: 388, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!475 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !17, file: !17, line: 390, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!476 = !DISubroutineType(types: !477)
!477 = !{null, !62, !189}
!478 = !DISubprogram(name: "BtlCharApi_GetDir", scope: !17, file: !17, line: 391, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DISubprogram(name: "Vec3_Scale", scope: !17, file: !17, line: 359, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!480 = distinct !DISubprogram(name: "EftGndDust_UpdateParts", scope: !73, file: !73, line: 133, type: !395, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !481, keyInstructions: true)
!481 = !{!482, !483}
!482 = !DILocalVariable(name: "w", arg: 1, scope: !480, file: !73, line: 133, type: !382)
!483 = !DILocalVariable(name: "p", scope: !480, file: !73, line: 134, type: !15)
!484 = !DILocation(line: 0, scope: !480)
!485 = !DILocation(line: 134, column: 92, scope: !480)
!486 = !DILocation(line: 134, column: 75, scope: !480, atomGroup: 1, atomRank: 3)
!487 = !DILocation(line: 136, column: 14, scope: !480, atomGroup: 64, atomRank: 1)
!488 = !DILocation(line: 136, column: 5, scope: !480, atomGroup: 65, atomRank: 1)
!489 = !DILocation(line: 137, column: 12, scope: !490)
!490 = distinct !DILexicalBlock(scope: !480, file: !73, line: 136, column: 20)
!491 = !DILocation(line: 137, column: 16, scope: !490)
!492 = !DILocation(line: 137, column: 16, scope: !490, atomGroup: 4, atomRank: 2)
!493 = !DILocation(line: 137, column: 16, scope: !490, atomGroup: 4, atomRank: 1)
!494 = !DILocation(line: 138, column: 21, scope: !495, atomGroup: 5, atomRank: 2)
!495 = distinct !DILexicalBlock(scope: !490, file: !73, line: 138, column: 13)
!496 = !DILocation(line: 138, column: 21, scope: !495, atomGroup: 5, atomRank: 1)
!497 = !DILocation(line: 142, column: 16, scope: !498)
!498 = distinct !DILexicalBlock(scope: !490, file: !73, line: 142, column: 13)
!499 = !DILocation(line: 139, column: 21, scope: !500, atomGroup: 6, atomRank: 1)
!500 = distinct !DILexicalBlock(scope: !495, file: !73, line: 138, column: 27)
!501 = !DILocation(line: 140, column: 16, scope: !500)
!502 = !DILocation(line: 140, column: 22, scope: !500)
!503 = !DILocation(line: 140, column: 22, scope: !500, atomGroup: 7, atomRank: 2)
!504 = !DILocation(line: 140, column: 22, scope: !500, atomGroup: 7, atomRank: 1)
!505 = !DILocation(line: 141, column: 9, scope: !500)
!506 = !DILocation(line: 142, column: 22, scope: !498)
!507 = !DILocation(line: 142, column: 22, scope: !498, atomGroup: 8, atomRank: 2)
!508 = !DILocation(line: 142, column: 22, scope: !498, atomGroup: 8, atomRank: 1)
!509 = !DILocation(line: 143, column: 27, scope: !510)
!510 = distinct !DILexicalBlock(scope: !498, file: !73, line: 142, column: 30)
!511 = !DILocation(line: 143, column: 23, scope: !510)
!512 = !DILocation(line: 143, column: 13, scope: !510)
!513 = !DILocation(line: 145, column: 16, scope: !514)
!514 = distinct !DILexicalBlock(scope: !490, file: !73, line: 145, column: 13)
!515 = !DILocation(line: 144, column: 9, scope: !510)
!516 = !DILocation(line: 145, column: 22, scope: !514)
!517 = !DILocation(line: 145, column: 22, scope: !514, atomGroup: 9, atomRank: 2)
!518 = !DILocation(line: 145, column: 22, scope: !514, atomGroup: 9, atomRank: 1)
!519 = !DILocation(line: 146, column: 27, scope: !520)
!520 = distinct !DILexicalBlock(scope: !514, file: !73, line: 145, column: 30)
!521 = !DILocation(line: 146, column: 23, scope: !520)
!522 = !DILocation(line: 146, column: 13, scope: !520)
!523 = !DILocation(line: 147, column: 28, scope: !520)
!524 = !DILocation(line: 147, column: 24, scope: !520)
!525 = !DILocation(line: 147, column: 45, scope: !520)
!526 = !DILocation(line: 147, column: 13, scope: !520)
!527 = !DILocation(line: 148, column: 9, scope: !520)
!528 = !DILocation(line: 149, column: 34, scope: !490)
!529 = !DILocation(line: 149, column: 30, scope: !490)
!530 = !DILocation(line: 149, column: 44, scope: !490)
!531 = !DILocation(line: 149, column: 41, scope: !490)
!532 = !DILocation(line: 149, column: 53, scope: !490)
!533 = !DILocation(line: 149, column: 50, scope: !490)
!534 = !DILocation(line: 149, column: 67, scope: !490)
!535 = !DILocation(line: 149, column: 59, scope: !490)
!536 = !DILocation(line: 149, column: 82, scope: !490)
!537 = !DILocation(line: 149, column: 74, scope: !490)
!538 = !DILocation(line: 149, column: 72, scope: !490)
!539 = !DILocation(line: 149, column: 9, scope: !490)
!540 = !DILocation(line: 150, column: 22, scope: !490)
!541 = !DILocation(line: 150, column: 18, scope: !490)
!542 = !DILocation(line: 150, column: 42, scope: !490)
!543 = !DILocation(line: 150, column: 38, scope: !490)
!544 = !DILocation(line: 150, column: 9, scope: !490)
!545 = !DILocation(line: 151, column: 43, scope: !490)
!546 = !DILocation(line: 151, column: 9, scope: !490)
!547 = !DILocation(line: 152, column: 24, scope: !490)
!548 = !DILocation(line: 152, column: 29, scope: !490)
!549 = !DILocation(line: 152, column: 45, scope: !490)
!550 = !DILocation(line: 152, column: 12, scope: !490)
!551 = !DILocation(line: 152, column: 18, scope: !490)
!552 = !DILocation(line: 152, column: 18, scope: !490, atomGroup: 10, atomRank: 2)
!553 = !DILocation(line: 152, column: 18, scope: !490, atomGroup: 10, atomRank: 1)
!554 = !DILocation(line: 153, column: 20, scope: !490, atomGroup: 11, atomRank: 2)
!555 = !DILocation(line: 153, column: 18, scope: !490, atomGroup: 11, atomRank: 1)
!556 = !DILocation(line: 154, column: 24, scope: !490)
!557 = !DILocation(line: 154, column: 20, scope: !490)
!558 = !DILocation(line: 154, column: 41, scope: !490)
!559 = !DILocation(line: 154, column: 9, scope: !490)
!560 = !DILocation(line: 155, column: 40, scope: !490)
!561 = !DILocation(line: 155, column: 36, scope: !490)
!562 = !DILocation(line: 155, column: 9, scope: !490)
!563 = !DILocation(line: 156, column: 22, scope: !490)
!564 = !DILocation(line: 156, column: 18, scope: !490)
!565 = !DILocation(line: 156, column: 9, scope: !490)
!566 = !DILocation(line: 157, column: 16, scope: !567)
!567 = distinct !DILexicalBlock(scope: !490, file: !73, line: 157, column: 13)
!568 = !DILocation(line: 157, column: 22, scope: !567)
!569 = !DILocation(line: 157, column: 22, scope: !567, atomGroup: 12, atomRank: 2)
!570 = !DILocation(line: 157, column: 22, scope: !567, atomGroup: 12, atomRank: 1)
!571 = !DILocation(line: 158, column: 20, scope: !572)
!572 = distinct !DILexicalBlock(scope: !573, file: !73, line: 158, column: 17)
!573 = distinct !DILexicalBlock(scope: !567, file: !73, line: 157, column: 29)
!574 = !DILocation(line: 158, column: 30, scope: !572)
!575 = !DILocation(line: 158, column: 30, scope: !572, atomGroup: 13, atomRank: 2)
!576 = !DILocation(line: 158, column: 30, scope: !572, atomGroup: 13, atomRank: 1)
!577 = !DILocation(line: 159, column: 26, scope: !578)
!578 = distinct !DILexicalBlock(scope: !572, file: !73, line: 158, column: 38)
!579 = !DILocation(line: 159, column: 26, scope: !578, atomGroup: 14, atomRank: 2)
!580 = !DILocation(line: 159, column: 26, scope: !578, atomGroup: 14, atomRank: 1)
!581 = !DILocation(line: 160, column: 48, scope: !578)
!582 = !DILocation(line: 160, column: 44, scope: !578)
!583 = !DILocation(line: 160, column: 17, scope: !578)
!584 = !DILocation(line: 161, column: 17, scope: !578)
!585 = !DILocation(line: 162, column: 13, scope: !578)
!586 = !DILocation(line: 164, column: 16, scope: !587)
!587 = distinct !DILexicalBlock(scope: !490, file: !73, line: 164, column: 13)
!588 = !DILocation(line: 164, column: 22, scope: !587)
!589 = !DILocation(line: 164, column: 22, scope: !587, atomGroup: 15, atomRank: 2)
!590 = !DILocation(line: 164, column: 22, scope: !587, atomGroup: 15, atomRank: 1)
!591 = !DILocation(line: 166, column: 24, scope: !592)
!592 = distinct !DILexicalBlock(scope: !593, file: !73, line: 166, column: 21)
!593 = distinct !DILexicalBlock(scope: !594, file: !73, line: 165, column: 16)
!594 = distinct !DILexicalBlock(scope: !587, file: !73, line: 164, column: 29)
!595 = !DILocation(line: 166, column: 29, scope: !592, atomGroup: 16, atomRank: 2)
!596 = !DILocation(line: 166, column: 29, scope: !592, atomGroup: 16, atomRank: 1)
!597 = !DILocation(line: 167, column: 28, scope: !598, atomGroup: 17, atomRank: 2)
!598 = distinct !DILexicalBlock(scope: !592, file: !73, line: 166, column: 34)
!599 = !DILocation(line: 167, column: 28, scope: !598, atomGroup: 17, atomRank: 1)
!600 = !DILocation(line: 168, column: 32, scope: !598)
!601 = !DILocation(line: 168, column: 55, scope: !598)
!602 = !DILocation(line: 168, column: 47, scope: !598)
!603 = !DILocation(line: 168, column: 45, scope: !598, atomGroup: 18, atomRank: 2)
!604 = !DILocation(line: 168, column: 24, scope: !598)
!605 = !DILocation(line: 168, column: 30, scope: !598, atomGroup: 18, atomRank: 1)
!606 = !DILocation(line: 169, column: 33, scope: !607, atomGroup: 19, atomRank: 2)
!607 = distinct !DILexicalBlock(scope: !598, file: !73, line: 169, column: 25)
!608 = !DILocation(line: 169, column: 33, scope: !607, atomGroup: 19, atomRank: 1)
!609 = !DILocation(line: 172, column: 30, scope: !598, atomGroup: 21, atomRank: 1)
!610 = !DILocation(line: 173, column: 17, scope: !598)
!611 = !DILocation(line: 174, column: 26, scope: !593, atomGroup: 22, atomRank: 2)
!612 = !DILocation(line: 174, column: 26, scope: !593, atomGroup: 22, atomRank: 1)
!613 = !DILocation(line: 175, column: 13, scope: !593)
!614 = !DILocation(line: 177, column: 16, scope: !615)
!615 = distinct !DILexicalBlock(scope: !490, file: !73, line: 177, column: 13)
!616 = !DILocation(line: 177, column: 22, scope: !615)
!617 = !DILocation(line: 177, column: 22, scope: !615, atomGroup: 23, atomRank: 2)
!618 = !DILocation(line: 177, column: 22, scope: !615, atomGroup: 23, atomRank: 1)
!619 = !DILocation(line: 178, column: 22, scope: !620, atomGroup: 24, atomRank: 2)
!620 = distinct !DILexicalBlock(scope: !615, file: !73, line: 177, column: 29)
!621 = !DILocation(line: 178, column: 22, scope: !620, atomGroup: 24, atomRank: 1)
!622 = !DILocation(line: 179, column: 51, scope: !620)
!623 = !DILocation(line: 179, column: 48, scope: !620)
!624 = !DILocation(line: 179, column: 17, scope: !620, atomGroup: 25, atomRank: 3)
!625 = !DILocation(line: 180, column: 13, scope: !620)
!626 = !DILocation(line: 180, column: 26, scope: !620)
!627 = !DILocation(line: 180, column: 31, scope: !620)
!628 = !DILocation(line: 180, column: 31, scope: !620, atomGroup: 26, atomRank: 2)
!629 = !DILocation(line: 180, column: 31, scope: !620, atomGroup: 26, atomRank: 1)
!630 = !DILocation(line: 181, column: 9, scope: !620)
!631 = !DILocation(line: 182, column: 51, scope: !632, atomGroup: 27, atomRank: 3)
!632 = distinct !DILexicalBlock(scope: !615, file: !73, line: 181, column: 16)
!633 = !DILocation(line: 136, column: 14, scope: !480, atomGroup: 2, atomRank: 1)
!634 = !DILocation(line: 136, column: 5, scope: !480, atomGroup: 3, atomRank: 1)
!635 = distinct !{!635, !636, !637}
!636 = !DILocation(line: 136, column: 5, scope: !480)
!637 = !DILocation(line: 184, column: 5, scope: !480)
!638 = !DILocation(line: 185, column: 1, scope: !480, atomGroup: 28, atomRank: 1)
!639 = !DISubprogram(name: "List_GetHead", scope: !22, file: !22, line: 38, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!640 = !DISubroutineType(types: !641)
!641 = !{!642, !231}
!642 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!643 = !DISubprogram(name: "EftGndDust_GetTex", scope: !17, file: !17, line: 405, type: !644, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!644 = !DISubroutineType(types: !645)
!645 = !{!149, !646, !62}
!646 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !647, size: 64)
!647 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustTex", file: !17, line: 238, baseType: !648)
!648 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustTex", file: !17, line: 235, size: 1088, elements: !649)
!649 = !{!650, !654}
!650 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !648, file: !17, line: 236, baseType: !651, size: 1056)
!651 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 1056, elements: !652)
!652 = !{!653}
!653 = !DISubrange(count: 132)
!654 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !648, file: !17, line: 237, baseType: !62, size: 32, offset: 1056)
!655 = distinct !DISubprogram(name: "EftGndDustImpact_Draw", scope: !73, file: !73, line: 114, type: !384, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !656, keyInstructions: true)
!656 = !{!657, !658, !659, !660}
!657 = !DILocalVariable(name: "task", arg: 1, scope: !655, file: !73, line: 114, type: !76)
!658 = !DILocalVariable(name: "w", scope: !655, file: !73, line: 115, type: !97)
!659 = !DILocalVariable(name: "p", scope: !655, file: !73, line: 116, type: !15)
!660 = !DILocalVariable(name: "color", scope: !655, file: !73, line: 117, type: !4)
!661 = distinct !DIAssignID()
!662 = !DILocation(line: 0, scope: !655)
!663 = !DILocation(line: 115, column: 47, scope: !655)
!664 = !DILocation(line: 115, column: 47, scope: !655, atomGroup: 1, atomRank: 2)
!665 = !DILocation(line: 116, column: 92, scope: !655)
!666 = !DILocation(line: 116, column: 88, scope: !655)
!667 = !DILocation(line: 116, column: 75, scope: !655, atomGroup: 2, atomRank: 3)
!668 = !DILocation(line: 117, column: 5, scope: !655)
!669 = !DILocation(line: 119, column: 5, scope: !655)
!670 = !DILocation(line: 120, column: 21, scope: !655)
!671 = !DILocation(line: 120, column: 34, scope: !655)
!672 = !DILocation(line: 120, column: 20, scope: !655)
!673 = !DILocation(line: 120, column: 5, scope: !655)
!674 = !DILocation(line: 121, column: 14, scope: !655, atomGroup: 66, atomRank: 1)
!675 = !DILocation(line: 121, column: 5, scope: !655, atomGroup: 67, atomRank: 1)
!676 = !DILocation(line: 122, column: 29, scope: !677)
!677 = distinct !DILexicalBlock(scope: !655, file: !73, line: 121, column: 20)
!678 = !DILocation(line: 122, column: 35, scope: !677)
!679 = !DILocation(line: 122, column: 46, scope: !677)
!680 = !DILocation(line: 122, column: 37, scope: !677)
!681 = !DILocation(line: 122, column: 63, scope: !677)
!682 = !DILocation(line: 122, column: 65, scope: !677)
!683 = !DILocation(line: 122, column: 91, scope: !677)
!684 = !DILocation(line: 122, column: 93, scope: !677)
!685 = !DILocation(line: 123, column: 27, scope: !677)
!686 = !DILocation(line: 123, column: 34, scope: !677)
!687 = !DILocation(line: 123, column: 29, scope: !677)
!688 = !DILocation(line: 122, column: 9, scope: !677)
!689 = !DILocation(line: 124, column: 34, scope: !677)
!690 = !DILocation(line: 124, column: 30, scope: !677)
!691 = !DILocation(line: 124, column: 51, scope: !677)
!692 = !DILocation(line: 124, column: 47, scope: !677)
!693 = !DILocation(line: 124, column: 63, scope: !677)
!694 = !DILocation(line: 124, column: 56, scope: !677)
!695 = !DILocation(line: 124, column: 73, scope: !677)
!696 = !DILocation(line: 124, column: 89, scope: !677)
!697 = !DILocation(line: 124, column: 81, scope: !677)
!698 = !DILocation(line: 124, column: 104, scope: !677)
!699 = !DILocation(line: 124, column: 95, scope: !677)
!700 = !DILocation(line: 124, column: 115, scope: !677)
!701 = !DILocation(line: 124, column: 120, scope: !677)
!702 = !DILocation(line: 124, column: 110, scope: !677)
!703 = !DILocation(line: 124, column: 162, scope: !677)
!704 = !DILocation(line: 124, column: 152, scope: !677)
!705 = !DILocation(line: 124, column: 168, scope: !677)
!706 = !DILocation(line: 124, column: 9, scope: !677)
!707 = !DILocation(line: 126, column: 47, scope: !677, atomGroup: 5, atomRank: 3)
!708 = !DILocation(line: 121, column: 14, scope: !655, atomGroup: 3, atomRank: 1)
!709 = !DILocation(line: 121, column: 5, scope: !655, atomGroup: 4, atomRank: 1)
!710 = distinct !{!710, !711, !712}
!711 = !DILocation(line: 121, column: 5, scope: !655)
!712 = !DILocation(line: 127, column: 5, scope: !655)
!713 = !DILocation(line: 128, column: 5, scope: !655)
!714 = !DILocation(line: 129, column: 1, scope: !655)
!715 = !DILocation(line: 129, column: 1, scope: !655, atomGroup: 6, atomRank: 1)
!716 = !DISubprogram(name: "Vu0Cur_Push", scope: !17, file: !17, line: 364, type: !717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!717 = !DISubroutineType(types: !718)
!718 = !{null}
!719 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !17, file: !17, line: 365, type: !720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!720 = !DISubroutineType(types: !721)
!721 = !{null, !722}
!722 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !723, size: 64)
!723 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !5, line: 27, baseType: !724)
!724 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !5, line: 25, size: 512, elements: !725)
!725 = !{!726}
!726 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !724, file: !5, line: 26, baseType: !727, size: 512)
!727 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !728)
!728 = !{!45, !45}
!729 = !DISubprogram(name: "EftGndDust_DrawPiece", scope: !17, file: !17, line: 415, type: !730, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!730 = !DISubroutineType(types: !731)
!731 = !{null, !189, !189, !189, !62, !149, !62, !13, !13, !13}
!732 = !DISubprogram(name: "List_GetNext", scope: !22, file: !22, line: 51, type: !733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!733 = !DISubroutineType(types: !734)
!734 = !{!642, !642}
!735 = !DISubprogram(name: "Vu0Cur_Pop", scope: !17, file: !17, line: 366, type: !717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!736 = !DISubprogram(name: "Vec4_Copy", scope: !17, file: !17, line: 353, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!737 = distinct !DISubprogram(name: "EftGndDust_LerpColor", scope: !73, file: !73, line: 188, type: !738, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !740, keyInstructions: true)
!738 = !DISubroutineType(types: !739)
!739 = !{null, !189, !354, !354, !13}
!740 = !{!741, !742, !743, !744, !745}
!741 = !DILocalVariable(name: "out", arg: 1, scope: !737, file: !73, line: 188, type: !189)
!742 = !DILocalVariable(name: "a", arg: 2, scope: !737, file: !73, line: 188, type: !354)
!743 = !DILocalVariable(name: "b", arg: 3, scope: !737, file: !73, line: 188, type: !354)
!744 = !DILocalVariable(name: "t", arg: 4, scope: !737, file: !73, line: 188, type: !13)
!745 = !DILocalVariable(name: "u", scope: !737, file: !73, line: 189, type: !13)
!746 = !DILocation(line: 0, scope: !737)
!747 = !DILocation(line: 189, column: 27, scope: !737, atomGroup: 1, atomRank: 2)
!748 = !DILocation(line: 191, column: 14, scope: !737)
!749 = !DILocation(line: 191, column: 19, scope: !737)
!750 = !DILocation(line: 191, column: 25, scope: !737)
!751 = !DILocation(line: 191, column: 30, scope: !737)
!752 = !DILocation(line: 191, column: 23, scope: !737, atomGroup: 2, atomRank: 2)
!753 = !DILocation(line: 191, column: 12, scope: !737, atomGroup: 2, atomRank: 1)
!754 = !DILocation(line: 192, column: 14, scope: !737)
!755 = !DILocation(line: 192, column: 19, scope: !737)
!756 = !DILocation(line: 192, column: 25, scope: !737)
!757 = !DILocation(line: 192, column: 30, scope: !737)
!758 = !DILocation(line: 192, column: 23, scope: !737, atomGroup: 3, atomRank: 2)
!759 = !DILocation(line: 192, column: 10, scope: !737)
!760 = !DILocation(line: 192, column: 12, scope: !737, atomGroup: 3, atomRank: 1)
!761 = !DILocation(line: 193, column: 14, scope: !737)
!762 = !DILocation(line: 193, column: 19, scope: !737)
!763 = !DILocation(line: 193, column: 25, scope: !737)
!764 = !DILocation(line: 193, column: 30, scope: !737)
!765 = !DILocation(line: 193, column: 23, scope: !737, atomGroup: 4, atomRank: 2)
!766 = !DILocation(line: 193, column: 10, scope: !737)
!767 = !DILocation(line: 193, column: 12, scope: !737, atomGroup: 4, atomRank: 1)
!768 = !DILocation(line: 194, column: 14, scope: !737)
!769 = !DILocation(line: 194, column: 19, scope: !737)
!770 = !DILocation(line: 194, column: 25, scope: !737)
!771 = !DILocation(line: 194, column: 30, scope: !737)
!772 = !DILocation(line: 194, column: 23, scope: !737, atomGroup: 5, atomRank: 2)
!773 = !DILocation(line: 194, column: 10, scope: !737)
!774 = !DILocation(line: 194, column: 12, scope: !737, atomGroup: 5, atomRank: 1)
!775 = !DILocation(line: 195, column: 1, scope: !737, atomGroup: 6, atomRank: 1)
!776 = !DISubprogram(name: "Vec3_Add", scope: !17, file: !17, line: 356, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!777 = !DISubprogram(name: "EftGndDust_MoveNode", scope: !17, file: !17, line: 404, type: !778, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!778 = !DISubroutineType(types: !779)
!779 = !{!381, !231, !231, !381}
!780 = distinct !DISubprogram(name: "EftGndDust_AllocPart", scope: !73, file: !73, line: 203, type: !781, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !783, keyInstructions: true)
!781 = !DISubroutineType(types: !782)
!782 = !{!381, !231, !231}
!783 = !{!784, !785, !786, !787, !788}
!784 = !DILocalVariable(name: "list", arg: 1, scope: !780, file: !73, line: 203, type: !231)
!785 = !DILocalVariable(name: "free", arg: 2, scope: !780, file: !73, line: 203, type: !231)
!786 = !DILocalVariable(name: "p", scope: !780, file: !73, line: 204, type: !15)
!787 = !DILocalVariable(name: "prev", scope: !780, file: !73, line: 205, type: !158)
!788 = !DILocalVariable(name: "next", scope: !780, file: !73, line: 206, type: !158)
!789 = !DILocation(line: 0, scope: !780)
!790 = !DILocation(line: 204, column: 75, scope: !780, atomGroup: 1, atomRank: 3)
!791 = !DILocation(line: 204, column: 41, scope: !780, atomGroup: 1, atomRank: 2)
!792 = !DILocation(line: 208, column: 11, scope: !793, atomGroup: 2, atomRank: 2)
!793 = distinct !DILexicalBlock(scope: !780, file: !73, line: 208, column: 9)
!794 = !DILocation(line: 208, column: 11, scope: !793, atomGroup: 2, atomRank: 1)
!795 = !DILocation(line: 209, column: 9, scope: !796)
!796 = distinct !DILexicalBlock(scope: !793, file: !73, line: 208, column: 17)
!797 = !DILocation(line: 210, column: 24, scope: !796, atomGroup: 3, atomRank: 2)
!798 = !DILocation(line: 211, column: 24, scope: !796)
!799 = !DILocation(line: 211, column: 24, scope: !796, atomGroup: 4, atomRank: 2)
!800 = !DILocation(line: 212, column: 9, scope: !796)
!801 = !DILocation(line: 213, column: 22, scope: !796, atomGroup: 5, atomRank: 1)
!802 = !DILocation(line: 214, column: 22, scope: !796, atomGroup: 6, atomRank: 1)
!803 = !DILocation(line: 215, column: 9, scope: !796, atomGroup: 7, atomRank: 1)
!804 = !DILocation(line: 218, column: 1, scope: !780, atomGroup: 9, atomRank: 1)
!805 = !DISubprogram(name: "List_PopFront", scope: !22, file: !22, line: 48, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!806 = !DISubprogram(name: "List_PushBack", scope: !22, file: !22, line: 42, type: !807, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!807 = !DISubroutineType(types: !808)
!808 = !{null, !231, !642}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

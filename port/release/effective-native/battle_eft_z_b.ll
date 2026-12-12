; ModuleID = '/src/src/battle/eft_z_b.c'
source_filename = "/src/src/battle/eft_z_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.EftZCol = type { [4 x i8] }

@gEftGndDust = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustLand_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !77 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !247
    #dbg_assign(i1 poison, !174, !DIExpression(), !247, ptr %3, !DIExpression(), !248)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !249
    #dbg_assign(i1 poison, !175, !DIExpression(), !249, ptr %4, !DIExpression(), !248)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !250
    #dbg_assign(i1 poison, !176, !DIExpression(), !250, ptr %5, !DIExpression(), !248)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !251
    #dbg_assign(i1 poison, !177, !DIExpression(), !251, ptr %6, !DIExpression(), !248)
  %7 = alloca %struct.EftZCol, align 16, !DIAssignID !252
    #dbg_assign(i1 poison, !178, !DIExpression(), !252, ptr %7, !DIExpression(), !248)
  %8 = alloca %struct.EftZCol, align 16, !DIAssignID !253
    #dbg_assign(i1 poison, !179, !DIExpression(), !253, ptr %8, !DIExpression(), !248)
    #dbg_value(ptr %0, !99, !DIExpression(), !248)
    #dbg_value(ptr %1, !100, !DIExpression(), !248)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !254
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !255
    #dbg_value(ptr addrspace(271) %10, !101, !DIExpression(), !248)
  %11 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !256
    #dbg_value(ptr addrspace(271) %11, !172, !DIExpression(), !248)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !257
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !258
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !259
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !260
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #4, !dbg !261
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #4, !dbg !262
    #dbg_value(float 0x4000C15220000000, !184, !DIExpression(), !248)
  %12 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !263
  %13 = tail call ptr @memset(ptr noundef %12, i32 noundef 0, i32 noundef 224) #5, !dbg !264
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 204, !dbg !265
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !266
  tail call void @List_Init(ptr noundef %15) #5, !dbg !267
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 57, !dbg !268
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !268
  %18 = sext i8 %17 to i32, !dbg !269
  %19 = tail call ptr @EftGndDust_GetFreeList(i32 noundef %18) #5, !dbg !270
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !271
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 200, !dbg !272
  store ptr addrspace(271) %20, ptr addrspace(271) %21, align 8, !dbg !273
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !274
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !275
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 52, !dbg !276
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !277
  tail call void @EftGndDust_GetLightColors(ptr noundef %23, ptr noundef %25) #5, !dbg !278
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !279
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !280
  tail call void @Vec4_Set(ptr noundef %27, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !281
  store i8 1, ptr addrspace(271) %16, align 1, !dbg !282
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 59, !dbg !283
  store i8 2, ptr addrspace(271) %28, align 1, !dbg !284
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 60, !dbg !285
  store i16 10, ptr addrspace(271) %29, align 4, !dbg !286
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 62, !dbg !287
  store i16 30, ptr addrspace(271) %30, align 2, !dbg !288
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !289
  store i16 10, ptr addrspace(271) %31, align 16, !dbg !290
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 72, !dbg !291
  store float 0x3FB9999980000000, ptr addrspace(271) %32, align 8, !dbg !292
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 58, !dbg !293
  store i8 0, ptr addrspace(271) %33, align 2, !dbg !294
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 68, !dbg !295
  store i16 0, ptr addrspace(271) %34, align 4, !dbg !296
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 70, !dbg !297
  store i16 0, ptr addrspace(271) %35, align 2, !dbg !298
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 66, !dbg !299
  store i16 0, ptr addrspace(271) %36, align 2, !dbg !300
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 80, !dbg !301
  store float 0.000000e+00, ptr addrspace(271) %37, align 16, !dbg !302
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 84, !dbg !303
  store float 0.000000e+00, ptr addrspace(271) %38, align 4, !dbg !304
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 88, !dbg !305
  store float 1.000000e+00, ptr addrspace(271) %39, align 8, !dbg !306
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 92, !dbg !307
  store float 0.000000e+00, ptr addrspace(271) %40, align 4, !dbg !308
  %41 = tail call i32 @Port_Rand() #5, !dbg !309
  %42 = sitofp i32 %41 to float, !dbg !310
  %43 = fdiv float %42, 0x41DFFFFFE0000000, !dbg !311
  %44 = fmul float %43, 0x401921FB40000000, !dbg !312
    #dbg_value(float %44, !183, !DIExpression(), !248)
  %45 = load i32, ptr addrspace(271) %22, align 16, !dbg !313
  store i32 %45, ptr %7, align 16, !dbg !313, !DIAssignID !314
    #dbg_assign(i1 poison, !178, !DIExpression(), !314, ptr %7, !DIExpression(), !248)
  %46 = load i32, ptr addrspace(271) %24, align 4, !dbg !315
  store i32 %46, ptr %8, align 16, !dbg !315, !DIAssignID !316
    #dbg_assign(i1 poison, !179, !DIExpression(), !316, ptr %8, !DIExpression(), !248)
    #dbg_value(i32 0, !180, !DIExpression(), !248)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16
  %48 = addrspacecast ptr addrspace(271) %47 to ptr
  br label %49, !dbg !317

49:                                               ; preds = %2, %49
  %50 = phi i32 [ 0, %2 ], [ %65, %49 ]
    #dbg_value(i32 %50, !180, !DIExpression(), !248)
  %51 = uitofp nneg i32 %50 to float, !dbg !318
  %52 = fmul float %51, 0x4000C15220000000, !dbg !319
  %53 = fadd float %44, %52, !dbg !320
  %54 = call float @EftMath_WrapAngle(float noundef %53) #5, !dbg !321
    #dbg_value(float %54, !185, !DIExpression(), !248)
  %55 = call float @Mathf_SinFast(float noundef %54) #5, !dbg !322
    #dbg_value(float %55, !186, !DIExpression(), !323)
    #dbg_value(float 1.000000e+00, !189, !DIExpression(), !324)
  %56 = call float @Mathf_CosFast(float noundef %54) #5, !dbg !325
    #dbg_value(float %56, !191, !DIExpression(), !324)
    #dbg_value(float 0.000000e+00, !192, !DIExpression(), !324)
    #dbg_value(float %55, !193, !DIExpression(), !324)
    #dbg_value(ptr %4, !194, !DIExpression(), !324)
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef %55, float noundef 0.000000e+00, float noundef %56, float noundef 1.000000e+00) #5, !dbg !326
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #5, !dbg !327
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %4, float noundef 2.000000e+00) #5, !dbg !328
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef %1, ptr noundef nonnull %6) #5, !dbg !329
  %57 = call i32 @Port_Rand() #5, !dbg !330
  %58 = sitofp i32 %57 to float, !dbg !331
  %59 = fdiv float %58, 0x41DFFFFFE0000000, !dbg !332
  %60 = fmul float %59, 0x3FC9999980000000, !dbg !333
  %61 = fadd float %60, 0x3FE3333320000000, !dbg !334
    #dbg_value(float %61, !196, !DIExpression(), !335)
    #dbg_value(ptr %4, !198, !DIExpression(), !335)
    #dbg_value(ptr addrspace(271) %47, !199, !DIExpression(), !335)
    #dbg_value(ptr %5, !200, !DIExpression(), !335)
  call void @Vec3_Lerp(ptr noundef nonnull %5, ptr noundef %48, ptr noundef nonnull %4, float noundef %61) #5, !dbg !336
  %62 = load i16, ptr addrspace(271) %30, align 2, !dbg !337
  %63 = load i16, ptr addrspace(271) %31, align 16, !dbg !338
  %64 = call ptr @EftGndDust_SpawnPieceEx(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %5, ptr noundef nonnull %7, ptr noundef nonnull %8, float noundef 5.000000e+00, float noundef 6.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, i16 noundef %62, i16 noundef %63, i16 noundef 10, float noundef 0x3FE6666660000000, float noundef 0.000000e+00, i32 noundef 64) #5, !dbg !339
  %65 = add nuw nsw i32 %50, 1, !dbg !340
    #dbg_value(i32 %65, !180, !DIExpression(), !248)
  %66 = icmp eq i32 %65, 3, !dbg !341
  br i1 %66, label %67, label %49, !dbg !342, !llvm.loop !343

67:                                               ; preds = %49
  %68 = call i32 @Port_Rand() #5, !dbg !346
  %69 = sitofp i32 %68 to float, !dbg !347
  %70 = fdiv float %69, 0x41DFFFFFE0000000, !dbg !348
  %71 = fmul float %70, 0x401921FB40000000, !dbg !349
    #dbg_value(float %71, !183, !DIExpression(), !248)
    #dbg_value(float 0x3FE921FB40000000, !184, !DIExpression(), !248)
    #dbg_value(i32 0, !180, !DIExpression(), !248)
    #dbg_value(i32 undef, !181, !DIExpression(), !248)
    #dbg_value(i32 undef, !182, !DIExpression(), !248)
  %72 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 96
  br label %74, !dbg !350

74:                                               ; preds = %67, %74
  %75 = phi i32 [ 0, %67 ], [ %109, %74 ]
    #dbg_value(i32 %75, !180, !DIExpression(), !248)
  %76 = uitofp nneg i32 %75 to float, !dbg !351
  %77 = fmul float %76, 0x3FE921FB40000000, !dbg !352
  %78 = fadd float %71, %77, !dbg !353
  %79 = call float @EftMath_WrapAngle(float noundef %78) #5, !dbg !354
    #dbg_value(float %79, !185, !DIExpression(), !248)
  %80 = call float @Mathf_SinFast(float noundef %79) #5, !dbg !355
    #dbg_value(float %80, !201, !DIExpression(), !356)
    #dbg_value(float 1.000000e+00, !204, !DIExpression(), !357)
  %81 = call float @Mathf_CosFast(float noundef %79) #5, !dbg !358
    #dbg_value(float %81, !206, !DIExpression(), !357)
    #dbg_value(float 0.000000e+00, !207, !DIExpression(), !357)
    #dbg_value(float %80, !208, !DIExpression(), !357)
    #dbg_value(ptr %4, !209, !DIExpression(), !357)
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef %80, float noundef 0.000000e+00, float noundef %81, float noundef 1.000000e+00) #5, !dbg !359
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #5, !dbg !360
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %4, float noundef 2.000000e+00) #5, !dbg !361
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef %1, ptr noundef nonnull %6) #5, !dbg !362
  %82 = load float, ptr %72, align 4, !dbg !363
  %83 = fadd float %82, -3.000000e+00, !dbg !364
  store float %83, ptr %72, align 4, !dbg !365, !DIAssignID !366
    #dbg_assign(float %83, !174, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !366, ptr %72, !DIExpression(), !248)
  %84 = load i16, ptr addrspace(271) %30, align 2, !dbg !367
  %85 = call i32 @Port_Rand() #5, !dbg !368
  %86 = srem i32 %85, 10, !dbg !369
    #dbg_value(!DIArgList(i32 %86, i16 %84), !181, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !248)
  %87 = load i16, ptr addrspace(271) %31, align 16, !dbg !370
  %88 = call i32 @Port_Rand() #5, !dbg !371
  %89 = srem i32 %88, 5, !dbg !372
    #dbg_value(!DIArgList(i32 %89, i16 %87), !182, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !248)
  %90 = call i32 @Port_Rand() #5, !dbg !373
  %91 = sitofp i32 %90 to float, !dbg !374
  %92 = fdiv float %91, 0x41DFFFFFE0000000, !dbg !375
  %93 = fmul float %92, 0x3F847AE140000000, !dbg !376
  %94 = fadd float %93, 0x3FB1EB8500000000, !dbg !377
  %95 = load float, ptr addrspace(271) %73, align 16, !dbg !378
  %96 = fmul float %95, %94, !dbg !379
    #dbg_value(float %96, !210, !DIExpression(), !380)
  %97 = fmul float %95, 0x3FE6666660000000, !dbg !381
    #dbg_value(float %97, !212, !DIExpression(), !380)
    #dbg_value(float poison, !213, !DIExpression(), !380)
    #dbg_value(float poison, !214, !DIExpression(), !380)
    #dbg_value(float 0x3FD3333320000000, !215, !DIExpression(), !380)
  %98 = call i32 @Port_Rand() #5, !dbg !382
  %99 = sitofp i32 %98 to float, !dbg !383
  %100 = fdiv float %99, 0x41DFFFFFE0000000, !dbg !384
  %101 = fmul float %100, 0x401921FB40000000, !dbg !385
    #dbg_value(float %101, !216, !DIExpression(), !380)
    #dbg_value(float 0x3FE9999980000000, !217, !DIExpression(), !380)
  %102 = load float, ptr addrspace(271) %73, align 16, !dbg !386
  %103 = fmul float %102, 0x401F333320000000, !dbg !387
    #dbg_value(float %103, !218, !DIExpression(), !380)
    #dbg_value(float 0.000000e+00, !219, !DIExpression(), !380)
    #dbg_value(float 0.000000e+00, !220, !DIExpression(), !380)
    #dbg_value(float 1.000000e+00, !221, !DIExpression(), !380)
    #dbg_value(float 1.000000e+00, !222, !DIExpression(), !380)
    #dbg_value(ptr addrspace(271) %24, !223, !DIExpression(), !380)
    #dbg_value(ptr addrspace(271) %22, !225, !DIExpression(), !380)
    #dbg_value(ptr %4, !226, !DIExpression(), !380)
    #dbg_value(ptr %3, !227, !DIExpression(), !380)
    #dbg_value(ptr addrspace(271) %10, !228, !DIExpression(), !380)
  %104 = trunc nsw i32 %86 to i16, !dbg !388
  %105 = add i16 %84, %104, !dbg !388
  %106 = trunc nsw i32 %89 to i16, !dbg !389
  %107 = add i16 %87, %106, !dbg !389
  %108 = call ptr @EftGndDust_SpawnPieceEx(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %23, ptr noundef %25, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %103, float noundef 0x3FE9999980000000, float noundef %101, float noundef 0x3FD3333320000000, i16 noundef %105, i16 noundef %107, i16 noundef 350, float noundef %97, float noundef %96, i32 noundef 0) #5, !dbg !390
  %109 = add nuw nsw i32 %75, 1, !dbg !391
    #dbg_value(i32 %109, !180, !DIExpression(), !248)
  %110 = icmp eq i32 %109, 8, !dbg !392
  br i1 %110, label %111, label %74, !dbg !393, !llvm.loop !394

111:                                              ; preds = %74
  %112 = call i32 @Port_Rand() #5, !dbg !397
  %113 = sitofp i32 %112 to float, !dbg !398
  %114 = fdiv float %113, 0x41DFFFFFE0000000, !dbg !399
  %115 = fmul float %114, 0x3F847AE140000000, !dbg !400
  %116 = fadd float %115, 0x3F9EB851E0000000, !dbg !401
  %117 = load float, ptr addrspace(271) %73, align 16, !dbg !402
  %118 = fmul float %117, %116, !dbg !403
    #dbg_value(float %118, !229, !DIExpression(), !404)
  %119 = fmul float %117, 0x3FE6666660000000, !dbg !405
    #dbg_value(float %119, !231, !DIExpression(), !404)
    #dbg_value(float poison, !232, !DIExpression(), !404)
    #dbg_value(float poison, !233, !DIExpression(), !404)
    #dbg_value(float 0x3FD3333320000000, !234, !DIExpression(), !404)
  %120 = call i32 @Port_Rand() #5, !dbg !406
  %121 = sitofp i32 %120 to float, !dbg !407
  %122 = fdiv float %121, 0x41DFFFFFE0000000, !dbg !408
  %123 = fmul float %122, 0x401921FB40000000, !dbg !409
    #dbg_value(float %123, !235, !DIExpression(), !404)
    #dbg_value(float 0x3FE9999980000000, !236, !DIExpression(), !404)
  %124 = load float, ptr addrspace(271) %73, align 16, !dbg !410
  %125 = fmul float %124, 0x3FE9999980000000, !dbg !411
    #dbg_value(float %125, !237, !DIExpression(), !404)
    #dbg_value(float 0.000000e+00, !238, !DIExpression(), !404)
    #dbg_value(float 0.000000e+00, !239, !DIExpression(), !404)
    #dbg_value(float 1.000000e+00, !240, !DIExpression(), !404)
    #dbg_value(float 1.000000e+00, !241, !DIExpression(), !404)
    #dbg_value(ptr addrspace(271) %24, !242, !DIExpression(), !404)
    #dbg_value(ptr addrspace(271) %22, !243, !DIExpression(), !404)
    #dbg_value(ptr addrspace(271) %47, !244, !DIExpression(), !404)
    #dbg_value(ptr addrspace(271) %11, !245, !DIExpression(), !404)
    #dbg_value(ptr addrspace(271) %10, !246, !DIExpression(), !404)
  %126 = call ptr @EftGndDust_SpawnPieceEx(ptr noundef %12, ptr noundef %1, ptr noundef %48, ptr noundef %23, ptr noundef %25, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %125, float noundef 0x3FE9999980000000, float noundef %123, float noundef 0x3FD3333320000000, i16 noundef %105, i16 noundef %107, i16 noundef 350, float noundef %119, float noundef %118, i32 noundef 0) #5, !dbg !412
  %p32fix.1 = addrspacecast ptr addrspace(271) %10 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %11 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(112) %p32fix.1, ptr noundef align 16 dereferenceable(112) %p32fix.2, i64 112, i1 false), !dbg !413
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #4, !dbg !414
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #4, !dbg !414
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !414
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !414
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !414
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !414
  ret void, !dbg !415
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !416 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !421 dso_local void @List_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !425 dso_local ptr @EftGndDust_GetFreeList(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !428 dso_local void @EftGndDust_GetLightColors(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !438 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !441 dso_local float @Mathf_SinFast(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !442 dso_local float @Mathf_CosFast(float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !443 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !446 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !449 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !452 dso_local void @Vec3_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !455 dso_local ptr @EftGndDust_SpawnPieceEx(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i16 noundef, i16 noundef, i16 noundef, float noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustLand_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !460 {
    #dbg_value(ptr %0, !464, !DIExpression(), !466)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !467
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !468
    #dbg_value(ptr addrspace(271) %3, !465, !DIExpression(), !466)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !469
    #dbg_value(ptr %4, !470, !DIExpression(), !476)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 204, !dbg !478
  %6 = tail call ptr @List_GetHead(ptr noundef nonnull %5) #5, !dbg !479
    #dbg_value(ptr addrspace(271) poison, !475, !DIExpression(), !476)
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !476
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !480
  br i1 %8, label %26, label %9, !dbg !481

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 200
  br label %11, !dbg !481

11:                                               ; preds = %11, %9
  %12 = phi ptr addrspace(271) [ %7, %9 ], [ %24, %11 ]
  %13 = phi ptr [ %6, %9 ], [ %19, %11 ]
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 188, !dbg !482
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !484
  %16 = and i32 %15, -3, !dbg !485
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !486
  %17 = load ptr addrspace(271), ptr %10, align 8, !dbg !487
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !488
  %19 = tail call ptr @EftGndDust_MoveNode(ptr noundef nonnull %5, ptr noundef %18, ptr noundef %13) #5, !dbg !489
    #dbg_value(ptr addrspace(271) poison, !475, !DIExpression(), !476)
  %20 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !490
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 25268, !dbg !491
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !492
  %23 = add nsw i32 %22, -1, !dbg !493
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !494
  %24 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !476
    #dbg_value(ptr addrspace(271) %24, !475, !DIExpression(), !476)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !495
  br i1 %25, label %26, label %11, !dbg !496, !llvm.loop !497

26:                                               ; preds = %11, %1
  ret void, !dbg !500
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustLand_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !501 {
    #dbg_value(ptr %0, !503, !DIExpression(), !504)
  tail call void @BtlTask_SetDead(ptr noundef %0) #5, !dbg !505
  ret void, !dbg !506
}

; Function Attrs: noimplicitfloat
declare !dbg !507 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustLand_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !508 {
    #dbg_value(ptr %0, !510, !DIExpression(), !512)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !513
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !514
    #dbg_value(ptr addrspace(271) %3, !511, !DIExpression(), !512)
  %4 = tail call i32 @BtlScene_IsTimeStopped() #5, !dbg !515
  %5 = icmp eq i32 %4, 0, !dbg !517
  br i1 %5, label %6, label %17, !dbg !518

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !519
  %8 = load i8, ptr addrspace(271) %7, align 8, !dbg !519
  %9 = sext i8 %8 to i32, !dbg !521
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !522
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !523
  tail call void @BtlCharApi_GetPos(i32 noundef %9, ptr noundef %11) #5, !dbg !524
  %12 = load i8, ptr addrspace(271) %7, align 8, !dbg !525
  %13 = sext i8 %12 to i32, !dbg !526
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !527
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !528
  tail call void @BtlCharApi_GetDir(i32 noundef %13, ptr noundef %15) #5, !dbg !529
  tail call void @Vec3_Scale(ptr noundef %15, ptr noundef %15, float noundef -1.000000e+00) #5, !dbg !530
  tail call void @Vec3_Normalize(ptr noundef %15, ptr noundef %15) #5, !dbg !531
  %16 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !532
  tail call void @EftGndDust_UpdateParts(ptr noundef %16) #5, !dbg !533
  br label %17, !dbg !534

17:                                               ; preds = %6, %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 204, !dbg !535
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !537
  %20 = tail call ptr @List_GetHead(ptr noundef %19) #5, !dbg !538
  %21 = icmp eq ptr %20, null, !dbg !539
  br i1 %21, label %35, label %22, !dbg !540

22:                                               ; preds = %17
  %23 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !541
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 25264, !dbg !543
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 16, !dbg !543
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !541
  %27 = tail call i64 @EftGndDust_GetTex(ptr noundef %26, i32 noundef 0) #5, !dbg !544
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 184, !dbg !545
  store i64 %27, ptr addrspace(271) %28, align 8, !dbg !546
  %29 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !547
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 25264, !dbg !548
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 16, !dbg !548
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !547
  %33 = tail call i64 @EftGndDust_GetTex(ptr noundef %32, i32 noundef 2) #5, !dbg !549
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !550
  store i64 %33, ptr addrspace(271) %34, align 16, !dbg !551
  br label %36, !dbg !552

35:                                               ; preds = %17
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #5, !dbg !553
  br label %36

36:                                               ; preds = %35, %22
  ret void, !dbg !555
}

; Function Attrs: noimplicitfloat
declare !dbg !556 dso_local i32 @BtlScene_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !557 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !560 dso_local void @BtlCharApi_GetDir(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !561 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !562 dso_local void @EftGndDust_UpdateParts(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !563 dso_local ptr @List_GetHead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !567 dso_local i64 @EftGndDust_GetTex(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustLand_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !579 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !590
    #dbg_assign(i1 poison, !584, !DIExpression(), !590, ptr %2, !DIExpression(), !591)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !592
    #dbg_assign(i1 poison, !585, !DIExpression(), !592, ptr %3, !DIExpression(), !591)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !593
    #dbg_assign(i1 poison, !586, !DIExpression(), !593, ptr %4, !DIExpression(), !591)
    #dbg_value(ptr %0, !581, !DIExpression(), !591)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !594
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !595
    #dbg_value(ptr addrspace(271) %6, !582, !DIExpression(), !591)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 204, !dbg !596
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !597
  %9 = tail call ptr @List_GetHead(ptr noundef %8) #5, !dbg !598
    #dbg_value(ptr addrspace(271) poison, !583, !DIExpression(), !591)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !599
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !600
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !601
  tail call void @Vu0Cur_Push() #5, !dbg !602
  %10 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !603
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 320, !dbg !604
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !605
  tail call void @Vu0Cur_LoadMtx(ptr noundef %12) #5, !dbg !606
  %13 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !591
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !607
  br i1 %14, label %83, label %15, !dbg !608

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 76
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 58
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96
  br label %19, !dbg !608

19:                                               ; preds = %15, %42
  %20 = phi ptr addrspace(271) [ %13, %15 ], [ %81, %42 ]
  %21 = phi ptr [ %9, %15 ], [ %80, %42 ]
    #dbg_value(i32 0, !587, !DIExpression(), !591)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 188, !dbg !609
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !609
  %24 = and i32 %23, 64, !dbg !612
  %25 = icmp eq i32 %24, 0, !dbg !613
  %26 = lshr exact i32 %24, 6, !dbg !614
    #dbg_value(i32 %26, !587, !DIExpression(), !591)
    #dbg_value(float 1.000000e+00, !588, !DIExpression(), !591)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !615
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !616
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !617
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !618
  call void @Vec3_Add(ptr noundef nonnull %3, ptr noundef %28, ptr noundef %30) #5, !dbg !619
  br i1 %25, label %42, label %31, !dbg !620

31:                                               ; preds = %19
  %32 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !622
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 544, !dbg !624
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !625
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef %34) #5, !dbg !626
  %35 = call float @Vec3_LengthSq(ptr noundef nonnull %4) #5, !dbg !627
    #dbg_value(float %35, !589, !DIExpression(), !591)
  %36 = fadd float %35, -6.400000e+03, !dbg !628
  %37 = fdiv float %36, 1.610000e+04, !dbg !629
    #dbg_value(float %37, !588, !DIExpression(), !591)
  %38 = fcmp ogt float %35, 2.250000e+04, !dbg !630
  %39 = select i1 %38, float 1.000000e+00, float %37, !dbg !632
    #dbg_value(float %39, !588, !DIExpression(), !591)
  %40 = fcmp olt float %35, 6.400000e+03, !dbg !633
  br i1 %40, label %41, label %42, !dbg !635

41:                                               ; preds = %31
    #dbg_value(float 0.000000e+00, !588, !DIExpression(), !591)
  br label %42, !dbg !636

42:                                               ; preds = %31, %41, %19
  %43 = phi i32 [ 192, %41 ], [ 192, %31 ], [ 184, %19 ], !dbg !638
  %44 = phi float [ 0.000000e+00, %41 ], [ %39, %31 ], [ 1.000000e+00, %19 ], !dbg !638
    #dbg_value(float %44, !588, !DIExpression(), !591)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !639
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !640
  %47 = load float, ptr addrspace(271) %16, align 4, !dbg !641
  %48 = fmul float %46, %47, !dbg !642
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 68, !dbg !643
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !643
  %51 = fmul float %47, %50, !dbg !644
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 72, !dbg !645
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !645
  %54 = fmul float %47, %53, !dbg !646
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 76, !dbg !647
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !647
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 180, !dbg !648
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !648
  %59 = fmul float %56, %58, !dbg !649
  %60 = fmul float %44, %59, !dbg !650
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %48, float noundef %51, float noundef %54, float noundef %60) #5, !dbg !651
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 48, !dbg !652
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !653
  %63 = load i8, ptr addrspace(271) %17, align 2, !dbg !654
  %64 = sext i8 %63 to i32, !dbg !655
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %43, !dbg !656
  %66 = load i64, ptr addrspace(271) %65, align 8, !dbg !657
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 160, !dbg !658
  %68 = load i16, ptr addrspace(271) %67, align 4, !dbg !658
  %69 = sitofp i16 %68 to float, !dbg !659
  %70 = load float, ptr addrspace(271) %18, align 16, !dbg !660
  %71 = fmul float %70, %69, !dbg !661
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 96, !dbg !662
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !663
  %74 = fmul float %71, %73, !dbg !664
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 100, !dbg !665
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !665
  %77 = fmul float %71, %76, !dbg !666
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 164, !dbg !667
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !667
  call void @EftGndDust_DrawPiece(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %62, i32 noundef %64, i64 noundef %66, i32 noundef %26, float noundef %74, float noundef %77, float noundef %79) #5, !dbg !668
  %80 = call ptr @List_GetNext(ptr noundef %21) #5, !dbg !669
    #dbg_value(ptr addrspace(271) poison, !583, !DIExpression(), !591)
  %81 = addrspacecast ptr %80 to ptr addrspace(271), !dbg !591
    #dbg_value(ptr addrspace(271) %81, !583, !DIExpression(), !591)
  %82 = icmp eq ptr addrspace(271) %81, null, !dbg !670
  br i1 %82, label %83, label %19, !dbg !671, !llvm.loop !672

83:                                               ; preds = %42, %1
  call void @Vu0Cur_Pop() #5, !dbg !675
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !676
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !676
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !676
  ret void, !dbg !677
}

; Function Attrs: noimplicitfloat
declare !dbg !678 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !681 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !691 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !692 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local float @Vec3_LengthSq(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local void @EftGndDust_DrawPiece(ptr noundef, ptr noundef, ptr noundef, i32 noundef, i64 noundef, i32 noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !703 dso_local ptr @EftGndDust_MoveNode(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!69, !70, !71, !72, !73, !74, !75}
!llvm.ident = !{!76}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_z_b.c", directory: "/src")
!2 = !{!3, !13, !15, !26}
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
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZCol", file: !17, line: 150, baseType: !18)
!17 = !DIFile(filename: "include/battle/eft_z.h", directory: "/src")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZCol", file: !17, line: 148, size: 32, elements: !19)
!19 = !{!20}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !18, file: !17, line: 149, baseType: !21, size: 32)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 32, elements: !24)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !14, line: 14, baseType: !23)
!23 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !{!25}
!25 = !DISubrange(count: 4)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustPart", file: !17, line: 211, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustPart", file: !17, line: 185, size: 1536, elements: !29)
!29 = !{!30, !38, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !28, file: !17, line: 186, baseType: !31, size: 64)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !32, line: 10, baseType: !33)
!32 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!33 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !32, line: 7, size: 64, elements: !34)
!34 = !{!35, !37}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !33, file: !32, line: 8, baseType: !36, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !33, file: !32, line: 9, baseType: !36, size: 32, offset: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !28, file: !17, line: 187, baseType: !39, size: 64, offset: 64)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 64, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 8)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !28, file: !17, line: 188, baseType: !4, size: 128, offset: 128)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !28, file: !17, line: 189, baseType: !4, size: 128, offset: 256)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !28, file: !17, line: 190, baseType: !4, size: 128, offset: 384)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !28, file: !17, line: 191, baseType: !4, size: 128, offset: 512)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !28, file: !17, line: 192, baseType: !4, size: 128, offset: 640)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !28, file: !17, line: 193, baseType: !4, size: 128, offset: 768)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !28, file: !17, line: 194, baseType: !4, size: 128, offset: 896)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !28, file: !17, line: 195, baseType: !4, size: 128, offset: 1024)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !28, file: !17, line: 196, baseType: !21, size: 32, offset: 1152)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !28, file: !17, line: 197, baseType: !21, size: 32, offset: 1184)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !28, file: !17, line: 198, baseType: !53, size: 16, offset: 1216)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !14, line: 15, baseType: !54)
!54 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMax", scope: !28, file: !17, line: 199, baseType: !53, size: 16, offset: 1232)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "fadeLen", scope: !28, file: !17, line: 200, baseType: !53, size: 16, offset: 1248)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !28, file: !17, line: 201, baseType: !53, size: 16, offset: 1264)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !28, file: !17, line: 202, baseType: !53, size: 16, offset: 1280)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unkA2", scope: !28, file: !17, line: 203, baseType: !53, size: 16, offset: 1296)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !28, file: !17, line: 204, baseType: !13, size: 32, offset: 1312)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !28, file: !17, line: 205, baseType: !13, size: 32, offset: 1344)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !28, file: !17, line: 206, baseType: !13, size: 32, offset: 1376)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !28, file: !17, line: 207, baseType: !13, size: 32, offset: 1408)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !28, file: !17, line: 208, baseType: !13, size: 32, offset: 1440)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "growDamp", scope: !28, file: !17, line: 209, baseType: !13, size: 32, offset: 1472)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !28, file: !17, line: 210, baseType: !67, size: 32, offset: 1504)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !14, line: 17, baseType: !68)
!68 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!69 = !{i32 7, !"Dwarf Version", i32 4}
!70 = !{i32 2, !"Debug Info Version", i32 3}
!71 = !{i32 1, !"wchar_size", i32 2}
!72 = !{i32 8, !"PIC Level", i32 2}
!73 = !{i32 7, !"uwtable", i32 2}
!74 = !{i32 1, !"MaxTLSAlign", i32 65536}
!75 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!76 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!77 = distinct !DISubprogram(name: "EftGndDustLand_Init", scope: !78, file: !78, line: 26, type: !79, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !98, keyInstructions: true)
!78 = !DIFile(filename: "src/battle/eft_z_b.c", directory: "/src")
!79 = !DISubroutineType(types: !80)
!80 = !{null, !81, !97}
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 64)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZTask", file: !17, line: 41, baseType: !83)
!83 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZTask", file: !17, line: 36, size: 480, elements: !84)
!84 = !{!85, !89, !92, !96}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !83, file: !17, line: 37, baseType: !86, size: 320)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 320, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 40)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !83, file: !17, line: 38, baseType: !90, size: 32, offset: 320)
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !83, file: !17, line: 39, baseType: !93, size: 96, offset: 352)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 12)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !83, file: !17, line: 40, baseType: !91, size: 32, offset: 448)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!98 = !{!99, !100, !101, !172, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !189, !191, !192, !193, !194, !196, !198, !199, !200, !201, !204, !206, !207, !208, !209, !210, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !225, !226, !227, !228, !229, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246}
!99 = !DILocalVariable(name: "task", arg: 1, scope: !77, file: !78, line: 26, type: !81)
!100 = !DILocalVariable(name: "param", arg: 2, scope: !77, file: !78, line: 26, type: !97)
!101 = !DILocalVariable(name: "w", scope: !77, file: !78, line: 27, type: !102)
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustEmit", file: !17, line: 232, baseType: !104)
!104 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustEmit", file: !17, line: 218, size: 1792, elements: !105)
!105 = !{!106, !146, !147, !148, !149, !150, !151, !152, !153, !156, !157, !170, !171}
!106 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !104, file: !17, line: 219, baseType: !107, size: 896)
!107 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustArg", file: !17, line: 176, baseType: !108)
!108 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustArg", file: !17, line: 153, size: 896, elements: !109)
!109 = !{!110, !123, !124, !125, !126, !127, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !108, file: !17, line: 154, baseType: !111, size: 128, align: 128)
!111 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZVec", file: !17, line: 33, baseType: !112)
!112 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftZVec", file: !17, line: 25, size: 128, align: 128, elements: !113)
!113 = !{!114, !116}
!114 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !112, file: !17, line: 26, baseType: !115, size: 128)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 128, elements: !24)
!116 = !DIDerivedType(tag: DW_TAG_member, scope: !112, file: !17, line: 27, baseType: !117, size: 128)
!117 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !112, file: !17, line: 27, size: 128, elements: !118)
!118 = !{!119, !120, !121, !122}
!119 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !117, file: !17, line: 28, baseType: !13, size: 32)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !117, file: !17, line: 29, baseType: !13, size: 32, offset: 32)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !117, file: !17, line: 30, baseType: !13, size: 32, offset: 64)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !117, file: !17, line: 31, baseType: !13, size: 32, offset: 96)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !108, file: !17, line: 155, baseType: !111, size: 128, align: 128, offset: 128)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !108, file: !17, line: 156, baseType: !111, size: 128, align: 128, offset: 256)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !108, file: !17, line: 157, baseType: !21, size: 32, offset: 384)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !108, file: !17, line: 158, baseType: !21, size: 32, offset: 416)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !108, file: !17, line: 159, baseType: !128, size: 8, offset: 448)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !14, line: 13, baseType: !129)
!129 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !108, file: !17, line: 160, baseType: !128, size: 8, offset: 456)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !108, file: !17, line: 161, baseType: !128, size: 8, offset: 464)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !108, file: !17, line: 162, baseType: !128, size: 8, offset: 472)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !108, file: !17, line: 163, baseType: !53, size: 16, offset: 480)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !108, file: !17, line: 164, baseType: !53, size: 16, offset: 496)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !108, file: !17, line: 165, baseType: !53, size: 16, offset: 512)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !108, file: !17, line: 166, baseType: !53, size: 16, offset: 528)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "rMin", scope: !108, file: !17, line: 167, baseType: !53, size: 16, offset: 544)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "rMax", scope: !108, file: !17, line: 168, baseType: !53, size: 16, offset: 560)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !108, file: !17, line: 169, baseType: !13, size: 32, offset: 576)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "bright", scope: !108, file: !17, line: 170, baseType: !13, size: 32, offset: 608)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !108, file: !17, line: 171, baseType: !13, size: 32, offset: 640)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !108, file: !17, line: 172, baseType: !13, size: 32, offset: 672)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !108, file: !17, line: 173, baseType: !13, size: 32, offset: 704)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !108, file: !17, line: 174, baseType: !13, size: 32, offset: 736)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !108, file: !17, line: 175, baseType: !13, size: 32, offset: 768)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "tick", scope: !104, file: !17, line: 220, baseType: !67, size: 32, offset: 896)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk74", scope: !104, file: !17, line: 221, baseType: !93, size: 96, offset: 928)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !104, file: !17, line: 222, baseType: !4, size: 128, offset: 1024)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !104, file: !17, line: 223, baseType: !4, size: 128, offset: 1152)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !104, file: !17, line: 224, baseType: !4, size: 128, offset: 1280)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "partFlags", scope: !104, file: !17, line: 225, baseType: !67, size: 32, offset: 1408)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !104, file: !17, line: 226, baseType: !67, size: 32, offset: 1440)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !104, file: !17, line: 227, baseType: !154, size: 64, offset: 1472)
!154 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !14, line: 20, baseType: !155)
!155 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "texFar", scope: !104, file: !17, line: 228, baseType: !154, size: 64, offset: 1536)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !104, file: !17, line: 229, baseType: !158, size: 32, offset: 1600)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !32, line: 20, baseType: !160)
!160 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !32, line: 16, size: 96, elements: !161)
!161 = !{!162, !164, !165}
!162 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !160, file: !32, line: 17, baseType: !163, size: 32)
!163 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !160, file: !32, line: 18, baseType: !163, size: 32, offset: 32)
!165 = !DIDerivedType(tag: DW_TAG_member, scope: !160, file: !32, line: 19, baseType: !166, size: 32, offset: 64)
!166 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !160, file: !32, line: 19, size: 32, elements: !167)
!167 = !{!168, !169}
!168 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !166, file: !32, line: 19, baseType: !67, size: 32)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !166, file: !32, line: 19, baseType: !163, size: 32)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !104, file: !17, line: 230, baseType: !159, size: 96, offset: 1632)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !104, file: !17, line: 231, baseType: !39, size: 64, offset: 1728)
!172 = !DILocalVariable(name: "arg", scope: !77, file: !78, line: 28, type: !173)
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !107, size: 32)
!174 = !DILocalVariable(name: "pos", scope: !77, file: !78, line: 29, type: !4)
!175 = !DILocalVariable(name: "dir", scope: !77, file: !78, line: 30, type: !4)
!176 = !DILocalVariable(name: "v", scope: !77, file: !78, line: 31, type: !4)
!177 = !DILocalVariable(name: "off", scope: !77, file: !78, line: 32, type: !4)
!178 = !DILocalVariable(name: "colA", scope: !77, file: !78, line: 33, type: !16, align: 128)
!179 = !DILocalVariable(name: "colB", scope: !77, file: !78, line: 34, type: !16, align: 128)
!180 = !DILocalVariable(name: "i", scope: !77, file: !78, line: 35, type: !67)
!181 = !DILocalVariable(name: "life", scope: !77, file: !78, line: 36, type: !67)
!182 = !DILocalVariable(name: "fade", scope: !77, file: !78, line: 37, type: !67)
!183 = !DILocalVariable(name: "start", scope: !77, file: !78, line: 38, type: !13)
!184 = !DILocalVariable(name: "step", scope: !77, file: !78, line: 39, type: !13)
!185 = !DILocalVariable(name: "ang", scope: !77, file: !78, line: 40, type: !13)
!186 = !DILocalVariable(name: "s", scope: !187, file: !78, line: 65, type: !13)
!187 = distinct !DILexicalBlock(scope: !188, file: !78, line: 64, column: 29)
!188 = distinct !DILexicalBlock(scope: !77, file: !78, line: 64, column: 5)
!189 = !DILocalVariable(name: "__r2l1", scope: !190, file: !78, line: 69, type: !9)
!190 = distinct !DILexicalBlock(scope: !187, file: !78, line: 69, column: 10)
!191 = !DILocalVariable(name: "__r2l2", scope: !190, file: !78, line: 69, type: !13)
!192 = !DILocalVariable(name: "__r2l3", scope: !190, file: !78, line: 69, type: !9)
!193 = !DILocalVariable(name: "__r2l4", scope: !190, file: !78, line: 69, type: !13)
!194 = !DILocalVariable(name: "__r2l5", scope: !190, file: !78, line: 69, type: !195)
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!196 = !DILocalVariable(name: "__r2l6", scope: !197, file: !78, line: 73, type: !9)
!197 = distinct !DILexicalBlock(scope: !187, file: !78, line: 73, column: 10)
!198 = !DILocalVariable(name: "__r2l7", scope: !197, file: !78, line: 73, type: !195)
!199 = !DILocalVariable(name: "__r2l8", scope: !197, file: !78, line: 73, type: !3)
!200 = !DILocalVariable(name: "__r2l9", scope: !197, file: !78, line: 73, type: !195)
!201 = !DILocalVariable(name: "s", scope: !202, file: !78, line: 80, type: !13)
!202 = distinct !DILexicalBlock(scope: !203, file: !78, line: 79, column: 29)
!203 = distinct !DILexicalBlock(scope: !77, file: !78, line: 79, column: 5)
!204 = !DILocalVariable(name: "__r2l10", scope: !205, file: !78, line: 84, type: !9)
!205 = distinct !DILexicalBlock(scope: !202, file: !78, line: 84, column: 10)
!206 = !DILocalVariable(name: "__r2l11", scope: !205, file: !78, line: 84, type: !13)
!207 = !DILocalVariable(name: "__r2l12", scope: !205, file: !78, line: 84, type: !9)
!208 = !DILocalVariable(name: "__r2l13", scope: !205, file: !78, line: 84, type: !13)
!209 = !DILocalVariable(name: "__r2l14", scope: !205, file: !78, line: 84, type: !195)
!210 = !DILocalVariable(name: "__r2l15", scope: !211, file: !78, line: 91, type: !9)
!211 = distinct !DILexicalBlock(scope: !202, file: !78, line: 91, column: 10)
!212 = !DILocalVariable(name: "__r2l16", scope: !211, file: !78, line: 91, type: !9)
!213 = !DILocalVariable(name: "__r2l17", scope: !211, file: !78, line: 91, type: !13)
!214 = !DILocalVariable(name: "__r2l18", scope: !211, file: !78, line: 91, type: !13)
!215 = !DILocalVariable(name: "__r2l19", scope: !211, file: !78, line: 91, type: !9)
!216 = !DILocalVariable(name: "__r2l20", scope: !211, file: !78, line: 91, type: !9)
!217 = !DILocalVariable(name: "__r2l21", scope: !211, file: !78, line: 91, type: !9)
!218 = !DILocalVariable(name: "__r2l22", scope: !211, file: !78, line: 91, type: !9)
!219 = !DILocalVariable(name: "__r2l23", scope: !211, file: !78, line: 91, type: !9)
!220 = !DILocalVariable(name: "__r2l24", scope: !211, file: !78, line: 91, type: !9)
!221 = !DILocalVariable(name: "__r2l25", scope: !211, file: !78, line: 91, type: !9)
!222 = !DILocalVariable(name: "__r2l26", scope: !211, file: !78, line: 91, type: !9)
!223 = !DILocalVariable(name: "__r2l27", scope: !211, file: !78, line: 91, type: !224)
!224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!225 = !DILocalVariable(name: "__r2l28", scope: !211, file: !78, line: 91, type: !224)
!226 = !DILocalVariable(name: "__r2l29", scope: !211, file: !78, line: 91, type: !195)
!227 = !DILocalVariable(name: "__r2l30", scope: !211, file: !78, line: 91, type: !195)
!228 = !DILocalVariable(name: "__r2l31", scope: !211, file: !78, line: 91, type: !102)
!229 = !DILocalVariable(name: "__r2l32", scope: !230, file: !78, line: 93, type: !9)
!230 = distinct !DILexicalBlock(scope: !77, file: !78, line: 93, column: 6)
!231 = !DILocalVariable(name: "__r2l33", scope: !230, file: !78, line: 93, type: !9)
!232 = !DILocalVariable(name: "__r2l34", scope: !230, file: !78, line: 93, type: !13)
!233 = !DILocalVariable(name: "__r2l35", scope: !230, file: !78, line: 93, type: !13)
!234 = !DILocalVariable(name: "__r2l36", scope: !230, file: !78, line: 93, type: !9)
!235 = !DILocalVariable(name: "__r2l37", scope: !230, file: !78, line: 93, type: !9)
!236 = !DILocalVariable(name: "__r2l38", scope: !230, file: !78, line: 93, type: !9)
!237 = !DILocalVariable(name: "__r2l39", scope: !230, file: !78, line: 93, type: !9)
!238 = !DILocalVariable(name: "__r2l40", scope: !230, file: !78, line: 93, type: !9)
!239 = !DILocalVariable(name: "__r2l41", scope: !230, file: !78, line: 93, type: !9)
!240 = !DILocalVariable(name: "__r2l42", scope: !230, file: !78, line: 93, type: !9)
!241 = !DILocalVariable(name: "__r2l43", scope: !230, file: !78, line: 93, type: !9)
!242 = !DILocalVariable(name: "__r2l44", scope: !230, file: !78, line: 93, type: !224)
!243 = !DILocalVariable(name: "__r2l45", scope: !230, file: !78, line: 93, type: !224)
!244 = !DILocalVariable(name: "__r2l46", scope: !230, file: !78, line: 93, type: !3)
!245 = !DILocalVariable(name: "__r2l47", scope: !230, file: !78, line: 93, type: !3)
!246 = !DILocalVariable(name: "__r2l48", scope: !230, file: !78, line: 93, type: !102)
!247 = distinct !DIAssignID()
!248 = !DILocation(line: 0, scope: !77)
!249 = distinct !DIAssignID()
!250 = distinct !DIAssignID()
!251 = distinct !DIAssignID()
!252 = distinct !DIAssignID()
!253 = distinct !DIAssignID()
!254 = !DILocation(line: 27, column: 47, scope: !77)
!255 = !DILocation(line: 27, column: 47, scope: !77, atomGroup: 1, atomRank: 2)
!256 = !DILocation(line: 28, column: 42, scope: !77, atomGroup: 2, atomRank: 2)
!257 = !DILocation(line: 29, column: 5, scope: !77)
!258 = !DILocation(line: 30, column: 5, scope: !77)
!259 = !DILocation(line: 31, column: 5, scope: !77)
!260 = !DILocation(line: 32, column: 5, scope: !77)
!261 = !DILocation(line: 33, column: 5, scope: !77)
!262 = !DILocation(line: 34, column: 5, scope: !77)
!263 = !DILocation(line: 42, column: 12, scope: !77)
!264 = !DILocation(line: 42, column: 5, scope: !77)
!265 = !DILocation(line: 43, column: 19, scope: !77)
!266 = !DILocation(line: 43, column: 15, scope: !77)
!267 = !DILocation(line: 43, column: 5, scope: !77)
!268 = !DILocation(line: 44, column: 43, scope: !77)
!269 = !DILocation(line: 44, column: 38, scope: !77)
!270 = !DILocation(line: 44, column: 15, scope: !77, atomGroup: 4, atomRank: 3)
!271 = !DILocation(line: 44, column: 15, scope: !77, atomGroup: 4, atomRank: 2)
!272 = !DILocation(line: 44, column: 8, scope: !77)
!273 = !DILocation(line: 44, column: 13, scope: !77, atomGroup: 4, atomRank: 1)
!274 = !DILocation(line: 45, column: 36, scope: !77)
!275 = !DILocation(line: 45, column: 31, scope: !77)
!276 = !DILocation(line: 45, column: 47, scope: !77)
!277 = !DILocation(line: 45, column: 42, scope: !77)
!278 = !DILocation(line: 45, column: 5, scope: !77)
!279 = !DILocation(line: 46, column: 46, scope: !77)
!280 = !DILocation(line: 46, column: 14, scope: !77)
!281 = !DILocation(line: 46, column: 5, scope: !77)
!282 = !DILocation(line: 47, column: 15, scope: !77, atomGroup: 5, atomRank: 1)
!283 = !DILocation(line: 48, column: 10, scope: !77)
!284 = !DILocation(line: 48, column: 14, scope: !77, atomGroup: 6, atomRank: 1)
!285 = !DILocation(line: 49, column: 10, scope: !77)
!286 = !DILocation(line: 49, column: 15, scope: !77, atomGroup: 7, atomRank: 1)
!287 = !DILocation(line: 50, column: 10, scope: !77)
!288 = !DILocation(line: 50, column: 15, scope: !77, atomGroup: 8, atomRank: 1)
!289 = !DILocation(line: 51, column: 10, scope: !77)
!290 = !DILocation(line: 51, column: 15, scope: !77, atomGroup: 9, atomRank: 1)
!291 = !DILocation(line: 52, column: 10, scope: !77)
!292 = !DILocation(line: 52, column: 15, scope: !77, atomGroup: 10, atomRank: 1)
!293 = !DILocation(line: 53, column: 10, scope: !77)
!294 = !DILocation(line: 53, column: 16, scope: !77, atomGroup: 11, atomRank: 1)
!295 = !DILocation(line: 54, column: 10, scope: !77)
!296 = !DILocation(line: 54, column: 15, scope: !77, atomGroup: 12, atomRank: 1)
!297 = !DILocation(line: 55, column: 10, scope: !77)
!298 = !DILocation(line: 55, column: 15, scope: !77, atomGroup: 13, atomRank: 1)
!299 = !DILocation(line: 56, column: 10, scope: !77)
!300 = !DILocation(line: 56, column: 15, scope: !77, atomGroup: 14, atomRank: 1)
!301 = !DILocation(line: 57, column: 10, scope: !77)
!302 = !DILocation(line: 57, column: 16, scope: !77, atomGroup: 15, atomRank: 1)
!303 = !DILocation(line: 58, column: 10, scope: !77)
!304 = !DILocation(line: 58, column: 16, scope: !77, atomGroup: 16, atomRank: 1)
!305 = !DILocation(line: 59, column: 10, scope: !77)
!306 = !DILocation(line: 59, column: 15, scope: !77, atomGroup: 17, atomRank: 1)
!307 = !DILocation(line: 60, column: 10, scope: !77)
!308 = !DILocation(line: 60, column: 16, scope: !77, atomGroup: 18, atomRank: 1)
!309 = !DILocation(line: 61, column: 19, scope: !77)
!310 = !DILocation(line: 61, column: 14, scope: !77)
!311 = !DILocation(line: 61, column: 31, scope: !77)
!312 = !DILocation(line: 61, column: 46, scope: !77, atomGroup: 19, atomRank: 2)
!313 = !DILocation(line: 62, column: 12, scope: !77, atomGroup: 20, atomRank: 1)
!314 = distinct !DIAssignID()
!315 = !DILocation(line: 63, column: 12, scope: !77, atomGroup: 21, atomRank: 1)
!316 = distinct !DIAssignID()
!317 = !DILocation(line: 64, column: 5, scope: !77, atomGroup: 92, atomRank: 1)
!318 = !DILocation(line: 67, column: 48, scope: !187)
!319 = !DILocation(line: 67, column: 46, scope: !187)
!320 = !DILocation(line: 67, column: 39, scope: !187)
!321 = !DILocation(line: 67, column: 15, scope: !187, atomGroup: 25, atomRank: 2)
!322 = !DILocation(line: 68, column: 13, scope: !187, atomGroup: 26, atomRank: 2)
!323 = !DILocation(line: 0, scope: !187)
!324 = !DILocation(line: 0, scope: !190)
!325 = !DILocation(line: 69, column: 72, scope: !190, atomGroup: 28, atomRank: 2)
!326 = !DILocation(line: 69, column: 179, scope: !190)
!327 = !DILocation(line: 70, column: 9, scope: !187)
!328 = !DILocation(line: 71, column: 9, scope: !187)
!329 = !DILocation(line: 72, column: 9, scope: !187)
!330 = !DILocation(line: 73, column: 40, scope: !197)
!331 = !DILocation(line: 73, column: 35, scope: !197)
!332 = !DILocation(line: 73, column: 52, scope: !197)
!333 = !DILocation(line: 73, column: 67, scope: !197)
!334 = !DILocation(line: 73, column: 83, scope: !197, atomGroup: 32, atomRank: 2)
!335 = !DILocation(line: 0, scope: !197)
!336 = !DILocation(line: 73, column: 219, scope: !197)
!337 = !DILocation(line: 75, column: 42, scope: !187)
!338 = !DILocation(line: 75, column: 58, scope: !187)
!339 = !DILocation(line: 74, column: 9, scope: !187)
!340 = !DILocation(line: 64, column: 25, scope: !188, atomGroup: 36, atomRank: 2)
!341 = !DILocation(line: 64, column: 19, scope: !188, atomGroup: 23, atomRank: 1)
!342 = !DILocation(line: 64, column: 5, scope: !77, atomGroup: 24, atomRank: 1)
!343 = distinct !{!343, !344, !345}
!344 = !DILocation(line: 64, column: 5, scope: !77)
!345 = !DILocation(line: 76, column: 5, scope: !77)
!346 = !DILocation(line: 77, column: 19, scope: !77)
!347 = !DILocation(line: 77, column: 14, scope: !77)
!348 = !DILocation(line: 77, column: 31, scope: !77)
!349 = !DILocation(line: 77, column: 46, scope: !77, atomGroup: 38, atomRank: 2)
!350 = !DILocation(line: 79, column: 5, scope: !77, atomGroup: 94, atomRank: 1)
!351 = !DILocation(line: 82, column: 48, scope: !202)
!352 = !DILocation(line: 82, column: 46, scope: !202)
!353 = !DILocation(line: 82, column: 39, scope: !202)
!354 = !DILocation(line: 82, column: 15, scope: !202, atomGroup: 43, atomRank: 2)
!355 = !DILocation(line: 83, column: 13, scope: !202, atomGroup: 44, atomRank: 2)
!356 = !DILocation(line: 0, scope: !202)
!357 = !DILocation(line: 0, scope: !205)
!358 = !DILocation(line: 84, column: 74, scope: !205, atomGroup: 46, atomRank: 2)
!359 = !DILocation(line: 84, column: 184, scope: !205)
!360 = !DILocation(line: 85, column: 9, scope: !202)
!361 = !DILocation(line: 86, column: 9, scope: !202)
!362 = !DILocation(line: 87, column: 9, scope: !202)
!363 = !DILocation(line: 88, column: 15, scope: !202)
!364 = !DILocation(line: 88, column: 15, scope: !202, atomGroup: 50, atomRank: 2)
!365 = !DILocation(line: 88, column: 15, scope: !202, atomGroup: 50, atomRank: 1)
!366 = distinct !DIAssignID()
!367 = !DILocation(line: 89, column: 21, scope: !202)
!368 = !DILocation(line: 89, column: 28, scope: !202)
!369 = !DILocation(line: 89, column: 40, scope: !202)
!370 = !DILocation(line: 90, column: 21, scope: !202)
!371 = !DILocation(line: 90, column: 28, scope: !202)
!372 = !DILocation(line: 90, column: 40, scope: !202)
!373 = !DILocation(line: 91, column: 42, scope: !211)
!374 = !DILocation(line: 91, column: 37, scope: !211)
!375 = !DILocation(line: 91, column: 54, scope: !211)
!376 = !DILocation(line: 91, column: 69, scope: !211)
!377 = !DILocation(line: 91, column: 85, scope: !211)
!378 = !DILocation(line: 91, column: 109, scope: !211)
!379 = !DILocation(line: 91, column: 102, scope: !211, atomGroup: 53, atomRank: 2)
!380 = !DILocation(line: 0, scope: !211)
!381 = !DILocation(line: 91, column: 151, scope: !211, atomGroup: 54, atomRank: 2)
!382 = !DILocation(line: 91, column: 307, scope: !211)
!383 = !DILocation(line: 91, column: 302, scope: !211)
!384 = !DILocation(line: 91, column: 319, scope: !211)
!385 = !DILocation(line: 91, column: 334, scope: !211, atomGroup: 58, atomRank: 2)
!386 = !DILocation(line: 91, column: 419, scope: !211)
!387 = !DILocation(line: 91, column: 425, scope: !211, atomGroup: 60, atomRank: 2)
!388 = !DILocation(line: 91, column: 882, scope: !211)
!389 = !DILocation(line: 91, column: 891, scope: !211)
!390 = !DILocation(line: 91, column: 742, scope: !211)
!391 = !DILocation(line: 79, column: 25, scope: !203, atomGroup: 70, atomRank: 2)
!392 = !DILocation(line: 79, column: 19, scope: !203, atomGroup: 41, atomRank: 1)
!393 = !DILocation(line: 79, column: 5, scope: !77, atomGroup: 42, atomRank: 1)
!394 = distinct !{!394, !395, !396}
!395 = !DILocation(line: 79, column: 5, scope: !77)
!396 = !DILocation(line: 92, column: 5, scope: !77)
!397 = !DILocation(line: 93, column: 38, scope: !230)
!398 = !DILocation(line: 93, column: 33, scope: !230)
!399 = !DILocation(line: 93, column: 50, scope: !230)
!400 = !DILocation(line: 93, column: 65, scope: !230)
!401 = !DILocation(line: 93, column: 81, scope: !230)
!402 = !DILocation(line: 93, column: 105, scope: !230)
!403 = !DILocation(line: 93, column: 98, scope: !230, atomGroup: 72, atomRank: 2)
!404 = !DILocation(line: 0, scope: !230)
!405 = !DILocation(line: 93, column: 147, scope: !230, atomGroup: 73, atomRank: 2)
!406 = !DILocation(line: 93, column: 303, scope: !230)
!407 = !DILocation(line: 93, column: 298, scope: !230)
!408 = !DILocation(line: 93, column: 315, scope: !230)
!409 = !DILocation(line: 93, column: 330, scope: !230, atomGroup: 77, atomRank: 2)
!410 = !DILocation(line: 93, column: 415, scope: !230)
!411 = !DILocation(line: 93, column: 421, scope: !230, atomGroup: 79, atomRank: 2)
!412 = !DILocation(line: 93, column: 804, scope: !230)
!413 = !DILocation(line: 94, column: 14, scope: !77, atomGroup: 89, atomRank: 1)
!414 = !DILocation(line: 95, column: 1, scope: !77)
!415 = !DILocation(line: 95, column: 1, scope: !77, atomGroup: 90, atomRank: 1)
!416 = !DISubprogram(name: "memset", scope: !17, file: !17, line: 348, type: !417, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!417 = !DISubroutineType(types: !418)
!418 = !{!97, !97, !67, !419}
!419 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !14, line: 18, baseType: !420)
!420 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!421 = !DISubprogram(name: "List_Init", scope: !32, file: !32, line: 37, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!422 = !DISubroutineType(types: !423)
!423 = !{null, !424}
!424 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 64)
!425 = !DISubprogram(name: "EftGndDust_GetFreeList", scope: !17, file: !17, line: 318, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!426 = !DISubroutineType(types: !427)
!427 = !{!424, !67}
!428 = !DISubprogram(name: "EftGndDust_GetLightColors", scope: !17, file: !17, line: 406, type: !429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!429 = !DISubroutineType(types: !430)
!430 = !{null, !431, !431}
!431 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!432 = !DISubprogram(name: "Vec4_Set", scope: !17, file: !17, line: 352, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = !DISubroutineType(types: !434)
!434 = !{null, !195, !13, !13, !13, !13}
!435 = !DISubprogram(name: "Port_Rand", scope: !17, file: !17, line: 347, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = !DISubroutineType(types: !437)
!437 = !{!67}
!438 = !DISubprogram(name: "EftMath_WrapAngle", scope: !17, file: !17, line: 367, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!439 = !DISubroutineType(types: !440)
!440 = !{!13, !13}
!441 = !DISubprogram(name: "Mathf_SinFast", scope: !17, file: !17, line: 350, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!442 = !DISubprogram(name: "Mathf_CosFast", scope: !17, file: !17, line: 351, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!443 = !DISubprogram(name: "Vec3_Normalize", scope: !17, file: !17, line: 361, type: !444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!444 = !DISubroutineType(types: !445)
!445 = !{null, !195, !195}
!446 = !DISubprogram(name: "Vec4_Scale", scope: !17, file: !17, line: 358, type: !447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!447 = !DISubroutineType(types: !448)
!448 = !{null, !195, !195, !13}
!449 = !DISubprogram(name: "Vec4_Add", scope: !17, file: !17, line: 355, type: !450, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!450 = !DISubroutineType(types: !451)
!451 = !{null, !195, !195, !195}
!452 = !DISubprogram(name: "Vec3_Lerp", scope: !17, file: !17, line: 362, type: !453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!453 = !DISubroutineType(types: !454)
!454 = !{null, !195, !195, !195, !13}
!455 = !DISubprogram(name: "EftGndDust_SpawnPieceX", linkageName: "EftGndDust_SpawnPieceEx", scope: !78, file: !78, line: 14, type: !456, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!456 = !DISubroutineType(types: !457)
!457 = !{!458, !459, !195, !195, !431, !431, !13, !13, !13, !13, !13, !13, !13, !13, !53, !53, !53, !13, !13, !67}
!458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 64)
!460 = distinct !DISubprogram(name: "EftGndDustLand_Term", scope: !78, file: !78, line: 98, type: !461, scopeLine: 98, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !463, keyInstructions: true)
!461 = !DISubroutineType(types: !462)
!462 = !{null, !81}
!463 = !{!464, !465}
!464 = !DILocalVariable(name: "task", arg: 1, scope: !460, file: !78, line: 98, type: !81)
!465 = !DILocalVariable(name: "w", scope: !460, file: !78, line: 99, type: !102)
!466 = !DILocation(line: 0, scope: !460)
!467 = !DILocation(line: 99, column: 47, scope: !460)
!468 = !DILocation(line: 99, column: 47, scope: !460, atomGroup: 1, atomRank: 2)
!469 = !DILocation(line: 101, column: 26, scope: !460)
!470 = !DILocalVariable(name: "w", arg: 1, scope: !471, file: !17, line: 422, type: !459)
!471 = distinct !DISubprogram(name: "EftGndDust_FreeParts", scope: !17, file: !17, line: 422, type: !472, scopeLine: 422, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !474, keyInstructions: true)
!472 = !DISubroutineType(types: !473)
!473 = !{null, !459}
!474 = !{!470, !475}
!475 = !DILocalVariable(name: "p", scope: !471, file: !17, line: 423, type: !26)
!476 = !DILocation(line: 0, scope: !471, inlinedAt: !477)
!477 = distinct !DILocation(line: 101, column: 5, scope: !460)
!478 = !DILocation(line: 423, column: 92, scope: !471, inlinedAt: !477)
!479 = !DILocation(line: 423, column: 75, scope: !471, inlinedAt: !477, atomGroup: 1, atomRank: 3)
!480 = !DILocation(line: 425, column: 14, scope: !471, inlinedAt: !477, atomGroup: 95, atomRank: 1)
!481 = !DILocation(line: 425, column: 5, scope: !471, inlinedAt: !477, atomGroup: 96, atomRank: 1)
!482 = !DILocation(line: 426, column: 12, scope: !483, inlinedAt: !477)
!483 = distinct !DILexicalBlock(scope: !471, file: !17, line: 425, column: 20)
!484 = !DILocation(line: 426, column: 18, scope: !483, inlinedAt: !477)
!485 = !DILocation(line: 426, column: 18, scope: !483, inlinedAt: !477, atomGroup: 4, atomRank: 2)
!486 = !DILocation(line: 426, column: 18, scope: !483, inlinedAt: !477, atomGroup: 4, atomRank: 1)
!487 = !DILocation(line: 427, column: 47, scope: !483, inlinedAt: !477)
!488 = !DILocation(line: 427, column: 44, scope: !483, inlinedAt: !477)
!489 = !DILocation(line: 427, column: 13, scope: !483, inlinedAt: !477, atomGroup: 5, atomRank: 3)
!490 = !DILocation(line: 428, column: 9, scope: !483, inlinedAt: !477)
!491 = !DILocation(line: 428, column: 22, scope: !483, inlinedAt: !477)
!492 = !DILocation(line: 428, column: 27, scope: !483, inlinedAt: !477)
!493 = !DILocation(line: 428, column: 27, scope: !483, inlinedAt: !477, atomGroup: 6, atomRank: 2)
!494 = !DILocation(line: 428, column: 27, scope: !483, inlinedAt: !477, atomGroup: 6, atomRank: 1)
!495 = !DILocation(line: 425, column: 14, scope: !471, inlinedAt: !477, atomGroup: 2, atomRank: 1)
!496 = !DILocation(line: 425, column: 5, scope: !471, inlinedAt: !477, atomGroup: 3, atomRank: 1)
!497 = distinct !{!497, !498, !499}
!498 = !DILocation(line: 425, column: 5, scope: !471, inlinedAt: !477)
!499 = !DILocation(line: 429, column: 5, scope: !471, inlinedAt: !477)
!500 = !DILocation(line: 102, column: 1, scope: !460, atomGroup: 2, atomRank: 1)
!501 = distinct !DISubprogram(name: "EftGndDustLand_Reset", scope: !78, file: !78, line: 105, type: !461, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !502, keyInstructions: true)
!502 = !{!503}
!503 = !DILocalVariable(name: "task", arg: 1, scope: !501, file: !78, line: 105, type: !81)
!504 = !DILocation(line: 0, scope: !501)
!505 = !DILocation(line: 106, column: 5, scope: !501)
!506 = !DILocation(line: 107, column: 1, scope: !501, atomGroup: 1, atomRank: 1)
!507 = !DISubprogram(name: "BtlTask_SetDead", scope: !17, file: !17, line: 382, type: !461, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!508 = distinct !DISubprogram(name: "EftGndDustLand_Update", scope: !78, file: !78, line: 110, type: !461, scopeLine: 110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !509, keyInstructions: true)
!509 = !{!510, !511}
!510 = !DILocalVariable(name: "task", arg: 1, scope: !508, file: !78, line: 110, type: !81)
!511 = !DILocalVariable(name: "w", scope: !508, file: !78, line: 111, type: !102)
!512 = !DILocation(line: 0, scope: !508)
!513 = !DILocation(line: 111, column: 47, scope: !508)
!514 = !DILocation(line: 111, column: 47, scope: !508, atomGroup: 1, atomRank: 2)
!515 = !DILocation(line: 113, column: 10, scope: !516)
!516 = distinct !DILexicalBlock(scope: !508, file: !78, line: 113, column: 9)
!517 = !DILocation(line: 113, column: 10, scope: !516, atomGroup: 2, atomRank: 2)
!518 = !DILocation(line: 113, column: 9, scope: !516, atomGroup: 2, atomRank: 1)
!519 = !DILocation(line: 114, column: 34, scope: !520)
!520 = distinct !DILexicalBlock(scope: !516, file: !78, line: 113, column: 36)
!521 = !DILocation(line: 114, column: 27, scope: !520)
!522 = !DILocation(line: 114, column: 43, scope: !520)
!523 = !DILocation(line: 114, column: 39, scope: !520)
!524 = !DILocation(line: 114, column: 9, scope: !520)
!525 = !DILocation(line: 115, column: 34, scope: !520)
!526 = !DILocation(line: 115, column: 27, scope: !520)
!527 = !DILocation(line: 115, column: 43, scope: !520)
!528 = !DILocation(line: 115, column: 39, scope: !520)
!529 = !DILocation(line: 115, column: 9, scope: !520)
!530 = !DILocation(line: 116, column: 9, scope: !520)
!531 = !DILocation(line: 117, column: 9, scope: !520)
!532 = !DILocation(line: 118, column: 32, scope: !520)
!533 = !DILocation(line: 118, column: 9, scope: !520)
!534 = !DILocation(line: 119, column: 5, scope: !520)
!535 = !DILocation(line: 120, column: 26, scope: !536)
!536 = distinct !DILexicalBlock(scope: !508, file: !78, line: 120, column: 9)
!537 = !DILocation(line: 120, column: 22, scope: !536)
!538 = !DILocation(line: 120, column: 9, scope: !536)
!539 = !DILocation(line: 120, column: 33, scope: !536, atomGroup: 3, atomRank: 2)
!540 = !DILocation(line: 120, column: 33, scope: !536, atomGroup: 3, atomRank: 1)
!541 = !DILocation(line: 121, column: 36, scope: !542)
!542 = distinct !DILexicalBlock(scope: !536, file: !78, line: 120, column: 39)
!543 = !DILocation(line: 121, column: 49, scope: !542)
!544 = !DILocation(line: 121, column: 18, scope: !542, atomGroup: 4, atomRank: 2)
!545 = !DILocation(line: 121, column: 12, scope: !542)
!546 = !DILocation(line: 121, column: 16, scope: !542, atomGroup: 4, atomRank: 1)
!547 = !DILocation(line: 122, column: 39, scope: !542)
!548 = !DILocation(line: 122, column: 52, scope: !542)
!549 = !DILocation(line: 122, column: 21, scope: !542, atomGroup: 5, atomRank: 2)
!550 = !DILocation(line: 122, column: 12, scope: !542)
!551 = !DILocation(line: 122, column: 19, scope: !542, atomGroup: 5, atomRank: 1)
!552 = !DILocation(line: 123, column: 5, scope: !542)
!553 = !DILocation(line: 124, column: 9, scope: !554)
!554 = distinct !DILexicalBlock(scope: !536, file: !78, line: 123, column: 12)
!555 = !DILocation(line: 126, column: 1, scope: !508, atomGroup: 6, atomRank: 1)
!556 = !DISubprogram(name: "BtlScene_IsTimeStopped", scope: !17, file: !17, line: 388, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!557 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !17, file: !17, line: 390, type: !558, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!558 = !DISubroutineType(types: !559)
!559 = !{null, !67, !195}
!560 = !DISubprogram(name: "BtlCharApi_GetDir", scope: !17, file: !17, line: 391, type: !558, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!561 = !DISubprogram(name: "Vec3_Scale", scope: !17, file: !17, line: 359, type: !447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!562 = !DISubprogram(name: "EftGndDust_UpdateParts", scope: !17, file: !17, line: 316, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!563 = !DISubprogram(name: "List_GetHead", scope: !32, file: !32, line: 38, type: !564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!564 = !DISubroutineType(types: !565)
!565 = !{!566, !424}
!566 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!567 = !DISubprogram(name: "EftGndDust_GetTex", scope: !17, file: !17, line: 405, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!568 = !DISubroutineType(types: !569)
!569 = !{!154, !570, !67}
!570 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !571, size: 64)
!571 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustTex", file: !17, line: 238, baseType: !572)
!572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustTex", file: !17, line: 235, size: 1088, elements: !573)
!573 = !{!574, !578}
!574 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !572, file: !17, line: 236, baseType: !575, size: 1056)
!575 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 1056, elements: !576)
!576 = !{!577}
!577 = !DISubrange(count: 132)
!578 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !572, file: !17, line: 237, baseType: !67, size: 32, offset: 1056)
!579 = distinct !DISubprogram(name: "EftGndDustLand_Draw", scope: !78, file: !78, line: 129, type: !461, scopeLine: 129, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !580, keyInstructions: true)
!580 = !{!581, !582, !583, !584, !585, !586, !587, !588, !589}
!581 = !DILocalVariable(name: "task", arg: 1, scope: !579, file: !78, line: 129, type: !81)
!582 = !DILocalVariable(name: "w", scope: !579, file: !78, line: 130, type: !102)
!583 = !DILocalVariable(name: "p", scope: !579, file: !78, line: 131, type: !26)
!584 = !DILocalVariable(name: "color", scope: !579, file: !78, line: 132, type: !4)
!585 = !DILocalVariable(name: "pos", scope: !579, file: !78, line: 133, type: !4)
!586 = !DILocalVariable(name: "d", scope: !579, file: !78, line: 134, type: !4)
!587 = !DILocalVariable(name: "far", scope: !579, file: !78, line: 135, type: !67)
!588 = !DILocalVariable(name: "fade", scope: !579, file: !78, line: 136, type: !13)
!589 = !DILocalVariable(name: "dist", scope: !579, file: !78, line: 137, type: !13)
!590 = distinct !DIAssignID()
!591 = !DILocation(line: 0, scope: !579)
!592 = distinct !DIAssignID()
!593 = distinct !DIAssignID()
!594 = !DILocation(line: 130, column: 47, scope: !579)
!595 = !DILocation(line: 130, column: 47, scope: !579, atomGroup: 1, atomRank: 2)
!596 = !DILocation(line: 131, column: 92, scope: !579)
!597 = !DILocation(line: 131, column: 88, scope: !579)
!598 = !DILocation(line: 131, column: 75, scope: !579, atomGroup: 2, atomRank: 3)
!599 = !DILocation(line: 132, column: 5, scope: !579)
!600 = !DILocation(line: 133, column: 5, scope: !579)
!601 = !DILocation(line: 134, column: 5, scope: !579)
!602 = !DILocation(line: 139, column: 5, scope: !579)
!603 = !DILocation(line: 140, column: 21, scope: !579)
!604 = !DILocation(line: 140, column: 34, scope: !579)
!605 = !DILocation(line: 140, column: 20, scope: !579)
!606 = !DILocation(line: 140, column: 5, scope: !579)
!607 = !DILocation(line: 141, column: 14, scope: !579, atomGroup: 97, atomRank: 1)
!608 = !DILocation(line: 141, column: 5, scope: !579, atomGroup: 98, atomRank: 1)
!609 = !DILocation(line: 143, column: 16, scope: !610)
!610 = distinct !DILexicalBlock(scope: !611, file: !78, line: 143, column: 13)
!611 = distinct !DILexicalBlock(scope: !579, file: !78, line: 141, column: 20)
!612 = !DILocation(line: 143, column: 22, scope: !610)
!613 = !DILocation(line: 143, column: 22, scope: !610, atomGroup: 6, atomRank: 2)
!614 = !DILocation(line: 143, column: 22, scope: !610, atomGroup: 6, atomRank: 1)
!615 = !DILocation(line: 147, column: 28, scope: !611)
!616 = !DILocation(line: 147, column: 24, scope: !611)
!617 = !DILocation(line: 147, column: 37, scope: !611)
!618 = !DILocation(line: 147, column: 33, scope: !611)
!619 = !DILocation(line: 147, column: 9, scope: !611)
!620 = !DILocation(line: 148, column: 13, scope: !621, atomGroup: 9, atomRank: 1)
!621 = distinct !DILexicalBlock(scope: !611, file: !78, line: 148, column: 13)
!622 = !DILocation(line: 149, column: 33, scope: !623)
!623 = distinct !DILexicalBlock(scope: !621, file: !78, line: 148, column: 18)
!624 = !DILocation(line: 149, column: 46, scope: !623)
!625 = !DILocation(line: 149, column: 32, scope: !623)
!626 = !DILocation(line: 149, column: 13, scope: !623)
!627 = !DILocation(line: 150, column: 20, scope: !623, atomGroup: 10, atomRank: 2)
!628 = !DILocation(line: 151, column: 26, scope: !623)
!629 = !DILocation(line: 151, column: 43, scope: !623, atomGroup: 11, atomRank: 2)
!630 = !DILocation(line: 152, column: 30, scope: !631, atomGroup: 12, atomRank: 2)
!631 = distinct !DILexicalBlock(scope: !623, file: !78, line: 152, column: 17)
!632 = !DILocation(line: 152, column: 30, scope: !631, atomGroup: 12, atomRank: 1)
!633 = !DILocation(line: 155, column: 22, scope: !634, atomGroup: 14, atomRank: 2)
!634 = distinct !DILexicalBlock(scope: !623, file: !78, line: 155, column: 17)
!635 = !DILocation(line: 155, column: 22, scope: !634, atomGroup: 14, atomRank: 1)
!636 = !DILocation(line: 157, column: 13, scope: !637)
!637 = distinct !DILexicalBlock(scope: !634, file: !78, line: 155, column: 39)
!638 = !DILocation(line: 0, scope: !611)
!639 = !DILocation(line: 159, column: 29, scope: !611)
!640 = !DILocation(line: 159, column: 35, scope: !611)
!641 = !DILocation(line: 159, column: 46, scope: !611)
!642 = !DILocation(line: 159, column: 37, scope: !611)
!643 = !DILocation(line: 159, column: 63, scope: !611)
!644 = !DILocation(line: 159, column: 65, scope: !611)
!645 = !DILocation(line: 159, column: 91, scope: !611)
!646 = !DILocation(line: 159, column: 93, scope: !611)
!647 = !DILocation(line: 160, column: 27, scope: !611)
!648 = !DILocation(line: 160, column: 34, scope: !611)
!649 = !DILocation(line: 160, column: 29, scope: !611)
!650 = !DILocation(line: 160, column: 40, scope: !611)
!651 = !DILocation(line: 159, column: 9, scope: !611)
!652 = !DILocation(line: 161, column: 48, scope: !611)
!653 = !DILocation(line: 161, column: 44, scope: !611)
!654 = !DILocation(line: 161, column: 60, scope: !611)
!655 = !DILocation(line: 161, column: 53, scope: !611)
!656 = !DILocation(line: 161, column: 67, scope: !611, atomGroup: 16, atomRank: 1)
!657 = !DILocation(line: 161, scope: !611)
!658 = !DILocation(line: 161, column: 106, scope: !611)
!659 = !DILocation(line: 161, column: 98, scope: !611)
!660 = !DILocation(line: 161, column: 121, scope: !611)
!661 = !DILocation(line: 161, column: 112, scope: !611)
!662 = !DILocation(line: 161, column: 132, scope: !611)
!663 = !DILocation(line: 161, column: 137, scope: !611)
!664 = !DILocation(line: 161, column: 127, scope: !611)
!665 = !DILocation(line: 161, column: 179, scope: !611)
!666 = !DILocation(line: 161, column: 169, scope: !611)
!667 = !DILocation(line: 161, column: 185, scope: !611)
!668 = !DILocation(line: 161, column: 9, scope: !611)
!669 = !DILocation(line: 163, column: 47, scope: !611, atomGroup: 17, atomRank: 3)
!670 = !DILocation(line: 141, column: 14, scope: !579, atomGroup: 3, atomRank: 1)
!671 = !DILocation(line: 141, column: 5, scope: !579, atomGroup: 4, atomRank: 1)
!672 = distinct !{!672, !673, !674}
!673 = !DILocation(line: 141, column: 5, scope: !579)
!674 = !DILocation(line: 164, column: 5, scope: !579)
!675 = !DILocation(line: 165, column: 5, scope: !579)
!676 = !DILocation(line: 166, column: 1, scope: !579)
!677 = !DILocation(line: 166, column: 1, scope: !579, atomGroup: 18, atomRank: 1)
!678 = !DISubprogram(name: "Vu0Cur_Push", scope: !17, file: !17, line: 364, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!679 = !DISubroutineType(types: !680)
!680 = !{null}
!681 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !17, file: !17, line: 365, type: !682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!682 = !DISubroutineType(types: !683)
!683 = !{null, !684}
!684 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !685, size: 64)
!685 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !5, line: 27, baseType: !686)
!686 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !5, line: 25, size: 512, elements: !687)
!687 = !{!688}
!688 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !686, file: !5, line: 26, baseType: !689, size: 512)
!689 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !690)
!690 = !{!25, !25}
!691 = !DISubprogram(name: "Vec3_Add", scope: !17, file: !17, line: 356, type: !450, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!692 = !DISubprogram(name: "Vec3_Sub", scope: !17, file: !17, line: 357, type: !450, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!693 = !DISubprogram(name: "Vec3_LengthSq", scope: !17, file: !17, line: 363, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = !DISubroutineType(types: !695)
!695 = !{!13, !195}
!696 = !DISubprogram(name: "EftGndDust_DrawPiece", scope: !17, file: !17, line: 415, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{null, !195, !195, !195, !67, !154, !67, !13, !13, !13}
!699 = !DISubprogram(name: "List_GetNext", scope: !32, file: !32, line: 51, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubroutineType(types: !701)
!701 = !{!566, !566}
!702 = !DISubprogram(name: "Vu0Cur_Pop", scope: !17, file: !17, line: 366, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubprogram(name: "EftGndDust_MoveNode", scope: !17, file: !17, line: 404, type: !704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!704 = !DISubroutineType(types: !705)
!705 = !{!458, !424, !424, !458}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

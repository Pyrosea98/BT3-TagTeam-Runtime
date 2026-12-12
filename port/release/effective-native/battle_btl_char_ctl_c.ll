; ModuleID = '/src/src/battle/btl_char_ctl_c.c'
source_filename = "/src/src/battle/btl_char_ctl_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_ResetLook(ptr noundef %0) local_unnamed_addr #0 !dbg !29 {
    #dbg_value(ptr %0, !143, !DIExpression(), !208)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 5536, !dbg !209
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !210
    #dbg_value(ptr addrspace(271) %3, !144, !DIExpression(), !208)
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !211
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !212
    #dbg_value(ptr addrspace(271) %5, !146, !DIExpression(), !208)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 3376, !dbg !213
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !214
  tail call void @Quat_SetIdentity(ptr noundef %7) #4, !dbg !215
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 3392, !dbg !216
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !217
  tail call void @Quat_SetIdentity(ptr noundef %9) #4, !dbg !218
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 3408, !dbg !219
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !220
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 3412, !dbg !221
  store float 0.000000e+00, ptr addrspace(271) %11, align 4, !dbg !222
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !223
  %13 = load i32, ptr %12, align 4, !dbg !223
  %14 = tail call float @BtlCharApi_GetHeight(i32 noundef %13) #4, !dbg !224
  %15 = fmul float %14, 0x3FE6666660000000, !dbg !225
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !226
  store float %15, ptr addrspace(271) %16, align 4, !dbg !227
  ret void, !dbg !228
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !229 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !233 dso_local void @Quat_SetIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !237 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateLookOffset(ptr noundef %0) local_unnamed_addr #0 !dbg !240 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !271
    #dbg_assign(i1 poison, !243, !DIExpression(), !271, ptr %2, !DIExpression(), !272)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !273
    #dbg_assign(i1 poison, !244, !DIExpression(), !273, ptr %3, !DIExpression(), !272)
    #dbg_value(ptr %0, !242, !DIExpression(), !272)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !274
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !275
    #dbg_value(ptr addrspace(271) poison, !245, !DIExpression(), !272)
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !276
    #dbg_value(ptr addrspace(271) poison, !246, !DIExpression(), !272)
  %5 = tail call i32 @BtlChars_IsTimeStopped() #4, !dbg !277
  %6 = icmp eq i32 %5, 0, !dbg !278
  br i1 %6, label %23, label %7, !dbg !279

7:                                                ; preds = %1
    #dbg_value(ptr %0, !143, !DIExpression(), !280)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 5536, !dbg !283
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !284
    #dbg_value(ptr addrspace(271) %9, !144, !DIExpression(), !280)
  %10 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !285
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !286
    #dbg_value(ptr addrspace(271) %11, !146, !DIExpression(), !280)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3376, !dbg !287
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !288
  tail call void @Quat_SetIdentity(ptr noundef %13) #4, !dbg !289
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3392, !dbg !290
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !291
  tail call void @Quat_SetIdentity(ptr noundef %15) #4, !dbg !292
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3408, !dbg !293
  store float 0.000000e+00, ptr addrspace(271) %16, align 4, !dbg !294
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3412, !dbg !295
  store float 0.000000e+00, ptr addrspace(271) %17, align 4, !dbg !296
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !297
  %19 = load i32, ptr %18, align 4, !dbg !297
  %20 = tail call float @BtlCharApi_GetHeight(i32 noundef %19) #4, !dbg !298
  %21 = fmul float %20, 0x3FE6666660000000, !dbg !299
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !300
  store float %21, ptr addrspace(271) %22, align 4, !dbg !301
  br label %43, !dbg !302

23:                                               ; preds = %1
  %24 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !303
    #dbg_value(ptr addrspace(271) %24, !246, !DIExpression(), !272)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 5536, !dbg !304
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !305
    #dbg_value(ptr addrspace(271) %26, !245, !DIExpression(), !272)
  %27 = tail call ptr @BtlObj_GetNode(ptr noundef %4, i32 noundef 47) #4, !dbg !306
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !307
    #dbg_value(ptr addrspace(271) %28, !247, !DIExpression(), !308)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 2416, !dbg !309
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 2420, !dbg !310
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !310
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 64, !dbg !311
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 68, !dbg !312
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !312
  %35 = fsub float %31, %34, !dbg !313
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 32, !dbg !314
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !314
  %38 = fsub float %35, %37, !dbg !315
  %39 = fmul float %38, 0x3FC9999980000000, !dbg !316
  %40 = fadd float %37, %39, !dbg !317
  store float %40, ptr addrspace(271) %36, align 4, !dbg !318
  %41 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !319
  %42 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !320
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %41, ptr noundef %42) #4, !dbg !321
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %25) #4, !dbg !322
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0x3FC9999980000000) #4, !dbg !323
  call void @Vec4_Add(ptr noundef nonnull %25, ptr noundef nonnull %25, ptr noundef nonnull %2) #4, !dbg !324
  br label %43

43:                                               ; preds = %23, %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !325
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !325
  ret void, !dbg !326
}

; Function Attrs: noimplicitfloat
declare !dbg !327 dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !330 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !334 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !338 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !341 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlChar_SetLookEnabled(ptr noundef writeonly captures(none) initializes((5572, 5576)) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !342 {
    #dbg_value(ptr %0, !346, !DIExpression(), !348)
    #dbg_value(i32 %1, !347, !DIExpression(), !348)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 5572, !dbg !349
  store i32 %1, ptr %3, align 4, !dbg !350
  ret void, !dbg !351
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateLook(ptr noundef %0) local_unnamed_addr #0 !dbg !352 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !388
    #dbg_assign(i1 poison, !355, !DIExpression(), !388, ptr %2, !DIExpression(), !389)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !390
    #dbg_assign(i1 poison, !356, !DIExpression(), !390, ptr %3, !DIExpression(), !389)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !391
    #dbg_assign(i1 poison, !357, !DIExpression(), !391, ptr %4, !DIExpression(), !389)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !392
    #dbg_assign(i1 poison, !358, !DIExpression(), !392, ptr %5, !DIExpression(), !389)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !393
    #dbg_assign(i1 poison, !359, !DIExpression(), !393, ptr %6, !DIExpression(), !389)
  %7 = alloca %struct.Mtx44, align 4, !DIAssignID !394
    #dbg_assign(i1 poison, !360, !DIExpression(), !394, ptr %7, !DIExpression(), !389)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !395
    #dbg_assign(i1 poison, !361, !DIExpression(), !395, ptr %8, !DIExpression(), !389)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !396
    #dbg_assign(i1 poison, !362, !DIExpression(), !396, ptr %9, !DIExpression(), !389)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !397
    #dbg_assign(i1 poison, !363, !DIExpression(), !397, ptr %10, !DIExpression(), !389)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !398
    #dbg_assign(i1 poison, !364, !DIExpression(), !398, ptr %11, !DIExpression(), !389)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !399
    #dbg_assign(i1 poison, !365, !DIExpression(), !399, ptr %12, !DIExpression(), !389)
  %13 = alloca [2 x %struct.Vec4], align 16, !DIAssignID !400
    #dbg_assign(i1 poison, !366, !DIExpression(), !400, ptr %13, !DIExpression(), !389)
    #dbg_value(ptr %0, !354, !DIExpression(), !389)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !401
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !402
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !403
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !404
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !405
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !406
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !407
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !408
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !409
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #5, !dbg !410
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #5, !dbg !411
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #5, !dbg !412
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 5536, !dbg !413
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !414
    #dbg_value(ptr addrspace(271) %15, !374, !DIExpression(), !389)
  %16 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !415
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !416
    #dbg_value(ptr addrspace(271) %17, !373, !DIExpression(), !389)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2368, !dbg !417
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !417
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 851, !dbg !418
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !418
  %22 = sitofp i8 %21 to float, !dbg !419
  %23 = fmul float %22, 0x400921FB40000000, !dbg !420
  %24 = fdiv float %23, 1.800000e+02, !dbg !421
    #dbg_value(float %24, !377, !DIExpression(), !389)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 852, !dbg !422
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !422
  %27 = sitofp i8 %26 to float, !dbg !423
  %28 = fmul float %27, 0x400921FB40000000, !dbg !424
  %29 = fdiv float %28, 1.800000e+02, !dbg !425
    #dbg_value(float %29, !376, !DIExpression(), !389)
    #dbg_value(i32 1, !372, !DIExpression(), !389)
    #dbg_value(i32 1, !375, !DIExpression(), !389)
  %30 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !426
  %31 = icmp ne i32 %30, 0, !dbg !428
    #dbg_value(i1 %31, !372, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !389)
    #dbg_value(i1 %31, !375, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !389)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 36, !dbg !429
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !429
  %34 = icmp ne i32 %33, 0, !dbg !431
    #dbg_value(i1 poison, !372, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !389)
    #dbg_value(i32 poison, !375, !DIExpression(), !389)
  %35 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 172) #4, !dbg !432
  %36 = icmp eq i32 %35, 0, !dbg !434
  %37 = select i1 %36, i1 %34, i1 false, !dbg !435
  %38 = select i1 %37, i1 %31, i1 false, !dbg !435
    #dbg_value(i1 %38, !372, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !389)
    #dbg_value(i32 poison, !375, !DIExpression(), !389)
  %39 = tail call ptr @BtlObj_GetNode(ptr noundef %16, i32 noundef 46) #4, !dbg !436
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !437
    #dbg_value(ptr addrspace(271) %40, !370, !DIExpression(), !389)
  %41 = tail call ptr @BtlObj_GetNode(ptr noundef %16, i32 noundef 47) #4, !dbg !438
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !439
    #dbg_value(ptr addrspace(271) %42, !371, !DIExpression(), !389)
    #dbg_value(float 0.000000e+00, !378, !DIExpression(), !389)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 160, !dbg !440
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !441
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %44) #4, !dbg !442
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 160, !dbg !443
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !444
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %46) #4, !dbg !445
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 80, !dbg !446
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !447
  call void @Mtx_Copy(ptr noundef nonnull %4, ptr noundef %48) #4, !dbg !448
  call void @Mtx_StoreIdentity(ptr noundef nonnull %7) #4, !dbg !449
  call void @Mtx_RotateX(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %24) #4, !dbg !450
  call void @Mtx_Mul(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %7) #4, !dbg !451
  call void @Mtx_InverseRT(ptr noundef nonnull %5, ptr noundef nonnull %4) #4, !dbg !452
  call void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef nonnull %8) #4, !dbg !453
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %14) #4, !dbg !454
  call void @BtlOpp_GetUnk15A0(ptr noundef %0, ptr noundef nonnull %6) #4, !dbg !455
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %6) #4, !dbg !456
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #4, !dbg !457
  %49 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !458
  store float 0.000000e+00, ptr %49, align 4, !dbg !459, !DIAssignID !460
    #dbg_assign(float 0.000000e+00, !361, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !460, ptr %49, !DIExpression(), !389)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 44, !dbg !461
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !461
  %52 = icmp eq i32 %51, 0, !dbg !463
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !464
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !464
  br i1 %52, label %56, label %55, !dbg !465

55:                                               ; preds = %1
  call void @Vec4_Copy(ptr noundef %54, ptr noundef nonnull %8) #4, !dbg !466
  br label %57, !dbg !468

56:                                               ; preds = %1
  call void @Vec4_Lerp(ptr noundef %54, ptr noundef nonnull %8, ptr noundef %54, float noundef 0x3FD3333320000000) #4, !dbg !469
  br label %57

57:                                               ; preds = %56, %55
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 28, !dbg !471
  store float 0.000000e+00, ptr addrspace(271) %58, align 4, !dbg !472
  %59 = xor i1 %31, true, !dbg !473
  %60 = select i1 %34, i1 %59, i1 false, !dbg !473
  %61 = xor i1 %36, true, !dbg !473
  %62 = select i1 %61, i1 true, i1 %60, !dbg !473
  br i1 %62, label %192, label %63, !dbg !474

63:                                               ; preds = %57
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !475
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00) #4, !dbg !476
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !477
  call void @Mtx_MulVec4(ptr noundef nonnull %9, ptr noundef nonnull %5, ptr noundef %65) #4, !dbg !478
  call void @Vec3_Normalize(ptr noundef nonnull %9, ptr noundef nonnull %9) #4, !dbg !479
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 40, !dbg !480
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !480
  %68 = icmp eq i32 %67, 0, !dbg !482
  %69 = select i1 %68, float 0x3FE3333320000000, float 1.000000e+00
  %70 = select i1 %68, float 0xBFE3333320000000, float -1.000000e+00
  %71 = select i1 %68, float 1.500000e+00, float 0x3FFCCCCCC0000000
    #dbg_value(float %71, !382, !DIExpression(), !389)
    #dbg_value(float %70, !381, !DIExpression(), !389)
    #dbg_value(float %69, !380, !DIExpression(), !389)
  %72 = load float, ptr %9, align 4, !dbg !483
  %73 = fneg float %72, !dbg !484
  %74 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !485
  %75 = load float, ptr %74, align 4, !dbg !485
  %76 = fneg float %75, !dbg !486
  %77 = call float @Port_atan2f(float noundef %73, float noundef %76) #4, !dbg !487
    #dbg_value(float %77, !379, !DIExpression(), !389)
  %78 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !488
  %79 = load float, ptr %78, align 4, !dbg !488
  %80 = call float @Port_asinf(float noundef %79) #4, !dbg !489
    #dbg_value(float poison, !385, !DIExpression(), !490)
  %81 = call float @Port_fabsf(float noundef %77) #4, !dbg !491
  %82 = fmul float %81, 0x3FC9999980000000, !dbg !492
  %83 = fsub float %82, %80, !dbg !493
    #dbg_value(float %83, !385, !DIExpression(), !490)
  %84 = fneg float %71, !dbg !494
  %85 = fcmp ogt float %77, %84, !dbg !496
  %86 = fcmp olt float %77, %71
  %87 = and i1 %85, %86, !dbg !497
  %88 = fcmp olt float %70, %83
  %89 = fcmp olt float %83, %69
  %90 = and i1 %88, %89, !dbg !497
  %91 = select i1 %87, i1 %90, i1 false, !dbg !497
  br i1 %91, label %92, label %108, !dbg !497

92:                                               ; preds = %63
  %93 = load i32, ptr addrspace(271) %66, align 4, !dbg !498
  %94 = icmp eq i32 %93, 0, !dbg !501
  br i1 %94, label %95, label %112, !dbg !502

95:                                               ; preds = %92
  call void @BtlOpp_GetDelta(ptr noundef nonnull %0, ptr noundef nonnull %11) #4, !dbg !503
  %96 = load float, ptr %11, align 4, !dbg !505
  %97 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !506
  %98 = load float, ptr %97, align 4, !dbg !506
  %99 = call float @Port_atan2f(float noundef %96, float noundef %98) #4, !dbg !507
    #dbg_value(float %99, !379, !DIExpression(), !389)
  %100 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !508
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 148, !dbg !510
  %102 = load float, ptr %101, align 4, !dbg !510
  %103 = fsub float %99, %102, !dbg !511
  %104 = call float @BtlUtil_WrapAngle(float noundef %103) #4, !dbg !512
  %105 = call float @Port_fabsf(float noundef %104) #4, !dbg !513
  %106 = fcmp olt float %105, 0x3FF921FB40000000, !dbg !514
  br i1 %106, label %107, label %109, !dbg !515

107:                                              ; preds = %95
  store i32 1, ptr addrspace(271) %66, align 4, !dbg !516
  br label %112, !dbg !518

108:                                              ; preds = %63
  store i32 0, ptr addrspace(271) %66, align 4, !dbg !519
  br label %194, !dbg !521

109:                                              ; preds = %95
  %110 = load i32, ptr addrspace(271) %66, align 4, !dbg !523
  %111 = icmp eq i32 %110, 0, !dbg !524
  br i1 %111, label %194, label %112, !dbg !525

112:                                              ; preds = %107, %92, %109
  %113 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !526
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 850, !dbg !528
  %115 = load i8, ptr addrspace(271) %114, align 1, !dbg !528
  %116 = uitofp i8 %115 to float, !dbg !529
  %117 = fmul float %116, 0x400921FB40000000, !dbg !530
  %118 = fdiv float %117, -1.800000e+02, !dbg !531
    #dbg_value(float %118, !383, !DIExpression(), !389)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 849, !dbg !532
  %120 = load i8, ptr addrspace(271) %119, align 1, !dbg !532
  %121 = uitofp i8 %120 to float, !dbg !533
  %122 = fmul float %121, 0x400921FB40000000, !dbg !534
  %123 = fdiv float %122, 1.800000e+02, !dbg !535
    #dbg_value(float %123, !382, !DIExpression(), !389)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 848, !dbg !536
  %125 = load i8, ptr addrspace(271) %124, align 1, !dbg !536
  %126 = uitofp i8 %125 to float, !dbg !537
  %127 = fmul float %126, 0x400921FB40000000, !dbg !538
  %128 = fdiv float %127, 1.800000e+02, !dbg !539
    #dbg_value(float %128, !381, !DIExpression(), !389)
  call void @Vec4_Set(ptr noundef nonnull %12, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #4, !dbg !540
  call void @Vec3_Cross(ptr noundef nonnull %11, ptr noundef nonnull %9, ptr noundef nonnull %12) #4, !dbg !541
  call void @Vec3_Normalize(ptr noundef nonnull %11, ptr noundef nonnull %11) #4, !dbg !542
  %129 = load float, ptr %78, align 4, !dbg !543
  %130 = call float @Port_asinf(float noundef %129) #4, !dbg !544
  %131 = fneg float %130, !dbg !545
    #dbg_value(float %131, !379, !DIExpression(), !389)
  %132 = load float, ptr %9, align 4, !dbg !546
  %133 = fneg float %132, !dbg !547
  %134 = load float, ptr %74, align 4, !dbg !548
  %135 = fneg float %134, !dbg !549
  %136 = call float @Port_atan2f(float noundef %133, float noundef %135) #4, !dbg !550
  %137 = call float @Port_fabsf(float noundef %136) #4, !dbg !551
  %138 = load float, ptr %78, align 4, !dbg !552
  %139 = fmul float %137, %138, !dbg !553
  %140 = fmul float %139, 0x3FC9999980000000, !dbg !554
  %141 = fsub float %131, %140, !dbg !555
    #dbg_value(float %141, !379, !DIExpression(), !389)
  %142 = fcmp olt float %123, %141, !dbg !556
  br i1 %142, label %143, label %145, !dbg !558

143:                                              ; preds = %112
  %144 = fsub float %141, %123, !dbg !559
  call void @Vec3_RotateAxis(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %11, float noundef %144) #4, !dbg !561
  br label %145, !dbg !562

145:                                              ; preds = %143, %112
  %146 = fcmp olt float %141, %118, !dbg !563
  br i1 %146, label %147, label %149, !dbg !565

147:                                              ; preds = %145
  %148 = fsub float %141, %118, !dbg !566
  call void @Vec3_RotateAxis(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %11, float noundef %148) #4, !dbg !568
  br label %149, !dbg !569

149:                                              ; preds = %147, %145
  %150 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !570
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %150) #4, !dbg !571
  %151 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !572
  call void @Vec4_Set(ptr noundef nonnull %151, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #4, !dbg !573
    #dbg_value(i32 0, !384, !DIExpression(), !389)
  %152 = fneg float %128
    #dbg_value(i64 0, !384, !DIExpression(), !389)
  %153 = load float, ptr %9, align 4, !dbg !574
  %154 = fneg float %153, !dbg !577
  %155 = load float, ptr %74, align 4, !dbg !578
  %156 = fneg float %155, !dbg !579
  %157 = call float @Port_atan2f(float noundef %154, float noundef %156) #4, !dbg !580
    #dbg_value(float %157, !379, !DIExpression(), !389)
  %158 = fcmp olt float %157, %152, !dbg !581
  br i1 %158, label %159, label %161, !dbg !583

159:                                              ; preds = %149
  %160 = fsub float %152, %157, !dbg !584
  call void @Vec3_RotateAxis(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %13, float noundef %160) #4, !dbg !586
  br label %161, !dbg !587

161:                                              ; preds = %159, %149
  %162 = fcmp olt float %128, %157, !dbg !588
  br i1 %162, label %163, label %165, !dbg !590

163:                                              ; preds = %161
  %164 = fsub float %128, %157, !dbg !591
  call void @Vec3_RotateAxis(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %13, float noundef %164) #4, !dbg !593
  br label %165, !dbg !594

165:                                              ; preds = %161, %163
    #dbg_value(i64 1, !384, !DIExpression(), !389)
  %166 = load float, ptr %9, align 4, !dbg !574
  %167 = fneg float %166, !dbg !577
  %168 = load float, ptr %74, align 4, !dbg !578
  %169 = fneg float %168, !dbg !579
  %170 = call float @Port_atan2f(float noundef %167, float noundef %169) #4, !dbg !595
    #dbg_value(float %170, !379, !DIExpression(), !389)
  %171 = fcmp olt float %170, %152, !dbg !596
  br i1 %171, label %172, label %174, !dbg !597

172:                                              ; preds = %165
  %173 = fsub float %152, %170, !dbg !584
  call void @Vec3_RotateAxis(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %151, float noundef %173) #4, !dbg !586
  br label %174, !dbg !587

174:                                              ; preds = %172, %165
  %175 = fcmp olt float %128, %170, !dbg !598
  br i1 %175, label %176, label %178, !dbg !599

176:                                              ; preds = %174
  %177 = fsub float %128, %170, !dbg !591
  call void @Vec3_RotateAxis(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %151, float noundef %177) #4, !dbg !593
  br label %178, !dbg !594

178:                                              ; preds = %176, %174
    #dbg_value(i64 2, !384, !DIExpression(), !389)
  call void @Quat_FromVectors(ptr noundef nonnull %11, ptr noundef nonnull %10, ptr noundef nonnull %9, float noundef 5.000000e-01) #4, !dbg !600
  %179 = fmul float %29, 5.000000e-01, !dbg !601
  call void @Quat_FromAxisAngle(ptr noundef nonnull %12, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %179) #4, !dbg !602
  call void @Quat_Mul(ptr noundef nonnull %11, ptr noundef nonnull %11, ptr noundef nonnull %12) #4, !dbg !603
  %180 = fmul float %24, 5.000000e-01, !dbg !604
  call void @Quat_FromAxisAngle(ptr noundef nonnull %12, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %180) #4, !dbg !605
  call void @Quat_Mul(ptr noundef nonnull %11, ptr noundef nonnull %12, ptr noundef nonnull %11) #4, !dbg !606
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 3376, !dbg !607
  %182 = addrspacecast ptr addrspace(271) %181 to ptr, !dbg !608
  call void @Vec4_Copy(ptr noundef %182, ptr noundef nonnull %11) #4, !dbg !609
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 3392, !dbg !610
  %184 = addrspacecast ptr addrspace(271) %183 to ptr, !dbg !611
  call void @Vec4_Copy(ptr noundef %184, ptr noundef nonnull %11) #4, !dbg !612
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !613
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !614
  %187 = and i32 %186, -2, !dbg !615
  store i32 %187, ptr addrspace(271) %185, align 4, !dbg !616
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !617
  %189 = load i32, ptr addrspace(271) %188, align 4, !dbg !618
  %190 = and i32 %189, -2, !dbg !619
  store i32 %190, ptr addrspace(271) %188, align 4, !dbg !620
    #dbg_value(float 1.000000e+00, !378, !DIExpression(), !389)
  %191 = select i1 %38, float 1.000000e+00, float 0.000000e+00, !dbg !621
    #dbg_value(float %191, !378, !DIExpression(), !389)
  br label %194, !dbg !623

192:                                              ; preds = %57
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 40, !dbg !624
  store i32 0, ptr addrspace(271) %193, align 4, !dbg !626
  br label %194

194:                                              ; preds = %108, %109, %178, %192
  %195 = phi float [ 0.000000e+00, %192 ], [ %191, %178 ], [ 0.000000e+00, %109 ], [ 0.000000e+00, %108 ], !dbg !389
    #dbg_value(float %195, !378, !DIExpression(), !389)
  %196 = load i32, ptr addrspace(271) %50, align 4, !dbg !627
  %197 = icmp eq i32 %196, 0, !dbg !629
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 3408, !dbg !630
  br i1 %197, label %201, label %199, !dbg !631

199:                                              ; preds = %194
  store float %195, ptr addrspace(271) %198, align 4, !dbg !632
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 3412, !dbg !634
  store float %195, ptr addrspace(271) %200, align 4, !dbg !635
  br label %211, !dbg !636

201:                                              ; preds = %194
  %202 = load float, ptr addrspace(271) %198, align 4, !dbg !637
  %203 = fsub float %195, %202, !dbg !639
  %204 = fmul float %203, 0x3FD3333320000000, !dbg !640
  %205 = fadd float %202, %204, !dbg !641
  store float %205, ptr addrspace(271) %198, align 4, !dbg !642
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 3412, !dbg !643
  %207 = load float, ptr addrspace(271) %206, align 4, !dbg !643
  %208 = fsub float %195, %207, !dbg !644
  %209 = fmul float %208, 0x3FD3333320000000, !dbg !645
  %210 = fadd float %207, %209, !dbg !646
  store float %210, ptr addrspace(271) %206, align 4, !dbg !647
  br label %211

211:                                              ; preds = %201, %199
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !648
  ret void, !dbg !649
}

; Function Attrs: noimplicitfloat
declare !dbg !650 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !653 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !656 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !660 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !663 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !666 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !669 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !670 dso_local void @BtlOpp_GetDelta(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !673 dso_local void @BtlOpp_GetUnk15A0(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !674 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !675 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !678 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !681 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !684 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !687 dso_local float @Port_asinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !690 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !691 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !694 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !698 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local void @Vec3_RotateAxis(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !700 dso_local void @Quat_FromVectors(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !703 dso_local void @Quat_FromAxisAngle(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !706 dso_local void @Quat_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateLookAlt(ptr noundef %0) local_unnamed_addr #0 !dbg !709 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !745
    #dbg_assign(i1 poison, !712, !DIExpression(), !745, ptr %2, !DIExpression(), !746)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !747
    #dbg_assign(i1 poison, !713, !DIExpression(), !747, ptr %3, !DIExpression(), !746)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !748
    #dbg_assign(i1 poison, !714, !DIExpression(), !748, ptr %4, !DIExpression(), !746)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !749
    #dbg_assign(i1 poison, !715, !DIExpression(), !749, ptr %5, !DIExpression(), !746)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !750
    #dbg_assign(i1 poison, !716, !DIExpression(), !750, ptr %6, !DIExpression(), !746)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !751
    #dbg_assign(i1 poison, !717, !DIExpression(), !751, ptr %7, !DIExpression(), !746)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !752
    #dbg_assign(i1 poison, !718, !DIExpression(), !752, ptr %8, !DIExpression(), !746)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !753
    #dbg_assign(i1 poison, !719, !DIExpression(), !753, ptr %9, !DIExpression(), !746)
    #dbg_value(ptr %0, !711, !DIExpression(), !746)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !754
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !755
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !756
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !757
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !758
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !759
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !760
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !761
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 5536, !dbg !762
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !763
    #dbg_value(ptr addrspace(271) %11, !722, !DIExpression(), !746)
  %12 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #4, !dbg !764
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !765
    #dbg_value(ptr addrspace(271) %13, !721, !DIExpression(), !746)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 2368, !dbg !766
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !766
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 852, !dbg !767
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !767
  %18 = sitofp i8 %17 to float, !dbg !768
  %19 = fmul float %18, 0x400921FB40000000, !dbg !769
  %20 = fdiv float %19, 1.800000e+02, !dbg !770
    #dbg_value(float %20, !726, !DIExpression(), !746)
    #dbg_value(i32 1, !720, !DIExpression(), !746)
    #dbg_value(i32 1, !723, !DIExpression(), !746)
  %21 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #4, !dbg !771
  %22 = icmp ne i32 %21, 0, !dbg !773
    #dbg_value(i1 %22, !720, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !746)
    #dbg_value(i1 %22, !723, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !746)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !774
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !774
  %25 = icmp ne i32 %24, 0, !dbg !776
    #dbg_value(i1 poison, !720, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !746)
    #dbg_value(i32 poison, !723, !DIExpression(), !746)
  %26 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 172) #4, !dbg !777
  %27 = icmp eq i32 %26, 0, !dbg !779
  %28 = select i1 %27, i1 %25, i1 false, !dbg !780
  %29 = select i1 %28, i1 %22, i1 false, !dbg !780
    #dbg_value(i1 %29, !720, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !746)
    #dbg_value(i32 poison, !723, !DIExpression(), !746)
  %30 = tail call ptr @BtlObj_GetNode(ptr noundef %12, i32 noundef 46) #4, !dbg !781
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !782
    #dbg_value(ptr addrspace(271) %31, !724, !DIExpression(), !746)
  %32 = tail call ptr @BtlObj_GetNode(ptr noundef %12, i32 noundef 47) #4, !dbg !783
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !784
    #dbg_value(ptr addrspace(271) %33, !725, !DIExpression(), !746)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 160, !dbg !785
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !786
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %35) #4, !dbg !787
    #dbg_value(float 0.000000e+00, !727, !DIExpression(), !746)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 160, !dbg !788
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !789
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %37) #4, !dbg !790
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 80, !dbg !791
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !792
  call void @Mtx_Copy(ptr noundef nonnull %4, ptr noundef %39) #4, !dbg !793
  call void @Mtx_InverseRT(ptr noundef nonnull %5, ptr noundef nonnull %4) #4, !dbg !794
  call void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef nonnull %7) #4, !dbg !795
  call void @Vec4_Add(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef nonnull %10) #4, !dbg !796
  call void @BtlOpp_GetUnk15A0(ptr noundef %0, ptr noundef nonnull %6) #4, !dbg !797
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef nonnull %6) #4, !dbg !798
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #4, !dbg !799
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !800
  store float 0.000000e+00, ptr %40, align 4, !dbg !801, !DIAssignID !802
    #dbg_assign(float 0.000000e+00, !717, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !802, ptr %40, !DIExpression(), !746)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !803
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !803
  %43 = icmp eq i32 %42, 0, !dbg !805
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !806
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !806
  br i1 %43, label %47, label %46, !dbg !807

46:                                               ; preds = %1
  call void @Vec4_Copy(ptr noundef %45, ptr noundef nonnull %7) #4, !dbg !808
  br label %48, !dbg !810

47:                                               ; preds = %1
  call void @Vec4_Lerp(ptr noundef %45, ptr noundef nonnull %7, ptr noundef %45, float noundef 0x3FD3333320000000) #4, !dbg !811
  br label %48

48:                                               ; preds = %47, %46
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !813
  store float 0.000000e+00, ptr addrspace(271) %49, align 4, !dbg !814
  %50 = xor i1 %22, true, !dbg !815
  %51 = select i1 %25, i1 %50, i1 false, !dbg !815
  %52 = xor i1 %27, true, !dbg !815
  %53 = select i1 %52, i1 true, i1 %51, !dbg !815
  br i1 %53, label %141, label %54, !dbg !816

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !817
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !818
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %5, ptr noundef %56) #4, !dbg !819
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #4, !dbg !820
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 40, !dbg !821
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !821
  %59 = icmp eq i32 %58, 0, !dbg !823
  %60 = select i1 %59, float 0x3FFCCCCCC0000000, float 2.500000e+00
  %61 = select i1 %59, float 0x3FE9999980000000, float 0x3FF4CCCCC0000000
  %62 = select i1 %59, float 0xBFE9999980000000, float 0xBFF4CCCCC0000000
    #dbg_value(float %62, !732, !DIExpression(), !746)
    #dbg_value(float %61, !731, !DIExpression(), !746)
    #dbg_value(float %60, !730, !DIExpression(), !746)
  %63 = load float, ptr %8, align 4, !dbg !824
  %64 = fneg float %63, !dbg !825
  %65 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !826
  %66 = load float, ptr %65, align 4, !dbg !826
  %67 = fneg float %66, !dbg !827
  %68 = call float @Port_atan2f(float noundef %64, float noundef %67) #4, !dbg !828
    #dbg_value(float %68, !728, !DIExpression(), !746)
  %69 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !829
  %70 = load float, ptr %69, align 4, !dbg !829
  %71 = call float @Port_asinf(float noundef %70) #4, !dbg !830
    #dbg_value(float poison, !729, !DIExpression(), !746)
  %72 = call float @Port_fabsf(float noundef %68) #4, !dbg !831
  %73 = fmul float %72, 0x3FC9999980000000, !dbg !832
  %74 = fsub float %73, %71, !dbg !833
    #dbg_value(float %74, !729, !DIExpression(), !746)
  %75 = fneg float %60, !dbg !834
  %76 = fcmp ogt float %68, %75, !dbg !835
  %77 = fcmp olt float %68, %60
  %78 = and i1 %76, %77, !dbg !836
  %79 = fcmp olt float %62, %74
  %80 = fcmp olt float %74, %61
  %81 = and i1 %79, %80, !dbg !836
  %82 = select i1 %78, i1 %81, i1 false, !dbg !836
  br i1 %82, label %83, label %99, !dbg !836

83:                                               ; preds = %54
  %84 = load i32, ptr addrspace(271) %57, align 4, !dbg !837
  %85 = icmp eq i32 %84, 0, !dbg !838
  br i1 %85, label %86, label %103, !dbg !839

86:                                               ; preds = %83
  call void @BtlOpp_GetDelta(ptr noundef nonnull %0, ptr noundef nonnull %9) #4, !dbg !840
  %87 = load float, ptr %9, align 4, !dbg !841
  %88 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !842
  %89 = load float, ptr %88, align 4, !dbg !842
  %90 = call float @Port_atan2f(float noundef %87, float noundef %89) #4, !dbg !843
    #dbg_value(float %90, !733, !DIExpression(), !844)
  %91 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #4, !dbg !845
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 148, !dbg !847
  %93 = load float, ptr %92, align 4, !dbg !847
  %94 = fsub float %90, %93, !dbg !848
  %95 = call float @BtlUtil_WrapAngle(float noundef %94) #4, !dbg !849
  %96 = call float @Port_fabsf(float noundef %95) #4, !dbg !850
  %97 = fcmp olt float %96, 0x3FF921FB40000000, !dbg !851
  br i1 %97, label %98, label %100, !dbg !852

98:                                               ; preds = %86
  store i32 1, ptr addrspace(271) %57, align 4, !dbg !853
  br label %103, !dbg !855

99:                                               ; preds = %54
  store i32 0, ptr addrspace(271) %57, align 4, !dbg !856
  br label %143, !dbg !858

100:                                              ; preds = %86
  %101 = load i32, ptr addrspace(271) %57, align 4, !dbg !859
  %102 = icmp eq i32 %101, 0, !dbg !860
  br i1 %102, label %143, label %103, !dbg !861

103:                                              ; preds = %83, %98, %100
  %104 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !862
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 849, !dbg !863
  %106 = load i8, ptr addrspace(271) %105, align 1, !dbg !863
  %107 = uitofp i8 %106 to float, !dbg !864
  %108 = fmul float %107, 0x400921FB40000000, !dbg !865
  %109 = fdiv float %108, 1.800000e+02, !dbg !866
    #dbg_value(float %109, !740, !DIExpression(), !867)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 850, !dbg !868
  %111 = load i8, ptr addrspace(271) %110, align 1, !dbg !868
  %112 = uitofp i8 %111 to float, !dbg !869
  %113 = fmul float %112, 0x400921FB40000000, !dbg !870
  %114 = fdiv float %113, -1.800000e+02, !dbg !871
    #dbg_value(float %114, !743, !DIExpression(), !867)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 848, !dbg !872
  %116 = load i8, ptr addrspace(271) %115, align 1, !dbg !872
  %117 = uitofp i8 %116 to float, !dbg !873
  %118 = fmul float %117, 0x400921FB40000000, !dbg !874
  %119 = fdiv float %118, 1.800000e+02, !dbg !875
    #dbg_value(float %119, !744, !DIExpression(), !867)
  %120 = fcmp olt float %109, %74, !dbg !876
  %121 = select i1 %120, float %109, float %74, !dbg !878
    #dbg_value(float %121, !729, !DIExpression(), !746)
  %122 = fcmp olt float %121, %114, !dbg !879
  %123 = select i1 %122, float %114, float %121, !dbg !881
    #dbg_value(float %123, !729, !DIExpression(), !746)
  %124 = fneg float %119, !dbg !882
  %125 = fcmp olt float %68, %124, !dbg !884
  %126 = select i1 %125, float %124, float %68, !dbg !885
    #dbg_value(float %126, !728, !DIExpression(), !746)
  %127 = fcmp olt float %119, %126, !dbg !886
  %128 = select i1 %127, float %119, float %126, !dbg !888
    #dbg_value(float %128, !728, !DIExpression(), !746)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3376, !dbg !889
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !890
  call void @Quat_FromAxisAngle(ptr noundef %130, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef %128) #4, !dbg !891
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3392, !dbg !892
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !893
  %133 = fsub float %20, %123, !dbg !894
  call void @Quat_FromAxisAngle(ptr noundef %132, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %133) #4, !dbg !895
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !896
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !897
  %136 = and i32 %135, -2, !dbg !898
  store i32 %136, ptr addrspace(271) %134, align 4, !dbg !899
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !900
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !901
  %139 = and i32 %138, -2, !dbg !902
  store i32 %139, ptr addrspace(271) %137, align 4, !dbg !903
    #dbg_value(float 1.000000e+00, !727, !DIExpression(), !746)
  %140 = select i1 %29, float 1.000000e+00, float 0.000000e+00, !dbg !904
    #dbg_value(float %140, !727, !DIExpression(), !746)
  br label %143, !dbg !906

141:                                              ; preds = %48
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 40, !dbg !907
  store i32 0, ptr addrspace(271) %142, align 4, !dbg !909
  br label %143

143:                                              ; preds = %99, %100, %103, %141
  %144 = phi float [ %140, %103 ], [ 0.000000e+00, %100 ], [ 0.000000e+00, %141 ], [ 0.000000e+00, %99 ], !dbg !746
    #dbg_value(float %144, !727, !DIExpression(), !746)
  %145 = load i32, ptr addrspace(271) %41, align 4, !dbg !910
  %146 = icmp eq i32 %145, 0, !dbg !912
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3408, !dbg !913
  br i1 %146, label %150, label %148, !dbg !914

148:                                              ; preds = %143
  store float %144, ptr addrspace(271) %147, align 4, !dbg !915
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3412, !dbg !917
  store float %144, ptr addrspace(271) %149, align 4, !dbg !918
  br label %160, !dbg !919

150:                                              ; preds = %143
  %151 = load float, ptr addrspace(271) %147, align 4, !dbg !920
  %152 = fsub float %144, %151, !dbg !922
  %153 = fmul float %152, 0x3FD3333320000000, !dbg !923
  %154 = fadd float %151, %153, !dbg !924
  store float %154, ptr addrspace(271) %147, align 4, !dbg !925
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3412, !dbg !926
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !926
  %157 = fsub float %144, %156, !dbg !927
  %158 = fmul float %157, 0x3FD3333320000000, !dbg !928
  %159 = fadd float %156, %158, !dbg !929
  store float %159, ptr addrspace(271) %155, align 4, !dbg !930
  br label %160

160:                                              ; preds = %150, %148
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !931
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !931
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !931
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !931
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !931
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !931
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !931
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !931
  ret void, !dbg !932
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlChar_UpdateHead(ptr noundef %0) local_unnamed_addr #0 !dbg !933 {
    #dbg_value(ptr %0, !937, !DIExpression(), !938)
  %2 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #4, !dbg !939
  %3 = and i32 %2, 32, !dbg !941
  %4 = icmp eq i32 %3, 0, !dbg !942
  br i1 %4, label %5, label %11, !dbg !943

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #4, !dbg !944
  %7 = load i32, ptr %6, align 4, !dbg !947
  %8 = icmp eq i32 %7, 153, !dbg !948
  br i1 %8, label %9, label %10, !dbg !949

9:                                                ; preds = %5
  tail call void @BtlChar_UpdateLookAlt(ptr noundef %0) #6, !dbg !950
  br label %11, !dbg !952

10:                                               ; preds = %5
  tail call void @BtlChar_UpdateLook(ptr noundef %0) #6, !dbg !953
  br label %11

11:                                               ; preds = %9, %10, %1
  ret i32 undef, !dbg !955
}

; Function Attrs: noimplicitfloat
declare !dbg !956 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !957 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!21, !22, !23, !24, !25, !26, !27}
!llvm.ident = !{!28}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_char_ctl_c.c", directory: "/src")
!2 = !{!3, !13}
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
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "Quat", file: !5, line: 21, baseType: !15)
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Quat", file: !5, line: 16, size: 128, elements: !16)
!16 = !{!17, !18, !19, !20}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !15, file: !5, line: 17, baseType: !9, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !15, file: !5, line: 18, baseType: !9, size: 32, offset: 32)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !15, file: !5, line: 19, baseType: !9, size: 32, offset: 64)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !15, file: !5, line: 20, baseType: !9, size: 32, offset: 96)
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 2}
!24 = !{i32 8, !"PIC Level", i32 2}
!25 = !{i32 7, !"uwtable", i32 2}
!26 = !{i32 1, !"MaxTLSAlign", i32 65536}
!27 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!28 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!29 = distinct !DISubprogram(name: "BtlChar_ResetLook", scope: !30, file: !30, line: 59, type: !31, scopeLine: 59, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !142, keyInstructions: true)
!30 = !DIFile(filename: "src/battle/btl_char_ctl_c.c", directory: "/src")
!31 = !DISubroutineType(types: !32)
!32 = !{null, !33}
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlChr", file: !35, line: 204, baseType: !36)
!35 = !DIFile(filename: "include/battle/btl_char_ctl.h", directory: "/src")
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlChr", file: !35, line: 171, size: 45056, elements: !37)
!37 = !{!38, !42, !43, !44, !45, !71, !75, !79, !80, !83, !87, !91, !95, !96, !100, !101, !102, !103, !104, !108, !109, !110, !111, !112, !113, !117, !118, !122, !123, !124, !128, !138}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !36, file: !35, line: 172, baseType: !39, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !40, line: 17, baseType: !41)
!40 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!41 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !36, file: !35, line: 173, baseType: !39, size: 32, offset: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !36, file: !35, line: 174, baseType: !39, size: 32, offset: 64)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !36, file: !35, line: 175, baseType: !39, size: 32, offset: 96)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !36, file: !35, line: 176, baseType: !46, size: 1920, offset: 128)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlPose", file: !35, line: 109, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlPose", file: !35, line: 92, size: 1920, elements: !48)
!48 = !{!49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !60, !61, !62, !63, !64, !65}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !47, file: !35, line: 93, baseType: !4, size: 128)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !47, file: !35, line: 94, baseType: !4, size: 128, offset: 128)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !47, file: !35, line: 95, baseType: !4, size: 128, offset: 256)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !47, file: !35, line: 96, baseType: !4, size: 128, offset: 384)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !47, file: !35, line: 97, baseType: !4, size: 128, offset: 512)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "rootPos", scope: !47, file: !35, line: 98, baseType: !4, size: 128, offset: 640)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "rootRot", scope: !47, file: !35, line: 99, baseType: !4, size: 128, offset: 768)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !47, file: !35, line: 100, baseType: !4, size: 128, offset: 896)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !47, file: !35, line: 101, baseType: !4, size: 128, offset: 1024)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !47, file: !35, line: 102, baseType: !59, size: 32, offset: 1152)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !40, line: 21, baseType: !9)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "heading", scope: !47, file: !35, line: 103, baseType: !59, size: 32, offset: 1184)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !47, file: !35, line: 104, baseType: !59, size: 32, offset: 1216)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !47, file: !35, line: 105, baseType: !59, size: 32, offset: 1248)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "leanX", scope: !47, file: !35, line: 106, baseType: !59, size: 32, offset: 1280)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "leanZ", scope: !47, file: !35, line: 107, baseType: !59, size: 32, offset: 1312)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !47, file: !35, line: 108, baseType: !66, size: 576, offset: 1344)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 576, elements: !69)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !40, line: 14, baseType: !68)
!68 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!69 = !{!70}
!70 = !DISubrange(count: 72)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !36, file: !35, line: 177, baseType: !72, size: 3840, offset: 2048)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 3840, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 480)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "snapPos", scope: !36, file: !35, line: 178, baseType: !76, size: 896, offset: 5888)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 896, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 7)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "snapRot", scope: !36, file: !35, line: 179, baseType: !76, size: 896, offset: 6784)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "snapMask", scope: !36, file: !35, line: 180, baseType: !81, size: 32, offset: 7680)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !40, line: 18, baseType: !82)
!82 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C4", scope: !36, file: !35, line: 181, baseType: !84, size: 736, offset: 7712)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 736, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 92)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "camEye", scope: !36, file: !35, line: 182, baseType: !88, size: 96, offset: 8448)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 96, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 3)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk42C", scope: !36, file: !35, line: 183, baseType: !92, size: 928, offset: 8544)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 928, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 116)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "camYaw", scope: !36, file: !35, line: 184, baseType: !59, size: 32, offset: 9472)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A4", scope: !36, file: !35, line: 185, baseType: !97, size: 10016, offset: 9504)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 10016, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 1252)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !36, file: !35, line: 186, baseType: !59, size: 32, offset: 19520)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk98C", scope: !36, file: !35, line: 187, baseType: !97, size: 10016, offset: 19552)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "relPos", scope: !36, file: !35, line: 188, baseType: !4, size: 128, offset: 29568)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "relRot", scope: !36, file: !35, line: 189, baseType: !4, size: 128, offset: 29696)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unkE90", scope: !36, file: !35, line: 190, baseType: !105, size: 8320, offset: 29824)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 8320, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 1040)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "savedPos", scope: !36, file: !35, line: 191, baseType: !4, size: 128, offset: 38144)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "savedRot", scope: !36, file: !35, line: 192, baseType: !4, size: 128, offset: 38272)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "savedArea", scope: !36, file: !35, line: 193, baseType: !39, size: 32, offset: 38400)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "savedFlagF", scope: !36, file: !35, line: 194, baseType: !39, size: 32, offset: 38432)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "savedFlagE", scope: !36, file: !35, line: 195, baseType: !39, size: 32, offset: 38464)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unk12CC", scope: !36, file: !35, line: 196, baseType: !114, size: 544, offset: 38496)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 544, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 68)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unk1310", scope: !36, file: !35, line: 197, baseType: !4, size: 128, offset: 39040)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "unk1320", scope: !36, file: !35, line: 198, baseType: !119, size: 4608, offset: 39168)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 4608, elements: !120)
!120 = !{!121}
!121 = !DISubrange(count: 576)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "warpPos", scope: !36, file: !35, line: 199, baseType: !4, size: 128, offset: 43776)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "warpRot", scope: !36, file: !35, line: 200, baseType: !4, size: 128, offset: 43904)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk1580", scope: !36, file: !35, line: 201, baseType: !125, size: 256, offset: 44032)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 256, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 32)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "look", scope: !36, file: !35, line: 202, baseType: !129, size: 384, offset: 44288)
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlLook", file: !35, line: 168, baseType: !130)
!130 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlLook", file: !35, line: 161, size: 384, elements: !131)
!131 = !{!132, !133, !134, !135, !136, !137}
!132 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !130, file: !35, line: 162, baseType: !4, size: 128)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !130, file: !35, line: 163, baseType: !4, size: 128, offset: 128)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !130, file: !35, line: 164, baseType: !59, size: 32, offset: 256)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !130, file: !35, line: 165, baseType: !39, size: 32, offset: 288)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "tracking", scope: !130, file: !35, line: 166, baseType: !39, size: 32, offset: 320)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "snap", scope: !130, file: !35, line: 167, baseType: !39, size: 32, offset: 352)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk15D0", scope: !36, file: !35, line: 203, baseType: !139, size: 384, offset: 44672)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 384, elements: !140)
!140 = !{!141}
!141 = !DISubrange(count: 48)
!142 = !{!143, !144, !146}
!143 = !DILocalVariable(name: "chr", arg: 1, scope: !29, file: !30, line: 59, type: !33)
!144 = !DILocalVariable(name: "look", scope: !29, file: !30, line: 60, type: !145)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !129, size: 32)
!146 = !DILocalVariable(name: "obj", scope: !29, file: !30, line: 61, type: !147)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !148, size: 32)
!148 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlObj", file: !35, line: 155, baseType: !149)
!149 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlObj", file: !35, line: 133, size: 32032, elements: !150)
!150 = !{!151, !155, !171, !175, !176, !177, !178, !182, !183, !184, !188, !189, !193, !194, !198, !199, !200, !201, !202, !203, !207}
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !149, file: !35, line: 134, baseType: !152, size: 18944)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 18944, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 2368)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !149, file: !35, line: 135, baseType: !156, size: 32, offset: 18944)
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 32)
!157 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlParam", file: !35, line: 130, baseType: !158)
!158 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlParam", file: !35, line: 123, size: 6824, elements: !159)
!159 = !{!160, !164, !165, !166, !167, !170}
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !158, file: !35, line: 124, baseType: !161, size: 6784)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 6784, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 848)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "headYawMax", scope: !158, file: !35, line: 125, baseType: !67, size: 8, offset: 6784)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "headUpMax", scope: !158, file: !35, line: 126, baseType: !67, size: 8, offset: 6792)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "headDownMax", scope: !158, file: !35, line: 127, baseType: !67, size: 8, offset: 6800)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "neckPitch", scope: !158, file: !35, line: 128, baseType: !168, size: 8, offset: 6808)
!168 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !40, line: 13, baseType: !169)
!169 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "headPitch", scope: !158, file: !35, line: 129, baseType: !168, size: 8, offset: 6816)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unk944", scope: !149, file: !35, line: 136, baseType: !172, size: 96, offset: 18976)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 96, elements: !173)
!173 = !{!174}
!174 = !DISubrange(count: 12)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !149, file: !35, line: 137, baseType: !4, size: 128, offset: 19072)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !149, file: !35, line: 138, baseType: !4, size: 128, offset: 19200)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "outPos", scope: !149, file: !35, line: 139, baseType: !4, size: 128, offset: 19328)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unk980", scope: !149, file: !35, line: 140, baseType: !179, size: 1280, offset: 19456)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 1280, elements: !180)
!180 = !{!181}
!181 = !DISubrange(count: 160)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !149, file: !35, line: 141, baseType: !59, size: 32, offset: 20736)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "area", scope: !149, file: !35, line: 142, baseType: !39, size: 32, offset: 20768)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unkA28", scope: !149, file: !35, line: 143, baseType: !185, size: 4832, offset: 20800)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 4832, elements: !186)
!186 = !{!187}
!187 = !DISubrange(count: 604)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unkC84", scope: !149, file: !35, line: 144, baseType: !59, size: 32, offset: 25632)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unkC88", scope: !149, file: !35, line: 145, baseType: !190, size: 352, offset: 25664)
!190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 352, elements: !191)
!191 = !{!192}
!192 = !DISubrange(count: 44)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "holdNode", scope: !149, file: !35, line: 146, baseType: !39, size: 32, offset: 26016)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unkCB8", scope: !149, file: !35, line: 147, baseType: !195, size: 832, offset: 26048)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 832, elements: !196)
!196 = !{!197}
!197 = !DISubrange(count: 104)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "lean", scope: !149, file: !35, line: 148, baseType: !14, size: 128, offset: 26880)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "headRot", scope: !149, file: !35, line: 149, baseType: !14, size: 128, offset: 27008)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "neckRot", scope: !149, file: !35, line: 150, baseType: !14, size: 128, offset: 27136)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "headBlend", scope: !149, file: !35, line: 151, baseType: !59, size: 32, offset: 27264)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "neckBlend", scope: !149, file: !35, line: 152, baseType: !59, size: 32, offset: 27296)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "unkD58", scope: !149, file: !35, line: 153, baseType: !204, size: 4672, offset: 27328)
!204 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 4672, elements: !205)
!205 = !{!206}
!206 = !DISubrange(count: 584)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "unkFA0", scope: !149, file: !35, line: 154, baseType: !3, size: 32, offset: 32000)
!208 = !DILocation(line: 0, scope: !29)
!209 = !DILocation(line: 60, column: 46, scope: !29, atomGroup: 1, atomRank: 3)
!210 = !DILocation(line: 60, column: 40, scope: !29, atomGroup: 1, atomRank: 2)
!211 = !DILocation(line: 61, column: 38, scope: !29, atomGroup: 2, atomRank: 3)
!212 = !DILocation(line: 61, column: 38, scope: !29, atomGroup: 2, atomRank: 2)
!213 = !DILocation(line: 63, column: 28, scope: !29)
!214 = !DILocation(line: 63, column: 22, scope: !29)
!215 = !DILocation(line: 63, column: 5, scope: !29)
!216 = !DILocation(line: 64, column: 28, scope: !29)
!217 = !DILocation(line: 64, column: 22, scope: !29)
!218 = !DILocation(line: 64, column: 5, scope: !29)
!219 = !DILocation(line: 65, column: 10, scope: !29)
!220 = !DILocation(line: 65, column: 20, scope: !29, atomGroup: 3, atomRank: 1)
!221 = !DILocation(line: 66, column: 10, scope: !29)
!222 = !DILocation(line: 66, column: 20, scope: !29, atomGroup: 4, atomRank: 1)
!223 = !DILocation(line: 67, column: 46, scope: !29)
!224 = !DILocation(line: 67, column: 20, scope: !29)
!225 = !DILocation(line: 67, column: 53, scope: !29, atomGroup: 5, atomRank: 2)
!226 = !DILocation(line: 67, column: 11, scope: !29)
!227 = !DILocation(line: 67, column: 18, scope: !29, atomGroup: 5, atomRank: 1)
!228 = !DILocation(line: 68, column: 1, scope: !29, atomGroup: 6, atomRank: 1)
!229 = !DISubprogram(name: "BtlChar_GetObj", scope: !30, file: !30, line: 47, type: !230, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!230 = !DISubroutineType(types: !231)
!231 = !{!232, !33}
!232 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !148, size: 64)
!233 = !DISubprogram(name: "Quat_SetIdentity", scope: !5, file: !5, line: 30, type: !234, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!234 = !DISubroutineType(types: !235)
!235 = !{null, !236}
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!237 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !30, file: !30, line: 54, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!238 = !DISubroutineType(types: !239)
!239 = !{!59, !39}
!240 = distinct !DISubprogram(name: "BtlChar_UpdateLookOffset", scope: !30, file: !30, line: 71, type: !31, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !241, keyInstructions: true)
!241 = !{!242, !243, !244, !245, !246, !247}
!242 = !DILocalVariable(name: "chr", arg: 1, scope: !240, file: !30, line: 71, type: !33)
!243 = !DILocalVariable(name: "delta", scope: !240, file: !30, line: 72, type: !4)
!244 = !DILocalVariable(name: "offset", scope: !240, file: !30, line: 73, type: !4)
!245 = !DILocalVariable(name: "look", scope: !240, file: !30, line: 74, type: !145)
!246 = !DILocalVariable(name: "obj", scope: !240, file: !30, line: 75, type: !147)
!247 = !DILocalVariable(name: "node", scope: !248, file: !30, line: 80, type: !250)
!248 = distinct !DILexicalBlock(scope: !249, file: !30, line: 79, column: 12)
!249 = distinct !DILexicalBlock(scope: !240, file: !30, line: 77, column: 9)
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !251, size: 32)
!251 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlNode", file: !35, line: 120, baseType: !252)
!252 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlNode", file: !35, line: 112, size: 1408, elements: !253)
!253 = !{!254, !255, !256, !260, !261, !269, !270}
!254 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !252, file: !35, line: 113, baseType: !39, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !252, file: !35, line: 114, baseType: !81, size: 32, offset: 32)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !252, file: !35, line: 115, baseType: !257, size: 448, offset: 64)
!257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 448, elements: !258)
!258 = !{!259}
!259 = !DISubrange(count: 56)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !252, file: !35, line: 116, baseType: !4, size: 128, offset: 512)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !252, file: !35, line: 117, baseType: !262, size: 512, offset: 640)
!262 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !5, line: 27, baseType: !263)
!263 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !5, line: 25, size: 512, elements: !264)
!264 = !{!265}
!265 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !263, file: !5, line: 26, baseType: !266, size: 512)
!266 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !267)
!267 = !{!268, !268}
!268 = !DISubrange(count: 4)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !252, file: !35, line: 118, baseType: !4, size: 128, offset: 1152)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !252, file: !35, line: 119, baseType: !14, size: 128, offset: 1280)
!271 = distinct !DIAssignID()
!272 = !DILocation(line: 0, scope: !240)
!273 = distinct !DIAssignID()
!274 = !DILocation(line: 72, column: 5, scope: !240)
!275 = !DILocation(line: 73, column: 5, scope: !240)
!276 = !DILocation(line: 75, column: 38, scope: !240, atomGroup: 2, atomRank: 3)
!277 = !DILocation(line: 77, column: 9, scope: !249)
!278 = !DILocation(line: 77, column: 9, scope: !249, atomGroup: 3, atomRank: 2)
!279 = !DILocation(line: 77, column: 9, scope: !249, atomGroup: 3, atomRank: 1)
!280 = !DILocation(line: 0, scope: !29, inlinedAt: !281)
!281 = distinct !DILocation(line: 78, column: 9, scope: !282)
!282 = distinct !DILexicalBlock(scope: !249, file: !30, line: 77, column: 35)
!283 = !DILocation(line: 60, column: 46, scope: !29, inlinedAt: !281, atomGroup: 1, atomRank: 3)
!284 = !DILocation(line: 60, column: 40, scope: !29, inlinedAt: !281, atomGroup: 1, atomRank: 2)
!285 = !DILocation(line: 61, column: 38, scope: !29, inlinedAt: !281, atomGroup: 2, atomRank: 3)
!286 = !DILocation(line: 61, column: 38, scope: !29, inlinedAt: !281, atomGroup: 2, atomRank: 2)
!287 = !DILocation(line: 63, column: 28, scope: !29, inlinedAt: !281)
!288 = !DILocation(line: 63, column: 22, scope: !29, inlinedAt: !281)
!289 = !DILocation(line: 63, column: 5, scope: !29, inlinedAt: !281)
!290 = !DILocation(line: 64, column: 28, scope: !29, inlinedAt: !281)
!291 = !DILocation(line: 64, column: 22, scope: !29, inlinedAt: !281)
!292 = !DILocation(line: 64, column: 5, scope: !29, inlinedAt: !281)
!293 = !DILocation(line: 65, column: 10, scope: !29, inlinedAt: !281)
!294 = !DILocation(line: 65, column: 20, scope: !29, inlinedAt: !281, atomGroup: 3, atomRank: 1)
!295 = !DILocation(line: 66, column: 10, scope: !29, inlinedAt: !281)
!296 = !DILocation(line: 66, column: 20, scope: !29, inlinedAt: !281, atomGroup: 4, atomRank: 1)
!297 = !DILocation(line: 67, column: 46, scope: !29, inlinedAt: !281)
!298 = !DILocation(line: 67, column: 20, scope: !29, inlinedAt: !281)
!299 = !DILocation(line: 67, column: 53, scope: !29, inlinedAt: !281, atomGroup: 5, atomRank: 2)
!300 = !DILocation(line: 67, column: 11, scope: !29, inlinedAt: !281)
!301 = !DILocation(line: 67, column: 18, scope: !29, inlinedAt: !281, atomGroup: 5, atomRank: 1)
!302 = !DILocation(line: 79, column: 5, scope: !282)
!303 = !DILocation(line: 75, column: 38, scope: !240, atomGroup: 2, atomRank: 2)
!304 = !DILocation(line: 74, column: 46, scope: !240, atomGroup: 1, atomRank: 3)
!305 = !DILocation(line: 74, column: 40, scope: !240, atomGroup: 1, atomRank: 2)
!306 = !DILocation(line: 80, column: 44, scope: !248, atomGroup: 4, atomRank: 3)
!307 = !DILocation(line: 80, column: 44, scope: !248, atomGroup: 4, atomRank: 2)
!308 = !DILocation(line: 0, scope: !248)
!309 = !DILocation(line: 82, column: 31, scope: !248)
!310 = !DILocation(line: 82, column: 38, scope: !248)
!311 = !DILocation(line: 82, column: 48, scope: !248)
!312 = !DILocation(line: 82, column: 54, scope: !248)
!313 = !DILocation(line: 82, column: 40, scope: !248)
!314 = !DILocation(line: 82, column: 64, scope: !248)
!315 = !DILocation(line: 82, column: 56, scope: !248)
!316 = !DILocation(line: 82, column: 72, scope: !248)
!317 = !DILocation(line: 82, column: 22, scope: !248, atomGroup: 5, atomRank: 2)
!318 = !DILocation(line: 82, column: 22, scope: !248, atomGroup: 5, atomRank: 1)
!319 = !DILocation(line: 83, column: 27, scope: !248)
!320 = !DILocation(line: 83, column: 41, scope: !248)
!321 = !DILocation(line: 83, column: 9, scope: !248)
!322 = !DILocation(line: 84, column: 9, scope: !248)
!323 = !DILocation(line: 85, column: 9, scope: !248)
!324 = !DILocation(line: 86, column: 9, scope: !248)
!325 = !DILocation(line: 88, column: 1, scope: !240)
!326 = !DILocation(line: 88, column: 1, scope: !240, atomGroup: 6, atomRank: 1)
!327 = !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !35, file: !35, line: 84, type: !328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!328 = !DISubroutineType(types: !329)
!329 = !{!39}
!330 = !DISubprogram(name: "BtlObj_GetNode", scope: !30, file: !30, line: 56, type: !331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!331 = !DISubroutineType(types: !332)
!332 = !{!333, !232, !39}
!333 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !251, size: 64)
!334 = !DISubprogram(name: "Vec4_Sub", scope: !30, file: !30, line: 34, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!335 = !DISubroutineType(types: !336)
!336 = !{null, !337, !337, !337}
!337 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!338 = !DISubprogram(name: "Vec4_Scale", scope: !30, file: !30, line: 35, type: !339, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!339 = !DISubroutineType(types: !340)
!340 = !{null, !337, !337, !59}
!341 = !DISubprogram(name: "Vec4_Add", scope: !30, file: !30, line: 33, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!342 = distinct !DISubprogram(name: "BtlChar_SetLookEnabled", scope: !30, file: !30, line: 91, type: !343, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !345, keyInstructions: true)
!343 = !DISubroutineType(types: !344)
!344 = !{null, !33, !39}
!345 = !{!346, !347}
!346 = !DILocalVariable(name: "chr", arg: 1, scope: !342, file: !30, line: 91, type: !33)
!347 = !DILocalVariable(name: "enabled", arg: 2, scope: !342, file: !30, line: 91, type: !39)
!348 = !DILocation(line: 0, scope: !342)
!349 = !DILocation(line: 92, column: 15, scope: !342)
!350 = !DILocation(line: 92, column: 23, scope: !342, atomGroup: 1, atomRank: 1)
!351 = !DILocation(line: 93, column: 1, scope: !342, atomGroup: 2, atomRank: 1)
!352 = distinct !DISubprogram(name: "BtlChar_UpdateLook", scope: !30, file: !30, line: 96, type: !31, scopeLine: 96, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !353, keyInstructions: true)
!353 = !{!354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !370, !371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385}
!354 = !DILocalVariable(name: "chr", arg: 1, scope: !352, file: !30, line: 96, type: !33)
!355 = !DILocalVariable(name: "q0", scope: !352, file: !30, line: 97, type: !4)
!356 = !DILocalVariable(name: "q1", scope: !352, file: !30, line: 98, type: !4)
!357 = !DILocalVariable(name: "m", scope: !352, file: !30, line: 99, type: !262)
!358 = !DILocalVariable(name: "inv", scope: !352, file: !30, line: 100, type: !262)
!359 = !DILocalVariable(name: "other", scope: !352, file: !30, line: 101, type: !4)
!360 = !DILocalVariable(name: "rotm", scope: !352, file: !30, line: 102, type: !262)
!361 = !DILocalVariable(name: "target", scope: !352, file: !30, line: 103, type: !4)
!362 = !DILocalVariable(name: "local", scope: !352, file: !30, line: 104, type: !4)
!363 = !DILocalVariable(name: "fwd", scope: !352, file: !30, line: 105, type: !4)
!364 = !DILocalVariable(name: "axis", scope: !352, file: !30, line: 106, type: !4)
!365 = !DILocalVariable(name: "up", scope: !352, file: !30, line: 107, type: !4)
!366 = !DILocalVariable(name: "axes", scope: !352, file: !30, line: 108, type: !367)
!367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 256, elements: !368)
!368 = !{!369}
!369 = !DISubrange(count: 2)
!370 = !DILocalVariable(name: "head", scope: !352, file: !30, line: 109, type: !250)
!371 = !DILocalVariable(name: "neck", scope: !352, file: !30, line: 110, type: !250)
!372 = !DILocalVariable(name: "full", scope: !352, file: !30, line: 111, type: !39)
!373 = !DILocalVariable(name: "obj", scope: !352, file: !30, line: 112, type: !147)
!374 = !DILocalVariable(name: "look", scope: !352, file: !30, line: 113, type: !145)
!375 = !DILocalVariable(name: "active", scope: !352, file: !30, line: 114, type: !39)
!376 = !DILocalVariable(name: "headPitch", scope: !352, file: !30, line: 115, type: !59)
!377 = !DILocalVariable(name: "neckPitch", scope: !352, file: !30, line: 116, type: !59)
!378 = !DILocalVariable(name: "blend", scope: !352, file: !30, line: 117, type: !59)
!379 = !DILocalVariable(name: "angle", scope: !352, file: !30, line: 118, type: !59)
!380 = !DILocalVariable(name: "limA", scope: !352, file: !30, line: 119, type: !59)
!381 = !DILocalVariable(name: "limB", scope: !352, file: !30, line: 120, type: !59)
!382 = !DILocalVariable(name: "limC", scope: !352, file: !30, line: 121, type: !59)
!383 = !DILocalVariable(name: "down", scope: !352, file: !30, line: 122, type: !59)
!384 = !DILocalVariable(name: "i", scope: !352, file: !30, line: 123, type: !39)
!385 = !DILocalVariable(name: "pitch", scope: !386, file: !30, line: 165, type: !59)
!386 = distinct !DILexicalBlock(scope: !387, file: !30, line: 164, column: 17)
!387 = distinct !DILexicalBlock(scope: !352, file: !30, line: 164, column: 9)
!388 = distinct !DIAssignID()
!389 = !DILocation(line: 0, scope: !352)
!390 = distinct !DIAssignID()
!391 = distinct !DIAssignID()
!392 = distinct !DIAssignID()
!393 = distinct !DIAssignID()
!394 = distinct !DIAssignID()
!395 = distinct !DIAssignID()
!396 = distinct !DIAssignID()
!397 = distinct !DIAssignID()
!398 = distinct !DIAssignID()
!399 = distinct !DIAssignID()
!400 = distinct !DIAssignID()
!401 = !DILocation(line: 97, column: 5, scope: !352)
!402 = !DILocation(line: 98, column: 5, scope: !352)
!403 = !DILocation(line: 99, column: 5, scope: !352)
!404 = !DILocation(line: 100, column: 5, scope: !352)
!405 = !DILocation(line: 101, column: 5, scope: !352)
!406 = !DILocation(line: 102, column: 5, scope: !352)
!407 = !DILocation(line: 103, column: 5, scope: !352)
!408 = !DILocation(line: 104, column: 5, scope: !352)
!409 = !DILocation(line: 105, column: 5, scope: !352)
!410 = !DILocation(line: 106, column: 5, scope: !352)
!411 = !DILocation(line: 107, column: 5, scope: !352)
!412 = !DILocation(line: 108, column: 5, scope: !352)
!413 = !DILocation(line: 113, column: 46, scope: !352, atomGroup: 1, atomRank: 3)
!414 = !DILocation(line: 113, column: 40, scope: !352, atomGroup: 1, atomRank: 2)
!415 = !DILocation(line: 125, column: 11, scope: !352, atomGroup: 2, atomRank: 3)
!416 = !DILocation(line: 125, column: 11, scope: !352, atomGroup: 2, atomRank: 2)
!417 = !DILocation(line: 126, column: 22, scope: !352)
!418 = !DILocation(line: 126, column: 29, scope: !352)
!419 = !DILocation(line: 126, column: 17, scope: !352)
!420 = !DILocation(line: 126, column: 39, scope: !352)
!421 = !DILocation(line: 126, column: 55, scope: !352, atomGroup: 3, atomRank: 2)
!422 = !DILocation(line: 127, column: 29, scope: !352)
!423 = !DILocation(line: 127, column: 17, scope: !352)
!424 = !DILocation(line: 127, column: 39, scope: !352)
!425 = !DILocation(line: 127, column: 55, scope: !352, atomGroup: 4, atomRank: 2)
!426 = !DILocation(line: 130, column: 10, scope: !427)
!427 = distinct !DILexicalBlock(scope: !352, file: !30, line: 130, column: 9)
!428 = !DILocation(line: 130, column: 10, scope: !427, atomGroup: 7, atomRank: 2)
!429 = !DILocation(line: 134, column: 15, scope: !430)
!430 = distinct !DILexicalBlock(scope: !352, file: !30, line: 134, column: 9)
!431 = !DILocation(line: 134, column: 23, scope: !430, atomGroup: 10, atomRank: 2)
!432 = !DILocation(line: 138, column: 9, scope: !433)
!433 = distinct !DILexicalBlock(scope: !352, file: !30, line: 138, column: 9)
!434 = !DILocation(line: 138, column: 9, scope: !433, atomGroup: 13, atomRank: 2)
!435 = !DILocation(line: 138, column: 9, scope: !433, atomGroup: 13, atomRank: 1)
!436 = !DILocation(line: 142, column: 12, scope: !352, atomGroup: 16, atomRank: 3)
!437 = !DILocation(line: 142, column: 12, scope: !352, atomGroup: 16, atomRank: 2)
!438 = !DILocation(line: 143, column: 12, scope: !352, atomGroup: 17, atomRank: 3)
!439 = !DILocation(line: 143, column: 12, scope: !352, atomGroup: 17, atomRank: 2)
!440 = !DILocation(line: 145, column: 51, scope: !352)
!441 = !DILocation(line: 145, column: 20, scope: !352)
!442 = !DILocation(line: 145, column: 5, scope: !352)
!443 = !DILocation(line: 146, column: 51, scope: !352)
!444 = !DILocation(line: 146, column: 20, scope: !352)
!445 = !DILocation(line: 146, column: 5, scope: !352)
!446 = !DILocation(line: 147, column: 25, scope: !352)
!447 = !DILocation(line: 147, column: 18, scope: !352)
!448 = !DILocation(line: 147, column: 5, scope: !352)
!449 = !DILocation(line: 148, column: 5, scope: !352)
!450 = !DILocation(line: 149, column: 5, scope: !352)
!451 = !DILocation(line: 150, column: 5, scope: !352)
!452 = !DILocation(line: 151, column: 5, scope: !352)
!453 = !DILocation(line: 152, column: 5, scope: !352)
!454 = !DILocation(line: 153, column: 5, scope: !352)
!455 = !DILocation(line: 154, column: 5, scope: !352)
!456 = !DILocation(line: 155, column: 5, scope: !352)
!457 = !DILocation(line: 156, column: 5, scope: !352)
!458 = !DILocation(line: 157, column: 12, scope: !352)
!459 = !DILocation(line: 157, column: 14, scope: !352, atomGroup: 19, atomRank: 1)
!460 = distinct !DIAssignID()
!461 = !DILocation(line: 158, column: 15, scope: !462)
!462 = distinct !DILexicalBlock(scope: !352, file: !30, line: 158, column: 9)
!463 = !DILocation(line: 158, column: 9, scope: !462, atomGroup: 20, atomRank: 2)
!464 = !DILocation(line: 0, scope: !462)
!465 = !DILocation(line: 158, column: 9, scope: !462, atomGroup: 20, atomRank: 1)
!466 = !DILocation(line: 159, column: 9, scope: !467)
!467 = distinct !DILexicalBlock(scope: !462, file: !30, line: 158, column: 21)
!468 = !DILocation(line: 160, column: 5, scope: !467)
!469 = !DILocation(line: 161, column: 9, scope: !470)
!470 = distinct !DILexicalBlock(scope: !462, file: !30, line: 160, column: 12)
!471 = !DILocation(line: 163, column: 15, scope: !352)
!472 = !DILocation(line: 163, column: 17, scope: !352, atomGroup: 21, atomRank: 1)
!473 = !DILocation(line: 164, column: 9, scope: !387, atomGroup: 22, atomRank: 2)
!474 = !DILocation(line: 164, column: 9, scope: !387, atomGroup: 22, atomRank: 1)
!475 = !DILocation(line: 163, column: 11, scope: !352)
!476 = !DILocation(line: 167, column: 9, scope: !386)
!477 = !DILocation(line: 168, column: 35, scope: !386)
!478 = !DILocation(line: 168, column: 9, scope: !386)
!479 = !DILocation(line: 169, column: 9, scope: !386)
!480 = !DILocation(line: 170, column: 19, scope: !481)
!481 = distinct !DILexicalBlock(scope: !386, file: !30, line: 170, column: 13)
!482 = !DILocation(line: 170, column: 13, scope: !481, atomGroup: 23, atomRank: 2)
!483 = !DILocation(line: 179, column: 36, scope: !386)
!484 = !DILocation(line: 179, column: 29, scope: !386)
!485 = !DILocation(line: 179, column: 46, scope: !386)
!486 = !DILocation(line: 179, column: 39, scope: !386)
!487 = !DILocation(line: 179, column: 17, scope: !386, atomGroup: 30, atomRank: 2)
!488 = !DILocation(line: 180, column: 35, scope: !386)
!489 = !DILocation(line: 180, column: 18, scope: !386)
!490 = !DILocation(line: 0, scope: !386)
!491 = !DILocation(line: 181, column: 18, scope: !386)
!492 = !DILocation(line: 181, column: 36, scope: !386)
!493 = !DILocation(line: 181, column: 15, scope: !386, atomGroup: 32, atomRank: 2)
!494 = !DILocation(line: 182, column: 13, scope: !495)
!495 = distinct !DILexicalBlock(scope: !386, file: !30, line: 182, column: 13)
!496 = !DILocation(line: 182, column: 19, scope: !495, atomGroup: 33, atomRank: 2)
!497 = !DILocation(line: 182, column: 27, scope: !495, atomGroup: 33, atomRank: 1)
!498 = !DILocation(line: 183, column: 24, scope: !499)
!499 = distinct !DILexicalBlock(scope: !500, file: !30, line: 183, column: 17)
!500 = distinct !DILexicalBlock(scope: !495, file: !30, line: 182, column: 76)
!501 = !DILocation(line: 183, column: 18, scope: !499, atomGroup: 37, atomRank: 2)
!502 = !DILocation(line: 183, column: 17, scope: !499, atomGroup: 37, atomRank: 1)
!503 = !DILocation(line: 184, column: 17, scope: !504)
!504 = distinct !DILexicalBlock(scope: !499, file: !30, line: 183, column: 34)
!505 = !DILocation(line: 185, column: 42, scope: !504)
!506 = !DILocation(line: 185, column: 50, scope: !504)
!507 = !DILocation(line: 185, column: 25, scope: !504, atomGroup: 38, atomRank: 2)
!508 = !DILocation(line: 186, column: 58, scope: !509)
!509 = distinct !DILexicalBlock(scope: !504, file: !30, line: 186, column: 21)
!510 = !DILocation(line: 186, column: 79, scope: !509)
!511 = !DILocation(line: 186, column: 56, scope: !509)
!512 = !DILocation(line: 186, column: 32, scope: !509)
!513 = !DILocation(line: 186, column: 21, scope: !509)
!514 = !DILocation(line: 186, column: 89, scope: !509, atomGroup: 39, atomRank: 2)
!515 = !DILocation(line: 186, column: 89, scope: !509, atomGroup: 39, atomRank: 1)
!516 = !DILocation(line: 187, column: 36, scope: !517, atomGroup: 40, atomRank: 1)
!517 = distinct !DILexicalBlock(scope: !509, file: !30, line: 186, column: 106)
!518 = !DILocation(line: 188, column: 17, scope: !517)
!519 = !DILocation(line: 191, column: 28, scope: !520, atomGroup: 41, atomRank: 1)
!520 = distinct !DILexicalBlock(scope: !495, file: !30, line: 190, column: 16)
!521 = !DILocation(line: 193, column: 13, scope: !522, atomGroup: 71, atomRank: 1)
!522 = distinct !DILexicalBlock(scope: !386, file: !30, line: 193, column: 13)
!523 = !DILocation(line: 193, column: 19, scope: !522)
!524 = !DILocation(line: 193, column: 13, scope: !522, atomGroup: 42, atomRank: 2)
!525 = !DILocation(line: 193, column: 13, scope: !522, atomGroup: 42, atomRank: 1)
!526 = !DILocation(line: 194, column: 27, scope: !527)
!527 = distinct !DILexicalBlock(scope: !522, file: !30, line: 193, column: 29)
!528 = !DILocation(line: 194, column: 34, scope: !527)
!529 = !DILocation(line: 194, column: 22, scope: !527)
!530 = !DILocation(line: 194, column: 46, scope: !527)
!531 = !DILocation(line: 194, column: 20, scope: !527, atomGroup: 43, atomRank: 2)
!532 = !DILocation(line: 195, column: 32, scope: !527)
!533 = !DILocation(line: 195, column: 20, scope: !527)
!534 = !DILocation(line: 195, column: 42, scope: !527)
!535 = !DILocation(line: 195, column: 58, scope: !527, atomGroup: 44, atomRank: 2)
!536 = !DILocation(line: 196, column: 32, scope: !527)
!537 = !DILocation(line: 196, column: 20, scope: !527)
!538 = !DILocation(line: 196, column: 43, scope: !527)
!539 = !DILocation(line: 196, column: 59, scope: !527, atomGroup: 45, atomRank: 2)
!540 = !DILocation(line: 197, column: 13, scope: !527)
!541 = !DILocation(line: 198, column: 13, scope: !527)
!542 = !DILocation(line: 199, column: 13, scope: !527)
!543 = !DILocation(line: 200, column: 39, scope: !527)
!544 = !DILocation(line: 200, column: 22, scope: !527)
!545 = !DILocation(line: 200, column: 21, scope: !527, atomGroup: 46, atomRank: 2)
!546 = !DILocation(line: 201, column: 52, scope: !527)
!547 = !DILocation(line: 201, column: 45, scope: !527)
!548 = !DILocation(line: 201, column: 62, scope: !527)
!549 = !DILocation(line: 201, column: 55, scope: !527)
!550 = !DILocation(line: 201, column: 33, scope: !527)
!551 = !DILocation(line: 201, column: 22, scope: !527)
!552 = !DILocation(line: 201, column: 74, scope: !527)
!553 = !DILocation(line: 201, column: 66, scope: !527)
!554 = !DILocation(line: 201, column: 76, scope: !527)
!555 = !DILocation(line: 201, column: 19, scope: !527, atomGroup: 47, atomRank: 2)
!556 = !DILocation(line: 202, column: 22, scope: !557, atomGroup: 48, atomRank: 2)
!557 = distinct !DILexicalBlock(scope: !527, file: !30, line: 202, column: 17)
!558 = !DILocation(line: 202, column: 22, scope: !557, atomGroup: 48, atomRank: 1)
!559 = !DILocation(line: 203, column: 62, scope: !560)
!560 = distinct !DILexicalBlock(scope: !557, file: !30, line: 202, column: 31)
!561 = !DILocation(line: 203, column: 17, scope: !560)
!562 = !DILocation(line: 204, column: 13, scope: !560)
!563 = !DILocation(line: 205, column: 23, scope: !564, atomGroup: 49, atomRank: 2)
!564 = distinct !DILexicalBlock(scope: !527, file: !30, line: 205, column: 17)
!565 = !DILocation(line: 205, column: 23, scope: !564, atomGroup: 49, atomRank: 1)
!566 = !DILocation(line: 206, column: 62, scope: !567)
!567 = distinct !DILexicalBlock(scope: !564, file: !30, line: 205, column: 31)
!568 = !DILocation(line: 206, column: 17, scope: !567)
!569 = !DILocation(line: 207, column: 13, scope: !567)
!570 = !DILocation(line: 208, column: 57, scope: !527)
!571 = !DILocation(line: 208, column: 13, scope: !527)
!572 = !DILocation(line: 209, column: 23, scope: !527)
!573 = !DILocation(line: 209, column: 13, scope: !527)
!574 = !DILocation(line: 211, column: 44, scope: !575)
!575 = distinct !DILexicalBlock(scope: !576, file: !30, line: 210, column: 37)
!576 = distinct !DILexicalBlock(scope: !527, file: !30, line: 210, column: 13)
!577 = !DILocation(line: 211, column: 37, scope: !575)
!578 = !DILocation(line: 211, column: 54, scope: !575)
!579 = !DILocation(line: 211, column: 47, scope: !575)
!580 = !DILocation(line: 211, column: 25, scope: !575, atomGroup: 53, atomRank: 2)
!581 = !DILocation(line: 212, column: 27, scope: !582, atomGroup: 54, atomRank: 2)
!582 = distinct !DILexicalBlock(scope: !575, file: !30, line: 212, column: 21)
!583 = !DILocation(line: 212, column: 27, scope: !582, atomGroup: 54, atomRank: 1)
!584 = !DILocation(line: 213, column: 69, scope: !585)
!585 = distinct !DILexicalBlock(scope: !582, file: !30, line: 212, column: 36)
!586 = !DILocation(line: 213, column: 21, scope: !585)
!587 = !DILocation(line: 214, column: 17, scope: !585)
!588 = !DILocation(line: 215, column: 26, scope: !589, atomGroup: 55, atomRank: 2)
!589 = distinct !DILexicalBlock(scope: !575, file: !30, line: 215, column: 21)
!590 = !DILocation(line: 215, column: 26, scope: !589, atomGroup: 55, atomRank: 1)
!591 = !DILocation(line: 216, column: 68, scope: !592)
!592 = distinct !DILexicalBlock(scope: !589, file: !30, line: 215, column: 35)
!593 = !DILocation(line: 216, column: 21, scope: !592)
!594 = !DILocation(line: 217, column: 17, scope: !592)
!595 = !DILocation(line: 211, column: 25, scope: !575, atomGroup: 74, atomRank: 2)
!596 = !DILocation(line: 212, column: 27, scope: !582, atomGroup: 75, atomRank: 2)
!597 = !DILocation(line: 212, column: 27, scope: !582, atomGroup: 75, atomRank: 1)
!598 = !DILocation(line: 215, column: 26, scope: !589, atomGroup: 76, atomRank: 2)
!599 = !DILocation(line: 215, column: 26, scope: !589, atomGroup: 76, atomRank: 1)
!600 = !DILocation(line: 219, column: 13, scope: !527)
!601 = !DILocation(line: 220, column: 102, scope: !527)
!602 = !DILocation(line: 220, column: 13, scope: !527)
!603 = !DILocation(line: 221, column: 13, scope: !527)
!604 = !DILocation(line: 222, column: 102, scope: !527)
!605 = !DILocation(line: 222, column: 13, scope: !527)
!606 = !DILocation(line: 223, column: 13, scope: !527)
!607 = !DILocation(line: 224, column: 53, scope: !527)
!608 = !DILocation(line: 224, column: 23, scope: !527)
!609 = !DILocation(line: 224, column: 13, scope: !527)
!610 = !DILocation(line: 225, column: 53, scope: !527)
!611 = !DILocation(line: 225, column: 23, scope: !527)
!612 = !DILocation(line: 225, column: 13, scope: !527)
!613 = !DILocation(line: 226, column: 19, scope: !527)
!614 = !DILocation(line: 226, column: 25, scope: !527)
!615 = !DILocation(line: 226, column: 25, scope: !527, atomGroup: 58, atomRank: 2)
!616 = !DILocation(line: 226, column: 25, scope: !527, atomGroup: 58, atomRank: 1)
!617 = !DILocation(line: 227, column: 19, scope: !527)
!618 = !DILocation(line: 227, column: 25, scope: !527)
!619 = !DILocation(line: 227, column: 25, scope: !527, atomGroup: 59, atomRank: 2)
!620 = !DILocation(line: 227, column: 25, scope: !527, atomGroup: 59, atomRank: 1)
!621 = !DILocation(line: 229, column: 17, scope: !622, atomGroup: 61, atomRank: 1)
!622 = distinct !DILexicalBlock(scope: !527, file: !30, line: 229, column: 17)
!623 = !DILocation(line: 232, column: 9, scope: !527)
!624 = !DILocation(line: 234, column: 15, scope: !625)
!625 = distinct !DILexicalBlock(scope: !387, file: !30, line: 233, column: 12)
!626 = !DILocation(line: 234, column: 24, scope: !625, atomGroup: 63, atomRank: 1)
!627 = !DILocation(line: 236, column: 15, scope: !628)
!628 = distinct !DILexicalBlock(scope: !352, file: !30, line: 236, column: 9)
!629 = !DILocation(line: 236, column: 9, scope: !628, atomGroup: 64, atomRank: 2)
!630 = !DILocation(line: 0, scope: !628)
!631 = !DILocation(line: 236, column: 9, scope: !628, atomGroup: 64, atomRank: 1)
!632 = !DILocation(line: 237, column: 24, scope: !633, atomGroup: 65, atomRank: 1)
!633 = distinct !DILexicalBlock(scope: !628, file: !30, line: 236, column: 21)
!634 = !DILocation(line: 238, column: 14, scope: !633)
!635 = !DILocation(line: 238, column: 24, scope: !633, atomGroup: 66, atomRank: 1)
!636 = !DILocation(line: 239, column: 5, scope: !633)
!637 = !DILocation(line: 240, column: 41, scope: !638)
!638 = distinct !DILexicalBlock(scope: !628, file: !30, line: 239, column: 12)
!639 = !DILocation(line: 240, column: 34, scope: !638)
!640 = !DILocation(line: 240, column: 52, scope: !638)
!641 = !DILocation(line: 240, column: 24, scope: !638, atomGroup: 67, atomRank: 2)
!642 = !DILocation(line: 240, column: 24, scope: !638, atomGroup: 67, atomRank: 1)
!643 = !DILocation(line: 241, column: 41, scope: !638)
!644 = !DILocation(line: 241, column: 34, scope: !638)
!645 = !DILocation(line: 241, column: 52, scope: !638)
!646 = !DILocation(line: 241, column: 24, scope: !638, atomGroup: 68, atomRank: 2)
!647 = !DILocation(line: 241, column: 24, scope: !638, atomGroup: 68, atomRank: 1)
!648 = !DILocation(line: 243, column: 1, scope: !352)
!649 = !DILocation(line: 243, column: 1, scope: !352, atomGroup: 69, atomRank: 1)
!650 = !DISubprogram(name: "BtlChar_TestFlag", scope: !30, file: !30, line: 49, type: !651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!651 = !DISubroutineType(types: !652)
!652 = !{!39, !33, !39}
!653 = !DISubprogram(name: "Vec4_Copy", scope: !30, file: !30, line: 32, type: !654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!654 = !DISubroutineType(types: !655)
!655 = !{null, !337, !337}
!656 = !DISubprogram(name: "Mtx_Copy", scope: !30, file: !30, line: 41, type: !657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!657 = !DISubroutineType(types: !658)
!658 = !{null, !659, !659}
!659 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !262, size: 64)
!660 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !30, file: !30, line: 38, type: !661, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!661 = !DISubroutineType(types: !662)
!662 = !{null, !659}
!663 = !DISubprogram(name: "Mtx_RotateX", scope: !30, file: !30, line: 43, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!664 = !DISubroutineType(types: !665)
!665 = !{null, !659, !659, !59}
!666 = !DISubprogram(name: "Mtx_Mul", scope: !30, file: !30, line: 40, type: !667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!667 = !DISubroutineType(types: !668)
!668 = !{null, !659, !659, !659}
!669 = !DISubprogram(name: "Mtx_InverseRT", scope: !30, file: !30, line: 42, type: !657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!670 = !DISubprogram(name: "BtlOpp_GetDelta", scope: !30, file: !30, line: 52, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!671 = !DISubroutineType(types: !672)
!672 = !{null, !33, !337}
!673 = !DISubprogram(name: "BtlOpp_GetUnk15A0", scope: !30, file: !30, line: 53, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!674 = !DISubprogram(name: "Vec3_Normalize", scope: !30, file: !30, line: 36, type: !654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!675 = !DISubprogram(name: "Vec4_Lerp", scope: !30, file: !30, line: 44, type: !676, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!676 = !DISubroutineType(types: !677)
!677 = !{null, !337, !337, !337, !59}
!678 = !DISubprogram(name: "Vec4_Set", scope: !30, file: !30, line: 31, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!679 = !DISubroutineType(types: !680)
!680 = !{null, !337, !59, !59, !59, !59}
!681 = !DISubprogram(name: "Mtx_MulVec4", scope: !30, file: !30, line: 39, type: !682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!682 = !DISubroutineType(types: !683)
!683 = !{null, !337, !659, !337}
!684 = !DISubprogram(name: "Port_atan2f", scope: !30, file: !30, line: 27, type: !685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!685 = !DISubroutineType(types: !686)
!686 = !{!9, !59, !59}
!687 = !DISubprogram(name: "Port_asinf", scope: !30, file: !30, line: 28, type: !688, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!688 = !DISubroutineType(types: !689)
!689 = !{!9, !59}
!690 = !DISubprogram(name: "Port_fabsf", scope: !30, file: !30, line: 29, type: !688, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!691 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !30, file: !30, line: 50, type: !692, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!692 = !DISubroutineType(types: !693)
!693 = !{!59, !59}
!694 = !DISubprogram(name: "BtlChar_GetPos", scope: !30, file: !30, line: 48, type: !695, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!695 = !DISubroutineType(types: !696)
!696 = !{!697, !33}
!697 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!698 = !DISubprogram(name: "Vec3_Cross", scope: !30, file: !30, line: 37, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!699 = !DISubprogram(name: "Vec3_RotateAxis", scope: !30, file: !30, line: 45, type: !676, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubprogram(name: "Quat_FromVectors", scope: !5, file: !5, line: 32, type: !701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!701 = !DISubroutineType(types: !702)
!702 = !{null, !236, !337, !337, !9}
!703 = !DISubprogram(name: "Quat_FromAxisAngle", scope: !5, file: !5, line: 31, type: !704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!704 = !DISubroutineType(types: !705)
!705 = !{null, !236, !9, !9, !9, !9}
!706 = !DISubprogram(name: "Quat_Mul", scope: !5, file: !5, line: 39, type: !707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!707 = !DISubroutineType(types: !708)
!708 = !{null, !236, !236, !236}
!709 = distinct !DISubprogram(name: "BtlChar_UpdateLookAlt", scope: !30, file: !30, line: 246, type: !31, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !710, keyInstructions: true)
!710 = !{!711, !712, !713, !714, !715, !716, !717, !718, !719, !720, !721, !722, !723, !724, !725, !726, !727, !728, !729, !730, !731, !732, !733, !740, !743, !744}
!711 = !DILocalVariable(name: "chr", arg: 1, scope: !709, file: !30, line: 246, type: !33)
!712 = !DILocalVariable(name: "q0", scope: !709, file: !30, line: 247, type: !4)
!713 = !DILocalVariable(name: "q1", scope: !709, file: !30, line: 248, type: !4)
!714 = !DILocalVariable(name: "m", scope: !709, file: !30, line: 249, type: !262)
!715 = !DILocalVariable(name: "inv", scope: !709, file: !30, line: 250, type: !262)
!716 = !DILocalVariable(name: "other", scope: !709, file: !30, line: 251, type: !4)
!717 = !DILocalVariable(name: "target", scope: !709, file: !30, line: 252, type: !4)
!718 = !DILocalVariable(name: "local", scope: !709, file: !30, line: 253, type: !4)
!719 = !DILocalVariable(name: "tmp", scope: !709, file: !30, line: 254, type: !4)
!720 = !DILocalVariable(name: "full", scope: !709, file: !30, line: 255, type: !39)
!721 = !DILocalVariable(name: "obj", scope: !709, file: !30, line: 256, type: !147)
!722 = !DILocalVariable(name: "look", scope: !709, file: !30, line: 257, type: !145)
!723 = !DILocalVariable(name: "active", scope: !709, file: !30, line: 258, type: !39)
!724 = !DILocalVariable(name: "head", scope: !709, file: !30, line: 259, type: !250)
!725 = !DILocalVariable(name: "neck", scope: !709, file: !30, line: 260, type: !250)
!726 = !DILocalVariable(name: "headPitch", scope: !709, file: !30, line: 261, type: !59)
!727 = !DILocalVariable(name: "blend", scope: !709, file: !30, line: 262, type: !59)
!728 = !DILocalVariable(name: "yaw", scope: !709, file: !30, line: 263, type: !59)
!729 = !DILocalVariable(name: "pitch", scope: !709, file: !30, line: 264, type: !59)
!730 = !DILocalVariable(name: "yawMax", scope: !709, file: !30, line: 265, type: !59)
!731 = !DILocalVariable(name: "upMax", scope: !709, file: !30, line: 266, type: !59)
!732 = !DILocalVariable(name: "downMax", scope: !709, file: !30, line: 267, type: !59)
!733 = !DILocalVariable(name: "dir", scope: !734, file: !30, line: 321, type: !59)
!734 = distinct !DILexicalBlock(scope: !735, file: !30, line: 320, column: 34)
!735 = distinct !DILexicalBlock(scope: !736, file: !30, line: 320, column: 17)
!736 = distinct !DILexicalBlock(scope: !737, file: !30, line: 319, column: 80)
!737 = distinct !DILexicalBlock(scope: !738, file: !30, line: 319, column: 13)
!738 = distinct !DILexicalBlock(scope: !739, file: !30, line: 304, column: 17)
!739 = distinct !DILexicalBlock(scope: !709, file: !30, line: 304, column: 9)
!740 = !DILocalVariable(name: "up", scope: !741, file: !30, line: 333, type: !59)
!741 = distinct !DILexicalBlock(scope: !742, file: !30, line: 332, column: 29)
!742 = distinct !DILexicalBlock(scope: !738, file: !30, line: 332, column: 13)
!743 = !DILocalVariable(name: "down", scope: !741, file: !30, line: 334, type: !59)
!744 = !DILocalVariable(name: "side", scope: !741, file: !30, line: 335, type: !59)
!745 = distinct !DIAssignID()
!746 = !DILocation(line: 0, scope: !709)
!747 = distinct !DIAssignID()
!748 = distinct !DIAssignID()
!749 = distinct !DIAssignID()
!750 = distinct !DIAssignID()
!751 = distinct !DIAssignID()
!752 = distinct !DIAssignID()
!753 = distinct !DIAssignID()
!754 = !DILocation(line: 247, column: 5, scope: !709)
!755 = !DILocation(line: 248, column: 5, scope: !709)
!756 = !DILocation(line: 249, column: 5, scope: !709)
!757 = !DILocation(line: 250, column: 5, scope: !709)
!758 = !DILocation(line: 251, column: 5, scope: !709)
!759 = !DILocation(line: 252, column: 5, scope: !709)
!760 = !DILocation(line: 253, column: 5, scope: !709)
!761 = !DILocation(line: 254, column: 5, scope: !709)
!762 = !DILocation(line: 257, column: 46, scope: !709, atomGroup: 1, atomRank: 3)
!763 = !DILocation(line: 257, column: 40, scope: !709, atomGroup: 1, atomRank: 2)
!764 = !DILocation(line: 269, column: 11, scope: !709, atomGroup: 2, atomRank: 3)
!765 = !DILocation(line: 269, column: 11, scope: !709, atomGroup: 2, atomRank: 2)
!766 = !DILocation(line: 270, column: 22, scope: !709)
!767 = !DILocation(line: 270, column: 29, scope: !709)
!768 = !DILocation(line: 270, column: 17, scope: !709)
!769 = !DILocation(line: 270, column: 39, scope: !709)
!770 = !DILocation(line: 270, column: 55, scope: !709, atomGroup: 3, atomRank: 2)
!771 = !DILocation(line: 273, column: 10, scope: !772)
!772 = distinct !DILexicalBlock(scope: !709, file: !30, line: 273, column: 9)
!773 = !DILocation(line: 273, column: 10, scope: !772, atomGroup: 6, atomRank: 2)
!774 = !DILocation(line: 277, column: 15, scope: !775)
!775 = distinct !DILexicalBlock(scope: !709, file: !30, line: 277, column: 9)
!776 = !DILocation(line: 277, column: 23, scope: !775, atomGroup: 9, atomRank: 2)
!777 = !DILocation(line: 281, column: 9, scope: !778)
!778 = distinct !DILexicalBlock(scope: !709, file: !30, line: 281, column: 9)
!779 = !DILocation(line: 281, column: 9, scope: !778, atomGroup: 12, atomRank: 2)
!780 = !DILocation(line: 281, column: 9, scope: !778, atomGroup: 12, atomRank: 1)
!781 = !DILocation(line: 285, column: 12, scope: !709, atomGroup: 15, atomRank: 3)
!782 = !DILocation(line: 285, column: 12, scope: !709, atomGroup: 15, atomRank: 2)
!783 = !DILocation(line: 286, column: 12, scope: !709, atomGroup: 16, atomRank: 3)
!784 = !DILocation(line: 286, column: 12, scope: !709, atomGroup: 16, atomRank: 2)
!785 = !DILocation(line: 287, column: 51, scope: !709)
!786 = !DILocation(line: 287, column: 20, scope: !709)
!787 = !DILocation(line: 287, column: 5, scope: !709)
!788 = !DILocation(line: 289, column: 51, scope: !709)
!789 = !DILocation(line: 289, column: 20, scope: !709)
!790 = !DILocation(line: 289, column: 5, scope: !709)
!791 = !DILocation(line: 290, column: 25, scope: !709)
!792 = !DILocation(line: 290, column: 18, scope: !709)
!793 = !DILocation(line: 290, column: 5, scope: !709)
!794 = !DILocation(line: 291, column: 5, scope: !709)
!795 = !DILocation(line: 292, column: 5, scope: !709)
!796 = !DILocation(line: 293, column: 5, scope: !709)
!797 = !DILocation(line: 294, column: 5, scope: !709)
!798 = !DILocation(line: 295, column: 5, scope: !709)
!799 = !DILocation(line: 296, column: 5, scope: !709)
!800 = !DILocation(line: 297, column: 12, scope: !709)
!801 = !DILocation(line: 297, column: 14, scope: !709, atomGroup: 18, atomRank: 1)
!802 = distinct !DIAssignID()
!803 = !DILocation(line: 298, column: 15, scope: !804)
!804 = distinct !DILexicalBlock(scope: !709, file: !30, line: 298, column: 9)
!805 = !DILocation(line: 298, column: 9, scope: !804, atomGroup: 19, atomRank: 2)
!806 = !DILocation(line: 0, scope: !804)
!807 = !DILocation(line: 298, column: 9, scope: !804, atomGroup: 19, atomRank: 1)
!808 = !DILocation(line: 299, column: 9, scope: !809)
!809 = distinct !DILexicalBlock(scope: !804, file: !30, line: 298, column: 21)
!810 = !DILocation(line: 300, column: 5, scope: !809)
!811 = !DILocation(line: 301, column: 9, scope: !812)
!812 = distinct !DILexicalBlock(scope: !804, file: !30, line: 300, column: 12)
!813 = !DILocation(line: 303, column: 15, scope: !709)
!814 = !DILocation(line: 303, column: 17, scope: !709, atomGroup: 20, atomRank: 1)
!815 = !DILocation(line: 304, column: 9, scope: !739, atomGroup: 21, atomRank: 2)
!816 = !DILocation(line: 304, column: 9, scope: !739, atomGroup: 21, atomRank: 1)
!817 = !DILocation(line: 303, column: 11, scope: !709)
!818 = !DILocation(line: 305, column: 35, scope: !738)
!819 = !DILocation(line: 305, column: 9, scope: !738)
!820 = !DILocation(line: 306, column: 9, scope: !738)
!821 = !DILocation(line: 307, column: 19, scope: !822)
!822 = distinct !DILexicalBlock(scope: !738, file: !30, line: 307, column: 13)
!823 = !DILocation(line: 307, column: 13, scope: !822, atomGroup: 22, atomRank: 2)
!824 = !DILocation(line: 316, column: 34, scope: !738)
!825 = !DILocation(line: 316, column: 27, scope: !738)
!826 = !DILocation(line: 316, column: 44, scope: !738)
!827 = !DILocation(line: 316, column: 37, scope: !738)
!828 = !DILocation(line: 316, column: 15, scope: !738, atomGroup: 29, atomRank: 2)
!829 = !DILocation(line: 317, column: 35, scope: !738)
!830 = !DILocation(line: 317, column: 18, scope: !738)
!831 = !DILocation(line: 318, column: 18, scope: !738)
!832 = !DILocation(line: 318, column: 34, scope: !738)
!833 = !DILocation(line: 318, column: 15, scope: !738, atomGroup: 31, atomRank: 2)
!834 = !DILocation(line: 319, column: 13, scope: !737)
!835 = !DILocation(line: 319, column: 21, scope: !737, atomGroup: 32, atomRank: 2)
!836 = !DILocation(line: 319, column: 27, scope: !737, atomGroup: 32, atomRank: 1)
!837 = !DILocation(line: 320, column: 24, scope: !735)
!838 = !DILocation(line: 320, column: 18, scope: !735, atomGroup: 36, atomRank: 2)
!839 = !DILocation(line: 320, column: 17, scope: !735, atomGroup: 36, atomRank: 1)
!840 = !DILocation(line: 323, column: 17, scope: !734)
!841 = !DILocation(line: 324, column: 39, scope: !734)
!842 = !DILocation(line: 324, column: 46, scope: !734)
!843 = !DILocation(line: 324, column: 23, scope: !734, atomGroup: 37, atomRank: 2)
!844 = !DILocation(line: 0, scope: !734)
!845 = !DILocation(line: 325, column: 56, scope: !846)
!846 = distinct !DILexicalBlock(scope: !734, file: !30, line: 325, column: 21)
!847 = !DILocation(line: 325, column: 77, scope: !846)
!848 = !DILocation(line: 325, column: 54, scope: !846)
!849 = !DILocation(line: 325, column: 32, scope: !846)
!850 = !DILocation(line: 325, column: 21, scope: !846)
!851 = !DILocation(line: 325, column: 87, scope: !846, atomGroup: 38, atomRank: 2)
!852 = !DILocation(line: 325, column: 87, scope: !846, atomGroup: 38, atomRank: 1)
!853 = !DILocation(line: 326, column: 36, scope: !854, atomGroup: 39, atomRank: 1)
!854 = distinct !DILexicalBlock(scope: !846, file: !30, line: 325, column: 104)
!855 = !DILocation(line: 327, column: 17, scope: !854)
!856 = !DILocation(line: 330, column: 28, scope: !857, atomGroup: 40, atomRank: 1)
!857 = distinct !DILexicalBlock(scope: !737, file: !30, line: 329, column: 16)
!858 = !DILocation(line: 332, column: 13, scope: !742, atomGroup: 81, atomRank: 1)
!859 = !DILocation(line: 332, column: 19, scope: !742)
!860 = !DILocation(line: 332, column: 13, scope: !742, atomGroup: 41, atomRank: 2)
!861 = !DILocation(line: 332, column: 13, scope: !742, atomGroup: 41, atomRank: 1)
!862 = !DILocation(line: 333, column: 27, scope: !741)
!863 = !DILocation(line: 333, column: 34, scope: !741)
!864 = !DILocation(line: 333, column: 22, scope: !741)
!865 = !DILocation(line: 333, column: 44, scope: !741)
!866 = !DILocation(line: 333, column: 60, scope: !741, atomGroup: 42, atomRank: 2)
!867 = !DILocation(line: 0, scope: !741)
!868 = !DILocation(line: 334, column: 38, scope: !741)
!869 = !DILocation(line: 334, column: 26, scope: !741)
!870 = !DILocation(line: 334, column: 50, scope: !741)
!871 = !DILocation(line: 334, column: 24, scope: !741, atomGroup: 43, atomRank: 2)
!872 = !DILocation(line: 335, column: 36, scope: !741)
!873 = !DILocation(line: 335, column: 24, scope: !741)
!874 = !DILocation(line: 335, column: 47, scope: !741)
!875 = !DILocation(line: 335, column: 63, scope: !741, atomGroup: 44, atomRank: 2)
!876 = !DILocation(line: 337, column: 20, scope: !877, atomGroup: 45, atomRank: 2)
!877 = distinct !DILexicalBlock(scope: !741, file: !30, line: 337, column: 17)
!878 = !DILocation(line: 337, column: 20, scope: !877, atomGroup: 45, atomRank: 1)
!879 = !DILocation(line: 340, column: 23, scope: !880, atomGroup: 47, atomRank: 2)
!880 = distinct !DILexicalBlock(scope: !741, file: !30, line: 340, column: 17)
!881 = !DILocation(line: 340, column: 23, scope: !880, atomGroup: 47, atomRank: 1)
!882 = !DILocation(line: 343, column: 23, scope: !883)
!883 = distinct !DILexicalBlock(scope: !741, file: !30, line: 343, column: 17)
!884 = !DILocation(line: 343, column: 21, scope: !883, atomGroup: 49, atomRank: 2)
!885 = !DILocation(line: 343, column: 21, scope: !883, atomGroup: 49, atomRank: 1)
!886 = !DILocation(line: 346, column: 22, scope: !887, atomGroup: 51, atomRank: 2)
!887 = distinct !DILexicalBlock(scope: !741, file: !30, line: 346, column: 17)
!888 = !DILocation(line: 346, column: 22, scope: !887, atomGroup: 51, atomRank: 1)
!889 = !DILocation(line: 349, column: 38, scope: !741)
!890 = !DILocation(line: 349, column: 32, scope: !741)
!891 = !DILocation(line: 349, column: 13, scope: !741)
!892 = !DILocation(line: 350, column: 38, scope: !741)
!893 = !DILocation(line: 350, column: 32, scope: !741)
!894 = !DILocation(line: 350, column: 88, scope: !741)
!895 = !DILocation(line: 350, column: 13, scope: !741)
!896 = !DILocation(line: 351, column: 19, scope: !741)
!897 = !DILocation(line: 351, column: 25, scope: !741)
!898 = !DILocation(line: 351, column: 25, scope: !741, atomGroup: 53, atomRank: 2)
!899 = !DILocation(line: 351, column: 25, scope: !741, atomGroup: 53, atomRank: 1)
!900 = !DILocation(line: 352, column: 19, scope: !741)
!901 = !DILocation(line: 352, column: 25, scope: !741)
!902 = !DILocation(line: 352, column: 25, scope: !741, atomGroup: 54, atomRank: 2)
!903 = !DILocation(line: 352, column: 25, scope: !741, atomGroup: 54, atomRank: 1)
!904 = !DILocation(line: 354, column: 17, scope: !905, atomGroup: 56, atomRank: 1)
!905 = distinct !DILexicalBlock(scope: !741, file: !30, line: 354, column: 17)
!906 = !DILocation(line: 357, column: 9, scope: !741)
!907 = !DILocation(line: 359, column: 15, scope: !908)
!908 = distinct !DILexicalBlock(scope: !739, file: !30, line: 358, column: 12)
!909 = !DILocation(line: 359, column: 24, scope: !908, atomGroup: 58, atomRank: 1)
!910 = !DILocation(line: 361, column: 15, scope: !911)
!911 = distinct !DILexicalBlock(scope: !709, file: !30, line: 361, column: 9)
!912 = !DILocation(line: 361, column: 9, scope: !911, atomGroup: 59, atomRank: 2)
!913 = !DILocation(line: 0, scope: !911)
!914 = !DILocation(line: 361, column: 9, scope: !911, atomGroup: 59, atomRank: 1)
!915 = !DILocation(line: 362, column: 24, scope: !916, atomGroup: 60, atomRank: 1)
!916 = distinct !DILexicalBlock(scope: !911, file: !30, line: 361, column: 21)
!917 = !DILocation(line: 363, column: 14, scope: !916)
!918 = !DILocation(line: 363, column: 24, scope: !916, atomGroup: 61, atomRank: 1)
!919 = !DILocation(line: 364, column: 5, scope: !916)
!920 = !DILocation(line: 365, column: 41, scope: !921)
!921 = distinct !DILexicalBlock(scope: !911, file: !30, line: 364, column: 12)
!922 = !DILocation(line: 365, column: 34, scope: !921)
!923 = !DILocation(line: 365, column: 52, scope: !921)
!924 = !DILocation(line: 365, column: 24, scope: !921, atomGroup: 62, atomRank: 2)
!925 = !DILocation(line: 365, column: 24, scope: !921, atomGroup: 62, atomRank: 1)
!926 = !DILocation(line: 366, column: 41, scope: !921)
!927 = !DILocation(line: 366, column: 34, scope: !921)
!928 = !DILocation(line: 366, column: 52, scope: !921)
!929 = !DILocation(line: 366, column: 24, scope: !921, atomGroup: 63, atomRank: 2)
!930 = !DILocation(line: 366, column: 24, scope: !921, atomGroup: 63, atomRank: 1)
!931 = !DILocation(line: 368, column: 1, scope: !709)
!932 = !DILocation(line: 368, column: 1, scope: !709, atomGroup: 64, atomRank: 1)
!933 = distinct !DISubprogram(name: "BtlChar_UpdateHead", scope: !30, file: !30, line: 371, type: !934, scopeLine: 371, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !936, keyInstructions: true)
!934 = !DISubroutineType(types: !935)
!935 = !{!39, !33}
!936 = !{!937}
!937 = !DILocalVariable(name: "chr", arg: 1, scope: !933, file: !30, line: 371, type: !33)
!938 = !DILocation(line: 0, scope: !933)
!939 = !DILocation(line: 372, column: 11, scope: !940)
!940 = distinct !DILexicalBlock(scope: !933, file: !30, line: 372, column: 9)
!941 = !DILocation(line: 372, column: 34, scope: !940)
!942 = !DILocation(line: 372, column: 34, scope: !940, atomGroup: 1, atomRank: 2)
!943 = !DILocation(line: 372, column: 9, scope: !940, atomGroup: 1, atomRank: 1)
!944 = !DILocation(line: 373, column: 14, scope: !945)
!945 = distinct !DILexicalBlock(scope: !946, file: !30, line: 373, column: 13)
!946 = distinct !DILexicalBlock(scope: !940, file: !30, line: 372, column: 43)
!947 = !DILocation(line: 373, column: 13, scope: !945)
!948 = !DILocation(line: 373, column: 39, scope: !945, atomGroup: 2, atomRank: 2)
!949 = !DILocation(line: 373, column: 39, scope: !945, atomGroup: 2, atomRank: 1)
!950 = !DILocation(line: 374, column: 13, scope: !951)
!951 = distinct !DILexicalBlock(scope: !945, file: !30, line: 373, column: 48)
!952 = !DILocation(line: 375, column: 9, scope: !951)
!953 = !DILocation(line: 376, column: 13, scope: !954)
!954 = distinct !DILexicalBlock(scope: !945, file: !30, line: 375, column: 16)
!955 = !DILocation(line: 379, column: 1, scope: !933, atomGroup: 3, atomRank: 1)
!956 = !DISubprogram(name: "BtlParam_GetFlags", scope: !30, file: !30, line: 55, type: !934, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!957 = !DISubprogram(name: "BtlMember_GetActive", scope: !30, file: !30, line: 51, type: !958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!958 = !DISubroutineType(types: !959)
!959 = !{!960, !33}
!960 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)

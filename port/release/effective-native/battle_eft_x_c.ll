; ModuleID = '/src/src/battle/eft_x_c.c'
source_filename = "/src/src/battle/eft_x_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.Vec4 = type { float, float, float, float }

@gEftQuadMgr = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuadMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !24 {
    #dbg_value(ptr %0, !49, !DIExpression(), !54)
    #dbg_value(i64 76816, !50, !DIExpression(), !55)
  %2 = tail call i32 @BtlPool_GetCurrent() #5, !dbg !56
    #dbg_value(i32 %2, !53, !DIExpression(), !55)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 76816) #5, !dbg !57
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !58
  store ptr addrspace(271) %4, ptr @gEftQuadMgr, align 4, !dbg !59
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 76816) #5, !dbg !60
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 30, i32 noundef 976) #5, !dbg !61
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !62
  %8 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !63
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 76804, !dbg !64
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !65
  ret void, !dbg !66
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !67 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !70 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !74 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !79 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftQuadMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !82 {
    #dbg_value(ptr %0, !84, !DIExpression(), !85)
  ret void, !dbg !86
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuadMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !87 {
    #dbg_value(ptr %0, !89, !DIExpression(), !90)
  %2 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !91
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !91
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 76800) #5, !dbg !92
  ret void, !dbg !93
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuadMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !94 {
    #dbg_value(ptr %0, !96, !DIExpression(), !172)
  %2 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !173
    #dbg_value(ptr addrspace(271) %2, !97, !DIExpression(), !174)
  %3 = tail call i32 @BtlPool_GetCurrent() #5, !dbg !175
    #dbg_value(i32 %3, !171, !DIExpression(), !174)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !176
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #5, !dbg !177
  store ptr addrspace(271) null, ptr @gEftQuadMgr, align 4, !dbg !178
  ret void, !dbg !179
}

; Function Attrs: noimplicitfloat
declare !dbg !180 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !183 {
    #dbg_value(ptr %0, !249, !DIExpression(), !327)
    #dbg_value(ptr %1, !250, !DIExpression(), !327)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !328
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !329
    #dbg_value(ptr addrspace(271) %4, !251, !DIExpression(), !327)
  %5 = load ptr addrspace(271), ptr %1, align 16, !dbg !330
    #dbg_value(ptr addrspace(271) %5, !326, !DIExpression(), !327)
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !331
  %7 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 976) #5, !dbg !332
  %8 = load ptr addrspace(271), ptr %1, align 16, !dbg !333
  store ptr addrspace(271) %8, ptr addrspace(271) %4, align 16, !dbg !334
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !335
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !336
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !337
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !338
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !339
  %13 = load i8, ptr %12, align 8, !dbg !340
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 957, !dbg !341
  store i8 %13, ptr addrspace(271) %14, align 1, !dbg !342
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !343
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !344
  %p32fix.1 = addrspacecast ptr addrspace(271) %15 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(16) %16, i64 16, i1 false), !dbg !345
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !346
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !347
  %p32fix.2 = addrspacecast ptr addrspace(271) %17 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.2, ptr noundef nonnull align 16 dereferenceable(16) %18, i64 16, i1 false), !dbg !348
  %19 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !349
  tail call void @Vec3_Normalize(ptr noundef %19, ptr noundef %19) #5, !dbg !350
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !351
  %21 = load float, ptr %20, align 16, !dbg !352
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 92, !dbg !353
  store float %21, ptr addrspace(271) %22, align 4, !dbg !354
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 570, !dbg !355
  %24 = load i8, ptr addrspace(271) %23, align 2, !dbg !356
  %25 = uitofp i8 %24 to float, !dbg !357
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 948, !dbg !358
  store float %25, ptr addrspace(271) %26, align 4, !dbg !359
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 573, !dbg !360
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !361
  %29 = uitofp i8 %28 to float, !dbg !362
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 952, !dbg !363
  store float %29, ptr addrspace(271) %30, align 8, !dbg !364
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !365
  %32 = load float, ptr %31, align 4, !dbg !365
  %33 = fmul float %32, 3.000000e+01, !dbg !366
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !367
  store float %33, ptr addrspace(271) %34, align 16, !dbg !368
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 575, !dbg !369
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !369
  %37 = icmp ugt i8 %36, 1, !dbg !371
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 576
  %39 = load i8, ptr addrspace(271) %38, align 4, !dbg !372
  %40 = icmp ugt i8 %39, 1
  %41 = select i1 %37, i1 true, i1 %40, !dbg !373
  br i1 %41, label %42, label %48, !dbg !373

42:                                               ; preds = %2
  %43 = zext i8 %36 to i32, !dbg !374
  %44 = zext i8 %39 to i32, !dbg !376
  tail call void @EftQuad_SetSheet(ptr noundef %6, i32 noundef %43, i32 noundef %44) #5, !dbg !377
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 964, !dbg !378
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !379
  %47 = or i32 %46, 1024, !dbg !380
  store i32 %47, ptr addrspace(271) %45, align 4, !dbg !381
  br label %48, !dbg !382

48:                                               ; preds = %2, %42
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !383
  %50 = load ptr addrspace(271), ptr %49, align 8, !dbg !383
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !384
  tail call void @EftQuad_SetTex(ptr noundef %6, ptr noundef %51, i32 noundef 0, i32 noundef 0) #5, !dbg !385
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 968, !dbg !386
  store ptr addrspace(271) null, ptr addrspace(271) %52, align 8, !dbg !387
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 972, !dbg !388
  store ptr addrspace(271) null, ptr addrspace(271) %53, align 4, !dbg !389
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 964, !dbg !390
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !391
  %56 = or i32 %55, 1, !dbg !392
  store i32 %56, ptr addrspace(271) %54, align 4, !dbg !393
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 564, !dbg !394
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !394
  %59 = and i32 %58, 16, !dbg !396
  %60 = icmp eq i32 %59, 0, !dbg !397
  br i1 %60, label %64, label %61, !dbg !398

61:                                               ; preds = %48
  tail call void @EftQuad_CalcKeyDeltas(ptr noundef nonnull %0) #5, !dbg !399
  %62 = load i32, ptr addrspace(271) %54, align 4, !dbg !401
  %63 = or i32 %62, 8192, !dbg !402
  store i32 %63, ptr addrspace(271) %54, align 4, !dbg !403
  br label %68, !dbg !404

64:                                               ; preds = %48
  tail call void @EftQuad_SetLastKey(ptr noundef %6) #5, !dbg !405
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !407
  store float 0.000000e+00, ptr addrspace(271) %65, align 16, !dbg !408
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !409
  store float 0.000000e+00, ptr addrspace(271) %66, align 4, !dbg !410
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !411
  store float 0.000000e+00, ptr addrspace(271) %67, align 8, !dbg !412
  br label %68

68:                                               ; preds = %64, %61
  ret void, !dbg !413
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !414 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !418 dso_local void @EftQuad_SetSheet(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !422 dso_local void @EftQuad_SetTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !426 dso_local void @EftQuad_CalcKeyDeltas(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !427 dso_local void @EftQuad_SetLastKey(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !430 {
    #dbg_value(ptr %0, !432, !DIExpression(), !442)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !443
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !444
    #dbg_value(ptr addrspace(271) %3, !433, !DIExpression(), !442)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !445
    #dbg_value(ptr addrspace(271) %4, !434, !DIExpression(), !442)
    #dbg_value(float 1.000000e+00, !435, !DIExpression(), !442)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 957, !dbg !446
  %6 = load i8, ptr addrspace(271) %5, align 1, !dbg !446
  %7 = zext i8 %6 to i32, !dbg !447
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 960, !dbg !448
  %9 = load i8, ptr addrspace(271) %8, align 16, !dbg !448
  %10 = zext i8 %9 to i32, !dbg !449
  %11 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %7, i32 noundef %10) #5, !dbg !450
  %12 = icmp eq i32 %11, 0, !dbg !451
  br i1 %12, label %13, label %155, !dbg !452

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !453
  %15 = load float, ptr addrspace(271) %14, align 8, !dbg !453
  %16 = fcmp ogt float %15, 0.000000e+00, !dbg !455
  br i1 %16, label %17, label %19, !dbg !456

17:                                               ; preds = %13
  %18 = fadd float %15, -1.000000e+00, !dbg !457
  store float %18, ptr addrspace(271) %14, align 8, !dbg !459
  br label %165, !dbg !460

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 964, !dbg !461
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !461
  %22 = and i32 %21, 12, !dbg !462
  %23 = icmp eq i32 %22, 8, !dbg !462
  br i1 %23, label %24, label %31, !dbg !462

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 116, !dbg !463
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !463
    #dbg_value(float poison, !437, !DIExpression(), !464)
  %27 = fadd float %26, -1.000000e+00, !dbg !465
  store float %27, ptr addrspace(271) %25, align 4, !dbg !466
  %28 = fcmp olt float %27, 0.000000e+00, !dbg !467
  br i1 %28, label %29, label %31, !dbg !469

29:                                               ; preds = %24
  %30 = or i32 %21, 16, !dbg !470
  store i32 %30, ptr addrspace(271) %20, align 4, !dbg !472
  br label %31, !dbg !473

31:                                               ; preds = %24, %29, %19
  %32 = phi i32 [ %21, %24 ], [ %30, %29 ], [ %21, %19 ], !dbg !474
  %33 = and i32 %32, 8192, !dbg !476
  %34 = icmp eq i32 %33, 0, !dbg !477
  br i1 %34, label %37, label %35, !dbg !478

35:                                               ; preds = %31
  tail call void @EftQuad_Animate(ptr noundef nonnull %0) #5, !dbg !479
  %36 = load i32, ptr addrspace(271) %20, align 4, !dbg !481
  br label %37, !dbg !483

37:                                               ; preds = %35, %31
  %38 = phi i32 [ %36, %35 ], [ %32, %31 ], !dbg !481
  %39 = and i32 %38, 2, !dbg !484
  %40 = icmp eq i32 %39, 0, !dbg !485
  br i1 %40, label %41, label %86, !dbg !486

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !487
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !487
  %44 = fptosi float %43 to i32, !dbg !490
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 948, !dbg !491
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !491
  %47 = fptosi float %46 to i32, !dbg !492
  %48 = srem i32 %44, %47, !dbg !493
  %49 = icmp eq i32 %48, 0, !dbg !494
  br i1 %49, label %50, label %86, !dbg !495

50:                                               ; preds = %41
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 952
    #dbg_value(i32 0, !436, !DIExpression(), !442)
  %52 = load float, ptr addrspace(271) %51, align 8, !dbg !496
  %53 = fptosi float %52 to i32, !dbg !499
  %54 = icmp sgt i32 %53, 0, !dbg !500
  br i1 %54, label %55, label %86, !dbg !501

55:                                               ; preds = %50
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 784
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 788
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 792
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88
  %62 = addrspacecast ptr addrspace(271) %3 to ptr
  br label %63, !dbg !501

63:                                               ; preds = %55, %63
  %64 = phi i32 [ 0, %55 ], [ %82, %63 ]
    #dbg_value(i32 %64, !436, !DIExpression(), !442)
  %65 = load float, ptr addrspace(271) %56, align 16, !dbg !502
  %66 = fmul float %65, 0x400921FB40000000, !dbg !504
  %67 = load float, ptr addrspace(271) %57, align 16, !dbg !505
  %68 = fadd float %67, %66, !dbg !506
  store float %68, ptr addrspace(271) %57, align 16, !dbg !507
  %69 = load float, ptr addrspace(271) %58, align 4, !dbg !508
  %70 = fmul float %69, 0x400921FB40000000, !dbg !509
  %71 = load float, ptr addrspace(271) %59, align 4, !dbg !510
  %72 = fadd float %71, %70, !dbg !511
  store float %72, ptr addrspace(271) %59, align 4, !dbg !512
  %73 = load float, ptr addrspace(271) %60, align 8, !dbg !513
  %74 = fmul float %73, 0x400921FB40000000, !dbg !514
  %75 = load float, ptr addrspace(271) %61, align 8, !dbg !515
  %76 = fadd float %75, %74, !dbg !516
  store float %76, ptr addrspace(271) %61, align 8, !dbg !517
  %77 = tail call float @EftMath_WrapAngle(float noundef %68) #5, !dbg !518
  store float %77, ptr addrspace(271) %57, align 16, !dbg !519
  %78 = load float, ptr addrspace(271) %59, align 4, !dbg !520
  %79 = tail call float @EftMath_WrapAngle(float noundef %78) #5, !dbg !521
  store float %79, ptr addrspace(271) %59, align 4, !dbg !522
  %80 = load float, ptr addrspace(271) %61, align 8, !dbg !523
  %81 = tail call float @EftMath_WrapAngle(float noundef %80) #5, !dbg !524
  store float %81, ptr addrspace(271) %61, align 8, !dbg !525
  tail call void @EftQuad_Emit(ptr noundef %62) #5, !dbg !526
  %82 = add nuw nsw i32 %64, 1, !dbg !527
    #dbg_value(i32 %82, !436, !DIExpression(), !442)
  %83 = load float, ptr addrspace(271) %51, align 8, !dbg !496
  %84 = fptosi float %83 to i32, !dbg !499
  %85 = icmp slt i32 %82, %84, !dbg !528
  br i1 %85, label %63, label %86, !dbg !529, !llvm.loop !530

86:                                               ; preds = %63, %50, %41, %37
  %87 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !533
  tail call void @EftQuad_StepAll(ptr noundef %87) #5, !dbg !534
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !535
  %89 = load float, ptr addrspace(271) %88, align 16, !dbg !535
  %90 = fcmp ogt float %89, 0.000000e+00, !dbg !537
  br i1 %90, label %91, label %101, !dbg !538

91:                                               ; preds = %86
  %92 = fadd float %89, -1.000000e+00, !dbg !539
  store float %92, ptr addrspace(271) %88, align 16, !dbg !541
  %93 = fcmp ugt float %92, 0.000000e+00, !dbg !542
  br i1 %93, label %101, label %94, !dbg !544

94:                                               ; preds = %91
  store float 0.000000e+00, ptr addrspace(271) %88, align 16, !dbg !545
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !547
  %96 = load float, ptr addrspace(271) %95, align 16, !dbg !547
  %97 = fcmp ogt float %96, 0.000000e+00, !dbg !549
  %98 = load i32, ptr addrspace(271) %20, align 4, !dbg !550
  %99 = select i1 %97, i32 8, i32 2
  %100 = or i32 %98, %99, !dbg !550
  store i32 %100, ptr addrspace(271) %20, align 4, !dbg !550
  br label %101, !dbg !551

101:                                              ; preds = %94, %91, %86
  %102 = load i32, ptr addrspace(271) %20, align 4, !dbg !551
  %103 = and i32 %102, 4, !dbg !553
  %104 = icmp eq i32 %103, 0, !dbg !554
  br i1 %104, label %116, label %105, !dbg !555

105:                                              ; preds = %101
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !556
  %107 = load float, ptr addrspace(271) %106, align 4, !dbg !558
  %108 = fadd float %107, -1.000000e+00, !dbg !559
  store float %108, ptr addrspace(271) %106, align 4, !dbg !560
  %109 = fcmp olt float %108, 0.000000e+00, !dbg !561
  br i1 %109, label %110, label %116, !dbg !563

110:                                              ; preds = %105
  %111 = and i32 %102, -5, !dbg !564
  store i32 %111, ptr addrspace(271) %20, align 4, !dbg !566
  %112 = and i32 %102, 8, !dbg !567
  %113 = icmp eq i32 %112, 0, !dbg !569
  br i1 %113, label %114, label %116, !dbg !570

114:                                              ; preds = %110
  %115 = or i32 %111, 2, !dbg !571
  store i32 %115, ptr addrspace(271) %20, align 4, !dbg !573
  br label %116, !dbg !574

116:                                              ; preds = %105, %114, %110, %101
  %117 = phi i32 [ %102, %105 ], [ %115, %114 ], [ %111, %110 ], [ %102, %101 ]
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !575
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !576
  %120 = fadd float %119, 1.000000e+00, !dbg !577
  store float %120, ptr addrspace(271) %118, align 4, !dbg !578
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 968, !dbg !579
  %122 = load ptr addrspace(271), ptr addrspace(271) %121, align 8, !dbg !579
  %123 = icmp ne ptr addrspace(271) %122, null, !dbg !581
  %124 = and i32 %117, 2
  %125 = icmp eq i32 %124, 0
  %126 = or i1 %123, %125, !dbg !582
  br i1 %126, label %129, label %127, !dbg !582

127:                                              ; preds = %116
  %128 = or i32 %117, 16, !dbg !583
  store i32 %128, ptr addrspace(271) %20, align 4, !dbg !585
  br label %129, !dbg !586

129:                                              ; preds = %127, %116
  %130 = phi i32 [ %128, %127 ], [ %117, %116 ], !dbg !587
  %131 = and i32 %130, 16, !dbg !589
  %132 = icmp eq i32 %131, 0, !dbg !590
  br i1 %132, label %135, label %133, !dbg !591

133:                                              ; preds = %129
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #5, !dbg !592
  %134 = load i32, ptr addrspace(271) %20, align 4, !dbg !594
  br label %135, !dbg !596

135:                                              ; preds = %133, %129
  %136 = phi i32 [ %134, %133 ], [ %130, %129 ], !dbg !594
  %137 = and i32 %136, 8192, !dbg !597
  %138 = icmp eq i32 %137, 0, !dbg !598
  br i1 %138, label %155, label %139, !dbg !599

139:                                              ; preds = %135
  tail call void @EftQuad_CalcKeyDeltas(ptr noundef nonnull %0) #5, !dbg !600
  %140 = load float, ptr addrspace(271) %118, align 4, !dbg !602
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 660, !dbg !604
  %142 = load float, ptr addrspace(271) %141, align 4, !dbg !604
  %143 = fcmp ult float %140, %142, !dbg !605
  br i1 %143, label %155, label %144, !dbg !606

144:                                              ; preds = %139
  tail call void @EftQuad_SetLastKey(ptr noundef %87) #5, !dbg !607
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 573, !dbg !609
  %146 = load i8, ptr addrspace(271) %145, align 1, !dbg !610
  %147 = uitofp i8 %146 to float, !dbg !611
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 952, !dbg !612
  store float %147, ptr addrspace(271) %148, align 8, !dbg !613
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 570, !dbg !614
  %150 = load i8, ptr addrspace(271) %149, align 2, !dbg !615
  %151 = uitofp i8 %150 to float, !dbg !616
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 948, !dbg !617
  store float %151, ptr addrspace(271) %152, align 4, !dbg !618
  %153 = load i32, ptr addrspace(271) %20, align 4, !dbg !619
  %154 = and i32 %153, -8193, !dbg !620
  store i32 %154, ptr addrspace(271) %20, align 4, !dbg !621
  br label %155, !dbg !622

155:                                              ; preds = %135, %144, %139, %1
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 964, !dbg !623
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !623
  %158 = and i32 %157, 48, !dbg !625
  %159 = icmp eq i32 %158, 0, !dbg !625
  br i1 %159, label %160, label %165, !dbg !625

160:                                              ; preds = %155
  %161 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !626
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !630
  %163 = load ptr addrspace(271), ptr addrspace(271) %162, align 8, !dbg !630
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !631
  tail call void @EftQuad_LoadTex(ptr noundef %161, ptr noundef %164) #5, !dbg !632
  br label %165, !dbg !633

165:                                              ; preds = %155, %160, %17
  ret void, !dbg !634
}

; Function Attrs: noimplicitfloat
declare !dbg !635 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !638 dso_local void @EftQuad_Animate(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !639 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !642 dso_local void @EftQuad_Emit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !643 dso_local void @EftQuad_StepAll(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !644 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !645 dso_local void @EftQuad_LoadTex(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftQuad_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !648 {
    #dbg_value(ptr %0, !650, !DIExpression(), !651)
  ret void, !dbg !652
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !653 {
    #dbg_value(ptr %0, !655, !DIExpression(), !658)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !659
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !660
    #dbg_value(ptr addrspace(271) %3, !656, !DIExpression(), !658)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !661
    #dbg_value(ptr addrspace(271) %4, !657, !DIExpression(), !658)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !662
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !662
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !664
  br i1 %7, label %43, label %8, !dbg !665

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 957, !dbg !666
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !666
  %11 = zext i8 %10 to i32, !dbg !668
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 960, !dbg !669
  %13 = load i8, ptr addrspace(271) %12, align 16, !dbg !669
  %14 = zext i8 %13 to i32, !dbg !670
  %15 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %11, i32 noundef %14) #5, !dbg !671
  %16 = icmp eq i32 %15, 0, !dbg !672
  br i1 %16, label %17, label %43, !dbg !673

17:                                               ; preds = %8
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 964, !dbg !674
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !674
  %20 = and i32 %19, 128, !dbg !676
  %21 = icmp eq i32 %20, 0, !dbg !677
  br i1 %21, label %27, label %22, !dbg !678

22:                                               ; preds = %17
  %23 = load i8, ptr addrspace(271) %9, align 1, !dbg !679
  %24 = zext i8 %23 to i32, !dbg !680
  %25 = tail call i32 @BtlScene_IsCharInView(i32 noundef %24) #5, !dbg !681
  %26 = icmp eq i32 %25, 0, !dbg !682
  br i1 %26, label %43, label %27, !dbg !683

27:                                               ; preds = %22, %17
  tail call void @Vu0Cur_Push() #5, !dbg !684
  %28 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !685
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 320, !dbg !686
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !687
  tail call void @Vu0Cur_LoadMtx(ptr noundef %30) #5, !dbg !688
  %31 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !689
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 564, !dbg !691
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !691
  %34 = and i32 %33, 32, !dbg !692
  %35 = icmp eq i32 %34, 0, !dbg !693
  %36 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !694
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 574, !dbg !694
  %38 = load i8, ptr addrspace(271) %37, align 2, !dbg !694
  %39 = zext i8 %38 to i32, !dbg !694
  br i1 %35, label %41, label %40, !dbg !695

40:                                               ; preds = %27
  tail call void @EftQuad_DrawAllFacing(ptr noundef %36, i32 noundef %39) #5, !dbg !696
  br label %42, !dbg !698

41:                                               ; preds = %27
  tail call void @EftQuad_DrawAllSprite(ptr noundef %36, i32 noundef %39) #5, !dbg !699
  br label %42

42:                                               ; preds = %41, %40
  tail call void @Vu0Cur_Pop() #5, !dbg !701
  br label %43, !dbg !702

43:                                               ; preds = %22, %8, %1, %42
  ret void, !dbg !703
}

; Function Attrs: noimplicitfloat
declare !dbg !704 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local i32 @BtlScene_IsCharInView(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !708 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !711 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !721 dso_local void @EftQuad_DrawAllFacing(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !724 dso_local void @EftQuad_DrawAllSprite(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !725 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !726 {
    #dbg_value(ptr %0, !728, !DIExpression(), !729)
  tail call void @BtlTask_SetDead(ptr noundef %0) #5, !dbg !730
  ret void, !dbg !731
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !732 {
    #dbg_value(ptr %0, !734, !DIExpression(), !737)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !738
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !739
    #dbg_value(ptr addrspace(271) %3, !735, !DIExpression(), !737)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 968, !dbg !740
    #dbg_value(ptr addrspace(271) poison, !736, !DIExpression(), !737)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !741
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !742
  br i1 %6, label %18, label %7, !dbg !744

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %4 to ptr
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 972
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  br label %11, !dbg !744

11:                                               ; preds = %7, %11
  %12 = phi ptr addrspace(271) [ %5, %7 ], [ %16, %11 ]
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 356, !dbg !745
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !747
  %14 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !748
  tail call void @EftQuad_ListRemove(ptr noundef %8, ptr noundef %10, ptr noundef %14) #5, !dbg !749
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 364, !dbg !750
    #dbg_value(ptr addrspace(271) poison, !736, !DIExpression(), !737)
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !751
    #dbg_value(ptr addrspace(271) %16, !736, !DIExpression(), !737)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !752
  br i1 %17, label %18, label %11, !dbg !753, !llvm.loop !754

18:                                               ; preds = %11, %1
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 964, !dbg !757
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !758
  ret void, !dbg !759
}

; Function Attrs: noimplicitfloat
declare !dbg !760 dso_local void @EftQuad_ListRemove(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftQuad_InitQuad(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !765 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !789
    #dbg_assign(i1 poison, !771, !DIExpression(), !789, ptr %3, !DIExpression(), !790)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !791
    #dbg_assign(i1 poison, !772, !DIExpression(), !791, ptr %4, !DIExpression(), !790)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !792
    #dbg_assign(i1 poison, !774, !DIExpression(), !792, ptr %5, !DIExpression(), !790)
    #dbg_value(ptr %0, !769, !DIExpression(), !790)
    #dbg_value(ptr %1, !770, !DIExpression(), !790)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !793
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !794
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !795
  %6 = load ptr addrspace(271), ptr %1, align 16, !dbg !796
    #dbg_value(ptr addrspace(271) %6, !775, !DIExpression(), !790)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 724, !dbg !797
  %8 = load float, ptr %7, align 4, !dbg !798
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 728, !dbg !799
  %10 = load float, ptr %9, align 8, !dbg !799
  %11 = fadd float %8, %10, !dbg !800
  %12 = tail call float @Rand_FloatRange(float noundef %8, float noundef %11) #5, !dbg !801
    #dbg_value(float %12, !776, !DIExpression(), !790)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 732, !dbg !802
  %14 = load float, ptr %13, align 4, !dbg !802
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 736, !dbg !803
  %16 = load float, ptr %15, align 16, !dbg !803
  %17 = fadd float %14, %16, !dbg !804
  %18 = tail call float @Rand_FloatRange(float noundef %14, float noundef %17) #5, !dbg !805
    #dbg_value(float %18, !777, !DIExpression(), !790)
    #dbg_value(float 1.000000e+00, !779, !DIExpression(), !806)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 740, !dbg !807
  %20 = load float, ptr %19, align 4, !dbg !807
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 744, !dbg !808
  %22 = load float, ptr %21, align 8, !dbg !808
  %23 = fadd float %20, %22, !dbg !809
  %24 = tail call float @Rand_FloatRange(float noundef %20, float noundef %23) #5, !dbg !810
    #dbg_value(float %24, !781, !DIExpression(), !806)
    #dbg_value(float %18, !782, !DIExpression(), !806)
    #dbg_value(float %12, !783, !DIExpression(), !806)
    #dbg_value(ptr %0, !784, !DIExpression(), !806)
  tail call void @Vec4_Set(ptr noundef %0, float noundef %12, float noundef %18, float noundef %24, float noundef 1.000000e+00) #5, !dbg !811
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !812
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !813
  tail call void @Vec4_Copy(ptr noundef nonnull %25, ptr noundef nonnull %26) #5, !dbg !814
  call void @Mtx_StoreIdentity(ptr noundef nonnull %3) #5, !dbg !815
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #5, !dbg !816
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 716, !dbg !817
  %28 = load float, ptr %27, align 4, !dbg !817
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 720, !dbg !818
  %30 = load float, ptr %29, align 16, !dbg !818
  %31 = fadd float %28, %30, !dbg !819
  %32 = call float @Rand_FloatRange(float noundef %28, float noundef %31) #5, !dbg !820
  %33 = fmul float %32, 0x400921FB40000000, !dbg !821
    #dbg_value(float %33, !778, !DIExpression(), !790)
  %34 = call float @Port_sinf(float noundef %33) #5, !dbg !822
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !823
  store float %34, ptr %35, align 4, !dbg !824
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !825
  store float 0.000000e+00, ptr %36, align 4, !dbg !826
  %37 = call float @Port_cosf(float noundef %33) #5, !dbg !827
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !828
  store float %37, ptr %38, align 4, !dbg !829
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !830
  store float 1.000000e+00, ptr %39, align 4, !dbg !831
  %40 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !832
  %41 = fmul float %40, 0x401921FB40000000, !dbg !833
  %42 = call float @EftMath_WrapAngle(float noundef %41) #5, !dbg !834
    #dbg_value(float %42, !785, !DIExpression(), !835)
    #dbg_value(ptr %3, !787, !DIExpression(), !835)
    #dbg_value(ptr %3, !788, !DIExpression(), !835)
  call void @Mtx_RotateZ(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %42) #5, !dbg !836
  call void @Mtx_MulVec4(ptr noundef nonnull %35, ptr noundef nonnull %3, ptr noundef nonnull %35) #5, !dbg !837
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !838
  call void @Vec3_Sub(ptr noundef nonnull %43, ptr noundef nonnull %4, ptr noundef nonnull %35) #5, !dbg !839
  call void @Vec3_Normalize(ptr noundef nonnull %43, ptr noundef nonnull %43) #5, !dbg !840
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 756, !dbg !841
  %45 = load float, ptr %44, align 4, !dbg !841
  call void @Vec3_Scale(ptr noundef nonnull %43, ptr noundef nonnull %43, float noundef %45) #5, !dbg !842
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 808, !dbg !843
  %47 = load float, ptr %46, align 8, !dbg !844
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 820, !dbg !845
  %49 = load float, ptr %48, align 4, !dbg !846
  %50 = fadd float %47, %49, !dbg !847
  %51 = call float @Rand_FloatRange(float noundef %47, float noundef %50) #5, !dbg !848
  %52 = fmul float %51, 0x400921FB40000000, !dbg !849
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !850
  store float %52, ptr %53, align 4, !dbg !851
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 812, !dbg !852
  %55 = load float, ptr %54, align 4, !dbg !852
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 824, !dbg !853
  %57 = load float, ptr %56, align 8, !dbg !853
  %58 = fadd float %55, %57, !dbg !854
  %59 = call float @Rand_FloatRange(float noundef %55, float noundef %58) #5, !dbg !855
  %60 = fmul float %59, 0x400921FB40000000, !dbg !856
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !857
  store float %60, ptr %61, align 4, !dbg !858
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 816, !dbg !859
  %63 = load float, ptr %62, align 16, !dbg !859
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 828, !dbg !860
  %65 = load float, ptr %64, align 4, !dbg !860
  %66 = fadd float %63, %65, !dbg !861
  %67 = call float @Rand_FloatRange(float noundef %63, float noundef %66) #5, !dbg !862
  %68 = fmul float %67, 0x400921FB40000000, !dbg !863
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !864
  store float %68, ptr %69, align 4, !dbg !865
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 760, !dbg !866
  %71 = load float, ptr %70, align 8, !dbg !867
  %72 = getelementptr inbounds nuw i8, ptr %1, i64 772, !dbg !868
  %73 = load float, ptr %72, align 4, !dbg !869
  %74 = fadd float %71, %73, !dbg !870
  %75 = call float @Rand_FloatRange(float noundef %71, float noundef %74) #5, !dbg !871
  %76 = fmul float %75, 0x401921FB40000000, !dbg !872
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !873
  store float %76, ptr %77, align 4, !dbg !874
  %78 = getelementptr inbounds nuw i8, ptr %1, i64 764, !dbg !875
  %79 = load float, ptr %78, align 4, !dbg !875
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 776, !dbg !876
  %81 = load float, ptr %80, align 8, !dbg !876
  %82 = fadd float %79, %81, !dbg !877
  %83 = call float @Rand_FloatRange(float noundef %79, float noundef %82) #5, !dbg !878
  %84 = fmul float %83, 0x401921FB40000000, !dbg !879
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !880
  store float %84, ptr %85, align 4, !dbg !881
  %86 = getelementptr inbounds nuw i8, ptr %1, i64 768, !dbg !882
  %87 = load float, ptr %86, align 16, !dbg !882
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 780, !dbg !883
  %89 = load float, ptr %88, align 4, !dbg !883
  %90 = fadd float %87, %89, !dbg !884
  %91 = call float @Rand_FloatRange(float noundef %87, float noundef %90) #5, !dbg !885
  %92 = fmul float %91, 0x401921FB40000000, !dbg !886
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !887
  store float %92, ptr %93, align 4, !dbg !888
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !889
  store float 1.000000e+00, ptr %94, align 4, !dbg !890
  %95 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !891
  %96 = load float, ptr %95, align 16, !dbg !892
  %97 = load float, ptr %77, align 4, !dbg !893
  %98 = fadd float %96, %97, !dbg !894
  store float %98, ptr %77, align 4, !dbg !895
  %99 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !896
  %100 = load float, ptr %99, align 4, !dbg !896
  %101 = load float, ptr %85, align 4, !dbg !897
  %102 = fadd float %100, %101, !dbg !898
  store float %102, ptr %85, align 4, !dbg !899
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !900
  %104 = load float, ptr %103, align 8, !dbg !900
  %105 = fadd float %92, %104, !dbg !901
  store float %105, ptr %93, align 4, !dbg !902
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 564, !dbg !903
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !903
  %108 = and i32 %107, 256, !dbg !905
  %109 = icmp eq i32 %108, 0, !dbg !906
  br i1 %109, label %117, label %110, !dbg !907

110:                                              ; preds = %2
  %111 = call i32 @Port_Rand() #5, !dbg !908
  %112 = and i32 %111, 1, !dbg !911
  %113 = icmp eq i32 %112, 0, !dbg !912
  br i1 %113, label %114, label %117, !dbg !913

114:                                              ; preds = %110
  %115 = load float, ptr %77, align 4, !dbg !914
  %116 = fneg float %115, !dbg !916
  store float %116, ptr %77, align 4, !dbg !917
  br label %117, !dbg !918

117:                                              ; preds = %110, %114, %2
  %118 = load i32, ptr addrspace(271) %106, align 4, !dbg !919
  %119 = and i32 %118, 512, !dbg !921
  %120 = icmp eq i32 %119, 0, !dbg !922
  br i1 %120, label %128, label %121, !dbg !923

121:                                              ; preds = %117
  %122 = call i32 @Port_Rand() #5, !dbg !924
  %123 = and i32 %122, 1, !dbg !927
  %124 = icmp eq i32 %123, 0, !dbg !928
  br i1 %124, label %125, label %128, !dbg !929

125:                                              ; preds = %121
  %126 = load float, ptr %85, align 4, !dbg !930
  %127 = fneg float %126, !dbg !932
  store float %127, ptr %85, align 4, !dbg !933
  br label %128, !dbg !934

128:                                              ; preds = %121, %125, %117
  %129 = load i32, ptr addrspace(271) %106, align 4, !dbg !935
  %130 = and i32 %129, 1024, !dbg !937
  %131 = icmp eq i32 %130, 0, !dbg !938
  br i1 %131, label %139, label %132, !dbg !939

132:                                              ; preds = %128
  %133 = call i32 @Port_Rand() #5, !dbg !940
  %134 = and i32 %133, 1, !dbg !943
  %135 = icmp eq i32 %134, 0, !dbg !944
  br i1 %135, label %136, label %139, !dbg !945

136:                                              ; preds = %132
  %137 = load float, ptr %93, align 4, !dbg !946
  %138 = fneg float %137, !dbg !948
  store float %138, ptr %93, align 4, !dbg !949
  br label %139, !dbg !950

139:                                              ; preds = %132, %136, %128
  %140 = load i32, ptr addrspace(271) %106, align 4, !dbg !951
  %141 = and i32 %140, 2, !dbg !953
  %142 = icmp eq i32 %141, 0, !dbg !954
  br i1 %142, label %150, label %143, !dbg !955

143:                                              ; preds = %139
  %144 = call i32 @Port_Rand() #5, !dbg !956
  %145 = and i32 %144, 1, !dbg !959
  %146 = icmp eq i32 %145, 0, !dbg !960
  br i1 %146, label %147, label %150, !dbg !961

147:                                              ; preds = %143
  %148 = load float, ptr %69, align 4, !dbg !962
  %149 = fneg float %148, !dbg !964
  store float %149, ptr %69, align 4, !dbg !965
  br label %150, !dbg !966

150:                                              ; preds = %143, %147, %139
  %151 = load i32, ptr addrspace(271) %106, align 4, !dbg !967
  %152 = and i32 %151, 1, !dbg !969
  %153 = icmp eq i32 %152, 0, !dbg !970
  br i1 %153, label %157, label %154, !dbg !971

154:                                              ; preds = %150
  %155 = load float, ptr %69, align 4, !dbg !972
  %156 = fneg float %155, !dbg !974
  store float %156, ptr %69, align 4, !dbg !975
  br label %157, !dbg !976

157:                                              ; preds = %154, %150
  %158 = getelementptr inbounds nuw i8, ptr %1, i64 748, !dbg !977
  %159 = load float, ptr %158, align 4, !dbg !977
  %160 = getelementptr inbounds nuw i8, ptr %1, i64 752, !dbg !978
  %161 = load float, ptr %160, align 16, !dbg !978
  %162 = fadd float %159, %161, !dbg !979
  %163 = call float @Rand_FloatRange(float noundef %159, float noundef %162) #5, !dbg !980
  %164 = fmul float %163, 3.000000e+01, !dbg !981
  %165 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !982
  store float %164, ptr %165, align 4, !dbg !983
  %166 = getelementptr inbounds nuw i8, ptr %0, i64 340, !dbg !984
  store float 0.000000e+00, ptr %166, align 4, !dbg !985
  %167 = fcmp ugt float %164, 0.000000e+00, !dbg !986
  br i1 %167, label %168, label %460, !dbg !988

168:                                              ; preds = %157
  %169 = getelementptr inbounds nuw i8, ptr %0, i64 364, !dbg !989
  store ptr addrspace(271) null, ptr %169, align 4, !dbg !990
  %170 = getelementptr inbounds nuw i8, ptr %0, i64 368, !dbg !991
  store ptr addrspace(271) null, ptr %170, align 4, !dbg !992
  %171 = getelementptr inbounds nuw i8, ptr %1, i64 958, !dbg !993
  %172 = load i8, ptr %171, align 2, !dbg !993
  %173 = getelementptr inbounds nuw i8, ptr %1, i64 959, !dbg !995
  %174 = load i8, ptr %173, align 1, !dbg !995
  %175 = icmp eq i8 %172, %174, !dbg !996
  %176 = select i1 %175, i8 0, i8 %174, !dbg !997
  %177 = add i8 %172, %176, !dbg !997
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 360, !dbg !998
  store i8 %177, ptr %178, align 4, !dbg !998
  %179 = load i32, ptr addrspace(271) %106, align 4, !dbg !999
  %180 = and i32 %179, 4, !dbg !1001
  %181 = icmp eq i32 %180, 0, !dbg !1002
  br i1 %181, label %185, label %182, !dbg !1003

182:                                              ; preds = %168
  %183 = load float, ptr %69, align 4, !dbg !1004
  %184 = fcmp olt float %183, 0.000000e+00, !dbg !1005
  br i1 %184, label %186, label %185, !dbg !1006

185:                                              ; preds = %182, %168
  br label %186

186:                                              ; preds = %182, %185
  %187 = phi float [ 1.562500e-02, %185 ], [ 9.843750e-01, %182 ]
  %188 = phi float [ 9.843750e-01, %185 ], [ 1.562500e-02, %182 ]
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1007
  store float %187, ptr %189, align 4, !dbg !1007
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !1007
  store float 1.562500e-02, ptr %190, align 4, !dbg !1007
  %191 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1007
  store float 1.562500e-02, ptr %191, align 4, !dbg !1007
  %192 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !1007
  store float %188, ptr %192, align 4, !dbg !1007
  %193 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1007
  store float 9.843750e-01, ptr %193, align 4, !dbg !1007
  %194 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !1007
  store float %187, ptr %194, align 4, !dbg !1007
  %195 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1007
  store float %188, ptr %195, align 4, !dbg !1007
  %196 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1007
  store float 9.843750e-01, ptr %196, align 4, !dbg !1007
  %197 = getelementptr inbounds nuw i8, ptr %1, i64 956, !dbg !1008
  %198 = load i8, ptr %197, align 4, !dbg !1008
  %199 = zext i8 %198 to i32, !dbg !1009
  %200 = add nsw i32 %199, -1, !dbg !1010
  %201 = sitofp i32 %200 to float, !dbg !1009
  %202 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef %201) #5, !dbg !1011
  %203 = getelementptr inbounds nuw i8, ptr %0, i64 344, !dbg !1012
  store float %202, ptr %203, align 4, !dbg !1013
  %204 = load i32, ptr addrspace(271) %106, align 4, !dbg !1014
  %205 = and i32 %204, 8, !dbg !1016
  %206 = icmp eq i32 %205, 0, !dbg !1017
  br i1 %206, label %227, label %207, !dbg !1018

207:                                              ; preds = %186
  %208 = getelementptr inbounds nuw i8, ptr %1, i64 840, !dbg !1019
  %209 = load float, ptr %208, align 8, !dbg !1019
  %210 = fmul float %209, 3.000000e+01, !dbg !1021
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !1022
  store float %210, ptr %211, align 4, !dbg !1023
  %212 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !1024
  store float 0.000000e+00, ptr %212, align 4, !dbg !1025
  %213 = load float, ptr %208, align 8, !dbg !1026
  %214 = fcmp ogt float %213, 0.000000e+00, !dbg !1028
  br i1 %214, label %215, label %227, !dbg !1029

215:                                              ; preds = %207
  %216 = getelementptr inbounds nuw i8, ptr %1, i64 836, !dbg !1030
  %217 = load float, ptr %216, align 4, !dbg !1030
  %218 = getelementptr inbounds nuw i8, ptr %1, i64 832, !dbg !1032
  %219 = load float, ptr %218, align 16, !dbg !1032
  %220 = fsub float %217, %219, !dbg !1033
  %221 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !1034
  store float %220, ptr %221, align 4, !dbg !1035
  %222 = load float, ptr %218, align 16, !dbg !1036
  %223 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1037
  store float %222, ptr %223, align 4, !dbg !1038
  %224 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !1039
  %225 = load i32, ptr %224, align 4, !dbg !1040
  %226 = or i32 %225, 2048, !dbg !1041
  store i32 %226, ptr %224, align 4, !dbg !1042
  br label %227, !dbg !1043

227:                                              ; preds = %207, %215, %186
  %228 = load i32, ptr addrspace(271) %106, align 4, !dbg !1044
  %229 = and i32 %228, 128, !dbg !1046
  %230 = icmp eq i32 %229, 0, !dbg !1047
  br i1 %230, label %280, label %231, !dbg !1048

231:                                              ; preds = %227
  %232 = getelementptr inbounds nuw i8, ptr %1, i64 944, !dbg !1049
  %233 = load float, ptr %232, align 16, !dbg !1049
  %234 = fmul float %233, 3.000000e+01, !dbg !1051
  %235 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !1052
  store float %234, ptr %235, align 4, !dbg !1053
  %236 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !1054
  store float 0.000000e+00, ptr %236, align 4, !dbg !1055
  %237 = fcmp ogt float %234, 0.000000e+00, !dbg !1056
  br i1 %237, label %238, label %284, !dbg !1058

238:                                              ; preds = %231
  %239 = getelementptr inbounds nuw i8, ptr %1, i64 932, !dbg !1059
  %240 = load float, ptr %239, align 4, !dbg !1061
  %241 = getelementptr inbounds nuw i8, ptr %1, i64 920, !dbg !1062
  %242 = load float, ptr %241, align 8, !dbg !1063
  %243 = fsub float %240, %242, !dbg !1064
  %244 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !1065
  store float %243, ptr %244, align 4, !dbg !1066
  %245 = getelementptr inbounds nuw i8, ptr %1, i64 936, !dbg !1067
  %246 = load float, ptr %245, align 8, !dbg !1067
  %247 = getelementptr inbounds nuw i8, ptr %1, i64 924, !dbg !1068
  %248 = load float, ptr %247, align 4, !dbg !1068
  %249 = fsub float %246, %248, !dbg !1069
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !1070
  store float %249, ptr %250, align 4, !dbg !1071
  %251 = getelementptr inbounds nuw i8, ptr %1, i64 940, !dbg !1072
  %252 = load float, ptr %251, align 4, !dbg !1072
  %253 = getelementptr inbounds nuw i8, ptr %1, i64 928, !dbg !1073
  %254 = load float, ptr %253, align 8, !dbg !1073
  %255 = fsub float %252, %254, !dbg !1074
  %256 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !1075
  store float %255, ptr %256, align 4, !dbg !1076
  %257 = load float, ptr %241, align 8, !dbg !1077
  %258 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !1078
  store float %257, ptr %258, align 4, !dbg !1079
  %259 = load float, ptr %247, align 4, !dbg !1080
  %260 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !1081
  store float %259, ptr %260, align 4, !dbg !1082
  %261 = load float, ptr %253, align 8, !dbg !1083
  %262 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !1084
  store float %261, ptr %262, align 4, !dbg !1085
  %263 = fcmp une float %243, 0.000000e+00, !dbg !1086
  br i1 %263, label %264, label %268, !dbg !1088

264:                                              ; preds = %238
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !1089
  %266 = load i32, ptr %265, align 4, !dbg !1091
  %267 = or i32 %266, 65536, !dbg !1092
  store i32 %267, ptr %265, align 4, !dbg !1093
  br label %268, !dbg !1094

268:                                              ; preds = %264, %238
  %269 = fcmp une float %249, 0.000000e+00, !dbg !1095
  br i1 %269, label %270, label %274, !dbg !1097

270:                                              ; preds = %268
  %271 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !1098
  %272 = load i32, ptr %271, align 4, !dbg !1100
  %273 = or i32 %272, 131072, !dbg !1101
  store i32 %273, ptr %271, align 4, !dbg !1102
  br label %274, !dbg !1103

274:                                              ; preds = %270, %268
  %275 = fcmp une float %255, 0.000000e+00, !dbg !1104
  br i1 %275, label %276, label %284, !dbg !1106

276:                                              ; preds = %274
  %277 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !1107
  %278 = load i32, ptr %277, align 4, !dbg !1109
  %279 = or i32 %278, 262144, !dbg !1110
  store i32 %279, ptr %277, align 4, !dbg !1111
  br label %284, !dbg !1112

280:                                              ; preds = %227
  %281 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !1113
  store float 1.000000e+00, ptr %281, align 4, !dbg !1115
  %282 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !1116
  store float 1.000000e+00, ptr %282, align 4, !dbg !1117
  %283 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !1118
  store float 1.000000e+00, ptr %283, align 4, !dbg !1119
  br label %284

284:                                              ; preds = %231, %276, %274, %280
  %285 = getelementptr inbounds nuw i8, ptr %1, i64 668, !dbg !1120
  %286 = load float, ptr %285, align 4, !dbg !1121
  %287 = getelementptr inbounds nuw i8, ptr %1, i64 680, !dbg !1122
  %288 = load float, ptr %287, align 8, !dbg !1123
  %289 = fadd float %286, %288, !dbg !1124
  %290 = call float @Rand_FloatRange(float noundef %286, float noundef %289) #5, !dbg !1125
    #dbg_value(float %290, !773, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !790)
  %291 = getelementptr inbounds nuw i8, ptr %1, i64 672, !dbg !1126
  %292 = load float, ptr %291, align 8, !dbg !1126
  %293 = getelementptr inbounds nuw i8, ptr %1, i64 684, !dbg !1127
  %294 = load float, ptr %293, align 4, !dbg !1127
  %295 = fadd float %292, %294, !dbg !1128
  %296 = call float @Rand_FloatRange(float noundef %292, float noundef %295) #5, !dbg !1129
    #dbg_value(float %296, !773, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !790)
  %297 = getelementptr inbounds nuw i8, ptr %1, i64 676, !dbg !1130
  %298 = load float, ptr %297, align 4, !dbg !1130
  %299 = getelementptr inbounds nuw i8, ptr %1, i64 688, !dbg !1131
  %300 = load float, ptr %299, align 8, !dbg !1131
  %301 = fadd float %298, %300, !dbg !1132
  %302 = call float @Rand_FloatRange(float noundef %298, float noundef %301) #5, !dbg !1133
    #dbg_value(float %302, !773, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !790)
  %303 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !1134
  store float %290, ptr %303, align 4, !dbg !1135
  %304 = fsub float %296, %290, !dbg !1136
  %305 = load float, ptr %165, align 4, !dbg !1137
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 544, !dbg !1138
  %307 = load float, ptr addrspace(271) %306, align 4, !dbg !1138
  %308 = fmul float %305, %307, !dbg !1139
  %309 = fdiv float %304, %308, !dbg !1140
  %310 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !1141
  store float %309, ptr %310, align 4, !dbg !1142
  %311 = fsub float %302, %296, !dbg !1143
  %312 = load float, ptr addrspace(271) %306, align 4, !dbg !1144
  %313 = fsub float 1.000000e+00, %312, !dbg !1145
  %314 = fmul float %305, %313, !dbg !1146
  %315 = fdiv float %311, %314, !dbg !1147
  %316 = getelementptr inbounds nuw i8, ptr %0, i64 324, !dbg !1148
  store float %315, ptr %316, align 4, !dbg !1149
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 548, !dbg !1150
  %318 = load float, ptr addrspace(271) %317, align 4, !dbg !1150
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 552, !dbg !1151
  %320 = load float, ptr addrspace(271) %319, align 4, !dbg !1151
  %321 = fadd float %318, %320, !dbg !1152
  %322 = call float @Rand_FloatRange(float noundef %318, float noundef %321) #5, !dbg !1153
  %323 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !1154
  store float %322, ptr %323, align 4, !dbg !1155
  %324 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !1156
  store float %322, ptr %324, align 4, !dbg !1157
  %325 = getelementptr inbounds nuw i8, ptr %1, i64 692, !dbg !1158
  %326 = load float, ptr %325, align 4, !dbg !1159
  %327 = getelementptr inbounds nuw i8, ptr %1, i64 704, !dbg !1160
  %328 = load float, ptr %327, align 16, !dbg !1161
  %329 = fadd float %326, %328, !dbg !1162
  %330 = call float @Rand_FloatRange(float noundef %326, float noundef %329) #5, !dbg !1163
    #dbg_value(float %330, !773, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !790)
  %331 = getelementptr inbounds nuw i8, ptr %1, i64 696, !dbg !1164
  %332 = load float, ptr %331, align 8, !dbg !1164
  %333 = getelementptr inbounds nuw i8, ptr %1, i64 708, !dbg !1165
  %334 = load float, ptr %333, align 4, !dbg !1165
  %335 = fadd float %332, %334, !dbg !1166
  %336 = call float @Rand_FloatRange(float noundef %332, float noundef %335) #5, !dbg !1167
    #dbg_value(float %336, !773, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !790)
  %337 = getelementptr inbounds nuw i8, ptr %1, i64 700, !dbg !1168
  %338 = load float, ptr %337, align 4, !dbg !1168
  %339 = getelementptr inbounds nuw i8, ptr %1, i64 712, !dbg !1169
  %340 = load float, ptr %339, align 8, !dbg !1169
  %341 = fadd float %338, %340, !dbg !1170
  %342 = call float @Rand_FloatRange(float noundef %338, float noundef %341) #5, !dbg !1171
    #dbg_value(float %342, !773, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !790)
  %343 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !1172
  store float %330, ptr %343, align 4, !dbg !1173
  %344 = fsub float %336, %330, !dbg !1174
  %345 = load float, ptr %165, align 4, !dbg !1175
  %346 = load float, ptr addrspace(271) %306, align 4, !dbg !1176
  %347 = fmul float %345, %346, !dbg !1177
  %348 = fdiv float %344, %347, !dbg !1178
  %349 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1179
  store float %348, ptr %349, align 4, !dbg !1180
  %350 = fsub float %342, %336, !dbg !1181
  %351 = load float, ptr addrspace(271) %306, align 4, !dbg !1182
  %352 = fsub float 1.000000e+00, %351, !dbg !1183
  %353 = fmul float %345, %352, !dbg !1184
  %354 = fdiv float %350, %353, !dbg !1185
  %355 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !1186
  store float %354, ptr %355, align 4, !dbg !1187
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 556, !dbg !1188
  %357 = load float, ptr addrspace(271) %356, align 4, !dbg !1188
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 560, !dbg !1189
  %359 = load float, ptr addrspace(271) %358, align 4, !dbg !1189
  %360 = fadd float %357, %359, !dbg !1190
  %361 = call float @Rand_FloatRange(float noundef %357, float noundef %360) #5, !dbg !1191
  %362 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !1192
  store float %361, ptr %362, align 4, !dbg !1193
  %363 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 16) #5, !dbg !1194
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 578, !dbg !1195
  %365 = load i8, ptr addrspace(271) %364, align 2, !dbg !1196
  switch i8 %365, label %374 [
    i8 2, label %366
    i8 1, label %370
  ], !dbg !1197

366:                                              ; preds = %284
  %367 = call i32 @Port_Rand() #5, !dbg !1198
  %368 = and i32 %367, 1, !dbg !1201
  %369 = icmp eq i32 %368, 0, !dbg !1202
  br i1 %369, label %370, label %374, !dbg !1203

370:                                              ; preds = %366, %284
  %371 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !1204
  %372 = load i32, ptr %371, align 4, !dbg !1205
  %373 = or i32 %372, 64, !dbg !1206
  store i32 %373, ptr %371, align 4, !dbg !1207
  br label %374, !dbg !1208

374:                                              ; preds = %366, %284, %370
  %375 = getelementptr inbounds nuw i8, ptr %1, i64 912, !dbg !1209
  %376 = load float, ptr %375, align 16, !dbg !1210
  %377 = getelementptr inbounds nuw i8, ptr %0, i64 348, !dbg !1211
  store float %376, ptr %377, align 4, !dbg !1212
  %378 = getelementptr inbounds nuw i8, ptr %1, i64 916, !dbg !1213
  %379 = load float, ptr %378, align 4, !dbg !1214
  %380 = getelementptr inbounds nuw i8, ptr %0, i64 352, !dbg !1215
  store float %379, ptr %380, align 4, !dbg !1216
  %381 = getelementptr inbounds nuw i8, ptr %0, i64 332, !dbg !1217
  store float 0.000000e+00, ptr %381, align 4, !dbg !1218
  %382 = load float, ptr %165, align 4, !dbg !1219
  %383 = fsub float %379, %376, !dbg !1220
  %384 = fmul float %383, %382, !dbg !1221
  %385 = getelementptr inbounds nuw i8, ptr %0, i64 328, !dbg !1222
  store float %384, ptr %385, align 4, !dbg !1223
  %386 = fcmp une float %384, %382, !dbg !1224
  %387 = fcmp ogt float %384, 0.000000e+00
  %388 = and i1 %386, %387, !dbg !1226
  br i1 %388, label %389, label %393, !dbg !1226

389:                                              ; preds = %374
  %390 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !1227
  %391 = load i32, ptr %390, align 4, !dbg !1229
  %392 = or i32 %391, 32768, !dbg !1230
  store i32 %392, ptr %390, align 4, !dbg !1231
  br label %393, !dbg !1232

393:                                              ; preds = %389, %374
  %394 = getelementptr inbounds nuw i8, ptr %1, i64 848, !dbg !1233
  %395 = load float, ptr %394, align 16, !dbg !1234
  %396 = getelementptr inbounds nuw i8, ptr %1, i64 864, !dbg !1235
  %397 = load float, ptr %396, align 16, !dbg !1236
  %398 = fadd float %395, %397, !dbg !1237
  %399 = call float @Rand_FloatRange(float noundef %395, float noundef %398) #5, !dbg !1238
  %400 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1239
  store float %399, ptr %400, align 4, !dbg !1240
  %401 = getelementptr inbounds nuw i8, ptr %1, i64 852, !dbg !1241
  %402 = load float, ptr %401, align 4, !dbg !1241
  %403 = getelementptr inbounds nuw i8, ptr %1, i64 868, !dbg !1242
  %404 = load float, ptr %403, align 4, !dbg !1242
  %405 = fadd float %402, %404, !dbg !1243
  %406 = call float @Rand_FloatRange(float noundef %402, float noundef %405) #5, !dbg !1244
  %407 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1245
  store float %406, ptr %407, align 4, !dbg !1246
  %408 = getelementptr inbounds nuw i8, ptr %1, i64 856, !dbg !1247
  %409 = load float, ptr %408, align 8, !dbg !1247
  %410 = getelementptr inbounds nuw i8, ptr %1, i64 872, !dbg !1248
  %411 = load float, ptr %410, align 8, !dbg !1248
  %412 = fadd float %409, %411, !dbg !1249
  %413 = call float @Rand_FloatRange(float noundef %409, float noundef %412) #5, !dbg !1250
  %414 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1251
  store float %413, ptr %414, align 4, !dbg !1252
  %415 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !1253
  store float 0.000000e+00, ptr %415, align 4, !dbg !1254
  %416 = getelementptr inbounds nuw i8, ptr %1, i64 880, !dbg !1255
  %417 = load float, ptr %416, align 16, !dbg !1256
  %418 = getelementptr inbounds nuw i8, ptr %1, i64 896, !dbg !1257
  %419 = load float, ptr %418, align 16, !dbg !1258
  %420 = fadd float %417, %419, !dbg !1259
  %421 = call float @Rand_FloatRange(float noundef %417, float noundef %420) #5, !dbg !1260
  store float %421, ptr %5, align 4, !dbg !1261, !DIAssignID !1262
    #dbg_assign(float %421, !774, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1262, ptr %5, !DIExpression(), !790)
  %422 = getelementptr inbounds nuw i8, ptr %1, i64 884, !dbg !1263
  %423 = load float, ptr %422, align 4, !dbg !1263
  %424 = getelementptr inbounds nuw i8, ptr %1, i64 900, !dbg !1264
  %425 = load float, ptr %424, align 4, !dbg !1264
  %426 = fadd float %423, %425, !dbg !1265
  %427 = call float @Rand_FloatRange(float noundef %423, float noundef %426) #5, !dbg !1266
  %428 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1267
  store float %427, ptr %428, align 4, !dbg !1268, !DIAssignID !1269
    #dbg_assign(float %427, !774, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1269, ptr %428, !DIExpression(), !790)
  %429 = getelementptr inbounds nuw i8, ptr %1, i64 888, !dbg !1270
  %430 = load float, ptr %429, align 8, !dbg !1270
  %431 = getelementptr inbounds nuw i8, ptr %1, i64 904, !dbg !1271
  %432 = load float, ptr %431, align 8, !dbg !1271
  %433 = fadd float %430, %432, !dbg !1272
  %434 = call float @Rand_FloatRange(float noundef %430, float noundef %433) #5, !dbg !1273
  %435 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1274
  store float %434, ptr %435, align 4, !dbg !1275, !DIAssignID !1276
    #dbg_assign(float %434, !774, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1276, ptr %435, !DIExpression(), !790)
  %436 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1277
  store float 0.000000e+00, ptr %436, align 4, !dbg !1278, !DIAssignID !1279
    #dbg_assign(float 0.000000e+00, !774, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1279, ptr %436, !DIExpression(), !790)
  call void @Vec4_Clamp(ptr noundef nonnull %400, ptr noundef nonnull %400, float noundef 0.000000e+00, float noundef 2.550000e+02) #5, !dbg !1280
  call void @Vec4_Clamp(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef 0.000000e+00, float noundef 2.550000e+02) #5, !dbg !1281
  %437 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1282
  call void @Vec4_Copy(ptr noundef nonnull %437, ptr noundef nonnull %400) #5, !dbg !1283
  %438 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1284
  call void @Vec3_Sub(ptr noundef nonnull %438, ptr noundef nonnull %5, ptr noundef nonnull %400) #5, !dbg !1285
  %439 = getelementptr inbounds nuw i8, ptr %1, i64 860, !dbg !1286
  %440 = load float, ptr %439, align 4, !dbg !1286
  %441 = getelementptr inbounds nuw i8, ptr %1, i64 876, !dbg !1287
  %442 = load float, ptr %441, align 4, !dbg !1287
  %443 = fadd float %440, %442, !dbg !1288
  %444 = call float @Rand_FloatRange(float noundef %440, float noundef %443) #5, !dbg !1289
  %445 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !1290
    #dbg_value(float %444, !1291, !DIExpression(), !1298)
    #dbg_value(float 0.000000e+00, !1296, !DIExpression(), !1298)
    #dbg_value(float 2.550000e+02, !1297, !DIExpression(), !1298)
  %446 = fcmp olt float %444, 0.000000e+00, !dbg !1300
  %447 = fcmp ogt float %444, 2.550000e+02, !dbg !1302
  %448 = select i1 %447, float 2.550000e+02, float %444, !dbg !1302
  %449 = select i1 %446, float 0.000000e+00, float %448, !dbg !1302
  store float %449, ptr %445, align 4, !dbg !1303
  %450 = load float, ptr %165, align 4, !dbg !1304
  %451 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 536, !dbg !1305
  %452 = load float, ptr addrspace(271) %451, align 4, !dbg !1305
  %453 = fmul float %450, %452, !dbg !1306
  %454 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !1307
  store float %453, ptr %454, align 4, !dbg !1308
  %455 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 540, !dbg !1309
  %456 = load float, ptr addrspace(271) %455, align 4, !dbg !1309
  %457 = fsub float 1.000000e+00, %456, !dbg !1310
  %458 = fmul float %450, %457, !dbg !1311
  %459 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !1312
  store float %458, ptr %459, align 4, !dbg !1313
  br label %460, !dbg !1314

460:                                              ; preds = %157, %393
  %461 = phi i32 [ 1, %393 ], [ 0, %157 ], !dbg !790
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1315
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1315
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1315
  ret i32 %461, !dbg !1316
}

; Function Attrs: noimplicitfloat
declare !dbg !1317 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1320 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1323 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1324 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1325 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1328 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1329 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1332 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1335 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1338 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1341 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1342 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!16, !17, !18, !19, !20, !21, !22}
!llvm.ident = !{!23}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_x_c.c", directory: "/src")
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
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !14, line: 17, baseType: !15)
!14 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!15 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!16 = !{i32 7, !"Dwarf Version", i32 4}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 2}
!19 = !{i32 8, !"PIC Level", i32 2}
!20 = !{i32 7, !"uwtable", i32 2}
!21 = !{i32 1, !"MaxTLSAlign", i32 65536}
!22 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!23 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!24 = distinct !DISubprogram(name: "EftQuadMgr_Init", scope: !25, file: !25, line: 77, type: !26, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !48, keyInstructions: true)
!25 = !DIFile(filename: "src/battle/eft_x_c.c", directory: "/src")
!26 = !DISubroutineType(types: !27)
!27 = !{null, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXTask", file: !30, line: 42, baseType: !31)
!30 = !DIFile(filename: "include/battle/eft_x.h", directory: "/src")
!31 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXTask", file: !30, line: 36, size: 480, elements: !32)
!32 = !{!33, !36, !40, !43, !47}
!33 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !31, file: !30, line: 37, baseType: !34, size: 8)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !14, line: 14, baseType: !35)
!35 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !31, file: !30, line: 38, baseType: !37, size: 312, offset: 8)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 312, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 39)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !31, file: !30, line: 39, baseType: !41, size: 32, offset: 320)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !31, file: !30, line: 40, baseType: !44, size: 96, offset: 352)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 96, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 12)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !31, file: !30, line: 41, baseType: !42, size: 32, offset: 448)
!48 = !{!49, !50, !53}
!49 = !DILocalVariable(name: "task", arg: 1, scope: !24, file: !25, line: 77, type: !28)
!50 = !DILocalVariable(name: "__r2l1", scope: !51, file: !25, line: 78, type: !52)
!51 = distinct !DILexicalBlock(scope: !24, file: !25, line: 78, column: 20)
!52 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!53 = !DILocalVariable(name: "__r2l2", scope: !51, file: !25, line: 78, type: !13)
!54 = !DILocation(line: 0, scope: !24)
!55 = !DILocation(line: 0, scope: !51)
!56 = !DILocation(line: 78, column: 88, scope: !51, atomGroup: 3, atomRank: 2)
!57 = !DILocation(line: 78, column: 111, scope: !51, atomGroup: 1, atomRank: 2)
!58 = !DILocation(line: 78, column: 19, scope: !24, atomGroup: 1, atomRank: 2)
!59 = !DILocation(line: 78, column: 17, scope: !24, atomGroup: 1, atomRank: 1)
!60 = !DILocation(line: 79, column: 5, scope: !24)
!61 = !DILocation(line: 80, column: 25, scope: !24, atomGroup: 4, atomRank: 3)
!62 = !DILocation(line: 80, column: 25, scope: !24, atomGroup: 4, atomRank: 2)
!63 = !DILocation(line: 80, column: 5, scope: !24)
!64 = !DILocation(line: 80, column: 18, scope: !24)
!65 = !DILocation(line: 80, column: 23, scope: !24, atomGroup: 4, atomRank: 1)
!66 = !DILocation(line: 81, column: 1, scope: !24, atomGroup: 5, atomRank: 1)
!67 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !25, file: !25, line: 44, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!68 = !DISubroutineType(types: !69)
!69 = !{!13}
!70 = !DISubprogram(name: "BtlPool_Alloc", scope: !25, file: !25, line: 45, type: !71, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!71 = !DISubroutineType(types: !72)
!72 = !{!73, !13, !13}
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!74 = !DISubprogram(name: "memset", scope: !25, file: !25, line: 27, type: !75, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!75 = !DISubroutineType(types: !76)
!76 = !{!73, !73, !13, !77}
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !14, line: 18, baseType: !78)
!78 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!79 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !25, file: !25, line: 47, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!80 = !DISubroutineType(types: !81)
!81 = !{!73, !73, !13, !13}
!82 = distinct !DISubprogram(name: "EftQuadMgr_Update", scope: !25, file: !25, line: 84, type: !26, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !83, keyInstructions: true)
!83 = !{!84}
!84 = !DILocalVariable(name: "task", arg: 1, scope: !82, file: !25, line: 84, type: !28)
!85 = !DILocation(line: 0, scope: !82)
!86 = !DILocation(line: 85, column: 1, scope: !82, atomGroup: 1, atomRank: 1)
!87 = distinct !DISubprogram(name: "EftQuadMgr_Reset", scope: !25, file: !25, line: 88, type: !26, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !88, keyInstructions: true)
!88 = !{!89}
!89 = !DILocalVariable(name: "task", arg: 1, scope: !87, file: !25, line: 88, type: !28)
!90 = !DILocation(line: 0, scope: !87)
!91 = !DILocation(line: 89, column: 12, scope: !87)
!92 = !DILocation(line: 89, column: 5, scope: !87)
!93 = !DILocation(line: 90, column: 1, scope: !87, atomGroup: 1, atomRank: 1)
!94 = distinct !DISubprogram(name: "EftQuadMgr_Term", scope: !25, file: !25, line: 93, type: !26, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !95, keyInstructions: true)
!95 = !{!96, !97, !171}
!96 = !DILocalVariable(name: "task", arg: 1, scope: !94, file: !25, line: 93, type: !28)
!97 = !DILocalVariable(name: "__r2l3", scope: !98, file: !25, line: 94, type: !99)
!98 = distinct !DILexicalBlock(scope: !94, file: !25, line: 94, column: 6)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart9Mgr", file: !30, line: 508, baseType: !101)
!101 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart9Mgr", file: !30, line: 503, size: 614528, elements: !102)
!102 = !{!103, !165, !166, !167}
!103 = !DIDerivedType(tag: DW_TAG_member, name: "ptcl", scope: !101, file: !30, line: 504, baseType: !104, size: 614400)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 614400, elements: !163)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart9Ptcl", file: !30, line: 439, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart9Ptcl", file: !30, line: 395, size: 3072, elements: !107)
!107 = !{!108, !109, !110, !111, !112, !113, !114, !115, !116, !120, !125, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !159, !161, !162}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !106, file: !30, line: 396, baseType: !4, size: 128)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !106, file: !30, line: 397, baseType: !4, size: 128, offset: 128)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !106, file: !30, line: 398, baseType: !4, size: 128, offset: 256)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !106, file: !30, line: 399, baseType: !4, size: 128, offset: 384)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "color0", scope: !106, file: !30, line: 400, baseType: !4, size: 128, offset: 512)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "colorStep", scope: !106, file: !30, line: 401, baseType: !4, size: 128, offset: 640)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !106, file: !30, line: 402, baseType: !4, size: 128, offset: 768)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !106, file: !30, line: 403, baseType: !4, size: 128, offset: 896)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !106, file: !30, line: 404, baseType: !117, size: 512, offset: 1024)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 512, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 64)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !106, file: !30, line: 405, baseType: !121, size: 256, offset: 1536)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 256, elements: !123)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !14, line: 21, baseType: !9)
!123 = !{!124}
!124 = !DISubrange(count: 8)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "rotVel", scope: !106, file: !30, line: 406, baseType: !126, size: 96, offset: 1792)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 96, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 3)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unkEC", scope: !106, file: !30, line: 407, baseType: !122, size: 32, offset: 1888)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unkF0", scope: !106, file: !30, line: 408, baseType: !122, size: 32, offset: 1920)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unkF4", scope: !106, file: !30, line: 409, baseType: !122, size: 32, offset: 1952)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "stretchStep", scope: !106, file: !30, line: 410, baseType: !126, size: 96, offset: 1984)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk104", scope: !106, file: !30, line: 411, baseType: !122, size: 32, offset: 2080)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "unk108", scope: !106, file: !30, line: 412, baseType: !122, size: 32, offset: 2112)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unk10C", scope: !106, file: !30, line: 413, baseType: !122, size: 32, offset: 2144)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unk110", scope: !106, file: !30, line: 414, baseType: !122, size: 32, offset: 2176)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unk114", scope: !106, file: !30, line: 415, baseType: !122, size: 32, offset: 2208)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk118", scope: !106, file: !30, line: 416, baseType: !122, size: 32, offset: 2240)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unk11C", scope: !106, file: !30, line: 417, baseType: !122, size: 32, offset: 2272)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "stretch", scope: !106, file: !30, line: 418, baseType: !126, size: 96, offset: 2304)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "stretchAge", scope: !106, file: !30, line: 419, baseType: !122, size: 32, offset: 2400)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "stretchTime", scope: !106, file: !30, line: 420, baseType: !122, size: 32, offset: 2432)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "unk134", scope: !106, file: !30, line: 421, baseType: !122, size: 32, offset: 2464)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unk138", scope: !106, file: !30, line: 422, baseType: !122, size: 32, offset: 2496)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !106, file: !30, line: 423, baseType: !122, size: 32, offset: 2528)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "sizeStep0", scope: !106, file: !30, line: 424, baseType: !122, size: 32, offset: 2560)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "sizeStep1", scope: !106, file: !30, line: 425, baseType: !122, size: 32, offset: 2592)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk148", scope: !106, file: !30, line: 426, baseType: !122, size: 32, offset: 2624)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk14C", scope: !106, file: !30, line: 427, baseType: !122, size: 32, offset: 2656)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !106, file: !30, line: 428, baseType: !122, size: 32, offset: 2688)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !106, file: !30, line: 429, baseType: !122, size: 32, offset: 2720)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "texFrame", scope: !106, file: !30, line: 430, baseType: !122, size: 32, offset: 2752)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk15C", scope: !106, file: !30, line: 431, baseType: !122, size: 32, offset: 2784)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk160", scope: !106, file: !30, line: 432, baseType: !122, size: 32, offset: 2816)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !106, file: !30, line: 433, baseType: !13, size: 32, offset: 2848)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "texSlot", scope: !106, file: !30, line: 434, baseType: !34, size: 8, offset: 2880)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unk169", scope: !106, file: !30, line: 435, baseType: !158, size: 24, offset: 2888)
!158 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 24, elements: !127)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !106, file: !30, line: 436, baseType: !160, size: 32, offset: 2912)
!160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 32)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !106, file: !30, line: 437, baseType: !160, size: 32, offset: 2944)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unk174", scope: !106, file: !30, line: 438, baseType: !44, size: 96, offset: 2976)
!163 = !{!164}
!164 = !DISubrange(count: 200)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !101, file: !30, line: 505, baseType: !13, size: 32, offset: 614400)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !101, file: !30, line: 506, baseType: !42, size: 32, offset: 614432)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !101, file: !30, line: 507, baseType: !168, size: 64, offset: 614464)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 64, elements: !169)
!169 = !{!170}
!170 = !DISubrange(count: 2)
!171 = !DILocalVariable(name: "__r2l4", scope: !98, file: !25, line: 94, type: !13)
!172 = !DILocation(line: 0, scope: !94)
!173 = !DILocation(line: 94, column: 30, scope: !98, atomGroup: 1, atomRank: 2)
!174 = !DILocation(line: 0, scope: !98)
!175 = !DILocation(line: 94, column: 66, scope: !98, atomGroup: 2, atomRank: 2)
!176 = !DILocation(line: 94, column: 110, scope: !98)
!177 = !DILocation(line: 94, column: 89, scope: !98)
!178 = !DILocation(line: 95, column: 17, scope: !94, atomGroup: 3, atomRank: 1)
!179 = !DILocation(line: 96, column: 1, scope: !94, atomGroup: 4, atomRank: 1)
!180 = !DISubprogram(name: "BtlPool_Free", scope: !25, file: !25, line: 46, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!181 = !DISubroutineType(types: !182)
!182 = !{null, !13, !73}
!183 = distinct !DISubprogram(name: "EftQuad_Init", scope: !25, file: !25, line: 99, type: !184, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !248, keyInstructions: true)
!184 = !DISubroutineType(types: !185)
!185 = !{null, !28, !186}
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 64)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart9Arg", file: !30, line: 521, baseType: !188)
!188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart9Arg", file: !30, line: 511, size: 512, elements: !189)
!189 = !{!190, !217, !218, !235, !236, !244, !245, !246, !247}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !188, file: !30, line: 512, baseType: !191, size: 32)
!191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !192, size: 32)
!192 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart9Def", file: !30, line: 393, baseType: !193)
!193 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart9Def", file: !30, line: 374, size: 4640, elements: !194)
!194 = !{!195, !199, !200, !201, !202, !203, !204, !205, !206, !207, !209, !210, !211, !212, !213, !214, !215, !216}
!195 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !193, file: !30, line: 375, baseType: !196, size: 4288)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 4288, elements: !197)
!197 = !{!198}
!198 = !DISubrange(count: 536)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unk218", scope: !193, file: !30, line: 376, baseType: !122, size: 32, offset: 4288)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "unk21C", scope: !193, file: !30, line: 377, baseType: !122, size: 32, offset: 4320)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "sizeMid", scope: !193, file: !30, line: 378, baseType: !122, size: 32, offset: 4352)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk224", scope: !193, file: !30, line: 379, baseType: !122, size: 32, offset: 4384)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "unk228", scope: !193, file: !30, line: 380, baseType: !122, size: 32, offset: 4416)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unk22C", scope: !193, file: !30, line: 381, baseType: !122, size: 32, offset: 4448)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk230", scope: !193, file: !30, line: 382, baseType: !122, size: 32, offset: 4480)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !193, file: !30, line: 383, baseType: !13, size: 32, offset: 4512)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "unk238", scope: !193, file: !30, line: 384, baseType: !208, size: 16, offset: 4544)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 16, elements: !169)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !193, file: !30, line: 385, baseType: !34, size: 8, offset: 4560)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "unk23B", scope: !193, file: !30, line: 386, baseType: !208, size: 16, offset: 4568)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !193, file: !30, line: 387, baseType: !34, size: 8, offset: 4584)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !193, file: !30, line: 388, baseType: !34, size: 8, offset: 4592)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "texCols", scope: !193, file: !30, line: 389, baseType: !34, size: 8, offset: 4600)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "texRows", scope: !193, file: !30, line: 390, baseType: !34, size: 8, offset: 4608)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "unk241", scope: !193, file: !30, line: 391, baseType: !34, size: 8, offset: 4616)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "unk242", scope: !193, file: !30, line: 392, baseType: !34, size: 8, offset: 4624)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !188, file: !30, line: 513, baseType: !42, size: 32, offset: 32)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !188, file: !30, line: 514, baseType: !219, size: 32, offset: 64)
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 32)
!220 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXTexSet", file: !30, line: 55, baseType: !221)
!221 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXTexSet", file: !30, line: 51, size: 2112, elements: !222)
!222 = !{!223, !233, !234}
!223 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !221, file: !30, line: 52, baseType: !224, size: 2048)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !225, size: 2048, elements: !231)
!225 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXTexEntry", file: !30, line: 48, baseType: !226)
!226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXTexEntry", file: !30, line: 45, size: 128, elements: !227)
!227 = !{!228, !230}
!228 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !226, file: !30, line: 46, baseType: !229, size: 64)
!229 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !14, line: 20, baseType: !52)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !226, file: !30, line: 47, baseType: !229, size: 64, offset: 64)
!231 = !{!232}
!232 = !DISubrange(count: 16)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !221, file: !30, line: 53, baseType: !13, size: 32, offset: 2048)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "ready", scope: !221, file: !30, line: 54, baseType: !77, size: 32, offset: 2080)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !188, file: !30, line: 515, baseType: !13, size: 32, offset: 96)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !188, file: !30, line: 516, baseType: !237, size: 128, align: 128, offset: 128)
!237 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXVec", file: !30, line: 33, baseType: !238)
!238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXVec", file: !30, line: 28, size: 128, align: 128, elements: !239)
!239 = !{!240, !241, !242, !243}
!240 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !238, file: !30, line: 29, baseType: !122, size: 32)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !238, file: !30, line: 30, baseType: !122, size: 32, offset: 32)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !238, file: !30, line: 31, baseType: !122, size: 32, offset: 64)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !238, file: !30, line: 32, baseType: !122, size: 32, offset: 96)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !188, file: !30, line: 517, baseType: !237, size: 128, align: 128, offset: 256)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !188, file: !30, line: 518, baseType: !122, size: 32, offset: 384)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !188, file: !30, line: 519, baseType: !122, size: 32, offset: 416)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !188, file: !30, line: 520, baseType: !34, size: 8, offset: 448)
!248 = !{!249, !250, !251, !326}
!249 = !DILocalVariable(name: "task", arg: 1, scope: !183, file: !25, line: 99, type: !28)
!250 = !DILocalVariable(name: "arg", arg: 2, scope: !183, file: !25, line: 99, type: !186)
!251 = !DILocalVariable(name: "em", scope: !183, file: !25, line: 100, type: !252)
!252 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !253, size: 32)
!253 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart9", file: !30, line: 500, baseType: !254)
!254 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart9", file: !30, line: 442, size: 7808, elements: !255)
!255 = !{!256, !257, !258, !259, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !277, !278, !282, !283, !284, !285, !286, !287, !288, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !325}
!256 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !254, file: !30, line: 443, baseType: !191, size: 32)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !254, file: !30, line: 444, baseType: !42, size: 32, offset: 32)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !254, file: !30, line: 445, baseType: !219, size: 32, offset: 64)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !254, file: !30, line: 446, baseType: !260, size: 288, offset: 96)
!260 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 288, elements: !261)
!261 = !{!262}
!262 = !DISubrange(count: 36)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !254, file: !30, line: 447, baseType: !237, size: 128, align: 128, offset: 384)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !254, file: !30, line: 448, baseType: !237, size: 128, align: 128, offset: 512)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !254, file: !30, line: 449, baseType: !126, size: 96, offset: 640)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !254, file: !30, line: 450, baseType: !122, size: 32, offset: 736)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !254, file: !30, line: 451, baseType: !122, size: 32, offset: 768)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !254, file: !30, line: 452, baseType: !122, size: 32, offset: 800)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !254, file: !30, line: 453, baseType: !122, size: 32, offset: 832)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !254, file: !30, line: 454, baseType: !122, size: 32, offset: 864)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !254, file: !30, line: 455, baseType: !122, size: 32, offset: 896)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !254, file: !30, line: 456, baseType: !122, size: 32, offset: 928)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !254, file: !30, line: 457, baseType: !274, size: 4320, offset: 960)
!274 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 4320, elements: !275)
!275 = !{!276}
!276 = !DISubrange(count: 540)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !254, file: !30, line: 458, baseType: !122, size: 32, offset: 5280)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "unk298", scope: !254, file: !30, line: 459, baseType: !279, size: 32, offset: 5312)
!279 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 32, elements: !280)
!280 = !{!281}
!281 = !DISubrange(count: 4)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "size0", scope: !254, file: !30, line: 460, baseType: !126, size: 96, offset: 5344)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "size0Range", scope: !254, file: !30, line: 461, baseType: !126, size: 96, offset: 5440)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "size1", scope: !254, file: !30, line: 462, baseType: !126, size: 96, offset: 5536)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "size1Range", scope: !254, file: !30, line: 463, baseType: !126, size: 96, offset: 5632)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "arc", scope: !254, file: !30, line: 464, baseType: !122, size: 32, offset: 5728)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "arcRange", scope: !254, file: !30, line: 465, baseType: !122, size: 32, offset: 5760)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !254, file: !30, line: 466, baseType: !289, size: 192, offset: 5792)
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 192, elements: !290)
!290 = !{!128, !170}
!291 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMin", scope: !254, file: !30, line: 467, baseType: !122, size: 32, offset: 5984)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !254, file: !30, line: 468, baseType: !122, size: 32, offset: 6016)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !254, file: !30, line: 469, baseType: !122, size: 32, offset: 6048)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "rotMin", scope: !254, file: !30, line: 470, baseType: !126, size: 96, offset: 6080)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "rotRange", scope: !254, file: !30, line: 471, baseType: !126, size: 96, offset: 6176)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !254, file: !30, line: 472, baseType: !126, size: 96, offset: 6272)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "unk31C", scope: !254, file: !30, line: 473, baseType: !44, size: 96, offset: 6368)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "rotVelMin", scope: !254, file: !30, line: 474, baseType: !126, size: 96, offset: 6464)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "rotVelRange", scope: !254, file: !30, line: 475, baseType: !126, size: 96, offset: 6560)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "unk340", scope: !254, file: !30, line: 476, baseType: !122, size: 32, offset: 6656)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "unk344", scope: !254, file: !30, line: 477, baseType: !122, size: 32, offset: 6688)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "unk348", scope: !254, file: !30, line: 478, baseType: !122, size: 32, offset: 6720)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "unk34C", scope: !254, file: !30, line: 479, baseType: !279, size: 32, offset: 6752)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "colorMin", scope: !254, file: !30, line: 480, baseType: !305, size: 128, offset: 6784)
!305 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 128, elements: !280)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "colorRange", scope: !254, file: !30, line: 481, baseType: !305, size: 128, offset: 6912)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "endColorMin", scope: !254, file: !30, line: 482, baseType: !305, size: 128, offset: 7040)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "endColorRange", scope: !254, file: !30, line: 483, baseType: !305, size: 128, offset: 7168)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "unk390", scope: !254, file: !30, line: 484, baseType: !122, size: 32, offset: 7296)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "unk394", scope: !254, file: !30, line: 485, baseType: !122, size: 32, offset: 7328)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "stretch0", scope: !254, file: !30, line: 486, baseType: !126, size: 96, offset: 7360)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "stretch1", scope: !254, file: !30, line: 487, baseType: !126, size: 96, offset: 7456)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "stretchTime", scope: !254, file: !30, line: 488, baseType: !122, size: 32, offset: 7552)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !254, file: !30, line: 489, baseType: !122, size: 32, offset: 7584)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !254, file: !30, line: 490, baseType: !122, size: 32, offset: 7616)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "texFrames", scope: !254, file: !30, line: 491, baseType: !34, size: 8, offset: 7648)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !254, file: !30, line: 492, baseType: !34, size: 8, offset: 7656)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "texIdxA", scope: !254, file: !30, line: 493, baseType: !34, size: 8, offset: 7664)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "texIdxB", scope: !254, file: !30, line: 494, baseType: !34, size: 8, offset: 7672)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !254, file: !30, line: 495, baseType: !34, size: 8, offset: 7680)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C1", scope: !254, file: !30, line: 496, baseType: !158, size: 24, offset: 7688)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !254, file: !30, line: 497, baseType: !13, size: 32, offset: 7712)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !254, file: !30, line: 498, baseType: !324, size: 32, offset: 7744)
!324 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 32)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !254, file: !30, line: 499, baseType: !324, size: 32, offset: 7776)
!326 = !DILocalVariable(name: "def", scope: !183, file: !25, line: 101, type: !191)
!327 = !DILocation(line: 0, scope: !183)
!328 = !DILocation(line: 100, column: 42, scope: !183)
!329 = !DILocation(line: 100, column: 42, scope: !183, atomGroup: 1, atomRank: 2)
!330 = !DILocation(line: 101, column: 45, scope: !183, atomGroup: 2, atomRank: 2)
!331 = !DILocation(line: 103, column: 12, scope: !183)
!332 = !DILocation(line: 103, column: 5, scope: !183)
!333 = !DILocation(line: 104, column: 20, scope: !183, atomGroup: 3, atomRank: 2)
!334 = !DILocation(line: 104, column: 13, scope: !183, atomGroup: 3, atomRank: 1)
!335 = !DILocation(line: 105, column: 21, scope: !183)
!336 = !DILocation(line: 105, column: 21, scope: !183, atomGroup: 4, atomRank: 2)
!337 = !DILocation(line: 105, column: 9, scope: !183)
!338 = !DILocation(line: 105, column: 14, scope: !183, atomGroup: 4, atomRank: 1)
!339 = !DILocation(line: 106, column: 22, scope: !183)
!340 = !DILocation(line: 106, column: 22, scope: !183, atomGroup: 5, atomRank: 2)
!341 = !DILocation(line: 106, column: 9, scope: !183)
!342 = !DILocation(line: 106, column: 15, scope: !183, atomGroup: 5, atomRank: 1)
!343 = !DILocation(line: 107, column: 9, scope: !183)
!344 = !DILocation(line: 107, column: 20, scope: !183)
!345 = !DILocation(line: 107, column: 20, scope: !183, atomGroup: 6, atomRank: 1)
!346 = !DILocation(line: 108, column: 9, scope: !183)
!347 = !DILocation(line: 108, column: 20, scope: !183)
!348 = !DILocation(line: 108, column: 20, scope: !183, atomGroup: 7, atomRank: 1)
!349 = !DILocation(line: 109, column: 20, scope: !183)
!350 = !DILocation(line: 109, column: 5, scope: !183)
!351 = !DILocation(line: 110, column: 21, scope: !183)
!352 = !DILocation(line: 110, column: 21, scope: !183, atomGroup: 8, atomRank: 2)
!353 = !DILocation(line: 110, column: 9, scope: !183)
!354 = !DILocation(line: 110, column: 14, scope: !183, atomGroup: 8, atomRank: 1)
!355 = !DILocation(line: 111, column: 25, scope: !183)
!356 = !DILocation(line: 111, column: 25, scope: !183, atomGroup: 9, atomRank: 3)
!357 = !DILocation(line: 111, column: 20, scope: !183, atomGroup: 9, atomRank: 2)
!358 = !DILocation(line: 111, column: 9, scope: !183)
!359 = !DILocation(line: 111, column: 18, scope: !183, atomGroup: 9, atomRank: 1)
!360 = !DILocation(line: 112, column: 22, scope: !183)
!361 = !DILocation(line: 112, column: 22, scope: !183, atomGroup: 10, atomRank: 3)
!362 = !DILocation(line: 112, column: 17, scope: !183, atomGroup: 10, atomRank: 2)
!363 = !DILocation(line: 112, column: 9, scope: !183)
!364 = !DILocation(line: 112, column: 15, scope: !183, atomGroup: 10, atomRank: 1)
!365 = !DILocation(line: 113, column: 21, scope: !183)
!366 = !DILocation(line: 113, column: 26, scope: !183, atomGroup: 11, atomRank: 2)
!367 = !DILocation(line: 113, column: 9, scope: !183)
!368 = !DILocation(line: 113, column: 14, scope: !183, atomGroup: 11, atomRank: 1)
!369 = !DILocation(line: 114, column: 14, scope: !370)
!370 = distinct !DILexicalBlock(scope: !183, file: !25, line: 114, column: 9)
!371 = !DILocation(line: 114, column: 22, scope: !370, atomGroup: 12, atomRank: 2)
!372 = !DILocation(line: 0, scope: !370)
!373 = !DILocation(line: 114, column: 27, scope: !370, atomGroup: 12, atomRank: 1)
!374 = !DILocation(line: 115, column: 30, scope: !375)
!375 = distinct !DILexicalBlock(scope: !370, file: !25, line: 114, column: 49)
!376 = !DILocation(line: 115, column: 44, scope: !375)
!377 = !DILocation(line: 115, column: 9, scope: !375)
!378 = !DILocation(line: 116, column: 13, scope: !375)
!379 = !DILocation(line: 116, column: 19, scope: !375)
!380 = !DILocation(line: 116, column: 19, scope: !375, atomGroup: 14, atomRank: 2)
!381 = !DILocation(line: 116, column: 19, scope: !375, atomGroup: 14, atomRank: 1)
!382 = !DILocation(line: 117, column: 5, scope: !375)
!383 = !DILocation(line: 118, column: 29, scope: !183)
!384 = !DILocation(line: 118, column: 24, scope: !183)
!385 = !DILocation(line: 118, column: 5, scope: !183)
!386 = !DILocation(line: 119, column: 9, scope: !183)
!387 = !DILocation(line: 119, column: 14, scope: !183, atomGroup: 15, atomRank: 1)
!388 = !DILocation(line: 120, column: 9, scope: !183)
!389 = !DILocation(line: 120, column: 14, scope: !183, atomGroup: 16, atomRank: 1)
!390 = !DILocation(line: 121, column: 9, scope: !183)
!391 = !DILocation(line: 121, column: 15, scope: !183)
!392 = !DILocation(line: 121, column: 15, scope: !183, atomGroup: 17, atomRank: 2)
!393 = !DILocation(line: 121, column: 15, scope: !183, atomGroup: 17, atomRank: 1)
!394 = !DILocation(line: 122, column: 14, scope: !395)
!395 = distinct !DILexicalBlock(scope: !183, file: !25, line: 122, column: 9)
!396 = !DILocation(line: 122, column: 20, scope: !395)
!397 = !DILocation(line: 122, column: 20, scope: !395, atomGroup: 18, atomRank: 2)
!398 = !DILocation(line: 122, column: 20, scope: !395, atomGroup: 18, atomRank: 1)
!399 = !DILocation(line: 123, column: 9, scope: !400)
!400 = distinct !DILexicalBlock(scope: !395, file: !25, line: 122, column: 28)
!401 = !DILocation(line: 124, column: 19, scope: !400)
!402 = !DILocation(line: 124, column: 19, scope: !400, atomGroup: 19, atomRank: 2)
!403 = !DILocation(line: 124, column: 19, scope: !400, atomGroup: 19, atomRank: 1)
!404 = !DILocation(line: 125, column: 5, scope: !400)
!405 = !DILocation(line: 126, column: 9, scope: !406)
!406 = distinct !DILexicalBlock(scope: !395, file: !25, line: 125, column: 12)
!407 = !DILocation(line: 127, column: 13, scope: !406)
!408 = !DILocation(line: 127, column: 20, scope: !406, atomGroup: 20, atomRank: 1)
!409 = !DILocation(line: 128, column: 9, scope: !406)
!410 = !DILocation(line: 128, column: 20, scope: !406, atomGroup: 21, atomRank: 1)
!411 = !DILocation(line: 129, column: 9, scope: !406)
!412 = !DILocation(line: 129, column: 20, scope: !406, atomGroup: 22, atomRank: 1)
!413 = !DILocation(line: 131, column: 1, scope: !183, atomGroup: 23, atomRank: 1)
!414 = !DISubprogram(name: "Vec3_Normalize", scope: !25, file: !25, line: 35, type: !415, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!415 = !DISubroutineType(types: !416)
!416 = !{null, !417, !417}
!417 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!418 = !DISubprogram(name: "EftQuad_SetSheet", scope: !25, file: !25, line: 61, type: !419, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!419 = !DISubroutineType(types: !420)
!420 = !{null, !421, !13, !13}
!421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !253, size: 64)
!422 = !DISubprogram(name: "EftQuad_SetTex", scope: !25, file: !25, line: 62, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!423 = !DISubroutineType(types: !424)
!424 = !{null, !421, !425, !13, !13}
!425 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 64)
!426 = !DISubprogram(name: "EftQuad_CalcKeyDeltas", scope: !25, file: !25, line: 59, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!427 = !DISubprogram(name: "EftQuad_SetLastKey", scope: !25, file: !25, line: 64, type: !428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!428 = !DISubroutineType(types: !429)
!429 = !{null, !421}
!430 = distinct !DISubprogram(name: "EftQuad_Update", scope: !25, file: !25, line: 134, type: !26, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !431, keyInstructions: true)
!431 = !{!432, !433, !434, !435, !436, !437}
!432 = !DILocalVariable(name: "task", arg: 1, scope: !430, file: !25, line: 134, type: !28)
!433 = !DILocalVariable(name: "em", scope: !430, file: !25, line: 135, type: !252)
!434 = !DILocalVariable(name: "def", scope: !430, file: !25, line: 136, type: !191)
!435 = !DILocalVariable(name: "t", scope: !430, file: !25, line: 137, type: !122)
!436 = !DILocalVariable(name: "i", scope: !430, file: !25, line: 138, type: !13)
!437 = !DILocalVariable(name: "r", scope: !438, file: !25, line: 146, type: !122)
!438 = distinct !DILexicalBlock(scope: !439, file: !25, line: 145, column: 60)
!439 = distinct !DILexicalBlock(scope: !440, file: !25, line: 145, column: 13)
!440 = distinct !DILexicalBlock(scope: !441, file: !25, line: 140, column: 57)
!441 = distinct !DILexicalBlock(scope: !430, file: !25, line: 140, column: 9)
!442 = !DILocation(line: 0, scope: !430)
!443 = !DILocation(line: 135, column: 42, scope: !430)
!444 = !DILocation(line: 135, column: 42, scope: !430, atomGroup: 1, atomRank: 2)
!445 = !DILocation(line: 136, column: 44, scope: !430, atomGroup: 2, atomRank: 2)
!446 = !DILocation(line: 140, column: 39, scope: !441)
!447 = !DILocation(line: 140, column: 35, scope: !441)
!448 = !DILocation(line: 140, column: 50, scope: !441)
!449 = !DILocation(line: 140, column: 46, scope: !441)
!450 = !DILocation(line: 140, column: 10, scope: !441)
!451 = !DILocation(line: 140, column: 10, scope: !441, atomGroup: 4, atomRank: 2)
!452 = !DILocation(line: 140, column: 9, scope: !441, atomGroup: 4, atomRank: 1)
!453 = !DILocation(line: 141, column: 26, scope: !454)
!454 = distinct !DILexicalBlock(scope: !440, file: !25, line: 141, column: 13)
!455 = !DILocation(line: 141, column: 20, scope: !454, atomGroup: 5, atomRank: 2)
!456 = !DILocation(line: 141, column: 20, scope: !454, atomGroup: 5, atomRank: 1)
!457 = !DILocation(line: 142, column: 23, scope: !458, atomGroup: 6, atomRank: 2)
!458 = distinct !DILexicalBlock(scope: !454, file: !25, line: 141, column: 33)
!459 = !DILocation(line: 142, column: 23, scope: !458, atomGroup: 6, atomRank: 1)
!460 = !DILocation(line: 143, column: 13, scope: !458, atomGroup: 7, atomRank: 1)
!461 = !DILocation(line: 145, column: 18, scope: !439)
!462 = !DILocation(line: 145, column: 34, scope: !439, atomGroup: 8, atomRank: 1)
!463 = !DILocation(line: 146, column: 25, scope: !438)
!464 = !DILocation(line: 0, scope: !438)
!465 = !DILocation(line: 149, column: 22, scope: !438, atomGroup: 12, atomRank: 2)
!466 = !DILocation(line: 149, column: 22, scope: !438, atomGroup: 12, atomRank: 1)
!467 = !DILocation(line: 150, column: 26, scope: !468, atomGroup: 13, atomRank: 2)
!468 = distinct !DILexicalBlock(scope: !438, file: !25, line: 150, column: 17)
!469 = !DILocation(line: 150, column: 26, scope: !468, atomGroup: 13, atomRank: 1)
!470 = !DILocation(line: 151, column: 27, scope: !471, atomGroup: 14, atomRank: 2)
!471 = distinct !DILexicalBlock(scope: !468, file: !25, line: 150, column: 36)
!472 = !DILocation(line: 151, column: 27, scope: !471, atomGroup: 14, atomRank: 1)
!473 = !DILocation(line: 152, column: 13, scope: !471)
!474 = !DILocation(line: 154, column: 17, scope: !475)
!475 = distinct !DILexicalBlock(scope: !440, file: !25, line: 154, column: 13)
!476 = !DILocation(line: 154, column: 23, scope: !475)
!477 = !DILocation(line: 154, column: 23, scope: !475, atomGroup: 15, atomRank: 2)
!478 = !DILocation(line: 154, column: 23, scope: !475, atomGroup: 15, atomRank: 1)
!479 = !DILocation(line: 155, column: 13, scope: !480)
!480 = distinct !DILexicalBlock(scope: !475, file: !25, line: 154, column: 33)
!481 = !DILocation(line: 157, column: 19, scope: !482)
!482 = distinct !DILexicalBlock(scope: !440, file: !25, line: 157, column: 13)
!483 = !DILocation(line: 156, column: 9, scope: !480)
!484 = !DILocation(line: 157, column: 25, scope: !482)
!485 = !DILocation(line: 157, column: 25, scope: !482, atomGroup: 16, atomRank: 2)
!486 = !DILocation(line: 157, column: 13, scope: !482, atomGroup: 16, atomRank: 1)
!487 = !DILocation(line: 158, column: 26, scope: !488)
!488 = distinct !DILexicalBlock(scope: !489, file: !25, line: 158, column: 17)
!489 = distinct !DILexicalBlock(scope: !482, file: !25, line: 157, column: 36)
!490 = !DILocation(line: 158, column: 17, scope: !488)
!491 = !DILocation(line: 158, column: 41, scope: !488)
!492 = !DILocation(line: 158, column: 32, scope: !488)
!493 = !DILocation(line: 158, column: 30, scope: !488)
!494 = !DILocation(line: 158, column: 50, scope: !488, atomGroup: 17, atomRank: 2)
!495 = !DILocation(line: 158, column: 50, scope: !488, atomGroup: 17, atomRank: 1)
!496 = !DILocation(line: 159, column: 42, scope: !497)
!497 = distinct !DILexicalBlock(scope: !498, file: !25, line: 159, column: 17)
!498 = distinct !DILexicalBlock(scope: !488, file: !25, line: 158, column: 56)
!499 = !DILocation(line: 159, column: 33, scope: !497)
!500 = !DILocation(line: 159, column: 31, scope: !497, atomGroup: 136, atomRank: 1)
!501 = !DILocation(line: 159, column: 17, scope: !498, atomGroup: 137, atomRank: 1)
!502 = !DILocation(line: 160, column: 35, scope: !503)
!503 = distinct !DILexicalBlock(scope: !497, file: !25, line: 159, column: 54)
!504 = !DILocation(line: 160, column: 47, scope: !503)
!505 = !DILocation(line: 160, column: 32, scope: !503)
!506 = !DILocation(line: 160, column: 32, scope: !503, atomGroup: 21, atomRank: 2)
!507 = !DILocation(line: 160, column: 32, scope: !503, atomGroup: 21, atomRank: 1)
!508 = !DILocation(line: 161, column: 35, scope: !503)
!509 = !DILocation(line: 161, column: 47, scope: !503)
!510 = !DILocation(line: 161, column: 32, scope: !503)
!511 = !DILocation(line: 161, column: 32, scope: !503, atomGroup: 22, atomRank: 2)
!512 = !DILocation(line: 161, column: 32, scope: !503, atomGroup: 22, atomRank: 1)
!513 = !DILocation(line: 162, column: 35, scope: !503)
!514 = !DILocation(line: 162, column: 47, scope: !503)
!515 = !DILocation(line: 162, column: 32, scope: !503)
!516 = !DILocation(line: 162, column: 32, scope: !503, atomGroup: 23, atomRank: 2)
!517 = !DILocation(line: 162, column: 32, scope: !503, atomGroup: 23, atomRank: 1)
!518 = !DILocation(line: 163, column: 34, scope: !503, atomGroup: 24, atomRank: 2)
!519 = !DILocation(line: 163, column: 32, scope: !503, atomGroup: 24, atomRank: 1)
!520 = !DILocation(line: 164, column: 52, scope: !503)
!521 = !DILocation(line: 164, column: 34, scope: !503, atomGroup: 25, atomRank: 2)
!522 = !DILocation(line: 164, column: 32, scope: !503, atomGroup: 25, atomRank: 1)
!523 = !DILocation(line: 165, column: 52, scope: !503)
!524 = !DILocation(line: 165, column: 34, scope: !503, atomGroup: 26, atomRank: 2)
!525 = !DILocation(line: 165, column: 32, scope: !503, atomGroup: 26, atomRank: 1)
!526 = !DILocation(line: 166, column: 21, scope: !503)
!527 = !DILocation(line: 159, column: 50, scope: !497, atomGroup: 27, atomRank: 2)
!528 = !DILocation(line: 159, column: 31, scope: !497, atomGroup: 19, atomRank: 1)
!529 = !DILocation(line: 159, column: 17, scope: !498, atomGroup: 20, atomRank: 1)
!530 = distinct !{!530, !531, !532}
!531 = !DILocation(line: 159, column: 17, scope: !498)
!532 = !DILocation(line: 167, column: 17, scope: !498)
!533 = !DILocation(line: 170, column: 25, scope: !440)
!534 = !DILocation(line: 170, column: 9, scope: !440)
!535 = !DILocation(line: 171, column: 26, scope: !536)
!536 = distinct !DILexicalBlock(scope: !440, file: !25, line: 171, column: 13)
!537 = !DILocation(line: 171, column: 20, scope: !536, atomGroup: 29, atomRank: 2)
!538 = !DILocation(line: 171, column: 20, scope: !536, atomGroup: 29, atomRank: 1)
!539 = !DILocation(line: 172, column: 22, scope: !540, atomGroup: 30, atomRank: 2)
!540 = distinct !DILexicalBlock(scope: !536, file: !25, line: 171, column: 32)
!541 = !DILocation(line: 172, column: 22, scope: !540, atomGroup: 30, atomRank: 1)
!542 = !DILocation(line: 173, column: 26, scope: !543, atomGroup: 31, atomRank: 2)
!543 = distinct !DILexicalBlock(scope: !540, file: !25, line: 173, column: 17)
!544 = !DILocation(line: 173, column: 26, scope: !543, atomGroup: 31, atomRank: 1)
!545 = !DILocation(line: 174, column: 26, scope: !546, atomGroup: 32, atomRank: 1)
!546 = distinct !DILexicalBlock(scope: !543, file: !25, line: 173, column: 37)
!547 = !DILocation(line: 175, column: 34, scope: !548)
!548 = distinct !DILexicalBlock(scope: !546, file: !25, line: 175, column: 21)
!549 = !DILocation(line: 175, column: 28, scope: !548, atomGroup: 33, atomRank: 2)
!550 = !DILocation(line: 0, scope: !548)
!551 = !DILocation(line: 182, column: 17, scope: !552)
!552 = distinct !DILexicalBlock(scope: !440, file: !25, line: 182, column: 13)
!553 = !DILocation(line: 182, column: 23, scope: !552)
!554 = !DILocation(line: 182, column: 23, scope: !552, atomGroup: 36, atomRank: 2)
!555 = !DILocation(line: 182, column: 23, scope: !552, atomGroup: 36, atomRank: 1)
!556 = !DILocation(line: 183, column: 17, scope: !557)
!557 = distinct !DILexicalBlock(scope: !552, file: !25, line: 182, column: 33)
!558 = !DILocation(line: 183, column: 22, scope: !557)
!559 = !DILocation(line: 183, column: 22, scope: !557, atomGroup: 37, atomRank: 2)
!560 = !DILocation(line: 183, column: 22, scope: !557, atomGroup: 37, atomRank: 1)
!561 = !DILocation(line: 184, column: 26, scope: !562, atomGroup: 38, atomRank: 2)
!562 = distinct !DILexicalBlock(scope: !557, file: !25, line: 184, column: 17)
!563 = !DILocation(line: 184, column: 26, scope: !562, atomGroup: 38, atomRank: 1)
!564 = !DILocation(line: 185, column: 27, scope: !565, atomGroup: 39, atomRank: 2)
!565 = distinct !DILexicalBlock(scope: !562, file: !25, line: 184, column: 36)
!566 = !DILocation(line: 185, column: 27, scope: !565, atomGroup: 39, atomRank: 1)
!567 = !DILocation(line: 186, column: 33, scope: !568)
!568 = distinct !DILexicalBlock(scope: !565, file: !25, line: 186, column: 21)
!569 = !DILocation(line: 186, column: 33, scope: !568, atomGroup: 40, atomRank: 2)
!570 = !DILocation(line: 186, column: 21, scope: !568, atomGroup: 40, atomRank: 1)
!571 = !DILocation(line: 187, column: 31, scope: !572, atomGroup: 41, atomRank: 2)
!572 = distinct !DILexicalBlock(scope: !568, file: !25, line: 186, column: 44)
!573 = !DILocation(line: 187, column: 31, scope: !572, atomGroup: 41, atomRank: 1)
!574 = !DILocation(line: 188, column: 17, scope: !572)
!575 = !DILocation(line: 191, column: 13, scope: !440)
!576 = !DILocation(line: 191, column: 17, scope: !440)
!577 = !DILocation(line: 191, column: 17, scope: !440, atomGroup: 42, atomRank: 2)
!578 = !DILocation(line: 191, column: 17, scope: !440, atomGroup: 42, atomRank: 1)
!579 = !DILocation(line: 192, column: 17, scope: !580)
!580 = distinct !DILexicalBlock(scope: !440, file: !25, line: 192, column: 13)
!581 = !DILocation(line: 192, column: 22, scope: !580, atomGroup: 43, atomRank: 2)
!582 = !DILocation(line: 192, column: 27, scope: !580, atomGroup: 43, atomRank: 1)
!583 = !DILocation(line: 193, column: 23, scope: !584, atomGroup: 45, atomRank: 2)
!584 = distinct !DILexicalBlock(scope: !580, file: !25, line: 192, column: 52)
!585 = !DILocation(line: 193, column: 23, scope: !584, atomGroup: 45, atomRank: 1)
!586 = !DILocation(line: 194, column: 9, scope: !584)
!587 = !DILocation(line: 195, column: 17, scope: !588)
!588 = distinct !DILexicalBlock(scope: !440, file: !25, line: 195, column: 13)
!589 = !DILocation(line: 195, column: 23, scope: !588)
!590 = !DILocation(line: 195, column: 23, scope: !588, atomGroup: 46, atomRank: 2)
!591 = !DILocation(line: 195, column: 23, scope: !588, atomGroup: 46, atomRank: 1)
!592 = !DILocation(line: 196, column: 13, scope: !593)
!593 = distinct !DILexicalBlock(scope: !588, file: !25, line: 195, column: 33)
!594 = !DILocation(line: 198, column: 17, scope: !595)
!595 = distinct !DILexicalBlock(scope: !440, file: !25, line: 198, column: 13)
!596 = !DILocation(line: 197, column: 9, scope: !593)
!597 = !DILocation(line: 198, column: 23, scope: !595)
!598 = !DILocation(line: 198, column: 23, scope: !595, atomGroup: 47, atomRank: 2)
!599 = !DILocation(line: 198, column: 23, scope: !595, atomGroup: 47, atomRank: 1)
!600 = !DILocation(line: 199, column: 13, scope: !601)
!601 = distinct !DILexicalBlock(scope: !595, file: !25, line: 198, column: 33)
!602 = !DILocation(line: 200, column: 21, scope: !603)
!603 = distinct !DILexicalBlock(scope: !601, file: !25, line: 200, column: 17)
!604 = !DILocation(line: 200, column: 32, scope: !603)
!605 = !DILocation(line: 200, column: 25, scope: !603, atomGroup: 48, atomRank: 2)
!606 = !DILocation(line: 200, column: 25, scope: !603, atomGroup: 48, atomRank: 1)
!607 = !DILocation(line: 201, column: 17, scope: !608)
!608 = distinct !DILexicalBlock(scope: !603, file: !25, line: 200, column: 41)
!609 = !DILocation(line: 202, column: 34, scope: !608)
!610 = !DILocation(line: 202, column: 34, scope: !608, atomGroup: 49, atomRank: 3)
!611 = !DILocation(line: 202, column: 29, scope: !608, atomGroup: 49, atomRank: 2)
!612 = !DILocation(line: 202, column: 21, scope: !608)
!613 = !DILocation(line: 202, column: 27, scope: !608, atomGroup: 49, atomRank: 1)
!614 = !DILocation(line: 203, column: 37, scope: !608)
!615 = !DILocation(line: 203, column: 37, scope: !608, atomGroup: 50, atomRank: 3)
!616 = !DILocation(line: 203, column: 32, scope: !608, atomGroup: 50, atomRank: 2)
!617 = !DILocation(line: 203, column: 21, scope: !608)
!618 = !DILocation(line: 203, column: 30, scope: !608, atomGroup: 50, atomRank: 1)
!619 = !DILocation(line: 204, column: 27, scope: !608)
!620 = !DILocation(line: 204, column: 27, scope: !608, atomGroup: 51, atomRank: 2)
!621 = !DILocation(line: 204, column: 27, scope: !608, atomGroup: 51, atomRank: 1)
!622 = !DILocation(line: 205, column: 13, scope: !608)
!623 = !DILocation(line: 208, column: 15, scope: !624)
!624 = distinct !DILexicalBlock(scope: !430, file: !25, line: 208, column: 9)
!625 = !DILocation(line: 208, column: 9, scope: !624, atomGroup: 52, atomRank: 1)
!626 = !DILocation(line: 210, column: 29, scope: !627)
!627 = distinct !DILexicalBlock(scope: !628, file: !25, line: 209, column: 36)
!628 = distinct !DILexicalBlock(scope: !629, file: !25, line: 209, column: 13)
!629 = distinct !DILexicalBlock(scope: !624, file: !25, line: 208, column: 32)
!630 = !DILocation(line: 210, column: 37, scope: !627)
!631 = !DILocation(line: 210, column: 33, scope: !627)
!632 = !DILocation(line: 210, column: 13, scope: !627)
!633 = !DILocation(line: 211, column: 9, scope: !627)
!634 = !DILocation(line: 213, column: 1, scope: !430, atomGroup: 54, atomRank: 1)
!635 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !25, file: !25, line: 49, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = !DISubroutineType(types: !637)
!637 = !{!13, !13, !13}
!638 = !DISubprogram(name: "EftQuad_Animate", scope: !25, file: !25, line: 60, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!639 = !DISubprogram(name: "EftMath_WrapAngle", scope: !25, file: !25, line: 43, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!640 = !DISubroutineType(types: !641)
!641 = !{!122, !122}
!642 = !DISubprogram(name: "EftQuad_Emit", scope: !25, file: !25, line: 57, type: !428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!643 = !DISubprogram(name: "EftQuad_StepAll", scope: !25, file: !25, line: 54, type: !428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!644 = !DISubprogram(name: "BtlTask_SetDead", scope: !25, file: !25, line: 48, type: !26, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!645 = !DISubprogram(name: "EftQuad_LoadTex", scope: !25, file: !25, line: 63, type: !646, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!646 = !DISubroutineType(types: !647)
!647 = !{null, !421, !425}
!648 = distinct !DISubprogram(name: "EftQuad_PostUpdate", scope: !25, file: !25, line: 216, type: !26, scopeLine: 216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !649, keyInstructions: true)
!649 = !{!650}
!650 = !DILocalVariable(name: "task", arg: 1, scope: !648, file: !25, line: 216, type: !28)
!651 = !DILocation(line: 0, scope: !648)
!652 = !DILocation(line: 217, column: 1, scope: !648, atomGroup: 1, atomRank: 1)
!653 = distinct !DISubprogram(name: "EftQuad_Draw", scope: !25, file: !25, line: 220, type: !26, scopeLine: 220, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !654, keyInstructions: true)
!654 = !{!655, !656, !657}
!655 = !DILocalVariable(name: "task", arg: 1, scope: !653, file: !25, line: 220, type: !28)
!656 = !DILocalVariable(name: "em", scope: !653, file: !25, line: 221, type: !252)
!657 = !DILocalVariable(name: "def", scope: !653, file: !25, line: 222, type: !191)
!658 = !DILocation(line: 0, scope: !653)
!659 = !DILocation(line: 221, column: 42, scope: !653)
!660 = !DILocation(line: 221, column: 42, scope: !653, atomGroup: 1, atomRank: 2)
!661 = !DILocation(line: 222, column: 44, scope: !653, atomGroup: 2, atomRank: 2)
!662 = !DILocation(line: 224, column: 13, scope: !663)
!663 = distinct !DILexicalBlock(scope: !653, file: !25, line: 224, column: 9)
!664 = !DILocation(line: 224, column: 17, scope: !663, atomGroup: 3, atomRank: 2)
!665 = !DILocation(line: 224, column: 17, scope: !663, atomGroup: 3, atomRank: 1)
!666 = !DILocation(line: 227, column: 37, scope: !667)
!667 = distinct !DILexicalBlock(scope: !653, file: !25, line: 227, column: 9)
!668 = !DILocation(line: 227, column: 33, scope: !667)
!669 = !DILocation(line: 227, column: 48, scope: !667)
!670 = !DILocation(line: 227, column: 44, scope: !667)
!671 = !DILocation(line: 227, column: 9, scope: !667)
!672 = !DILocation(line: 227, column: 9, scope: !667, atomGroup: 5, atomRank: 2)
!673 = !DILocation(line: 227, column: 9, scope: !667, atomGroup: 5, atomRank: 1)
!674 = !DILocation(line: 230, column: 14, scope: !675)
!675 = distinct !DILexicalBlock(scope: !653, file: !25, line: 230, column: 9)
!676 = !DILocation(line: 230, column: 20, scope: !675)
!677 = !DILocation(line: 230, column: 20, scope: !675, atomGroup: 7, atomRank: 2)
!678 = !DILocation(line: 230, column: 30, scope: !675, atomGroup: 7, atomRank: 1)
!679 = !DILocation(line: 230, column: 60, scope: !675)
!680 = !DILocation(line: 230, column: 56, scope: !675)
!681 = !DILocation(line: 230, column: 34, scope: !675)
!682 = !DILocation(line: 230, column: 34, scope: !675, atomGroup: 8, atomRank: 2)
!683 = !DILocation(line: 230, column: 30, scope: !675, atomGroup: 8, atomRank: 1)
!684 = !DILocation(line: 233, column: 5, scope: !653)
!685 = !DILocation(line: 234, column: 21, scope: !653)
!686 = !DILocation(line: 234, column: 34, scope: !653)
!687 = !DILocation(line: 234, column: 20, scope: !653)
!688 = !DILocation(line: 234, column: 5, scope: !653)
!689 = !DILocation(line: 235, column: 13, scope: !690)
!690 = distinct !DILexicalBlock(scope: !653, file: !25, line: 235, column: 9)
!691 = !DILocation(line: 235, column: 18, scope: !690)
!692 = !DILocation(line: 235, column: 24, scope: !690)
!693 = !DILocation(line: 235, column: 24, scope: !690, atomGroup: 10, atomRank: 2)
!694 = !DILocation(line: 0, scope: !690)
!695 = !DILocation(line: 235, column: 24, scope: !690, atomGroup: 10, atomRank: 1)
!696 = !DILocation(line: 236, column: 9, scope: !697)
!697 = distinct !DILexicalBlock(scope: !690, file: !25, line: 235, column: 32)
!698 = !DILocation(line: 237, column: 5, scope: !697)
!699 = !DILocation(line: 238, column: 9, scope: !700)
!700 = distinct !DILexicalBlock(scope: !690, file: !25, line: 237, column: 12)
!701 = !DILocation(line: 240, column: 5, scope: !653)
!702 = !DILocation(line: 241, column: 1, scope: !653)
!703 = !DILocation(line: 241, column: 1, scope: !653, atomGroup: 11, atomRank: 1)
!704 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !25, file: !25, line: 50, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!705 = !DISubprogram(name: "BtlScene_IsCharInView", scope: !25, file: !25, line: 51, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{!13, !13}
!708 = !DISubprogram(name: "Vu0Cur_Push", scope: !25, file: !25, line: 39, type: !709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!709 = !DISubroutineType(types: !710)
!710 = !{null}
!711 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !25, file: !25, line: 40, type: !712, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!712 = !DISubroutineType(types: !713)
!713 = !{null, !714}
!714 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !715, size: 64)
!715 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !5, line: 27, baseType: !716)
!716 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !5, line: 25, size: 512, elements: !717)
!717 = !{!718}
!718 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !716, file: !5, line: 26, baseType: !719, size: 512)
!719 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !720)
!720 = !{!281, !281}
!721 = !DISubprogram(name: "EftQuad_DrawAllFacing", scope: !25, file: !25, line: 55, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!722 = !DISubroutineType(types: !723)
!723 = !{null, !421, !13}
!724 = !DISubprogram(name: "EftQuad_DrawAllSprite", scope: !25, file: !25, line: 56, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!725 = !DISubprogram(name: "Vu0Cur_Pop", scope: !25, file: !25, line: 41, type: !709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!726 = distinct !DISubprogram(name: "EftQuad_Reset", scope: !25, file: !25, line: 244, type: !26, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !727, keyInstructions: true)
!727 = !{!728}
!728 = !DILocalVariable(name: "task", arg: 1, scope: !726, file: !25, line: 244, type: !28)
!729 = !DILocation(line: 0, scope: !726)
!730 = !DILocation(line: 245, column: 5, scope: !726)
!731 = !DILocation(line: 246, column: 1, scope: !726, atomGroup: 1, atomRank: 1)
!732 = distinct !DISubprogram(name: "EftQuad_Term", scope: !25, file: !25, line: 249, type: !26, scopeLine: 249, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !733, keyInstructions: true)
!733 = !{!734, !735, !736}
!734 = !DILocalVariable(name: "task", arg: 1, scope: !732, file: !25, line: 249, type: !28)
!735 = !DILocalVariable(name: "em", scope: !732, file: !25, line: 250, type: !252)
!736 = !DILocalVariable(name: "p", scope: !732, file: !25, line: 251, type: !324)
!737 = !DILocation(line: 0, scope: !732)
!738 = !DILocation(line: 250, column: 42, scope: !732)
!739 = !DILocation(line: 250, column: 42, scope: !732, atomGroup: 1, atomRank: 2)
!740 = !DILocation(line: 253, column: 18, scope: !732)
!741 = !DILocation(line: 253, scope: !732, atomGroup: 138, atomRank: 2)
!742 = !DILocation(line: 253, column: 26, scope: !743, atomGroup: 139, atomRank: 1)
!743 = distinct !DILexicalBlock(scope: !732, file: !25, line: 253, column: 5)
!744 = !DILocation(line: 253, column: 5, scope: !732, atomGroup: 140, atomRank: 1)
!745 = !DILocation(line: 254, column: 12, scope: !746)
!746 = distinct !DILexicalBlock(scope: !743, file: !25, line: 253, column: 45)
!747 = !DILocation(line: 254, column: 18, scope: !746, atomGroup: 5, atomRank: 1)
!748 = !DILocation(line: 255, column: 50, scope: !746)
!749 = !DILocation(line: 255, column: 9, scope: !746)
!750 = !DILocation(line: 253, column: 39, scope: !743)
!751 = !DILocation(line: 253, scope: !732, atomGroup: 2, atomRank: 2)
!752 = !DILocation(line: 253, column: 26, scope: !743, atomGroup: 3, atomRank: 1)
!753 = !DILocation(line: 253, column: 5, scope: !732, atomGroup: 4, atomRank: 1)
!754 = distinct !{!754, !755, !756}
!755 = !DILocation(line: 253, column: 5, scope: !732)
!756 = !DILocation(line: 256, column: 5, scope: !732)
!757 = !DILocation(line: 257, column: 9, scope: !732)
!758 = !DILocation(line: 257, column: 15, scope: !732, atomGroup: 8, atomRank: 1)
!759 = !DILocation(line: 258, column: 1, scope: !732, atomGroup: 9, atomRank: 1)
!760 = !DISubprogram(name: "EftQuad_ListRemove", scope: !25, file: !25, line: 58, type: !761, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!761 = !DISubroutineType(types: !762)
!762 = !{null, !763, !763, !764}
!763 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !324, size: 64)
!764 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!765 = distinct !DISubprogram(name: "EftQuad_InitQuad", scope: !25, file: !25, line: 262, type: !766, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !768, keyInstructions: true)
!766 = !DISubroutineType(types: !767)
!767 = !{!13, !764, !421}
!768 = !{!769, !770, !771, !772, !773, !774, !775, !776, !777, !778, !779, !781, !782, !783, !784, !785, !787, !788}
!769 = !DILocalVariable(name: "p", arg: 1, scope: !765, file: !25, line: 262, type: !764)
!770 = !DILocalVariable(name: "em", arg: 2, scope: !765, file: !25, line: 262, type: !421)
!771 = !DILocalVariable(name: "m", scope: !765, file: !25, line: 263, type: !715)
!772 = !DILocalVariable(name: "up", scope: !765, file: !25, line: 264, type: !4)
!773 = !DILocalVariable(name: "sz", scope: !765, file: !25, line: 265, type: !305)
!774 = !DILocalVariable(name: "end", scope: !765, file: !25, line: 266, type: !4)
!775 = !DILocalVariable(name: "def", scope: !765, file: !25, line: 267, type: !191)
!776 = !DILocalVariable(name: "x", scope: !765, file: !25, line: 268, type: !122)
!777 = !DILocalVariable(name: "y", scope: !765, file: !25, line: 269, type: !122)
!778 = !DILocalVariable(name: "a", scope: !765, file: !25, line: 270, type: !122)
!779 = !DILocalVariable(name: "__r2l5", scope: !780, file: !25, line: 274, type: !9)
!780 = distinct !DILexicalBlock(scope: !765, file: !25, line: 274, column: 6)
!781 = !DILocalVariable(name: "__r2l6", scope: !780, file: !25, line: 274, type: !122)
!782 = !DILocalVariable(name: "__r2l7", scope: !780, file: !25, line: 274, type: !122)
!783 = !DILocalVariable(name: "__r2l8", scope: !780, file: !25, line: 274, type: !122)
!784 = !DILocalVariable(name: "__r2l9", scope: !780, file: !25, line: 274, type: !417)
!785 = !DILocalVariable(name: "__r2l10", scope: !786, file: !25, line: 283, type: !122)
!786 = distinct !DILexicalBlock(scope: !765, file: !25, line: 283, column: 6)
!787 = !DILocalVariable(name: "__r2l11", scope: !786, file: !25, line: 283, type: !714)
!788 = !DILocalVariable(name: "__r2l12", scope: !786, file: !25, line: 283, type: !714)
!789 = distinct !DIAssignID()
!790 = !DILocation(line: 0, scope: !765)
!791 = distinct !DIAssignID()
!792 = distinct !DIAssignID()
!793 = !DILocation(line: 263, column: 5, scope: !765)
!794 = !DILocation(line: 264, column: 5, scope: !765)
!795 = !DILocation(line: 266, column: 5, scope: !765)
!796 = !DILocation(line: 267, column: 44, scope: !765, atomGroup: 1, atomRank: 2)
!797 = !DILocation(line: 272, column: 29, scope: !765)
!798 = !DILocation(line: 272, column: 25, scope: !765)
!799 = !DILocation(line: 272, column: 62, scope: !765)
!800 = !DILocation(line: 272, column: 60, scope: !765)
!801 = !DILocation(line: 272, column: 9, scope: !765, atomGroup: 2, atomRank: 2)
!802 = !DILocation(line: 273, column: 25, scope: !765)
!803 = !DILocation(line: 273, column: 62, scope: !765)
!804 = !DILocation(line: 273, column: 60, scope: !765)
!805 = !DILocation(line: 273, column: 9, scope: !765, atomGroup: 3, atomRank: 2)
!806 = !DILocation(line: 0, scope: !780)
!807 = !DILocation(line: 274, column: 84, scope: !780)
!808 = !DILocation(line: 274, column: 121, scope: !780)
!809 = !DILocation(line: 274, column: 119, scope: !780)
!810 = !DILocation(line: 274, column: 68, scope: !780, atomGroup: 5, atomRank: 2)
!811 = !DILocation(line: 274, column: 225, scope: !780)
!812 = !DILocation(line: 275, column: 19, scope: !765)
!813 = !DILocation(line: 275, column: 58, scope: !765)
!814 = !DILocation(line: 275, column: 5, scope: !765)
!815 = !DILocation(line: 276, column: 5, scope: !765)
!816 = !DILocation(line: 277, column: 5, scope: !765)
!817 = !DILocation(line: 278, column: 29, scope: !765)
!818 = !DILocation(line: 278, column: 48, scope: !765)
!819 = !DILocation(line: 278, column: 42, scope: !765)
!820 = !DILocation(line: 278, column: 9, scope: !765)
!821 = !DILocation(line: 278, column: 58, scope: !765, atomGroup: 9, atomRank: 2)
!822 = !DILocation(line: 279, column: 16, scope: !765, atomGroup: 10, atomRank: 2)
!823 = !DILocation(line: 279, column: 8, scope: !765)
!824 = !DILocation(line: 279, column: 14, scope: !765, atomGroup: 10, atomRank: 1)
!825 = !DILocation(line: 280, column: 12, scope: !765)
!826 = !DILocation(line: 280, column: 14, scope: !765, atomGroup: 11, atomRank: 1)
!827 = !DILocation(line: 281, column: 16, scope: !765, atomGroup: 12, atomRank: 2)
!828 = !DILocation(line: 281, column: 12, scope: !765)
!829 = !DILocation(line: 281, column: 14, scope: !765, atomGroup: 12, atomRank: 1)
!830 = !DILocation(line: 282, column: 12, scope: !765)
!831 = !DILocation(line: 282, column: 14, scope: !765, atomGroup: 13, atomRank: 1)
!832 = !DILocation(line: 283, column: 49, scope: !786)
!833 = !DILocation(line: 283, column: 88, scope: !786)
!834 = !DILocation(line: 283, column: 31, scope: !786, atomGroup: 14, atomRank: 2)
!835 = !DILocation(line: 0, scope: !786)
!836 = !DILocation(line: 283, column: 163, scope: !786)
!837 = !DILocation(line: 284, column: 5, scope: !765)
!838 = !DILocation(line: 285, column: 18, scope: !765)
!839 = !DILocation(line: 285, column: 5, scope: !765)
!840 = !DILocation(line: 286, column: 5, scope: !765)
!841 = !DILocation(line: 287, column: 38, scope: !765)
!842 = !DILocation(line: 287, column: 5, scope: !765)
!843 = !DILocation(line: 288, column: 40, scope: !765)
!844 = !DILocation(line: 288, column: 36, scope: !765)
!845 = !DILocation(line: 288, column: 77, scope: !765)
!846 = !DILocation(line: 288, column: 73, scope: !765)
!847 = !DILocation(line: 288, column: 71, scope: !765)
!848 = !DILocation(line: 288, column: 20, scope: !765)
!849 = !DILocation(line: 288, column: 93, scope: !765, atomGroup: 17, atomRank: 2)
!850 = !DILocation(line: 288, column: 8, scope: !765)
!851 = !DILocation(line: 288, column: 18, scope: !765, atomGroup: 17, atomRank: 1)
!852 = !DILocation(line: 289, column: 36, scope: !765)
!853 = !DILocation(line: 289, column: 73, scope: !765)
!854 = !DILocation(line: 289, column: 71, scope: !765)
!855 = !DILocation(line: 289, column: 20, scope: !765)
!856 = !DILocation(line: 289, column: 93, scope: !765, atomGroup: 18, atomRank: 2)
!857 = !DILocation(line: 289, column: 5, scope: !765)
!858 = !DILocation(line: 289, column: 18, scope: !765, atomGroup: 18, atomRank: 1)
!859 = !DILocation(line: 290, column: 36, scope: !765)
!860 = !DILocation(line: 290, column: 73, scope: !765)
!861 = !DILocation(line: 290, column: 71, scope: !765)
!862 = !DILocation(line: 290, column: 20, scope: !765)
!863 = !DILocation(line: 290, column: 93, scope: !765, atomGroup: 19, atomRank: 2)
!864 = !DILocation(line: 290, column: 5, scope: !765)
!865 = !DILocation(line: 290, column: 18, scope: !765, atomGroup: 19, atomRank: 1)
!866 = !DILocation(line: 291, column: 36, scope: !765)
!867 = !DILocation(line: 291, column: 32, scope: !765)
!868 = !DILocation(line: 291, column: 67, scope: !765)
!869 = !DILocation(line: 291, column: 63, scope: !765)
!870 = !DILocation(line: 291, column: 61, scope: !765)
!871 = !DILocation(line: 291, column: 16, scope: !765)
!872 = !DILocation(line: 291, column: 80, scope: !765, atomGroup: 20, atomRank: 2)
!873 = !DILocation(line: 291, column: 8, scope: !765)
!874 = !DILocation(line: 291, column: 14, scope: !765, atomGroup: 20, atomRank: 1)
!875 = !DILocation(line: 292, column: 32, scope: !765)
!876 = !DILocation(line: 292, column: 63, scope: !765)
!877 = !DILocation(line: 292, column: 61, scope: !765)
!878 = !DILocation(line: 292, column: 16, scope: !765)
!879 = !DILocation(line: 292, column: 80, scope: !765, atomGroup: 21, atomRank: 2)
!880 = !DILocation(line: 292, column: 12, scope: !765)
!881 = !DILocation(line: 292, column: 14, scope: !765, atomGroup: 21, atomRank: 1)
!882 = !DILocation(line: 293, column: 32, scope: !765)
!883 = !DILocation(line: 293, column: 63, scope: !765)
!884 = !DILocation(line: 293, column: 61, scope: !765)
!885 = !DILocation(line: 293, column: 16, scope: !765)
!886 = !DILocation(line: 293, column: 80, scope: !765, atomGroup: 22, atomRank: 2)
!887 = !DILocation(line: 293, column: 12, scope: !765)
!888 = !DILocation(line: 293, column: 14, scope: !765, atomGroup: 22, atomRank: 1)
!889 = !DILocation(line: 294, column: 12, scope: !765)
!890 = !DILocation(line: 294, column: 14, scope: !765, atomGroup: 23, atomRank: 1)
!891 = !DILocation(line: 295, column: 21, scope: !765)
!892 = !DILocation(line: 295, column: 17, scope: !765)
!893 = !DILocation(line: 295, column: 14, scope: !765)
!894 = !DILocation(line: 295, column: 14, scope: !765, atomGroup: 24, atomRank: 2)
!895 = !DILocation(line: 295, column: 14, scope: !765, atomGroup: 24, atomRank: 1)
!896 = !DILocation(line: 296, column: 17, scope: !765)
!897 = !DILocation(line: 296, column: 14, scope: !765)
!898 = !DILocation(line: 296, column: 14, scope: !765, atomGroup: 25, atomRank: 2)
!899 = !DILocation(line: 296, column: 14, scope: !765, atomGroup: 25, atomRank: 1)
!900 = !DILocation(line: 297, column: 17, scope: !765)
!901 = !DILocation(line: 297, column: 14, scope: !765, atomGroup: 26, atomRank: 2)
!902 = !DILocation(line: 297, column: 14, scope: !765, atomGroup: 26, atomRank: 1)
!903 = !DILocation(line: 298, column: 14, scope: !904)
!904 = distinct !DILexicalBlock(scope: !765, file: !25, line: 298, column: 9)
!905 = !DILocation(line: 298, column: 20, scope: !904)
!906 = !DILocation(line: 298, column: 20, scope: !904, atomGroup: 27, atomRank: 2)
!907 = !DILocation(line: 298, column: 20, scope: !904, atomGroup: 27, atomRank: 1)
!908 = !DILocation(line: 299, column: 15, scope: !909)
!909 = distinct !DILexicalBlock(scope: !910, file: !25, line: 299, column: 13)
!910 = distinct !DILexicalBlock(scope: !904, file: !25, line: 298, column: 29)
!911 = !DILocation(line: 299, column: 27, scope: !909)
!912 = !DILocation(line: 299, column: 27, scope: !909, atomGroup: 28, atomRank: 2)
!913 = !DILocation(line: 299, column: 13, scope: !909, atomGroup: 28, atomRank: 1)
!914 = !DILocation(line: 300, column: 32, scope: !915)
!915 = distinct !DILexicalBlock(scope: !909, file: !25, line: 299, column: 33)
!916 = !DILocation(line: 300, column: 24, scope: !915, atomGroup: 29, atomRank: 2)
!917 = !DILocation(line: 300, column: 22, scope: !915, atomGroup: 29, atomRank: 1)
!918 = !DILocation(line: 301, column: 9, scope: !915)
!919 = !DILocation(line: 303, column: 14, scope: !920)
!920 = distinct !DILexicalBlock(scope: !765, file: !25, line: 303, column: 9)
!921 = !DILocation(line: 303, column: 20, scope: !920)
!922 = !DILocation(line: 303, column: 20, scope: !920, atomGroup: 30, atomRank: 2)
!923 = !DILocation(line: 303, column: 20, scope: !920, atomGroup: 30, atomRank: 1)
!924 = !DILocation(line: 304, column: 15, scope: !925)
!925 = distinct !DILexicalBlock(scope: !926, file: !25, line: 304, column: 13)
!926 = distinct !DILexicalBlock(scope: !920, file: !25, line: 303, column: 29)
!927 = !DILocation(line: 304, column: 27, scope: !925)
!928 = !DILocation(line: 304, column: 27, scope: !925, atomGroup: 31, atomRank: 2)
!929 = !DILocation(line: 304, column: 13, scope: !925, atomGroup: 31, atomRank: 1)
!930 = !DILocation(line: 305, column: 32, scope: !931)
!931 = distinct !DILexicalBlock(scope: !925, file: !25, line: 304, column: 33)
!932 = !DILocation(line: 305, column: 24, scope: !931, atomGroup: 32, atomRank: 2)
!933 = !DILocation(line: 305, column: 22, scope: !931, atomGroup: 32, atomRank: 1)
!934 = !DILocation(line: 306, column: 9, scope: !931)
!935 = !DILocation(line: 308, column: 14, scope: !936)
!936 = distinct !DILexicalBlock(scope: !765, file: !25, line: 308, column: 9)
!937 = !DILocation(line: 308, column: 20, scope: !936)
!938 = !DILocation(line: 308, column: 20, scope: !936, atomGroup: 33, atomRank: 2)
!939 = !DILocation(line: 308, column: 20, scope: !936, atomGroup: 33, atomRank: 1)
!940 = !DILocation(line: 309, column: 15, scope: !941)
!941 = distinct !DILexicalBlock(scope: !942, file: !25, line: 309, column: 13)
!942 = distinct !DILexicalBlock(scope: !936, file: !25, line: 308, column: 29)
!943 = !DILocation(line: 309, column: 27, scope: !941)
!944 = !DILocation(line: 309, column: 27, scope: !941, atomGroup: 34, atomRank: 2)
!945 = !DILocation(line: 309, column: 13, scope: !941, atomGroup: 34, atomRank: 1)
!946 = !DILocation(line: 310, column: 32, scope: !947)
!947 = distinct !DILexicalBlock(scope: !941, file: !25, line: 309, column: 33)
!948 = !DILocation(line: 310, column: 24, scope: !947, atomGroup: 35, atomRank: 2)
!949 = !DILocation(line: 310, column: 22, scope: !947, atomGroup: 35, atomRank: 1)
!950 = !DILocation(line: 311, column: 9, scope: !947)
!951 = !DILocation(line: 313, column: 14, scope: !952)
!952 = distinct !DILexicalBlock(scope: !765, file: !25, line: 313, column: 9)
!953 = !DILocation(line: 313, column: 20, scope: !952)
!954 = !DILocation(line: 313, column: 20, scope: !952, atomGroup: 36, atomRank: 2)
!955 = !DILocation(line: 313, column: 20, scope: !952, atomGroup: 36, atomRank: 1)
!956 = !DILocation(line: 314, column: 15, scope: !957)
!957 = distinct !DILexicalBlock(scope: !958, file: !25, line: 314, column: 13)
!958 = distinct !DILexicalBlock(scope: !952, file: !25, line: 313, column: 25)
!959 = !DILocation(line: 314, column: 27, scope: !957)
!960 = !DILocation(line: 314, column: 27, scope: !957, atomGroup: 37, atomRank: 2)
!961 = !DILocation(line: 314, column: 13, scope: !957, atomGroup: 37, atomRank: 1)
!962 = !DILocation(line: 315, column: 29, scope: !963)
!963 = distinct !DILexicalBlock(scope: !957, file: !25, line: 314, column: 33)
!964 = !DILocation(line: 315, column: 28, scope: !963, atomGroup: 38, atomRank: 2)
!965 = !DILocation(line: 315, column: 26, scope: !963, atomGroup: 38, atomRank: 1)
!966 = !DILocation(line: 316, column: 9, scope: !963)
!967 = !DILocation(line: 318, column: 14, scope: !968)
!968 = distinct !DILexicalBlock(scope: !765, file: !25, line: 318, column: 9)
!969 = !DILocation(line: 318, column: 20, scope: !968)
!970 = !DILocation(line: 318, column: 20, scope: !968, atomGroup: 39, atomRank: 2)
!971 = !DILocation(line: 318, column: 20, scope: !968, atomGroup: 39, atomRank: 1)
!972 = !DILocation(line: 319, column: 25, scope: !973)
!973 = distinct !DILexicalBlock(scope: !968, file: !25, line: 318, column: 25)
!974 = !DILocation(line: 319, column: 24, scope: !973, atomGroup: 40, atomRank: 2)
!975 = !DILocation(line: 319, column: 22, scope: !973, atomGroup: 40, atomRank: 1)
!976 = !DILocation(line: 320, column: 5, scope: !973)
!977 = !DILocation(line: 321, column: 35, scope: !765)
!978 = !DILocation(line: 321, column: 62, scope: !765)
!979 = !DILocation(line: 321, column: 56, scope: !765)
!980 = !DILocation(line: 321, column: 15, scope: !765)
!981 = !DILocation(line: 321, column: 73, scope: !765, atomGroup: 41, atomRank: 2)
!982 = !DILocation(line: 321, column: 8, scope: !765)
!983 = !DILocation(line: 321, column: 13, scope: !765, atomGroup: 41, atomRank: 1)
!984 = !DILocation(line: 322, column: 8, scope: !765)
!985 = !DILocation(line: 322, column: 12, scope: !765, atomGroup: 42, atomRank: 1)
!986 = !DILocation(line: 323, column: 17, scope: !987, atomGroup: 43, atomRank: 2)
!987 = distinct !DILexicalBlock(scope: !765, file: !25, line: 323, column: 9)
!988 = !DILocation(line: 323, column: 17, scope: !987, atomGroup: 43, atomRank: 1)
!989 = !DILocation(line: 326, column: 8, scope: !765)
!990 = !DILocation(line: 326, column: 13, scope: !765, atomGroup: 45, atomRank: 1)
!991 = !DILocation(line: 327, column: 8, scope: !765)
!992 = !DILocation(line: 327, column: 13, scope: !765, atomGroup: 46, atomRank: 1)
!993 = !DILocation(line: 328, column: 13, scope: !994)
!994 = distinct !DILexicalBlock(scope: !765, file: !25, line: 328, column: 9)
!995 = !DILocation(line: 328, column: 28, scope: !994)
!996 = !DILocation(line: 328, column: 21, scope: !994, atomGroup: 47, atomRank: 2)
!997 = !DILocation(line: 328, column: 21, scope: !994, atomGroup: 47, atomRank: 1)
!998 = !DILocation(line: 0, scope: !994)
!999 = !DILocation(line: 333, column: 15, scope: !1000)
!1000 = distinct !DILexicalBlock(scope: !765, file: !25, line: 333, column: 9)
!1001 = !DILocation(line: 333, column: 21, scope: !1000)
!1002 = !DILocation(line: 333, column: 21, scope: !1000, atomGroup: 50, atomRank: 2)
!1003 = !DILocation(line: 333, column: 26, scope: !1000, atomGroup: 50, atomRank: 1)
!1004 = !DILocation(line: 333, column: 29, scope: !1000)
!1005 = !DILocation(line: 333, column: 42, scope: !1000, atomGroup: 51, atomRank: 2)
!1006 = !DILocation(line: 333, column: 26, scope: !1000, atomGroup: 51, atomRank: 1)
!1007 = !DILocation(line: 0, scope: !1000)
!1008 = !DILocation(line: 352, column: 47, scope: !765)
!1009 = !DILocation(line: 352, column: 43, scope: !765)
!1010 = !DILocation(line: 352, column: 57, scope: !765)
!1011 = !DILocation(line: 352, column: 19, scope: !765, atomGroup: 68, atomRank: 2)
!1012 = !DILocation(line: 352, column: 8, scope: !765)
!1013 = !DILocation(line: 352, column: 17, scope: !765, atomGroup: 68, atomRank: 1)
!1014 = !DILocation(line: 353, column: 14, scope: !1015)
!1015 = distinct !DILexicalBlock(scope: !765, file: !25, line: 353, column: 9)
!1016 = !DILocation(line: 353, column: 20, scope: !1015)
!1017 = !DILocation(line: 353, column: 20, scope: !1015, atomGroup: 69, atomRank: 2)
!1018 = !DILocation(line: 353, column: 20, scope: !1015, atomGroup: 69, atomRank: 1)
!1019 = !DILocation(line: 354, column: 25, scope: !1020)
!1020 = distinct !DILexicalBlock(scope: !1015, file: !25, line: 353, column: 25)
!1021 = !DILocation(line: 354, column: 32, scope: !1020, atomGroup: 70, atomRank: 2)
!1022 = !DILocation(line: 354, column: 12, scope: !1020)
!1023 = !DILocation(line: 354, column: 19, scope: !1020, atomGroup: 70, atomRank: 1)
!1024 = !DILocation(line: 355, column: 12, scope: !1020)
!1025 = !DILocation(line: 355, column: 19, scope: !1020, atomGroup: 71, atomRank: 1)
!1026 = !DILocation(line: 356, column: 26, scope: !1027)
!1027 = distinct !DILexicalBlock(scope: !1020, file: !25, line: 356, column: 13)
!1028 = !DILocation(line: 356, column: 20, scope: !1027, atomGroup: 72, atomRank: 2)
!1029 = !DILocation(line: 356, column: 20, scope: !1027, atomGroup: 72, atomRank: 1)
!1030 = !DILocation(line: 357, column: 28, scope: !1031)
!1031 = distinct !DILexicalBlock(scope: !1027, file: !25, line: 356, column: 34)
!1032 = !DILocation(line: 357, column: 41, scope: !1031)
!1033 = !DILocation(line: 357, column: 35, scope: !1031, atomGroup: 73, atomRank: 2)
!1034 = !DILocation(line: 357, column: 16, scope: !1031)
!1035 = !DILocation(line: 357, column: 22, scope: !1031, atomGroup: 73, atomRank: 1)
!1036 = !DILocation(line: 358, column: 29, scope: !1031, atomGroup: 74, atomRank: 2)
!1037 = !DILocation(line: 358, column: 16, scope: !1031)
!1038 = !DILocation(line: 358, column: 23, scope: !1031, atomGroup: 74, atomRank: 1)
!1039 = !DILocation(line: 359, column: 16, scope: !1031)
!1040 = !DILocation(line: 359, column: 22, scope: !1031)
!1041 = !DILocation(line: 359, column: 22, scope: !1031, atomGroup: 75, atomRank: 2)
!1042 = !DILocation(line: 359, column: 22, scope: !1031, atomGroup: 75, atomRank: 1)
!1043 = !DILocation(line: 360, column: 9, scope: !1031)
!1044 = !DILocation(line: 362, column: 14, scope: !1045)
!1045 = distinct !DILexicalBlock(scope: !765, file: !25, line: 362, column: 9)
!1046 = !DILocation(line: 362, column: 20, scope: !1045)
!1047 = !DILocation(line: 362, column: 20, scope: !1045, atomGroup: 76, atomRank: 2)
!1048 = !DILocation(line: 362, column: 20, scope: !1045, atomGroup: 76, atomRank: 1)
!1049 = !DILocation(line: 363, column: 30, scope: !1050)
!1050 = distinct !DILexicalBlock(scope: !1045, file: !25, line: 362, column: 28)
!1051 = !DILocation(line: 363, column: 42, scope: !1050, atomGroup: 77, atomRank: 2)
!1052 = !DILocation(line: 363, column: 12, scope: !1050)
!1053 = !DILocation(line: 363, column: 24, scope: !1050, atomGroup: 77, atomRank: 1)
!1054 = !DILocation(line: 364, column: 12, scope: !1050)
!1055 = !DILocation(line: 364, column: 23, scope: !1050, atomGroup: 78, atomRank: 1)
!1056 = !DILocation(line: 365, column: 27, scope: !1057, atomGroup: 79, atomRank: 2)
!1057 = distinct !DILexicalBlock(scope: !1050, file: !25, line: 365, column: 13)
!1058 = !DILocation(line: 365, column: 27, scope: !1057, atomGroup: 79, atomRank: 1)
!1059 = !DILocation(line: 366, column: 37, scope: !1060)
!1060 = distinct !DILexicalBlock(scope: !1057, file: !25, line: 365, column: 45)
!1061 = !DILocation(line: 366, column: 33, scope: !1060)
!1062 = !DILocation(line: 366, column: 55, scope: !1060)
!1063 = !DILocation(line: 366, column: 51, scope: !1060)
!1064 = !DILocation(line: 366, column: 49, scope: !1060, atomGroup: 80, atomRank: 2)
!1065 = !DILocation(line: 366, column: 16, scope: !1060)
!1066 = !DILocation(line: 366, column: 31, scope: !1060, atomGroup: 80, atomRank: 1)
!1067 = !DILocation(line: 367, column: 33, scope: !1060)
!1068 = !DILocation(line: 367, column: 51, scope: !1060)
!1069 = !DILocation(line: 367, column: 49, scope: !1060, atomGroup: 81, atomRank: 2)
!1070 = !DILocation(line: 367, column: 13, scope: !1060)
!1071 = !DILocation(line: 367, column: 31, scope: !1060, atomGroup: 81, atomRank: 1)
!1072 = !DILocation(line: 368, column: 33, scope: !1060)
!1073 = !DILocation(line: 368, column: 51, scope: !1060)
!1074 = !DILocation(line: 368, column: 49, scope: !1060, atomGroup: 82, atomRank: 2)
!1075 = !DILocation(line: 368, column: 13, scope: !1060)
!1076 = !DILocation(line: 368, column: 31, scope: !1060, atomGroup: 82, atomRank: 1)
!1077 = !DILocation(line: 369, column: 29, scope: !1060, atomGroup: 83, atomRank: 2)
!1078 = !DILocation(line: 369, column: 16, scope: !1060)
!1079 = !DILocation(line: 369, column: 27, scope: !1060, atomGroup: 83, atomRank: 1)
!1080 = !DILocation(line: 370, column: 29, scope: !1060, atomGroup: 84, atomRank: 2)
!1081 = !DILocation(line: 370, column: 13, scope: !1060)
!1082 = !DILocation(line: 370, column: 27, scope: !1060, atomGroup: 84, atomRank: 1)
!1083 = !DILocation(line: 371, column: 29, scope: !1060, atomGroup: 85, atomRank: 2)
!1084 = !DILocation(line: 371, column: 13, scope: !1060)
!1085 = !DILocation(line: 371, column: 27, scope: !1060, atomGroup: 85, atomRank: 1)
!1086 = !DILocation(line: 372, column: 35, scope: !1087, atomGroup: 86, atomRank: 2)
!1087 = distinct !DILexicalBlock(scope: !1060, file: !25, line: 372, column: 17)
!1088 = !DILocation(line: 372, column: 35, scope: !1087, atomGroup: 86, atomRank: 1)
!1089 = !DILocation(line: 373, column: 20, scope: !1090)
!1090 = distinct !DILexicalBlock(scope: !1087, file: !25, line: 372, column: 46)
!1091 = !DILocation(line: 373, column: 26, scope: !1090)
!1092 = !DILocation(line: 373, column: 26, scope: !1090, atomGroup: 87, atomRank: 2)
!1093 = !DILocation(line: 373, column: 26, scope: !1090, atomGroup: 87, atomRank: 1)
!1094 = !DILocation(line: 374, column: 13, scope: !1090)
!1095 = !DILocation(line: 375, column: 35, scope: !1096, atomGroup: 88, atomRank: 2)
!1096 = distinct !DILexicalBlock(scope: !1060, file: !25, line: 375, column: 17)
!1097 = !DILocation(line: 375, column: 35, scope: !1096, atomGroup: 88, atomRank: 1)
!1098 = !DILocation(line: 376, column: 20, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !1096, file: !25, line: 375, column: 46)
!1100 = !DILocation(line: 376, column: 26, scope: !1099)
!1101 = !DILocation(line: 376, column: 26, scope: !1099, atomGroup: 89, atomRank: 2)
!1102 = !DILocation(line: 376, column: 26, scope: !1099, atomGroup: 89, atomRank: 1)
!1103 = !DILocation(line: 377, column: 13, scope: !1099)
!1104 = !DILocation(line: 378, column: 35, scope: !1105, atomGroup: 90, atomRank: 2)
!1105 = distinct !DILexicalBlock(scope: !1060, file: !25, line: 378, column: 17)
!1106 = !DILocation(line: 378, column: 35, scope: !1105, atomGroup: 90, atomRank: 1)
!1107 = !DILocation(line: 379, column: 20, scope: !1108)
!1108 = distinct !DILexicalBlock(scope: !1105, file: !25, line: 378, column: 46)
!1109 = !DILocation(line: 379, column: 26, scope: !1108)
!1110 = !DILocation(line: 379, column: 26, scope: !1108, atomGroup: 91, atomRank: 2)
!1111 = !DILocation(line: 379, column: 26, scope: !1108, atomGroup: 91, atomRank: 1)
!1112 = !DILocation(line: 380, column: 13, scope: !1108)
!1113 = !DILocation(line: 383, column: 12, scope: !1114)
!1114 = distinct !DILexicalBlock(scope: !1045, file: !25, line: 382, column: 12)
!1115 = !DILocation(line: 383, column: 23, scope: !1114, atomGroup: 92, atomRank: 1)
!1116 = !DILocation(line: 384, column: 9, scope: !1114)
!1117 = !DILocation(line: 384, column: 23, scope: !1114, atomGroup: 93, atomRank: 1)
!1118 = !DILocation(line: 385, column: 9, scope: !1114)
!1119 = !DILocation(line: 385, column: 23, scope: !1114, atomGroup: 94, atomRank: 1)
!1120 = !DILocation(line: 387, column: 33, scope: !765)
!1121 = !DILocation(line: 387, column: 29, scope: !765)
!1122 = !DILocation(line: 387, column: 62, scope: !765)
!1123 = !DILocation(line: 387, column: 58, scope: !765)
!1124 = !DILocation(line: 387, column: 56, scope: !765)
!1125 = !DILocation(line: 387, column: 13, scope: !765, atomGroup: 95, atomRank: 2)
!1126 = !DILocation(line: 388, column: 29, scope: !765)
!1127 = !DILocation(line: 388, column: 58, scope: !765)
!1128 = !DILocation(line: 388, column: 56, scope: !765)
!1129 = !DILocation(line: 388, column: 13, scope: !765, atomGroup: 96, atomRank: 2)
!1130 = !DILocation(line: 389, column: 29, scope: !765)
!1131 = !DILocation(line: 389, column: 58, scope: !765)
!1132 = !DILocation(line: 389, column: 56, scope: !765)
!1133 = !DILocation(line: 389, column: 13, scope: !765, atomGroup: 97, atomRank: 2)
!1134 = !DILocation(line: 390, column: 8, scope: !765)
!1135 = !DILocation(line: 390, column: 13, scope: !765, atomGroup: 98, atomRank: 1)
!1136 = !DILocation(line: 391, column: 27, scope: !765)
!1137 = !DILocation(line: 391, column: 42, scope: !765)
!1138 = !DILocation(line: 391, column: 54, scope: !765)
!1139 = !DILocation(line: 391, column: 47, scope: !765)
!1140 = !DILocation(line: 391, column: 36, scope: !765, atomGroup: 99, atomRank: 2)
!1141 = !DILocation(line: 391, column: 8, scope: !765)
!1142 = !DILocation(line: 391, column: 18, scope: !765, atomGroup: 99, atomRank: 1)
!1143 = !DILocation(line: 392, column: 27, scope: !765)
!1144 = !DILocation(line: 392, column: 71, scope: !765)
!1145 = !DILocation(line: 392, column: 64, scope: !765)
!1146 = !DILocation(line: 392, column: 47, scope: !765)
!1147 = !DILocation(line: 392, column: 36, scope: !765, atomGroup: 100, atomRank: 2)
!1148 = !DILocation(line: 392, column: 8, scope: !765)
!1149 = !DILocation(line: 392, column: 18, scope: !765, atomGroup: 100, atomRank: 1)
!1150 = !DILocation(line: 393, column: 50, scope: !765)
!1151 = !DILocation(line: 393, column: 77, scope: !765)
!1152 = !DILocation(line: 393, column: 70, scope: !765)
!1153 = !DILocation(line: 393, column: 29, scope: !765, atomGroup: 101, atomRank: 2)
!1154 = !DILocation(line: 393, column: 20, scope: !765)
!1155 = !DILocation(line: 393, column: 27, scope: !765, atomGroup: 102, atomRank: 1)
!1156 = !DILocation(line: 393, column: 8, scope: !765)
!1157 = !DILocation(line: 393, column: 15, scope: !765, atomGroup: 101, atomRank: 1)
!1158 = !DILocation(line: 394, column: 33, scope: !765)
!1159 = !DILocation(line: 394, column: 29, scope: !765)
!1160 = !DILocation(line: 394, column: 62, scope: !765)
!1161 = !DILocation(line: 394, column: 58, scope: !765)
!1162 = !DILocation(line: 394, column: 56, scope: !765)
!1163 = !DILocation(line: 394, column: 13, scope: !765, atomGroup: 103, atomRank: 2)
!1164 = !DILocation(line: 395, column: 29, scope: !765)
!1165 = !DILocation(line: 395, column: 58, scope: !765)
!1166 = !DILocation(line: 395, column: 56, scope: !765)
!1167 = !DILocation(line: 395, column: 13, scope: !765, atomGroup: 104, atomRank: 2)
!1168 = !DILocation(line: 396, column: 29, scope: !765)
!1169 = !DILocation(line: 396, column: 58, scope: !765)
!1170 = !DILocation(line: 396, column: 56, scope: !765)
!1171 = !DILocation(line: 396, column: 13, scope: !765, atomGroup: 105, atomRank: 2)
!1172 = !DILocation(line: 397, column: 8, scope: !765)
!1173 = !DILocation(line: 397, column: 15, scope: !765, atomGroup: 106, atomRank: 1)
!1174 = !DILocation(line: 398, column: 24, scope: !765)
!1175 = !DILocation(line: 398, column: 39, scope: !765)
!1176 = !DILocation(line: 398, column: 51, scope: !765)
!1177 = !DILocation(line: 398, column: 44, scope: !765)
!1178 = !DILocation(line: 398, column: 33, scope: !765, atomGroup: 107, atomRank: 2)
!1179 = !DILocation(line: 398, column: 8, scope: !765)
!1180 = !DILocation(line: 398, column: 15, scope: !765, atomGroup: 107, atomRank: 1)
!1181 = !DILocation(line: 399, column: 24, scope: !765)
!1182 = !DILocation(line: 399, column: 68, scope: !765)
!1183 = !DILocation(line: 399, column: 61, scope: !765)
!1184 = !DILocation(line: 399, column: 44, scope: !765)
!1185 = !DILocation(line: 399, column: 33, scope: !765, atomGroup: 108, atomRank: 2)
!1186 = !DILocation(line: 399, column: 8, scope: !765)
!1187 = !DILocation(line: 399, column: 15, scope: !765, atomGroup: 108, atomRank: 1)
!1188 = !DILocation(line: 400, column: 38, scope: !765)
!1189 = !DILocation(line: 400, column: 65, scope: !765)
!1190 = !DILocation(line: 400, column: 58, scope: !765)
!1191 = !DILocation(line: 400, column: 17, scope: !765, atomGroup: 109, atomRank: 2)
!1192 = !DILocation(line: 400, column: 8, scope: !765)
!1193 = !DILocation(line: 400, column: 15, scope: !765, atomGroup: 109, atomRank: 1)
!1194 = !DILocation(line: 401, column: 5, scope: !765)
!1195 = !DILocation(line: 402, column: 18, scope: !765)
!1196 = !DILocation(line: 402, column: 18, scope: !765, atomGroup: 110, atomRank: 3)
!1197 = !DILocation(line: 402, column: 5, scope: !765, atomGroup: 110, atomRank: 1)
!1198 = !DILocation(line: 404, column: 13, scope: !1199)
!1199 = distinct !DILexicalBlock(scope: !1200, file: !25, line: 404, column: 13)
!1200 = distinct !DILexicalBlock(scope: !765, file: !25, line: 402, column: 26)
!1201 = !DILocation(line: 404, column: 25, scope: !1199)
!1202 = !DILocation(line: 404, column: 25, scope: !1199, atomGroup: 111, atomRank: 2)
!1203 = !DILocation(line: 404, column: 25, scope: !1199, atomGroup: 111, atomRank: 1)
!1204 = !DILocation(line: 408, column: 12, scope: !1200)
!1205 = !DILocation(line: 408, column: 18, scope: !1200)
!1206 = !DILocation(line: 408, column: 18, scope: !1200, atomGroup: 113, atomRank: 2)
!1207 = !DILocation(line: 408, column: 18, scope: !1200, atomGroup: 113, atomRank: 1)
!1208 = !DILocation(line: 409, column: 9, scope: !1200, atomGroup: 114, atomRank: 1)
!1209 = !DILocation(line: 411, column: 21, scope: !765)
!1210 = !DILocation(line: 411, column: 21, scope: !765, atomGroup: 115, atomRank: 2)
!1211 = !DILocation(line: 411, column: 8, scope: !765)
!1212 = !DILocation(line: 411, column: 15, scope: !765, atomGroup: 115, atomRank: 1)
!1213 = !DILocation(line: 412, column: 21, scope: !765)
!1214 = !DILocation(line: 412, column: 21, scope: !765, atomGroup: 116, atomRank: 2)
!1215 = !DILocation(line: 412, column: 8, scope: !765)
!1216 = !DILocation(line: 412, column: 15, scope: !765, atomGroup: 116, atomRank: 1)
!1217 = !DILocation(line: 413, column: 8, scope: !765)
!1218 = !DILocation(line: 413, column: 15, scope: !765, atomGroup: 117, atomRank: 1)
!1219 = !DILocation(line: 414, column: 20, scope: !765)
!1220 = !DILocation(line: 414, column: 38, scope: !765)
!1221 = !DILocation(line: 414, column: 25, scope: !765, atomGroup: 118, atomRank: 2)
!1222 = !DILocation(line: 414, column: 8, scope: !765)
!1223 = !DILocation(line: 414, column: 15, scope: !765, atomGroup: 118, atomRank: 1)
!1224 = !DILocation(line: 415, column: 19, scope: !1225, atomGroup: 119, atomRank: 2)
!1225 = distinct !DILexicalBlock(scope: !765, file: !25, line: 415, column: 9)
!1226 = !DILocation(line: 415, column: 30, scope: !1225, atomGroup: 119, atomRank: 1)
!1227 = !DILocation(line: 416, column: 12, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1225, file: !25, line: 415, column: 56)
!1229 = !DILocation(line: 416, column: 18, scope: !1228)
!1230 = !DILocation(line: 416, column: 18, scope: !1228, atomGroup: 121, atomRank: 2)
!1231 = !DILocation(line: 416, column: 18, scope: !1228, atomGroup: 121, atomRank: 1)
!1232 = !DILocation(line: 417, column: 5, scope: !1228)
!1233 = !DILocation(line: 418, column: 39, scope: !765)
!1234 = !DILocation(line: 418, column: 35, scope: !765)
!1235 = !DILocation(line: 418, column: 74, scope: !765)
!1236 = !DILocation(line: 418, column: 70, scope: !765)
!1237 = !DILocation(line: 418, column: 68, scope: !765)
!1238 = !DILocation(line: 418, column: 19, scope: !765, atomGroup: 122, atomRank: 2)
!1239 = !DILocation(line: 418, column: 8, scope: !765)
!1240 = !DILocation(line: 418, column: 17, scope: !765, atomGroup: 122, atomRank: 1)
!1241 = !DILocation(line: 419, column: 35, scope: !765)
!1242 = !DILocation(line: 419, column: 70, scope: !765)
!1243 = !DILocation(line: 419, column: 68, scope: !765)
!1244 = !DILocation(line: 419, column: 19, scope: !765, atomGroup: 123, atomRank: 2)
!1245 = !DILocation(line: 419, column: 15, scope: !765)
!1246 = !DILocation(line: 419, column: 17, scope: !765, atomGroup: 123, atomRank: 1)
!1247 = !DILocation(line: 420, column: 35, scope: !765)
!1248 = !DILocation(line: 420, column: 70, scope: !765)
!1249 = !DILocation(line: 420, column: 68, scope: !765)
!1250 = !DILocation(line: 420, column: 19, scope: !765, atomGroup: 124, atomRank: 2)
!1251 = !DILocation(line: 420, column: 15, scope: !765)
!1252 = !DILocation(line: 420, column: 17, scope: !765, atomGroup: 124, atomRank: 1)
!1253 = !DILocation(line: 421, column: 15, scope: !765)
!1254 = !DILocation(line: 421, column: 17, scope: !765, atomGroup: 125, atomRank: 1)
!1255 = !DILocation(line: 422, column: 33, scope: !765)
!1256 = !DILocation(line: 422, column: 29, scope: !765)
!1257 = !DILocation(line: 422, column: 74, scope: !765)
!1258 = !DILocation(line: 422, column: 70, scope: !765)
!1259 = !DILocation(line: 422, column: 68, scope: !765)
!1260 = !DILocation(line: 422, column: 13, scope: !765, atomGroup: 126, atomRank: 2)
!1261 = !DILocation(line: 422, column: 11, scope: !765, atomGroup: 126, atomRank: 1)
!1262 = distinct !DIAssignID()
!1263 = !DILocation(line: 423, column: 29, scope: !765)
!1264 = !DILocation(line: 423, column: 70, scope: !765)
!1265 = !DILocation(line: 423, column: 68, scope: !765)
!1266 = !DILocation(line: 423, column: 13, scope: !765, atomGroup: 127, atomRank: 2)
!1267 = !DILocation(line: 423, column: 9, scope: !765)
!1268 = !DILocation(line: 423, column: 11, scope: !765, atomGroup: 127, atomRank: 1)
!1269 = distinct !DIAssignID()
!1270 = !DILocation(line: 424, column: 29, scope: !765)
!1271 = !DILocation(line: 424, column: 70, scope: !765)
!1272 = !DILocation(line: 424, column: 68, scope: !765)
!1273 = !DILocation(line: 424, column: 13, scope: !765, atomGroup: 128, atomRank: 2)
!1274 = !DILocation(line: 424, column: 9, scope: !765)
!1275 = !DILocation(line: 424, column: 11, scope: !765, atomGroup: 128, atomRank: 1)
!1276 = distinct !DIAssignID()
!1277 = !DILocation(line: 425, column: 9, scope: !765)
!1278 = !DILocation(line: 425, column: 11, scope: !765, atomGroup: 129, atomRank: 1)
!1279 = distinct !DIAssignID()
!1280 = !DILocation(line: 426, column: 5, scope: !765)
!1281 = !DILocation(line: 427, column: 5, scope: !765)
!1282 = !DILocation(line: 428, column: 19, scope: !765)
!1283 = !DILocation(line: 428, column: 5, scope: !765)
!1284 = !DILocation(line: 429, column: 18, scope: !765)
!1285 = !DILocation(line: 429, column: 5, scope: !765)
!1286 = !DILocation(line: 430, column: 34, scope: !765)
!1287 = !DILocation(line: 430, column: 69, scope: !765)
!1288 = !DILocation(line: 430, column: 67, scope: !765)
!1289 = !DILocation(line: 430, column: 18, scope: !765, atomGroup: 130, atomRank: 2)
!1290 = !DILocation(line: 430, column: 14, scope: !765)
!1291 = !DILocalVariable(name: "x", arg: 1, scope: !1292, file: !25, line: 66, type: !122)
!1292 = distinct !DISubprogram(name: "EftQuad_Clamp", scope: !25, file: !25, line: 66, type: !1293, scopeLine: 66, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1295, keyInstructions: true)
!1293 = !DISubroutineType(types: !1294)
!1294 = !{!122, !122, !122, !122}
!1295 = !{!1291, !1296, !1297}
!1296 = !DILocalVariable(name: "lo", arg: 2, scope: !1292, file: !25, line: 66, type: !122)
!1297 = !DILocalVariable(name: "hi", arg: 3, scope: !1292, file: !25, line: 66, type: !122)
!1298 = !DILocation(line: 0, scope: !1292, inlinedAt: !1299)
!1299 = distinct !DILocation(line: 431, column: 18, scope: !765)
!1300 = !DILocation(line: 67, column: 11, scope: !1301, inlinedAt: !1299, atomGroup: 1, atomRank: 2)
!1301 = distinct !DILexicalBlock(scope: !1292, file: !25, line: 67, column: 9)
!1302 = !DILocation(line: 67, column: 11, scope: !1301, inlinedAt: !1299, atomGroup: 1, atomRank: 1)
!1303 = !DILocation(line: 431, column: 16, scope: !765, atomGroup: 131, atomRank: 1)
!1304 = !DILocation(line: 432, column: 19, scope: !765)
!1305 = !DILocation(line: 432, column: 31, scope: !765)
!1306 = !DILocation(line: 432, column: 24, scope: !765, atomGroup: 132, atomRank: 2)
!1307 = !DILocation(line: 432, column: 8, scope: !765)
!1308 = !DILocation(line: 432, column: 14, scope: !765, atomGroup: 132, atomRank: 1)
!1309 = !DILocation(line: 433, column: 48, scope: !765)
!1310 = !DILocation(line: 433, column: 41, scope: !765)
!1311 = !DILocation(line: 433, column: 24, scope: !765, atomGroup: 133, atomRank: 2)
!1312 = !DILocation(line: 433, column: 8, scope: !765)
!1313 = !DILocation(line: 433, column: 14, scope: !765, atomGroup: 133, atomRank: 1)
!1314 = !DILocation(line: 434, column: 5, scope: !765, atomGroup: 134, atomRank: 1)
!1315 = !DILocation(line: 435, column: 1, scope: !765)
!1316 = !DILocation(line: 435, column: 1, scope: !765, atomGroup: 135, atomRank: 1)
!1317 = !DISubprogram(name: "Rand_FloatRange", scope: !25, file: !25, line: 30, type: !1318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1318 = !DISubroutineType(types: !1319)
!1319 = !{!122, !122, !122}
!1320 = !DISubprogram(name: "Vec4_Set", scope: !25, file: !25, line: 31, type: !1321, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1321 = !DISubroutineType(types: !1322)
!1322 = !{null, !417, !122, !122, !122, !122}
!1323 = !DISubprogram(name: "Vec4_Copy", scope: !25, file: !25, line: 32, type: !415, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1324 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !25, file: !25, line: 36, type: !712, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1325 = !DISubprogram(name: "Port_sinf", scope: !25, file: !25, line: 28, type: !1326, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1326 = !DISubroutineType(types: !1327)
!1327 = !{!9, !122}
!1328 = !DISubprogram(name: "Port_cosf", scope: !25, file: !25, line: 29, type: !1326, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1329 = !DISubprogram(name: "Mtx_RotateZ", scope: !25, file: !25, line: 38, type: !1330, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1330 = !DISubroutineType(types: !1331)
!1331 = !{null, !714, !714, !122}
!1332 = !DISubprogram(name: "Mtx_MulVec4", scope: !25, file: !25, line: 37, type: !1333, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1333 = !DISubroutineType(types: !1334)
!1334 = !{null, !417, !714, !417}
!1335 = !DISubprogram(name: "Vec3_Sub", scope: !25, file: !25, line: 33, type: !1336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1336 = !DISubroutineType(types: !1337)
!1337 = !{null, !417, !417, !417}
!1338 = !DISubprogram(name: "Vec3_Scale", scope: !25, file: !25, line: 34, type: !1339, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1339 = !DISubroutineType(types: !1340)
!1340 = !{null, !417, !417, !122}
!1341 = !DISubprogram(name: "Port_Rand", scope: !25, file: !25, line: 26, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1342 = !DISubprogram(name: "Vec4_Clamp", scope: !25, file: !25, line: 42, type: !1343, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1343 = !DISubroutineType(types: !1344)
!1344 = !{null, !417, !417, !122, !122}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

; ModuleID = '/src/src/battle/eft_v_c.c'
source_filename = "/src/src/battle/eft_v_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%union.EftVVecU = type { %struct.anon.0 }
%struct.anon.0 = type { float, float, float, float }
%union.EftVVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }

@gEftLink = external local_unnamed_addr global i32, align 4
@__const.EftLink_Draw.out = private unnamed_addr constant %struct.Vec4 { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@__const.EftLink_Place.off = private unnamed_addr constant %union.EftVVecU { %struct.anon.0 { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 } }, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLinkMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !43 {
    #dbg_value(ptr %0, !66, !DIExpression(), !70)
    #dbg_value(i64 67296, !67, !DIExpression(), !71)
  %2 = tail call i32 @BtlPool_GetCurrent() #7, !dbg !72
    #dbg_value(i32 %2, !69, !DIExpression(), !71)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 67296) #7, !dbg !73
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !74
  store ptr addrspace(271) %4, ptr @gEftLink, align 4, !dbg !75
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 67296) #7, !dbg !76
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 6, i32 noundef 944) #7, !dbg !77
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !78
  %8 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !79
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 16, !dbg !80
  %9 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !81
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 67232, !dbg !82
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !83
  tail call void @Mtx_StoreIdentity(ptr noundef %11) #7, !dbg !84
  ret void, !dbg !85
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !86 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !90 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !94 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !97 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !100 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftLinkMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !104 {
    #dbg_value(ptr %0, !106, !DIExpression(), !107)
  ret void, !dbg !108
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftLinkMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !109 {
    #dbg_value(ptr %0, !111, !DIExpression(), !112)
  ret void, !dbg !113
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLinkMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !114 {
    #dbg_value(ptr %0, !116, !DIExpression(), !173)
  %2 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !174
    #dbg_value(ptr addrspace(271) %2, !117, !DIExpression(), !175)
  %3 = tail call i32 @BtlPool_GetCurrent() #7, !dbg !176
    #dbg_value(i32 %3, !172, !DIExpression(), !175)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !177
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #7, !dbg !178
  store ptr addrspace(271) null, ptr @gEftLink, align 4, !dbg !179
  ret void, !dbg !180
}

; Function Attrs: noimplicitfloat
declare !dbg !181 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !184 {
    #dbg_value(ptr %0, !275, !DIExpression(), !351)
    #dbg_value(ptr %1, !276, !DIExpression(), !351)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !352
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !353
    #dbg_value(ptr addrspace(271) %4, !277, !DIExpression(), !351)
  %5 = load ptr addrspace(271), ptr %1, align 16, !dbg !354
    #dbg_value(ptr addrspace(271) %5, !345, !DIExpression(), !351)
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !355
  %7 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 944) #7, !dbg !356
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !357
  %p32fix.1 = addrspacecast ptr addrspace(271) %8 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(80) %1, i64 80, i1 false), !dbg !358
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !359
  %10 = load ptr addrspace(271), ptr %9, align 8, !dbg !360
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !361
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 8, !dbg !362
  %12 = load ptr addrspace(271), ptr %1, align 16, !dbg !363
  store ptr addrspace(271) %12, ptr addrspace(271) %8, align 16, !dbg !364
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !365
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !366
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !367
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 4, !dbg !368
  %16 = load ptr addrspace(271), ptr %9, align 8, !dbg !369
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !370
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !371
  %19 = load i32, ptr %18, align 8, !dbg !371
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !372
  %21 = load i32, ptr %20, align 4, !dbg !372
  tail call void @EftLink_SelectTex(ptr noundef %6, ptr noundef %17, i32 noundef %19, i32 noundef %21) #7, !dbg !373
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 416, !dbg !374
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !374
  %24 = and i32 %23, 512, !dbg !376
  %25 = icmp eq i32 %24, 0, !dbg !377
  br i1 %25, label %30, label %26, !dbg !378

26:                                               ; preds = %2
  tail call void @EftLink_InitGrow(ptr noundef %6) #8, !dbg !379
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 920, !dbg !381
  %28 = load i32, ptr addrspace(271) %27, align 8, !dbg !382
  %29 = or i32 %28, 8192, !dbg !383
  store i32 %29, ptr addrspace(271) %27, align 8, !dbg !384
  br label %35, !dbg !385

30:                                               ; preds = %2
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 376, !dbg !386
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !388
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 892, !dbg !389
  store float %32, ptr addrspace(271) %33, align 4, !dbg !390
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 880, !dbg !391
  store float 1.000000e+00, ptr addrspace(271) %34, align 16, !dbg !392
  br label %35

35:                                               ; preds = %30, %26
  %36 = load i32, ptr addrspace(271) %22, align 4, !dbg !393
  %37 = and i32 %36, 1024, !dbg !395
  %38 = icmp eq i32 %37, 0, !dbg !396
  br i1 %38, label %43, label %39, !dbg !397

39:                                               ; preds = %35
  tail call void @EftLink_InitKeys(ptr noundef %6) #8, !dbg !398
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 920, !dbg !400
  %41 = load i32, ptr addrspace(271) %40, align 8, !dbg !401
  %42 = or i32 %41, 16384, !dbg !402
  store i32 %42, ptr addrspace(271) %40, align 8, !dbg !403
  br label %44, !dbg !404

43:                                               ; preds = %35
  tail call void @EftLink_SetKey(ptr noundef %6, i32 noundef 2) #7, !dbg !405
  br label %44

44:                                               ; preds = %43, %39
    #dbg_value(float 0.000000e+00, !349, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !407)
    #dbg_value(float 0.000000e+00, !349, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !407)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 412, !dbg !408
  %46 = load i8, ptr addrspace(271) %45, align 4, !dbg !408
  %47 = icmp ugt i8 %46, 1, !dbg !410
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 413
  %49 = load i8, ptr addrspace(271) %48, align 1, !dbg !411
  %50 = icmp ugt i8 %49, 1
  %51 = select i1 %47, i1 true, i1 %50, !dbg !412
  br i1 %51, label %52, label %106, !dbg !412

52:                                               ; preds = %44
  %53 = zext i8 %46 to i32, !dbg !413
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 413, !dbg !415
  %55 = zext i8 %49 to i32, !dbg !416
  %56 = mul nuw nsw i32 %55, %53, !dbg !417
  %57 = uitofp nneg i32 %56 to float, !dbg !418
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 596, !dbg !419
  store float %57, ptr addrspace(271) %58, align 4, !dbg !420
  %59 = load i8, ptr addrspace(271) %45, align 4, !dbg !421
  %60 = uitofp i8 %59 to float, !dbg !422
  %61 = fdiv float 1.000000e+00, %60, !dbg !423
    #dbg_value(float %61, !349, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !407)
  %62 = load i8, ptr addrspace(271) %54, align 1, !dbg !424
  %63 = uitofp i8 %62 to float, !dbg !425
  %64 = fdiv float 1.000000e+00, %63, !dbg !426
    #dbg_value(float %64, !349, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !407)
    #dbg_value(i32 0, !348, !DIExpression(), !351)
    #dbg_value(i32 0, !347, !DIExpression(), !351)
  %65 = icmp eq i8 %62, 0, !dbg !427
  br i1 %65, label %102, label %66, !dbg !429

66:                                               ; preds = %52
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 616
  br label %68, !dbg !429

68:                                               ; preds = %66, %95
  %69 = phi i8 [ %62, %66 ], [ %96, %95 ]
  %70 = phi i8 [ %59, %66 ], [ %97, %95 ], !dbg !430
  %71 = phi i32 [ 0, %66 ], [ %98, %95 ]
  %72 = phi i32 [ 0, %66 ], [ %99, %95 ]
    #dbg_value(i32 %72, !347, !DIExpression(), !351)
    #dbg_value(i32 %71, !348, !DIExpression(), !351)
    #dbg_value(i32 0, !346, !DIExpression(), !351)
  %73 = icmp eq i8 %70, 0, !dbg !433
  br i1 %73, label %95, label %74, !dbg !434

74:                                               ; preds = %68
  %75 = uitofp nneg i32 %72 to float
  %76 = fmul float %64, %75
  %77 = fadd float %64, %76
  br label %78, !dbg !434

78:                                               ; preds = %74, %78
  %79 = phi i32 [ %71, %74 ], [ %88, %78 ]
  %80 = phi i32 [ 0, %74 ], [ %89, %78 ]
    #dbg_value(i32 %79, !348, !DIExpression(), !351)
    #dbg_value(i32 %80, !346, !DIExpression(), !351)
  %81 = uitofp nneg i32 %80 to float, !dbg !435
  %82 = fmul float %61, %81, !dbg !437
  %83 = getelementptr inbounds [4 x float], ptr addrspace(271) %67, i32 %79, !dbg !438
  store float %82, ptr addrspace(271) %83, align 8, !dbg !439
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !440
  store float %76, ptr addrspace(271) %84, align 4, !dbg !441
  %85 = fadd float %61, %82, !dbg !442
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 8, !dbg !443
  store float %85, ptr addrspace(271) %86, align 8, !dbg !444
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 12, !dbg !445
  store float %77, ptr addrspace(271) %87, align 4, !dbg !446
  %88 = add nsw i32 %79, 1, !dbg !447
    #dbg_value(i32 %88, !348, !DIExpression(), !351)
  %89 = add nuw nsw i32 %80, 1, !dbg !448
    #dbg_value(i32 %89, !346, !DIExpression(), !351)
  %90 = load i8, ptr addrspace(271) %45, align 4, !dbg !430
  %91 = zext i8 %90 to i32, !dbg !449
  %92 = icmp samesign ult i32 %89, %91, !dbg !450
  br i1 %92, label %78, label %93, !dbg !451, !llvm.loop !452

93:                                               ; preds = %78
  %94 = load i8, ptr addrspace(271) %54, align 1, !dbg !455
  br label %95, !dbg !456

95:                                               ; preds = %93, %68
  %96 = phi i8 [ %69, %68 ], [ %94, %93 ], !dbg !455
  %97 = phi i8 [ 0, %68 ], [ %90, %93 ]
  %98 = phi i32 [ %71, %68 ], [ %88, %93 ], !dbg !457
  %99 = add nuw nsw i32 %72, 1, !dbg !456
    #dbg_value(i32 %98, !348, !DIExpression(), !351)
    #dbg_value(i32 %99, !347, !DIExpression(), !351)
  %100 = zext i8 %96 to i32, !dbg !458
  %101 = icmp samesign ult i32 %99, %100, !dbg !459
  br i1 %101, label %68, label %102, !dbg !460, !llvm.loop !461

102:                                              ; preds = %95, %52
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 920, !dbg !464
  %104 = load i32, ptr addrspace(271) %103, align 8, !dbg !465
  %105 = or i32 %104, 256, !dbg !466
  store i32 %105, ptr addrspace(271) %103, align 8, !dbg !467
  br label %106, !dbg !468

106:                                              ; preds = %44, %102
  %107 = load i32, ptr addrspace(271) %22, align 4, !dbg !469
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 920
  %109 = load i32, ptr addrspace(271) %108, align 8, !dbg !351
  %110 = shl i32 %107, 8, !dbg !471
  %111 = and i32 %110, 512, !dbg !471
  %112 = or i32 %109, %111, !dbg !471
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 920, !dbg !472
  %114 = or i32 %112, 1, !dbg !473
  store i32 %114, ptr addrspace(271) %113, align 8, !dbg !474
  ret void, !dbg !475
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !476 dso_local void @EftLink_SelectTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_InitGrow(ptr noundef captures(none) initializes((872, 904)) %0) local_unnamed_addr #0 !dbg !481 {
    #dbg_value(ptr %0, !485, !DIExpression(), !489)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !490
  %3 = load ptr addrspace(271), ptr %2, align 16, !dbg !491
    #dbg_value(ptr addrspace(271) %3, !486, !DIExpression(), !489)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 372, !dbg !492
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !493
    #dbg_value(float %5, !488, !DIExpression(), !489)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 872, !dbg !494
  store float 0.000000e+00, ptr %6, align 8, !dbg !495
  %7 = fmul float %5, 3.000000e+01, !dbg !496
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !497
  store float %7, ptr %8, align 4, !dbg !498
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 388, !dbg !499
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !500
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 400, !dbg !501
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !502
  %13 = fadd float %10, %12, !dbg !503
  %14 = tail call float @Rand_FloatRange(float noundef %10, float noundef %13) #7, !dbg !504
    #dbg_value(float %14, !487, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !489)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 392, !dbg !505
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !505
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 404, !dbg !506
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !506
  %19 = fadd float %16, %18, !dbg !507
  %20 = tail call float @Rand_FloatRange(float noundef %16, float noundef %19) #7, !dbg !508
    #dbg_value(float %20, !487, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !489)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 396, !dbg !509
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !509
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 408, !dbg !510
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !510
  %25 = fadd float %22, %24, !dbg !511
  %26 = tail call float @Rand_FloatRange(float noundef %22, float noundef %25) #7, !dbg !512
    #dbg_value(float %26, !487, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !489)
  %27 = fsub float %20, %14, !dbg !513
  %28 = load float, ptr %8, align 4, !dbg !514
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 368, !dbg !515
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !515
  %31 = fmul float %28, %30, !dbg !516
  %32 = fdiv float %27, %31, !dbg !517
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 884, !dbg !518
  store float %32, ptr %33, align 4, !dbg !519
  %34 = fsub float %26, %20, !dbg !520
  %35 = load float, ptr addrspace(271) %29, align 4, !dbg !521
  %36 = fsub float 1.000000e+00, %35, !dbg !522
  %37 = fmul float %28, %36, !dbg !523
  %38 = fdiv float %34, %37, !dbg !524
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 888, !dbg !525
  store float %38, ptr %39, align 8, !dbg !526
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 880, !dbg !527
  store float %14, ptr %40, align 16, !dbg !528
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 376, !dbg !529
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 380, !dbg !530
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !530
  %44 = load float, ptr addrspace(271) %41, align 4, !dbg !531
  %45 = fsub float %43, %44, !dbg !532
  %46 = load float, ptr addrspace(271) %29, align 4, !dbg !533
  %47 = fmul float %28, %46, !dbg !534
  %48 = fdiv float %45, %47, !dbg !535
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 896, !dbg !536
  store float %48, ptr %49, align 16, !dbg !537
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 384, !dbg !538
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !538
  %52 = load float, ptr addrspace(271) %42, align 4, !dbg !539
  %53 = fsub float %51, %52, !dbg !540
  %54 = load float, ptr addrspace(271) %29, align 4, !dbg !541
  %55 = fsub float 1.000000e+00, %54, !dbg !542
  %56 = fmul float %28, %55, !dbg !543
  %57 = fdiv float %53, %56, !dbg !544
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 900, !dbg !545
  store float %57, ptr %58, align 4, !dbg !546
  %59 = load float, ptr addrspace(271) %41, align 4, !dbg !547
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 892, !dbg !548
  store float %59, ptr %60, align 4, !dbg !549
  ret void, !dbg !550
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_InitKeys(ptr noundef %0) local_unnamed_addr #0 !dbg !551 {
    #dbg_value(ptr %0, !553, !DIExpression(), !557)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !558
  %3 = load ptr addrspace(271), ptr %2, align 16, !dbg !559
    #dbg_value(ptr addrspace(271) %3, !554, !DIExpression(), !557)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !560
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !561
    #dbg_value(ptr addrspace(271) %5, !555, !DIExpression(), !557)
    #dbg_value(i32 0, !556, !DIExpression(), !557)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !562
  %7 = load float, ptr %6, align 16, !dbg !562
  %8 = fcmp ugt float %7, 0.000000e+00, !dbg !564
  br i1 %8, label %9, label %12, !dbg !565

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 564
  %11 = load float, ptr %10, align 4, !dbg !566
  br label %21, !dbg !565

12:                                               ; preds = %1
    #dbg_value(i32 1, !556, !DIExpression(), !557)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 348, !dbg !568
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !568
  %15 = fmul float %14, 3.000000e+01, !dbg !570
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 560, !dbg !571
  store float %15, ptr %16, align 16, !dbg !572
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 352, !dbg !573
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !573
  %19 = fmul float %15, %18, !dbg !574
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !575
  store float %19, ptr %20, align 4, !dbg !576
  br label %21, !dbg !577

21:                                               ; preds = %9, %12
  %22 = phi float [ %11, %9 ], [ %19, %12 ], !dbg !566
    #dbg_value(i32 poison, !556, !DIExpression(), !557)
  %23 = fcmp ugt float %22, %7, !dbg !578
  br i1 %23, label %31, label %24, !dbg !579

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 920, !dbg !580
  %26 = load i32, ptr %25, align 8, !dbg !580
  %27 = and i32 %26, 32768, !dbg !581
  %28 = icmp eq i32 %27, 0, !dbg !582
  br i1 %28, label %29, label %31, !dbg !583

29:                                               ; preds = %24
    #dbg_value(i32 2, !556, !DIExpression(), !557)
  %30 = or disjoint i32 %26, 32768, !dbg !584
  store i32 %30, ptr %25, align 8, !dbg !586
  br label %32, !dbg !587

31:                                               ; preds = %24, %21
    #dbg_value(i32 poison, !556, !DIExpression(), !557)
  br i1 %8, label %315, label %32, !dbg !589

32:                                               ; preds = %29, %31
  %33 = phi i32 [ 2, %29 ], [ 1, %31 ]
  %34 = getelementptr inbounds nuw float, ptr addrspace(271) %3, i32 %33, !dbg !590
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !590
  %36 = add nsw i32 %33, -1, !dbg !592
  %37 = getelementptr inbounds nuw float, ptr addrspace(271) %3, i32 %36, !dbg !593
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !593
  %39 = fsub float %35, %38, !dbg !594
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 332, !dbg !595
  store float %39, ptr %40, align 4, !dbg !596
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !597
  %42 = getelementptr inbounds nuw float, ptr addrspace(271) %41, i32 %33, !dbg !598
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !598
  %44 = getelementptr inbounds nuw float, ptr addrspace(271) %41, i32 %36, !dbg !599
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !599
  %46 = fsub float %43, %45, !dbg !600
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 340, !dbg !601
  store float %46, ptr %47, align 4, !dbg !602
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !603
  %49 = getelementptr inbounds nuw float, ptr addrspace(271) %48, i32 %33, !dbg !604
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !604
  %51 = getelementptr inbounds nuw float, ptr addrspace(271) %48, i32 %36, !dbg !605
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !605
  %53 = fsub float %50, %52, !dbg !606
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 348, !dbg !607
  store float %53, ptr %54, align 4, !dbg !608
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !609
  %56 = getelementptr inbounds nuw float, ptr addrspace(271) %55, i32 %33, !dbg !610
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !610
  %58 = getelementptr inbounds nuw float, ptr addrspace(271) %55, i32 %36, !dbg !611
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !611
  %60 = fsub float %57, %59, !dbg !612
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !613
  store float %60, ptr %61, align 4, !dbg !614
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !615
  %63 = getelementptr inbounds nuw float, ptr addrspace(271) %62, i32 %33, !dbg !616
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !616
  %65 = getelementptr inbounds nuw float, ptr addrspace(271) %62, i32 %36, !dbg !617
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !617
  %67 = fsub float %64, %66, !dbg !618
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 364, !dbg !619
  store float %67, ptr %68, align 4, !dbg !620
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !621
  %70 = getelementptr inbounds nuw float, ptr addrspace(271) %69, i32 %33, !dbg !622
  %71 = load float, ptr addrspace(271) %70, align 4, !dbg !622
  %72 = getelementptr inbounds nuw float, ptr addrspace(271) %69, i32 %36, !dbg !623
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !623
  %74 = fsub float %71, %73, !dbg !624
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 372, !dbg !625
  store float %74, ptr %75, align 4, !dbg !626
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !627
  %77 = getelementptr inbounds nuw float, ptr addrspace(271) %76, i32 %33, !dbg !628
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !628
  %79 = getelementptr inbounds nuw float, ptr addrspace(271) %76, i32 %36, !dbg !629
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !629
  %81 = fsub float %78, %80, !dbg !630
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 380, !dbg !631
  store float %81, ptr %82, align 4, !dbg !632
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !633
  %84 = getelementptr inbounds nuw float, ptr addrspace(271) %83, i32 %33, !dbg !634
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !634
  %86 = getelementptr inbounds nuw float, ptr addrspace(271) %83, i32 %36, !dbg !635
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !635
  %88 = fsub float %85, %87, !dbg !636
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 388, !dbg !637
  store float %88, ptr %89, align 4, !dbg !638
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !639
  %91 = getelementptr inbounds nuw float, ptr addrspace(271) %90, i32 %33, !dbg !640
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !640
  %93 = getelementptr inbounds nuw float, ptr addrspace(271) %90, i32 %36, !dbg !641
  %94 = load float, ptr addrspace(271) %93, align 4, !dbg !641
  %95 = fsub float %92, %94, !dbg !642
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 396, !dbg !643
  store float %95, ptr %96, align 4, !dbg !644
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !645
  %98 = getelementptr inbounds nuw float, ptr addrspace(271) %97, i32 %33, !dbg !646
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !646
  %100 = getelementptr inbounds nuw float, ptr addrspace(271) %97, i32 %36, !dbg !647
  %101 = load float, ptr addrspace(271) %100, align 4, !dbg !647
  %102 = fsub float %99, %101, !dbg !648
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 404, !dbg !649
  store float %102, ptr %103, align 4, !dbg !650
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !651
  %105 = getelementptr inbounds nuw float, ptr addrspace(271) %104, i32 %33, !dbg !652
  %106 = load float, ptr addrspace(271) %105, align 4, !dbg !652
  %107 = getelementptr inbounds nuw float, ptr addrspace(271) %104, i32 %36, !dbg !653
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !653
  %109 = fsub float %106, %108, !dbg !654
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 412, !dbg !655
  store float %109, ptr %110, align 4, !dbg !656
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !657
  %112 = getelementptr inbounds nuw float, ptr addrspace(271) %111, i32 %33, !dbg !658
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !658
  %114 = getelementptr inbounds nuw float, ptr addrspace(271) %111, i32 %36, !dbg !659
  %115 = load float, ptr addrspace(271) %114, align 4, !dbg !659
  %116 = fsub float %113, %115, !dbg !660
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 420, !dbg !661
  store float %116, ptr %117, align 4, !dbg !662
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !663
  %119 = getelementptr inbounds nuw float, ptr addrspace(271) %118, i32 %33, !dbg !664
  %120 = load float, ptr addrspace(271) %119, align 4, !dbg !664
  %121 = getelementptr inbounds nuw float, ptr addrspace(271) %118, i32 %36, !dbg !665
  %122 = load float, ptr addrspace(271) %121, align 4, !dbg !665
  %123 = fsub float %120, %122, !dbg !666
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 428, !dbg !667
  store float %123, ptr %124, align 4, !dbg !668
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !669
  %126 = getelementptr inbounds nuw float, ptr addrspace(271) %125, i32 %33, !dbg !670
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !670
  %128 = getelementptr inbounds nuw float, ptr addrspace(271) %125, i32 %36, !dbg !671
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !671
  %130 = fsub float %127, %129, !dbg !672
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 436, !dbg !673
  store float %130, ptr %131, align 4, !dbg !674
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !675
  %133 = getelementptr inbounds nuw float, ptr addrspace(271) %132, i32 %33, !dbg !676
  %134 = load float, ptr addrspace(271) %133, align 4, !dbg !676
  %135 = getelementptr inbounds nuw float, ptr addrspace(271) %132, i32 %36, !dbg !677
  %136 = load float, ptr addrspace(271) %135, align 4, !dbg !677
  %137 = fsub float %134, %136, !dbg !678
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 444, !dbg !679
  store float %137, ptr %138, align 4, !dbg !680
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 180, !dbg !681
  %140 = getelementptr inbounds nuw float, ptr addrspace(271) %139, i32 %33, !dbg !682
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !682
  %142 = getelementptr inbounds nuw float, ptr addrspace(271) %139, i32 %36, !dbg !683
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !683
  %144 = fsub float %141, %143, !dbg !684
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 452, !dbg !685
  store float %144, ptr %145, align 4, !dbg !686
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !687
  %147 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %146, i32 %33, !dbg !688
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !688
  %149 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %146, i32 %36, !dbg !689
  %150 = load float, ptr addrspace(271) %149, align 4, !dbg !689
  %151 = fsub float %148, %150, !dbg !690
  %152 = getelementptr inbounds nuw i8, ptr %0, i64 468, !dbg !691
  store float %151, ptr %152, align 4, !dbg !692
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 4, !dbg !693
  %154 = load float, ptr addrspace(271) %153, align 4, !dbg !693
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 4, !dbg !694
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !694
  %157 = fsub float %154, %156, !dbg !695
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 472, !dbg !696
  store float %157, ptr %158, align 4, !dbg !697
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 8, !dbg !698
  %160 = load float, ptr addrspace(271) %159, align 4, !dbg !698
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 8, !dbg !699
  %162 = load float, ptr addrspace(271) %161, align 4, !dbg !699
  %163 = fsub float %160, %162, !dbg !700
  %164 = getelementptr inbounds nuw i8, ptr %0, i64 476, !dbg !701
  store float %163, ptr %164, align 4, !dbg !702
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 228, !dbg !703
  %166 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %165, i32 %33, !dbg !704
  %167 = load float, ptr addrspace(271) %166, align 4, !dbg !704
  %168 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %165, i32 %36, !dbg !705
  %169 = load float, ptr addrspace(271) %168, align 4, !dbg !705
  %170 = fsub float %167, %169, !dbg !706
  %171 = getelementptr inbounds nuw i8, ptr %0, i64 492, !dbg !707
  store float %170, ptr %171, align 4, !dbg !708
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 4, !dbg !709
  %173 = load float, ptr addrspace(271) %172, align 4, !dbg !709
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 4, !dbg !710
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !710
  %176 = fsub float %173, %175, !dbg !711
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !712
  store float %176, ptr %177, align 4, !dbg !713
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 8, !dbg !714
  %179 = load float, ptr addrspace(271) %178, align 4, !dbg !714
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 8, !dbg !715
  %181 = load float, ptr addrspace(271) %180, align 4, !dbg !715
  %182 = fsub float %179, %181, !dbg !716
  %183 = getelementptr inbounds nuw i8, ptr %0, i64 500, !dbg !717
  store float %182, ptr %183, align 4, !dbg !718
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 264, !dbg !719
  %185 = getelementptr inbounds nuw float, ptr addrspace(271) %184, i32 %33, !dbg !720
  %186 = load float, ptr addrspace(271) %185, align 4, !dbg !720
  %187 = getelementptr inbounds nuw float, ptr addrspace(271) %184, i32 %36, !dbg !721
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !721
  %189 = fsub float %186, %188, !dbg !722
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 508, !dbg !723
  store float %189, ptr %190, align 4, !dbg !724
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 276, !dbg !725
  %192 = getelementptr inbounds nuw float, ptr addrspace(271) %191, i32 %33, !dbg !726
  %193 = load float, ptr addrspace(271) %192, align 4, !dbg !726
  %194 = getelementptr inbounds nuw float, ptr addrspace(271) %191, i32 %36, !dbg !727
  %195 = load float, ptr addrspace(271) %194, align 4, !dbg !727
  %196 = fsub float %193, %195, !dbg !728
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 516, !dbg !729
  store float %196, ptr %197, align 4, !dbg !730
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 288, !dbg !731
  %199 = getelementptr inbounds nuw float, ptr addrspace(271) %198, i32 %33, !dbg !732
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !732
  %201 = getelementptr inbounds nuw float, ptr addrspace(271) %198, i32 %36, !dbg !733
  %202 = load float, ptr addrspace(271) %201, align 4, !dbg !733
  %203 = fsub float %200, %202, !dbg !734
  %204 = getelementptr inbounds nuw i8, ptr %0, i64 524, !dbg !735
  store float %203, ptr %204, align 4, !dbg !736
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 300, !dbg !737
  %206 = getelementptr inbounds nuw float, ptr addrspace(271) %205, i32 %33, !dbg !738
  %207 = load float, ptr addrspace(271) %206, align 4, !dbg !738
  %208 = getelementptr inbounds nuw float, ptr addrspace(271) %205, i32 %36, !dbg !739
  %209 = load float, ptr addrspace(271) %208, align 4, !dbg !739
  %210 = fsub float %207, %209, !dbg !740
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 532, !dbg !741
  store float %210, ptr %211, align 4, !dbg !742
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 312, !dbg !743
  %213 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %212, i32 %33, !dbg !744
  %214 = load float, ptr addrspace(271) %213, align 4, !dbg !744
  %215 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %212, i32 %36, !dbg !745
  %216 = load float, ptr addrspace(271) %215, align 4, !dbg !745
  %217 = fsub float %214, %216, !dbg !746
  %218 = getelementptr inbounds nuw i8, ptr %0, i64 544, !dbg !747
  store float %217, ptr %218, align 8, !dbg !748
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 4, !dbg !749
  %220 = load float, ptr addrspace(271) %219, align 4, !dbg !749
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 4, !dbg !750
  %222 = load float, ptr addrspace(271) %221, align 4, !dbg !750
  %223 = fsub float %220, %222, !dbg !751
  %224 = getelementptr inbounds nuw i8, ptr %0, i64 548, !dbg !752
  store float %223, ptr %224, align 4, !dbg !753
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 336, !dbg !754
  %226 = getelementptr inbounds nuw float, ptr addrspace(271) %225, i32 %33, !dbg !755
  %227 = load float, ptr addrspace(271) %226, align 4, !dbg !755
  %228 = getelementptr inbounds nuw float, ptr addrspace(271) %225, i32 %36, !dbg !756
  %229 = load float, ptr addrspace(271) %228, align 4, !dbg !756
  %230 = fsub float %227, %229, !dbg !757
  %231 = getelementptr inbounds nuw i8, ptr %0, i64 556, !dbg !758
  store float %230, ptr %231, align 4, !dbg !759
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192, !dbg !760
  %233 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %232, i32 %33, !dbg !761
  %234 = load float, ptr addrspace(271) %233, align 8, !dbg !761
  %235 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %232, i32 %36, !dbg !762
  %236 = load float, ptr addrspace(271) %235, align 8, !dbg !762
  %237 = fsub float %234, %236, !dbg !763
  %238 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !764
  store float %237, ptr %238, align 8, !dbg !765
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 4, !dbg !766
  %240 = load float, ptr addrspace(271) %239, align 4, !dbg !766
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 4, !dbg !767
  %242 = load float, ptr addrspace(271) %241, align 4, !dbg !767
  %243 = fsub float %240, %242, !dbg !768
  %244 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !769
  store float %243, ptr %244, align 4, !dbg !770
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 216, !dbg !771
  %246 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %245, i32 %33, !dbg !772
  %247 = load float, ptr addrspace(271) %246, align 8, !dbg !772
  %248 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %245, i32 %36, !dbg !773
  %249 = load float, ptr addrspace(271) %248, align 8, !dbg !773
  %250 = fsub float %247, %249, !dbg !774
  %251 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !775
  store float %250, ptr %251, align 8, !dbg !776
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 4, !dbg !777
  %253 = load float, ptr addrspace(271) %252, align 4, !dbg !777
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 4, !dbg !778
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !778
  %256 = fsub float %253, %255, !dbg !779
  %257 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !780
  store float %256, ptr %257, align 4, !dbg !781
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240, !dbg !782
  %259 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %258, i32 %33, !dbg !783
  %260 = load float, ptr addrspace(271) %259, align 8, !dbg !783
  %261 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %258, i32 %36, !dbg !784
  %262 = load float, ptr addrspace(271) %261, align 8, !dbg !784
  %263 = fsub float %260, %262, !dbg !785
  %264 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !786
  store float %263, ptr %264, align 8, !dbg !787
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 4, !dbg !788
  %266 = load float, ptr addrspace(271) %265, align 4, !dbg !788
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 4, !dbg !789
  %268 = load float, ptr addrspace(271) %267, align 4, !dbg !789
  %269 = fsub float %266, %268, !dbg !790
  %270 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !791
  store float %269, ptr %270, align 4, !dbg !792
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 264, !dbg !793
  %272 = getelementptr inbounds nuw float, ptr addrspace(271) %271, i32 %33, !dbg !794
  %273 = load float, ptr addrspace(271) %272, align 4, !dbg !794
  %274 = getelementptr inbounds nuw float, ptr addrspace(271) %271, i32 %36, !dbg !795
  %275 = load float, ptr addrspace(271) %274, align 4, !dbg !795
  %276 = fsub float %273, %275, !dbg !796
  %277 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !797
  store float %276, ptr %277, align 4, !dbg !798
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 276, !dbg !799
  %279 = getelementptr inbounds nuw float, ptr addrspace(271) %278, i32 %33, !dbg !800
  %280 = load float, ptr addrspace(271) %279, align 4, !dbg !800
  %281 = getelementptr inbounds nuw float, ptr addrspace(271) %278, i32 %36, !dbg !801
  %282 = load float, ptr addrspace(271) %281, align 4, !dbg !801
  %283 = fsub float %280, %282, !dbg !802
  %284 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !803
  store float %283, ptr %284, align 4, !dbg !804
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 288, !dbg !805
  %286 = getelementptr inbounds nuw float, ptr addrspace(271) %285, i32 %33, !dbg !806
  %287 = load float, ptr addrspace(271) %286, align 4, !dbg !806
  %288 = getelementptr inbounds nuw float, ptr addrspace(271) %285, i32 %36, !dbg !807
  %289 = load float, ptr addrspace(271) %288, align 4, !dbg !807
  %290 = fsub float %287, %289, !dbg !808
  %291 = getelementptr inbounds nuw i8, ptr %0, i64 324, !dbg !809
  store float %290, ptr %291, align 4, !dbg !810
  %292 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !811
  %293 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %5, i32 %33, !dbg !812
  %294 = addrspacecast ptr addrspace(271) %293 to ptr, !dbg !813
  %295 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %5, i32 %36, !dbg !814
  %296 = addrspacecast ptr addrspace(271) %295 to ptr, !dbg !815
  tail call void @Vec4_Sub(ptr noundef nonnull %292, ptr noundef %294, ptr noundef %296) #7, !dbg !816
  %297 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !817
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !818
  %299 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %298, i32 %33, !dbg !819
  %300 = addrspacecast ptr addrspace(271) %299 to ptr, !dbg !820
  %301 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %298, i32 %36, !dbg !821
  %302 = addrspacecast ptr addrspace(271) %301 to ptr, !dbg !822
  tail call void @Vec4_Sub(ptr noundef nonnull %297, ptr noundef %300, ptr noundef %302) #7, !dbg !823
  %303 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !824
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !825
  %305 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %304, i32 %33, !dbg !826
  %306 = addrspacecast ptr addrspace(271) %305 to ptr, !dbg !827
  %307 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %304, i32 %36, !dbg !828
  %308 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !829
  tail call void @Vec4_Sub(ptr noundef nonnull %303, ptr noundef %306, ptr noundef %308) #7, !dbg !830
  %309 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !831
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !832
  %311 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %310, i32 %33, !dbg !833
  %312 = addrspacecast ptr addrspace(271) %311 to ptr, !dbg !834
  %313 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %310, i32 %36, !dbg !835
  %314 = addrspacecast ptr addrspace(271) %313 to ptr, !dbg !836
  tail call void @Vec4_Sub(ptr noundef nonnull %309, ptr noundef %312, ptr noundef %314) #7, !dbg !837
  br label %315, !dbg !838

315:                                              ; preds = %32, %31
  ret void, !dbg !839
}

; Function Attrs: noimplicitfloat
declare !dbg !840 dso_local void @EftLink_SetKey(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !843 {
    #dbg_value(ptr %0, !845, !DIExpression(), !857)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !858
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !859
    #dbg_value(ptr addrspace(271) %3, !846, !DIExpression(), !857)
    #dbg_value(ptr addrspace(271) %3, !847, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !857)
    #dbg_value(float 1.000000e+00, !849, !DIExpression(), !857)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !860
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !860
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 912, !dbg !861
  %7 = load i32, ptr addrspace(271) %6, align 16, !dbg !861
  %8 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %5, i32 noundef %7) #7, !dbg !862
  %9 = icmp eq i32 %8, 0, !dbg !863
  br i1 %9, label %10, label %155, !dbg !864

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 600, !dbg !865
  %12 = load float, ptr addrspace(271) %11, align 8, !dbg !865
  %13 = fcmp ogt float %12, 0.000000e+00, !dbg !866
  br i1 %13, label %14, label %16, !dbg !867

14:                                               ; preds = %10
  %15 = fadd float %12, -1.000000e+00, !dbg !868
  store float %15, ptr addrspace(271) %11, align 8, !dbg !870
  br label %155, !dbg !871

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 920, !dbg !872
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !872
  %19 = and i32 %18, 40, !dbg !873
  %20 = icmp eq i32 %19, 32, !dbg !873
  br i1 %20, label %21, label %38, !dbg !873

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 608, !dbg !874
  %23 = load float, ptr addrspace(271) %22, align 16, !dbg !874
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 612, !dbg !875
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !875
  %26 = fdiv float %23, %25, !dbg !876
    #dbg_value(float %26, !850, !DIExpression(), !877)
  %27 = fcmp olt float %26, 0.000000e+00, !dbg !878
  br i1 %27, label %31, label %28, !dbg !880

28:                                               ; preds = %21
  %29 = fcmp ogt float %26, 1.000000e+00, !dbg !881
  br i1 %29, label %31, label %30, !dbg !883

30:                                               ; preds = %28
    #dbg_value(float %26, !849, !DIExpression(), !857)
  br label %31, !dbg !884

31:                                               ; preds = %21, %28, %30
  %32 = phi float [ %26, %30 ], [ 1.000000e+00, %28 ], [ 0.000000e+00, %21 ], !dbg !857
    #dbg_value(float %32, !849, !DIExpression(), !857)
  %33 = fadd float %23, -1.000000e+00, !dbg !886
  store float %33, ptr addrspace(271) %22, align 16, !dbg !887
  %34 = fcmp olt float %33, 0.000000e+00, !dbg !888
  br i1 %34, label %35, label %38, !dbg !890

35:                                               ; preds = %31
  %36 = and i32 %18, -26, !dbg !891
  %37 = or disjoint i32 %36, 16, !dbg !893
  store i32 %37, ptr addrspace(271) %17, align 8, !dbg !894
  br label %38, !dbg !895

38:                                               ; preds = %31, %35, %16
  %39 = phi i32 [ %18, %16 ], [ %37, %35 ], [ %18, %31 ], !dbg !896
  %40 = phi float [ 1.000000e+00, %16 ], [ %32, %35 ], [ %32, %31 ], !dbg !857
    #dbg_value(float %40, !849, !DIExpression(), !857)
  %41 = and i32 %39, 8192, !dbg !898
  %42 = icmp eq i32 %41, 0, !dbg !899
  br i1 %42, label %75, label %43, !dbg !900

43:                                               ; preds = %38
  %44 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !901
    #dbg_value(ptr %44, !903, !DIExpression(), !907)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 48, !dbg !909
  %46 = load ptr addrspace(271), ptr %45, align 16, !dbg !910
    #dbg_value(ptr addrspace(271) %46, !906, !DIExpression(), !907)
  %47 = getelementptr inbounds nuw i8, ptr %44, i64 872, !dbg !911
  %48 = load float, ptr %47, align 8, !dbg !911
  %49 = getelementptr inbounds nuw i8, ptr %44, i64 876, !dbg !913
  %50 = load float, ptr %49, align 4, !dbg !913
  %51 = fdiv float %48, %50, !dbg !914
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 368, !dbg !915
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !915
  %54 = fcmp olt float %51, %53, !dbg !916
  %55 = getelementptr inbounds nuw i8, ptr %44, i64 880, !dbg !917
  %56 = load float, ptr %55, align 16, !dbg !917
  %57 = getelementptr inbounds nuw i8, ptr %44, i64 892, !dbg !917
  %58 = select i1 %54, i64 884, i64 888
  %59 = select i1 %54, i64 896, i64 900
  %60 = getelementptr inbounds nuw i8, ptr %44, i64 %58, !dbg !917
  %61 = getelementptr inbounds nuw i8, ptr %44, i64 %59, !dbg !917
  %62 = load float, ptr %60, align 4, !dbg !917
  %63 = fadd float %56, %62, !dbg !917
  store float %63, ptr %55, align 16, !dbg !917
  %64 = load float, ptr %61, align 4, !dbg !917
  %65 = load float, ptr %57, align 4, !dbg !917
  %66 = fadd float %64, %65, !dbg !917
  store float %66, ptr %57, align 4, !dbg !917
  %67 = fadd float %48, 1.000000e+00, !dbg !918
  store float %67, ptr %47, align 8, !dbg !919
  %68 = fcmp ugt float %50, %67, !dbg !920
  br i1 %68, label %69, label %71, !dbg !922

69:                                               ; preds = %43
  %70 = load i32, ptr addrspace(271) %17, align 8, !dbg !923
  br label %75, !dbg !922

71:                                               ; preds = %43
  %72 = getelementptr inbounds nuw i8, ptr %44, i64 920, !dbg !925
  %73 = load i32, ptr %72, align 8, !dbg !927
  %74 = and i32 %73, -8193, !dbg !928
  store i32 %74, ptr %72, align 8, !dbg !929
  br label %75, !dbg !930

75:                                               ; preds = %69, %71, %38
  %76 = phi i32 [ %70, %69 ], [ %74, %71 ], [ %39, %38 ], !dbg !923
  %77 = and i32 %76, 16384, !dbg !931
  %78 = icmp eq i32 %77, 0, !dbg !932
  br i1 %78, label %82, label %79, !dbg !933

79:                                               ; preds = %75
  %80 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !934
  tail call void @EftLink_UpdateKeys(ptr noundef %80) #8, !dbg !936
  %81 = load i32, ptr addrspace(271) %17, align 8, !dbg !937
  br label %82, !dbg !939

82:                                               ; preds = %79, %75
  %83 = phi i32 [ %81, %79 ], [ %76, %75 ], !dbg !937
  %84 = and i32 %83, 4, !dbg !940
  %85 = icmp eq i32 %84, 0, !dbg !941
  br i1 %85, label %86, label %88, !dbg !942

86:                                               ; preds = %82
  %87 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !943
  tail call void @EftLink_Place(ptr noundef %87) #8, !dbg !945
  br label %88, !dbg !946

88:                                               ; preds = %82, %86
  %89 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !947
  tail call void @EftLink_StepNodes(ptr noundef %89, float noundef %40) #7, !dbg !948
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 592, !dbg !949
  %91 = load float, ptr addrspace(271) %90, align 16, !dbg !950
  %92 = fadd float %91, 1.000000e+00, !dbg !951
  store float %92, ptr addrspace(271) %90, align 16, !dbg !952
  %93 = load i32, ptr addrspace(271) %17, align 8, !dbg !953
  %94 = and i32 %93, 16384, !dbg !955
  %95 = icmp eq i32 %94, 0, !dbg !956
  br i1 %95, label %105, label %96, !dbg !957

96:                                               ; preds = %88
  tail call void @EftLink_InitKeys(ptr noundef %89) #8, !dbg !958
  %97 = load float, ptr addrspace(271) %90, align 16, !dbg !960
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 560, !dbg !962
  %99 = load float, ptr addrspace(271) %98, align 16, !dbg !962
  %100 = fcmp ult float %97, %99, !dbg !963
  br i1 %100, label %105, label %101, !dbg !964

101:                                              ; preds = %96
  tail call void @EftLink_SetKey(ptr noundef %89, i32 noundef 2) #7, !dbg !965
  %102 = load i32, ptr addrspace(271) %17, align 8, !dbg !967
  %103 = and i32 %102, -16385, !dbg !968
  store i32 %103, ptr addrspace(271) %17, align 8, !dbg !969
  %104 = load float, ptr addrspace(271) %90, align 16, !dbg !970
  br label %105, !dbg !972

105:                                              ; preds = %96, %101, %88
  %106 = phi float [ %97, %96 ], [ %104, %101 ], [ %92, %88 ], !dbg !970
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !973
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !973
  %109 = fmul float %108, 3.000000e+01, !dbg !974
  %110 = fcmp ole float %109, %106, !dbg !975
  %111 = fcmp ogt float %108, 0.000000e+00
  %112 = and i1 %111, %110, !dbg !976
  br i1 %112, label %115, label %113, !dbg !976

113:                                              ; preds = %105
  %114 = load i32, ptr addrspace(271) %17, align 8, !dbg !977
  br label %124, !dbg !976

115:                                              ; preds = %105
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 612, !dbg !979
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !979
  %118 = fcmp ogt float %117, 0.000000e+00, !dbg !982
  %119 = load i32, ptr addrspace(271) %17, align 8, !dbg !983
  br i1 %118, label %120, label %122, !dbg !984

120:                                              ; preds = %115
  %121 = or i32 %119, 4128, !dbg !985
  store i32 %121, ptr addrspace(271) %17, align 8, !dbg !987
  br label %124, !dbg !988

122:                                              ; preds = %115
  %123 = or i32 %119, 4, !dbg !989
  store i32 %123, ptr addrspace(271) %17, align 8, !dbg !991
  br label %124

124:                                              ; preds = %113, %120, %122
  %125 = phi i32 [ %114, %113 ], [ %121, %120 ], [ %123, %122 ], !dbg !977
  %126 = and i32 %125, 8, !dbg !992
  %127 = icmp eq i32 %126, 0, !dbg !993
  br i1 %127, label %139, label %128, !dbg !994

128:                                              ; preds = %124
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 604, !dbg !995
  %130 = load float, ptr addrspace(271) %129, align 4, !dbg !997
  %131 = fadd float %130, -1.000000e+00, !dbg !998
  store float %131, ptr addrspace(271) %129, align 4, !dbg !999
  %132 = fcmp ugt float %131, 0.000000e+00, !dbg !1000
  br i1 %132, label %139, label %133, !dbg !1002

133:                                              ; preds = %128
  %134 = and i32 %125, -9, !dbg !1003
  store i32 %134, ptr addrspace(271) %17, align 8, !dbg !1005
  %135 = and i32 %125, 32, !dbg !1006
  %136 = icmp eq i32 %135, 0, !dbg !1008
  br i1 %136, label %137, label %139, !dbg !1009

137:                                              ; preds = %133
  %138 = or i32 %134, 4, !dbg !1010
  store i32 %138, ptr addrspace(271) %17, align 8, !dbg !1012
  br label %139, !dbg !1013

139:                                              ; preds = %128, %137, %133, %124
  %140 = phi i32 [ %125, %128 ], [ %138, %137 ], [ %134, %133 ], [ %125, %124 ], !dbg !1014
  %141 = and i32 %140, 4, !dbg !1016
  %142 = icmp eq i32 %141, 0, !dbg !1017
  br i1 %142, label %150, label %143, !dbg !1018

143:                                              ; preds = %139
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 924, !dbg !1019
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !1019
  %146 = icmp eq ptr addrspace(271) %145, null, !dbg !1020
  br i1 %146, label %147, label %150, !dbg !1021

147:                                              ; preds = %143
  %148 = and i32 %140, -4, !dbg !1022
  %149 = or disjoint i32 %148, 2, !dbg !1024
  store i32 %149, ptr addrspace(271) %17, align 8, !dbg !1025
  br label %150, !dbg !1026

150:                                              ; preds = %147, %143, %139
  %151 = phi i32 [ %149, %147 ], [ %140, %143 ], [ %140, %139 ], !dbg !1027
  %152 = and i32 %151, 18, !dbg !1029
  %153 = icmp eq i32 %152, 0, !dbg !1029
  br i1 %153, label %155, label %154, !dbg !1029

154:                                              ; preds = %150
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #7, !dbg !1030
  br label %155, !dbg !1032

155:                                              ; preds = %150, %14, %154, %1
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 920, !dbg !1033
  %157 = load i32, ptr addrspace(271) %156, align 8, !dbg !1033
  %158 = and i32 %157, 18, !dbg !1035
  %159 = icmp eq i32 %158, 0, !dbg !1035
  br i1 %159, label %160, label %162, !dbg !1035

160:                                              ; preds = %155
  %161 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1036
  tail call void @EftLink_BuildTex(ptr noundef %161) #7, !dbg !1040
  br label %162, !dbg !1041

162:                                              ; preds = %160, %155
  ret void, !dbg !1042
}

; Function Attrs: noimplicitfloat
declare !dbg !1043 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_UpdateGrow(ptr noundef captures(none) %0) local_unnamed_addr #6 !dbg !904 {
    #dbg_value(ptr %0, !903, !DIExpression(), !1046)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1047
  %3 = load ptr addrspace(271), ptr %2, align 16, !dbg !1048
    #dbg_value(ptr addrspace(271) %3, !906, !DIExpression(), !1046)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 872, !dbg !1049
  %5 = load float, ptr %4, align 8, !dbg !1049
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !1050
  %7 = load float, ptr %6, align 4, !dbg !1050
  %8 = fdiv float %5, %7, !dbg !1051
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 368, !dbg !1052
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !1052
  %11 = fcmp olt float %8, %10, !dbg !1053
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 880, !dbg !1054
  %13 = load float, ptr %12, align 16, !dbg !1054
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 892, !dbg !1054
  %15 = select i1 %11, i64 884, i64 888
  %16 = select i1 %11, i64 896, i64 900
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 %15, !dbg !1054
  %18 = load float, ptr %17, align 4, !dbg !1054
  %19 = fadd float %18, %13, !dbg !1054
  store float %19, ptr %12, align 16, !dbg !1054
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 %16, !dbg !1054
  %21 = load float, ptr %20, align 4, !dbg !1054
  %22 = load float, ptr %14, align 4, !dbg !1054
  %23 = fadd float %21, %22, !dbg !1054
  store float %23, ptr %14, align 4, !dbg !1054
  %24 = fadd float %5, 1.000000e+00, !dbg !1055
  store float %24, ptr %4, align 8, !dbg !1056
  %25 = fcmp ugt float %7, %24, !dbg !1057
  br i1 %25, label %30, label %26, !dbg !1058

26:                                               ; preds = %1
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 920, !dbg !1059
  %28 = load i32, ptr %27, align 8, !dbg !1060
  %29 = and i32 %28, -8193, !dbg !1061
  store i32 %29, ptr %27, align 8, !dbg !1062
  br label %30, !dbg !1063

30:                                               ; preds = %26, %1
  ret void, !dbg !1064
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_UpdateKeys(ptr noundef initializes((256, 264), (272, 280), (288, 296), (304, 308), (312, 316), (320, 324), (328, 332), (336, 340), (344, 348), (352, 356), (360, 364), (368, 372), (376, 380), (384, 388), (392, 396), (400, 404), (408, 412), (416, 420), (424, 428), (432, 436), (440, 444), (448, 452), (456, 468), (480, 492), (504, 508), (512, 516), (520, 524), (528, 532), (536, 544), (552, 556)) %0) local_unnamed_addr #0 !dbg !1065 {
  %2 = alloca %union.EftVVec, align 16, !DIAssignID !1074
    #dbg_assign(i1 poison, !1068, !DIExpression(), !1074, ptr %2, !DIExpression(), !1075)
    #dbg_value(ptr %0, !1067, !DIExpression(), !1075)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !1076
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1077
  %4 = load ptr addrspace(271), ptr %3, align 16, !dbg !1078
    #dbg_value(ptr addrspace(271) %4, !1070, !DIExpression(), !1075)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1079
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1080
    #dbg_value(ptr addrspace(271) %6, !1071, !DIExpression(), !1075)
    #dbg_value(ptr addrspace(271) poison, !1073, !DIExpression(), !1075)
  %7 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #7, !dbg !1081
    #dbg_value(i32 0, !1069, !DIExpression(), !1075)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 920, !dbg !1082
  %9 = load i32, ptr %8, align 8, !dbg !1082
  %10 = and i32 %9, 32768, !dbg !1084
  %11 = icmp eq i32 %10, 0, !dbg !1085
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !1086
  %13 = load float, ptr %12, align 16, !dbg !1086
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !1086
  %15 = load float, ptr %14, align 4, !dbg !1086
  br i1 %11, label %16, label %18, !dbg !1087

16:                                               ; preds = %1
  %17 = fdiv float %13, %15, !dbg !1088
    #dbg_value(float %17, !1072, !DIExpression(), !1075)
  br label %24, !dbg !1090

18:                                               ; preds = %1
    #dbg_value(i32 1, !1069, !DIExpression(), !1075)
  %19 = fsub float %13, %15, !dbg !1091
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 560, !dbg !1093
  %21 = load float, ptr %20, align 16, !dbg !1093
  %22 = fsub float %21, %15, !dbg !1094
  %23 = fdiv float %19, %22, !dbg !1095
    #dbg_value(float %23, !1072, !DIExpression(), !1075)
  br label %24

24:                                               ; preds = %18, %16
  %25 = phi float [ %23, %18 ], [ %17, %16 ], !dbg !1086
  %26 = phi i32 [ 1, %18 ], [ 0, %16 ], !dbg !1075
    #dbg_value(i64 poison, !1069, !DIExpression(), !1075)
    #dbg_value(float %25, !1072, !DIExpression(), !1075)
  %27 = getelementptr inbounds nuw float, ptr addrspace(271) %4, i32 %26, !dbg !1096
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !1096
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 328, !dbg !1097
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 332, !dbg !1098
  %31 = load float, ptr %30, align 4, !dbg !1098
  %32 = fmul float %25, %31, !dbg !1099
  %33 = fadd float %28, %32, !dbg !1100
  store float %33, ptr %29, align 8, !dbg !1101
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1102
  %35 = getelementptr inbounds nuw float, ptr addrspace(271) %34, i32 %26, !dbg !1103
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !1103
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !1104
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 340, !dbg !1105
  %39 = load float, ptr %38, align 4, !dbg !1105
  %40 = fmul float %25, %39, !dbg !1106
  %41 = fadd float %36, %40, !dbg !1107
  store float %41, ptr %37, align 8, !dbg !1108
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !1109
  %43 = getelementptr inbounds nuw float, ptr addrspace(271) %42, i32 %26, !dbg !1110
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !1110
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 344, !dbg !1111
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 348, !dbg !1112
  %47 = load float, ptr %46, align 4, !dbg !1112
  %48 = fmul float %25, %47, !dbg !1113
  %49 = fadd float %44, %48, !dbg !1114
  store float %49, ptr %45, align 8, !dbg !1115
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1116
  %51 = getelementptr inbounds nuw float, ptr addrspace(271) %50, i32 %26, !dbg !1117
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !1117
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 352, !dbg !1118
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !1119
  %55 = load float, ptr %54, align 4, !dbg !1119
  %56 = fmul float %25, %55, !dbg !1120
  %57 = fadd float %52, %56, !dbg !1121
  store float %57, ptr %53, align 8, !dbg !1122
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !1123
  %59 = getelementptr inbounds nuw float, ptr addrspace(271) %58, i32 %26, !dbg !1124
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !1124
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 360, !dbg !1125
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 364, !dbg !1126
  %63 = load float, ptr %62, align 4, !dbg !1126
  %64 = fmul float %25, %63, !dbg !1127
  %65 = fadd float %60, %64, !dbg !1128
  store float %65, ptr %61, align 8, !dbg !1129
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 60, !dbg !1130
  %67 = getelementptr inbounds nuw float, ptr addrspace(271) %66, i32 %26, !dbg !1131
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !1131
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 368, !dbg !1132
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 372, !dbg !1133
  %71 = load float, ptr %70, align 4, !dbg !1133
  %72 = fmul float %25, %71, !dbg !1134
  %73 = fadd float %68, %72, !dbg !1135
  store float %73, ptr %69, align 8, !dbg !1136
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !1137
  %75 = getelementptr inbounds nuw float, ptr addrspace(271) %74, i32 %26, !dbg !1138
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !1138
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 376, !dbg !1139
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 380, !dbg !1140
  %79 = load float, ptr %78, align 4, !dbg !1140
  %80 = fmul float %25, %79, !dbg !1141
  %81 = fadd float %76, %80, !dbg !1142
  store float %81, ptr %77, align 8, !dbg !1143
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !1144
  %83 = getelementptr inbounds nuw float, ptr addrspace(271) %82, i32 %26, !dbg !1145
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !1145
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !1146
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 388, !dbg !1147
  %87 = load float, ptr %86, align 4, !dbg !1147
  %88 = fmul float %25, %87, !dbg !1148
  %89 = fadd float %84, %88, !dbg !1149
  store float %89, ptr %85, align 8, !dbg !1150
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !1151
  %91 = getelementptr inbounds nuw float, ptr addrspace(271) %90, i32 %26, !dbg !1152
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !1152
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 392, !dbg !1153
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 396, !dbg !1154
  %95 = load float, ptr %94, align 4, !dbg !1154
  %96 = fmul float %25, %95, !dbg !1155
  %97 = fadd float %92, %96, !dbg !1156
  store float %97, ptr %93, align 8, !dbg !1157
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !1158
  %99 = getelementptr inbounds nuw float, ptr addrspace(271) %98, i32 %26, !dbg !1159
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !1159
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 400, !dbg !1160
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 404, !dbg !1161
  %103 = load float, ptr %102, align 4, !dbg !1161
  %104 = fmul float %25, %103, !dbg !1162
  %105 = fadd float %100, %104, !dbg !1163
  store float %105, ptr %101, align 8, !dbg !1164
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !1165
  %107 = getelementptr inbounds nuw float, ptr addrspace(271) %106, i32 %26, !dbg !1166
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !1166
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 408, !dbg !1167
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 412, !dbg !1168
  %111 = load float, ptr %110, align 4, !dbg !1168
  %112 = fmul float %25, %111, !dbg !1169
  %113 = fadd float %108, %112, !dbg !1170
  store float %113, ptr %109, align 8, !dbg !1171
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !1172
  %115 = getelementptr inbounds nuw float, ptr addrspace(271) %114, i32 %26, !dbg !1173
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !1173
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 416, !dbg !1174
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 420, !dbg !1175
  %119 = load float, ptr %118, align 4, !dbg !1175
  %120 = fmul float %25, %119, !dbg !1176
  %121 = fadd float %116, %120, !dbg !1177
  store float %121, ptr %117, align 8, !dbg !1178
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !1179
  %123 = getelementptr inbounds nuw float, ptr addrspace(271) %122, i32 %26, !dbg !1180
  %124 = load float, ptr addrspace(271) %123, align 4, !dbg !1180
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 424, !dbg !1181
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 428, !dbg !1182
  %127 = load float, ptr %126, align 4, !dbg !1182
  %128 = fmul float %25, %127, !dbg !1183
  %129 = fadd float %124, %128, !dbg !1184
  store float %129, ptr %125, align 8, !dbg !1185
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 156, !dbg !1186
  %131 = getelementptr inbounds nuw float, ptr addrspace(271) %130, i32 %26, !dbg !1187
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !1187
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 432, !dbg !1188
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 436, !dbg !1189
  %135 = load float, ptr %134, align 4, !dbg !1189
  %136 = fmul float %25, %135, !dbg !1190
  %137 = fadd float %132, %136, !dbg !1191
  store float %137, ptr %133, align 8, !dbg !1192
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168, !dbg !1193
  %139 = getelementptr inbounds nuw float, ptr addrspace(271) %138, i32 %26, !dbg !1194
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !1194
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 440, !dbg !1195
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 444, !dbg !1196
  %143 = load float, ptr %142, align 4, !dbg !1196
  %144 = fmul float %25, %143, !dbg !1197
  %145 = fadd float %140, %144, !dbg !1198
  store float %145, ptr %141, align 8, !dbg !1199
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !1200
  %147 = getelementptr inbounds nuw float, ptr addrspace(271) %146, i32 %26, !dbg !1201
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !1201
  %149 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !1202
  %150 = getelementptr inbounds nuw i8, ptr %0, i64 452, !dbg !1203
  %151 = load float, ptr %150, align 4, !dbg !1203
  %152 = fmul float %25, %151, !dbg !1204
  %153 = fadd float %148, %152, !dbg !1205
  store float %153, ptr %149, align 8, !dbg !1206
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !1207
  %155 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %154, i32 %26, !dbg !1208
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !1208
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 456, !dbg !1209
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 468, !dbg !1210
  %159 = load float, ptr %158, align 4, !dbg !1210
  %160 = fmul float %25, %159, !dbg !1211
  %161 = fadd float %156, %160, !dbg !1212
  store float %161, ptr %157, align 8, !dbg !1213
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 4, !dbg !1214
  %163 = load float, ptr addrspace(271) %162, align 4, !dbg !1214
  %164 = getelementptr inbounds nuw i8, ptr %0, i64 472, !dbg !1215
  %165 = load float, ptr %164, align 8, !dbg !1215
  %166 = fmul float %25, %165, !dbg !1216
  %167 = fadd float %163, %166, !dbg !1217
  %168 = getelementptr inbounds nuw i8, ptr %0, i64 460, !dbg !1218
  store float %167, ptr %168, align 4, !dbg !1219
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 8, !dbg !1220
  %170 = load float, ptr addrspace(271) %169, align 4, !dbg !1220
  %171 = getelementptr inbounds nuw i8, ptr %0, i64 476, !dbg !1221
  %172 = load float, ptr %171, align 4, !dbg !1221
  %173 = fmul float %25, %172, !dbg !1222
  %174 = fadd float %170, %173, !dbg !1223
  %175 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1224
  store float %174, ptr %175, align 8, !dbg !1225
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !1226
  %177 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %176, i32 %26, !dbg !1227
  %178 = load float, ptr addrspace(271) %177, align 4, !dbg !1227
  %179 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !1228
  %180 = getelementptr inbounds nuw i8, ptr %0, i64 492, !dbg !1229
  %181 = load float, ptr %180, align 4, !dbg !1229
  %182 = fmul float %25, %181, !dbg !1230
  %183 = fadd float %178, %182, !dbg !1231
  store float %183, ptr %179, align 16, !dbg !1232
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 4, !dbg !1233
  %185 = load float, ptr addrspace(271) %184, align 4, !dbg !1233
  %186 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !1234
  %187 = load float, ptr %186, align 16, !dbg !1234
  %188 = fmul float %25, %187, !dbg !1235
  %189 = fadd float %185, %188, !dbg !1236
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 484, !dbg !1237
  store float %189, ptr %190, align 4, !dbg !1238
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 8, !dbg !1239
  %192 = load float, ptr addrspace(271) %191, align 4, !dbg !1239
  %193 = getelementptr inbounds nuw i8, ptr %0, i64 500, !dbg !1240
  %194 = load float, ptr %193, align 4, !dbg !1240
  %195 = fmul float %25, %194, !dbg !1241
  %196 = fadd float %192, %195, !dbg !1242
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 488, !dbg !1243
  store float %196, ptr %197, align 8, !dbg !1244
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !1245
  %199 = getelementptr inbounds nuw float, ptr addrspace(271) %198, i32 %26, !dbg !1246
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !1246
  %201 = getelementptr inbounds nuw i8, ptr %0, i64 504, !dbg !1247
  %202 = getelementptr inbounds nuw i8, ptr %0, i64 508, !dbg !1248
  %203 = load float, ptr %202, align 4, !dbg !1248
  %204 = fmul float %25, %203, !dbg !1249
  %205 = fadd float %200, %204, !dbg !1250
  store float %205, ptr %201, align 8, !dbg !1251
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !1252
  %207 = getelementptr inbounds nuw float, ptr addrspace(271) %206, i32 %26, !dbg !1253
  %208 = load float, ptr addrspace(271) %207, align 4, !dbg !1253
  %209 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !1254
  %210 = getelementptr inbounds nuw i8, ptr %0, i64 516, !dbg !1255
  %211 = load float, ptr %210, align 4, !dbg !1255
  %212 = fmul float %25, %211, !dbg !1256
  %213 = fadd float %208, %212, !dbg !1257
  store float %213, ptr %209, align 16, !dbg !1258
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !1259
  %215 = getelementptr inbounds nuw float, ptr addrspace(271) %214, i32 %26, !dbg !1260
  %216 = load float, ptr addrspace(271) %215, align 4, !dbg !1260
  %217 = getelementptr inbounds nuw i8, ptr %0, i64 520, !dbg !1261
  %218 = getelementptr inbounds nuw i8, ptr %0, i64 524, !dbg !1262
  %219 = load float, ptr %218, align 4, !dbg !1262
  %220 = fmul float %25, %219, !dbg !1263
  %221 = fadd float %216, %220, !dbg !1264
  store float %221, ptr %217, align 8, !dbg !1265
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 300, !dbg !1266
  %223 = getelementptr inbounds nuw float, ptr addrspace(271) %222, i32 %26, !dbg !1267
  %224 = load float, ptr addrspace(271) %223, align 4, !dbg !1267
  %225 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !1268
  %226 = getelementptr inbounds nuw i8, ptr %0, i64 532, !dbg !1269
  %227 = load float, ptr %226, align 4, !dbg !1269
  %228 = fmul float %25, %227, !dbg !1270
  %229 = fadd float %224, %228, !dbg !1271
  store float %229, ptr %225, align 16, !dbg !1272
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !1273
  %231 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %230, i32 %26, !dbg !1274
  %232 = load float, ptr addrspace(271) %231, align 4, !dbg !1274
  %233 = getelementptr inbounds nuw i8, ptr %0, i64 536, !dbg !1275
  %234 = getelementptr inbounds nuw i8, ptr %0, i64 544, !dbg !1276
  %235 = load float, ptr %234, align 16, !dbg !1277
  %236 = fmul float %25, %235, !dbg !1278
  %237 = fadd float %232, %236, !dbg !1279
  store float %237, ptr %233, align 8, !dbg !1280
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 4, !dbg !1281
  %239 = load float, ptr addrspace(271) %238, align 4, !dbg !1281
  %240 = getelementptr inbounds nuw i8, ptr %0, i64 548, !dbg !1282
  %241 = load float, ptr %240, align 4, !dbg !1282
  %242 = fmul float %25, %241, !dbg !1283
  %243 = fadd float %239, %242, !dbg !1284
  %244 = getelementptr inbounds nuw i8, ptr %0, i64 540, !dbg !1285
  store float %243, ptr %244, align 4, !dbg !1286
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 336, !dbg !1287
  %246 = getelementptr inbounds nuw float, ptr addrspace(271) %245, i32 %26, !dbg !1288
  %247 = load float, ptr addrspace(271) %246, align 4, !dbg !1288
  %248 = getelementptr inbounds nuw i8, ptr %0, i64 552, !dbg !1289
  %249 = getelementptr inbounds nuw i8, ptr %0, i64 556, !dbg !1290
  %250 = load float, ptr %249, align 4, !dbg !1290
  %251 = fmul float %25, %250, !dbg !1291
  %252 = fadd float %247, %251, !dbg !1292
  store float %252, ptr %248, align 8, !dbg !1293
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192, !dbg !1294
  %254 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %253, i32 %26, !dbg !1295
  %255 = load float, ptr addrspace(271) %254, align 8, !dbg !1295
  %256 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !1296
  %257 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !1297
  %258 = load float, ptr %257, align 8, !dbg !1298
  %259 = fmul float %25, %258, !dbg !1299
  %260 = fadd float %255, %259, !dbg !1300
  store float %260, ptr %256, align 16, !dbg !1301
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 4, !dbg !1302
  %262 = load float, ptr addrspace(271) %261, align 4, !dbg !1302
  %263 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1303
  %264 = load float, ptr %263, align 4, !dbg !1303
  %265 = fmul float %25, %264, !dbg !1304
  %266 = fadd float %262, %265, !dbg !1305
  %267 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !1306
  store float %266, ptr %267, align 4, !dbg !1307
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 216, !dbg !1308
  %269 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %268, i32 %26, !dbg !1309
  %270 = load float, ptr addrspace(271) %269, align 8, !dbg !1309
  %271 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !1310
  %272 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !1310
  %273 = load float, ptr %272, align 8, !dbg !1311
  %274 = fmul float %25, %273, !dbg !1312
  %275 = fadd float %270, %274, !dbg !1313
  store float %275, ptr %271, align 16, !dbg !1314
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 4, !dbg !1315
  %277 = load float, ptr addrspace(271) %276, align 4, !dbg !1315
  %278 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !1316
  %279 = load float, ptr %278, align 4, !dbg !1316
  %280 = fmul float %25, %279, !dbg !1317
  %281 = fadd float %277, %280, !dbg !1318
  %282 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1319
  store float %281, ptr %282, align 4, !dbg !1320
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 240, !dbg !1321
  %284 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %283, i32 %26, !dbg !1322
  %285 = load float, ptr addrspace(271) %284, align 8, !dbg !1322
  %286 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !1323
  %287 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !1323
  %288 = load float, ptr %287, align 8, !dbg !1324
  %289 = fmul float %25, %288, !dbg !1325
  %290 = fadd float %285, %289, !dbg !1326
  store float %290, ptr %286, align 16, !dbg !1327
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 4, !dbg !1328
  %292 = load float, ptr addrspace(271) %291, align 4, !dbg !1328
  %293 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !1329
  %294 = load float, ptr %293, align 4, !dbg !1329
  %295 = fmul float %25, %294, !dbg !1330
  %296 = fadd float %292, %295, !dbg !1331
  %297 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !1332
  store float %296, ptr %297, align 4, !dbg !1333
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 264, !dbg !1334
  %299 = getelementptr inbounds nuw float, ptr addrspace(271) %298, i32 %26, !dbg !1335
  %300 = load float, ptr addrspace(271) %299, align 4, !dbg !1335
  %301 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !1336
  %302 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !1337
  %303 = load float, ptr %302, align 4, !dbg !1337
  %304 = fmul float %25, %303, !dbg !1338
  %305 = fadd float %300, %304, !dbg !1339
  store float %305, ptr %301, align 16, !dbg !1340
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 276, !dbg !1341
  %307 = getelementptr inbounds nuw float, ptr addrspace(271) %306, i32 %26, !dbg !1342
  %308 = load float, ptr addrspace(271) %307, align 4, !dbg !1342
  %309 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !1343
  %310 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !1344
  %311 = load float, ptr %310, align 4, !dbg !1344
  %312 = fmul float %25, %311, !dbg !1345
  %313 = fadd float %308, %312, !dbg !1346
  store float %313, ptr %309, align 8, !dbg !1347
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 288, !dbg !1348
  %315 = getelementptr inbounds nuw float, ptr addrspace(271) %314, i32 %26, !dbg !1349
  %316 = load float, ptr addrspace(271) %315, align 4, !dbg !1349
  %317 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !1350
  %318 = getelementptr inbounds nuw i8, ptr %0, i64 324, !dbg !1351
  %319 = load float, ptr %318, align 4, !dbg !1351
  %320 = fmul float %25, %319, !dbg !1352
  %321 = fadd float %316, %320, !dbg !1353
  store float %321, ptr %317, align 16, !dbg !1354
  %322 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1355
  %323 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1356
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %323, float noundef %25) #7, !dbg !1357
  %324 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %6, i32 %26, !dbg !1358
  %325 = addrspacecast ptr addrspace(271) %324 to ptr, !dbg !1359
  call void @Vec4_Add(ptr noundef nonnull %322, ptr noundef %325, ptr noundef nonnull %2) #7, !dbg !1360
  %326 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1361
  %327 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1361
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %327, float noundef %25) #7, !dbg !1362
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !1363
  %329 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %328, i32 %26, !dbg !1364
  %330 = addrspacecast ptr addrspace(271) %329 to ptr, !dbg !1365
  call void @Vec4_Add(ptr noundef nonnull %326, ptr noundef %330, ptr noundef nonnull %2) #7, !dbg !1366
  %331 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1367
  %332 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1367
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %332, float noundef %25) #7, !dbg !1368
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !1369
  %334 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %333, i32 %26, !dbg !1370
  %335 = addrspacecast ptr addrspace(271) %334 to ptr, !dbg !1371
  call void @Vec4_Add(ptr noundef nonnull %331, ptr noundef %335, ptr noundef nonnull %2) #7, !dbg !1372
  %336 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1373
  %337 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !1373
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %337, float noundef %25) #7, !dbg !1374
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !1375
  %339 = getelementptr inbounds nuw %union.EftVVec, ptr addrspace(271) %338, i32 %26, !dbg !1376
  %340 = addrspacecast ptr addrspace(271) %339 to ptr, !dbg !1377
  call void @Vec4_Add(ptr noundef nonnull %336, ptr noundef %340, ptr noundef nonnull %2) #7, !dbg !1378
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !1379
  ret void, !dbg !1380
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_Place(ptr noundef %0) local_unnamed_addr #0 !dbg !1381 {
  %2 = alloca %union.EftVVecU, align 16, !DIAssignID !1414
    #dbg_assign(i1 poison, !1386, !DIExpression(), !1414, ptr %2, !DIExpression(), !1415)
  %3 = alloca %union.EftVVecU, align 4, !DIAssignID !1416
    #dbg_assign(i1 poison, !1398, !DIExpression(), !1416, ptr %3, !DIExpression(), !1415)
  %4 = alloca %union.EftVVec, align 16
    #dbg_value(ptr %0, !1383, !DIExpression(), !1415)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !1417
    #dbg_value(ptr addrspace(271) poison, !1384, !DIExpression(), !1415)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1418
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1419
    #dbg_value(ptr addrspace(271) %7, !1385, !DIExpression(), !1415)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !1420
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull align 4 dereferenceable(16) @__const.EftLink_Place.off, i64 16, i1 false), !dbg !1421, !DIAssignID !1422
    #dbg_assign(i1 poison, !1386, !DIExpression(), !1422, ptr %2, !DIExpression(), !1415)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !1423
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) @__const.EftLink_Place.off, i64 16, i1 false), !dbg !1424, !DIAssignID !1425
    #dbg_assign(i1 poison, !1398, !DIExpression(), !1425, ptr %3, !DIExpression(), !1415)
    #dbg_value(float 0.000000e+00, !1401, !DIExpression(), !1415)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1426
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1427
  tail call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef nonnull %8, ptr noundef nonnull %9) #7, !dbg !1428
  %10 = tail call float @Vec3_Length(ptr noundef nonnull %5) #7, !dbg !1429
    #dbg_value(float %10, !1400, !DIExpression(), !1415)
  %11 = fcmp ogt float %10, 0.000000e+00, !dbg !1430
  br i1 %11, label %12, label %85, !dbg !1431

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 892, !dbg !1432
  %14 = load float, ptr %13, align 4, !dbg !1432
  %15 = fdiv float %10, %14, !dbg !1433
    #dbg_value(float %15, !1401, !DIExpression(), !1415)
  tail call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #7, !dbg !1434
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !1435
  %17 = load float, ptr %16, align 4, !dbg !1435
  %18 = fcmp ogt float %17, 1.000000e+00, !dbg !1436
  br i1 %18, label %23, label %19, !dbg !1437

19:                                               ; preds = %12
  %20 = fcmp olt float %17, -1.000000e+00, !dbg !1438
  br i1 %20, label %23, label %21, !dbg !1439

21:                                               ; preds = %19
  %22 = fneg float %17, !dbg !1440
  br label %23, !dbg !1441

23:                                               ; preds = %21, %19, %12
  %24 = phi float [ -1.000000e+00, %12 ], [ %22, %21 ], [ 1.000000e+00, %19 ], !dbg !1442
    #dbg_value(float %24, !1402, !DIExpression(), !1415)
  %25 = tail call float @Port_asinf(float noundef %24) #7, !dbg !1443
  %26 = tail call float @EftMath_WrapAngle(float noundef %25) #7, !dbg !1444
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 904, !dbg !1445
  store float %26, ptr %27, align 8, !dbg !1446
  %28 = load float, ptr %5, align 16, !dbg !1447
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !1448
  %30 = load float, ptr %29, align 8, !dbg !1448
  %31 = tail call float @Port_atan2f(float noundef %28, float noundef %30) #7, !dbg !1449
  %32 = tail call float @EftMath_WrapAngle(float noundef %31) #7, !dbg !1450
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !1451
  store float %32, ptr %33, align 4, !dbg !1452
    #dbg_value(ptr addrspace(271) poison, !1399, !DIExpression(), !1415)
    #dbg_value(i32 0, !1404, !DIExpression(), !1415)
  %34 = fptosi float %15 to i32
  %35 = icmp sgt i32 %34, 0, !dbg !1453
  br i1 %35, label %36, label %85, !dbg !1454

36:                                               ; preds = %23
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 924, !dbg !1455
  %38 = load ptr addrspace(271), ptr %37, align 4, !dbg !1456
    #dbg_value(ptr addrspace(271) %38, !1399, !DIExpression(), !1415)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16
  %40 = addrspacecast ptr addrspace(271) %39 to ptr
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 416
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 424
  %43 = addrspacecast ptr %2 to ptr addrspace(271)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 392
  br label %45, !dbg !1454

45:                                               ; preds = %36, %81
  %46 = phi ptr addrspace(271) [ %38, %36 ], [ %82, %81 ]
  %47 = phi i32 [ 0, %36 ], [ %83, %81 ]
    #dbg_value(ptr addrspace(271) %46, !1399, !DIExpression(), !1415)
    #dbg_value(i32 %47, !1404, !DIExpression(), !1415)
  %48 = uitofp nneg i32 %47 to float, !dbg !1457
    #dbg_value(float %48, !1403, !DIExpression(), !1415)
  %49 = fdiv float %48, %15, !dbg !1458
  %50 = fmul float %10, %49, !dbg !1459
  call void @Vec3_ScaleAdd(ptr noundef nonnull %2, ptr noundef nonnull %5, ptr noundef nonnull %40, float noundef %50) #7, !dbg !1460
  %51 = load float, ptr %41, align 8, !dbg !1461
  %52 = load float, ptr %42, align 8, !dbg !1462
  %53 = call float @Rand_FloatRange(float noundef %51, float noundef %52) #7, !dbg !1463
    #dbg_value(float %53, !1405, !DIExpression(), !1464)
    #dbg_value(ptr %5, !1411, !DIExpression(), !1464)
    #dbg_value(ptr addrspace(271) poison, !1413, !DIExpression(), !1464)
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef nonnull %5, float noundef %53) #7, !dbg !1465
  call void @Vec3_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !1466
  %54 = icmp eq ptr addrspace(271) %46, null, !dbg !1467
  br i1 %54, label %55, label %59, !dbg !1469

55:                                               ; preds = %45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !1470
  %p32fix.2 = addrspacecast ptr addrspace(271) %43 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef align 4 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !1472
  %56 = call ptr @EftLink_NewNode(ptr noundef nonnull %0, ptr dead_on_return noundef nonnull %4, float noundef %48) #7, !dbg !1473
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !1470
  %57 = addrspacecast ptr %56 to ptr addrspace(271), !dbg !1474
    #dbg_value(ptr addrspace(271) %57, !1399, !DIExpression(), !1415)
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !1475
  br i1 %58, label %81, label %59, !dbg !1477

59:                                               ; preds = %55, %45
  %60 = phi ptr addrspace(271) [ %57, %55 ], [ %46, %45 ], !dbg !1478
    #dbg_value(ptr addrspace(271) %60, !1399, !DIExpression(), !1415)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 320, !dbg !1479
  %62 = load i32, ptr addrspace(271) %61, align 16, !dbg !1479
  %63 = and i32 %62, 1, !dbg !1481
  %64 = icmp eq i32 %63, 0, !dbg !1482
  br i1 %64, label %65, label %76, !dbg !1483

65:                                               ; preds = %59
  %66 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1484
  call void @EftLink_InitNode(ptr noundef %66, ptr noundef nonnull %0) #7, !dbg !1486
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 96, !dbg !1487
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1488
  call void @Vec4_Copy(ptr noundef %68, ptr noundef nonnull %2) #7, !dbg !1489
  %69 = load float, ptr %44, align 8, !dbg !1490
  %70 = fmul float %69, 0x401921FB40000000, !dbg !1491
  %71 = fmul float %70, %48, !dbg !1492
  %72 = call float @EftMath_WrapAngle(float noundef %71) #7, !dbg !1493
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 216, !dbg !1494
  store float %72, ptr addrspace(271) %73, align 8, !dbg !1495
  %74 = load i32, ptr addrspace(271) %61, align 16, !dbg !1496
  %75 = or i32 %74, 1, !dbg !1497
  br label %76, !dbg !1498

76:                                               ; preds = %65, %59
  %77 = phi i32 [ %75, %65 ], [ %62, %59 ], !dbg !1499
  %78 = or i32 %77, 1024, !dbg !1500
  store i32 %78, ptr addrspace(271) %61, align 16, !dbg !1501
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 324, !dbg !1502
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !1503
    #dbg_value(ptr addrspace(271) %80, !1399, !DIExpression(), !1415)
  br label %81, !dbg !1504

81:                                               ; preds = %55, %76
  %82 = phi ptr addrspace(271) [ null, %55 ], [ %80, %76 ], !dbg !1505
    #dbg_value(ptr addrspace(271) %82, !1399, !DIExpression(), !1415)
  %83 = add nuw nsw i32 %47, 1, !dbg !1506
    #dbg_value(i32 %83, !1404, !DIExpression(), !1415)
  %84 = icmp eq i32 %83, %34, !dbg !1507
  br i1 %84, label %85, label %45, !dbg !1508, !llvm.loop !1509

85:                                               ; preds = %81, %23, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !1512
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !1512
  ret void, !dbg !1513
}

; Function Attrs: noimplicitfloat
declare !dbg !1514 dso_local void @EftLink_StepNodes(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1517 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1518 dso_local void @EftLink_BuildTex(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftLink_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !1519 {
    #dbg_value(ptr %0, !1521, !DIExpression(), !1522)
  ret void, !dbg !1523
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1524 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !1549
    #dbg_assign(i1 poison, !1529, !DIExpression(), !1549, ptr %2, !DIExpression(), !1550)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1551
    #dbg_assign(i1 poison, !1537, !DIExpression(), !1551, ptr %3, !DIExpression(), !1550)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1552
    #dbg_assign(i1 poison, !1545, !DIExpression(), !1552, ptr %4, !DIExpression(), !1550)
  %5 = alloca %union.EftVVec, align 16
  %6 = alloca %union.EftVVec, align 16
  %7 = alloca %union.EftVVec, align 16
  %8 = alloca %union.EftVVec, align 16
  %9 = alloca %union.EftVVec, align 16
  %10 = alloca %union.EftVVec, align 16
    #dbg_value(ptr %0, !1526, !DIExpression(), !1550)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1553
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !1554
    #dbg_value(ptr addrspace(271) %12, !1527, !DIExpression(), !1550)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !1555
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 16, !dbg !1556
    #dbg_value(ptr addrspace(271) %14, !1528, !DIExpression(), !1550)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !1557
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %2, i8 0, i64 64, i1 false), !dbg !1558, !DIAssignID !1559
    #dbg_assign(i8 0, !1529, !DIExpression(), !1559, ptr %2, !DIExpression(), !1550)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !1560
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) @__const.EftLink_Draw.out, i64 16, i1 false), !dbg !1561, !DIAssignID !1562
    #dbg_assign(i1 poison, !1537, !DIExpression(), !1562, ptr %3, !DIExpression(), !1550)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !1563
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %4, ptr noundef nonnull align 4 dereferenceable(16) @__const.EftLink_Draw.out, i64 16, i1 false), !dbg !1564, !DIAssignID !1565
    #dbg_assign(i1 poison, !1545, !DIExpression(), !1565, ptr %4, !DIExpression(), !1550)
  %15 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !1566
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 67232, !dbg !1567
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1568
  call void @Mtx_Copy(ptr noundef nonnull %2, ptr noundef %17) #7, !dbg !1569
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 904, !dbg !1570
  %19 = load float, ptr addrspace(271) %18, align 8, !dbg !1570
  call void @Mtx_RotateX(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %19) #7, !dbg !1571
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 908, !dbg !1572
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !1572
  call void @Mtx_RotateY(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %21) #7, !dbg !1573
  call void @Vu0Cur_Push() #7, !dbg !1574
  %22 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1575
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 320, !dbg !1576
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1577
  call void @Vu0Cur_LoadMtx(ptr noundef %24) #7, !dbg !1578
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 924, !dbg !1579
    #dbg_value(ptr addrspace(271) poison, !1546, !DIExpression(), !1550)
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !1580
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !1581
  br i1 %27, label %156, label %28, !dbg !1583

28:                                               ; preds = %1
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 416
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 880
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 415
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 920
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 104
  br label %36, !dbg !1583

36:                                               ; preds = %28, %152
  %37 = phi ptr addrspace(271) [ %26, %28 ], [ %154, %152 ]
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 320, !dbg !1584
  %39 = load i32, ptr addrspace(271) %38, align 16, !dbg !1584
  %40 = and i32 %39, 64, !dbg !1587
  %41 = icmp eq i32 %40, 0, !dbg !1588
  br i1 %41, label %152, label %42, !dbg !1589

42:                                               ; preds = %36
  %43 = load i32, ptr addrspace(271) %29, align 4, !dbg !1590
  %44 = and i32 %43, 16, !dbg !1593
  %45 = icmp eq i32 %44, 0, !dbg !1594
  br i1 %45, label %135, label %46, !dbg !1595

46:                                               ; preds = %42
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 80, !dbg !1596
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1598
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %48) #7, !dbg !1599
  %49 = load i32, ptr addrspace(271) %29, align 4, !dbg !1600
  %50 = and i32 %49, 8192, !dbg !1602
  %51 = icmp eq i32 %50, 0, !dbg !1603
  br i1 %51, label %52, label %56, !dbg !1604

52:                                               ; preds = %46
  %53 = load float, ptr addrspace(271) %30, align 16, !dbg !1605
  %54 = load float, ptr addrspace(271) %31, align 16, !dbg !1607
  %55 = fmul float %53, %54, !dbg !1608
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %55) #7, !dbg !1609
  br label %56, !dbg !1610

56:                                               ; preds = %52, %46
  call void @Mtx_MulVec4(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !1611
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 96, !dbg !1612
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1613
  call void @Vec3_Add(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef %58) #7, !dbg !1614
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 224, !dbg !1615
  %60 = load float, ptr addrspace(271) %59, align 16, !dbg !1615
  %61 = load float, ptr addrspace(271) %30, align 16, !dbg !1616
  %62 = fmul float %60, %61, !dbg !1617
  %63 = load float, ptr addrspace(271) %31, align 16, !dbg !1618
  %64 = fmul float %62, %63, !dbg !1619
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 252, !dbg !1620
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !1620
  %67 = fmul float %64, %66, !dbg !1621
  %68 = fmul float %67, 5.000000e-01, !dbg !1622
    #dbg_value(float %68, !1547, !DIExpression(), !1550)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 212, !dbg !1623
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !1623
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 216, !dbg !1624
  %72 = load float, ptr addrspace(271) %71, align 8, !dbg !1624
  %73 = fadd float %70, %72, !dbg !1625
  %74 = call float @EftMath_WrapAngle(float noundef %73) #7, !dbg !1626
    #dbg_value(float %74, !1548, !DIExpression(), !1550)
  %75 = load i32, ptr addrspace(271) %29, align 4, !dbg !1627
  %76 = and i32 %75, 4, !dbg !1629
  %77 = icmp eq i32 %76, 0, !dbg !1630
  br i1 %77, label %103, label %78, !dbg !1631

78:                                               ; preds = %56
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 128, !dbg !1632
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1634
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 64, !dbg !1635
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !1636
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 176, !dbg !1637
  %84 = load float, ptr addrspace(271) %83, align 16, !dbg !1638
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 180, !dbg !1639
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !1639
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 200, !dbg !1640
  %88 = load float, ptr addrspace(271) %87, align 8, !dbg !1640
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 204, !dbg !1641
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !1641
  %91 = load i8, ptr addrspace(271) %32, align 1, !dbg !1642
  %92 = zext i8 %91 to i32, !dbg !1643
  %93 = load i32, ptr addrspace(271) %33, align 8, !dbg !1644
  %94 = lshr i32 %93, 9, !dbg !1645
  %95 = and i32 %94, 1, !dbg !1646
  %96 = load ptr addrspace(271), ptr addrspace(271) %34, align 8, !dbg !1647
  %97 = ptrtoint ptr addrspace(271) %96 to i32, !dbg !1648
  %98 = load i32, ptr addrspace(271) %35, align 8, !dbg !1649
  %99 = shl i32 %98, 4, !dbg !1650
  %100 = add i32 %99, %97, !dbg !1651
  %101 = inttoptr i32 %100 to ptr addrspace(271), !dbg !1652
  %102 = load i64, ptr addrspace(271) %101, align 8, !dbg !1653
  call void @EftLink_DrawBillboardClipped(ptr noundef nonnull %4, float noundef %68, float noundef %68, ptr noundef %80, ptr noundef %82, float noundef %84, float noundef %86, float noundef %88, float noundef %90, float noundef %74, i32 noundef %92, i32 noundef %95, i64 noundef %102, float noundef 2.000000e+00) #7, !dbg !1654
  br label %152, !dbg !1655

103:                                              ; preds = %56
  %104 = fmul float %68, 1.600000e+01, !dbg !1656
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 128, !dbg !1658
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !1659
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 64, !dbg !1660
  %108 = load float, ptr addrspace(271) %107, align 16, !dbg !1661
  %109 = fptosi float %108 to i32, !dbg !1662
  %110 = shl i32 %109, 4, !dbg !1663
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 68, !dbg !1664
  %112 = load float, ptr addrspace(271) %111, align 4, !dbg !1664
  %113 = fptosi float %112 to i32, !dbg !1665
  %114 = shl i32 %113, 4, !dbg !1666
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 176, !dbg !1667
  %116 = load float, ptr addrspace(271) %115, align 16, !dbg !1668
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 180, !dbg !1669
  %118 = load float, ptr addrspace(271) %117, align 4, !dbg !1669
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 200, !dbg !1670
  %120 = load float, ptr addrspace(271) %119, align 8, !dbg !1670
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 204, !dbg !1671
  %122 = load float, ptr addrspace(271) %121, align 4, !dbg !1671
  %123 = load i8, ptr addrspace(271) %32, align 1, !dbg !1672
  %124 = zext i8 %123 to i32, !dbg !1673
  %125 = load i32, ptr addrspace(271) %33, align 8, !dbg !1674
  %126 = lshr i32 %125, 9, !dbg !1675
  %127 = and i32 %126, 1, !dbg !1676
  %128 = load ptr addrspace(271), ptr addrspace(271) %34, align 8, !dbg !1677
  %129 = ptrtoint ptr addrspace(271) %128 to i32, !dbg !1678
  %130 = load i32, ptr addrspace(271) %35, align 8, !dbg !1679
  %131 = shl i32 %130, 4, !dbg !1680
  %132 = add i32 %131, %129, !dbg !1681
  %133 = inttoptr i32 %132 to ptr addrspace(271), !dbg !1682
  %134 = load i64, ptr addrspace(271) %133, align 8, !dbg !1683
  call void @EftLink_DrawBillboard(ptr noundef nonnull %4, float noundef %104, float noundef %104, ptr noundef %106, i32 noundef %110, i32 noundef %114, float noundef %116, float noundef %118, float noundef %120, float noundef %122, float noundef %74, i32 noundef %124, i32 noundef %127, i64 noundef %134) #7, !dbg !1684
  br label %152

135:                                              ; preds = %42
  %136 = and i32 %43, 4, !dbg !1685
  %137 = icmp eq i32 %136, 0, !dbg !1687
  %138 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1688
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 176, !dbg !1688
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 192, !dbg !1688
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 128, !dbg !1688
  %142 = load i8, ptr addrspace(271) %32, align 1, !dbg !1688
  %143 = zext i8 %142 to i32, !dbg !1688
  %144 = load i32, ptr addrspace(271) %35, align 8, !dbg !1688
  %145 = load i32, ptr addrspace(271) %33, align 8, !dbg !1688
  %146 = lshr i32 %145, 9, !dbg !1688
  %147 = and i32 %146, 1, !dbg !1688
  %148 = load ptr addrspace(271), ptr addrspace(271) %34, align 8, !dbg !1688
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !1688
  br i1 %137, label %151, label %150, !dbg !1689

150:                                              ; preds = %135
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #9, !dbg !1690
  %p32fix.3 = addrspacecast ptr addrspace(271) %139 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !1690
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #9, !dbg !1690
  %p32fix.4 = addrspacecast ptr addrspace(271) %140 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !1690
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #9, !dbg !1690
  %p32fix.5 = addrspacecast ptr addrspace(271) %141 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !1690
  call void @EftLink_DrawQuadClipped(ptr noundef %138, ptr dead_on_return noundef nonnull %5, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7, i32 noundef %143, i32 noundef %144, i32 noundef %147, ptr noundef %149) #7, !dbg !1690
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #9, !dbg !1690
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #9, !dbg !1690
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #9, !dbg !1690
  br label %152, !dbg !1692

151:                                              ; preds = %135
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #9, !dbg !1693
  %p32fix.6 = addrspacecast ptr addrspace(271) %139 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !1693
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #9, !dbg !1693
  %p32fix.7 = addrspacecast ptr addrspace(271) %140 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %9, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.7, i64 16, i1 false), !dbg !1693
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #9, !dbg !1693
  %p32fix.8 = addrspacecast ptr addrspace(271) %141 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %10, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.8, i64 16, i1 false), !dbg !1693
  call void @EftLink_DrawQuad(ptr noundef %138, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10, i32 noundef %143, i32 noundef %144, i32 noundef %147, ptr noundef %149) #7, !dbg !1693
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #9, !dbg !1693
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #9, !dbg !1693
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #9, !dbg !1693
  br label %152

152:                                              ; preds = %36, %150, %151, %78, %103
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 324, !dbg !1695
    #dbg_value(ptr addrspace(271) poison, !1546, !DIExpression(), !1550)
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !1696
    #dbg_value(ptr addrspace(271) %154, !1546, !DIExpression(), !1550)
  %155 = icmp eq ptr addrspace(271) %154, null, !dbg !1697
  br i1 %155, label %156, label %36, !dbg !1698, !llvm.loop !1699

156:                                              ; preds = %152, %1
  call void @Vu0Cur_Pop() #7, !dbg !1702
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !1703
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !1703
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !1703
  ret void, !dbg !1704
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1705 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1708 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1711 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1712 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1715 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1716 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1719 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1722 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1725 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1728 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1731 dso_local void @EftLink_DrawBillboardClipped(ptr noundef, float noundef, float noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1734 dso_local void @EftLink_DrawBillboard(ptr noundef, float noundef, float noundef, ptr noundef, i32 noundef, i32 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1737 dso_local void @EftLink_DrawQuadClipped(ptr noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1741 dso_local void @EftLink_DrawQuad(ptr noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1742 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1743 {
    #dbg_value(ptr %0, !1745, !DIExpression(), !1746)
  tail call void @BtlTask_SetDead(ptr noundef %0) #7, !dbg !1747
  ret void, !dbg !1748
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1749 {
    #dbg_value(ptr %0, !1751, !DIExpression(), !1754)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1755
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1756
    #dbg_value(ptr addrspace(271) %3, !1752, !DIExpression(), !1754)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 924, !dbg !1757
    #dbg_value(ptr addrspace(271) poison, !1753, !DIExpression(), !1754)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1758
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1759
  br i1 %6, label %18, label %7, !dbg !1761

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %4 to ptr
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 928
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  br label %11, !dbg !1761

11:                                               ; preds = %7, %11
  %12 = phi ptr addrspace(271) [ %5, %7 ], [ %16, %11 ]
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 320, !dbg !1762
  store i32 0, ptr addrspace(271) %13, align 16, !dbg !1764
  %14 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1765
  tail call void @EftLink_UnlinkNode(ptr noundef %8, ptr noundef %10, ptr noundef %14) #7, !dbg !1766
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 324, !dbg !1767
    #dbg_value(ptr addrspace(271) poison, !1753, !DIExpression(), !1754)
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1768
    #dbg_value(ptr addrspace(271) %16, !1753, !DIExpression(), !1754)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1769
  br i1 %17, label %18, label %11, !dbg !1770, !llvm.loop !1771

18:                                               ; preds = %11, %1
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 920, !dbg !1774
  store i32 0, ptr addrspace(271) %19, align 8, !dbg !1775
  ret void, !dbg !1776
}

; Function Attrs: noimplicitfloat
declare !dbg !1777 dso_local void @EftLink_UnlinkNode(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1781 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1782 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1785 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1786 dso_local float @Port_asinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1789 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1792 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1795 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1798 dso_local ptr @EftLink_NewNode(ptr noundef, ptr dead_on_return noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1801 dso_local void @EftLink_InitNode(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1804 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1805 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1806 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!35, !36, !37, !38, !39, !40, !41}
!llvm.ident = !{!42}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_v_c.c", directory: "/src")
!2 = !{!3, !27, !28, !31, !33}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVMtx", file: !5, line: 51, baseType: !6)
!5 = !DIFile(filename: "include/battle/eft_v.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVMtx", file: !5, line: 49, size: 512, elements: !7)
!7 = !{!8}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !6, file: !5, line: 50, baseType: !9, size: 512, align: 128)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 512, align: 128, elements: !25)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVVec", file: !5, line: 35, baseType: !11)
!11 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftVVec", file: !5, line: 27, size: 128, align: 128, elements: !12)
!12 = !{!13, !23}
!13 = !DIDerivedType(tag: DW_TAG_member, scope: !11, file: !5, line: 28, baseType: !14, size: 128)
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !11, file: !5, line: 28, size: 128, elements: !15)
!15 = !{!16, !20, !21, !22}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !14, file: !5, line: 29, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !18, line: 21, baseType: !19)
!18 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!19 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !14, file: !5, line: 30, baseType: !17, size: 32, offset: 32)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !14, file: !5, line: 31, baseType: !17, size: 32, offset: 64)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !14, file: !5, line: 32, baseType: !17, size: 32, offset: 96)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !11, file: !5, line: 34, baseType: !24, size: 128)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 128, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 4)
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !18, line: 20, baseType: !30)
!30 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !18, line: 18, baseType: !32)
!32 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !18, line: 17, baseType: !34)
!34 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!35 = !{i32 7, !"Dwarf Version", i32 4}
!36 = !{i32 2, !"Debug Info Version", i32 3}
!37 = !{i32 1, !"wchar_size", i32 2}
!38 = !{i32 8, !"PIC Level", i32 2}
!39 = !{i32 7, !"uwtable", i32 2}
!40 = !{i32 1, !"MaxTLSAlign", i32 65536}
!41 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!42 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!43 = distinct !DISubprogram(name: "EftLinkMgr_Init", scope: !44, file: !44, line: 13, type: !45, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !65, keyInstructions: true)
!44 = !DIFile(filename: "src/battle/eft_v_c.c", directory: "/src")
!45 = !DISubroutineType(types: !46)
!46 = !{null, !47}
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVTask", file: !5, line: 67, baseType: !49)
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVTask", file: !5, line: 62, size: 480, elements: !50)
!50 = !{!51, !57, !60, !64}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !49, file: !5, line: 63, baseType: !52, size: 320)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 320, elements: !55)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !18, line: 14, baseType: !54)
!54 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!55 = !{!56}
!56 = !DISubrange(count: 40)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !49, file: !5, line: 64, baseType: !58, size: 32, offset: 320)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 32)
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !49, file: !5, line: 65, baseType: !61, size: 96, offset: 352)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 96, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 12)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !49, file: !5, line: 66, baseType: !59, size: 32, offset: 448)
!65 = !{!66, !67, !69}
!66 = !DILocalVariable(name: "task", arg: 1, scope: !43, file: !44, line: 13, type: !47)
!67 = !DILocalVariable(name: "__r2l1", scope: !68, file: !44, line: 14, type: !30)
!68 = distinct !DILexicalBlock(scope: !43, file: !44, line: 14, column: 17)
!69 = !DILocalVariable(name: "__r2l2", scope: !68, file: !44, line: 14, type: !33)
!70 = !DILocation(line: 0, scope: !43)
!71 = !DILocation(line: 0, scope: !68)
!72 = !DILocation(line: 14, column: 84, scope: !68, atomGroup: 3, atomRank: 2)
!73 = !DILocation(line: 14, column: 107, scope: !68, atomGroup: 1, atomRank: 2)
!74 = !DILocation(line: 14, column: 16, scope: !43, atomGroup: 1, atomRank: 2)
!75 = !DILocation(line: 14, column: 14, scope: !43, atomGroup: 1, atomRank: 1)
!76 = !DILocation(line: 15, column: 5, scope: !43)
!77 = !DILocation(line: 16, column: 22, scope: !43, atomGroup: 4, atomRank: 3)
!78 = !DILocation(line: 16, column: 22, scope: !43, atomGroup: 4, atomRank: 2)
!79 = !DILocation(line: 16, column: 5, scope: !43)
!80 = !DILocation(line: 16, column: 20, scope: !43, atomGroup: 4, atomRank: 1)
!81 = !DILocation(line: 17, column: 24, scope: !43)
!82 = !DILocation(line: 17, column: 34, scope: !43)
!83 = !DILocation(line: 17, column: 23, scope: !43)
!84 = !DILocation(line: 17, column: 5, scope: !43)
!85 = !DILocation(line: 18, column: 1, scope: !43, atomGroup: 5, atomRank: 1)
!86 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !87, file: !87, line: 61, type: !88, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!87 = !DIFile(filename: "include/battle/eft_v_ext.h", directory: "/src")
!88 = !DISubroutineType(types: !89)
!89 = !{!33}
!90 = !DISubprogram(name: "BtlPool_Alloc", scope: !87, file: !87, line: 62, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!91 = !DISubroutineType(types: !92)
!92 = !{!93, !33, !33}
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!94 = !DISubprogram(name: "memset", scope: !87, file: !87, line: 23, type: !95, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!95 = !DISubroutineType(types: !96)
!96 = !{!93, !93, !33, !31}
!97 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !87, file: !87, line: 64, type: !98, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!98 = !DISubroutineType(types: !99)
!99 = !{!93, !47, !33, !33}
!100 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !87, file: !87, line: 40, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!101 = !DISubroutineType(types: !102)
!102 = !{null, !103}
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!104 = distinct !DISubprogram(name: "EftLinkMgr_Update", scope: !44, file: !44, line: 21, type: !45, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !105, keyInstructions: true)
!105 = !{!106}
!106 = !DILocalVariable(name: "task", arg: 1, scope: !104, file: !44, line: 21, type: !47)
!107 = !DILocation(line: 0, scope: !104)
!108 = !DILocation(line: 22, column: 1, scope: !104, atomGroup: 1, atomRank: 1)
!109 = distinct !DISubprogram(name: "EftLinkMgr_Reset", scope: !44, file: !44, line: 25, type: !45, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !110, keyInstructions: true)
!110 = !{!111}
!111 = !DILocalVariable(name: "task", arg: 1, scope: !109, file: !44, line: 25, type: !47)
!112 = !DILocation(line: 0, scope: !109)
!113 = !DILocation(line: 26, column: 1, scope: !109, atomGroup: 1, atomRank: 1)
!114 = distinct !DISubprogram(name: "EftLinkMgr_Term", scope: !44, file: !44, line: 29, type: !45, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !115, keyInstructions: true)
!115 = !{!116, !117, !172}
!116 = !DILocalVariable(name: "task", arg: 1, scope: !114, file: !44, line: 29, type: !47)
!117 = !DILocalVariable(name: "__r2l3", scope: !118, file: !44, line: 30, type: !119)
!118 = distinct !DILexicalBlock(scope: !114, file: !44, line: 30, column: 6)
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 32)
!120 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLinkMgr", file: !5, line: 521, baseType: !121)
!121 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLinkMgr", file: !5, line: 516, size: 538368, elements: !122)
!122 = !{!123, !124, !128, !171}
!123 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !121, file: !5, line: 517, baseType: !59, size: 32)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !121, file: !5, line: 518, baseType: !125, size: 224, offset: 32)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 224, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 28)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !121, file: !5, line: 519, baseType: !129, size: 537600, offset: 256)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !130, size: 537600, elements: !169)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLinkNode", file: !5, line: 453, baseType: !131)
!131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLinkNode", file: !5, line: 432, size: 2688, elements: !132)
!132 = !{!133, !137, !138, !139, !140, !144, !145, !149, !150, !151, !152, !153, !154, !155, !156, !160, !161, !162, !163, !165}
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !131, file: !5, line: 433, baseType: !134, size: 512)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 512, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 64)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !131, file: !5, line: 434, baseType: !10, size: 128, align: 128, offset: 512)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !131, file: !5, line: 435, baseType: !10, size: 128, align: 128, offset: 640)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !131, file: !5, line: 436, baseType: !10, size: 128, align: 128, offset: 768)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !131, file: !5, line: 437, baseType: !141, size: 128, offset: 896)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 128, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 16)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !131, file: !5, line: 438, baseType: !10, size: 128, align: 128, offset: 1024)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !131, file: !5, line: 439, baseType: !146, size: 256, offset: 1152)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 256, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "uv0", scope: !131, file: !5, line: 440, baseType: !10, size: 128, align: 128, offset: 1408)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "uv1", scope: !131, file: !5, line: 441, baseType: !10, size: 128, align: 128, offset: 1536)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !131, file: !5, line: 442, baseType: !17, size: 32, offset: 1664)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !131, file: !5, line: 443, baseType: !17, size: 32, offset: 1696)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "twist", scope: !131, file: !5, line: 444, baseType: !17, size: 32, offset: 1728)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC", scope: !131, file: !5, line: 445, baseType: !17, size: 32, offset: 1760)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !131, file: !5, line: 446, baseType: !17, size: 32, offset: 1792)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unkE4", scope: !131, file: !5, line: 447, baseType: !157, size: 192, offset: 1824)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 192, elements: !158)
!158 = !{!159}
!159 = !DISubrange(count: 24)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unkFC", scope: !131, file: !5, line: 448, baseType: !17, size: 32, offset: 2016)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !131, file: !5, line: 449, baseType: !134, size: 512, offset: 2048)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !131, file: !5, line: 450, baseType: !33, size: 32, offset: 2560)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !131, file: !5, line: 451, baseType: !164, size: 32, offset: 2592)
!164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 32)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "unk148", scope: !131, file: !5, line: 452, baseType: !166, size: 64, offset: 2624)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 64, elements: !167)
!167 = !{!168}
!168 = !DISubrange(count: 8)
!169 = !{!170}
!170 = !DISubrange(count: 200)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "identity", scope: !121, file: !5, line: 520, baseType: !4, size: 512, offset: 537856)
!172 = !DILocalVariable(name: "__r2l4", scope: !118, file: !44, line: 30, type: !33)
!173 = !DILocation(line: 0, scope: !114)
!174 = !DILocation(line: 30, column: 30, scope: !118, atomGroup: 1, atomRank: 2)
!175 = !DILocation(line: 0, scope: !118)
!176 = !DILocation(line: 30, column: 63, scope: !118, atomGroup: 2, atomRank: 2)
!177 = !DILocation(line: 30, column: 107, scope: !118)
!178 = !DILocation(line: 30, column: 86, scope: !118)
!179 = !DILocation(line: 31, column: 14, scope: !114, atomGroup: 3, atomRank: 1)
!180 = !DILocation(line: 32, column: 1, scope: !114, atomGroup: 4, atomRank: 1)
!181 = !DISubprogram(name: "BtlPool_Free", scope: !87, file: !87, line: 63, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!182 = !DISubroutineType(types: !183)
!183 = !{null, !33, !93}
!184 = distinct !DISubprogram(name: "EftLink_Init", scope: !44, file: !44, line: 35, type: !185, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !274, keyInstructions: true)
!185 = !DISubroutineType(types: !186)
!186 = !{null, !47, !187}
!187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !188, size: 64)
!188 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLinkArg", file: !5, line: 429, baseType: !189)
!189 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLinkArg", file: !5, line: 416, size: 640, elements: !190)
!190 = !{!191, !241, !257, !264, !265, !266, !267, !268, !269, !270, !271, !272}
!191 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !189, file: !5, line: 417, baseType: !192, size: 32)
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !193, size: 32)
!193 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLinkDef", file: !5, line: 399, baseType: !194)
!194 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLinkDef", file: !5, line: 361, size: 3360, elements: !195)
!195 = !{!196, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !218, !219, !220, !221, !222, !223, !227, !228, !229, !230, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240}
!196 = !DIDerivedType(tag: DW_TAG_member, name: "rotX", scope: !194, file: !5, line: 362, baseType: !197, size: 96)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 96, elements: !198)
!198 = !{!199}
!199 = !DISubrange(count: 3)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "rotXRange", scope: !194, file: !5, line: 363, baseType: !197, size: 96, offset: 96)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "rotZ", scope: !194, file: !5, line: 364, baseType: !197, size: 96, offset: 192)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "rotZRange", scope: !194, file: !5, line: 365, baseType: !197, size: 96, offset: 288)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "dirAng", scope: !194, file: !5, line: 366, baseType: !197, size: 96, offset: 384)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "dirAngRange", scope: !194, file: !5, line: 367, baseType: !197, size: 96, offset: 480)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !194, file: !5, line: 368, baseType: !197, size: 96, offset: 576)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "spinRange", scope: !194, file: !5, line: 369, baseType: !197, size: 96, offset: 672)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "twist", scope: !194, file: !5, line: 370, baseType: !197, size: 96, offset: 768)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !194, file: !5, line: 371, baseType: !197, size: 96, offset: 864)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !194, file: !5, line: 372, baseType: !197, size: 96, offset: 960)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !194, file: !5, line: 373, baseType: !197, size: 96, offset: 1056)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !194, file: !5, line: 374, baseType: !197, size: 96, offset: 1152)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !194, file: !5, line: 375, baseType: !197, size: 96, offset: 1248)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "distRange", scope: !194, file: !5, line: 376, baseType: !197, size: 96, offset: 1344)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "distBase", scope: !194, file: !5, line: 377, baseType: !197, size: 96, offset: 1440)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !194, file: !5, line: 378, baseType: !216, size: 288, offset: 1536)
!216 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 288, elements: !217)
!217 = !{!199, !199}
!218 = !DIDerivedType(tag: DW_TAG_member, name: "sizeRange", scope: !194, file: !5, line: 379, baseType: !216, size: 288, offset: 1824)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !194, file: !5, line: 380, baseType: !197, size: 96, offset: 2112)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !194, file: !5, line: 381, baseType: !197, size: 96, offset: 2208)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !194, file: !5, line: 382, baseType: !197, size: 96, offset: 2304)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "waitRange", scope: !194, file: !5, line: 383, baseType: !197, size: 96, offset: 2400)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !194, file: !5, line: 384, baseType: !224, size: 192, offset: 2496)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 192, elements: !225)
!225 = !{!199, !226}
!226 = !DISubrange(count: 2)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !194, file: !5, line: 385, baseType: !197, size: 96, offset: 2688)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !194, file: !5, line: 386, baseType: !17, size: 32, offset: 2784)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "keySplit", scope: !194, file: !5, line: 387, baseType: !17, size: 32, offset: 2816)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "unk164", scope: !194, file: !5, line: 388, baseType: !61, size: 96, offset: 2848)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "growSplit", scope: !194, file: !5, line: 389, baseType: !17, size: 32, offset: 2944)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "growTime", scope: !194, file: !5, line: 390, baseType: !17, size: 32, offset: 2976)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "spacing", scope: !194, file: !5, line: 391, baseType: !197, size: 96, offset: 3008)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !194, file: !5, line: 392, baseType: !197, size: 96, offset: 3104)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "scaleRange", scope: !194, file: !5, line: 393, baseType: !197, size: 96, offset: 3200)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "cols", scope: !194, file: !5, line: 394, baseType: !53, size: 8, offset: 3296)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !194, file: !5, line: 395, baseType: !53, size: 8, offset: 3304)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "unk19E", scope: !194, file: !5, line: 396, baseType: !53, size: 8, offset: 3312)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !194, file: !5, line: 397, baseType: !53, size: 8, offset: 3320)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !194, file: !5, line: 398, baseType: !33, size: 32, offset: 3328)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !189, file: !5, line: 418, baseType: !242, size: 32, offset: 32)
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !243, size: 32)
!243 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLinkDef2", file: !5, line: 413, baseType: !244)
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLinkDef2", file: !5, line: 402, size: 2432, elements: !245)
!245 = !{!246, !248, !249, !250, !251, !252, !253, !254, !255, !256}
!246 = !DIDerivedType(tag: DW_TAG_member, name: "col0", scope: !244, file: !5, line: 403, baseType: !247, size: 384, align: 128)
!247 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 384, align: 128, elements: !198)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "col0Range", scope: !244, file: !5, line: 404, baseType: !247, size: 384, align: 128, offset: 384)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "col1", scope: !244, file: !5, line: 405, baseType: !247, size: 384, align: 128, offset: 768)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "col1Range", scope: !244, file: !5, line: 406, baseType: !247, size: 384, align: 128, offset: 1152)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "mulR", scope: !244, file: !5, line: 407, baseType: !224, size: 192, offset: 1536)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "mulG", scope: !244, file: !5, line: 408, baseType: !224, size: 192, offset: 1728)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "mulB", scope: !244, file: !5, line: 409, baseType: !224, size: 192, offset: 1920)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "mulTime", scope: !244, file: !5, line: 410, baseType: !197, size: 96, offset: 2112)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "fade0", scope: !244, file: !5, line: 411, baseType: !197, size: 96, offset: 2208)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "fade1", scope: !244, file: !5, line: 412, baseType: !197, size: 96, offset: 2304)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !189, file: !5, line: 419, baseType: !258, size: 32, offset: 64)
!258 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !259, size: 32)
!259 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVTex", file: !5, line: 81, baseType: !260)
!260 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVTex", file: !5, line: 78, size: 128, elements: !261)
!261 = !{!262, !263}
!262 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !260, file: !5, line: 79, baseType: !29, size: 64)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !260, file: !5, line: 80, baseType: !29, size: 64, offset: 64)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !189, file: !5, line: 420, baseType: !33, size: 32, offset: 96)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !189, file: !5, line: 421, baseType: !10, size: 128, align: 128, offset: 128)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "pos2", scope: !189, file: !5, line: 422, baseType: !10, size: 128, align: 128, offset: 256)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !189, file: !5, line: 423, baseType: !17, size: 32, offset: 384)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !189, file: !5, line: 424, baseType: !17, size: 32, offset: 416)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !189, file: !5, line: 425, baseType: !33, size: 32, offset: 448)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !189, file: !5, line: 426, baseType: !33, size: 32, offset: 480)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !189, file: !5, line: 427, baseType: !33, size: 32, offset: 512)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "pad44", scope: !189, file: !5, line: 428, baseType: !273, size: 96, offset: 544)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 96, elements: !198)
!274 = !{!275, !276, !277, !345, !346, !347, !348, !349}
!275 = !DILocalVariable(name: "task", arg: 1, scope: !184, file: !44, line: 35, type: !47)
!276 = !DILocalVariable(name: "arg", arg: 2, scope: !184, file: !44, line: 35, type: !187)
!277 = !DILocalVariable(name: "w", scope: !184, file: !44, line: 36, type: !278)
!278 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !279, size: 32)
!279 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLinkWork", file: !5, line: 511, baseType: !280)
!280 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLinkWork", file: !5, line: 474, size: 7552, elements: !281)
!281 = !{!282, !286, !287, !290, !297, !304, !306, !309, !310, !312, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !329, !330, !331, !332, !334, !335, !336, !337, !338, !339, !340, !341, !343, !344}
!282 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !280, file: !5, line: 475, baseType: !283, size: 384)
!283 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 384, elements: !284)
!284 = !{!285}
!285 = !DISubrange(count: 48)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !280, file: !5, line: 476, baseType: !188, size: 640, offset: 384)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "vec", scope: !280, file: !5, line: 477, baseType: !288, size: 1024, align: 128, offset: 1024)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 1024, align: 128, elements: !289)
!289 = !{!26, !226}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "pair", scope: !280, file: !5, line: 478, baseType: !291, size: 384, offset: 2048)
!291 = !DICompositeType(tag: DW_TAG_array_type, baseType: !292, size: 384, elements: !225)
!292 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLinkPair", file: !5, line: 358, baseType: !293)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLinkPair", file: !5, line: 356, size: 64, elements: !294)
!294 = !{!295, !296}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !293, file: !5, line: 357, baseType: !17, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !293, file: !5, line: 357, baseType: !17, size: 32, offset: 32)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "val4", scope: !280, file: !5, line: 479, baseType: !298, size: 192, offset: 2432)
!298 = !DICompositeType(tag: DW_TAG_array_type, baseType: !299, size: 192, elements: !198)
!299 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLinkAnim", file: !5, line: 458, baseType: !300)
!300 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLinkAnim", file: !5, line: 456, size: 64, elements: !301)
!301 = !{!302, !303}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !300, file: !5, line: 457, baseType: !17, size: 32)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "delta", scope: !300, file: !5, line: 457, baseType: !17, size: 32, offset: 32)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !280, file: !5, line: 480, baseType: !305, size: 1024, offset: 2624)
!305 = !DICompositeType(tag: DW_TAG_array_type, baseType: !299, size: 1024, elements: !142)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "vecA", scope: !280, file: !5, line: 481, baseType: !307, size: 192, offset: 3648)
!307 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 192, elements: !308)
!308 = !{!226, !199}
!309 = !DIDerivedType(tag: DW_TAG_member, name: "vecB", scope: !280, file: !5, line: 482, baseType: !307, size: 192, offset: 3840)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "val2", scope: !280, file: !5, line: 483, baseType: !311, size: 256, offset: 4032)
!311 = !DICompositeType(tag: DW_TAG_array_type, baseType: !299, size: 256, elements: !25)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "pair2", scope: !280, file: !5, line: 484, baseType: !313, size: 128, offset: 4288)
!313 = !DICompositeType(tag: DW_TAG_array_type, baseType: !292, size: 128, elements: !314)
!314 = !{!226}
!315 = !DIDerivedType(tag: DW_TAG_member, name: "val3", scope: !280, file: !5, line: 485, baseType: !299, size: 64, offset: 4416)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "keyDur", scope: !280, file: !5, line: 486, baseType: !17, size: 32, offset: 4480)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "keySplit", scope: !280, file: !5, line: 487, baseType: !17, size: 32, offset: 4512)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "unk238", scope: !280, file: !5, line: 488, baseType: !166, size: 64, offset: 4544)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !280, file: !5, line: 489, baseType: !10, size: 128, align: 128, offset: 4608)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !280, file: !5, line: 490, baseType: !17, size: 32, offset: 4736)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !280, file: !5, line: 491, baseType: !17, size: 32, offset: 4768)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !280, file: !5, line: 492, baseType: !17, size: 32, offset: 4800)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "stopDelay", scope: !280, file: !5, line: 493, baseType: !17, size: 32, offset: 4832)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !280, file: !5, line: 494, baseType: !17, size: 32, offset: 4864)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "fadeMax", scope: !280, file: !5, line: 495, baseType: !17, size: 32, offset: 4896)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !280, file: !5, line: 496, baseType: !327, size: 2048, offset: 4928)
!327 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 2048, elements: !328)
!328 = !{!143, !26}
!329 = !DIDerivedType(tag: DW_TAG_member, name: "growTime", scope: !280, file: !5, line: 497, baseType: !17, size: 32, offset: 6976)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "growDur", scope: !280, file: !5, line: 498, baseType: !17, size: 32, offset: 7008)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !280, file: !5, line: 499, baseType: !17, size: 32, offset: 7040)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "scaleStep", scope: !280, file: !5, line: 500, baseType: !333, size: 64, offset: 7072)
!333 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 64, elements: !314)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "spacing", scope: !280, file: !5, line: 501, baseType: !17, size: 32, offset: 7136)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "spacingStep", scope: !280, file: !5, line: 502, baseType: !333, size: 64, offset: 7168)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !280, file: !5, line: 503, baseType: !17, size: 32, offset: 7232)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !280, file: !5, line: 504, baseType: !17, size: 32, offset: 7264)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !280, file: !5, line: 505, baseType: !33, size: 32, offset: 7296)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "unk394", scope: !280, file: !5, line: 506, baseType: !33, size: 32, offset: 7328)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !280, file: !5, line: 507, baseType: !33, size: 32, offset: 7360)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !280, file: !5, line: 508, baseType: !342, size: 32, offset: 7392)
!342 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 32)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !280, file: !5, line: 509, baseType: !342, size: 32, offset: 7424)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "unk3A4", scope: !280, file: !5, line: 510, baseType: !61, size: 96, offset: 7456)
!345 = !DILocalVariable(name: "def", scope: !184, file: !44, line: 37, type: !192)
!346 = !DILocalVariable(name: "i", scope: !184, file: !44, line: 38, type: !33)
!347 = !DILocalVariable(name: "j", scope: !184, file: !44, line: 39, type: !33)
!348 = !DILocalVariable(name: "n", scope: !184, file: !44, line: 40, type: !33)
!349 = !DILocalVariable(name: "d", scope: !350, file: !44, line: 62, type: !333)
!350 = distinct !DILexicalBlock(scope: !184, file: !44, line: 61, column: 5)
!351 = !DILocation(line: 0, scope: !184)
!352 = !DILocation(line: 36, column: 44, scope: !184)
!353 = !DILocation(line: 36, column: 44, scope: !184, atomGroup: 1, atomRank: 2)
!354 = !DILocation(line: 37, column: 44, scope: !184, atomGroup: 2, atomRank: 2)
!355 = !DILocation(line: 42, column: 12, scope: !184)
!356 = !DILocation(line: 42, column: 5, scope: !184)
!357 = !DILocation(line: 43, column: 8, scope: !184)
!358 = !DILocation(line: 43, column: 14, scope: !184, atomGroup: 3, atomRank: 1)
!359 = !DILocation(line: 44, column: 23, scope: !184)
!360 = !DILocation(line: 44, column: 23, scope: !184, atomGroup: 4, atomRank: 2)
!361 = !DILocation(line: 44, column: 12, scope: !184)
!362 = !DILocation(line: 44, column: 16, scope: !184, atomGroup: 4, atomRank: 1)
!363 = !DILocation(line: 45, column: 23, scope: !184, atomGroup: 5, atomRank: 2)
!364 = !DILocation(line: 45, column: 16, scope: !184, atomGroup: 5, atomRank: 1)
!365 = !DILocation(line: 46, column: 24, scope: !184)
!366 = !DILocation(line: 46, column: 24, scope: !184, atomGroup: 6, atomRank: 2)
!367 = !DILocation(line: 46, column: 12, scope: !184)
!368 = !DILocation(line: 46, column: 17, scope: !184, atomGroup: 6, atomRank: 1)
!369 = !DILocation(line: 47, column: 31, scope: !184)
!370 = !DILocation(line: 47, column: 26, scope: !184)
!371 = !DILocation(line: 47, column: 41, scope: !184)
!372 = !DILocation(line: 47, column: 53, scope: !184)
!373 = !DILocation(line: 47, column: 5, scope: !184)
!374 = !DILocation(line: 48, column: 14, scope: !375)
!375 = distinct !DILexicalBlock(scope: !184, file: !44, line: 48, column: 9)
!376 = !DILocation(line: 48, column: 20, scope: !375)
!377 = !DILocation(line: 48, column: 20, scope: !375, atomGroup: 7, atomRank: 2)
!378 = !DILocation(line: 48, column: 20, scope: !375, atomGroup: 7, atomRank: 1)
!379 = !DILocation(line: 49, column: 9, scope: !380)
!380 = distinct !DILexicalBlock(scope: !375, file: !44, line: 48, column: 29)
!381 = !DILocation(line: 50, column: 12, scope: !380)
!382 = !DILocation(line: 50, column: 18, scope: !380)
!383 = !DILocation(line: 50, column: 18, scope: !380, atomGroup: 8, atomRank: 2)
!384 = !DILocation(line: 50, column: 18, scope: !380, atomGroup: 8, atomRank: 1)
!385 = !DILocation(line: 51, column: 5, scope: !380)
!386 = !DILocation(line: 52, column: 27, scope: !387)
!387 = distinct !DILexicalBlock(scope: !375, file: !44, line: 51, column: 12)
!388 = !DILocation(line: 52, column: 22, scope: !387, atomGroup: 9, atomRank: 2)
!389 = !DILocation(line: 52, column: 12, scope: !387)
!390 = !DILocation(line: 52, column: 20, scope: !387, atomGroup: 9, atomRank: 1)
!391 = !DILocation(line: 53, column: 12, scope: !387)
!392 = !DILocation(line: 53, column: 18, scope: !387, atomGroup: 10, atomRank: 1)
!393 = !DILocation(line: 55, column: 14, scope: !394)
!394 = distinct !DILexicalBlock(scope: !184, file: !44, line: 55, column: 9)
!395 = !DILocation(line: 55, column: 20, scope: !394)
!396 = !DILocation(line: 55, column: 20, scope: !394, atomGroup: 11, atomRank: 2)
!397 = !DILocation(line: 55, column: 20, scope: !394, atomGroup: 11, atomRank: 1)
!398 = !DILocation(line: 56, column: 9, scope: !399)
!399 = distinct !DILexicalBlock(scope: !394, file: !44, line: 55, column: 29)
!400 = !DILocation(line: 57, column: 12, scope: !399)
!401 = !DILocation(line: 57, column: 18, scope: !399)
!402 = !DILocation(line: 57, column: 18, scope: !399, atomGroup: 12, atomRank: 2)
!403 = !DILocation(line: 57, column: 18, scope: !399, atomGroup: 12, atomRank: 1)
!404 = !DILocation(line: 58, column: 5, scope: !399)
!405 = !DILocation(line: 59, column: 9, scope: !406)
!406 = distinct !DILexicalBlock(scope: !394, file: !44, line: 58, column: 12)
!407 = !DILocation(line: 0, scope: !350)
!408 = !DILocation(line: 64, column: 18, scope: !409)
!409 = distinct !DILexicalBlock(scope: !350, file: !44, line: 64, column: 13)
!410 = !DILocation(line: 64, column: 23, scope: !409, atomGroup: 14, atomRank: 2)
!411 = !DILocation(line: 0, scope: !409)
!412 = !DILocation(line: 64, column: 28, scope: !409, atomGroup: 14, atomRank: 1)
!413 = !DILocation(line: 65, column: 25, scope: !414)
!414 = distinct !DILexicalBlock(scope: !409, file: !44, line: 64, column: 47)
!415 = !DILocation(line: 65, column: 42, scope: !414)
!416 = !DILocation(line: 65, column: 37, scope: !414)
!417 = !DILocation(line: 65, column: 35, scope: !414, atomGroup: 16, atomRank: 3)
!418 = !DILocation(line: 65, column: 25, scope: !414, atomGroup: 16, atomRank: 2)
!419 = !DILocation(line: 65, column: 16, scope: !414)
!420 = !DILocation(line: 65, column: 23, scope: !414, atomGroup: 16, atomRank: 1)
!421 = !DILocation(line: 66, column: 41, scope: !414)
!422 = !DILocation(line: 66, column: 36, scope: !414)
!423 = !DILocation(line: 66, column: 34, scope: !414, atomGroup: 17, atomRank: 2)
!424 = !DILocation(line: 67, column: 41, scope: !414)
!425 = !DILocation(line: 67, column: 36, scope: !414)
!426 = !DILocation(line: 67, column: 34, scope: !414, atomGroup: 18, atomRank: 2)
!427 = !DILocation(line: 69, column: 27, scope: !428, atomGroup: 55, atomRank: 1)
!428 = distinct !DILexicalBlock(scope: !414, file: !44, line: 69, column: 13)
!429 = !DILocation(line: 69, column: 13, scope: !414, atomGroup: 56, atomRank: 1)
!430 = !DILocation(line: 70, column: 38, scope: !431)
!431 = distinct !DILexicalBlock(scope: !432, file: !44, line: 70, column: 17)
!432 = distinct !DILexicalBlock(scope: !428, file: !44, line: 69, column: 45)
!433 = !DILocation(line: 70, column: 31, scope: !431, atomGroup: 53, atomRank: 1)
!434 = !DILocation(line: 70, column: 17, scope: !432, atomGroup: 54, atomRank: 1)
!435 = !DILocation(line: 71, column: 42, scope: !436)
!436 = distinct !DILexicalBlock(scope: !431, file: !44, line: 70, column: 49)
!437 = !DILocation(line: 71, column: 40, scope: !436, atomGroup: 26, atomRank: 2)
!438 = !DILocation(line: 71, column: 21, scope: !436)
!439 = !DILocation(line: 71, column: 33, scope: !436, atomGroup: 26, atomRank: 1)
!440 = !DILocation(line: 72, column: 21, scope: !436)
!441 = !DILocation(line: 72, column: 33, scope: !436, atomGroup: 27, atomRank: 1)
!442 = !DILocation(line: 73, column: 44, scope: !436, atomGroup: 28, atomRank: 2)
!443 = !DILocation(line: 73, column: 21, scope: !436)
!444 = !DILocation(line: 73, column: 33, scope: !436, atomGroup: 28, atomRank: 1)
!445 = !DILocation(line: 74, column: 21, scope: !436)
!446 = !DILocation(line: 74, column: 33, scope: !436, atomGroup: 29, atomRank: 1)
!447 = !DILocation(line: 75, column: 22, scope: !436, atomGroup: 30, atomRank: 2)
!448 = !DILocation(line: 70, column: 45, scope: !431, atomGroup: 31, atomRank: 2)
!449 = !DILocation(line: 70, column: 33, scope: !431)
!450 = !DILocation(line: 70, column: 31, scope: !431, atomGroup: 24, atomRank: 1)
!451 = !DILocation(line: 70, column: 17, scope: !432, atomGroup: 25, atomRank: 1)
!452 = distinct !{!452, !453, !454}
!453 = !DILocation(line: 70, column: 17, scope: !432)
!454 = !DILocation(line: 76, column: 17, scope: !432)
!455 = !DILocation(line: 69, column: 34, scope: !428)
!456 = !DILocation(line: 69, column: 41, scope: !428, atomGroup: 33, atomRank: 2)
!457 = !DILocation(line: 0, scope: !414)
!458 = !DILocation(line: 69, column: 29, scope: !428)
!459 = !DILocation(line: 69, column: 27, scope: !428, atomGroup: 21, atomRank: 1)
!460 = !DILocation(line: 69, column: 13, scope: !414, atomGroup: 22, atomRank: 1)
!461 = distinct !{!461, !462, !463}
!462 = !DILocation(line: 69, column: 13, scope: !414)
!463 = !DILocation(line: 77, column: 13, scope: !414)
!464 = !DILocation(line: 78, column: 16, scope: !414)
!465 = !DILocation(line: 78, column: 22, scope: !414)
!466 = !DILocation(line: 78, column: 22, scope: !414, atomGroup: 35, atomRank: 2)
!467 = !DILocation(line: 78, column: 22, scope: !414, atomGroup: 35, atomRank: 1)
!468 = !DILocation(line: 79, column: 9, scope: !414)
!469 = !DILocation(line: 81, column: 14, scope: !470)
!470 = distinct !DILexicalBlock(scope: !184, file: !44, line: 81, column: 9)
!471 = !DILocation(line: 81, column: 20, scope: !470, atomGroup: 36, atomRank: 1)
!472 = !DILocation(line: 84, column: 8, scope: !184)
!473 = !DILocation(line: 84, column: 14, scope: !184, atomGroup: 38, atomRank: 2)
!474 = !DILocation(line: 84, column: 14, scope: !184, atomGroup: 38, atomRank: 1)
!475 = !DILocation(line: 85, column: 1, scope: !184, atomGroup: 39, atomRank: 1)
!476 = !DISubprogram(name: "EftLink_SelectTex", scope: !87, file: !87, line: 114, type: !477, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!477 = !DISubroutineType(types: !478)
!478 = !{null, !479, !480, !33, !33}
!479 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !279, size: 64)
!480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !259, size: 64)
!481 = distinct !DISubprogram(name: "EftLink_InitGrow", scope: !44, file: !44, line: 279, type: !482, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !484, keyInstructions: true)
!482 = !DISubroutineType(types: !483)
!483 = !{null, !479}
!484 = !{!485, !486, !487, !488}
!485 = !DILocalVariable(name: "w", arg: 1, scope: !481, file: !44, line: 279, type: !479)
!486 = !DILocalVariable(name: "def", scope: !481, file: !44, line: 280, type: !192)
!487 = !DILocalVariable(name: "s", scope: !481, file: !44, line: 281, type: !197)
!488 = !DILocalVariable(name: "dur", scope: !481, file: !44, line: 282, type: !17)
!489 = !DILocation(line: 0, scope: !481)
!490 = !DILocation(line: 280, column: 42, scope: !481)
!491 = !DILocation(line: 280, column: 46, scope: !481, atomGroup: 1, atomRank: 2)
!492 = !DILocation(line: 284, column: 16, scope: !481)
!493 = !DILocation(line: 284, column: 16, scope: !481, atomGroup: 2, atomRank: 2)
!494 = !DILocation(line: 285, column: 8, scope: !481)
!495 = !DILocation(line: 285, column: 17, scope: !481, atomGroup: 3, atomRank: 1)
!496 = !DILocation(line: 286, column: 22, scope: !481, atomGroup: 4, atomRank: 2)
!497 = !DILocation(line: 286, column: 8, scope: !481)
!498 = !DILocation(line: 286, column: 16, scope: !481, atomGroup: 4, atomRank: 1)
!499 = !DILocation(line: 287, column: 33, scope: !481)
!500 = !DILocation(line: 287, column: 28, scope: !481)
!501 = !DILocation(line: 287, column: 64, scope: !481)
!502 = !DILocation(line: 287, column: 59, scope: !481)
!503 = !DILocation(line: 287, column: 57, scope: !481)
!504 = !DILocation(line: 287, column: 12, scope: !481, atomGroup: 5, atomRank: 2)
!505 = !DILocation(line: 288, column: 28, scope: !481)
!506 = !DILocation(line: 288, column: 59, scope: !481)
!507 = !DILocation(line: 288, column: 57, scope: !481)
!508 = !DILocation(line: 288, column: 12, scope: !481, atomGroup: 6, atomRank: 2)
!509 = !DILocation(line: 289, column: 28, scope: !481)
!510 = !DILocation(line: 289, column: 59, scope: !481)
!511 = !DILocation(line: 289, column: 57, scope: !481)
!512 = !DILocation(line: 289, column: 12, scope: !481, atomGroup: 7, atomRank: 2)
!513 = !DILocation(line: 290, column: 29, scope: !481)
!514 = !DILocation(line: 290, column: 43, scope: !481)
!515 = !DILocation(line: 290, column: 58, scope: !481)
!516 = !DILocation(line: 290, column: 51, scope: !481)
!517 = !DILocation(line: 290, column: 37, scope: !481, atomGroup: 8, atomRank: 2)
!518 = !DILocation(line: 290, column: 8, scope: !481)
!519 = !DILocation(line: 290, column: 21, scope: !481, atomGroup: 8, atomRank: 1)
!520 = !DILocation(line: 291, column: 29, scope: !481)
!521 = !DILocation(line: 291, column: 75, scope: !481)
!522 = !DILocation(line: 291, column: 68, scope: !481)
!523 = !DILocation(line: 291, column: 51, scope: !481)
!524 = !DILocation(line: 291, column: 37, scope: !481, atomGroup: 9, atomRank: 2)
!525 = !DILocation(line: 291, column: 5, scope: !481)
!526 = !DILocation(line: 291, column: 21, scope: !481, atomGroup: 9, atomRank: 1)
!527 = !DILocation(line: 292, column: 8, scope: !481)
!528 = !DILocation(line: 292, column: 14, scope: !481, atomGroup: 10, atomRank: 1)
!529 = !DILocation(line: 293, column: 31, scope: !481)
!530 = !DILocation(line: 293, column: 26, scope: !481)
!531 = !DILocation(line: 293, column: 44, scope: !481)
!532 = !DILocation(line: 293, column: 42, scope: !481)
!533 = !DILocation(line: 293, column: 82, scope: !481)
!534 = !DILocation(line: 293, column: 75, scope: !481)
!535 = !DILocation(line: 293, column: 61, scope: !481, atomGroup: 11, atomRank: 2)
!536 = !DILocation(line: 293, column: 8, scope: !481)
!537 = !DILocation(line: 293, column: 23, scope: !481, atomGroup: 11, atomRank: 1)
!538 = !DILocation(line: 294, column: 26, scope: !481)
!539 = !DILocation(line: 294, column: 44, scope: !481)
!540 = !DILocation(line: 294, column: 42, scope: !481)
!541 = !DILocation(line: 294, column: 99, scope: !481)
!542 = !DILocation(line: 294, column: 92, scope: !481)
!543 = !DILocation(line: 294, column: 75, scope: !481)
!544 = !DILocation(line: 294, column: 61, scope: !481, atomGroup: 12, atomRank: 2)
!545 = !DILocation(line: 294, column: 5, scope: !481)
!546 = !DILocation(line: 294, column: 23, scope: !481, atomGroup: 12, atomRank: 1)
!547 = !DILocation(line: 295, column: 18, scope: !481, atomGroup: 13, atomRank: 2)
!548 = !DILocation(line: 295, column: 8, scope: !481)
!549 = !DILocation(line: 295, column: 16, scope: !481, atomGroup: 13, atomRank: 1)
!550 = !DILocation(line: 296, column: 1, scope: !481, atomGroup: 14, atomRank: 1)
!551 = distinct !DISubprogram(name: "EftLink_InitKeys", scope: !44, file: !44, line: 320, type: !482, scopeLine: 320, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !552, keyInstructions: true)
!552 = !{!553, !554, !555, !556}
!553 = !DILocalVariable(name: "w", arg: 1, scope: !551, file: !44, line: 320, type: !479)
!554 = !DILocalVariable(name: "def", scope: !551, file: !44, line: 321, type: !192)
!555 = !DILocalVariable(name: "def2", scope: !551, file: !44, line: 322, type: !242)
!556 = !DILocalVariable(name: "k", scope: !551, file: !44, line: 323, type: !33)
!557 = !DILocation(line: 0, scope: !551)
!558 = !DILocation(line: 321, column: 42, scope: !551)
!559 = !DILocation(line: 321, column: 46, scope: !551, atomGroup: 1, atomRank: 2)
!560 = !DILocation(line: 322, column: 48, scope: !551)
!561 = !DILocation(line: 322, column: 48, scope: !551, atomGroup: 2, atomRank: 2)
!562 = !DILocation(line: 325, column: 12, scope: !563)
!563 = distinct !DILexicalBlock(scope: !551, file: !44, line: 325, column: 9)
!564 = !DILocation(line: 325, column: 17, scope: !563, atomGroup: 4, atomRank: 2)
!565 = !DILocation(line: 325, column: 17, scope: !563, atomGroup: 4, atomRank: 1)
!566 = !DILocation(line: 330, column: 12, scope: !567)
!567 = distinct !DILexicalBlock(scope: !551, file: !44, line: 330, column: 9)
!568 = !DILocation(line: 327, column: 26, scope: !569)
!569 = distinct !DILexicalBlock(scope: !563, file: !44, line: 325, column: 28)
!570 = !DILocation(line: 327, column: 34, scope: !569, atomGroup: 6, atomRank: 2)
!571 = !DILocation(line: 327, column: 12, scope: !569)
!572 = !DILocation(line: 327, column: 19, scope: !569, atomGroup: 6, atomRank: 1)
!573 = !DILocation(line: 328, column: 40, scope: !569)
!574 = !DILocation(line: 328, column: 33, scope: !569, atomGroup: 7, atomRank: 2)
!575 = !DILocation(line: 328, column: 12, scope: !569)
!576 = !DILocation(line: 328, column: 21, scope: !569, atomGroup: 7, atomRank: 1)
!577 = !DILocation(line: 329, column: 5, scope: !569)
!578 = !DILocation(line: 330, column: 21, scope: !567, atomGroup: 8, atomRank: 2)
!579 = !DILocation(line: 330, column: 32, scope: !567, atomGroup: 8, atomRank: 1)
!580 = !DILocation(line: 330, column: 40, scope: !567)
!581 = !DILocation(line: 330, column: 46, scope: !567)
!582 = !DILocation(line: 330, column: 46, scope: !567, atomGroup: 9, atomRank: 2)
!583 = !DILocation(line: 330, column: 32, scope: !567, atomGroup: 9, atomRank: 1)
!584 = !DILocation(line: 332, column: 18, scope: !585, atomGroup: 11, atomRank: 2)
!585 = distinct !DILexicalBlock(scope: !567, file: !44, line: 330, column: 57)
!586 = !DILocation(line: 332, column: 18, scope: !585, atomGroup: 11, atomRank: 1)
!587 = !DILocation(line: 334, column: 11, scope: !588, atomGroup: 52, atomRank: 1)
!588 = distinct !DILexicalBlock(scope: !551, file: !44, line: 334, column: 9)
!589 = !DILocation(line: 334, column: 11, scope: !588, atomGroup: 12, atomRank: 1)
!590 = !DILocation(line: 335, column: 27, scope: !591)
!591 = distinct !DILexicalBlock(scope: !588, file: !44, line: 334, column: 17)
!592 = !DILocation(line: 335, column: 54, scope: !591)
!593 = !DILocation(line: 335, column: 42, scope: !591)
!594 = !DILocation(line: 335, column: 40, scope: !591, atomGroup: 13, atomRank: 2)
!595 = !DILocation(line: 335, column: 19, scope: !591)
!596 = !DILocation(line: 335, column: 25, scope: !591, atomGroup: 13, atomRank: 1)
!597 = !DILocation(line: 336, column: 32, scope: !591)
!598 = !DILocation(line: 336, column: 27, scope: !591)
!599 = !DILocation(line: 336, column: 47, scope: !591)
!600 = !DILocation(line: 336, column: 45, scope: !591, atomGroup: 14, atomRank: 2)
!601 = !DILocation(line: 336, column: 19, scope: !591)
!602 = !DILocation(line: 336, column: 25, scope: !591, atomGroup: 14, atomRank: 1)
!603 = !DILocation(line: 337, column: 32, scope: !591)
!604 = !DILocation(line: 337, column: 27, scope: !591)
!605 = !DILocation(line: 337, column: 42, scope: !591)
!606 = !DILocation(line: 337, column: 40, scope: !591, atomGroup: 15, atomRank: 2)
!607 = !DILocation(line: 337, column: 19, scope: !591)
!608 = !DILocation(line: 337, column: 25, scope: !591, atomGroup: 15, atomRank: 1)
!609 = !DILocation(line: 338, column: 32, scope: !591)
!610 = !DILocation(line: 338, column: 27, scope: !591)
!611 = !DILocation(line: 338, column: 47, scope: !591)
!612 = !DILocation(line: 338, column: 45, scope: !591, atomGroup: 16, atomRank: 2)
!613 = !DILocation(line: 338, column: 19, scope: !591)
!614 = !DILocation(line: 338, column: 25, scope: !591, atomGroup: 16, atomRank: 1)
!615 = !DILocation(line: 339, column: 32, scope: !591)
!616 = !DILocation(line: 339, column: 27, scope: !591)
!617 = !DILocation(line: 339, column: 44, scope: !591)
!618 = !DILocation(line: 339, column: 42, scope: !591, atomGroup: 17, atomRank: 2)
!619 = !DILocation(line: 339, column: 19, scope: !591)
!620 = !DILocation(line: 339, column: 25, scope: !591, atomGroup: 17, atomRank: 1)
!621 = !DILocation(line: 340, column: 32, scope: !591)
!622 = !DILocation(line: 340, column: 27, scope: !591)
!623 = !DILocation(line: 340, column: 49, scope: !591)
!624 = !DILocation(line: 340, column: 47, scope: !591, atomGroup: 18, atomRank: 2)
!625 = !DILocation(line: 340, column: 19, scope: !591)
!626 = !DILocation(line: 340, column: 25, scope: !591, atomGroup: 18, atomRank: 1)
!627 = !DILocation(line: 341, column: 32, scope: !591)
!628 = !DILocation(line: 341, column: 27, scope: !591)
!629 = !DILocation(line: 341, column: 42, scope: !591)
!630 = !DILocation(line: 341, column: 40, scope: !591, atomGroup: 19, atomRank: 2)
!631 = !DILocation(line: 341, column: 19, scope: !591)
!632 = !DILocation(line: 341, column: 25, scope: !591, atomGroup: 19, atomRank: 1)
!633 = !DILocation(line: 342, column: 32, scope: !591)
!634 = !DILocation(line: 342, column: 27, scope: !591)
!635 = !DILocation(line: 342, column: 47, scope: !591)
!636 = !DILocation(line: 342, column: 45, scope: !591, atomGroup: 20, atomRank: 2)
!637 = !DILocation(line: 342, column: 19, scope: !591)
!638 = !DILocation(line: 342, column: 25, scope: !591, atomGroup: 20, atomRank: 1)
!639 = !DILocation(line: 343, column: 32, scope: !591)
!640 = !DILocation(line: 343, column: 27, scope: !591)
!641 = !DILocation(line: 343, column: 43, scope: !591)
!642 = !DILocation(line: 343, column: 41, scope: !591, atomGroup: 21, atomRank: 2)
!643 = !DILocation(line: 343, column: 19, scope: !591)
!644 = !DILocation(line: 343, column: 25, scope: !591, atomGroup: 21, atomRank: 1)
!645 = !DILocation(line: 344, column: 32, scope: !591)
!646 = !DILocation(line: 344, column: 27, scope: !591)
!647 = !DILocation(line: 344, column: 42, scope: !591)
!648 = !DILocation(line: 344, column: 40, scope: !591, atomGroup: 22, atomRank: 2)
!649 = !DILocation(line: 344, column: 19, scope: !591)
!650 = !DILocation(line: 344, column: 25, scope: !591, atomGroup: 22, atomRank: 1)
!651 = !DILocation(line: 345, column: 33, scope: !591)
!652 = !DILocation(line: 345, column: 28, scope: !591)
!653 = !DILocation(line: 345, column: 43, scope: !591)
!654 = !DILocation(line: 345, column: 41, scope: !591, atomGroup: 23, atomRank: 2)
!655 = !DILocation(line: 345, column: 20, scope: !591)
!656 = !DILocation(line: 345, column: 26, scope: !591, atomGroup: 23, atomRank: 1)
!657 = !DILocation(line: 346, column: 33, scope: !591)
!658 = !DILocation(line: 346, column: 28, scope: !591)
!659 = !DILocation(line: 346, column: 44, scope: !591)
!660 = !DILocation(line: 346, column: 42, scope: !591, atomGroup: 24, atomRank: 2)
!661 = !DILocation(line: 346, column: 20, scope: !591)
!662 = !DILocation(line: 346, column: 26, scope: !591, atomGroup: 24, atomRank: 1)
!663 = !DILocation(line: 347, column: 33, scope: !591)
!664 = !DILocation(line: 347, column: 28, scope: !591)
!665 = !DILocation(line: 347, column: 44, scope: !591)
!666 = !DILocation(line: 347, column: 42, scope: !591, atomGroup: 25, atomRank: 2)
!667 = !DILocation(line: 347, column: 20, scope: !591)
!668 = !DILocation(line: 347, column: 26, scope: !591, atomGroup: 25, atomRank: 1)
!669 = !DILocation(line: 348, column: 33, scope: !591)
!670 = !DILocation(line: 348, column: 28, scope: !591)
!671 = !DILocation(line: 348, column: 43, scope: !591)
!672 = !DILocation(line: 348, column: 41, scope: !591, atomGroup: 26, atomRank: 2)
!673 = !DILocation(line: 348, column: 20, scope: !591)
!674 = !DILocation(line: 348, column: 26, scope: !591, atomGroup: 26, atomRank: 1)
!675 = !DILocation(line: 349, column: 33, scope: !591)
!676 = !DILocation(line: 349, column: 28, scope: !591)
!677 = !DILocation(line: 349, column: 48, scope: !591)
!678 = !DILocation(line: 349, column: 46, scope: !591, atomGroup: 27, atomRank: 2)
!679 = !DILocation(line: 349, column: 20, scope: !591)
!680 = !DILocation(line: 349, column: 26, scope: !591, atomGroup: 27, atomRank: 1)
!681 = !DILocation(line: 350, column: 33, scope: !591)
!682 = !DILocation(line: 350, column: 28, scope: !591)
!683 = !DILocation(line: 350, column: 47, scope: !591)
!684 = !DILocation(line: 350, column: 45, scope: !591, atomGroup: 28, atomRank: 2)
!685 = !DILocation(line: 350, column: 20, scope: !591)
!686 = !DILocation(line: 350, column: 26, scope: !591, atomGroup: 28, atomRank: 1)
!687 = !DILocation(line: 351, column: 30, scope: !591)
!688 = !DILocation(line: 351, column: 25, scope: !591)
!689 = !DILocation(line: 351, column: 43, scope: !591)
!690 = !DILocation(line: 351, column: 41, scope: !591, atomGroup: 29, atomRank: 2)
!691 = !DILocation(line: 351, column: 9, scope: !591)
!692 = !DILocation(line: 351, column: 23, scope: !591, atomGroup: 29, atomRank: 1)
!693 = !DILocation(line: 352, column: 25, scope: !591)
!694 = !DILocation(line: 352, column: 43, scope: !591)
!695 = !DILocation(line: 352, column: 41, scope: !591, atomGroup: 30, atomRank: 2)
!696 = !DILocation(line: 352, column: 9, scope: !591)
!697 = !DILocation(line: 352, column: 23, scope: !591, atomGroup: 30, atomRank: 1)
!698 = !DILocation(line: 353, column: 25, scope: !591)
!699 = !DILocation(line: 353, column: 43, scope: !591)
!700 = !DILocation(line: 353, column: 41, scope: !591, atomGroup: 31, atomRank: 2)
!701 = !DILocation(line: 353, column: 9, scope: !591)
!702 = !DILocation(line: 353, column: 23, scope: !591, atomGroup: 31, atomRank: 1)
!703 = !DILocation(line: 354, column: 30, scope: !591)
!704 = !DILocation(line: 354, column: 25, scope: !591)
!705 = !DILocation(line: 354, column: 48, scope: !591)
!706 = !DILocation(line: 354, column: 46, scope: !591, atomGroup: 32, atomRank: 2)
!707 = !DILocation(line: 354, column: 9, scope: !591)
!708 = !DILocation(line: 354, column: 23, scope: !591, atomGroup: 32, atomRank: 1)
!709 = !DILocation(line: 355, column: 25, scope: !591)
!710 = !DILocation(line: 355, column: 48, scope: !591)
!711 = !DILocation(line: 355, column: 46, scope: !591, atomGroup: 33, atomRank: 2)
!712 = !DILocation(line: 355, column: 9, scope: !591)
!713 = !DILocation(line: 355, column: 23, scope: !591, atomGroup: 33, atomRank: 1)
!714 = !DILocation(line: 356, column: 25, scope: !591)
!715 = !DILocation(line: 356, column: 48, scope: !591)
!716 = !DILocation(line: 356, column: 46, scope: !591, atomGroup: 34, atomRank: 2)
!717 = !DILocation(line: 356, column: 9, scope: !591)
!718 = !DILocation(line: 356, column: 23, scope: !591, atomGroup: 34, atomRank: 1)
!719 = !DILocation(line: 357, column: 33, scope: !591)
!720 = !DILocation(line: 357, column: 28, scope: !591)
!721 = !DILocation(line: 357, column: 43, scope: !591)
!722 = !DILocation(line: 357, column: 41, scope: !591, atomGroup: 35, atomRank: 2)
!723 = !DILocation(line: 357, column: 20, scope: !591)
!724 = !DILocation(line: 357, column: 26, scope: !591, atomGroup: 35, atomRank: 1)
!725 = !DILocation(line: 358, column: 33, scope: !591)
!726 = !DILocation(line: 358, column: 28, scope: !591)
!727 = !DILocation(line: 358, column: 48, scope: !591)
!728 = !DILocation(line: 358, column: 46, scope: !591, atomGroup: 36, atomRank: 2)
!729 = !DILocation(line: 358, column: 20, scope: !591)
!730 = !DILocation(line: 358, column: 26, scope: !591, atomGroup: 36, atomRank: 1)
!731 = !DILocation(line: 359, column: 33, scope: !591)
!732 = !DILocation(line: 359, column: 28, scope: !591)
!733 = !DILocation(line: 359, column: 43, scope: !591)
!734 = !DILocation(line: 359, column: 41, scope: !591, atomGroup: 37, atomRank: 2)
!735 = !DILocation(line: 359, column: 20, scope: !591)
!736 = !DILocation(line: 359, column: 26, scope: !591, atomGroup: 37, atomRank: 1)
!737 = !DILocation(line: 360, column: 33, scope: !591)
!738 = !DILocation(line: 360, column: 28, scope: !591)
!739 = !DILocation(line: 360, column: 48, scope: !591)
!740 = !DILocation(line: 360, column: 46, scope: !591, atomGroup: 38, atomRank: 2)
!741 = !DILocation(line: 360, column: 20, scope: !591)
!742 = !DILocation(line: 360, column: 26, scope: !591, atomGroup: 38, atomRank: 1)
!743 = !DILocation(line: 361, column: 30, scope: !591)
!744 = !DILocation(line: 361, column: 25, scope: !591)
!745 = !DILocation(line: 361, column: 44, scope: !591)
!746 = !DILocation(line: 361, column: 42, scope: !591, atomGroup: 39, atomRank: 2)
!747 = !DILocation(line: 361, column: 9, scope: !591)
!748 = !DILocation(line: 361, column: 23, scope: !591, atomGroup: 39, atomRank: 1)
!749 = !DILocation(line: 362, column: 25, scope: !591)
!750 = !DILocation(line: 362, column: 44, scope: !591)
!751 = !DILocation(line: 362, column: 42, scope: !591, atomGroup: 40, atomRank: 2)
!752 = !DILocation(line: 362, column: 21, scope: !591)
!753 = !DILocation(line: 362, column: 23, scope: !591, atomGroup: 40, atomRank: 1)
!754 = !DILocation(line: 363, column: 30, scope: !591)
!755 = !DILocation(line: 363, column: 25, scope: !591)
!756 = !DILocation(line: 363, column: 45, scope: !591)
!757 = !DILocation(line: 363, column: 43, scope: !591, atomGroup: 41, atomRank: 2)
!758 = !DILocation(line: 363, column: 17, scope: !591)
!759 = !DILocation(line: 363, column: 23, scope: !591, atomGroup: 41, atomRank: 1)
!760 = !DILocation(line: 364, column: 33, scope: !591)
!761 = !DILocation(line: 364, column: 27, scope: !591)
!762 = !DILocation(line: 364, column: 46, scope: !591)
!763 = !DILocation(line: 364, column: 44, scope: !591, atomGroup: 42, atomRank: 2)
!764 = !DILocation(line: 364, column: 9, scope: !591)
!765 = !DILocation(line: 364, column: 25, scope: !591, atomGroup: 42, atomRank: 1)
!766 = !DILocation(line: 365, column: 27, scope: !591)
!767 = !DILocation(line: 365, column: 46, scope: !591)
!768 = !DILocation(line: 365, column: 44, scope: !591, atomGroup: 43, atomRank: 2)
!769 = !DILocation(line: 365, column: 23, scope: !591)
!770 = !DILocation(line: 365, column: 25, scope: !591, atomGroup: 43, atomRank: 1)
!771 = !DILocation(line: 366, column: 33, scope: !591)
!772 = !DILocation(line: 366, column: 27, scope: !591)
!773 = !DILocation(line: 366, column: 46, scope: !591)
!774 = !DILocation(line: 366, column: 44, scope: !591, atomGroup: 44, atomRank: 2)
!775 = !DILocation(line: 366, column: 9, scope: !591)
!776 = !DILocation(line: 366, column: 25, scope: !591, atomGroup: 44, atomRank: 1)
!777 = !DILocation(line: 367, column: 27, scope: !591)
!778 = !DILocation(line: 367, column: 46, scope: !591)
!779 = !DILocation(line: 367, column: 44, scope: !591, atomGroup: 45, atomRank: 2)
!780 = !DILocation(line: 367, column: 23, scope: !591)
!781 = !DILocation(line: 367, column: 25, scope: !591, atomGroup: 45, atomRank: 1)
!782 = !DILocation(line: 368, column: 33, scope: !591)
!783 = !DILocation(line: 368, column: 27, scope: !591)
!784 = !DILocation(line: 368, column: 46, scope: !591)
!785 = !DILocation(line: 368, column: 44, scope: !591, atomGroup: 46, atomRank: 2)
!786 = !DILocation(line: 368, column: 9, scope: !591)
!787 = !DILocation(line: 368, column: 25, scope: !591, atomGroup: 46, atomRank: 1)
!788 = !DILocation(line: 369, column: 27, scope: !591)
!789 = !DILocation(line: 369, column: 46, scope: !591)
!790 = !DILocation(line: 369, column: 44, scope: !591, atomGroup: 47, atomRank: 2)
!791 = !DILocation(line: 369, column: 23, scope: !591)
!792 = !DILocation(line: 369, column: 25, scope: !591, atomGroup: 47, atomRank: 1)
!793 = !DILocation(line: 370, column: 34, scope: !591)
!794 = !DILocation(line: 370, column: 28, scope: !591)
!795 = !DILocation(line: 370, column: 47, scope: !591)
!796 = !DILocation(line: 370, column: 45, scope: !591, atomGroup: 48, atomRank: 2)
!797 = !DILocation(line: 370, column: 20, scope: !591)
!798 = !DILocation(line: 370, column: 26, scope: !591, atomGroup: 48, atomRank: 1)
!799 = !DILocation(line: 371, column: 34, scope: !591)
!800 = !DILocation(line: 371, column: 28, scope: !591)
!801 = !DILocation(line: 371, column: 45, scope: !591)
!802 = !DILocation(line: 371, column: 43, scope: !591, atomGroup: 49, atomRank: 2)
!803 = !DILocation(line: 371, column: 20, scope: !591)
!804 = !DILocation(line: 371, column: 26, scope: !591, atomGroup: 49, atomRank: 1)
!805 = !DILocation(line: 372, column: 34, scope: !591)
!806 = !DILocation(line: 372, column: 28, scope: !591)
!807 = !DILocation(line: 372, column: 45, scope: !591)
!808 = !DILocation(line: 372, column: 43, scope: !591, atomGroup: 50, atomRank: 2)
!809 = !DILocation(line: 372, column: 20, scope: !591)
!810 = !DILocation(line: 372, column: 26, scope: !591, atomGroup: 50, atomRank: 1)
!811 = !DILocation(line: 373, column: 19, scope: !591)
!812 = !DILocation(line: 373, column: 34, scope: !591)
!813 = !DILocation(line: 373, column: 33, scope: !591)
!814 = !DILocation(line: 373, column: 50, scope: !591)
!815 = !DILocation(line: 373, column: 49, scope: !591)
!816 = !DILocation(line: 373, column: 9, scope: !591)
!817 = !DILocation(line: 374, column: 19, scope: !591)
!818 = !DILocation(line: 374, column: 40, scope: !591)
!819 = !DILocation(line: 374, column: 34, scope: !591)
!820 = !DILocation(line: 374, column: 33, scope: !591)
!821 = !DILocation(line: 374, column: 50, scope: !591)
!822 = !DILocation(line: 374, column: 49, scope: !591)
!823 = !DILocation(line: 374, column: 9, scope: !591)
!824 = !DILocation(line: 375, column: 19, scope: !591)
!825 = !DILocation(line: 375, column: 40, scope: !591)
!826 = !DILocation(line: 375, column: 34, scope: !591)
!827 = !DILocation(line: 375, column: 33, scope: !591)
!828 = !DILocation(line: 375, column: 55, scope: !591)
!829 = !DILocation(line: 375, column: 54, scope: !591)
!830 = !DILocation(line: 375, column: 9, scope: !591)
!831 = !DILocation(line: 376, column: 19, scope: !591)
!832 = !DILocation(line: 376, column: 40, scope: !591)
!833 = !DILocation(line: 376, column: 34, scope: !591)
!834 = !DILocation(line: 376, column: 33, scope: !591)
!835 = !DILocation(line: 376, column: 55, scope: !591)
!836 = !DILocation(line: 376, column: 54, scope: !591)
!837 = !DILocation(line: 376, column: 9, scope: !591)
!838 = !DILocation(line: 377, column: 5, scope: !591)
!839 = !DILocation(line: 378, column: 1, scope: !551, atomGroup: 51, atomRank: 1)
!840 = !DISubprogram(name: "EftLink_SetKey", scope: !87, file: !87, line: 113, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!841 = !DISubroutineType(types: !842)
!842 = !{null, !479, !33}
!843 = distinct !DISubprogram(name: "EftLink_Update", scope: !44, file: !44, line: 88, type: !45, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !844, keyInstructions: true)
!844 = !{!845, !846, !847, !849, !850}
!845 = !DILocalVariable(name: "task", arg: 1, scope: !843, file: !44, line: 88, type: !47)
!846 = !DILocalVariable(name: "w", scope: !843, file: !44, line: 89, type: !278)
!847 = !DILocalVariable(name: "arg", scope: !843, file: !44, line: 90, type: !848)
!848 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !188, size: 32)
!849 = !DILocalVariable(name: "fade", scope: !843, file: !44, line: 91, type: !17)
!850 = !DILocalVariable(name: "r", scope: !851, file: !44, line: 98, type: !17)
!851 = distinct !DILexicalBlock(scope: !852, file: !44, line: 97, column: 62)
!852 = distinct !DILexicalBlock(scope: !853, file: !44, line: 97, column: 17)
!853 = distinct !DILexicalBlock(scope: !854, file: !44, line: 96, column: 16)
!854 = distinct !DILexicalBlock(scope: !855, file: !44, line: 94, column: 13)
!855 = distinct !DILexicalBlock(scope: !856, file: !44, line: 93, column: 57)
!856 = distinct !DILexicalBlock(scope: !843, file: !44, line: 93, column: 9)
!857 = !DILocation(line: 0, scope: !843)
!858 = !DILocation(line: 89, column: 44, scope: !843)
!859 = !DILocation(line: 89, column: 44, scope: !843, atomGroup: 1, atomRank: 2)
!860 = !DILocation(line: 93, column: 40, scope: !856)
!861 = !DILocation(line: 93, column: 50, scope: !856)
!862 = !DILocation(line: 93, column: 10, scope: !856)
!863 = !DILocation(line: 93, column: 10, scope: !856, atomGroup: 4, atomRank: 2)
!864 = !DILocation(line: 93, column: 9, scope: !856, atomGroup: 4, atomRank: 1)
!865 = !DILocation(line: 94, column: 16, scope: !854)
!866 = !DILocation(line: 94, column: 22, scope: !854, atomGroup: 5, atomRank: 2)
!867 = !DILocation(line: 94, column: 22, scope: !854, atomGroup: 5, atomRank: 1)
!868 = !DILocation(line: 95, column: 22, scope: !869, atomGroup: 6, atomRank: 2)
!869 = distinct !DILexicalBlock(scope: !854, file: !44, line: 94, column: 32)
!870 = !DILocation(line: 95, column: 22, scope: !869, atomGroup: 6, atomRank: 1)
!871 = !DILocation(line: 96, column: 9, scope: !869)
!872 = !DILocation(line: 97, column: 21, scope: !852)
!873 = !DILocation(line: 97, column: 37, scope: !852, atomGroup: 7, atomRank: 1)
!874 = !DILocation(line: 98, column: 28, scope: !851)
!875 = !DILocation(line: 98, column: 38, scope: !851)
!876 = !DILocation(line: 98, column: 33, scope: !851, atomGroup: 9, atomRank: 2)
!877 = !DILocation(line: 0, scope: !851)
!878 = !DILocation(line: 100, column: 23, scope: !879, atomGroup: 10, atomRank: 2)
!879 = distinct !DILexicalBlock(scope: !851, file: !44, line: 100, column: 21)
!880 = !DILocation(line: 100, column: 23, scope: !879, atomGroup: 10, atomRank: 1)
!881 = !DILocation(line: 102, column: 32, scope: !882, atomGroup: 12, atomRank: 2)
!882 = distinct !DILexicalBlock(scope: !879, file: !44, line: 102, column: 28)
!883 = !DILocation(line: 102, column: 28, scope: !882, atomGroup: 12, atomRank: 1)
!884 = !DILocation(line: 104, column: 17, scope: !885)
!885 = distinct !DILexicalBlock(scope: !882, file: !44, line: 102, column: 50)
!886 = !DILocation(line: 105, column: 25, scope: !851, atomGroup: 14, atomRank: 2)
!887 = !DILocation(line: 105, column: 25, scope: !851, atomGroup: 14, atomRank: 1)
!888 = !DILocation(line: 106, column: 29, scope: !889, atomGroup: 15, atomRank: 2)
!889 = distinct !DILexicalBlock(scope: !851, file: !44, line: 106, column: 21)
!890 = !DILocation(line: 106, column: 29, scope: !889, atomGroup: 15, atomRank: 1)
!891 = !DILocation(line: 107, column: 30, scope: !892, atomGroup: 16, atomRank: 2)
!892 = distinct !DILexicalBlock(scope: !889, file: !44, line: 106, column: 39)
!893 = !DILocation(line: 108, column: 30, scope: !892, atomGroup: 17, atomRank: 2)
!894 = !DILocation(line: 108, column: 30, scope: !892, atomGroup: 17, atomRank: 1)
!895 = !DILocation(line: 109, column: 17, scope: !892)
!896 = !DILocation(line: 111, column: 20, scope: !897)
!897 = distinct !DILexicalBlock(scope: !853, file: !44, line: 111, column: 17)
!898 = !DILocation(line: 111, column: 26, scope: !897)
!899 = !DILocation(line: 111, column: 26, scope: !897, atomGroup: 18, atomRank: 2)
!900 = !DILocation(line: 111, column: 26, scope: !897, atomGroup: 18, atomRank: 1)
!901 = !DILocation(line: 112, column: 36, scope: !902)
!902 = distinct !DILexicalBlock(scope: !897, file: !44, line: 111, column: 36)
!903 = !DILocalVariable(name: "w", arg: 1, scope: !904, file: !44, line: 299, type: !479)
!904 = distinct !DISubprogram(name: "EftLink_UpdateGrow", scope: !44, file: !44, line: 299, type: !482, scopeLine: 299, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !905, keyInstructions: true)
!905 = !{!903, !906}
!906 = !DILocalVariable(name: "def", scope: !904, file: !44, line: 300, type: !192)
!907 = !DILocation(line: 0, scope: !904, inlinedAt: !908)
!908 = distinct !DILocation(line: 112, column: 17, scope: !902)
!909 = !DILocation(line: 300, column: 42, scope: !904, inlinedAt: !908)
!910 = !DILocation(line: 300, column: 46, scope: !904, inlinedAt: !908, atomGroup: 1, atomRank: 2)
!911 = !DILocation(line: 302, column: 12, scope: !912, inlinedAt: !908)
!912 = distinct !DILexicalBlock(scope: !904, file: !44, line: 302, column: 9)
!913 = !DILocation(line: 302, column: 26, scope: !912, inlinedAt: !908)
!914 = !DILocation(line: 302, column: 21, scope: !912, inlinedAt: !908)
!915 = !DILocation(line: 302, column: 41, scope: !912, inlinedAt: !908)
!916 = !DILocation(line: 302, column: 34, scope: !912, inlinedAt: !908, atomGroup: 2, atomRank: 2)
!917 = !DILocation(line: 0, scope: !912, inlinedAt: !908)
!918 = !DILocation(line: 309, column: 17, scope: !904, inlinedAt: !908, atomGroup: 7, atomRank: 2)
!919 = !DILocation(line: 309, column: 17, scope: !904, inlinedAt: !908, atomGroup: 7, atomRank: 1)
!920 = !DILocation(line: 310, column: 20, scope: !921, inlinedAt: !908, atomGroup: 8, atomRank: 2)
!921 = distinct !DILexicalBlock(scope: !904, file: !44, line: 310, column: 9)
!922 = !DILocation(line: 310, column: 20, scope: !921, inlinedAt: !908, atomGroup: 8, atomRank: 1)
!923 = !DILocation(line: 114, column: 20, scope: !924)
!924 = distinct !DILexicalBlock(scope: !853, file: !44, line: 114, column: 17)
!925 = !DILocation(line: 311, column: 12, scope: !926, inlinedAt: !908)
!926 = distinct !DILexicalBlock(scope: !921, file: !44, line: 310, column: 36)
!927 = !DILocation(line: 311, column: 18, scope: !926, inlinedAt: !908)
!928 = !DILocation(line: 311, column: 18, scope: !926, inlinedAt: !908, atomGroup: 9, atomRank: 2)
!929 = !DILocation(line: 311, column: 18, scope: !926, inlinedAt: !908, atomGroup: 9, atomRank: 1)
!930 = !DILocation(line: 312, column: 5, scope: !926, inlinedAt: !908)
!931 = !DILocation(line: 114, column: 26, scope: !924)
!932 = !DILocation(line: 114, column: 26, scope: !924, atomGroup: 19, atomRank: 2)
!933 = !DILocation(line: 114, column: 26, scope: !924, atomGroup: 19, atomRank: 1)
!934 = !DILocation(line: 115, column: 36, scope: !935)
!935 = distinct !DILexicalBlock(scope: !924, file: !44, line: 114, column: 36)
!936 = !DILocation(line: 115, column: 17, scope: !935)
!937 = !DILocation(line: 117, column: 22, scope: !938)
!938 = distinct !DILexicalBlock(scope: !853, file: !44, line: 117, column: 17)
!939 = !DILocation(line: 116, column: 13, scope: !935)
!940 = !DILocation(line: 117, column: 28, scope: !938)
!941 = !DILocation(line: 117, column: 28, scope: !938, atomGroup: 20, atomRank: 2)
!942 = !DILocation(line: 117, column: 17, scope: !938, atomGroup: 20, atomRank: 1)
!943 = !DILocation(line: 118, column: 31, scope: !944)
!944 = distinct !DILexicalBlock(scope: !938, file: !44, line: 117, column: 39)
!945 = !DILocation(line: 118, column: 17, scope: !944)
!946 = !DILocation(line: 119, column: 13, scope: !944)
!947 = !DILocation(line: 120, column: 31, scope: !853)
!948 = !DILocation(line: 120, column: 13, scope: !853)
!949 = !DILocation(line: 121, column: 16, scope: !853)
!950 = !DILocation(line: 121, column: 21, scope: !853)
!951 = !DILocation(line: 121, column: 21, scope: !853, atomGroup: 21, atomRank: 2)
!952 = !DILocation(line: 121, column: 21, scope: !853, atomGroup: 21, atomRank: 1)
!953 = !DILocation(line: 122, column: 20, scope: !954)
!954 = distinct !DILexicalBlock(scope: !853, file: !44, line: 122, column: 17)
!955 = !DILocation(line: 122, column: 26, scope: !954)
!956 = !DILocation(line: 122, column: 26, scope: !954, atomGroup: 22, atomRank: 2)
!957 = !DILocation(line: 122, column: 26, scope: !954, atomGroup: 22, atomRank: 1)
!958 = !DILocation(line: 123, column: 17, scope: !959)
!959 = distinct !DILexicalBlock(scope: !954, file: !44, line: 122, column: 36)
!960 = !DILocation(line: 124, column: 24, scope: !961)
!961 = distinct !DILexicalBlock(scope: !959, file: !44, line: 124, column: 21)
!962 = !DILocation(line: 124, column: 35, scope: !961)
!963 = !DILocation(line: 124, column: 29, scope: !961, atomGroup: 23, atomRank: 2)
!964 = !DILocation(line: 124, column: 29, scope: !961, atomGroup: 23, atomRank: 1)
!965 = !DILocation(line: 125, column: 21, scope: !966)
!966 = distinct !DILexicalBlock(scope: !961, file: !44, line: 124, column: 43)
!967 = !DILocation(line: 126, column: 30, scope: !966)
!968 = !DILocation(line: 126, column: 30, scope: !966, atomGroup: 24, atomRank: 2)
!969 = !DILocation(line: 126, column: 30, scope: !966, atomGroup: 24, atomRank: 1)
!970 = !DILocation(line: 129, column: 49, scope: !971)
!971 = distinct !DILexicalBlock(scope: !853, file: !44, line: 129, column: 17)
!972 = !DILocation(line: 127, column: 17, scope: !966)
!973 = !DILocation(line: 129, column: 22, scope: !971)
!974 = !DILocation(line: 129, column: 27, scope: !971)
!975 = !DILocation(line: 129, column: 43, scope: !971, atomGroup: 25, atomRank: 2)
!976 = !DILocation(line: 129, column: 54, scope: !971, atomGroup: 25, atomRank: 1)
!977 = !DILocation(line: 136, column: 20, scope: !978)
!978 = distinct !DILexicalBlock(scope: !853, file: !44, line: 136, column: 17)
!979 = !DILocation(line: 130, column: 24, scope: !980)
!980 = distinct !DILexicalBlock(scope: !981, file: !44, line: 130, column: 21)
!981 = distinct !DILexicalBlock(scope: !971, file: !44, line: 129, column: 77)
!982 = !DILocation(line: 130, column: 32, scope: !980, atomGroup: 27, atomRank: 2)
!983 = !DILocation(line: 0, scope: !980)
!984 = !DILocation(line: 130, column: 32, scope: !980, atomGroup: 27, atomRank: 1)
!985 = !DILocation(line: 131, column: 30, scope: !986, atomGroup: 28, atomRank: 2)
!986 = distinct !DILexicalBlock(scope: !980, file: !44, line: 130, column: 42)
!987 = !DILocation(line: 131, column: 30, scope: !986, atomGroup: 28, atomRank: 1)
!988 = !DILocation(line: 132, column: 17, scope: !986)
!989 = !DILocation(line: 133, column: 30, scope: !990, atomGroup: 29, atomRank: 2)
!990 = distinct !DILexicalBlock(scope: !980, file: !44, line: 132, column: 24)
!991 = !DILocation(line: 133, column: 30, scope: !990, atomGroup: 29, atomRank: 1)
!992 = !DILocation(line: 136, column: 26, scope: !978)
!993 = !DILocation(line: 136, column: 26, scope: !978, atomGroup: 30, atomRank: 2)
!994 = !DILocation(line: 136, column: 26, scope: !978, atomGroup: 30, atomRank: 1)
!995 = !DILocation(line: 137, column: 20, scope: !996)
!996 = distinct !DILexicalBlock(scope: !978, file: !44, line: 136, column: 36)
!997 = !DILocation(line: 137, column: 30, scope: !996)
!998 = !DILocation(line: 137, column: 30, scope: !996, atomGroup: 31, atomRank: 2)
!999 = !DILocation(line: 137, column: 30, scope: !996, atomGroup: 31, atomRank: 1)
!1000 = !DILocation(line: 138, column: 34, scope: !1001, atomGroup: 32, atomRank: 2)
!1001 = distinct !DILexicalBlock(scope: !996, file: !44, line: 138, column: 21)
!1002 = !DILocation(line: 138, column: 34, scope: !1001, atomGroup: 32, atomRank: 1)
!1003 = !DILocation(line: 139, column: 30, scope: !1004, atomGroup: 33, atomRank: 2)
!1004 = distinct !DILexicalBlock(scope: !1001, file: !44, line: 138, column: 45)
!1005 = !DILocation(line: 139, column: 30, scope: !1004, atomGroup: 33, atomRank: 1)
!1006 = !DILocation(line: 140, column: 36, scope: !1007)
!1007 = distinct !DILexicalBlock(scope: !1004, file: !44, line: 140, column: 25)
!1008 = !DILocation(line: 140, column: 36, scope: !1007, atomGroup: 34, atomRank: 2)
!1009 = !DILocation(line: 140, column: 25, scope: !1007, atomGroup: 34, atomRank: 1)
!1010 = !DILocation(line: 141, column: 34, scope: !1011, atomGroup: 35, atomRank: 2)
!1011 = distinct !DILexicalBlock(scope: !1007, file: !44, line: 140, column: 47)
!1012 = !DILocation(line: 141, column: 34, scope: !1011, atomGroup: 35, atomRank: 1)
!1013 = !DILocation(line: 142, column: 21, scope: !1011)
!1014 = !DILocation(line: 145, column: 21, scope: !1015)
!1015 = distinct !DILexicalBlock(scope: !853, file: !44, line: 145, column: 17)
!1016 = !DILocation(line: 145, column: 27, scope: !1015)
!1017 = !DILocation(line: 145, column: 27, scope: !1015, atomGroup: 36, atomRank: 2)
!1018 = !DILocation(line: 145, column: 37, scope: !1015, atomGroup: 36, atomRank: 1)
!1019 = !DILocation(line: 145, column: 43, scope: !1015)
!1020 = !DILocation(line: 145, column: 48, scope: !1015, atomGroup: 37, atomRank: 2)
!1021 = !DILocation(line: 145, column: 37, scope: !1015, atomGroup: 37, atomRank: 1)
!1022 = !DILocation(line: 146, column: 26, scope: !1023, atomGroup: 38, atomRank: 2)
!1023 = distinct !DILexicalBlock(scope: !1015, file: !44, line: 145, column: 54)
!1024 = !DILocation(line: 147, column: 26, scope: !1023, atomGroup: 39, atomRank: 2)
!1025 = !DILocation(line: 147, column: 26, scope: !1023, atomGroup: 39, atomRank: 1)
!1026 = !DILocation(line: 148, column: 13, scope: !1023)
!1027 = !DILocation(line: 149, column: 21, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !853, file: !44, line: 149, column: 17)
!1029 = !DILocation(line: 149, column: 37, scope: !1028, atomGroup: 40, atomRank: 1)
!1030 = !DILocation(line: 150, column: 17, scope: !1031)
!1031 = distinct !DILexicalBlock(scope: !1028, file: !44, line: 149, column: 61)
!1032 = !DILocation(line: 151, column: 13, scope: !1031)
!1033 = !DILocation(line: 154, column: 14, scope: !1034)
!1034 = distinct !DILexicalBlock(scope: !843, file: !44, line: 154, column: 9)
!1035 = !DILocation(line: 154, column: 9, scope: !1034, atomGroup: 42, atomRank: 1)
!1036 = !DILocation(line: 156, column: 30, scope: !1037)
!1037 = distinct !DILexicalBlock(scope: !1038, file: !44, line: 155, column: 35)
!1038 = distinct !DILexicalBlock(scope: !1039, file: !44, line: 155, column: 13)
!1039 = distinct !DILexicalBlock(scope: !1034, file: !44, line: 154, column: 31)
!1040 = !DILocation(line: 156, column: 13, scope: !1037)
!1041 = !DILocation(line: 157, column: 9, scope: !1037)
!1042 = !DILocation(line: 159, column: 1, scope: !843, atomGroup: 44, atomRank: 1)
!1043 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !87, file: !87, line: 67, type: !1044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1044 = !DISubroutineType(types: !1045)
!1045 = !{!33, !33, !33}
!1046 = !DILocation(line: 0, scope: !904)
!1047 = !DILocation(line: 300, column: 42, scope: !904)
!1048 = !DILocation(line: 300, column: 46, scope: !904, atomGroup: 1, atomRank: 2)
!1049 = !DILocation(line: 302, column: 12, scope: !912)
!1050 = !DILocation(line: 302, column: 26, scope: !912)
!1051 = !DILocation(line: 302, column: 21, scope: !912)
!1052 = !DILocation(line: 302, column: 41, scope: !912)
!1053 = !DILocation(line: 302, column: 34, scope: !912, atomGroup: 2, atomRank: 2)
!1054 = !DILocation(line: 0, scope: !912)
!1055 = !DILocation(line: 309, column: 17, scope: !904, atomGroup: 7, atomRank: 2)
!1056 = !DILocation(line: 309, column: 17, scope: !904, atomGroup: 7, atomRank: 1)
!1057 = !DILocation(line: 310, column: 20, scope: !921, atomGroup: 8, atomRank: 2)
!1058 = !DILocation(line: 310, column: 20, scope: !921, atomGroup: 8, atomRank: 1)
!1059 = !DILocation(line: 311, column: 12, scope: !926)
!1060 = !DILocation(line: 311, column: 18, scope: !926)
!1061 = !DILocation(line: 311, column: 18, scope: !926, atomGroup: 9, atomRank: 2)
!1062 = !DILocation(line: 311, column: 18, scope: !926, atomGroup: 9, atomRank: 1)
!1063 = !DILocation(line: 312, column: 5, scope: !926)
!1064 = !DILocation(line: 313, column: 1, scope: !904, atomGroup: 10, atomRank: 1)
!1065 = distinct !DISubprogram(name: "EftLink_UpdateKeys", scope: !44, file: !44, line: 382, type: !482, scopeLine: 382, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1066, keyInstructions: true)
!1066 = !{!1067, !1068, !1069, !1070, !1071, !1072, !1073}
!1067 = !DILocalVariable(name: "w", arg: 1, scope: !1065, file: !44, line: 382, type: !479)
!1068 = !DILocalVariable(name: "tmp", scope: !1065, file: !44, line: 383, type: !10)
!1069 = !DILocalVariable(name: "k", scope: !1065, file: !44, line: 384, type: !33)
!1070 = !DILocalVariable(name: "def", scope: !1065, file: !44, line: 385, type: !192)
!1071 = !DILocalVariable(name: "def2", scope: !1065, file: !44, line: 386, type: !242)
!1072 = !DILocalVariable(name: "t", scope: !1065, file: !44, line: 387, type: !17)
!1073 = !DILocalVariable(name: "p", scope: !1065, file: !44, line: 388, type: !27)
!1074 = distinct !DIAssignID()
!1075 = !DILocation(line: 0, scope: !1065)
!1076 = !DILocation(line: 383, column: 5, scope: !1065)
!1077 = !DILocation(line: 385, column: 42, scope: !1065)
!1078 = !DILocation(line: 385, column: 46, scope: !1065, atomGroup: 1, atomRank: 2)
!1079 = !DILocation(line: 386, column: 48, scope: !1065)
!1080 = !DILocation(line: 386, column: 48, scope: !1065, atomGroup: 2, atomRank: 2)
!1081 = !DILocation(line: 390, column: 5, scope: !1065)
!1082 = !DILocation(line: 392, column: 14, scope: !1083)
!1083 = distinct !DILexicalBlock(scope: !1065, file: !44, line: 392, column: 9)
!1084 = !DILocation(line: 392, column: 20, scope: !1083)
!1085 = !DILocation(line: 392, column: 20, scope: !1083, atomGroup: 5, atomRank: 2)
!1086 = !DILocation(line: 0, scope: !1083)
!1087 = !DILocation(line: 392, column: 9, scope: !1083, atomGroup: 5, atomRank: 1)
!1088 = !DILocation(line: 393, column: 21, scope: !1089, atomGroup: 6, atomRank: 2)
!1089 = distinct !DILexicalBlock(scope: !1083, file: !44, line: 392, column: 31)
!1090 = !DILocation(line: 394, column: 5, scope: !1089)
!1091 = !DILocation(line: 396, column: 22, scope: !1092)
!1092 = distinct !DILexicalBlock(scope: !1083, file: !44, line: 394, column: 12)
!1093 = !DILocation(line: 396, column: 43, scope: !1092)
!1094 = !DILocation(line: 396, column: 50, scope: !1092)
!1095 = !DILocation(line: 396, column: 37, scope: !1092, atomGroup: 8, atomRank: 2)
!1096 = !DILocation(line: 398, column: 21, scope: !1065)
!1097 = !DILocation(line: 398, column: 39, scope: !1065)
!1098 = !DILocation(line: 398, column: 46, scope: !1065)
!1099 = !DILocation(line: 398, column: 52, scope: !1065)
!1100 = !DILocation(line: 398, column: 34, scope: !1065, atomGroup: 9, atomRank: 2)
!1101 = !DILocation(line: 398, column: 19, scope: !1065, atomGroup: 9, atomRank: 1)
!1102 = !DILocation(line: 399, column: 26, scope: !1065)
!1103 = !DILocation(line: 399, column: 21, scope: !1065)
!1104 = !DILocation(line: 399, column: 41, scope: !1065)
!1105 = !DILocation(line: 399, column: 51, scope: !1065)
!1106 = !DILocation(line: 399, column: 57, scope: !1065)
!1107 = !DILocation(line: 399, column: 39, scope: !1065, atomGroup: 10, atomRank: 2)
!1108 = !DILocation(line: 399, column: 19, scope: !1065, atomGroup: 10, atomRank: 1)
!1109 = !DILocation(line: 400, column: 26, scope: !1065)
!1110 = !DILocation(line: 400, column: 21, scope: !1065)
!1111 = !DILocation(line: 400, column: 36, scope: !1065)
!1112 = !DILocation(line: 400, column: 46, scope: !1065)
!1113 = !DILocation(line: 400, column: 52, scope: !1065)
!1114 = !DILocation(line: 400, column: 34, scope: !1065, atomGroup: 11, atomRank: 2)
!1115 = !DILocation(line: 400, column: 19, scope: !1065, atomGroup: 11, atomRank: 1)
!1116 = !DILocation(line: 401, column: 26, scope: !1065)
!1117 = !DILocation(line: 401, column: 21, scope: !1065)
!1118 = !DILocation(line: 401, column: 41, scope: !1065)
!1119 = !DILocation(line: 401, column: 51, scope: !1065)
!1120 = !DILocation(line: 401, column: 57, scope: !1065)
!1121 = !DILocation(line: 401, column: 39, scope: !1065, atomGroup: 12, atomRank: 2)
!1122 = !DILocation(line: 401, column: 19, scope: !1065, atomGroup: 12, atomRank: 1)
!1123 = !DILocation(line: 402, column: 26, scope: !1065)
!1124 = !DILocation(line: 402, column: 21, scope: !1065)
!1125 = !DILocation(line: 402, column: 38, scope: !1065)
!1126 = !DILocation(line: 402, column: 48, scope: !1065)
!1127 = !DILocation(line: 402, column: 54, scope: !1065)
!1128 = !DILocation(line: 402, column: 36, scope: !1065, atomGroup: 13, atomRank: 2)
!1129 = !DILocation(line: 402, column: 19, scope: !1065, atomGroup: 13, atomRank: 1)
!1130 = !DILocation(line: 403, column: 26, scope: !1065)
!1131 = !DILocation(line: 403, column: 21, scope: !1065)
!1132 = !DILocation(line: 403, column: 43, scope: !1065)
!1133 = !DILocation(line: 403, column: 53, scope: !1065)
!1134 = !DILocation(line: 403, column: 59, scope: !1065)
!1135 = !DILocation(line: 403, column: 41, scope: !1065, atomGroup: 14, atomRank: 2)
!1136 = !DILocation(line: 403, column: 19, scope: !1065, atomGroup: 14, atomRank: 1)
!1137 = !DILocation(line: 404, column: 26, scope: !1065)
!1138 = !DILocation(line: 404, column: 21, scope: !1065)
!1139 = !DILocation(line: 404, column: 36, scope: !1065)
!1140 = !DILocation(line: 404, column: 46, scope: !1065)
!1141 = !DILocation(line: 404, column: 52, scope: !1065)
!1142 = !DILocation(line: 404, column: 34, scope: !1065, atomGroup: 15, atomRank: 2)
!1143 = !DILocation(line: 404, column: 19, scope: !1065, atomGroup: 15, atomRank: 1)
!1144 = !DILocation(line: 405, column: 26, scope: !1065)
!1145 = !DILocation(line: 405, column: 21, scope: !1065)
!1146 = !DILocation(line: 405, column: 41, scope: !1065)
!1147 = !DILocation(line: 405, column: 51, scope: !1065)
!1148 = !DILocation(line: 405, column: 57, scope: !1065)
!1149 = !DILocation(line: 405, column: 39, scope: !1065, atomGroup: 16, atomRank: 2)
!1150 = !DILocation(line: 405, column: 19, scope: !1065, atomGroup: 16, atomRank: 1)
!1151 = !DILocation(line: 406, column: 26, scope: !1065)
!1152 = !DILocation(line: 406, column: 21, scope: !1065)
!1153 = !DILocation(line: 406, column: 37, scope: !1065)
!1154 = !DILocation(line: 406, column: 47, scope: !1065)
!1155 = !DILocation(line: 406, column: 53, scope: !1065)
!1156 = !DILocation(line: 406, column: 35, scope: !1065, atomGroup: 17, atomRank: 2)
!1157 = !DILocation(line: 406, column: 19, scope: !1065, atomGroup: 17, atomRank: 1)
!1158 = !DILocation(line: 407, column: 26, scope: !1065)
!1159 = !DILocation(line: 407, column: 21, scope: !1065)
!1160 = !DILocation(line: 407, column: 36, scope: !1065)
!1161 = !DILocation(line: 407, column: 46, scope: !1065)
!1162 = !DILocation(line: 407, column: 52, scope: !1065)
!1163 = !DILocation(line: 407, column: 34, scope: !1065, atomGroup: 18, atomRank: 2)
!1164 = !DILocation(line: 407, column: 19, scope: !1065, atomGroup: 18, atomRank: 1)
!1165 = !DILocation(line: 408, column: 27, scope: !1065)
!1166 = !DILocation(line: 408, column: 22, scope: !1065)
!1167 = !DILocation(line: 408, column: 37, scope: !1065)
!1168 = !DILocation(line: 408, column: 48, scope: !1065)
!1169 = !DILocation(line: 408, column: 54, scope: !1065)
!1170 = !DILocation(line: 408, column: 35, scope: !1065, atomGroup: 19, atomRank: 2)
!1171 = !DILocation(line: 408, column: 20, scope: !1065, atomGroup: 19, atomRank: 1)
!1172 = !DILocation(line: 409, column: 27, scope: !1065)
!1173 = !DILocation(line: 409, column: 22, scope: !1065)
!1174 = !DILocation(line: 409, column: 38, scope: !1065)
!1175 = !DILocation(line: 409, column: 49, scope: !1065)
!1176 = !DILocation(line: 409, column: 55, scope: !1065)
!1177 = !DILocation(line: 409, column: 36, scope: !1065, atomGroup: 20, atomRank: 2)
!1178 = !DILocation(line: 409, column: 20, scope: !1065, atomGroup: 20, atomRank: 1)
!1179 = !DILocation(line: 410, column: 27, scope: !1065)
!1180 = !DILocation(line: 410, column: 22, scope: !1065)
!1181 = !DILocation(line: 410, column: 38, scope: !1065)
!1182 = !DILocation(line: 410, column: 49, scope: !1065)
!1183 = !DILocation(line: 410, column: 55, scope: !1065)
!1184 = !DILocation(line: 410, column: 36, scope: !1065, atomGroup: 21, atomRank: 2)
!1185 = !DILocation(line: 410, column: 20, scope: !1065, atomGroup: 21, atomRank: 1)
!1186 = !DILocation(line: 411, column: 27, scope: !1065)
!1187 = !DILocation(line: 411, column: 22, scope: !1065)
!1188 = !DILocation(line: 411, column: 37, scope: !1065)
!1189 = !DILocation(line: 411, column: 48, scope: !1065)
!1190 = !DILocation(line: 411, column: 54, scope: !1065)
!1191 = !DILocation(line: 411, column: 35, scope: !1065, atomGroup: 22, atomRank: 2)
!1192 = !DILocation(line: 411, column: 20, scope: !1065, atomGroup: 22, atomRank: 1)
!1193 = !DILocation(line: 412, column: 27, scope: !1065)
!1194 = !DILocation(line: 412, column: 22, scope: !1065)
!1195 = !DILocation(line: 412, column: 42, scope: !1065)
!1196 = !DILocation(line: 412, column: 53, scope: !1065)
!1197 = !DILocation(line: 412, column: 59, scope: !1065)
!1198 = !DILocation(line: 412, column: 40, scope: !1065, atomGroup: 23, atomRank: 2)
!1199 = !DILocation(line: 412, column: 20, scope: !1065, atomGroup: 23, atomRank: 1)
!1200 = !DILocation(line: 413, column: 27, scope: !1065)
!1201 = !DILocation(line: 413, column: 22, scope: !1065)
!1202 = !DILocation(line: 413, column: 41, scope: !1065)
!1203 = !DILocation(line: 413, column: 52, scope: !1065)
!1204 = !DILocation(line: 413, column: 58, scope: !1065)
!1205 = !DILocation(line: 413, column: 39, scope: !1065, atomGroup: 24, atomRank: 2)
!1206 = !DILocation(line: 413, column: 20, scope: !1065, atomGroup: 24, atomRank: 1)
!1207 = !DILocation(line: 414, column: 26, scope: !1065)
!1208 = !DILocation(line: 414, column: 21, scope: !1065)
!1209 = !DILocation(line: 414, column: 42, scope: !1065)
!1210 = !DILocation(line: 414, column: 39, scope: !1065)
!1211 = !DILocation(line: 414, column: 53, scope: !1065)
!1212 = !DILocation(line: 414, column: 37, scope: !1065, atomGroup: 25, atomRank: 2)
!1213 = !DILocation(line: 414, column: 19, scope: !1065, atomGroup: 25, atomRank: 1)
!1214 = !DILocation(line: 415, column: 21, scope: !1065)
!1215 = !DILocation(line: 415, column: 39, scope: !1065)
!1216 = !DILocation(line: 415, column: 53, scope: !1065)
!1217 = !DILocation(line: 415, column: 37, scope: !1065, atomGroup: 26, atomRank: 2)
!1218 = !DILocation(line: 415, column: 5, scope: !1065)
!1219 = !DILocation(line: 415, column: 19, scope: !1065, atomGroup: 26, atomRank: 1)
!1220 = !DILocation(line: 416, column: 21, scope: !1065)
!1221 = !DILocation(line: 416, column: 39, scope: !1065)
!1222 = !DILocation(line: 416, column: 53, scope: !1065)
!1223 = !DILocation(line: 416, column: 37, scope: !1065, atomGroup: 27, atomRank: 2)
!1224 = !DILocation(line: 416, column: 5, scope: !1065)
!1225 = !DILocation(line: 416, column: 19, scope: !1065, atomGroup: 27, atomRank: 1)
!1226 = !DILocation(line: 417, column: 26, scope: !1065)
!1227 = !DILocation(line: 417, column: 21, scope: !1065)
!1228 = !DILocation(line: 417, column: 47, scope: !1065)
!1229 = !DILocation(line: 417, column: 44, scope: !1065)
!1230 = !DILocation(line: 417, column: 58, scope: !1065)
!1231 = !DILocation(line: 417, column: 42, scope: !1065, atomGroup: 28, atomRank: 2)
!1232 = !DILocation(line: 417, column: 19, scope: !1065, atomGroup: 28, atomRank: 1)
!1233 = !DILocation(line: 418, column: 21, scope: !1065)
!1234 = !DILocation(line: 418, column: 44, scope: !1065)
!1235 = !DILocation(line: 418, column: 58, scope: !1065)
!1236 = !DILocation(line: 418, column: 42, scope: !1065, atomGroup: 29, atomRank: 2)
!1237 = !DILocation(line: 418, column: 5, scope: !1065)
!1238 = !DILocation(line: 418, column: 19, scope: !1065, atomGroup: 29, atomRank: 1)
!1239 = !DILocation(line: 419, column: 21, scope: !1065)
!1240 = !DILocation(line: 419, column: 44, scope: !1065)
!1241 = !DILocation(line: 419, column: 58, scope: !1065)
!1242 = !DILocation(line: 419, column: 42, scope: !1065, atomGroup: 30, atomRank: 2)
!1243 = !DILocation(line: 419, column: 5, scope: !1065)
!1244 = !DILocation(line: 419, column: 19, scope: !1065, atomGroup: 30, atomRank: 1)
!1245 = !DILocation(line: 420, column: 27, scope: !1065)
!1246 = !DILocation(line: 420, column: 22, scope: !1065)
!1247 = !DILocation(line: 420, column: 40, scope: !1065)
!1248 = !DILocation(line: 420, column: 48, scope: !1065)
!1249 = !DILocation(line: 420, column: 54, scope: !1065)
!1250 = !DILocation(line: 420, column: 35, scope: !1065, atomGroup: 31, atomRank: 2)
!1251 = !DILocation(line: 420, column: 20, scope: !1065, atomGroup: 31, atomRank: 1)
!1252 = !DILocation(line: 421, column: 27, scope: !1065)
!1253 = !DILocation(line: 421, column: 22, scope: !1065)
!1254 = !DILocation(line: 421, column: 42, scope: !1065)
!1255 = !DILocation(line: 421, column: 53, scope: !1065)
!1256 = !DILocation(line: 421, column: 59, scope: !1065)
!1257 = !DILocation(line: 421, column: 40, scope: !1065, atomGroup: 32, atomRank: 2)
!1258 = !DILocation(line: 421, column: 20, scope: !1065, atomGroup: 32, atomRank: 1)
!1259 = !DILocation(line: 422, column: 27, scope: !1065)
!1260 = !DILocation(line: 422, column: 22, scope: !1065)
!1261 = !DILocation(line: 422, column: 37, scope: !1065)
!1262 = !DILocation(line: 422, column: 48, scope: !1065)
!1263 = !DILocation(line: 422, column: 54, scope: !1065)
!1264 = !DILocation(line: 422, column: 35, scope: !1065, atomGroup: 33, atomRank: 2)
!1265 = !DILocation(line: 422, column: 20, scope: !1065, atomGroup: 33, atomRank: 1)
!1266 = !DILocation(line: 423, column: 27, scope: !1065)
!1267 = !DILocation(line: 423, column: 22, scope: !1065)
!1268 = !DILocation(line: 423, column: 42, scope: !1065)
!1269 = !DILocation(line: 423, column: 53, scope: !1065)
!1270 = !DILocation(line: 423, column: 59, scope: !1065)
!1271 = !DILocation(line: 423, column: 40, scope: !1065, atomGroup: 34, atomRank: 2)
!1272 = !DILocation(line: 423, column: 20, scope: !1065, atomGroup: 34, atomRank: 1)
!1273 = !DILocation(line: 424, column: 26, scope: !1065)
!1274 = !DILocation(line: 424, column: 21, scope: !1065)
!1275 = !DILocation(line: 424, column: 43, scope: !1065)
!1276 = !DILocation(line: 424, column: 40, scope: !1065)
!1277 = !DILocation(line: 424, column: 52, scope: !1065)
!1278 = !DILocation(line: 424, column: 54, scope: !1065)
!1279 = !DILocation(line: 424, column: 38, scope: !1065, atomGroup: 35, atomRank: 2)
!1280 = !DILocation(line: 424, column: 19, scope: !1065, atomGroup: 35, atomRank: 1)
!1281 = !DILocation(line: 425, column: 21, scope: !1065)
!1282 = !DILocation(line: 425, column: 52, scope: !1065)
!1283 = !DILocation(line: 425, column: 54, scope: !1065)
!1284 = !DILocation(line: 425, column: 38, scope: !1065, atomGroup: 36, atomRank: 2)
!1285 = !DILocation(line: 425, column: 17, scope: !1065)
!1286 = !DILocation(line: 425, column: 19, scope: !1065, atomGroup: 36, atomRank: 1)
!1287 = !DILocation(line: 426, column: 24, scope: !1065)
!1288 = !DILocation(line: 426, column: 19, scope: !1065)
!1289 = !DILocation(line: 426, column: 42, scope: !1065)
!1290 = !DILocation(line: 426, column: 47, scope: !1065)
!1291 = !DILocation(line: 426, column: 53, scope: !1065)
!1292 = !DILocation(line: 426, column: 37, scope: !1065, atomGroup: 37, atomRank: 2)
!1293 = !DILocation(line: 426, column: 17, scope: !1065, atomGroup: 37, atomRank: 1)
!1294 = !DILocation(line: 427, column: 29, scope: !1065)
!1295 = !DILocation(line: 427, column: 23, scope: !1065)
!1296 = !DILocation(line: 427, column: 45, scope: !1065)
!1297 = !DILocation(line: 427, column: 42, scope: !1065)
!1298 = !DILocation(line: 427, column: 56, scope: !1065)
!1299 = !DILocation(line: 427, column: 58, scope: !1065)
!1300 = !DILocation(line: 427, column: 40, scope: !1065, atomGroup: 38, atomRank: 2)
!1301 = !DILocation(line: 427, column: 21, scope: !1065, atomGroup: 38, atomRank: 1)
!1302 = !DILocation(line: 428, column: 23, scope: !1065)
!1303 = !DILocation(line: 428, column: 56, scope: !1065)
!1304 = !DILocation(line: 428, column: 58, scope: !1065)
!1305 = !DILocation(line: 428, column: 40, scope: !1065, atomGroup: 39, atomRank: 2)
!1306 = !DILocation(line: 428, column: 19, scope: !1065)
!1307 = !DILocation(line: 428, column: 21, scope: !1065, atomGroup: 39, atomRank: 1)
!1308 = !DILocation(line: 429, column: 29, scope: !1065)
!1309 = !DILocation(line: 429, column: 23, scope: !1065)
!1310 = !DILocation(line: 429, column: 42, scope: !1065)
!1311 = !DILocation(line: 429, column: 56, scope: !1065)
!1312 = !DILocation(line: 429, column: 58, scope: !1065)
!1313 = !DILocation(line: 429, column: 40, scope: !1065, atomGroup: 40, atomRank: 2)
!1314 = !DILocation(line: 429, column: 21, scope: !1065, atomGroup: 40, atomRank: 1)
!1315 = !DILocation(line: 430, column: 23, scope: !1065)
!1316 = !DILocation(line: 430, column: 56, scope: !1065)
!1317 = !DILocation(line: 430, column: 58, scope: !1065)
!1318 = !DILocation(line: 430, column: 40, scope: !1065, atomGroup: 41, atomRank: 2)
!1319 = !DILocation(line: 430, column: 19, scope: !1065)
!1320 = !DILocation(line: 430, column: 21, scope: !1065, atomGroup: 41, atomRank: 1)
!1321 = !DILocation(line: 431, column: 29, scope: !1065)
!1322 = !DILocation(line: 431, column: 23, scope: !1065)
!1323 = !DILocation(line: 431, column: 42, scope: !1065)
!1324 = !DILocation(line: 431, column: 56, scope: !1065)
!1325 = !DILocation(line: 431, column: 58, scope: !1065)
!1326 = !DILocation(line: 431, column: 40, scope: !1065, atomGroup: 42, atomRank: 2)
!1327 = !DILocation(line: 431, column: 21, scope: !1065, atomGroup: 42, atomRank: 1)
!1328 = !DILocation(line: 432, column: 23, scope: !1065)
!1329 = !DILocation(line: 432, column: 56, scope: !1065)
!1330 = !DILocation(line: 432, column: 58, scope: !1065)
!1331 = !DILocation(line: 432, column: 40, scope: !1065, atomGroup: 43, atomRank: 2)
!1332 = !DILocation(line: 432, column: 19, scope: !1065)
!1333 = !DILocation(line: 432, column: 21, scope: !1065, atomGroup: 43, atomRank: 1)
!1334 = !DILocation(line: 433, column: 28, scope: !1065)
!1335 = !DILocation(line: 433, column: 22, scope: !1065)
!1336 = !DILocation(line: 433, column: 44, scope: !1065)
!1337 = !DILocation(line: 433, column: 52, scope: !1065)
!1338 = !DILocation(line: 433, column: 58, scope: !1065)
!1339 = !DILocation(line: 433, column: 39, scope: !1065, atomGroup: 44, atomRank: 2)
!1340 = !DILocation(line: 433, column: 20, scope: !1065, atomGroup: 44, atomRank: 1)
!1341 = !DILocation(line: 434, column: 28, scope: !1065)
!1342 = !DILocation(line: 434, column: 22, scope: !1065)
!1343 = !DILocation(line: 434, column: 39, scope: !1065)
!1344 = !DILocation(line: 434, column: 50, scope: !1065)
!1345 = !DILocation(line: 434, column: 56, scope: !1065)
!1346 = !DILocation(line: 434, column: 37, scope: !1065, atomGroup: 45, atomRank: 2)
!1347 = !DILocation(line: 434, column: 20, scope: !1065, atomGroup: 45, atomRank: 1)
!1348 = !DILocation(line: 435, column: 28, scope: !1065)
!1349 = !DILocation(line: 435, column: 22, scope: !1065)
!1350 = !DILocation(line: 435, column: 39, scope: !1065)
!1351 = !DILocation(line: 435, column: 50, scope: !1065)
!1352 = !DILocation(line: 435, column: 56, scope: !1065)
!1353 = !DILocation(line: 435, column: 37, scope: !1065, atomGroup: 46, atomRank: 2)
!1354 = !DILocation(line: 435, column: 20, scope: !1065, atomGroup: 46, atomRank: 1)
!1355 = !DILocation(line: 436, column: 23, scope: !1065)
!1356 = !DILocation(line: 436, column: 20, scope: !1065)
!1357 = !DILocation(line: 436, column: 5, scope: !1065)
!1358 = !DILocation(line: 437, column: 30, scope: !1065)
!1359 = !DILocation(line: 437, column: 29, scope: !1065)
!1360 = !DILocation(line: 437, column: 5, scope: !1065)
!1361 = !DILocation(line: 438, column: 20, scope: !1065)
!1362 = !DILocation(line: 438, column: 5, scope: !1065)
!1363 = !DILocation(line: 439, column: 36, scope: !1065)
!1364 = !DILocation(line: 439, column: 30, scope: !1065)
!1365 = !DILocation(line: 439, column: 29, scope: !1065)
!1366 = !DILocation(line: 439, column: 5, scope: !1065)
!1367 = !DILocation(line: 440, column: 20, scope: !1065)
!1368 = !DILocation(line: 440, column: 5, scope: !1065)
!1369 = !DILocation(line: 441, column: 36, scope: !1065)
!1370 = !DILocation(line: 441, column: 30, scope: !1065)
!1371 = !DILocation(line: 441, column: 29, scope: !1065)
!1372 = !DILocation(line: 441, column: 5, scope: !1065)
!1373 = !DILocation(line: 442, column: 20, scope: !1065)
!1374 = !DILocation(line: 442, column: 5, scope: !1065)
!1375 = !DILocation(line: 443, column: 36, scope: !1065)
!1376 = !DILocation(line: 443, column: 30, scope: !1065)
!1377 = !DILocation(line: 443, column: 29, scope: !1065)
!1378 = !DILocation(line: 443, column: 5, scope: !1065)
!1379 = !DILocation(line: 444, column: 1, scope: !1065)
!1380 = !DILocation(line: 444, column: 1, scope: !1065, atomGroup: 47, atomRank: 1)
!1381 = distinct !DISubprogram(name: "EftLink_Place", scope: !44, file: !44, line: 234, type: !482, scopeLine: 234, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1382, keyInstructions: true)
!1382 = !{!1383, !1384, !1385, !1386, !1398, !1399, !1400, !1401, !1402, !1403, !1404, !1405, !1411, !1413}
!1383 = !DILocalVariable(name: "w", arg: 1, scope: !1381, file: !44, line: 234, type: !479)
!1384 = !DILocalVariable(name: "dir", scope: !1381, file: !44, line: 235, type: !27)
!1385 = !DILocalVariable(name: "arg", scope: !1381, file: !44, line: 236, type: !848)
!1386 = !DILocalVariable(name: "p", scope: !1381, file: !44, line: 237, type: !1387)
!1387 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVVecU", file: !5, line: 47, baseType: !1388)
!1388 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftVVecU", file: !5, line: 39, size: 128, elements: !1389)
!1389 = !{!1390, !1397}
!1390 = !DIDerivedType(tag: DW_TAG_member, scope: !1388, file: !5, line: 40, baseType: !1391, size: 128)
!1391 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1388, file: !5, line: 40, size: 128, elements: !1392)
!1392 = !{!1393, !1394, !1395, !1396}
!1393 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1391, file: !5, line: 41, baseType: !17, size: 32)
!1394 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1391, file: !5, line: 42, baseType: !17, size: 32, offset: 32)
!1395 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1391, file: !5, line: 43, baseType: !17, size: 32, offset: 64)
!1396 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1391, file: !5, line: 44, baseType: !17, size: 32, offset: 96)
!1397 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !1388, file: !5, line: 46, baseType: !24, size: 128)
!1398 = !DILocalVariable(name: "off", scope: !1381, file: !44, line: 238, type: !1387)
!1399 = !DILocalVariable(name: "n", scope: !1381, file: !44, line: 239, type: !342)
!1400 = !DILocalVariable(name: "len", scope: !1381, file: !44, line: 240, type: !17)
!1401 = !DILocalVariable(name: "count", scope: !1381, file: !44, line: 241, type: !17)
!1402 = !DILocalVariable(name: "a", scope: !1381, file: !44, line: 242, type: !17)
!1403 = !DILocalVariable(name: "fi", scope: !1381, file: !44, line: 243, type: !17)
!1404 = !DILocalVariable(name: "i", scope: !1381, file: !44, line: 244, type: !33)
!1405 = !DILocalVariable(name: "__r2l5", scope: !1406, file: !44, line: 258, type: !17)
!1406 = distinct !DILexicalBlock(scope: !1407, file: !44, line: 258, column: 14)
!1407 = distinct !DILexicalBlock(scope: !1408, file: !44, line: 255, column: 42)
!1408 = distinct !DILexicalBlock(scope: !1409, file: !44, line: 255, column: 9)
!1409 = distinct !DILexicalBlock(scope: !1410, file: !44, line: 248, column: 22)
!1410 = distinct !DILexicalBlock(scope: !1381, file: !44, line: 248, column: 9)
!1411 = !DILocalVariable(name: "__r2l6", scope: !1406, file: !44, line: 258, type: !1412)
!1412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!1413 = !DILocalVariable(name: "__r2l7", scope: !1406, file: !44, line: 258, type: !27)
!1414 = distinct !DIAssignID()
!1415 = !DILocation(line: 0, scope: !1381)
!1416 = distinct !DIAssignID()
!1417 = !DILocation(line: 235, column: 40, scope: !1381, atomGroup: 1, atomRank: 3)
!1418 = !DILocation(line: 236, column: 43, scope: !1381, atomGroup: 2, atomRank: 3)
!1419 = !DILocation(line: 236, column: 39, scope: !1381, atomGroup: 2, atomRank: 2)
!1420 = !DILocation(line: 237, column: 5, scope: !1381)
!1421 = !DILocation(line: 237, column: 14, scope: !1381, atomGroup: 3, atomRank: 1)
!1422 = distinct !DIAssignID()
!1423 = !DILocation(line: 238, column: 5, scope: !1381)
!1424 = !DILocation(line: 238, column: 14, scope: !1381, atomGroup: 4, atomRank: 1)
!1425 = distinct !DIAssignID()
!1426 = !DILocation(line: 246, column: 27, scope: !1381)
!1427 = !DILocation(line: 246, column: 41, scope: !1381)
!1428 = !DILocation(line: 246, column: 5, scope: !1381)
!1429 = !DILocation(line: 247, column: 11, scope: !1381, atomGroup: 6, atomRank: 2)
!1430 = !DILocation(line: 248, column: 13, scope: !1410, atomGroup: 7, atomRank: 2)
!1431 = !DILocation(line: 248, column: 13, scope: !1410, atomGroup: 7, atomRank: 1)
!1432 = !DILocation(line: 249, column: 26, scope: !1409)
!1433 = !DILocation(line: 249, column: 21, scope: !1409, atomGroup: 8, atomRank: 2)
!1434 = !DILocation(line: 250, column: 9, scope: !1409)
!1435 = !DILocation(line: 251, column: 21, scope: !1409)
!1436 = !DILocation(line: 251, column: 23, scope: !1409, atomGroup: 10, atomRank: 2)
!1437 = !DILocation(line: 251, column: 13, scope: !1409, atomGroup: 10, atomRank: 1)
!1438 = !DILocation(line: 251, column: 71, scope: !1409, atomGroup: 11, atomRank: 2)
!1439 = !DILocation(line: 251, column: 61, scope: !1409, atomGroup: 11, atomRank: 1)
!1440 = !DILocation(line: 251, column: 109, scope: !1409)
!1441 = !DILocation(line: 251, column: 61, scope: !1409)
!1442 = !DILocation(line: 251, column: 13, scope: !1409, atomGroup: 9, atomRank: 2)
!1443 = !DILocation(line: 252, column: 38, scope: !1409)
!1444 = !DILocation(line: 252, column: 20, scope: !1409, atomGroup: 12, atomRank: 2)
!1445 = !DILocation(line: 252, column: 12, scope: !1409)
!1446 = !DILocation(line: 252, column: 18, scope: !1409, atomGroup: 12, atomRank: 1)
!1447 = !DILocation(line: 253, column: 55, scope: !1409)
!1448 = !DILocation(line: 253, column: 65, scope: !1409)
!1449 = !DILocation(line: 253, column: 36, scope: !1409)
!1450 = !DILocation(line: 253, column: 18, scope: !1409, atomGroup: 13, atomRank: 2)
!1451 = !DILocation(line: 253, column: 12, scope: !1409)
!1452 = !DILocation(line: 253, column: 16, scope: !1409, atomGroup: 13, atomRank: 1)
!1453 = !DILocation(line: 255, column: 23, scope: !1408, atomGroup: 57, atomRank: 1)
!1454 = !DILocation(line: 255, column: 9, scope: !1409, atomGroup: 58, atomRank: 1)
!1455 = !DILocation(line: 254, column: 16, scope: !1409)
!1456 = !DILocation(line: 254, column: 16, scope: !1409, atomGroup: 14, atomRank: 2)
!1457 = !DILocation(line: 256, column: 18, scope: !1407, atomGroup: 18, atomRank: 2)
!1458 = !DILocation(line: 257, column: 92, scope: !1407)
!1459 = !DILocation(line: 257, column: 86, scope: !1407)
!1460 = !DILocation(line: 257, column: 13, scope: !1407)
!1461 = !DILocation(line: 258, column: 65, scope: !1406)
!1462 = !DILocation(line: 258, column: 81, scope: !1406)
!1463 = !DILocation(line: 258, column: 38, scope: !1406, atomGroup: 19, atomRank: 2)
!1464 = !DILocation(line: 0, scope: !1406)
!1465 = !DILocation(line: 258, column: 180, scope: !1406)
!1466 = !DILocation(line: 259, column: 13, scope: !1407)
!1467 = !DILocation(line: 260, column: 19, scope: !1468, atomGroup: 22, atomRank: 2)
!1468 = distinct !DILexicalBlock(scope: !1407, file: !44, line: 260, column: 17)
!1469 = !DILocation(line: 260, column: 19, scope: !1468, atomGroup: 22, atomRank: 1)
!1470 = !DILocation(line: 261, column: 21, scope: !1471)
!1471 = distinct !DILexicalBlock(scope: !1468, file: !44, line: 260, column: 25)
!1472 = !DILocation(line: 261, column: 21, scope: !1471, atomGroup: 23, atomRank: 1)
!1473 = !DILocation(line: 261, column: 21, scope: !1471, atomGroup: 23, atomRank: 3)
!1474 = !DILocation(line: 261, column: 21, scope: !1471, atomGroup: 23, atomRank: 2)
!1475 = !DILocation(line: 262, column: 23, scope: !1476, atomGroup: 24, atomRank: 2)
!1476 = distinct !DILexicalBlock(scope: !1471, file: !44, line: 262, column: 21)
!1477 = !DILocation(line: 262, column: 23, scope: !1476, atomGroup: 24, atomRank: 1)
!1478 = !DILocation(line: 0, scope: !1409)
!1479 = !DILocation(line: 266, column: 22, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1407, file: !44, line: 266, column: 17)
!1481 = !DILocation(line: 266, column: 28, scope: !1480)
!1482 = !DILocation(line: 266, column: 28, scope: !1480, atomGroup: 26, atomRank: 2)
!1483 = !DILocation(line: 266, column: 17, scope: !1480, atomGroup: 26, atomRank: 1)
!1484 = !DILocation(line: 267, column: 34, scope: !1485)
!1485 = distinct !DILexicalBlock(scope: !1480, file: !44, line: 266, column: 34)
!1486 = !DILocation(line: 267, column: 17, scope: !1485)
!1487 = !DILocation(line: 268, column: 31, scope: !1485)
!1488 = !DILocation(line: 268, column: 27, scope: !1485)
!1489 = !DILocation(line: 268, column: 17, scope: !1485)
!1490 = !DILocation(line: 269, column: 56, scope: !1485)
!1491 = !DILocation(line: 269, column: 60, scope: !1485)
!1492 = !DILocation(line: 269, column: 76, scope: !1485)
!1493 = !DILocation(line: 269, column: 28, scope: !1485, atomGroup: 27, atomRank: 2)
!1494 = !DILocation(line: 269, column: 20, scope: !1485)
!1495 = !DILocation(line: 269, column: 26, scope: !1485, atomGroup: 27, atomRank: 1)
!1496 = !DILocation(line: 270, column: 26, scope: !1485)
!1497 = !DILocation(line: 270, column: 26, scope: !1485, atomGroup: 28, atomRank: 2)
!1498 = !DILocation(line: 271, column: 13, scope: !1485)
!1499 = !DILocation(line: 272, column: 22, scope: !1407)
!1500 = !DILocation(line: 272, column: 22, scope: !1407, atomGroup: 29, atomRank: 2)
!1501 = !DILocation(line: 272, column: 22, scope: !1407, atomGroup: 29, atomRank: 1)
!1502 = !DILocation(line: 273, column: 20, scope: !1407)
!1503 = !DILocation(line: 273, column: 20, scope: !1407, atomGroup: 30, atomRank: 2)
!1504 = !DILocation(line: 274, column: 9, scope: !1407, atomGroup: 32, atomRank: 1)
!1505 = !DILocation(line: 0, scope: !1407)
!1506 = !DILocation(line: 255, column: 38, scope: !1408, atomGroup: 31, atomRank: 2)
!1507 = !DILocation(line: 255, column: 23, scope: !1408, atomGroup: 16, atomRank: 1)
!1508 = !DILocation(line: 255, column: 9, scope: !1409, atomGroup: 17, atomRank: 1)
!1509 = distinct !{!1509, !1510, !1511}
!1510 = !DILocation(line: 255, column: 9, scope: !1409)
!1511 = !DILocation(line: 274, column: 9, scope: !1409)
!1512 = !DILocation(line: 276, column: 1, scope: !1381)
!1513 = !DILocation(line: 276, column: 1, scope: !1381, atomGroup: 33, atomRank: 1)
!1514 = !DISubprogram(name: "EftLink_StepNodes", scope: !87, file: !87, line: 123, type: !1515, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1515 = !DISubroutineType(types: !1516)
!1516 = !{null, !479, !17}
!1517 = !DISubprogram(name: "BtlTask_SetDead", scope: !87, file: !87, line: 66, type: !45, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1518 = !DISubprogram(name: "EftLink_BuildTex", scope: !87, file: !87, line: 115, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1519 = distinct !DISubprogram(name: "EftLink_PostUpdate", scope: !44, file: !44, line: 162, type: !45, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1520, keyInstructions: true)
!1520 = !{!1521}
!1521 = !DILocalVariable(name: "task", arg: 1, scope: !1519, file: !44, line: 162, type: !47)
!1522 = !DILocation(line: 0, scope: !1519)
!1523 = !DILocation(line: 163, column: 1, scope: !1519, atomGroup: 1, atomRank: 1)
!1524 = distinct !DISubprogram(name: "EftLink_Draw", scope: !44, file: !44, line: 169, type: !45, scopeLine: 169, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1525, keyInstructions: true)
!1525 = !{!1526, !1527, !1528, !1529, !1537, !1545, !1546, !1547, !1548}
!1526 = !DILocalVariable(name: "task", arg: 1, scope: !1524, file: !44, line: 169, type: !47)
!1527 = !DILocalVariable(name: "w", scope: !1524, file: !44, line: 170, type: !278)
!1528 = !DILocalVariable(name: "def", scope: !1524, file: !44, line: 171, type: !192)
!1529 = !DILocalVariable(name: "m", scope: !1524, file: !44, line: 172, type: !1530)
!1530 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !1531, line: 27, baseType: !1532)
!1531 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!1532 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !1531, line: 25, size: 512, elements: !1533)
!1533 = !{!1534}
!1534 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !1532, file: !1531, line: 26, baseType: !1535, size: 512)
!1535 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 512, elements: !1536)
!1536 = !{!26, !26}
!1537 = !DILocalVariable(name: "pos", scope: !1524, file: !44, line: 173, type: !1538)
!1538 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !1531, line: 13, baseType: !1539)
!1539 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !1531, line: 8, size: 128, elements: !1540)
!1540 = !{!1541, !1542, !1543, !1544}
!1541 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1539, file: !1531, line: 9, baseType: !19, size: 32)
!1542 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1539, file: !1531, line: 10, baseType: !19, size: 32, offset: 32)
!1543 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1539, file: !1531, line: 11, baseType: !19, size: 32, offset: 64)
!1544 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1539, file: !1531, line: 12, baseType: !19, size: 32, offset: 96)
!1545 = !DILocalVariable(name: "out", scope: !1524, file: !44, line: 174, type: !1538)
!1546 = !DILocalVariable(name: "n", scope: !1524, file: !44, line: 175, type: !342)
!1547 = !DILocalVariable(name: "size", scope: !1524, file: !44, line: 176, type: !17)
!1548 = !DILocalVariable(name: "rot", scope: !1524, file: !44, line: 177, type: !17)
!1549 = distinct !DIAssignID()
!1550 = !DILocation(line: 0, scope: !1524)
!1551 = distinct !DIAssignID()
!1552 = distinct !DIAssignID()
!1553 = !DILocation(line: 170, column: 44, scope: !1524)
!1554 = !DILocation(line: 170, column: 44, scope: !1524, atomGroup: 1, atomRank: 2)
!1555 = !DILocation(line: 171, column: 42, scope: !1524)
!1556 = !DILocation(line: 171, column: 46, scope: !1524, atomGroup: 2, atomRank: 2)
!1557 = !DILocation(line: 172, column: 5, scope: !1524)
!1558 = !DILocation(line: 172, column: 11, scope: !1524, atomGroup: 3, atomRank: 1)
!1559 = distinct !DIAssignID()
!1560 = !DILocation(line: 173, column: 5, scope: !1524)
!1561 = !DILocation(line: 173, column: 10, scope: !1524, atomGroup: 4, atomRank: 1)
!1562 = distinct !DIAssignID()
!1563 = !DILocation(line: 174, column: 5, scope: !1524)
!1564 = !DILocation(line: 174, column: 10, scope: !1524, atomGroup: 5, atomRank: 1)
!1565 = distinct !DIAssignID()
!1566 = !DILocation(line: 179, column: 50, scope: !1524)
!1567 = !DILocation(line: 179, column: 60, scope: !1524)
!1568 = !DILocation(line: 179, column: 49, scope: !1524)
!1569 = !DILocation(line: 179, column: 5, scope: !1524)
!1570 = !DILocation(line: 180, column: 90, scope: !1524)
!1571 = !DILocation(line: 180, column: 5, scope: !1524)
!1572 = !DILocation(line: 181, column: 90, scope: !1524)
!1573 = !DILocation(line: 181, column: 5, scope: !1524)
!1574 = !DILocation(line: 182, column: 5, scope: !1524)
!1575 = !DILocation(line: 183, column: 21, scope: !1524)
!1576 = !DILocation(line: 183, column: 34, scope: !1524)
!1577 = !DILocation(line: 183, column: 20, scope: !1524)
!1578 = !DILocation(line: 183, column: 5, scope: !1524)
!1579 = !DILocation(line: 184, column: 17, scope: !1524)
!1580 = !DILocation(line: 184, scope: !1524, atomGroup: 59, atomRank: 2)
!1581 = !DILocation(line: 184, column: 25, scope: !1582, atomGroup: 60, atomRank: 1)
!1582 = distinct !DILexicalBlock(scope: !1524, file: !44, line: 184, column: 5)
!1583 = !DILocation(line: 184, column: 5, scope: !1524, atomGroup: 61, atomRank: 1)
!1584 = !DILocation(line: 185, column: 16, scope: !1585)
!1585 = distinct !DILexicalBlock(scope: !1586, file: !44, line: 185, column: 13)
!1586 = distinct !DILexicalBlock(scope: !1582, file: !44, line: 184, column: 44)
!1587 = !DILocation(line: 185, column: 22, scope: !1585)
!1588 = !DILocation(line: 185, column: 22, scope: !1585, atomGroup: 9, atomRank: 2)
!1589 = !DILocation(line: 185, column: 22, scope: !1585, atomGroup: 9, atomRank: 1)
!1590 = !DILocation(line: 186, column: 22, scope: !1591)
!1591 = distinct !DILexicalBlock(scope: !1592, file: !44, line: 186, column: 17)
!1592 = distinct !DILexicalBlock(scope: !1585, file: !44, line: 185, column: 30)
!1593 = !DILocation(line: 186, column: 28, scope: !1591)
!1594 = !DILocation(line: 186, column: 28, scope: !1591, atomGroup: 10, atomRank: 2)
!1595 = !DILocation(line: 186, column: 28, scope: !1591, atomGroup: 10, atomRank: 1)
!1596 = !DILocation(line: 187, column: 68, scope: !1597)
!1597 = distinct !DILexicalBlock(scope: !1591, file: !44, line: 186, column: 36)
!1598 = !DILocation(line: 187, column: 64, scope: !1597)
!1599 = !DILocation(line: 187, column: 17, scope: !1597)
!1600 = !DILocation(line: 188, column: 28, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1597, file: !44, line: 188, column: 21)
!1602 = !DILocation(line: 188, column: 34, scope: !1601)
!1603 = !DILocation(line: 188, column: 34, scope: !1601, atomGroup: 11, atomRank: 2)
!1604 = !DILocation(line: 188, column: 21, scope: !1601, atomGroup: 11, atomRank: 1)
!1605 = !DILocation(line: 189, column: 113, scope: !1606)
!1606 = distinct !DILexicalBlock(scope: !1601, file: !44, line: 188, column: 45)
!1607 = !DILocation(line: 189, column: 123, scope: !1606)
!1608 = !DILocation(line: 189, column: 118, scope: !1606)
!1609 = !DILocation(line: 189, column: 21, scope: !1606)
!1610 = !DILocation(line: 190, column: 17, scope: !1606)
!1611 = !DILocation(line: 191, column: 17, scope: !1597)
!1612 = !DILocation(line: 192, column: 104, scope: !1597)
!1613 = !DILocation(line: 192, column: 100, scope: !1597)
!1614 = !DILocation(line: 192, column: 17, scope: !1597)
!1615 = !DILocation(line: 193, column: 27, scope: !1597)
!1616 = !DILocation(line: 193, column: 41, scope: !1597)
!1617 = !DILocation(line: 193, column: 32, scope: !1597)
!1618 = !DILocation(line: 193, column: 51, scope: !1597)
!1619 = !DILocation(line: 193, column: 46, scope: !1597)
!1620 = !DILocation(line: 193, column: 62, scope: !1597)
!1621 = !DILocation(line: 193, column: 57, scope: !1597)
!1622 = !DILocation(line: 193, column: 68, scope: !1597, atomGroup: 12, atomRank: 2)
!1623 = !DILocation(line: 194, column: 44, scope: !1597)
!1624 = !DILocation(line: 194, column: 53, scope: !1597)
!1625 = !DILocation(line: 194, column: 48, scope: !1597)
!1626 = !DILocation(line: 194, column: 23, scope: !1597, atomGroup: 13, atomRank: 2)
!1627 = !DILocation(line: 195, column: 26, scope: !1628)
!1628 = distinct !DILexicalBlock(scope: !1597, file: !44, line: 195, column: 21)
!1629 = !DILocation(line: 195, column: 32, scope: !1628)
!1630 = !DILocation(line: 195, column: 32, scope: !1628, atomGroup: 14, atomRank: 2)
!1631 = !DILocation(line: 195, column: 32, scope: !1628, atomGroup: 14, atomRank: 1)
!1632 = !DILocation(line: 196, column: 103, scope: !1633)
!1633 = distinct !DILexicalBlock(scope: !1628, file: !44, line: 195, column: 37)
!1634 = !DILocation(line: 196, column: 99, scope: !1633)
!1635 = !DILocation(line: 196, column: 114, scope: !1633)
!1636 = !DILocation(line: 196, column: 110, scope: !1633)
!1637 = !DILocation(line: 196, column: 124, scope: !1633)
!1638 = !DILocation(line: 196, column: 128, scope: !1633)
!1639 = !DILocation(line: 196, column: 138, scope: !1633)
!1640 = !DILocation(line: 196, column: 148, scope: !1633)
!1641 = !DILocation(line: 196, column: 158, scope: !1633)
!1642 = !DILocation(line: 196, column: 171, scope: !1633)
!1643 = !DILocation(line: 196, column: 166, scope: !1633)
!1644 = !DILocation(line: 196, column: 182, scope: !1633)
!1645 = !DILocation(line: 196, column: 188, scope: !1633)
!1646 = !DILocation(line: 196, column: 194, scope: !1633)
!1647 = !DILocation(line: 196, column: 239, scope: !1633)
!1648 = !DILocation(line: 196, column: 225, scope: !1633)
!1649 = !DILocation(line: 196, column: 255, scope: !1633)
!1650 = !DILocation(line: 196, column: 261, scope: !1633)
!1651 = !DILocation(line: 196, column: 243, scope: !1633)
!1652 = !DILocation(line: 196, column: 201, scope: !1633)
!1653 = !DILocation(line: 196, column: 200, scope: !1633)
!1654 = !DILocation(line: 196, column: 21, scope: !1633)
!1655 = !DILocation(line: 198, column: 17, scope: !1633)
!1656 = !DILocation(line: 199, column: 85, scope: !1657)
!1657 = distinct !DILexicalBlock(scope: !1628, file: !44, line: 198, column: 24)
!1658 = !DILocation(line: 199, column: 128, scope: !1657)
!1659 = !DILocation(line: 199, column: 124, scope: !1657)
!1660 = !DILocation(line: 199, column: 143, scope: !1657)
!1661 = !DILocation(line: 199, column: 149, scope: !1657)
!1662 = !DILocation(line: 199, column: 135, scope: !1657)
!1663 = !DILocation(line: 199, column: 151, scope: !1657)
!1664 = !DILocation(line: 199, column: 171, scope: !1657)
!1665 = !DILocation(line: 199, column: 157, scope: !1657)
!1666 = !DILocation(line: 199, column: 173, scope: !1657)
!1667 = !DILocation(line: 199, column: 182, scope: !1657)
!1668 = !DILocation(line: 199, column: 186, scope: !1657)
!1669 = !DILocation(line: 199, column: 196, scope: !1657)
!1670 = !DILocation(line: 199, column: 206, scope: !1657)
!1671 = !DILocation(line: 199, column: 216, scope: !1657)
!1672 = !DILocation(line: 199, column: 229, scope: !1657)
!1673 = !DILocation(line: 199, column: 224, scope: !1657)
!1674 = !DILocation(line: 199, column: 240, scope: !1657)
!1675 = !DILocation(line: 199, column: 246, scope: !1657)
!1676 = !DILocation(line: 199, column: 252, scope: !1657)
!1677 = !DILocation(line: 199, column: 297, scope: !1657)
!1678 = !DILocation(line: 199, column: 283, scope: !1657)
!1679 = !DILocation(line: 199, column: 313, scope: !1657)
!1680 = !DILocation(line: 199, column: 319, scope: !1657)
!1681 = !DILocation(line: 199, column: 301, scope: !1657)
!1682 = !DILocation(line: 199, column: 259, scope: !1657)
!1683 = !DILocation(line: 199, column: 258, scope: !1657)
!1684 = !DILocation(line: 199, column: 21, scope: !1657)
!1685 = !DILocation(line: 203, column: 35, scope: !1686)
!1686 = distinct !DILexicalBlock(scope: !1591, file: !44, line: 203, column: 24)
!1687 = !DILocation(line: 203, column: 35, scope: !1686, atomGroup: 15, atomRank: 2)
!1688 = !DILocation(line: 0, scope: !1686)
!1689 = !DILocation(line: 203, column: 35, scope: !1686, atomGroup: 15, atomRank: 1)
!1690 = !DILocation(line: 204, column: 17, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1686, file: !44, line: 203, column: 40)
!1692 = !DILocation(line: 206, column: 13, scope: !1691)
!1693 = !DILocation(line: 207, column: 17, scope: !1694)
!1694 = distinct !DILexicalBlock(scope: !1686, file: !44, line: 206, column: 20)
!1695 = !DILocation(line: 184, column: 38, scope: !1582)
!1696 = !DILocation(line: 184, scope: !1524, atomGroup: 6, atomRank: 2)
!1697 = !DILocation(line: 184, column: 25, scope: !1582, atomGroup: 7, atomRank: 1)
!1698 = !DILocation(line: 184, column: 5, scope: !1524, atomGroup: 8, atomRank: 1)
!1699 = distinct !{!1699, !1700, !1701}
!1700 = !DILocation(line: 184, column: 5, scope: !1524)
!1701 = !DILocation(line: 211, column: 5, scope: !1524)
!1702 = !DILocation(line: 212, column: 5, scope: !1524)
!1703 = !DILocation(line: 213, column: 1, scope: !1524)
!1704 = !DILocation(line: 213, column: 1, scope: !1524, atomGroup: 18, atomRank: 1)
!1705 = !DISubprogram(name: "Mtx_Copy", scope: !87, file: !87, line: 42, type: !1706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1706 = !DISubroutineType(types: !1707)
!1707 = !{null, !103, !103}
!1708 = !DISubprogram(name: "Mtx_RotateX", scope: !87, file: !87, line: 43, type: !1709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1709 = !DISubroutineType(types: !1710)
!1710 = !{null, !103, !103, !17}
!1711 = !DISubprogram(name: "Mtx_RotateY", scope: !87, file: !87, line: 44, type: !1709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1712 = !DISubprogram(name: "Vu0Cur_Push", scope: !87, file: !87, line: 45, type: !1713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1713 = !DISubroutineType(types: !1714)
!1714 = !{null}
!1715 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !87, file: !87, line: 47, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1716 = !DISubprogram(name: "Vec4_Copy", scope: !87, file: !87, line: 30, type: !1717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1717 = !DISubroutineType(types: !1718)
!1718 = !{null, !1412, !1412}
!1719 = !DISubprogram(name: "Vec3_Scale", scope: !87, file: !87, line: 36, type: !1720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1720 = !DISubroutineType(types: !1721)
!1721 = !{null, !1412, !1412, !17}
!1722 = !DISubprogram(name: "Mtx_MulVec4", scope: !87, file: !87, line: 41, type: !1723, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1723 = !DISubroutineType(types: !1724)
!1724 = !{null, !1412, !103, !1412}
!1725 = !DISubprogram(name: "Vec3_Add", scope: !87, file: !87, line: 34, type: !1726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1726 = !DISubroutineType(types: !1727)
!1727 = !{null, !1412, !1412, !1412}
!1728 = !DISubprogram(name: "EftMath_WrapAngle", scope: !87, file: !87, line: 54, type: !1729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1729 = !DISubroutineType(types: !1730)
!1730 = !{!17, !17}
!1731 = !DISubprogram(name: "EftLink_DrawBillboardClipped", scope: !87, file: !87, line: 126, type: !1732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1732 = !DISubroutineType(types: !1733)
!1733 = !{null, !1412, !17, !17, !1412, !1412, !17, !17, !17, !17, !17, !33, !33, !29, !17}
!1734 = !DISubprogram(name: "EftLink_DrawBillboard", scope: !87, file: !87, line: 133, type: !1735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1735 = !DISubroutineType(types: !1736)
!1736 = !{null, !1412, !17, !17, !1412, !33, !33, !17, !17, !17, !17, !17, !33, !33, !29}
!1737 = !DISubprogram(name: "EftLink_DrawQuadClipped", scope: !87, file: !87, line: 107, type: !1738, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1738 = !DISubroutineType(types: !1739)
!1739 = !{null, !1740, !10, !10, !10, !33, !33, !33, !480}
!1740 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 64)
!1741 = !DISubprogram(name: "EftLink_DrawQuad", scope: !87, file: !87, line: 100, type: !1738, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1742 = !DISubprogram(name: "Vu0Cur_Pop", scope: !87, file: !87, line: 46, type: !1713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1743 = distinct !DISubprogram(name: "EftLink_Reset", scope: !44, file: !44, line: 216, type: !45, scopeLine: 216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1744, keyInstructions: true)
!1744 = !{!1745}
!1745 = !DILocalVariable(name: "task", arg: 1, scope: !1743, file: !44, line: 216, type: !47)
!1746 = !DILocation(line: 0, scope: !1743)
!1747 = !DILocation(line: 217, column: 5, scope: !1743)
!1748 = !DILocation(line: 218, column: 1, scope: !1743, atomGroup: 1, atomRank: 1)
!1749 = distinct !DISubprogram(name: "EftLink_Term", scope: !44, file: !44, line: 221, type: !45, scopeLine: 221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1750, keyInstructions: true)
!1750 = !{!1751, !1752, !1753}
!1751 = !DILocalVariable(name: "task", arg: 1, scope: !1749, file: !44, line: 221, type: !47)
!1752 = !DILocalVariable(name: "w", scope: !1749, file: !44, line: 222, type: !278)
!1753 = !DILocalVariable(name: "n", scope: !1749, file: !44, line: 223, type: !342)
!1754 = !DILocation(line: 0, scope: !1749)
!1755 = !DILocation(line: 222, column: 44, scope: !1749)
!1756 = !DILocation(line: 222, column: 44, scope: !1749, atomGroup: 1, atomRank: 2)
!1757 = !DILocation(line: 225, column: 17, scope: !1749)
!1758 = !DILocation(line: 225, scope: !1749, atomGroup: 62, atomRank: 2)
!1759 = !DILocation(line: 225, column: 25, scope: !1760, atomGroup: 63, atomRank: 1)
!1760 = distinct !DILexicalBlock(scope: !1749, file: !44, line: 225, column: 5)
!1761 = !DILocation(line: 225, column: 5, scope: !1749, atomGroup: 64, atomRank: 1)
!1762 = !DILocation(line: 226, column: 12, scope: !1763)
!1763 = distinct !DILexicalBlock(scope: !1760, file: !44, line: 225, column: 44)
!1764 = !DILocation(line: 226, column: 18, scope: !1763, atomGroup: 5, atomRank: 1)
!1765 = !DILocation(line: 227, column: 48, scope: !1763)
!1766 = !DILocation(line: 227, column: 9, scope: !1763)
!1767 = !DILocation(line: 225, column: 38, scope: !1760)
!1768 = !DILocation(line: 225, scope: !1749, atomGroup: 2, atomRank: 2)
!1769 = !DILocation(line: 225, column: 25, scope: !1760, atomGroup: 3, atomRank: 1)
!1770 = !DILocation(line: 225, column: 5, scope: !1749, atomGroup: 4, atomRank: 1)
!1771 = distinct !{!1771, !1772, !1773}
!1772 = !DILocation(line: 225, column: 5, scope: !1749)
!1773 = !DILocation(line: 228, column: 5, scope: !1749)
!1774 = !DILocation(line: 229, column: 8, scope: !1749)
!1775 = !DILocation(line: 229, column: 14, scope: !1749, atomGroup: 8, atomRank: 1)
!1776 = !DILocation(line: 230, column: 1, scope: !1749, atomGroup: 9, atomRank: 1)
!1777 = !DISubprogram(name: "EftLink_UnlinkNode", scope: !87, file: !87, line: 124, type: !1778, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1778 = !DISubroutineType(types: !1779)
!1779 = !{null, !1780, !1780, !1740}
!1780 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !342, size: 64)
!1781 = !DISubprogram(name: "Vec3_Sub", scope: !87, file: !87, line: 35, type: !1726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1782 = !DISubprogram(name: "Vec3_Length", scope: !87, file: !87, line: 39, type: !1783, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1783 = !DISubroutineType(types: !1784)
!1784 = !{!17, !1412}
!1785 = !DISubprogram(name: "Vec3_Normalize", scope: !87, file: !87, line: 38, type: !1717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1786 = !DISubprogram(name: "Port_asinf", scope: !87, file: !87, line: 26, type: !1787, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1787 = !DISubroutineType(types: !1788)
!1788 = !{!19, !17}
!1789 = !DISubprogram(name: "Port_atan2f", scope: !87, file: !87, line: 25, type: !1790, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1790 = !DISubroutineType(types: !1791)
!1791 = !{!19, !17, !17}
!1792 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !87, file: !87, line: 53, type: !1793, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1793 = !DISubroutineType(types: !1794)
!1794 = !{null, !1412, !1412, !1412, !17}
!1795 = !DISubprogram(name: "Rand_FloatRange", scope: !87, file: !87, line: 28, type: !1796, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1796 = !DISubroutineType(types: !1797)
!1797 = !{!17, !17, !17}
!1798 = !DISubprogram(name: "EftLink_NewNode", scope: !87, file: !87, line: 117, type: !1799, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1799 = !DISubroutineType(types: !1800)
!1800 = !{!1740, !479, !10, !17}
!1801 = !DISubprogram(name: "EftLink_InitNode", scope: !87, file: !87, line: 122, type: !1802, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1802 = !DISubroutineType(types: !1803)
!1803 = !{null, !1740, !479}
!1804 = !DISubprogram(name: "Vec4_Sub", scope: !87, file: !87, line: 32, type: !1726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1805 = !DISubprogram(name: "Vec4_Scale", scope: !87, file: !87, line: 33, type: !1720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1806 = !DISubprogram(name: "Vec4_Add", scope: !87, file: !87, line: 31, type: !1726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

; ModuleID = '/src/src/battle/bobj_b_b.c'
source_filename = "/src/src/battle/bobj_b_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.BObjLink = type { %struct.Quat, %struct.Vec4, i8, i8, i8, i8, i32, [3 x float], [3 x float] }
%struct.Quat = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }

@D_003337D0 = external global %struct.Vec4, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_DecayPush(ptr noundef %0) local_unnamed_addr #0 !dbg !56 {
    #dbg_value(ptr %0, !354, !DIExpression(), !356)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 5720, !dbg !357
  %3 = load i32, ptr %2, align 4, !dbg !357
  %4 = icmp eq i32 %3, 0, !dbg !359
  br i1 %4, label %6, label %5, !dbg !360

5:                                                ; preds = %1
  store i32 0, ptr %2, align 4, !dbg !361
  br label %11, !dbg !363

6:                                                ; preds = %1
    #dbg_value(float 0x3FEB333320000000, !355, !DIExpression(), !356)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 5696, !dbg !364
  tail call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef 0x3FEB333320000000) #7, !dbg !366
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 5712, !dbg !367
  %9 = load float, ptr %8, align 4, !dbg !368
  %10 = fmul float %9, 0x3FEB333320000000, !dbg !369
  store float %10, ptr %8, align 4, !dbg !370
  br label %11

11:                                               ; preds = %6, %5
  ret void, !dbg !371
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_AddPush(ptr noundef %0, ptr noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !376 {
    #dbg_value(ptr %0, !380, !DIExpression(), !385)
    #dbg_value(ptr %1, !381, !DIExpression(), !385)
    #dbg_value(float %2, !382, !DIExpression(), !385)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5696, !dbg !386
    #dbg_value(ptr addrspace(271) poison, !383, !DIExpression(), !385)
  %5 = fcmp ugt float %2, 0.000000e+00, !dbg !387
  br i1 %5, label %6, label %16, !dbg !389

6:                                                ; preds = %3
  %7 = tail call float @Vec3_Length(ptr noundef nonnull %4) #7, !dbg !390
  %8 = fcmp olt float %7, %2, !dbg !392
  br i1 %8, label %9, label %14, !dbg !393

9:                                                ; preds = %6
  tail call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef %1) #7, !dbg !394
  %10 = tail call float @Vec3_Length(ptr noundef nonnull %4) #7, !dbg !396
    #dbg_value(float %10, !384, !DIExpression(), !385)
  %11 = fcmp olt float %2, %10, !dbg !397
  br i1 %11, label %12, label %14, !dbg !399

12:                                               ; preds = %9
  %13 = fdiv float %2, %10, !dbg !400
  tail call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %13) #7, !dbg !402
  br label %14, !dbg !403

14:                                               ; preds = %9, %12, %6
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 5720, !dbg !404
  store i32 1, ptr %15, align 4, !dbg !405
  br label %16, !dbg !406

16:                                               ; preds = %3, %14
  ret void, !dbg !407
}

; Function Attrs: noimplicitfloat
declare !dbg !408 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !411 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_AddSway(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !414 {
    #dbg_value(ptr %0, !418, !DIExpression(), !421)
    #dbg_value(float %1, !419, !DIExpression(), !421)
    #dbg_value(float %2, !420, !DIExpression(), !421)
  %4 = fcmp ugt float %2, 0.000000e+00, !dbg !422
  br i1 %4, label %5, label %17, !dbg !424

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 5696, !dbg !425
  %7 = tail call float @Vec3_Length(ptr noundef nonnull %6) #7, !dbg !426
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 5712, !dbg !427
  %9 = load float, ptr %8, align 4, !dbg !427
  %10 = fcmp olt float %9, %2, !dbg !429
  br i1 %10, label %11, label %15, !dbg !430

11:                                               ; preds = %5
  %12 = fadd float %1, %9, !dbg !431
  store float %12, ptr %8, align 4, !dbg !433
  %13 = fcmp olt float %2, %12, !dbg !434
  br i1 %13, label %14, label %15, !dbg !436

14:                                               ; preds = %11
  store float %2, ptr %8, align 4, !dbg !437
  br label %15, !dbg !439

15:                                               ; preds = %11, %14, %5
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 5720, !dbg !440
  store i32 1, ptr %16, align 4, !dbg !441
  br label %17, !dbg !442

17:                                               ; preds = %3, %15
  ret void, !dbg !443
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_SetMoveVec(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !444 {
    #dbg_value(ptr %0, !448, !DIExpression(), !450)
    #dbg_value(ptr %1, !449, !DIExpression(), !450)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 5680, !dbg !451
  tail call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !452
  ret void, !dbg !453
}

; Function Attrs: noimplicitfloat
declare !dbg !454 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_InitChains(ptr noundef %0) local_unnamed_addr #0 !dbg !457 {
    #dbg_value(ptr %0, !459, !DIExpression(), !460)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4112, !dbg !461
  %3 = tail call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 1616) #7, !dbg !462
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5716, !dbg !463
  store float 5.000000e-01, ptr %4, align 4, !dbg !464
  tail call void @Vec4_Set(ptr noundef nonnull @D_003337D0, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #7, !dbg !465
  tail call void @BObjChainA_Build(ptr noundef %0) #8, !dbg !466
  tail call void @BObjChainB_Build(ptr noundef %0) #8, !dbg !467
  ret void, !dbg !468
}

; Function Attrs: noimplicitfloat
declare !dbg !469 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !473 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BObjChainA_Build(ptr noundef %0) local_unnamed_addr #0 !dbg !476 {
  %2 = alloca [16 x ptr addrspace(271)], align 16, !DIAssignID !493
    #dbg_assign(i1 poison, !479, !DIExpression(), !493, ptr %2, !DIExpression(), !494)
    #dbg_value(ptr %0, !478, !DIExpression(), !494)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !495
    #dbg_value(i32 0, !487, !DIExpression(), !494)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4112, !dbg !496
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !497
    #dbg_value(ptr addrspace(271) %4, !482, !DIExpression(), !494)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !498
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !499
    #dbg_value(ptr addrspace(271) %6, !485, !DIExpression(), !494)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1024, !dbg !500
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !501
    #dbg_value(ptr addrspace(271) %4, !491, !DIExpression(), !502)
    #dbg_value(i32 0, !490, !DIExpression(), !494)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !503
  store i8 -1, ptr addrspace(271) %8, align 4, !dbg !506
  store float 0.000000e+00, ptr addrspace(271) %4, align 4, !dbg !507
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %9, align 4, !dbg !509
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !511
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %11, align 4, !dbg !513
    #dbg_value(i32 1, !490, !DIExpression(), !494)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !514
    #dbg_value(ptr addrspace(271) %12, !491, !DIExpression(), !502)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !503
  store i8 -1, ptr addrspace(271) %13, align 4, !dbg !515
  store float 0.000000e+00, ptr addrspace(271) %12, align 4, !dbg !516
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 68, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %14, align 4, !dbg !517
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %15, align 4, !dbg !518
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %16, align 4, !dbg !519
    #dbg_value(i32 2, !490, !DIExpression(), !494)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !520
    #dbg_value(ptr addrspace(271) %17, !491, !DIExpression(), !502)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !503
  store i8 -1, ptr addrspace(271) %18, align 4, !dbg !521
  store float 0.000000e+00, ptr addrspace(271) %17, align 4, !dbg !522
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %19, align 4, !dbg !523
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %20, align 4, !dbg !524
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 140, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %21, align 4, !dbg !525
    #dbg_value(i32 3, !490, !DIExpression(), !494)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !526
    #dbg_value(ptr addrspace(271) %22, !491, !DIExpression(), !502)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !503
  store i8 -1, ptr addrspace(271) %23, align 4, !dbg !527
  store float 0.000000e+00, ptr addrspace(271) %22, align 4, !dbg !528
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 196, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %24, align 4, !dbg !529
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %25, align 4, !dbg !530
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %26, align 4, !dbg !531
    #dbg_value(i32 4, !490, !DIExpression(), !494)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 256, !dbg !532
    #dbg_value(ptr addrspace(271) %27, !491, !DIExpression(), !502)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !503
  store i8 -1, ptr addrspace(271) %28, align 4, !dbg !533
  store float 0.000000e+00, ptr addrspace(271) %27, align 4, !dbg !534
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 260, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %29, align 4, !dbg !535
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %30, align 4, !dbg !536
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 268, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %31, align 4, !dbg !537
    #dbg_value(i32 5, !490, !DIExpression(), !494)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 320, !dbg !538
    #dbg_value(ptr addrspace(271) %32, !491, !DIExpression(), !502)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 352, !dbg !503
  store i8 -1, ptr addrspace(271) %33, align 4, !dbg !539
  store float 0.000000e+00, ptr addrspace(271) %32, align 4, !dbg !540
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 324, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %34, align 4, !dbg !541
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 328, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %35, align 4, !dbg !542
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 332, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %36, align 4, !dbg !543
    #dbg_value(i32 6, !490, !DIExpression(), !494)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !544
    #dbg_value(ptr addrspace(271) %37, !491, !DIExpression(), !502)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 416, !dbg !503
  store i8 -1, ptr addrspace(271) %38, align 4, !dbg !545
  store float 0.000000e+00, ptr addrspace(271) %37, align 4, !dbg !546
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 388, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %39, align 4, !dbg !547
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 392, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %40, align 4, !dbg !548
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 396, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %41, align 4, !dbg !549
    #dbg_value(i32 7, !490, !DIExpression(), !494)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 448, !dbg !550
    #dbg_value(ptr addrspace(271) %42, !491, !DIExpression(), !502)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 480, !dbg !503
  store i8 -1, ptr addrspace(271) %43, align 4, !dbg !551
  store float 0.000000e+00, ptr addrspace(271) %42, align 4, !dbg !552
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 452, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %44, align 4, !dbg !553
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 456, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %45, align 4, !dbg !554
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 460, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %46, align 4, !dbg !555
    #dbg_value(i32 8, !490, !DIExpression(), !494)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 512, !dbg !556
    #dbg_value(ptr addrspace(271) %47, !491, !DIExpression(), !502)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 544, !dbg !503
  store i8 -1, ptr addrspace(271) %48, align 4, !dbg !557
  store float 0.000000e+00, ptr addrspace(271) %47, align 4, !dbg !558
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 516, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %49, align 4, !dbg !559
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 520, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %50, align 4, !dbg !560
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 524, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %51, align 4, !dbg !561
    #dbg_value(i32 9, !490, !DIExpression(), !494)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 576, !dbg !562
    #dbg_value(ptr addrspace(271) %52, !491, !DIExpression(), !502)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 608, !dbg !503
  store i8 -1, ptr addrspace(271) %53, align 4, !dbg !563
  store float 0.000000e+00, ptr addrspace(271) %52, align 4, !dbg !564
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 580, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %54, align 4, !dbg !565
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 584, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %55, align 4, !dbg !566
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 588, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %56, align 4, !dbg !567
    #dbg_value(i32 10, !490, !DIExpression(), !494)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 640, !dbg !568
    #dbg_value(ptr addrspace(271) %57, !491, !DIExpression(), !502)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 672, !dbg !503
  store i8 -1, ptr addrspace(271) %58, align 4, !dbg !569
  store float 0.000000e+00, ptr addrspace(271) %57, align 4, !dbg !570
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 644, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %59, align 4, !dbg !571
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 648, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %60, align 4, !dbg !572
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 652, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %61, align 4, !dbg !573
    #dbg_value(i32 11, !490, !DIExpression(), !494)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 704, !dbg !574
    #dbg_value(ptr addrspace(271) %62, !491, !DIExpression(), !502)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 736, !dbg !503
  store i8 -1, ptr addrspace(271) %63, align 4, !dbg !575
  store float 0.000000e+00, ptr addrspace(271) %62, align 4, !dbg !576
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 708, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %64, align 4, !dbg !577
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 712, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %65, align 4, !dbg !578
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 716, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %66, align 4, !dbg !579
    #dbg_value(i32 12, !490, !DIExpression(), !494)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 768, !dbg !580
    #dbg_value(ptr addrspace(271) %67, !491, !DIExpression(), !502)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !503
  store i8 -1, ptr addrspace(271) %68, align 4, !dbg !581
  store float 0.000000e+00, ptr addrspace(271) %67, align 4, !dbg !582
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 772, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %69, align 4, !dbg !583
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 776, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %70, align 4, !dbg !584
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 780, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %71, align 4, !dbg !585
    #dbg_value(i32 13, !490, !DIExpression(), !494)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 832, !dbg !586
    #dbg_value(ptr addrspace(271) %72, !491, !DIExpression(), !502)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 864, !dbg !503
  store i8 -1, ptr addrspace(271) %73, align 4, !dbg !587
  store float 0.000000e+00, ptr addrspace(271) %72, align 4, !dbg !588
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 836, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %74, align 4, !dbg !589
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 840, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %75, align 4, !dbg !590
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 844, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %76, align 4, !dbg !591
    #dbg_value(i32 14, !490, !DIExpression(), !494)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 896, !dbg !592
    #dbg_value(ptr addrspace(271) %77, !491, !DIExpression(), !502)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 928, !dbg !503
  store i8 -1, ptr addrspace(271) %78, align 4, !dbg !593
  store float 0.000000e+00, ptr addrspace(271) %77, align 4, !dbg !594
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 900, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %79, align 4, !dbg !595
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 904, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %80, align 4, !dbg !596
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 908, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %81, align 4, !dbg !597
    #dbg_value(i32 15, !490, !DIExpression(), !494)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 960, !dbg !598
    #dbg_value(ptr addrspace(271) %82, !491, !DIExpression(), !502)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 992, !dbg !503
  store i8 -1, ptr addrspace(271) %83, align 4, !dbg !599
  store float 0.000000e+00, ptr addrspace(271) %82, align 4, !dbg !600
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 964, !dbg !508
  store float 0.000000e+00, ptr addrspace(271) %84, align 4, !dbg !601
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 968, !dbg !510
  store float 0.000000e+00, ptr addrspace(271) %85, align 4, !dbg !602
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 972, !dbg !512
  store float 1.000000e+00, ptr addrspace(271) %86, align 4, !dbg !603
    #dbg_value(i32 16, !490, !DIExpression(), !494)
    #dbg_value(ptr addrspace(271) %82, !491, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !502)
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 2368, !dbg !604
  %88 = load ptr addrspace(271), ptr %87, align 4, !dbg !604
  %89 = icmp eq ptr addrspace(271) %88, null, !dbg !606
  br i1 %89, label %217, label %90, !dbg !607

90:                                               ; preds = %1, %214
  %91 = phi i32 [ %210, %214 ], [ 0, %1 ], !dbg !494
  %92 = phi ptr addrspace(271) [ %216, %214 ], [ %6, %1 ], !dbg !494
    #dbg_value(ptr addrspace(271) %92, !485, !DIExpression(), !494)
    #dbg_value(i32 %91, !487, !DIExpression(), !494)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 10, !dbg !608
  %94 = load i16, ptr addrspace(271) %93, align 2, !dbg !608
  %95 = zext i16 %94 to i32, !dbg !611
  %96 = tail call ptr @BtlObj_GetNode(ptr noundef %0, i32 noundef %95) #7, !dbg !612
    #dbg_value(i32 -1, !488, !DIExpression(), !494)
  %97 = load i16, ptr addrspace(271) %93, align 2, !dbg !613
  %98 = icmp ugt i16 %97, 70, !dbg !615
  br i1 %98, label %99, label %209, !dbg !616

99:                                               ; preds = %90
  %100 = load ptr addrspace(271), ptr %87, align 4, !dbg !617
    #dbg_value(ptr addrspace(271) %100, !486, !DIExpression(), !494)
    #dbg_value(i32 0, !490, !DIExpression(), !494)
  %101 = load i8, ptr addrspace(271) %100, align 1, !dbg !619
  %102 = zext i8 %101 to i16, !dbg !623
  %103 = icmp eq i16 %97, %102, !dbg !623
  br i1 %103, label %179, label %104, !dbg !624

104:                                              ; preds = %99
    #dbg_value(i32 1, !490, !DIExpression(), !494)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 1, !dbg !619
  %106 = load i8, ptr addrspace(271) %105, align 1, !dbg !619
  %107 = zext i8 %106 to i16, !dbg !625
  %108 = icmp eq i16 %97, %107, !dbg !625
  br i1 %108, label %179, label %109, !dbg !626

109:                                              ; preds = %104
    #dbg_value(i32 2, !490, !DIExpression(), !494)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 2, !dbg !619
  %111 = load i8, ptr addrspace(271) %110, align 1, !dbg !619
  %112 = zext i8 %111 to i16, !dbg !627
  %113 = icmp eq i16 %97, %112, !dbg !627
  br i1 %113, label %179, label %114, !dbg !628

114:                                              ; preds = %109
    #dbg_value(i32 3, !490, !DIExpression(), !494)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 3, !dbg !619
  %116 = load i8, ptr addrspace(271) %115, align 1, !dbg !619
  %117 = zext i8 %116 to i16, !dbg !629
  %118 = icmp eq i16 %97, %117, !dbg !629
  br i1 %118, label %179, label %119, !dbg !630

119:                                              ; preds = %114
    #dbg_value(i32 4, !490, !DIExpression(), !494)
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 4, !dbg !619
  %121 = load i8, ptr addrspace(271) %120, align 1, !dbg !619
  %122 = zext i8 %121 to i16, !dbg !631
  %123 = icmp eq i16 %97, %122, !dbg !631
  br i1 %123, label %179, label %124, !dbg !632

124:                                              ; preds = %119
    #dbg_value(i32 5, !490, !DIExpression(), !494)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 5, !dbg !619
  %126 = load i8, ptr addrspace(271) %125, align 1, !dbg !619
  %127 = zext i8 %126 to i16, !dbg !633
  %128 = icmp eq i16 %97, %127, !dbg !633
  br i1 %128, label %179, label %129, !dbg !634

129:                                              ; preds = %124
    #dbg_value(i32 6, !490, !DIExpression(), !494)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 6, !dbg !619
  %131 = load i8, ptr addrspace(271) %130, align 1, !dbg !619
  %132 = zext i8 %131 to i16, !dbg !635
  %133 = icmp eq i16 %97, %132, !dbg !635
  br i1 %133, label %179, label %134, !dbg !636

134:                                              ; preds = %129
    #dbg_value(i32 7, !490, !DIExpression(), !494)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 7, !dbg !619
  %136 = load i8, ptr addrspace(271) %135, align 1, !dbg !619
  %137 = zext i8 %136 to i16, !dbg !637
  %138 = icmp eq i16 %97, %137, !dbg !637
  br i1 %138, label %179, label %139, !dbg !638

139:                                              ; preds = %134
    #dbg_value(i32 8, !490, !DIExpression(), !494)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 8, !dbg !619
  %141 = load i8, ptr addrspace(271) %140, align 1, !dbg !619
  %142 = zext i8 %141 to i16, !dbg !639
  %143 = icmp eq i16 %97, %142, !dbg !639
  br i1 %143, label %179, label %144, !dbg !640

144:                                              ; preds = %139
    #dbg_value(i32 9, !490, !DIExpression(), !494)
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 9, !dbg !619
  %146 = load i8, ptr addrspace(271) %145, align 1, !dbg !619
  %147 = zext i8 %146 to i16, !dbg !641
  %148 = icmp eq i16 %97, %147, !dbg !641
  br i1 %148, label %179, label %149, !dbg !642

149:                                              ; preds = %144
    #dbg_value(i32 10, !490, !DIExpression(), !494)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 10, !dbg !619
  %151 = load i8, ptr addrspace(271) %150, align 1, !dbg !619
  %152 = zext i8 %151 to i16, !dbg !643
  %153 = icmp eq i16 %97, %152, !dbg !643
  br i1 %153, label %179, label %154, !dbg !644

154:                                              ; preds = %149
    #dbg_value(i32 11, !490, !DIExpression(), !494)
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 11, !dbg !619
  %156 = load i8, ptr addrspace(271) %155, align 1, !dbg !619
  %157 = zext i8 %156 to i16, !dbg !645
  %158 = icmp eq i16 %97, %157, !dbg !645
  br i1 %158, label %179, label %159, !dbg !646

159:                                              ; preds = %154
    #dbg_value(i32 12, !490, !DIExpression(), !494)
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 12, !dbg !619
  %161 = load i8, ptr addrspace(271) %160, align 1, !dbg !619
  %162 = zext i8 %161 to i16, !dbg !647
  %163 = icmp eq i16 %97, %162, !dbg !647
  br i1 %163, label %179, label %164, !dbg !648

164:                                              ; preds = %159
    #dbg_value(i32 13, !490, !DIExpression(), !494)
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 13, !dbg !619
  %166 = load i8, ptr addrspace(271) %165, align 1, !dbg !619
  %167 = zext i8 %166 to i16, !dbg !649
  %168 = icmp eq i16 %97, %167, !dbg !649
  br i1 %168, label %179, label %169, !dbg !650

169:                                              ; preds = %164
    #dbg_value(i32 14, !490, !DIExpression(), !494)
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 14, !dbg !619
  %171 = load i8, ptr addrspace(271) %170, align 1, !dbg !619
  %172 = zext i8 %171 to i16, !dbg !651
  %173 = icmp eq i16 %97, %172, !dbg !651
  br i1 %173, label %179, label %174, !dbg !652

174:                                              ; preds = %169
    #dbg_value(i32 15, !490, !DIExpression(), !494)
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 15, !dbg !619
  %176 = load i8, ptr addrspace(271) %175, align 1, !dbg !619
  %177 = zext i8 %176 to i16, !dbg !653
  %178 = icmp eq i16 %97, %177, !dbg !653
  br i1 %178, label %179, label %209, !dbg !654

179:                                              ; preds = %174, %169, %164, %159, %154, %149, %144, %139, %134, %129, %124, %119, %114, %109, %104, %99
  %180 = phi i8 [ 0, %99 ], [ 1, %104 ], [ 2, %109 ], [ 3, %114 ], [ 4, %119 ], [ 5, %124 ], [ 6, %129 ], [ 7, %134 ], [ 8, %139 ], [ 9, %144 ], [ 10, %149 ], [ 11, %154 ], [ 12, %159 ], [ 13, %164 ], [ 14, %169 ], [ 15, %174 ]
    #dbg_value(i32 poison, !488, !DIExpression(), !494)
  %181 = load i32, ptr addrspace(271) %7, align 4, !dbg !655
  %182 = getelementptr inbounds %struct.BObjLink, ptr addrspace(271) %4, i32 %181, !dbg !658
    #dbg_value(ptr addrspace(271) %182, !484, !DIExpression(), !494)
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 32, !dbg !659
  store i8 %180, ptr addrspace(271) %183, align 4, !dbg !660
  %184 = load i16, ptr addrspace(271) %93, align 2, !dbg !661
  %185 = trunc i16 %184 to i8, !dbg !662
    #dbg_value(i8 %185, !489, !DIExpression(), !494)
  %186 = sext i32 %91 to i64, !dbg !663
  %187 = getelementptr inbounds ptr addrspace(271), ptr %2, i64 %186, !dbg !663
  store ptr addrspace(271) %182, ptr %187, align 4, !dbg !664
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 33, !dbg !665
  store i8 %185, ptr addrspace(271) %188, align 1, !dbg !666
  %189 = trunc i32 %91 to i8, !dbg !667
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 34, !dbg !668
  store i8 %189, ptr addrspace(271) %190, align 2, !dbg !669
  %191 = icmp sgt i32 %91, 0, !dbg !670
  br i1 %191, label %192, label %197, !dbg !672

192:                                              ; preds = %179
  %193 = zext nneg i32 %91 to i64, !dbg !673
  %194 = getelementptr ptr addrspace(271), ptr %2, i64 %193, !dbg !673
  %195 = getelementptr i8, ptr %194, i64 -4, !dbg !673
  %196 = load ptr addrspace(271), ptr %195, align 4, !dbg !675
  br label %197, !dbg !676

197:                                              ; preds = %179, %192
  %198 = phi ptr addrspace(271) [ %196, %192 ], [ null, %179 ], !dbg !677
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 36, !dbg !677
  store ptr addrspace(271) %198, ptr addrspace(271) %199, align 4, !dbg !677
  %200 = add nsw i32 %181, 1, !dbg !678
  store i32 %200, ptr addrspace(271) %7, align 4, !dbg !679
  %201 = add nsw i32 %91, 1, !dbg !680
    #dbg_value(i32 %201, !487, !DIExpression(), !494)
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 4, !dbg !681
  %203 = load i16, ptr addrspace(271) %202, align 4, !dbg !681
  %204 = icmp eq i16 %203, 0, !dbg !683
  br i1 %204, label %209, label %205, !dbg !684

205:                                              ; preds = %197
  %206 = zext i16 %203 to i32, !dbg !685
  %207 = sub nsw i32 %201, %206, !dbg !686
    #dbg_value(i32 %207, !487, !DIExpression(), !494)
  %208 = tail call i32 @llvm.smax.i32(i32 %207, i32 0), !dbg !688
    #dbg_value(i32 %208, !487, !DIExpression(), !494)
  br label %209, !dbg !690

209:                                              ; preds = %174, %90, %197, %205
  %210 = phi i32 [ %208, %205 ], [ %201, %197 ], [ %91, %90 ], [ %91, %174 ], !dbg !494
    #dbg_value(i32 %210, !487, !DIExpression(), !494)
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 6, !dbg !691
  %212 = load i16, ptr addrspace(271) %211, align 2, !dbg !691
  %213 = icmp eq i16 %212, 0, !dbg !693
  br i1 %213, label %214, label %217, !dbg !694

214:                                              ; preds = %209
  %215 = load i32, ptr addrspace(271) %92, align 4, !dbg !695
  %216 = getelementptr inbounds i8, ptr addrspace(271) %92, i32 %215, !dbg !696
    #dbg_value(ptr addrspace(271) %216, !485, !DIExpression(), !494)
  br label %90, !dbg !697, !llvm.loop !698

217:                                              ; preds = %209, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !700
  ret void, !dbg !701
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BObjChainB_Build(ptr noundef %0) local_unnamed_addr #0 !dbg !702 {
  %2 = alloca [8 x ptr addrspace(271)], align 16, !DIAssignID !722
    #dbg_assign(i1 poison, !705, !DIExpression(), !722, ptr %2, !DIExpression(), !723)
  %3 = alloca [32 x i32], align 16, !DIAssignID !724
    #dbg_assign(i1 poison, !707, !DIExpression(), !724, ptr %3, !DIExpression(), !723)
    #dbg_value(ptr %0, !704, !DIExpression(), !723)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !725
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !726
    #dbg_value(i32 0, !716, !DIExpression(), !723)
    #dbg_value(i32 0, !717, !DIExpression(), !723)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5152, !dbg !727
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !728
    #dbg_value(ptr addrspace(271) %5, !711, !DIExpression(), !723)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !729
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !730
    #dbg_value(ptr addrspace(271) %7, !714, !DIExpression(), !723)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 512, !dbg !731
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !732
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 5168, !dbg !733
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !734
    #dbg_value(ptr addrspace(271) %10, !720, !DIExpression(), !735)
    #dbg_value(i32 0, !719, !DIExpression(), !723)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !736
  store i8 -1, ptr addrspace(271) %11, align 4, !dbg !739
  %12 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 -16, !dbg !740
  store float 0.000000e+00, ptr addrspace(271) %12, align 4, !dbg !741
  %13 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 -12, !dbg !742
  store float 0.000000e+00, ptr addrspace(271) %13, align 4, !dbg !743
  %14 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 -8, !dbg !744
  store float 0.000000e+00, ptr addrspace(271) %14, align 4, !dbg !745
  %15 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 -4, !dbg !746
  store float 1.000000e+00, ptr addrspace(271) %15, align 4, !dbg !747
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !748
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !749
  store float 0.000000e+00, ptr addrspace(271) %16, align 4, !dbg !750
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !751
  store float 0.000000e+00, ptr addrspace(271) %17, align 4, !dbg !752
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !753
  store float 1.000000e+00, ptr addrspace(271) %18, align 4, !dbg !754
    #dbg_value(i32 1, !719, !DIExpression(), !723)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !755
    #dbg_value(ptr addrspace(271) %19, !720, !DIExpression(), !735)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 80, !dbg !736
  store i8 -1, ptr addrspace(271) %20, align 4, !dbg !756
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !740
  store float 0.000000e+00, ptr addrspace(271) %21, align 4, !dbg !757
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52, !dbg !742
  store float 0.000000e+00, ptr addrspace(271) %22, align 4, !dbg !758
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !744
  store float 0.000000e+00, ptr addrspace(271) %23, align 4, !dbg !759
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 60, !dbg !746
  store float 1.000000e+00, ptr addrspace(271) %24, align 4, !dbg !760
  store float 0.000000e+00, ptr addrspace(271) %19, align 4, !dbg !761
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 68, !dbg !749
  store float 0.000000e+00, ptr addrspace(271) %25, align 4, !dbg !762
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 72, !dbg !751
  store float 0.000000e+00, ptr addrspace(271) %26, align 4, !dbg !763
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 76, !dbg !753
  store float 1.000000e+00, ptr addrspace(271) %27, align 4, !dbg !764
    #dbg_value(i32 2, !719, !DIExpression(), !723)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 128, !dbg !765
    #dbg_value(ptr addrspace(271) %28, !720, !DIExpression(), !735)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 144, !dbg !736
  store i8 -1, ptr addrspace(271) %29, align 4, !dbg !766
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 112, !dbg !740
  store float 0.000000e+00, ptr addrspace(271) %30, align 4, !dbg !767
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 116, !dbg !742
  store float 0.000000e+00, ptr addrspace(271) %31, align 4, !dbg !768
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 120, !dbg !744
  store float 0.000000e+00, ptr addrspace(271) %32, align 4, !dbg !769
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 124, !dbg !746
  store float 1.000000e+00, ptr addrspace(271) %33, align 4, !dbg !770
  store float 0.000000e+00, ptr addrspace(271) %28, align 4, !dbg !771
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 132, !dbg !749
  store float 0.000000e+00, ptr addrspace(271) %34, align 4, !dbg !772
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 136, !dbg !751
  store float 0.000000e+00, ptr addrspace(271) %35, align 4, !dbg !773
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 140, !dbg !753
  store float 1.000000e+00, ptr addrspace(271) %36, align 4, !dbg !774
    #dbg_value(i32 3, !719, !DIExpression(), !723)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 192, !dbg !775
    #dbg_value(ptr addrspace(271) %37, !720, !DIExpression(), !735)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 208, !dbg !736
  store i8 -1, ptr addrspace(271) %38, align 4, !dbg !776
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 176, !dbg !740
  store float 0.000000e+00, ptr addrspace(271) %39, align 4, !dbg !777
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 180, !dbg !742
  store float 0.000000e+00, ptr addrspace(271) %40, align 4, !dbg !778
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 184, !dbg !744
  store float 0.000000e+00, ptr addrspace(271) %41, align 4, !dbg !779
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 188, !dbg !746
  store float 1.000000e+00, ptr addrspace(271) %42, align 4, !dbg !780
  store float 0.000000e+00, ptr addrspace(271) %37, align 4, !dbg !781
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 196, !dbg !749
  store float 0.000000e+00, ptr addrspace(271) %43, align 4, !dbg !782
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 200, !dbg !751
  store float 0.000000e+00, ptr addrspace(271) %44, align 4, !dbg !783
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 204, !dbg !753
  store float 1.000000e+00, ptr addrspace(271) %45, align 4, !dbg !784
    #dbg_value(i32 4, !719, !DIExpression(), !723)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 256, !dbg !785
    #dbg_value(ptr addrspace(271) %46, !720, !DIExpression(), !735)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 272, !dbg !736
  store i8 -1, ptr addrspace(271) %47, align 4, !dbg !786
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 240, !dbg !740
  store float 0.000000e+00, ptr addrspace(271) %48, align 4, !dbg !787
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 244, !dbg !742
  store float 0.000000e+00, ptr addrspace(271) %49, align 4, !dbg !788
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 248, !dbg !744
  store float 0.000000e+00, ptr addrspace(271) %50, align 4, !dbg !789
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 252, !dbg !746
  store float 1.000000e+00, ptr addrspace(271) %51, align 4, !dbg !790
  store float 0.000000e+00, ptr addrspace(271) %46, align 4, !dbg !791
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 260, !dbg !749
  store float 0.000000e+00, ptr addrspace(271) %52, align 4, !dbg !792
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 264, !dbg !751
  store float 0.000000e+00, ptr addrspace(271) %53, align 4, !dbg !793
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 268, !dbg !753
  store float 1.000000e+00, ptr addrspace(271) %54, align 4, !dbg !794
    #dbg_value(i32 5, !719, !DIExpression(), !723)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 320, !dbg !795
    #dbg_value(ptr addrspace(271) %55, !720, !DIExpression(), !735)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 336, !dbg !736
  store i8 -1, ptr addrspace(271) %56, align 4, !dbg !796
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 304, !dbg !740
  store float 0.000000e+00, ptr addrspace(271) %57, align 4, !dbg !797
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 308, !dbg !742
  store float 0.000000e+00, ptr addrspace(271) %58, align 4, !dbg !798
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 312, !dbg !744
  store float 0.000000e+00, ptr addrspace(271) %59, align 4, !dbg !799
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 316, !dbg !746
  store float 1.000000e+00, ptr addrspace(271) %60, align 4, !dbg !800
  store float 0.000000e+00, ptr addrspace(271) %55, align 4, !dbg !801
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 324, !dbg !749
  store float 0.000000e+00, ptr addrspace(271) %61, align 4, !dbg !802
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 328, !dbg !751
  store float 0.000000e+00, ptr addrspace(271) %62, align 4, !dbg !803
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 332, !dbg !753
  store float 1.000000e+00, ptr addrspace(271) %63, align 4, !dbg !804
    #dbg_value(i32 6, !719, !DIExpression(), !723)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 384, !dbg !805
    #dbg_value(ptr addrspace(271) %64, !720, !DIExpression(), !735)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 400, !dbg !736
  store i8 -1, ptr addrspace(271) %65, align 4, !dbg !806
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 368, !dbg !740
  store float 0.000000e+00, ptr addrspace(271) %66, align 4, !dbg !807
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 372, !dbg !742
  store float 0.000000e+00, ptr addrspace(271) %67, align 4, !dbg !808
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 376, !dbg !744
  store float 0.000000e+00, ptr addrspace(271) %68, align 4, !dbg !809
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 380, !dbg !746
  store float 1.000000e+00, ptr addrspace(271) %69, align 4, !dbg !810
  store float 0.000000e+00, ptr addrspace(271) %64, align 4, !dbg !811
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 388, !dbg !749
  store float 0.000000e+00, ptr addrspace(271) %70, align 4, !dbg !812
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 392, !dbg !751
  store float 0.000000e+00, ptr addrspace(271) %71, align 4, !dbg !813
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 396, !dbg !753
  store float 1.000000e+00, ptr addrspace(271) %72, align 4, !dbg !814
    #dbg_value(i32 7, !719, !DIExpression(), !723)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 448, !dbg !815
    #dbg_value(ptr addrspace(271) %73, !720, !DIExpression(), !735)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 464, !dbg !736
  store i8 -1, ptr addrspace(271) %74, align 4, !dbg !816
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 432, !dbg !740
  store float 0.000000e+00, ptr addrspace(271) %75, align 4, !dbg !817
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 436, !dbg !742
  store float 0.000000e+00, ptr addrspace(271) %76, align 4, !dbg !818
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 440, !dbg !744
  store float 0.000000e+00, ptr addrspace(271) %77, align 4, !dbg !819
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 444, !dbg !746
  store float 1.000000e+00, ptr addrspace(271) %78, align 4, !dbg !820
  store float 0.000000e+00, ptr addrspace(271) %73, align 4, !dbg !821
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 452, !dbg !749
  store float 0.000000e+00, ptr addrspace(271) %79, align 4, !dbg !822
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 456, !dbg !751
  store float 0.000000e+00, ptr addrspace(271) %80, align 4, !dbg !823
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 460, !dbg !753
  store float 1.000000e+00, ptr addrspace(271) %81, align 4, !dbg !824
    #dbg_value(i32 8, !719, !DIExpression(), !723)
    #dbg_value(ptr addrspace(271) %73, !720, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !735)
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 2368, !dbg !825
  %83 = load ptr addrspace(271), ptr %82, align 4, !dbg !825
  %84 = icmp eq ptr addrspace(271) %83, null, !dbg !827
  br i1 %84, label %188, label %85, !dbg !828

85:                                               ; preds = %1
  %86 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !829
    #dbg_value(ptr addrspace(271) %86, !709, !DIExpression(), !723)
  store i32 -1, ptr addrspace(271) %86, align 4, !dbg !831
  br label %87, !dbg !832

87:                                               ; preds = %181, %85
  %88 = phi ptr addrspace(271) [ %7, %85 ], [ %187, %181 ], !dbg !723
  %89 = phi i32 [ 0, %85 ], [ %177, %181 ], !dbg !723
  %90 = phi i32 [ 0, %85 ], [ %185, %181 ], !dbg !723
    #dbg_value(i32 %90, !717, !DIExpression(), !723)
    #dbg_value(i32 %89, !716, !DIExpression(), !723)
    #dbg_value(ptr addrspace(271) %88, !714, !DIExpression(), !723)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 10, !dbg !833
  %92 = load i16, ptr addrspace(271) %91, align 2, !dbg !833
  %93 = zext i16 %92 to i32, !dbg !835
  %94 = tail call ptr @BtlObj_GetNode(ptr noundef %0, i32 noundef %93) #7, !dbg !836
  %95 = add nsw i32 %90, 1, !dbg !837
    #dbg_value(i32 %95, !717, !DIExpression(), !723)
  %96 = load i16, ptr addrspace(271) %91, align 2, !dbg !838
  %97 = zext i16 %96 to i32, !dbg !839
  %98 = sext i32 %95 to i64, !dbg !840
  %99 = getelementptr inbounds i32, ptr %3, i64 %98, !dbg !840
  store i32 %97, ptr %99, align 4, !dbg !841
    #dbg_value(i32 -1, !718, !DIExpression(), !723)
  %100 = icmp ugt i16 %96, 70, !dbg !842
  br i1 %100, label %101, label %176, !dbg !844

101:                                              ; preds = %87
  %102 = load ptr addrspace(271), ptr %82, align 4, !dbg !845
    #dbg_value(ptr addrspace(271) %102, !715, !DIExpression(), !723)
    #dbg_value(i32 0, !719, !DIExpression(), !723)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 752
  %104 = load i8, ptr addrspace(271) %103, align 1, !dbg !847
  %105 = zext i8 %104 to i16, !dbg !851
  %106 = icmp eq i16 %96, %105, !dbg !851
  br i1 %106, label %142, label %107, !dbg !852

107:                                              ; preds = %101
    #dbg_value(i32 1, !719, !DIExpression(), !723)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 753, !dbg !847
  %109 = load i8, ptr addrspace(271) %108, align 1, !dbg !847
  %110 = zext i8 %109 to i16, !dbg !853
  %111 = icmp eq i16 %96, %110, !dbg !853
  br i1 %111, label %142, label %112, !dbg !854

112:                                              ; preds = %107
    #dbg_value(i32 2, !719, !DIExpression(), !723)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 754, !dbg !847
  %114 = load i8, ptr addrspace(271) %113, align 1, !dbg !847
  %115 = zext i8 %114 to i16, !dbg !855
  %116 = icmp eq i16 %96, %115, !dbg !855
  br i1 %116, label %142, label %117, !dbg !856

117:                                              ; preds = %112
    #dbg_value(i32 3, !719, !DIExpression(), !723)
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 755, !dbg !847
  %119 = load i8, ptr addrspace(271) %118, align 1, !dbg !847
  %120 = zext i8 %119 to i16, !dbg !857
  %121 = icmp eq i16 %96, %120, !dbg !857
  br i1 %121, label %142, label %122, !dbg !858

122:                                              ; preds = %117
    #dbg_value(i32 4, !719, !DIExpression(), !723)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 756, !dbg !847
  %124 = load i8, ptr addrspace(271) %123, align 1, !dbg !847
  %125 = zext i8 %124 to i16, !dbg !859
  %126 = icmp eq i16 %96, %125, !dbg !859
  br i1 %126, label %142, label %127, !dbg !860

127:                                              ; preds = %122
    #dbg_value(i32 5, !719, !DIExpression(), !723)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 757, !dbg !847
  %129 = load i8, ptr addrspace(271) %128, align 1, !dbg !847
  %130 = zext i8 %129 to i16, !dbg !861
  %131 = icmp eq i16 %96, %130, !dbg !861
  br i1 %131, label %142, label %132, !dbg !862

132:                                              ; preds = %127
    #dbg_value(i32 6, !719, !DIExpression(), !723)
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 758, !dbg !847
  %134 = load i8, ptr addrspace(271) %133, align 1, !dbg !847
  %135 = zext i8 %134 to i16, !dbg !863
  %136 = icmp eq i16 %96, %135, !dbg !863
  br i1 %136, label %142, label %137, !dbg !864

137:                                              ; preds = %132
    #dbg_value(i32 7, !719, !DIExpression(), !723)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 759, !dbg !847
  %139 = load i8, ptr addrspace(271) %138, align 1, !dbg !847
  %140 = zext i8 %139 to i16, !dbg !865
  %141 = icmp eq i16 %96, %140, !dbg !865
  br i1 %141, label %142, label %176, !dbg !866

142:                                              ; preds = %137, %132, %127, %122, %117, %112, %107, %101
  %143 = phi i8 [ 0, %101 ], [ 1, %107 ], [ 2, %112 ], [ 3, %117 ], [ 4, %122 ], [ 5, %127 ], [ 6, %132 ], [ 7, %137 ]
    #dbg_value(i32 poison, !718, !DIExpression(), !723)
  %144 = load i32, ptr addrspace(271) %8, align 4, !dbg !867
  %145 = getelementptr inbounds %struct.BObjLink, ptr addrspace(271) %5, i32 %144, !dbg !870
    #dbg_value(ptr addrspace(271) %145, !713, !DIExpression(), !723)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 32, !dbg !871
  store i8 %143, ptr addrspace(271) %146, align 4, !dbg !872
  %147 = trunc nuw i16 %96 to i8, !dbg !873
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 33, !dbg !874
  store i8 %147, ptr addrspace(271) %148, align 1, !dbg !875
  %149 = sext i32 %90 to i64, !dbg !876
  %150 = getelementptr inbounds i32, ptr %3, i64 %149, !dbg !876
  %151 = load i32, ptr %150, align 4, !dbg !877
  %152 = trunc i32 %151 to i8, !dbg !878
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 34, !dbg !879
  store i8 %152, ptr addrspace(271) %153, align 2, !dbg !880
  %154 = sext i32 %89 to i64, !dbg !881
  %155 = getelementptr inbounds ptr addrspace(271), ptr %2, i64 %154, !dbg !881
  store ptr addrspace(271) %145, ptr %155, align 4, !dbg !882
  %156 = trunc i32 %89 to i8, !dbg !883
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 35, !dbg !884
  store i8 %156, ptr addrspace(271) %157, align 1, !dbg !885
  %158 = icmp sgt i32 %89, 0, !dbg !886
  br i1 %158, label %159, label %164, !dbg !888

159:                                              ; preds = %142
  %160 = zext nneg i32 %89 to i64, !dbg !889
  %161 = getelementptr ptr addrspace(271), ptr %2, i64 %160, !dbg !889
  %162 = getelementptr i8, ptr %161, i64 -4, !dbg !889
  %163 = load ptr addrspace(271), ptr %162, align 4, !dbg !891
  br label %164, !dbg !892

164:                                              ; preds = %142, %159
  %165 = phi ptr addrspace(271) [ %163, %159 ], [ null, %142 ], !dbg !893
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 36, !dbg !893
  store ptr addrspace(271) %165, ptr addrspace(271) %166, align 4, !dbg !893
  %167 = add nsw i32 %144, 1, !dbg !894
  store i32 %167, ptr addrspace(271) %8, align 4, !dbg !895
  %168 = add nsw i32 %89, 1, !dbg !896
    #dbg_value(i32 %168, !716, !DIExpression(), !723)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 4, !dbg !897
  %170 = load i16, ptr addrspace(271) %169, align 4, !dbg !897
  %171 = icmp eq i16 %170, 0, !dbg !899
  br i1 %171, label %176, label %172, !dbg !900

172:                                              ; preds = %164
  %173 = zext i16 %170 to i32, !dbg !901
  %174 = sub nsw i32 %168, %173, !dbg !902
    #dbg_value(i32 %174, !716, !DIExpression(), !723)
  %175 = tail call i32 @llvm.smax.i32(i32 %174, i32 0), !dbg !904
    #dbg_value(i32 %175, !716, !DIExpression(), !723)
  br label %176, !dbg !906

176:                                              ; preds = %137, %87, %164, %172
  %177 = phi i32 [ %175, %172 ], [ %168, %164 ], [ %89, %87 ], [ %89, %137 ], !dbg !723
    #dbg_value(i32 %177, !716, !DIExpression(), !723)
    #dbg_value(!DIArgList(i32 poison, i16 poison), !717, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value), !723)
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 6, !dbg !907
  %179 = load i16, ptr addrspace(271) %178, align 2, !dbg !907
  %180 = icmp eq i16 %179, 0, !dbg !909
  br i1 %180, label %181, label %188, !dbg !910

181:                                              ; preds = %176
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 4, !dbg !911
  %183 = load i16, ptr addrspace(271) %182, align 4, !dbg !911
    #dbg_value(!DIArgList(i32 %95, i16 %183), !717, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_minus, DW_OP_stack_value), !723)
  %184 = zext i16 %183 to i32, !dbg !913
    #dbg_value(!DIArgList(i32 %95, i32 %184), !717, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !723)
  %185 = sub nsw i32 %95, %184, !dbg !913
    #dbg_value(i32 %185, !717, !DIExpression(), !723)
  %186 = load i32, ptr addrspace(271) %88, align 4, !dbg !914
  %187 = getelementptr inbounds i8, ptr addrspace(271) %88, i32 %186, !dbg !915
    #dbg_value(ptr addrspace(271) %187, !714, !DIExpression(), !723)
  br label %87, !dbg !832, !llvm.loop !916

188:                                              ; preds = %176, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !918
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !918
  ret void, !dbg !919
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_UpdateChains(ptr noundef %0) local_unnamed_addr #0 !dbg !920 {
    #dbg_value(ptr %0, !922, !DIExpression(), !923)
  tail call void @BObjChainA_StepAll(ptr noundef %0) #8, !dbg !924
  tail call void @BObjChainB_StepAll(ptr noundef %0) #8, !dbg !925
    #dbg_value(ptr %0, !354, !DIExpression(), !926)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 5720, !dbg !928
  %3 = load i32, ptr %2, align 4, !dbg !928
  %4 = icmp eq i32 %3, 0, !dbg !929
  br i1 %4, label %6, label %5, !dbg !930

5:                                                ; preds = %1
  store i32 0, ptr %2, align 4, !dbg !931
  br label %11, !dbg !932

6:                                                ; preds = %1
    #dbg_value(float 0x3FEB333320000000, !355, !DIExpression(), !926)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 5696, !dbg !933
  tail call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef 0x3FEB333320000000) #7, !dbg !934
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 5712, !dbg !935
  %9 = load float, ptr %8, align 4, !dbg !936
  %10 = fmul float %9, 0x3FEB333320000000, !dbg !937
  store float %10, ptr %8, align 4, !dbg !938
  br label %11

11:                                               ; preds = %5, %6
  ret void, !dbg !939
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BObjChainA_StepAll(ptr noundef %0) local_unnamed_addr #0 !dbg !940 {
  %2 = alloca [16 x %struct.Mtx44], align 16, !DIAssignID !950
    #dbg_assign(i1 poison, !943, !DIExpression(), !950, ptr %2, !DIExpression(), !951)
    #dbg_value(ptr %0, !942, !DIExpression(), !951)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !952
    #dbg_value(i32 0, !946, !DIExpression(), !951)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 5136
  %4 = load i32, ptr %3, align 4, !dbg !953
  %5 = icmp sgt i32 %4, 0, !dbg !955
  br i1 %5, label %6, label %39, !dbg !956

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4112
  br label %8, !dbg !956

8:                                                ; preds = %6, %34
  %9 = phi i64 [ 0, %6 ], [ %35, %34 ]
    #dbg_value(i64 %9, !946, !DIExpression(), !951)
  %10 = getelementptr inbounds nuw %struct.BObjLink, ptr %7, i64 %9, !dbg !957
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !959
  %12 = load i8, ptr %11, align 4, !dbg !960
    #dbg_value(i8 %12, !947, !DIExpression(), !951)
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 34, !dbg !961
  %14 = load i8, ptr %13, align 2, !dbg !962
    #dbg_value(i8 %14, !948, !DIExpression(), !951)
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 33, !dbg !963
  %16 = load i8, ptr %15, align 1, !dbg !964
    #dbg_value(i8 %16, !949, !DIExpression(), !951)
  %17 = icmp sgt i8 %12, -1, !dbg !965
  br i1 %17, label %18, label %34, !dbg !967

18:                                               ; preds = %8
  %19 = icmp slt i8 %14, 1, !dbg !968
  br i1 %19, label %20, label %28, !dbg !971

20:                                               ; preds = %18
  %21 = sext i8 %16 to i32, !dbg !972
  %22 = call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef %21) #7, !dbg !974
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !975
    #dbg_value(ptr addrspace(271) %23, !945, !DIExpression(), !951)
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !976
  br i1 %24, label %34, label %25, !dbg !978

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 80, !dbg !979
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !981
  call void @BObjChainA_Step(ptr noundef nonnull %0, ptr noundef nonnull %10, ptr noundef %27, ptr noundef nonnull %2) #8, !dbg !982
  br label %34, !dbg !983

28:                                               ; preds = %18
  %29 = zext nneg i8 %14 to i64, !dbg !984
  %30 = add nuw nsw i64 %29, 4294967295, !dbg !985
  %31 = and i64 %30, 4294967295, !dbg !987
  %32 = getelementptr inbounds nuw %struct.Mtx44, ptr %2, i64 %31, !dbg !987
  %33 = getelementptr inbounds nuw %struct.Mtx44, ptr %2, i64 %29, !dbg !988
  call void @BObjChainA_Step(ptr noundef nonnull %0, ptr noundef nonnull %10, ptr noundef nonnull %32, ptr noundef nonnull %33) #8, !dbg !989
  br label %34

34:                                               ; preds = %8, %20, %25, %28
  %35 = add nuw nsw i64 %9, 1, !dbg !990
    #dbg_value(i64 %35, !946, !DIExpression(), !951)
  %36 = load i32, ptr %3, align 4, !dbg !953
  %37 = sext i32 %36 to i64, !dbg !991
  %38 = icmp slt i64 %35, %37, !dbg !991
  br i1 %38, label %8, label %39, !dbg !992, !llvm.loop !993

39:                                               ; preds = %34, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !996
  ret void, !dbg !997
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BObjChainB_StepAll(ptr noundef %0) local_unnamed_addr #0 !dbg !998 {
  %2 = alloca [8 x %struct.Mtx44], align 16, !DIAssignID !1008
    #dbg_assign(i1 poison, !1001, !DIExpression(), !1008, ptr %2, !DIExpression(), !1009)
    #dbg_value(ptr %0, !1000, !DIExpression(), !1009)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !1010
    #dbg_value(i32 0, !1004, !DIExpression(), !1009)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 5664
  %4 = load i32, ptr %3, align 4, !dbg !1011
  %5 = icmp sgt i32 %4, 0, !dbg !1013
  br i1 %5, label %6, label %39, !dbg !1014

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 5152
  br label %8, !dbg !1014

8:                                                ; preds = %6, %34
  %9 = phi i64 [ 0, %6 ], [ %35, %34 ]
    #dbg_value(i64 %9, !1004, !DIExpression(), !1009)
  %10 = getelementptr inbounds nuw %struct.BObjLink, ptr %7, i64 %9, !dbg !1015
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !1017
  %12 = load i8, ptr %11, align 4, !dbg !1018
    #dbg_value(i8 %12, !1005, !DIExpression(), !1009)
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 35, !dbg !1019
  %14 = load i8, ptr %13, align 1, !dbg !1020
    #dbg_value(i8 %14, !1006, !DIExpression(), !1009)
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 33, !dbg !1021
  %16 = load i8, ptr %15, align 1, !dbg !1022
    #dbg_value(i8 %16, !1007, !DIExpression(), !1009)
  %17 = icmp sgt i8 %12, -1, !dbg !1023
  br i1 %17, label %18, label %34, !dbg !1025

18:                                               ; preds = %8
  %19 = icmp slt i8 %14, 1, !dbg !1026
  br i1 %19, label %20, label %28, !dbg !1029

20:                                               ; preds = %18
  %21 = sext i8 %16 to i32, !dbg !1030
  %22 = call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef %21) #7, !dbg !1032
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !1033
    #dbg_value(ptr addrspace(271) %23, !1003, !DIExpression(), !1009)
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !1034
  br i1 %24, label %34, label %25, !dbg !1036

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 80, !dbg !1037
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1039
  call void @BObjChainB_Step(ptr noundef nonnull %0, ptr noundef nonnull %10, ptr noundef %27, ptr noundef nonnull %2) #8, !dbg !1040
  br label %34, !dbg !1041

28:                                               ; preds = %18
  %29 = zext nneg i8 %14 to i64, !dbg !1042
  %30 = add nuw nsw i64 %29, 4294967295, !dbg !1043
  %31 = and i64 %30, 4294967295, !dbg !1045
  %32 = getelementptr inbounds nuw %struct.Mtx44, ptr %2, i64 %31, !dbg !1045
  %33 = getelementptr inbounds nuw %struct.Mtx44, ptr %2, i64 %29, !dbg !1046
  call void @BObjChainB_Step(ptr noundef nonnull %0, ptr noundef nonnull %10, ptr noundef nonnull %32, ptr noundef nonnull %33) #8, !dbg !1047
  br label %34

34:                                               ; preds = %8, %20, %25, %28
  %35 = add nuw nsw i64 %9, 1, !dbg !1048
    #dbg_value(i64 %35, !1004, !DIExpression(), !1009)
  %36 = load i32, ptr %3, align 4, !dbg !1011
  %37 = sext i32 %36 to i64, !dbg !1049
  %38 = icmp slt i64 %35, %37, !dbg !1049
  br i1 %38, label %8, label %39, !dbg !1050, !llvm.loop !1051

39:                                               ; preds = %34, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !1054
  ret void, !dbg !1055
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local float @BtlObj_ChaosRand(ptr noundef captures(none) %0) local_unnamed_addr #3 !dbg !1056 {
    #dbg_value(ptr %0, !1060, !DIExpression(), !1061)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 5716, !dbg !1062
  %3 = load float, ptr %2, align 4, !dbg !1062
  %4 = fcmp oeq float %3, 0.000000e+00, !dbg !1064
  %5 = select i1 %4, float 5.000000e-01, float %3, !dbg !1065
  %6 = fmul float %5, 0x400FFFCB80000000, !dbg !1066
  %7 = fsub float 1.000000e+00, %5, !dbg !1067
  %8 = fmul float %6, %7, !dbg !1068
  store float %8, ptr %2, align 4, !dbg !1069
  ret float %8, !dbg !1070
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @BObjChainB_WrapAngle(float noundef %0) local_unnamed_addr #4 !dbg !1071 {
    #dbg_value(float %0, !1075, !DIExpression(), !1076)
  %2 = fcmp olt float %0, 0xC00921FB40000000, !dbg !1077
  %3 = fadd float %0, 0x401921FB40000000, !dbg !1079
  %4 = select i1 %2, float %3, float %0, !dbg !1079
    #dbg_value(float %4, !1075, !DIExpression(), !1076)
  %5 = fcmp ogt float %4, 0x400921FB40000000, !dbg !1080
  %6 = fadd float %4, 0xC01921FB40000000, !dbg !1082
  %7 = select i1 %5, float %6, float %4, !dbg !1082
    #dbg_value(float %7, !1075, !DIExpression(), !1076)
  ret float %7, !dbg !1083
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BObjChainB_Step(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !1084 {
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !1139
    #dbg_assign(i1 poison, !1094, !DIExpression(), !1139, ptr %5, !DIExpression(), !1140)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1141
    #dbg_assign(i1 poison, !1095, !DIExpression(), !1141, ptr %6, !DIExpression(), !1140)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1142
    #dbg_assign(i1 poison, !1096, !DIExpression(), !1142, ptr %7, !DIExpression(), !1140)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1143
    #dbg_assign(i1 poison, !1097, !DIExpression(), !1143, ptr %8, !DIExpression(), !1140)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1144
    #dbg_assign(i1 poison, !1098, !DIExpression(), !1144, ptr %9, !DIExpression(), !1140)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !1145
    #dbg_assign(i1 poison, !1099, !DIExpression(), !1145, ptr %10, !DIExpression(), !1140)
  %11 = alloca %struct.Quat, align 4, !DIAssignID !1146
    #dbg_assign(i1 poison, !1100, !DIExpression(), !1146, ptr %11, !DIExpression(), !1140)
  %12 = alloca %struct.Quat, align 4, !DIAssignID !1147
    #dbg_assign(i1 poison, !1101, !DIExpression(), !1147, ptr %12, !DIExpression(), !1140)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !1148
    #dbg_assign(i1 poison, !1102, !DIExpression(), !1148, ptr %13, !DIExpression(), !1140)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !1149
    #dbg_assign(i1 poison, !1103, !DIExpression(), !1149, ptr %14, !DIExpression(), !1140)
  %15 = alloca %struct.Vec4, align 4, !DIAssignID !1150
    #dbg_assign(i1 poison, !1104, !DIExpression(), !1150, ptr %15, !DIExpression(), !1140)
  %16 = alloca %struct.Quat, align 4, !DIAssignID !1151
    #dbg_assign(i1 poison, !1105, !DIExpression(), !1151, ptr %16, !DIExpression(), !1140)
  %17 = alloca %struct.Quat, align 4, !DIAssignID !1152
    #dbg_assign(i1 poison, !1106, !DIExpression(), !1152, ptr %17, !DIExpression(), !1140)
  %18 = alloca %struct.Quat, align 4, !DIAssignID !1153
    #dbg_assign(i1 poison, !1107, !DIExpression(), !1153, ptr %18, !DIExpression(), !1140)
  %19 = alloca %struct.Quat, align 4, !DIAssignID !1154
    #dbg_assign(i1 poison, !1108, !DIExpression(), !1154, ptr %19, !DIExpression(), !1140)
  %20 = alloca %struct.Mtx44, align 4, !DIAssignID !1155
    #dbg_assign(i1 poison, !1113, !DIExpression(), !1155, ptr %20, !DIExpression(), !1140)
    #dbg_value(ptr %0, !1090, !DIExpression(), !1140)
    #dbg_value(ptr %1, !1091, !DIExpression(), !1140)
    #dbg_value(ptr %2, !1092, !DIExpression(), !1140)
    #dbg_value(ptr %3, !1093, !DIExpression(), !1140)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #9, !dbg !1156
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #9, !dbg !1157
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #9, !dbg !1158
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #9, !dbg !1159
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #9, !dbg !1160
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #9, !dbg !1161
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #9, !dbg !1162
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #9, !dbg !1163
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #9, !dbg !1164
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #9, !dbg !1165
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #9, !dbg !1166
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #9, !dbg !1167
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #9, !dbg !1168
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #9, !dbg !1169
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #9, !dbg !1170
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #9, !dbg !1171
    #dbg_value(float 1.000000e+00, !1118, !DIExpression(), !1140)
    #dbg_value(float 1.000000e+00, !1119, !DIExpression(), !1140)
    #dbg_value(float 3.000000e+01, !1120, !DIExpression(), !1140)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 33, !dbg !1172
  %22 = load i8, ptr %21, align 1, !dbg !1173
  %23 = sext i8 %22 to i32, !dbg !1174
    #dbg_value(i32 %23, !1134, !DIExpression(), !1140)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !1175
  %25 = load i32, ptr %24, align 4, !dbg !1177
  %26 = and i32 %25, 16777216, !dbg !1178
  %27 = icmp eq i32 %26, 0, !dbg !1179
  %28 = select i1 %27, float 1.000000e+00, float 2.000000e+00, !dbg !1180
  %29 = select i1 %27, float 1.000000e+00, float 5.000000e-01, !dbg !1180
    #dbg_value(float %29, !1118, !DIExpression(), !1140)
    #dbg_value(float %28, !1119, !DIExpression(), !1140)
    #dbg_value(float poison, !1120, !DIExpression(), !1140)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 2368, !dbg !1181
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !1182
    #dbg_value(ptr addrspace(271) %31, !1114, !DIExpression(), !1140)
    #dbg_value(float 0x3FE0C15220000000, !1135, !DIExpression(), !1140)
    #dbg_value(float 0x3FB6571820000000, !1136, !DIExpression(), !1140)
    #dbg_value(float 0x3FD3333320000000, !1137, !DIExpression(), !1140)
    #dbg_value(float 5.000000e-01, !1138, !DIExpression(), !1140)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1183
  %33 = load i8, ptr %32, align 4, !dbg !1184
    #dbg_value(i8 %33, !1133, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1140)
  store float 0.000000e+00, ptr %13, align 4, !dbg !1185, !DIAssignID !1186
    #dbg_assign(float 0.000000e+00, !1102, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1186, ptr %13, !DIExpression(), !1140)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 760, !dbg !1187
  %35 = sext i8 %33 to i32, !dbg !1188
  %36 = getelementptr inbounds i8, ptr addrspace(271) %34, i32 %35, !dbg !1188
  %37 = load i8, ptr addrspace(271) %36, align 1, !dbg !1188
  %38 = sitofp i8 %37 to float, !dbg !1188
  %39 = fmul float %38, 0x400921FB40000000, !dbg !1189
  %40 = fdiv float %39, 1.800000e+02, !dbg !1190
  %41 = tail call float @Mathf_Cos(float noundef %40) #7, !dbg !1191
  %42 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !1192
  store float %41, ptr %42, align 4, !dbg !1193, !DIAssignID !1194
    #dbg_assign(float %41, !1102, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1194, ptr %42, !DIExpression(), !1140)
  %43 = load i8, ptr addrspace(271) %36, align 1, !dbg !1195
  %44 = sitofp i8 %43 to float, !dbg !1195
  %45 = fmul float %44, 0x400921FB40000000, !dbg !1196
  %46 = fdiv float %45, 1.800000e+02, !dbg !1197
  %47 = tail call float @Mathf_Sin(float noundef %46) #7, !dbg !1198
  %48 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !1199
  store float %47, ptr %48, align 4, !dbg !1200, !DIAssignID !1201
    #dbg_assign(float %47, !1102, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1201, ptr %48, !DIExpression(), !1140)
  %49 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !1202
  store float 0.000000e+00, ptr %49, align 4, !dbg !1203, !DIAssignID !1204
    #dbg_assign(float 0.000000e+00, !1102, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1204, ptr %49, !DIExpression(), !1140)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 768, !dbg !1205
  %51 = getelementptr inbounds float, ptr addrspace(271) %50, i32 %35, !dbg !1206
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !1207
    #dbg_value(float %52, !1123, !DIExpression(), !1140)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 800, !dbg !1208
  %54 = getelementptr inbounds float, ptr addrspace(271) %53, i32 %35, !dbg !1209
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !1210
    #dbg_value(float %55, !1124, !DIExpression(), !1140)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 832, !dbg !1211
  %57 = getelementptr inbounds i8, ptr addrspace(271) %56, i32 %35, !dbg !1212
  %58 = load i8, ptr addrspace(271) %57, align 1, !dbg !1212
  %59 = sitofp i8 %58 to float, !dbg !1212
  %60 = fmul float %59, 0x400921FB40000000, !dbg !1213
  %61 = fdiv float %60, 1.800000e+02, !dbg !1214
    #dbg_value(float %61, !1121, !DIExpression(), !1140)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 840, !dbg !1215
  %63 = getelementptr inbounds i8, ptr addrspace(271) %62, i32 %35, !dbg !1216
  %64 = load i8, ptr addrspace(271) %63, align 1, !dbg !1216
  %65 = sitofp i8 %64 to float, !dbg !1216
  %66 = fmul float %65, 0x400921FB40000000, !dbg !1217
  %67 = fdiv float %66, 1.800000e+02, !dbg !1218
    #dbg_value(float %67, !1122, !DIExpression(), !1140)
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef %1) #7, !dbg !1219
  %68 = call ptr @BtlObj_GetNode(ptr noundef %0, i32 noundef %23) #7, !dbg !1220
  %69 = addrspacecast ptr %68 to ptr addrspace(271), !dbg !1221
    #dbg_value(ptr addrspace(271) %69, !1115, !DIExpression(), !1140)
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !1222
  br i1 %70, label %405, label %71, !dbg !1224

71:                                               ; preds = %4
  call void @Mtx_InverseRT(ptr noundef nonnull %5, ptr noundef %2) #7, !dbg !1225
  call void @Vec4_SetZero(ptr noundef nonnull %6) #7, !dbg !1226
  call void @Vec4_SetZero(ptr noundef nonnull %8) #7, !dbg !1227
  call void @Vec4_SetZero(ptr noundef nonnull %9) #7, !dbg !1228
  %72 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1229
  %73 = load ptr addrspace(271), ptr %72, align 4, !dbg !1229
  %74 = icmp eq ptr addrspace(271) %73, null, !dbg !1231
  br i1 %74, label %77, label %75, !dbg !1232

75:                                               ; preds = %71
  %76 = fmul float %28, 0x3FD3333320000000, !dbg !1233
  br label %81, !dbg !1232

77:                                               ; preds = %71
  call void @BtlObj_GetNodeVelocity(ptr noundef nonnull %0, i32 noundef %23, ptr noundef nonnull %10) #7, !dbg !1234
  %78 = getelementptr inbounds nuw i8, ptr %10, i64 12, !dbg !1236
  store float 0.000000e+00, ptr %78, align 4, !dbg !1237, !DIAssignID !1238
    #dbg_assign(float 0.000000e+00, !1099, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1238, ptr %78, !DIExpression(), !1140)
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 2464, !dbg !1239
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef nonnull %79, ptr noundef nonnull %10) #7, !dbg !1240
  %80 = fmul float %28, 0x3FD3333320000000, !dbg !1241
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %10, float noundef %80) #7, !dbg !1242
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %10) #7, !dbg !1243
  br label %81, !dbg !1244

81:                                               ; preds = %75, %77
  %82 = phi float [ %76, %75 ], [ %80, %77 ], !dbg !1233
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 5680, !dbg !1245
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %83, float noundef %82) #7, !dbg !1246
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %10) #7, !dbg !1247
  %84 = call float @Vec3_Length(ptr noundef nonnull %8) #7, !dbg !1248
    #dbg_value(float %84, !1126, !DIExpression(), !1140)
  %85 = select i1 %27, float 0x404725ECE0000000, float 0x403725ECE0000000, !dbg !1180
  %86 = fcmp olt float %85, %84, !dbg !1249
  br i1 %86, label %87, label %88, !dbg !1251

87:                                               ; preds = %81
  call void @Vec4_SetZero(ptr noundef nonnull %8) #7, !dbg !1252
  br label %88, !dbg !1254

88:                                               ; preds = %87, %81
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %8) #7, !dbg !1255
  %89 = call i32 @BtlStage_GetLightDir(ptr noundef nonnull %14) #7, !dbg !1256
  %90 = call float @Vec3_Length(ptr noundef nonnull %14) #7, !dbg !1257
    #dbg_value(float %90, !1126, !DIExpression(), !1140)
  %91 = fcmp ogt float %90, 0x3F50624DC0000000, !dbg !1258
  br i1 %91, label %92, label %112, !dbg !1260

92:                                               ; preds = %88
  %93 = load float, ptr %14, align 4, !dbg !1261
  %94 = fdiv float %93, %90, !dbg !1263
  %95 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !1264
  %96 = load float, ptr %95, align 4, !dbg !1264
  %97 = fmul float %94, %96, !dbg !1265
  %98 = fmul float %97, 0x3FC9999980000000, !dbg !1266
  store float %98, ptr %9, align 4, !dbg !1267, !DIAssignID !1268
    #dbg_assign(float %98, !1098, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1268, ptr %9, !DIExpression(), !1140)
  %99 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !1269
  %100 = load float, ptr %99, align 4, !dbg !1269
  %101 = fdiv float %100, %90, !dbg !1270
  %102 = fmul float %96, %101, !dbg !1271
  %103 = fmul float %102, 0x3FC9999980000000, !dbg !1272
  %104 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !1273
  store float %103, ptr %104, align 4, !dbg !1274, !DIAssignID !1275
    #dbg_assign(float %103, !1098, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1275, ptr %104, !DIExpression(), !1140)
  %105 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !1276
  %106 = load float, ptr %105, align 4, !dbg !1276
  %107 = fdiv float %106, %90, !dbg !1277
  %108 = fmul float %96, %107, !dbg !1278
  %109 = fmul float %108, 0x3FC9999980000000, !dbg !1279
  %110 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !1280
  store float %109, ptr %110, align 4, !dbg !1281, !DIAssignID !1282
    #dbg_assign(float %109, !1098, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1282, ptr %110, !DIExpression(), !1140)
  %111 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !1283
  store float 0.000000e+00, ptr %111, align 4, !dbg !1284, !DIAssignID !1285
    #dbg_assign(float 0.000000e+00, !1098, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1285, ptr %111, !DIExpression(), !1140)
  br label %112, !dbg !1286

112:                                              ; preds = %92, %88
  %113 = load ptr addrspace(271), ptr %72, align 4, !dbg !1287
    #dbg_value(ptr addrspace(271) %113, !1117, !DIExpression(), !1140)
  %114 = icmp eq ptr addrspace(271) %113, null, !dbg !1288
  br i1 %114, label %115, label %146, !dbg !1290

115:                                              ; preds = %112
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1291
  %117 = load float, ptr %116, align 4, !dbg !1293
  %118 = fmul float %29, 0x3FB9999980000000, !dbg !1294
  %119 = fadd float %118, %117, !dbg !1295
    #dbg_value(float %119, !1075, !DIExpression(), !1296)
  %120 = fcmp olt float %119, 0xC00921FB40000000, !dbg !1298
  %121 = fadd float %119, 0x401921FB40000000, !dbg !1299
  %122 = select i1 %120, float %121, float %119, !dbg !1299
    #dbg_value(float %122, !1075, !DIExpression(), !1296)
  %123 = fcmp ogt float %122, 0x400921FB40000000, !dbg !1300
  %124 = fadd float %122, 0xC01921FB40000000, !dbg !1301
  %125 = select i1 %123, float %124, float %122, !dbg !1301
    #dbg_value(float %125, !1075, !DIExpression(), !1296)
  store float %125, ptr %116, align 4, !dbg !1302
  %126 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !1303
  %127 = load float, ptr %126, align 4, !dbg !1303
  %128 = fmul float %29, 0x3FCD70A3C0000000, !dbg !1304
  %129 = fadd float %128, %127, !dbg !1305
    #dbg_value(float %129, !1075, !DIExpression(), !1306)
  %130 = fcmp olt float %129, 0xC00921FB40000000, !dbg !1308
  %131 = fadd float %129, 0x401921FB40000000, !dbg !1309
  %132 = select i1 %130, float %131, float %129, !dbg !1309
    #dbg_value(float %132, !1075, !DIExpression(), !1306)
  %133 = fcmp ogt float %132, 0x400921FB40000000, !dbg !1310
  %134 = fadd float %132, 0xC01921FB40000000, !dbg !1311
  %135 = select i1 %133, float %134, float %132, !dbg !1311
    #dbg_value(float %135, !1075, !DIExpression(), !1306)
  store float %135, ptr %126, align 4, !dbg !1312
  %136 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1313
  %137 = load float, ptr %136, align 4, !dbg !1313
  %138 = fmul float %29, 0x3FD147AE00000000, !dbg !1314
  %139 = fadd float %138, %137, !dbg !1315
    #dbg_value(float %139, !1075, !DIExpression(), !1316)
  %140 = fcmp olt float %139, 0xC00921FB40000000, !dbg !1318
  %141 = fadd float %139, 0x401921FB40000000, !dbg !1319
  %142 = select i1 %140, float %141, float %139, !dbg !1319
    #dbg_value(float %142, !1075, !DIExpression(), !1316)
  %143 = fcmp ogt float %142, 0x400921FB40000000, !dbg !1320
  %144 = fadd float %142, 0xC01921FB40000000, !dbg !1321
  %145 = select i1 %143, float %144, float %142, !dbg !1321
    #dbg_value(float %145, !1075, !DIExpression(), !1316)
  store float %145, ptr %136, align 4, !dbg !1322
  br label %177, !dbg !1323

146:                                              ; preds = %112
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 40, !dbg !1324
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !1326
  %149 = fadd float %148, 0xBFECCCCCC0000000, !dbg !1327
    #dbg_value(float %149, !1075, !DIExpression(), !1328)
  %150 = fcmp olt float %149, 0xC00921FB40000000, !dbg !1330
  %151 = fadd float %149, 0x401921FB40000000, !dbg !1331
  %152 = select i1 %150, float %151, float %149, !dbg !1331
    #dbg_value(float %152, !1075, !DIExpression(), !1328)
  %153 = fcmp ogt float %152, 0x400921FB40000000, !dbg !1332
  %154 = fadd float %152, 0xC01921FB40000000, !dbg !1333
  %155 = select i1 %153, float %154, float %152, !dbg !1333
    #dbg_value(float %155, !1075, !DIExpression(), !1328)
  %156 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1334
  store float %155, ptr %156, align 4, !dbg !1335
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 44, !dbg !1336
  %158 = load float, ptr addrspace(271) %157, align 4, !dbg !1336
  %159 = fadd float %158, 0xBFECCCCCC0000000, !dbg !1337
    #dbg_value(float %159, !1075, !DIExpression(), !1338)
  %160 = fcmp olt float %159, 0xC00921FB40000000, !dbg !1340
  %161 = fadd float %159, 0x401921FB40000000, !dbg !1341
  %162 = select i1 %160, float %161, float %159, !dbg !1341
    #dbg_value(float %162, !1075, !DIExpression(), !1338)
  %163 = fcmp ogt float %162, 0x400921FB40000000, !dbg !1342
  %164 = fadd float %162, 0xC01921FB40000000, !dbg !1343
  %165 = select i1 %163, float %164, float %162, !dbg !1343
    #dbg_value(float %165, !1075, !DIExpression(), !1338)
  %166 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !1344
  store float %165, ptr %166, align 4, !dbg !1345
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 48, !dbg !1346
  %168 = load float, ptr addrspace(271) %167, align 4, !dbg !1346
  %169 = fadd float %168, 0xBFECCCCCC0000000, !dbg !1347
    #dbg_value(float %169, !1075, !DIExpression(), !1348)
  %170 = fcmp olt float %169, 0xC00921FB40000000, !dbg !1350
  %171 = fadd float %169, 0x401921FB40000000, !dbg !1351
  %172 = select i1 %170, float %171, float %169, !dbg !1351
    #dbg_value(float %172, !1075, !DIExpression(), !1348)
  %173 = fcmp ogt float %172, 0x400921FB40000000, !dbg !1352
  %174 = fadd float %172, 0xC01921FB40000000, !dbg !1353
  %175 = select i1 %173, float %174, float %172, !dbg !1353
    #dbg_value(float %175, !1075, !DIExpression(), !1348)
  %176 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1354
  store float %175, ptr %176, align 4, !dbg !1355
  br label %177

177:                                              ; preds = %146, %115
  %178 = phi float [ %155, %146 ], [ %125, %115 ], !dbg !1356
    #dbg_value(float 0.000000e+00, !1127, !DIExpression(), !1140)
  %179 = call float @Mathf_Sin(float noundef %178) #7, !dbg !1357
  %180 = fmul float %179, 2.500000e-01, !dbg !1358
  %181 = fadd float %180, 2.500000e-01, !dbg !1359
    #dbg_value(float %181, !1127, !DIExpression(), !1140)
  %182 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !1360
  %183 = load float, ptr %182, align 4, !dbg !1360
  %184 = call float @Mathf_Sin(float noundef %183) #7, !dbg !1361
  %185 = fmul float %184, 1.250000e-01, !dbg !1362
  %186 = fadd float %185, 1.250000e-01, !dbg !1363
  %187 = fadd float %181, %186, !dbg !1364
    #dbg_value(float %187, !1127, !DIExpression(), !1140)
  %188 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1365
  %189 = load float, ptr %188, align 4, !dbg !1365
  %190 = call float @Mathf_Sin(float noundef %189) #7, !dbg !1366
  %191 = fmul float %190, 1.250000e-01, !dbg !1367
  %192 = fadd float %191, 1.250000e-01, !dbg !1368
  %193 = fadd float %187, %192, !dbg !1369
    #dbg_value(float %193, !1127, !DIExpression(), !1140)
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef %193) #7, !dbg !1370
  %194 = fmul float %28, 5.000000e-01, !dbg !1371
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %8, float noundef %194) #7, !dbg !1372
  call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %10) #7, !dbg !1373
  %195 = getelementptr inbounds nuw i8, ptr %0, i64 5696, !dbg !1374
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %195) #7, !dbg !1375
  %196 = getelementptr inbounds nuw i8, ptr %0, i64 5712, !dbg !1376
  %197 = load float, ptr %196, align 4, !dbg !1376
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %13, float noundef %197) #7, !dbg !1377
  %198 = getelementptr inbounds nuw i8, ptr %10, i64 12, !dbg !1378
  store float 0.000000e+00, ptr %198, align 4, !dbg !1379, !DIAssignID !1380
    #dbg_assign(float 0.000000e+00, !1099, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1380, ptr %198, !DIExpression(), !1140)
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef nonnull %5, ptr noundef nonnull %10) #7, !dbg !1381
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %10) #7, !dbg !1382
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #7, !dbg !1383
  %199 = call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef 3) #7, !dbg !1384
  %200 = addrspacecast ptr %199 to ptr addrspace(271), !dbg !1385
    #dbg_value(ptr addrspace(271) %200, !1116, !DIExpression(), !1140)
  %201 = icmp eq ptr addrspace(271) %200, null, !dbg !1386
  br i1 %201, label %205, label %202, !dbg !1388

202:                                              ; preds = %177
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 16, !dbg !1389
  %204 = addrspacecast ptr addrspace(271) %203 to ptr, !dbg !1391
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %204) #7, !dbg !1392
  br label %205, !dbg !1393

205:                                              ; preds = %202, %177
  %206 = call float @Vec3_Length(ptr noundef nonnull %83) #7, !dbg !1394
  %207 = fmul float %206, 2.000000e+00, !dbg !1395
  %208 = fmul float %28, %207, !dbg !1396
    #dbg_value(float %208, !1125, !DIExpression(), !1140)
  %209 = call float @Vec3_Length(ptr noundef nonnull %195) #7, !dbg !1397
  %210 = fmul float %209, 4.000000e+00, !dbg !1398
  %211 = fadd float %208, %210, !dbg !1399
    #dbg_value(float %211, !1125, !DIExpression(), !1140)
  %212 = load float, ptr %196, align 4, !dbg !1400
  %213 = fmul float %212, 4.000000e+00, !dbg !1401
  %214 = fadd float %211, %213, !dbg !1402
    #dbg_value(float %214, !1125, !DIExpression(), !1140)
  %215 = getelementptr inbounds nuw i8, ptr %1, i64 35, !dbg !1403
  %216 = load i8, ptr %215, align 1, !dbg !1403
  %217 = and i8 %216, 1, !dbg !1405
  %218 = icmp eq i8 %217, 0, !dbg !1406
  %219 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1407
  %220 = load float, ptr %219, align 4, !dbg !1407
  %221 = fmul float %214, 0x3FB9999980000000, !dbg !1407
    #dbg_value(ptr %0, !1060, !DIExpression(), !1408)
    #dbg_value(ptr %0, !1060, !DIExpression(), !1411)
  %222 = getelementptr inbounds nuw i8, ptr %0, i64 5716, !dbg !1414
  %223 = load float, ptr %222, align 4, !dbg !1414
  %224 = fcmp oeq float %223, 0.000000e+00, !dbg !1415
  %225 = select i1 %224, float 5.000000e-01, float %223, !dbg !1416
  %226 = fmul float %225, 0x400FFFCB80000000, !dbg !1417
  %227 = fsub float 1.000000e+00, %225, !dbg !1418
  %228 = fmul float %226, %227, !dbg !1419
  store float %228, ptr %222, align 4, !dbg !1420
  %229 = fmul float %228, 0x3FD3333320000000, !dbg !1407
  %230 = fadd float %229, 0x3FECCCCCC0000000, !dbg !1407
  %231 = fmul float %221, %230, !dbg !1407
  br i1 %218, label %279, label %232, !dbg !1421

232:                                              ; preds = %205
  %233 = fmul float %29, %231, !dbg !1422
  %234 = fadd float %220, %233, !dbg !1423
    #dbg_value(float %234, !1075, !DIExpression(), !1424)
  %235 = fcmp olt float %234, 0xC00921FB40000000, !dbg !1426
  %236 = fadd float %234, 0x401921FB40000000, !dbg !1427
  %237 = select i1 %235, float %236, float %234, !dbg !1427
    #dbg_value(float %237, !1075, !DIExpression(), !1424)
  %238 = fcmp ogt float %237, 0x400921FB40000000, !dbg !1428
  %239 = fadd float %237, 0xC01921FB40000000, !dbg !1429
  %240 = select i1 %238, float %239, float %237, !dbg !1429
    #dbg_value(float %240, !1075, !DIExpression(), !1424)
  store float %240, ptr %219, align 4, !dbg !1430
  %241 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1431
  %242 = load float, ptr %241, align 4, !dbg !1431
    #dbg_value(ptr %0, !1060, !DIExpression(), !1432)
  %243 = load float, ptr %222, align 4, !dbg !1434
  %244 = fcmp oeq float %243, 0.000000e+00, !dbg !1435
  %245 = select i1 %244, float 5.000000e-01, float %243, !dbg !1436
  %246 = fmul float %245, 0x400FFFCB80000000, !dbg !1437
  %247 = fsub float 1.000000e+00, %245, !dbg !1438
  %248 = fmul float %246, %247, !dbg !1439
  store float %248, ptr %222, align 4, !dbg !1440
  %249 = fmul float %248, 0x3FD3333320000000, !dbg !1441
  %250 = fadd float %249, 0x3FE6666660000000, !dbg !1442
  %251 = fmul float %221, %250, !dbg !1443
  %252 = fmul float %29, %251, !dbg !1444
  %253 = fadd float %242, %252, !dbg !1445
    #dbg_value(float %253, !1075, !DIExpression(), !1446)
  %254 = fcmp olt float %253, 0xC00921FB40000000, !dbg !1448
  %255 = fadd float %253, 0x401921FB40000000, !dbg !1449
  %256 = select i1 %254, float %255, float %253, !dbg !1449
    #dbg_value(float %256, !1075, !DIExpression(), !1446)
  %257 = fcmp ogt float %256, 0x400921FB40000000, !dbg !1450
  %258 = fadd float %256, 0xC01921FB40000000, !dbg !1451
  %259 = select i1 %257, float %258, float %256, !dbg !1451
    #dbg_value(float %259, !1075, !DIExpression(), !1446)
  store float %259, ptr %241, align 4, !dbg !1452
  %260 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1453
  %261 = load float, ptr %260, align 4, !dbg !1453
    #dbg_value(ptr %0, !1060, !DIExpression(), !1454)
  %262 = load float, ptr %222, align 4, !dbg !1456
  %263 = fcmp oeq float %262, 0.000000e+00, !dbg !1457
  %264 = select i1 %263, float 5.000000e-01, float %262, !dbg !1458
  %265 = fmul float %264, 0x400FFFCB80000000, !dbg !1459
  %266 = fsub float 1.000000e+00, %264, !dbg !1460
  %267 = fmul float %265, %266, !dbg !1461
  store float %267, ptr %222, align 4, !dbg !1462
  %268 = fmul float %267, 0x3FD3333320000000, !dbg !1463
  %269 = fadd float %268, 0x3FF4CCCCC0000000, !dbg !1464
  %270 = fmul float %221, %269, !dbg !1465
  %271 = fmul float %29, %270, !dbg !1466
  %272 = fadd float %261, %271, !dbg !1467
    #dbg_value(float %272, !1075, !DIExpression(), !1468)
  %273 = fcmp olt float %272, 0xC00921FB40000000, !dbg !1470
  %274 = fadd float %272, 0x401921FB40000000, !dbg !1471
  %275 = select i1 %273, float %274, float %272, !dbg !1471
    #dbg_value(float %275, !1075, !DIExpression(), !1468)
  %276 = fcmp ogt float %275, 0x400921FB40000000, !dbg !1472
  %277 = fadd float %275, 0xC01921FB40000000, !dbg !1473
  %278 = select i1 %276, float %277, float %275, !dbg !1473
    #dbg_value(float %278, !1075, !DIExpression(), !1468)
  store float %278, ptr %260, align 4, !dbg !1474
  br label %323, !dbg !1475

279:                                              ; preds = %205
  %280 = fsub float %220, %231, !dbg !1476
    #dbg_value(float %280, !1075, !DIExpression(), !1477)
  %281 = fcmp olt float %280, 0xC00921FB40000000, !dbg !1479
  %282 = fadd float %280, 0x401921FB40000000, !dbg !1480
  %283 = select i1 %281, float %282, float %280, !dbg !1480
    #dbg_value(float %283, !1075, !DIExpression(), !1477)
  %284 = fcmp ogt float %283, 0x400921FB40000000, !dbg !1481
  %285 = fadd float %283, 0xC01921FB40000000, !dbg !1482
  %286 = select i1 %284, float %285, float %283, !dbg !1482
    #dbg_value(float %286, !1075, !DIExpression(), !1477)
  store float %286, ptr %219, align 4, !dbg !1483
  %287 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1484
  %288 = load float, ptr %287, align 4, !dbg !1484
    #dbg_value(ptr %0, !1060, !DIExpression(), !1485)
  %289 = load float, ptr %222, align 4, !dbg !1487
  %290 = fcmp oeq float %289, 0.000000e+00, !dbg !1488
  %291 = select i1 %290, float 5.000000e-01, float %289, !dbg !1489
  %292 = fmul float %291, 0x400FFFCB80000000, !dbg !1490
  %293 = fsub float 1.000000e+00, %291, !dbg !1491
  %294 = fmul float %292, %293, !dbg !1492
  store float %294, ptr %222, align 4, !dbg !1493
  %295 = fmul float %294, 0x3FD3333320000000, !dbg !1494
  %296 = fadd float %295, 0x3FE6666660000000, !dbg !1495
  %297 = fmul float %221, %296, !dbg !1496
  %298 = fsub float %288, %297, !dbg !1497
    #dbg_value(float %298, !1075, !DIExpression(), !1498)
  %299 = fcmp olt float %298, 0xC00921FB40000000, !dbg !1500
  %300 = fadd float %298, 0x401921FB40000000, !dbg !1501
  %301 = select i1 %299, float %300, float %298, !dbg !1501
    #dbg_value(float %301, !1075, !DIExpression(), !1498)
  %302 = fcmp ogt float %301, 0x400921FB40000000, !dbg !1502
  %303 = fadd float %301, 0xC01921FB40000000, !dbg !1503
  %304 = select i1 %302, float %303, float %301, !dbg !1503
    #dbg_value(float %304, !1075, !DIExpression(), !1498)
  store float %304, ptr %287, align 4, !dbg !1504
  %305 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1505
  %306 = load float, ptr %305, align 4, !dbg !1505
    #dbg_value(ptr %0, !1060, !DIExpression(), !1506)
  %307 = load float, ptr %222, align 4, !dbg !1508
  %308 = fcmp oeq float %307, 0.000000e+00, !dbg !1509
  %309 = select i1 %308, float 5.000000e-01, float %307, !dbg !1510
  %310 = fmul float %309, 0x400FFFCB80000000, !dbg !1511
  %311 = fsub float 1.000000e+00, %309, !dbg !1512
  %312 = fmul float %310, %311, !dbg !1513
  store float %312, ptr %222, align 4, !dbg !1514
  %313 = fmul float %312, 0x3FD3333320000000, !dbg !1515
  %314 = fadd float %313, 0x3FF4CCCCC0000000, !dbg !1516
  %315 = fmul float %221, %314, !dbg !1517
  %316 = fsub float %306, %315, !dbg !1518
    #dbg_value(float %316, !1075, !DIExpression(), !1519)
  %317 = fcmp olt float %316, 0xC00921FB40000000, !dbg !1521
  %318 = fadd float %316, 0x401921FB40000000, !dbg !1522
  %319 = select i1 %317, float %318, float %316, !dbg !1522
    #dbg_value(float %319, !1075, !DIExpression(), !1519)
  %320 = fcmp ogt float %319, 0x400921FB40000000, !dbg !1523
  %321 = fadd float %319, 0xC01921FB40000000, !dbg !1524
  %322 = select i1 %320, float %321, float %319, !dbg !1524
    #dbg_value(float %322, !1075, !DIExpression(), !1519)
  store float %322, ptr %305, align 4, !dbg !1525
  br label %323

323:                                              ; preds = %279, %232
    #dbg_value(float 5.000000e-01, !1118, !DIExpression(), !1140)
    #dbg_value(float 0.000000e+00, !1127, !DIExpression(), !1140)
  %324 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1526
  %325 = load float, ptr %324, align 4, !dbg !1527
  %326 = call float @Mathf_Sin(float noundef %325) #7, !dbg !1528
  %327 = fmul float %326, 5.000000e-01, !dbg !1529
  %328 = fadd float %327, 0.000000e+00, !dbg !1530
    #dbg_value(float %328, !1127, !DIExpression(), !1140)
  %329 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1531
  %330 = load float, ptr %329, align 4, !dbg !1531
  %331 = call float @Mathf_Sin(float noundef %330) #7, !dbg !1532
  %332 = fmul float %331, 5.000000e-01, !dbg !1533
  %333 = fadd float %328, %332, !dbg !1534
    #dbg_value(float %333, !1127, !DIExpression(), !1140)
  %334 = fmul float %55, %214, !dbg !1535
  %335 = fmul float %334, 5.000000e-01, !dbg !1536
    #dbg_value(float %335, !1128, !DIExpression(), !1140)
  %336 = fmul float %335, %333, !dbg !1537
    #dbg_value(float %336, !1130, !DIExpression(), !1140)
  %337 = fcmp olt float %336, 0xBFE0C15220000000, !dbg !1538
  %338 = select i1 %337, float 0xBFE0C15220000000, float %336, !dbg !1540
    #dbg_value(float %338, !1130, !DIExpression(), !1140)
  %339 = fcmp ogt float %338, 0x3FE0C15220000000, !dbg !1541
  %340 = select i1 %339, float 0x3FE0C15220000000, float %338, !dbg !1543
    #dbg_value(float %340, !1130, !DIExpression(), !1140)
  call void @Vec3_RotateAxis(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %15, float noundef %340) #7, !dbg !1544
    #dbg_value(float 0.000000e+00, !1127, !DIExpression(), !1140)
  %341 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1545
  %342 = load float, ptr %341, align 4, !dbg !1545
  %343 = call float @Mathf_Sin(float noundef %342) #7, !dbg !1546
  %344 = fadd float %343, 0.000000e+00, !dbg !1547
    #dbg_value(float %344, !1127, !DIExpression(), !1140)
  %345 = fmul float %335, %344, !dbg !1548
    #dbg_value(float %345, !1130, !DIExpression(), !1140)
  %346 = fcmp olt float %345, 0xBFB6571820000000, !dbg !1549
  %347 = select i1 %346, float 0xBFB6571820000000, float %345, !dbg !1551
    #dbg_value(float %347, !1130, !DIExpression(), !1140)
  %348 = fcmp ogt float %347, 0x3FB6571820000000, !dbg !1552
  %349 = select i1 %348, float 0x3FB6571820000000, float %347, !dbg !1554
    #dbg_value(float %349, !1130, !DIExpression(), !1140)
  call void @Vec3_RotateY(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef %349) #7, !dbg !1555
  call void @Vec4_Add(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %9) #7, !dbg !1556
  %350 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1557
  store float 0.000000e+00, ptr %350, align 4, !dbg !1558, !DIAssignID !1559
    #dbg_assign(float 0.000000e+00, !1095, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1559, ptr %350, !DIExpression(), !1140)
  %351 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1560
  %352 = load float, ptr %351, align 4, !dbg !1561
  %353 = fadd float %52, %352, !dbg !1562
  store float %353, ptr %351, align 4, !dbg !1563, !DIAssignID !1564
    #dbg_assign(float %353, !1095, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1564, ptr %351, !DIExpression(), !1140)
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !1565
  %354 = call float @Vec3_Length(ptr noundef nonnull %6) #7, !dbg !1566
  %355 = fmul float %354, 0x3FC9999980000000, !dbg !1567
    #dbg_value(float %355, !1129, !DIExpression(), !1140)
  %356 = fcmp olt float %355, 0x3FB9999980000000, !dbg !1568
  %357 = select i1 %356, float 0x3FB9999980000000, float %355, !dbg !1570
    #dbg_value(float %357, !1129, !DIExpression(), !1140)
  %358 = fcmp ogt float %357, 5.000000e-01, !dbg !1571
  %359 = select i1 %358, float 5.000000e-01, float %357, !dbg !1573
    #dbg_value(float %359, !1129, !DIExpression(), !1140)
  call void @Quat_ConjugateBy(ptr noundef nonnull %15, ptr noundef nonnull %13, ptr noundef nonnull %11) #7, !dbg !1574
  %360 = call float @Vec3_Length(ptr noundef nonnull %6) #7, !dbg !1575
    #dbg_value(float %360, !1126, !DIExpression(), !1140)
  %361 = fcmp ogt float %360, 0x3F1A36E2E0000000, !dbg !1576
  br i1 %361, label %362, label %364, !dbg !1578

362:                                              ; preds = %323
  %363 = fdiv float 1.000000e+00, %360, !dbg !1579
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef %363) #7, !dbg !1581
  br label %365, !dbg !1582

364:                                              ; preds = %323
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %13) #7, !dbg !1583
  br label %365

365:                                              ; preds = %364, %362
  call void @Quat_FromVectors(ptr noundef nonnull %16, ptr noundef nonnull %15, ptr noundef nonnull %7, float noundef %359) #7, !dbg !1585
  call void @Quat_ConjugateBy(ptr noundef nonnull %7, ptr noundef nonnull %15, ptr noundef nonnull %16) #7, !dbg !1586
  call void @Quat_FromMtx(ptr noundef nonnull %17, ptr noundef %2) #7, !dbg !1587
  call void @Quat_Inverse(ptr noundef nonnull %18, ptr noundef nonnull %17) #7, !dbg !1588
  %366 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1589
  call void @Quat_Mul(ptr noundef nonnull %19, ptr noundef nonnull %18, ptr noundef nonnull %366) #7, !dbg !1590
  call void @Quat_ConjugateBy(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef nonnull %19) #7, !dbg !1591
  call void @Vec4_Copy(ptr noundef nonnull %366, ptr noundef nonnull %17) #7, !dbg !1592
  %367 = load float, ptr %48, align 4, !dbg !1593
  %368 = load float, ptr %42, align 4, !dbg !1594
  %369 = call float @Port_atan2f(float noundef %367, float noundef %368) #7, !dbg !1595
    #dbg_value(float %369, !1109, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1140)
  %370 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1596
  %371 = load float, ptr %370, align 4, !dbg !1596
  %372 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1597
  %373 = load float, ptr %372, align 4, !dbg !1597
  %374 = call float @Port_atan2f(float noundef %371, float noundef %373) #7, !dbg !1598
    #dbg_value(float %374, !1109, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1140)
  %375 = fsub float %374, %369, !dbg !1599
    #dbg_value(float %375, !1075, !DIExpression(), !1600)
  %376 = fcmp olt float %375, 0xC00921FB40000000, !dbg !1602
  %377 = fadd float %375, 0x401921FB40000000, !dbg !1603
  %378 = select i1 %376, float %377, float %375, !dbg !1603
    #dbg_value(float %378, !1075, !DIExpression(), !1600)
  %379 = fcmp ogt float %378, 0x400921FB40000000, !dbg !1604
  %380 = fadd float %378, 0xC01921FB40000000, !dbg !1605
  %381 = select i1 %379, float %380, float %378, !dbg !1605
    #dbg_value(float %381, !1075, !DIExpression(), !1600)
    #dbg_value(float %381, !1129, !DIExpression(), !1140)
  %382 = fcmp olt float %381, %61, !dbg !1606
  br i1 %382, label %383, label %385, !dbg !1608

383:                                              ; preds = %365
  %384 = fsub float %61, %381, !dbg !1609
  call void @Vec3_RotateX(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %384) #7, !dbg !1611
  br label %385, !dbg !1612

385:                                              ; preds = %383, %365
  %386 = fcmp olt float %67, %381, !dbg !1613
  br i1 %386, label %387, label %389, !dbg !1615

387:                                              ; preds = %385
  %388 = fsub float %67, %381, !dbg !1616
  call void @Vec3_RotateX(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %388) #7, !dbg !1618
  br label %389, !dbg !1619

389:                                              ; preds = %387, %385
  %390 = call float @Mathf_Sin(float noundef 0xBFB9999980000000) #7, !dbg !1620
    #dbg_value(float %390, !1131, !DIExpression(), !1140)
  %391 = call float @Mathf_Sin(float noundef 0x3FB9999980000000) #7, !dbg !1621
    #dbg_value(float %391, !1132, !DIExpression(), !1140)
  %392 = load float, ptr %7, align 4, !dbg !1622
  %393 = fcmp olt float %392, %390, !dbg !1624
  %394 = select i1 %393, float %390, float %392, !dbg !1625
  %395 = fcmp olt float %391, %394, !dbg !1626
  %396 = or i1 %393, %395, !dbg !1628
  br i1 %396, label %397, label %399, !dbg !1628

397:                                              ; preds = %389
  %398 = select i1 %395, float %391, float %394, !dbg !1629
  store float %398, ptr %7, align 4, !dbg !1628
  br label %399, !dbg !1628

399:                                              ; preds = %389, %397
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #7, !dbg !1628
  call void @Vec3_Normalize(ptr noundef nonnull %10, ptr noundef nonnull %7) #7, !dbg !1630
  call void @Quat_FromVectors(ptr noundef nonnull %12, ptr noundef nonnull %13, ptr noundef nonnull %10, float noundef 1.000000e+00) #7, !dbg !1631
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 160, !dbg !1632
  %401 = addrspacecast ptr addrspace(271) %400 to ptr, !dbg !1633
  call void @Vec4_Copy(ptr noundef %401, ptr noundef nonnull %12) #7, !dbg !1634
  call void @Vec4_Copy(ptr noundef nonnull %1, ptr noundef nonnull %12) #7, !dbg !1635
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 4, !dbg !1636
  %403 = load i32, ptr addrspace(271) %402, align 4, !dbg !1637
  %404 = and i32 %403, -2, !dbg !1638
  store i32 %404, ptr addrspace(271) %402, align 4, !dbg !1639
  call void @Quat_ToMtx(ptr noundef nonnull %20, ptr noundef nonnull %12) #7, !dbg !1640
  call void @Mtx_Mul(ptr noundef %3, ptr noundef %2, ptr noundef nonnull %20) #7, !dbg !1641
  br label %405, !dbg !1642

405:                                              ; preds = %4, %399
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #9, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #9, !dbg !1642
  ret void, !dbg !1643
}

; Function Attrs: noimplicitfloat
declare !dbg !1644 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1645 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1646 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1650 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1653 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1656 dso_local void @BtlObj_GetNodeVelocity(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1659 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1662 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1663 dso_local i32 @BtlStage_GetLightDir(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1666 dso_local void @Vec3_RotateAxis(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1669 dso_local void @Vec3_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1670 dso_local void @Quat_ConjugateBy(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1674 dso_local void @Quat_FromVectors(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1677 dso_local void @Quat_FromMtx(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1680 dso_local void @Quat_Inverse(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1683 dso_local void @Quat_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1684 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1687 dso_local void @Vec3_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1688 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1689 dso_local void @Quat_ToMtx(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1692 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @BObjChainA_WrapAngle(float noundef %0) local_unnamed_addr #4 !dbg !1695 {
    #dbg_value(float %0, !1697, !DIExpression(), !1698)
  %2 = fcmp olt float %0, 0xC00921FB40000000, !dbg !1699
  %3 = fadd float %0, 0x401921FB40000000, !dbg !1701
  %4 = select i1 %2, float %3, float %0, !dbg !1701
    #dbg_value(float %4, !1697, !DIExpression(), !1698)
  %5 = fcmp ogt float %4, 0x400921FB40000000, !dbg !1702
  %6 = fadd float %4, 0xC01921FB40000000, !dbg !1704
  %7 = select i1 %5, float %6, float %4, !dbg !1704
    #dbg_value(float %7, !1697, !DIExpression(), !1698)
  ret float %7, !dbg !1705
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BObjChainA_Step(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !1706 {
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !1760
    #dbg_assign(i1 poison, !1712, !DIExpression(), !1760, ptr %5, !DIExpression(), !1761)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1762
    #dbg_assign(i1 poison, !1713, !DIExpression(), !1762, ptr %6, !DIExpression(), !1761)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1763
    #dbg_assign(i1 poison, !1714, !DIExpression(), !1763, ptr %7, !DIExpression(), !1761)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1764
    #dbg_assign(i1 poison, !1715, !DIExpression(), !1764, ptr %8, !DIExpression(), !1761)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1765
    #dbg_assign(i1 poison, !1716, !DIExpression(), !1765, ptr %9, !DIExpression(), !1761)
  %10 = alloca %struct.Quat, align 4, !DIAssignID !1766
    #dbg_assign(i1 poison, !1717, !DIExpression(), !1766, ptr %10, !DIExpression(), !1761)
  %11 = alloca %struct.Quat, align 4, !DIAssignID !1767
    #dbg_assign(i1 poison, !1718, !DIExpression(), !1767, ptr %11, !DIExpression(), !1761)
  %12 = alloca %struct.Quat, align 4, !DIAssignID !1768
    #dbg_assign(i1 poison, !1719, !DIExpression(), !1768, ptr %12, !DIExpression(), !1761)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !1769
    #dbg_assign(i1 poison, !1720, !DIExpression(), !1769, ptr %13, !DIExpression(), !1761)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !1770
    #dbg_assign(i1 poison, !1721, !DIExpression(), !1770, ptr %14, !DIExpression(), !1761)
  %15 = alloca %struct.Vec4, align 4, !DIAssignID !1771
    #dbg_assign(i1 poison, !1722, !DIExpression(), !1771, ptr %15, !DIExpression(), !1761)
  %16 = alloca %struct.Quat, align 4, !DIAssignID !1772
    #dbg_assign(i1 poison, !1723, !DIExpression(), !1772, ptr %16, !DIExpression(), !1761)
  %17 = alloca %struct.Quat, align 4, !DIAssignID !1773
    #dbg_assign(i1 poison, !1724, !DIExpression(), !1773, ptr %17, !DIExpression(), !1761)
  %18 = alloca %struct.Mtx44, align 4, !DIAssignID !1774
    #dbg_assign(i1 poison, !1725, !DIExpression(), !1774, ptr %18, !DIExpression(), !1761)
    #dbg_value(ptr %0, !1708, !DIExpression(), !1761)
    #dbg_value(ptr %1, !1709, !DIExpression(), !1761)
    #dbg_value(ptr %2, !1710, !DIExpression(), !1761)
    #dbg_value(ptr %3, !1711, !DIExpression(), !1761)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #9, !dbg !1775
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #9, !dbg !1776
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #9, !dbg !1777
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #9, !dbg !1778
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #9, !dbg !1779
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #9, !dbg !1780
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #9, !dbg !1781
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #9, !dbg !1782
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #9, !dbg !1783
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #9, !dbg !1784
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #9, !dbg !1785
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #9, !dbg !1786
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #9, !dbg !1787
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #9, !dbg !1788
    #dbg_value(float 1.000000e+00, !1739, !DIExpression(), !1761)
    #dbg_value(float 1.000000e+00, !1740, !DIExpression(), !1761)
    #dbg_value(float 3.000000e+01, !1741, !DIExpression(), !1761)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1789
  %20 = load i8, ptr %19, align 4, !dbg !1790
    #dbg_value(i8 %20, !1758, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1761)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 33, !dbg !1791
  %22 = load i8, ptr %21, align 1, !dbg !1792
  %23 = sext i8 %22 to i32, !dbg !1793
    #dbg_value(i32 %23, !1759, !DIExpression(), !1761)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !1794
  %25 = load i32, ptr %24, align 4, !dbg !1796
  %26 = and i32 %25, 16777216, !dbg !1797
  %27 = icmp eq i32 %26, 0, !dbg !1798
  %28 = select i1 %27, float 1.000000e+00, float 2.000000e+00, !dbg !1799
  %29 = select i1 %27, float 1.000000e+00, float 5.000000e-01, !dbg !1799
    #dbg_value(float %29, !1739, !DIExpression(), !1761)
    #dbg_value(float %28, !1740, !DIExpression(), !1761)
    #dbg_value(float poison, !1741, !DIExpression(), !1761)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 2368, !dbg !1800
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !1801
    #dbg_value(ptr addrspace(271) %31, !1726, !DIExpression(), !1761)
    #dbg_value(float 0x3F50624DC0000000, !1755, !DIExpression(), !1761)
    #dbg_value(float 0x3FC9999980000000, !1756, !DIExpression(), !1761)
    #dbg_value(float 5.000000e-01, !1757, !DIExpression(), !1761)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 16, !dbg !1802
  %33 = sext i8 %20 to i32, !dbg !1803
  %34 = getelementptr inbounds float, ptr addrspace(271) %32, i32 %33, !dbg !1803
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1804
  store float %35, ptr %13, align 4, !dbg !1805, !DIAssignID !1806
    #dbg_assign(float %35, !1720, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1806, ptr %13, !DIExpression(), !1761)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 80, !dbg !1807
  %37 = getelementptr inbounds float, ptr addrspace(271) %36, i32 %33, !dbg !1808
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !1808
  %39 = fneg float %38, !dbg !1809
  %40 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !1810
  store float %39, ptr %40, align 4, !dbg !1811, !DIAssignID !1812
    #dbg_assign(float %39, !1720, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1812, ptr %40, !DIExpression(), !1761)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 144, !dbg !1813
  %42 = getelementptr inbounds float, ptr addrspace(271) %41, i32 %33, !dbg !1814
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !1814
  %44 = fneg float %43, !dbg !1815
  %45 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !1816
  store float %44, ptr %45, align 4, !dbg !1817, !DIAssignID !1818
    #dbg_assign(float %44, !1720, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1818, ptr %45, !DIExpression(), !1761)
  %46 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !1819
  store float 0.000000e+00, ptr %46, align 4, !dbg !1820, !DIAssignID !1821
    #dbg_assign(float 0.000000e+00, !1720, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1821, ptr %46, !DIExpression(), !1761)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 592, !dbg !1822
  %48 = getelementptr inbounds i8, ptr addrspace(271) %47, i32 %33, !dbg !1823
  %49 = load i8, ptr addrspace(271) %48, align 1, !dbg !1823
  %50 = uitofp i8 %49 to float, !dbg !1823
  %51 = fmul float %50, 0x400921FB40000000, !dbg !1824
  %52 = fdiv float %51, 1.800000e+02, !dbg !1825
    #dbg_value(float %52, !1734, !DIExpression(), !1761)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 224, !dbg !1826
  %54 = getelementptr inbounds i16, ptr addrspace(271) %53, i32 %33, !dbg !1827
  %55 = load i16, ptr addrspace(271) %54, align 2, !dbg !1827
  %56 = sitofp i16 %55 to float, !dbg !1827
  %57 = fmul float %56, 0x400921FB40000000, !dbg !1828
  %58 = fdiv float %57, 1.800000e+02, !dbg !1829
    #dbg_value(float %58, !1735, !DIExpression(), !1761)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 256, !dbg !1830
  %60 = getelementptr inbounds i8, ptr addrspace(271) %59, i32 %33, !dbg !1831
  %61 = load i8, ptr addrspace(271) %60, align 1, !dbg !1831
  %62 = uitofp i8 %61 to float, !dbg !1831
  %63 = fmul float %62, 0x400921FB40000000, !dbg !1832
  %64 = fdiv float %63, 1.800000e+02, !dbg !1833
    #dbg_value(float %64, !1742, !DIExpression(), !1761)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 208, !dbg !1834
  %66 = getelementptr inbounds i8, ptr addrspace(271) %65, i32 %33, !dbg !1835
  %67 = load i8, ptr addrspace(271) %66, align 1, !dbg !1836
    #dbg_value(i8 %67, !1730, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1761)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 400, !dbg !1837
  %69 = getelementptr inbounds i8, ptr addrspace(271) %68, i32 %33, !dbg !1838
  %70 = load i8, ptr addrspace(271) %69, align 1, !dbg !1838
  %71 = sitofp i8 %70 to float, !dbg !1838
  %72 = fmul float %71, 0x400921FB40000000, !dbg !1839
  %73 = fdiv float %72, 1.800000e+02, !dbg !1840
    #dbg_value(float %73, !1743, !DIExpression(), !1761)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 416, !dbg !1841
  %75 = getelementptr inbounds i16, ptr addrspace(271) %74, i32 %33, !dbg !1842
  %76 = load i16, ptr addrspace(271) %75, align 2, !dbg !1842
  %77 = sitofp i16 %76 to float, !dbg !1842
  %78 = fmul float %77, 0x400921FB40000000, !dbg !1843
  %79 = fdiv float %78, 1.800000e+02, !dbg !1844
    #dbg_value(float %79, !1744, !DIExpression(), !1761)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 448, !dbg !1845
  %81 = getelementptr inbounds i8, ptr addrspace(271) %80, i32 %33, !dbg !1846
  %82 = load i8, ptr addrspace(271) %81, align 1, !dbg !1846
  %83 = uitofp i8 %82 to float, !dbg !1846
  %84 = fmul float %83, 0x400921FB40000000, !dbg !1847
  %85 = fdiv float %84, 1.800000e+02, !dbg !1848
    #dbg_value(float %85, !1745, !DIExpression(), !1761)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 736, !dbg !1849
  %87 = getelementptr inbounds i8, ptr addrspace(271) %86, i32 %33, !dbg !1850
  %88 = load i8, ptr addrspace(271) %87, align 1, !dbg !1850
  %89 = uitofp i8 %88 to float, !dbg !1850
  %90 = fmul float %89, 0x3F847AE140000000, !dbg !1851
    #dbg_value(float %90, !1738, !DIExpression(), !1761)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 528, !dbg !1852
  %92 = getelementptr inbounds float, ptr addrspace(271) %91, i32 %33, !dbg !1853
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !1854
    #dbg_value(float %93, !1731, !DIExpression(), !1761)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 608, !dbg !1855
  %95 = getelementptr inbounds float, ptr addrspace(271) %94, i32 %33, !dbg !1856
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !1857
    #dbg_value(float %96, !1732, !DIExpression(), !1761)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 672, !dbg !1858
  %98 = getelementptr inbounds float, ptr addrspace(271) %97, i32 %33, !dbg !1859
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !1860
    #dbg_value(float %99, !1733, !DIExpression(), !1761)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 272, !dbg !1861
  %101 = getelementptr inbounds float, ptr addrspace(271) %100, i32 %33, !dbg !1862
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !1863
    #dbg_value(float %102, !1736, !DIExpression(), !1761)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 336, !dbg !1864
  %104 = getelementptr inbounds float, ptr addrspace(271) %103, i32 %33, !dbg !1865
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !1866
    #dbg_value(float %105, !1737, !DIExpression(), !1761)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 464, !dbg !1867
  %107 = getelementptr inbounds float, ptr addrspace(271) %106, i32 %33, !dbg !1868
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !1869
    #dbg_value(float %108, !1746, !DIExpression(), !1761)
  %109 = call float @Vec3_Length(ptr noundef nonnull %13) #7, !dbg !1870
    #dbg_value(float %109, !1749, !DIExpression(), !1761)
  %110 = fcmp ogt float %109, 0x3F50624DC0000000, !dbg !1871
  br i1 %110, label %111, label %113, !dbg !1873

111:                                              ; preds = %4
  %112 = fdiv float 1.000000e+00, %109, !dbg !1874
  call void @Vec4_Scale(ptr noundef nonnull %13, ptr noundef nonnull %13, float noundef %112) #7, !dbg !1876
  br label %113, !dbg !1877

113:                                              ; preds = %111, %4
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef nonnull %1) #7, !dbg !1878
  %114 = call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef %23) #7, !dbg !1879
  %115 = addrspacecast ptr %114 to ptr addrspace(271), !dbg !1880
    #dbg_value(ptr addrspace(271) %115, !1727, !DIExpression(), !1761)
  %116 = icmp eq ptr addrspace(271) %115, null, !dbg !1881
  br i1 %116, label %467, label %117, !dbg !1883

117:                                              ; preds = %113
  call void @Mtx_InverseRT(ptr noundef nonnull %5, ptr noundef %2) #7, !dbg !1884
  call void @Vec4_SetZero(ptr noundef nonnull %6) #7, !dbg !1885
  call void @Vec4_SetZero(ptr noundef nonnull %7) #7, !dbg !1886
  call void @Vec4_SetZero(ptr noundef nonnull %8) #7, !dbg !1887
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1888
  %119 = load ptr addrspace(271), ptr %118, align 4, !dbg !1888
  %120 = icmp eq ptr addrspace(271) %119, null, !dbg !1890
  br i1 %120, label %123, label %121, !dbg !1891

121:                                              ; preds = %117
  %122 = fmul float %28, 0x3FC9999980000000, !dbg !1892
  br label %127, !dbg !1891

123:                                              ; preds = %117
  call void @BtlObj_GetNodeVelocity(ptr noundef nonnull %0, i32 noundef %23, ptr noundef nonnull %9) #7, !dbg !1893
  %124 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !1895
  store float 0.000000e+00, ptr %124, align 4, !dbg !1896, !DIAssignID !1897
    #dbg_assign(float 0.000000e+00, !1716, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1897, ptr %124, !DIExpression(), !1761)
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 2464, !dbg !1898
  call void @Mtx_MulVec4(ptr noundef nonnull %9, ptr noundef nonnull %125, ptr noundef nonnull %9) #7, !dbg !1899
  %126 = fmul float %28, 0x3FC9999980000000, !dbg !1900
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef %126) #7, !dbg !1901
  call void @Vec4_Add(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef nonnull %9) #7, !dbg !1902
  br label %127, !dbg !1903

127:                                              ; preds = %121, %123
  %128 = phi float [ %122, %121 ], [ %126, %123 ], !dbg !1892
  %129 = getelementptr inbounds nuw i8, ptr %0, i64 5680, !dbg !1904
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %129, float noundef %128) #7, !dbg !1905
  call void @Vec4_Add(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef nonnull %9) #7, !dbg !1906
  %130 = call float @Vec3_Length(ptr noundef nonnull %7) #7, !dbg !1907
    #dbg_value(float %130, !1749, !DIExpression(), !1761)
  %131 = select i1 %27, float 0x404725ECE0000000, float 0x403725ECE0000000, !dbg !1799
  %132 = fcmp olt float %131, %130, !dbg !1908
  br i1 %132, label %133, label %134, !dbg !1910

133:                                              ; preds = %127
  call void @Vec4_SetZero(ptr noundef nonnull %7) #7, !dbg !1911
  br label %134, !dbg !1913

134:                                              ; preds = %133, %127
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %7) #7, !dbg !1914
  %135 = call i32 @BtlStage_GetLightDir(ptr noundef nonnull %14) #7, !dbg !1915
  %136 = call float @Vec3_Length(ptr noundef nonnull %14) #7, !dbg !1916
    #dbg_value(float %136, !1749, !DIExpression(), !1761)
  %137 = fcmp ogt float %136, 0x3F50624DC0000000, !dbg !1917
  br i1 %137, label %138, label %158, !dbg !1919

138:                                              ; preds = %134
  %139 = load float, ptr %14, align 4, !dbg !1920
  %140 = fdiv float %139, %136, !dbg !1922
  %141 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !1923
  %142 = load float, ptr %141, align 4, !dbg !1923
  %143 = fmul float %140, %142, !dbg !1924
  %144 = fmul float %143, 0x3FC9999980000000, !dbg !1925
  store float %144, ptr %8, align 4, !dbg !1926, !DIAssignID !1927
    #dbg_assign(float %144, !1715, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1927, ptr %8, !DIExpression(), !1761)
  %145 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !1928
  %146 = load float, ptr %145, align 4, !dbg !1928
  %147 = fdiv float %146, %136, !dbg !1929
  %148 = fmul float %142, %147, !dbg !1930
  %149 = fmul float %148, 0x3FC9999980000000, !dbg !1931
  %150 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1932
  store float %149, ptr %150, align 4, !dbg !1933, !DIAssignID !1934
    #dbg_assign(float %149, !1715, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1934, ptr %150, !DIExpression(), !1761)
  %151 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !1935
  %152 = load float, ptr %151, align 4, !dbg !1935
  %153 = fdiv float %152, %136, !dbg !1936
  %154 = fmul float %142, %153, !dbg !1937
  %155 = fmul float %154, 0x3FC9999980000000, !dbg !1938
  %156 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1939
  store float %155, ptr %156, align 4, !dbg !1940, !DIAssignID !1941
    #dbg_assign(float %155, !1715, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1941, ptr %156, !DIExpression(), !1761)
  %157 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !1942
  store float 0.000000e+00, ptr %157, align 4, !dbg !1943, !DIAssignID !1944
    #dbg_assign(float 0.000000e+00, !1715, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1944, ptr %157, !DIExpression(), !1761)
  br label %158, !dbg !1945

158:                                              ; preds = %138, %134
  %159 = load ptr addrspace(271), ptr %118, align 4, !dbg !1946
    #dbg_value(ptr addrspace(271) %159, !1729, !DIExpression(), !1761)
  %160 = icmp eq ptr addrspace(271) %159, null, !dbg !1947
  br i1 %160, label %161, label %195, !dbg !1949

161:                                              ; preds = %158
  %162 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1950
  %163 = load float, ptr %162, align 4, !dbg !1952
  %164 = fadd float %73, 0x3FB9999980000000, !dbg !1953
  %165 = fmul float %29, %164, !dbg !1954
  %166 = fadd float %165, %163, !dbg !1955
    #dbg_value(float %166, !1697, !DIExpression(), !1956)
  %167 = fcmp olt float %166, 0xC00921FB40000000, !dbg !1958
  %168 = fadd float %166, 0x401921FB40000000, !dbg !1959
  %169 = select i1 %167, float %168, float %166, !dbg !1959
    #dbg_value(float %169, !1697, !DIExpression(), !1956)
  %170 = fcmp ogt float %169, 0x400921FB40000000, !dbg !1960
  %171 = fadd float %169, 0xC01921FB40000000, !dbg !1961
  %172 = select i1 %170, float %171, float %169, !dbg !1961
    #dbg_value(float %172, !1697, !DIExpression(), !1956)
  store float %172, ptr %162, align 4, !dbg !1962
  %173 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !1963
  %174 = load float, ptr %173, align 4, !dbg !1963
  %175 = fadd float %73, 0x3FCD70A3C0000000, !dbg !1964
  %176 = fmul float %29, %175, !dbg !1965
  %177 = fadd float %176, %174, !dbg !1966
    #dbg_value(float %177, !1697, !DIExpression(), !1967)
  %178 = fcmp olt float %177, 0xC00921FB40000000, !dbg !1969
  %179 = fadd float %177, 0x401921FB40000000, !dbg !1970
  %180 = select i1 %178, float %179, float %177, !dbg !1970
    #dbg_value(float %180, !1697, !DIExpression(), !1967)
  %181 = fcmp ogt float %180, 0x400921FB40000000, !dbg !1971
  %182 = fadd float %180, 0xC01921FB40000000, !dbg !1972
  %183 = select i1 %181, float %182, float %180, !dbg !1972
    #dbg_value(float %183, !1697, !DIExpression(), !1967)
  store float %183, ptr %173, align 4, !dbg !1973
  %184 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1974
  %185 = load float, ptr %184, align 4, !dbg !1974
  %186 = fadd float %73, 0x3FD147AE00000000, !dbg !1975
  %187 = fmul float %29, %186, !dbg !1976
  %188 = fadd float %187, %185, !dbg !1977
    #dbg_value(float %188, !1697, !DIExpression(), !1978)
  %189 = fcmp olt float %188, 0xC00921FB40000000, !dbg !1980
  %190 = fadd float %188, 0x401921FB40000000, !dbg !1981
  %191 = select i1 %189, float %190, float %188, !dbg !1981
    #dbg_value(float %191, !1697, !DIExpression(), !1978)
  %192 = fcmp ogt float %191, 0x400921FB40000000, !dbg !1982
  %193 = fadd float %191, 0xC01921FB40000000, !dbg !1983
  %194 = select i1 %192, float %193, float %191, !dbg !1983
    #dbg_value(float %194, !1697, !DIExpression(), !1978)
  store float %194, ptr %184, align 4, !dbg !1984
  br label %226, !dbg !1985

195:                                              ; preds = %158
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 40, !dbg !1986
  %197 = load float, ptr addrspace(271) %196, align 4, !dbg !1988
  %198 = fadd float %197, 0xBFECCCCCC0000000, !dbg !1989
    #dbg_value(float %198, !1697, !DIExpression(), !1990)
  %199 = fcmp olt float %198, 0xC00921FB40000000, !dbg !1992
  %200 = fadd float %198, 0x401921FB40000000, !dbg !1993
  %201 = select i1 %199, float %200, float %198, !dbg !1993
    #dbg_value(float %201, !1697, !DIExpression(), !1990)
  %202 = fcmp ogt float %201, 0x400921FB40000000, !dbg !1994
  %203 = fadd float %201, 0xC01921FB40000000, !dbg !1995
  %204 = select i1 %202, float %203, float %201, !dbg !1995
    #dbg_value(float %204, !1697, !DIExpression(), !1990)
  %205 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1996
  store float %204, ptr %205, align 4, !dbg !1997
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 44, !dbg !1998
  %207 = load float, ptr addrspace(271) %206, align 4, !dbg !1998
  %208 = fadd float %207, 0xBFECCCCCC0000000, !dbg !1999
    #dbg_value(float %208, !1697, !DIExpression(), !2000)
  %209 = fcmp olt float %208, 0xC00921FB40000000, !dbg !2002
  %210 = fadd float %208, 0x401921FB40000000, !dbg !2003
  %211 = select i1 %209, float %210, float %208, !dbg !2003
    #dbg_value(float %211, !1697, !DIExpression(), !2000)
  %212 = fcmp ogt float %211, 0x400921FB40000000, !dbg !2004
  %213 = fadd float %211, 0xC01921FB40000000, !dbg !2005
  %214 = select i1 %212, float %213, float %211, !dbg !2005
    #dbg_value(float %214, !1697, !DIExpression(), !2000)
  %215 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !2006
  store float %214, ptr %215, align 4, !dbg !2007
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 48, !dbg !2008
  %217 = load float, ptr addrspace(271) %216, align 4, !dbg !2008
  %218 = fadd float %217, 0xBFECCCCCC0000000, !dbg !2009
    #dbg_value(float %218, !1697, !DIExpression(), !2010)
  %219 = fcmp olt float %218, 0xC00921FB40000000, !dbg !2012
  %220 = fadd float %218, 0x401921FB40000000, !dbg !2013
  %221 = select i1 %219, float %220, float %218, !dbg !2013
    #dbg_value(float %221, !1697, !DIExpression(), !2010)
  %222 = fcmp ogt float %221, 0x400921FB40000000, !dbg !2014
  %223 = fadd float %221, 0xC01921FB40000000, !dbg !2015
  %224 = select i1 %222, float %223, float %221, !dbg !2015
    #dbg_value(float %224, !1697, !DIExpression(), !2010)
  %225 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2016
  store float %224, ptr %225, align 4, !dbg !2017
  br label %226

226:                                              ; preds = %195, %161
  %227 = phi float [ %204, %195 ], [ %172, %161 ], !dbg !2018
    #dbg_value(float 0.000000e+00, !1751, !DIExpression(), !1761)
  %228 = fadd float %79, %227, !dbg !2019
  %229 = call float @Mathf_Sin(float noundef %228) #7, !dbg !2020
  %230 = fmul float %229, 2.500000e-01, !dbg !2021
  %231 = fadd float %230, 2.500000e-01, !dbg !2022
    #dbg_value(float %231, !1751, !DIExpression(), !1761)
  %232 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !2023
  %233 = load float, ptr %232, align 4, !dbg !2023
  %234 = fadd float %79, %233, !dbg !2024
  %235 = call float @Mathf_Sin(float noundef %234) #7, !dbg !2025
  %236 = fmul float %235, 1.250000e-01, !dbg !2026
  %237 = fadd float %236, 1.250000e-01, !dbg !2027
  %238 = fadd float %231, %237, !dbg !2028
    #dbg_value(float %238, !1751, !DIExpression(), !1761)
  %239 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2029
  %240 = load float, ptr %239, align 4, !dbg !2029
  %241 = fadd float %79, %240, !dbg !2030
  %242 = call float @Mathf_Sin(float noundef %241) #7, !dbg !2031
  %243 = fmul float %242, 1.250000e-01, !dbg !2032
  %244 = fadd float %243, 1.250000e-01, !dbg !2033
  %245 = fadd float %238, %244, !dbg !2034
    #dbg_value(float %245, !1751, !DIExpression(), !1761)
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %245) #7, !dbg !2035
  %246 = fmul float %28, 5.000000e-01, !dbg !2036
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %7, float noundef %246) #7, !dbg !2037
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %9) #7, !dbg !2038
  %247 = getelementptr inbounds nuw i8, ptr %0, i64 5696, !dbg !2039
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %247) #7, !dbg !2040
  %248 = getelementptr inbounds nuw i8, ptr %0, i64 5712, !dbg !2041
  %249 = load float, ptr %248, align 4, !dbg !2041
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %13, float noundef %249) #7, !dbg !2042
  %250 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !2043
  store float 0.000000e+00, ptr %250, align 4, !dbg !2044, !DIAssignID !2045
    #dbg_assign(float 0.000000e+00, !1716, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2045, ptr %250, !DIExpression(), !1761)
  call void @Mtx_MulVec4(ptr noundef nonnull %9, ptr noundef nonnull %5, ptr noundef nonnull %9) #7, !dbg !2046
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %9) #7, !dbg !2047
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #7, !dbg !2048
  %251 = call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef 3) #7, !dbg !2049
  %252 = addrspacecast ptr %251 to ptr addrspace(271), !dbg !2050
    #dbg_value(ptr addrspace(271) %252, !1728, !DIExpression(), !1761)
  %253 = icmp eq ptr addrspace(271) %252, null, !dbg !2051
  br i1 %253, label %257, label %254, !dbg !2053

254:                                              ; preds = %226
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 16, !dbg !2054
  %256 = addrspacecast ptr addrspace(271) %255 to ptr, !dbg !2056
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %256) #7, !dbg !2057
  br label %257, !dbg !2058

257:                                              ; preds = %254, %226
  %258 = call float @Vec3_Length(ptr noundef nonnull %129) #7, !dbg !2059
  %259 = fmul float %28, %258, !dbg !2060
    #dbg_value(float %259, !1747, !DIExpression(), !1761)
  %260 = call float @Vec3_Length(ptr noundef nonnull %247) #7, !dbg !2061
  %261 = fmul float %260, 3.000000e+00, !dbg !2062
  %262 = fadd float %259, %261, !dbg !2063
    #dbg_value(float %262, !1747, !DIExpression(), !1761)
  %263 = load float, ptr %248, align 4, !dbg !2064
  %264 = fmul float %263, 3.000000e+00, !dbg !2065
  %265 = fadd float %262, %264, !dbg !2066
    #dbg_value(float %265, !1747, !DIExpression(), !1761)
  %266 = load ptr addrspace(271), ptr %118, align 4, !dbg !2067
    #dbg_value(ptr addrspace(271) %266, !1729, !DIExpression(), !1761)
  %267 = icmp eq ptr addrspace(271) %266, null, !dbg !2068
  br i1 %267, label %268, label %329, !dbg !2070

268:                                              ; preds = %257
  %269 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2071
  %270 = load float, ptr %269, align 4, !dbg !2073
  %271 = fmul float %265, 0x3FB9999980000000, !dbg !2074
    #dbg_value(ptr %0, !1060, !DIExpression(), !2075)
  %272 = getelementptr inbounds nuw i8, ptr %0, i64 5716, !dbg !2077
  %273 = load float, ptr %272, align 4, !dbg !2077
  %274 = fcmp oeq float %273, 0.000000e+00, !dbg !2078
  %275 = select i1 %274, float 5.000000e-01, float %273, !dbg !2079
  %276 = fmul float %275, 0x400FFFCB80000000, !dbg !2080
  %277 = fsub float 1.000000e+00, %275, !dbg !2081
  %278 = fmul float %276, %277, !dbg !2082
  store float %278, ptr %272, align 4, !dbg !2083
  %279 = fmul float %278, 0x3FD3333320000000, !dbg !2084
  %280 = fadd float %279, 0x3FECCCCCC0000000, !dbg !2085
  %281 = fmul float %271, %280, !dbg !2086
  %282 = fmul float %29, %281, !dbg !2087
  %283 = fadd float %270, %282, !dbg !2088
    #dbg_value(float %283, !1697, !DIExpression(), !2089)
  %284 = fcmp olt float %283, 0xC00921FB40000000, !dbg !2091
  %285 = fadd float %283, 0x401921FB40000000, !dbg !2092
  %286 = select i1 %284, float %285, float %283, !dbg !2092
    #dbg_value(float %286, !1697, !DIExpression(), !2089)
  %287 = fcmp ogt float %286, 0x400921FB40000000, !dbg !2093
  %288 = fadd float %286, 0xC01921FB40000000, !dbg !2094
  %289 = select i1 %287, float %288, float %286, !dbg !2094
    #dbg_value(float %289, !1697, !DIExpression(), !2089)
  store float %289, ptr %269, align 4, !dbg !2095
  %290 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2096
  %291 = load float, ptr %290, align 4, !dbg !2096
    #dbg_value(ptr %0, !1060, !DIExpression(), !2097)
  %292 = load float, ptr %272, align 4, !dbg !2099
  %293 = fcmp oeq float %292, 0.000000e+00, !dbg !2100
  %294 = select i1 %293, float 5.000000e-01, float %292, !dbg !2101
  %295 = fmul float %294, 0x400FFFCB80000000, !dbg !2102
  %296 = fsub float 1.000000e+00, %294, !dbg !2103
  %297 = fmul float %295, %296, !dbg !2104
  store float %297, ptr %272, align 4, !dbg !2105
  %298 = fmul float %297, 0x3FD3333320000000, !dbg !2106
  %299 = fadd float %298, 0x3FE6666660000000, !dbg !2107
  %300 = fmul float %271, %299, !dbg !2108
  %301 = fmul float %29, %300, !dbg !2109
  %302 = fadd float %291, %301, !dbg !2110
    #dbg_value(float %302, !1697, !DIExpression(), !2111)
  %303 = fcmp olt float %302, 0xC00921FB40000000, !dbg !2113
  %304 = fadd float %302, 0x401921FB40000000, !dbg !2114
  %305 = select i1 %303, float %304, float %302, !dbg !2114
    #dbg_value(float %305, !1697, !DIExpression(), !2111)
  %306 = fcmp ogt float %305, 0x400921FB40000000, !dbg !2115
  %307 = fadd float %305, 0xC01921FB40000000, !dbg !2116
  %308 = select i1 %306, float %307, float %305, !dbg !2116
    #dbg_value(float %308, !1697, !DIExpression(), !2111)
  store float %308, ptr %290, align 4, !dbg !2117
  %309 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !2118
  %310 = load float, ptr %309, align 4, !dbg !2118
    #dbg_value(ptr %0, !1060, !DIExpression(), !2119)
  %311 = load float, ptr %272, align 4, !dbg !2121
  %312 = fcmp oeq float %311, 0.000000e+00, !dbg !2122
  %313 = select i1 %312, float 5.000000e-01, float %311, !dbg !2123
  %314 = fmul float %313, 0x400FFFCB80000000, !dbg !2124
  %315 = fsub float 1.000000e+00, %313, !dbg !2125
  %316 = fmul float %314, %315, !dbg !2126
  store float %316, ptr %272, align 4, !dbg !2127
  %317 = fmul float %316, 0x3FD3333320000000, !dbg !2128
  %318 = fadd float %317, 0x3FF4CCCCC0000000, !dbg !2129
  %319 = fmul float %271, %318, !dbg !2130
  %320 = fmul float %29, %319, !dbg !2131
  %321 = fadd float %310, %320, !dbg !2132
    #dbg_value(float %321, !1697, !DIExpression(), !2133)
  %322 = fcmp olt float %321, 0xC00921FB40000000, !dbg !2135
  %323 = fadd float %321, 0x401921FB40000000, !dbg !2136
  %324 = select i1 %322, float %323, float %321, !dbg !2136
    #dbg_value(float %324, !1697, !DIExpression(), !2133)
  %325 = fcmp ogt float %324, 0x400921FB40000000, !dbg !2137
  %326 = fadd float %324, 0xC01921FB40000000, !dbg !2138
  %327 = select i1 %325, float %326, float %324, !dbg !2138
    #dbg_value(float %327, !1697, !DIExpression(), !2133)
  store float %327, ptr %309, align 4, !dbg !2139
  %328 = load float, ptr %269, align 4, !dbg !2140
  br label %360, !dbg !2141

329:                                              ; preds = %257
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 52, !dbg !2142
  %331 = load float, ptr addrspace(271) %330, align 4, !dbg !2144
  %332 = fadd float %331, 0xBFF921FB40000000, !dbg !2145
    #dbg_value(float %332, !1697, !DIExpression(), !2146)
  %333 = fcmp olt float %332, 0xC00921FB40000000, !dbg !2148
  %334 = fadd float %332, 0x401921FB40000000, !dbg !2149
  %335 = select i1 %333, float %334, float %332, !dbg !2149
    #dbg_value(float %335, !1697, !DIExpression(), !2146)
  %336 = fcmp ogt float %335, 0x400921FB40000000, !dbg !2150
  %337 = fadd float %335, 0xC01921FB40000000, !dbg !2151
  %338 = select i1 %336, float %337, float %335, !dbg !2151
    #dbg_value(float %338, !1697, !DIExpression(), !2146)
  %339 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2152
  store float %338, ptr %339, align 4, !dbg !2153
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 56, !dbg !2154
  %341 = load float, ptr addrspace(271) %340, align 4, !dbg !2154
  %342 = fadd float %341, 0xBFF921FB40000000, !dbg !2155
    #dbg_value(float %342, !1697, !DIExpression(), !2156)
  %343 = fcmp olt float %342, 0xC00921FB40000000, !dbg !2158
  %344 = fadd float %342, 0x401921FB40000000, !dbg !2159
  %345 = select i1 %343, float %344, float %342, !dbg !2159
    #dbg_value(float %345, !1697, !DIExpression(), !2156)
  %346 = fcmp ogt float %345, 0x400921FB40000000, !dbg !2160
  %347 = fadd float %345, 0xC01921FB40000000, !dbg !2161
  %348 = select i1 %346, float %347, float %345, !dbg !2161
    #dbg_value(float %348, !1697, !DIExpression(), !2156)
  %349 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2162
  store float %348, ptr %349, align 4, !dbg !2163
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 60, !dbg !2164
  %351 = load float, ptr addrspace(271) %350, align 4, !dbg !2164
  %352 = fadd float %351, 0xBFF921FB40000000, !dbg !2165
    #dbg_value(float %352, !1697, !DIExpression(), !2166)
  %353 = fcmp olt float %352, 0xC00921FB40000000, !dbg !2168
  %354 = fadd float %352, 0x401921FB40000000, !dbg !2169
  %355 = select i1 %353, float %354, float %352, !dbg !2169
    #dbg_value(float %355, !1697, !DIExpression(), !2166)
  %356 = fcmp ogt float %355, 0x400921FB40000000, !dbg !2170
  %357 = fadd float %355, 0xC01921FB40000000, !dbg !2171
  %358 = select i1 %356, float %357, float %355, !dbg !2171
    #dbg_value(float %358, !1697, !DIExpression(), !2166)
  %359 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !2172
  store float %358, ptr %359, align 4, !dbg !2173
  br label %360

360:                                              ; preds = %329, %268
  %361 = phi float [ %338, %329 ], [ %328, %268 ], !dbg !2140
    #dbg_value(float 0.000000e+00, !1750, !DIExpression(), !1761)
  %362 = call float @Mathf_Sin(float noundef %361) #7, !dbg !2174
  %363 = fmul float %362, 5.000000e-01, !dbg !2175
  %364 = fadd float %363, 0.000000e+00, !dbg !2176
    #dbg_value(float %364, !1750, !DIExpression(), !1761)
  %365 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2177
  %366 = load float, ptr %365, align 4, !dbg !2177
  %367 = call float @Mathf_Sin(float noundef %366) #7, !dbg !2178
  %368 = fmul float %367, 5.000000e-01, !dbg !2179
  %369 = fadd float %364, %368, !dbg !2180
    #dbg_value(float %369, !1750, !DIExpression(), !1761)
  %370 = fmul float %108, %265, !dbg !2181
  %371 = fmul float %370, 0x3FB9999980000000, !dbg !2182
    #dbg_value(float %371, !1752, !DIExpression(), !1761)
  %372 = fmul float %371, %369, !dbg !2183
    #dbg_value(float %372, !1754, !DIExpression(), !1761)
  %373 = fneg float %85, !dbg !2184
  %374 = fcmp olt float %372, %373, !dbg !2186
  %375 = select i1 %374, float %373, float %372, !dbg !2187
    #dbg_value(float %375, !1754, !DIExpression(), !1761)
  %376 = fcmp olt float %85, %375, !dbg !2188
  %377 = select i1 %376, float %85, float %375, !dbg !2190
    #dbg_value(float %377, !1754, !DIExpression(), !1761)
  call void @Vec3_RotateAxis(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %15, float noundef %377) #7, !dbg !2191
    #dbg_value(float 0.000000e+00, !1750, !DIExpression(), !1761)
  %378 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !2192
  %379 = load float, ptr %378, align 4, !dbg !2192
  %380 = call float @Mathf_Sin(float noundef %379) #7, !dbg !2193
  %381 = fadd float %380, 0.000000e+00, !dbg !2194
    #dbg_value(float %381, !1750, !DIExpression(), !1761)
  %382 = fmul float %371, %381, !dbg !2195
    #dbg_value(float %382, !1754, !DIExpression(), !1761)
  %383 = fcmp olt float %382, %373, !dbg !2196
  %384 = select i1 %383, float %373, float %382, !dbg !2198
    #dbg_value(float %384, !1754, !DIExpression(), !1761)
  %385 = fcmp olt float %85, %384, !dbg !2199
  %386 = select i1 %385, float %85, float %384, !dbg !2201
    #dbg_value(float %386, !1754, !DIExpression(), !1761)
  call void @Vec3_RotateY(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %386) #7, !dbg !2202
  call void @Vec4_Add(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %8) #7, !dbg !2203
  %387 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2204
  call void @Vec4_Lerp(ptr noundef nonnull %387, ptr noundef nonnull %7, ptr noundef nonnull %387, float noundef %105) #7, !dbg !2205
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %387, float noundef %102) #7, !dbg !2206
  call void @Vec4_Add(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %9) #7, !dbg !2207
  %388 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !2208
  store float 0.000000e+00, ptr %388, align 4, !dbg !2209, !DIAssignID !2210
    #dbg_assign(float 0.000000e+00, !1713, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2210, ptr %388, !DIExpression(), !1761)
  %389 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2211
  %390 = load float, ptr %389, align 4, !dbg !2212
  %391 = fadd float %99, %390, !dbg !2213
  store float %391, ptr %389, align 4, !dbg !2214, !DIAssignID !2215
    #dbg_assign(float %391, !1713, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2215, ptr %389, !DIExpression(), !1761)
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !2216
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %13, float noundef %96) #7, !dbg !2217
  call void @Vec4_Add(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %9) #7, !dbg !2218
  %392 = call float @Vec3_Length(ptr noundef nonnull %6) #7, !dbg !2219
    #dbg_value(float %392, !1749, !DIExpression(), !1761)
  %393 = fcmp ogt float %392, 0x3F1A36E2E0000000, !dbg !2220
  br i1 %393, label %394, label %396, !dbg !2222

394:                                              ; preds = %360
  %395 = fdiv float 1.000000e+00, %392, !dbg !2223
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %6, float noundef %395) #7, !dbg !2225
  call void @Quat_FromVectors(ptr noundef nonnull %11, ptr noundef nonnull %13, ptr noundef nonnull %9, float noundef %93) #7, !dbg !2226
  br label %397, !dbg !2227

396:                                              ; preds = %360
  call void @Quat_SetIdentity(ptr noundef nonnull %11) #7, !dbg !2228
  br label %397

397:                                              ; preds = %396, %394
  %398 = fcmp ogt float %90, 0.000000e+00, !dbg !2230
  br i1 %398, label %399, label %410, !dbg !2232

399:                                              ; preds = %397
    #dbg_value(float 5.000000e-01, !1752, !DIExpression(), !1761)
  %400 = call float @Vec3_Length(ptr noundef nonnull %6) #7, !dbg !2233
  %401 = fmul float %400, 0x3FA9999980000000, !dbg !2235
  %402 = fmul float %90, %401, !dbg !2236
    #dbg_value(float %402, !1753, !DIExpression(), !1761)
  %403 = fsub float 1.000000e+00, %90, !dbg !2237
  %404 = fmul float %403, 5.000000e-01, !dbg !2238
  %405 = fadd float %404, %402, !dbg !2239
    #dbg_value(float %405, !1754, !DIExpression(), !1761)
  %406 = fcmp olt float %405, 0x3FA9999980000000, !dbg !2240
  %407 = select i1 %406, float 0x3FA9999980000000, float %405, !dbg !2242
    #dbg_value(float %407, !1754, !DIExpression(), !1761)
  %408 = fcmp ogt float %407, 5.000000e-01, !dbg !2243
  %409 = select i1 %408, float 5.000000e-01, float %407, !dbg !2245
    #dbg_value(float %409, !1754, !DIExpression(), !1761)
  br label %410, !dbg !2246

410:                                              ; preds = %397, %399
  %411 = phi float [ %409, %399 ], [ 5.000000e-01, %397 ]
  call void @Quat_Slerp(ptr noundef nonnull %12, ptr noundef nonnull %10, ptr noundef nonnull %11, float noundef %411) #7, !dbg !2247
  call void @Quat_LimitAngle(ptr noundef nonnull %12, ptr noundef nonnull %12, float noundef %52) #7, !dbg !2248
  %412 = fcmp ogt float %64, 0.000000e+00, !dbg !2249
  br i1 %412, label %413, label %461, !dbg !2251

413:                                              ; preds = %410
  switch i8 %67, label %433 [
    i8 0, label %414
    i8 1, label %419
    i8 2, label %424
  ], !dbg !2252

414:                                              ; preds = %413
  store float 0.000000e+00, ptr %15, align 4, !dbg !2254, !DIAssignID !2256
    #dbg_assign(float 0.000000e+00, !1722, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2256, ptr %15, !DIExpression(), !1761)
  %415 = load float, ptr %45, align 4, !dbg !2257
  %416 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !2258
  store float %415, ptr %416, align 4, !dbg !2259, !DIAssignID !2260
    #dbg_assign(float %415, !1722, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2260, ptr %416, !DIExpression(), !1761)
  %417 = load float, ptr %40, align 4, !dbg !2261
  %418 = fneg float %417, !dbg !2262
    #dbg_assign(float %418, !1722, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2263, ptr %431, !DIExpression(), !1761)
    #dbg_assign(float 0.000000e+00, !1722, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2264, ptr %432, !DIExpression(), !1761)
  br label %429, !dbg !2265

419:                                              ; preds = %413
  %420 = load float, ptr %45, align 4, !dbg !2266
  %421 = fneg float %420, !dbg !2267
  store float %421, ptr %15, align 4, !dbg !2268, !DIAssignID !2269
    #dbg_assign(float %421, !1722, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2269, ptr %15, !DIExpression(), !1761)
  %422 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !2270
  store float 0.000000e+00, ptr %422, align 4, !dbg !2271, !DIAssignID !2272
    #dbg_assign(float 0.000000e+00, !1722, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2272, ptr %422, !DIExpression(), !1761)
  %423 = load float, ptr %13, align 4, !dbg !2273
    #dbg_assign(float %423, !1722, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2263, ptr %431, !DIExpression(), !1761)
    #dbg_assign(float 0.000000e+00, !1722, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2264, ptr %432, !DIExpression(), !1761)
  br label %429, !dbg !2274

424:                                              ; preds = %413
  %425 = load float, ptr %40, align 4, !dbg !2275
  store float %425, ptr %15, align 4, !dbg !2276, !DIAssignID !2277
    #dbg_assign(float %425, !1722, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2277, ptr %15, !DIExpression(), !1761)
  %426 = load float, ptr %13, align 4, !dbg !2278
  %427 = fneg float %426, !dbg !2279
  %428 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !2280
  store float %427, ptr %428, align 4, !dbg !2281, !DIAssignID !2282
    #dbg_assign(float %427, !1722, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2282, ptr %428, !DIExpression(), !1761)
    #dbg_assign(float 0.000000e+00, !1722, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2263, ptr %431, !DIExpression(), !1761)
    #dbg_assign(float 0.000000e+00, !1722, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2264, ptr %432, !DIExpression(), !1761)
  br label %429, !dbg !2283

429:                                              ; preds = %414, %419, %424
  %430 = phi float [ 0.000000e+00, %424 ], [ %423, %419 ], [ %418, %414 ]
  %431 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !2284
  store float %430, ptr %431, align 4, !dbg !2284, !DIAssignID !2263
  %432 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !2284
  store float 0.000000e+00, ptr %432, align 4, !dbg !2284, !DIAssignID !2264
  br label %433, !dbg !2285

433:                                              ; preds = %429, %413
    #dbg_value(float 0.000000e+00, !1750, !DIExpression(), !1761)
  call void @Quat_FromVectors(ptr noundef nonnull %16, ptr noundef nonnull %15, ptr noundef nonnull %12, float noundef 1.000000e+00) #7, !dbg !2285
  %434 = call float @Quat_GetAngle(ptr noundef nonnull %16) #7, !dbg !2286
    #dbg_value(float %434, !1748, !DIExpression(), !1761)
  %435 = call float @Vec3_Dot(ptr noundef nonnull %13, ptr noundef nonnull %16) #7, !dbg !2287
  %436 = fcmp olt float %435, 0.000000e+00, !dbg !2289
  %437 = fneg float %434, !dbg !2290
  %438 = select i1 %436, float %437, float %434, !dbg !2290
    #dbg_value(float %438, !1748, !DIExpression(), !1761)
  %439 = fadd float %58, %438, !dbg !2291
    #dbg_value(float %439, !1697, !DIExpression(), !2292)
  %440 = fcmp olt float %439, 0xC00921FB40000000, !dbg !2294
  %441 = fadd float %439, 0x401921FB40000000, !dbg !2295
  %442 = select i1 %440, float %441, float %439, !dbg !2295
    #dbg_value(float %442, !1697, !DIExpression(), !2292)
  %443 = fcmp ogt float %442, 0x400921FB40000000, !dbg !2296
  %444 = fadd float %442, 0xC01921FB40000000, !dbg !2297
  %445 = select i1 %443, float %444, float %442, !dbg !2297
    #dbg_value(float %445, !1697, !DIExpression(), !2292)
    #dbg_value(float %445, !1748, !DIExpression(), !1761)
  %446 = fsub float 0x400921FB40000000, %64, !dbg !2298
    #dbg_value(float %446, !1753, !DIExpression(), !1761)
  %447 = call float @llvm.fabs.f32(float %445), !dbg !2299
  %448 = fcmp olt float %446, %447, !dbg !2301
  br i1 %448, label %449, label %461, !dbg !2302

449:                                              ; preds = %433
  %450 = fcmp ogt float %445, 0.000000e+00, !dbg !2303
  %451 = fneg float %446, !dbg !2306
  %452 = select i1 %450, float %446, float %451, !dbg !2306
    #dbg_value(float %452, !1753, !DIExpression(), !1761)
  %453 = fsub float %452, %445, !dbg !2307
    #dbg_value(float %453, !1748, !DIExpression(), !1761)
  %454 = call float @Mathf_Cos(float noundef %453) #7, !dbg !2308
    #dbg_value(float %454, !1750, !DIExpression(), !1761)
  %455 = fcmp ogt float %454, 0.000000e+00, !dbg !2309
  br i1 %455, label %456, label %460, !dbg !2311

456:                                              ; preds = %449
  %457 = load float, ptr %13, align 4, !dbg !2312
  %458 = load float, ptr %40, align 4, !dbg !2314
  %459 = load float, ptr %45, align 4, !dbg !2315
  call void @Quat_FromAxisAngle(ptr noundef nonnull %17, float noundef %457, float noundef %458, float noundef %459, float noundef %453) #7, !dbg !2316
  call void @Quat_ConjugateBy(ptr noundef nonnull %12, ptr noundef nonnull %12, ptr noundef nonnull %17) #7, !dbg !2317
  call void @Quat_SlerpIdentity(ptr noundef nonnull %12, ptr noundef nonnull %12, float noundef %454) #7, !dbg !2318
  br label %461, !dbg !2319

460:                                              ; preds = %449
  call void @Quat_SetIdentity(ptr noundef nonnull %12) #7, !dbg !2320
  br label %461

461:                                              ; preds = %433, %460, %456, %410
  %462 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 160, !dbg !2322
  %463 = addrspacecast ptr addrspace(271) %462 to ptr, !dbg !2323
  call void @Vec4_Copy(ptr noundef %463, ptr noundef nonnull %12) #7, !dbg !2324
  call void @Vec4_Copy(ptr noundef nonnull %1, ptr noundef nonnull %12) #7, !dbg !2325
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 4, !dbg !2326
  %465 = load i32, ptr addrspace(271) %464, align 4, !dbg !2327
  %466 = and i32 %465, -2, !dbg !2328
  store i32 %466, ptr addrspace(271) %464, align 4, !dbg !2329
  call void @Quat_ToMtx(ptr noundef nonnull %18, ptr noundef nonnull %12) #7, !dbg !2330
  call void @Mtx_Mul(ptr noundef %3, ptr noundef %2, ptr noundef nonnull %18) #7, !dbg !2331
  br label %467, !dbg !2332

467:                                              ; preds = %113, %461
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #9, !dbg !2332
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #9, !dbg !2332
  ret void, !dbg !2333
}

; Function Attrs: noimplicitfloat
declare !dbg !2334 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2335 dso_local void @Quat_SetIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2338 dso_local void @Quat_Slerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2341 dso_local void @Quat_LimitAngle(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2344 dso_local float @Quat_GetAngle(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2347 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #5

; Function Attrs: noimplicitfloat
declare !dbg !2350 dso_local void @Quat_FromAxisAngle(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2353 dso_local void @Quat_SlerpIdentity(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #6

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!48, !49, !50, !51, !52, !53, !54}
!llvm.ident = !{!55}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/bobj_b_b.c", directory: "/src")
!2 = !{!3, !13, !21, !25, !45}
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
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !23, line: 13, baseType: !24)
!23 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!24 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjBound", file: !27, line: 66, baseType: !28)
!27 = !DIFile(filename: "include/battle/bobj_b.h", directory: "/src")
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjBound", file: !27, line: 54, size: 768, elements: !29)
!29 = !{!30, !33, !36, !37, !38, !39, !40, !41, !42, !43, !44}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !28, file: !27, line: 55, baseType: !31, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !23, line: 17, baseType: !32)
!32 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "pop", scope: !28, file: !27, line: 56, baseType: !34, size: 16, offset: 32)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !23, line: 16, baseType: !35)
!35 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !28, file: !27, line: 57, baseType: !34, size: 16, offset: 48)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !28, file: !27, line: 58, baseType: !34, size: 16, offset: 64)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !28, file: !27, line: 59, baseType: !34, size: 16, offset: 80)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !28, file: !27, line: 60, baseType: !31, size: 32, offset: 96)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !28, file: !27, line: 61, baseType: !4, size: 128, offset: 128)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !28, file: !27, line: 62, baseType: !4, size: 128, offset: 256)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !28, file: !27, line: 63, baseType: !4, size: 128, offset: 384)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !28, file: !27, line: 64, baseType: !4, size: 128, offset: 512)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "extent", scope: !28, file: !27, line: 65, baseType: !4, size: 128, offset: 640)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !23, line: 14, baseType: !47)
!47 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!48 = !{i32 7, !"Dwarf Version", i32 4}
!49 = !{i32 2, !"Debug Info Version", i32 3}
!50 = !{i32 1, !"wchar_size", i32 2}
!51 = !{i32 8, !"PIC Level", i32 2}
!52 = !{i32 7, !"uwtable", i32 2}
!53 = !{i32 1, !"MaxTLSAlign", i32 65536}
!54 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!55 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!56 = distinct !DISubprogram(name: "BtlObj_DecayPush", scope: !57, file: !57, line: 55, type: !58, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !353, keyInstructions: true)
!57 = !DIFile(filename: "src/battle/bobj_b_b.c", directory: "/src")
!58 = !DISubroutineType(types: !59)
!59 = !{null, !60}
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 64)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObj", file: !27, line: 342, baseType: !62)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObj", file: !27, line: 320, size: 45952, elements: !63)
!63 = !{!64, !65, !69, !89, !225, !226, !243, !259, !263, !264, !284, !306, !314, !315, !316, !317, !318, !319, !320, !321, !352}
!64 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !62, file: !27, line: 321, baseType: !31, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !62, file: !27, line: 322, baseType: !66, size: 128, offset: 32)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 128, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 16)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !62, file: !27, line: 323, baseType: !70, size: 32, offset: 160)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjSlot", file: !27, line: 31, baseType: !72)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjSlot", file: !27, line: 29, size: 384, elements: !73)
!73 = !{!74}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !72, file: !27, line: 30, baseType: !75, size: 384)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !76, size: 384, elements: !87)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjFile", file: !27, line: 26, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjFile", file: !27, line: 21, size: 128, elements: !78)
!78 = !{!79, !83, !84, !85}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !77, file: !27, line: 22, baseType: !80, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !23, line: 18, baseType: !82)
!82 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !77, file: !27, line: 23, baseType: !31, size: 32, offset: 32)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !77, file: !27, line: 24, baseType: !31, size: 32, offset: 64)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "orig", scope: !77, file: !27, line: 25, baseType: !86, size: 32, offset: 96)
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!87 = !{!88}
!88 = !DISubrange(count: 3)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "mdl", scope: !62, file: !27, line: 324, baseType: !90, size: 18784, offset: 192)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjMdl", file: !27, line: 270, baseType: !91)
!91 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjMdl", file: !27, line: 236, size: 18784, elements: !92)
!92 = !{!93, !94, !95, !99, !109, !110, !126, !127, !128, !129, !130, !134, !135, !139, !143, !144, !145, !146, !150, !151, !173, !174, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188}
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !91, file: !27, line: 237, baseType: !86, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !91, file: !27, line: 238, baseType: !86, size: 32, offset: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !91, file: !27, line: 239, baseType: !96, size: 256, offset: 64)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 256, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !91, file: !27, line: 240, baseType: !100, size: 32, offset: 320)
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjModel", file: !27, line: 38, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjModel", file: !27, line: 34, size: 128, elements: !103)
!103 = !{!104, !108}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !102, file: !27, line: 35, baseType: !105, size: 96)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 96, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 12)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !102, file: !27, line: 36, baseType: !81, size: 32, offset: 96)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "bounds", scope: !91, file: !27, line: 241, baseType: !25, size: 32, offset: 352)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !91, file: !27, line: 242, baseType: !111, size: 32, offset: 384)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjTexTable", file: !27, line: 77, baseType: !113)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjTexTable", file: !27, line: 73, size: 160, elements: !114)
!114 = !{!115, !116, !117}
!115 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !113, file: !27, line: 74, baseType: !81, size: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !113, file: !27, line: 75, baseType: !105, size: 96, offset: 32)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "entries", scope: !113, file: !27, line: 76, baseType: !118, size: 32, offset: 128)
!118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 32)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjTexEntry", file: !27, line: 71, baseType: !120)
!120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjTexEntry", file: !27, line: 69, size: 512, elements: !121)
!121 = !{!122}
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !120, file: !27, line: 70, baseType: !123, size: 512)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 512, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 64)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "eyes", scope: !91, file: !27, line: 243, baseType: !111, size: 32, offset: 416)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !91, file: !27, line: 244, baseType: !86, size: 32, offset: 448)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !91, file: !27, line: 245, baseType: !86, size: 32, offset: 480)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !91, file: !27, line: 246, baseType: !86, size: 32, offset: 512)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "mouthA", scope: !91, file: !27, line: 247, baseType: !131, size: 256, offset: 544)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 256, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 8)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "mouthB", scope: !91, file: !27, line: 248, baseType: !131, size: 256, offset: 800)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !91, file: !27, line: 249, baseType: !136, size: 160, offset: 1056)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 160, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 5)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !91, file: !27, line: 250, baseType: !140, size: 32, offset: 1216)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 32, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 1)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "common9C", scope: !91, file: !27, line: 251, baseType: !86, size: 32, offset: 1248)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !91, file: !27, line: 252, baseType: !86, size: 32, offset: 1280)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !91, file: !27, line: 253, baseType: !86, size: 32, offset: 1312)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "anims", scope: !91, file: !27, line: 254, baseType: !147, size: 13248, offset: 1344)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 13248, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 414)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk720", scope: !91, file: !27, line: 255, baseType: !131, size: 256, offset: 14592)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "lip", scope: !91, file: !27, line: 256, baseType: !152, size: 3200, offset: 14848)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !153, size: 3200, elements: !171)
!153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !154, size: 32)
!154 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjLipData", file: !27, line: 90, baseType: !155)
!155 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjLipData", file: !27, line: 85, size: 160, elements: !156)
!156 = !{!157, !159, !160, !164}
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !155, file: !27, line: 86, baseType: !158, size: 64)
!158 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 64, elements: !132)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !155, file: !27, line: 87, baseType: !34, size: 16, offset: 64)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk0A", scope: !155, file: !27, line: 88, baseType: !161, size: 48, offset: 80)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 48, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 6)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !155, file: !27, line: 89, baseType: !165, size: 32, offset: 128)
!165 = !DICompositeType(tag: DW_TAG_array_type, baseType: !166, size: 32, elements: !141)
!166 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjLipKey", file: !27, line: 83, baseType: !167)
!167 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjLipKey", file: !27, line: 80, size: 32, elements: !168)
!168 = !{!169, !170}
!169 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !167, file: !27, line: 81, baseType: !34, size: 16)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "code", scope: !167, file: !27, line: 82, baseType: !34, size: 16, offset: 16)
!171 = !{!172}
!172 = !DISubrange(count: 100)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unk8D0", scope: !91, file: !27, line: 257, baseType: !131, size: 256, offset: 18048)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk8F0", scope: !91, file: !27, line: 258, baseType: !175, size: 128, offset: 18304)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 128, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 4)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "common900", scope: !91, file: !27, line: 259, baseType: !86, size: 32, offset: 18432)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unk904", scope: !91, file: !27, line: 260, baseType: !21, size: 32, offset: 18464)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "unk908", scope: !91, file: !27, line: 261, baseType: !86, size: 32, offset: 18496)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "unk90C", scope: !91, file: !27, line: 262, baseType: !86, size: 32, offset: 18528)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "unk910", scope: !91, file: !27, line: 263, baseType: !86, size: 32, offset: 18560)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "unk914", scope: !91, file: !27, line: 264, baseType: !86, size: 32, offset: 18592)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unk918", scope: !91, file: !27, line: 265, baseType: !86, size: 32, offset: 18624)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unk91C", scope: !91, file: !27, line: 266, baseType: !86, size: 32, offset: 18656)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "unk920", scope: !91, file: !27, line: 267, baseType: !86, size: 32, offset: 18688)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "unk924", scope: !91, file: !27, line: 268, baseType: !86, size: 32, offset: 18720)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "chain", scope: !91, file: !27, line: 269, baseType: !189, size: 32, offset: 18752)
!189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !190, size: 32)
!190 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjChainParam", file: !27, line: 201, baseType: !191)
!191 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjChainParam", file: !27, line: 176, size: 6784, elements: !192)
!192 = !{!193, !194, !197, !198, !199, !200, !204, !205, !206, !207, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !220, !222, !223, !224}
!193 = !DIDerivedType(tag: DW_TAG_member, name: "nodeA", scope: !191, file: !27, line: 177, baseType: !66, size: 128)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "axisX", scope: !191, file: !27, line: 178, baseType: !195, size: 512, offset: 128)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !196, size: 512, elements: !67)
!196 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !23, line: 21, baseType: !9)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "axisY", scope: !191, file: !27, line: 179, baseType: !195, size: 512, offset: 640)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "axisZ", scope: !191, file: !27, line: 180, baseType: !195, size: 512, offset: 1152)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "hinge", scope: !191, file: !27, line: 181, baseType: !66, size: 128, offset: 1664)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "hingeOfs", scope: !191, file: !27, line: 182, baseType: !201, size: 256, offset: 1792)
!201 = !DICompositeType(tag: DW_TAG_array_type, baseType: !202, size: 256, elements: !67)
!202 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !23, line: 15, baseType: !203)
!203 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "hingeLimit", scope: !191, file: !27, line: 183, baseType: !66, size: 128, offset: 2048)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "inertia", scope: !191, file: !27, line: 184, baseType: !195, size: 512, offset: 2176)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "damping", scope: !191, file: !27, line: 185, baseType: !195, size: 512, offset: 2688)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !191, file: !27, line: 186, baseType: !208, size: 128, offset: 3200)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !67)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !191, file: !27, line: 187, baseType: !201, size: 256, offset: 3328)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "swingMax", scope: !191, file: !27, line: 188, baseType: !66, size: 128, offset: 3584)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "swing", scope: !191, file: !27, line: 189, baseType: !195, size: 512, offset: 3712)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !191, file: !27, line: 190, baseType: !195, size: 512, offset: 4224)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "limit", scope: !191, file: !27, line: 191, baseType: !66, size: 128, offset: 4736)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "rest", scope: !191, file: !27, line: 192, baseType: !195, size: 512, offset: 4864)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "gravity", scope: !191, file: !27, line: 193, baseType: !195, size: 512, offset: 5376)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "stiff", scope: !191, file: !27, line: 194, baseType: !66, size: 128, offset: 5888)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "nodeB", scope: !191, file: !27, line: 195, baseType: !158, size: 64, offset: 6016)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !191, file: !27, line: 196, baseType: !219, size: 64, offset: 6080)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 64, elements: !132)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "gravityB", scope: !191, file: !27, line: 197, baseType: !221, size: 256, offset: 6144)
!221 = !DICompositeType(tag: DW_TAG_array_type, baseType: !196, size: 256, elements: !132)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "swingB", scope: !191, file: !27, line: 198, baseType: !221, size: 256, offset: 6400)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "yawMax", scope: !191, file: !27, line: 199, baseType: !219, size: 64, offset: 6656)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "yawMin", scope: !191, file: !27, line: 200, baseType: !219, size: 64, offset: 6720)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "unk944", scope: !62, file: !27, line: 325, baseType: !105, size: 96, offset: 18976)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !62, file: !27, line: 326, baseType: !227, size: 1920, offset: 19072)
!227 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjPose", file: !27, line: 317, baseType: !228)
!228 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjPose", file: !27, line: 310, size: 1920, elements: !229)
!229 = !{!230, !234, !241, !242}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !228, file: !27, line: 311, baseType: !231, size: 640)
!231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 640, elements: !232)
!232 = !{!233}
!233 = !DISubrange(count: 80)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "world", scope: !228, file: !27, line: 312, baseType: !235, size: 512, offset: 640)
!235 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !5, line: 27, baseType: !236)
!236 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !5, line: 25, size: 512, elements: !237)
!237 = !{!238}
!238 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !236, file: !5, line: 26, baseType: !239, size: 512)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !240)
!240 = !{!177, !177}
!241 = !DIDerivedType(tag: DW_TAG_member, name: "worldInv", scope: !228, file: !27, line: 315, baseType: !235, size: 512, offset: 1152)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !228, file: !27, line: 316, baseType: !96, size: 256, offset: 1664)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !62, file: !27, line: 327, baseType: !244, size: 1984, offset: 20992)
!244 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjState", file: !27, line: 307, baseType: !245)
!245 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjState", file: !27, line: 301, size: 1984, elements: !246)
!246 = !{!247, !248, !252, !254, !258}
!247 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !245, file: !27, line: 302, baseType: !81, size: 32)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !245, file: !27, line: 303, baseType: !249, size: 1600, offset: 32)
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 1600, elements: !250)
!250 = !{!251}
!251 = !DISubrange(count: 200)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "preset", scope: !245, file: !27, line: 304, baseType: !253, size: 160, offset: 1632)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !196, size: 160, elements: !137)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0", scope: !245, file: !27, line: 305, baseType: !255, size: 160, offset: 1792)
!255 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 160, elements: !256)
!256 = !{!257}
!257 = !DISubrange(count: 20)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "modeBits", scope: !245, file: !27, line: 306, baseType: !81, size: 32, offset: 1952)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "unkB38", scope: !62, file: !27, line: 328, baseType: !260, size: 4416, offset: 22976)
!260 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 4416, elements: !261)
!261 = !{!262}
!262 = !DISubrange(count: 552)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "nodeList", scope: !62, file: !27, line: 329, baseType: !105, size: 96, offset: 27392)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !62, file: !27, line: 330, baseType: !265, size: 5408, offset: 27488)
!265 = !DICompositeType(tag: DW_TAG_array_type, baseType: !266, size: 5408, elements: !282)
!266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !267, size: 32)
!267 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjNode", file: !27, line: 165, baseType: !268)
!268 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjNode", file: !27, line: 152, size: 1792, elements: !269)
!269 = !{!270, !271, !272, !273, !274, !276, !277, !278, !279, !280, !281}
!270 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !268, file: !27, line: 153, baseType: !86, size: 32)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !268, file: !27, line: 154, baseType: !81, size: 32, offset: 32)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !268, file: !27, line: 155, baseType: !31, size: 32, offset: 64)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !268, file: !27, line: 156, baseType: !46, size: 8, offset: 96)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "unk0D", scope: !268, file: !27, line: 157, baseType: !275, size: 24, offset: 104)
!275 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 24, elements: !87)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "world", scope: !268, file: !27, line: 158, baseType: !235, size: 512, offset: 128)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !268, file: !27, line: 159, baseType: !235, size: 512, offset: 640)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !268, file: !27, line: 161, baseType: !4, size: 128, offset: 1152)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !268, file: !27, line: 162, baseType: !14, size: 128, offset: 1280)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !268, file: !27, line: 163, baseType: !96, size: 256, offset: 1408)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !268, file: !27, line: 164, baseType: !4, size: 128, offset: 1664)
!282 = !{!283}
!283 = !DISubrange(count: 169)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "chainA", scope: !62, file: !27, line: 331, baseType: !285, size: 8320, offset: 32896)
!285 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjChainA", file: !27, line: 225, baseType: !286)
!286 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjChainA", file: !27, line: 221, size: 8320, elements: !287)
!287 = !{!288, !304, !305}
!288 = !DIDerivedType(tag: DW_TAG_member, name: "links", scope: !286, file: !27, line: 222, baseType: !289, size: 8192)
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !290, size: 8192, elements: !67)
!290 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjLink", file: !27, line: 217, baseType: !291)
!291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjLink", file: !27, line: 207, size: 512, elements: !292)
!292 = !{!293, !294, !295, !296, !297, !298, !299, !301, !303}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !291, file: !27, line: 208, baseType: !14, size: 128)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !291, file: !27, line: 209, baseType: !4, size: 128, offset: 128)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !291, file: !27, line: 210, baseType: !22, size: 8, offset: 256)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !291, file: !27, line: 211, baseType: !22, size: 8, offset: 264)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "depthA", scope: !291, file: !27, line: 212, baseType: !22, size: 8, offset: 272)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "depthB", scope: !291, file: !27, line: 213, baseType: !22, size: 8, offset: 280)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !291, file: !27, line: 214, baseType: !300, size: 32, offset: 288)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 32)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !291, file: !27, line: 215, baseType: !302, size: 96, offset: 320)
!302 = !DICompositeType(tag: DW_TAG_array_type, baseType: !196, size: 96, elements: !87)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "swing", scope: !291, file: !27, line: 216, baseType: !302, size: 96, offset: 416)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !286, file: !27, line: 223, baseType: !31, size: 32, offset: 8192)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !286, file: !27, line: 224, baseType: !105, size: 96, offset: 8224)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "chainB", scope: !62, file: !27, line: 332, baseType: !307, size: 4224, offset: 41216)
!307 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjChainB", file: !27, line: 231, baseType: !308)
!308 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjChainB", file: !27, line: 227, size: 4224, elements: !309)
!309 = !{!310, !312, !313}
!310 = !DIDerivedType(tag: DW_TAG_member, name: "links", scope: !308, file: !27, line: 228, baseType: !311, size: 4096)
!311 = !DICompositeType(tag: DW_TAG_array_type, baseType: !290, size: 4096, elements: !132)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !308, file: !27, line: 229, baseType: !31, size: 32, offset: 4096)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !308, file: !27, line: 230, baseType: !105, size: 96, offset: 4128)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !62, file: !27, line: 333, baseType: !4, size: 128, offset: 45440)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "push", scope: !62, file: !27, line: 334, baseType: !4, size: 128, offset: 45568)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "sway", scope: !62, file: !27, line: 335, baseType: !196, size: 32, offset: 45696)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "chaos", scope: !62, file: !27, line: 336, baseType: !196, size: 32, offset: 45728)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "pushed", scope: !62, file: !27, line: 337, baseType: !31, size: 32, offset: 45760)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "unk165C", scope: !62, file: !27, line: 338, baseType: !31, size: 32, offset: 45792)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "charaWork", scope: !62, file: !27, line: 339, baseType: !45, size: 32, offset: 45824)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "face", scope: !62, file: !27, line: 340, baseType: !322, size: 32, offset: 45856)
!322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !323, size: 32)
!323 = !DIDerivedType(tag: DW_TAG_typedef, name: "BObjFace", file: !27, line: 143, baseType: !324)
!324 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BObjFace", file: !27, line: 118, size: 896, elements: !325)
!325 = !{!326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !337, !339, !340, !341, !342, !343, !344, !345, !346, !347, !348, !349, !350, !351}
!326 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !324, file: !27, line: 119, baseType: !86, size: 32)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !324, file: !27, line: 120, baseType: !31, size: 32, offset: 32)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "blinkWait", scope: !324, file: !27, line: 121, baseType: !31, size: 32, offset: 64)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "blinkFrames", scope: !324, file: !27, line: 122, baseType: !31, size: 32, offset: 96)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "eye", scope: !324, file: !27, line: 123, baseType: !31, size: 32, offset: 128)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "eyeForced", scope: !324, file: !27, line: 124, baseType: !81, size: 32, offset: 160)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !324, file: !27, line: 125, baseType: !31, size: 32, offset: 192)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !324, file: !27, line: 126, baseType: !31, size: 32, offset: 224)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "jawTable", scope: !324, file: !27, line: 127, baseType: !86, size: 32, offset: 256)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "talkTable", scope: !324, file: !27, line: 128, baseType: !336, size: 32, offset: 288)
!336 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 32)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "lip", scope: !324, file: !27, line: 129, baseType: !338, size: 32, offset: 320)
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !166, size: 32)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !324, file: !27, line: 130, baseType: !196, size: 32, offset: 352)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "talkEnd", scope: !324, file: !27, line: 131, baseType: !196, size: 32, offset: 384)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "talkTime", scope: !324, file: !27, line: 132, baseType: !196, size: 32, offset: 416)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "talkCount", scope: !324, file: !27, line: 133, baseType: !31, size: 32, offset: 448)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "lipArg", scope: !324, file: !27, line: 134, baseType: !31, size: 32, offset: 480)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "lipIndex", scope: !324, file: !27, line: 135, baseType: !34, size: 16, offset: 512)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "lipCount", scope: !324, file: !27, line: 136, baseType: !34, size: 16, offset: 528)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "lipTime", scope: !324, file: !27, line: 137, baseType: !196, size: 32, offset: 544)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "lipEnd", scope: !324, file: !27, line: 138, baseType: !196, size: 32, offset: 576)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !324, file: !27, line: 139, baseType: !31, size: 32, offset: 608)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "jaw", scope: !324, file: !27, line: 140, baseType: !4, size: 128, offset: 640)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "talkLoops", scope: !324, file: !27, line: 141, baseType: !31, size: 32, offset: 768)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !324, file: !27, line: 142, baseType: !105, size: 96, offset: 800)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "unk1668", scope: !62, file: !27, line: 341, baseType: !158, size: 64, offset: 45888)
!353 = !{!354, !355}
!354 = !DILocalVariable(name: "obj", arg: 1, scope: !56, file: !57, line: 55, type: !60)
!355 = !DILocalVariable(name: "rate", scope: !56, file: !57, line: 56, type: !196)
!356 = !DILocation(line: 0, scope: !56)
!357 = !DILocation(line: 58, column: 14, scope: !358)
!358 = distinct !DILexicalBlock(scope: !56, file: !57, line: 58, column: 9)
!359 = !DILocation(line: 58, column: 21, scope: !358, atomGroup: 1, atomRank: 2)
!360 = !DILocation(line: 58, column: 21, scope: !358, atomGroup: 1, atomRank: 1)
!361 = !DILocation(line: 59, column: 21, scope: !362, atomGroup: 2, atomRank: 1)
!362 = distinct !DILexicalBlock(scope: !358, file: !57, line: 58, column: 27)
!363 = !DILocation(line: 60, column: 5, scope: !362)
!364 = !DILocation(line: 62, column: 26, scope: !365)
!365 = distinct !DILexicalBlock(scope: !358, file: !57, line: 60, column: 12)
!366 = !DILocation(line: 62, column: 9, scope: !365)
!367 = !DILocation(line: 63, column: 14, scope: !365)
!368 = !DILocation(line: 63, column: 19, scope: !365)
!369 = !DILocation(line: 63, column: 19, scope: !365, atomGroup: 4, atomRank: 2)
!370 = !DILocation(line: 63, column: 19, scope: !365, atomGroup: 4, atomRank: 1)
!371 = !DILocation(line: 65, column: 1, scope: !56, atomGroup: 5, atomRank: 1)
!372 = !DISubprogram(name: "Vec4_Scale", scope: !57, file: !57, line: 26, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubroutineType(types: !374)
!374 = !{null, !375, !375, !196}
!375 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!376 = distinct !DISubprogram(name: "BtlObj_AddPush", scope: !57, file: !57, line: 68, type: !377, scopeLine: 68, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !379, keyInstructions: true)
!377 = !DISubroutineType(types: !378)
!378 = !{null, !60, !375, !196}
!379 = !{!380, !381, !382, !383, !384}
!380 = !DILocalVariable(name: "obj", arg: 1, scope: !376, file: !57, line: 68, type: !60)
!381 = !DILocalVariable(name: "v", arg: 2, scope: !376, file: !57, line: 68, type: !375)
!382 = !DILocalVariable(name: "max", arg: 3, scope: !376, file: !57, line: 68, type: !196)
!383 = !DILocalVariable(name: "push", scope: !376, file: !57, line: 69, type: !3)
!384 = !DILocalVariable(name: "len", scope: !376, file: !57, line: 70, type: !196)
!385 = !DILocation(line: 0, scope: !376)
!386 = !DILocation(line: 72, column: 18, scope: !376, atomGroup: 1, atomRank: 3)
!387 = !DILocation(line: 73, column: 13, scope: !388, atomGroup: 2, atomRank: 2)
!388 = distinct !DILexicalBlock(scope: !376, file: !57, line: 73, column: 9)
!389 = !DILocation(line: 73, column: 13, scope: !388, atomGroup: 2, atomRank: 1)
!390 = !DILocation(line: 76, column: 9, scope: !391)
!391 = distinct !DILexicalBlock(scope: !376, file: !57, line: 76, column: 9)
!392 = !DILocation(line: 76, column: 27, scope: !391, atomGroup: 4, atomRank: 2)
!393 = !DILocation(line: 76, column: 27, scope: !391, atomGroup: 4, atomRank: 1)
!394 = !DILocation(line: 77, column: 9, scope: !395)
!395 = distinct !DILexicalBlock(scope: !391, file: !57, line: 76, column: 34)
!396 = !DILocation(line: 78, column: 15, scope: !395, atomGroup: 5, atomRank: 2)
!397 = !DILocation(line: 79, column: 17, scope: !398, atomGroup: 6, atomRank: 2)
!398 = distinct !DILexicalBlock(scope: !395, file: !57, line: 79, column: 13)
!399 = !DILocation(line: 79, column: 17, scope: !398, atomGroup: 6, atomRank: 1)
!400 = !DILocation(line: 80, column: 40, scope: !401)
!401 = distinct !DILexicalBlock(scope: !398, file: !57, line: 79, column: 24)
!402 = !DILocation(line: 80, column: 13, scope: !401)
!403 = !DILocation(line: 81, column: 9, scope: !401)
!404 = !DILocation(line: 83, column: 10, scope: !376)
!405 = !DILocation(line: 83, column: 17, scope: !376, atomGroup: 7, atomRank: 1)
!406 = !DILocation(line: 84, column: 1, scope: !376)
!407 = !DILocation(line: 84, column: 1, scope: !376, atomGroup: 8, atomRank: 1)
!408 = !DISubprogram(name: "Vec3_Length", scope: !57, file: !57, line: 27, type: !409, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!409 = !DISubroutineType(types: !410)
!410 = !{!196, !375}
!411 = !DISubprogram(name: "Vec4_Add", scope: !57, file: !57, line: 24, type: !412, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!412 = !DISubroutineType(types: !413)
!413 = !{null, !375, !375, !375}
!414 = distinct !DISubprogram(name: "BtlObj_AddSway", scope: !57, file: !57, line: 87, type: !415, scopeLine: 87, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !417, keyInstructions: true)
!415 = !DISubroutineType(types: !416)
!416 = !{null, !60, !196, !196}
!417 = !{!418, !419, !420}
!418 = !DILocalVariable(name: "obj", arg: 1, scope: !414, file: !57, line: 87, type: !60)
!419 = !DILocalVariable(name: "add", arg: 2, scope: !414, file: !57, line: 87, type: !196)
!420 = !DILocalVariable(name: "max", arg: 3, scope: !414, file: !57, line: 87, type: !196)
!421 = !DILocation(line: 0, scope: !414)
!422 = !DILocation(line: 88, column: 13, scope: !423, atomGroup: 1, atomRank: 2)
!423 = distinct !DILexicalBlock(scope: !414, file: !57, line: 88, column: 9)
!424 = !DILocation(line: 88, column: 13, scope: !423, atomGroup: 1, atomRank: 1)
!425 = !DILocation(line: 91, column: 23, scope: !414)
!426 = !DILocation(line: 91, column: 5, scope: !414)
!427 = !DILocation(line: 92, column: 14, scope: !428)
!428 = distinct !DILexicalBlock(scope: !414, file: !57, line: 92, column: 9)
!429 = !DILocation(line: 92, column: 19, scope: !428, atomGroup: 3, atomRank: 2)
!430 = !DILocation(line: 92, column: 19, scope: !428, atomGroup: 3, atomRank: 1)
!431 = !DILocation(line: 93, column: 19, scope: !432, atomGroup: 4, atomRank: 2)
!432 = distinct !DILexicalBlock(scope: !428, file: !57, line: 92, column: 26)
!433 = !DILocation(line: 93, column: 19, scope: !432, atomGroup: 4, atomRank: 1)
!434 = !DILocation(line: 94, column: 17, scope: !435, atomGroup: 5, atomRank: 2)
!435 = distinct !DILexicalBlock(scope: !432, file: !57, line: 94, column: 13)
!436 = !DILocation(line: 94, column: 17, scope: !435, atomGroup: 5, atomRank: 1)
!437 = !DILocation(line: 95, column: 23, scope: !438, atomGroup: 6, atomRank: 1)
!438 = distinct !DILexicalBlock(scope: !435, file: !57, line: 94, column: 30)
!439 = !DILocation(line: 96, column: 9, scope: !438)
!440 = !DILocation(line: 98, column: 10, scope: !414)
!441 = !DILocation(line: 98, column: 17, scope: !414, atomGroup: 7, atomRank: 1)
!442 = !DILocation(line: 99, column: 1, scope: !414)
!443 = !DILocation(line: 99, column: 1, scope: !414, atomGroup: 8, atomRank: 1)
!444 = distinct !DISubprogram(name: "BtlObj_SetMoveVec", scope: !57, file: !57, line: 102, type: !445, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !447, keyInstructions: true)
!445 = !DISubroutineType(types: !446)
!446 = !{null, !60, !375}
!447 = !{!448, !449}
!448 = !DILocalVariable(name: "obj", arg: 1, scope: !444, file: !57, line: 102, type: !60)
!449 = !DILocalVariable(name: "v", arg: 2, scope: !444, file: !57, line: 102, type: !375)
!450 = !DILocation(line: 0, scope: !444)
!451 = !DILocation(line: 103, column: 21, scope: !444)
!452 = !DILocation(line: 103, column: 5, scope: !444)
!453 = !DILocation(line: 104, column: 1, scope: !444, atomGroup: 1, atomRank: 1)
!454 = !DISubprogram(name: "Vec4_Copy", scope: !57, file: !57, line: 23, type: !455, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!455 = !DISubroutineType(types: !456)
!456 = !{null, !375, !375}
!457 = distinct !DISubprogram(name: "BtlObj_InitChains", scope: !57, file: !57, line: 107, type: !58, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !458, keyInstructions: true)
!458 = !{!459}
!459 = !DILocalVariable(name: "obj", arg: 1, scope: !457, file: !57, line: 107, type: !60)
!460 = !DILocation(line: 0, scope: !457)
!461 = !DILocation(line: 108, column: 18, scope: !457)
!462 = !DILocation(line: 108, column: 5, scope: !457)
!463 = !DILocation(line: 109, column: 10, scope: !457)
!464 = !DILocation(line: 109, column: 16, scope: !457, atomGroup: 1, atomRank: 1)
!465 = !DILocation(line: 110, column: 5, scope: !457)
!466 = !DILocation(line: 111, column: 5, scope: !457)
!467 = !DILocation(line: 112, column: 5, scope: !457)
!468 = !DILocation(line: 113, column: 1, scope: !457, atomGroup: 2, atomRank: 1)
!469 = !DISubprogram(name: "memset", scope: !57, file: !57, line: 19, type: !470, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!470 = !DISubroutineType(types: !471)
!471 = !{!472, !472, !31, !81}
!472 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!473 = !DISubprogram(name: "Vec4_Set", scope: !57, file: !57, line: 22, type: !474, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!474 = !DISubroutineType(types: !475)
!475 = !{null, !375, !196, !196, !196, !196}
!476 = distinct !DISubprogram(name: "BObjChainA_Build", scope: !57, file: !57, line: 749, type: !58, scopeLine: 749, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !477, keyInstructions: true)
!477 = !{!478, !479, !482, !484, !485, !486, !487, !488, !489, !490, !491}
!478 = !DILocalVariable(name: "obj", arg: 1, scope: !476, file: !57, line: 749, type: !60)
!479 = !DILocalVariable(name: "stack", scope: !476, file: !57, line: 750, type: !480)
!480 = !DICompositeType(tag: DW_TAG_array_type, baseType: !481, size: 512, elements: !67)
!481 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 32)
!482 = !DILocalVariable(name: "work", scope: !476, file: !57, line: 751, type: !483)
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !285, size: 32)
!484 = !DILocalVariable(name: "link", scope: !476, file: !57, line: 752, type: !481)
!485 = !DILocalVariable(name: "bound", scope: !476, file: !57, line: 753, type: !25)
!486 = !DILocalVariable(name: "param", scope: !476, file: !57, line: 754, type: !189)
!487 = !DILocalVariable(name: "depth", scope: !476, file: !57, line: 755, type: !31)
!488 = !DILocalVariable(name: "slot", scope: !476, file: !57, line: 756, type: !31)
!489 = !DILocalVariable(name: "id", scope: !476, file: !57, line: 757, type: !46)
!490 = !DILocalVariable(name: "i", scope: !476, file: !57, line: 758, type: !31)
!491 = !DILocalVariable(name: "q", scope: !492, file: !57, line: 765, type: !3)
!492 = distinct !DILexicalBlock(scope: !476, file: !57, line: 764, column: 5)
!493 = distinct !DIAssignID()
!494 = !DILocation(line: 0, scope: !476)
!495 = !DILocation(line: 750, column: 5, scope: !476)
!496 = !DILocation(line: 761, column: 18, scope: !476, atomGroup: 2, atomRank: 3)
!497 = !DILocation(line: 761, column: 12, scope: !476, atomGroup: 2, atomRank: 2)
!498 = !DILocation(line: 762, column: 22, scope: !476)
!499 = !DILocation(line: 762, column: 22, scope: !476, atomGroup: 3, atomRank: 2)
!500 = !DILocation(line: 763, column: 11, scope: !476)
!501 = !DILocation(line: 763, column: 17, scope: !476, atomGroup: 4, atomRank: 1)
!502 = !DILocation(line: 0, scope: !492)
!503 = !DILocation(line: 768, column: 13, scope: !504)
!504 = distinct !DILexicalBlock(scope: !505, file: !57, line: 767, column: 42)
!505 = distinct !DILexicalBlock(scope: !492, file: !57, line: 767, column: 9)
!506 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 9, atomRank: 1)
!507 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 10, atomRank: 1)
!508 = !DILocation(line: 769, column: 36, scope: !504)
!509 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 11, atomRank: 1)
!510 = !DILocation(line: 769, column: 53, scope: !504)
!511 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 12, atomRank: 1)
!512 = !DILocation(line: 769, column: 70, scope: !504)
!513 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 13, atomRank: 1)
!514 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 15, atomRank: 2)
!515 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 137, atomRank: 1)
!516 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 138, atomRank: 1)
!517 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 139, atomRank: 1)
!518 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 140, atomRank: 1)
!519 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 141, atomRank: 1)
!520 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 143, atomRank: 2)
!521 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 146, atomRank: 1)
!522 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 147, atomRank: 1)
!523 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 148, atomRank: 1)
!524 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 149, atomRank: 1)
!525 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 150, atomRank: 1)
!526 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 152, atomRank: 2)
!527 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 155, atomRank: 1)
!528 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 156, atomRank: 1)
!529 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 157, atomRank: 1)
!530 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 158, atomRank: 1)
!531 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 159, atomRank: 1)
!532 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 161, atomRank: 2)
!533 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 164, atomRank: 1)
!534 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 165, atomRank: 1)
!535 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 166, atomRank: 1)
!536 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 167, atomRank: 1)
!537 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 168, atomRank: 1)
!538 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 170, atomRank: 2)
!539 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 173, atomRank: 1)
!540 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 174, atomRank: 1)
!541 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 175, atomRank: 1)
!542 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 176, atomRank: 1)
!543 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 177, atomRank: 1)
!544 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 179, atomRank: 2)
!545 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 182, atomRank: 1)
!546 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 183, atomRank: 1)
!547 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 184, atomRank: 1)
!548 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 185, atomRank: 1)
!549 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 186, atomRank: 1)
!550 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 188, atomRank: 2)
!551 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 191, atomRank: 1)
!552 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 192, atomRank: 1)
!553 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 193, atomRank: 1)
!554 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 194, atomRank: 1)
!555 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 195, atomRank: 1)
!556 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 197, atomRank: 2)
!557 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 200, atomRank: 1)
!558 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 201, atomRank: 1)
!559 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 202, atomRank: 1)
!560 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 203, atomRank: 1)
!561 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 204, atomRank: 1)
!562 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 206, atomRank: 2)
!563 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 209, atomRank: 1)
!564 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 210, atomRank: 1)
!565 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 211, atomRank: 1)
!566 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 212, atomRank: 1)
!567 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 213, atomRank: 1)
!568 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 215, atomRank: 2)
!569 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 218, atomRank: 1)
!570 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 219, atomRank: 1)
!571 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 220, atomRank: 1)
!572 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 221, atomRank: 1)
!573 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 222, atomRank: 1)
!574 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 224, atomRank: 2)
!575 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 227, atomRank: 1)
!576 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 228, atomRank: 1)
!577 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 229, atomRank: 1)
!578 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 230, atomRank: 1)
!579 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 231, atomRank: 1)
!580 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 233, atomRank: 2)
!581 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 236, atomRank: 1)
!582 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 237, atomRank: 1)
!583 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 238, atomRank: 1)
!584 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 239, atomRank: 1)
!585 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 240, atomRank: 1)
!586 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 242, atomRank: 2)
!587 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 245, atomRank: 1)
!588 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 246, atomRank: 1)
!589 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 247, atomRank: 1)
!590 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 248, atomRank: 1)
!591 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 249, atomRank: 1)
!592 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 251, atomRank: 2)
!593 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 254, atomRank: 1)
!594 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 255, atomRank: 1)
!595 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 256, atomRank: 1)
!596 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 257, atomRank: 1)
!597 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 258, atomRank: 1)
!598 = !DILocation(line: 767, column: 36, scope: !505, atomGroup: 260, atomRank: 2)
!599 = !DILocation(line: 768, column: 47, scope: !504, atomGroup: 263, atomRank: 1)
!600 = !DILocation(line: 769, column: 21, scope: !504, atomGroup: 264, atomRank: 1)
!601 = !DILocation(line: 769, column: 38, scope: !504, atomGroup: 265, atomRank: 1)
!602 = !DILocation(line: 769, column: 55, scope: !504, atomGroup: 266, atomRank: 1)
!603 = !DILocation(line: 769, column: 72, scope: !504, atomGroup: 267, atomRank: 1)
!604 = !DILocation(line: 772, column: 18, scope: !605)
!605 = distinct !DILexicalBlock(scope: !476, file: !57, line: 772, column: 9)
!606 = !DILocation(line: 772, column: 24, scope: !605, atomGroup: 17, atomRank: 2)
!607 = !DILocation(line: 772, column: 24, scope: !605, atomGroup: 17, atomRank: 1)
!608 = !DILocation(line: 774, column: 40, scope: !609)
!609 = distinct !DILexicalBlock(scope: !610, file: !57, line: 773, column: 19)
!610 = distinct !DILexicalBlock(scope: !605, file: !57, line: 772, column: 30)
!611 = !DILocation(line: 774, column: 33, scope: !609)
!612 = !DILocation(line: 774, column: 13, scope: !609)
!613 = !DILocation(line: 776, column: 24, scope: !614)
!614 = distinct !DILexicalBlock(scope: !609, file: !57, line: 776, column: 17)
!615 = !DILocation(line: 776, column: 29, scope: !614, atomGroup: 19, atomRank: 2)
!616 = !DILocation(line: 776, column: 29, scope: !614, atomGroup: 19, atomRank: 1)
!617 = !DILocation(line: 777, column: 34, scope: !618, atomGroup: 20, atomRank: 2)
!618 = distinct !DILexicalBlock(scope: !614, file: !57, line: 776, column: 38)
!619 = !DILocation(line: 779, column: 25, scope: !620)
!620 = distinct !DILexicalBlock(scope: !621, file: !57, line: 779, column: 25)
!621 = distinct !DILexicalBlock(scope: !622, file: !57, line: 778, column: 44)
!622 = distinct !DILexicalBlock(scope: !618, file: !57, line: 778, column: 17)
!623 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 24, atomRank: 2)
!624 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 24, atomRank: 1)
!625 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 272, atomRank: 2)
!626 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 272, atomRank: 1)
!627 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 276, atomRank: 2)
!628 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 276, atomRank: 1)
!629 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 280, atomRank: 2)
!630 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 280, atomRank: 1)
!631 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 284, atomRank: 2)
!632 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 284, atomRank: 1)
!633 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 288, atomRank: 2)
!634 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 288, atomRank: 1)
!635 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 292, atomRank: 2)
!636 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 292, atomRank: 1)
!637 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 296, atomRank: 2)
!638 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 296, atomRank: 1)
!639 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 300, atomRank: 2)
!640 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 300, atomRank: 1)
!641 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 304, atomRank: 2)
!642 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 304, atomRank: 1)
!643 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 308, atomRank: 2)
!644 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 308, atomRank: 1)
!645 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 312, atomRank: 2)
!646 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 312, atomRank: 1)
!647 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 316, atomRank: 2)
!648 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 316, atomRank: 1)
!649 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 320, atomRank: 2)
!650 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 320, atomRank: 1)
!651 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 324, atomRank: 2)
!652 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 324, atomRank: 1)
!653 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 328, atomRank: 2)
!654 = !DILocation(line: 779, column: 41, scope: !620, atomGroup: 328, atomRank: 1)
!655 = !DILocation(line: 786, column: 43, scope: !656)
!656 = distinct !DILexicalBlock(scope: !657, file: !57, line: 785, column: 28)
!657 = distinct !DILexicalBlock(scope: !609, file: !57, line: 785, column: 17)
!658 = !DILocation(line: 786, column: 25, scope: !656, atomGroup: 30, atomRank: 2)
!659 = !DILocation(line: 787, column: 23, scope: !656)
!660 = !DILocation(line: 787, column: 28, scope: !656, atomGroup: 31, atomRank: 1)
!661 = !DILocation(line: 788, column: 29, scope: !656, atomGroup: 32, atomRank: 3)
!662 = !DILocation(line: 788, column: 22, scope: !656, atomGroup: 32, atomRank: 2)
!663 = !DILocation(line: 789, column: 17, scope: !656)
!664 = !DILocation(line: 789, column: 30, scope: !656, atomGroup: 33, atomRank: 1)
!665 = !DILocation(line: 790, column: 23, scope: !656)
!666 = !DILocation(line: 790, column: 28, scope: !656, atomGroup: 34, atomRank: 1)
!667 = !DILocation(line: 791, column: 32, scope: !656, atomGroup: 35, atomRank: 2)
!668 = !DILocation(line: 791, column: 23, scope: !656)
!669 = !DILocation(line: 791, column: 30, scope: !656, atomGroup: 35, atomRank: 1)
!670 = !DILocation(line: 792, column: 27, scope: !671, atomGroup: 36, atomRank: 2)
!671 = distinct !DILexicalBlock(scope: !656, file: !57, line: 792, column: 21)
!672 = !DILocation(line: 792, column: 27, scope: !671, atomGroup: 36, atomRank: 1)
!673 = !DILocation(line: 793, column: 36, scope: !674)
!674 = distinct !DILexicalBlock(scope: !671, file: !57, line: 792, column: 32)
!675 = !DILocation(line: 793, column: 36, scope: !674, atomGroup: 37, atomRank: 2)
!676 = !DILocation(line: 794, column: 17, scope: !674)
!677 = !DILocation(line: 0, scope: !671)
!678 = !DILocation(line: 797, column: 28, scope: !656, atomGroup: 39, atomRank: 2)
!679 = !DILocation(line: 797, column: 28, scope: !656, atomGroup: 39, atomRank: 1)
!680 = !DILocation(line: 798, column: 22, scope: !656, atomGroup: 40, atomRank: 2)
!681 = !DILocation(line: 799, column: 28, scope: !682)
!682 = distinct !DILexicalBlock(scope: !656, file: !57, line: 799, column: 21)
!683 = !DILocation(line: 799, column: 32, scope: !682, atomGroup: 41, atomRank: 2)
!684 = !DILocation(line: 799, column: 32, scope: !682, atomGroup: 41, atomRank: 1)
!685 = !DILocation(line: 799, column: 21, scope: !682)
!686 = !DILocation(line: 800, column: 27, scope: !687, atomGroup: 42, atomRank: 2)
!687 = distinct !DILexicalBlock(scope: !682, file: !57, line: 799, column: 38)
!688 = !DILocation(line: 801, column: 31, scope: !689, atomGroup: 43, atomRank: 1)
!689 = distinct !DILexicalBlock(scope: !687, file: !57, line: 801, column: 25)
!690 = !DILocation(line: 804, column: 17, scope: !687)
!691 = !DILocation(line: 806, column: 24, scope: !692)
!692 = distinct !DILexicalBlock(scope: !609, file: !57, line: 806, column: 17)
!693 = !DILocation(line: 806, column: 29, scope: !692, atomGroup: 45, atomRank: 2)
!694 = !DILocation(line: 806, column: 29, scope: !692, atomGroup: 45, atomRank: 1)
!695 = !DILocation(line: 809, column: 88, scope: !609)
!696 = !DILocation(line: 809, column: 79, scope: !609, atomGroup: 47, atomRank: 2)
!697 = !DILocation(line: 773, column: 9, scope: !610)
!698 = distinct !{!698, !697, !699}
!699 = !DILocation(line: 810, column: 9, scope: !610)
!700 = !DILocation(line: 812, column: 1, scope: !476)
!701 = !DILocation(line: 812, column: 1, scope: !476, atomGroup: 48, atomRank: 1)
!702 = distinct !DISubprogram(name: "BObjChainB_Build", scope: !57, file: !57, line: 360, type: !58, scopeLine: 360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !703, keyInstructions: true)
!703 = !{!704, !705, !707, !709, !711, !713, !714, !715, !716, !717, !718, !719, !720}
!704 = !DILocalVariable(name: "obj", arg: 1, scope: !702, file: !57, line: 360, type: !60)
!705 = !DILocalVariable(name: "stack", scope: !702, file: !57, line: 361, type: !706)
!706 = !DICompositeType(tag: DW_TAG_array_type, baseType: !481, size: 256, elements: !132)
!707 = !DILocalVariable(name: "ids", scope: !702, file: !57, line: 362, type: !708)
!708 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 1024, elements: !97)
!709 = !DILocalVariable(name: "p", scope: !702, file: !57, line: 363, type: !710)
!710 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!711 = !DILocalVariable(name: "work", scope: !702, file: !57, line: 364, type: !712)
!712 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !307, size: 32)
!713 = !DILocalVariable(name: "link", scope: !702, file: !57, line: 365, type: !481)
!714 = !DILocalVariable(name: "bound", scope: !702, file: !57, line: 366, type: !25)
!715 = !DILocalVariable(name: "param", scope: !702, file: !57, line: 367, type: !189)
!716 = !DILocalVariable(name: "depth", scope: !702, file: !57, line: 368, type: !31)
!717 = !DILocalVariable(name: "level", scope: !702, file: !57, line: 369, type: !31)
!718 = !DILocalVariable(name: "slot", scope: !702, file: !57, line: 370, type: !31)
!719 = !DILocalVariable(name: "i", scope: !702, file: !57, line: 371, type: !31)
!720 = !DILocalVariable(name: "q", scope: !721, file: !57, line: 380, type: !3)
!721 = distinct !DILexicalBlock(scope: !702, file: !57, line: 378, column: 5)
!722 = distinct !DIAssignID()
!723 = !DILocation(line: 0, scope: !702)
!724 = distinct !DIAssignID()
!725 = !DILocation(line: 361, column: 5, scope: !702)
!726 = !DILocation(line: 362, column: 5, scope: !702)
!727 = !DILocation(line: 375, column: 18, scope: !702, atomGroup: 3, atomRank: 3)
!728 = !DILocation(line: 375, column: 12, scope: !702, atomGroup: 3, atomRank: 2)
!729 = !DILocation(line: 376, column: 22, scope: !702)
!730 = !DILocation(line: 376, column: 22, scope: !702, atomGroup: 4, atomRank: 2)
!731 = !DILocation(line: 377, column: 11, scope: !702)
!732 = !DILocation(line: 377, column: 17, scope: !702, atomGroup: 5, atomRank: 1)
!733 = !DILocation(line: 380, column: 57, scope: !721, atomGroup: 6, atomRank: 3)
!734 = !DILocation(line: 380, column: 35, scope: !721, atomGroup: 6, atomRank: 2)
!735 = !DILocation(line: 0, scope: !721)
!736 = !DILocation(line: 383, column: 13, scope: !737)
!737 = distinct !DILexicalBlock(scope: !738, file: !57, line: 382, column: 41)
!738 = distinct !DILexicalBlock(scope: !721, file: !57, line: 382, column: 9)
!739 = !DILocation(line: 383, column: 47, scope: !737, atomGroup: 10, atomRank: 1)
!740 = !DILocation(line: 384, column: 16, scope: !737)
!741 = !DILocation(line: 384, column: 26, scope: !737, atomGroup: 11, atomRank: 1)
!742 = !DILocation(line: 384, column: 46, scope: !737)
!743 = !DILocation(line: 384, column: 48, scope: !737, atomGroup: 12, atomRank: 1)
!744 = !DILocation(line: 384, column: 68, scope: !737)
!745 = !DILocation(line: 384, column: 70, scope: !737, atomGroup: 13, atomRank: 1)
!746 = !DILocation(line: 384, column: 90, scope: !737)
!747 = !DILocation(line: 384, column: 92, scope: !737, atomGroup: 14, atomRank: 1)
!748 = !DILocation(line: 385, column: 25, scope: !737, atomGroup: 15, atomRank: 1)
!749 = !DILocation(line: 385, column: 44, scope: !737)
!750 = !DILocation(line: 385, column: 46, scope: !737, atomGroup: 16, atomRank: 1)
!751 = !DILocation(line: 385, column: 65, scope: !737)
!752 = !DILocation(line: 385, column: 67, scope: !737, atomGroup: 17, atomRank: 1)
!753 = !DILocation(line: 385, column: 86, scope: !737)
!754 = !DILocation(line: 385, column: 88, scope: !737, atomGroup: 18, atomRank: 1)
!755 = !DILocation(line: 382, column: 35, scope: !738, atomGroup: 20, atomRank: 2)
!756 = !DILocation(line: 383, column: 47, scope: !737, atomGroup: 337, atomRank: 1)
!757 = !DILocation(line: 384, column: 26, scope: !737, atomGroup: 338, atomRank: 1)
!758 = !DILocation(line: 384, column: 48, scope: !737, atomGroup: 339, atomRank: 1)
!759 = !DILocation(line: 384, column: 70, scope: !737, atomGroup: 340, atomRank: 1)
!760 = !DILocation(line: 384, column: 92, scope: !737, atomGroup: 341, atomRank: 1)
!761 = !DILocation(line: 385, column: 25, scope: !737, atomGroup: 342, atomRank: 1)
!762 = !DILocation(line: 385, column: 46, scope: !737, atomGroup: 343, atomRank: 1)
!763 = !DILocation(line: 385, column: 67, scope: !737, atomGroup: 344, atomRank: 1)
!764 = !DILocation(line: 385, column: 88, scope: !737, atomGroup: 345, atomRank: 1)
!765 = !DILocation(line: 382, column: 35, scope: !738, atomGroup: 347, atomRank: 2)
!766 = !DILocation(line: 383, column: 47, scope: !737, atomGroup: 350, atomRank: 1)
!767 = !DILocation(line: 384, column: 26, scope: !737, atomGroup: 351, atomRank: 1)
!768 = !DILocation(line: 384, column: 48, scope: !737, atomGroup: 352, atomRank: 1)
!769 = !DILocation(line: 384, column: 70, scope: !737, atomGroup: 353, atomRank: 1)
!770 = !DILocation(line: 384, column: 92, scope: !737, atomGroup: 354, atomRank: 1)
!771 = !DILocation(line: 385, column: 25, scope: !737, atomGroup: 355, atomRank: 1)
!772 = !DILocation(line: 385, column: 46, scope: !737, atomGroup: 356, atomRank: 1)
!773 = !DILocation(line: 385, column: 67, scope: !737, atomGroup: 357, atomRank: 1)
!774 = !DILocation(line: 385, column: 88, scope: !737, atomGroup: 358, atomRank: 1)
!775 = !DILocation(line: 382, column: 35, scope: !738, atomGroup: 360, atomRank: 2)
!776 = !DILocation(line: 383, column: 47, scope: !737, atomGroup: 363, atomRank: 1)
!777 = !DILocation(line: 384, column: 26, scope: !737, atomGroup: 364, atomRank: 1)
!778 = !DILocation(line: 384, column: 48, scope: !737, atomGroup: 365, atomRank: 1)
!779 = !DILocation(line: 384, column: 70, scope: !737, atomGroup: 366, atomRank: 1)
!780 = !DILocation(line: 384, column: 92, scope: !737, atomGroup: 367, atomRank: 1)
!781 = !DILocation(line: 385, column: 25, scope: !737, atomGroup: 368, atomRank: 1)
!782 = !DILocation(line: 385, column: 46, scope: !737, atomGroup: 369, atomRank: 1)
!783 = !DILocation(line: 385, column: 67, scope: !737, atomGroup: 370, atomRank: 1)
!784 = !DILocation(line: 385, column: 88, scope: !737, atomGroup: 371, atomRank: 1)
!785 = !DILocation(line: 382, column: 35, scope: !738, atomGroup: 373, atomRank: 2)
!786 = !DILocation(line: 383, column: 47, scope: !737, atomGroup: 376, atomRank: 1)
!787 = !DILocation(line: 384, column: 26, scope: !737, atomGroup: 377, atomRank: 1)
!788 = !DILocation(line: 384, column: 48, scope: !737, atomGroup: 378, atomRank: 1)
!789 = !DILocation(line: 384, column: 70, scope: !737, atomGroup: 379, atomRank: 1)
!790 = !DILocation(line: 384, column: 92, scope: !737, atomGroup: 380, atomRank: 1)
!791 = !DILocation(line: 385, column: 25, scope: !737, atomGroup: 381, atomRank: 1)
!792 = !DILocation(line: 385, column: 46, scope: !737, atomGroup: 382, atomRank: 1)
!793 = !DILocation(line: 385, column: 67, scope: !737, atomGroup: 383, atomRank: 1)
!794 = !DILocation(line: 385, column: 88, scope: !737, atomGroup: 384, atomRank: 1)
!795 = !DILocation(line: 382, column: 35, scope: !738, atomGroup: 386, atomRank: 2)
!796 = !DILocation(line: 383, column: 47, scope: !737, atomGroup: 389, atomRank: 1)
!797 = !DILocation(line: 384, column: 26, scope: !737, atomGroup: 390, atomRank: 1)
!798 = !DILocation(line: 384, column: 48, scope: !737, atomGroup: 391, atomRank: 1)
!799 = !DILocation(line: 384, column: 70, scope: !737, atomGroup: 392, atomRank: 1)
!800 = !DILocation(line: 384, column: 92, scope: !737, atomGroup: 393, atomRank: 1)
!801 = !DILocation(line: 385, column: 25, scope: !737, atomGroup: 394, atomRank: 1)
!802 = !DILocation(line: 385, column: 46, scope: !737, atomGroup: 395, atomRank: 1)
!803 = !DILocation(line: 385, column: 67, scope: !737, atomGroup: 396, atomRank: 1)
!804 = !DILocation(line: 385, column: 88, scope: !737, atomGroup: 397, atomRank: 1)
!805 = !DILocation(line: 382, column: 35, scope: !738, atomGroup: 399, atomRank: 2)
!806 = !DILocation(line: 383, column: 47, scope: !737, atomGroup: 402, atomRank: 1)
!807 = !DILocation(line: 384, column: 26, scope: !737, atomGroup: 403, atomRank: 1)
!808 = !DILocation(line: 384, column: 48, scope: !737, atomGroup: 404, atomRank: 1)
!809 = !DILocation(line: 384, column: 70, scope: !737, atomGroup: 405, atomRank: 1)
!810 = !DILocation(line: 384, column: 92, scope: !737, atomGroup: 406, atomRank: 1)
!811 = !DILocation(line: 385, column: 25, scope: !737, atomGroup: 407, atomRank: 1)
!812 = !DILocation(line: 385, column: 46, scope: !737, atomGroup: 408, atomRank: 1)
!813 = !DILocation(line: 385, column: 67, scope: !737, atomGroup: 409, atomRank: 1)
!814 = !DILocation(line: 385, column: 88, scope: !737, atomGroup: 410, atomRank: 1)
!815 = !DILocation(line: 382, column: 35, scope: !738, atomGroup: 412, atomRank: 2)
!816 = !DILocation(line: 383, column: 47, scope: !737, atomGroup: 415, atomRank: 1)
!817 = !DILocation(line: 384, column: 26, scope: !737, atomGroup: 416, atomRank: 1)
!818 = !DILocation(line: 384, column: 48, scope: !737, atomGroup: 417, atomRank: 1)
!819 = !DILocation(line: 384, column: 70, scope: !737, atomGroup: 418, atomRank: 1)
!820 = !DILocation(line: 384, column: 92, scope: !737, atomGroup: 419, atomRank: 1)
!821 = !DILocation(line: 385, column: 25, scope: !737, atomGroup: 420, atomRank: 1)
!822 = !DILocation(line: 385, column: 46, scope: !737, atomGroup: 421, atomRank: 1)
!823 = !DILocation(line: 385, column: 67, scope: !737, atomGroup: 422, atomRank: 1)
!824 = !DILocation(line: 385, column: 88, scope: !737, atomGroup: 423, atomRank: 1)
!825 = !DILocation(line: 388, column: 18, scope: !826)
!826 = distinct !DILexicalBlock(scope: !702, file: !57, line: 388, column: 9)
!827 = !DILocation(line: 388, column: 24, scope: !826, atomGroup: 22, atomRank: 2)
!828 = !DILocation(line: 388, column: 24, scope: !826, atomGroup: 22, atomRank: 1)
!829 = !DILocation(line: 389, column: 13, scope: !830, atomGroup: 23, atomRank: 2)
!830 = distinct !DILexicalBlock(scope: !826, file: !57, line: 388, column: 30)
!831 = !DILocation(line: 390, column: 14, scope: !830, atomGroup: 24, atomRank: 1)
!832 = !DILocation(line: 391, column: 9, scope: !830)
!833 = !DILocation(line: 392, column: 40, scope: !834)
!834 = distinct !DILexicalBlock(scope: !830, file: !57, line: 391, column: 19)
!835 = !DILocation(line: 392, column: 33, scope: !834)
!836 = !DILocation(line: 392, column: 13, scope: !834)
!837 = !DILocation(line: 393, column: 18, scope: !834, atomGroup: 25, atomRank: 2)
!838 = !DILocation(line: 394, column: 33, scope: !834, atomGroup: 26, atomRank: 3)
!839 = !DILocation(line: 394, column: 26, scope: !834, atomGroup: 26, atomRank: 2)
!840 = !DILocation(line: 394, column: 13, scope: !834)
!841 = !DILocation(line: 394, column: 24, scope: !834, atomGroup: 26, atomRank: 1)
!842 = !DILocation(line: 396, column: 28, scope: !843, atomGroup: 28, atomRank: 2)
!843 = distinct !DILexicalBlock(scope: !834, file: !57, line: 396, column: 17)
!844 = !DILocation(line: 396, column: 28, scope: !843, atomGroup: 28, atomRank: 1)
!845 = !DILocation(line: 397, column: 34, scope: !846, atomGroup: 29, atomRank: 2)
!846 = distinct !DILexicalBlock(scope: !843, file: !57, line: 396, column: 37)
!847 = !DILocation(line: 399, column: 25, scope: !848)
!848 = distinct !DILexicalBlock(scope: !849, file: !57, line: 399, column: 25)
!849 = distinct !DILexicalBlock(scope: !850, file: !57, line: 398, column: 41)
!850 = distinct !DILexicalBlock(scope: !846, file: !57, line: 398, column: 17)
!851 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 33, atomRank: 2)
!852 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 33, atomRank: 1)
!853 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 428, atomRank: 2)
!854 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 428, atomRank: 1)
!855 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 432, atomRank: 2)
!856 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 432, atomRank: 1)
!857 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 436, atomRank: 2)
!858 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 436, atomRank: 1)
!859 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 440, atomRank: 2)
!860 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 440, atomRank: 1)
!861 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 444, atomRank: 2)
!862 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 444, atomRank: 1)
!863 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 448, atomRank: 2)
!864 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 448, atomRank: 1)
!865 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 452, atomRank: 2)
!866 = !DILocation(line: 399, column: 41, scope: !848, atomGroup: 452, atomRank: 1)
!867 = !DILocation(line: 406, column: 43, scope: !868)
!868 = distinct !DILexicalBlock(scope: !869, file: !57, line: 405, column: 28)
!869 = distinct !DILexicalBlock(scope: !834, file: !57, line: 405, column: 17)
!870 = !DILocation(line: 406, column: 25, scope: !868, atomGroup: 39, atomRank: 2)
!871 = !DILocation(line: 407, column: 23, scope: !868)
!872 = !DILocation(line: 407, column: 28, scope: !868, atomGroup: 40, atomRank: 1)
!873 = !DILocation(line: 408, column: 30, scope: !868, atomGroup: 41, atomRank: 2)
!874 = !DILocation(line: 408, column: 23, scope: !868)
!875 = !DILocation(line: 408, column: 28, scope: !868, atomGroup: 41, atomRank: 1)
!876 = !DILocation(line: 409, column: 32, scope: !868)
!877 = !DILocation(line: 409, column: 32, scope: !868, atomGroup: 42, atomRank: 3)
!878 = !DILocation(line: 409, column: 32, scope: !868, atomGroup: 42, atomRank: 2)
!879 = !DILocation(line: 409, column: 23, scope: !868)
!880 = !DILocation(line: 409, column: 30, scope: !868, atomGroup: 42, atomRank: 1)
!881 = !DILocation(line: 410, column: 17, scope: !868)
!882 = !DILocation(line: 410, column: 30, scope: !868, atomGroup: 43, atomRank: 1)
!883 = !DILocation(line: 411, column: 32, scope: !868, atomGroup: 44, atomRank: 2)
!884 = !DILocation(line: 411, column: 23, scope: !868)
!885 = !DILocation(line: 411, column: 30, scope: !868, atomGroup: 44, atomRank: 1)
!886 = !DILocation(line: 412, column: 27, scope: !887, atomGroup: 45, atomRank: 2)
!887 = distinct !DILexicalBlock(scope: !868, file: !57, line: 412, column: 21)
!888 = !DILocation(line: 412, column: 27, scope: !887, atomGroup: 45, atomRank: 1)
!889 = !DILocation(line: 413, column: 36, scope: !890)
!890 = distinct !DILexicalBlock(scope: !887, file: !57, line: 412, column: 32)
!891 = !DILocation(line: 413, column: 36, scope: !890, atomGroup: 46, atomRank: 2)
!892 = !DILocation(line: 414, column: 17, scope: !890)
!893 = !DILocation(line: 0, scope: !887)
!894 = !DILocation(line: 417, column: 28, scope: !868, atomGroup: 48, atomRank: 2)
!895 = !DILocation(line: 417, column: 28, scope: !868, atomGroup: 48, atomRank: 1)
!896 = !DILocation(line: 418, column: 22, scope: !868, atomGroup: 49, atomRank: 2)
!897 = !DILocation(line: 419, column: 28, scope: !898)
!898 = distinct !DILexicalBlock(scope: !868, file: !57, line: 419, column: 21)
!899 = !DILocation(line: 419, column: 32, scope: !898, atomGroup: 50, atomRank: 2)
!900 = !DILocation(line: 419, column: 32, scope: !898, atomGroup: 50, atomRank: 1)
!901 = !DILocation(line: 419, column: 21, scope: !898)
!902 = !DILocation(line: 420, column: 27, scope: !903, atomGroup: 51, atomRank: 2)
!903 = distinct !DILexicalBlock(scope: !898, file: !57, line: 419, column: 38)
!904 = !DILocation(line: 421, column: 31, scope: !905, atomGroup: 52, atomRank: 1)
!905 = distinct !DILexicalBlock(scope: !903, file: !57, line: 421, column: 25)
!906 = !DILocation(line: 424, column: 17, scope: !903)
!907 = !DILocation(line: 429, column: 24, scope: !908)
!908 = distinct !DILexicalBlock(scope: !834, file: !57, line: 429, column: 17)
!909 = !DILocation(line: 429, column: 29, scope: !908, atomGroup: 56, atomRank: 2)
!910 = !DILocation(line: 429, column: 29, scope: !908, atomGroup: 56, atomRank: 1)
!911 = !DILocation(line: 426, column: 24, scope: !912)
!912 = distinct !DILexicalBlock(scope: !834, file: !57, line: 426, column: 17)
!913 = !DILocation(line: 426, column: 28, scope: !912, atomGroup: 54, atomRank: 1)
!914 = !DILocation(line: 432, column: 88, scope: !834)
!915 = !DILocation(line: 432, column: 79, scope: !834, atomGroup: 58, atomRank: 2)
!916 = distinct !{!916, !832, !917}
!917 = !DILocation(line: 433, column: 9, scope: !830)
!918 = !DILocation(line: 435, column: 1, scope: !702)
!919 = !DILocation(line: 435, column: 1, scope: !702, atomGroup: 59, atomRank: 1)
!920 = distinct !DISubprogram(name: "BtlObj_UpdateChains", scope: !57, file: !57, line: 116, type: !58, scopeLine: 116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !921, keyInstructions: true)
!921 = !{!922}
!922 = !DILocalVariable(name: "obj", arg: 1, scope: !920, file: !57, line: 116, type: !60)
!923 = !DILocation(line: 0, scope: !920)
!924 = !DILocation(line: 117, column: 5, scope: !920)
!925 = !DILocation(line: 118, column: 5, scope: !920)
!926 = !DILocation(line: 0, scope: !56, inlinedAt: !927)
!927 = distinct !DILocation(line: 119, column: 5, scope: !920)
!928 = !DILocation(line: 58, column: 14, scope: !358, inlinedAt: !927)
!929 = !DILocation(line: 58, column: 21, scope: !358, inlinedAt: !927, atomGroup: 1, atomRank: 2)
!930 = !DILocation(line: 58, column: 21, scope: !358, inlinedAt: !927, atomGroup: 1, atomRank: 1)
!931 = !DILocation(line: 59, column: 21, scope: !362, inlinedAt: !927, atomGroup: 2, atomRank: 1)
!932 = !DILocation(line: 60, column: 5, scope: !362, inlinedAt: !927)
!933 = !DILocation(line: 62, column: 26, scope: !365, inlinedAt: !927)
!934 = !DILocation(line: 62, column: 9, scope: !365, inlinedAt: !927)
!935 = !DILocation(line: 63, column: 14, scope: !365, inlinedAt: !927)
!936 = !DILocation(line: 63, column: 19, scope: !365, inlinedAt: !927)
!937 = !DILocation(line: 63, column: 19, scope: !365, inlinedAt: !927, atomGroup: 4, atomRank: 2)
!938 = !DILocation(line: 63, column: 19, scope: !365, inlinedAt: !927, atomGroup: 4, atomRank: 1)
!939 = !DILocation(line: 120, column: 1, scope: !920, atomGroup: 1, atomRank: 1)
!940 = distinct !DISubprogram(name: "BObjChainA_StepAll", scope: !57, file: !57, line: 815, type: !58, scopeLine: 815, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !941, keyInstructions: true)
!941 = !{!942, !943, !945, !946, !947, !948, !949}
!942 = !DILocalVariable(name: "obj", arg: 1, scope: !940, file: !57, line: 815, type: !60)
!943 = !DILocalVariable(name: "frames", scope: !940, file: !57, line: 816, type: !944)
!944 = !DICompositeType(tag: DW_TAG_array_type, baseType: !235, size: 8192, elements: !67)
!945 = !DILocalVariable(name: "node", scope: !940, file: !57, line: 817, type: !266)
!946 = !DILocalVariable(name: "i", scope: !940, file: !57, line: 818, type: !31)
!947 = !DILocalVariable(name: "slot", scope: !940, file: !57, line: 819, type: !22)
!948 = !DILocalVariable(name: "depth", scope: !940, file: !57, line: 820, type: !22)
!949 = !DILocalVariable(name: "id", scope: !940, file: !57, line: 821, type: !22)
!950 = distinct !DIAssignID()
!951 = !DILocation(line: 0, scope: !940)
!952 = !DILocation(line: 816, column: 5, scope: !940)
!953 = !DILocation(line: 823, column: 33, scope: !954)
!954 = distinct !DILexicalBlock(scope: !940, file: !57, line: 823, column: 5)
!955 = !DILocation(line: 823, column: 19, scope: !954, atomGroup: 456, atomRank: 1)
!956 = !DILocation(line: 823, column: 5, scope: !940, atomGroup: 457, atomRank: 1)
!957 = !DILocation(line: 824, column: 16, scope: !958)
!958 = distinct !DILexicalBlock(scope: !954, file: !57, line: 823, column: 45)
!959 = !DILocation(line: 824, column: 37, scope: !958)
!960 = !DILocation(line: 824, column: 37, scope: !958, atomGroup: 4, atomRank: 2)
!961 = !DILocation(line: 825, column: 38, scope: !958)
!962 = !DILocation(line: 825, column: 38, scope: !958, atomGroup: 5, atomRank: 2)
!963 = !DILocation(line: 826, column: 35, scope: !958)
!964 = !DILocation(line: 826, column: 35, scope: !958, atomGroup: 6, atomRank: 2)
!965 = !DILocation(line: 827, column: 18, scope: !966, atomGroup: 7, atomRank: 2)
!966 = distinct !DILexicalBlock(scope: !958, file: !57, line: 827, column: 13)
!967 = !DILocation(line: 827, column: 18, scope: !966, atomGroup: 7, atomRank: 1)
!968 = !DILocation(line: 828, column: 23, scope: !969, atomGroup: 8, atomRank: 2)
!969 = distinct !DILexicalBlock(scope: !970, file: !57, line: 828, column: 17)
!970 = distinct !DILexicalBlock(scope: !966, file: !57, line: 827, column: 24)
!971 = !DILocation(line: 828, column: 23, scope: !969, atomGroup: 8, atomRank: 1)
!972 = !DILocation(line: 829, column: 44, scope: !973)
!973 = distinct !DILexicalBlock(scope: !969, file: !57, line: 828, column: 29)
!974 = !DILocation(line: 829, column: 24, scope: !973, atomGroup: 9, atomRank: 3)
!975 = !DILocation(line: 829, column: 24, scope: !973, atomGroup: 9, atomRank: 2)
!976 = !DILocation(line: 830, column: 26, scope: !977, atomGroup: 10, atomRank: 2)
!977 = distinct !DILexicalBlock(scope: !973, file: !57, line: 830, column: 21)
!978 = !DILocation(line: 830, column: 26, scope: !977, atomGroup: 10, atomRank: 1)
!979 = !DILocation(line: 831, column: 72, scope: !980)
!980 = distinct !DILexicalBlock(scope: !977, file: !57, line: 830, column: 32)
!981 = !DILocation(line: 831, column: 65, scope: !980)
!982 = !DILocation(line: 831, column: 21, scope: !980)
!983 = !DILocation(line: 832, column: 17, scope: !980)
!984 = !DILocation(line: 828, column: 17, scope: !969)
!985 = !DILocation(line: 834, column: 75, scope: !986)
!986 = distinct !DILexicalBlock(scope: !969, file: !57, line: 833, column: 20)
!987 = !DILocation(line: 834, column: 62, scope: !986)
!988 = !DILocation(line: 834, column: 82, scope: !986)
!989 = !DILocation(line: 834, column: 17, scope: !986)
!990 = !DILocation(line: 823, column: 41, scope: !954, atomGroup: 11, atomRank: 2)
!991 = !DILocation(line: 823, column: 19, scope: !954, atomGroup: 2, atomRank: 1)
!992 = !DILocation(line: 823, column: 5, scope: !940, atomGroup: 3, atomRank: 1)
!993 = distinct !{!993, !994, !995}
!994 = !DILocation(line: 823, column: 5, scope: !940)
!995 = !DILocation(line: 837, column: 5, scope: !940)
!996 = !DILocation(line: 838, column: 1, scope: !940)
!997 = !DILocation(line: 838, column: 1, scope: !940, atomGroup: 13, atomRank: 1)
!998 = distinct !DISubprogram(name: "BObjChainB_StepAll", scope: !57, file: !57, line: 438, type: !58, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !999, keyInstructions: true)
!999 = !{!1000, !1001, !1003, !1004, !1005, !1006, !1007}
!1000 = !DILocalVariable(name: "obj", arg: 1, scope: !998, file: !57, line: 438, type: !60)
!1001 = !DILocalVariable(name: "frames", scope: !998, file: !57, line: 439, type: !1002)
!1002 = !DICompositeType(tag: DW_TAG_array_type, baseType: !235, size: 4096, elements: !132)
!1003 = !DILocalVariable(name: "node", scope: !998, file: !57, line: 440, type: !266)
!1004 = !DILocalVariable(name: "i", scope: !998, file: !57, line: 441, type: !31)
!1005 = !DILocalVariable(name: "slot", scope: !998, file: !57, line: 442, type: !22)
!1006 = !DILocalVariable(name: "depth", scope: !998, file: !57, line: 443, type: !22)
!1007 = !DILocalVariable(name: "id", scope: !998, file: !57, line: 444, type: !22)
!1008 = distinct !DIAssignID()
!1009 = !DILocation(line: 0, scope: !998)
!1010 = !DILocation(line: 439, column: 5, scope: !998)
!1011 = !DILocation(line: 446, column: 33, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !998, file: !57, line: 446, column: 5)
!1013 = !DILocation(line: 446, column: 19, scope: !1012, atomGroup: 462, atomRank: 1)
!1014 = !DILocation(line: 446, column: 5, scope: !998, atomGroup: 463, atomRank: 1)
!1015 = !DILocation(line: 447, column: 16, scope: !1016)
!1016 = distinct !DILexicalBlock(scope: !1012, file: !57, line: 446, column: 45)
!1017 = !DILocation(line: 447, column: 37, scope: !1016)
!1018 = !DILocation(line: 447, column: 37, scope: !1016, atomGroup: 4, atomRank: 2)
!1019 = !DILocation(line: 448, column: 38, scope: !1016)
!1020 = !DILocation(line: 448, column: 38, scope: !1016, atomGroup: 5, atomRank: 2)
!1021 = !DILocation(line: 449, column: 35, scope: !1016)
!1022 = !DILocation(line: 449, column: 35, scope: !1016, atomGroup: 6, atomRank: 2)
!1023 = !DILocation(line: 450, column: 18, scope: !1024, atomGroup: 7, atomRank: 2)
!1024 = distinct !DILexicalBlock(scope: !1016, file: !57, line: 450, column: 13)
!1025 = !DILocation(line: 450, column: 18, scope: !1024, atomGroup: 7, atomRank: 1)
!1026 = !DILocation(line: 451, column: 23, scope: !1027, atomGroup: 8, atomRank: 2)
!1027 = distinct !DILexicalBlock(scope: !1028, file: !57, line: 451, column: 17)
!1028 = distinct !DILexicalBlock(scope: !1024, file: !57, line: 450, column: 24)
!1029 = !DILocation(line: 451, column: 23, scope: !1027, atomGroup: 8, atomRank: 1)
!1030 = !DILocation(line: 452, column: 44, scope: !1031)
!1031 = distinct !DILexicalBlock(scope: !1027, file: !57, line: 451, column: 29)
!1032 = !DILocation(line: 452, column: 24, scope: !1031, atomGroup: 9, atomRank: 3)
!1033 = !DILocation(line: 452, column: 24, scope: !1031, atomGroup: 9, atomRank: 2)
!1034 = !DILocation(line: 453, column: 26, scope: !1035, atomGroup: 10, atomRank: 2)
!1035 = distinct !DILexicalBlock(scope: !1031, file: !57, line: 453, column: 21)
!1036 = !DILocation(line: 453, column: 26, scope: !1035, atomGroup: 10, atomRank: 1)
!1037 = !DILocation(line: 454, column: 72, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !1035, file: !57, line: 453, column: 32)
!1039 = !DILocation(line: 454, column: 65, scope: !1038)
!1040 = !DILocation(line: 454, column: 21, scope: !1038)
!1041 = !DILocation(line: 455, column: 17, scope: !1038)
!1042 = !DILocation(line: 451, column: 17, scope: !1027)
!1043 = !DILocation(line: 457, column: 75, scope: !1044)
!1044 = distinct !DILexicalBlock(scope: !1027, file: !57, line: 456, column: 20)
!1045 = !DILocation(line: 457, column: 62, scope: !1044)
!1046 = !DILocation(line: 457, column: 82, scope: !1044)
!1047 = !DILocation(line: 457, column: 17, scope: !1044)
!1048 = !DILocation(line: 446, column: 41, scope: !1012, atomGroup: 11, atomRank: 2)
!1049 = !DILocation(line: 446, column: 19, scope: !1012, atomGroup: 2, atomRank: 1)
!1050 = !DILocation(line: 446, column: 5, scope: !998, atomGroup: 3, atomRank: 1)
!1051 = distinct !{!1051, !1052, !1053}
!1052 = !DILocation(line: 446, column: 5, scope: !998)
!1053 = !DILocation(line: 460, column: 5, scope: !998)
!1054 = !DILocation(line: 461, column: 1, scope: !998)
!1055 = !DILocation(line: 461, column: 1, scope: !998, atomGroup: 13, atomRank: 1)
!1056 = distinct !DISubprogram(name: "BtlObj_ChaosRand", scope: !57, file: !57, line: 123, type: !1057, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1059, keyInstructions: true)
!1057 = !DISubroutineType(types: !1058)
!1058 = !{!196, !60}
!1059 = !{!1060}
!1060 = !DILocalVariable(name: "obj", arg: 1, scope: !1056, file: !57, line: 123, type: !60)
!1061 = !DILocation(line: 0, scope: !1056)
!1062 = !DILocation(line: 124, column: 14, scope: !1063)
!1063 = distinct !DILexicalBlock(scope: !1056, file: !57, line: 124, column: 9)
!1064 = !DILocation(line: 124, column: 20, scope: !1063, atomGroup: 1, atomRank: 2)
!1065 = !DILocation(line: 124, column: 20, scope: !1063, atomGroup: 1, atomRank: 1)
!1066 = !DILocation(line: 127, column: 29, scope: !1056)
!1067 = !DILocation(line: 127, column: 62, scope: !1056)
!1068 = !DILocation(line: 127, column: 45, scope: !1056, atomGroup: 3, atomRank: 2)
!1069 = !DILocation(line: 127, column: 16, scope: !1056, atomGroup: 3, atomRank: 1)
!1070 = !DILocation(line: 128, column: 5, scope: !1056, atomGroup: 4, atomRank: 1)
!1071 = distinct !DISubprogram(name: "BObjChainB_WrapAngle", scope: !57, file: !57, line: 132, type: !1072, scopeLine: 132, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1074, keyInstructions: true)
!1072 = !DISubroutineType(types: !1073)
!1073 = !{!196, !196}
!1074 = !{!1075}
!1075 = !DILocalVariable(name: "a", arg: 1, scope: !1071, file: !57, line: 132, type: !196)
!1076 = !DILocation(line: 0, scope: !1071)
!1077 = !DILocation(line: 133, column: 11, scope: !1078, atomGroup: 1, atomRank: 2)
!1078 = distinct !DILexicalBlock(scope: !1071, file: !57, line: 133, column: 9)
!1079 = !DILocation(line: 133, column: 11, scope: !1078, atomGroup: 1, atomRank: 1)
!1080 = !DILocation(line: 136, column: 11, scope: !1081, atomGroup: 3, atomRank: 2)
!1081 = distinct !DILexicalBlock(scope: !1071, file: !57, line: 136, column: 9)
!1082 = !DILocation(line: 136, column: 11, scope: !1081, atomGroup: 3, atomRank: 1)
!1083 = !DILocation(line: 139, column: 5, scope: !1071, atomGroup: 5, atomRank: 1)
!1084 = distinct !DISubprogram(name: "BObjChainB_Step", scope: !57, file: !57, line: 144, type: !1085, scopeLine: 144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1089, keyInstructions: true)
!1085 = !DISubroutineType(types: !1086)
!1086 = !{null, !60, !1087, !1088, !1088}
!1087 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 64)
!1088 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !235, size: 64)
!1089 = !{!1090, !1091, !1092, !1093, !1094, !1095, !1096, !1097, !1098, !1099, !1100, !1101, !1102, !1103, !1104, !1105, !1106, !1107, !1108, !1109, !1113, !1114, !1115, !1116, !1117, !1118, !1119, !1120, !1121, !1122, !1123, !1124, !1125, !1126, !1127, !1128, !1129, !1130, !1131, !1132, !1133, !1134, !1135, !1136, !1137, !1138}
!1090 = !DILocalVariable(name: "obj", arg: 1, scope: !1084, file: !57, line: 144, type: !60)
!1091 = !DILocalVariable(name: "link", arg: 2, scope: !1084, file: !57, line: 144, type: !1087)
!1092 = !DILocalVariable(name: "parent", arg: 3, scope: !1084, file: !57, line: 144, type: !1088)
!1093 = !DILocalVariable(name: "out", arg: 4, scope: !1084, file: !57, line: 144, type: !1088)
!1094 = !DILocalVariable(name: "inv", scope: !1084, file: !57, line: 145, type: !235)
!1095 = !DILocalVariable(name: "pull", scope: !1084, file: !57, line: 146, type: !4)
!1096 = !DILocalVariable(name: "dir", scope: !1084, file: !57, line: 147, type: !4)
!1097 = !DILocalVariable(name: "vel", scope: !1084, file: !57, line: 148, type: !4)
!1098 = !DILocalVariable(name: "force", scope: !1084, file: !57, line: 149, type: !4)
!1099 = !DILocalVariable(name: "tmp", scope: !1084, file: !57, line: 150, type: !4)
!1100 = !DILocalVariable(name: "prev", scope: !1084, file: !57, line: 151, type: !14)
!1101 = !DILocalVariable(name: "rot", scope: !1084, file: !57, line: 152, type: !14)
!1102 = !DILocalVariable(name: "axis", scope: !1084, file: !57, line: 153, type: !4)
!1103 = !DILocalVariable(name: "wind", scope: !1084, file: !57, line: 154, type: !4)
!1104 = !DILocalVariable(name: "side", scope: !1084, file: !57, line: 155, type: !4)
!1105 = !DILocalVariable(name: "q0", scope: !1084, file: !57, line: 156, type: !14)
!1106 = !DILocalVariable(name: "q1", scope: !1084, file: !57, line: 157, type: !14)
!1107 = !DILocalVariable(name: "q2", scope: !1084, file: !57, line: 158, type: !14)
!1108 = !DILocalVariable(name: "q3", scope: !1084, file: !57, line: 159, type: !14)
!1109 = !DILocalVariable(name: "angle", scope: !1084, file: !57, line: 160, type: !1110)
!1110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !196, size: 64, elements: !1111)
!1111 = !{!1112}
!1112 = !DISubrange(count: 2)
!1113 = !DILocalVariable(name: "mtx", scope: !1084, file: !57, line: 161, type: !235)
!1114 = !DILocalVariable(name: "param", scope: !1084, file: !57, line: 162, type: !189)
!1115 = !DILocalVariable(name: "node", scope: !1084, file: !57, line: 163, type: !266)
!1116 = !DILocalVariable(name: "chest", scope: !1084, file: !57, line: 164, type: !266)
!1117 = !DILocalVariable(name: "up", scope: !1084, file: !57, line: 165, type: !481)
!1118 = !DILocalVariable(name: "scale", scope: !1084, file: !57, line: 166, type: !196)
!1119 = !DILocalVariable(name: "mult", scope: !1084, file: !57, line: 167, type: !196)
!1120 = !DILocalVariable(name: "fps", scope: !1084, file: !57, line: 168, type: !196)
!1121 = !DILocalVariable(name: "yawMax", scope: !1084, file: !57, line: 169, type: !196)
!1122 = !DILocalVariable(name: "yawMin", scope: !1084, file: !57, line: 170, type: !196)
!1123 = !DILocalVariable(name: "gravity", scope: !1084, file: !57, line: 171, type: !196)
!1124 = !DILocalVariable(name: "swing", scope: !1084, file: !57, line: 172, type: !196)
!1125 = !DILocalVariable(name: "amount", scope: !1084, file: !57, line: 173, type: !196)
!1126 = !DILocalVariable(name: "len", scope: !1084, file: !57, line: 174, type: !196)
!1127 = !DILocalVariable(name: "sum", scope: !1084, file: !57, line: 175, type: !196)
!1128 = !DILocalVariable(name: "k", scope: !1084, file: !57, line: 176, type: !196)
!1129 = !DILocalVariable(name: "t", scope: !1084, file: !57, line: 177, type: !196)
!1130 = !DILocalVariable(name: "ang", scope: !1084, file: !57, line: 178, type: !196)
!1131 = !DILocalVariable(name: "lo", scope: !1084, file: !57, line: 179, type: !196)
!1132 = !DILocalVariable(name: "hi", scope: !1084, file: !57, line: 180, type: !196)
!1133 = !DILocalVariable(name: "slot", scope: !1084, file: !57, line: 181, type: !31)
!1134 = !DILocalVariable(name: "id", scope: !1084, file: !57, line: 182, type: !31)
!1135 = !DILocalVariable(name: "limA", scope: !1084, file: !57, line: 183, type: !196)
!1136 = !DILocalVariable(name: "limB", scope: !1084, file: !57, line: 184, type: !196)
!1137 = !DILocalVariable(name: "rate", scope: !1084, file: !57, line: 185, type: !196)
!1138 = !DILocalVariable(name: "half", scope: !1084, file: !57, line: 186, type: !196)
!1139 = distinct !DIAssignID()
!1140 = !DILocation(line: 0, scope: !1084)
!1141 = distinct !DIAssignID()
!1142 = distinct !DIAssignID()
!1143 = distinct !DIAssignID()
!1144 = distinct !DIAssignID()
!1145 = distinct !DIAssignID()
!1146 = distinct !DIAssignID()
!1147 = distinct !DIAssignID()
!1148 = distinct !DIAssignID()
!1149 = distinct !DIAssignID()
!1150 = distinct !DIAssignID()
!1151 = distinct !DIAssignID()
!1152 = distinct !DIAssignID()
!1153 = distinct !DIAssignID()
!1154 = distinct !DIAssignID()
!1155 = distinct !DIAssignID()
!1156 = !DILocation(line: 145, column: 5, scope: !1084)
!1157 = !DILocation(line: 146, column: 5, scope: !1084)
!1158 = !DILocation(line: 147, column: 5, scope: !1084)
!1159 = !DILocation(line: 148, column: 5, scope: !1084)
!1160 = !DILocation(line: 149, column: 5, scope: !1084)
!1161 = !DILocation(line: 150, column: 5, scope: !1084)
!1162 = !DILocation(line: 151, column: 5, scope: !1084)
!1163 = !DILocation(line: 152, column: 5, scope: !1084)
!1164 = !DILocation(line: 153, column: 5, scope: !1084)
!1165 = !DILocation(line: 154, column: 5, scope: !1084)
!1166 = !DILocation(line: 155, column: 5, scope: !1084)
!1167 = !DILocation(line: 156, column: 5, scope: !1084)
!1168 = !DILocation(line: 157, column: 5, scope: !1084)
!1169 = !DILocation(line: 158, column: 5, scope: !1084)
!1170 = !DILocation(line: 159, column: 5, scope: !1084)
!1171 = !DILocation(line: 161, column: 5, scope: !1084)
!1172 = !DILocation(line: 191, column: 16, scope: !1084)
!1173 = !DILocation(line: 191, column: 16, scope: !1084, atomGroup: 4, atomRank: 3)
!1174 = !DILocation(line: 191, column: 10, scope: !1084, atomGroup: 4, atomRank: 2)
!1175 = !DILocation(line: 192, column: 14, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 192, column: 9)
!1177 = !DILocation(line: 192, column: 20, scope: !1176)
!1178 = !DILocation(line: 192, column: 26, scope: !1176)
!1179 = !DILocation(line: 192, column: 26, scope: !1176, atomGroup: 5, atomRank: 2)
!1180 = !DILocation(line: 192, column: 26, scope: !1176, atomGroup: 5, atomRank: 1)
!1181 = !DILocation(line: 197, column: 22, scope: !1084)
!1182 = !DILocation(line: 197, column: 22, scope: !1084, atomGroup: 9, atomRank: 2)
!1183 = !DILocation(line: 203, column: 18, scope: !1084)
!1184 = !DILocation(line: 203, column: 18, scope: !1084, atomGroup: 14, atomRank: 3)
!1185 = !DILocation(line: 204, column: 12, scope: !1084, atomGroup: 15, atomRank: 1)
!1186 = distinct !DIAssignID()
!1187 = !DILocation(line: 205, column: 31, scope: !1084)
!1188 = !DILocation(line: 205, column: 24, scope: !1084)
!1189 = !DILocation(line: 205, column: 41, scope: !1084)
!1190 = !DILocation(line: 205, column: 57, scope: !1084)
!1191 = !DILocation(line: 205, column: 14, scope: !1084, atomGroup: 16, atomRank: 2)
!1192 = !DILocation(line: 205, column: 10, scope: !1084)
!1193 = !DILocation(line: 205, column: 12, scope: !1084, atomGroup: 16, atomRank: 1)
!1194 = distinct !DIAssignID()
!1195 = !DILocation(line: 206, column: 24, scope: !1084)
!1196 = !DILocation(line: 206, column: 41, scope: !1084)
!1197 = !DILocation(line: 206, column: 57, scope: !1084)
!1198 = !DILocation(line: 206, column: 14, scope: !1084, atomGroup: 17, atomRank: 2)
!1199 = !DILocation(line: 206, column: 10, scope: !1084)
!1200 = !DILocation(line: 206, column: 12, scope: !1084, atomGroup: 17, atomRank: 1)
!1201 = distinct !DIAssignID()
!1202 = !DILocation(line: 207, column: 10, scope: !1084)
!1203 = !DILocation(line: 207, column: 12, scope: !1084, atomGroup: 18, atomRank: 1)
!1204 = distinct !DIAssignID()
!1205 = !DILocation(line: 208, column: 22, scope: !1084)
!1206 = !DILocation(line: 208, column: 15, scope: !1084)
!1207 = !DILocation(line: 208, column: 15, scope: !1084, atomGroup: 19, atomRank: 2)
!1208 = !DILocation(line: 209, column: 20, scope: !1084)
!1209 = !DILocation(line: 209, column: 13, scope: !1084)
!1210 = !DILocation(line: 209, column: 13, scope: !1084, atomGroup: 20, atomRank: 2)
!1211 = !DILocation(line: 210, column: 21, scope: !1084)
!1212 = !DILocation(line: 210, column: 14, scope: !1084)
!1213 = !DILocation(line: 210, column: 34, scope: !1084)
!1214 = !DILocation(line: 210, column: 50, scope: !1084, atomGroup: 21, atomRank: 2)
!1215 = !DILocation(line: 211, column: 21, scope: !1084)
!1216 = !DILocation(line: 211, column: 14, scope: !1084)
!1217 = !DILocation(line: 211, column: 34, scope: !1084)
!1218 = !DILocation(line: 211, column: 50, scope: !1084, atomGroup: 22, atomRank: 2)
!1219 = !DILocation(line: 212, column: 5, scope: !1084)
!1220 = !DILocation(line: 213, column: 12, scope: !1084, atomGroup: 23, atomRank: 3)
!1221 = !DILocation(line: 213, column: 12, scope: !1084, atomGroup: 23, atomRank: 2)
!1222 = !DILocation(line: 214, column: 14, scope: !1223, atomGroup: 24, atomRank: 2)
!1223 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 214, column: 9)
!1224 = !DILocation(line: 214, column: 14, scope: !1223, atomGroup: 24, atomRank: 1)
!1225 = !DILocation(line: 217, column: 5, scope: !1084)
!1226 = !DILocation(line: 218, column: 5, scope: !1084)
!1227 = !DILocation(line: 219, column: 5, scope: !1084)
!1228 = !DILocation(line: 220, column: 5, scope: !1084)
!1229 = !DILocation(line: 221, column: 15, scope: !1230)
!1230 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 221, column: 9)
!1231 = !DILocation(line: 221, column: 22, scope: !1230, atomGroup: 26, atomRank: 2)
!1232 = !DILocation(line: 221, column: 22, scope: !1230, atomGroup: 26, atomRank: 1)
!1233 = !DILocation(line: 228, column: 39, scope: !1084)
!1234 = !DILocation(line: 222, column: 9, scope: !1235)
!1235 = distinct !DILexicalBlock(scope: !1230, file: !57, line: 221, column: 28)
!1236 = !DILocation(line: 223, column: 13, scope: !1235)
!1237 = !DILocation(line: 223, column: 15, scope: !1235, atomGroup: 27, atomRank: 1)
!1238 = distinct !DIAssignID()
!1239 = !DILocation(line: 224, column: 38, scope: !1235)
!1240 = !DILocation(line: 224, column: 9, scope: !1235)
!1241 = !DILocation(line: 225, column: 37, scope: !1235)
!1242 = !DILocation(line: 225, column: 9, scope: !1235)
!1243 = !DILocation(line: 226, column: 9, scope: !1235)
!1244 = !DILocation(line: 227, column: 5, scope: !1235)
!1245 = !DILocation(line: 228, column: 28, scope: !1084)
!1246 = !DILocation(line: 228, column: 5, scope: !1084)
!1247 = !DILocation(line: 229, column: 5, scope: !1084)
!1248 = !DILocation(line: 230, column: 11, scope: !1084, atomGroup: 28, atomRank: 2)
!1249 = !DILocation(line: 231, column: 29, scope: !1250, atomGroup: 29, atomRank: 2)
!1250 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 231, column: 9)
!1251 = !DILocation(line: 231, column: 29, scope: !1250, atomGroup: 29, atomRank: 1)
!1252 = !DILocation(line: 232, column: 9, scope: !1253)
!1253 = distinct !DILexicalBlock(scope: !1250, file: !57, line: 231, column: 36)
!1254 = !DILocation(line: 233, column: 5, scope: !1253)
!1255 = !DILocation(line: 234, column: 5, scope: !1084)
!1256 = !DILocation(line: 235, column: 5, scope: !1084)
!1257 = !DILocation(line: 236, column: 11, scope: !1084, atomGroup: 30, atomRank: 2)
!1258 = !DILocation(line: 237, column: 23, scope: !1259, atomGroup: 31, atomRank: 2)
!1259 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 237, column: 9)
!1260 = !DILocation(line: 237, column: 23, scope: !1259, atomGroup: 31, atomRank: 1)
!1261 = !DILocation(line: 238, column: 24, scope: !1262)
!1262 = distinct !DILexicalBlock(scope: !1259, file: !57, line: 237, column: 30)
!1263 = !DILocation(line: 238, column: 26, scope: !1262)
!1264 = !DILocation(line: 238, column: 39, scope: !1262)
!1265 = !DILocation(line: 238, column: 32, scope: !1262)
!1266 = !DILocation(line: 238, column: 41, scope: !1262, atomGroup: 32, atomRank: 2)
!1267 = !DILocation(line: 238, column: 17, scope: !1262, atomGroup: 32, atomRank: 1)
!1268 = distinct !DIAssignID()
!1269 = !DILocation(line: 239, column: 24, scope: !1262)
!1270 = !DILocation(line: 239, column: 26, scope: !1262)
!1271 = !DILocation(line: 239, column: 32, scope: !1262)
!1272 = !DILocation(line: 239, column: 41, scope: !1262, atomGroup: 33, atomRank: 2)
!1273 = !DILocation(line: 239, column: 15, scope: !1262)
!1274 = !DILocation(line: 239, column: 17, scope: !1262, atomGroup: 33, atomRank: 1)
!1275 = distinct !DIAssignID()
!1276 = !DILocation(line: 240, column: 24, scope: !1262)
!1277 = !DILocation(line: 240, column: 26, scope: !1262)
!1278 = !DILocation(line: 240, column: 32, scope: !1262)
!1279 = !DILocation(line: 240, column: 41, scope: !1262, atomGroup: 34, atomRank: 2)
!1280 = !DILocation(line: 240, column: 15, scope: !1262)
!1281 = !DILocation(line: 240, column: 17, scope: !1262, atomGroup: 34, atomRank: 1)
!1282 = distinct !DIAssignID()
!1283 = !DILocation(line: 241, column: 15, scope: !1262)
!1284 = !DILocation(line: 241, column: 17, scope: !1262, atomGroup: 35, atomRank: 1)
!1285 = distinct !DIAssignID()
!1286 = !DILocation(line: 242, column: 5, scope: !1262)
!1287 = !DILocation(line: 243, column: 16, scope: !1084, atomGroup: 36, atomRank: 2)
!1288 = !DILocation(line: 244, column: 12, scope: !1289, atomGroup: 37, atomRank: 2)
!1289 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 244, column: 9)
!1290 = !DILocation(line: 244, column: 12, scope: !1289, atomGroup: 37, atomRank: 1)
!1291 = !DILocation(line: 245, column: 52, scope: !1292)
!1292 = distinct !DILexicalBlock(scope: !1289, file: !57, line: 244, column: 18)
!1293 = !DILocation(line: 245, column: 46, scope: !1292)
!1294 = !DILocation(line: 245, column: 68, scope: !1292)
!1295 = !DILocation(line: 245, column: 60, scope: !1292)
!1296 = !DILocation(line: 0, scope: !1071, inlinedAt: !1297)
!1297 = distinct !DILocation(line: 245, column: 25, scope: !1292)
!1298 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1297, atomGroup: 1, atomRank: 2)
!1299 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1297, atomGroup: 1, atomRank: 1)
!1300 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1297, atomGroup: 3, atomRank: 2)
!1301 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1297, atomGroup: 3, atomRank: 1)
!1302 = !DILocation(line: 245, column: 23, scope: !1292, atomGroup: 38, atomRank: 1)
!1303 = !DILocation(line: 246, column: 46, scope: !1292)
!1304 = !DILocation(line: 246, column: 68, scope: !1292)
!1305 = !DILocation(line: 246, column: 60, scope: !1292)
!1306 = !DILocation(line: 0, scope: !1071, inlinedAt: !1307)
!1307 = distinct !DILocation(line: 246, column: 25, scope: !1292)
!1308 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1307, atomGroup: 1, atomRank: 2)
!1309 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1307, atomGroup: 1, atomRank: 1)
!1310 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1307, atomGroup: 3, atomRank: 2)
!1311 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1307, atomGroup: 3, atomRank: 1)
!1312 = !DILocation(line: 246, column: 23, scope: !1292, atomGroup: 39, atomRank: 1)
!1313 = !DILocation(line: 247, column: 46, scope: !1292)
!1314 = !DILocation(line: 247, column: 68, scope: !1292)
!1315 = !DILocation(line: 247, column: 60, scope: !1292)
!1316 = !DILocation(line: 0, scope: !1071, inlinedAt: !1317)
!1317 = distinct !DILocation(line: 247, column: 25, scope: !1292)
!1318 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1317, atomGroup: 1, atomRank: 2)
!1319 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1317, atomGroup: 1, atomRank: 1)
!1320 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1317, atomGroup: 3, atomRank: 2)
!1321 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1317, atomGroup: 3, atomRank: 1)
!1322 = !DILocation(line: 247, column: 23, scope: !1292, atomGroup: 40, atomRank: 1)
!1323 = !DILocation(line: 248, column: 5, scope: !1292)
!1324 = !DILocation(line: 249, column: 50, scope: !1325)
!1325 = distinct !DILexicalBlock(scope: !1289, file: !57, line: 248, column: 12)
!1326 = !DILocation(line: 249, column: 46, scope: !1325)
!1327 = !DILocation(line: 249, column: 58, scope: !1325)
!1328 = !DILocation(line: 0, scope: !1071, inlinedAt: !1329)
!1329 = distinct !DILocation(line: 249, column: 25, scope: !1325)
!1330 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1329, atomGroup: 1, atomRank: 2)
!1331 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1329, atomGroup: 1, atomRank: 1)
!1332 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1329, atomGroup: 3, atomRank: 2)
!1333 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1329, atomGroup: 3, atomRank: 1)
!1334 = !DILocation(line: 249, column: 15, scope: !1325)
!1335 = !DILocation(line: 249, column: 23, scope: !1325, atomGroup: 41, atomRank: 1)
!1336 = !DILocation(line: 250, column: 46, scope: !1325)
!1337 = !DILocation(line: 250, column: 58, scope: !1325)
!1338 = !DILocation(line: 0, scope: !1071, inlinedAt: !1339)
!1339 = distinct !DILocation(line: 250, column: 25, scope: !1325)
!1340 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1339, atomGroup: 1, atomRank: 2)
!1341 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1339, atomGroup: 1, atomRank: 1)
!1342 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1339, atomGroup: 3, atomRank: 2)
!1343 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1339, atomGroup: 3, atomRank: 1)
!1344 = !DILocation(line: 250, column: 9, scope: !1325)
!1345 = !DILocation(line: 250, column: 23, scope: !1325, atomGroup: 42, atomRank: 1)
!1346 = !DILocation(line: 251, column: 46, scope: !1325)
!1347 = !DILocation(line: 251, column: 58, scope: !1325)
!1348 = !DILocation(line: 0, scope: !1071, inlinedAt: !1349)
!1349 = distinct !DILocation(line: 251, column: 25, scope: !1325)
!1350 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1349, atomGroup: 1, atomRank: 2)
!1351 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1349, atomGroup: 1, atomRank: 1)
!1352 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1349, atomGroup: 3, atomRank: 2)
!1353 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1349, atomGroup: 3, atomRank: 1)
!1354 = !DILocation(line: 251, column: 9, scope: !1325)
!1355 = !DILocation(line: 251, column: 23, scope: !1325, atomGroup: 43, atomRank: 1)
!1356 = !DILocation(line: 254, column: 22, scope: !1084)
!1357 = !DILocation(line: 254, column: 12, scope: !1084)
!1358 = !DILocation(line: 254, column: 37, scope: !1084)
!1359 = !DILocation(line: 254, column: 53, scope: !1084)
!1360 = !DILocation(line: 255, column: 22, scope: !1084)
!1361 = !DILocation(line: 255, column: 12, scope: !1084)
!1362 = !DILocation(line: 255, column: 37, scope: !1084)
!1363 = !DILocation(line: 255, column: 53, scope: !1084)
!1364 = !DILocation(line: 255, column: 9, scope: !1084, atomGroup: 46, atomRank: 2)
!1365 = !DILocation(line: 256, column: 22, scope: !1084)
!1366 = !DILocation(line: 256, column: 12, scope: !1084)
!1367 = !DILocation(line: 256, column: 37, scope: !1084)
!1368 = !DILocation(line: 256, column: 53, scope: !1084)
!1369 = !DILocation(line: 256, column: 9, scope: !1084, atomGroup: 47, atomRank: 2)
!1370 = !DILocation(line: 257, column: 5, scope: !1084)
!1371 = !DILocation(line: 258, column: 33, scope: !1084)
!1372 = !DILocation(line: 258, column: 5, scope: !1084)
!1373 = !DILocation(line: 259, column: 5, scope: !1084)
!1374 = !DILocation(line: 260, column: 36, scope: !1084)
!1375 = !DILocation(line: 260, column: 5, scope: !1084)
!1376 = !DILocation(line: 261, column: 34, scope: !1084)
!1377 = !DILocation(line: 261, column: 5, scope: !1084)
!1378 = !DILocation(line: 262, column: 9, scope: !1084)
!1379 = !DILocation(line: 262, column: 11, scope: !1084, atomGroup: 48, atomRank: 1)
!1380 = distinct !DIAssignID()
!1381 = !DILocation(line: 263, column: 5, scope: !1084)
!1382 = !DILocation(line: 264, column: 5, scope: !1084)
!1383 = !DILocation(line: 265, column: 5, scope: !1084)
!1384 = !DILocation(line: 266, column: 13, scope: !1084, atomGroup: 49, atomRank: 3)
!1385 = !DILocation(line: 266, column: 13, scope: !1084, atomGroup: 49, atomRank: 2)
!1386 = !DILocation(line: 267, column: 15, scope: !1387, atomGroup: 50, atomRank: 2)
!1387 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 267, column: 9)
!1388 = !DILocation(line: 267, column: 15, scope: !1387, atomGroup: 50, atomRank: 1)
!1389 = !DILocation(line: 268, column: 57, scope: !1390)
!1390 = distinct !DILexicalBlock(scope: !1387, file: !57, line: 267, column: 21)
!1391 = !DILocation(line: 268, column: 26, scope: !1390)
!1392 = !DILocation(line: 268, column: 9, scope: !1390)
!1393 = !DILocation(line: 269, column: 5, scope: !1390)
!1394 = !DILocation(line: 270, column: 14, scope: !1084)
!1395 = !DILocation(line: 270, column: 38, scope: !1084)
!1396 = !DILocation(line: 270, column: 54, scope: !1084, atomGroup: 51, atomRank: 2)
!1397 = !DILocation(line: 271, column: 15, scope: !1084)
!1398 = !DILocation(line: 271, column: 39, scope: !1084)
!1399 = !DILocation(line: 271, column: 12, scope: !1084, atomGroup: 52, atomRank: 2)
!1400 = !DILocation(line: 272, column: 20, scope: !1084)
!1401 = !DILocation(line: 272, column: 25, scope: !1084)
!1402 = !DILocation(line: 272, column: 12, scope: !1084, atomGroup: 53, atomRank: 2)
!1403 = !DILocation(line: 273, column: 15, scope: !1404)
!1404 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 273, column: 9)
!1405 = !DILocation(line: 273, column: 22, scope: !1404)
!1406 = !DILocation(line: 273, column: 22, scope: !1404, atomGroup: 54, atomRank: 2)
!1407 = !DILocation(line: 0, scope: !1404)
!1408 = !DILocation(line: 0, scope: !1056, inlinedAt: !1409)
!1409 = distinct !DILocation(line: 278, column: 90, scope: !1410)
!1410 = distinct !DILexicalBlock(scope: !1404, file: !57, line: 277, column: 12)
!1411 = !DILocation(line: 0, scope: !1056, inlinedAt: !1412)
!1412 = distinct !DILocation(line: 274, column: 90, scope: !1413)
!1413 = distinct !DILexicalBlock(scope: !1404, file: !57, line: 273, column: 27)
!1414 = !DILocation(line: 124, column: 14, scope: !1063, inlinedAt: !1407)
!1415 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1407, atomGroup: 458, atomRank: 1)
!1416 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1407, atomGroup: 459, atomRank: 1)
!1417 = !DILocation(line: 127, column: 29, scope: !1056, inlinedAt: !1407)
!1418 = !DILocation(line: 127, column: 62, scope: !1056, inlinedAt: !1407)
!1419 = !DILocation(line: 127, column: 45, scope: !1056, inlinedAt: !1407, atomGroup: 460, atomRank: 1)
!1420 = !DILocation(line: 127, column: 16, scope: !1056, inlinedAt: !1407, atomGroup: 461, atomRank: 1)
!1421 = !DILocation(line: 273, column: 22, scope: !1404, atomGroup: 54, atomRank: 1)
!1422 = !DILocation(line: 274, column: 145, scope: !1413)
!1423 = !DILocation(line: 274, column: 62, scope: !1413)
!1424 = !DILocation(line: 0, scope: !1071, inlinedAt: !1425)
!1425 = distinct !DILocation(line: 274, column: 26, scope: !1413)
!1426 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1425, atomGroup: 1, atomRank: 2)
!1427 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1425, atomGroup: 1, atomRank: 1)
!1428 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1425, atomGroup: 3, atomRank: 2)
!1429 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1425, atomGroup: 3, atomRank: 1)
!1430 = !DILocation(line: 274, column: 24, scope: !1413, atomGroup: 55, atomRank: 1)
!1431 = !DILocation(line: 275, column: 47, scope: !1413)
!1432 = !DILocation(line: 0, scope: !1056, inlinedAt: !1433)
!1433 = distinct !DILocation(line: 275, column: 90, scope: !1413)
!1434 = !DILocation(line: 124, column: 14, scope: !1063, inlinedAt: !1433)
!1435 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1433, atomGroup: 1, atomRank: 2)
!1436 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1433, atomGroup: 1, atomRank: 1)
!1437 = !DILocation(line: 127, column: 29, scope: !1056, inlinedAt: !1433)
!1438 = !DILocation(line: 127, column: 62, scope: !1056, inlinedAt: !1433)
!1439 = !DILocation(line: 127, column: 45, scope: !1056, inlinedAt: !1433, atomGroup: 3, atomRank: 2)
!1440 = !DILocation(line: 127, column: 16, scope: !1056, inlinedAt: !1433, atomGroup: 3, atomRank: 1)
!1441 = !DILocation(line: 275, column: 112, scope: !1413)
!1442 = !DILocation(line: 275, column: 128, scope: !1413)
!1443 = !DILocation(line: 275, column: 87, scope: !1413)
!1444 = !DILocation(line: 275, column: 145, scope: !1413)
!1445 = !DILocation(line: 275, column: 62, scope: !1413)
!1446 = !DILocation(line: 0, scope: !1071, inlinedAt: !1447)
!1447 = distinct !DILocation(line: 275, column: 26, scope: !1413)
!1448 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1447, atomGroup: 1, atomRank: 2)
!1449 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1447, atomGroup: 1, atomRank: 1)
!1450 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1447, atomGroup: 3, atomRank: 2)
!1451 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1447, atomGroup: 3, atomRank: 1)
!1452 = !DILocation(line: 275, column: 24, scope: !1413, atomGroup: 56, atomRank: 1)
!1453 = !DILocation(line: 276, column: 47, scope: !1413)
!1454 = !DILocation(line: 0, scope: !1056, inlinedAt: !1455)
!1455 = distinct !DILocation(line: 276, column: 90, scope: !1413)
!1456 = !DILocation(line: 124, column: 14, scope: !1063, inlinedAt: !1455)
!1457 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1455, atomGroup: 1, atomRank: 2)
!1458 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1455, atomGroup: 1, atomRank: 1)
!1459 = !DILocation(line: 127, column: 29, scope: !1056, inlinedAt: !1455)
!1460 = !DILocation(line: 127, column: 62, scope: !1056, inlinedAt: !1455)
!1461 = !DILocation(line: 127, column: 45, scope: !1056, inlinedAt: !1455, atomGroup: 3, atomRank: 2)
!1462 = !DILocation(line: 127, column: 16, scope: !1056, inlinedAt: !1455, atomGroup: 3, atomRank: 1)
!1463 = !DILocation(line: 276, column: 112, scope: !1413)
!1464 = !DILocation(line: 276, column: 128, scope: !1413)
!1465 = !DILocation(line: 276, column: 87, scope: !1413)
!1466 = !DILocation(line: 276, column: 145, scope: !1413)
!1467 = !DILocation(line: 276, column: 62, scope: !1413)
!1468 = !DILocation(line: 0, scope: !1071, inlinedAt: !1469)
!1469 = distinct !DILocation(line: 276, column: 26, scope: !1413)
!1470 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1469, atomGroup: 1, atomRank: 2)
!1471 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1469, atomGroup: 1, atomRank: 1)
!1472 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1469, atomGroup: 3, atomRank: 2)
!1473 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1469, atomGroup: 3, atomRank: 1)
!1474 = !DILocation(line: 276, column: 24, scope: !1413, atomGroup: 57, atomRank: 1)
!1475 = !DILocation(line: 277, column: 5, scope: !1413)
!1476 = !DILocation(line: 278, column: 62, scope: !1410)
!1477 = !DILocation(line: 0, scope: !1071, inlinedAt: !1478)
!1478 = distinct !DILocation(line: 278, column: 26, scope: !1410)
!1479 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1478, atomGroup: 1, atomRank: 2)
!1480 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1478, atomGroup: 1, atomRank: 1)
!1481 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1478, atomGroup: 3, atomRank: 2)
!1482 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1478, atomGroup: 3, atomRank: 1)
!1483 = !DILocation(line: 278, column: 24, scope: !1410, atomGroup: 58, atomRank: 1)
!1484 = !DILocation(line: 279, column: 47, scope: !1410)
!1485 = !DILocation(line: 0, scope: !1056, inlinedAt: !1486)
!1486 = distinct !DILocation(line: 279, column: 90, scope: !1410)
!1487 = !DILocation(line: 124, column: 14, scope: !1063, inlinedAt: !1486)
!1488 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1486, atomGroup: 1, atomRank: 2)
!1489 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1486, atomGroup: 1, atomRank: 1)
!1490 = !DILocation(line: 127, column: 29, scope: !1056, inlinedAt: !1486)
!1491 = !DILocation(line: 127, column: 62, scope: !1056, inlinedAt: !1486)
!1492 = !DILocation(line: 127, column: 45, scope: !1056, inlinedAt: !1486, atomGroup: 3, atomRank: 2)
!1493 = !DILocation(line: 127, column: 16, scope: !1056, inlinedAt: !1486, atomGroup: 3, atomRank: 1)
!1494 = !DILocation(line: 279, column: 112, scope: !1410)
!1495 = !DILocation(line: 279, column: 128, scope: !1410)
!1496 = !DILocation(line: 279, column: 87, scope: !1410)
!1497 = !DILocation(line: 279, column: 62, scope: !1410)
!1498 = !DILocation(line: 0, scope: !1071, inlinedAt: !1499)
!1499 = distinct !DILocation(line: 279, column: 26, scope: !1410)
!1500 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1499, atomGroup: 1, atomRank: 2)
!1501 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1499, atomGroup: 1, atomRank: 1)
!1502 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1499, atomGroup: 3, atomRank: 2)
!1503 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1499, atomGroup: 3, atomRank: 1)
!1504 = !DILocation(line: 279, column: 24, scope: !1410, atomGroup: 59, atomRank: 1)
!1505 = !DILocation(line: 280, column: 47, scope: !1410)
!1506 = !DILocation(line: 0, scope: !1056, inlinedAt: !1507)
!1507 = distinct !DILocation(line: 280, column: 90, scope: !1410)
!1508 = !DILocation(line: 124, column: 14, scope: !1063, inlinedAt: !1507)
!1509 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1507, atomGroup: 1, atomRank: 2)
!1510 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !1507, atomGroup: 1, atomRank: 1)
!1511 = !DILocation(line: 127, column: 29, scope: !1056, inlinedAt: !1507)
!1512 = !DILocation(line: 127, column: 62, scope: !1056, inlinedAt: !1507)
!1513 = !DILocation(line: 127, column: 45, scope: !1056, inlinedAt: !1507, atomGroup: 3, atomRank: 2)
!1514 = !DILocation(line: 127, column: 16, scope: !1056, inlinedAt: !1507, atomGroup: 3, atomRank: 1)
!1515 = !DILocation(line: 280, column: 112, scope: !1410)
!1516 = !DILocation(line: 280, column: 128, scope: !1410)
!1517 = !DILocation(line: 280, column: 87, scope: !1410)
!1518 = !DILocation(line: 280, column: 62, scope: !1410)
!1519 = !DILocation(line: 0, scope: !1071, inlinedAt: !1520)
!1520 = distinct !DILocation(line: 280, column: 26, scope: !1410)
!1521 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1520, atomGroup: 1, atomRank: 2)
!1522 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1520, atomGroup: 1, atomRank: 1)
!1523 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1520, atomGroup: 3, atomRank: 2)
!1524 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1520, atomGroup: 3, atomRank: 1)
!1525 = !DILocation(line: 280, column: 24, scope: !1410, atomGroup: 60, atomRank: 1)
!1526 = !DILocation(line: 284, column: 28, scope: !1084)
!1527 = !DILocation(line: 284, column: 22, scope: !1084)
!1528 = !DILocation(line: 284, column: 12, scope: !1084)
!1529 = !DILocation(line: 284, column: 38, scope: !1084)
!1530 = !DILocation(line: 284, column: 9, scope: !1084, atomGroup: 63, atomRank: 2)
!1531 = !DILocation(line: 285, column: 22, scope: !1084)
!1532 = !DILocation(line: 285, column: 12, scope: !1084)
!1533 = !DILocation(line: 285, column: 38, scope: !1084)
!1534 = !DILocation(line: 285, column: 9, scope: !1084, atomGroup: 64, atomRank: 2)
!1535 = !DILocation(line: 286, column: 16, scope: !1084)
!1536 = !DILocation(line: 286, column: 24, scope: !1084, atomGroup: 65, atomRank: 2)
!1537 = !DILocation(line: 287, column: 15, scope: !1084, atomGroup: 66, atomRank: 2)
!1538 = !DILocation(line: 288, column: 13, scope: !1539, atomGroup: 67, atomRank: 2)
!1539 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 288, column: 9)
!1540 = !DILocation(line: 288, column: 13, scope: !1539, atomGroup: 67, atomRank: 1)
!1541 = !DILocation(line: 291, column: 14, scope: !1542, atomGroup: 69, atomRank: 2)
!1542 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 291, column: 9)
!1543 = !DILocation(line: 291, column: 14, scope: !1542, atomGroup: 69, atomRank: 1)
!1544 = !DILocation(line: 294, column: 5, scope: !1084)
!1545 = !DILocation(line: 296, column: 22, scope: !1084)
!1546 = !DILocation(line: 296, column: 12, scope: !1084)
!1547 = !DILocation(line: 296, column: 9, scope: !1084, atomGroup: 72, atomRank: 2)
!1548 = !DILocation(line: 297, column: 15, scope: !1084, atomGroup: 73, atomRank: 2)
!1549 = !DILocation(line: 298, column: 13, scope: !1550, atomGroup: 74, atomRank: 2)
!1550 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 298, column: 9)
!1551 = !DILocation(line: 298, column: 13, scope: !1550, atomGroup: 74, atomRank: 1)
!1552 = !DILocation(line: 301, column: 14, scope: !1553, atomGroup: 76, atomRank: 2)
!1553 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 301, column: 9)
!1554 = !DILocation(line: 301, column: 14, scope: !1553, atomGroup: 76, atomRank: 1)
!1555 = !DILocation(line: 304, column: 5, scope: !1084)
!1556 = !DILocation(line: 305, column: 5, scope: !1084)
!1557 = !DILocation(line: 306, column: 10, scope: !1084)
!1558 = !DILocation(line: 306, column: 12, scope: !1084, atomGroup: 78, atomRank: 1)
!1559 = distinct !DIAssignID()
!1560 = !DILocation(line: 307, column: 10, scope: !1084)
!1561 = !DILocation(line: 307, column: 12, scope: !1084)
!1562 = !DILocation(line: 307, column: 12, scope: !1084, atomGroup: 79, atomRank: 2)
!1563 = !DILocation(line: 307, column: 12, scope: !1084, atomGroup: 79, atomRank: 1)
!1564 = distinct !DIAssignID()
!1565 = !DILocation(line: 308, column: 5, scope: !1084)
!1566 = !DILocation(line: 309, column: 9, scope: !1084)
!1567 = !DILocation(line: 309, column: 28, scope: !1084, atomGroup: 80, atomRank: 2)
!1568 = !DILocation(line: 310, column: 11, scope: !1569, atomGroup: 81, atomRank: 2)
!1569 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 310, column: 9)
!1570 = !DILocation(line: 310, column: 11, scope: !1569, atomGroup: 81, atomRank: 1)
!1571 = !DILocation(line: 313, column: 15, scope: !1572, atomGroup: 83, atomRank: 2)
!1572 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 313, column: 9)
!1573 = !DILocation(line: 313, column: 15, scope: !1572, atomGroup: 83, atomRank: 1)
!1574 = !DILocation(line: 316, column: 5, scope: !1084)
!1575 = !DILocation(line: 317, column: 11, scope: !1084, atomGroup: 85, atomRank: 2)
!1576 = !DILocation(line: 318, column: 23, scope: !1577, atomGroup: 86, atomRank: 2)
!1577 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 318, column: 9)
!1578 = !DILocation(line: 318, column: 23, scope: !1577, atomGroup: 86, atomRank: 1)
!1579 = !DILocation(line: 319, column: 47, scope: !1580)
!1580 = distinct !DILexicalBlock(scope: !1577, file: !57, line: 318, column: 30)
!1581 = !DILocation(line: 319, column: 9, scope: !1580)
!1582 = !DILocation(line: 320, column: 5, scope: !1580)
!1583 = !DILocation(line: 321, column: 9, scope: !1584)
!1584 = distinct !DILexicalBlock(scope: !1577, file: !57, line: 320, column: 12)
!1585 = !DILocation(line: 323, column: 5, scope: !1084)
!1586 = !DILocation(line: 324, column: 5, scope: !1084)
!1587 = !DILocation(line: 325, column: 5, scope: !1084)
!1588 = !DILocation(line: 326, column: 5, scope: !1084)
!1589 = !DILocation(line: 327, column: 55, scope: !1084)
!1590 = !DILocation(line: 327, column: 5, scope: !1084)
!1591 = !DILocation(line: 328, column: 5, scope: !1084)
!1592 = !DILocation(line: 329, column: 5, scope: !1084)
!1593 = !DILocation(line: 330, column: 33, scope: !1084)
!1594 = !DILocation(line: 330, column: 41, scope: !1084)
!1595 = !DILocation(line: 330, column: 16, scope: !1084, atomGroup: 87, atomRank: 2)
!1596 = !DILocation(line: 331, column: 32, scope: !1084)
!1597 = !DILocation(line: 331, column: 39, scope: !1084)
!1598 = !DILocation(line: 331, column: 16, scope: !1084, atomGroup: 88, atomRank: 2)
!1599 = !DILocation(line: 332, column: 39, scope: !1084)
!1600 = !DILocation(line: 0, scope: !1071, inlinedAt: !1601)
!1601 = distinct !DILocation(line: 332, column: 9, scope: !1084)
!1602 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1601, atomGroup: 1, atomRank: 2)
!1603 = !DILocation(line: 133, column: 11, scope: !1078, inlinedAt: !1601, atomGroup: 1, atomRank: 1)
!1604 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1601, atomGroup: 3, atomRank: 2)
!1605 = !DILocation(line: 136, column: 11, scope: !1081, inlinedAt: !1601, atomGroup: 3, atomRank: 1)
!1606 = !DILocation(line: 333, column: 11, scope: !1607, atomGroup: 90, atomRank: 2)
!1607 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 333, column: 9)
!1608 = !DILocation(line: 333, column: 11, scope: !1607, atomGroup: 90, atomRank: 1)
!1609 = !DILocation(line: 334, column: 41, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1607, file: !57, line: 333, column: 21)
!1611 = !DILocation(line: 334, column: 9, scope: !1610)
!1612 = !DILocation(line: 335, column: 5, scope: !1610)
!1613 = !DILocation(line: 336, column: 16, scope: !1614, atomGroup: 91, atomRank: 2)
!1614 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 336, column: 9)
!1615 = !DILocation(line: 336, column: 16, scope: !1614, atomGroup: 91, atomRank: 1)
!1616 = !DILocation(line: 337, column: 41, scope: !1617)
!1617 = distinct !DILexicalBlock(scope: !1614, file: !57, line: 336, column: 21)
!1618 = !DILocation(line: 337, column: 9, scope: !1617)
!1619 = !DILocation(line: 338, column: 5, scope: !1617)
!1620 = !DILocation(line: 339, column: 10, scope: !1084, atomGroup: 92, atomRank: 2)
!1621 = !DILocation(line: 340, column: 10, scope: !1084, atomGroup: 93, atomRank: 2)
!1622 = !DILocation(line: 341, column: 13, scope: !1623)
!1623 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 341, column: 9)
!1624 = !DILocation(line: 341, column: 15, scope: !1623, atomGroup: 94, atomRank: 2)
!1625 = !DILocation(line: 341, column: 15, scope: !1623, atomGroup: 94, atomRank: 1)
!1626 = !DILocation(line: 344, column: 12, scope: !1627, atomGroup: 96, atomRank: 2)
!1627 = distinct !DILexicalBlock(scope: !1084, file: !57, line: 344, column: 9)
!1628 = !DILocation(line: 347, column: 5, scope: !1084)
!1629 = !DILocation(line: 344, column: 12, scope: !1627, atomGroup: 96, atomRank: 1)
!1630 = !DILocation(line: 348, column: 5, scope: !1084)
!1631 = !DILocation(line: 349, column: 5, scope: !1084)
!1632 = !DILocation(line: 350, column: 46, scope: !1084)
!1633 = !DILocation(line: 350, column: 15, scope: !1084)
!1634 = !DILocation(line: 350, column: 5, scope: !1084)
!1635 = !DILocation(line: 351, column: 5, scope: !1084)
!1636 = !DILocation(line: 352, column: 11, scope: !1084)
!1637 = !DILocation(line: 352, column: 17, scope: !1084)
!1638 = !DILocation(line: 352, column: 17, scope: !1084, atomGroup: 98, atomRank: 2)
!1639 = !DILocation(line: 352, column: 17, scope: !1084, atomGroup: 98, atomRank: 1)
!1640 = !DILocation(line: 353, column: 5, scope: !1084)
!1641 = !DILocation(line: 354, column: 5, scope: !1084)
!1642 = !DILocation(line: 355, column: 1, scope: !1084)
!1643 = !DILocation(line: 355, column: 1, scope: !1084, atomGroup: 99, atomRank: 1)
!1644 = !DISubprogram(name: "Mathf_Cos", scope: !57, file: !57, line: 32, type: !1072, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1645 = !DISubprogram(name: "Mathf_Sin", scope: !57, file: !57, line: 31, type: !1072, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1646 = !DISubprogram(name: "BtlObj_GetNode", scope: !27, file: !27, line: 376, type: !1647, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1647 = !DISubroutineType(types: !1648)
!1648 = !{!1649, !60, !31}
!1649 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !267, size: 64)
!1650 = !DISubprogram(name: "Mtx_InverseRT", scope: !57, file: !57, line: 37, type: !1651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1651 = !DISubroutineType(types: !1652)
!1652 = !{null, !1088, !1088}
!1653 = !DISubprogram(name: "Vec4_SetZero", scope: !57, file: !57, line: 35, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1654 = !DISubroutineType(types: !1655)
!1655 = !{null, !375}
!1656 = !DISubprogram(name: "BtlObj_GetNodeVelocity", scope: !27, file: !27, line: 381, type: !1657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1657 = !DISubroutineType(types: !1658)
!1658 = !{null, !60, !31, !375}
!1659 = !DISubprogram(name: "Mtx_MulVec4", scope: !57, file: !57, line: 30, type: !1660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1660 = !DISubroutineType(types: !1661)
!1661 = !{null, !375, !1088, !375}
!1662 = !DISubprogram(name: "Vec4_Sub", scope: !57, file: !57, line: 25, type: !412, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1663 = !DISubprogram(name: "BtlStage_GetLightDir", scope: !57, file: !57, line: 47, type: !1664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1664 = !DISubroutineType(types: !1665)
!1665 = !{!31, !375}
!1666 = !DISubprogram(name: "Vec3_RotateAxis", scope: !57, file: !57, line: 43, type: !1667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1667 = !DISubroutineType(types: !1668)
!1668 = !{null, !375, !375, !375, !196}
!1669 = !DISubprogram(name: "Vec3_RotateY", scope: !57, file: !57, line: 45, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1670 = !DISubprogram(name: "Quat_ConjugateBy", scope: !5, file: !5, line: 41, type: !1671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1671 = !DISubroutineType(types: !1672)
!1672 = !{null, !1673, !1673, !1673}
!1673 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!1674 = !DISubprogram(name: "Quat_FromVectors", scope: !5, file: !5, line: 32, type: !1675, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1675 = !DISubroutineType(types: !1676)
!1676 = !{null, !1673, !375, !375, !9}
!1677 = !DISubprogram(name: "Quat_FromMtx", scope: !5, file: !5, line: 50, type: !1678, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1678 = !DISubroutineType(types: !1679)
!1679 = !{null, !1673, !1088}
!1680 = !DISubprogram(name: "Quat_Inverse", scope: !5, file: !5, line: 38, type: !1681, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1681 = !DISubroutineType(types: !1682)
!1682 = !{null, !1673, !1673}
!1683 = !DISubprogram(name: "Quat_Mul", scope: !5, file: !5, line: 39, type: !1671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1684 = !DISubprogram(name: "Port_atan2f", scope: !57, file: !57, line: 20, type: !1685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1685 = !DISubroutineType(types: !1686)
!1686 = !{!9, !196, !196}
!1687 = !DISubprogram(name: "Vec3_RotateX", scope: !57, file: !57, line: 44, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1688 = !DISubprogram(name: "Vec3_Normalize", scope: !57, file: !57, line: 29, type: !455, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1689 = !DISubprogram(name: "Quat_ToMtx", scope: !5, file: !5, line: 46, type: !1690, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1690 = !DISubroutineType(types: !1691)
!1691 = !{null, !1088, !1673}
!1692 = !DISubprogram(name: "Mtx_Mul", scope: !57, file: !57, line: 39, type: !1693, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1693 = !DISubroutineType(types: !1694)
!1694 = !{null, !1088, !1088, !1088}
!1695 = distinct !DISubprogram(name: "BObjChainA_WrapAngle", scope: !57, file: !57, line: 469, type: !1072, scopeLine: 469, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1696, keyInstructions: true)
!1696 = !{!1697}
!1697 = !DILocalVariable(name: "a", arg: 1, scope: !1695, file: !57, line: 469, type: !196)
!1698 = !DILocation(line: 0, scope: !1695)
!1699 = !DILocation(line: 470, column: 11, scope: !1700, atomGroup: 1, atomRank: 2)
!1700 = distinct !DILexicalBlock(scope: !1695, file: !57, line: 470, column: 9)
!1701 = !DILocation(line: 470, column: 11, scope: !1700, atomGroup: 1, atomRank: 1)
!1702 = !DILocation(line: 473, column: 11, scope: !1703, atomGroup: 3, atomRank: 2)
!1703 = distinct !DILexicalBlock(scope: !1695, file: !57, line: 473, column: 9)
!1704 = !DILocation(line: 473, column: 11, scope: !1703, atomGroup: 3, atomRank: 1)
!1705 = !DILocation(line: 476, column: 5, scope: !1695, atomGroup: 5, atomRank: 1)
!1706 = distinct !DISubprogram(name: "BObjChainA_Step", scope: !57, file: !57, line: 485, type: !1085, scopeLine: 485, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1707, keyInstructions: true)
!1707 = !{!1708, !1709, !1710, !1711, !1712, !1713, !1714, !1715, !1716, !1717, !1718, !1719, !1720, !1721, !1722, !1723, !1724, !1725, !1726, !1727, !1728, !1729, !1730, !1731, !1732, !1733, !1734, !1735, !1736, !1737, !1738, !1739, !1740, !1741, !1742, !1743, !1744, !1745, !1746, !1747, !1748, !1749, !1750, !1751, !1752, !1753, !1754, !1755, !1756, !1757, !1758, !1759}
!1708 = !DILocalVariable(name: "obj", arg: 1, scope: !1706, file: !57, line: 485, type: !60)
!1709 = !DILocalVariable(name: "link", arg: 2, scope: !1706, file: !57, line: 485, type: !1087)
!1710 = !DILocalVariable(name: "parent", arg: 3, scope: !1706, file: !57, line: 485, type: !1088)
!1711 = !DILocalVariable(name: "out", arg: 4, scope: !1706, file: !57, line: 485, type: !1088)
!1712 = !DILocalVariable(name: "inv", scope: !1706, file: !57, line: 486, type: !235)
!1713 = !DILocalVariable(name: "pull", scope: !1706, file: !57, line: 487, type: !4)
!1714 = !DILocalVariable(name: "vel", scope: !1706, file: !57, line: 488, type: !4)
!1715 = !DILocalVariable(name: "force", scope: !1706, file: !57, line: 489, type: !4)
!1716 = !DILocalVariable(name: "tmp", scope: !1706, file: !57, line: 490, type: !4)
!1717 = !DILocalVariable(name: "prev", scope: !1706, file: !57, line: 491, type: !14)
!1718 = !DILocalVariable(name: "target", scope: !1706, file: !57, line: 492, type: !14)
!1719 = !DILocalVariable(name: "rot", scope: !1706, file: !57, line: 493, type: !14)
!1720 = !DILocalVariable(name: "axis", scope: !1706, file: !57, line: 494, type: !4)
!1721 = !DILocalVariable(name: "wind", scope: !1706, file: !57, line: 495, type: !4)
!1722 = !DILocalVariable(name: "side", scope: !1706, file: !57, line: 496, type: !4)
!1723 = !DILocalVariable(name: "twist", scope: !1706, file: !57, line: 497, type: !14)
!1724 = !DILocalVariable(name: "fix", scope: !1706, file: !57, line: 498, type: !14)
!1725 = !DILocalVariable(name: "mtx", scope: !1706, file: !57, line: 499, type: !235)
!1726 = !DILocalVariable(name: "param", scope: !1706, file: !57, line: 500, type: !189)
!1727 = !DILocalVariable(name: "node", scope: !1706, file: !57, line: 501, type: !266)
!1728 = !DILocalVariable(name: "chest", scope: !1706, file: !57, line: 502, type: !266)
!1729 = !DILocalVariable(name: "up", scope: !1706, file: !57, line: 503, type: !481)
!1730 = !DILocalVariable(name: "hinge", scope: !1706, file: !57, line: 504, type: !31)
!1731 = !DILocalVariable(name: "follow", scope: !1706, file: !57, line: 505, type: !196)
!1732 = !DILocalVariable(name: "rest", scope: !1706, file: !57, line: 506, type: !196)
!1733 = !DILocalVariable(name: "gravity", scope: !1706, file: !57, line: 507, type: !196)
!1734 = !DILocalVariable(name: "limit", scope: !1706, file: !57, line: 508, type: !196)
!1735 = !DILocalVariable(name: "hingeOfs", scope: !1706, file: !57, line: 509, type: !196)
!1736 = !DILocalVariable(name: "inertia", scope: !1706, file: !57, line: 510, type: !196)
!1737 = !DILocalVariable(name: "damping", scope: !1706, file: !57, line: 511, type: !196)
!1738 = !DILocalVariable(name: "stiff", scope: !1706, file: !57, line: 512, type: !196)
!1739 = !DILocalVariable(name: "scale", scope: !1706, file: !57, line: 513, type: !196)
!1740 = !DILocalVariable(name: "mult", scope: !1706, file: !57, line: 514, type: !196)
!1741 = !DILocalVariable(name: "fps", scope: !1706, file: !57, line: 515, type: !196)
!1742 = !DILocalVariable(name: "hingeLimit", scope: !1706, file: !57, line: 516, type: !196)
!1743 = !DILocalVariable(name: "speed", scope: !1706, file: !57, line: 517, type: !196)
!1744 = !DILocalVariable(name: "phase", scope: !1706, file: !57, line: 518, type: !196)
!1745 = !DILocalVariable(name: "swingMax", scope: !1706, file: !57, line: 519, type: !196)
!1746 = !DILocalVariable(name: "swing", scope: !1706, file: !57, line: 520, type: !196)
!1747 = !DILocalVariable(name: "amount", scope: !1706, file: !57, line: 521, type: !196)
!1748 = !DILocalVariable(name: "angle", scope: !1706, file: !57, line: 522, type: !196)
!1749 = !DILocalVariable(name: "len", scope: !1706, file: !57, line: 523, type: !196)
!1750 = !DILocalVariable(name: "sum", scope: !1706, file: !57, line: 524, type: !196)
!1751 = !DILocalVariable(name: "idle", scope: !1706, file: !57, line: 525, type: !196)
!1752 = !DILocalVariable(name: "k", scope: !1706, file: !57, line: 526, type: !196)
!1753 = !DILocalVariable(name: "t", scope: !1706, file: !57, line: 527, type: !196)
!1754 = !DILocalVariable(name: "ang", scope: !1706, file: !57, line: 528, type: !196)
!1755 = !DILocalVariable(name: "eps", scope: !1706, file: !57, line: 529, type: !196)
!1756 = !DILocalVariable(name: "rate", scope: !1706, file: !57, line: 530, type: !196)
!1757 = !DILocalVariable(name: "half", scope: !1706, file: !57, line: 531, type: !196)
!1758 = !DILocalVariable(name: "slot", scope: !1706, file: !57, line: 532, type: !31)
!1759 = !DILocalVariable(name: "id", scope: !1706, file: !57, line: 533, type: !31)
!1760 = distinct !DIAssignID()
!1761 = !DILocation(line: 0, scope: !1706)
!1762 = distinct !DIAssignID()
!1763 = distinct !DIAssignID()
!1764 = distinct !DIAssignID()
!1765 = distinct !DIAssignID()
!1766 = distinct !DIAssignID()
!1767 = distinct !DIAssignID()
!1768 = distinct !DIAssignID()
!1769 = distinct !DIAssignID()
!1770 = distinct !DIAssignID()
!1771 = distinct !DIAssignID()
!1772 = distinct !DIAssignID()
!1773 = distinct !DIAssignID()
!1774 = distinct !DIAssignID()
!1775 = !DILocation(line: 486, column: 5, scope: !1706)
!1776 = !DILocation(line: 487, column: 5, scope: !1706)
!1777 = !DILocation(line: 488, column: 5, scope: !1706)
!1778 = !DILocation(line: 489, column: 5, scope: !1706)
!1779 = !DILocation(line: 490, column: 5, scope: !1706)
!1780 = !DILocation(line: 491, column: 5, scope: !1706)
!1781 = !DILocation(line: 492, column: 5, scope: !1706)
!1782 = !DILocation(line: 493, column: 5, scope: !1706)
!1783 = !DILocation(line: 494, column: 5, scope: !1706)
!1784 = !DILocation(line: 495, column: 5, scope: !1706)
!1785 = !DILocation(line: 496, column: 5, scope: !1706)
!1786 = !DILocation(line: 497, column: 5, scope: !1706)
!1787 = !DILocation(line: 498, column: 5, scope: !1706)
!1788 = !DILocation(line: 499, column: 5, scope: !1706)
!1789 = !DILocation(line: 538, column: 18, scope: !1706)
!1790 = !DILocation(line: 538, column: 18, scope: !1706, atomGroup: 4, atomRank: 3)
!1791 = !DILocation(line: 539, column: 16, scope: !1706)
!1792 = !DILocation(line: 539, column: 16, scope: !1706, atomGroup: 5, atomRank: 3)
!1793 = !DILocation(line: 539, column: 10, scope: !1706, atomGroup: 5, atomRank: 2)
!1794 = !DILocation(line: 540, column: 14, scope: !1795)
!1795 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 540, column: 9)
!1796 = !DILocation(line: 540, column: 20, scope: !1795)
!1797 = !DILocation(line: 540, column: 26, scope: !1795)
!1798 = !DILocation(line: 540, column: 26, scope: !1795, atomGroup: 6, atomRank: 2)
!1799 = !DILocation(line: 540, column: 26, scope: !1795, atomGroup: 6, atomRank: 1)
!1800 = !DILocation(line: 545, column: 22, scope: !1706)
!1801 = !DILocation(line: 545, column: 22, scope: !1706, atomGroup: 10, atomRank: 2)
!1802 = !DILocation(line: 550, column: 21, scope: !1706)
!1803 = !DILocation(line: 550, column: 14, scope: !1706)
!1804 = !DILocation(line: 550, column: 14, scope: !1706, atomGroup: 14, atomRank: 2)
!1805 = !DILocation(line: 550, column: 12, scope: !1706, atomGroup: 14, atomRank: 1)
!1806 = distinct !DIAssignID()
!1807 = !DILocation(line: 551, column: 22, scope: !1706)
!1808 = !DILocation(line: 551, column: 15, scope: !1706)
!1809 = !DILocation(line: 551, column: 14, scope: !1706, atomGroup: 15, atomRank: 2)
!1810 = !DILocation(line: 551, column: 10, scope: !1706)
!1811 = !DILocation(line: 551, column: 12, scope: !1706, atomGroup: 15, atomRank: 1)
!1812 = distinct !DIAssignID()
!1813 = !DILocation(line: 552, column: 22, scope: !1706)
!1814 = !DILocation(line: 552, column: 15, scope: !1706)
!1815 = !DILocation(line: 552, column: 14, scope: !1706, atomGroup: 16, atomRank: 2)
!1816 = !DILocation(line: 552, column: 10, scope: !1706)
!1817 = !DILocation(line: 552, column: 12, scope: !1706, atomGroup: 16, atomRank: 1)
!1818 = distinct !DIAssignID()
!1819 = !DILocation(line: 553, column: 10, scope: !1706)
!1820 = !DILocation(line: 553, column: 12, scope: !1706, atomGroup: 17, atomRank: 1)
!1821 = distinct !DIAssignID()
!1822 = !DILocation(line: 554, column: 20, scope: !1706)
!1823 = !DILocation(line: 554, column: 13, scope: !1706)
!1824 = !DILocation(line: 554, column: 32, scope: !1706)
!1825 = !DILocation(line: 554, column: 48, scope: !1706, atomGroup: 18, atomRank: 2)
!1826 = !DILocation(line: 555, column: 23, scope: !1706)
!1827 = !DILocation(line: 555, column: 16, scope: !1706)
!1828 = !DILocation(line: 555, column: 38, scope: !1706)
!1829 = !DILocation(line: 555, column: 54, scope: !1706, atomGroup: 19, atomRank: 2)
!1830 = !DILocation(line: 556, column: 25, scope: !1706)
!1831 = !DILocation(line: 556, column: 18, scope: !1706)
!1832 = !DILocation(line: 556, column: 42, scope: !1706)
!1833 = !DILocation(line: 556, column: 58, scope: !1706, atomGroup: 20, atomRank: 2)
!1834 = !DILocation(line: 557, column: 20, scope: !1706)
!1835 = !DILocation(line: 557, column: 13, scope: !1706)
!1836 = !DILocation(line: 557, column: 13, scope: !1706, atomGroup: 21, atomRank: 3)
!1837 = !DILocation(line: 558, column: 20, scope: !1706)
!1838 = !DILocation(line: 558, column: 13, scope: !1706)
!1839 = !DILocation(line: 558, column: 32, scope: !1706)
!1840 = !DILocation(line: 558, column: 48, scope: !1706, atomGroup: 22, atomRank: 2)
!1841 = !DILocation(line: 559, column: 20, scope: !1706)
!1842 = !DILocation(line: 559, column: 13, scope: !1706)
!1843 = !DILocation(line: 559, column: 32, scope: !1706)
!1844 = !DILocation(line: 559, column: 48, scope: !1706, atomGroup: 23, atomRank: 2)
!1845 = !DILocation(line: 560, column: 23, scope: !1706)
!1846 = !DILocation(line: 560, column: 16, scope: !1706)
!1847 = !DILocation(line: 560, column: 38, scope: !1706)
!1848 = !DILocation(line: 560, column: 54, scope: !1706, atomGroup: 24, atomRank: 2)
!1849 = !DILocation(line: 561, column: 20, scope: !1706)
!1850 = !DILocation(line: 561, column: 13, scope: !1706)
!1851 = !DILocation(line: 561, column: 32, scope: !1706, atomGroup: 25, atomRank: 2)
!1852 = !DILocation(line: 562, column: 21, scope: !1706)
!1853 = !DILocation(line: 562, column: 14, scope: !1706)
!1854 = !DILocation(line: 562, column: 14, scope: !1706, atomGroup: 26, atomRank: 2)
!1855 = !DILocation(line: 563, column: 19, scope: !1706)
!1856 = !DILocation(line: 563, column: 12, scope: !1706)
!1857 = !DILocation(line: 563, column: 12, scope: !1706, atomGroup: 27, atomRank: 2)
!1858 = !DILocation(line: 564, column: 22, scope: !1706)
!1859 = !DILocation(line: 564, column: 15, scope: !1706)
!1860 = !DILocation(line: 564, column: 15, scope: !1706, atomGroup: 28, atomRank: 2)
!1861 = !DILocation(line: 565, column: 22, scope: !1706)
!1862 = !DILocation(line: 565, column: 15, scope: !1706)
!1863 = !DILocation(line: 565, column: 15, scope: !1706, atomGroup: 29, atomRank: 2)
!1864 = !DILocation(line: 566, column: 22, scope: !1706)
!1865 = !DILocation(line: 566, column: 15, scope: !1706)
!1866 = !DILocation(line: 566, column: 15, scope: !1706, atomGroup: 30, atomRank: 2)
!1867 = !DILocation(line: 567, column: 20, scope: !1706)
!1868 = !DILocation(line: 567, column: 13, scope: !1706)
!1869 = !DILocation(line: 567, column: 13, scope: !1706, atomGroup: 31, atomRank: 2)
!1870 = !DILocation(line: 568, column: 11, scope: !1706, atomGroup: 32, atomRank: 2)
!1871 = !DILocation(line: 569, column: 13, scope: !1872, atomGroup: 33, atomRank: 2)
!1872 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 569, column: 9)
!1873 = !DILocation(line: 569, column: 13, scope: !1872, atomGroup: 33, atomRank: 1)
!1874 = !DILocation(line: 570, column: 48, scope: !1875)
!1875 = distinct !DILexicalBlock(scope: !1872, file: !57, line: 569, column: 20)
!1876 = !DILocation(line: 570, column: 9, scope: !1875)
!1877 = !DILocation(line: 571, column: 5, scope: !1875)
!1878 = !DILocation(line: 572, column: 5, scope: !1706)
!1879 = !DILocation(line: 573, column: 12, scope: !1706, atomGroup: 34, atomRank: 3)
!1880 = !DILocation(line: 573, column: 12, scope: !1706, atomGroup: 34, atomRank: 2)
!1881 = !DILocation(line: 574, column: 14, scope: !1882, atomGroup: 35, atomRank: 2)
!1882 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 574, column: 9)
!1883 = !DILocation(line: 574, column: 14, scope: !1882, atomGroup: 35, atomRank: 1)
!1884 = !DILocation(line: 577, column: 5, scope: !1706)
!1885 = !DILocation(line: 578, column: 5, scope: !1706)
!1886 = !DILocation(line: 579, column: 5, scope: !1706)
!1887 = !DILocation(line: 580, column: 5, scope: !1706)
!1888 = !DILocation(line: 581, column: 15, scope: !1889)
!1889 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 581, column: 9)
!1890 = !DILocation(line: 581, column: 22, scope: !1889, atomGroup: 37, atomRank: 2)
!1891 = !DILocation(line: 581, column: 22, scope: !1889, atomGroup: 37, atomRank: 1)
!1892 = !DILocation(line: 588, column: 39, scope: !1706)
!1893 = !DILocation(line: 582, column: 9, scope: !1894)
!1894 = distinct !DILexicalBlock(scope: !1889, file: !57, line: 581, column: 28)
!1895 = !DILocation(line: 583, column: 13, scope: !1894)
!1896 = !DILocation(line: 583, column: 15, scope: !1894, atomGroup: 38, atomRank: 1)
!1897 = distinct !DIAssignID()
!1898 = !DILocation(line: 584, column: 38, scope: !1894)
!1899 = !DILocation(line: 584, column: 9, scope: !1894)
!1900 = !DILocation(line: 585, column: 37, scope: !1894)
!1901 = !DILocation(line: 585, column: 9, scope: !1894)
!1902 = !DILocation(line: 586, column: 9, scope: !1894)
!1903 = !DILocation(line: 587, column: 5, scope: !1894)
!1904 = !DILocation(line: 588, column: 28, scope: !1706)
!1905 = !DILocation(line: 588, column: 5, scope: !1706)
!1906 = !DILocation(line: 589, column: 5, scope: !1706)
!1907 = !DILocation(line: 590, column: 11, scope: !1706, atomGroup: 39, atomRank: 2)
!1908 = !DILocation(line: 591, column: 29, scope: !1909, atomGroup: 40, atomRank: 2)
!1909 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 591, column: 9)
!1910 = !DILocation(line: 591, column: 29, scope: !1909, atomGroup: 40, atomRank: 1)
!1911 = !DILocation(line: 592, column: 9, scope: !1912)
!1912 = distinct !DILexicalBlock(scope: !1909, file: !57, line: 591, column: 36)
!1913 = !DILocation(line: 593, column: 5, scope: !1912)
!1914 = !DILocation(line: 594, column: 5, scope: !1706)
!1915 = !DILocation(line: 595, column: 5, scope: !1706)
!1916 = !DILocation(line: 596, column: 11, scope: !1706, atomGroup: 41, atomRank: 2)
!1917 = !DILocation(line: 597, column: 13, scope: !1918, atomGroup: 42, atomRank: 2)
!1918 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 597, column: 9)
!1919 = !DILocation(line: 597, column: 13, scope: !1918, atomGroup: 42, atomRank: 1)
!1920 = !DILocation(line: 598, column: 24, scope: !1921)
!1921 = distinct !DILexicalBlock(scope: !1918, file: !57, line: 597, column: 20)
!1922 = !DILocation(line: 598, column: 26, scope: !1921)
!1923 = !DILocation(line: 598, column: 39, scope: !1921)
!1924 = !DILocation(line: 598, column: 32, scope: !1921)
!1925 = !DILocation(line: 598, column: 41, scope: !1921, atomGroup: 43, atomRank: 2)
!1926 = !DILocation(line: 598, column: 17, scope: !1921, atomGroup: 43, atomRank: 1)
!1927 = distinct !DIAssignID()
!1928 = !DILocation(line: 599, column: 24, scope: !1921)
!1929 = !DILocation(line: 599, column: 26, scope: !1921)
!1930 = !DILocation(line: 599, column: 32, scope: !1921)
!1931 = !DILocation(line: 599, column: 41, scope: !1921, atomGroup: 44, atomRank: 2)
!1932 = !DILocation(line: 599, column: 15, scope: !1921)
!1933 = !DILocation(line: 599, column: 17, scope: !1921, atomGroup: 44, atomRank: 1)
!1934 = distinct !DIAssignID()
!1935 = !DILocation(line: 600, column: 24, scope: !1921)
!1936 = !DILocation(line: 600, column: 26, scope: !1921)
!1937 = !DILocation(line: 600, column: 32, scope: !1921)
!1938 = !DILocation(line: 600, column: 41, scope: !1921, atomGroup: 45, atomRank: 2)
!1939 = !DILocation(line: 600, column: 15, scope: !1921)
!1940 = !DILocation(line: 600, column: 17, scope: !1921, atomGroup: 45, atomRank: 1)
!1941 = distinct !DIAssignID()
!1942 = !DILocation(line: 601, column: 15, scope: !1921)
!1943 = !DILocation(line: 601, column: 17, scope: !1921, atomGroup: 46, atomRank: 1)
!1944 = distinct !DIAssignID()
!1945 = !DILocation(line: 602, column: 5, scope: !1921)
!1946 = !DILocation(line: 603, column: 16, scope: !1706, atomGroup: 47, atomRank: 2)
!1947 = !DILocation(line: 604, column: 12, scope: !1948, atomGroup: 48, atomRank: 2)
!1948 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 604, column: 9)
!1949 = !DILocation(line: 604, column: 12, scope: !1948, atomGroup: 48, atomRank: 1)
!1950 = !DILocation(line: 605, column: 52, scope: !1951)
!1951 = distinct !DILexicalBlock(scope: !1948, file: !57, line: 604, column: 18)
!1952 = !DILocation(line: 605, column: 46, scope: !1951)
!1953 = !DILocation(line: 605, column: 69, scope: !1951)
!1954 = !DILocation(line: 605, column: 86, scope: !1951)
!1955 = !DILocation(line: 605, column: 60, scope: !1951)
!1956 = !DILocation(line: 0, scope: !1695, inlinedAt: !1957)
!1957 = distinct !DILocation(line: 605, column: 25, scope: !1951)
!1958 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !1957, atomGroup: 1, atomRank: 2)
!1959 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !1957, atomGroup: 1, atomRank: 1)
!1960 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !1957, atomGroup: 3, atomRank: 2)
!1961 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !1957, atomGroup: 3, atomRank: 1)
!1962 = !DILocation(line: 605, column: 23, scope: !1951, atomGroup: 49, atomRank: 1)
!1963 = !DILocation(line: 606, column: 46, scope: !1951)
!1964 = !DILocation(line: 606, column: 69, scope: !1951)
!1965 = !DILocation(line: 606, column: 86, scope: !1951)
!1966 = !DILocation(line: 606, column: 60, scope: !1951)
!1967 = !DILocation(line: 0, scope: !1695, inlinedAt: !1968)
!1968 = distinct !DILocation(line: 606, column: 25, scope: !1951)
!1969 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !1968, atomGroup: 1, atomRank: 2)
!1970 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !1968, atomGroup: 1, atomRank: 1)
!1971 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !1968, atomGroup: 3, atomRank: 2)
!1972 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !1968, atomGroup: 3, atomRank: 1)
!1973 = !DILocation(line: 606, column: 23, scope: !1951, atomGroup: 50, atomRank: 1)
!1974 = !DILocation(line: 607, column: 46, scope: !1951)
!1975 = !DILocation(line: 607, column: 69, scope: !1951)
!1976 = !DILocation(line: 607, column: 86, scope: !1951)
!1977 = !DILocation(line: 607, column: 60, scope: !1951)
!1978 = !DILocation(line: 0, scope: !1695, inlinedAt: !1979)
!1979 = distinct !DILocation(line: 607, column: 25, scope: !1951)
!1980 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !1979, atomGroup: 1, atomRank: 2)
!1981 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !1979, atomGroup: 1, atomRank: 1)
!1982 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !1979, atomGroup: 3, atomRank: 2)
!1983 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !1979, atomGroup: 3, atomRank: 1)
!1984 = !DILocation(line: 607, column: 23, scope: !1951, atomGroup: 51, atomRank: 1)
!1985 = !DILocation(line: 608, column: 5, scope: !1951)
!1986 = !DILocation(line: 609, column: 50, scope: !1987)
!1987 = distinct !DILexicalBlock(scope: !1948, file: !57, line: 608, column: 12)
!1988 = !DILocation(line: 609, column: 46, scope: !1987)
!1989 = !DILocation(line: 609, column: 58, scope: !1987)
!1990 = !DILocation(line: 0, scope: !1695, inlinedAt: !1991)
!1991 = distinct !DILocation(line: 609, column: 25, scope: !1987)
!1992 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !1991, atomGroup: 1, atomRank: 2)
!1993 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !1991, atomGroup: 1, atomRank: 1)
!1994 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !1991, atomGroup: 3, atomRank: 2)
!1995 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !1991, atomGroup: 3, atomRank: 1)
!1996 = !DILocation(line: 609, column: 15, scope: !1987)
!1997 = !DILocation(line: 609, column: 23, scope: !1987, atomGroup: 52, atomRank: 1)
!1998 = !DILocation(line: 610, column: 46, scope: !1987)
!1999 = !DILocation(line: 610, column: 58, scope: !1987)
!2000 = !DILocation(line: 0, scope: !1695, inlinedAt: !2001)
!2001 = distinct !DILocation(line: 610, column: 25, scope: !1987)
!2002 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2001, atomGroup: 1, atomRank: 2)
!2003 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2001, atomGroup: 1, atomRank: 1)
!2004 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2001, atomGroup: 3, atomRank: 2)
!2005 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2001, atomGroup: 3, atomRank: 1)
!2006 = !DILocation(line: 610, column: 9, scope: !1987)
!2007 = !DILocation(line: 610, column: 23, scope: !1987, atomGroup: 53, atomRank: 1)
!2008 = !DILocation(line: 611, column: 46, scope: !1987)
!2009 = !DILocation(line: 611, column: 58, scope: !1987)
!2010 = !DILocation(line: 0, scope: !1695, inlinedAt: !2011)
!2011 = distinct !DILocation(line: 611, column: 25, scope: !1987)
!2012 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2011, atomGroup: 1, atomRank: 2)
!2013 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2011, atomGroup: 1, atomRank: 1)
!2014 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2011, atomGroup: 3, atomRank: 2)
!2015 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2011, atomGroup: 3, atomRank: 1)
!2016 = !DILocation(line: 611, column: 9, scope: !1987)
!2017 = !DILocation(line: 611, column: 23, scope: !1987, atomGroup: 54, atomRank: 1)
!2018 = !DILocation(line: 614, column: 23, scope: !1706)
!2019 = !DILocation(line: 614, column: 37, scope: !1706)
!2020 = !DILocation(line: 614, column: 13, scope: !1706)
!2021 = !DILocation(line: 614, column: 46, scope: !1706)
!2022 = !DILocation(line: 614, column: 62, scope: !1706)
!2023 = !DILocation(line: 615, column: 23, scope: !1706)
!2024 = !DILocation(line: 615, column: 37, scope: !1706)
!2025 = !DILocation(line: 615, column: 13, scope: !1706)
!2026 = !DILocation(line: 615, column: 46, scope: !1706)
!2027 = !DILocation(line: 615, column: 62, scope: !1706)
!2028 = !DILocation(line: 615, column: 10, scope: !1706, atomGroup: 57, atomRank: 2)
!2029 = !DILocation(line: 616, column: 23, scope: !1706)
!2030 = !DILocation(line: 616, column: 37, scope: !1706)
!2031 = !DILocation(line: 616, column: 13, scope: !1706)
!2032 = !DILocation(line: 616, column: 46, scope: !1706)
!2033 = !DILocation(line: 616, column: 62, scope: !1706)
!2034 = !DILocation(line: 616, column: 10, scope: !1706, atomGroup: 58, atomRank: 2)
!2035 = !DILocation(line: 617, column: 5, scope: !1706)
!2036 = !DILocation(line: 618, column: 33, scope: !1706)
!2037 = !DILocation(line: 618, column: 5, scope: !1706)
!2038 = !DILocation(line: 619, column: 5, scope: !1706)
!2039 = !DILocation(line: 620, column: 36, scope: !1706)
!2040 = !DILocation(line: 620, column: 5, scope: !1706)
!2041 = !DILocation(line: 621, column: 34, scope: !1706)
!2042 = !DILocation(line: 621, column: 5, scope: !1706)
!2043 = !DILocation(line: 622, column: 9, scope: !1706)
!2044 = !DILocation(line: 622, column: 11, scope: !1706, atomGroup: 59, atomRank: 1)
!2045 = distinct !DIAssignID()
!2046 = !DILocation(line: 623, column: 5, scope: !1706)
!2047 = !DILocation(line: 624, column: 5, scope: !1706)
!2048 = !DILocation(line: 625, column: 5, scope: !1706)
!2049 = !DILocation(line: 626, column: 13, scope: !1706, atomGroup: 60, atomRank: 3)
!2050 = !DILocation(line: 626, column: 13, scope: !1706, atomGroup: 60, atomRank: 2)
!2051 = !DILocation(line: 627, column: 15, scope: !2052, atomGroup: 61, atomRank: 2)
!2052 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 627, column: 9)
!2053 = !DILocation(line: 627, column: 15, scope: !2052, atomGroup: 61, atomRank: 1)
!2054 = !DILocation(line: 628, column: 57, scope: !2055)
!2055 = distinct !DILexicalBlock(scope: !2052, file: !57, line: 627, column: 21)
!2056 = !DILocation(line: 628, column: 26, scope: !2055)
!2057 = !DILocation(line: 628, column: 9, scope: !2055)
!2058 = !DILocation(line: 629, column: 5, scope: !2055)
!2059 = !DILocation(line: 630, column: 14, scope: !1706)
!2060 = !DILocation(line: 630, column: 38, scope: !1706, atomGroup: 62, atomRank: 2)
!2061 = !DILocation(line: 631, column: 15, scope: !1706)
!2062 = !DILocation(line: 631, column: 39, scope: !1706)
!2063 = !DILocation(line: 631, column: 12, scope: !1706, atomGroup: 63, atomRank: 2)
!2064 = !DILocation(line: 632, column: 20, scope: !1706)
!2065 = !DILocation(line: 632, column: 25, scope: !1706)
!2066 = !DILocation(line: 632, column: 12, scope: !1706, atomGroup: 64, atomRank: 2)
!2067 = !DILocation(line: 633, column: 16, scope: !1706, atomGroup: 65, atomRank: 2)
!2068 = !DILocation(line: 634, column: 12, scope: !2069, atomGroup: 66, atomRank: 2)
!2069 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 634, column: 9)
!2070 = !DILocation(line: 634, column: 12, scope: !2069, atomGroup: 66, atomRank: 1)
!2071 = !DILocation(line: 635, column: 53, scope: !2072)
!2072 = distinct !DILexicalBlock(scope: !2069, file: !57, line: 634, column: 18)
!2073 = !DILocation(line: 635, column: 47, scope: !2072)
!2074 = !DILocation(line: 635, column: 71, scope: !2072)
!2075 = !DILocation(line: 0, scope: !1056, inlinedAt: !2076)
!2076 = distinct !DILocation(line: 635, column: 90, scope: !2072)
!2077 = !DILocation(line: 124, column: 14, scope: !1063, inlinedAt: !2076)
!2078 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !2076, atomGroup: 1, atomRank: 2)
!2079 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !2076, atomGroup: 1, atomRank: 1)
!2080 = !DILocation(line: 127, column: 29, scope: !1056, inlinedAt: !2076)
!2081 = !DILocation(line: 127, column: 62, scope: !1056, inlinedAt: !2076)
!2082 = !DILocation(line: 127, column: 45, scope: !1056, inlinedAt: !2076, atomGroup: 3, atomRank: 2)
!2083 = !DILocation(line: 127, column: 16, scope: !1056, inlinedAt: !2076, atomGroup: 3, atomRank: 1)
!2084 = !DILocation(line: 635, column: 112, scope: !2072)
!2085 = !DILocation(line: 635, column: 128, scope: !2072)
!2086 = !DILocation(line: 635, column: 87, scope: !2072)
!2087 = !DILocation(line: 635, column: 145, scope: !2072)
!2088 = !DILocation(line: 635, column: 62, scope: !2072)
!2089 = !DILocation(line: 0, scope: !1695, inlinedAt: !2090)
!2090 = distinct !DILocation(line: 635, column: 26, scope: !2072)
!2091 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2090, atomGroup: 1, atomRank: 2)
!2092 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2090, atomGroup: 1, atomRank: 1)
!2093 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2090, atomGroup: 3, atomRank: 2)
!2094 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2090, atomGroup: 3, atomRank: 1)
!2095 = !DILocation(line: 635, column: 24, scope: !2072, atomGroup: 67, atomRank: 1)
!2096 = !DILocation(line: 636, column: 47, scope: !2072)
!2097 = !DILocation(line: 0, scope: !1056, inlinedAt: !2098)
!2098 = distinct !DILocation(line: 636, column: 90, scope: !2072)
!2099 = !DILocation(line: 124, column: 14, scope: !1063, inlinedAt: !2098)
!2100 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !2098, atomGroup: 1, atomRank: 2)
!2101 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !2098, atomGroup: 1, atomRank: 1)
!2102 = !DILocation(line: 127, column: 29, scope: !1056, inlinedAt: !2098)
!2103 = !DILocation(line: 127, column: 62, scope: !1056, inlinedAt: !2098)
!2104 = !DILocation(line: 127, column: 45, scope: !1056, inlinedAt: !2098, atomGroup: 3, atomRank: 2)
!2105 = !DILocation(line: 127, column: 16, scope: !1056, inlinedAt: !2098, atomGroup: 3, atomRank: 1)
!2106 = !DILocation(line: 636, column: 112, scope: !2072)
!2107 = !DILocation(line: 636, column: 128, scope: !2072)
!2108 = !DILocation(line: 636, column: 87, scope: !2072)
!2109 = !DILocation(line: 636, column: 145, scope: !2072)
!2110 = !DILocation(line: 636, column: 62, scope: !2072)
!2111 = !DILocation(line: 0, scope: !1695, inlinedAt: !2112)
!2112 = distinct !DILocation(line: 636, column: 26, scope: !2072)
!2113 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2112, atomGroup: 1, atomRank: 2)
!2114 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2112, atomGroup: 1, atomRank: 1)
!2115 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2112, atomGroup: 3, atomRank: 2)
!2116 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2112, atomGroup: 3, atomRank: 1)
!2117 = !DILocation(line: 636, column: 24, scope: !2072, atomGroup: 68, atomRank: 1)
!2118 = !DILocation(line: 637, column: 47, scope: !2072)
!2119 = !DILocation(line: 0, scope: !1056, inlinedAt: !2120)
!2120 = distinct !DILocation(line: 637, column: 90, scope: !2072)
!2121 = !DILocation(line: 124, column: 14, scope: !1063, inlinedAt: !2120)
!2122 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !2120, atomGroup: 1, atomRank: 2)
!2123 = !DILocation(line: 124, column: 20, scope: !1063, inlinedAt: !2120, atomGroup: 1, atomRank: 1)
!2124 = !DILocation(line: 127, column: 29, scope: !1056, inlinedAt: !2120)
!2125 = !DILocation(line: 127, column: 62, scope: !1056, inlinedAt: !2120)
!2126 = !DILocation(line: 127, column: 45, scope: !1056, inlinedAt: !2120, atomGroup: 3, atomRank: 2)
!2127 = !DILocation(line: 127, column: 16, scope: !1056, inlinedAt: !2120, atomGroup: 3, atomRank: 1)
!2128 = !DILocation(line: 637, column: 112, scope: !2072)
!2129 = !DILocation(line: 637, column: 128, scope: !2072)
!2130 = !DILocation(line: 637, column: 87, scope: !2072)
!2131 = !DILocation(line: 637, column: 145, scope: !2072)
!2132 = !DILocation(line: 637, column: 62, scope: !2072)
!2133 = !DILocation(line: 0, scope: !1695, inlinedAt: !2134)
!2134 = distinct !DILocation(line: 637, column: 26, scope: !2072)
!2135 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2134, atomGroup: 1, atomRank: 2)
!2136 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2134, atomGroup: 1, atomRank: 1)
!2137 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2134, atomGroup: 3, atomRank: 2)
!2138 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2134, atomGroup: 3, atomRank: 1)
!2139 = !DILocation(line: 637, column: 24, scope: !2072, atomGroup: 69, atomRank: 1)
!2140 = !DILocation(line: 644, column: 22, scope: !1706)
!2141 = !DILocation(line: 638, column: 5, scope: !2072)
!2142 = !DILocation(line: 639, column: 51, scope: !2143)
!2143 = distinct !DILexicalBlock(scope: !2069, file: !57, line: 638, column: 12)
!2144 = !DILocation(line: 639, column: 47, scope: !2143)
!2145 = !DILocation(line: 639, column: 60, scope: !2143)
!2146 = !DILocation(line: 0, scope: !1695, inlinedAt: !2147)
!2147 = distinct !DILocation(line: 639, column: 26, scope: !2143)
!2148 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2147, atomGroup: 1, atomRank: 2)
!2149 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2147, atomGroup: 1, atomRank: 1)
!2150 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2147, atomGroup: 3, atomRank: 2)
!2151 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2147, atomGroup: 3, atomRank: 1)
!2152 = !DILocation(line: 639, column: 15, scope: !2143)
!2153 = !DILocation(line: 639, column: 24, scope: !2143, atomGroup: 70, atomRank: 1)
!2154 = !DILocation(line: 640, column: 47, scope: !2143)
!2155 = !DILocation(line: 640, column: 60, scope: !2143)
!2156 = !DILocation(line: 0, scope: !1695, inlinedAt: !2157)
!2157 = distinct !DILocation(line: 640, column: 26, scope: !2143)
!2158 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2157, atomGroup: 1, atomRank: 2)
!2159 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2157, atomGroup: 1, atomRank: 1)
!2160 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2157, atomGroup: 3, atomRank: 2)
!2161 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2157, atomGroup: 3, atomRank: 1)
!2162 = !DILocation(line: 640, column: 9, scope: !2143)
!2163 = !DILocation(line: 640, column: 24, scope: !2143, atomGroup: 71, atomRank: 1)
!2164 = !DILocation(line: 641, column: 47, scope: !2143)
!2165 = !DILocation(line: 641, column: 60, scope: !2143)
!2166 = !DILocation(line: 0, scope: !1695, inlinedAt: !2167)
!2167 = distinct !DILocation(line: 641, column: 26, scope: !2143)
!2168 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2167, atomGroup: 1, atomRank: 2)
!2169 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2167, atomGroup: 1, atomRank: 1)
!2170 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2167, atomGroup: 3, atomRank: 2)
!2171 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2167, atomGroup: 3, atomRank: 1)
!2172 = !DILocation(line: 641, column: 9, scope: !2143)
!2173 = !DILocation(line: 641, column: 24, scope: !2143, atomGroup: 72, atomRank: 1)
!2174 = !DILocation(line: 644, column: 12, scope: !1706)
!2175 = !DILocation(line: 644, column: 38, scope: !1706)
!2176 = !DILocation(line: 644, column: 9, scope: !1706, atomGroup: 74, atomRank: 2)
!2177 = !DILocation(line: 645, column: 22, scope: !1706)
!2178 = !DILocation(line: 645, column: 12, scope: !1706)
!2179 = !DILocation(line: 645, column: 38, scope: !1706)
!2180 = !DILocation(line: 645, column: 9, scope: !1706, atomGroup: 75, atomRank: 2)
!2181 = !DILocation(line: 646, column: 16, scope: !1706)
!2182 = !DILocation(line: 646, column: 24, scope: !1706, atomGroup: 76, atomRank: 2)
!2183 = !DILocation(line: 647, column: 15, scope: !1706, atomGroup: 77, atomRank: 2)
!2184 = !DILocation(line: 648, column: 15, scope: !2185)
!2185 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 648, column: 9)
!2186 = !DILocation(line: 648, column: 13, scope: !2185, atomGroup: 78, atomRank: 2)
!2187 = !DILocation(line: 648, column: 13, scope: !2185, atomGroup: 78, atomRank: 1)
!2188 = !DILocation(line: 651, column: 18, scope: !2189, atomGroup: 80, atomRank: 2)
!2189 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 651, column: 9)
!2190 = !DILocation(line: 651, column: 18, scope: !2189, atomGroup: 80, atomRank: 1)
!2191 = !DILocation(line: 654, column: 5, scope: !1706)
!2192 = !DILocation(line: 656, column: 22, scope: !1706)
!2193 = !DILocation(line: 656, column: 12, scope: !1706)
!2194 = !DILocation(line: 656, column: 9, scope: !1706, atomGroup: 83, atomRank: 2)
!2195 = !DILocation(line: 657, column: 15, scope: !1706, atomGroup: 84, atomRank: 2)
!2196 = !DILocation(line: 658, column: 13, scope: !2197, atomGroup: 85, atomRank: 2)
!2197 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 658, column: 9)
!2198 = !DILocation(line: 658, column: 13, scope: !2197, atomGroup: 85, atomRank: 1)
!2199 = !DILocation(line: 661, column: 18, scope: !2200, atomGroup: 87, atomRank: 2)
!2200 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 661, column: 9)
!2201 = !DILocation(line: 661, column: 18, scope: !2200, atomGroup: 87, atomRank: 1)
!2202 = !DILocation(line: 664, column: 5, scope: !1706)
!2203 = !DILocation(line: 665, column: 5, scope: !1706)
!2204 = !DILocation(line: 666, column: 22, scope: !1706)
!2205 = !DILocation(line: 666, column: 5, scope: !1706)
!2206 = !DILocation(line: 667, column: 5, scope: !1706)
!2207 = !DILocation(line: 668, column: 5, scope: !1706)
!2208 = !DILocation(line: 669, column: 10, scope: !1706)
!2209 = !DILocation(line: 669, column: 12, scope: !1706, atomGroup: 89, atomRank: 1)
!2210 = distinct !DIAssignID()
!2211 = !DILocation(line: 670, column: 10, scope: !1706)
!2212 = !DILocation(line: 670, column: 12, scope: !1706)
!2213 = !DILocation(line: 670, column: 12, scope: !1706, atomGroup: 90, atomRank: 2)
!2214 = !DILocation(line: 670, column: 12, scope: !1706, atomGroup: 90, atomRank: 1)
!2215 = distinct !DIAssignID()
!2216 = !DILocation(line: 671, column: 5, scope: !1706)
!2217 = !DILocation(line: 672, column: 5, scope: !1706)
!2218 = !DILocation(line: 673, column: 5, scope: !1706)
!2219 = !DILocation(line: 674, column: 11, scope: !1706, atomGroup: 91, atomRank: 2)
!2220 = !DILocation(line: 675, column: 23, scope: !2221, atomGroup: 92, atomRank: 2)
!2221 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 675, column: 9)
!2222 = !DILocation(line: 675, column: 23, scope: !2221, atomGroup: 92, atomRank: 1)
!2223 = !DILocation(line: 676, column: 47, scope: !2224)
!2224 = distinct !DILexicalBlock(scope: !2221, file: !57, line: 675, column: 30)
!2225 = !DILocation(line: 676, column: 9, scope: !2224)
!2226 = !DILocation(line: 677, column: 9, scope: !2224)
!2227 = !DILocation(line: 678, column: 5, scope: !2224)
!2228 = !DILocation(line: 679, column: 9, scope: !2229)
!2229 = distinct !DILexicalBlock(scope: !2221, file: !57, line: 678, column: 12)
!2230 = !DILocation(line: 681, column: 16, scope: !2231, atomGroup: 93, atomRank: 2)
!2231 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 681, column: 9)
!2232 = !DILocation(line: 681, column: 16, scope: !2231, atomGroup: 93, atomRank: 1)
!2233 = !DILocation(line: 683, column: 13, scope: !2234)
!2234 = distinct !DILexicalBlock(scope: !2231, file: !57, line: 681, column: 25)
!2235 = !DILocation(line: 683, column: 32, scope: !2234)
!2236 = !DILocation(line: 683, column: 48, scope: !2234, atomGroup: 95, atomRank: 2)
!2237 = !DILocation(line: 684, column: 30, scope: !2234)
!2238 = !DILocation(line: 684, column: 39, scope: !2234)
!2239 = !DILocation(line: 684, column: 43, scope: !2234, atomGroup: 96, atomRank: 2)
!2240 = !DILocation(line: 685, column: 17, scope: !2241, atomGroup: 97, atomRank: 2)
!2241 = distinct !DILexicalBlock(scope: !2234, file: !57, line: 685, column: 13)
!2242 = !DILocation(line: 685, column: 17, scope: !2241, atomGroup: 97, atomRank: 1)
!2243 = !DILocation(line: 688, column: 15, scope: !2244, atomGroup: 99, atomRank: 2)
!2244 = distinct !DILexicalBlock(scope: !2234, file: !57, line: 688, column: 13)
!2245 = !DILocation(line: 688, column: 15, scope: !2244, atomGroup: 99, atomRank: 1)
!2246 = !DILocation(line: 692, column: 5, scope: !2234)
!2247 = !DILocation(line: 0, scope: !2231)
!2248 = !DILocation(line: 695, column: 5, scope: !1706)
!2249 = !DILocation(line: 696, column: 16, scope: !2250, atomGroup: 101, atomRank: 2)
!2250 = distinct !DILexicalBlock(scope: !1706, file: !57, line: 696, column: 9)
!2251 = !DILocation(line: 696, column: 16, scope: !2250, atomGroup: 101, atomRank: 1)
!2252 = !DILocation(line: 697, column: 9, scope: !2253, atomGroup: 102, atomRank: 1)
!2253 = distinct !DILexicalBlock(scope: !2250, file: !57, line: 696, column: 30)
!2254 = !DILocation(line: 699, column: 20, scope: !2255, atomGroup: 103, atomRank: 1)
!2255 = distinct !DILexicalBlock(scope: !2253, file: !57, line: 697, column: 24)
!2256 = distinct !DIAssignID()
!2257 = !DILocation(line: 700, column: 27, scope: !2255, atomGroup: 104, atomRank: 2)
!2258 = !DILocation(line: 700, column: 18, scope: !2255)
!2259 = !DILocation(line: 700, column: 20, scope: !2255, atomGroup: 104, atomRank: 1)
!2260 = distinct !DIAssignID()
!2261 = !DILocation(line: 701, column: 28, scope: !2255)
!2262 = !DILocation(line: 701, column: 22, scope: !2255, atomGroup: 105, atomRank: 2)
!2263 = distinct !DIAssignID()
!2264 = distinct !DIAssignID()
!2265 = !DILocation(line: 703, column: 13, scope: !2255, atomGroup: 107, atomRank: 1)
!2266 = !DILocation(line: 705, column: 28, scope: !2255)
!2267 = !DILocation(line: 705, column: 22, scope: !2255, atomGroup: 108, atomRank: 2)
!2268 = !DILocation(line: 705, column: 20, scope: !2255, atomGroup: 108, atomRank: 1)
!2269 = distinct !DIAssignID()
!2270 = !DILocation(line: 706, column: 18, scope: !2255)
!2271 = !DILocation(line: 706, column: 20, scope: !2255, atomGroup: 109, atomRank: 1)
!2272 = distinct !DIAssignID()
!2273 = !DILocation(line: 707, column: 27, scope: !2255, atomGroup: 110, atomRank: 2)
!2274 = !DILocation(line: 709, column: 13, scope: !2255, atomGroup: 112, atomRank: 1)
!2275 = !DILocation(line: 711, column: 27, scope: !2255, atomGroup: 113, atomRank: 2)
!2276 = !DILocation(line: 711, column: 20, scope: !2255, atomGroup: 113, atomRank: 1)
!2277 = distinct !DIAssignID()
!2278 = !DILocation(line: 712, column: 28, scope: !2255)
!2279 = !DILocation(line: 712, column: 22, scope: !2255, atomGroup: 114, atomRank: 2)
!2280 = !DILocation(line: 712, column: 18, scope: !2255)
!2281 = !DILocation(line: 712, column: 20, scope: !2255, atomGroup: 114, atomRank: 1)
!2282 = distinct !DIAssignID()
!2283 = !DILocation(line: 715, column: 13, scope: !2255, atomGroup: 117, atomRank: 1)
!2284 = !DILocation(line: 0, scope: !2255)
!2285 = !DILocation(line: 718, column: 9, scope: !2253)
!2286 = !DILocation(line: 719, column: 17, scope: !2253, atomGroup: 119, atomRank: 2)
!2287 = !DILocation(line: 720, column: 13, scope: !2288)
!2288 = distinct !DILexicalBlock(scope: !2253, file: !57, line: 720, column: 13)
!2289 = !DILocation(line: 720, column: 61, scope: !2288, atomGroup: 120, atomRank: 2)
!2290 = !DILocation(line: 720, column: 61, scope: !2288, atomGroup: 120, atomRank: 1)
!2291 = !DILocation(line: 723, column: 44, scope: !2253)
!2292 = !DILocation(line: 0, scope: !1695, inlinedAt: !2293)
!2293 = distinct !DILocation(line: 723, column: 17, scope: !2253)
!2294 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2293, atomGroup: 1, atomRank: 2)
!2295 = !DILocation(line: 470, column: 11, scope: !1700, inlinedAt: !2293, atomGroup: 1, atomRank: 1)
!2296 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2293, atomGroup: 3, atomRank: 2)
!2297 = !DILocation(line: 473, column: 11, scope: !1703, inlinedAt: !2293, atomGroup: 3, atomRank: 1)
!2298 = !DILocation(line: 724, column: 27, scope: !2253, atomGroup: 123, atomRank: 2)
!2299 = !DILocation(line: 725, column: 17, scope: !2300)
!2300 = distinct !DILexicalBlock(scope: !2253, file: !57, line: 725, column: 13)
!2301 = !DILocation(line: 725, column: 15, scope: !2300, atomGroup: 124, atomRank: 2)
!2302 = !DILocation(line: 725, column: 15, scope: !2300, atomGroup: 124, atomRank: 1)
!2303 = !DILocation(line: 726, column: 23, scope: !2304, atomGroup: 125, atomRank: 2)
!2304 = distinct !DILexicalBlock(scope: !2305, file: !57, line: 726, column: 17)
!2305 = distinct !DILexicalBlock(scope: !2300, file: !57, line: 725, column: 41)
!2306 = !DILocation(line: 726, column: 17, scope: !2304, atomGroup: 125, atomRank: 1)
!2307 = !DILocation(line: 729, column: 23, scope: !2305, atomGroup: 127, atomRank: 2)
!2308 = !DILocation(line: 730, column: 19, scope: !2305, atomGroup: 128, atomRank: 2)
!2309 = !DILocation(line: 731, column: 24, scope: !2310, atomGroup: 129, atomRank: 2)
!2310 = distinct !DILexicalBlock(scope: !2305, file: !57, line: 731, column: 17)
!2311 = !DILocation(line: 731, column: 24, scope: !2310, atomGroup: 129, atomRank: 1)
!2312 = !DILocation(line: 732, column: 47, scope: !2313)
!2313 = distinct !DILexicalBlock(scope: !2310, file: !57, line: 731, column: 31)
!2314 = !DILocation(line: 732, column: 55, scope: !2313)
!2315 = !DILocation(line: 732, column: 63, scope: !2313)
!2316 = !DILocation(line: 732, column: 17, scope: !2313)
!2317 = !DILocation(line: 733, column: 17, scope: !2313)
!2318 = !DILocation(line: 734, column: 17, scope: !2313)
!2319 = !DILocation(line: 735, column: 13, scope: !2313)
!2320 = !DILocation(line: 736, column: 17, scope: !2321)
!2321 = distinct !DILexicalBlock(scope: !2310, file: !57, line: 735, column: 20)
!2322 = !DILocation(line: 740, column: 46, scope: !1706)
!2323 = !DILocation(line: 740, column: 15, scope: !1706)
!2324 = !DILocation(line: 740, column: 5, scope: !1706)
!2325 = !DILocation(line: 741, column: 5, scope: !1706)
!2326 = !DILocation(line: 742, column: 11, scope: !1706)
!2327 = !DILocation(line: 742, column: 17, scope: !1706)
!2328 = !DILocation(line: 742, column: 17, scope: !1706, atomGroup: 130, atomRank: 2)
!2329 = !DILocation(line: 742, column: 17, scope: !1706, atomGroup: 130, atomRank: 1)
!2330 = !DILocation(line: 743, column: 5, scope: !1706)
!2331 = !DILocation(line: 744, column: 5, scope: !1706)
!2332 = !DILocation(line: 745, column: 1, scope: !1706)
!2333 = !DILocation(line: 745, column: 1, scope: !1706, atomGroup: 131, atomRank: 1)
!2334 = !DISubprogram(name: "Vec4_Lerp", scope: !57, file: !57, line: 41, type: !1667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2335 = !DISubprogram(name: "Quat_SetIdentity", scope: !5, file: !5, line: 30, type: !2336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2336 = !DISubroutineType(types: !2337)
!2337 = !{null, !1673}
!2338 = !DISubprogram(name: "Quat_Slerp", scope: !5, file: !5, line: 40, type: !2339, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2339 = !DISubroutineType(types: !2340)
!2340 = !{null, !1673, !1673, !1673, !9}
!2341 = !DISubprogram(name: "Quat_LimitAngle", scope: !5, file: !5, line: 42, type: !2342, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2342 = !DISubroutineType(types: !2343)
!2343 = !{null, !1673, !1673, !9}
!2344 = !DISubprogram(name: "Quat_GetAngle", scope: !5, file: !5, line: 36, type: !2345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2345 = !DISubroutineType(types: !2346)
!2346 = !{!9, !1673}
!2347 = !DISubprogram(name: "Vec3_Dot", scope: !57, file: !57, line: 28, type: !2348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2348 = !DISubroutineType(types: !2349)
!2349 = !{!196, !375, !375}
!2350 = !DISubprogram(name: "Quat_FromAxisAngle", scope: !5, file: !5, line: 31, type: !2351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2351 = !DISubroutineType(types: !2352)
!2352 = !{null, !1673, !9, !9, !9, !9}
!2353 = !DISubprogram(name: "Quat_SlerpIdentity", scope: !5, file: !5, line: 35, type: !2342, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

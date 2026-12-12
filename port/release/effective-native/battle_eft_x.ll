; ModuleID = '/src/src/battle/eft_x.c'
source_filename = "/src/src/battle/eft_x.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftPart10Ptcl = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, [4 x %struct.Vec4], %struct.Vec4, %struct.Vec4, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, [3 x float], [3 x float], float, float, float, float, float, float, float, float, float, i32, i32, i32, i32 }
%struct.Vec4 = type { float, float, float, float }
%struct.EftXIVec = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftXVert = type { %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftXTexEntry = type { i64, i64 }

@gEftPart10Mgr = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gEftPart10Class = external global [6 x i32], align 16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_LinkGroup(ptr noundef captures(none) %0, ptr noundef captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !119 {
    #dbg_value(ptr %0, !185, !DIExpression(), !188)
    #dbg_value(ptr %1, !186, !DIExpression(), !188)
    #dbg_value(ptr %2, !187, !DIExpression(), !188)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !189
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !191
  br i1 %5, label %6, label %8, !dbg !192

6:                                                ; preds = %3
  %7 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !193
  store ptr addrspace(271) %7, ptr %0, align 4, !dbg !195
  br label %13, !dbg !196

8:                                                ; preds = %3
  %9 = load ptr addrspace(271), ptr %1, align 4, !dbg !197
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !199
  store ptr addrspace(271) %9, ptr %10, align 4, !dbg !200
  %11 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !201
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !202
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 4, !dbg !203
  br label %13

13:                                               ; preds = %8, %6
  %14 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !204
  store ptr addrspace(271) %14, ptr %1, align 4, !dbg !204
  ret void, !dbg !205
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_UnlinkGroup(ptr noundef captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !206 {
    #dbg_value(ptr %0, !208, !DIExpression(), !214)
    #dbg_value(ptr %1, !209, !DIExpression(), !214)
    #dbg_value(ptr %2, !210, !DIExpression(), !214)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !215
    #dbg_value(ptr addrspace(271) %4, !212, !DIExpression(), !214)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !216
  br i1 %5, label %25, label %6, !dbg !218

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !219
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !220
    #dbg_value(ptr addrspace(271) %8, !211, !DIExpression(), !214)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !221
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !223
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !223
  br i1 %9, label %12, label %18, !dbg !224

12:                                               ; preds = %6
  %13 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !225
    #dbg_value(ptr %13, !210, !DIExpression(), !214)
  %14 = icmp eq ptr %13, null, !dbg !227
  br i1 %14, label %15, label %16, !dbg !229

15:                                               ; preds = %12
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !230
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !232
  br label %25, !dbg !233

16:                                               ; preds = %12
  store ptr addrspace(271) %11, ptr %0, align 4, !dbg !234
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !236
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !237
  br label %25

18:                                               ; preds = %6
    #dbg_value(ptr addrspace(271) %11, !212, !DIExpression(), !214)
  %19 = icmp eq ptr addrspace(271) %11, null, !dbg !238
  br i1 %19, label %20, label %22, !dbg !241

20:                                               ; preds = %18
  store ptr addrspace(271) %8, ptr %1, align 4, !dbg !242
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !244
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !245
  br label %25, !dbg !246

22:                                               ; preds = %18
    #dbg_value(ptr addrspace(271) %11, !213, !DIExpression(), !214)
    #dbg_value(ptr addrspace(271) %8, !212, !DIExpression(), !214)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !247
  store ptr addrspace(271) %8, ptr addrspace(271) %23, align 4, !dbg !249
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !250
  store ptr addrspace(271) %11, ptr addrspace(271) %24, align 4, !dbg !251
  br label %25

25:                                               ; preds = %16, %15, %22, %20, %3
  ret void, !dbg !252
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_Emit(ptr noundef %0, ptr noundef captures(none) %1, float noundef %2, float noundef %3) local_unnamed_addr #2 !dbg !253 {
    #dbg_value(ptr %0, !461, !DIExpression(), !473)
    #dbg_value(ptr %1, !462, !DIExpression(), !473)
    #dbg_value(float %2, !463, !DIExpression(), !473)
    #dbg_value(float %3, !464, !DIExpression(), !473)
  %5 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !474
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 53412, !dbg !476
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !476
  %8 = icmp sgt i32 %7, 149, !dbg !477
  br i1 %8, label %9, label %13, !dbg !478

9:                                                ; preds = %4
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !479
  %10 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !481
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 53412
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !482
  br label %13, !dbg !483

13:                                               ; preds = %9, %4
  %14 = phi i32 [ %12, %9 ], [ %7, %4 ], !dbg !482
  %15 = phi ptr addrspace(271) [ %10, %9 ], [ %5, %4 ], !dbg !481
  %16 = trunc i32 %14 to i8, !dbg !484
    #dbg_value(i8 %16, !468, !DIExpression(), !473)
  br label %17, !dbg !485

17:                                               ; preds = %63, %13
  %18 = phi ptr addrspace(271) [ %15, %13 ], [ %64, %63 ]
  %19 = phi i8 [ %16, %13 ], [ %25, %63 ], !dbg !473
    #dbg_value(i8 %19, !468, !DIExpression(), !473)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 3008, !dbg !486
  %21 = zext i8 %19 to i32, !dbg !487
  %22 = getelementptr inbounds nuw %struct.EftPart10Ptcl, ptr addrspace(271) %20, i32 %21, !dbg !487
    #dbg_value(ptr addrspace(271) %22, !465, !DIExpression(), !473)
  %23 = add i8 %19, 1, !dbg !488
    #dbg_value(i8 %23, !468, !DIExpression(), !473)
  %24 = icmp ugt i8 %23, -107, !dbg !489
  %25 = select i1 %24, i8 0, i8 %23, !dbg !491
    #dbg_value(i8 %25, !468, !DIExpression(), !473)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 320, !dbg !492
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !492
  %28 = icmp eq i32 %27, 0, !dbg !493
  br i1 %28, label %29, label %63, !dbg !494

29:                                               ; preds = %17
  %30 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !495
  %31 = tail call i32 @EftPart10_InitPtcl(ptr noundef %30, ptr noundef %0) #9, !dbg !496
  %32 = icmp eq i32 %31, 0, !dbg !497
  br i1 %32, label %33, label %35, !dbg !498

33:                                               ; preds = %29
  %34 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !499
  br label %63, !dbg !498

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 320
  %37 = tail call float @Port_cosf(float noundef %2) #10, !dbg !500
    #dbg_value(float %37, !469, !DIExpression(), !501)
  %38 = tail call float @Port_sinf(float noundef %3) #10, !dbg !502
  %39 = fmul float %37, %38, !dbg !503
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !504
  store float %39, ptr addrspace(271) %40, align 4, !dbg !505
  %41 = tail call float @Port_cosf(float noundef %3) #10, !dbg !506
  %42 = fmul float %37, %41, !dbg !507
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 20, !dbg !508
  store float %42, ptr addrspace(271) %43, align 4, !dbg !509
  %44 = tail call float @Port_sinf(float noundef %2) #10, !dbg !510
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 24, !dbg !511
  store float %44, ptr addrspace(271) %45, align 4, !dbg !512
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 28, !dbg !513
  store float 1.000000e+00, ptr addrspace(271) %46, align 4, !dbg !514
  %47 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !515
  tail call void @Vec4_Copy(ptr noundef %30, ptr noundef %47) #10, !dbg !516
  %48 = load i32, ptr addrspace(271) %36, align 4, !dbg !517
  %49 = or i32 %48, 1, !dbg !518
  store i32 %49, ptr addrspace(271) %36, align 4, !dbg !519
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !520
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !521
    #dbg_value(ptr %50, !522, !DIExpression(), !531)
    #dbg_value(ptr %51, !529, !DIExpression(), !531)
    #dbg_value(ptr %30, !530, !DIExpression(), !531)
  %52 = load ptr addrspace(271), ptr %50, align 4, !dbg !533
  %53 = icmp eq ptr addrspace(271) %52, null, !dbg !535
  br i1 %53, label %54, label %55, !dbg !536

54:                                               ; preds = %35
  store ptr addrspace(271) %22, ptr %50, align 4, !dbg !537
  br label %59, !dbg !539

55:                                               ; preds = %35
  %56 = load ptr addrspace(271), ptr %51, align 4, !dbg !540
  %57 = getelementptr inbounds nuw i8, ptr %30, i64 328, !dbg !542
  store ptr addrspace(271) %56, ptr %57, align 4, !dbg !543
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 324, !dbg !544
  store ptr addrspace(271) %22, ptr addrspace(271) %58, align 4, !dbg !545
  br label %59

59:                                               ; preds = %54, %55
  store ptr addrspace(271) %22, ptr %51, align 4, !dbg !546
  %60 = zext i8 %25 to i32, !dbg !547
  %61 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !548
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 53412, !dbg !549
  store i32 %60, ptr addrspace(271) %62, align 4, !dbg !550
  br label %69

63:                                               ; preds = %33, %17
  %64 = phi ptr addrspace(271) [ %34, %33 ], [ %18, %17 ], !dbg !499
  %65 = zext i8 %25 to i32, !dbg !551
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 53412, !dbg !552
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !552
  %68 = icmp eq i32 %67, %65, !dbg !553
  br i1 %68, label %69, label %17, !dbg !554, !llvm.loop !555

69:                                               ; preds = %63, %59
  ret void, !dbg !557
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftPart10_InitPtcl(ptr noundef %0, ptr noundef readonly %1) local_unnamed_addr #2 !dbg !558 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !569
    #dbg_assign(i1 poison, !566, !DIExpression(), !569, ptr %3, !DIExpression(), !570)
    #dbg_value(ptr %0, !562, !DIExpression(), !570)
    #dbg_value(ptr %1, !563, !DIExpression(), !570)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !571
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !572
    #dbg_value(ptr addrspace(271) %5, !564, !DIExpression(), !570)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !573
  tail call void @Vec4_Set(ptr noundef %0, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !574
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !575
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 312, !dbg !576
  %8 = load float, ptr %7, align 8, !dbg !577
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !578
  %10 = load float, ptr %9, align 8, !dbg !579
  tail call void @Vec4_Set(ptr noundef nonnull %6, float noundef %8, float noundef %10, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !580
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 288, !dbg !581
  %12 = load float, ptr %11, align 8, !dbg !582
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 272, !dbg !583
  %14 = load float, ptr %13, align 8, !dbg !584
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 280, !dbg !585
  %16 = load float, ptr %15, align 8, !dbg !586
  %17 = fadd float %14, %16, !dbg !587
  %18 = tail call float @Rand_FloatRange(float noundef %14, float noundef %17) #10, !dbg !588
  %19 = fadd float %12, %18, !dbg !589
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !590
  store float %19, ptr %20, align 4, !dbg !591
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 296, !dbg !592
  %22 = load float, ptr %21, align 8, !dbg !593
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 304, !dbg !594
  %24 = load float, ptr %23, align 8, !dbg !595
  %25 = fadd float %22, %24, !dbg !596
  %26 = tail call float @Rand_FloatRange(float noundef %22, float noundef %25) #10, !dbg !597
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !598
  store float %26, ptr %27, align 4, !dbg !599
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !600
  %29 = load float, ptr %28, align 8, !dbg !600
  %30 = fmul float %26, %29, !dbg !601
  store float %30, ptr %27, align 4, !dbg !602
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 328, !dbg !603
  %32 = load float, ptr %31, align 8, !dbg !604
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 336, !dbg !605
  %34 = load float, ptr %33, align 8, !dbg !606
  %35 = fadd float %32, %34, !dbg !607
  %36 = tail call float @Rand_FloatRange(float noundef %32, float noundef %35) #10, !dbg !608
  %37 = fmul float %36, 3.000000e+01, !dbg !609
    #dbg_value(float %37, !567, !DIExpression(), !570)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !610
  store float 0.000000e+00, ptr %38, align 4, !dbg !611
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !612
  store float %37, ptr %39, align 4, !dbg !613
  %40 = fcmp ugt float %37, 0.000000e+00, !dbg !614
  br i1 %40, label %41, label %313, !dbg !616

41:                                               ; preds = %2
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 344, !dbg !617
  %43 = load float, ptr %42, align 8, !dbg !618
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 352, !dbg !619
  %45 = load float, ptr %44, align 8, !dbg !620
  %46 = fadd float %43, %45, !dbg !621
  %47 = tail call float @Rand_FloatRange(float noundef %43, float noundef %46) #10, !dbg !622
  %48 = fmul float %47, 3.000000e+01, !dbg !623
    #dbg_value(float %48, !568, !DIExpression(), !570)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !624
  store i32 0, ptr %49, align 4, !dbg !625
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 324, !dbg !626
  store ptr addrspace(271) null, ptr %50, align 4, !dbg !627
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 328, !dbg !628
  store ptr addrspace(271) null, ptr %51, align 4, !dbg !629
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !630
  store float 0.000000e+00, ptr %52, align 4, !dbg !631
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !632
  store float 0.000000e+00, ptr %53, align 4, !dbg !633
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !634
  store float %48, ptr %54, align 4, !dbg !635
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !636
  %56 = load float, ptr %55, align 8, !dbg !637
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !638
  %58 = load float, ptr %57, align 8, !dbg !639
  %59 = fadd float %56, %58, !dbg !640
  %60 = tail call float @Rand_FloatRange(float noundef %56, float noundef %59) #10, !dbg !641
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 656, !dbg !642
  %62 = load float, ptr %61, align 8, !dbg !642
  %63 = fadd float %60, %62, !dbg !643
  %64 = fmul float %63, 0x401921FB40000000, !dbg !644
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !645
  store float %64, ptr %65, align 4, !dbg !646
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !647
  %67 = load float, ptr %66, align 8, !dbg !648
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 200, !dbg !649
  %69 = load float, ptr %68, align 8, !dbg !650
  %70 = fadd float %67, %69, !dbg !651
  %71 = tail call float @Rand_FloatRange(float noundef %67, float noundef %70) #10, !dbg !652
  %72 = fmul float %71, 0x400921FB40000000, !dbg !653
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !654
  store float %72, ptr %73, align 4, !dbg !655
  %74 = getelementptr inbounds nuw i8, ptr %1, i64 208, !dbg !656
  %75 = load float, ptr %74, align 8, !dbg !657
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 216, !dbg !658
  %77 = load float, ptr %76, align 8, !dbg !659
  %78 = fadd float %75, %77, !dbg !660
  %79 = tail call float @Rand_FloatRange(float noundef %75, float noundef %78) #10, !dbg !661
  %80 = fmul float %79, 0x400921FB40000000, !dbg !662
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !663
  store float %80, ptr %81, align 4, !dbg !664
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 224, !dbg !665
  %83 = load float, ptr %82, align 8, !dbg !666
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 232, !dbg !667
  %85 = load float, ptr %84, align 8, !dbg !668
  %86 = fadd float %83, %85, !dbg !669
  %87 = tail call float @Rand_FloatRange(float noundef %83, float noundef %86) #10, !dbg !670
  %88 = fmul float %87, 0x400921FB40000000, !dbg !671
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !672
  store float %88, ptr %89, align 4, !dbg !673
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 500, !dbg !674
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !674
  %92 = and i32 %91, 4, !dbg !676
  %93 = icmp eq i32 %92, 0, !dbg !677
  br i1 %93, label %101, label %94, !dbg !678

94:                                               ; preds = %41
  %95 = tail call i32 @Port_Rand() #10, !dbg !679
  %96 = and i32 %95, 1, !dbg !682
  %97 = icmp eq i32 %96, 0, !dbg !683
  br i1 %97, label %98, label %101, !dbg !684

98:                                               ; preds = %94
  %99 = load float, ptr %89, align 4, !dbg !685
  %100 = fneg float %99, !dbg !687
  store float %100, ptr %89, align 4, !dbg !688
  br label %101, !dbg !689

101:                                              ; preds = %94, %98, %41
  %102 = load i32, ptr addrspace(271) %90, align 4, !dbg !690
  %103 = and i32 %102, 2, !dbg !692
  %104 = icmp eq i32 %103, 0, !dbg !693
  br i1 %104, label %113, label %105, !dbg !694

105:                                              ; preds = %101
  %106 = load float, ptr %89, align 4, !dbg !695
  %107 = fcmp olt float %106, 0.000000e+00, !dbg !696
  br i1 %107, label %108, label %113, !dbg !697

108:                                              ; preds = %105
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !698
  tail call void @Vec4_Set(ptr noundef nonnull %109, float noundef 9.843750e-01, float noundef 1.562500e-02, float noundef 1.562500e-02, float noundef 1.562500e-02) #10, !dbg !700
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !701
  tail call void @Vec4_Set(ptr noundef nonnull %110, float noundef 9.843750e-01, float noundef 9.843750e-01, float noundef 1.562500e-02, float noundef 9.843750e-01) #10, !dbg !702
  %111 = load i32, ptr %49, align 4, !dbg !703
  %112 = or i32 %111, 512, !dbg !704
  store i32 %112, ptr %49, align 4, !dbg !705
  br label %116, !dbg !706

113:                                              ; preds = %105, %101
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !707
  tail call void @Vec4_Set(ptr noundef nonnull %114, float noundef 1.562500e-02, float noundef 1.562500e-02, float noundef 1.562500e-02, float noundef 9.843750e-01) #10, !dbg !709
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !710
  tail call void @Vec4_Set(ptr noundef nonnull %115, float noundef 9.843750e-01, float noundef 1.562500e-02, float noundef 9.843750e-01, float noundef 9.843750e-01) #10, !dbg !711
  br label %116

116:                                              ; preds = %113, %108
  %117 = load i32, ptr addrspace(271) %90, align 4, !dbg !712
  %118 = and i32 %117, 16, !dbg !714
  %119 = icmp eq i32 %118, 0, !dbg !715
  br i1 %119, label %127, label %120, !dbg !716

120:                                              ; preds = %116
  %121 = getelementptr inbounds nuw i8, ptr %1, i64 924, !dbg !717
  %122 = load float, ptr %121, align 4, !dbg !717
  %123 = fadd float %122, -1.000000e+00, !dbg !719
  %124 = fptosi float %123 to i32, !dbg !720
  %125 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef %124) #10, !dbg !721
  %126 = sitofp i32 %125 to float, !dbg !722
  br label %127, !dbg !723

127:                                              ; preds = %116, %120
  %128 = phi float [ %126, %120 ], [ 0.000000e+00, %116 ], !dbg !724
  %129 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !724
  store float %128, ptr %129, align 4, !dbg !724
  %130 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !725
  %131 = load float, ptr %130, align 8, !dbg !726
  %132 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !727
  %133 = load float, ptr %132, align 8, !dbg !728
  %134 = fadd float %131, %133, !dbg !729
  %135 = tail call float @Rand_FloatRange(float noundef %131, float noundef %134) #10, !dbg !730
    #dbg_value(float %135, !565, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !570)
  %136 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !731
  %137 = load float, ptr %136, align 4, !dbg !731
  %138 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !732
  %139 = load float, ptr %138, align 4, !dbg !732
  %140 = fadd float %137, %139, !dbg !733
  %141 = tail call float @Rand_FloatRange(float noundef %137, float noundef %140) #10, !dbg !734
    #dbg_value(float %141, !565, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !570)
  %142 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !735
  %143 = load float, ptr %142, align 8, !dbg !735
  %144 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !736
  %145 = load float, ptr %144, align 8, !dbg !736
  %146 = fadd float %143, %145, !dbg !737
  %147 = tail call float @Rand_FloatRange(float noundef %143, float noundef %146) #10, !dbg !738
    #dbg_value(float %147, !565, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !570)
  %148 = fsub float %141, %135, !dbg !739
  %149 = load float, ptr %39, align 4, !dbg !740
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 496, !dbg !741
  %151 = load float, ptr addrspace(271) %150, align 4, !dbg !741
  %152 = fmul float %149, %151, !dbg !742
  %153 = fdiv float %148, %152, !dbg !743
  %154 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !744
  store float %153, ptr %154, align 4, !dbg !745
  %155 = fsub float %147, %141, !dbg !746
  %156 = load float, ptr addrspace(271) %150, align 4, !dbg !747
  %157 = fsub float 1.000000e+00, %156, !dbg !748
  %158 = fmul float %149, %157, !dbg !749
  %159 = fdiv float %155, %158, !dbg !750
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !751
  store float %159, ptr %160, align 4, !dbg !752
  %161 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !753
  store float %135, ptr %161, align 4, !dbg !754
  %162 = load i32, ptr addrspace(271) %90, align 4, !dbg !755
  %163 = and i32 %162, 128, !dbg !757
  %164 = icmp eq i32 %163, 0, !dbg !758
  br i1 %164, label %179, label %165, !dbg !759

165:                                              ; preds = %127
  %166 = getelementptr inbounds nuw i8, ptr %1, i64 376, !dbg !760
  %167 = load float, ptr %166, align 8, !dbg !762
  %168 = fmul float %167, 3.000000e+01, !dbg !763
  %169 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !764
  store float %168, ptr %169, align 4, !dbg !765
  %170 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !766
  store float 0.000000e+00, ptr %170, align 4, !dbg !767
  %171 = getelementptr inbounds nuw i8, ptr %1, i64 360, !dbg !768
  %172 = getelementptr inbounds nuw i8, ptr %1, i64 364, !dbg !769
  %173 = load float, ptr %172, align 4, !dbg !769
  %174 = load float, ptr %171, align 8, !dbg !770
  %175 = fsub float %173, %174, !dbg !771
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !772
  store float %175, ptr %176, align 4, !dbg !773
  %177 = load float, ptr %171, align 8, !dbg !774
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !775
  store float %177, ptr %178, align 4, !dbg !776
  br label %179, !dbg !777

179:                                              ; preds = %127, %165
  %180 = phi float [ %177, %165 ], [ 1.000000e+00, %127 ], !dbg !778
  %181 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !778
  store float %180, ptr %181, align 4, !dbg !778
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 525, !dbg !779
  %183 = load i8, ptr addrspace(271) %182, align 1, !dbg !779
  switch i8 %183, label %188 [
    i8 2, label %184
    i8 1, label %191
  ], !dbg !781

184:                                              ; preds = %179
  %185 = tail call i32 @Port_Rand() #10, !dbg !782
  %186 = and i32 %185, 1, !dbg !785
  %187 = icmp eq i32 %186, 0, !dbg !786
  br i1 %187, label %188, label %191, !dbg !787

188:                                              ; preds = %179, %184
  %189 = load i32, ptr %49, align 4, !dbg !788
  %190 = or i32 %189, 128, !dbg !788
  store i32 %190, ptr %49, align 4, !dbg !788
  br label %191, !dbg !789

191:                                              ; preds = %188, %179, %184
  %192 = load float, ptr %39, align 4, !dbg !789
  %193 = getelementptr inbounds nuw i8, ptr %1, i64 592, !dbg !790
  %194 = load float, ptr %193, align 8, !dbg !791
  %195 = getelementptr inbounds nuw i8, ptr %1, i64 584, !dbg !792
  %196 = load float, ptr %195, align 8, !dbg !793
  %197 = fsub float %194, %196, !dbg !794
  %198 = fmul float %192, %197, !dbg !795
  %199 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !796
  store float %198, ptr %199, align 4, !dbg !797
  %200 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !798
  store float 0.000000e+00, ptr %200, align 4, !dbg !799
  %201 = fcmp ugt float %198, 0.000000e+00, !dbg !800
  br i1 %201, label %203, label %202, !dbg !802

202:                                              ; preds = %191
  store float %192, ptr %199, align 4, !dbg !803
  br label %203, !dbg !805

203:                                              ; preds = %202, %191
  %204 = getelementptr inbounds nuw i8, ptr %1, i64 400, !dbg !806
  %205 = load float, ptr %204, align 8, !dbg !807
  %206 = getelementptr inbounds nuw i8, ptr %1, i64 432, !dbg !808
  %207 = load float, ptr %206, align 8, !dbg !809
  %208 = fadd float %205, %207, !dbg !810
  %209 = tail call float @Rand_FloatRange(float noundef %205, float noundef %208) #10, !dbg !811
  %210 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !812
  store float %209, ptr %210, align 4, !dbg !813
  %211 = getelementptr inbounds nuw i8, ptr %1, i64 404, !dbg !814
  %212 = load float, ptr %211, align 4, !dbg !814
  %213 = getelementptr inbounds nuw i8, ptr %1, i64 436, !dbg !815
  %214 = load float, ptr %213, align 4, !dbg !815
  %215 = fadd float %212, %214, !dbg !816
  %216 = tail call float @Rand_FloatRange(float noundef %212, float noundef %215) #10, !dbg !817
  %217 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !818
  store float %216, ptr %217, align 4, !dbg !819
  %218 = getelementptr inbounds nuw i8, ptr %1, i64 408, !dbg !820
  %219 = load float, ptr %218, align 8, !dbg !820
  %220 = getelementptr inbounds nuw i8, ptr %1, i64 440, !dbg !821
  %221 = load float, ptr %220, align 8, !dbg !821
  %222 = fadd float %219, %221, !dbg !822
  %223 = tail call float @Rand_FloatRange(float noundef %219, float noundef %222) #10, !dbg !823
  %224 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !824
  store float %223, ptr %224, align 4, !dbg !825
  %225 = getelementptr inbounds nuw i8, ptr %1, i64 412, !dbg !826
  %226 = load float, ptr %225, align 4, !dbg !826
  %227 = getelementptr inbounds nuw i8, ptr %1, i64 444, !dbg !827
  %228 = load float, ptr %227, align 4, !dbg !827
  %229 = fadd float %226, %228, !dbg !828
  %230 = tail call float @Rand_FloatRange(float noundef %226, float noundef %229) #10, !dbg !829
  %231 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !830
  store float %230, ptr %231, align 4, !dbg !831
  %232 = getelementptr inbounds nuw i8, ptr %1, i64 464, !dbg !832
  %233 = load float, ptr %232, align 8, !dbg !833
  %234 = getelementptr inbounds nuw i8, ptr %1, i64 496, !dbg !834
  %235 = load float, ptr %234, align 8, !dbg !835
  %236 = fadd float %233, %235, !dbg !836
  %237 = tail call float @Rand_FloatRange(float noundef %233, float noundef %236) #10, !dbg !837
  store float %237, ptr %3, align 4, !dbg !838, !DIAssignID !839
    #dbg_assign(float %237, !566, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !839, ptr %3, !DIExpression(), !570)
  %238 = getelementptr inbounds nuw i8, ptr %1, i64 468, !dbg !840
  %239 = load float, ptr %238, align 4, !dbg !840
  %240 = getelementptr inbounds nuw i8, ptr %1, i64 500, !dbg !841
  %241 = load float, ptr %240, align 4, !dbg !841
  %242 = fadd float %239, %241, !dbg !842
  %243 = tail call float @Rand_FloatRange(float noundef %239, float noundef %242) #10, !dbg !843
  %244 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !844
  store float %243, ptr %244, align 4, !dbg !845, !DIAssignID !846
    #dbg_assign(float %243, !566, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !846, ptr %244, !DIExpression(), !570)
  %245 = getelementptr inbounds nuw i8, ptr %1, i64 472, !dbg !847
  %246 = load float, ptr %245, align 8, !dbg !847
  %247 = getelementptr inbounds nuw i8, ptr %1, i64 504, !dbg !848
  %248 = load float, ptr %247, align 8, !dbg !848
  %249 = fadd float %246, %248, !dbg !849
  %250 = tail call float @Rand_FloatRange(float noundef %246, float noundef %249) #10, !dbg !850
  %251 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !851
  store float %250, ptr %251, align 4, !dbg !852, !DIAssignID !853
    #dbg_assign(float %250, !566, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !853, ptr %251, !DIExpression(), !570)
  %252 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !854
  store float 0.000000e+00, ptr %252, align 4, !dbg !855, !DIAssignID !856
    #dbg_assign(float 0.000000e+00, !566, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !856, ptr %252, !DIExpression(), !570)
  tail call void @Vec4_Clamp(ptr noundef nonnull %210, ptr noundef nonnull %210, float noundef 0.000000e+00, float noundef 2.550000e+02) #10, !dbg !857
  call void @Vec4_Clamp(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef 0.000000e+00, float noundef 2.550000e+02) #10, !dbg !858
  %253 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !859
  call void @Vec4_Copy(ptr noundef nonnull %253, ptr noundef nonnull %210) #10, !dbg !860
  %254 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !861
  store float 0.000000e+00, ptr %254, align 4, !dbg !862
  %255 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !863
  call void @Vec3_Sub(ptr noundef nonnull %255, ptr noundef nonnull %3, ptr noundef nonnull %253) #10, !dbg !864
  %256 = load float, ptr %39, align 4, !dbg !865
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 488, !dbg !866
  %258 = load float, ptr addrspace(271) %257, align 4, !dbg !866
  %259 = fmul float %256, %258, !dbg !867
  %260 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !868
  store float %259, ptr %260, align 4, !dbg !869
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 492, !dbg !870
  %262 = load float, ptr addrspace(271) %261, align 4, !dbg !870
  %263 = fsub float 1.000000e+00, %262, !dbg !871
  %264 = fmul float %256, %263, !dbg !872
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !873
  store float %264, ptr %265, align 4, !dbg !874
  %266 = load i32, ptr addrspace(271) %90, align 4, !dbg !875
  %267 = and i32 %266, 256, !dbg !877
  %268 = icmp eq i32 %267, 0, !dbg !878
  br i1 %268, label %313, label %269, !dbg !879

269:                                              ; preds = %203
  %270 = getelementptr inbounds nuw i8, ptr %1, i64 576, !dbg !880
  %271 = load float, ptr %270, align 8, !dbg !882
  %272 = fmul float %271, 3.000000e+01, !dbg !883
  %273 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !884
  store float %272, ptr %273, align 4, !dbg !885
  %274 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !886
  store float 0.000000e+00, ptr %274, align 4, !dbg !887
  %275 = getelementptr inbounds nuw i8, ptr %1, i64 528, !dbg !888
  %276 = getelementptr inbounds nuw i8, ptr %1, i64 532, !dbg !889
  %277 = load float, ptr %276, align 4, !dbg !889
  %278 = load float, ptr %275, align 8, !dbg !890
  %279 = fsub float %277, %278, !dbg !891
  %280 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !892
  store float %279, ptr %280, align 4, !dbg !893
  %281 = getelementptr inbounds nuw i8, ptr %1, i64 544, !dbg !894
  %282 = getelementptr inbounds nuw i8, ptr %1, i64 548, !dbg !895
  %283 = load float, ptr %282, align 4, !dbg !895
  %284 = load float, ptr %281, align 8, !dbg !896
  %285 = fsub float %283, %284, !dbg !897
  %286 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !898
  store float %285, ptr %286, align 4, !dbg !899
  %287 = getelementptr inbounds nuw i8, ptr %1, i64 560, !dbg !900
  %288 = getelementptr inbounds nuw i8, ptr %1, i64 564, !dbg !901
  %289 = load float, ptr %288, align 4, !dbg !901
  %290 = load float, ptr %287, align 8, !dbg !902
  %291 = fsub float %289, %290, !dbg !903
  %292 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !904
  store float %291, ptr %292, align 4, !dbg !905
  %293 = load float, ptr %275, align 8, !dbg !906
  %294 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !907
  store float %293, ptr %294, align 4, !dbg !908
  %295 = load float, ptr %281, align 8, !dbg !909
  %296 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !910
  store float %295, ptr %296, align 4, !dbg !911
  %297 = load float, ptr %287, align 8, !dbg !912
  %298 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !913
  store float %297, ptr %298, align 4, !dbg !914
  %299 = fcmp une float %279, 0.000000e+00, !dbg !915
  br i1 %299, label %300, label %303, !dbg !917

300:                                              ; preds = %269
  %301 = load i32, ptr %49, align 4, !dbg !918
  %302 = or i32 %301, 8192, !dbg !920
  store i32 %302, ptr %49, align 4, !dbg !921
  br label %303, !dbg !922

303:                                              ; preds = %300, %269
  %304 = fcmp une float %285, 0.000000e+00, !dbg !923
  br i1 %304, label %305, label %308, !dbg !925

305:                                              ; preds = %303
  %306 = load i32, ptr %49, align 4, !dbg !926
  %307 = or i32 %306, 16384, !dbg !928
  store i32 %307, ptr %49, align 4, !dbg !929
  br label %308, !dbg !930

308:                                              ; preds = %305, %303
  %309 = fcmp une float %291, 0.000000e+00, !dbg !931
  br i1 %309, label %310, label %313, !dbg !933

310:                                              ; preds = %308
  %311 = load i32, ptr %49, align 4, !dbg !934
  %312 = or i32 %311, 32768, !dbg !936
  store i32 %312, ptr %49, align 4, !dbg !937
  br label %313, !dbg !938

313:                                              ; preds = %203, %310, %308, %2
  %314 = phi i32 [ 0, %2 ], [ 1, %308 ], [ 1, %310 ], [ 1, %203 ], !dbg !570
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !939
  ret i32 %314, !dbg !940
}

; Function Attrs: noimplicitfloat
declare !dbg !941 dso_local float @Port_cosf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !944 dso_local float @Port_sinf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !945 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_LinkPtcl(ptr noundef captures(none) %0, ptr noundef captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !523 {
    #dbg_value(ptr %0, !522, !DIExpression(), !949)
    #dbg_value(ptr %1, !529, !DIExpression(), !949)
    #dbg_value(ptr %2, !530, !DIExpression(), !949)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !950
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !951
  br i1 %5, label %6, label %8, !dbg !952

6:                                                ; preds = %3
  %7 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !953
  store ptr addrspace(271) %7, ptr %0, align 4, !dbg !954
  br label %13, !dbg !955

8:                                                ; preds = %3
  %9 = load ptr addrspace(271), ptr %1, align 4, !dbg !956
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 328, !dbg !957
  store ptr addrspace(271) %9, ptr %10, align 4, !dbg !958
  %11 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !959
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 324, !dbg !960
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 4, !dbg !961
  br label %13

13:                                               ; preds = %8, %6
  %14 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !962
  store ptr addrspace(271) %14, ptr %1, align 4, !dbg !962
  ret void, !dbg !963
}

; Function Attrs: noimplicitfloat
declare !dbg !964 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !967 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !970 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !973 dso_local i32 @Rand_IntRange(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !976 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !979 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_BuildCorners(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !982 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !991
    #dbg_assign(i1 poison, !988, !DIExpression(), !991, ptr %3, !DIExpression(), !992)
    #dbg_value(ptr %0, !986, !DIExpression(), !992)
    #dbg_value(ptr %1, !987, !DIExpression(), !992)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !993
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !994
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !995
  %6 = load float, ptr %5, align 4, !dbg !995
  %7 = fmul float %6, -5.000000e-01, !dbg !996
  tail call void @Vec4_Set(ptr noundef nonnull %4, float noundef %7, float noundef %7, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !997
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !998
  %9 = load float, ptr %5, align 4, !dbg !999
  %10 = fmul float %9, -5.000000e-01, !dbg !1000
  %11 = fmul float %9, 5.000000e-01, !dbg !1001
  tail call void @Vec4_Set(ptr noundef nonnull %8, float noundef %10, float noundef %11, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1002
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1003
  %13 = load float, ptr %5, align 4, !dbg !1004
  %14 = fmul float %13, 5.000000e-01, !dbg !1005
  %15 = fmul float %13, -5.000000e-01, !dbg !1006
  tail call void @Vec4_Set(ptr noundef nonnull %12, float noundef %14, float noundef %15, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1007
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1008
  %17 = load float, ptr %5, align 4, !dbg !1009
  %18 = fmul float %17, 5.000000e-01, !dbg !1010
  tail call void @Vec4_Set(ptr noundef nonnull %16, float noundef %18, float noundef %18, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1011
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !1012
  %20 = load float, ptr %19, align 8, !dbg !1012
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 616, !dbg !1013
  %22 = load float, ptr %21, align 8, !dbg !1013
  %23 = fmul float %20, %22, !dbg !1014
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !1015
  %25 = load float, ptr %24, align 4, !dbg !1015
  %26 = fmul float %23, %25, !dbg !1016
  tail call void @Vu0Cur_ScaleDiagUniform(float noundef %26) #10, !dbg !1017
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1018
  tail call void @Vu0Cur_Translate(ptr noundef nonnull %27) #10, !dbg !1019
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1020
  %29 = load float, ptr %28, align 4, !dbg !1020
  tail call void @Vu0Cur_RotateZ(float noundef %29) #10, !dbg !1021
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef %0) #10, !dbg !1022
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1023
  %31 = load float, ptr %30, align 4, !dbg !1023
  %32 = fneg float %31, !dbg !1024
  %33 = call float @Mathf_Asin(float noundef %32) #10, !dbg !1025
  %34 = call float @EftMath_WrapAngle(float noundef %33) #10, !dbg !1026
    #dbg_value(float %34, !989, !DIExpression(), !992)
  %35 = load float, ptr %3, align 4, !dbg !1027
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1028
  %37 = load float, ptr %36, align 4, !dbg !1028
  %38 = call float @Port_atan2f(float noundef %35, float noundef %37) #10, !dbg !1029
  %39 = call float @EftMath_WrapAngle(float noundef %38) #10, !dbg !1030
    #dbg_value(float %39, !990, !DIExpression(), !992)
  call void @Vu0Cur_RotateX(float noundef %34) #10, !dbg !1031
  call void @Vu0Cur_RotateY(float noundef %39) #10, !dbg !1032
  call void @Vu0Cur_Translate(ptr noundef %0) #10, !dbg !1033
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !1034
  call void @Vu0Cur_Translate(ptr noundef nonnull %40) #10, !dbg !1035
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %4, ptr noundef nonnull %4) #10, !dbg !1036
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %8) #10, !dbg !1037
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %12, ptr noundef nonnull %12) #10, !dbg !1038
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %16, ptr noundef nonnull %16) #10, !dbg !1039
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1040
  ret void, !dbg !1041
}

; Function Attrs: noimplicitfloat
declare !dbg !1042 dso_local void @Vu0Cur_ScaleDiagUniform(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1045 dso_local void @Vu0Cur_Translate(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1048 dso_local void @Vu0Cur_RotateZ(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1049 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1050 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1053 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1054 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1057 dso_local void @Vu0Cur_RotateX(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1058 dso_local void @Vu0Cur_RotateY(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1059 dso_local void @Vu0Cur_MulVec4(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_UnlinkPtcl(ptr noundef captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !1060 {
    #dbg_value(ptr %0, !1062, !DIExpression(), !1068)
    #dbg_value(ptr %1, !1063, !DIExpression(), !1068)
    #dbg_value(ptr %2, !1064, !DIExpression(), !1068)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !1069
    #dbg_value(ptr addrspace(271) %4, !1066, !DIExpression(), !1068)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1070
  br i1 %5, label %25, label %6, !dbg !1072

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 328, !dbg !1073
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1074
    #dbg_value(ptr addrspace(271) %8, !1065, !DIExpression(), !1068)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1075
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 324, !dbg !1077
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1077
  br i1 %9, label %12, label %18, !dbg !1078

12:                                               ; preds = %6
  %13 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1079
    #dbg_value(ptr %13, !1064, !DIExpression(), !1068)
  %14 = icmp eq ptr %13, null, !dbg !1081
  br i1 %14, label %15, label %16, !dbg !1083

15:                                               ; preds = %12
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !1084
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !1086
  br label %25, !dbg !1087

16:                                               ; preds = %12
  store ptr addrspace(271) %11, ptr %0, align 4, !dbg !1088
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 328, !dbg !1090
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !1091
  br label %25

18:                                               ; preds = %6
    #dbg_value(ptr addrspace(271) %11, !1066, !DIExpression(), !1068)
  %19 = icmp eq ptr addrspace(271) %11, null, !dbg !1092
  br i1 %19, label %20, label %22, !dbg !1095

20:                                               ; preds = %18
  store ptr addrspace(271) %8, ptr %1, align 4, !dbg !1096
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 324, !dbg !1098
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !1099
  br label %25, !dbg !1100

22:                                               ; preds = %18
    #dbg_value(ptr addrspace(271) %11, !1067, !DIExpression(), !1068)
    #dbg_value(ptr addrspace(271) %8, !1066, !DIExpression(), !1068)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 328, !dbg !1101
  store ptr addrspace(271) %8, ptr addrspace(271) %23, align 4, !dbg !1103
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 324, !dbg !1104
  store ptr addrspace(271) %11, ptr addrspace(271) %24, align 4, !dbg !1105
  br label %25

25:                                               ; preds = %16, %15, %22, %20, %3
  ret void, !dbg !1106
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_DrawQuad(ptr noundef %0, ptr dead_on_return noundef readonly captures(none) %1, ptr dead_on_return noundef readonly captures(none) %2, ptr dead_on_return noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7) local_unnamed_addr #2 !dbg !1107 {
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1151
    #dbg_assign(i1 poison, !1127, !DIExpression(), !1151, ptr %9, !DIExpression(), !1152)
  %10 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1153
    #dbg_assign(i1 poison, !1128, !DIExpression(), !1153, ptr %10, !DIExpression(), !1152)
  %11 = alloca [4 x %struct.EftXIVec], align 16, !DIAssignID !1154
    #dbg_assign(i1 poison, !1129, !DIExpression(), !1154, ptr %11, !DIExpression(), !1152)
  %12 = alloca %struct.EftXIVec, align 4, !DIAssignID !1155
    #dbg_assign(i1 poison, !1138, !DIExpression(), !1155, ptr %12, !DIExpression(), !1152)
    #dbg_value(ptr %0, !1119, !DIExpression(), !1152)
    #dbg_value(ptr %1, !1120, !DIExpression(DW_OP_deref), !1152)
    #dbg_value(ptr %2, !1121, !DIExpression(DW_OP_deref), !1152)
    #dbg_value(ptr %3, !1122, !DIExpression(DW_OP_deref), !1152)
    #dbg_value(i32 %4, !1123, !DIExpression(), !1152)
    #dbg_value(i32 %5, !1124, !DIExpression(), !1152)
    #dbg_value(i32 %6, !1125, !DIExpression(), !1152)
    #dbg_value(ptr %7, !1126, !DIExpression(), !1152)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1156
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1157
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1158
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !1159
    #dbg_value(i32 1, !1147, !DIExpression(), !1152)
  %13 = load float, ptr %1, align 16, !dbg !1160
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1161
  %15 = load float, ptr %14, align 4, !dbg !1161
  call void @Vec4_Set(ptr noundef nonnull %9, float noundef %13, float noundef %15, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1162
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !1163
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1164
  %18 = load float, ptr %17, align 8, !dbg !1164
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1165
  %20 = load float, ptr %19, align 4, !dbg !1165
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef %18, float noundef %20, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1166
  %21 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !1167
  %22 = load float, ptr %2, align 16, !dbg !1168
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1169
  %24 = load float, ptr %23, align 4, !dbg !1169
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef %22, float noundef %24, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1170
  %25 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !1171
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1172
  %27 = load float, ptr %26, align 8, !dbg !1172
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1173
  %29 = load float, ptr %28, align 4, !dbg !1173
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %27, float noundef %29, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1174
  %30 = call i32 @Vu0Cur_ProjectPointsStq(ptr noundef nonnull %11, ptr noundef nonnull %10, ptr noundef %0, ptr noundef nonnull %9, i32 noundef 4) #10, !dbg !1175
  %31 = icmp eq i32 %30, 0, !dbg !1177
  br i1 %31, label %231, label %32, !dbg !1178

32:                                               ; preds = %8
  %33 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1179
    #dbg_value(ptr addrspace(271) %33, !1139, !DIExpression(), !1152)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 144, !dbg !1180
  store ptr addrspace(271) %34, ptr @gOtCur, align 4, !dbg !1181
  %35 = icmp eq ptr addrspace(271) %33, null, !dbg !1182
  br i1 %35, label %231, label %36, !dbg !1184

36:                                               ; preds = %32
  %37 = icmp sgt i32 %4, 1, !dbg !1185
    #dbg_value(i1 %37, !1148, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1152)
  %38 = select i1 %37, i64 604, i64 92, !dbg !1186
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !1187
  store i64 %38, ptr addrspace(271) %39, align 8, !dbg !1188
  store i32 536870920, ptr addrspace(271) %33, align 8, !dbg !1189
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 8, !dbg !1190
  store i32 268435456, ptr addrspace(271) %40, align 8, !dbg !1191
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !1192
  store i32 1342177288, ptr addrspace(271) %41, align 4, !dbg !1193
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !1194
  store i64 -2017612633061949439, ptr addrspace(271) %42, align 8, !dbg !1195
  %43 = select i1 %37, i64 18599481537995120, i64 18599481537995104, !dbg !1196
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24, !dbg !1197
  store i64 %43, ptr addrspace(271) %44, align 8, !dbg !1198
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !1199
  store ptr addrspace(271) null, ptr addrspace(271) %45, align 4, !dbg !1200
  %46 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !1201
  %47 = load i32, ptr %46, align 8, !dbg !1201
  %48 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !1202
  %49 = getelementptr inbounds nuw i8, ptr %11, i64 24, !dbg !1203
  %50 = load i32, ptr %49, align 8, !dbg !1203
  %51 = add nsw i32 %50, %47, !dbg !1204
  %52 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !1205
  %53 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !1206
  %54 = load i32, ptr %53, align 8, !dbg !1206
  %55 = add nsw i32 %51, %54, !dbg !1207
  %56 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !1208
  %57 = getelementptr inbounds nuw i8, ptr %11, i64 56, !dbg !1209
  %58 = load i32, ptr %57, align 8, !dbg !1209
  %59 = add nsw i32 %55, %58, !dbg !1210
  %60 = ashr i32 %59, 10, !dbg !1211
    #dbg_value(i32 %60, !1149, !DIExpression(), !1152)
  %61 = icmp eq i32 %6, 0, !dbg !1212
  br i1 %61, label %63, label %62, !dbg !1214

62:                                               ; preds = %36
  store i32 16777215, ptr %46, align 8, !dbg !1215, !DIAssignID !1217
    #dbg_assign(i32 16777215, !1129, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1217, ptr %46, !DIExpression(), !1152)
  store i32 16777215, ptr %49, align 8, !dbg !1218, !DIAssignID !1219
    #dbg_assign(i32 16777215, !1129, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1219, ptr %49, !DIExpression(), !1152)
  store i32 16777215, ptr %53, align 8, !dbg !1220, !DIAssignID !1221
    #dbg_assign(i32 16777215, !1129, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1221, ptr %53, !DIExpression(), !1152)
  store i32 16777215, ptr %57, align 8, !dbg !1222, !DIAssignID !1223
    #dbg_assign(i32 16777215, !1129, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1223, ptr %57, !DIExpression(), !1152)
  br label %63, !dbg !1224

63:                                               ; preds = %62, %36
  call void @Vec4_ToInt(ptr noundef nonnull %12, ptr noundef %3) #10, !dbg !1225
  %64 = load i32, ptr %12, align 4, !dbg !1226
  %65 = trunc i32 %64 to i8, !dbg !1227
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 48, !dbg !1228
  store i8 %65, ptr addrspace(271) %66, align 8, !dbg !1229
  %67 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !1230
  %68 = load i32, ptr %67, align 4, !dbg !1231
  %69 = trunc i32 %68 to i8, !dbg !1232
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 49, !dbg !1233
  store i8 %69, ptr addrspace(271) %70, align 1, !dbg !1234
  %71 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !1235
  %72 = load i32, ptr %71, align 4, !dbg !1236
  %73 = trunc i32 %72 to i8, !dbg !1237
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 50, !dbg !1238
  store i8 %73, ptr addrspace(271) %74, align 2, !dbg !1239
  %75 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !1240
  %76 = load i32, ptr %75, align 4, !dbg !1241
  %77 = trunc i32 %76 to i8, !dbg !1242
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 51, !dbg !1243
  store i8 %77, ptr addrspace(271) %78, align 1, !dbg !1244
  %79 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !1245
  %80 = load float, ptr %79, align 8, !dbg !1246
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 52, !dbg !1247
  store float %80, ptr addrspace(271) %81, align 4, !dbg !1248
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 72, !dbg !1249
  store i8 %65, ptr addrspace(271) %82, align 8, !dbg !1250
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 73, !dbg !1251
  store i8 %69, ptr addrspace(271) %83, align 1, !dbg !1252
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 74, !dbg !1253
  store i8 %73, ptr addrspace(271) %84, align 2, !dbg !1254
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 75, !dbg !1255
  store i8 %77, ptr addrspace(271) %85, align 1, !dbg !1256
  %86 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !1257
  %87 = getelementptr inbounds nuw i8, ptr %10, i64 24, !dbg !1258
  %88 = load float, ptr %87, align 8, !dbg !1259
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 76, !dbg !1260
  store float %88, ptr addrspace(271) %89, align 4, !dbg !1261
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 96, !dbg !1262
  store i8 %65, ptr addrspace(271) %90, align 8, !dbg !1263
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 97, !dbg !1264
  store i8 %69, ptr addrspace(271) %91, align 1, !dbg !1265
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 98, !dbg !1266
  store i8 %73, ptr addrspace(271) %92, align 2, !dbg !1267
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 99, !dbg !1268
  store i8 %77, ptr addrspace(271) %93, align 1, !dbg !1269
  %94 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !1270
  %95 = getelementptr inbounds nuw i8, ptr %10, i64 40, !dbg !1271
  %96 = load float, ptr %95, align 8, !dbg !1272
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 100, !dbg !1273
  store float %96, ptr addrspace(271) %97, align 4, !dbg !1274
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 120, !dbg !1275
  store i8 %65, ptr addrspace(271) %98, align 8, !dbg !1276
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 121, !dbg !1277
  store i8 %69, ptr addrspace(271) %99, align 1, !dbg !1278
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 122, !dbg !1279
  store i8 %73, ptr addrspace(271) %100, align 2, !dbg !1280
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 123, !dbg !1281
  store i8 %77, ptr addrspace(271) %101, align 1, !dbg !1282
  %102 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !1283
  %103 = getelementptr inbounds nuw i8, ptr %10, i64 56, !dbg !1284
  %104 = load float, ptr %103, align 8, !dbg !1285
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 124, !dbg !1286
  store float %104, ptr addrspace(271) %105, align 4, !dbg !1287
  %106 = load float, ptr %10, align 16, !dbg !1288
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 56, !dbg !1289
  store float %106, ptr addrspace(271) %107, align 8, !dbg !1290
  %108 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !1291
  %109 = load float, ptr %108, align 4, !dbg !1292
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 60, !dbg !1293
  store float %109, ptr addrspace(271) %110, align 4, !dbg !1294
  %111 = load float, ptr %86, align 16, !dbg !1295
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 80, !dbg !1296
  store float %111, ptr addrspace(271) %112, align 8, !dbg !1297
  %113 = getelementptr inbounds nuw i8, ptr %10, i64 20, !dbg !1298
  %114 = load float, ptr %113, align 4, !dbg !1299
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 84, !dbg !1300
  store float %114, ptr addrspace(271) %115, align 4, !dbg !1301
  %116 = load float, ptr %94, align 16, !dbg !1302
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 104, !dbg !1303
  store float %116, ptr addrspace(271) %117, align 8, !dbg !1304
  %118 = getelementptr inbounds nuw i8, ptr %10, i64 36, !dbg !1305
  %119 = load float, ptr %118, align 4, !dbg !1306
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 108, !dbg !1307
  store float %119, ptr addrspace(271) %120, align 4, !dbg !1308
  %121 = load float, ptr %102, align 16, !dbg !1309
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 128, !dbg !1310
  store float %121, ptr addrspace(271) %122, align 8, !dbg !1311
  %123 = getelementptr inbounds nuw i8, ptr %10, i64 52, !dbg !1312
  %124 = load float, ptr %123, align 4, !dbg !1313
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 132, !dbg !1314
  store float %124, ptr addrspace(271) %125, align 4, !dbg !1315
  %126 = load i32, ptr %11, align 16, !dbg !1316
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 64, !dbg !1317
  %128 = load i64, ptr addrspace(271) %127, align 8, !dbg !1318
  %129 = and i32 %126, 65535, !dbg !1318
  %130 = zext nneg i32 %129 to i64, !dbg !1318
  %131 = and i64 %128, -65536, !dbg !1318
  %132 = or disjoint i64 %131, %130, !dbg !1319
  store i64 %132, ptr addrspace(271) %127, align 8, !dbg !1320
  %133 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !1321
  %134 = load i32, ptr %133, align 4, !dbg !1321
  %135 = shl i32 %134, 16, !dbg !1322
  %136 = zext i32 %135 to i64, !dbg !1322
  %137 = and i64 %132, -4294901761, !dbg !1322
  %138 = or disjoint i64 %137, %136, !dbg !1323
  store i64 %138, ptr addrspace(271) %127, align 8, !dbg !1324
  %139 = load i32, ptr %46, align 8, !dbg !1325
  %140 = and i32 %139, 16777215, !dbg !1326
  %141 = zext nneg i32 %140 to i64, !dbg !1326
  %142 = shl nuw nsw i64 %141, 32, !dbg !1326
  %143 = and i64 %138, 4294967295, !dbg !1326
  %144 = or disjoint i64 %142, %143, !dbg !1327
  %145 = or disjoint i64 %144, -72057594037927936, !dbg !1328
  store i64 %145, ptr addrspace(271) %127, align 8, !dbg !1329
  %146 = load i32, ptr %48, align 16, !dbg !1330
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 88, !dbg !1331
  %148 = load i64, ptr addrspace(271) %147, align 8, !dbg !1332
  %149 = and i32 %146, 65535, !dbg !1332
  %150 = zext nneg i32 %149 to i64, !dbg !1332
  %151 = and i64 %148, -65536, !dbg !1332
  %152 = or disjoint i64 %151, %150, !dbg !1333
  store i64 %152, ptr addrspace(271) %147, align 8, !dbg !1334
  %153 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !1335
  %154 = load i32, ptr %153, align 4, !dbg !1335
  %155 = shl i32 %154, 16, !dbg !1336
  %156 = zext i32 %155 to i64, !dbg !1336
  %157 = and i64 %152, -4294901761, !dbg !1336
  %158 = or disjoint i64 %157, %156, !dbg !1337
  store i64 %158, ptr addrspace(271) %147, align 8, !dbg !1338
  %159 = load i32, ptr %49, align 8, !dbg !1339
  %160 = and i32 %159, 16777215, !dbg !1340
  %161 = zext nneg i32 %160 to i64, !dbg !1340
  %162 = shl nuw nsw i64 %161, 32, !dbg !1340
  %163 = and i64 %158, 4294967295, !dbg !1340
  %164 = or disjoint i64 %162, %163, !dbg !1341
  %165 = or disjoint i64 %164, -72057594037927936, !dbg !1342
  store i64 %165, ptr addrspace(271) %147, align 8, !dbg !1343
  %166 = load i32, ptr %52, align 16, !dbg !1344
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 112, !dbg !1345
  %168 = load i64, ptr addrspace(271) %167, align 8, !dbg !1346
  %169 = and i32 %166, 65535, !dbg !1346
  %170 = zext nneg i32 %169 to i64, !dbg !1346
  %171 = and i64 %168, -65536, !dbg !1346
  %172 = or disjoint i64 %171, %170, !dbg !1347
  store i64 %172, ptr addrspace(271) %167, align 8, !dbg !1348
  %173 = getelementptr inbounds nuw i8, ptr %11, i64 36, !dbg !1349
  %174 = load i32, ptr %173, align 4, !dbg !1349
  %175 = shl i32 %174, 16, !dbg !1350
  %176 = zext i32 %175 to i64, !dbg !1350
  %177 = and i64 %172, -4294901761, !dbg !1350
  %178 = or disjoint i64 %177, %176, !dbg !1351
  store i64 %178, ptr addrspace(271) %167, align 8, !dbg !1352
  %179 = load i32, ptr %53, align 8, !dbg !1353
  %180 = and i32 %179, 16777215, !dbg !1354
  %181 = zext nneg i32 %180 to i64, !dbg !1354
  %182 = shl nuw nsw i64 %181, 32, !dbg !1354
  %183 = and i64 %178, 4294967295, !dbg !1354
  %184 = or disjoint i64 %182, %183, !dbg !1355
  %185 = or disjoint i64 %184, -72057594037927936, !dbg !1356
  store i64 %185, ptr addrspace(271) %167, align 8, !dbg !1357
  %186 = load i32, ptr %56, align 16, !dbg !1358
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 136, !dbg !1359
  %188 = load i64, ptr addrspace(271) %187, align 8, !dbg !1360
  %189 = and i32 %186, 65535, !dbg !1360
  %190 = zext nneg i32 %189 to i64, !dbg !1360
  %191 = and i64 %188, -65536, !dbg !1360
  %192 = or disjoint i64 %191, %190, !dbg !1361
  store i64 %192, ptr addrspace(271) %187, align 8, !dbg !1362
  %193 = getelementptr inbounds nuw i8, ptr %11, i64 52, !dbg !1363
  %194 = load i32, ptr %193, align 4, !dbg !1363
  %195 = shl i32 %194, 16, !dbg !1364
  %196 = zext i32 %195 to i64, !dbg !1364
  %197 = and i64 %192, -4294901761, !dbg !1364
  %198 = or disjoint i64 %197, %196, !dbg !1365
  store i64 %198, ptr addrspace(271) %187, align 8, !dbg !1366
  %199 = load i32, ptr %57, align 8, !dbg !1367
  %200 = and i32 %199, 16777215, !dbg !1368
  %201 = zext nneg i32 %200 to i64, !dbg !1368
  %202 = shl nuw nsw i64 %201, 32, !dbg !1368
  %203 = and i64 %198, 4294967295, !dbg !1368
  %204 = or disjoint i64 %202, %203, !dbg !1369
  %205 = or disjoint i64 %204, -72057594037927936, !dbg !1370
  store i64 %205, ptr addrspace(271) %187, align 8, !dbg !1371
  %206 = ptrtoint ptr %7 to i64, !dbg !1372
  %207 = trunc i64 %206 to i32, !dbg !1372
  %208 = shl i32 %5, 4, !dbg !1373
  %209 = add i32 %208, %207, !dbg !1374
  %210 = inttoptr i32 %209 to ptr addrspace(271), !dbg !1375
  %211 = load i64, ptr addrspace(271) %210, align 8, !dbg !1376
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 40, !dbg !1377
  store i64 %211, ptr addrspace(271) %212, align 8, !dbg !1378
    #dbg_value(i32 %4, !1150, !DIExpression(), !1152)
  %213 = add nsw i32 %4, -2
  %214 = select i1 %37, i32 %213, i32 %4, !dbg !1379
    #dbg_value(i32 %214, !1150, !DIExpression(), !1152)
  %215 = icmp slt i32 %60, 0, !dbg !1381
  br i1 %215, label %216, label %218, !dbg !1383

216:                                              ; preds = %63
  %217 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1384
    #dbg_value(ptr addrspace(271) %227, !1140, !DIExpression(), !1152)
  br label %225, !dbg !1386

218:                                              ; preds = %63
  %219 = icmp samesign ugt i32 %60, 4095, !dbg !1387
  %220 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1389
    #dbg_value(ptr addrspace(271) %227, !1140, !DIExpression(), !1152)
    #dbg_value(ptr addrspace(271) %227, !1140, !DIExpression(), !1152)
  br i1 %219, label %221, label %223, !dbg !1390

221:                                              ; preds = %218
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 65520, !dbg !1391
  br label %225, !dbg !1393

223:                                              ; preds = %218
  %224 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %220, i32 %60, !dbg !1394
  br label %225

225:                                              ; preds = %221, %223, %216
  %226 = phi ptr addrspace(271) [ %222, %221 ], [ %224, %223 ], [ %217, %216 ]
  %227 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %226, i32 %214, !dbg !1396
    #dbg_value(ptr addrspace(271) %227, !1140, !DIExpression(), !1152)
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 4, !dbg !1397
  %229 = load ptr addrspace(271), ptr addrspace(271) %228, align 4, !dbg !1397
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 4, !dbg !1398
  store ptr addrspace(271) %33, ptr addrspace(271) %230, align 4, !dbg !1399
  store ptr addrspace(271) %33, ptr addrspace(271) %228, align 4, !dbg !1400
  br label %231, !dbg !1401

231:                                              ; preds = %32, %8, %225
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !1401
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1401
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1401
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1401
  ret void, !dbg !1402
}

; Function Attrs: noimplicitfloat
declare !dbg !1403 dso_local i32 @Vu0Cur_ProjectPointsStq(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1407 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_DrawQuadClipped(ptr noundef %0, ptr dead_on_return noundef readonly captures(none) %1, ptr dead_on_return noundef readonly captures(none) %2, ptr dead_on_return noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7) local_unnamed_addr #2 !dbg !1410 {
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1432
    #dbg_assign(i1 poison, !1420, !DIExpression(), !1432, ptr %9, !DIExpression(), !1433)
  %10 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1434
    #dbg_assign(i1 poison, !1421, !DIExpression(), !1434, ptr %10, !DIExpression(), !1433)
  %11 = alloca [9 x %struct.EftXVert], align 16, !DIAssignID !1435
    #dbg_assign(i1 poison, !1422, !DIExpression(), !1435, ptr %11, !DIExpression(), !1433)
    #dbg_value(ptr %0, !1412, !DIExpression(), !1433)
    #dbg_value(ptr %1, !1413, !DIExpression(DW_OP_deref), !1433)
    #dbg_value(ptr %2, !1414, !DIExpression(DW_OP_deref), !1433)
    #dbg_value(ptr %3, !1415, !DIExpression(DW_OP_deref), !1433)
    #dbg_value(i32 %4, !1416, !DIExpression(), !1433)
    #dbg_value(i32 %5, !1417, !DIExpression(), !1433)
    #dbg_value(i32 %6, !1418, !DIExpression(), !1433)
    #dbg_value(ptr %7, !1419, !DIExpression(), !1433)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1436
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1437
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1438
  %12 = load float, ptr %1, align 16, !dbg !1439
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1440
  %14 = load float, ptr %13, align 4, !dbg !1440
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef %12, float noundef %14, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1441
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !1442
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1443
  %17 = load float, ptr %16, align 8, !dbg !1443
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1444
  %19 = load float, ptr %18, align 4, !dbg !1444
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef %17, float noundef %19, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1445
  %20 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !1446
  %21 = load float, ptr %2, align 16, !dbg !1447
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1448
  %23 = load float, ptr %22, align 4, !dbg !1448
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef %21, float noundef %23, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1449
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !1450
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1451
  %26 = load float, ptr %25, align 8, !dbg !1451
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1452
  %28 = load float, ptr %27, align 4, !dbg !1452
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %26, float noundef %28, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1453
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef %0) #10, !dbg !1454
  %29 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !1455
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1456
  call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef nonnull %30) #10, !dbg !1457
  %31 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !1458
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1459
  call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef nonnull %32) #10, !dbg !1460
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !1461
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1462
  call void @Vec4_Copy(ptr noundef nonnull %33, ptr noundef nonnull %34) #10, !dbg !1463
  call void @ClipVtx_Set(ptr noundef nonnull %11, ptr noundef nonnull %9, ptr noundef nonnull %10, ptr noundef %3) #10, !dbg !1464
  %35 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !1465
  call void @ClipVtx_Set(ptr noundef nonnull %35, ptr noundef nonnull %29, ptr noundef nonnull %15, ptr noundef %3) #10, !dbg !1466
  %36 = getelementptr inbounds nuw i8, ptr %11, i64 96, !dbg !1467
  call void @ClipVtx_Set(ptr noundef nonnull %36, ptr noundef nonnull %31, ptr noundef nonnull %20, ptr noundef %3) #10, !dbg !1468
  %37 = ptrtoint ptr %7 to i64, !dbg !1469
  %38 = trunc i64 %37 to i32, !dbg !1469
  %39 = shl i32 %5, 4, !dbg !1470
  %40 = add i32 %39, %38, !dbg !1471
  %41 = inttoptr i32 %40 to ptr addrspace(271), !dbg !1472
  %42 = load i64, ptr addrspace(271) %41, align 8, !dbg !1473
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %11, i32 noundef %4, i32 noundef 1, i32 noundef 0, i32 noundef %6, i32 noundef 0, i64 noundef %42, float noundef 2.000000e+00) #10, !dbg !1474
  call void @ClipVtx_Set(ptr noundef nonnull %11, ptr noundef nonnull %29, ptr noundef nonnull %15, ptr noundef %3) #10, !dbg !1475
  call void @ClipVtx_Set(ptr noundef nonnull %35, ptr noundef nonnull %31, ptr noundef nonnull %20, ptr noundef %3) #10, !dbg !1476
  call void @ClipVtx_Set(ptr noundef nonnull %36, ptr noundef nonnull %33, ptr noundef nonnull %24, ptr noundef %3) #10, !dbg !1477
  %43 = load i64, ptr addrspace(271) %41, align 8, !dbg !1478
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %11, i32 noundef %4, i32 noundef 1, i32 noundef 0, i32 noundef %6, i32 noundef 0, i64 noundef %43, float noundef 2.000000e+00) #10, !dbg !1479
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1480
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1480
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1480
  ret void, !dbg !1481
}

; Function Attrs: noimplicitfloat
declare !dbg !1482 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1486 dso_local void @EftGfx_DrawPolyScaledZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_DrawBillboardClipped(ptr noundef %0, float noundef %1, float noundef %2, ptr noundef %3, ptr noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, i32 noundef %10, i32 noundef %11, i64 noundef %12, float noundef %13) local_unnamed_addr #2 !dbg !1489 {
  %15 = alloca [9 x %struct.EftXVert], align 16, !DIAssignID !1521
    #dbg_assign(i1 poison, !1507, !DIExpression(), !1521, ptr %15, !DIExpression(), !1522)
  %16 = alloca %struct.Mtx44, align 4, !DIAssignID !1523
    #dbg_assign(i1 poison, !1508, !DIExpression(), !1523, ptr %16, !DIExpression(), !1522)
  %17 = alloca %struct.Mtx44, align 4, !DIAssignID !1524
    #dbg_assign(i1 poison, !1515, !DIExpression(), !1524, ptr %17, !DIExpression(), !1522)
  %18 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1525
    #dbg_assign(i1 poison, !1516, !DIExpression(), !1525, ptr %18, !DIExpression(), !1522)
  %19 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1526
    #dbg_assign(i1 poison, !1517, !DIExpression(), !1526, ptr %19, !DIExpression(), !1522)
  %20 = alloca %struct.EftXIVec, align 4, !DIAssignID !1527
    #dbg_assign(i1 poison, !1518, !DIExpression(), !1527, ptr %20, !DIExpression(), !1522)
    #dbg_value(ptr %0, !1493, !DIExpression(), !1522)
    #dbg_value(float %1, !1494, !DIExpression(), !1522)
    #dbg_value(float %2, !1495, !DIExpression(), !1522)
    #dbg_value(ptr %3, !1496, !DIExpression(), !1522)
    #dbg_value(ptr %4, !1497, !DIExpression(), !1522)
    #dbg_value(float %5, !1498, !DIExpression(), !1522)
    #dbg_value(float %6, !1499, !DIExpression(), !1522)
    #dbg_value(float %7, !1500, !DIExpression(), !1522)
    #dbg_value(float %8, !1501, !DIExpression(), !1522)
    #dbg_value(float %9, !1502, !DIExpression(), !1522)
    #dbg_value(i32 %10, !1503, !DIExpression(), !1522)
    #dbg_value(i32 %11, !1504, !DIExpression(), !1522)
    #dbg_value(i64 %12, !1505, !DIExpression(), !1522)
    #dbg_value(float %13, !1506, !DIExpression(), !1522)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !1528
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !1529
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #11, !dbg !1530
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #11, !dbg !1531
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #11, !dbg !1532
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #11, !dbg !1533
  %21 = fneg float %1, !dbg !1534
  %22 = fneg float %2, !dbg !1535
  call void @Vec4_Set(ptr noundef nonnull %18, float noundef %21, float noundef %22, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1536
  %23 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !1537
  call void @Vec4_Set(ptr noundef nonnull %23, float noundef %1, float noundef %22, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1538
  %24 = getelementptr inbounds nuw i8, ptr %18, i64 32, !dbg !1539
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %21, float noundef %2, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1540
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 48, !dbg !1541
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %1, float noundef %2, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1542
  %26 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !1543
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 53424, !dbg !1544
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1545
  call void @Mtx_Translate(ptr noundef nonnull %16, ptr noundef %28, ptr noundef %4) #10, !dbg !1546
  call void @Mtx_RotateZ(ptr noundef nonnull %16, ptr noundef nonnull %16, float noundef %9) #10, !dbg !1547
  %29 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1548
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 64, !dbg !1549
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1550
  call void @Mtx_InverseRT(ptr noundef nonnull %17, ptr noundef %31) #10, !dbg !1551
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 48, !dbg !1552
  store float 0.000000e+00, ptr %32, align 4, !dbg !1553, !DIAssignID !1554
    #dbg_assign(float 0.000000e+00, !1515, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1554, ptr %32, !DIExpression(), !1522)
  %33 = getelementptr inbounds nuw i8, ptr %17, i64 52, !dbg !1555
  store float 0.000000e+00, ptr %33, align 4, !dbg !1556, !DIAssignID !1557
    #dbg_assign(float 0.000000e+00, !1515, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1557, ptr %33, !DIExpression(), !1522)
  %34 = getelementptr inbounds nuw i8, ptr %17, i64 56, !dbg !1558
  store float 0.000000e+00, ptr %34, align 4, !dbg !1559, !DIAssignID !1560
    #dbg_assign(float 0.000000e+00, !1515, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1560, ptr %34, !DIExpression(), !1522)
  call void @Mtx_Mul(ptr noundef nonnull %16, ptr noundef nonnull %17, ptr noundef nonnull %16) #10, !dbg !1561
    #dbg_value(i32 0, !1519, !DIExpression(), !1522)
    #dbg_value(i64 0, !1519, !DIExpression(), !1522)
  call void @Mtx_MulVec4(ptr noundef nonnull %18, ptr noundef nonnull %16, ptr noundef nonnull %18) #10, !dbg !1562
  call void @Vec3_Add(ptr noundef nonnull %18, ptr noundef nonnull %18, ptr noundef %0) #10, !dbg !1565
  %35 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !1566
  store float 1.000000e+00, ptr %35, align 4, !dbg !1567
    #dbg_value(i64 1, !1519, !DIExpression(), !1522)
  call void @Mtx_MulVec4(ptr noundef nonnull %23, ptr noundef nonnull %16, ptr noundef nonnull %23) #10, !dbg !1562
  call void @Vec3_Add(ptr noundef nonnull %23, ptr noundef nonnull %23, ptr noundef %0) #10, !dbg !1565
  %36 = getelementptr inbounds nuw i8, ptr %18, i64 28, !dbg !1566
  store float 1.000000e+00, ptr %36, align 4, !dbg !1568
    #dbg_value(i64 2, !1519, !DIExpression(), !1522)
  call void @Mtx_MulVec4(ptr noundef nonnull %24, ptr noundef nonnull %16, ptr noundef nonnull %24) #10, !dbg !1562
  call void @Vec3_Add(ptr noundef nonnull %24, ptr noundef nonnull %24, ptr noundef %0) #10, !dbg !1565
  %37 = getelementptr inbounds nuw i8, ptr %18, i64 44, !dbg !1566
  store float 1.000000e+00, ptr %37, align 4, !dbg !1569
    #dbg_value(i64 3, !1519, !DIExpression(), !1522)
  call void @Mtx_MulVec4(ptr noundef nonnull %25, ptr noundef nonnull %16, ptr noundef nonnull %25) #10, !dbg !1562
  call void @Vec3_Add(ptr noundef nonnull %25, ptr noundef nonnull %25, ptr noundef %0) #10, !dbg !1565
  %38 = getelementptr inbounds nuw i8, ptr %18, i64 60, !dbg !1566
  store float 1.000000e+00, ptr %38, align 4, !dbg !1570
    #dbg_value(i64 4, !1519, !DIExpression(), !1522)
  %39 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %20, ptr noundef %0) #10, !dbg !1571
  %40 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !1572
  %41 = load i32, ptr %40, align 4, !dbg !1572
    #dbg_value(i32 %41, !1520, !DIExpression(DW_OP_constu, 8, DW_OP_shra, DW_OP_stack_value), !1522)
  %42 = icmp sgt i32 %41, -1, !dbg !1573
  br i1 %42, label %43, label %53, !dbg !1575

43:                                               ; preds = %14
  %44 = lshr i32 %41, 8, !dbg !1576
    #dbg_value(i32 %44, !1520, !DIExpression(), !1522)
  call void @Vec4_Set(ptr noundef nonnull %19, float noundef %5, float noundef %6, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !1577
  %45 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !1579
  call void @Vec4_Set(ptr noundef nonnull %45, float noundef %7, float noundef %6, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !1580
  %46 = getelementptr inbounds nuw i8, ptr %19, i64 32, !dbg !1581
  call void @Vec4_Set(ptr noundef nonnull %46, float noundef %5, float noundef %8, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !1582
  %47 = getelementptr inbounds nuw i8, ptr %19, i64 48, !dbg !1583
  call void @Vec4_Set(ptr noundef nonnull %47, float noundef %7, float noundef %8, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !1584
    #dbg_value(i32 0, !1519, !DIExpression(), !1522)
  %48 = getelementptr inbounds nuw i8, ptr %15, i64 48
  %49 = getelementptr inbounds nuw i8, ptr %15, i64 96
  %50 = uitofp nneg i32 %44 to float
  %51 = fmul float %13, %50
  %52 = fptosi float %51 to i32
    #dbg_value(i64 0, !1519, !DIExpression(), !1522)
  call void @ClipVtx_Set(ptr noundef nonnull %15, ptr noundef nonnull %18, ptr noundef nonnull %19, ptr noundef %3) #10, !dbg !1585
  call void @ClipVtx_Set(ptr noundef nonnull %48, ptr noundef nonnull %23, ptr noundef nonnull %45, ptr noundef %3) #10, !dbg !1588
  call void @ClipVtx_Set(ptr noundef nonnull %49, ptr noundef nonnull %24, ptr noundef nonnull %46, ptr noundef %3) #10, !dbg !1589
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %15, i32 noundef %10, i32 noundef 0, i32 noundef 0, i32 noundef %11, i32 noundef 0, i64 noundef %12, i32 noundef %52) #10, !dbg !1590
    #dbg_value(i64 1, !1519, !DIExpression(), !1522)
  call void @ClipVtx_Set(ptr noundef nonnull %15, ptr noundef nonnull %23, ptr noundef nonnull %45, ptr noundef %3) #10, !dbg !1585
  call void @ClipVtx_Set(ptr noundef nonnull %48, ptr noundef nonnull %24, ptr noundef nonnull %46, ptr noundef %3) #10, !dbg !1588
  call void @ClipVtx_Set(ptr noundef nonnull %49, ptr noundef nonnull %25, ptr noundef nonnull %47, ptr noundef %3) #10, !dbg !1589
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %15, i32 noundef %10, i32 noundef 0, i32 noundef 0, i32 noundef %11, i32 noundef 0, i64 noundef %12, i32 noundef %52) #10, !dbg !1590
    #dbg_value(i64 2, !1519, !DIExpression(), !1522)
  br label %53, !dbg !1591

53:                                               ; preds = %43, %14
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #11, !dbg !1591
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #11, !dbg !1591
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #11, !dbg !1591
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #11, !dbg !1591
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !1591
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !1591
  ret void, !dbg !1592
}

; Function Attrs: noimplicitfloat
declare !dbg !1593 dso_local void @Mtx_Translate(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1597 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1600 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1603 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1606 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1609 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1610 dso_local i32 @Vu0Cur_ProjectPoint(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1613 dso_local void @EftGfx_DrawPolyFixedZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_DrawBillboard(ptr noundef initializes((12, 16)) %0, ptr noundef readonly captures(none) %1, float noundef %2, i32 noundef %3, i32 noundef %4, float noundef %5, float noundef %6, float noundef %7, i32 noundef %8, float noundef %9, float noundef %10, i32 noundef %11, i64 noundef %12, float noundef %13) local_unnamed_addr #2 !dbg !1616 {
  %15 = alloca %struct.Mtx44, align 4, !DIAssignID !1672
    #dbg_assign(i1 poison, !1634, !DIExpression(), !1672, ptr %15, !DIExpression(), !1673)
  %16 = alloca %struct.Vec4, align 4, !DIAssignID !1674
    #dbg_assign(i1 poison, !1635, !DIExpression(), !1674, ptr %16, !DIExpression(), !1673)
  %17 = alloca %struct.Vec4, align 4, !DIAssignID !1675
    #dbg_assign(i1 poison, !1636, !DIExpression(), !1675, ptr %17, !DIExpression(), !1673)
  %18 = alloca %struct.Vec4, align 4, !DIAssignID !1676
    #dbg_assign(i1 poison, !1637, !DIExpression(), !1676, ptr %18, !DIExpression(), !1673)
  %19 = alloca %struct.Vec4, align 4, !DIAssignID !1677
    #dbg_assign(i1 poison, !1638, !DIExpression(), !1677, ptr %19, !DIExpression(), !1673)
  %20 = alloca %struct.Vec4, align 4, !DIAssignID !1678
    #dbg_assign(i1 poison, !1639, !DIExpression(), !1678, ptr %20, !DIExpression(), !1673)
  %21 = alloca %struct.EftXIVec, align 4, !DIAssignID !1679
    #dbg_assign(i1 poison, !1640, !DIExpression(), !1679, ptr %21, !DIExpression(), !1673)
  %22 = alloca %struct.EftXIVec, align 4, !DIAssignID !1680
    #dbg_assign(i1 poison, !1641, !DIExpression(), !1680, ptr %22, !DIExpression(), !1673)
  %23 = alloca %struct.EftXIVec, align 4, !DIAssignID !1681
    #dbg_assign(i1 poison, !1642, !DIExpression(), !1681, ptr %23, !DIExpression(), !1673)
  %24 = alloca %struct.EftXIVec, align 4, !DIAssignID !1682
    #dbg_assign(i1 poison, !1643, !DIExpression(), !1682, ptr %24, !DIExpression(), !1673)
  %25 = alloca %struct.EftXIVec, align 4, !DIAssignID !1683
    #dbg_assign(i1 poison, !1644, !DIExpression(), !1683, ptr %25, !DIExpression(), !1673)
    #dbg_value(ptr %0, !1620, !DIExpression(), !1673)
    #dbg_value(ptr %1, !1621, !DIExpression(), !1673)
    #dbg_value(float %2, !1622, !DIExpression(), !1673)
    #dbg_value(i32 %3, !1623, !DIExpression(), !1673)
    #dbg_value(i32 %4, !1624, !DIExpression(), !1673)
    #dbg_value(float %5, !1625, !DIExpression(), !1673)
    #dbg_value(float %6, !1626, !DIExpression(), !1673)
    #dbg_value(float %7, !1627, !DIExpression(), !1673)
    #dbg_value(i32 %8, !1628, !DIExpression(), !1673)
    #dbg_value(float %9, !1629, !DIExpression(), !1673)
    #dbg_value(float %10, !1630, !DIExpression(), !1673)
    #dbg_value(i32 %11, !1631, !DIExpression(), !1673)
    #dbg_value(i64 %12, !1632, !DIExpression(), !1673)
    #dbg_value(float %13, !1633, !DIExpression(), !1673)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !1684
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !1685
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #11, !dbg !1686
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #11, !dbg !1687
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #11, !dbg !1688
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #11, !dbg !1689
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #11, !dbg !1690
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #11, !dbg !1691
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #11, !dbg !1692
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #11, !dbg !1693
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #11, !dbg !1694
  %26 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1695
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 564, !dbg !1696
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !1697
    #dbg_value(float %28, !1645, !DIExpression(), !1673)
    #dbg_value(i32 1, !1660, !DIExpression(), !1673)
    #dbg_value(float 1.000000e+00, !1666, !DIExpression(), !1698)
    #dbg_value(float 1.000000e+00, !1668, !DIExpression(), !1698)
  %29 = tail call float @Port_WideFactor() #10, !dbg !1699
  %30 = fmul float %29, 0x3FF2AAAAA0000000, !dbg !1700
    #dbg_value(float %30, !1669, !DIExpression(), !1698)
    #dbg_value(float 1.000000e+00, !1670, !DIExpression(), !1698)
    #dbg_value(ptr %16, !1671, !DIExpression(), !1698)
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef 1.000000e+00, float noundef %30, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1701
  %31 = fptosi float %2 to i32, !dbg !1702
    #dbg_value(i32 %31, !1646, !DIExpression(), !1673)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1703
  store float 1.000000e+00, ptr %32, align 4, !dbg !1704
  %33 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %21, ptr noundef %0) #10, !dbg !1705
  %34 = fmul float %28, 4.096000e+03, !dbg !1706
    #dbg_value(float %34, !1645, !DIExpression(), !1673)
  %35 = getelementptr inbounds nuw i8, ptr %21, i64 8, !dbg !1707
  %36 = load i32, ptr %35, align 4, !dbg !1707
  %37 = ashr i32 %36, 8, !dbg !1708
    #dbg_value(i32 %37, !1650, !DIExpression(), !1673)
  %38 = fptosi float %5 to i32, !dbg !1709
    #dbg_value(i32 %38, !1647, !DIExpression(), !1673)
  %39 = getelementptr inbounds nuw i8, ptr %21, i64 12, !dbg !1710
  %40 = load i32, ptr %39, align 4, !dbg !1710
  %41 = sitofp i32 %40 to float, !dbg !1711
  %42 = fdiv float %34, %41, !dbg !1712
    #dbg_value(float %42, !1645, !DIExpression(), !1673)
  %43 = fptosi float %42 to i32, !dbg !1713
    #dbg_value(i32 %43, !1648, !DIExpression(), !1673)
  %44 = mul nsw i32 %43, %31, !dbg !1714
  %45 = ashr i32 %44, 12, !dbg !1715
    #dbg_value(i32 %45, !1646, !DIExpression(), !1673)
  %46 = mul nsw i32 %43, %38, !dbg !1716
  %47 = ashr i32 %46, 12, !dbg !1717
    #dbg_value(i32 %47, !1647, !DIExpression(), !1673)
    #dbg_value(i32 poison, !1623, !DIExpression(), !1673)
    #dbg_value(i32 poison, !1649, !DIExpression(), !1673)
  %48 = icmp slt i32 %45, 2, !dbg !1718
  %49 = icmp slt i32 %47, 2
  %50 = select i1 %48, i1 true, i1 %49, !dbg !1720
  br i1 %50, label %215, label %51, !dbg !1720

51:                                               ; preds = %14
  %52 = mul i32 %4, %43, !dbg !1721
  %53 = ashr i32 %52, 12, !dbg !1723
  %54 = sub i32 0, %52, !dbg !1723
  %55 = ashr i32 %54, 12, !dbg !1723
  %56 = sub nsw i32 0, %55, !dbg !1723
  %57 = icmp slt i32 %4, 0, !dbg !1723
  %58 = select i1 %57, i32 %56, i32 %53, !dbg !1723
    #dbg_value(i32 %58, !1649, !DIExpression(), !1673)
  %59 = mul i32 %3, %43, !dbg !1724
  %60 = ashr i32 %59, 12, !dbg !1726
  %61 = sub i32 0, %59, !dbg !1726
  %62 = ashr i32 %61, 12, !dbg !1726
  %63 = sub nsw i32 0, %62, !dbg !1726
  %64 = icmp slt i32 %3, 0, !dbg !1726
  %65 = select i1 %64, i32 %63, i32 %60, !dbg !1726
    #dbg_value(i32 %65, !1623, !DIExpression(), !1673)
  %66 = sub nsw i32 %65, %45, !dbg !1727
  %67 = sitofp i32 %66 to float, !dbg !1728
  %68 = sub nsw i32 %58, %47, !dbg !1729
  %69 = sitofp i32 %68 to float, !dbg !1730
  call void @Vec4_Set(ptr noundef nonnull %17, float noundef %67, float noundef %69, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1731
  %70 = add nsw i32 %58, %47, !dbg !1732
  %71 = sitofp i32 %70 to float, !dbg !1733
  call void @Vec4_Set(ptr noundef nonnull %18, float noundef %67, float noundef %71, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1734
  %72 = add nsw i32 %65, %45, !dbg !1735
  %73 = sitofp i32 %72 to float, !dbg !1736
  call void @Vec4_Set(ptr noundef nonnull %19, float noundef %73, float noundef %69, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1737
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef %73, float noundef %71, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1738
  %74 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !1739
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 53424, !dbg !1740
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !1741
  call void @Mtx_RotateZ(ptr noundef nonnull %15, ptr noundef %76, float noundef %13) #10, !dbg !1742
  call void @Mtx_MulVec4(ptr noundef nonnull %17, ptr noundef nonnull %15, ptr noundef nonnull %17) #10, !dbg !1743
  call void @Mtx_MulVec4(ptr noundef nonnull %18, ptr noundef nonnull %15, ptr noundef nonnull %18) #10, !dbg !1744
  call void @Mtx_MulVec4(ptr noundef nonnull %19, ptr noundef nonnull %15, ptr noundef nonnull %19) #10, !dbg !1745
  call void @Mtx_MulVec4(ptr noundef nonnull %20, ptr noundef nonnull %15, ptr noundef nonnull %20) #10, !dbg !1746
  call void @Vec4_Mul(ptr noundef nonnull %17, ptr noundef nonnull %17, ptr noundef nonnull %16) #10, !dbg !1747
  call void @Vec4_Mul(ptr noundef nonnull %18, ptr noundef nonnull %18, ptr noundef nonnull %16) #10, !dbg !1748
  call void @Vec4_Mul(ptr noundef nonnull %19, ptr noundef nonnull %19, ptr noundef nonnull %16) #10, !dbg !1749
  call void @Vec4_Mul(ptr noundef nonnull %20, ptr noundef nonnull %20, ptr noundef nonnull %16) #10, !dbg !1750
  call void @Vec4_ToInt(ptr noundef nonnull %22, ptr noundef nonnull %17) #10, !dbg !1751
  call void @Vec4_ToInt(ptr noundef nonnull %23, ptr noundef nonnull %18) #10, !dbg !1752
  call void @Vec4_ToInt(ptr noundef nonnull %24, ptr noundef nonnull %19) #10, !dbg !1753
  call void @Vec4_ToInt(ptr noundef nonnull %25, ptr noundef nonnull %20) #10, !dbg !1754
  %77 = load i32, ptr %21, align 4, !dbg !1755
  %78 = load i32, ptr %22, align 4, !dbg !1757
  %79 = add nsw i32 %78, %77, !dbg !1758
  %80 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !1759
  %81 = load i32, ptr %80, align 4, !dbg !1759
  %82 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !1760
  %83 = load i32, ptr %82, align 4, !dbg !1760
  %84 = add nsw i32 %83, %81, !dbg !1761
  %85 = load i32, ptr %35, align 4, !dbg !1762
    #dbg_value(i32 %79, !1763, !DIExpression(), !1770)
    #dbg_value(i32 %84, !1768, !DIExpression(), !1770)
    #dbg_value(i32 %85, !1769, !DIExpression(), !1770)
  %86 = icmp slt i32 %85, 1, !dbg !1772
  %87 = add i32 %79, -65520, !dbg !1774
  %88 = icmp ult i32 %87, -65519, !dbg !1774
  %89 = add i32 %84, -65520, !dbg !1774
  %90 = icmp ult i32 %89, -65519, !dbg !1774
  %91 = or i1 %88, %90, !dbg !1774
  %92 = or i1 %86, %91, !dbg !1774
  br i1 %92, label %215, label %93, !dbg !1775

93:                                               ; preds = %51
  %94 = load i32, ptr %23, align 4, !dbg !1776
  %95 = add nsw i32 %94, %77, !dbg !1778
  %96 = getelementptr inbounds nuw i8, ptr %23, i64 4, !dbg !1779
  %97 = load i32, ptr %96, align 4, !dbg !1779
  %98 = add nsw i32 %97, %81, !dbg !1780
    #dbg_value(i32 %95, !1763, !DIExpression(), !1781)
    #dbg_value(i32 %98, !1768, !DIExpression(), !1781)
    #dbg_value(i32 %85, !1769, !DIExpression(), !1781)
  %99 = add i32 %95, -65520, !dbg !1783
  %100 = icmp ult i32 %99, -65519, !dbg !1783
  %101 = add i32 %98, -65520, !dbg !1783
  %102 = icmp ult i32 %101, -65519, !dbg !1783
  %103 = or i1 %100, %102, !dbg !1783
  br i1 %103, label %215, label %104, !dbg !1784

104:                                              ; preds = %93
  %105 = load i32, ptr %24, align 4, !dbg !1785
  %106 = add nsw i32 %105, %77, !dbg !1787
  %107 = getelementptr inbounds nuw i8, ptr %24, i64 4, !dbg !1788
  %108 = load i32, ptr %107, align 4, !dbg !1788
  %109 = add nsw i32 %108, %81, !dbg !1789
    #dbg_value(i32 %106, !1763, !DIExpression(), !1790)
    #dbg_value(i32 %109, !1768, !DIExpression(), !1790)
    #dbg_value(i32 %85, !1769, !DIExpression(), !1790)
  %110 = add i32 %106, -65520, !dbg !1792
  %111 = icmp ult i32 %110, -65519, !dbg !1792
  %112 = add i32 %109, -65520, !dbg !1792
  %113 = icmp ult i32 %112, -65519, !dbg !1792
  %114 = or i1 %111, %113, !dbg !1792
  br i1 %114, label %215, label %115, !dbg !1793

115:                                              ; preds = %104
  %116 = load i32, ptr %25, align 4, !dbg !1794
  %117 = add nsw i32 %116, %77, !dbg !1796
  %118 = getelementptr inbounds nuw i8, ptr %25, i64 4, !dbg !1797
  %119 = load i32, ptr %118, align 4, !dbg !1797
  %120 = add nsw i32 %119, %81, !dbg !1798
    #dbg_value(i32 %117, !1763, !DIExpression(), !1799)
    #dbg_value(i32 %120, !1768, !DIExpression(), !1799)
    #dbg_value(i32 %85, !1769, !DIExpression(), !1799)
  %121 = add i32 %117, -65520, !dbg !1801
  %122 = icmp ult i32 %121, -65519, !dbg !1801
  %123 = add i32 %120, -65520, !dbg !1801
  %124 = icmp ult i32 %123, -65519, !dbg !1801
  %125 = or i1 %122, %124, !dbg !1801
  br i1 %125, label %215, label %126, !dbg !1802

126:                                              ; preds = %115
  %127 = icmp eq i32 %11, 0, !dbg !1803
  br i1 %127, label %129, label %128, !dbg !1805

128:                                              ; preds = %126
  store i32 16777215, ptr %35, align 4, !dbg !1806, !DIAssignID !1808
    #dbg_assign(i32 16777215, !1640, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1808, ptr %35, !DIExpression(), !1673)
  br label %129, !dbg !1809

129:                                              ; preds = %128, %126
  %130 = phi i32 [ 16777215, %128 ], [ %85, %126 ], !dbg !1810
    #dbg_value(i32 %130, !1651, !DIExpression(DW_OP_constu, 8, DW_OP_shra, DW_OP_constu, 8, DW_OP_shl, DW_OP_stack_value), !1673)
    #dbg_value(!DIArgList(i32 %77, i32 %78), !1652, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1673)
    #dbg_value(!DIArgList(i32 %81, i32 %83), !1653, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1673)
    #dbg_value(!DIArgList(i32 %77, i32 %94), !1654, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1673)
    #dbg_value(!DIArgList(i32 %81, i32 %97), !1655, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1673)
    #dbg_value(!DIArgList(i32 %77, i32 %105), !1656, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1673)
    #dbg_value(!DIArgList(i32 %81, i32 %108), !1657, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1673)
    #dbg_value(!DIArgList(i32 %77, i32 %116), !1658, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1673)
    #dbg_value(!DIArgList(i32 %81, i32 %119), !1659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1673)
  %131 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1811
    #dbg_value(ptr addrspace(271) %131, !1664, !DIExpression(), !1673)
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 128, !dbg !1812
  store ptr addrspace(271) %132, ptr @gOtCur, align 4, !dbg !1813
  %133 = icmp eq ptr addrspace(271) %131, null, !dbg !1814
  br i1 %133, label %215, label %134, !dbg !1816

134:                                              ; preds = %129
    #dbg_value(i32 %120, !1659, !DIExpression(), !1673)
    #dbg_value(i32 %117, !1658, !DIExpression(), !1673)
    #dbg_value(i32 %109, !1657, !DIExpression(), !1673)
    #dbg_value(i32 %106, !1656, !DIExpression(), !1673)
    #dbg_value(i32 %98, !1655, !DIExpression(), !1673)
    #dbg_value(i32 %95, !1654, !DIExpression(), !1673)
    #dbg_value(i32 %84, !1653, !DIExpression(), !1673)
    #dbg_value(i32 %79, !1652, !DIExpression(), !1673)
    #dbg_value(i32 %130, !1651, !DIExpression(DW_OP_constu, 16776960, DW_OP_and, DW_OP_stack_value), !1673)
  %135 = icmp sgt i32 %8, 1, !dbg !1817
    #dbg_value(i1 %135, !1661, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1673)
  %136 = select i1 %135, i64 596, i64 84, !dbg !1818
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 32, !dbg !1819
  store i64 %136, ptr addrspace(271) %137, align 8, !dbg !1820
  store i32 536870919, ptr addrspace(271) %131, align 8, !dbg !1821
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 8, !dbg !1822
  store i32 268435456, ptr addrspace(271) %138, align 8, !dbg !1823
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 12, !dbg !1824
  store i32 1342177287, ptr addrspace(271) %139, align 4, !dbg !1825
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 16, !dbg !1826
  store i64 -4323455642275643391, ptr addrspace(271) %140, align 8, !dbg !1827
  %141 = select i1 %135, i64 268436062347632, i64 268436062347616, !dbg !1828
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 24, !dbg !1829
  store i64 %141, ptr addrspace(271) %142, align 8, !dbg !1830
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 4, !dbg !1831
  store ptr addrspace(271) null, ptr addrspace(271) %143, align 4, !dbg !1832
  %144 = load float, ptr %1, align 4, !dbg !1833
  %145 = fptoui float %144 to i8, !dbg !1834
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 48, !dbg !1835
  store i8 %145, ptr addrspace(271) %146, align 8, !dbg !1836
  %147 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1837
  %148 = load float, ptr %147, align 4, !dbg !1838
  %149 = fptoui float %148 to i8, !dbg !1839
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 49, !dbg !1840
  store i8 %149, ptr addrspace(271) %150, align 1, !dbg !1841
  %151 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1842
  %152 = load float, ptr %151, align 4, !dbg !1843
  %153 = fptoui float %152 to i8, !dbg !1844
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 50, !dbg !1845
  store i8 %153, ptr addrspace(271) %154, align 2, !dbg !1846
  %155 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1847
  %156 = load float, ptr %155, align 4, !dbg !1848
  %157 = fptoui float %156 to i32, !dbg !1849
    #dbg_value(i32 %157, !1663, !DIExpression(), !1673)
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 64, !dbg !1850
  %159 = shl nuw i32 %84, 16, !dbg !1851
  %160 = or disjoint i32 %159, %79, !dbg !1851
  %161 = zext i32 %160 to i64, !dbg !1851
    #dbg_value(i32 %8, !1662, !DIExpression(), !1673)
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 80, !dbg !1852
  %163 = shl nuw i32 %98, 16, !dbg !1853
  %164 = or disjoint i32 %163, %95, !dbg !1853
  %165 = zext i32 %164 to i64, !dbg !1853
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 96, !dbg !1854
  %167 = shl nuw i32 %109, 16, !dbg !1855
  %168 = or disjoint i32 %167, %106, !dbg !1855
  %169 = zext i32 %168 to i64, !dbg !1855
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 112, !dbg !1856
  %171 = shl nuw i32 %120, 16, !dbg !1857
  %172 = or disjoint i32 %171, %117, !dbg !1857
  %173 = zext i32 %172 to i64, !dbg !1857
  %174 = and i32 %130, 16776960, !dbg !1858
  %175 = zext nneg i32 %174 to i64, !dbg !1858
  %176 = shl nuw nsw i64 %175, 32, !dbg !1858
  %177 = or disjoint i64 %176, %161, !dbg !1859
  %178 = or disjoint i64 %176, %165, !dbg !1860
  %179 = or disjoint i64 %176, %169, !dbg !1861
  %180 = or disjoint i64 %176, %173, !dbg !1862
  %181 = add nsw i32 %8, -2
  %182 = select i1 %135, i32 %181, i32 %8, !dbg !1863
    #dbg_value(i32 %182, !1662, !DIExpression(), !1673)
  %183 = trunc i32 %157 to i8, !dbg !1865
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 51, !dbg !1866
  store i8 %183, ptr addrspace(271) %184, align 1, !dbg !1867
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 52, !dbg !1868
  store float 1.000000e+00, ptr addrspace(271) %185, align 4, !dbg !1869
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 56, !dbg !1870
  store float %6, ptr addrspace(271) %186, align 8, !dbg !1871
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 60, !dbg !1872
  store float %7, ptr addrspace(271) %187, align 4, !dbg !1873
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 72, !dbg !1874
  store float %6, ptr addrspace(271) %188, align 8, !dbg !1875
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 76, !dbg !1876
  store float %10, ptr addrspace(271) %189, align 4, !dbg !1877
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 88, !dbg !1878
  store float %9, ptr addrspace(271) %190, align 8, !dbg !1879
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 92, !dbg !1880
  store float %7, ptr addrspace(271) %191, align 4, !dbg !1881
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 104, !dbg !1882
  store float %9, ptr addrspace(271) %192, align 8, !dbg !1883
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 108, !dbg !1884
  store float %10, ptr addrspace(271) %193, align 4, !dbg !1885
  %194 = or disjoint i64 %177, -72057594037927936, !dbg !1886
  store i64 %194, ptr addrspace(271) %158, align 8, !dbg !1887
  %195 = or disjoint i64 %178, -72057594037927936, !dbg !1888
  store i64 %195, ptr addrspace(271) %162, align 8, !dbg !1889
  %196 = or disjoint i64 %179, -72057594037927936, !dbg !1890
  store i64 %196, ptr addrspace(271) %166, align 8, !dbg !1891
  %197 = or disjoint i64 %180, -72057594037927936, !dbg !1892
  store i64 %197, ptr addrspace(271) %170, align 8, !dbg !1893
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 40, !dbg !1894
  store i64 %12, ptr addrspace(271) %198, align 8, !dbg !1895
  %199 = icmp slt i32 %37, 0, !dbg !1896
  br i1 %199, label %200, label %202, !dbg !1898

200:                                              ; preds = %134
  %201 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1899
    #dbg_value(ptr addrspace(271) %211, !1665, !DIExpression(), !1673)
  br label %209, !dbg !1901

202:                                              ; preds = %134
  %203 = icmp samesign ugt i32 %37, 4095, !dbg !1902
  %204 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1904
    #dbg_value(ptr addrspace(271) %211, !1665, !DIExpression(), !1673)
    #dbg_value(ptr addrspace(271) %211, !1665, !DIExpression(), !1673)
  br i1 %203, label %205, label %207, !dbg !1905

205:                                              ; preds = %202
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 65520, !dbg !1906
  br label %209, !dbg !1908

207:                                              ; preds = %202
  %208 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %204, i32 %37, !dbg !1909
  br label %209

209:                                              ; preds = %205, %207, %200
  %210 = phi ptr addrspace(271) [ %206, %205 ], [ %208, %207 ], [ %201, %200 ]
  %211 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %210, i32 %182, !dbg !1911
    #dbg_value(ptr addrspace(271) %211, !1665, !DIExpression(), !1673)
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 4, !dbg !1912
  %213 = load ptr addrspace(271), ptr addrspace(271) %212, align 4, !dbg !1912
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 4, !dbg !1913
  store ptr addrspace(271) %131, ptr addrspace(271) %214, align 4, !dbg !1914
  store ptr addrspace(271) %131, ptr addrspace(271) %212, align 4, !dbg !1915
  br label %215, !dbg !1916

215:                                              ; preds = %129, %115, %104, %93, %51, %14, %209
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !1916
  ret void, !dbg !1917
}

; Function Attrs: noimplicitfloat
declare !dbg !1918 dso_local float @Port_WideFactor() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1921 dso_local void @Vec4_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @EftPart10_IsCornerOffScreen(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #4 !dbg !1764 {
    #dbg_value(i32 %0, !1763, !DIExpression(), !1922)
    #dbg_value(i32 %1, !1768, !DIExpression(), !1922)
    #dbg_value(i32 %2, !1769, !DIExpression(), !1922)
  %4 = icmp slt i32 %2, 1, !dbg !1923
  %5 = add i32 %0, -65520, !dbg !1924
  %6 = icmp ult i32 %5, -65519, !dbg !1924
  %7 = or i1 %6, %4, !dbg !1924
  %8 = add i32 %1, -65520, !dbg !1924
  %9 = icmp ult i32 %8, -65519, !dbg !1924
  %10 = or i1 %9, %7, !dbg !1924
  %11 = zext i1 %10 to i32, !dbg !1924
  ret i32 %11, !dbg !1925
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_InitSpin(ptr noundef captures(none) initializes((600, 608), (616, 624)) %0) local_unnamed_addr #2 !dbg !1926 {
    #dbg_value(ptr %0, !1930, !DIExpression(), !1933)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1934
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !1935
    #dbg_value(ptr addrspace(271) %3, !1931, !DIExpression(), !1933)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 500, !dbg !1936
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1936
  %6 = and i32 %5, 32, !dbg !1938
  %7 = icmp eq i32 %6, 0, !dbg !1939
  br i1 %7, label %33, label %8, !dbg !1940

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 388, !dbg !1941
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !1943
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 400, !dbg !1944
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !1945
  %13 = fadd float %10, %12, !dbg !1946
  %14 = tail call float @Rand_FloatRange(float noundef %10, float noundef %13) #10, !dbg !1947
  %15 = fmul float %14, 0x401921FB40000000, !dbg !1948
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !1949
  store float %15, ptr %16, align 8, !dbg !1950
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 412, !dbg !1951
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !1952
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 424, !dbg !1953
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !1954
  %21 = fadd float %18, %20, !dbg !1955
  %22 = tail call float @Rand_FloatRange(float noundef %18, float noundef %21) #10, !dbg !1956
  %23 = fmul float %22, 0x401921FB40000000, !dbg !1957
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !1958
  store float %23, ptr %24, align 4, !dbg !1959
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 436, !dbg !1960
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !1961
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 448, !dbg !1962
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !1963
  %29 = fadd float %26, %28, !dbg !1964
  %30 = tail call float @Rand_FloatRange(float noundef %26, float noundef %29) #10, !dbg !1965
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !1966
  store float %30, ptr %31, align 8, !dbg !1967
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 460, !dbg !1968
  br label %145, !dbg !1969

33:                                               ; preds = %1
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 472, !dbg !1970
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1970
  %36 = fmul float %35, 3.000000e+01, !dbg !1971
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 948, !dbg !1972
  store float %36, ptr %37, align 4, !dbg !1973
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 476, !dbg !1974
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !1974
  %40 = fmul float %36, %39, !dbg !1975
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 952, !dbg !1976
  store float %40, ptr %41, align 8, !dbg !1977
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 388, !dbg !1978
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !1979
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 400, !dbg !1980
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !1981
  %46 = fadd float %43, %45, !dbg !1982
  %47 = tail call float @Rand_FloatRange(float noundef %43, float noundef %46) #10, !dbg !1983
  %48 = fmul float %47, 0x401921FB40000000, !dbg !1984
    #dbg_value(float %48, !1932, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1933)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 392, !dbg !1985
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !1985
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 404, !dbg !1986
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !1986
  %53 = fadd float %50, %52, !dbg !1987
  %54 = tail call float @Rand_FloatRange(float noundef %50, float noundef %53) #10, !dbg !1988
  %55 = fmul float %54, 0x401921FB40000000, !dbg !1989
    #dbg_value(float %55, !1932, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1933)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 396, !dbg !1990
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !1990
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 408, !dbg !1991
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !1991
  %60 = fadd float %57, %59, !dbg !1992
  %61 = tail call float @Rand_FloatRange(float noundef %57, float noundef %60) #10, !dbg !1993
  %62 = fmul float %61, 0x401921FB40000000, !dbg !1994
    #dbg_value(float %62, !1932, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1933)
  %63 = fsub float %55, %48, !dbg !1995
  %64 = load float, ptr %41, align 8, !dbg !1996
  %65 = fdiv float %63, %64, !dbg !1997
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !1998
  store float %65, ptr %66, align 8, !dbg !1999
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !2000
  store float %48, ptr %67, align 8, !dbg !2001
  %68 = fsub float %62, %55, !dbg !2002
  %69 = load float, ptr %37, align 4, !dbg !2003
  %70 = fsub float %69, %64, !dbg !2004
  %71 = fdiv float %68, %70, !dbg !2005
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 628, !dbg !2006
  store float %71, ptr %72, align 4, !dbg !2007
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 412, !dbg !2008
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !2009
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 424, !dbg !2010
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !2011
  %77 = fadd float %74, %76, !dbg !2012
  %78 = tail call float @Rand_FloatRange(float noundef %74, float noundef %77) #10, !dbg !2013
  %79 = fmul float %78, 0x401921FB40000000, !dbg !2014
    #dbg_value(float %79, !1932, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1933)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 416, !dbg !2015
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !2015
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 428, !dbg !2016
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !2016
  %84 = fadd float %81, %83, !dbg !2017
  %85 = tail call float @Rand_FloatRange(float noundef %81, float noundef %84) #10, !dbg !2018
  %86 = fmul float %85, 0x401921FB40000000, !dbg !2019
    #dbg_value(float %86, !1932, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1933)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 420, !dbg !2020
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !2020
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 432, !dbg !2021
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !2021
  %91 = fadd float %88, %90, !dbg !2022
  %92 = tail call float @Rand_FloatRange(float noundef %88, float noundef %91) #10, !dbg !2023
  %93 = fmul float %92, 0x401921FB40000000, !dbg !2024
    #dbg_value(float %93, !1932, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1933)
  %94 = fsub float %86, %79, !dbg !2025
  %95 = load float, ptr %41, align 8, !dbg !2026
  %96 = fdiv float %94, %95, !dbg !2027
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 632, !dbg !2028
  store float %96, ptr %97, align 8, !dbg !2029
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !2030
  store float %79, ptr %98, align 4, !dbg !2031
  %99 = fsub float %93, %86, !dbg !2032
  %100 = load float, ptr %37, align 4, !dbg !2033
  %101 = fsub float %100, %95, !dbg !2034
  %102 = fdiv float %99, %101, !dbg !2035
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 636, !dbg !2036
  store float %102, ptr %103, align 4, !dbg !2037
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 436, !dbg !2038
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !2039
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 448, !dbg !2040
  %107 = load float, ptr addrspace(271) %106, align 4, !dbg !2041
  %108 = fadd float %105, %107, !dbg !2042
  %109 = tail call float @Rand_FloatRange(float noundef %105, float noundef %108) #10, !dbg !2043
    #dbg_value(float %109, !1932, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1933)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 440, !dbg !2044
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !2044
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 452, !dbg !2045
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !2045
  %114 = fadd float %111, %113, !dbg !2046
  %115 = tail call float @Rand_FloatRange(float noundef %111, float noundef %114) #10, !dbg !2047
    #dbg_value(float %115, !1932, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1933)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 444, !dbg !2048
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !2048
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 456, !dbg !2049
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !2049
  %120 = fadd float %117, %119, !dbg !2050
  %121 = tail call float @Rand_FloatRange(float noundef %117, float noundef %120) #10, !dbg !2051
    #dbg_value(float %121, !1932, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1933)
  %122 = fsub float %115, %109, !dbg !2052
  %123 = load float, ptr %41, align 8, !dbg !2053
  %124 = fdiv float %122, %123, !dbg !2054
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 640, !dbg !2055
  store float %124, ptr %125, align 8, !dbg !2056
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !2057
  store float %109, ptr %126, align 8, !dbg !2058
  %127 = fsub float %121, %115, !dbg !2059
  %128 = load float, ptr %37, align 4, !dbg !2060
  %129 = fsub float %128, %123, !dbg !2061
  %130 = fdiv float %127, %129, !dbg !2062
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 644, !dbg !2063
  store float %130, ptr %131, align 4, !dbg !2064
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 460, !dbg !2065
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 464, !dbg !2066
  %134 = load float, ptr addrspace(271) %133, align 4, !dbg !2066
  %135 = load float, ptr addrspace(271) %132, align 4, !dbg !2067
  %136 = fsub float %134, %135, !dbg !2068
  %137 = fdiv float %136, %123, !dbg !2069
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 648, !dbg !2070
  store float %137, ptr %138, align 8, !dbg !2071
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 468, !dbg !2072
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !2072
  %141 = load float, ptr addrspace(271) %133, align 4, !dbg !2073
  %142 = fsub float %140, %141, !dbg !2074
  %143 = fdiv float %142, %129, !dbg !2075
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 652, !dbg !2076
  store float %143, ptr %144, align 4, !dbg !2077
  br label %145, !dbg !2078

145:                                              ; preds = %33, %8
  %146 = phi ptr addrspace(271) [ %132, %33 ], [ %32, %8 ]
  %147 = load float, ptr addrspace(271) %146, align 4, !dbg !1933
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !1933
  store float %147, ptr %148, align 4, !dbg !1933
  ret void, !dbg !2079
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_UpdateSpin(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !2080 {
    #dbg_value(ptr %0, !2082, !DIExpression(), !2083)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2084
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !2084
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 500, !dbg !2086
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2086
  %6 = and i32 %5, 32, !dbg !2087
  %7 = icmp eq i32 %6, 0, !dbg !2088
  br i1 %7, label %8, label %54, !dbg !2089

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 928, !dbg !2090
  %10 = load float, ptr %9, align 8, !dbg !2090
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 952, !dbg !2093
  %12 = load float, ptr %11, align 8, !dbg !2093
  %13 = fcmp olt float %10, %12, !dbg !2094
  br i1 %13, label %14, label %26, !dbg !2095

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !2096
  %16 = load float, ptr %15, align 8, !dbg !2098
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !2099
  %18 = load float, ptr %17, align 8, !dbg !2100
  %19 = fadd float %16, %18, !dbg !2101
  store float %19, ptr %17, align 8, !dbg !2102
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 632, !dbg !2103
  %21 = load float, ptr %20, align 8, !dbg !2104
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !2105
  %23 = load float, ptr %22, align 4, !dbg !2106
  %24 = fadd float %21, %23, !dbg !2107
  store float %24, ptr %22, align 4, !dbg !2108
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 640, !dbg !2109
  br label %42, !dbg !2110

26:                                               ; preds = %8
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 948, !dbg !2111
  %28 = load float, ptr %27, align 4, !dbg !2111
  %29 = fcmp olt float %10, %28, !dbg !2113
  br i1 %29, label %30, label %54, !dbg !2114

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 628, !dbg !2115
  %32 = load float, ptr %31, align 4, !dbg !2115
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !2117
  %34 = load float, ptr %33, align 8, !dbg !2118
  %35 = fadd float %32, %34, !dbg !2119
  store float %35, ptr %33, align 8, !dbg !2120
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 636, !dbg !2121
  %37 = load float, ptr %36, align 4, !dbg !2121
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !2122
  %39 = load float, ptr %38, align 4, !dbg !2123
  %40 = fadd float %37, %39, !dbg !2124
  store float %40, ptr %38, align 4, !dbg !2125
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 644, !dbg !2126
  br label %42, !dbg !2127

42:                                               ; preds = %30, %14
  %43 = phi ptr [ %41, %30 ], [ %25, %14 ]
  %44 = phi i64 [ 652, %30 ], [ 648, %14 ]
  %45 = load float, ptr %43, align 4, !dbg !2128
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !2128
  %47 = load float, ptr %46, align 8, !dbg !2128
  %48 = fadd float %45, %47, !dbg !2128
  store float %48, ptr %46, align 8, !dbg !2128
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 %44, !dbg !2128
  %50 = load float, ptr %49, align 4, !dbg !2128
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !2128
  %52 = load float, ptr %51, align 4, !dbg !2128
  %53 = fadd float %50, %52, !dbg !2128
  store float %53, ptr %51, align 4, !dbg !2128
  br label %54, !dbg !2129

54:                                               ; preds = %42, %26, %1
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !2129
  %56 = load float, ptr %55, align 8, !dbg !2129
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 608, !dbg !2130
  %58 = load float, ptr %57, align 8, !dbg !2131
  %59 = fadd float %56, %58, !dbg !2132
  store float %59, ptr %57, align 8, !dbg !2133
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !2134
  %61 = load float, ptr %60, align 4, !dbg !2134
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 612, !dbg !2135
  %63 = load float, ptr %62, align 4, !dbg !2136
  %64 = fadd float %61, %63, !dbg !2137
  store float %64, ptr %62, align 4, !dbg !2138
  %65 = tail call float @EftMath_WrapAngle(float noundef %59) #10, !dbg !2139
  store float %65, ptr %57, align 8, !dbg !2140
  %66 = load float, ptr %62, align 4, !dbg !2141
  %67 = tail call float @EftMath_WrapAngle(float noundef %66) #10, !dbg !2142
  store float %67, ptr %62, align 4, !dbg !2143
  ret void, !dbg !2144
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_StartKeys(ptr noundef %0) local_unnamed_addr #2 !dbg !2145 {
    #dbg_value(ptr %0, !2147, !DIExpression(), !2151)
    #dbg_value(i32 0, !2148, !DIExpression(), !2151)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2152
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !2153
    #dbg_value(ptr addrspace(271) %3, !2149, !DIExpression(), !2151)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2154
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2155
    #dbg_value(ptr addrspace(271) %5, !2150, !DIExpression(), !2151)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 928, !dbg !2156
  %7 = load float, ptr %6, align 8, !dbg !2156
  %8 = fcmp ole float %7, 0.000000e+00, !dbg !2158
  br i1 %8, label %12, label %9, !dbg !2159

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 388
  %11 = load float, ptr %10, align 4, !dbg !2160
  br label %21, !dbg !2159

12:                                               ; preds = %1
    #dbg_value(i32 1, !2148, !DIExpression(), !2151)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 480, !dbg !2162
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !2162
  %15 = fmul float %14, 3.000000e+01, !dbg !2164
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !2165
  store float %15, ptr %16, align 8, !dbg !2166
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 484, !dbg !2167
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !2167
  %19 = fmul float %15, %18, !dbg !2168
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 388, !dbg !2169
  store float %19, ptr %20, align 4, !dbg !2170
  br label %21, !dbg !2171

21:                                               ; preds = %9, %12
  %22 = phi float [ %11, %9 ], [ %19, %12 ], !dbg !2160
    #dbg_value(i32 poison, !2148, !DIExpression(), !2151)
  %23 = fcmp ugt float %22, %7, !dbg !2172
  br i1 %23, label %31, label %24, !dbg !2173

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 960, !dbg !2174
  %26 = load i32, ptr %25, align 8, !dbg !2174
  %27 = and i32 %26, 131072, !dbg !2175
  %28 = icmp eq i32 %27, 0, !dbg !2176
  br i1 %28, label %29, label %31, !dbg !2177

29:                                               ; preds = %24
    #dbg_value(i32 2, !2148, !DIExpression(), !2151)
  %30 = or disjoint i32 %26, 131072, !dbg !2178
  store i32 %30, ptr %25, align 8, !dbg !2180
  br label %32, !dbg !2181

31:                                               ; preds = %24, %21
    #dbg_value(i32 poison, !2148, !DIExpression(), !2151)
  br i1 %8, label %32, label %336, !dbg !2183

32:                                               ; preds = %29, %31
  %33 = phi i32 [ 2, %29 ], [ 1, %31 ]
  %34 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %3, i32 %33, !dbg !2184
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !2184
  %36 = add nsw i32 %33, -1, !dbg !2186
  %37 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %3, i32 %36, !dbg !2187
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !2187
  %39 = fsub float %35, %38, !dbg !2188
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 140, !dbg !2189
  store float %39, ptr %40, align 4, !dbg !2190
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 4, !dbg !2191
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !2191
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !2192
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !2192
  %45 = fsub float %42, %44, !dbg !2193
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !2194
  store float %45, ptr %46, align 4, !dbg !2195
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !2196
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !2196
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 8, !dbg !2197
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !2197
  %51 = fsub float %48, %50, !dbg !2198
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !2199
  store float %51, ptr %52, align 4, !dbg !2200
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !2201
  %54 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %53, i32 %33, !dbg !2202
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !2202
  %56 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %53, i32 %36, !dbg !2203
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !2203
  %58 = fsub float %55, %57, !dbg !2204
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !2205
  store float %58, ptr %59, align 4, !dbg !2206
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 4, !dbg !2207
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !2207
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !2208
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !2208
  %64 = fsub float %61, %63, !dbg !2209
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !2210
  store float %64, ptr %65, align 4, !dbg !2211
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 8, !dbg !2212
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !2212
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 8, !dbg !2213
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !2213
  %70 = fsub float %67, %69, !dbg !2214
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !2215
  store float %70, ptr %71, align 4, !dbg !2216
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !2217
  %73 = getelementptr inbounds nuw float, ptr addrspace(271) %72, i32 %33, !dbg !2218
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !2218
  %75 = getelementptr inbounds nuw float, ptr addrspace(271) %72, i32 %36, !dbg !2219
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !2219
  %77 = fsub float %74, %76, !dbg !2220
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !2221
  store float %77, ptr %78, align 4, !dbg !2222
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2223
  %80 = getelementptr inbounds nuw float, ptr addrspace(271) %79, i32 %33, !dbg !2224
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !2224
  %82 = getelementptr inbounds nuw float, ptr addrspace(271) %79, i32 %36, !dbg !2225
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !2225
  %84 = fsub float %81, %83, !dbg !2226
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !2227
  store float %84, ptr %85, align 4, !dbg !2228
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !2229
  %87 = getelementptr inbounds nuw float, ptr addrspace(271) %86, i32 %33, !dbg !2230
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !2230
  %89 = getelementptr inbounds nuw float, ptr addrspace(271) %86, i32 %36, !dbg !2231
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !2231
  %91 = fsub float %88, %90, !dbg !2232
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !2233
  store float %91, ptr %92, align 4, !dbg !2234
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !2235
  %94 = getelementptr inbounds nuw float, ptr addrspace(271) %93, i32 %33, !dbg !2236
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !2236
  %96 = getelementptr inbounds nuw float, ptr addrspace(271) %93, i32 %36, !dbg !2237
  %97 = load float, ptr addrspace(271) %96, align 4, !dbg !2237
  %98 = fsub float %95, %97, !dbg !2238
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !2239
  store float %98, ptr %99, align 4, !dbg !2240
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2241
  %101 = getelementptr inbounds nuw float, ptr addrspace(271) %100, i32 %33, !dbg !2242
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !2242
  %103 = getelementptr inbounds nuw float, ptr addrspace(271) %100, i32 %36, !dbg !2243
  %104 = load float, ptr addrspace(271) %103, align 4, !dbg !2243
  %105 = fsub float %102, %104, !dbg !2244
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !2245
  store float %105, ptr %106, align 4, !dbg !2246
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !2247
  %108 = getelementptr inbounds nuw float, ptr addrspace(271) %107, i32 %33, !dbg !2248
  %109 = load float, ptr addrspace(271) %108, align 4, !dbg !2248
  %110 = getelementptr inbounds nuw float, ptr addrspace(271) %107, i32 %36, !dbg !2249
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !2249
  %112 = fsub float %109, %111, !dbg !2250
  %113 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !2251
  store float %112, ptr %113, align 4, !dbg !2252
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !2253
  %115 = getelementptr inbounds nuw float, ptr addrspace(271) %114, i32 %33, !dbg !2254
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !2254
  %117 = getelementptr inbounds nuw float, ptr addrspace(271) %114, i32 %36, !dbg !2255
  %118 = load float, ptr addrspace(271) %117, align 4, !dbg !2255
  %119 = fsub float %116, %118, !dbg !2256
  %120 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !2257
  store float %119, ptr %120, align 4, !dbg !2258
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !2259
  %122 = getelementptr inbounds nuw float, ptr addrspace(271) %121, i32 %33, !dbg !2260
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !2260
  %124 = getelementptr inbounds nuw float, ptr addrspace(271) %121, i32 %36, !dbg !2261
  %125 = load float, ptr addrspace(271) %124, align 4, !dbg !2261
  %126 = fsub float %123, %125, !dbg !2262
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !2263
  store float %126, ptr %127, align 4, !dbg !2264
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !2265
  %129 = getelementptr inbounds nuw float, ptr addrspace(271) %128, i32 %33, !dbg !2266
  %130 = load float, ptr addrspace(271) %129, align 4, !dbg !2266
  %131 = getelementptr inbounds nuw float, ptr addrspace(271) %128, i32 %36, !dbg !2267
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !2267
  %133 = fsub float %130, %132, !dbg !2268
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !2269
  store float %133, ptr %134, align 4, !dbg !2270
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 180, !dbg !2271
  %136 = getelementptr inbounds nuw float, ptr addrspace(271) %135, i32 %33, !dbg !2272
  %137 = load float, ptr addrspace(271) %136, align 4, !dbg !2272
  %138 = getelementptr inbounds nuw float, ptr addrspace(271) %135, i32 %36, !dbg !2273
  %139 = load float, ptr addrspace(271) %138, align 4, !dbg !2273
  %140 = fsub float %137, %139, !dbg !2274
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !2275
  store float %140, ptr %141, align 4, !dbg !2276
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !2277
  %143 = getelementptr inbounds nuw float, ptr addrspace(271) %142, i32 %33, !dbg !2278
  %144 = load float, ptr addrspace(271) %143, align 4, !dbg !2278
  %145 = getelementptr inbounds nuw float, ptr addrspace(271) %142, i32 %36, !dbg !2279
  %146 = load float, ptr addrspace(271) %145, align 4, !dbg !2279
  %147 = fsub float %144, %146, !dbg !2280
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !2281
  store float %147, ptr %148, align 4, !dbg !2282
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 204, !dbg !2283
  %150 = getelementptr inbounds nuw float, ptr addrspace(271) %149, i32 %33, !dbg !2284
  %151 = load float, ptr addrspace(271) %150, align 4, !dbg !2284
  %152 = getelementptr inbounds nuw float, ptr addrspace(271) %149, i32 %36, !dbg !2285
  %153 = load float, ptr addrspace(271) %152, align 4, !dbg !2285
  %154 = fsub float %151, %153, !dbg !2286
  %155 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !2287
  store float %154, ptr %155, align 4, !dbg !2288
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 216, !dbg !2289
  %157 = getelementptr inbounds nuw float, ptr addrspace(271) %156, i32 %33, !dbg !2290
  %158 = load float, ptr addrspace(271) %157, align 4, !dbg !2290
  %159 = getelementptr inbounds nuw float, ptr addrspace(271) %156, i32 %36, !dbg !2291
  %160 = load float, ptr addrspace(271) %159, align 4, !dbg !2291
  %161 = fsub float %158, %160, !dbg !2292
  %162 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !2293
  store float %161, ptr %162, align 4, !dbg !2294
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 228, !dbg !2295
  %164 = getelementptr inbounds nuw float, ptr addrspace(271) %163, i32 %33, !dbg !2296
  %165 = load float, ptr addrspace(271) %164, align 4, !dbg !2296
  %166 = getelementptr inbounds nuw float, ptr addrspace(271) %163, i32 %36, !dbg !2297
  %167 = load float, ptr addrspace(271) %166, align 4, !dbg !2297
  %168 = fsub float %165, %167, !dbg !2298
  %169 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !2299
  store float %168, ptr %169, align 4, !dbg !2300
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !2301
  %171 = getelementptr inbounds nuw float, ptr addrspace(271) %170, i32 %33, !dbg !2302
  %172 = load float, ptr addrspace(271) %171, align 4, !dbg !2302
  %173 = getelementptr inbounds nuw float, ptr addrspace(271) %170, i32 %36, !dbg !2303
  %174 = load float, ptr addrspace(271) %173, align 4, !dbg !2303
  %175 = fsub float %172, %174, !dbg !2304
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !2305
  store float %175, ptr %176, align 4, !dbg !2306
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 252, !dbg !2307
  %178 = getelementptr inbounds nuw float, ptr addrspace(271) %177, i32 %33, !dbg !2308
  %179 = load float, ptr addrspace(271) %178, align 4, !dbg !2308
  %180 = getelementptr inbounds nuw float, ptr addrspace(271) %177, i32 %36, !dbg !2309
  %181 = load float, ptr addrspace(271) %180, align 4, !dbg !2309
  %182 = fsub float %179, %181, !dbg !2310
  %183 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !2311
  store float %182, ptr %183, align 4, !dbg !2312
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 264, !dbg !2313
  %185 = getelementptr inbounds nuw float, ptr addrspace(271) %184, i32 %33, !dbg !2314
  %186 = load float, ptr addrspace(271) %185, align 4, !dbg !2314
  %187 = getelementptr inbounds nuw float, ptr addrspace(271) %184, i32 %36, !dbg !2315
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !2315
  %189 = fsub float %186, %188, !dbg !2316
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !2317
  store float %189, ptr %190, align 4, !dbg !2318
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 276, !dbg !2319
  %192 = getelementptr inbounds nuw float, ptr addrspace(271) %191, i32 %33, !dbg !2320
  %193 = load float, ptr addrspace(271) %192, align 4, !dbg !2320
  %194 = getelementptr inbounds nuw float, ptr addrspace(271) %191, i32 %36, !dbg !2321
  %195 = load float, ptr addrspace(271) %194, align 4, !dbg !2321
  %196 = fsub float %193, %195, !dbg !2322
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !2323
  store float %196, ptr %197, align 4, !dbg !2324
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 288, !dbg !2325
  %199 = getelementptr inbounds nuw float, ptr addrspace(271) %198, i32 %33, !dbg !2326
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !2326
  %201 = getelementptr inbounds nuw float, ptr addrspace(271) %198, i32 %36, !dbg !2327
  %202 = load float, ptr addrspace(271) %201, align 4, !dbg !2327
  %203 = fsub float %200, %202, !dbg !2328
  %204 = getelementptr inbounds nuw i8, ptr %0, i64 324, !dbg !2329
  store float %203, ptr %204, align 4, !dbg !2330
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 300, !dbg !2331
  %206 = getelementptr inbounds nuw float, ptr addrspace(271) %205, i32 %33, !dbg !2332
  %207 = load float, ptr addrspace(271) %206, align 4, !dbg !2332
  %208 = getelementptr inbounds nuw float, ptr addrspace(271) %205, i32 %36, !dbg !2333
  %209 = load float, ptr addrspace(271) %208, align 4, !dbg !2333
  %210 = fsub float %207, %209, !dbg !2334
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 332, !dbg !2335
  store float %210, ptr %211, align 4, !dbg !2336
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 312, !dbg !2337
  %213 = getelementptr inbounds nuw float, ptr addrspace(271) %212, i32 %33, !dbg !2338
  %214 = load float, ptr addrspace(271) %213, align 4, !dbg !2338
  %215 = getelementptr inbounds nuw float, ptr addrspace(271) %212, i32 %36, !dbg !2339
  %216 = load float, ptr addrspace(271) %215, align 4, !dbg !2339
  %217 = fsub float %214, %216, !dbg !2340
  %218 = getelementptr inbounds nuw i8, ptr %0, i64 340, !dbg !2341
  store float %217, ptr %218, align 4, !dbg !2342
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 324, !dbg !2343
  %220 = getelementptr inbounds nuw float, ptr addrspace(271) %219, i32 %33, !dbg !2344
  %221 = load float, ptr addrspace(271) %220, align 4, !dbg !2344
  %222 = getelementptr inbounds nuw float, ptr addrspace(271) %219, i32 %36, !dbg !2345
  %223 = load float, ptr addrspace(271) %222, align 4, !dbg !2345
  %224 = fsub float %221, %223, !dbg !2346
  %225 = getelementptr inbounds nuw i8, ptr %0, i64 348, !dbg !2347
  store float %224, ptr %225, align 4, !dbg !2348
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 336, !dbg !2349
  %227 = getelementptr inbounds nuw float, ptr addrspace(271) %226, i32 %33, !dbg !2350
  %228 = load float, ptr addrspace(271) %227, align 4, !dbg !2350
  %229 = getelementptr inbounds nuw float, ptr addrspace(271) %226, i32 %36, !dbg !2351
  %230 = load float, ptr addrspace(271) %229, align 4, !dbg !2351
  %231 = fsub float %228, %230, !dbg !2352
  %232 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !2353
  store float %231, ptr %232, align 4, !dbg !2354
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 348, !dbg !2355
  %234 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %233, i32 %33, !dbg !2356
  %235 = load float, ptr addrspace(271) %234, align 4, !dbg !2356
  %236 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %233, i32 %36, !dbg !2357
  %237 = load float, ptr addrspace(271) %236, align 4, !dbg !2357
  %238 = fsub float %235, %237, !dbg !2358
  %239 = getelementptr inbounds nuw i8, ptr %0, i64 368, !dbg !2359
  store float %238, ptr %239, align 8, !dbg !2360
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 4, !dbg !2361
  %241 = load float, ptr addrspace(271) %240, align 4, !dbg !2361
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 4, !dbg !2362
  %243 = load float, ptr addrspace(271) %242, align 4, !dbg !2362
  %244 = fsub float %241, %243, !dbg !2363
  %245 = getelementptr inbounds nuw i8, ptr %0, i64 372, !dbg !2364
  store float %244, ptr %245, align 4, !dbg !2365
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 372, !dbg !2366
  %247 = getelementptr inbounds nuw float, ptr addrspace(271) %246, i32 %33, !dbg !2367
  %248 = load float, ptr addrspace(271) %247, align 4, !dbg !2367
  %249 = getelementptr inbounds nuw float, ptr addrspace(271) %246, i32 %36, !dbg !2368
  %250 = load float, ptr addrspace(271) %249, align 4, !dbg !2368
  %251 = fsub float %248, %250, !dbg !2369
  %252 = getelementptr inbounds nuw i8, ptr %0, i64 380, !dbg !2370
  store float %251, ptr %252, align 4, !dbg !2371
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192, !dbg !2372
  %254 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %253, i32 %33, !dbg !2373
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !2373
  %256 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %253, i32 %36, !dbg !2374
  %257 = load float, ptr addrspace(271) %256, align 4, !dbg !2374
  %258 = fsub float %255, %257, !dbg !2375
  %259 = getelementptr inbounds nuw i8, ptr %0, i64 536, !dbg !2376
  store float %258, ptr %259, align 8, !dbg !2377
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 4, !dbg !2378
  %261 = load float, ptr addrspace(271) %260, align 4, !dbg !2378
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 4, !dbg !2379
  %263 = load float, ptr addrspace(271) %262, align 4, !dbg !2379
  %264 = fsub float %261, %263, !dbg !2380
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 540, !dbg !2381
  store float %264, ptr %265, align 4, !dbg !2382
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 216, !dbg !2383
  %267 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %266, i32 %33, !dbg !2384
  %268 = load float, ptr addrspace(271) %267, align 4, !dbg !2384
  %269 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %266, i32 %36, !dbg !2385
  %270 = load float, ptr addrspace(271) %269, align 4, !dbg !2385
  %271 = fsub float %268, %270, !dbg !2386
  %272 = getelementptr inbounds nuw i8, ptr %0, i64 552, !dbg !2387
  store float %271, ptr %272, align 8, !dbg !2388
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 4, !dbg !2389
  %274 = load float, ptr addrspace(271) %273, align 4, !dbg !2389
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 4, !dbg !2390
  %276 = load float, ptr addrspace(271) %275, align 4, !dbg !2390
  %277 = fsub float %274, %276, !dbg !2391
  %278 = getelementptr inbounds nuw i8, ptr %0, i64 556, !dbg !2392
  store float %277, ptr %278, align 4, !dbg !2393
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240, !dbg !2394
  %280 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %279, i32 %33, !dbg !2395
  %281 = load float, ptr addrspace(271) %280, align 4, !dbg !2395
  %282 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %279, i32 %36, !dbg !2396
  %283 = load float, ptr addrspace(271) %282, align 4, !dbg !2396
  %284 = fsub float %281, %283, !dbg !2397
  %285 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !2398
  store float %284, ptr %285, align 8, !dbg !2399
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 4, !dbg !2400
  %287 = load float, ptr addrspace(271) %286, align 4, !dbg !2400
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 4, !dbg !2401
  %289 = load float, ptr addrspace(271) %288, align 4, !dbg !2401
  %290 = fsub float %287, %289, !dbg !2402
  %291 = getelementptr inbounds nuw i8, ptr %0, i64 572, !dbg !2403
  store float %290, ptr %291, align 4, !dbg !2404
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 264, !dbg !2405
  %293 = getelementptr inbounds nuw float, ptr addrspace(271) %292, i32 %33, !dbg !2406
  %294 = load float, ptr addrspace(271) %293, align 4, !dbg !2406
  %295 = getelementptr inbounds nuw float, ptr addrspace(271) %292, i32 %36, !dbg !2407
  %296 = load float, ptr addrspace(271) %295, align 4, !dbg !2407
  %297 = fsub float %294, %296, !dbg !2408
  %298 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !2409
  store float %297, ptr %298, align 4, !dbg !2410
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 276, !dbg !2411
  %300 = getelementptr inbounds nuw float, ptr addrspace(271) %299, i32 %33, !dbg !2412
  %301 = load float, ptr addrspace(271) %300, align 4, !dbg !2412
  %302 = getelementptr inbounds nuw float, ptr addrspace(271) %299, i32 %36, !dbg !2413
  %303 = load float, ptr addrspace(271) %302, align 4, !dbg !2413
  %304 = fsub float %301, %303, !dbg !2414
  %305 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !2415
  store float %304, ptr %305, align 4, !dbg !2416
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 288, !dbg !2417
  %307 = getelementptr inbounds nuw float, ptr addrspace(271) %306, i32 %33, !dbg !2418
  %308 = load float, ptr addrspace(271) %307, align 4, !dbg !2418
  %309 = getelementptr inbounds nuw float, ptr addrspace(271) %306, i32 %36, !dbg !2419
  %310 = load float, ptr addrspace(271) %309, align 4, !dbg !2419
  %311 = fsub float %308, %310, !dbg !2420
  %312 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !2421
  store float %311, ptr %312, align 4, !dbg !2422
  %313 = getelementptr inbounds nuw i8, ptr %0, i64 416, !dbg !2423
  %314 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %5, i32 %33, !dbg !2424
  %315 = addrspacecast ptr addrspace(271) %314 to ptr, !dbg !2425
  %316 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %5, i32 %36, !dbg !2426
  %317 = addrspacecast ptr addrspace(271) %316 to ptr, !dbg !2427
  tail call void @Vec4_Sub(ptr noundef nonnull %313, ptr noundef %315, ptr noundef %317) #10, !dbg !2428
  %318 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !2429
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !2430
  %320 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %319, i32 %33, !dbg !2431
  %321 = addrspacecast ptr addrspace(271) %320 to ptr, !dbg !2432
  %322 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %319, i32 %36, !dbg !2433
  %323 = addrspacecast ptr addrspace(271) %322 to ptr, !dbg !2434
  tail call void @Vec4_Sub(ptr noundef nonnull %318, ptr noundef %321, ptr noundef %323) #10, !dbg !2435
  %324 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !2436
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !2437
  %326 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %325, i32 %33, !dbg !2438
  %327 = addrspacecast ptr addrspace(271) %326 to ptr, !dbg !2439
  %328 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %325, i32 %36, !dbg !2440
  %329 = addrspacecast ptr addrspace(271) %328 to ptr, !dbg !2441
  tail call void @Vec4_Sub(ptr noundef nonnull %324, ptr noundef %327, ptr noundef %329) #10, !dbg !2442
  %330 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !2443
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !2444
  %332 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %331, i32 %33, !dbg !2445
  %333 = addrspacecast ptr addrspace(271) %332 to ptr, !dbg !2446
  %334 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %331, i32 %36, !dbg !2447
  %335 = addrspacecast ptr addrspace(271) %334 to ptr, !dbg !2448
  tail call void @Vec4_Sub(ptr noundef nonnull %330, ptr noundef %333, ptr noundef %335) #10, !dbg !2449
  br label %336, !dbg !2450

336:                                              ; preds = %32, %31
  ret void, !dbg !2451
}

; Function Attrs: noimplicitfloat
declare !dbg !2452 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_UpdateKeys(ptr noundef initializes((128, 140), (152, 164), (176, 180), (184, 188), (192, 196), (200, 204), (208, 212), (216, 220), (224, 228), (232, 236), (240, 244), (248, 252), (256, 260), (264, 268), (272, 276), (280, 284), (288, 292), (296, 300), (304, 308), (312, 316), (320, 324), (328, 332), (336, 340), (344, 348), (352, 356), (360, 368), (376, 380), (528, 536), (544, 552), (560, 568), (576, 580), (584, 588), (592, 596)) %0) local_unnamed_addr #2 !dbg !2453 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2462
    #dbg_assign(i1 poison, !2456, !DIExpression(), !2462, ptr %2, !DIExpression(), !2463)
    #dbg_value(ptr %0, !2455, !DIExpression(), !2463)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !2464
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2465
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !2466
    #dbg_value(ptr addrspace(271) %4, !2458, !DIExpression(), !2463)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2467
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2468
    #dbg_value(ptr addrspace(271) %6, !2459, !DIExpression(), !2463)
    #dbg_value(ptr addrspace(271) poison, !2461, !DIExpression(), !2463)
  %7 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #10, !dbg !2469
    #dbg_value(i32 0, !2457, !DIExpression(), !2463)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 960, !dbg !2470
  %9 = load i32, ptr %8, align 8, !dbg !2470
  %10 = and i32 %9, 131072, !dbg !2472
  %11 = icmp eq i32 %10, 0, !dbg !2473
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 928, !dbg !2474
  %13 = load float, ptr %12, align 8, !dbg !2474
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 388, !dbg !2474
  %15 = load float, ptr %14, align 4, !dbg !2474
  br i1 %11, label %16, label %18, !dbg !2475

16:                                               ; preds = %1
  %17 = fdiv float %13, %15, !dbg !2476
    #dbg_value(float %17, !2460, !DIExpression(), !2463)
  br label %24, !dbg !2478

18:                                               ; preds = %1
    #dbg_value(i32 1, !2457, !DIExpression(), !2463)
  %19 = fsub float %13, %15, !dbg !2479
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !2481
  %21 = load float, ptr %20, align 8, !dbg !2481
  %22 = fsub float %21, %15, !dbg !2482
  %23 = fdiv float %19, %22, !dbg !2483
    #dbg_value(float %23, !2460, !DIExpression(), !2463)
  br label %24

24:                                               ; preds = %18, %16
  %25 = phi float [ %23, %18 ], [ %17, %16 ], !dbg !2474
  %26 = phi i32 [ 1, %18 ], [ 0, %16 ], !dbg !2463
    #dbg_value(i64 poison, !2457, !DIExpression(), !2463)
    #dbg_value(float %25, !2460, !DIExpression(), !2463)
  %27 = fcmp olt float %25, 0.000000e+00, !dbg !2484
  %28 = fcmp ogt float %25, 1.000000e+00, !dbg !2485
  %29 = select i1 %28, float 1.000000e+00, float %25, !dbg !2485
  %30 = select i1 %27, float 0.000000e+00, float %29, !dbg !2485
    #dbg_value(float %30, !2460, !DIExpression(), !2463)
  %31 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %4, i32 %26, !dbg !2486
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !2486
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 140, !dbg !2487
  %34 = load float, ptr %33, align 4, !dbg !2488
  %35 = fmul float %34, %30, !dbg !2489
  %36 = fadd float %32, %35, !dbg !2490
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !2491
  store float %36, ptr %37, align 8, !dbg !2492
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !2493
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !2493
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !2494
  %41 = load float, ptr %40, align 8, !dbg !2494
  %42 = fmul float %30, %41, !dbg !2495
  %43 = fadd float %39, %42, !dbg !2496
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !2497
  store float %43, ptr %44, align 4, !dbg !2498
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !2499
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !2499
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !2500
  %48 = load float, ptr %47, align 4, !dbg !2500
  %49 = fmul float %30, %48, !dbg !2501
  %50 = fadd float %46, %49, !dbg !2502
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !2503
  store float %50, ptr %51, align 8, !dbg !2504
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !2505
  %53 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %52, i32 %26, !dbg !2506
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !2506
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !2507
  %56 = load float, ptr %55, align 4, !dbg !2508
  %57 = fmul float %30, %56, !dbg !2509
  %58 = fadd float %54, %57, !dbg !2510
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !2511
  store float %58, ptr %59, align 8, !dbg !2512
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !2513
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !2513
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !2514
  %63 = load float, ptr %62, align 8, !dbg !2514
  %64 = fmul float %30, %63, !dbg !2515
  %65 = fadd float %61, %64, !dbg !2516
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !2517
  store float %65, ptr %66, align 4, !dbg !2518
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 8, !dbg !2519
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !2519
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !2520
  %70 = load float, ptr %69, align 4, !dbg !2520
  %71 = fmul float %30, %70, !dbg !2521
  %72 = fadd float %68, %71, !dbg !2522
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2523
  store float %72, ptr %73, align 8, !dbg !2524
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !2525
  %75 = getelementptr inbounds nuw float, ptr addrspace(271) %74, i32 %26, !dbg !2526
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !2526
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !2527
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !2528
  %79 = load float, ptr %78, align 4, !dbg !2528
  %80 = fmul float %30, %79, !dbg !2529
  %81 = fadd float %76, %80, !dbg !2530
  store float %81, ptr %77, align 8, !dbg !2531
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !2532
  %83 = getelementptr inbounds nuw float, ptr addrspace(271) %82, i32 %26, !dbg !2533
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !2533
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !2534
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !2535
  %87 = load float, ptr %86, align 4, !dbg !2535
  %88 = fmul float %30, %87, !dbg !2536
  %89 = fadd float %84, %88, !dbg !2537
  store float %89, ptr %85, align 8, !dbg !2538
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !2539
  %91 = getelementptr inbounds nuw float, ptr addrspace(271) %90, i32 %26, !dbg !2540
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !2540
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !2541
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !2542
  %95 = load float, ptr %94, align 4, !dbg !2542
  %96 = fmul float %30, %95, !dbg !2543
  %97 = fadd float %92, %96, !dbg !2544
  store float %97, ptr %93, align 8, !dbg !2545
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !2546
  %99 = getelementptr inbounds nuw float, ptr addrspace(271) %98, i32 %26, !dbg !2547
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !2547
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !2548
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !2549
  %103 = load float, ptr %102, align 4, !dbg !2549
  %104 = fmul float %30, %103, !dbg !2550
  %105 = fadd float %100, %104, !dbg !2551
  store float %105, ptr %101, align 8, !dbg !2552
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !2553
  %107 = getelementptr inbounds nuw float, ptr addrspace(271) %106, i32 %26, !dbg !2554
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !2554
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !2555
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !2556
  %111 = load float, ptr %110, align 4, !dbg !2556
  %112 = fmul float %30, %111, !dbg !2557
  %113 = fadd float %108, %112, !dbg !2558
  store float %113, ptr %109, align 8, !dbg !2559
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !2560
  %115 = getelementptr inbounds nuw float, ptr addrspace(271) %114, i32 %26, !dbg !2561
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !2561
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !2562
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !2563
  %119 = load float, ptr %118, align 4, !dbg !2563
  %120 = fmul float %30, %119, !dbg !2564
  %121 = fadd float %116, %120, !dbg !2565
  store float %121, ptr %117, align 8, !dbg !2566
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !2567
  %123 = getelementptr inbounds nuw float, ptr addrspace(271) %122, i32 %26, !dbg !2568
  %124 = load float, ptr addrspace(271) %123, align 4, !dbg !2568
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !2569
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !2570
  %127 = load float, ptr %126, align 4, !dbg !2570
  %128 = fmul float %30, %127, !dbg !2571
  %129 = fadd float %124, %128, !dbg !2572
  store float %129, ptr %125, align 8, !dbg !2573
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 156, !dbg !2574
  %131 = getelementptr inbounds nuw float, ptr addrspace(271) %130, i32 %26, !dbg !2575
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !2575
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !2576
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !2577
  %135 = load float, ptr %134, align 4, !dbg !2577
  %136 = fmul float %30, %135, !dbg !2578
  %137 = fadd float %132, %136, !dbg !2579
  store float %137, ptr %133, align 8, !dbg !2580
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168, !dbg !2581
  %139 = getelementptr inbounds nuw float, ptr addrspace(271) %138, i32 %26, !dbg !2582
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !2582
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !2583
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !2584
  %143 = load float, ptr %142, align 4, !dbg !2584
  %144 = fmul float %30, %143, !dbg !2585
  %145 = fadd float %140, %144, !dbg !2586
  store float %145, ptr %141, align 8, !dbg !2587
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !2588
  %147 = getelementptr inbounds nuw float, ptr addrspace(271) %146, i32 %26, !dbg !2589
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !2589
  %149 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !2590
  %150 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !2591
  %151 = load float, ptr %150, align 4, !dbg !2591
  %152 = fmul float %30, %151, !dbg !2592
  %153 = fadd float %148, %152, !dbg !2593
  store float %153, ptr %149, align 8, !dbg !2594
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !2595
  %155 = getelementptr inbounds nuw float, ptr addrspace(271) %154, i32 %26, !dbg !2596
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !2596
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !2597
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !2598
  %159 = load float, ptr %158, align 4, !dbg !2598
  %160 = fmul float %30, %159, !dbg !2599
  %161 = fadd float %156, %160, !dbg !2600
  store float %161, ptr %157, align 8, !dbg !2601
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !2602
  %163 = getelementptr inbounds nuw float, ptr addrspace(271) %162, i32 %26, !dbg !2603
  %164 = load float, ptr addrspace(271) %163, align 4, !dbg !2603
  %165 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !2604
  %166 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !2605
  %167 = load float, ptr %166, align 4, !dbg !2605
  %168 = fmul float %30, %167, !dbg !2606
  %169 = fadd float %164, %168, !dbg !2607
  store float %169, ptr %165, align 8, !dbg !2608
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !2609
  %171 = getelementptr inbounds nuw float, ptr addrspace(271) %170, i32 %26, !dbg !2610
  %172 = load float, ptr addrspace(271) %171, align 4, !dbg !2610
  %173 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !2611
  %174 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !2612
  %175 = load float, ptr %174, align 4, !dbg !2612
  %176 = fmul float %30, %175, !dbg !2613
  %177 = fadd float %172, %176, !dbg !2614
  store float %177, ptr %173, align 8, !dbg !2615
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !2616
  %179 = getelementptr inbounds nuw float, ptr addrspace(271) %178, i32 %26, !dbg !2617
  %180 = load float, ptr addrspace(271) %179, align 4, !dbg !2617
  %181 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !2618
  %182 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !2619
  %183 = load float, ptr %182, align 4, !dbg !2619
  %184 = fmul float %30, %183, !dbg !2620
  %185 = fadd float %180, %184, !dbg !2621
  store float %185, ptr %181, align 8, !dbg !2622
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !2623
  %187 = getelementptr inbounds nuw float, ptr addrspace(271) %186, i32 %26, !dbg !2624
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !2624
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !2625
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !2626
  %191 = load float, ptr %190, align 4, !dbg !2626
  %192 = fmul float %30, %191, !dbg !2627
  %193 = fadd float %188, %192, !dbg !2628
  store float %193, ptr %189, align 8, !dbg !2629
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 252, !dbg !2630
  %195 = getelementptr inbounds nuw float, ptr addrspace(271) %194, i32 %26, !dbg !2631
  %196 = load float, ptr addrspace(271) %195, align 4, !dbg !2631
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !2632
  %198 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !2633
  %199 = load float, ptr %198, align 4, !dbg !2633
  %200 = fmul float %30, %199, !dbg !2634
  %201 = fadd float %196, %200, !dbg !2635
  store float %201, ptr %197, align 8, !dbg !2636
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !2637
  %203 = getelementptr inbounds nuw float, ptr addrspace(271) %202, i32 %26, !dbg !2638
  %204 = load float, ptr addrspace(271) %203, align 4, !dbg !2638
  %205 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !2639
  %206 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !2640
  %207 = load float, ptr %206, align 4, !dbg !2640
  %208 = fmul float %30, %207, !dbg !2641
  %209 = fadd float %204, %208, !dbg !2642
  store float %209, ptr %205, align 8, !dbg !2643
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !2644
  %211 = getelementptr inbounds nuw float, ptr addrspace(271) %210, i32 %26, !dbg !2645
  %212 = load float, ptr addrspace(271) %211, align 4, !dbg !2645
  %213 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !2646
  %214 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !2647
  %215 = load float, ptr %214, align 4, !dbg !2647
  %216 = fmul float %30, %215, !dbg !2648
  %217 = fadd float %212, %216, !dbg !2649
  store float %217, ptr %213, align 8, !dbg !2650
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !2651
  %219 = getelementptr inbounds nuw float, ptr addrspace(271) %218, i32 %26, !dbg !2652
  %220 = load float, ptr addrspace(271) %219, align 4, !dbg !2652
  %221 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !2653
  %222 = getelementptr inbounds nuw i8, ptr %0, i64 324, !dbg !2654
  %223 = load float, ptr %222, align 4, !dbg !2654
  %224 = fmul float %30, %223, !dbg !2655
  %225 = fadd float %220, %224, !dbg !2656
  store float %225, ptr %221, align 8, !dbg !2657
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 300, !dbg !2658
  %227 = getelementptr inbounds nuw float, ptr addrspace(271) %226, i32 %26, !dbg !2659
  %228 = load float, ptr addrspace(271) %227, align 4, !dbg !2659
  %229 = getelementptr inbounds nuw i8, ptr %0, i64 328, !dbg !2660
  %230 = getelementptr inbounds nuw i8, ptr %0, i64 332, !dbg !2661
  %231 = load float, ptr %230, align 4, !dbg !2661
  %232 = fmul float %30, %231, !dbg !2662
  %233 = fadd float %228, %232, !dbg !2663
  store float %233, ptr %229, align 8, !dbg !2664
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !2665
  %235 = getelementptr inbounds nuw float, ptr addrspace(271) %234, i32 %26, !dbg !2666
  %236 = load float, ptr addrspace(271) %235, align 4, !dbg !2666
  %237 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !2667
  %238 = getelementptr inbounds nuw i8, ptr %0, i64 340, !dbg !2668
  %239 = load float, ptr %238, align 4, !dbg !2668
  %240 = fmul float %30, %239, !dbg !2669
  %241 = fadd float %236, %240, !dbg !2670
  store float %241, ptr %237, align 8, !dbg !2671
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 324, !dbg !2672
  %243 = getelementptr inbounds nuw float, ptr addrspace(271) %242, i32 %26, !dbg !2673
  %244 = load float, ptr addrspace(271) %243, align 4, !dbg !2673
  %245 = getelementptr inbounds nuw i8, ptr %0, i64 344, !dbg !2674
  %246 = getelementptr inbounds nuw i8, ptr %0, i64 348, !dbg !2675
  %247 = load float, ptr %246, align 4, !dbg !2675
  %248 = fmul float %30, %247, !dbg !2676
  %249 = fadd float %244, %248, !dbg !2677
  store float %249, ptr %245, align 8, !dbg !2678
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 336, !dbg !2679
  %251 = getelementptr inbounds nuw float, ptr addrspace(271) %250, i32 %26, !dbg !2680
  %252 = load float, ptr addrspace(271) %251, align 4, !dbg !2680
  %253 = getelementptr inbounds nuw i8, ptr %0, i64 352, !dbg !2681
  %254 = getelementptr inbounds nuw i8, ptr %0, i64 356, !dbg !2682
  %255 = load float, ptr %254, align 4, !dbg !2682
  %256 = fmul float %30, %255, !dbg !2683
  %257 = fadd float %252, %256, !dbg !2684
  store float %257, ptr %253, align 8, !dbg !2685
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 348, !dbg !2686
  %259 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %258, i32 %26, !dbg !2687
  %260 = load float, ptr addrspace(271) %259, align 4, !dbg !2687
  %261 = getelementptr inbounds nuw i8, ptr %0, i64 368, !dbg !2688
  %262 = load float, ptr %261, align 8, !dbg !2689
  %263 = fmul float %30, %262, !dbg !2690
  %264 = fadd float %260, %263, !dbg !2691
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 360, !dbg !2692
  store float %264, ptr %265, align 8, !dbg !2693
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 4, !dbg !2694
  %267 = load float, ptr addrspace(271) %266, align 4, !dbg !2694
  %268 = getelementptr inbounds nuw i8, ptr %0, i64 372, !dbg !2695
  %269 = load float, ptr %268, align 4, !dbg !2695
  %270 = fmul float %30, %269, !dbg !2696
  %271 = fadd float %267, %270, !dbg !2697
  %272 = getelementptr inbounds nuw i8, ptr %0, i64 364, !dbg !2698
  store float %271, ptr %272, align 4, !dbg !2699
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 372, !dbg !2700
  %274 = getelementptr inbounds nuw float, ptr addrspace(271) %273, i32 %26, !dbg !2701
  %275 = load float, ptr addrspace(271) %274, align 4, !dbg !2701
  %276 = getelementptr inbounds nuw i8, ptr %0, i64 376, !dbg !2702
  %277 = getelementptr inbounds nuw i8, ptr %0, i64 380, !dbg !2703
  %278 = load float, ptr %277, align 4, !dbg !2703
  %279 = fmul float %30, %278, !dbg !2704
  %280 = fadd float %275, %279, !dbg !2705
  store float %280, ptr %276, align 8, !dbg !2706
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192, !dbg !2707
  %282 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %281, i32 %26, !dbg !2708
  %283 = load float, ptr addrspace(271) %282, align 4, !dbg !2708
  %284 = getelementptr inbounds nuw i8, ptr %0, i64 536, !dbg !2709
  %285 = load float, ptr %284, align 8, !dbg !2710
  %286 = fmul float %30, %285, !dbg !2711
  %287 = fadd float %283, %286, !dbg !2712
  %288 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !2713
  store float %287, ptr %288, align 8, !dbg !2714
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 4, !dbg !2715
  %290 = load float, ptr addrspace(271) %289, align 4, !dbg !2715
  %291 = getelementptr inbounds nuw i8, ptr %0, i64 540, !dbg !2716
  %292 = load float, ptr %291, align 4, !dbg !2716
  %293 = fmul float %30, %292, !dbg !2717
  %294 = fadd float %290, %293, !dbg !2718
  %295 = getelementptr inbounds nuw i8, ptr %0, i64 532, !dbg !2719
  store float %294, ptr %295, align 4, !dbg !2720
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 216, !dbg !2721
  %297 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %296, i32 %26, !dbg !2722
  %298 = load float, ptr addrspace(271) %297, align 4, !dbg !2722
  %299 = getelementptr inbounds nuw i8, ptr %0, i64 552, !dbg !2723
  %300 = load float, ptr %299, align 8, !dbg !2724
  %301 = fmul float %30, %300, !dbg !2725
  %302 = fadd float %298, %301, !dbg !2726
  %303 = getelementptr inbounds nuw i8, ptr %0, i64 544, !dbg !2727
  store float %302, ptr %303, align 8, !dbg !2728
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 4, !dbg !2729
  %305 = load float, ptr addrspace(271) %304, align 4, !dbg !2729
  %306 = getelementptr inbounds nuw i8, ptr %0, i64 556, !dbg !2730
  %307 = load float, ptr %306, align 4, !dbg !2730
  %308 = fmul float %30, %307, !dbg !2731
  %309 = fadd float %305, %308, !dbg !2732
  %310 = getelementptr inbounds nuw i8, ptr %0, i64 548, !dbg !2733
  store float %309, ptr %310, align 4, !dbg !2734
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 240, !dbg !2735
  %312 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %311, i32 %26, !dbg !2736
  %313 = load float, ptr addrspace(271) %312, align 4, !dbg !2736
  %314 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !2737
  %315 = load float, ptr %314, align 8, !dbg !2738
  %316 = fmul float %30, %315, !dbg !2739
  %317 = fadd float %313, %316, !dbg !2740
  %318 = getelementptr inbounds nuw i8, ptr %0, i64 560, !dbg !2741
  store float %317, ptr %318, align 8, !dbg !2742
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %312, i32 4, !dbg !2743
  %320 = load float, ptr addrspace(271) %319, align 4, !dbg !2743
  %321 = getelementptr inbounds nuw i8, ptr %0, i64 572, !dbg !2744
  %322 = load float, ptr %321, align 4, !dbg !2744
  %323 = fmul float %30, %322, !dbg !2745
  %324 = fadd float %320, %323, !dbg !2746
  %325 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !2747
  store float %324, ptr %325, align 4, !dbg !2748
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 264, !dbg !2749
  %327 = getelementptr inbounds nuw float, ptr addrspace(271) %326, i32 %26, !dbg !2750
  %328 = load float, ptr addrspace(271) %327, align 4, !dbg !2750
  %329 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !2751
  %330 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !2752
  %331 = load float, ptr %330, align 4, !dbg !2752
  %332 = fmul float %30, %331, !dbg !2753
  %333 = fadd float %328, %332, !dbg !2754
  store float %333, ptr %329, align 8, !dbg !2755
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 276, !dbg !2756
  %335 = getelementptr inbounds nuw float, ptr addrspace(271) %334, i32 %26, !dbg !2757
  %336 = load float, ptr addrspace(271) %335, align 4, !dbg !2757
  %337 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !2758
  %338 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !2759
  %339 = load float, ptr %338, align 4, !dbg !2759
  %340 = fmul float %30, %339, !dbg !2760
  %341 = fadd float %336, %340, !dbg !2761
  store float %341, ptr %337, align 8, !dbg !2762
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 288, !dbg !2763
  %343 = getelementptr inbounds nuw float, ptr addrspace(271) %342, i32 %26, !dbg !2764
  %344 = load float, ptr addrspace(271) %343, align 4, !dbg !2764
  %345 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !2765
  %346 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !2766
  %347 = load float, ptr %346, align 4, !dbg !2766
  %348 = fmul float %30, %347, !dbg !2767
  %349 = fadd float %344, %348, !dbg !2768
  store float %349, ptr %345, align 8, !dbg !2769
  %350 = getelementptr inbounds nuw i8, ptr %0, i64 416, !dbg !2770
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef nonnull %350, float noundef %30) #10, !dbg !2771
  %351 = getelementptr inbounds nuw i8, ptr %0, i64 400, !dbg !2772
  %352 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %6, i32 %26, !dbg !2773
  %353 = addrspacecast ptr addrspace(271) %352 to ptr, !dbg !2774
  call void @Vec4_Add(ptr noundef nonnull %351, ptr noundef %353, ptr noundef nonnull %2) #10, !dbg !2775
  %354 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !2776
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef nonnull %354, float noundef %30) #10, !dbg !2777
  %355 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !2778
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !2779
  %357 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %356, i32 %26, !dbg !2780
  %358 = addrspacecast ptr addrspace(271) %357 to ptr, !dbg !2781
  call void @Vec4_Add(ptr noundef nonnull %355, ptr noundef %358, ptr noundef nonnull %2) #10, !dbg !2782
  %359 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !2783
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef nonnull %359, float noundef %30) #10, !dbg !2784
  %360 = getelementptr inbounds nuw i8, ptr %0, i64 432, !dbg !2785
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !2786
  %362 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %361, i32 %26, !dbg !2787
  %363 = addrspacecast ptr addrspace(271) %362 to ptr, !dbg !2788
  call void @Vec4_Add(ptr noundef nonnull %360, ptr noundef %363, ptr noundef nonnull %2) #10, !dbg !2789
  %364 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !2790
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef nonnull %364, float noundef %30) #10, !dbg !2791
  %365 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !2792
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !2793
  %367 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %366, i32 %26, !dbg !2794
  %368 = addrspacecast ptr addrspace(271) %367 to ptr, !dbg !2795
  call void @Vec4_Add(ptr noundef nonnull %365, ptr noundef %368, ptr noundef nonnull %2) #10, !dbg !2796
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2797
  ret void, !dbg !2798
}

; Function Attrs: noimplicitfloat
declare !dbg !2799 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2803 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2806 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_SetKey(ptr noundef initializes((128, 140), (152, 164), (176, 180), (184, 188), (192, 196), (200, 204), (208, 212), (216, 220), (224, 228), (232, 236), (240, 244), (248, 252), (256, 260), (264, 268), (272, 276), (280, 284), (288, 292), (296, 300), (304, 308), (312, 316), (320, 324), (328, 332), (336, 340), (344, 348), (352, 356), (360, 368), (376, 380), (528, 536), (544, 552), (560, 568), (576, 580), (584, 588), (592, 596)) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !2807 {
    #dbg_value(ptr %0, !2811, !DIExpression(), !2815)
    #dbg_value(i32 %1, !2812, !DIExpression(), !2815)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2816
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !2817
    #dbg_value(ptr addrspace(271) %4, !2813, !DIExpression(), !2815)
  %5 = getelementptr inbounds [3 x float], ptr addrspace(271) %4, i32 %1, !dbg !2818
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !2819
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !2820
  store float %6, ptr %7, align 8, !dbg !2821
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2822
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !2823
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !2824
  store float %9, ptr %10, align 4, !dbg !2825
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2826
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !2827
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !2828
  store float %12, ptr %13, align 8, !dbg !2829
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !2830
  %15 = getelementptr inbounds [3 x float], ptr addrspace(271) %14, i32 %1, !dbg !2831
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !2832
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !2833
  store float %16, ptr %17, align 8, !dbg !2834
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !2835
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !2836
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !2837
  store float %19, ptr %20, align 4, !dbg !2838
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !2839
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !2840
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2841
  store float %22, ptr %23, align 8, !dbg !2842
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2843
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !2844
    #dbg_value(ptr addrspace(271) %25, !2814, !DIExpression(), !2815)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !2845
  %27 = getelementptr inbounds float, ptr addrspace(271) %26, i32 %1, !dbg !2846
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !2847
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !2848
  store float %28, ptr %29, align 8, !dbg !2849
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !2850
  %31 = getelementptr inbounds float, ptr addrspace(271) %30, i32 %1, !dbg !2851
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !2852
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !2853
  store float %32, ptr %33, align 8, !dbg !2854
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !2855
  %35 = getelementptr inbounds float, ptr addrspace(271) %34, i32 %1, !dbg !2856
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !2857
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !2858
  store float %36, ptr %37, align 8, !dbg !2859
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !2860
  %39 = getelementptr inbounds float, ptr addrspace(271) %38, i32 %1, !dbg !2861
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !2862
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !2863
  store float %40, ptr %41, align 8, !dbg !2864
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !2865
  %43 = getelementptr inbounds float, ptr addrspace(271) %42, i32 %1, !dbg !2866
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !2867
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !2868
  store float %44, ptr %45, align 8, !dbg !2869
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !2870
  %47 = getelementptr inbounds float, ptr addrspace(271) %46, i32 %1, !dbg !2871
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !2872
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !2873
  store float %48, ptr %49, align 8, !dbg !2874
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !2875
  %51 = getelementptr inbounds float, ptr addrspace(271) %50, i32 %1, !dbg !2876
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !2877
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !2878
  store float %52, ptr %53, align 8, !dbg !2879
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 156, !dbg !2880
  %55 = getelementptr inbounds float, ptr addrspace(271) %54, i32 %1, !dbg !2881
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !2882
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !2883
  store float %56, ptr %57, align 8, !dbg !2884
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168, !dbg !2885
  %59 = getelementptr inbounds float, ptr addrspace(271) %58, i32 %1, !dbg !2886
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !2887
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !2888
  store float %60, ptr %61, align 8, !dbg !2889
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !2890
  %63 = getelementptr inbounds float, ptr addrspace(271) %62, i32 %1, !dbg !2891
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !2892
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !2893
  store float %64, ptr %65, align 8, !dbg !2894
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !2895
  %67 = getelementptr inbounds float, ptr addrspace(271) %66, i32 %1, !dbg !2896
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !2897
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !2898
  store float %68, ptr %69, align 8, !dbg !2899
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !2900
  %71 = getelementptr inbounds float, ptr addrspace(271) %70, i32 %1, !dbg !2901
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !2902
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !2903
  store float %72, ptr %73, align 8, !dbg !2904
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !2905
  %75 = getelementptr inbounds float, ptr addrspace(271) %74, i32 %1, !dbg !2906
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !2907
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !2908
  store float %76, ptr %77, align 8, !dbg !2909
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !2910
  %79 = getelementptr inbounds float, ptr addrspace(271) %78, i32 %1, !dbg !2911
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !2912
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !2913
  store float %80, ptr %81, align 8, !dbg !2914
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !2915
  %83 = getelementptr inbounds float, ptr addrspace(271) %82, i32 %1, !dbg !2916
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !2917
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !2918
  store float %84, ptr %85, align 8, !dbg !2919
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 252, !dbg !2920
  %87 = getelementptr inbounds float, ptr addrspace(271) %86, i32 %1, !dbg !2921
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !2922
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !2923
  store float %88, ptr %89, align 8, !dbg !2924
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !2925
  %91 = getelementptr inbounds float, ptr addrspace(271) %90, i32 %1, !dbg !2926
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !2927
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !2928
  store float %92, ptr %93, align 8, !dbg !2929
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !2930
  %95 = getelementptr inbounds float, ptr addrspace(271) %94, i32 %1, !dbg !2931
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !2932
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !2933
  store float %96, ptr %97, align 8, !dbg !2934
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !2935
  %99 = getelementptr inbounds float, ptr addrspace(271) %98, i32 %1, !dbg !2936
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !2937
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !2938
  store float %100, ptr %101, align 8, !dbg !2939
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 300, !dbg !2940
  %103 = getelementptr inbounds float, ptr addrspace(271) %102, i32 %1, !dbg !2941
  %104 = load float, ptr addrspace(271) %103, align 4, !dbg !2942
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 328, !dbg !2943
  store float %104, ptr %105, align 8, !dbg !2944
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !2945
  %107 = getelementptr inbounds float, ptr addrspace(271) %106, i32 %1, !dbg !2946
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !2947
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !2948
  store float %108, ptr %109, align 8, !dbg !2949
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 324, !dbg !2950
  %111 = getelementptr inbounds float, ptr addrspace(271) %110, i32 %1, !dbg !2951
  %112 = load float, ptr addrspace(271) %111, align 4, !dbg !2952
  %113 = getelementptr inbounds nuw i8, ptr %0, i64 344, !dbg !2953
  store float %112, ptr %113, align 8, !dbg !2954
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 336, !dbg !2955
  %115 = getelementptr inbounds float, ptr addrspace(271) %114, i32 %1, !dbg !2956
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !2957
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 352, !dbg !2958
  store float %116, ptr %117, align 8, !dbg !2959
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 348, !dbg !2960
  %119 = getelementptr inbounds [2 x float], ptr addrspace(271) %118, i32 %1, !dbg !2961
  %120 = load float, ptr addrspace(271) %119, align 4, !dbg !2962
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 360, !dbg !2963
  store float %120, ptr %121, align 8, !dbg !2964
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 4, !dbg !2965
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !2966
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 364, !dbg !2967
  store float %123, ptr %124, align 4, !dbg !2968
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 372, !dbg !2969
  %126 = getelementptr inbounds float, ptr addrspace(271) %125, i32 %1, !dbg !2970
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !2971
  %128 = getelementptr inbounds nuw i8, ptr %0, i64 376, !dbg !2972
  store float %127, ptr %128, align 8, !dbg !2973
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 192, !dbg !2974
  %130 = getelementptr inbounds [2 x float], ptr addrspace(271) %129, i32 %1, !dbg !2975
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !2976
  %132 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !2977
  store float %131, ptr %132, align 8, !dbg !2978
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 4, !dbg !2979
  %134 = load float, ptr addrspace(271) %133, align 4, !dbg !2980
  %135 = getelementptr inbounds nuw i8, ptr %0, i64 532, !dbg !2981
  store float %134, ptr %135, align 4, !dbg !2982
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 216, !dbg !2983
  %137 = getelementptr inbounds [2 x float], ptr addrspace(271) %136, i32 %1, !dbg !2984
  %138 = load float, ptr addrspace(271) %137, align 4, !dbg !2985
  %139 = getelementptr inbounds nuw i8, ptr %0, i64 544, !dbg !2986
  store float %138, ptr %139, align 8, !dbg !2987
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 4, !dbg !2988
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !2989
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 548, !dbg !2990
  store float %141, ptr %142, align 4, !dbg !2991
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 240, !dbg !2992
  %144 = getelementptr inbounds [2 x float], ptr addrspace(271) %143, i32 %1, !dbg !2993
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !2994
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 560, !dbg !2995
  store float %145, ptr %146, align 8, !dbg !2996
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 4, !dbg !2997
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !2998
  %149 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !2999
  store float %148, ptr %149, align 4, !dbg !3000
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 264, !dbg !3001
  %151 = getelementptr inbounds float, ptr addrspace(271) %150, i32 %1, !dbg !3002
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !3003
  %153 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !3004
  store float %152, ptr %153, align 8, !dbg !3005
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 276, !dbg !3006
  %155 = getelementptr inbounds float, ptr addrspace(271) %154, i32 %1, !dbg !3007
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !3008
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !3009
  store float %156, ptr %157, align 8, !dbg !3010
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 288, !dbg !3011
  %159 = getelementptr inbounds float, ptr addrspace(271) %158, i32 %1, !dbg !3012
  %160 = load float, ptr addrspace(271) %159, align 4, !dbg !3013
  %161 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !3014
  store float %160, ptr %161, align 8, !dbg !3015
  %162 = getelementptr inbounds nuw i8, ptr %0, i64 400, !dbg !3016
  %163 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %25, i32 %1, !dbg !3017
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !3018
  tail call void @Vec4_Copy(ptr noundef nonnull %162, ptr noundef %164) #10, !dbg !3019
  %165 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !3020
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 96, !dbg !3021
  %167 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %166, i32 %1, !dbg !3022
  %168 = addrspacecast ptr addrspace(271) %167 to ptr, !dbg !3023
  tail call void @Vec4_Copy(ptr noundef nonnull %165, ptr noundef %168) #10, !dbg !3024
  %169 = getelementptr inbounds nuw i8, ptr %0, i64 432, !dbg !3025
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 48, !dbg !3026
  %171 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %170, i32 %1, !dbg !3027
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !3028
  tail call void @Vec4_Copy(ptr noundef nonnull %169, ptr noundef %172) #10, !dbg !3029
  %173 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !3030
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 144, !dbg !3031
  %175 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %174, i32 %1, !dbg !3032
  %176 = addrspacecast ptr addrspace(271) %175 to ptr, !dbg !3033
  tail call void @Vec4_Copy(ptr noundef nonnull %173, ptr noundef %176) #10, !dbg !3034
  ret void, !dbg !3035
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftPart10_SelectTex(ptr noundef writeonly captures(none) initializes((8, 40), (956, 957)) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #5 !dbg !3036 {
    #dbg_value(ptr %0, !3040, !DIExpression(), !3044)
    #dbg_value(ptr %1, !3041, !DIExpression(), !3044)
    #dbg_value(i32 %2, !3042, !DIExpression(), !3044)
    #dbg_value(i32 %3, !3043, !DIExpression(), !3044)
  %5 = icmp eq i32 %2, %3, !dbg !3045
  %6 = select i1 %5, i32 0, i32 %3, !dbg !3047
  %7 = add nsw i32 %2, %6, !dbg !3047
  %8 = trunc i32 %7 to i8, !dbg !3048
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 956, !dbg !3048
  store i8 %8, ptr %9, align 4, !dbg !3048
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3049
  %11 = sext i32 %2 to i64, !dbg !3050
  %12 = getelementptr inbounds %struct.EftXTexEntry, ptr %1, i64 %11, !dbg !3050
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, ptr noundef nonnull align 8 dereferenceable(16) %12, i64 16, i1 false), !dbg !3051
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3052
  %14 = sext i32 %3 to i64, !dbg !3053
  %15 = getelementptr inbounds %struct.EftXTexEntry, ptr %1, i64 %14, !dbg !3053
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %13, ptr noundef nonnull align 8 dereferenceable(16) %15, i64 16, i1 false), !dbg !3054
  ret void, !dbg !3055
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_BuildTex(ptr noundef %0, ptr noundef captures(address_is_null) %1) local_unnamed_addr #2 !dbg !3056 {
    #dbg_value(ptr %0, !3061, !DIExpression(), !3068)
    #dbg_value(ptr %1, !3062, !DIExpression(), !3068)
  %3 = icmp eq ptr %1, null, !dbg !3069
  br i1 %3, label %28, label %4, !dbg !3070

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 260, !dbg !3071
  %6 = load i32, ptr %5, align 4, !dbg !3071
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 956, !dbg !3072
  %8 = load i8, ptr %7, align 4, !dbg !3072
  %9 = zext nneg i8 %8 to i32, !dbg !3073
  %10 = shl nuw i32 1, %9, !dbg !3074
  %11 = and i32 %10, %6, !dbg !3075
  %12 = icmp eq i32 %11, 0, !dbg !3076
  br i1 %12, label %13, label %28, !dbg !3077

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3078
  %15 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %14, i32 noundef 1, i32 noundef 0) #10, !dbg !3079
    #dbg_value(i64 %15, !3063, !DIExpression(), !3080)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3081
  %17 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %16) #10, !dbg !3082
  %18 = shl i64 %17, 37, !dbg !3083
  %19 = or i64 %18, %15, !dbg !3084
    #dbg_value(i64 %19, !3063, !DIExpression(), !3080)
  %20 = load i8, ptr %7, align 4, !dbg !3085
  %21 = zext i8 %20 to i64, !dbg !3086
  %22 = getelementptr inbounds nuw %struct.EftXTexEntry, ptr %1, i64 %21, !dbg !3086
  store i64 %19, ptr %22, align 8, !dbg !3087
  %23 = load i8, ptr %7, align 4, !dbg !3088
  %24 = zext nneg i8 %23 to i32, !dbg !3089
  %25 = shl nuw i32 1, %24, !dbg !3090
  %26 = load i32, ptr %5, align 4, !dbg !3091
  %27 = or i32 %25, %26, !dbg !3092
  store i32 %27, ptr %5, align 4, !dbg !3093
  br label %28, !dbg !3094

28:                                               ; preds = %4, %13, %2
  ret void, !dbg !3095
}

; Function Attrs: noimplicitfloat
declare !dbg !3096 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3099 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftPart10_Create(ptr noundef %0) local_unnamed_addr #2 !dbg !3102 {
    #dbg_value(ptr %0, !3139, !DIExpression(), !3140)
  %2 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3141
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3143
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3144
  br i1 %5, label %10, label %6, !dbg !3144

6:                                                ; preds = %1
  %7 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !3145
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3146
  %9 = tail call ptr @BtlTaskList_AddTail(ptr noundef %8, ptr noundef nonnull @gEftPart10Class, ptr noundef nonnull %0) #10, !dbg !3147
  br label %10, !dbg !3148

10:                                               ; preds = %1, %6
  %11 = phi ptr [ %9, %6 ], [ null, %1 ], !dbg !3140
  ret ptr %11, !dbg !3149
}

; Function Attrs: noimplicitfloat
declare !dbg !3150 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !3153 {
    #dbg_value(ptr %0, !3157, !DIExpression(), !3161)
    #dbg_value(i32 1, !3160, !DIExpression(), !3161)
  %2 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3162
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3164
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3165
  br i1 %5, label %41, label %6, !dbg !3165

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3166
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3166
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3168
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3169
  br i1 %10, label %11, label %41, !dbg !3170

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3171
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !3172
    #dbg_value(ptr addrspace(271) %13, !3158, !DIExpression(), !3161)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !3173
  br i1 %14, label %41, label %15, !dbg !3175

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 960, !dbg !3176
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !3176
  %18 = and i32 %17, 524289, !dbg !3178
  %19 = icmp eq i32 %18, 1, !dbg !3178
  br i1 %19, label %20, label %41, !dbg !3178

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 936, !dbg !3179
  %22 = load float, ptr addrspace(271) %21, align 8, !dbg !3179
  %23 = fcmp ogt float %22, 0.000000e+00, !dbg !3181
  br i1 %23, label %24, label %29, !dbg !3182

24:                                               ; preds = %20
  %25 = or i32 %17, 8, !dbg !3183
    #dbg_value(i32 poison, !3160, !DIExpression(), !3161)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 944, !dbg !3185
  %27 = load float, ptr addrspace(271) %26, align 8, !dbg !3185
  %28 = fcmp ogt float %27, 0.000000e+00, !dbg !3187
  br i1 %28, label %33, label %38, !dbg !3188

29:                                               ; preds = %20
    #dbg_value(i32 poison, !3160, !DIExpression(), !3161)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 944, !dbg !3185
  %31 = load float, ptr addrspace(271) %30, align 8, !dbg !3185
  %32 = fcmp ogt float %31, 0.000000e+00, !dbg !3189
  br i1 %32, label %33, label %36, !dbg !3190

33:                                               ; preds = %29, %24
  %34 = phi i32 [ %17, %29 ], [ %25, %24 ]
  %35 = or i32 %34, 16, !dbg !3191
    #dbg_value(i32 0, !3160, !DIExpression(), !3161)
  br label %38, !dbg !3193

36:                                               ; preds = %29
  %37 = or i32 %17, 4, !dbg !3195
  br label %38, !dbg !3197

38:                                               ; preds = %24, %33, %36
  %39 = phi i32 [ %35, %33 ], [ %37, %36 ], [ %25, %24 ], !dbg !3198
  %40 = or i32 %39, 524288, !dbg !3199
  store i32 %40, ptr addrspace(271) %16, align 8, !dbg !3200
  br label %41, !dbg !3201

41:                                               ; preds = %15, %11, %6, %1, %38
  ret void, !dbg !3202
}

; Function Attrs: noimplicitfloat
declare dso_local void @EftPart10_Update(ptr noundef) #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_SetFade(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3203 {
    #dbg_value(ptr %0, !3207, !DIExpression(), !3210)
    #dbg_value(i32 %1, !3208, !DIExpression(), !3210)
  %3 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3211
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3213
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3214
  br i1 %6, label %25, label %7, !dbg !3214

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3215
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3215
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3217
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3218
  br i1 %11, label %12, label %25, !dbg !3219

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3220
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3221
    #dbg_value(ptr addrspace(271) %14, !3209, !DIExpression(), !3210)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3222
  br i1 %15, label %25, label %16, !dbg !3224

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 960, !dbg !3225
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3225
  %19 = and i32 %18, 524289, !dbg !3227
  %20 = icmp eq i32 %19, 1, !dbg !3227
  br i1 %20, label %21, label %25, !dbg !3227

21:                                               ; preds = %16
  %22 = sitofp i32 %1 to float, !dbg !3228
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 944, !dbg !3231
  store float %22, ptr addrspace(271) %23, align 8, !dbg !3232
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 940, !dbg !3233
  store float %22, ptr addrspace(271) %24, align 4, !dbg !3234
  br label %25, !dbg !3235

25:                                               ; preds = %21, %16, %12, %7, %2
  ret void, !dbg !3236
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !3237 {
    #dbg_value(ptr %0, !3239, !DIExpression(), !3241)
  %2 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3242
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3244
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3245
  br i1 %5, label %22, label %6, !dbg !3245

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3246
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3246
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3248
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3249
  br i1 %10, label %11, label %22, !dbg !3250

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3251
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !3252
    #dbg_value(ptr addrspace(271) %13, !3240, !DIExpression(), !3241)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !3253
  br i1 %14, label %22, label %15, !dbg !3255

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 960, !dbg !3256
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !3256
  %18 = and i32 %17, 1, !dbg !3258
  %19 = icmp eq i32 %18, 0, !dbg !3259
  br i1 %19, label %22, label %20, !dbg !3260

20:                                               ; preds = %15
  %21 = or i32 %17, 32, !dbg !3261
  store i32 %21, ptr addrspace(271) %16, align 8, !dbg !3263
  br label %22, !dbg !3264

22:                                               ; preds = %15, %20, %11, %6, %1
  ret void, !dbg !3265
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #2 !dbg !3266 {
    #dbg_value(ptr %0, !3270, !DIExpression(), !3273)
    #dbg_value(ptr %1, !3271, !DIExpression(DW_OP_deref), !3273)
  %3 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3274
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3276
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3277
  br i1 %6, label %24, label %7, !dbg !3277

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3278
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3278
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3280
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3281
  br i1 %11, label %12, label %24, !dbg !3282

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3283
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3284
    #dbg_value(ptr addrspace(271) %14, !3272, !DIExpression(), !3273)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3285
  br i1 %15, label %24, label %16, !dbg !3287

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 960, !dbg !3288
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3288
  %19 = and i32 %18, 1, !dbg !3290
  %20 = icmp eq i32 %19, 0, !dbg !3291
  br i1 %20, label %24, label %21, !dbg !3292

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !3293
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !3295
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef %1) #10, !dbg !3296
  br label %24, !dbg !3297

24:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !3298
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_Warp(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #2 !dbg !3299 {
    #dbg_value(ptr %0, !3301, !DIExpression(), !3306)
    #dbg_value(ptr %1, !3302, !DIExpression(DW_OP_deref), !3306)
  %3 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3307
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3309
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3310
  br i1 %6, label %50, label %7, !dbg !3310

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3311
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3311
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3313
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3314
  br i1 %11, label %12, label %50, !dbg !3315

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3316
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3317
    #dbg_value(ptr addrspace(271) %14, !3303, !DIExpression(), !3306)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3318
  br i1 %15, label %50, label %16, !dbg !3320

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 960, !dbg !3321
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3321
  %19 = and i32 %18, 1, !dbg !3323
  %20 = icmp eq i32 %19, 0, !dbg !3324
  br i1 %20, label %50, label %21, !dbg !3325

21:                                               ; preds = %16
  tail call void @Vu0Cur_Push() #10, !dbg !3326
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !3327
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !3328
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef %1) #10, !dbg !3329
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 964, !dbg !3330
    #dbg_value(ptr addrspace(271) poison, !3304, !DIExpression(), !3306)
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !3331
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !3332
  br i1 %26, label %49, label %27, !dbg !3334

27:                                               ; preds = %21, %45
  %28 = phi ptr addrspace(271) [ %47, %45 ], [ %25, %21 ]
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !3335
    #dbg_value(ptr addrspace(271) poison, !3305, !DIExpression(), !3306)
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !3337
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !3338
  br i1 %31, label %45, label %32, !dbg !3340

32:                                               ; preds = %27, %32
  %33 = phi ptr addrspace(271) [ %43, %32 ], [ %30, %27 ]
  tail call void @Vu0Cur_LoadIdentity() #10, !dbg !3341
  tail call void @Vu0Cur_Translate(ptr noundef %1) #10, !dbg !3343
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 96, !dbg !3344
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !3345
  tail call void @Vu0Cur_MulVec4(ptr noundef %35, ptr noundef %35) #10, !dbg !3346
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 112, !dbg !3347
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3348
  tail call void @Vu0Cur_MulVec4(ptr noundef %37, ptr noundef %37) #10, !dbg !3349
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 128, !dbg !3350
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !3351
  tail call void @Vu0Cur_MulVec4(ptr noundef %39, ptr noundef %39) #10, !dbg !3352
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 144, !dbg !3353
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !3354
  tail call void @Vu0Cur_MulVec4(ptr noundef %41, ptr noundef %41) #10, !dbg !3355
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 324, !dbg !3356
    #dbg_value(ptr addrspace(271) poison, !3305, !DIExpression(), !3306)
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !3357
    #dbg_value(ptr addrspace(271) %43, !3305, !DIExpression(), !3306)
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !3358
  br i1 %44, label %45, label %32, !dbg !3359, !llvm.loop !3360

45:                                               ; preds = %32, %27
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 12, !dbg !3363
    #dbg_value(ptr addrspace(271) poison, !3304, !DIExpression(), !3306)
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !3364
    #dbg_value(ptr addrspace(271) %47, !3304, !DIExpression(), !3306)
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !3365
  br i1 %48, label %49, label %27, !dbg !3366, !llvm.loop !3367

49:                                               ; preds = %45, %21
  tail call void @Vu0Cur_Pop() #10, !dbg !3370
  br label %50, !dbg !3371

50:                                               ; preds = %16, %12, %7, %2, %49
  ret void, !dbg !3372
}

; Function Attrs: noimplicitfloat
declare !dbg !3373 dso_local void @Vu0Cur_Push() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3376 dso_local void @Vu0Cur_LoadIdentity() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3377 dso_local void @Vu0Cur_Pop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_SetDir(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #2 !dbg !3378 {
    #dbg_value(ptr %0, !3380, !DIExpression(), !3383)
    #dbg_value(ptr %1, !3381, !DIExpression(DW_OP_deref), !3383)
  %3 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3384
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3386
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3387
  br i1 %6, label %24, label %7, !dbg !3387

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3388
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3388
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3390
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3391
  br i1 %11, label %12, label %24, !dbg !3392

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3393
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3394
    #dbg_value(ptr addrspace(271) %14, !3382, !DIExpression(), !3383)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3395
  br i1 %15, label %24, label %16, !dbg !3397

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 960, !dbg !3398
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3398
  %19 = and i32 %18, 1, !dbg !3400
  %20 = icmp eq i32 %19, 0, !dbg !3401
  br i1 %20, label %24, label %21, !dbg !3402

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80, !dbg !3403
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !3405
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef %1) #10, !dbg !3406
  br label %24, !dbg !3407

24:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !3408
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !3409 {
    #dbg_value(ptr %0, !3413, !DIExpression(), !3416)
    #dbg_value(float %1, !3414, !DIExpression(), !3416)
  %3 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3417
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3419
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3420
  br i1 %6, label %23, label %7, !dbg !3420

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3421
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3421
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3423
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3424
  br i1 %11, label %12, label %23, !dbg !3425

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3426
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3427
    #dbg_value(ptr addrspace(271) %14, !3415, !DIExpression(), !3416)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3428
  br i1 %15, label %23, label %16, !dbg !3430

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 960, !dbg !3431
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3431
  %19 = and i32 %18, 1, !dbg !3433
  %20 = icmp eq i32 %19, 0, !dbg !3434
  br i1 %20, label %23, label %21, !dbg !3435

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !3436
  store float %1, ptr addrspace(271) %22, align 8, !dbg !3438
  br label %23, !dbg !3439

23:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !3440
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_SetRate(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !3441 {
    #dbg_value(ptr %0, !3443, !DIExpression(), !3446)
    #dbg_value(float %1, !3444, !DIExpression(), !3446)
  %3 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3447
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3449
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3450
  br i1 %6, label %23, label %7, !dbg !3450

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3451
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3451
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3453
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3454
  br i1 %11, label %12, label %23, !dbg !3455

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3456
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3457
    #dbg_value(ptr addrspace(271) %14, !3445, !DIExpression(), !3446)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3458
  br i1 %15, label %23, label %16, !dbg !3460

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 960, !dbg !3461
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3461
  %19 = and i32 %18, 1, !dbg !3463
  %20 = icmp eq i32 %19, 0, !dbg !3464
  br i1 %20, label %23, label %21, !dbg !3465

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 100, !dbg !3466
  store float %1, ptr addrspace(271) %22, align 4, !dbg !3468
  br label %23, !dbg !3469

23:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !3470
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_SetTex(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #7 !dbg !3471 {
    #dbg_value(ptr %0, !3475, !DIExpression(), !3480)
    #dbg_value(ptr %1, !3476, !DIExpression(), !3480)
    #dbg_value(i32 %2, !3477, !DIExpression(), !3480)
    #dbg_value(i32 %3, !3478, !DIExpression(), !3480)
  %5 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3481
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3483
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !3484
  br i1 %8, label %40, label %9, !dbg !3484

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3485
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3485
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !3487
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3488
  br i1 %13, label %14, label %40, !dbg !3489

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3490
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !3491
    #dbg_value(ptr addrspace(271) %16, !3479, !DIExpression(), !3480)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !3492
  br i1 %17, label %40, label %18, !dbg !3494

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 960, !dbg !3495
  %20 = load i32, ptr addrspace(271) %19, align 8, !dbg !3495
  %21 = and i32 %20, 1, !dbg !3497
  %22 = icmp eq i32 %21, 0, !dbg !3498
  br i1 %22, label %40, label %23, !dbg !3499

23:                                               ; preds = %18
  %24 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3500
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 56, !dbg !3502
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 8, !dbg !3503
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 104, !dbg !3504
  store i32 %2, ptr addrspace(271) %26, align 8, !dbg !3505
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 108, !dbg !3506
  store i32 %3, ptr addrspace(271) %27, align 4, !dbg !3507
  %28 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !3508
    #dbg_value(ptr %28, !3040, !DIExpression(), !3509)
    #dbg_value(ptr %1, !3041, !DIExpression(), !3509)
    #dbg_value(i32 %2, !3042, !DIExpression(), !3509)
    #dbg_value(i32 %3, !3043, !DIExpression(), !3509)
  %29 = icmp eq i32 %2, %3, !dbg !3511
  %30 = select i1 %29, i32 0, i32 %3, !dbg !3512
  %31 = add nsw i32 %30, %2, !dbg !3512
  %32 = trunc i32 %31 to i8, !dbg !3513
  %33 = getelementptr inbounds nuw i8, ptr %28, i64 956, !dbg !3513
  store i8 %32, ptr %33, align 4, !dbg !3513
  %34 = getelementptr inbounds nuw i8, ptr %28, i64 8, !dbg !3514
  %35 = sext i32 %2 to i64, !dbg !3515
  %36 = getelementptr inbounds %struct.EftXTexEntry, ptr %1, i64 %35, !dbg !3515
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %34, ptr noundef nonnull readonly align 8 dereferenceable(16) %36, i64 16, i1 false), !dbg !3516
  %37 = getelementptr inbounds nuw i8, ptr %28, i64 24, !dbg !3517
  %38 = sext i32 %3 to i64, !dbg !3518
  %39 = getelementptr inbounds %struct.EftXTexEntry, ptr %1, i64 %38, !dbg !3518
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %37, ptr noundef nonnull readonly align 8 dereferenceable(16) %39, i64 16, i1 false), !dbg !3519
  br label %40, !dbg !3520

40:                                               ; preds = %18, %23, %14, %9, %4
  ret void, !dbg !3521
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_SetDelay(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3522 {
    #dbg_value(ptr %0, !3524, !DIExpression(), !3527)
    #dbg_value(i32 %1, !3525, !DIExpression(), !3527)
  %3 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3528
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3530
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3531
  br i1 %6, label %24, label %7, !dbg !3531

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3532
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3532
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3534
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3535
  br i1 %11, label %12, label %24, !dbg !3536

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3537
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3538
    #dbg_value(ptr addrspace(271) %14, !3526, !DIExpression(), !3527)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3539
  br i1 %15, label %24, label %16, !dbg !3541

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 960, !dbg !3542
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3542
  %19 = and i32 %18, 1, !dbg !3544
  %20 = icmp eq i32 %19, 0, !dbg !3545
  br i1 %20, label %24, label %21, !dbg !3546

21:                                               ; preds = %16
  %22 = sitofp i32 %1 to float, !dbg !3547
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 932, !dbg !3549
  store float %22, ptr addrspace(271) %23, align 4, !dbg !3550
  br label %24, !dbg !3551

24:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !3552
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPart10_SetHold(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3553 {
    #dbg_value(ptr %0, !3555, !DIExpression(), !3558)
    #dbg_value(i32 %1, !3556, !DIExpression(), !3558)
  %3 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3559
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3561
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3562
  br i1 %6, label %24, label %7, !dbg !3562

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3563
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3563
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3565
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3566
  br i1 %11, label %12, label %24, !dbg !3567

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3568
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3569
    #dbg_value(ptr addrspace(271) %14, !3557, !DIExpression(), !3558)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3570
  br i1 %15, label %24, label %16, !dbg !3572

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 960, !dbg !3573
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3573
  %19 = and i32 %18, 1, !dbg !3575
  %20 = icmp eq i32 %19, 0, !dbg !3576
  br i1 %20, label %24, label %21, !dbg !3577

21:                                               ; preds = %16
  %22 = sitofp i32 %1 to float, !dbg !3578
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 936, !dbg !3580
  store float %22, ptr addrspace(271) %23, align 8, !dbg !3581
  br label %24, !dbg !3582

24:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !3583
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPart10_SetNoDepth(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !3584 {
    #dbg_value(ptr %0, !3588, !DIExpression(), !3590)
  %2 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3591
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3593
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3594
  br i1 %5, label %22, label %6, !dbg !3594

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3595
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3595
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3597
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3598
  br i1 %10, label %11, label %22, !dbg !3599

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3600
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !3601
    #dbg_value(ptr addrspace(271) %13, !3589, !DIExpression(), !3590)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !3602
  br i1 %14, label %22, label %15, !dbg !3604

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 960, !dbg !3605
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !3605
  %18 = and i32 %17, 1, !dbg !3607
  %19 = icmp eq i32 %18, 0, !dbg !3608
  br i1 %19, label %22, label %20, !dbg !3609

20:                                               ; preds = %15
  %21 = or i32 %17, 1024, !dbg !3610
  store i32 %21, ptr addrspace(271) %16, align 8, !dbg !3612
  br label %22, !dbg !3613

22:                                               ; preds = %15, %20, %11, %6, %1
  %23 = phi i32 [ 0, %11 ], [ 0, %1 ], [ 1, %15 ], [ 0, %6 ], [ 1, %20 ], !dbg !3590
  ret i32 %23, !dbg !3614
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPart10_SetKind(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3615 {
    #dbg_value(ptr %0, !3619, !DIExpression(), !3622)
    #dbg_value(i32 %1, !3620, !DIExpression(), !3622)
  %3 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3623
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3625
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3626
  br i1 %6, label %24, label %7, !dbg !3626

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3627
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3627
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3629
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3630
  br i1 %11, label %12, label %24, !dbg !3631

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3632
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3633
    #dbg_value(ptr addrspace(271) %14, !3621, !DIExpression(), !3622)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3634
  br i1 %15, label %24, label %16, !dbg !3636

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 960, !dbg !3637
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3637
  %19 = and i32 %18, 1, !dbg !3639
  %20 = icmp eq i32 %19, 0, !dbg !3640
  br i1 %20, label %24, label %21, !dbg !3641

21:                                               ; preds = %16
  %22 = trunc i32 %1 to i8, !dbg !3642
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 957, !dbg !3644
  store i8 %22, ptr addrspace(271) %23, align 1, !dbg !3645
  br label %24, !dbg !3646

24:                                               ; preds = %16, %21, %12, %7, %2
  %25 = phi i32 [ 0, %12 ], [ 0, %2 ], [ 1, %16 ], [ 0, %7 ], [ 1, %21 ], !dbg !3622
  ret i32 %25, !dbg !3647
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPart10_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !3648 {
    #dbg_value(ptr %0, !3650, !DIExpression(), !3652)
  %2 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3653
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3655
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3656
  br i1 %5, label %19, label %6, !dbg !3656

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3657
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3657
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3659
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftPart10_Update to ptr addrspace(271)), !dbg !3660
  br i1 %10, label %11, label %19, !dbg !3661

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3662
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !3663
    #dbg_value(ptr addrspace(271) %13, !3651, !DIExpression(), !3652)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !3664
  br i1 %14, label %19, label %15, !dbg !3666

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 960, !dbg !3667
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !3667
  %18 = and i32 %17, 1, !dbg !3669
  br label %19, !dbg !3652

19:                                               ; preds = %15, %11, %6, %1
  %20 = phi i32 [ 0, %11 ], [ 0, %1 ], [ %18, %15 ], [ 0, %6 ], !dbg !3652
  ret i32 %20, !dbg !3670
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!111, !112, !113, !114, !115, !116, !117}
!llvm.ident = !{!118}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_x.c", directory: "/src")
!2 = !{!3, !55, !17, !56, !65, !9, !66, !81, !104}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXStripPkt", file: !5, line: 74, baseType: !6)
!5 = !DIFile(filename: "src/battle/eft_x.c", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXStripPkt", file: !5, line: 60, size: 1152, elements: !7)
!7 = !{!8, !12, !14, !15, !16, !19, !20, !21, !22}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !6, file: !5, line: 61, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !6, file: !5, line: 62, baseType: !13, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !6, file: !5, line: 63, baseType: !9, size: 32, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !6, file: !5, line: 64, baseType: !9, size: 32, offset: 96)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !6, file: !5, line: 65, baseType: !17, size: 64, offset: 128)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !18)
!18 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !6, file: !5, line: 66, baseType: !17, size: 64, offset: 192)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !6, file: !5, line: 67, baseType: !17, size: 64, offset: 256)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !6, file: !5, line: 68, baseType: !17, size: 64, offset: 320)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !6, file: !5, line: 73, baseType: !23, size: 768, offset: 384)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 768, elements: !53)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !6, file: !5, line: 69, size: 192, elements: !25)
!25 = !{!26, !39, !45}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !24, file: !5, line: 70, baseType: !27, size: 64)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXRgbaq", file: !5, line: 53, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXRgbaq", file: !5, line: 50, size: 64, elements: !29)
!29 = !{!30, !33, !34, !35, !36}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !28, file: !5, line: 51, baseType: !31, size: 8)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !32)
!32 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !28, file: !5, line: 51, baseType: !31, size: 8, offset: 8)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !28, file: !5, line: 51, baseType: !31, size: 8, offset: 16)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !28, file: !5, line: 51, baseType: !31, size: 8, offset: 24)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !28, file: !5, line: 52, baseType: !37, size: 32, offset: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !38)
!38 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !24, file: !5, line: 71, baseType: !40, size: 64, offset: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXSt", file: !5, line: 57, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXSt", file: !5, line: 55, size: 64, elements: !42)
!42 = !{!43, !44}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !41, file: !5, line: 56, baseType: !37, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !41, file: !5, line: 56, baseType: !37, size: 32, offset: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !24, file: !5, line: 72, baseType: !46, size: 64, offset: 128)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXXyzf", file: !5, line: 48, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXXyzf", file: !5, line: 43, size: 64, elements: !48)
!48 = !{!49, !50, !51, !52}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !47, file: !5, line: 44, baseType: !17, size: 16, flags: DIFlagBitField, extraData: i64 0)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !47, file: !5, line: 45, baseType: !17, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !47, file: !5, line: 46, baseType: !17, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !47, file: !5, line: 47, baseType: !17, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!53 = !{!54}
!54 = !DISubrange(count: 4)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !58, line: 13, baseType: !59)
!58 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !58, line: 8, size: 128, elements: !60)
!60 = !{!61, !62, !63, !64}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !59, file: !58, line: 9, baseType: !38, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !59, file: !58, line: 10, baseType: !38, size: 32, offset: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !59, file: !58, line: 11, baseType: !38, size: 32, offset: 64)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !59, file: !58, line: 12, baseType: !38, size: 32, offset: 96)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !68, line: 24, baseType: !69)
!68 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !68, line: 19, size: 128, elements: !70)
!70 = !{!71, !74, !75, !77}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !69, file: !68, line: 20, baseType: !72, size: 16)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !73)
!73 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !69, file: !68, line: 21, baseType: !72, size: 16, offset: 16)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !69, file: !68, line: 22, baseType: !76, size: 32, offset: 32)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !69, file: !68, line: 23, baseType: !78, size: 64, offset: 64)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 2)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 32)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXQuadPkt", file: !5, line: 96, baseType: !83)
!83 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXQuadPkt", file: !5, line: 77, size: 1024, elements: !84)
!84 = !{!85, !86, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !83, file: !5, line: 78, baseType: !9, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !83, file: !5, line: 79, baseType: !87, size: 32, offset: 32)
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !83, file: !5, line: 80, baseType: !9, size: 32, offset: 64)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !83, file: !5, line: 81, baseType: !9, size: 32, offset: 96)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !83, file: !5, line: 82, baseType: !17, size: 64, offset: 128)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !83, file: !5, line: 83, baseType: !17, size: 64, offset: 192)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !83, file: !5, line: 84, baseType: !17, size: 64, offset: 256)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !83, file: !5, line: 85, baseType: !17, size: 64, offset: 320)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !83, file: !5, line: 86, baseType: !27, size: 64, offset: 384)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "st0", scope: !83, file: !5, line: 87, baseType: !40, size: 64, offset: 448)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !83, file: !5, line: 88, baseType: !46, size: 64, offset: 512)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "st1", scope: !83, file: !5, line: 89, baseType: !40, size: 64, offset: 576)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !83, file: !5, line: 90, baseType: !46, size: 64, offset: 640)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "st2", scope: !83, file: !5, line: 91, baseType: !40, size: 64, offset: 704)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2", scope: !83, file: !5, line: 92, baseType: !46, size: 64, offset: 768)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "st3", scope: !83, file: !5, line: 93, baseType: !40, size: 64, offset: 832)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "xyz3", scope: !83, file: !5, line: 94, baseType: !46, size: 64, offset: 896)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !83, file: !5, line: 95, baseType: !17, size: 64, offset: 960)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXTexEntry", file: !106, line: 48, baseType: !107)
!106 = !DIFile(filename: "include/battle/eft_x.h", directory: "/src")
!107 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXTexEntry", file: !106, line: 45, size: 128, elements: !108)
!108 = !{!109, !110}
!109 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !107, file: !106, line: 46, baseType: !17, size: 64)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !107, file: !106, line: 47, baseType: !17, size: 64, offset: 64)
!111 = !{i32 7, !"Dwarf Version", i32 4}
!112 = !{i32 2, !"Debug Info Version", i32 3}
!113 = !{i32 1, !"wchar_size", i32 2}
!114 = !{i32 8, !"PIC Level", i32 2}
!115 = !{i32 7, !"uwtable", i32 2}
!116 = !{i32 1, !"MaxTLSAlign", i32 65536}
!117 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!118 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!119 = distinct !DISubprogram(name: "EftPart10_LinkGroup", scope: !5, file: !5, line: 158, type: !120, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !184, keyInstructions: true)
!120 = !DISubroutineType(types: !121)
!121 = !{null, !122, !122, !183}
!122 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 64)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 32)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Group", file: !106, line: 183, baseType: !125)
!125 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Group", file: !106, line: 177, size: 160, elements: !126)
!126 = !{!127, !130, !179, !180, !182}
!127 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !125, file: !106, line: 178, baseType: !128, size: 32)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !129)
!129 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !125, file: !106, line: 179, baseType: !131, size: 32, offset: 32)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 32)
!132 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Ptcl", file: !106, line: 185, size: 2688, elements: !133)
!133 = !{!134, !135, !136, !137, !138, !139, !140, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178}
!134 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !132, file: !106, line: 186, baseType: !57, size: 128)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !132, file: !106, line: 187, baseType: !57, size: 128, offset: 128)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !132, file: !106, line: 188, baseType: !57, size: 128, offset: 256)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "color0", scope: !132, file: !106, line: 189, baseType: !57, size: 128, offset: 384)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "colorStep", scope: !132, file: !106, line: 190, baseType: !57, size: 128, offset: 512)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !132, file: !106, line: 191, baseType: !57, size: 128, offset: 640)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "corner", scope: !132, file: !106, line: 192, baseType: !141, size: 512, offset: 768)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 512, elements: !53)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "uv0", scope: !132, file: !106, line: 193, baseType: !57, size: 128, offset: 1280)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "uv1", scope: !132, file: !106, line: 194, baseType: !57, size: 128, offset: 1408)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !132, file: !106, line: 195, baseType: !37, size: 32, offset: 1536)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unkC4", scope: !132, file: !106, line: 196, baseType: !37, size: 32, offset: 1568)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unkC8", scope: !132, file: !106, line: 197, baseType: !37, size: 32, offset: 1600)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unkCC", scope: !132, file: !106, line: 198, baseType: !37, size: 32, offset: 1632)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !132, file: !106, line: 199, baseType: !37, size: 32, offset: 1664)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unkD4", scope: !132, file: !106, line: 200, baseType: !37, size: 32, offset: 1696)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !132, file: !106, line: 201, baseType: !37, size: 32, offset: 1728)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !132, file: !106, line: 202, baseType: !37, size: 32, offset: 1760)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !132, file: !106, line: 203, baseType: !37, size: 32, offset: 1792)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "sizeStep0", scope: !132, file: !106, line: 204, baseType: !37, size: 32, offset: 1824)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "sizeStep1", scope: !132, file: !106, line: 205, baseType: !37, size: 32, offset: 1856)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unkEC", scope: !132, file: !106, line: 206, baseType: !37, size: 32, offset: 1888)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unkF0", scope: !132, file: !106, line: 207, baseType: !37, size: 32, offset: 1920)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unkF4", scope: !132, file: !106, line: 208, baseType: !37, size: 32, offset: 1952)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unkF8", scope: !132, file: !106, line: 209, baseType: !37, size: 32, offset: 1984)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unkFC", scope: !132, file: !106, line: 210, baseType: !37, size: 32, offset: 2016)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !132, file: !106, line: 211, baseType: !37, size: 32, offset: 2048)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "stretchStep", scope: !132, file: !106, line: 212, baseType: !162, size: 96, offset: 2080)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 96, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 3)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "stretch", scope: !132, file: !106, line: 213, baseType: !162, size: 96, offset: 2176)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "stretchAge", scope: !132, file: !106, line: 214, baseType: !37, size: 32, offset: 2272)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "stretchTime", scope: !132, file: !106, line: 215, baseType: !37, size: 32, offset: 2304)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "unk124", scope: !132, file: !106, line: 216, baseType: !37, size: 32, offset: 2336)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unk128", scope: !132, file: !106, line: 217, baseType: !37, size: 32, offset: 2368)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unk12C", scope: !132, file: !106, line: 218, baseType: !37, size: 32, offset: 2400)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "texFrame", scope: !132, file: !106, line: 219, baseType: !37, size: 32, offset: 2432)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "unk134", scope: !132, file: !106, line: 220, baseType: !37, size: 32, offset: 2464)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !132, file: !106, line: 221, baseType: !37, size: 32, offset: 2496)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !132, file: !106, line: 222, baseType: !37, size: 32, offset: 2528)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !132, file: !106, line: 223, baseType: !128, size: 32, offset: 2560)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !132, file: !106, line: 224, baseType: !131, size: 32, offset: 2592)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !132, file: !106, line: 225, baseType: !131, size: 32, offset: 2624)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "pad14C", scope: !132, file: !106, line: 226, baseType: !128, size: 32, offset: 2656)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !125, file: !106, line: 180, baseType: !131, size: 32, offset: 64)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !125, file: !106, line: 181, baseType: !181, size: 32, offset: 96)
!181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !125, size: 32)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !125, file: !106, line: 182, baseType: !181, size: 32, offset: 128)
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 64)
!184 = !{!185, !186, !187}
!185 = !DILocalVariable(name: "head", arg: 1, scope: !119, file: !5, line: 158, type: !122)
!186 = !DILocalVariable(name: "tail", arg: 2, scope: !119, file: !5, line: 158, type: !122)
!187 = !DILocalVariable(name: "g", arg: 3, scope: !119, file: !5, line: 158, type: !183)
!188 = !DILocation(line: 0, scope: !119)
!189 = !DILocation(line: 159, column: 9, scope: !190)
!190 = distinct !DILexicalBlock(scope: !119, file: !5, line: 159, column: 9)
!191 = !DILocation(line: 159, column: 15, scope: !190, atomGroup: 1, atomRank: 2)
!192 = !DILocation(line: 159, column: 15, scope: !190, atomGroup: 1, atomRank: 1)
!193 = !DILocation(line: 160, column: 17, scope: !194, atomGroup: 2, atomRank: 2)
!194 = distinct !DILexicalBlock(scope: !190, file: !5, line: 159, column: 21)
!195 = !DILocation(line: 160, column: 15, scope: !194, atomGroup: 2, atomRank: 1)
!196 = !DILocation(line: 162, column: 5, scope: !194)
!197 = !DILocation(line: 163, column: 19, scope: !198, atomGroup: 4, atomRank: 2)
!198 = distinct !DILexicalBlock(scope: !190, file: !5, line: 162, column: 12)
!199 = !DILocation(line: 163, column: 12, scope: !198)
!200 = !DILocation(line: 163, column: 17, scope: !198, atomGroup: 4, atomRank: 1)
!201 = !DILocation(line: 164, column: 25, scope: !198, atomGroup: 5, atomRank: 2)
!202 = !DILocation(line: 164, column: 18, scope: !198)
!203 = !DILocation(line: 164, column: 23, scope: !198, atomGroup: 5, atomRank: 1)
!204 = !DILocation(line: 0, scope: !190)
!205 = !DILocation(line: 167, column: 1, scope: !119, atomGroup: 7, atomRank: 1)
!206 = distinct !DISubprogram(name: "EftPart10_UnlinkGroup", scope: !5, file: !5, line: 170, type: !120, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !207, keyInstructions: true)
!207 = !{!208, !209, !210, !211, !212, !213}
!208 = !DILocalVariable(name: "head", arg: 1, scope: !206, file: !5, line: 170, type: !122)
!209 = !DILocalVariable(name: "tail", arg: 2, scope: !206, file: !5, line: 170, type: !122)
!210 = !DILocalVariable(name: "p", arg: 3, scope: !206, file: !5, line: 170, type: !183)
!211 = !DILocalVariable(name: "prev", scope: !206, file: !5, line: 171, type: !123)
!212 = !DILocalVariable(name: "a", scope: !206, file: !5, line: 172, type: !123)
!213 = !DILocalVariable(name: "b", scope: !206, file: !5, line: 173, type: !123)
!214 = !DILocation(line: 0, scope: !206)
!215 = !DILocation(line: 175, column: 9, scope: !206, atomGroup: 1, atomRank: 2)
!216 = !DILocation(line: 176, column: 11, scope: !217, atomGroup: 2, atomRank: 2)
!217 = distinct !DILexicalBlock(scope: !206, file: !5, line: 176, column: 9)
!218 = !DILocation(line: 176, column: 11, scope: !217, atomGroup: 2, atomRank: 1)
!219 = !DILocation(line: 179, column: 15, scope: !206)
!220 = !DILocation(line: 179, column: 15, scope: !206, atomGroup: 4, atomRank: 2)
!221 = !DILocation(line: 180, column: 14, scope: !222, atomGroup: 5, atomRank: 2)
!222 = distinct !DILexicalBlock(scope: !206, file: !5, line: 180, column: 9)
!223 = !DILocation(line: 0, scope: !222)
!224 = !DILocation(line: 180, column: 14, scope: !222, atomGroup: 5, atomRank: 1)
!225 = !DILocation(line: 181, column: 13, scope: !226, atomGroup: 6, atomRank: 2)
!226 = distinct !DILexicalBlock(scope: !222, file: !5, line: 180, column: 20)
!227 = !DILocation(line: 182, column: 15, scope: !228, atomGroup: 7, atomRank: 2)
!228 = distinct !DILexicalBlock(scope: !226, file: !5, line: 182, column: 13)
!229 = !DILocation(line: 182, column: 15, scope: !228, atomGroup: 7, atomRank: 1)
!230 = !DILocation(line: 183, column: 19, scope: !231, atomGroup: 8, atomRank: 1)
!231 = distinct !DILexicalBlock(scope: !228, file: !5, line: 182, column: 21)
!232 = !DILocation(line: 184, column: 19, scope: !231, atomGroup: 9, atomRank: 1)
!233 = !DILocation(line: 185, column: 9, scope: !231)
!234 = !DILocation(line: 186, column: 19, scope: !235, atomGroup: 10, atomRank: 1)
!235 = distinct !DILexicalBlock(scope: !228, file: !5, line: 185, column: 16)
!236 = !DILocation(line: 187, column: 16, scope: !235)
!237 = !DILocation(line: 187, column: 21, scope: !235, atomGroup: 11, atomRank: 1)
!238 = !DILocation(line: 191, column: 15, scope: !239, atomGroup: 13, atomRank: 2)
!239 = distinct !DILexicalBlock(scope: !240, file: !5, line: 191, column: 13)
!240 = distinct !DILexicalBlock(scope: !222, file: !5, line: 189, column: 12)
!241 = !DILocation(line: 191, column: 15, scope: !239, atomGroup: 13, atomRank: 1)
!242 = !DILocation(line: 192, column: 19, scope: !243, atomGroup: 14, atomRank: 1)
!243 = distinct !DILexicalBlock(scope: !239, file: !5, line: 191, column: 21)
!244 = !DILocation(line: 193, column: 19, scope: !243)
!245 = !DILocation(line: 193, column: 24, scope: !243, atomGroup: 15, atomRank: 1)
!246 = !DILocation(line: 194, column: 9, scope: !243)
!247 = !DILocation(line: 197, column: 16, scope: !248)
!248 = distinct !DILexicalBlock(scope: !239, file: !5, line: 194, column: 16)
!249 = !DILocation(line: 197, column: 21, scope: !248, atomGroup: 18, atomRank: 1)
!250 = !DILocation(line: 198, column: 16, scope: !248)
!251 = !DILocation(line: 198, column: 21, scope: !248, atomGroup: 19, atomRank: 1)
!252 = !DILocation(line: 201, column: 1, scope: !206, atomGroup: 20, atomRank: 1)
!253 = distinct !DISubprogram(name: "EftPart10_Emit", scope: !5, file: !5, line: 206, type: !254, scopeLine: 206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !460, keyInstructions: true)
!254 = !DISubroutineType(types: !255)
!255 = !{null, !256, !183, !37, !37}
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 64)
!257 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10", file: !106, line: 326, baseType: !258)
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10", file: !106, line: 230, size: 7808, elements: !259)
!259 = !{!260, !264, !265, !266, !267, !329, !345, !356, !357, !358, !359, !360, !361, !362, !363, !364, !366, !367, !368, !369, !370, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397, !398, !404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415, !416, !417, !418, !419, !420, !421, !422, !423, !424, !425, !426, !427, !428, !429, !430, !431, !432, !434, !435, !436, !437, !438, !439, !440, !444, !445, !446, !447, !448, !449, !450, !451, !452, !453, !454, !456, !457, !458, !459}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !258, file: !106, line: 231, baseType: !261, size: 64)
!261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 64, elements: !262)
!262 = !{!263}
!263 = !DISubrange(count: 8)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !258, file: !106, line: 232, baseType: !105, size: 128, offset: 64)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !258, file: !106, line: 233, baseType: !105, size: 128, offset: 192)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !258, file: !106, line: 234, baseType: !261, size: 64, offset: 320)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !258, file: !106, line: 235, baseType: !268, size: 32, offset: 384)
!268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !269, size: 32)
!269 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Def", file: !106, line: 158, baseType: !270)
!270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Def", file: !106, line: 104, size: 4224, elements: !271)
!271 = !{!272, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328}
!272 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !270, file: !106, line: 105, baseType: !273, size: 288)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 288, elements: !274)
!274 = !{!164, !164}
!275 = !DIDerivedType(tag: DW_TAG_member, name: "sizeRange", scope: !270, file: !106, line: 106, baseType: !273, size: 288, offset: 288)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !270, file: !106, line: 107, baseType: !162, size: 96, offset: 576)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "angleRange", scope: !270, file: !106, line: 108, baseType: !162, size: 96, offset: 672)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "unkC0", scope: !270, file: !106, line: 109, baseType: !162, size: 96, offset: 768)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "unkC8", scope: !270, file: !106, line: 110, baseType: !162, size: 96, offset: 864)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !270, file: !106, line: 111, baseType: !162, size: 96, offset: 960)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !270, file: !106, line: 112, baseType: !162, size: 96, offset: 1056)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !270, file: !106, line: 113, baseType: !162, size: 96, offset: 1152)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "spinRange", scope: !270, file: !106, line: 114, baseType: !162, size: 96, offset: 1248)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "unkF0", scope: !270, file: !106, line: 115, baseType: !162, size: 96, offset: 1344)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "unkF8", scope: !270, file: !106, line: 116, baseType: !162, size: 96, offset: 1440)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !270, file: !106, line: 117, baseType: !162, size: 96, offset: 1536)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "unk108", scope: !270, file: !106, line: 118, baseType: !162, size: 96, offset: 1632)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !270, file: !106, line: 119, baseType: !162, size: 96, offset: 1728)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "speedRange", scope: !270, file: !106, line: 120, baseType: !162, size: 96, offset: 1824)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "speedBase", scope: !270, file: !106, line: 121, baseType: !162, size: 96, offset: 1920)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "unk128", scope: !270, file: !106, line: 122, baseType: !162, size: 96, offset: 2016)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "unk130", scope: !270, file: !106, line: 123, baseType: !162, size: 96, offset: 2112)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "scaleX", scope: !270, file: !106, line: 124, baseType: !162, size: 96, offset: 2208)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "scaleY", scope: !270, file: !106, line: 125, baseType: !162, size: 96, offset: 2304)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !270, file: !106, line: 126, baseType: !162, size: 96, offset: 2400)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !270, file: !106, line: 127, baseType: !162, size: 96, offset: 2496)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "unk158", scope: !270, file: !106, line: 128, baseType: !162, size: 96, offset: 2592)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "unk160", scope: !270, file: !106, line: 129, baseType: !162, size: 96, offset: 2688)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !270, file: !106, line: 130, baseType: !300, size: 192, offset: 2784)
!300 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 192, elements: !301)
!301 = !{!164, !80}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "unk178", scope: !270, file: !106, line: 131, baseType: !162, size: 96, offset: 2976)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "unk180", scope: !270, file: !106, line: 132, baseType: !37, size: 32, offset: 3072)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "spinA", scope: !270, file: !106, line: 133, baseType: !162, size: 96, offset: 3104)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "spinARange", scope: !270, file: !106, line: 134, baseType: !162, size: 96, offset: 3200)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "spinB", scope: !270, file: !106, line: 135, baseType: !162, size: 96, offset: 3296)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "spinBRange", scope: !270, file: !106, line: 136, baseType: !162, size: 96, offset: 3392)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !270, file: !106, line: 137, baseType: !162, size: 96, offset: 3488)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "scaleRange", scope: !270, file: !106, line: 138, baseType: !162, size: 96, offset: 3584)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !270, file: !106, line: 139, baseType: !162, size: 96, offset: 3680)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "spinTime", scope: !270, file: !106, line: 140, baseType: !37, size: 32, offset: 3776)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "spinMid", scope: !270, file: !106, line: 141, baseType: !37, size: 32, offset: 3808)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !270, file: !106, line: 142, baseType: !37, size: 32, offset: 3840)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "keyMid", scope: !270, file: !106, line: 143, baseType: !37, size: 32, offset: 3872)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unk1E8", scope: !270, file: !106, line: 144, baseType: !37, size: 32, offset: 3904)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "unk1EC", scope: !270, file: !106, line: 145, baseType: !37, size: 32, offset: 3936)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "sizeMid", scope: !270, file: !106, line: 146, baseType: !37, size: 32, offset: 3968)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !270, file: !106, line: 147, baseType: !128, size: 32, offset: 4000)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "texCols", scope: !270, file: !106, line: 148, baseType: !31, size: 8, offset: 4032)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "texRows", scope: !270, file: !106, line: 149, baseType: !31, size: 8, offset: 4040)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FA", scope: !270, file: !106, line: 150, baseType: !31, size: 8, offset: 4048)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !270, file: !106, line: 151, baseType: !31, size: 8, offset: 4056)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !270, file: !106, line: 152, baseType: !37, size: 32, offset: 4064)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !270, file: !106, line: 153, baseType: !37, size: 32, offset: 4096)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !270, file: !106, line: 154, baseType: !37, size: 32, offset: 4128)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "unk208", scope: !270, file: !106, line: 155, baseType: !37, size: 32, offset: 4160)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "drawMode", scope: !270, file: !106, line: 156, baseType: !31, size: 8, offset: 4192)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "unk20D", scope: !270, file: !106, line: 157, baseType: !31, size: 8, offset: 4200)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !258, file: !106, line: 236, baseType: !330, size: 32, offset: 416)
!330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !331, size: 32)
!331 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Def2", file: !106, line: 172, baseType: !332)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Def2", file: !106, line: 161, size: 2400, elements: !333)
!333 = !{!334, !336, !337, !338, !339, !340, !341, !342, !343, !344}
!334 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !332, file: !106, line: 162, baseType: !335, size: 384)
!335 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 384, elements: !163)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "colorRange", scope: !332, file: !106, line: 163, baseType: !335, size: 384, offset: 384)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "endColor", scope: !332, file: !106, line: 164, baseType: !335, size: 384, offset: 768)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "endColorRange", scope: !332, file: !106, line: 165, baseType: !335, size: 384, offset: 1152)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "stretchX", scope: !332, file: !106, line: 166, baseType: !300, size: 192, offset: 1536)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "stretchY", scope: !332, file: !106, line: 167, baseType: !300, size: 192, offset: 1728)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "stretchZ", scope: !332, file: !106, line: 168, baseType: !300, size: 192, offset: 1920)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "stretchTime", scope: !332, file: !106, line: 169, baseType: !162, size: 96, offset: 2112)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "unk248", scope: !332, file: !106, line: 170, baseType: !162, size: 96, offset: 2208)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "unk250", scope: !332, file: !106, line: 171, baseType: !162, size: 96, offset: 2304)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !258, file: !106, line: 237, baseType: !346, size: 32, offset: 448)
!346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 32)
!347 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXTexSet", file: !106, line: 55, baseType: !348)
!348 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXTexSet", file: !106, line: 51, size: 2112, elements: !349)
!349 = !{!350, !354, !355}
!350 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !348, file: !106, line: 52, baseType: !351, size: 2048)
!351 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 2048, elements: !352)
!352 = !{!353}
!353 = !DISubrange(count: 16)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !348, file: !106, line: 53, baseType: !128, size: 32, offset: 2048)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "ready", scope: !348, file: !106, line: 54, baseType: !9, size: 32, offset: 2080)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "pad3C", scope: !258, file: !106, line: 238, baseType: !128, size: 32, offset: 480)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !258, file: !106, line: 239, baseType: !57, size: 128, offset: 512)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !258, file: !106, line: 240, baseType: !57, size: 128, offset: 640)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !258, file: !106, line: 241, baseType: !37, size: 32, offset: 768)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !258, file: !106, line: 242, baseType: !37, size: 32, offset: 800)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "texIdxA", scope: !258, file: !106, line: 243, baseType: !128, size: 32, offset: 832)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "texIdxB", scope: !258, file: !106, line: 244, baseType: !128, size: 32, offset: 864)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !258, file: !106, line: 245, baseType: !128, size: 32, offset: 896)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "pad74", scope: !258, file: !106, line: 246, baseType: !365, size: 96, offset: 928)
!365 = !DICompositeType(tag: DW_TAG_array_type, baseType: !128, size: 96, elements: !163)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "kSize", scope: !258, file: !106, line: 247, baseType: !162, size: 96, offset: 1024)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "dSize", scope: !258, file: !106, line: 248, baseType: !162, size: 96, offset: 1120)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "kSizeRange", scope: !258, file: !106, line: 249, baseType: !162, size: 96, offset: 1216)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "dSizeRange", scope: !258, file: !106, line: 250, baseType: !162, size: 96, offset: 1312)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !258, file: !106, line: 251, baseType: !371, size: 64, offset: 1408)
!371 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Key", file: !106, line: 96, baseType: !372)
!372 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Key", file: !106, line: 93, size: 64, elements: !373)
!373 = !{!374, !375}
!374 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !372, file: !106, line: 94, baseType: !37, size: 32)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !372, file: !106, line: 95, baseType: !37, size: 32, offset: 32)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "angleRange", scope: !258, file: !106, line: 252, baseType: !371, size: 64, offset: 1472)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "unkC0", scope: !258, file: !106, line: 253, baseType: !371, size: 64, offset: 1536)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "unkC8", scope: !258, file: !106, line: 254, baseType: !371, size: 64, offset: 1600)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !258, file: !106, line: 255, baseType: !371, size: 64, offset: 1664)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !258, file: !106, line: 256, baseType: !371, size: 64, offset: 1728)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !258, file: !106, line: 257, baseType: !371, size: 64, offset: 1792)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "spinRange", scope: !258, file: !106, line: 258, baseType: !371, size: 64, offset: 1856)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "unkF0", scope: !258, file: !106, line: 259, baseType: !371, size: 64, offset: 1920)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "unkF8", scope: !258, file: !106, line: 260, baseType: !371, size: 64, offset: 1984)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !258, file: !106, line: 261, baseType: !371, size: 64, offset: 2048)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "unk108", scope: !258, file: !106, line: 262, baseType: !371, size: 64, offset: 2112)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !258, file: !106, line: 263, baseType: !371, size: 64, offset: 2176)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "speedRange", scope: !258, file: !106, line: 264, baseType: !371, size: 64, offset: 2240)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "speedBase", scope: !258, file: !106, line: 265, baseType: !371, size: 64, offset: 2304)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "unk128", scope: !258, file: !106, line: 266, baseType: !371, size: 64, offset: 2368)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "unk130", scope: !258, file: !106, line: 267, baseType: !371, size: 64, offset: 2432)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "scaleX", scope: !258, file: !106, line: 268, baseType: !371, size: 64, offset: 2496)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "scaleY", scope: !258, file: !106, line: 269, baseType: !371, size: 64, offset: 2560)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !258, file: !106, line: 270, baseType: !371, size: 64, offset: 2624)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !258, file: !106, line: 271, baseType: !371, size: 64, offset: 2688)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "unk158", scope: !258, file: !106, line: 272, baseType: !371, size: 64, offset: 2752)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "unk160", scope: !258, file: !106, line: 273, baseType: !371, size: 64, offset: 2816)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !258, file: !106, line: 274, baseType: !399, size: 64, offset: 2880)
!399 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Key2", file: !106, line: 101, baseType: !400)
!400 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Key2", file: !106, line: 98, size: 64, elements: !401)
!401 = !{!402, !403}
!402 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !400, file: !106, line: 99, baseType: !37, size: 32)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !400, file: !106, line: 100, baseType: !37, size: 32, offset: 32)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "dUnk168", scope: !258, file: !106, line: 275, baseType: !399, size: 64, offset: 2944)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "unk178", scope: !258, file: !106, line: 276, baseType: !371, size: 64, offset: 3008)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !258, file: !106, line: 277, baseType: !37, size: 32, offset: 3072)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "keyMid", scope: !258, file: !106, line: 278, baseType: !37, size: 32, offset: 3104)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "unk188", scope: !258, file: !106, line: 279, baseType: !261, size: 64, offset: 3136)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !258, file: !106, line: 280, baseType: !57, size: 128, offset: 3200)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "dColor", scope: !258, file: !106, line: 281, baseType: !57, size: 128, offset: 3328)
!411 = !DIDerivedType(tag: DW_TAG_member, name: "colorRange", scope: !258, file: !106, line: 282, baseType: !57, size: 128, offset: 3456)
!412 = !DIDerivedType(tag: DW_TAG_member, name: "dColorRange", scope: !258, file: !106, line: 283, baseType: !57, size: 128, offset: 3584)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "endColor", scope: !258, file: !106, line: 284, baseType: !57, size: 128, offset: 3712)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "dEndColor", scope: !258, file: !106, line: 285, baseType: !57, size: 128, offset: 3840)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "endColorRange", scope: !258, file: !106, line: 286, baseType: !57, size: 128, offset: 3968)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "dEndColorRange", scope: !258, file: !106, line: 287, baseType: !57, size: 128, offset: 4096)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "stretchX", scope: !258, file: !106, line: 288, baseType: !399, size: 64, offset: 4224)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "dStretchX", scope: !258, file: !106, line: 289, baseType: !399, size: 64, offset: 4288)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "stretchY", scope: !258, file: !106, line: 290, baseType: !399, size: 64, offset: 4352)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "dStretchY", scope: !258, file: !106, line: 291, baseType: !399, size: 64, offset: 4416)
!421 = !DIDerivedType(tag: DW_TAG_member, name: "stretchZ", scope: !258, file: !106, line: 292, baseType: !399, size: 64, offset: 4480)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "dStretchZ", scope: !258, file: !106, line: 293, baseType: !399, size: 64, offset: 4544)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "stretchTime", scope: !258, file: !106, line: 294, baseType: !371, size: 64, offset: 4608)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "unk248", scope: !258, file: !106, line: 295, baseType: !371, size: 64, offset: 4672)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "unk250", scope: !258, file: !106, line: 296, baseType: !371, size: 64, offset: 4736)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "spinA", scope: !258, file: !106, line: 297, baseType: !37, size: 32, offset: 4800)
!427 = !DIDerivedType(tag: DW_TAG_member, name: "spinB", scope: !258, file: !106, line: 298, baseType: !37, size: 32, offset: 4832)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "rotA", scope: !258, file: !106, line: 299, baseType: !37, size: 32, offset: 4864)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "rotB", scope: !258, file: !106, line: 300, baseType: !37, size: 32, offset: 4896)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !258, file: !106, line: 301, baseType: !37, size: 32, offset: 4928)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !258, file: !106, line: 302, baseType: !37, size: 32, offset: 4960)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "dSpinA", scope: !258, file: !106, line: 303, baseType: !433, size: 64, offset: 4992)
!433 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 64, elements: !79)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "dSpinB", scope: !258, file: !106, line: 304, baseType: !433, size: 64, offset: 5056)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "dScale", scope: !258, file: !106, line: 305, baseType: !433, size: 64, offset: 5120)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "dCount", scope: !258, file: !106, line: 306, baseType: !433, size: 64, offset: 5184)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "unk290", scope: !258, file: !106, line: 307, baseType: !37, size: 32, offset: 5248)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "unk294", scope: !258, file: !106, line: 308, baseType: !37, size: 32, offset: 5280)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "unk298", scope: !258, file: !106, line: 309, baseType: !37, size: 32, offset: 5312)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "unk29C", scope: !258, file: !106, line: 310, baseType: !441, size: 2048, offset: 5344)
!441 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 2048, elements: !442)
!442 = !{!443}
!443 = !DISubrange(count: 256)
!444 = !DIDerivedType(tag: DW_TAG_member, name: "texFrames", scope: !258, file: !106, line: 311, baseType: !37, size: 32, offset: 7392)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !258, file: !106, line: 312, baseType: !37, size: 32, offset: 7424)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !258, file: !106, line: 313, baseType: !37, size: 32, offset: 7456)
!447 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !258, file: !106, line: 314, baseType: !37, size: 32, offset: 7488)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !258, file: !106, line: 315, baseType: !37, size: 32, offset: 7520)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !258, file: !106, line: 316, baseType: !37, size: 32, offset: 7552)
!450 = !DIDerivedType(tag: DW_TAG_member, name: "spinTime", scope: !258, file: !106, line: 317, baseType: !37, size: 32, offset: 7584)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "spinMid", scope: !258, file: !106, line: 318, baseType: !37, size: 32, offset: 7616)
!452 = !DIDerivedType(tag: DW_TAG_member, name: "texSlot", scope: !258, file: !106, line: 319, baseType: !31, size: 8, offset: 7648)
!453 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !258, file: !106, line: 320, baseType: !31, size: 8, offset: 7656)
!454 = !DIDerivedType(tag: DW_TAG_member, name: "unk3BE", scope: !258, file: !106, line: 321, baseType: !455, size: 16, offset: 7664)
!455 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 16, elements: !79)
!456 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !258, file: !106, line: 322, baseType: !128, size: 32, offset: 7680)
!457 = !DIDerivedType(tag: DW_TAG_member, name: "groupHead", scope: !258, file: !106, line: 323, baseType: !123, size: 32, offset: 7712)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "groupTail", scope: !258, file: !106, line: 324, baseType: !123, size: 32, offset: 7744)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "pad3CC", scope: !258, file: !106, line: 325, baseType: !128, size: 32, offset: 7776)
!460 = !{!461, !462, !463, !464, !465, !468, !469}
!461 = !DILocalVariable(name: "em", arg: 1, scope: !253, file: !5, line: 206, type: !256)
!462 = !DILocalVariable(name: "g", arg: 2, scope: !253, file: !5, line: 206, type: !183)
!463 = !DILocalVariable(name: "yaw", arg: 3, scope: !253, file: !5, line: 206, type: !37)
!464 = !DILocalVariable(name: "pitch", arg: 4, scope: !253, file: !5, line: 206, type: !37)
!465 = !DILocalVariable(name: "p", scope: !253, file: !5, line: 207, type: !466)
!466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !467, size: 32)
!467 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Ptcl", file: !106, line: 227, baseType: !132)
!468 = !DILocalVariable(name: "i", scope: !253, file: !5, line: 208, type: !31)
!469 = !DILocalVariable(name: "c", scope: !470, file: !5, line: 221, type: !37)
!470 = distinct !DILexicalBlock(scope: !471, file: !5, line: 220, column: 57)
!471 = distinct !DILexicalBlock(scope: !472, file: !5, line: 220, column: 13)
!472 = distinct !DILexicalBlock(scope: !253, file: !5, line: 214, column: 8)
!473 = !DILocation(line: 0, scope: !253)
!474 = !DILocation(line: 210, column: 9, scope: !475)
!475 = distinct !DILexicalBlock(scope: !253, file: !5, line: 210, column: 9)
!476 = !DILocation(line: 210, column: 24, scope: !475)
!477 = !DILocation(line: 210, column: 33, scope: !475, atomGroup: 1, atomRank: 2)
!478 = !DILocation(line: 210, column: 33, scope: !475, atomGroup: 1, atomRank: 1)
!479 = !DILocation(line: 211, column: 33, scope: !480, atomGroup: 2, atomRank: 1)
!480 = distinct !DILexicalBlock(scope: !475, file: !5, line: 210, column: 41)
!481 = !DILocation(line: 213, column: 9, scope: !253)
!482 = !DILocation(line: 213, column: 24, scope: !253, atomGroup: 3, atomRank: 3)
!483 = !DILocation(line: 212, column: 5, scope: !480)
!484 = !DILocation(line: 213, column: 9, scope: !253, atomGroup: 3, atomRank: 2)
!485 = !DILocation(line: 214, column: 5, scope: !253)
!486 = !DILocation(line: 215, column: 29, scope: !472)
!487 = !DILocation(line: 215, column: 14, scope: !472, atomGroup: 4, atomRank: 2)
!488 = !DILocation(line: 216, column: 10, scope: !472, atomGroup: 5, atomRank: 2)
!489 = !DILocation(line: 217, column: 15, scope: !490, atomGroup: 6, atomRank: 2)
!490 = distinct !DILexicalBlock(scope: !472, file: !5, line: 217, column: 13)
!491 = !DILocation(line: 217, column: 15, scope: !490, atomGroup: 6, atomRank: 1)
!492 = !DILocation(line: 220, column: 16, scope: !471)
!493 = !DILocation(line: 220, column: 22, scope: !471, atomGroup: 8, atomRank: 2)
!494 = !DILocation(line: 220, column: 27, scope: !471, atomGroup: 8, atomRank: 1)
!495 = !DILocation(line: 220, column: 49, scope: !471)
!496 = !DILocation(line: 220, column: 30, scope: !471)
!497 = !DILocation(line: 220, column: 30, scope: !471, atomGroup: 9, atomRank: 2)
!498 = !DILocation(line: 220, column: 27, scope: !471, atomGroup: 9, atomRank: 1)
!499 = !DILocation(line: 233, column: 19, scope: !253)
!500 = !DILocation(line: 221, column: 21, scope: !470, atomGroup: 10, atomRank: 2)
!501 = !DILocation(line: 0, scope: !470)
!502 = !DILocation(line: 223, column: 24, scope: !470)
!503 = !DILocation(line: 223, column: 41, scope: !470, atomGroup: 11, atomRank: 2)
!504 = !DILocation(line: 223, column: 16, scope: !470)
!505 = !DILocation(line: 223, column: 22, scope: !470, atomGroup: 11, atomRank: 1)
!506 = !DILocation(line: 224, column: 24, scope: !470)
!507 = !DILocation(line: 224, column: 41, scope: !470, atomGroup: 12, atomRank: 2)
!508 = !DILocation(line: 224, column: 20, scope: !470)
!509 = !DILocation(line: 224, column: 22, scope: !470, atomGroup: 12, atomRank: 1)
!510 = !DILocation(line: 225, column: 24, scope: !470, atomGroup: 13, atomRank: 2)
!511 = !DILocation(line: 225, column: 20, scope: !470)
!512 = !DILocation(line: 225, column: 22, scope: !470, atomGroup: 13, atomRank: 1)
!513 = !DILocation(line: 226, column: 20, scope: !470)
!514 = !DILocation(line: 226, column: 22, scope: !470, atomGroup: 14, atomRank: 1)
!515 = !DILocation(line: 227, column: 32, scope: !470)
!516 = !DILocation(line: 227, column: 13, scope: !470)
!517 = !DILocation(line: 228, column: 22, scope: !470)
!518 = !DILocation(line: 228, column: 22, scope: !470, atomGroup: 15, atomRank: 2)
!519 = !DILocation(line: 228, column: 22, scope: !470, atomGroup: 15, atomRank: 1)
!520 = !DILocation(line: 229, column: 36, scope: !470)
!521 = !DILocation(line: 229, column: 46, scope: !470)
!522 = !DILocalVariable(name: "head", arg: 1, scope: !523, file: !5, line: 377, type: !526)
!523 = distinct !DISubprogram(name: "EftPart10_LinkPtcl", scope: !5, file: !5, line: 377, type: !524, scopeLine: 377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !528, keyInstructions: true)
!524 = !DISubroutineType(types: !525)
!525 = !{null, !526, !526, !527}
!526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !466, size: 64)
!527 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !467, size: 64)
!528 = !{!522, !529, !530}
!529 = !DILocalVariable(name: "tail", arg: 2, scope: !523, file: !5, line: 377, type: !526)
!530 = !DILocalVariable(name: "p", arg: 3, scope: !523, file: !5, line: 377, type: !527)
!531 = !DILocation(line: 0, scope: !523, inlinedAt: !532)
!532 = distinct !DILocation(line: 229, column: 13, scope: !470)
!533 = !DILocation(line: 378, column: 9, scope: !534, inlinedAt: !532)
!534 = distinct !DILexicalBlock(scope: !523, file: !5, line: 378, column: 9)
!535 = !DILocation(line: 378, column: 15, scope: !534, inlinedAt: !532, atomGroup: 1, atomRank: 2)
!536 = !DILocation(line: 378, column: 15, scope: !534, inlinedAt: !532, atomGroup: 1, atomRank: 1)
!537 = !DILocation(line: 379, column: 15, scope: !538, inlinedAt: !532, atomGroup: 2, atomRank: 1)
!538 = distinct !DILexicalBlock(scope: !534, file: !5, line: 378, column: 21)
!539 = !DILocation(line: 381, column: 5, scope: !538, inlinedAt: !532)
!540 = !DILocation(line: 382, column: 19, scope: !541, inlinedAt: !532, atomGroup: 4, atomRank: 2)
!541 = distinct !DILexicalBlock(scope: !534, file: !5, line: 381, column: 12)
!542 = !DILocation(line: 382, column: 12, scope: !541, inlinedAt: !532)
!543 = !DILocation(line: 382, column: 17, scope: !541, inlinedAt: !532, atomGroup: 4, atomRank: 1)
!544 = !DILocation(line: 383, column: 18, scope: !541, inlinedAt: !532)
!545 = !DILocation(line: 383, column: 23, scope: !541, inlinedAt: !532, atomGroup: 5, atomRank: 1)
!546 = !DILocation(line: 0, scope: !534, inlinedAt: !532)
!547 = !DILocation(line: 230, column: 39, scope: !470, atomGroup: 16, atomRank: 2)
!548 = !DILocation(line: 230, column: 13, scope: !470)
!549 = !DILocation(line: 230, column: 28, scope: !470)
!550 = !DILocation(line: 230, column: 37, scope: !470, atomGroup: 16, atomRank: 1)
!551 = !DILocation(line: 233, column: 14, scope: !253)
!552 = !DILocation(line: 233, column: 34, scope: !253)
!553 = !DILocation(line: 233, column: 16, scope: !253, atomGroup: 18, atomRank: 1)
!554 = !DILocation(line: 233, column: 5, scope: !472, atomGroup: 19, atomRank: 1)
!555 = distinct !{!555, !485, !556}
!556 = !DILocation(line: 233, column: 42, scope: !253)
!557 = !DILocation(line: 234, column: 1, scope: !253, atomGroup: 20, atomRank: 1)
!558 = distinct !DISubprogram(name: "EftPart10_InitPtcl", scope: !5, file: !5, line: 238, type: !559, scopeLine: 238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !561, keyInstructions: true)
!559 = !DISubroutineType(types: !560)
!560 = !{!128, !527, !256}
!561 = !{!562, !563, !564, !565, !566, !567, !568}
!562 = !DILocalVariable(name: "p", arg: 1, scope: !558, file: !5, line: 238, type: !527)
!563 = !DILocalVariable(name: "em", arg: 2, scope: !558, file: !5, line: 238, type: !256)
!564 = !DILocalVariable(name: "def", scope: !558, file: !5, line: 239, type: !268)
!565 = !DILocalVariable(name: "size", scope: !558, file: !5, line: 240, type: !57)
!566 = !DILocalVariable(name: "end", scope: !558, file: !5, line: 241, type: !57)
!567 = !DILocalVariable(name: "life", scope: !558, file: !5, line: 242, type: !37)
!568 = !DILocalVariable(name: "t", scope: !558, file: !5, line: 243, type: !37)
!569 = distinct !DIAssignID()
!570 = !DILocation(line: 0, scope: !558)
!571 = !DILocation(line: 239, column: 45, scope: !558)
!572 = !DILocation(line: 239, column: 45, scope: !558, atomGroup: 1, atomRank: 2)
!573 = !DILocation(line: 241, column: 5, scope: !558)
!574 = !DILocation(line: 245, column: 5, scope: !558)
!575 = !DILocation(line: 246, column: 18, scope: !558)
!576 = !DILocation(line: 246, column: 29, scope: !558)
!577 = !DILocation(line: 246, column: 36, scope: !558)
!578 = !DILocation(line: 246, column: 43, scope: !558)
!579 = !DILocation(line: 246, column: 50, scope: !558)
!580 = !DILocation(line: 246, column: 5, scope: !558)
!581 = !DILocation(line: 247, column: 20, scope: !558)
!582 = !DILocation(line: 247, column: 30, scope: !558)
!583 = !DILocation(line: 247, column: 54, scope: !558)
!584 = !DILocation(line: 247, column: 60, scope: !558)
!585 = !DILocation(line: 247, column: 81, scope: !558)
!586 = !DILocation(line: 247, column: 92, scope: !558)
!587 = !DILocation(line: 247, column: 75, scope: !558)
!588 = !DILocation(line: 247, column: 34, scope: !558)
!589 = !DILocation(line: 247, column: 32, scope: !558, atomGroup: 2, atomRank: 2)
!590 = !DILocation(line: 247, column: 8, scope: !558)
!591 = !DILocation(line: 247, column: 14, scope: !558, atomGroup: 2, atomRank: 1)
!592 = !DILocation(line: 248, column: 36, scope: !558)
!593 = !DILocation(line: 248, column: 43, scope: !558)
!594 = !DILocation(line: 248, column: 65, scope: !558)
!595 = !DILocation(line: 248, column: 72, scope: !558)
!596 = !DILocation(line: 248, column: 59, scope: !558)
!597 = !DILocation(line: 248, column: 16, scope: !558, atomGroup: 3, atomRank: 2)
!598 = !DILocation(line: 248, column: 8, scope: !558)
!599 = !DILocation(line: 248, column: 14, scope: !558, atomGroup: 3, atomRank: 1)
!600 = !DILocation(line: 249, column: 21, scope: !558)
!601 = !DILocation(line: 249, column: 14, scope: !558, atomGroup: 4, atomRank: 2)
!602 = !DILocation(line: 249, column: 14, scope: !558, atomGroup: 4, atomRank: 1)
!603 = !DILocation(line: 250, column: 32, scope: !558)
!604 = !DILocation(line: 250, column: 37, scope: !558)
!605 = !DILocation(line: 250, column: 57, scope: !558)
!606 = !DILocation(line: 250, column: 67, scope: !558)
!607 = !DILocation(line: 250, column: 51, scope: !558)
!608 = !DILocation(line: 250, column: 12, scope: !558)
!609 = !DILocation(line: 250, column: 70, scope: !558, atomGroup: 5, atomRank: 2)
!610 = !DILocation(line: 251, column: 8, scope: !558)
!611 = !DILocation(line: 251, column: 12, scope: !558, atomGroup: 6, atomRank: 1)
!612 = !DILocation(line: 252, column: 8, scope: !558)
!613 = !DILocation(line: 252, column: 13, scope: !558, atomGroup: 7, atomRank: 1)
!614 = !DILocation(line: 253, column: 14, scope: !615, atomGroup: 8, atomRank: 2)
!615 = distinct !DILexicalBlock(scope: !558, file: !5, line: 253, column: 9)
!616 = !DILocation(line: 253, column: 14, scope: !615, atomGroup: 8, atomRank: 1)
!617 = !DILocation(line: 256, column: 29, scope: !558)
!618 = !DILocation(line: 256, column: 36, scope: !558)
!619 = !DILocation(line: 256, column: 58, scope: !558)
!620 = !DILocation(line: 256, column: 65, scope: !558)
!621 = !DILocation(line: 256, column: 52, scope: !558)
!622 = !DILocation(line: 256, column: 9, scope: !558)
!623 = !DILocation(line: 256, column: 68, scope: !558, atomGroup: 10, atomRank: 2)
!624 = !DILocation(line: 257, column: 8, scope: !558)
!625 = !DILocation(line: 257, column: 14, scope: !558, atomGroup: 11, atomRank: 1)
!626 = !DILocation(line: 258, column: 8, scope: !558)
!627 = !DILocation(line: 258, column: 13, scope: !558, atomGroup: 12, atomRank: 1)
!628 = !DILocation(line: 259, column: 8, scope: !558)
!629 = !DILocation(line: 259, column: 13, scope: !558, atomGroup: 13, atomRank: 1)
!630 = !DILocation(line: 260, column: 8, scope: !558)
!631 = !DILocation(line: 260, column: 14, scope: !558, atomGroup: 14, atomRank: 1)
!632 = !DILocation(line: 261, column: 8, scope: !558)
!633 = !DILocation(line: 261, column: 14, scope: !558, atomGroup: 15, atomRank: 1)
!634 = !DILocation(line: 262, column: 8, scope: !558)
!635 = !DILocation(line: 262, column: 15, scope: !558, atomGroup: 16, atomRank: 1)
!636 = !DILocation(line: 263, column: 37, scope: !558)
!637 = !DILocation(line: 263, column: 43, scope: !558)
!638 = !DILocation(line: 263, column: 64, scope: !558)
!639 = !DILocation(line: 263, column: 75, scope: !558)
!640 = !DILocation(line: 263, column: 58, scope: !558)
!641 = !DILocation(line: 263, column: 17, scope: !558)
!642 = !DILocation(line: 263, column: 84, scope: !558)
!643 = !DILocation(line: 263, column: 78, scope: !558)
!644 = !DILocation(line: 263, column: 92, scope: !558, atomGroup: 17, atomRank: 2)
!645 = !DILocation(line: 263, column: 8, scope: !558)
!646 = !DILocation(line: 263, column: 14, scope: !558, atomGroup: 17, atomRank: 1)
!647 = !DILocation(line: 264, column: 36, scope: !558)
!648 = !DILocation(line: 264, column: 42, scope: !558)
!649 = !DILocation(line: 264, column: 63, scope: !558)
!650 = !DILocation(line: 264, column: 69, scope: !558)
!651 = !DILocation(line: 264, column: 57, scope: !558)
!652 = !DILocation(line: 264, column: 16, scope: !558)
!653 = !DILocation(line: 264, column: 72, scope: !558, atomGroup: 18, atomRank: 2)
!654 = !DILocation(line: 264, column: 8, scope: !558)
!655 = !DILocation(line: 264, column: 14, scope: !558, atomGroup: 18, atomRank: 1)
!656 = !DILocation(line: 265, column: 36, scope: !558)
!657 = !DILocation(line: 265, column: 42, scope: !558)
!658 = !DILocation(line: 265, column: 63, scope: !558)
!659 = !DILocation(line: 265, column: 69, scope: !558)
!660 = !DILocation(line: 265, column: 57, scope: !558)
!661 = !DILocation(line: 265, column: 16, scope: !558)
!662 = !DILocation(line: 265, column: 72, scope: !558, atomGroup: 19, atomRank: 2)
!663 = !DILocation(line: 265, column: 8, scope: !558)
!664 = !DILocation(line: 265, column: 14, scope: !558, atomGroup: 19, atomRank: 1)
!665 = !DILocation(line: 266, column: 35, scope: !558)
!666 = !DILocation(line: 266, column: 40, scope: !558)
!667 = !DILocation(line: 266, column: 60, scope: !558)
!668 = !DILocation(line: 266, column: 70, scope: !558)
!669 = !DILocation(line: 266, column: 54, scope: !558)
!670 = !DILocation(line: 266, column: 15, scope: !558)
!671 = !DILocation(line: 266, column: 73, scope: !558, atomGroup: 20, atomRank: 2)
!672 = !DILocation(line: 266, column: 8, scope: !558)
!673 = !DILocation(line: 266, column: 13, scope: !558, atomGroup: 20, atomRank: 1)
!674 = !DILocation(line: 267, column: 14, scope: !675)
!675 = distinct !DILexicalBlock(scope: !558, file: !5, line: 267, column: 9)
!676 = !DILocation(line: 267, column: 20, scope: !675)
!677 = !DILocation(line: 267, column: 20, scope: !675, atomGroup: 21, atomRank: 2)
!678 = !DILocation(line: 267, column: 20, scope: !675, atomGroup: 21, atomRank: 1)
!679 = !DILocation(line: 268, column: 15, scope: !680)
!680 = distinct !DILexicalBlock(scope: !681, file: !5, line: 268, column: 13)
!681 = distinct !DILexicalBlock(scope: !675, file: !5, line: 267, column: 25)
!682 = !DILocation(line: 268, column: 27, scope: !680)
!683 = !DILocation(line: 268, column: 27, scope: !680, atomGroup: 22, atomRank: 2)
!684 = !DILocation(line: 268, column: 13, scope: !680, atomGroup: 22, atomRank: 1)
!685 = !DILocation(line: 269, column: 27, scope: !686)
!686 = distinct !DILexicalBlock(scope: !680, file: !5, line: 268, column: 33)
!687 = !DILocation(line: 269, column: 23, scope: !686, atomGroup: 23, atomRank: 2)
!688 = !DILocation(line: 269, column: 21, scope: !686, atomGroup: 23, atomRank: 1)
!689 = !DILocation(line: 270, column: 9, scope: !686)
!690 = !DILocation(line: 272, column: 15, scope: !691)
!691 = distinct !DILexicalBlock(scope: !558, file: !5, line: 272, column: 9)
!692 = !DILocation(line: 272, column: 21, scope: !691)
!693 = !DILocation(line: 272, column: 21, scope: !691, atomGroup: 24, atomRank: 2)
!694 = !DILocation(line: 272, column: 26, scope: !691, atomGroup: 24, atomRank: 1)
!695 = !DILocation(line: 272, column: 32, scope: !691)
!696 = !DILocation(line: 272, column: 37, scope: !691, atomGroup: 25, atomRank: 2)
!697 = !DILocation(line: 272, column: 26, scope: !691, atomGroup: 25, atomRank: 1)
!698 = !DILocation(line: 273, column: 22, scope: !699)
!699 = distinct !DILexicalBlock(scope: !691, file: !5, line: 272, column: 47)
!700 = !DILocation(line: 273, column: 9, scope: !699)
!701 = !DILocation(line: 274, column: 22, scope: !699)
!702 = !DILocation(line: 274, column: 9, scope: !699)
!703 = !DILocation(line: 275, column: 18, scope: !699)
!704 = !DILocation(line: 275, column: 18, scope: !699, atomGroup: 26, atomRank: 2)
!705 = !DILocation(line: 275, column: 18, scope: !699, atomGroup: 26, atomRank: 1)
!706 = !DILocation(line: 276, column: 5, scope: !699)
!707 = !DILocation(line: 277, column: 22, scope: !708)
!708 = distinct !DILexicalBlock(scope: !691, file: !5, line: 276, column: 12)
!709 = !DILocation(line: 277, column: 9, scope: !708)
!710 = !DILocation(line: 278, column: 22, scope: !708)
!711 = !DILocation(line: 278, column: 9, scope: !708)
!712 = !DILocation(line: 280, column: 14, scope: !713)
!713 = distinct !DILexicalBlock(scope: !558, file: !5, line: 280, column: 9)
!714 = !DILocation(line: 280, column: 20, scope: !713)
!715 = !DILocation(line: 280, column: 20, scope: !713, atomGroup: 27, atomRank: 2)
!716 = !DILocation(line: 280, column: 20, scope: !713, atomGroup: 27, atomRank: 1)
!717 = !DILocation(line: 281, column: 44, scope: !718)
!718 = distinct !DILexicalBlock(scope: !713, file: !5, line: 280, column: 28)
!719 = !DILocation(line: 281, column: 54, scope: !718)
!720 = !DILocation(line: 281, column: 40, scope: !718)
!721 = !DILocation(line: 281, column: 23, scope: !718, atomGroup: 28, atomRank: 3)
!722 = !DILocation(line: 281, column: 23, scope: !718, atomGroup: 28, atomRank: 2)
!723 = !DILocation(line: 282, column: 5, scope: !718)
!724 = !DILocation(line: 0, scope: !713)
!725 = !DILocation(line: 285, column: 34, scope: !558)
!726 = !DILocation(line: 285, column: 30, scope: !558)
!727 = !DILocation(line: 285, column: 63, scope: !558)
!728 = !DILocation(line: 285, column: 59, scope: !558)
!729 = !DILocation(line: 285, column: 57, scope: !558)
!730 = !DILocation(line: 285, column: 14, scope: !558, atomGroup: 30, atomRank: 2)
!731 = !DILocation(line: 286, column: 30, scope: !558)
!732 = !DILocation(line: 286, column: 59, scope: !558)
!733 = !DILocation(line: 286, column: 57, scope: !558)
!734 = !DILocation(line: 286, column: 14, scope: !558, atomGroup: 31, atomRank: 2)
!735 = !DILocation(line: 287, column: 30, scope: !558)
!736 = !DILocation(line: 287, column: 59, scope: !558)
!737 = !DILocation(line: 287, column: 57, scope: !558)
!738 = !DILocation(line: 287, column: 14, scope: !558, atomGroup: 32, atomRank: 2)
!739 = !DILocation(line: 288, column: 28, scope: !558)
!740 = !DILocation(line: 288, column: 44, scope: !558)
!741 = !DILocation(line: 288, column: 56, scope: !558)
!742 = !DILocation(line: 288, column: 49, scope: !558)
!743 = !DILocation(line: 288, column: 38, scope: !558, atomGroup: 33, atomRank: 2)
!744 = !DILocation(line: 288, column: 8, scope: !558)
!745 = !DILocation(line: 288, column: 18, scope: !558, atomGroup: 33, atomRank: 1)
!746 = !DILocation(line: 289, column: 28, scope: !558)
!747 = !DILocation(line: 289, column: 73, scope: !558)
!748 = !DILocation(line: 289, column: 66, scope: !558)
!749 = !DILocation(line: 289, column: 49, scope: !558)
!750 = !DILocation(line: 289, column: 38, scope: !558, atomGroup: 34, atomRank: 2)
!751 = !DILocation(line: 289, column: 8, scope: !558)
!752 = !DILocation(line: 289, column: 18, scope: !558, atomGroup: 34, atomRank: 1)
!753 = !DILocation(line: 290, column: 8, scope: !558)
!754 = !DILocation(line: 290, column: 13, scope: !558, atomGroup: 35, atomRank: 1)
!755 = !DILocation(line: 291, column: 14, scope: !756)
!756 = distinct !DILexicalBlock(scope: !558, file: !5, line: 291, column: 9)
!757 = !DILocation(line: 291, column: 20, scope: !756)
!758 = !DILocation(line: 291, column: 20, scope: !756, atomGroup: 36, atomRank: 2)
!759 = !DILocation(line: 291, column: 20, scope: !756, atomGroup: 36, atomRank: 1)
!760 = !DILocation(line: 292, column: 25, scope: !761)
!761 = distinct !DILexicalBlock(scope: !756, file: !5, line: 291, column: 28)
!762 = !DILocation(line: 292, column: 32, scope: !761)
!763 = !DILocation(line: 292, column: 34, scope: !761, atomGroup: 37, atomRank: 2)
!764 = !DILocation(line: 292, column: 12, scope: !761)
!765 = !DILocation(line: 292, column: 19, scope: !761, atomGroup: 37, atomRank: 1)
!766 = !DILocation(line: 293, column: 12, scope: !761)
!767 = !DILocation(line: 293, column: 18, scope: !761, atomGroup: 38, atomRank: 1)
!768 = !DILocation(line: 294, column: 25, scope: !761)
!769 = !DILocation(line: 294, column: 32, scope: !761)
!770 = !DILocation(line: 294, column: 47, scope: !761)
!771 = !DILocation(line: 294, column: 34, scope: !761, atomGroup: 39, atomRank: 2)
!772 = !DILocation(line: 294, column: 12, scope: !761)
!773 = !DILocation(line: 294, column: 19, scope: !761, atomGroup: 39, atomRank: 1)
!774 = !DILocation(line: 295, column: 31, scope: !761, atomGroup: 40, atomRank: 2)
!775 = !DILocation(line: 295, column: 12, scope: !761)
!776 = !DILocation(line: 295, column: 18, scope: !761, atomGroup: 40, atomRank: 1)
!777 = !DILocation(line: 297, column: 5, scope: !761)
!778 = !DILocation(line: 0, scope: !756)
!779 = !DILocation(line: 300, column: 14, scope: !780)
!780 = distinct !DILexicalBlock(scope: !558, file: !5, line: 300, column: 9)
!781 = !DILocation(line: 300, column: 21, scope: !780, atomGroup: 43, atomRank: 1)
!782 = !DILocation(line: 301, column: 15, scope: !783)
!783 = distinct !DILexicalBlock(scope: !784, file: !5, line: 301, column: 13)
!784 = distinct !DILexicalBlock(scope: !780, file: !5, line: 300, column: 27)
!785 = !DILocation(line: 301, column: 27, scope: !783)
!786 = !DILocation(line: 301, column: 27, scope: !783, atomGroup: 44, atomRank: 2)
!787 = !DILocation(line: 301, column: 13, scope: !783, atomGroup: 44, atomRank: 1)
!788 = !DILocation(line: 0, scope: !780)
!789 = !DILocation(line: 307, column: 20, scope: !558)
!790 = !DILocation(line: 307, column: 32, scope: !558)
!791 = !DILocation(line: 307, column: 39, scope: !558)
!792 = !DILocation(line: 307, column: 47, scope: !558)
!793 = !DILocation(line: 307, column: 54, scope: !558)
!794 = !DILocation(line: 307, column: 41, scope: !558)
!795 = !DILocation(line: 307, column: 25, scope: !558, atomGroup: 48, atomRank: 2)
!796 = !DILocation(line: 307, column: 8, scope: !558)
!797 = !DILocation(line: 307, column: 15, scope: !558, atomGroup: 48, atomRank: 1)
!798 = !DILocation(line: 308, column: 8, scope: !558)
!799 = !DILocation(line: 308, column: 15, scope: !558, atomGroup: 49, atomRank: 1)
!800 = !DILocation(line: 309, column: 19, scope: !801, atomGroup: 50, atomRank: 2)
!801 = distinct !DILexicalBlock(scope: !558, file: !5, line: 309, column: 9)
!802 = !DILocation(line: 309, column: 19, scope: !801, atomGroup: 50, atomRank: 1)
!803 = !DILocation(line: 310, column: 19, scope: !804, atomGroup: 51, atomRank: 1)
!804 = distinct !DILexicalBlock(scope: !801, file: !5, line: 309, column: 33)
!805 = !DILocation(line: 311, column: 5, scope: !804)
!806 = !DILocation(line: 312, column: 39, scope: !558)
!807 = !DILocation(line: 312, column: 45, scope: !558)
!808 = !DILocation(line: 312, column: 66, scope: !558)
!809 = !DILocation(line: 312, column: 77, scope: !558)
!810 = !DILocation(line: 312, column: 60, scope: !558)
!811 = !DILocation(line: 312, column: 19, scope: !558, atomGroup: 52, atomRank: 2)
!812 = !DILocation(line: 312, column: 8, scope: !558)
!813 = !DILocation(line: 312, column: 17, scope: !558, atomGroup: 52, atomRank: 1)
!814 = !DILocation(line: 313, column: 45, scope: !558)
!815 = !DILocation(line: 313, column: 77, scope: !558)
!816 = !DILocation(line: 313, column: 60, scope: !558)
!817 = !DILocation(line: 313, column: 19, scope: !558, atomGroup: 53, atomRank: 2)
!818 = !DILocation(line: 313, column: 15, scope: !558)
!819 = !DILocation(line: 313, column: 17, scope: !558, atomGroup: 53, atomRank: 1)
!820 = !DILocation(line: 314, column: 45, scope: !558)
!821 = !DILocation(line: 314, column: 77, scope: !558)
!822 = !DILocation(line: 314, column: 60, scope: !558)
!823 = !DILocation(line: 314, column: 19, scope: !558, atomGroup: 54, atomRank: 2)
!824 = !DILocation(line: 314, column: 15, scope: !558)
!825 = !DILocation(line: 314, column: 17, scope: !558, atomGroup: 54, atomRank: 1)
!826 = !DILocation(line: 315, column: 45, scope: !558)
!827 = !DILocation(line: 315, column: 77, scope: !558)
!828 = !DILocation(line: 315, column: 60, scope: !558)
!829 = !DILocation(line: 315, column: 19, scope: !558, atomGroup: 55, atomRank: 2)
!830 = !DILocation(line: 315, column: 15, scope: !558)
!831 = !DILocation(line: 315, column: 17, scope: !558, atomGroup: 55, atomRank: 1)
!832 = !DILocation(line: 316, column: 33, scope: !558)
!833 = !DILocation(line: 316, column: 42, scope: !558)
!834 = !DILocation(line: 316, column: 66, scope: !558)
!835 = !DILocation(line: 316, column: 80, scope: !558)
!836 = !DILocation(line: 316, column: 60, scope: !558)
!837 = !DILocation(line: 316, column: 13, scope: !558, atomGroup: 56, atomRank: 2)
!838 = !DILocation(line: 316, column: 11, scope: !558, atomGroup: 56, atomRank: 1)
!839 = distinct !DIAssignID()
!840 = !DILocation(line: 317, column: 42, scope: !558)
!841 = !DILocation(line: 317, column: 80, scope: !558)
!842 = !DILocation(line: 317, column: 60, scope: !558)
!843 = !DILocation(line: 317, column: 13, scope: !558, atomGroup: 57, atomRank: 2)
!844 = !DILocation(line: 317, column: 9, scope: !558)
!845 = !DILocation(line: 317, column: 11, scope: !558, atomGroup: 57, atomRank: 1)
!846 = distinct !DIAssignID()
!847 = !DILocation(line: 318, column: 42, scope: !558)
!848 = !DILocation(line: 318, column: 80, scope: !558)
!849 = !DILocation(line: 318, column: 60, scope: !558)
!850 = !DILocation(line: 318, column: 13, scope: !558, atomGroup: 58, atomRank: 2)
!851 = !DILocation(line: 318, column: 9, scope: !558)
!852 = !DILocation(line: 318, column: 11, scope: !558, atomGroup: 58, atomRank: 1)
!853 = distinct !DIAssignID()
!854 = !DILocation(line: 319, column: 9, scope: !558)
!855 = !DILocation(line: 319, column: 11, scope: !558, atomGroup: 59, atomRank: 1)
!856 = distinct !DIAssignID()
!857 = !DILocation(line: 320, column: 5, scope: !558)
!858 = !DILocation(line: 321, column: 5, scope: !558)
!859 = !DILocation(line: 322, column: 19, scope: !558)
!860 = !DILocation(line: 322, column: 5, scope: !558)
!861 = !DILocation(line: 323, column: 14, scope: !558)
!862 = !DILocation(line: 323, column: 16, scope: !558, atomGroup: 60, atomRank: 1)
!863 = !DILocation(line: 324, column: 18, scope: !558)
!864 = !DILocation(line: 324, column: 5, scope: !558)
!865 = !DILocation(line: 325, column: 19, scope: !558)
!866 = !DILocation(line: 325, column: 31, scope: !558)
!867 = !DILocation(line: 325, column: 24, scope: !558, atomGroup: 61, atomRank: 2)
!868 = !DILocation(line: 325, column: 8, scope: !558)
!869 = !DILocation(line: 325, column: 14, scope: !558, atomGroup: 61, atomRank: 1)
!870 = !DILocation(line: 326, column: 48, scope: !558)
!871 = !DILocation(line: 326, column: 41, scope: !558)
!872 = !DILocation(line: 326, column: 24, scope: !558, atomGroup: 62, atomRank: 2)
!873 = !DILocation(line: 326, column: 8, scope: !558)
!874 = !DILocation(line: 326, column: 14, scope: !558, atomGroup: 62, atomRank: 1)
!875 = !DILocation(line: 327, column: 14, scope: !876)
!876 = distinct !DILexicalBlock(scope: !558, file: !5, line: 327, column: 9)
!877 = !DILocation(line: 327, column: 20, scope: !876)
!878 = !DILocation(line: 327, column: 20, scope: !876, atomGroup: 63, atomRank: 2)
!879 = !DILocation(line: 327, column: 20, scope: !876, atomGroup: 63, atomRank: 1)
!880 = !DILocation(line: 328, column: 30, scope: !881)
!881 = distinct !DILexicalBlock(scope: !876, file: !5, line: 327, column: 29)
!882 = !DILocation(line: 328, column: 42, scope: !881)
!883 = !DILocation(line: 328, column: 44, scope: !881, atomGroup: 64, atomRank: 2)
!884 = !DILocation(line: 328, column: 12, scope: !881)
!885 = !DILocation(line: 328, column: 24, scope: !881, atomGroup: 64, atomRank: 1)
!886 = !DILocation(line: 329, column: 12, scope: !881)
!887 = !DILocation(line: 329, column: 23, scope: !881, atomGroup: 65, atomRank: 1)
!888 = !DILocation(line: 330, column: 33, scope: !881)
!889 = !DILocation(line: 330, column: 42, scope: !881)
!890 = !DILocation(line: 330, column: 59, scope: !881)
!891 = !DILocation(line: 330, column: 44, scope: !881, atomGroup: 66, atomRank: 2)
!892 = !DILocation(line: 330, column: 12, scope: !881)
!893 = !DILocation(line: 330, column: 27, scope: !881, atomGroup: 66, atomRank: 1)
!894 = !DILocation(line: 331, column: 33, scope: !881)
!895 = !DILocation(line: 331, column: 42, scope: !881)
!896 = !DILocation(line: 331, column: 59, scope: !881)
!897 = !DILocation(line: 331, column: 44, scope: !881, atomGroup: 67, atomRank: 2)
!898 = !DILocation(line: 331, column: 9, scope: !881)
!899 = !DILocation(line: 331, column: 27, scope: !881, atomGroup: 67, atomRank: 1)
!900 = !DILocation(line: 332, column: 33, scope: !881)
!901 = !DILocation(line: 332, column: 42, scope: !881)
!902 = !DILocation(line: 332, column: 59, scope: !881)
!903 = !DILocation(line: 332, column: 44, scope: !881, atomGroup: 68, atomRank: 2)
!904 = !DILocation(line: 332, column: 9, scope: !881)
!905 = !DILocation(line: 332, column: 27, scope: !881, atomGroup: 68, atomRank: 1)
!906 = !DILocation(line: 333, column: 38, scope: !881, atomGroup: 69, atomRank: 2)
!907 = !DILocation(line: 333, column: 12, scope: !881)
!908 = !DILocation(line: 333, column: 23, scope: !881, atomGroup: 69, atomRank: 1)
!909 = !DILocation(line: 334, column: 38, scope: !881, atomGroup: 70, atomRank: 2)
!910 = !DILocation(line: 334, column: 9, scope: !881)
!911 = !DILocation(line: 334, column: 23, scope: !881, atomGroup: 70, atomRank: 1)
!912 = !DILocation(line: 335, column: 38, scope: !881, atomGroup: 71, atomRank: 2)
!913 = !DILocation(line: 335, column: 9, scope: !881)
!914 = !DILocation(line: 335, column: 23, scope: !881, atomGroup: 71, atomRank: 1)
!915 = !DILocation(line: 336, column: 31, scope: !916, atomGroup: 72, atomRank: 2)
!916 = distinct !DILexicalBlock(scope: !881, file: !5, line: 336, column: 13)
!917 = !DILocation(line: 336, column: 31, scope: !916, atomGroup: 72, atomRank: 1)
!918 = !DILocation(line: 337, column: 22, scope: !919)
!919 = distinct !DILexicalBlock(scope: !916, file: !5, line: 336, column: 42)
!920 = !DILocation(line: 337, column: 22, scope: !919, atomGroup: 73, atomRank: 2)
!921 = !DILocation(line: 337, column: 22, scope: !919, atomGroup: 73, atomRank: 1)
!922 = !DILocation(line: 338, column: 9, scope: !919)
!923 = !DILocation(line: 339, column: 31, scope: !924, atomGroup: 74, atomRank: 2)
!924 = distinct !DILexicalBlock(scope: !881, file: !5, line: 339, column: 13)
!925 = !DILocation(line: 339, column: 31, scope: !924, atomGroup: 74, atomRank: 1)
!926 = !DILocation(line: 340, column: 22, scope: !927)
!927 = distinct !DILexicalBlock(scope: !924, file: !5, line: 339, column: 42)
!928 = !DILocation(line: 340, column: 22, scope: !927, atomGroup: 75, atomRank: 2)
!929 = !DILocation(line: 340, column: 22, scope: !927, atomGroup: 75, atomRank: 1)
!930 = !DILocation(line: 341, column: 9, scope: !927)
!931 = !DILocation(line: 342, column: 31, scope: !932, atomGroup: 76, atomRank: 2)
!932 = distinct !DILexicalBlock(scope: !881, file: !5, line: 342, column: 13)
!933 = !DILocation(line: 342, column: 31, scope: !932, atomGroup: 76, atomRank: 1)
!934 = !DILocation(line: 343, column: 22, scope: !935)
!935 = distinct !DILexicalBlock(scope: !932, file: !5, line: 342, column: 42)
!936 = !DILocation(line: 343, column: 22, scope: !935, atomGroup: 77, atomRank: 2)
!937 = !DILocation(line: 343, column: 22, scope: !935, atomGroup: 77, atomRank: 1)
!938 = !DILocation(line: 344, column: 9, scope: !935)
!939 = !DILocation(line: 347, column: 1, scope: !558)
!940 = !DILocation(line: 347, column: 1, scope: !558, atomGroup: 79, atomRank: 1)
!941 = !DISubprogram(name: "Port_cosf", scope: !5, file: !5, line: 110, type: !942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!942 = !DISubroutineType(types: !943)
!943 = !{!38, !37}
!944 = !DISubprogram(name: "Port_sinf", scope: !5, file: !5, line: 109, type: !942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!945 = !DISubprogram(name: "Vec4_Copy", scope: !5, file: !5, line: 116, type: !946, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!946 = !DISubroutineType(types: !947)
!947 = !{null, !948, !948}
!948 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!949 = !DILocation(line: 0, scope: !523)
!950 = !DILocation(line: 378, column: 9, scope: !534)
!951 = !DILocation(line: 378, column: 15, scope: !534, atomGroup: 1, atomRank: 2)
!952 = !DILocation(line: 378, column: 15, scope: !534, atomGroup: 1, atomRank: 1)
!953 = !DILocation(line: 379, column: 17, scope: !538, atomGroup: 2, atomRank: 2)
!954 = !DILocation(line: 379, column: 15, scope: !538, atomGroup: 2, atomRank: 1)
!955 = !DILocation(line: 381, column: 5, scope: !538)
!956 = !DILocation(line: 382, column: 19, scope: !541, atomGroup: 4, atomRank: 2)
!957 = !DILocation(line: 382, column: 12, scope: !541)
!958 = !DILocation(line: 382, column: 17, scope: !541, atomGroup: 4, atomRank: 1)
!959 = !DILocation(line: 383, column: 25, scope: !541, atomGroup: 5, atomRank: 2)
!960 = !DILocation(line: 383, column: 18, scope: !541)
!961 = !DILocation(line: 383, column: 23, scope: !541, atomGroup: 5, atomRank: 1)
!962 = !DILocation(line: 0, scope: !534)
!963 = !DILocation(line: 386, column: 1, scope: !523, atomGroup: 7, atomRank: 1)
!964 = !DISubprogram(name: "Vec4_Set", scope: !5, file: !5, line: 115, type: !965, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!965 = !DISubroutineType(types: !966)
!966 = !{null, !948, !37, !37, !37, !37}
!967 = !DISubprogram(name: "Rand_FloatRange", scope: !5, file: !5, line: 113, type: !968, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!968 = !DISubroutineType(types: !969)
!969 = !{!37, !37, !37}
!970 = !DISubprogram(name: "Port_Rand", scope: !5, file: !5, line: 107, type: !971, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!971 = !DISubroutineType(types: !972)
!972 = !{!128}
!973 = !DISubprogram(name: "Rand_IntRange", scope: !5, file: !5, line: 114, type: !974, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!974 = !DISubroutineType(types: !975)
!975 = !{!128, !128, !128}
!976 = !DISubprogram(name: "Vec4_Clamp", scope: !5, file: !5, line: 124, type: !977, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!977 = !DISubroutineType(types: !978)
!978 = !{null, !948, !948, !37, !37}
!979 = !DISubprogram(name: "Vec3_Sub", scope: !5, file: !5, line: 120, type: !980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!980 = !DISubroutineType(types: !981)
!981 = !{null, !948, !948, !948}
!982 = distinct !DISubprogram(name: "EftPart10_BuildCorners", scope: !5, file: !5, line: 351, type: !983, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !985, keyInstructions: true)
!983 = !DISubroutineType(types: !984)
!984 = !{null, !527, !256}
!985 = !{!986, !987, !988, !989, !990}
!986 = !DILocalVariable(name: "p", arg: 1, scope: !982, file: !5, line: 351, type: !527)
!987 = !DILocalVariable(name: "em", arg: 2, scope: !982, file: !5, line: 351, type: !256)
!988 = !DILocalVariable(name: "dir", scope: !982, file: !5, line: 352, type: !57)
!989 = !DILocalVariable(name: "pitch", scope: !982, file: !5, line: 353, type: !37)
!990 = !DILocalVariable(name: "yaw", scope: !982, file: !5, line: 354, type: !37)
!991 = distinct !DIAssignID()
!992 = !DILocation(line: 0, scope: !982)
!993 = !DILocation(line: 352, column: 5, scope: !982)
!994 = !DILocation(line: 356, column: 18, scope: !982)
!995 = !DILocation(line: 356, column: 32, scope: !982)
!996 = !DILocation(line: 356, column: 37, scope: !982)
!997 = !DILocation(line: 356, column: 5, scope: !982)
!998 = !DILocation(line: 357, column: 15, scope: !982)
!999 = !DILocation(line: 357, column: 32, scope: !982)
!1000 = !DILocation(line: 357, column: 37, scope: !982)
!1001 = !DILocation(line: 357, column: 65, scope: !982)
!1002 = !DILocation(line: 357, column: 5, scope: !982)
!1003 = !DILocation(line: 358, column: 15, scope: !982)
!1004 = !DILocation(line: 358, column: 32, scope: !982)
!1005 = !DILocation(line: 358, column: 37, scope: !982)
!1006 = !DILocation(line: 358, column: 62, scope: !982)
!1007 = !DILocation(line: 358, column: 5, scope: !982)
!1008 = !DILocation(line: 359, column: 15, scope: !982)
!1009 = !DILocation(line: 359, column: 32, scope: !982)
!1010 = !DILocation(line: 359, column: 37, scope: !982)
!1011 = !DILocation(line: 359, column: 5, scope: !982)
!1012 = !DILocation(line: 360, column: 33, scope: !982)
!1013 = !DILocation(line: 360, column: 44, scope: !982)
!1014 = !DILocation(line: 360, column: 38, scope: !982)
!1015 = !DILocation(line: 360, column: 55, scope: !982)
!1016 = !DILocation(line: 360, column: 50, scope: !982)
!1017 = !DILocation(line: 360, column: 5, scope: !982)
!1018 = !DILocation(line: 361, column: 26, scope: !982)
!1019 = !DILocation(line: 361, column: 5, scope: !982)
!1020 = !DILocation(line: 362, column: 23, scope: !982)
!1021 = !DILocation(line: 362, column: 5, scope: !982)
!1022 = !DILocation(line: 363, column: 5, scope: !982)
!1023 = !DILocation(line: 364, column: 47, scope: !982)
!1024 = !DILocation(line: 364, column: 42, scope: !982)
!1025 = !DILocation(line: 364, column: 31, scope: !982)
!1026 = !DILocation(line: 364, column: 13, scope: !982, atomGroup: 1, atomRank: 2)
!1027 = !DILocation(line: 365, column: 45, scope: !982)
!1028 = !DILocation(line: 365, column: 52, scope: !982)
!1029 = !DILocation(line: 365, column: 29, scope: !982)
!1030 = !DILocation(line: 365, column: 11, scope: !982, atomGroup: 2, atomRank: 2)
!1031 = !DILocation(line: 366, column: 5, scope: !982)
!1032 = !DILocation(line: 367, column: 5, scope: !982)
!1033 = !DILocation(line: 368, column: 5, scope: !982)
!1034 = !DILocation(line: 369, column: 27, scope: !982)
!1035 = !DILocation(line: 369, column: 5, scope: !982)
!1036 = !DILocation(line: 370, column: 5, scope: !982)
!1037 = !DILocation(line: 371, column: 5, scope: !982)
!1038 = !DILocation(line: 372, column: 5, scope: !982)
!1039 = !DILocation(line: 373, column: 5, scope: !982)
!1040 = !DILocation(line: 374, column: 1, scope: !982)
!1041 = !DILocation(line: 374, column: 1, scope: !982, atomGroup: 3, atomRank: 1)
!1042 = !DISubprogram(name: "Vu0Cur_ScaleDiagUniform", scope: !5, file: !5, line: 138, type: !1043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1043 = !DISubroutineType(types: !1044)
!1044 = !{null, !37}
!1045 = !DISubprogram(name: "Vu0Cur_Translate", scope: !5, file: !5, line: 134, type: !1046, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1046 = !DISubroutineType(types: !1047)
!1047 = !{null, !948}
!1048 = !DISubprogram(name: "Vu0Cur_RotateZ", scope: !5, file: !5, line: 135, type: !1043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1049 = !DISubprogram(name: "Vec3_Normalize", scope: !5, file: !5, line: 122, type: !946, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1050 = !DISubprogram(name: "EftMath_WrapAngle", scope: !5, file: !5, line: 143, type: !1051, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1051 = !DISubroutineType(types: !1052)
!1052 = !{!37, !37}
!1053 = !DISubprogram(name: "Mathf_Asin", scope: !5, file: !5, line: 112, type: !1051, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1054 = !DISubprogram(name: "Port_atan2f", scope: !5, file: !5, line: 111, type: !1055, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1055 = !DISubroutineType(types: !1056)
!1056 = !{!38, !37, !37}
!1057 = !DISubprogram(name: "Vu0Cur_RotateX", scope: !5, file: !5, line: 136, type: !1043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1058 = !DISubprogram(name: "Vu0Cur_RotateY", scope: !5, file: !5, line: 137, type: !1043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1059 = !DISubprogram(name: "Vu0Cur_MulVec4", scope: !5, file: !5, line: 139, type: !946, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1060 = distinct !DISubprogram(name: "EftPart10_UnlinkPtcl", scope: !5, file: !5, line: 389, type: !524, scopeLine: 389, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1061, keyInstructions: true)
!1061 = !{!1062, !1063, !1064, !1065, !1066, !1067}
!1062 = !DILocalVariable(name: "head", arg: 1, scope: !1060, file: !5, line: 389, type: !526)
!1063 = !DILocalVariable(name: "tail", arg: 2, scope: !1060, file: !5, line: 389, type: !526)
!1064 = !DILocalVariable(name: "p", arg: 3, scope: !1060, file: !5, line: 389, type: !527)
!1065 = !DILocalVariable(name: "prev", scope: !1060, file: !5, line: 390, type: !466)
!1066 = !DILocalVariable(name: "a", scope: !1060, file: !5, line: 391, type: !466)
!1067 = !DILocalVariable(name: "b", scope: !1060, file: !5, line: 392, type: !466)
!1068 = !DILocation(line: 0, scope: !1060)
!1069 = !DILocation(line: 394, column: 9, scope: !1060, atomGroup: 1, atomRank: 2)
!1070 = !DILocation(line: 395, column: 11, scope: !1071, atomGroup: 2, atomRank: 2)
!1071 = distinct !DILexicalBlock(scope: !1060, file: !5, line: 395, column: 9)
!1072 = !DILocation(line: 395, column: 11, scope: !1071, atomGroup: 2, atomRank: 1)
!1073 = !DILocation(line: 398, column: 15, scope: !1060)
!1074 = !DILocation(line: 398, column: 15, scope: !1060, atomGroup: 4, atomRank: 2)
!1075 = !DILocation(line: 399, column: 14, scope: !1076, atomGroup: 5, atomRank: 2)
!1076 = distinct !DILexicalBlock(scope: !1060, file: !5, line: 399, column: 9)
!1077 = !DILocation(line: 0, scope: !1076)
!1078 = !DILocation(line: 399, column: 14, scope: !1076, atomGroup: 5, atomRank: 1)
!1079 = !DILocation(line: 400, column: 13, scope: !1080, atomGroup: 6, atomRank: 2)
!1080 = distinct !DILexicalBlock(scope: !1076, file: !5, line: 399, column: 20)
!1081 = !DILocation(line: 401, column: 15, scope: !1082, atomGroup: 7, atomRank: 2)
!1082 = distinct !DILexicalBlock(scope: !1080, file: !5, line: 401, column: 13)
!1083 = !DILocation(line: 401, column: 15, scope: !1082, atomGroup: 7, atomRank: 1)
!1084 = !DILocation(line: 402, column: 19, scope: !1085, atomGroup: 8, atomRank: 1)
!1085 = distinct !DILexicalBlock(scope: !1082, file: !5, line: 401, column: 21)
!1086 = !DILocation(line: 403, column: 19, scope: !1085, atomGroup: 9, atomRank: 1)
!1087 = !DILocation(line: 404, column: 9, scope: !1085)
!1088 = !DILocation(line: 405, column: 19, scope: !1089, atomGroup: 10, atomRank: 1)
!1089 = distinct !DILexicalBlock(scope: !1082, file: !5, line: 404, column: 16)
!1090 = !DILocation(line: 406, column: 16, scope: !1089)
!1091 = !DILocation(line: 406, column: 21, scope: !1089, atomGroup: 11, atomRank: 1)
!1092 = !DILocation(line: 410, column: 15, scope: !1093, atomGroup: 13, atomRank: 2)
!1093 = distinct !DILexicalBlock(scope: !1094, file: !5, line: 410, column: 13)
!1094 = distinct !DILexicalBlock(scope: !1076, file: !5, line: 408, column: 12)
!1095 = !DILocation(line: 410, column: 15, scope: !1093, atomGroup: 13, atomRank: 1)
!1096 = !DILocation(line: 411, column: 19, scope: !1097, atomGroup: 14, atomRank: 1)
!1097 = distinct !DILexicalBlock(scope: !1093, file: !5, line: 410, column: 21)
!1098 = !DILocation(line: 412, column: 19, scope: !1097)
!1099 = !DILocation(line: 412, column: 24, scope: !1097, atomGroup: 15, atomRank: 1)
!1100 = !DILocation(line: 413, column: 9, scope: !1097)
!1101 = !DILocation(line: 416, column: 16, scope: !1102)
!1102 = distinct !DILexicalBlock(scope: !1093, file: !5, line: 413, column: 16)
!1103 = !DILocation(line: 416, column: 21, scope: !1102, atomGroup: 18, atomRank: 1)
!1104 = !DILocation(line: 417, column: 16, scope: !1102)
!1105 = !DILocation(line: 417, column: 21, scope: !1102, atomGroup: 19, atomRank: 1)
!1106 = !DILocation(line: 420, column: 1, scope: !1060, atomGroup: 20, atomRank: 1)
!1107 = distinct !DISubprogram(name: "EftPart10_DrawQuad", scope: !5, file: !5, line: 425, type: !1108, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1118, keyInstructions: true)
!1108 = !DISubroutineType(types: !1109)
!1109 = !{null, !948, !1110, !1110, !1110, !128, !128, !128, !1117}
!1110 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXVec", file: !106, line: 33, baseType: !1111)
!1111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXVec", file: !106, line: 28, size: 128, align: 128, elements: !1112)
!1112 = !{!1113, !1114, !1115, !1116}
!1113 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1111, file: !106, line: 29, baseType: !37, size: 32)
!1114 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1111, file: !106, line: 30, baseType: !37, size: 32, offset: 32)
!1115 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1111, file: !106, line: 31, baseType: !37, size: 32, offset: 64)
!1116 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1111, file: !106, line: 32, baseType: !37, size: 32, offset: 96)
!1117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!1118 = !{!1119, !1120, !1121, !1122, !1123, !1124, !1125, !1126, !1127, !1128, !1129, !1138, !1139, !1140, !1147, !1148, !1149, !1150}
!1119 = !DILocalVariable(name: "corner", arg: 1, scope: !1107, file: !5, line: 425, type: !948)
!1120 = !DILocalVariable(name: "uv0", arg: 2, scope: !1107, file: !5, line: 425, type: !1110)
!1121 = !DILocalVariable(name: "uv1", arg: 3, scope: !1107, file: !5, line: 425, type: !1110)
!1122 = !DILocalVariable(name: "color", arg: 4, scope: !1107, file: !5, line: 425, type: !1110)
!1123 = !DILocalVariable(name: "layer", arg: 5, scope: !1107, file: !5, line: 425, type: !128)
!1124 = !DILocalVariable(name: "texIdx", arg: 6, scope: !1107, file: !5, line: 425, type: !128)
!1125 = !DILocalVariable(name: "noDepth", arg: 7, scope: !1107, file: !5, line: 425, type: !128)
!1126 = !DILocalVariable(name: "tex", arg: 8, scope: !1107, file: !5, line: 426, type: !1117)
!1127 = !DILocalVariable(name: "uv", scope: !1107, file: !5, line: 427, type: !141)
!1128 = !DILocalVariable(name: "stq", scope: !1107, file: !5, line: 428, type: !141)
!1129 = !DILocalVariable(name: "scr", scope: !1107, file: !5, line: 429, type: !1130)
!1130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1131, size: 512, elements: !53)
!1131 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXIVec", file: !106, line: 63, baseType: !1132)
!1132 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXIVec", file: !106, line: 58, size: 128, elements: !1133)
!1133 = !{!1134, !1135, !1136, !1137}
!1134 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1132, file: !106, line: 59, baseType: !128, size: 32)
!1135 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1132, file: !106, line: 60, baseType: !128, size: 32, offset: 32)
!1136 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1132, file: !106, line: 61, baseType: !128, size: 32, offset: 64)
!1137 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1132, file: !106, line: 62, baseType: !128, size: 32, offset: 96)
!1138 = !DILocalVariable(name: "col", scope: !1107, file: !5, line: 430, type: !1131)
!1139 = !DILocalVariable(name: "p", scope: !1107, file: !5, line: 431, type: !3)
!1140 = !DILocalVariable(name: "e", scope: !1107, file: !5, line: 432, type: !1141)
!1141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1142, size: 32)
!1142 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !68, line: 30, baseType: !1143)
!1143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !68, line: 27, size: 64, elements: !1144)
!1144 = !{!1145, !1146}
!1145 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1143, file: !68, line: 28, baseType: !66, size: 32)
!1146 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1143, file: !68, line: 29, baseType: !66, size: 32, offset: 32)
!1147 = !DILocalVariable(name: "abe", scope: !1107, file: !5, line: 433, type: !128)
!1148 = !DILocalVariable(name: "ctx", scope: !1107, file: !5, line: 434, type: !128)
!1149 = !DILocalVariable(name: "z", scope: !1107, file: !5, line: 435, type: !128)
!1150 = !DILocalVariable(name: "l", scope: !1107, file: !5, line: 436, type: !128)
!1151 = distinct !DIAssignID()
!1152 = !DILocation(line: 0, scope: !1107)
!1153 = distinct !DIAssignID()
!1154 = distinct !DIAssignID()
!1155 = distinct !DIAssignID()
!1156 = !DILocation(line: 427, column: 5, scope: !1107)
!1157 = !DILocation(line: 428, column: 5, scope: !1107)
!1158 = !DILocation(line: 429, column: 5, scope: !1107)
!1159 = !DILocation(line: 430, column: 5, scope: !1107)
!1160 = !DILocation(line: 438, column: 26, scope: !1107)
!1161 = !DILocation(line: 438, column: 33, scope: !1107)
!1162 = !DILocation(line: 438, column: 5, scope: !1107)
!1163 = !DILocation(line: 439, column: 15, scope: !1107)
!1164 = !DILocation(line: 439, column: 26, scope: !1107)
!1165 = !DILocation(line: 439, column: 33, scope: !1107)
!1166 = !DILocation(line: 439, column: 5, scope: !1107)
!1167 = !DILocation(line: 440, column: 15, scope: !1107)
!1168 = !DILocation(line: 440, column: 26, scope: !1107)
!1169 = !DILocation(line: 440, column: 33, scope: !1107)
!1170 = !DILocation(line: 440, column: 5, scope: !1107)
!1171 = !DILocation(line: 441, column: 15, scope: !1107)
!1172 = !DILocation(line: 441, column: 26, scope: !1107)
!1173 = !DILocation(line: 441, column: 33, scope: !1107)
!1174 = !DILocation(line: 441, column: 5, scope: !1107)
!1175 = !DILocation(line: 442, column: 10, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !1107, file: !5, line: 442, column: 9)
!1177 = !DILocation(line: 442, column: 10, scope: !1176, atomGroup: 2, atomRank: 2)
!1178 = !DILocation(line: 442, column: 9, scope: !1176, atomGroup: 2, atomRank: 1)
!1179 = !DILocation(line: 445, column: 41, scope: !1107, atomGroup: 4, atomRank: 2)
!1180 = !DILocation(line: 446, column: 40, scope: !1107, atomGroup: 5, atomRank: 2)
!1181 = !DILocation(line: 446, column: 12, scope: !1107, atomGroup: 5, atomRank: 1)
!1182 = !DILocation(line: 447, column: 11, scope: !1183, atomGroup: 6, atomRank: 2)
!1183 = distinct !DILexicalBlock(scope: !1107, file: !5, line: 447, column: 9)
!1184 = !DILocation(line: 447, column: 11, scope: !1183, atomGroup: 6, atomRank: 1)
!1185 = !DILocation(line: 450, column: 17, scope: !1107, atomGroup: 8, atomRank: 3)
!1186 = !DILocation(line: 451, column: 49, scope: !1107, atomGroup: 9, atomRank: 2)
!1187 = !DILocation(line: 451, column: 8, scope: !1107)
!1188 = !DILocation(line: 451, column: 13, scope: !1107, atomGroup: 9, atomRank: 1)
!1189 = !DILocation(line: 452, column: 15, scope: !1107, atomGroup: 10, atomRank: 1)
!1190 = !DILocation(line: 453, column: 8, scope: !1107)
!1191 = !DILocation(line: 453, column: 13, scope: !1107, atomGroup: 11, atomRank: 1)
!1192 = !DILocation(line: 454, column: 8, scope: !1107)
!1193 = !DILocation(line: 454, column: 13, scope: !1107, atomGroup: 12, atomRank: 1)
!1194 = !DILocation(line: 455, column: 8, scope: !1107)
!1195 = !DILocation(line: 455, column: 15, scope: !1107, atomGroup: 13, atomRank: 1)
!1196 = !DILocation(line: 456, column: 32, scope: !1107, atomGroup: 14, atomRank: 2)
!1197 = !DILocation(line: 456, column: 8, scope: !1107)
!1198 = !DILocation(line: 456, column: 13, scope: !1107, atomGroup: 14, atomRank: 1)
!1199 = !DILocation(line: 457, column: 8, scope: !1107)
!1200 = !DILocation(line: 457, column: 13, scope: !1107, atomGroup: 15, atomRank: 1)
!1201 = !DILocation(line: 458, column: 17, scope: !1107)
!1202 = !DILocation(line: 458, column: 21, scope: !1107)
!1203 = !DILocation(line: 458, column: 28, scope: !1107)
!1204 = !DILocation(line: 458, column: 19, scope: !1107)
!1205 = !DILocation(line: 458, column: 32, scope: !1107)
!1206 = !DILocation(line: 458, column: 39, scope: !1107)
!1207 = !DILocation(line: 458, column: 30, scope: !1107)
!1208 = !DILocation(line: 458, column: 43, scope: !1107)
!1209 = !DILocation(line: 458, column: 50, scope: !1107)
!1210 = !DILocation(line: 458, column: 41, scope: !1107)
!1211 = !DILocation(line: 458, column: 53, scope: !1107, atomGroup: 16, atomRank: 2)
!1212 = !DILocation(line: 459, column: 9, scope: !1213, atomGroup: 17, atomRank: 2)
!1213 = distinct !DILexicalBlock(scope: !1107, file: !5, line: 459, column: 9)
!1214 = !DILocation(line: 459, column: 9, scope: !1213, atomGroup: 17, atomRank: 1)
!1215 = !DILocation(line: 460, column: 18, scope: !1216, atomGroup: 18, atomRank: 1)
!1216 = distinct !DILexicalBlock(scope: !1213, file: !5, line: 459, column: 18)
!1217 = distinct !DIAssignID()
!1218 = !DILocation(line: 461, column: 18, scope: !1216, atomGroup: 19, atomRank: 1)
!1219 = distinct !DIAssignID()
!1220 = !DILocation(line: 462, column: 18, scope: !1216, atomGroup: 20, atomRank: 1)
!1221 = distinct !DIAssignID()
!1222 = !DILocation(line: 463, column: 18, scope: !1216, atomGroup: 21, atomRank: 1)
!1223 = distinct !DIAssignID()
!1224 = !DILocation(line: 464, column: 5, scope: !1216)
!1225 = !DILocation(line: 465, column: 5, scope: !1107)
!1226 = !DILocation(line: 466, column: 27, scope: !1107, atomGroup: 22, atomRank: 3)
!1227 = !DILocation(line: 466, column: 23, scope: !1107, atomGroup: 22, atomRank: 2)
!1228 = !DILocation(line: 466, column: 8, scope: !1107)
!1229 = !DILocation(line: 466, column: 21, scope: !1107, atomGroup: 22, atomRank: 1)
!1230 = !DILocation(line: 467, column: 27, scope: !1107)
!1231 = !DILocation(line: 467, column: 27, scope: !1107, atomGroup: 23, atomRank: 3)
!1232 = !DILocation(line: 467, column: 23, scope: !1107, atomGroup: 23, atomRank: 2)
!1233 = !DILocation(line: 467, column: 19, scope: !1107)
!1234 = !DILocation(line: 467, column: 21, scope: !1107, atomGroup: 23, atomRank: 1)
!1235 = !DILocation(line: 468, column: 27, scope: !1107)
!1236 = !DILocation(line: 468, column: 27, scope: !1107, atomGroup: 24, atomRank: 3)
!1237 = !DILocation(line: 468, column: 23, scope: !1107, atomGroup: 24, atomRank: 2)
!1238 = !DILocation(line: 468, column: 19, scope: !1107)
!1239 = !DILocation(line: 468, column: 21, scope: !1107, atomGroup: 24, atomRank: 1)
!1240 = !DILocation(line: 469, column: 27, scope: !1107)
!1241 = !DILocation(line: 469, column: 27, scope: !1107, atomGroup: 25, atomRank: 3)
!1242 = !DILocation(line: 469, column: 23, scope: !1107, atomGroup: 25, atomRank: 2)
!1243 = !DILocation(line: 469, column: 19, scope: !1107)
!1244 = !DILocation(line: 469, column: 21, scope: !1107, atomGroup: 25, atomRank: 1)
!1245 = !DILocation(line: 470, column: 30, scope: !1107)
!1246 = !DILocation(line: 470, column: 30, scope: !1107, atomGroup: 26, atomRank: 2)
!1247 = !DILocation(line: 470, column: 19, scope: !1107)
!1248 = !DILocation(line: 470, column: 21, scope: !1107, atomGroup: 26, atomRank: 1)
!1249 = !DILocation(line: 471, column: 5, scope: !1107)
!1250 = !DILocation(line: 471, column: 21, scope: !1107, atomGroup: 27, atomRank: 1)
!1251 = !DILocation(line: 472, column: 19, scope: !1107)
!1252 = !DILocation(line: 472, column: 21, scope: !1107, atomGroup: 28, atomRank: 1)
!1253 = !DILocation(line: 473, column: 19, scope: !1107)
!1254 = !DILocation(line: 473, column: 21, scope: !1107, atomGroup: 29, atomRank: 1)
!1255 = !DILocation(line: 474, column: 19, scope: !1107)
!1256 = !DILocation(line: 474, column: 21, scope: !1107, atomGroup: 30, atomRank: 1)
!1257 = !DILocation(line: 475, column: 23, scope: !1107)
!1258 = !DILocation(line: 475, column: 30, scope: !1107)
!1259 = !DILocation(line: 475, column: 30, scope: !1107, atomGroup: 31, atomRank: 2)
!1260 = !DILocation(line: 475, column: 19, scope: !1107)
!1261 = !DILocation(line: 475, column: 21, scope: !1107, atomGroup: 31, atomRank: 1)
!1262 = !DILocation(line: 476, column: 5, scope: !1107)
!1263 = !DILocation(line: 476, column: 21, scope: !1107, atomGroup: 32, atomRank: 1)
!1264 = !DILocation(line: 477, column: 19, scope: !1107)
!1265 = !DILocation(line: 477, column: 21, scope: !1107, atomGroup: 33, atomRank: 1)
!1266 = !DILocation(line: 478, column: 19, scope: !1107)
!1267 = !DILocation(line: 478, column: 21, scope: !1107, atomGroup: 34, atomRank: 1)
!1268 = !DILocation(line: 479, column: 19, scope: !1107)
!1269 = !DILocation(line: 479, column: 21, scope: !1107, atomGroup: 35, atomRank: 1)
!1270 = !DILocation(line: 480, column: 23, scope: !1107)
!1271 = !DILocation(line: 480, column: 30, scope: !1107)
!1272 = !DILocation(line: 480, column: 30, scope: !1107, atomGroup: 36, atomRank: 2)
!1273 = !DILocation(line: 480, column: 19, scope: !1107)
!1274 = !DILocation(line: 480, column: 21, scope: !1107, atomGroup: 36, atomRank: 1)
!1275 = !DILocation(line: 481, column: 5, scope: !1107)
!1276 = !DILocation(line: 481, column: 21, scope: !1107, atomGroup: 37, atomRank: 1)
!1277 = !DILocation(line: 482, column: 19, scope: !1107)
!1278 = !DILocation(line: 482, column: 21, scope: !1107, atomGroup: 38, atomRank: 1)
!1279 = !DILocation(line: 483, column: 19, scope: !1107)
!1280 = !DILocation(line: 483, column: 21, scope: !1107, atomGroup: 39, atomRank: 1)
!1281 = !DILocation(line: 484, column: 19, scope: !1107)
!1282 = !DILocation(line: 484, column: 21, scope: !1107, atomGroup: 40, atomRank: 1)
!1283 = !DILocation(line: 485, column: 23, scope: !1107)
!1284 = !DILocation(line: 485, column: 30, scope: !1107)
!1285 = !DILocation(line: 485, column: 30, scope: !1107, atomGroup: 41, atomRank: 2)
!1286 = !DILocation(line: 485, column: 19, scope: !1107)
!1287 = !DILocation(line: 485, column: 21, scope: !1107, atomGroup: 41, atomRank: 1)
!1288 = !DILocation(line: 486, column: 27, scope: !1107, atomGroup: 42, atomRank: 2)
!1289 = !DILocation(line: 486, column: 13, scope: !1107)
!1290 = !DILocation(line: 486, column: 18, scope: !1107, atomGroup: 42, atomRank: 1)
!1291 = !DILocation(line: 487, column: 27, scope: !1107)
!1292 = !DILocation(line: 487, column: 27, scope: !1107, atomGroup: 43, atomRank: 2)
!1293 = !DILocation(line: 487, column: 16, scope: !1107)
!1294 = !DILocation(line: 487, column: 18, scope: !1107, atomGroup: 43, atomRank: 1)
!1295 = !DILocation(line: 488, column: 27, scope: !1107, atomGroup: 44, atomRank: 2)
!1296 = !DILocation(line: 488, column: 13, scope: !1107)
!1297 = !DILocation(line: 488, column: 18, scope: !1107, atomGroup: 44, atomRank: 1)
!1298 = !DILocation(line: 489, column: 27, scope: !1107)
!1299 = !DILocation(line: 489, column: 27, scope: !1107, atomGroup: 45, atomRank: 2)
!1300 = !DILocation(line: 489, column: 16, scope: !1107)
!1301 = !DILocation(line: 489, column: 18, scope: !1107, atomGroup: 45, atomRank: 1)
!1302 = !DILocation(line: 490, column: 27, scope: !1107, atomGroup: 46, atomRank: 2)
!1303 = !DILocation(line: 490, column: 13, scope: !1107)
!1304 = !DILocation(line: 490, column: 18, scope: !1107, atomGroup: 46, atomRank: 1)
!1305 = !DILocation(line: 491, column: 27, scope: !1107)
!1306 = !DILocation(line: 491, column: 27, scope: !1107, atomGroup: 47, atomRank: 2)
!1307 = !DILocation(line: 491, column: 16, scope: !1107)
!1308 = !DILocation(line: 491, column: 18, scope: !1107, atomGroup: 47, atomRank: 1)
!1309 = !DILocation(line: 492, column: 27, scope: !1107, atomGroup: 48, atomRank: 2)
!1310 = !DILocation(line: 492, column: 13, scope: !1107)
!1311 = !DILocation(line: 492, column: 18, scope: !1107, atomGroup: 48, atomRank: 1)
!1312 = !DILocation(line: 493, column: 27, scope: !1107)
!1313 = !DILocation(line: 493, column: 27, scope: !1107, atomGroup: 49, atomRank: 2)
!1314 = !DILocation(line: 493, column: 16, scope: !1107)
!1315 = !DILocation(line: 493, column: 18, scope: !1107, atomGroup: 49, atomRank: 1)
!1316 = !DILocation(line: 494, column: 28, scope: !1107)
!1317 = !DILocation(line: 494, column: 13, scope: !1107)
!1318 = !DILocation(line: 494, column: 19, scope: !1107)
!1319 = !DILocation(line: 494, column: 19, scope: !1107, atomGroup: 50, atomRank: 2)
!1320 = !DILocation(line: 494, column: 19, scope: !1107, atomGroup: 50, atomRank: 1)
!1321 = !DILocation(line: 495, column: 28, scope: !1107)
!1322 = !DILocation(line: 495, column: 19, scope: !1107)
!1323 = !DILocation(line: 495, column: 19, scope: !1107, atomGroup: 51, atomRank: 2)
!1324 = !DILocation(line: 495, column: 19, scope: !1107, atomGroup: 51, atomRank: 1)
!1325 = !DILocation(line: 496, column: 28, scope: !1107)
!1326 = !DILocation(line: 496, column: 19, scope: !1107)
!1327 = !DILocation(line: 496, column: 19, scope: !1107, atomGroup: 52, atomRank: 2)
!1328 = !DILocation(line: 497, column: 19, scope: !1107, atomGroup: 53, atomRank: 2)
!1329 = !DILocation(line: 497, column: 19, scope: !1107, atomGroup: 53, atomRank: 1)
!1330 = !DILocation(line: 498, column: 28, scope: !1107)
!1331 = !DILocation(line: 498, column: 13, scope: !1107)
!1332 = !DILocation(line: 498, column: 19, scope: !1107)
!1333 = !DILocation(line: 498, column: 19, scope: !1107, atomGroup: 54, atomRank: 2)
!1334 = !DILocation(line: 498, column: 19, scope: !1107, atomGroup: 54, atomRank: 1)
!1335 = !DILocation(line: 499, column: 28, scope: !1107)
!1336 = !DILocation(line: 499, column: 19, scope: !1107)
!1337 = !DILocation(line: 499, column: 19, scope: !1107, atomGroup: 55, atomRank: 2)
!1338 = !DILocation(line: 499, column: 19, scope: !1107, atomGroup: 55, atomRank: 1)
!1339 = !DILocation(line: 500, column: 28, scope: !1107)
!1340 = !DILocation(line: 500, column: 19, scope: !1107)
!1341 = !DILocation(line: 500, column: 19, scope: !1107, atomGroup: 56, atomRank: 2)
!1342 = !DILocation(line: 501, column: 19, scope: !1107, atomGroup: 57, atomRank: 2)
!1343 = !DILocation(line: 501, column: 19, scope: !1107, atomGroup: 57, atomRank: 1)
!1344 = !DILocation(line: 502, column: 28, scope: !1107)
!1345 = !DILocation(line: 502, column: 13, scope: !1107)
!1346 = !DILocation(line: 502, column: 19, scope: !1107)
!1347 = !DILocation(line: 502, column: 19, scope: !1107, atomGroup: 58, atomRank: 2)
!1348 = !DILocation(line: 502, column: 19, scope: !1107, atomGroup: 58, atomRank: 1)
!1349 = !DILocation(line: 503, column: 28, scope: !1107)
!1350 = !DILocation(line: 503, column: 19, scope: !1107)
!1351 = !DILocation(line: 503, column: 19, scope: !1107, atomGroup: 59, atomRank: 2)
!1352 = !DILocation(line: 503, column: 19, scope: !1107, atomGroup: 59, atomRank: 1)
!1353 = !DILocation(line: 504, column: 28, scope: !1107)
!1354 = !DILocation(line: 504, column: 19, scope: !1107)
!1355 = !DILocation(line: 504, column: 19, scope: !1107, atomGroup: 60, atomRank: 2)
!1356 = !DILocation(line: 505, column: 19, scope: !1107, atomGroup: 61, atomRank: 2)
!1357 = !DILocation(line: 505, column: 19, scope: !1107, atomGroup: 61, atomRank: 1)
!1358 = !DILocation(line: 506, column: 28, scope: !1107)
!1359 = !DILocation(line: 506, column: 13, scope: !1107)
!1360 = !DILocation(line: 506, column: 19, scope: !1107)
!1361 = !DILocation(line: 506, column: 19, scope: !1107, atomGroup: 62, atomRank: 2)
!1362 = !DILocation(line: 506, column: 19, scope: !1107, atomGroup: 62, atomRank: 1)
!1363 = !DILocation(line: 507, column: 28, scope: !1107)
!1364 = !DILocation(line: 507, column: 19, scope: !1107)
!1365 = !DILocation(line: 507, column: 19, scope: !1107, atomGroup: 63, atomRank: 2)
!1366 = !DILocation(line: 507, column: 19, scope: !1107, atomGroup: 63, atomRank: 1)
!1367 = !DILocation(line: 508, column: 28, scope: !1107)
!1368 = !DILocation(line: 508, column: 19, scope: !1107)
!1369 = !DILocation(line: 508, column: 19, scope: !1107, atomGroup: 64, atomRank: 2)
!1370 = !DILocation(line: 509, column: 19, scope: !1107, atomGroup: 65, atomRank: 2)
!1371 = !DILocation(line: 509, column: 19, scope: !1107, atomGroup: 65, atomRank: 1)
!1372 = !DILocation(line: 510, column: 41, scope: !1107)
!1373 = !DILocation(line: 510, column: 64, scope: !1107)
!1374 = !DILocation(line: 510, column: 52, scope: !1107)
!1375 = !DILocation(line: 510, column: 17, scope: !1107)
!1376 = !DILocation(line: 510, column: 16, scope: !1107, atomGroup: 66, atomRank: 2)
!1377 = !DILocation(line: 510, column: 8, scope: !1107)
!1378 = !DILocation(line: 510, column: 13, scope: !1107, atomGroup: 66, atomRank: 1)
!1379 = !DILocation(line: 512, column: 11, scope: !1380, atomGroup: 68, atomRank: 1)
!1380 = distinct !DILexicalBlock(scope: !1107, file: !5, line: 512, column: 9)
!1381 = !DILocation(line: 515, column: 11, scope: !1382, atomGroup: 70, atomRank: 2)
!1382 = distinct !DILexicalBlock(scope: !1107, file: !5, line: 515, column: 9)
!1383 = !DILocation(line: 515, column: 11, scope: !1382, atomGroup: 70, atomRank: 1)
!1384 = !DILocation(line: 516, column: 14, scope: !1385)
!1385 = distinct !DILexicalBlock(scope: !1382, file: !5, line: 515, column: 16)
!1386 = !DILocation(line: 517, column: 5, scope: !1385)
!1387 = !DILocation(line: 517, column: 18, scope: !1388, atomGroup: 72, atomRank: 2)
!1388 = distinct !DILexicalBlock(scope: !1382, file: !5, line: 517, column: 16)
!1389 = !DILocation(line: 0, scope: !1388)
!1390 = !DILocation(line: 517, column: 18, scope: !1388, atomGroup: 72, atomRank: 1)
!1391 = !DILocation(line: 518, column: 14, scope: !1392)
!1392 = distinct !DILexicalBlock(scope: !1388, file: !5, line: 517, column: 29)
!1393 = !DILocation(line: 519, column: 5, scope: !1392)
!1394 = !DILocation(line: 520, column: 14, scope: !1395)
!1395 = distinct !DILexicalBlock(scope: !1388, file: !5, line: 519, column: 12)
!1396 = !DILocation(line: 0, scope: !1382)
!1397 = !DILocation(line: 522, column: 8, scope: !1107)
!1398 = !DILocation(line: 522, column: 14, scope: !1107)
!1399 = !DILocation(line: 522, column: 19, scope: !1107, atomGroup: 75, atomRank: 1)
!1400 = !DILocation(line: 523, column: 13, scope: !1107, atomGroup: 76, atomRank: 1)
!1401 = !DILocation(line: 524, column: 1, scope: !1107)
!1402 = !DILocation(line: 524, column: 1, scope: !1107, atomGroup: 77, atomRank: 1)
!1403 = !DISubprogram(name: "Vu0Cur_ProjectPointsStq", scope: !5, file: !5, line: 141, type: !1404, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1404 = !DISubroutineType(types: !1405)
!1405 = !{!128, !1406, !948, !948, !948, !128}
!1406 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1131, size: 64)
!1407 = !DISubprogram(name: "Vec4_ToInt", scope: !5, file: !5, line: 126, type: !1408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1408 = !DISubroutineType(types: !1409)
!1409 = !{null, !1406, !948}
!1410 = distinct !DISubprogram(name: "EftPart10_DrawQuadClipped", scope: !5, file: !5, line: 527, type: !1108, scopeLine: 528, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1411, keyInstructions: true)
!1411 = !{!1412, !1413, !1414, !1415, !1416, !1417, !1418, !1419, !1420, !1421, !1422}
!1412 = !DILocalVariable(name: "corner", arg: 1, scope: !1410, file: !5, line: 527, type: !948)
!1413 = !DILocalVariable(name: "uv0", arg: 2, scope: !1410, file: !5, line: 527, type: !1110)
!1414 = !DILocalVariable(name: "uv1", arg: 3, scope: !1410, file: !5, line: 527, type: !1110)
!1415 = !DILocalVariable(name: "color", arg: 4, scope: !1410, file: !5, line: 527, type: !1110)
!1416 = !DILocalVariable(name: "layer", arg: 5, scope: !1410, file: !5, line: 527, type: !128)
!1417 = !DILocalVariable(name: "texIdx", arg: 6, scope: !1410, file: !5, line: 527, type: !128)
!1418 = !DILocalVariable(name: "noDepth", arg: 7, scope: !1410, file: !5, line: 528, type: !128)
!1419 = !DILocalVariable(name: "tex", arg: 8, scope: !1410, file: !5, line: 528, type: !1117)
!1420 = !DILocalVariable(name: "c", scope: !1410, file: !5, line: 529, type: !141)
!1421 = !DILocalVariable(name: "uv", scope: !1410, file: !5, line: 530, type: !141)
!1422 = !DILocalVariable(name: "v", scope: !1410, file: !5, line: 531, type: !1423)
!1423 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1424, size: 3456, elements: !1430)
!1424 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXVert", file: !5, line: 40, baseType: !1425)
!1425 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXVert", file: !5, line: 36, size: 384, elements: !1426)
!1426 = !{!1427, !1428, !1429}
!1427 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1425, file: !5, line: 37, baseType: !57, size: 128)
!1428 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !1425, file: !5, line: 38, baseType: !57, size: 128, offset: 128)
!1429 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1425, file: !5, line: 39, baseType: !57, size: 128, offset: 256)
!1430 = !{!1431}
!1431 = !DISubrange(count: 9)
!1432 = distinct !DIAssignID()
!1433 = !DILocation(line: 0, scope: !1410)
!1434 = distinct !DIAssignID()
!1435 = distinct !DIAssignID()
!1436 = !DILocation(line: 529, column: 5, scope: !1410)
!1437 = !DILocation(line: 530, column: 5, scope: !1410)
!1438 = !DILocation(line: 531, column: 5, scope: !1410)
!1439 = !DILocation(line: 533, column: 26, scope: !1410)
!1440 = !DILocation(line: 533, column: 33, scope: !1410)
!1441 = !DILocation(line: 533, column: 5, scope: !1410)
!1442 = !DILocation(line: 534, column: 15, scope: !1410)
!1443 = !DILocation(line: 534, column: 26, scope: !1410)
!1444 = !DILocation(line: 534, column: 33, scope: !1410)
!1445 = !DILocation(line: 534, column: 5, scope: !1410)
!1446 = !DILocation(line: 535, column: 15, scope: !1410)
!1447 = !DILocation(line: 535, column: 26, scope: !1410)
!1448 = !DILocation(line: 535, column: 33, scope: !1410)
!1449 = !DILocation(line: 535, column: 5, scope: !1410)
!1450 = !DILocation(line: 536, column: 15, scope: !1410)
!1451 = !DILocation(line: 536, column: 26, scope: !1410)
!1452 = !DILocation(line: 536, column: 33, scope: !1410)
!1453 = !DILocation(line: 536, column: 5, scope: !1410)
!1454 = !DILocation(line: 537, column: 5, scope: !1410)
!1455 = !DILocation(line: 538, column: 16, scope: !1410)
!1456 = !DILocation(line: 538, column: 23, scope: !1410)
!1457 = !DILocation(line: 538, column: 5, scope: !1410)
!1458 = !DILocation(line: 539, column: 16, scope: !1410)
!1459 = !DILocation(line: 539, column: 23, scope: !1410)
!1460 = !DILocation(line: 539, column: 5, scope: !1410)
!1461 = !DILocation(line: 540, column: 16, scope: !1410)
!1462 = !DILocation(line: 540, column: 23, scope: !1410)
!1463 = !DILocation(line: 540, column: 5, scope: !1410)
!1464 = !DILocation(line: 541, column: 5, scope: !1410)
!1465 = !DILocation(line: 542, column: 18, scope: !1410)
!1466 = !DILocation(line: 542, column: 5, scope: !1410)
!1467 = !DILocation(line: 543, column: 18, scope: !1410)
!1468 = !DILocation(line: 543, column: 5, scope: !1410)
!1469 = !DILocation(line: 544, column: 82, scope: !1410)
!1470 = !DILocation(line: 544, column: 105, scope: !1410)
!1471 = !DILocation(line: 544, column: 93, scope: !1410)
!1472 = !DILocation(line: 544, column: 58, scope: !1410)
!1473 = !DILocation(line: 544, column: 57, scope: !1410)
!1474 = !DILocation(line: 544, column: 5, scope: !1410)
!1475 = !DILocation(line: 545, column: 5, scope: !1410)
!1476 = !DILocation(line: 546, column: 5, scope: !1410)
!1477 = !DILocation(line: 547, column: 5, scope: !1410)
!1478 = !DILocation(line: 548, column: 57, scope: !1410)
!1479 = !DILocation(line: 548, column: 5, scope: !1410)
!1480 = !DILocation(line: 549, column: 1, scope: !1410)
!1481 = !DILocation(line: 549, column: 1, scope: !1410, atomGroup: 1, atomRank: 1)
!1482 = !DISubprogram(name: "ClipVtx_Set", scope: !5, file: !5, line: 142, type: !1483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1483 = !DISubroutineType(types: !1484)
!1484 = !{null, !1485, !948, !948, !948}
!1485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1424, size: 64)
!1486 = !DISubprogram(name: "EftGfx_DrawPolyScaledZ", scope: !5, file: !5, line: 145, type: !1487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1487 = !DISubroutineType(types: !1488)
!1488 = !{null, !1485, !128, !128, !128, !128, !128, !17, !37}
!1489 = distinct !DISubprogram(name: "EftPart10_DrawBillboardClipped", scope: !5, file: !5, line: 554, type: !1490, scopeLine: 555, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1492, keyInstructions: true)
!1490 = !DISubroutineType(types: !1491)
!1491 = !{null, !948, !37, !37, !948, !948, !37, !37, !37, !37, !37, !128, !128, !17, !37}
!1492 = !{!1493, !1494, !1495, !1496, !1497, !1498, !1499, !1500, !1501, !1502, !1503, !1504, !1505, !1506, !1507, !1508, !1515, !1516, !1517, !1518, !1519, !1520}
!1493 = !DILocalVariable(name: "pos", arg: 1, scope: !1489, file: !5, line: 554, type: !948)
!1494 = !DILocalVariable(name: "w", arg: 2, scope: !1489, file: !5, line: 554, type: !37)
!1495 = !DILocalVariable(name: "h", arg: 3, scope: !1489, file: !5, line: 554, type: !37)
!1496 = !DILocalVariable(name: "color", arg: 4, scope: !1489, file: !5, line: 554, type: !948)
!1497 = !DILocalVariable(name: "scale", arg: 5, scope: !1489, file: !5, line: 554, type: !948)
!1498 = !DILocalVariable(name: "u0", arg: 6, scope: !1489, file: !5, line: 554, type: !37)
!1499 = !DILocalVariable(name: "v0", arg: 7, scope: !1489, file: !5, line: 554, type: !37)
!1500 = !DILocalVariable(name: "u1", arg: 8, scope: !1489, file: !5, line: 554, type: !37)
!1501 = !DILocalVariable(name: "v1", arg: 9, scope: !1489, file: !5, line: 555, type: !37)
!1502 = !DILocalVariable(name: "rot", arg: 10, scope: !1489, file: !5, line: 555, type: !37)
!1503 = !DILocalVariable(name: "layer", arg: 11, scope: !1489, file: !5, line: 555, type: !128)
!1504 = !DILocalVariable(name: "noDepth", arg: 12, scope: !1489, file: !5, line: 555, type: !128)
!1505 = !DILocalVariable(name: "tex0", arg: 13, scope: !1489, file: !5, line: 555, type: !17)
!1506 = !DILocalVariable(name: "zScale", arg: 14, scope: !1489, file: !5, line: 555, type: !37)
!1507 = !DILocalVariable(name: "v", scope: !1489, file: !5, line: 556, type: !1423)
!1508 = !DILocalVariable(name: "m", scope: !1489, file: !5, line: 557, type: !1509)
!1509 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !58, line: 27, baseType: !1510)
!1510 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !58, line: 25, size: 512, elements: !1511)
!1511 = !{!1512}
!1512 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !1510, file: !58, line: 26, baseType: !1513, size: 512)
!1513 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 512, elements: !1514)
!1514 = !{!54, !54}
!1515 = !DILocalVariable(name: "inv", scope: !1489, file: !5, line: 558, type: !1509)
!1516 = !DILocalVariable(name: "c", scope: !1489, file: !5, line: 559, type: !141)
!1517 = !DILocalVariable(name: "uv", scope: !1489, file: !5, line: 560, type: !141)
!1518 = !DILocalVariable(name: "scr", scope: !1489, file: !5, line: 561, type: !1131)
!1519 = !DILocalVariable(name: "i", scope: !1489, file: !5, line: 562, type: !128)
!1520 = !DILocalVariable(name: "z", scope: !1489, file: !5, line: 563, type: !128)
!1521 = distinct !DIAssignID()
!1522 = !DILocation(line: 0, scope: !1489)
!1523 = distinct !DIAssignID()
!1524 = distinct !DIAssignID()
!1525 = distinct !DIAssignID()
!1526 = distinct !DIAssignID()
!1527 = distinct !DIAssignID()
!1528 = !DILocation(line: 556, column: 5, scope: !1489)
!1529 = !DILocation(line: 557, column: 5, scope: !1489)
!1530 = !DILocation(line: 558, column: 5, scope: !1489)
!1531 = !DILocation(line: 559, column: 5, scope: !1489)
!1532 = !DILocation(line: 560, column: 5, scope: !1489)
!1533 = !DILocation(line: 561, column: 5, scope: !1489)
!1534 = !DILocation(line: 565, column: 21, scope: !1489)
!1535 = !DILocation(line: 565, column: 25, scope: !1489)
!1536 = !DILocation(line: 565, column: 5, scope: !1489)
!1537 = !DILocation(line: 566, column: 15, scope: !1489)
!1538 = !DILocation(line: 566, column: 5, scope: !1489)
!1539 = !DILocation(line: 567, column: 15, scope: !1489)
!1540 = !DILocation(line: 567, column: 5, scope: !1489)
!1541 = !DILocation(line: 568, column: 15, scope: !1489)
!1542 = !DILocation(line: 568, column: 5, scope: !1489)
!1543 = !DILocation(line: 569, column: 24, scope: !1489)
!1544 = !DILocation(line: 569, column: 39, scope: !1489)
!1545 = !DILocation(line: 569, column: 23, scope: !1489)
!1546 = !DILocation(line: 569, column: 5, scope: !1489)
!1547 = !DILocation(line: 570, column: 5, scope: !1489)
!1548 = !DILocation(line: 571, column: 26, scope: !1489)
!1549 = !DILocation(line: 571, column: 39, scope: !1489)
!1550 = !DILocation(line: 571, column: 25, scope: !1489)
!1551 = !DILocation(line: 571, column: 5, scope: !1489)
!1552 = !DILocation(line: 572, column: 5, scope: !1489)
!1553 = !DILocation(line: 572, column: 17, scope: !1489, atomGroup: 1, atomRank: 1)
!1554 = distinct !DIAssignID()
!1555 = !DILocation(line: 573, column: 5, scope: !1489)
!1556 = !DILocation(line: 573, column: 17, scope: !1489, atomGroup: 2, atomRank: 1)
!1557 = distinct !DIAssignID()
!1558 = !DILocation(line: 574, column: 5, scope: !1489)
!1559 = !DILocation(line: 574, column: 17, scope: !1489, atomGroup: 3, atomRank: 1)
!1560 = distinct !DIAssignID()
!1561 = !DILocation(line: 575, column: 5, scope: !1489)
!1562 = !DILocation(line: 577, column: 9, scope: !1563)
!1563 = distinct !DILexicalBlock(scope: !1564, file: !5, line: 576, column: 29)
!1564 = distinct !DILexicalBlock(scope: !1489, file: !5, line: 576, column: 5)
!1565 = !DILocation(line: 578, column: 9, scope: !1563)
!1566 = !DILocation(line: 579, column: 14, scope: !1563)
!1567 = !DILocation(line: 579, column: 16, scope: !1563, atomGroup: 7, atomRank: 1)
!1568 = !DILocation(line: 579, column: 16, scope: !1563, atomGroup: 104, atomRank: 1)
!1569 = !DILocation(line: 579, column: 16, scope: !1563, atomGroup: 108, atomRank: 1)
!1570 = !DILocation(line: 579, column: 16, scope: !1563, atomGroup: 112, atomRank: 1)
!1571 = !DILocation(line: 581, column: 5, scope: !1489)
!1572 = !DILocation(line: 582, column: 13, scope: !1489)
!1573 = !DILocation(line: 583, column: 15, scope: !1574, atomGroup: 11, atomRank: 2)
!1574 = distinct !DILexicalBlock(scope: !1489, file: !5, line: 583, column: 9)
!1575 = !DILocation(line: 583, column: 15, scope: !1574, atomGroup: 11, atomRank: 1)
!1576 = !DILocation(line: 582, column: 15, scope: !1489, atomGroup: 10, atomRank: 2)
!1577 = !DILocation(line: 584, column: 9, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1574, file: !5, line: 583, column: 21)
!1579 = !DILocation(line: 585, column: 19, scope: !1578)
!1580 = !DILocation(line: 585, column: 9, scope: !1578)
!1581 = !DILocation(line: 586, column: 19, scope: !1578)
!1582 = !DILocation(line: 586, column: 9, scope: !1578)
!1583 = !DILocation(line: 587, column: 19, scope: !1578)
!1584 = !DILocation(line: 587, column: 9, scope: !1578)
!1585 = !DILocation(line: 589, column: 13, scope: !1586)
!1586 = distinct !DILexicalBlock(scope: !1587, file: !5, line: 588, column: 33)
!1587 = distinct !DILexicalBlock(scope: !1578, file: !5, line: 588, column: 9)
!1588 = !DILocation(line: 590, column: 13, scope: !1586)
!1589 = !DILocation(line: 591, column: 13, scope: !1586)
!1590 = !DILocation(line: 592, column: 13, scope: !1586)
!1591 = !DILocation(line: 595, column: 1, scope: !1489)
!1592 = !DILocation(line: 595, column: 1, scope: !1489, atomGroup: 17, atomRank: 1)
!1593 = !DISubprogram(name: "Mtx_Translate", scope: !5, file: !5, line: 127, type: !1594, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1594 = !DISubroutineType(types: !1595)
!1595 = !{null, !1596, !1596, !948}
!1596 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1509, size: 64)
!1597 = !DISubprogram(name: "Mtx_RotateZ", scope: !5, file: !5, line: 130, type: !1598, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1598 = !DISubroutineType(types: !1599)
!1599 = !{null, !1596, !1596, !37}
!1600 = !DISubprogram(name: "Mtx_InverseRT", scope: !5, file: !5, line: 129, type: !1601, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1601 = !DISubroutineType(types: !1602)
!1602 = !{null, !1596, !1596}
!1603 = !DISubprogram(name: "Mtx_Mul", scope: !5, file: !5, line: 128, type: !1604, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1604 = !DISubroutineType(types: !1605)
!1605 = !{null, !1596, !1596, !1596}
!1606 = !DISubprogram(name: "Mtx_MulVec4", scope: !5, file: !5, line: 123, type: !1607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1607 = !DISubroutineType(types: !1608)
!1608 = !{null, !948, !1596, !948}
!1609 = !DISubprogram(name: "Vec3_Add", scope: !5, file: !5, line: 118, type: !980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1610 = !DISubprogram(name: "Vu0Cur_ProjectPoint", scope: !5, file: !5, line: 140, type: !1611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1611 = !DISubroutineType(types: !1612)
!1612 = !{!128, !1406, !948}
!1613 = !DISubprogram(name: "EftGfx_DrawPolyFixedZ", scope: !5, file: !5, line: 144, type: !1614, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1614 = !DISubroutineType(types: !1615)
!1615 = !{null, !1485, !128, !128, !128, !128, !128, !17, !128}
!1616 = distinct !DISubprogram(name: "EftPart10_DrawBillboard", scope: !5, file: !5, line: 602, type: !1617, scopeLine: 603, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1619, keyInstructions: true)
!1617 = !DISubroutineType(types: !1618)
!1618 = !{null, !948, !948, !37, !128, !128, !37, !37, !37, !128, !37, !37, !128, !17, !37}
!1619 = !{!1620, !1621, !1622, !1623, !1624, !1625, !1626, !1627, !1628, !1629, !1630, !1631, !1632, !1633, !1634, !1635, !1636, !1637, !1638, !1639, !1640, !1641, !1642, !1643, !1644, !1645, !1646, !1647, !1648, !1649, !1650, !1651, !1652, !1653, !1654, !1655, !1656, !1657, !1658, !1659, !1660, !1661, !1662, !1663, !1664, !1665, !1666, !1668, !1669, !1670, !1671}
!1620 = !DILocalVariable(name: "pos", arg: 1, scope: !1616, file: !5, line: 602, type: !948)
!1621 = !DILocalVariable(name: "color", arg: 2, scope: !1616, file: !5, line: 602, type: !948)
!1622 = !DILocalVariable(name: "w", arg: 3, scope: !1616, file: !5, line: 602, type: !37)
!1623 = !DILocalVariable(name: "offX", arg: 4, scope: !1616, file: !5, line: 602, type: !128)
!1624 = !DILocalVariable(name: "offY", arg: 5, scope: !1616, file: !5, line: 602, type: !128)
!1625 = !DILocalVariable(name: "h", arg: 6, scope: !1616, file: !5, line: 602, type: !37)
!1626 = !DILocalVariable(name: "u0", arg: 7, scope: !1616, file: !5, line: 602, type: !37)
!1627 = !DILocalVariable(name: "v0", arg: 8, scope: !1616, file: !5, line: 602, type: !37)
!1628 = !DILocalVariable(name: "layer", arg: 9, scope: !1616, file: !5, line: 602, type: !128)
!1629 = !DILocalVariable(name: "u1", arg: 10, scope: !1616, file: !5, line: 603, type: !37)
!1630 = !DILocalVariable(name: "v1", arg: 11, scope: !1616, file: !5, line: 603, type: !37)
!1631 = !DILocalVariable(name: "noDepth", arg: 12, scope: !1616, file: !5, line: 603, type: !128)
!1632 = !DILocalVariable(name: "tex0", arg: 13, scope: !1616, file: !5, line: 603, type: !17)
!1633 = !DILocalVariable(name: "rot", arg: 14, scope: !1616, file: !5, line: 603, type: !37)
!1634 = !DILocalVariable(name: "m", scope: !1616, file: !5, line: 604, type: !1509)
!1635 = !DILocalVariable(name: "aspect", scope: !1616, file: !5, line: 605, type: !57)
!1636 = !DILocalVariable(name: "a", scope: !1616, file: !5, line: 606, type: !57)
!1637 = !DILocalVariable(name: "b", scope: !1616, file: !5, line: 607, type: !57)
!1638 = !DILocalVariable(name: "c", scope: !1616, file: !5, line: 608, type: !57)
!1639 = !DILocalVariable(name: "d", scope: !1616, file: !5, line: 609, type: !57)
!1640 = !DILocalVariable(name: "scr", scope: !1616, file: !5, line: 610, type: !1131)
!1641 = !DILocalVariable(name: "ia", scope: !1616, file: !5, line: 611, type: !1131)
!1642 = !DILocalVariable(name: "ib", scope: !1616, file: !5, line: 612, type: !1131)
!1643 = !DILocalVariable(name: "ic", scope: !1616, file: !5, line: 613, type: !1131)
!1644 = !DILocalVariable(name: "id", scope: !1616, file: !5, line: 614, type: !1131)
!1645 = !DILocalVariable(name: "scale", scope: !1616, file: !5, line: 615, type: !37)
!1646 = !DILocalVariable(name: "sw", scope: !1616, file: !5, line: 616, type: !128)
!1647 = !DILocalVariable(name: "sh", scope: !1616, file: !5, line: 617, type: !128)
!1648 = !DILocalVariable(name: "k", scope: !1616, file: !5, line: 618, type: !128)
!1649 = !DILocalVariable(name: "oy", scope: !1616, file: !5, line: 619, type: !128)
!1650 = !DILocalVariable(name: "z", scope: !1616, file: !5, line: 620, type: !128)
!1651 = !DILocalVariable(name: "zz", scope: !1616, file: !5, line: 621, type: !128)
!1652 = !DILocalVariable(name: "x0", scope: !1616, file: !5, line: 622, type: !128)
!1653 = !DILocalVariable(name: "y0", scope: !1616, file: !5, line: 622, type: !128)
!1654 = !DILocalVariable(name: "x1", scope: !1616, file: !5, line: 622, type: !128)
!1655 = !DILocalVariable(name: "y1", scope: !1616, file: !5, line: 622, type: !128)
!1656 = !DILocalVariable(name: "x2", scope: !1616, file: !5, line: 622, type: !128)
!1657 = !DILocalVariable(name: "y2", scope: !1616, file: !5, line: 622, type: !128)
!1658 = !DILocalVariable(name: "x3", scope: !1616, file: !5, line: 622, type: !128)
!1659 = !DILocalVariable(name: "y3", scope: !1616, file: !5, line: 622, type: !128)
!1660 = !DILocalVariable(name: "abe", scope: !1616, file: !5, line: 623, type: !128)
!1661 = !DILocalVariable(name: "ctx", scope: !1616, file: !5, line: 624, type: !128)
!1662 = !DILocalVariable(name: "l", scope: !1616, file: !5, line: 625, type: !128)
!1663 = !DILocalVariable(name: "alpha", scope: !1616, file: !5, line: 626, type: !9)
!1664 = !DILocalVariable(name: "p", scope: !1616, file: !5, line: 627, type: !81)
!1665 = !DILocalVariable(name: "e", scope: !1616, file: !5, line: 628, type: !1141)
!1666 = !DILocalVariable(name: "__r2l1", scope: !1667, file: !5, line: 631, type: !38)
!1667 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 631, column: 6)
!1668 = !DILocalVariable(name: "__r2l2", scope: !1667, file: !5, line: 631, type: !38)
!1669 = !DILocalVariable(name: "__r2l3", scope: !1667, file: !5, line: 631, type: !38)
!1670 = !DILocalVariable(name: "__r2l4", scope: !1667, file: !5, line: 631, type: !38)
!1671 = !DILocalVariable(name: "__r2l5", scope: !1667, file: !5, line: 631, type: !948)
!1672 = distinct !DIAssignID()
!1673 = !DILocation(line: 0, scope: !1616)
!1674 = distinct !DIAssignID()
!1675 = distinct !DIAssignID()
!1676 = distinct !DIAssignID()
!1677 = distinct !DIAssignID()
!1678 = distinct !DIAssignID()
!1679 = distinct !DIAssignID()
!1680 = distinct !DIAssignID()
!1681 = distinct !DIAssignID()
!1682 = distinct !DIAssignID()
!1683 = distinct !DIAssignID()
!1684 = !DILocation(line: 604, column: 5, scope: !1616)
!1685 = !DILocation(line: 605, column: 5, scope: !1616)
!1686 = !DILocation(line: 606, column: 5, scope: !1616)
!1687 = !DILocation(line: 607, column: 5, scope: !1616)
!1688 = !DILocation(line: 608, column: 5, scope: !1616)
!1689 = !DILocation(line: 609, column: 5, scope: !1616)
!1690 = !DILocation(line: 610, column: 5, scope: !1616)
!1691 = !DILocation(line: 611, column: 5, scope: !1616)
!1692 = !DILocation(line: 612, column: 5, scope: !1616)
!1693 = !DILocation(line: 613, column: 5, scope: !1616)
!1694 = !DILocation(line: 614, column: 5, scope: !1616)
!1695 = !DILocation(line: 615, column: 17, scope: !1616)
!1696 = !DILocation(line: 615, column: 30, scope: !1616)
!1697 = !DILocation(line: 615, column: 30, scope: !1616, atomGroup: 1, atomRank: 2)
!1698 = !DILocation(line: 0, scope: !1667)
!1699 = !DILocation(line: 631, column: 122, scope: !1667)
!1700 = !DILocation(line: 631, column: 120, scope: !1667, atomGroup: 5, atomRank: 2)
!1701 = !DILocation(line: 631, column: 212, scope: !1667)
!1702 = !DILocation(line: 635, column: 10, scope: !1616, atomGroup: 8, atomRank: 2)
!1703 = !DILocation(line: 636, column: 10, scope: !1616)
!1704 = !DILocation(line: 636, column: 12, scope: !1616, atomGroup: 9, atomRank: 1)
!1705 = !DILocation(line: 637, column: 5, scope: !1616)
!1706 = !DILocation(line: 638, column: 11, scope: !1616, atomGroup: 10, atomRank: 2)
!1707 = !DILocation(line: 639, column: 13, scope: !1616)
!1708 = !DILocation(line: 639, column: 15, scope: !1616, atomGroup: 11, atomRank: 2)
!1709 = !DILocation(line: 640, column: 10, scope: !1616, atomGroup: 12, atomRank: 2)
!1710 = !DILocation(line: 641, column: 18, scope: !1616)
!1711 = !DILocation(line: 641, column: 14, scope: !1616)
!1712 = !DILocation(line: 641, column: 11, scope: !1616, atomGroup: 13, atomRank: 2)
!1713 = !DILocation(line: 642, column: 9, scope: !1616, atomGroup: 14, atomRank: 2)
!1714 = !DILocation(line: 643, column: 14, scope: !1616)
!1715 = !DILocation(line: 643, column: 19, scope: !1616, atomGroup: 15, atomRank: 2)
!1716 = !DILocation(line: 644, column: 14, scope: !1616)
!1717 = !DILocation(line: 644, column: 19, scope: !1616, atomGroup: 16, atomRank: 2)
!1718 = !DILocation(line: 655, column: 12, scope: !1719, atomGroup: 23, atomRank: 2)
!1719 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 655, column: 9)
!1720 = !DILocation(line: 655, column: 12, scope: !1719, atomGroup: 23, atomRank: 1)
!1721 = !DILocation(line: 0, scope: !1722)
!1722 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 650, column: 9)
!1723 = !DILocation(line: 650, column: 14, scope: !1722, atomGroup: 20, atomRank: 1)
!1724 = !DILocation(line: 0, scope: !1725)
!1725 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 645, column: 9)
!1726 = !DILocation(line: 645, column: 14, scope: !1725, atomGroup: 17, atomRank: 1)
!1727 = !DILocation(line: 661, column: 23, scope: !1616)
!1728 = !DILocation(line: 661, column: 18, scope: !1616)
!1729 = !DILocation(line: 661, column: 32, scope: !1616)
!1730 = !DILocation(line: 661, column: 29, scope: !1616)
!1731 = !DILocation(line: 661, column: 5, scope: !1616)
!1732 = !DILocation(line: 662, column: 32, scope: !1616)
!1733 = !DILocation(line: 662, column: 29, scope: !1616)
!1734 = !DILocation(line: 662, column: 5, scope: !1616)
!1735 = !DILocation(line: 663, column: 21, scope: !1616)
!1736 = !DILocation(line: 663, column: 18, scope: !1616)
!1737 = !DILocation(line: 663, column: 5, scope: !1616)
!1738 = !DILocation(line: 664, column: 5, scope: !1616)
!1739 = !DILocation(line: 665, column: 22, scope: !1616)
!1740 = !DILocation(line: 665, column: 37, scope: !1616)
!1741 = !DILocation(line: 665, column: 21, scope: !1616)
!1742 = !DILocation(line: 665, column: 5, scope: !1616)
!1743 = !DILocation(line: 666, column: 5, scope: !1616)
!1744 = !DILocation(line: 667, column: 5, scope: !1616)
!1745 = !DILocation(line: 668, column: 5, scope: !1616)
!1746 = !DILocation(line: 669, column: 5, scope: !1616)
!1747 = !DILocation(line: 670, column: 5, scope: !1616)
!1748 = !DILocation(line: 671, column: 5, scope: !1616)
!1749 = !DILocation(line: 672, column: 5, scope: !1616)
!1750 = !DILocation(line: 673, column: 5, scope: !1616)
!1751 = !DILocation(line: 674, column: 5, scope: !1616)
!1752 = !DILocation(line: 675, column: 5, scope: !1616)
!1753 = !DILocation(line: 676, column: 5, scope: !1616)
!1754 = !DILocation(line: 677, column: 5, scope: !1616)
!1755 = !DILocation(line: 678, column: 41, scope: !1756)
!1756 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 678, column: 9)
!1757 = !DILocation(line: 678, column: 48, scope: !1756)
!1758 = !DILocation(line: 678, column: 43, scope: !1756)
!1759 = !DILocation(line: 678, column: 55, scope: !1756)
!1760 = !DILocation(line: 678, column: 62, scope: !1756)
!1761 = !DILocation(line: 678, column: 57, scope: !1756)
!1762 = !DILocation(line: 678, column: 69, scope: !1756)
!1763 = !DILocalVariable(name: "x", arg: 1, scope: !1764, file: !5, line: 1397, type: !128)
!1764 = distinct !DISubprogram(name: "EftPart10_IsCornerOffScreen", scope: !5, file: !5, line: 1397, type: !1765, scopeLine: 1397, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1767, keyInstructions: true)
!1765 = !DISubroutineType(types: !1766)
!1766 = !{!128, !128, !128, !128}
!1767 = !{!1763, !1768, !1769}
!1768 = !DILocalVariable(name: "y", arg: 2, scope: !1764, file: !5, line: 1397, type: !128)
!1769 = !DILocalVariable(name: "z", arg: 3, scope: !1764, file: !5, line: 1397, type: !128)
!1770 = !DILocation(line: 0, scope: !1764, inlinedAt: !1771)
!1771 = distinct !DILocation(line: 678, column: 9, scope: !1756)
!1772 = !DILocation(line: 1398, column: 11, scope: !1773, inlinedAt: !1771, atomGroup: 1, atomRank: 2)
!1773 = distinct !DILexicalBlock(scope: !1764, file: !5, line: 1398, column: 9)
!1774 = !DILocation(line: 1398, column: 11, scope: !1773, inlinedAt: !1771, atomGroup: 1, atomRank: 1)
!1775 = !DILocation(line: 678, column: 9, scope: !1756, atomGroup: 27, atomRank: 1)
!1776 = !DILocation(line: 681, column: 48, scope: !1777)
!1777 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 681, column: 9)
!1778 = !DILocation(line: 681, column: 43, scope: !1777)
!1779 = !DILocation(line: 681, column: 62, scope: !1777)
!1780 = !DILocation(line: 681, column: 57, scope: !1777)
!1781 = !DILocation(line: 0, scope: !1764, inlinedAt: !1782)
!1782 = distinct !DILocation(line: 681, column: 9, scope: !1777)
!1783 = !DILocation(line: 1398, column: 11, scope: !1773, inlinedAt: !1782, atomGroup: 1, atomRank: 1)
!1784 = !DILocation(line: 681, column: 9, scope: !1777, atomGroup: 29, atomRank: 1)
!1785 = !DILocation(line: 684, column: 48, scope: !1786)
!1786 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 684, column: 9)
!1787 = !DILocation(line: 684, column: 43, scope: !1786)
!1788 = !DILocation(line: 684, column: 62, scope: !1786)
!1789 = !DILocation(line: 684, column: 57, scope: !1786)
!1790 = !DILocation(line: 0, scope: !1764, inlinedAt: !1791)
!1791 = distinct !DILocation(line: 684, column: 9, scope: !1786)
!1792 = !DILocation(line: 1398, column: 11, scope: !1773, inlinedAt: !1791, atomGroup: 1, atomRank: 1)
!1793 = !DILocation(line: 684, column: 9, scope: !1786, atomGroup: 31, atomRank: 1)
!1794 = !DILocation(line: 687, column: 48, scope: !1795)
!1795 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 687, column: 9)
!1796 = !DILocation(line: 687, column: 43, scope: !1795)
!1797 = !DILocation(line: 687, column: 62, scope: !1795)
!1798 = !DILocation(line: 687, column: 57, scope: !1795)
!1799 = !DILocation(line: 0, scope: !1764, inlinedAt: !1800)
!1800 = distinct !DILocation(line: 687, column: 9, scope: !1795)
!1801 = !DILocation(line: 1398, column: 11, scope: !1773, inlinedAt: !1800, atomGroup: 1, atomRank: 1)
!1802 = !DILocation(line: 687, column: 9, scope: !1795, atomGroup: 33, atomRank: 1)
!1803 = !DILocation(line: 690, column: 9, scope: !1804, atomGroup: 35, atomRank: 2)
!1804 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 690, column: 9)
!1805 = !DILocation(line: 690, column: 9, scope: !1804, atomGroup: 35, atomRank: 1)
!1806 = !DILocation(line: 691, column: 15, scope: !1807, atomGroup: 36, atomRank: 1)
!1807 = distinct !DILexicalBlock(scope: !1804, file: !5, line: 690, column: 18)
!1808 = distinct !DIAssignID()
!1809 = !DILocation(line: 692, column: 5, scope: !1807)
!1810 = !DILocation(line: 693, column: 15, scope: !1616)
!1811 = !DILocation(line: 702, column: 40, scope: !1616, atomGroup: 46, atomRank: 2)
!1812 = !DILocation(line: 703, column: 40, scope: !1616, atomGroup: 47, atomRank: 2)
!1813 = !DILocation(line: 703, column: 12, scope: !1616, atomGroup: 47, atomRank: 1)
!1814 = !DILocation(line: 704, column: 11, scope: !1815, atomGroup: 48, atomRank: 2)
!1815 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 704, column: 9)
!1816 = !DILocation(line: 704, column: 11, scope: !1815, atomGroup: 48, atomRank: 1)
!1817 = !DILocation(line: 707, column: 17, scope: !1616, atomGroup: 50, atomRank: 3)
!1818 = !DILocation(line: 708, column: 49, scope: !1616, atomGroup: 51, atomRank: 2)
!1819 = !DILocation(line: 708, column: 8, scope: !1616)
!1820 = !DILocation(line: 708, column: 13, scope: !1616, atomGroup: 51, atomRank: 1)
!1821 = !DILocation(line: 709, column: 15, scope: !1616, atomGroup: 52, atomRank: 1)
!1822 = !DILocation(line: 710, column: 8, scope: !1616)
!1823 = !DILocation(line: 710, column: 13, scope: !1616, atomGroup: 53, atomRank: 1)
!1824 = !DILocation(line: 711, column: 8, scope: !1616)
!1825 = !DILocation(line: 711, column: 13, scope: !1616, atomGroup: 54, atomRank: 1)
!1826 = !DILocation(line: 712, column: 8, scope: !1616)
!1827 = !DILocation(line: 712, column: 15, scope: !1616, atomGroup: 55, atomRank: 1)
!1828 = !DILocation(line: 713, column: 30, scope: !1616, atomGroup: 56, atomRank: 2)
!1829 = !DILocation(line: 713, column: 8, scope: !1616)
!1830 = !DILocation(line: 713, column: 13, scope: !1616, atomGroup: 56, atomRank: 1)
!1831 = !DILocation(line: 714, column: 8, scope: !1616)
!1832 = !DILocation(line: 714, column: 13, scope: !1616, atomGroup: 57, atomRank: 1)
!1833 = !DILocation(line: 715, column: 25, scope: !1616, atomGroup: 58, atomRank: 3)
!1834 = !DILocation(line: 715, column: 18, scope: !1616, atomGroup: 58, atomRank: 2)
!1835 = !DILocation(line: 715, column: 8, scope: !1616)
!1836 = !DILocation(line: 715, column: 16, scope: !1616, atomGroup: 58, atomRank: 1)
!1837 = !DILocation(line: 716, column: 25, scope: !1616)
!1838 = !DILocation(line: 716, column: 25, scope: !1616, atomGroup: 59, atomRank: 3)
!1839 = !DILocation(line: 716, column: 18, scope: !1616, atomGroup: 59, atomRank: 2)
!1840 = !DILocation(line: 716, column: 14, scope: !1616)
!1841 = !DILocation(line: 716, column: 16, scope: !1616, atomGroup: 59, atomRank: 1)
!1842 = !DILocation(line: 717, column: 25, scope: !1616)
!1843 = !DILocation(line: 717, column: 25, scope: !1616, atomGroup: 60, atomRank: 3)
!1844 = !DILocation(line: 717, column: 18, scope: !1616, atomGroup: 60, atomRank: 2)
!1845 = !DILocation(line: 717, column: 14, scope: !1616)
!1846 = !DILocation(line: 717, column: 16, scope: !1616, atomGroup: 60, atomRank: 1)
!1847 = !DILocation(line: 718, column: 20, scope: !1616)
!1848 = !DILocation(line: 718, column: 20, scope: !1616, atomGroup: 61, atomRank: 3)
!1849 = !DILocation(line: 718, column: 13, scope: !1616, atomGroup: 61, atomRank: 2)
!1850 = !DILocation(line: 719, column: 8, scope: !1616)
!1851 = !DILocation(line: 720, column: 15, scope: !1616)
!1852 = !DILocation(line: 722, column: 8, scope: !1616)
!1853 = !DILocation(line: 723, column: 15, scope: !1616)
!1854 = !DILocation(line: 724, column: 8, scope: !1616)
!1855 = !DILocation(line: 725, column: 15, scope: !1616)
!1856 = !DILocation(line: 726, column: 8, scope: !1616)
!1857 = !DILocation(line: 727, column: 15, scope: !1616)
!1858 = !DILocation(line: 728, column: 15, scope: !1616)
!1859 = !DILocation(line: 728, column: 15, scope: !1616, atomGroup: 71, atomRank: 2)
!1860 = !DILocation(line: 729, column: 15, scope: !1616, atomGroup: 72, atomRank: 2)
!1861 = !DILocation(line: 730, column: 15, scope: !1616, atomGroup: 73, atomRank: 2)
!1862 = !DILocation(line: 731, column: 15, scope: !1616, atomGroup: 74, atomRank: 2)
!1863 = !DILocation(line: 732, column: 11, scope: !1864, atomGroup: 75, atomRank: 1)
!1864 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 732, column: 9)
!1865 = !DILocation(line: 735, column: 18, scope: !1616, atomGroup: 77, atomRank: 2)
!1866 = !DILocation(line: 735, column: 14, scope: !1616)
!1867 = !DILocation(line: 735, column: 16, scope: !1616, atomGroup: 77, atomRank: 1)
!1868 = !DILocation(line: 736, column: 14, scope: !1616)
!1869 = !DILocation(line: 736, column: 16, scope: !1616, atomGroup: 78, atomRank: 1)
!1870 = !DILocation(line: 737, column: 8, scope: !1616)
!1871 = !DILocation(line: 737, column: 14, scope: !1616, atomGroup: 79, atomRank: 1)
!1872 = !DILocation(line: 738, column: 12, scope: !1616)
!1873 = !DILocation(line: 738, column: 14, scope: !1616, atomGroup: 80, atomRank: 1)
!1874 = !DILocation(line: 739, column: 8, scope: !1616)
!1875 = !DILocation(line: 739, column: 14, scope: !1616, atomGroup: 81, atomRank: 1)
!1876 = !DILocation(line: 740, column: 12, scope: !1616)
!1877 = !DILocation(line: 740, column: 14, scope: !1616, atomGroup: 82, atomRank: 1)
!1878 = !DILocation(line: 741, column: 8, scope: !1616)
!1879 = !DILocation(line: 741, column: 14, scope: !1616, atomGroup: 83, atomRank: 1)
!1880 = !DILocation(line: 742, column: 12, scope: !1616)
!1881 = !DILocation(line: 742, column: 14, scope: !1616, atomGroup: 84, atomRank: 1)
!1882 = !DILocation(line: 743, column: 8, scope: !1616)
!1883 = !DILocation(line: 743, column: 14, scope: !1616, atomGroup: 85, atomRank: 1)
!1884 = !DILocation(line: 744, column: 12, scope: !1616)
!1885 = !DILocation(line: 744, column: 14, scope: !1616, atomGroup: 86, atomRank: 1)
!1886 = !DILocation(line: 745, column: 15, scope: !1616, atomGroup: 87, atomRank: 2)
!1887 = !DILocation(line: 745, column: 15, scope: !1616, atomGroup: 87, atomRank: 1)
!1888 = !DILocation(line: 746, column: 15, scope: !1616, atomGroup: 88, atomRank: 2)
!1889 = !DILocation(line: 746, column: 15, scope: !1616, atomGroup: 88, atomRank: 1)
!1890 = !DILocation(line: 747, column: 15, scope: !1616, atomGroup: 89, atomRank: 2)
!1891 = !DILocation(line: 747, column: 15, scope: !1616, atomGroup: 89, atomRank: 1)
!1892 = !DILocation(line: 748, column: 15, scope: !1616, atomGroup: 90, atomRank: 2)
!1893 = !DILocation(line: 748, column: 15, scope: !1616, atomGroup: 90, atomRank: 1)
!1894 = !DILocation(line: 749, column: 8, scope: !1616)
!1895 = !DILocation(line: 749, column: 13, scope: !1616, atomGroup: 91, atomRank: 1)
!1896 = !DILocation(line: 750, column: 11, scope: !1897, atomGroup: 92, atomRank: 2)
!1897 = distinct !DILexicalBlock(scope: !1616, file: !5, line: 750, column: 9)
!1898 = !DILocation(line: 750, column: 11, scope: !1897, atomGroup: 92, atomRank: 1)
!1899 = !DILocation(line: 751, column: 14, scope: !1900)
!1900 = distinct !DILexicalBlock(scope: !1897, file: !5, line: 750, column: 16)
!1901 = !DILocation(line: 752, column: 5, scope: !1900)
!1902 = !DILocation(line: 752, column: 18, scope: !1903, atomGroup: 94, atomRank: 2)
!1903 = distinct !DILexicalBlock(scope: !1897, file: !5, line: 752, column: 16)
!1904 = !DILocation(line: 0, scope: !1903)
!1905 = !DILocation(line: 752, column: 18, scope: !1903, atomGroup: 94, atomRank: 1)
!1906 = !DILocation(line: 753, column: 14, scope: !1907)
!1907 = distinct !DILexicalBlock(scope: !1903, file: !5, line: 752, column: 29)
!1908 = !DILocation(line: 754, column: 5, scope: !1907)
!1909 = !DILocation(line: 755, column: 14, scope: !1910)
!1910 = distinct !DILexicalBlock(scope: !1903, file: !5, line: 754, column: 12)
!1911 = !DILocation(line: 0, scope: !1897)
!1912 = !DILocation(line: 757, column: 8, scope: !1616)
!1913 = !DILocation(line: 757, column: 14, scope: !1616)
!1914 = !DILocation(line: 757, column: 19, scope: !1616, atomGroup: 97, atomRank: 1)
!1915 = !DILocation(line: 758, column: 13, scope: !1616, atomGroup: 98, atomRank: 1)
!1916 = !DILocation(line: 759, column: 1, scope: !1616)
!1917 = !DILocation(line: 759, column: 1, scope: !1616, atomGroup: 99, atomRank: 1)
!1918 = !DISubprogram(name: "Port_WideFactor", scope: !5, file: !5, line: 6, type: !1919, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1919 = !DISubroutineType(types: !1920)
!1920 = !{!37}
!1921 = !DISubprogram(name: "Vec4_Mul", scope: !5, file: !5, line: 125, type: !980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1922 = !DILocation(line: 0, scope: !1764)
!1923 = !DILocation(line: 1398, column: 11, scope: !1773, atomGroup: 1, atomRank: 2)
!1924 = !DILocation(line: 1398, column: 11, scope: !1773, atomGroup: 1, atomRank: 1)
!1925 = !DILocation(line: 1414, column: 1, scope: !1764, atomGroup: 12, atomRank: 1)
!1926 = distinct !DISubprogram(name: "EftPart10_InitSpin", scope: !5, file: !5, line: 763, type: !1927, scopeLine: 763, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1929, keyInstructions: true)
!1927 = !DISubroutineType(types: !1928)
!1928 = !{null, !256}
!1929 = !{!1930, !1931, !1932}
!1930 = !DILocalVariable(name: "em", arg: 1, scope: !1926, file: !5, line: 763, type: !256)
!1931 = !DILocalVariable(name: "def", scope: !1926, file: !5, line: 764, type: !268)
!1932 = !DILocalVariable(name: "k", scope: !1926, file: !5, line: 765, type: !162)
!1933 = !DILocation(line: 0, scope: !1926)
!1934 = !DILocation(line: 764, column: 45, scope: !1926)
!1935 = !DILocation(line: 764, column: 45, scope: !1926, atomGroup: 1, atomRank: 2)
!1936 = !DILocation(line: 767, column: 14, scope: !1937)
!1937 = distinct !DILexicalBlock(scope: !1926, file: !5, line: 767, column: 9)
!1938 = !DILocation(line: 767, column: 20, scope: !1937)
!1939 = !DILocation(line: 767, column: 20, scope: !1937, atomGroup: 2, atomRank: 2)
!1940 = !DILocation(line: 767, column: 20, scope: !1937, atomGroup: 2, atomRank: 1)
!1941 = !DILocation(line: 768, column: 42, scope: !1942)
!1942 = distinct !DILexicalBlock(scope: !1937, file: !5, line: 767, column: 28)
!1943 = !DILocation(line: 768, column: 37, scope: !1942)
!1944 = !DILocation(line: 768, column: 73, scope: !1942)
!1945 = !DILocation(line: 768, column: 68, scope: !1942)
!1946 = !DILocation(line: 768, column: 66, scope: !1942)
!1947 = !DILocation(line: 768, column: 21, scope: !1942)
!1948 = !DILocation(line: 768, column: 88, scope: !1942, atomGroup: 3, atomRank: 2)
!1949 = !DILocation(line: 768, column: 13, scope: !1942)
!1950 = !DILocation(line: 768, column: 19, scope: !1942, atomGroup: 3, atomRank: 1)
!1951 = !DILocation(line: 769, column: 42, scope: !1942)
!1952 = !DILocation(line: 769, column: 37, scope: !1942)
!1953 = !DILocation(line: 769, column: 73, scope: !1942)
!1954 = !DILocation(line: 769, column: 68, scope: !1942)
!1955 = !DILocation(line: 769, column: 66, scope: !1942)
!1956 = !DILocation(line: 769, column: 21, scope: !1942)
!1957 = !DILocation(line: 769, column: 88, scope: !1942, atomGroup: 4, atomRank: 2)
!1958 = !DILocation(line: 769, column: 13, scope: !1942)
!1959 = !DILocation(line: 769, column: 19, scope: !1942, atomGroup: 4, atomRank: 1)
!1960 = !DILocation(line: 770, column: 42, scope: !1942)
!1961 = !DILocation(line: 770, column: 37, scope: !1942)
!1962 = !DILocation(line: 770, column: 73, scope: !1942)
!1963 = !DILocation(line: 770, column: 68, scope: !1942)
!1964 = !DILocation(line: 770, column: 66, scope: !1942)
!1965 = !DILocation(line: 770, column: 21, scope: !1942, atomGroup: 5, atomRank: 2)
!1966 = !DILocation(line: 770, column: 13, scope: !1942)
!1967 = !DILocation(line: 770, column: 19, scope: !1942, atomGroup: 5, atomRank: 1)
!1968 = !DILocation(line: 771, column: 26, scope: !1942)
!1969 = !DILocation(line: 772, column: 9, scope: !1942, atomGroup: 7, atomRank: 1)
!1970 = !DILocation(line: 774, column: 25, scope: !1926)
!1971 = !DILocation(line: 774, column: 34, scope: !1926, atomGroup: 8, atomRank: 2)
!1972 = !DILocation(line: 774, column: 9, scope: !1926)
!1973 = !DILocation(line: 774, column: 18, scope: !1926, atomGroup: 8, atomRank: 1)
!1974 = !DILocation(line: 775, column: 39, scope: !1926)
!1975 = !DILocation(line: 775, column: 32, scope: !1926, atomGroup: 9, atomRank: 2)
!1976 = !DILocation(line: 775, column: 9, scope: !1926)
!1977 = !DILocation(line: 775, column: 17, scope: !1926, atomGroup: 9, atomRank: 1)
!1978 = !DILocation(line: 776, column: 33, scope: !1926)
!1979 = !DILocation(line: 776, column: 28, scope: !1926)
!1980 = !DILocation(line: 776, column: 64, scope: !1926)
!1981 = !DILocation(line: 776, column: 59, scope: !1926)
!1982 = !DILocation(line: 776, column: 57, scope: !1926)
!1983 = !DILocation(line: 776, column: 12, scope: !1926)
!1984 = !DILocation(line: 776, column: 79, scope: !1926, atomGroup: 10, atomRank: 2)
!1985 = !DILocation(line: 777, column: 28, scope: !1926)
!1986 = !DILocation(line: 777, column: 59, scope: !1926)
!1987 = !DILocation(line: 777, column: 57, scope: !1926)
!1988 = !DILocation(line: 777, column: 12, scope: !1926)
!1989 = !DILocation(line: 777, column: 79, scope: !1926, atomGroup: 11, atomRank: 2)
!1990 = !DILocation(line: 778, column: 28, scope: !1926)
!1991 = !DILocation(line: 778, column: 59, scope: !1926)
!1992 = !DILocation(line: 778, column: 57, scope: !1926)
!1993 = !DILocation(line: 778, column: 12, scope: !1926)
!1994 = !DILocation(line: 778, column: 79, scope: !1926, atomGroup: 12, atomRank: 2)
!1995 = !DILocation(line: 779, column: 27, scope: !1926)
!1996 = !DILocation(line: 779, column: 41, scope: !1926)
!1997 = !DILocation(line: 779, column: 35, scope: !1926, atomGroup: 13, atomRank: 2)
!1998 = !DILocation(line: 779, column: 9, scope: !1926)
!1999 = !DILocation(line: 779, column: 19, scope: !1926, atomGroup: 13, atomRank: 1)
!2000 = !DILocation(line: 780, column: 9, scope: !1926)
!2001 = !DILocation(line: 780, column: 15, scope: !1926, atomGroup: 14, atomRank: 1)
!2002 = !DILocation(line: 781, column: 27, scope: !1926)
!2003 = !DILocation(line: 781, column: 42, scope: !1926)
!2004 = !DILocation(line: 781, column: 51, scope: !1926)
!2005 = !DILocation(line: 781, column: 35, scope: !1926, atomGroup: 15, atomRank: 2)
!2006 = !DILocation(line: 781, column: 5, scope: !1926)
!2007 = !DILocation(line: 781, column: 19, scope: !1926, atomGroup: 15, atomRank: 1)
!2008 = !DILocation(line: 782, column: 33, scope: !1926)
!2009 = !DILocation(line: 782, column: 28, scope: !1926)
!2010 = !DILocation(line: 782, column: 64, scope: !1926)
!2011 = !DILocation(line: 782, column: 59, scope: !1926)
!2012 = !DILocation(line: 782, column: 57, scope: !1926)
!2013 = !DILocation(line: 782, column: 12, scope: !1926)
!2014 = !DILocation(line: 782, column: 79, scope: !1926, atomGroup: 16, atomRank: 2)
!2015 = !DILocation(line: 783, column: 28, scope: !1926)
!2016 = !DILocation(line: 783, column: 59, scope: !1926)
!2017 = !DILocation(line: 783, column: 57, scope: !1926)
!2018 = !DILocation(line: 783, column: 12, scope: !1926)
!2019 = !DILocation(line: 783, column: 79, scope: !1926, atomGroup: 17, atomRank: 2)
!2020 = !DILocation(line: 784, column: 28, scope: !1926)
!2021 = !DILocation(line: 784, column: 59, scope: !1926)
!2022 = !DILocation(line: 784, column: 57, scope: !1926)
!2023 = !DILocation(line: 784, column: 12, scope: !1926)
!2024 = !DILocation(line: 784, column: 79, scope: !1926, atomGroup: 18, atomRank: 2)
!2025 = !DILocation(line: 785, column: 27, scope: !1926)
!2026 = !DILocation(line: 785, column: 41, scope: !1926)
!2027 = !DILocation(line: 785, column: 35, scope: !1926, atomGroup: 19, atomRank: 2)
!2028 = !DILocation(line: 785, column: 9, scope: !1926)
!2029 = !DILocation(line: 785, column: 19, scope: !1926, atomGroup: 19, atomRank: 1)
!2030 = !DILocation(line: 786, column: 9, scope: !1926)
!2031 = !DILocation(line: 786, column: 15, scope: !1926, atomGroup: 20, atomRank: 1)
!2032 = !DILocation(line: 787, column: 27, scope: !1926)
!2033 = !DILocation(line: 787, column: 42, scope: !1926)
!2034 = !DILocation(line: 787, column: 51, scope: !1926)
!2035 = !DILocation(line: 787, column: 35, scope: !1926, atomGroup: 21, atomRank: 2)
!2036 = !DILocation(line: 787, column: 5, scope: !1926)
!2037 = !DILocation(line: 787, column: 19, scope: !1926, atomGroup: 21, atomRank: 1)
!2038 = !DILocation(line: 788, column: 33, scope: !1926)
!2039 = !DILocation(line: 788, column: 28, scope: !1926)
!2040 = !DILocation(line: 788, column: 64, scope: !1926)
!2041 = !DILocation(line: 788, column: 59, scope: !1926)
!2042 = !DILocation(line: 788, column: 57, scope: !1926)
!2043 = !DILocation(line: 788, column: 12, scope: !1926, atomGroup: 22, atomRank: 2)
!2044 = !DILocation(line: 789, column: 28, scope: !1926)
!2045 = !DILocation(line: 789, column: 59, scope: !1926)
!2046 = !DILocation(line: 789, column: 57, scope: !1926)
!2047 = !DILocation(line: 789, column: 12, scope: !1926, atomGroup: 23, atomRank: 2)
!2048 = !DILocation(line: 790, column: 28, scope: !1926)
!2049 = !DILocation(line: 790, column: 59, scope: !1926)
!2050 = !DILocation(line: 790, column: 57, scope: !1926)
!2051 = !DILocation(line: 790, column: 12, scope: !1926, atomGroup: 24, atomRank: 2)
!2052 = !DILocation(line: 791, column: 27, scope: !1926)
!2053 = !DILocation(line: 791, column: 41, scope: !1926)
!2054 = !DILocation(line: 791, column: 35, scope: !1926, atomGroup: 25, atomRank: 2)
!2055 = !DILocation(line: 791, column: 9, scope: !1926)
!2056 = !DILocation(line: 791, column: 19, scope: !1926, atomGroup: 25, atomRank: 1)
!2057 = !DILocation(line: 792, column: 9, scope: !1926)
!2058 = !DILocation(line: 792, column: 15, scope: !1926, atomGroup: 26, atomRank: 1)
!2059 = !DILocation(line: 793, column: 27, scope: !1926)
!2060 = !DILocation(line: 793, column: 42, scope: !1926)
!2061 = !DILocation(line: 793, column: 51, scope: !1926)
!2062 = !DILocation(line: 793, column: 35, scope: !1926, atomGroup: 27, atomRank: 2)
!2063 = !DILocation(line: 793, column: 5, scope: !1926)
!2064 = !DILocation(line: 793, column: 19, scope: !1926, atomGroup: 27, atomRank: 1)
!2065 = !DILocation(line: 794, column: 27, scope: !1926)
!2066 = !DILocation(line: 794, column: 22, scope: !1926)
!2067 = !DILocation(line: 794, column: 38, scope: !1926)
!2068 = !DILocation(line: 794, column: 36, scope: !1926)
!2069 = !DILocation(line: 794, column: 53, scope: !1926, atomGroup: 28, atomRank: 2)
!2070 = !DILocation(line: 794, column: 9, scope: !1926)
!2071 = !DILocation(line: 794, column: 19, scope: !1926, atomGroup: 28, atomRank: 1)
!2072 = !DILocation(line: 795, column: 22, scope: !1926)
!2073 = !DILocation(line: 795, column: 38, scope: !1926)
!2074 = !DILocation(line: 795, column: 36, scope: !1926)
!2075 = !DILocation(line: 795, column: 53, scope: !1926, atomGroup: 29, atomRank: 2)
!2076 = !DILocation(line: 795, column: 5, scope: !1926)
!2077 = !DILocation(line: 795, column: 19, scope: !1926, atomGroup: 29, atomRank: 1)
!2078 = !DILocation(line: 797, column: 1, scope: !1926)
!2079 = !DILocation(line: 797, column: 1, scope: !1926, atomGroup: 31, atomRank: 1)
!2080 = distinct !DISubprogram(name: "EftPart10_UpdateSpin", scope: !5, file: !5, line: 800, type: !1927, scopeLine: 800, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2081, keyInstructions: true)
!2081 = !{!2082}
!2082 = !DILocalVariable(name: "em", arg: 1, scope: !2080, file: !5, line: 800, type: !256)
!2083 = !DILocation(line: 0, scope: !2080)
!2084 = !DILocation(line: 801, column: 15, scope: !2085)
!2085 = distinct !DILexicalBlock(scope: !2080, file: !5, line: 801, column: 9)
!2086 = !DILocation(line: 801, column: 20, scope: !2085)
!2087 = !DILocation(line: 801, column: 26, scope: !2085)
!2088 = !DILocation(line: 801, column: 26, scope: !2085, atomGroup: 1, atomRank: 2)
!2089 = !DILocation(line: 801, column: 9, scope: !2085, atomGroup: 1, atomRank: 1)
!2090 = !DILocation(line: 802, column: 17, scope: !2091)
!2091 = distinct !DILexicalBlock(scope: !2092, file: !5, line: 802, column: 13)
!2092 = distinct !DILexicalBlock(scope: !2085, file: !5, line: 801, column: 35)
!2093 = !DILocation(line: 802, column: 27, scope: !2091)
!2094 = !DILocation(line: 802, column: 21, scope: !2091, atomGroup: 2, atomRank: 2)
!2095 = !DILocation(line: 802, column: 21, scope: !2091, atomGroup: 2, atomRank: 1)
!2096 = !DILocation(line: 803, column: 30, scope: !2097)
!2097 = distinct !DILexicalBlock(scope: !2091, file: !5, line: 802, column: 36)
!2098 = !DILocation(line: 803, column: 26, scope: !2097)
!2099 = !DILocation(line: 803, column: 17, scope: !2097)
!2100 = !DILocation(line: 803, column: 23, scope: !2097)
!2101 = !DILocation(line: 803, column: 23, scope: !2097, atomGroup: 3, atomRank: 2)
!2102 = !DILocation(line: 803, column: 23, scope: !2097, atomGroup: 3, atomRank: 1)
!2103 = !DILocation(line: 804, column: 30, scope: !2097)
!2104 = !DILocation(line: 804, column: 26, scope: !2097)
!2105 = !DILocation(line: 804, column: 17, scope: !2097)
!2106 = !DILocation(line: 804, column: 23, scope: !2097)
!2107 = !DILocation(line: 804, column: 23, scope: !2097, atomGroup: 4, atomRank: 2)
!2108 = !DILocation(line: 804, column: 23, scope: !2097, atomGroup: 4, atomRank: 1)
!2109 = !DILocation(line: 805, column: 30, scope: !2097)
!2110 = !DILocation(line: 807, column: 9, scope: !2097)
!2111 = !DILocation(line: 807, column: 34, scope: !2112)
!2112 = distinct !DILexicalBlock(scope: !2091, file: !5, line: 807, column: 20)
!2113 = !DILocation(line: 807, column: 28, scope: !2112, atomGroup: 7, atomRank: 2)
!2114 = !DILocation(line: 807, column: 28, scope: !2112, atomGroup: 7, atomRank: 1)
!2115 = !DILocation(line: 808, column: 26, scope: !2116)
!2116 = distinct !DILexicalBlock(scope: !2112, file: !5, line: 807, column: 44)
!2117 = !DILocation(line: 808, column: 17, scope: !2116)
!2118 = !DILocation(line: 808, column: 23, scope: !2116)
!2119 = !DILocation(line: 808, column: 23, scope: !2116, atomGroup: 8, atomRank: 2)
!2120 = !DILocation(line: 808, column: 23, scope: !2116, atomGroup: 8, atomRank: 1)
!2121 = !DILocation(line: 809, column: 26, scope: !2116)
!2122 = !DILocation(line: 809, column: 17, scope: !2116)
!2123 = !DILocation(line: 809, column: 23, scope: !2116)
!2124 = !DILocation(line: 809, column: 23, scope: !2116, atomGroup: 9, atomRank: 2)
!2125 = !DILocation(line: 809, column: 23, scope: !2116, atomGroup: 9, atomRank: 1)
!2126 = !DILocation(line: 810, column: 26, scope: !2116)
!2127 = !DILocation(line: 812, column: 9, scope: !2116)
!2128 = !DILocation(line: 0, scope: !2091)
!2129 = !DILocation(line: 814, column: 21, scope: !2080)
!2130 = !DILocation(line: 814, column: 9, scope: !2080)
!2131 = !DILocation(line: 814, column: 14, scope: !2080)
!2132 = !DILocation(line: 814, column: 14, scope: !2080, atomGroup: 12, atomRank: 2)
!2133 = !DILocation(line: 814, column: 14, scope: !2080, atomGroup: 12, atomRank: 1)
!2134 = !DILocation(line: 815, column: 21, scope: !2080)
!2135 = !DILocation(line: 815, column: 9, scope: !2080)
!2136 = !DILocation(line: 815, column: 14, scope: !2080)
!2137 = !DILocation(line: 815, column: 14, scope: !2080, atomGroup: 13, atomRank: 2)
!2138 = !DILocation(line: 815, column: 14, scope: !2080, atomGroup: 13, atomRank: 1)
!2139 = !DILocation(line: 816, column: 16, scope: !2080, atomGroup: 14, atomRank: 2)
!2140 = !DILocation(line: 816, column: 14, scope: !2080, atomGroup: 14, atomRank: 1)
!2141 = !DILocation(line: 817, column: 38, scope: !2080)
!2142 = !DILocation(line: 817, column: 16, scope: !2080, atomGroup: 15, atomRank: 2)
!2143 = !DILocation(line: 817, column: 14, scope: !2080, atomGroup: 15, atomRank: 1)
!2144 = !DILocation(line: 818, column: 1, scope: !2080, atomGroup: 16, atomRank: 1)
!2145 = distinct !DISubprogram(name: "EftPart10_StartKeys", scope: !5, file: !5, line: 822, type: !1927, scopeLine: 822, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2146, keyInstructions: true)
!2146 = !{!2147, !2148, !2149, !2150}
!2147 = !DILocalVariable(name: "em", arg: 1, scope: !2145, file: !5, line: 822, type: !256)
!2148 = !DILocalVariable(name: "seg", scope: !2145, file: !5, line: 823, type: !128)
!2149 = !DILocalVariable(name: "def", scope: !2145, file: !5, line: 824, type: !268)
!2150 = !DILocalVariable(name: "def2", scope: !2145, file: !5, line: 825, type: !330)
!2151 = !DILocation(line: 0, scope: !2145)
!2152 = !DILocation(line: 824, column: 45, scope: !2145)
!2153 = !DILocation(line: 824, column: 45, scope: !2145, atomGroup: 2, atomRank: 2)
!2154 = !DILocation(line: 825, column: 47, scope: !2145)
!2155 = !DILocation(line: 825, column: 47, scope: !2145, atomGroup: 3, atomRank: 2)
!2156 = !DILocation(line: 827, column: 13, scope: !2157)
!2157 = distinct !DILexicalBlock(scope: !2145, file: !5, line: 827, column: 9)
!2158 = !DILocation(line: 827, column: 17, scope: !2157, atomGroup: 4, atomRank: 2)
!2159 = !DILocation(line: 827, column: 17, scope: !2157, atomGroup: 4, atomRank: 1)
!2160 = !DILocation(line: 832, column: 13, scope: !2161)
!2161 = distinct !DILexicalBlock(scope: !2145, file: !5, line: 832, column: 9)
!2162 = !DILocation(line: 829, column: 28, scope: !2163)
!2163 = distinct !DILexicalBlock(scope: !2157, file: !5, line: 827, column: 28)
!2164 = !DILocation(line: 829, column: 36, scope: !2163, atomGroup: 6, atomRank: 2)
!2165 = !DILocation(line: 829, column: 13, scope: !2163)
!2166 = !DILocation(line: 829, column: 21, scope: !2163, atomGroup: 6, atomRank: 1)
!2167 = !DILocation(line: 830, column: 41, scope: !2163)
!2168 = !DILocation(line: 830, column: 34, scope: !2163, atomGroup: 7, atomRank: 2)
!2169 = !DILocation(line: 830, column: 13, scope: !2163)
!2170 = !DILocation(line: 830, column: 20, scope: !2163, atomGroup: 7, atomRank: 1)
!2171 = !DILocation(line: 831, column: 5, scope: !2163)
!2172 = !DILocation(line: 832, column: 20, scope: !2161, atomGroup: 8, atomRank: 2)
!2173 = !DILocation(line: 832, column: 31, scope: !2161, atomGroup: 8, atomRank: 1)
!2174 = !DILocation(line: 832, column: 40, scope: !2161)
!2175 = !DILocation(line: 832, column: 46, scope: !2161)
!2176 = !DILocation(line: 832, column: 46, scope: !2161, atomGroup: 9, atomRank: 2)
!2177 = !DILocation(line: 832, column: 31, scope: !2161, atomGroup: 9, atomRank: 1)
!2178 = !DILocation(line: 834, column: 19, scope: !2179, atomGroup: 11, atomRank: 2)
!2179 = distinct !DILexicalBlock(scope: !2161, file: !5, line: 832, column: 58)
!2180 = !DILocation(line: 834, column: 19, scope: !2179, atomGroup: 11, atomRank: 1)
!2181 = !DILocation(line: 836, column: 13, scope: !2182, atomGroup: 118, atomRank: 1)
!2182 = distinct !DILexicalBlock(scope: !2145, file: !5, line: 836, column: 9)
!2183 = !DILocation(line: 836, column: 13, scope: !2182, atomGroup: 12, atomRank: 1)
!2184 = !DILocation(line: 837, column: 24, scope: !2185)
!2185 = distinct !DILexicalBlock(scope: !2182, file: !5, line: 836, column: 18)
!2186 = !DILocation(line: 837, column: 58, scope: !2185)
!2187 = !DILocation(line: 837, column: 44, scope: !2185)
!2188 = !DILocation(line: 837, column: 42, scope: !2185, atomGroup: 13, atomRank: 2)
!2189 = !DILocation(line: 837, column: 13, scope: !2185)
!2190 = !DILocation(line: 837, column: 22, scope: !2185, atomGroup: 13, atomRank: 1)
!2191 = !DILocation(line: 838, column: 24, scope: !2185)
!2192 = !DILocation(line: 838, column: 44, scope: !2185)
!2193 = !DILocation(line: 838, column: 42, scope: !2185, atomGroup: 14, atomRank: 2)
!2194 = !DILocation(line: 838, column: 9, scope: !2185)
!2195 = !DILocation(line: 838, column: 22, scope: !2185, atomGroup: 14, atomRank: 1)
!2196 = !DILocation(line: 839, column: 24, scope: !2185)
!2197 = !DILocation(line: 839, column: 44, scope: !2185)
!2198 = !DILocation(line: 839, column: 42, scope: !2185, atomGroup: 15, atomRank: 2)
!2199 = !DILocation(line: 839, column: 9, scope: !2185)
!2200 = !DILocation(line: 839, column: 22, scope: !2185, atomGroup: 15, atomRank: 1)
!2201 = !DILocation(line: 840, column: 34, scope: !2185)
!2202 = !DILocation(line: 840, column: 29, scope: !2185)
!2203 = !DILocation(line: 840, column: 54, scope: !2185)
!2204 = !DILocation(line: 840, column: 52, scope: !2185, atomGroup: 16, atomRank: 2)
!2205 = !DILocation(line: 840, column: 13, scope: !2185)
!2206 = !DILocation(line: 840, column: 27, scope: !2185, atomGroup: 16, atomRank: 1)
!2207 = !DILocation(line: 841, column: 29, scope: !2185)
!2208 = !DILocation(line: 841, column: 54, scope: !2185)
!2209 = !DILocation(line: 841, column: 52, scope: !2185, atomGroup: 17, atomRank: 2)
!2210 = !DILocation(line: 841, column: 9, scope: !2185)
!2211 = !DILocation(line: 841, column: 27, scope: !2185, atomGroup: 17, atomRank: 1)
!2212 = !DILocation(line: 842, column: 29, scope: !2185)
!2213 = !DILocation(line: 842, column: 54, scope: !2185)
!2214 = !DILocation(line: 842, column: 52, scope: !2185, atomGroup: 18, atomRank: 2)
!2215 = !DILocation(line: 842, column: 9, scope: !2185)
!2216 = !DILocation(line: 842, column: 27, scope: !2185, atomGroup: 18, atomRank: 1)
!2217 = !DILocation(line: 843, column: 28, scope: !2185)
!2218 = !DILocation(line: 843, column: 23, scope: !2185)
!2219 = !DILocation(line: 843, column: 41, scope: !2185)
!2220 = !DILocation(line: 843, column: 39, scope: !2185, atomGroup: 19, atomRank: 2)
!2221 = !DILocation(line: 843, column: 19, scope: !2185)
!2222 = !DILocation(line: 843, column: 21, scope: !2185, atomGroup: 19, atomRank: 1)
!2223 = !DILocation(line: 844, column: 33, scope: !2185)
!2224 = !DILocation(line: 844, column: 28, scope: !2185)
!2225 = !DILocation(line: 844, column: 51, scope: !2185)
!2226 = !DILocation(line: 844, column: 49, scope: !2185, atomGroup: 20, atomRank: 2)
!2227 = !DILocation(line: 844, column: 24, scope: !2185)
!2228 = !DILocation(line: 844, column: 26, scope: !2185, atomGroup: 20, atomRank: 1)
!2229 = !DILocation(line: 845, column: 28, scope: !2185)
!2230 = !DILocation(line: 845, column: 23, scope: !2185)
!2231 = !DILocation(line: 845, column: 41, scope: !2185)
!2232 = !DILocation(line: 845, column: 39, scope: !2185, atomGroup: 21, atomRank: 2)
!2233 = !DILocation(line: 845, column: 19, scope: !2185)
!2234 = !DILocation(line: 845, column: 21, scope: !2185, atomGroup: 21, atomRank: 1)
!2235 = !DILocation(line: 846, column: 28, scope: !2185)
!2236 = !DILocation(line: 846, column: 23, scope: !2185)
!2237 = !DILocation(line: 846, column: 41, scope: !2185)
!2238 = !DILocation(line: 846, column: 39, scope: !2185, atomGroup: 22, atomRank: 2)
!2239 = !DILocation(line: 846, column: 19, scope: !2185)
!2240 = !DILocation(line: 846, column: 21, scope: !2185, atomGroup: 22, atomRank: 1)
!2241 = !DILocation(line: 847, column: 27, scope: !2185)
!2242 = !DILocation(line: 847, column: 22, scope: !2185)
!2243 = !DILocation(line: 847, column: 39, scope: !2185)
!2244 = !DILocation(line: 847, column: 37, scope: !2185, atomGroup: 23, atomRank: 2)
!2245 = !DILocation(line: 847, column: 18, scope: !2185)
!2246 = !DILocation(line: 847, column: 20, scope: !2185, atomGroup: 23, atomRank: 1)
!2247 = !DILocation(line: 848, column: 28, scope: !2185)
!2248 = !DILocation(line: 848, column: 23, scope: !2185)
!2249 = !DILocation(line: 848, column: 41, scope: !2185)
!2250 = !DILocation(line: 848, column: 39, scope: !2185, atomGroup: 24, atomRank: 2)
!2251 = !DILocation(line: 848, column: 19, scope: !2185)
!2252 = !DILocation(line: 848, column: 21, scope: !2185, atomGroup: 24, atomRank: 1)
!2253 = !DILocation(line: 849, column: 28, scope: !2185)
!2254 = !DILocation(line: 849, column: 23, scope: !2185)
!2255 = !DILocation(line: 849, column: 41, scope: !2185)
!2256 = !DILocation(line: 849, column: 39, scope: !2185, atomGroup: 25, atomRank: 2)
!2257 = !DILocation(line: 849, column: 19, scope: !2185)
!2258 = !DILocation(line: 849, column: 21, scope: !2185, atomGroup: 25, atomRank: 1)
!2259 = !DILocation(line: 850, column: 32, scope: !2185)
!2260 = !DILocation(line: 850, column: 27, scope: !2185)
!2261 = !DILocation(line: 850, column: 49, scope: !2185)
!2262 = !DILocation(line: 850, column: 47, scope: !2185, atomGroup: 26, atomRank: 2)
!2263 = !DILocation(line: 850, column: 23, scope: !2185)
!2264 = !DILocation(line: 850, column: 25, scope: !2185, atomGroup: 26, atomRank: 1)
!2265 = !DILocation(line: 851, column: 28, scope: !2185)
!2266 = !DILocation(line: 851, column: 23, scope: !2185)
!2267 = !DILocation(line: 851, column: 41, scope: !2185)
!2268 = !DILocation(line: 851, column: 39, scope: !2185, atomGroup: 27, atomRank: 2)
!2269 = !DILocation(line: 851, column: 19, scope: !2185)
!2270 = !DILocation(line: 851, column: 21, scope: !2185, atomGroup: 27, atomRank: 1)
!2271 = !DILocation(line: 852, column: 28, scope: !2185)
!2272 = !DILocation(line: 852, column: 23, scope: !2185)
!2273 = !DILocation(line: 852, column: 41, scope: !2185)
!2274 = !DILocation(line: 852, column: 39, scope: !2185, atomGroup: 28, atomRank: 2)
!2275 = !DILocation(line: 852, column: 19, scope: !2185)
!2276 = !DILocation(line: 852, column: 21, scope: !2185, atomGroup: 28, atomRank: 1)
!2277 = !DILocation(line: 853, column: 29, scope: !2185)
!2278 = !DILocation(line: 853, column: 24, scope: !2185)
!2279 = !DILocation(line: 853, column: 43, scope: !2185)
!2280 = !DILocation(line: 853, column: 41, scope: !2185, atomGroup: 29, atomRank: 2)
!2281 = !DILocation(line: 853, column: 20, scope: !2185)
!2282 = !DILocation(line: 853, column: 22, scope: !2185, atomGroup: 29, atomRank: 1)
!2283 = !DILocation(line: 854, column: 29, scope: !2185)
!2284 = !DILocation(line: 854, column: 24, scope: !2185)
!2285 = !DILocation(line: 854, column: 43, scope: !2185)
!2286 = !DILocation(line: 854, column: 41, scope: !2185, atomGroup: 30, atomRank: 2)
!2287 = !DILocation(line: 854, column: 20, scope: !2185)
!2288 = !DILocation(line: 854, column: 22, scope: !2185, atomGroup: 30, atomRank: 1)
!2289 = !DILocation(line: 855, column: 28, scope: !2185)
!2290 = !DILocation(line: 855, column: 23, scope: !2185)
!2291 = !DILocation(line: 855, column: 41, scope: !2185)
!2292 = !DILocation(line: 855, column: 39, scope: !2185, atomGroup: 31, atomRank: 2)
!2293 = !DILocation(line: 855, column: 19, scope: !2185)
!2294 = !DILocation(line: 855, column: 21, scope: !2185, atomGroup: 31, atomRank: 1)
!2295 = !DILocation(line: 856, column: 33, scope: !2185)
!2296 = !DILocation(line: 856, column: 28, scope: !2185)
!2297 = !DILocation(line: 856, column: 51, scope: !2185)
!2298 = !DILocation(line: 856, column: 49, scope: !2185, atomGroup: 32, atomRank: 2)
!2299 = !DILocation(line: 856, column: 24, scope: !2185)
!2300 = !DILocation(line: 856, column: 26, scope: !2185, atomGroup: 32, atomRank: 1)
!2301 = !DILocation(line: 857, column: 32, scope: !2185)
!2302 = !DILocation(line: 857, column: 27, scope: !2185)
!2303 = !DILocation(line: 857, column: 49, scope: !2185)
!2304 = !DILocation(line: 857, column: 47, scope: !2185, atomGroup: 33, atomRank: 2)
!2305 = !DILocation(line: 857, column: 23, scope: !2185)
!2306 = !DILocation(line: 857, column: 25, scope: !2185, atomGroup: 33, atomRank: 1)
!2307 = !DILocation(line: 858, column: 29, scope: !2185)
!2308 = !DILocation(line: 858, column: 24, scope: !2185)
!2309 = !DILocation(line: 858, column: 43, scope: !2185)
!2310 = !DILocation(line: 858, column: 41, scope: !2185, atomGroup: 34, atomRank: 2)
!2311 = !DILocation(line: 858, column: 20, scope: !2185)
!2312 = !DILocation(line: 858, column: 22, scope: !2185, atomGroup: 34, atomRank: 1)
!2313 = !DILocation(line: 859, column: 29, scope: !2185)
!2314 = !DILocation(line: 859, column: 24, scope: !2185)
!2315 = !DILocation(line: 859, column: 43, scope: !2185)
!2316 = !DILocation(line: 859, column: 41, scope: !2185, atomGroup: 35, atomRank: 2)
!2317 = !DILocation(line: 859, column: 20, scope: !2185)
!2318 = !DILocation(line: 859, column: 22, scope: !2185, atomGroup: 35, atomRank: 1)
!2319 = !DILocation(line: 860, column: 29, scope: !2185)
!2320 = !DILocation(line: 860, column: 24, scope: !2185)
!2321 = !DILocation(line: 860, column: 43, scope: !2185)
!2322 = !DILocation(line: 860, column: 41, scope: !2185, atomGroup: 36, atomRank: 2)
!2323 = !DILocation(line: 860, column: 20, scope: !2185)
!2324 = !DILocation(line: 860, column: 22, scope: !2185, atomGroup: 36, atomRank: 1)
!2325 = !DILocation(line: 861, column: 29, scope: !2185)
!2326 = !DILocation(line: 861, column: 24, scope: !2185)
!2327 = !DILocation(line: 861, column: 43, scope: !2185)
!2328 = !DILocation(line: 861, column: 41, scope: !2185, atomGroup: 37, atomRank: 2)
!2329 = !DILocation(line: 861, column: 20, scope: !2185)
!2330 = !DILocation(line: 861, column: 22, scope: !2185, atomGroup: 37, atomRank: 1)
!2331 = !DILocation(line: 862, column: 27, scope: !2185)
!2332 = !DILocation(line: 862, column: 22, scope: !2185)
!2333 = !DILocation(line: 862, column: 39, scope: !2185)
!2334 = !DILocation(line: 862, column: 37, scope: !2185, atomGroup: 38, atomRank: 2)
!2335 = !DILocation(line: 862, column: 18, scope: !2185)
!2336 = !DILocation(line: 862, column: 20, scope: !2185, atomGroup: 38, atomRank: 1)
!2337 = !DILocation(line: 863, column: 32, scope: !2185)
!2338 = !DILocation(line: 863, column: 27, scope: !2185)
!2339 = !DILocation(line: 863, column: 49, scope: !2185)
!2340 = !DILocation(line: 863, column: 47, scope: !2185, atomGroup: 39, atomRank: 2)
!2341 = !DILocation(line: 863, column: 23, scope: !2185)
!2342 = !DILocation(line: 863, column: 25, scope: !2185, atomGroup: 39, atomRank: 1)
!2343 = !DILocation(line: 864, column: 29, scope: !2185)
!2344 = !DILocation(line: 864, column: 24, scope: !2185)
!2345 = !DILocation(line: 864, column: 43, scope: !2185)
!2346 = !DILocation(line: 864, column: 41, scope: !2185, atomGroup: 40, atomRank: 2)
!2347 = !DILocation(line: 864, column: 20, scope: !2185)
!2348 = !DILocation(line: 864, column: 22, scope: !2185, atomGroup: 40, atomRank: 1)
!2349 = !DILocation(line: 865, column: 29, scope: !2185)
!2350 = !DILocation(line: 865, column: 24, scope: !2185)
!2351 = !DILocation(line: 865, column: 43, scope: !2185)
!2352 = !DILocation(line: 865, column: 41, scope: !2185, atomGroup: 41, atomRank: 2)
!2353 = !DILocation(line: 865, column: 20, scope: !2185)
!2354 = !DILocation(line: 865, column: 22, scope: !2185, atomGroup: 41, atomRank: 1)
!2355 = !DILocation(line: 866, column: 30, scope: !2185)
!2356 = !DILocation(line: 866, column: 25, scope: !2185)
!2357 = !DILocation(line: 866, column: 47, scope: !2185)
!2358 = !DILocation(line: 866, column: 45, scope: !2185, atomGroup: 42, atomRank: 2)
!2359 = !DILocation(line: 866, column: 13, scope: !2185)
!2360 = !DILocation(line: 866, column: 23, scope: !2185, atomGroup: 42, atomRank: 1)
!2361 = !DILocation(line: 867, column: 25, scope: !2185)
!2362 = !DILocation(line: 867, column: 47, scope: !2185)
!2363 = !DILocation(line: 867, column: 45, scope: !2185, atomGroup: 43, atomRank: 2)
!2364 = !DILocation(line: 867, column: 21, scope: !2185)
!2365 = !DILocation(line: 867, column: 23, scope: !2185, atomGroup: 43, atomRank: 1)
!2366 = !DILocation(line: 868, column: 29, scope: !2185)
!2367 = !DILocation(line: 868, column: 24, scope: !2185)
!2368 = !DILocation(line: 868, column: 43, scope: !2185)
!2369 = !DILocation(line: 868, column: 41, scope: !2185, atomGroup: 44, atomRank: 2)
!2370 = !DILocation(line: 868, column: 20, scope: !2185)
!2371 = !DILocation(line: 868, column: 22, scope: !2185, atomGroup: 44, atomRank: 1)
!2372 = !DILocation(line: 869, column: 33, scope: !2185)
!2373 = !DILocation(line: 869, column: 27, scope: !2185)
!2374 = !DILocation(line: 869, column: 52, scope: !2185)
!2375 = !DILocation(line: 869, column: 50, scope: !2185, atomGroup: 45, atomRank: 2)
!2376 = !DILocation(line: 869, column: 13, scope: !2185)
!2377 = !DILocation(line: 869, column: 25, scope: !2185, atomGroup: 45, atomRank: 1)
!2378 = !DILocation(line: 870, column: 27, scope: !2185)
!2379 = !DILocation(line: 870, column: 52, scope: !2185)
!2380 = !DILocation(line: 870, column: 50, scope: !2185, atomGroup: 46, atomRank: 2)
!2381 = !DILocation(line: 870, column: 23, scope: !2185)
!2382 = !DILocation(line: 870, column: 25, scope: !2185, atomGroup: 46, atomRank: 1)
!2383 = !DILocation(line: 871, column: 33, scope: !2185)
!2384 = !DILocation(line: 871, column: 27, scope: !2185)
!2385 = !DILocation(line: 871, column: 52, scope: !2185)
!2386 = !DILocation(line: 871, column: 50, scope: !2185, atomGroup: 47, atomRank: 2)
!2387 = !DILocation(line: 871, column: 13, scope: !2185)
!2388 = !DILocation(line: 871, column: 25, scope: !2185, atomGroup: 47, atomRank: 1)
!2389 = !DILocation(line: 872, column: 27, scope: !2185)
!2390 = !DILocation(line: 872, column: 52, scope: !2185)
!2391 = !DILocation(line: 872, column: 50, scope: !2185, atomGroup: 48, atomRank: 2)
!2392 = !DILocation(line: 872, column: 23, scope: !2185)
!2393 = !DILocation(line: 872, column: 25, scope: !2185, atomGroup: 48, atomRank: 1)
!2394 = !DILocation(line: 873, column: 33, scope: !2185)
!2395 = !DILocation(line: 873, column: 27, scope: !2185)
!2396 = !DILocation(line: 873, column: 52, scope: !2185)
!2397 = !DILocation(line: 873, column: 50, scope: !2185, atomGroup: 49, atomRank: 2)
!2398 = !DILocation(line: 873, column: 13, scope: !2185)
!2399 = !DILocation(line: 873, column: 25, scope: !2185, atomGroup: 49, atomRank: 1)
!2400 = !DILocation(line: 874, column: 27, scope: !2185)
!2401 = !DILocation(line: 874, column: 52, scope: !2185)
!2402 = !DILocation(line: 874, column: 50, scope: !2185, atomGroup: 50, atomRank: 2)
!2403 = !DILocation(line: 874, column: 23, scope: !2185)
!2404 = !DILocation(line: 874, column: 25, scope: !2185, atomGroup: 50, atomRank: 1)
!2405 = !DILocation(line: 875, column: 35, scope: !2185)
!2406 = !DILocation(line: 875, column: 29, scope: !2185)
!2407 = !DILocation(line: 875, column: 54, scope: !2185)
!2408 = !DILocation(line: 875, column: 52, scope: !2185, atomGroup: 51, atomRank: 2)
!2409 = !DILocation(line: 875, column: 25, scope: !2185)
!2410 = !DILocation(line: 875, column: 27, scope: !2185, atomGroup: 51, atomRank: 1)
!2411 = !DILocation(line: 876, column: 30, scope: !2185)
!2412 = !DILocation(line: 876, column: 24, scope: !2185)
!2413 = !DILocation(line: 876, column: 44, scope: !2185)
!2414 = !DILocation(line: 876, column: 42, scope: !2185, atomGroup: 52, atomRank: 2)
!2415 = !DILocation(line: 876, column: 20, scope: !2185)
!2416 = !DILocation(line: 876, column: 22, scope: !2185, atomGroup: 52, atomRank: 1)
!2417 = !DILocation(line: 877, column: 30, scope: !2185)
!2418 = !DILocation(line: 877, column: 24, scope: !2185)
!2419 = !DILocation(line: 877, column: 44, scope: !2185)
!2420 = !DILocation(line: 877, column: 42, scope: !2185, atomGroup: 53, atomRank: 2)
!2421 = !DILocation(line: 877, column: 20, scope: !2185)
!2422 = !DILocation(line: 877, column: 22, scope: !2185, atomGroup: 53, atomRank: 1)
!2423 = !DILocation(line: 878, column: 23, scope: !2185)
!2424 = !DILocation(line: 878, column: 32, scope: !2185)
!2425 = !DILocation(line: 878, column: 31, scope: !2185)
!2426 = !DILocation(line: 878, column: 51, scope: !2185)
!2427 = !DILocation(line: 878, column: 50, scope: !2185)
!2428 = !DILocation(line: 878, column: 9, scope: !2185)
!2429 = !DILocation(line: 879, column: 23, scope: !2185)
!2430 = !DILocation(line: 879, column: 41, scope: !2185)
!2431 = !DILocation(line: 879, column: 35, scope: !2185)
!2432 = !DILocation(line: 879, column: 34, scope: !2185)
!2433 = !DILocation(line: 879, column: 57, scope: !2185)
!2434 = !DILocation(line: 879, column: 56, scope: !2185)
!2435 = !DILocation(line: 879, column: 9, scope: !2185)
!2436 = !DILocation(line: 880, column: 23, scope: !2185)
!2437 = !DILocation(line: 880, column: 43, scope: !2185)
!2438 = !DILocation(line: 880, column: 37, scope: !2185)
!2439 = !DILocation(line: 880, column: 36, scope: !2185)
!2440 = !DILocation(line: 880, column: 61, scope: !2185)
!2441 = !DILocation(line: 880, column: 60, scope: !2185)
!2442 = !DILocation(line: 880, column: 9, scope: !2185)
!2443 = !DILocation(line: 881, column: 23, scope: !2185)
!2444 = !DILocation(line: 881, column: 46, scope: !2185)
!2445 = !DILocation(line: 881, column: 40, scope: !2185)
!2446 = !DILocation(line: 881, column: 39, scope: !2185)
!2447 = !DILocation(line: 881, column: 67, scope: !2185)
!2448 = !DILocation(line: 881, column: 66, scope: !2185)
!2449 = !DILocation(line: 881, column: 9, scope: !2185)
!2450 = !DILocation(line: 882, column: 5, scope: !2185)
!2451 = !DILocation(line: 883, column: 1, scope: !2145, atomGroup: 54, atomRank: 1)
!2452 = !DISubprogram(name: "Vec4_Sub", scope: !5, file: !5, line: 119, type: !980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2453 = distinct !DISubprogram(name: "EftPart10_UpdateKeys", scope: !5, file: !5, line: 889, type: !1927, scopeLine: 889, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2454, keyInstructions: true)
!2454 = !{!2455, !2456, !2457, !2458, !2459, !2460, !2461}
!2455 = !DILocalVariable(name: "em", arg: 1, scope: !2453, file: !5, line: 889, type: !256)
!2456 = !DILocalVariable(name: "tmp", scope: !2453, file: !5, line: 890, type: !57)
!2457 = !DILocalVariable(name: "seg", scope: !2453, file: !5, line: 891, type: !128)
!2458 = !DILocalVariable(name: "def", scope: !2453, file: !5, line: 892, type: !268)
!2459 = !DILocalVariable(name: "def2", scope: !2453, file: !5, line: 893, type: !330)
!2460 = !DILocalVariable(name: "t", scope: !2453, file: !5, line: 894, type: !37)
!2461 = !DILocalVariable(name: "p", scope: !2453, file: !5, line: 895, type: !56)
!2462 = distinct !DIAssignID()
!2463 = !DILocation(line: 0, scope: !2453)
!2464 = !DILocation(line: 890, column: 5, scope: !2453)
!2465 = !DILocation(line: 892, column: 45, scope: !2453)
!2466 = !DILocation(line: 892, column: 45, scope: !2453, atomGroup: 1, atomRank: 2)
!2467 = !DILocation(line: 893, column: 47, scope: !2453)
!2468 = !DILocation(line: 893, column: 47, scope: !2453, atomGroup: 2, atomRank: 2)
!2469 = !DILocation(line: 897, column: 5, scope: !2453)
!2470 = !DILocation(line: 899, column: 15, scope: !2471)
!2471 = distinct !DILexicalBlock(scope: !2453, file: !5, line: 899, column: 9)
!2472 = !DILocation(line: 899, column: 21, scope: !2471)
!2473 = !DILocation(line: 899, column: 21, scope: !2471, atomGroup: 5, atomRank: 2)
!2474 = !DILocation(line: 0, scope: !2471)
!2475 = !DILocation(line: 899, column: 9, scope: !2471, atomGroup: 5, atomRank: 1)
!2476 = !DILocation(line: 900, column: 21, scope: !2477, atomGroup: 6, atomRank: 2)
!2477 = distinct !DILexicalBlock(scope: !2471, file: !5, line: 899, column: 33)
!2478 = !DILocation(line: 901, column: 5, scope: !2477)
!2479 = !DILocation(line: 903, column: 22, scope: !2480)
!2480 = distinct !DILexicalBlock(scope: !2471, file: !5, line: 901, column: 12)
!2481 = !DILocation(line: 903, column: 43, scope: !2480)
!2482 = !DILocation(line: 903, column: 51, scope: !2480)
!2483 = !DILocation(line: 903, column: 36, scope: !2480, atomGroup: 8, atomRank: 2)
!2484 = !DILocation(line: 905, column: 12, scope: !2453, atomGroup: 10, atomRank: 2)
!2485 = !DILocation(line: 905, column: 9, scope: !2453, atomGroup: 10, atomRank: 1)
!2486 = !DILocation(line: 906, column: 20, scope: !2453)
!2487 = !DILocation(line: 906, column: 44, scope: !2453)
!2488 = !DILocation(line: 906, column: 40, scope: !2453)
!2489 = !DILocation(line: 906, column: 53, scope: !2453)
!2490 = !DILocation(line: 906, column: 38, scope: !2453, atomGroup: 12, atomRank: 2)
!2491 = !DILocation(line: 906, column: 9, scope: !2453)
!2492 = !DILocation(line: 906, column: 18, scope: !2453, atomGroup: 12, atomRank: 1)
!2493 = !DILocation(line: 907, column: 20, scope: !2453)
!2494 = !DILocation(line: 907, column: 40, scope: !2453)
!2495 = !DILocation(line: 907, column: 53, scope: !2453)
!2496 = !DILocation(line: 907, column: 38, scope: !2453, atomGroup: 13, atomRank: 2)
!2497 = !DILocation(line: 907, column: 5, scope: !2453)
!2498 = !DILocation(line: 907, column: 18, scope: !2453, atomGroup: 13, atomRank: 1)
!2499 = !DILocation(line: 908, column: 20, scope: !2453)
!2500 = !DILocation(line: 908, column: 40, scope: !2453)
!2501 = !DILocation(line: 908, column: 53, scope: !2453)
!2502 = !DILocation(line: 908, column: 38, scope: !2453, atomGroup: 14, atomRank: 2)
!2503 = !DILocation(line: 908, column: 5, scope: !2453)
!2504 = !DILocation(line: 908, column: 18, scope: !2453, atomGroup: 14, atomRank: 1)
!2505 = !DILocation(line: 909, column: 30, scope: !2453)
!2506 = !DILocation(line: 909, column: 25, scope: !2453)
!2507 = !DILocation(line: 909, column: 54, scope: !2453)
!2508 = !DILocation(line: 909, column: 50, scope: !2453)
!2509 = !DILocation(line: 909, column: 68, scope: !2453)
!2510 = !DILocation(line: 909, column: 48, scope: !2453, atomGroup: 15, atomRank: 2)
!2511 = !DILocation(line: 909, column: 9, scope: !2453)
!2512 = !DILocation(line: 909, column: 23, scope: !2453, atomGroup: 15, atomRank: 1)
!2513 = !DILocation(line: 910, column: 25, scope: !2453)
!2514 = !DILocation(line: 910, column: 50, scope: !2453)
!2515 = !DILocation(line: 910, column: 68, scope: !2453)
!2516 = !DILocation(line: 910, column: 48, scope: !2453, atomGroup: 16, atomRank: 2)
!2517 = !DILocation(line: 910, column: 5, scope: !2453)
!2518 = !DILocation(line: 910, column: 23, scope: !2453, atomGroup: 16, atomRank: 1)
!2519 = !DILocation(line: 911, column: 25, scope: !2453)
!2520 = !DILocation(line: 911, column: 50, scope: !2453)
!2521 = !DILocation(line: 911, column: 68, scope: !2453)
!2522 = !DILocation(line: 911, column: 48, scope: !2453, atomGroup: 17, atomRank: 2)
!2523 = !DILocation(line: 911, column: 5, scope: !2453)
!2524 = !DILocation(line: 911, column: 23, scope: !2453, atomGroup: 17, atomRank: 1)
!2525 = !DILocation(line: 912, column: 24, scope: !2453)
!2526 = !DILocation(line: 912, column: 19, scope: !2453)
!2527 = !DILocation(line: 912, column: 41, scope: !2453)
!2528 = !DILocation(line: 912, column: 47, scope: !2453)
!2529 = !DILocation(line: 912, column: 49, scope: !2453)
!2530 = !DILocation(line: 912, column: 35, scope: !2453, atomGroup: 18, atomRank: 2)
!2531 = !DILocation(line: 912, column: 17, scope: !2453, atomGroup: 18, atomRank: 1)
!2532 = !DILocation(line: 913, column: 29, scope: !2453)
!2533 = !DILocation(line: 913, column: 24, scope: !2453)
!2534 = !DILocation(line: 913, column: 51, scope: !2453)
!2535 = !DILocation(line: 913, column: 62, scope: !2453)
!2536 = !DILocation(line: 913, column: 64, scope: !2453)
!2537 = !DILocation(line: 913, column: 45, scope: !2453, atomGroup: 19, atomRank: 2)
!2538 = !DILocation(line: 913, column: 22, scope: !2453, atomGroup: 19, atomRank: 1)
!2539 = !DILocation(line: 914, column: 24, scope: !2453)
!2540 = !DILocation(line: 914, column: 19, scope: !2453)
!2541 = !DILocation(line: 914, column: 41, scope: !2453)
!2542 = !DILocation(line: 914, column: 47, scope: !2453)
!2543 = !DILocation(line: 914, column: 49, scope: !2453)
!2544 = !DILocation(line: 914, column: 35, scope: !2453, atomGroup: 20, atomRank: 2)
!2545 = !DILocation(line: 914, column: 17, scope: !2453, atomGroup: 20, atomRank: 1)
!2546 = !DILocation(line: 915, column: 24, scope: !2453)
!2547 = !DILocation(line: 915, column: 19, scope: !2453)
!2548 = !DILocation(line: 915, column: 41, scope: !2453)
!2549 = !DILocation(line: 915, column: 47, scope: !2453)
!2550 = !DILocation(line: 915, column: 49, scope: !2453)
!2551 = !DILocation(line: 915, column: 35, scope: !2453, atomGroup: 21, atomRank: 2)
!2552 = !DILocation(line: 915, column: 17, scope: !2453, atomGroup: 21, atomRank: 1)
!2553 = !DILocation(line: 916, column: 23, scope: !2453)
!2554 = !DILocation(line: 916, column: 18, scope: !2453)
!2555 = !DILocation(line: 916, column: 39, scope: !2453)
!2556 = !DILocation(line: 916, column: 44, scope: !2453)
!2557 = !DILocation(line: 916, column: 46, scope: !2453)
!2558 = !DILocation(line: 916, column: 33, scope: !2453, atomGroup: 22, atomRank: 2)
!2559 = !DILocation(line: 916, column: 16, scope: !2453, atomGroup: 22, atomRank: 1)
!2560 = !DILocation(line: 917, column: 24, scope: !2453)
!2561 = !DILocation(line: 917, column: 19, scope: !2453)
!2562 = !DILocation(line: 917, column: 41, scope: !2453)
!2563 = !DILocation(line: 917, column: 47, scope: !2453)
!2564 = !DILocation(line: 917, column: 49, scope: !2453)
!2565 = !DILocation(line: 917, column: 35, scope: !2453, atomGroup: 23, atomRank: 2)
!2566 = !DILocation(line: 917, column: 17, scope: !2453, atomGroup: 23, atomRank: 1)
!2567 = !DILocation(line: 918, column: 24, scope: !2453)
!2568 = !DILocation(line: 918, column: 19, scope: !2453)
!2569 = !DILocation(line: 918, column: 41, scope: !2453)
!2570 = !DILocation(line: 918, column: 47, scope: !2453)
!2571 = !DILocation(line: 918, column: 49, scope: !2453)
!2572 = !DILocation(line: 918, column: 35, scope: !2453, atomGroup: 24, atomRank: 2)
!2573 = !DILocation(line: 918, column: 17, scope: !2453, atomGroup: 24, atomRank: 1)
!2574 = !DILocation(line: 919, column: 28, scope: !2453)
!2575 = !DILocation(line: 919, column: 23, scope: !2453)
!2576 = !DILocation(line: 919, column: 49, scope: !2453)
!2577 = !DILocation(line: 919, column: 59, scope: !2453)
!2578 = !DILocation(line: 919, column: 61, scope: !2453)
!2579 = !DILocation(line: 919, column: 43, scope: !2453, atomGroup: 25, atomRank: 2)
!2580 = !DILocation(line: 919, column: 21, scope: !2453, atomGroup: 25, atomRank: 1)
!2581 = !DILocation(line: 920, column: 24, scope: !2453)
!2582 = !DILocation(line: 920, column: 19, scope: !2453)
!2583 = !DILocation(line: 920, column: 41, scope: !2453)
!2584 = !DILocation(line: 920, column: 47, scope: !2453)
!2585 = !DILocation(line: 920, column: 49, scope: !2453)
!2586 = !DILocation(line: 920, column: 35, scope: !2453, atomGroup: 26, atomRank: 2)
!2587 = !DILocation(line: 920, column: 17, scope: !2453, atomGroup: 26, atomRank: 1)
!2588 = !DILocation(line: 921, column: 25, scope: !2453)
!2589 = !DILocation(line: 921, column: 20, scope: !2453)
!2590 = !DILocation(line: 921, column: 43, scope: !2453)
!2591 = !DILocation(line: 921, column: 50, scope: !2453)
!2592 = !DILocation(line: 921, column: 52, scope: !2453)
!2593 = !DILocation(line: 921, column: 37, scope: !2453, atomGroup: 27, atomRank: 2)
!2594 = !DILocation(line: 921, column: 18, scope: !2453, atomGroup: 27, atomRank: 1)
!2595 = !DILocation(line: 922, column: 24, scope: !2453)
!2596 = !DILocation(line: 922, column: 19, scope: !2453)
!2597 = !DILocation(line: 922, column: 41, scope: !2453)
!2598 = !DILocation(line: 922, column: 47, scope: !2453)
!2599 = !DILocation(line: 922, column: 49, scope: !2453)
!2600 = !DILocation(line: 922, column: 35, scope: !2453, atomGroup: 28, atomRank: 2)
!2601 = !DILocation(line: 922, column: 17, scope: !2453, atomGroup: 28, atomRank: 1)
!2602 = !DILocation(line: 923, column: 25, scope: !2453)
!2603 = !DILocation(line: 923, column: 20, scope: !2453)
!2604 = !DILocation(line: 923, column: 43, scope: !2453)
!2605 = !DILocation(line: 923, column: 50, scope: !2453)
!2606 = !DILocation(line: 923, column: 52, scope: !2453)
!2607 = !DILocation(line: 923, column: 37, scope: !2453, atomGroup: 29, atomRank: 2)
!2608 = !DILocation(line: 923, column: 18, scope: !2453, atomGroup: 29, atomRank: 1)
!2609 = !DILocation(line: 924, column: 24, scope: !2453)
!2610 = !DILocation(line: 924, column: 19, scope: !2453)
!2611 = !DILocation(line: 924, column: 41, scope: !2453)
!2612 = !DILocation(line: 924, column: 47, scope: !2453)
!2613 = !DILocation(line: 924, column: 49, scope: !2453)
!2614 = !DILocation(line: 924, column: 35, scope: !2453, atomGroup: 30, atomRank: 2)
!2615 = !DILocation(line: 924, column: 17, scope: !2453, atomGroup: 30, atomRank: 1)
!2616 = !DILocation(line: 925, column: 29, scope: !2453)
!2617 = !DILocation(line: 925, column: 24, scope: !2453)
!2618 = !DILocation(line: 925, column: 51, scope: !2453)
!2619 = !DILocation(line: 925, column: 62, scope: !2453)
!2620 = !DILocation(line: 925, column: 64, scope: !2453)
!2621 = !DILocation(line: 925, column: 45, scope: !2453, atomGroup: 31, atomRank: 2)
!2622 = !DILocation(line: 925, column: 22, scope: !2453, atomGroup: 31, atomRank: 1)
!2623 = !DILocation(line: 926, column: 28, scope: !2453)
!2624 = !DILocation(line: 926, column: 23, scope: !2453)
!2625 = !DILocation(line: 926, column: 49, scope: !2453)
!2626 = !DILocation(line: 926, column: 59, scope: !2453)
!2627 = !DILocation(line: 926, column: 61, scope: !2453)
!2628 = !DILocation(line: 926, column: 43, scope: !2453, atomGroup: 32, atomRank: 2)
!2629 = !DILocation(line: 926, column: 21, scope: !2453, atomGroup: 32, atomRank: 1)
!2630 = !DILocation(line: 927, column: 25, scope: !2453)
!2631 = !DILocation(line: 927, column: 20, scope: !2453)
!2632 = !DILocation(line: 927, column: 43, scope: !2453)
!2633 = !DILocation(line: 927, column: 50, scope: !2453)
!2634 = !DILocation(line: 927, column: 52, scope: !2453)
!2635 = !DILocation(line: 927, column: 37, scope: !2453, atomGroup: 33, atomRank: 2)
!2636 = !DILocation(line: 927, column: 18, scope: !2453, atomGroup: 33, atomRank: 1)
!2637 = !DILocation(line: 928, column: 25, scope: !2453)
!2638 = !DILocation(line: 928, column: 20, scope: !2453)
!2639 = !DILocation(line: 928, column: 43, scope: !2453)
!2640 = !DILocation(line: 928, column: 50, scope: !2453)
!2641 = !DILocation(line: 928, column: 52, scope: !2453)
!2642 = !DILocation(line: 928, column: 37, scope: !2453, atomGroup: 34, atomRank: 2)
!2643 = !DILocation(line: 928, column: 18, scope: !2453, atomGroup: 34, atomRank: 1)
!2644 = !DILocation(line: 929, column: 25, scope: !2453)
!2645 = !DILocation(line: 929, column: 20, scope: !2453)
!2646 = !DILocation(line: 929, column: 43, scope: !2453)
!2647 = !DILocation(line: 929, column: 50, scope: !2453)
!2648 = !DILocation(line: 929, column: 52, scope: !2453)
!2649 = !DILocation(line: 929, column: 37, scope: !2453, atomGroup: 35, atomRank: 2)
!2650 = !DILocation(line: 929, column: 18, scope: !2453, atomGroup: 35, atomRank: 1)
!2651 = !DILocation(line: 930, column: 25, scope: !2453)
!2652 = !DILocation(line: 930, column: 20, scope: !2453)
!2653 = !DILocation(line: 930, column: 43, scope: !2453)
!2654 = !DILocation(line: 930, column: 50, scope: !2453)
!2655 = !DILocation(line: 930, column: 52, scope: !2453)
!2656 = !DILocation(line: 930, column: 37, scope: !2453, atomGroup: 36, atomRank: 2)
!2657 = !DILocation(line: 930, column: 18, scope: !2453, atomGroup: 36, atomRank: 1)
!2658 = !DILocation(line: 931, column: 23, scope: !2453)
!2659 = !DILocation(line: 931, column: 18, scope: !2453)
!2660 = !DILocation(line: 931, column: 39, scope: !2453)
!2661 = !DILocation(line: 931, column: 44, scope: !2453)
!2662 = !DILocation(line: 931, column: 46, scope: !2453)
!2663 = !DILocation(line: 931, column: 33, scope: !2453, atomGroup: 37, atomRank: 2)
!2664 = !DILocation(line: 931, column: 16, scope: !2453, atomGroup: 37, atomRank: 1)
!2665 = !DILocation(line: 932, column: 28, scope: !2453)
!2666 = !DILocation(line: 932, column: 23, scope: !2453)
!2667 = !DILocation(line: 932, column: 49, scope: !2453)
!2668 = !DILocation(line: 932, column: 59, scope: !2453)
!2669 = !DILocation(line: 932, column: 61, scope: !2453)
!2670 = !DILocation(line: 932, column: 43, scope: !2453, atomGroup: 38, atomRank: 2)
!2671 = !DILocation(line: 932, column: 21, scope: !2453, atomGroup: 38, atomRank: 1)
!2672 = !DILocation(line: 933, column: 25, scope: !2453)
!2673 = !DILocation(line: 933, column: 20, scope: !2453)
!2674 = !DILocation(line: 933, column: 43, scope: !2453)
!2675 = !DILocation(line: 933, column: 50, scope: !2453)
!2676 = !DILocation(line: 933, column: 52, scope: !2453)
!2677 = !DILocation(line: 933, column: 37, scope: !2453, atomGroup: 39, atomRank: 2)
!2678 = !DILocation(line: 933, column: 18, scope: !2453, atomGroup: 39, atomRank: 1)
!2679 = !DILocation(line: 934, column: 25, scope: !2453)
!2680 = !DILocation(line: 934, column: 20, scope: !2453)
!2681 = !DILocation(line: 934, column: 43, scope: !2453)
!2682 = !DILocation(line: 934, column: 50, scope: !2453)
!2683 = !DILocation(line: 934, column: 52, scope: !2453)
!2684 = !DILocation(line: 934, column: 37, scope: !2453, atomGroup: 40, atomRank: 2)
!2685 = !DILocation(line: 934, column: 18, scope: !2453, atomGroup: 40, atomRank: 1)
!2686 = !DILocation(line: 935, column: 25, scope: !2453)
!2687 = !DILocation(line: 935, column: 20, scope: !2453)
!2688 = !DILocation(line: 935, column: 46, scope: !2453)
!2689 = !DILocation(line: 935, column: 54, scope: !2453)
!2690 = !DILocation(line: 935, column: 56, scope: !2453)
!2691 = !DILocation(line: 935, column: 40, scope: !2453, atomGroup: 41, atomRank: 2)
!2692 = !DILocation(line: 935, column: 9, scope: !2453)
!2693 = !DILocation(line: 935, column: 18, scope: !2453, atomGroup: 41, atomRank: 1)
!2694 = !DILocation(line: 936, column: 20, scope: !2453)
!2695 = !DILocation(line: 936, column: 54, scope: !2453)
!2696 = !DILocation(line: 936, column: 56, scope: !2453)
!2697 = !DILocation(line: 936, column: 40, scope: !2453, atomGroup: 42, atomRank: 2)
!2698 = !DILocation(line: 936, column: 16, scope: !2453)
!2699 = !DILocation(line: 936, column: 18, scope: !2453, atomGroup: 42, atomRank: 1)
!2700 = !DILocation(line: 937, column: 25, scope: !2453)
!2701 = !DILocation(line: 937, column: 20, scope: !2453)
!2702 = !DILocation(line: 937, column: 43, scope: !2453)
!2703 = !DILocation(line: 937, column: 50, scope: !2453)
!2704 = !DILocation(line: 937, column: 52, scope: !2453)
!2705 = !DILocation(line: 937, column: 37, scope: !2453, atomGroup: 43, atomRank: 2)
!2706 = !DILocation(line: 937, column: 18, scope: !2453, atomGroup: 43, atomRank: 1)
!2707 = !DILocation(line: 938, column: 28, scope: !2453)
!2708 = !DILocation(line: 938, column: 22, scope: !2453)
!2709 = !DILocation(line: 938, column: 51, scope: !2453)
!2710 = !DILocation(line: 938, column: 61, scope: !2453)
!2711 = !DILocation(line: 938, column: 63, scope: !2453)
!2712 = !DILocation(line: 938, column: 45, scope: !2453, atomGroup: 44, atomRank: 2)
!2713 = !DILocation(line: 938, column: 9, scope: !2453)
!2714 = !DILocation(line: 938, column: 20, scope: !2453, atomGroup: 44, atomRank: 1)
!2715 = !DILocation(line: 939, column: 22, scope: !2453)
!2716 = !DILocation(line: 939, column: 61, scope: !2453)
!2717 = !DILocation(line: 939, column: 63, scope: !2453)
!2718 = !DILocation(line: 939, column: 45, scope: !2453, atomGroup: 45, atomRank: 2)
!2719 = !DILocation(line: 939, column: 18, scope: !2453)
!2720 = !DILocation(line: 939, column: 20, scope: !2453, atomGroup: 45, atomRank: 1)
!2721 = !DILocation(line: 940, column: 28, scope: !2453)
!2722 = !DILocation(line: 940, column: 22, scope: !2453)
!2723 = !DILocation(line: 940, column: 51, scope: !2453)
!2724 = !DILocation(line: 940, column: 61, scope: !2453)
!2725 = !DILocation(line: 940, column: 63, scope: !2453)
!2726 = !DILocation(line: 940, column: 45, scope: !2453, atomGroup: 46, atomRank: 2)
!2727 = !DILocation(line: 940, column: 9, scope: !2453)
!2728 = !DILocation(line: 940, column: 20, scope: !2453, atomGroup: 46, atomRank: 1)
!2729 = !DILocation(line: 941, column: 22, scope: !2453)
!2730 = !DILocation(line: 941, column: 61, scope: !2453)
!2731 = !DILocation(line: 941, column: 63, scope: !2453)
!2732 = !DILocation(line: 941, column: 45, scope: !2453, atomGroup: 47, atomRank: 2)
!2733 = !DILocation(line: 941, column: 18, scope: !2453)
!2734 = !DILocation(line: 941, column: 20, scope: !2453, atomGroup: 47, atomRank: 1)
!2735 = !DILocation(line: 942, column: 28, scope: !2453)
!2736 = !DILocation(line: 942, column: 22, scope: !2453)
!2737 = !DILocation(line: 942, column: 51, scope: !2453)
!2738 = !DILocation(line: 942, column: 61, scope: !2453)
!2739 = !DILocation(line: 942, column: 63, scope: !2453)
!2740 = !DILocation(line: 942, column: 45, scope: !2453, atomGroup: 48, atomRank: 2)
!2741 = !DILocation(line: 942, column: 9, scope: !2453)
!2742 = !DILocation(line: 942, column: 20, scope: !2453, atomGroup: 48, atomRank: 1)
!2743 = !DILocation(line: 943, column: 22, scope: !2453)
!2744 = !DILocation(line: 943, column: 61, scope: !2453)
!2745 = !DILocation(line: 943, column: 63, scope: !2453)
!2746 = !DILocation(line: 943, column: 45, scope: !2453, atomGroup: 49, atomRank: 2)
!2747 = !DILocation(line: 943, column: 18, scope: !2453)
!2748 = !DILocation(line: 943, column: 20, scope: !2453, atomGroup: 49, atomRank: 1)
!2749 = !DILocation(line: 944, column: 31, scope: !2453)
!2750 = !DILocation(line: 944, column: 25, scope: !2453)
!2751 = !DILocation(line: 944, column: 54, scope: !2453)
!2752 = !DILocation(line: 944, column: 66, scope: !2453)
!2753 = !DILocation(line: 944, column: 68, scope: !2453)
!2754 = !DILocation(line: 944, column: 48, scope: !2453, atomGroup: 50, atomRank: 2)
!2755 = !DILocation(line: 944, column: 23, scope: !2453, atomGroup: 50, atomRank: 1)
!2756 = !DILocation(line: 945, column: 26, scope: !2453)
!2757 = !DILocation(line: 945, column: 20, scope: !2453)
!2758 = !DILocation(line: 945, column: 44, scope: !2453)
!2759 = !DILocation(line: 945, column: 51, scope: !2453)
!2760 = !DILocation(line: 945, column: 53, scope: !2453)
!2761 = !DILocation(line: 945, column: 38, scope: !2453, atomGroup: 51, atomRank: 2)
!2762 = !DILocation(line: 945, column: 18, scope: !2453, atomGroup: 51, atomRank: 1)
!2763 = !DILocation(line: 946, column: 26, scope: !2453)
!2764 = !DILocation(line: 946, column: 20, scope: !2453)
!2765 = !DILocation(line: 946, column: 44, scope: !2453)
!2766 = !DILocation(line: 946, column: 51, scope: !2453)
!2767 = !DILocation(line: 946, column: 53, scope: !2453)
!2768 = !DILocation(line: 946, column: 38, scope: !2453, atomGroup: 52, atomRank: 2)
!2769 = !DILocation(line: 946, column: 18, scope: !2453, atomGroup: 52, atomRank: 1)
!2770 = !DILocation(line: 947, column: 24, scope: !2453)
!2771 = !DILocation(line: 947, column: 5, scope: !2453)
!2772 = !DILocation(line: 948, column: 19, scope: !2453)
!2773 = !DILocation(line: 948, column: 27, scope: !2453)
!2774 = !DILocation(line: 948, column: 26, scope: !2453)
!2775 = !DILocation(line: 948, column: 5, scope: !2453)
!2776 = !DILocation(line: 949, column: 24, scope: !2453)
!2777 = !DILocation(line: 949, column: 5, scope: !2453)
!2778 = !DILocation(line: 950, column: 19, scope: !2453)
!2779 = !DILocation(line: 950, column: 36, scope: !2453)
!2780 = !DILocation(line: 950, column: 30, scope: !2453)
!2781 = !DILocation(line: 950, column: 29, scope: !2453)
!2782 = !DILocation(line: 950, column: 5, scope: !2453)
!2783 = !DILocation(line: 951, column: 24, scope: !2453)
!2784 = !DILocation(line: 951, column: 5, scope: !2453)
!2785 = !DILocation(line: 952, column: 19, scope: !2453)
!2786 = !DILocation(line: 952, column: 38, scope: !2453)
!2787 = !DILocation(line: 952, column: 32, scope: !2453)
!2788 = !DILocation(line: 952, column: 31, scope: !2453)
!2789 = !DILocation(line: 952, column: 5, scope: !2453)
!2790 = !DILocation(line: 953, column: 24, scope: !2453)
!2791 = !DILocation(line: 953, column: 5, scope: !2453)
!2792 = !DILocation(line: 954, column: 19, scope: !2453)
!2793 = !DILocation(line: 954, column: 41, scope: !2453)
!2794 = !DILocation(line: 954, column: 35, scope: !2453)
!2795 = !DILocation(line: 954, column: 34, scope: !2453)
!2796 = !DILocation(line: 954, column: 5, scope: !2453)
!2797 = !DILocation(line: 955, column: 1, scope: !2453)
!2798 = !DILocation(line: 955, column: 1, scope: !2453, atomGroup: 53, atomRank: 1)
!2799 = !DISubprogram(name: "memset", scope: !5, file: !5, line: 108, type: !2800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2800 = !DISubroutineType(types: !2801)
!2801 = !{!2802, !2802, !128, !9}
!2802 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!2803 = !DISubprogram(name: "Vec3_Scale", scope: !5, file: !5, line: 121, type: !2804, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2804 = !DISubroutineType(types: !2805)
!2805 = !{null, !948, !948, !37}
!2806 = !DISubprogram(name: "Vec4_Add", scope: !5, file: !5, line: 117, type: !980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2807 = distinct !DISubprogram(name: "EftPart10_SetKey", scope: !5, file: !5, line: 958, type: !2808, scopeLine: 958, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2810, keyInstructions: true)
!2808 = !DISubroutineType(types: !2809)
!2809 = !{null, !256, !128}
!2810 = !{!2811, !2812, !2813, !2814}
!2811 = !DILocalVariable(name: "em", arg: 1, scope: !2807, file: !5, line: 958, type: !256)
!2812 = !DILocalVariable(name: "idx", arg: 2, scope: !2807, file: !5, line: 958, type: !128)
!2813 = !DILocalVariable(name: "def", scope: !2807, file: !5, line: 959, type: !268)
!2814 = !DILocalVariable(name: "def2", scope: !2807, file: !5, line: 960, type: !330)
!2815 = !DILocation(line: 0, scope: !2807)
!2816 = !DILocation(line: 959, column: 45, scope: !2807)
!2817 = !DILocation(line: 959, column: 45, scope: !2807, atomGroup: 1, atomRank: 2)
!2818 = !DILocation(line: 962, column: 20, scope: !2807)
!2819 = !DILocation(line: 962, column: 20, scope: !2807, atomGroup: 2, atomRank: 2)
!2820 = !DILocation(line: 962, column: 9, scope: !2807)
!2821 = !DILocation(line: 962, column: 18, scope: !2807, atomGroup: 2, atomRank: 1)
!2822 = !DILocation(line: 963, column: 20, scope: !2807)
!2823 = !DILocation(line: 963, column: 20, scope: !2807, atomGroup: 3, atomRank: 2)
!2824 = !DILocation(line: 963, column: 5, scope: !2807)
!2825 = !DILocation(line: 963, column: 18, scope: !2807, atomGroup: 3, atomRank: 1)
!2826 = !DILocation(line: 964, column: 20, scope: !2807)
!2827 = !DILocation(line: 964, column: 20, scope: !2807, atomGroup: 4, atomRank: 2)
!2828 = !DILocation(line: 964, column: 5, scope: !2807)
!2829 = !DILocation(line: 964, column: 18, scope: !2807, atomGroup: 4, atomRank: 1)
!2830 = !DILocation(line: 965, column: 30, scope: !2807)
!2831 = !DILocation(line: 965, column: 25, scope: !2807)
!2832 = !DILocation(line: 965, column: 25, scope: !2807, atomGroup: 5, atomRank: 2)
!2833 = !DILocation(line: 965, column: 9, scope: !2807)
!2834 = !DILocation(line: 965, column: 23, scope: !2807, atomGroup: 5, atomRank: 1)
!2835 = !DILocation(line: 966, column: 25, scope: !2807)
!2836 = !DILocation(line: 966, column: 25, scope: !2807, atomGroup: 6, atomRank: 2)
!2837 = !DILocation(line: 966, column: 5, scope: !2807)
!2838 = !DILocation(line: 966, column: 23, scope: !2807, atomGroup: 6, atomRank: 1)
!2839 = !DILocation(line: 967, column: 25, scope: !2807)
!2840 = !DILocation(line: 967, column: 25, scope: !2807, atomGroup: 7, atomRank: 2)
!2841 = !DILocation(line: 967, column: 5, scope: !2807)
!2842 = !DILocation(line: 967, column: 23, scope: !2807, atomGroup: 7, atomRank: 1)
!2843 = !DILocation(line: 968, column: 16, scope: !2807)
!2844 = !DILocation(line: 968, column: 16, scope: !2807, atomGroup: 8, atomRank: 2)
!2845 = !DILocation(line: 969, column: 24, scope: !2807)
!2846 = !DILocation(line: 969, column: 19, scope: !2807)
!2847 = !DILocation(line: 969, column: 19, scope: !2807, atomGroup: 9, atomRank: 2)
!2848 = !DILocation(line: 969, column: 9, scope: !2807)
!2849 = !DILocation(line: 969, column: 17, scope: !2807, atomGroup: 9, atomRank: 1)
!2850 = !DILocation(line: 970, column: 29, scope: !2807)
!2851 = !DILocation(line: 970, column: 24, scope: !2807)
!2852 = !DILocation(line: 970, column: 24, scope: !2807, atomGroup: 10, atomRank: 2)
!2853 = !DILocation(line: 970, column: 9, scope: !2807)
!2854 = !DILocation(line: 970, column: 22, scope: !2807, atomGroup: 10, atomRank: 1)
!2855 = !DILocation(line: 971, column: 24, scope: !2807)
!2856 = !DILocation(line: 971, column: 19, scope: !2807)
!2857 = !DILocation(line: 971, column: 19, scope: !2807, atomGroup: 11, atomRank: 2)
!2858 = !DILocation(line: 971, column: 9, scope: !2807)
!2859 = !DILocation(line: 971, column: 17, scope: !2807, atomGroup: 11, atomRank: 1)
!2860 = !DILocation(line: 972, column: 24, scope: !2807)
!2861 = !DILocation(line: 972, column: 19, scope: !2807)
!2862 = !DILocation(line: 972, column: 19, scope: !2807, atomGroup: 12, atomRank: 2)
!2863 = !DILocation(line: 972, column: 9, scope: !2807)
!2864 = !DILocation(line: 972, column: 17, scope: !2807, atomGroup: 12, atomRank: 1)
!2865 = !DILocation(line: 973, column: 24, scope: !2807)
!2866 = !DILocation(line: 973, column: 19, scope: !2807)
!2867 = !DILocation(line: 973, column: 19, scope: !2807, atomGroup: 13, atomRank: 2)
!2868 = !DILocation(line: 973, column: 9, scope: !2807)
!2869 = !DILocation(line: 973, column: 17, scope: !2807, atomGroup: 13, atomRank: 1)
!2870 = !DILocation(line: 974, column: 24, scope: !2807)
!2871 = !DILocation(line: 974, column: 19, scope: !2807)
!2872 = !DILocation(line: 974, column: 19, scope: !2807, atomGroup: 14, atomRank: 2)
!2873 = !DILocation(line: 974, column: 9, scope: !2807)
!2874 = !DILocation(line: 974, column: 17, scope: !2807, atomGroup: 14, atomRank: 1)
!2875 = !DILocation(line: 975, column: 23, scope: !2807)
!2876 = !DILocation(line: 975, column: 18, scope: !2807)
!2877 = !DILocation(line: 975, column: 18, scope: !2807, atomGroup: 15, atomRank: 2)
!2878 = !DILocation(line: 975, column: 9, scope: !2807)
!2879 = !DILocation(line: 975, column: 16, scope: !2807, atomGroup: 15, atomRank: 1)
!2880 = !DILocation(line: 976, column: 28, scope: !2807)
!2881 = !DILocation(line: 976, column: 23, scope: !2807)
!2882 = !DILocation(line: 976, column: 23, scope: !2807, atomGroup: 16, atomRank: 2)
!2883 = !DILocation(line: 976, column: 9, scope: !2807)
!2884 = !DILocation(line: 976, column: 21, scope: !2807, atomGroup: 16, atomRank: 1)
!2885 = !DILocation(line: 977, column: 24, scope: !2807)
!2886 = !DILocation(line: 977, column: 19, scope: !2807)
!2887 = !DILocation(line: 977, column: 19, scope: !2807, atomGroup: 17, atomRank: 2)
!2888 = !DILocation(line: 977, column: 9, scope: !2807)
!2889 = !DILocation(line: 977, column: 17, scope: !2807, atomGroup: 17, atomRank: 1)
!2890 = !DILocation(line: 978, column: 24, scope: !2807)
!2891 = !DILocation(line: 978, column: 19, scope: !2807)
!2892 = !DILocation(line: 978, column: 19, scope: !2807, atomGroup: 18, atomRank: 2)
!2893 = !DILocation(line: 978, column: 9, scope: !2807)
!2894 = !DILocation(line: 978, column: 17, scope: !2807, atomGroup: 18, atomRank: 1)
!2895 = !DILocation(line: 979, column: 25, scope: !2807)
!2896 = !DILocation(line: 979, column: 20, scope: !2807)
!2897 = !DILocation(line: 979, column: 20, scope: !2807, atomGroup: 19, atomRank: 2)
!2898 = !DILocation(line: 979, column: 9, scope: !2807)
!2899 = !DILocation(line: 979, column: 18, scope: !2807, atomGroup: 19, atomRank: 1)
!2900 = !DILocation(line: 980, column: 25, scope: !2807)
!2901 = !DILocation(line: 980, column: 20, scope: !2807)
!2902 = !DILocation(line: 980, column: 20, scope: !2807, atomGroup: 20, atomRank: 2)
!2903 = !DILocation(line: 980, column: 9, scope: !2807)
!2904 = !DILocation(line: 980, column: 18, scope: !2807, atomGroup: 20, atomRank: 1)
!2905 = !DILocation(line: 981, column: 24, scope: !2807)
!2906 = !DILocation(line: 981, column: 19, scope: !2807)
!2907 = !DILocation(line: 981, column: 19, scope: !2807, atomGroup: 21, atomRank: 2)
!2908 = !DILocation(line: 981, column: 9, scope: !2807)
!2909 = !DILocation(line: 981, column: 17, scope: !2807, atomGroup: 21, atomRank: 1)
!2910 = !DILocation(line: 982, column: 29, scope: !2807)
!2911 = !DILocation(line: 982, column: 24, scope: !2807)
!2912 = !DILocation(line: 982, column: 24, scope: !2807, atomGroup: 22, atomRank: 2)
!2913 = !DILocation(line: 982, column: 9, scope: !2807)
!2914 = !DILocation(line: 982, column: 22, scope: !2807, atomGroup: 22, atomRank: 1)
!2915 = !DILocation(line: 983, column: 28, scope: !2807)
!2916 = !DILocation(line: 983, column: 23, scope: !2807)
!2917 = !DILocation(line: 983, column: 23, scope: !2807, atomGroup: 23, atomRank: 2)
!2918 = !DILocation(line: 983, column: 9, scope: !2807)
!2919 = !DILocation(line: 983, column: 21, scope: !2807, atomGroup: 23, atomRank: 1)
!2920 = !DILocation(line: 984, column: 25, scope: !2807)
!2921 = !DILocation(line: 984, column: 20, scope: !2807)
!2922 = !DILocation(line: 984, column: 20, scope: !2807, atomGroup: 24, atomRank: 2)
!2923 = !DILocation(line: 984, column: 9, scope: !2807)
!2924 = !DILocation(line: 984, column: 18, scope: !2807, atomGroup: 24, atomRank: 1)
!2925 = !DILocation(line: 985, column: 25, scope: !2807)
!2926 = !DILocation(line: 985, column: 20, scope: !2807)
!2927 = !DILocation(line: 985, column: 20, scope: !2807, atomGroup: 25, atomRank: 2)
!2928 = !DILocation(line: 985, column: 9, scope: !2807)
!2929 = !DILocation(line: 985, column: 18, scope: !2807, atomGroup: 25, atomRank: 1)
!2930 = !DILocation(line: 986, column: 25, scope: !2807)
!2931 = !DILocation(line: 986, column: 20, scope: !2807)
!2932 = !DILocation(line: 986, column: 20, scope: !2807, atomGroup: 26, atomRank: 2)
!2933 = !DILocation(line: 986, column: 9, scope: !2807)
!2934 = !DILocation(line: 986, column: 18, scope: !2807, atomGroup: 26, atomRank: 1)
!2935 = !DILocation(line: 987, column: 25, scope: !2807)
!2936 = !DILocation(line: 987, column: 20, scope: !2807)
!2937 = !DILocation(line: 987, column: 20, scope: !2807, atomGroup: 27, atomRank: 2)
!2938 = !DILocation(line: 987, column: 9, scope: !2807)
!2939 = !DILocation(line: 987, column: 18, scope: !2807, atomGroup: 27, atomRank: 1)
!2940 = !DILocation(line: 988, column: 23, scope: !2807)
!2941 = !DILocation(line: 988, column: 18, scope: !2807)
!2942 = !DILocation(line: 988, column: 18, scope: !2807, atomGroup: 28, atomRank: 2)
!2943 = !DILocation(line: 988, column: 9, scope: !2807)
!2944 = !DILocation(line: 988, column: 16, scope: !2807, atomGroup: 28, atomRank: 1)
!2945 = !DILocation(line: 989, column: 28, scope: !2807)
!2946 = !DILocation(line: 989, column: 23, scope: !2807)
!2947 = !DILocation(line: 989, column: 23, scope: !2807, atomGroup: 29, atomRank: 2)
!2948 = !DILocation(line: 989, column: 9, scope: !2807)
!2949 = !DILocation(line: 989, column: 21, scope: !2807, atomGroup: 29, atomRank: 1)
!2950 = !DILocation(line: 990, column: 25, scope: !2807)
!2951 = !DILocation(line: 990, column: 20, scope: !2807)
!2952 = !DILocation(line: 990, column: 20, scope: !2807, atomGroup: 30, atomRank: 2)
!2953 = !DILocation(line: 990, column: 9, scope: !2807)
!2954 = !DILocation(line: 990, column: 18, scope: !2807, atomGroup: 30, atomRank: 1)
!2955 = !DILocation(line: 991, column: 25, scope: !2807)
!2956 = !DILocation(line: 991, column: 20, scope: !2807)
!2957 = !DILocation(line: 991, column: 20, scope: !2807, atomGroup: 31, atomRank: 2)
!2958 = !DILocation(line: 991, column: 9, scope: !2807)
!2959 = !DILocation(line: 991, column: 18, scope: !2807, atomGroup: 31, atomRank: 1)
!2960 = !DILocation(line: 992, column: 25, scope: !2807)
!2961 = !DILocation(line: 992, column: 20, scope: !2807)
!2962 = !DILocation(line: 992, column: 20, scope: !2807, atomGroup: 32, atomRank: 2)
!2963 = !DILocation(line: 992, column: 9, scope: !2807)
!2964 = !DILocation(line: 992, column: 18, scope: !2807, atomGroup: 32, atomRank: 1)
!2965 = !DILocation(line: 993, column: 20, scope: !2807)
!2966 = !DILocation(line: 993, column: 20, scope: !2807, atomGroup: 33, atomRank: 2)
!2967 = !DILocation(line: 993, column: 16, scope: !2807)
!2968 = !DILocation(line: 993, column: 18, scope: !2807, atomGroup: 33, atomRank: 1)
!2969 = !DILocation(line: 994, column: 25, scope: !2807)
!2970 = !DILocation(line: 994, column: 20, scope: !2807)
!2971 = !DILocation(line: 994, column: 20, scope: !2807, atomGroup: 34, atomRank: 2)
!2972 = !DILocation(line: 994, column: 9, scope: !2807)
!2973 = !DILocation(line: 994, column: 18, scope: !2807, atomGroup: 34, atomRank: 1)
!2974 = !DILocation(line: 995, column: 28, scope: !2807)
!2975 = !DILocation(line: 995, column: 22, scope: !2807)
!2976 = !DILocation(line: 995, column: 22, scope: !2807, atomGroup: 35, atomRank: 2)
!2977 = !DILocation(line: 995, column: 9, scope: !2807)
!2978 = !DILocation(line: 995, column: 20, scope: !2807, atomGroup: 35, atomRank: 1)
!2979 = !DILocation(line: 996, column: 22, scope: !2807)
!2980 = !DILocation(line: 996, column: 22, scope: !2807, atomGroup: 36, atomRank: 2)
!2981 = !DILocation(line: 996, column: 18, scope: !2807)
!2982 = !DILocation(line: 996, column: 20, scope: !2807, atomGroup: 36, atomRank: 1)
!2983 = !DILocation(line: 997, column: 28, scope: !2807)
!2984 = !DILocation(line: 997, column: 22, scope: !2807)
!2985 = !DILocation(line: 997, column: 22, scope: !2807, atomGroup: 37, atomRank: 2)
!2986 = !DILocation(line: 997, column: 9, scope: !2807)
!2987 = !DILocation(line: 997, column: 20, scope: !2807, atomGroup: 37, atomRank: 1)
!2988 = !DILocation(line: 998, column: 22, scope: !2807)
!2989 = !DILocation(line: 998, column: 22, scope: !2807, atomGroup: 38, atomRank: 2)
!2990 = !DILocation(line: 998, column: 18, scope: !2807)
!2991 = !DILocation(line: 998, column: 20, scope: !2807, atomGroup: 38, atomRank: 1)
!2992 = !DILocation(line: 999, column: 28, scope: !2807)
!2993 = !DILocation(line: 999, column: 22, scope: !2807)
!2994 = !DILocation(line: 999, column: 22, scope: !2807, atomGroup: 39, atomRank: 2)
!2995 = !DILocation(line: 999, column: 9, scope: !2807)
!2996 = !DILocation(line: 999, column: 20, scope: !2807, atomGroup: 39, atomRank: 1)
!2997 = !DILocation(line: 1000, column: 22, scope: !2807)
!2998 = !DILocation(line: 1000, column: 22, scope: !2807, atomGroup: 40, atomRank: 2)
!2999 = !DILocation(line: 1000, column: 18, scope: !2807)
!3000 = !DILocation(line: 1000, column: 20, scope: !2807, atomGroup: 40, atomRank: 1)
!3001 = !DILocation(line: 1001, column: 31, scope: !2807)
!3002 = !DILocation(line: 1001, column: 25, scope: !2807)
!3003 = !DILocation(line: 1001, column: 25, scope: !2807, atomGroup: 41, atomRank: 2)
!3004 = !DILocation(line: 1001, column: 9, scope: !2807)
!3005 = !DILocation(line: 1001, column: 23, scope: !2807, atomGroup: 41, atomRank: 1)
!3006 = !DILocation(line: 1002, column: 26, scope: !2807)
!3007 = !DILocation(line: 1002, column: 20, scope: !2807)
!3008 = !DILocation(line: 1002, column: 20, scope: !2807, atomGroup: 42, atomRank: 2)
!3009 = !DILocation(line: 1002, column: 9, scope: !2807)
!3010 = !DILocation(line: 1002, column: 18, scope: !2807, atomGroup: 42, atomRank: 1)
!3011 = !DILocation(line: 1003, column: 26, scope: !2807)
!3012 = !DILocation(line: 1003, column: 20, scope: !2807)
!3013 = !DILocation(line: 1003, column: 20, scope: !2807, atomGroup: 43, atomRank: 2)
!3014 = !DILocation(line: 1003, column: 9, scope: !2807)
!3015 = !DILocation(line: 1003, column: 18, scope: !2807, atomGroup: 43, atomRank: 1)
!3016 = !DILocation(line: 1004, column: 20, scope: !2807)
!3017 = !DILocation(line: 1004, column: 28, scope: !2807)
!3018 = !DILocation(line: 1004, column: 27, scope: !2807)
!3019 = !DILocation(line: 1004, column: 5, scope: !2807)
!3020 = !DILocation(line: 1005, column: 20, scope: !2807)
!3021 = !DILocation(line: 1005, column: 37, scope: !2807)
!3022 = !DILocation(line: 1005, column: 31, scope: !2807)
!3023 = !DILocation(line: 1005, column: 30, scope: !2807)
!3024 = !DILocation(line: 1005, column: 5, scope: !2807)
!3025 = !DILocation(line: 1006, column: 20, scope: !2807)
!3026 = !DILocation(line: 1006, column: 39, scope: !2807)
!3027 = !DILocation(line: 1006, column: 33, scope: !2807)
!3028 = !DILocation(line: 1006, column: 32, scope: !2807)
!3029 = !DILocation(line: 1006, column: 5, scope: !2807)
!3030 = !DILocation(line: 1007, column: 20, scope: !2807)
!3031 = !DILocation(line: 1007, column: 42, scope: !2807)
!3032 = !DILocation(line: 1007, column: 36, scope: !2807)
!3033 = !DILocation(line: 1007, column: 35, scope: !2807)
!3034 = !DILocation(line: 1007, column: 5, scope: !2807)
!3035 = !DILocation(line: 1008, column: 1, scope: !2807, atomGroup: 44, atomRank: 1)
!3036 = distinct !DISubprogram(name: "EftPart10_SelectTex", scope: !5, file: !5, line: 1011, type: !3037, scopeLine: 1011, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3039, keyInstructions: true)
!3037 = !DISubroutineType(types: !3038)
!3038 = !{null, !256, !1117, !128, !128}
!3039 = !{!3040, !3041, !3042, !3043}
!3040 = !DILocalVariable(name: "em", arg: 1, scope: !3036, file: !5, line: 1011, type: !256)
!3041 = !DILocalVariable(name: "tbl", arg: 2, scope: !3036, file: !5, line: 1011, type: !1117)
!3042 = !DILocalVariable(name: "a", arg: 3, scope: !3036, file: !5, line: 1011, type: !128)
!3043 = !DILocalVariable(name: "b", arg: 4, scope: !3036, file: !5, line: 1011, type: !128)
!3044 = !DILocation(line: 0, scope: !3036)
!3045 = !DILocation(line: 1012, column: 11, scope: !3046, atomGroup: 1, atomRank: 2)
!3046 = distinct !DILexicalBlock(scope: !3036, file: !5, line: 1012, column: 9)
!3047 = !DILocation(line: 1012, column: 11, scope: !3046, atomGroup: 1, atomRank: 1)
!3048 = !DILocation(line: 0, scope: !3046)
!3049 = !DILocation(line: 1017, column: 9, scope: !3036)
!3050 = !DILocation(line: 1017, column: 16, scope: !3036)
!3051 = !DILocation(line: 1017, column: 16, scope: !3036, atomGroup: 4, atomRank: 1)
!3052 = !DILocation(line: 1018, column: 9, scope: !3036)
!3053 = !DILocation(line: 1018, column: 16, scope: !3036)
!3054 = !DILocation(line: 1018, column: 16, scope: !3036, atomGroup: 5, atomRank: 1)
!3055 = !DILocation(line: 1019, column: 1, scope: !3036, atomGroup: 6, atomRank: 1)
!3056 = distinct !DISubprogram(name: "EftPart10_BuildTex", scope: !5, file: !5, line: 1022, type: !3057, scopeLine: 1022, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3060, keyInstructions: true)
!3057 = !DISubroutineType(types: !3058)
!3058 = !{null, !256, !3059}
!3059 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 64)
!3060 = !{!3061, !3062, !3063}
!3061 = !DILocalVariable(name: "em", arg: 1, scope: !3056, file: !5, line: 1022, type: !256)
!3062 = !DILocalVariable(name: "tex", arg: 2, scope: !3056, file: !5, line: 1022, type: !3059)
!3063 = !DILocalVariable(name: "t", scope: !3064, file: !5, line: 1025, type: !17)
!3064 = distinct !DILexicalBlock(scope: !3065, file: !5, line: 1024, column: 49)
!3065 = distinct !DILexicalBlock(scope: !3066, file: !5, line: 1024, column: 13)
!3066 = distinct !DILexicalBlock(scope: !3067, file: !5, line: 1023, column: 19)
!3067 = distinct !DILexicalBlock(scope: !3056, file: !5, line: 1023, column: 9)
!3068 = !DILocation(line: 0, scope: !3056)
!3069 = !DILocation(line: 1023, column: 13, scope: !3067, atomGroup: 1, atomRank: 2)
!3070 = !DILocation(line: 1023, column: 13, scope: !3067, atomGroup: 1, atomRank: 1)
!3071 = !DILocation(line: 1024, column: 20, scope: !3065)
!3072 = !DILocation(line: 1024, column: 38, scope: !3065)
!3073 = !DILocation(line: 1024, column: 34, scope: !3065)
!3074 = !DILocation(line: 1024, column: 31, scope: !3065)
!3075 = !DILocation(line: 1024, column: 26, scope: !3065)
!3076 = !DILocation(line: 1024, column: 26, scope: !3065, atomGroup: 2, atomRank: 2)
!3077 = !DILocation(line: 1024, column: 13, scope: !3065, atomGroup: 2, atomRank: 1)
!3078 = !DILocation(line: 1025, column: 43, scope: !3064)
!3079 = !DILocation(line: 1025, column: 21, scope: !3064, atomGroup: 3, atomRank: 2)
!3080 = !DILocation(line: 0, scope: !3064)
!3081 = !DILocation(line: 1027, column: 44, scope: !3064)
!3082 = !DILocation(line: 1027, column: 23, scope: !3064)
!3083 = !DILocation(line: 1027, column: 50, scope: !3064)
!3084 = !DILocation(line: 1027, column: 15, scope: !3064, atomGroup: 4, atomRank: 2)
!3085 = !DILocation(line: 1028, column: 28, scope: !3064)
!3086 = !DILocation(line: 1028, column: 13, scope: !3064)
!3087 = !DILocation(line: 1028, column: 42, scope: !3064, atomGroup: 5, atomRank: 1)
!3088 = !DILocation(line: 1029, column: 36, scope: !3064)
!3089 = !DILocation(line: 1029, column: 32, scope: !3064)
!3090 = !DILocation(line: 1029, column: 29, scope: !3064)
!3091 = !DILocation(line: 1029, column: 24, scope: !3064)
!3092 = !DILocation(line: 1029, column: 24, scope: !3064, atomGroup: 6, atomRank: 2)
!3093 = !DILocation(line: 1029, column: 24, scope: !3064, atomGroup: 6, atomRank: 1)
!3094 = !DILocation(line: 1030, column: 9, scope: !3064)
!3095 = !DILocation(line: 1032, column: 1, scope: !3056, atomGroup: 7, atomRank: 1)
!3096 = !DISubprogram(name: "EftVram_AddImage", scope: !5, file: !5, line: 147, type: !3097, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3097 = !DISubroutineType(types: !3098)
!3098 = !{!17, !1117, !128, !128}
!3099 = !DISubprogram(name: "EftVram_AddClut", scope: !5, file: !5, line: 148, type: !3100, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3100 = !DISubroutineType(types: !3101)
!3101 = !{!17, !1117}
!3102 = distinct !DISubprogram(name: "EftPart10_Create", scope: !5, file: !5, line: 1035, type: !3103, scopeLine: 1035, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3138, keyInstructions: true)
!3103 = !DISubroutineType(types: !3104)
!3104 = !{!3105, !3122}
!3105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3106, size: 64)
!3106 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftXTask", file: !106, line: 42, baseType: !3107)
!3107 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftXTask", file: !106, line: 36, size: 480, elements: !3108)
!3108 = !{!3109, !3110, !3114, !3117, !3121}
!3109 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3107, file: !106, line: 37, baseType: !31, size: 8)
!3110 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !3107, file: !106, line: 38, baseType: !3111, size: 312, offset: 8)
!3111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 312, elements: !3112)
!3112 = !{!3113}
!3113 = !DISubrange(count: 39)
!3114 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !3107, file: !106, line: 39, baseType: !3115, size: 32, offset: 320)
!3115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3116, size: 32)
!3116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!3117 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !3107, file: !106, line: 40, baseType: !3118, size: 96, offset: 352)
!3118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 96, elements: !3119)
!3119 = !{!3120}
!3120 = !DISubrange(count: 12)
!3121 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !3107, file: !106, line: 41, baseType: !3116, size: 32, offset: 448)
!3122 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3123, size: 64)
!3123 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Arg", file: !106, line: 354, baseType: !3124)
!3124 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Arg", file: !106, line: 341, size: 640, elements: !3125)
!3125 = !{!3126, !3127, !3128, !3129, !3130, !3131, !3132, !3133, !3134, !3135, !3136, !3137}
!3126 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !3124, file: !106, line: 342, baseType: !268, size: 32)
!3127 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !3124, file: !106, line: 343, baseType: !330, size: 32, offset: 32)
!3128 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !3124, file: !106, line: 344, baseType: !346, size: 32, offset: 64)
!3129 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !3124, file: !106, line: 345, baseType: !128, size: 32, offset: 96)
!3130 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3124, file: !106, line: 346, baseType: !57, size: 128, offset: 128)
!3131 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3124, file: !106, line: 347, baseType: !57, size: 128, offset: 256)
!3132 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3124, file: !106, line: 348, baseType: !37, size: 32, offset: 384)
!3133 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !3124, file: !106, line: 349, baseType: !37, size: 32, offset: 416)
!3134 = !DIDerivedType(tag: DW_TAG_member, name: "texIdxA", scope: !3124, file: !106, line: 350, baseType: !128, size: 32, offset: 448)
!3135 = !DIDerivedType(tag: DW_TAG_member, name: "texIdxB", scope: !3124, file: !106, line: 351, baseType: !128, size: 32, offset: 480)
!3136 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3124, file: !106, line: 352, baseType: !128, size: 32, offset: 512)
!3137 = !DIDerivedType(tag: DW_TAG_member, name: "pad44", scope: !3124, file: !106, line: 353, baseType: !365, size: 96, offset: 544)
!3138 = !{!3139}
!3139 = !DILocalVariable(name: "arg", arg: 1, scope: !3102, file: !5, line: 1035, type: !3122)
!3140 = !DILocation(line: 0, scope: !3102)
!3141 = !DILocation(line: 1036, column: 9, scope: !3142)
!3142 = distinct !DILexicalBlock(scope: !3102, file: !5, line: 1036, column: 9)
!3143 = !DILocation(line: 1036, column: 23, scope: !3142, atomGroup: 1, atomRank: 2)
!3144 = !DILocation(line: 1036, column: 23, scope: !3142, atomGroup: 1, atomRank: 1)
!3145 = !DILocation(line: 1042, column: 47, scope: !3102)
!3146 = !DILocation(line: 1042, column: 32, scope: !3102)
!3147 = !DILocation(line: 1042, column: 12, scope: !3102, atomGroup: 5, atomRank: 2)
!3148 = !DILocation(line: 1042, column: 5, scope: !3102, atomGroup: 5, atomRank: 1)
!3149 = !DILocation(line: 1043, column: 1, scope: !3102, atomGroup: 6, atomRank: 1)
!3150 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !5, file: !5, line: 149, type: !3151, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3151 = !DISubroutineType(types: !3152)
!3152 = !{!3105, !2802, !2802, !2802}
!3153 = distinct !DISubprogram(name: "EftPart10_Stop", scope: !5, file: !5, line: 1047, type: !3154, scopeLine: 1047, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3156, keyInstructions: true)
!3154 = !DISubroutineType(types: !3155)
!3155 = !{null, !3105}
!3156 = !{!3157, !3158, !3160}
!3157 = !DILocalVariable(name: "task", arg: 1, scope: !3153, file: !5, line: 1047, type: !3105)
!3158 = !DILocalVariable(name: "em", scope: !3153, file: !5, line: 1048, type: !3159)
!3159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 32)
!3160 = !DILocalVariable(name: "now", scope: !3153, file: !5, line: 1049, type: !128)
!3161 = !DILocation(line: 0, scope: !3153)
!3162 = !DILocation(line: 1052, column: 9, scope: !3163)
!3163 = distinct !DILexicalBlock(scope: !3153, file: !5, line: 1052, column: 9)
!3164 = !DILocation(line: 1052, column: 23, scope: !3163, atomGroup: 2, atomRank: 2)
!3165 = !DILocation(line: 1052, column: 23, scope: !3163, atomGroup: 2, atomRank: 1)
!3166 = !DILocation(line: 1058, column: 15, scope: !3167)
!3167 = distinct !DILexicalBlock(scope: !3153, file: !5, line: 1058, column: 9)
!3168 = !DILocation(line: 1058, column: 9, scope: !3167)
!3169 = !DILocation(line: 1058, column: 22, scope: !3167, atomGroup: 6, atomRank: 2)
!3170 = !DILocation(line: 1058, column: 22, scope: !3167, atomGroup: 6, atomRank: 1)
!3171 = !DILocation(line: 1061, column: 16, scope: !3153)
!3172 = !DILocation(line: 1061, column: 16, scope: !3153, atomGroup: 8, atomRank: 2)
!3173 = !DILocation(line: 1062, column: 12, scope: !3174, atomGroup: 9, atomRank: 2)
!3174 = distinct !DILexicalBlock(scope: !3153, file: !5, line: 1062, column: 9)
!3175 = !DILocation(line: 1062, column: 12, scope: !3174, atomGroup: 9, atomRank: 1)
!3176 = !DILocation(line: 1065, column: 13, scope: !3177)
!3177 = distinct !DILexicalBlock(scope: !3153, file: !5, line: 1065, column: 9)
!3178 = !DILocation(line: 1065, column: 19, scope: !3177, atomGroup: 11, atomRank: 1)
!3179 = !DILocation(line: 1071, column: 22, scope: !3180)
!3180 = distinct !DILexicalBlock(scope: !3153, file: !5, line: 1071, column: 9)
!3181 = !DILocation(line: 1071, column: 16, scope: !3180, atomGroup: 15, atomRank: 2)
!3182 = !DILocation(line: 1071, column: 16, scope: !3180, atomGroup: 15, atomRank: 1)
!3183 = !DILocation(line: 1072, column: 19, scope: !3184, atomGroup: 16, atomRank: 2)
!3184 = distinct !DILexicalBlock(scope: !3180, file: !5, line: 1071, column: 28)
!3185 = !DILocation(line: 1075, column: 22, scope: !3186)
!3186 = distinct !DILexicalBlock(scope: !3153, file: !5, line: 1075, column: 9)
!3187 = !DILocation(line: 1075, column: 16, scope: !3186, atomGroup: 18, atomRank: 2)
!3188 = !DILocation(line: 1075, column: 16, scope: !3186, atomGroup: 18, atomRank: 1)
!3189 = !DILocation(line: 1075, column: 16, scope: !3186, atomGroup: 120, atomRank: 2)
!3190 = !DILocation(line: 1075, column: 16, scope: !3186, atomGroup: 120, atomRank: 1)
!3191 = !DILocation(line: 1076, column: 19, scope: !3192, atomGroup: 19, atomRank: 2)
!3192 = distinct !DILexicalBlock(scope: !3186, file: !5, line: 1075, column: 32)
!3193 = !DILocation(line: 1079, column: 9, scope: !3194, atomGroup: 119, atomRank: 1)
!3194 = distinct !DILexicalBlock(scope: !3153, file: !5, line: 1079, column: 9)
!3195 = !DILocation(line: 1080, column: 19, scope: !3196, atomGroup: 22, atomRank: 2)
!3196 = distinct !DILexicalBlock(scope: !3194, file: !5, line: 1079, column: 14)
!3197 = !DILocation(line: 1081, column: 5, scope: !3196)
!3198 = !DILocation(line: 1082, column: 15, scope: !3153)
!3199 = !DILocation(line: 1082, column: 15, scope: !3153, atomGroup: 23, atomRank: 2)
!3200 = !DILocation(line: 1082, column: 15, scope: !3153, atomGroup: 23, atomRank: 1)
!3201 = !DILocation(line: 1083, column: 1, scope: !3153)
!3202 = !DILocation(line: 1083, column: 1, scope: !3153, atomGroup: 24, atomRank: 1)
!3203 = distinct !DISubprogram(name: "EftPart10_SetFade", scope: !5, file: !5, line: 1086, type: !3204, scopeLine: 1086, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3206, keyInstructions: true)
!3204 = !DISubroutineType(types: !3205)
!3205 = !{null, !3105, !128}
!3206 = !{!3207, !3208, !3209}
!3207 = !DILocalVariable(name: "task", arg: 1, scope: !3203, file: !5, line: 1086, type: !3105)
!3208 = !DILocalVariable(name: "frames", arg: 2, scope: !3203, file: !5, line: 1086, type: !128)
!3209 = !DILocalVariable(name: "em", scope: !3203, file: !5, line: 1087, type: !3159)
!3210 = !DILocation(line: 0, scope: !3203)
!3211 = !DILocation(line: 1089, column: 9, scope: !3212)
!3212 = distinct !DILexicalBlock(scope: !3203, file: !5, line: 1089, column: 9)
!3213 = !DILocation(line: 1089, column: 23, scope: !3212, atomGroup: 1, atomRank: 2)
!3214 = !DILocation(line: 1089, column: 23, scope: !3212, atomGroup: 1, atomRank: 1)
!3215 = !DILocation(line: 1095, column: 15, scope: !3216)
!3216 = distinct !DILexicalBlock(scope: !3203, file: !5, line: 1095, column: 9)
!3217 = !DILocation(line: 1095, column: 9, scope: !3216)
!3218 = !DILocation(line: 1095, column: 22, scope: !3216, atomGroup: 5, atomRank: 2)
!3219 = !DILocation(line: 1095, column: 22, scope: !3216, atomGroup: 5, atomRank: 1)
!3220 = !DILocation(line: 1098, column: 16, scope: !3203)
!3221 = !DILocation(line: 1098, column: 16, scope: !3203, atomGroup: 7, atomRank: 2)
!3222 = !DILocation(line: 1099, column: 12, scope: !3223, atomGroup: 8, atomRank: 2)
!3223 = distinct !DILexicalBlock(scope: !3203, file: !5, line: 1099, column: 9)
!3224 = !DILocation(line: 1099, column: 12, scope: !3223, atomGroup: 8, atomRank: 1)
!3225 = !DILocation(line: 1102, column: 13, scope: !3226)
!3226 = distinct !DILexicalBlock(scope: !3203, file: !5, line: 1102, column: 9)
!3227 = !DILocation(line: 1102, column: 19, scope: !3226, atomGroup: 10, atomRank: 1)
!3228 = !DILocation(line: 1106, column: 24, scope: !3229, atomGroup: 13, atomRank: 2)
!3229 = distinct !DILexicalBlock(scope: !3230, file: !5, line: 1105, column: 30)
!3230 = distinct !DILexicalBlock(scope: !3203, file: !5, line: 1105, column: 9)
!3231 = !DILocation(line: 1106, column: 13, scope: !3229)
!3232 = !DILocation(line: 1106, column: 22, scope: !3229, atomGroup: 13, atomRank: 1)
!3233 = !DILocation(line: 1107, column: 13, scope: !3229)
!3234 = !DILocation(line: 1107, column: 18, scope: !3229, atomGroup: 14, atomRank: 1)
!3235 = !DILocation(line: 1108, column: 5, scope: !3229)
!3236 = !DILocation(line: 1109, column: 1, scope: !3203, atomGroup: 15, atomRank: 1)
!3237 = distinct !DISubprogram(name: "EftPart10_Kill", scope: !5, file: !5, line: 1112, type: !3154, scopeLine: 1112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3238, keyInstructions: true)
!3238 = !{!3239, !3240}
!3239 = !DILocalVariable(name: "task", arg: 1, scope: !3237, file: !5, line: 1112, type: !3105)
!3240 = !DILocalVariable(name: "em", scope: !3237, file: !5, line: 1113, type: !3159)
!3241 = !DILocation(line: 0, scope: !3237)
!3242 = !DILocation(line: 1115, column: 9, scope: !3243)
!3243 = distinct !DILexicalBlock(scope: !3237, file: !5, line: 1115, column: 9)
!3244 = !DILocation(line: 1115, column: 23, scope: !3243, atomGroup: 1, atomRank: 2)
!3245 = !DILocation(line: 1115, column: 23, scope: !3243, atomGroup: 1, atomRank: 1)
!3246 = !DILocation(line: 1121, column: 15, scope: !3247)
!3247 = distinct !DILexicalBlock(scope: !3237, file: !5, line: 1121, column: 9)
!3248 = !DILocation(line: 1121, column: 9, scope: !3247)
!3249 = !DILocation(line: 1121, column: 22, scope: !3247, atomGroup: 5, atomRank: 2)
!3250 = !DILocation(line: 1121, column: 22, scope: !3247, atomGroup: 5, atomRank: 1)
!3251 = !DILocation(line: 1124, column: 16, scope: !3237)
!3252 = !DILocation(line: 1124, column: 16, scope: !3237, atomGroup: 7, atomRank: 2)
!3253 = !DILocation(line: 1125, column: 12, scope: !3254, atomGroup: 8, atomRank: 2)
!3254 = distinct !DILexicalBlock(scope: !3237, file: !5, line: 1125, column: 9)
!3255 = !DILocation(line: 1125, column: 12, scope: !3254, atomGroup: 8, atomRank: 1)
!3256 = !DILocation(line: 1128, column: 13, scope: !3257)
!3257 = distinct !DILexicalBlock(scope: !3237, file: !5, line: 1128, column: 9)
!3258 = !DILocation(line: 1128, column: 19, scope: !3257)
!3259 = !DILocation(line: 1128, column: 19, scope: !3257, atomGroup: 10, atomRank: 2)
!3260 = !DILocation(line: 1128, column: 19, scope: !3257, atomGroup: 10, atomRank: 1)
!3261 = !DILocation(line: 1129, column: 19, scope: !3262, atomGroup: 11, atomRank: 2)
!3262 = distinct !DILexicalBlock(scope: !3257, file: !5, line: 1128, column: 30)
!3263 = !DILocation(line: 1129, column: 19, scope: !3262, atomGroup: 11, atomRank: 1)
!3264 = !DILocation(line: 1130, column: 5, scope: !3262)
!3265 = !DILocation(line: 1131, column: 1, scope: !3237, atomGroup: 12, atomRank: 1)
!3266 = distinct !DISubprogram(name: "EftPart10_SetPos", scope: !5, file: !5, line: 1134, type: !3267, scopeLine: 1134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3269, keyInstructions: true)
!3267 = !DISubroutineType(types: !3268)
!3268 = !{null, !3105, !1110}
!3269 = !{!3270, !3271, !3272}
!3270 = !DILocalVariable(name: "task", arg: 1, scope: !3266, file: !5, line: 1134, type: !3105)
!3271 = !DILocalVariable(name: "pos", arg: 2, scope: !3266, file: !5, line: 1134, type: !1110)
!3272 = !DILocalVariable(name: "em", scope: !3266, file: !5, line: 1135, type: !3159)
!3273 = !DILocation(line: 0, scope: !3266)
!3274 = !DILocation(line: 1137, column: 9, scope: !3275)
!3275 = distinct !DILexicalBlock(scope: !3266, file: !5, line: 1137, column: 9)
!3276 = !DILocation(line: 1137, column: 23, scope: !3275, atomGroup: 1, atomRank: 2)
!3277 = !DILocation(line: 1137, column: 23, scope: !3275, atomGroup: 1, atomRank: 1)
!3278 = !DILocation(line: 1143, column: 15, scope: !3279)
!3279 = distinct !DILexicalBlock(scope: !3266, file: !5, line: 1143, column: 9)
!3280 = !DILocation(line: 1143, column: 9, scope: !3279)
!3281 = !DILocation(line: 1143, column: 22, scope: !3279, atomGroup: 5, atomRank: 2)
!3282 = !DILocation(line: 1143, column: 22, scope: !3279, atomGroup: 5, atomRank: 1)
!3283 = !DILocation(line: 1146, column: 16, scope: !3266)
!3284 = !DILocation(line: 1146, column: 16, scope: !3266, atomGroup: 7, atomRank: 2)
!3285 = !DILocation(line: 1147, column: 12, scope: !3286, atomGroup: 8, atomRank: 2)
!3286 = distinct !DILexicalBlock(scope: !3266, file: !5, line: 1147, column: 9)
!3287 = !DILocation(line: 1147, column: 12, scope: !3286, atomGroup: 8, atomRank: 1)
!3288 = !DILocation(line: 1150, column: 13, scope: !3289)
!3289 = distinct !DILexicalBlock(scope: !3266, file: !5, line: 1150, column: 9)
!3290 = !DILocation(line: 1150, column: 19, scope: !3289)
!3291 = !DILocation(line: 1150, column: 19, scope: !3289, atomGroup: 10, atomRank: 2)
!3292 = !DILocation(line: 1150, column: 19, scope: !3289, atomGroup: 10, atomRank: 1)
!3293 = !DILocation(line: 1151, column: 24, scope: !3294)
!3294 = distinct !DILexicalBlock(scope: !3289, file: !5, line: 1150, column: 30)
!3295 = !DILocation(line: 1151, column: 19, scope: !3294)
!3296 = !DILocation(line: 1151, column: 9, scope: !3294)
!3297 = !DILocation(line: 1152, column: 5, scope: !3294)
!3298 = !DILocation(line: 1153, column: 1, scope: !3266, atomGroup: 11, atomRank: 1)
!3299 = distinct !DISubprogram(name: "EftPart10_Warp", scope: !5, file: !5, line: 1156, type: !3267, scopeLine: 1156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3300, keyInstructions: true)
!3300 = !{!3301, !3302, !3303, !3304, !3305}
!3301 = !DILocalVariable(name: "task", arg: 1, scope: !3299, file: !5, line: 1156, type: !3105)
!3302 = !DILocalVariable(name: "pos", arg: 2, scope: !3299, file: !5, line: 1156, type: !1110)
!3303 = !DILocalVariable(name: "em", scope: !3299, file: !5, line: 1157, type: !3159)
!3304 = !DILocalVariable(name: "g", scope: !3299, file: !5, line: 1158, type: !123)
!3305 = !DILocalVariable(name: "p", scope: !3299, file: !5, line: 1159, type: !466)
!3306 = !DILocation(line: 0, scope: !3299)
!3307 = !DILocation(line: 1161, column: 9, scope: !3308)
!3308 = distinct !DILexicalBlock(scope: !3299, file: !5, line: 1161, column: 9)
!3309 = !DILocation(line: 1161, column: 23, scope: !3308, atomGroup: 1, atomRank: 2)
!3310 = !DILocation(line: 1161, column: 23, scope: !3308, atomGroup: 1, atomRank: 1)
!3311 = !DILocation(line: 1167, column: 15, scope: !3312)
!3312 = distinct !DILexicalBlock(scope: !3299, file: !5, line: 1167, column: 9)
!3313 = !DILocation(line: 1167, column: 9, scope: !3312)
!3314 = !DILocation(line: 1167, column: 22, scope: !3312, atomGroup: 5, atomRank: 2)
!3315 = !DILocation(line: 1167, column: 22, scope: !3312, atomGroup: 5, atomRank: 1)
!3316 = !DILocation(line: 1170, column: 16, scope: !3299)
!3317 = !DILocation(line: 1170, column: 16, scope: !3299, atomGroup: 7, atomRank: 2)
!3318 = !DILocation(line: 1171, column: 12, scope: !3319, atomGroup: 8, atomRank: 2)
!3319 = distinct !DILexicalBlock(scope: !3299, file: !5, line: 1171, column: 9)
!3320 = !DILocation(line: 1171, column: 12, scope: !3319, atomGroup: 8, atomRank: 1)
!3321 = !DILocation(line: 1174, column: 15, scope: !3322)
!3322 = distinct !DILexicalBlock(scope: !3299, file: !5, line: 1174, column: 9)
!3323 = !DILocation(line: 1174, column: 21, scope: !3322)
!3324 = !DILocation(line: 1174, column: 21, scope: !3322, atomGroup: 10, atomRank: 2)
!3325 = !DILocation(line: 1174, column: 9, scope: !3322, atomGroup: 10, atomRank: 1)
!3326 = !DILocation(line: 1177, column: 5, scope: !3299)
!3327 = !DILocation(line: 1178, column: 20, scope: !3299)
!3328 = !DILocation(line: 1178, column: 15, scope: !3299)
!3329 = !DILocation(line: 1178, column: 5, scope: !3299)
!3330 = !DILocation(line: 1179, column: 18, scope: !3299)
!3331 = !DILocation(line: 1179, scope: !3299, atomGroup: 124, atomRank: 2)
!3332 = !DILocation(line: 1179, column: 31, scope: !3333, atomGroup: 125, atomRank: 1)
!3333 = distinct !DILexicalBlock(scope: !3299, file: !5, line: 1179, column: 5)
!3334 = !DILocation(line: 1179, column: 5, scope: !3299, atomGroup: 126, atomRank: 1)
!3335 = !DILocation(line: 1180, column: 21, scope: !3336)
!3336 = distinct !DILexicalBlock(scope: !3333, file: !5, line: 1179, column: 50)
!3337 = !DILocation(line: 1180, scope: !3336, atomGroup: 121, atomRank: 2)
!3338 = !DILocation(line: 1180, column: 29, scope: !3339, atomGroup: 122, atomRank: 1)
!3339 = distinct !DILexicalBlock(scope: !3336, file: !5, line: 1180, column: 9)
!3340 = !DILocation(line: 1180, column: 9, scope: !3336, atomGroup: 123, atomRank: 1)
!3341 = !DILocation(line: 1181, column: 13, scope: !3342)
!3342 = distinct !DILexicalBlock(scope: !3339, file: !5, line: 1180, column: 48)
!3343 = !DILocation(line: 1182, column: 13, scope: !3342)
!3344 = !DILocation(line: 1183, column: 32, scope: !3342)
!3345 = !DILocation(line: 1183, column: 28, scope: !3342)
!3346 = !DILocation(line: 1183, column: 13, scope: !3342)
!3347 = !DILocation(line: 1184, column: 29, scope: !3342)
!3348 = !DILocation(line: 1184, column: 28, scope: !3342)
!3349 = !DILocation(line: 1184, column: 13, scope: !3342)
!3350 = !DILocation(line: 1185, column: 29, scope: !3342)
!3351 = !DILocation(line: 1185, column: 28, scope: !3342)
!3352 = !DILocation(line: 1185, column: 13, scope: !3342)
!3353 = !DILocation(line: 1186, column: 29, scope: !3342)
!3354 = !DILocation(line: 1186, column: 28, scope: !3342)
!3355 = !DILocation(line: 1186, column: 13, scope: !3342)
!3356 = !DILocation(line: 1180, column: 42, scope: !3339)
!3357 = !DILocation(line: 1180, scope: !3336, atomGroup: 15, atomRank: 2)
!3358 = !DILocation(line: 1180, column: 29, scope: !3339, atomGroup: 16, atomRank: 1)
!3359 = !DILocation(line: 1180, column: 9, scope: !3336, atomGroup: 17, atomRank: 1)
!3360 = distinct !{!3360, !3361, !3362}
!3361 = !DILocation(line: 1180, column: 9, scope: !3336)
!3362 = !DILocation(line: 1187, column: 9, scope: !3336)
!3363 = !DILocation(line: 1179, column: 44, scope: !3333)
!3364 = !DILocation(line: 1179, scope: !3299, atomGroup: 12, atomRank: 2)
!3365 = !DILocation(line: 1179, column: 31, scope: !3333, atomGroup: 13, atomRank: 1)
!3366 = !DILocation(line: 1179, column: 5, scope: !3299, atomGroup: 14, atomRank: 1)
!3367 = distinct !{!3367, !3368, !3369}
!3368 = !DILocation(line: 1179, column: 5, scope: !3299)
!3369 = !DILocation(line: 1188, column: 5, scope: !3299)
!3370 = !DILocation(line: 1189, column: 5, scope: !3299)
!3371 = !DILocation(line: 1190, column: 1, scope: !3299)
!3372 = !DILocation(line: 1190, column: 1, scope: !3299, atomGroup: 22, atomRank: 1)
!3373 = !DISubprogram(name: "Vu0Cur_Push", scope: !5, file: !5, line: 132, type: !3374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3374 = !DISubroutineType(types: !3375)
!3375 = !{null}
!3376 = !DISubprogram(name: "Vu0Cur_LoadIdentity", scope: !5, file: !5, line: 131, type: !3374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3377 = !DISubprogram(name: "Vu0Cur_Pop", scope: !5, file: !5, line: 133, type: !3374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3378 = distinct !DISubprogram(name: "EftPart10_SetDir", scope: !5, file: !5, line: 1193, type: !3267, scopeLine: 1193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3379, keyInstructions: true)
!3379 = !{!3380, !3381, !3382}
!3380 = !DILocalVariable(name: "task", arg: 1, scope: !3378, file: !5, line: 1193, type: !3105)
!3381 = !DILocalVariable(name: "dir", arg: 2, scope: !3378, file: !5, line: 1193, type: !1110)
!3382 = !DILocalVariable(name: "em", scope: !3378, file: !5, line: 1194, type: !3159)
!3383 = !DILocation(line: 0, scope: !3378)
!3384 = !DILocation(line: 1196, column: 9, scope: !3385)
!3385 = distinct !DILexicalBlock(scope: !3378, file: !5, line: 1196, column: 9)
!3386 = !DILocation(line: 1196, column: 23, scope: !3385, atomGroup: 1, atomRank: 2)
!3387 = !DILocation(line: 1196, column: 23, scope: !3385, atomGroup: 1, atomRank: 1)
!3388 = !DILocation(line: 1202, column: 15, scope: !3389)
!3389 = distinct !DILexicalBlock(scope: !3378, file: !5, line: 1202, column: 9)
!3390 = !DILocation(line: 1202, column: 9, scope: !3389)
!3391 = !DILocation(line: 1202, column: 22, scope: !3389, atomGroup: 5, atomRank: 2)
!3392 = !DILocation(line: 1202, column: 22, scope: !3389, atomGroup: 5, atomRank: 1)
!3393 = !DILocation(line: 1205, column: 16, scope: !3378)
!3394 = !DILocation(line: 1205, column: 16, scope: !3378, atomGroup: 7, atomRank: 2)
!3395 = !DILocation(line: 1206, column: 12, scope: !3396, atomGroup: 8, atomRank: 2)
!3396 = distinct !DILexicalBlock(scope: !3378, file: !5, line: 1206, column: 9)
!3397 = !DILocation(line: 1206, column: 12, scope: !3396, atomGroup: 8, atomRank: 1)
!3398 = !DILocation(line: 1209, column: 13, scope: !3399)
!3399 = distinct !DILexicalBlock(scope: !3378, file: !5, line: 1209, column: 9)
!3400 = !DILocation(line: 1209, column: 19, scope: !3399)
!3401 = !DILocation(line: 1209, column: 19, scope: !3399, atomGroup: 10, atomRank: 2)
!3402 = !DILocation(line: 1209, column: 19, scope: !3399, atomGroup: 10, atomRank: 1)
!3403 = !DILocation(line: 1210, column: 24, scope: !3404)
!3404 = distinct !DILexicalBlock(scope: !3399, file: !5, line: 1209, column: 30)
!3405 = !DILocation(line: 1210, column: 19, scope: !3404)
!3406 = !DILocation(line: 1210, column: 9, scope: !3404)
!3407 = !DILocation(line: 1211, column: 5, scope: !3404)
!3408 = !DILocation(line: 1212, column: 1, scope: !3378, atomGroup: 11, atomRank: 1)
!3409 = distinct !DISubprogram(name: "EftPart10_SetSize", scope: !5, file: !5, line: 1215, type: !3410, scopeLine: 1215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3412, keyInstructions: true)
!3410 = !DISubroutineType(types: !3411)
!3411 = !{null, !3105, !37}
!3412 = !{!3413, !3414, !3415}
!3413 = !DILocalVariable(name: "task", arg: 1, scope: !3409, file: !5, line: 1215, type: !3105)
!3414 = !DILocalVariable(name: "size", arg: 2, scope: !3409, file: !5, line: 1215, type: !37)
!3415 = !DILocalVariable(name: "em", scope: !3409, file: !5, line: 1216, type: !3159)
!3416 = !DILocation(line: 0, scope: !3409)
!3417 = !DILocation(line: 1218, column: 9, scope: !3418)
!3418 = distinct !DILexicalBlock(scope: !3409, file: !5, line: 1218, column: 9)
!3419 = !DILocation(line: 1218, column: 23, scope: !3418, atomGroup: 1, atomRank: 2)
!3420 = !DILocation(line: 1218, column: 23, scope: !3418, atomGroup: 1, atomRank: 1)
!3421 = !DILocation(line: 1224, column: 15, scope: !3422)
!3422 = distinct !DILexicalBlock(scope: !3409, file: !5, line: 1224, column: 9)
!3423 = !DILocation(line: 1224, column: 9, scope: !3422)
!3424 = !DILocation(line: 1224, column: 22, scope: !3422, atomGroup: 5, atomRank: 2)
!3425 = !DILocation(line: 1224, column: 22, scope: !3422, atomGroup: 5, atomRank: 1)
!3426 = !DILocation(line: 1227, column: 16, scope: !3409)
!3427 = !DILocation(line: 1227, column: 16, scope: !3409, atomGroup: 7, atomRank: 2)
!3428 = !DILocation(line: 1228, column: 12, scope: !3429, atomGroup: 8, atomRank: 2)
!3429 = distinct !DILexicalBlock(scope: !3409, file: !5, line: 1228, column: 9)
!3430 = !DILocation(line: 1228, column: 12, scope: !3429, atomGroup: 8, atomRank: 1)
!3431 = !DILocation(line: 1231, column: 13, scope: !3432)
!3432 = distinct !DILexicalBlock(scope: !3409, file: !5, line: 1231, column: 9)
!3433 = !DILocation(line: 1231, column: 19, scope: !3432)
!3434 = !DILocation(line: 1231, column: 19, scope: !3432, atomGroup: 10, atomRank: 2)
!3435 = !DILocation(line: 1231, column: 19, scope: !3432, atomGroup: 10, atomRank: 1)
!3436 = !DILocation(line: 1232, column: 13, scope: !3437)
!3437 = distinct !DILexicalBlock(scope: !3432, file: !5, line: 1231, column: 30)
!3438 = !DILocation(line: 1232, column: 18, scope: !3437, atomGroup: 11, atomRank: 1)
!3439 = !DILocation(line: 1233, column: 5, scope: !3437)
!3440 = !DILocation(line: 1234, column: 1, scope: !3409, atomGroup: 12, atomRank: 1)
!3441 = distinct !DISubprogram(name: "EftPart10_SetRate", scope: !5, file: !5, line: 1237, type: !3410, scopeLine: 1237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3442, keyInstructions: true)
!3442 = !{!3443, !3444, !3445}
!3443 = !DILocalVariable(name: "task", arg: 1, scope: !3441, file: !5, line: 1237, type: !3105)
!3444 = !DILocalVariable(name: "rate", arg: 2, scope: !3441, file: !5, line: 1237, type: !37)
!3445 = !DILocalVariable(name: "em", scope: !3441, file: !5, line: 1238, type: !3159)
!3446 = !DILocation(line: 0, scope: !3441)
!3447 = !DILocation(line: 1240, column: 9, scope: !3448)
!3448 = distinct !DILexicalBlock(scope: !3441, file: !5, line: 1240, column: 9)
!3449 = !DILocation(line: 1240, column: 23, scope: !3448, atomGroup: 1, atomRank: 2)
!3450 = !DILocation(line: 1240, column: 23, scope: !3448, atomGroup: 1, atomRank: 1)
!3451 = !DILocation(line: 1246, column: 15, scope: !3452)
!3452 = distinct !DILexicalBlock(scope: !3441, file: !5, line: 1246, column: 9)
!3453 = !DILocation(line: 1246, column: 9, scope: !3452)
!3454 = !DILocation(line: 1246, column: 22, scope: !3452, atomGroup: 5, atomRank: 2)
!3455 = !DILocation(line: 1246, column: 22, scope: !3452, atomGroup: 5, atomRank: 1)
!3456 = !DILocation(line: 1249, column: 16, scope: !3441)
!3457 = !DILocation(line: 1249, column: 16, scope: !3441, atomGroup: 7, atomRank: 2)
!3458 = !DILocation(line: 1250, column: 12, scope: !3459, atomGroup: 8, atomRank: 2)
!3459 = distinct !DILexicalBlock(scope: !3441, file: !5, line: 1250, column: 9)
!3460 = !DILocation(line: 1250, column: 12, scope: !3459, atomGroup: 8, atomRank: 1)
!3461 = !DILocation(line: 1253, column: 13, scope: !3462)
!3462 = distinct !DILexicalBlock(scope: !3441, file: !5, line: 1253, column: 9)
!3463 = !DILocation(line: 1253, column: 19, scope: !3462)
!3464 = !DILocation(line: 1253, column: 19, scope: !3462, atomGroup: 10, atomRank: 2)
!3465 = !DILocation(line: 1253, column: 19, scope: !3462, atomGroup: 10, atomRank: 1)
!3466 = !DILocation(line: 1254, column: 13, scope: !3467)
!3467 = distinct !DILexicalBlock(scope: !3462, file: !5, line: 1253, column: 30)
!3468 = !DILocation(line: 1254, column: 18, scope: !3467, atomGroup: 11, atomRank: 1)
!3469 = !DILocation(line: 1255, column: 5, scope: !3467)
!3470 = !DILocation(line: 1256, column: 1, scope: !3441, atomGroup: 12, atomRank: 1)
!3471 = distinct !DISubprogram(name: "EftPart10_SetTex", scope: !5, file: !5, line: 1259, type: !3472, scopeLine: 1259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3474, keyInstructions: true)
!3472 = !DISubroutineType(types: !3473)
!3473 = !{null, !3105, !3059, !128, !128}
!3474 = !{!3475, !3476, !3477, !3478, !3479}
!3475 = !DILocalVariable(name: "task", arg: 1, scope: !3471, file: !5, line: 1259, type: !3105)
!3476 = !DILocalVariable(name: "tex", arg: 2, scope: !3471, file: !5, line: 1259, type: !3059)
!3477 = !DILocalVariable(name: "a", arg: 3, scope: !3471, file: !5, line: 1259, type: !128)
!3478 = !DILocalVariable(name: "b", arg: 4, scope: !3471, file: !5, line: 1259, type: !128)
!3479 = !DILocalVariable(name: "em", scope: !3471, file: !5, line: 1260, type: !3159)
!3480 = !DILocation(line: 0, scope: !3471)
!3481 = !DILocation(line: 1262, column: 9, scope: !3482)
!3482 = distinct !DILexicalBlock(scope: !3471, file: !5, line: 1262, column: 9)
!3483 = !DILocation(line: 1262, column: 23, scope: !3482, atomGroup: 1, atomRank: 2)
!3484 = !DILocation(line: 1262, column: 23, scope: !3482, atomGroup: 1, atomRank: 1)
!3485 = !DILocation(line: 1268, column: 15, scope: !3486)
!3486 = distinct !DILexicalBlock(scope: !3471, file: !5, line: 1268, column: 9)
!3487 = !DILocation(line: 1268, column: 9, scope: !3486)
!3488 = !DILocation(line: 1268, column: 22, scope: !3486, atomGroup: 5, atomRank: 2)
!3489 = !DILocation(line: 1268, column: 22, scope: !3486, atomGroup: 5, atomRank: 1)
!3490 = !DILocation(line: 1271, column: 16, scope: !3471)
!3491 = !DILocation(line: 1271, column: 16, scope: !3471, atomGroup: 7, atomRank: 2)
!3492 = !DILocation(line: 1272, column: 12, scope: !3493, atomGroup: 8, atomRank: 2)
!3493 = distinct !DILexicalBlock(scope: !3471, file: !5, line: 1272, column: 9)
!3494 = !DILocation(line: 1272, column: 12, scope: !3493, atomGroup: 8, atomRank: 1)
!3495 = !DILocation(line: 1275, column: 13, scope: !3496)
!3496 = distinct !DILexicalBlock(scope: !3471, file: !5, line: 1275, column: 9)
!3497 = !DILocation(line: 1275, column: 19, scope: !3496)
!3498 = !DILocation(line: 1275, column: 19, scope: !3496, atomGroup: 10, atomRank: 2)
!3499 = !DILocation(line: 1275, column: 19, scope: !3496, atomGroup: 10, atomRank: 1)
!3500 = !DILocation(line: 1276, column: 19, scope: !3501, atomGroup: 11, atomRank: 2)
!3501 = distinct !DILexicalBlock(scope: !3496, file: !5, line: 1275, column: 30)
!3502 = !DILocation(line: 1276, column: 13, scope: !3501)
!3503 = !DILocation(line: 1276, column: 17, scope: !3501, atomGroup: 11, atomRank: 1)
!3504 = !DILocation(line: 1277, column: 13, scope: !3501)
!3505 = !DILocation(line: 1277, column: 21, scope: !3501, atomGroup: 12, atomRank: 1)
!3506 = !DILocation(line: 1278, column: 13, scope: !3501)
!3507 = !DILocation(line: 1278, column: 21, scope: !3501, atomGroup: 13, atomRank: 1)
!3508 = !DILocation(line: 1279, column: 29, scope: !3501)
!3509 = !DILocation(line: 0, scope: !3036, inlinedAt: !3510)
!3510 = distinct !DILocation(line: 1279, column: 9, scope: !3501)
!3511 = !DILocation(line: 1012, column: 11, scope: !3046, inlinedAt: !3510, atomGroup: 1, atomRank: 2)
!3512 = !DILocation(line: 1012, column: 11, scope: !3046, inlinedAt: !3510, atomGroup: 1, atomRank: 1)
!3513 = !DILocation(line: 0, scope: !3046, inlinedAt: !3510)
!3514 = !DILocation(line: 1017, column: 9, scope: !3036, inlinedAt: !3510)
!3515 = !DILocation(line: 1017, column: 16, scope: !3036, inlinedAt: !3510)
!3516 = !DILocation(line: 1017, column: 16, scope: !3036, inlinedAt: !3510, atomGroup: 4, atomRank: 1)
!3517 = !DILocation(line: 1018, column: 9, scope: !3036, inlinedAt: !3510)
!3518 = !DILocation(line: 1018, column: 16, scope: !3036, inlinedAt: !3510)
!3519 = !DILocation(line: 1018, column: 16, scope: !3036, inlinedAt: !3510, atomGroup: 5, atomRank: 1)
!3520 = !DILocation(line: 1280, column: 5, scope: !3501)
!3521 = !DILocation(line: 1281, column: 1, scope: !3471, atomGroup: 14, atomRank: 1)
!3522 = distinct !DISubprogram(name: "EftPart10_SetDelay", scope: !5, file: !5, line: 1284, type: !3204, scopeLine: 1284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3523, keyInstructions: true)
!3523 = !{!3524, !3525, !3526}
!3524 = !DILocalVariable(name: "task", arg: 1, scope: !3522, file: !5, line: 1284, type: !3105)
!3525 = !DILocalVariable(name: "frames", arg: 2, scope: !3522, file: !5, line: 1284, type: !128)
!3526 = !DILocalVariable(name: "em", scope: !3522, file: !5, line: 1285, type: !3159)
!3527 = !DILocation(line: 0, scope: !3522)
!3528 = !DILocation(line: 1287, column: 9, scope: !3529)
!3529 = distinct !DILexicalBlock(scope: !3522, file: !5, line: 1287, column: 9)
!3530 = !DILocation(line: 1287, column: 23, scope: !3529, atomGroup: 1, atomRank: 2)
!3531 = !DILocation(line: 1287, column: 23, scope: !3529, atomGroup: 1, atomRank: 1)
!3532 = !DILocation(line: 1293, column: 15, scope: !3533)
!3533 = distinct !DILexicalBlock(scope: !3522, file: !5, line: 1293, column: 9)
!3534 = !DILocation(line: 1293, column: 9, scope: !3533)
!3535 = !DILocation(line: 1293, column: 22, scope: !3533, atomGroup: 5, atomRank: 2)
!3536 = !DILocation(line: 1293, column: 22, scope: !3533, atomGroup: 5, atomRank: 1)
!3537 = !DILocation(line: 1296, column: 16, scope: !3522)
!3538 = !DILocation(line: 1296, column: 16, scope: !3522, atomGroup: 7, atomRank: 2)
!3539 = !DILocation(line: 1297, column: 12, scope: !3540, atomGroup: 8, atomRank: 2)
!3540 = distinct !DILexicalBlock(scope: !3522, file: !5, line: 1297, column: 9)
!3541 = !DILocation(line: 1297, column: 12, scope: !3540, atomGroup: 8, atomRank: 1)
!3542 = !DILocation(line: 1300, column: 13, scope: !3543)
!3543 = distinct !DILexicalBlock(scope: !3522, file: !5, line: 1300, column: 9)
!3544 = !DILocation(line: 1300, column: 19, scope: !3543)
!3545 = !DILocation(line: 1300, column: 19, scope: !3543, atomGroup: 10, atomRank: 2)
!3546 = !DILocation(line: 1300, column: 19, scope: !3543, atomGroup: 10, atomRank: 1)
!3547 = !DILocation(line: 1301, column: 21, scope: !3548, atomGroup: 11, atomRank: 2)
!3548 = distinct !DILexicalBlock(scope: !3543, file: !5, line: 1300, column: 30)
!3549 = !DILocation(line: 1301, column: 13, scope: !3548)
!3550 = !DILocation(line: 1301, column: 19, scope: !3548, atomGroup: 11, atomRank: 1)
!3551 = !DILocation(line: 1302, column: 5, scope: !3548)
!3552 = !DILocation(line: 1303, column: 1, scope: !3522, atomGroup: 12, atomRank: 1)
!3553 = distinct !DISubprogram(name: "EftPart10_SetHold", scope: !5, file: !5, line: 1306, type: !3204, scopeLine: 1306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3554, keyInstructions: true)
!3554 = !{!3555, !3556, !3557}
!3555 = !DILocalVariable(name: "task", arg: 1, scope: !3553, file: !5, line: 1306, type: !3105)
!3556 = !DILocalVariable(name: "frames", arg: 2, scope: !3553, file: !5, line: 1306, type: !128)
!3557 = !DILocalVariable(name: "em", scope: !3553, file: !5, line: 1307, type: !3159)
!3558 = !DILocation(line: 0, scope: !3553)
!3559 = !DILocation(line: 1309, column: 9, scope: !3560)
!3560 = distinct !DILexicalBlock(scope: !3553, file: !5, line: 1309, column: 9)
!3561 = !DILocation(line: 1309, column: 23, scope: !3560, atomGroup: 1, atomRank: 2)
!3562 = !DILocation(line: 1309, column: 23, scope: !3560, atomGroup: 1, atomRank: 1)
!3563 = !DILocation(line: 1315, column: 15, scope: !3564)
!3564 = distinct !DILexicalBlock(scope: !3553, file: !5, line: 1315, column: 9)
!3565 = !DILocation(line: 1315, column: 9, scope: !3564)
!3566 = !DILocation(line: 1315, column: 22, scope: !3564, atomGroup: 5, atomRank: 2)
!3567 = !DILocation(line: 1315, column: 22, scope: !3564, atomGroup: 5, atomRank: 1)
!3568 = !DILocation(line: 1318, column: 16, scope: !3553)
!3569 = !DILocation(line: 1318, column: 16, scope: !3553, atomGroup: 7, atomRank: 2)
!3570 = !DILocation(line: 1319, column: 12, scope: !3571, atomGroup: 8, atomRank: 2)
!3571 = distinct !DILexicalBlock(scope: !3553, file: !5, line: 1319, column: 9)
!3572 = !DILocation(line: 1319, column: 12, scope: !3571, atomGroup: 8, atomRank: 1)
!3573 = !DILocation(line: 1322, column: 13, scope: !3574)
!3574 = distinct !DILexicalBlock(scope: !3553, file: !5, line: 1322, column: 9)
!3575 = !DILocation(line: 1322, column: 19, scope: !3574)
!3576 = !DILocation(line: 1322, column: 19, scope: !3574, atomGroup: 10, atomRank: 2)
!3577 = !DILocation(line: 1322, column: 19, scope: !3574, atomGroup: 10, atomRank: 1)
!3578 = !DILocation(line: 1323, column: 20, scope: !3579, atomGroup: 11, atomRank: 2)
!3579 = distinct !DILexicalBlock(scope: !3574, file: !5, line: 1322, column: 30)
!3580 = !DILocation(line: 1323, column: 13, scope: !3579)
!3581 = !DILocation(line: 1323, column: 18, scope: !3579, atomGroup: 11, atomRank: 1)
!3582 = !DILocation(line: 1324, column: 5, scope: !3579)
!3583 = !DILocation(line: 1325, column: 1, scope: !3553, atomGroup: 12, atomRank: 1)
!3584 = distinct !DISubprogram(name: "EftPart10_SetNoDepth", scope: !5, file: !5, line: 1328, type: !3585, scopeLine: 1328, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3587, keyInstructions: true)
!3585 = !DISubroutineType(types: !3586)
!3586 = !{!128, !3105}
!3587 = !{!3588, !3589}
!3588 = !DILocalVariable(name: "task", arg: 1, scope: !3584, file: !5, line: 1328, type: !3105)
!3589 = !DILocalVariable(name: "em", scope: !3584, file: !5, line: 1329, type: !3159)
!3590 = !DILocation(line: 0, scope: !3584)
!3591 = !DILocation(line: 1331, column: 9, scope: !3592)
!3592 = distinct !DILexicalBlock(scope: !3584, file: !5, line: 1331, column: 9)
!3593 = !DILocation(line: 1331, column: 23, scope: !3592, atomGroup: 1, atomRank: 2)
!3594 = !DILocation(line: 1331, column: 23, scope: !3592, atomGroup: 1, atomRank: 1)
!3595 = !DILocation(line: 1337, column: 15, scope: !3596)
!3596 = distinct !DILexicalBlock(scope: !3584, file: !5, line: 1337, column: 9)
!3597 = !DILocation(line: 1337, column: 9, scope: !3596)
!3598 = !DILocation(line: 1337, column: 22, scope: !3596, atomGroup: 5, atomRank: 2)
!3599 = !DILocation(line: 1337, column: 22, scope: !3596, atomGroup: 5, atomRank: 1)
!3600 = !DILocation(line: 1340, column: 16, scope: !3584)
!3601 = !DILocation(line: 1340, column: 16, scope: !3584, atomGroup: 7, atomRank: 2)
!3602 = !DILocation(line: 1341, column: 12, scope: !3603, atomGroup: 8, atomRank: 2)
!3603 = distinct !DILexicalBlock(scope: !3584, file: !5, line: 1341, column: 9)
!3604 = !DILocation(line: 1341, column: 12, scope: !3603, atomGroup: 8, atomRank: 1)
!3605 = !DILocation(line: 1344, column: 13, scope: !3606)
!3606 = distinct !DILexicalBlock(scope: !3584, file: !5, line: 1344, column: 9)
!3607 = !DILocation(line: 1344, column: 19, scope: !3606)
!3608 = !DILocation(line: 1344, column: 19, scope: !3606, atomGroup: 10, atomRank: 2)
!3609 = !DILocation(line: 1344, column: 19, scope: !3606, atomGroup: 10, atomRank: 1)
!3610 = !DILocation(line: 1345, column: 19, scope: !3611, atomGroup: 11, atomRank: 2)
!3611 = distinct !DILexicalBlock(scope: !3606, file: !5, line: 1344, column: 30)
!3612 = !DILocation(line: 1345, column: 19, scope: !3611, atomGroup: 11, atomRank: 1)
!3613 = !DILocation(line: 1346, column: 5, scope: !3611)
!3614 = !DILocation(line: 1348, column: 1, scope: !3584, atomGroup: 13, atomRank: 1)
!3615 = distinct !DISubprogram(name: "EftPart10_SetKind", scope: !5, file: !5, line: 1351, type: !3616, scopeLine: 1351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3618, keyInstructions: true)
!3616 = !DISubroutineType(types: !3617)
!3617 = !{!128, !3105, !128}
!3618 = !{!3619, !3620, !3621}
!3619 = !DILocalVariable(name: "task", arg: 1, scope: !3615, file: !5, line: 1351, type: !3105)
!3620 = !DILocalVariable(name: "kind", arg: 2, scope: !3615, file: !5, line: 1351, type: !128)
!3621 = !DILocalVariable(name: "em", scope: !3615, file: !5, line: 1352, type: !3159)
!3622 = !DILocation(line: 0, scope: !3615)
!3623 = !DILocation(line: 1354, column: 9, scope: !3624)
!3624 = distinct !DILexicalBlock(scope: !3615, file: !5, line: 1354, column: 9)
!3625 = !DILocation(line: 1354, column: 23, scope: !3624, atomGroup: 1, atomRank: 2)
!3626 = !DILocation(line: 1354, column: 23, scope: !3624, atomGroup: 1, atomRank: 1)
!3627 = !DILocation(line: 1360, column: 15, scope: !3628)
!3628 = distinct !DILexicalBlock(scope: !3615, file: !5, line: 1360, column: 9)
!3629 = !DILocation(line: 1360, column: 9, scope: !3628)
!3630 = !DILocation(line: 1360, column: 22, scope: !3628, atomGroup: 5, atomRank: 2)
!3631 = !DILocation(line: 1360, column: 22, scope: !3628, atomGroup: 5, atomRank: 1)
!3632 = !DILocation(line: 1363, column: 16, scope: !3615)
!3633 = !DILocation(line: 1363, column: 16, scope: !3615, atomGroup: 7, atomRank: 2)
!3634 = !DILocation(line: 1364, column: 12, scope: !3635, atomGroup: 8, atomRank: 2)
!3635 = distinct !DILexicalBlock(scope: !3615, file: !5, line: 1364, column: 9)
!3636 = !DILocation(line: 1364, column: 12, scope: !3635, atomGroup: 8, atomRank: 1)
!3637 = !DILocation(line: 1367, column: 13, scope: !3638)
!3638 = distinct !DILexicalBlock(scope: !3615, file: !5, line: 1367, column: 9)
!3639 = !DILocation(line: 1367, column: 19, scope: !3638)
!3640 = !DILocation(line: 1367, column: 19, scope: !3638, atomGroup: 10, atomRank: 2)
!3641 = !DILocation(line: 1367, column: 19, scope: !3638, atomGroup: 10, atomRank: 1)
!3642 = !DILocation(line: 1368, column: 20, scope: !3643, atomGroup: 11, atomRank: 2)
!3643 = distinct !DILexicalBlock(scope: !3638, file: !5, line: 1367, column: 30)
!3644 = !DILocation(line: 1368, column: 13, scope: !3643)
!3645 = !DILocation(line: 1368, column: 18, scope: !3643, atomGroup: 11, atomRank: 1)
!3646 = !DILocation(line: 1369, column: 5, scope: !3643)
!3647 = !DILocation(line: 1371, column: 1, scope: !3615, atomGroup: 13, atomRank: 1)
!3648 = distinct !DISubprogram(name: "EftPart10_IsAlive", scope: !5, file: !5, line: 1374, type: !3585, scopeLine: 1374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3649, keyInstructions: true)
!3649 = !{!3650, !3651}
!3650 = !DILocalVariable(name: "task", arg: 1, scope: !3648, file: !5, line: 1374, type: !3105)
!3651 = !DILocalVariable(name: "em", scope: !3648, file: !5, line: 1375, type: !3159)
!3652 = !DILocation(line: 0, scope: !3648)
!3653 = !DILocation(line: 1377, column: 9, scope: !3654)
!3654 = distinct !DILexicalBlock(scope: !3648, file: !5, line: 1377, column: 9)
!3655 = !DILocation(line: 1377, column: 23, scope: !3654, atomGroup: 1, atomRank: 2)
!3656 = !DILocation(line: 1377, column: 23, scope: !3654, atomGroup: 1, atomRank: 1)
!3657 = !DILocation(line: 1383, column: 15, scope: !3658)
!3658 = distinct !DILexicalBlock(scope: !3648, file: !5, line: 1383, column: 9)
!3659 = !DILocation(line: 1383, column: 9, scope: !3658)
!3660 = !DILocation(line: 1383, column: 22, scope: !3658, atomGroup: 5, atomRank: 2)
!3661 = !DILocation(line: 1383, column: 22, scope: !3658, atomGroup: 5, atomRank: 1)
!3662 = !DILocation(line: 1386, column: 16, scope: !3648)
!3663 = !DILocation(line: 1386, column: 16, scope: !3648, atomGroup: 7, atomRank: 2)
!3664 = !DILocation(line: 1387, column: 12, scope: !3665, atomGroup: 8, atomRank: 2)
!3665 = distinct !DILexicalBlock(scope: !3648, file: !5, line: 1387, column: 9)
!3666 = !DILocation(line: 1387, column: 12, scope: !3665, atomGroup: 8, atomRank: 1)
!3667 = !DILocation(line: 1390, column: 13, scope: !3668)
!3668 = distinct !DILexicalBlock(scope: !3648, file: !5, line: 1390, column: 9)
!3669 = !DILocation(line: 1390, column: 19, scope: !3668)
!3670 = !DILocation(line: 1394, column: 1, scope: !3648, atomGroup: 13, atomRank: 1)

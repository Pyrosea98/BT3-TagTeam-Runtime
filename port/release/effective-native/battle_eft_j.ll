; ModuleID = '/src/src/battle/eft_j.c'
source_filename = "/src/src/battle/eft_j.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.PortBigBeam = type { i32, i32, i32, i32, i32, i32, i32, i32, [80 x i8] }
%struct.EftJPieceArg = type { i32, i32, [8 x i8], %struct.Vec4, %struct.Vec4, float, float, float, float, float, float, float, float, float, i8, i8, i8, i8, i32, i32 }
%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftJPiece = type { i32, i32 }
%struct.EftJGroup = type { i32, i32, i8, [7 x i8] }
%struct.EftJPart = type { [8 x i8], i8, i8, i8, [53 x i8] }
%struct.EftJVec = type { float, float, float, float }
%struct.EftJShotArg = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, float, float }
%struct.EftJShotSlot = type { [16 x i8], i32, i32, float, i32, i32, [12 x i8] }
%struct.EftJFlashArg = type { %struct.EftJVec, float, i32, float, i32, i32, [12 x i8] }

@EftMulti_UpdateParts.reported = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !0
@.str = private unnamed_addr constant [48 x i8] c"effect missing emitter group (actor/group/mask)\00", align 1, !dbg !324
@EftPropShot_UpdateParts.reported = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !328
@__const.EftBlast_UpdateBlur.bits = private unnamed_addr constant [6 x i32] [i32 2, i32 4, i32 8, i32 16, i32 32, i32 64], align 16
@EftBlast_UpdateParts.reported = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !348
@sBigBeam = internal global [64 x %struct.PortBigBeam] zeroinitializer, align 16, !dbg !423
@sBigBeamEpoch = internal unnamed_addr global i32 1, align 4, !dbg !443
@.str.1 = private unnamed_addr constant [45 x i8] c"big beam redirected original/new/tier/effect\00", align 1, !dbg !396
@EftShotTech_UpdateParts.reported = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !402
@__const.EftShotTech_UpdateNodeFx.init = private unnamed_addr constant [10 x i32] [i32 71, i32 0, i32 71, i32 3, i32 71, i32 10, i32 71, i32 14, i32 71, i32 21], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollow_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !516 {
    #dbg_value(ptr %0, !520, !DIExpression(), !536)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !537
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !538
    #dbg_value(ptr addrspace(271) %3, !521, !DIExpression(), !536)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !539
  %5 = and i32 %4, 128, !dbg !541
  %6 = icmp eq i32 %5, 0, !dbg !542
  br i1 %6, label %7, label %14, !dbg !543

7:                                                ; preds = %1
  %8 = or disjoint i32 %4, 128, !dbg !544
  store i32 %8, ptr addrspace(271) %3, align 4, !dbg !546
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1440, !dbg !547
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !547
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !548
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !549
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !550
  tail call void @EftEmit_KillAll(ptr noundef %11, ptr noundef %13) #9, !dbg !551
  br label %14, !dbg !552

14:                                               ; preds = %7, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !553
  ret void, !dbg !554
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !555 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !559 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftFollow_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !560 {
    #dbg_value(ptr %0, !562, !DIExpression(), !563)
  ret void, !dbg !564
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollowGroup_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !565 {
    #dbg_value(ptr %0, !569, !DIExpression(), !572)
    #dbg_value(ptr %1, !570, !DIExpression(), !572)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !573
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !574
    #dbg_value(ptr addrspace(271) %4, !571, !DIExpression(), !572)
  tail call void @EftShot_Nop(i32 noundef 804) #9, !dbg !575
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !576
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 804) #9, !dbg !577
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !578
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !579
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !580
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !580
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !581
  tail call void @EftEmit_LoadSet(ptr noundef %1, ptr noundef %8, i32 noundef 0, ptr noundef %11, i32 noundef 0, i32 noundef 4) #9, !dbg !582
  tail call void @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 1456) #9, !dbg !583
  ret void, !dbg !584
}

; Function Attrs: noimplicitfloat
declare !dbg !585 dso_local void @EftShot_Nop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !588 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !591 dso_local void @EftEmit_LoadSet(ptr noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !595 dso_local void @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollowGroup_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !598 {
    #dbg_value(ptr %0, !600, !DIExpression(), !601)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !602
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !602
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !603
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !604
  tail call void @EftEmit_FreeSet(ptr noundef %5) #9, !dbg !605
  ret void, !dbg !606
}

; Function Attrs: noimplicitfloat
declare !dbg !607 dso_local void @EftEmit_FreeSet(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollowGroup_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !610 {
    #dbg_value(ptr %0, !612, !DIExpression(), !613)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !614
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !614
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !615
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !616
  tail call void @EftEmit_BeginFrame(ptr noundef %5) #9, !dbg !617
  ret void, !dbg !618
}

; Function Attrs: noimplicitfloat
declare !dbg !619 dso_local void @EftEmit_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftFollowGroup_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !620 {
    #dbg_value(ptr %0, !622, !DIExpression(), !623)
  ret void, !dbg !624
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local ptr @EftMulti_AllocPiece(ptr noundef captures(ret: address, provenance) %0) local_unnamed_addr #4 !dbg !625 {
    #dbg_value(ptr %0, !631, !DIExpression(), !635)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1476, !dbg !636
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !637
    #dbg_value(ptr addrspace(271) %3, !633, !DIExpression(), !635)
    #dbg_value(i32 0, !632, !DIExpression(), !635)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !638
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !638
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !642
  br i1 %6, label %7, label %10, !dbg !643

7:                                                ; preds = %50, %45, %40, %35, %30, %25, %20, %15, %10, %1
  %8 = phi ptr addrspace(271) [ %3, %1 ], [ %11, %10 ], [ %16, %15 ], [ %21, %20 ], [ %26, %25 ], [ %31, %30 ], [ %36, %35 ], [ %41, %40 ], [ %46, %45 ], [ %51, %50 ]
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !644
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !646
  br label %55, !dbg !647

10:                                               ; preds = %1
    #dbg_value(i32 1, !632, !DIExpression(), !635)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !648
    #dbg_value(ptr addrspace(271) %11, !633, !DIExpression(), !635)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !638
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !638
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !649
  br i1 %14, label %7, label %15, !dbg !650

15:                                               ; preds = %10
    #dbg_value(i32 2, !632, !DIExpression(), !635)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !651
    #dbg_value(ptr addrspace(271) %16, !633, !DIExpression(), !635)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !638
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !638
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !652
  br i1 %19, label %7, label %20, !dbg !653

20:                                               ; preds = %15
    #dbg_value(i32 3, !632, !DIExpression(), !635)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !654
    #dbg_value(ptr addrspace(271) %21, !633, !DIExpression(), !635)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !638
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !638
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !655
  br i1 %24, label %7, label %25, !dbg !656

25:                                               ; preds = %20
    #dbg_value(i32 4, !632, !DIExpression(), !635)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !657
    #dbg_value(ptr addrspace(271) %26, !633, !DIExpression(), !635)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !638
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !638
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !658
  br i1 %29, label %7, label %30, !dbg !659

30:                                               ; preds = %25
    #dbg_value(i32 5, !632, !DIExpression(), !635)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !660
    #dbg_value(ptr addrspace(271) %31, !633, !DIExpression(), !635)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !638
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !638
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !661
  br i1 %34, label %7, label %35, !dbg !662

35:                                               ; preds = %30
    #dbg_value(i32 6, !632, !DIExpression(), !635)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !663
    #dbg_value(ptr addrspace(271) %36, !633, !DIExpression(), !635)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !638
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !638
  %39 = icmp eq ptr addrspace(271) %38, null, !dbg !664
  br i1 %39, label %7, label %40, !dbg !665

40:                                               ; preds = %35
    #dbg_value(i32 7, !632, !DIExpression(), !635)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !666
    #dbg_value(ptr addrspace(271) %41, !633, !DIExpression(), !635)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !638
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !638
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !667
  br i1 %44, label %7, label %45, !dbg !668

45:                                               ; preds = %40
    #dbg_value(i32 8, !632, !DIExpression(), !635)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !669
    #dbg_value(ptr addrspace(271) %46, !633, !DIExpression(), !635)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !638
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !638
  %49 = icmp eq ptr addrspace(271) %48, null, !dbg !670
  br i1 %49, label %7, label %50, !dbg !671

50:                                               ; preds = %45
    #dbg_value(i32 9, !632, !DIExpression(), !635)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !672
    #dbg_value(ptr addrspace(271) %51, !633, !DIExpression(), !635)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !638
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !638
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !673
  br i1 %54, label %7, label %55, !dbg !674

55:                                               ; preds = %50, %7
  %56 = phi ptr [ %9, %7 ], [ null, %50 ], !dbg !635
  ret ptr %56, !dbg !675
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMulti_FirePiece(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !676 {
  %3 = alloca %struct.EftJPieceArg, align 16, !DIAssignID !728
    #dbg_assign(i1 poison, !682, !DIExpression(), !728, ptr %3, !DIExpression(), !729)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !730
    #dbg_assign(i1 poison, !712, !DIExpression(), !730, ptr %4, !DIExpression(), !731)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !732
    #dbg_assign(i1 poison, !721, !DIExpression(), !732, ptr %5, !DIExpression(), !731)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !733
    #dbg_assign(i1 poison, !722, !DIExpression(), !733, ptr %6, !DIExpression(), !731)
    #dbg_value(i32 %0, !680, !DIExpression(), !729)
    #dbg_value(ptr %1, !681, !DIExpression(), !729)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !734
  %7 = tail call ptr @BtlTask_GetParent(ptr noundef %1) #9, !dbg !735
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !736
    #dbg_value(ptr addrspace(271) %8, !705, !DIExpression(), !729)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !737
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !738
    #dbg_value(ptr addrspace(271) %10, !707, !DIExpression(), !729)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !739
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !740
    #dbg_value(ptr addrspace(271) %12, !708, !DIExpression(), !729)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 160, !dbg !741
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !742
    #dbg_value(ptr addrspace(271) %14, !709, !DIExpression(), !729)
  %15 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !743
    #dbg_value(ptr %15, !631, !DIExpression(), !744)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 1476, !dbg !746
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !747
    #dbg_value(ptr addrspace(271) %17, !633, !DIExpression(), !744)
    #dbg_value(i32 0, !632, !DIExpression(), !744)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !748
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !748
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !749
  br i1 %20, label %21, label %24, !dbg !750

21:                                               ; preds = %64, %59, %54, %49, %44, %39, %34, %29, %24, %2
  %22 = phi ptr addrspace(271) [ %17, %2 ], [ %25, %24 ], [ %30, %29 ], [ %35, %34 ], [ %40, %39 ], [ %45, %44 ], [ %50, %49 ], [ %55, %54 ], [ %60, %59 ], [ %65, %64 ]
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !751
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !752
  br label %69, !dbg !753

24:                                               ; preds = %2
    #dbg_value(i32 1, !632, !DIExpression(), !744)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !754
    #dbg_value(ptr addrspace(271) %25, !633, !DIExpression(), !744)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !748
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !748
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !755
  br i1 %28, label %21, label %29, !dbg !756

29:                                               ; preds = %24
    #dbg_value(i32 2, !632, !DIExpression(), !744)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !757
    #dbg_value(ptr addrspace(271) %30, !633, !DIExpression(), !744)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !748
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !748
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !758
  br i1 %33, label %21, label %34, !dbg !759

34:                                               ; preds = %29
    #dbg_value(i32 3, !632, !DIExpression(), !744)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !760
    #dbg_value(ptr addrspace(271) %35, !633, !DIExpression(), !744)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 28, !dbg !748
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !748
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !761
  br i1 %38, label %21, label %39, !dbg !762

39:                                               ; preds = %34
    #dbg_value(i32 4, !632, !DIExpression(), !744)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 32, !dbg !763
    #dbg_value(ptr addrspace(271) %40, !633, !DIExpression(), !744)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 36, !dbg !748
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !748
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !764
  br i1 %43, label %21, label %44, !dbg !765

44:                                               ; preds = %39
    #dbg_value(i32 5, !632, !DIExpression(), !744)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 40, !dbg !766
    #dbg_value(ptr addrspace(271) %45, !633, !DIExpression(), !744)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 44, !dbg !748
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !748
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !767
  br i1 %48, label %21, label %49, !dbg !768

49:                                               ; preds = %44
    #dbg_value(i32 6, !632, !DIExpression(), !744)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !769
    #dbg_value(ptr addrspace(271) %50, !633, !DIExpression(), !744)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 52, !dbg !748
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !748
  %53 = icmp eq ptr addrspace(271) %52, null, !dbg !770
  br i1 %53, label %21, label %54, !dbg !771

54:                                               ; preds = %49
    #dbg_value(i32 7, !632, !DIExpression(), !744)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 56, !dbg !772
    #dbg_value(ptr addrspace(271) %55, !633, !DIExpression(), !744)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 60, !dbg !748
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !748
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !773
  br i1 %58, label %21, label %59, !dbg !774

59:                                               ; preds = %54
    #dbg_value(i32 8, !632, !DIExpression(), !744)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 64, !dbg !775
    #dbg_value(ptr addrspace(271) %60, !633, !DIExpression(), !744)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 68, !dbg !748
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !748
  %63 = icmp eq ptr addrspace(271) %62, null, !dbg !776
  br i1 %63, label %21, label %64, !dbg !777

64:                                               ; preds = %59
    #dbg_value(i32 9, !632, !DIExpression(), !744)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 72, !dbg !778
    #dbg_value(ptr addrspace(271) %65, !633, !DIExpression(), !744)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 76, !dbg !748
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !748
  %68 = icmp eq ptr addrspace(271) %67, null, !dbg !779
  br i1 %68, label %21, label %69, !dbg !780

69:                                               ; preds = %21, %64
  %70 = phi ptr [ %23, %21 ], [ null, %64 ], !dbg !744
  %71 = addrspacecast ptr %70 to ptr addrspace(271), !dbg !781
    #dbg_value(ptr addrspace(271) %71, !710, !DIExpression(), !729)
  %72 = icmp eq ptr addrspace(271) %71, null, !dbg !782
  br i1 %72, label %219, label %73, !dbg !784

73:                                               ; preds = %69
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1472, !dbg !785
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !786
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 36, !dbg !787
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !787
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 48, !dbg !788
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !789
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 52, !dbg !790
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !791
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 40, !dbg !792
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !792
  %84 = sitofp i32 %83 to float, !dbg !793
  %85 = fdiv float %84, 3.000000e+01, !dbg !794
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 56, !dbg !795
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !796
  %88 = trunc i32 %0 to i8, !dbg !797
  store ptr addrspace(271) %14, ptr %3, align 16, !dbg !798, !DIAssignID !799
  %89 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !798
  store ptr addrspace(271) %75, ptr %89, align 4, !dbg !798, !DIAssignID !800
  %90 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !798
  store i64 0, ptr %90, align 8, !dbg !798, !DIAssignID !801
  %91 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !798
  store float 0.000000e+00, ptr %91, align 16, !dbg !798, !DIAssignID !802
  %92 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !798
  store float 0.000000e+00, ptr %92, align 4, !dbg !798, !DIAssignID !803
  %93 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !798
  store float 0.000000e+00, ptr %93, align 8, !dbg !798, !DIAssignID !804
  %94 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !798
  store float 0.000000e+00, ptr %94, align 4, !dbg !798, !DIAssignID !805
  %95 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !798
  store float 0.000000e+00, ptr %95, align 16, !dbg !798, !DIAssignID !806
  %96 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !798
  store float 0.000000e+00, ptr %96, align 4, !dbg !798, !DIAssignID !807
  %97 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !798
  store float 0.000000e+00, ptr %97, align 8, !dbg !798, !DIAssignID !808
  %98 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !798
  store float 0.000000e+00, ptr %98, align 4, !dbg !798, !DIAssignID !809
  %99 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !798
  store float %79, ptr %99, align 16, !dbg !798, !DIAssignID !810
  %100 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !798
  store float %81, ptr %100, align 4, !dbg !798, !DIAssignID !811
  %101 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !798
  store float %85, ptr %101, align 8, !dbg !798, !DIAssignID !812
  %102 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !798
  store float 0x3FB9999980000000, ptr %102, align 4, !dbg !798, !DIAssignID !813
  %103 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !798
  store float 0x3FECCCCCC0000000, ptr %103, align 16, !dbg !798, !DIAssignID !814
  %104 = getelementptr inbounds nuw i8, ptr %3, i64 68, !dbg !798
  store float %87, ptr %104, align 4, !dbg !798, !DIAssignID !815
  %105 = getelementptr inbounds nuw i8, ptr %3, i64 72, !dbg !798
  store float 3.500000e+00, ptr %105, align 8, !dbg !798, !DIAssignID !816
  %106 = getelementptr inbounds nuw i8, ptr %3, i64 76, !dbg !798
  store float 0.000000e+00, ptr %106, align 4, !dbg !798, !DIAssignID !817
  %107 = getelementptr inbounds nuw i8, ptr %3, i64 80, !dbg !798
  store float 0.000000e+00, ptr %107, align 16, !dbg !798, !DIAssignID !818
  %108 = getelementptr inbounds nuw i8, ptr %3, i64 84, !dbg !798
  store i8 0, ptr %108, align 4, !dbg !798, !DIAssignID !819
  %109 = getelementptr inbounds nuw i8, ptr %3, i64 85, !dbg !798
  store i8 0, ptr %109, align 1, !dbg !798, !DIAssignID !820
  %110 = getelementptr inbounds nuw i8, ptr %3, i64 86, !dbg !798
  store i8 %88, ptr %110, align 2, !dbg !798, !DIAssignID !821
  %111 = getelementptr inbounds nuw i8, ptr %3, i64 87, !dbg !798
  store i8 2, ptr %111, align 1, !dbg !798, !DIAssignID !822
  %112 = getelementptr inbounds nuw i8, ptr %3, i64 88, !dbg !798
  store i32 0, ptr %112, align 8, !dbg !798, !DIAssignID !823
  %113 = getelementptr inbounds nuw i8, ptr %3, i64 92, !dbg !798
  store i32 0, ptr %113, align 4, !dbg !798, !DIAssignID !824
    #dbg_assign(ptr addrspace(271) %14, !682, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !799, ptr %3, !DIExpression(), !729)
    #dbg_assign(ptr addrspace(271) %75, !682, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !800, ptr %89, !DIExpression(), !729)
    #dbg_assign(i64 0, !682, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !801, ptr %90, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !802, ptr %91, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !803, ptr %92, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !804, ptr %93, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !805, ptr %94, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !806, ptr %95, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !807, ptr %96, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !808, ptr %97, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !809, ptr %98, !DIExpression(), !729)
    #dbg_assign(float %79, !682, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !810, ptr %99, !DIExpression(), !729)
    #dbg_assign(float %81, !682, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !811, ptr %100, !DIExpression(), !729)
    #dbg_assign(float %85, !682, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !812, ptr %101, !DIExpression(), !729)
    #dbg_assign(float 0x3FB9999980000000, !682, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !813, ptr %102, !DIExpression(), !729)
    #dbg_assign(float 0x3FECCCCCC0000000, !682, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !814, ptr %103, !DIExpression(), !729)
    #dbg_assign(float %87, !682, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !815, ptr %104, !DIExpression(), !729)
    #dbg_assign(float 3.500000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !816, ptr %105, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !817, ptr %106, !DIExpression(), !729)
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !818, ptr %107, !DIExpression(), !729)
    #dbg_assign(i8 0, !682, !DIExpression(DW_OP_LLVM_fragment, 672, 8), !819, ptr %108, !DIExpression(), !729)
    #dbg_assign(i8 0, !682, !DIExpression(DW_OP_LLVM_fragment, 680, 8), !820, ptr %109, !DIExpression(), !729)
    #dbg_assign(i8 %88, !682, !DIExpression(DW_OP_LLVM_fragment, 688, 8), !821, ptr %110, !DIExpression(), !729)
    #dbg_assign(i8 2, !682, !DIExpression(DW_OP_LLVM_fragment, 696, 8), !822, ptr %111, !DIExpression(), !729)
    #dbg_assign(i32 0, !682, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !823, ptr %112, !DIExpression(), !729)
    #dbg_assign(i32 0, !682, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !824, ptr %113, !DIExpression(), !729)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !825
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !826
  call void @Vec4_Copy(ptr noundef nonnull %91, ptr noundef %115) #9, !dbg !827
  %116 = load i32, ptr addrspace(271) %10, align 4, !dbg !828
  %117 = and i32 %116, 512, !dbg !829
  %118 = icmp eq i32 %117, 0, !dbg !830
  br i1 %118, label %149, label %119, !dbg !831

119:                                              ; preds = %73
  store i8 2, ptr %111, align 1, !dbg !832, !DIAssignID !834
    #dbg_assign(i8 2, !682, !DIExpression(DW_OP_LLVM_fragment, 696, 8), !834, ptr %111, !DIExpression(), !729)
  %120 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !835
  %121 = load i16, ptr addrspace(271) %120, align 4, !dbg !836
  switch i16 %121, label %170 [
    i16 343, label %122
    i16 403, label %130
    i16 404, label %136
    i16 392, label %144
  ], !dbg !837

122:                                              ; preds = %119
  store i8 1, ptr %109, align 1, !dbg !838, !DIAssignID !840
    #dbg_assign(i8 1, !682, !DIExpression(DW_OP_LLVM_fragment, 680, 8), !840, ptr %109, !DIExpression(), !729)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1556, !dbg !841
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !841
  %125 = icmp eq i32 %124, 0, !dbg !843
  %126 = select i1 %125, float 2.500000e-01, float 0x3FA47AE140000000
  store float %126, ptr %102, align 4, !dbg !844, !DIAssignID !845
  %127 = call i32 @llvm.smax.i32(i32 %124, i32 1), !dbg !846
  %128 = and i32 %127, 1, !dbg !846
  store i32 %128, ptr %113, align 4, !dbg !848, !DIAssignID !849
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !850
  store float 4.000000e+00, ptr addrspace(271) %129, align 4, !dbg !851
  br label %170, !dbg !852

130:                                              ; preds = %119
  store i8 2, ptr %109, align 1, !dbg !853, !DIAssignID !854
    #dbg_assign(i8 2, !682, !DIExpression(DW_OP_LLVM_fragment, 680, 8), !854, ptr %109, !DIExpression(), !729)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1556, !dbg !855
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !855
  %133 = and i32 %132, 1, !dbg !856
  %134 = xor i32 %133, 1, !dbg !857
  store i32 %134, ptr %113, align 4, !dbg !858, !DIAssignID !859
    #dbg_assign(i32 %134, !682, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !859, ptr %113, !DIExpression(), !729)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !860
  store float 1.000000e+00, ptr addrspace(271) %135, align 4, !dbg !861
  br label %170, !dbg !862

136:                                              ; preds = %119
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1556, !dbg !863
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !863
  %139 = icmp eq i32 %138, 0, !dbg !865
  %140 = select i1 %139, float 0x3FC9999980000000, float 0x3FA47AE140000000
  store float %140, ptr %102, align 4, !dbg !866, !DIAssignID !867
  store i8 3, ptr %109, align 1, !dbg !868, !DIAssignID !869
    #dbg_assign(i8 3, !682, !DIExpression(DW_OP_LLVM_fragment, 680, 8), !869, ptr %109, !DIExpression(), !729)
  %141 = and i32 %138, 1, !dbg !870
  %142 = xor i32 %141, 1, !dbg !871
  store i32 %142, ptr %113, align 4, !dbg !872, !DIAssignID !873
    #dbg_assign(i32 %142, !682, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !873, ptr %113, !DIExpression(), !729)
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !874
  store float 5.000000e+00, ptr addrspace(271) %143, align 4, !dbg !875
  br label %170, !dbg !876

144:                                              ; preds = %119
  store i8 0, ptr %109, align 1, !dbg !877, !DIAssignID !878
    #dbg_assign(i8 0, !682, !DIExpression(DW_OP_LLVM_fragment, 680, 8), !878, ptr %109, !DIExpression(), !729)
  store float 0x3FD6666660000000, ptr %102, align 4, !dbg !879, !DIAssignID !880
    #dbg_assign(float 0x3FD6666660000000, !682, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !880, ptr %102, !DIExpression(), !729)
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1556, !dbg !881
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !881
  %147 = and i32 %146, 1, !dbg !882
  store i32 %147, ptr %113, align 4, !dbg !883, !DIAssignID !884
    #dbg_assign(i32 %147, !682, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !884, ptr %113, !DIExpression(), !729)
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !885
  store float 5.000000e+00, ptr addrspace(271) %148, align 4, !dbg !886
  br label %170, !dbg !887

149:                                              ; preds = %73
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !888
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !889
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !890
  store i8 4, ptr %111, align 1, !dbg !891, !DIAssignID !892
    #dbg_assign(i8 4, !682, !DIExpression(DW_OP_LLVM_fragment, 696, 8), !892, ptr %111, !DIExpression(), !729)
  store float 0.000000e+00, ptr %102, align 4, !dbg !893, !DIAssignID !894
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !894, ptr %102, !DIExpression(), !729)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 976, !dbg !895
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !896
  call void @Vec4_Copy(ptr noundef nonnull %95, ptr noundef %151) #9, !dbg !897
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #9, !dbg !898
  call void @BtlCharApi_GetRot(i32 noundef %0, ptr noundef nonnull %5) #9, !dbg !899
  %152 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !900
  %153 = load float, ptr %152, align 4, !dbg !900
  %154 = fneg float %153, !dbg !901
  call void @Mtx_RotateY(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %154) #9, !dbg !902
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !903
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !904
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 80, !dbg !905
  %158 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !906
  call void @Vec3_Sub(ptr noundef nonnull %6, ptr noundef %156, ptr noundef %158) #9, !dbg !907
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %4, ptr noundef nonnull %6) #9, !dbg !908
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #9, !dbg !909
  %159 = load float, ptr %6, align 4, !dbg !910
  %160 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !911
  %161 = load float, ptr %160, align 4, !dbg !911
  %162 = fneg float %161, !dbg !912
  %163 = call float @Port_atan2f(float noundef %159, float noundef %162) #9, !dbg !913
  %164 = fdiv float %163, 0x401921FB40000000, !dbg !914
  store float %164, ptr %106, align 4, !dbg !915, !DIAssignID !916
    #dbg_assign(float %164, !682, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !916, ptr %106, !DIExpression(), !729)
  %165 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !917
  %166 = load i16, ptr addrspace(271) %165, align 4, !dbg !918
  switch i16 %166, label %169 [
    i16 514, label %168
    i16 419, label %167
  ], !dbg !919

167:                                              ; preds = %149
  store i32 1, ptr %112, align 8, !dbg !920, !DIAssignID !922
    #dbg_assign(i32 1, !682, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !922, ptr %112, !DIExpression(), !729)
  br label %169, !dbg !923

168:                                              ; preds = %149
  store float 0.000000e+00, ptr %106, align 4, !dbg !924, !DIAssignID !925
    #dbg_assign(float 0.000000e+00, !682, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !925, ptr %106, !DIExpression(), !729)
  br label %169, !dbg !926

169:                                              ; preds = %149, %168, %167
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !927
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !927
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !927
  br label %170

170:                                              ; preds = %122, %130, %136, %144, %119, %169
  %171 = call ptr @EftDisc_Create(ptr noundef nonnull %3) #9, !dbg !928
  %172 = addrspacecast ptr %171 to ptr addrspace(271), !dbg !929
    #dbg_value(ptr addrspace(271) %172, !711, !DIExpression(), !729)
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !930
  store ptr addrspace(271) %172, ptr addrspace(271) %173, align 4, !dbg !931
  %174 = icmp eq ptr addrspace(271) %172, null, !dbg !932
  br i1 %174, label %219, label %175, !dbg !934

175:                                              ; preds = %170
  %176 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !935
  %177 = load i16, ptr addrspace(271) %176, align 4, !dbg !937
  %178 = icmp eq i16 %177, 344, !dbg !938
  br i1 %178, label %179, label %184, !dbg !939

179:                                              ; preds = %175
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !940
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !942
  call void @EftDisc_SetModelTex(ptr noundef %171, ptr noundef %181, i32 noundef 0, i32 noundef 0) #9, !dbg !943
  %182 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !944
  %183 = load i16, ptr addrspace(271) %182, align 4, !dbg !945
  br label %184, !dbg !946

184:                                              ; preds = %179, %175
  %185 = phi i16 [ %183, %179 ], [ %177, %175 ], !dbg !945
  %186 = icmp eq i16 %185, 514, !dbg !947
  br i1 %186, label %187, label %200, !dbg !948

187:                                              ; preds = %184
  %188 = load ptr addrspace(271), ptr addrspace(271) %173, align 4, !dbg !949
  %189 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !950
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !951
  %191 = addrspacecast ptr addrspace(271) %190 to ptr, !dbg !952
  call void @EftDisc_SetModelTex(ptr noundef %189, ptr noundef %191, i32 noundef 0, i32 noundef 0) #9, !dbg !953
  %192 = call i32 @Port_Rand() #9, !dbg !954
  %193 = sitofp i32 %192 to float, !dbg !955
  %194 = fdiv float %193, 0x41DFFFFFE0000000, !dbg !956
  %195 = fmul float %194, 0x3F847AE140000000, !dbg !957
  %196 = fadd float %195, 0x3FC0A3D700000000, !dbg !958
  %197 = fmul float %196, 0xC00921FB40000000, !dbg !959
    #dbg_value(float %197, !723, !DIExpression(), !960)
  %198 = load ptr addrspace(271), ptr addrspace(271) %173, align 4, !dbg !961
    #dbg_value(ptr addrspace(271) %198, !727, !DIExpression(), !960)
  %199 = addrspacecast ptr addrspace(271) %198 to ptr, !dbg !962
  call void @EftDisc_SetSpin(ptr noundef %199, float noundef %197) #9, !dbg !963
  br label %200, !dbg !964

200:                                              ; preds = %187, %184
  %201 = load i32, ptr addrspace(271) %71, align 4, !dbg !965
  %202 = or i32 %201, 1, !dbg !966
  store i32 %202, ptr addrspace(271) %71, align 4, !dbg !967
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1556, !dbg !968
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !969
  %205 = add nsw i32 %204, 1, !dbg !970
  store i32 %205, ptr addrspace(271) %203, align 4, !dbg !971
  %206 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !972
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 9, !dbg !974
  %208 = load i8, ptr addrspace(271) %207, align 1, !dbg !974
  %209 = sext i8 %208 to i32, !dbg !975
  %210 = icmp slt i32 %205, %209, !dbg !976
  br i1 %210, label %219, label %211, !dbg !977

211:                                              ; preds = %200
  %212 = icmp sgt i8 %208, 1, !dbg !978
  br i1 %212, label %213, label %216, !dbg !981

213:                                              ; preds = %211
  %214 = load ptr addrspace(271), ptr addrspace(271) %173, align 4, !dbg !982
  %215 = addrspacecast ptr addrspace(271) %214 to ptr, !dbg !984
  call void @EftDisc_SetLastHit(ptr noundef %215, i32 noundef 1) #9, !dbg !985
  br label %216, !dbg !986

216:                                              ; preds = %213, %211
  %217 = load i32, ptr addrspace(271) %10, align 4, !dbg !987
  %218 = or i32 %217, 256, !dbg !988
  store i32 %218, ptr addrspace(271) %10, align 4, !dbg !989
  br label %219, !dbg !990

219:                                              ; preds = %200, %216, %170, %69
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !991
  ret void, !dbg !992
}

; Function Attrs: noimplicitfloat
declare !dbg !993 dso_local ptr @BtlTask_GetParent(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !996 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !999 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1003 dso_local void @BtlCharApi_GetRot(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1007 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1010 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1013 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1016 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1017 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1020 dso_local ptr @EftDisc_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1024 dso_local void @EftDisc_SetModelTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1027 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1030 dso_local void @EftDisc_SetSpin(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1033 dso_local void @EftDisc_SetLastHit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftMulti_UpdatePieces(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1036 {
  %3 = alloca %struct.Vec4, align 4
    #dbg_value(i32 %0, !1040, !DIExpression(), !1049)
    #dbg_value(ptr %1, !1041, !DIExpression(), !1049)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1050
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1051
    #dbg_value(ptr addrspace(271) %5, !1042, !DIExpression(), !1049)
    #dbg_value(i32 0, !1043, !DIExpression(), !1049)
    #dbg_value(i32 0, !1044, !DIExpression(), !1049)
    #dbg_value(i32 0, !1045, !DIExpression(), !1049)
  %6 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 2) #9, !dbg !1052
  %7 = icmp eq i32 %6, 0, !dbg !1054
  br i1 %7, label %8, label %25, !dbg !1055

8:                                                ; preds = %2
  %9 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 4) #9, !dbg !1056
  %10 = icmp eq i32 %9, 0, !dbg !1058
  br i1 %10, label %11, label %20, !dbg !1059

11:                                               ; preds = %8
  %12 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 16) #9, !dbg !1060
  %13 = icmp eq i32 %12, 0, !dbg !1062
  br i1 %13, label %14, label %20, !dbg !1063

14:                                               ; preds = %11
  %15 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 32) #9, !dbg !1064
  %16 = icmp eq i32 %15, 0, !dbg !1065
  br i1 %16, label %17, label %20, !dbg !1066

17:                                               ; preds = %14
  %18 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 64) #9, !dbg !1067
  %19 = icmp eq i32 %18, 0, !dbg !1069
    #dbg_value(i1 %19, !1043, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1049)
  br label %20, !dbg !1070

20:                                               ; preds = %8, %17, %14, %11
  %21 = phi i1 [ %19, %17 ], [ true, %8 ], [ true, %11 ], [ true, %14 ], !dbg !1049
    #dbg_value(i32 poison, !1044, !DIExpression(), !1049)
    #dbg_value(i32 poison, !1043, !DIExpression(), !1049)
  %22 = load i32, ptr addrspace(271) %5, align 4, !dbg !1071
  %23 = and i32 %22, 512, !dbg !1073
  %24 = icmp eq i32 %23, 0, !dbg !1074
  br i1 %24, label %67, label %33, !dbg !1075

25:                                               ; preds = %2
    #dbg_value(i32 poison, !1044, !DIExpression(), !1049)
    #dbg_value(i32 poison, !1043, !DIExpression(), !1049)
  %26 = load i32, ptr addrspace(271) %5, align 4, !dbg !1071
  %27 = and i32 %26, 512, !dbg !1073
  %28 = icmp eq i32 %27, 0, !dbg !1076
  br i1 %28, label %29, label %32, !dbg !1077

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !1078
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1082
  tail call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef 21, ptr noundef %31) #9, !dbg !1083
  br label %75, !dbg !1084

32:                                               ; preds = %25
  tail call void @EftMulti_FirePiece(i32 noundef %0, ptr noundef nonnull %1) #11, !dbg !1086
    #dbg_value(i32 0, !1046, !DIExpression(), !1049)
  br label %75, !dbg !1090

33:                                               ; preds = %20
  br i1 %21, label %35, label %34, !dbg !1092

34:                                               ; preds = %33
  tail call void @EftMulti_FirePiece(i32 noundef %0, ptr noundef nonnull %1) #11, !dbg !1086
    #dbg_value(i32 0, !1046, !DIExpression(), !1049)
  br i1 %10, label %75, label %36, !dbg !1090

35:                                               ; preds = %33
    #dbg_value(i32 0, !1046, !DIExpression(), !1049)
  br i1 %10, label %75, label %36, !dbg !1093

36:                                               ; preds = %35, %34
    #dbg_value(i32 0, !1047, !DIExpression(), !1049)
    #dbg_value(i32 0, !1046, !DIExpression(), !1049)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1476
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24
  br label %40, !dbg !1094

40:                                               ; preds = %36, %63
  %41 = phi i32 [ 0, %36 ], [ %65, %63 ]
  %42 = phi i32 [ 0, %36 ], [ %64, %63 ]
    #dbg_value(i32 %41, !1047, !DIExpression(), !1049)
    #dbg_value(i32 %42, !1046, !DIExpression(), !1049)
  %43 = icmp eq i32 %42, 0, !dbg !1096
  br i1 %43, label %44, label %63, !dbg !1100

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw %struct.EftJPiece, ptr addrspace(271) %37, i32 %41, !dbg !1101
    #dbg_value(ptr addrspace(271) %45, !1048, !DIExpression(), !1049)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !1103
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !1103
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1105
  %49 = call i32 @EftDisc_IsAlive(ptr noundef %48) #9, !dbg !1106
  %50 = icmp eq i32 %49, 0, !dbg !1107
  br i1 %50, label %63, label %51, !dbg !1108

51:                                               ; preds = %44
  %52 = load i32, ptr addrspace(271) %45, align 4, !dbg !1109
  %53 = and i32 %52, 2, !dbg !1110
  %54 = icmp eq i32 %53, 0, !dbg !1111
  br i1 %54, label %55, label %63, !dbg !1112

55:                                               ; preds = %51
  %56 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !1113
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1115
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1116
  %p32fix.1 = addrspacecast ptr addrspace(271) %38 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !1116
  call void @EftDisc_Release(ptr noundef %57, ptr dead_on_return noundef nonnull %3) #9, !dbg !1116
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1116
    #dbg_value(i32 1, !1046, !DIExpression(), !1049)
  %58 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !1117
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1118
  %60 = load float, ptr addrspace(271) %39, align 4, !dbg !1119
  call void @EftDisc_SetScale(ptr noundef %59, float noundef %60) #9, !dbg !1120
  %61 = load i32, ptr addrspace(271) %45, align 4, !dbg !1121
  %62 = or i32 %61, 2, !dbg !1122
  store i32 %62, ptr addrspace(271) %45, align 4, !dbg !1123
  br label %63, !dbg !1124

63:                                               ; preds = %40, %55, %51, %44
  %64 = phi i32 [ 1, %40 ], [ 0, %51 ], [ 1, %55 ], [ 0, %44 ], !dbg !1125
    #dbg_value(i32 %64, !1046, !DIExpression(), !1049)
  %65 = add nuw nsw i32 %41, 1, !dbg !1126
    #dbg_value(i32 %65, !1047, !DIExpression(), !1049)
  %66 = icmp eq i32 %65, 10, !dbg !1127
  br i1 %66, label %75, label %40, !dbg !1128, !llvm.loop !1129

67:                                               ; preds = %20
  br i1 %21, label %71, label %68, !dbg !1132

68:                                               ; preds = %67
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !1078
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !1082
  tail call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef 21, ptr noundef %70) #9, !dbg !1083
  br i1 %10, label %75, label %72, !dbg !1084

71:                                               ; preds = %67
  br i1 %10, label %75, label %72, !dbg !1133

72:                                               ; preds = %68, %71
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !1134
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !1136
  tail call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef 21, ptr noundef %74) #9, !dbg !1137
  tail call void @EftMulti_FirePiece(i32 noundef %0, ptr noundef nonnull %1) #11, !dbg !1138
  br label %75, !dbg !1139

75:                                               ; preds = %63, %29, %32, %68, %34, %71, %72, %35
  br label %76, !dbg !1140

76:                                               ; preds = %75, %99
  %77 = phi i32 [ %100, %99 ], [ 0, %75 ]
    #dbg_value(i32 %77, !1047, !DIExpression(), !1049)
  %78 = getelementptr inbounds nuw %struct.EftJPiece, ptr addrspace(271) %5, i32 %77, !dbg !1141
    #dbg_value(ptr addrspace(271) %78, !1048, !DIExpression(), !1049)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 1480, !dbg !1144
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !1144
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !1146
  %82 = call i32 @EftDisc_IsAlive(ptr noundef %81) #9, !dbg !1147
  %83 = icmp eq i32 %82, 0, !dbg !1148
  br i1 %83, label %99, label %84, !dbg !1149

84:                                               ; preds = %76
  %85 = load i32, ptr addrspace(271) %5, align 4, !dbg !1150
  %86 = and i32 %85, 4, !dbg !1153
  %87 = icmp eq i32 %86, 0, !dbg !1154
  br i1 %87, label %92, label %88, !dbg !1155

88:                                               ; preds = %84
  %89 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !1156
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1158
  call void @EftDisc_SetFlag200(ptr noundef %90) #9, !dbg !1159
  %91 = load i32, ptr addrspace(271) %5, align 4, !dbg !1160
  br label %92, !dbg !1162

92:                                               ; preds = %88, %84
  %93 = phi i32 [ %91, %88 ], [ %85, %84 ], !dbg !1160
  %94 = and i32 %93, 1, !dbg !1163
  %95 = icmp eq i32 %94, 0, !dbg !1164
  br i1 %95, label %99, label %96, !dbg !1165

96:                                               ; preds = %92
  %97 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !1166
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !1168
  call void @EftDisc_Kill(ptr noundef %98) #9, !dbg !1169
  br label %99, !dbg !1170

99:                                               ; preds = %76, %96, %92
  %100 = add nuw nsw i32 %77, 1, !dbg !1171
    #dbg_value(i32 %100, !1047, !DIExpression(), !1049)
  %101 = icmp eq i32 %100, 10, !dbg !1172
  br i1 %101, label %102, label %76, !dbg !1173, !llvm.loop !1174

102:                                              ; preds = %99
    #dbg_value(i32 0, !1047, !DIExpression(), !1049)
    #dbg_value(i32 0, !1045, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(), !1049)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1480, !dbg !1176
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !1176
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1180
  %106 = call i32 @EftDisc_IsAlive(ptr noundef %105) #9, !dbg !1181
  %107 = icmp eq i32 %106, 0, !dbg !1182
  br i1 %107, label %108, label %109, !dbg !1183

108:                                              ; preds = %102
  store ptr addrspace(271) null, ptr addrspace(271) %103, align 4, !dbg !1184
  br label %109

109:                                              ; preds = %102, %108
  %110 = phi i32 [ 0, %108 ], [ 1, %102 ], !dbg !1049
    #dbg_value(i32 %110, !1045, !DIExpression(), !1049)
    #dbg_value(i32 1, !1047, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1049)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1488, !dbg !1176
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !1176
  %113 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !1180
  %114 = call i32 @EftDisc_IsAlive(ptr noundef %113) #9, !dbg !1181
  %115 = icmp eq i32 %114, 0, !dbg !1186
  br i1 %115, label %116, label %117, !dbg !1187

116:                                              ; preds = %109
  store ptr addrspace(271) null, ptr addrspace(271) %111, align 4, !dbg !1188
  br label %117

117:                                              ; preds = %116, %109
  %118 = phi i32 [ %110, %116 ], [ 1, %109 ], !dbg !1049
    #dbg_value(i32 %118, !1045, !DIExpression(), !1049)
    #dbg_value(i32 2, !1047, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !1049)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1496, !dbg !1176
  %120 = load ptr addrspace(271), ptr addrspace(271) %119, align 4, !dbg !1176
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1180
  %122 = call i32 @EftDisc_IsAlive(ptr noundef %121) #9, !dbg !1181
  %123 = icmp eq i32 %122, 0, !dbg !1189
  br i1 %123, label %124, label %125, !dbg !1190

124:                                              ; preds = %117
  store ptr addrspace(271) null, ptr addrspace(271) %119, align 4, !dbg !1191
  br label %125

125:                                              ; preds = %124, %117
  %126 = phi i32 [ %118, %124 ], [ 1, %117 ], !dbg !1049
    #dbg_value(i32 %126, !1045, !DIExpression(), !1049)
    #dbg_value(i32 3, !1047, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(DW_OP_plus_uconst, 24, DW_OP_stack_value), !1049)
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1504, !dbg !1176
  %128 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !1176
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !1180
  %130 = call i32 @EftDisc_IsAlive(ptr noundef %129) #9, !dbg !1181
  %131 = icmp eq i32 %130, 0, !dbg !1192
  br i1 %131, label %132, label %133, !dbg !1193

132:                                              ; preds = %125
  store ptr addrspace(271) null, ptr addrspace(271) %127, align 4, !dbg !1194
  br label %133

133:                                              ; preds = %132, %125
  %134 = phi i32 [ %126, %132 ], [ 1, %125 ], !dbg !1049
    #dbg_value(i32 %134, !1045, !DIExpression(), !1049)
    #dbg_value(i32 4, !1047, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1049)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1512, !dbg !1176
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !1176
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !1180
  %138 = call i32 @EftDisc_IsAlive(ptr noundef %137) #9, !dbg !1181
  %139 = icmp eq i32 %138, 0, !dbg !1195
  br i1 %139, label %140, label %141, !dbg !1196

140:                                              ; preds = %133
  store ptr addrspace(271) null, ptr addrspace(271) %135, align 4, !dbg !1197
  br label %141

141:                                              ; preds = %140, %133
  %142 = phi i32 [ %134, %140 ], [ 1, %133 ], !dbg !1049
    #dbg_value(i32 %142, !1045, !DIExpression(), !1049)
    #dbg_value(i32 5, !1047, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !1049)
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1520, !dbg !1176
  %144 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !1176
  %145 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !1180
  %146 = call i32 @EftDisc_IsAlive(ptr noundef %145) #9, !dbg !1181
  %147 = icmp eq i32 %146, 0, !dbg !1198
  br i1 %147, label %148, label %149, !dbg !1199

148:                                              ; preds = %141
  store ptr addrspace(271) null, ptr addrspace(271) %143, align 4, !dbg !1200
  br label %149

149:                                              ; preds = %148, %141
  %150 = phi i32 [ %142, %148 ], [ 1, %141 ], !dbg !1049
    #dbg_value(i32 %150, !1045, !DIExpression(), !1049)
    #dbg_value(i32 6, !1047, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !1049)
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1528, !dbg !1176
  %152 = load ptr addrspace(271), ptr addrspace(271) %151, align 4, !dbg !1176
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !1180
  %154 = call i32 @EftDisc_IsAlive(ptr noundef %153) #9, !dbg !1181
  %155 = icmp eq i32 %154, 0, !dbg !1201
  br i1 %155, label %156, label %157, !dbg !1202

156:                                              ; preds = %149
  store ptr addrspace(271) null, ptr addrspace(271) %151, align 4, !dbg !1203
  br label %157

157:                                              ; preds = %156, %149
  %158 = phi i32 [ %150, %156 ], [ 1, %149 ], !dbg !1049
    #dbg_value(i32 %158, !1045, !DIExpression(), !1049)
    #dbg_value(i32 7, !1047, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !1049)
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1536, !dbg !1176
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !1176
  %161 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !1180
  %162 = call i32 @EftDisc_IsAlive(ptr noundef %161) #9, !dbg !1181
  %163 = icmp eq i32 %162, 0, !dbg !1204
  br i1 %163, label %164, label %165, !dbg !1205

164:                                              ; preds = %157
  store ptr addrspace(271) null, ptr addrspace(271) %159, align 4, !dbg !1206
  br label %165

165:                                              ; preds = %164, %157
  %166 = phi i32 [ %158, %164 ], [ 1, %157 ], !dbg !1049
    #dbg_value(i32 %166, !1045, !DIExpression(), !1049)
    #dbg_value(i32 8, !1047, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1049)
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1544, !dbg !1176
  %168 = load ptr addrspace(271), ptr addrspace(271) %167, align 4, !dbg !1176
  %169 = addrspacecast ptr addrspace(271) %168 to ptr, !dbg !1180
  %170 = call i32 @EftDisc_IsAlive(ptr noundef %169) #9, !dbg !1181
  %171 = icmp eq i32 %170, 0, !dbg !1207
  br i1 %171, label %172, label %173, !dbg !1208

172:                                              ; preds = %165
  store ptr addrspace(271) null, ptr addrspace(271) %167, align 4, !dbg !1209
  br label %173

173:                                              ; preds = %172, %165
  %174 = phi i32 [ %166, %172 ], [ 1, %165 ], !dbg !1049
    #dbg_value(i32 %174, !1045, !DIExpression(), !1049)
    #dbg_value(i32 9, !1047, !DIExpression(), !1049)
    #dbg_value(ptr addrspace(271) %5, !1048, !DIExpression(DW_OP_plus_uconst, 72, DW_OP_stack_value), !1049)
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1552, !dbg !1176
  %176 = load ptr addrspace(271), ptr addrspace(271) %175, align 4, !dbg !1176
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !1180
  %178 = call i32 @EftDisc_IsAlive(ptr noundef %177) #9, !dbg !1181
  %179 = icmp eq i32 %178, 0, !dbg !1210
  br i1 %179, label %180, label %181, !dbg !1211

180:                                              ; preds = %173
  store ptr addrspace(271) null, ptr addrspace(271) %175, align 4, !dbg !1212
  br label %181

181:                                              ; preds = %180, %173
  %182 = phi i32 [ %174, %180 ], [ 1, %173 ], !dbg !1049
    #dbg_value(i32 %182, !1045, !DIExpression(), !1049)
    #dbg_value(i32 10, !1047, !DIExpression(), !1049)
  ret i32 %182, !dbg !1213
}

; Function Attrs: noimplicitfloat
declare !dbg !1214 dso_local i32 @EftShot_TestBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1217 dso_local i32 @EftDisc_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1220 dso_local void @EftDisc_Release(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !1223 dso_local void @EftDisc_SetScale(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1224 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1227 dso_local void @EftDisc_SetFlag200(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1230 dso_local void @EftDisc_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftMulti_IsPartKind5(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #7 !dbg !1231 {
    #dbg_value(ptr %0, !1235, !DIExpression(), !1238)
    #dbg_value(i32 %1, !1236, !DIExpression(), !1238)
    #dbg_value(i32 %2, !1237, !DIExpression(), !1238)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1239
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1239
  %6 = sext i32 %1 to i64, !dbg !1240
  %7 = getelementptr %struct.EftJGroup, ptr %0, i64 %6, !dbg !1240
  %8 = getelementptr i8, ptr %7, i64 20, !dbg !1241
  %9 = load i8, ptr %8, align 4, !dbg !1241
  %10 = zext i8 %9 to i32, !dbg !1240
  %11 = getelementptr %struct.EftJPart, ptr addrspace(271) %5, i32 %2, !dbg !1242
  %12 = getelementptr %struct.EftJPart, ptr addrspace(271) %11, i32 %10, !dbg !1242
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 10, !dbg !1243
  %14 = load i8, ptr addrspace(271) %13, align 1, !dbg !1243
  %15 = icmp eq i8 %14, 5, !dbg !1244
  %16 = zext i1 %15 to i32, !dbg !1245
  ret i32 %16, !dbg !1246
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMulti_UpdateParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !2 {
    #dbg_value(i32 %0, !446, !DIExpression(), !1247)
    #dbg_value(ptr %1, !447, !DIExpression(), !1247)
    #dbg_value(ptr %2, !448, !DIExpression(), !1247)
    #dbg_value(i32 %3, !449, !DIExpression(), !1247)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1248
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1249
    #dbg_value(ptr addrspace(271) %6, !450, !DIExpression(), !1247)
    #dbg_value(i32 0, !496, !DIExpression(), !1247)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %9 = icmp eq i32 %3, 0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 164
  %11 = addrspacecast ptr addrspace(271) %10 to ptr
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 880
  %13 = addrspacecast ptr addrspace(271) %12 to ptr
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112
  %15 = addrspacecast ptr addrspace(271) %14 to ptr
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48
  %17 = addrspacecast ptr addrspace(271) %16 to ptr
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16
  %19 = icmp ult i32 %0, 16
  %20 = zext nneg i32 %0 to i64
  %21 = getelementptr inbounds nuw i32, ptr @EftMulti_UpdateParts.reported, i64 %20
  br label %22, !dbg !1250

22:                                               ; preds = %4, %81
  %23 = phi i64 [ 0, %4 ], [ %82, %81 ]
    #dbg_value(i64 %23, !496, !DIExpression(), !1247)
  %24 = load ptr addrspace(271), ptr %2, align 4, !dbg !1251
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1252
  %26 = trunc nuw nsw i64 %23 to i32, !dbg !1253
  %27 = shl nuw nsw i32 1, %26, !dbg !1253
  %28 = and i32 %25, %27, !dbg !1254
  %29 = icmp eq i32 %28, 0, !dbg !1255
  br i1 %29, label %81, label %30, !dbg !1256

30:                                               ; preds = %22
  %31 = getelementptr inbounds nuw %struct.EftJGroup, ptr %7, i64 %23, !dbg !1257
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !1258
    #dbg_value(ptr addrspace(271) %32, !497, !DIExpression(), !1259)
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !1260
  br i1 %33, label %38, label %34, !dbg !1262

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1
    #dbg_value(i32 0, !502, !DIExpression(), !1259)
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !1263
  %37 = icmp eq i8 %36, 0, !dbg !1264
  br i1 %37, label %81, label %45, !dbg !1265

38:                                               ; preds = %30
  br i1 %19, label %39, label %81, !dbg !1266

39:                                               ; preds = %38
  %40 = load i32, ptr %21, align 4, !dbg !1269
  %41 = and i32 %40, %27, !dbg !1270
  %42 = icmp eq i32 %41, 0, !dbg !1271
  br i1 %42, label %43, label %81, !dbg !1272

43:                                               ; preds = %39
  %44 = or i32 %40, %27, !dbg !1273
  store i32 %44, ptr %21, align 4, !dbg !1275
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %0, i32 noundef %26, i32 noundef %25, i32 noundef 0) #9, !dbg !1276
  br label %81, !dbg !1277

45:                                               ; preds = %34, %76
  %46 = phi i32 [ %77, %76 ], [ 0, %34 ]
    #dbg_value(i32 %46, !502, !DIExpression(), !1259)
  %47 = load i8, ptr addrspace(271) %32, align 1, !dbg !1278
    #dbg_value(ptr %2, !1235, !DIExpression(), !1279)
    #dbg_value(i8 %47, !1236, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1279)
    #dbg_value(i32 %46, !1237, !DIExpression(), !1279)
  %48 = load ptr addrspace(271), ptr %8, align 4, !dbg !1281
  %49 = zext i8 %47 to i64, !dbg !1282
  %50 = getelementptr %struct.EftJGroup, ptr %2, i64 %49, !dbg !1282
  %51 = getelementptr i8, ptr %50, i64 20, !dbg !1283
  %52 = load i8, ptr %51, align 4, !dbg !1283
  %53 = zext i8 %52 to i32, !dbg !1282
  %54 = getelementptr %struct.EftJPart, ptr addrspace(271) %48, i32 %46, !dbg !1284
  %55 = getelementptr %struct.EftJPart, ptr addrspace(271) %54, i32 %53, !dbg !1284
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 10, !dbg !1285
  %57 = load i8, ptr addrspace(271) %56, align 1, !dbg !1285
  %58 = icmp eq i8 %57, 5, !dbg !1286
  br i1 %58, label %76, label %59, !dbg !1287

59:                                               ; preds = %45
  br i1 %9, label %60, label %65, !dbg !1288

60:                                               ; preds = %59
  %61 = load i32, ptr addrspace(271) %6, align 4, !dbg !1290
  %62 = and i32 %61, 1, !dbg !1292
  %63 = and i32 %61, 4, !dbg !1293
  %64 = tail call i32 @EftEmit_GetFlagsFromReq(ptr noundef nonnull %2, ptr noundef %11, i32 noundef %0, i32 noundef %26, i32 noundef %46, i32 noundef %62, i32 noundef %63) #9, !dbg !1294
    #dbg_value(i32 %64, !503, !DIExpression(), !1295)
  br label %67, !dbg !1296

65:                                               ; preds = %59
  %66 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %2, ptr noundef %11, i32 noundef %26, i32 noundef %46) #9, !dbg !1297
    #dbg_value(i32 %66, !503, !DIExpression(), !1295)
  br label %67

67:                                               ; preds = %65, %60
  %68 = phi i32 [ %64, %60 ], [ %66, %65 ], !dbg !1299
    #dbg_value(i32 %68, !503, !DIExpression(), !1295)
  %69 = load i32, ptr addrspace(271) %6, align 4, !dbg !1300
  %70 = and i32 %69, 128, !dbg !1302
  %71 = icmp eq i32 %70, 0, !dbg !1303
  %72 = select i1 %71, i32 %68, i32 2, !dbg !1304
    #dbg_value(i32 %72, !503, !DIExpression(), !1295)
  %73 = icmp eq i32 %72, 0, !dbg !1305
  br i1 %73, label %76, label %74, !dbg !1307

74:                                               ; preds = %67
  %75 = load float, ptr addrspace(271) %18, align 4, !dbg !1308
  tail call void @EftEmit_SpawnOwn(ptr noundef nonnull %2, ptr noundef %11, ptr noundef %13, ptr noundef %15, ptr noundef %17, i32 noundef %26, i32 noundef %46, i32 noundef %72, float noundef %75) #9, !dbg !1310
  br label %76, !dbg !1311

76:                                               ; preds = %67, %74, %45
  %77 = add nuw nsw i32 %46, 1, !dbg !1312
    #dbg_value(i32 %77, !502, !DIExpression(), !1259)
  %78 = load i8, ptr addrspace(271) %35, align 1, !dbg !1263
  %79 = zext i8 %78 to i32, !dbg !1263
  %80 = icmp samesign ult i32 %77, %79, !dbg !1313
  br i1 %80, label %45, label %81, !dbg !1314, !llvm.loop !1315

81:                                               ; preds = %76, %34, %43, %39, %38, %22
  %82 = add nuw nsw i64 %23, 1, !dbg !1318
    #dbg_value(i64 %82, !496, !DIExpression(), !1247)
  %83 = icmp eq i64 %82, 19, !dbg !1319
  br i1 %83, label %84, label %22, !dbg !1320, !llvm.loop !1321

84:                                               ; preds = %81
  ret void, !dbg !1324
}

; Function Attrs: noimplicitfloat
declare !dbg !1325 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1330 dso_local i32 @EftEmit_GetFlagsFromReq(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1333 dso_local i32 @EftEmit_GetResetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1336 dso_local void @EftEmit_SpawnOwn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMulti_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1339 {
    #dbg_value(ptr %0, !1341, !DIExpression(), !1347)
    #dbg_value(ptr %1, !1342, !DIExpression(), !1347)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !1348
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1349
    #dbg_value(ptr addrspace(271) %4, !1343, !DIExpression(), !1347)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1350
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1351
    #dbg_value(ptr addrspace(271) %6, !1344, !DIExpression(), !1347)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !1352
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1353
    #dbg_value(ptr addrspace(271) %8, !1345, !DIExpression(), !1347)
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1354
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 1568) #9, !dbg !1355
  %11 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1356
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 160, !dbg !1357
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 4, !dbg !1358
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1359
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !1360
    #dbg_value(ptr addrspace(271) %14, !1346, !DIExpression(), !1347)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 52, !dbg !1361
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !1362
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !1363
  store float %16, ptr addrspace(271) %17, align 4, !dbg !1364
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !1365
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1366
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1367
  store float %19, ptr addrspace(271) %20, align 4, !dbg !1368
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !1369
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !1370
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !1371
  store float %22, ptr addrspace(271) %23, align 4, !dbg !1372
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !1373
  store float %22, ptr addrspace(271) %24, align 4, !dbg !1374
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !1375
  store float %22, ptr addrspace(271) %25, align 4, !dbg !1376
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 528, !dbg !1377
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1472, !dbg !1378
  store ptr addrspace(271) %26, ptr addrspace(271) %27, align 4, !dbg !1379
  %28 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1380
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 164, !dbg !1381
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1382
  tail call void @EftEmit_InitState(ptr noundef %28, ptr noundef %30) #9, !dbg !1383
  %31 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1384
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1385
  %33 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %32) #9, !dbg !1386
  %34 = sitofp i32 %33 to float, !dbg !1387
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !1388
  store float %34, ptr addrspace(271) %35, align 4, !dbg !1389
  %36 = load ptr addrspace(271), ptr %13, align 4, !dbg !1390
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 60, !dbg !1392
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1392
  %39 = and i32 %38, 32768, !dbg !1393
  %40 = icmp eq i32 %39, 0, !dbg !1394
  %41 = load i32, ptr addrspace(271) %6, align 4, !dbg !1395
  %42 = select i1 %40, i32 1024, i32 512
  %43 = or i32 %41, %42, !dbg !1395
  store i32 %43, ptr addrspace(271) %6, align 4, !dbg !1395
  %44 = load i32, ptr %1, align 4, !dbg !1396
  %45 = icmp eq i32 %44, 0, !dbg !1397
  br i1 %45, label %52, label %46, !dbg !1398

46:                                               ; preds = %2
  %47 = add i32 %44, -2, !dbg !1399
  %48 = icmp ult i32 %47, 14, !dbg !1400
  br i1 %48, label %49, label %52, !dbg !1401

49:                                               ; preds = %46
  %50 = shl nuw nsw i32 %44, 20, !dbg !1402
  %51 = add nsw i32 %50, -1048576, !dbg !1402
  br label %52, !dbg !1403

52:                                               ; preds = %49, %46, %2
  %53 = phi i32 [ 2048, %2 ], [ %51, %49 ], [ 4096, %46 ], !dbg !1404
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %53) #9, !dbg !1405
  ret void, !dbg !1406
}

; Function Attrs: noimplicitfloat
declare !dbg !1407 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1408 dso_local i32 @EftEmit_GetEndFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1411 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMulti_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1414 {
    #dbg_value(ptr %0, !1416, !DIExpression(), !1419)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1420
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1421
    #dbg_value(ptr addrspace(271) %3, !1417, !DIExpression(), !1419)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !1422
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1423
    #dbg_value(ptr addrspace(271) %5, !1418, !DIExpression(), !1419)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1472, !dbg !1424
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1424
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1425
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !1426
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1427
  tail call void @EftEmit_TermState(ptr noundef %8, ptr noundef %10) #9, !dbg !1428
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !1429
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1429
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !1431
  %14 = load i8, ptr addrspace(271) %13, align 4, !dbg !1431
  %15 = icmp eq i8 %14, 0, !dbg !1432
  br i1 %15, label %18, label %16, !dbg !1433

16:                                               ; preds = %1
  %17 = load i32, ptr addrspace(271) %5, align 4, !dbg !1434
  tail call void @EftShot_SetHeldFlagA8(i32 noundef %17) #9, !dbg !1436
  br label %18, !dbg !1437

18:                                               ; preds = %16, %1
  ret void, !dbg !1438
}

; Function Attrs: noimplicitfloat
declare !dbg !1439 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1440 dso_local void @EftShot_SetHeldFlagA8(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMulti_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1441 {
    #dbg_value(ptr %0, !1443, !DIExpression(), !1448)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1449
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1450
    #dbg_value(ptr addrspace(271) %3, !1444, !DIExpression(), !1448)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !1451
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1452
    #dbg_value(ptr addrspace(271) %5, !1445, !DIExpression(), !1448)
    #dbg_value(i32 0, !1446, !DIExpression(), !1448)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1453
  %7 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %6) #9, !dbg !1455
  %8 = icmp eq i32 %7, 0, !dbg !1456
  br i1 %8, label %9, label %156, !dbg !1457

9:                                                ; preds = %1
  %10 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1458
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 880, !dbg !1459
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1460
  tail call void @EftEmit_UpdateNodesReq(ptr noundef %10, ptr noundef %12) #9, !dbg !1461
  %13 = load i32, ptr addrspace(271) %3, align 4, !dbg !1462
  %14 = and i32 %13, 64, !dbg !1464
  %15 = icmp eq i32 %14, 0, !dbg !1465
  br i1 %15, label %16, label %34, !dbg !1466

16:                                               ; preds = %9
  %17 = load i32, ptr addrspace(271) %5, align 4, !dbg !1467
  %18 = tail call i32 @EftShot_TestBits(i32 noundef %17, i32 noundef 2) #9, !dbg !1470
  %19 = icmp eq i32 %18, 0, !dbg !1471
  br i1 %19, label %24, label %20, !dbg !1472

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1473
  store i8 0, ptr %21, align 1, !dbg !1475
  %22 = load i32, ptr addrspace(271) %3, align 4, !dbg !1476
  %23 = or i32 %22, 64, !dbg !1477
  store i32 %23, ptr addrspace(271) %3, align 4, !dbg !1478
  br label %34, !dbg !1479

24:                                               ; preds = %16
  %25 = load i32, ptr addrspace(271) %5, align 4, !dbg !1480
  %26 = tail call i32 @EftShot_TestBits(i32 noundef %25, i32 noundef 4) #9, !dbg !1482
  %27 = icmp eq i32 %26, 0, !dbg !1483
  br i1 %27, label %28, label %30, !dbg !1484

28:                                               ; preds = %24
  %29 = load i32, ptr addrspace(271) %3, align 4, !dbg !1485
  br label %34, !dbg !1484

30:                                               ; preds = %24
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1487
  store i8 2, ptr %31, align 1, !dbg !1489
  %32 = load i32, ptr addrspace(271) %3, align 4, !dbg !1490
  %33 = or i32 %32, 64, !dbg !1491
  store i32 %33, ptr addrspace(271) %3, align 4, !dbg !1492
  br label %34, !dbg !1493

34:                                               ; preds = %28, %20, %30, %9
  %35 = phi i32 [ %29, %28 ], [ %23, %20 ], [ %33, %30 ], [ %13, %9 ], !dbg !1485
  %36 = and i32 %35, 64, !dbg !1494
  %37 = icmp eq i32 %36, 0, !dbg !1495
  br i1 %37, label %81, label %38, !dbg !1496

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1497
  %40 = load i8, ptr %39, align 1, !dbg !1499
  switch i8 %40, label %81 [
    i8 0, label %41
    i8 2, label %52
    i8 4, label %73
    i8 1, label %80
    i8 3, label %80
    i8 5, label %80
  ], !dbg !1500

41:                                               ; preds = %38
  %42 = load i32, ptr addrspace(271) %5, align 4, !dbg !1501
  %43 = tail call i32 @EftShot_TestBits(i32 noundef %42, i32 noundef 2) #9, !dbg !1504
  %44 = icmp eq i32 %43, 0, !dbg !1505
  br i1 %44, label %81, label %45, !dbg !1506

45:                                               ; preds = %41
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !1507
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !1509
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 912, !dbg !1510
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1511
  %50 = load i32, ptr addrspace(271) %5, align 4, !dbg !1512
  %51 = tail call i32 @EftAim_GetDir(ptr noundef %47, ptr noundef %49, i32 noundef %50) #9, !dbg !1513
  store i8 1, ptr %39, align 1, !dbg !1514
  br label %81, !dbg !1515

52:                                               ; preds = %38
  %53 = load i32, ptr addrspace(271) %5, align 4, !dbg !1516
  %54 = tail call i32 @EftShot_TestBits(i32 noundef %53, i32 noundef 4) #9, !dbg !1518
  %55 = icmp eq i32 %54, 0, !dbg !1519
  br i1 %55, label %81, label %56, !dbg !1520

56:                                               ; preds = %52
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !1521
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1523
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 976, !dbg !1524
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !1525
  tail call void @Vec4_Copy(ptr noundef %58, ptr noundef %60) #9, !dbg !1526
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !1527
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1528
  tail call void @Vec4_Copy(ptr noundef %62, ptr noundef %58) #9, !dbg !1529
  %63 = load i32, ptr addrspace(271) %5, align 4, !dbg !1530
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !1531
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1532
  tail call void @BtlCharApi_GetNodePos(i32 noundef %63, i32 noundef 17, ptr noundef %65) #9, !dbg !1533
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !1534
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1535
  %68 = load i32, ptr addrspace(271) %5, align 4, !dbg !1536
  tail call void @EftAim_GetDirKeep(ptr noundef %10, ptr noundef %67, ptr noundef %62, i32 noundef %68) #9, !dbg !1537
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !1538
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !1539
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1540
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !1540
  tail call void @Vec3_Scale(ptr noundef %70, ptr noundef %67, float noundef %72) #9, !dbg !1541
  store i8 3, ptr %39, align 1, !dbg !1542
  br label %81, !dbg !1543

73:                                               ; preds = %38
  %74 = load i32, ptr addrspace(271) %5, align 4, !dbg !1544
  %75 = tail call i32 @EftShot_TestBits(i32 noundef %74, i32 noundef 8) #9, !dbg !1546
  %76 = icmp eq i32 %75, 0, !dbg !1547
  br i1 %76, label %81, label %77, !dbg !1548

77:                                               ; preds = %73
  %78 = load i32, ptr addrspace(271) %3, align 4, !dbg !1549
  %79 = or i32 %78, 9, !dbg !1551
  store i32 %79, ptr addrspace(271) %3, align 4, !dbg !1552
  store i8 5, ptr %39, align 1, !dbg !1553
  br label %81, !dbg !1554

80:                                               ; preds = %38, %38, %38
    #dbg_value(i32 1, !1446, !DIExpression(), !1448)
  br label %81, !dbg !1555

81:                                               ; preds = %80, %38, %45, %41, %56, %52, %77, %73, %34
  %82 = phi i1 [ true, %38 ], [ true, %45 ], [ true, %41 ], [ true, %56 ], [ true, %52 ], [ true, %77 ], [ true, %73 ], [ false, %80 ], [ true, %34 ], !dbg !1448
    #dbg_value(i32 poison, !1446, !DIExpression(), !1448)
  %83 = load i32, ptr addrspace(271) %5, align 4, !dbg !1556
  %84 = tail call i32 @EftMulti_UpdatePieces(i32 noundef %83, ptr noundef nonnull %0) #11, !dbg !1557
    #dbg_value(i32 %84, !1447, !DIExpression(), !1448)
  %85 = icmp ne i32 %84, 0, !dbg !1558
  br i1 %85, label %92, label %86, !dbg !1560

86:                                               ; preds = %81
  %87 = load i32, ptr addrspace(271) %3, align 4, !dbg !1561
  %88 = and i32 %87, 256, !dbg !1562
  %89 = icmp eq i32 %88, 0, !dbg !1563
  br i1 %89, label %92, label %90, !dbg !1564

90:                                               ; preds = %86
  %91 = or i32 %87, 1, !dbg !1565
  store i32 %91, ptr addrspace(271) %3, align 4, !dbg !1567
  br label %92, !dbg !1568

92:                                               ; preds = %90, %86, %81
  %93 = load i32, ptr addrspace(271) %5, align 4, !dbg !1569
  %94 = tail call i32 @EftShot_TestBits(i32 noundef %93, i32 noundef 1024) #9, !dbg !1571
  %95 = icmp eq i32 %94, 0, !dbg !1572
  br i1 %95, label %103, label %96, !dbg !1573

96:                                               ; preds = %92
  %97 = load i32, ptr addrspace(271) %3, align 4, !dbg !1574
  %98 = lshr i32 %97, 1, !dbg !1577
  %99 = and i32 %98, 4, !dbg !1577
  %100 = xor i32 %99, 4, !dbg !1577
  %101 = or i32 %97, %100, !dbg !1577
  %102 = or i32 %101, 1, !dbg !1578
  store i32 %102, ptr addrspace(271) %3, align 4, !dbg !1579
  br label %103, !dbg !1580

103:                                              ; preds = %96, %92
  %104 = load i32, ptr addrspace(271) %5, align 4, !dbg !1581
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1472, !dbg !1582
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !1582
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !1583
  tail call void @EftMulti_UpdateParts(i32 noundef %104, ptr noundef nonnull %0, ptr noundef %107, i32 noundef 0) #11, !dbg !1584
  br i1 %82, label %112, label %108, !dbg !1585

108:                                              ; preds = %103
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1587
  %110 = load i8, ptr %109, align 1, !dbg !1589
  %111 = add i8 %110, 1, !dbg !1590
  store i8 %111, ptr %109, align 1, !dbg !1591
  br label %112, !dbg !1592

112:                                              ; preds = %108, %103
  %113 = load i32, ptr addrspace(271) %3, align 4, !dbg !1593
  %114 = and i32 %113, 1, !dbg !1595
  %115 = icmp eq i32 %114, 0, !dbg !1596
  br i1 %115, label %116, label %120, !dbg !1597

116:                                              ; preds = %112
  %117 = and i32 %113, 2
  %118 = icmp eq i32 %117, 0
  %119 = or i1 %85, %118, !dbg !1598
  br i1 %119, label %141, label %127, !dbg !1598

120:                                              ; preds = %112
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1600
  %122 = load float, ptr addrspace(271) %121, align 4, !dbg !1602
  %123 = fadd float %122, 1.000000e+00, !dbg !1603
  store float %123, ptr addrspace(271) %121, align 4, !dbg !1604
  %124 = and i32 %113, 2
  %125 = icmp eq i32 %124, 0
  %126 = or i1 %85, %125, !dbg !1605
  br i1 %126, label %128, label %127, !dbg !1605

127:                                              ; preds = %120, %116
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !1606
  br label %156, !dbg !1608

128:                                              ; preds = %120
  %129 = and i32 %113, 4, !dbg !1609
  %130 = icmp eq i32 %129, 0, !dbg !1613
  br i1 %130, label %133, label %131, !dbg !1614

131:                                              ; preds = %128
  %132 = or i32 %113, 2, !dbg !1615
  store i32 %132, ptr addrspace(271) %3, align 4, !dbg !1617
  br label %156, !dbg !1618

133:                                              ; preds = %128
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1619
  %135 = load float, ptr addrspace(271) %134, align 4, !dbg !1619
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !1621
  %137 = load float, ptr addrspace(271) %136, align 4, !dbg !1621
  %138 = fcmp ult float %135, %137, !dbg !1622
  br i1 %138, label %156, label %139, !dbg !1623

139:                                              ; preds = %133
  %140 = or i32 %113, 2, !dbg !1624
  store i32 %140, ptr addrspace(271) %3, align 4, !dbg !1626
  br label %156, !dbg !1627

141:                                              ; preds = %116
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !1628
  %143 = load ptr addrspace(271), ptr addrspace(271) %142, align 4, !dbg !1628
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 60, !dbg !1630
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !1630
  %146 = and i32 %145, 1, !dbg !1631
  %147 = icmp eq i32 %146, 0, !dbg !1632
  %148 = and i32 %113, 16
  %149 = icmp eq i32 %148, 0
  %150 = or i1 %149, %147, !dbg !1633
  br i1 %150, label %156, label %151, !dbg !1633

151:                                              ; preds = %141
  %152 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !1634
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !1638
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !1639
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !1640
  tail call void @EftEmit_UpdateTrailWidth(ptr noundef %153, ptr noundef %155) #9, !dbg !1641
  br label %156, !dbg !1642

156:                                              ; preds = %127, %141, %151, %131, %139, %133, %1
  ret void, !dbg !1643
}

; Function Attrs: noimplicitfloat
declare !dbg !1644 dso_local i32 @BtlScene_IsCharStopped(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1647 dso_local void @EftEmit_UpdateNodesReq(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1650 dso_local i32 @EftAim_GetDir(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1653 dso_local void @EftAim_GetDirKeep(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1656 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1659 dso_local void @EftEmit_UpdateTrailWidth(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMulti_PostUpdate(ptr noundef %0) local_unnamed_addr #0 !dbg !1660 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1665
    #dbg_assign(i1 poison, !1663, !DIExpression(), !1665, ptr %2, !DIExpression(), !1666)
    #dbg_value(ptr %0, !1662, !DIExpression(), !1666)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1667
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1668
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1669
    #dbg_value(ptr addrspace(271) %4, !1664, !DIExpression(), !1666)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !1670
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1670
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1672
  %8 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %7) #9, !dbg !1673
  %9 = icmp eq i32 %8, 0, !dbg !1674
  br i1 %9, label %10, label %43, !dbg !1675

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1472, !dbg !1676
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1676
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1677
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164, !dbg !1678
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1679
  tail call void @EftEmit_UpdateAlive(ptr noundef %13, ptr noundef %15) #9, !dbg !1680
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1681
  %17 = load i16, ptr %16, align 4, !dbg !1681
  %18 = and i16 %17, 1, !dbg !1683
  %19 = icmp eq i16 %18, 0, !dbg !1684
  br i1 %19, label %31, label %20, !dbg !1685

20:                                               ; preds = %10
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1686
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !1688
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1689
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef nonnull %21, ptr noundef %23) #9, !dbg !1690
  call void @Vec3_Copy(ptr noundef %23, ptr noundef nonnull %21) #9, !dbg !1691
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !1692
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1693
  call void @Vec3_Add(ptr noundef %25, ptr noundef %25, ptr noundef nonnull %2) #9, !dbg !1694
  %26 = load i32, ptr addrspace(271) %4, align 4, !dbg !1695
  %27 = and i32 %26, 32, !dbg !1697
  %28 = icmp eq i32 %27, 0, !dbg !1698
  br i1 %28, label %29, label %36, !dbg !1699

29:                                               ; preds = %20
  %30 = or disjoint i32 %26, 32, !dbg !1700
  br label %34, !dbg !1702

31:                                               ; preds = %10
  %32 = load i32, ptr addrspace(271) %4, align 4, !dbg !1703
  %33 = and i32 %32, -33, !dbg !1705
  br label %34

34:                                               ; preds = %31, %29
  %35 = phi i32 [ %30, %29 ], [ %33, %31 ]
  store i32 %35, ptr addrspace(271) %4, align 4, !dbg !1706
  br label %36, !dbg !1707

36:                                               ; preds = %34, %20
  %37 = phi i32 [ %26, %20 ], [ %35, %34 ]
  %38 = load i16, ptr %16, align 4, !dbg !1707
  %39 = and i16 %38, 4, !dbg !1709
  %40 = icmp eq i16 %39, 0, !dbg !1710
  br i1 %40, label %43, label %41, !dbg !1711

41:                                               ; preds = %36
  %42 = or i32 %37, 1, !dbg !1712
  store i32 %42, ptr addrspace(271) %4, align 4, !dbg !1714
  br label %43, !dbg !1715

43:                                               ; preds = %36, %41, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1716
  ret void, !dbg !1717
}

; Function Attrs: noimplicitfloat
declare !dbg !1718 dso_local void @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1719 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1720 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMulti_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1721 {
    #dbg_value(ptr %0, !1723, !DIExpression(), !1725)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1726
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1727
    #dbg_value(ptr addrspace(271) %3, !1724, !DIExpression(), !1725)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1728
  %5 = and i32 %4, 128, !dbg !1730
  %6 = icmp eq i32 %5, 0, !dbg !1731
  br i1 %6, label %7, label %14, !dbg !1732

7:                                                ; preds = %1
  %8 = or disjoint i32 %4, 128, !dbg !1733
  store i32 %8, ptr addrspace(271) %3, align 4, !dbg !1735
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1472, !dbg !1736
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1736
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1737
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !1738
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1739
  tail call void @EftEmit_KillAll(ptr noundef %11, ptr noundef %13) #9, !dbg !1740
  br label %14, !dbg !1741

14:                                               ; preds = %7, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !1742
  ret void, !dbg !1743
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftMulti_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !1744 {
    #dbg_value(ptr %0, !1746, !DIExpression(), !1747)
  ret void, !dbg !1748
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMultiMgr_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1749 {
    #dbg_value(ptr %0, !1751, !DIExpression(), !1759)
    #dbg_value(ptr %1, !1752, !DIExpression(), !1759)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1760
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1761
    #dbg_value(ptr addrspace(271) %4, !1753, !DIExpression(), !1759)
  tail call void @EftShot_Nop(i32 noundef 1328) #9, !dbg !1762
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1763
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 1328) #9, !dbg !1764
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1765
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1765
  %9 = load i16, ptr addrspace(271) %8, align 4, !dbg !1766
  switch i16 %9, label %17 [
    i16 344, label %10
    i16 514, label %10
  ], !dbg !1767

10:                                               ; preds = %2, %2
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1768
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !1768
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1769
  %14 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %13, i32 noundef 1) #9, !dbg !1770
    #dbg_value(ptr %14, !1754, !DIExpression(), !1771)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1772
    #dbg_value(ptr addrspace(271) %15, !1758, !DIExpression(), !1771)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1773
  tail call void @EftTexSet_Load32(ptr noundef %16, ptr noundef %14) #9, !dbg !1774
  br label %17, !dbg !1775

17:                                               ; preds = %2, %10
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 528, !dbg !1776
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1777
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1778
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !1778
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1779
  tail call void @EftEmit_LoadSet(ptr noundef nonnull %1, ptr noundef %19, i32 noundef 0, ptr noundef %22, i32 noundef 0, i32 noundef 4) #9, !dbg !1780
  tail call void @BtlTask_CreateChildList(ptr noundef nonnull %0, i32 noundef 2, i32 noundef 1568) #9, !dbg !1781
  ret void, !dbg !1782
}

; Function Attrs: noimplicitfloat
declare !dbg !1783 dso_local ptr @BtlScene_GetPackEntry(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1786 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMultiMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1789 {
    #dbg_value(ptr %0, !1791, !DIExpression(), !1792)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1793
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1793
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 528, !dbg !1794
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1795
  tail call void @EftEmit_FreeSet(ptr noundef %5) #9, !dbg !1796
  ret void, !dbg !1797
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMultiMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1798 {
    #dbg_value(ptr %0, !1800, !DIExpression(), !1802)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1803
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1804
    #dbg_value(ptr addrspace(271) %3, !1801, !DIExpression(), !1802)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 528, !dbg !1805
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1806
  tail call void @EftEmit_BeginFrame(ptr noundef %5) #9, !dbg !1807
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 524, !dbg !1808
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !1809
  ret void, !dbg !1810
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftMultiMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !1811 {
    #dbg_value(ptr %0, !1813, !DIExpression(), !1814)
  ret void, !dbg !1815
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_InitProp(ptr noundef %0) local_unnamed_addr #0 !dbg !1816 {
    #dbg_value(ptr %0, !1818, !DIExpression(), !1824)
  %2 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !1825
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1826
    #dbg_value(ptr addrspace(271) %3, !1819, !DIExpression(), !1824)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1827
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1828
    #dbg_value(ptr addrspace(271) %5, !1820, !DIExpression(), !1824)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !1829
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1830
    #dbg_value(ptr addrspace(271) %7, !1821, !DIExpression(), !1824)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1456, !dbg !1831
    #dbg_value(ptr addrspace(271) %8, !1822, !DIExpression(), !1824)
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1832
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 112) #9, !dbg !1833
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !1834
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 16, !dbg !1834
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 36, !dbg !1835
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1835
  %15 = load i16, ptr addrspace(271) %14, align 4, !dbg !1836
  switch i16 %15, label %51 [
    i16 357, label %16
    i16 358, label %28
    i16 410, label %31
    i16 503, label %34
    i16 504, label %37
    i16 505, label %40
    i16 705, label %43
  ], !dbg !1837

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1536, !dbg !1838
  store float 0x3FD9999980000000, ptr addrspace(271) %17, align 16, !dbg !1840
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1540, !dbg !1841
  store float 1.000000e+00, ptr addrspace(271) %18, align 4, !dbg !1842
  %19 = tail call float @BtlScene_RandF() #9, !dbg !1843
  %20 = fmul float %19, 0x3FB9999980000000, !dbg !1844
  %21 = fadd float %20, 0x3FA9999980000000, !dbg !1845
  %22 = fmul float %21, 0x400921FB40000000, !dbg !1846
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1552, !dbg !1847
  store float %22, ptr addrspace(271) %23, align 16, !dbg !1848
  %24 = tail call float @BtlScene_RandF() #9, !dbg !1849
  %25 = fmul float %24, 0x3FD9999980000000, !dbg !1850
  %26 = fadd float %25, 0x3FD9999980000000, !dbg !1851
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1544, !dbg !1852
  store float %26, ptr addrspace(271) %27, align 8, !dbg !1853
  br label %46, !dbg !1854

28:                                               ; preds = %1
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1536, !dbg !1855
  store float 0x3FE3333320000000, ptr addrspace(271) %29, align 16, !dbg !1856
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1540, !dbg !1857
  store float 1.000000e+00, ptr addrspace(271) %30, align 4, !dbg !1858
  br label %46, !dbg !1859

31:                                               ; preds = %1
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1536, !dbg !1860
  store float 1.000000e+00, ptr addrspace(271) %32, align 16, !dbg !1861
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1540, !dbg !1862
  store float 1.000000e+00, ptr addrspace(271) %33, align 4, !dbg !1863
  br label %46, !dbg !1864

34:                                               ; preds = %1
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1536, !dbg !1865
  store float 1.000000e+00, ptr addrspace(271) %35, align 16, !dbg !1866
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1540, !dbg !1867
  store float 1.000000e+00, ptr addrspace(271) %36, align 4, !dbg !1868
  br label %46, !dbg !1869

37:                                               ; preds = %1
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1536, !dbg !1870
  store float 3.000000e+00, ptr addrspace(271) %38, align 16, !dbg !1871
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1540, !dbg !1872
  store float 1.000000e+00, ptr addrspace(271) %39, align 4, !dbg !1873
  br label %46, !dbg !1874

40:                                               ; preds = %1
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1536, !dbg !1875
  store float 2.000000e+00, ptr addrspace(271) %41, align 16, !dbg !1876
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1540, !dbg !1877
  store float 1.000000e+00, ptr addrspace(271) %42, align 4, !dbg !1878
  br label %46, !dbg !1879

43:                                               ; preds = %1
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1536, !dbg !1880
  store float 1.000000e+00, ptr addrspace(271) %44, align 16, !dbg !1881
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1540, !dbg !1882
  store float 5.000000e+00, ptr addrspace(271) %45, align 4, !dbg !1883
  br label %46, !dbg !1884

46:                                               ; preds = %16, %28, %31, %34, %37, %40, %43
  %47 = phi i32 [ 24, %43 ], [ 8, %40 ], [ 8, %37 ], [ 16, %34 ], [ 8, %31 ], [ 16, %28 ], [ 48, %16 ]
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1560, !dbg !1885
  %49 = load i32, ptr addrspace(271) %48, align 8, !dbg !1885
  %50 = or i32 %49, %47, !dbg !1885
  store i32 %50, ptr addrspace(271) %48, align 8, !dbg !1885
  br label %51, !dbg !1886

51:                                               ; preds = %46, %1
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 804, !dbg !1886
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1886
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1887
  %55 = tail call i32 @EftObj_Create(ptr noundef %9, ptr noundef %54) #9, !dbg !1888
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1556, !dbg !1889
  store i32 %55, ptr addrspace(271) %56, align 4, !dbg !1890
  tail call void @EftObj_SetVisible(i32 noundef %55, i32 noundef 0) #9, !dbg !1891
  ret void, !dbg !1892
}

; Function Attrs: noimplicitfloat
declare !dbg !1893 dso_local float @BtlScene_RandF() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1896 dso_local i32 @EftObj_Create(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1899 dso_local void @EftObj_SetVisible(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_UpdateProp(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1902 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !1911
    #dbg_assign(i1 poison, !1905, !DIExpression(), !1911, ptr %2, !DIExpression(), !1912)
    #dbg_value(ptr %0, !1904, !DIExpression(), !1912)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1913
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1914
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1915
    #dbg_value(ptr addrspace(271) %4, !1906, !DIExpression(), !1912)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !1916
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !1917
    #dbg_value(ptr addrspace(271) %6, !1907, !DIExpression(), !1912)
  %7 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 64) #9, !dbg !1918
    #dbg_value(ptr addrspace(271) %4, !1908, !DIExpression(DW_OP_plus_uconst, 1456, DW_OP_stack_value), !1912)
  %8 = load i32, ptr addrspace(271) %6, align 4, !dbg !1919
  %9 = call i32 @EftShot_TestBits(i32 noundef %8, i32 noundef 2) #9, !dbg !1921
  %10 = icmp eq i32 %9, 0, !dbg !1922
  br i1 %10, label %25, label %11, !dbg !1923

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1560, !dbg !1924
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !1924
  %14 = and i32 %13, 16, !dbg !1927
  %15 = icmp eq i32 %14, 0, !dbg !1928
  br i1 %15, label %18, label %16, !dbg !1929

16:                                               ; preds = %11
  %17 = or i32 %13, 64, !dbg !1930
  store i32 %17, ptr addrspace(271) %12, align 8, !dbg !1932
  br label %18, !dbg !1933

18:                                               ; preds = %16, %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !1934
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1935
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 880, !dbg !1936
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1937
  call void @Vec4_Copy(ptr noundef %20, ptr noundef %22) #9, !dbg !1938
  %23 = load i32, ptr addrspace(271) %12, align 8, !dbg !1939
  %24 = or i32 %23, 1, !dbg !1940
  store i32 %24, ptr addrspace(271) %12, align 8, !dbg !1941
  br label %25, !dbg !1942

25:                                               ; preds = %18, %1
  %26 = load i32, ptr addrspace(271) %6, align 4, !dbg !1943
  %27 = call i32 @EftShot_TestBits(i32 noundef %26, i32 noundef 4) #9, !dbg !1945
  %28 = icmp eq i32 %27, 0, !dbg !1946
  br i1 %28, label %38, label %29, !dbg !1947

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1560, !dbg !1948
  %31 = load i32, ptr addrspace(271) %30, align 8, !dbg !1948
  %32 = shl i32 %31, 2, !dbg !1951
  %33 = and i32 %32, 64, !dbg !1951
  %34 = xor i32 %33, 64, !dbg !1951
  %35 = and i32 %31, -4, !dbg !1952
  %36 = or i32 %35, %34, !dbg !1952
  %37 = or disjoint i32 %36, 2, !dbg !1953
  store i32 %37, ptr addrspace(271) %30, align 8, !dbg !1954
  br label %38, !dbg !1955

38:                                               ; preds = %29, %25
  %39 = load i32, ptr addrspace(271) %4, align 16, !dbg !1956
  %40 = and i32 %39, 5, !dbg !1958
  %41 = icmp eq i32 %40, 0, !dbg !1959
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1560
  %43 = load i32, ptr addrspace(271) %42, align 8, !dbg !1912
  br i1 %41, label %46, label %44, !dbg !1960

44:                                               ; preds = %38
  %45 = and i32 %43, -65, !dbg !1961
  store i32 %45, ptr addrspace(271) %42, align 8, !dbg !1963
  br label %46, !dbg !1964

46:                                               ; preds = %38, %44
  %47 = phi i32 [ %45, %44 ], [ %43, %38 ], !dbg !1965
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1560, !dbg !1965
  %49 = and i32 %47, 1, !dbg !1967
  %50 = icmp eq i32 %49, 0, !dbg !1968
  br i1 %50, label %79, label %51, !dbg !1969

51:                                               ; preds = %46
  %52 = and i32 %47, 16, !dbg !1970
  %53 = icmp eq i32 %52, 0, !dbg !1973
  br i1 %53, label %60, label %54, !dbg !1974

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !1975
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !1977
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 880, !dbg !1978
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1979
  call void @Vec4_Copy(ptr noundef %56, ptr noundef %58) #9, !dbg !1980
  %59 = load i32, ptr addrspace(271) %48, align 8, !dbg !1981
  br label %60, !dbg !1983

60:                                               ; preds = %54, %51
  %61 = phi i32 [ %59, %54 ], [ %47, %51 ], !dbg !1981
  %62 = and i32 %61, 32, !dbg !1984
  %63 = icmp eq i32 %62, 0, !dbg !1985
  br i1 %63, label %79, label %64, !dbg !1986

64:                                               ; preds = %60
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1552, !dbg !1987
  %66 = load float, ptr addrspace(271) %65, align 16, !dbg !1987
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1548, !dbg !1989
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !1990
  %69 = fadd float %66, %68, !dbg !1991
  store float %69, ptr addrspace(271) %67, align 4, !dbg !1992
  %70 = call float @Mathf_Cos(float noundef %69) #9, !dbg !1993
  %71 = call float @EftMath_WrapAngle(float noundef %70) #9, !dbg !1994
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1544, !dbg !1995
  %73 = load float, ptr addrspace(271) %72, align 8, !dbg !1995
  %74 = fmul float %71, %73, !dbg !1996
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1524, !dbg !1997
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !1998
  %77 = fadd float %76, %74, !dbg !1999
  store float %77, ptr addrspace(271) %75, align 4, !dbg !2000
  %78 = load i32, ptr addrspace(271) %48, align 8, !dbg !2001
  br label %79, !dbg !2003

79:                                               ; preds = %60, %64, %46
  %80 = phi i32 [ %61, %60 ], [ %78, %64 ], [ %47, %46 ], !dbg !2001
  %81 = and i32 %80, 2, !dbg !2004
  %82 = icmp eq i32 %81, 0, !dbg !2005
  br i1 %82, label %92, label %83, !dbg !2006

83:                                               ; preds = %79
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !2007
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !2009
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2010
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !2011
  call void @Vec4_Copy(ptr noundef %85, ptr noundef %87) #9, !dbg !2012
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1540, !dbg !2013
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !2014
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1536, !dbg !2015
  store float %89, ptr addrspace(271) %90, align 16, !dbg !2016
  %91 = load i32, ptr addrspace(271) %48, align 8, !dbg !2017
  br label %92, !dbg !2019

92:                                               ; preds = %83, %79
  %93 = phi i32 [ %91, %83 ], [ %80, %79 ], !dbg !2017
  %94 = and i32 %93, 64, !dbg !2020
  %95 = icmp eq i32 %94, 0, !dbg !2021
  br i1 %95, label %121, label %96, !dbg !2022

96:                                               ; preds = %92
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2023
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !2025
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !2025
  %100 = fneg float %99, !dbg !2026
  %101 = call float @Mathf_Asin(float noundef %100) #9, !dbg !2027
  %102 = call float @EftMath_WrapAngle(float noundef %101) #9, !dbg !2028
    #dbg_value(float %102, !1909, !DIExpression(), !1912)
  %103 = load float, ptr addrspace(271) %97, align 16, !dbg !2029
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !2030
  %105 = load float, ptr addrspace(271) %104, align 8, !dbg !2030
  %106 = call float @Port_atan2f(float noundef %103, float noundef %105) #9, !dbg !2031
  %107 = call float @EftMath_WrapAngle(float noundef %106) #9, !dbg !2032
    #dbg_value(float %107, !1910, !DIExpression(), !1912)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #9, !dbg !2033
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1536, !dbg !2034
  %109 = load float, ptr addrspace(271) %108, align 16, !dbg !2034
  call void @Mtx_ScaleDiagUniform(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %109) #9, !dbg !2035
  %110 = load i32, ptr addrspace(271) %48, align 8, !dbg !2036
  %111 = and i32 %110, 8, !dbg !2038
  %112 = icmp eq i32 %111, 0, !dbg !2039
  br i1 %112, label %114, label %113, !dbg !2040

113:                                              ; preds = %96
  call void @Mtx_RotateY(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0x400921FB40000000) #9, !dbg !2041
  br label %114, !dbg !2043

114:                                              ; preds = %113, %96
  call void @Mtx_RotateX(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %102) #9, !dbg !2044
  call void @Mtx_RotateY(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %107) #9, !dbg !2045
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1520, !dbg !2046
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !2047
  call void @Mtx_Translate(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %116) #9, !dbg !2048
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !2049
  %118 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !2050
  call void @Mtx_Translate(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %118) #9, !dbg !2051
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1556, !dbg !2052
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !2052
  call void @EftObj_SetMtx(i32 noundef %120, ptr noundef nonnull %2) #9, !dbg !2053
  br label %121, !dbg !2054

121:                                              ; preds = %114, %92
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2055
  ret void, !dbg !2056
}

; Function Attrs: noimplicitfloat
declare !dbg !2057 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2060 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2061 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2062 dso_local void @Mtx_ScaleDiagUniform(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2063 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2064 dso_local void @Mtx_Translate(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2067 dso_local void @EftObj_SetMtx(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_ShowProp(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2070 {
    #dbg_value(ptr %0, !2072, !DIExpression(), !2076)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2077
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2078
    #dbg_value(ptr addrspace(271) %3, !2073, !DIExpression(), !2076)
    #dbg_value(ptr addrspace(271) %3, !2074, !DIExpression(DW_OP_plus_uconst, 1456, DW_OP_stack_value), !2076)
    #dbg_value(ptr addrspace(271) poison, !2075, !DIExpression(), !2076)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1560, !dbg !2079
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !2079
  %6 = and i32 %5, 64, !dbg !2081
  %7 = icmp eq i32 %6, 0, !dbg !2082
  br i1 %7, label %18, label %8, !dbg !2083

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !2084
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 16, !dbg !2085
    #dbg_value(ptr addrspace(271) %10, !2075, !DIExpression(), !2076)
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2086
  %12 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %11, i32 noundef 1) #9, !dbg !2089
  %13 = icmp eq i32 %12, 0, !dbg !2090
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1556, !dbg !2091
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2091
  br i1 %13, label %16, label %17, !dbg !2092

16:                                               ; preds = %8
  tail call void @EftObj_SetVisible(i32 noundef %15, i32 noundef 1) #9, !dbg !2093
  br label %21, !dbg !2095

17:                                               ; preds = %8
  tail call void @EftObj_SetVisible(i32 noundef %15, i32 noundef 0) #9, !dbg !2096
  br label %21

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1556, !dbg !2098
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2098
  tail call void @EftObj_SetVisible(i32 noundef %20, i32 noundef 0) #9, !dbg !2100
  br label %21

21:                                               ; preds = %16, %17, %18
  ret void, !dbg !2101
}

; Function Attrs: noimplicitfloat
declare !dbg !2102 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_FreeProp(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2103 {
    #dbg_value(ptr %0, !2105, !DIExpression(), !2106)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2107
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2107
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1556, !dbg !2108
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2108
  tail call void @EftObj_Destroy(i32 noundef %5) #9, !dbg !2109
  ret void, !dbg !2110
}

; Function Attrs: noimplicitfloat
declare !dbg !2111 dso_local void @EftObj_Destroy(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_AddHit(ptr noundef %0) local_unnamed_addr #0 !dbg !2112 {
    #dbg_value(ptr %0, !2114, !DIExpression(), !2145)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2146
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2147
    #dbg_value(ptr addrspace(271) %3, !2115, !DIExpression(), !2145)
  %4 = tail call ptr @EftHit_GetNew() #9, !dbg !2148
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2149
    #dbg_value(ptr addrspace(271) %5, !2116, !DIExpression(), !2145)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !2150
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !2151
  %p32fix.2 = addrspacecast ptr addrspace(271) %6 to ptr
  %p32fix.3 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.2, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !2152
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !2153
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !2154
  %p32fix.4 = addrspacecast ptr addrspace(271) %8 to ptr
  %p32fix.5 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.4, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !2155
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !2156
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !2157
  %p32fix.6 = addrspacecast ptr addrspace(271) %10 to ptr
  %p32fix.7 = addrspacecast ptr addrspace(271) %11 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.6, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.7, i64 16, i1 false), !dbg !2158
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !2159
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !2160
  %p32fix.8 = addrspacecast ptr addrspace(271) %12 to ptr
  %p32fix.9 = addrspacecast ptr addrspace(271) %13 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.8, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.9, i64 16, i1 false), !dbg !2161
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2162
  %15 = load float, ptr addrspace(271) %14, align 16, !dbg !2162
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !2163
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2164
  %18 = tail call float @EftEmit_GetTrailWidth(ptr noundef %17) #9, !dbg !2165
  %19 = fmul float %15, %18, !dbg !2166
    #dbg_value(float %19, !2137, !DIExpression(), !2145)
  %20 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2167
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !2168
  store ptr addrspace(271) %20, ptr addrspace(271) %21, align 16, !dbg !2169
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !2170
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 16, !dbg !2171
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !2172
  store ptr addrspace(271) %23, ptr addrspace(271) %24, align 4, !dbg !2173
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 36, !dbg !2174
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !2174
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 8, !dbg !2175
  %28 = load i8, ptr addrspace(271) %27, align 4, !dbg !2176
  switch i8 %28, label %42 [
    i8 1, label %29
    i8 0, label %36
  ], !dbg !2177

29:                                               ; preds = %1
  %30 = tail call ptr @EftHitArena_AllocBox() #9, !dbg !2178
    #dbg_value(ptr addrspace(271) poison, !2138, !DIExpression(), !2179)
  %31 = tail call ptr @EftHitArena_AllocBox() #9, !dbg !2180
    #dbg_value(ptr addrspace(271) poison, !2141, !DIExpression(), !2179)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 944, !dbg !2181
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !2182
  %34 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2183
  tail call void @ColCapsule_Set(ptr noundef %30, ptr noundef %33, ptr noundef %34, float noundef %19) #9, !dbg !2184
  %35 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2185
  tail call void @ColCapsule_Set(ptr noundef %31, ptr noundef %33, ptr noundef %35, float noundef %19) #9, !dbg !2186
  tail call void @EftHit_SetShapeBoxes(ptr noundef %4, ptr noundef %30, ptr noundef %31) #9, !dbg !2187
  br label %41

36:                                               ; preds = %1
  %37 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !2188
    #dbg_value(ptr addrspace(271) poison, !2142, !DIExpression(), !2189)
  %38 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !2190
    #dbg_value(ptr addrspace(271) poison, !2144, !DIExpression(), !2189)
  %39 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2191
  tail call void @ColSphere_Set(ptr noundef %37, ptr noundef %39, float noundef %19) #9, !dbg !2192
  %40 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2193
  tail call void @ColSphere_Set(ptr noundef %38, ptr noundef %40, float noundef %19) #9, !dbg !2194
  tail call void @EftHit_SetShapeSpheres(ptr noundef %4, ptr noundef %37, ptr noundef %38) #9, !dbg !2195
  br label %41

41:                                               ; preds = %36, %29
  tail call void @EftHit_Add(ptr noundef %4) #9, !dbg !2196
  br label %42, !dbg !2197

42:                                               ; preds = %1, %41
  ret void, !dbg !2198
}

; Function Attrs: noimplicitfloat
declare !dbg !2199 dso_local ptr @EftHit_GetNew() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !2203 dso_local float @EftEmit_GetTrailWidth(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2206 dso_local ptr @EftHitArena_AllocBox() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2209 dso_local void @ColCapsule_Set(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2212 dso_local void @EftHit_SetShapeBoxes(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2215 dso_local ptr @EftHitArena_AllocSphere() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2216 dso_local void @ColSphere_Set(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2217 dso_local void @EftHit_SetShapeSpheres(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2218 dso_local void @EftHit_Add(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_UpdateBlur(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2221 {
  %2 = alloca %struct.EftJVec, align 16, !DIAssignID !2237
    #dbg_assign(i1 poison, !2224, !DIExpression(), !2237, ptr %2, !DIExpression(), !2238)
    #dbg_assign(i1 poison, !2227, !DIExpression(), !2239, ptr @__const.EftBlast_UpdateBlur.bits, !DIExpression(), !2240)
    #dbg_value(ptr %0, !2223, !DIExpression(), !2238)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2241
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2242
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2243
    #dbg_value(ptr addrspace(271) %4, !2225, !DIExpression(), !2238)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !2244
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !2245
    #dbg_value(ptr addrspace(271) %6, !2226, !DIExpression(), !2238)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !2246
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2246
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !2247
  %10 = load i16, ptr addrspace(271) %9, align 4, !dbg !2247
  %11 = icmp eq i16 %10, 2, !dbg !2248
  br i1 %11, label %63, label %12, !dbg !2249

12:                                               ; preds = %1
    #dbg_assign(i1 poison, !2227, !DIExpression(), !2250, ptr @__const.EftBlast_UpdateBlur.bits, !DIExpression(), !2240)
  %13 = sext i16 %10 to i64, !dbg !2251
  %14 = getelementptr inbounds i32, ptr @__const.EftBlast_UpdateBlur.bits, i64 %13, !dbg !2251
  %15 = load i32, ptr %14, align 4, !dbg !2252
    #dbg_value(i32 %15, !2231, !DIExpression(), !2240)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 74, !dbg !2253
  %17 = load i16, ptr addrspace(271) %16, align 2, !dbg !2253
  %18 = sext i16 %17 to i64, !dbg !2254
  %19 = getelementptr inbounds i32, ptr @__const.EftBlast_UpdateBlur.bits, i64 %18, !dbg !2254
  %20 = load i32, ptr %19, align 4, !dbg !2255
    #dbg_value(i32 %20, !2232, !DIExpression(), !2240)
  %21 = load i32, ptr addrspace(271) %6, align 4, !dbg !2256
  %22 = tail call i32 @EftShot_TestBits(i32 noundef %21, i32 noundef %15) #9, !dbg !2258
  %23 = icmp eq i32 %22, 0, !dbg !2259
  br i1 %23, label %32, label %24, !dbg !2260

24:                                               ; preds = %12
  %25 = load i32, ptr addrspace(271) %4, align 16, !dbg !2261
  %26 = or i32 %25, 1024, !dbg !2263
  store i32 %26, ptr addrspace(271) %4, align 16, !dbg !2264
  %27 = load i32, ptr addrspace(271) %6, align 4, !dbg !2265
  call void @BtlCharApi_GetNodePos(i32 noundef %27, i32 noundef 17, ptr noundef nonnull %2) #9, !dbg !2266
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2267
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2268
  %30 = load i32, ptr addrspace(271) %6, align 4, !dbg !2269
  %31 = call i32 @EftAim_GetDir(ptr noundef %29, ptr noundef nonnull %2, i32 noundef %30) #9, !dbg !2270
  br label %32, !dbg !2271

32:                                               ; preds = %24, %12
  %33 = load i32, ptr addrspace(271) %6, align 4, !dbg !2272
  %34 = call i32 @EftShot_TestBits(i32 noundef %33, i32 noundef %20) #9, !dbg !2274
  %35 = icmp eq i32 %34, 0, !dbg !2275
  %36 = load i32, ptr addrspace(271) %4, align 16, !dbg !2276
  br i1 %35, label %40, label %37, !dbg !2278

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !2279
  store float 0.000000e+00, ptr addrspace(271) %38, align 16, !dbg !2281
  %39 = and i32 %36, -1025, !dbg !2282
  store i32 %39, ptr addrspace(271) %4, align 16, !dbg !2283
  br label %40, !dbg !2284

40:                                               ; preds = %37, %32
  %41 = phi i32 [ %39, %37 ], [ %36, %32 ], !dbg !2276
  %42 = and i32 %41, 1024, !dbg !2285
  %43 = icmp eq i32 %42, 0, !dbg !2286
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32
  %45 = load float, ptr addrspace(271) %44, align 16, !dbg !2240
  br i1 %43, label %50, label %46, !dbg !2287

46:                                               ; preds = %40
  %47 = fadd float %45, 0x3FB9999980000000, !dbg !2288
  store float %47, ptr addrspace(271) %44, align 16, !dbg !2290
  %48 = fcmp ogt float %47, 1.000000e+00, !dbg !2291
  br i1 %48, label %49, label %50, !dbg !2293

49:                                               ; preds = %46
  store float 1.000000e+00, ptr addrspace(271) %44, align 16, !dbg !2294
  br label %50, !dbg !2296

50:                                               ; preds = %40, %46, %49
  %51 = phi float [ 1.000000e+00, %49 ], [ %47, %46 ], [ %45, %40 ], !dbg !2297
    #dbg_value(float %51, !2233, !DIExpression(), !2240)
  %52 = fmul float %51, 3.200000e+01, !dbg !2298
  %53 = fptosi float %52 to i32, !dbg !2299
    #dbg_value(i32 %53, !2234, !DIExpression(), !2240)
  %54 = fmul float %51, 6.400000e+01, !dbg !2300
  %55 = fptosi float %54 to i32, !dbg !2301
    #dbg_value(i32 %55, !2235, !DIExpression(), !2240)
  %56 = fmul float %51, 1.280000e+02, !dbg !2302
  %57 = fptosi float %56 to i32, !dbg !2303
    #dbg_value(i32 %57, !2236, !DIExpression(), !2240)
  %58 = and i32 %53, 255, !dbg !2304
  call void @StgBlur_SetColor0Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %58) #9, !dbg !2305
  %59 = and i32 %55, 255, !dbg !2306
  call void @StgBlur_SetColor1Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %59) #9, !dbg !2307
  %60 = and i32 %57, 255, !dbg !2308
  call void @StgBlur_SetColor2Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %60) #9, !dbg !2309
  call void @StgBlur_SetColor3Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 64) #9, !dbg !2310
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2311
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !2312
  call void @StgBlur_SetCenter(i32 noundef 0, ptr noundef %62, i32 noundef 0) #9, !dbg !2313
  br label %63, !dbg !2314

63:                                               ; preds = %50, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2315
  ret void, !dbg !2316
}

; Function Attrs: noimplicitfloat
declare !dbg !2317 dso_local void @StgBlur_SetColor0Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2320 dso_local void @StgBlur_SetColor1Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2321 dso_local void @StgBlur_SetColor2Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2322 dso_local void @StgBlur_SetColor3Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2323 dso_local void @StgBlur_SetCenter(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_UpdateParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !330 {
    #dbg_value(i32 %0, !332, !DIExpression(), !2326)
    #dbg_value(ptr %1, !333, !DIExpression(), !2326)
    #dbg_value(ptr %2, !334, !DIExpression(), !2326)
    #dbg_value(i32 %3, !335, !DIExpression(), !2326)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2327
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2328
    #dbg_value(ptr addrspace(271) %6, !336, !DIExpression(), !2326)
    #dbg_value(i32 0, !337, !DIExpression(), !2326)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = icmp eq i32 %3, 0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 132
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 848
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12
  %18 = icmp ult i32 %0, 16
  %19 = zext nneg i32 %0 to i64
  %20 = getelementptr inbounds nuw i32, ptr @EftPropShot_UpdateParts.reported, i64 %19
  br label %21, !dbg !2329

21:                                               ; preds = %4, %67
  %22 = phi i64 [ 0, %4 ], [ %68, %67 ]
    #dbg_value(i64 %22, !337, !DIExpression(), !2326)
  %23 = load ptr addrspace(271), ptr %2, align 4, !dbg !2330
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2331
  %25 = trunc nuw nsw i64 %22 to i32, !dbg !2332
  %26 = shl nuw nsw i32 1, %25, !dbg !2332
  %27 = and i32 %24, %26, !dbg !2333
  %28 = icmp eq i32 %27, 0, !dbg !2334
  br i1 %28, label %67, label %29, !dbg !2335

29:                                               ; preds = %21
  %30 = getelementptr inbounds nuw %struct.EftJGroup, ptr %7, i64 %22, !dbg !2336
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !2337
    #dbg_value(ptr addrspace(271) %31, !338, !DIExpression(), !2338)
  %32 = icmp eq ptr addrspace(271) %31, null, !dbg !2339
  br i1 %32, label %37, label %33, !dbg !2341

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1
    #dbg_value(i32 0, !343, !DIExpression(), !2338)
  %35 = load i8, ptr addrspace(271) %34, align 1, !dbg !2342
  %36 = icmp eq i8 %35, 0, !dbg !2343
  br i1 %36, label %67, label %44, !dbg !2344

37:                                               ; preds = %29
  br i1 %18, label %38, label %67, !dbg !2345

38:                                               ; preds = %37
  %39 = load i32, ptr %20, align 4, !dbg !2348
  %40 = and i32 %39, %26, !dbg !2349
  %41 = icmp eq i32 %40, 0, !dbg !2350
  br i1 %41, label %42, label %67, !dbg !2351

42:                                               ; preds = %38
  %43 = or i32 %39, %26, !dbg !2352
  store i32 %43, ptr %20, align 4, !dbg !2354
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %0, i32 noundef %25, i32 noundef %24, i32 noundef 0) #9, !dbg !2355
  br label %67, !dbg !2356

44:                                               ; preds = %33, %62
  %45 = phi i32 [ %63, %62 ], [ 0, %33 ]
    #dbg_value(i32 %45, !343, !DIExpression(), !2338)
  br i1 %8, label %46, label %51, !dbg !2357

46:                                               ; preds = %44
  %47 = load i32, ptr addrspace(271) %6, align 16, !dbg !2359
  %48 = and i32 %47, 1, !dbg !2361
  %49 = and i32 %47, 4, !dbg !2362
  %50 = tail call i32 @EftEmit_GetFlagsFromReq(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %0, i32 noundef %25, i32 noundef %45, i32 noundef %48, i32 noundef %49) #9, !dbg !2363
    #dbg_value(i32 %50, !344, !DIExpression(), !2364)
  br label %53, !dbg !2365

51:                                               ; preds = %44
  %52 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %25, i32 noundef %45) #9, !dbg !2366
    #dbg_value(i32 %52, !344, !DIExpression(), !2364)
  br label %53

53:                                               ; preds = %51, %46
  %54 = phi i32 [ %50, %46 ], [ %52, %51 ], !dbg !2368
    #dbg_value(i32 %54, !344, !DIExpression(), !2364)
  %55 = load i32, ptr addrspace(271) %6, align 16, !dbg !2369
  %56 = and i32 %55, 128, !dbg !2371
  %57 = icmp eq i32 %56, 0, !dbg !2372
  %58 = select i1 %57, i32 %54, i32 2, !dbg !2373
    #dbg_value(i32 %58, !344, !DIExpression(), !2364)
  %59 = icmp eq i32 %58, 0, !dbg !2374
  br i1 %59, label %62, label %60, !dbg !2376

60:                                               ; preds = %53
  %61 = load float, ptr addrspace(271) %17, align 4, !dbg !2377
  tail call void @EftEmit_SpawnOwn(ptr noundef nonnull %2, ptr noundef %10, ptr noundef %12, ptr noundef %14, ptr noundef %16, i32 noundef %25, i32 noundef %45, i32 noundef %58, float noundef %61) #9, !dbg !2379
  br label %62, !dbg !2380

62:                                               ; preds = %60, %53
  %63 = add nuw nsw i32 %45, 1, !dbg !2381
    #dbg_value(i32 %63, !343, !DIExpression(), !2338)
  %64 = load i8, ptr addrspace(271) %34, align 1, !dbg !2342
  %65 = zext i8 %64 to i32, !dbg !2342
  %66 = icmp samesign ult i32 %63, %65, !dbg !2382
  br i1 %66, label %44, label %67, !dbg !2383, !llvm.loop !2384

67:                                               ; preds = %62, %33, %42, %38, %37, %21
  %68 = add nuw nsw i64 %22, 1, !dbg !2387
    #dbg_value(i64 %68, !337, !DIExpression(), !2326)
  %69 = icmp eq i64 %68, 19, !dbg !2388
  br i1 %69, label %70, label %21, !dbg !2389, !llvm.loop !2390

70:                                               ; preds = %67
  ret void, !dbg !2393
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2394 {
    #dbg_value(ptr %0, !2396, !DIExpression(), !2402)
    #dbg_value(ptr %1, !2397, !DIExpression(), !2402)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !2403
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2404
    #dbg_value(ptr addrspace(271) %4, !2398, !DIExpression(), !2402)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2405
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2406
    #dbg_value(ptr addrspace(271) %6, !2399, !DIExpression(), !2402)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !2407
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2408
    #dbg_value(ptr addrspace(271) %8, !2400, !DIExpression(), !2402)
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2409
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 1584) #9, !dbg !2410
  %11 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2411
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 128, !dbg !2412
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 16, !dbg !2413
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !2414
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2415
    #dbg_value(ptr addrspace(271) %14, !2401, !DIExpression(), !2402)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 52, !dbg !2416
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !2417
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !2418
  store float %16, ptr addrspace(271) %17, align 4, !dbg !2419
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !2420
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !2421
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !2422
  store float %19, ptr addrspace(271) %20, align 8, !dbg !2423
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !2424
  store float %19, ptr addrspace(271) %21, align 4, !dbg !2425
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2426
  store float %19, ptr addrspace(271) %22, align 16, !dbg !2427
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2428
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1440, !dbg !2429
  store ptr addrspace(271) %23, ptr addrspace(271) %24, align 16, !dbg !2430
  %25 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2431
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 132, !dbg !2432
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2433
  tail call void @EftEmit_InitState(ptr noundef %25, ptr noundef %27) #9, !dbg !2434
  %28 = load ptr addrspace(271), ptr addrspace(271) %24, align 16, !dbg !2435
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2437
  %30 = tail call i32 @EftEmit_HasWidth2(ptr noundef %29) #9, !dbg !2438
  %31 = icmp eq i32 %30, 0, !dbg !2439
  br i1 %31, label %36, label %32, !dbg !2440

32:                                               ; preds = %2
  %33 = tail call float @EftEmit_GetWidth2(ptr noundef %27) #9, !dbg !2441
  store float %33, ptr addrspace(271) %17, align 4, !dbg !2443
  %34 = load i32, ptr addrspace(271) %6, align 16, !dbg !2444
  %35 = or i32 %34, 512, !dbg !2445
  store i32 %35, ptr addrspace(271) %6, align 16, !dbg !2446
  br label %36, !dbg !2447

36:                                               ; preds = %32, %2
  %37 = load ptr addrspace(271), ptr addrspace(271) %24, align 16, !dbg !2448
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2449
  %39 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %38) #9, !dbg !2450
  %40 = sitofp i32 %39 to float, !dbg !2451
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !2452
  store float %40, ptr addrspace(271) %41, align 4, !dbg !2453
  tail call void @EftPropShot_InitProp(ptr noundef nonnull %0) #11, !dbg !2454
  %42 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !2455
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 36, !dbg !2457
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !2457
  %45 = load i16, ptr addrspace(271) %44, align 4, !dbg !2458
  %46 = icmp eq i16 %45, 410, !dbg !2459
  br i1 %46, label %47, label %50, !dbg !2460

47:                                               ; preds = %36
  %48 = load i32, ptr addrspace(271) %6, align 16, !dbg !2461
  %49 = or i32 %48, 2048, !dbg !2463
  store i32 %49, ptr addrspace(271) %6, align 16, !dbg !2464
  br label %50, !dbg !2465

50:                                               ; preds = %47, %36
  %51 = load i32, ptr %1, align 4, !dbg !2466
  %52 = icmp eq i32 %51, 0, !dbg !2467
  br i1 %52, label %59, label %53, !dbg !2468

53:                                               ; preds = %50
  %54 = add i32 %51, -2, !dbg !2469
  %55 = icmp ult i32 %54, 14, !dbg !2470
  br i1 %55, label %56, label %59, !dbg !2471

56:                                               ; preds = %53
  %57 = shl nuw nsw i32 %51, 20, !dbg !2472
  %58 = add nsw i32 %57, -1048576, !dbg !2472
  br label %59, !dbg !2473

59:                                               ; preds = %56, %53, %50
  %60 = phi i32 [ 2048, %50 ], [ %58, %56 ], [ 4096, %53 ], !dbg !2474
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %60) #9, !dbg !2475
  ret void, !dbg !2476
}

; Function Attrs: noimplicitfloat
declare !dbg !2477 dso_local i32 @EftEmit_HasWidth2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2478 dso_local float @EftEmit_GetWidth2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2479 {
    #dbg_value(ptr %0, !2481, !DIExpression(), !2484)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2485
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2486
    #dbg_value(ptr addrspace(271) %3, !2482, !DIExpression(), !2484)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !2487
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !2488
    #dbg_value(ptr addrspace(271) %5, !2483, !DIExpression(), !2484)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1440, !dbg !2489
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 16, !dbg !2489
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2490
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !2491
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2492
  tail call void @EftEmit_TermState(ptr noundef %8, ptr noundef %10) #9, !dbg !2493
    #dbg_value(ptr %0, !2105, !DIExpression(), !2494)
  %11 = load ptr addrspace(271), ptr %2, align 4, !dbg !2496
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1556, !dbg !2497
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2497
  tail call void @EftObj_Destroy(i32 noundef %13) #9, !dbg !2498
  %14 = load i32, ptr addrspace(271) %3, align 16, !dbg !2499
  %15 = and i32 %14, 2048, !dbg !2501
  %16 = icmp eq i32 %15, 0, !dbg !2502
  br i1 %16, label %17, label %25, !dbg !2503

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !2504
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !2504
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !2505
  %21 = load i8, ptr addrspace(271) %20, align 4, !dbg !2505
  %22 = icmp eq i8 %21, 0, !dbg !2506
  br i1 %22, label %25, label %23, !dbg !2507

23:                                               ; preds = %17
  %24 = load i32, ptr addrspace(271) %5, align 4, !dbg !2508
  tail call void @EftShot_SetHeldFlagA8(i32 noundef %24) #9, !dbg !2510
  br label %25, !dbg !2511

25:                                               ; preds = %23, %17, %1
  ret void, !dbg !2512
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !2513 {
  %2 = alloca %struct.EftJVec, align 16, !DIAssignID !2520
    #dbg_assign(i1 poison, !2516, !DIExpression(), !2520, ptr %2, !DIExpression(), !2521)
    #dbg_value(ptr %0, !2515, !DIExpression(), !2521)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2522
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2523
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2524
    #dbg_value(ptr addrspace(271) %4, !2517, !DIExpression(), !2521)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !2525
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !2526
    #dbg_value(ptr addrspace(271) %6, !2518, !DIExpression(), !2521)
    #dbg_value(i32 0, !2519, !DIExpression(), !2521)
  %7 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #9, !dbg !2527
  %8 = load i32, ptr addrspace(271) %6, align 4, !dbg !2528
  %9 = call i32 @BtlScene_IsCharStopped(i32 noundef %8) #9, !dbg !2530
  %10 = icmp eq i32 %9, 0, !dbg !2531
  br i1 %10, label %11, label %269, !dbg !2532

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !2533
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2533
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !2535
  %15 = load i8, ptr addrspace(271) %14, align 4, !dbg !2535
  %16 = icmp eq i8 %15, 0, !dbg !2536
  br i1 %16, label %17, label %20, !dbg !2537

17:                                               ; preds = %11
  %18 = load i32, ptr addrspace(271) %6, align 4, !dbg !2538
  %19 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2540
  call void @EftShot_PlayFireSound(i32 noundef %18, ptr noundef %19) #9, !dbg !2541
  br label %20, !dbg !2542

20:                                               ; preds = %11, %17
  %21 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2543
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 848, !dbg !2544
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2545
  call void @EftEmit_UpdateNodesReq(ptr noundef %21, ptr noundef %23) #9, !dbg !2546
  %24 = load i32, ptr addrspace(271) %4, align 16, !dbg !2547
  %25 = and i32 %24, 64, !dbg !2549
  %26 = icmp eq i32 %25, 0, !dbg !2550
  br i1 %26, label %27, label %57, !dbg !2551

27:                                               ; preds = %20
  %28 = load i32, ptr addrspace(271) %6, align 4, !dbg !2552
  %29 = call i32 @EftShot_TestBits(i32 noundef %28, i32 noundef 2) #9, !dbg !2555
  %30 = icmp eq i32 %29, 0, !dbg !2556
  br i1 %30, label %47, label %31, !dbg !2557

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2558
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !2560
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 880, !dbg !2561
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !2562
  %36 = load i32, ptr addrspace(271) %6, align 4, !dbg !2563
  %37 = call i32 @EftAim_GetDir(ptr noundef %33, ptr noundef %35, i32 noundef %36) #9, !dbg !2564
  %38 = load i32, ptr addrspace(271) %4, align 16, !dbg !2565
  %39 = and i32 %38, 256, !dbg !2567
  %40 = icmp eq i32 %39, 0, !dbg !2568
  br i1 %40, label %43, label %41, !dbg !2569

41:                                               ; preds = %31
  %42 = load i32, ptr addrspace(271) %6, align 4, !dbg !2570
  call void @BtlCharApi_GetNodePos(i32 noundef %42, i32 noundef 48, ptr noundef nonnull %2) #9, !dbg !2572
  call void @Vec3_Sub(ptr noundef %33, ptr noundef %35, ptr noundef nonnull %2) #9, !dbg !2573
  call void @Vec3_Normalize(ptr noundef %33, ptr noundef %33) #9, !dbg !2574
  br label %43, !dbg !2575

43:                                               ; preds = %41, %31
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2576
  store i8 0, ptr %44, align 1, !dbg !2577
  %45 = load i32, ptr addrspace(271) %4, align 16, !dbg !2578
  %46 = or i32 %45, 64, !dbg !2579
  store i32 %46, ptr addrspace(271) %4, align 16, !dbg !2580
  br label %57, !dbg !2581

47:                                               ; preds = %27
  %48 = load i32, ptr addrspace(271) %6, align 4, !dbg !2582
  %49 = call i32 @EftShot_TestBits(i32 noundef %48, i32 noundef 4) #9, !dbg !2584
  %50 = icmp eq i32 %49, 0, !dbg !2585
  br i1 %50, label %51, label %53, !dbg !2586

51:                                               ; preds = %47
  %52 = load i32, ptr addrspace(271) %4, align 16, !dbg !2587
  br label %57, !dbg !2586

53:                                               ; preds = %47
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2589
  store i8 0, ptr %54, align 1, !dbg !2591
  %55 = load i32, ptr addrspace(271) %4, align 16, !dbg !2592
  %56 = or i32 %55, 64, !dbg !2593
  store i32 %56, ptr addrspace(271) %4, align 16, !dbg !2594
  br label %57, !dbg !2595

57:                                               ; preds = %51, %43, %53, %20
  %58 = phi i32 [ %52, %51 ], [ %46, %43 ], [ %56, %53 ], [ %24, %20 ], !dbg !2587
  %59 = and i32 %58, 64, !dbg !2596
  %60 = icmp eq i32 %59, 0, !dbg !2597
  br i1 %60, label %155, label %61, !dbg !2598

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2599
  %63 = load i8, ptr %62, align 1, !dbg !2601
  switch i8 %63, label %155 [
    i8 0, label %64
    i8 2, label %102
    i8 1, label %154
    i8 3, label %154
  ], !dbg !2602

64:                                               ; preds = %61
  %65 = and i32 %58, 256, !dbg !2603
  %66 = icmp eq i32 %65, 0, !dbg !2606
  br i1 %66, label %73, label %67, !dbg !2607

67:                                               ; preds = %64
  %68 = load i32, ptr addrspace(271) %6, align 4, !dbg !2608
  call void @BtlCharApi_GetNodePos(i32 noundef %68, i32 noundef 48, ptr noundef nonnull %2) #9, !dbg !2610
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2611
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !2612
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 880, !dbg !2613
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2614
  call void @Vec3_Sub(ptr noundef %70, ptr noundef %72, ptr noundef nonnull %2) #9, !dbg !2615
  call void @Vec3_Normalize(ptr noundef %70, ptr noundef %70) #9, !dbg !2616
  br label %73, !dbg !2617

73:                                               ; preds = %67, %64
  %74 = load i32, ptr addrspace(271) %6, align 4, !dbg !2618
  %75 = call i32 @EftShot_TestBits(i32 noundef %74, i32 noundef 4) #9, !dbg !2620
  %76 = icmp eq i32 %75, 0, !dbg !2621
  br i1 %76, label %155, label %77, !dbg !2622

77:                                               ; preds = %73
  %78 = load i32, ptr addrspace(271) %4, align 16, !dbg !2623
  %79 = or i32 %78, 16, !dbg !2625
  store i32 %79, ptr addrspace(271) %4, align 16, !dbg !2626
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !2627
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !2628
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 944, !dbg !2629
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !2630
  call void @Vec4_Copy(ptr noundef %81, ptr noundef %83) #9, !dbg !2631
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2632
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !2633
  call void @Vec4_Copy(ptr noundef %85, ptr noundef %81) #9, !dbg !2634
  %86 = load i32, ptr addrspace(271) %6, align 4, !dbg !2635
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !2636
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !2637
  call void @BtlCharApi_GetNodePos(i32 noundef %86, i32 noundef 17, ptr noundef %88) #9, !dbg !2638
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2639
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !2640
  %91 = load i32, ptr addrspace(271) %6, align 4, !dbg !2641
  call void @EftAim_GetDirKeep(ptr noundef %21, ptr noundef %90, ptr noundef %85, i32 noundef %91) #9, !dbg !2642
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !2643
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !2644
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2645
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !2645
  call void @Vec3_Scale(ptr noundef %93, ptr noundef %90, float noundef %95) #9, !dbg !2646
  %96 = load i32, ptr addrspace(271) %4, align 16, !dbg !2647
  %97 = and i32 %96, 2048, !dbg !2649
  %98 = icmp eq i32 %97, 0, !dbg !2650
  br i1 %98, label %101, label %99, !dbg !2651

99:                                               ; preds = %77
  %100 = load i32, ptr addrspace(271) %6, align 4, !dbg !2652
  call void @BtlCharApi_ObjSetFlag100(i32 noundef %100, i32 noundef 1) #9, !dbg !2654
  br label %101, !dbg !2655

101:                                              ; preds = %99, %77
  store i8 1, ptr %62, align 1, !dbg !2656
  br label %155, !dbg !2657

102:                                              ; preds = %61
  %103 = and i32 %58, 32, !dbg !2658
  %104 = icmp eq i32 %103, 0, !dbg !2660
  br i1 %104, label %105, label %110, !dbg !2661

105:                                              ; preds = %102
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !2662
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !2664
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2665
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !2666
  call void @Vec4_Copy(ptr noundef %107, ptr noundef %109) #9, !dbg !2667
  br label %110, !dbg !2668

110:                                              ; preds = %105, %102
  %111 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !2669
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 36, !dbg !2671
  %113 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !2671
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 60, !dbg !2672
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !2672
  %116 = and i32 %115, 2, !dbg !2673
  %117 = icmp eq i32 %116, 0, !dbg !2674
  br i1 %117, label %118, label %147, !dbg !2675

118:                                              ; preds = %110
  %119 = load i32, ptr addrspace(271) %4, align 16, !dbg !2676
  %120 = and i32 %119, 32, !dbg !2679
  %121 = icmp eq i32 %120, 0, !dbg !2680
  br i1 %121, label %122, label %143, !dbg !2681

122:                                              ; preds = %118
  %123 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2682
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 56, !dbg !2685
  %125 = load float, ptr addrspace(271) %124, align 4, !dbg !2685
  %126 = fcmp ogt float %125, 0.000000e+00, !dbg !2686
  br i1 %126, label %127, label %138, !dbg !2687

127:                                              ; preds = %122
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2688
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !2690
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2691
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !2692
  %132 = load i32, ptr addrspace(271) %6, align 4, !dbg !2693
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2694
  %134 = load float, ptr addrspace(271) %133, align 4, !dbg !2694
  call void @EftAim_Home(ptr noundef %129, ptr noundef %131, ptr noundef %129, i32 noundef %132, float noundef %134, float noundef %125) #9, !dbg !2695
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !2696
  %136 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !2697
  %137 = load float, ptr addrspace(271) %133, align 4, !dbg !2698
  call void @Vec3_Scale(ptr noundef %136, ptr noundef %129, float noundef %137) #9, !dbg !2699
  br label %138, !dbg !2700

138:                                              ; preds = %122, %127
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2701
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !2702
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !2703
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !2704
  call void @Vec3_Add(ptr noundef %140, ptr noundef %140, ptr noundef %142) #9, !dbg !2705
  br label %147, !dbg !2706

143:                                              ; preds = %118
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2707
  %145 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !2709
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2710
  call void @Vec3_Copy(ptr noundef %145, ptr noundef nonnull %146) #9, !dbg !2711
  br label %147

147:                                              ; preds = %138, %143, %110
  %148 = load i32, ptr addrspace(271) %6, align 4, !dbg !2712
  %149 = call i32 @EftShot_TestBits(i32 noundef %148, i32 noundef 8) #9, !dbg !2714
  %150 = icmp eq i32 %149, 0, !dbg !2715
  br i1 %150, label %155, label %151, !dbg !2716

151:                                              ; preds = %147
  %152 = load i32, ptr addrspace(271) %4, align 16, !dbg !2717
  %153 = or i32 %152, 9, !dbg !2719
  store i32 %153, ptr addrspace(271) %4, align 16, !dbg !2720
  store i8 3, ptr %62, align 1, !dbg !2721
  br label %155, !dbg !2722

154:                                              ; preds = %61, %61
    #dbg_value(i32 1, !2519, !DIExpression(), !2521)
  br label %155, !dbg !2723

155:                                              ; preds = %154, %61, %101, %73, %151, %147, %57
  %156 = phi i1 [ true, %61 ], [ true, %101 ], [ true, %73 ], [ true, %151 ], [ true, %147 ], [ false, %154 ], [ true, %57 ], !dbg !2521
    #dbg_value(i32 poison, !2519, !DIExpression(), !2521)
  %157 = load i32, ptr addrspace(271) %6, align 4, !dbg !2724
  %158 = call i32 @EftShot_TestBits(i32 noundef %157, i32 noundef 1024) #9, !dbg !2726
  %159 = icmp eq i32 %158, 0, !dbg !2727
  br i1 %159, label %167, label %160, !dbg !2728

160:                                              ; preds = %155
  %161 = load i32, ptr addrspace(271) %4, align 16, !dbg !2729
  %162 = lshr i32 %161, 1, !dbg !2732
  %163 = and i32 %162, 4, !dbg !2732
  %164 = xor i32 %163, 4, !dbg !2732
  %165 = or i32 %161, %164, !dbg !2732
  %166 = or i32 %165, 1, !dbg !2733
  store i32 %166, ptr addrspace(271) %4, align 16, !dbg !2734
  br label %167, !dbg !2735

167:                                              ; preds = %160, %155
  %168 = load i32, ptr addrspace(271) %6, align 4, !dbg !2736
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1440, !dbg !2737
  %170 = load ptr addrspace(271), ptr addrspace(271) %169, align 16, !dbg !2737
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !2738
  call void @EftPropShot_UpdateParts(i32 noundef %168, ptr noundef nonnull %0, ptr noundef %171, i32 noundef 0) #11, !dbg !2739
  call void @EftPropShot_UpdateProp(ptr noundef nonnull %0) #11, !dbg !2740
  %172 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2741
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 60, !dbg !2743
  %174 = load i32, ptr addrspace(271) %173, align 4, !dbg !2743
  %175 = and i32 %174, 512, !dbg !2744
  %176 = icmp eq i32 %175, 0, !dbg !2745
  br i1 %176, label %178, label %177, !dbg !2746

177:                                              ; preds = %167
  call void @EftPropShot_UpdateBlur(ptr noundef nonnull %0) #11, !dbg !2747
  br label %178, !dbg !2749

178:                                              ; preds = %177, %167
  br i1 %156, label %183, label %179, !dbg !2750

179:                                              ; preds = %178
  %180 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2752
  %181 = load i8, ptr %180, align 1, !dbg !2754
  %182 = add i8 %181, 1, !dbg !2755
  store i8 %182, ptr %180, align 1, !dbg !2756
  br label %183, !dbg !2757

183:                                              ; preds = %179, %178
  %184 = load i32, ptr addrspace(271) %4, align 16, !dbg !2758
  %185 = and i32 %184, 1, !dbg !2760
  %186 = icmp eq i32 %185, 0, !dbg !2761
  br i1 %186, label %191, label %187, !dbg !2762

187:                                              ; preds = %183
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !2763
  %189 = load float, ptr addrspace(271) %188, align 8, !dbg !2765
  %190 = fadd float %189, 1.000000e+00, !dbg !2766
  store float %190, ptr addrspace(271) %188, align 8, !dbg !2767
  br label %191, !dbg !2768

191:                                              ; preds = %187, %183
  %192 = and i32 %184, 2051, !dbg !2769
  %193 = icmp eq i32 %192, 2049, !dbg !2769
  br i1 %193, label %194, label %226, !dbg !2769

194:                                              ; preds = %191
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !2771
  %196 = load float, ptr addrspace(271) %195, align 8, !dbg !2771
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !2774
  %198 = load float, ptr addrspace(271) %197, align 4, !dbg !2774
  %199 = fcmp ult float %196, %198, !dbg !2775
  %200 = and i32 %184, 4
  %201 = icmp eq i32 %200, 0
  %202 = and i1 %201, %199, !dbg !2776
  br i1 %202, label %226, label %203, !dbg !2776

203:                                              ; preds = %194
  %204 = and i32 %184, 4096, !dbg !2777
  %205 = icmp eq i32 %204, 0, !dbg !2780
  br i1 %205, label %206, label %217, !dbg !2781

206:                                              ; preds = %203
  %207 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2782
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 4, !dbg !2785
  %209 = load i8, ptr addrspace(271) %208, align 4, !dbg !2785
  %210 = icmp eq i8 %209, 0, !dbg !2786
  br i1 %210, label %214, label %211, !dbg !2787

211:                                              ; preds = %206
  %212 = load i32, ptr addrspace(271) %6, align 4, !dbg !2788
  call void @EftShot_SetHeldFlagA8(i32 noundef %212) #9, !dbg !2790
  %213 = load i32, ptr addrspace(271) %4, align 16, !dbg !2791
  br label %214, !dbg !2792

214:                                              ; preds = %211, %206
  %215 = phi i32 [ %213, %211 ], [ %184, %206 ], !dbg !2791
  %216 = or i32 %215, 4096, !dbg !2793
  br label %224, !dbg !2794

217:                                              ; preds = %203
  %218 = load i32, ptr addrspace(271) %6, align 4, !dbg !2795
  %219 = call i32 @BtlCharApi_ObjHasFlags42(i32 noundef %218) #9, !dbg !2797
  %220 = icmp eq i32 %219, 0, !dbg !2798
  %221 = load i32, ptr addrspace(271) %4, align 16, !dbg !2799
  br i1 %220, label %222, label %226, !dbg !2801

222:                                              ; preds = %217
  %223 = and i32 %221, -4097, !dbg !2802
  br label %224, !dbg !2804

224:                                              ; preds = %214, %222
  %225 = phi i32 [ %223, %222 ], [ %216, %214 ]
  store i32 %225, ptr addrspace(271) %4, align 16, !dbg !2805
  br label %226, !dbg !2806

226:                                              ; preds = %224, %194, %217, %191
  %227 = phi i32 [ %184, %194 ], [ %221, %217 ], [ %184, %191 ], [ %225, %224 ], !dbg !2799
  %228 = and i32 %227, 2, !dbg !2806
  %229 = icmp eq i32 %228, 0, !dbg !2807
  br i1 %229, label %236, label %230, !dbg !2808

230:                                              ; preds = %226
  %231 = and i32 %227, 2048, !dbg !2809
  %232 = icmp eq i32 %231, 0, !dbg !2812
  br i1 %232, label %235, label %233, !dbg !2813

233:                                              ; preds = %230
  %234 = load i32, ptr addrspace(271) %6, align 4, !dbg !2814
  call void @BtlCharApi_ObjSetFlag100(i32 noundef %234, i32 noundef 0) #9, !dbg !2816
  br label %235, !dbg !2817

235:                                              ; preds = %233, %230
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !2818
  br label %269, !dbg !2819

236:                                              ; preds = %226
  %237 = and i32 %227, 1, !dbg !2820
  %238 = icmp eq i32 %237, 0, !dbg !2822
  br i1 %238, label %255, label %239, !dbg !2823

239:                                              ; preds = %236
  %240 = and i32 %227, 4096, !dbg !2824
  %241 = icmp eq i32 %240, 0, !dbg !2827
  br i1 %241, label %242, label %269, !dbg !2828

242:                                              ; preds = %239
  %243 = and i32 %227, 4, !dbg !2829
  %244 = icmp eq i32 %243, 0, !dbg !2832
  br i1 %244, label %247, label %245, !dbg !2833

245:                                              ; preds = %242
  %246 = or disjoint i32 %227, 2, !dbg !2834
  store i32 %246, ptr addrspace(271) %4, align 16, !dbg !2836
  br label %269, !dbg !2837

247:                                              ; preds = %242
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !2838
  %249 = load float, ptr addrspace(271) %248, align 8, !dbg !2838
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !2840
  %251 = load float, ptr addrspace(271) %250, align 4, !dbg !2840
  %252 = fcmp ult float %249, %251, !dbg !2841
  br i1 %252, label %269, label %253, !dbg !2842

253:                                              ; preds = %247
  %254 = or disjoint i32 %227, 2, !dbg !2843
  store i32 %254, ptr addrspace(271) %4, align 16, !dbg !2845
  br label %269, !dbg !2846

255:                                              ; preds = %236
  %256 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2847
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 60, !dbg !2849
  %258 = load i32, ptr addrspace(271) %257, align 4, !dbg !2849
  %259 = and i32 %258, 1, !dbg !2850
  %260 = icmp eq i32 %259, 0, !dbg !2851
  %261 = and i32 %227, 16
  %262 = icmp eq i32 %261, 0
  %263 = or i1 %262, %260, !dbg !2852
  br i1 %263, label %269, label %264, !dbg !2852

264:                                              ; preds = %255
  %265 = load ptr addrspace(271), ptr addrspace(271) %169, align 16, !dbg !2853
  %266 = addrspacecast ptr addrspace(271) %265 to ptr, !dbg !2857
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !2858
  %268 = addrspacecast ptr addrspace(271) %267 to ptr, !dbg !2859
  call void @EftEmit_UpdateTrailWidth(ptr noundef %266, ptr noundef %268) #9, !dbg !2860
  call void @EftPropShot_AddHit(ptr noundef nonnull %0) #11, !dbg !2861
  br label %269, !dbg !2862

269:                                              ; preds = %235, %255, %264, %239, %247, %253, %245, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2863
  ret void, !dbg !2864
}

; Function Attrs: noimplicitfloat
declare !dbg !2865 dso_local void @EftShot_PlayFireSound(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2868 dso_local void @BtlCharApi_ObjSetFlag100(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2869 dso_local void @EftAim_Home(ptr noundef, ptr noundef, ptr noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2872 dso_local i32 @BtlCharApi_ObjHasFlags42(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_PostUpdate(ptr noundef %0) local_unnamed_addr #0 !dbg !2873 {
  %2 = alloca %struct.EftJVec, align 16, !DIAssignID !2879
    #dbg_assign(i1 poison, !2876, !DIExpression(), !2879, ptr %2, !DIExpression(), !2880)
    #dbg_value(ptr %0, !2875, !DIExpression(), !2880)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2881
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2882
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2883
    #dbg_value(ptr addrspace(271) %4, !2877, !DIExpression(), !2880)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !2884
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !2885
    #dbg_value(ptr addrspace(271) %6, !2878, !DIExpression(), !2880)
    #dbg_value(ptr %0, !2072, !DIExpression(), !2886)
    #dbg_value(ptr addrspace(271) %4, !2073, !DIExpression(), !2886)
    #dbg_value(ptr addrspace(271) %4, !2074, !DIExpression(DW_OP_plus_uconst, 1456, DW_OP_stack_value), !2886)
    #dbg_value(ptr addrspace(271) poison, !2075, !DIExpression(), !2886)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1560, !dbg !2888
  %8 = load i32, ptr addrspace(271) %7, align 8, !dbg !2888
  %9 = and i32 %8, 64, !dbg !2889
  %10 = icmp eq i32 %9, 0, !dbg !2890
  br i1 %10, label %19, label %11, !dbg !2891

11:                                               ; preds = %1
    #dbg_value(ptr addrspace(271) %6, !2075, !DIExpression(), !2886)
  %12 = load i32, ptr addrspace(271) %6, align 4, !dbg !2892
  %13 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %12, i32 noundef 1) #9, !dbg !2893
  %14 = icmp eq i32 %13, 0, !dbg !2894
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1556, !dbg !2895
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2895
  br i1 %14, label %17, label %18, !dbg !2896

17:                                               ; preds = %11
  tail call void @EftObj_SetVisible(i32 noundef %16, i32 noundef 1) #9, !dbg !2897
  br label %22, !dbg !2898

18:                                               ; preds = %11
  tail call void @EftObj_SetVisible(i32 noundef %16, i32 noundef 0) #9, !dbg !2899
  br label %22

19:                                               ; preds = %1
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1556, !dbg !2900
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2900
  tail call void @EftObj_SetVisible(i32 noundef %21, i32 noundef 0) #9, !dbg !2901
  br label %22

22:                                               ; preds = %17, %18, %19
  %23 = load i32, ptr addrspace(271) %6, align 4, !dbg !2902
  %24 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %23) #9, !dbg !2904
  %25 = icmp eq i32 %24, 0, !dbg !2905
  br i1 %25, label %26, label %67, !dbg !2906

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1440, !dbg !2907
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !2907
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2908
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !2909
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2910
  tail call void @EftEmit_UpdateAlive(ptr noundef %29, ptr noundef %31) #9, !dbg !2911
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2912
  %33 = load i32, ptr %32, align 4, !dbg !2912
  %34 = and i32 %33, 1, !dbg !2914
  %35 = icmp eq i32 %34, 0, !dbg !2915
  br i1 %35, label %39, label %36, !dbg !2916

36:                                               ; preds = %26
  %37 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !2917
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2919
  tail call void @EftEmit_MarkKind6(ptr noundef %38, ptr noundef %31) #9, !dbg !2920
  br label %39, !dbg !2921

39:                                               ; preds = %36, %26
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2922
  %41 = load i16, ptr %40, align 4, !dbg !2922
  %42 = and i16 %41, 1, !dbg !2924
  %43 = icmp eq i16 %42, 0, !dbg !2925
  br i1 %43, label %55, label %44, !dbg !2926

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2927
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2929
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !2930
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef nonnull %45, ptr noundef %47) #9, !dbg !2931
  call void @Vec3_Copy(ptr noundef %47, ptr noundef nonnull %45) #9, !dbg !2932
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !2933
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !2934
  call void @Vec3_Add(ptr noundef %49, ptr noundef %49, ptr noundef nonnull %2) #9, !dbg !2935
  %50 = load i32, ptr addrspace(271) %4, align 16, !dbg !2936
  %51 = and i32 %50, 32, !dbg !2938
  %52 = icmp eq i32 %51, 0, !dbg !2939
  br i1 %52, label %53, label %60, !dbg !2940

53:                                               ; preds = %44
  %54 = or disjoint i32 %50, 32, !dbg !2941
  br label %58, !dbg !2943

55:                                               ; preds = %39
  %56 = load i32, ptr addrspace(271) %4, align 16, !dbg !2944
  %57 = and i32 %56, -33, !dbg !2946
  br label %58

58:                                               ; preds = %55, %53
  %59 = phi i32 [ %54, %53 ], [ %57, %55 ]
  store i32 %59, ptr addrspace(271) %4, align 16, !dbg !2947
  br label %60, !dbg !2948

60:                                               ; preds = %58, %44
  %61 = phi i32 [ %50, %44 ], [ %59, %58 ]
  %62 = load i16, ptr %40, align 4, !dbg !2948
  %63 = and i16 %62, 4, !dbg !2950
  %64 = icmp eq i16 %63, 0, !dbg !2951
  br i1 %64, label %67, label %65, !dbg !2952

65:                                               ; preds = %60
  %66 = or i32 %61, 1, !dbg !2953
  store i32 %66, ptr addrspace(271) %4, align 16, !dbg !2955
  br label %67, !dbg !2956

67:                                               ; preds = %60, %65, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2957
  ret void, !dbg !2958
}

; Function Attrs: noimplicitfloat
declare !dbg !2959 dso_local void @EftEmit_MarkKind6(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShot_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !2960 {
    #dbg_value(ptr %0, !2962, !DIExpression(), !2964)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2965
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2966
    #dbg_value(ptr addrspace(271) %3, !2963, !DIExpression(), !2964)
  %4 = load i32, ptr addrspace(271) %3, align 16, !dbg !2967
  %5 = and i32 %4, 128, !dbg !2969
  %6 = icmp eq i32 %5, 0, !dbg !2970
  br i1 %6, label %7, label %14, !dbg !2971

7:                                                ; preds = %1
  %8 = or disjoint i32 %4, 128, !dbg !2972
  store i32 %8, ptr addrspace(271) %3, align 16, !dbg !2974
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1440, !dbg !2975
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 16, !dbg !2975
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2976
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !2977
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2978
  tail call void @EftEmit_KillAll(ptr noundef %11, ptr noundef %13) #9, !dbg !2979
  br label %14, !dbg !2980

14:                                               ; preds = %7, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !2981
  ret void, !dbg !2982
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftPropShot_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !2983 {
    #dbg_value(ptr %0, !2985, !DIExpression(), !2986)
  ret void, !dbg !2987
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShotMgr_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2988 {
    #dbg_value(ptr %0, !2990, !DIExpression(), !2999)
    #dbg_value(ptr %1, !2991, !DIExpression(), !2999)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3000
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3001
    #dbg_value(ptr addrspace(271) %4, !2992, !DIExpression(), !2999)
  tail call void @EftShot_Nop(i32 noundef 808) #9, !dbg !3002
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3003
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 808) #9, !dbg !3004
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3005
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3005
  %9 = load i16, ptr addrspace(271) %8, align 4, !dbg !3006
  %10 = icmp eq i16 %9, 410, !dbg !3007
  br i1 %10, label %11, label %22, !dbg !3008

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3009
  %13 = load i32, ptr %12, align 4, !dbg !3009
  %14 = tail call i32 @BtlCharApi_GetCostume(i32 noundef %13) #9, !dbg !3010
  %15 = and i32 %14, 255, !dbg !3011
    #dbg_value(i32 %14, !2993, !DIExpression(), !3012)
  %16 = add nuw nsw i32 %15, 1, !dbg !3013
    #dbg_value(i32 %16, !2996, !DIExpression(), !3014)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3015
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !3015
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3016
  %20 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %19, i32 noundef 1) #9, !dbg !3017
    #dbg_value(ptr %20, !2998, !DIExpression(), !3014)
  %21 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %20, i32 noundef %16) #9, !dbg !3018
  br label %27, !dbg !3019

22:                                               ; preds = %2
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3020
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !3020
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !3022
  %26 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %25, i32 noundef 1) #9, !dbg !3023
  br label %27

27:                                               ; preds = %22, %11
  %28 = phi ptr [ %21, %11 ], [ %26, %22 ]
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !3024
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 804, !dbg !3024
  store ptr addrspace(271) %29, ptr addrspace(271) %30, align 4, !dbg !3024
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !3025
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !3026
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3027
  %34 = load ptr addrspace(271), ptr %33, align 4, !dbg !3027
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !3028
  tail call void @EftEmit_LoadSet(ptr noundef nonnull %1, ptr noundef %32, i32 noundef 0, ptr noundef %35, i32 noundef 0, i32 noundef 4) #9, !dbg !3029
  tail call void @BtlTask_CreateChildList(ptr noundef nonnull %0, i32 noundef 2, i32 noundef 1584) #9, !dbg !3030
  ret void, !dbg !3031
}

; Function Attrs: noimplicitfloat
declare !dbg !3032 dso_local i32 @BtlCharApi_GetCostume(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShotMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3033 {
    #dbg_value(ptr %0, !3035, !DIExpression(), !3036)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3037
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3037
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !3038
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3039
  tail call void @EftEmit_FreeSet(ptr noundef %5) #9, !dbg !3040
  ret void, !dbg !3041
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPropShotMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3042 {
    #dbg_value(ptr %0, !3044, !DIExpression(), !3045)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3046
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3046
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !3047
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3048
  tail call void @EftEmit_BeginFrame(ptr noundef %5) #9, !dbg !3049
  ret void, !dbg !3050
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftPropShotMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !3051 {
    #dbg_value(ptr %0, !3053, !DIExpression(), !3054)
  ret void, !dbg !3055
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlast_AddHit(ptr noundef %0) local_unnamed_addr #0 !dbg !3056 {
    #dbg_value(ptr %0, !3058, !DIExpression(), !3069)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3070
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3071
    #dbg_value(ptr addrspace(271) %3, !3059, !DIExpression(), !3069)
  %4 = tail call ptr @EftHit_GetNew() #9, !dbg !3072
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3073
    #dbg_value(ptr addrspace(271) %5, !3060, !DIExpression(), !3069)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !3074
  %7 = load float, ptr addrspace(271) %6, align 16, !dbg !3074
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !3075
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3076
  %10 = tail call float @EftEmit_GetTrailWidth(ptr noundef %9) #9, !dbg !3077
  %11 = fmul float %7, %10, !dbg !3078
    #dbg_value(float %11, !3061, !DIExpression(), !3069)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !3079
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !3080
  %p32fix.10 = addrspacecast ptr addrspace(271) %12 to ptr
  %p32fix.11 = addrspacecast ptr addrspace(271) %13 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.10, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.11, i64 16, i1 false), !dbg !3081
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !3082
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !3083
  %p32fix.12 = addrspacecast ptr addrspace(271) %14 to ptr
  %p32fix.13 = addrspacecast ptr addrspace(271) %15 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.12, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.13, i64 16, i1 false), !dbg !3084
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !3085
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !3086
  %p32fix.14 = addrspacecast ptr addrspace(271) %16 to ptr
  %p32fix.15 = addrspacecast ptr addrspace(271) %17 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.14, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.15, i64 16, i1 false), !dbg !3087
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !3088
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !3089
  %p32fix.16 = addrspacecast ptr addrspace(271) %18 to ptr
  %p32fix.17 = addrspacecast ptr addrspace(271) %19 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.16, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.17, i64 16, i1 false), !dbg !3090
  %20 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3091
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3092
  store ptr addrspace(271) %20, ptr addrspace(271) %21, align 16, !dbg !3093
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !3094
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 16, !dbg !3095
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !3096
  store ptr addrspace(271) %23, ptr addrspace(271) %24, align 4, !dbg !3097
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 36, !dbg !3098
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !3098
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 8, !dbg !3099
  %28 = load i8, ptr addrspace(271) %27, align 4, !dbg !3100
  switch i8 %28, label %42 [
    i8 1, label %29
    i8 0, label %36
  ], !dbg !3101

29:                                               ; preds = %1
  %30 = tail call ptr @EftHitArena_AllocBox() #9, !dbg !3102
    #dbg_value(ptr addrspace(271) poison, !3062, !DIExpression(), !3103)
  %31 = tail call ptr @EftHitArena_AllocBox() #9, !dbg !3104
    #dbg_value(ptr addrspace(271) poison, !3065, !DIExpression(), !3103)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 960, !dbg !3105
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !3106
  %34 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3107
  tail call void @ColCapsule_Set(ptr noundef %30, ptr noundef %33, ptr noundef %34, float noundef %11) #9, !dbg !3108
  %35 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3109
  tail call void @ColCapsule_Set(ptr noundef %31, ptr noundef %33, ptr noundef %35, float noundef %11) #9, !dbg !3110
  tail call void @EftHit_SetShapeBoxes(ptr noundef %4, ptr noundef %30, ptr noundef %31) #9, !dbg !3111
  br label %41

36:                                               ; preds = %1
  %37 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !3112
    #dbg_value(ptr addrspace(271) poison, !3066, !DIExpression(), !3113)
  %38 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !3114
    #dbg_value(ptr addrspace(271) poison, !3068, !DIExpression(), !3113)
  %39 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3115
  tail call void @ColSphere_Set(ptr noundef %37, ptr noundef %39, float noundef %11) #9, !dbg !3116
  %40 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3117
  tail call void @ColSphere_Set(ptr noundef %38, ptr noundef %40, float noundef %11) #9, !dbg !3118
  tail call void @EftHit_SetShapeSpheres(ptr noundef %4, ptr noundef %37, ptr noundef %38) #9, !dbg !3119
  br label %41

41:                                               ; preds = %36, %29
  tail call void @EftHit_Add(ptr noundef %4) #9, !dbg !3120
  br label %42, !dbg !3121

42:                                               ; preds = %1, %41
  ret void, !dbg !3122
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlast_UpdateBlur(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3123 {
  %2 = alloca %struct.EftJVec, align 16, !DIAssignID !3138
    #dbg_assign(i1 poison, !3126, !DIExpression(), !3138, ptr %2, !DIExpression(), !3139)
    #dbg_assign(i1 poison, !3129, !DIExpression(), !3140, ptr @__const.EftBlast_UpdateBlur.bits, !DIExpression(), !3141)
    #dbg_value(ptr %0, !3125, !DIExpression(), !3139)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3142
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3143
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3144
    #dbg_value(ptr addrspace(271) %4, !3127, !DIExpression(), !3139)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !3145
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !3146
    #dbg_value(ptr addrspace(271) %6, !3128, !DIExpression(), !3139)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !3147
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3147
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !3148
  %10 = load i16, ptr addrspace(271) %9, align 4, !dbg !3148
  %11 = icmp eq i16 %10, 2, !dbg !3149
  br i1 %11, label %63, label %12, !dbg !3150

12:                                               ; preds = %1
    #dbg_assign(i1 poison, !3129, !DIExpression(), !3151, ptr @__const.EftBlast_UpdateBlur.bits, !DIExpression(), !3141)
  %13 = sext i16 %10 to i64, !dbg !3152
  %14 = getelementptr inbounds i32, ptr @__const.EftBlast_UpdateBlur.bits, i64 %13, !dbg !3152
  %15 = load i32, ptr %14, align 4, !dbg !3153
    #dbg_value(i32 %15, !3132, !DIExpression(), !3141)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 74, !dbg !3154
  %17 = load i16, ptr addrspace(271) %16, align 2, !dbg !3154
  %18 = sext i16 %17 to i64, !dbg !3155
  %19 = getelementptr inbounds i32, ptr @__const.EftBlast_UpdateBlur.bits, i64 %18, !dbg !3155
  %20 = load i32, ptr %19, align 4, !dbg !3156
    #dbg_value(i32 %20, !3133, !DIExpression(), !3141)
  %21 = load i32, ptr addrspace(271) %6, align 4, !dbg !3157
  %22 = tail call i32 @EftShot_TestBits(i32 noundef %21, i32 noundef %15) #9, !dbg !3159
  %23 = icmp eq i32 %22, 0, !dbg !3160
  br i1 %23, label %32, label %24, !dbg !3161

24:                                               ; preds = %12
  %25 = load i32, ptr addrspace(271) %4, align 16, !dbg !3162
  %26 = or i32 %25, 1024, !dbg !3164
  store i32 %26, ptr addrspace(271) %4, align 16, !dbg !3165
  %27 = load i32, ptr addrspace(271) %6, align 4, !dbg !3166
  call void @BtlCharApi_GetNodePos(i32 noundef %27, i32 noundef 17, ptr noundef nonnull %2) #9, !dbg !3167
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !3168
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !3169
  %30 = load i32, ptr addrspace(271) %6, align 4, !dbg !3170
  %31 = call i32 @EftAim_GetDir(ptr noundef %29, ptr noundef nonnull %2, i32 noundef %30) #9, !dbg !3171
  br label %32, !dbg !3172

32:                                               ; preds = %24, %12
  %33 = load i32, ptr addrspace(271) %6, align 4, !dbg !3173
  %34 = call i32 @EftShot_TestBits(i32 noundef %33, i32 noundef %20) #9, !dbg !3175
  %35 = icmp eq i32 %34, 0, !dbg !3176
  %36 = load i32, ptr addrspace(271) %4, align 16, !dbg !3177
  br i1 %35, label %40, label %37, !dbg !3179

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !3180
  store float 0.000000e+00, ptr addrspace(271) %38, align 16, !dbg !3182
  %39 = and i32 %36, -1025, !dbg !3183
  store i32 %39, ptr addrspace(271) %4, align 16, !dbg !3184
  br label %40, !dbg !3185

40:                                               ; preds = %37, %32
  %41 = phi i32 [ %39, %37 ], [ %36, %32 ], !dbg !3177
  %42 = and i32 %41, 1024, !dbg !3186
  %43 = icmp eq i32 %42, 0, !dbg !3187
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32
  %45 = load float, ptr addrspace(271) %44, align 16, !dbg !3141
  br i1 %43, label %50, label %46, !dbg !3188

46:                                               ; preds = %40
  %47 = fadd float %45, 0x3FB9999980000000, !dbg !3189
  store float %47, ptr addrspace(271) %44, align 16, !dbg !3191
  %48 = fcmp ogt float %47, 1.000000e+00, !dbg !3192
  br i1 %48, label %49, label %50, !dbg !3194

49:                                               ; preds = %46
  store float 1.000000e+00, ptr addrspace(271) %44, align 16, !dbg !3195
  br label %50, !dbg !3197

50:                                               ; preds = %40, %46, %49
  %51 = phi float [ 1.000000e+00, %49 ], [ %47, %46 ], [ %45, %40 ], !dbg !3198
    #dbg_value(float %51, !3134, !DIExpression(), !3141)
  %52 = fmul float %51, 3.200000e+01, !dbg !3199
  %53 = fptosi float %52 to i32, !dbg !3200
    #dbg_value(i32 %53, !3135, !DIExpression(), !3141)
  %54 = fmul float %51, 6.400000e+01, !dbg !3201
  %55 = fptosi float %54 to i32, !dbg !3202
    #dbg_value(i32 %55, !3136, !DIExpression(), !3141)
  %56 = fmul float %51, 1.280000e+02, !dbg !3203
  %57 = fptosi float %56 to i32, !dbg !3204
    #dbg_value(i32 %57, !3137, !DIExpression(), !3141)
  %58 = and i32 %53, 255, !dbg !3205
  call void @StgBlur_SetColor0Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %58) #9, !dbg !3206
  %59 = and i32 %55, 255, !dbg !3207
  call void @StgBlur_SetColor1Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %59) #9, !dbg !3208
  %60 = and i32 %57, 255, !dbg !3209
  call void @StgBlur_SetColor2Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %60) #9, !dbg !3210
  call void @StgBlur_SetColor3Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 64) #9, !dbg !3211
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !3212
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !3213
  call void @StgBlur_SetCenter(i32 noundef 0, ptr noundef %62, i32 noundef 0) #9, !dbg !3214
  br label %63, !dbg !3215

63:                                               ; preds = %50, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3216
  ret void, !dbg !3217
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlast_UpdateParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !350 {
    #dbg_value(i32 %0, !352, !DIExpression(), !3218)
    #dbg_value(ptr %1, !353, !DIExpression(), !3218)
    #dbg_value(ptr %2, !354, !DIExpression(), !3218)
    #dbg_value(i32 %3, !355, !DIExpression(), !3218)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3219
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3220
    #dbg_value(ptr addrspace(271) %6, !356, !DIExpression(), !3218)
    #dbg_value(i32 0, !386, !DIExpression(), !3218)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = icmp eq i32 %3, 0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 148
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 864
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12
  %18 = icmp ult i32 %0, 16
  %19 = zext nneg i32 %0 to i64
  %20 = getelementptr inbounds nuw i32, ptr @EftBlast_UpdateParts.reported, i64 %19
  br label %21, !dbg !3221

21:                                               ; preds = %4, %67
  %22 = phi i64 [ 0, %4 ], [ %68, %67 ]
    #dbg_value(i64 %22, !386, !DIExpression(), !3218)
  %23 = load ptr addrspace(271), ptr %2, align 4, !dbg !3222
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !3223
  %25 = trunc nuw nsw i64 %22 to i32, !dbg !3224
  %26 = shl nuw nsw i32 1, %25, !dbg !3224
  %27 = and i32 %24, %26, !dbg !3225
  %28 = icmp eq i32 %27, 0, !dbg !3226
  br i1 %28, label %67, label %29, !dbg !3227

29:                                               ; preds = %21
  %30 = getelementptr inbounds nuw %struct.EftJGroup, ptr %7, i64 %22, !dbg !3228
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !3229
    #dbg_value(ptr addrspace(271) %31, !387, !DIExpression(), !3230)
  %32 = icmp eq ptr addrspace(271) %31, null, !dbg !3231
  br i1 %32, label %37, label %33, !dbg !3233

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1
    #dbg_value(i32 0, !392, !DIExpression(), !3230)
  %35 = load i8, ptr addrspace(271) %34, align 1, !dbg !3234
  %36 = icmp eq i8 %35, 0, !dbg !3235
  br i1 %36, label %67, label %44, !dbg !3236

37:                                               ; preds = %29
  br i1 %18, label %38, label %67, !dbg !3237

38:                                               ; preds = %37
  %39 = load i32, ptr %20, align 4, !dbg !3240
  %40 = and i32 %39, %26, !dbg !3241
  %41 = icmp eq i32 %40, 0, !dbg !3242
  br i1 %41, label %42, label %67, !dbg !3243

42:                                               ; preds = %38
  %43 = or i32 %39, %26, !dbg !3244
  store i32 %43, ptr %20, align 4, !dbg !3246
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %0, i32 noundef %25, i32 noundef %24, i32 noundef 0) #9, !dbg !3247
  br label %67, !dbg !3248

44:                                               ; preds = %33, %62
  %45 = phi i32 [ %63, %62 ], [ 0, %33 ]
    #dbg_value(i32 %45, !392, !DIExpression(), !3230)
  br i1 %8, label %46, label %51, !dbg !3249

46:                                               ; preds = %44
  %47 = load i32, ptr addrspace(271) %6, align 16, !dbg !3251
  %48 = and i32 %47, 1, !dbg !3253
  %49 = and i32 %47, 4, !dbg !3254
  %50 = tail call i32 @EftEmit_GetFlagsFromReq(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %0, i32 noundef %25, i32 noundef %45, i32 noundef %48, i32 noundef %49) #9, !dbg !3255
    #dbg_value(i32 %50, !393, !DIExpression(), !3256)
  br label %53, !dbg !3257

51:                                               ; preds = %44
  %52 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %25, i32 noundef %45) #9, !dbg !3258
    #dbg_value(i32 %52, !393, !DIExpression(), !3256)
  br label %53

53:                                               ; preds = %51, %46
  %54 = phi i32 [ %50, %46 ], [ %52, %51 ], !dbg !3260
    #dbg_value(i32 %54, !393, !DIExpression(), !3256)
  %55 = load i32, ptr addrspace(271) %6, align 16, !dbg !3261
  %56 = and i32 %55, 128, !dbg !3263
  %57 = icmp eq i32 %56, 0, !dbg !3264
  %58 = select i1 %57, i32 %54, i32 2, !dbg !3265
    #dbg_value(i32 %58, !393, !DIExpression(), !3256)
  %59 = icmp eq i32 %58, 0, !dbg !3266
  br i1 %59, label %62, label %60, !dbg !3268

60:                                               ; preds = %53
  %61 = load float, ptr addrspace(271) %17, align 4, !dbg !3269
  tail call void @EftEmit_SpawnOwn(ptr noundef nonnull %2, ptr noundef %10, ptr noundef %12, ptr noundef %14, ptr noundef %16, i32 noundef %25, i32 noundef %45, i32 noundef %58, float noundef %61) #9, !dbg !3271
  br label %62, !dbg !3272

62:                                               ; preds = %60, %53
  %63 = add nuw nsw i32 %45, 1, !dbg !3273
    #dbg_value(i32 %63, !392, !DIExpression(), !3230)
  %64 = load i8, ptr addrspace(271) %34, align 1, !dbg !3234
  %65 = zext i8 %64 to i32, !dbg !3234
  %66 = icmp samesign ult i32 %63, %65, !dbg !3274
  br i1 %66, label %44, label %67, !dbg !3275, !llvm.loop !3276

67:                                               ; preds = %62, %33, %42, %38, %37, %21
  %68 = add nuw nsw i64 %22, 1, !dbg !3279
    #dbg_value(i64 %68, !386, !DIExpression(), !3218)
  %69 = icmp eq i64 %68, 19, !dbg !3280
  br i1 %69, label %70, label %21, !dbg !3281, !llvm.loop !3282

70:                                               ; preds = %67
  ret void, !dbg !3285
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_BigBeamReturned(ptr noundef %0) local_unnamed_addr #0 !dbg !3286 {
    #dbg_value(ptr %0, !3290, !DIExpression(), !3292)
    #dbg_value(i32 0, !3291, !DIExpression(), !3292)
  %2 = load i32, ptr @sBigBeamEpoch, align 4
  br label %3, !dbg !3293

3:                                                ; preds = %35, %1
  %4 = phi i64 [ 0, %1 ], [ %36, %35 ]
    #dbg_value(i64 %4, !3291, !DIExpression(), !3292)
  %5 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %4, !dbg !3294
  %6 = load i32, ptr %5, align 16, !dbg !3297
  %7 = icmp eq i32 %6, 0, !dbg !3298
  br i1 %7, label %19, label %8, !dbg !3299

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !3300
  %10 = load i32, ptr %9, align 4, !dbg !3300
  %11 = icmp eq i32 %10, %2, !dbg !3301
  br i1 %11, label %12, label %19, !dbg !3302

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !3303
  %14 = load i32, ptr %13, align 16, !dbg !3303
  %15 = icmp ne i32 %14, 0, !dbg !3304
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %17 = icmp eq ptr %0, %16
  %18 = select i1 %15, i1 %17, i1 false, !dbg !3305
  br i1 %18, label %48, label %19, !dbg !3305

19:                                               ; preds = %3, %8, %12
    #dbg_value(i64 %4, !3291, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3292)
  %20 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %4, !dbg !3294
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 112, !dbg !3294
  %22 = load i32, ptr %21, align 16, !dbg !3297
  %23 = icmp eq i32 %22, 0, !dbg !3306
  br i1 %23, label %35, label %24, !dbg !3307

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 124, !dbg !3300
  %26 = load i32, ptr %25, align 4, !dbg !3300
  %27 = icmp eq i32 %26, %2, !dbg !3308
  br i1 %27, label %28, label %35, !dbg !3309

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 128, !dbg !3303
  %30 = load i32, ptr %29, align 16, !dbg !3303
  %31 = icmp ne i32 %30, 0, !dbg !3310
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 144
  %33 = icmp eq ptr %0, %32
  %34 = select i1 %31, i1 %33, i1 false, !dbg !3311
  br i1 %34, label %48, label %35, !dbg !3311

35:                                               ; preds = %28, %24, %19
  %36 = add nuw nsw i64 %4, 2, !dbg !3312
    #dbg_value(i64 %36, !3291, !DIExpression(), !3292)
  %37 = icmp eq i64 %36, 64, !dbg !3313
  br i1 %37, label %38, label %3, !dbg !3314, !llvm.loop !3315

38:                                               ; preds = %35
  %39 = tail call i32 @Port_BigShotSource(ptr noundef %0) #9, !dbg !3318
  %40 = icmp eq i32 %39, 0, !dbg !3319
  br i1 %40, label %41, label %48, !dbg !3320

41:                                               ; preds = %38
  %42 = tail call i32 @Port_BigDiscSource(ptr noundef %0) #9, !dbg !3321
  %43 = icmp eq i32 %42, 0, !dbg !3322
  br i1 %43, label %44, label %48, !dbg !3323

44:                                               ; preds = %41
  %45 = tail call i32 @Port_BigRushSource(ptr noundef %0) #9, !dbg !3324
  %46 = icmp ne i32 %45, 0, !dbg !3325
  %47 = zext i1 %46 to i32, !dbg !3326
  br label %48, !dbg !3325

48:                                               ; preds = %12, %28, %38, %41, %44
  %49 = phi i32 [ %47, %44 ], [ 1, %41 ], [ 1, %38 ], [ 1, %28 ], [ 1, %12 ], !dbg !3292
  ret i32 %49, !dbg !3327
}

; Function Attrs: noimplicitfloat
declare !dbg !3328 dso_local i32 @Port_BigShotSource(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3329 dso_local i32 @Port_BigDiscSource(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3330 dso_local i32 @Port_BigRushSource(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_BigBeamReset() local_unnamed_addr #0 !dbg !3331 {
  %1 = load i32, ptr @sBigBeamEpoch, align 4, !dbg !3334
  %2 = add i32 %1, 1, !dbg !3336
  %3 = tail call i32 @llvm.umax.i32(i32 %2, i32 1), !dbg !3337
  store i32 %3, ptr @sBigBeamEpoch, align 4, !dbg !3338
  tail call void @Port_BigShotReset() #9, !dbg !3339
  tail call void @Port_BigDiscReset() #9, !dbg !3340
  tail call void @Port_BigRushReset() #9, !dbg !3341
  ret void, !dbg !3342
}

; Function Attrs: noimplicitfloat
declare !dbg !3343 dso_local void @Port_BigShotReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3344 dso_local void @Port_BigDiscReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3345 dso_local void @Port_BigRushReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_BigBeamReady(ptr noundef %0) local_unnamed_addr #0 !dbg !3346 {
    #dbg_value(ptr %0, !3348, !DIExpression(), !3354)
    #dbg_value(ptr %0, !3355, !DIExpression(), !3361)
    #dbg_value(i32 0, !3360, !DIExpression(), !3361)
  %2 = ptrtoint ptr %0 to i64
  %3 = trunc i64 %2 to i32
  br label %22, !dbg !3363

4:                                                ; preds = %22
    #dbg_value(i64 %23, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3361)
  %5 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %23, !dbg !3364
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 112, !dbg !3364
  %7 = load i32, ptr %6, align 16, !dbg !3367
  %8 = icmp eq i32 %7, %3, !dbg !3368
    #dbg_value(i64 %23, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3361)
  br i1 %8, label %40, label %9, !dbg !3369

9:                                                ; preds = %4
    #dbg_value(i64 %23, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !3361)
  %10 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %23, !dbg !3364
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 224, !dbg !3364
  %12 = load i32, ptr %11, align 16, !dbg !3367
  %13 = icmp eq i32 %12, %3, !dbg !3370
    #dbg_value(i64 %23, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3361)
  br i1 %13, label %38, label %14, !dbg !3371

14:                                               ; preds = %9
    #dbg_value(i64 %23, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !3361)
  %15 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %23, !dbg !3364
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 336, !dbg !3364
  %17 = load i32, ptr %16, align 16, !dbg !3367
  %18 = icmp eq i32 %17, %3, !dbg !3372
    #dbg_value(i64 %23, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3361)
  br i1 %18, label %36, label %19, !dbg !3373

19:                                               ; preds = %14
  %20 = add nuw nsw i64 %23, 4, !dbg !3374
    #dbg_value(i64 %20, !3360, !DIExpression(), !3361)
  %21 = icmp eq i64 %20, 64, !dbg !3375
  br i1 %21, label %27, label %22, !dbg !3376, !llvm.loop !3377

22:                                               ; preds = %19, %1
  %23 = phi i64 [ 0, %1 ], [ %20, %19 ]
    #dbg_value(i64 %23, !3360, !DIExpression(), !3361)
  %24 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %23, !dbg !3364
  %25 = load i32, ptr %24, align 16, !dbg !3367
  %26 = icmp eq i32 %25, %3, !dbg !3380
    #dbg_value(i64 %23, !3360, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3361)
  br i1 %26, label %42, label %4, !dbg !3381

27:                                               ; preds = %19
    #dbg_value(ptr null, !3349, !DIExpression(), !3354)
    #dbg_value(ptr %0, !3351, !DIExpression(), !3354)
  %28 = tail call i32 @Port_BigShotReady(ptr noundef %0) #9, !dbg !3382
  %29 = icmp eq i32 %28, 0, !dbg !3385
  br i1 %29, label %30, label %86, !dbg !3386

30:                                               ; preds = %27
  %31 = tail call i32 @Port_BigDiscReady(ptr noundef %0) #9, !dbg !3387
  %32 = icmp eq i32 %31, 0, !dbg !3388
  br i1 %32, label %33, label %86, !dbg !3389

33:                                               ; preds = %30
  %34 = tail call i32 @Port_BigRushReady(ptr noundef %0) #9, !dbg !3390
  %35 = icmp ne i32 %34, 0, !dbg !3391
  br label %86, !dbg !3391

36:                                               ; preds = %14
  %37 = getelementptr inbounds nuw i8, ptr %15, i64 336
  br label %42, !dbg !3392

38:                                               ; preds = %9
  %39 = getelementptr inbounds nuw i8, ptr %10, i64 224
  br label %42, !dbg !3392

40:                                               ; preds = %4
  %41 = getelementptr inbounds nuw i8, ptr %5, i64 112
  br label %42, !dbg !3392

42:                                               ; preds = %22, %40, %38, %36
  %43 = phi ptr [ %41, %40 ], [ %39, %38 ], [ %37, %36 ], [ %24, %22 ], !dbg !3364
    #dbg_value(ptr %43, !3349, !DIExpression(), !3354)
    #dbg_value(ptr %0, !3351, !DIExpression(), !3354)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 16, !dbg !3392
  %45 = load i32, ptr %44, align 16, !dbg !3392
  %46 = icmp eq i32 %45, 0, !dbg !3394
  br i1 %46, label %47, label %86, !dbg !3395

47:                                               ; preds = %42
  %48 = getelementptr inbounds nuw i8, ptr %43, i64 12, !dbg !3396
  %49 = load i32, ptr %48, align 4, !dbg !3396
  %50 = load i32, ptr @sBigBeamEpoch, align 4, !dbg !3397
  %51 = icmp eq i32 %49, %50, !dbg !3398
  %52 = icmp ne ptr %0, null
  %53 = and i1 %52, %51, !dbg !3399
  br i1 %53, label %54, label %86, !dbg !3399

54:                                               ; preds = %47
  %55 = getelementptr inbounds nuw i8, ptr %43, i64 4, !dbg !3400
  %56 = load i32, ptr %55, align 4, !dbg !3400
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3401
  %58 = load ptr addrspace(271), ptr %57, align 4, !dbg !3401
  %59 = ptrtoint ptr addrspace(271) %58 to i32, !dbg !3402
  %60 = icmp eq i32 %56, %59, !dbg !3403
  br i1 %60, label %61, label %86, !dbg !3404

61:                                               ; preds = %54
  %62 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !3405
    #dbg_value(ptr %62, !3352, !DIExpression(), !3354)
  %63 = load i32, ptr %62, align 16, !dbg !3406
  %64 = and i32 %63, 19, !dbg !3407
  %65 = icmp eq i32 %64, 16, !dbg !3407
  br i1 %65, label %66, label %86, !dbg !3407

66:                                               ; preds = %61
  %67 = getelementptr inbounds nuw i8, ptr %62, i64 4, !dbg !3408
  %68 = load float, ptr %67, align 4, !dbg !3408
  %69 = fcmp ogt float %68, 0x3F50624DC0000000, !dbg !3409
  %70 = fcmp olt float %68, 1.000000e+03
  %71 = and i1 %69, %70, !dbg !3410
  br i1 %71, label %72, label %86, !dbg !3410

72:                                               ; preds = %66
  %73 = getelementptr inbounds nuw i8, ptr %62, i64 144, !dbg !3411
  %74 = load ptr addrspace(271), ptr %73, align 16, !dbg !3411
  %75 = ptrtoint ptr addrspace(271) %74 to i32, !dbg !3412
  %76 = getelementptr inbounds nuw i8, ptr %43, i64 8, !dbg !3413
  %77 = load i32, ptr %76, align 8, !dbg !3413
  %78 = icmp ne i32 %77, %75, !dbg !3414
  %79 = icmp eq ptr addrspace(271) %74, null
  %80 = or i1 %79, %78, !dbg !3415
  br i1 %80, label %86, label %81, !dbg !3415

81:                                               ; preds = %72
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 4, !dbg !3416
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !3416
  %84 = add i32 %83, -2, !dbg !3417
  %85 = icmp ult i32 %84, 3, !dbg !3417
  br label %86, !dbg !3417

86:                                               ; preds = %81, %61, %66, %72, %42, %47, %54, %27, %30, %33
  %87 = phi i1 [ %35, %33 ], [ false, %42 ], [ true, %30 ], [ true, %27 ], [ false, %54 ], [ false, %47 ], [ %85, %81 ], [ false, %66 ], [ false, %72 ], [ false, %61 ]
  %88 = zext i1 %87 to i32, !dbg !3354
  ret i32 %88, !dbg !3418
}

; Function Attrs: noimplicitfloat
declare !dbg !3419 dso_local i32 @Port_BigShotReady(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3420 dso_local i32 @Port_BigDiscReady(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3421 dso_local i32 @Port_BigRushReady(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_BigBeamTry(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !3422 {
  %5 = alloca %struct.EftJVec, align 16, !DIAssignID !3451
    #dbg_assign(i1 poison, !3437, !DIExpression(), !3451, ptr %5, !DIExpression(), !3452)
  %6 = alloca %struct.EftJVec, align 16, !DIAssignID !3453
    #dbg_assign(i1 poison, !3448, !DIExpression(), !3453, ptr %6, !DIExpression(), !3454)
    #dbg_value(ptr %0, !3428, !DIExpression(), !3452)
    #dbg_value(i32 %1, !3429, !DIExpression(), !3452)
    #dbg_value(ptr %2, !3430, !DIExpression(), !3452)
    #dbg_value(ptr %3, !3431, !DIExpression(), !3452)
    #dbg_value(ptr %0, !3432, !DIExpression(), !3452)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !3455
    #dbg_value(ptr %3, !3442, !DIExpression(), !3452)
    #dbg_value(ptr %0, !3355, !DIExpression(), !3456)
    #dbg_value(i32 0, !3360, !DIExpression(), !3456)
  %7 = ptrtoint ptr %0 to i64
  %8 = trunc i64 %7 to i32
  br label %27, !dbg !3458

9:                                                ; preds = %27
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3456)
  %10 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !3459
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 112, !dbg !3459
  %12 = load i32, ptr %11, align 16, !dbg !3460
  %13 = icmp eq i32 %12, %8, !dbg !3461
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3456)
  br i1 %13, label %40, label %14, !dbg !3462

14:                                               ; preds = %9
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !3456)
  %15 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !3459
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 224, !dbg !3459
  %17 = load i32, ptr %16, align 16, !dbg !3460
  %18 = icmp eq i32 %17, %8, !dbg !3463
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3456)
  br i1 %18, label %40, label %19, !dbg !3464

19:                                               ; preds = %14
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !3456)
  %20 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !3459
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 336, !dbg !3459
  %22 = load i32, ptr %21, align 16, !dbg !3460
  %23 = icmp eq i32 %22, %8, !dbg !3465
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3456)
  br i1 %23, label %40, label %24, !dbg !3466

24:                                               ; preds = %19
  %25 = add nuw nsw i64 %28, 4, !dbg !3467
    #dbg_value(i64 %25, !3360, !DIExpression(), !3456)
  %26 = icmp eq i64 %25, 64, !dbg !3468
  br i1 %26, label %32, label %27, !dbg !3469, !llvm.loop !3470

27:                                               ; preds = %24, %4
  %28 = phi i64 [ 0, %4 ], [ %25, %24 ]
    #dbg_value(i64 %28, !3360, !DIExpression(), !3456)
  %29 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !3459
  %30 = load i32, ptr %29, align 16, !dbg !3460
  %31 = icmp eq i32 %30, %8, !dbg !3473
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3456)
  br i1 %31, label %40, label %9, !dbg !3474

32:                                               ; preds = %24
  %33 = tail call i32 @Port_BigShotTry(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #9, !dbg !3475
    #dbg_value(i32 %33, !3445, !DIExpression(), !3476)
  %34 = icmp eq i32 %33, 0, !dbg !3477
  br i1 %34, label %35, label %266, !dbg !3479

35:                                               ; preds = %32
  %36 = tail call i32 @Port_BigDiscTry(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #9, !dbg !3480
    #dbg_value(i32 %36, !3445, !DIExpression(), !3476)
  %37 = icmp eq i32 %36, 0, !dbg !3481
  br i1 %37, label %38, label %266, !dbg !3482

38:                                               ; preds = %35
  %39 = tail call i32 @Port_BigRushTry(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #9, !dbg !3483
  br label %266, !dbg !3484

40:                                               ; preds = %19, %14, %9, %27
  %41 = tail call i32 @Port_BigBeamReady(ptr noundef %0) #11, !dbg !3485
  %42 = icmp eq i32 %41, 0, !dbg !3487
  %43 = icmp eq ptr %3, null
  %44 = or i1 %43, %42, !dbg !3488
  %45 = icmp ugt i32 %1, 15, !dbg !3488
  %46 = or i1 %45, %44, !dbg !3488
  br i1 %46, label %266, label %47, !dbg !3488

47:                                               ; preds = %40
  %48 = load float, ptr %3, align 16, !dbg !3489
  %49 = tail call float @llvm.fabs.f32(float %48), !dbg !3491
  %50 = fcmp ugt float %49, 1.000000e+06, !dbg !3491
  br i1 %50, label %266, label %51, !dbg !3491

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3492
  %53 = load float, ptr %52, align 4, !dbg !3492
  %54 = tail call float @llvm.fabs.f32(float %53), !dbg !3493
  %55 = fcmp ugt float %54, 1.000000e+06, !dbg !3493
  br i1 %55, label %266, label %56, !dbg !3493

56:                                               ; preds = %51
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3494
  %58 = load float, ptr %57, align 8, !dbg !3494
  %59 = tail call float @llvm.fabs.f32(float %58), !dbg !3495
  %60 = fcmp ugt float %59, 1.000000e+06, !dbg !3495
  br i1 %60, label %266, label %79, !dbg !3495

61:                                               ; preds = %79
    #dbg_value(i64 %80, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3496)
  %62 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %80, !dbg !3498
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 112, !dbg !3498
  %64 = load i32, ptr %63, align 16, !dbg !3499
  %65 = icmp eq i32 %64, %8, !dbg !3500
    #dbg_value(i64 %80, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3496)
  br i1 %65, label %88, label %66, !dbg !3501

66:                                               ; preds = %61
    #dbg_value(i64 %80, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !3496)
  %67 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %80, !dbg !3498
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 224, !dbg !3498
  %69 = load i32, ptr %68, align 16, !dbg !3499
  %70 = icmp eq i32 %69, %8, !dbg !3502
    #dbg_value(i64 %80, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3496)
  br i1 %70, label %86, label %71, !dbg !3503

71:                                               ; preds = %66
    #dbg_value(i64 %80, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !3496)
  %72 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %80, !dbg !3498
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 336, !dbg !3498
  %74 = load i32, ptr %73, align 16, !dbg !3499
  %75 = icmp eq i32 %74, %8, !dbg !3504
    #dbg_value(i64 %80, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3496)
  br i1 %75, label %84, label %76, !dbg !3505

76:                                               ; preds = %71
  %77 = add nuw nsw i64 %80, 4, !dbg !3506
    #dbg_value(i64 %77, !3360, !DIExpression(), !3496)
  %78 = icmp eq i64 %77, 64, !dbg !3507
  br i1 %78, label %90, label %79, !dbg !3508, !llvm.loop !3509

79:                                               ; preds = %56, %76
  %80 = phi i64 [ %77, %76 ], [ 0, %56 ]
    #dbg_value(i64 %80, !3360, !DIExpression(), !3496)
  %81 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %80, !dbg !3498
  %82 = load i32, ptr %81, align 16, !dbg !3499
  %83 = icmp eq i32 %82, %8, !dbg !3512
    #dbg_value(i64 %80, !3360, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3496)
  br i1 %83, label %90, label %61, !dbg !3513

84:                                               ; preds = %71
  %85 = getelementptr inbounds nuw i8, ptr %72, i64 336
  br label %90, !dbg !3514

86:                                               ; preds = %66
  %87 = getelementptr inbounds nuw i8, ptr %67, i64 224
  br label %90, !dbg !3514

88:                                               ; preds = %61
  %89 = getelementptr inbounds nuw i8, ptr %62, i64 112
  br label %90, !dbg !3514

90:                                               ; preds = %79, %76, %88, %86, %84
  %91 = phi ptr [ %89, %88 ], [ %85, %84 ], [ %87, %86 ], [ null, %76 ], [ %81, %79 ], !dbg !3515
    #dbg_value(ptr %91, !3433, !DIExpression(), !3452)
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3514
  %93 = load ptr addrspace(271), ptr %92, align 4, !dbg !3516
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !3517
    #dbg_value(ptr %94, !3434, !DIExpression(), !3452)
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 144, !dbg !3518
  %96 = load ptr addrspace(271), ptr %95, align 16, !dbg !3519
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !3520
    #dbg_value(ptr %97, !3435, !DIExpression(), !3452)
  %98 = load i32, ptr %97, align 4, !dbg !3521
    #dbg_value(i32 %98, !3441, !DIExpression(), !3452)
  %99 = icmp ugt i32 %98, 15, !dbg !3522
  %100 = icmp eq i32 %98, %1
  %101 = or i1 %99, %100, !dbg !3522
  br i1 %101, label %266, label %102, !dbg !3522

102:                                              ; preds = %90
  %103 = tail call i32 @Port_BigBeamAccept(i32 noundef %1, ptr noundef %2, i32 noundef 1) #9, !dbg !3524
  %104 = icmp eq i32 %103, 0, !dbg !3525
  br i1 %104, label %105, label %108, !dbg !3526

105:                                              ; preds = %102
  %106 = tail call i32 @Port_BigBeamAccept(i32 noundef %1, ptr noundef %2, i32 noundef 2) #9, !dbg !3527
  %107 = icmp eq i32 %106, 0, !dbg !3527
  br i1 %107, label %266, label %108, !dbg !3528

108:                                              ; preds = %105, %102
  %109 = phi i32 [ 2, %105 ], [ 1, %102 ], !dbg !3529
    #dbg_value(i32 %109, !3439, !DIExpression(), !3452)
  %110 = getelementptr inbounds nuw i8, ptr %91, i64 32
    #dbg_value(i64 0, !3440, !DIExpression(), !3452)
  %111 = load i32, ptr %97, align 4, !dbg !3530
  store i32 %111, ptr %110, align 4, !dbg !3532
    #dbg_value(i64 1, !3440, !DIExpression(), !3452)
  %112 = getelementptr inbounds nuw i8, ptr %97, i64 4, !dbg !3533
  %113 = load i32, ptr %112, align 4, !dbg !3534
  %114 = getelementptr inbounds nuw i8, ptr %91, i64 36, !dbg !3535
  store i32 %113, ptr %114, align 4, !dbg !3536
    #dbg_value(i64 2, !3440, !DIExpression(), !3452)
  %115 = getelementptr inbounds nuw i8, ptr %97, i64 8, !dbg !3533
  %116 = load i32, ptr %115, align 4, !dbg !3537
  %117 = getelementptr inbounds nuw i8, ptr %91, i64 40, !dbg !3535
  store i32 %116, ptr %117, align 4, !dbg !3538
    #dbg_value(i64 3, !3440, !DIExpression(), !3452)
  %118 = getelementptr inbounds nuw i8, ptr %97, i64 12, !dbg !3533
  %119 = load i32, ptr %118, align 4, !dbg !3539
  %120 = getelementptr inbounds nuw i8, ptr %91, i64 44, !dbg !3535
  store i32 %119, ptr %120, align 4, !dbg !3540
    #dbg_value(i64 4, !3440, !DIExpression(), !3452)
  %121 = getelementptr inbounds nuw i8, ptr %97, i64 16, !dbg !3533
  %122 = load i32, ptr %121, align 4, !dbg !3541
  %123 = getelementptr inbounds nuw i8, ptr %91, i64 48, !dbg !3535
  store i32 %122, ptr %123, align 4, !dbg !3542
    #dbg_value(i64 5, !3440, !DIExpression(), !3452)
  %124 = getelementptr inbounds nuw i8, ptr %97, i64 20, !dbg !3533
  %125 = load i32, ptr %124, align 4, !dbg !3543
  %126 = getelementptr inbounds nuw i8, ptr %91, i64 52, !dbg !3535
  store i32 %125, ptr %126, align 4, !dbg !3544
    #dbg_value(i64 6, !3440, !DIExpression(), !3452)
  %127 = getelementptr inbounds nuw i8, ptr %97, i64 24, !dbg !3533
  %128 = load i32, ptr %127, align 4, !dbg !3545
  %129 = getelementptr inbounds nuw i8, ptr %91, i64 56, !dbg !3535
  store i32 %128, ptr %129, align 4, !dbg !3546
    #dbg_value(i64 7, !3440, !DIExpression(), !3452)
  %130 = getelementptr inbounds nuw i8, ptr %97, i64 28, !dbg !3533
  %131 = load i32, ptr %130, align 4, !dbg !3547
  %132 = getelementptr inbounds nuw i8, ptr %91, i64 60, !dbg !3535
  store i32 %131, ptr %132, align 4, !dbg !3548
    #dbg_value(i64 8, !3440, !DIExpression(), !3452)
  %133 = getelementptr inbounds nuw i8, ptr %97, i64 32, !dbg !3533
  %134 = load i32, ptr %133, align 4, !dbg !3549
  %135 = getelementptr inbounds nuw i8, ptr %91, i64 64, !dbg !3535
  store i32 %134, ptr %135, align 4, !dbg !3550
    #dbg_value(i64 9, !3440, !DIExpression(), !3452)
  %136 = getelementptr inbounds nuw i8, ptr %97, i64 36, !dbg !3533
  %137 = load i32, ptr %136, align 4, !dbg !3551
  %138 = getelementptr inbounds nuw i8, ptr %91, i64 68, !dbg !3535
  store i32 %137, ptr %138, align 4, !dbg !3552
    #dbg_value(i64 10, !3440, !DIExpression(), !3452)
  %139 = getelementptr inbounds nuw i8, ptr %97, i64 40, !dbg !3533
  %140 = load i32, ptr %139, align 4, !dbg !3553
  %141 = getelementptr inbounds nuw i8, ptr %91, i64 72, !dbg !3535
  store i32 %140, ptr %141, align 4, !dbg !3554
    #dbg_value(i64 11, !3440, !DIExpression(), !3452)
  %142 = getelementptr inbounds nuw i8, ptr %97, i64 44, !dbg !3533
  %143 = load i32, ptr %142, align 4, !dbg !3555
  %144 = getelementptr inbounds nuw i8, ptr %91, i64 76, !dbg !3535
  store i32 %143, ptr %144, align 4, !dbg !3556
    #dbg_value(i64 12, !3440, !DIExpression(), !3452)
  %145 = getelementptr inbounds nuw i8, ptr %97, i64 48, !dbg !3533
  %146 = load i32, ptr %145, align 4, !dbg !3557
  %147 = getelementptr inbounds nuw i8, ptr %91, i64 80, !dbg !3535
  store i32 %146, ptr %147, align 4, !dbg !3558
    #dbg_value(i64 13, !3440, !DIExpression(), !3452)
  %148 = getelementptr inbounds nuw i8, ptr %97, i64 52, !dbg !3533
  %149 = load i32, ptr %148, align 4, !dbg !3559
  %150 = getelementptr inbounds nuw i8, ptr %91, i64 84, !dbg !3535
  store i32 %149, ptr %150, align 4, !dbg !3560
    #dbg_value(i64 14, !3440, !DIExpression(), !3452)
  %151 = getelementptr inbounds nuw i8, ptr %97, i64 56, !dbg !3533
  %152 = load i32, ptr %151, align 4, !dbg !3561
  %153 = getelementptr inbounds nuw i8, ptr %91, i64 88, !dbg !3535
  store i32 %152, ptr %153, align 4, !dbg !3562
    #dbg_value(i64 15, !3440, !DIExpression(), !3452)
  %154 = getelementptr inbounds nuw i8, ptr %97, i64 60, !dbg !3533
  %155 = load i32, ptr %154, align 4, !dbg !3563
  %156 = getelementptr inbounds nuw i8, ptr %91, i64 92, !dbg !3535
  store i32 %155, ptr %156, align 4, !dbg !3564
    #dbg_value(i64 16, !3440, !DIExpression(), !3452)
  %157 = getelementptr inbounds nuw i8, ptr %97, i64 64, !dbg !3533
  %158 = load i32, ptr %157, align 4, !dbg !3565
  %159 = getelementptr inbounds nuw i8, ptr %91, i64 96, !dbg !3535
  store i32 %158, ptr %159, align 4, !dbg !3566
    #dbg_value(i64 17, !3440, !DIExpression(), !3452)
  %160 = getelementptr inbounds nuw i8, ptr %97, i64 68, !dbg !3533
  %161 = load i32, ptr %160, align 4, !dbg !3567
  %162 = getelementptr inbounds nuw i8, ptr %91, i64 100, !dbg !3535
  store i32 %161, ptr %162, align 4, !dbg !3568
    #dbg_value(i64 18, !3440, !DIExpression(), !3452)
  %163 = getelementptr inbounds nuw i8, ptr %97, i64 72, !dbg !3533
  %164 = load i32, ptr %163, align 4, !dbg !3569
  %165 = getelementptr inbounds nuw i8, ptr %91, i64 104, !dbg !3535
  store i32 %164, ptr %165, align 4, !dbg !3570
    #dbg_value(i64 19, !3440, !DIExpression(), !3452)
  %166 = getelementptr inbounds nuw i8, ptr %97, i64 76, !dbg !3533
  %167 = load i32, ptr %166, align 4, !dbg !3571
  %168 = getelementptr inbounds nuw i8, ptr %91, i64 108, !dbg !3535
  store i32 %167, ptr %168, align 4, !dbg !3572
    #dbg_value(i64 20, !3440, !DIExpression(), !3452)
    #dbg_value(ptr %110, !3436, !DIExpression(), !3452)
  store i32 %1, ptr %110, align 4, !dbg !3573
  %169 = addrspacecast ptr %110 to ptr addrspace(271), !dbg !3574
  store ptr addrspace(271) %169, ptr %95, align 16, !dbg !3575
  call void @BtlCharApi_GetDeflectDir(i32 noundef %1, ptr noundef nonnull %5) #9, !dbg !3576
  br i1 %104, label %176, label %170, !dbg !3577

170:                                              ; preds = %108
  %171 = load float, ptr %5, align 16, !dbg !3578
  %172 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %173 = load float, ptr %172, align 4, !dbg !3579
  %174 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %175 = load float, ptr %174, align 8, !dbg !3580
  br label %190, !dbg !3577

176:                                              ; preds = %108
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !3581
  call void @BtlCharApi_GetNodePos(i32 noundef %98, i32 noundef 17, ptr noundef nonnull %6) #9, !dbg !3582
  %177 = load float, ptr %6, align 16, !dbg !3583
  %178 = load float, ptr %3, align 16, !dbg !3584
  %179 = fsub float %177, %178, !dbg !3585
  store float %179, ptr %5, align 16, !dbg !3586, !DIAssignID !3587
    #dbg_assign(float %179, !3437, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3587, ptr %5, !DIExpression(), !3452)
  %180 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !3588
  %181 = load float, ptr %180, align 4, !dbg !3588
  %182 = load float, ptr %52, align 4, !dbg !3589
  %183 = fsub float %181, %182, !dbg !3590
  %184 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3591
  store float %183, ptr %184, align 4, !dbg !3592, !DIAssignID !3593
    #dbg_assign(float %183, !3437, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3593, ptr %184, !DIExpression(), !3452)
  %185 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !3594
  %186 = load float, ptr %185, align 8, !dbg !3594
  %187 = load float, ptr %57, align 8, !dbg !3595
  %188 = fsub float %186, %187, !dbg !3596
  %189 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3597
  store float %188, ptr %189, align 8, !dbg !3598, !DIAssignID !3599
    #dbg_assign(float %188, !3437, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3599, ptr %189, !DIExpression(), !3452)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !3600
  br label %190, !dbg !3601

190:                                              ; preds = %170, %176
  %191 = phi float [ %175, %170 ], [ %188, %176 ], !dbg !3580
  %192 = phi float [ %173, %170 ], [ %183, %176 ], !dbg !3579
  %193 = phi float [ %171, %170 ], [ %179, %176 ], !dbg !3578
  %194 = fmul float %193, %193, !dbg !3602
  %195 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3579
  %196 = fmul float %192, %192, !dbg !3603
  %197 = fadd float %194, %196, !dbg !3604
  %198 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3580
  %199 = fmul float %191, %191, !dbg !3605
  %200 = fadd float %197, %199, !dbg !3606
  %201 = call float @Port_sqrtf(float noundef %200) #9, !dbg !3607
    #dbg_value(float %201, !3438, !DIExpression(), !3452)
  %202 = fcmp ogt float %201, 0x3F50624DC0000000, !dbg !3608
  br i1 %202, label %219, label %203, !dbg !3610

203:                                              ; preds = %190
  %204 = getelementptr inbounds nuw i8, ptr %94, i64 48, !dbg !3611
  %205 = load float, ptr %204, align 16, !dbg !3613
  %206 = fneg float %205, !dbg !3614
  store float %206, ptr %5, align 16, !dbg !3615, !DIAssignID !3616
    #dbg_assign(float %206, !3437, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3616, ptr %5, !DIExpression(), !3452)
  %207 = getelementptr inbounds nuw i8, ptr %94, i64 52, !dbg !3617
  %208 = load float, ptr %207, align 4, !dbg !3617
  %209 = fneg float %208, !dbg !3618
  store float %209, ptr %195, align 4, !dbg !3619, !DIAssignID !3620
    #dbg_assign(float %209, !3437, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3620, ptr %195, !DIExpression(), !3452)
  %210 = getelementptr inbounds nuw i8, ptr %94, i64 56, !dbg !3621
  %211 = load float, ptr %210, align 8, !dbg !3621
  %212 = fneg float %211, !dbg !3622
  store float %212, ptr %198, align 8, !dbg !3623, !DIAssignID !3624
    #dbg_assign(float %212, !3437, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3624, ptr %198, !DIExpression(), !3452)
  %213 = fmul float %205, %205, !dbg !3625
  %214 = fmul float %208, %208, !dbg !3626
  %215 = fadd float %213, %214, !dbg !3627
  %216 = fmul float %211, %211, !dbg !3628
  %217 = fadd float %215, %216, !dbg !3629
  %218 = call float @Port_sqrtf(float noundef %217) #9, !dbg !3630
    #dbg_value(float %218, !3438, !DIExpression(), !3452)
  br label %219, !dbg !3631

219:                                              ; preds = %203, %190
  %220 = phi float [ %201, %190 ], [ %218, %203 ], !dbg !3452
    #dbg_value(float %220, !3438, !DIExpression(), !3452)
  %221 = fcmp ogt float %220, 0x3F50624DC0000000, !dbg !3632
  br i1 %221, label %222, label %229, !dbg !3634

222:                                              ; preds = %219
  %223 = load float, ptr %5, align 16, !dbg !3635
  %224 = fdiv float %223, %220, !dbg !3637
    #dbg_assign(float %224, !3437, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3638, ptr %5, !DIExpression(), !3452)
  %225 = load float, ptr %195, align 4, !dbg !3639
  %226 = fdiv float %225, %220, !dbg !3640
    #dbg_assign(float %226, !3437, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3641, ptr %195, !DIExpression(), !3452)
  %227 = load float, ptr %198, align 8, !dbg !3642
  %228 = fdiv float %227, %220, !dbg !3643
    #dbg_assign(float %228, !3437, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3644, ptr %198, !DIExpression(), !3452)
  br label %229, !dbg !3645

229:                                              ; preds = %219, %222
  %230 = phi float [ %224, %222 ], [ 0.000000e+00, %219 ], !dbg !3646
  %231 = phi float [ %226, %222 ], [ 0.000000e+00, %219 ], !dbg !3647
  %232 = phi float [ %228, %222 ], [ -1.000000e+00, %219 ], !dbg !3648
  store float %230, ptr %5, align 16, !dbg !3646, !DIAssignID !3638
  store float %231, ptr %195, align 4, !dbg !3647, !DIAssignID !3641
  store float %232, ptr %198, align 8, !dbg !3648, !DIAssignID !3644
  %233 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !3649
  store float 0.000000e+00, ptr %233, align 4, !dbg !3650, !DIAssignID !3651
    #dbg_assign(float 0.000000e+00, !3437, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3651, ptr %233, !DIExpression(), !3452)
  %234 = getelementptr inbounds nuw i8, ptr %94, i64 48, !dbg !3652
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %234, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false), !dbg !3653
  %235 = getelementptr inbounds nuw i8, ptr %94, i64 96, !dbg !3654
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %235, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false), !dbg !3655
  %236 = getelementptr inbounds nuw i8, ptr %94, i64 108, !dbg !3656
  store float 1.000000e+00, ptr %236, align 4, !dbg !3657
  %237 = getelementptr inbounds nuw i8, ptr %94, i64 112, !dbg !3658
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %237, ptr noundef nonnull align 16 dereferenceable(16) %235, i64 16, i1 false), !dbg !3659
  %238 = getelementptr inbounds nuw i8, ptr %94, i64 80, !dbg !3660
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %238, ptr noundef nonnull align 16 dereferenceable(16) %235, i64 16, i1 false), !dbg !3661
  %239 = getelementptr inbounds nuw i8, ptr %94, i64 960, !dbg !3662
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %239, ptr noundef nonnull align 16 dereferenceable(16) %235, i64 16, i1 false), !dbg !3663
  %240 = getelementptr inbounds nuw i8, ptr %94, i64 4, !dbg !3664
  %241 = load float, ptr %240, align 4, !dbg !3664
  %242 = fmul float %230, %241, !dbg !3665
  %243 = getelementptr inbounds nuw i8, ptr %94, i64 128, !dbg !3666
  store float %242, ptr %243, align 16, !dbg !3667
  %244 = fmul float %241, %231, !dbg !3668
  %245 = getelementptr inbounds nuw i8, ptr %94, i64 132, !dbg !3669
  store float %244, ptr %245, align 4, !dbg !3670
  %246 = fmul float %232, %241, !dbg !3671
  %247 = getelementptr inbounds nuw i8, ptr %94, i64 136, !dbg !3672
  store float %246, ptr %247, align 8, !dbg !3673
  %248 = getelementptr inbounds nuw i8, ptr %94, i64 140, !dbg !3674
  store float 0.000000e+00, ptr %248, align 4, !dbg !3675
  %249 = getelementptr inbounds nuw i8, ptr %94, i64 24, !dbg !3676
  store float 0.000000e+00, ptr %249, align 8, !dbg !3677
  %250 = load i32, ptr %94, align 16, !dbg !3678
  %251 = and i32 %250, -1072, !dbg !3679
  store i32 %251, ptr %94, align 16, !dbg !3680
  %252 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !3681
  store i8 2, ptr %252, align 1, !dbg !3682
  %253 = getelementptr inbounds nuw i8, ptr %91, i64 16, !dbg !3683
  store i32 1, ptr %253, align 16, !dbg !3684
  %254 = getelementptr inbounds nuw i8, ptr %91, i64 20, !dbg !3685
  store i32 %109, ptr %254, align 4, !dbg !3686
  %255 = getelementptr inbounds nuw i8, ptr %91, i64 24, !dbg !3687
  store i32 0, ptr %255, align 8, !dbg !3688
  %256 = load ptr addrspace(271), ptr %136, align 4, !dbg !3689
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 40, !dbg !3690
  %258 = load i32, ptr addrspace(271) %257, align 4, !dbg !3690
  %259 = icmp sgt i32 %258, 0, !dbg !3691
  %260 = getelementptr inbounds nuw i8, ptr %91, i64 28, !dbg !3692
  %261 = call i32 @llvm.smin.i32(i32 %258, i32 600), !dbg !3693
  %262 = select i1 %259, i32 %261, i32 180, !dbg !3695
  store i32 %262, ptr %260, align 4, !dbg !3696
  call void @Port_TargetHit(i32 noundef %1, i32 noundef %98) #9, !dbg !3697
  %263 = load ptr addrspace(271), ptr %136, align 4, !dbg !3698
  %264 = load i16, ptr addrspace(271) %263, align 4, !dbg !3699
  %265 = sext i16 %264 to i32, !dbg !3700
  call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %98, i32 noundef %1, i32 noundef %109, i32 noundef %265) #9, !dbg !3701
  br label %266, !dbg !3702

266:                                              ; preds = %105, %90, %47, %51, %56, %40, %32, %35, %38, %229
  %267 = phi i32 [ %36, %35 ], [ 0, %47 ], [ %109, %229 ], [ 0, %90 ], [ 0, %40 ], [ %33, %32 ], [ %39, %38 ], [ 0, %56 ], [ 0, %51 ], [ 0, %105 ], !dbg !3452
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !3703
  ret i32 %267, !dbg !3704
}

; Function Attrs: noimplicitfloat
declare !dbg !3705 dso_local i32 @Port_BigShotTry(ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3706 dso_local i32 @Port_BigDiscTry(ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3707 dso_local i32 @Port_BigRushTry(ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3708 dso_local i32 @Port_BigBeamAccept(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3711 dso_local void @BtlCharApi_GetDeflectDir(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3715 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3719 dso_local void @Port_TargetHit(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlast_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3722 {
    #dbg_value(ptr %0, !3724, !DIExpression(), !3738)
    #dbg_value(ptr %1, !3725, !DIExpression(), !3738)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !3739
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3740
    #dbg_value(ptr addrspace(271) %4, !3726, !DIExpression(), !3738)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3741
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3742
    #dbg_value(ptr addrspace(271) %6, !3727, !DIExpression(), !3738)
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3743
    #dbg_value(ptr addrspace(271) %7, !3728, !DIExpression(), !3738)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !3744
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3745
    #dbg_value(ptr addrspace(271) %9, !3729, !DIExpression(), !3738)
  %10 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3746
  %11 = tail call ptr @memset(ptr noundef %10, i32 noundef 0, i32 noundef 1472) #9, !dbg !3747
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !3748
  store ptr addrspace(271) %7, ptr addrspace(271) %12, align 16, !dbg !3749
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !3750
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !3751
    #dbg_value(ptr addrspace(271) %14, !3730, !DIExpression(), !3738)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 52, !dbg !3752
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !3753
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !3754
  store float %16, ptr addrspace(271) %17, align 4, !dbg !3755
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !3756
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !3757
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !3758
  store float %19, ptr addrspace(271) %20, align 8, !dbg !3759
  %21 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !3760
  %22 = load i16, ptr addrspace(271) %21, align 4, !dbg !3761
  %23 = icmp eq i16 %22, 616, !dbg !3762
  br i1 %23, label %24, label %35, !dbg !3763

24:                                               ; preds = %2
  %25 = load i32, ptr addrspace(271) %7, align 4, !dbg !3764
  %26 = tail call float @BtlCharApi_GetUnkE5CRatio(i32 noundef %25) #9, !dbg !3765
    #dbg_value(float %26, !3731, !DIExpression(), !3766)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !3767
  store float %26, ptr addrspace(271) %27, align 4, !dbg !3768
  %28 = fmul float %26, 0x3FD3333320000000, !dbg !3769
  %29 = load float, ptr addrspace(271) %20, align 8, !dbg !3770
  %30 = fadd float %28, %29, !dbg !3771
  store float %30, ptr addrspace(271) %20, align 8, !dbg !3772
  %31 = load i32, ptr addrspace(271) %6, align 16, !dbg !3773
  %32 = or i32 %31, 6144, !dbg !3774
  store i32 %32, ptr addrspace(271) %6, align 16, !dbg !3775
  %33 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !3776
  %34 = load i16, ptr addrspace(271) %33, align 4, !dbg !3777
  br label %35, !dbg !3778

35:                                               ; preds = %24, %2
  %36 = phi float [ %30, %24 ], [ %19, %2 ]
  %37 = phi i16 [ %34, %24 ], [ %22, %2 ], !dbg !3777
  %38 = icmp eq i16 %37, 717, !dbg !3779
  br i1 %38, label %39, label %50, !dbg !3780

39:                                               ; preds = %35
  %40 = load i32, ptr addrspace(271) %7, align 4, !dbg !3781
  %41 = tail call float @BtlCharApi_GetUnkE60Ratio(i32 noundef %40) #9, !dbg !3782
    #dbg_value(float %41, !3734, !DIExpression(), !3783)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !3784
  store float %41, ptr addrspace(271) %42, align 4, !dbg !3785
    #dbg_value(float %41, !3737, !DIExpression(), !3783)
  %43 = fcmp ogt float %41, 0x3FE6666660000000, !dbg !3786
  %44 = select i1 %43, float 0x3FE6666660000000, float %41, !dbg !3788
    #dbg_value(float %44, !3737, !DIExpression(), !3783)
  %45 = load i32, ptr addrspace(271) %6, align 16, !dbg !3789
  %46 = or i32 %45, 2048, !dbg !3790
  store i32 %46, ptr addrspace(271) %6, align 16, !dbg !3791
  %47 = load float, ptr addrspace(271) %20, align 8, !dbg !3792
  %48 = fmul float %47, 0x3FE9999980000000, !dbg !3793
  %49 = fadd float %44, %48, !dbg !3794
  store float %49, ptr addrspace(271) %20, align 8, !dbg !3795
  br label %50, !dbg !3796

50:                                               ; preds = %39, %35
  %51 = phi float [ %49, %39 ], [ %36, %35 ], !dbg !3797
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !3798
  store float %51, ptr addrspace(271) %52, align 4, !dbg !3799
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !3800
  store float %51, ptr addrspace(271) %53, align 16, !dbg !3801
  %54 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !3802
  %55 = load i16, ptr addrspace(271) %54, align 4, !dbg !3804
  %56 = icmp eq i16 %55, 331, !dbg !3805
  br i1 %56, label %57, label %60, !dbg !3806

57:                                               ; preds = %50
  %58 = load i32, ptr addrspace(271) %6, align 16, !dbg !3807
  %59 = or i32 %58, 2048, !dbg !3809
  store i32 %59, ptr addrspace(271) %6, align 16, !dbg !3810
  br label %60, !dbg !3811

60:                                               ; preds = %57, %50
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !3812
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1456, !dbg !3813
  store ptr addrspace(271) %61, ptr addrspace(271) %62, align 16, !dbg !3814
  %63 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !3815
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 148, !dbg !3816
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !3817
  tail call void @EftEmit_InitState(ptr noundef %63, ptr noundef %65) #9, !dbg !3818
  %66 = load ptr addrspace(271), ptr addrspace(271) %62, align 16, !dbg !3819
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !3821
  %68 = tail call i32 @EftEmit_HasWidth2(ptr noundef %67) #9, !dbg !3822
  %69 = icmp eq i32 %68, 0, !dbg !3823
  br i1 %69, label %76, label %70, !dbg !3824

70:                                               ; preds = %60
  %71 = tail call float @EftEmit_GetWidth2(ptr noundef %65) #9, !dbg !3825
  %72 = load float, ptr addrspace(271) %18, align 4, !dbg !3827
  %73 = fmul float %71, %72, !dbg !3828
  store float %73, ptr addrspace(271) %17, align 4, !dbg !3829
  %74 = load i32, ptr addrspace(271) %6, align 16, !dbg !3830
  %75 = or i32 %74, 512, !dbg !3831
  store i32 %75, ptr addrspace(271) %6, align 16, !dbg !3832
  br label %76, !dbg !3833

76:                                               ; preds = %70, %60
  %77 = load ptr addrspace(271), ptr addrspace(271) %62, align 16, !dbg !3834
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !3835
  %79 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %78) #9, !dbg !3836
  %80 = sitofp i32 %79 to float, !dbg !3837
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !3838
  store float %80, ptr addrspace(271) %81, align 4, !dbg !3839
  %82 = load i32, ptr addrspace(271) %7, align 4, !dbg !3840
  %83 = icmp eq i32 %82, 0, !dbg !3841
  br i1 %83, label %90, label %84, !dbg !3842

84:                                               ; preds = %76
  %85 = add i32 %82, -2, !dbg !3843
  %86 = icmp ult i32 %85, 14, !dbg !3844
  br i1 %86, label %87, label %90, !dbg !3845

87:                                               ; preds = %84
  %88 = shl nuw nsw i32 %82, 20, !dbg !3846
  %89 = add nsw i32 %88, -1048576, !dbg !3846
  br label %90, !dbg !3847

90:                                               ; preds = %87, %84, %76
  %91 = phi i32 [ 2048, %76 ], [ %89, %87 ], [ 4096, %84 ], !dbg !3848
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %91) #9, !dbg !3849
    #dbg_value(ptr %0, !3850, !DIExpression(), !3856)
  %92 = load ptr addrspace(271), ptr %5, align 4, !dbg !3858
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !3859
    #dbg_value(ptr %93, !3855, !DIExpression(), !3856)
  %94 = tail call i32 @Port_BloodReviewEnabled(i32 noundef 1) #9, !dbg !3860
  %95 = icmp eq i32 %94, 0, !dbg !3862
  br i1 %95, label %167, label %96, !dbg !3863

96:                                               ; preds = %90
    #dbg_value(ptr %0, !3355, !DIExpression(), !3864)
    #dbg_value(i32 0, !3360, !DIExpression(), !3864)
  %97 = ptrtoint ptr %0 to i64
  %98 = trunc i64 %97 to i32
  br label %117, !dbg !3866

99:                                               ; preds = %117
    #dbg_value(i64 %118, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3864)
  %100 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %118, !dbg !3867
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 112, !dbg !3867
  %102 = load i32, ptr %101, align 16, !dbg !3868
  %103 = icmp eq i32 %102, %98, !dbg !3869
    #dbg_value(i64 %118, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3864)
  br i1 %103, label %153, label %104, !dbg !3870

104:                                              ; preds = %99
    #dbg_value(i64 %118, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !3864)
  %105 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %118, !dbg !3867
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 224, !dbg !3867
  %107 = load i32, ptr %106, align 16, !dbg !3868
  %108 = icmp eq i32 %107, %98, !dbg !3871
    #dbg_value(i64 %118, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3864)
  br i1 %108, label %151, label %109, !dbg !3872

109:                                              ; preds = %104
    #dbg_value(i64 %118, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !3864)
  %110 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %118, !dbg !3867
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 336, !dbg !3867
  %112 = load i32, ptr %111, align 16, !dbg !3868
  %113 = icmp eq i32 %112, %98, !dbg !3873
    #dbg_value(i64 %118, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3864)
  br i1 %113, label %149, label %114, !dbg !3874

114:                                              ; preds = %109
  %115 = add nuw nsw i64 %118, 4, !dbg !3875
    #dbg_value(i64 %115, !3360, !DIExpression(), !3864)
  %116 = icmp eq i64 %115, 64, !dbg !3876
  br i1 %116, label %122, label %117, !dbg !3877, !llvm.loop !3878

117:                                              ; preds = %114, %96
  %118 = phi i64 [ 0, %96 ], [ %115, %114 ]
    #dbg_value(i64 %118, !3360, !DIExpression(), !3864)
  %119 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %118, !dbg !3867
  %120 = load i32, ptr %119, align 16, !dbg !3868
  %121 = icmp eq i32 %120, %98, !dbg !3881
    #dbg_value(i64 %118, !3360, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3864)
  br i1 %121, label %155, label %99, !dbg !3882

122:                                              ; preds = %114, %142
  %123 = phi i64 [ %143, %142 ], [ 0, %114 ]
    #dbg_value(i64 %123, !3853, !DIExpression(), !3856)
  %124 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %123, !dbg !3883
  %125 = load i32, ptr %124, align 16, !dbg !3887
  %126 = icmp eq i32 %125, 0, !dbg !3888
  br i1 %126, label %145, label %127, !dbg !3889

127:                                              ; preds = %122
  %128 = or disjoint i64 %123, 1, !dbg !3890
    #dbg_value(i64 %128, !3853, !DIExpression(), !3856)
  %129 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %128, !dbg !3883
  %130 = load i32, ptr %129, align 16, !dbg !3887
  %131 = icmp eq i32 %130, 0, !dbg !3888
  br i1 %131, label %145, label %132, !dbg !3891

132:                                              ; preds = %127
  %133 = or disjoint i64 %123, 2, !dbg !3892
    #dbg_value(i64 %133, !3853, !DIExpression(), !3856)
  %134 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %133, !dbg !3883
  %135 = load i32, ptr %134, align 16, !dbg !3887
  %136 = icmp eq i32 %135, 0, !dbg !3888
  br i1 %136, label %145, label %137, !dbg !3893

137:                                              ; preds = %132
  %138 = or disjoint i64 %123, 3, !dbg !3894
    #dbg_value(i64 %138, !3853, !DIExpression(), !3856)
  %139 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %138, !dbg !3883
  %140 = load i32, ptr %139, align 16, !dbg !3887
  %141 = icmp eq i32 %140, 0, !dbg !3888
  br i1 %141, label %145, label %142, !dbg !3895

142:                                              ; preds = %137
  %143 = add nuw nsw i64 %123, 4, !dbg !3896
    #dbg_value(i64 %143, !3853, !DIExpression(), !3856)
  %144 = icmp eq i64 %143, 64, !dbg !3897
  br i1 %144, label %167, label %122, !dbg !3898, !llvm.loop !3899

145:                                              ; preds = %137, %132, %127, %122
  %146 = phi i64 [ %123, %122 ], [ %128, %127 ], [ %133, %132 ], [ %138, %137 ]
  %147 = and i64 %146, 4294967295, !dbg !3902
  %148 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %147, !dbg !3903
    #dbg_value(ptr %148, !3854, !DIExpression(), !3856)
  br label %155, !dbg !3904

149:                                              ; preds = %109
  %150 = getelementptr inbounds nuw i8, ptr %110, i64 336
  br label %155, !dbg !3905

151:                                              ; preds = %104
  %152 = getelementptr inbounds nuw i8, ptr %105, i64 224
  br label %155, !dbg !3905

153:                                              ; preds = %99
  %154 = getelementptr inbounds nuw i8, ptr %100, i64 112
  br label %155, !dbg !3905

155:                                              ; preds = %149, %151, %153, %117, %145
  %156 = phi ptr [ %148, %145 ], [ %154, %153 ], [ %152, %151 ], [ %150, %149 ], [ %119, %117 ], !dbg !3856
    #dbg_value(ptr %156, !3854, !DIExpression(), !3856)
  %157 = tail call ptr @memset(ptr noundef nonnull %156, i32 noundef 0, i32 noundef 112) #9, !dbg !3905
  store i32 %98, ptr %156, align 16, !dbg !3906
  %158 = ptrtoint ptr %93 to i64, !dbg !3907
  %159 = trunc i64 %158 to i32, !dbg !3907
  %160 = getelementptr inbounds nuw i8, ptr %156, i64 4, !dbg !3908
  store i32 %159, ptr %160, align 4, !dbg !3909
  %161 = getelementptr inbounds nuw i8, ptr %93, i64 144, !dbg !3910
  %162 = load ptr addrspace(271), ptr %161, align 16, !dbg !3911
  %163 = ptrtoint ptr addrspace(271) %162 to i32, !dbg !3912
  %164 = getelementptr inbounds nuw i8, ptr %156, i64 8, !dbg !3913
  store i32 %163, ptr %164, align 8, !dbg !3914
  %165 = load i32, ptr @sBigBeamEpoch, align 4, !dbg !3915
  %166 = getelementptr inbounds nuw i8, ptr %156, i64 12, !dbg !3916
  store i32 %165, ptr %166, align 4, !dbg !3917
  br label %167, !dbg !3918

167:                                              ; preds = %142, %90, %155
  ret void, !dbg !3919
}

; Function Attrs: noimplicitfloat
declare !dbg !3920 dso_local float @BtlCharApi_GetUnkE5CRatio(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3923 dso_local float @BtlCharApi_GetUnkE60Ratio(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlast_Term(ptr noundef %0) local_unnamed_addr #0 !dbg !3924 {
    #dbg_value(ptr %0, !3926, !DIExpression(), !3929)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3930
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3931
    #dbg_value(ptr addrspace(271) %3, !3927, !DIExpression(), !3929)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !3932
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !3933
    #dbg_value(ptr addrspace(271) %5, !3928, !DIExpression(), !3929)
    #dbg_value(ptr %0, !3934, !DIExpression(), !3941)
    #dbg_value(ptr poison, !3939, !DIExpression(), !3941)
    #dbg_value(ptr %0, !3355, !DIExpression(), !3943)
    #dbg_value(i32 0, !3360, !DIExpression(), !3943)
  %6 = ptrtoint ptr %0 to i64
  %7 = trunc i64 %6 to i32
  br label %26, !dbg !3945

8:                                                ; preds = %26
    #dbg_value(i64 %27, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3943)
  %9 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %27, !dbg !3946
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 112, !dbg !3946
  %11 = load i32, ptr %10, align 16, !dbg !3947
  %12 = icmp eq i32 %11, %7, !dbg !3948
    #dbg_value(i64 %27, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3943)
  br i1 %12, label %35, label %13, !dbg !3949

13:                                               ; preds = %8
    #dbg_value(i64 %27, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !3943)
  %14 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %27, !dbg !3946
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 224, !dbg !3946
  %16 = load i32, ptr %15, align 16, !dbg !3947
  %17 = icmp eq i32 %16, %7, !dbg !3950
    #dbg_value(i64 %27, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3943)
  br i1 %17, label %33, label %18, !dbg !3951

18:                                               ; preds = %13
    #dbg_value(i64 %27, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !3943)
  %19 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %27, !dbg !3946
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 336, !dbg !3946
  %21 = load i32, ptr %20, align 16, !dbg !3947
  %22 = icmp eq i32 %21, %7, !dbg !3952
    #dbg_value(i64 %27, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3943)
  br i1 %22, label %31, label %23, !dbg !3953

23:                                               ; preds = %18
  %24 = add nuw nsw i64 %27, 4, !dbg !3954
    #dbg_value(i64 %24, !3360, !DIExpression(), !3943)
  %25 = icmp eq i64 %24, 64, !dbg !3955
  br i1 %25, label %48, label %26, !dbg !3956, !llvm.loop !3957

26:                                               ; preds = %23, %1
  %27 = phi i64 [ 0, %1 ], [ %24, %23 ]
    #dbg_value(i64 %27, !3360, !DIExpression(), !3943)
  %28 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %27, !dbg !3946
  %29 = load i32, ptr %28, align 16, !dbg !3947
  %30 = icmp eq i32 %29, %7, !dbg !3960
    #dbg_value(i64 %27, !3360, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3943)
  br i1 %30, label %37, label %8, !dbg !3961

31:                                               ; preds = %18
  %32 = getelementptr inbounds nuw i8, ptr %19, i64 336
  br label %37, !dbg !3962

33:                                               ; preds = %13
  %34 = getelementptr inbounds nuw i8, ptr %14, i64 224
  br label %37, !dbg !3962

35:                                               ; preds = %8
  %36 = getelementptr inbounds nuw i8, ptr %9, i64 112
  br label %37, !dbg !3962

37:                                               ; preds = %26, %35, %33, %31
  %38 = phi ptr [ %36, %35 ], [ %34, %33 ], [ %32, %31 ], [ %28, %26 ], !dbg !3946
    #dbg_value(ptr %38, !3940, !DIExpression(), !3941)
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 16, !dbg !3962
  %40 = load i32, ptr %39, align 16, !dbg !3962
  %41 = icmp eq i32 %40, 0, !dbg !3963
  br i1 %41, label %48, label %42, !dbg !3964

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw i8, ptr %38, i64 8, !dbg !3965
  %44 = load i32, ptr %43, align 8, !dbg !3965
  %45 = zext i32 %44 to i64, !dbg !3966
  %46 = inttoptr i64 %45 to ptr, !dbg !3966
  %47 = addrspacecast ptr %46 to ptr addrspace(271), !dbg !3967
  br label %48, !dbg !3968

48:                                               ; preds = %23, %37, %42
  %49 = phi ptr addrspace(271) [ %47, %42 ], [ %5, %37 ], [ %5, %23 ], !dbg !3969
    #dbg_value(ptr addrspace(271) %49, !3928, !DIExpression(), !3929)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !3970
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 16, !dbg !3970
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !3971
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !3972
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !3973
  tail call void @EftEmit_TermState(ptr noundef %52, ptr noundef %54) #9, !dbg !3974
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 36, !dbg !3975
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !3975
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !3977
  %58 = load i8, ptr addrspace(271) %57, align 4, !dbg !3977
  %59 = icmp eq i8 %58, 0, !dbg !3978
  br i1 %59, label %62, label %60, !dbg !3979

60:                                               ; preds = %48
  %61 = load i32, ptr addrspace(271) %49, align 4, !dbg !3980
  tail call void @EftShot_SetHeldFlagA8(i32 noundef %61) #9, !dbg !3982
  br label %62, !dbg !3983

62:                                               ; preds = %60, %48
  br label %81, !dbg !3984

63:                                               ; preds = %81
    #dbg_value(i64 %82, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3991)
  %64 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %82, !dbg !3992
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 112, !dbg !3992
  %66 = load i32, ptr %65, align 16, !dbg !3993
  %67 = icmp eq i32 %66, %7, !dbg !3994
    #dbg_value(i64 %82, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3991)
  br i1 %67, label %90, label %68, !dbg !3995

68:                                               ; preds = %63
    #dbg_value(i64 %82, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !3991)
  %69 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %82, !dbg !3992
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 224, !dbg !3992
  %71 = load i32, ptr %70, align 16, !dbg !3993
  %72 = icmp eq i32 %71, %7, !dbg !3996
    #dbg_value(i64 %82, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3991)
  br i1 %72, label %88, label %73, !dbg !3997

73:                                               ; preds = %68
    #dbg_value(i64 %82, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !3991)
  %74 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %82, !dbg !3992
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 336, !dbg !3992
  %76 = load i32, ptr %75, align 16, !dbg !3993
  %77 = icmp eq i32 %76, %7, !dbg !3998
    #dbg_value(i64 %82, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !3991)
  br i1 %77, label %86, label %78, !dbg !3999

78:                                               ; preds = %73
  %79 = add nuw nsw i64 %82, 4, !dbg !4000
    #dbg_value(i64 %79, !3360, !DIExpression(), !3991)
  %80 = icmp eq i64 %79, 64, !dbg !4001
  br i1 %80, label %94, label %81, !dbg !4002, !llvm.loop !4003

81:                                               ; preds = %78, %62
  %82 = phi i64 [ 0, %62 ], [ %79, %78 ]
    #dbg_value(i64 %82, !3360, !DIExpression(), !3991)
  %83 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %82, !dbg !3992
  %84 = load i32, ptr %83, align 16, !dbg !3993
  %85 = icmp eq i32 %84, %7, !dbg !4005
    #dbg_value(i64 %82, !3360, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3991)
  br i1 %85, label %92, label %63, !dbg !4006

86:                                               ; preds = %73
  %87 = getelementptr inbounds nuw i8, ptr %74, i64 336
  br label %92, !dbg !4007

88:                                               ; preds = %68
  %89 = getelementptr inbounds nuw i8, ptr %69, i64 224
  br label %92, !dbg !4007

90:                                               ; preds = %63
  %91 = getelementptr inbounds nuw i8, ptr %64, i64 112
  br label %92, !dbg !4007

92:                                               ; preds = %81, %90, %88, %86
  %93 = phi ptr [ %91, %90 ], [ %89, %88 ], [ %87, %86 ], [ %83, %81 ], !dbg !3992
    #dbg_value(ptr %93, !3989, !DIExpression(), !4009)
  store i32 0, ptr %93, align 16, !dbg !4007
  br label %94, !dbg !4010

94:                                               ; preds = %78, %92
  ret void, !dbg !4011
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlast_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !4012 {
  %2 = alloca %struct.EftJVec, align 16, !DIAssignID !4025
    #dbg_assign(i1 poison, !4015, !DIExpression(), !4025, ptr %2, !DIExpression(), !4026)
    #dbg_value(ptr %0, !4014, !DIExpression(), !4026)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !4027
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4028
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4029
    #dbg_value(ptr addrspace(271) %4, !4016, !DIExpression(), !4026)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !4030
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !4031
    #dbg_value(ptr addrspace(271) %6, !4017, !DIExpression(), !4026)
    #dbg_value(i32 0, !4018, !DIExpression(), !4026)
    #dbg_value(ptr %0, !4032, !DIExpression(), !4043)
    #dbg_value(ptr %0, !3355, !DIExpression(), !4046)
    #dbg_value(i32 0, !3360, !DIExpression(), !4046)
  %7 = ptrtoint ptr %0 to i64
  %8 = trunc i64 %7 to i32
  br label %27, !dbg !4048

9:                                                ; preds = %27
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !4046)
  %10 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !4049
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 112, !dbg !4049
  %12 = load i32, ptr %11, align 16, !dbg !4050
  %13 = icmp eq i32 %12, %8, !dbg !4051
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !4046)
  br i1 %13, label %36, label %14, !dbg !4052

14:                                               ; preds = %9
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !4046)
  %15 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !4049
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 224, !dbg !4049
  %17 = load i32, ptr %16, align 16, !dbg !4050
  %18 = icmp eq i32 %17, %8, !dbg !4053
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !4046)
  br i1 %18, label %34, label %19, !dbg !4054

19:                                               ; preds = %14
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !4046)
  %20 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !4049
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 336, !dbg !4049
  %22 = load i32, ptr %21, align 16, !dbg !4050
  %23 = icmp eq i32 %22, %8, !dbg !4055
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !4046)
  br i1 %23, label %32, label %24, !dbg !4056

24:                                               ; preds = %19
  %25 = add nuw nsw i64 %28, 4, !dbg !4057
    #dbg_value(i64 %25, !3360, !DIExpression(), !4046)
  %26 = icmp eq i64 %25, 64, !dbg !4058
  br i1 %26, label %139, label %27, !dbg !4059, !llvm.loop !4060

27:                                               ; preds = %24, %1
  %28 = phi i64 [ 0, %1 ], [ %25, %24 ]
    #dbg_value(i64 %28, !3360, !DIExpression(), !4046)
  %29 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !4049
  %30 = load i32, ptr %29, align 16, !dbg !4050
  %31 = icmp eq i32 %30, %8, !dbg !4063
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4046)
  br i1 %31, label %38, label %9, !dbg !4064

32:                                               ; preds = %19
  %33 = getelementptr inbounds nuw i8, ptr %20, i64 336
  br label %38, !dbg !4065

34:                                               ; preds = %14
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 224
  br label %38, !dbg !4065

36:                                               ; preds = %9
  %37 = getelementptr inbounds nuw i8, ptr %10, i64 112
  br label %38, !dbg !4065

38:                                               ; preds = %27, %36, %34, %32
  %39 = phi ptr [ %37, %36 ], [ %35, %34 ], [ %33, %32 ], [ %29, %27 ], !dbg !4049
    #dbg_value(ptr %39, !4037, !DIExpression(), !4043)
  %40 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4065
    #dbg_value(ptr %40, !4038, !DIExpression(), !4043)
  %41 = getelementptr inbounds nuw i8, ptr %39, i64 16, !dbg !4066
  %42 = load i32, ptr %41, align 16, !dbg !4066
  %43 = icmp eq i32 %42, 0, !dbg !4068
  br i1 %43, label %139, label %44, !dbg !4069

44:                                               ; preds = %38
  %45 = getelementptr inbounds nuw i8, ptr %39, i64 12, !dbg !4070
  %46 = load i32, ptr %45, align 4, !dbg !4070
  %47 = load i32, ptr @sBigBeamEpoch, align 4, !dbg !4072
  %48 = icmp eq i32 %46, %47, !dbg !4073
  br i1 %48, label %50, label %49, !dbg !4074

49:                                               ; preds = %44
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !4075
  br label %442, !dbg !4077

50:                                               ; preds = %44
  %51 = getelementptr inbounds nuw i8, ptr %40, i64 144, !dbg !4078
  %52 = load ptr addrspace(271), ptr %51, align 16, !dbg !4078
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !4080
  %54 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %53) #9, !dbg !4081
  %55 = icmp eq i32 %54, 0, !dbg !4082
  br i1 %55, label %56, label %442, !dbg !4083

56:                                               ; preds = %50
  %57 = getelementptr inbounds nuw i8, ptr %39, i64 8, !dbg !4084
  %58 = load i32, ptr %57, align 8, !dbg !4085
  %59 = zext i32 %58 to i64, !dbg !4086
  %60 = inttoptr i64 %59 to ptr, !dbg !4087
    #dbg_value(ptr %60, !4039, !DIExpression(), !4043)
  %61 = load i32, ptr %40, align 16, !dbg !4088
  %62 = and i32 %61, 1, !dbg !4090
  %63 = icmp eq i32 %62, 0, !dbg !4091
  br i1 %63, label %64, label %114, !dbg !4092

64:                                               ; preds = %56
  %65 = getelementptr inbounds nuw i8, ptr %40, i64 112, !dbg !4093
  %66 = getelementptr inbounds nuw i8, ptr %40, i64 96, !dbg !4095
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %65, ptr noundef nonnull align 16 dereferenceable(16) %66, i64 16, i1 false), !dbg !4096
  %67 = getelementptr inbounds nuw i8, ptr %39, i64 20, !dbg !4097
  %68 = load i32, ptr %67, align 4, !dbg !4097
  %69 = icmp eq i32 %68, 2, !dbg !4099
  br i1 %69, label %70, label %82, !dbg !4100

70:                                               ; preds = %64
  %71 = getelementptr inbounds nuw i8, ptr %40, i64 48, !dbg !4101
  %72 = load ptr addrspace(271), ptr %51, align 16, !dbg !4102
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !4103
  %74 = getelementptr inbounds nuw i8, ptr %40, i64 4, !dbg !4104
  %75 = load float, ptr %74, align 4, !dbg !4104
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 36, !dbg !4105
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !4105
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 56, !dbg !4106
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !4106
  %80 = fcmp ogt float %79, 0x3FA9999980000000, !dbg !4107
  %81 = select i1 %80, float %79, float 0x3FA9999980000000, !dbg !4108
  tail call void @EftAim_Home(ptr noundef nonnull %71, ptr noundef nonnull %66, ptr noundef nonnull %71, i32 noundef %73, float noundef %75, float noundef %81) #9, !dbg !4109
  br label %82, !dbg !4109

82:                                               ; preds = %70, %64
  %83 = getelementptr inbounds nuw i8, ptr %40, i64 48, !dbg !4110
  %84 = load float, ptr %83, align 16, !dbg !4111
  %85 = getelementptr inbounds nuw i8, ptr %40, i64 4, !dbg !4112
  %86 = load float, ptr %85, align 4, !dbg !4112
  %87 = fmul float %84, %86, !dbg !4113
  %88 = getelementptr inbounds nuw i8, ptr %40, i64 128, !dbg !4114
  store float %87, ptr %88, align 16, !dbg !4115
  %89 = getelementptr inbounds nuw i8, ptr %40, i64 52, !dbg !4116
  %90 = load float, ptr %89, align 4, !dbg !4116
  %91 = fmul float %86, %90, !dbg !4117
  %92 = getelementptr inbounds nuw i8, ptr %40, i64 132, !dbg !4118
  store float %91, ptr %92, align 4, !dbg !4119
  %93 = getelementptr inbounds nuw i8, ptr %40, i64 56, !dbg !4120
  %94 = load float, ptr %93, align 8, !dbg !4120
  %95 = fmul float %86, %94, !dbg !4121
  %96 = getelementptr inbounds nuw i8, ptr %40, i64 136, !dbg !4122
  store float %95, ptr %96, align 8, !dbg !4123
  %97 = load float, ptr %66, align 16, !dbg !4124
  %98 = fadd float %87, %97, !dbg !4125
  store float %98, ptr %66, align 16, !dbg !4126
  %99 = getelementptr inbounds nuw i8, ptr %40, i64 100, !dbg !4127
  %100 = load float, ptr %99, align 4, !dbg !4128
  %101 = fadd float %91, %100, !dbg !4129
  store float %101, ptr %99, align 4, !dbg !4130
  %102 = getelementptr inbounds nuw i8, ptr %40, i64 104, !dbg !4131
  %103 = load float, ptr %102, align 8, !dbg !4132
  %104 = fadd float %95, %103, !dbg !4133
  store float %104, ptr %102, align 8, !dbg !4134
  %105 = getelementptr inbounds nuw i8, ptr %39, i64 24, !dbg !4135
  %106 = load i32, ptr %105, align 8, !dbg !4137
  %107 = add nsw i32 %106, 1, !dbg !4138
  store i32 %107, ptr %105, align 8, !dbg !4139
  %108 = getelementptr inbounds nuw i8, ptr %39, i64 28, !dbg !4140
  %109 = load i32, ptr %108, align 4, !dbg !4140
  %110 = icmp slt i32 %107, %109, !dbg !4141
  br i1 %110, label %114, label %111, !dbg !4142

111:                                              ; preds = %82
  %112 = load i32, ptr %40, align 16, !dbg !4143
  %113 = or i32 %112, 1, !dbg !4144
  store i32 %113, ptr %40, align 16, !dbg !4145
  br label %114, !dbg !4146

114:                                              ; preds = %111, %82, %56
  %115 = getelementptr inbounds nuw i8, ptr %40, i64 864, !dbg !4147
  %116 = getelementptr inbounds nuw i8, ptr %40, i64 96, !dbg !4148
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %115, ptr noundef nonnull align 16 dereferenceable(16) %116, i64 16, i1 false), !dbg !4149
  %117 = getelementptr inbounds nuw i8, ptr %40, i64 880, !dbg !4150
  %118 = getelementptr inbounds nuw i8, ptr %40, i64 112, !dbg !4151
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %117, ptr noundef nonnull align 16 dereferenceable(16) %118, i64 16, i1 false), !dbg !4152
  %119 = load i32, ptr %60, align 4, !dbg !4153
  %120 = getelementptr inbounds nuw i8, ptr %40, i64 1456, !dbg !4154
  %121 = load ptr addrspace(271), ptr %120, align 16, !dbg !4154
  %122 = addrspacecast ptr addrspace(271) %121 to ptr, !dbg !4155
  tail call void @EftBlast_UpdateParts(i32 noundef %119, ptr noundef nonnull %0, ptr noundef %122, i32 noundef 0) #11, !dbg !4156
  %123 = load i32, ptr %40, align 16, !dbg !4157
  %124 = and i32 %123, 1, !dbg !4158
  %125 = icmp eq i32 %124, 0, !dbg !4159
  br i1 %125, label %138, label %126, !dbg !4160

126:                                              ; preds = %114
  %127 = getelementptr inbounds nuw i8, ptr %40, i64 28, !dbg !4161
  %128 = load float, ptr %127, align 4, !dbg !4161
  %129 = fcmp ule float %128, 0.000000e+00, !dbg !4162
  %130 = fcmp ugt float %128, 1.200000e+02
  %131 = or i1 %129, %130, !dbg !4163
  %132 = select i1 %131, float 3.000000e+01, float %128, !dbg !4163
    #dbg_value(float %132, !4040, !DIExpression(), !4164)
  %133 = getelementptr inbounds nuw i8, ptr %40, i64 24, !dbg !4165
  %134 = load float, ptr %133, align 8, !dbg !4167
  %135 = fadd float %134, 1.000000e+00, !dbg !4168
  store float %135, ptr %133, align 8, !dbg !4169
  %136 = fcmp ult float %135, %132, !dbg !4170
  br i1 %136, label %442, label %137, !dbg !4171

137:                                              ; preds = %126
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !4172
  br label %442, !dbg !4172

138:                                              ; preds = %114
  tail call void @EftBlast_AddHit(ptr noundef nonnull %0) #11, !dbg !4173
  br label %442

139:                                              ; preds = %24, %38
  %140 = load i32, ptr addrspace(271) %6, align 4, !dbg !4174
  %141 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %140) #9, !dbg !4176
  %142 = icmp eq i32 %141, 0, !dbg !4177
  br i1 %142, label %143, label %442, !dbg !4178

143:                                              ; preds = %139
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !4179
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !4179
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 4, !dbg !4181
  %147 = load i8, ptr addrspace(271) %146, align 4, !dbg !4181
  %148 = icmp eq i8 %147, 0, !dbg !4182
  br i1 %148, label %149, label %152, !dbg !4183

149:                                              ; preds = %143
  %150 = load i32, ptr addrspace(271) %6, align 4, !dbg !4184
  %151 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4186
  tail call void @EftShot_PlayFireSound(i32 noundef %150, ptr noundef %151) #9, !dbg !4187
  br label %152, !dbg !4188

152:                                              ; preds = %143, %149
  %153 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4189
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 864, !dbg !4190
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !4191
  tail call void @EftEmit_UpdateNodesReq(ptr noundef %153, ptr noundef %155) #9, !dbg !4192
  %156 = load i32, ptr addrspace(271) %4, align 16, !dbg !4193
  %157 = and i32 %156, 64, !dbg !4195
  %158 = icmp eq i32 %157, 0, !dbg !4196
  br i1 %158, label %159, label %189, !dbg !4197

159:                                              ; preds = %152
  %160 = load i32, ptr addrspace(271) %6, align 4, !dbg !4198
  %161 = tail call i32 @EftShot_TestBits(i32 noundef %160, i32 noundef 2) #9, !dbg !4201
  %162 = icmp eq i32 %161, 0, !dbg !4202
  br i1 %162, label %179, label %163, !dbg !4203

163:                                              ; preds = %159
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4204
  %165 = addrspacecast ptr addrspace(271) %164 to ptr, !dbg !4206
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 896, !dbg !4207
  %167 = addrspacecast ptr addrspace(271) %166 to ptr, !dbg !4208
  %168 = load i32, ptr addrspace(271) %6, align 4, !dbg !4209
  %169 = tail call i32 @EftAim_GetDir(ptr noundef %165, ptr noundef %167, i32 noundef %168) #9, !dbg !4210
  %170 = load i32, ptr addrspace(271) %4, align 16, !dbg !4211
  %171 = and i32 %170, 256, !dbg !4213
  %172 = icmp eq i32 %171, 0, !dbg !4214
  br i1 %172, label %175, label %173, !dbg !4215

173:                                              ; preds = %163
  %174 = load i32, ptr addrspace(271) %6, align 4, !dbg !4216
  call void @BtlCharApi_GetNodePos(i32 noundef %174, i32 noundef 48, ptr noundef nonnull %2) #9, !dbg !4218
  call void @Vec3_Sub(ptr noundef %165, ptr noundef %167, ptr noundef nonnull %2) #9, !dbg !4219
  call void @Vec3_Normalize(ptr noundef %165, ptr noundef %165) #9, !dbg !4220
  br label %175, !dbg !4221

175:                                              ; preds = %173, %163
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4222
  store i8 0, ptr %176, align 1, !dbg !4223
  %177 = load i32, ptr addrspace(271) %4, align 16, !dbg !4224
  %178 = or i32 %177, 64, !dbg !4225
  store i32 %178, ptr addrspace(271) %4, align 16, !dbg !4226
  br label %189, !dbg !4227

179:                                              ; preds = %159
  %180 = load i32, ptr addrspace(271) %6, align 4, !dbg !4228
  %181 = tail call i32 @EftShot_TestBits(i32 noundef %180, i32 noundef 4) #9, !dbg !4230
  %182 = icmp eq i32 %181, 0, !dbg !4231
  br i1 %182, label %183, label %185, !dbg !4232

183:                                              ; preds = %179
  %184 = load i32, ptr addrspace(271) %4, align 16, !dbg !4233
  br label %189, !dbg !4232

185:                                              ; preds = %179
  %186 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4234
  store i8 0, ptr %186, align 1, !dbg !4236
  %187 = load i32, ptr addrspace(271) %4, align 16, !dbg !4237
  %188 = or i32 %187, 64, !dbg !4238
  store i32 %188, ptr addrspace(271) %4, align 16, !dbg !4239
  br label %189, !dbg !4240

189:                                              ; preds = %183, %175, %185, %152
  %190 = phi i32 [ %184, %183 ], [ %178, %175 ], [ %188, %185 ], [ %156, %152 ], !dbg !4233
  %191 = and i32 %190, 64, !dbg !4241
  %192 = icmp eq i32 %191, 0, !dbg !4242
  br i1 %192, label %344, label %193, !dbg !4243

193:                                              ; preds = %189
  %194 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4244
  %195 = load i8, ptr %194, align 1, !dbg !4245
  switch i8 %195, label %344 [
    i8 0, label %196
    i8 1, label %263
    i8 2, label %264
    i8 3, label %333
  ], !dbg !4246

196:                                              ; preds = %193
  %197 = and i32 %190, 2048, !dbg !4247
  %198 = icmp eq i32 %197, 0, !dbg !4248
  br i1 %198, label %199, label %214, !dbg !4249

199:                                              ; preds = %196
  %200 = load i32, ptr addrspace(271) %6, align 4, !dbg !4250
  %201 = call float @BtlCharApi_GetUnkE44(i32 noundef %200) #9, !dbg !4251
    #dbg_value(float %201, !4019, !DIExpression(), !4252)
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !4253
  store float %201, ptr addrspace(271) %202, align 4, !dbg !4254
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !4255
  %204 = load float, ptr addrspace(271) %203, align 8, !dbg !4255
  %205 = fmul float %201, 5.000000e-01, !dbg !4256
  %206 = fadd float %205, 1.000000e+00, !dbg !4257
  %207 = fmul float %204, %206, !dbg !4258
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !4259
  store float %207, ptr addrspace(271) %208, align 4, !dbg !4260
  %209 = fmul float %201, 0.000000e+00, !dbg !4261
  %210 = fadd float %209, 1.000000e+00, !dbg !4262
  %211 = fmul float %204, %210, !dbg !4263
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !4264
  store float %211, ptr addrspace(271) %212, align 16, !dbg !4265
  %213 = load i32, ptr addrspace(271) %4, align 16, !dbg !4266
  br label %214, !dbg !4268

214:                                              ; preds = %199, %196
  %215 = phi i32 [ %213, %199 ], [ %190, %196 ], !dbg !4266
  %216 = and i32 %215, 256, !dbg !4269
  %217 = icmp eq i32 %216, 0, !dbg !4270
  br i1 %217, label %224, label %218, !dbg !4271

218:                                              ; preds = %214
  %219 = load i32, ptr addrspace(271) %6, align 4, !dbg !4272
  call void @BtlCharApi_GetNodePos(i32 noundef %219, i32 noundef 48, ptr noundef nonnull %2) #9, !dbg !4274
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4275
  %221 = addrspacecast ptr addrspace(271) %220 to ptr, !dbg !4276
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 896, !dbg !4277
  %223 = addrspacecast ptr addrspace(271) %222 to ptr, !dbg !4278
  call void @Vec3_Sub(ptr noundef %221, ptr noundef %223, ptr noundef nonnull %2) #9, !dbg !4279
  call void @Vec3_Normalize(ptr noundef %221, ptr noundef %221) #9, !dbg !4280
  br label %224, !dbg !4281

224:                                              ; preds = %218, %214
  %225 = load i32, ptr addrspace(271) %6, align 4, !dbg !4282
  %226 = call i32 @EftShot_TestBits(i32 noundef %225, i32 noundef 4) #9, !dbg !4284
  %227 = icmp eq i32 %226, 0, !dbg !4285
  br i1 %227, label %344, label %228, !dbg !4286

228:                                              ; preds = %224
  %229 = load i32, ptr addrspace(271) %4, align 16, !dbg !4287
  %230 = or i32 %229, 16, !dbg !4289
  store i32 %230, ptr addrspace(271) %4, align 16, !dbg !4290
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !4291
  %232 = addrspacecast ptr addrspace(271) %231 to ptr, !dbg !4292
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 960, !dbg !4293
  %234 = addrspacecast ptr addrspace(271) %233 to ptr, !dbg !4294
  call void @Vec4_Copy(ptr noundef %232, ptr noundef %234) #9, !dbg !4295
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4296
  %236 = addrspacecast ptr addrspace(271) %235 to ptr, !dbg !4297
  call void @Vec4_Copy(ptr noundef %236, ptr noundef %232) #9, !dbg !4298
  %237 = load i32, ptr addrspace(271) %6, align 4, !dbg !4299
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !4300
  %239 = addrspacecast ptr addrspace(271) %238 to ptr, !dbg !4301
  call void @BtlCharApi_GetNodePos(i32 noundef %237, i32 noundef 17, ptr noundef %239) #9, !dbg !4302
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4303
  %241 = addrspacecast ptr addrspace(271) %240 to ptr, !dbg !4304
  %242 = load i32, ptr addrspace(271) %6, align 4, !dbg !4305
  call void @EftAim_GetDirKeep(ptr noundef %153, ptr noundef %241, ptr noundef %236, i32 noundef %242) #9, !dbg !4306
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4307
  %244 = addrspacecast ptr addrspace(271) %243 to ptr, !dbg !4308
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !4309
  %246 = load float, ptr addrspace(271) %245, align 4, !dbg !4309
  call void @Vec3_Scale(ptr noundef %244, ptr noundef %241, float noundef %246) #9, !dbg !4310
  %247 = load i32, ptr addrspace(271) %4, align 16, !dbg !4311
  %248 = and i32 %247, 4096, !dbg !4313
  %249 = icmp eq i32 %248, 0, !dbg !4314
  br i1 %249, label %262, label %250, !dbg !4315

250:                                              ; preds = %228
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !4316
  %252 = load float, ptr addrspace(271) %251, align 4, !dbg !4316
  %253 = fcmp ogt float %252, 0.000000e+00, !dbg !4319
  br i1 %253, label %254, label %262, !dbg !4320

254:                                              ; preds = %250
  %255 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !4321
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 48, !dbg !4323
  %257 = load float, ptr addrspace(271) %256, align 4, !dbg !4323
  %258 = fmul float %252, 0x3FD3333320000000, !dbg !4324
  %259 = fmul float %258, 4.000000e+00, !dbg !4325
  %260 = fadd float %259, %257, !dbg !4326
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !4327
  store float %260, ptr addrspace(271) %261, align 8, !dbg !4328
  br label %262, !dbg !4329

262:                                              ; preds = %250, %254, %228
  store i8 1, ptr %194, align 1, !dbg !4330
  br label %344, !dbg !4331

263:                                              ; preds = %193
    #dbg_value(i32 1, !4018, !DIExpression(), !4026)
  br label %344, !dbg !4332

264:                                              ; preds = %193
  %265 = and i32 %190, 4096, !dbg !4333
  %266 = icmp eq i32 %265, 0, !dbg !4335
  br i1 %266, label %281, label %267, !dbg !4336

267:                                              ; preds = %264
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !4337
  %269 = load float, ptr addrspace(271) %268, align 4, !dbg !4337
  %270 = fcmp ogt float %269, 0.000000e+00, !dbg !4338
  br i1 %270, label %271, label %281, !dbg !4339

271:                                              ; preds = %267
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !4340
  %273 = load float, ptr addrspace(271) %272, align 4, !dbg !4340
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !4341
  %275 = load float, ptr addrspace(271) %274, align 8, !dbg !4341
  %276 = fcmp olt float %273, %275, !dbg !4342
  br i1 %276, label %277, label %281, !dbg !4343

277:                                              ; preds = %271
  %278 = fadd float %273, 0x3FB9999980000000, !dbg !4344
  store float %278, ptr addrspace(271) %272, align 4, !dbg !4346
  %279 = fcmp ogt float %278, %275, !dbg !4347
  br i1 %279, label %280, label %281, !dbg !4349

280:                                              ; preds = %277
  store float %275, ptr addrspace(271) %272, align 4, !dbg !4350
  br label %281, !dbg !4352

281:                                              ; preds = %277, %280, %271, %267, %264
  %282 = and i32 %190, 32, !dbg !4353
  %283 = icmp eq i32 %282, 0, !dbg !4355
  br i1 %283, label %284, label %289, !dbg !4356

284:                                              ; preds = %281
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !4357
  %286 = addrspacecast ptr addrspace(271) %285 to ptr, !dbg !4359
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4360
  %288 = addrspacecast ptr addrspace(271) %287 to ptr, !dbg !4361
  call void @Vec4_Copy(ptr noundef %286, ptr noundef %288) #9, !dbg !4362
  br label %289, !dbg !4363

289:                                              ; preds = %284, %281
  %290 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !4364
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 36, !dbg !4366
  %292 = load ptr addrspace(271), ptr addrspace(271) %291, align 4, !dbg !4366
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 60, !dbg !4367
  %294 = load i32, ptr addrspace(271) %293, align 4, !dbg !4367
  %295 = and i32 %294, 2, !dbg !4368
  %296 = icmp eq i32 %295, 0, !dbg !4369
  br i1 %296, label %297, label %326, !dbg !4370

297:                                              ; preds = %289
  %298 = load i32, ptr addrspace(271) %4, align 16, !dbg !4371
  %299 = and i32 %298, 32, !dbg !4374
  %300 = icmp eq i32 %299, 0, !dbg !4375
  br i1 %300, label %301, label %322, !dbg !4376

301:                                              ; preds = %297
  %302 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !4377
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 56, !dbg !4380
  %304 = load float, ptr addrspace(271) %303, align 4, !dbg !4380
  %305 = fcmp ogt float %304, 0.000000e+00, !dbg !4381
  br i1 %305, label %306, label %317, !dbg !4382

306:                                              ; preds = %301
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4383
  %308 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !4385
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4386
  %310 = addrspacecast ptr addrspace(271) %309 to ptr, !dbg !4387
  %311 = load i32, ptr addrspace(271) %6, align 4, !dbg !4388
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !4389
  %313 = load float, ptr addrspace(271) %312, align 4, !dbg !4389
  call void @EftAim_Home(ptr noundef %308, ptr noundef %310, ptr noundef %308, i32 noundef %311, float noundef %313, float noundef %304) #9, !dbg !4390
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4391
  %315 = addrspacecast ptr addrspace(271) %314 to ptr, !dbg !4392
  %316 = load float, ptr addrspace(271) %312, align 4, !dbg !4393
  call void @Vec3_Scale(ptr noundef %315, ptr noundef %308, float noundef %316) #9, !dbg !4394
  br label %317, !dbg !4395

317:                                              ; preds = %301, %306
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4396
  %319 = addrspacecast ptr addrspace(271) %318 to ptr, !dbg !4397
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4398
  %321 = addrspacecast ptr addrspace(271) %320 to ptr, !dbg !4399
  call void @Vec3_Add(ptr noundef %319, ptr noundef %319, ptr noundef %321) #9, !dbg !4400
  br label %326, !dbg !4401

322:                                              ; preds = %297
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4402
  %324 = addrspacecast ptr addrspace(271) %323 to ptr, !dbg !4404
  %325 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4405
  call void @Vec3_Copy(ptr noundef %324, ptr noundef nonnull %325) #9, !dbg !4406
  br label %326

326:                                              ; preds = %317, %322, %289
  %327 = load i32, ptr addrspace(271) %6, align 4, !dbg !4407
  %328 = call i32 @EftShot_TestBits(i32 noundef %327, i32 noundef 8) #9, !dbg !4409
  %329 = icmp eq i32 %328, 0, !dbg !4410
  br i1 %329, label %344, label %330, !dbg !4411

330:                                              ; preds = %326
  %331 = load i32, ptr addrspace(271) %4, align 16, !dbg !4412
  %332 = or i32 %331, 9, !dbg !4414
  store i32 %332, ptr addrspace(271) %4, align 16, !dbg !4415
  store i8 3, ptr %194, align 1, !dbg !4416
  br label %344, !dbg !4417

333:                                              ; preds = %193
  %334 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !4418
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %334, i32 60, !dbg !4420
  %336 = load i32, ptr addrspace(271) %335, align 4, !dbg !4420
  %337 = and i32 %336, 32, !dbg !4421
  %338 = icmp eq i32 %337, 0, !dbg !4422
  br i1 %338, label %344, label %339, !dbg !4423

339:                                              ; preds = %333
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4424
  %341 = addrspacecast ptr addrspace(271) %340 to ptr, !dbg !4426
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4427
  %343 = addrspacecast ptr addrspace(271) %342 to ptr, !dbg !4428
  call void @Vec3_Add(ptr noundef %341, ptr noundef %341, ptr noundef %343) #9, !dbg !4429
  br label %344, !dbg !4430

344:                                              ; preds = %263, %193, %262, %224, %330, %326, %339, %333, %189
  %345 = phi i1 [ true, %193 ], [ true, %262 ], [ true, %224 ], [ false, %263 ], [ true, %330 ], [ true, %326 ], [ true, %339 ], [ true, %333 ], [ true, %189 ], !dbg !4026
    #dbg_value(i32 poison, !4018, !DIExpression(), !4026)
  %346 = load i32, ptr addrspace(271) %6, align 4, !dbg !4431
  %347 = call i32 @EftShot_TestBits(i32 noundef %346, i32 noundef 1024) #9, !dbg !4433
  %348 = icmp eq i32 %347, 0, !dbg !4434
  br i1 %348, label %356, label %349, !dbg !4435

349:                                              ; preds = %344
  %350 = load i32, ptr addrspace(271) %4, align 16, !dbg !4436
  %351 = lshr i32 %350, 1, !dbg !4439
  %352 = and i32 %351, 4, !dbg !4439
  %353 = xor i32 %352, 4, !dbg !4439
  %354 = or i32 %350, %353, !dbg !4439
  %355 = or i32 %354, 1, !dbg !4440
  store i32 %355, ptr addrspace(271) %4, align 16, !dbg !4441
  br label %356, !dbg !4442

356:                                              ; preds = %349, %344
  %357 = load i32, ptr addrspace(271) %6, align 4, !dbg !4443
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4446
  %359 = addrspacecast ptr addrspace(271) %358 to ptr, !dbg !4447
  %360 = call i32 @Port_StorySkyAim(i32 noundef %357, ptr noundef %359) #9, !dbg !4448
  %361 = icmp eq i32 %360, 0, !dbg !4449
  br i1 %361, label %367, label %362, !dbg !4450

362:                                              ; preds = %356
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4451
  %364 = addrspacecast ptr addrspace(271) %363 to ptr, !dbg !4452
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !4453
  %366 = load float, ptr addrspace(271) %365, align 4, !dbg !4453
  call void @Vec3_Scale(ptr noundef %364, ptr noundef %359, float noundef %366) #9, !dbg !4454
  br label %367, !dbg !4454

367:                                              ; preds = %362, %356
  %368 = load i32, ptr addrspace(271) %6, align 4, !dbg !4455
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4457
  %370 = addrspacecast ptr addrspace(271) %369 to ptr, !dbg !4458
  call void @Port_StoryBeamHead(i32 noundef %368, ptr noundef %370) #9, !dbg !4459
  %371 = load i32, ptr addrspace(271) %6, align 4, !dbg !4460
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1456, !dbg !4461
  %373 = load ptr addrspace(271), ptr addrspace(271) %372, align 16, !dbg !4461
  %374 = addrspacecast ptr addrspace(271) %373 to ptr, !dbg !4462
  call void @EftBlast_UpdateParts(i32 noundef %371, ptr noundef %0, ptr noundef %374, i32 noundef 0) #11, !dbg !4463
  %375 = load i32, ptr addrspace(271) %4, align 16, !dbg !4464
  %376 = and i32 %375, 528, !dbg !4466
  %377 = icmp eq i32 %376, 528, !dbg !4466
  br i1 %377, label %378, label %391, !dbg !4466

378:                                              ; preds = %367
  %379 = load ptr addrspace(271), ptr addrspace(271) %372, align 16, !dbg !4467
  %380 = addrspacecast ptr addrspace(271) %379 to ptr, !dbg !4471
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 148, !dbg !4472
  %382 = addrspacecast ptr addrspace(271) %381 to ptr, !dbg !4473
  call void @EftEmit_UpdateWidth2(ptr noundef %380, ptr noundef %382) #9, !dbg !4474
  %383 = call float @EftEmit_GetWidth2(ptr noundef %382) #9, !dbg !4475
  %384 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !4476
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %384, i32 48, !dbg !4477
  %386 = load float, ptr addrspace(271) %385, align 4, !dbg !4477
  %387 = fmul float %383, %386, !dbg !4478
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !4479
  store float %387, ptr addrspace(271) %388, align 4, !dbg !4480
  %389 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4481
  %390 = addrspacecast ptr addrspace(271) %389 to ptr, !dbg !4482
  call void @Vec3_Scale(ptr noundef %390, ptr noundef %359, float noundef %387) #9, !dbg !4483
  br label %391, !dbg !4484

391:                                              ; preds = %378, %367
  %392 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !4485
  %393 = getelementptr inbounds nuw i8, ptr addrspace(271) %392, i32 60, !dbg !4487
  %394 = load i32, ptr addrspace(271) %393, align 4, !dbg !4487
  %395 = and i32 %394, 512, !dbg !4488
  %396 = icmp eq i32 %395, 0, !dbg !4489
  br i1 %396, label %398, label %397, !dbg !4490

397:                                              ; preds = %391
  call void @EftBlast_UpdateBlur(ptr noundef %0) #11, !dbg !4491
  br label %398, !dbg !4493

398:                                              ; preds = %397, %391
  br i1 %345, label %403, label %399, !dbg !4494

399:                                              ; preds = %398
  %400 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4496
  %401 = load i8, ptr %400, align 1, !dbg !4498
  %402 = add i8 %401, 1, !dbg !4499
  store i8 %402, ptr %400, align 1, !dbg !4500
  br label %403, !dbg !4501

403:                                              ; preds = %399, %398
  %404 = load i32, ptr addrspace(271) %4, align 16, !dbg !4502
  %405 = and i32 %404, 1, !dbg !4504
  %406 = icmp eq i32 %405, 0, !dbg !4505
  br i1 %406, label %407, label %410, !dbg !4506

407:                                              ; preds = %403
  %408 = and i32 %404, 2, !dbg !4507
  %409 = icmp eq i32 %408, 0, !dbg !4509
  br i1 %409, label %428, label %416, !dbg !4510

410:                                              ; preds = %403
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !4511
  %412 = load float, ptr addrspace(271) %411, align 8, !dbg !4513
  %413 = fadd float %412, 1.000000e+00, !dbg !4514
  store float %413, ptr addrspace(271) %411, align 8, !dbg !4515
  %414 = and i32 %404, 2, !dbg !4507
  %415 = icmp eq i32 %414, 0, !dbg !4516
  br i1 %415, label %417, label %416, !dbg !4517

416:                                              ; preds = %410, %407
  call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !4518
  br label %442, !dbg !4520

417:                                              ; preds = %410
  %418 = and i32 %404, 4, !dbg !4521
  %419 = icmp eq i32 %418, 0, !dbg !4525
  br i1 %419, label %422, label %420, !dbg !4526

420:                                              ; preds = %417
  %421 = or disjoint i32 %404, 2, !dbg !4527
  store i32 %421, ptr addrspace(271) %4, align 16, !dbg !4529
  br label %442, !dbg !4530

422:                                              ; preds = %417
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !4531
  %424 = load float, ptr addrspace(271) %423, align 4, !dbg !4531
  %425 = fcmp ult float %413, %424, !dbg !4533
  br i1 %425, label %442, label %426, !dbg !4534

426:                                              ; preds = %422
  %427 = or disjoint i32 %404, 2, !dbg !4535
  store i32 %427, ptr addrspace(271) %4, align 16, !dbg !4537
  br label %442, !dbg !4538

428:                                              ; preds = %407
  %429 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !4539
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %429, i32 60, !dbg !4541
  %431 = load i32, ptr addrspace(271) %430, align 4, !dbg !4541
  %432 = and i32 %431, 1, !dbg !4542
  %433 = icmp eq i32 %432, 0, !dbg !4543
  %434 = and i32 %404, 16
  %435 = icmp eq i32 %434, 0
  %436 = or i1 %435, %433, !dbg !4544
  br i1 %436, label %442, label %437, !dbg !4544

437:                                              ; preds = %428
  %438 = load ptr addrspace(271), ptr addrspace(271) %372, align 16, !dbg !4545
  %439 = addrspacecast ptr addrspace(271) %438 to ptr, !dbg !4549
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 148, !dbg !4550
  %441 = addrspacecast ptr addrspace(271) %440 to ptr, !dbg !4551
  call void @EftEmit_UpdateTrailWidth(ptr noundef %439, ptr noundef %441) #9, !dbg !4552
  call void @EftBlast_AddHit(ptr noundef %0) #11, !dbg !4553
  br label %442, !dbg !4554

442:                                              ; preds = %137, %126, %50, %138, %49, %416, %428, %437, %420, %426, %422, %139
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !4555
  ret void, !dbg !4556
}

; Function Attrs: noimplicitfloat
declare !dbg !4557 dso_local float @BtlCharApi_GetUnkE44(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4558 dso_local i32 @Port_StorySkyAim(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4562 dso_local void @Port_StoryBeamHead(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4566 dso_local void @EftEmit_UpdateWidth2(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlast_PostUpdate(ptr noundef %0) local_unnamed_addr #0 !dbg !4567 {
  %2 = alloca %struct.EftJVec, align 16, !DIAssignID !4573
    #dbg_assign(i1 poison, !4570, !DIExpression(), !4573, ptr %2, !DIExpression(), !4574)
    #dbg_value(ptr %0, !4569, !DIExpression(), !4574)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !4575
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4576
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4577
    #dbg_value(ptr addrspace(271) %4, !4571, !DIExpression(), !4574)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !4578
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !4579
    #dbg_value(ptr addrspace(271) %6, !4572, !DIExpression(), !4574)
    #dbg_value(ptr %0, !4580, !DIExpression(), !4585)
    #dbg_value(ptr %0, !3355, !DIExpression(), !4588)
    #dbg_value(i32 0, !3360, !DIExpression(), !4588)
  %7 = ptrtoint ptr %0 to i64
  %8 = trunc i64 %7 to i32
  br label %27, !dbg !4590

9:                                                ; preds = %27
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !4588)
  %10 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !4591
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 112, !dbg !4591
  %12 = load i32, ptr %11, align 16, !dbg !4592
  %13 = icmp eq i32 %12, %8, !dbg !4593
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !4588)
  br i1 %13, label %36, label %14, !dbg !4594

14:                                               ; preds = %9
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !4588)
  %15 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !4591
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 224, !dbg !4591
  %17 = load i32, ptr %16, align 16, !dbg !4592
  %18 = icmp eq i32 %17, %8, !dbg !4595
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !4588)
  br i1 %18, label %34, label %19, !dbg !4596

19:                                               ; preds = %14
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !4588)
  %20 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !4591
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 336, !dbg !4591
  %22 = load i32, ptr %21, align 16, !dbg !4592
  %23 = icmp eq i32 %22, %8, !dbg !4597
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !4588)
  br i1 %23, label %32, label %24, !dbg !4598

24:                                               ; preds = %19
  %25 = add nuw nsw i64 %28, 4, !dbg !4599
    #dbg_value(i64 %25, !3360, !DIExpression(), !4588)
  %26 = icmp eq i64 %25, 64, !dbg !4600
  br i1 %26, label %67, label %27, !dbg !4601, !llvm.loop !4602

27:                                               ; preds = %24, %1
  %28 = phi i64 [ 0, %1 ], [ %25, %24 ]
    #dbg_value(i64 %28, !3360, !DIExpression(), !4588)
  %29 = getelementptr inbounds nuw %struct.PortBigBeam, ptr @sBigBeam, i64 %28, !dbg !4591
  %30 = load i32, ptr %29, align 16, !dbg !4592
  %31 = icmp eq i32 %30, %8, !dbg !4605
    #dbg_value(i64 %28, !3360, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4588)
  br i1 %31, label %38, label %9, !dbg !4606

32:                                               ; preds = %19
  %33 = getelementptr inbounds nuw i8, ptr %20, i64 336
  br label %38, !dbg !4607

34:                                               ; preds = %14
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 224
  br label %38, !dbg !4607

36:                                               ; preds = %9
  %37 = getelementptr inbounds nuw i8, ptr %10, i64 112
  br label %38, !dbg !4607

38:                                               ; preds = %27, %36, %34, %32
  %39 = phi ptr [ %37, %36 ], [ %35, %34 ], [ %33, %32 ], [ %29, %27 ], !dbg !4591
    #dbg_value(ptr %39, !4583, !DIExpression(), !4585)
  %40 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4607
    #dbg_value(ptr %40, !4584, !DIExpression(), !4585)
  %41 = getelementptr inbounds nuw i8, ptr %39, i64 16, !dbg !4608
  %42 = load i32, ptr %41, align 16, !dbg !4608
  %43 = icmp eq i32 %42, 0, !dbg !4610
  br i1 %43, label %67, label %44, !dbg !4611

44:                                               ; preds = %38
  %45 = getelementptr inbounds nuw i8, ptr %40, i64 144, !dbg !4612
  %46 = load ptr addrspace(271), ptr %45, align 16, !dbg !4612
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !4614
  %48 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %47) #9, !dbg !4615
  %49 = icmp eq i32 %48, 0, !dbg !4616
  br i1 %49, label %50, label %130, !dbg !4617

50:                                               ; preds = %44
  %51 = getelementptr inbounds nuw i8, ptr %40, i64 1456, !dbg !4618
  %52 = load ptr addrspace(271), ptr %51, align 16, !dbg !4618
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !4620
  %54 = getelementptr inbounds nuw i8, ptr %40, i64 148, !dbg !4621
  tail call void @EftEmit_UpdateAlive(ptr noundef %53, ptr noundef nonnull %54) #9, !dbg !4622
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4623
  %56 = load i32, ptr %55, align 4, !dbg !4623
  %57 = and i32 %56, 1, !dbg !4625
  %58 = icmp eq i32 %57, 0, !dbg !4626
  br i1 %58, label %59, label %64, !dbg !4627

59:                                               ; preds = %50
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4628
  %61 = load i16, ptr %60, align 4, !dbg !4628
  %62 = and i16 %61, 4, !dbg !4629
  %63 = icmp eq i16 %62, 0, !dbg !4630
  br i1 %63, label %130, label %64, !dbg !4631

64:                                               ; preds = %59, %50
  %65 = load i32, ptr %40, align 16, !dbg !4632
  %66 = or i32 %65, 1, !dbg !4633
  store i32 %66, ptr %40, align 16, !dbg !4634
  br label %130, !dbg !4635

67:                                               ; preds = %24, %38
  %68 = load i32, ptr addrspace(271) %6, align 4, !dbg !4636
  %69 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %68) #9, !dbg !4638
  %70 = icmp eq i32 %69, 0, !dbg !4639
  br i1 %70, label %71, label %130, !dbg !4640

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1456, !dbg !4641
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 16, !dbg !4641
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !4642
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 148, !dbg !4643
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !4644
  tail call void @EftEmit_UpdateAlive(ptr noundef %74, ptr noundef %76) #9, !dbg !4645
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4646
  %78 = load i32, ptr %77, align 4, !dbg !4646
  %79 = and i32 %78, 1, !dbg !4648
  %80 = icmp eq i32 %79, 0, !dbg !4649
  br i1 %80, label %94, label %81, !dbg !4650

81:                                               ; preds = %71
  %82 = load ptr addrspace(271), ptr addrspace(271) %72, align 16, !dbg !4651
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !4653
  tail call void @EftEmit_MarkKind6(ptr noundef %83, ptr noundef %76) #9, !dbg !4654
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !4655
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !4655
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 60, !dbg !4657
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !4657
  %88 = and i32 %87, 65536, !dbg !4658
  %89 = icmp eq i32 %88, 0, !dbg !4659
  %90 = load i32, ptr addrspace(271) %4, align 16, !dbg !4660
  %91 = and i32 %90, -8209
  %92 = select i1 %89, i32 %90, i32 %91, !dbg !4661
  %93 = or i32 %92, 8192, !dbg !4662
  br label %100, !dbg !4663

94:                                               ; preds = %71
  %95 = and i32 %78, 4, !dbg !4664
  %96 = icmp eq i32 %95, 0, !dbg !4666
  br i1 %96, label %102, label %97, !dbg !4667

97:                                               ; preds = %94
  %98 = load i32, ptr addrspace(271) %4, align 16, !dbg !4668
  %99 = or i32 %98, 16384, !dbg !4670
  br label %100, !dbg !4671

100:                                              ; preds = %81, %97
  %101 = phi i32 [ %99, %97 ], [ %93, %81 ]
  store i32 %101, ptr addrspace(271) %4, align 16, !dbg !4672
  br label %102, !dbg !4673

102:                                              ; preds = %100, %94
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4673
  %104 = load i16, ptr %103, align 4, !dbg !4673
  %105 = and i16 %104, 1, !dbg !4675
  %106 = icmp eq i16 %105, 0, !dbg !4676
  br i1 %106, label %118, label %107, !dbg !4677

107:                                              ; preds = %102
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4678
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4680
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !4681
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef nonnull %108, ptr noundef %110) #9, !dbg !4682
  call void @Vec3_Copy(ptr noundef %110, ptr noundef nonnull %108) #9, !dbg !4683
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !4684
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !4685
  call void @Vec3_Add(ptr noundef %112, ptr noundef %112, ptr noundef nonnull %2) #9, !dbg !4686
  %113 = load i32, ptr addrspace(271) %4, align 16, !dbg !4687
  %114 = and i32 %113, 32, !dbg !4689
  %115 = icmp eq i32 %114, 0, !dbg !4690
  br i1 %115, label %116, label %123, !dbg !4691

116:                                              ; preds = %107
  %117 = or disjoint i32 %113, 32, !dbg !4692
  br label %121, !dbg !4694

118:                                              ; preds = %102
  %119 = load i32, ptr addrspace(271) %4, align 16, !dbg !4695
  %120 = and i32 %119, -33, !dbg !4697
  br label %121

121:                                              ; preds = %118, %116
  %122 = phi i32 [ %117, %116 ], [ %120, %118 ]
  store i32 %122, ptr addrspace(271) %4, align 16, !dbg !4698
  br label %123, !dbg !4699

123:                                              ; preds = %121, %107
  %124 = phi i32 [ %113, %107 ], [ %122, %121 ]
  %125 = load i16, ptr %103, align 4, !dbg !4699
  %126 = and i16 %125, 4, !dbg !4701
  %127 = icmp eq i16 %126, 0, !dbg !4702
  br i1 %127, label %130, label %128, !dbg !4703

128:                                              ; preds = %123
  %129 = or i32 %124, 1, !dbg !4704
  store i32 %129, ptr addrspace(271) %4, align 16, !dbg !4706
  br label %130, !dbg !4707

130:                                              ; preds = %64, %59, %44, %123, %128, %67
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !4708
  ret void, !dbg !4709
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlast_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !4710 {
    #dbg_value(ptr %0, !4712, !DIExpression(), !4714)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4715
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4716
    #dbg_value(ptr addrspace(271) %3, !4713, !DIExpression(), !4714)
  %4 = load i32, ptr addrspace(271) %3, align 16, !dbg !4717
  %5 = and i32 %4, 128, !dbg !4719
  %6 = icmp eq i32 %5, 0, !dbg !4720
  br i1 %6, label %7, label %14, !dbg !4721

7:                                                ; preds = %1
  %8 = or disjoint i32 %4, 128, !dbg !4722
  store i32 %8, ptr addrspace(271) %3, align 16, !dbg !4724
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !4725
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 16, !dbg !4725
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4726
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !4727
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4728
  tail call void @EftEmit_KillAll(ptr noundef %11, ptr noundef %13) #9, !dbg !4729
  br label %14, !dbg !4730

14:                                               ; preds = %7, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !4731
  ret void, !dbg !4732
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBlast_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !4733 {
    #dbg_value(ptr %0, !4735, !DIExpression(), !4736)
  ret void, !dbg !4737
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastMgr_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4738 {
    #dbg_value(ptr %0, !4740, !DIExpression(), !4743)
    #dbg_value(ptr %1, !4741, !DIExpression(), !4743)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4744
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4745
    #dbg_value(ptr addrspace(271) %4, !4742, !DIExpression(), !4743)
  tail call void @EftShot_Nop(i32 noundef 804) #9, !dbg !4746
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4747
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 804) #9, !dbg !4748
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !4749
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !4750
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !4751
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4751
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4752
  tail call void @EftEmit_LoadSet(ptr noundef %1, ptr noundef %8, i32 noundef 0, ptr noundef %11, i32 noundef 0, i32 noundef 4) #9, !dbg !4753
  tail call void @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 1472) #9, !dbg !4754
  ret void, !dbg !4755
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4756 {
    #dbg_value(ptr %0, !4758, !DIExpression(), !4759)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4760
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4760
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !4761
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4762
  tail call void @EftEmit_FreeSet(ptr noundef %5) #9, !dbg !4763
  ret void, !dbg !4764
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4765 {
    #dbg_value(ptr %0, !4767, !DIExpression(), !4768)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4769
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4769
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !4770
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4771
  tail call void @EftEmit_BeginFrame(ptr noundef %5) #9, !dbg !4772
  ret void, !dbg !4773
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBlastMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !4774 {
    #dbg_value(ptr %0, !4776, !DIExpression(), !4777)
  ret void, !dbg !4778
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_InitModel(ptr noundef %0) local_unnamed_addr #0 !dbg !4779 {
    #dbg_value(ptr %0, !4781, !DIExpression(), !4787)
  %2 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !4788
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4789
    #dbg_value(ptr addrspace(271) %3, !4782, !DIExpression(), !4787)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !4790
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4791
    #dbg_value(ptr addrspace(271) %5, !4783, !DIExpression(), !4787)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4792
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !4793
    #dbg_value(ptr addrspace(271) %7, !4784, !DIExpression(), !4787)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2240, !dbg !4794
    #dbg_value(ptr addrspace(271) %8, !4785, !DIExpression(), !4787)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 812, !dbg !4795
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !4796
  store ptr addrspace(271) %10, ptr addrspace(271) %8, align 4, !dbg !4797
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2244, !dbg !4798
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4799
  %13 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4800
  %14 = tail call i32 @EftObj_Create(ptr noundef %12, ptr noundef %13) #9, !dbg !4801
  %15 = trunc i32 %14 to i8, !dbg !4802
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2293, !dbg !4803
  store i8 %15, ptr addrspace(271) %16, align 1, !dbg !4804
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2294, !dbg !4805
  store i8 -1, ptr addrspace(271) %17, align 2, !dbg !4806
  %18 = shl i32 %14, 24, !dbg !4807
  %19 = ashr exact i32 %18, 24, !dbg !4807
  tail call void @EftObj_SetVisible(i32 noundef %19, i32 noundef 0) #9, !dbg !4808
  %20 = load i8, ptr addrspace(271) %16, align 1, !dbg !4809
  %21 = sext i8 %20 to i32, !dbg !4810
  tail call void @EftObj_Nop(i32 noundef %21, i32 noundef 0) #9, !dbg !4811
  ret void, !dbg !4812
}

; Function Attrs: noimplicitfloat
declare !dbg !4813 dso_local void @EftObj_Nop(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_SetModelPose(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !4814 {
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !4824
    #dbg_assign(i1 poison, !4821, !DIExpression(), !4824, ptr %4, !DIExpression(), !4825)
    #dbg_value(ptr %0, !4818, !DIExpression(), !4825)
    #dbg_value(ptr %1, !4819, !DIExpression(), !4825)
    #dbg_value(ptr %2, !4820, !DIExpression(), !4825)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !4826
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4827
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4828
    #dbg_value(ptr addrspace(271) %6, !4822, !DIExpression(), !4825)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #9, !dbg !4829
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1432, !dbg !4830
  %8 = load float, ptr addrspace(271) %7, align 8, !dbg !4830
  call void @Mtx_ScaleDiagUniform(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %8) #9, !dbg !4831
    #dbg_value(ptr addrspace(271) %6, !4823, !DIExpression(DW_OP_plus_uconst, 2240, DW_OP_stack_value), !4825)
  call void @Mtx_RotateZXY(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef %2) #9, !dbg !4832
  call void @Mtx_Translate(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef %1) #9, !dbg !4833
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2293, !dbg !4834
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !4834
  %11 = sext i8 %10 to i32, !dbg !4835
  call void @EftObj_SetMtx(i32 noundef %11, ptr noundef nonnull %4) #9, !dbg !4836
  %12 = load i8, ptr addrspace(271) %9, align 1, !dbg !4837
  %13 = sext i8 %12 to i32, !dbg !4838
  call void @EftObj_SetVisible(i32 noundef %13, i32 noundef 1) #9, !dbg !4839
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !4840
  ret void, !dbg !4841
}

; Function Attrs: noimplicitfloat
declare !dbg !4842 dso_local void @Mtx_RotateZXY(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_FreeModel(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4843 {
    #dbg_value(ptr %0, !4845, !DIExpression(), !4846)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4847
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4847
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2293, !dbg !4848
  %5 = load i8, ptr addrspace(271) %4, align 1, !dbg !4848
  %6 = sext i8 %5 to i32, !dbg !4849
  tail call void @EftObj_Destroy(i32 noundef %6) #9, !dbg !4850
  ret void, !dbg !4851
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_CalcDir(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4852 {
  %3 = alloca %struct.EftJVec, align 16, !DIAssignID !4863
    #dbg_assign(i1 poison, !4858, !DIExpression(), !4863, ptr %3, !DIExpression(), !4864)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !4865
    #dbg_assign(i1 poison, !4859, !DIExpression(), !4865, ptr %4, !DIExpression(), !4864)
    #dbg_value(ptr %0, !4856, !DIExpression(), !4864)
    #dbg_value(ptr %1, !4857, !DIExpression(), !4864)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !4866
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !4867
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4868
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4869
    #dbg_value(ptr addrspace(271) %6, !4860, !DIExpression(), !4864)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1504, !dbg !4870
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 16, !dbg !4871
    #dbg_value(ptr addrspace(271) %8, !4861, !DIExpression(), !4864)
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !4872
  %10 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %9) #9, !dbg !4873
    #dbg_value(i32 %10, !4862, !DIExpression(), !4864)
  %11 = load ptr addrspace(271), ptr addrspace(271) %6, align 16, !dbg !4874
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4875
  %13 = tail call i32 @EftEmit_GetHead25(ptr noundef %12) #9, !dbg !4876
  switch i32 %13, label %46 [
    i32 0, label %14
    i32 1, label %18
    i32 2, label %22
    i32 3, label %27
    i32 4, label %31
    i32 5, label %35
  ], !dbg !4877

14:                                               ; preds = %2
  call void @BtlCharApi_GetNodePos(i32 noundef %10, i32 noundef 3, ptr noundef nonnull %3) #9, !dbg !4878
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1456, !dbg !4880
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !4881
  call void @Vec3_Sub(ptr noundef %1, ptr noundef nonnull %3, ptr noundef %16) #9, !dbg !4882
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !4883
  store float 1.000000e+00, ptr %17, align 4, !dbg !4884
  call void @Vec3_Normalize(ptr noundef %1, ptr noundef %1) #9, !dbg !4885
  br label %46, !dbg !4886

18:                                               ; preds = %2
  %19 = load i32, ptr addrspace(271) %8, align 4, !dbg !4887
  tail call void @BtlCharApi_GetNodePos(i32 noundef %19, i32 noundef 46, ptr noundef %1) #9, !dbg !4888
  %20 = load i32, ptr addrspace(271) %8, align 4, !dbg !4889
  call void @BtlCharApi_GetNodePos(i32 noundef %20, i32 noundef 3, ptr noundef nonnull %3) #9, !dbg !4890
  call void @Vec3_Sub(ptr noundef %1, ptr noundef nonnull %3, ptr noundef %1) #9, !dbg !4891
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !4892
  store float 1.000000e+00, ptr %21, align 4, !dbg !4893
  call void @Vec3_Normalize(ptr noundef %1, ptr noundef %1) #9, !dbg !4894
  br label %46, !dbg !4895

22:                                               ; preds = %2
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1456, !dbg !4896
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !4897
  %25 = load i32, ptr addrspace(271) %8, align 4, !dbg !4898
  %26 = tail call i32 @EftAim_GetDir(ptr noundef %1, ptr noundef %24, i32 noundef %25) #9, !dbg !4899
  br label %46, !dbg !4900

27:                                               ; preds = %2
  %28 = load i32, ptr addrspace(271) %8, align 4, !dbg !4901
  tail call void @BtlCharApi_GetNodePos(i32 noundef %28, i32 noundef 34, ptr noundef %1) #9, !dbg !4902
  %29 = load i32, ptr addrspace(271) %8, align 4, !dbg !4903
  call void @BtlCharApi_GetNodePos(i32 noundef %29, i32 noundef 35, ptr noundef nonnull %3) #9, !dbg !4904
  call void @Vec3_Sub(ptr noundef %1, ptr noundef nonnull %3, ptr noundef %1) #9, !dbg !4905
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !4906
  store float 1.000000e+00, ptr %30, align 4, !dbg !4907
  call void @Vec3_Normalize(ptr noundef %1, ptr noundef %1) #9, !dbg !4908
  br label %46, !dbg !4909

31:                                               ; preds = %2
  %32 = load i32, ptr addrspace(271) %8, align 4, !dbg !4910
  tail call void @BtlCharApi_GetNodePos(i32 noundef %32, i32 noundef 20, ptr noundef %1) #9, !dbg !4911
  %33 = load i32, ptr addrspace(271) %8, align 4, !dbg !4912
  call void @BtlCharApi_GetNodePos(i32 noundef %33, i32 noundef 21, ptr noundef nonnull %3) #9, !dbg !4913
  call void @Vec3_Sub(ptr noundef %1, ptr noundef nonnull %3, ptr noundef %1) #9, !dbg !4914
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !4915
  store float 1.000000e+00, ptr %34, align 4, !dbg !4916
  call void @Vec3_Normalize(ptr noundef %1, ptr noundef %1) #9, !dbg !4917
  br label %46, !dbg !4918

35:                                               ; preds = %2
  %36 = load i32, ptr addrspace(271) %8, align 4, !dbg !4919
  call void @BtlCharApi_GetNodeMtx(i32 noundef %36, i32 noundef 54, ptr noundef nonnull %4) #9, !dbg !4920
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !4921
  %38 = load float, ptr %37, align 4, !dbg !4921
  %39 = fneg float %38, !dbg !4922
  %40 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !4923
  %41 = load float, ptr %40, align 4, !dbg !4923
  %42 = fneg float %41, !dbg !4924
  %43 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !4925
  %44 = load float, ptr %43, align 4, !dbg !4925
  %45 = fneg float %44, !dbg !4926
  call void @Vec4_Set(ptr noundef %1, float noundef %39, float noundef %42, float noundef %45, float noundef 1.000000e+00) #9, !dbg !4927
  call void @Vec3_Normalize(ptr noundef %1, ptr noundef %1) #9, !dbg !4928
  br label %46, !dbg !4929

46:                                               ; preds = %2, %35, %31, %27, %22, %18, %14
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1488, !dbg !4930
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !4931
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1428, !dbg !4932
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !4932
  call void @Vec3_Scale(ptr noundef %48, ptr noundef %1, float noundef %50) #9, !dbg !4933
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !4934
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !4934
  ret void, !dbg !4935
}

; Function Attrs: noimplicitfloat
declare !dbg !4936 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4937 dso_local i32 @EftEmit_GetHead25(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4938 dso_local void @BtlCharApi_GetNodeMtx(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4941 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftShotTech_AllocShot(ptr noundef %0) local_unnamed_addr #0 !dbg !4944 {
    #dbg_value(ptr %0, !4950, !DIExpression(), !4955)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1520, !dbg !4956
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4957
    #dbg_value(ptr addrspace(271) null, !4953, !DIExpression(), !4955)
    #dbg_value(ptr addrspace(271) %3, !4951, !DIExpression(), !4955)
    #dbg_value(i32 0, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !4958
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4958
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !4961
  br i1 %6, label %7, label %11, !dbg !4962

7:                                                ; preds = %71, %66, %61, %56, %51, %46, %41, %36, %31, %26, %21, %16, %11, %1
  %8 = phi ptr addrspace(271) [ %3, %1 ], [ %12, %11 ], [ %17, %16 ], [ %22, %21 ], [ %27, %26 ], [ %32, %31 ], [ %37, %36 ], [ %42, %41 ], [ %47, %46 ], [ %52, %51 ], [ %57, %56 ], [ %62, %61 ], [ %67, %66 ], [ %72, %71 ]
    #dbg_value(ptr addrspace(271) %8, !4953, !DIExpression(), !4955)
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4963
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 48) #9, !dbg !4965
  br label %76, !dbg !4966

11:                                               ; preds = %1
    #dbg_value(i32 1, !4954, !DIExpression(), !4955)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !4967
    #dbg_value(ptr addrspace(271) %12, !4951, !DIExpression(), !4955)
    #dbg_value(i32 1, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !4958
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !4958
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !4968
  br i1 %15, label %7, label %16, !dbg !4969

16:                                               ; preds = %11
    #dbg_value(i32 2, !4954, !DIExpression(), !4955)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !4970
    #dbg_value(ptr addrspace(271) %17, !4951, !DIExpression(), !4955)
    #dbg_value(i32 2, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !4958
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !4958
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !4971
  br i1 %20, label %7, label %21, !dbg !4972

21:                                               ; preds = %16
    #dbg_value(i32 3, !4954, !DIExpression(), !4955)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !4973
    #dbg_value(ptr addrspace(271) %22, !4951, !DIExpression(), !4955)
    #dbg_value(i32 3, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !4958
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !4958
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !4974
  br i1 %25, label %7, label %26, !dbg !4975

26:                                               ; preds = %21
    #dbg_value(i32 4, !4954, !DIExpression(), !4955)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !4976
    #dbg_value(ptr addrspace(271) %27, !4951, !DIExpression(), !4955)
    #dbg_value(i32 4, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !4958
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !4958
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !4977
  br i1 %30, label %7, label %31, !dbg !4978

31:                                               ; preds = %26
    #dbg_value(i32 5, !4954, !DIExpression(), !4955)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !4979
    #dbg_value(ptr addrspace(271) %32, !4951, !DIExpression(), !4955)
    #dbg_value(i32 5, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 272, !dbg !4958
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !4958
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !4980
  br i1 %35, label %7, label %36, !dbg !4981

36:                                               ; preds = %31
    #dbg_value(i32 6, !4954, !DIExpression(), !4955)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 288, !dbg !4982
    #dbg_value(ptr addrspace(271) %37, !4951, !DIExpression(), !4955)
    #dbg_value(i32 6, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !4958
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !4958
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !4983
  br i1 %40, label %7, label %41, !dbg !4984

41:                                               ; preds = %36
    #dbg_value(i32 7, !4954, !DIExpression(), !4955)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 336, !dbg !4985
    #dbg_value(ptr addrspace(271) %42, !4951, !DIExpression(), !4955)
    #dbg_value(i32 7, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 368, !dbg !4958
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !4958
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !4986
  br i1 %45, label %7, label %46, !dbg !4987

46:                                               ; preds = %41
    #dbg_value(i32 8, !4954, !DIExpression(), !4955)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 384, !dbg !4988
    #dbg_value(ptr addrspace(271) %47, !4951, !DIExpression(), !4955)
    #dbg_value(i32 8, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 416, !dbg !4958
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !4958
  %50 = icmp eq ptr addrspace(271) %49, null, !dbg !4989
  br i1 %50, label %7, label %51, !dbg !4990

51:                                               ; preds = %46
    #dbg_value(i32 9, !4954, !DIExpression(), !4955)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 432, !dbg !4991
    #dbg_value(ptr addrspace(271) %52, !4951, !DIExpression(), !4955)
    #dbg_value(i32 9, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 464, !dbg !4958
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !4958
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !4992
  br i1 %55, label %7, label %56, !dbg !4993

56:                                               ; preds = %51
    #dbg_value(i32 10, !4954, !DIExpression(), !4955)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 480, !dbg !4994
    #dbg_value(ptr addrspace(271) %57, !4951, !DIExpression(), !4955)
    #dbg_value(i32 10, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 512, !dbg !4958
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !4958
  %60 = icmp eq ptr addrspace(271) %59, null, !dbg !4995
  br i1 %60, label %7, label %61, !dbg !4996

61:                                               ; preds = %56
    #dbg_value(i32 11, !4954, !DIExpression(), !4955)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 528, !dbg !4997
    #dbg_value(ptr addrspace(271) %62, !4951, !DIExpression(), !4955)
    #dbg_value(i32 11, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 560, !dbg !4958
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !4958
  %65 = icmp eq ptr addrspace(271) %64, null, !dbg !4998
  br i1 %65, label %7, label %66, !dbg !4999

66:                                               ; preds = %61
    #dbg_value(i32 12, !4954, !DIExpression(), !4955)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 576, !dbg !5000
    #dbg_value(ptr addrspace(271) %67, !4951, !DIExpression(), !4955)
    #dbg_value(i32 12, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 608, !dbg !4958
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !4958
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !5001
  br i1 %70, label %7, label %71, !dbg !5002

71:                                               ; preds = %66
    #dbg_value(i32 13, !4954, !DIExpression(), !4955)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 624, !dbg !5003
    #dbg_value(ptr addrspace(271) %72, !4951, !DIExpression(), !4955)
    #dbg_value(i32 13, !4954, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4955)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 656, !dbg !4958
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !4958
  %75 = icmp eq ptr addrspace(271) %74, null, !dbg !5004
  br i1 %75, label %7, label %76, !dbg !5005

76:                                               ; preds = %71, %7
  %77 = phi ptr addrspace(271) [ %8, %7 ], [ null, %71 ], !dbg !4955
    #dbg_value(ptr addrspace(271) %77, !4953, !DIExpression(), !4955)
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !5006
  ret ptr %78, !dbg !5007
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_FireShots(i32 %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #0 !dbg !5008 {
  %8 = alloca %struct.EftJVec, align 16, !DIAssignID !5051
    #dbg_assign(i1 poison, !5019, !DIExpression(), !5051, ptr %8, !DIExpression(), !5052)
  %9 = alloca %struct.EftJShotArg, align 4, !DIAssignID !5053
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5053, ptr %9, !DIExpression(), !5052)
    #dbg_value(i32 poison, !5012, !DIExpression(), !5052)
    #dbg_value(ptr %1, !5013, !DIExpression(), !5052)
    #dbg_value(i32 %2, !5014, !DIExpression(), !5052)
    #dbg_value(i32 %3, !5015, !DIExpression(), !5052)
    #dbg_value(i32 %4, !5016, !DIExpression(), !5052)
    #dbg_value(float %5, !5017, !DIExpression(), !5052)
    #dbg_value(float %6, !5018, !DIExpression(), !5052)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !5054
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !5055
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !5056
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !5057
    #dbg_value(ptr addrspace(271) %11, !5036, !DIExpression(), !5052)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1504, !dbg !5058
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !5059
    #dbg_value(ptr addrspace(271) %13, !5037, !DIExpression(), !5052)
    #dbg_value(i32 1, !5038, !DIExpression(), !5052)
  %14 = icmp eq i32 %3, 1, !dbg !5060
  br i1 %14, label %15, label %22, !dbg !5062

15:                                               ; preds = %7
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 36, !dbg !5063
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !5063
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 68, !dbg !5065
  %19 = load i16, ptr addrspace(271) %18, align 4, !dbg !5066
    #dbg_value(i16 %19, !5038, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !5052)
  %20 = tail call i16 @llvm.smax.i16(i16 %19, i16 1), !dbg !5067
  %21 = zext nneg i16 %20 to i32, !dbg !5067
  br label %22, !dbg !5067

22:                                               ; preds = %15, %7
  %23 = phi i32 [ 1, %7 ], [ %21, %15 ], !dbg !5052
    #dbg_value(i32 %23, !5038, !DIExpression(), !5052)
    #dbg_value(i32 0, !5039, !DIExpression(), !5052)
  %24 = addrspacecast ptr addrspace(271) %11 to ptr
    #dbg_value(i32 0, !5039, !DIExpression(), !5052)
  %25 = icmp ne i32 %3, 4
  %26 = sext i32 %2 to i64
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 36
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 720
  %29 = addrspacecast ptr %8 to ptr addrspace(271)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1328
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2192
  %32 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %34 = getelementptr inbounds nuw i8, ptr %9, i64 12
  %35 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %36 = getelementptr inbounds nuw i8, ptr %9, i64 20
  %37 = getelementptr inbounds nuw i8, ptr %9, i64 24
  %38 = getelementptr inbounds nuw i8, ptr %9, i64 28
  %39 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %40 = getelementptr inbounds nuw i8, ptr %9, i64 36
  %41 = getelementptr inbounds nuw i8, ptr %9, i64 40
  %42 = getelementptr inbounds nuw i8, ptr %9, i64 44
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1392
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1376
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1408
  br label %46, !dbg !5069

46:                                               ; preds = %22, %88
  %47 = phi i32 [ 0, %22 ], [ %89, %88 ]
    #dbg_value(i32 %47, !5039, !DIExpression(), !5052)
  %48 = call ptr @EftShotTech_AllocShot(ptr noundef %24) #11, !dbg !5070
  %49 = addrspacecast ptr %48 to ptr addrspace(271), !dbg !5071
    #dbg_value(ptr addrspace(271) %49, !5040, !DIExpression(), !5072)
  %50 = icmp eq ptr addrspace(271) %49, null, !dbg !5073
  br i1 %50, label %88, label %51, !dbg !5074

51:                                               ; preds = %46
    #dbg_value(i32 0, !5043, !DIExpression(), !5075)
  %52 = load ptr addrspace(271), ptr addrspace(271) %11, align 16, !dbg !5076
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !5078
  %54 = call i8 @EftEmit_GetHead26(ptr noundef %53) #9, !dbg !5079
  %55 = and i8 %54, 1, !dbg !5080
  %56 = icmp eq i8 %55, 0, !dbg !5081
  %57 = or i1 %25, %56, !dbg !5082
    #dbg_value(i32 poison, !5043, !DIExpression(), !5075)
    #dbg_value(ptr %8, !5047, !DIExpression(), !5083)
  %58 = load i32, ptr addrspace(271) %13, align 4, !dbg !5084
  %59 = call i32 @EftShot_GetAttrKind(i32 noundef %58, i64 noundef %26) #9, !dbg !5085
    #dbg_value(i32 %59, !5049, !DIExpression(), !5083)
  %60 = load i32, ptr addrspace(271) %13, align 4, !dbg !5086
    #dbg_value(i32 %60, !5050, !DIExpression(), !5083)
  call void @BtlCharApi_GetNodePos(i32 noundef %60, i32 noundef %59, ptr noundef nonnull %8) #9, !dbg !5087
  %61 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !5088
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 9, !dbg !5089
  %63 = load i8, ptr addrspace(271) %62, align 1, !dbg !5090
  %64 = sext i8 %63 to i32, !dbg !5091
    #dbg_value(i32 %64, !5046, !DIExpression(), !5075)
  %65 = load ptr addrspace(271), ptr addrspace(271) %11, align 16, !dbg !5092
  %66 = load i32, ptr addrspace(271) %31, align 16, !dbg !5093
  store ptr addrspace(271) %13, ptr %9, align 4, !dbg !5094, !DIAssignID !5095
  store ptr addrspace(271) %65, ptr %32, align 4, !dbg !5094, !DIAssignID !5096
  store ptr addrspace(271) %28, ptr %33, align 4, !dbg !5094, !DIAssignID !5097
  store ptr addrspace(271) %29, ptr %34, align 4, !dbg !5094, !DIAssignID !5098
  store ptr addrspace(271) %30, ptr %35, align 4, !dbg !5094, !DIAssignID !5099
  store i32 %66, ptr %36, align 4, !dbg !5094, !DIAssignID !5100
  store i32 %64, ptr %37, align 4, !dbg !5094, !DIAssignID !5101
  store i32 %3, ptr %38, align 4, !dbg !5094, !DIAssignID !5102
  store i32 %4, ptr %39, align 4, !dbg !5094, !DIAssignID !5103
  store i32 0, ptr %40, align 4, !dbg !5094, !DIAssignID !5104
  store float %5, ptr %41, align 4, !dbg !5094, !DIAssignID !5105
  store float %6, ptr %42, align 4, !dbg !5094, !DIAssignID !5106
    #dbg_assign(ptr addrspace(271) %13, !5020, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5095, ptr %9, !DIExpression(), !5052)
    #dbg_assign(ptr addrspace(271) %65, !5020, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5096, ptr %32, !DIExpression(), !5052)
    #dbg_assign(ptr addrspace(271) %28, !5020, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5097, ptr %33, !DIExpression(), !5052)
    #dbg_assign(ptr addrspace(271) %29, !5020, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5098, ptr %34, !DIExpression(), !5052)
    #dbg_assign(ptr addrspace(271) %30, !5020, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !5099, ptr %35, !DIExpression(), !5052)
    #dbg_assign(i32 %66, !5020, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !5100, ptr %36, !DIExpression(), !5052)
    #dbg_assign(i32 %64, !5020, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5101, ptr %37, !DIExpression(), !5052)
    #dbg_assign(i32 %3, !5020, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !5102, ptr %38, !DIExpression(), !5052)
    #dbg_assign(i32 %4, !5020, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5103, ptr %39, !DIExpression(), !5052)
    #dbg_assign(i32 0, !5020, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5104, ptr %40, !DIExpression(), !5052)
    #dbg_assign(float %5, !5020, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5105, ptr %41, !DIExpression(), !5052)
    #dbg_assign(float %6, !5020, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !5106, ptr %42, !DIExpression(), !5052)
  br i1 %57, label %76, label %67, !dbg !5107

67:                                               ; preds = %51
  store ptr addrspace(271) %43, ptr %34, align 4, !dbg !5109, !DIAssignID !5111
    #dbg_assign(ptr addrspace(271) %43, !5020, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5111, ptr %34, !DIExpression(), !5052)
  store ptr addrspace(271) %44, ptr %35, align 4, !dbg !5112, !DIAssignID !5113
    #dbg_assign(ptr addrspace(271) %44, !5020, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !5113, ptr %35, !DIExpression(), !5052)
  %68 = call ptr @EftBlastObj_Create(ptr noundef nonnull %9) #9, !dbg !5114
  %69 = addrspacecast ptr %68 to ptr addrspace(271), !dbg !5115
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 32, !dbg !5116
  store ptr addrspace(271) %69, ptr addrspace(271) %70, align 4, !dbg !5117
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !5118
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !5119
  %73 = or i32 %72, 1, !dbg !5120
  store i32 %73, ptr addrspace(271) %71, align 4, !dbg !5121
  call void @EftBlastObj_SetNoHit(ptr noundef %68, i32 noundef 1) #9, !dbg !5122
  %74 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !5123
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !5126
  call void @EftBlastObj_SetFrozen(ptr noundef %75, i32 noundef 1) #9, !dbg !5127
  br label %83, !dbg !5128

76:                                               ; preds = %51
  %77 = call ptr @EftBlastObj_Create(ptr noundef nonnull %9) #9, !dbg !5129
  %78 = addrspacecast ptr %77 to ptr addrspace(271), !dbg !5130
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 32, !dbg !5116
  store ptr addrspace(271) %78, ptr addrspace(271) %79, align 4, !dbg !5131
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !5118
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !5119
  %82 = or i32 %81, 1, !dbg !5132
  store i32 %82, ptr addrspace(271) %80, align 4, !dbg !5133
  call void @EftBlastObj_SetNoHit(ptr noundef %77, i32 noundef 1) #9, !dbg !5122
  br label %83, !dbg !5134

83:                                               ; preds = %76, %67
  %84 = load i32, ptr addrspace(271) %45, align 16, !dbg !5135
  %85 = or i32 %84, 262144, !dbg !5136
  store i32 %85, ptr addrspace(271) %45, align 16, !dbg !5137
  %86 = load i32, ptr addrspace(271) %31, align 16, !dbg !5138
  %87 = add nsw i32 %86, 1, !dbg !5139
  store i32 %87, ptr addrspace(271) %31, align 16, !dbg !5140
  br label %88, !dbg !5141

88:                                               ; preds = %83, %46
  %89 = add nuw nsw i32 %47, 1, !dbg !5142
    #dbg_value(i32 %89, !5039, !DIExpression(), !5052)
  %90 = icmp eq i32 %89, %23, !dbg !5143
  br i1 %90, label %91, label %46, !dbg !5144, !llvm.loop !5145

91:                                               ; preds = %88
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !5148
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !5148
  ret void, !dbg !5149
}

; Function Attrs: noimplicitfloat
declare !dbg !5150 dso_local i8 @EftEmit_GetHead26(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5153 dso_local i32 @EftShot_GetAttrKind(i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5158 dso_local ptr @EftBlastObj_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5162 dso_local void @EftBlastObj_SetNoHit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5163 dso_local void @EftBlastObj_SetFrozen(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftShotTech_ReapShots(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !5164 {
    #dbg_value(ptr %0, !5168, !DIExpression(), !5175)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5176
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !5177
    #dbg_value(ptr addrspace(271) %3, !5169, !DIExpression(), !5175)
    #dbg_value(i32 0, !5170, !DIExpression(), !5175)
    #dbg_value(i32 0, !5171, !DIExpression(), !5175)
    #dbg_value(i32 0, !5170, !DIExpression(), !5175)
    #dbg_value(i32 0, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(), !5178)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1552, !dbg !5179
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !5179
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !5181
  %7 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %6) #9, !dbg !5182
  %8 = icmp eq i32 %7, 0, !dbg !5183
  br i1 %8, label %9, label %10, !dbg !5184

9:                                                ; preds = %1
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !5185
  br label %10

10:                                               ; preds = %1, %9
  %11 = phi i32 [ 0, %9 ], [ 1, %1 ], !dbg !5175
    #dbg_value(i32 %11, !5170, !DIExpression(), !5175)
    #dbg_value(i32 1, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !5178)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1600, !dbg !5179
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !5179
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !5181
  %15 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %14) #9, !dbg !5182
  %16 = icmp eq i32 %15, 0, !dbg !5187
  br i1 %16, label %17, label %18, !dbg !5188

17:                                               ; preds = %10
  store ptr addrspace(271) null, ptr addrspace(271) %12, align 4, !dbg !5189
  br label %18

18:                                               ; preds = %17, %10
  %19 = phi i32 [ %11, %17 ], [ 1, %10 ], !dbg !5175
    #dbg_value(i32 %19, !5170, !DIExpression(), !5175)
    #dbg_value(i32 2, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !5178)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1648, !dbg !5179
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !5179
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !5181
  %23 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %22) #9, !dbg !5182
  %24 = icmp eq i32 %23, 0, !dbg !5190
  br i1 %24, label %25, label %26, !dbg !5191

25:                                               ; preds = %18
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !5192
  br label %26

26:                                               ; preds = %25, %18
  %27 = phi i32 [ %19, %25 ], [ 1, %18 ], !dbg !5175
    #dbg_value(i32 %27, !5170, !DIExpression(), !5175)
    #dbg_value(i32 3, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !5178)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1696, !dbg !5179
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !5179
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !5181
  %31 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %30) #9, !dbg !5182
  %32 = icmp eq i32 %31, 0, !dbg !5193
  br i1 %32, label %33, label %34, !dbg !5194

33:                                               ; preds = %26
  store ptr addrspace(271) null, ptr addrspace(271) %28, align 4, !dbg !5195
  br label %34

34:                                               ; preds = %33, %26
  %35 = phi i32 [ %27, %33 ], [ 1, %26 ], !dbg !5175
    #dbg_value(i32 %35, !5170, !DIExpression(), !5175)
    #dbg_value(i32 4, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !5178)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1744, !dbg !5179
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !5179
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !5181
  %39 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %38) #9, !dbg !5182
  %40 = icmp eq i32 %39, 0, !dbg !5196
  br i1 %40, label %41, label %42, !dbg !5197

41:                                               ; preds = %34
  store ptr addrspace(271) null, ptr addrspace(271) %36, align 4, !dbg !5198
  br label %42

42:                                               ; preds = %41, %34
  %43 = phi i32 [ %35, %41 ], [ 1, %34 ], !dbg !5175
    #dbg_value(i32 %43, !5170, !DIExpression(), !5175)
    #dbg_value(i32 5, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 240, DW_OP_stack_value), !5178)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1792, !dbg !5179
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !5179
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !5181
  %47 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %46) #9, !dbg !5182
  %48 = icmp eq i32 %47, 0, !dbg !5199
  br i1 %48, label %49, label %50, !dbg !5200

49:                                               ; preds = %42
  store ptr addrspace(271) null, ptr addrspace(271) %44, align 4, !dbg !5201
  br label %50

50:                                               ; preds = %49, %42
  %51 = phi i32 [ %43, %49 ], [ 1, %42 ], !dbg !5175
    #dbg_value(i32 %51, !5170, !DIExpression(), !5175)
    #dbg_value(i32 6, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 288, DW_OP_stack_value), !5178)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1840, !dbg !5179
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !5179
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !5181
  %55 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %54) #9, !dbg !5182
  %56 = icmp eq i32 %55, 0, !dbg !5202
  br i1 %56, label %57, label %58, !dbg !5203

57:                                               ; preds = %50
  store ptr addrspace(271) null, ptr addrspace(271) %52, align 4, !dbg !5204
  br label %58

58:                                               ; preds = %57, %50
  %59 = phi i32 [ %51, %57 ], [ 1, %50 ], !dbg !5175
    #dbg_value(i32 %59, !5170, !DIExpression(), !5175)
    #dbg_value(i32 7, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 336, DW_OP_stack_value), !5178)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1888, !dbg !5179
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !5179
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !5181
  %63 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %62) #9, !dbg !5182
  %64 = icmp eq i32 %63, 0, !dbg !5205
  br i1 %64, label %65, label %66, !dbg !5206

65:                                               ; preds = %58
  store ptr addrspace(271) null, ptr addrspace(271) %60, align 4, !dbg !5207
  br label %66

66:                                               ; preds = %65, %58
  %67 = phi i32 [ %59, %65 ], [ 1, %58 ], !dbg !5175
    #dbg_value(i32 %67, !5170, !DIExpression(), !5175)
    #dbg_value(i32 8, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 384, DW_OP_stack_value), !5178)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1936, !dbg !5179
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !5179
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !5181
  %71 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %70) #9, !dbg !5182
  %72 = icmp eq i32 %71, 0, !dbg !5208
  br i1 %72, label %73, label %74, !dbg !5209

73:                                               ; preds = %66
  store ptr addrspace(271) null, ptr addrspace(271) %68, align 4, !dbg !5210
  br label %74

74:                                               ; preds = %73, %66
  %75 = phi i32 [ %67, %73 ], [ 1, %66 ], !dbg !5175
    #dbg_value(i32 %75, !5170, !DIExpression(), !5175)
    #dbg_value(i32 9, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 432, DW_OP_stack_value), !5178)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1984, !dbg !5179
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !5179
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !5181
  %79 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %78) #9, !dbg !5182
  %80 = icmp eq i32 %79, 0, !dbg !5211
  br i1 %80, label %81, label %82, !dbg !5212

81:                                               ; preds = %74
  store ptr addrspace(271) null, ptr addrspace(271) %76, align 4, !dbg !5213
  br label %82

82:                                               ; preds = %81, %74
  %83 = phi i32 [ %75, %81 ], [ 1, %74 ], !dbg !5175
    #dbg_value(i32 %83, !5170, !DIExpression(), !5175)
    #dbg_value(i32 10, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 480, DW_OP_stack_value), !5178)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2032, !dbg !5179
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !5179
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !5181
  %87 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %86) #9, !dbg !5182
  %88 = icmp eq i32 %87, 0, !dbg !5214
  br i1 %88, label %89, label %90, !dbg !5215

89:                                               ; preds = %82
  store ptr addrspace(271) null, ptr addrspace(271) %84, align 4, !dbg !5216
  br label %90

90:                                               ; preds = %89, %82
  %91 = phi i32 [ %83, %89 ], [ 1, %82 ], !dbg !5175
    #dbg_value(i32 %91, !5170, !DIExpression(), !5175)
    #dbg_value(i32 11, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 528, DW_OP_stack_value), !5178)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2080, !dbg !5179
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !5179
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !5181
  %95 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %94) #9, !dbg !5182
  %96 = icmp eq i32 %95, 0, !dbg !5217
  br i1 %96, label %97, label %98, !dbg !5218

97:                                               ; preds = %90
  store ptr addrspace(271) null, ptr addrspace(271) %92, align 4, !dbg !5219
  br label %98

98:                                               ; preds = %97, %90
  %99 = phi i32 [ %91, %97 ], [ 1, %90 ], !dbg !5175
    #dbg_value(i32 %99, !5170, !DIExpression(), !5175)
    #dbg_value(i32 12, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 576, DW_OP_stack_value), !5178)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2128, !dbg !5179
  %101 = load ptr addrspace(271), ptr addrspace(271) %100, align 4, !dbg !5179
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !5181
  %103 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %102) #9, !dbg !5182
  %104 = icmp eq i32 %103, 0, !dbg !5220
  br i1 %104, label %105, label %106, !dbg !5221

105:                                              ; preds = %98
  store ptr addrspace(271) null, ptr addrspace(271) %100, align 4, !dbg !5222
  br label %106

106:                                              ; preds = %105, %98
  %107 = phi i32 [ %99, %105 ], [ 1, %98 ], !dbg !5175
    #dbg_value(i32 %107, !5170, !DIExpression(), !5175)
    #dbg_value(i32 13, !5171, !DIExpression(), !5175)
    #dbg_value(ptr addrspace(271) %3, !5172, !DIExpression(DW_OP_plus_uconst, 624, DW_OP_stack_value), !5178)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2176, !dbg !5179
  %109 = load ptr addrspace(271), ptr addrspace(271) %108, align 4, !dbg !5179
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !5181
  %111 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %110) #9, !dbg !5182
  %112 = icmp eq i32 %111, 0, !dbg !5223
  br i1 %112, label %113, label %114, !dbg !5224

113:                                              ; preds = %106
  store ptr addrspace(271) null, ptr addrspace(271) %108, align 4, !dbg !5225
  br label %114

114:                                              ; preds = %113, %106
  %115 = phi i32 [ %107, %113 ], [ 1, %106 ], !dbg !5175
    #dbg_value(i32 %115, !5170, !DIExpression(), !5175)
    #dbg_value(i32 14, !5171, !DIExpression(), !5175)
  ret i32 %115, !dbg !5226
}

; Function Attrs: noimplicitfloat
declare !dbg !5227 dso_local i32 @EftBlastObj_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftShotTech_UpdateShots(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !5228 {
    #dbg_value(i32 %0, !5230, !DIExpression(), !5243)
    #dbg_value(ptr %1, !5231, !DIExpression(), !5243)
    #dbg_value(i32 -1, !5232, !DIExpression(), !5243)
    #dbg_value(i32 0, !5234, !DIExpression(), !5243)
    #dbg_value(i32 0, !5235, !DIExpression(), !5243)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !5244
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !5245
    #dbg_value(ptr addrspace(271) %4, !5233, !DIExpression(), !5243)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !5246
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !5246
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !5247
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !5248
    #dbg_value(ptr addrspace(271) %8, !5236, !DIExpression(), !5243)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1432, !dbg !5249
  %10 = load float, ptr addrspace(271) %9, align 8, !dbg !5250
    #dbg_value(float %10, !5237, !DIExpression(), !5243)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1428, !dbg !5251
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !5252
    #dbg_value(float %12, !5238, !DIExpression(), !5243)
  %13 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 2) #9, !dbg !5253
  %14 = icmp eq i32 %13, 0, !dbg !5255
  br i1 %14, label %15, label %34, !dbg !5256

15:                                               ; preds = %2
  %16 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 4) #9, !dbg !5257
  %17 = icmp eq i32 %16, 0, !dbg !5259
  br i1 %17, label %25, label %18, !dbg !5260

18:                                               ; preds = %15
    #dbg_value(i32 1, !5232, !DIExpression(), !5243)
    #dbg_value(i32 1, !5235, !DIExpression(), !5243)
    #dbg_value(i32 4, !5234, !DIExpression(), !5243)
  %19 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 64) #9, !dbg !5261
  %20 = icmp eq i32 %19, 0, !dbg !5264
  %21 = fmul float %10, 0x3FF3333320000000, !dbg !5265
  %22 = fmul float %12, 0x3FE9999980000000, !dbg !5265
  %23 = select i1 %20, float %10, float %21, !dbg !5265
  %24 = select i1 %20, float %12, float %22, !dbg !5265
    #dbg_value(float %24, !5238, !DIExpression(), !5243)
    #dbg_value(float %23, !5237, !DIExpression(), !5243)
  br label %34, !dbg !5266

25:                                               ; preds = %15
  %26 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 16) #9, !dbg !5267
  %27 = icmp eq i32 %26, 0, !dbg !5269
  br i1 %27, label %28, label %34, !dbg !5270

28:                                               ; preds = %25
  %29 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 32) #9, !dbg !5271
  %30 = icmp eq i32 %29, 0, !dbg !5273
  br i1 %30, label %31, label %34, !dbg !5274

31:                                               ; preds = %28
  %32 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 64) #9, !dbg !5275
  %33 = icmp eq i32 %32, 0, !dbg !5277
  br i1 %33, label %49, label %34, !dbg !5278

34:                                               ; preds = %31, %28, %25, %2, %18
  %35 = phi i32 [ 3, %28 ], [ 1, %18 ], [ 0, %2 ], [ 2, %25 ], [ 4, %31 ], !dbg !5243
  %36 = phi i32 [ 32, %28 ], [ 4, %18 ], [ 2, %2 ], [ 16, %25 ], [ 64, %31 ], !dbg !5243
  %37 = phi float [ %10, %28 ], [ %23, %18 ], [ %10, %2 ], [ %10, %25 ], [ %10, %31 ], !dbg !5243
  %38 = phi float [ %12, %28 ], [ %24, %18 ], [ %12, %2 ], [ %12, %25 ], [ %12, %31 ], !dbg !5243
  %39 = phi i32 [ 4, %28 ], [ 1, %18 ], [ 0, %2 ], [ 3, %25 ], [ 5, %31 ], !dbg !5243
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1328, !dbg !5279
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !5279
  tail call void @EftShotTech_CalcDir(ptr noundef nonnull %1, ptr noundef %41) #11, !dbg !5279
    #dbg_value(i32 %39, !5232, !DIExpression(), !5243)
    #dbg_value(float %38, !5238, !DIExpression(), !5243)
    #dbg_value(float %37, !5237, !DIExpression(), !5243)
    #dbg_value(i32 %36, !5234, !DIExpression(), !5243)
    #dbg_value(i32 %35, !5235, !DIExpression(), !5243)
  %42 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !5280
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !5284
  %44 = tail call i32 @EftEmit_GetPhaseMask(ptr noundef %43) #9, !dbg !5285
  %45 = shl nuw nsw i32 1, %39, !dbg !5286
  %46 = and i32 %44, %45, !dbg !5286
  %47 = icmp eq i32 %46, 0, !dbg !5286
  br i1 %47, label %49, label %48, !dbg !5287

48:                                               ; preds = %34
  tail call void @EftShotTech_FireShots(i32 poison, ptr noundef nonnull %1, i32 noundef %36, i32 noundef %39, i32 noundef %35, float noundef %37, float noundef %38) #11, !dbg !5288
  br label %49, !dbg !5290

49:                                               ; preds = %31, %34, %48
    #dbg_value(i32 0, !5239, !DIExpression(), !5243)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1520
    #dbg_value(i32 0, !5239, !DIExpression(), !5243)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1456
  %52 = addrspacecast ptr addrspace(271) %51 to ptr
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1408
  br label %55, !dbg !5291

55:                                               ; preds = %49, %96
  %56 = phi i32 [ 0, %49 ], [ %97, %96 ]
    #dbg_value(i32 %56, !5239, !DIExpression(), !5243)
  %57 = getelementptr inbounds nuw %struct.EftJShotSlot, ptr addrspace(271) %50, i32 %56, !dbg !5292
    #dbg_value(ptr addrspace(271) %57, !5240, !DIExpression(), !5293)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 32, !dbg !5294
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !5294
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !5296
  %61 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %60) #9, !dbg !5297
  %62 = icmp eq i32 %61, 0, !dbg !5298
  br i1 %62, label %96, label %63, !dbg !5299

63:                                               ; preds = %55
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !5300
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !5300
  %66 = and i32 %65, 8, !dbg !5303
  %67 = icmp eq i32 %66, 0, !dbg !5304
  br i1 %67, label %68, label %89, !dbg !5305

68:                                               ; preds = %63
  %69 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !5306
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !5309
  %71 = tail call i8 @EftEmit_GetHead26(ptr noundef %70) #9, !dbg !5310
  %72 = and i8 %71, 16, !dbg !5311
  %73 = icmp eq i8 %72, 0, !dbg !5312
  br i1 %73, label %77, label %74, !dbg !5313

74:                                               ; preds = %68
  %75 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !5314
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !5316
  tail call void @EftBlastObj_SetTarget(ptr noundef %76, i32 noundef 1, ptr noundef %52) #9, !dbg !5317
  br label %77, !dbg !5318

77:                                               ; preds = %74, %68
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 24, !dbg !5319
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !5319
  %80 = load float, ptr addrspace(271) %53, align 4, !dbg !5321
  %81 = fcmp ult float %79, %80, !dbg !5322
  br i1 %81, label %87, label %82, !dbg !5323

82:                                               ; preds = %77
  %83 = load i32, ptr addrspace(271) %64, align 4, !dbg !5324
  %84 = or i32 %83, 8, !dbg !5326
  store i32 %84, ptr addrspace(271) %64, align 4, !dbg !5327
  %85 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !5328
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !5329
  tail call void @EftBlastObj_Stop(ptr noundef %86) #9, !dbg !5330
  br label %89, !dbg !5331

87:                                               ; preds = %77
  %88 = fadd float %79, 1.000000e+00, !dbg !5332
  store float %88, ptr addrspace(271) %78, align 4, !dbg !5334
  br label %89

89:                                               ; preds = %82, %87, %63
  %90 = load i32, ptr addrspace(271) %54, align 16, !dbg !5335
  %91 = and i32 %90, 1, !dbg !5337
  %92 = icmp eq i32 %91, 0, !dbg !5338
  br i1 %92, label %96, label %93, !dbg !5339

93:                                               ; preds = %89
  %94 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !5340
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !5342
  tail call void @EftBlastObj_Stop(ptr noundef %95) #9, !dbg !5343
  br label %96, !dbg !5344

96:                                               ; preds = %89, %93, %55
  %97 = add nuw nsw i32 %56, 1, !dbg !5345
    #dbg_value(i32 %97, !5239, !DIExpression(), !5243)
  %98 = icmp eq i32 %97, 14, !dbg !5346
  br i1 %98, label %99, label %55, !dbg !5347, !llvm.loop !5348

99:                                               ; preds = %96
  %100 = tail call i32 @EftShotTech_ReapShots(ptr noundef %1) #11, !dbg !5351
  ret i32 %100, !dbg !5352
}

; Function Attrs: noimplicitfloat
declare !dbg !5353 dso_local i32 @EftEmit_GetPhaseMask(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5354 dso_local void @EftBlastObj_SetTarget(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5357 dso_local void @EftBlastObj_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_UpdateParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !404 {
    #dbg_value(i32 %0, !408, !DIExpression(), !5358)
    #dbg_value(ptr %1, !409, !DIExpression(), !5358)
    #dbg_value(ptr %2, !410, !DIExpression(), !5358)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !5359
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !5360
    #dbg_value(ptr addrspace(271) %5, !411, !DIExpression(), !5358)
    #dbg_value(i32 0, !412, !DIExpression(), !5358)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1408
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4
  %9 = addrspacecast ptr addrspace(271) %8 to ptr
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 720
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1392
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1376
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1432
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1456
  %19 = addrspacecast ptr addrspace(271) %18 to ptr
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1312
  %21 = addrspacecast ptr addrspace(271) %20 to ptr
  %22 = icmp ult i32 %0, 16
  %23 = zext nneg i32 %0 to i64
  %24 = getelementptr inbounds nuw i32, ptr @EftShotTech_UpdateParts.reported, i64 %23
  br label %25, !dbg !5361

25:                                               ; preds = %3, %94
  %26 = phi i64 [ 0, %3 ], [ %95, %94 ]
    #dbg_value(i64 %26, !412, !DIExpression(), !5358)
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !5362
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !5363
  %29 = trunc nuw nsw i64 %26 to i32, !dbg !5364
  %30 = shl nuw nsw i32 1, %29, !dbg !5364
  %31 = and i32 %28, %30, !dbg !5365
  %32 = icmp eq i32 %31, 0, !dbg !5366
  br i1 %32, label %94, label %33, !dbg !5367

33:                                               ; preds = %25
  %34 = getelementptr inbounds nuw %struct.EftJGroup, ptr %6, i64 %26, !dbg !5368
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !5369
    #dbg_value(ptr addrspace(271) %35, !413, !DIExpression(), !5370)
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !5371
  br i1 %36, label %41, label %37, !dbg !5373

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1
    #dbg_value(i32 0, !418, !DIExpression(), !5370)
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !5374
  %40 = icmp eq i8 %39, 0, !dbg !5375
  br i1 %40, label %94, label %48, !dbg !5376

41:                                               ; preds = %33
  br i1 %22, label %42, label %94, !dbg !5377

42:                                               ; preds = %41
  %43 = load i32, ptr %24, align 4, !dbg !5380
  %44 = and i32 %43, %30, !dbg !5381
  %45 = icmp eq i32 %44, 0, !dbg !5382
  br i1 %45, label %46, label %94, !dbg !5383

46:                                               ; preds = %42
  %47 = or i32 %43, %30, !dbg !5384
  store i32 %47, ptr %24, align 4, !dbg !5386
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %0, i32 noundef %29, i32 noundef %28, i32 noundef 0) #9, !dbg !5387
  br label %94, !dbg !5388

48:                                               ; preds = %37, %89
  %49 = phi i32 [ %90, %89 ], [ 0, %37 ]
    #dbg_value(i32 %49, !418, !DIExpression(), !5370)
  %50 = load i32, ptr addrspace(271) %7, align 16, !dbg !5389
  %51 = and i32 %50, 131072, !dbg !5391
  %52 = icmp eq i32 %51, 0, !dbg !5392
  br i1 %52, label %60, label %53, !dbg !5393

53:                                               ; preds = %48
  %54 = load i8, ptr addrspace(271) %35, align 1, !dbg !5394
  %55 = zext i8 %54 to i32, !dbg !5394
  %56 = tail call i32 @EftEmit_IsPartDeferred(ptr noundef nonnull %2, i32 noundef %55, i32 noundef %49) #9, !dbg !5397
  %57 = icmp eq i32 %56, 0, !dbg !5398
  br i1 %57, label %58, label %89, !dbg !5399

58:                                               ; preds = %53
  %59 = load i32, ptr addrspace(271) %7, align 16, !dbg !5400
  br label %60, !dbg !5399

60:                                               ; preds = %58, %48
  %61 = phi i32 [ %59, %58 ], [ %50, %48 ], !dbg !5400
  %62 = and i32 %61, 1, !dbg !5401
  %63 = and i32 %61, 4, !dbg !5402
  %64 = tail call i32 @EftEmit_GetFlagsFromReq(ptr noundef nonnull %2, ptr noundef %9, i32 noundef %0, i32 noundef %29, i32 noundef %49, i32 noundef %62, i32 noundef %63) #9, !dbg !5403
    #dbg_value(i32 %64, !419, !DIExpression(), !5404)
  %65 = icmp eq i32 %64, 0, !dbg !5405
  br i1 %65, label %89, label %66, !dbg !5407

66:                                               ; preds = %60
    #dbg_value(i32 0, !422, !DIExpression(), !5404)
  %67 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !5408
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !5411
  %69 = tail call i8 @EftEmit_GetHead26(ptr noundef %68) #9, !dbg !5412
  %70 = and i8 %69, 1, !dbg !5413
  %71 = icmp eq i8 %70, 0, !dbg !5414
  br i1 %71, label %87, label %72, !dbg !5415

72:                                               ; preds = %66
  %73 = load ptr addrspace(271), ptr %10, align 4, !dbg !5416
  %74 = load i8, ptr addrspace(271) %35, align 1, !dbg !5418
  %75 = zext i8 %74 to i64, !dbg !5419
  %76 = getelementptr inbounds nuw %struct.EftJGroup, ptr %6, i64 %75, !dbg !5419
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 8, !dbg !5420
  %78 = load i8, ptr %77, align 4, !dbg !5420
  %79 = zext i8 %78 to i32, !dbg !5419
  %80 = getelementptr inbounds nuw %struct.EftJPart, ptr addrspace(271) %73, i32 %49, !dbg !5421
  %81 = getelementptr inbounds nuw %struct.EftJPart, ptr addrspace(271) %80, i32 %79, !dbg !5421
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 8, !dbg !5422
  %83 = load i8, ptr addrspace(271) %82, align 1, !dbg !5422
  %84 = icmp eq i8 %83, 4, !dbg !5423
    #dbg_value(i32 poison, !422, !DIExpression(), !5404)
  br i1 %84, label %85, label %87, !dbg !5424

85:                                               ; preds = %72
  %86 = load float, ptr addrspace(271) %17, align 8, !dbg !5426
  tail call void @EftEmit_SpawnOwn(ptr noundef nonnull %2, ptr noundef %9, ptr noundef %12, ptr noundef %14, ptr noundef %16, i32 noundef %29, i32 noundef %49, i32 noundef %64, float noundef %86) #9, !dbg !5428
  br label %89, !dbg !5429

87:                                               ; preds = %66, %72
  %88 = load float, ptr addrspace(271) %17, align 8, !dbg !5430
  tail call void @EftEmit_SpawnOwn(ptr noundef nonnull %2, ptr noundef %9, ptr noundef %12, ptr noundef %19, ptr noundef %21, i32 noundef %29, i32 noundef %49, i32 noundef %64, float noundef %88) #9, !dbg !5432
  br label %89

89:                                               ; preds = %60, %87, %85, %53
  %90 = add nuw nsw i32 %49, 1, !dbg !5433
    #dbg_value(i32 %90, !418, !DIExpression(), !5370)
  %91 = load i8, ptr addrspace(271) %38, align 1, !dbg !5374
  %92 = zext i8 %91 to i32, !dbg !5374
  %93 = icmp samesign ult i32 %90, %92, !dbg !5434
  br i1 %93, label %48, label %94, !dbg !5435, !llvm.loop !5436

94:                                               ; preds = %89, %37, %46, %42, %41, %25
  %95 = add nuw nsw i64 %26, 1, !dbg !5439
    #dbg_value(i64 %95, !412, !DIExpression(), !5358)
  %96 = icmp eq i64 %95, 19, !dbg !5440
  br i1 %96, label %97, label %25, !dbg !5441, !llvm.loop !5442

97:                                               ; preds = %94
  ret void, !dbg !5445
}

; Function Attrs: noimplicitfloat
declare !dbg !5446 dso_local i32 @EftEmit_IsPartDeferred(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_Start(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5447 {
    #dbg_value(ptr %0, !5449, !DIExpression(), !5453)
    #dbg_value(i32 %1, !5450, !DIExpression(), !5453)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5454
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !5455
    #dbg_value(ptr addrspace(271) %4, !5451, !DIExpression(), !5453)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !5456
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !5457
    #dbg_value(ptr addrspace(271) %6, !5452, !DIExpression(), !5453)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1408, !dbg !5458
  %8 = load i32, ptr addrspace(271) %7, align 16, !dbg !5458
  %9 = and i32 %8, 8192, !dbg !5460
  %10 = icmp eq i32 %9, 0, !dbg !5461
  %11 = load i32, ptr addrspace(271) %6, align 4, !dbg !5462
  br i1 %10, label %18, label %12, !dbg !5463

12:                                               ; preds = %2
  %13 = tail call i32 @EftShot_TestBits(i32 noundef %11, i32 noundef 16) #9, !dbg !5464
  %14 = icmp eq i32 %13, 0, !dbg !5467
  br i1 %14, label %21, label %15, !dbg !5468

15:                                               ; preds = %12
  %16 = load i32, ptr addrspace(271) %7, align 16, !dbg !5469
  %17 = or i32 %16, 16384, !dbg !5471
  store i32 %17, ptr addrspace(271) %7, align 16, !dbg !5472
  br label %21, !dbg !5473

18:                                               ; preds = %2
  %19 = sext i32 %1 to i64, !dbg !5474
  %20 = tail call i32 @EftShot_GetAttrKind(i32 noundef %11, i64 noundef %19) #9, !dbg !5476
  br label %21

21:                                               ; preds = %12, %15, %18
  %22 = phi i32 [ %20, %18 ], [ 21, %15 ], [ 21, %12 ]
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1412, !dbg !5462
  store i32 %22, ptr addrspace(271) %23, align 4, !dbg !5462
  %24 = load i32, ptr addrspace(271) %6, align 4, !dbg !5477
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !5478
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !5479
  tail call void @BtlCharApi_GetNodePos(i32 noundef %24, i32 noundef %22, ptr noundef %26) #9, !dbg !5480
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1440, !dbg !5481
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !5482
  tail call void @Vec4_Copy(ptr noundef %28, ptr noundef %26) #9, !dbg !5483
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1456, !dbg !5484
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !5485
  tail call void @Vec4_Copy(ptr noundef %30, ptr noundef %28) #9, !dbg !5486
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1472, !dbg !5487
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !5488
  tail call void @Vec4_Copy(ptr noundef %32, ptr noundef %30) #9, !dbg !5489
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1312, !dbg !5490
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !5491
  tail call void @EftShotTech_CalcDir(ptr noundef nonnull %0, ptr noundef %34) #11, !dbg !5492
  ret void, !dbg !5493
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_UpdateFlash(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !5494 {
  %2 = alloca %struct.EftJFlashArg, align 16, !DIAssignID !5509
    #dbg_assign(i1 poison, !5497, !DIExpression(), !5509, ptr %2, !DIExpression(), !5510)
    #dbg_value(ptr %0, !5496, !DIExpression(), !5510)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !5511
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5512
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !5512
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !5513
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !5514
    #dbg_value(ptr addrspace(271) %6, !5507, !DIExpression(), !5510)
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !5515
  %8 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %7) #9, !dbg !5516
    #dbg_value(i32 %8, !5508, !DIExpression(), !5510)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !5517
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !5517
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 60, !dbg !5519
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !5519
  %13 = and i32 %12, 4194304, !dbg !5520
  %14 = icmp eq i32 %13, 0, !dbg !5521
  br i1 %14, label %15, label %33, !dbg !5522

15:                                               ; preds = %1
  %16 = tail call i32 @EftShot_TestBits(i32 noundef %8, i32 noundef 64) #9, !dbg !5523
  %17 = icmp eq i32 %16, 0, !dbg !5524
  br i1 %17, label %33, label %18, !dbg !5525

18:                                               ; preds = %15
  %19 = load i32, ptr addrspace(271) %6, align 4, !dbg !5526
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !5528
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %20, i8 0, i64 12, i1 false), !dbg !5529
  store float 2.550000e+02, ptr %2, align 16, !dbg !5528, !DIAssignID !5530
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !5528
  store float 2.550000e+02, ptr %21, align 4, !dbg !5528, !DIAssignID !5531
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !5528
  store float 2.550000e+02, ptr %22, align 8, !dbg !5528, !DIAssignID !5532
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !5528
  store float 2.550000e+02, ptr %23, align 4, !dbg !5528, !DIAssignID !5533
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !5528
  store float 5.000000e-01, ptr %24, align 16, !dbg !5528, !DIAssignID !5534
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !5528
  store i32 0, ptr %25, align 4, !dbg !5528, !DIAssignID !5535
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !5528
  store float 1.000000e+00, ptr %26, align 8, !dbg !5528, !DIAssignID !5536
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !5528
  store i32 %19, ptr %27, align 4, !dbg !5528, !DIAssignID !5537
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !5528
  store i32 0, ptr %28, align 16, !dbg !5528, !DIAssignID !5538
    #dbg_assign(float 2.550000e+02, !5497, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5530, ptr %2, !DIExpression(), !5510)
    #dbg_assign(float 2.550000e+02, !5497, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5531, ptr %21, !DIExpression(), !5510)
    #dbg_assign(float 2.550000e+02, !5497, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5532, ptr %22, !DIExpression(), !5510)
    #dbg_assign(float 2.550000e+02, !5497, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5533, ptr %23, !DIExpression(), !5510)
    #dbg_assign(float 5.000000e-01, !5497, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !5534, ptr %24, !DIExpression(), !5510)
    #dbg_assign(i32 0, !5497, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !5535, ptr %25, !DIExpression(), !5510)
    #dbg_assign(float 1.000000e+00, !5497, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5536, ptr %26, !DIExpression(), !5510)
    #dbg_assign(i32 %19, !5497, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !5537, ptr %27, !DIExpression(), !5510)
    #dbg_assign(i32 0, !5497, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5538, ptr %28, !DIExpression(), !5510)
    #dbg_assign(i1 poison, !5497, !DIExpression(DW_OP_LLVM_fragment, 288, 96), !5539, ptr %20, !DIExpression(), !5510)
  %29 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !5540
  %30 = load i16, ptr addrspace(271) %29, align 4, !dbg !5542
  %31 = icmp eq i16 %30, 636, !dbg !5543
  %32 = zext i1 %31 to i32, !dbg !5544
  store i32 %32, ptr %28, align 16, !dbg !5545, !DIAssignID !5546
    #dbg_assign(i32 %32, !5497, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5546, ptr %28, !DIExpression(), !5510)
  call void @EftFlash_Start(ptr noundef nonnull %2) #9, !dbg !5547
  br label %33, !dbg !5548

33:                                               ; preds = %18, %15, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !5549
  ret void, !dbg !5550
}

; Function Attrs: noimplicitfloat
declare !dbg !5551 dso_local void @EftFlash_Start(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_UpdateNodeFx(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !5555 {
  %2 = alloca [10 x i32], align 16, !DIAssignID !5564
    #dbg_assign(i1 poison, !5560, !DIExpression(), !5564, ptr %2, !DIExpression(), !5565)
    #dbg_value(ptr %0, !5557, !DIExpression(), !5566)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5567
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !5567
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !5568
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !5569
    #dbg_value(ptr addrspace(271) %6, !5558, !DIExpression(), !5566)
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !5570
  %8 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %7) #9, !dbg !5571
    #dbg_value(i32 %8, !5559, !DIExpression(), !5566)
  %9 = tail call i32 @EftShot_TestBits(i32 noundef %8, i32 noundef 64) #9, !dbg !5572
  %10 = icmp eq i32 %9, 0, !dbg !5573
  br i1 %10, label %13, label %11, !dbg !5574

11:                                               ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !5575
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(40) %2, ptr noundef nonnull align 16 dereferenceable(40) @__const.EftShotTech_UpdateNodeFx.init, i64 40, i1 false), !dbg !5576, !DIAssignID !5577
    #dbg_assign(i1 poison, !5560, !DIExpression(), !5577, ptr %2, !DIExpression(), !5565)
  %12 = load i32, ptr addrspace(271) %6, align 4, !dbg !5578
  call void @EftDelaySe_Start(i32 noundef %12, ptr noundef nonnull %2, i32 noundef 5) #9, !dbg !5579
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !5580
  br label %13, !dbg !5581

13:                                               ; preds = %11, %1
  ret void, !dbg !5582
}

; Function Attrs: noimplicitfloat
declare !dbg !5583 dso_local void @EftDelaySe_Start(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_UpdateBlur(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !5586 {
  %2 = alloca %struct.EftJVec, align 16, !DIAssignID !5597
    #dbg_assign(i1 poison, !5589, !DIExpression(), !5597, ptr %2, !DIExpression(), !5598)
    #dbg_value(ptr %0, !5588, !DIExpression(), !5598)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !5599
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5600
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !5601
    #dbg_value(ptr addrspace(271) %4, !5590, !DIExpression(), !5598)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !5602
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !5603
    #dbg_value(ptr addrspace(271) %6, !5591, !DIExpression(), !5598)
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !5604
  %8 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %7) #9, !dbg !5605
    #dbg_value(i32 %8, !5592, !DIExpression(), !5598)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !5606
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !5606
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 60, !dbg !5608
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !5608
  %13 = and i32 %12, 512, !dbg !5609
  %14 = icmp eq i32 %13, 0, !dbg !5610
  br i1 %14, label %46, label %15, !dbg !5611

15:                                               ; preds = %1
  %16 = tail call i32 @EftShot_TestBits(i32 noundef %8, i32 noundef 16) #9, !dbg !5612
  %17 = icmp eq i32 %16, 0, !dbg !5615
  br i1 %17, label %27, label %18, !dbg !5616

18:                                               ; preds = %15
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1408, !dbg !5617
  %20 = load i32, ptr addrspace(271) %19, align 16, !dbg !5619
  %21 = or i32 %20, 1024, !dbg !5620
  store i32 %21, ptr addrspace(271) %19, align 16, !dbg !5621
  %22 = load i32, ptr addrspace(271) %6, align 4, !dbg !5622
  call void @BtlCharApi_GetNodePos(i32 noundef %22, i32 noundef 17, ptr noundef nonnull %2) #9, !dbg !5623
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1344, !dbg !5624
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !5625
  %25 = load i32, ptr addrspace(271) %6, align 4, !dbg !5626
  %26 = call i32 @EftAim_GetDir(ptr noundef %24, ptr noundef nonnull %2, i32 noundef %25) #9, !dbg !5627
  br label %27, !dbg !5628

27:                                               ; preds = %18, %15
  %28 = call i32 @EftShot_TestBits(i32 noundef %8, i32 noundef 32) #9, !dbg !5629
  %29 = icmp eq i32 %28, 0, !dbg !5631
  br i1 %29, label %35, label %30, !dbg !5632

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1436, !dbg !5633
  store float 0.000000e+00, ptr addrspace(271) %31, align 4, !dbg !5635
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1408, !dbg !5636
  %33 = load i32, ptr addrspace(271) %32, align 16, !dbg !5637
  %34 = and i32 %33, -1025, !dbg !5638
  store i32 %34, ptr addrspace(271) %32, align 16, !dbg !5639
  br label %46, !dbg !5640

35:                                               ; preds = %27
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1408
  %37 = load i32, ptr addrspace(271) %36, align 16, !dbg !5642
  %38 = and i32 %37, 1024, !dbg !5643
  %39 = icmp eq i32 %38, 0, !dbg !5644
  br i1 %39, label %46, label %40, !dbg !5640

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1436, !dbg !5645
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !5647
  %43 = fadd float %42, 0x3FB9999980000000, !dbg !5648
  store float %43, ptr addrspace(271) %41, align 4, !dbg !5649
  %44 = fcmp ogt float %43, 1.000000e+00, !dbg !5650
  br i1 %44, label %45, label %46, !dbg !5652

45:                                               ; preds = %40
  store float 1.000000e+00, ptr addrspace(271) %41, align 4, !dbg !5653
  br label %46, !dbg !5655

46:                                               ; preds = %30, %35, %45, %40, %1
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1436, !dbg !5656
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !5657
    #dbg_value(float %48, !5593, !DIExpression(), !5598)
  %49 = fmul float %48, 8.000000e+00, !dbg !5658
  %50 = fptosi float %49 to i32, !dbg !5659
    #dbg_value(i32 %50, !5594, !DIExpression(), !5598)
  %51 = fmul float %48, 3.200000e+01, !dbg !5660
  %52 = fptosi float %51 to i32, !dbg !5661
    #dbg_value(i32 %52, !5595, !DIExpression(), !5598)
  %53 = fmul float %48, 1.280000e+02, !dbg !5662
  %54 = fptosi float %53 to i32, !dbg !5663
    #dbg_value(i32 %54, !5596, !DIExpression(), !5598)
  %55 = and i32 %50, 255, !dbg !5664
  call void @StgBlur_SetColor0Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %55) #9, !dbg !5665
  %56 = and i32 %52, 255, !dbg !5666
  call void @StgBlur_SetColor1Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %56) #9, !dbg !5667
  %57 = and i32 %54, 255, !dbg !5668
  call void @StgBlur_SetColor2Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %57) #9, !dbg !5669
  call void @StgBlur_SetColor3Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 64) #9, !dbg !5670
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1344, !dbg !5671
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !5672
  call void @StgBlur_SetCenter(i32 noundef 0, ptr noundef %59, i32 noundef 0) #9, !dbg !5673
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !5674
  ret void, !dbg !5675
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotTech_UpdateSubs(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !5676 {
    #dbg_value(ptr %0, !5678, !DIExpression(), !5692)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5693
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !5694
    #dbg_value(ptr addrspace(271) %3, !5679, !DIExpression(), !5692)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1504, !dbg !5695
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !5696
    #dbg_value(ptr addrspace(271) %5, !5680, !DIExpression(), !5692)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !5697
  %7 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %6) #9, !dbg !5698
    #dbg_value(i32 %7, !5681, !DIExpression(), !5692)
  %8 = tail call i32 @EftShot_TestBits(i32 noundef %7, i32 noundef 128) #9, !dbg !5699
  %9 = icmp eq i32 %8, 0, !dbg !5700
  br i1 %9, label %41, label %10, !dbg !5701

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2232, !dbg !5702
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !5703
    #dbg_value(i32 %12, !5682, !DIExpression(), !5704)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !5705
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !5706
    #dbg_value(ptr addrspace(271) %14, !5685, !DIExpression(), !5704)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 88, !dbg !5707
  %16 = getelementptr inbounds i8, ptr addrspace(271) %15, i32 %12, !dbg !5708
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !5709
    #dbg_value(i8 %17, !5686, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !5704)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 128, !dbg !5710
  %19 = load i16, ptr addrspace(271) %18, align 4, !dbg !5711
    #dbg_value(i16 %19, !5687, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !5704)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !5712
  %21 = getelementptr inbounds float, ptr addrspace(271) %20, i32 %12, !dbg !5713
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !5713
  %23 = fmul float %22, 0x400921FB40000000, !dbg !5714
  %24 = fdiv float %23, 1.800000e+02, !dbg !5715
  %25 = tail call float @EftMath_WrapAngle(float noundef %24) #9, !dbg !5716
    #dbg_value(float %25, !5688, !DIExpression(), !5704)
  %26 = icmp sgt i8 %17, -1, !dbg !5717
  br i1 %26, label %27, label %38, !dbg !5719

27:                                               ; preds = %10
  %28 = zext nneg i8 %17 to i32, !dbg !5720
    #dbg_value(i32 %28, !5686, !DIExpression(), !5704)
  %29 = sext i16 %19 to i32, !dbg !5721
    #dbg_value(i32 %29, !5687, !DIExpression(), !5704)
  %30 = load i32, ptr addrspace(271) %5, align 4, !dbg !5722
  %31 = tail call ptr @EftStreak_Start(i32 noundef %30, i32 noundef %28, i32 noundef %29, float noundef %25) #9, !dbg !5724
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !5725
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2200, !dbg !5726
  %34 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %33, i32 %12, !dbg !5727
  store ptr addrspace(271) %32, ptr addrspace(271) %34, align 4, !dbg !5728
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1408, !dbg !5729
  %36 = load i32, ptr addrspace(271) %35, align 16, !dbg !5730
  %37 = or i32 %36, 524288, !dbg !5731
  store i32 %37, ptr addrspace(271) %35, align 16, !dbg !5732
  br label %38, !dbg !5733

38:                                               ; preds = %27, %10
  %39 = load i32, ptr addrspace(271) %11, align 8, !dbg !5734
  %40 = add nsw i32 %39, 1, !dbg !5735
  store i32 %40, ptr addrspace(271) %11, align 8, !dbg !5736
  br label %41, !dbg !5737

41:                                               ; preds = %38, %1
  %42 = tail call i32 @EftShot_TestBits(i32 noundef %7, i32 noundef 256) #9, !dbg !5738
  %43 = icmp eq i32 %42, 0, !dbg !5739
  br i1 %43, label %59, label %44, !dbg !5740

44:                                               ; preds = %41
    #dbg_value(i32 poison, !5689, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5741)
    #dbg_value(i32 poison, !5689, !DIExpression(), !5741)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1408, !dbg !5742
  %46 = load i32, ptr addrspace(271) %45, align 16, !dbg !5742
  %47 = and i32 %46, 524288, !dbg !5744
  %48 = icmp eq i32 %47, 0, !dbg !5745
  br i1 %48, label %59, label %49, !dbg !5746

49:                                               ; preds = %44
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2232, !dbg !5747
  %51 = load i32, ptr addrspace(271) %50, align 8, !dbg !5747
    #dbg_value(i32 %51, !5689, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5741)
  %52 = tail call i32 @llvm.smax.i32(i32 %51, i32 1), !dbg !5748
    #dbg_value(i32 %52, !5689, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5741)
  %53 = getelementptr i8, ptr addrspace(271) %3, i32 2196, !dbg !5750
  %54 = getelementptr ptr addrspace(271), ptr addrspace(271) %53, i32 %52, !dbg !5750
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !5750
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !5750
  tail call void @EftStreak_Stop(ptr noundef %56) #9, !dbg !5752
  store ptr addrspace(271) null, ptr addrspace(271) %54, align 4, !dbg !5753
  %57 = load i32, ptr addrspace(271) %45, align 16, !dbg !5754
  %58 = and i32 %57, -524289, !dbg !5755
  store i32 %58, ptr addrspace(271) %45, align 16, !dbg !5756
  br label %59, !dbg !5757

59:                                               ; preds = %44, %49, %41
  ret void, !dbg !5758
}

; Function Attrs: noimplicitfloat
declare !dbg !5759 dso_local ptr @EftStreak_Start(i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5762 dso_local void @EftStreak_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5763 dso_local i32 @Port_BloodReviewEnabled(i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.smax.i16(i16, i16) #8

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!87}
!llvm.module.flags = !{!508, !509, !510, !511, !512, !513, !514}
!llvm.ident = !{!515}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "reported", scope: !2, file: !3, line: 433, type: !347, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "EftMulti_UpdateParts", scope: !3, file: !3, line: 420, type: !4, scopeLine: 420, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !445, keyInstructions: true)
!3 = !DIFile(filename: "src/battle/eft_j.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{null, !6, !9, !47, !6}
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJTask", file: !11, line: 35, baseType: !12)
!11 = !DIFile(filename: "include/battle/eft_j.h", directory: "/src")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJTask", file: !11, line: 24, size: 512, elements: !13)
!13 = !{!14, !17, !18, !22, !23, !26, !30, !40, !44, !46}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !12, file: !11, line: 25, baseType: !15, size: 8)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !16)
!16 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !12, file: !11, line: 26, baseType: !15, size: 8, offset: 8)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !12, file: !11, line: 27, baseType: !19, size: 16, offset: 16)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 16, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 2)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !12, file: !11, line: 28, baseType: !6, size: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !12, file: !11, line: 29, baseType: !24, size: 16, offset: 64)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !25)
!25 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !12, file: !11, line: 30, baseType: !27, size: 48, offset: 80)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 48, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 6)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !12, file: !11, line: 31, baseType: !31, size: 128, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !32, line: 13, baseType: !33)
!32 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!33 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !32, line: 8, size: 128, elements: !34)
!34 = !{!35, !37, !38, !39}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !33, file: !32, line: 9, baseType: !36, size: 32)
!36 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !33, file: !32, line: 10, baseType: !36, size: 32, offset: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !33, file: !32, line: 11, baseType: !36, size: 32, offset: 64)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !33, file: !32, line: 12, baseType: !36, size: 32, offset: 96)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !12, file: !11, line: 32, baseType: !41, size: 192, offset: 256)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 192, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 24)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !12, file: !11, line: 33, baseType: !45, size: 32, offset: 448)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !12, file: !11, line: 34, baseType: !6, size: 32, offset: 480)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJSet", file: !11, line: 98, baseType: !49)
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJSet", file: !11, line: 93, size: 2528, elements: !50)
!50 = !{!51, !55, !56, !72}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !49, file: !11, line: 94, baseType: !52, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !54)
!54 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !49, file: !11, line: 95, baseType: !6, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !49, file: !11, line: 96, baseType: !57, size: 32, offset: 64)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJPart", file: !11, line: 84, baseType: !59)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJPart", file: !11, line: 78, size: 512, elements: !60)
!60 = !{!61, !65, !66, !67, !68}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !59, file: !11, line: 79, baseType: !62, size: 64)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 64, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 8)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !59, file: !11, line: 80, baseType: !15, size: 8, offset: 64)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !59, file: !11, line: 81, baseType: !15, size: 8, offset: 72)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !59, file: !11, line: 82, baseType: !15, size: 8, offset: 80)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unkB", scope: !59, file: !11, line: 83, baseType: !69, size: 424, offset: 88)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 424, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 53)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !49, file: !11, line: 97, baseType: !73, size: 2432, offset: 96)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 2432, elements: !85)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJGroup", file: !11, line: 91, baseType: !75)
!75 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJGroup", file: !11, line: 86, size: 128, elements: !76)
!76 = !{!77, !79, !80, !81}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "info", scope: !75, file: !11, line: 87, baseType: !78, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !75, file: !11, line: 88, baseType: !6, size: 32, offset: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !75, file: !11, line: 89, baseType: !15, size: 8, offset: 64)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !75, file: !11, line: 90, baseType: !82, size: 56, offset: 72)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 56, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 7)
!85 = !{!86}
!86 = !DISubrange(count: 19)
!87 = distinct !DICompileUnit(language: DW_LANG_C89, file: !88, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !89, globals: !323, splitDebugInlining: false, nameTableKind: None)
!88 = !DIFile(filename: "/src/src/battle/eft_j.c", directory: "/src")
!89 = !{!90, !96, !97, !53, !54, !24, !98, !113, !15, !233, !241, !242, !243, !244, !246, !253}
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJFollowGroup", file: !3, line: 185, baseType: !92)
!92 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJFollowGroup", file: !3, line: 182, size: 2560, elements: !93)
!93 = !{!94, !95}
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !92, file: !3, line: 183, baseType: !6, size: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !92, file: !3, line: 184, baseType: !48, size: 2528, offset: 32)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !36)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMultiMgr", file: !11, line: 136, baseType: !100)
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMultiMgr", file: !11, line: 130, size: 10624, elements: !101)
!101 = !{!102, !103, !107, !108, !109}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !100, file: !11, line: 131, baseType: !62, size: 64)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !100, file: !11, line: 132, baseType: !104, size: 4128, offset: 64)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 4128, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 516)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !100, file: !11, line: 133, baseType: !6, size: 32, offset: 4192)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !100, file: !11, line: 134, baseType: !48, size: 2528, offset: 4224)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unk34C", scope: !100, file: !11, line: 135, baseType: !110, size: 3872, offset: 6752)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 3872, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 484)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 32)
!114 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPropShot", file: !11, line: 221, baseType: !115)
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPropShot", file: !11, line: 194, size: 12672, elements: !116)
!116 = !{!117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !130, !138, !139, !140, !141, !142, !195, !199, !201, !202, !206, !207, !211, !213, !214, !232}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !115, file: !11, line: 195, baseType: !6, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !115, file: !11, line: 196, baseType: !96, size: 32, offset: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !115, file: !11, line: 197, baseType: !96, size: 32, offset: 64)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !115, file: !11, line: 198, baseType: !96, size: 32, offset: 96)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !115, file: !11, line: 199, baseType: !96, size: 32, offset: 128)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !115, file: !11, line: 200, baseType: !96, size: 32, offset: 160)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !115, file: !11, line: 201, baseType: !96, size: 32, offset: 192)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !115, file: !11, line: 202, baseType: !96, size: 32, offset: 224)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "blur", scope: !115, file: !11, line: 203, baseType: !96, size: 32, offset: 256)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !115, file: !11, line: 204, baseType: !127, size: 96, offset: 288)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 96, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 12)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !115, file: !11, line: 205, baseType: !131, size: 128, align: 128, offset: 384)
!131 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJVec", file: !11, line: 21, baseType: !132)
!132 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJVec", file: !11, line: 16, size: 128, align: 128, elements: !133)
!133 = !{!134, !135, !136, !137}
!134 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !132, file: !11, line: 17, baseType: !96, size: 32)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !132, file: !11, line: 18, baseType: !96, size: 32, offset: 32)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !132, file: !11, line: 19, baseType: !96, size: 32, offset: 64)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !132, file: !11, line: 20, baseType: !96, size: 32, offset: 96)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !115, file: !11, line: 206, baseType: !131, size: 128, align: 128, offset: 512)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !115, file: !11, line: 207, baseType: !131, size: 128, align: 128, offset: 640)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !115, file: !11, line: 208, baseType: !131, size: 128, align: 128, offset: 768)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !115, file: !11, line: 209, baseType: !131, size: 128, align: 128, offset: 896)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !115, file: !11, line: 210, baseType: !143, size: 32, offset: 1024)
!143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 32)
!144 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJSrc", file: !11, line: 75, baseType: !145)
!145 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJSrc", file: !11, line: 67, size: 320, elements: !146)
!146 = !{!147, !148, !149, !150, !154, !156, !157}
!147 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !145, file: !11, line: 68, baseType: !6, size: 32)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !145, file: !11, line: 69, baseType: !6, size: 32, offset: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !145, file: !11, line: 70, baseType: !6, size: 32, offset: 64)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !145, file: !11, line: 71, baseType: !151, size: 128, offset: 96)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 128, elements: !152)
!152 = !{!153}
!153 = !DISubrange(count: 16)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !145, file: !11, line: 72, baseType: !155, size: 32, offset: 224)
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "objId20", scope: !145, file: !11, line: 73, baseType: !6, size: 32, offset: 256)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !145, file: !11, line: 74, baseType: !158, size: 32, offset: 288)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJDef", file: !11, line: 64, baseType: !160)
!160 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJDef", file: !11, line: 38, size: 1056, elements: !161)
!161 = !{!162, !165, !166, !169, !170, !171, !172, !173, !174, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !192, !194}
!162 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !160, file: !11, line: 39, baseType: !163, size: 16)
!163 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !7, line: 15, baseType: !164)
!164 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "recType", scope: !160, file: !11, line: 40, baseType: !163, size: 16, offset: 16)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !160, file: !11, line: 41, baseType: !167, size: 8, offset: 32)
!167 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !7, line: 13, baseType: !168)
!168 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !160, file: !11, line: 42, baseType: !167, size: 8, offset: 40)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !160, file: !11, line: 43, baseType: !167, size: 8, offset: 48)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unk7", scope: !160, file: !11, line: 44, baseType: !167, size: 8, offset: 56)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !160, file: !11, line: 45, baseType: !167, size: 8, offset: 64)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !160, file: !11, line: 46, baseType: !167, size: 8, offset: 72)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !160, file: !11, line: 47, baseType: !175, size: 240, offset: 80)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 240, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 30)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !160, file: !11, line: 48, baseType: !6, size: 32, offset: 320)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "shotLife", scope: !160, file: !11, line: 49, baseType: !96, size: 32, offset: 352)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !160, file: !11, line: 50, baseType: !96, size: 32, offset: 384)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !160, file: !11, line: 51, baseType: !96, size: 32, offset: 416)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "homing", scope: !160, file: !11, line: 52, baseType: !96, size: 32, offset: 448)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !160, file: !11, line: 53, baseType: !6, size: 32, offset: 480)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !160, file: !11, line: 55, baseType: !6, size: 32, offset: 512)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "burst", scope: !160, file: !11, line: 56, baseType: !163, size: 16, offset: 544)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "unk46", scope: !160, file: !11, line: 57, baseType: !163, size: 16, offset: 560)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "blurOn", scope: !160, file: !11, line: 58, baseType: !163, size: 16, offset: 576)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "blurOff", scope: !160, file: !11, line: 59, baseType: !163, size: 16, offset: 592)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !160, file: !11, line: 60, baseType: !127, size: 96, offset: 608)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "subKind", scope: !160, file: !11, line: 61, baseType: !191, size: 64, offset: 704)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !167, size: 64, elements: !63)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "subAngle", scope: !160, file: !11, line: 62, baseType: !193, size: 256, offset: 768)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !96, size: 256, elements: !63)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "subArg", scope: !160, file: !11, line: 63, baseType: !163, size: 16, offset: 1024)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "emit", scope: !115, file: !11, line: 211, baseType: !196, size: 5728, offset: 1056)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 5728, elements: !197)
!197 = !{!198}
!198 = !DISubrange(count: 716)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !115, file: !11, line: 212, baseType: !200, size: 256, align: 128, offset: 6784)
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !131, size: 256, align: 128, elements: !20)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "hand", scope: !115, file: !11, line: 213, baseType: !131, size: 128, align: 128, offset: 7040)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk380", scope: !115, file: !11, line: 214, baseType: !203, size: 384, align: 128, offset: 7168)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !131, size: 384, align: 128, elements: !204)
!204 = !{!205}
!205 = !DISubrange(count: 3)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "muzzle", scope: !115, file: !11, line: 215, baseType: !131, size: 128, align: 128, offset: 7552)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C0", scope: !115, file: !11, line: 216, baseType: !208, size: 3840, offset: 7680)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 3840, elements: !209)
!209 = !{!210}
!210 = !DISubrange(count: 480)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !115, file: !11, line: 217, baseType: !212, size: 32, offset: 11520)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 32)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !115, file: !11, line: 218, baseType: !127, size: 96, offset: 11552)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "prop", scope: !115, file: !11, line: 219, baseType: !215, size: 896, offset: 11648)
!215 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftProp", file: !11, line: 183, baseType: !216)
!216 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftProp", file: !11, line: 171, size: 896, elements: !217)
!217 = !{!218, !222, !223, !224, !225, !226, !227, !228, !229, !230, !231}
!218 = !DIDerivedType(tag: DW_TAG_member, name: "objArg", scope: !216, file: !11, line: 172, baseType: !219, size: 384)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 384, elements: !220)
!220 = !{!221}
!221 = !DISubrange(count: 48)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !216, file: !11, line: 173, baseType: !131, size: 128, align: 128, offset: 384)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !216, file: !11, line: 174, baseType: !131, size: 128, align: 128, offset: 512)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !216, file: !11, line: 175, baseType: !96, size: 32, offset: 640)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "flyScale", scope: !216, file: !11, line: 176, baseType: !96, size: 32, offset: 672)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "bobAmp", scope: !216, file: !11, line: 177, baseType: !96, size: 32, offset: 704)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "bobAngle", scope: !216, file: !11, line: 178, baseType: !96, size: 32, offset: 736)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "bobStep", scope: !216, file: !11, line: 179, baseType: !96, size: 32, offset: 768)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !216, file: !11, line: 180, baseType: !6, size: 32, offset: 800)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !216, file: !11, line: 181, baseType: !6, size: 32, offset: 832)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !216, file: !11, line: 182, baseType: !6, size: 32, offset: 864)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unk620", scope: !115, file: !11, line: 220, baseType: !151, size: 128, offset: 12544)
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !234, size: 32)
!234 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPropShotMgr", file: !11, line: 191, baseType: !235)
!235 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPropShotMgr", file: !11, line: 186, size: 6464, elements: !236)
!236 = !{!237, !238, !239, !240}
!237 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !235, file: !11, line: 187, baseType: !6, size: 32)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !235, file: !11, line: 188, baseType: !48, size: 2528, offset: 32)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !235, file: !11, line: 189, baseType: !110, size: 3872, offset: 2560)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !235, file: !11, line: 190, baseType: !155, size: 32, offset: 6432)
!241 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 64)
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 32)
!245 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !36)
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !247, size: 32)
!247 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlastMgr", file: !11, line: 244, baseType: !248)
!248 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlastMgr", file: !11, line: 240, size: 6432, elements: !249)
!249 = !{!250, !251, !252}
!250 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !248, file: !11, line: 241, baseType: !6, size: 32)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !248, file: !11, line: 242, baseType: !48, size: 2528, offset: 32)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !248, file: !11, line: 243, baseType: !110, size: 3872, offset: 2560)
!253 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !254, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJShotTech", file: !11, line: 335, baseType: !255)
!255 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJShotTech", file: !11, line: 304, size: 18432, elements: !256)
!256 = !{!257, !268, !269, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292, !306, !307, !308, !310, !311, !312, !322}
!257 = !DIDerivedType(tag: DW_TAG_member, name: "mgr", scope: !255, file: !11, line: 305, baseType: !258, size: 32)
!258 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !259, size: 32)
!259 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJShotMgr", file: !11, line: 282, baseType: !260)
!260 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJShotMgr", file: !11, line: 278, size: 6528, elements: !261)
!261 = !{!262, !263, !267}
!262 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !260, file: !11, line: 279, baseType: !48, size: 2528)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !260, file: !11, line: 280, baseType: !264, size: 3968, offset: 2528)
!264 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 3968, elements: !265)
!265 = !{!266}
!266 = !DISubrange(count: 496)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "modelPack", scope: !260, file: !11, line: 281, baseType: !155, size: 32, offset: 6496)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "emit", scope: !255, file: !11, line: 306, baseType: !196, size: 5728, offset: 32)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !255, file: !11, line: 307, baseType: !270, size: 4736, align: 128, offset: 5760)
!270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !131, size: 4736, align: 128, elements: !271)
!271 = !{!272}
!272 = !DISubrange(count: 37)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !255, file: !11, line: 308, baseType: !131, size: 128, align: 128, offset: 10496)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "shotDir", scope: !255, file: !11, line: 309, baseType: !131, size: 128, align: 128, offset: 10624)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "blurDir", scope: !255, file: !11, line: 310, baseType: !131, size: 128, align: 128, offset: 10752)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !255, file: !11, line: 311, baseType: !131, size: 128, align: 128, offset: 10880)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "muzzleDir", scope: !255, file: !11, line: 312, baseType: !131, size: 128, align: 128, offset: 11008)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "muzzlePos", scope: !255, file: !11, line: 313, baseType: !131, size: 128, align: 128, offset: 11136)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !255, file: !11, line: 314, baseType: !6, size: 32, offset: 11264)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !255, file: !11, line: 315, baseType: !6, size: 32, offset: 11296)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !255, file: !11, line: 316, baseType: !6, size: 32, offset: 11328)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "unk58C", scope: !255, file: !11, line: 317, baseType: !62, size: 64, offset: 11360)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !255, file: !11, line: 318, baseType: !96, size: 32, offset: 11424)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !255, file: !11, line: 319, baseType: !96, size: 32, offset: 11456)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "blur", scope: !255, file: !11, line: 320, baseType: !96, size: 32, offset: 11488)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !255, file: !11, line: 321, baseType: !131, size: 128, align: 128, offset: 11520)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !255, file: !11, line: 322, baseType: !131, size: 128, align: 128, offset: 11648)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !255, file: !11, line: 323, baseType: !131, size: 128, align: 128, offset: 11776)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !255, file: !11, line: 324, baseType: !131, size: 128, align: 128, offset: 11904)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !255, file: !11, line: 325, baseType: !143, size: 32, offset: 12032)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "unk5E4", scope: !255, file: !11, line: 326, baseType: !127, size: 96, offset: 12064)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "shots", scope: !255, file: !11, line: 327, baseType: !293, size: 5376, offset: 12160)
!293 = !DICompositeType(tag: DW_TAG_array_type, baseType: !294, size: 5376, elements: !304)
!294 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJShotSlot", file: !11, line: 302, baseType: !295)
!295 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJShotSlot", file: !11, line: 294, size: 384, elements: !296)
!296 = !{!297, !298, !299, !300, !301, !302, !303}
!297 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !295, file: !11, line: 295, baseType: !151, size: 128)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !295, file: !11, line: 296, baseType: !6, size: 32, offset: 128)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !295, file: !11, line: 297, baseType: !6, size: 32, offset: 160)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !295, file: !11, line: 298, baseType: !96, size: 32, offset: 192)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !295, file: !11, line: 299, baseType: !6, size: 32, offset: 224)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !295, file: !11, line: 300, baseType: !45, size: 32, offset: 256)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !295, file: !11, line: 301, baseType: !127, size: 96, offset: 288)
!304 = !{!305}
!305 = !DISubrange(count: 14)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "shotCount", scope: !255, file: !11, line: 328, baseType: !6, size: 32, offset: 17536)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "camPack", scope: !255, file: !11, line: 329, baseType: !155, size: 32, offset: 17568)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "subs", scope: !255, file: !11, line: 330, baseType: !309, size: 256, offset: 17600)
!309 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 256, elements: !63)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "subCount", scope: !255, file: !11, line: 331, baseType: !6, size: 32, offset: 17856)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "auraFx", scope: !255, file: !11, line: 332, baseType: !45, size: 32, offset: 17888)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !255, file: !11, line: 333, baseType: !313, size: 448, offset: 17920)
!313 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJShotModel", file: !11, line: 291, baseType: !314)
!314 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJShotModel", file: !11, line: 284, size: 448, elements: !315)
!315 = !{!316, !317, !318, !319, !320, !321}
!316 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !314, file: !11, line: 285, baseType: !155, size: 32)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !314, file: !11, line: 286, baseType: !219, size: 384, offset: 32)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !314, file: !11, line: 287, baseType: !15, size: 8, offset: 416)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !314, file: !11, line: 288, baseType: !167, size: 8, offset: 424)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "unk36", scope: !314, file: !11, line: 289, baseType: !167, size: 8, offset: 432)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "unk37", scope: !314, file: !11, line: 290, baseType: !15, size: 8, offset: 440)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "unk8F8", scope: !255, file: !11, line: 334, baseType: !62, size: 64, offset: 18368)
!323 = !{!0, !324, !328, !348, !396, !402, !423, !443}
!324 = !DIGlobalVariableExpression(var: !325, expr: !DIExpression())
!325 = distinct !DIGlobalVariable(scope: null, file: !3, line: 437, type: !326, isLocal: true, isDefinition: true)
!326 = !DICompositeType(tag: DW_TAG_array_type, baseType: !327, size: 384, elements: !220)
!327 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!328 = !DIGlobalVariableExpression(var: !329, expr: !DIExpression())
!329 = distinct !DIGlobalVariable(name: "reported", scope: !330, file: !3, line: 878, type: !347, isLocal: true, isDefinition: true)
!330 = distinct !DISubprogram(name: "EftPropShot_UpdateParts", scope: !3, file: !3, line: 865, type: !4, scopeLine: 865, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !331, keyInstructions: true)
!331 = !{!332, !333, !334, !335, !336, !337, !338, !343, !344}
!332 = !DILocalVariable(name: "objId", arg: 1, scope: !330, file: !3, line: 865, type: !6)
!333 = !DILocalVariable(name: "task", arg: 2, scope: !330, file: !3, line: 865, type: !9)
!334 = !DILocalVariable(name: "set", arg: 3, scope: !330, file: !3, line: 865, type: !47)
!335 = !DILocalVariable(name: "mode", arg: 4, scope: !330, file: !3, line: 865, type: !6)
!336 = !DILocalVariable(name: "w", scope: !330, file: !3, line: 866, type: !113)
!337 = !DILocalVariable(name: "g", scope: !330, file: !3, line: 867, type: !6)
!338 = !DILocalVariable(name: "info", scope: !339, file: !3, line: 871, type: !78)
!339 = distinct !DILexicalBlock(scope: !340, file: !3, line: 870, column: 36)
!340 = distinct !DILexicalBlock(scope: !341, file: !3, line: 870, column: 13)
!341 = distinct !DILexicalBlock(scope: !342, file: !3, line: 869, column: 30)
!342 = distinct !DILexicalBlock(scope: !330, file: !3, line: 869, column: 5)
!343 = !DILocalVariable(name: "j", scope: !339, file: !3, line: 872, type: !6)
!344 = !DILocalVariable(name: "res", scope: !345, file: !3, line: 889, type: !6)
!345 = distinct !DILexicalBlock(scope: !346, file: !3, line: 888, column: 43)
!346 = distinct !DILexicalBlock(scope: !339, file: !3, line: 888, column: 13)
!347 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 512, elements: !152)
!348 = !DIGlobalVariableExpression(var: !349, expr: !DIExpression())
!349 = distinct !DIGlobalVariable(name: "reported", scope: !350, file: !3, line: 1245, type: !347, isLocal: true, isDefinition: true)
!350 = distinct !DISubprogram(name: "EftBlast_UpdateParts", scope: !3, file: !3, line: 1232, type: !4, scopeLine: 1232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !351, keyInstructions: true)
!351 = !{!352, !353, !354, !355, !356, !386, !387, !392, !393}
!352 = !DILocalVariable(name: "objId", arg: 1, scope: !350, file: !3, line: 1232, type: !6)
!353 = !DILocalVariable(name: "task", arg: 2, scope: !350, file: !3, line: 1232, type: !9)
!354 = !DILocalVariable(name: "set", arg: 3, scope: !350, file: !3, line: 1232, type: !47)
!355 = !DILocalVariable(name: "mode", arg: 4, scope: !350, file: !3, line: 1232, type: !6)
!356 = !DILocalVariable(name: "w", scope: !350, file: !3, line: 1233, type: !357)
!357 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !358, size: 32)
!358 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlast", file: !11, line: 273, baseType: !359)
!359 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlast", file: !11, line: 247, size: 11776, elements: !360)
!360 = !{!361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385}
!361 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !359, file: !11, line: 248, baseType: !6, size: 32)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !359, file: !11, line: 249, baseType: !96, size: 32, offset: 32)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !359, file: !11, line: 250, baseType: !96, size: 32, offset: 64)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "drawScale", scope: !359, file: !11, line: 251, baseType: !96, size: 32, offset: 96)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !359, file: !11, line: 252, baseType: !96, size: 32, offset: 128)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "ratio", scope: !359, file: !11, line: 253, baseType: !96, size: 32, offset: 160)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !359, file: !11, line: 254, baseType: !96, size: 32, offset: 192)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !359, file: !11, line: 255, baseType: !96, size: 32, offset: 224)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "blur", scope: !359, file: !11, line: 256, baseType: !96, size: 32, offset: 256)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !359, file: !11, line: 257, baseType: !127, size: 96, offset: 288)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !359, file: !11, line: 258, baseType: !131, size: 128, align: 128, offset: 384)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "blurDir", scope: !359, file: !11, line: 259, baseType: !131, size: 128, align: 128, offset: 512)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !359, file: !11, line: 260, baseType: !131, size: 128, align: 128, offset: 640)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !359, file: !11, line: 261, baseType: !131, size: 128, align: 128, offset: 768)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !359, file: !11, line: 262, baseType: !131, size: 128, align: 128, offset: 896)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !359, file: !11, line: 263, baseType: !131, size: 128, align: 128, offset: 1024)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !359, file: !11, line: 264, baseType: !143, size: 32, offset: 1152)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "emit", scope: !359, file: !11, line: 265, baseType: !196, size: 5728, offset: 1184)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !359, file: !11, line: 266, baseType: !200, size: 256, align: 128, offset: 6912)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "hand", scope: !359, file: !11, line: 267, baseType: !131, size: 128, align: 128, offset: 7168)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "unk390", scope: !359, file: !11, line: 268, baseType: !203, size: 384, align: 128, offset: 7296)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "muzzle", scope: !359, file: !11, line: 269, baseType: !131, size: 128, align: 128, offset: 7680)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "unk3D0", scope: !359, file: !11, line: 270, baseType: !208, size: 3840, offset: 7808)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !359, file: !11, line: 271, baseType: !212, size: 32, offset: 11648)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "unk5B4", scope: !359, file: !11, line: 272, baseType: !127, size: 96, offset: 11680)
!386 = !DILocalVariable(name: "g", scope: !350, file: !3, line: 1234, type: !6)
!387 = !DILocalVariable(name: "info", scope: !388, file: !3, line: 1238, type: !78)
!388 = distinct !DILexicalBlock(scope: !389, file: !3, line: 1237, column: 36)
!389 = distinct !DILexicalBlock(scope: !390, file: !3, line: 1237, column: 13)
!390 = distinct !DILexicalBlock(scope: !391, file: !3, line: 1236, column: 30)
!391 = distinct !DILexicalBlock(scope: !350, file: !3, line: 1236, column: 5)
!392 = !DILocalVariable(name: "j", scope: !388, file: !3, line: 1239, type: !6)
!393 = !DILocalVariable(name: "res", scope: !394, file: !3, line: 1256, type: !6)
!394 = distinct !DILexicalBlock(scope: !395, file: !3, line: 1255, column: 43)
!395 = distinct !DILexicalBlock(scope: !388, file: !3, line: 1255, column: 13)
!396 = !DIGlobalVariableExpression(var: !397, expr: !DIExpression())
!397 = distinct !DIGlobalVariable(scope: null, file: !398, line: 73, type: !399, isLocal: true, isDefinition: true)
!398 = !DIFile(filename: "port/include/mod_big_beam.inc", directory: "/src")
!399 = !DICompositeType(tag: DW_TAG_array_type, baseType: !327, size: 360, elements: !400)
!400 = !{!401}
!401 = !DISubrange(count: 45)
!402 = !DIGlobalVariableExpression(var: !403, expr: !DIExpression())
!403 = distinct !DIGlobalVariable(name: "reported", scope: !404, file: !3, line: 1826, type: !347, isLocal: true, isDefinition: true)
!404 = distinct !DISubprogram(name: "EftShotTech_UpdateParts", scope: !3, file: !3, line: 1813, type: !405, scopeLine: 1813, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !407, keyInstructions: true)
!405 = !DISubroutineType(types: !406)
!406 = !{null, !6, !9, !47}
!407 = !{!408, !409, !410, !411, !412, !413, !418, !419, !422}
!408 = !DILocalVariable(name: "objId", arg: 1, scope: !404, file: !3, line: 1813, type: !6)
!409 = !DILocalVariable(name: "task", arg: 2, scope: !404, file: !3, line: 1813, type: !9)
!410 = !DILocalVariable(name: "set", arg: 3, scope: !404, file: !3, line: 1813, type: !47)
!411 = !DILocalVariable(name: "w", scope: !404, file: !3, line: 1814, type: !253)
!412 = !DILocalVariable(name: "g", scope: !404, file: !3, line: 1815, type: !6)
!413 = !DILocalVariable(name: "info", scope: !414, file: !3, line: 1819, type: !78)
!414 = distinct !DILexicalBlock(scope: !415, file: !3, line: 1818, column: 36)
!415 = distinct !DILexicalBlock(scope: !416, file: !3, line: 1818, column: 13)
!416 = distinct !DILexicalBlock(scope: !417, file: !3, line: 1817, column: 30)
!417 = distinct !DILexicalBlock(scope: !404, file: !3, line: 1817, column: 5)
!418 = !DILocalVariable(name: "j", scope: !414, file: !3, line: 1820, type: !6)
!419 = !DILocalVariable(name: "res", scope: !420, file: !3, line: 1837, type: !6)
!420 = distinct !DILexicalBlock(scope: !421, file: !3, line: 1836, column: 43)
!421 = distinct !DILexicalBlock(scope: !414, file: !3, line: 1836, column: 13)
!422 = !DILocalVariable(name: "alt", scope: !420, file: !3, line: 1838, type: !6)
!423 = !DIGlobalVariableExpression(var: !424, expr: !DIExpression())
!424 = distinct !DIGlobalVariable(name: "sBigBeam", scope: !87, file: !398, line: 10, type: !425, isLocal: true, isDefinition: true)
!425 = !DICompositeType(tag: DW_TAG_array_type, baseType: !426, size: 57344, elements: !441)
!426 = !DIDerivedType(tag: DW_TAG_typedef, name: "PortBigBeam", file: !398, line: 9, baseType: !427)
!427 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PortBigBeam", file: !398, line: 3, size: 896, elements: !428)
!428 = !{!429, !430, !431, !432, !433, !434, !435, !436, !437}
!429 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !427, file: !398, line: 4, baseType: !53, size: 32)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !427, file: !398, line: 4, baseType: !53, size: 32, offset: 32)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "original", scope: !427, file: !398, line: 4, baseType: !53, size: 32, offset: 64)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "epoch", scope: !427, file: !398, line: 4, baseType: !53, size: 32, offset: 96)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "redirected", scope: !427, file: !398, line: 5, baseType: !8, size: 32, offset: 128)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "tier", scope: !427, file: !398, line: 5, baseType: !8, size: 32, offset: 160)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !427, file: !398, line: 5, baseType: !8, size: 32, offset: 192)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "limit", scope: !427, file: !398, line: 5, baseType: !8, size: 32, offset: 224)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "source", scope: !427, file: !398, line: 8, baseType: !438, size: 640, align: 128, offset: 256)
!438 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 640, elements: !439)
!439 = !{!440}
!440 = !DISubrange(count: 80)
!441 = !{!442}
!442 = !DISubrange(count: 64)
!443 = !DIGlobalVariableExpression(var: !444, expr: !DIExpression())
!444 = distinct !DIGlobalVariable(name: "sBigBeamEpoch", scope: !87, file: !398, line: 11, type: !53, isLocal: true, isDefinition: true)
!445 = !{!446, !447, !448, !449, !450, !496, !497, !502, !503}
!446 = !DILocalVariable(name: "objId", arg: 1, scope: !2, file: !3, line: 420, type: !6)
!447 = !DILocalVariable(name: "task", arg: 2, scope: !2, file: !3, line: 420, type: !9)
!448 = !DILocalVariable(name: "set", arg: 3, scope: !2, file: !3, line: 420, type: !47)
!449 = !DILocalVariable(name: "mode", arg: 4, scope: !2, file: !3, line: 420, type: !6)
!450 = !DILocalVariable(name: "w", scope: !2, file: !3, line: 421, type: !451)
!451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !452, size: 32)
!452 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMulti", file: !11, line: 168, baseType: !453)
!453 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMulti", file: !11, line: 139, size: 12544, elements: !454)
!454 = !{!455, !456, !457, !458, !459, !460, !461, !462, !463, !464, !465, !466, !467, !468, !469, !470, !471, !472, !473, !474, !475, !477, !481, !482, !483, !484, !493, !494}
!455 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !453, file: !11, line: 140, baseType: !6, size: 32)
!456 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !453, file: !11, line: 141, baseType: !96, size: 32, offset: 32)
!457 = !DIDerivedType(tag: DW_TAG_member, name: "homing", scope: !453, file: !11, line: 142, baseType: !96, size: 32, offset: 64)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !453, file: !11, line: 143, baseType: !96, size: 32, offset: 96)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !453, file: !11, line: 144, baseType: !96, size: 32, offset: 128)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !453, file: !11, line: 145, baseType: !96, size: 32, offset: 160)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !453, file: !11, line: 146, baseType: !96, size: 32, offset: 192)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !453, file: !11, line: 147, baseType: !96, size: 32, offset: 224)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !453, file: !11, line: 148, baseType: !96, size: 32, offset: 256)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !453, file: !11, line: 149, baseType: !96, size: 32, offset: 288)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !453, file: !11, line: 150, baseType: !62, size: 64, offset: 320)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !453, file: !11, line: 151, baseType: !31, size: 128, offset: 384)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !453, file: !11, line: 152, baseType: !31, size: 128, offset: 512)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !453, file: !11, line: 153, baseType: !31, size: 128, offset: 640)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !453, file: !11, line: 154, baseType: !31, size: 128, offset: 768)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !453, file: !11, line: 155, baseType: !31, size: 128, offset: 896)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !453, file: !11, line: 156, baseType: !31, size: 128, offset: 1024)
!472 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !453, file: !11, line: 157, baseType: !31, size: 128, offset: 1152)
!473 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !453, file: !11, line: 158, baseType: !143, size: 32, offset: 1280)
!474 = !DIDerivedType(tag: DW_TAG_member, name: "emit", scope: !453, file: !11, line: 159, baseType: !196, size: 5728, offset: 1312)
!475 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !453, file: !11, line: 160, baseType: !476, size: 256, offset: 7040)
!476 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 256, elements: !20)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "unk390", scope: !453, file: !11, line: 161, baseType: !478, size: 512, offset: 7296)
!478 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 512, elements: !479)
!479 = !{!480}
!480 = !DISubrange(count: 4)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "unk3D0", scope: !453, file: !11, line: 162, baseType: !31, size: 128, offset: 7808)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "unk3E0", scope: !453, file: !11, line: 163, baseType: !208, size: 3840, offset: 7936)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !453, file: !11, line: 164, baseType: !212, size: 32, offset: 11776)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "piece", scope: !453, file: !11, line: 165, baseType: !485, size: 640, offset: 11808)
!485 = !DICompositeType(tag: DW_TAG_array_type, baseType: !486, size: 640, elements: !491)
!486 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJPiece", file: !11, line: 104, baseType: !487)
!487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJPiece", file: !11, line: 101, size: 64, elements: !488)
!488 = !{!489, !490}
!489 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !487, file: !11, line: 102, baseType: !6, size: 32)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !487, file: !11, line: 103, baseType: !45, size: 32, offset: 32)
!491 = !{!492}
!492 = !DISubrange(count: 10)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !453, file: !11, line: 166, baseType: !6, size: 32, offset: 12448)
!494 = !DIDerivedType(tag: DW_TAG_member, name: "unk618", scope: !453, file: !11, line: 167, baseType: !495, size: 64, offset: 12480)
!495 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 64, elements: !20)
!496 = !DILocalVariable(name: "g", scope: !2, file: !3, line: 422, type: !6)
!497 = !DILocalVariable(name: "info", scope: !498, file: !3, line: 426, type: !78)
!498 = distinct !DILexicalBlock(scope: !499, file: !3, line: 425, column: 36)
!499 = distinct !DILexicalBlock(scope: !500, file: !3, line: 425, column: 13)
!500 = distinct !DILexicalBlock(scope: !501, file: !3, line: 424, column: 30)
!501 = distinct !DILexicalBlock(scope: !2, file: !3, line: 424, column: 5)
!502 = !DILocalVariable(name: "j", scope: !498, file: !3, line: 427, type: !6)
!503 = !DILocalVariable(name: "res", scope: !504, file: !3, line: 445, type: !6)
!504 = distinct !DILexicalBlock(scope: !505, file: !3, line: 444, column: 61)
!505 = distinct !DILexicalBlock(scope: !506, file: !3, line: 444, column: 21)
!506 = distinct !DILexicalBlock(scope: !507, file: !3, line: 443, column: 43)
!507 = distinct !DILexicalBlock(scope: !498, file: !3, line: 443, column: 13)
!508 = !{i32 7, !"Dwarf Version", i32 4}
!509 = !{i32 2, !"Debug Info Version", i32 3}
!510 = !{i32 1, !"wchar_size", i32 2}
!511 = !{i32 8, !"PIC Level", i32 2}
!512 = !{i32 7, !"uwtable", i32 2}
!513 = !{i32 1, !"MaxTLSAlign", i32 65536}
!514 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!515 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!516 = distinct !DISubprogram(name: "EftFollow_Reset", scope: !3, file: !3, line: 188, type: !517, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !519, keyInstructions: true)
!517 = !DISubroutineType(types: !518)
!518 = !{null, !9}
!519 = !{!520, !521}
!520 = !DILocalVariable(name: "task", arg: 1, scope: !516, file: !3, line: 188, type: !9)
!521 = !DILocalVariable(name: "w", scope: !516, file: !3, line: 189, type: !522)
!522 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !523, size: 32)
!523 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJFollow", file: !3, line: 180, baseType: !524)
!524 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJFollow", file: !3, line: 175, size: 11552, elements: !525)
!525 = !{!526, !527, !531, !535}
!526 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !524, file: !3, line: 176, baseType: !6, size: 32)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !524, file: !3, line: 177, baseType: !528, size: 1024, offset: 32)
!528 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 1024, elements: !529)
!529 = !{!530}
!530 = !DISubrange(count: 128)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "emit", scope: !524, file: !3, line: 178, baseType: !532, size: 10464, offset: 1056)
!532 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 10464, elements: !533)
!533 = !{!534}
!534 = !DISubrange(count: 1308)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !524, file: !3, line: 179, baseType: !212, size: 32, offset: 11520)
!536 = !DILocation(line: 0, scope: !516)
!537 = !DILocation(line: 189, column: 43, scope: !516)
!538 = !DILocation(line: 189, column: 43, scope: !516, atomGroup: 1, atomRank: 2)
!539 = !DILocation(line: 191, column: 14, scope: !540)
!540 = distinct !DILexicalBlock(scope: !516, file: !3, line: 191, column: 9)
!541 = !DILocation(line: 191, column: 20, scope: !540)
!542 = !DILocation(line: 191, column: 20, scope: !540, atomGroup: 2, atomRank: 2)
!543 = !DILocation(line: 191, column: 9, scope: !540, atomGroup: 2, atomRank: 1)
!544 = !DILocation(line: 192, column: 18, scope: !545, atomGroup: 3, atomRank: 2)
!545 = distinct !DILexicalBlock(scope: !540, file: !3, line: 191, column: 29)
!546 = !DILocation(line: 192, column: 18, scope: !545, atomGroup: 3, atomRank: 1)
!547 = !DILocation(line: 193, column: 28, scope: !545)
!548 = !DILocation(line: 193, column: 25, scope: !545)
!549 = !DILocation(line: 193, column: 36, scope: !545)
!550 = !DILocation(line: 193, column: 33, scope: !545)
!551 = !DILocation(line: 193, column: 9, scope: !545)
!552 = !DILocation(line: 194, column: 5, scope: !545)
!553 = !DILocation(line: 195, column: 5, scope: !516)
!554 = !DILocation(line: 196, column: 1, scope: !516, atomGroup: 4, atomRank: 1)
!555 = !DISubprogram(name: "EftEmit_KillAll", scope: !3, file: !3, line: 129, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!556 = !DISubroutineType(types: !557)
!557 = !{null, !47, !558}
!558 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!559 = !DISubprogram(name: "BtlTask_SetDead", scope: !3, file: !3, line: 114, type: !517, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!560 = distinct !DISubprogram(name: "EftFollow_Draw", scope: !3, file: !3, line: 199, type: !517, scopeLine: 199, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !561, keyInstructions: true)
!561 = !{!562}
!562 = !DILocalVariable(name: "task", arg: 1, scope: !560, file: !3, line: 199, type: !9)
!563 = !DILocation(line: 0, scope: !560)
!564 = !DILocation(line: 200, column: 1, scope: !560, atomGroup: 1, atomRank: 1)
!565 = distinct !DISubprogram(name: "EftFollowGroup_Init", scope: !3, file: !3, line: 203, type: !566, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !568, keyInstructions: true)
!566 = !DISubroutineType(types: !567)
!567 = !{null, !9, !242}
!568 = !{!569, !570, !571}
!569 = !DILocalVariable(name: "task", arg: 1, scope: !565, file: !3, line: 203, type: !9)
!570 = !DILocalVariable(name: "src", arg: 2, scope: !565, file: !3, line: 203, type: !242)
!571 = !DILocalVariable(name: "m", scope: !565, file: !3, line: 204, type: !90)
!572 = !DILocation(line: 0, scope: !565)
!573 = !DILocation(line: 204, column: 48, scope: !565)
!574 = !DILocation(line: 204, column: 48, scope: !565, atomGroup: 1, atomRank: 2)
!575 = !DILocation(line: 206, column: 5, scope: !565)
!576 = !DILocation(line: 207, column: 12, scope: !565)
!577 = !DILocation(line: 207, column: 5, scope: !565)
!578 = !DILocation(line: 208, column: 30, scope: !565)
!579 = !DILocation(line: 208, column: 26, scope: !565)
!580 = !DILocation(line: 208, column: 43, scope: !565)
!581 = !DILocation(line: 208, column: 38, scope: !565)
!582 = !DILocation(line: 208, column: 5, scope: !565)
!583 = !DILocation(line: 209, column: 5, scope: !565)
!584 = !DILocation(line: 210, column: 1, scope: !565, atomGroup: 2, atomRank: 1)
!585 = !DISubprogram(name: "EftShot_Nop", scope: !3, file: !3, line: 117, type: !586, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!586 = !DISubroutineType(types: !587)
!587 = !{null, !6}
!588 = !DISubprogram(name: "memset", scope: !3, file: !3, line: 57, type: !589, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!589 = !DISubroutineType(types: !590)
!590 = !{!558, !558, !6, !53}
!591 = !DISubprogram(name: "EftEmit_LoadSet", scope: !3, file: !3, line: 120, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!592 = !DISubroutineType(types: !593)
!593 = !{null, !242, !47, !6, !594, !6, !6}
!594 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!595 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !3, file: !3, line: 83, type: !596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!596 = !DISubroutineType(types: !597)
!597 = !{null, !9, !6, !6}
!598 = distinct !DISubprogram(name: "EftFollowGroup_Term", scope: !3, file: !3, line: 213, type: !517, scopeLine: 213, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !599, keyInstructions: true)
!599 = !{!600}
!600 = !DILocalVariable(name: "task", arg: 1, scope: !598, file: !3, line: 213, type: !9)
!601 = !DILocation(line: 0, scope: !598)
!602 = !DILocation(line: 214, column: 64, scope: !598)
!603 = !DILocation(line: 214, column: 71, scope: !598)
!604 = !DILocation(line: 214, column: 21, scope: !598)
!605 = !DILocation(line: 214, column: 5, scope: !598)
!606 = !DILocation(line: 215, column: 1, scope: !598, atomGroup: 1, atomRank: 1)
!607 = !DISubprogram(name: "EftEmit_FreeSet", scope: !3, file: !3, line: 121, type: !608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!608 = !DISubroutineType(types: !609)
!609 = !{null, !47}
!610 = distinct !DISubprogram(name: "EftFollowGroup_Update", scope: !3, file: !3, line: 218, type: !517, scopeLine: 218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !611, keyInstructions: true)
!611 = !{!612}
!612 = !DILocalVariable(name: "task", arg: 1, scope: !610, file: !3, line: 218, type: !9)
!613 = !DILocation(line: 0, scope: !610)
!614 = !DILocation(line: 219, column: 67, scope: !610)
!615 = !DILocation(line: 219, column: 74, scope: !610)
!616 = !DILocation(line: 219, column: 24, scope: !610)
!617 = !DILocation(line: 219, column: 5, scope: !610)
!618 = !DILocation(line: 220, column: 1, scope: !610, atomGroup: 1, atomRank: 1)
!619 = !DISubprogram(name: "EftEmit_BeginFrame", scope: !3, file: !3, line: 122, type: !608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!620 = distinct !DISubprogram(name: "EftFollowGroup_Reset", scope: !3, file: !3, line: 223, type: !517, scopeLine: 223, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !621, keyInstructions: true)
!621 = !{!622}
!622 = !DILocalVariable(name: "task", arg: 1, scope: !620, file: !3, line: 223, type: !9)
!623 = !DILocation(line: 0, scope: !620)
!624 = !DILocation(line: 224, column: 1, scope: !620, atomGroup: 1, atomRank: 1)
!625 = distinct !DISubprogram(name: "EftMulti_AllocPiece", scope: !3, file: !3, line: 229, type: !626, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !630, keyInstructions: true)
!626 = !DISubroutineType(types: !627)
!627 = !{!628, !629}
!628 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !486, size: 64)
!629 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !452, size: 64)
!630 = !{!631, !632, !633}
!631 = !DILocalVariable(name: "w", arg: 1, scope: !625, file: !3, line: 229, type: !629)
!632 = !DILocalVariable(name: "i", scope: !625, file: !3, line: 230, type: !6)
!633 = !DILocalVariable(name: "p", scope: !625, file: !3, line: 232, type: !634)
!634 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !486, size: 32)
!635 = !DILocation(line: 0, scope: !625)
!636 = !DILocation(line: 232, column: 39, scope: !625)
!637 = !DILocation(line: 232, column: 36, scope: !625, atomGroup: 1, atomRank: 2)
!638 = !DILocation(line: 235, column: 16, scope: !639)
!639 = distinct !DILexicalBlock(scope: !640, file: !3, line: 235, column: 13)
!640 = distinct !DILexicalBlock(scope: !641, file: !3, line: 234, column: 35)
!641 = distinct !DILexicalBlock(scope: !625, file: !3, line: 234, column: 5)
!642 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 5, atomRank: 2)
!643 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 5, atomRank: 1)
!644 = !DILocation(line: 236, column: 22, scope: !645, atomGroup: 6, atomRank: 1)
!645 = distinct !DILexicalBlock(scope: !639, file: !3, line: 235, column: 24)
!646 = !DILocation(line: 237, column: 20, scope: !645, atomGroup: 7, atomRank: 2)
!647 = !DILocation(line: 237, column: 13, scope: !645, atomGroup: 7, atomRank: 1)
!648 = !DILocation(line: 234, column: 31, scope: !641, atomGroup: 9, atomRank: 2)
!649 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 87, atomRank: 2)
!650 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 87, atomRank: 1)
!651 = !DILocation(line: 234, column: 31, scope: !641, atomGroup: 89, atomRank: 2)
!652 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 92, atomRank: 2)
!653 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 92, atomRank: 1)
!654 = !DILocation(line: 234, column: 31, scope: !641, atomGroup: 94, atomRank: 2)
!655 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 97, atomRank: 2)
!656 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 97, atomRank: 1)
!657 = !DILocation(line: 234, column: 31, scope: !641, atomGroup: 99, atomRank: 2)
!658 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 102, atomRank: 2)
!659 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 102, atomRank: 1)
!660 = !DILocation(line: 234, column: 31, scope: !641, atomGroup: 104, atomRank: 2)
!661 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 107, atomRank: 2)
!662 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 107, atomRank: 1)
!663 = !DILocation(line: 234, column: 31, scope: !641, atomGroup: 109, atomRank: 2)
!664 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 112, atomRank: 2)
!665 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 112, atomRank: 1)
!666 = !DILocation(line: 234, column: 31, scope: !641, atomGroup: 114, atomRank: 2)
!667 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 117, atomRank: 2)
!668 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 117, atomRank: 1)
!669 = !DILocation(line: 234, column: 31, scope: !641, atomGroup: 119, atomRank: 2)
!670 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 122, atomRank: 2)
!671 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 122, atomRank: 1)
!672 = !DILocation(line: 234, column: 31, scope: !641, atomGroup: 124, atomRank: 2)
!673 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 127, atomRank: 2)
!674 = !DILocation(line: 235, column: 18, scope: !639, atomGroup: 127, atomRank: 1)
!675 = !DILocation(line: 241, column: 1, scope: !625, atomGroup: 12, atomRank: 1)
!676 = distinct !DISubprogram(name: "EftMulti_FirePiece", scope: !3, file: !3, line: 244, type: !677, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !679, keyInstructions: true)
!677 = !DISubroutineType(types: !678)
!678 = !{null, !6, !9}
!679 = !{!680, !681, !682, !705, !707, !708, !709, !710, !711, !712, !721, !722, !723, !727}
!680 = !DILocalVariable(name: "objId", arg: 1, scope: !676, file: !3, line: 244, type: !6)
!681 = !DILocalVariable(name: "task", arg: 2, scope: !676, file: !3, line: 244, type: !9)
!682 = !DILocalVariable(name: "arg", scope: !676, file: !3, line: 245, type: !683)
!683 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJPieceArg", file: !11, line: 127, baseType: !684)
!684 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJPieceArg", file: !11, line: 107, size: 768, elements: !685)
!685 = !{!686, !687, !688, !689, !690, !691, !692, !693, !694, !695, !696, !697, !698, !699, !700, !701, !702, !703, !704}
!686 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !684, file: !11, line: 108, baseType: !143, size: 32)
!687 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !684, file: !11, line: 109, baseType: !212, size: 32, offset: 32)
!688 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !684, file: !11, line: 110, baseType: !31, size: 128, align: 128, offset: 128)
!689 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !684, file: !11, line: 111, baseType: !31, size: 128, offset: 256)
!690 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !684, file: !11, line: 112, baseType: !96, size: 32, offset: 384)
!691 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !684, file: !11, line: 113, baseType: !96, size: 32, offset: 416)
!692 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !684, file: !11, line: 114, baseType: !96, size: 32, offset: 448)
!693 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !684, file: !11, line: 115, baseType: !96, size: 32, offset: 480)
!694 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !684, file: !11, line: 116, baseType: !96, size: 32, offset: 512)
!695 = !DIDerivedType(tag: DW_TAG_member, name: "homing", scope: !684, file: !11, line: 117, baseType: !96, size: 32, offset: 544)
!696 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !684, file: !11, line: 118, baseType: !96, size: 32, offset: 576)
!697 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !684, file: !11, line: 119, baseType: !96, size: 32, offset: 608)
!698 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !684, file: !11, line: 120, baseType: !96, size: 32, offset: 640)
!699 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !684, file: !11, line: 121, baseType: !15, size: 8, offset: 672)
!700 = !DIDerivedType(tag: DW_TAG_member, name: "unk55", scope: !684, file: !11, line: 122, baseType: !15, size: 8, offset: 680)
!701 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !684, file: !11, line: 123, baseType: !15, size: 8, offset: 688)
!702 = !DIDerivedType(tag: DW_TAG_member, name: "unk57", scope: !684, file: !11, line: 124, baseType: !15, size: 8, offset: 696)
!703 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !684, file: !11, line: 125, baseType: !6, size: 32, offset: 704)
!704 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !684, file: !11, line: 126, baseType: !6, size: 32, offset: 736)
!705 = !DILocalVariable(name: "parent", scope: !676, file: !3, line: 246, type: !706)
!706 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!707 = !DILocalVariable(name: "w", scope: !676, file: !3, line: 247, type: !451)
!708 = !DILocalVariable(name: "mgr", scope: !676, file: !3, line: 248, type: !98)
!709 = !DILocalVariable(name: "src", scope: !676, file: !3, line: 249, type: !143)
!710 = !DILocalVariable(name: "piece", scope: !676, file: !3, line: 250, type: !634)
!711 = !DILocalVariable(name: "h", scope: !676, file: !3, line: 251, type: !45)
!712 = !DILocalVariable(name: "m", scope: !713, file: !3, line: 301, type: !715)
!713 = distinct !DILexicalBlock(scope: !714, file: !3, line: 300, column: 12)
!714 = distinct !DILexicalBlock(scope: !676, file: !3, line: 261, column: 9)
!715 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !32, line: 27, baseType: !716)
!716 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !32, line: 25, size: 512, elements: !717)
!717 = !{!718}
!718 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !716, file: !32, line: 26, baseType: !719, size: 512)
!719 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 512, elements: !720)
!720 = !{!480, !480}
!721 = !DILocalVariable(name: "rot", scope: !713, file: !3, line: 302, type: !31)
!722 = !DILocalVariable(name: "d", scope: !713, file: !3, line: 303, type: !31)
!723 = !DILocalVariable(name: "__r2l1", scope: !724, file: !3, line: 336, type: !36)
!724 = distinct !DILexicalBlock(scope: !725, file: !3, line: 336, column: 10)
!725 = distinct !DILexicalBlock(scope: !726, file: !3, line: 334, column: 32)
!726 = distinct !DILexicalBlock(scope: !676, file: !3, line: 334, column: 9)
!727 = !DILocalVariable(name: "__r2l2", scope: !724, file: !3, line: 336, type: !45)
!728 = distinct !DIAssignID()
!729 = !DILocation(line: 0, scope: !676)
!730 = distinct !DIAssignID()
!731 = !DILocation(line: 0, scope: !713)
!732 = distinct !DIAssignID()
!733 = distinct !DIAssignID()
!734 = !DILocation(line: 245, column: 5, scope: !676)
!735 = !DILocation(line: 246, column: 40, scope: !676, atomGroup: 1, atomRank: 3)
!736 = !DILocation(line: 246, column: 40, scope: !676, atomGroup: 1, atomRank: 2)
!737 = !DILocation(line: 247, column: 41, scope: !676)
!738 = !DILocation(line: 247, column: 41, scope: !676, atomGroup: 2, atomRank: 2)
!739 = !DILocation(line: 248, column: 48, scope: !676)
!740 = !DILocation(line: 248, column: 48, scope: !676, atomGroup: 3, atomRank: 2)
!741 = !DILocation(line: 249, column: 39, scope: !676)
!742 = !DILocation(line: 249, column: 39, scope: !676, atomGroup: 4, atomRank: 2)
!743 = !DILocation(line: 250, column: 60, scope: !676)
!744 = !DILocation(line: 0, scope: !625, inlinedAt: !745)
!745 = distinct !DILocation(line: 250, column: 40, scope: !676)
!746 = !DILocation(line: 232, column: 39, scope: !625, inlinedAt: !745)
!747 = !DILocation(line: 232, column: 36, scope: !625, inlinedAt: !745, atomGroup: 1, atomRank: 2)
!748 = !DILocation(line: 235, column: 16, scope: !639, inlinedAt: !745)
!749 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 5, atomRank: 2)
!750 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 5, atomRank: 1)
!751 = !DILocation(line: 236, column: 22, scope: !645, inlinedAt: !745, atomGroup: 6, atomRank: 1)
!752 = !DILocation(line: 237, column: 20, scope: !645, inlinedAt: !745, atomGroup: 7, atomRank: 2)
!753 = !DILocation(line: 237, column: 13, scope: !645, inlinedAt: !745, atomGroup: 7, atomRank: 1)
!754 = !DILocation(line: 234, column: 31, scope: !641, inlinedAt: !745, atomGroup: 9, atomRank: 2)
!755 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 87, atomRank: 2)
!756 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 87, atomRank: 1)
!757 = !DILocation(line: 234, column: 31, scope: !641, inlinedAt: !745, atomGroup: 89, atomRank: 2)
!758 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 92, atomRank: 2)
!759 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 92, atomRank: 1)
!760 = !DILocation(line: 234, column: 31, scope: !641, inlinedAt: !745, atomGroup: 94, atomRank: 2)
!761 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 97, atomRank: 2)
!762 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 97, atomRank: 1)
!763 = !DILocation(line: 234, column: 31, scope: !641, inlinedAt: !745, atomGroup: 99, atomRank: 2)
!764 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 102, atomRank: 2)
!765 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 102, atomRank: 1)
!766 = !DILocation(line: 234, column: 31, scope: !641, inlinedAt: !745, atomGroup: 104, atomRank: 2)
!767 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 107, atomRank: 2)
!768 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 107, atomRank: 1)
!769 = !DILocation(line: 234, column: 31, scope: !641, inlinedAt: !745, atomGroup: 109, atomRank: 2)
!770 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 112, atomRank: 2)
!771 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 112, atomRank: 1)
!772 = !DILocation(line: 234, column: 31, scope: !641, inlinedAt: !745, atomGroup: 114, atomRank: 2)
!773 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 117, atomRank: 2)
!774 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 117, atomRank: 1)
!775 = !DILocation(line: 234, column: 31, scope: !641, inlinedAt: !745, atomGroup: 119, atomRank: 2)
!776 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 122, atomRank: 2)
!777 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 122, atomRank: 1)
!778 = !DILocation(line: 234, column: 31, scope: !641, inlinedAt: !745, atomGroup: 124, atomRank: 2)
!779 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 127, atomRank: 2)
!780 = !DILocation(line: 235, column: 18, scope: !639, inlinedAt: !745, atomGroup: 127, atomRank: 1)
!781 = !DILocation(line: 250, column: 40, scope: !676, atomGroup: 5, atomRank: 2)
!782 = !DILocation(line: 253, column: 15, scope: !783, atomGroup: 6, atomRank: 2)
!783 = distinct !DILexicalBlock(scope: !676, file: !3, line: 253, column: 9)
!784 = !DILocation(line: 253, column: 15, scope: !783, atomGroup: 6, atomRank: 1)
!785 = !DILocation(line: 257, column: 17, scope: !676)
!786 = !DILocation(line: 257, column: 17, scope: !676, atomGroup: 8, atomRank: 2)
!787 = !DILocation(line: 257, column: 35, scope: !676)
!788 = !DILocation(line: 257, column: 40, scope: !676)
!789 = !DILocation(line: 257, column: 40, scope: !676, atomGroup: 8, atomRank: 2)
!790 = !DILocation(line: 257, column: 57, scope: !676)
!791 = !DILocation(line: 257, column: 57, scope: !676, atomGroup: 8, atomRank: 2)
!792 = !DILocation(line: 257, column: 79, scope: !676)
!793 = !DILocation(line: 257, column: 64, scope: !676)
!794 = !DILocation(line: 257, column: 84, scope: !676, atomGroup: 8, atomRank: 2)
!795 = !DILocation(line: 258, column: 19, scope: !676)
!796 = !DILocation(line: 258, column: 19, scope: !676, atomGroup: 8, atomRank: 2)
!797 = !DILocation(line: 258, column: 64, scope: !676, atomGroup: 8, atomRank: 2)
!798 = !DILocation(line: 256, column: 11, scope: !676, atomGroup: 8, atomRank: 1)
!799 = distinct !DIAssignID()
!800 = distinct !DIAssignID()
!801 = distinct !DIAssignID()
!802 = distinct !DIAssignID()
!803 = distinct !DIAssignID()
!804 = distinct !DIAssignID()
!805 = distinct !DIAssignID()
!806 = distinct !DIAssignID()
!807 = distinct !DIAssignID()
!808 = distinct !DIAssignID()
!809 = distinct !DIAssignID()
!810 = distinct !DIAssignID()
!811 = distinct !DIAssignID()
!812 = distinct !DIAssignID()
!813 = distinct !DIAssignID()
!814 = distinct !DIAssignID()
!815 = distinct !DIAssignID()
!816 = distinct !DIAssignID()
!817 = distinct !DIAssignID()
!818 = distinct !DIAssignID()
!819 = distinct !DIAssignID()
!820 = distinct !DIAssignID()
!821 = distinct !DIAssignID()
!822 = distinct !DIAssignID()
!823 = distinct !DIAssignID()
!824 = distinct !DIAssignID()
!825 = !DILocation(line: 260, column: 29, scope: !676)
!826 = !DILocation(line: 260, column: 25, scope: !676)
!827 = !DILocation(line: 260, column: 5, scope: !676)
!828 = !DILocation(line: 261, column: 12, scope: !714)
!829 = !DILocation(line: 261, column: 18, scope: !714)
!830 = !DILocation(line: 261, column: 18, scope: !714, atomGroup: 9, atomRank: 2)
!831 = !DILocation(line: 261, column: 18, scope: !714, atomGroup: 9, atomRank: 1)
!832 = !DILocation(line: 262, column: 19, scope: !833, atomGroup: 10, atomRank: 1)
!833 = distinct !DILexicalBlock(scope: !714, file: !3, line: 261, column: 27)
!834 = distinct !DIAssignID()
!835 = !DILocation(line: 263, column: 22, scope: !833)
!836 = !DILocation(line: 263, column: 27, scope: !833, atomGroup: 11, atomRank: 3)
!837 = !DILocation(line: 263, column: 9, scope: !833, atomGroup: 11, atomRank: 1)
!838 = !DILocation(line: 265, column: 23, scope: !839, atomGroup: 12, atomRank: 1)
!839 = distinct !DILexicalBlock(scope: !833, file: !3, line: 263, column: 31)
!840 = distinct !DIAssignID()
!841 = !DILocation(line: 266, column: 20, scope: !842)
!842 = distinct !DILexicalBlock(scope: !839, file: !3, line: 266, column: 17)
!843 = !DILocation(line: 266, column: 26, scope: !842, atomGroup: 13, atomRank: 2)
!844 = !DILocation(line: 0, scope: !842)
!845 = distinct !DIAssignID()
!846 = !DILocation(line: 271, column: 26, scope: !847, atomGroup: 16, atomRank: 1)
!847 = distinct !DILexicalBlock(scope: !839, file: !3, line: 271, column: 17)
!848 = !DILocation(line: 0, scope: !847)
!849 = distinct !DIAssignID()
!850 = !DILocation(line: 276, column: 16, scope: !839)
!851 = !DILocation(line: 276, column: 22, scope: !839, atomGroup: 19, atomRank: 1)
!852 = !DILocation(line: 277, column: 13, scope: !839, atomGroup: 20, atomRank: 1)
!853 = !DILocation(line: 279, column: 23, scope: !839, atomGroup: 21, atomRank: 1)
!854 = distinct !DIAssignID()
!855 = !DILocation(line: 280, column: 28, scope: !839)
!856 = !DILocation(line: 280, column: 38, scope: !839, atomGroup: 22, atomRank: 3)
!857 = !DILocation(line: 280, column: 38, scope: !839, atomGroup: 22, atomRank: 2)
!858 = !DILocation(line: 280, column: 23, scope: !839, atomGroup: 22, atomRank: 1)
!859 = distinct !DIAssignID()
!860 = !DILocation(line: 281, column: 16, scope: !839)
!861 = !DILocation(line: 281, column: 22, scope: !839, atomGroup: 23, atomRank: 1)
!862 = !DILocation(line: 282, column: 13, scope: !839, atomGroup: 24, atomRank: 1)
!863 = !DILocation(line: 284, column: 20, scope: !864)
!864 = distinct !DILexicalBlock(scope: !839, file: !3, line: 284, column: 17)
!865 = !DILocation(line: 284, column: 26, scope: !864, atomGroup: 25, atomRank: 2)
!866 = !DILocation(line: 0, scope: !864)
!867 = distinct !DIAssignID()
!868 = !DILocation(line: 289, column: 23, scope: !839, atomGroup: 28, atomRank: 1)
!869 = distinct !DIAssignID()
!870 = !DILocation(line: 290, column: 38, scope: !839, atomGroup: 29, atomRank: 3)
!871 = !DILocation(line: 290, column: 38, scope: !839, atomGroup: 29, atomRank: 2)
!872 = !DILocation(line: 290, column: 23, scope: !839, atomGroup: 29, atomRank: 1)
!873 = distinct !DIAssignID()
!874 = !DILocation(line: 291, column: 16, scope: !839)
!875 = !DILocation(line: 291, column: 22, scope: !839, atomGroup: 30, atomRank: 1)
!876 = !DILocation(line: 292, column: 13, scope: !839, atomGroup: 31, atomRank: 1)
!877 = !DILocation(line: 294, column: 23, scope: !839, atomGroup: 32, atomRank: 1)
!878 = distinct !DIAssignID()
!879 = !DILocation(line: 295, column: 23, scope: !839, atomGroup: 33, atomRank: 1)
!880 = distinct !DIAssignID()
!881 = !DILocation(line: 296, column: 28, scope: !839)
!882 = !DILocation(line: 296, column: 34, scope: !839, atomGroup: 34, atomRank: 2)
!883 = !DILocation(line: 296, column: 23, scope: !839, atomGroup: 34, atomRank: 1)
!884 = distinct !DIAssignID()
!885 = !DILocation(line: 297, column: 16, scope: !839)
!886 = !DILocation(line: 297, column: 22, scope: !839, atomGroup: 35, atomRank: 1)
!887 = !DILocation(line: 298, column: 13, scope: !839, atomGroup: 36, atomRank: 1)
!888 = !DILocation(line: 301, column: 9, scope: !713)
!889 = !DILocation(line: 302, column: 9, scope: !713)
!890 = !DILocation(line: 303, column: 9, scope: !713)
!891 = !DILocation(line: 305, column: 19, scope: !713, atomGroup: 37, atomRank: 1)
!892 = distinct !DIAssignID()
!893 = !DILocation(line: 306, column: 19, scope: !713, atomGroup: 38, atomRank: 1)
!894 = distinct !DIAssignID()
!895 = !DILocation(line: 307, column: 33, scope: !713)
!896 = !DILocation(line: 307, column: 29, scope: !713)
!897 = !DILocation(line: 307, column: 9, scope: !713)
!898 = !DILocation(line: 308, column: 9, scope: !713)
!899 = !DILocation(line: 309, column: 9, scope: !713)
!900 = !DILocation(line: 310, column: 34, scope: !713)
!901 = !DILocation(line: 310, column: 29, scope: !713)
!902 = !DILocation(line: 310, column: 9, scope: !713)
!903 = !DILocation(line: 311, column: 26, scope: !713)
!904 = !DILocation(line: 311, column: 22, scope: !713)
!905 = !DILocation(line: 311, column: 37, scope: !713)
!906 = !DILocation(line: 311, column: 33, scope: !713)
!907 = !DILocation(line: 311, column: 9, scope: !713)
!908 = !DILocation(line: 312, column: 9, scope: !713)
!909 = !DILocation(line: 313, column: 9, scope: !713)
!910 = !DILocation(line: 314, column: 35, scope: !713)
!911 = !DILocation(line: 314, column: 41, scope: !713)
!912 = !DILocation(line: 314, column: 38, scope: !713)
!913 = !DILocation(line: 314, column: 21, scope: !713)
!914 = !DILocation(line: 314, column: 44, scope: !713, atomGroup: 39, atomRank: 2)
!915 = !DILocation(line: 314, column: 19, scope: !713, atomGroup: 39, atomRank: 1)
!916 = distinct !DIAssignID()
!917 = !DILocation(line: 315, column: 22, scope: !713)
!918 = !DILocation(line: 315, column: 27, scope: !713, atomGroup: 40, atomRank: 3)
!919 = !DILocation(line: 315, column: 9, scope: !713, atomGroup: 40, atomRank: 1)
!920 = !DILocation(line: 319, column: 23, scope: !921, atomGroup: 41, atomRank: 1)
!921 = distinct !DILexicalBlock(scope: !713, file: !3, line: 315, column: 31)
!922 = distinct !DIAssignID()
!923 = !DILocation(line: 320, column: 13, scope: !921, atomGroup: 42, atomRank: 1)
!924 = !DILocation(line: 322, column: 23, scope: !921, atomGroup: 43, atomRank: 1)
!925 = distinct !DIAssignID()
!926 = !DILocation(line: 323, column: 13, scope: !921, atomGroup: 44, atomRank: 1)
!927 = !DILocation(line: 325, column: 5, scope: !714)
!928 = !DILocation(line: 326, column: 9, scope: !676, atomGroup: 45, atomRank: 3)
!929 = !DILocation(line: 326, column: 9, scope: !676, atomGroup: 45, atomRank: 2)
!930 = !DILocation(line: 327, column: 12, scope: !676)
!931 = !DILocation(line: 327, column: 14, scope: !676, atomGroup: 46, atomRank: 1)
!932 = !DILocation(line: 328, column: 11, scope: !933, atomGroup: 47, atomRank: 2)
!933 = distinct !DILexicalBlock(scope: !676, file: !3, line: 328, column: 9)
!934 = !DILocation(line: 328, column: 11, scope: !933, atomGroup: 47, atomRank: 1)
!935 = !DILocation(line: 331, column: 14, scope: !936)
!936 = distinct !DILexicalBlock(scope: !676, file: !3, line: 331, column: 9)
!937 = !DILocation(line: 331, column: 19, scope: !936)
!938 = !DILocation(line: 331, column: 22, scope: !936, atomGroup: 49, atomRank: 2)
!939 = !DILocation(line: 331, column: 22, scope: !936, atomGroup: 49, atomRank: 1)
!940 = !DILocation(line: 332, column: 37, scope: !941)
!941 = distinct !DILexicalBlock(scope: !936, file: !3, line: 331, column: 32)
!942 = !DILocation(line: 332, column: 32, scope: !941)
!943 = !DILocation(line: 332, column: 9, scope: !941)
!944 = !DILocation(line: 334, column: 14, scope: !726)
!945 = !DILocation(line: 334, column: 19, scope: !726)
!946 = !DILocation(line: 333, column: 5, scope: !941)
!947 = !DILocation(line: 334, column: 22, scope: !726, atomGroup: 50, atomRank: 2)
!948 = !DILocation(line: 334, column: 22, scope: !726, atomGroup: 50, atomRank: 1)
!949 = !DILocation(line: 335, column: 36, scope: !725)
!950 = !DILocation(line: 335, column: 29, scope: !725)
!951 = !DILocation(line: 335, column: 44, scope: !725)
!952 = !DILocation(line: 335, column: 39, scope: !725)
!953 = !DILocation(line: 335, column: 9, scope: !725)
!954 = !DILocation(line: 336, column: 40, scope: !724)
!955 = !DILocation(line: 336, column: 35, scope: !724)
!956 = !DILocation(line: 336, column: 52, scope: !724)
!957 = !DILocation(line: 336, column: 66, scope: !724)
!958 = !DILocation(line: 336, column: 82, scope: !724)
!959 = !DILocation(line: 336, column: 99, scope: !724, atomGroup: 51, atomRank: 2)
!960 = !DILocation(line: 0, scope: !724)
!961 = !DILocation(line: 336, column: 149, scope: !724, atomGroup: 52, atomRank: 2)
!962 = !DILocation(line: 336, column: 169, scope: !724)
!963 = !DILocation(line: 336, column: 153, scope: !724)
!964 = !DILocation(line: 337, column: 5, scope: !725)
!965 = !DILocation(line: 338, column: 18, scope: !676)
!966 = !DILocation(line: 338, column: 18, scope: !676, atomGroup: 53, atomRank: 2)
!967 = !DILocation(line: 338, column: 18, scope: !676, atomGroup: 53, atomRank: 1)
!968 = !DILocation(line: 339, column: 8, scope: !676)
!969 = !DILocation(line: 339, column: 13, scope: !676)
!970 = !DILocation(line: 339, column: 13, scope: !676, atomGroup: 54, atomRank: 2)
!971 = !DILocation(line: 339, column: 13, scope: !676, atomGroup: 54, atomRank: 1)
!972 = !DILocation(line: 340, column: 26, scope: !973)
!973 = distinct !DILexicalBlock(scope: !676, file: !3, line: 340, column: 9)
!974 = !DILocation(line: 340, column: 31, scope: !973)
!975 = !DILocation(line: 340, column: 21, scope: !973)
!976 = !DILocation(line: 340, column: 18, scope: !973, atomGroup: 55, atomRank: 2)
!977 = !DILocation(line: 340, column: 18, scope: !973, atomGroup: 55, atomRank: 1)
!978 = !DILocation(line: 341, column: 29, scope: !979, atomGroup: 56, atomRank: 2)
!979 = distinct !DILexicalBlock(scope: !980, file: !3, line: 341, column: 13)
!980 = distinct !DILexicalBlock(scope: !973, file: !3, line: 340, column: 38)
!981 = !DILocation(line: 341, column: 29, scope: !979, atomGroup: 56, atomRank: 1)
!982 = !DILocation(line: 342, column: 39, scope: !983)
!983 = distinct !DILexicalBlock(scope: !979, file: !3, line: 341, column: 35)
!984 = !DILocation(line: 342, column: 32, scope: !983)
!985 = !DILocation(line: 342, column: 13, scope: !983)
!986 = !DILocation(line: 343, column: 9, scope: !983)
!987 = !DILocation(line: 344, column: 18, scope: !980)
!988 = !DILocation(line: 344, column: 18, scope: !980, atomGroup: 57, atomRank: 2)
!989 = !DILocation(line: 344, column: 18, scope: !980, atomGroup: 57, atomRank: 1)
!990 = !DILocation(line: 345, column: 5, scope: !980)
!991 = !DILocation(line: 346, column: 1, scope: !676)
!992 = !DILocation(line: 346, column: 1, scope: !676, atomGroup: 58, atomRank: 1)
!993 = !DISubprogram(name: "BtlTask_GetParent", scope: !3, file: !3, line: 113, type: !994, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!994 = !DISubroutineType(types: !995)
!995 = !{!9, !9}
!996 = !DISubprogram(name: "Vec4_Copy", scope: !3, file: !3, line: 63, type: !997, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!997 = !DISubroutineType(types: !998)
!998 = !{null, !558, !558}
!999 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !3, file: !3, line: 69, type: !1000, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1000 = !DISubroutineType(types: !1001)
!1001 = !{null, !1002}
!1002 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !715, size: 64)
!1003 = !DISubprogram(name: "BtlCharApi_GetRot", scope: !3, file: !3, line: 87, type: !1004, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1004 = !DISubroutineType(types: !1005)
!1005 = !{null, !6, !1006}
!1006 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!1007 = !DISubprogram(name: "Mtx_RotateY", scope: !3, file: !3, line: 71, type: !1008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1008 = !DISubroutineType(types: !1009)
!1009 = !{null, !1002, !1002, !96}
!1010 = !DISubprogram(name: "Vec3_Sub", scope: !3, file: !3, line: 66, type: !1011, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1011 = !DISubroutineType(types: !1012)
!1012 = !{null, !558, !558, !558}
!1013 = !DISubprogram(name: "Mtx_MulVec4", scope: !3, file: !3, line: 70, type: !1014, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1014 = !DISubroutineType(types: !1015)
!1015 = !{null, !1006, !1002, !1006}
!1016 = !DISubprogram(name: "Vec3_Normalize", scope: !3, file: !3, line: 68, type: !997, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1017 = !DISubprogram(name: "Port_atan2f", scope: !3, file: !3, line: 59, type: !1018, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1018 = !DISubroutineType(types: !1019)
!1019 = !{!36, !96, !96}
!1020 = !DISubprogram(name: "EftDisc_Create", scope: !3, file: !3, line: 158, type: !1021, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1021 = !DISubroutineType(types: !1022)
!1022 = !{!558, !1023}
!1023 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !683, size: 64)
!1024 = !DISubprogram(name: "EftDisc_SetModelTex", scope: !3, file: !3, line: 168, type: !1025, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1025 = !DISubroutineType(types: !1026)
!1026 = !{null, !558, !558, !6, !6}
!1027 = !DISubprogram(name: "Port_Rand", scope: !3, file: !3, line: 58, type: !1028, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1028 = !DISubroutineType(types: !1029)
!1029 = !{!6}
!1030 = !DISubprogram(name: "EftDisc_SetSpin", scope: !3, file: !3, line: 166, type: !1031, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1031 = !DISubroutineType(types: !1032)
!1032 = !{null, !558, !96}
!1033 = !DISubprogram(name: "EftDisc_SetLastHit", scope: !3, file: !3, line: 169, type: !1034, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1034 = !DISubroutineType(types: !1035)
!1035 = !{null, !558, !6}
!1036 = distinct !DISubprogram(name: "EftMulti_UpdatePieces", scope: !3, file: !3, line: 349, type: !1037, scopeLine: 349, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1039, keyInstructions: true)
!1037 = !DISubroutineType(types: !1038)
!1038 = !{!6, !6, !9}
!1039 = !{!1040, !1041, !1042, !1043, !1044, !1045, !1046, !1047, !1048}
!1040 = !DILocalVariable(name: "objId", arg: 1, scope: !1036, file: !3, line: 349, type: !6)
!1041 = !DILocalVariable(name: "task", arg: 2, scope: !1036, file: !3, line: 349, type: !9)
!1042 = !DILocalVariable(name: "w", scope: !1036, file: !3, line: 350, type: !451)
!1043 = !DILocalVariable(name: "fire", scope: !1036, file: !3, line: 351, type: !6)
!1044 = !DILocalVariable(name: "release", scope: !1036, file: !3, line: 352, type: !6)
!1045 = !DILocalVariable(name: "alive", scope: !1036, file: !3, line: 353, type: !6)
!1046 = !DILocalVariable(name: "done", scope: !1036, file: !3, line: 354, type: !6)
!1047 = !DILocalVariable(name: "i", scope: !1036, file: !3, line: 355, type: !6)
!1048 = !DILocalVariable(name: "p", scope: !1036, file: !3, line: 356, type: !634)
!1049 = !DILocation(line: 0, scope: !1036)
!1050 = !DILocation(line: 350, column: 41, scope: !1036)
!1051 = !DILocation(line: 350, column: 41, scope: !1036, atomGroup: 1, atomRank: 2)
!1052 = !DILocation(line: 358, column: 9, scope: !1053)
!1053 = distinct !DILexicalBlock(scope: !1036, file: !3, line: 358, column: 9)
!1054 = !DILocation(line: 358, column: 9, scope: !1053, atomGroup: 5, atomRank: 2)
!1055 = !DILocation(line: 358, column: 9, scope: !1053, atomGroup: 5, atomRank: 1)
!1056 = !DILocation(line: 360, column: 16, scope: !1057)
!1057 = distinct !DILexicalBlock(scope: !1053, file: !3, line: 360, column: 16)
!1058 = !DILocation(line: 360, column: 16, scope: !1057, atomGroup: 7, atomRank: 2)
!1059 = !DILocation(line: 360, column: 16, scope: !1057, atomGroup: 7, atomRank: 1)
!1060 = !DILocation(line: 362, column: 17, scope: !1061)
!1061 = distinct !DILexicalBlock(scope: !1057, file: !3, line: 362, column: 16)
!1062 = !DILocation(line: 362, column: 17, scope: !1061, atomGroup: 9, atomRank: 2)
!1063 = !DILocation(line: 362, column: 47, scope: !1061, atomGroup: 9, atomRank: 1)
!1064 = !DILocation(line: 362, column: 51, scope: !1061)
!1065 = !DILocation(line: 362, column: 51, scope: !1061, atomGroup: 10, atomRank: 2)
!1066 = !DILocation(line: 362, column: 47, scope: !1061, atomGroup: 10, atomRank: 1)
!1067 = !DILocation(line: 363, column: 16, scope: !1068)
!1068 = distinct !DILexicalBlock(scope: !1061, file: !3, line: 362, column: 82)
!1069 = !DILocation(line: 363, column: 46, scope: !1068, atomGroup: 11, atomRank: 3)
!1070 = !DILocation(line: 364, column: 5, scope: !1068)
!1071 = !DILocation(line: 365, column: 12, scope: !1072)
!1072 = distinct !DILexicalBlock(scope: !1036, file: !3, line: 365, column: 9)
!1073 = !DILocation(line: 365, column: 18, scope: !1072)
!1074 = !DILocation(line: 365, column: 18, scope: !1072, atomGroup: 12, atomRank: 2)
!1075 = !DILocation(line: 365, column: 18, scope: !1072, atomGroup: 12, atomRank: 1)
!1076 = !DILocation(line: 365, column: 18, scope: !1072, atomGroup: 132, atomRank: 2)
!1077 = !DILocation(line: 365, column: 18, scope: !1072, atomGroup: 132, atomRank: 1)
!1078 = !DILocation(line: 385, column: 52, scope: !1079)
!1079 = distinct !DILexicalBlock(scope: !1080, file: !3, line: 384, column: 19)
!1080 = distinct !DILexicalBlock(scope: !1081, file: !3, line: 384, column: 13)
!1081 = distinct !DILexicalBlock(scope: !1072, file: !3, line: 383, column: 12)
!1082 = !DILocation(line: 385, column: 48, scope: !1079)
!1083 = !DILocation(line: 385, column: 13, scope: !1079)
!1084 = !DILocation(line: 387, column: 13, scope: !1085, atomGroup: 134, atomRank: 1)
!1085 = distinct !DILexicalBlock(scope: !1081, file: !3, line: 387, column: 13)
!1086 = !DILocation(line: 367, column: 13, scope: !1087)
!1087 = distinct !DILexicalBlock(scope: !1088, file: !3, line: 366, column: 19)
!1088 = distinct !DILexicalBlock(scope: !1089, file: !3, line: 366, column: 13)
!1089 = distinct !DILexicalBlock(scope: !1072, file: !3, line: 365, column: 27)
!1090 = !DILocation(line: 370, column: 13, scope: !1091, atomGroup: 133, atomRank: 1)
!1091 = distinct !DILexicalBlock(scope: !1089, file: !3, line: 370, column: 13)
!1092 = !DILocation(line: 366, column: 13, scope: !1088, atomGroup: 13, atomRank: 1)
!1093 = !DILocation(line: 370, column: 13, scope: !1091, atomGroup: 15, atomRank: 1)
!1094 = !DILocation(line: 371, column: 13, scope: !1095, atomGroup: 136, atomRank: 1)
!1095 = distinct !DILexicalBlock(scope: !1091, file: !3, line: 370, column: 22)
!1096 = !DILocation(line: 372, column: 22, scope: !1097, atomGroup: 19, atomRank: 2)
!1097 = distinct !DILexicalBlock(scope: !1098, file: !3, line: 372, column: 21)
!1098 = distinct !DILexicalBlock(scope: !1099, file: !3, line: 371, column: 38)
!1099 = distinct !DILexicalBlock(scope: !1095, file: !3, line: 371, column: 13)
!1100 = !DILocation(line: 372, column: 21, scope: !1097, atomGroup: 19, atomRank: 1)
!1101 = !DILocation(line: 373, column: 26, scope: !1102, atomGroup: 20, atomRank: 2)
!1102 = distinct !DILexicalBlock(scope: !1097, file: !3, line: 372, column: 28)
!1103 = !DILocation(line: 374, column: 44, scope: !1104)
!1104 = distinct !DILexicalBlock(scope: !1102, file: !3, line: 374, column: 25)
!1105 = !DILocation(line: 374, column: 41, scope: !1104)
!1106 = !DILocation(line: 374, column: 25, scope: !1104)
!1107 = !DILocation(line: 374, column: 25, scope: !1104, atomGroup: 21, atomRank: 2)
!1108 = !DILocation(line: 374, column: 47, scope: !1104, atomGroup: 21, atomRank: 1)
!1109 = !DILocation(line: 374, column: 55, scope: !1104)
!1110 = !DILocation(line: 374, column: 61, scope: !1104)
!1111 = !DILocation(line: 374, column: 61, scope: !1104, atomGroup: 22, atomRank: 2)
!1112 = !DILocation(line: 374, column: 47, scope: !1104, atomGroup: 22, atomRank: 1)
!1113 = !DILocation(line: 375, column: 44, scope: !1114)
!1114 = distinct !DILexicalBlock(scope: !1104, file: !3, line: 374, column: 67)
!1115 = !DILocation(line: 375, column: 41, scope: !1114)
!1116 = !DILocation(line: 375, column: 25, scope: !1114)
!1117 = !DILocation(line: 377, column: 45, scope: !1114)
!1118 = !DILocation(line: 377, column: 42, scope: !1114)
!1119 = !DILocation(line: 377, column: 51, scope: !1114)
!1120 = !DILocation(line: 377, column: 25, scope: !1114)
!1121 = !DILocation(line: 378, column: 34, scope: !1114)
!1122 = !DILocation(line: 378, column: 34, scope: !1114, atomGroup: 24, atomRank: 2)
!1123 = !DILocation(line: 378, column: 34, scope: !1114, atomGroup: 24, atomRank: 1)
!1124 = !DILocation(line: 379, column: 21, scope: !1114)
!1125 = !DILocation(line: 0, scope: !1089)
!1126 = !DILocation(line: 371, column: 34, scope: !1099, atomGroup: 25, atomRank: 2)
!1127 = !DILocation(line: 371, column: 27, scope: !1099, atomGroup: 17, atomRank: 1)
!1128 = !DILocation(line: 371, column: 13, scope: !1095, atomGroup: 18, atomRank: 1)
!1129 = distinct !{!1129, !1130, !1131}
!1130 = !DILocation(line: 371, column: 13, scope: !1095)
!1131 = !DILocation(line: 381, column: 13, scope: !1095)
!1132 = !DILocation(line: 384, column: 13, scope: !1080, atomGroup: 27, atomRank: 1)
!1133 = !DILocation(line: 387, column: 13, scope: !1085, atomGroup: 28, atomRank: 1)
!1134 = !DILocation(line: 388, column: 52, scope: !1135)
!1135 = distinct !DILexicalBlock(scope: !1085, file: !3, line: 387, column: 22)
!1136 = !DILocation(line: 388, column: 48, scope: !1135)
!1137 = !DILocation(line: 388, column: 13, scope: !1135)
!1138 = !DILocation(line: 389, column: 13, scope: !1135)
!1139 = !DILocation(line: 390, column: 9, scope: !1135)
!1140 = !DILocation(line: 392, column: 5, scope: !1036)
!1141 = !DILocation(line: 393, column: 14, scope: !1142, atomGroup: 32, atomRank: 2)
!1142 = distinct !DILexicalBlock(scope: !1143, file: !3, line: 392, column: 30)
!1143 = distinct !DILexicalBlock(scope: !1036, file: !3, line: 392, column: 5)
!1144 = !DILocation(line: 394, column: 32, scope: !1145)
!1145 = distinct !DILexicalBlock(scope: !1142, file: !3, line: 394, column: 13)
!1146 = !DILocation(line: 394, column: 29, scope: !1145)
!1147 = !DILocation(line: 394, column: 13, scope: !1145)
!1148 = !DILocation(line: 394, column: 13, scope: !1145, atomGroup: 33, atomRank: 2)
!1149 = !DILocation(line: 394, column: 13, scope: !1145, atomGroup: 33, atomRank: 1)
!1150 = !DILocation(line: 395, column: 20, scope: !1151)
!1151 = distinct !DILexicalBlock(scope: !1152, file: !3, line: 395, column: 17)
!1152 = distinct !DILexicalBlock(scope: !1145, file: !3, line: 394, column: 36)
!1153 = !DILocation(line: 395, column: 26, scope: !1151)
!1154 = !DILocation(line: 395, column: 26, scope: !1151, atomGroup: 34, atomRank: 2)
!1155 = !DILocation(line: 395, column: 26, scope: !1151, atomGroup: 34, atomRank: 1)
!1156 = !DILocation(line: 396, column: 39, scope: !1157)
!1157 = distinct !DILexicalBlock(scope: !1151, file: !3, line: 395, column: 31)
!1158 = !DILocation(line: 396, column: 36, scope: !1157)
!1159 = !DILocation(line: 396, column: 17, scope: !1157)
!1160 = !DILocation(line: 398, column: 20, scope: !1161)
!1161 = distinct !DILexicalBlock(scope: !1152, file: !3, line: 398, column: 17)
!1162 = !DILocation(line: 397, column: 13, scope: !1157)
!1163 = !DILocation(line: 398, column: 26, scope: !1161)
!1164 = !DILocation(line: 398, column: 26, scope: !1161, atomGroup: 35, atomRank: 2)
!1165 = !DILocation(line: 398, column: 26, scope: !1161, atomGroup: 35, atomRank: 1)
!1166 = !DILocation(line: 399, column: 33, scope: !1167)
!1167 = distinct !DILexicalBlock(scope: !1161, file: !3, line: 398, column: 31)
!1168 = !DILocation(line: 399, column: 30, scope: !1167)
!1169 = !DILocation(line: 399, column: 17, scope: !1167)
!1170 = !DILocation(line: 400, column: 13, scope: !1167)
!1171 = !DILocation(line: 392, column: 26, scope: !1143, atomGroup: 36, atomRank: 2)
!1172 = !DILocation(line: 392, column: 19, scope: !1143, atomGroup: 30, atomRank: 1)
!1173 = !DILocation(line: 392, column: 5, scope: !1036, atomGroup: 31, atomRank: 1)
!1174 = distinct !{!1174, !1140, !1175}
!1175 = !DILocation(line: 402, column: 5, scope: !1036)
!1176 = !DILocation(line: 405, column: 32, scope: !1177)
!1177 = distinct !DILexicalBlock(scope: !1178, file: !3, line: 405, column: 13)
!1178 = distinct !DILexicalBlock(scope: !1179, file: !3, line: 403, column: 30)
!1179 = distinct !DILexicalBlock(scope: !1036, file: !3, line: 403, column: 5)
!1180 = !DILocation(line: 405, column: 29, scope: !1177)
!1181 = !DILocation(line: 405, column: 13, scope: !1177)
!1182 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 42, atomRank: 2)
!1183 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 42, atomRank: 1)
!1184 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 44, atomRank: 1)
!1185 = distinct !DILexicalBlock(scope: !1177, file: !3, line: 407, column: 16)
!1186 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 142, atomRank: 2)
!1187 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 142, atomRank: 1)
!1188 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 143, atomRank: 1)
!1189 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 148, atomRank: 2)
!1190 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 148, atomRank: 1)
!1191 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 149, atomRank: 1)
!1192 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 154, atomRank: 2)
!1193 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 154, atomRank: 1)
!1194 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 155, atomRank: 1)
!1195 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 160, atomRank: 2)
!1196 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 160, atomRank: 1)
!1197 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 161, atomRank: 1)
!1198 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 166, atomRank: 2)
!1199 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 166, atomRank: 1)
!1200 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 167, atomRank: 1)
!1201 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 172, atomRank: 2)
!1202 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 172, atomRank: 1)
!1203 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 173, atomRank: 1)
!1204 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 178, atomRank: 2)
!1205 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 178, atomRank: 1)
!1206 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 179, atomRank: 1)
!1207 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 184, atomRank: 2)
!1208 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 184, atomRank: 1)
!1209 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 185, atomRank: 1)
!1210 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 190, atomRank: 2)
!1211 = !DILocation(line: 405, column: 13, scope: !1177, atomGroup: 190, atomRank: 1)
!1212 = !DILocation(line: 408, column: 18, scope: !1185, atomGroup: 191, atomRank: 1)
!1213 = !DILocation(line: 411, column: 5, scope: !1036, atomGroup: 48, atomRank: 1)
!1214 = !DISubprogram(name: "EftShot_TestBits", scope: !3, file: !3, line: 116, type: !1215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1215 = !DISubroutineType(types: !1216)
!1216 = !{!6, !6, !6}
!1217 = !DISubprogram(name: "EftDisc_IsAlive", scope: !3, file: !3, line: 171, type: !1218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1218 = !DISubroutineType(types: !1219)
!1219 = !{!6, !558}
!1220 = !DISubprogram(name: "EftDisc_Release", scope: !3, file: !3, line: 160, type: !1221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1221 = !DISubroutineType(types: !1222)
!1222 = !{null, !558, !31}
!1223 = !DISubprogram(name: "EftDisc_SetScale", scope: !3, file: !3, line: 167, type: !1031, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1224 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !3, file: !3, line: 85, type: !1225, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1225 = !DISubroutineType(types: !1226)
!1226 = !{null, !6, !6, !558}
!1227 = !DISubprogram(name: "EftDisc_SetFlag200", scope: !3, file: !3, line: 170, type: !1228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1228 = !DISubroutineType(types: !1229)
!1229 = !{null, !558}
!1230 = !DISubprogram(name: "EftDisc_Kill", scope: !3, file: !3, line: 165, type: !1228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1231 = distinct !DISubprogram(name: "EftMulti_IsPartKind5", scope: !3, file: !3, line: 415, type: !1232, scopeLine: 415, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1234, keyInstructions: true)
!1232 = !DISubroutineType(types: !1233)
!1233 = !{!6, !47, !6, !6}
!1234 = !{!1235, !1236, !1237}
!1235 = !DILocalVariable(name: "set", arg: 1, scope: !1231, file: !3, line: 415, type: !47)
!1236 = !DILocalVariable(name: "group", arg: 2, scope: !1231, file: !3, line: 415, type: !6)
!1237 = !DILocalVariable(name: "part", arg: 3, scope: !1231, file: !3, line: 415, type: !6)
!1238 = !DILocation(line: 0, scope: !1231)
!1239 = !DILocation(line: 416, column: 17, scope: !1231)
!1240 = !DILocation(line: 416, column: 23, scope: !1231)
!1241 = !DILocation(line: 416, column: 39, scope: !1231)
!1242 = !DILocation(line: 416, column: 12, scope: !1231)
!1243 = !DILocation(line: 416, column: 52, scope: !1231)
!1244 = !DILocation(line: 416, column: 57, scope: !1231, atomGroup: 1, atomRank: 3)
!1245 = !DILocation(line: 416, column: 57, scope: !1231, atomGroup: 1, atomRank: 2)
!1246 = !DILocation(line: 416, column: 5, scope: !1231, atomGroup: 1, atomRank: 1)
!1247 = !DILocation(line: 0, scope: !2)
!1248 = !DILocation(line: 421, column: 41, scope: !2)
!1249 = !DILocation(line: 421, column: 41, scope: !2, atomGroup: 1, atomRank: 2)
!1250 = !DILocation(line: 424, column: 5, scope: !2, atomGroup: 198, atomRank: 1)
!1251 = !DILocation(line: 425, column: 19, scope: !499)
!1252 = !DILocation(line: 425, column: 13, scope: !499)
!1253 = !DILocation(line: 425, column: 29, scope: !499)
!1254 = !DILocation(line: 425, column: 24, scope: !499)
!1255 = !DILocation(line: 425, column: 24, scope: !499, atomGroup: 5, atomRank: 2)
!1256 = !DILocation(line: 425, column: 24, scope: !499, atomGroup: 5, atomRank: 1)
!1257 = !DILocation(line: 426, column: 40, scope: !498)
!1258 = !DILocation(line: 426, column: 52, scope: !498, atomGroup: 6, atomRank: 2)
!1259 = !DILocation(line: 0, scope: !498)
!1260 = !DILocation(line: 432, column: 22, scope: !1261, atomGroup: 7, atomRank: 2)
!1261 = distinct !DILexicalBlock(scope: !498, file: !3, line: 432, column: 17)
!1262 = !DILocation(line: 432, column: 22, scope: !1261, atomGroup: 7, atomRank: 1)
!1263 = !DILocation(line: 443, column: 29, scope: !507)
!1264 = !DILocation(line: 443, column: 27, scope: !507, atomGroup: 195, atomRank: 1)
!1265 = !DILocation(line: 443, column: 13, scope: !498, atomGroup: 196, atomRank: 1)
!1266 = !DILocation(line: 434, column: 37, scope: !1267, atomGroup: 8, atomRank: 1)
!1267 = distinct !DILexicalBlock(scope: !1268, file: !3, line: 434, column: 21)
!1268 = distinct !DILexicalBlock(scope: !1261, file: !3, line: 432, column: 28)
!1269 = !DILocation(line: 434, column: 42, scope: !1267)
!1270 = !DILocation(line: 434, column: 58, scope: !1267)
!1271 = !DILocation(line: 434, column: 58, scope: !1267, atomGroup: 9, atomRank: 2)
!1272 = !DILocation(line: 434, column: 37, scope: !1267, atomGroup: 9, atomRank: 1)
!1273 = !DILocation(line: 436, column: 37, scope: !1274, atomGroup: 10, atomRank: 2)
!1274 = distinct !DILexicalBlock(scope: !1267, file: !3, line: 434, column: 72)
!1275 = !DILocation(line: 436, column: 37, scope: !1274, atomGroup: 10, atomRank: 1)
!1276 = !DILocation(line: 437, column: 21, scope: !1274)
!1277 = !DILocation(line: 438, column: 17, scope: !1274)
!1278 = !DILocation(line: 444, column: 48, scope: !505)
!1279 = !DILocation(line: 0, scope: !1231, inlinedAt: !1280)
!1280 = distinct !DILocation(line: 444, column: 22, scope: !505)
!1281 = !DILocation(line: 416, column: 17, scope: !1231, inlinedAt: !1280)
!1282 = !DILocation(line: 416, column: 23, scope: !1231, inlinedAt: !1280)
!1283 = !DILocation(line: 416, column: 39, scope: !1231, inlinedAt: !1280)
!1284 = !DILocation(line: 416, column: 12, scope: !1231, inlinedAt: !1280)
!1285 = !DILocation(line: 416, column: 52, scope: !1231, inlinedAt: !1280)
!1286 = !DILocation(line: 416, column: 57, scope: !1231, inlinedAt: !1280, atomGroup: 1, atomRank: 3)
!1287 = !DILocation(line: 444, column: 21, scope: !505, atomGroup: 15, atomRank: 1)
!1288 = !DILocation(line: 447, column: 30, scope: !1289, atomGroup: 16, atomRank: 1)
!1289 = distinct !DILexicalBlock(scope: !504, file: !3, line: 447, column: 25)
!1290 = !DILocation(line: 448, column: 85, scope: !1291)
!1291 = distinct !DILexicalBlock(scope: !1289, file: !3, line: 447, column: 36)
!1292 = !DILocation(line: 448, column: 91, scope: !1291)
!1293 = !DILocation(line: 448, column: 105, scope: !1291)
!1294 = !DILocation(line: 448, column: 31, scope: !1291, atomGroup: 17, atomRank: 2)
!1295 = !DILocation(line: 0, scope: !504)
!1296 = !DILocation(line: 449, column: 21, scope: !1291)
!1297 = !DILocation(line: 450, column: 31, scope: !1298, atomGroup: 18, atomRank: 2)
!1298 = distinct !DILexicalBlock(scope: !1289, file: !3, line: 449, column: 28)
!1299 = !DILocation(line: 0, scope: !1289)
!1300 = !DILocation(line: 452, column: 28, scope: !1301)
!1301 = distinct !DILexicalBlock(scope: !504, file: !3, line: 452, column: 25)
!1302 = !DILocation(line: 452, column: 34, scope: !1301)
!1303 = !DILocation(line: 452, column: 34, scope: !1301, atomGroup: 19, atomRank: 2)
!1304 = !DILocation(line: 452, column: 34, scope: !1301, atomGroup: 19, atomRank: 1)
!1305 = !DILocation(line: 455, column: 29, scope: !1306, atomGroup: 21, atomRank: 2)
!1306 = distinct !DILexicalBlock(scope: !504, file: !3, line: 455, column: 25)
!1307 = !DILocation(line: 455, column: 29, scope: !1306, atomGroup: 21, atomRank: 1)
!1308 = !DILocation(line: 456, column: 102, scope: !1309)
!1309 = distinct !DILexicalBlock(scope: !1306, file: !3, line: 455, column: 35)
!1310 = !DILocation(line: 456, column: 25, scope: !1309)
!1311 = !DILocation(line: 457, column: 21, scope: !1309)
!1312 = !DILocation(line: 443, column: 39, scope: !507, atomGroup: 22, atomRank: 2)
!1313 = !DILocation(line: 443, column: 27, scope: !507, atomGroup: 13, atomRank: 1)
!1314 = !DILocation(line: 443, column: 13, scope: !498, atomGroup: 14, atomRank: 1)
!1315 = distinct !{!1315, !1316, !1317}
!1316 = !DILocation(line: 443, column: 13, scope: !498)
!1317 = !DILocation(line: 459, column: 13, scope: !498)
!1318 = !DILocation(line: 424, column: 26, scope: !501, atomGroup: 24, atomRank: 2)
!1319 = !DILocation(line: 424, column: 19, scope: !501, atomGroup: 3, atomRank: 1)
!1320 = !DILocation(line: 424, column: 5, scope: !2, atomGroup: 4, atomRank: 1)
!1321 = distinct !{!1321, !1322, !1323}
!1322 = !DILocation(line: 424, column: 5, scope: !2)
!1323 = !DILocation(line: 461, column: 5, scope: !2)
!1324 = !DILocation(line: 462, column: 1, scope: !2, atomGroup: 26, atomRank: 1)
!1325 = !DISubprogram(name: "Port_Dbg3", scope: !3, file: !3, line: 435, type: !1326, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1326 = !DISubroutineType(types: !1327)
!1327 = !{null, !1328, !8, !8, !8, !8}
!1328 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1329, size: 64)
!1329 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !327)
!1330 = !DISubprogram(name: "EftEmit_GetFlagsFromReq", scope: !3, file: !3, line: 126, type: !1331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1331 = !DISubroutineType(types: !1332)
!1332 = !{!6, !47, !558, !6, !6, !6, !6, !6}
!1333 = !DISubprogram(name: "EftEmit_GetResetFlags", scope: !3, file: !3, line: 127, type: !1334, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1334 = !DISubroutineType(types: !1335)
!1335 = !{!6, !47, !558, !6, !6}
!1336 = !DISubprogram(name: "EftEmit_SpawnOwn", scope: !3, file: !3, line: 128, type: !1337, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1337 = !DISubroutineType(types: !1338)
!1338 = !{null, !47, !558, !558, !558, !558, !6, !6, !6, !96}
!1339 = distinct !DISubprogram(name: "EftMulti_Init", scope: !3, file: !3, line: 465, type: !566, scopeLine: 465, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1340, keyInstructions: true)
!1340 = !{!1341, !1342, !1343, !1344, !1345, !1346}
!1341 = !DILocalVariable(name: "task", arg: 1, scope: !1339, file: !3, line: 465, type: !9)
!1342 = !DILocalVariable(name: "src", arg: 2, scope: !1339, file: !3, line: 465, type: !242)
!1343 = !DILocalVariable(name: "parent", scope: !1339, file: !3, line: 466, type: !706)
!1344 = !DILocalVariable(name: "w", scope: !1339, file: !3, line: 467, type: !451)
!1345 = !DILocalVariable(name: "mgr", scope: !1339, file: !3, line: 468, type: !98)
!1346 = !DILocalVariable(name: "def", scope: !1339, file: !3, line: 469, type: !158)
!1347 = !DILocation(line: 0, scope: !1339)
!1348 = !DILocation(line: 466, column: 40, scope: !1339, atomGroup: 1, atomRank: 3)
!1349 = !DILocation(line: 466, column: 40, scope: !1339, atomGroup: 1, atomRank: 2)
!1350 = !DILocation(line: 467, column: 41, scope: !1339)
!1351 = !DILocation(line: 467, column: 41, scope: !1339, atomGroup: 2, atomRank: 2)
!1352 = !DILocation(line: 468, column: 48, scope: !1339)
!1353 = !DILocation(line: 468, column: 48, scope: !1339, atomGroup: 3, atomRank: 2)
!1354 = !DILocation(line: 471, column: 12, scope: !1339)
!1355 = !DILocation(line: 471, column: 5, scope: !1339)
!1356 = !DILocation(line: 472, column: 14, scope: !1339, atomGroup: 4, atomRank: 2)
!1357 = !DILocation(line: 472, column: 8, scope: !1339)
!1358 = !DILocation(line: 472, column: 12, scope: !1339, atomGroup: 4, atomRank: 1)
!1359 = !DILocation(line: 473, column: 16, scope: !1339)
!1360 = !DILocation(line: 473, column: 16, scope: !1339, atomGroup: 5, atomRank: 2)
!1361 = !DILocation(line: 474, column: 21, scope: !1339)
!1362 = !DILocation(line: 474, column: 21, scope: !1339, atomGroup: 6, atomRank: 2)
!1363 = !DILocation(line: 474, column: 8, scope: !1339)
!1364 = !DILocation(line: 474, column: 14, scope: !1339, atomGroup: 6, atomRank: 1)
!1365 = !DILocation(line: 475, column: 22, scope: !1339)
!1366 = !DILocation(line: 475, column: 22, scope: !1339, atomGroup: 7, atomRank: 2)
!1367 = !DILocation(line: 475, column: 8, scope: !1339)
!1368 = !DILocation(line: 475, column: 15, scope: !1339, atomGroup: 7, atomRank: 1)
!1369 = !DILocation(line: 476, column: 20, scope: !1339)
!1370 = !DILocation(line: 476, column: 20, scope: !1339, atomGroup: 8, atomRank: 2)
!1371 = !DILocation(line: 476, column: 8, scope: !1339)
!1372 = !DILocation(line: 476, column: 13, scope: !1339, atomGroup: 8, atomRank: 1)
!1373 = !DILocation(line: 477, column: 8, scope: !1339)
!1374 = !DILocation(line: 477, column: 14, scope: !1339, atomGroup: 9, atomRank: 1)
!1375 = !DILocation(line: 478, column: 8, scope: !1339)
!1376 = !DILocation(line: 478, column: 14, scope: !1339, atomGroup: 10, atomRank: 1)
!1377 = !DILocation(line: 479, column: 20, scope: !1339, atomGroup: 11, atomRank: 2)
!1378 = !DILocation(line: 479, column: 8, scope: !1339)
!1379 = !DILocation(line: 479, column: 12, scope: !1339, atomGroup: 11, atomRank: 1)
!1380 = !DILocation(line: 480, column: 23, scope: !1339)
!1381 = !DILocation(line: 480, column: 37, scope: !1339)
!1382 = !DILocation(line: 480, column: 34, scope: !1339)
!1383 = !DILocation(line: 480, column: 5, scope: !1339)
!1384 = !DILocation(line: 481, column: 39, scope: !1339)
!1385 = !DILocation(line: 481, column: 36, scope: !1339)
!1386 = !DILocation(line: 481, column: 15, scope: !1339, atomGroup: 12, atomRank: 3)
!1387 = !DILocation(line: 481, column: 15, scope: !1339, atomGroup: 12, atomRank: 2)
!1388 = !DILocation(line: 481, column: 8, scope: !1339)
!1389 = !DILocation(line: 481, column: 13, scope: !1339, atomGroup: 12, atomRank: 1)
!1390 = !DILocation(line: 482, column: 14, scope: !1391)
!1391 = distinct !DILexicalBlock(scope: !1339, file: !3, line: 482, column: 9)
!1392 = !DILocation(line: 482, column: 19, scope: !1391)
!1393 = !DILocation(line: 482, column: 25, scope: !1391)
!1394 = !DILocation(line: 482, column: 25, scope: !1391, atomGroup: 13, atomRank: 2)
!1395 = !DILocation(line: 0, scope: !1391)
!1396 = !DILocation(line: 487, column: 38, scope: !1339)
!1397 = !DILocation(line: 487, column: 44, scope: !1339, atomGroup: 16, atomRank: 2)
!1398 = !DILocation(line: 487, column: 32, scope: !1339, atomGroup: 16, atomRank: 1)
!1399 = !DILocation(line: 487, column: 82, scope: !1339)
!1400 = !DILocation(line: 487, column: 84, scope: !1339, atomGroup: 17, atomRank: 2)
!1401 = !DILocation(line: 487, column: 59, scope: !1339, atomGroup: 17, atomRank: 1)
!1402 = !DILocation(line: 487, column: 118, scope: !1339)
!1403 = !DILocation(line: 487, column: 59, scope: !1339)
!1404 = !DILocation(line: 487, column: 32, scope: !1339)
!1405 = !DILocation(line: 487, column: 5, scope: !1339)
!1406 = !DILocation(line: 488, column: 1, scope: !1339, atomGroup: 18, atomRank: 1)
!1407 = !DISubprogram(name: "EftEmit_InitState", scope: !3, file: !3, line: 124, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1408 = !DISubprogram(name: "EftEmit_GetEndFrames", scope: !3, file: !3, line: 123, type: !1409, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1409 = !DISubroutineType(types: !1410)
!1410 = !{!6, !47}
!1411 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !3, file: !3, line: 115, type: !1412, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1412 = !DISubroutineType(types: !1413)
!1413 = !{null, !9, !6}
!1414 = distinct !DISubprogram(name: "EftMulti_Term", scope: !3, file: !3, line: 491, type: !517, scopeLine: 491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1415, keyInstructions: true)
!1415 = !{!1416, !1417, !1418}
!1416 = !DILocalVariable(name: "task", arg: 1, scope: !1414, file: !3, line: 491, type: !9)
!1417 = !DILocalVariable(name: "w", scope: !1414, file: !3, line: 492, type: !451)
!1418 = !DILocalVariable(name: "src", scope: !1414, file: !3, line: 493, type: !143)
!1419 = !DILocation(line: 0, scope: !1414)
!1420 = !DILocation(line: 492, column: 41, scope: !1414)
!1421 = !DILocation(line: 492, column: 41, scope: !1414, atomGroup: 1, atomRank: 2)
!1422 = !DILocation(line: 493, column: 39, scope: !1414)
!1423 = !DILocation(line: 493, column: 39, scope: !1414, atomGroup: 2, atomRank: 2)
!1424 = !DILocation(line: 495, column: 26, scope: !1414)
!1425 = !DILocation(line: 495, column: 23, scope: !1414)
!1426 = !DILocation(line: 495, column: 34, scope: !1414)
!1427 = !DILocation(line: 495, column: 31, scope: !1414)
!1428 = !DILocation(line: 495, column: 5, scope: !1414)
!1429 = !DILocation(line: 496, column: 14, scope: !1430)
!1430 = distinct !DILexicalBlock(scope: !1414, file: !3, line: 496, column: 9)
!1431 = !DILocation(line: 496, column: 19, scope: !1430)
!1432 = !DILocation(line: 496, column: 24, scope: !1430, atomGroup: 3, atomRank: 2)
!1433 = !DILocation(line: 496, column: 24, scope: !1430, atomGroup: 3, atomRank: 1)
!1434 = !DILocation(line: 497, column: 36, scope: !1435)
!1435 = distinct !DILexicalBlock(scope: !1430, file: !3, line: 496, column: 30)
!1436 = !DILocation(line: 497, column: 9, scope: !1435)
!1437 = !DILocation(line: 498, column: 5, scope: !1435)
!1438 = !DILocation(line: 499, column: 1, scope: !1414, atomGroup: 4, atomRank: 1)
!1439 = !DISubprogram(name: "EftEmit_TermState", scope: !3, file: !3, line: 125, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1440 = !DISubprogram(name: "EftShot_SetHeldFlagA8", scope: !3, file: !3, line: 118, type: !586, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1441 = distinct !DISubprogram(name: "EftMulti_Update", scope: !3, file: !3, line: 502, type: !517, scopeLine: 502, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1442, keyInstructions: true)
!1442 = !{!1443, !1444, !1445, !1446, !1447}
!1443 = !DILocalVariable(name: "task", arg: 1, scope: !1441, file: !3, line: 502, type: !9)
!1444 = !DILocalVariable(name: "w", scope: !1441, file: !3, line: 503, type: !451)
!1445 = !DILocalVariable(name: "src", scope: !1441, file: !3, line: 504, type: !143)
!1446 = !DILocalVariable(name: "advance", scope: !1441, file: !3, line: 505, type: !6)
!1447 = !DILocalVariable(name: "alive", scope: !1441, file: !3, line: 506, type: !6)
!1448 = !DILocation(line: 0, scope: !1441)
!1449 = !DILocation(line: 503, column: 41, scope: !1441)
!1450 = !DILocation(line: 503, column: 41, scope: !1441, atomGroup: 1, atomRank: 2)
!1451 = !DILocation(line: 504, column: 39, scope: !1441)
!1452 = !DILocation(line: 504, column: 39, scope: !1441, atomGroup: 2, atomRank: 2)
!1453 = !DILocation(line: 508, column: 37, scope: !1454)
!1454 = distinct !DILexicalBlock(scope: !1441, file: !3, line: 508, column: 9)
!1455 = !DILocation(line: 508, column: 9, scope: !1454)
!1456 = !DILocation(line: 508, column: 9, scope: !1454, atomGroup: 4, atomRank: 2)
!1457 = !DILocation(line: 508, column: 9, scope: !1454, atomGroup: 4, atomRank: 1)
!1458 = !DILocation(line: 511, column: 28, scope: !1441)
!1459 = !DILocation(line: 511, column: 36, scope: !1441)
!1460 = !DILocation(line: 511, column: 33, scope: !1441)
!1461 = !DILocation(line: 511, column: 5, scope: !1441)
!1462 = !DILocation(line: 512, column: 14, scope: !1463)
!1463 = distinct !DILexicalBlock(scope: !1441, file: !3, line: 512, column: 9)
!1464 = !DILocation(line: 512, column: 20, scope: !1463)
!1465 = !DILocation(line: 512, column: 20, scope: !1463, atomGroup: 6, atomRank: 2)
!1466 = !DILocation(line: 512, column: 9, scope: !1463, atomGroup: 6, atomRank: 1)
!1467 = !DILocation(line: 513, column: 35, scope: !1468)
!1468 = distinct !DILexicalBlock(scope: !1469, file: !3, line: 513, column: 13)
!1469 = distinct !DILexicalBlock(scope: !1463, file: !3, line: 512, column: 29)
!1470 = !DILocation(line: 513, column: 13, scope: !1468)
!1471 = !DILocation(line: 513, column: 13, scope: !1468, atomGroup: 7, atomRank: 2)
!1472 = !DILocation(line: 513, column: 13, scope: !1468, atomGroup: 7, atomRank: 1)
!1473 = !DILocation(line: 514, column: 19, scope: !1474)
!1474 = distinct !DILexicalBlock(scope: !1468, file: !3, line: 513, column: 46)
!1475 = !DILocation(line: 514, column: 25, scope: !1474, atomGroup: 8, atomRank: 1)
!1476 = !DILocation(line: 515, column: 22, scope: !1474)
!1477 = !DILocation(line: 515, column: 22, scope: !1474, atomGroup: 9, atomRank: 2)
!1478 = !DILocation(line: 515, column: 22, scope: !1474, atomGroup: 9, atomRank: 1)
!1479 = !DILocation(line: 516, column: 9, scope: !1474)
!1480 = !DILocation(line: 516, column: 42, scope: !1481)
!1481 = distinct !DILexicalBlock(scope: !1468, file: !3, line: 516, column: 20)
!1482 = !DILocation(line: 516, column: 20, scope: !1481)
!1483 = !DILocation(line: 516, column: 20, scope: !1481, atomGroup: 10, atomRank: 2)
!1484 = !DILocation(line: 516, column: 20, scope: !1481, atomGroup: 10, atomRank: 1)
!1485 = !DILocation(line: 521, column: 12, scope: !1486)
!1486 = distinct !DILexicalBlock(scope: !1441, file: !3, line: 521, column: 9)
!1487 = !DILocation(line: 517, column: 19, scope: !1488)
!1488 = distinct !DILexicalBlock(scope: !1481, file: !3, line: 516, column: 53)
!1489 = !DILocation(line: 517, column: 25, scope: !1488, atomGroup: 11, atomRank: 1)
!1490 = !DILocation(line: 518, column: 22, scope: !1488)
!1491 = !DILocation(line: 518, column: 22, scope: !1488, atomGroup: 12, atomRank: 2)
!1492 = !DILocation(line: 518, column: 22, scope: !1488, atomGroup: 12, atomRank: 1)
!1493 = !DILocation(line: 519, column: 9, scope: !1488)
!1494 = !DILocation(line: 521, column: 18, scope: !1486)
!1495 = !DILocation(line: 521, column: 18, scope: !1486, atomGroup: 13, atomRank: 2)
!1496 = !DILocation(line: 521, column: 18, scope: !1486, atomGroup: 13, atomRank: 1)
!1497 = !DILocation(line: 522, column: 23, scope: !1498)
!1498 = distinct !DILexicalBlock(scope: !1486, file: !3, line: 521, column: 26)
!1499 = !DILocation(line: 522, column: 23, scope: !1498, atomGroup: 14, atomRank: 3)
!1500 = !DILocation(line: 522, column: 9, scope: !1498, atomGroup: 14, atomRank: 1)
!1501 = !DILocation(line: 524, column: 39, scope: !1502)
!1502 = distinct !DILexicalBlock(scope: !1503, file: !3, line: 524, column: 17)
!1503 = distinct !DILexicalBlock(scope: !1498, file: !3, line: 522, column: 30)
!1504 = !DILocation(line: 524, column: 17, scope: !1502)
!1505 = !DILocation(line: 524, column: 17, scope: !1502, atomGroup: 15, atomRank: 2)
!1506 = !DILocation(line: 524, column: 17, scope: !1502, atomGroup: 15, atomRank: 1)
!1507 = !DILocation(line: 525, column: 35, scope: !1508)
!1508 = distinct !DILexicalBlock(scope: !1502, file: !3, line: 524, column: 50)
!1509 = !DILocation(line: 525, column: 31, scope: !1508)
!1510 = !DILocation(line: 525, column: 43, scope: !1508)
!1511 = !DILocation(line: 525, column: 40, scope: !1508)
!1512 = !DILocation(line: 525, column: 56, scope: !1508)
!1513 = !DILocation(line: 525, column: 17, scope: !1508)
!1514 = !DILocation(line: 526, column: 29, scope: !1508, atomGroup: 16, atomRank: 1)
!1515 = !DILocation(line: 527, column: 13, scope: !1508)
!1516 = !DILocation(line: 530, column: 39, scope: !1517)
!1517 = distinct !DILexicalBlock(scope: !1503, file: !3, line: 530, column: 17)
!1518 = !DILocation(line: 530, column: 17, scope: !1517)
!1519 = !DILocation(line: 530, column: 17, scope: !1517, atomGroup: 18, atomRank: 2)
!1520 = !DILocation(line: 530, column: 17, scope: !1517, atomGroup: 18, atomRank: 1)
!1521 = !DILocation(line: 531, column: 31, scope: !1522)
!1522 = distinct !DILexicalBlock(scope: !1517, file: !3, line: 530, column: 50)
!1523 = !DILocation(line: 531, column: 27, scope: !1522)
!1524 = !DILocation(line: 531, column: 42, scope: !1522)
!1525 = !DILocation(line: 531, column: 38, scope: !1522)
!1526 = !DILocation(line: 531, column: 17, scope: !1522)
!1527 = !DILocation(line: 532, column: 31, scope: !1522)
!1528 = !DILocation(line: 532, column: 27, scope: !1522)
!1529 = !DILocation(line: 532, column: 17, scope: !1522)
!1530 = !DILocation(line: 533, column: 44, scope: !1522)
!1531 = !DILocation(line: 533, column: 61, scope: !1522)
!1532 = !DILocation(line: 533, column: 57, scope: !1522)
!1533 = !DILocation(line: 533, column: 17, scope: !1522)
!1534 = !DILocation(line: 534, column: 44, scope: !1522)
!1535 = !DILocation(line: 534, column: 40, scope: !1522)
!1536 = !DILocation(line: 534, column: 64, scope: !1522)
!1537 = !DILocation(line: 534, column: 17, scope: !1522)
!1538 = !DILocation(line: 535, column: 32, scope: !1522)
!1539 = !DILocation(line: 535, column: 28, scope: !1522)
!1540 = !DILocation(line: 535, column: 49, scope: !1522)
!1541 = !DILocation(line: 535, column: 17, scope: !1522)
!1542 = !DILocation(line: 536, column: 29, scope: !1522, atomGroup: 19, atomRank: 1)
!1543 = !DILocation(line: 537, column: 13, scope: !1522)
!1544 = !DILocation(line: 540, column: 39, scope: !1545)
!1545 = distinct !DILexicalBlock(scope: !1503, file: !3, line: 540, column: 17)
!1546 = !DILocation(line: 540, column: 17, scope: !1545)
!1547 = !DILocation(line: 540, column: 17, scope: !1545, atomGroup: 21, atomRank: 2)
!1548 = !DILocation(line: 540, column: 17, scope: !1545, atomGroup: 21, atomRank: 1)
!1549 = !DILocation(line: 541, column: 26, scope: !1550)
!1550 = distinct !DILexicalBlock(scope: !1545, file: !3, line: 540, column: 50)
!1551 = !DILocation(line: 541, column: 26, scope: !1550, atomGroup: 22, atomRank: 2)
!1552 = !DILocation(line: 541, column: 26, scope: !1550, atomGroup: 22, atomRank: 1)
!1553 = !DILocation(line: 542, column: 29, scope: !1550, atomGroup: 23, atomRank: 1)
!1554 = !DILocation(line: 543, column: 13, scope: !1550)
!1555 = !DILocation(line: 549, column: 13, scope: !1503, atomGroup: 26, atomRank: 1)
!1556 = !DILocation(line: 552, column: 40, scope: !1441)
!1557 = !DILocation(line: 552, column: 13, scope: !1441, atomGroup: 27, atomRank: 2)
!1558 = !DILocation(line: 553, column: 10, scope: !1559, atomGroup: 28, atomRank: 2)
!1559 = distinct !DILexicalBlock(scope: !1441, file: !3, line: 553, column: 9)
!1560 = !DILocation(line: 553, column: 16, scope: !1559, atomGroup: 28, atomRank: 1)
!1561 = !DILocation(line: 553, column: 23, scope: !1559)
!1562 = !DILocation(line: 553, column: 29, scope: !1559)
!1563 = !DILocation(line: 553, column: 29, scope: !1559, atomGroup: 29, atomRank: 2)
!1564 = !DILocation(line: 553, column: 16, scope: !1559, atomGroup: 29, atomRank: 1)
!1565 = !DILocation(line: 554, column: 18, scope: !1566, atomGroup: 30, atomRank: 2)
!1566 = distinct !DILexicalBlock(scope: !1559, file: !3, line: 553, column: 39)
!1567 = !DILocation(line: 554, column: 18, scope: !1566, atomGroup: 30, atomRank: 1)
!1568 = !DILocation(line: 555, column: 5, scope: !1566)
!1569 = !DILocation(line: 556, column: 31, scope: !1570)
!1570 = distinct !DILexicalBlock(scope: !1441, file: !3, line: 556, column: 9)
!1571 = !DILocation(line: 556, column: 9, scope: !1570)
!1572 = !DILocation(line: 556, column: 9, scope: !1570, atomGroup: 31, atomRank: 2)
!1573 = !DILocation(line: 556, column: 9, scope: !1570, atomGroup: 31, atomRank: 1)
!1574 = !DILocation(line: 557, column: 18, scope: !1575)
!1575 = distinct !DILexicalBlock(scope: !1576, file: !3, line: 557, column: 13)
!1576 = distinct !DILexicalBlock(scope: !1570, file: !3, line: 556, column: 46)
!1577 = !DILocation(line: 557, column: 13, scope: !1575, atomGroup: 32, atomRank: 1)
!1578 = !DILocation(line: 560, column: 18, scope: !1576, atomGroup: 34, atomRank: 2)
!1579 = !DILocation(line: 560, column: 18, scope: !1576, atomGroup: 34, atomRank: 1)
!1580 = !DILocation(line: 561, column: 5, scope: !1576)
!1581 = !DILocation(line: 562, column: 31, scope: !1441)
!1582 = !DILocation(line: 562, column: 47, scope: !1441)
!1583 = !DILocation(line: 562, column: 44, scope: !1441)
!1584 = !DILocation(line: 562, column: 5, scope: !1441)
!1585 = !DILocation(line: 563, column: 9, scope: !1586, atomGroup: 35, atomRank: 1)
!1586 = distinct !DILexicalBlock(scope: !1441, file: !3, line: 563, column: 9)
!1587 = !DILocation(line: 564, column: 15, scope: !1588)
!1588 = distinct !DILexicalBlock(scope: !1586, file: !3, line: 563, column: 18)
!1589 = !DILocation(line: 564, column: 20, scope: !1588)
!1590 = !DILocation(line: 564, column: 20, scope: !1588, atomGroup: 36, atomRank: 2)
!1591 = !DILocation(line: 564, column: 20, scope: !1588, atomGroup: 36, atomRank: 1)
!1592 = !DILocation(line: 565, column: 5, scope: !1588)
!1593 = !DILocation(line: 566, column: 12, scope: !1594)
!1594 = distinct !DILexicalBlock(scope: !1441, file: !3, line: 566, column: 9)
!1595 = !DILocation(line: 566, column: 18, scope: !1594)
!1596 = !DILocation(line: 566, column: 18, scope: !1594, atomGroup: 37, atomRank: 2)
!1597 = !DILocation(line: 566, column: 18, scope: !1594, atomGroup: 37, atomRank: 1)
!1598 = !DILocation(line: 569, column: 16, scope: !1599, atomGroup: 39, atomRank: 1)
!1599 = distinct !DILexicalBlock(scope: !1441, file: !3, line: 569, column: 9)
!1600 = !DILocation(line: 567, column: 12, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1594, file: !3, line: 566, column: 23)
!1602 = !DILocation(line: 567, column: 18, scope: !1601)
!1603 = !DILocation(line: 567, column: 18, scope: !1601, atomGroup: 38, atomRank: 2)
!1604 = !DILocation(line: 567, column: 18, scope: !1601, atomGroup: 38, atomRank: 1)
!1605 = !DILocation(line: 569, column: 16, scope: !1599, atomGroup: 199, atomRank: 1)
!1606 = !DILocation(line: 570, column: 9, scope: !1607)
!1607 = distinct !DILexicalBlock(scope: !1599, file: !3, line: 569, column: 35)
!1608 = !DILocation(line: 571, column: 5, scope: !1607)
!1609 = !DILocation(line: 572, column: 22, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1611, file: !3, line: 572, column: 13)
!1611 = distinct !DILexicalBlock(scope: !1612, file: !3, line: 571, column: 30)
!1612 = distinct !DILexicalBlock(scope: !1599, file: !3, line: 571, column: 16)
!1613 = !DILocation(line: 572, column: 22, scope: !1610, atomGroup: 42, atomRank: 2)
!1614 = !DILocation(line: 572, column: 22, scope: !1610, atomGroup: 42, atomRank: 1)
!1615 = !DILocation(line: 573, column: 22, scope: !1616, atomGroup: 43, atomRank: 2)
!1616 = distinct !DILexicalBlock(scope: !1610, file: !3, line: 572, column: 27)
!1617 = !DILocation(line: 573, column: 22, scope: !1616, atomGroup: 43, atomRank: 1)
!1618 = !DILocation(line: 574, column: 9, scope: !1616)
!1619 = !DILocation(line: 574, column: 23, scope: !1620)
!1620 = distinct !DILexicalBlock(scope: !1610, file: !3, line: 574, column: 20)
!1621 = !DILocation(line: 574, column: 35, scope: !1620)
!1622 = !DILocation(line: 574, column: 29, scope: !1620, atomGroup: 44, atomRank: 2)
!1623 = !DILocation(line: 574, column: 29, scope: !1620, atomGroup: 44, atomRank: 1)
!1624 = !DILocation(line: 575, column: 22, scope: !1625, atomGroup: 45, atomRank: 2)
!1625 = distinct !DILexicalBlock(scope: !1620, file: !3, line: 574, column: 41)
!1626 = !DILocation(line: 575, column: 22, scope: !1625, atomGroup: 45, atomRank: 1)
!1627 = !DILocation(line: 576, column: 9, scope: !1625)
!1628 = !DILocation(line: 577, column: 21, scope: !1629)
!1629 = distinct !DILexicalBlock(scope: !1612, file: !3, line: 577, column: 16)
!1630 = !DILocation(line: 577, column: 26, scope: !1629)
!1631 = !DILocation(line: 577, column: 32, scope: !1629)
!1632 = !DILocation(line: 577, column: 32, scope: !1629, atomGroup: 46, atomRank: 2)
!1633 = !DILocation(line: 577, column: 32, scope: !1629, atomGroup: 46, atomRank: 1)
!1634 = !DILocation(line: 579, column: 41, scope: !1635)
!1635 = distinct !DILexicalBlock(scope: !1636, file: !3, line: 578, column: 30)
!1636 = distinct !DILexicalBlock(scope: !1637, file: !3, line: 578, column: 13)
!1637 = distinct !DILexicalBlock(scope: !1629, file: !3, line: 577, column: 37)
!1638 = !DILocation(line: 579, column: 38, scope: !1635)
!1639 = !DILocation(line: 579, column: 49, scope: !1635)
!1640 = !DILocation(line: 579, column: 46, scope: !1635)
!1641 = !DILocation(line: 579, column: 13, scope: !1635)
!1642 = !DILocation(line: 580, column: 9, scope: !1635)
!1643 = !DILocation(line: 582, column: 1, scope: !1441, atomGroup: 48, atomRank: 1)
!1644 = !DISubprogram(name: "BtlScene_IsCharStopped", scope: !3, file: !3, line: 79, type: !1645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1645 = !DISubroutineType(types: !1646)
!1646 = !{!6, !6}
!1647 = !DISubprogram(name: "EftEmit_UpdateNodesReq", scope: !3, file: !3, line: 132, type: !1648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1648 = !DISubroutineType(types: !1649)
!1649 = !{null, !242, !558}
!1650 = !DISubprogram(name: "EftAim_GetDir", scope: !3, file: !3, line: 155, type: !1651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1651 = !DISubroutineType(types: !1652)
!1652 = !{!6, !558, !558, !6}
!1653 = !DISubprogram(name: "EftAim_GetDirKeep", scope: !3, file: !3, line: 156, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1654 = !DISubroutineType(types: !1655)
!1655 = !{null, !242, !558, !558, !6}
!1656 = !DISubprogram(name: "Vec3_Scale", scope: !3, file: !3, line: 67, type: !1657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1657 = !DISubroutineType(types: !1658)
!1658 = !{null, !558, !558, !96}
!1659 = !DISubprogram(name: "EftEmit_UpdateTrailWidth", scope: !3, file: !3, line: 154, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1660 = distinct !DISubprogram(name: "EftMulti_PostUpdate", scope: !3, file: !3, line: 585, type: !517, scopeLine: 585, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1661, keyInstructions: true)
!1661 = !{!1662, !1663, !1664}
!1662 = !DILocalVariable(name: "task", arg: 1, scope: !1660, file: !3, line: 585, type: !9)
!1663 = !DILocalVariable(name: "d", scope: !1660, file: !3, line: 586, type: !31)
!1664 = !DILocalVariable(name: "w", scope: !1660, file: !3, line: 587, type: !451)
!1665 = distinct !DIAssignID()
!1666 = !DILocation(line: 0, scope: !1660)
!1667 = !DILocation(line: 586, column: 5, scope: !1660)
!1668 = !DILocation(line: 587, column: 41, scope: !1660)
!1669 = !DILocation(line: 587, column: 41, scope: !1660, atomGroup: 1, atomRank: 2)
!1670 = !DILocation(line: 589, column: 35, scope: !1671)
!1671 = distinct !DILexicalBlock(scope: !1660, file: !3, line: 589, column: 9)
!1672 = !DILocation(line: 589, column: 40, scope: !1671)
!1673 = !DILocation(line: 589, column: 9, scope: !1671)
!1674 = !DILocation(line: 589, column: 9, scope: !1671, atomGroup: 2, atomRank: 2)
!1675 = !DILocation(line: 589, column: 9, scope: !1671, atomGroup: 2, atomRank: 1)
!1676 = !DILocation(line: 592, column: 28, scope: !1660)
!1677 = !DILocation(line: 592, column: 25, scope: !1660)
!1678 = !DILocation(line: 592, column: 36, scope: !1660)
!1679 = !DILocation(line: 592, column: 33, scope: !1660)
!1680 = !DILocation(line: 592, column: 5, scope: !1660)
!1681 = !DILocation(line: 593, column: 21, scope: !1682)
!1682 = distinct !DILexicalBlock(scope: !1660, file: !3, line: 593, column: 9)
!1683 = !DILocation(line: 593, column: 25, scope: !1682)
!1684 = !DILocation(line: 593, column: 9, scope: !1682, atomGroup: 4, atomRank: 2)
!1685 = !DILocation(line: 593, column: 9, scope: !1682, atomGroup: 4, atomRank: 1)
!1686 = !DILocation(line: 594, column: 29, scope: !1687)
!1687 = distinct !DILexicalBlock(scope: !1682, file: !3, line: 593, column: 31)
!1688 = !DILocation(line: 594, column: 38, scope: !1687)
!1689 = !DILocation(line: 594, column: 34, scope: !1687)
!1690 = !DILocation(line: 594, column: 9, scope: !1687)
!1691 = !DILocation(line: 595, column: 9, scope: !1687)
!1692 = !DILocation(line: 596, column: 22, scope: !1687)
!1693 = !DILocation(line: 596, column: 18, scope: !1687)
!1694 = !DILocation(line: 596, column: 9, scope: !1687)
!1695 = !DILocation(line: 597, column: 18, scope: !1696)
!1696 = distinct !DILexicalBlock(scope: !1687, file: !3, line: 597, column: 13)
!1697 = !DILocation(line: 597, column: 24, scope: !1696)
!1698 = !DILocation(line: 597, column: 24, scope: !1696, atomGroup: 5, atomRank: 2)
!1699 = !DILocation(line: 597, column: 13, scope: !1696, atomGroup: 5, atomRank: 1)
!1700 = !DILocation(line: 598, column: 22, scope: !1701, atomGroup: 6, atomRank: 2)
!1701 = distinct !DILexicalBlock(scope: !1696, file: !3, line: 597, column: 33)
!1702 = !DILocation(line: 599, column: 9, scope: !1701)
!1703 = !DILocation(line: 601, column: 18, scope: !1704)
!1704 = distinct !DILexicalBlock(scope: !1682, file: !3, line: 600, column: 12)
!1705 = !DILocation(line: 601, column: 18, scope: !1704, atomGroup: 7, atomRank: 2)
!1706 = !DILocation(line: 0, scope: !1682)
!1707 = !DILocation(line: 603, column: 15, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1660, file: !3, line: 603, column: 9)
!1709 = !DILocation(line: 603, column: 19, scope: !1708)
!1710 = !DILocation(line: 603, column: 19, scope: !1708, atomGroup: 8, atomRank: 2)
!1711 = !DILocation(line: 603, column: 19, scope: !1708, atomGroup: 8, atomRank: 1)
!1712 = !DILocation(line: 604, column: 18, scope: !1713, atomGroup: 9, atomRank: 2)
!1713 = distinct !DILexicalBlock(scope: !1708, file: !3, line: 603, column: 24)
!1714 = !DILocation(line: 604, column: 18, scope: !1713, atomGroup: 9, atomRank: 1)
!1715 = !DILocation(line: 605, column: 5, scope: !1713)
!1716 = !DILocation(line: 606, column: 1, scope: !1660)
!1717 = !DILocation(line: 606, column: 1, scope: !1660, atomGroup: 10, atomRank: 1)
!1718 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !3, file: !3, line: 131, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1719 = !DISubprogram(name: "Vec3_Copy", scope: !3, file: !3, line: 72, type: !997, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1720 = !DISubprogram(name: "Vec3_Add", scope: !3, file: !3, line: 65, type: !1011, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1721 = distinct !DISubprogram(name: "EftMulti_Reset", scope: !3, file: !3, line: 609, type: !517, scopeLine: 609, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1722, keyInstructions: true)
!1722 = !{!1723, !1724}
!1723 = !DILocalVariable(name: "task", arg: 1, scope: !1721, file: !3, line: 609, type: !9)
!1724 = !DILocalVariable(name: "w", scope: !1721, file: !3, line: 610, type: !451)
!1725 = !DILocation(line: 0, scope: !1721)
!1726 = !DILocation(line: 610, column: 41, scope: !1721)
!1727 = !DILocation(line: 610, column: 41, scope: !1721, atomGroup: 1, atomRank: 2)
!1728 = !DILocation(line: 612, column: 14, scope: !1729)
!1729 = distinct !DILexicalBlock(scope: !1721, file: !3, line: 612, column: 9)
!1730 = !DILocation(line: 612, column: 20, scope: !1729)
!1731 = !DILocation(line: 612, column: 20, scope: !1729, atomGroup: 2, atomRank: 2)
!1732 = !DILocation(line: 612, column: 9, scope: !1729, atomGroup: 2, atomRank: 1)
!1733 = !DILocation(line: 613, column: 18, scope: !1734, atomGroup: 3, atomRank: 2)
!1734 = distinct !DILexicalBlock(scope: !1729, file: !3, line: 612, column: 29)
!1735 = !DILocation(line: 613, column: 18, scope: !1734, atomGroup: 3, atomRank: 1)
!1736 = !DILocation(line: 614, column: 28, scope: !1734)
!1737 = !DILocation(line: 614, column: 25, scope: !1734)
!1738 = !DILocation(line: 614, column: 36, scope: !1734)
!1739 = !DILocation(line: 614, column: 33, scope: !1734)
!1740 = !DILocation(line: 614, column: 9, scope: !1734)
!1741 = !DILocation(line: 615, column: 5, scope: !1734)
!1742 = !DILocation(line: 616, column: 5, scope: !1721)
!1743 = !DILocation(line: 617, column: 1, scope: !1721, atomGroup: 4, atomRank: 1)
!1744 = distinct !DISubprogram(name: "EftMulti_Draw", scope: !3, file: !3, line: 620, type: !517, scopeLine: 620, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1745, keyInstructions: true)
!1745 = !{!1746}
!1746 = !DILocalVariable(name: "task", arg: 1, scope: !1744, file: !3, line: 620, type: !9)
!1747 = !DILocation(line: 0, scope: !1744)
!1748 = !DILocation(line: 621, column: 1, scope: !1744, atomGroup: 1, atomRank: 1)
!1749 = distinct !DISubprogram(name: "EftMultiMgr_Init", scope: !3, file: !3, line: 624, type: !566, scopeLine: 624, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1750, keyInstructions: true)
!1750 = !{!1751, !1752, !1753, !1754, !1758}
!1751 = !DILocalVariable(name: "task", arg: 1, scope: !1749, file: !3, line: 624, type: !9)
!1752 = !DILocalVariable(name: "src", arg: 2, scope: !1749, file: !3, line: 624, type: !242)
!1753 = !DILocalVariable(name: "m", scope: !1749, file: !3, line: 625, type: !98)
!1754 = !DILocalVariable(name: "__r2l3", scope: !1755, file: !3, line: 630, type: !594)
!1755 = distinct !DILexicalBlock(scope: !1756, file: !3, line: 630, column: 10)
!1756 = distinct !DILexicalBlock(scope: !1757, file: !3, line: 629, column: 57)
!1757 = distinct !DILexicalBlock(scope: !1749, file: !3, line: 629, column: 9)
!1758 = !DILocalVariable(name: "__r2l4", scope: !1755, file: !3, line: 630, type: !78)
!1759 = !DILocation(line: 0, scope: !1749)
!1760 = !DILocation(line: 625, column: 44, scope: !1749)
!1761 = !DILocation(line: 625, column: 44, scope: !1749, atomGroup: 1, atomRank: 2)
!1762 = !DILocation(line: 627, column: 5, scope: !1749)
!1763 = !DILocation(line: 628, column: 12, scope: !1749)
!1764 = !DILocation(line: 628, column: 5, scope: !1749)
!1765 = !DILocation(line: 629, column: 14, scope: !1757)
!1766 = !DILocation(line: 629, column: 19, scope: !1757)
!1767 = !DILocation(line: 629, column: 31, scope: !1757, atomGroup: 2, atomRank: 1)
!1768 = !DILocation(line: 630, column: 61, scope: !1755)
!1769 = !DILocation(line: 630, column: 56, scope: !1755)
!1770 = !DILocation(line: 630, column: 34, scope: !1755, atomGroup: 4, atomRank: 2)
!1771 = !DILocation(line: 0, scope: !1755)
!1772 = !DILocation(line: 630, column: 97, scope: !1755)
!1773 = !DILocation(line: 630, column: 120, scope: !1755)
!1774 = !DILocation(line: 630, column: 103, scope: !1755)
!1775 = !DILocation(line: 631, column: 5, scope: !1756)
!1776 = !DILocation(line: 632, column: 30, scope: !1749)
!1777 = !DILocation(line: 632, column: 26, scope: !1749)
!1778 = !DILocation(line: 632, column: 43, scope: !1749)
!1779 = !DILocation(line: 632, column: 38, scope: !1749)
!1780 = !DILocation(line: 632, column: 5, scope: !1749)
!1781 = !DILocation(line: 633, column: 5, scope: !1749)
!1782 = !DILocation(line: 634, column: 1, scope: !1749, atomGroup: 6, atomRank: 1)
!1783 = !DISubprogram(name: "BtlScene_GetPackEntry", scope: !3, file: !3, line: 81, type: !1784, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1784 = !DISubroutineType(types: !1785)
!1785 = !{!594, !594, !6}
!1786 = !DISubprogram(name: "EftTexSet_Load32", scope: !3, file: !3, line: 157, type: !1787, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1787 = !DISubroutineType(types: !1788)
!1788 = !{null, !558, !594}
!1789 = distinct !DISubprogram(name: "EftMultiMgr_Term", scope: !3, file: !3, line: 637, type: !517, scopeLine: 637, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1790, keyInstructions: true)
!1790 = !{!1791}
!1791 = !DILocalVariable(name: "task", arg: 1, scope: !1789, file: !3, line: 637, type: !9)
!1792 = !DILocation(line: 0, scope: !1789)
!1793 = !DILocation(line: 638, column: 60, scope: !1789)
!1794 = !DILocation(line: 638, column: 67, scope: !1789)
!1795 = !DILocation(line: 638, column: 21, scope: !1789)
!1796 = !DILocation(line: 638, column: 5, scope: !1789)
!1797 = !DILocation(line: 639, column: 1, scope: !1789, atomGroup: 1, atomRank: 1)
!1798 = distinct !DISubprogram(name: "EftMultiMgr_Update", scope: !3, file: !3, line: 642, type: !517, scopeLine: 642, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1799, keyInstructions: true)
!1799 = !{!1800, !1801}
!1800 = !DILocalVariable(name: "task", arg: 1, scope: !1798, file: !3, line: 642, type: !9)
!1801 = !DILocalVariable(name: "m", scope: !1798, file: !3, line: 643, type: !98)
!1802 = !DILocation(line: 0, scope: !1798)
!1803 = !DILocation(line: 643, column: 44, scope: !1798)
!1804 = !DILocation(line: 643, column: 44, scope: !1798, atomGroup: 1, atomRank: 2)
!1805 = !DILocation(line: 645, column: 28, scope: !1798)
!1806 = !DILocation(line: 645, column: 24, scope: !1798)
!1807 = !DILocation(line: 645, column: 5, scope: !1798)
!1808 = !DILocation(line: 646, column: 8, scope: !1798)
!1809 = !DILocation(line: 646, column: 15, scope: !1798, atomGroup: 2, atomRank: 1)
!1810 = !DILocation(line: 647, column: 1, scope: !1798, atomGroup: 3, atomRank: 1)
!1811 = distinct !DISubprogram(name: "EftMultiMgr_Reset", scope: !3, file: !3, line: 650, type: !517, scopeLine: 650, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1812, keyInstructions: true)
!1812 = !{!1813}
!1813 = !DILocalVariable(name: "task", arg: 1, scope: !1811, file: !3, line: 650, type: !9)
!1814 = !DILocation(line: 0, scope: !1811)
!1815 = !DILocation(line: 651, column: 1, scope: !1811, atomGroup: 1, atomRank: 1)
!1816 = distinct !DISubprogram(name: "EftPropShot_InitProp", scope: !3, file: !3, line: 656, type: !517, scopeLine: 656, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1817, keyInstructions: true)
!1817 = !{!1818, !1819, !1820, !1821, !1822}
!1818 = !DILocalVariable(name: "task", arg: 1, scope: !1816, file: !3, line: 656, type: !9)
!1819 = !DILocalVariable(name: "parent", scope: !1816, file: !3, line: 657, type: !706)
!1820 = !DILocalVariable(name: "w", scope: !1816, file: !3, line: 658, type: !113)
!1821 = !DILocalVariable(name: "mgr", scope: !1816, file: !3, line: 659, type: !233)
!1822 = !DILocalVariable(name: "prop", scope: !1816, file: !3, line: 660, type: !1823)
!1823 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !215, size: 32)
!1824 = !DILocation(line: 0, scope: !1816)
!1825 = !DILocation(line: 657, column: 40, scope: !1816, atomGroup: 1, atomRank: 3)
!1826 = !DILocation(line: 657, column: 40, scope: !1816, atomGroup: 1, atomRank: 2)
!1827 = !DILocation(line: 658, column: 44, scope: !1816)
!1828 = !DILocation(line: 658, column: 44, scope: !1816, atomGroup: 2, atomRank: 2)
!1829 = !DILocation(line: 659, column: 51, scope: !1816)
!1830 = !DILocation(line: 659, column: 51, scope: !1816, atomGroup: 3, atomRank: 2)
!1831 = !DILocation(line: 660, column: 41, scope: !1816, atomGroup: 4, atomRank: 2)
!1832 = !DILocation(line: 662, column: 12, scope: !1816)
!1833 = !DILocation(line: 662, column: 5, scope: !1816)
!1834 = !DILocation(line: 663, column: 16, scope: !1816)
!1835 = !DILocation(line: 663, column: 21, scope: !1816)
!1836 = !DILocation(line: 663, column: 26, scope: !1816, atomGroup: 5, atomRank: 3)
!1837 = !DILocation(line: 663, column: 5, scope: !1816, atomGroup: 5, atomRank: 1)
!1838 = !DILocation(line: 665, column: 15, scope: !1839)
!1839 = distinct !DILexicalBlock(scope: !1816, file: !3, line: 663, column: 30)
!1840 = !DILocation(line: 665, column: 21, scope: !1839, atomGroup: 6, atomRank: 1)
!1841 = !DILocation(line: 666, column: 15, scope: !1839)
!1842 = !DILocation(line: 666, column: 24, scope: !1839, atomGroup: 7, atomRank: 1)
!1843 = !DILocation(line: 667, column: 26, scope: !1839)
!1844 = !DILocation(line: 667, column: 43, scope: !1839)
!1845 = !DILocation(line: 667, column: 59, scope: !1839)
!1846 = !DILocation(line: 667, column: 76, scope: !1839, atomGroup: 8, atomRank: 2)
!1847 = !DILocation(line: 667, column: 15, scope: !1839)
!1848 = !DILocation(line: 667, column: 23, scope: !1839, atomGroup: 8, atomRank: 1)
!1849 = !DILocation(line: 668, column: 24, scope: !1839)
!1850 = !DILocation(line: 668, column: 41, scope: !1839)
!1851 = !DILocation(line: 668, column: 57, scope: !1839, atomGroup: 9, atomRank: 2)
!1852 = !DILocation(line: 668, column: 15, scope: !1839)
!1853 = !DILocation(line: 668, column: 22, scope: !1839, atomGroup: 9, atomRank: 1)
!1854 = !DILocation(line: 670, column: 9, scope: !1839, atomGroup: 11, atomRank: 1)
!1855 = !DILocation(line: 672, column: 15, scope: !1839)
!1856 = !DILocation(line: 672, column: 21, scope: !1839, atomGroup: 12, atomRank: 1)
!1857 = !DILocation(line: 673, column: 15, scope: !1839)
!1858 = !DILocation(line: 673, column: 24, scope: !1839, atomGroup: 13, atomRank: 1)
!1859 = !DILocation(line: 675, column: 9, scope: !1839, atomGroup: 15, atomRank: 1)
!1860 = !DILocation(line: 677, column: 15, scope: !1839)
!1861 = !DILocation(line: 677, column: 21, scope: !1839, atomGroup: 16, atomRank: 1)
!1862 = !DILocation(line: 678, column: 15, scope: !1839)
!1863 = !DILocation(line: 678, column: 24, scope: !1839, atomGroup: 17, atomRank: 1)
!1864 = !DILocation(line: 680, column: 9, scope: !1839, atomGroup: 19, atomRank: 1)
!1865 = !DILocation(line: 682, column: 15, scope: !1839)
!1866 = !DILocation(line: 682, column: 21, scope: !1839, atomGroup: 20, atomRank: 1)
!1867 = !DILocation(line: 683, column: 15, scope: !1839)
!1868 = !DILocation(line: 683, column: 24, scope: !1839, atomGroup: 21, atomRank: 1)
!1869 = !DILocation(line: 685, column: 9, scope: !1839, atomGroup: 23, atomRank: 1)
!1870 = !DILocation(line: 687, column: 15, scope: !1839)
!1871 = !DILocation(line: 687, column: 21, scope: !1839, atomGroup: 24, atomRank: 1)
!1872 = !DILocation(line: 688, column: 15, scope: !1839)
!1873 = !DILocation(line: 688, column: 24, scope: !1839, atomGroup: 25, atomRank: 1)
!1874 = !DILocation(line: 690, column: 9, scope: !1839, atomGroup: 27, atomRank: 1)
!1875 = !DILocation(line: 692, column: 15, scope: !1839)
!1876 = !DILocation(line: 692, column: 21, scope: !1839, atomGroup: 28, atomRank: 1)
!1877 = !DILocation(line: 693, column: 15, scope: !1839)
!1878 = !DILocation(line: 693, column: 24, scope: !1839, atomGroup: 29, atomRank: 1)
!1879 = !DILocation(line: 695, column: 9, scope: !1839, atomGroup: 31, atomRank: 1)
!1880 = !DILocation(line: 697, column: 15, scope: !1839)
!1881 = !DILocation(line: 697, column: 21, scope: !1839, atomGroup: 32, atomRank: 1)
!1882 = !DILocation(line: 698, column: 15, scope: !1839)
!1883 = !DILocation(line: 698, column: 24, scope: !1839, atomGroup: 33, atomRank: 1)
!1884 = !DILocation(line: 700, column: 9, scope: !1839, atomGroup: 35, atomRank: 1)
!1885 = !DILocation(line: 0, scope: !1839)
!1886 = !DILocation(line: 702, column: 42, scope: !1816)
!1887 = !DILocation(line: 702, column: 37, scope: !1816)
!1888 = !DILocation(line: 702, column: 17, scope: !1816, atomGroup: 36, atomRank: 2)
!1889 = !DILocation(line: 702, column: 11, scope: !1816)
!1890 = !DILocation(line: 702, column: 15, scope: !1816, atomGroup: 36, atomRank: 1)
!1891 = !DILocation(line: 703, column: 5, scope: !1816)
!1892 = !DILocation(line: 704, column: 1, scope: !1816, atomGroup: 37, atomRank: 1)
!1893 = !DISubprogram(name: "BtlScene_RandF", scope: !3, file: !3, line: 82, type: !1894, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1894 = !DISubroutineType(types: !1895)
!1895 = !{!96}
!1896 = !DISubprogram(name: "EftObj_Create", scope: !3, file: !3, line: 136, type: !1897, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1897 = !DISubroutineType(types: !1898)
!1898 = !{!6, !558, !594}
!1899 = !DISubprogram(name: "EftObj_SetVisible", scope: !3, file: !3, line: 139, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1900 = !DISubroutineType(types: !1901)
!1901 = !{null, !6, !6}
!1902 = distinct !DISubprogram(name: "EftPropShot_UpdateProp", scope: !3, file: !3, line: 707, type: !517, scopeLine: 707, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !1903, keyInstructions: true)
!1903 = !{!1904, !1905, !1906, !1907, !1908, !1909, !1910}
!1904 = !DILocalVariable(name: "task", arg: 1, scope: !1902, file: !3, line: 707, type: !9)
!1905 = !DILocalVariable(name: "m", scope: !1902, file: !3, line: 708, type: !715)
!1906 = !DILocalVariable(name: "w", scope: !1902, file: !3, line: 709, type: !113)
!1907 = !DILocalVariable(name: "src", scope: !1902, file: !3, line: 710, type: !143)
!1908 = !DILocalVariable(name: "prop", scope: !1902, file: !3, line: 711, type: !1823)
!1909 = !DILocalVariable(name: "pitch", scope: !1902, file: !3, line: 712, type: !96)
!1910 = !DILocalVariable(name: "yaw", scope: !1902, file: !3, line: 713, type: !96)
!1911 = distinct !DIAssignID()
!1912 = !DILocation(line: 0, scope: !1902)
!1913 = !DILocation(line: 708, column: 5, scope: !1902)
!1914 = !DILocation(line: 709, column: 44, scope: !1902)
!1915 = !DILocation(line: 709, column: 44, scope: !1902, atomGroup: 1, atomRank: 2)
!1916 = !DILocation(line: 710, column: 39, scope: !1902)
!1917 = !DILocation(line: 710, column: 39, scope: !1902, atomGroup: 2, atomRank: 2)
!1918 = !DILocation(line: 715, column: 5, scope: !1902)
!1919 = !DILocation(line: 717, column: 31, scope: !1920)
!1920 = distinct !DILexicalBlock(scope: !1902, file: !3, line: 717, column: 9)
!1921 = !DILocation(line: 717, column: 9, scope: !1920)
!1922 = !DILocation(line: 717, column: 9, scope: !1920, atomGroup: 4, atomRank: 2)
!1923 = !DILocation(line: 717, column: 9, scope: !1920, atomGroup: 4, atomRank: 1)
!1924 = !DILocation(line: 718, column: 19, scope: !1925)
!1925 = distinct !DILexicalBlock(scope: !1926, file: !3, line: 718, column: 13)
!1926 = distinct !DILexicalBlock(scope: !1920, file: !3, line: 717, column: 42)
!1927 = !DILocation(line: 718, column: 25, scope: !1925)
!1928 = !DILocation(line: 718, column: 25, scope: !1925, atomGroup: 5, atomRank: 2)
!1929 = !DILocation(line: 718, column: 25, scope: !1925, atomGroup: 5, atomRank: 1)
!1930 = !DILocation(line: 719, column: 25, scope: !1931, atomGroup: 6, atomRank: 2)
!1931 = distinct !DILexicalBlock(scope: !1925, file: !3, line: 718, column: 33)
!1932 = !DILocation(line: 719, column: 25, scope: !1931, atomGroup: 6, atomRank: 1)
!1933 = !DILocation(line: 720, column: 9, scope: !1931)
!1934 = !DILocation(line: 721, column: 28, scope: !1926)
!1935 = !DILocation(line: 721, column: 19, scope: !1926)
!1936 = !DILocation(line: 721, column: 37, scope: !1926)
!1937 = !DILocation(line: 721, column: 33, scope: !1926)
!1938 = !DILocation(line: 721, column: 9, scope: !1926)
!1939 = !DILocation(line: 722, column: 21, scope: !1926)
!1940 = !DILocation(line: 722, column: 21, scope: !1926, atomGroup: 7, atomRank: 2)
!1941 = !DILocation(line: 722, column: 21, scope: !1926, atomGroup: 7, atomRank: 1)
!1942 = !DILocation(line: 723, column: 5, scope: !1926)
!1943 = !DILocation(line: 724, column: 31, scope: !1944)
!1944 = distinct !DILexicalBlock(scope: !1902, file: !3, line: 724, column: 9)
!1945 = !DILocation(line: 724, column: 9, scope: !1944)
!1946 = !DILocation(line: 724, column: 9, scope: !1944, atomGroup: 8, atomRank: 2)
!1947 = !DILocation(line: 724, column: 9, scope: !1944, atomGroup: 8, atomRank: 1)
!1948 = !DILocation(line: 725, column: 21, scope: !1949)
!1949 = distinct !DILexicalBlock(scope: !1950, file: !3, line: 725, column: 13)
!1950 = distinct !DILexicalBlock(scope: !1944, file: !3, line: 724, column: 42)
!1951 = !DILocation(line: 725, column: 13, scope: !1949, atomGroup: 9, atomRank: 1)
!1952 = !DILocation(line: 728, column: 36, scope: !1950)
!1953 = !DILocation(line: 728, column: 42, scope: !1950, atomGroup: 11, atomRank: 2)
!1954 = !DILocation(line: 728, column: 21, scope: !1950, atomGroup: 11, atomRank: 1)
!1955 = !DILocation(line: 729, column: 5, scope: !1950)
!1956 = !DILocation(line: 730, column: 12, scope: !1957)
!1957 = distinct !DILexicalBlock(scope: !1902, file: !3, line: 730, column: 9)
!1958 = !DILocation(line: 730, column: 18, scope: !1957)
!1959 = !DILocation(line: 730, column: 18, scope: !1957, atomGroup: 12, atomRank: 2)
!1960 = !DILocation(line: 730, column: 18, scope: !1957, atomGroup: 12, atomRank: 1)
!1961 = !DILocation(line: 731, column: 21, scope: !1962, atomGroup: 13, atomRank: 2)
!1962 = distinct !DILexicalBlock(scope: !1957, file: !3, line: 730, column: 23)
!1963 = !DILocation(line: 731, column: 21, scope: !1962, atomGroup: 13, atomRank: 1)
!1964 = !DILocation(line: 732, column: 5, scope: !1962)
!1965 = !DILocation(line: 733, column: 15, scope: !1966)
!1966 = distinct !DILexicalBlock(scope: !1902, file: !3, line: 733, column: 9)
!1967 = !DILocation(line: 733, column: 21, scope: !1966)
!1968 = !DILocation(line: 733, column: 21, scope: !1966, atomGroup: 14, atomRank: 2)
!1969 = !DILocation(line: 733, column: 21, scope: !1966, atomGroup: 14, atomRank: 1)
!1970 = !DILocation(line: 734, column: 25, scope: !1971)
!1971 = distinct !DILexicalBlock(scope: !1972, file: !3, line: 734, column: 13)
!1972 = distinct !DILexicalBlock(scope: !1966, file: !3, line: 733, column: 26)
!1973 = !DILocation(line: 734, column: 25, scope: !1971, atomGroup: 15, atomRank: 2)
!1974 = !DILocation(line: 734, column: 25, scope: !1971, atomGroup: 15, atomRank: 1)
!1975 = !DILocation(line: 735, column: 30, scope: !1976)
!1976 = distinct !DILexicalBlock(scope: !1971, file: !3, line: 734, column: 33)
!1977 = !DILocation(line: 735, column: 23, scope: !1976)
!1978 = !DILocation(line: 735, column: 39, scope: !1976)
!1979 = !DILocation(line: 735, column: 35, scope: !1976)
!1980 = !DILocation(line: 735, column: 13, scope: !1976)
!1981 = !DILocation(line: 737, column: 19, scope: !1982)
!1982 = distinct !DILexicalBlock(scope: !1972, file: !3, line: 737, column: 13)
!1983 = !DILocation(line: 736, column: 9, scope: !1976)
!1984 = !DILocation(line: 737, column: 25, scope: !1982)
!1985 = !DILocation(line: 737, column: 25, scope: !1982, atomGroup: 16, atomRank: 2)
!1986 = !DILocation(line: 737, column: 25, scope: !1982, atomGroup: 16, atomRank: 1)
!1987 = !DILocation(line: 738, column: 37, scope: !1988)
!1988 = distinct !DILexicalBlock(scope: !1982, file: !3, line: 737, column: 33)
!1989 = !DILocation(line: 738, column: 19, scope: !1988)
!1990 = !DILocation(line: 738, column: 28, scope: !1988)
!1991 = !DILocation(line: 738, column: 28, scope: !1988, atomGroup: 17, atomRank: 2)
!1992 = !DILocation(line: 738, column: 28, scope: !1988, atomGroup: 17, atomRank: 1)
!1993 = !DILocation(line: 739, column: 49, scope: !1988)
!1994 = !DILocation(line: 739, column: 31, scope: !1988)
!1995 = !DILocation(line: 739, column: 84, scope: !1988)
!1996 = !DILocation(line: 739, column: 76, scope: !1988)
!1997 = !DILocation(line: 739, column: 26, scope: !1988)
!1998 = !DILocation(line: 739, column: 28, scope: !1988)
!1999 = !DILocation(line: 739, column: 28, scope: !1988, atomGroup: 18, atomRank: 2)
!2000 = !DILocation(line: 739, column: 28, scope: !1988, atomGroup: 18, atomRank: 1)
!2001 = !DILocation(line: 742, column: 15, scope: !2002)
!2002 = distinct !DILexicalBlock(scope: !1902, file: !3, line: 742, column: 9)
!2003 = !DILocation(line: 740, column: 9, scope: !1988)
!2004 = !DILocation(line: 742, column: 21, scope: !2002)
!2005 = !DILocation(line: 742, column: 21, scope: !2002, atomGroup: 19, atomRank: 2)
!2006 = !DILocation(line: 742, column: 21, scope: !2002, atomGroup: 19, atomRank: 1)
!2007 = !DILocation(line: 743, column: 26, scope: !2008)
!2008 = distinct !DILexicalBlock(scope: !2002, file: !3, line: 742, column: 26)
!2009 = !DILocation(line: 743, column: 19, scope: !2008)
!2010 = !DILocation(line: 743, column: 35, scope: !2008)
!2011 = !DILocation(line: 743, column: 31, scope: !2008)
!2012 = !DILocation(line: 743, column: 9, scope: !2008)
!2013 = !DILocation(line: 744, column: 29, scope: !2008)
!2014 = !DILocation(line: 744, column: 29, scope: !2008, atomGroup: 20, atomRank: 2)
!2015 = !DILocation(line: 744, column: 15, scope: !2008)
!2016 = !DILocation(line: 744, column: 21, scope: !2008, atomGroup: 20, atomRank: 1)
!2017 = !DILocation(line: 746, column: 15, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1902, file: !3, line: 746, column: 9)
!2019 = !DILocation(line: 745, column: 5, scope: !2008)
!2020 = !DILocation(line: 746, column: 21, scope: !2018)
!2021 = !DILocation(line: 746, column: 21, scope: !2018, atomGroup: 21, atomRank: 2)
!2022 = !DILocation(line: 746, column: 21, scope: !2018, atomGroup: 21, atomRank: 1)
!2023 = !DILocation(line: 747, column: 50, scope: !2024)
!2024 = distinct !DILexicalBlock(scope: !2018, file: !3, line: 746, column: 29)
!2025 = !DILocation(line: 747, column: 54, scope: !2024)
!2026 = !DILocation(line: 747, column: 46, scope: !2024)
!2027 = !DILocation(line: 747, column: 35, scope: !2024)
!2028 = !DILocation(line: 747, column: 17, scope: !2024, atomGroup: 22, atomRank: 2)
!2029 = !DILocation(line: 748, column: 52, scope: !2024)
!2030 = !DILocation(line: 748, column: 62, scope: !2024)
!2031 = !DILocation(line: 748, column: 33, scope: !2024)
!2032 = !DILocation(line: 748, column: 15, scope: !2024, atomGroup: 23, atomRank: 2)
!2033 = !DILocation(line: 749, column: 9, scope: !2024)
!2034 = !DILocation(line: 750, column: 44, scope: !2024)
!2035 = !DILocation(line: 750, column: 9, scope: !2024)
!2036 = !DILocation(line: 751, column: 19, scope: !2037)
!2037 = distinct !DILexicalBlock(scope: !2024, file: !3, line: 751, column: 13)
!2038 = !DILocation(line: 751, column: 25, scope: !2037)
!2039 = !DILocation(line: 751, column: 25, scope: !2037, atomGroup: 24, atomRank: 2)
!2040 = !DILocation(line: 751, column: 25, scope: !2037, atomGroup: 24, atomRank: 1)
!2041 = !DILocation(line: 752, column: 13, scope: !2042)
!2042 = distinct !DILexicalBlock(scope: !2037, file: !3, line: 751, column: 30)
!2043 = !DILocation(line: 753, column: 9, scope: !2042)
!2044 = !DILocation(line: 754, column: 9, scope: !2024)
!2045 = !DILocation(line: 755, column: 9, scope: !2024)
!2046 = !DILocation(line: 756, column: 38, scope: !2024)
!2047 = !DILocation(line: 756, column: 31, scope: !2024)
!2048 = !DILocation(line: 756, column: 9, scope: !2024)
!2049 = !DILocation(line: 757, column: 38, scope: !2024)
!2050 = !DILocation(line: 757, column: 31, scope: !2024)
!2051 = !DILocation(line: 757, column: 9, scope: !2024)
!2052 = !DILocation(line: 758, column: 29, scope: !2024)
!2053 = !DILocation(line: 758, column: 9, scope: !2024)
!2054 = !DILocation(line: 759, column: 5, scope: !2024)
!2055 = !DILocation(line: 760, column: 1, scope: !1902)
!2056 = !DILocation(line: 760, column: 1, scope: !1902, atomGroup: 25, atomRank: 1)
!2057 = !DISubprogram(name: "EftMath_WrapAngle", scope: !3, file: !3, line: 77, type: !2058, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2058 = !DISubroutineType(types: !2059)
!2059 = !{!96, !96}
!2060 = !DISubprogram(name: "Mathf_Cos", scope: !3, file: !3, line: 60, type: !2058, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2061 = !DISubprogram(name: "Mathf_Asin", scope: !3, file: !3, line: 61, type: !2058, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2062 = !DISubprogram(name: "Mtx_ScaleDiagUniform", scope: !3, file: !3, line: 73, type: !1008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2063 = !DISubprogram(name: "Mtx_RotateX", scope: !3, file: !3, line: 74, type: !1008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2064 = !DISubprogram(name: "Mtx_Translate", scope: !3, file: !3, line: 75, type: !2065, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2065 = !DISubroutineType(types: !2066)
!2066 = !{null, !1002, !1002, !558}
!2067 = !DISubprogram(name: "EftObj_SetMtx", scope: !3, file: !3, line: 138, type: !2068, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2068 = !DISubroutineType(types: !2069)
!2069 = !{null, !6, !1002}
!2070 = distinct !DISubprogram(name: "EftPropShot_ShowProp", scope: !3, file: !3, line: 763, type: !517, scopeLine: 763, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2071, keyInstructions: true)
!2071 = !{!2072, !2073, !2074, !2075}
!2072 = !DILocalVariable(name: "task", arg: 1, scope: !2070, file: !3, line: 763, type: !9)
!2073 = !DILocalVariable(name: "w", scope: !2070, file: !3, line: 764, type: !113)
!2074 = !DILocalVariable(name: "prop", scope: !2070, file: !3, line: 765, type: !1823)
!2075 = !DILocalVariable(name: "src", scope: !2070, file: !3, line: 766, type: !143)
!2076 = !DILocation(line: 0, scope: !2070)
!2077 = !DILocation(line: 764, column: 44, scope: !2070)
!2078 = !DILocation(line: 764, column: 44, scope: !2070, atomGroup: 1, atomRank: 2)
!2079 = !DILocation(line: 768, column: 15, scope: !2080)
!2080 = distinct !DILexicalBlock(scope: !2070, file: !3, line: 768, column: 9)
!2081 = !DILocation(line: 768, column: 21, scope: !2080)
!2082 = !DILocation(line: 768, column: 21, scope: !2080, atomGroup: 4, atomRank: 2)
!2083 = !DILocation(line: 768, column: 21, scope: !2080, atomGroup: 4, atomRank: 1)
!2084 = !DILocation(line: 766, column: 39, scope: !2070)
!2085 = !DILocation(line: 766, column: 39, scope: !2070, atomGroup: 3, atomRank: 2)
!2086 = !DILocation(line: 769, column: 43, scope: !2087)
!2087 = distinct !DILexicalBlock(scope: !2088, file: !3, line: 769, column: 13)
!2088 = distinct !DILexicalBlock(scope: !2080, file: !3, line: 768, column: 29)
!2089 = !DILocation(line: 769, column: 14, scope: !2087)
!2090 = !DILocation(line: 769, column: 14, scope: !2087, atomGroup: 5, atomRank: 2)
!2091 = !DILocation(line: 0, scope: !2087)
!2092 = !DILocation(line: 769, column: 13, scope: !2087, atomGroup: 5, atomRank: 1)
!2093 = !DILocation(line: 770, column: 13, scope: !2094)
!2094 = distinct !DILexicalBlock(scope: !2087, file: !3, line: 769, column: 54)
!2095 = !DILocation(line: 771, column: 9, scope: !2094)
!2096 = !DILocation(line: 772, column: 13, scope: !2097)
!2097 = distinct !DILexicalBlock(scope: !2087, file: !3, line: 771, column: 16)
!2098 = !DILocation(line: 775, column: 33, scope: !2099)
!2099 = distinct !DILexicalBlock(scope: !2080, file: !3, line: 774, column: 12)
!2100 = !DILocation(line: 775, column: 9, scope: !2099)
!2101 = !DILocation(line: 777, column: 1, scope: !2070, atomGroup: 6, atomRank: 1)
!2102 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !3, file: !3, line: 80, type: !1215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2103 = distinct !DISubprogram(name: "EftPropShot_FreeProp", scope: !3, file: !3, line: 780, type: !517, scopeLine: 780, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2104, keyInstructions: true)
!2104 = !{!2105}
!2105 = !DILocalVariable(name: "task", arg: 1, scope: !2103, file: !3, line: 780, type: !9)
!2106 = !DILocation(line: 0, scope: !2103)
!2107 = !DILocation(line: 781, column: 58, scope: !2103)
!2108 = !DILocation(line: 781, column: 70, scope: !2103)
!2109 = !DILocation(line: 781, column: 5, scope: !2103)
!2110 = !DILocation(line: 782, column: 1, scope: !2103, atomGroup: 1, atomRank: 1)
!2111 = !DISubprogram(name: "EftObj_Destroy", scope: !3, file: !3, line: 137, type: !586, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2112 = distinct !DISubprogram(name: "EftPropShot_AddHit", scope: !3, file: !3, line: 785, type: !517, scopeLine: 785, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2113, keyInstructions: true)
!2113 = !{!2114, !2115, !2116, !2137, !2138, !2141, !2142, !2144}
!2114 = !DILocalVariable(name: "task", arg: 1, scope: !2112, file: !3, line: 785, type: !9)
!2115 = !DILocalVariable(name: "w", scope: !2112, file: !3, line: 786, type: !113)
!2116 = !DILocalVariable(name: "rec", scope: !2112, file: !3, line: 787, type: !2117)
!2117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2118, size: 32)
!2118 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJHitRec", file: !11, line: 237, baseType: !2119)
!2119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJHitRec", file: !11, line: 224, size: 3200, elements: !2120)
!2120 = !{!2121, !2122, !2124, !2125, !2126, !2127, !2128, !2129, !2130, !2131, !2132, !2133}
!2121 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !2119, file: !11, line: 225, baseType: !6, size: 32)
!2122 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !2119, file: !11, line: 226, baseType: !2123, size: 96, offset: 32)
!2123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 96, elements: !204)
!2124 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !2119, file: !11, line: 227, baseType: !131, size: 128, align: 128, offset: 128)
!2125 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2119, file: !11, line: 228, baseType: !131, size: 128, align: 128, offset: 256)
!2126 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !2119, file: !11, line: 229, baseType: !131, size: 128, align: 128, offset: 384)
!2127 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !2119, file: !11, line: 230, baseType: !131, size: 128, align: 128, offset: 512)
!2128 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2119, file: !11, line: 231, baseType: !6, size: 32, offset: 640)
!2129 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !2119, file: !11, line: 232, baseType: !127, size: 96, offset: 672)
!2130 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !2119, file: !11, line: 233, baseType: !706, size: 32, offset: 768)
!2131 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !2119, file: !11, line: 234, baseType: !143, size: 32, offset: 800)
!2132 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !2119, file: !11, line: 235, baseType: !45, size: 32, offset: 832)
!2133 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !2119, file: !11, line: 236, baseType: !2134, size: 2336, offset: 864)
!2134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 2336, elements: !2135)
!2135 = !{!2136}
!2136 = !DISubrange(count: 292)
!2137 = !DILocalVariable(name: "r", scope: !2112, file: !3, line: 788, type: !96)
!2138 = !DILocalVariable(name: "a", scope: !2139, file: !3, line: 799, type: !45)
!2139 = distinct !DILexicalBlock(scope: !2140, file: !3, line: 798, column: 13)
!2140 = distinct !DILexicalBlock(scope: !2112, file: !3, line: 797, column: 33)
!2141 = !DILocalVariable(name: "b", scope: !2139, file: !3, line: 800, type: !45)
!2142 = !DILocalVariable(name: "a", scope: !2143, file: !3, line: 808, type: !45)
!2143 = distinct !DILexicalBlock(scope: !2140, file: !3, line: 807, column: 13)
!2144 = !DILocalVariable(name: "b", scope: !2143, file: !3, line: 809, type: !45)
!2145 = !DILocation(line: 0, scope: !2112)
!2146 = !DILocation(line: 786, column: 44, scope: !2112)
!2147 = !DILocation(line: 786, column: 44, scope: !2112, atomGroup: 1, atomRank: 2)
!2148 = !DILocation(line: 787, column: 39, scope: !2112, atomGroup: 2, atomRank: 3)
!2149 = !DILocation(line: 787, column: 39, scope: !2112, atomGroup: 2, atomRank: 2)
!2150 = !DILocation(line: 790, column: 10, scope: !2112)
!2151 = !DILocation(line: 790, column: 22, scope: !2112)
!2152 = !DILocation(line: 790, column: 22, scope: !2112, atomGroup: 3, atomRank: 1)
!2153 = !DILocation(line: 791, column: 10, scope: !2112)
!2154 = !DILocation(line: 791, column: 19, scope: !2112)
!2155 = !DILocation(line: 791, column: 19, scope: !2112, atomGroup: 4, atomRank: 1)
!2156 = !DILocation(line: 792, column: 10, scope: !2112)
!2157 = !DILocation(line: 792, column: 20, scope: !2112)
!2158 = !DILocation(line: 792, column: 20, scope: !2112, atomGroup: 5, atomRank: 1)
!2159 = !DILocation(line: 793, column: 10, scope: !2112)
!2160 = !DILocation(line: 793, column: 19, scope: !2112)
!2161 = !DILocation(line: 793, column: 19, scope: !2112, atomGroup: 6, atomRank: 1)
!2162 = !DILocation(line: 794, column: 12, scope: !2112)
!2163 = !DILocation(line: 794, column: 46, scope: !2112)
!2164 = !DILocation(line: 794, column: 43, scope: !2112)
!2165 = !DILocation(line: 794, column: 21, scope: !2112)
!2166 = !DILocation(line: 794, column: 19, scope: !2112, atomGroup: 7, atomRank: 2)
!2167 = !DILocation(line: 795, column: 17, scope: !2112, atomGroup: 8, atomRank: 2)
!2168 = !DILocation(line: 795, column: 10, scope: !2112)
!2169 = !DILocation(line: 795, column: 15, scope: !2112, atomGroup: 8, atomRank: 1)
!2170 = !DILocation(line: 796, column: 19, scope: !2112)
!2171 = !DILocation(line: 796, column: 19, scope: !2112, atomGroup: 9, atomRank: 2)
!2172 = !DILocation(line: 796, column: 10, scope: !2112)
!2173 = !DILocation(line: 796, column: 14, scope: !2112, atomGroup: 9, atomRank: 1)
!2174 = !DILocation(line: 797, column: 21, scope: !2112)
!2175 = !DILocation(line: 797, column: 26, scope: !2112)
!2176 = !DILocation(line: 797, column: 26, scope: !2112, atomGroup: 10, atomRank: 3)
!2177 = !DILocation(line: 797, column: 5, scope: !2112, atomGroup: 10, atomRank: 1)
!2178 = !DILocation(line: 799, column: 35, scope: !2139, atomGroup: 11, atomRank: 3)
!2179 = !DILocation(line: 0, scope: !2139)
!2180 = !DILocation(line: 800, column: 35, scope: !2139, atomGroup: 12, atomRank: 3)
!2181 = !DILocation(line: 802, column: 31, scope: !2139)
!2182 = !DILocation(line: 802, column: 27, scope: !2139)
!2183 = !DILocation(line: 802, column: 39, scope: !2139)
!2184 = !DILocation(line: 802, column: 9, scope: !2139)
!2185 = !DILocation(line: 803, column: 39, scope: !2139)
!2186 = !DILocation(line: 803, column: 9, scope: !2139)
!2187 = !DILocation(line: 804, column: 9, scope: !2139)
!2188 = !DILocation(line: 808, column: 35, scope: !2143, atomGroup: 14, atomRank: 3)
!2189 = !DILocation(line: 0, scope: !2143)
!2190 = !DILocation(line: 809, column: 35, scope: !2143, atomGroup: 15, atomRank: 3)
!2191 = !DILocation(line: 811, column: 26, scope: !2143)
!2192 = !DILocation(line: 811, column: 9, scope: !2143)
!2193 = !DILocation(line: 812, column: 26, scope: !2143)
!2194 = !DILocation(line: 812, column: 9, scope: !2143)
!2195 = !DILocation(line: 813, column: 9, scope: !2143)
!2196 = !DILocation(line: 819, column: 5, scope: !2112)
!2197 = !DILocation(line: 820, column: 1, scope: !2112)
!2198 = !DILocation(line: 820, column: 1, scope: !2112, atomGroup: 18, atomRank: 1)
!2199 = !DISubprogram(name: "EftHit_GetNew", scope: !3, file: !3, line: 140, type: !2200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2200 = !DISubroutineType(types: !2201)
!2201 = !{!2202}
!2202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2118, size: 64)
!2203 = !DISubprogram(name: "EftEmit_GetTrailWidth", scope: !3, file: !3, line: 135, type: !2204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2204 = !DISubroutineType(types: !2205)
!2205 = !{!96, !558}
!2206 = !DISubprogram(name: "EftHitArena_AllocBox", scope: !3, file: !3, line: 143, type: !2207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2207 = !DISubroutineType(types: !2208)
!2208 = !{!558}
!2209 = !DISubprogram(name: "ColCapsule_Set", scope: !3, file: !3, line: 147, type: !2210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2210 = !DISubroutineType(types: !2211)
!2211 = !{null, !558, !558, !558, !96}
!2212 = !DISubprogram(name: "EftHit_SetShapeBoxes", scope: !3, file: !3, line: 145, type: !2213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2213 = !DISubroutineType(types: !2214)
!2214 = !{null, !2202, !558, !558}
!2215 = !DISubprogram(name: "EftHitArena_AllocSphere", scope: !3, file: !3, line: 142, type: !2207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2216 = !DISubprogram(name: "ColSphere_Set", scope: !3, file: !3, line: 146, type: !1657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2217 = !DISubprogram(name: "EftHit_SetShapeSpheres", scope: !3, file: !3, line: 144, type: !2213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2218 = !DISubprogram(name: "EftHit_Add", scope: !3, file: !3, line: 141, type: !2219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2219 = !DISubroutineType(types: !2220)
!2220 = !{null, !2202}
!2221 = distinct !DISubprogram(name: "EftPropShot_UpdateBlur", scope: !3, file: !3, line: 823, type: !517, scopeLine: 823, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2222, keyInstructions: true)
!2222 = !{!2223, !2224, !2225, !2226, !2227, !2231, !2232, !2233, !2234, !2235, !2236}
!2223 = !DILocalVariable(name: "task", arg: 1, scope: !2221, file: !3, line: 823, type: !9)
!2224 = !DILocalVariable(name: "pos", scope: !2221, file: !3, line: 824, type: !131)
!2225 = !DILocalVariable(name: "w", scope: !2221, file: !3, line: 825, type: !113)
!2226 = !DILocalVariable(name: "src", scope: !2221, file: !3, line: 826, type: !143)
!2227 = !DILocalVariable(name: "bits", scope: !2228, file: !3, line: 829, type: !2230)
!2228 = distinct !DILexicalBlock(scope: !2229, file: !3, line: 828, column: 32)
!2229 = distinct !DILexicalBlock(scope: !2221, file: !3, line: 828, column: 9)
!2230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 192, elements: !28)
!2231 = !DILocalVariable(name: "on", scope: !2228, file: !3, line: 830, type: !6)
!2232 = !DILocalVariable(name: "off", scope: !2228, file: !3, line: 831, type: !6)
!2233 = !DILocalVariable(name: "t", scope: !2228, file: !3, line: 832, type: !96)
!2234 = !DILocalVariable(name: "a", scope: !2228, file: !3, line: 833, type: !6)
!2235 = !DILocalVariable(name: "b", scope: !2228, file: !3, line: 834, type: !6)
!2236 = !DILocalVariable(name: "c", scope: !2228, file: !3, line: 835, type: !6)
!2237 = distinct !DIAssignID()
!2238 = !DILocation(line: 0, scope: !2221)
!2239 = distinct !DIAssignID()
!2240 = !DILocation(line: 0, scope: !2228)
!2241 = !DILocation(line: 824, column: 5, scope: !2221)
!2242 = !DILocation(line: 825, column: 44, scope: !2221)
!2243 = !DILocation(line: 825, column: 44, scope: !2221, atomGroup: 1, atomRank: 2)
!2244 = !DILocation(line: 826, column: 39, scope: !2221)
!2245 = !DILocation(line: 826, column: 39, scope: !2221, atomGroup: 2, atomRank: 2)
!2246 = !DILocation(line: 828, column: 14, scope: !2229)
!2247 = !DILocation(line: 828, column: 19, scope: !2229)
!2248 = !DILocation(line: 828, column: 26, scope: !2229, atomGroup: 3, atomRank: 2)
!2249 = !DILocation(line: 828, column: 26, scope: !2229, atomGroup: 3, atomRank: 1)
!2250 = distinct !DIAssignID()
!2251 = !DILocation(line: 830, column: 18, scope: !2228)
!2252 = !DILocation(line: 830, column: 18, scope: !2228, atomGroup: 5, atomRank: 2)
!2253 = !DILocation(line: 831, column: 34, scope: !2228)
!2254 = !DILocation(line: 831, column: 19, scope: !2228)
!2255 = !DILocation(line: 831, column: 19, scope: !2228, atomGroup: 6, atomRank: 2)
!2256 = !DILocation(line: 837, column: 35, scope: !2257)
!2257 = distinct !DILexicalBlock(scope: !2228, file: !3, line: 837, column: 13)
!2258 = !DILocation(line: 837, column: 13, scope: !2257)
!2259 = !DILocation(line: 837, column: 13, scope: !2257, atomGroup: 7, atomRank: 2)
!2260 = !DILocation(line: 837, column: 13, scope: !2257, atomGroup: 7, atomRank: 1)
!2261 = !DILocation(line: 838, column: 22, scope: !2262)
!2262 = distinct !DILexicalBlock(scope: !2257, file: !3, line: 837, column: 47)
!2263 = !DILocation(line: 838, column: 22, scope: !2262, atomGroup: 8, atomRank: 2)
!2264 = !DILocation(line: 838, column: 22, scope: !2262, atomGroup: 8, atomRank: 1)
!2265 = !DILocation(line: 839, column: 40, scope: !2262)
!2266 = !DILocation(line: 839, column: 13, scope: !2262)
!2267 = !DILocation(line: 840, column: 31, scope: !2262)
!2268 = !DILocation(line: 840, column: 27, scope: !2262)
!2269 = !DILocation(line: 840, column: 47, scope: !2262)
!2270 = !DILocation(line: 840, column: 13, scope: !2262)
!2271 = !DILocation(line: 841, column: 9, scope: !2262)
!2272 = !DILocation(line: 842, column: 35, scope: !2273)
!2273 = distinct !DILexicalBlock(scope: !2228, file: !3, line: 842, column: 13)
!2274 = !DILocation(line: 842, column: 13, scope: !2273)
!2275 = !DILocation(line: 842, column: 13, scope: !2273, atomGroup: 9, atomRank: 2)
!2276 = !DILocation(line: 846, column: 16, scope: !2277)
!2277 = distinct !DILexicalBlock(scope: !2228, file: !3, line: 846, column: 13)
!2278 = !DILocation(line: 842, column: 13, scope: !2273, atomGroup: 9, atomRank: 1)
!2279 = !DILocation(line: 843, column: 16, scope: !2280)
!2280 = distinct !DILexicalBlock(scope: !2273, file: !3, line: 842, column: 48)
!2281 = !DILocation(line: 843, column: 21, scope: !2280, atomGroup: 10, atomRank: 1)
!2282 = !DILocation(line: 844, column: 22, scope: !2280, atomGroup: 11, atomRank: 2)
!2283 = !DILocation(line: 844, column: 22, scope: !2280, atomGroup: 11, atomRank: 1)
!2284 = !DILocation(line: 845, column: 9, scope: !2280)
!2285 = !DILocation(line: 846, column: 22, scope: !2277)
!2286 = !DILocation(line: 846, column: 22, scope: !2277, atomGroup: 12, atomRank: 2)
!2287 = !DILocation(line: 846, column: 22, scope: !2277, atomGroup: 12, atomRank: 1)
!2288 = !DILocation(line: 847, column: 21, scope: !2289, atomGroup: 13, atomRank: 2)
!2289 = distinct !DILexicalBlock(scope: !2277, file: !3, line: 846, column: 31)
!2290 = !DILocation(line: 847, column: 21, scope: !2289, atomGroup: 13, atomRank: 1)
!2291 = !DILocation(line: 848, column: 25, scope: !2292, atomGroup: 14, atomRank: 2)
!2292 = distinct !DILexicalBlock(scope: !2289, file: !3, line: 848, column: 17)
!2293 = !DILocation(line: 848, column: 25, scope: !2292, atomGroup: 14, atomRank: 1)
!2294 = !DILocation(line: 849, column: 25, scope: !2295, atomGroup: 15, atomRank: 1)
!2295 = distinct !DILexicalBlock(scope: !2292, file: !3, line: 848, column: 42)
!2296 = !DILocation(line: 850, column: 13, scope: !2295)
!2297 = !DILocation(line: 852, column: 16, scope: !2228, atomGroup: 16, atomRank: 2)
!2298 = !DILocation(line: 853, column: 15, scope: !2228, atomGroup: 17, atomRank: 3)
!2299 = !DILocation(line: 853, column: 13, scope: !2228, atomGroup: 17, atomRank: 2)
!2300 = !DILocation(line: 854, column: 15, scope: !2228, atomGroup: 18, atomRank: 3)
!2301 = !DILocation(line: 854, column: 13, scope: !2228, atomGroup: 18, atomRank: 2)
!2302 = !DILocation(line: 855, column: 15, scope: !2228, atomGroup: 19, atomRank: 3)
!2303 = !DILocation(line: 855, column: 13, scope: !2228, atomGroup: 19, atomRank: 2)
!2304 = !DILocation(line: 856, column: 52, scope: !2228)
!2305 = !DILocation(line: 856, column: 9, scope: !2228)
!2306 = !DILocation(line: 857, column: 52, scope: !2228)
!2307 = !DILocation(line: 857, column: 9, scope: !2228)
!2308 = !DILocation(line: 858, column: 52, scope: !2228)
!2309 = !DILocation(line: 858, column: 9, scope: !2228)
!2310 = !DILocation(line: 859, column: 9, scope: !2228)
!2311 = !DILocation(line: 860, column: 34, scope: !2228)
!2312 = !DILocation(line: 860, column: 30, scope: !2228)
!2313 = !DILocation(line: 860, column: 9, scope: !2228)
!2314 = !DILocation(line: 861, column: 5, scope: !2228)
!2315 = !DILocation(line: 862, column: 1, scope: !2221)
!2316 = !DILocation(line: 862, column: 1, scope: !2221, atomGroup: 20, atomRank: 1)
!2317 = !DISubprogram(name: "StgBlur_SetColor0Rgba", scope: !3, file: !3, line: 150, type: !2318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2318 = !DISubroutineType(types: !2319)
!2319 = !{null, !6, !6, !6, !6, !6}
!2320 = !DISubprogram(name: "StgBlur_SetColor1Rgba", scope: !3, file: !3, line: 151, type: !2318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2321 = !DISubprogram(name: "StgBlur_SetColor2Rgba", scope: !3, file: !3, line: 152, type: !2318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2322 = !DISubprogram(name: "StgBlur_SetColor3Rgba", scope: !3, file: !3, line: 153, type: !2318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2323 = !DISubprogram(name: "StgBlur_SetCenter", scope: !3, file: !3, line: 149, type: !2324, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2324 = !DISubroutineType(types: !2325)
!2325 = !{null, !6, !558, !6}
!2326 = !DILocation(line: 0, scope: !330)
!2327 = !DILocation(line: 866, column: 44, scope: !330)
!2328 = !DILocation(line: 866, column: 44, scope: !330, atomGroup: 1, atomRank: 2)
!2329 = !DILocation(line: 869, column: 5, scope: !330, atomGroup: 203, atomRank: 1)
!2330 = !DILocation(line: 870, column: 19, scope: !340)
!2331 = !DILocation(line: 870, column: 13, scope: !340)
!2332 = !DILocation(line: 870, column: 29, scope: !340)
!2333 = !DILocation(line: 870, column: 24, scope: !340)
!2334 = !DILocation(line: 870, column: 24, scope: !340, atomGroup: 5, atomRank: 2)
!2335 = !DILocation(line: 870, column: 24, scope: !340, atomGroup: 5, atomRank: 1)
!2336 = !DILocation(line: 871, column: 40, scope: !339)
!2337 = !DILocation(line: 871, column: 52, scope: !339, atomGroup: 6, atomRank: 2)
!2338 = !DILocation(line: 0, scope: !339)
!2339 = !DILocation(line: 877, column: 22, scope: !2340, atomGroup: 7, atomRank: 2)
!2340 = distinct !DILexicalBlock(scope: !339, file: !3, line: 877, column: 17)
!2341 = !DILocation(line: 877, column: 22, scope: !2340, atomGroup: 7, atomRank: 1)
!2342 = !DILocation(line: 888, column: 29, scope: !346)
!2343 = !DILocation(line: 888, column: 27, scope: !346, atomGroup: 200, atomRank: 1)
!2344 = !DILocation(line: 888, column: 13, scope: !339, atomGroup: 201, atomRank: 1)
!2345 = !DILocation(line: 879, column: 37, scope: !2346, atomGroup: 8, atomRank: 1)
!2346 = distinct !DILexicalBlock(scope: !2347, file: !3, line: 879, column: 21)
!2347 = distinct !DILexicalBlock(scope: !2340, file: !3, line: 877, column: 28)
!2348 = !DILocation(line: 879, column: 42, scope: !2346)
!2349 = !DILocation(line: 879, column: 58, scope: !2346)
!2350 = !DILocation(line: 879, column: 58, scope: !2346, atomGroup: 9, atomRank: 2)
!2351 = !DILocation(line: 879, column: 37, scope: !2346, atomGroup: 9, atomRank: 1)
!2352 = !DILocation(line: 881, column: 37, scope: !2353, atomGroup: 10, atomRank: 2)
!2353 = distinct !DILexicalBlock(scope: !2346, file: !3, line: 879, column: 72)
!2354 = !DILocation(line: 881, column: 37, scope: !2353, atomGroup: 10, atomRank: 1)
!2355 = !DILocation(line: 882, column: 21, scope: !2353)
!2356 = !DILocation(line: 883, column: 17, scope: !2353)
!2357 = !DILocation(line: 891, column: 26, scope: !2358, atomGroup: 15, atomRank: 1)
!2358 = distinct !DILexicalBlock(scope: !345, file: !3, line: 891, column: 21)
!2359 = !DILocation(line: 892, column: 81, scope: !2360)
!2360 = distinct !DILexicalBlock(scope: !2358, file: !3, line: 891, column: 32)
!2361 = !DILocation(line: 892, column: 87, scope: !2360)
!2362 = !DILocation(line: 892, column: 101, scope: !2360)
!2363 = !DILocation(line: 892, column: 27, scope: !2360, atomGroup: 16, atomRank: 2)
!2364 = !DILocation(line: 0, scope: !345)
!2365 = !DILocation(line: 893, column: 17, scope: !2360)
!2366 = !DILocation(line: 894, column: 27, scope: !2367, atomGroup: 17, atomRank: 2)
!2367 = distinct !DILexicalBlock(scope: !2358, file: !3, line: 893, column: 24)
!2368 = !DILocation(line: 0, scope: !2358)
!2369 = !DILocation(line: 896, column: 24, scope: !2370)
!2370 = distinct !DILexicalBlock(scope: !345, file: !3, line: 896, column: 21)
!2371 = !DILocation(line: 896, column: 30, scope: !2370)
!2372 = !DILocation(line: 896, column: 30, scope: !2370, atomGroup: 18, atomRank: 2)
!2373 = !DILocation(line: 896, column: 30, scope: !2370, atomGroup: 18, atomRank: 1)
!2374 = !DILocation(line: 899, column: 25, scope: !2375, atomGroup: 20, atomRank: 2)
!2375 = distinct !DILexicalBlock(scope: !345, file: !3, line: 899, column: 21)
!2376 = !DILocation(line: 899, column: 25, scope: !2375, atomGroup: 20, atomRank: 1)
!2377 = !DILocation(line: 900, column: 98, scope: !2378)
!2378 = distinct !DILexicalBlock(scope: !2375, file: !3, line: 899, column: 31)
!2379 = !DILocation(line: 900, column: 21, scope: !2378)
!2380 = !DILocation(line: 901, column: 17, scope: !2378)
!2381 = !DILocation(line: 888, column: 39, scope: !346, atomGroup: 21, atomRank: 2)
!2382 = !DILocation(line: 888, column: 27, scope: !346, atomGroup: 13, atomRank: 1)
!2383 = !DILocation(line: 888, column: 13, scope: !339, atomGroup: 14, atomRank: 1)
!2384 = distinct !{!2384, !2385, !2386}
!2385 = !DILocation(line: 888, column: 13, scope: !339)
!2386 = !DILocation(line: 902, column: 13, scope: !339)
!2387 = !DILocation(line: 869, column: 26, scope: !342, atomGroup: 23, atomRank: 2)
!2388 = !DILocation(line: 869, column: 19, scope: !342, atomGroup: 3, atomRank: 1)
!2389 = !DILocation(line: 869, column: 5, scope: !330, atomGroup: 4, atomRank: 1)
!2390 = distinct !{!2390, !2391, !2392}
!2391 = !DILocation(line: 869, column: 5, scope: !330)
!2392 = !DILocation(line: 904, column: 5, scope: !330)
!2393 = !DILocation(line: 905, column: 1, scope: !330, atomGroup: 25, atomRank: 1)
!2394 = distinct !DISubprogram(name: "EftPropShot_Init", scope: !3, file: !3, line: 908, type: !566, scopeLine: 908, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2395, keyInstructions: true)
!2395 = !{!2396, !2397, !2398, !2399, !2400, !2401}
!2396 = !DILocalVariable(name: "task", arg: 1, scope: !2394, file: !3, line: 908, type: !9)
!2397 = !DILocalVariable(name: "src", arg: 2, scope: !2394, file: !3, line: 908, type: !242)
!2398 = !DILocalVariable(name: "parent", scope: !2394, file: !3, line: 909, type: !706)
!2399 = !DILocalVariable(name: "w", scope: !2394, file: !3, line: 910, type: !113)
!2400 = !DILocalVariable(name: "mgr", scope: !2394, file: !3, line: 911, type: !233)
!2401 = !DILocalVariable(name: "def", scope: !2394, file: !3, line: 912, type: !158)
!2402 = !DILocation(line: 0, scope: !2394)
!2403 = !DILocation(line: 909, column: 40, scope: !2394, atomGroup: 1, atomRank: 3)
!2404 = !DILocation(line: 909, column: 40, scope: !2394, atomGroup: 1, atomRank: 2)
!2405 = !DILocation(line: 910, column: 44, scope: !2394)
!2406 = !DILocation(line: 910, column: 44, scope: !2394, atomGroup: 2, atomRank: 2)
!2407 = !DILocation(line: 911, column: 51, scope: !2394)
!2408 = !DILocation(line: 911, column: 51, scope: !2394, atomGroup: 3, atomRank: 2)
!2409 = !DILocation(line: 914, column: 12, scope: !2394)
!2410 = !DILocation(line: 914, column: 5, scope: !2394)
!2411 = !DILocation(line: 915, column: 14, scope: !2394, atomGroup: 4, atomRank: 2)
!2412 = !DILocation(line: 915, column: 8, scope: !2394)
!2413 = !DILocation(line: 915, column: 12, scope: !2394, atomGroup: 4, atomRank: 1)
!2414 = !DILocation(line: 916, column: 16, scope: !2394)
!2415 = !DILocation(line: 916, column: 16, scope: !2394, atomGroup: 5, atomRank: 2)
!2416 = !DILocation(line: 917, column: 21, scope: !2394)
!2417 = !DILocation(line: 917, column: 21, scope: !2394, atomGroup: 6, atomRank: 2)
!2418 = !DILocation(line: 917, column: 8, scope: !2394)
!2419 = !DILocation(line: 917, column: 14, scope: !2394, atomGroup: 6, atomRank: 1)
!2420 = !DILocation(line: 918, column: 20, scope: !2394)
!2421 = !DILocation(line: 918, column: 20, scope: !2394, atomGroup: 7, atomRank: 2)
!2422 = !DILocation(line: 918, column: 8, scope: !2394)
!2423 = !DILocation(line: 918, column: 13, scope: !2394, atomGroup: 7, atomRank: 1)
!2424 = !DILocation(line: 919, column: 8, scope: !2394)
!2425 = !DILocation(line: 919, column: 14, scope: !2394, atomGroup: 8, atomRank: 1)
!2426 = !DILocation(line: 920, column: 8, scope: !2394)
!2427 = !DILocation(line: 920, column: 15, scope: !2394, atomGroup: 9, atomRank: 1)
!2428 = !DILocation(line: 921, column: 20, scope: !2394, atomGroup: 10, atomRank: 2)
!2429 = !DILocation(line: 921, column: 8, scope: !2394)
!2430 = !DILocation(line: 921, column: 12, scope: !2394, atomGroup: 10, atomRank: 1)
!2431 = !DILocation(line: 922, column: 23, scope: !2394)
!2432 = !DILocation(line: 922, column: 37, scope: !2394)
!2433 = !DILocation(line: 922, column: 34, scope: !2394)
!2434 = !DILocation(line: 922, column: 5, scope: !2394)
!2435 = !DILocation(line: 923, column: 30, scope: !2436)
!2436 = distinct !DILexicalBlock(scope: !2394, file: !3, line: 923, column: 9)
!2437 = !DILocation(line: 923, column: 27, scope: !2436)
!2438 = !DILocation(line: 923, column: 9, scope: !2436)
!2439 = !DILocation(line: 923, column: 9, scope: !2436, atomGroup: 11, atomRank: 2)
!2440 = !DILocation(line: 923, column: 9, scope: !2436, atomGroup: 11, atomRank: 1)
!2441 = !DILocation(line: 924, column: 20, scope: !2442, atomGroup: 12, atomRank: 2)
!2442 = distinct !DILexicalBlock(scope: !2436, file: !3, line: 923, column: 36)
!2443 = !DILocation(line: 924, column: 18, scope: !2442, atomGroup: 12, atomRank: 1)
!2444 = !DILocation(line: 925, column: 18, scope: !2442)
!2445 = !DILocation(line: 925, column: 18, scope: !2442, atomGroup: 13, atomRank: 2)
!2446 = !DILocation(line: 925, column: 18, scope: !2442, atomGroup: 13, atomRank: 1)
!2447 = !DILocation(line: 926, column: 5, scope: !2442)
!2448 = !DILocation(line: 927, column: 39, scope: !2394)
!2449 = !DILocation(line: 927, column: 36, scope: !2394)
!2450 = !DILocation(line: 927, column: 15, scope: !2394, atomGroup: 14, atomRank: 3)
!2451 = !DILocation(line: 927, column: 15, scope: !2394, atomGroup: 14, atomRank: 2)
!2452 = !DILocation(line: 927, column: 8, scope: !2394)
!2453 = !DILocation(line: 927, column: 13, scope: !2394, atomGroup: 14, atomRank: 1)
!2454 = !DILocation(line: 928, column: 5, scope: !2394)
!2455 = !DILocation(line: 929, column: 12, scope: !2456)
!2456 = distinct !DILexicalBlock(scope: !2394, file: !3, line: 929, column: 9)
!2457 = !DILocation(line: 929, column: 17, scope: !2456)
!2458 = !DILocation(line: 929, column: 22, scope: !2456)
!2459 = !DILocation(line: 929, column: 25, scope: !2456, atomGroup: 15, atomRank: 2)
!2460 = !DILocation(line: 929, column: 25, scope: !2456, atomGroup: 15, atomRank: 1)
!2461 = !DILocation(line: 930, column: 18, scope: !2462)
!2462 = distinct !DILexicalBlock(scope: !2456, file: !3, line: 929, column: 35)
!2463 = !DILocation(line: 930, column: 18, scope: !2462, atomGroup: 16, atomRank: 2)
!2464 = !DILocation(line: 930, column: 18, scope: !2462, atomGroup: 16, atomRank: 1)
!2465 = !DILocation(line: 931, column: 5, scope: !2462)
!2466 = !DILocation(line: 932, column: 38, scope: !2394)
!2467 = !DILocation(line: 932, column: 44, scope: !2394, atomGroup: 17, atomRank: 2)
!2468 = !DILocation(line: 932, column: 32, scope: !2394, atomGroup: 17, atomRank: 1)
!2469 = !DILocation(line: 932, column: 82, scope: !2394)
!2470 = !DILocation(line: 932, column: 84, scope: !2394, atomGroup: 18, atomRank: 2)
!2471 = !DILocation(line: 932, column: 59, scope: !2394, atomGroup: 18, atomRank: 1)
!2472 = !DILocation(line: 932, column: 118, scope: !2394)
!2473 = !DILocation(line: 932, column: 59, scope: !2394)
!2474 = !DILocation(line: 932, column: 32, scope: !2394)
!2475 = !DILocation(line: 932, column: 5, scope: !2394)
!2476 = !DILocation(line: 933, column: 1, scope: !2394, atomGroup: 19, atomRank: 1)
!2477 = !DISubprogram(name: "EftEmit_HasWidth2", scope: !3, file: !3, line: 133, type: !1409, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2478 = !DISubprogram(name: "EftEmit_GetWidth2", scope: !3, file: !3, line: 134, type: !2204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2479 = distinct !DISubprogram(name: "EftPropShot_Term", scope: !3, file: !3, line: 936, type: !517, scopeLine: 936, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2480, keyInstructions: true)
!2480 = !{!2481, !2482, !2483}
!2481 = !DILocalVariable(name: "task", arg: 1, scope: !2479, file: !3, line: 936, type: !9)
!2482 = !DILocalVariable(name: "w", scope: !2479, file: !3, line: 937, type: !113)
!2483 = !DILocalVariable(name: "src", scope: !2479, file: !3, line: 938, type: !143)
!2484 = !DILocation(line: 0, scope: !2479)
!2485 = !DILocation(line: 937, column: 44, scope: !2479)
!2486 = !DILocation(line: 937, column: 44, scope: !2479, atomGroup: 1, atomRank: 2)
!2487 = !DILocation(line: 938, column: 39, scope: !2479)
!2488 = !DILocation(line: 938, column: 39, scope: !2479, atomGroup: 2, atomRank: 2)
!2489 = !DILocation(line: 940, column: 26, scope: !2479)
!2490 = !DILocation(line: 940, column: 23, scope: !2479)
!2491 = !DILocation(line: 940, column: 34, scope: !2479)
!2492 = !DILocation(line: 940, column: 31, scope: !2479)
!2493 = !DILocation(line: 940, column: 5, scope: !2479)
!2494 = !DILocation(line: 0, scope: !2103, inlinedAt: !2495)
!2495 = distinct !DILocation(line: 941, column: 5, scope: !2479)
!2496 = !DILocation(line: 781, column: 58, scope: !2103, inlinedAt: !2495)
!2497 = !DILocation(line: 781, column: 70, scope: !2103, inlinedAt: !2495)
!2498 = !DILocation(line: 781, column: 5, scope: !2103, inlinedAt: !2495)
!2499 = !DILocation(line: 942, column: 14, scope: !2500)
!2500 = distinct !DILexicalBlock(scope: !2479, file: !3, line: 942, column: 9)
!2501 = !DILocation(line: 942, column: 20, scope: !2500)
!2502 = !DILocation(line: 942, column: 20, scope: !2500, atomGroup: 3, atomRank: 2)
!2503 = !DILocation(line: 942, column: 29, scope: !2500, atomGroup: 3, atomRank: 1)
!2504 = !DILocation(line: 942, column: 37, scope: !2500)
!2505 = !DILocation(line: 942, column: 42, scope: !2500)
!2506 = !DILocation(line: 942, column: 47, scope: !2500, atomGroup: 4, atomRank: 2)
!2507 = !DILocation(line: 942, column: 29, scope: !2500, atomGroup: 4, atomRank: 1)
!2508 = !DILocation(line: 943, column: 36, scope: !2509)
!2509 = distinct !DILexicalBlock(scope: !2500, file: !3, line: 942, column: 53)
!2510 = !DILocation(line: 943, column: 9, scope: !2509)
!2511 = !DILocation(line: 944, column: 5, scope: !2509)
!2512 = !DILocation(line: 945, column: 1, scope: !2479, atomGroup: 5, atomRank: 1)
!2513 = distinct !DISubprogram(name: "EftPropShot_Update", scope: !3, file: !3, line: 948, type: !517, scopeLine: 948, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2514, keyInstructions: true)
!2514 = !{!2515, !2516, !2517, !2518, !2519}
!2515 = !DILocalVariable(name: "task", arg: 1, scope: !2513, file: !3, line: 948, type: !9)
!2516 = !DILocalVariable(name: "pos", scope: !2513, file: !3, line: 949, type: !131)
!2517 = !DILocalVariable(name: "w", scope: !2513, file: !3, line: 950, type: !113)
!2518 = !DILocalVariable(name: "src", scope: !2513, file: !3, line: 951, type: !143)
!2519 = !DILocalVariable(name: "advance", scope: !2513, file: !3, line: 952, type: !6)
!2520 = distinct !DIAssignID()
!2521 = !DILocation(line: 0, scope: !2513)
!2522 = !DILocation(line: 949, column: 5, scope: !2513)
!2523 = !DILocation(line: 950, column: 44, scope: !2513)
!2524 = !DILocation(line: 950, column: 44, scope: !2513, atomGroup: 1, atomRank: 2)
!2525 = !DILocation(line: 951, column: 39, scope: !2513)
!2526 = !DILocation(line: 951, column: 39, scope: !2513, atomGroup: 2, atomRank: 2)
!2527 = !DILocation(line: 954, column: 5, scope: !2513)
!2528 = !DILocation(line: 955, column: 37, scope: !2529)
!2529 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 955, column: 9)
!2530 = !DILocation(line: 955, column: 9, scope: !2529)
!2531 = !DILocation(line: 955, column: 9, scope: !2529, atomGroup: 4, atomRank: 2)
!2532 = !DILocation(line: 955, column: 9, scope: !2529, atomGroup: 4, atomRank: 1)
!2533 = !DILocation(line: 958, column: 14, scope: !2534)
!2534 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 958, column: 9)
!2535 = !DILocation(line: 958, column: 19, scope: !2534)
!2536 = !DILocation(line: 958, column: 24, scope: !2534, atomGroup: 6, atomRank: 2)
!2537 = !DILocation(line: 958, column: 24, scope: !2534, atomGroup: 6, atomRank: 1)
!2538 = !DILocation(line: 959, column: 36, scope: !2539)
!2539 = distinct !DILexicalBlock(scope: !2534, file: !3, line: 958, column: 30)
!2540 = !DILocation(line: 959, column: 43, scope: !2539)
!2541 = !DILocation(line: 959, column: 9, scope: !2539)
!2542 = !DILocation(line: 960, column: 5, scope: !2539)
!2543 = !DILocation(line: 961, column: 28, scope: !2513)
!2544 = !DILocation(line: 961, column: 36, scope: !2513)
!2545 = !DILocation(line: 961, column: 33, scope: !2513)
!2546 = !DILocation(line: 961, column: 5, scope: !2513)
!2547 = !DILocation(line: 962, column: 14, scope: !2548)
!2548 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 962, column: 9)
!2549 = !DILocation(line: 962, column: 20, scope: !2548)
!2550 = !DILocation(line: 962, column: 20, scope: !2548, atomGroup: 7, atomRank: 2)
!2551 = !DILocation(line: 962, column: 9, scope: !2548, atomGroup: 7, atomRank: 1)
!2552 = !DILocation(line: 963, column: 35, scope: !2553)
!2553 = distinct !DILexicalBlock(scope: !2554, file: !3, line: 963, column: 13)
!2554 = distinct !DILexicalBlock(scope: !2548, file: !3, line: 962, column: 29)
!2555 = !DILocation(line: 963, column: 13, scope: !2553)
!2556 = !DILocation(line: 963, column: 13, scope: !2553, atomGroup: 8, atomRank: 2)
!2557 = !DILocation(line: 963, column: 13, scope: !2553, atomGroup: 8, atomRank: 1)
!2558 = !DILocation(line: 964, column: 31, scope: !2559)
!2559 = distinct !DILexicalBlock(scope: !2553, file: !3, line: 963, column: 46)
!2560 = !DILocation(line: 964, column: 27, scope: !2559)
!2561 = !DILocation(line: 964, column: 40, scope: !2559)
!2562 = !DILocation(line: 964, column: 36, scope: !2559)
!2563 = !DILocation(line: 964, column: 51, scope: !2559)
!2564 = !DILocation(line: 964, column: 13, scope: !2559)
!2565 = !DILocation(line: 965, column: 20, scope: !2566)
!2566 = distinct !DILexicalBlock(scope: !2559, file: !3, line: 965, column: 17)
!2567 = !DILocation(line: 965, column: 26, scope: !2566)
!2568 = !DILocation(line: 965, column: 26, scope: !2566, atomGroup: 9, atomRank: 2)
!2569 = !DILocation(line: 965, column: 26, scope: !2566, atomGroup: 9, atomRank: 1)
!2570 = !DILocation(line: 966, column: 44, scope: !2571)
!2571 = distinct !DILexicalBlock(scope: !2566, file: !3, line: 965, column: 35)
!2572 = !DILocation(line: 966, column: 17, scope: !2571)
!2573 = !DILocation(line: 967, column: 17, scope: !2571)
!2574 = !DILocation(line: 968, column: 17, scope: !2571)
!2575 = !DILocation(line: 969, column: 13, scope: !2571)
!2576 = !DILocation(line: 970, column: 19, scope: !2559)
!2577 = !DILocation(line: 970, column: 25, scope: !2559, atomGroup: 10, atomRank: 1)
!2578 = !DILocation(line: 971, column: 22, scope: !2559)
!2579 = !DILocation(line: 971, column: 22, scope: !2559, atomGroup: 11, atomRank: 2)
!2580 = !DILocation(line: 971, column: 22, scope: !2559, atomGroup: 11, atomRank: 1)
!2581 = !DILocation(line: 972, column: 9, scope: !2559)
!2582 = !DILocation(line: 972, column: 42, scope: !2583)
!2583 = distinct !DILexicalBlock(scope: !2553, file: !3, line: 972, column: 20)
!2584 = !DILocation(line: 972, column: 20, scope: !2583)
!2585 = !DILocation(line: 972, column: 20, scope: !2583, atomGroup: 12, atomRank: 2)
!2586 = !DILocation(line: 972, column: 20, scope: !2583, atomGroup: 12, atomRank: 1)
!2587 = !DILocation(line: 977, column: 12, scope: !2588)
!2588 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 977, column: 9)
!2589 = !DILocation(line: 973, column: 19, scope: !2590)
!2590 = distinct !DILexicalBlock(scope: !2583, file: !3, line: 972, column: 53)
!2591 = !DILocation(line: 973, column: 25, scope: !2590, atomGroup: 13, atomRank: 1)
!2592 = !DILocation(line: 974, column: 22, scope: !2590)
!2593 = !DILocation(line: 974, column: 22, scope: !2590, atomGroup: 14, atomRank: 2)
!2594 = !DILocation(line: 974, column: 22, scope: !2590, atomGroup: 14, atomRank: 1)
!2595 = !DILocation(line: 975, column: 9, scope: !2590)
!2596 = !DILocation(line: 977, column: 18, scope: !2588)
!2597 = !DILocation(line: 977, column: 18, scope: !2588, atomGroup: 15, atomRank: 2)
!2598 = !DILocation(line: 977, column: 18, scope: !2588, atomGroup: 15, atomRank: 1)
!2599 = !DILocation(line: 978, column: 23, scope: !2600)
!2600 = distinct !DILexicalBlock(scope: !2588, file: !3, line: 977, column: 26)
!2601 = !DILocation(line: 978, column: 23, scope: !2600, atomGroup: 16, atomRank: 3)
!2602 = !DILocation(line: 978, column: 9, scope: !2600, atomGroup: 16, atomRank: 1)
!2603 = !DILocation(line: 980, column: 26, scope: !2604)
!2604 = distinct !DILexicalBlock(scope: !2605, file: !3, line: 980, column: 17)
!2605 = distinct !DILexicalBlock(scope: !2600, file: !3, line: 978, column: 30)
!2606 = !DILocation(line: 980, column: 26, scope: !2604, atomGroup: 17, atomRank: 2)
!2607 = !DILocation(line: 980, column: 26, scope: !2604, atomGroup: 17, atomRank: 1)
!2608 = !DILocation(line: 981, column: 44, scope: !2609)
!2609 = distinct !DILexicalBlock(scope: !2604, file: !3, line: 980, column: 35)
!2610 = !DILocation(line: 981, column: 17, scope: !2609)
!2611 = !DILocation(line: 982, column: 30, scope: !2609)
!2612 = !DILocation(line: 982, column: 26, scope: !2609)
!2613 = !DILocation(line: 982, column: 39, scope: !2609)
!2614 = !DILocation(line: 982, column: 35, scope: !2609)
!2615 = !DILocation(line: 982, column: 17, scope: !2609)
!2616 = !DILocation(line: 983, column: 17, scope: !2609)
!2617 = !DILocation(line: 984, column: 13, scope: !2609)
!2618 = !DILocation(line: 985, column: 39, scope: !2619)
!2619 = distinct !DILexicalBlock(scope: !2605, file: !3, line: 985, column: 17)
!2620 = !DILocation(line: 985, column: 17, scope: !2619)
!2621 = !DILocation(line: 985, column: 17, scope: !2619, atomGroup: 18, atomRank: 2)
!2622 = !DILocation(line: 985, column: 17, scope: !2619, atomGroup: 18, atomRank: 1)
!2623 = !DILocation(line: 986, column: 26, scope: !2624)
!2624 = distinct !DILexicalBlock(scope: !2619, file: !3, line: 985, column: 50)
!2625 = !DILocation(line: 986, column: 26, scope: !2624, atomGroup: 19, atomRank: 2)
!2626 = !DILocation(line: 986, column: 26, scope: !2624, atomGroup: 19, atomRank: 1)
!2627 = !DILocation(line: 987, column: 31, scope: !2624)
!2628 = !DILocation(line: 987, column: 27, scope: !2624)
!2629 = !DILocation(line: 987, column: 43, scope: !2624)
!2630 = !DILocation(line: 987, column: 39, scope: !2624)
!2631 = !DILocation(line: 987, column: 17, scope: !2624)
!2632 = !DILocation(line: 988, column: 31, scope: !2624)
!2633 = !DILocation(line: 988, column: 27, scope: !2624)
!2634 = !DILocation(line: 988, column: 17, scope: !2624)
!2635 = !DILocation(line: 989, column: 44, scope: !2624)
!2636 = !DILocation(line: 989, column: 61, scope: !2624)
!2637 = !DILocation(line: 989, column: 57, scope: !2624)
!2638 = !DILocation(line: 989, column: 17, scope: !2624)
!2639 = !DILocation(line: 990, column: 44, scope: !2624)
!2640 = !DILocation(line: 990, column: 40, scope: !2624)
!2641 = !DILocation(line: 990, column: 64, scope: !2624)
!2642 = !DILocation(line: 990, column: 17, scope: !2624)
!2643 = !DILocation(line: 991, column: 32, scope: !2624)
!2644 = !DILocation(line: 991, column: 28, scope: !2624)
!2645 = !DILocation(line: 991, column: 49, scope: !2624)
!2646 = !DILocation(line: 991, column: 17, scope: !2624)
!2647 = !DILocation(line: 992, column: 24, scope: !2648)
!2648 = distinct !DILexicalBlock(scope: !2624, file: !3, line: 992, column: 21)
!2649 = !DILocation(line: 992, column: 30, scope: !2648)
!2650 = !DILocation(line: 992, column: 30, scope: !2648, atomGroup: 20, atomRank: 2)
!2651 = !DILocation(line: 992, column: 30, scope: !2648, atomGroup: 20, atomRank: 1)
!2652 = !DILocation(line: 993, column: 51, scope: !2653)
!2653 = distinct !DILexicalBlock(scope: !2648, file: !3, line: 992, column: 39)
!2654 = !DILocation(line: 993, column: 21, scope: !2653)
!2655 = !DILocation(line: 994, column: 17, scope: !2653)
!2656 = !DILocation(line: 995, column: 29, scope: !2624, atomGroup: 21, atomRank: 1)
!2657 = !DILocation(line: 996, column: 13, scope: !2624)
!2658 = !DILocation(line: 999, column: 28, scope: !2659)
!2659 = distinct !DILexicalBlock(scope: !2605, file: !3, line: 999, column: 17)
!2660 = !DILocation(line: 999, column: 28, scope: !2659, atomGroup: 23, atomRank: 2)
!2661 = !DILocation(line: 999, column: 17, scope: !2659, atomGroup: 23, atomRank: 1)
!2662 = !DILocation(line: 1000, column: 31, scope: !2663)
!2663 = distinct !DILexicalBlock(scope: !2659, file: !3, line: 999, column: 37)
!2664 = !DILocation(line: 1000, column: 27, scope: !2663)
!2665 = !DILocation(line: 1000, column: 41, scope: !2663)
!2666 = !DILocation(line: 1000, column: 37, scope: !2663)
!2667 = !DILocation(line: 1000, column: 17, scope: !2663)
!2668 = !DILocation(line: 1001, column: 13, scope: !2663)
!2669 = !DILocation(line: 1002, column: 22, scope: !2670)
!2670 = distinct !DILexicalBlock(scope: !2605, file: !3, line: 1002, column: 17)
!2671 = !DILocation(line: 1002, column: 27, scope: !2670)
!2672 = !DILocation(line: 1002, column: 32, scope: !2670)
!2673 = !DILocation(line: 1002, column: 38, scope: !2670)
!2674 = !DILocation(line: 1002, column: 38, scope: !2670, atomGroup: 24, atomRank: 2)
!2675 = !DILocation(line: 1002, column: 17, scope: !2670, atomGroup: 24, atomRank: 1)
!2676 = !DILocation(line: 1003, column: 26, scope: !2677)
!2677 = distinct !DILexicalBlock(scope: !2678, file: !3, line: 1003, column: 21)
!2678 = distinct !DILexicalBlock(scope: !2670, file: !3, line: 1002, column: 44)
!2679 = !DILocation(line: 1003, column: 32, scope: !2677)
!2680 = !DILocation(line: 1003, column: 32, scope: !2677, atomGroup: 25, atomRank: 2)
!2681 = !DILocation(line: 1003, column: 21, scope: !2677, atomGroup: 25, atomRank: 1)
!2682 = !DILocation(line: 1004, column: 30, scope: !2683)
!2683 = distinct !DILexicalBlock(scope: !2684, file: !3, line: 1004, column: 25)
!2684 = distinct !DILexicalBlock(scope: !2677, file: !3, line: 1003, column: 41)
!2685 = !DILocation(line: 1004, column: 35, scope: !2683)
!2686 = !DILocation(line: 1004, column: 42, scope: !2683, atomGroup: 26, atomRank: 2)
!2687 = !DILocation(line: 1004, column: 42, scope: !2683, atomGroup: 26, atomRank: 1)
!2688 = !DILocation(line: 1005, column: 41, scope: !2689)
!2689 = distinct !DILexicalBlock(scope: !2683, file: !3, line: 1004, column: 52)
!2690 = !DILocation(line: 1005, column: 37, scope: !2689)
!2691 = !DILocation(line: 1005, column: 50, scope: !2689)
!2692 = !DILocation(line: 1005, column: 46, scope: !2689)
!2693 = !DILocation(line: 1005, column: 70, scope: !2689)
!2694 = !DILocation(line: 1005, column: 80, scope: !2689)
!2695 = !DILocation(line: 1005, column: 25, scope: !2689)
!2696 = !DILocation(line: 1006, column: 40, scope: !2689)
!2697 = !DILocation(line: 1006, column: 36, scope: !2689)
!2698 = !DILocation(line: 1006, column: 57, scope: !2689)
!2699 = !DILocation(line: 1006, column: 25, scope: !2689)
!2700 = !DILocation(line: 1007, column: 21, scope: !2689)
!2701 = !DILocation(line: 1008, column: 34, scope: !2684)
!2702 = !DILocation(line: 1008, column: 30, scope: !2684)
!2703 = !DILocation(line: 1008, column: 54, scope: !2684)
!2704 = !DILocation(line: 1008, column: 50, scope: !2684)
!2705 = !DILocation(line: 1008, column: 21, scope: !2684)
!2706 = !DILocation(line: 1009, column: 17, scope: !2684)
!2707 = !DILocation(line: 1010, column: 35, scope: !2708)
!2708 = distinct !DILexicalBlock(scope: !2677, file: !3, line: 1009, column: 24)
!2709 = !DILocation(line: 1010, column: 31, scope: !2708)
!2710 = !DILocation(line: 1010, column: 48, scope: !2708)
!2711 = !DILocation(line: 1010, column: 21, scope: !2708)
!2712 = !DILocation(line: 1013, column: 39, scope: !2713)
!2713 = distinct !DILexicalBlock(scope: !2605, file: !3, line: 1013, column: 17)
!2714 = !DILocation(line: 1013, column: 17, scope: !2713)
!2715 = !DILocation(line: 1013, column: 17, scope: !2713, atomGroup: 27, atomRank: 2)
!2716 = !DILocation(line: 1013, column: 17, scope: !2713, atomGroup: 27, atomRank: 1)
!2717 = !DILocation(line: 1014, column: 26, scope: !2718)
!2718 = distinct !DILexicalBlock(scope: !2713, file: !3, line: 1013, column: 50)
!2719 = !DILocation(line: 1014, column: 26, scope: !2718, atomGroup: 28, atomRank: 2)
!2720 = !DILocation(line: 1014, column: 26, scope: !2718, atomGroup: 28, atomRank: 1)
!2721 = !DILocation(line: 1015, column: 29, scope: !2718, atomGroup: 29, atomRank: 1)
!2722 = !DILocation(line: 1016, column: 13, scope: !2718)
!2723 = !DILocation(line: 1021, column: 13, scope: !2605, atomGroup: 32, atomRank: 1)
!2724 = !DILocation(line: 1024, column: 31, scope: !2725)
!2725 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 1024, column: 9)
!2726 = !DILocation(line: 1024, column: 9, scope: !2725)
!2727 = !DILocation(line: 1024, column: 9, scope: !2725, atomGroup: 33, atomRank: 2)
!2728 = !DILocation(line: 1024, column: 9, scope: !2725, atomGroup: 33, atomRank: 1)
!2729 = !DILocation(line: 1025, column: 18, scope: !2730)
!2730 = distinct !DILexicalBlock(scope: !2731, file: !3, line: 1025, column: 13)
!2731 = distinct !DILexicalBlock(scope: !2725, file: !3, line: 1024, column: 46)
!2732 = !DILocation(line: 1025, column: 13, scope: !2730, atomGroup: 34, atomRank: 1)
!2733 = !DILocation(line: 1028, column: 18, scope: !2731, atomGroup: 36, atomRank: 2)
!2734 = !DILocation(line: 1028, column: 18, scope: !2731, atomGroup: 36, atomRank: 1)
!2735 = !DILocation(line: 1029, column: 5, scope: !2731)
!2736 = !DILocation(line: 1030, column: 34, scope: !2513)
!2737 = !DILocation(line: 1030, column: 50, scope: !2513)
!2738 = !DILocation(line: 1030, column: 47, scope: !2513)
!2739 = !DILocation(line: 1030, column: 5, scope: !2513)
!2740 = !DILocation(line: 1031, column: 5, scope: !2513)
!2741 = !DILocation(line: 1032, column: 14, scope: !2742)
!2742 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 1032, column: 9)
!2743 = !DILocation(line: 1032, column: 19, scope: !2742)
!2744 = !DILocation(line: 1032, column: 25, scope: !2742)
!2745 = !DILocation(line: 1032, column: 25, scope: !2742, atomGroup: 37, atomRank: 2)
!2746 = !DILocation(line: 1032, column: 25, scope: !2742, atomGroup: 37, atomRank: 1)
!2747 = !DILocation(line: 1033, column: 9, scope: !2748)
!2748 = distinct !DILexicalBlock(scope: !2742, file: !3, line: 1032, column: 34)
!2749 = !DILocation(line: 1034, column: 5, scope: !2748)
!2750 = !DILocation(line: 1035, column: 9, scope: !2751, atomGroup: 38, atomRank: 1)
!2751 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 1035, column: 9)
!2752 = !DILocation(line: 1036, column: 15, scope: !2753)
!2753 = distinct !DILexicalBlock(scope: !2751, file: !3, line: 1035, column: 18)
!2754 = !DILocation(line: 1036, column: 20, scope: !2753)
!2755 = !DILocation(line: 1036, column: 20, scope: !2753, atomGroup: 39, atomRank: 2)
!2756 = !DILocation(line: 1036, column: 20, scope: !2753, atomGroup: 39, atomRank: 1)
!2757 = !DILocation(line: 1037, column: 5, scope: !2753)
!2758 = !DILocation(line: 1038, column: 12, scope: !2759)
!2759 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 1038, column: 9)
!2760 = !DILocation(line: 1038, column: 18, scope: !2759)
!2761 = !DILocation(line: 1038, column: 18, scope: !2759, atomGroup: 40, atomRank: 2)
!2762 = !DILocation(line: 1038, column: 18, scope: !2759, atomGroup: 40, atomRank: 1)
!2763 = !DILocation(line: 1039, column: 12, scope: !2764)
!2764 = distinct !DILexicalBlock(scope: !2759, file: !3, line: 1038, column: 23)
!2765 = !DILocation(line: 1039, column: 18, scope: !2764)
!2766 = !DILocation(line: 1039, column: 18, scope: !2764, atomGroup: 41, atomRank: 2)
!2767 = !DILocation(line: 1039, column: 18, scope: !2764, atomGroup: 41, atomRank: 1)
!2768 = !DILocation(line: 1040, column: 5, scope: !2764)
!2769 = !DILocation(line: 1041, column: 24, scope: !2770, atomGroup: 42, atomRank: 1)
!2770 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 1041, column: 9)
!2771 = !DILocation(line: 1042, column: 39, scope: !2772)
!2772 = distinct !DILexicalBlock(scope: !2773, file: !3, line: 1042, column: 13)
!2773 = distinct !DILexicalBlock(scope: !2770, file: !3, line: 1041, column: 44)
!2774 = !DILocation(line: 1042, column: 51, scope: !2772)
!2775 = !DILocation(line: 1042, column: 45, scope: !2772, atomGroup: 45, atomRank: 2)
!2776 = !DILocation(line: 1042, column: 56, scope: !2772, atomGroup: 45, atomRank: 1)
!2777 = !DILocation(line: 1043, column: 28, scope: !2778)
!2778 = distinct !DILexicalBlock(scope: !2779, file: !3, line: 1043, column: 17)
!2779 = distinct !DILexicalBlock(scope: !2772, file: !3, line: 1042, column: 76)
!2780 = !DILocation(line: 1043, column: 28, scope: !2778, atomGroup: 47, atomRank: 2)
!2781 = !DILocation(line: 1043, column: 17, scope: !2778, atomGroup: 47, atomRank: 1)
!2782 = !DILocation(line: 1044, column: 26, scope: !2783)
!2783 = distinct !DILexicalBlock(scope: !2784, file: !3, line: 1044, column: 21)
!2784 = distinct !DILexicalBlock(scope: !2778, file: !3, line: 1043, column: 39)
!2785 = !DILocation(line: 1044, column: 31, scope: !2783)
!2786 = !DILocation(line: 1044, column: 36, scope: !2783, atomGroup: 48, atomRank: 2)
!2787 = !DILocation(line: 1044, column: 36, scope: !2783, atomGroup: 48, atomRank: 1)
!2788 = !DILocation(line: 1045, column: 48, scope: !2789)
!2789 = distinct !DILexicalBlock(scope: !2783, file: !3, line: 1044, column: 42)
!2790 = !DILocation(line: 1045, column: 21, scope: !2789)
!2791 = !DILocation(line: 1047, column: 26, scope: !2784)
!2792 = !DILocation(line: 1046, column: 17, scope: !2789)
!2793 = !DILocation(line: 1047, column: 26, scope: !2784, atomGroup: 49, atomRank: 2)
!2794 = !DILocation(line: 1048, column: 13, scope: !2784)
!2795 = !DILocation(line: 1048, column: 55, scope: !2796)
!2796 = distinct !DILexicalBlock(scope: !2778, file: !3, line: 1048, column: 24)
!2797 = !DILocation(line: 1048, column: 25, scope: !2796)
!2798 = !DILocation(line: 1048, column: 25, scope: !2796, atomGroup: 50, atomRank: 2)
!2799 = !DILocation(line: 1053, column: 12, scope: !2800)
!2800 = distinct !DILexicalBlock(scope: !2513, file: !3, line: 1053, column: 9)
!2801 = !DILocation(line: 1048, column: 24, scope: !2796, atomGroup: 50, atomRank: 1)
!2802 = !DILocation(line: 1049, column: 26, scope: !2803, atomGroup: 51, atomRank: 2)
!2803 = distinct !DILexicalBlock(scope: !2796, file: !3, line: 1048, column: 63)
!2804 = !DILocation(line: 1050, column: 13, scope: !2803)
!2805 = !DILocation(line: 0, scope: !2778)
!2806 = !DILocation(line: 1053, column: 18, scope: !2800)
!2807 = !DILocation(line: 1053, column: 18, scope: !2800, atomGroup: 52, atomRank: 2)
!2808 = !DILocation(line: 1053, column: 18, scope: !2800, atomGroup: 52, atomRank: 1)
!2809 = !DILocation(line: 1054, column: 22, scope: !2810)
!2810 = distinct !DILexicalBlock(scope: !2811, file: !3, line: 1054, column: 13)
!2811 = distinct !DILexicalBlock(scope: !2800, file: !3, line: 1053, column: 23)
!2812 = !DILocation(line: 1054, column: 22, scope: !2810, atomGroup: 53, atomRank: 2)
!2813 = !DILocation(line: 1054, column: 22, scope: !2810, atomGroup: 53, atomRank: 1)
!2814 = !DILocation(line: 1055, column: 43, scope: !2815)
!2815 = distinct !DILexicalBlock(scope: !2810, file: !3, line: 1054, column: 31)
!2816 = !DILocation(line: 1055, column: 13, scope: !2815)
!2817 = !DILocation(line: 1056, column: 9, scope: !2815)
!2818 = !DILocation(line: 1057, column: 9, scope: !2811)
!2819 = !DILocation(line: 1058, column: 5, scope: !2811)
!2820 = !DILocation(line: 1058, column: 25, scope: !2821)
!2821 = distinct !DILexicalBlock(scope: !2800, file: !3, line: 1058, column: 16)
!2822 = !DILocation(line: 1058, column: 25, scope: !2821, atomGroup: 54, atomRank: 2)
!2823 = !DILocation(line: 1058, column: 25, scope: !2821, atomGroup: 54, atomRank: 1)
!2824 = !DILocation(line: 1059, column: 24, scope: !2825)
!2825 = distinct !DILexicalBlock(scope: !2826, file: !3, line: 1059, column: 13)
!2826 = distinct !DILexicalBlock(scope: !2821, file: !3, line: 1058, column: 30)
!2827 = !DILocation(line: 1059, column: 24, scope: !2825, atomGroup: 55, atomRank: 2)
!2828 = !DILocation(line: 1059, column: 13, scope: !2825, atomGroup: 55, atomRank: 1)
!2829 = !DILocation(line: 1060, column: 26, scope: !2830)
!2830 = distinct !DILexicalBlock(scope: !2831, file: !3, line: 1060, column: 17)
!2831 = distinct !DILexicalBlock(scope: !2825, file: !3, line: 1059, column: 35)
!2832 = !DILocation(line: 1060, column: 26, scope: !2830, atomGroup: 56, atomRank: 2)
!2833 = !DILocation(line: 1060, column: 26, scope: !2830, atomGroup: 56, atomRank: 1)
!2834 = !DILocation(line: 1061, column: 26, scope: !2835, atomGroup: 57, atomRank: 2)
!2835 = distinct !DILexicalBlock(scope: !2830, file: !3, line: 1060, column: 31)
!2836 = !DILocation(line: 1061, column: 26, scope: !2835, atomGroup: 57, atomRank: 1)
!2837 = !DILocation(line: 1062, column: 13, scope: !2835)
!2838 = !DILocation(line: 1062, column: 27, scope: !2839)
!2839 = distinct !DILexicalBlock(scope: !2830, file: !3, line: 1062, column: 24)
!2840 = !DILocation(line: 1062, column: 39, scope: !2839)
!2841 = !DILocation(line: 1062, column: 33, scope: !2839, atomGroup: 58, atomRank: 2)
!2842 = !DILocation(line: 1062, column: 33, scope: !2839, atomGroup: 58, atomRank: 1)
!2843 = !DILocation(line: 1063, column: 26, scope: !2844, atomGroup: 59, atomRank: 2)
!2844 = distinct !DILexicalBlock(scope: !2839, file: !3, line: 1062, column: 45)
!2845 = !DILocation(line: 1063, column: 26, scope: !2844, atomGroup: 59, atomRank: 1)
!2846 = !DILocation(line: 1064, column: 13, scope: !2844)
!2847 = !DILocation(line: 1066, column: 21, scope: !2848)
!2848 = distinct !DILexicalBlock(scope: !2821, file: !3, line: 1066, column: 16)
!2849 = !DILocation(line: 1066, column: 26, scope: !2848)
!2850 = !DILocation(line: 1066, column: 32, scope: !2848)
!2851 = !DILocation(line: 1066, column: 32, scope: !2848, atomGroup: 60, atomRank: 2)
!2852 = !DILocation(line: 1066, column: 32, scope: !2848, atomGroup: 60, atomRank: 1)
!2853 = !DILocation(line: 1068, column: 41, scope: !2854)
!2854 = distinct !DILexicalBlock(scope: !2855, file: !3, line: 1067, column: 30)
!2855 = distinct !DILexicalBlock(scope: !2856, file: !3, line: 1067, column: 13)
!2856 = distinct !DILexicalBlock(scope: !2848, file: !3, line: 1066, column: 37)
!2857 = !DILocation(line: 1068, column: 38, scope: !2854)
!2858 = !DILocation(line: 1068, column: 49, scope: !2854)
!2859 = !DILocation(line: 1068, column: 46, scope: !2854)
!2860 = !DILocation(line: 1068, column: 13, scope: !2854)
!2861 = !DILocation(line: 1069, column: 13, scope: !2854)
!2862 = !DILocation(line: 1070, column: 9, scope: !2854)
!2863 = !DILocation(line: 1072, column: 1, scope: !2513)
!2864 = !DILocation(line: 1072, column: 1, scope: !2513, atomGroup: 62, atomRank: 1)
!2865 = !DISubprogram(name: "EftShot_PlayFireSound", scope: !3, file: !3, line: 119, type: !2866, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2866 = !DISubroutineType(types: !2867)
!2867 = !{null, !6, !242}
!2868 = !DISubprogram(name: "BtlCharApi_ObjSetFlag100", scope: !3, file: !3, line: 91, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2869 = !DISubprogram(name: "EftAim_Home", scope: !3, file: !3, line: 148, type: !2870, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2870 = !DISubroutineType(types: !2871)
!2871 = !{null, !558, !558, !558, !6, !96, !96}
!2872 = !DISubprogram(name: "BtlCharApi_ObjHasFlags42", scope: !3, file: !3, line: 90, type: !1645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2873 = distinct !DISubprogram(name: "EftPropShot_PostUpdate", scope: !3, file: !3, line: 1075, type: !517, scopeLine: 1075, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2874, keyInstructions: true)
!2874 = !{!2875, !2876, !2877, !2878}
!2875 = !DILocalVariable(name: "task", arg: 1, scope: !2873, file: !3, line: 1075, type: !9)
!2876 = !DILocalVariable(name: "d", scope: !2873, file: !3, line: 1076, type: !131)
!2877 = !DILocalVariable(name: "w", scope: !2873, file: !3, line: 1077, type: !113)
!2878 = !DILocalVariable(name: "src", scope: !2873, file: !3, line: 1078, type: !143)
!2879 = distinct !DIAssignID()
!2880 = !DILocation(line: 0, scope: !2873)
!2881 = !DILocation(line: 1076, column: 5, scope: !2873)
!2882 = !DILocation(line: 1077, column: 44, scope: !2873)
!2883 = !DILocation(line: 1077, column: 44, scope: !2873, atomGroup: 1, atomRank: 2)
!2884 = !DILocation(line: 1078, column: 39, scope: !2873)
!2885 = !DILocation(line: 1078, column: 39, scope: !2873, atomGroup: 2, atomRank: 2)
!2886 = !DILocation(line: 0, scope: !2070, inlinedAt: !2887)
!2887 = distinct !DILocation(line: 1080, column: 5, scope: !2873)
!2888 = !DILocation(line: 768, column: 15, scope: !2080, inlinedAt: !2887)
!2889 = !DILocation(line: 768, column: 21, scope: !2080, inlinedAt: !2887)
!2890 = !DILocation(line: 768, column: 21, scope: !2080, inlinedAt: !2887, atomGroup: 4, atomRank: 2)
!2891 = !DILocation(line: 768, column: 21, scope: !2080, inlinedAt: !2887, atomGroup: 4, atomRank: 1)
!2892 = !DILocation(line: 769, column: 43, scope: !2087, inlinedAt: !2887)
!2893 = !DILocation(line: 769, column: 14, scope: !2087, inlinedAt: !2887)
!2894 = !DILocation(line: 769, column: 14, scope: !2087, inlinedAt: !2887, atomGroup: 5, atomRank: 2)
!2895 = !DILocation(line: 0, scope: !2087, inlinedAt: !2887)
!2896 = !DILocation(line: 769, column: 13, scope: !2087, inlinedAt: !2887, atomGroup: 5, atomRank: 1)
!2897 = !DILocation(line: 770, column: 13, scope: !2094, inlinedAt: !2887)
!2898 = !DILocation(line: 771, column: 9, scope: !2094, inlinedAt: !2887)
!2899 = !DILocation(line: 772, column: 13, scope: !2097, inlinedAt: !2887)
!2900 = !DILocation(line: 775, column: 33, scope: !2099, inlinedAt: !2887)
!2901 = !DILocation(line: 775, column: 9, scope: !2099, inlinedAt: !2887)
!2902 = !DILocation(line: 1081, column: 37, scope: !2903)
!2903 = distinct !DILexicalBlock(scope: !2873, file: !3, line: 1081, column: 9)
!2904 = !DILocation(line: 1081, column: 9, scope: !2903)
!2905 = !DILocation(line: 1081, column: 9, scope: !2903, atomGroup: 3, atomRank: 2)
!2906 = !DILocation(line: 1081, column: 9, scope: !2903, atomGroup: 3, atomRank: 1)
!2907 = !DILocation(line: 1084, column: 28, scope: !2873)
!2908 = !DILocation(line: 1084, column: 25, scope: !2873)
!2909 = !DILocation(line: 1084, column: 36, scope: !2873)
!2910 = !DILocation(line: 1084, column: 33, scope: !2873)
!2911 = !DILocation(line: 1084, column: 5, scope: !2873)
!2912 = !DILocation(line: 1085, column: 15, scope: !2913)
!2913 = distinct !DILexicalBlock(scope: !2873, file: !3, line: 1085, column: 9)
!2914 = !DILocation(line: 1085, column: 20, scope: !2913)
!2915 = !DILocation(line: 1085, column: 20, scope: !2913, atomGroup: 5, atomRank: 2)
!2916 = !DILocation(line: 1085, column: 20, scope: !2913, atomGroup: 5, atomRank: 1)
!2917 = !DILocation(line: 1086, column: 30, scope: !2918)
!2918 = distinct !DILexicalBlock(scope: !2913, file: !3, line: 1085, column: 25)
!2919 = !DILocation(line: 1086, column: 27, scope: !2918)
!2920 = !DILocation(line: 1086, column: 9, scope: !2918)
!2921 = !DILocation(line: 1087, column: 5, scope: !2918)
!2922 = !DILocation(line: 1088, column: 21, scope: !2923)
!2923 = distinct !DILexicalBlock(scope: !2873, file: !3, line: 1088, column: 9)
!2924 = !DILocation(line: 1088, column: 25, scope: !2923)
!2925 = !DILocation(line: 1088, column: 9, scope: !2923, atomGroup: 6, atomRank: 2)
!2926 = !DILocation(line: 1088, column: 9, scope: !2923, atomGroup: 6, atomRank: 1)
!2927 = !DILocation(line: 1089, column: 29, scope: !2928)
!2928 = distinct !DILexicalBlock(scope: !2923, file: !3, line: 1088, column: 31)
!2929 = !DILocation(line: 1089, column: 38, scope: !2928)
!2930 = !DILocation(line: 1089, column: 34, scope: !2928)
!2931 = !DILocation(line: 1089, column: 9, scope: !2928)
!2932 = !DILocation(line: 1090, column: 9, scope: !2928)
!2933 = !DILocation(line: 1091, column: 22, scope: !2928)
!2934 = !DILocation(line: 1091, column: 18, scope: !2928)
!2935 = !DILocation(line: 1091, column: 9, scope: !2928)
!2936 = !DILocation(line: 1092, column: 18, scope: !2937)
!2937 = distinct !DILexicalBlock(scope: !2928, file: !3, line: 1092, column: 13)
!2938 = !DILocation(line: 1092, column: 24, scope: !2937)
!2939 = !DILocation(line: 1092, column: 24, scope: !2937, atomGroup: 7, atomRank: 2)
!2940 = !DILocation(line: 1092, column: 13, scope: !2937, atomGroup: 7, atomRank: 1)
!2941 = !DILocation(line: 1093, column: 22, scope: !2942, atomGroup: 8, atomRank: 2)
!2942 = distinct !DILexicalBlock(scope: !2937, file: !3, line: 1092, column: 33)
!2943 = !DILocation(line: 1094, column: 9, scope: !2942)
!2944 = !DILocation(line: 1096, column: 18, scope: !2945)
!2945 = distinct !DILexicalBlock(scope: !2923, file: !3, line: 1095, column: 12)
!2946 = !DILocation(line: 1096, column: 18, scope: !2945, atomGroup: 9, atomRank: 2)
!2947 = !DILocation(line: 0, scope: !2923)
!2948 = !DILocation(line: 1098, column: 15, scope: !2949)
!2949 = distinct !DILexicalBlock(scope: !2873, file: !3, line: 1098, column: 9)
!2950 = !DILocation(line: 1098, column: 19, scope: !2949)
!2951 = !DILocation(line: 1098, column: 19, scope: !2949, atomGroup: 10, atomRank: 2)
!2952 = !DILocation(line: 1098, column: 19, scope: !2949, atomGroup: 10, atomRank: 1)
!2953 = !DILocation(line: 1099, column: 18, scope: !2954, atomGroup: 11, atomRank: 2)
!2954 = distinct !DILexicalBlock(scope: !2949, file: !3, line: 1098, column: 24)
!2955 = !DILocation(line: 1099, column: 18, scope: !2954, atomGroup: 11, atomRank: 1)
!2956 = !DILocation(line: 1100, column: 5, scope: !2954)
!2957 = !DILocation(line: 1101, column: 1, scope: !2873)
!2958 = !DILocation(line: 1101, column: 1, scope: !2873, atomGroup: 12, atomRank: 1)
!2959 = !DISubprogram(name: "EftEmit_MarkKind6", scope: !3, file: !3, line: 130, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2960 = distinct !DISubprogram(name: "EftPropShot_Reset", scope: !3, file: !3, line: 1104, type: !517, scopeLine: 1104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2961, keyInstructions: true)
!2961 = !{!2962, !2963}
!2962 = !DILocalVariable(name: "task", arg: 1, scope: !2960, file: !3, line: 1104, type: !9)
!2963 = !DILocalVariable(name: "w", scope: !2960, file: !3, line: 1105, type: !113)
!2964 = !DILocation(line: 0, scope: !2960)
!2965 = !DILocation(line: 1105, column: 44, scope: !2960)
!2966 = !DILocation(line: 1105, column: 44, scope: !2960, atomGroup: 1, atomRank: 2)
!2967 = !DILocation(line: 1107, column: 14, scope: !2968)
!2968 = distinct !DILexicalBlock(scope: !2960, file: !3, line: 1107, column: 9)
!2969 = !DILocation(line: 1107, column: 20, scope: !2968)
!2970 = !DILocation(line: 1107, column: 20, scope: !2968, atomGroup: 2, atomRank: 2)
!2971 = !DILocation(line: 1107, column: 9, scope: !2968, atomGroup: 2, atomRank: 1)
!2972 = !DILocation(line: 1108, column: 18, scope: !2973, atomGroup: 3, atomRank: 2)
!2973 = distinct !DILexicalBlock(scope: !2968, file: !3, line: 1107, column: 29)
!2974 = !DILocation(line: 1108, column: 18, scope: !2973, atomGroup: 3, atomRank: 1)
!2975 = !DILocation(line: 1109, column: 28, scope: !2973)
!2976 = !DILocation(line: 1109, column: 25, scope: !2973)
!2977 = !DILocation(line: 1109, column: 36, scope: !2973)
!2978 = !DILocation(line: 1109, column: 33, scope: !2973)
!2979 = !DILocation(line: 1109, column: 9, scope: !2973)
!2980 = !DILocation(line: 1110, column: 5, scope: !2973)
!2981 = !DILocation(line: 1111, column: 5, scope: !2960)
!2982 = !DILocation(line: 1112, column: 1, scope: !2960, atomGroup: 4, atomRank: 1)
!2983 = distinct !DISubprogram(name: "EftPropShot_Draw", scope: !3, file: !3, line: 1115, type: !517, scopeLine: 1115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2984, keyInstructions: true)
!2984 = !{!2985}
!2985 = !DILocalVariable(name: "task", arg: 1, scope: !2983, file: !3, line: 1115, type: !9)
!2986 = !DILocation(line: 0, scope: !2983)
!2987 = !DILocation(line: 1116, column: 1, scope: !2983, atomGroup: 1, atomRank: 1)
!2988 = distinct !DISubprogram(name: "EftPropShotMgr_Init", scope: !3, file: !3, line: 1119, type: !566, scopeLine: 1119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !2989, keyInstructions: true)
!2989 = !{!2990, !2991, !2992, !2993, !2996, !2998}
!2990 = !DILocalVariable(name: "task", arg: 1, scope: !2988, file: !3, line: 1119, type: !9)
!2991 = !DILocalVariable(name: "src", arg: 2, scope: !2988, file: !3, line: 1119, type: !242)
!2992 = !DILocalVariable(name: "m", scope: !2988, file: !3, line: 1120, type: !233)
!2993 = !DILocalVariable(name: "costume", scope: !2994, file: !3, line: 1125, type: !15)
!2994 = distinct !DILexicalBlock(scope: !2995, file: !3, line: 1124, column: 32)
!2995 = distinct !DILexicalBlock(scope: !2988, file: !3, line: 1124, column: 9)
!2996 = !DILocalVariable(name: "__r2l5", scope: !2997, file: !3, line: 1127, type: !8)
!2997 = distinct !DILexicalBlock(scope: !2994, file: !3, line: 1127, column: 21)
!2998 = !DILocalVariable(name: "__r2l6", scope: !2997, file: !3, line: 1127, type: !594)
!2999 = !DILocation(line: 0, scope: !2988)
!3000 = !DILocation(line: 1120, column: 47, scope: !2988)
!3001 = !DILocation(line: 1120, column: 47, scope: !2988, atomGroup: 1, atomRank: 2)
!3002 = !DILocation(line: 1122, column: 5, scope: !2988)
!3003 = !DILocation(line: 1123, column: 12, scope: !2988)
!3004 = !DILocation(line: 1123, column: 5, scope: !2988)
!3005 = !DILocation(line: 1124, column: 14, scope: !2995)
!3006 = !DILocation(line: 1124, column: 19, scope: !2995)
!3007 = !DILocation(line: 1124, column: 22, scope: !2995, atomGroup: 2, atomRank: 2)
!3008 = !DILocation(line: 1124, column: 22, scope: !2995, atomGroup: 2, atomRank: 1)
!3009 = !DILocation(line: 1125, column: 49, scope: !2994)
!3010 = !DILocation(line: 1125, column: 22, scope: !2994, atomGroup: 3, atomRank: 3)
!3011 = !DILocation(line: 1127, column: 45, scope: !2997)
!3012 = !DILocation(line: 0, scope: !2994)
!3013 = !DILocation(line: 1127, column: 53, scope: !2997, atomGroup: 5, atomRank: 2)
!3014 = !DILocation(line: 0, scope: !2997)
!3015 = !DILocation(line: 1127, column: 108, scope: !2997)
!3016 = !DILocation(line: 1127, column: 103, scope: !2997)
!3017 = !DILocation(line: 1127, column: 81, scope: !2997, atomGroup: 6, atomRank: 2)
!3018 = !DILocation(line: 1127, column: 119, scope: !2997, atomGroup: 4, atomRank: 2)
!3019 = !DILocation(line: 1128, column: 5, scope: !2994)
!3020 = !DILocation(line: 1129, column: 47, scope: !3021)
!3021 = distinct !DILexicalBlock(scope: !2995, file: !3, line: 1128, column: 12)
!3022 = !DILocation(line: 1129, column: 42, scope: !3021)
!3023 = !DILocation(line: 1129, column: 20, scope: !3021, atomGroup: 7, atomRank: 3)
!3024 = !DILocation(line: 0, scope: !2995)
!3025 = !DILocation(line: 1131, column: 30, scope: !2988)
!3026 = !DILocation(line: 1131, column: 26, scope: !2988)
!3027 = !DILocation(line: 1131, column: 43, scope: !2988)
!3028 = !DILocation(line: 1131, column: 38, scope: !2988)
!3029 = !DILocation(line: 1131, column: 5, scope: !2988)
!3030 = !DILocation(line: 1132, column: 5, scope: !2988)
!3031 = !DILocation(line: 1133, column: 1, scope: !2988, atomGroup: 8, atomRank: 1)
!3032 = !DISubprogram(name: "BtlCharApi_GetCostume", scope: !3, file: !3, line: 88, type: !1645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3033 = distinct !DISubprogram(name: "EftPropShotMgr_Term", scope: !3, file: !3, line: 1136, type: !517, scopeLine: 1136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3034, keyInstructions: true)
!3034 = !{!3035}
!3035 = !DILocalVariable(name: "task", arg: 1, scope: !3033, file: !3, line: 1136, type: !9)
!3036 = !DILocation(line: 0, scope: !3033)
!3037 = !DILocation(line: 1137, column: 63, scope: !3033)
!3038 = !DILocation(line: 1137, column: 70, scope: !3033)
!3039 = !DILocation(line: 1137, column: 21, scope: !3033)
!3040 = !DILocation(line: 1137, column: 5, scope: !3033)
!3041 = !DILocation(line: 1138, column: 1, scope: !3033, atomGroup: 1, atomRank: 1)
!3042 = distinct !DISubprogram(name: "EftPropShotMgr_Update", scope: !3, file: !3, line: 1141, type: !517, scopeLine: 1141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3043, keyInstructions: true)
!3043 = !{!3044}
!3044 = !DILocalVariable(name: "task", arg: 1, scope: !3042, file: !3, line: 1141, type: !9)
!3045 = !DILocation(line: 0, scope: !3042)
!3046 = !DILocation(line: 1142, column: 66, scope: !3042)
!3047 = !DILocation(line: 1142, column: 73, scope: !3042)
!3048 = !DILocation(line: 1142, column: 24, scope: !3042)
!3049 = !DILocation(line: 1142, column: 5, scope: !3042)
!3050 = !DILocation(line: 1143, column: 1, scope: !3042, atomGroup: 1, atomRank: 1)
!3051 = distinct !DISubprogram(name: "EftPropShotMgr_Reset", scope: !3, file: !3, line: 1146, type: !517, scopeLine: 1146, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3052, keyInstructions: true)
!3052 = !{!3053}
!3053 = !DILocalVariable(name: "task", arg: 1, scope: !3051, file: !3, line: 1146, type: !9)
!3054 = !DILocation(line: 0, scope: !3051)
!3055 = !DILocation(line: 1147, column: 1, scope: !3051, atomGroup: 1, atomRank: 1)
!3056 = distinct !DISubprogram(name: "EftBlast_AddHit", scope: !3, file: !3, line: 1152, type: !517, scopeLine: 1152, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3057, keyInstructions: true)
!3057 = !{!3058, !3059, !3060, !3061, !3062, !3065, !3066, !3068}
!3058 = !DILocalVariable(name: "task", arg: 1, scope: !3056, file: !3, line: 1152, type: !9)
!3059 = !DILocalVariable(name: "w", scope: !3056, file: !3, line: 1153, type: !357)
!3060 = !DILocalVariable(name: "rec", scope: !3056, file: !3, line: 1154, type: !2117)
!3061 = !DILocalVariable(name: "r", scope: !3056, file: !3, line: 1155, type: !96)
!3062 = !DILocalVariable(name: "a", scope: !3063, file: !3, line: 1166, type: !45)
!3063 = distinct !DILexicalBlock(scope: !3064, file: !3, line: 1165, column: 13)
!3064 = distinct !DILexicalBlock(scope: !3056, file: !3, line: 1164, column: 33)
!3065 = !DILocalVariable(name: "b", scope: !3063, file: !3, line: 1167, type: !45)
!3066 = !DILocalVariable(name: "a", scope: !3067, file: !3, line: 1175, type: !45)
!3067 = distinct !DILexicalBlock(scope: !3064, file: !3, line: 1174, column: 13)
!3068 = !DILocalVariable(name: "b", scope: !3067, file: !3, line: 1176, type: !45)
!3069 = !DILocation(line: 0, scope: !3056)
!3070 = !DILocation(line: 1153, column: 41, scope: !3056)
!3071 = !DILocation(line: 1153, column: 41, scope: !3056, atomGroup: 1, atomRank: 2)
!3072 = !DILocation(line: 1154, column: 39, scope: !3056, atomGroup: 2, atomRank: 3)
!3073 = !DILocation(line: 1154, column: 39, scope: !3056, atomGroup: 2, atomRank: 2)
!3074 = !DILocation(line: 1157, column: 12, scope: !3056)
!3075 = !DILocation(line: 1157, column: 46, scope: !3056)
!3076 = !DILocation(line: 1157, column: 43, scope: !3056)
!3077 = !DILocation(line: 1157, column: 21, scope: !3056)
!3078 = !DILocation(line: 1157, column: 19, scope: !3056, atomGroup: 3, atomRank: 2)
!3079 = !DILocation(line: 1158, column: 10, scope: !3056)
!3080 = !DILocation(line: 1158, column: 22, scope: !3056)
!3081 = !DILocation(line: 1158, column: 22, scope: !3056, atomGroup: 4, atomRank: 1)
!3082 = !DILocation(line: 1159, column: 10, scope: !3056)
!3083 = !DILocation(line: 1159, column: 19, scope: !3056)
!3084 = !DILocation(line: 1159, column: 19, scope: !3056, atomGroup: 5, atomRank: 1)
!3085 = !DILocation(line: 1160, column: 10, scope: !3056)
!3086 = !DILocation(line: 1160, column: 20, scope: !3056)
!3087 = !DILocation(line: 1160, column: 20, scope: !3056, atomGroup: 6, atomRank: 1)
!3088 = !DILocation(line: 1161, column: 10, scope: !3056)
!3089 = !DILocation(line: 1161, column: 19, scope: !3056)
!3090 = !DILocation(line: 1161, column: 19, scope: !3056, atomGroup: 7, atomRank: 1)
!3091 = !DILocation(line: 1162, column: 17, scope: !3056, atomGroup: 8, atomRank: 2)
!3092 = !DILocation(line: 1162, column: 10, scope: !3056)
!3093 = !DILocation(line: 1162, column: 15, scope: !3056, atomGroup: 8, atomRank: 1)
!3094 = !DILocation(line: 1163, column: 19, scope: !3056)
!3095 = !DILocation(line: 1163, column: 19, scope: !3056, atomGroup: 9, atomRank: 2)
!3096 = !DILocation(line: 1163, column: 10, scope: !3056)
!3097 = !DILocation(line: 1163, column: 14, scope: !3056, atomGroup: 9, atomRank: 1)
!3098 = !DILocation(line: 1164, column: 21, scope: !3056)
!3099 = !DILocation(line: 1164, column: 26, scope: !3056)
!3100 = !DILocation(line: 1164, column: 26, scope: !3056, atomGroup: 10, atomRank: 3)
!3101 = !DILocation(line: 1164, column: 5, scope: !3056, atomGroup: 10, atomRank: 1)
!3102 = !DILocation(line: 1166, column: 35, scope: !3063, atomGroup: 11, atomRank: 3)
!3103 = !DILocation(line: 0, scope: !3063)
!3104 = !DILocation(line: 1167, column: 35, scope: !3063, atomGroup: 12, atomRank: 3)
!3105 = !DILocation(line: 1169, column: 31, scope: !3063)
!3106 = !DILocation(line: 1169, column: 27, scope: !3063)
!3107 = !DILocation(line: 1169, column: 39, scope: !3063)
!3108 = !DILocation(line: 1169, column: 9, scope: !3063)
!3109 = !DILocation(line: 1170, column: 39, scope: !3063)
!3110 = !DILocation(line: 1170, column: 9, scope: !3063)
!3111 = !DILocation(line: 1171, column: 9, scope: !3063)
!3112 = !DILocation(line: 1175, column: 35, scope: !3067, atomGroup: 14, atomRank: 3)
!3113 = !DILocation(line: 0, scope: !3067)
!3114 = !DILocation(line: 1176, column: 35, scope: !3067, atomGroup: 15, atomRank: 3)
!3115 = !DILocation(line: 1178, column: 26, scope: !3067)
!3116 = !DILocation(line: 1178, column: 9, scope: !3067)
!3117 = !DILocation(line: 1179, column: 26, scope: !3067)
!3118 = !DILocation(line: 1179, column: 9, scope: !3067)
!3119 = !DILocation(line: 1180, column: 9, scope: !3067)
!3120 = !DILocation(line: 1186, column: 5, scope: !3056)
!3121 = !DILocation(line: 1187, column: 1, scope: !3056)
!3122 = !DILocation(line: 1187, column: 1, scope: !3056, atomGroup: 18, atomRank: 1)
!3123 = distinct !DISubprogram(name: "EftBlast_UpdateBlur", scope: !3, file: !3, line: 1190, type: !517, scopeLine: 1190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3124, keyInstructions: true)
!3124 = !{!3125, !3126, !3127, !3128, !3129, !3132, !3133, !3134, !3135, !3136, !3137}
!3125 = !DILocalVariable(name: "task", arg: 1, scope: !3123, file: !3, line: 1190, type: !9)
!3126 = !DILocalVariable(name: "pos", scope: !3123, file: !3, line: 1191, type: !131)
!3127 = !DILocalVariable(name: "w", scope: !3123, file: !3, line: 1192, type: !357)
!3128 = !DILocalVariable(name: "src", scope: !3123, file: !3, line: 1193, type: !143)
!3129 = !DILocalVariable(name: "bits", scope: !3130, file: !3, line: 1196, type: !2230)
!3130 = distinct !DILexicalBlock(scope: !3131, file: !3, line: 1195, column: 32)
!3131 = distinct !DILexicalBlock(scope: !3123, file: !3, line: 1195, column: 9)
!3132 = !DILocalVariable(name: "on", scope: !3130, file: !3, line: 1197, type: !6)
!3133 = !DILocalVariable(name: "off", scope: !3130, file: !3, line: 1198, type: !6)
!3134 = !DILocalVariable(name: "t", scope: !3130, file: !3, line: 1199, type: !96)
!3135 = !DILocalVariable(name: "a", scope: !3130, file: !3, line: 1200, type: !6)
!3136 = !DILocalVariable(name: "b", scope: !3130, file: !3, line: 1201, type: !6)
!3137 = !DILocalVariable(name: "c", scope: !3130, file: !3, line: 1202, type: !6)
!3138 = distinct !DIAssignID()
!3139 = !DILocation(line: 0, scope: !3123)
!3140 = distinct !DIAssignID()
!3141 = !DILocation(line: 0, scope: !3130)
!3142 = !DILocation(line: 1191, column: 5, scope: !3123)
!3143 = !DILocation(line: 1192, column: 41, scope: !3123)
!3144 = !DILocation(line: 1192, column: 41, scope: !3123, atomGroup: 1, atomRank: 2)
!3145 = !DILocation(line: 1193, column: 39, scope: !3123)
!3146 = !DILocation(line: 1193, column: 39, scope: !3123, atomGroup: 2, atomRank: 2)
!3147 = !DILocation(line: 1195, column: 14, scope: !3131)
!3148 = !DILocation(line: 1195, column: 19, scope: !3131)
!3149 = !DILocation(line: 1195, column: 26, scope: !3131, atomGroup: 3, atomRank: 2)
!3150 = !DILocation(line: 1195, column: 26, scope: !3131, atomGroup: 3, atomRank: 1)
!3151 = distinct !DIAssignID()
!3152 = !DILocation(line: 1197, column: 18, scope: !3130)
!3153 = !DILocation(line: 1197, column: 18, scope: !3130, atomGroup: 5, atomRank: 2)
!3154 = !DILocation(line: 1198, column: 34, scope: !3130)
!3155 = !DILocation(line: 1198, column: 19, scope: !3130)
!3156 = !DILocation(line: 1198, column: 19, scope: !3130, atomGroup: 6, atomRank: 2)
!3157 = !DILocation(line: 1204, column: 35, scope: !3158)
!3158 = distinct !DILexicalBlock(scope: !3130, file: !3, line: 1204, column: 13)
!3159 = !DILocation(line: 1204, column: 13, scope: !3158)
!3160 = !DILocation(line: 1204, column: 13, scope: !3158, atomGroup: 7, atomRank: 2)
!3161 = !DILocation(line: 1204, column: 13, scope: !3158, atomGroup: 7, atomRank: 1)
!3162 = !DILocation(line: 1205, column: 22, scope: !3163)
!3163 = distinct !DILexicalBlock(scope: !3158, file: !3, line: 1204, column: 47)
!3164 = !DILocation(line: 1205, column: 22, scope: !3163, atomGroup: 8, atomRank: 2)
!3165 = !DILocation(line: 1205, column: 22, scope: !3163, atomGroup: 8, atomRank: 1)
!3166 = !DILocation(line: 1206, column: 40, scope: !3163)
!3167 = !DILocation(line: 1206, column: 13, scope: !3163)
!3168 = !DILocation(line: 1207, column: 31, scope: !3163)
!3169 = !DILocation(line: 1207, column: 27, scope: !3163)
!3170 = !DILocation(line: 1207, column: 51, scope: !3163)
!3171 = !DILocation(line: 1207, column: 13, scope: !3163)
!3172 = !DILocation(line: 1208, column: 9, scope: !3163)
!3173 = !DILocation(line: 1209, column: 35, scope: !3174)
!3174 = distinct !DILexicalBlock(scope: !3130, file: !3, line: 1209, column: 13)
!3175 = !DILocation(line: 1209, column: 13, scope: !3174)
!3176 = !DILocation(line: 1209, column: 13, scope: !3174, atomGroup: 9, atomRank: 2)
!3177 = !DILocation(line: 1213, column: 16, scope: !3178)
!3178 = distinct !DILexicalBlock(scope: !3130, file: !3, line: 1213, column: 13)
!3179 = !DILocation(line: 1209, column: 13, scope: !3174, atomGroup: 9, atomRank: 1)
!3180 = !DILocation(line: 1210, column: 16, scope: !3181)
!3181 = distinct !DILexicalBlock(scope: !3174, file: !3, line: 1209, column: 48)
!3182 = !DILocation(line: 1210, column: 21, scope: !3181, atomGroup: 10, atomRank: 1)
!3183 = !DILocation(line: 1211, column: 22, scope: !3181, atomGroup: 11, atomRank: 2)
!3184 = !DILocation(line: 1211, column: 22, scope: !3181, atomGroup: 11, atomRank: 1)
!3185 = !DILocation(line: 1212, column: 9, scope: !3181)
!3186 = !DILocation(line: 1213, column: 22, scope: !3178)
!3187 = !DILocation(line: 1213, column: 22, scope: !3178, atomGroup: 12, atomRank: 2)
!3188 = !DILocation(line: 1213, column: 22, scope: !3178, atomGroup: 12, atomRank: 1)
!3189 = !DILocation(line: 1214, column: 21, scope: !3190, atomGroup: 13, atomRank: 2)
!3190 = distinct !DILexicalBlock(scope: !3178, file: !3, line: 1213, column: 31)
!3191 = !DILocation(line: 1214, column: 21, scope: !3190, atomGroup: 13, atomRank: 1)
!3192 = !DILocation(line: 1215, column: 25, scope: !3193, atomGroup: 14, atomRank: 2)
!3193 = distinct !DILexicalBlock(scope: !3190, file: !3, line: 1215, column: 17)
!3194 = !DILocation(line: 1215, column: 25, scope: !3193, atomGroup: 14, atomRank: 1)
!3195 = !DILocation(line: 1216, column: 25, scope: !3196, atomGroup: 15, atomRank: 1)
!3196 = distinct !DILexicalBlock(scope: !3193, file: !3, line: 1215, column: 42)
!3197 = !DILocation(line: 1217, column: 13, scope: !3196)
!3198 = !DILocation(line: 1219, column: 16, scope: !3130, atomGroup: 16, atomRank: 2)
!3199 = !DILocation(line: 1220, column: 15, scope: !3130, atomGroup: 17, atomRank: 3)
!3200 = !DILocation(line: 1220, column: 13, scope: !3130, atomGroup: 17, atomRank: 2)
!3201 = !DILocation(line: 1221, column: 15, scope: !3130, atomGroup: 18, atomRank: 3)
!3202 = !DILocation(line: 1221, column: 13, scope: !3130, atomGroup: 18, atomRank: 2)
!3203 = !DILocation(line: 1222, column: 15, scope: !3130, atomGroup: 19, atomRank: 3)
!3204 = !DILocation(line: 1222, column: 13, scope: !3130, atomGroup: 19, atomRank: 2)
!3205 = !DILocation(line: 1223, column: 52, scope: !3130)
!3206 = !DILocation(line: 1223, column: 9, scope: !3130)
!3207 = !DILocation(line: 1224, column: 52, scope: !3130)
!3208 = !DILocation(line: 1224, column: 9, scope: !3130)
!3209 = !DILocation(line: 1225, column: 52, scope: !3130)
!3210 = !DILocation(line: 1225, column: 9, scope: !3130)
!3211 = !DILocation(line: 1226, column: 9, scope: !3130)
!3212 = !DILocation(line: 1227, column: 34, scope: !3130)
!3213 = !DILocation(line: 1227, column: 30, scope: !3130)
!3214 = !DILocation(line: 1227, column: 9, scope: !3130)
!3215 = !DILocation(line: 1228, column: 5, scope: !3130)
!3216 = !DILocation(line: 1229, column: 1, scope: !3123)
!3217 = !DILocation(line: 1229, column: 1, scope: !3123, atomGroup: 20, atomRank: 1)
!3218 = !DILocation(line: 0, scope: !350)
!3219 = !DILocation(line: 1233, column: 41, scope: !350)
!3220 = !DILocation(line: 1233, column: 41, scope: !350, atomGroup: 1, atomRank: 2)
!3221 = !DILocation(line: 1236, column: 5, scope: !350, atomGroup: 207, atomRank: 1)
!3222 = !DILocation(line: 1237, column: 19, scope: !389)
!3223 = !DILocation(line: 1237, column: 13, scope: !389)
!3224 = !DILocation(line: 1237, column: 29, scope: !389)
!3225 = !DILocation(line: 1237, column: 24, scope: !389)
!3226 = !DILocation(line: 1237, column: 24, scope: !389, atomGroup: 5, atomRank: 2)
!3227 = !DILocation(line: 1237, column: 24, scope: !389, atomGroup: 5, atomRank: 1)
!3228 = !DILocation(line: 1238, column: 40, scope: !388)
!3229 = !DILocation(line: 1238, column: 52, scope: !388, atomGroup: 6, atomRank: 2)
!3230 = !DILocation(line: 0, scope: !388)
!3231 = !DILocation(line: 1244, column: 22, scope: !3232, atomGroup: 7, atomRank: 2)
!3232 = distinct !DILexicalBlock(scope: !388, file: !3, line: 1244, column: 17)
!3233 = !DILocation(line: 1244, column: 22, scope: !3232, atomGroup: 7, atomRank: 1)
!3234 = !DILocation(line: 1255, column: 29, scope: !395)
!3235 = !DILocation(line: 1255, column: 27, scope: !395, atomGroup: 204, atomRank: 1)
!3236 = !DILocation(line: 1255, column: 13, scope: !388, atomGroup: 205, atomRank: 1)
!3237 = !DILocation(line: 1246, column: 37, scope: !3238, atomGroup: 8, atomRank: 1)
!3238 = distinct !DILexicalBlock(scope: !3239, file: !3, line: 1246, column: 21)
!3239 = distinct !DILexicalBlock(scope: !3232, file: !3, line: 1244, column: 28)
!3240 = !DILocation(line: 1246, column: 42, scope: !3238)
!3241 = !DILocation(line: 1246, column: 58, scope: !3238)
!3242 = !DILocation(line: 1246, column: 58, scope: !3238, atomGroup: 9, atomRank: 2)
!3243 = !DILocation(line: 1246, column: 37, scope: !3238, atomGroup: 9, atomRank: 1)
!3244 = !DILocation(line: 1248, column: 37, scope: !3245, atomGroup: 10, atomRank: 2)
!3245 = distinct !DILexicalBlock(scope: !3238, file: !3, line: 1246, column: 72)
!3246 = !DILocation(line: 1248, column: 37, scope: !3245, atomGroup: 10, atomRank: 1)
!3247 = !DILocation(line: 1249, column: 21, scope: !3245)
!3248 = !DILocation(line: 1250, column: 17, scope: !3245)
!3249 = !DILocation(line: 1258, column: 26, scope: !3250, atomGroup: 15, atomRank: 1)
!3250 = distinct !DILexicalBlock(scope: !394, file: !3, line: 1258, column: 21)
!3251 = !DILocation(line: 1259, column: 81, scope: !3252)
!3252 = distinct !DILexicalBlock(scope: !3250, file: !3, line: 1258, column: 32)
!3253 = !DILocation(line: 1259, column: 87, scope: !3252)
!3254 = !DILocation(line: 1259, column: 101, scope: !3252)
!3255 = !DILocation(line: 1259, column: 27, scope: !3252, atomGroup: 16, atomRank: 2)
!3256 = !DILocation(line: 0, scope: !394)
!3257 = !DILocation(line: 1260, column: 17, scope: !3252)
!3258 = !DILocation(line: 1261, column: 27, scope: !3259, atomGroup: 17, atomRank: 2)
!3259 = distinct !DILexicalBlock(scope: !3250, file: !3, line: 1260, column: 24)
!3260 = !DILocation(line: 0, scope: !3250)
!3261 = !DILocation(line: 1263, column: 24, scope: !3262)
!3262 = distinct !DILexicalBlock(scope: !394, file: !3, line: 1263, column: 21)
!3263 = !DILocation(line: 1263, column: 30, scope: !3262)
!3264 = !DILocation(line: 1263, column: 30, scope: !3262, atomGroup: 18, atomRank: 2)
!3265 = !DILocation(line: 1263, column: 30, scope: !3262, atomGroup: 18, atomRank: 1)
!3266 = !DILocation(line: 1266, column: 25, scope: !3267, atomGroup: 20, atomRank: 2)
!3267 = distinct !DILexicalBlock(scope: !394, file: !3, line: 1266, column: 21)
!3268 = !DILocation(line: 1266, column: 25, scope: !3267, atomGroup: 20, atomRank: 1)
!3269 = !DILocation(line: 1267, column: 98, scope: !3270)
!3270 = distinct !DILexicalBlock(scope: !3267, file: !3, line: 1266, column: 31)
!3271 = !DILocation(line: 1267, column: 21, scope: !3270)
!3272 = !DILocation(line: 1268, column: 17, scope: !3270)
!3273 = !DILocation(line: 1255, column: 39, scope: !395, atomGroup: 21, atomRank: 2)
!3274 = !DILocation(line: 1255, column: 27, scope: !395, atomGroup: 13, atomRank: 1)
!3275 = !DILocation(line: 1255, column: 13, scope: !388, atomGroup: 14, atomRank: 1)
!3276 = distinct !{!3276, !3277, !3278}
!3277 = !DILocation(line: 1255, column: 13, scope: !388)
!3278 = !DILocation(line: 1269, column: 13, scope: !388)
!3279 = !DILocation(line: 1236, column: 26, scope: !391, atomGroup: 23, atomRank: 2)
!3280 = !DILocation(line: 1236, column: 19, scope: !391, atomGroup: 3, atomRank: 1)
!3281 = !DILocation(line: 1236, column: 5, scope: !350, atomGroup: 4, atomRank: 1)
!3282 = distinct !{!3282, !3283, !3284}
!3283 = !DILocation(line: 1236, column: 5, scope: !350)
!3284 = !DILocation(line: 1271, column: 5, scope: !350)
!3285 = !DILocation(line: 1272, column: 1, scope: !350, atomGroup: 25, atomRank: 1)
!3286 = distinct !DISubprogram(name: "Port_BigBeamReturned", scope: !398, file: !398, line: 12, type: !3287, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3289, keyInstructions: true)
!3287 = !DISubroutineType(types: !3288)
!3288 = !{!8, !558}
!3289 = !{!3290, !3291}
!3290 = !DILocalVariable(name: "src", arg: 1, scope: !3286, file: !398, line: 12, type: !558)
!3291 = !DILocalVariable(name: "i", scope: !3286, file: !398, line: 13, type: !8)
!3292 = !DILocation(line: 0, scope: !3286)
!3293 = !DILocation(line: 14, column: 5, scope: !3286, atomGroup: 209, atomRank: 1)
!3294 = !DILocation(line: 14, column: 25, scope: !3295)
!3295 = distinct !DILexicalBlock(scope: !3296, file: !398, line: 14, column: 25)
!3296 = distinct !DILexicalBlock(scope: !3286, file: !398, line: 14, column: 5)
!3297 = !DILocation(line: 14, column: 37, scope: !3295)
!3298 = !DILocation(line: 14, column: 25, scope: !3295, atomGroup: 4, atomRank: 2)
!3299 = !DILocation(line: 14, column: 41, scope: !3295, atomGroup: 4, atomRank: 1)
!3300 = !DILocation(line: 14, column: 55, scope: !3295)
!3301 = !DILocation(line: 14, column: 60, scope: !3295, atomGroup: 5, atomRank: 2)
!3302 = !DILocation(line: 14, column: 75, scope: !3295, atomGroup: 5, atomRank: 1)
!3303 = !DILocation(line: 14, column: 89, scope: !3295)
!3304 = !DILocation(line: 14, column: 77, scope: !3295, atomGroup: 6, atomRank: 2)
!3305 = !DILocation(line: 14, column: 99, scope: !3295, atomGroup: 6, atomRank: 1)
!3306 = !DILocation(line: 14, column: 25, scope: !3295, atomGroup: 468, atomRank: 2)
!3307 = !DILocation(line: 14, column: 41, scope: !3295, atomGroup: 468, atomRank: 1)
!3308 = !DILocation(line: 14, column: 60, scope: !3295, atomGroup: 469, atomRank: 2)
!3309 = !DILocation(line: 14, column: 75, scope: !3295, atomGroup: 469, atomRank: 1)
!3310 = !DILocation(line: 14, column: 77, scope: !3295, atomGroup: 470, atomRank: 2)
!3311 = !DILocation(line: 14, column: 99, scope: !3295, atomGroup: 470, atomRank: 1)
!3312 = !DILocation(line: 14, column: 19, scope: !3296, atomGroup: 471, atomRank: 2)
!3313 = !DILocation(line: 14, column: 14, scope: !3296, atomGroup: 472, atomRank: 1)
!3314 = !DILocation(line: 14, column: 5, scope: !3286, atomGroup: 473, atomRank: 1)
!3315 = distinct !{!3315, !3316, !3317}
!3316 = !DILocation(line: 14, column: 5, scope: !3286)
!3317 = !DILocation(line: 14, column: 132, scope: !3286)
!3318 = !DILocation(line: 15, column: 12, scope: !3286)
!3319 = !DILocation(line: 15, column: 12, scope: !3286, atomGroup: 12, atomRank: 2)
!3320 = !DILocation(line: 15, column: 35, scope: !3286, atomGroup: 12, atomRank: 1)
!3321 = !DILocation(line: 15, column: 37, scope: !3286)
!3322 = !DILocation(line: 15, column: 37, scope: !3286, atomGroup: 13, atomRank: 2)
!3323 = !DILocation(line: 15, column: 60, scope: !3286, atomGroup: 13, atomRank: 1)
!3324 = !DILocation(line: 15, column: 62, scope: !3286)
!3325 = !DILocation(line: 15, column: 60, scope: !3286)
!3326 = !DILocation(line: 15, column: 60, scope: !3286, atomGroup: 11, atomRank: 2)
!3327 = !DILocation(line: 16, column: 1, scope: !3286, atomGroup: 14, atomRank: 1)
!3328 = !DISubprogram(name: "Port_BigShotSource", scope: !398, file: !398, line: 13, type: !3287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3329 = !DISubprogram(name: "Port_BigDiscSource", scope: !398, file: !398, line: 13, type: !3287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3330 = !DISubprogram(name: "Port_BigRushSource", scope: !398, file: !398, line: 13, type: !3287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3331 = distinct !DISubprogram(name: "Port_BigBeamReset", scope: !398, file: !398, line: 17, type: !3332, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, keyInstructions: true)
!3332 = !DISubroutineType(types: !3333)
!3333 = !{null}
!3334 = !DILocation(line: 17, column: 117, scope: !3335)
!3335 = distinct !DILexicalBlock(scope: !3331, file: !398, line: 17, column: 117)
!3336 = !DILocation(line: 17, column: 117, scope: !3335, atomGroup: 1, atomRank: 2)
!3337 = !DILocation(line: 17, column: 132, scope: !3335, atomGroup: 2, atomRank: 1)
!3338 = !DILocation(line: 17, scope: !3335, atomGroup: 2, atomRank: 1)
!3339 = !DILocation(line: 17, column: 152, scope: !3331)
!3340 = !DILocation(line: 17, column: 172, scope: !3331)
!3341 = !DILocation(line: 17, column: 192, scope: !3331)
!3342 = !DILocation(line: 17, column: 212, scope: !3331, atomGroup: 4, atomRank: 1)
!3343 = !DISubprogram(name: "Port_BigShotReset", scope: !398, file: !398, line: 17, type: !3332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3344 = !DISubprogram(name: "Port_BigDiscReset", scope: !398, file: !398, line: 17, type: !3332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3345 = !DISubprogram(name: "Port_BigRushReset", scope: !398, file: !398, line: 17, type: !3332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3346 = distinct !DISubprogram(name: "Port_BigBeamReady", scope: !398, file: !398, line: 28, type: !3287, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3347, keyInstructions: true)
!3347 = !{!3348, !3349, !3351, !3352}
!3348 = !DILocalVariable(name: "ptr", arg: 1, scope: !3346, file: !398, line: 28, type: !558)
!3349 = !DILocalVariable(name: "b", scope: !3346, file: !398, line: 29, type: !3350)
!3350 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !426, size: 64)
!3351 = !DILocalVariable(name: "task", scope: !3346, file: !398, line: 29, type: !9)
!3352 = !DILocalVariable(name: "w", scope: !3346, file: !398, line: 29, type: !3353)
!3353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !358, size: 64)
!3354 = !DILocation(line: 0, scope: !3346)
!3355 = !DILocalVariable(name: "task", arg: 1, scope: !3356, file: !398, line: 18, type: !9)
!3356 = distinct !DISubprogram(name: "big_beam_find", scope: !398, file: !398, line: 18, type: !3357, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3359, keyInstructions: true)
!3357 = !DISubroutineType(types: !3358)
!3358 = !{!3350, !9}
!3359 = !{!3355, !3360}
!3360 = !DILocalVariable(name: "i", scope: !3356, file: !398, line: 19, type: !8)
!3361 = !DILocation(line: 0, scope: !3356, inlinedAt: !3362)
!3362 = distinct !DILocation(line: 29, column: 20, scope: !3346)
!3363 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3362, atomGroup: 211, atomRank: 1)
!3364 = !DILocation(line: 19, column: 31, scope: !3365, inlinedAt: !3362)
!3365 = distinct !DILexicalBlock(scope: !3366, file: !398, line: 19, column: 31)
!3366 = distinct !DILexicalBlock(scope: !3356, file: !398, line: 19, column: 11)
!3367 = !DILocation(line: 19, column: 43, scope: !3365, inlinedAt: !3362)
!3368 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3362, atomGroup: 474, atomRank: 2)
!3369 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3362, atomGroup: 474, atomRank: 1)
!3370 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3362, atomGroup: 478, atomRank: 2)
!3371 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3362, atomGroup: 478, atomRank: 1)
!3372 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3362, atomGroup: 482, atomRank: 2)
!3373 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3362, atomGroup: 482, atomRank: 1)
!3374 = !DILocation(line: 19, column: 25, scope: !3366, inlinedAt: !3362, atomGroup: 483, atomRank: 2)
!3375 = !DILocation(line: 19, column: 20, scope: !3366, inlinedAt: !3362, atomGroup: 484, atomRank: 1)
!3376 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3362, atomGroup: 485, atomRank: 1)
!3377 = distinct !{!3377, !3378, !3379}
!3378 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3362)
!3379 = !DILocation(line: 19, column: 77, scope: !3356, inlinedAt: !3362)
!3380 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3362, atomGroup: 4, atomRank: 2)
!3381 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3362, atomGroup: 4, atomRank: 1)
!3382 = !DILocation(line: 30, column: 105, scope: !3383)
!3383 = distinct !DILexicalBlock(scope: !3384, file: !398, line: 30, column: 11)
!3384 = distinct !DILexicalBlock(scope: !3346, file: !398, line: 30, column: 8)
!3385 = !DILocation(line: 30, column: 105, scope: !3383, atomGroup: 5, atomRank: 2)
!3386 = !DILocation(line: 30, column: 127, scope: !3383, atomGroup: 5, atomRank: 1)
!3387 = !DILocation(line: 30, column: 129, scope: !3383)
!3388 = !DILocation(line: 30, column: 129, scope: !3383, atomGroup: 6, atomRank: 2)
!3389 = !DILocation(line: 30, column: 151, scope: !3383, atomGroup: 6, atomRank: 1)
!3390 = !DILocation(line: 30, column: 153, scope: !3383)
!3391 = !DILocation(line: 30, column: 151, scope: !3383)
!3392 = !DILocation(line: 31, column: 11, scope: !3393)
!3393 = distinct !DILexicalBlock(scope: !3346, file: !398, line: 31, column: 8)
!3394 = !DILocation(line: 31, column: 8, scope: !3393, atomGroup: 7, atomRank: 2)
!3395 = !DILocation(line: 31, column: 21, scope: !3393, atomGroup: 7, atomRank: 1)
!3396 = !DILocation(line: 31, column: 26, scope: !3393)
!3397 = !DILocation(line: 31, column: 33, scope: !3393)
!3398 = !DILocation(line: 31, column: 31, scope: !3393, atomGroup: 8, atomRank: 2)
!3399 = !DILocation(line: 31, column: 46, scope: !3393, atomGroup: 8, atomRank: 1)
!3400 = !DILocation(line: 31, column: 58, scope: !3393)
!3401 = !DILocation(line: 31, column: 75, scope: !3393)
!3402 = !DILocation(line: 31, column: 64, scope: !3393)
!3403 = !DILocation(line: 31, column: 62, scope: !3393, atomGroup: 10, atomRank: 2)
!3404 = !DILocation(line: 31, column: 53, scope: !3393, atomGroup: 10, atomRank: 1)
!3405 = !DILocation(line: 32, column: 7, scope: !3346, atomGroup: 12, atomRank: 2)
!3406 = !DILocation(line: 33, column: 16, scope: !3346)
!3407 = !DILocation(line: 33, column: 27, scope: !3346, atomGroup: 14, atomRank: 1)
!3408 = !DILocation(line: 33, column: 47, scope: !3346)
!3409 = !DILocation(line: 33, column: 52, scope: !3346, atomGroup: 16, atomRank: 2)
!3410 = !DILocation(line: 33, column: 66, scope: !3346, atomGroup: 16, atomRank: 1)
!3411 = !DILocation(line: 34, column: 17, scope: !3346)
!3412 = !DILocation(line: 34, column: 9, scope: !3346)
!3413 = !DILocation(line: 34, column: 25, scope: !3346)
!3414 = !DILocation(line: 34, column: 20, scope: !3346, atomGroup: 18, atomRank: 2)
!3415 = !DILocation(line: 34, column: 33, scope: !3346, atomGroup: 18, atomRank: 1)
!3416 = !DILocation(line: 34, column: 51, scope: !3346)
!3417 = !DILocation(line: 34, column: 58, scope: !3346, atomGroup: 20, atomRank: 1)
!3418 = !DILocation(line: 35, column: 1, scope: !3346, atomGroup: 21, atomRank: 1)
!3419 = !DISubprogram(name: "Port_BigShotReady", scope: !398, file: !398, line: 30, type: !3287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3420 = !DISubprogram(name: "Port_BigDiscReady", scope: !398, file: !398, line: 30, type: !3287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3421 = !DISubprogram(name: "Port_BigRushReady", scope: !398, file: !398, line: 30, type: !3287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3422 = distinct !DISubprogram(name: "Port_BigBeamTry", scope: !398, file: !398, line: 36, type: !3423, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3427, keyInstructions: true)
!3423 = !DISubroutineType(types: !3424)
!3424 = !{!8, !558, !8, !558, !3425}
!3425 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3426, size: 64)
!3426 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!3427 = !{!3428, !3429, !3430, !3431, !3432, !3433, !3434, !3435, !3436, !3437, !3438, !3439, !3440, !3441, !3442, !3445, !3448}
!3428 = !DILocalVariable(name: "ptr", arg: 1, scope: !3422, file: !398, line: 36, type: !558)
!3429 = !DILocalVariable(name: "defender", arg: 2, scope: !3422, file: !398, line: 36, type: !8)
!3430 = !DILocalVariable(name: "hit", arg: 3, scope: !3422, file: !398, line: 36, type: !558)
!3431 = !DILocalVariable(name: "point", arg: 4, scope: !3422, file: !398, line: 36, type: !3425)
!3432 = !DILocalVariable(name: "task", scope: !3422, file: !398, line: 41, type: !9)
!3433 = !DILocalVariable(name: "b", scope: !3422, file: !398, line: 41, type: !3350)
!3434 = !DILocalVariable(name: "w", scope: !3422, file: !398, line: 41, type: !3353)
!3435 = !DILocalVariable(name: "src", scope: !3422, file: !398, line: 41, type: !242)
!3436 = !DILocalVariable(name: "copy", scope: !3422, file: !398, line: 41, type: !242)
!3437 = !DILocalVariable(name: "dir", scope: !3422, file: !398, line: 41, type: !131)
!3438 = !DILocalVariable(name: "len", scope: !3422, file: !398, line: 41, type: !36)
!3439 = !DILocalVariable(name: "tier", scope: !3422, file: !398, line: 41, type: !8)
!3440 = !DILocalVariable(name: "j", scope: !3422, file: !398, line: 41, type: !8)
!3441 = !DILocalVariable(name: "owner", scope: !3422, file: !398, line: 41, type: !8)
!3442 = !DILocalVariable(name: "p", scope: !3422, file: !398, line: 42, type: !3443)
!3443 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3444, size: 64)
!3444 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !131)
!3445 = !DILocalVariable(name: "tier", scope: !3446, file: !398, line: 44, type: !8)
!3446 = distinct !DILexicalBlock(scope: !3447, file: !398, line: 43, column: 28)
!3447 = distinct !DILexicalBlock(scope: !3422, file: !398, line: 43, column: 8)
!3448 = !DILocalVariable(name: "target", scope: !3449, file: !398, line: 58, type: !131)
!3449 = distinct !DILexicalBlock(scope: !3450, file: !398, line: 57, column: 16)
!3450 = distinct !DILexicalBlock(scope: !3422, file: !398, line: 57, column: 8)
!3451 = distinct !DIAssignID()
!3452 = !DILocation(line: 0, scope: !3422)
!3453 = distinct !DIAssignID()
!3454 = !DILocation(line: 0, scope: !3449)
!3455 = !DILocation(line: 41, column: 70, scope: !3422)
!3456 = !DILocation(line: 0, scope: !3356, inlinedAt: !3457)
!3457 = distinct !DILocation(line: 43, column: 9, scope: !3447)
!3458 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3457, atomGroup: 211, atomRank: 1)
!3459 = !DILocation(line: 19, column: 31, scope: !3365, inlinedAt: !3457)
!3460 = !DILocation(line: 19, column: 43, scope: !3365, inlinedAt: !3457)
!3461 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3457, atomGroup: 486, atomRank: 2)
!3462 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3457, atomGroup: 486, atomRank: 1)
!3463 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3457, atomGroup: 490, atomRank: 2)
!3464 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3457, atomGroup: 490, atomRank: 1)
!3465 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3457, atomGroup: 494, atomRank: 2)
!3466 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3457, atomGroup: 494, atomRank: 1)
!3467 = !DILocation(line: 19, column: 25, scope: !3366, inlinedAt: !3457, atomGroup: 495, atomRank: 2)
!3468 = !DILocation(line: 19, column: 20, scope: !3366, inlinedAt: !3457, atomGroup: 496, atomRank: 1)
!3469 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3457, atomGroup: 497, atomRank: 1)
!3470 = distinct !{!3470, !3471, !3472}
!3471 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3457)
!3472 = !DILocation(line: 19, column: 77, scope: !3356, inlinedAt: !3457)
!3473 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3457, atomGroup: 4, atomRank: 2)
!3474 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3457, atomGroup: 4, atomRank: 1)
!3475 = !DILocation(line: 44, column: 18, scope: !3446, atomGroup: 4, atomRank: 2)
!3476 = !DILocation(line: 0, scope: !3446)
!3477 = !DILocation(line: 44, column: 61, scope: !3478, atomGroup: 5, atomRank: 2)
!3478 = distinct !DILexicalBlock(scope: !3446, file: !398, line: 44, column: 61)
!3479 = !DILocation(line: 44, column: 61, scope: !3478, atomGroup: 5, atomRank: 1)
!3480 = !DILocation(line: 45, column: 14, scope: !3446, atomGroup: 7, atomRank: 2)
!3481 = !DILocation(line: 45, column: 61, scope: !3446, atomGroup: 9, atomRank: 2)
!3482 = !DILocation(line: 45, column: 61, scope: !3446, atomGroup: 9, atomRank: 1)
!3483 = !DILocation(line: 45, column: 71, scope: !3446)
!3484 = !DILocation(line: 45, column: 61, scope: !3446)
!3485 = !DILocation(line: 46, column: 9, scope: !3486)
!3486 = distinct !DILexicalBlock(scope: !3422, file: !398, line: 46, column: 8)
!3487 = !DILocation(line: 46, column: 9, scope: !3486, atomGroup: 10, atomRank: 2)
!3488 = !DILocation(line: 46, column: 31, scope: !3486, atomGroup: 10, atomRank: 1)
!3489 = !DILocation(line: 47, column: 13, scope: !3490)
!3490 = distinct !DILexicalBlock(scope: !3422, file: !398, line: 47, column: 8)
!3491 = !DILocation(line: 47, column: 24, scope: !3490, atomGroup: 15, atomRank: 1)
!3492 = !DILocation(line: 47, column: 44, scope: !3490)
!3493 = !DILocation(line: 47, column: 55, scope: !3490, atomGroup: 17, atomRank: 1)
!3494 = !DILocation(line: 47, column: 75, scope: !3490)
!3495 = !DILocation(line: 47, column: 86, scope: !3490, atomGroup: 19, atomRank: 1)
!3496 = !DILocation(line: 0, scope: !3356, inlinedAt: !3497)
!3497 = distinct !DILocation(line: 48, column: 7, scope: !3422)
!3498 = !DILocation(line: 19, column: 31, scope: !3365, inlinedAt: !3497)
!3499 = !DILocation(line: 19, column: 43, scope: !3365, inlinedAt: !3497)
!3500 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3497, atomGroup: 498, atomRank: 2)
!3501 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3497, atomGroup: 498, atomRank: 1)
!3502 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3497, atomGroup: 502, atomRank: 2)
!3503 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3497, atomGroup: 502, atomRank: 1)
!3504 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3497, atomGroup: 506, atomRank: 2)
!3505 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3497, atomGroup: 506, atomRank: 1)
!3506 = !DILocation(line: 19, column: 25, scope: !3366, inlinedAt: !3497, atomGroup: 507, atomRank: 2)
!3507 = !DILocation(line: 19, column: 20, scope: !3366, inlinedAt: !3497, atomGroup: 508, atomRank: 1)
!3508 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3497, atomGroup: 509, atomRank: 1)
!3509 = distinct !{!3509, !3510, !3511}
!3510 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3497)
!3511 = !DILocation(line: 19, column: 77, scope: !3356, inlinedAt: !3497)
!3512 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3497, atomGroup: 4, atomRank: 2)
!3513 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3497, atomGroup: 4, atomRank: 1)
!3514 = !DILocation(line: 48, column: 35, scope: !3422)
!3515 = !DILocation(line: 19, scope: !3356, inlinedAt: !3497, atomGroup: 5, atomRank: 1)
!3516 = !DILocation(line: 48, column: 35, scope: !3422, atomGroup: 23, atomRank: 3)
!3517 = !DILocation(line: 48, column: 29, scope: !3422, atomGroup: 23, atomRank: 2)
!3518 = !DILocation(line: 48, column: 47, scope: !3422)
!3519 = !DILocation(line: 48, column: 47, scope: !3422, atomGroup: 24, atomRank: 3)
!3520 = !DILocation(line: 48, column: 44, scope: !3422, atomGroup: 24, atomRank: 2)
!3521 = !DILocation(line: 48, column: 62, scope: !3422, atomGroup: 25, atomRank: 2)
!3522 = !DILocation(line: 49, column: 15, scope: !3523, atomGroup: 26, atomRank: 1)
!3523 = distinct !DILexicalBlock(scope: !3422, file: !398, line: 49, column: 8)
!3524 = !DILocation(line: 50, column: 10, scope: !3422)
!3525 = !DILocation(line: 50, column: 10, scope: !3422, atomGroup: 31, atomRank: 2)
!3526 = !DILocation(line: 50, column: 10, scope: !3422, atomGroup: 31, atomRank: 1)
!3527 = !DILocation(line: 50, column: 47, scope: !3422)
!3528 = !DILocation(line: 50, scope: !3422)
!3529 = !DILocation(line: 50, column: 10, scope: !3422, atomGroup: 30, atomRank: 2)
!3530 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 37, atomRank: 2)
!3531 = distinct !DILexicalBlock(scope: !3422, file: !398, line: 54, column: 5)
!3532 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 37, atomRank: 1)
!3533 = !DILocation(line: 54, column: 47, scope: !3531)
!3534 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 220, atomRank: 2)
!3535 = !DILocation(line: 54, column: 26, scope: !3531)
!3536 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 220, atomRank: 1)
!3537 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 224, atomRank: 2)
!3538 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 224, atomRank: 1)
!3539 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 228, atomRank: 2)
!3540 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 228, atomRank: 1)
!3541 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 232, atomRank: 2)
!3542 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 232, atomRank: 1)
!3543 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 236, atomRank: 2)
!3544 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 236, atomRank: 1)
!3545 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 240, atomRank: 2)
!3546 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 240, atomRank: 1)
!3547 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 244, atomRank: 2)
!3548 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 244, atomRank: 1)
!3549 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 248, atomRank: 2)
!3550 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 248, atomRank: 1)
!3551 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 252, atomRank: 2)
!3552 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 252, atomRank: 1)
!3553 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 256, atomRank: 2)
!3554 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 256, atomRank: 1)
!3555 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 260, atomRank: 2)
!3556 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 260, atomRank: 1)
!3557 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 264, atomRank: 2)
!3558 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 264, atomRank: 1)
!3559 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 268, atomRank: 2)
!3560 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 268, atomRank: 1)
!3561 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 272, atomRank: 2)
!3562 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 272, atomRank: 1)
!3563 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 276, atomRank: 2)
!3564 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 276, atomRank: 1)
!3565 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 280, atomRank: 2)
!3566 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 280, atomRank: 1)
!3567 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 284, atomRank: 2)
!3568 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 284, atomRank: 1)
!3569 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 288, atomRank: 2)
!3570 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 288, atomRank: 1)
!3571 = !DILocation(line: 54, column: 47, scope: !3531, atomGroup: 292, atomRank: 2)
!3572 = !DILocation(line: 54, column: 46, scope: !3531, atomGroup: 292, atomRank: 1)
!3573 = !DILocation(line: 55, column: 41, scope: !3422, atomGroup: 41, atomRank: 1)
!3574 = !DILocation(line: 55, column: 58, scope: !3422, atomGroup: 42, atomRank: 2)
!3575 = !DILocation(line: 55, column: 57, scope: !3422, atomGroup: 42, atomRank: 1)
!3576 = !DILocation(line: 56, column: 5, scope: !3422)
!3577 = !DILocation(line: 57, column: 12, scope: !3450, atomGroup: 43, atomRank: 1)
!3578 = !DILocation(line: 61, column: 24, scope: !3422)
!3579 = !DILocation(line: 61, column: 36, scope: !3422)
!3580 = !DILocation(line: 61, column: 48, scope: !3422)
!3581 = !DILocation(line: 58, column: 9, scope: !3449)
!3582 = !DILocation(line: 58, column: 24, scope: !3449)
!3583 = !DILocation(line: 59, column: 22, scope: !3449)
!3584 = !DILocation(line: 59, column: 27, scope: !3449)
!3585 = !DILocation(line: 59, column: 23, scope: !3449, atomGroup: 44, atomRank: 2)
!3586 = !DILocation(line: 59, column: 14, scope: !3449, atomGroup: 44, atomRank: 1)
!3587 = distinct !DIAssignID()
!3588 = !DILocation(line: 59, column: 42, scope: !3449)
!3589 = !DILocation(line: 59, column: 47, scope: !3449)
!3590 = !DILocation(line: 59, column: 43, scope: !3449, atomGroup: 45, atomRank: 2)
!3591 = !DILocation(line: 59, column: 33, scope: !3449)
!3592 = !DILocation(line: 59, column: 34, scope: !3449, atomGroup: 45, atomRank: 1)
!3593 = distinct !DIAssignID()
!3594 = !DILocation(line: 59, column: 62, scope: !3449)
!3595 = !DILocation(line: 59, column: 67, scope: !3449)
!3596 = !DILocation(line: 59, column: 63, scope: !3449, atomGroup: 46, atomRank: 2)
!3597 = !DILocation(line: 59, column: 53, scope: !3449)
!3598 = !DILocation(line: 59, column: 54, scope: !3449, atomGroup: 46, atomRank: 1)
!3599 = distinct !DIAssignID()
!3600 = !DILocation(line: 60, column: 5, scope: !3450)
!3601 = !DILocation(line: 60, column: 5, scope: !3449)
!3602 = !DILocation(line: 61, column: 25, scope: !3422)
!3603 = !DILocation(line: 61, column: 37, scope: !3422)
!3604 = !DILocation(line: 61, column: 31, scope: !3422)
!3605 = !DILocation(line: 61, column: 49, scope: !3422)
!3606 = !DILocation(line: 61, column: 43, scope: !3422)
!3607 = !DILocation(line: 61, column: 9, scope: !3422, atomGroup: 47, atomRank: 2)
!3608 = !DILocation(line: 62, column: 13, scope: !3609, atomGroup: 48, atomRank: 2)
!3609 = distinct !DILexicalBlock(scope: !3422, file: !398, line: 62, column: 8)
!3610 = !DILocation(line: 62, column: 8, scope: !3609, atomGroup: 48, atomRank: 1)
!3611 = !DILocation(line: 62, column: 40, scope: !3612)
!3612 = distinct !DILexicalBlock(scope: !3609, file: !398, line: 62, column: 29)
!3613 = !DILocation(line: 62, column: 44, scope: !3612)
!3614 = !DILocation(line: 62, column: 36, scope: !3612, atomGroup: 49, atomRank: 2)
!3615 = !DILocation(line: 62, column: 35, scope: !3612, atomGroup: 49, atomRank: 1)
!3616 = distinct !DIAssignID()
!3617 = !DILocation(line: 62, column: 60, scope: !3612)
!3618 = !DILocation(line: 62, column: 52, scope: !3612, atomGroup: 50, atomRank: 2)
!3619 = !DILocation(line: 62, column: 51, scope: !3612, atomGroup: 50, atomRank: 1)
!3620 = distinct !DIAssignID()
!3621 = !DILocation(line: 62, column: 76, scope: !3612)
!3622 = !DILocation(line: 62, column: 68, scope: !3612, atomGroup: 51, atomRank: 2)
!3623 = !DILocation(line: 62, column: 67, scope: !3612, atomGroup: 51, atomRank: 1)
!3624 = distinct !DIAssignID()
!3625 = !DILocation(line: 62, column: 98, scope: !3612)
!3626 = !DILocation(line: 62, column: 110, scope: !3612)
!3627 = !DILocation(line: 62, column: 104, scope: !3612)
!3628 = !DILocation(line: 62, column: 122, scope: !3612)
!3629 = !DILocation(line: 62, column: 116, scope: !3612)
!3630 = !DILocation(line: 62, column: 82, scope: !3612, atomGroup: 52, atomRank: 2)
!3631 = !DILocation(line: 62, column: 130, scope: !3612)
!3632 = !DILocation(line: 63, column: 11, scope: !3633, atomGroup: 53, atomRank: 2)
!3633 = distinct !DILexicalBlock(scope: !3422, file: !398, line: 63, column: 8)
!3634 = !DILocation(line: 63, column: 11, scope: !3633, atomGroup: 53, atomRank: 1)
!3635 = !DILocation(line: 63, column: 32, scope: !3636)
!3636 = distinct !DILexicalBlock(scope: !3633, file: !398, line: 63, column: 26)
!3637 = !DILocation(line: 63, column: 32, scope: !3636, atomGroup: 54, atomRank: 2)
!3638 = distinct !DIAssignID()
!3639 = !DILocation(line: 63, column: 43, scope: !3636)
!3640 = !DILocation(line: 63, column: 43, scope: !3636, atomGroup: 55, atomRank: 2)
!3641 = distinct !DIAssignID()
!3642 = !DILocation(line: 63, column: 54, scope: !3636)
!3643 = !DILocation(line: 63, column: 54, scope: !3636, atomGroup: 56, atomRank: 2)
!3644 = distinct !DIAssignID()
!3645 = !DILocation(line: 63, column: 60, scope: !3636)
!3646 = !DILocation(line: 63, scope: !3633, atomGroup: 54, atomRank: 1)
!3647 = !DILocation(line: 63, scope: !3633, atomGroup: 55, atomRank: 1)
!3648 = !DILocation(line: 63, scope: !3633, atomGroup: 56, atomRank: 1)
!3649 = !DILocation(line: 64, column: 9, scope: !3422)
!3650 = !DILocation(line: 64, column: 10, scope: !3422, atomGroup: 60, atomRank: 1)
!3651 = distinct !DIAssignID()
!3652 = !DILocation(line: 64, column: 16, scope: !3422)
!3653 = !DILocation(line: 64, column: 20, scope: !3422, atomGroup: 61, atomRank: 1)
!3654 = !DILocation(line: 64, column: 27, scope: !3422)
!3655 = !DILocation(line: 64, column: 32, scope: !3422, atomGroup: 62, atomRank: 1)
!3656 = !DILocation(line: 64, column: 43, scope: !3422)
!3657 = !DILocation(line: 64, column: 44, scope: !3422, atomGroup: 63, atomRank: 1)
!3658 = !DILocation(line: 64, column: 50, scope: !3422)
!3659 = !DILocation(line: 64, column: 58, scope: !3422, atomGroup: 64, atomRank: 1)
!3660 = !DILocation(line: 64, column: 66, scope: !3422)
!3661 = !DILocation(line: 64, column: 76, scope: !3422, atomGroup: 65, atomRank: 1)
!3662 = !DILocation(line: 64, column: 84, scope: !3422)
!3663 = !DILocation(line: 64, column: 94, scope: !3422, atomGroup: 66, atomRank: 1)
!3664 = !DILocation(line: 65, column: 23, scope: !3422)
!3665 = !DILocation(line: 65, column: 19, scope: !3422, atomGroup: 67, atomRank: 2)
!3666 = !DILocation(line: 65, column: 8, scope: !3422)
!3667 = !DILocation(line: 65, column: 13, scope: !3422, atomGroup: 67, atomRank: 1)
!3668 = !DILocation(line: 65, column: 43, scope: !3422, atomGroup: 68, atomRank: 2)
!3669 = !DILocation(line: 65, column: 36, scope: !3422)
!3670 = !DILocation(line: 65, column: 37, scope: !3422, atomGroup: 68, atomRank: 1)
!3671 = !DILocation(line: 65, column: 67, scope: !3422, atomGroup: 69, atomRank: 2)
!3672 = !DILocation(line: 65, column: 60, scope: !3422)
!3673 = !DILocation(line: 65, column: 61, scope: !3422, atomGroup: 69, atomRank: 1)
!3674 = !DILocation(line: 65, column: 84, scope: !3422)
!3675 = !DILocation(line: 65, column: 85, scope: !3422, atomGroup: 70, atomRank: 1)
!3676 = !DILocation(line: 66, column: 8, scope: !3422)
!3677 = !DILocation(line: 66, column: 13, scope: !3422, atomGroup: 71, atomRank: 1)
!3678 = !DILocation(line: 66, column: 24, scope: !3422)
!3679 = !DILocation(line: 66, column: 24, scope: !3422, atomGroup: 72, atomRank: 2)
!3680 = !DILocation(line: 66, column: 24, scope: !3422, atomGroup: 72, atomRank: 1)
!3681 = !DILocation(line: 66, column: 54, scope: !3422)
!3682 = !DILocation(line: 66, column: 59, scope: !3422, atomGroup: 73, atomRank: 1)
!3683 = !DILocation(line: 70, column: 8, scope: !3422)
!3684 = !DILocation(line: 70, column: 18, scope: !3422, atomGroup: 74, atomRank: 1)
!3685 = !DILocation(line: 70, column: 24, scope: !3422)
!3686 = !DILocation(line: 70, column: 28, scope: !3422, atomGroup: 75, atomRank: 1)
!3687 = !DILocation(line: 70, column: 37, scope: !3422)
!3688 = !DILocation(line: 70, column: 40, scope: !3422, atomGroup: 76, atomRank: 1)
!3689 = !DILocation(line: 71, column: 19, scope: !3422)
!3690 = !DILocation(line: 71, column: 24, scope: !3422)
!3691 = !DILocation(line: 71, column: 28, scope: !3422, atomGroup: 78, atomRank: 2)
!3692 = !DILocation(line: 71, column: 8, scope: !3422)
!3693 = !DILocation(line: 71, column: 61, scope: !3694, atomGroup: 79, atomRank: 1)
!3694 = distinct !DILexicalBlock(scope: !3422, file: !398, line: 71, column: 53)
!3695 = !DILocation(line: 71, column: 14, scope: !3422, atomGroup: 78, atomRank: 1)
!3696 = !DILocation(line: 71, scope: !3422, atomGroup: 77, atomRank: 1)
!3697 = !DILocation(line: 72, column: 5, scope: !3422)
!3698 = !DILocation(line: 73, column: 87, scope: !3422)
!3699 = !DILocation(line: 73, column: 92, scope: !3422)
!3700 = !DILocation(line: 73, column: 82, scope: !3422)
!3701 = !DILocation(line: 73, column: 5, scope: !3422)
!3702 = !DILocation(line: 74, column: 5, scope: !3422, atomGroup: 81, atomRank: 1)
!3703 = !DILocation(line: 75, column: 1, scope: !3422)
!3704 = !DILocation(line: 75, column: 1, scope: !3422, atomGroup: 82, atomRank: 1)
!3705 = !DISubprogram(name: "Port_BigShotTry", scope: !398, file: !398, line: 43, type: !3423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3706 = !DISubprogram(name: "Port_BigDiscTry", scope: !398, file: !398, line: 43, type: !3423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3707 = !DISubprogram(name: "Port_BigRushTry", scope: !398, file: !398, line: 43, type: !3423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3708 = !DISubprogram(name: "Port_BigBeamAccept", scope: !398, file: !398, line: 37, type: !3709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3709 = !DISubroutineType(types: !3710)
!3710 = !{!8, !8, !558, !8}
!3711 = !DISubprogram(name: "BtlCharApi_GetDeflectDir", scope: !398, file: !398, line: 38, type: !3712, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3712 = !DISubroutineType(types: !3713)
!3713 = !{null, !6, !3714}
!3714 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 64)
!3715 = !DISubprogram(name: "Port_sqrtf", scope: !3716, file: !3716, line: 11, type: !3717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3716 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!3717 = !DISubroutineType(types: !3718)
!3718 = !{!36, !36}
!3719 = !DISubprogram(name: "Port_TargetHit", scope: !398, file: !398, line: 40, type: !3720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3720 = !DISubroutineType(types: !3721)
!3721 = !{null, !8, !8}
!3722 = distinct !DISubprogram(name: "EftBlast_Init", scope: !3, file: !3, line: 1290, type: !566, scopeLine: 1290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3723, keyInstructions: true)
!3723 = !{!3724, !3725, !3726, !3727, !3728, !3729, !3730, !3731, !3734, !3737}
!3724 = !DILocalVariable(name: "task", arg: 1, scope: !3722, file: !3, line: 1290, type: !9)
!3725 = !DILocalVariable(name: "arg", arg: 2, scope: !3722, file: !3, line: 1290, type: !242)
!3726 = !DILocalVariable(name: "parent", scope: !3722, file: !3, line: 1291, type: !706)
!3727 = !DILocalVariable(name: "w", scope: !3722, file: !3, line: 1292, type: !357)
!3728 = !DILocalVariable(name: "src", scope: !3722, file: !3, line: 1293, type: !143)
!3729 = !DILocalVariable(name: "mgr", scope: !3722, file: !3, line: 1294, type: !246)
!3730 = !DILocalVariable(name: "def", scope: !3722, file: !3, line: 1295, type: !158)
!3731 = !DILocalVariable(name: "ratio", scope: !3732, file: !3, line: 1303, type: !96)
!3732 = distinct !DILexicalBlock(scope: !3733, file: !3, line: 1302, column: 32)
!3733 = distinct !DILexicalBlock(scope: !3722, file: !3, line: 1302, column: 9)
!3734 = !DILocalVariable(name: "ratio", scope: !3735, file: !3, line: 1310, type: !96)
!3735 = distinct !DILexicalBlock(scope: !3736, file: !3, line: 1309, column: 32)
!3736 = distinct !DILexicalBlock(scope: !3722, file: !3, line: 1309, column: 9)
!3737 = !DILocalVariable(name: "add", scope: !3735, file: !3, line: 1311, type: !96)
!3738 = !DILocation(line: 0, scope: !3722)
!3739 = !DILocation(line: 1291, column: 40, scope: !3722, atomGroup: 1, atomRank: 3)
!3740 = !DILocation(line: 1291, column: 40, scope: !3722, atomGroup: 1, atomRank: 2)
!3741 = !DILocation(line: 1292, column: 41, scope: !3722)
!3742 = !DILocation(line: 1292, column: 41, scope: !3722, atomGroup: 2, atomRank: 2)
!3743 = !DILocation(line: 1293, column: 36, scope: !3722, atomGroup: 3, atomRank: 2)
!3744 = !DILocation(line: 1294, column: 48, scope: !3722)
!3745 = !DILocation(line: 1294, column: 48, scope: !3722, atomGroup: 4, atomRank: 2)
!3746 = !DILocation(line: 1297, column: 12, scope: !3722)
!3747 = !DILocation(line: 1297, column: 5, scope: !3722)
!3748 = !DILocation(line: 1298, column: 8, scope: !3722)
!3749 = !DILocation(line: 1298, column: 12, scope: !3722, atomGroup: 5, atomRank: 1)
!3750 = !DILocation(line: 1299, column: 16, scope: !3722)
!3751 = !DILocation(line: 1299, column: 16, scope: !3722, atomGroup: 6, atomRank: 2)
!3752 = !DILocation(line: 1300, column: 21, scope: !3722)
!3753 = !DILocation(line: 1300, column: 21, scope: !3722, atomGroup: 7, atomRank: 2)
!3754 = !DILocation(line: 1300, column: 8, scope: !3722)
!3755 = !DILocation(line: 1300, column: 14, scope: !3722, atomGroup: 7, atomRank: 1)
!3756 = !DILocation(line: 1301, column: 21, scope: !3722)
!3757 = !DILocation(line: 1301, column: 21, scope: !3722, atomGroup: 8, atomRank: 2)
!3758 = !DILocation(line: 1301, column: 8, scope: !3722)
!3759 = !DILocation(line: 1301, column: 14, scope: !3722, atomGroup: 8, atomRank: 1)
!3760 = !DILocation(line: 1302, column: 14, scope: !3733)
!3761 = !DILocation(line: 1302, column: 19, scope: !3733)
!3762 = !DILocation(line: 1302, column: 22, scope: !3733, atomGroup: 9, atomRank: 2)
!3763 = !DILocation(line: 1302, column: 22, scope: !3733, atomGroup: 9, atomRank: 1)
!3764 = !DILocation(line: 1303, column: 52, scope: !3732)
!3765 = !DILocation(line: 1303, column: 21, scope: !3732, atomGroup: 10, atomRank: 2)
!3766 = !DILocation(line: 0, scope: !3732)
!3767 = !DILocation(line: 1305, column: 12, scope: !3732)
!3768 = !DILocation(line: 1305, column: 18, scope: !3732, atomGroup: 11, atomRank: 1)
!3769 = !DILocation(line: 1306, column: 27, scope: !3732)
!3770 = !DILocation(line: 1306, column: 18, scope: !3732)
!3771 = !DILocation(line: 1306, column: 18, scope: !3732, atomGroup: 12, atomRank: 2)
!3772 = !DILocation(line: 1306, column: 18, scope: !3732, atomGroup: 12, atomRank: 1)
!3773 = !DILocation(line: 1307, column: 18, scope: !3732)
!3774 = !DILocation(line: 1307, column: 18, scope: !3732, atomGroup: 13, atomRank: 2)
!3775 = !DILocation(line: 1307, column: 18, scope: !3732, atomGroup: 13, atomRank: 1)
!3776 = !DILocation(line: 1309, column: 14, scope: !3736)
!3777 = !DILocation(line: 1309, column: 19, scope: !3736)
!3778 = !DILocation(line: 1308, column: 5, scope: !3732)
!3779 = !DILocation(line: 1309, column: 22, scope: !3736, atomGroup: 14, atomRank: 2)
!3780 = !DILocation(line: 1309, column: 22, scope: !3736, atomGroup: 14, atomRank: 1)
!3781 = !DILocation(line: 1310, column: 52, scope: !3735)
!3782 = !DILocation(line: 1310, column: 21, scope: !3735, atomGroup: 15, atomRank: 2)
!3783 = !DILocation(line: 0, scope: !3735)
!3784 = !DILocation(line: 1313, column: 12, scope: !3735)
!3785 = !DILocation(line: 1313, column: 18, scope: !3735, atomGroup: 16, atomRank: 1)
!3786 = !DILocation(line: 1315, column: 17, scope: !3787, atomGroup: 18, atomRank: 2)
!3787 = distinct !DILexicalBlock(scope: !3735, file: !3, line: 1315, column: 13)
!3788 = !DILocation(line: 1315, column: 17, scope: !3787, atomGroup: 18, atomRank: 1)
!3789 = !DILocation(line: 1318, column: 18, scope: !3735)
!3790 = !DILocation(line: 1318, column: 18, scope: !3735, atomGroup: 20, atomRank: 2)
!3791 = !DILocation(line: 1318, column: 18, scope: !3735, atomGroup: 20, atomRank: 1)
!3792 = !DILocation(line: 1319, column: 23, scope: !3735)
!3793 = !DILocation(line: 1319, column: 29, scope: !3735)
!3794 = !DILocation(line: 1319, column: 45, scope: !3735, atomGroup: 21, atomRank: 2)
!3795 = !DILocation(line: 1319, column: 18, scope: !3735, atomGroup: 21, atomRank: 1)
!3796 = !DILocation(line: 1320, column: 5, scope: !3735)
!3797 = !DILocation(line: 1321, column: 23, scope: !3722, atomGroup: 22, atomRank: 2)
!3798 = !DILocation(line: 1321, column: 8, scope: !3722)
!3799 = !DILocation(line: 1321, column: 18, scope: !3722, atomGroup: 22, atomRank: 1)
!3800 = !DILocation(line: 1322, column: 8, scope: !3722)
!3801 = !DILocation(line: 1322, column: 15, scope: !3722, atomGroup: 23, atomRank: 1)
!3802 = !DILocation(line: 1323, column: 14, scope: !3803)
!3803 = distinct !DILexicalBlock(scope: !3722, file: !3, line: 1323, column: 9)
!3804 = !DILocation(line: 1323, column: 19, scope: !3803)
!3805 = !DILocation(line: 1323, column: 22, scope: !3803, atomGroup: 24, atomRank: 2)
!3806 = !DILocation(line: 1323, column: 22, scope: !3803, atomGroup: 24, atomRank: 1)
!3807 = !DILocation(line: 1324, column: 18, scope: !3808)
!3808 = distinct !DILexicalBlock(scope: !3803, file: !3, line: 1323, column: 32)
!3809 = !DILocation(line: 1324, column: 18, scope: !3808, atomGroup: 25, atomRank: 2)
!3810 = !DILocation(line: 1324, column: 18, scope: !3808, atomGroup: 25, atomRank: 1)
!3811 = !DILocation(line: 1325, column: 5, scope: !3808)
!3812 = !DILocation(line: 1326, column: 20, scope: !3722, atomGroup: 26, atomRank: 2)
!3813 = !DILocation(line: 1326, column: 8, scope: !3722)
!3814 = !DILocation(line: 1326, column: 12, scope: !3722, atomGroup: 26, atomRank: 1)
!3815 = !DILocation(line: 1327, column: 23, scope: !3722)
!3816 = !DILocation(line: 1327, column: 37, scope: !3722)
!3817 = !DILocation(line: 1327, column: 34, scope: !3722)
!3818 = !DILocation(line: 1327, column: 5, scope: !3722)
!3819 = !DILocation(line: 1328, column: 30, scope: !3820)
!3820 = distinct !DILexicalBlock(scope: !3722, file: !3, line: 1328, column: 9)
!3821 = !DILocation(line: 1328, column: 27, scope: !3820)
!3822 = !DILocation(line: 1328, column: 9, scope: !3820)
!3823 = !DILocation(line: 1328, column: 9, scope: !3820, atomGroup: 27, atomRank: 2)
!3824 = !DILocation(line: 1328, column: 9, scope: !3820, atomGroup: 27, atomRank: 1)
!3825 = !DILocation(line: 1329, column: 20, scope: !3826)
!3826 = distinct !DILexicalBlock(scope: !3820, file: !3, line: 1328, column: 36)
!3827 = !DILocation(line: 1329, column: 54, scope: !3826)
!3828 = !DILocation(line: 1329, column: 47, scope: !3826, atomGroup: 28, atomRank: 2)
!3829 = !DILocation(line: 1329, column: 18, scope: !3826, atomGroup: 28, atomRank: 1)
!3830 = !DILocation(line: 1330, column: 18, scope: !3826)
!3831 = !DILocation(line: 1330, column: 18, scope: !3826, atomGroup: 29, atomRank: 2)
!3832 = !DILocation(line: 1330, column: 18, scope: !3826, atomGroup: 29, atomRank: 1)
!3833 = !DILocation(line: 1331, column: 5, scope: !3826)
!3834 = !DILocation(line: 1332, column: 39, scope: !3722)
!3835 = !DILocation(line: 1332, column: 36, scope: !3722)
!3836 = !DILocation(line: 1332, column: 15, scope: !3722, atomGroup: 30, atomRank: 3)
!3837 = !DILocation(line: 1332, column: 15, scope: !3722, atomGroup: 30, atomRank: 2)
!3838 = !DILocation(line: 1332, column: 8, scope: !3722)
!3839 = !DILocation(line: 1332, column: 13, scope: !3722, atomGroup: 30, atomRank: 1)
!3840 = !DILocation(line: 1333, column: 38, scope: !3722)
!3841 = !DILocation(line: 1333, column: 44, scope: !3722, atomGroup: 31, atomRank: 2)
!3842 = !DILocation(line: 1333, column: 32, scope: !3722, atomGroup: 31, atomRank: 1)
!3843 = !DILocation(line: 1333, column: 82, scope: !3722)
!3844 = !DILocation(line: 1333, column: 84, scope: !3722, atomGroup: 32, atomRank: 2)
!3845 = !DILocation(line: 1333, column: 59, scope: !3722, atomGroup: 32, atomRank: 1)
!3846 = !DILocation(line: 1333, column: 118, scope: !3722)
!3847 = !DILocation(line: 1333, column: 59, scope: !3722)
!3848 = !DILocation(line: 1333, column: 32, scope: !3722)
!3849 = !DILocation(line: 1333, column: 5, scope: !3722)
!3850 = !DILocalVariable(name: "task", arg: 1, scope: !3851, file: !398, line: 21, type: !9)
!3851 = distinct !DISubprogram(name: "big_beam_register", scope: !398, file: !398, line: 21, type: !517, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3852, keyInstructions: true)
!3852 = !{!3850, !3853, !3854, !3855}
!3853 = !DILocalVariable(name: "i", scope: !3851, file: !398, line: 22, type: !8)
!3854 = !DILocalVariable(name: "b", scope: !3851, file: !398, line: 22, type: !3350)
!3855 = !DILocalVariable(name: "w", scope: !3851, file: !398, line: 22, type: !3353)
!3856 = !DILocation(line: 0, scope: !3851, inlinedAt: !3857)
!3857 = distinct !DILocation(line: 1335, column: 5, scope: !3722)
!3858 = !DILocation(line: 22, column: 84, scope: !3851, inlinedAt: !3857, atomGroup: 1, atomRank: 3)
!3859 = !DILocation(line: 22, column: 78, scope: !3851, inlinedAt: !3857, atomGroup: 1, atomRank: 2)
!3860 = !DILocation(line: 23, column: 9, scope: !3861, inlinedAt: !3857)
!3861 = distinct !DILexicalBlock(scope: !3851, file: !398, line: 23, column: 8)
!3862 = !DILocation(line: 23, column: 9, scope: !3861, inlinedAt: !3857, atomGroup: 2, atomRank: 2)
!3863 = !DILocation(line: 23, column: 8, scope: !3861, inlinedAt: !3857, atomGroup: 2, atomRank: 1)
!3864 = !DILocation(line: 0, scope: !3356, inlinedAt: !3865)
!3865 = distinct !DILocation(line: 24, column: 7, scope: !3851, inlinedAt: !3857)
!3866 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3865, atomGroup: 211, atomRank: 1)
!3867 = !DILocation(line: 19, column: 31, scope: !3365, inlinedAt: !3865)
!3868 = !DILocation(line: 19, column: 43, scope: !3365, inlinedAt: !3865)
!3869 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3865, atomGroup: 510, atomRank: 2)
!3870 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3865, atomGroup: 510, atomRank: 1)
!3871 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3865, atomGroup: 514, atomRank: 2)
!3872 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3865, atomGroup: 514, atomRank: 1)
!3873 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3865, atomGroup: 518, atomRank: 2)
!3874 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3865, atomGroup: 518, atomRank: 1)
!3875 = !DILocation(line: 19, column: 25, scope: !3366, inlinedAt: !3865, atomGroup: 519, atomRank: 2)
!3876 = !DILocation(line: 19, column: 20, scope: !3366, inlinedAt: !3865, atomGroup: 520, atomRank: 1)
!3877 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3865, atomGroup: 521, atomRank: 1)
!3878 = distinct !{!3878, !3879, !3880}
!3879 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3865)
!3880 = !DILocation(line: 19, column: 77, scope: !3356, inlinedAt: !3865)
!3881 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3865, atomGroup: 4, atomRank: 2)
!3882 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3865, atomGroup: 4, atomRank: 1)
!3883 = !DILocation(line: 25, column: 26, scope: !3884, inlinedAt: !3857)
!3884 = distinct !DILexicalBlock(scope: !3885, file: !398, line: 25, column: 12)
!3885 = distinct !DILexicalBlock(scope: !3886, file: !398, line: 25, column: 11)
!3886 = distinct !DILexicalBlock(scope: !3851, file: !398, line: 25, column: 8)
!3887 = !DILocation(line: 25, column: 38, scope: !3884, inlinedAt: !3857)
!3888 = !DILocation(line: 25, column: 24, scope: !3884, inlinedAt: !3857)
!3889 = !DILocation(line: 25, column: 12, scope: !3885, inlinedAt: !3857, atomGroup: 8, atomRank: 1)
!3890 = !DILocation(line: 25, column: 44, scope: !3884, inlinedAt: !3857, atomGroup: 9, atomRank: 2)
!3891 = !DILocation(line: 25, column: 12, scope: !3885, inlinedAt: !3857, atomGroup: 522, atomRank: 1)
!3892 = !DILocation(line: 25, column: 44, scope: !3884, inlinedAt: !3857, atomGroup: 523, atomRank: 2)
!3893 = !DILocation(line: 25, column: 12, scope: !3885, inlinedAt: !3857, atomGroup: 525, atomRank: 1)
!3894 = !DILocation(line: 25, column: 44, scope: !3884, inlinedAt: !3857, atomGroup: 526, atomRank: 2)
!3895 = !DILocation(line: 25, column: 12, scope: !3885, inlinedAt: !3857, atomGroup: 528, atomRank: 1)
!3896 = !DILocation(line: 25, column: 44, scope: !3884, inlinedAt: !3857, atomGroup: 529, atomRank: 2)
!3897 = !DILocation(line: 25, column: 21, scope: !3884, inlinedAt: !3857, atomGroup: 530, atomRank: 2)
!3898 = !DILocation(line: 25, column: 24, scope: !3884, inlinedAt: !3857, atomGroup: 530, atomRank: 1)
!3899 = distinct !{!3899, !3900, !3901}
!3900 = !DILocation(line: 25, column: 12, scope: !3885, inlinedAt: !3857)
!3901 = !DILocation(line: 25, column: 47, scope: !3885, inlinedAt: !3857)
!3902 = !DILocation(line: 25, column: 67, scope: !3885, inlinedAt: !3857)
!3903 = !DILocation(line: 25, column: 67, scope: !3885, inlinedAt: !3857, atomGroup: 13, atomRank: 2)
!3904 = !DILocation(line: 25, column: 79, scope: !3885, inlinedAt: !3857)
!3905 = !DILocation(line: 26, column: 5, scope: !3851, inlinedAt: !3857)
!3906 = !DILocation(line: 26, column: 35, scope: !3851, inlinedAt: !3857, atomGroup: 14, atomRank: 1)
!3907 = !DILocation(line: 26, column: 54, scope: !3851, inlinedAt: !3857, atomGroup: 15, atomRank: 2)
!3908 = !DILocation(line: 26, column: 49, scope: !3851, inlinedAt: !3857)
!3909 = !DILocation(line: 26, column: 53, scope: !3851, inlinedAt: !3857, atomGroup: 15, atomRank: 1)
!3910 = !DILocation(line: 26, column: 81, scope: !3851, inlinedAt: !3857)
!3911 = !DILocation(line: 26, column: 81, scope: !3851, inlinedAt: !3857, atomGroup: 16, atomRank: 3)
!3912 = !DILocation(line: 26, column: 73, scope: !3851, inlinedAt: !3857, atomGroup: 16, atomRank: 2)
!3913 = !DILocation(line: 26, column: 64, scope: !3851, inlinedAt: !3857)
!3914 = !DILocation(line: 26, column: 72, scope: !3851, inlinedAt: !3857, atomGroup: 16, atomRank: 1)
!3915 = !DILocation(line: 26, column: 94, scope: !3851, inlinedAt: !3857, atomGroup: 17, atomRank: 2)
!3916 = !DILocation(line: 26, column: 88, scope: !3851, inlinedAt: !3857)
!3917 = !DILocation(line: 26, column: 93, scope: !3851, inlinedAt: !3857, atomGroup: 17, atomRank: 1)
!3918 = !DILocation(line: 27, column: 1, scope: !3851, inlinedAt: !3857)
!3919 = !DILocation(line: 1337, column: 1, scope: !3722, atomGroup: 33, atomRank: 1)
!3920 = !DISubprogram(name: "BtlCharApi_GetUnkE5CRatio", scope: !3, file: !3, line: 94, type: !3921, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3921 = !DISubroutineType(types: !3922)
!3922 = !{!96, !6}
!3923 = !DISubprogram(name: "BtlCharApi_GetUnkE60Ratio", scope: !3, file: !3, line: 95, type: !3921, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3924 = distinct !DISubprogram(name: "EftBlast_Term", scope: !3, file: !3, line: 1340, type: !517, scopeLine: 1340, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3925, keyInstructions: true)
!3925 = !{!3926, !3927, !3928}
!3926 = !DILocalVariable(name: "task", arg: 1, scope: !3924, file: !3, line: 1340, type: !9)
!3927 = !DILocalVariable(name: "w", scope: !3924, file: !3, line: 1341, type: !357)
!3928 = !DILocalVariable(name: "src", scope: !3924, file: !3, line: 1342, type: !143)
!3929 = !DILocation(line: 0, scope: !3924)
!3930 = !DILocation(line: 1341, column: 41, scope: !3924)
!3931 = !DILocation(line: 1341, column: 41, scope: !3924, atomGroup: 1, atomRank: 2)
!3932 = !DILocation(line: 1342, column: 39, scope: !3924)
!3933 = !DILocation(line: 1342, column: 39, scope: !3924, atomGroup: 2, atomRank: 2)
!3934 = !DILocalVariable(name: "task", arg: 1, scope: !3935, file: !398, line: 107, type: !9)
!3935 = distinct !DISubprogram(name: "big_beam_original", scope: !398, file: !398, line: 107, type: !3936, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3938, keyInstructions: true)
!3936 = !DISubroutineType(types: !3937)
!3937 = !{!242, !9, !242}
!3938 = !{!3934, !3939, !3940}
!3939 = !DILocalVariable(name: "fallback", arg: 2, scope: !3935, file: !398, line: 107, type: !242)
!3940 = !DILocalVariable(name: "b", scope: !3935, file: !398, line: 108, type: !3350)
!3941 = !DILocation(line: 0, scope: !3935, inlinedAt: !3942)
!3942 = distinct !DILocation(line: 1344, column: 9, scope: !3924)
!3943 = !DILocation(line: 0, scope: !3356, inlinedAt: !3944)
!3944 = distinct !DILocation(line: 108, column: 20, scope: !3935, inlinedAt: !3942)
!3945 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3944, atomGroup: 211, atomRank: 1)
!3946 = !DILocation(line: 19, column: 31, scope: !3365, inlinedAt: !3944)
!3947 = !DILocation(line: 19, column: 43, scope: !3365, inlinedAt: !3944)
!3948 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3944, atomGroup: 531, atomRank: 2)
!3949 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3944, atomGroup: 531, atomRank: 1)
!3950 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3944, atomGroup: 535, atomRank: 2)
!3951 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3944, atomGroup: 535, atomRank: 1)
!3952 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3944, atomGroup: 539, atomRank: 2)
!3953 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3944, atomGroup: 539, atomRank: 1)
!3954 = !DILocation(line: 19, column: 25, scope: !3366, inlinedAt: !3944, atomGroup: 540, atomRank: 2)
!3955 = !DILocation(line: 19, column: 20, scope: !3366, inlinedAt: !3944, atomGroup: 541, atomRank: 1)
!3956 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3944, atomGroup: 542, atomRank: 1)
!3957 = distinct !{!3957, !3958, !3959}
!3958 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3944)
!3959 = !DILocation(line: 19, column: 77, scope: !3356, inlinedAt: !3944)
!3960 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3944, atomGroup: 4, atomRank: 2)
!3961 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3944, atomGroup: 4, atomRank: 1)
!3962 = !DILocation(line: 108, column: 53, scope: !3935, inlinedAt: !3942)
!3963 = !DILocation(line: 108, column: 50, scope: !3935, inlinedAt: !3942, atomGroup: 4, atomRank: 2)
!3964 = !DILocation(line: 108, column: 47, scope: !3935, inlinedAt: !3942, atomGroup: 4, atomRank: 1)
!3965 = !DILocation(line: 108, column: 77, scope: !3935, inlinedAt: !3942)
!3966 = !DILocation(line: 108, column: 64, scope: !3935, inlinedAt: !3942)
!3967 = !DILocation(line: 1344, column: 9, scope: !3924, atomGroup: 3, atomRank: 2)
!3968 = !DILocation(line: 108, column: 47, scope: !3935, inlinedAt: !3942)
!3969 = !DILocation(line: 108, column: 47, scope: !3935, inlinedAt: !3942, atomGroup: 5, atomRank: 2)
!3970 = !DILocation(line: 1347, column: 26, scope: !3924)
!3971 = !DILocation(line: 1347, column: 23, scope: !3924)
!3972 = !DILocation(line: 1347, column: 34, scope: !3924)
!3973 = !DILocation(line: 1347, column: 31, scope: !3924)
!3974 = !DILocation(line: 1347, column: 5, scope: !3924)
!3975 = !DILocation(line: 1348, column: 14, scope: !3976)
!3976 = distinct !DILexicalBlock(scope: !3924, file: !3, line: 1348, column: 9)
!3977 = !DILocation(line: 1348, column: 19, scope: !3976)
!3978 = !DILocation(line: 1348, column: 24, scope: !3976, atomGroup: 4, atomRank: 2)
!3979 = !DILocation(line: 1348, column: 24, scope: !3976, atomGroup: 4, atomRank: 1)
!3980 = !DILocation(line: 1349, column: 36, scope: !3981)
!3981 = distinct !DILexicalBlock(scope: !3976, file: !3, line: 1348, column: 30)
!3982 = !DILocation(line: 1349, column: 9, scope: !3981)
!3983 = !DILocation(line: 1350, column: 5, scope: !3981)
!3984 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3985)
!3985 = distinct !DILocation(line: 110, column: 60, scope: !3986, inlinedAt: !3990)
!3986 = distinct !DISubprogram(name: "big_beam_forget", scope: !398, file: !398, line: 110, type: !517, scopeLine: 110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !3987, keyInstructions: true)
!3987 = !{!3988, !3989}
!3988 = !DILocalVariable(name: "task", arg: 1, scope: !3986, file: !398, line: 110, type: !9)
!3989 = !DILocalVariable(name: "b", scope: !3986, file: !398, line: 110, type: !3350)
!3990 = distinct !DILocation(line: 1352, column: 5, scope: !3924)
!3991 = !DILocation(line: 0, scope: !3356, inlinedAt: !3985)
!3992 = !DILocation(line: 19, column: 31, scope: !3365, inlinedAt: !3985)
!3993 = !DILocation(line: 19, column: 43, scope: !3365, inlinedAt: !3985)
!3994 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3985, atomGroup: 543, atomRank: 2)
!3995 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3985, atomGroup: 543, atomRank: 1)
!3996 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3985, atomGroup: 547, atomRank: 2)
!3997 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3985, atomGroup: 547, atomRank: 1)
!3998 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3985, atomGroup: 551, atomRank: 2)
!3999 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3985, atomGroup: 551, atomRank: 1)
!4000 = !DILocation(line: 19, column: 25, scope: !3366, inlinedAt: !3985, atomGroup: 552, atomRank: 2)
!4001 = !DILocation(line: 19, column: 20, scope: !3366, inlinedAt: !3985, atomGroup: 553, atomRank: 1)
!4002 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !3985, atomGroup: 554, atomRank: 1)
!4003 = distinct !{!4003, !3984, !4004}
!4004 = !DILocation(line: 19, column: 77, scope: !3356, inlinedAt: !3985)
!4005 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3985, atomGroup: 4, atomRank: 2)
!4006 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !3985, atomGroup: 4, atomRank: 1)
!4007 = !DILocation(line: 110, column: 92, scope: !4008, inlinedAt: !3990, atomGroup: 3, atomRank: 1)
!4008 = distinct !DILexicalBlock(scope: !3986, file: !398, line: 110, column: 83)
!4009 = !DILocation(line: 0, scope: !3986, inlinedAt: !3990)
!4010 = !DILocation(line: 110, column: 85, scope: !4008, inlinedAt: !3990)
!4011 = !DILocation(line: 1354, column: 1, scope: !3924, atomGroup: 5, atomRank: 1)
!4012 = distinct !DISubprogram(name: "EftBlast_Update", scope: !3, file: !3, line: 1357, type: !517, scopeLine: 1357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4013, keyInstructions: true)
!4013 = !{!4014, !4015, !4016, !4017, !4018, !4019}
!4014 = !DILocalVariable(name: "task", arg: 1, scope: !4012, file: !3, line: 1357, type: !9)
!4015 = !DILocalVariable(name: "pos", scope: !4012, file: !3, line: 1358, type: !131)
!4016 = !DILocalVariable(name: "w", scope: !4012, file: !3, line: 1359, type: !357)
!4017 = !DILocalVariable(name: "src", scope: !4012, file: !3, line: 1360, type: !143)
!4018 = !DILocalVariable(name: "advance", scope: !4012, file: !3, line: 1361, type: !6)
!4019 = !DILocalVariable(name: "ratio", scope: !4020, file: !3, line: 1392, type: !96)
!4020 = distinct !DILexicalBlock(scope: !4021, file: !3, line: 1391, column: 38)
!4021 = distinct !DILexicalBlock(scope: !4022, file: !3, line: 1391, column: 17)
!4022 = distinct !DILexicalBlock(scope: !4023, file: !3, line: 1389, column: 30)
!4023 = distinct !DILexicalBlock(scope: !4024, file: !3, line: 1388, column: 26)
!4024 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1388, column: 9)
!4025 = distinct !DIAssignID()
!4026 = !DILocation(line: 0, scope: !4012)
!4027 = !DILocation(line: 1358, column: 5, scope: !4012)
!4028 = !DILocation(line: 1359, column: 41, scope: !4012)
!4029 = !DILocation(line: 1359, column: 41, scope: !4012, atomGroup: 1, atomRank: 2)
!4030 = !DILocation(line: 1360, column: 39, scope: !4012)
!4031 = !DILocation(line: 1360, column: 39, scope: !4012, atomGroup: 2, atomRank: 2)
!4032 = !DILocalVariable(name: "task", arg: 1, scope: !4033, file: !398, line: 76, type: !9)
!4033 = distinct !DISubprogram(name: "big_beam_step", scope: !398, file: !398, line: 76, type: !4034, scopeLine: 76, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4036, keyInstructions: true)
!4034 = !DISubroutineType(types: !4035)
!4035 = !{!8, !9}
!4036 = !{!4032, !4037, !4038, !4039, !4040}
!4037 = !DILocalVariable(name: "b", scope: !4033, file: !398, line: 77, type: !3350)
!4038 = !DILocalVariable(name: "w", scope: !4033, file: !398, line: 77, type: !3353)
!4039 = !DILocalVariable(name: "original", scope: !4033, file: !398, line: 77, type: !242)
!4040 = !DILocalVariable(name: "fade", scope: !4041, file: !398, line: 94, type: !36)
!4041 = distinct !DILexicalBlock(scope: !4042, file: !398, line: 94, column: 19)
!4042 = distinct !DILexicalBlock(scope: !4033, file: !398, line: 94, column: 8)
!4043 = !DILocation(line: 0, scope: !4033, inlinedAt: !4044)
!4044 = distinct !DILocation(line: 1363, column: 8, scope: !4045)
!4045 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1363, column: 8)
!4046 = !DILocation(line: 0, scope: !3356, inlinedAt: !4047)
!4047 = distinct !DILocation(line: 77, column: 20, scope: !4033, inlinedAt: !4044)
!4048 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !4047, atomGroup: 211, atomRank: 1)
!4049 = !DILocation(line: 19, column: 31, scope: !3365, inlinedAt: !4047)
!4050 = !DILocation(line: 19, column: 43, scope: !3365, inlinedAt: !4047)
!4051 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4047, atomGroup: 555, atomRank: 2)
!4052 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4047, atomGroup: 555, atomRank: 1)
!4053 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4047, atomGroup: 559, atomRank: 2)
!4054 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4047, atomGroup: 559, atomRank: 1)
!4055 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4047, atomGroup: 563, atomRank: 2)
!4056 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4047, atomGroup: 563, atomRank: 1)
!4057 = !DILocation(line: 19, column: 25, scope: !3366, inlinedAt: !4047, atomGroup: 564, atomRank: 2)
!4058 = !DILocation(line: 19, column: 20, scope: !3366, inlinedAt: !4047, atomGroup: 565, atomRank: 1)
!4059 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !4047, atomGroup: 566, atomRank: 1)
!4060 = distinct !{!4060, !4061, !4062}
!4061 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !4047)
!4062 = !DILocation(line: 19, column: 77, scope: !3356, inlinedAt: !4047)
!4063 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4047, atomGroup: 4, atomRank: 2)
!4064 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4047, atomGroup: 4, atomRank: 1)
!4065 = !DILocation(line: 77, column: 52, scope: !4033, inlinedAt: !4044, atomGroup: 2, atomRank: 2)
!4066 = !DILocation(line: 78, column: 16, scope: !4067, inlinedAt: !4044)
!4067 = distinct !DILexicalBlock(scope: !4033, file: !398, line: 78, column: 8)
!4068 = !DILocation(line: 78, column: 13, scope: !4067, inlinedAt: !4044, atomGroup: 4, atomRank: 2)
!4069 = !DILocation(line: 78, column: 10, scope: !4067, inlinedAt: !4044, atomGroup: 4, atomRank: 1)
!4070 = !DILocation(line: 79, column: 11, scope: !4071, inlinedAt: !4044)
!4071 = distinct !DILexicalBlock(scope: !4033, file: !398, line: 79, column: 8)
!4072 = !DILocation(line: 79, column: 18, scope: !4071, inlinedAt: !4044)
!4073 = !DILocation(line: 79, column: 16, scope: !4071, inlinedAt: !4044, atomGroup: 6, atomRank: 2)
!4074 = !DILocation(line: 79, column: 16, scope: !4071, inlinedAt: !4044, atomGroup: 6, atomRank: 1)
!4075 = !DILocation(line: 79, column: 33, scope: !4076, inlinedAt: !4044)
!4076 = distinct !DILexicalBlock(scope: !4071, file: !398, line: 79, column: 32)
!4077 = !DILocation(line: 79, column: 55, scope: !4076, inlinedAt: !4044, atomGroup: 7, atomRank: 1)
!4078 = !DILocation(line: 80, column: 34, scope: !4079, inlinedAt: !4044)
!4079 = distinct !DILexicalBlock(scope: !4033, file: !398, line: 80, column: 8)
!4080 = !DILocation(line: 80, column: 39, scope: !4079, inlinedAt: !4044)
!4081 = !DILocation(line: 80, column: 8, scope: !4079, inlinedAt: !4044)
!4082 = !DILocation(line: 80, column: 8, scope: !4079, inlinedAt: !4044, atomGroup: 8, atomRank: 2)
!4083 = !DILocation(line: 80, column: 8, scope: !4079, inlinedAt: !4044, atomGroup: 8, atomRank: 1)
!4084 = !DILocation(line: 81, column: 27, scope: !4033, inlinedAt: !4044)
!4085 = !DILocation(line: 81, column: 27, scope: !4033, inlinedAt: !4044, atomGroup: 10, atomRank: 4)
!4086 = !DILocation(line: 81, column: 14, scope: !4033, inlinedAt: !4044, atomGroup: 10, atomRank: 3)
!4087 = !DILocation(line: 81, column: 14, scope: !4033, inlinedAt: !4044, atomGroup: 10, atomRank: 2)
!4088 = !DILocation(line: 82, column: 13, scope: !4089, inlinedAt: !4044)
!4089 = distinct !DILexicalBlock(scope: !4033, file: !398, line: 82, column: 8)
!4090 = !DILocation(line: 82, column: 18, scope: !4089, inlinedAt: !4044)
!4091 = !DILocation(line: 82, column: 18, scope: !4089, inlinedAt: !4044, atomGroup: 11, atomRank: 2)
!4092 = !DILocation(line: 82, column: 8, scope: !4089, inlinedAt: !4044, atomGroup: 11, atomRank: 1)
!4093 = !DILocation(line: 83, column: 12, scope: !4094, inlinedAt: !4044)
!4094 = distinct !DILexicalBlock(scope: !4089, file: !398, line: 82, column: 22)
!4095 = !DILocation(line: 83, column: 20, scope: !4094, inlinedAt: !4044)
!4096 = !DILocation(line: 83, column: 20, scope: !4094, inlinedAt: !4044, atomGroup: 12, atomRank: 1)
!4097 = !DILocation(line: 84, column: 15, scope: !4098, inlinedAt: !4044)
!4098 = distinct !DILexicalBlock(scope: !4094, file: !398, line: 84, column: 12)
!4099 = !DILocation(line: 84, column: 19, scope: !4098, inlinedAt: !4044, atomGroup: 13, atomRank: 2)
!4100 = !DILocation(line: 84, column: 19, scope: !4098, inlinedAt: !4044, atomGroup: 13, atomRank: 1)
!4101 = !DILocation(line: 84, column: 39, scope: !4098, inlinedAt: !4044)
!4102 = !DILocation(line: 84, column: 63, scope: !4098, inlinedAt: !4044)
!4103 = !DILocation(line: 84, column: 68, scope: !4098, inlinedAt: !4044)
!4104 = !DILocation(line: 84, column: 77, scope: !4098, inlinedAt: !4044)
!4105 = !DILocation(line: 85, column: 21, scope: !4098, inlinedAt: !4044)
!4106 = !DILocation(line: 85, column: 26, scope: !4098, inlinedAt: !4044)
!4107 = !DILocation(line: 85, column: 32, scope: !4098, inlinedAt: !4044, atomGroup: 14, atomRank: 2)
!4108 = !DILocation(line: 85, column: 13, scope: !4098, inlinedAt: !4044, atomGroup: 14, atomRank: 1)
!4109 = !DILocation(line: 84, column: 23, scope: !4098, inlinedAt: !4044)
!4110 = !DILocation(line: 86, column: 21, scope: !4094, inlinedAt: !4044)
!4111 = !DILocation(line: 86, column: 25, scope: !4094, inlinedAt: !4044)
!4112 = !DILocation(line: 86, column: 30, scope: !4094, inlinedAt: !4044)
!4113 = !DILocation(line: 86, column: 26, scope: !4094, inlinedAt: !4044, atomGroup: 15, atomRank: 2)
!4114 = !DILocation(line: 86, column: 12, scope: !4094, inlinedAt: !4044)
!4115 = !DILocation(line: 86, column: 17, scope: !4094, inlinedAt: !4044, atomGroup: 15, atomRank: 1)
!4116 = !DILocation(line: 86, column: 52, scope: !4094, inlinedAt: !4044)
!4117 = !DILocation(line: 86, column: 53, scope: !4094, inlinedAt: !4044, atomGroup: 16, atomRank: 2)
!4118 = !DILocation(line: 86, column: 43, scope: !4094, inlinedAt: !4044)
!4119 = !DILocation(line: 86, column: 44, scope: !4094, inlinedAt: !4044, atomGroup: 16, atomRank: 1)
!4120 = !DILocation(line: 86, column: 79, scope: !4094, inlinedAt: !4044)
!4121 = !DILocation(line: 86, column: 80, scope: !4094, inlinedAt: !4044, atomGroup: 17, atomRank: 2)
!4122 = !DILocation(line: 86, column: 70, scope: !4094, inlinedAt: !4044)
!4123 = !DILocation(line: 86, column: 71, scope: !4094, inlinedAt: !4044, atomGroup: 17, atomRank: 1)
!4124 = !DILocation(line: 87, column: 18, scope: !4094, inlinedAt: !4044)
!4125 = !DILocation(line: 87, column: 18, scope: !4094, inlinedAt: !4044, atomGroup: 18, atomRank: 2)
!4126 = !DILocation(line: 87, column: 18, scope: !4094, inlinedAt: !4044, atomGroup: 18, atomRank: 1)
!4127 = !DILocation(line: 87, column: 37, scope: !4094, inlinedAt: !4044)
!4128 = !DILocation(line: 87, column: 38, scope: !4094, inlinedAt: !4044)
!4129 = !DILocation(line: 87, column: 38, scope: !4094, inlinedAt: !4044, atomGroup: 19, atomRank: 2)
!4130 = !DILocation(line: 87, column: 38, scope: !4094, inlinedAt: !4044, atomGroup: 19, atomRank: 1)
!4131 = !DILocation(line: 87, column: 57, scope: !4094, inlinedAt: !4044)
!4132 = !DILocation(line: 87, column: 58, scope: !4094, inlinedAt: !4044)
!4133 = !DILocation(line: 87, column: 58, scope: !4094, inlinedAt: !4044, atomGroup: 20, atomRank: 2)
!4134 = !DILocation(line: 87, column: 58, scope: !4094, inlinedAt: !4044, atomGroup: 20, atomRank: 1)
!4135 = !DILocation(line: 88, column: 17, scope: !4136, inlinedAt: !4044)
!4136 = distinct !DILexicalBlock(scope: !4094, file: !398, line: 88, column: 12)
!4137 = !DILocation(line: 88, column: 12, scope: !4136, inlinedAt: !4044)
!4138 = !DILocation(line: 88, column: 12, scope: !4136, inlinedAt: !4044, atomGroup: 21, atomRank: 2)
!4139 = !DILocation(line: 88, column: 12, scope: !4136, inlinedAt: !4044, atomGroup: 21, atomRank: 1)
!4140 = !DILocation(line: 88, column: 25, scope: !4136, inlinedAt: !4044)
!4141 = !DILocation(line: 88, column: 20, scope: !4136, inlinedAt: !4044, atomGroup: 22, atomRank: 2)
!4142 = !DILocation(line: 88, column: 20, scope: !4136, inlinedAt: !4044, atomGroup: 22, atomRank: 1)
!4143 = !DILocation(line: 88, column: 39, scope: !4136, inlinedAt: !4044)
!4144 = !DILocation(line: 88, column: 39, scope: !4136, inlinedAt: !4044, atomGroup: 23, atomRank: 2)
!4145 = !DILocation(line: 88, column: 39, scope: !4136, inlinedAt: !4044, atomGroup: 23, atomRank: 1)
!4146 = !DILocation(line: 88, column: 31, scope: !4136, inlinedAt: !4044)
!4147 = !DILocation(line: 90, column: 8, scope: !4033, inlinedAt: !4044)
!4148 = !DILocation(line: 90, column: 19, scope: !4033, inlinedAt: !4044)
!4149 = !DILocation(line: 90, column: 19, scope: !4033, inlinedAt: !4044, atomGroup: 24, atomRank: 1)
!4150 = !DILocation(line: 90, column: 24, scope: !4033, inlinedAt: !4044)
!4151 = !DILocation(line: 90, column: 38, scope: !4033, inlinedAt: !4044)
!4152 = !DILocation(line: 90, column: 38, scope: !4033, inlinedAt: !4044, atomGroup: 25, atomRank: 1)
!4153 = !DILocation(line: 93, column: 36, scope: !4033, inlinedAt: !4044)
!4154 = !DILocation(line: 93, column: 50, scope: !4033, inlinedAt: !4044)
!4155 = !DILocation(line: 93, column: 47, scope: !4033, inlinedAt: !4044)
!4156 = !DILocation(line: 93, column: 5, scope: !4033, inlinedAt: !4044)
!4157 = !DILocation(line: 94, column: 11, scope: !4042, inlinedAt: !4044)
!4158 = !DILocation(line: 94, column: 16, scope: !4042, inlinedAt: !4044)
!4159 = !DILocation(line: 94, column: 16, scope: !4042, inlinedAt: !4044, atomGroup: 26, atomRank: 2)
!4160 = !DILocation(line: 94, column: 16, scope: !4042, inlinedAt: !4044, atomGroup: 26, atomRank: 1)
!4161 = !DILocation(line: 94, column: 34, scope: !4041, inlinedAt: !4044)
!4162 = !DILocation(line: 94, column: 38, scope: !4041, inlinedAt: !4044, atomGroup: 28, atomRank: 2)
!4163 = !DILocation(line: 94, column: 40, scope: !4041, inlinedAt: !4044, atomGroup: 28, atomRank: 1)
!4164 = !DILocation(line: 0, scope: !4041, inlinedAt: !4044)
!4165 = !DILocation(line: 94, column: 74, scope: !4166, inlinedAt: !4044)
!4166 = distinct !DILexicalBlock(scope: !4041, file: !398, line: 94, column: 69)
!4167 = !DILocation(line: 94, column: 69, scope: !4166, inlinedAt: !4044)
!4168 = !DILocation(line: 94, column: 69, scope: !4166, inlinedAt: !4044, atomGroup: 30, atomRank: 2)
!4169 = !DILocation(line: 94, column: 69, scope: !4166, inlinedAt: !4044, atomGroup: 30, atomRank: 1)
!4170 = !DILocation(line: 94, column: 79, scope: !4166, inlinedAt: !4044, atomGroup: 31, atomRank: 2)
!4171 = !DILocation(line: 94, column: 79, scope: !4166, inlinedAt: !4044, atomGroup: 31, atomRank: 1)
!4172 = !DILocation(line: 94, column: 86, scope: !4166, inlinedAt: !4044)
!4173 = !DILocation(line: 95, column: 10, scope: !4042, inlinedAt: !4044)
!4174 = !DILocation(line: 1366, column: 37, scope: !4175)
!4175 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1366, column: 9)
!4176 = !DILocation(line: 1366, column: 9, scope: !4175)
!4177 = !DILocation(line: 1366, column: 9, scope: !4175, atomGroup: 6, atomRank: 2)
!4178 = !DILocation(line: 1366, column: 9, scope: !4175, atomGroup: 6, atomRank: 1)
!4179 = !DILocation(line: 1369, column: 14, scope: !4180)
!4180 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1369, column: 9)
!4181 = !DILocation(line: 1369, column: 19, scope: !4180)
!4182 = !DILocation(line: 1369, column: 24, scope: !4180, atomGroup: 8, atomRank: 2)
!4183 = !DILocation(line: 1369, column: 24, scope: !4180, atomGroup: 8, atomRank: 1)
!4184 = !DILocation(line: 1370, column: 36, scope: !4185)
!4185 = distinct !DILexicalBlock(scope: !4180, file: !3, line: 1369, column: 30)
!4186 = !DILocation(line: 1370, column: 43, scope: !4185)
!4187 = !DILocation(line: 1370, column: 9, scope: !4185)
!4188 = !DILocation(line: 1371, column: 5, scope: !4185)
!4189 = !DILocation(line: 1372, column: 28, scope: !4012)
!4190 = !DILocation(line: 1372, column: 36, scope: !4012)
!4191 = !DILocation(line: 1372, column: 33, scope: !4012)
!4192 = !DILocation(line: 1372, column: 5, scope: !4012)
!4193 = !DILocation(line: 1373, column: 14, scope: !4194)
!4194 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1373, column: 9)
!4195 = !DILocation(line: 1373, column: 20, scope: !4194)
!4196 = !DILocation(line: 1373, column: 20, scope: !4194, atomGroup: 9, atomRank: 2)
!4197 = !DILocation(line: 1373, column: 9, scope: !4194, atomGroup: 9, atomRank: 1)
!4198 = !DILocation(line: 1374, column: 35, scope: !4199)
!4199 = distinct !DILexicalBlock(scope: !4200, file: !3, line: 1374, column: 13)
!4200 = distinct !DILexicalBlock(scope: !4194, file: !3, line: 1373, column: 29)
!4201 = !DILocation(line: 1374, column: 13, scope: !4199)
!4202 = !DILocation(line: 1374, column: 13, scope: !4199, atomGroup: 10, atomRank: 2)
!4203 = !DILocation(line: 1374, column: 13, scope: !4199, atomGroup: 10, atomRank: 1)
!4204 = !DILocation(line: 1375, column: 31, scope: !4205)
!4205 = distinct !DILexicalBlock(scope: !4199, file: !3, line: 1374, column: 46)
!4206 = !DILocation(line: 1375, column: 27, scope: !4205)
!4207 = !DILocation(line: 1375, column: 40, scope: !4205)
!4208 = !DILocation(line: 1375, column: 36, scope: !4205)
!4209 = !DILocation(line: 1375, column: 51, scope: !4205)
!4210 = !DILocation(line: 1375, column: 13, scope: !4205)
!4211 = !DILocation(line: 1376, column: 20, scope: !4212)
!4212 = distinct !DILexicalBlock(scope: !4205, file: !3, line: 1376, column: 17)
!4213 = !DILocation(line: 1376, column: 26, scope: !4212)
!4214 = !DILocation(line: 1376, column: 26, scope: !4212, atomGroup: 11, atomRank: 2)
!4215 = !DILocation(line: 1376, column: 26, scope: !4212, atomGroup: 11, atomRank: 1)
!4216 = !DILocation(line: 1377, column: 44, scope: !4217)
!4217 = distinct !DILexicalBlock(scope: !4212, file: !3, line: 1376, column: 35)
!4218 = !DILocation(line: 1377, column: 17, scope: !4217)
!4219 = !DILocation(line: 1378, column: 17, scope: !4217)
!4220 = !DILocation(line: 1379, column: 17, scope: !4217)
!4221 = !DILocation(line: 1380, column: 13, scope: !4217)
!4222 = !DILocation(line: 1381, column: 19, scope: !4205)
!4223 = !DILocation(line: 1381, column: 25, scope: !4205, atomGroup: 12, atomRank: 1)
!4224 = !DILocation(line: 1382, column: 22, scope: !4205)
!4225 = !DILocation(line: 1382, column: 22, scope: !4205, atomGroup: 13, atomRank: 2)
!4226 = !DILocation(line: 1382, column: 22, scope: !4205, atomGroup: 13, atomRank: 1)
!4227 = !DILocation(line: 1383, column: 9, scope: !4205)
!4228 = !DILocation(line: 1383, column: 42, scope: !4229)
!4229 = distinct !DILexicalBlock(scope: !4199, file: !3, line: 1383, column: 20)
!4230 = !DILocation(line: 1383, column: 20, scope: !4229)
!4231 = !DILocation(line: 1383, column: 20, scope: !4229, atomGroup: 14, atomRank: 2)
!4232 = !DILocation(line: 1383, column: 20, scope: !4229, atomGroup: 14, atomRank: 1)
!4233 = !DILocation(line: 1388, column: 12, scope: !4024)
!4234 = !DILocation(line: 1384, column: 19, scope: !4235)
!4235 = distinct !DILexicalBlock(scope: !4229, file: !3, line: 1383, column: 53)
!4236 = !DILocation(line: 1384, column: 25, scope: !4235, atomGroup: 15, atomRank: 1)
!4237 = !DILocation(line: 1385, column: 22, scope: !4235)
!4238 = !DILocation(line: 1385, column: 22, scope: !4235, atomGroup: 16, atomRank: 2)
!4239 = !DILocation(line: 1385, column: 22, scope: !4235, atomGroup: 16, atomRank: 1)
!4240 = !DILocation(line: 1386, column: 9, scope: !4235)
!4241 = !DILocation(line: 1388, column: 18, scope: !4024)
!4242 = !DILocation(line: 1388, column: 18, scope: !4024, atomGroup: 17, atomRank: 2)
!4243 = !DILocation(line: 1388, column: 18, scope: !4024, atomGroup: 17, atomRank: 1)
!4244 = !DILocation(line: 1389, column: 23, scope: !4023)
!4245 = !DILocation(line: 1389, column: 23, scope: !4023, atomGroup: 18, atomRank: 3)
!4246 = !DILocation(line: 1389, column: 9, scope: !4023, atomGroup: 18, atomRank: 1)
!4247 = !DILocation(line: 1391, column: 28, scope: !4021)
!4248 = !DILocation(line: 1391, column: 28, scope: !4021, atomGroup: 19, atomRank: 2)
!4249 = !DILocation(line: 1391, column: 17, scope: !4021, atomGroup: 19, atomRank: 1)
!4250 = !DILocation(line: 1392, column: 55, scope: !4020)
!4251 = !DILocation(line: 1392, column: 29, scope: !4020, atomGroup: 20, atomRank: 2)
!4252 = !DILocation(line: 0, scope: !4020)
!4253 = !DILocation(line: 1394, column: 20, scope: !4020)
!4254 = !DILocation(line: 1394, column: 26, scope: !4020, atomGroup: 21, atomRank: 1)
!4255 = !DILocation(line: 1395, column: 35, scope: !4020)
!4256 = !DILocation(line: 1395, column: 50, scope: !4020)
!4257 = !DILocation(line: 1395, column: 66, scope: !4020)
!4258 = !DILocation(line: 1395, column: 41, scope: !4020, atomGroup: 22, atomRank: 2)
!4259 = !DILocation(line: 1395, column: 20, scope: !4020)
!4260 = !DILocation(line: 1395, column: 30, scope: !4020, atomGroup: 22, atomRank: 1)
!4261 = !DILocation(line: 1396, column: 47, scope: !4020)
!4262 = !DILocation(line: 1396, column: 56, scope: !4020)
!4263 = !DILocation(line: 1396, column: 38, scope: !4020, atomGroup: 23, atomRank: 2)
!4264 = !DILocation(line: 1396, column: 20, scope: !4020)
!4265 = !DILocation(line: 1396, column: 27, scope: !4020, atomGroup: 23, atomRank: 1)
!4266 = !DILocation(line: 1398, column: 20, scope: !4267)
!4267 = distinct !DILexicalBlock(scope: !4022, file: !3, line: 1398, column: 17)
!4268 = !DILocation(line: 1397, column: 13, scope: !4020)
!4269 = !DILocation(line: 1398, column: 26, scope: !4267)
!4270 = !DILocation(line: 1398, column: 26, scope: !4267, atomGroup: 24, atomRank: 2)
!4271 = !DILocation(line: 1398, column: 26, scope: !4267, atomGroup: 24, atomRank: 1)
!4272 = !DILocation(line: 1399, column: 44, scope: !4273)
!4273 = distinct !DILexicalBlock(scope: !4267, file: !3, line: 1398, column: 35)
!4274 = !DILocation(line: 1399, column: 17, scope: !4273)
!4275 = !DILocation(line: 1400, column: 30, scope: !4273)
!4276 = !DILocation(line: 1400, column: 26, scope: !4273)
!4277 = !DILocation(line: 1400, column: 39, scope: !4273)
!4278 = !DILocation(line: 1400, column: 35, scope: !4273)
!4279 = !DILocation(line: 1400, column: 17, scope: !4273)
!4280 = !DILocation(line: 1401, column: 17, scope: !4273)
!4281 = !DILocation(line: 1402, column: 13, scope: !4273)
!4282 = !DILocation(line: 1403, column: 39, scope: !4283)
!4283 = distinct !DILexicalBlock(scope: !4022, file: !3, line: 1403, column: 17)
!4284 = !DILocation(line: 1403, column: 17, scope: !4283)
!4285 = !DILocation(line: 1403, column: 17, scope: !4283, atomGroup: 25, atomRank: 2)
!4286 = !DILocation(line: 1403, column: 17, scope: !4283, atomGroup: 25, atomRank: 1)
!4287 = !DILocation(line: 1404, column: 26, scope: !4288)
!4288 = distinct !DILexicalBlock(scope: !4283, file: !3, line: 1403, column: 50)
!4289 = !DILocation(line: 1404, column: 26, scope: !4288, atomGroup: 26, atomRank: 2)
!4290 = !DILocation(line: 1404, column: 26, scope: !4288, atomGroup: 26, atomRank: 1)
!4291 = !DILocation(line: 1405, column: 31, scope: !4288)
!4292 = !DILocation(line: 1405, column: 27, scope: !4288)
!4293 = !DILocation(line: 1405, column: 43, scope: !4288)
!4294 = !DILocation(line: 1405, column: 39, scope: !4288)
!4295 = !DILocation(line: 1405, column: 17, scope: !4288)
!4296 = !DILocation(line: 1406, column: 31, scope: !4288)
!4297 = !DILocation(line: 1406, column: 27, scope: !4288)
!4298 = !DILocation(line: 1406, column: 17, scope: !4288)
!4299 = !DILocation(line: 1407, column: 44, scope: !4288)
!4300 = !DILocation(line: 1407, column: 61, scope: !4288)
!4301 = !DILocation(line: 1407, column: 57, scope: !4288)
!4302 = !DILocation(line: 1407, column: 17, scope: !4288)
!4303 = !DILocation(line: 1408, column: 44, scope: !4288)
!4304 = !DILocation(line: 1408, column: 40, scope: !4288)
!4305 = !DILocation(line: 1408, column: 64, scope: !4288)
!4306 = !DILocation(line: 1408, column: 17, scope: !4288)
!4307 = !DILocation(line: 1409, column: 32, scope: !4288)
!4308 = !DILocation(line: 1409, column: 28, scope: !4288)
!4309 = !DILocation(line: 1409, column: 49, scope: !4288)
!4310 = !DILocation(line: 1409, column: 17, scope: !4288)
!4311 = !DILocation(line: 1410, column: 24, scope: !4312)
!4312 = distinct !DILexicalBlock(scope: !4288, file: !3, line: 1410, column: 21)
!4313 = !DILocation(line: 1410, column: 30, scope: !4312)
!4314 = !DILocation(line: 1410, column: 30, scope: !4312, atomGroup: 27, atomRank: 2)
!4315 = !DILocation(line: 1410, column: 30, scope: !4312, atomGroup: 27, atomRank: 1)
!4316 = !DILocation(line: 1411, column: 28, scope: !4317)
!4317 = distinct !DILexicalBlock(scope: !4318, file: !3, line: 1411, column: 25)
!4318 = distinct !DILexicalBlock(scope: !4312, file: !3, line: 1410, column: 40)
!4319 = !DILocation(line: 1411, column: 34, scope: !4317, atomGroup: 28, atomRank: 2)
!4320 = !DILocation(line: 1411, column: 34, scope: !4317, atomGroup: 28, atomRank: 1)
!4321 = !DILocation(line: 1412, column: 41, scope: !4322)
!4322 = distinct !DILexicalBlock(scope: !4317, file: !3, line: 1411, column: 44)
!4323 = !DILocation(line: 1412, column: 46, scope: !4322)
!4324 = !DILocation(line: 1412, column: 63, scope: !4322)
!4325 = !DILocation(line: 1412, column: 79, scope: !4322)
!4326 = !DILocation(line: 1412, column: 52, scope: !4322, atomGroup: 29, atomRank: 2)
!4327 = !DILocation(line: 1412, column: 28, scope: !4322)
!4328 = !DILocation(line: 1412, column: 34, scope: !4322, atomGroup: 29, atomRank: 1)
!4329 = !DILocation(line: 1413, column: 21, scope: !4322)
!4330 = !DILocation(line: 1415, column: 29, scope: !4288, atomGroup: 30, atomRank: 1)
!4331 = !DILocation(line: 1416, column: 13, scope: !4288)
!4332 = !DILocation(line: 1420, column: 13, scope: !4022, atomGroup: 33, atomRank: 1)
!4333 = !DILocation(line: 1422, column: 27, scope: !4334)
!4334 = distinct !DILexicalBlock(scope: !4022, file: !3, line: 1422, column: 17)
!4335 = !DILocation(line: 1422, column: 27, scope: !4334, atomGroup: 34, atomRank: 2)
!4336 = !DILocation(line: 1422, column: 37, scope: !4334, atomGroup: 34, atomRank: 1)
!4337 = !DILocation(line: 1422, column: 43, scope: !4334)
!4338 = !DILocation(line: 1422, column: 49, scope: !4334, atomGroup: 35, atomRank: 2)
!4339 = !DILocation(line: 1422, column: 58, scope: !4334, atomGroup: 35, atomRank: 1)
!4340 = !DILocation(line: 1422, column: 64, scope: !4334)
!4341 = !DILocation(line: 1422, column: 79, scope: !4334)
!4342 = !DILocation(line: 1422, column: 74, scope: !4334, atomGroup: 36, atomRank: 2)
!4343 = !DILocation(line: 1422, column: 58, scope: !4334, atomGroup: 36, atomRank: 1)
!4344 = !DILocation(line: 1423, column: 30, scope: !4345, atomGroup: 37, atomRank: 2)
!4345 = distinct !DILexicalBlock(scope: !4334, file: !3, line: 1422, column: 86)
!4346 = !DILocation(line: 1423, column: 30, scope: !4345, atomGroup: 37, atomRank: 1)
!4347 = !DILocation(line: 1424, column: 34, scope: !4348, atomGroup: 38, atomRank: 2)
!4348 = distinct !DILexicalBlock(scope: !4345, file: !3, line: 1424, column: 21)
!4349 = !DILocation(line: 1424, column: 34, scope: !4348, atomGroup: 38, atomRank: 1)
!4350 = !DILocation(line: 1425, column: 34, scope: !4351, atomGroup: 39, atomRank: 1)
!4351 = distinct !DILexicalBlock(scope: !4348, file: !3, line: 1424, column: 46)
!4352 = !DILocation(line: 1426, column: 17, scope: !4351)
!4353 = !DILocation(line: 1428, column: 28, scope: !4354)
!4354 = distinct !DILexicalBlock(scope: !4022, file: !3, line: 1428, column: 17)
!4355 = !DILocation(line: 1428, column: 28, scope: !4354, atomGroup: 40, atomRank: 2)
!4356 = !DILocation(line: 1428, column: 17, scope: !4354, atomGroup: 40, atomRank: 1)
!4357 = !DILocation(line: 1429, column: 31, scope: !4358)
!4358 = distinct !DILexicalBlock(scope: !4354, file: !3, line: 1428, column: 37)
!4359 = !DILocation(line: 1429, column: 27, scope: !4358)
!4360 = !DILocation(line: 1429, column: 41, scope: !4358)
!4361 = !DILocation(line: 1429, column: 37, scope: !4358)
!4362 = !DILocation(line: 1429, column: 17, scope: !4358)
!4363 = !DILocation(line: 1430, column: 13, scope: !4358)
!4364 = !DILocation(line: 1431, column: 22, scope: !4365)
!4365 = distinct !DILexicalBlock(scope: !4022, file: !3, line: 1431, column: 17)
!4366 = !DILocation(line: 1431, column: 27, scope: !4365)
!4367 = !DILocation(line: 1431, column: 32, scope: !4365)
!4368 = !DILocation(line: 1431, column: 38, scope: !4365)
!4369 = !DILocation(line: 1431, column: 38, scope: !4365, atomGroup: 41, atomRank: 2)
!4370 = !DILocation(line: 1431, column: 17, scope: !4365, atomGroup: 41, atomRank: 1)
!4371 = !DILocation(line: 1432, column: 26, scope: !4372)
!4372 = distinct !DILexicalBlock(scope: !4373, file: !3, line: 1432, column: 21)
!4373 = distinct !DILexicalBlock(scope: !4365, file: !3, line: 1431, column: 44)
!4374 = !DILocation(line: 1432, column: 32, scope: !4372)
!4375 = !DILocation(line: 1432, column: 32, scope: !4372, atomGroup: 42, atomRank: 2)
!4376 = !DILocation(line: 1432, column: 21, scope: !4372, atomGroup: 42, atomRank: 1)
!4377 = !DILocation(line: 1433, column: 30, scope: !4378)
!4378 = distinct !DILexicalBlock(scope: !4379, file: !3, line: 1433, column: 25)
!4379 = distinct !DILexicalBlock(scope: !4372, file: !3, line: 1432, column: 41)
!4380 = !DILocation(line: 1433, column: 35, scope: !4378)
!4381 = !DILocation(line: 1433, column: 42, scope: !4378, atomGroup: 43, atomRank: 2)
!4382 = !DILocation(line: 1433, column: 42, scope: !4378, atomGroup: 43, atomRank: 1)
!4383 = !DILocation(line: 1434, column: 41, scope: !4384)
!4384 = distinct !DILexicalBlock(scope: !4378, file: !3, line: 1433, column: 52)
!4385 = !DILocation(line: 1434, column: 37, scope: !4384)
!4386 = !DILocation(line: 1434, column: 50, scope: !4384)
!4387 = !DILocation(line: 1434, column: 46, scope: !4384)
!4388 = !DILocation(line: 1434, column: 70, scope: !4384)
!4389 = !DILocation(line: 1434, column: 80, scope: !4384)
!4390 = !DILocation(line: 1434, column: 25, scope: !4384)
!4391 = !DILocation(line: 1435, column: 40, scope: !4384)
!4392 = !DILocation(line: 1435, column: 36, scope: !4384)
!4393 = !DILocation(line: 1435, column: 57, scope: !4384)
!4394 = !DILocation(line: 1435, column: 25, scope: !4384)
!4395 = !DILocation(line: 1436, column: 21, scope: !4384)
!4396 = !DILocation(line: 1437, column: 34, scope: !4379)
!4397 = !DILocation(line: 1437, column: 30, scope: !4379)
!4398 = !DILocation(line: 1437, column: 54, scope: !4379)
!4399 = !DILocation(line: 1437, column: 50, scope: !4379)
!4400 = !DILocation(line: 1437, column: 21, scope: !4379)
!4401 = !DILocation(line: 1438, column: 17, scope: !4379)
!4402 = !DILocation(line: 1439, column: 35, scope: !4403)
!4403 = distinct !DILexicalBlock(scope: !4372, file: !3, line: 1438, column: 24)
!4404 = !DILocation(line: 1439, column: 31, scope: !4403)
!4405 = !DILocation(line: 1439, column: 48, scope: !4403)
!4406 = !DILocation(line: 1439, column: 21, scope: !4403)
!4407 = !DILocation(line: 1442, column: 39, scope: !4408)
!4408 = distinct !DILexicalBlock(scope: !4022, file: !3, line: 1442, column: 17)
!4409 = !DILocation(line: 1442, column: 17, scope: !4408)
!4410 = !DILocation(line: 1442, column: 17, scope: !4408, atomGroup: 44, atomRank: 2)
!4411 = !DILocation(line: 1442, column: 17, scope: !4408, atomGroup: 44, atomRank: 1)
!4412 = !DILocation(line: 1443, column: 26, scope: !4413)
!4413 = distinct !DILexicalBlock(scope: !4408, file: !3, line: 1442, column: 50)
!4414 = !DILocation(line: 1443, column: 26, scope: !4413, atomGroup: 45, atomRank: 2)
!4415 = !DILocation(line: 1443, column: 26, scope: !4413, atomGroup: 45, atomRank: 1)
!4416 = !DILocation(line: 1444, column: 29, scope: !4413, atomGroup: 46, atomRank: 1)
!4417 = !DILocation(line: 1445, column: 13, scope: !4413)
!4418 = !DILocation(line: 1448, column: 22, scope: !4419)
!4419 = distinct !DILexicalBlock(scope: !4022, file: !3, line: 1448, column: 17)
!4420 = !DILocation(line: 1448, column: 27, scope: !4419)
!4421 = !DILocation(line: 1448, column: 33, scope: !4419)
!4422 = !DILocation(line: 1448, column: 33, scope: !4419, atomGroup: 48, atomRank: 2)
!4423 = !DILocation(line: 1448, column: 33, scope: !4419, atomGroup: 48, atomRank: 1)
!4424 = !DILocation(line: 1449, column: 30, scope: !4425)
!4425 = distinct !DILexicalBlock(scope: !4419, file: !3, line: 1448, column: 41)
!4426 = !DILocation(line: 1449, column: 26, scope: !4425)
!4427 = !DILocation(line: 1449, column: 50, scope: !4425)
!4428 = !DILocation(line: 1449, column: 46, scope: !4425)
!4429 = !DILocation(line: 1449, column: 17, scope: !4425)
!4430 = !DILocation(line: 1450, column: 13, scope: !4425)
!4431 = !DILocation(line: 1454, column: 31, scope: !4432)
!4432 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1454, column: 9)
!4433 = !DILocation(line: 1454, column: 9, scope: !4432)
!4434 = !DILocation(line: 1454, column: 9, scope: !4432, atomGroup: 50, atomRank: 2)
!4435 = !DILocation(line: 1454, column: 9, scope: !4432, atomGroup: 50, atomRank: 1)
!4436 = !DILocation(line: 1455, column: 18, scope: !4437)
!4437 = distinct !DILexicalBlock(scope: !4438, file: !3, line: 1455, column: 13)
!4438 = distinct !DILexicalBlock(scope: !4432, file: !3, line: 1454, column: 46)
!4439 = !DILocation(line: 1455, column: 13, scope: !4437, atomGroup: 51, atomRank: 1)
!4440 = !DILocation(line: 1458, column: 18, scope: !4438, atomGroup: 53, atomRank: 2)
!4441 = !DILocation(line: 1458, column: 18, scope: !4438, atomGroup: 53, atomRank: 1)
!4442 = !DILocation(line: 1459, column: 5, scope: !4438)
!4443 = !DILocation(line: 1461, column: 71, scope: !4444)
!4444 = distinct !DILexicalBlock(scope: !4445, file: !3, line: 1461, column: 49)
!4445 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1461, column: 5)
!4446 = !DILocation(line: 1461, column: 105, scope: !4444)
!4447 = !DILocation(line: 1461, column: 77, scope: !4444)
!4448 = !DILocation(line: 1461, column: 49, scope: !4444)
!4449 = !DILocation(line: 1461, column: 49, scope: !4444, atomGroup: 54, atomRank: 2)
!4450 = !DILocation(line: 1461, column: 49, scope: !4444, atomGroup: 54, atomRank: 1)
!4451 = !DILocation(line: 1461, column: 125, scope: !4444)
!4452 = !DILocation(line: 1461, column: 121, scope: !4444)
!4453 = !DILocation(line: 1461, column: 140, scope: !4444)
!4454 = !DILocation(line: 1461, column: 110, scope: !4444)
!4455 = !DILocation(line: 1462, column: 79, scope: !4456)
!4456 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1462, column: 5)
!4457 = !DILocation(line: 1462, column: 119, scope: !4456)
!4458 = !DILocation(line: 1462, column: 85, scope: !4456)
!4459 = !DILocation(line: 1462, column: 55, scope: !4456)
!4460 = !DILocation(line: 1464, column: 31, scope: !4012)
!4461 = !DILocation(line: 1464, column: 47, scope: !4012)
!4462 = !DILocation(line: 1464, column: 44, scope: !4012)
!4463 = !DILocation(line: 1464, column: 5, scope: !4012)
!4464 = !DILocation(line: 1465, column: 12, scope: !4465)
!4465 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1465, column: 9)
!4466 = !DILocation(line: 1465, column: 18, scope: !4465, atomGroup: 55, atomRank: 1)
!4467 = !DILocation(line: 1467, column: 37, scope: !4468)
!4468 = distinct !DILexicalBlock(scope: !4469, file: !3, line: 1466, column: 31)
!4469 = distinct !DILexicalBlock(scope: !4470, file: !3, line: 1466, column: 13)
!4470 = distinct !DILexicalBlock(scope: !4465, file: !3, line: 1465, column: 26)
!4471 = !DILocation(line: 1467, column: 34, scope: !4468)
!4472 = !DILocation(line: 1467, column: 45, scope: !4468)
!4473 = !DILocation(line: 1467, column: 42, scope: !4468)
!4474 = !DILocation(line: 1467, column: 13, scope: !4468)
!4475 = !DILocation(line: 1468, column: 24, scope: !4468)
!4476 = !DILocation(line: 1468, column: 58, scope: !4468)
!4477 = !DILocation(line: 1468, column: 63, scope: !4468)
!4478 = !DILocation(line: 1468, column: 51, scope: !4468, atomGroup: 57, atomRank: 2)
!4479 = !DILocation(line: 1468, column: 16, scope: !4468)
!4480 = !DILocation(line: 1468, column: 22, scope: !4468, atomGroup: 57, atomRank: 1)
!4481 = !DILocation(line: 1469, column: 28, scope: !4468)
!4482 = !DILocation(line: 1469, column: 24, scope: !4468)
!4483 = !DILocation(line: 1469, column: 13, scope: !4468)
!4484 = !DILocation(line: 1470, column: 9, scope: !4468)
!4485 = !DILocation(line: 1472, column: 14, scope: !4486)
!4486 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1472, column: 9)
!4487 = !DILocation(line: 1472, column: 19, scope: !4486)
!4488 = !DILocation(line: 1472, column: 25, scope: !4486)
!4489 = !DILocation(line: 1472, column: 25, scope: !4486, atomGroup: 58, atomRank: 2)
!4490 = !DILocation(line: 1472, column: 25, scope: !4486, atomGroup: 58, atomRank: 1)
!4491 = !DILocation(line: 1473, column: 9, scope: !4492)
!4492 = distinct !DILexicalBlock(scope: !4486, file: !3, line: 1472, column: 34)
!4493 = !DILocation(line: 1474, column: 5, scope: !4492)
!4494 = !DILocation(line: 1475, column: 9, scope: !4495, atomGroup: 59, atomRank: 1)
!4495 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1475, column: 9)
!4496 = !DILocation(line: 1476, column: 15, scope: !4497)
!4497 = distinct !DILexicalBlock(scope: !4495, file: !3, line: 1475, column: 18)
!4498 = !DILocation(line: 1476, column: 20, scope: !4497)
!4499 = !DILocation(line: 1476, column: 20, scope: !4497, atomGroup: 60, atomRank: 2)
!4500 = !DILocation(line: 1476, column: 20, scope: !4497, atomGroup: 60, atomRank: 1)
!4501 = !DILocation(line: 1477, column: 5, scope: !4497)
!4502 = !DILocation(line: 1478, column: 12, scope: !4503)
!4503 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1478, column: 9)
!4504 = !DILocation(line: 1478, column: 18, scope: !4503)
!4505 = !DILocation(line: 1478, column: 18, scope: !4503, atomGroup: 61, atomRank: 2)
!4506 = !DILocation(line: 1478, column: 18, scope: !4503, atomGroup: 61, atomRank: 1)
!4507 = !DILocation(line: 1481, column: 18, scope: !4508)
!4508 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 1481, column: 9)
!4509 = !DILocation(line: 1481, column: 18, scope: !4508, atomGroup: 63, atomRank: 2)
!4510 = !DILocation(line: 1481, column: 18, scope: !4508, atomGroup: 63, atomRank: 1)
!4511 = !DILocation(line: 1479, column: 12, scope: !4512)
!4512 = distinct !DILexicalBlock(scope: !4503, file: !3, line: 1478, column: 23)
!4513 = !DILocation(line: 1479, column: 18, scope: !4512)
!4514 = !DILocation(line: 1479, column: 18, scope: !4512, atomGroup: 62, atomRank: 2)
!4515 = !DILocation(line: 1479, column: 18, scope: !4512, atomGroup: 62, atomRank: 1)
!4516 = !DILocation(line: 1481, column: 18, scope: !4508, atomGroup: 308, atomRank: 2)
!4517 = !DILocation(line: 1481, column: 18, scope: !4508, atomGroup: 308, atomRank: 1)
!4518 = !DILocation(line: 1482, column: 9, scope: !4519)
!4519 = distinct !DILexicalBlock(scope: !4508, file: !3, line: 1481, column: 23)
!4520 = !DILocation(line: 1483, column: 5, scope: !4519)
!4521 = !DILocation(line: 1484, column: 22, scope: !4522)
!4522 = distinct !DILexicalBlock(scope: !4523, file: !3, line: 1484, column: 13)
!4523 = distinct !DILexicalBlock(scope: !4524, file: !3, line: 1483, column: 30)
!4524 = distinct !DILexicalBlock(scope: !4508, file: !3, line: 1483, column: 16)
!4525 = !DILocation(line: 1484, column: 22, scope: !4522, atomGroup: 65, atomRank: 2)
!4526 = !DILocation(line: 1484, column: 22, scope: !4522, atomGroup: 65, atomRank: 1)
!4527 = !DILocation(line: 1485, column: 22, scope: !4528, atomGroup: 66, atomRank: 2)
!4528 = distinct !DILexicalBlock(scope: !4522, file: !3, line: 1484, column: 27)
!4529 = !DILocation(line: 1485, column: 22, scope: !4528, atomGroup: 66, atomRank: 1)
!4530 = !DILocation(line: 1486, column: 9, scope: !4528)
!4531 = !DILocation(line: 1486, column: 35, scope: !4532)
!4532 = distinct !DILexicalBlock(scope: !4522, file: !3, line: 1486, column: 20)
!4533 = !DILocation(line: 1486, column: 29, scope: !4532, atomGroup: 67, atomRank: 2)
!4534 = !DILocation(line: 1486, column: 29, scope: !4532, atomGroup: 67, atomRank: 1)
!4535 = !DILocation(line: 1487, column: 22, scope: !4536, atomGroup: 68, atomRank: 2)
!4536 = distinct !DILexicalBlock(scope: !4532, file: !3, line: 1486, column: 41)
!4537 = !DILocation(line: 1487, column: 22, scope: !4536, atomGroup: 68, atomRank: 1)
!4538 = !DILocation(line: 1488, column: 9, scope: !4536)
!4539 = !DILocation(line: 1489, column: 21, scope: !4540)
!4540 = distinct !DILexicalBlock(scope: !4524, file: !3, line: 1489, column: 16)
!4541 = !DILocation(line: 1489, column: 26, scope: !4540)
!4542 = !DILocation(line: 1489, column: 32, scope: !4540)
!4543 = !DILocation(line: 1489, column: 32, scope: !4540, atomGroup: 69, atomRank: 2)
!4544 = !DILocation(line: 1489, column: 32, scope: !4540, atomGroup: 69, atomRank: 1)
!4545 = !DILocation(line: 1491, column: 41, scope: !4546)
!4546 = distinct !DILexicalBlock(scope: !4547, file: !3, line: 1490, column: 30)
!4547 = distinct !DILexicalBlock(scope: !4548, file: !3, line: 1490, column: 13)
!4548 = distinct !DILexicalBlock(scope: !4540, file: !3, line: 1489, column: 37)
!4549 = !DILocation(line: 1491, column: 38, scope: !4546)
!4550 = !DILocation(line: 1491, column: 49, scope: !4546)
!4551 = !DILocation(line: 1491, column: 46, scope: !4546)
!4552 = !DILocation(line: 1491, column: 13, scope: !4546)
!4553 = !DILocation(line: 1492, column: 13, scope: !4546)
!4554 = !DILocation(line: 1493, column: 9, scope: !4546)
!4555 = !DILocation(line: 1495, column: 1, scope: !4012)
!4556 = !DILocation(line: 1495, column: 1, scope: !4012, atomGroup: 71, atomRank: 1)
!4557 = !DISubprogram(name: "BtlCharApi_GetUnkE44", scope: !3, file: !3, line: 93, type: !3921, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4558 = !DISubprogram(name: "Port_StorySkyAim", scope: !3, file: !3, line: 1461, type: !4559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4559 = !DISubroutineType(types: !4560)
!4560 = !{!6, !6, !4561}
!4561 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!4562 = !DISubprogram(name: "Port_StoryBeamHead", scope: !3, file: !3, line: 1462, type: !4563, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4563 = !DISubroutineType(types: !4564)
!4564 = !{null, !6, !4565}
!4565 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 64)
!4566 = !DISubprogram(name: "EftEmit_UpdateWidth2", scope: !3, file: !3, line: 96, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4567 = distinct !DISubprogram(name: "EftBlast_PostUpdate", scope: !3, file: !3, line: 1498, type: !517, scopeLine: 1498, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4568, keyInstructions: true)
!4568 = !{!4569, !4570, !4571, !4572}
!4569 = !DILocalVariable(name: "task", arg: 1, scope: !4567, file: !3, line: 1498, type: !9)
!4570 = !DILocalVariable(name: "d", scope: !4567, file: !3, line: 1499, type: !131)
!4571 = !DILocalVariable(name: "w", scope: !4567, file: !3, line: 1500, type: !357)
!4572 = !DILocalVariable(name: "src", scope: !4567, file: !3, line: 1501, type: !143)
!4573 = distinct !DIAssignID()
!4574 = !DILocation(line: 0, scope: !4567)
!4575 = !DILocation(line: 1499, column: 5, scope: !4567)
!4576 = !DILocation(line: 1500, column: 41, scope: !4567)
!4577 = !DILocation(line: 1500, column: 41, scope: !4567, atomGroup: 1, atomRank: 2)
!4578 = !DILocation(line: 1501, column: 39, scope: !4567)
!4579 = !DILocation(line: 1501, column: 39, scope: !4567, atomGroup: 2, atomRank: 2)
!4580 = !DILocalVariable(name: "task", arg: 1, scope: !4581, file: !398, line: 98, type: !9)
!4581 = distinct !DISubprogram(name: "big_beam_post", scope: !398, file: !398, line: 98, type: !4034, scopeLine: 98, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4582, keyInstructions: true)
!4582 = !{!4580, !4583, !4584}
!4583 = !DILocalVariable(name: "b", scope: !4581, file: !398, line: 99, type: !3350)
!4584 = !DILocalVariable(name: "w", scope: !4581, file: !398, line: 99, type: !3353)
!4585 = !DILocation(line: 0, scope: !4581, inlinedAt: !4586)
!4586 = distinct !DILocation(line: 1503, column: 8, scope: !4587)
!4587 = distinct !DILexicalBlock(scope: !4567, file: !3, line: 1503, column: 8)
!4588 = !DILocation(line: 0, scope: !3356, inlinedAt: !4589)
!4589 = distinct !DILocation(line: 99, column: 20, scope: !4581, inlinedAt: !4586)
!4590 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !4589, atomGroup: 211, atomRank: 1)
!4591 = !DILocation(line: 19, column: 31, scope: !3365, inlinedAt: !4589)
!4592 = !DILocation(line: 19, column: 43, scope: !3365, inlinedAt: !4589)
!4593 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4589, atomGroup: 567, atomRank: 2)
!4594 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4589, atomGroup: 567, atomRank: 1)
!4595 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4589, atomGroup: 571, atomRank: 2)
!4596 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4589, atomGroup: 571, atomRank: 1)
!4597 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4589, atomGroup: 575, atomRank: 2)
!4598 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4589, atomGroup: 575, atomRank: 1)
!4599 = !DILocation(line: 19, column: 25, scope: !3366, inlinedAt: !4589, atomGroup: 576, atomRank: 2)
!4600 = !DILocation(line: 19, column: 20, scope: !3366, inlinedAt: !4589, atomGroup: 577, atomRank: 1)
!4601 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !4589, atomGroup: 578, atomRank: 1)
!4602 = distinct !{!4602, !4603, !4604}
!4603 = !DILocation(line: 19, column: 11, scope: !3356, inlinedAt: !4589)
!4604 = !DILocation(line: 19, column: 77, scope: !3356, inlinedAt: !4589)
!4605 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4589, atomGroup: 4, atomRank: 2)
!4606 = !DILocation(line: 19, column: 47, scope: !3365, inlinedAt: !4589, atomGroup: 4, atomRank: 1)
!4607 = !DILocation(line: 99, column: 52, scope: !4581, inlinedAt: !4586, atomGroup: 2, atomRank: 2)
!4608 = !DILocation(line: 100, column: 16, scope: !4609, inlinedAt: !4586)
!4609 = distinct !DILexicalBlock(scope: !4581, file: !398, line: 100, column: 8)
!4610 = !DILocation(line: 100, column: 13, scope: !4609, inlinedAt: !4586, atomGroup: 4, atomRank: 2)
!4611 = !DILocation(line: 100, column: 10, scope: !4609, inlinedAt: !4586, atomGroup: 4, atomRank: 1)
!4612 = !DILocation(line: 101, column: 35, scope: !4613, inlinedAt: !4586)
!4613 = distinct !DILexicalBlock(scope: !4581, file: !398, line: 101, column: 8)
!4614 = !DILocation(line: 101, column: 40, scope: !4613, inlinedAt: !4586)
!4615 = !DILocation(line: 101, column: 9, scope: !4613, inlinedAt: !4586)
!4616 = !DILocation(line: 101, column: 9, scope: !4613, inlinedAt: !4586, atomGroup: 6, atomRank: 2)
!4617 = !DILocation(line: 101, column: 8, scope: !4613, inlinedAt: !4586, atomGroup: 6, atomRank: 1)
!4618 = !DILocation(line: 102, column: 32, scope: !4619, inlinedAt: !4586)
!4619 = distinct !DILexicalBlock(scope: !4613, file: !398, line: 101, column: 47)
!4620 = !DILocation(line: 102, column: 29, scope: !4619, inlinedAt: !4586)
!4621 = !DILocation(line: 102, column: 39, scope: !4619, inlinedAt: !4586)
!4622 = !DILocation(line: 102, column: 9, scope: !4619, inlinedAt: !4586)
!4623 = !DILocation(line: 103, column: 19, scope: !4624, inlinedAt: !4586)
!4624 = distinct !DILexicalBlock(scope: !4619, file: !398, line: 103, column: 12)
!4625 = !DILocation(line: 103, column: 23, scope: !4624, inlinedAt: !4586)
!4626 = !DILocation(line: 103, column: 23, scope: !4624, inlinedAt: !4586, atomGroup: 7, atomRank: 2)
!4627 = !DILocation(line: 103, column: 26, scope: !4624, inlinedAt: !4586, atomGroup: 7, atomRank: 1)
!4628 = !DILocation(line: 103, column: 35, scope: !4624, inlinedAt: !4586)
!4629 = !DILocation(line: 103, column: 38, scope: !4624, inlinedAt: !4586)
!4630 = !DILocation(line: 103, column: 38, scope: !4624, inlinedAt: !4586, atomGroup: 8, atomRank: 2)
!4631 = !DILocation(line: 103, column: 26, scope: !4624, inlinedAt: !4586, atomGroup: 8, atomRank: 1)
!4632 = !DILocation(line: 103, column: 50, scope: !4624, inlinedAt: !4586)
!4633 = !DILocation(line: 103, column: 50, scope: !4624, inlinedAt: !4586, atomGroup: 9, atomRank: 2)
!4634 = !DILocation(line: 103, column: 50, scope: !4624, inlinedAt: !4586, atomGroup: 9, atomRank: 1)
!4635 = !DILocation(line: 103, column: 42, scope: !4624, inlinedAt: !4586)
!4636 = !DILocation(line: 1506, column: 37, scope: !4637)
!4637 = distinct !DILexicalBlock(scope: !4567, file: !3, line: 1506, column: 9)
!4638 = !DILocation(line: 1506, column: 9, scope: !4637)
!4639 = !DILocation(line: 1506, column: 9, scope: !4637, atomGroup: 5, atomRank: 2)
!4640 = !DILocation(line: 1506, column: 9, scope: !4637, atomGroup: 5, atomRank: 1)
!4641 = !DILocation(line: 1509, column: 28, scope: !4567)
!4642 = !DILocation(line: 1509, column: 25, scope: !4567)
!4643 = !DILocation(line: 1509, column: 36, scope: !4567)
!4644 = !DILocation(line: 1509, column: 33, scope: !4567)
!4645 = !DILocation(line: 1509, column: 5, scope: !4567)
!4646 = !DILocation(line: 1510, column: 15, scope: !4647)
!4647 = distinct !DILexicalBlock(scope: !4567, file: !3, line: 1510, column: 9)
!4648 = !DILocation(line: 1510, column: 20, scope: !4647)
!4649 = !DILocation(line: 1510, column: 20, scope: !4647, atomGroup: 7, atomRank: 2)
!4650 = !DILocation(line: 1510, column: 20, scope: !4647, atomGroup: 7, atomRank: 1)
!4651 = !DILocation(line: 1511, column: 30, scope: !4652)
!4652 = distinct !DILexicalBlock(scope: !4647, file: !3, line: 1510, column: 25)
!4653 = !DILocation(line: 1511, column: 27, scope: !4652)
!4654 = !DILocation(line: 1511, column: 9, scope: !4652)
!4655 = !DILocation(line: 1512, column: 18, scope: !4656)
!4656 = distinct !DILexicalBlock(scope: !4652, file: !3, line: 1512, column: 13)
!4657 = !DILocation(line: 1512, column: 23, scope: !4656)
!4658 = !DILocation(line: 1512, column: 29, scope: !4656)
!4659 = !DILocation(line: 1512, column: 29, scope: !4656, atomGroup: 8, atomRank: 2)
!4660 = !DILocation(line: 1515, column: 18, scope: !4652)
!4661 = !DILocation(line: 1512, column: 29, scope: !4656, atomGroup: 8, atomRank: 1)
!4662 = !DILocation(line: 1515, column: 18, scope: !4652, atomGroup: 10, atomRank: 2)
!4663 = !DILocation(line: 1516, column: 5, scope: !4652)
!4664 = !DILocation(line: 1516, column: 27, scope: !4665)
!4665 = distinct !DILexicalBlock(scope: !4647, file: !3, line: 1516, column: 16)
!4666 = !DILocation(line: 1516, column: 27, scope: !4665, atomGroup: 11, atomRank: 2)
!4667 = !DILocation(line: 1516, column: 27, scope: !4665, atomGroup: 11, atomRank: 1)
!4668 = !DILocation(line: 1517, column: 18, scope: !4669)
!4669 = distinct !DILexicalBlock(scope: !4665, file: !3, line: 1516, column: 32)
!4670 = !DILocation(line: 1517, column: 18, scope: !4669, atomGroup: 12, atomRank: 2)
!4671 = !DILocation(line: 1518, column: 5, scope: !4669)
!4672 = !DILocation(line: 0, scope: !4647)
!4673 = !DILocation(line: 1519, column: 21, scope: !4674)
!4674 = distinct !DILexicalBlock(scope: !4567, file: !3, line: 1519, column: 9)
!4675 = !DILocation(line: 1519, column: 25, scope: !4674)
!4676 = !DILocation(line: 1519, column: 9, scope: !4674, atomGroup: 13, atomRank: 2)
!4677 = !DILocation(line: 1519, column: 9, scope: !4674, atomGroup: 13, atomRank: 1)
!4678 = !DILocation(line: 1520, column: 29, scope: !4679)
!4679 = distinct !DILexicalBlock(scope: !4674, file: !3, line: 1519, column: 31)
!4680 = !DILocation(line: 1520, column: 38, scope: !4679)
!4681 = !DILocation(line: 1520, column: 34, scope: !4679)
!4682 = !DILocation(line: 1520, column: 9, scope: !4679)
!4683 = !DILocation(line: 1521, column: 9, scope: !4679)
!4684 = !DILocation(line: 1522, column: 22, scope: !4679)
!4685 = !DILocation(line: 1522, column: 18, scope: !4679)
!4686 = !DILocation(line: 1522, column: 9, scope: !4679)
!4687 = !DILocation(line: 1523, column: 18, scope: !4688)
!4688 = distinct !DILexicalBlock(scope: !4679, file: !3, line: 1523, column: 13)
!4689 = !DILocation(line: 1523, column: 24, scope: !4688)
!4690 = !DILocation(line: 1523, column: 24, scope: !4688, atomGroup: 14, atomRank: 2)
!4691 = !DILocation(line: 1523, column: 13, scope: !4688, atomGroup: 14, atomRank: 1)
!4692 = !DILocation(line: 1524, column: 22, scope: !4693, atomGroup: 15, atomRank: 2)
!4693 = distinct !DILexicalBlock(scope: !4688, file: !3, line: 1523, column: 33)
!4694 = !DILocation(line: 1525, column: 9, scope: !4693)
!4695 = !DILocation(line: 1527, column: 18, scope: !4696)
!4696 = distinct !DILexicalBlock(scope: !4674, file: !3, line: 1526, column: 12)
!4697 = !DILocation(line: 1527, column: 18, scope: !4696, atomGroup: 16, atomRank: 2)
!4698 = !DILocation(line: 0, scope: !4674)
!4699 = !DILocation(line: 1529, column: 15, scope: !4700)
!4700 = distinct !DILexicalBlock(scope: !4567, file: !3, line: 1529, column: 9)
!4701 = !DILocation(line: 1529, column: 19, scope: !4700)
!4702 = !DILocation(line: 1529, column: 19, scope: !4700, atomGroup: 17, atomRank: 2)
!4703 = !DILocation(line: 1529, column: 19, scope: !4700, atomGroup: 17, atomRank: 1)
!4704 = !DILocation(line: 1530, column: 18, scope: !4705, atomGroup: 18, atomRank: 2)
!4705 = distinct !DILexicalBlock(scope: !4700, file: !3, line: 1529, column: 24)
!4706 = !DILocation(line: 1530, column: 18, scope: !4705, atomGroup: 18, atomRank: 1)
!4707 = !DILocation(line: 1531, column: 5, scope: !4705)
!4708 = !DILocation(line: 1532, column: 1, scope: !4567)
!4709 = !DILocation(line: 1532, column: 1, scope: !4567, atomGroup: 19, atomRank: 1)
!4710 = distinct !DISubprogram(name: "EftBlast_Reset", scope: !3, file: !3, line: 1535, type: !517, scopeLine: 1535, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4711, keyInstructions: true)
!4711 = !{!4712, !4713}
!4712 = !DILocalVariable(name: "task", arg: 1, scope: !4710, file: !3, line: 1535, type: !9)
!4713 = !DILocalVariable(name: "w", scope: !4710, file: !3, line: 1536, type: !357)
!4714 = !DILocation(line: 0, scope: !4710)
!4715 = !DILocation(line: 1536, column: 41, scope: !4710)
!4716 = !DILocation(line: 1536, column: 41, scope: !4710, atomGroup: 1, atomRank: 2)
!4717 = !DILocation(line: 1538, column: 14, scope: !4718)
!4718 = distinct !DILexicalBlock(scope: !4710, file: !3, line: 1538, column: 9)
!4719 = !DILocation(line: 1538, column: 20, scope: !4718)
!4720 = !DILocation(line: 1538, column: 20, scope: !4718, atomGroup: 2, atomRank: 2)
!4721 = !DILocation(line: 1538, column: 9, scope: !4718, atomGroup: 2, atomRank: 1)
!4722 = !DILocation(line: 1539, column: 18, scope: !4723, atomGroup: 3, atomRank: 2)
!4723 = distinct !DILexicalBlock(scope: !4718, file: !3, line: 1538, column: 29)
!4724 = !DILocation(line: 1539, column: 18, scope: !4723, atomGroup: 3, atomRank: 1)
!4725 = !DILocation(line: 1540, column: 28, scope: !4723)
!4726 = !DILocation(line: 1540, column: 25, scope: !4723)
!4727 = !DILocation(line: 1540, column: 36, scope: !4723)
!4728 = !DILocation(line: 1540, column: 33, scope: !4723)
!4729 = !DILocation(line: 1540, column: 9, scope: !4723)
!4730 = !DILocation(line: 1541, column: 5, scope: !4723)
!4731 = !DILocation(line: 1542, column: 5, scope: !4710)
!4732 = !DILocation(line: 1543, column: 1, scope: !4710, atomGroup: 4, atomRank: 1)
!4733 = distinct !DISubprogram(name: "EftBlast_Draw", scope: !3, file: !3, line: 1546, type: !517, scopeLine: 1546, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4734, keyInstructions: true)
!4734 = !{!4735}
!4735 = !DILocalVariable(name: "task", arg: 1, scope: !4733, file: !3, line: 1546, type: !9)
!4736 = !DILocation(line: 0, scope: !4733)
!4737 = !DILocation(line: 1547, column: 1, scope: !4733, atomGroup: 1, atomRank: 1)
!4738 = distinct !DISubprogram(name: "EftBlastMgr_Init", scope: !3, file: !3, line: 1550, type: !566, scopeLine: 1550, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4739, keyInstructions: true)
!4739 = !{!4740, !4741, !4742}
!4740 = !DILocalVariable(name: "task", arg: 1, scope: !4738, file: !3, line: 1550, type: !9)
!4741 = !DILocalVariable(name: "src", arg: 2, scope: !4738, file: !3, line: 1550, type: !242)
!4742 = !DILocalVariable(name: "m", scope: !4738, file: !3, line: 1551, type: !246)
!4743 = !DILocation(line: 0, scope: !4738)
!4744 = !DILocation(line: 1551, column: 44, scope: !4738)
!4745 = !DILocation(line: 1551, column: 44, scope: !4738, atomGroup: 1, atomRank: 2)
!4746 = !DILocation(line: 1553, column: 5, scope: !4738)
!4747 = !DILocation(line: 1554, column: 12, scope: !4738)
!4748 = !DILocation(line: 1554, column: 5, scope: !4738)
!4749 = !DILocation(line: 1555, column: 30, scope: !4738)
!4750 = !DILocation(line: 1555, column: 26, scope: !4738)
!4751 = !DILocation(line: 1555, column: 43, scope: !4738)
!4752 = !DILocation(line: 1555, column: 38, scope: !4738)
!4753 = !DILocation(line: 1555, column: 5, scope: !4738)
!4754 = !DILocation(line: 1556, column: 5, scope: !4738)
!4755 = !DILocation(line: 1557, column: 1, scope: !4738, atomGroup: 2, atomRank: 1)
!4756 = distinct !DISubprogram(name: "EftBlastMgr_Term", scope: !3, file: !3, line: 1560, type: !517, scopeLine: 1560, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4757, keyInstructions: true)
!4757 = !{!4758}
!4758 = !DILocalVariable(name: "task", arg: 1, scope: !4756, file: !3, line: 1560, type: !9)
!4759 = !DILocation(line: 0, scope: !4756)
!4760 = !DILocation(line: 1561, column: 60, scope: !4756)
!4761 = !DILocation(line: 1561, column: 67, scope: !4756)
!4762 = !DILocation(line: 1561, column: 21, scope: !4756)
!4763 = !DILocation(line: 1561, column: 5, scope: !4756)
!4764 = !DILocation(line: 1562, column: 1, scope: !4756, atomGroup: 1, atomRank: 1)
!4765 = distinct !DISubprogram(name: "EftBlastMgr_Update", scope: !3, file: !3, line: 1565, type: !517, scopeLine: 1565, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4766, keyInstructions: true)
!4766 = !{!4767}
!4767 = !DILocalVariable(name: "task", arg: 1, scope: !4765, file: !3, line: 1565, type: !9)
!4768 = !DILocation(line: 0, scope: !4765)
!4769 = !DILocation(line: 1566, column: 63, scope: !4765)
!4770 = !DILocation(line: 1566, column: 70, scope: !4765)
!4771 = !DILocation(line: 1566, column: 24, scope: !4765)
!4772 = !DILocation(line: 1566, column: 5, scope: !4765)
!4773 = !DILocation(line: 1567, column: 1, scope: !4765, atomGroup: 1, atomRank: 1)
!4774 = distinct !DISubprogram(name: "EftBlastMgr_Reset", scope: !3, file: !3, line: 1570, type: !517, scopeLine: 1570, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4775, keyInstructions: true)
!4775 = !{!4776}
!4776 = !DILocalVariable(name: "task", arg: 1, scope: !4774, file: !3, line: 1570, type: !9)
!4777 = !DILocation(line: 0, scope: !4774)
!4778 = !DILocation(line: 1571, column: 1, scope: !4774, atomGroup: 1, atomRank: 1)
!4779 = distinct !DISubprogram(name: "EftShotTech_InitModel", scope: !3, file: !3, line: 1576, type: !517, scopeLine: 1576, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4780, keyInstructions: true)
!4780 = !{!4781, !4782, !4783, !4784, !4785}
!4781 = !DILocalVariable(name: "task", arg: 1, scope: !4779, file: !3, line: 1576, type: !9)
!4782 = !DILocalVariable(name: "parent", scope: !4779, file: !3, line: 1577, type: !706)
!4783 = !DILocalVariable(name: "mgr", scope: !4779, file: !3, line: 1578, type: !258)
!4784 = !DILocalVariable(name: "w", scope: !4779, file: !3, line: 1579, type: !253)
!4785 = !DILocalVariable(name: "model", scope: !4779, file: !3, line: 1580, type: !4786)
!4786 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !313, size: 32)
!4787 = !DILocation(line: 0, scope: !4779)
!4788 = !DILocation(line: 1577, column: 40, scope: !4779, atomGroup: 1, atomRank: 3)
!4789 = !DILocation(line: 1577, column: 40, scope: !4779, atomGroup: 1, atomRank: 2)
!4790 = !DILocation(line: 1578, column: 48, scope: !4779)
!4791 = !DILocation(line: 1578, column: 48, scope: !4779, atomGroup: 2, atomRank: 2)
!4792 = !DILocation(line: 1579, column: 45, scope: !4779)
!4793 = !DILocation(line: 1579, column: 45, scope: !4779, atomGroup: 3, atomRank: 2)
!4794 = !DILocation(line: 1580, column: 48, scope: !4779, atomGroup: 4, atomRank: 2)
!4795 = !DILocation(line: 1582, column: 24, scope: !4779)
!4796 = !DILocation(line: 1582, column: 24, scope: !4779, atomGroup: 5, atomRank: 2)
!4797 = !DILocation(line: 1582, column: 17, scope: !4779, atomGroup: 5, atomRank: 1)
!4798 = !DILocation(line: 1583, column: 43, scope: !4779)
!4799 = !DILocation(line: 1583, column: 34, scope: !4779)
!4800 = !DILocation(line: 1583, column: 48, scope: !4779)
!4801 = !DILocation(line: 1583, column: 20, scope: !4779, atomGroup: 6, atomRank: 3)
!4802 = !DILocation(line: 1583, column: 20, scope: !4779, atomGroup: 6, atomRank: 2)
!4803 = !DILocation(line: 1583, column: 12, scope: !4779)
!4804 = !DILocation(line: 1583, column: 18, scope: !4779, atomGroup: 6, atomRank: 1)
!4805 = !DILocation(line: 1584, column: 12, scope: !4779)
!4806 = !DILocation(line: 1584, column: 18, scope: !4779, atomGroup: 7, atomRank: 1)
!4807 = !DILocation(line: 1585, column: 23, scope: !4779)
!4808 = !DILocation(line: 1585, column: 5, scope: !4779)
!4809 = !DILocation(line: 1586, column: 23, scope: !4779)
!4810 = !DILocation(line: 1586, column: 16, scope: !4779)
!4811 = !DILocation(line: 1586, column: 5, scope: !4779)
!4812 = !DILocation(line: 1587, column: 1, scope: !4779, atomGroup: 8, atomRank: 1)
!4813 = !DISubprogram(name: "EftObj_Nop", scope: !3, file: !3, line: 102, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4814 = distinct !DISubprogram(name: "EftShotTech_SetModelPose", scope: !3, file: !3, line: 1590, type: !4815, scopeLine: 1590, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4817, keyInstructions: true)
!4815 = !DISubroutineType(types: !4816)
!4816 = !{null, !9, !558, !558}
!4817 = !{!4818, !4819, !4820, !4821, !4822, !4823}
!4818 = !DILocalVariable(name: "task", arg: 1, scope: !4814, file: !3, line: 1590, type: !9)
!4819 = !DILocalVariable(name: "pos", arg: 2, scope: !4814, file: !3, line: 1590, type: !558)
!4820 = !DILocalVariable(name: "angles", arg: 3, scope: !4814, file: !3, line: 1590, type: !558)
!4821 = !DILocalVariable(name: "m", scope: !4814, file: !3, line: 1591, type: !715)
!4822 = !DILocalVariable(name: "w", scope: !4814, file: !3, line: 1592, type: !253)
!4823 = !DILocalVariable(name: "model", scope: !4814, file: !3, line: 1593, type: !4786)
!4824 = distinct !DIAssignID()
!4825 = !DILocation(line: 0, scope: !4814)
!4826 = !DILocation(line: 1591, column: 5, scope: !4814)
!4827 = !DILocation(line: 1592, column: 45, scope: !4814)
!4828 = !DILocation(line: 1592, column: 45, scope: !4814, atomGroup: 1, atomRank: 2)
!4829 = !DILocation(line: 1595, column: 5, scope: !4814)
!4830 = !DILocation(line: 1596, column: 37, scope: !4814)
!4831 = !DILocation(line: 1596, column: 5, scope: !4814)
!4832 = !DILocation(line: 1598, column: 5, scope: !4814)
!4833 = !DILocation(line: 1599, column: 5, scope: !4814)
!4834 = !DILocation(line: 1600, column: 26, scope: !4814)
!4835 = !DILocation(line: 1600, column: 19, scope: !4814)
!4836 = !DILocation(line: 1600, column: 5, scope: !4814)
!4837 = !DILocation(line: 1601, column: 30, scope: !4814)
!4838 = !DILocation(line: 1601, column: 23, scope: !4814)
!4839 = !DILocation(line: 1601, column: 5, scope: !4814)
!4840 = !DILocation(line: 1602, column: 1, scope: !4814)
!4841 = !DILocation(line: 1602, column: 1, scope: !4814, atomGroup: 3, atomRank: 1)
!4842 = !DISubprogram(name: "Mtx_RotateZXY", scope: !3, file: !3, line: 76, type: !2065, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4843 = distinct !DISubprogram(name: "EftShotTech_FreeModel", scope: !3, file: !3, line: 1605, type: !517, scopeLine: 1605, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4844, keyInstructions: true)
!4844 = !{!4845}
!4845 = !DILocalVariable(name: "task", arg: 1, scope: !4843, file: !3, line: 1605, type: !9)
!4846 = !DILocation(line: 0, scope: !4843)
!4847 = !DILocation(line: 1606, column: 59, scope: !4843)
!4848 = !DILocation(line: 1606, column: 72, scope: !4843)
!4849 = !DILocation(line: 1606, column: 20, scope: !4843)
!4850 = !DILocation(line: 1606, column: 5, scope: !4843)
!4851 = !DILocation(line: 1607, column: 1, scope: !4843, atomGroup: 1, atomRank: 1)
!4852 = distinct !DISubprogram(name: "EftShotTech_CalcDir", scope: !3, file: !3, line: 1610, type: !4853, scopeLine: 1610, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4855, keyInstructions: true)
!4853 = !DISubroutineType(types: !4854)
!4854 = !{null, !9, !3714}
!4855 = !{!4856, !4857, !4858, !4859, !4860, !4861, !4862}
!4856 = !DILocalVariable(name: "task", arg: 1, scope: !4852, file: !3, line: 1610, type: !9)
!4857 = !DILocalVariable(name: "dir", arg: 2, scope: !4852, file: !3, line: 1610, type: !3714)
!4858 = !DILocalVariable(name: "p", scope: !4852, file: !3, line: 1611, type: !131)
!4859 = !DILocalVariable(name: "m", scope: !4852, file: !3, line: 1612, type: !715)
!4860 = !DILocalVariable(name: "w", scope: !4852, file: !3, line: 1613, type: !253)
!4861 = !DILocalVariable(name: "src", scope: !4852, file: !3, line: 1614, type: !143)
!4862 = !DILocalVariable(name: "opp", scope: !4852, file: !3, line: 1615, type: !6)
!4863 = distinct !DIAssignID()
!4864 = !DILocation(line: 0, scope: !4852)
!4865 = distinct !DIAssignID()
!4866 = !DILocation(line: 1611, column: 5, scope: !4852)
!4867 = !DILocation(line: 1612, column: 5, scope: !4852)
!4868 = !DILocation(line: 1613, column: 45, scope: !4852)
!4869 = !DILocation(line: 1613, column: 45, scope: !4852, atomGroup: 1, atomRank: 2)
!4870 = !DILocation(line: 1614, column: 39, scope: !4852)
!4871 = !DILocation(line: 1614, column: 39, scope: !4852, atomGroup: 2, atomRank: 2)
!4872 = !DILocation(line: 1615, column: 48, scope: !4852)
!4873 = !DILocation(line: 1615, column: 15, scope: !4852, atomGroup: 3, atomRank: 2)
!4874 = !DILocation(line: 1617, column: 34, scope: !4852)
!4875 = !DILocation(line: 1617, column: 31, scope: !4852)
!4876 = !DILocation(line: 1617, column: 13, scope: !4852, atomGroup: 4, atomRank: 2)
!4877 = !DILocation(line: 1617, column: 5, scope: !4852, atomGroup: 4, atomRank: 1)
!4878 = !DILocation(line: 1619, column: 9, scope: !4879)
!4879 = distinct !DILexicalBlock(scope: !4852, file: !3, line: 1617, column: 40)
!4880 = !DILocation(line: 1620, column: 31, scope: !4879)
!4881 = !DILocation(line: 1620, column: 27, scope: !4879)
!4882 = !DILocation(line: 1620, column: 9, scope: !4879)
!4883 = !DILocation(line: 1621, column: 14, scope: !4879)
!4884 = !DILocation(line: 1621, column: 16, scope: !4879, atomGroup: 5, atomRank: 1)
!4885 = !DILocation(line: 1622, column: 9, scope: !4879)
!4886 = !DILocation(line: 1623, column: 9, scope: !4879, atomGroup: 6, atomRank: 1)
!4887 = !DILocation(line: 1625, column: 36, scope: !4879)
!4888 = !DILocation(line: 1625, column: 9, scope: !4879)
!4889 = !DILocation(line: 1626, column: 36, scope: !4879)
!4890 = !DILocation(line: 1626, column: 9, scope: !4879)
!4891 = !DILocation(line: 1627, column: 9, scope: !4879)
!4892 = !DILocation(line: 1628, column: 14, scope: !4879)
!4893 = !DILocation(line: 1628, column: 16, scope: !4879, atomGroup: 7, atomRank: 1)
!4894 = !DILocation(line: 1629, column: 9, scope: !4879)
!4895 = !DILocation(line: 1630, column: 9, scope: !4879, atomGroup: 8, atomRank: 1)
!4896 = !DILocation(line: 1632, column: 32, scope: !4879)
!4897 = !DILocation(line: 1632, column: 28, scope: !4879)
!4898 = !DILocation(line: 1632, column: 42, scope: !4879)
!4899 = !DILocation(line: 1632, column: 9, scope: !4879)
!4900 = !DILocation(line: 1633, column: 9, scope: !4879, atomGroup: 9, atomRank: 1)
!4901 = !DILocation(line: 1635, column: 36, scope: !4879)
!4902 = !DILocation(line: 1635, column: 9, scope: !4879)
!4903 = !DILocation(line: 1636, column: 36, scope: !4879)
!4904 = !DILocation(line: 1636, column: 9, scope: !4879)
!4905 = !DILocation(line: 1637, column: 9, scope: !4879)
!4906 = !DILocation(line: 1638, column: 14, scope: !4879)
!4907 = !DILocation(line: 1638, column: 16, scope: !4879, atomGroup: 10, atomRank: 1)
!4908 = !DILocation(line: 1639, column: 9, scope: !4879)
!4909 = !DILocation(line: 1640, column: 9, scope: !4879, atomGroup: 11, atomRank: 1)
!4910 = !DILocation(line: 1642, column: 36, scope: !4879)
!4911 = !DILocation(line: 1642, column: 9, scope: !4879)
!4912 = !DILocation(line: 1643, column: 36, scope: !4879)
!4913 = !DILocation(line: 1643, column: 9, scope: !4879)
!4914 = !DILocation(line: 1644, column: 9, scope: !4879)
!4915 = !DILocation(line: 1645, column: 14, scope: !4879)
!4916 = !DILocation(line: 1645, column: 16, scope: !4879, atomGroup: 12, atomRank: 1)
!4917 = !DILocation(line: 1646, column: 9, scope: !4879)
!4918 = !DILocation(line: 1647, column: 9, scope: !4879, atomGroup: 13, atomRank: 1)
!4919 = !DILocation(line: 1649, column: 36, scope: !4879)
!4920 = !DILocation(line: 1649, column: 9, scope: !4879)
!4921 = !DILocation(line: 1650, column: 24, scope: !4879)
!4922 = !DILocation(line: 1650, column: 23, scope: !4879)
!4923 = !DILocation(line: 1650, column: 36, scope: !4879)
!4924 = !DILocation(line: 1650, column: 35, scope: !4879)
!4925 = !DILocation(line: 1650, column: 48, scope: !4879)
!4926 = !DILocation(line: 1650, column: 47, scope: !4879)
!4927 = !DILocation(line: 1650, column: 9, scope: !4879)
!4928 = !DILocation(line: 1651, column: 9, scope: !4879)
!4929 = !DILocation(line: 1652, column: 9, scope: !4879, atomGroup: 14, atomRank: 1)
!4930 = !DILocation(line: 1654, column: 20, scope: !4852)
!4931 = !DILocation(line: 1654, column: 16, scope: !4852)
!4932 = !DILocation(line: 1654, column: 33, scope: !4852)
!4933 = !DILocation(line: 1654, column: 5, scope: !4852)
!4934 = !DILocation(line: 1655, column: 1, scope: !4852)
!4935 = !DILocation(line: 1655, column: 1, scope: !4852, atomGroup: 15, atomRank: 1)
!4936 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !3, file: !3, line: 89, type: !1645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4937 = !DISubprogram(name: "EftEmit_GetHead25", scope: !3, file: !3, line: 99, type: !1218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4938 = !DISubprogram(name: "BtlCharApi_GetNodeMtx", scope: !3, file: !3, line: 86, type: !4939, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4939 = !DISubroutineType(types: !4940)
!4940 = !{null, !6, !6, !1002}
!4941 = !DISubprogram(name: "Vec4_Set", scope: !3, file: !3, line: 64, type: !4942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4942 = !DISubroutineType(types: !4943)
!4943 = !{null, !558, !96, !96, !96, !96}
!4944 = distinct !DISubprogram(name: "EftShotTech_AllocShot", scope: !3, file: !3, line: 1658, type: !4945, scopeLine: 1658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !4949, keyInstructions: true)
!4945 = !DISubroutineType(types: !4946)
!4946 = !{!4947, !4948}
!4947 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !294, size: 64)
!4948 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !254, size: 64)
!4949 = !{!4950, !4951, !4953, !4954}
!4950 = !DILocalVariable(name: "w", arg: 1, scope: !4944, file: !3, line: 1658, type: !4948)
!4951 = !DILocalVariable(name: "slot", scope: !4944, file: !3, line: 1659, type: !4952)
!4952 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !294, size: 32)
!4953 = !DILocalVariable(name: "res", scope: !4944, file: !3, line: 1660, type: !4952)
!4954 = !DILocalVariable(name: "i", scope: !4944, file: !3, line: 1661, type: !6)
!4955 = !DILocation(line: 0, scope: !4944)
!4956 = !DILocation(line: 1659, column: 45, scope: !4944)
!4957 = !DILocation(line: 1659, column: 42, scope: !4944, atomGroup: 1, atomRank: 2)
!4958 = !DILocation(line: 1666, column: 19, scope: !4959)
!4959 = distinct !DILexicalBlock(scope: !4960, file: !3, line: 1666, column: 13)
!4960 = distinct !DILexicalBlock(scope: !4944, file: !3, line: 1664, column: 20)
!4961 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 7, atomRank: 2)
!4962 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 7, atomRank: 1)
!4963 = !DILocation(line: 1668, column: 20, scope: !4964)
!4964 = distinct !DILexicalBlock(scope: !4959, file: !3, line: 1666, column: 27)
!4965 = !DILocation(line: 1668, column: 13, scope: !4964)
!4966 = !DILocation(line: 1669, column: 13, scope: !4964, atomGroup: 9, atomRank: 1)
!4967 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 10, atomRank: 2)
!4968 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 315, atomRank: 2)
!4969 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 315, atomRank: 1)
!4970 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 317, atomRank: 2)
!4971 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 320, atomRank: 2)
!4972 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 320, atomRank: 1)
!4973 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 322, atomRank: 2)
!4974 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 325, atomRank: 2)
!4975 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 325, atomRank: 1)
!4976 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 327, atomRank: 2)
!4977 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 330, atomRank: 2)
!4978 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 330, atomRank: 1)
!4979 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 332, atomRank: 2)
!4980 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 335, atomRank: 2)
!4981 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 335, atomRank: 1)
!4982 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 337, atomRank: 2)
!4983 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 340, atomRank: 2)
!4984 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 340, atomRank: 1)
!4985 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 342, atomRank: 2)
!4986 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 345, atomRank: 2)
!4987 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 345, atomRank: 1)
!4988 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 347, atomRank: 2)
!4989 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 350, atomRank: 2)
!4990 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 350, atomRank: 1)
!4991 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 352, atomRank: 2)
!4992 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 355, atomRank: 2)
!4993 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 355, atomRank: 1)
!4994 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 357, atomRank: 2)
!4995 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 360, atomRank: 2)
!4996 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 360, atomRank: 1)
!4997 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 362, atomRank: 2)
!4998 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 365, atomRank: 2)
!4999 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 365, atomRank: 1)
!5000 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 367, atomRank: 2)
!5001 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 370, atomRank: 2)
!5002 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 370, atomRank: 1)
!5003 = !DILocation(line: 1671, column: 13, scope: !4960, atomGroup: 372, atomRank: 2)
!5004 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 375, atomRank: 2)
!5005 = !DILocation(line: 1666, column: 21, scope: !4959, atomGroup: 375, atomRank: 1)
!5006 = !DILocation(line: 1673, column: 12, scope: !4944, atomGroup: 12, atomRank: 2)
!5007 = !DILocation(line: 1673, column: 5, scope: !4944, atomGroup: 12, atomRank: 1)
!5008 = distinct !DISubprogram(name: "EftShotTech_FireShots", scope: !3, file: !3, line: 1677, type: !5009, scopeLine: 1677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !5011, keyInstructions: true)
!5009 = !DISubroutineType(types: !5010)
!5010 = !{null, !6, !9, !6, !6, !6, !96, !96}
!5011 = !{!5012, !5013, !5014, !5015, !5016, !5017, !5018, !5019, !5020, !5036, !5037, !5038, !5039, !5040, !5043, !5046, !5047, !5049, !5050}
!5012 = !DILocalVariable(name: "objId", arg: 1, scope: !5008, file: !3, line: 1677, type: !6)
!5013 = !DILocalVariable(name: "task", arg: 2, scope: !5008, file: !3, line: 1677, type: !9)
!5014 = !DILocalVariable(name: "evt", arg: 3, scope: !5008, file: !3, line: 1677, type: !6)
!5015 = !DILocalVariable(name: "kind", arg: 4, scope: !5008, file: !3, line: 1677, type: !6)
!5016 = !DILocalVariable(name: "evtIdx", arg: 5, scope: !5008, file: !3, line: 1677, type: !6)
!5017 = !DILocalVariable(name: "scale", arg: 6, scope: !5008, file: !3, line: 1677, type: !96)
!5018 = !DILocalVariable(name: "speed", arg: 7, scope: !5008, file: !3, line: 1677, type: !96)
!5019 = !DILocalVariable(name: "pos", scope: !5008, file: !3, line: 1678, type: !131)
!5020 = !DILocalVariable(name: "arg", scope: !5008, file: !3, line: 1679, type: !5021)
!5021 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJShotArg", file: !11, line: 351, baseType: !5022)
!5022 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJShotArg", file: !11, line: 338, size: 384, elements: !5023)
!5023 = !{!5024, !5025, !5026, !5027, !5028, !5029, !5030, !5031, !5032, !5033, !5034, !5035}
!5024 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !5022, file: !11, line: 339, baseType: !143, size: 32)
!5025 = !DIDerivedType(tag: DW_TAG_member, name: "mgr", scope: !5022, file: !11, line: 340, baseType: !258, size: 32, offset: 32)
!5026 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !5022, file: !11, line: 341, baseType: !45, size: 32, offset: 64)
!5027 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !5022, file: !11, line: 342, baseType: !45, size: 32, offset: 96)
!5028 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !5022, file: !11, line: 343, baseType: !45, size: 32, offset: 128)
!5029 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !5022, file: !11, line: 344, baseType: !6, size: 32, offset: 160)
!5030 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !5022, file: !11, line: 345, baseType: !6, size: 32, offset: 192)
!5031 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !5022, file: !11, line: 346, baseType: !6, size: 32, offset: 224)
!5032 = !DIDerivedType(tag: DW_TAG_member, name: "evtIdx", scope: !5022, file: !11, line: 347, baseType: !6, size: 32, offset: 256)
!5033 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !5022, file: !11, line: 348, baseType: !6, size: 32, offset: 288)
!5034 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !5022, file: !11, line: 349, baseType: !96, size: 32, offset: 320)
!5035 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !5022, file: !11, line: 350, baseType: !96, size: 32, offset: 352)
!5036 = !DILocalVariable(name: "w", scope: !5008, file: !3, line: 1680, type: !253)
!5037 = !DILocalVariable(name: "src", scope: !5008, file: !3, line: 1681, type: !143)
!5038 = !DILocalVariable(name: "n", scope: !5008, file: !3, line: 1682, type: !6)
!5039 = !DILocalVariable(name: "i", scope: !5008, file: !3, line: 1683, type: !6)
!5040 = !DILocalVariable(name: "slot", scope: !5041, file: !3, line: 1692, type: !4952)
!5041 = distinct !DILexicalBlock(scope: !5042, file: !3, line: 1691, column: 29)
!5042 = distinct !DILexicalBlock(scope: !5008, file: !3, line: 1691, column: 5)
!5043 = !DILocalVariable(name: "alt", scope: !5044, file: !3, line: 1695, type: !6)
!5044 = distinct !DILexicalBlock(scope: !5045, file: !3, line: 1694, column: 24)
!5045 = distinct !DILexicalBlock(scope: !5041, file: !3, line: 1694, column: 13)
!5046 = !DILocalVariable(name: "count", scope: !5044, file: !3, line: 1696, type: !6)
!5047 = !DILocalVariable(name: "__r2l7", scope: !5048, file: !3, line: 1701, type: !3714)
!5048 = distinct !DILexicalBlock(scope: !5044, file: !3, line: 1701, column: 14)
!5049 = !DILocalVariable(name: "__r2l8", scope: !5048, file: !3, line: 1701, type: !6)
!5050 = !DILocalVariable(name: "__r2l9", scope: !5048, file: !3, line: 1701, type: !6)
!5051 = distinct !DIAssignID()
!5052 = !DILocation(line: 0, scope: !5008)
!5053 = distinct !DIAssignID()
!5054 = !DILocation(line: 1678, column: 5, scope: !5008)
!5055 = !DILocation(line: 1679, column: 5, scope: !5008)
!5056 = !DILocation(line: 1680, column: 45, scope: !5008)
!5057 = !DILocation(line: 1680, column: 45, scope: !5008, atomGroup: 1, atomRank: 2)
!5058 = !DILocation(line: 1681, column: 39, scope: !5008)
!5059 = !DILocation(line: 1681, column: 39, scope: !5008, atomGroup: 2, atomRank: 2)
!5060 = !DILocation(line: 1685, column: 14, scope: !5061, atomGroup: 4, atomRank: 2)
!5061 = distinct !DILexicalBlock(scope: !5008, file: !3, line: 1685, column: 9)
!5062 = !DILocation(line: 1685, column: 14, scope: !5061, atomGroup: 4, atomRank: 1)
!5063 = !DILocation(line: 1686, column: 18, scope: !5064)
!5064 = distinct !DILexicalBlock(scope: !5061, file: !3, line: 1685, column: 20)
!5065 = !DILocation(line: 1686, column: 23, scope: !5064)
!5066 = !DILocation(line: 1686, column: 23, scope: !5064, atomGroup: 5, atomRank: 3)
!5067 = !DILocation(line: 1687, column: 15, scope: !5068, atomGroup: 6, atomRank: 1)
!5068 = distinct !DILexicalBlock(scope: !5064, file: !3, line: 1687, column: 13)
!5069 = !DILocation(line: 1691, column: 5, scope: !5008, atomGroup: 381, atomRank: 1)
!5070 = !DILocation(line: 1692, column: 46, scope: !5041, atomGroup: 11, atomRank: 3)
!5071 = !DILocation(line: 1692, column: 46, scope: !5041, atomGroup: 11, atomRank: 2)
!5072 = !DILocation(line: 0, scope: !5041)
!5073 = !DILocation(line: 1694, column: 18, scope: !5045, atomGroup: 12, atomRank: 2)
!5074 = !DILocation(line: 1694, column: 18, scope: !5045, atomGroup: 12, atomRank: 1)
!5075 = !DILocation(line: 0, scope: !5044)
!5076 = !DILocation(line: 1698, column: 43, scope: !5077)
!5077 = distinct !DILexicalBlock(scope: !5044, file: !3, line: 1698, column: 17)
!5078 = !DILocation(line: 1698, column: 40, scope: !5077)
!5079 = !DILocation(line: 1698, column: 22, scope: !5077)
!5080 = !DILocation(line: 1698, column: 48, scope: !5077)
!5081 = !DILocation(line: 1698, column: 17, scope: !5077, atomGroup: 14, atomRank: 2)
!5082 = !DILocation(line: 1698, column: 17, scope: !5077, atomGroup: 14, atomRank: 1)
!5083 = !DILocation(line: 0, scope: !5048)
!5084 = !DILocation(line: 1701, column: 92, scope: !5048)
!5085 = !DILocation(line: 1701, column: 67, scope: !5048, atomGroup: 17, atomRank: 2)
!5086 = !DILocation(line: 1701, column: 133, scope: !5048, atomGroup: 18, atomRank: 2)
!5087 = !DILocation(line: 1701, column: 141, scope: !5048)
!5088 = !DILocation(line: 1702, column: 26, scope: !5044)
!5089 = !DILocation(line: 1702, column: 31, scope: !5044)
!5090 = !DILocation(line: 1702, column: 31, scope: !5044, atomGroup: 19, atomRank: 3)
!5091 = !DILocation(line: 1702, column: 21, scope: !5044, atomGroup: 19, atomRank: 2)
!5092 = !DILocation(line: 1704, column: 25, scope: !5044, atomGroup: 20, atomRank: 2)
!5093 = !DILocation(line: 1704, column: 62, scope: !5044, atomGroup: 20, atomRank: 2)
!5094 = !DILocation(line: 1703, column: 19, scope: !5044, atomGroup: 20, atomRank: 1)
!5095 = distinct !DIAssignID()
!5096 = distinct !DIAssignID()
!5097 = distinct !DIAssignID()
!5098 = distinct !DIAssignID()
!5099 = distinct !DIAssignID()
!5100 = distinct !DIAssignID()
!5101 = distinct !DIAssignID()
!5102 = distinct !DIAssignID()
!5103 = distinct !DIAssignID()
!5104 = distinct !DIAssignID()
!5105 = distinct !DIAssignID()
!5106 = distinct !DIAssignID()
!5107 = !DILocation(line: 1706, column: 17, scope: !5108, atomGroup: 21, atomRank: 1)
!5108 = distinct !DILexicalBlock(scope: !5044, file: !3, line: 1706, column: 17)
!5109 = !DILocation(line: 1707, column: 25, scope: !5110, atomGroup: 22, atomRank: 1)
!5110 = distinct !DILexicalBlock(scope: !5108, file: !3, line: 1706, column: 22)
!5111 = distinct !DIAssignID()
!5112 = !DILocation(line: 1708, column: 25, scope: !5110, atomGroup: 23, atomRank: 1)
!5113 = distinct !DIAssignID()
!5114 = !DILocation(line: 1710, column: 23, scope: !5044, atomGroup: 24, atomRank: 3)
!5115 = !DILocation(line: 1710, column: 23, scope: !5044, atomGroup: 24, atomRank: 2)
!5116 = !DILocation(line: 1710, column: 19, scope: !5044)
!5117 = !DILocation(line: 1710, column: 21, scope: !5044, atomGroup: 24, atomRank: 1)
!5118 = !DILocation(line: 1711, column: 19, scope: !5044)
!5119 = !DILocation(line: 1711, column: 25, scope: !5044)
!5120 = !DILocation(line: 1711, column: 25, scope: !5044, atomGroup: 25, atomRank: 2)
!5121 = !DILocation(line: 1711, column: 25, scope: !5044, atomGroup: 25, atomRank: 1)
!5122 = !DILocation(line: 1712, column: 13, scope: !5044)
!5123 = !DILocation(line: 1714, column: 45, scope: !5124)
!5124 = distinct !DILexicalBlock(scope: !5125, file: !3, line: 1713, column: 22)
!5125 = distinct !DILexicalBlock(scope: !5044, file: !3, line: 1713, column: 17)
!5126 = !DILocation(line: 1714, column: 39, scope: !5124)
!5127 = !DILocation(line: 1714, column: 17, scope: !5124)
!5128 = !DILocation(line: 1715, column: 13, scope: !5124)
!5129 = !DILocation(line: 1710, column: 23, scope: !5044, atomGroup: 83, atomRank: 3)
!5130 = !DILocation(line: 1710, column: 23, scope: !5044, atomGroup: 83, atomRank: 2)
!5131 = !DILocation(line: 1710, column: 21, scope: !5044, atomGroup: 83, atomRank: 1)
!5132 = !DILocation(line: 1711, column: 25, scope: !5044, atomGroup: 84, atomRank: 2)
!5133 = !DILocation(line: 1711, column: 25, scope: !5044, atomGroup: 84, atomRank: 1)
!5134 = !DILocation(line: 1713, column: 17, scope: !5125, atomGroup: 26, atomRank: 1)
!5135 = !DILocation(line: 1716, column: 22, scope: !5044)
!5136 = !DILocation(line: 1716, column: 22, scope: !5044, atomGroup: 27, atomRank: 2)
!5137 = !DILocation(line: 1716, column: 22, scope: !5044, atomGroup: 27, atomRank: 1)
!5138 = !DILocation(line: 1717, column: 25, scope: !5044)
!5139 = !DILocation(line: 1717, column: 25, scope: !5044, atomGroup: 28, atomRank: 2)
!5140 = !DILocation(line: 1717, column: 25, scope: !5044, atomGroup: 28, atomRank: 1)
!5141 = !DILocation(line: 1718, column: 9, scope: !5044)
!5142 = !DILocation(line: 1691, column: 25, scope: !5042, atomGroup: 29, atomRank: 2)
!5143 = !DILocation(line: 1691, column: 19, scope: !5042, atomGroup: 9, atomRank: 1)
!5144 = !DILocation(line: 1691, column: 5, scope: !5008, atomGroup: 10, atomRank: 1)
!5145 = distinct !{!5145, !5146, !5147}
!5146 = !DILocation(line: 1691, column: 5, scope: !5008)
!5147 = !DILocation(line: 1719, column: 5, scope: !5008)
!5148 = !DILocation(line: 1720, column: 1, scope: !5008)
!5149 = !DILocation(line: 1720, column: 1, scope: !5008, atomGroup: 31, atomRank: 1)
!5150 = !DISubprogram(name: "EftEmit_GetHead26", scope: !3, file: !3, line: 98, type: !5151, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5151 = !DISubroutineType(types: !5152)
!5152 = !{!15, !558}
!5153 = !DISubprogram(name: "EftShot_GetAttrKind", scope: !3, file: !3, line: 97, type: !5154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5154 = !DISubroutineType(types: !5155)
!5155 = !{!6, !6, !5156}
!5156 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !5157)
!5157 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!5158 = !DISubprogram(name: "EftBlastObj_Create", scope: !3, file: !3, line: 103, type: !5159, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5159 = !DISubroutineType(types: !5160)
!5160 = !{!558, !5161}
!5161 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5021, size: 64)
!5162 = !DISubprogram(name: "EftBlastObj_SetNoHit", scope: !3, file: !3, line: 108, type: !1034, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5163 = !DISubprogram(name: "EftBlastObj_SetFrozen", scope: !3, file: !3, line: 107, type: !1034, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5164 = distinct !DISubprogram(name: "EftShotTech_ReapShots", scope: !3, file: !3, line: 1723, type: !5165, scopeLine: 1723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !5167, keyInstructions: true)
!5165 = !DISubroutineType(types: !5166)
!5166 = !{!6, !9}
!5167 = !{!5168, !5169, !5170, !5171, !5172}
!5168 = !DILocalVariable(name: "task", arg: 1, scope: !5164, file: !3, line: 1723, type: !9)
!5169 = !DILocalVariable(name: "w", scope: !5164, file: !3, line: 1724, type: !253)
!5170 = !DILocalVariable(name: "alive", scope: !5164, file: !3, line: 1725, type: !6)
!5171 = !DILocalVariable(name: "i", scope: !5164, file: !3, line: 1726, type: !6)
!5172 = !DILocalVariable(name: "slot", scope: !5173, file: !3, line: 1729, type: !4952)
!5173 = distinct !DILexicalBlock(scope: !5174, file: !3, line: 1728, column: 30)
!5174 = distinct !DILexicalBlock(scope: !5164, file: !3, line: 1728, column: 5)
!5175 = !DILocation(line: 0, scope: !5164)
!5176 = !DILocation(line: 1724, column: 45, scope: !5164)
!5177 = !DILocation(line: 1724, column: 45, scope: !5164, atomGroup: 1, atomRank: 2)
!5178 = !DILocation(line: 0, scope: !5173)
!5179 = !DILocation(line: 1731, column: 39, scope: !5180)
!5180 = distinct !DILexicalBlock(scope: !5173, file: !3, line: 1731, column: 13)
!5181 = !DILocation(line: 1731, column: 33, scope: !5180)
!5182 = !DILocation(line: 1731, column: 13, scope: !5180)
!5183 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 7, atomRank: 2)
!5184 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 7, atomRank: 1)
!5185 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 9, atomRank: 1)
!5186 = distinct !DILexicalBlock(scope: !5180, file: !3, line: 1733, column: 16)
!5187 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 385, atomRank: 2)
!5188 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 385, atomRank: 1)
!5189 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 386, atomRank: 1)
!5190 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 391, atomRank: 2)
!5191 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 391, atomRank: 1)
!5192 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 392, atomRank: 1)
!5193 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 397, atomRank: 2)
!5194 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 397, atomRank: 1)
!5195 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 398, atomRank: 1)
!5196 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 403, atomRank: 2)
!5197 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 403, atomRank: 1)
!5198 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 404, atomRank: 1)
!5199 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 409, atomRank: 2)
!5200 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 409, atomRank: 1)
!5201 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 410, atomRank: 1)
!5202 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 415, atomRank: 2)
!5203 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 415, atomRank: 1)
!5204 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 416, atomRank: 1)
!5205 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 421, atomRank: 2)
!5206 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 421, atomRank: 1)
!5207 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 422, atomRank: 1)
!5208 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 427, atomRank: 2)
!5209 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 427, atomRank: 1)
!5210 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 428, atomRank: 1)
!5211 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 433, atomRank: 2)
!5212 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 433, atomRank: 1)
!5213 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 434, atomRank: 1)
!5214 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 439, atomRank: 2)
!5215 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 439, atomRank: 1)
!5216 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 440, atomRank: 1)
!5217 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 445, atomRank: 2)
!5218 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 445, atomRank: 1)
!5219 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 446, atomRank: 1)
!5220 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 451, atomRank: 2)
!5221 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 451, atomRank: 1)
!5222 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 452, atomRank: 1)
!5223 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 457, atomRank: 2)
!5224 = !DILocation(line: 1731, column: 13, scope: !5180, atomGroup: 457, atomRank: 1)
!5225 = !DILocation(line: 1734, column: 21, scope: !5186, atomGroup: 458, atomRank: 1)
!5226 = !DILocation(line: 1737, column: 5, scope: !5164, atomGroup: 13, atomRank: 1)
!5227 = !DISubprogram(name: "EftBlastObj_IsAlive", scope: !3, file: !3, line: 105, type: !1218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5228 = distinct !DISubprogram(name: "EftShotTech_UpdateShots", scope: !3, file: !3, line: 1741, type: !1037, scopeLine: 1741, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !5229, keyInstructions: true)
!5229 = !{!5230, !5231, !5232, !5233, !5234, !5235, !5236, !5237, !5238, !5239, !5240}
!5230 = !DILocalVariable(name: "objId", arg: 1, scope: !5228, file: !3, line: 1741, type: !6)
!5231 = !DILocalVariable(name: "task", arg: 2, scope: !5228, file: !3, line: 1741, type: !9)
!5232 = !DILocalVariable(name: "kind", scope: !5228, file: !3, line: 1742, type: !6)
!5233 = !DILocalVariable(name: "w", scope: !5228, file: !3, line: 1743, type: !253)
!5234 = !DILocalVariable(name: "evt", scope: !5228, file: !3, line: 1744, type: !6)
!5235 = !DILocalVariable(name: "evtIdx", scope: !5228, file: !3, line: 1745, type: !6)
!5236 = !DILocalVariable(name: "def", scope: !5228, file: !3, line: 1746, type: !158)
!5237 = !DILocalVariable(name: "scale", scope: !5228, file: !3, line: 1747, type: !96)
!5238 = !DILocalVariable(name: "speed", scope: !5228, file: !3, line: 1748, type: !96)
!5239 = !DILocalVariable(name: "i", scope: !5228, file: !3, line: 1749, type: !6)
!5240 = !DILocalVariable(name: "slot", scope: !5241, file: !3, line: 1790, type: !4952)
!5241 = distinct !DILexicalBlock(scope: !5242, file: !3, line: 1789, column: 30)
!5242 = distinct !DILexicalBlock(scope: !5228, file: !3, line: 1789, column: 5)
!5243 = !DILocation(line: 0, scope: !5228)
!5244 = !DILocation(line: 1751, column: 15, scope: !5228)
!5245 = !DILocation(line: 1751, column: 15, scope: !5228, atomGroup: 4, atomRank: 2)
!5246 = !DILocation(line: 1752, column: 14, scope: !5228)
!5247 = !DILocation(line: 1752, column: 19, scope: !5228)
!5248 = !DILocation(line: 1752, column: 19, scope: !5228, atomGroup: 5, atomRank: 2)
!5249 = !DILocation(line: 1753, column: 16, scope: !5228)
!5250 = !DILocation(line: 1753, column: 16, scope: !5228, atomGroup: 6, atomRank: 2)
!5251 = !DILocation(line: 1754, column: 16, scope: !5228)
!5252 = !DILocation(line: 1754, column: 16, scope: !5228, atomGroup: 7, atomRank: 2)
!5253 = !DILocation(line: 1755, column: 9, scope: !5254)
!5254 = distinct !DILexicalBlock(scope: !5228, file: !3, line: 1755, column: 9)
!5255 = !DILocation(line: 1755, column: 9, scope: !5254, atomGroup: 8, atomRank: 2)
!5256 = !DILocation(line: 1755, column: 9, scope: !5254, atomGroup: 8, atomRank: 1)
!5257 = !DILocation(line: 1759, column: 16, scope: !5258)
!5258 = distinct !DILexicalBlock(scope: !5254, file: !3, line: 1759, column: 16)
!5259 = !DILocation(line: 1759, column: 16, scope: !5258, atomGroup: 11, atomRank: 2)
!5260 = !DILocation(line: 1759, column: 16, scope: !5258, atomGroup: 11, atomRank: 1)
!5261 = !DILocation(line: 1763, column: 13, scope: !5262)
!5262 = distinct !DILexicalBlock(scope: !5263, file: !3, line: 1763, column: 13)
!5263 = distinct !DILexicalBlock(scope: !5258, file: !3, line: 1759, column: 44)
!5264 = !DILocation(line: 1763, column: 13, scope: !5262, atomGroup: 15, atomRank: 2)
!5265 = !DILocation(line: 1763, column: 13, scope: !5262, atomGroup: 15, atomRank: 1)
!5266 = !DILocation(line: 1768, column: 5, scope: !5263)
!5267 = !DILocation(line: 1768, column: 16, scope: !5268)
!5268 = distinct !DILexicalBlock(scope: !5258, file: !3, line: 1768, column: 16)
!5269 = !DILocation(line: 1768, column: 16, scope: !5268, atomGroup: 18, atomRank: 2)
!5270 = !DILocation(line: 1768, column: 16, scope: !5268, atomGroup: 18, atomRank: 1)
!5271 = !DILocation(line: 1773, column: 16, scope: !5272)
!5272 = distinct !DILexicalBlock(scope: !5268, file: !3, line: 1773, column: 16)
!5273 = !DILocation(line: 1773, column: 16, scope: !5272, atomGroup: 22, atomRank: 2)
!5274 = !DILocation(line: 1773, column: 16, scope: !5272, atomGroup: 22, atomRank: 1)
!5275 = !DILocation(line: 1778, column: 16, scope: !5276)
!5276 = distinct !DILexicalBlock(scope: !5272, file: !3, line: 1778, column: 16)
!5277 = !DILocation(line: 1778, column: 16, scope: !5276, atomGroup: 26, atomRank: 2)
!5278 = !DILocation(line: 1778, column: 16, scope: !5276, atomGroup: 26, atomRank: 1)
!5279 = !DILocation(line: 0, scope: !5254)
!5280 = !DILocation(line: 1785, column: 38, scope: !5281)
!5281 = distinct !DILexicalBlock(scope: !5282, file: !3, line: 1785, column: 13)
!5282 = distinct !DILexicalBlock(scope: !5283, file: !3, line: 1784, column: 20)
!5283 = distinct !DILexicalBlock(scope: !5228, file: !3, line: 1784, column: 9)
!5284 = !DILocation(line: 1785, column: 35, scope: !5281)
!5285 = !DILocation(line: 1785, column: 14, scope: !5281)
!5286 = !DILocation(line: 1785, column: 52, scope: !5281, atomGroup: 31, atomRank: 2)
!5287 = !DILocation(line: 1785, column: 52, scope: !5281, atomGroup: 31, atomRank: 1)
!5288 = !DILocation(line: 1786, column: 13, scope: !5289)
!5289 = distinct !DILexicalBlock(scope: !5281, file: !3, line: 1785, column: 57)
!5290 = !DILocation(line: 1787, column: 9, scope: !5289)
!5291 = !DILocation(line: 1789, column: 5, scope: !5228, atomGroup: 463, atomRank: 1)
!5292 = !DILocation(line: 1790, column: 47, scope: !5241, atomGroup: 35, atomRank: 2)
!5293 = !DILocation(line: 0, scope: !5241)
!5294 = !DILocation(line: 1792, column: 39, scope: !5295)
!5295 = distinct !DILexicalBlock(scope: !5241, file: !3, line: 1792, column: 13)
!5296 = !DILocation(line: 1792, column: 33, scope: !5295)
!5297 = !DILocation(line: 1792, column: 13, scope: !5295)
!5298 = !DILocation(line: 1792, column: 13, scope: !5295, atomGroup: 36, atomRank: 2)
!5299 = !DILocation(line: 1792, column: 13, scope: !5295, atomGroup: 36, atomRank: 1)
!5300 = !DILocation(line: 1793, column: 25, scope: !5301)
!5301 = distinct !DILexicalBlock(scope: !5302, file: !3, line: 1793, column: 17)
!5302 = distinct !DILexicalBlock(scope: !5295, file: !3, line: 1792, column: 43)
!5303 = !DILocation(line: 1793, column: 31, scope: !5301)
!5304 = !DILocation(line: 1793, column: 31, scope: !5301, atomGroup: 37, atomRank: 2)
!5305 = !DILocation(line: 1793, column: 17, scope: !5301, atomGroup: 37, atomRank: 1)
!5306 = !DILocation(line: 1794, column: 42, scope: !5307)
!5307 = distinct !DILexicalBlock(scope: !5308, file: !3, line: 1794, column: 21)
!5308 = distinct !DILexicalBlock(scope: !5301, file: !3, line: 1793, column: 37)
!5309 = !DILocation(line: 1794, column: 39, scope: !5307)
!5310 = !DILocation(line: 1794, column: 21, scope: !5307)
!5311 = !DILocation(line: 1794, column: 47, scope: !5307)
!5312 = !DILocation(line: 1794, column: 47, scope: !5307, atomGroup: 38, atomRank: 2)
!5313 = !DILocation(line: 1794, column: 47, scope: !5307, atomGroup: 38, atomRank: 1)
!5314 = !DILocation(line: 1795, column: 49, scope: !5315)
!5315 = distinct !DILexicalBlock(scope: !5307, file: !3, line: 1794, column: 55)
!5316 = !DILocation(line: 1795, column: 43, scope: !5315)
!5317 = !DILocation(line: 1795, column: 21, scope: !5315)
!5318 = !DILocation(line: 1796, column: 17, scope: !5315)
!5319 = !DILocation(line: 1797, column: 27, scope: !5320)
!5320 = distinct !DILexicalBlock(scope: !5308, file: !3, line: 1797, column: 21)
!5321 = !DILocation(line: 1797, column: 41, scope: !5320)
!5322 = !DILocation(line: 1797, column: 33, scope: !5320, atomGroup: 39, atomRank: 2)
!5323 = !DILocation(line: 1797, column: 33, scope: !5320, atomGroup: 39, atomRank: 1)
!5324 = !DILocation(line: 1798, column: 33, scope: !5325)
!5325 = distinct !DILexicalBlock(scope: !5320, file: !3, line: 1797, column: 51)
!5326 = !DILocation(line: 1798, column: 33, scope: !5325, atomGroup: 40, atomRank: 2)
!5327 = !DILocation(line: 1798, column: 33, scope: !5325, atomGroup: 40, atomRank: 1)
!5328 = !DILocation(line: 1799, column: 44, scope: !5325)
!5329 = !DILocation(line: 1799, column: 38, scope: !5325)
!5330 = !DILocation(line: 1799, column: 21, scope: !5325)
!5331 = !DILocation(line: 1800, column: 17, scope: !5325)
!5332 = !DILocation(line: 1801, column: 33, scope: !5333, atomGroup: 41, atomRank: 2)
!5333 = distinct !DILexicalBlock(scope: !5320, file: !3, line: 1800, column: 24)
!5334 = !DILocation(line: 1801, column: 33, scope: !5333, atomGroup: 41, atomRank: 1)
!5335 = !DILocation(line: 1804, column: 20, scope: !5336)
!5336 = distinct !DILexicalBlock(scope: !5302, file: !3, line: 1804, column: 17)
!5337 = !DILocation(line: 1804, column: 26, scope: !5336)
!5338 = !DILocation(line: 1804, column: 26, scope: !5336, atomGroup: 42, atomRank: 2)
!5339 = !DILocation(line: 1804, column: 26, scope: !5336, atomGroup: 42, atomRank: 1)
!5340 = !DILocation(line: 1805, column: 40, scope: !5341)
!5341 = distinct !DILexicalBlock(scope: !5336, file: !3, line: 1804, column: 31)
!5342 = !DILocation(line: 1805, column: 34, scope: !5341)
!5343 = !DILocation(line: 1805, column: 17, scope: !5341)
!5344 = !DILocation(line: 1806, column: 13, scope: !5341)
!5345 = !DILocation(line: 1789, column: 26, scope: !5242, atomGroup: 43, atomRank: 2)
!5346 = !DILocation(line: 1789, column: 19, scope: !5242, atomGroup: 33, atomRank: 1)
!5347 = !DILocation(line: 1789, column: 5, scope: !5228, atomGroup: 34, atomRank: 1)
!5348 = distinct !{!5348, !5349, !5350}
!5349 = !DILocation(line: 1789, column: 5, scope: !5228)
!5350 = !DILocation(line: 1808, column: 5, scope: !5228)
!5351 = !DILocation(line: 1809, column: 12, scope: !5228, atomGroup: 46, atomRank: 2)
!5352 = !DILocation(line: 1809, column: 5, scope: !5228, atomGroup: 46, atomRank: 1)
!5353 = !DISubprogram(name: "EftEmit_GetPhaseMask", scope: !3, file: !3, line: 100, type: !1218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5354 = !DISubprogram(name: "EftBlastObj_SetTarget", scope: !3, file: !3, line: 106, type: !5355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5355 = !DISubroutineType(types: !5356)
!5356 = !{null, !558, !6, !558}
!5357 = !DISubprogram(name: "EftBlastObj_Stop", scope: !3, file: !3, line: 104, type: !1228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5358 = !DILocation(line: 0, scope: !404)
!5359 = !DILocation(line: 1814, column: 45, scope: !404)
!5360 = !DILocation(line: 1814, column: 45, scope: !404, atomGroup: 1, atomRank: 2)
!5361 = !DILocation(line: 1817, column: 5, scope: !404, atomGroup: 467, atomRank: 1)
!5362 = !DILocation(line: 1818, column: 19, scope: !415)
!5363 = !DILocation(line: 1818, column: 13, scope: !415)
!5364 = !DILocation(line: 1818, column: 29, scope: !415)
!5365 = !DILocation(line: 1818, column: 24, scope: !415)
!5366 = !DILocation(line: 1818, column: 24, scope: !415, atomGroup: 5, atomRank: 2)
!5367 = !DILocation(line: 1818, column: 24, scope: !415, atomGroup: 5, atomRank: 1)
!5368 = !DILocation(line: 1819, column: 40, scope: !414)
!5369 = !DILocation(line: 1819, column: 52, scope: !414, atomGroup: 6, atomRank: 2)
!5370 = !DILocation(line: 0, scope: !414)
!5371 = !DILocation(line: 1825, column: 22, scope: !5372, atomGroup: 7, atomRank: 2)
!5372 = distinct !DILexicalBlock(scope: !414, file: !3, line: 1825, column: 17)
!5373 = !DILocation(line: 1825, column: 22, scope: !5372, atomGroup: 7, atomRank: 1)
!5374 = !DILocation(line: 1836, column: 29, scope: !421)
!5375 = !DILocation(line: 1836, column: 27, scope: !421, atomGroup: 464, atomRank: 1)
!5376 = !DILocation(line: 1836, column: 13, scope: !414, atomGroup: 465, atomRank: 1)
!5377 = !DILocation(line: 1827, column: 37, scope: !5378, atomGroup: 8, atomRank: 1)
!5378 = distinct !DILexicalBlock(scope: !5379, file: !3, line: 1827, column: 21)
!5379 = distinct !DILexicalBlock(scope: !5372, file: !3, line: 1825, column: 28)
!5380 = !DILocation(line: 1827, column: 42, scope: !5378)
!5381 = !DILocation(line: 1827, column: 58, scope: !5378)
!5382 = !DILocation(line: 1827, column: 58, scope: !5378, atomGroup: 9, atomRank: 2)
!5383 = !DILocation(line: 1827, column: 37, scope: !5378, atomGroup: 9, atomRank: 1)
!5384 = !DILocation(line: 1829, column: 37, scope: !5385, atomGroup: 10, atomRank: 2)
!5385 = distinct !DILexicalBlock(scope: !5378, file: !3, line: 1827, column: 72)
!5386 = !DILocation(line: 1829, column: 37, scope: !5385, atomGroup: 10, atomRank: 1)
!5387 = !DILocation(line: 1830, column: 21, scope: !5385)
!5388 = !DILocation(line: 1831, column: 17, scope: !5385)
!5389 = !DILocation(line: 1840, column: 24, scope: !5390)
!5390 = distinct !DILexicalBlock(scope: !420, file: !3, line: 1840, column: 21)
!5391 = !DILocation(line: 1840, column: 30, scope: !5390)
!5392 = !DILocation(line: 1840, column: 30, scope: !5390, atomGroup: 15, atomRank: 2)
!5393 = !DILocation(line: 1840, column: 30, scope: !5390, atomGroup: 15, atomRank: 1)
!5394 = !DILocation(line: 1841, column: 53, scope: !5395)
!5395 = distinct !DILexicalBlock(scope: !5396, file: !3, line: 1841, column: 25)
!5396 = distinct !DILexicalBlock(scope: !5390, file: !3, line: 1840, column: 41)
!5397 = !DILocation(line: 1841, column: 25, scope: !5395)
!5398 = !DILocation(line: 1841, column: 25, scope: !5395, atomGroup: 16, atomRank: 2)
!5399 = !DILocation(line: 1841, column: 25, scope: !5395, atomGroup: 16, atomRank: 1)
!5400 = !DILocation(line: 1845, column: 77, scope: !420)
!5401 = !DILocation(line: 1845, column: 83, scope: !420)
!5402 = !DILocation(line: 1845, column: 97, scope: !420)
!5403 = !DILocation(line: 1845, column: 23, scope: !420, atomGroup: 18, atomRank: 2)
!5404 = !DILocation(line: 0, scope: !420)
!5405 = !DILocation(line: 1846, column: 25, scope: !5406, atomGroup: 19, atomRank: 2)
!5406 = distinct !DILexicalBlock(scope: !420, file: !3, line: 1846, column: 21)
!5407 = !DILocation(line: 1846, column: 25, scope: !5406, atomGroup: 19, atomRank: 1)
!5408 = !DILocation(line: 1848, column: 51, scope: !5409)
!5409 = distinct !DILexicalBlock(scope: !5410, file: !3, line: 1848, column: 25)
!5410 = distinct !DILexicalBlock(scope: !5406, file: !3, line: 1846, column: 31)
!5411 = !DILocation(line: 1848, column: 48, scope: !5409)
!5412 = !DILocation(line: 1848, column: 30, scope: !5409)
!5413 = !DILocation(line: 1848, column: 56, scope: !5409)
!5414 = !DILocation(line: 1848, column: 25, scope: !5409, atomGroup: 21, atomRank: 2)
!5415 = !DILocation(line: 1848, column: 25, scope: !5409, atomGroup: 21, atomRank: 1)
!5416 = !DILocation(line: 1849, column: 36, scope: !5417)
!5417 = distinct !DILexicalBlock(scope: !5409, file: !3, line: 1848, column: 62)
!5418 = !DILocation(line: 1849, column: 51, scope: !5417)
!5419 = !DILocation(line: 1849, column: 42, scope: !5417)
!5420 = !DILocation(line: 1849, column: 60, scope: !5417)
!5421 = !DILocation(line: 1849, column: 31, scope: !5417)
!5422 = !DILocation(line: 1849, column: 70, scope: !5417)
!5423 = !DILocation(line: 1849, column: 75, scope: !5417, atomGroup: 22, atomRank: 3)
!5424 = !DILocation(line: 1851, column: 25, scope: !5425, atomGroup: 23, atomRank: 1)
!5425 = distinct !DILexicalBlock(scope: !5410, file: !3, line: 1851, column: 25)
!5426 = !DILocation(line: 1852, column: 110, scope: !5427)
!5427 = distinct !DILexicalBlock(scope: !5425, file: !3, line: 1851, column: 30)
!5428 = !DILocation(line: 1852, column: 25, scope: !5427)
!5429 = !DILocation(line: 1853, column: 21, scope: !5427)
!5430 = !DILocation(line: 1854, column: 98, scope: !5431)
!5431 = distinct !DILexicalBlock(scope: !5425, file: !3, line: 1853, column: 28)
!5432 = !DILocation(line: 1854, column: 25, scope: !5431)
!5433 = !DILocation(line: 1836, column: 39, scope: !421, atomGroup: 24, atomRank: 2)
!5434 = !DILocation(line: 1836, column: 27, scope: !421, atomGroup: 13, atomRank: 1)
!5435 = !DILocation(line: 1836, column: 13, scope: !414, atomGroup: 14, atomRank: 1)
!5436 = distinct !{!5436, !5437, !5438}
!5437 = !DILocation(line: 1836, column: 13, scope: !414)
!5438 = !DILocation(line: 1857, column: 13, scope: !414)
!5439 = !DILocation(line: 1817, column: 26, scope: !417, atomGroup: 26, atomRank: 2)
!5440 = !DILocation(line: 1817, column: 19, scope: !417, atomGroup: 3, atomRank: 1)
!5441 = !DILocation(line: 1817, column: 5, scope: !404, atomGroup: 4, atomRank: 1)
!5442 = distinct !{!5442, !5443, !5444}
!5443 = !DILocation(line: 1817, column: 5, scope: !404)
!5444 = !DILocation(line: 1859, column: 5, scope: !404)
!5445 = !DILocation(line: 1860, column: 1, scope: !404, atomGroup: 28, atomRank: 1)
!5446 = !DISubprogram(name: "EftEmit_IsPartDeferred", scope: !3, file: !3, line: 101, type: !1232, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5447 = distinct !DISubprogram(name: "EftShotTech_Start", scope: !3, file: !3, line: 1863, type: !1412, scopeLine: 1863, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !5448, keyInstructions: true)
!5448 = !{!5449, !5450, !5451, !5452}
!5449 = !DILocalVariable(name: "task", arg: 1, scope: !5447, file: !3, line: 1863, type: !9)
!5450 = !DILocalVariable(name: "evt", arg: 2, scope: !5447, file: !3, line: 1863, type: !6)
!5451 = !DILocalVariable(name: "w", scope: !5447, file: !3, line: 1864, type: !253)
!5452 = !DILocalVariable(name: "src", scope: !5447, file: !3, line: 1865, type: !143)
!5453 = !DILocation(line: 0, scope: !5447)
!5454 = !DILocation(line: 1864, column: 45, scope: !5447)
!5455 = !DILocation(line: 1864, column: 45, scope: !5447, atomGroup: 1, atomRank: 2)
!5456 = !DILocation(line: 1865, column: 39, scope: !5447)
!5457 = !DILocation(line: 1865, column: 39, scope: !5447, atomGroup: 2, atomRank: 2)
!5458 = !DILocation(line: 1867, column: 12, scope: !5459)
!5459 = distinct !DILexicalBlock(scope: !5447, file: !3, line: 1867, column: 9)
!5460 = !DILocation(line: 1867, column: 18, scope: !5459)
!5461 = !DILocation(line: 1867, column: 18, scope: !5459, atomGroup: 3, atomRank: 2)
!5462 = !DILocation(line: 0, scope: !5459)
!5463 = !DILocation(line: 1867, column: 18, scope: !5459, atomGroup: 3, atomRank: 1)
!5464 = !DILocation(line: 1868, column: 13, scope: !5465)
!5465 = distinct !DILexicalBlock(scope: !5466, file: !3, line: 1868, column: 13)
!5466 = distinct !DILexicalBlock(scope: !5459, file: !3, line: 1867, column: 28)
!5467 = !DILocation(line: 1868, column: 13, scope: !5465, atomGroup: 4, atomRank: 2)
!5468 = !DILocation(line: 1868, column: 13, scope: !5465, atomGroup: 4, atomRank: 1)
!5469 = !DILocation(line: 1869, column: 22, scope: !5470)
!5470 = distinct !DILexicalBlock(scope: !5465, file: !3, line: 1868, column: 49)
!5471 = !DILocation(line: 1869, column: 22, scope: !5470, atomGroup: 5, atomRank: 2)
!5472 = !DILocation(line: 1869, column: 22, scope: !5470, atomGroup: 5, atomRank: 1)
!5473 = !DILocation(line: 1870, column: 9, scope: !5470)
!5474 = !DILocation(line: 1873, column: 51, scope: !5475)
!5475 = distinct !DILexicalBlock(scope: !5459, file: !3, line: 1872, column: 12)
!5476 = !DILocation(line: 1873, column: 19, scope: !5475, atomGroup: 7, atomRank: 2)
!5477 = !DILocation(line: 1875, column: 32, scope: !5447)
!5478 = !DILocation(line: 1875, column: 52, scope: !5447)
!5479 = !DILocation(line: 1875, column: 48, scope: !5447)
!5480 = !DILocation(line: 1875, column: 5, scope: !5447)
!5481 = !DILocation(line: 1876, column: 19, scope: !5447)
!5482 = !DILocation(line: 1876, column: 15, scope: !5447)
!5483 = !DILocation(line: 1876, column: 5, scope: !5447)
!5484 = !DILocation(line: 1877, column: 19, scope: !5447)
!5485 = !DILocation(line: 1877, column: 15, scope: !5447)
!5486 = !DILocation(line: 1877, column: 5, scope: !5447)
!5487 = !DILocation(line: 1878, column: 19, scope: !5447)
!5488 = !DILocation(line: 1878, column: 15, scope: !5447)
!5489 = !DILocation(line: 1878, column: 5, scope: !5447)
!5490 = !DILocation(line: 1879, column: 35, scope: !5447)
!5491 = !DILocation(line: 1879, column: 31, scope: !5447)
!5492 = !DILocation(line: 1879, column: 5, scope: !5447)
!5493 = !DILocation(line: 1880, column: 1, scope: !5447, atomGroup: 8, atomRank: 1)
!5494 = distinct !DISubprogram(name: "EftShotTech_UpdateFlash", scope: !3, file: !3, line: 1883, type: !517, scopeLine: 1883, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !5495, keyInstructions: true)
!5495 = !{!5496, !5497, !5507, !5508}
!5496 = !DILocalVariable(name: "task", arg: 1, scope: !5494, file: !3, line: 1883, type: !9)
!5497 = !DILocalVariable(name: "arg", scope: !5494, file: !3, line: 1884, type: !5498)
!5498 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftJFlashArg", file: !11, line: 361, baseType: !5499)
!5499 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftJFlashArg", file: !11, line: 354, size: 384, elements: !5500)
!5500 = !{!5501, !5502, !5503, !5504, !5505, !5506}
!5501 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !5499, file: !11, line: 355, baseType: !131, size: 128, align: 128)
!5502 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !5499, file: !11, line: 356, baseType: !96, size: 32, offset: 128)
!5503 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !5499, file: !11, line: 357, baseType: !6, size: 32, offset: 160)
!5504 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !5499, file: !11, line: 358, baseType: !96, size: 32, offset: 192)
!5505 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !5499, file: !11, line: 359, baseType: !6, size: 32, offset: 224)
!5506 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !5499, file: !11, line: 360, baseType: !6, size: 32, offset: 256)
!5507 = !DILocalVariable(name: "src", scope: !5494, file: !3, line: 1885, type: !143)
!5508 = !DILocalVariable(name: "opp", scope: !5494, file: !3, line: 1886, type: !6)
!5509 = distinct !DIAssignID()
!5510 = !DILocation(line: 0, scope: !5494)
!5511 = !DILocation(line: 1884, column: 5, scope: !5494)
!5512 = !DILocation(line: 1885, column: 75, scope: !5494)
!5513 = !DILocation(line: 1885, column: 82, scope: !5494)
!5514 = !DILocation(line: 1885, column: 82, scope: !5494, atomGroup: 1, atomRank: 2)
!5515 = !DILocation(line: 1886, column: 48, scope: !5494)
!5516 = !DILocation(line: 1886, column: 15, scope: !5494, atomGroup: 2, atomRank: 2)
!5517 = !DILocation(line: 1888, column: 16, scope: !5518)
!5518 = distinct !DILexicalBlock(scope: !5494, file: !3, line: 1888, column: 9)
!5519 = !DILocation(line: 1888, column: 21, scope: !5518)
!5520 = !DILocation(line: 1888, column: 27, scope: !5518)
!5521 = !DILocation(line: 1888, column: 27, scope: !5518, atomGroup: 3, atomRank: 2)
!5522 = !DILocation(line: 1888, column: 39, scope: !5518, atomGroup: 3, atomRank: 1)
!5523 = !DILocation(line: 1888, column: 42, scope: !5518)
!5524 = !DILocation(line: 1888, column: 42, scope: !5518, atomGroup: 4, atomRank: 2)
!5525 = !DILocation(line: 1888, column: 39, scope: !5518, atomGroup: 4, atomRank: 1)
!5526 = !DILocation(line: 1889, column: 133, scope: !5527, atomGroup: 5, atomRank: 2)
!5527 = distinct !DILexicalBlock(scope: !5518, file: !3, line: 1888, column: 71)
!5528 = !DILocation(line: 1889, column: 15, scope: !5527, atomGroup: 5, atomRank: 1)
!5529 = !DILocation(line: 1889, column: 29, scope: !5527)
!5530 = distinct !DIAssignID()
!5531 = distinct !DIAssignID()
!5532 = distinct !DIAssignID()
!5533 = distinct !DIAssignID()
!5534 = distinct !DIAssignID()
!5535 = distinct !DIAssignID()
!5536 = distinct !DIAssignID()
!5537 = distinct !DIAssignID()
!5538 = distinct !DIAssignID()
!5539 = distinct !DIAssignID()
!5540 = !DILocation(line: 1890, column: 18, scope: !5541)
!5541 = distinct !DILexicalBlock(scope: !5527, file: !3, line: 1890, column: 13)
!5542 = !DILocation(line: 1890, column: 23, scope: !5541)
!5543 = !DILocation(line: 1890, column: 26, scope: !5541, atomGroup: 6, atomRank: 2)
!5544 = !DILocation(line: 1890, column: 26, scope: !5541, atomGroup: 6, atomRank: 1)
!5545 = !DILocation(line: 0, scope: !5541)
!5546 = distinct !DIAssignID()
!5547 = !DILocation(line: 1893, column: 9, scope: !5527)
!5548 = !DILocation(line: 1894, column: 5, scope: !5527)
!5549 = !DILocation(line: 1895, column: 1, scope: !5494)
!5550 = !DILocation(line: 1895, column: 1, scope: !5494, atomGroup: 8, atomRank: 1)
!5551 = !DISubprogram(name: "EftFlash_Start", scope: !3, file: !3, line: 109, type: !5552, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5552 = !DISubroutineType(types: !5553)
!5553 = !{null, !5554}
!5554 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5498, size: 64)
!5555 = distinct !DISubprogram(name: "EftShotTech_UpdateNodeFx", scope: !3, file: !3, line: 1898, type: !517, scopeLine: 1898, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !5556, keyInstructions: true)
!5556 = !{!5557, !5558, !5559, !5560}
!5557 = !DILocalVariable(name: "task", arg: 1, scope: !5555, file: !3, line: 1898, type: !9)
!5558 = !DILocalVariable(name: "src", scope: !5555, file: !3, line: 1899, type: !143)
!5559 = !DILocalVariable(name: "opp", scope: !5555, file: !3, line: 1900, type: !6)
!5560 = !DILocalVariable(name: "init", scope: !5561, file: !3, line: 1903, type: !5563)
!5561 = distinct !DILexicalBlock(scope: !5562, file: !3, line: 1902, column: 38)
!5562 = distinct !DILexicalBlock(scope: !5555, file: !3, line: 1902, column: 9)
!5563 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 320, elements: !491)
!5564 = distinct !DIAssignID()
!5565 = !DILocation(line: 0, scope: !5561)
!5566 = !DILocation(line: 0, scope: !5555)
!5567 = !DILocation(line: 1899, column: 75, scope: !5555)
!5568 = !DILocation(line: 1899, column: 82, scope: !5555)
!5569 = !DILocation(line: 1899, column: 82, scope: !5555, atomGroup: 1, atomRank: 2)
!5570 = !DILocation(line: 1900, column: 48, scope: !5555)
!5571 = !DILocation(line: 1900, column: 15, scope: !5555, atomGroup: 2, atomRank: 2)
!5572 = !DILocation(line: 1902, column: 9, scope: !5562)
!5573 = !DILocation(line: 1902, column: 9, scope: !5562, atomGroup: 3, atomRank: 2)
!5574 = !DILocation(line: 1902, column: 9, scope: !5562, atomGroup: 3, atomRank: 1)
!5575 = !DILocation(line: 1903, column: 9, scope: !5561)
!5576 = !DILocation(line: 1903, column: 13, scope: !5561, atomGroup: 4, atomRank: 1)
!5577 = distinct !DIAssignID()
!5578 = !DILocation(line: 1905, column: 31, scope: !5561)
!5579 = !DILocation(line: 1905, column: 9, scope: !5561)
!5580 = !DILocation(line: 1906, column: 5, scope: !5562)
!5581 = !DILocation(line: 1906, column: 5, scope: !5561)
!5582 = !DILocation(line: 1907, column: 1, scope: !5555, atomGroup: 5, atomRank: 1)
!5583 = !DISubprogram(name: "EftDelaySe_Start", scope: !3, file: !3, line: 110, type: !5584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5584 = !DISubroutineType(types: !5585)
!5585 = !{null, !6, !594, !6}
!5586 = distinct !DISubprogram(name: "EftShotTech_UpdateBlur", scope: !3, file: !3, line: 1910, type: !517, scopeLine: 1910, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !5587, keyInstructions: true)
!5587 = !{!5588, !5589, !5590, !5591, !5592, !5593, !5594, !5595, !5596}
!5588 = !DILocalVariable(name: "task", arg: 1, scope: !5586, file: !3, line: 1910, type: !9)
!5589 = !DILocalVariable(name: "pos", scope: !5586, file: !3, line: 1911, type: !131)
!5590 = !DILocalVariable(name: "w", scope: !5586, file: !3, line: 1912, type: !253)
!5591 = !DILocalVariable(name: "src", scope: !5586, file: !3, line: 1913, type: !143)
!5592 = !DILocalVariable(name: "opp", scope: !5586, file: !3, line: 1914, type: !6)
!5593 = !DILocalVariable(name: "t", scope: !5586, file: !3, line: 1915, type: !96)
!5594 = !DILocalVariable(name: "a", scope: !5586, file: !3, line: 1916, type: !6)
!5595 = !DILocalVariable(name: "b", scope: !5586, file: !3, line: 1917, type: !6)
!5596 = !DILocalVariable(name: "c", scope: !5586, file: !3, line: 1918, type: !6)
!5597 = distinct !DIAssignID()
!5598 = !DILocation(line: 0, scope: !5586)
!5599 = !DILocation(line: 1911, column: 5, scope: !5586)
!5600 = !DILocation(line: 1912, column: 45, scope: !5586)
!5601 = !DILocation(line: 1912, column: 45, scope: !5586, atomGroup: 1, atomRank: 2)
!5602 = !DILocation(line: 1913, column: 39, scope: !5586)
!5603 = !DILocation(line: 1913, column: 39, scope: !5586, atomGroup: 2, atomRank: 2)
!5604 = !DILocation(line: 1914, column: 48, scope: !5586)
!5605 = !DILocation(line: 1914, column: 15, scope: !5586, atomGroup: 3, atomRank: 2)
!5606 = !DILocation(line: 1920, column: 14, scope: !5607)
!5607 = distinct !DILexicalBlock(scope: !5586, file: !3, line: 1920, column: 9)
!5608 = !DILocation(line: 1920, column: 19, scope: !5607)
!5609 = !DILocation(line: 1920, column: 25, scope: !5607)
!5610 = !DILocation(line: 1920, column: 25, scope: !5607, atomGroup: 4, atomRank: 2)
!5611 = !DILocation(line: 1920, column: 25, scope: !5607, atomGroup: 4, atomRank: 1)
!5612 = !DILocation(line: 1921, column: 13, scope: !5613)
!5613 = distinct !DILexicalBlock(scope: !5614, file: !3, line: 1921, column: 13)
!5614 = distinct !DILexicalBlock(scope: !5607, file: !3, line: 1920, column: 34)
!5615 = !DILocation(line: 1921, column: 13, scope: !5613, atomGroup: 5, atomRank: 2)
!5616 = !DILocation(line: 1921, column: 13, scope: !5613, atomGroup: 5, atomRank: 1)
!5617 = !DILocation(line: 1922, column: 16, scope: !5618)
!5618 = distinct !DILexicalBlock(scope: !5613, file: !3, line: 1921, column: 42)
!5619 = !DILocation(line: 1922, column: 22, scope: !5618)
!5620 = !DILocation(line: 1922, column: 22, scope: !5618, atomGroup: 6, atomRank: 2)
!5621 = !DILocation(line: 1922, column: 22, scope: !5618, atomGroup: 6, atomRank: 1)
!5622 = !DILocation(line: 1923, column: 40, scope: !5618)
!5623 = !DILocation(line: 1923, column: 13, scope: !5618)
!5624 = !DILocation(line: 1924, column: 31, scope: !5618)
!5625 = !DILocation(line: 1924, column: 27, scope: !5618)
!5626 = !DILocation(line: 1924, column: 51, scope: !5618)
!5627 = !DILocation(line: 1924, column: 13, scope: !5618)
!5628 = !DILocation(line: 1925, column: 9, scope: !5618)
!5629 = !DILocation(line: 1926, column: 13, scope: !5630)
!5630 = distinct !DILexicalBlock(scope: !5614, file: !3, line: 1926, column: 13)
!5631 = !DILocation(line: 1926, column: 13, scope: !5630, atomGroup: 7, atomRank: 2)
!5632 = !DILocation(line: 1926, column: 13, scope: !5630, atomGroup: 7, atomRank: 1)
!5633 = !DILocation(line: 1927, column: 16, scope: !5634)
!5634 = distinct !DILexicalBlock(scope: !5630, file: !3, line: 1926, column: 42)
!5635 = !DILocation(line: 1927, column: 21, scope: !5634, atomGroup: 8, atomRank: 1)
!5636 = !DILocation(line: 1928, column: 16, scope: !5634)
!5637 = !DILocation(line: 1928, column: 22, scope: !5634)
!5638 = !DILocation(line: 1928, column: 22, scope: !5634, atomGroup: 9, atomRank: 2)
!5639 = !DILocation(line: 1928, column: 22, scope: !5634, atomGroup: 9, atomRank: 1)
!5640 = !DILocation(line: 1930, column: 22, scope: !5641, atomGroup: 10, atomRank: 1)
!5641 = distinct !DILexicalBlock(scope: !5614, file: !3, line: 1930, column: 13)
!5642 = !DILocation(line: 1930, column: 16, scope: !5641)
!5643 = !DILocation(line: 1930, column: 22, scope: !5641)
!5644 = !DILocation(line: 1930, column: 22, scope: !5641, atomGroup: 10, atomRank: 2)
!5645 = !DILocation(line: 1931, column: 16, scope: !5646)
!5646 = distinct !DILexicalBlock(scope: !5641, file: !3, line: 1930, column: 31)
!5647 = !DILocation(line: 1931, column: 21, scope: !5646)
!5648 = !DILocation(line: 1931, column: 21, scope: !5646, atomGroup: 11, atomRank: 2)
!5649 = !DILocation(line: 1931, column: 21, scope: !5646, atomGroup: 11, atomRank: 1)
!5650 = !DILocation(line: 1932, column: 25, scope: !5651, atomGroup: 12, atomRank: 2)
!5651 = distinct !DILexicalBlock(scope: !5646, file: !3, line: 1932, column: 17)
!5652 = !DILocation(line: 1932, column: 25, scope: !5651, atomGroup: 12, atomRank: 1)
!5653 = !DILocation(line: 1933, column: 25, scope: !5654, atomGroup: 13, atomRank: 1)
!5654 = distinct !DILexicalBlock(scope: !5651, file: !3, line: 1932, column: 42)
!5655 = !DILocation(line: 1934, column: 13, scope: !5654)
!5656 = !DILocation(line: 1937, column: 12, scope: !5586)
!5657 = !DILocation(line: 1937, column: 12, scope: !5586, atomGroup: 14, atomRank: 2)
!5658 = !DILocation(line: 1938, column: 11, scope: !5586, atomGroup: 15, atomRank: 3)
!5659 = !DILocation(line: 1938, column: 9, scope: !5586, atomGroup: 15, atomRank: 2)
!5660 = !DILocation(line: 1939, column: 11, scope: !5586, atomGroup: 16, atomRank: 3)
!5661 = !DILocation(line: 1939, column: 9, scope: !5586, atomGroup: 16, atomRank: 2)
!5662 = !DILocation(line: 1940, column: 11, scope: !5586, atomGroup: 17, atomRank: 3)
!5663 = !DILocation(line: 1940, column: 9, scope: !5586, atomGroup: 17, atomRank: 2)
!5664 = !DILocation(line: 1941, column: 48, scope: !5586)
!5665 = !DILocation(line: 1941, column: 5, scope: !5586)
!5666 = !DILocation(line: 1942, column: 48, scope: !5586)
!5667 = !DILocation(line: 1942, column: 5, scope: !5586)
!5668 = !DILocation(line: 1943, column: 48, scope: !5586)
!5669 = !DILocation(line: 1943, column: 5, scope: !5586)
!5670 = !DILocation(line: 1944, column: 5, scope: !5586)
!5671 = !DILocation(line: 1945, column: 30, scope: !5586)
!5672 = !DILocation(line: 1945, column: 26, scope: !5586)
!5673 = !DILocation(line: 1945, column: 5, scope: !5586)
!5674 = !DILocation(line: 1946, column: 1, scope: !5586)
!5675 = !DILocation(line: 1946, column: 1, scope: !5586, atomGroup: 18, atomRank: 1)
!5676 = distinct !DISubprogram(name: "EftShotTech_UpdateSubs", scope: !3, file: !3, line: 1949, type: !517, scopeLine: 1949, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !87, retainedNodes: !5677, keyInstructions: true)
!5677 = !{!5678, !5679, !5680, !5681, !5682, !5685, !5686, !5687, !5688, !5689}
!5678 = !DILocalVariable(name: "task", arg: 1, scope: !5676, file: !3, line: 1949, type: !9)
!5679 = !DILocalVariable(name: "w", scope: !5676, file: !3, line: 1950, type: !253)
!5680 = !DILocalVariable(name: "src", scope: !5676, file: !3, line: 1951, type: !143)
!5681 = !DILocalVariable(name: "opp", scope: !5676, file: !3, line: 1952, type: !6)
!5682 = !DILocalVariable(name: "n", scope: !5683, file: !3, line: 1955, type: !6)
!5683 = distinct !DILexicalBlock(scope: !5684, file: !3, line: 1954, column: 38)
!5684 = distinct !DILexicalBlock(scope: !5676, file: !3, line: 1954, column: 9)
!5685 = !DILocalVariable(name: "def", scope: !5683, file: !3, line: 1956, type: !158)
!5686 = !DILocalVariable(name: "kind", scope: !5683, file: !3, line: 1957, type: !6)
!5687 = !DILocalVariable(name: "subArg", scope: !5683, file: !3, line: 1958, type: !6)
!5688 = !DILocalVariable(name: "angle", scope: !5683, file: !3, line: 1959, type: !96)
!5689 = !DILocalVariable(name: "i", scope: !5690, file: !3, line: 1968, type: !6)
!5690 = distinct !DILexicalBlock(scope: !5691, file: !3, line: 1967, column: 39)
!5691 = distinct !DILexicalBlock(scope: !5676, file: !3, line: 1967, column: 9)
!5692 = !DILocation(line: 0, scope: !5676)
!5693 = !DILocation(line: 1950, column: 45, scope: !5676)
!5694 = !DILocation(line: 1950, column: 45, scope: !5676, atomGroup: 1, atomRank: 2)
!5695 = !DILocation(line: 1951, column: 39, scope: !5676)
!5696 = !DILocation(line: 1951, column: 39, scope: !5676, atomGroup: 2, atomRank: 2)
!5697 = !DILocation(line: 1952, column: 48, scope: !5676)
!5698 = !DILocation(line: 1952, column: 15, scope: !5676, atomGroup: 3, atomRank: 2)
!5699 = !DILocation(line: 1954, column: 9, scope: !5684)
!5700 = !DILocation(line: 1954, column: 9, scope: !5684, atomGroup: 4, atomRank: 2)
!5701 = !DILocation(line: 1954, column: 9, scope: !5684, atomGroup: 4, atomRank: 1)
!5702 = !DILocation(line: 1955, column: 20, scope: !5683)
!5703 = !DILocation(line: 1955, column: 20, scope: !5683, atomGroup: 5, atomRank: 2)
!5704 = !DILocation(line: 0, scope: !5683)
!5705 = !DILocation(line: 1956, column: 45, scope: !5683)
!5706 = !DILocation(line: 1956, column: 45, scope: !5683, atomGroup: 6, atomRank: 2)
!5707 = !DILocation(line: 1957, column: 25, scope: !5683)
!5708 = !DILocation(line: 1957, column: 20, scope: !5683)
!5709 = !DILocation(line: 1957, column: 20, scope: !5683, atomGroup: 7, atomRank: 3)
!5710 = !DILocation(line: 1958, column: 27, scope: !5683)
!5711 = !DILocation(line: 1958, column: 27, scope: !5683, atomGroup: 8, atomRank: 3)
!5712 = !DILocation(line: 1959, column: 44, scope: !5683)
!5713 = !DILocation(line: 1959, column: 39, scope: !5683)
!5714 = !DILocation(line: 1959, column: 56, scope: !5683)
!5715 = !DILocation(line: 1959, column: 72, scope: !5683)
!5716 = !DILocation(line: 1959, column: 21, scope: !5683, atomGroup: 9, atomRank: 2)
!5717 = !DILocation(line: 1961, column: 18, scope: !5718, atomGroup: 10, atomRank: 2)
!5718 = distinct !DILexicalBlock(scope: !5683, file: !3, line: 1961, column: 13)
!5719 = !DILocation(line: 1961, column: 18, scope: !5718, atomGroup: 10, atomRank: 1)
!5720 = !DILocation(line: 1957, column: 20, scope: !5683, atomGroup: 7, atomRank: 2)
!5721 = !DILocation(line: 1958, column: 22, scope: !5683, atomGroup: 8, atomRank: 2)
!5722 = !DILocation(line: 1962, column: 47, scope: !5723)
!5723 = distinct !DILexicalBlock(scope: !5718, file: !3, line: 1961, column: 24)
!5724 = !DILocation(line: 1962, column: 26, scope: !5723, atomGroup: 11, atomRank: 3)
!5725 = !DILocation(line: 1962, column: 26, scope: !5723, atomGroup: 11, atomRank: 2)
!5726 = !DILocation(line: 1962, column: 16, scope: !5723)
!5727 = !DILocation(line: 1962, column: 13, scope: !5723)
!5728 = !DILocation(line: 1962, column: 24, scope: !5723, atomGroup: 11, atomRank: 1)
!5729 = !DILocation(line: 1963, column: 16, scope: !5723)
!5730 = !DILocation(line: 1963, column: 22, scope: !5723)
!5731 = !DILocation(line: 1963, column: 22, scope: !5723, atomGroup: 12, atomRank: 2)
!5732 = !DILocation(line: 1963, column: 22, scope: !5723, atomGroup: 12, atomRank: 1)
!5733 = !DILocation(line: 1964, column: 9, scope: !5723)
!5734 = !DILocation(line: 1965, column: 20, scope: !5683)
!5735 = !DILocation(line: 1965, column: 20, scope: !5683, atomGroup: 13, atomRank: 2)
!5736 = !DILocation(line: 1965, column: 20, scope: !5683, atomGroup: 13, atomRank: 1)
!5737 = !DILocation(line: 1966, column: 5, scope: !5683)
!5738 = !DILocation(line: 1967, column: 9, scope: !5691)
!5739 = !DILocation(line: 1967, column: 9, scope: !5691, atomGroup: 14, atomRank: 2)
!5740 = !DILocation(line: 1967, column: 9, scope: !5691, atomGroup: 14, atomRank: 1)
!5741 = !DILocation(line: 0, scope: !5690)
!5742 = !DILocation(line: 1973, column: 16, scope: !5743)
!5743 = distinct !DILexicalBlock(scope: !5690, file: !3, line: 1973, column: 13)
!5744 = !DILocation(line: 1973, column: 22, scope: !5743)
!5745 = !DILocation(line: 1973, column: 22, scope: !5743, atomGroup: 18, atomRank: 2)
!5746 = !DILocation(line: 1973, column: 22, scope: !5743, atomGroup: 18, atomRank: 1)
!5747 = !DILocation(line: 1968, column: 20, scope: !5690)
!5748 = !DILocation(line: 1970, column: 15, scope: !5749, atomGroup: 16, atomRank: 1)
!5749 = distinct !DILexicalBlock(scope: !5690, file: !3, line: 1970, column: 13)
!5750 = !DILocation(line: 1974, column: 28, scope: !5751)
!5751 = distinct !DILexicalBlock(scope: !5743, file: !3, line: 1973, column: 33)
!5752 = !DILocation(line: 1974, column: 13, scope: !5751)
!5753 = !DILocation(line: 1975, column: 24, scope: !5751, atomGroup: 19, atomRank: 1)
!5754 = !DILocation(line: 1976, column: 22, scope: !5751)
!5755 = !DILocation(line: 1976, column: 22, scope: !5751, atomGroup: 20, atomRank: 2)
!5756 = !DILocation(line: 1976, column: 22, scope: !5751, atomGroup: 20, atomRank: 1)
!5757 = !DILocation(line: 1977, column: 9, scope: !5751)
!5758 = !DILocation(line: 1979, column: 1, scope: !5676, atomGroup: 21, atomRank: 1)
!5759 = !DISubprogram(name: "EftStreak_Start", scope: !3, file: !3, line: 111, type: !5760, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5760 = !DISubroutineType(types: !5761)
!5761 = !{!558, !6, !6, !6, !96}
!5762 = !DISubprogram(name: "EftStreak_Stop", scope: !3, file: !3, line: 112, type: !1228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5763 = !DISubprogram(name: "Port_BloodReviewEnabled", scope: !398, file: !398, line: 22, type: !5764, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5764 = !DISubroutineType(types: !5765)
!5765 = !{!8, !8}

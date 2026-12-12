; ModuleID = '/src/src/battle/eft_u_b.c'
source_filename = "/src/src/battle/eft_u_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftUPtclTex = type { i64, i64 }
%struct.Vec4 = type { float, float, float, float }
%union.EftUVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.EftUPtcl = type { %union.EftUVec, %union.EftUVec, %union.EftUVec, %union.EftUVec, %union.EftUVec, %union.EftUVec, float, float, float, float, %union.EftUVec, %union.EftUVec, %union.EftUVec, i32, float, float, float, float, float, float, float, float, float, float, [3 x float], float, [3 x float], float, [3 x float], float, float, float, float, float, float, float, float, float, i32, i32, [3 x i32] }
%struct.EftUMtx = type { [4 x [4 x float]] }
%union.EftVVec = type { %struct.anon.0 }
%struct.anon.0 = type { float, float, float, float }
%struct.EftVIVec = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftVVert = type { %union.EftVVec, %union.EftVVec, %union.EftVVec }
%struct.EftPtclArg = type { %union.EftVVec, %union.EftVVec, i32, i32, float, float, i32, i32, i32, i32 }

@gEftPtcl = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gEftPtclList = external local_unnamed_addr global i32, align 4
@gEftPtclClass = external global [6 x i32], align 16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftPtcl_PickTexture(ptr noundef writeonly captures(none) initializes((36, 40), (552, 584)) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !314 {
    #dbg_value(ptr %0, !576, !DIExpression(), !580)
    #dbg_value(ptr %1, !577, !DIExpression(), !580)
    #dbg_value(i32 %2, !578, !DIExpression(), !580)
    #dbg_value(i32 %3, !579, !DIExpression(), !580)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 552, !dbg !581
  %6 = sext i32 %2 to i64, !dbg !582
  %7 = getelementptr inbounds %struct.EftUPtclTex, ptr %1, i64 %6, !dbg !582
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %7, i64 16, i1 false), !dbg !583
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !584
  %9 = sext i32 %3 to i64, !dbg !585
  %10 = getelementptr inbounds %struct.EftUPtclTex, ptr %1, i64 %9, !dbg !585
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, ptr noundef nonnull align 8 dereferenceable(16) %10, i64 16, i1 false), !dbg !586
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !587
  store i32 %3, ptr %11, align 4, !dbg !588
  ret void, !dbg !589
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_UploadTexture(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !590 {
    #dbg_value(ptr %0, !594, !DIExpression(), !596)
    #dbg_value(ptr %1, !595, !DIExpression(), !596)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !597
  %4 = load ptr addrspace(271), ptr %3, align 16, !dbg !597
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 260, !dbg !599
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !599
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !600
  %8 = load i32, ptr %7, align 4, !dbg !600
  %9 = shl nuw i32 1, %8, !dbg !601
  %10 = and i32 %9, %6, !dbg !602
  %11 = icmp eq i32 %10, 0, !dbg !603
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !604
  br i1 %11, label %13, label %30, !dbg !605

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 552, !dbg !606
  %15 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %14, i32 noundef 1, i32 noundef 0) #10, !dbg !608
  store i64 %15, ptr %12, align 8, !dbg !609
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !610
  %17 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %16) #10, !dbg !611
  %18 = shl i64 %17, 37, !dbg !612
  %19 = load i64, ptr %12, align 8, !dbg !613
  %20 = or i64 %19, %18, !dbg !614
  store i64 %20, ptr %12, align 8, !dbg !615
  %21 = load ptr addrspace(271), ptr %3, align 16, !dbg !616
  %22 = load i32, ptr %7, align 4, !dbg !617
  %23 = getelementptr inbounds %struct.EftUPtclTex, ptr addrspace(271) %21, i32 %22, !dbg !618
  store i64 %20, ptr addrspace(271) %23, align 8, !dbg !619
  %24 = load i32, ptr %7, align 4, !dbg !620
  %25 = shl nuw i32 1, %24, !dbg !621
  %26 = load ptr addrspace(271), ptr %3, align 16, !dbg !622
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 260, !dbg !623
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !624
  %29 = or i32 %28, %25, !dbg !625
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !626
  br label %33, !dbg !627

30:                                               ; preds = %2
  %31 = getelementptr inbounds %struct.EftUPtclTex, ptr addrspace(271) %4, i32 %8, !dbg !628
  %32 = load i64, ptr addrspace(271) %31, align 8, !dbg !630
  store i64 %32, ptr %12, align 8, !dbg !631
  br label %33

33:                                               ; preds = %30, %13
  ret void, !dbg !632
}

; Function Attrs: noimplicitfloat
declare !dbg !633 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !636 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_SetKey(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #2 !dbg !639 {
    #dbg_value(ptr %0, !644, !DIExpression(), !653)
    #dbg_value(ptr %1, !645, !DIExpression(), !653)
    #dbg_value(i32 %2, !646, !DIExpression(), !653)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !654
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !655
    #dbg_value(ptr addrspace(271) %5, !650, !DIExpression(), !653)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !656
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !657
    #dbg_value(ptr addrspace(271) %7, !651, !DIExpression(), !653)
  %8 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %5, i32 %2, !dbg !658
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !659
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %9) #10, !dbg !660
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !661
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !662
  %12 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %11, i32 %2, !dbg !663
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !664
  tail call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef %13) #10, !dbg !665
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !666
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !667
  %16 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %15, i32 %2, !dbg !668
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !669
  tail call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef %17) #10, !dbg !670
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !671
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !672
  %20 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %19, i32 %2, !dbg !673
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !674
  tail call void @Vec4_Copy(ptr noundef nonnull %18, ptr noundef %21) #10, !dbg !675
    #dbg_value(i32 0, !652, !DIExpression(), !653)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192
  %23 = getelementptr inbounds [2 x float], ptr addrspace(271) %22, i32 %2
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 216
  %25 = getelementptr inbounds [2 x float], ptr addrspace(271) %24, i32 %2
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240
  %27 = getelementptr inbounds [2 x float], ptr addrspace(271) %26, i32 %2
    #dbg_value(i64 0, !652, !DIExpression(), !653)
  %28 = load float, ptr addrspace(271) %23, align 4, !dbg !676
    #dbg_value(float %28, !647, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !653)
  %29 = load float, ptr addrspace(271) %25, align 4, !dbg !679
    #dbg_value(float %29, !648, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !653)
  %30 = load float, ptr addrspace(271) %27, align 4, !dbg !680
    #dbg_value(float %30, !649, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !653)
    #dbg_value(i64 1, !652, !DIExpression(), !653)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !681
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !682
    #dbg_value(float %32, !647, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !653)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !683
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !684
    #dbg_value(float %34, !648, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !653)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !685
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !686
    #dbg_value(float %36, !649, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !653)
    #dbg_value(i64 2, !652, !DIExpression(), !653)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !687
  store float %28, ptr %37, align 16, !dbg !688
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !689
  store float %29, ptr %38, align 4, !dbg !690
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !691
  store float %30, ptr %39, align 8, !dbg !692
  %40 = fsub float %32, %28, !dbg !693
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !694
  store float %40, ptr %41, align 4, !dbg !695
  %42 = fsub float %34, %29, !dbg !696
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !697
  store float %42, ptr %43, align 16, !dbg !698
  %44 = fsub float %36, %30, !dbg !699
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !700
  store float %44, ptr %45, align 4, !dbg !701
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 264, !dbg !702
  %47 = getelementptr inbounds float, ptr addrspace(271) %46, i32 %2, !dbg !703
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !703
  %49 = fmul float %48, 3.000000e+01, !dbg !704
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !705
  store float %49, ptr %50, align 8, !dbg !706
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !707
  %52 = getelementptr inbounds i16, ptr addrspace(271) %51, i32 %2, !dbg !708
  %53 = load i16, ptr addrspace(271) %52, align 2, !dbg !709
  %54 = sitofp i16 %53 to float, !dbg !710
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !711
  store float %54, ptr %55, align 4, !dbg !712
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 34, !dbg !713
  %57 = getelementptr inbounds i16, ptr addrspace(271) %56, i32 %2, !dbg !714
  %58 = load i16, ptr addrspace(271) %57, align 2, !dbg !715
  %59 = sitofp i16 %58 to float, !dbg !716
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !717
  store float %59, ptr %60, align 16, !dbg !718
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !719
  %62 = getelementptr inbounds float, ptr addrspace(271) %61, i32 %2, !dbg !720
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !720
  %64 = fmul float %63, 3.000000e+01, !dbg !721
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !722
  store float %64, ptr %65, align 4, !dbg !723
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 52, !dbg !724
  %67 = getelementptr inbounds float, ptr addrspace(271) %66, i32 %2, !dbg !725
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !725
  %69 = fmul float %68, 3.000000e+01, !dbg !726
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !727
  store float %69, ptr %70, align 8, !dbg !728
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !729
  %72 = getelementptr inbounds float, ptr addrspace(271) %71, i32 %2, !dbg !730
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !730
  %74 = fmul float %73, 3.000000e+01, !dbg !731
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !732
  store float %74, ptr %75, align 4, !dbg !733
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 76, !dbg !734
  %77 = getelementptr inbounds float, ptr addrspace(271) %76, i32 %2, !dbg !735
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !736
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !737
  store float %78, ptr %79, align 16, !dbg !738
    #dbg_value(i32 0, !652, !DIExpression(), !653)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 88
  %81 = getelementptr inbounds [3 x float], ptr addrspace(271) %80, i32 %2
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 116
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 124
  %84 = getelementptr inbounds [3 x float], ptr addrspace(271) %83, i32 %2
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 128
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160
  %87 = getelementptr inbounds [3 x float], ptr addrspace(271) %86, i32 %2
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 140
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 196
  %90 = getelementptr inbounds [3 x float], ptr addrspace(271) %89, i32 %2
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 152
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 232
  %93 = getelementptr inbounds [3 x float], ptr addrspace(271) %92, i32 %2
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 164
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 268
  %96 = getelementptr inbounds [3 x float], ptr addrspace(271) %95, i32 %2
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 176
    #dbg_value(i64 0, !652, !DIExpression(), !653)
  %98 = load float, ptr addrspace(271) %81, align 4, !dbg !739
  store float %98, ptr %82, align 4, !dbg !742
  %99 = load float, ptr addrspace(271) %84, align 4, !dbg !743
  store float %99, ptr %85, align 16, !dbg !744
  %100 = load float, ptr addrspace(271) %87, align 4, !dbg !745
  store float %100, ptr %88, align 4, !dbg !746
  %101 = load float, ptr addrspace(271) %90, align 4, !dbg !747
  store float %101, ptr %91, align 8, !dbg !748
  %102 = load float, ptr addrspace(271) %93, align 4, !dbg !749
  store float %102, ptr %94, align 4, !dbg !750
  %103 = load float, ptr addrspace(271) %96, align 4, !dbg !751
  store float %103, ptr %97, align 16, !dbg !752
    #dbg_value(i64 1, !652, !DIExpression(), !653)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 4, !dbg !753
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !754
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !755
  store float %105, ptr %106, align 8, !dbg !756
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 4, !dbg !757
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !758
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !759
  store float %108, ptr %109, align 4, !dbg !760
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 4, !dbg !761
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !762
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !763
  store float %111, ptr %112, align 16, !dbg !764
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 4, !dbg !765
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !766
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !767
  store float %114, ptr %115, align 4, !dbg !768
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4, !dbg !769
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !770
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !771
  store float %117, ptr %118, align 8, !dbg !772
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 4, !dbg !773
  %120 = load float, ptr addrspace(271) %119, align 4, !dbg !774
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !775
  store float %120, ptr %121, align 4, !dbg !776
    #dbg_value(i64 2, !652, !DIExpression(), !653)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 8, !dbg !753
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !777
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !755
  store float %123, ptr %124, align 4, !dbg !778
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 8, !dbg !757
  %126 = load float, ptr addrspace(271) %125, align 4, !dbg !779
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !759
  store float %126, ptr %127, align 8, !dbg !780
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 8, !dbg !761
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !781
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !763
  store float %129, ptr %130, align 4, !dbg !782
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 8, !dbg !765
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !783
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !767
  store float %132, ptr %133, align 16, !dbg !784
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 8, !dbg !769
  %135 = load float, ptr addrspace(271) %134, align 4, !dbg !785
  %136 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !771
  store float %135, ptr %136, align 4, !dbg !786
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 8, !dbg !773
  %138 = load float, ptr addrspace(271) %137, align 4, !dbg !787
  %139 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !775
  store float %138, ptr %139, align 8, !dbg !788
    #dbg_value(i64 3, !652, !DIExpression(), !653)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 304, !dbg !789
  %141 = getelementptr inbounds float, ptr addrspace(271) %140, i32 %2, !dbg !790
  %142 = load float, ptr addrspace(271) %141, align 4, !dbg !791
    #dbg_value(float %142, !647, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !653)
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 316, !dbg !792
  %144 = getelementptr inbounds float, ptr addrspace(271) %143, i32 %2, !dbg !793
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !794
    #dbg_value(float %145, !647, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !653)
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !795
  store float %142, ptr %146, align 4, !dbg !796
  %147 = fsub float %145, %142, !dbg !797
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !798
  store float %147, ptr %148, align 16, !dbg !799
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 328, !dbg !800
  %150 = getelementptr inbounds float, ptr addrspace(271) %149, i32 %2, !dbg !801
  %151 = load float, ptr addrspace(271) %150, align 4, !dbg !801
  %152 = fmul float %151, 3.000000e+01, !dbg !802
  %153 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !803
  store float %152, ptr %153, align 4, !dbg !804
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 340, !dbg !805
  %155 = getelementptr inbounds float, ptr addrspace(271) %154, i32 %2, !dbg !806
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !807
    #dbg_value(float %156, !647, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !653)
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 352, !dbg !808
  %158 = getelementptr inbounds float, ptr addrspace(271) %157, i32 %2, !dbg !809
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !810
    #dbg_value(float %159, !647, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !653)
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !811
  store float %156, ptr %160, align 8, !dbg !812
  %161 = fsub float %159, %156, !dbg !813
  %162 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !814
  store float %161, ptr %162, align 4, !dbg !815
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 364, !dbg !816
  %164 = getelementptr inbounds float, ptr addrspace(271) %163, i32 %2, !dbg !817
  %165 = load float, ptr addrspace(271) %164, align 4, !dbg !817
  %166 = fmul float %165, 3.000000e+01, !dbg !818
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !819
  store float %166, ptr %167, align 16, !dbg !820
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 544, !dbg !821
  %169 = getelementptr inbounds float, ptr addrspace(271) %168, i32 %2, !dbg !822
  %170 = load float, ptr addrspace(271) %169, align 4, !dbg !822
  %171 = fmul float %170, 3.000000e+01, !dbg !823
  %172 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !824
  store float %171, ptr %172, align 4, !dbg !825
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 556, !dbg !826
  %174 = getelementptr inbounds float, ptr addrspace(271) %173, i32 %2, !dbg !827
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !827
  %176 = fmul float %175, 3.000000e+01, !dbg !828
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !829
  store float %176, ptr %177, align 16, !dbg !830
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 376, !dbg !831
  %179 = getelementptr inbounds float, ptr addrspace(271) %178, i32 %2, !dbg !832
  %180 = load float, ptr addrspace(271) %179, align 4, !dbg !833
  %181 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !834
  store float %180, ptr %181, align 4, !dbg !835
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 388, !dbg !836
  %183 = getelementptr inbounds float, ptr addrspace(271) %182, i32 %2, !dbg !837
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !838
  %185 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !839
  store float %184, ptr %185, align 8, !dbg !840
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 400, !dbg !841
  %187 = getelementptr inbounds float, ptr addrspace(271) %186, i32 %2, !dbg !842
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !843
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !844
  store float %188, ptr %189, align 4, !dbg !845
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 412, !dbg !846
  %191 = getelementptr inbounds float, ptr addrspace(271) %190, i32 %2, !dbg !847
  %192 = load float, ptr addrspace(271) %191, align 4, !dbg !848
  %193 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !849
  store float %192, ptr %193, align 16, !dbg !850
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 424, !dbg !851
  %195 = getelementptr inbounds float, ptr addrspace(271) %194, i32 %2, !dbg !852
  %196 = load float, ptr addrspace(271) %195, align 4, !dbg !853
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !854
  store float %196, ptr %197, align 4, !dbg !855
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 436, !dbg !856
  %199 = getelementptr inbounds float, ptr addrspace(271) %198, i32 %2, !dbg !857
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !858
  %201 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !859
  store float %200, ptr %201, align 8, !dbg !860
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 448, !dbg !861
  %203 = getelementptr inbounds float, ptr addrspace(271) %202, i32 %2, !dbg !862
  %204 = load float, ptr addrspace(271) %203, align 4, !dbg !863
  %205 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !864
  store float %204, ptr %205, align 4, !dbg !865
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 460, !dbg !866
  %207 = getelementptr inbounds float, ptr addrspace(271) %206, i32 %2, !dbg !867
  %208 = load float, ptr addrspace(271) %207, align 4, !dbg !867
  %209 = fmul float %208, 0x400921FB40000000, !dbg !868
  %210 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !869
  store float %209, ptr %210, align 16, !dbg !870
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 472, !dbg !871
  %212 = getelementptr inbounds float, ptr addrspace(271) %211, i32 %2, !dbg !872
  %213 = load float, ptr addrspace(271) %212, align 4, !dbg !872
  %214 = fmul float %213, 0x400921FB40000000, !dbg !873
  %215 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !874
  store float %214, ptr %215, align 4, !dbg !875
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 484, !dbg !876
  %217 = getelementptr inbounds float, ptr addrspace(271) %216, i32 %2, !dbg !877
  %218 = load float, ptr addrspace(271) %217, align 4, !dbg !877
  %219 = fmul float %218, 0x400921FB40000000, !dbg !878
  %220 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !879
  store float %219, ptr %220, align 8, !dbg !880
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 496, !dbg !881
  %222 = getelementptr inbounds float, ptr addrspace(271) %221, i32 %2, !dbg !882
  %223 = load float, ptr addrspace(271) %222, align 4, !dbg !882
  %224 = fmul float %223, 0x400921FB40000000, !dbg !883
  %225 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !884
  store float %224, ptr %225, align 4, !dbg !885
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 508, !dbg !886
  %227 = getelementptr inbounds float, ptr addrspace(271) %226, i32 %2, !dbg !887
  %228 = load float, ptr addrspace(271) %227, align 4, !dbg !888
  %229 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !889
  store float %228, ptr %229, align 16, !dbg !890
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 520, !dbg !891
  %231 = getelementptr inbounds float, ptr addrspace(271) %230, i32 %2, !dbg !892
  %232 = load float, ptr addrspace(271) %231, align 4, !dbg !893
  %233 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !894
  store float %232, ptr %233, align 4, !dbg !895
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 532, !dbg !896
  %235 = getelementptr inbounds float, ptr addrspace(271) %234, i32 %2, !dbg !897
  %236 = load float, ptr addrspace(271) %235, align 4, !dbg !898
  %237 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !899
  store float %236, ptr %237, align 8, !dbg !900
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 568, !dbg !901
  %239 = getelementptr inbounds float, ptr addrspace(271) %238, i32 %2, !dbg !902
  %240 = load float, ptr addrspace(271) %239, align 4, !dbg !902
  %241 = fmul float %240, 0x400921FB40000000, !dbg !903
  %242 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !904
  store float %241, ptr %242, align 4, !dbg !905
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 580, !dbg !906
  %244 = getelementptr inbounds float, ptr addrspace(271) %243, i32 %2, !dbg !907
  %245 = load float, ptr addrspace(271) %244, align 4, !dbg !907
  %246 = fmul float %245, 0x400921FB40000000, !dbg !908
  %247 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !909
  store float %246, ptr %247, align 8, !dbg !910
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 592, !dbg !911
  %249 = getelementptr inbounds float, ptr addrspace(271) %248, i32 %2, !dbg !912
  %250 = load float, ptr addrspace(271) %249, align 4, !dbg !912
  %251 = fmul float %250, 0x400921FB40000000, !dbg !913
  %252 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !914
  store float %251, ptr %252, align 4, !dbg !915
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 604, !dbg !916
  %254 = getelementptr inbounds float, ptr addrspace(271) %253, i32 %2, !dbg !917
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !917
  %256 = fmul float %255, 0x400921FB40000000, !dbg !918
  %257 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !919
  store float %256, ptr %257, align 16, !dbg !920
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 616, !dbg !921
  %259 = getelementptr inbounds float, ptr addrspace(271) %258, i32 %2, !dbg !922
  %260 = load float, ptr addrspace(271) %259, align 4, !dbg !922
  %261 = fmul float %260, 0x400921FB40000000, !dbg !923
  %262 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !924
  store float %261, ptr %262, align 4, !dbg !925
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 628, !dbg !926
  %264 = getelementptr inbounds float, ptr addrspace(271) %263, i32 %2, !dbg !927
  %265 = load float, ptr addrspace(271) %264, align 4, !dbg !927
  %266 = fmul float %265, 0x400921FB40000000, !dbg !928
  %267 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !929
  store float %266, ptr %267, align 8, !dbg !930
  ret void, !dbg !931
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: noimplicitfloat
declare !dbg !932 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_BlendKeys(ptr noundef %0) local_unnamed_addr #2 !dbg !936 {
  %2 = alloca %union.EftUVec, align 16, !DIAssignID !953
    #dbg_assign(i1 poison, !941, !DIExpression(), !953, ptr %2, !DIExpression(), !954)
    #dbg_value(ptr %0, !940, !DIExpression(), !954)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !955
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !956
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !957
    #dbg_value(ptr addrspace(271) %4, !947, !DIExpression(), !954)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !958
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !959
    #dbg_value(ptr addrspace(271) %6, !949, !DIExpression(), !954)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !960
  %8 = load ptr addrspace(271), ptr %7, align 8, !dbg !961
    #dbg_value(ptr addrspace(271) %8, !950, !DIExpression(), !954)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 524, !dbg !962
  %10 = load float, ptr %9, align 4, !dbg !962
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 532, !dbg !964
  %12 = load float, ptr %11, align 4, !dbg !964
  %13 = fcmp olt float %10, %12, !dbg !965
  br i1 %13, label %14, label %16, !dbg !966

14:                                               ; preds = %1
  %15 = fdiv float %10, %12, !dbg !967
    #dbg_value(float %15, !951, !DIExpression(), !954)
    #dbg_value(i32 0, !945, !DIExpression(), !954)
    #dbg_value(i32 1, !946, !DIExpression(), !954)
  br label %22, !dbg !969

16:                                               ; preds = %1
  %17 = fsub float %10, %12, !dbg !970
    #dbg_value(float %17, !951, !DIExpression(), !954)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !972
  %19 = load float, ptr %18, align 16, !dbg !972
  %20 = fsub float %19, %12, !dbg !973
  %21 = fdiv float %17, %20, !dbg !974
    #dbg_value(float %21, !951, !DIExpression(), !954)
    #dbg_value(i32 1, !945, !DIExpression(), !954)
    #dbg_value(i32 2, !946, !DIExpression(), !954)
  br label %22

22:                                               ; preds = %16, %14
  %23 = phi i32 [ 1, %14 ], [ 2, %16 ], !dbg !975
  %24 = phi i32 [ 0, %14 ], [ 1, %16 ], !dbg !975
  %25 = phi float [ %15, %14 ], [ %21, %16 ], !dbg !975
    #dbg_value(float %25, !951, !DIExpression(), !954)
    #dbg_value(i64 poison, !945, !DIExpression(), !954)
    #dbg_value(i64 poison, !946, !DIExpression(), !954)
  %26 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %8, i32 %23, !dbg !976
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !977
  %28 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %8, i32 %24, !dbg !978
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !979
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %27, ptr noundef %29) #10, !dbg !980
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %25) #10, !dbg !981
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef %29, ptr noundef nonnull %2) #10, !dbg !982
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !983
  %31 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %30, i32 %23, !dbg !984
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !985
  %33 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %30, i32 %24, !dbg !986
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !987
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %32, ptr noundef %34) #10, !dbg !988
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %25) #10, !dbg !989
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !990
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !991
  call void @Vec4_Add(ptr noundef %36, ptr noundef %34, ptr noundef nonnull %2) #10, !dbg !992
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !993
  %38 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %37, i32 %23, !dbg !994
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !995
  %40 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %37, i32 %24, !dbg !996
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !997
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %39, ptr noundef %41) #10, !dbg !998
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %25) #10, !dbg !999
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !1000
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !1001
  call void @Vec4_Add(ptr noundef %43, ptr noundef %41, ptr noundef nonnull %2) #10, !dbg !1002
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 144, !dbg !1003
  %45 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %44, i32 %23, !dbg !1004
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !1005
  %47 = getelementptr inbounds nuw %struct.Vec4, ptr addrspace(271) %44, i32 %24, !dbg !1006
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1007
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %46, ptr noundef %48) #10, !dbg !1008
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %25) #10, !dbg !1009
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !1010
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1011
  call void @Vec4_Add(ptr noundef %50, ptr noundef %48, ptr noundef nonnull %2) #10, !dbg !1012
    #dbg_value(i32 0, !952, !DIExpression(), !954)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 192
  %52 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %51, i32 %23
  %53 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %51, i32 %24
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 216
  %55 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %54, i32 %23
  %56 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %54, i32 %24
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 240
  %58 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %57, i32 %23
  %59 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %57, i32 %24
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 8
    #dbg_value(i64 0, !952, !DIExpression(), !954)
  %61 = load float, ptr addrspace(271) %52, align 4, !dbg !1013
  %62 = load float, ptr addrspace(271) %53, align 4, !dbg !1016
  %63 = fsub float %61, %62, !dbg !1017
    #dbg_assign(float %63, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1018, ptr %2, !DIExpression(), !954)
  %64 = load float, ptr addrspace(271) %55, align 4, !dbg !1019
  %65 = load float, ptr addrspace(271) %56, align 4, !dbg !1020
  %66 = fsub float %64, %65, !dbg !1021
    #dbg_assign(float %66, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1022, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %67 = load float, ptr addrspace(271) %58, align 4, !dbg !1023
  %68 = load float, ptr addrspace(271) %59, align 4, !dbg !1024
  %69 = fsub float %67, %68, !dbg !1025
    #dbg_assign(float %69, !941, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1026, ptr %60, !DIExpression(), !954)
  %70 = fmul float %25, %63, !dbg !1027
  %71 = fadd float %70, %62, !dbg !1028
    #dbg_value(float %71, !942, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !954)
  %72 = fmul float %25, %66, !dbg !1029
  %73 = fadd float %72, %65, !dbg !1030
    #dbg_value(float %73, !943, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !954)
  %74 = fmul float %25, %69, !dbg !1031
  %75 = fadd float %74, %68, !dbg !1032
    #dbg_value(float %75, !944, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !954)
    #dbg_value(i64 1, !952, !DIExpression(), !954)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !1013
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !1013
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !1016
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !1016
  %80 = fsub float %77, %79, !dbg !1033
    #dbg_assign(float %80, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1018, ptr %2, !DIExpression(), !954)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !1019
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !1019
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !1020
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !1020
  %85 = fsub float %82, %84, !dbg !1034
    #dbg_assign(float %85, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1022, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !1023
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !1023
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !1024
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !1024
  %90 = fsub float %87, %89, !dbg !1035
  store float %90, ptr %60, align 8, !dbg !1036, !DIAssignID !1026
    #dbg_assign(float %90, !941, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1026, ptr %60, !DIExpression(), !954)
  %91 = fmul float %25, %80, !dbg !1027
  %92 = fadd float %91, %79, !dbg !1037
    #dbg_value(float %92, !942, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !954)
  %93 = fmul float %25, %85, !dbg !1029
  %94 = fadd float %93, %84, !dbg !1038
    #dbg_value(float %94, !943, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !954)
  %95 = fmul float %25, %90, !dbg !1031
  %96 = fadd float %95, %89, !dbg !1039
    #dbg_value(float %96, !944, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !954)
    #dbg_value(i64 2, !952, !DIExpression(), !954)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !1040
  store float %71, ptr addrspace(271) %97, align 16, !dbg !1041
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 68, !dbg !1042
  store float %73, ptr addrspace(271) %98, align 4, !dbg !1043
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !1044
  store float %75, ptr addrspace(271) %99, align 8, !dbg !1045
  %100 = fsub float %92, %71, !dbg !1046
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !1047
  store float %100, ptr addrspace(271) %101, align 4, !dbg !1048
  %102 = fsub float %94, %73, !dbg !1049
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !1050
  store float %102, ptr addrspace(271) %103, align 16, !dbg !1051
  %104 = fsub float %96, %75, !dbg !1052
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !1053
  store float %104, ptr addrspace(271) %105, align 4, !dbg !1054
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 264, !dbg !1055
  %107 = getelementptr inbounds nuw float, ptr addrspace(271) %106, i32 %23, !dbg !1056
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !1056
  %109 = getelementptr inbounds nuw float, ptr addrspace(271) %106, i32 %24, !dbg !1057
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1057
  %111 = fsub float %108, %110, !dbg !1058
    #dbg_assign(float %111, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1059, ptr %2, !DIExpression(), !954)
  %112 = fmul float %25, %111, !dbg !1060
  %113 = fadd float %110, %112, !dbg !1061
  %114 = fmul float %113, 3.000000e+01, !dbg !1062
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1063
  store float %114, ptr addrspace(271) %115, align 8, !dbg !1064
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !1065
  %117 = getelementptr inbounds nuw i16, ptr addrspace(271) %116, i32 %23, !dbg !1066
  %118 = load i16, ptr addrspace(271) %117, align 2, !dbg !1066
  %119 = sext i16 %118 to i32, !dbg !1066
  %120 = getelementptr inbounds nuw i16, ptr addrspace(271) %116, i32 %24, !dbg !1067
  %121 = load i16, ptr addrspace(271) %120, align 2, !dbg !1067
  %122 = sext i16 %121 to i32, !dbg !1067
  %123 = sub nsw i32 %119, %122, !dbg !1068
  %124 = sitofp i32 %123 to float, !dbg !1069
    #dbg_assign(float %124, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1070, ptr %2, !DIExpression(), !954)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 34, !dbg !1071
  %126 = getelementptr inbounds nuw i16, ptr addrspace(271) %125, i32 %23, !dbg !1072
  %127 = load i16, ptr addrspace(271) %126, align 2, !dbg !1072
  %128 = sext i16 %127 to i32, !dbg !1072
  %129 = getelementptr inbounds nuw i16, ptr addrspace(271) %125, i32 %24, !dbg !1073
  %130 = load i16, ptr addrspace(271) %129, align 2, !dbg !1073
  %131 = sext i16 %130 to i32, !dbg !1073
  %132 = sub nsw i32 %128, %131, !dbg !1074
  %133 = sitofp i32 %132 to float, !dbg !1075
    #dbg_assign(float %133, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1076, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %134 = sitofp i16 %121 to float, !dbg !1077
  %135 = fmul float %25, %124, !dbg !1078
  %136 = fadd float %135, %134, !dbg !1079
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 92, !dbg !1080
  store float %136, ptr addrspace(271) %137, align 4, !dbg !1081
  %138 = load i16, ptr addrspace(271) %129, align 2, !dbg !1082
  %139 = sitofp i16 %138 to float, !dbg !1082
  %140 = fmul float %25, %133, !dbg !1083
  %141 = fadd float %140, %139, !dbg !1084
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !1085
  store float %141, ptr addrspace(271) %142, align 16, !dbg !1086
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !1087
  %144 = getelementptr inbounds nuw float, ptr addrspace(271) %143, i32 %23, !dbg !1088
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !1088
  %146 = getelementptr inbounds nuw float, ptr addrspace(271) %143, i32 %24, !dbg !1089
  %147 = load float, ptr addrspace(271) %146, align 4, !dbg !1089
  %148 = fsub float %145, %147, !dbg !1090
    #dbg_assign(float %148, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1091, ptr %2, !DIExpression(), !954)
  %149 = fmul float %25, %148, !dbg !1092
  %150 = fadd float %147, %149, !dbg !1093
  %151 = fmul float %150, 3.000000e+01, !dbg !1094
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !1095
  store float %151, ptr addrspace(271) %152, align 4, !dbg !1096
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 52, !dbg !1097
  %154 = getelementptr inbounds nuw float, ptr addrspace(271) %153, i32 %23, !dbg !1098
  %155 = load float, ptr addrspace(271) %154, align 4, !dbg !1098
  %156 = getelementptr inbounds nuw float, ptr addrspace(271) %153, i32 %24, !dbg !1099
  %157 = load float, ptr addrspace(271) %156, align 4, !dbg !1099
  %158 = fsub float %155, %157, !dbg !1100
    #dbg_assign(float %158, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1101, ptr %2, !DIExpression(), !954)
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !1102
  %160 = getelementptr inbounds nuw float, ptr addrspace(271) %159, i32 %23, !dbg !1103
  %161 = load float, ptr addrspace(271) %160, align 4, !dbg !1103
  %162 = getelementptr inbounds nuw float, ptr addrspace(271) %159, i32 %24, !dbg !1104
  %163 = load float, ptr addrspace(271) %162, align 4, !dbg !1104
  %164 = fsub float %161, %163, !dbg !1105
    #dbg_assign(float %164, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1106, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 76, !dbg !1107
  %166 = getelementptr inbounds nuw float, ptr addrspace(271) %165, i32 %23, !dbg !1108
  %167 = load float, ptr addrspace(271) %166, align 4, !dbg !1108
  %168 = getelementptr inbounds nuw float, ptr addrspace(271) %165, i32 %24, !dbg !1109
  %169 = load float, ptr addrspace(271) %168, align 4, !dbg !1109
  %170 = fsub float %167, %169, !dbg !1110
    #dbg_assign(float %170, !941, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1111, ptr %60, !DIExpression(), !954)
  %171 = fmul float %25, %158, !dbg !1112
  %172 = fadd float %171, %157, !dbg !1113
  %173 = fmul float %172, 3.000000e+01, !dbg !1114
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 104, !dbg !1115
  store float %173, ptr addrspace(271) %174, align 8, !dbg !1116
  %175 = load float, ptr addrspace(271) %162, align 4, !dbg !1117
  %176 = fmul float %25, %164, !dbg !1118
  %177 = fadd float %176, %175, !dbg !1119
  %178 = fmul float %177, 3.000000e+01, !dbg !1120
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !1121
  store float %178, ptr addrspace(271) %179, align 4, !dbg !1122
  %180 = load float, ptr addrspace(271) %168, align 4, !dbg !1123
  %181 = fmul float %25, %170, !dbg !1124
  %182 = fadd float %181, %180, !dbg !1125
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !1126
  store float %182, ptr addrspace(271) %183, align 16, !dbg !1127
    #dbg_value(i32 0, !952, !DIExpression(), !954)
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 268
  %187 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %186, i32 %24
  %188 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %186, i32 %23
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 232
  %190 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %189, i32 %24
  %191 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %189, i32 %23
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 140
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 196
  %195 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %194, i32 %24
  %196 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %194, i32 %23
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 160
  %198 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %197, i32 %24
  %199 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %197, i32 %23
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 116
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 124
  %203 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %202, i32 %24
  %204 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %202, i32 %23
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 88
  %206 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %205, i32 %24
  %207 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %205, i32 %23
    #dbg_value(i32 0, !952, !DIExpression(), !954)
  %208 = load float, ptr addrspace(271) %207, align 4, !dbg !1128
  %209 = load float, ptr addrspace(271) %206, align 4, !dbg !1131
  %210 = fsub float %208, %209, !dbg !1132
    #dbg_assign(float %210, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1133, ptr %2, !DIExpression(), !954)
  %211 = load float, ptr addrspace(271) %204, align 4, !dbg !1134
  %212 = load float, ptr addrspace(271) %203, align 4, !dbg !1135
  %213 = fsub float %211, %212, !dbg !1136
    #dbg_assign(float %213, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1137, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %214 = fmul float %25, %210, !dbg !1138
  %215 = fadd float %214, %209, !dbg !1139
  store float %215, ptr addrspace(271) %201, align 4, !dbg !1140
  %216 = load float, ptr addrspace(271) %203, align 4, !dbg !1141
  %217 = fmul float %25, %213, !dbg !1142
  %218 = fadd float %217, %216, !dbg !1143
  store float %218, ptr addrspace(271) %200, align 4, !dbg !1144
  %219 = load float, ptr addrspace(271) %199, align 4, !dbg !1145
  %220 = load float, ptr addrspace(271) %198, align 4, !dbg !1146
  %221 = fsub float %219, %220, !dbg !1147
    #dbg_assign(float %221, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1148, ptr %2, !DIExpression(), !954)
  %222 = load float, ptr addrspace(271) %196, align 4, !dbg !1149
  %223 = load float, ptr addrspace(271) %195, align 4, !dbg !1150
  %224 = fsub float %222, %223, !dbg !1151
    #dbg_assign(float %224, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1152, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %225 = fmul float %25, %221, !dbg !1153
  %226 = fadd float %225, %220, !dbg !1154
  store float %226, ptr addrspace(271) %193, align 4, !dbg !1155
  %227 = load float, ptr addrspace(271) %195, align 4, !dbg !1156
  %228 = fmul float %25, %224, !dbg !1157
  %229 = fadd float %228, %227, !dbg !1158
  store float %229, ptr addrspace(271) %192, align 4, !dbg !1159
  %230 = load float, ptr addrspace(271) %191, align 4, !dbg !1160
  %231 = load float, ptr addrspace(271) %190, align 4, !dbg !1161
  %232 = fsub float %230, %231, !dbg !1162
    #dbg_assign(float %232, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1163, ptr %2, !DIExpression(), !954)
  %233 = load float, ptr addrspace(271) %188, align 4, !dbg !1164
  %234 = load float, ptr addrspace(271) %187, align 4, !dbg !1165
  %235 = fsub float %233, %234, !dbg !1166
    #dbg_assign(float %235, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1167, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %236 = fmul float %25, %232, !dbg !1168
  %237 = fadd float %236, %231, !dbg !1169
  store float %237, ptr addrspace(271) %185, align 4, !dbg !1170
  %238 = load float, ptr addrspace(271) %187, align 4, !dbg !1171
  %239 = fmul float %25, %235, !dbg !1172
  %240 = fadd float %239, %238, !dbg !1173
  store float %240, ptr addrspace(271) %184, align 4, !dbg !1174
    #dbg_value(i32 1, !952, !DIExpression(), !954)
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 4, !dbg !1128
  %242 = load float, ptr addrspace(271) %241, align 4, !dbg !1128
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 4, !dbg !1131
  %244 = load float, ptr addrspace(271) %243, align 4, !dbg !1131
  %245 = fsub float %242, %244, !dbg !1175
    #dbg_assign(float %245, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1133, ptr %2, !DIExpression(), !954)
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 4, !dbg !1134
  %247 = load float, ptr addrspace(271) %246, align 4, !dbg !1134
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 4, !dbg !1135
  %249 = load float, ptr addrspace(271) %248, align 4, !dbg !1135
  %250 = fsub float %247, %249, !dbg !1176
    #dbg_assign(float %250, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1137, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %251 = fmul float %25, %245, !dbg !1138
  %252 = fadd float %251, %244, !dbg !1177
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !1178
  store float %252, ptr addrspace(271) %253, align 4, !dbg !1179
  %254 = load float, ptr addrspace(271) %248, align 4, !dbg !1141
  %255 = fmul float %25, %250, !dbg !1142
  %256 = fadd float %255, %254, !dbg !1180
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !1181
  store float %256, ptr addrspace(271) %257, align 4, !dbg !1182
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 4, !dbg !1145
  %259 = load float, ptr addrspace(271) %258, align 4, !dbg !1145
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 4, !dbg !1146
  %261 = load float, ptr addrspace(271) %260, align 4, !dbg !1146
  %262 = fsub float %259, %261, !dbg !1183
    #dbg_assign(float %262, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1148, ptr %2, !DIExpression(), !954)
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 4, !dbg !1149
  %264 = load float, ptr addrspace(271) %263, align 4, !dbg !1149
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 4, !dbg !1150
  %266 = load float, ptr addrspace(271) %265, align 4, !dbg !1150
  %267 = fsub float %264, %266, !dbg !1184
    #dbg_assign(float %267, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1152, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %268 = fmul float %25, %262, !dbg !1153
  %269 = fadd float %268, %261, !dbg !1185
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !1186
  store float %269, ptr addrspace(271) %270, align 4, !dbg !1187
  %271 = load float, ptr addrspace(271) %265, align 4, !dbg !1156
  %272 = fmul float %25, %267, !dbg !1157
  %273 = fadd float %272, %271, !dbg !1188
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 156, !dbg !1189
  store float %273, ptr addrspace(271) %274, align 4, !dbg !1190
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 4, !dbg !1160
  %276 = load float, ptr addrspace(271) %275, align 4, !dbg !1160
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 4, !dbg !1161
  %278 = load float, ptr addrspace(271) %277, align 4, !dbg !1161
  %279 = fsub float %276, %278, !dbg !1191
    #dbg_assign(float %279, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1163, ptr %2, !DIExpression(), !954)
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 4, !dbg !1164
  %281 = load float, ptr addrspace(271) %280, align 4, !dbg !1164
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 4, !dbg !1165
  %283 = load float, ptr addrspace(271) %282, align 4, !dbg !1165
  %284 = fsub float %281, %283, !dbg !1192
    #dbg_assign(float %284, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1167, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %285 = fmul float %25, %279, !dbg !1168
  %286 = fadd float %285, %278, !dbg !1193
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168, !dbg !1194
  store float %286, ptr addrspace(271) %287, align 4, !dbg !1195
  %288 = load float, ptr addrspace(271) %282, align 4, !dbg !1171
  %289 = fmul float %25, %284, !dbg !1172
  %290 = fadd float %289, %288, !dbg !1196
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !1197
  store float %290, ptr addrspace(271) %291, align 4, !dbg !1198
    #dbg_value(i32 2, !952, !DIExpression(), !954)
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 8, !dbg !1128
  %293 = load float, ptr addrspace(271) %292, align 4, !dbg !1128
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 8, !dbg !1131
  %295 = load float, ptr addrspace(271) %294, align 4, !dbg !1131
  %296 = fsub float %293, %295, !dbg !1199
    #dbg_assign(float %296, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1133, ptr %2, !DIExpression(), !954)
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 8, !dbg !1134
  %298 = load float, ptr addrspace(271) %297, align 4, !dbg !1134
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 8, !dbg !1135
  %300 = load float, ptr addrspace(271) %299, align 4, !dbg !1135
  %301 = fsub float %298, %300, !dbg !1200
    #dbg_assign(float %301, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1137, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %302 = fmul float %25, %296, !dbg !1138
  %303 = fadd float %302, %295, !dbg !1201
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 124, !dbg !1178
  store float %303, ptr addrspace(271) %304, align 4, !dbg !1202
  %305 = load float, ptr addrspace(271) %299, align 4, !dbg !1141
  %306 = fmul float %25, %301, !dbg !1142
  %307 = fadd float %306, %305, !dbg !1203
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !1181
  store float %307, ptr addrspace(271) %308, align 4, !dbg !1204
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 8, !dbg !1145
  %310 = load float, ptr addrspace(271) %309, align 4, !dbg !1145
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 8, !dbg !1146
  %312 = load float, ptr addrspace(271) %311, align 4, !dbg !1146
  %313 = fsub float %310, %312, !dbg !1205
    #dbg_assign(float %313, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1148, ptr %2, !DIExpression(), !954)
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 8, !dbg !1149
  %315 = load float, ptr addrspace(271) %314, align 4, !dbg !1149
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 8, !dbg !1150
  %317 = load float, ptr addrspace(271) %316, align 4, !dbg !1150
  %318 = fsub float %315, %317, !dbg !1206
    #dbg_assign(float %318, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1152, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %319 = fmul float %25, %313, !dbg !1153
  %320 = fadd float %319, %312, !dbg !1207
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 148, !dbg !1186
  store float %320, ptr addrspace(271) %321, align 4, !dbg !1208
  %322 = load float, ptr addrspace(271) %316, align 4, !dbg !1156
  %323 = fmul float %25, %318, !dbg !1157
  %324 = fadd float %323, %322, !dbg !1209
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !1189
  store float %324, ptr addrspace(271) %325, align 4, !dbg !1210
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 8, !dbg !1160
  %327 = load float, ptr addrspace(271) %326, align 4, !dbg !1160
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 8, !dbg !1161
  %329 = load float, ptr addrspace(271) %328, align 4, !dbg !1161
  %330 = fsub float %327, %329, !dbg !1211
    #dbg_assign(float %330, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1163, ptr %2, !DIExpression(), !954)
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 8, !dbg !1164
  %332 = load float, ptr addrspace(271) %331, align 4, !dbg !1164
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 8, !dbg !1165
  %334 = load float, ptr addrspace(271) %333, align 4, !dbg !1165
  %335 = fsub float %332, %334, !dbg !1212
    #dbg_assign(float %335, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1167, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %336 = fmul float %25, %330, !dbg !1168
  %337 = fadd float %336, %329, !dbg !1213
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 172, !dbg !1194
  store float %337, ptr addrspace(271) %338, align 4, !dbg !1214
  %339 = load float, ptr addrspace(271) %333, align 4, !dbg !1171
  %340 = fmul float %25, %335, !dbg !1172
  %341 = fadd float %340, %339, !dbg !1215
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !1197
  store float %341, ptr addrspace(271) %342, align 4, !dbg !1216
    #dbg_value(i32 3, !952, !DIExpression(), !954)
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 304, !dbg !1217
  %344 = getelementptr inbounds nuw float, ptr addrspace(271) %343, i32 %23, !dbg !1218
  %345 = load float, ptr addrspace(271) %344, align 4, !dbg !1218
  %346 = getelementptr inbounds nuw float, ptr addrspace(271) %343, i32 %24, !dbg !1219
  %347 = load float, ptr addrspace(271) %346, align 4, !dbg !1219
  %348 = fsub float %345, %347, !dbg !1220
    #dbg_assign(float %348, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1221, ptr %2, !DIExpression(), !954)
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 316, !dbg !1222
  %350 = getelementptr inbounds nuw float, ptr addrspace(271) %349, i32 %23, !dbg !1223
  %351 = load float, ptr addrspace(271) %350, align 4, !dbg !1223
  %352 = getelementptr inbounds nuw float, ptr addrspace(271) %349, i32 %24, !dbg !1224
  %353 = load float, ptr addrspace(271) %352, align 4, !dbg !1224
  %354 = fsub float %351, %353, !dbg !1225
    #dbg_assign(float %354, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1226, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 328, !dbg !1227
  %356 = getelementptr inbounds nuw float, ptr addrspace(271) %355, i32 %23, !dbg !1228
  %357 = load float, ptr addrspace(271) %356, align 4, !dbg !1228
  %358 = getelementptr inbounds nuw float, ptr addrspace(271) %355, i32 %24, !dbg !1229
  %359 = load float, ptr addrspace(271) %358, align 4, !dbg !1229
  %360 = fsub float %357, %359, !dbg !1230
    #dbg_assign(float %360, !941, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1231, ptr %60, !DIExpression(), !954)
  %361 = fmul float %25, %348, !dbg !1232
  %362 = fadd float %361, %347, !dbg !1233
    #dbg_value(float %362, !942, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !954)
  %363 = fmul float %25, %354, !dbg !1234
  %364 = fadd float %363, %353, !dbg !1235
    #dbg_value(float %364, !942, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !954)
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 188, !dbg !1236
  store float %362, ptr addrspace(271) %365, align 4, !dbg !1237
  %366 = fsub float %364, %362, !dbg !1238
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !1239
  store float %366, ptr addrspace(271) %367, align 16, !dbg !1240
  %368 = load float, ptr addrspace(271) %358, align 4, !dbg !1241
  %369 = fmul float %25, %360, !dbg !1242
  %370 = fadd float %369, %368, !dbg !1243
  %371 = fmul float %370, 3.000000e+01, !dbg !1244
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 196, !dbg !1245
  store float %371, ptr addrspace(271) %372, align 4, !dbg !1246
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 340, !dbg !1247
  %374 = getelementptr inbounds nuw float, ptr addrspace(271) %373, i32 %23, !dbg !1248
  %375 = load float, ptr addrspace(271) %374, align 4, !dbg !1248
  %376 = getelementptr inbounds nuw float, ptr addrspace(271) %373, i32 %24, !dbg !1249
  %377 = load float, ptr addrspace(271) %376, align 4, !dbg !1249
  %378 = fsub float %375, %377, !dbg !1250
    #dbg_assign(float %378, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1251, ptr %2, !DIExpression(), !954)
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 352, !dbg !1252
  %380 = getelementptr inbounds nuw float, ptr addrspace(271) %379, i32 %23, !dbg !1253
  %381 = load float, ptr addrspace(271) %380, align 4, !dbg !1253
  %382 = getelementptr inbounds nuw float, ptr addrspace(271) %379, i32 %24, !dbg !1254
  %383 = load float, ptr addrspace(271) %382, align 4, !dbg !1254
  %384 = fsub float %381, %383, !dbg !1255
    #dbg_assign(float %384, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1256, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 364, !dbg !1257
  %386 = getelementptr inbounds nuw float, ptr addrspace(271) %385, i32 %23, !dbg !1258
  %387 = load float, ptr addrspace(271) %386, align 4, !dbg !1258
  %388 = getelementptr inbounds nuw float, ptr addrspace(271) %385, i32 %24, !dbg !1259
  %389 = load float, ptr addrspace(271) %388, align 4, !dbg !1259
  %390 = fsub float %387, %389, !dbg !1260
    #dbg_assign(float %390, !941, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1261, ptr %60, !DIExpression(), !954)
  %391 = fmul float %25, %378, !dbg !1262
  %392 = fadd float %391, %377, !dbg !1263
    #dbg_value(float %392, !942, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !954)
  %393 = fmul float %25, %384, !dbg !1264
  %394 = fadd float %393, %383, !dbg !1265
    #dbg_value(float %394, !942, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !954)
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !1266
  store float %392, ptr addrspace(271) %395, align 8, !dbg !1267
  %396 = fsub float %394, %392, !dbg !1268
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !1269
  store float %396, ptr addrspace(271) %397, align 4, !dbg !1270
  %398 = load float, ptr addrspace(271) %388, align 4, !dbg !1271
  %399 = fmul float %25, %390, !dbg !1272
  %400 = fadd float %399, %398, !dbg !1273
  %401 = fmul float %400, 3.000000e+01, !dbg !1274
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 208, !dbg !1275
  store float %401, ptr addrspace(271) %402, align 16, !dbg !1276
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 544, !dbg !1277
  %404 = getelementptr inbounds nuw float, ptr addrspace(271) %403, i32 %23, !dbg !1278
  %405 = load float, ptr addrspace(271) %404, align 4, !dbg !1278
  %406 = getelementptr inbounds nuw float, ptr addrspace(271) %403, i32 %24, !dbg !1279
  %407 = load float, ptr addrspace(271) %406, align 4, !dbg !1279
  %408 = fsub float %405, %407, !dbg !1280
    #dbg_assign(float %408, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1281, ptr %2, !DIExpression(), !954)
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 556, !dbg !1282
  %410 = getelementptr inbounds nuw float, ptr addrspace(271) %409, i32 %23, !dbg !1283
  %411 = load float, ptr addrspace(271) %410, align 4, !dbg !1283
  %412 = getelementptr inbounds nuw float, ptr addrspace(271) %409, i32 %24, !dbg !1284
  %413 = load float, ptr addrspace(271) %412, align 4, !dbg !1284
  %414 = fsub float %411, %413, !dbg !1285
    #dbg_assign(float %414, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1286, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %415 = fmul float %25, %408, !dbg !1287
  %416 = fadd float %415, %407, !dbg !1288
  %417 = fmul float %416, 3.000000e+01, !dbg !1289
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 268, !dbg !1290
  store float %417, ptr addrspace(271) %418, align 4, !dbg !1291
  %419 = load float, ptr addrspace(271) %412, align 4, !dbg !1292
  %420 = fmul float %25, %414, !dbg !1293
  %421 = fadd float %420, %419, !dbg !1294
  %422 = fmul float %421, 3.000000e+01, !dbg !1295
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 272, !dbg !1296
  store float %422, ptr addrspace(271) %423, align 16, !dbg !1297
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 376, !dbg !1298
  %425 = getelementptr inbounds nuw float, ptr addrspace(271) %424, i32 %23, !dbg !1299
  %426 = load float, ptr addrspace(271) %425, align 4, !dbg !1299
  %427 = getelementptr inbounds nuw float, ptr addrspace(271) %424, i32 %24, !dbg !1300
  %428 = load float, ptr addrspace(271) %427, align 4, !dbg !1300
  %429 = fsub float %426, %428, !dbg !1301
    #dbg_assign(float %429, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1302, ptr %2, !DIExpression(), !954)
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 388, !dbg !1303
  %431 = getelementptr inbounds nuw float, ptr addrspace(271) %430, i32 %23, !dbg !1304
  %432 = load float, ptr addrspace(271) %431, align 4, !dbg !1304
  %433 = getelementptr inbounds nuw float, ptr addrspace(271) %430, i32 %24, !dbg !1305
  %434 = load float, ptr addrspace(271) %433, align 4, !dbg !1305
  %435 = fsub float %432, %434, !dbg !1306
    #dbg_assign(float %435, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1307, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %436 = fmul float %25, %429, !dbg !1308
  %437 = fadd float %436, %428, !dbg !1309
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 212, !dbg !1310
  store float %437, ptr addrspace(271) %438, align 4, !dbg !1311
  %439 = load float, ptr addrspace(271) %433, align 4, !dbg !1312
  %440 = fmul float %25, %435, !dbg !1313
  %441 = fadd float %440, %439, !dbg !1314
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !1315
  store float %441, ptr addrspace(271) %442, align 8, !dbg !1316
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 400, !dbg !1317
  %444 = getelementptr inbounds nuw float, ptr addrspace(271) %443, i32 %23, !dbg !1318
  %445 = load float, ptr addrspace(271) %444, align 4, !dbg !1318
  %446 = getelementptr inbounds nuw float, ptr addrspace(271) %443, i32 %24, !dbg !1319
  %447 = load float, ptr addrspace(271) %446, align 4, !dbg !1319
  %448 = fsub float %445, %447, !dbg !1320
    #dbg_assign(float %448, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1321, ptr %2, !DIExpression(), !954)
  %449 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 412, !dbg !1322
  %450 = getelementptr inbounds nuw float, ptr addrspace(271) %449, i32 %23, !dbg !1323
  %451 = load float, ptr addrspace(271) %450, align 4, !dbg !1323
  %452 = getelementptr inbounds nuw float, ptr addrspace(271) %449, i32 %24, !dbg !1324
  %453 = load float, ptr addrspace(271) %452, align 4, !dbg !1324
  %454 = fsub float %451, %453, !dbg !1325
    #dbg_assign(float %454, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1326, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %455 = fmul float %25, %448, !dbg !1327
  %456 = fadd float %455, %447, !dbg !1328
  %457 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 220, !dbg !1329
  store float %456, ptr addrspace(271) %457, align 4, !dbg !1330
  %458 = load float, ptr addrspace(271) %452, align 4, !dbg !1331
  %459 = fmul float %25, %454, !dbg !1332
  %460 = fadd float %459, %458, !dbg !1333
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !1334
  store float %460, ptr addrspace(271) %461, align 16, !dbg !1335
  %462 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 424, !dbg !1336
  %463 = getelementptr inbounds nuw float, ptr addrspace(271) %462, i32 %23, !dbg !1337
  %464 = load float, ptr addrspace(271) %463, align 4, !dbg !1337
  %465 = getelementptr inbounds nuw float, ptr addrspace(271) %462, i32 %24, !dbg !1338
  %466 = load float, ptr addrspace(271) %465, align 4, !dbg !1338
  %467 = fsub float %464, %466, !dbg !1339
    #dbg_assign(float %467, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1340, ptr %2, !DIExpression(), !954)
  %468 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 436, !dbg !1341
  %469 = getelementptr inbounds nuw float, ptr addrspace(271) %468, i32 %23, !dbg !1342
  %470 = load float, ptr addrspace(271) %469, align 4, !dbg !1342
  %471 = getelementptr inbounds nuw float, ptr addrspace(271) %468, i32 %24, !dbg !1343
  %472 = load float, ptr addrspace(271) %471, align 4, !dbg !1343
  %473 = fsub float %470, %472, !dbg !1344
    #dbg_assign(float %473, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1345, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %474 = fmul float %25, %467, !dbg !1346
  %475 = fadd float %474, %466, !dbg !1347
  %476 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !1348
  store float %475, ptr addrspace(271) %476, align 4, !dbg !1349
  %477 = load float, ptr addrspace(271) %471, align 4, !dbg !1350
  %478 = fmul float %25, %473, !dbg !1351
  %479 = fadd float %478, %477, !dbg !1352
  %480 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 232, !dbg !1353
  store float %479, ptr addrspace(271) %480, align 8, !dbg !1354
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 448, !dbg !1355
  %482 = getelementptr inbounds nuw float, ptr addrspace(271) %481, i32 %23, !dbg !1356
  %483 = load float, ptr addrspace(271) %482, align 4, !dbg !1356
  %484 = getelementptr inbounds nuw float, ptr addrspace(271) %481, i32 %24, !dbg !1357
  %485 = load float, ptr addrspace(271) %484, align 4, !dbg !1357
  %486 = fsub float %483, %485, !dbg !1358
    #dbg_assign(float %486, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1359, ptr %2, !DIExpression(), !954)
  %487 = fmul float %25, %486, !dbg !1360
  %488 = fadd float %485, %487, !dbg !1361
  %489 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 236, !dbg !1362
  store float %488, ptr addrspace(271) %489, align 4, !dbg !1363
  %490 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 460, !dbg !1364
  %491 = getelementptr inbounds nuw float, ptr addrspace(271) %490, i32 %23, !dbg !1365
  %492 = load float, ptr addrspace(271) %491, align 4, !dbg !1365
  %493 = getelementptr inbounds nuw float, ptr addrspace(271) %490, i32 %24, !dbg !1366
  %494 = load float, ptr addrspace(271) %493, align 4, !dbg !1366
  %495 = fsub float %492, %494, !dbg !1367
    #dbg_assign(float %495, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1368, ptr %2, !DIExpression(), !954)
  %496 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 472, !dbg !1369
  %497 = getelementptr inbounds nuw float, ptr addrspace(271) %496, i32 %23, !dbg !1370
  %498 = load float, ptr addrspace(271) %497, align 4, !dbg !1370
  %499 = getelementptr inbounds nuw float, ptr addrspace(271) %496, i32 %24, !dbg !1371
  %500 = load float, ptr addrspace(271) %499, align 4, !dbg !1371
  %501 = fsub float %498, %500, !dbg !1372
    #dbg_assign(float %501, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1373, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %502 = fmul float %25, %495, !dbg !1374
  %503 = fadd float %502, %494, !dbg !1375
  %504 = fmul float %503, 0x400921FB40000000, !dbg !1376
  %505 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !1377
  store float %504, ptr addrspace(271) %505, align 16, !dbg !1378
  %506 = load float, ptr addrspace(271) %499, align 4, !dbg !1379
  %507 = fmul float %25, %501, !dbg !1380
  %508 = fadd float %507, %506, !dbg !1381
  %509 = fmul float %508, 0x400921FB40000000, !dbg !1382
  %510 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 244, !dbg !1383
  store float %509, ptr addrspace(271) %510, align 4, !dbg !1384
  %511 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 484, !dbg !1385
  %512 = getelementptr inbounds nuw float, ptr addrspace(271) %511, i32 %23, !dbg !1386
  %513 = load float, ptr addrspace(271) %512, align 4, !dbg !1386
  %514 = getelementptr inbounds nuw float, ptr addrspace(271) %511, i32 %24, !dbg !1387
  %515 = load float, ptr addrspace(271) %514, align 4, !dbg !1387
  %516 = fsub float %513, %515, !dbg !1388
    #dbg_assign(float %516, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1389, ptr %2, !DIExpression(), !954)
  %517 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 496, !dbg !1390
  %518 = getelementptr inbounds nuw float, ptr addrspace(271) %517, i32 %23, !dbg !1391
  %519 = load float, ptr addrspace(271) %518, align 4, !dbg !1391
  %520 = getelementptr inbounds nuw float, ptr addrspace(271) %517, i32 %24, !dbg !1392
  %521 = load float, ptr addrspace(271) %520, align 4, !dbg !1392
  %522 = fsub float %519, %521, !dbg !1393
    #dbg_assign(float %522, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1394, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %523 = fmul float %25, %516, !dbg !1395
  %524 = fadd float %523, %515, !dbg !1396
  %525 = fmul float %524, 0x400921FB40000000, !dbg !1397
  %526 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 248, !dbg !1398
  store float %525, ptr addrspace(271) %526, align 8, !dbg !1399
  %527 = load float, ptr addrspace(271) %520, align 4, !dbg !1400
  %528 = fmul float %25, %522, !dbg !1401
  %529 = fadd float %528, %527, !dbg !1402
  %530 = fmul float %529, 0x400921FB40000000, !dbg !1403
  %531 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 252, !dbg !1404
  store float %530, ptr addrspace(271) %531, align 4, !dbg !1405
  %532 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 508, !dbg !1406
  %533 = getelementptr inbounds nuw float, ptr addrspace(271) %532, i32 %23, !dbg !1407
  %534 = load float, ptr addrspace(271) %533, align 4, !dbg !1407
  %535 = getelementptr inbounds nuw float, ptr addrspace(271) %532, i32 %24, !dbg !1408
  %536 = load float, ptr addrspace(271) %535, align 4, !dbg !1408
  %537 = fsub float %534, %536, !dbg !1409
    #dbg_assign(float %537, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1410, ptr %2, !DIExpression(), !954)
  %538 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 520, !dbg !1411
  %539 = getelementptr inbounds nuw float, ptr addrspace(271) %538, i32 %23, !dbg !1412
  %540 = load float, ptr addrspace(271) %539, align 4, !dbg !1412
  %541 = getelementptr inbounds nuw float, ptr addrspace(271) %538, i32 %24, !dbg !1413
  %542 = load float, ptr addrspace(271) %541, align 4, !dbg !1413
  %543 = fsub float %540, %542, !dbg !1414
    #dbg_assign(float %543, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1415, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %544 = fmul float %25, %537, !dbg !1416
  %545 = fadd float %544, %536, !dbg !1417
  %546 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 256, !dbg !1418
  store float %545, ptr addrspace(271) %546, align 16, !dbg !1419
  %547 = load float, ptr addrspace(271) %541, align 4, !dbg !1420
  %548 = fmul float %25, %543, !dbg !1421
  %549 = fadd float %548, %547, !dbg !1422
  %550 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 260, !dbg !1423
  store float %549, ptr addrspace(271) %550, align 4, !dbg !1424
  %551 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 532, !dbg !1425
  %552 = getelementptr inbounds nuw float, ptr addrspace(271) %551, i32 %23, !dbg !1426
  %553 = load float, ptr addrspace(271) %552, align 4, !dbg !1426
  %554 = getelementptr inbounds nuw float, ptr addrspace(271) %551, i32 %24, !dbg !1427
  %555 = load float, ptr addrspace(271) %554, align 4, !dbg !1427
  %556 = fsub float %553, %555, !dbg !1428
    #dbg_assign(float %556, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1429, ptr %2, !DIExpression(), !954)
  %557 = fmul float %25, %556, !dbg !1430
  %558 = fadd float %555, %557, !dbg !1431
  %559 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !1432
  store float %558, ptr addrspace(271) %559, align 8, !dbg !1433
  %560 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 568, !dbg !1434
  %561 = getelementptr inbounds nuw float, ptr addrspace(271) %560, i32 %23, !dbg !1435
  %562 = load float, ptr addrspace(271) %561, align 4, !dbg !1435
  %563 = getelementptr inbounds nuw float, ptr addrspace(271) %560, i32 %24, !dbg !1436
  %564 = load float, ptr addrspace(271) %563, align 4, !dbg !1436
  %565 = fsub float %562, %564, !dbg !1437
    #dbg_assign(float %565, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1438, ptr %2, !DIExpression(), !954)
  %566 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 580, !dbg !1439
  %567 = getelementptr inbounds nuw float, ptr addrspace(271) %566, i32 %23, !dbg !1440
  %568 = load float, ptr addrspace(271) %567, align 4, !dbg !1440
  %569 = getelementptr inbounds nuw float, ptr addrspace(271) %566, i32 %24, !dbg !1441
  %570 = load float, ptr addrspace(271) %569, align 4, !dbg !1441
  %571 = fsub float %568, %570, !dbg !1442
    #dbg_assign(float %571, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1443, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %572 = fmul float %25, %565, !dbg !1444
  %573 = fadd float %572, %564, !dbg !1445
  %574 = fmul float %573, 0x400921FB40000000, !dbg !1446
  %575 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !1447
  store float %574, ptr addrspace(271) %575, align 4, !dbg !1448
  %576 = load float, ptr addrspace(271) %569, align 4, !dbg !1449
  %577 = fmul float %25, %571, !dbg !1450
  %578 = fadd float %577, %576, !dbg !1451
  %579 = fmul float %578, 0x400921FB40000000, !dbg !1452
  %580 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 280, !dbg !1453
  store float %579, ptr addrspace(271) %580, align 8, !dbg !1454
  %581 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 592, !dbg !1455
  %582 = getelementptr inbounds nuw float, ptr addrspace(271) %581, i32 %23, !dbg !1456
  %583 = load float, ptr addrspace(271) %582, align 4, !dbg !1456
  %584 = getelementptr inbounds nuw float, ptr addrspace(271) %581, i32 %24, !dbg !1457
  %585 = load float, ptr addrspace(271) %584, align 4, !dbg !1457
  %586 = fsub float %583, %585, !dbg !1458
    #dbg_assign(float %586, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1459, ptr %2, !DIExpression(), !954)
  %587 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 604, !dbg !1460
  %588 = getelementptr inbounds nuw float, ptr addrspace(271) %587, i32 %23, !dbg !1461
  %589 = load float, ptr addrspace(271) %588, align 4, !dbg !1461
  %590 = getelementptr inbounds nuw float, ptr addrspace(271) %587, i32 %24, !dbg !1462
  %591 = load float, ptr addrspace(271) %590, align 4, !dbg !1462
  %592 = fsub float %589, %591, !dbg !1463
    #dbg_assign(float %592, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1464, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %593 = fmul float %25, %586, !dbg !1465
  %594 = fadd float %593, %585, !dbg !1466
  %595 = fmul float %594, 0x400921FB40000000, !dbg !1467
  %596 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 284, !dbg !1468
  store float %595, ptr addrspace(271) %596, align 4, !dbg !1469
  %597 = load float, ptr addrspace(271) %590, align 4, !dbg !1470
  %598 = fmul float %25, %592, !dbg !1471
  %599 = fadd float %598, %597, !dbg !1472
  %600 = fmul float %599, 0x400921FB40000000, !dbg !1473
  %601 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !1474
  store float %600, ptr addrspace(271) %601, align 16, !dbg !1475
  %602 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 616, !dbg !1476
  %603 = getelementptr inbounds nuw float, ptr addrspace(271) %602, i32 %23, !dbg !1477
  %604 = load float, ptr addrspace(271) %603, align 4, !dbg !1477
  %605 = getelementptr inbounds nuw float, ptr addrspace(271) %602, i32 %24, !dbg !1478
  %606 = load float, ptr addrspace(271) %605, align 4, !dbg !1478
  %607 = fsub float %604, %606, !dbg !1479
    #dbg_assign(float %607, !941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1480, ptr %2, !DIExpression(), !954)
  %608 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 628, !dbg !1481
  %609 = getelementptr inbounds nuw float, ptr addrspace(271) %608, i32 %23, !dbg !1482
  %610 = load float, ptr addrspace(271) %609, align 4, !dbg !1482
  %611 = getelementptr inbounds nuw float, ptr addrspace(271) %608, i32 %24, !dbg !1483
  %612 = load float, ptr addrspace(271) %611, align 4, !dbg !1483
  %613 = fsub float %610, %612, !dbg !1484
    #dbg_assign(float %613, !941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1485, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !954)
  %614 = fmul float %25, %607, !dbg !1486
  %615 = fadd float %614, %606, !dbg !1487
  %616 = fmul float %615, 0x400921FB40000000, !dbg !1488
  %617 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 292, !dbg !1489
  store float %616, ptr addrspace(271) %617, align 4, !dbg !1490
  %618 = load float, ptr addrspace(271) %611, align 4, !dbg !1491
  %619 = fmul float %25, %613, !dbg !1492
  %620 = fadd float %619, %618, !dbg !1493
  %621 = fmul float %620, 0x400921FB40000000, !dbg !1494
  %622 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 296, !dbg !1495
  store float %621, ptr addrspace(271) %622, align 8, !dbg !1496
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1497
  ret void, !dbg !1498
}

; Function Attrs: noimplicitfloat
declare !dbg !1499 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1502 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftPtcl_AllocPtcl(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !1506 {
    #dbg_value(ptr %0, !1511, !DIExpression(), !1515)
    #dbg_value(ptr addrspace(271) null, !1512, !DIExpression(), !1515)
  %2 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1516
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 68, !dbg !1517
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1518
    #dbg_value(i32 %4, !1513, !DIExpression(), !1515)
    #dbg_value(i32 0, !1514, !DIExpression(), !1515)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16
  br label %7, !dbg !1519

7:                                                ; preds = %36, %1
  %8 = phi i32 [ 0, %1 ], [ %40, %36 ]
  %9 = phi i32 [ %4, %1 ], [ %39, %36 ]
    #dbg_value(i32 %8, !1514, !DIExpression(), !1515)
    #dbg_value(i32 %9, !1513, !DIExpression(), !1515)
  %10 = getelementptr inbounds %struct.EftUPtcl, ptr addrspace(271) %6, i32 %9, !dbg !1520
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 160, !dbg !1524
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !1524
  %13 = icmp eq i32 %12, 0, !dbg !1525
  br i1 %13, label %14, label %28, !dbg !1526

14:                                               ; preds = %28, %7
  %15 = phi i32 [ %9, %7 ], [ %31, %28 ]
  %16 = phi ptr addrspace(271) [ %10, %7 ], [ %32, %28 ], !dbg !1520
    #dbg_value(ptr addrspace(271) %16, !1512, !DIExpression(), !1515)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1527
  %18 = tail call ptr @memset(ptr noundef %17, i32 noundef 0, i32 noundef 304) #10, !dbg !1529
  %19 = add nsw i32 %15, 1, !dbg !1530
  %20 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1531
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 68, !dbg !1532
  store i32 %19, ptr addrspace(271) %21, align 4, !dbg !1533
  %22 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1534
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 68, !dbg !1536
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1536
  %25 = icmp sgt i32 %24, 499, !dbg !1537
  br i1 %25, label %26, label %42, !dbg !1538

26:                                               ; preds = %14
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !1539
  %27 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1541
  br label %42, !dbg !1542

28:                                               ; preds = %7
  %29 = add nsw i32 %9, 1, !dbg !1543
    #dbg_value(i32 %29, !1513, !DIExpression(), !1515)
  %30 = icmp sgt i32 %9, 498, !dbg !1544
  %31 = select i1 %30, i32 0, i32 %29, !dbg !1546
    #dbg_value(i32 %31, !1513, !DIExpression(), !1515)
    #dbg_value(i32 %8, !1514, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1515)
  %32 = getelementptr inbounds %struct.EftUPtcl, ptr addrspace(271) %6, i32 %31, !dbg !1520
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 160, !dbg !1524
  %34 = load i32, ptr addrspace(271) %33, align 16, !dbg !1524
  %35 = icmp eq i32 %34, 0, !dbg !1547
  br i1 %35, label %14, label %36, !dbg !1548

36:                                               ; preds = %28
  %37 = add nsw i32 %31, 1, !dbg !1549
    #dbg_value(i32 %37, !1513, !DIExpression(), !1515)
  %38 = icmp sgt i32 %31, 498, !dbg !1550
  %39 = select i1 %38, i32 0, i32 %37, !dbg !1551
    #dbg_value(i32 %39, !1513, !DIExpression(), !1515)
  %40 = add nuw nsw i32 %8, 2, !dbg !1552
    #dbg_value(i32 %40, !1514, !DIExpression(), !1515)
  %41 = icmp eq i32 %40, 500, !dbg !1553
  br i1 %41, label %62, label %7, !dbg !1554, !llvm.loop !1555

42:                                               ; preds = %14, %26
  %43 = phi ptr addrspace(271) [ %22, %14 ], [ %27, %26 ], !dbg !1541
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 72, !dbg !1558
  %45 = load i32, ptr addrspace(271) %44, align 8, !dbg !1559
  %46 = add nsw i32 %45, 1, !dbg !1560
  store i32 %46, ptr addrspace(271) %44, align 8, !dbg !1561
    #dbg_value(ptr addrspace(271) %16, !1512, !DIExpression(), !1515)
  %47 = icmp eq ptr addrspace(271) %16, null, !dbg !1562
  br i1 %47, label %62, label %48, !dbg !1564

48:                                               ; preds = %42
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1565
  %50 = load ptr addrspace(271), ptr %49, align 16, !dbg !1565
  %51 = icmp eq ptr addrspace(271) %50, null, !dbg !1568
  br i1 %51, label %52, label %53, !dbg !1569

52:                                               ; preds = %48
  store ptr addrspace(271) %16, ptr %49, align 16, !dbg !1570
  br label %53, !dbg !1572

53:                                               ; preds = %52, %48
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 468, !dbg !1573
  %55 = load ptr addrspace(271), ptr %54, align 4, !dbg !1573
  %56 = icmp eq ptr addrspace(271) %55, null, !dbg !1575
  br i1 %56, label %61, label %57, !dbg !1576

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 288, !dbg !1577
  store ptr addrspace(271) %55, ptr addrspace(271) %58, align 16, !dbg !1579
  %59 = load ptr addrspace(271), ptr %54, align 4, !dbg !1580
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 284, !dbg !1581
  store ptr addrspace(271) %16, ptr addrspace(271) %60, align 4, !dbg !1582
  br label %61

61:                                               ; preds = %53, %57
  store ptr addrspace(271) %16, ptr %54, align 4, !dbg !1583
  br label %62, !dbg !1584

62:                                               ; preds = %36, %61, %42
  %63 = phi ptr addrspace(271) [ null, %42 ], [ %16, %61 ], [ null, %36 ]
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !1584
  ret ptr %64, !dbg !1585
}

; Function Attrs: noimplicitfloat
declare !dbg !1586 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPtcl_UnlinkPtcl(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #5 !dbg !1589 {
    #dbg_value(ptr %0, !1593, !DIExpression(), !1595)
    #dbg_value(ptr %1, !1594, !DIExpression(), !1595)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 288, !dbg !1596
  %4 = load ptr addrspace(271), ptr %3, align 16, !dbg !1596
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1598
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 284, !dbg !1599
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1599
  br i1 %5, label %10, label %8, !dbg !1600

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 284, !dbg !1601
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !1603
  br label %12, !dbg !1604

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1605
  store ptr addrspace(271) %7, ptr %11, align 16, !dbg !1607
  br label %12

12:                                               ; preds = %10, %8
  %13 = icmp eq ptr addrspace(271) %7, null, !dbg !1608
  %14 = load ptr addrspace(271), ptr %3, align 16, !dbg !1610
  br i1 %13, label %17, label %15, !dbg !1611

15:                                               ; preds = %12
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 288, !dbg !1612
  store ptr addrspace(271) %14, ptr addrspace(271) %16, align 16, !dbg !1614
  br label %19, !dbg !1615

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 468, !dbg !1616
  store ptr addrspace(271) %14, ptr %18, align 4, !dbg !1618
  br label %19

19:                                               ; preds = %17, %15
  %20 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1619
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 72, !dbg !1620
  %22 = load i32, ptr addrspace(271) %21, align 8, !dbg !1621
  %23 = add nsw i32 %22, -1, !dbg !1622
  store i32 %23, ptr addrspace(271) %21, align 8, !dbg !1623
  ret void, !dbg !1624
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPtcl_FreePtcls(ptr noundef captures(none) %0) local_unnamed_addr #6 !dbg !1625 {
    #dbg_value(ptr %0, !1627, !DIExpression(), !1630)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1631
  %3 = load ptr addrspace(271), ptr %2, align 16, !dbg !1632
    #dbg_value(ptr addrspace(271) %3, !1628, !DIExpression(), !1630)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1633
  br i1 %4, label %15, label %5, !dbg !1635

5:                                                ; preds = %1, %5
  %6 = phi ptr addrspace(271) [ %13, %5 ], [ %3, %1 ], !dbg !1630
    #dbg_value(ptr addrspace(271) %6, !1628, !DIExpression(), !1630)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 160, !dbg !1636
  store i32 0, ptr addrspace(271) %7, align 16, !dbg !1639
  %8 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1640
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !1641
  %10 = load i32, ptr addrspace(271) %9, align 8, !dbg !1642
  %11 = add nsw i32 %10, -1, !dbg !1643
  store i32 %11, ptr addrspace(271) %9, align 8, !dbg !1644
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 284, !dbg !1645
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1646
    #dbg_value(ptr addrspace(271) %13, !1629, !DIExpression(), !1630)
    #dbg_value(ptr addrspace(271) %13, !1628, !DIExpression(), !1630)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1647
  br i1 %14, label %15, label %5, !dbg !1648, !llvm.loop !1649

15:                                               ; preds = %5, %1
  store ptr addrspace(271) null, ptr %2, align 16, !dbg !1652
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 468, !dbg !1653
  store ptr addrspace(271) null, ptr %16, align 4, !dbg !1654
  ret void, !dbg !1655
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_Spawn(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !1656 {
  %4 = alloca %struct.EftUMtx, align 16, !DIAssignID !1686
    #dbg_assign(i1 poison, !1663, !DIExpression(), !1686, ptr %4, !DIExpression(), !1687)
  %5 = alloca %union.EftUVec, align 16, !DIAssignID !1688
    #dbg_assign(i1 poison, !1664, !DIExpression(), !1688, ptr %5, !DIExpression(), !1687)
  %6 = alloca %union.EftUVec, align 16, !DIAssignID !1689
    #dbg_assign(i1 poison, !1665, !DIExpression(), !1689, ptr %6, !DIExpression(), !1687)
    #dbg_value(ptr %0, !1660, !DIExpression(), !1687)
    #dbg_value(ptr %1, !1661, !DIExpression(), !1687)
    #dbg_value(i32 %2, !1662, !DIExpression(), !1687)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1690
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1691
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1692
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1693
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1694
    #dbg_value(ptr addrspace(271) %8, !1666, !DIExpression(), !1687)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1695
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1696
    #dbg_value(ptr addrspace(271) %10, !1667, !DIExpression(), !1687)
    #dbg_value(i32 %2, !1668, !DIExpression(), !1687)
  %11 = icmp sgt i32 %2, 0, !dbg !1697
  br i1 %11, label %12, label %557, !dbg !1698

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 464
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 468
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 104
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 108
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 112
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 272
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 276
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 280
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 284
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 288
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 196
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 192
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 208
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 204
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 116
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 128
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 140
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 152
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 164
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 176
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 216
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 240
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 244
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 548
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 264
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 368
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 256
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 260
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 220
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 224
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 228
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 232
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 436
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 440
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 236
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 432
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 9
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 212
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 36
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 52
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 60
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 268
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 248
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 252
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 448
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 476
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 120
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 132
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 144
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 156
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 168
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 180
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 124
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 136
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 148
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 160
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 172
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 184
  br label %87, !dbg !1698

87:                                               ; preds = %12, %536
  %88 = phi i32 [ %2, %12 ], [ %546, %536 ]
    #dbg_value(i32 %88, !1668, !DIExpression(), !1687)
    #dbg_value(ptr %0, !1511, !DIExpression(), !1699)
    #dbg_value(ptr addrspace(271) null, !1512, !DIExpression(), !1699)
  %89 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1701
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 68, !dbg !1702
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1703
    #dbg_value(i32 %91, !1513, !DIExpression(), !1699)
    #dbg_value(i32 0, !1514, !DIExpression(), !1699)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 64
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 16
  br label %94, !dbg !1704

94:                                               ; preds = %124, %87
  %95 = phi i32 [ 0, %87 ], [ %128, %124 ]
  %96 = phi i32 [ %91, %87 ], [ %127, %124 ]
    #dbg_value(i32 %95, !1514, !DIExpression(), !1699)
    #dbg_value(i32 %96, !1513, !DIExpression(), !1699)
  %97 = getelementptr inbounds %struct.EftUPtcl, ptr addrspace(271) %93, i32 %96, !dbg !1705
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 160, !dbg !1706
  %99 = load i32, ptr addrspace(271) %98, align 16, !dbg !1706
  %100 = icmp eq i32 %99, 0, !dbg !1707
  br i1 %100, label %101, label %116, !dbg !1708

101:                                              ; preds = %116, %94
  %102 = phi i32 [ %96, %94 ], [ %119, %116 ]
  %103 = phi ptr addrspace(271) [ %97, %94 ], [ %120, %116 ], !dbg !1705
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 160
    #dbg_value(ptr addrspace(271) %103, !1512, !DIExpression(), !1699)
  %105 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !1709
  %106 = call ptr @memset(ptr noundef %105, i32 noundef 0, i32 noundef 304) #10, !dbg !1710
  %107 = add nsw i32 %102, 1, !dbg !1711
  %108 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1712
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 68, !dbg !1713
  store i32 %107, ptr addrspace(271) %109, align 4, !dbg !1714
  %110 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1715
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 68, !dbg !1716
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !1716
  %113 = icmp sgt i32 %112, 499, !dbg !1717
  br i1 %113, label %114, label %130, !dbg !1718

114:                                              ; preds = %101
  store i32 0, ptr addrspace(271) %111, align 4, !dbg !1719
  %115 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1720
  br label %130, !dbg !1721

116:                                              ; preds = %94
  %117 = add nsw i32 %96, 1, !dbg !1722
    #dbg_value(i32 %117, !1513, !DIExpression(), !1699)
  %118 = icmp sgt i32 %96, 498, !dbg !1723
  %119 = select i1 %118, i32 0, i32 %117, !dbg !1724
    #dbg_value(i32 %119, !1513, !DIExpression(), !1699)
    #dbg_value(i32 %95, !1514, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1699)
  %120 = getelementptr inbounds %struct.EftUPtcl, ptr addrspace(271) %93, i32 %119, !dbg !1705
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 160, !dbg !1706
  %122 = load i32, ptr addrspace(271) %121, align 16, !dbg !1706
  %123 = icmp eq i32 %122, 0, !dbg !1725
  br i1 %123, label %101, label %124, !dbg !1726

124:                                              ; preds = %116
  %125 = add nsw i32 %119, 1, !dbg !1727
    #dbg_value(i32 %125, !1513, !DIExpression(), !1699)
  %126 = icmp sgt i32 %119, 498, !dbg !1728
  %127 = select i1 %126, i32 0, i32 %125, !dbg !1729
    #dbg_value(i32 %127, !1513, !DIExpression(), !1699)
  %128 = add nuw nsw i32 %95, 2, !dbg !1730
    #dbg_value(i32 %128, !1514, !DIExpression(), !1699)
  %129 = icmp eq i32 %128, 500, !dbg !1731
  br i1 %129, label %557, label %94, !dbg !1732, !llvm.loop !1733

130:                                              ; preds = %114, %101
  %131 = phi ptr addrspace(271) [ %110, %101 ], [ %115, %114 ], !dbg !1720
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 72, !dbg !1736
  %133 = load i32, ptr addrspace(271) %132, align 8, !dbg !1737
  %134 = add nsw i32 %133, 1, !dbg !1738
  store i32 %134, ptr addrspace(271) %132, align 8, !dbg !1739
    #dbg_value(ptr addrspace(271) %103, !1512, !DIExpression(), !1699)
  %135 = icmp eq ptr addrspace(271) %103, null, !dbg !1740
  br i1 %135, label %557, label %136, !dbg !1741

136:                                              ; preds = %130
  %137 = load ptr addrspace(271), ptr %13, align 16, !dbg !1742
  %138 = icmp eq ptr addrspace(271) %137, null, !dbg !1743
  br i1 %138, label %139, label %140, !dbg !1744

139:                                              ; preds = %136
  store ptr addrspace(271) %103, ptr %13, align 16, !dbg !1745
  br label %140, !dbg !1746

140:                                              ; preds = %139, %136
  %141 = load ptr addrspace(271), ptr %14, align 4, !dbg !1747
  %142 = icmp eq ptr addrspace(271) %141, null, !dbg !1748
  br i1 %142, label %147, label %143, !dbg !1749

143:                                              ; preds = %140
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 288, !dbg !1750
  store ptr addrspace(271) %141, ptr addrspace(271) %144, align 16, !dbg !1751
  %145 = load ptr addrspace(271), ptr %14, align 4, !dbg !1752
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 284, !dbg !1753
  store ptr addrspace(271) %103, ptr addrspace(271) %146, align 4, !dbg !1754
  br label %147

147:                                              ; preds = %143, %140
  store ptr addrspace(271) %103, ptr %14, align 4, !dbg !1755
    #dbg_value(ptr addrspace(271) %103, !1669, !DIExpression(), !1687)
  %148 = load i32, ptr addrspace(271) %104, align 16, !dbg !1756
  %149 = or i32 %148, 1, !dbg !1757
  store i32 %149, ptr addrspace(271) %104, align 16, !dbg !1758
  %150 = load float, ptr addrspace(271) %15, align 8, !dbg !1759
  %151 = load float, ptr addrspace(271) %16, align 4, !dbg !1760
  %152 = call i32 @Port_Rand() #10, !dbg !1761
  %153 = sitofp i32 %152 to float, !dbg !1762
  %154 = fdiv float %153, 0x41DFFFFFE0000000, !dbg !1763
  %155 = fmul float %151, %154, !dbg !1764
  %156 = fadd float %150, %155, !dbg !1765
    #dbg_value(float %156, !1677, !DIExpression(), !1687)
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 168, !dbg !1766
  store float 0.000000e+00, ptr addrspace(271) %157, align 8, !dbg !1767
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 172, !dbg !1768
  store float %156, ptr addrspace(271) %158, align 4, !dbg !1769
  %159 = load float, ptr addrspace(271) %17, align 16, !dbg !1770
  %160 = fmul float %159, %156, !dbg !1771
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 176, !dbg !1772
  store float %160, ptr addrspace(271) %161, align 16, !dbg !1773
  %162 = load float, ptr addrspace(271) %18, align 16, !dbg !1774
  %163 = fsub float %156, %162, !dbg !1775
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 180, !dbg !1776
  %165 = fcmp olt float %163, 0.000000e+00, !dbg !1777
  %166 = select i1 %165, float 0.000000e+00, float %163, !dbg !1779
  store float %166, ptr addrspace(271) %164, align 4, !dbg !1780
  %167 = load i32, ptr addrspace(271) %10, align 4, !dbg !1781
  %168 = and i32 %167, 64, !dbg !1783
  %169 = icmp eq i32 %168, 0, !dbg !1784
  br i1 %169, label %177, label %170, !dbg !1785

170:                                              ; preds = %147
  %171 = call i32 @Port_Rand() #10, !dbg !1786
  %172 = and i32 %171, 1, !dbg !1789
  %173 = icmp eq i32 %172, 0, !dbg !1790
  br i1 %173, label %174, label %177, !dbg !1791

174:                                              ; preds = %170
  %175 = load i32, ptr addrspace(271) %104, align 16, !dbg !1792
  %176 = or i32 %175, 128, !dbg !1794
  store i32 %176, ptr addrspace(271) %104, align 16, !dbg !1795
  br label %177, !dbg !1796

177:                                              ; preds = %170, %174, %147
  %178 = load float, ptr addrspace(271) %19, align 4, !dbg !1797
  %179 = load float, ptr addrspace(271) %20, align 8, !dbg !1798
  %180 = call i32 @Port_Rand() #10, !dbg !1799
  %181 = sitofp i32 %180 to float, !dbg !1800
  %182 = fdiv float %181, 0x41DFFFFFE0000000, !dbg !1801
  %183 = fmul float %179, %182, !dbg !1802
  %184 = fadd float %178, %183, !dbg !1803
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 248, !dbg !1804
  store float %184, ptr addrspace(271) %185, align 8, !dbg !1805
  %186 = call float @EftMath_WrapAngle(float noundef %184) #10, !dbg !1806
  store float %186, ptr addrspace(271) %185, align 8, !dbg !1807
  %187 = load float, ptr addrspace(271) %21, align 4, !dbg !1808
  %188 = load float, ptr addrspace(271) %22, align 16, !dbg !1809
  %189 = call i32 @Port_Rand() #10, !dbg !1810
  %190 = sitofp i32 %189 to float, !dbg !1811
  %191 = fdiv float %190, 0x41DFFFFFE0000000, !dbg !1812
  %192 = fmul float %188, %191, !dbg !1813
  %193 = fadd float %187, %192, !dbg !1814
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 252, !dbg !1815
  store float %193, ptr addrspace(271) %194, align 4, !dbg !1816
  %195 = call float @EftMath_WrapAngle(float noundef %193) #10, !dbg !1817
  store float %195, ptr addrspace(271) %194, align 4, !dbg !1818
  %196 = load i32, ptr addrspace(271) %104, align 16, !dbg !1819
  %197 = and i32 %196, 128, !dbg !1821
  %198 = icmp eq i32 %197, 0, !dbg !1822
  br i1 %198, label %201, label %199, !dbg !1823

199:                                              ; preds = %177
  %200 = fneg float %195, !dbg !1824
  store float %200, ptr addrspace(271) %194, align 4, !dbg !1826
  br label %201, !dbg !1827

201:                                              ; preds = %199, %177
  %202 = load i32, ptr addrspace(271) %10, align 4, !dbg !1828
  %203 = and i32 %202, 8, !dbg !1830
  %204 = icmp eq i32 %203, 0, !dbg !1831
  br i1 %204, label %235, label %205, !dbg !1832

205:                                              ; preds = %201
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 256, !dbg !1833
  store float 0.000000e+00, ptr addrspace(271) %206, align 16, !dbg !1835
  %207 = load float, ptr addrspace(271) %23, align 4, !dbg !1836
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 264, !dbg !1837
  store float %207, ptr addrspace(271) %208, align 8, !dbg !1838
  %209 = load float, ptr addrspace(271) %24, align 16, !dbg !1839
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 260, !dbg !1840
  store float %209, ptr addrspace(271) %210, align 4, !dbg !1841
  %211 = load i32, ptr addrspace(271) %10, align 4, !dbg !1842
  %212 = and i32 %211, 16, !dbg !1844
  %213 = icmp eq i32 %212, 0, !dbg !1845
  br i1 %213, label %220, label %214, !dbg !1846

214:                                              ; preds = %205
  %215 = load float, ptr addrspace(271) %23, align 4, !dbg !1847
  %216 = call i32 @Port_Rand() #10, !dbg !1849
  %217 = sitofp i32 %216 to float, !dbg !1850
  %218 = fdiv float %217, 0x41DFFFFFE0000000, !dbg !1851
  %219 = fmul float %215, %218, !dbg !1852
  store float %219, ptr addrspace(271) %206, align 16, !dbg !1853
  br label %220, !dbg !1854

220:                                              ; preds = %214, %205
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 268, !dbg !1855
  store float 0.000000e+00, ptr addrspace(271) %221, align 4, !dbg !1856
  %222 = load float, ptr addrspace(271) %25, align 16, !dbg !1857
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 276, !dbg !1858
  store float %222, ptr addrspace(271) %223, align 4, !dbg !1859
  %224 = load float, ptr addrspace(271) %26, align 4, !dbg !1860
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 272, !dbg !1861
  store float %224, ptr addrspace(271) %225, align 16, !dbg !1862
  %226 = load i32, ptr addrspace(271) %10, align 4, !dbg !1863
  %227 = and i32 %226, 16, !dbg !1865
  %228 = icmp eq i32 %227, 0, !dbg !1866
  br i1 %228, label %235, label %229, !dbg !1867

229:                                              ; preds = %220
  %230 = load float, ptr addrspace(271) %25, align 16, !dbg !1868
  %231 = call i32 @Port_Rand() #10, !dbg !1870
  %232 = sitofp i32 %231 to float, !dbg !1871
  %233 = fdiv float %232, 0x41DFFFFFE0000000, !dbg !1872
  %234 = fmul float %230, %233, !dbg !1873
  store float %234, ptr addrspace(271) %221, align 4, !dbg !1874
  br label %235, !dbg !1875

235:                                              ; preds = %220, %229, %201
    #dbg_value(i32 0, !1678, !DIExpression(), !1687)
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 204
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 220
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 236
  %239 = load float, ptr addrspace(271) %27, align 4, !dbg !1876
  %240 = load float, ptr addrspace(271) %28, align 4, !dbg !1879
  %241 = call i32 @Port_Rand() #10, !dbg !1880
  %242 = sitofp i32 %241 to float, !dbg !1881
  %243 = fdiv float %242, 0x41DFFFFFE0000000, !dbg !1882
  %244 = fmul float %240, %243, !dbg !1883
  %245 = fadd float %239, %244, !dbg !1884
  store float %245, ptr addrspace(271) %236, align 4, !dbg !1885
  %246 = load float, ptr addrspace(271) %29, align 4, !dbg !1886
  %247 = load float, ptr addrspace(271) %30, align 4, !dbg !1887
  %248 = call i32 @Port_Rand() #10, !dbg !1888
  %249 = sitofp i32 %248 to float, !dbg !1889
  %250 = fdiv float %249, 0x41DFFFFFE0000000, !dbg !1890
  %251 = fmul float %247, %250, !dbg !1891
  %252 = fadd float %246, %251, !dbg !1892
  store float %252, ptr addrspace(271) %237, align 4, !dbg !1893
  %253 = load float, ptr addrspace(271) %31, align 4, !dbg !1894
  %254 = load float, ptr addrspace(271) %32, align 4, !dbg !1895
  %255 = call i32 @Port_Rand() #10, !dbg !1896
  %256 = sitofp i32 %255 to float, !dbg !1897
  %257 = fdiv float %256, 0x41DFFFFFE0000000, !dbg !1898
  %258 = fmul float %254, %257, !dbg !1899
  %259 = fadd float %253, %258, !dbg !1900
  store float %259, ptr addrspace(271) %238, align 4, !dbg !1901
    #dbg_value(i32 1, !1678, !DIExpression(), !1687)
  %260 = load float, ptr addrspace(271) %75, align 4, !dbg !1876
  %261 = load float, ptr addrspace(271) %76, align 4, !dbg !1879
  %262 = call i32 @Port_Rand() #10, !dbg !1880
  %263 = sitofp i32 %262 to float, !dbg !1881
  %264 = fdiv float %263, 0x41DFFFFFE0000000, !dbg !1882
  %265 = fmul float %261, %264, !dbg !1883
  %266 = fadd float %260, %265, !dbg !1902
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 208, !dbg !1903
  store float %266, ptr addrspace(271) %267, align 4, !dbg !1904
  %268 = load float, ptr addrspace(271) %77, align 4, !dbg !1886
  %269 = load float, ptr addrspace(271) %78, align 4, !dbg !1887
  %270 = call i32 @Port_Rand() #10, !dbg !1888
  %271 = sitofp i32 %270 to float, !dbg !1889
  %272 = fdiv float %271, 0x41DFFFFFE0000000, !dbg !1890
  %273 = fmul float %269, %272, !dbg !1891
  %274 = fadd float %268, %273, !dbg !1905
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 224, !dbg !1906
  store float %274, ptr addrspace(271) %275, align 4, !dbg !1907
  %276 = load float, ptr addrspace(271) %79, align 4, !dbg !1894
  %277 = load float, ptr addrspace(271) %80, align 4, !dbg !1895
  %278 = call i32 @Port_Rand() #10, !dbg !1896
  %279 = sitofp i32 %278 to float, !dbg !1897
  %280 = fdiv float %279, 0x41DFFFFFE0000000, !dbg !1898
  %281 = fmul float %277, %280, !dbg !1899
  %282 = fadd float %276, %281, !dbg !1908
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 240, !dbg !1909
  store float %282, ptr addrspace(271) %283, align 4, !dbg !1910
    #dbg_value(i32 2, !1678, !DIExpression(), !1687)
  %284 = load float, ptr addrspace(271) %81, align 4, !dbg !1876
  %285 = load float, ptr addrspace(271) %82, align 4, !dbg !1879
  %286 = call i32 @Port_Rand() #10, !dbg !1880
  %287 = sitofp i32 %286 to float, !dbg !1881
  %288 = fdiv float %287, 0x41DFFFFFE0000000, !dbg !1882
  %289 = fmul float %285, %288, !dbg !1883
  %290 = fadd float %284, %289, !dbg !1911
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 212, !dbg !1903
  store float %290, ptr addrspace(271) %291, align 4, !dbg !1912
  %292 = load float, ptr addrspace(271) %83, align 4, !dbg !1886
  %293 = load float, ptr addrspace(271) %84, align 4, !dbg !1887
  %294 = call i32 @Port_Rand() #10, !dbg !1888
  %295 = sitofp i32 %294 to float, !dbg !1889
  %296 = fdiv float %295, 0x41DFFFFFE0000000, !dbg !1890
  %297 = fmul float %293, %296, !dbg !1891
  %298 = fadd float %292, %297, !dbg !1913
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 228, !dbg !1906
  store float %298, ptr addrspace(271) %299, align 4, !dbg !1914
  %300 = load float, ptr addrspace(271) %85, align 4, !dbg !1894
  %301 = load float, ptr addrspace(271) %86, align 4, !dbg !1895
  %302 = call i32 @Port_Rand() #10, !dbg !1896
  %303 = sitofp i32 %302 to float, !dbg !1897
  %304 = fdiv float %303, 0x41DFFFFFE0000000, !dbg !1898
  %305 = fmul float %301, %304, !dbg !1899
  %306 = fadd float %300, %305, !dbg !1915
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 244, !dbg !1909
  store float %306, ptr addrspace(271) %307, align 4, !dbg !1916
    #dbg_value(i32 3, !1678, !DIExpression(), !1687)
  %308 = load float, ptr addrspace(271) %236, align 4, !dbg !1917
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 200, !dbg !1918
  store float %308, ptr addrspace(271) %309, align 8, !dbg !1919
  %310 = load float, ptr addrspace(271) %237, align 4, !dbg !1920
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 216, !dbg !1921
  store float %310, ptr addrspace(271) %311, align 8, !dbg !1922
  %312 = load float, ptr addrspace(271) %238, align 4, !dbg !1923
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 232, !dbg !1924
  store float %312, ptr addrspace(271) %313, align 8, !dbg !1925
  %314 = load i32, ptr addrspace(271) %10, align 4, !dbg !1926
  %315 = and i32 %314, 256, !dbg !1928
  %316 = icmp eq i32 %315, 0, !dbg !1929
  br i1 %316, label %321, label %317, !dbg !1930

317:                                              ; preds = %235
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 64, !dbg !1931
  %319 = addrspacecast ptr addrspace(271) %318 to ptr, !dbg !1933
  %320 = load float, ptr addrspace(271) %33, align 8, !dbg !1934
  call void @Vec4_Set(ptr noundef %319, float noundef 0.000000e+00, float noundef %320, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1935
  call void @Vec3_Normalize(ptr noundef %319, ptr noundef %319) #10, !dbg !1936
  br label %341, !dbg !1937

321:                                              ; preds = %235
  %322 = load float, ptr addrspace(271) %34, align 16, !dbg !1938
  %323 = load float, ptr addrspace(271) %35, align 4, !dbg !1940
  %324 = fsub float %322, %323, !dbg !1941
  %325 = call i32 @Port_Rand() #10, !dbg !1942
  %326 = sitofp i32 %325 to float, !dbg !1943
  %327 = fdiv float %326, 0x41DFFFFFE0000000, !dbg !1944
  %328 = fmul float %324, %327, !dbg !1945
    #dbg_value(float %328, !1670, !DIExpression(), !1687)
  %329 = load float, ptr addrspace(271) %35, align 4, !dbg !1946
  %330 = fadd float %329, %328, !dbg !1947
  %331 = call float @EftMath_WrapAngle(float noundef %330) #10, !dbg !1948
    #dbg_value(float %331, !1670, !DIExpression(), !1687)
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 64, !dbg !1949
  %333 = addrspacecast ptr addrspace(271) %332 to ptr, !dbg !1950
  call void @Vec4_Set(ptr noundef %333, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1951
  %334 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !1952
  %335 = addrspacecast ptr addrspace(271) %334 to ptr, !dbg !1953
  call void @Mtx_RotateX(ptr noundef nonnull %4, ptr noundef %335, float noundef %331) #10, !dbg !1954
  %336 = load float, ptr %36, align 4, !dbg !1955
  call void @Mtx_RotateZ(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %336) #10, !dbg !1956
  call void @Mtx_MulVec4(ptr noundef %333, ptr noundef nonnull %4, ptr noundef %333) #10, !dbg !1957
  %337 = load float, ptr addrspace(271) %37, align 8, !dbg !1958
  %338 = fadd float %337, 1.000000e+00, !dbg !1959
  %339 = load float, ptr addrspace(271) %332, align 16, !dbg !1960
  %340 = fmul float %339, %338, !dbg !1961
  store float %340, ptr addrspace(271) %332, align 16, !dbg !1962
  call void @Vec3_Normalize(ptr noundef %333, ptr noundef %333) #10, !dbg !1963
  call void @Mtx_MulVec4(ptr noundef %333, ptr noundef nonnull %38, ptr noundef %333) #10, !dbg !1964
  br label %341

341:                                              ; preds = %321, %317
  %342 = phi ptr [ %333, %321 ], [ %319, %317 ], !dbg !1965
  %343 = load float, ptr addrspace(271) %39, align 16, !dbg !1966
  %344 = load float, ptr addrspace(271) %40, align 4, !dbg !1967
  %345 = call i32 @Port_Rand() #10, !dbg !1968
  %346 = sitofp i32 %345 to float, !dbg !1969
  %347 = fdiv float %346, 0x41DFFFFFE0000000, !dbg !1970
  %348 = fmul float %344, %347, !dbg !1971
  %349 = fadd float %343, %348, !dbg !1972
    #dbg_value(float %349, !1670, !DIExpression(), !1687)
  %350 = load float, ptr %41, align 4, !dbg !1973
  %351 = fmul float %350, %349, !dbg !1974
  call void @Vec3_Scale(ptr noundef %105, ptr noundef %342, float noundef %351) #10, !dbg !1975
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 12, !dbg !1976
  store float 1.000000e+00, ptr addrspace(271) %352, align 4, !dbg !1977
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 16, !dbg !1978
  %354 = addrspacecast ptr addrspace(271) %353 to ptr, !dbg !1979
  call void @Vec4_Set(ptr noundef %354, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1980
  %355 = load float, ptr addrspace(271) %42, align 4, !dbg !1981
  %356 = load float, ptr addrspace(271) %43, align 16, !dbg !1982
  %357 = call i32 @Port_Rand() #10, !dbg !1983
  %358 = sitofp i32 %357 to float, !dbg !1984
  %359 = fdiv float %358, 0x41DFFFFFE0000000, !dbg !1985
  %360 = fmul float %356, %359, !dbg !1986
  %361 = fadd float %355, %360, !dbg !1987
  %362 = call i32 @Port_Rand() #10, !dbg !1988
  %363 = sitofp i32 %362 to float, !dbg !1989
  %364 = fdiv float %363, 0x41DFFFFFE0000000, !dbg !1990
  %365 = fmul float %364, %361, !dbg !1991
    #dbg_value(float %365, !1670, !DIExpression(), !1687)
  %366 = load float, ptr addrspace(271) %44, align 4, !dbg !1992
  %367 = load float, ptr addrspace(271) %45, align 8, !dbg !1993
  %368 = call i32 @Port_Rand() #10, !dbg !1994
  %369 = sitofp i32 %368 to float, !dbg !1995
  %370 = fdiv float %369, 0x41DFFFFFE0000000, !dbg !1996
  %371 = fmul float %367, %370, !dbg !1997
  %372 = fadd float %366, %371, !dbg !1998
  %373 = fadd float %365, %372, !dbg !1999
    #dbg_value(float %373, !1670, !DIExpression(), !1687)
  %374 = load float, ptr %41, align 4, !dbg !2000
  %375 = fmul float %374, %373, !dbg !2001
    #dbg_value(float %375, !1670, !DIExpression(), !1687)
  %376 = load i8, ptr addrspace(271) %46, align 4, !dbg !2002
  switch i8 %376, label %396 [
    i8 0, label %377
    i8 1, label %382
    i8 2, label %386
  ], !dbg !2003

377:                                              ; preds = %341
  call void @Vec4_Set(ptr noundef %354, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %375, float noundef 1.000000e+00) #10, !dbg !2004
  %378 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !2005
  %379 = addrspacecast ptr addrspace(271) %378 to ptr, !dbg !2006
  %380 = load float, ptr %51, align 16, !dbg !2007
  call void @Mtx_RotateX(ptr noundef nonnull %4, ptr noundef %379, float noundef %380) #10, !dbg !2008
  %381 = load float, ptr %47, align 4, !dbg !2009
  call void @Mtx_RotateY(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %381) #10, !dbg !2010
  call void @Mtx_MulVec4(ptr noundef %354, ptr noundef nonnull %4, ptr noundef %354) #10, !dbg !2011
  br label %396, !dbg !2012

382:                                              ; preds = %341
  call void @Vec4_Set(ptr noundef %354, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %375, float noundef 1.000000e+00) #10, !dbg !2013
  %383 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !2014
  %384 = addrspacecast ptr addrspace(271) %383 to ptr, !dbg !2015
  %385 = load float, ptr %47, align 4, !dbg !2016
  call void @Mtx_RotateY(ptr noundef nonnull %4, ptr noundef %384, float noundef %385) #10, !dbg !2017
  call void @Mtx_MulVec4(ptr noundef %354, ptr noundef nonnull %4, ptr noundef %354) #10, !dbg !2018
  br label %396, !dbg !2019

386:                                              ; preds = %341
  call void @Vec4_Set(ptr noundef %354, float noundef 0.000000e+00, float noundef %375, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2020
  %387 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !2021
  %388 = addrspacecast ptr addrspace(271) %387 to ptr, !dbg !2022
  %389 = load float, ptr %47, align 4, !dbg !2023
  call void @Mtx_RotateY(ptr noundef nonnull %4, ptr noundef %388, float noundef %389) #10, !dbg !2024
  %390 = load float, ptr %48, align 8, !dbg !2025
  call void @Mtx_RotateZ(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %390) #10, !dbg !2026
  call void @Mtx_MulVec4(ptr noundef %354, ptr noundef nonnull %4, ptr noundef %354) #10, !dbg !2027
  call void @Mtx_MulVec4(ptr noundef %354, ptr noundef nonnull %38, ptr noundef %354) #10, !dbg !2028
  %391 = load float, ptr addrspace(271) %49, align 4, !dbg !2029
  %392 = call i32 @Port_Rand() #10, !dbg !2030
  %393 = sitofp i32 %392 to float, !dbg !2031
  %394 = fdiv float %393, 0x41DFFFFFE0000000, !dbg !2032
  %395 = fmul float %391, %394, !dbg !2033
    #dbg_value(float %395, !1679, !DIExpression(), !2034)
    #dbg_value(ptr addrspace(271) %353, !1683, !DIExpression(), !2034)
    #dbg_value(ptr addrspace(271) poison, !1684, !DIExpression(), !2034)
    #dbg_value(ptr addrspace(271) %353, !1685, !DIExpression(), !2034)
  call void @Vec3_ScaleAdd(ptr noundef %354, ptr noundef nonnull %50, ptr noundef %354, float noundef %395) #10, !dbg !2035
  br label %396, !dbg !2036

396:                                              ; preds = %341, %386, %382, %377
  %397 = load i8, ptr addrspace(271) %52, align 1, !dbg !2037
  switch i8 %397, label %407 [
    i8 0, label %401
    i8 1, label %399
    i8 2, label %398
  ], !dbg !2038

398:                                              ; preds = %396
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef %354) #10, !dbg !2039
  call void @Vec3_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef %342) #10, !dbg !2041
  br label %399, !dbg !2042

399:                                              ; preds = %396, %398
  %400 = phi ptr [ %5, %398 ], [ %354, %396 ]
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef %400) #10, !dbg !2043
  br label %401, !dbg !2043

401:                                              ; preds = %399, %396
  %402 = phi ptr [ %342, %396 ], [ %5, %399 ]
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 80, !dbg !2043
  %404 = addrspacecast ptr addrspace(271) %403 to ptr, !dbg !2043
  call void @Vec3_Sub(ptr noundef %404, ptr noundef nonnull %50, ptr noundef %402) #10, !dbg !2043
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 92, !dbg !2043
  store float 1.000000e+00, ptr addrspace(271) %405, align 4, !dbg !2043
  call void @Vec3_Normalize(ptr noundef %404, ptr noundef %404) #10, !dbg !2043
  %406 = load float, ptr addrspace(271) %53, align 4, !dbg !2043
  call void @Vec3_Scale(ptr noundef %404, ptr noundef %404, float noundef %406) #10, !dbg !2043
  br label %407, !dbg !2044

407:                                              ; preds = %401, %396
  %408 = load float, ptr addrspace(271) %33, align 8, !dbg !2044
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 84, !dbg !2045
  %410 = load float, ptr addrspace(271) %409, align 4, !dbg !2046
  %411 = fadd float %408, %410, !dbg !2047
  store float %411, ptr addrspace(271) %409, align 4, !dbg !2048
  %412 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 96, !dbg !2049
  %413 = addrspacecast ptr addrspace(271) %412 to ptr, !dbg !2050
  call void @Vec4_Set(ptr noundef %413, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2051
  %414 = load float, ptr addrspace(271) %8, align 16, !dbg !2052
  %415 = load float, ptr addrspace(271) %54, align 16, !dbg !2053
  %416 = call i32 @Port_Rand() #10, !dbg !2054
  %417 = sitofp i32 %416 to float, !dbg !2055
  %418 = fdiv float %417, 0x41DFFFFFE0000000, !dbg !2056
  %419 = fmul float %415, %418, !dbg !2057
  %420 = fadd float %414, %419, !dbg !2058
  %421 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 128, !dbg !2059
  store float %420, ptr addrspace(271) %421, align 16, !dbg !2060
  %422 = load float, ptr addrspace(271) %55, align 4, !dbg !2061
  %423 = load float, ptr addrspace(271) %56, align 4, !dbg !2062
  %424 = call i32 @Port_Rand() #10, !dbg !2063
  %425 = sitofp i32 %424 to float, !dbg !2064
  %426 = fdiv float %425, 0x41DFFFFFE0000000, !dbg !2065
  %427 = fmul float %423, %426, !dbg !2066
  %428 = fadd float %422, %427, !dbg !2067
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 132, !dbg !2068
  store float %428, ptr addrspace(271) %429, align 4, !dbg !2069
  %430 = load float, ptr addrspace(271) %57, align 8, !dbg !2070
  %431 = load float, ptr addrspace(271) %58, align 8, !dbg !2071
  %432 = call i32 @Port_Rand() #10, !dbg !2072
  %433 = sitofp i32 %432 to float, !dbg !2073
  %434 = fdiv float %433, 0x41DFFFFFE0000000, !dbg !2074
  %435 = fmul float %431, %434, !dbg !2075
  %436 = fadd float %430, %435, !dbg !2076
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 136, !dbg !2077
  store float %436, ptr addrspace(271) %437, align 8, !dbg !2078
  %438 = load float, ptr addrspace(271) %59, align 4, !dbg !2079
  %439 = load float, ptr addrspace(271) %60, align 4, !dbg !2080
  %440 = call i32 @Port_Rand() #10, !dbg !2081
  %441 = sitofp i32 %440 to float, !dbg !2082
  %442 = fdiv float %441, 0x41DFFFFFE0000000, !dbg !2083
  %443 = fmul float %439, %442, !dbg !2084
  %444 = fadd float %438, %443, !dbg !2085
  %445 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 140, !dbg !2086
  store float %444, ptr addrspace(271) %445, align 4, !dbg !2087
  %446 = load float, ptr addrspace(271) %61, align 16, !dbg !2088
  %447 = load float, ptr addrspace(271) %62, align 16, !dbg !2089
  %448 = call i32 @Port_Rand() #10, !dbg !2090
  %449 = sitofp i32 %448 to float, !dbg !2091
  %450 = fdiv float %449, 0x41DFFFFFE0000000, !dbg !2092
  %451 = fmul float %447, %450, !dbg !2093
  %452 = fadd float %446, %451, !dbg !2094
  %453 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 144, !dbg !2095
  store float %452, ptr addrspace(271) %453, align 16, !dbg !2096
  %454 = load float, ptr addrspace(271) %63, align 4, !dbg !2097
  %455 = load float, ptr addrspace(271) %64, align 4, !dbg !2098
  %456 = call i32 @Port_Rand() #10, !dbg !2099
  %457 = sitofp i32 %456 to float, !dbg !2100
  %458 = fdiv float %457, 0x41DFFFFFE0000000, !dbg !2101
  %459 = fmul float %455, %458, !dbg !2102
  %460 = fadd float %454, %459, !dbg !2103
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 148, !dbg !2104
  store float %460, ptr addrspace(271) %461, align 4, !dbg !2105
  %462 = load float, ptr addrspace(271) %65, align 8, !dbg !2106
  %463 = load float, ptr addrspace(271) %66, align 8, !dbg !2107
  %464 = call i32 @Port_Rand() #10, !dbg !2108
  %465 = sitofp i32 %464 to float, !dbg !2109
  %466 = fdiv float %465, 0x41DFFFFFE0000000, !dbg !2110
  %467 = fmul float %463, %466, !dbg !2111
  %468 = fadd float %462, %467, !dbg !2112
  %469 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 152, !dbg !2113
  store float %468, ptr addrspace(271) %469, align 8, !dbg !2114
  %470 = load float, ptr addrspace(271) %67, align 4, !dbg !2115
  %471 = load float, ptr addrspace(271) %68, align 4, !dbg !2116
  %472 = call i32 @Port_Rand() #10, !dbg !2117
  %473 = sitofp i32 %472 to float, !dbg !2118
  %474 = fdiv float %473, 0x41DFFFFFE0000000, !dbg !2119
  %475 = fmul float %471, %474, !dbg !2120
  %476 = fadd float %470, %475, !dbg !2121
  %477 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 156, !dbg !2122
  store float %476, ptr addrspace(271) %477, align 4, !dbg !2123
  %478 = addrspacecast ptr addrspace(271) %453 to ptr, !dbg !2124
  %479 = addrspacecast ptr addrspace(271) %421 to ptr, !dbg !2125
  call void @Vec4_Sub(ptr noundef %478, ptr noundef %478, ptr noundef %479) #10, !dbg !2126
  %480 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 112, !dbg !2127
  %481 = addrspacecast ptr addrspace(271) %480 to ptr, !dbg !2128
  call void @Vec4_Copy(ptr noundef %481, ptr noundef %479) #10, !dbg !2129
  %482 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 280, !dbg !2130
  store float 0.000000e+00, ptr addrspace(271) %482, align 8, !dbg !2131
  %483 = load float, ptr addrspace(271) %69, align 4, !dbg !2132
  %484 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 192, !dbg !2133
  store float %483, ptr addrspace(271) %484, align 16, !dbg !2134
  %485 = fcmp ugt float %483, 0.000000e+00, !dbg !2135
  br i1 %485, label %489, label %486, !dbg !2137

486:                                              ; preds = %407
  %487 = load i32, ptr addrspace(271) %104, align 16, !dbg !2138
  %488 = or i32 %487, 2, !dbg !2140
  store i32 %488, ptr addrspace(271) %104, align 16, !dbg !2141
  br label %489, !dbg !2142

489:                                              ; preds = %486, %407
  %490 = load float, ptr addrspace(271) %18, align 16, !dbg !2143
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 196, !dbg !2144
  store float %490, ptr addrspace(271) %491, align 4, !dbg !2145
  %492 = load float, ptr addrspace(271) %158, align 4, !dbg !2146
  %493 = fcmp ugt float %490, 0.000000e+00, !dbg !2148
  br i1 %493, label %497, label %494, !dbg !2150

494:                                              ; preds = %489
  %495 = load i32, ptr addrspace(271) %104, align 16, !dbg !2151
  %496 = or i32 %495, 4, !dbg !2153
  store i32 %496, ptr addrspace(271) %104, align 16, !dbg !2154
  br label %499, !dbg !2155

497:                                              ; preds = %489
  %498 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 188, !dbg !2156
  store float %490, ptr addrspace(271) %498, align 4, !dbg !2158
  br label %499

499:                                              ; preds = %497, %494
  %500 = load i8, ptr addrspace(271) %70, align 4, !dbg !2159
  %501 = icmp eq i8 %500, 1, !dbg !2161
  br i1 %501, label %502, label %536, !dbg !2162

502:                                              ; preds = %499
    #dbg_value(float 0.000000e+00, !1673, !DIExpression(), !1687)
  %503 = load float, ptr addrspace(271) %161, align 16, !dbg !2163
  %504 = fsub float %492, %503, !dbg !2165
    #dbg_value(float %504, !1672, !DIExpression(), !1687)
    #dbg_value(float 0.000000e+00, !1671, !DIExpression(), !1687)
  %505 = fcmp ogt float %492, 0.000000e+00, !dbg !2166
  br i1 %505, label %506, label %535, !dbg !2168

506:                                              ; preds = %502
  %507 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 208
  %508 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 212
  br label %509, !dbg !2168

509:                                              ; preds = %506, %528
  %510 = phi float [ 0.000000e+00, %506 ], [ %532, %528 ]
  %511 = phi float [ 0.000000e+00, %506 ], [ %531, %528 ]
    #dbg_value(float %510, !1671, !DIExpression(), !1687)
    #dbg_value(float %511, !1673, !DIExpression(), !1687)
  call void @Vec3_Scale(ptr noundef nonnull %6, ptr noundef %342, float noundef %511) #10, !dbg !2169
  call void @Vec3_Add(ptr noundef %105, ptr noundef %105, ptr noundef nonnull %6) #10, !dbg !2171
  %512 = load float, ptr addrspace(271) %161, align 16, !dbg !2172
  %513 = fcmp ult float %510, %512, !dbg !2174
  %514 = load float, ptr addrspace(271) %507, align 16, !dbg !2175
  br i1 %513, label %522, label %515, !dbg !2176

515:                                              ; preds = %509
  %516 = fsub float %510, %512, !dbg !2177
  %517 = fdiv float %516, %504, !dbg !2179
    #dbg_value(float %517, !1674, !DIExpression(), !1687)
  %518 = load float, ptr addrspace(271) %508, align 4, !dbg !2180
  %519 = fsub float %518, %514, !dbg !2181
  %520 = fmul float %517, %519, !dbg !2182
  %521 = fadd float %514, %520, !dbg !2183
    #dbg_value(float %521, !1673, !DIExpression(), !1687)
  br label %528, !dbg !2184

522:                                              ; preds = %509
  %523 = fdiv float %510, %512, !dbg !2185
    #dbg_value(float %523, !1674, !DIExpression(), !1687)
  %524 = load float, ptr addrspace(271) %236, align 4, !dbg !2187
  %525 = fsub float %514, %524, !dbg !2188
  %526 = fmul float %523, %525, !dbg !2189
  %527 = fadd float %524, %526, !dbg !2190
    #dbg_value(float %527, !1673, !DIExpression(), !1687)
  br label %528

528:                                              ; preds = %522, %515
  %529 = phi float [ %521, %515 ], [ %527, %522 ], !dbg !2175
    #dbg_value(float %529, !1673, !DIExpression(), !1687)
  %530 = load float, ptr %41, align 4, !dbg !2191
  %531 = fmul float %529, %530, !dbg !2192
    #dbg_value(float %531, !1673, !DIExpression(), !1687)
  %532 = fadd float %510, 1.000000e+00, !dbg !2193
    #dbg_value(float %532, !1671, !DIExpression(), !1687)
  %533 = load float, ptr addrspace(271) %158, align 4, !dbg !2194
  %534 = fcmp olt float %532, %533, !dbg !2195
  br i1 %534, label %509, label %535, !dbg !2196, !llvm.loop !2197

535:                                              ; preds = %528, %502
  call void @Vec3_Scale(ptr noundef %342, ptr noundef %342, float noundef -1.000000e+00) #10, !dbg !2200
  br label %536, !dbg !2201

536:                                              ; preds = %535, %499
  %537 = load float, ptr addrspace(271) %71, align 8, !dbg !2202
  %538 = load float, ptr addrspace(271) %72, align 4, !dbg !2203
  %539 = call i32 @Port_Rand() #10, !dbg !2204
  %540 = sitofp i32 %539 to float, !dbg !2205
  %541 = fdiv float %540, 0x41DFFFFFE0000000, !dbg !2206
  %542 = fmul float %538, %541, !dbg !2207
  %543 = fadd float %537, %542, !dbg !2208
  %544 = load float, ptr %36, align 4, !dbg !2209
  %545 = fadd float %544, %543, !dbg !2210
  store float %545, ptr %36, align 4, !dbg !2211
  %546 = add nsw i32 %88, -1, !dbg !2212
    #dbg_value(i32 %546, !1668, !DIExpression(), !1687)
  %547 = call float @EftMath_WrapAngle(float noundef %545) #10, !dbg !2213
  store float %547, ptr %36, align 4, !dbg !2214
  call void @Vec3_Add(ptr noundef nonnull %51, ptr noundef nonnull %51, ptr noundef nonnull %73) #10, !dbg !2215
  %548 = load float, ptr %51, align 16, !dbg !2216
  %549 = call float @EftMath_WrapAngle(float noundef %548) #10, !dbg !2217
  store float %549, ptr %51, align 16, !dbg !2218
  %550 = load float, ptr %47, align 4, !dbg !2219
  %551 = call float @EftMath_WrapAngle(float noundef %550) #10, !dbg !2220
  store float %551, ptr %47, align 4, !dbg !2221
  %552 = load float, ptr %48, align 8, !dbg !2222
  %553 = call float @EftMath_WrapAngle(float noundef %552) #10, !dbg !2223
  store float %553, ptr %48, align 8, !dbg !2224
  %554 = load i16, ptr %74, align 4, !dbg !2225
  %555 = add i16 %554, 1, !dbg !2226
  store i16 %555, ptr %74, align 4, !dbg !2227
  %556 = icmp sgt i32 %88, 1, !dbg !2228
  br i1 %556, label %87, label %557, !dbg !2229, !llvm.loop !2230

557:                                              ; preds = %536, %130, %124, %3
  %558 = phi i32 [ 1, %3 ], [ 0, %124 ], [ 1, %536 ], [ 0, %130 ], !dbg !1687
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2233
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !2233
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2233
  ret i32 %558, !dbg !2234
}

; Function Attrs: noimplicitfloat
declare !dbg !2235 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2238 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2241 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2244 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2245 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2249 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2250 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2253 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2254 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2255 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2258 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2259 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_StepPtcls(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2260 {
    #dbg_value(ptr %0, !2262, !DIExpression(), !2274)
    #dbg_value(ptr %1, !2263, !DIExpression(), !2274)
    #dbg_value(ptr addrspace(271) poison, !2264, !DIExpression(), !2274)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2275
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2276
    #dbg_value(ptr addrspace(271) %4, !2265, !DIExpression(), !2274)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !2277
  %6 = load ptr addrspace(271), ptr %5, align 16, !dbg !2278
    #dbg_value(ptr addrspace(271) %6, !2266, !DIExpression(), !2274)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2279
  br i1 %7, label %426, label %8, !dbg !2281

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2282
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2283
    #dbg_value(ptr addrspace(271) %10, !2264, !DIExpression(), !2274)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 468
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 476
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 292
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 296
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 196
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 188
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 192
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 208
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 200
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 204
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 472
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 496
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 480
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 14
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 484
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 488
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 88
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 76
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 68
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 80
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 72
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 84
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 7
  br label %37, !dbg !2284

37:                                               ; preds = %8, %422
  %38 = phi ptr addrspace(271) [ %424, %422 ], [ %6, %8 ], !dbg !2274
    #dbg_value(ptr addrspace(271) %38, !2266, !DIExpression(), !2274)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 168, !dbg !2285
  %40 = load float, ptr addrspace(271) %39, align 8, !dbg !2285
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 172, !dbg !2288
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !2288
  %43 = fcmp olt float %40, %42, !dbg !2289
  br i1 %43, label %44, label %398, !dbg !2290

44:                                               ; preds = %37
  %45 = fdiv float %40, %42, !dbg !2291
    #dbg_value(float %45, !2270, !DIExpression(), !2274)
  %46 = fcmp ogt float %45, 1.000000e+00, !dbg !2293
  %47 = select i1 %46, float 1.000000e+00, float %45, !dbg !2295
    #dbg_value(float %47, !2270, !DIExpression(), !2274)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 160, !dbg !2296
  %49 = load i32, ptr addrspace(271) %48, align 16, !dbg !2296
  %50 = and i32 %49, 8, !dbg !2298
  %51 = icmp eq i32 %50, 0, !dbg !2299
  br i1 %51, label %52, label %72, !dbg !2300

52:                                               ; preds = %44
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 176, !dbg !2301
  %54 = load float, ptr addrspace(271) %53, align 16, !dbg !2301
  %55 = fcmp ult float %40, %54, !dbg !2302
  br i1 %55, label %72, label %56, !dbg !2303

56:                                               ; preds = %52
  %57 = or disjoint i32 %49, 8, !dbg !2304
  store i32 %57, ptr addrspace(271) %48, align 16, !dbg !2306
  %58 = load float, ptr addrspace(271) %13, align 4, !dbg !2307
  %59 = load float, ptr addrspace(271) %14, align 8, !dbg !2308
  %60 = tail call i32 @Port_Rand() #10, !dbg !2309
  %61 = sitofp i32 %60 to float, !dbg !2310
  %62 = fdiv float %61, 0x41DFFFFFE0000000, !dbg !2311
  %63 = fmul float %59, %62, !dbg !2312
  %64 = fadd float %58, %63, !dbg !2313
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 252, !dbg !2314
  store float %64, ptr addrspace(271) %65, align 4, !dbg !2315
  %66 = tail call float @EftMath_WrapAngle(float noundef %64) #10, !dbg !2316
  store float %66, ptr addrspace(271) %65, align 4, !dbg !2317
  %67 = load i32, ptr addrspace(271) %48, align 16, !dbg !2318
  %68 = and i32 %67, 128, !dbg !2320
  %69 = icmp eq i32 %68, 0, !dbg !2321
  br i1 %69, label %72, label %70, !dbg !2322

70:                                               ; preds = %56
  %71 = fneg float %66, !dbg !2323
  store float %71, ptr addrspace(271) %65, align 4, !dbg !2325
  br label %72, !dbg !2326

72:                                               ; preds = %56, %70, %52, %44
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 252, !dbg !2327
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !2327
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 248, !dbg !2328
  %76 = load float, ptr addrspace(271) %75, align 8, !dbg !2329
  %77 = fadd float %74, %76, !dbg !2330
  store float %77, ptr addrspace(271) %75, align 8, !dbg !2331
  %78 = tail call float @EftMath_WrapAngle(float noundef %77) #10, !dbg !2332
  store float %78, ptr addrspace(271) %75, align 8, !dbg !2333
  %79 = load i32, ptr addrspace(271) %48, align 16, !dbg !2334
  %80 = and i32 %79, 8, !dbg !2336
  %81 = icmp eq i32 %80, 0, !dbg !2337
  %82 = load float, ptr addrspace(271) %39, align 8, !dbg !2338
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 176, !dbg !2338
  %84 = load float, ptr addrspace(271) %83, align 16, !dbg !2338
  br i1 %81, label %85, label %87, !dbg !2339

85:                                               ; preds = %72
  %86 = fdiv float %82, %84, !dbg !2340
    #dbg_value(float %86, !2271, !DIExpression(), !2274)
  br label %92, !dbg !2342

87:                                               ; preds = %72
  %88 = fsub float %82, %84, !dbg !2343
  %89 = load float, ptr addrspace(271) %41, align 4, !dbg !2345
  %90 = fsub float %89, %84, !dbg !2346
  %91 = fdiv float %88, %90, !dbg !2347
    #dbg_value(float %91, !2271, !DIExpression(), !2274)
  br label %92

92:                                               ; preds = %87, %85
  %93 = phi i32 [ 208, %87 ], [ 204, %85 ]
  %94 = phi i32 [ 212, %87 ], [ 208, %85 ]
  %95 = phi float [ %91, %87 ], [ %86, %85 ]
  %96 = phi i32 [ 224, %87 ], [ 220, %85 ]
  %97 = phi i32 [ 228, %87 ], [ 224, %85 ]
  %98 = phi i32 [ 240, %87 ], [ 236, %85 ]
  %99 = phi i32 [ 244, %87 ], [ 240, %85 ]
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 %93, !dbg !2338
  %101 = load float, ptr addrspace(271) %100, align 4, !dbg !2338
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 %94, !dbg !2338
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !2338
  %104 = fsub float %103, %101, !dbg !2338
  %105 = fmul float %95, %104, !dbg !2338
  %106 = fadd float %101, %105, !dbg !2338
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 %96, !dbg !2338
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !2338
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 %97, !dbg !2338
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !2338
  %111 = fsub float %110, %108, !dbg !2338
  %112 = fmul float %95, %111, !dbg !2338
  %113 = fadd float %108, %112, !dbg !2338
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 %98, !dbg !2338
  %115 = load float, ptr addrspace(271) %114, align 4, !dbg !2338
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 %99, !dbg !2338
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !2338
  %118 = fsub float %117, %115, !dbg !2338
  %119 = fmul float %95, %118, !dbg !2338
  %120 = fadd float %115, %119, !dbg !2338
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 200, !dbg !2338
  store float %106, ptr addrspace(271) %121, align 8, !dbg !2338
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 216, !dbg !2338
  store float %113, ptr addrspace(271) %122, align 8, !dbg !2338
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 232, !dbg !2338
  store float %120, ptr addrspace(271) %123, align 8, !dbg !2338
  %124 = load float, ptr %15, align 4, !dbg !2348
  %125 = fmul float %124, %106, !dbg !2349
  store float %125, ptr addrspace(271) %121, align 8, !dbg !2350
  %126 = load float, ptr %15, align 4, !dbg !2351
  %127 = fmul float %126, %113, !dbg !2352
  store float %127, ptr addrspace(271) %122, align 8, !dbg !2353
  %128 = load float, ptr %15, align 4, !dbg !2354
  %129 = fmul float %128, %120, !dbg !2355
  store float %129, ptr addrspace(271) %123, align 8, !dbg !2356
  %130 = load i32, ptr addrspace(271) %4, align 4, !dbg !2357
  %131 = and i32 %130, 8, !dbg !2359
  %132 = icmp eq i32 %131, 0, !dbg !2360
  br i1 %132, label %188, label %133, !dbg !2361

133:                                              ; preds = %92
  %134 = load float, ptr addrspace(271) %16, align 4, !dbg !2362
  %135 = fcmp ogt float %134, 0.000000e+00, !dbg !2365
  br i1 %135, label %136, label %160, !dbg !2366

136:                                              ; preds = %133
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 256, !dbg !2367
  %138 = load float, ptr addrspace(271) %137, align 16, !dbg !2367
  %139 = fdiv float %138, %134, !dbg !2369
    #dbg_value(float %139, !2271, !DIExpression(), !2274)
  %140 = load float, ptr addrspace(271) %17, align 4, !dbg !2370
  %141 = load float, ptr addrspace(271) %18, align 16, !dbg !2371
  %142 = fmul float %139, %141, !dbg !2372
  %143 = fadd float %140, %142, !dbg !2373
    #dbg_value(float %143, !2272, !DIExpression(), !2274)
  %144 = fmul float %127, %143, !dbg !2374
  store float %144, ptr addrspace(271) %122, align 8, !dbg !2375
  %145 = and i32 %79, 16, !dbg !2376
  %146 = icmp eq i32 %145, 0, !dbg !2378
  br i1 %146, label %147, label %153, !dbg !2379

147:                                              ; preds = %136
  %148 = fadd float %138, 1.000000e+00, !dbg !2380
  store float %148, ptr addrspace(271) %137, align 16, !dbg !2382
  %149 = load float, ptr addrspace(271) %16, align 4, !dbg !2383
  %150 = fcmp ult float %148, %149, !dbg !2385
  br i1 %150, label %160, label %151, !dbg !2386

151:                                              ; preds = %147
  store float %149, ptr addrspace(271) %137, align 16, !dbg !2387
  %152 = or disjoint i32 %79, 16, !dbg !2389
  br label %158, !dbg !2390

153:                                              ; preds = %136
  %154 = fadd float %138, -1.000000e+00, !dbg !2391
  store float %154, ptr addrspace(271) %137, align 16, !dbg !2393
  %155 = fcmp ugt float %154, 0.000000e+00, !dbg !2394
  br i1 %155, label %160, label %156, !dbg !2396

156:                                              ; preds = %153
  store float 0.000000e+00, ptr addrspace(271) %137, align 16, !dbg !2397
  %157 = and i32 %79, -17, !dbg !2399
  br label %158, !dbg !2400

158:                                              ; preds = %156, %151
  %159 = phi i32 [ %152, %151 ], [ %157, %156 ]
  store i32 %159, ptr addrspace(271) %48, align 16, !dbg !2401
  br label %160, !dbg !2402

160:                                              ; preds = %158, %147, %153, %133
  %161 = phi i32 [ %79, %153 ], [ %79, %147 ], [ %79, %133 ], [ %159, %158 ]
  %162 = load float, ptr addrspace(271) %19, align 16, !dbg !2402
  %163 = fcmp ogt float %162, 0.000000e+00, !dbg !2404
  br i1 %163, label %164, label %188, !dbg !2405

164:                                              ; preds = %160
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 268, !dbg !2406
  %166 = load float, ptr addrspace(271) %165, align 4, !dbg !2406
  %167 = fdiv float %166, %162, !dbg !2408
    #dbg_value(float %167, !2271, !DIExpression(), !2274)
  %168 = load float, ptr addrspace(271) %20, align 8, !dbg !2409
  %169 = load float, ptr addrspace(271) %21, align 4, !dbg !2410
  %170 = fmul float %167, %169, !dbg !2411
  %171 = fadd float %168, %170, !dbg !2412
    #dbg_value(float %171, !2272, !DIExpression(), !2274)
  %172 = fmul float %129, %171, !dbg !2413
  store float %172, ptr addrspace(271) %123, align 8, !dbg !2414
  %173 = and i32 %161, 32, !dbg !2415
  %174 = icmp eq i32 %173, 0, !dbg !2417
  br i1 %174, label %175, label %181, !dbg !2418

175:                                              ; preds = %164
  %176 = fadd float %166, 1.000000e+00, !dbg !2419
  store float %176, ptr addrspace(271) %165, align 4, !dbg !2421
  %177 = load float, ptr addrspace(271) %19, align 16, !dbg !2422
  %178 = fcmp ult float %176, %177, !dbg !2424
  br i1 %178, label %188, label %179, !dbg !2425

179:                                              ; preds = %175
  store float %177, ptr addrspace(271) %165, align 4, !dbg !2426
  %180 = or disjoint i32 %161, 32, !dbg !2428
  br label %186, !dbg !2429

181:                                              ; preds = %164
  %182 = fadd float %166, -1.000000e+00, !dbg !2430
  store float %182, ptr addrspace(271) %165, align 4, !dbg !2432
  %183 = fcmp ugt float %182, 0.000000e+00, !dbg !2433
  br i1 %183, label %188, label %184, !dbg !2435

184:                                              ; preds = %181
  store float 0.000000e+00, ptr addrspace(271) %165, align 4, !dbg !2436
  %185 = and i32 %161, -33, !dbg !2438
  br label %186, !dbg !2439

186:                                              ; preds = %179, %184
  %187 = phi i32 [ %185, %184 ], [ %180, %179 ]
  store i32 %187, ptr addrspace(271) %48, align 16, !dbg !2440
  br label %188, !dbg !2441

188:                                              ; preds = %186, %160, %181, %175, %92
  %189 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !2441
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 64, !dbg !2442
  %191 = addrspacecast ptr addrspace(271) %190 to ptr, !dbg !2443
  tail call void @Vec3_ScaleAdd(ptr noundef %189, ptr noundef %191, ptr noundef %189, float noundef %125) #10, !dbg !2444
  %192 = load i32, ptr addrspace(271) %48, align 16, !dbg !2445
  %193 = and i32 %192, 256, !dbg !2447
  %194 = icmp eq i32 %193, 0, !dbg !2448
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !2449
  %196 = addrspacecast ptr addrspace(271) %195 to ptr, !dbg !2449
  br i1 %194, label %197, label %202, !dbg !2450

197:                                              ; preds = %188
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 32, !dbg !2451
  %199 = addrspacecast ptr addrspace(271) %198 to ptr, !dbg !2453
  tail call void @Vec3_Add(ptr noundef %199, ptr noundef %189, ptr noundef %196) #10, !dbg !2454
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 48, !dbg !2455
  %201 = addrspacecast ptr addrspace(271) %200 to ptr, !dbg !2456
  tail call void @Vec3_Add(ptr noundef %201, ptr noundef %199, ptr noundef nonnull %1) #10, !dbg !2457
  br label %207, !dbg !2458

202:                                              ; preds = %188
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 48, !dbg !2459
  %204 = addrspacecast ptr addrspace(271) %203 to ptr, !dbg !2461
  tail call void @Vec3_Add(ptr noundef %204, ptr noundef %189, ptr noundef %196) #10, !dbg !2462
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 32, !dbg !2463
  %206 = addrspacecast ptr addrspace(271) %205 to ptr, !dbg !2464
  tail call void @Vec3_Add(ptr noundef %204, ptr noundef %204, ptr noundef %206) #10, !dbg !2465
  br label %207

207:                                              ; preds = %202, %197
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 80, !dbg !2466
  %209 = addrspacecast ptr addrspace(271) %208 to ptr, !dbg !2467
  tail call void @Vec3_Add(ptr noundef %191, ptr noundef %191, ptr noundef %209) #10, !dbg !2468
  tail call void @Vec3_Normalize(ptr noundef %191, ptr noundef %191) #10, !dbg !2469
  %210 = load i32, ptr %22, align 8, !dbg !2470
  %211 = and i32 %210, 64, !dbg !2472
  %212 = icmp eq i32 %211, 0, !dbg !2473
  br i1 %212, label %223, label %213, !dbg !2474

213:                                              ; preds = %207
  %214 = load i32, ptr addrspace(271) %48, align 16, !dbg !2475
  %215 = and i32 %214, 256, !dbg !2476
  %216 = icmp eq i32 %215, 0, !dbg !2477
  br i1 %216, label %217, label %223, !dbg !2478

217:                                              ; preds = %213
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 32, !dbg !2479
  %219 = addrspacecast ptr addrspace(271) %218 to ptr, !dbg !2481
  tail call void @Vec4_Copy(ptr noundef %219, ptr noundef nonnull %1) #10, !dbg !2482
  %220 = load i32, ptr addrspace(271) %48, align 16, !dbg !2483
  %221 = or i32 %220, 256, !dbg !2484
  store i32 %221, ptr addrspace(271) %48, align 16, !dbg !2485
  %222 = load i32, ptr %22, align 8, !dbg !2486
  br label %223, !dbg !2488

223:                                              ; preds = %217, %213, %207
  %224 = phi i32 [ %222, %217 ], [ %210, %213 ], [ %210, %207 ], !dbg !2486
  %225 = and i32 %224, 32, !dbg !2489
  %226 = icmp eq i32 %225, 0, !dbg !2490
  br i1 %226, label %261, label %227, !dbg !2491

227:                                              ; preds = %223
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 164, !dbg !2492
  %229 = load float, ptr addrspace(271) %228, align 4, !dbg !2492
  %230 = load float, ptr %23, align 16, !dbg !2494
  %231 = fdiv float %229, %230, !dbg !2495
    #dbg_value(float %231, !2271, !DIExpression(), !2274)
  %232 = fadd float %229, 1.000000e+00, !dbg !2496
    #dbg_value(float %232, !2272, !DIExpression(), !2274)
  %233 = load i32, ptr %24, align 16, !dbg !2497
  %234 = sitofp i32 %233 to float, !dbg !2498
  %235 = fmul float %231, %234, !dbg !2499
  %236 = fptosi float %235 to i32, !dbg !2500
    #dbg_value(i32 %236, !2273, !DIExpression(), !2274)
  %237 = load i8, ptr addrspace(271) %25, align 2, !dbg !2501
  %238 = zext i8 %237 to i32, !dbg !2502
  %239 = srem i32 %236, %238, !dbg !2503
  %240 = sitofp i32 %239 to float, !dbg !2504
  %241 = load float, ptr %26, align 4, !dbg !2505
  %242 = fmul float %241, %240, !dbg !2506
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 96, !dbg !2507
  store float %242, ptr addrspace(271) %243, align 16, !dbg !2508
  %244 = load float, ptr %26, align 4, !dbg !2509
  %245 = fadd float %242, %244, !dbg !2510
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 100, !dbg !2511
  store float %245, ptr addrspace(271) %246, align 4, !dbg !2512
  %247 = load i8, ptr addrspace(271) %25, align 2, !dbg !2513
  %248 = zext i8 %247 to i32, !dbg !2514
  %249 = sdiv i32 %236, %248, !dbg !2515
  %250 = sitofp i32 %249 to float, !dbg !2516
  %251 = load float, ptr %27, align 8, !dbg !2517
  %252 = fmul float %251, %250, !dbg !2518
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 104, !dbg !2519
  store float %252, ptr addrspace(271) %253, align 8, !dbg !2520
  %254 = load float, ptr %27, align 8, !dbg !2521
  %255 = fadd float %252, %254, !dbg !2522
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 108, !dbg !2523
  store float %255, ptr addrspace(271) %256, align 4, !dbg !2524
  store float %232, ptr addrspace(271) %228, align 4, !dbg !2525
  %257 = load float, ptr %23, align 16, !dbg !2526
  %258 = fcmp ult float %232, %257, !dbg !2528
  br i1 %258, label %261, label %259, !dbg !2529

259:                                              ; preds = %227
  %260 = fsub float %232, %257, !dbg !2530
  store float %260, ptr addrspace(271) %228, align 4, !dbg !2532
  br label %261, !dbg !2533

261:                                              ; preds = %227, %259, %223
  %262 = load i32, ptr %22, align 8, !dbg !2534
  %263 = and i32 %262, 512, !dbg !2536
  %264 = icmp eq i32 %263, 0, !dbg !2537
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 112, !dbg !2538
  %266 = addrspacecast ptr addrspace(271) %265 to ptr, !dbg !2538
  br i1 %264, label %272, label %267, !dbg !2539

267:                                              ; preds = %261
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 144, !dbg !2540
  %269 = addrspacecast ptr addrspace(271) %268 to ptr, !dbg !2542
  tail call void @Vec4_Scale(ptr noundef %266, ptr noundef %269, float noundef %47) #10, !dbg !2543
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 128, !dbg !2544
  %271 = addrspacecast ptr addrspace(271) %270 to ptr, !dbg !2545
  tail call void @Vec4_Add(ptr noundef %266, ptr noundef %266, ptr noundef %271) #10, !dbg !2546
  br label %275, !dbg !2547

272:                                              ; preds = %261
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 128, !dbg !2548
  %274 = addrspacecast ptr addrspace(271) %273 to ptr, !dbg !2550
  tail call void @Vec4_Copy(ptr noundef %266, ptr noundef %274) #10, !dbg !2551
  br label %275

275:                                              ; preds = %272, %267
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 112, !dbg !2552
  tail call void @Vec4_Clamp(ptr noundef %266, ptr noundef %266, float noundef 0.000000e+00, float noundef 2.550000e+02) #10, !dbg !2553
  %277 = load i32, ptr addrspace(271) %48, align 16, !dbg !2554
  %278 = and i32 %277, 2, !dbg !2556
  %279 = icmp eq i32 %278, 0, !dbg !2557
  br i1 %279, label %280, label %294, !dbg !2558

280:                                              ; preds = %275
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 184, !dbg !2559
  %282 = load float, ptr addrspace(271) %281, align 8, !dbg !2559
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 192, !dbg !2561
  %284 = load float, ptr addrspace(271) %283, align 16, !dbg !2561
    #dbg_value(float poison, !2271, !DIExpression(), !2274)
  %285 = fadd float %282, 1.000000e+00, !dbg !2562
  store float %285, ptr addrspace(271) %281, align 8, !dbg !2563
  %286 = fcmp ult float %285, %284, !dbg !2564
  br i1 %286, label %289, label %287, !dbg !2566

287:                                              ; preds = %280
  %288 = or disjoint i32 %277, 2, !dbg !2567
  store i32 %288, ptr addrspace(271) %48, align 16, !dbg !2569
  br label %294, !dbg !2570

289:                                              ; preds = %280
  %290 = fdiv float %282, %284, !dbg !2571
    #dbg_value(float %290, !2271, !DIExpression(), !2274)
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 124, !dbg !2572
  %292 = load float, ptr addrspace(271) %291, align 4, !dbg !2574
  %293 = fmul float %290, %292, !dbg !2575
  store float %293, ptr addrspace(271) %291, align 4, !dbg !2576
  br label %294

294:                                              ; preds = %287, %289, %275
  %295 = phi i32 [ %288, %287 ], [ %277, %289 ], [ %277, %275 ]
  %296 = load float, ptr addrspace(271) %39, align 8, !dbg !2577
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 180, !dbg !2579
  %298 = load float, ptr addrspace(271) %297, align 4, !dbg !2579
  %299 = fcmp ult float %296, %298, !dbg !2580
  br i1 %299, label %320, label %300, !dbg !2581

300:                                              ; preds = %294
  %301 = and i32 %295, 4, !dbg !2582
  %302 = icmp eq i32 %301, 0, !dbg !2585
  br i1 %302, label %303, label %318, !dbg !2586

303:                                              ; preds = %300
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 188, !dbg !2587
  %305 = load float, ptr addrspace(271) %304, align 4, !dbg !2587
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 196, !dbg !2589
  %307 = load float, ptr addrspace(271) %306, align 4, !dbg !2589
    #dbg_value(float poison, !2271, !DIExpression(), !2274)
  %308 = fadd float %305, -1.000000e+00, !dbg !2590
  store float %308, ptr addrspace(271) %304, align 4, !dbg !2591
  %309 = fcmp ugt float %308, 0.000000e+00, !dbg !2592
  br i1 %309, label %313, label %310, !dbg !2594

310:                                              ; preds = %303
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 124, !dbg !2595
  store float 0.000000e+00, ptr addrspace(271) %311, align 4, !dbg !2597
  %312 = or disjoint i32 %295, 4, !dbg !2598
  store i32 %312, ptr addrspace(271) %48, align 16, !dbg !2599
  br label %320, !dbg !2600

313:                                              ; preds = %303
  %314 = fdiv float %305, %307, !dbg !2601
    #dbg_value(float %314, !2271, !DIExpression(), !2274)
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 124, !dbg !2602
  %316 = load float, ptr addrspace(271) %315, align 4, !dbg !2604
  %317 = fmul float %314, %316, !dbg !2605
  store float %317, ptr addrspace(271) %315, align 4, !dbg !2606
  br label %320

318:                                              ; preds = %300
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 124, !dbg !2607
  store float 0.000000e+00, ptr addrspace(271) %319, align 4, !dbg !2609
  br label %320

320:                                              ; preds = %318, %313, %310, %294
  %321 = phi i32 [ %295, %318 ], [ %295, %313 ], [ %312, %310 ], [ %295, %294 ]
  %322 = load i32, ptr addrspace(271) %4, align 4, !dbg !2610
  %323 = and i32 %322, 32, !dbg !2612
  %324 = icmp eq i32 %323, 0, !dbg !2613
  br i1 %324, label %365, label %325, !dbg !2614

325:                                              ; preds = %320
  %326 = load float, ptr addrspace(271) %28, align 8, !dbg !2615
  %327 = fcmp ogt float %326, 0.000000e+00, !dbg !2618
  br i1 %327, label %328, label %365, !dbg !2619

328:                                              ; preds = %325
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 280, !dbg !2620
  %330 = load float, ptr addrspace(271) %329, align 8, !dbg !2620
  %331 = fdiv float %330, %326, !dbg !2622
    #dbg_value(float %331, !2271, !DIExpression(), !2274)
  %332 = load float, ptr addrspace(271) %29, align 16, !dbg !2623
  %333 = load float, ptr addrspace(271) %30, align 4, !dbg !2624
  %334 = fmul float %331, %333, !dbg !2625
  %335 = fadd float %332, %334, !dbg !2626
    #dbg_value(float %335, !2272, !DIExpression(), !2274)
  %336 = load float, ptr addrspace(271) %276, align 16, !dbg !2627
  %337 = fmul float %336, %335, !dbg !2628
  store float %337, ptr addrspace(271) %276, align 16, !dbg !2629
  %338 = load float, ptr addrspace(271) %31, align 4, !dbg !2630
  %339 = load float, ptr addrspace(271) %32, align 16, !dbg !2631
  %340 = fmul float %331, %339, !dbg !2632
  %341 = fadd float %338, %340, !dbg !2633
    #dbg_value(float %341, !2272, !DIExpression(), !2274)
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 116, !dbg !2634
  %343 = load float, ptr addrspace(271) %342, align 4, !dbg !2635
  %344 = fmul float %343, %341, !dbg !2636
  store float %344, ptr addrspace(271) %342, align 4, !dbg !2637
  %345 = load float, ptr addrspace(271) %33, align 8, !dbg !2638
  %346 = load float, ptr addrspace(271) %34, align 4, !dbg !2639
  %347 = fmul float %331, %346, !dbg !2640
  %348 = fadd float %345, %347, !dbg !2641
    #dbg_value(float %348, !2272, !DIExpression(), !2274)
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 120, !dbg !2642
  %350 = load float, ptr addrspace(271) %349, align 8, !dbg !2643
  %351 = fmul float %350, %348, !dbg !2644
  store float %351, ptr addrspace(271) %349, align 8, !dbg !2645
  %352 = and i32 %321, 64, !dbg !2646
  %353 = icmp eq i32 %352, 0, !dbg !2648
  br i1 %353, label %354, label %360, !dbg !2649

354:                                              ; preds = %328
  %355 = fadd float %330, 1.000000e+00, !dbg !2650
  store float %355, ptr addrspace(271) %329, align 8, !dbg !2652
  %356 = load float, ptr addrspace(271) %28, align 8, !dbg !2653
  %357 = fcmp ult float %355, %356, !dbg !2655
  br i1 %357, label %365, label %358, !dbg !2656

358:                                              ; preds = %354
  store float %356, ptr addrspace(271) %329, align 8, !dbg !2657
  %359 = or disjoint i32 %321, 64, !dbg !2659
  br label %365, !dbg !2660

360:                                              ; preds = %328
  %361 = fadd float %330, -1.000000e+00, !dbg !2661
  store float %361, ptr addrspace(271) %329, align 8, !dbg !2663
  %362 = fcmp ugt float %361, 0.000000e+00, !dbg !2664
  br i1 %362, label %365, label %363, !dbg !2666

363:                                              ; preds = %360
  store float 0.000000e+00, ptr addrspace(271) %329, align 8, !dbg !2667
  %364 = and i32 %321, -65, !dbg !2669
  br label %365, !dbg !2670

365:                                              ; preds = %325, %360, %363, %354, %358, %320
  %366 = phi i32 [ %321, %325 ], [ %321, %360 ], [ %364, %363 ], [ %321, %354 ], [ %359, %358 ], [ %321, %320 ]
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 124, !dbg !2671
  %368 = load float, ptr addrspace(271) %367, align 4, !dbg !2671
  %369 = fcmp ugt float %368, 0.000000e+00, !dbg !2673
  br i1 %369, label %370, label %376, !dbg !2674

370:                                              ; preds = %365
  %371 = load float, ptr addrspace(271) %122, align 8, !dbg !2675
  %372 = fcmp ugt float %371, 0.000000e+00, !dbg !2676
  br i1 %372, label %373, label %376, !dbg !2677

373:                                              ; preds = %370
  %374 = load float, ptr addrspace(271) %123, align 8, !dbg !2678
  %375 = fcmp ugt float %374, 0.000000e+00, !dbg !2679
  br i1 %375, label %378, label %376, !dbg !2680

376:                                              ; preds = %373, %370, %365
  %377 = and i32 %366, -1025, !dbg !2681
  store i32 %377, ptr addrspace(271) %48, align 16, !dbg !2683
  br label %396, !dbg !2684

378:                                              ; preds = %373
  %379 = or i32 %366, 1024, !dbg !2685
  store i32 %379, ptr addrspace(271) %48, align 16, !dbg !2687
  %380 = load i8, ptr addrspace(271) %35, align 1, !dbg !2688
  switch i8 %380, label %396 [
    i8 0, label %381
    i8 1, label %387
    i8 2, label %387
  ], !dbg !2689

381:                                              ; preds = %378
  %382 = fmul float %371, 5.000000e-01, !dbg !2690
  store float %382, ptr addrspace(271) %122, align 8, !dbg !2692
  %383 = load i8, ptr addrspace(271) %36, align 1, !dbg !2693
  %384 = icmp eq i8 %383, 1, !dbg !2695
  br i1 %384, label %385, label %396, !dbg !2696

385:                                              ; preds = %381
  %386 = fmul float %374, 5.000000e-01, !dbg !2697
  store float %386, ptr addrspace(271) %123, align 8, !dbg !2699
  br label %396, !dbg !2700

387:                                              ; preds = %378, %378
  %388 = fmul float %371, 5.000000e-01, !dbg !2701
  store float %388, ptr addrspace(271) %122, align 8, !dbg !2702
  %389 = fmul float %374, 5.000000e-01, !dbg !2703
  store float %389, ptr addrspace(271) %123, align 8, !dbg !2704
  %390 = load i32, ptr addrspace(271) %4, align 4, !dbg !2705
  %391 = and i32 %390, 2, !dbg !2707
  %392 = icmp eq i32 %391, 0, !dbg !2708
  br i1 %392, label %393, label %396, !dbg !2709

393:                                              ; preds = %387
  %394 = fmul float %388, 1.600000e+01, !dbg !2710
  store float %394, ptr addrspace(271) %122, align 8, !dbg !2712
  %395 = fmul float %389, 1.600000e+01, !dbg !2713
  store float %395, ptr addrspace(271) %123, align 8, !dbg !2714
  br label %396, !dbg !2715

396:                                              ; preds = %378, %385, %381, %393, %387, %376
  %397 = fadd float %296, 1.000000e+00, !dbg !2716
  store float %397, ptr addrspace(271) %39, align 8, !dbg !2717
    #dbg_value(ptr addrspace(271) %38, !2267, !DIExpression(DW_OP_plus_uconst, 284, DW_OP_stack_value), !2274)
  br label %422, !dbg !2718

398:                                              ; preds = %37
  %399 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !2719
    #dbg_value(ptr %0, !1593, !DIExpression(), !2721)
    #dbg_value(ptr %399, !1594, !DIExpression(), !2721)
  %400 = getelementptr inbounds nuw i8, ptr %399, i64 288, !dbg !2723
  %401 = load ptr addrspace(271), ptr %400, align 16, !dbg !2723
  %402 = icmp eq ptr addrspace(271) %401, null, !dbg !2724
  %403 = getelementptr inbounds nuw i8, ptr %399, i64 284, !dbg !2725
  %404 = load ptr addrspace(271), ptr %403, align 4, !dbg !2725
  br i1 %402, label %407, label %405, !dbg !2726

405:                                              ; preds = %398
  %406 = getelementptr inbounds nuw i8, ptr addrspace(271) %401, i32 284, !dbg !2727
  store ptr addrspace(271) %404, ptr addrspace(271) %406, align 4, !dbg !2728
  br label %408, !dbg !2729

407:                                              ; preds = %398
  store ptr addrspace(271) %404, ptr %5, align 16, !dbg !2730
  br label %408

408:                                              ; preds = %407, %405
  %409 = icmp eq ptr addrspace(271) %404, null, !dbg !2731
  %410 = load ptr addrspace(271), ptr %400, align 16, !dbg !2732
  br i1 %409, label %413, label %411, !dbg !2733

411:                                              ; preds = %408
  %412 = getelementptr inbounds nuw i8, ptr addrspace(271) %404, i32 288, !dbg !2734
  store ptr addrspace(271) %410, ptr addrspace(271) %412, align 16, !dbg !2735
  br label %414, !dbg !2736

413:                                              ; preds = %408
  store ptr addrspace(271) %410, ptr %11, align 4, !dbg !2737
  br label %414

414:                                              ; preds = %411, %413
  %415 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !2738
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %415, i32 72, !dbg !2739
  %417 = load i32, ptr addrspace(271) %416, align 8, !dbg !2740
  %418 = add nsw i32 %417, -1, !dbg !2741
  store i32 %418, ptr addrspace(271) %416, align 8, !dbg !2742
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 160, !dbg !2743
  store i32 0, ptr addrspace(271) %419, align 16, !dbg !2744
    #dbg_value(ptr addrspace(271) %38, !2267, !DIExpression(DW_OP_plus_uconst, 284, DW_OP_stack_value), !2274)
  %420 = load i16, ptr %12, align 4, !dbg !2745
  %421 = add i16 %420, -1, !dbg !2746
  store i16 %421, ptr %12, align 4, !dbg !2747
  br label %422

422:                                              ; preds = %414, %396
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 284, !dbg !2748
    #dbg_value(ptr addrspace(271) %423, !2267, !DIExpression(), !2274)
  %424 = load ptr addrspace(271), ptr addrspace(271) %423, align 4, !dbg !2749
    #dbg_value(ptr addrspace(271) %424, !2269, !DIExpression(), !2274)
    #dbg_value(ptr addrspace(271) %424, !2266, !DIExpression(), !2274)
  %425 = icmp eq ptr addrspace(271) %424, null, !dbg !2750
  br i1 %425, label %426, label %37, !dbg !2751, !llvm.loop !2752

426:                                              ; preds = %422, %2
  ret void, !dbg !2754
}

; Function Attrs: noimplicitfloat
declare !dbg !2755 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_Emit(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2758 {
    #dbg_value(ptr %0, !2760, !DIExpression(), !2768)
    #dbg_value(ptr %1, !2761, !DIExpression(), !2768)
    #dbg_value(ptr addrspace(271) poison, !2762, !DIExpression(), !2768)
    #dbg_value(i32 0, !2764, !DIExpression(), !2768)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 504
    #dbg_value(i32 poison, !2764, !DIExpression(), !2768)
  %4 = load float, ptr %3, align 8, !dbg !2769
  %5 = fcmp ugt float %4, 0.000000e+00, !dbg !2770
  br i1 %5, label %48, label %6, !dbg !2771

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2772
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2773
    #dbg_value(ptr addrspace(271) %8, !2762, !DIExpression(), !2768)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 92
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 100
  %12 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !2774
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 72, !dbg !2775
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !2775
  %15 = icmp sgt i32 %14, 499, !dbg !2776
  br i1 %15, label %44, label %21, !dbg !2778

16:                                               ; preds = %36
  %17 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !2774
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 72, !dbg !2775
  %19 = load i32, ptr addrspace(271) %18, align 8, !dbg !2775
    #dbg_value(!DIArgList(i32 500, i32 %19), !2765, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !2779)
    #dbg_value(i32 0, !2767, !DIExpression(), !2779)
  %20 = icmp sgt i32 %19, 499, !dbg !2780
  br i1 %20, label %44, label %21, !dbg !2781

21:                                               ; preds = %6, %16
  %22 = phi i32 [ %19, %16 ], [ %14, %6 ]
  %23 = sub nsw i32 500, %22, !dbg !2782
  %24 = load float, ptr addrspace(271) %9, align 4, !dbg !2783
  %25 = fptosi float %24 to i32, !dbg !2785
    #dbg_value(i32 %25, !2764, !DIExpression(), !2768)
  %26 = load float, ptr addrspace(271) %10, align 4, !dbg !2786
  %27 = fcmp ogt float %26, 0.000000e+00, !dbg !2788
  br i1 %27, label %28, label %36, !dbg !2789

28:                                               ; preds = %21
  %29 = sitofp i32 %25 to float, !dbg !2790
  %30 = tail call i32 @Port_Rand() #10, !dbg !2792
  %31 = sitofp i32 %30 to float, !dbg !2793
  %32 = fdiv float %31, 0x41DFFFFFE0000000, !dbg !2794
  %33 = fmul float %26, %32, !dbg !2795
  %34 = fadd float %33, %29, !dbg !2796
  %35 = fptosi float %34 to i32, !dbg !2797
    #dbg_value(i32 %35, !2764, !DIExpression(), !2768)
  br label %36, !dbg !2798

36:                                               ; preds = %21, %28
  %37 = phi i32 [ %35, %28 ], [ %25, %21 ], !dbg !2799
    #dbg_value(i32 %37, !2764, !DIExpression(), !2768)
    #dbg_value(i32 1, !2767, !DIExpression(), !2779)
  %38 = tail call i32 @llvm.smin.i32(i32 %23, i32 %37), !dbg !2800
    #dbg_value(i32 poison, !2767, !DIExpression(), !2779)
    #dbg_value(i32 %38, !2764, !DIExpression(), !2768)
  %39 = tail call i32 @EftPtcl_Spawn(ptr noundef nonnull %0, ptr noundef %1, i32 noundef %38) #10, !dbg !2802
  %40 = load float, ptr addrspace(271) %11, align 4, !dbg !2805
  %41 = load float, ptr %3, align 8, !dbg !2806
  %42 = fadd float %40, %41, !dbg !2807
  store float %42, ptr %3, align 8, !dbg !2808
    #dbg_value(i32 poison, !2764, !DIExpression(), !2768)
  %43 = fcmp ugt float %42, 0.000000e+00, !dbg !2809
  br i1 %43, label %48, label %16, !dbg !2810

44:                                               ; preds = %16, %6
  %45 = phi float [ %4, %6 ], [ %42, %16 ]
  %46 = load float, ptr addrspace(271) %11, align 4, !dbg !2805
  %47 = fadd float %46, %45, !dbg !2811
  store float %47, ptr %3, align 8, !dbg !2812
  br label %48

48:                                               ; preds = %36, %2, %44
  ret void, !dbg !2813
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_DrawSquares(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !2814 {
    #dbg_value(ptr %0, !2816, !DIExpression(), !2822)
    #dbg_value(ptr %1, !2817, !DIExpression(), !2822)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2823
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2824
    #dbg_value(ptr addrspace(271) %4, !2818, !DIExpression(), !2822)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !2825
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2826
    #dbg_value(ptr addrspace(271) %6, !2819, !DIExpression(), !2822)
  %7 = load i32, ptr addrspace(271) %4, align 4, !dbg !2827
  %8 = and i32 %7, 2, !dbg !2829
  %9 = icmp eq i32 %8, 0, !dbg !2830
  %10 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2831
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2831
  br i1 %9, label %17, label %12, !dbg !2832

12:                                               ; preds = %2
  br i1 %11, label %88, label %13, !dbg !2833

13:                                               ; preds = %12
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 472
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 584
  br label %22, !dbg !2833

17:                                               ; preds = %2
    #dbg_value(ptr addrspace(271) %6, !2819, !DIExpression(), !2822)
  br i1 %11, label %88, label %18, !dbg !2835

18:                                               ; preds = %17
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 472
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 584
  br label %55, !dbg !2835

22:                                               ; preds = %13, %51
  %23 = phi ptr addrspace(271) [ %10, %13 ], [ %53, %51 ]
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 160, !dbg !2837
  %25 = load i32, ptr addrspace(271) %24, align 16, !dbg !2837
  %26 = and i32 %25, 1024, !dbg !2841
  %27 = icmp eq i32 %26, 0, !dbg !2842
  br i1 %27, label %51, label %28, !dbg !2843

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !2844
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !2846
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 112, !dbg !2847
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !2848
  %33 = load i8, ptr addrspace(271) %14, align 2, !dbg !2849
  %34 = zext i8 %33 to i32, !dbg !2850
  %35 = load i32, ptr %15, align 8, !dbg !2851
  %36 = lshr i32 %35, 4, !dbg !2852
  %37 = and i32 %36, 1, !dbg !2853
  %38 = load i64, ptr %16, align 8, !dbg !2854
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 232, !dbg !2855
  %40 = load float, ptr addrspace(271) %39, align 8, !dbg !2855
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 96, !dbg !2856
  %42 = load float, ptr addrspace(271) %41, align 16, !dbg !2856
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 104, !dbg !2857
  %44 = load float, ptr addrspace(271) %43, align 8, !dbg !2857
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 100, !dbg !2858
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !2858
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 108, !dbg !2859
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !2859
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 248, !dbg !2860
  %50 = load float, ptr addrspace(271) %49, align 8, !dbg !2860
  tail call void @EftPrim_DrawQuadDepth(ptr noundef %30, ptr noundef %32, i32 noundef %34, i32 noundef %37, i64 noundef %38, float noundef %40, float noundef %40, float noundef %42, float noundef %44, float noundef %46, float noundef %48, float noundef %50) #10, !dbg !2861
  br label %51, !dbg !2862

51:                                               ; preds = %22, %28
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 284, !dbg !2863
    #dbg_value(ptr addrspace(271) poison, !2821, !DIExpression(), !2822)
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !2864
    #dbg_value(ptr addrspace(271) %53, !2821, !DIExpression(), !2822)
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !2865
  br i1 %54, label %88, label %22, !dbg !2866, !llvm.loop !2867

55:                                               ; preds = %18, %84
  %56 = phi ptr addrspace(271) [ %10, %18 ], [ %86, %84 ]
    #dbg_value(ptr addrspace(271) %56, !2821, !DIExpression(), !2822)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 160, !dbg !2870
  %58 = load i32, ptr addrspace(271) %57, align 16, !dbg !2870
  %59 = and i32 %58, 1024, !dbg !2873
  %60 = icmp eq i32 %59, 0, !dbg !2874
  br i1 %60, label %84, label %61, !dbg !2875

61:                                               ; preds = %55
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 48, !dbg !2876
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !2878
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 112, !dbg !2879
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !2880
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 232, !dbg !2881
  %67 = load float, ptr addrspace(271) %66, align 8, !dbg !2881
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 96, !dbg !2882
  %69 = load float, ptr addrspace(271) %68, align 16, !dbg !2882
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 104, !dbg !2883
  %71 = load float, ptr addrspace(271) %70, align 8, !dbg !2883
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 100, !dbg !2884
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !2884
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 108, !dbg !2885
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !2885
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 248, !dbg !2886
  %77 = load float, ptr addrspace(271) %76, align 8, !dbg !2886
  %78 = load i8, ptr addrspace(271) %19, align 2, !dbg !2887
  %79 = zext i8 %78 to i32, !dbg !2888
  %80 = load i32, ptr %20, align 8, !dbg !2889
  %81 = lshr i32 %80, 4, !dbg !2890
  %82 = and i32 %81, 1, !dbg !2891
  %83 = load i64, ptr %21, align 8, !dbg !2892
  tail call void @EftGfx_DrawSprite(ptr noundef %63, ptr noundef %65, float noundef %67, float noundef %67, float noundef %69, float noundef %71, float noundef %73, float noundef %75, float noundef %77, i32 noundef %79, i32 noundef %82, i64 noundef %83) #10, !dbg !2893
  br label %84, !dbg !2894

84:                                               ; preds = %61, %55
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 284, !dbg !2895
    #dbg_value(ptr addrspace(271) %85, !2819, !DIExpression(), !2822)
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !2896
  %87 = icmp eq ptr addrspace(271) %86, null, !dbg !2897
  br i1 %87, label %88, label %55, !dbg !2898, !llvm.loop !2899

88:                                               ; preds = %51, %84, %12, %17
  ret void, !dbg !2902
}

; Function Attrs: noimplicitfloat
declare !dbg !2903 dso_local void @EftPrim_DrawQuadDepth(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i64 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2907 dso_local void @EftGfx_DrawSprite(ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_DrawSprites(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !2910 {
    #dbg_value(ptr %0, !2912, !DIExpression(), !2917)
    #dbg_value(ptr %1, !2913, !DIExpression(), !2917)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2918
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2919
    #dbg_value(ptr addrspace(271) %4, !2914, !DIExpression(), !2917)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !2920
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2921
    #dbg_value(ptr addrspace(271) %6, !2915, !DIExpression(), !2917)
  %7 = load i32, ptr addrspace(271) %4, align 4, !dbg !2922
  %8 = and i32 %7, 2, !dbg !2924
  %9 = icmp eq i32 %8, 0, !dbg !2925
  %10 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2926
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2926
  br i1 %9, label %17, label %12, !dbg !2927

12:                                               ; preds = %2
  br i1 %11, label %92, label %13, !dbg !2928

13:                                               ; preds = %12
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 472
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 584
  br label %22, !dbg !2928

17:                                               ; preds = %2
    #dbg_value(ptr addrspace(271) %6, !2915, !DIExpression(), !2917)
  br i1 %11, label %92, label %18, !dbg !2930

18:                                               ; preds = %17
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 472
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 584
  br label %57, !dbg !2930

22:                                               ; preds = %13, %53
  %23 = phi ptr addrspace(271) [ %10, %13 ], [ %55, %53 ]
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 160, !dbg !2932
  %25 = load i32, ptr addrspace(271) %24, align 16, !dbg !2932
  %26 = and i32 %25, 1024, !dbg !2936
  %27 = icmp eq i32 %26, 0, !dbg !2937
  br i1 %27, label %53, label %28, !dbg !2938

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !2939
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !2941
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 112, !dbg !2942
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !2943
  %33 = load i8, ptr addrspace(271) %14, align 2, !dbg !2944
  %34 = zext i8 %33 to i32, !dbg !2945
  %35 = load i32, ptr %15, align 8, !dbg !2946
  %36 = lshr i32 %35, 4, !dbg !2947
  %37 = and i32 %36, 1, !dbg !2948
  %38 = load i64, ptr %16, align 8, !dbg !2949
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 216, !dbg !2950
  %40 = load float, ptr addrspace(271) %39, align 8, !dbg !2950
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 232, !dbg !2951
  %42 = load float, ptr addrspace(271) %41, align 8, !dbg !2951
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 96, !dbg !2952
  %44 = load float, ptr addrspace(271) %43, align 16, !dbg !2952
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 104, !dbg !2953
  %46 = load float, ptr addrspace(271) %45, align 8, !dbg !2953
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 100, !dbg !2954
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !2954
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 108, !dbg !2955
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !2955
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 248, !dbg !2956
  %52 = load float, ptr addrspace(271) %51, align 8, !dbg !2956
  tail call void @EftPrim_DrawQuadDepth(ptr noundef %30, ptr noundef %32, i32 noundef %34, i32 noundef %37, i64 noundef %38, float noundef %40, float noundef %42, float noundef %44, float noundef %46, float noundef %48, float noundef %50, float noundef %52) #10, !dbg !2957
  br label %53, !dbg !2958

53:                                               ; preds = %22, %28
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 284, !dbg !2959
    #dbg_value(ptr addrspace(271) poison, !2916, !DIExpression(), !2917)
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !2960
    #dbg_value(ptr addrspace(271) %55, !2916, !DIExpression(), !2917)
  %56 = icmp eq ptr addrspace(271) %55, null, !dbg !2961
  br i1 %56, label %92, label %22, !dbg !2962, !llvm.loop !2963

57:                                               ; preds = %18, %88
  %58 = phi ptr addrspace(271) [ %10, %18 ], [ %90, %88 ]
    #dbg_value(ptr addrspace(271) %58, !2916, !DIExpression(), !2917)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 160, !dbg !2966
  %60 = load i32, ptr addrspace(271) %59, align 16, !dbg !2966
  %61 = and i32 %60, 1024, !dbg !2969
  %62 = icmp eq i32 %61, 0, !dbg !2970
  br i1 %62, label %88, label %63, !dbg !2971

63:                                               ; preds = %57
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 48, !dbg !2972
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !2974
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 112, !dbg !2975
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !2976
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 216, !dbg !2977
  %69 = load float, ptr addrspace(271) %68, align 8, !dbg !2977
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 232, !dbg !2978
  %71 = load float, ptr addrspace(271) %70, align 8, !dbg !2978
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 96, !dbg !2979
  %73 = load float, ptr addrspace(271) %72, align 16, !dbg !2979
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 104, !dbg !2980
  %75 = load float, ptr addrspace(271) %74, align 8, !dbg !2980
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 100, !dbg !2981
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !2981
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 108, !dbg !2982
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !2982
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 248, !dbg !2983
  %81 = load float, ptr addrspace(271) %80, align 8, !dbg !2983
  %82 = load i8, ptr addrspace(271) %19, align 2, !dbg !2984
  %83 = zext i8 %82 to i32, !dbg !2985
  %84 = load i32, ptr %20, align 8, !dbg !2986
  %85 = lshr i32 %84, 4, !dbg !2987
  %86 = and i32 %85, 1, !dbg !2988
  %87 = load i64, ptr %21, align 8, !dbg !2989
  tail call void @EftGfx_DrawSprite(ptr noundef %65, ptr noundef %67, float noundef %69, float noundef %71, float noundef %73, float noundef %75, float noundef %77, float noundef %79, float noundef %81, i32 noundef %83, i32 noundef %86, i64 noundef %87) #10, !dbg !2990
  br label %88, !dbg !2991

88:                                               ; preds = %63, %57
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 284, !dbg !2992
    #dbg_value(ptr addrspace(271) %89, !2915, !DIExpression(), !2917)
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !2993
  %91 = icmp eq ptr addrspace(271) %90, null, !dbg !2994
  br i1 %91, label %92, label %57, !dbg !2995, !llvm.loop !2996

92:                                               ; preds = %53, %88, %12, %17
  ret void, !dbg !2999
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_DrawAxisQuads(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !3000 {
  %3 = alloca [4 x %union.EftVVec], align 16, !DIAssignID !3052
    #dbg_assign(i1 poison, !3004, !DIExpression(), !3052, ptr %3, !DIExpression(), !3053)
  %4 = alloca %union.EftVVec, align 16, !DIAssignID !3054
    #dbg_assign(i1 poison, !3005, !DIExpression(), !3054, ptr %4, !DIExpression(), !3053)
  %5 = alloca %union.EftVVec, align 16, !DIAssignID !3055
    #dbg_assign(i1 poison, !3006, !DIExpression(), !3055, ptr %5, !DIExpression(), !3053)
  %6 = alloca [4 x %union.EftVVec], align 16, !DIAssignID !3056
    #dbg_assign(i1 poison, !3007, !DIExpression(), !3056, ptr %6, !DIExpression(), !3053)
  %7 = alloca [4 x %union.EftVVec], align 16, !DIAssignID !3057
    #dbg_assign(i1 poison, !3008, !DIExpression(), !3057, ptr %7, !DIExpression(), !3053)
  %8 = alloca %union.EftVVec, align 16, !DIAssignID !3058
    #dbg_assign(i1 poison, !3009, !DIExpression(), !3058, ptr %8, !DIExpression(), !3053)
  %9 = alloca %union.EftVVec, align 16, !DIAssignID !3059
    #dbg_assign(i1 poison, !3010, !DIExpression(), !3059, ptr %9, !DIExpression(), !3053)
  %10 = alloca [4 x %struct.EftVIVec], align 16, !DIAssignID !3060
    #dbg_assign(i1 poison, !3011, !DIExpression(), !3060, ptr %10, !DIExpression(), !3053)
  %11 = alloca %struct.EftVIVec, align 16, !DIAssignID !3061
    #dbg_assign(i1 poison, !3020, !DIExpression(), !3061, ptr %11, !DIExpression(), !3053)
    #dbg_value(ptr %0, !3002, !DIExpression(), !3053)
    #dbg_value(ptr %1, !3003, !DIExpression(), !3053)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !3062
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !3063
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !3064
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !3065
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !3066
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !3067
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !3068
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !3069
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !3070
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3071
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !3072
    #dbg_value(ptr addrspace(271) %13, !3021, !DIExpression(), !3053)
  %14 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3073
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 544, !dbg !3074
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3075
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %16) #10, !dbg !3076
    #dbg_value(i32 0, !3032, !DIExpression(), !3053)
  %17 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %18 = addrspacecast ptr %17 to ptr addrspace(271)
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %20 = addrspacecast ptr %19 to ptr addrspace(271)
    #dbg_value(i64 0, !3032, !DIExpression(), !3053)
    #dbg_value(i64 0, !3035, !DIExpression(), !3077)
  store float 1.000000e+00, ptr addrspace(271) %18, align 1, !dbg !3078
  store float 0.000000e+00, ptr addrspace(271) %20, align 1, !dbg !3079
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3080
    #dbg_value(i64 1, !3032, !DIExpression(), !3053)
    #dbg_value(i64 16, !3035, !DIExpression(), !3077)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !3081
  store float 1.000000e+00, ptr addrspace(271) %21, align 1, !dbg !3082
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !3083
  store float 0.000000e+00, ptr addrspace(271) %22, align 1, !dbg !3084
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3085
  call void @Vec4_Set(ptr noundef nonnull %23, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3080
    #dbg_value(i64 2, !3032, !DIExpression(), !3053)
    #dbg_value(i64 32, !3035, !DIExpression(), !3077)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 32, !dbg !3081
  store float 1.000000e+00, ptr addrspace(271) %24, align 1, !dbg !3086
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !3083
  store float 0.000000e+00, ptr addrspace(271) %25, align 1, !dbg !3087
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !3085
  call void @Vec4_Set(ptr noundef nonnull %26, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3080
    #dbg_value(i64 3, !3032, !DIExpression(), !3053)
    #dbg_value(i64 48, !3035, !DIExpression(), !3077)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 48, !dbg !3081
  store float 1.000000e+00, ptr addrspace(271) %27, align 1, !dbg !3088
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 48, !dbg !3083
  store float 0.000000e+00, ptr addrspace(271) %28, align 1, !dbg !3089
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !3085
  call void @Vec4_Set(ptr noundef nonnull %29, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3080
    #dbg_value(i64 4, !3032, !DIExpression(), !3053)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !3090
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !3091
    #dbg_value(ptr addrspace(271) %31, !3022, !DIExpression(), !3053)
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !3092
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !3093
  br i1 %33, label %371, label %34, !dbg !3094

34:                                               ; preds = %2
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 7
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 10
  %37 = getelementptr inbounds nuw i8, ptr %10, i64 12
  %38 = addrspacecast ptr %37 to ptr addrspace(271)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 484
  %40 = addrspacecast ptr %6 to ptr addrspace(271)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 488
  %42 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %43 = addrspacecast ptr %42 to ptr addrspace(271)
  %44 = addrspacecast ptr %7 to ptr addrspace(271)
  %45 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %46 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %47 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %48 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %49 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %50 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %51 = getelementptr inbounds nuw i8, ptr %10, i64 56
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 472
  %53 = addrspacecast ptr %45 to ptr addrspace(271)
  %54 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %55 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %56 = getelementptr inbounds nuw i8, ptr %11, i64 12
  %57 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %58 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %59 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %60 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %61 = getelementptr inbounds nuw i8, ptr %7, i64 40
  %62 = getelementptr inbounds nuw i8, ptr %7, i64 48
  %63 = getelementptr inbounds nuw i8, ptr %7, i64 56
  %64 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %65 = getelementptr inbounds nuw i8, ptr %7, i64 20
  %66 = getelementptr inbounds nuw i8, ptr %7, i64 36
  %67 = getelementptr inbounds nuw i8, ptr %7, i64 52
  %68 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %69 = getelementptr inbounds nuw i8, ptr %10, i64 20
  %70 = getelementptr inbounds nuw i8, ptr %10, i64 36
  %71 = getelementptr inbounds nuw i8, ptr %10, i64 52
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 584
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 16
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16
  %77 = addrspacecast ptr addrspace(271) %76 to ptr
  %78 = addrspacecast ptr addrspace(271) %74 to ptr
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 32
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 32
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 32
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32
  %83 = addrspacecast ptr addrspace(271) %82 to ptr
  %84 = addrspacecast ptr addrspace(271) %80 to ptr
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 48
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 48
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 48
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48
  %89 = addrspacecast ptr addrspace(271) %88 to ptr
  %90 = addrspacecast ptr addrspace(271) %86 to ptr
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 16
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 32
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 48
  br label %94, !dbg !3094

94:                                               ; preds = %34, %367
  %95 = phi ptr addrspace(271) [ %32, %34 ], [ %369, %367 ]
    #dbg_value(ptr addrspace(271) %95, !3023, !DIExpression(), !3053)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 160, !dbg !3095
  %97 = load i32, ptr addrspace(271) %96, align 16, !dbg !3095
  %98 = and i32 %97, 1024, !dbg !3096
  %99 = icmp eq i32 %98, 0, !dbg !3097
  br i1 %99, label %367, label %100, !dbg !3098

100:                                              ; preds = %94
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 48, !dbg !3099
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !3100
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef %102, ptr noundef nonnull %4) #10, !dbg !3101
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 64, !dbg !3102
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !3103
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef %104, ptr noundef nonnull %5) #10, !dbg !3104
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #10, !dbg !3105
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 216, !dbg !3106
  %106 = load float, ptr addrspace(271) %105, align 8, !dbg !3106
  call void @Vec3_Scale(ptr noundef nonnull %8, ptr noundef nonnull %5, float noundef %106) #10, !dbg !3107
  %107 = load i32, ptr addrspace(271) %13, align 4, !dbg !3108
  %108 = and i32 %107, 128, !dbg !3110
  %109 = icmp eq i32 %108, 0, !dbg !3111
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 232, !dbg !3112
  br i1 %109, label %116, label %111, !dbg !3113

111:                                              ; preds = %100
  call void @Vec3_Add(ptr noundef nonnull %3, ptr noundef %102, ptr noundef nonnull %8) #10, !dbg !3114
  call void @Vec3_Sub(ptr noundef nonnull %23, ptr noundef %102, ptr noundef nonnull %8) #10, !dbg !3116
  %112 = load float, ptr addrspace(271) %110, align 8, !dbg !3117
  call void @Vec3_Scale(ptr noundef nonnull %9, ptr noundef %104, float noundef %112) #10, !dbg !3118
  %113 = load i8, ptr addrspace(271) %35, align 1, !dbg !3119
  %114 = icmp eq i8 %113, 0, !dbg !3121
  call void @Vec3_Add(ptr noundef nonnull %26, ptr noundef nonnull %3, ptr noundef nonnull %9) #10, !dbg !3122
  call void @Vec3_Add(ptr noundef nonnull %29, ptr noundef nonnull %23, ptr noundef nonnull %9) #10, !dbg !3122
  br i1 %114, label %121, label %115, !dbg !3123

115:                                              ; preds = %111
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %9) #10, !dbg !3124
  call void @Vec3_Sub(ptr noundef nonnull %23, ptr noundef nonnull %23, ptr noundef nonnull %9) #10, !dbg !3126
  br label %121

116:                                              ; preds = %100
  call void @Vec3_Add(ptr noundef nonnull %26, ptr noundef %102, ptr noundef nonnull %8) #10, !dbg !3127
  call void @Vec3_Sub(ptr noundef nonnull %29, ptr noundef %102, ptr noundef nonnull %8) #10, !dbg !3129
  %117 = load float, ptr addrspace(271) %110, align 8, !dbg !3130
  call void @Vec3_Scale(ptr noundef nonnull %9, ptr noundef %104, float noundef %117) #10, !dbg !3131
  %118 = load i8, ptr addrspace(271) %35, align 1, !dbg !3132
  %119 = icmp eq i8 %118, 0, !dbg !3134
  call void @Vec3_Add(ptr noundef nonnull %3, ptr noundef nonnull %26, ptr noundef nonnull %9) #10, !dbg !3135
  call void @Vec3_Add(ptr noundef nonnull %23, ptr noundef nonnull %29, ptr noundef nonnull %9) #10, !dbg !3135
  br i1 %119, label %121, label %120, !dbg !3136

120:                                              ; preds = %116
  call void @Vec3_Sub(ptr noundef nonnull %26, ptr noundef nonnull %26, ptr noundef nonnull %9) #10, !dbg !3137
  call void @Vec3_Sub(ptr noundef nonnull %29, ptr noundef nonnull %29, ptr noundef nonnull %9) #10, !dbg !3139
  br label %121

121:                                              ; preds = %116, %111, %120, %115
  %122 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %10, ptr noundef nonnull %3, i32 noundef 4) #10, !dbg !3140
  %123 = icmp eq i32 %122, 0, !dbg !3141
  br i1 %123, label %367, label %124, !dbg !3142

124:                                              ; preds = %121
  %125 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !3143
    #dbg_value(ptr addrspace(271) %125, !3024, !DIExpression(), !3053)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 144, !dbg !3144
  store ptr addrspace(271) %126, ptr @gOtCur, align 4, !dbg !3145
  %127 = icmp eq ptr addrspace(271) %125, null, !dbg !3146
  br i1 %127, label %371, label %128, !dbg !3148

128:                                              ; preds = %124
  %129 = load i8, ptr addrspace(271) %36, align 2, !dbg !3149
  %130 = icmp ult i8 %129, 2, !dbg !3151
  %131 = select i1 %130, i64 92, i64 604, !dbg !3152
  %132 = select i1 %130, i64 18599481537995104, i64 18599481537995120, !dbg !3152
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 32, !dbg !3153
  store i64 %131, ptr addrspace(271) %133, align 8, !dbg !3153
  store i32 536870920, ptr addrspace(271) %125, align 8, !dbg !3153
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 8, !dbg !3153
  store i32 268435456, ptr addrspace(271) %134, align 8, !dbg !3153
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 12, !dbg !3153
  store i32 1342177288, ptr addrspace(271) %135, align 4, !dbg !3153
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 16, !dbg !3153
  store i64 -2017612633061949439, ptr addrspace(271) %136, align 8, !dbg !3153
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 24, !dbg !3153
  store i64 %132, ptr addrspace(271) %137, align 8, !dbg !3153
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 4, !dbg !3153
  store ptr addrspace(271) null, ptr addrspace(271) %138, align 4, !dbg !3153
    #dbg_value(i32 0, !3032, !DIExpression(), !3053)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 96
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 104
    #dbg_value(i32 0, !3038, !DIExpression(), !3154)
  %141 = load i32, ptr addrspace(271) %38, align 1, !dbg !3155
  %142 = sitofp i32 %141 to float, !dbg !3155
  %143 = fdiv float 1.000000e+00, %142, !dbg !3156
    #dbg_value(float %143, !3046, !DIExpression(), !3154)
  %144 = load float, ptr %39, align 4, !dbg !3157
  %145 = fmul float %144, 0.000000e+00, !dbg !3158
  %146 = load float, ptr addrspace(271) %139, align 16, !dbg !3159
  %147 = fadd float %145, %146, !dbg !3160
  store float %147, ptr addrspace(271) %40, align 16, !dbg !3161
  %148 = load float, ptr %41, align 8, !dbg !3162
  %149 = fmul float %148, 0.000000e+00, !dbg !3163
  %150 = load float, ptr addrspace(271) %140, align 8, !dbg !3164
  %151 = fadd float %149, %150, !dbg !3165
  store float %151, ptr addrspace(271) %43, align 4, !dbg !3166
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef %143) #10, !dbg !3167
    #dbg_value(i32 1, !3032, !DIExpression(), !3053)
    #dbg_value(i32 16, !3038, !DIExpression(), !3154)
  %152 = load i32, ptr addrspace(271) %73, align 1, !dbg !3155
  %153 = sitofp i32 %152 to float, !dbg !3155
  %154 = fdiv float 1.000000e+00, %153, !dbg !3168
    #dbg_value(float %154, !3046, !DIExpression(), !3154)
  %155 = load float, ptr %39, align 4, !dbg !3157
  %156 = load float, ptr addrspace(271) %139, align 16, !dbg !3159
  %157 = fadd float %155, %156, !dbg !3169
  store float %157, ptr addrspace(271) %74, align 16, !dbg !3170
  %158 = load float, ptr %41, align 8, !dbg !3162
  %159 = fmul float %158, 0.000000e+00, !dbg !3163
  %160 = load float, ptr addrspace(271) %140, align 8, !dbg !3164
  %161 = fadd float %159, %160, !dbg !3171
  store float %161, ptr addrspace(271) %75, align 4, !dbg !3172
  call void @Vec3_Scale(ptr noundef %77, ptr noundef %78, float noundef %154) #10, !dbg !3167
    #dbg_value(i32 2, !3032, !DIExpression(), !3053)
    #dbg_value(i32 32, !3038, !DIExpression(), !3154)
  %162 = load i32, ptr addrspace(271) %79, align 1, !dbg !3155
  %163 = sitofp i32 %162 to float, !dbg !3155
  %164 = fdiv float 1.000000e+00, %163, !dbg !3173
    #dbg_value(float %164, !3046, !DIExpression(), !3154)
  %165 = load float, ptr %39, align 4, !dbg !3157
  %166 = fmul float %165, 0.000000e+00, !dbg !3158
  %167 = load float, ptr addrspace(271) %139, align 16, !dbg !3159
  %168 = fadd float %166, %167, !dbg !3174
  store float %168, ptr addrspace(271) %80, align 16, !dbg !3175
  %169 = load float, ptr %41, align 8, !dbg !3162
  %170 = load float, ptr addrspace(271) %140, align 8, !dbg !3164
  %171 = fadd float %169, %170, !dbg !3176
  store float %171, ptr addrspace(271) %81, align 4, !dbg !3177
  call void @Vec3_Scale(ptr noundef %83, ptr noundef %84, float noundef %164) #10, !dbg !3167
    #dbg_value(i32 3, !3032, !DIExpression(), !3053)
    #dbg_value(i32 48, !3038, !DIExpression(), !3154)
  %172 = load i32, ptr addrspace(271) %85, align 1, !dbg !3155
  %173 = sitofp i32 %172 to float, !dbg !3155
  %174 = fdiv float 1.000000e+00, %173, !dbg !3178
    #dbg_value(float %174, !3046, !DIExpression(), !3154)
  %175 = load float, ptr %39, align 4, !dbg !3157
  %176 = load float, ptr addrspace(271) %139, align 16, !dbg !3159
  %177 = fadd float %175, %176, !dbg !3179
  store float %177, ptr addrspace(271) %86, align 16, !dbg !3180
  %178 = load float, ptr %41, align 8, !dbg !3162
  %179 = load float, ptr addrspace(271) %140, align 8, !dbg !3164
  %180 = fadd float %178, %179, !dbg !3181
  store float %180, ptr addrspace(271) %87, align 4, !dbg !3182
  call void @Vec3_Scale(ptr noundef %89, ptr noundef %90, float noundef %174) #10, !dbg !3167
    #dbg_value(i32 4, !3032, !DIExpression(), !3053)
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 112, !dbg !3183
  %182 = addrspacecast ptr addrspace(271) %181 to ptr, !dbg !3184
  call void @Vec4_ToInt(ptr noundef nonnull %11, ptr noundef %182) #10, !dbg !3185
  %183 = load i32, ptr %45, align 8, !dbg !3186
  %184 = load i32, ptr %47, align 8, !dbg !3187
  %185 = add nsw i32 %184, %183, !dbg !3188
  %186 = load i32, ptr %49, align 8, !dbg !3189
  %187 = add nsw i32 %185, %186, !dbg !3190
  %188 = load i32, ptr %51, align 8, !dbg !3191
  %189 = add nsw i32 %187, %188, !dbg !3192
  %190 = ashr i32 %189, 10, !dbg !3193
    #dbg_value(i32 %190, !3033, !DIExpression(), !3053)
  %191 = load i32, ptr %52, align 8, !dbg !3194
  %192 = and i32 %191, 16, !dbg !3195
  %193 = icmp eq i32 %192, 0, !dbg !3196
  br i1 %193, label %195, label %194, !dbg !3197

194:                                              ; preds = %128
    #dbg_value(i32 0, !3032, !DIExpression(), !3053)
    #dbg_value(i32 0, !3047, !DIExpression(), !3198)
  store i32 16777215, ptr addrspace(271) %53, align 1, !dbg !3199
    #dbg_value(i32 1, !3032, !DIExpression(), !3053)
    #dbg_value(i32 16, !3047, !DIExpression(), !3198)
  store i32 16777215, ptr addrspace(271) %91, align 1, !dbg !3200
    #dbg_value(i32 2, !3032, !DIExpression(), !3053)
    #dbg_value(i32 32, !3047, !DIExpression(), !3198)
  store i32 16777215, ptr addrspace(271) %92, align 1, !dbg !3201
    #dbg_value(i32 3, !3032, !DIExpression(), !3053)
    #dbg_value(i32 48, !3047, !DIExpression(), !3198)
  store i32 16777215, ptr addrspace(271) %93, align 1, !dbg !3202
    #dbg_value(i32 4, !3032, !DIExpression(), !3053)
  br label %195, !dbg !3203

195:                                              ; preds = %194, %128
  %196 = load i32, ptr %11, align 16, !dbg !3203
  %197 = trunc i32 %196 to i8, !dbg !3204
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 48, !dbg !3205
  store i8 %197, ptr addrspace(271) %198, align 8, !dbg !3206
  %199 = load i32, ptr %54, align 4, !dbg !3207
  %200 = trunc i32 %199 to i8, !dbg !3208
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 49, !dbg !3209
  store i8 %200, ptr addrspace(271) %201, align 1, !dbg !3210
  %202 = load i32, ptr %55, align 8, !dbg !3211
  %203 = trunc i32 %202 to i8, !dbg !3212
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 50, !dbg !3213
  store i8 %203, ptr addrspace(271) %204, align 2, !dbg !3214
  %205 = load i32, ptr %56, align 4, !dbg !3215
  %206 = trunc i32 %205 to i8, !dbg !3216
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 51, !dbg !3217
  store i8 %206, ptr addrspace(271) %207, align 1, !dbg !3218
  %208 = load float, ptr %57, align 8, !dbg !3219
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 52, !dbg !3220
  store float %208, ptr addrspace(271) %209, align 4, !dbg !3221
  %210 = load i32, ptr %11, align 16, !dbg !3222
  %211 = trunc i32 %210 to i8, !dbg !3223
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 72, !dbg !3224
  store i8 %211, ptr addrspace(271) %212, align 8, !dbg !3225
  %213 = load i32, ptr %54, align 4, !dbg !3226
  %214 = trunc i32 %213 to i8, !dbg !3227
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 73, !dbg !3228
  store i8 %214, ptr addrspace(271) %215, align 1, !dbg !3229
  %216 = load i32, ptr %55, align 8, !dbg !3230
  %217 = trunc i32 %216 to i8, !dbg !3231
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 74, !dbg !3232
  store i8 %217, ptr addrspace(271) %218, align 2, !dbg !3233
  %219 = load i32, ptr %56, align 4, !dbg !3234
  %220 = trunc i32 %219 to i8, !dbg !3235
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 75, !dbg !3236
  store i8 %220, ptr addrspace(271) %221, align 1, !dbg !3237
  %222 = load float, ptr %59, align 8, !dbg !3238
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 76, !dbg !3239
  store float %222, ptr addrspace(271) %223, align 4, !dbg !3240
  %224 = load i32, ptr %11, align 16, !dbg !3241
  %225 = trunc i32 %224 to i8, !dbg !3242
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 96, !dbg !3243
  store i8 %225, ptr addrspace(271) %226, align 8, !dbg !3244
  %227 = load i32, ptr %54, align 4, !dbg !3245
  %228 = trunc i32 %227 to i8, !dbg !3246
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 97, !dbg !3247
  store i8 %228, ptr addrspace(271) %229, align 1, !dbg !3248
  %230 = load i32, ptr %55, align 8, !dbg !3249
  %231 = trunc i32 %230 to i8, !dbg !3250
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 98, !dbg !3251
  store i8 %231, ptr addrspace(271) %232, align 2, !dbg !3252
  %233 = load i32, ptr %56, align 4, !dbg !3253
  %234 = trunc i32 %233 to i8, !dbg !3254
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 99, !dbg !3255
  store i8 %234, ptr addrspace(271) %235, align 1, !dbg !3256
  %236 = load float, ptr %61, align 8, !dbg !3257
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 100, !dbg !3258
  store float %236, ptr addrspace(271) %237, align 4, !dbg !3259
  %238 = load i32, ptr %11, align 16, !dbg !3260
  %239 = trunc i32 %238 to i8, !dbg !3261
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 120, !dbg !3262
  store i8 %239, ptr addrspace(271) %240, align 8, !dbg !3263
  %241 = load i32, ptr %54, align 4, !dbg !3264
  %242 = trunc i32 %241 to i8, !dbg !3265
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 121, !dbg !3266
  store i8 %242, ptr addrspace(271) %243, align 1, !dbg !3267
  %244 = load i32, ptr %55, align 8, !dbg !3268
  %245 = trunc i32 %244 to i8, !dbg !3269
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 122, !dbg !3270
  store i8 %245, ptr addrspace(271) %246, align 2, !dbg !3271
  %247 = load i32, ptr %56, align 4, !dbg !3272
  %248 = trunc i32 %247 to i8, !dbg !3273
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 123, !dbg !3274
  store i8 %248, ptr addrspace(271) %249, align 1, !dbg !3275
  %250 = load float, ptr %63, align 8, !dbg !3276
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 124, !dbg !3277
  store float %250, ptr addrspace(271) %251, align 4, !dbg !3278
  %252 = load float, ptr %7, align 16, !dbg !3279
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 56, !dbg !3280
  store float %252, ptr addrspace(271) %253, align 8, !dbg !3281
  %254 = load float, ptr %64, align 4, !dbg !3282
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 60, !dbg !3283
  store float %254, ptr addrspace(271) %255, align 4, !dbg !3284
  %256 = load float, ptr %58, align 16, !dbg !3285
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 80, !dbg !3286
  store float %256, ptr addrspace(271) %257, align 8, !dbg !3287
  %258 = load float, ptr %65, align 4, !dbg !3288
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 84, !dbg !3289
  store float %258, ptr addrspace(271) %259, align 4, !dbg !3290
  %260 = load float, ptr %60, align 16, !dbg !3291
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 104, !dbg !3292
  store float %260, ptr addrspace(271) %261, align 8, !dbg !3293
  %262 = load float, ptr %66, align 4, !dbg !3294
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 108, !dbg !3295
  store float %262, ptr addrspace(271) %263, align 4, !dbg !3296
  %264 = load float, ptr %62, align 16, !dbg !3297
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 128, !dbg !3298
  store float %264, ptr addrspace(271) %265, align 8, !dbg !3299
  %266 = load float, ptr %67, align 4, !dbg !3300
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 132, !dbg !3301
  store float %266, ptr addrspace(271) %267, align 4, !dbg !3302
  %268 = load i32, ptr %10, align 16, !dbg !3303
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 64, !dbg !3304
  %270 = load i64, ptr addrspace(271) %269, align 8, !dbg !3305
  %271 = and i32 %268, 65535, !dbg !3305
  %272 = zext nneg i32 %271 to i64, !dbg !3305
  %273 = and i64 %270, -65536, !dbg !3305
  %274 = or disjoint i64 %273, %272, !dbg !3306
  store i64 %274, ptr addrspace(271) %269, align 8, !dbg !3307
  %275 = load i32, ptr %68, align 4, !dbg !3308
  %276 = shl i32 %275, 16, !dbg !3309
  %277 = zext i32 %276 to i64, !dbg !3309
  %278 = and i64 %274, -4294901761, !dbg !3309
  %279 = or disjoint i64 %278, %277, !dbg !3310
  store i64 %279, ptr addrspace(271) %269, align 8, !dbg !3311
  %280 = load i32, ptr %45, align 8, !dbg !3312
  %281 = and i32 %280, 16777215, !dbg !3313
  %282 = zext nneg i32 %281 to i64, !dbg !3313
  %283 = shl nuw nsw i64 %282, 32, !dbg !3313
  %284 = and i64 %279, 4294967295, !dbg !3313
  %285 = or disjoint i64 %283, %284, !dbg !3314
  %286 = or disjoint i64 %285, -72057594037927936, !dbg !3315
  store i64 %286, ptr addrspace(271) %269, align 8, !dbg !3316
  %287 = load i32, ptr %46, align 16, !dbg !3317
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 88, !dbg !3318
  %289 = load i64, ptr addrspace(271) %288, align 8, !dbg !3319
  %290 = and i32 %287, 65535, !dbg !3319
  %291 = zext nneg i32 %290 to i64, !dbg !3319
  %292 = and i64 %289, -65536, !dbg !3319
  %293 = or disjoint i64 %292, %291, !dbg !3320
  store i64 %293, ptr addrspace(271) %288, align 8, !dbg !3321
  %294 = load i32, ptr %69, align 4, !dbg !3322
  %295 = shl i32 %294, 16, !dbg !3323
  %296 = zext i32 %295 to i64, !dbg !3323
  %297 = and i64 %293, -4294901761, !dbg !3323
  %298 = or disjoint i64 %297, %296, !dbg !3324
  store i64 %298, ptr addrspace(271) %288, align 8, !dbg !3325
  %299 = load i32, ptr %47, align 8, !dbg !3326
  %300 = and i32 %299, 16777215, !dbg !3327
  %301 = zext nneg i32 %300 to i64, !dbg !3327
  %302 = shl nuw nsw i64 %301, 32, !dbg !3327
  %303 = and i64 %298, 4294967295, !dbg !3327
  %304 = or disjoint i64 %302, %303, !dbg !3328
  %305 = or disjoint i64 %304, -72057594037927936, !dbg !3329
  store i64 %305, ptr addrspace(271) %288, align 8, !dbg !3330
  %306 = load i32, ptr %48, align 16, !dbg !3331
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 112, !dbg !3332
  %308 = load i64, ptr addrspace(271) %307, align 8, !dbg !3333
  %309 = and i32 %306, 65535, !dbg !3333
  %310 = zext nneg i32 %309 to i64, !dbg !3333
  %311 = and i64 %308, -65536, !dbg !3333
  %312 = or disjoint i64 %311, %310, !dbg !3334
  store i64 %312, ptr addrspace(271) %307, align 8, !dbg !3335
  %313 = load i32, ptr %70, align 4, !dbg !3336
  %314 = shl i32 %313, 16, !dbg !3337
  %315 = zext i32 %314 to i64, !dbg !3337
  %316 = and i64 %312, -4294901761, !dbg !3337
  %317 = or disjoint i64 %316, %315, !dbg !3338
  store i64 %317, ptr addrspace(271) %307, align 8, !dbg !3339
  %318 = load i32, ptr %49, align 8, !dbg !3340
  %319 = and i32 %318, 16777215, !dbg !3341
  %320 = zext nneg i32 %319 to i64, !dbg !3341
  %321 = shl nuw nsw i64 %320, 32, !dbg !3341
  %322 = and i64 %317, 4294967295, !dbg !3341
  %323 = or disjoint i64 %321, %322, !dbg !3342
  %324 = or disjoint i64 %323, -72057594037927936, !dbg !3343
  store i64 %324, ptr addrspace(271) %307, align 8, !dbg !3344
  %325 = load i32, ptr %50, align 16, !dbg !3345
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 136, !dbg !3346
  %327 = load i64, ptr addrspace(271) %326, align 8, !dbg !3347
  %328 = and i32 %325, 65535, !dbg !3347
  %329 = zext nneg i32 %328 to i64, !dbg !3347
  %330 = and i64 %327, -65536, !dbg !3347
  %331 = or disjoint i64 %330, %329, !dbg !3348
  store i64 %331, ptr addrspace(271) %326, align 8, !dbg !3349
  %332 = load i32, ptr %71, align 4, !dbg !3350
  %333 = shl i32 %332, 16, !dbg !3351
  %334 = zext i32 %333 to i64, !dbg !3351
  %335 = and i64 %331, -4294901761, !dbg !3351
  %336 = or disjoint i64 %335, %334, !dbg !3352
  store i64 %336, ptr addrspace(271) %326, align 8, !dbg !3353
  %337 = load i32, ptr %51, align 8, !dbg !3354
  %338 = and i32 %337, 16777215, !dbg !3355
  %339 = zext nneg i32 %338 to i64, !dbg !3355
  %340 = shl nuw nsw i64 %339, 32, !dbg !3355
  %341 = and i64 %336, 4294967295, !dbg !3355
  %342 = or disjoint i64 %340, %341, !dbg !3356
  %343 = or disjoint i64 %342, -72057594037927936, !dbg !3357
  store i64 %343, ptr addrspace(271) %326, align 8, !dbg !3358
  %344 = load i64, ptr %72, align 8, !dbg !3359
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 40, !dbg !3360
  store i64 %344, ptr addrspace(271) %345, align 8, !dbg !3361
  %346 = load i8, ptr addrspace(271) %36, align 2, !dbg !3362
  %347 = zext i8 %346 to i32, !dbg !3363
    #dbg_value(i32 %347, !3034, !DIExpression(), !3053)
  %348 = icmp ugt i8 %346, 1, !dbg !3364
  %349 = add nsw i32 %347, -2
  %350 = select i1 %348, i32 %349, i32 %347, !dbg !3366
    #dbg_value(i32 %350, !3034, !DIExpression(), !3053)
  %351 = icmp slt i32 %190, 0, !dbg !3367
  br i1 %351, label %352, label %354, !dbg !3369

352:                                              ; preds = %195
  %353 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !3370
    #dbg_value(ptr addrspace(271) %363, !3025, !DIExpression(), !3053)
  br label %361, !dbg !3372

354:                                              ; preds = %195
  %355 = icmp samesign ugt i32 %190, 4095, !dbg !3373
  %356 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !3375
    #dbg_value(ptr addrspace(271) %363, !3025, !DIExpression(), !3053)
    #dbg_value(ptr addrspace(271) %363, !3025, !DIExpression(), !3053)
  br i1 %355, label %357, label %359, !dbg !3376

357:                                              ; preds = %354
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 65520, !dbg !3377
  br label %361, !dbg !3379

359:                                              ; preds = %354
  %360 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %356, i32 %190, !dbg !3380
  br label %361

361:                                              ; preds = %357, %359, %352
  %362 = phi ptr addrspace(271) [ %358, %357 ], [ %360, %359 ], [ %353, %352 ]
  %363 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %362, i32 %350, !dbg !3382
    #dbg_value(ptr addrspace(271) %363, !3025, !DIExpression(), !3053)
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 4, !dbg !3383
  %365 = load ptr addrspace(271), ptr addrspace(271) %364, align 4, !dbg !3383
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %365, i32 4, !dbg !3384
  store ptr addrspace(271) %125, ptr addrspace(271) %366, align 4, !dbg !3385
  store ptr addrspace(271) %125, ptr addrspace(271) %364, align 4, !dbg !3386
  br label %367, !dbg !3387

367:                                              ; preds = %121, %361, %94
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 284, !dbg !3388
    #dbg_value(ptr addrspace(271) %368, !3022, !DIExpression(), !3053)
  %369 = load ptr addrspace(271), ptr addrspace(271) %368, align 4, !dbg !3092
  %370 = icmp eq ptr addrspace(271) %369, null, !dbg !3389
  br i1 %370, label %371, label %94, !dbg !3390, !llvm.loop !3391

371:                                              ; preds = %124, %367, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !3394
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !3394
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !3394
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !3394
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !3394
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !3394
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !3394
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !3394
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !3394
  ret void, !dbg !3395
}

; Function Attrs: noimplicitfloat
declare !dbg !3396 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3397 dso_local i32 @Vu0Cur_ProjectPoints(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3401 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_DrawAxisPolys(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !3404 {
  %3 = alloca [4 x %union.EftVVec], align 16, !DIAssignID !3438
    #dbg_assign(i1 poison, !3408, !DIExpression(), !3438, ptr %3, !DIExpression(), !3439)
  %4 = alloca %union.EftVVec, align 16, !DIAssignID !3440
    #dbg_assign(i1 poison, !3409, !DIExpression(), !3440, ptr %4, !DIExpression(), !3439)
  %5 = alloca %union.EftVVec, align 16, !DIAssignID !3441
    #dbg_assign(i1 poison, !3410, !DIExpression(), !3441, ptr %5, !DIExpression(), !3439)
  %6 = alloca [4 x %union.EftVVec], align 16, !DIAssignID !3442
    #dbg_assign(i1 poison, !3411, !DIExpression(), !3442, ptr %6, !DIExpression(), !3439)
  %7 = alloca %union.EftVVec, align 16, !DIAssignID !3443
    #dbg_assign(i1 poison, !3412, !DIExpression(), !3443, ptr %7, !DIExpression(), !3439)
  %8 = alloca %union.EftVVec, align 16, !DIAssignID !3444
    #dbg_assign(i1 poison, !3413, !DIExpression(), !3444, ptr %8, !DIExpression(), !3439)
  %9 = alloca [4 x %struct.EftVIVec], align 16, !DIAssignID !3445
    #dbg_assign(i1 poison, !3414, !DIExpression(), !3445, ptr %9, !DIExpression(), !3439)
  %10 = alloca [9 x %struct.EftVVert], align 16, !DIAssignID !3446
    #dbg_assign(i1 poison, !3415, !DIExpression(), !3446, ptr %10, !DIExpression(), !3439)
    #dbg_value(ptr %0, !3406, !DIExpression(), !3439)
    #dbg_value(ptr %1, !3407, !DIExpression(), !3439)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !3447
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !3448
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !3449
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !3450
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !3451
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !3452
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !3453
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !3454
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3455
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !3456
    #dbg_value(ptr addrspace(271) %12, !3425, !DIExpression(), !3439)
  %13 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3457
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 544, !dbg !3458
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !3459
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %15) #10, !dbg !3460
    #dbg_value(i32 0, !3428, !DIExpression(), !3439)
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %17 = addrspacecast ptr %16 to ptr addrspace(271)
  %18 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %19 = addrspacecast ptr %18 to ptr addrspace(271)
    #dbg_value(i64 0, !3428, !DIExpression(), !3439)
    #dbg_value(i64 0, !3429, !DIExpression(), !3461)
  store float 1.000000e+00, ptr addrspace(271) %17, align 1, !dbg !3462
  store float 1.000000e+00, ptr addrspace(271) %19, align 1, !dbg !3463
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3464
    #dbg_value(i64 1, !3428, !DIExpression(), !3439)
    #dbg_value(i64 16, !3429, !DIExpression(), !3461)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !3465
  store float 1.000000e+00, ptr addrspace(271) %20, align 1, !dbg !3466
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !3467
  store float 1.000000e+00, ptr addrspace(271) %21, align 1, !dbg !3468
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3469
  call void @Vec4_Set(ptr noundef nonnull %22, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3464
    #dbg_value(i64 2, !3428, !DIExpression(), !3439)
    #dbg_value(i64 32, !3429, !DIExpression(), !3461)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 32, !dbg !3465
  store float 1.000000e+00, ptr addrspace(271) %23, align 1, !dbg !3470
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !3467
  store float 1.000000e+00, ptr addrspace(271) %24, align 1, !dbg !3471
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !3469
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3464
    #dbg_value(i64 3, !3428, !DIExpression(), !3439)
    #dbg_value(i64 48, !3429, !DIExpression(), !3461)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !3465
  store float 1.000000e+00, ptr addrspace(271) %26, align 1, !dbg !3472
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !3467
  store float 1.000000e+00, ptr addrspace(271) %27, align 1, !dbg !3473
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !3469
  call void @Vec4_Set(ptr noundef nonnull %28, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3464
    #dbg_value(i64 4, !3428, !DIExpression(), !3439)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !3474
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !3475
    #dbg_value(ptr addrspace(271) %30, !3426, !DIExpression(), !3439)
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !3476
  %32 = icmp eq ptr addrspace(271) %31, null, !dbg !3477
  br i1 %32, label %123, label %33, !dbg !3478

33:                                               ; preds = %2
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 7
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 484
  %36 = addrspacecast ptr %6 to ptr addrspace(271)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 488
  %38 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %39 = addrspacecast ptr %38 to ptr addrspace(271)
  %40 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %41 = getelementptr inbounds nuw i8, ptr %10, i64 96
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 10
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 472
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 584
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 16
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 16
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 32
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 32
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 48
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 48
  %51 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %52 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %53 = getelementptr inbounds nuw i8, ptr %6, i64 48
  br label %54, !dbg !3478

54:                                               ; preds = %33, %119
  %55 = phi ptr addrspace(271) [ %31, %33 ], [ %121, %119 ]
    #dbg_value(ptr addrspace(271) %55, !3427, !DIExpression(), !3439)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 160, !dbg !3479
  %57 = load i32, ptr addrspace(271) %56, align 16, !dbg !3479
  %58 = and i32 %57, 1024, !dbg !3480
  %59 = icmp eq i32 %58, 0, !dbg !3481
  br i1 %59, label %119, label %60, !dbg !3482

60:                                               ; preds = %54
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 48, !dbg !3483
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !3484
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef %62, ptr noundef nonnull %4) #10, !dbg !3485
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 64, !dbg !3486
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !3487
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef %64, ptr noundef nonnull %5) #10, !dbg !3488
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #10, !dbg !3489
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 216, !dbg !3490
  %66 = load float, ptr addrspace(271) %65, align 8, !dbg !3490
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef nonnull %5, float noundef %66) #10, !dbg !3491
  %67 = load i32, ptr addrspace(271) %12, align 4, !dbg !3492
  %68 = and i32 %67, 128, !dbg !3494
  %69 = icmp eq i32 %68, 0, !dbg !3495
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 232, !dbg !3496
  br i1 %69, label %76, label %71, !dbg !3497

71:                                               ; preds = %60
  call void @Vec3_Add(ptr noundef nonnull %3, ptr noundef %62, ptr noundef nonnull %7) #10, !dbg !3498
  call void @Vec3_Sub(ptr noundef nonnull %22, ptr noundef %62, ptr noundef nonnull %7) #10, !dbg !3500
  %72 = load float, ptr addrspace(271) %70, align 8, !dbg !3501
  call void @Vec3_Scale(ptr noundef nonnull %8, ptr noundef %64, float noundef %72) #10, !dbg !3502
  %73 = load i8, ptr addrspace(271) %34, align 1, !dbg !3503
  %74 = icmp eq i8 %73, 0, !dbg !3505
  call void @Vec3_Add(ptr noundef nonnull %25, ptr noundef nonnull %3, ptr noundef nonnull %8) #10, !dbg !3506
  call void @Vec3_Add(ptr noundef nonnull %28, ptr noundef nonnull %22, ptr noundef nonnull %8) #10, !dbg !3506
  br i1 %74, label %81, label %75, !dbg !3507

75:                                               ; preds = %71
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %8) #10, !dbg !3508
  call void @Vec3_Sub(ptr noundef nonnull %22, ptr noundef nonnull %22, ptr noundef nonnull %8) #10, !dbg !3510
  br label %81

76:                                               ; preds = %60
  call void @Vec3_Add(ptr noundef nonnull %25, ptr noundef %62, ptr noundef nonnull %7) #10, !dbg !3511
  call void @Vec3_Sub(ptr noundef nonnull %28, ptr noundef %62, ptr noundef nonnull %7) #10, !dbg !3513
  %77 = load float, ptr addrspace(271) %70, align 8, !dbg !3514
  call void @Vec3_Scale(ptr noundef nonnull %8, ptr noundef %64, float noundef %77) #10, !dbg !3515
  %78 = load i8, ptr addrspace(271) %34, align 1, !dbg !3516
  %79 = icmp eq i8 %78, 0, !dbg !3518
  call void @Vec3_Add(ptr noundef nonnull %3, ptr noundef nonnull %25, ptr noundef nonnull %8) #10, !dbg !3519
  call void @Vec3_Add(ptr noundef nonnull %22, ptr noundef nonnull %28, ptr noundef nonnull %8) #10, !dbg !3519
  br i1 %79, label %81, label %80, !dbg !3520

80:                                               ; preds = %76
  call void @Vec3_Sub(ptr noundef nonnull %25, ptr noundef nonnull %25, ptr noundef nonnull %8) #10, !dbg !3521
  call void @Vec3_Sub(ptr noundef nonnull %28, ptr noundef nonnull %28, ptr noundef nonnull %8) #10, !dbg !3523
  br label %81

81:                                               ; preds = %76, %71, %80, %75
    #dbg_value(i32 0, !3428, !DIExpression(), !3439)
  %82 = load float, ptr %35, align 4
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 96
  %84 = load float, ptr %37, align 8
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 104
    #dbg_value(i32 0, !3432, !DIExpression(), !3524)
  %86 = fmul float %82, 0.000000e+00, !dbg !3525
  %87 = load float, ptr addrspace(271) %83, align 16, !dbg !3526
  %88 = fadd float %86, %87, !dbg !3527
  store float %88, ptr addrspace(271) %36, align 16, !dbg !3528
  %89 = fmul float %84, 0.000000e+00, !dbg !3529
  %90 = load float, ptr addrspace(271) %85, align 8, !dbg !3530
  %91 = fadd float %89, %90, !dbg !3531
  store float %91, ptr addrspace(271) %39, align 4, !dbg !3532
    #dbg_value(i32 1, !3428, !DIExpression(), !3439)
    #dbg_value(i32 16, !3432, !DIExpression(), !3524)
  %92 = load float, ptr addrspace(271) %83, align 16, !dbg !3526
  %93 = fadd float %82, %92, !dbg !3533
  store float %93, ptr addrspace(271) %45, align 16, !dbg !3534
  %94 = load float, ptr addrspace(271) %85, align 8, !dbg !3530
  %95 = fadd float %89, %94, !dbg !3535
  store float %95, ptr addrspace(271) %46, align 4, !dbg !3536
    #dbg_value(i32 2, !3428, !DIExpression(), !3439)
    #dbg_value(i32 32, !3432, !DIExpression(), !3524)
  %96 = load float, ptr addrspace(271) %83, align 16, !dbg !3526
  %97 = fadd float %86, %96, !dbg !3537
  store float %97, ptr addrspace(271) %47, align 16, !dbg !3538
  %98 = load float, ptr addrspace(271) %85, align 8, !dbg !3530
  %99 = fadd float %84, %98, !dbg !3539
  store float %99, ptr addrspace(271) %48, align 4, !dbg !3540
    #dbg_value(i32 3, !3428, !DIExpression(), !3439)
    #dbg_value(i32 48, !3432, !DIExpression(), !3524)
  %100 = load float, ptr addrspace(271) %83, align 16, !dbg !3526
  %101 = fadd float %82, %100, !dbg !3541
  store float %101, ptr addrspace(271) %49, align 16, !dbg !3542
  %102 = load float, ptr addrspace(271) %85, align 8, !dbg !3530
  %103 = fadd float %84, %102, !dbg !3543
  store float %103, ptr addrspace(271) %50, align 4, !dbg !3544
    #dbg_value(i32 4, !3428, !DIExpression(), !3439)
  %104 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %9, ptr noundef nonnull %3, i32 noundef 4) #10, !dbg !3545
    #dbg_value(i32 0, !3428, !DIExpression(), !3439)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 112
  %106 = addrspacecast ptr addrspace(271) %105 to ptr
    #dbg_value(i64 0, !3428, !DIExpression(), !3439)
  call void @ClipVtx_Set(ptr noundef nonnull %10, ptr noundef nonnull %3, ptr noundef nonnull %6, ptr noundef %106) #10, !dbg !3546
  call void @ClipVtx_Set(ptr noundef nonnull %40, ptr noundef nonnull %22, ptr noundef nonnull %51, ptr noundef %106) #10, !dbg !3549
  call void @ClipVtx_Set(ptr noundef nonnull %41, ptr noundef nonnull %25, ptr noundef nonnull %52, ptr noundef %106) #10, !dbg !3550
  %107 = load i8, ptr addrspace(271) %42, align 2, !dbg !3551
  %108 = zext i8 %107 to i32, !dbg !3552
  %109 = load i32, ptr %43, align 8, !dbg !3553
  %110 = lshr i32 %109, 4, !dbg !3554
  %111 = and i32 %110, 1, !dbg !3555
  %112 = load i64, ptr %44, align 8, !dbg !3556
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %10, i32 noundef %108, i32 noundef 0, i32 noundef 0, i32 noundef %111, i32 noundef 0, i64 noundef %112, float noundef 2.000000e+00) #10, !dbg !3557
    #dbg_value(i64 1, !3428, !DIExpression(), !3439)
  call void @ClipVtx_Set(ptr noundef nonnull %10, ptr noundef nonnull %22, ptr noundef nonnull %51, ptr noundef %106) #10, !dbg !3546
  call void @ClipVtx_Set(ptr noundef nonnull %40, ptr noundef nonnull %25, ptr noundef nonnull %52, ptr noundef %106) #10, !dbg !3549
  call void @ClipVtx_Set(ptr noundef nonnull %41, ptr noundef nonnull %28, ptr noundef nonnull %53, ptr noundef %106) #10, !dbg !3550
  %113 = load i8, ptr addrspace(271) %42, align 2, !dbg !3551
  %114 = zext i8 %113 to i32, !dbg !3552
  %115 = load i32, ptr %43, align 8, !dbg !3553
  %116 = lshr i32 %115, 4, !dbg !3554
  %117 = and i32 %116, 1, !dbg !3555
  %118 = load i64, ptr %44, align 8, !dbg !3556
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %10, i32 noundef %114, i32 noundef 0, i32 noundef 0, i32 noundef %117, i32 noundef 0, i64 noundef %118, float noundef 2.000000e+00) #10, !dbg !3557
    #dbg_value(i64 2, !3428, !DIExpression(), !3439)
  br label %119, !dbg !3558

119:                                              ; preds = %81, %54
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 284, !dbg !3558
    #dbg_value(ptr addrspace(271) %120, !3426, !DIExpression(), !3439)
  %121 = load ptr addrspace(271), ptr addrspace(271) %120, align 4, !dbg !3476
  %122 = icmp eq ptr addrspace(271) %121, null, !dbg !3559
  br i1 %122, label %123, label %54, !dbg !3560, !llvm.loop !3561

123:                                              ; preds = %119, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !3564
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !3564
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !3564
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !3564
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !3564
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !3564
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !3564
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !3564
  ret void, !dbg !3565
}

; Function Attrs: noimplicitfloat
declare !dbg !3566 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3570 dso_local void @EftGfx_DrawPolyScaledZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !3573 {
    #dbg_value(ptr %0, !3590, !DIExpression(), !3596)
    #dbg_value(ptr %1, !3591, !DIExpression(), !3596)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3597
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3598
    #dbg_value(ptr addrspace(271) %4, !3592, !DIExpression(), !3596)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3599
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3600
    #dbg_value(ptr addrspace(271) %6, !3594, !DIExpression(), !3596)
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3601
  %8 = tail call ptr @memset(ptr noundef %7, i32 noundef 0, i32 noundef 592) #10, !dbg !3602
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !3603
    #dbg_value(ptr addrspace(271) %9, !3595, !DIExpression(), !3596)
  %p32fix.49 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(64) %p32fix.49, ptr noundef nonnull align 16 dereferenceable(64) %1, i64 64, i1 false), !dbg !3604
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 472, !dbg !3605
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !3606
  %12 = or i32 %11, 1, !dbg !3607
  store i32 %12, ptr addrspace(271) %10, align 8, !dbg !3608
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 6, !dbg !3609
  %14 = load i8, ptr addrspace(271) %13, align 2, !dbg !3610
  switch i8 %14, label %26 [
    i8 0, label %15
    i8 1, label %17
  ], !dbg !3611

15:                                               ; preds = %2
  %16 = or i32 %11, 513, !dbg !3612
  br label %24, !dbg !3614

17:                                               ; preds = %2
  %18 = tail call i32 @Port_Rand() #10, !dbg !3615
  %19 = and i32 %18, 1, !dbg !3617
  %20 = icmp eq i32 %19, 0, !dbg !3618
  br i1 %20, label %21, label %26, !dbg !3619

21:                                               ; preds = %17
  %22 = load i32, ptr addrspace(271) %10, align 8, !dbg !3620
  %23 = or i32 %22, 512, !dbg !3622
  br label %24, !dbg !3623

24:                                               ; preds = %15, %21
  %25 = phi i32 [ %23, %21 ], [ %16, %15 ]
  store i32 %25, ptr addrspace(271) %10, align 8, !dbg !3624
  br label %26, !dbg !3625

26:                                               ; preds = %24, %17, %2
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !3625
  %28 = load float, ptr %27, align 8, !dbg !3625
  %29 = fcmp ugt float %28, 0.000000e+00, !dbg !3627
  br i1 %29, label %33, label %30, !dbg !3628

30:                                               ; preds = %26
  %31 = load i32, ptr addrspace(271) %10, align 8, !dbg !3629
  %32 = or i32 %31, 8, !dbg !3631
  store i32 %32, ptr addrspace(271) %10, align 8, !dbg !3632
  br label %36, !dbg !3633

33:                                               ; preds = %26
  %34 = fmul float %28, 3.000000e+01, !dbg !3634
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 500, !dbg !3636
  store float %34, ptr addrspace(271) %35, align 4, !dbg !3637
  br label %36

36:                                               ; preds = %33, %30
  %37 = load i32, ptr addrspace(271) %6, align 4, !dbg !3638
  %38 = and i32 %37, 1, !dbg !3640
  %39 = icmp eq i32 %38, 0, !dbg !3641
  br i1 %39, label %49, label %40, !dbg !3642

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !3643
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !3643
  %43 = fmul float %42, 3.000000e+01, !dbg !3645
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 528, !dbg !3646
  store float %43, ptr addrspace(271) %44, align 16, !dbg !3647
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !3648
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !3648
  %47 = fmul float %43, %46, !dbg !3649
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 532, !dbg !3650
  store float %47, ptr addrspace(271) %48, align 4, !dbg !3651
  br label %49, !dbg !3652

49:                                               ; preds = %36, %40
  %50 = phi i32 [ 0, %40 ], [ 2, %36 ]
  %51 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !3653
  tail call void @EftPtcl_SetKey(ptr noundef %51, ptr noundef %7, i32 noundef %50) #10, !dbg !3653
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3654
  tail call void @Vec3_Clamp(ptr noundef nonnull %52, ptr noundef nonnull %52, float noundef -1.000000e+00, float noundef 1.000000e+00) #10, !dbg !3655
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !3656
  %54 = load float, ptr %53, align 4, !dbg !3656
  %55 = fneg float %54, !dbg !3657
  %56 = tail call float @Mathf_Asin(float noundef %55) #10, !dbg !3658
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 540, !dbg !3659
  store float %56, ptr addrspace(271) %57, align 4, !dbg !3660
  %58 = load float, ptr %52, align 16, !dbg !3661
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !3662
  %60 = load float, ptr %59, align 8, !dbg !3662
  %61 = tail call float @Port_atan2f(float noundef %58, float noundef %60) #10, !dbg !3663
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 544, !dbg !3664
  store float %61, ptr addrspace(271) %62, align 16, !dbg !3665
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 368, !dbg !3666
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !3667
  %65 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !3668
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !3669
  %67 = load float, ptr addrspace(271) %57, align 4, !dbg !3670
  tail call void @Mtx_RotateX(ptr noundef %64, ptr noundef %66, float noundef %67) #10, !dbg !3671
  %68 = load float, ptr addrspace(271) %62, align 16, !dbg !3672
  tail call void @Mtx_RotateY(ptr noundef %64, ptr noundef %64, float noundef %68) #10, !dbg !3673
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !3674
  %70 = load float, ptr addrspace(271) %69, align 8, !dbg !3674
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 316, !dbg !3675
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !3675
  %73 = tail call i32 @Port_Rand() #10, !dbg !3676
  %74 = sitofp i32 %73 to float, !dbg !3677
  %75 = fdiv float %74, 0x41DFFFFFE0000000, !dbg !3678
  %76 = fmul float %72, %75, !dbg !3679
  %77 = fadd float %70, %76, !dbg !3680
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 548, !dbg !3681
  store float %77, ptr addrspace(271) %78, align 4, !dbg !3682
  %79 = tail call float @EftMath_WrapAngle(float noundef %77) #10, !dbg !3683
  store float %79, ptr addrspace(271) %78, align 4, !dbg !3684
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 640, !dbg !3685
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !3685
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 644, !dbg !3686
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !3686
  %84 = tail call i32 @Port_Rand() #10, !dbg !3687
  %85 = sitofp i32 %84 to float, !dbg !3688
  %86 = fdiv float %85, 0x41DFFFFFE0000000, !dbg !3689
  %87 = fmul float %83, %86, !dbg !3690
  %88 = fadd float %81, %87, !dbg !3691
  %89 = fmul float %88, 0x400921FB40000000, !dbg !3692
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 432, !dbg !3693
  store float %89, ptr addrspace(271) %90, align 16, !dbg !3694
  %91 = tail call float @EftMath_WrapAngle(float noundef %89) #10, !dbg !3695
  store float %91, ptr addrspace(271) %90, align 16, !dbg !3696
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 648, !dbg !3697
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !3697
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 652, !dbg !3698
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !3698
  %96 = tail call i32 @Port_Rand() #10, !dbg !3699
  %97 = sitofp i32 %96 to float, !dbg !3700
  %98 = fdiv float %97, 0x41DFFFFFE0000000, !dbg !3701
  %99 = fmul float %95, %98, !dbg !3702
  %100 = fadd float %93, %99, !dbg !3703
  %101 = fmul float %100, 0x400921FB40000000, !dbg !3704
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 448, !dbg !3705
  store float %101, ptr addrspace(271) %102, align 16, !dbg !3706
  %103 = tail call float @EftMath_WrapAngle(float noundef %101) #10, !dbg !3707
  store float %103, ptr addrspace(271) %102, align 16, !dbg !3708
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 656, !dbg !3709
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !3709
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 660, !dbg !3710
  %107 = load float, ptr addrspace(271) %106, align 4, !dbg !3710
  %108 = tail call i32 @Port_Rand() #10, !dbg !3711
  %109 = sitofp i32 %108 to float, !dbg !3712
  %110 = fdiv float %109, 0x41DFFFFFE0000000, !dbg !3713
  %111 = fmul float %107, %110, !dbg !3714
  %112 = fadd float %105, %111, !dbg !3715
  %113 = fmul float %112, 0x400921FB40000000, !dbg !3716
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 436, !dbg !3717
  store float %113, ptr addrspace(271) %114, align 4, !dbg !3718
  %115 = tail call float @EftMath_WrapAngle(float noundef %113) #10, !dbg !3719
  store float %115, ptr addrspace(271) %114, align 4, !dbg !3720
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 664, !dbg !3721
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !3721
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 668, !dbg !3722
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !3722
  %120 = tail call i32 @Port_Rand() #10, !dbg !3723
  %121 = sitofp i32 %120 to float, !dbg !3724
  %122 = fdiv float %121, 0x41DFFFFFE0000000, !dbg !3725
  %123 = fmul float %119, %122, !dbg !3726
  %124 = fadd float %117, %123, !dbg !3727
  %125 = fmul float %124, 0x400921FB40000000, !dbg !3728
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 452, !dbg !3729
  store float %125, ptr addrspace(271) %126, align 4, !dbg !3730
  %127 = tail call float @EftMath_WrapAngle(float noundef %125) #10, !dbg !3731
  store float %127, ptr addrspace(271) %126, align 4, !dbg !3732
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 672, !dbg !3733
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !3733
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 676, !dbg !3734
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !3734
  %132 = tail call i32 @Port_Rand() #10, !dbg !3735
  %133 = sitofp i32 %132 to float, !dbg !3736
  %134 = fdiv float %133, 0x41DFFFFFE0000000, !dbg !3737
  %135 = fmul float %131, %134, !dbg !3738
  %136 = fadd float %129, %135, !dbg !3739
  %137 = fmul float %136, 0x400921FB40000000, !dbg !3740
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 440, !dbg !3741
  store float %137, ptr addrspace(271) %138, align 8, !dbg !3742
  %139 = tail call float @EftMath_WrapAngle(float noundef %137) #10, !dbg !3743
  store float %139, ptr addrspace(271) %138, align 8, !dbg !3744
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 680, !dbg !3745
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !3745
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 684, !dbg !3746
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !3746
  %144 = tail call i32 @Port_Rand() #10, !dbg !3747
  %145 = sitofp i32 %144 to float, !dbg !3748
  %146 = fdiv float %145, 0x41DFFFFFE0000000, !dbg !3749
  %147 = fmul float %143, %146, !dbg !3750
  %148 = fadd float %141, %147, !dbg !3751
  %149 = fmul float %148, 0x400921FB40000000, !dbg !3752
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 456, !dbg !3753
  store float %149, ptr addrspace(271) %150, align 8, !dbg !3754
  %151 = tail call float @EftMath_WrapAngle(float noundef %149) #10, !dbg !3755
  store float %151, ptr addrspace(271) %150, align 8, !dbg !3756
  %152 = load i32, ptr addrspace(271) %6, align 4, !dbg !3757
  %153 = and i32 %152, 4, !dbg !3759
  %154 = icmp eq i32 %153, 0, !dbg !3760
  br i1 %154, label %155, label %158, !dbg !3761

155:                                              ; preds = %49
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 480
  %157 = load i32, ptr addrspace(271) %156, align 16, !dbg !3762
  br label %167, !dbg !3761

158:                                              ; preds = %49
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 14, !dbg !3764
  %160 = load i8, ptr addrspace(271) %159, align 2, !dbg !3764
  %161 = zext i8 %160 to i32, !dbg !3766
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 15, !dbg !3767
  %163 = load i8, ptr addrspace(271) %162, align 1, !dbg !3767
  %164 = zext i8 %163 to i32, !dbg !3768
  %165 = mul nuw nsw i32 %164, %161, !dbg !3769
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 480, !dbg !3770
  store i32 %165, ptr addrspace(271) %166, align 16, !dbg !3771
  br label %167, !dbg !3772

167:                                              ; preds = %155, %158
  %168 = phi i32 [ %157, %155 ], [ %165, %158 ], !dbg !3762
  %169 = icmp sgt i32 %168, 1, !dbg !3773
  br i1 %169, label %170, label %191, !dbg !3774

170:                                              ; preds = %167
  %171 = load i32, ptr addrspace(271) %10, align 8, !dbg !3775
  %172 = or i32 %171, 32, !dbg !3777
  store i32 %172, ptr addrspace(271) %10, align 8, !dbg !3778
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 14, !dbg !3779
  %174 = load i8, ptr addrspace(271) %173, align 2, !dbg !3779
  %175 = uitofp i8 %174 to float, !dbg !3780
  %176 = fdiv float 1.000000e+00, %175, !dbg !3781
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 484, !dbg !3782
  store float %176, ptr addrspace(271) %177, align 4, !dbg !3783
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 15, !dbg !3784
  %179 = load i8, ptr addrspace(271) %178, align 1, !dbg !3784
  %180 = uitofp i8 %179 to float, !dbg !3785
  %181 = fdiv float 1.000000e+00, %180, !dbg !3786
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 488, !dbg !3787
  store float %181, ptr addrspace(271) %182, align 8, !dbg !3788
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !3789
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !3789
  %185 = uitofp nneg i32 %168 to float, !dbg !3790
  %186 = fmul float %184, %185, !dbg !3791
  %187 = fmul float %186, 3.000000e+01, !dbg !3792
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 496, !dbg !3793
  store float %187, ptr addrspace(271) %188, align 16, !dbg !3794
  %189 = fcmp olt float %187, %185, !dbg !3795
  br i1 %189, label %190, label %194, !dbg !3797

190:                                              ; preds = %170
  store float %185, ptr addrspace(271) %188, align 16, !dbg !3798
  br label %194, !dbg !3800

191:                                              ; preds = %167
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 484, !dbg !3801
  store float 1.000000e+00, ptr addrspace(271) %192, align 4, !dbg !3803
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 488, !dbg !3804
  store float 1.000000e+00, ptr addrspace(271) %193, align 8, !dbg !3805
  br label %194

194:                                              ; preds = %170, %190, %191
  %195 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3806
  %196 = load ptr addrspace(271), ptr %195, align 16, !dbg !3806
  %197 = addrspacecast ptr addrspace(271) %196 to ptr, !dbg !3807
  %198 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3808
  %199 = load i32, ptr %198, align 4, !dbg !3808
    #dbg_value(ptr %7, !576, !DIExpression(), !3809)
    #dbg_value(ptr %197, !577, !DIExpression(), !3809)
    #dbg_value(i32 %199, !578, !DIExpression(), !3809)
    #dbg_value(i32 %199, !579, !DIExpression(), !3809)
  %200 = getelementptr inbounds nuw i8, ptr %7, i64 552, !dbg !3811
  %201 = sext i32 %199 to i64, !dbg !3812
  %202 = getelementptr inbounds %struct.EftUPtclTex, ptr %197, i64 %201, !dbg !3812
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %200, ptr noundef nonnull readonly align 8 dereferenceable(16) %202, i64 16, i1 false), !dbg !3813
  %203 = getelementptr inbounds nuw i8, ptr %7, i64 568, !dbg !3814
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %203, ptr noundef nonnull readonly align 8 dereferenceable(16) %202, i64 16, i1 false), !dbg !3815
  %204 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !3816
  store i32 %199, ptr %204, align 4, !dbg !3817
  ret void, !dbg !3818
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noimplicitfloat
declare !dbg !3819 dso_local void @Vec3_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3822 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3823 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPtcl_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !3826 {
    #dbg_value(ptr %0, !3830, !DIExpression(), !3832)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3833
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3834
    #dbg_value(ptr addrspace(271) %3, !3831, !DIExpression(), !3832)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 472, !dbg !3835
  store i32 0, ptr addrspace(271) %4, align 8, !dbg !3836
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3837
    #dbg_value(ptr %5, !1627, !DIExpression(), !3838)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 464, !dbg !3840
  %7 = load ptr addrspace(271), ptr %6, align 16, !dbg !3841
    #dbg_value(ptr addrspace(271) %7, !1628, !DIExpression(), !3838)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !3842
  br i1 %8, label %19, label %9, !dbg !3843

9:                                                ; preds = %1, %9
  %10 = phi ptr addrspace(271) [ %17, %9 ], [ %7, %1 ], !dbg !3838
    #dbg_value(ptr addrspace(271) %10, !1628, !DIExpression(), !3838)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 160, !dbg !3844
  store i32 0, ptr addrspace(271) %11, align 16, !dbg !3845
  %12 = load ptr addrspace(271), ptr @gEftPtcl, align 4, !dbg !3846
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 72, !dbg !3847
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !3848
  %15 = add nsw i32 %14, -1, !dbg !3849
  store i32 %15, ptr addrspace(271) %13, align 8, !dbg !3850
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 284, !dbg !3851
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !3852
    #dbg_value(ptr addrspace(271) %17, !1629, !DIExpression(), !3838)
    #dbg_value(ptr addrspace(271) %17, !1628, !DIExpression(), !3838)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !3853
  br i1 %18, label %19, label %9, !dbg !3854, !llvm.loop !3855

19:                                               ; preds = %9, %1
  store ptr addrspace(271) null, ptr %6, align 16, !dbg !3858
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 468, !dbg !3859
  store ptr addrspace(271) null, ptr %20, align 4, !dbg !3860
  ret void, !dbg !3861
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_Update(ptr noundef %0) #2 !dbg !3862 {
    #dbg_value(ptr %0, !3864, !DIExpression(), !3868)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3869
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3870
    #dbg_value(ptr addrspace(271) %3, !3865, !DIExpression(), !3868)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !3871
    #dbg_value(ptr addrspace(271) %4, !3866, !DIExpression(), !3868)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !3872
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3873
    #dbg_value(ptr addrspace(271) %6, !3867, !DIExpression(), !3868)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !3874
  %8 = load i32, ptr addrspace(271) %7, align 16, !dbg !3874
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 478, !dbg !3876
  %10 = load i8, ptr addrspace(271) %9, align 2, !dbg !3876
  %11 = zext i8 %10 to i32, !dbg !3877
  %12 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %8, i32 noundef %11) #10, !dbg !3878
  %13 = icmp eq i32 %12, 0, !dbg !3879
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 472
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !3868
  br i1 %13, label %16, label %108, !dbg !3880

16:                                               ; preds = %1
  %17 = and i32 %15, 2, !dbg !3881
  %18 = icmp eq i32 %17, 0, !dbg !3884
  br i1 %18, label %38, label %19, !dbg !3885

19:                                               ; preds = %16
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 512, !dbg !3886
  %21 = load float, ptr addrspace(271) %20, align 16, !dbg !3886
  %22 = fcmp ugt float %21, 0.000000e+00, !dbg !3889
  br i1 %22, label %38, label %23, !dbg !3890

23:                                               ; preds = %19
  %24 = and i32 %15, 256, !dbg !3891
  %25 = icmp eq i32 %24, 0, !dbg !3894
  br i1 %25, label %32, label %26, !dbg !3895

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 516, !dbg !3896
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !3898
  %29 = fadd float %28, -1.000000e+00, !dbg !3899
  store float %29, ptr addrspace(271) %27, align 4, !dbg !3900
  %30 = fcmp ugt float %29, 0.000000e+00, !dbg !3901
  br i1 %30, label %38, label %31, !dbg !3903

31:                                               ; preds = %26
  store float 0.000000e+00, ptr addrspace(271) %27, align 4, !dbg !3904
  br label %36, !dbg !3906

32:                                               ; preds = %23
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 476, !dbg !3907
  %34 = load i16, ptr addrspace(271) %33, align 4, !dbg !3907
  %35 = icmp slt i16 %34, 1, !dbg !3909
  br i1 %35, label %36, label %38, !dbg !3910

36:                                               ; preds = %32, %31
  %37 = or i32 %15, 4, !dbg !3911
  store i32 %37, ptr addrspace(271) %14, align 8, !dbg !3911
  br label %38, !dbg !3912

38:                                               ; preds = %36, %19, %32, %26, %16
  %39 = phi i32 [ %15, %19 ], [ %15, %32 ], [ %15, %16 ], [ %15, %26 ], [ %37, %36 ]
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 508, !dbg !3912
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !3912
  %42 = fcmp ugt float %41, 0.000000e+00, !dbg !3914
  br i1 %42, label %96, label %43, !dbg !3915

43:                                               ; preds = %38
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 504, !dbg !3916
  %45 = load float, ptr addrspace(271) %44, align 8, !dbg !3916
  %46 = fcmp ugt float %45, 0.000000e+00, !dbg !3919
  br i1 %46, label %60, label %47, !dbg !3920

47:                                               ; preds = %43
  %48 = and i32 %39, 2, !dbg !3921
  %49 = icmp eq i32 %48, 0, !dbg !3924
  br i1 %49, label %58, label %50, !dbg !3925

50:                                               ; preds = %47
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 512, !dbg !3926
  %52 = load float, ptr addrspace(271) %51, align 16, !dbg !3926
  %53 = fcmp ogt float %52, 0.000000e+00, !dbg !3927
  br i1 %53, label %58, label %54, !dbg !3928

54:                                               ; preds = %50
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 516, !dbg !3929
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !3929
  %57 = fcmp ogt float %56, 0.000000e+00, !dbg !3930
  br i1 %57, label %58, label %62, !dbg !3931

58:                                               ; preds = %54, %50, %47
  %59 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3932
  tail call void @EftPtcl_Emit(ptr noundef %59, ptr noundef %59) #12, !dbg !3934
  br label %62, !dbg !3935

60:                                               ; preds = %43
  %61 = fadd float %45, -1.000000e+00, !dbg !3936
  store float %61, ptr addrspace(271) %44, align 8, !dbg !3938
  br label %62

62:                                               ; preds = %54, %58, %60
  %63 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3939
  tail call void @EftPtcl_StepPtcls(ptr noundef %63, ptr noundef %63) #10, !dbg !3940
  %64 = load i32, ptr addrspace(271) %6, align 4, !dbg !3941
  %65 = and i32 %64, 1, !dbg !3943
  %66 = icmp eq i32 %65, 0, !dbg !3944
  br i1 %66, label %80, label %67, !dbg !3945

67:                                               ; preds = %62
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 524, !dbg !3946
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !3946
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 528, !dbg !3947
  %71 = load float, ptr addrspace(271) %70, align 16, !dbg !3947
  %72 = fcmp ugt float %69, %71, !dbg !3948
  br i1 %72, label %80, label %73, !dbg !3949

73:                                               ; preds = %67
  tail call void @EftPtcl_BlendKeys(ptr noundef %63) #10, !dbg !3950
  %74 = load float, ptr addrspace(271) %68, align 4, !dbg !3952
  %75 = fadd float %74, 1.000000e+00, !dbg !3953
  store float %75, ptr addrspace(271) %68, align 4, !dbg !3954
  %76 = load float, ptr addrspace(271) %70, align 16, !dbg !3955
  %77 = fcmp ugt float %76, %75, !dbg !3957
  br i1 %77, label %80, label %78, !dbg !3958

78:                                               ; preds = %73
  %79 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3959
  tail call void @EftPtcl_SetKey(ptr noundef %79, ptr noundef %63, i32 noundef 2) #10, !dbg !3961
  br label %80, !dbg !3962

80:                                               ; preds = %73, %78, %67, %62
  %81 = load i32, ptr addrspace(271) %14, align 8, !dbg !3963
  %82 = and i32 %81, 8, !dbg !3965
  %83 = icmp eq i32 %82, 0, !dbg !3966
  br i1 %83, label %84, label %98, !dbg !3967

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 500, !dbg !3968
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !3970
  %87 = fadd float %86, -1.000000e+00, !dbg !3971
  store float %87, ptr addrspace(271) %85, align 4, !dbg !3972
  %88 = fcmp ugt float %87, 0.000000e+00, !dbg !3973
  br i1 %88, label %98, label %89, !dbg !3975

89:                                               ; preds = %84
  %90 = or i32 %81, 2, !dbg !3976
  store i32 %90, ptr addrspace(271) %14, align 8, !dbg !3978
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 520, !dbg !3979
  %92 = load float, ptr addrspace(271) %91, align 8, !dbg !3979
  %93 = fcmp ogt float %92, 0.000000e+00, !dbg !3981
  br i1 %93, label %94, label %98, !dbg !3982

94:                                               ; preds = %89
  %95 = or i32 %81, 258, !dbg !3983
  store i32 %95, ptr addrspace(271) %14, align 8, !dbg !3985
  br label %98, !dbg !3986

96:                                               ; preds = %38
  %97 = fadd float %41, -1.000000e+00, !dbg !3987
  store float %97, ptr addrspace(271) %40, align 4, !dbg !3989
  br label %98

98:                                               ; preds = %80, %89, %94, %84, %96
  %99 = phi i32 [ %81, %80 ], [ %90, %89 ], [ %95, %94 ], [ %81, %84 ], [ %39, %96 ], !dbg !3990
  %100 = and i32 %99, 2, !dbg !3992
  %101 = icmp eq i32 %100, 0, !dbg !3993
  br i1 %101, label %108, label %102, !dbg !3994

102:                                              ; preds = %98
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 512, !dbg !3995
  %104 = load float, ptr addrspace(271) %103, align 16, !dbg !3995
  %105 = fcmp ogt float %104, 0.000000e+00, !dbg !3996
  br i1 %105, label %106, label %108, !dbg !3997

106:                                              ; preds = %102
  %107 = fadd float %104, -1.000000e+00, !dbg !3998
  store float %107, ptr addrspace(271) %103, align 16, !dbg !4000
  br label %108, !dbg !4001

108:                                              ; preds = %1, %98, %102, %106
  %109 = phi i32 [ %99, %106 ], [ %99, %98 ], [ %99, %102 ], [ %15, %1 ], !dbg !4002
  %110 = and i32 %109, 4, !dbg !4004
  %111 = icmp eq i32 %110, 0, !dbg !4005
  br i1 %111, label %113, label %112, !dbg !4006

112:                                              ; preds = %108
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #10, !dbg !4007
  br label %145, !dbg !4009

113:                                              ; preds = %108
  %114 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4010
    #dbg_value(ptr %114, !594, !DIExpression(), !4012)
    #dbg_value(ptr %114, !595, !DIExpression(), !4012)
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 48, !dbg !4014
  %116 = load ptr addrspace(271), ptr %115, align 16, !dbg !4014
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 260, !dbg !4015
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !4015
  %119 = getelementptr inbounds nuw i8, ptr %114, i64 36, !dbg !4016
  %120 = load i32, ptr %119, align 4, !dbg !4016
  %121 = shl nuw i32 1, %120, !dbg !4017
  %122 = and i32 %121, %118, !dbg !4018
  %123 = icmp eq i32 %122, 0, !dbg !4019
  %124 = getelementptr inbounds nuw i8, ptr %114, i64 584, !dbg !4020
  br i1 %123, label %125, label %142, !dbg !4021

125:                                              ; preds = %113
  %126 = getelementptr inbounds nuw i8, ptr %114, i64 552, !dbg !4022
  %127 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %126, i32 noundef 1, i32 noundef 0) #10, !dbg !4023
  store i64 %127, ptr %124, align 8, !dbg !4024
  %128 = getelementptr inbounds nuw i8, ptr %114, i64 568, !dbg !4025
  %129 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %128) #10, !dbg !4026
  %130 = shl i64 %129, 37, !dbg !4027
  %131 = load i64, ptr %124, align 8, !dbg !4028
  %132 = or i64 %131, %130, !dbg !4029
  store i64 %132, ptr %124, align 8, !dbg !4030
  %133 = load ptr addrspace(271), ptr %115, align 16, !dbg !4031
  %134 = load i32, ptr %119, align 4, !dbg !4032
  %135 = getelementptr inbounds %struct.EftUPtclTex, ptr addrspace(271) %133, i32 %134, !dbg !4033
  store i64 %132, ptr addrspace(271) %135, align 8, !dbg !4034
  %136 = load i32, ptr %119, align 4, !dbg !4035
  %137 = shl nuw i32 1, %136, !dbg !4036
  %138 = load ptr addrspace(271), ptr %115, align 16, !dbg !4037
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 260, !dbg !4038
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !4039
  %141 = or i32 %140, %137, !dbg !4040
  store i32 %141, ptr addrspace(271) %139, align 4, !dbg !4041
  br label %145, !dbg !4042

142:                                              ; preds = %113
  %143 = getelementptr inbounds %struct.EftUPtclTex, ptr addrspace(271) %116, i32 %120, !dbg !4043
  %144 = load i64, ptr addrspace(271) %143, align 8, !dbg !4044
  store i64 %144, ptr %124, align 8, !dbg !4045
  br label %145

145:                                              ; preds = %142, %125, %112
  ret void, !dbg !4046
}

; Function Attrs: noimplicitfloat
declare !dbg !4047 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4050 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftPtcl_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !4051 {
    #dbg_value(ptr %0, !4053, !DIExpression(), !4054)
  ret void, !dbg !4055
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_Reset(ptr noundef %0) local_unnamed_addr #2 !dbg !4056 {
    #dbg_value(ptr %0, !4058, !DIExpression(), !4059)
  tail call void @BtlTask_SetDead(ptr noundef %0) #10, !dbg !4060
  ret void, !dbg !4061
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtcl_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4062 {
    #dbg_value(ptr %0, !4064, !DIExpression(), !4067)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4068
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4069
    #dbg_value(ptr addrspace(271) %3, !4065, !DIExpression(), !4067)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !4070
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4071
    #dbg_value(ptr addrspace(271) %5, !4066, !DIExpression(), !4067)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !4072
  %7 = load i32, ptr addrspace(271) %6, align 16, !dbg !4072
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 478, !dbg !4074
  %9 = load i8, ptr addrspace(271) %8, align 2, !dbg !4074
  %10 = zext i8 %9 to i32, !dbg !4075
  %11 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %7, i32 noundef %10) #10, !dbg !4076
  %12 = icmp eq i32 %11, 0, !dbg !4077
  br i1 %12, label %13, label %40, !dbg !4078

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 472, !dbg !4079
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !4079
  %16 = and i32 %15, 16, !dbg !4081
  %17 = icmp eq i32 %16, 0, !dbg !4082
  br i1 %17, label %22, label %18, !dbg !4083

18:                                               ; preds = %13
  %19 = load i32, ptr addrspace(271) %6, align 16, !dbg !4084
  %20 = tail call i32 @BtlScene_IsCharInView(i32 noundef %19) #10, !dbg !4085
  %21 = icmp eq i32 %20, 0, !dbg !4086
  br i1 %21, label %40, label %22, !dbg !4087

22:                                               ; preds = %18, %13
  tail call void @Vu0Cur_Push() #10, !dbg !4088
  %23 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4089
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 320, !dbg !4090
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !4091
  tail call void @Vu0Cur_LoadMtx(ptr noundef %25) #10, !dbg !4092
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 5, !dbg !4093
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !4094
  switch i8 %27, label %39 [
    i8 0, label %28
    i8 1, label %35
    i8 2, label %37
  ], !dbg !4095

28:                                               ; preds = %22
  %29 = load i32, ptr addrspace(271) %5, align 4, !dbg !4096
  %30 = and i32 %29, 2, !dbg !4099
  %31 = icmp eq i32 %30, 0, !dbg !4100
  %32 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4101
  br i1 %31, label %34, label %33, !dbg !4102

33:                                               ; preds = %28
  tail call void @EftPtcl_DrawAxisPolys(ptr noundef %32, ptr noundef %32) #12, !dbg !4103
  br label %39, !dbg !4105

34:                                               ; preds = %28
  tail call void @EftPtcl_DrawAxisQuads(ptr noundef %32, ptr noundef %32) #12, !dbg !4106
  br label %39

35:                                               ; preds = %22
  %36 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4108
  tail call void @EftPtcl_DrawSquares(ptr noundef %36, ptr noundef %36) #12, !dbg !4109
  br label %39, !dbg !4110

37:                                               ; preds = %22
  %38 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4111
  tail call void @EftPtcl_DrawSprites(ptr noundef %38, ptr noundef %38) #12, !dbg !4112
  br label %39, !dbg !4113

39:                                               ; preds = %33, %34, %22, %37, %35
  tail call void @Vu0Cur_Pop() #10, !dbg !4114
  br label %40, !dbg !4115

40:                                               ; preds = %18, %1, %39
  ret void, !dbg !4116
}

; Function Attrs: noimplicitfloat
declare !dbg !4117 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4118 dso_local i32 @BtlScene_IsCharInView(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4121 dso_local void @Vu0Cur_Push() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4124 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4127 dso_local void @Vu0Cur_Pop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtclMgr_Init(ptr noundef %0) local_unnamed_addr #2 !dbg !4128 {
    #dbg_value(ptr %0, !4130, !DIExpression(), !4137)
    #dbg_value(i64 80, !4131, !DIExpression(), !4138)
  %2 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !4139
    #dbg_value(i32 %2, !4133, !DIExpression(), !4138)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 80) #10, !dbg !4140
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4141
  store ptr addrspace(271) %4, ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !4142
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 80) #10, !dbg !4143
    #dbg_value(i64 152000, !4134, !DIExpression(), !4144)
  %6 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !4145
    #dbg_value(i32 %6, !4136, !DIExpression(), !4144)
  %7 = tail call ptr @BtlPool_Alloc(i32 noundef %6, i32 noundef 152000) #10, !dbg !4146
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !4147
  %9 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !4148
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !4149
  store ptr addrspace(271) %8, ptr addrspace(271) %10, align 16, !dbg !4150
  %11 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !4151
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !4152
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !4152
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !4153
  %15 = tail call ptr @memset(ptr noundef %14, i32 noundef 0, i32 noundef 152000) #10, !dbg !4154
  %16 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !4155
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !4156
  tail call void @Mtx_StoreIdentity(ptr noundef %17) #10, !dbg !4157
  %18 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 60, i32 noundef 592) #10, !dbg !4158
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !4159
  store ptr addrspace(271) %19, ptr @gEftPtclList, align 4, !dbg !4160
  ret void, !dbg !4161
}

; Function Attrs: noimplicitfloat
declare !dbg !4162 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4163 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4166 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4167 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPtclMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #2 !dbg !4170 {
    #dbg_value(ptr %0, !4172, !DIExpression(), !4179)
  %2 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !4180
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !4181
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !4182
    #dbg_value(ptr addrspace(271) %4, !4173, !DIExpression(), !4183)
  %5 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !4184
    #dbg_value(i32 %5, !4175, !DIExpression(), !4183)
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4185
  tail call void @BtlPool_Free(i32 noundef %5, ptr noundef %6) #10, !dbg !4186
  %7 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !4187
    #dbg_value(ptr addrspace(271) %7, !4176, !DIExpression(), !4188)
  %8 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !4189
    #dbg_value(i32 %8, !4178, !DIExpression(), !4188)
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !4190
  tail call void @BtlPool_Free(i32 noundef %8, ptr noundef %9) #10, !dbg !4191
  store ptr addrspace(271) null, ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !4192
  ret void, !dbg !4193
}

; Function Attrs: noimplicitfloat
declare !dbg !4194 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftPtclMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !4197 {
    #dbg_value(ptr %0, !4199, !DIExpression(), !4200)
  ret void, !dbg !4201
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftPtclMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !4202 {
    #dbg_value(ptr %0, !4204, !DIExpression(), !4205)
  ret void, !dbg !4206
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftPtcl_Create(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4207 {
  %2 = alloca %struct.EftPtclArg, align 16, !DIAssignID !4213
    #dbg_assign(i1 poison, !4212, !DIExpression(), !4213, ptr %2, !DIExpression(), !4214)
    #dbg_value(ptr %0, !4211, !DIExpression(), !4214)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !4215
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %2, ptr noundef nonnull align 16 dereferenceable(64) %0, i64 64, i1 false), !dbg !4216, !DIAssignID !4217
    #dbg_assign(i1 poison, !4212, !DIExpression(), !4217, ptr %2, !DIExpression(), !4214)
  %3 = load ptr addrspace(271), ptr @gEftPtclList, align 4, !dbg !4218
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4218
  %5 = call ptr @BtlTaskList_AddTail(ptr noundef %4, ptr noundef nonnull @gEftPtclClass, ptr noundef nonnull %2) #10, !dbg !4219
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !4220
  ret ptr %5, !dbg !4221
}

; Function Attrs: noimplicitfloat
declare !dbg !4222 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !4225 {
    #dbg_value(ptr %0, !4229, !DIExpression(), !4231)
  %2 = icmp eq ptr %0, null, !dbg !4232
  br i1 %2, label %22, label %3, !dbg !4234

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4235
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4235
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4237
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4238
  br i1 %7, label %8, label %22, !dbg !4239

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4240
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4241
    #dbg_value(ptr addrspace(271) %10, !4230, !DIExpression(), !4231)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 472, !dbg !4242
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !4242
  %13 = and i32 %12, 1, !dbg !4244
  %14 = icmp eq i32 %13, 0, !dbg !4245
  br i1 %14, label %22, label %15, !dbg !4246

15:                                               ; preds = %8
  %16 = or i32 %12, 2, !dbg !4247
  store i32 %16, ptr addrspace(271) %11, align 8, !dbg !4248
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 520, !dbg !4249
  %18 = load float, ptr addrspace(271) %17, align 8, !dbg !4249
  %19 = fcmp ogt float %18, 0.000000e+00, !dbg !4251
  br i1 %19, label %20, label %22, !dbg !4252

20:                                               ; preds = %15
  %21 = or i32 %12, 258, !dbg !4253
  store i32 %21, ptr addrspace(271) %11, align 8, !dbg !4255
  br label %22, !dbg !4256

22:                                               ; preds = %15, %20, %8, %3, %1
  %23 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 0, %8 ], [ 1, %20 ], [ 1, %15 ], !dbg !4231
  ret i32 %23, !dbg !4257
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !4258 {
    #dbg_value(ptr %0, !4260, !DIExpression(), !4262)
  %2 = icmp eq ptr %0, null, !dbg !4263
  br i1 %2, label %17, label %3, !dbg !4265

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4266
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4266
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4268
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4269
  br i1 %7, label %8, label %17, !dbg !4270

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4271
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4272
    #dbg_value(ptr addrspace(271) %10, !4261, !DIExpression(), !4262)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 472, !dbg !4273
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !4273
  %13 = and i32 %12, 1, !dbg !4275
  %14 = icmp eq i32 %13, 0, !dbg !4276
  br i1 %14, label %17, label %15, !dbg !4277

15:                                               ; preds = %8
  %16 = or i32 %12, 4, !dbg !4278
  store i32 %16, ptr addrspace(271) %11, align 8, !dbg !4279
  br label %17, !dbg !4280

17:                                               ; preds = %8, %3, %1, %15
  %18 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 1, %15 ], [ 0, %8 ], !dbg !4262
  ret i32 %18, !dbg !4281
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !4282 {
    #dbg_value(ptr %0, !4284, !DIExpression(), !4286)
  %2 = icmp eq ptr %0, null, !dbg !4287
  br i1 %2, label %14, label %3, !dbg !4289

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4290
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4290
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4292
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4293
  br i1 %7, label %8, label %14, !dbg !4294

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4295
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4296
    #dbg_value(ptr addrspace(271) %10, !4285, !DIExpression(), !4286)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 472, !dbg !4297
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !4297
  %13 = and i32 %12, 1, !dbg !4299
  br label %14, !dbg !4286

14:                                               ; preds = %8, %3, %1
  %15 = phi i32 [ %13, %8 ], [ 0, %1 ], [ 0, %3 ], !dbg !4286
  ret i32 %15, !dbg !4300
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !4301 {
    #dbg_value(ptr %0, !4305, !DIExpression(), !4308)
    #dbg_value(ptr %1, !4306, !DIExpression(), !4308)
  %3 = icmp eq ptr %0, null, !dbg !4309
  br i1 %3, label %18, label %4, !dbg !4311

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4312
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4312
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4314
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4315
  br i1 %8, label %9, label %18, !dbg !4316

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4317
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4318
    #dbg_value(ptr addrspace(271) %11, !4307, !DIExpression(), !4308)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4319
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4319
  %14 = and i32 %13, 1, !dbg !4321
  %15 = icmp eq i32 %14, 0, !dbg !4322
  br i1 %15, label %18, label %16, !dbg !4323

16:                                               ; preds = %9
  %17 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4324
  tail call void @Vec3_Copy(ptr noundef %17, ptr noundef %1) #10, !dbg !4325
  br label %18, !dbg !4326

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !4308
  ret i32 %19, !dbg !4327
}

; Function Attrs: noimplicitfloat
declare !dbg !4328 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_Warp(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !4329 {
    #dbg_value(ptr %0, !4331, !DIExpression(), !4336)
    #dbg_value(ptr %1, !4332, !DIExpression(), !4336)
  %3 = icmp eq ptr %0, null, !dbg !4337
  br i1 %3, label %44, label %4, !dbg !4339

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4340
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4340
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4342
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4343
  br i1 %8, label %9, label %44, !dbg !4344

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4345
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4346
    #dbg_value(ptr addrspace(271) %11, !4333, !DIExpression(), !4336)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4347
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4347
  %14 = and i32 %13, 1, !dbg !4349
  %15 = icmp eq i32 %14, 0, !dbg !4350
  br i1 %15, label %44, label %16, !dbg !4351

16:                                               ; preds = %9
  %17 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4352
  tail call void @Vec3_Copy(ptr noundef %17, ptr noundef %1) #10, !dbg !4353
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 464, !dbg !4354
    #dbg_value(ptr addrspace(271) %18, !4334, !DIExpression(), !4336)
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !4355
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !4356
  br i1 %20, label %44, label %21, !dbg !4357

21:                                               ; preds = %16, %40
  %22 = phi ptr addrspace(271) [ %42, %40 ], [ %19, %16 ]
    #dbg_value(ptr addrspace(271) %22, !4335, !DIExpression(), !4336)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 160, !dbg !4358
  %24 = load i32, ptr addrspace(271) %23, align 16, !dbg !4358
  %25 = and i32 %24, 256, !dbg !4361
  %26 = icmp eq i32 %25, 0, !dbg !4362
  %27 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !4363
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !4363
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !4363
  br i1 %26, label %30, label %35, !dbg !4364

30:                                               ; preds = %21
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 32, !dbg !4365
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !4367
  tail call void @Vec3_Add(ptr noundef %32, ptr noundef %27, ptr noundef %29) #10, !dbg !4368
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 48, !dbg !4369
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !4370
  tail call void @Vec3_Add(ptr noundef %34, ptr noundef %32, ptr noundef %17) #10, !dbg !4371
  br label %40, !dbg !4372

35:                                               ; preds = %21
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 48, !dbg !4373
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !4375
  tail call void @Vec3_Add(ptr noundef %37, ptr noundef %27, ptr noundef %29) #10, !dbg !4376
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 32, !dbg !4377
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !4378
  tail call void @Vec3_Add(ptr noundef %37, ptr noundef %37, ptr noundef %39) #10, !dbg !4379
  br label %40

40:                                               ; preds = %35, %30
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 284, !dbg !4380
    #dbg_value(ptr addrspace(271) %41, !4334, !DIExpression(), !4336)
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !4355
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !4381
  br i1 %43, label %44, label %21, !dbg !4382, !llvm.loop !4383

44:                                               ; preds = %40, %16, %9, %4, %2
  %45 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 0, %9 ], [ 1, %16 ], [ 1, %40 ], !dbg !4336
  ret i32 %45, !dbg !4386
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetDir(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !4387 {
    #dbg_value(ptr %0, !4389, !DIExpression(), !4395)
    #dbg_value(ptr %1, !4390, !DIExpression(), !4395)
  %3 = icmp eq ptr %0, null, !dbg !4396
  br i1 %3, label %36, label %4, !dbg !4398

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4399
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4399
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4401
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4402
  br i1 %8, label %9, label %36, !dbg !4403

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4404
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4405
    #dbg_value(ptr addrspace(271) %11, !4391, !DIExpression(), !4395)
    #dbg_value(ptr addrspace(271) %11, !4392, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !4395)
    #dbg_value(ptr addrspace(271) %11, !4393, !DIExpression(DW_OP_plus_uconst, 368, DW_OP_stack_value), !4395)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4406
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4406
  %14 = and i32 %13, 1, !dbg !4408
  %15 = icmp eq i32 %14, 0, !dbg !4409
  br i1 %15, label %36, label %16, !dbg !4410

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 368, !dbg !4411
    #dbg_value(ptr addrspace(271) %17, !4393, !DIExpression(), !4395)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !4412
    #dbg_value(ptr addrspace(271) %18, !4392, !DIExpression(), !4395)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !4413
  tail call void @Vec3_Normalize(ptr noundef %19, ptr noundef %1) #10, !dbg !4414
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !4415
  store float 1.000000e+00, ptr addrspace(271) %20, align 4, !dbg !4416
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !4417
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !4417
  %23 = fneg float %22, !dbg !4418
  %24 = tail call float @Mathf_Asin(float noundef %23) #10, !dbg !4419
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 540, !dbg !4420
  store float %24, ptr addrspace(271) %25, align 4, !dbg !4421
  %26 = load float, ptr addrspace(271) %18, align 16, !dbg !4422
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !4423
  %28 = load float, ptr addrspace(271) %27, align 8, !dbg !4423
  %29 = tail call float @Port_atan2f(float noundef %26, float noundef %28) #10, !dbg !4424
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 544, !dbg !4425
  store float %29, ptr addrspace(271) %30, align 16, !dbg !4426
  %31 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !4427
  %32 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftPtcl to ptr addrspace(271)), align 4, !dbg !4428
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !4429
  %34 = load float, ptr addrspace(271) %25, align 4, !dbg !4430
  tail call void @Mtx_RotateX(ptr noundef %31, ptr noundef %33, float noundef %34) #10, !dbg !4431
  %35 = load float, ptr addrspace(271) %30, align 16, !dbg !4432
  tail call void @Mtx_RotateY(ptr noundef %31, ptr noundef %31, float noundef %35) #10, !dbg !4433
  br label %36, !dbg !4434

36:                                               ; preds = %9, %4, %2, %16
  %37 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !4395
  ret i32 %37, !dbg !4435
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !4436 {
    #dbg_value(ptr %0, !4440, !DIExpression(), !4443)
    #dbg_value(float %1, !4441, !DIExpression(), !4443)
  %3 = icmp eq ptr %0, null, !dbg !4444
  br i1 %3, label %18, label %4, !dbg !4446

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4447
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4447
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4449
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4450
  br i1 %8, label %9, label %18, !dbg !4451

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4452
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4453
    #dbg_value(ptr addrspace(271) %11, !4442, !DIExpression(), !4443)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4454
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4454
  %14 = and i32 %13, 1, !dbg !4456
  %15 = icmp eq i32 %14, 0, !dbg !4457
  br i1 %15, label %18, label %16, !dbg !4458

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !4459
  store float %1, ptr addrspace(271) %17, align 4, !dbg !4460
  br label %18, !dbg !4461

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !4443
  ret i32 %19, !dbg !4462
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetStartDelay(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !4463 {
    #dbg_value(ptr %0, !4465, !DIExpression(), !4468)
    #dbg_value(float %1, !4466, !DIExpression(), !4468)
  %3 = icmp eq ptr %0, null, !dbg !4469
  br i1 %3, label %18, label %4, !dbg !4471

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4472
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4472
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4474
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4475
  br i1 %8, label %9, label %18, !dbg !4476

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4477
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4478
    #dbg_value(ptr addrspace(271) %11, !4467, !DIExpression(), !4468)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4479
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4479
  %14 = and i32 %13, 1, !dbg !4481
  %15 = icmp eq i32 %14, 0, !dbg !4482
  br i1 %15, label %18, label %16, !dbg !4483

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 508, !dbg !4484
  store float %1, ptr addrspace(271) %17, align 4, !dbg !4485
  br label %18, !dbg !4486

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !4468
  ret i32 %19, !dbg !4487
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetStopDelay(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !4488 {
    #dbg_value(ptr %0, !4490, !DIExpression(), !4493)
    #dbg_value(float %1, !4491, !DIExpression(), !4493)
  %3 = icmp eq ptr %0, null, !dbg !4494
  br i1 %3, label %18, label %4, !dbg !4496

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4497
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4497
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4499
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4500
  br i1 %8, label %9, label %18, !dbg !4501

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4502
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4503
    #dbg_value(ptr addrspace(271) %11, !4492, !DIExpression(), !4493)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4504
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4504
  %14 = and i32 %13, 1, !dbg !4506
  %15 = icmp eq i32 %14, 0, !dbg !4507
  br i1 %15, label %18, label %16, !dbg !4508

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 512, !dbg !4509
  store float %1, ptr addrspace(271) %17, align 16, !dbg !4510
  br label %18, !dbg !4511

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !4493
  ret i32 %19, !dbg !4512
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetLinger(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !4513 {
    #dbg_value(ptr %0, !4515, !DIExpression(), !4518)
    #dbg_value(float %1, !4516, !DIExpression(), !4518)
  %3 = icmp eq ptr %0, null, !dbg !4519
  br i1 %3, label %19, label %4, !dbg !4521

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4522
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4522
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4524
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4525
  br i1 %8, label %9, label %19, !dbg !4526

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4527
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4528
    #dbg_value(ptr addrspace(271) %11, !4517, !DIExpression(), !4518)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4529
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4529
  %14 = and i32 %13, 1, !dbg !4531
  %15 = icmp eq i32 %14, 0, !dbg !4532
  br i1 %15, label %19, label %16, !dbg !4533

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 516, !dbg !4534
  store float %1, ptr addrspace(271) %17, align 4, !dbg !4535
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 520, !dbg !4536
  store float %1, ptr addrspace(271) %18, align 8, !dbg !4537
  br label %19, !dbg !4538

19:                                               ; preds = %9, %4, %2, %16
  %20 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !4518
  ret i32 %20, !dbg !4539
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetTexture(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #5 !dbg !4540 {
    #dbg_value(ptr %0, !4544, !DIExpression(), !4549)
    #dbg_value(ptr %1, !4545, !DIExpression(), !4549)
    #dbg_value(i32 %2, !4546, !DIExpression(), !4549)
    #dbg_value(i32 %3, !4547, !DIExpression(), !4549)
  %5 = icmp eq ptr %0, null, !dbg !4550
  br i1 %5, label %27, label %6, !dbg !4552

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4553
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !4553
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !4555
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4556
  br i1 %10, label %11, label %27, !dbg !4557

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4558
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !4559
    #dbg_value(ptr addrspace(271) %13, !4548, !DIExpression(), !4549)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 472, !dbg !4560
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !4560
  %16 = and i32 %15, 1, !dbg !4562
  %17 = icmp eq i32 %16, 0, !dbg !4563
  br i1 %17, label %27, label %18, !dbg !4564

18:                                               ; preds = %11
  %19 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !4565
    #dbg_value(ptr %19, !576, !DIExpression(), !4566)
    #dbg_value(ptr %1, !577, !DIExpression(), !4566)
    #dbg_value(i32 %2, !578, !DIExpression(), !4566)
    #dbg_value(i32 %3, !579, !DIExpression(), !4566)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 552, !dbg !4568
  %21 = sext i32 %2 to i64, !dbg !4569
  %22 = getelementptr inbounds %struct.EftUPtclTex, ptr %1, i64 %21, !dbg !4569
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %20, ptr noundef nonnull readonly align 8 dereferenceable(16) %22, i64 16, i1 false), !dbg !4570
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 568, !dbg !4571
  %24 = sext i32 %3 to i64, !dbg !4572
  %25 = getelementptr inbounds %struct.EftUPtclTex, ptr %1, i64 %24, !dbg !4572
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %23, ptr noundef nonnull readonly align 8 dereferenceable(16) %25, i64 16, i1 false), !dbg !4573
  %26 = getelementptr inbounds nuw i8, ptr %19, i64 36, !dbg !4574
  store i32 %3, ptr %26, align 4, !dbg !4575
  br label %27, !dbg !4576

27:                                               ; preds = %11, %6, %4, %18
  %28 = phi i32 [ 0, %6 ], [ 0, %4 ], [ 1, %18 ], [ 0, %11 ], !dbg !4549
  ret i32 %28, !dbg !4577
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetFront(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !4578 {
    #dbg_value(ptr %0, !4580, !DIExpression(), !4582)
  %2 = icmp eq ptr %0, null, !dbg !4583
  br i1 %2, label %17, label %3, !dbg !4585

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4586
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4586
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4588
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4589
  br i1 %7, label %8, label %17, !dbg !4590

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4591
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4592
    #dbg_value(ptr addrspace(271) %10, !4581, !DIExpression(), !4582)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 472, !dbg !4593
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !4593
  %13 = and i32 %12, 1, !dbg !4595
  %14 = icmp eq i32 %13, 0, !dbg !4596
  br i1 %14, label %17, label %15, !dbg !4597

15:                                               ; preds = %8
  %16 = or i32 %12, 16, !dbg !4598
  store i32 %16, ptr addrspace(271) %11, align 8, !dbg !4599
  br label %17, !dbg !4600

17:                                               ; preds = %8, %3, %1, %15
  %18 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 1, %15 ], [ 0, %8 ], !dbg !4582
  ret i32 %18, !dbg !4601
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetFlag40(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !4602 {
    #dbg_value(ptr %0, !4606, !DIExpression(), !4609)
    #dbg_value(i32 %1, !4607, !DIExpression(), !4609)
  %3 = icmp eq ptr %0, null, !dbg !4610
  br i1 %3, label %21, label %4, !dbg !4612

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4613
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4613
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4615
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4616
  br i1 %8, label %9, label %21, !dbg !4617

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4618
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4619
    #dbg_value(ptr addrspace(271) %11, !4608, !DIExpression(), !4609)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4620
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4620
  %14 = and i32 %13, 1, !dbg !4622
  %15 = icmp eq i32 %14, 0, !dbg !4623
  br i1 %15, label %21, label %16, !dbg !4624

16:                                               ; preds = %9
  %17 = icmp eq i32 %1, 0, !dbg !4625
  %18 = and i32 %13, -65, !dbg !4627
  %19 = select i1 %17, i32 0, i32 64, !dbg !4627
  %20 = or disjoint i32 %18, %19, !dbg !4627
  store i32 %20, ptr addrspace(271) %12, align 8, !dbg !4628
  br label %21, !dbg !4629

21:                                               ; preds = %9, %4, %2, %16
  %22 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !4609
  ret i32 %22, !dbg !4630
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetFlag80(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !4631 {
    #dbg_value(ptr %0, !4633, !DIExpression(), !4636)
    #dbg_value(i32 %1, !4634, !DIExpression(), !4636)
  %3 = icmp eq ptr %0, null, !dbg !4637
  br i1 %3, label %21, label %4, !dbg !4639

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4640
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4640
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4642
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4643
  br i1 %8, label %9, label %21, !dbg !4644

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4645
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4646
    #dbg_value(ptr addrspace(271) %11, !4635, !DIExpression(), !4636)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4647
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4647
  %14 = and i32 %13, 1, !dbg !4649
  %15 = icmp eq i32 %14, 0, !dbg !4650
  br i1 %15, label %21, label %16, !dbg !4651

16:                                               ; preds = %9
  %17 = icmp eq i32 %1, 0, !dbg !4652
  %18 = and i32 %13, -129, !dbg !4654
  %19 = select i1 %17, i32 0, i32 128, !dbg !4654
  %20 = or disjoint i32 %18, %19, !dbg !4654
  store i32 %20, ptr addrspace(271) %12, align 8, !dbg !4655
  br label %21, !dbg !4656

21:                                               ; preds = %9, %4, %2, %16
  %22 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !4636
  ret i32 %22, !dbg !4657
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftPtcl_SetType(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !4658 {
    #dbg_value(ptr %0, !4660, !DIExpression(), !4663)
    #dbg_value(i32 %1, !4661, !DIExpression(), !4663)
  %3 = icmp eq ptr %0, null, !dbg !4664
  br i1 %3, label %19, label %4, !dbg !4666

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4667
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4667
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4669
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftPtcl_Update to ptr addrspace(271)), !dbg !4670
  br i1 %8, label %9, label %19, !dbg !4671

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4672
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4673
    #dbg_value(ptr addrspace(271) %11, !4662, !DIExpression(), !4663)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 472, !dbg !4674
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !4674
  %14 = and i32 %13, 1, !dbg !4676
  %15 = icmp eq i32 %14, 0, !dbg !4677
  br i1 %15, label %19, label %16, !dbg !4678

16:                                               ; preds = %9
  %17 = trunc i32 %1 to i8, !dbg !4679
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 478, !dbg !4680
  store i8 %17, ptr addrspace(271) %18, align 2, !dbg !4681
  br label %19, !dbg !4682

19:                                               ; preds = %9, %4, %2, %16
  %20 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !4663
  ret i32 %20, !dbg !4683
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #9

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!306, !307, !308, !309, !310, !311, !312}
!llvm.ident = !{!313}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_u_b.c", directory: "/src")
!2 = !{!3, !6, !16, !17, !25, !97, !210, !214, !215, !216, !219, !222, !225, !272, !273, !274, !275, !288, !292, !296, !300, !303, !115}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !8, line: 13, baseType: !9)
!8 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !8, line: 8, size: 128, elements: !10)
!10 = !{!11, !13, !14, !15}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !9, file: !8, line: 9, baseType: !12, size: 32)
!12 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !9, file: !8, line: 10, baseType: !12, size: 32, offset: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !9, file: !8, line: 11, baseType: !12, size: 32, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !9, file: !8, line: 12, baseType: !12, size: 32, offset: 96)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !12)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !8, line: 27, baseType: !19)
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !8, line: 25, size: 512, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !19, file: !8, line: 26, baseType: !22, size: 512)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 512, elements: !23)
!23 = !{!24, !24}
!24 = !DISubrange(count: 4)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPtclMgr", file: !28, line: 269, baseType: !29)
!28 = !DIFile(filename: "include/battle/eft_v.h", directory: "/src")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPtclMgr", file: !28, line: 263, size: 640, elements: !30)
!30 = !{!31, !50, !94, !95, !96}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "identity", scope: !29, file: !28, line: 264, baseType: !32, size: 512)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVMtx", file: !28, line: 51, baseType: !33)
!33 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVMtx", file: !28, line: 49, size: 512, elements: !34)
!34 = !{!35}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !33, file: !28, line: 50, baseType: !36, size: 512, align: 128)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 512, align: 128, elements: !49)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVVec", file: !28, line: 35, baseType: !38)
!38 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftVVec", file: !28, line: 27, size: 128, align: 128, elements: !39)
!39 = !{!40, !47}
!40 = !DIDerivedType(tag: DW_TAG_member, scope: !38, file: !28, line: 28, baseType: !41, size: 128)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !38, file: !28, line: 28, size: 128, elements: !42)
!42 = !{!43, !44, !45, !46}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !41, file: !28, line: 29, baseType: !16, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !41, file: !28, line: 30, baseType: !16, size: 32, offset: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !41, file: !28, line: 31, baseType: !16, size: 32, offset: 64)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !41, file: !28, line: 32, baseType: !16, size: 32, offset: 96)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !38, file: !28, line: 34, baseType: !48, size: 128)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 128, elements: !49)
!49 = !{!24}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !29, file: !28, line: 265, baseType: !51, size: 32, offset: 512)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPtcl", file: !28, line: 211, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPtcl", file: !28, line: 188, size: 2432, elements: !54)
!54 = !{!55, !56, !57, !58, !59, !60, !66, !67, !68, !69, !70, !71, !75, !78, !82, !83, !87, !88, !89, !90, !91, !93}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !53, file: !28, line: 189, baseType: !37, size: 128, align: 128)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !53, file: !28, line: 190, baseType: !37, size: 128, align: 128, offset: 128)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !53, file: !28, line: 191, baseType: !37, size: 128, align: 128, offset: 256)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !53, file: !28, line: 192, baseType: !37, size: 128, align: 128, offset: 384)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "axis", scope: !53, file: !28, line: 193, baseType: !37, size: 128, align: 128, offset: 512)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !53, file: !28, line: 194, baseType: !61, size: 128, offset: 640)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 128, elements: !64)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !63)
!63 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!64 = !{!65}
!65 = !DISubrange(count: 16)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !53, file: !28, line: 195, baseType: !16, size: 32, offset: 768)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !53, file: !28, line: 196, baseType: !16, size: 32, offset: 800)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !53, file: !28, line: 197, baseType: !16, size: 32, offset: 832)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !53, file: !28, line: 198, baseType: !16, size: 32, offset: 864)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !53, file: !28, line: 199, baseType: !37, size: 128, align: 128, offset: 896)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !53, file: !28, line: 200, baseType: !72, size: 256, offset: 1024)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 256, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 32)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !53, file: !28, line: 201, baseType: !76, size: 32, offset: 1280)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !77)
!77 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !53, file: !28, line: 202, baseType: !79, size: 416, offset: 1312)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 416, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 52)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !53, file: !28, line: 203, baseType: !16, size: 32, offset: 1728)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC", scope: !53, file: !28, line: 204, baseType: !84, size: 96, offset: 1760)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 96, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 12)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !53, file: !28, line: 205, baseType: !16, size: 32, offset: 1856)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unkEC", scope: !53, file: !28, line: 206, baseType: !84, size: 96, offset: 1888)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !53, file: !28, line: 207, baseType: !16, size: 32, offset: 1984)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unkFC", scope: !53, file: !28, line: 208, baseType: !72, size: 256, offset: 2016)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !53, file: !28, line: 209, baseType: !92, size: 32, offset: 2272)
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk120", scope: !53, file: !28, line: 210, baseType: !61, size: 128, offset: 2304)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !29, file: !28, line: 266, baseType: !76, size: 32, offset: 544)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !29, file: !28, line: 267, baseType: !76, size: 32, offset: 576)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !29, file: !28, line: 268, baseType: !76, size: 32, offset: 608)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 32)
!98 = !DISubroutineType(types: !99)
!99 = !{null, !100, !100, !76}
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 64)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPtclWork", file: !28, line: 260, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPtclWork", file: !28, line: 228, size: 4736, elements: !103)
!103 = !{!104, !158, !179, !180, !181, !182, !183, !184, !185, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !102, file: !28, line: 229, baseType: !105, size: 512)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPtclArg", file: !28, line: 173, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPtclArg", file: !28, line: 162, size: 512, elements: !107)
!107 = !{!108, !109, !110, !111, !112, !113, !114, !116, !156, !157}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !106, file: !28, line: 163, baseType: !37, size: 128, align: 128)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !106, file: !28, line: 164, baseType: !37, size: 128, align: 128, offset: 128)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !106, file: !28, line: 165, baseType: !76, size: 32, offset: 256)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !106, file: !28, line: 166, baseType: !76, size: 32, offset: 288)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !106, file: !28, line: 167, baseType: !16, size: 32, offset: 320)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !106, file: !28, line: 168, baseType: !16, size: 32, offset: 352)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !106, file: !28, line: 169, baseType: !115, size: 32, offset: 384)
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !106, file: !28, line: 170, baseType: !117, size: 32, offset: 416)
!117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPtclDef", file: !28, line: 159, baseType: !119)
!119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPtclDef", file: !28, line: 137, size: 5504, elements: !120)
!120 = !{!121, !122, !123, !124, !125, !126, !130, !131, !135, !136, !137, !138, !139, !140, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155}
!121 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !119, file: !28, line: 138, baseType: !76, size: 32)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !119, file: !28, line: 140, baseType: !62, size: 8, offset: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !119, file: !28, line: 141, baseType: !62, size: 8, offset: 40)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "flip", scope: !119, file: !28, line: 142, baseType: !62, size: 8, offset: 48)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "centred", scope: !119, file: !28, line: 143, baseType: !62, size: 8, offset: 56)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !119, file: !28, line: 144, baseType: !127, size: 16, offset: 64)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 16, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 2)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !119, file: !28, line: 145, baseType: !62, size: 8, offset: 80)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unkB", scope: !119, file: !28, line: 146, baseType: !132, size: 24, offset: 88)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 24, elements: !133)
!133 = !{!134}
!134 = !DISubrange(count: 3)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "cols", scope: !119, file: !28, line: 147, baseType: !62, size: 8, offset: 112)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !119, file: !28, line: 148, baseType: !62, size: 8, offset: 120)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "animTime", scope: !119, file: !28, line: 149, baseType: !16, size: 32, offset: 128)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !119, file: !28, line: 150, baseType: !16, size: 32, offset: 160)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "keySplit", scope: !119, file: !28, line: 151, baseType: !16, size: 32, offset: 192)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !119, file: !28, line: 152, baseType: !141, size: 4896, offset: 224)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 4896, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 612)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "angX", scope: !119, file: !28, line: 153, baseType: !16, size: 32, offset: 5120)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "angXRange", scope: !119, file: !28, line: 153, baseType: !16, size: 32, offset: 5152)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "spinX", scope: !119, file: !28, line: 154, baseType: !16, size: 32, offset: 5184)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "spinXRange", scope: !119, file: !28, line: 154, baseType: !16, size: 32, offset: 5216)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "angY", scope: !119, file: !28, line: 155, baseType: !16, size: 32, offset: 5248)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "angYRange", scope: !119, file: !28, line: 155, baseType: !16, size: 32, offset: 5280)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "spinY", scope: !119, file: !28, line: 156, baseType: !16, size: 32, offset: 5312)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "spinYRange", scope: !119, file: !28, line: 156, baseType: !16, size: 32, offset: 5344)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "angZ", scope: !119, file: !28, line: 157, baseType: !16, size: 32, offset: 5376)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "angZRange", scope: !119, file: !28, line: 157, baseType: !16, size: 32, offset: 5408)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "spinZ", scope: !119, file: !28, line: 158, baseType: !16, size: 32, offset: 5440)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "spinZRange", scope: !119, file: !28, line: 158, baseType: !16, size: 32, offset: 5472)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !106, file: !28, line: 171, baseType: !115, size: 32, offset: 448)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "pad3C", scope: !106, file: !28, line: 172, baseType: !76, size: 32, offset: 480)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !102, file: !28, line: 230, baseType: !159, size: 2432, offset: 512)
!159 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPtclCur", file: !28, line: 185, baseType: !160)
!160 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPtclCur", file: !28, line: 176, size: 2432, elements: !161)
!161 = !{!162, !166, !167, !168, !169, !173, !174, !175}
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !160, file: !28, line: 177, baseType: !163, size: 736)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 736, elements: !164)
!164 = !{!165}
!165 = !DISubrange(count: 92)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !160, file: !28, line: 178, baseType: !16, size: 32, offset: 736)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "countRange", scope: !160, file: !28, line: 179, baseType: !16, size: 32, offset: 768)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !160, file: !28, line: 180, baseType: !16, size: 32, offset: 800)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unk68", scope: !160, file: !28, line: 181, baseType: !170, size: 1152, offset: 832)
!170 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 1152, elements: !171)
!171 = !{!172}
!172 = !DISubrange(count: 144)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !160, file: !28, line: 182, baseType: !16, size: 32, offset: 1984)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "rollRange", scope: !160, file: !28, line: 183, baseType: !16, size: 32, offset: 2016)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !160, file: !28, line: 184, baseType: !176, size: 384, offset: 2048)
!176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 384, elements: !177)
!177 = !{!178}
!178 = !DISubrange(count: 48)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !102, file: !28, line: 231, baseType: !32, size: 512, offset: 2944)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "ang", scope: !102, file: !28, line: 232, baseType: !37, size: 128, align: 128, offset: 3456)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !102, file: !28, line: 233, baseType: !37, size: 128, align: 128, offset: 3584)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !102, file: !28, line: 234, baseType: !51, size: 32, offset: 3712)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !102, file: !28, line: 235, baseType: !51, size: 32, offset: 3744)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !102, file: !28, line: 236, baseType: !76, size: 32, offset: 3776)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !102, file: !28, line: 237, baseType: !186, size: 16, offset: 3808)
!186 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !187)
!187 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !102, file: !28, line: 238, baseType: !62, size: 8, offset: 3824)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk1DF", scope: !102, file: !28, line: 239, baseType: !62, size: 8, offset: 3832)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !102, file: !28, line: 240, baseType: !76, size: 32, offset: 3840)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "du", scope: !102, file: !28, line: 241, baseType: !16, size: 32, offset: 3872)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "dv", scope: !102, file: !28, line: 242, baseType: !16, size: 32, offset: 3904)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unk1EC", scope: !102, file: !28, line: 243, baseType: !16, size: 32, offset: 3936)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "animFrames", scope: !102, file: !28, line: 244, baseType: !16, size: 32, offset: 3968)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !102, file: !28, line: 245, baseType: !16, size: 32, offset: 4000)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "emitTimer", scope: !102, file: !28, line: 246, baseType: !16, size: 32, offset: 4032)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "startDelay", scope: !102, file: !28, line: 247, baseType: !16, size: 32, offset: 4064)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "stopDelay", scope: !102, file: !28, line: 248, baseType: !16, size: 32, offset: 4096)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "linger", scope: !102, file: !28, line: 249, baseType: !16, size: 32, offset: 4128)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "lingerInit", scope: !102, file: !28, line: 250, baseType: !16, size: 32, offset: 4160)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !102, file: !28, line: 251, baseType: !16, size: 32, offset: 4192)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "keyDur", scope: !102, file: !28, line: 252, baseType: !16, size: 32, offset: 4224)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "keySplit", scope: !102, file: !28, line: 253, baseType: !16, size: 32, offset: 4256)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unk218", scope: !102, file: !28, line: 254, baseType: !16, size: 32, offset: 4288)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !102, file: !28, line: 255, baseType: !16, size: 32, offset: 4320)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !102, file: !28, line: 256, baseType: !16, size: 32, offset: 4352)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !102, file: !28, line: 257, baseType: !16, size: 32, offset: 4384)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "unk228", scope: !102, file: !28, line: 258, baseType: !72, size: 256, offset: 4416)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !102, file: !28, line: 259, baseType: !3, size: 64, offset: 4672)
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !211, size: 32)
!211 = !DISubroutineType(types: !212)
!212 = !{null, !213, !213}
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !217, size: 32)
!217 = !DISubroutineType(types: !218)
!218 = !{null, !213, !16, !16, !16, !16}
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 32)
!220 = !DISubroutineType(types: !221)
!221 = !{null, !213, !213, !213}
!222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 32)
!223 = !DISubroutineType(types: !224)
!224 = !{null, !213, !213, !16}
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 32)
!226 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVStripPkt", file: !28, line: 124, baseType: !227)
!227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVStripPkt", file: !28, line: 103, size: 1152, elements: !228)
!228 = !{!229, !232, !234, !235, !236, !237, !238, !239, !240, !249, !255, !263, !264, !265, !266, !267, !268, !269, !270, !271}
!229 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !227, file: !28, line: 104, baseType: !230, size: 32)
!230 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !231)
!231 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !227, file: !28, line: 105, baseType: !233, size: 32, offset: 32)
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !227, size: 32)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !227, file: !28, line: 106, baseType: !230, size: 32, offset: 64)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !227, file: !28, line: 107, baseType: !230, size: 32, offset: 96)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !227, file: !28, line: 108, baseType: !3, size: 64, offset: 128)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !227, file: !28, line: 109, baseType: !3, size: 64, offset: 192)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !227, file: !28, line: 110, baseType: !3, size: 64, offset: 256)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !227, file: !28, line: 111, baseType: !3, size: 64, offset: 320)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq0", scope: !227, file: !28, line: 112, baseType: !241, size: 64, offset: 384)
!241 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVRgbaq", file: !28, line: 95, baseType: !242)
!242 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVRgbaq", file: !28, line: 92, size: 64, elements: !243)
!243 = !{!244, !245, !246, !247, !248}
!244 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !242, file: !28, line: 93, baseType: !62, size: 8)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !242, file: !28, line: 93, baseType: !62, size: 8, offset: 8)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !242, file: !28, line: 93, baseType: !62, size: 8, offset: 16)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !242, file: !28, line: 93, baseType: !62, size: 8, offset: 24)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !242, file: !28, line: 94, baseType: !16, size: 32, offset: 32)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "st0", scope: !227, file: !28, line: 113, baseType: !250, size: 64, offset: 448)
!250 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVSt", file: !28, line: 99, baseType: !251)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVSt", file: !28, line: 97, size: 64, elements: !252)
!252 = !{!253, !254}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !251, file: !28, line: 98, baseType: !16, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !251, file: !28, line: 98, baseType: !16, size: 32, offset: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !227, file: !28, line: 114, baseType: !256, size: 64, offset: 512)
!256 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVXyzf", file: !28, line: 90, baseType: !257)
!257 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVXyzf", file: !28, line: 85, size: 64, elements: !258)
!258 = !{!259, !260, !261, !262}
!259 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !257, file: !28, line: 86, baseType: !3, size: 16, flags: DIFlagBitField, extraData: i64 0)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !257, file: !28, line: 87, baseType: !3, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !257, file: !28, line: 88, baseType: !3, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !257, file: !28, line: 89, baseType: !3, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq1", scope: !227, file: !28, line: 115, baseType: !241, size: 64, offset: 576)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "st1", scope: !227, file: !28, line: 116, baseType: !250, size: 64, offset: 640)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !227, file: !28, line: 117, baseType: !256, size: 64, offset: 704)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq2", scope: !227, file: !28, line: 118, baseType: !241, size: 64, offset: 768)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "st2", scope: !227, file: !28, line: 119, baseType: !250, size: 64, offset: 832)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2", scope: !227, file: !28, line: 120, baseType: !256, size: 64, offset: 896)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq3", scope: !227, file: !28, line: 121, baseType: !241, size: 64, offset: 960)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "st3", scope: !227, file: !28, line: 122, baseType: !250, size: 64, offset: 1024)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "xyz3", scope: !227, file: !28, line: 123, baseType: !256, size: 64, offset: 1088)
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !230, size: 32)
!273 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!274 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 32)
!276 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !277, line: 24, baseType: !278)
!277 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!278 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !277, line: 19, size: 128, elements: !279)
!279 = !{!280, !283, !284, !286}
!280 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !278, file: !277, line: 20, baseType: !281, size: 16)
!281 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !282)
!282 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !278, file: !277, line: 21, baseType: !281, size: 16, offset: 16)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !278, file: !277, line: 22, baseType: !285, size: 32, offset: 32)
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !278, size: 32)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !278, file: !277, line: 23, baseType: !287, size: 64, offset: 64)
!287 = !DICompositeType(tag: DW_TAG_array_type, baseType: !230, size: 64, elements: !128)
!288 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !289, size: 32)
!289 = !DISubroutineType(types: !290)
!290 = !{null, !291, !100, !76}
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 64)
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !293, size: 32)
!293 = !DISubroutineType(types: !294)
!294 = !{null, !295, !295, !16}
!295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !297, size: 32)
!297 = !DISubroutineType(types: !298)
!298 = !{null, !100, !299, !76, !76}
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !301, size: 32)
!301 = !DISubroutineType(types: !302)
!302 = !{null, !100}
!303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !304, size: 32)
!304 = !DISubroutineType(types: !305)
!305 = !{null, !100, !100}
!306 = !{i32 7, !"Dwarf Version", i32 4}
!307 = !{i32 2, !"Debug Info Version", i32 3}
!308 = !{i32 1, !"wchar_size", i32 2}
!309 = !{i32 8, !"PIC Level", i32 2}
!310 = !{i32 7, !"uwtable", i32 2}
!311 = !{i32 1, !"MaxTLSAlign", i32 65536}
!312 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!313 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!314 = distinct !DISubprogram(name: "EftPtcl_PickTexture", scope: !315, file: !315, line: 41, type: !316, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !575, keyInstructions: true)
!315 = !DIFile(filename: "src/battle/eft_u_b.c", directory: "/src")
!316 = !DISubroutineType(types: !317)
!317 = !{null, !318, !574, !76, !76}
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !319, size: 64)
!319 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUPtclWork", file: !320, line: 399, baseType: !321)
!320 = !DIFile(filename: "include/battle/eft_u.h", directory: "/src")
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUPtclWork", file: !320, line: 366, size: 4736, elements: !322)
!322 = !{!323, !440, !492, !498, !499, !500, !548, !549, !550, !551, !552, !553, !554, !555, !556, !557, !558, !559, !560, !561, !562, !563, !564, !565, !566, !567, !568, !569, !570, !571, !572, !573}
!323 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !321, file: !320, line: 367, baseType: !324, size: 512)
!324 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUPtclArg", file: !320, line: 255, baseType: !325)
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUPtclArg", file: !320, line: 244, size: 512, elements: !326)
!326 = !{!327, !339, !340, !341, !342, !343, !344, !358, !423, !439}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !325, file: !320, line: 245, baseType: !328, size: 128, align: 128)
!328 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUVec", file: !320, line: 32, baseType: !329)
!329 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftUVec", file: !320, line: 24, size: 128, align: 128, elements: !330)
!330 = !{!331, !338}
!331 = !DIDerivedType(tag: DW_TAG_member, scope: !329, file: !320, line: 25, baseType: !332, size: 128)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !329, file: !320, line: 25, size: 128, elements: !333)
!333 = !{!334, !335, !336, !337}
!334 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !332, file: !320, line: 26, baseType: !16, size: 32)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !332, file: !320, line: 27, baseType: !16, size: 32, offset: 32)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !332, file: !320, line: 28, baseType: !16, size: 32, offset: 64)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !332, file: !320, line: 29, baseType: !16, size: 32, offset: 96)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !329, file: !320, line: 31, baseType: !48, size: 128)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !325, file: !320, line: 246, baseType: !328, size: 128, align: 128, offset: 128)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !325, file: !320, line: 247, baseType: !76, size: 32, offset: 256)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "texIdx", scope: !325, file: !320, line: 248, baseType: !76, size: 32, offset: 288)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !325, file: !320, line: 249, baseType: !16, size: 32, offset: 320)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !325, file: !320, line: 250, baseType: !16, size: 32, offset: 352)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !325, file: !320, line: 251, baseType: !345, size: 32, offset: 384)
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !346, size: 32)
!346 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUPtclRes", file: !320, line: 241, baseType: !347)
!347 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUPtclRes", file: !320, line: 237, size: 2112, elements: !348)
!348 = !{!349, !356, !357}
!349 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !347, file: !320, line: 238, baseType: !350, size: 2048)
!350 = !DICompositeType(tag: DW_TAG_array_type, baseType: !351, size: 2048, elements: !64)
!351 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUPtclTex", file: !320, line: 235, baseType: !352)
!352 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUPtclTex", file: !320, line: 232, size: 128, elements: !353)
!353 = !{!354, !355}
!354 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !352, file: !320, line: 233, baseType: !3, size: 64)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !352, file: !320, line: 234, baseType: !3, size: 64, offset: 64)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !347, file: !320, line: 239, baseType: !76, size: 32, offset: 2048)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "uploaded", scope: !347, file: !320, line: 240, baseType: !230, size: 32, offset: 2080)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !325, file: !320, line: 252, baseType: !359, size: 32, offset: 416)
!359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !360, size: 32)
!360 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUPtclDef", file: !320, line: 229, baseType: !361)
!361 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUPtclDef", file: !320, line: 172, size: 5504, elements: !362)
!362 = !{!363, !364, !365, !366, !367, !368, !369, !370, !371, !372, !373, !374, !375, !376, !377, !379, !380, !382, !383, !384, !385, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397, !398, !399, !400, !401, !402, !403, !404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415, !416, !417, !418, !419, !420, !421}
!363 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !361, file: !320, line: 173, baseType: !76, size: 32)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "reverse", scope: !361, file: !320, line: 175, baseType: !62, size: 8, offset: 32)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !361, file: !320, line: 176, baseType: !62, size: 8, offset: 40)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "flip", scope: !361, file: !320, line: 177, baseType: !62, size: 8, offset: 48)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "centred", scope: !361, file: !320, line: 178, baseType: !62, size: 8, offset: 56)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "originKind", scope: !361, file: !320, line: 179, baseType: !62, size: 8, offset: 64)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "accelKind", scope: !361, file: !320, line: 180, baseType: !62, size: 8, offset: 72)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !361, file: !320, line: 181, baseType: !62, size: 8, offset: 80)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "unkB", scope: !361, file: !320, line: 182, baseType: !132, size: 24, offset: 88)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "cols", scope: !361, file: !320, line: 183, baseType: !62, size: 8, offset: 112)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !361, file: !320, line: 184, baseType: !62, size: 8, offset: 120)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "animTime", scope: !361, file: !320, line: 185, baseType: !16, size: 32, offset: 128)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !361, file: !320, line: 186, baseType: !16, size: 32, offset: 160)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "keySplit", scope: !361, file: !320, line: 187, baseType: !16, size: 32, offset: 192)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !361, file: !320, line: 188, baseType: !378, size: 48, offset: 224)
!378 = !DICompositeType(tag: DW_TAG_array_type, baseType: !186, size: 48, elements: !133)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "countRange", scope: !361, file: !320, line: 189, baseType: !378, size: 48, offset: 272)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !361, file: !320, line: 190, baseType: !381, size: 96, offset: 320)
!381 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 96, elements: !133)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !361, file: !320, line: 191, baseType: !381, size: 96, offset: 416)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !361, file: !320, line: 192, baseType: !381, size: 96, offset: 512)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "split", scope: !361, file: !320, line: 193, baseType: !381, size: 96, offset: 608)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !361, file: !320, line: 194, baseType: !386, size: 288, offset: 704)
!386 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 288, elements: !387)
!387 = !{!134, !134}
!388 = !DIDerivedType(tag: DW_TAG_member, name: "speedRange", scope: !361, file: !320, line: 195, baseType: !386, size: 288, offset: 992)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !361, file: !320, line: 196, baseType: !386, size: 288, offset: 1280)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "widthRange", scope: !361, file: !320, line: 197, baseType: !386, size: 288, offset: 1568)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !361, file: !320, line: 198, baseType: !386, size: 288, offset: 1856)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "heightRange", scope: !361, file: !320, line: 199, baseType: !386, size: 288, offset: 2144)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "widthPulseLo", scope: !361, file: !320, line: 200, baseType: !381, size: 96, offset: 2432)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "widthPulseHi", scope: !361, file: !320, line: 201, baseType: !381, size: 96, offset: 2528)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "widthPulseTime", scope: !361, file: !320, line: 202, baseType: !381, size: 96, offset: 2624)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "heightPulseLo", scope: !361, file: !320, line: 203, baseType: !381, size: 96, offset: 2720)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "heightPulseHi", scope: !361, file: !320, line: 204, baseType: !381, size: 96, offset: 2816)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "heightPulseTime", scope: !361, file: !320, line: 205, baseType: !381, size: 96, offset: 2912)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "drift", scope: !361, file: !320, line: 206, baseType: !381, size: 96, offset: 3008)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "gravity", scope: !361, file: !320, line: 207, baseType: !381, size: 96, offset: 3104)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !361, file: !320, line: 208, baseType: !381, size: 96, offset: 3200)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "radiusRange", scope: !361, file: !320, line: 209, baseType: !381, size: 96, offset: 3296)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "ring", scope: !361, file: !320, line: 210, baseType: !381, size: 96, offset: 3392)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "ringRange", scope: !361, file: !320, line: 211, baseType: !381, size: 96, offset: 3488)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "along", scope: !361, file: !320, line: 212, baseType: !381, size: 96, offset: 3584)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "coneA", scope: !361, file: !320, line: 213, baseType: !381, size: 96, offset: 3680)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "coneB", scope: !361, file: !320, line: 214, baseType: !381, size: 96, offset: 3776)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !361, file: !320, line: 215, baseType: !381, size: 96, offset: 3872)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "rollRange", scope: !361, file: !320, line: 216, baseType: !381, size: 96, offset: 3968)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "startDist", scope: !361, file: !320, line: 217, baseType: !381, size: 96, offset: 4064)
!411 = !DIDerivedType(tag: DW_TAG_member, name: "startDistRange", scope: !361, file: !320, line: 218, baseType: !381, size: 96, offset: 4160)
!412 = !DIDerivedType(tag: DW_TAG_member, name: "flatten", scope: !361, file: !320, line: 219, baseType: !381, size: 96, offset: 4256)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !361, file: !320, line: 220, baseType: !381, size: 96, offset: 4352)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !361, file: !320, line: 221, baseType: !381, size: 96, offset: 4448)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !361, file: !320, line: 222, baseType: !381, size: 96, offset: 4544)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "rotRange", scope: !361, file: !320, line: 223, baseType: !381, size: 96, offset: 4640)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !361, file: !320, line: 224, baseType: !381, size: 96, offset: 4736)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "spinRange", scope: !361, file: !320, line: 225, baseType: !381, size: 96, offset: 4832)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "spin2", scope: !361, file: !320, line: 226, baseType: !381, size: 96, offset: 4928)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "spin2Range", scope: !361, file: !320, line: 227, baseType: !381, size: 96, offset: 5024)
!421 = !DIDerivedType(tag: DW_TAG_member, name: "unk280", scope: !361, file: !320, line: 228, baseType: !422, size: 384, offset: 5120)
!422 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 384, elements: !85)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !325, file: !320, line: 253, baseType: !424, size: 32, offset: 448)
!424 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !425, size: 32)
!425 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUPtclDef2", file: !320, line: 169, baseType: !426)
!426 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUPtclDef2", file: !320, line: 160, size: 2208, elements: !427)
!427 = !{!428, !430, !431, !432, !433, !436, !437, !438}
!428 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !426, file: !320, line: 161, baseType: !429, size: 384)
!429 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 384, elements: !133)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "colorRange", scope: !426, file: !320, line: 162, baseType: !429, size: 384, offset: 384)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "colorEnd", scope: !426, file: !320, line: 163, baseType: !429, size: 384, offset: 768)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "colorEndRange", scope: !426, file: !320, line: 164, baseType: !429, size: 384, offset: 1152)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "pulseR", scope: !426, file: !320, line: 165, baseType: !434, size: 192, offset: 1536)
!434 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 192, elements: !435)
!435 = !{!134, !129}
!436 = !DIDerivedType(tag: DW_TAG_member, name: "pulseG", scope: !426, file: !320, line: 166, baseType: !434, size: 192, offset: 1728)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "pulseB", scope: !426, file: !320, line: 167, baseType: !434, size: 192, offset: 1920)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !426, file: !320, line: 168, baseType: !381, size: 96, offset: 2112)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "pad3C", scope: !325, file: !320, line: 254, baseType: !76, size: 32, offset: 480)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !321, file: !320, line: 368, baseType: !441, size: 2432, offset: 512)
!441 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUPtclCur", file: !320, line: 307, baseType: !442)
!442 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUPtclCur", file: !320, line: 258, size: 2432, elements: !443)
!443 = !{!444, !445, !446, !447, !448, !449, !450, !451, !452, !453, !454, !455, !456, !457, !458, !459, !460, !461, !462, !463, !464, !465, !466, !467, !468, !469, !470, !471, !472, !473, !474, !475, !476, !477, !478, !479, !480, !481, !482, !483, !484, !485, !486, !487, !488, !489, !490, !491}
!444 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !442, file: !320, line: 259, baseType: !328, size: 128, align: 128)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "colorRange", scope: !442, file: !320, line: 260, baseType: !328, size: 128, align: 128, offset: 128)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "colorEnd", scope: !442, file: !320, line: 261, baseType: !328, size: 128, align: 128, offset: 256)
!447 = !DIDerivedType(tag: DW_TAG_member, name: "colorEndRange", scope: !442, file: !320, line: 262, baseType: !328, size: 128, align: 128, offset: 384)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "pulseLo", scope: !442, file: !320, line: 263, baseType: !381, size: 96, offset: 512)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "pulseRange", scope: !442, file: !320, line: 264, baseType: !381, size: 96, offset: 608)
!450 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !442, file: !320, line: 265, baseType: !16, size: 32, offset: 704)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !442, file: !320, line: 266, baseType: !16, size: 32, offset: 736)
!452 = !DIDerivedType(tag: DW_TAG_member, name: "countRange", scope: !442, file: !320, line: 267, baseType: !16, size: 32, offset: 768)
!453 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !442, file: !320, line: 268, baseType: !16, size: 32, offset: 800)
!454 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !442, file: !320, line: 269, baseType: !16, size: 32, offset: 832)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !442, file: !320, line: 270, baseType: !16, size: 32, offset: 864)
!456 = !DIDerivedType(tag: DW_TAG_member, name: "split", scope: !442, file: !320, line: 271, baseType: !16, size: 32, offset: 896)
!457 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !442, file: !320, line: 272, baseType: !381, size: 96, offset: 928)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "speedRange", scope: !442, file: !320, line: 273, baseType: !381, size: 96, offset: 1024)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !442, file: !320, line: 274, baseType: !381, size: 96, offset: 1120)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "widthRange", scope: !442, file: !320, line: 275, baseType: !381, size: 96, offset: 1216)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !442, file: !320, line: 276, baseType: !381, size: 96, offset: 1312)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "heightRange", scope: !442, file: !320, line: 277, baseType: !381, size: 96, offset: 1408)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "widthPulseLo", scope: !442, file: !320, line: 278, baseType: !16, size: 32, offset: 1504)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "widthPulseRange", scope: !442, file: !320, line: 279, baseType: !16, size: 32, offset: 1536)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "widthPulseTime", scope: !442, file: !320, line: 280, baseType: !16, size: 32, offset: 1568)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "heightPulseLo", scope: !442, file: !320, line: 281, baseType: !16, size: 32, offset: 1600)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "heightPulseRange", scope: !442, file: !320, line: 282, baseType: !16, size: 32, offset: 1632)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "heightPulseTime", scope: !442, file: !320, line: 283, baseType: !16, size: 32, offset: 1664)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "drift", scope: !442, file: !320, line: 284, baseType: !16, size: 32, offset: 1696)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "gravity", scope: !442, file: !320, line: 285, baseType: !16, size: 32, offset: 1728)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !442, file: !320, line: 286, baseType: !16, size: 32, offset: 1760)
!472 = !DIDerivedType(tag: DW_TAG_member, name: "radiusRange", scope: !442, file: !320, line: 287, baseType: !16, size: 32, offset: 1792)
!473 = !DIDerivedType(tag: DW_TAG_member, name: "ring", scope: !442, file: !320, line: 288, baseType: !16, size: 32, offset: 1824)
!474 = !DIDerivedType(tag: DW_TAG_member, name: "ringRange", scope: !442, file: !320, line: 289, baseType: !16, size: 32, offset: 1856)
!475 = !DIDerivedType(tag: DW_TAG_member, name: "along", scope: !442, file: !320, line: 290, baseType: !16, size: 32, offset: 1888)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "coneA", scope: !442, file: !320, line: 291, baseType: !16, size: 32, offset: 1920)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "coneB", scope: !442, file: !320, line: 292, baseType: !16, size: 32, offset: 1952)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !442, file: !320, line: 293, baseType: !16, size: 32, offset: 1984)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "rollRange", scope: !442, file: !320, line: 294, baseType: !16, size: 32, offset: 2016)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "startDist", scope: !442, file: !320, line: 295, baseType: !16, size: 32, offset: 2048)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "startDistRange", scope: !442, file: !320, line: 296, baseType: !16, size: 32, offset: 2080)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "flatten", scope: !442, file: !320, line: 297, baseType: !16, size: 32, offset: 2112)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !442, file: !320, line: 298, baseType: !16, size: 32, offset: 2144)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !442, file: !320, line: 299, baseType: !16, size: 32, offset: 2176)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !442, file: !320, line: 300, baseType: !16, size: 32, offset: 2208)
!486 = !DIDerivedType(tag: DW_TAG_member, name: "rotRange", scope: !442, file: !320, line: 301, baseType: !16, size: 32, offset: 2240)
!487 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !442, file: !320, line: 302, baseType: !16, size: 32, offset: 2272)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "spinRange", scope: !442, file: !320, line: 303, baseType: !16, size: 32, offset: 2304)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "spin2", scope: !442, file: !320, line: 304, baseType: !16, size: 32, offset: 2336)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "spin2Range", scope: !442, file: !320, line: 305, baseType: !16, size: 32, offset: 2368)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "pad12C", scope: !442, file: !320, line: 306, baseType: !16, size: 32, offset: 2400)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !321, file: !320, line: 369, baseType: !493, size: 512, align: 128, offset: 2944)
!493 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUMtx", file: !320, line: 36, baseType: !494)
!494 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUMtx", file: !320, line: 34, size: 512, align: 128, elements: !495)
!495 = !{!496}
!496 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !494, file: !320, line: 35, baseType: !497, size: 512)
!497 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 512, elements: !23)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "ang", scope: !321, file: !320, line: 370, baseType: !328, size: 128, align: 128, offset: 3456)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !321, file: !320, line: 371, baseType: !328, size: 128, align: 128, offset: 3584)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !321, file: !320, line: 372, baseType: !501, size: 32, offset: 3712)
!501 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !502, size: 32)
!502 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUPtcl", file: !320, line: 352, baseType: !503)
!503 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUPtcl", file: !320, line: 310, size: 2432, elements: !504)
!504 = !{!505, !506, !507, !508, !509, !510, !511, !512, !513, !514, !515, !516, !517, !518, !519, !520, !521, !522, !523, !524, !525, !526, !527, !528, !529, !530, !531, !532, !533, !534, !535, !536, !537, !538, !539, !540, !541, !542, !543, !545, !546}
!505 = !DIDerivedType(tag: DW_TAG_member, name: "travel", scope: !503, file: !320, line: 311, baseType: !328, size: 128, align: 128)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !503, file: !320, line: 312, baseType: !328, size: 128, align: 128, offset: 128)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "rel", scope: !503, file: !320, line: 313, baseType: !328, size: 128, align: 128, offset: 256)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !503, file: !320, line: 314, baseType: !328, size: 128, align: 128, offset: 384)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "axis", scope: !503, file: !320, line: 315, baseType: !328, size: 128, align: 128, offset: 512)
!510 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !503, file: !320, line: 316, baseType: !328, size: 128, align: 128, offset: 640)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !503, file: !320, line: 317, baseType: !16, size: 32, offset: 768)
!512 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !503, file: !320, line: 318, baseType: !16, size: 32, offset: 800)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !503, file: !320, line: 319, baseType: !16, size: 32, offset: 832)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !503, file: !320, line: 320, baseType: !16, size: 32, offset: 864)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !503, file: !320, line: 321, baseType: !328, size: 128, align: 128, offset: 896)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "colorStart", scope: !503, file: !320, line: 322, baseType: !328, size: 128, align: 128, offset: 1024)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "colorDelta", scope: !503, file: !320, line: 323, baseType: !328, size: 128, align: 128, offset: 1152)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !503, file: !320, line: 324, baseType: !76, size: 32, offset: 1280)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "animT", scope: !503, file: !320, line: 325, baseType: !16, size: 32, offset: 1312)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !503, file: !320, line: 326, baseType: !16, size: 32, offset: 1344)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !503, file: !320, line: 327, baseType: !16, size: 32, offset: 1376)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "split", scope: !503, file: !320, line: 328, baseType: !16, size: 32, offset: 1408)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutAt", scope: !503, file: !320, line: 329, baseType: !16, size: 32, offset: 1440)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInT", scope: !503, file: !320, line: 330, baseType: !16, size: 32, offset: 1472)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutT", scope: !503, file: !320, line: 331, baseType: !16, size: 32, offset: 1504)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !503, file: !320, line: 332, baseType: !16, size: 32, offset: 1536)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !503, file: !320, line: 333, baseType: !16, size: 32, offset: 1568)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !503, file: !320, line: 334, baseType: !16, size: 32, offset: 1600)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "speedKey", scope: !503, file: !320, line: 335, baseType: !381, size: 96, offset: 1632)
!530 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !503, file: !320, line: 336, baseType: !16, size: 32, offset: 1728)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "widthKey", scope: !503, file: !320, line: 337, baseType: !381, size: 96, offset: 1760)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !503, file: !320, line: 338, baseType: !16, size: 32, offset: 1856)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "heightKey", scope: !503, file: !320, line: 339, baseType: !381, size: 96, offset: 1888)
!534 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !503, file: !320, line: 340, baseType: !16, size: 32, offset: 1984)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !503, file: !320, line: 341, baseType: !16, size: 32, offset: 2016)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "widthPulseT", scope: !503, file: !320, line: 342, baseType: !16, size: 32, offset: 2048)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "widthPulseRange", scope: !503, file: !320, line: 343, baseType: !16, size: 32, offset: 2080)
!538 = !DIDerivedType(tag: DW_TAG_member, name: "widthPulseTime", scope: !503, file: !320, line: 344, baseType: !16, size: 32, offset: 2112)
!539 = !DIDerivedType(tag: DW_TAG_member, name: "heightPulseT", scope: !503, file: !320, line: 345, baseType: !16, size: 32, offset: 2144)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "heightPulseRange", scope: !503, file: !320, line: 346, baseType: !16, size: 32, offset: 2176)
!541 = !DIDerivedType(tag: DW_TAG_member, name: "heightPulseTime", scope: !503, file: !320, line: 347, baseType: !16, size: 32, offset: 2208)
!542 = !DIDerivedType(tag: DW_TAG_member, name: "colorPulseT", scope: !503, file: !320, line: 348, baseType: !16, size: 32, offset: 2240)
!543 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !503, file: !320, line: 349, baseType: !544, size: 32, offset: 2272)
!544 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !503, size: 32)
!545 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !503, file: !320, line: 350, baseType: !544, size: 32, offset: 2304)
!546 = !DIDerivedType(tag: DW_TAG_member, name: "unk124", scope: !503, file: !320, line: 351, baseType: !547, size: 96, offset: 2336)
!547 = !DICompositeType(tag: DW_TAG_array_type, baseType: !76, size: 96, elements: !133)
!548 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !321, file: !320, line: 373, baseType: !501, size: 32, offset: 3744)
!549 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !321, file: !320, line: 374, baseType: !76, size: 32, offset: 3776)
!550 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !321, file: !320, line: 375, baseType: !186, size: 16, offset: 3808)
!551 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !321, file: !320, line: 376, baseType: !62, size: 8, offset: 3824)
!552 = !DIDerivedType(tag: DW_TAG_member, name: "unk1DF", scope: !321, file: !320, line: 377, baseType: !62, size: 8, offset: 3832)
!553 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !321, file: !320, line: 378, baseType: !76, size: 32, offset: 3840)
!554 = !DIDerivedType(tag: DW_TAG_member, name: "du", scope: !321, file: !320, line: 379, baseType: !16, size: 32, offset: 3872)
!555 = !DIDerivedType(tag: DW_TAG_member, name: "dv", scope: !321, file: !320, line: 380, baseType: !16, size: 32, offset: 3904)
!556 = !DIDerivedType(tag: DW_TAG_member, name: "unk1EC", scope: !321, file: !320, line: 381, baseType: !16, size: 32, offset: 3936)
!557 = !DIDerivedType(tag: DW_TAG_member, name: "animFrames", scope: !321, file: !320, line: 382, baseType: !16, size: 32, offset: 3968)
!558 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !321, file: !320, line: 383, baseType: !16, size: 32, offset: 4000)
!559 = !DIDerivedType(tag: DW_TAG_member, name: "emitTimer", scope: !321, file: !320, line: 384, baseType: !16, size: 32, offset: 4032)
!560 = !DIDerivedType(tag: DW_TAG_member, name: "startDelay", scope: !321, file: !320, line: 385, baseType: !16, size: 32, offset: 4064)
!561 = !DIDerivedType(tag: DW_TAG_member, name: "stopDelay", scope: !321, file: !320, line: 386, baseType: !16, size: 32, offset: 4096)
!562 = !DIDerivedType(tag: DW_TAG_member, name: "linger", scope: !321, file: !320, line: 387, baseType: !16, size: 32, offset: 4128)
!563 = !DIDerivedType(tag: DW_TAG_member, name: "lingerInit", scope: !321, file: !320, line: 388, baseType: !16, size: 32, offset: 4160)
!564 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !321, file: !320, line: 389, baseType: !16, size: 32, offset: 4192)
!565 = !DIDerivedType(tag: DW_TAG_member, name: "keyDur", scope: !321, file: !320, line: 390, baseType: !16, size: 32, offset: 4224)
!566 = !DIDerivedType(tag: DW_TAG_member, name: "keySplit", scope: !321, file: !320, line: 391, baseType: !16, size: 32, offset: 4256)
!567 = !DIDerivedType(tag: DW_TAG_member, name: "unk218", scope: !321, file: !320, line: 392, baseType: !16, size: 32, offset: 4288)
!568 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !321, file: !320, line: 393, baseType: !16, size: 32, offset: 4320)
!569 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !321, file: !320, line: 394, baseType: !16, size: 32, offset: 4352)
!570 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !321, file: !320, line: 395, baseType: !16, size: 32, offset: 4384)
!571 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !321, file: !320, line: 396, baseType: !351, size: 128, offset: 4416)
!572 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !321, file: !320, line: 397, baseType: !351, size: 128, offset: 4544)
!573 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !321, file: !320, line: 398, baseType: !3, size: 64, offset: 4672)
!574 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !351, size: 64)
!575 = !{!576, !577, !578, !579}
!576 = !DILocalVariable(name: "w", arg: 1, scope: !314, file: !315, line: 41, type: !318)
!577 = !DILocalVariable(name: "tex", arg: 2, scope: !314, file: !315, line: 41, type: !574)
!578 = !DILocalVariable(name: "a", arg: 3, scope: !314, file: !315, line: 41, type: !76)
!579 = !DILocalVariable(name: "b", arg: 4, scope: !314, file: !315, line: 41, type: !76)
!580 = !DILocation(line: 0, scope: !314)
!581 = !DILocation(line: 42, column: 8, scope: !314)
!582 = !DILocation(line: 42, column: 15, scope: !314)
!583 = !DILocation(line: 42, column: 15, scope: !314, atomGroup: 1, atomRank: 1)
!584 = !DILocation(line: 43, column: 8, scope: !314)
!585 = !DILocation(line: 43, column: 15, scope: !314)
!586 = !DILocation(line: 43, column: 15, scope: !314, atomGroup: 2, atomRank: 1)
!587 = !DILocation(line: 44, column: 12, scope: !314)
!588 = !DILocation(line: 44, column: 19, scope: !314, atomGroup: 3, atomRank: 1)
!589 = !DILocation(line: 45, column: 1, scope: !314, atomGroup: 4, atomRank: 1)
!590 = distinct !DISubprogram(name: "EftPtcl_UploadTexture", scope: !315, file: !315, line: 49, type: !591, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !593, keyInstructions: true)
!591 = !DISubroutineType(types: !592)
!592 = !{null, !318, !318}
!593 = !{!594, !595}
!594 = !DILocalVariable(name: "w", arg: 1, scope: !590, file: !315, line: 49, type: !318)
!595 = !DILocalVariable(name: "w2", arg: 2, scope: !590, file: !315, line: 49, type: !318)
!596 = !DILocation(line: 0, scope: !590)
!597 = !DILocation(line: 50, column: 19, scope: !598)
!598 = distinct !DILexicalBlock(scope: !590, file: !315, line: 50, column: 9)
!599 = !DILocation(line: 50, column: 24, scope: !598)
!600 = !DILocation(line: 50, column: 50, scope: !598)
!601 = !DILocation(line: 50, column: 39, scope: !598)
!602 = !DILocation(line: 50, column: 33, scope: !598)
!603 = !DILocation(line: 50, column: 33, scope: !598, atomGroup: 1, atomRank: 2)
!604 = !DILocation(line: 0, scope: !598)
!605 = !DILocation(line: 50, column: 9, scope: !598, atomGroup: 1, atomRank: 1)
!606 = !DILocation(line: 51, column: 40, scope: !607)
!607 = distinct !DILexicalBlock(scope: !598, file: !315, line: 50, column: 60)
!608 = !DILocation(line: 51, column: 19, scope: !607, atomGroup: 2, atomRank: 2)
!609 = !DILocation(line: 51, column: 17, scope: !607, atomGroup: 2, atomRank: 1)
!610 = !DILocation(line: 52, column: 45, scope: !607)
!611 = !DILocation(line: 52, column: 25, scope: !607)
!612 = !DILocation(line: 52, column: 51, scope: !607)
!613 = !DILocation(line: 52, column: 17, scope: !607)
!614 = !DILocation(line: 52, column: 17, scope: !607, atomGroup: 3, atomRank: 2)
!615 = !DILocation(line: 52, column: 17, scope: !607, atomGroup: 3, atomRank: 1)
!616 = !DILocation(line: 53, column: 17, scope: !607)
!617 = !DILocation(line: 53, column: 34, scope: !607)
!618 = !DILocation(line: 53, column: 9, scope: !607)
!619 = !DILocation(line: 53, column: 47, scope: !607, atomGroup: 4, atomRank: 1)
!620 = !DILocation(line: 54, column: 48, scope: !607)
!621 = !DILocation(line: 54, column: 37, scope: !607)
!622 = !DILocation(line: 54, column: 17, scope: !607)
!623 = !DILocation(line: 54, column: 22, scope: !607)
!624 = !DILocation(line: 54, column: 31, scope: !607)
!625 = !DILocation(line: 54, column: 31, scope: !607, atomGroup: 5, atomRank: 2)
!626 = !DILocation(line: 54, column: 31, scope: !607, atomGroup: 5, atomRank: 1)
!627 = !DILocation(line: 55, column: 5, scope: !607)
!628 = !DILocation(line: 56, column: 19, scope: !629)
!629 = distinct !DILexicalBlock(scope: !598, file: !315, line: 55, column: 12)
!630 = !DILocation(line: 56, column: 52, scope: !629, atomGroup: 6, atomRank: 2)
!631 = !DILocation(line: 56, column: 17, scope: !629, atomGroup: 6, atomRank: 1)
!632 = !DILocation(line: 58, column: 1, scope: !590, atomGroup: 7, atomRank: 1)
!633 = !DISubprogram(name: "EftVram_AddImage", scope: !315, file: !315, line: 37, type: !634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!634 = !DISubroutineType(types: !635)
!635 = !{!3, !574, !76, !76}
!636 = !DISubprogram(name: "EftVram_AddClut", scope: !315, file: !315, line: 38, type: !637, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!637 = !DISubroutineType(types: !638)
!638 = !{!3, !574}
!639 = distinct !DISubprogram(name: "EftPtcl_SetKey", scope: !315, file: !315, line: 62, type: !640, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !643, keyInstructions: true)
!640 = !DISubroutineType(types: !641)
!641 = !{null, !642, !318, !76}
!642 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !441, size: 64)
!643 = !{!644, !645, !646, !647, !648, !649, !650, !651, !652}
!644 = !DILocalVariable(name: "cur", arg: 1, scope: !639, file: !315, line: 62, type: !642)
!645 = !DILocalVariable(name: "w", arg: 2, scope: !639, file: !315, line: 62, type: !318)
!646 = !DILocalVariable(name: "key", arg: 3, scope: !639, file: !315, line: 62, type: !76)
!647 = !DILocalVariable(name: "a", scope: !639, file: !315, line: 63, type: !328)
!648 = !DILocalVariable(name: "b", scope: !639, file: !315, line: 64, type: !328)
!649 = !DILocalVariable(name: "c", scope: !639, file: !315, line: 65, type: !328)
!650 = !DILocalVariable(name: "def2", scope: !639, file: !315, line: 66, type: !424)
!651 = !DILocalVariable(name: "def", scope: !639, file: !315, line: 67, type: !359)
!652 = !DILocalVariable(name: "i", scope: !639, file: !315, line: 68, type: !76)
!653 = !DILocation(line: 0, scope: !639)
!654 = !DILocation(line: 66, column: 49, scope: !639)
!655 = !DILocation(line: 66, column: 49, scope: !639, atomGroup: 1, atomRank: 2)
!656 = !DILocation(line: 67, column: 47, scope: !639)
!657 = !DILocation(line: 67, column: 47, scope: !639, atomGroup: 2, atomRank: 2)
!658 = !DILocation(line: 70, column: 83, scope: !639)
!659 = !DILocation(line: 70, column: 56, scope: !639)
!660 = !DILocation(line: 70, column: 5, scope: !639)
!661 = !DILocation(line: 71, column: 47, scope: !639)
!662 = !DILocation(line: 71, column: 94, scope: !639)
!663 = !DILocation(line: 71, column: 88, scope: !639)
!664 = !DILocation(line: 71, column: 61, scope: !639)
!665 = !DILocation(line: 71, column: 5, scope: !639)
!666 = !DILocation(line: 72, column: 47, scope: !639)
!667 = !DILocation(line: 72, column: 92, scope: !639)
!668 = !DILocation(line: 72, column: 86, scope: !639)
!669 = !DILocation(line: 72, column: 59, scope: !639)
!670 = !DILocation(line: 72, column: 5, scope: !639)
!671 = !DILocation(line: 73, column: 47, scope: !639)
!672 = !DILocation(line: 73, column: 97, scope: !639)
!673 = !DILocation(line: 73, column: 91, scope: !639)
!674 = !DILocation(line: 73, column: 64, scope: !639)
!675 = !DILocation(line: 73, column: 5, scope: !639)
!676 = !DILocation(line: 75, column: 18, scope: !677, atomGroup: 6, atomRank: 2)
!677 = distinct !DILexicalBlock(scope: !678, file: !315, line: 74, column: 29)
!678 = distinct !DILexicalBlock(scope: !639, file: !315, line: 74, column: 5)
!679 = !DILocation(line: 76, column: 18, scope: !677, atomGroup: 7, atomRank: 2)
!680 = !DILocation(line: 77, column: 18, scope: !677, atomGroup: 8, atomRank: 2)
!681 = !DILocation(line: 75, column: 18, scope: !677)
!682 = !DILocation(line: 75, column: 18, scope: !677, atomGroup: 138, atomRank: 2)
!683 = !DILocation(line: 76, column: 18, scope: !677)
!684 = !DILocation(line: 76, column: 18, scope: !677, atomGroup: 139, atomRank: 2)
!685 = !DILocation(line: 77, column: 18, scope: !677)
!686 = !DILocation(line: 77, column: 18, scope: !677, atomGroup: 140, atomRank: 2)
!687 = !DILocation(line: 79, column: 10, scope: !639)
!688 = !DILocation(line: 79, column: 21, scope: !639, atomGroup: 11, atomRank: 1)
!689 = !DILocation(line: 80, column: 5, scope: !639)
!690 = !DILocation(line: 80, column: 21, scope: !639, atomGroup: 12, atomRank: 1)
!691 = !DILocation(line: 81, column: 5, scope: !639)
!692 = !DILocation(line: 81, column: 21, scope: !639, atomGroup: 13, atomRank: 1)
!693 = !DILocation(line: 82, column: 33, scope: !639, atomGroup: 14, atomRank: 2)
!694 = !DILocation(line: 82, column: 10, scope: !639)
!695 = !DILocation(line: 82, column: 24, scope: !639, atomGroup: 14, atomRank: 1)
!696 = !DILocation(line: 83, column: 33, scope: !639, atomGroup: 15, atomRank: 2)
!697 = !DILocation(line: 83, column: 5, scope: !639)
!698 = !DILocation(line: 83, column: 24, scope: !639, atomGroup: 15, atomRank: 1)
!699 = !DILocation(line: 84, column: 33, scope: !639, atomGroup: 16, atomRank: 2)
!700 = !DILocation(line: 84, column: 5, scope: !639)
!701 = !DILocation(line: 84, column: 24, scope: !639, atomGroup: 16, atomRank: 1)
!702 = !DILocation(line: 85, column: 28, scope: !639)
!703 = !DILocation(line: 85, column: 22, scope: !639)
!704 = !DILocation(line: 85, column: 43, scope: !639, atomGroup: 17, atomRank: 2)
!705 = !DILocation(line: 85, column: 10, scope: !639)
!706 = !DILocation(line: 85, column: 20, scope: !639, atomGroup: 17, atomRank: 1)
!707 = !DILocation(line: 86, column: 23, scope: !639)
!708 = !DILocation(line: 86, column: 18, scope: !639)
!709 = !DILocation(line: 86, column: 18, scope: !639, atomGroup: 18, atomRank: 3)
!710 = !DILocation(line: 86, column: 18, scope: !639, atomGroup: 18, atomRank: 2)
!711 = !DILocation(line: 86, column: 10, scope: !639)
!712 = !DILocation(line: 86, column: 16, scope: !639, atomGroup: 18, atomRank: 1)
!713 = !DILocation(line: 87, column: 28, scope: !639)
!714 = !DILocation(line: 87, column: 23, scope: !639)
!715 = !DILocation(line: 87, column: 23, scope: !639, atomGroup: 19, atomRank: 3)
!716 = !DILocation(line: 87, column: 23, scope: !639, atomGroup: 19, atomRank: 2)
!717 = !DILocation(line: 87, column: 10, scope: !639)
!718 = !DILocation(line: 87, column: 21, scope: !639, atomGroup: 19, atomRank: 1)
!719 = !DILocation(line: 88, column: 26, scope: !639)
!720 = !DILocation(line: 88, column: 21, scope: !639)
!721 = !DILocation(line: 88, column: 40, scope: !639, atomGroup: 20, atomRank: 2)
!722 = !DILocation(line: 88, column: 10, scope: !639)
!723 = !DILocation(line: 88, column: 19, scope: !639, atomGroup: 20, atomRank: 1)
!724 = !DILocation(line: 89, column: 22, scope: !639)
!725 = !DILocation(line: 89, column: 17, scope: !639)
!726 = !DILocation(line: 89, column: 32, scope: !639, atomGroup: 21, atomRank: 2)
!727 = !DILocation(line: 89, column: 10, scope: !639)
!728 = !DILocation(line: 89, column: 15, scope: !639, atomGroup: 21, atomRank: 1)
!729 = !DILocation(line: 90, column: 27, scope: !639)
!730 = !DILocation(line: 90, column: 22, scope: !639)
!731 = !DILocation(line: 90, column: 42, scope: !639, atomGroup: 22, atomRank: 2)
!732 = !DILocation(line: 90, column: 10, scope: !639)
!733 = !DILocation(line: 90, column: 20, scope: !639, atomGroup: 22, atomRank: 1)
!734 = !DILocation(line: 91, column: 23, scope: !639)
!735 = !DILocation(line: 91, column: 18, scope: !639)
!736 = !DILocation(line: 91, column: 18, scope: !639, atomGroup: 23, atomRank: 2)
!737 = !DILocation(line: 91, column: 10, scope: !639)
!738 = !DILocation(line: 91, column: 16, scope: !639, atomGroup: 23, atomRank: 1)
!739 = !DILocation(line: 93, column: 25, scope: !740, atomGroup: 27, atomRank: 2)
!740 = distinct !DILexicalBlock(scope: !741, file: !315, line: 92, column: 29)
!741 = distinct !DILexicalBlock(scope: !639, file: !315, line: 92, column: 5)
!742 = !DILocation(line: 93, column: 23, scope: !740, atomGroup: 27, atomRank: 1)
!743 = !DILocation(line: 94, column: 30, scope: !740, atomGroup: 28, atomRank: 2)
!744 = !DILocation(line: 94, column: 28, scope: !740, atomGroup: 28, atomRank: 1)
!745 = !DILocation(line: 95, column: 25, scope: !740, atomGroup: 29, atomRank: 2)
!746 = !DILocation(line: 95, column: 23, scope: !740, atomGroup: 29, atomRank: 1)
!747 = !DILocation(line: 96, column: 30, scope: !740, atomGroup: 30, atomRank: 2)
!748 = !DILocation(line: 96, column: 28, scope: !740, atomGroup: 30, atomRank: 1)
!749 = !DILocation(line: 97, column: 26, scope: !740, atomGroup: 31, atomRank: 2)
!750 = !DILocation(line: 97, column: 24, scope: !740, atomGroup: 31, atomRank: 1)
!751 = !DILocation(line: 98, column: 31, scope: !740, atomGroup: 32, atomRank: 2)
!752 = !DILocation(line: 98, column: 29, scope: !740, atomGroup: 32, atomRank: 1)
!753 = !DILocation(line: 93, column: 25, scope: !740)
!754 = !DILocation(line: 93, column: 25, scope: !740, atomGroup: 144, atomRank: 2)
!755 = !DILocation(line: 93, column: 9, scope: !740)
!756 = !DILocation(line: 93, column: 23, scope: !740, atomGroup: 144, atomRank: 1)
!757 = !DILocation(line: 94, column: 30, scope: !740)
!758 = !DILocation(line: 94, column: 30, scope: !740, atomGroup: 145, atomRank: 2)
!759 = !DILocation(line: 94, column: 9, scope: !740)
!760 = !DILocation(line: 94, column: 28, scope: !740, atomGroup: 145, atomRank: 1)
!761 = !DILocation(line: 95, column: 25, scope: !740)
!762 = !DILocation(line: 95, column: 25, scope: !740, atomGroup: 146, atomRank: 2)
!763 = !DILocation(line: 95, column: 9, scope: !740)
!764 = !DILocation(line: 95, column: 23, scope: !740, atomGroup: 146, atomRank: 1)
!765 = !DILocation(line: 96, column: 30, scope: !740)
!766 = !DILocation(line: 96, column: 30, scope: !740, atomGroup: 147, atomRank: 2)
!767 = !DILocation(line: 96, column: 9, scope: !740)
!768 = !DILocation(line: 96, column: 28, scope: !740, atomGroup: 147, atomRank: 1)
!769 = !DILocation(line: 97, column: 26, scope: !740)
!770 = !DILocation(line: 97, column: 26, scope: !740, atomGroup: 148, atomRank: 2)
!771 = !DILocation(line: 97, column: 9, scope: !740)
!772 = !DILocation(line: 97, column: 24, scope: !740, atomGroup: 148, atomRank: 1)
!773 = !DILocation(line: 98, column: 31, scope: !740)
!774 = !DILocation(line: 98, column: 31, scope: !740, atomGroup: 149, atomRank: 2)
!775 = !DILocation(line: 98, column: 9, scope: !740)
!776 = !DILocation(line: 98, column: 29, scope: !740, atomGroup: 149, atomRank: 1)
!777 = !DILocation(line: 93, column: 25, scope: !740, atomGroup: 153, atomRank: 2)
!778 = !DILocation(line: 93, column: 23, scope: !740, atomGroup: 153, atomRank: 1)
!779 = !DILocation(line: 94, column: 30, scope: !740, atomGroup: 154, atomRank: 2)
!780 = !DILocation(line: 94, column: 28, scope: !740, atomGroup: 154, atomRank: 1)
!781 = !DILocation(line: 95, column: 25, scope: !740, atomGroup: 155, atomRank: 2)
!782 = !DILocation(line: 95, column: 23, scope: !740, atomGroup: 155, atomRank: 1)
!783 = !DILocation(line: 96, column: 30, scope: !740, atomGroup: 156, atomRank: 2)
!784 = !DILocation(line: 96, column: 28, scope: !740, atomGroup: 156, atomRank: 1)
!785 = !DILocation(line: 97, column: 26, scope: !740, atomGroup: 157, atomRank: 2)
!786 = !DILocation(line: 97, column: 24, scope: !740, atomGroup: 157, atomRank: 1)
!787 = !DILocation(line: 98, column: 31, scope: !740, atomGroup: 158, atomRank: 2)
!788 = !DILocation(line: 98, column: 29, scope: !740, atomGroup: 158, atomRank: 1)
!789 = !DILocation(line: 100, column: 19, scope: !639)
!790 = !DILocation(line: 100, column: 14, scope: !639)
!791 = !DILocation(line: 100, column: 14, scope: !639, atomGroup: 35, atomRank: 2)
!792 = !DILocation(line: 101, column: 19, scope: !639)
!793 = !DILocation(line: 101, column: 14, scope: !639)
!794 = !DILocation(line: 101, column: 14, scope: !639, atomGroup: 36, atomRank: 2)
!795 = !DILocation(line: 102, column: 10, scope: !639)
!796 = !DILocation(line: 102, column: 23, scope: !639, atomGroup: 37, atomRank: 1)
!797 = !DILocation(line: 103, column: 35, scope: !639, atomGroup: 38, atomRank: 2)
!798 = !DILocation(line: 103, column: 10, scope: !639)
!799 = !DILocation(line: 103, column: 26, scope: !639, atomGroup: 38, atomRank: 1)
!800 = !DILocation(line: 104, column: 32, scope: !639)
!801 = !DILocation(line: 104, column: 27, scope: !639)
!802 = !DILocation(line: 104, column: 52, scope: !639, atomGroup: 39, atomRank: 2)
!803 = !DILocation(line: 104, column: 10, scope: !639)
!804 = !DILocation(line: 104, column: 25, scope: !639, atomGroup: 39, atomRank: 1)
!805 = !DILocation(line: 105, column: 19, scope: !639)
!806 = !DILocation(line: 105, column: 14, scope: !639)
!807 = !DILocation(line: 105, column: 14, scope: !639, atomGroup: 40, atomRank: 2)
!808 = !DILocation(line: 106, column: 19, scope: !639)
!809 = !DILocation(line: 106, column: 14, scope: !639)
!810 = !DILocation(line: 106, column: 14, scope: !639, atomGroup: 41, atomRank: 2)
!811 = !DILocation(line: 107, column: 10, scope: !639)
!812 = !DILocation(line: 107, column: 24, scope: !639, atomGroup: 42, atomRank: 1)
!813 = !DILocation(line: 108, column: 36, scope: !639, atomGroup: 43, atomRank: 2)
!814 = !DILocation(line: 108, column: 10, scope: !639)
!815 = !DILocation(line: 108, column: 27, scope: !639, atomGroup: 43, atomRank: 1)
!816 = !DILocation(line: 109, column: 33, scope: !639)
!817 = !DILocation(line: 109, column: 28, scope: !639)
!818 = !DILocation(line: 109, column: 54, scope: !639, atomGroup: 44, atomRank: 2)
!819 = !DILocation(line: 109, column: 10, scope: !639)
!820 = !DILocation(line: 109, column: 26, scope: !639, atomGroup: 44, atomRank: 1)
!821 = !DILocation(line: 110, column: 24, scope: !639)
!822 = !DILocation(line: 110, column: 19, scope: !639)
!823 = !DILocation(line: 110, column: 36, scope: !639, atomGroup: 45, atomRank: 2)
!824 = !DILocation(line: 110, column: 10, scope: !639)
!825 = !DILocation(line: 110, column: 17, scope: !639, atomGroup: 45, atomRank: 1)
!826 = !DILocation(line: 111, column: 25, scope: !639)
!827 = !DILocation(line: 111, column: 20, scope: !639)
!828 = !DILocation(line: 111, column: 38, scope: !639, atomGroup: 46, atomRank: 2)
!829 = !DILocation(line: 111, column: 10, scope: !639)
!830 = !DILocation(line: 111, column: 18, scope: !639, atomGroup: 46, atomRank: 1)
!831 = !DILocation(line: 112, column: 23, scope: !639)
!832 = !DILocation(line: 112, column: 18, scope: !639)
!833 = !DILocation(line: 112, column: 18, scope: !639, atomGroup: 47, atomRank: 2)
!834 = !DILocation(line: 112, column: 10, scope: !639)
!835 = !DILocation(line: 112, column: 16, scope: !639, atomGroup: 47, atomRank: 1)
!836 = !DILocation(line: 113, column: 25, scope: !639)
!837 = !DILocation(line: 113, column: 20, scope: !639)
!838 = !DILocation(line: 113, column: 20, scope: !639, atomGroup: 48, atomRank: 2)
!839 = !DILocation(line: 113, column: 10, scope: !639)
!840 = !DILocation(line: 113, column: 18, scope: !639, atomGroup: 48, atomRank: 1)
!841 = !DILocation(line: 114, column: 24, scope: !639)
!842 = !DILocation(line: 114, column: 19, scope: !639)
!843 = !DILocation(line: 114, column: 19, scope: !639, atomGroup: 49, atomRank: 2)
!844 = !DILocation(line: 114, column: 10, scope: !639)
!845 = !DILocation(line: 114, column: 17, scope: !639, atomGroup: 49, atomRank: 1)
!846 = !DILocation(line: 115, column: 29, scope: !639)
!847 = !DILocation(line: 115, column: 24, scope: !639)
!848 = !DILocation(line: 115, column: 24, scope: !639, atomGroup: 50, atomRank: 2)
!849 = !DILocation(line: 115, column: 10, scope: !639)
!850 = !DILocation(line: 115, column: 22, scope: !639, atomGroup: 50, atomRank: 1)
!851 = !DILocation(line: 116, column: 22, scope: !639)
!852 = !DILocation(line: 116, column: 17, scope: !639)
!853 = !DILocation(line: 116, column: 17, scope: !639, atomGroup: 51, atomRank: 2)
!854 = !DILocation(line: 116, column: 10, scope: !639)
!855 = !DILocation(line: 116, column: 15, scope: !639, atomGroup: 51, atomRank: 1)
!856 = !DILocation(line: 117, column: 27, scope: !639)
!857 = !DILocation(line: 117, column: 22, scope: !639)
!858 = !DILocation(line: 117, column: 22, scope: !639, atomGroup: 52, atomRank: 2)
!859 = !DILocation(line: 117, column: 10, scope: !639)
!860 = !DILocation(line: 117, column: 20, scope: !639, atomGroup: 52, atomRank: 1)
!861 = !DILocation(line: 118, column: 23, scope: !639)
!862 = !DILocation(line: 118, column: 18, scope: !639)
!863 = !DILocation(line: 118, column: 18, scope: !639, atomGroup: 53, atomRank: 2)
!864 = !DILocation(line: 118, column: 10, scope: !639)
!865 = !DILocation(line: 118, column: 16, scope: !639, atomGroup: 53, atomRank: 1)
!866 = !DILocation(line: 119, column: 23, scope: !639)
!867 = !DILocation(line: 119, column: 18, scope: !639)
!868 = !DILocation(line: 119, column: 34, scope: !639, atomGroup: 54, atomRank: 2)
!869 = !DILocation(line: 119, column: 10, scope: !639)
!870 = !DILocation(line: 119, column: 16, scope: !639, atomGroup: 54, atomRank: 1)
!871 = !DILocation(line: 120, column: 23, scope: !639)
!872 = !DILocation(line: 120, column: 18, scope: !639)
!873 = !DILocation(line: 120, column: 34, scope: !639, atomGroup: 55, atomRank: 2)
!874 = !DILocation(line: 120, column: 10, scope: !639)
!875 = !DILocation(line: 120, column: 16, scope: !639, atomGroup: 55, atomRank: 1)
!876 = !DILocation(line: 121, column: 22, scope: !639)
!877 = !DILocation(line: 121, column: 17, scope: !639)
!878 = !DILocation(line: 121, column: 32, scope: !639, atomGroup: 56, atomRank: 2)
!879 = !DILocation(line: 121, column: 10, scope: !639)
!880 = !DILocation(line: 121, column: 15, scope: !639, atomGroup: 56, atomRank: 1)
!881 = !DILocation(line: 122, column: 27, scope: !639)
!882 = !DILocation(line: 122, column: 22, scope: !639)
!883 = !DILocation(line: 122, column: 42, scope: !639, atomGroup: 57, atomRank: 2)
!884 = !DILocation(line: 122, column: 10, scope: !639)
!885 = !DILocation(line: 122, column: 20, scope: !639, atomGroup: 57, atomRank: 1)
!886 = !DILocation(line: 123, column: 27, scope: !639)
!887 = !DILocation(line: 123, column: 22, scope: !639)
!888 = !DILocation(line: 123, column: 22, scope: !639, atomGroup: 58, atomRank: 2)
!889 = !DILocation(line: 123, column: 10, scope: !639)
!890 = !DILocation(line: 123, column: 20, scope: !639, atomGroup: 58, atomRank: 1)
!891 = !DILocation(line: 124, column: 32, scope: !639)
!892 = !DILocation(line: 124, column: 27, scope: !639)
!893 = !DILocation(line: 124, column: 27, scope: !639, atomGroup: 59, atomRank: 2)
!894 = !DILocation(line: 124, column: 10, scope: !639)
!895 = !DILocation(line: 124, column: 25, scope: !639, atomGroup: 59, atomRank: 1)
!896 = !DILocation(line: 125, column: 25, scope: !639)
!897 = !DILocation(line: 125, column: 20, scope: !639)
!898 = !DILocation(line: 125, column: 20, scope: !639, atomGroup: 60, atomRank: 2)
!899 = !DILocation(line: 125, column: 10, scope: !639)
!900 = !DILocation(line: 125, column: 18, scope: !639, atomGroup: 60, atomRank: 1)
!901 = !DILocation(line: 126, column: 21, scope: !639)
!902 = !DILocation(line: 126, column: 16, scope: !639)
!903 = !DILocation(line: 126, column: 30, scope: !639, atomGroup: 61, atomRank: 2)
!904 = !DILocation(line: 126, column: 10, scope: !639)
!905 = !DILocation(line: 126, column: 14, scope: !639, atomGroup: 61, atomRank: 1)
!906 = !DILocation(line: 127, column: 26, scope: !639)
!907 = !DILocation(line: 127, column: 21, scope: !639)
!908 = !DILocation(line: 127, column: 40, scope: !639, atomGroup: 62, atomRank: 2)
!909 = !DILocation(line: 127, column: 10, scope: !639)
!910 = !DILocation(line: 127, column: 19, scope: !639, atomGroup: 62, atomRank: 1)
!911 = !DILocation(line: 128, column: 22, scope: !639)
!912 = !DILocation(line: 128, column: 17, scope: !639)
!913 = !DILocation(line: 128, column: 32, scope: !639, atomGroup: 63, atomRank: 2)
!914 = !DILocation(line: 128, column: 10, scope: !639)
!915 = !DILocation(line: 128, column: 15, scope: !639, atomGroup: 63, atomRank: 1)
!916 = !DILocation(line: 129, column: 27, scope: !639)
!917 = !DILocation(line: 129, column: 22, scope: !639)
!918 = !DILocation(line: 129, column: 42, scope: !639, atomGroup: 64, atomRank: 2)
!919 = !DILocation(line: 129, column: 10, scope: !639)
!920 = !DILocation(line: 129, column: 20, scope: !639, atomGroup: 64, atomRank: 1)
!921 = !DILocation(line: 130, column: 23, scope: !639)
!922 = !DILocation(line: 130, column: 18, scope: !639)
!923 = !DILocation(line: 130, column: 34, scope: !639, atomGroup: 65, atomRank: 2)
!924 = !DILocation(line: 130, column: 10, scope: !639)
!925 = !DILocation(line: 130, column: 16, scope: !639, atomGroup: 65, atomRank: 1)
!926 = !DILocation(line: 131, column: 28, scope: !639)
!927 = !DILocation(line: 131, column: 23, scope: !639)
!928 = !DILocation(line: 131, column: 44, scope: !639, atomGroup: 66, atomRank: 2)
!929 = !DILocation(line: 131, column: 10, scope: !639)
!930 = !DILocation(line: 131, column: 21, scope: !639, atomGroup: 66, atomRank: 1)
!931 = !DILocation(line: 132, column: 1, scope: !639, atomGroup: 67, atomRank: 1)
!932 = !DISubprogram(name: "Vec4_Copy", scope: !315, file: !315, line: 23, type: !933, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!933 = !DISubroutineType(types: !934)
!934 = !{null, !935, !935}
!935 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!936 = distinct !DISubprogram(name: "EftPtcl_BlendKeys", scope: !315, file: !315, line: 136, type: !937, scopeLine: 136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !939, keyInstructions: true)
!937 = !DISubroutineType(types: !938)
!938 = !{null, !318}
!939 = !{!940, !941, !942, !943, !944, !945, !946, !947, !949, !950, !951, !952}
!940 = !DILocalVariable(name: "w", arg: 1, scope: !936, file: !315, line: 136, type: !318)
!941 = !DILocalVariable(name: "d", scope: !936, file: !315, line: 137, type: !328)
!942 = !DILocalVariable(name: "a", scope: !936, file: !315, line: 138, type: !328)
!943 = !DILocalVariable(name: "b", scope: !936, file: !315, line: 139, type: !328)
!944 = !DILocalVariable(name: "c", scope: !936, file: !315, line: 140, type: !328)
!945 = !DILocalVariable(name: "k0", scope: !936, file: !315, line: 141, type: !76)
!946 = !DILocalVariable(name: "k1", scope: !936, file: !315, line: 142, type: !76)
!947 = !DILocalVariable(name: "cur", scope: !936, file: !315, line: 143, type: !948)
!948 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !441, size: 32)
!949 = !DILocalVariable(name: "def", scope: !936, file: !315, line: 144, type: !359)
!950 = !DILocalVariable(name: "def2", scope: !936, file: !315, line: 145, type: !424)
!951 = !DILocalVariable(name: "t", scope: !936, file: !315, line: 146, type: !16)
!952 = !DILocalVariable(name: "i", scope: !936, file: !315, line: 147, type: !76)
!953 = distinct !DIAssignID()
!954 = !DILocation(line: 0, scope: !936)
!955 = !DILocation(line: 137, column: 5, scope: !936)
!956 = !DILocation(line: 143, column: 44, scope: !936, atomGroup: 1, atomRank: 3)
!957 = !DILocation(line: 143, column: 40, scope: !936, atomGroup: 1, atomRank: 2)
!958 = !DILocation(line: 144, column: 47, scope: !936)
!959 = !DILocation(line: 144, column: 47, scope: !936, atomGroup: 2, atomRank: 2)
!960 = !DILocation(line: 145, column: 49, scope: !936)
!961 = !DILocation(line: 145, column: 49, scope: !936, atomGroup: 3, atomRank: 2)
!962 = !DILocation(line: 149, column: 12, scope: !963)
!963 = distinct !DILexicalBlock(scope: !936, file: !315, line: 149, column: 9)
!964 = !DILocation(line: 149, column: 25, scope: !963)
!965 = !DILocation(line: 149, column: 20, scope: !963, atomGroup: 4, atomRank: 2)
!966 = !DILocation(line: 149, column: 20, scope: !963, atomGroup: 4, atomRank: 1)
!967 = !DILocation(line: 150, column: 24, scope: !968, atomGroup: 5, atomRank: 2)
!968 = distinct !DILexicalBlock(scope: !963, file: !315, line: 149, column: 35)
!969 = !DILocation(line: 153, column: 5, scope: !968)
!970 = !DILocation(line: 154, column: 24, scope: !971, atomGroup: 8, atomRank: 2)
!971 = distinct !DILexicalBlock(scope: !963, file: !315, line: 153, column: 12)
!972 = !DILocation(line: 155, column: 17, scope: !971)
!973 = !DILocation(line: 155, column: 24, scope: !971)
!974 = !DILocation(line: 155, column: 11, scope: !971, atomGroup: 9, atomRank: 2)
!975 = !DILocation(line: 0, scope: !963)
!976 = !DILocation(line: 159, column: 73, scope: !936)
!977 = !DILocation(line: 159, column: 46, scope: !936)
!978 = !DILocation(line: 159, column: 119, scope: !936)
!979 = !DILocation(line: 159, column: 92, scope: !936)
!980 = !DILocation(line: 159, column: 5, scope: !936)
!981 = !DILocation(line: 160, column: 5, scope: !936)
!982 = !DILocation(line: 161, column: 5, scope: !936)
!983 = !DILocation(line: 162, column: 79, scope: !936)
!984 = !DILocation(line: 162, column: 73, scope: !936)
!985 = !DILocation(line: 162, column: 46, scope: !936)
!986 = !DILocation(line: 162, column: 124, scope: !936)
!987 = !DILocation(line: 162, column: 97, scope: !936)
!988 = !DILocation(line: 162, column: 5, scope: !936)
!989 = !DILocation(line: 163, column: 5, scope: !936)
!990 = !DILocation(line: 164, column: 46, scope: !936)
!991 = !DILocation(line: 164, column: 14, scope: !936)
!992 = !DILocation(line: 164, column: 5, scope: !936)
!993 = !DILocation(line: 165, column: 79, scope: !936)
!994 = !DILocation(line: 165, column: 73, scope: !936)
!995 = !DILocation(line: 165, column: 46, scope: !936)
!996 = !DILocation(line: 165, column: 122, scope: !936)
!997 = !DILocation(line: 165, column: 95, scope: !936)
!998 = !DILocation(line: 165, column: 5, scope: !936)
!999 = !DILocation(line: 166, column: 5, scope: !936)
!1000 = !DILocation(line: 167, column: 46, scope: !936)
!1001 = !DILocation(line: 167, column: 14, scope: !936)
!1002 = !DILocation(line: 167, column: 5, scope: !936)
!1003 = !DILocation(line: 168, column: 79, scope: !936)
!1004 = !DILocation(line: 168, column: 73, scope: !936)
!1005 = !DILocation(line: 168, column: 46, scope: !936)
!1006 = !DILocation(line: 168, column: 127, scope: !936)
!1007 = !DILocation(line: 168, column: 100, scope: !936)
!1008 = !DILocation(line: 168, column: 5, scope: !936)
!1009 = !DILocation(line: 169, column: 5, scope: !936)
!1010 = !DILocation(line: 170, column: 46, scope: !936)
!1011 = !DILocation(line: 170, column: 14, scope: !936)
!1012 = !DILocation(line: 170, column: 5, scope: !936)
!1013 = !DILocation(line: 172, column: 18, scope: !1014)
!1014 = distinct !DILexicalBlock(scope: !1015, file: !315, line: 171, column: 29)
!1015 = distinct !DILexicalBlock(scope: !936, file: !315, line: 171, column: 5)
!1016 = !DILocation(line: 172, column: 40, scope: !1014)
!1017 = !DILocation(line: 172, column: 38, scope: !1014, atomGroup: 15, atomRank: 2)
!1018 = distinct !DIAssignID()
!1019 = !DILocation(line: 173, column: 18, scope: !1014)
!1020 = !DILocation(line: 173, column: 40, scope: !1014)
!1021 = !DILocation(line: 173, column: 38, scope: !1014, atomGroup: 16, atomRank: 2)
!1022 = distinct !DIAssignID()
!1023 = !DILocation(line: 174, column: 18, scope: !1014)
!1024 = !DILocation(line: 174, column: 40, scope: !1014)
!1025 = !DILocation(line: 174, column: 38, scope: !1014, atomGroup: 17, atomRank: 2)
!1026 = distinct !DIAssignID()
!1027 = !DILocation(line: 175, column: 47, scope: !1014)
!1028 = !DILocation(line: 175, column: 38, scope: !1014, atomGroup: 18, atomRank: 2)
!1029 = !DILocation(line: 176, column: 47, scope: !1014)
!1030 = !DILocation(line: 176, column: 38, scope: !1014, atomGroup: 19, atomRank: 2)
!1031 = !DILocation(line: 177, column: 47, scope: !1014)
!1032 = !DILocation(line: 177, column: 38, scope: !1014, atomGroup: 20, atomRank: 2)
!1033 = !DILocation(line: 172, column: 38, scope: !1014, atomGroup: 166, atomRank: 2)
!1034 = !DILocation(line: 173, column: 38, scope: !1014, atomGroup: 167, atomRank: 2)
!1035 = !DILocation(line: 174, column: 38, scope: !1014, atomGroup: 168, atomRank: 2)
!1036 = !DILocation(line: 174, column: 16, scope: !1014, atomGroup: 168, atomRank: 1)
!1037 = !DILocation(line: 175, column: 38, scope: !1014, atomGroup: 169, atomRank: 2)
!1038 = !DILocation(line: 176, column: 38, scope: !1014, atomGroup: 170, atomRank: 2)
!1039 = !DILocation(line: 177, column: 38, scope: !1014, atomGroup: 171, atomRank: 2)
!1040 = !DILocation(line: 179, column: 10, scope: !936)
!1041 = !DILocation(line: 179, column: 21, scope: !936, atomGroup: 23, atomRank: 1)
!1042 = !DILocation(line: 180, column: 5, scope: !936)
!1043 = !DILocation(line: 180, column: 21, scope: !936, atomGroup: 24, atomRank: 1)
!1044 = !DILocation(line: 181, column: 5, scope: !936)
!1045 = !DILocation(line: 181, column: 21, scope: !936, atomGroup: 25, atomRank: 1)
!1046 = !DILocation(line: 182, column: 33, scope: !936, atomGroup: 26, atomRank: 2)
!1047 = !DILocation(line: 182, column: 10, scope: !936)
!1048 = !DILocation(line: 182, column: 24, scope: !936, atomGroup: 26, atomRank: 1)
!1049 = !DILocation(line: 183, column: 33, scope: !936, atomGroup: 27, atomRank: 2)
!1050 = !DILocation(line: 183, column: 5, scope: !936)
!1051 = !DILocation(line: 183, column: 24, scope: !936, atomGroup: 27, atomRank: 1)
!1052 = !DILocation(line: 184, column: 33, scope: !936, atomGroup: 28, atomRank: 2)
!1053 = !DILocation(line: 184, column: 5, scope: !936)
!1054 = !DILocation(line: 184, column: 24, scope: !936, atomGroup: 28, atomRank: 1)
!1055 = !DILocation(line: 185, column: 20, scope: !936)
!1056 = !DILocation(line: 185, column: 14, scope: !936)
!1057 = !DILocation(line: 185, column: 36, scope: !936)
!1058 = !DILocation(line: 185, column: 34, scope: !936, atomGroup: 29, atomRank: 2)
!1059 = distinct !DIAssignID()
!1060 = !DILocation(line: 186, column: 52, scope: !936)
!1061 = !DILocation(line: 186, column: 43, scope: !936)
!1062 = !DILocation(line: 186, column: 57, scope: !936, atomGroup: 30, atomRank: 2)
!1063 = !DILocation(line: 186, column: 10, scope: !936)
!1064 = !DILocation(line: 186, column: 20, scope: !936, atomGroup: 30, atomRank: 1)
!1065 = !DILocation(line: 187, column: 19, scope: !936)
!1066 = !DILocation(line: 187, column: 14, scope: !936)
!1067 = !DILocation(line: 187, column: 31, scope: !936)
!1068 = !DILocation(line: 187, column: 29, scope: !936, atomGroup: 31, atomRank: 3)
!1069 = !DILocation(line: 187, column: 14, scope: !936, atomGroup: 31, atomRank: 2)
!1070 = distinct !DIAssignID()
!1071 = !DILocation(line: 188, column: 19, scope: !936)
!1072 = !DILocation(line: 188, column: 14, scope: !936)
!1073 = !DILocation(line: 188, column: 36, scope: !936)
!1074 = !DILocation(line: 188, column: 34, scope: !936, atomGroup: 32, atomRank: 3)
!1075 = !DILocation(line: 188, column: 14, scope: !936, atomGroup: 32, atomRank: 2)
!1076 = distinct !DIAssignID()
!1077 = !DILocation(line: 189, column: 18, scope: !936)
!1078 = !DILocation(line: 189, column: 42, scope: !936)
!1079 = !DILocation(line: 189, column: 33, scope: !936, atomGroup: 33, atomRank: 2)
!1080 = !DILocation(line: 189, column: 10, scope: !936)
!1081 = !DILocation(line: 189, column: 16, scope: !936, atomGroup: 33, atomRank: 1)
!1082 = !DILocation(line: 190, column: 23, scope: !936)
!1083 = !DILocation(line: 190, column: 52, scope: !936)
!1084 = !DILocation(line: 190, column: 43, scope: !936, atomGroup: 34, atomRank: 2)
!1085 = !DILocation(line: 190, column: 10, scope: !936)
!1086 = !DILocation(line: 190, column: 21, scope: !936, atomGroup: 34, atomRank: 1)
!1087 = !DILocation(line: 191, column: 19, scope: !936)
!1088 = !DILocation(line: 191, column: 14, scope: !936)
!1089 = !DILocation(line: 191, column: 34, scope: !936)
!1090 = !DILocation(line: 191, column: 32, scope: !936, atomGroup: 35, atomRank: 2)
!1091 = distinct !DIAssignID()
!1092 = !DILocation(line: 192, column: 49, scope: !936)
!1093 = !DILocation(line: 192, column: 40, scope: !936)
!1094 = !DILocation(line: 192, column: 54, scope: !936, atomGroup: 36, atomRank: 2)
!1095 = !DILocation(line: 192, column: 10, scope: !936)
!1096 = !DILocation(line: 192, column: 19, scope: !936, atomGroup: 36, atomRank: 1)
!1097 = !DILocation(line: 193, column: 19, scope: !936)
!1098 = !DILocation(line: 193, column: 14, scope: !936)
!1099 = !DILocation(line: 193, column: 30, scope: !936)
!1100 = !DILocation(line: 193, column: 28, scope: !936, atomGroup: 37, atomRank: 2)
!1101 = distinct !DIAssignID()
!1102 = !DILocation(line: 194, column: 19, scope: !936)
!1103 = !DILocation(line: 194, column: 14, scope: !936)
!1104 = !DILocation(line: 194, column: 35, scope: !936)
!1105 = !DILocation(line: 194, column: 33, scope: !936, atomGroup: 38, atomRank: 2)
!1106 = distinct !DIAssignID()
!1107 = !DILocation(line: 195, column: 19, scope: !936)
!1108 = !DILocation(line: 195, column: 14, scope: !936)
!1109 = !DILocation(line: 195, column: 31, scope: !936)
!1110 = !DILocation(line: 195, column: 29, scope: !936, atomGroup: 39, atomRank: 2)
!1111 = distinct !DIAssignID()
!1112 = !DILocation(line: 196, column: 41, scope: !936)
!1113 = !DILocation(line: 196, column: 32, scope: !936)
!1114 = !DILocation(line: 196, column: 46, scope: !936, atomGroup: 40, atomRank: 2)
!1115 = !DILocation(line: 196, column: 10, scope: !936)
!1116 = !DILocation(line: 196, column: 15, scope: !936, atomGroup: 40, atomRank: 1)
!1117 = !DILocation(line: 197, column: 23, scope: !936)
!1118 = !DILocation(line: 197, column: 51, scope: !936)
!1119 = !DILocation(line: 197, column: 42, scope: !936)
!1120 = !DILocation(line: 197, column: 56, scope: !936, atomGroup: 41, atomRank: 2)
!1121 = !DILocation(line: 197, column: 10, scope: !936)
!1122 = !DILocation(line: 197, column: 20, scope: !936, atomGroup: 41, atomRank: 1)
!1123 = !DILocation(line: 198, column: 18, scope: !936)
!1124 = !DILocation(line: 198, column: 42, scope: !936)
!1125 = !DILocation(line: 198, column: 33, scope: !936, atomGroup: 42, atomRank: 2)
!1126 = !DILocation(line: 198, column: 10, scope: !936)
!1127 = !DILocation(line: 198, column: 16, scope: !936, atomGroup: 42, atomRank: 1)
!1128 = !DILocation(line: 200, column: 18, scope: !1129)
!1129 = distinct !DILexicalBlock(scope: !1130, file: !315, line: 199, column: 29)
!1130 = distinct !DILexicalBlock(scope: !936, file: !315, line: 199, column: 5)
!1131 = !DILocation(line: 200, column: 38, scope: !1129)
!1132 = !DILocation(line: 200, column: 36, scope: !1129, atomGroup: 46, atomRank: 2)
!1133 = distinct !DIAssignID()
!1134 = !DILocation(line: 201, column: 18, scope: !1129)
!1135 = !DILocation(line: 201, column: 43, scope: !1129)
!1136 = !DILocation(line: 201, column: 41, scope: !1129, atomGroup: 47, atomRank: 2)
!1137 = distinct !DIAssignID()
!1138 = !DILocation(line: 202, column: 52, scope: !1129)
!1139 = !DILocation(line: 202, column: 43, scope: !1129, atomGroup: 48, atomRank: 2)
!1140 = !DILocation(line: 202, column: 23, scope: !1129, atomGroup: 48, atomRank: 1)
!1141 = !DILocation(line: 203, column: 30, scope: !1129)
!1142 = !DILocation(line: 203, column: 62, scope: !1129)
!1143 = !DILocation(line: 203, column: 53, scope: !1129, atomGroup: 49, atomRank: 2)
!1144 = !DILocation(line: 203, column: 28, scope: !1129, atomGroup: 49, atomRank: 1)
!1145 = !DILocation(line: 204, column: 18, scope: !1129)
!1146 = !DILocation(line: 204, column: 38, scope: !1129)
!1147 = !DILocation(line: 204, column: 36, scope: !1129, atomGroup: 50, atomRank: 2)
!1148 = distinct !DIAssignID()
!1149 = !DILocation(line: 205, column: 18, scope: !1129)
!1150 = !DILocation(line: 205, column: 43, scope: !1129)
!1151 = !DILocation(line: 205, column: 41, scope: !1129, atomGroup: 51, atomRank: 2)
!1152 = distinct !DIAssignID()
!1153 = !DILocation(line: 206, column: 52, scope: !1129)
!1154 = !DILocation(line: 206, column: 43, scope: !1129, atomGroup: 52, atomRank: 2)
!1155 = !DILocation(line: 206, column: 23, scope: !1129, atomGroup: 52, atomRank: 1)
!1156 = !DILocation(line: 207, column: 30, scope: !1129)
!1157 = !DILocation(line: 207, column: 62, scope: !1129)
!1158 = !DILocation(line: 207, column: 53, scope: !1129, atomGroup: 53, atomRank: 2)
!1159 = !DILocation(line: 207, column: 28, scope: !1129, atomGroup: 53, atomRank: 1)
!1160 = !DILocation(line: 208, column: 18, scope: !1129)
!1161 = !DILocation(line: 208, column: 39, scope: !1129)
!1162 = !DILocation(line: 208, column: 37, scope: !1129, atomGroup: 54, atomRank: 2)
!1163 = distinct !DIAssignID()
!1164 = !DILocation(line: 209, column: 18, scope: !1129)
!1165 = !DILocation(line: 209, column: 44, scope: !1129)
!1166 = !DILocation(line: 209, column: 42, scope: !1129, atomGroup: 55, atomRank: 2)
!1167 = distinct !DIAssignID()
!1168 = !DILocation(line: 210, column: 54, scope: !1129)
!1169 = !DILocation(line: 210, column: 45, scope: !1129, atomGroup: 56, atomRank: 2)
!1170 = !DILocation(line: 210, column: 24, scope: !1129, atomGroup: 56, atomRank: 1)
!1171 = !DILocation(line: 211, column: 31, scope: !1129)
!1172 = !DILocation(line: 211, column: 64, scope: !1129)
!1173 = !DILocation(line: 211, column: 55, scope: !1129, atomGroup: 57, atomRank: 2)
!1174 = !DILocation(line: 211, column: 29, scope: !1129, atomGroup: 57, atomRank: 1)
!1175 = !DILocation(line: 200, column: 36, scope: !1129, atomGroup: 320, atomRank: 2)
!1176 = !DILocation(line: 201, column: 41, scope: !1129, atomGroup: 321, atomRank: 2)
!1177 = !DILocation(line: 202, column: 43, scope: !1129, atomGroup: 322, atomRank: 2)
!1178 = !DILocation(line: 202, column: 9, scope: !1129)
!1179 = !DILocation(line: 202, column: 23, scope: !1129, atomGroup: 322, atomRank: 1)
!1180 = !DILocation(line: 203, column: 53, scope: !1129, atomGroup: 323, atomRank: 2)
!1181 = !DILocation(line: 203, column: 9, scope: !1129)
!1182 = !DILocation(line: 203, column: 28, scope: !1129, atomGroup: 323, atomRank: 1)
!1183 = !DILocation(line: 204, column: 36, scope: !1129, atomGroup: 324, atomRank: 2)
!1184 = !DILocation(line: 205, column: 41, scope: !1129, atomGroup: 325, atomRank: 2)
!1185 = !DILocation(line: 206, column: 43, scope: !1129, atomGroup: 326, atomRank: 2)
!1186 = !DILocation(line: 206, column: 9, scope: !1129)
!1187 = !DILocation(line: 206, column: 23, scope: !1129, atomGroup: 326, atomRank: 1)
!1188 = !DILocation(line: 207, column: 53, scope: !1129, atomGroup: 327, atomRank: 2)
!1189 = !DILocation(line: 207, column: 9, scope: !1129)
!1190 = !DILocation(line: 207, column: 28, scope: !1129, atomGroup: 327, atomRank: 1)
!1191 = !DILocation(line: 208, column: 37, scope: !1129, atomGroup: 328, atomRank: 2)
!1192 = !DILocation(line: 209, column: 42, scope: !1129, atomGroup: 329, atomRank: 2)
!1193 = !DILocation(line: 210, column: 45, scope: !1129, atomGroup: 330, atomRank: 2)
!1194 = !DILocation(line: 210, column: 9, scope: !1129)
!1195 = !DILocation(line: 210, column: 24, scope: !1129, atomGroup: 330, atomRank: 1)
!1196 = !DILocation(line: 211, column: 55, scope: !1129, atomGroup: 331, atomRank: 2)
!1197 = !DILocation(line: 211, column: 9, scope: !1129)
!1198 = !DILocation(line: 211, column: 29, scope: !1129, atomGroup: 331, atomRank: 1)
!1199 = !DILocation(line: 200, column: 36, scope: !1129, atomGroup: 335, atomRank: 2)
!1200 = !DILocation(line: 201, column: 41, scope: !1129, atomGroup: 336, atomRank: 2)
!1201 = !DILocation(line: 202, column: 43, scope: !1129, atomGroup: 337, atomRank: 2)
!1202 = !DILocation(line: 202, column: 23, scope: !1129, atomGroup: 337, atomRank: 1)
!1203 = !DILocation(line: 203, column: 53, scope: !1129, atomGroup: 338, atomRank: 2)
!1204 = !DILocation(line: 203, column: 28, scope: !1129, atomGroup: 338, atomRank: 1)
!1205 = !DILocation(line: 204, column: 36, scope: !1129, atomGroup: 339, atomRank: 2)
!1206 = !DILocation(line: 205, column: 41, scope: !1129, atomGroup: 340, atomRank: 2)
!1207 = !DILocation(line: 206, column: 43, scope: !1129, atomGroup: 341, atomRank: 2)
!1208 = !DILocation(line: 206, column: 23, scope: !1129, atomGroup: 341, atomRank: 1)
!1209 = !DILocation(line: 207, column: 53, scope: !1129, atomGroup: 342, atomRank: 2)
!1210 = !DILocation(line: 207, column: 28, scope: !1129, atomGroup: 342, atomRank: 1)
!1211 = !DILocation(line: 208, column: 37, scope: !1129, atomGroup: 343, atomRank: 2)
!1212 = !DILocation(line: 209, column: 42, scope: !1129, atomGroup: 344, atomRank: 2)
!1213 = !DILocation(line: 210, column: 45, scope: !1129, atomGroup: 345, atomRank: 2)
!1214 = !DILocation(line: 210, column: 24, scope: !1129, atomGroup: 345, atomRank: 1)
!1215 = !DILocation(line: 211, column: 55, scope: !1129, atomGroup: 346, atomRank: 2)
!1216 = !DILocation(line: 211, column: 29, scope: !1129, atomGroup: 346, atomRank: 1)
!1217 = !DILocation(line: 213, column: 19, scope: !936)
!1218 = !DILocation(line: 213, column: 14, scope: !936)
!1219 = !DILocation(line: 213, column: 38, scope: !936)
!1220 = !DILocation(line: 213, column: 36, scope: !936, atomGroup: 60, atomRank: 2)
!1221 = distinct !DIAssignID()
!1222 = !DILocation(line: 214, column: 19, scope: !936)
!1223 = !DILocation(line: 214, column: 14, scope: !936)
!1224 = !DILocation(line: 214, column: 38, scope: !936)
!1225 = !DILocation(line: 214, column: 36, scope: !936, atomGroup: 61, atomRank: 2)
!1226 = distinct !DIAssignID()
!1227 = !DILocation(line: 215, column: 19, scope: !936)
!1228 = !DILocation(line: 215, column: 14, scope: !936)
!1229 = !DILocation(line: 215, column: 40, scope: !936)
!1230 = !DILocation(line: 215, column: 38, scope: !936, atomGroup: 62, atomRank: 2)
!1231 = distinct !DIAssignID()
!1232 = !DILocation(line: 216, column: 45, scope: !936)
!1233 = !DILocation(line: 216, column: 36, scope: !936, atomGroup: 63, atomRank: 2)
!1234 = !DILocation(line: 217, column: 45, scope: !936)
!1235 = !DILocation(line: 217, column: 36, scope: !936, atomGroup: 64, atomRank: 2)
!1236 = !DILocation(line: 218, column: 10, scope: !936)
!1237 = !DILocation(line: 218, column: 23, scope: !936, atomGroup: 65, atomRank: 1)
!1238 = !DILocation(line: 219, column: 35, scope: !936, atomGroup: 66, atomRank: 2)
!1239 = !DILocation(line: 219, column: 10, scope: !936)
!1240 = !DILocation(line: 219, column: 26, scope: !936, atomGroup: 66, atomRank: 1)
!1241 = !DILocation(line: 220, column: 28, scope: !936)
!1242 = !DILocation(line: 220, column: 61, scope: !936)
!1243 = !DILocation(line: 220, column: 52, scope: !936)
!1244 = !DILocation(line: 220, column: 66, scope: !936, atomGroup: 67, atomRank: 2)
!1245 = !DILocation(line: 220, column: 10, scope: !936)
!1246 = !DILocation(line: 220, column: 25, scope: !936, atomGroup: 67, atomRank: 1)
!1247 = !DILocation(line: 221, column: 19, scope: !936)
!1248 = !DILocation(line: 221, column: 14, scope: !936)
!1249 = !DILocation(line: 221, column: 39, scope: !936)
!1250 = !DILocation(line: 221, column: 37, scope: !936, atomGroup: 68, atomRank: 2)
!1251 = distinct !DIAssignID()
!1252 = !DILocation(line: 222, column: 19, scope: !936)
!1253 = !DILocation(line: 222, column: 14, scope: !936)
!1254 = !DILocation(line: 222, column: 39, scope: !936)
!1255 = !DILocation(line: 222, column: 37, scope: !936, atomGroup: 69, atomRank: 2)
!1256 = distinct !DIAssignID()
!1257 = !DILocation(line: 223, column: 19, scope: !936)
!1258 = !DILocation(line: 223, column: 14, scope: !936)
!1259 = !DILocation(line: 223, column: 41, scope: !936)
!1260 = !DILocation(line: 223, column: 39, scope: !936, atomGroup: 70, atomRank: 2)
!1261 = distinct !DIAssignID()
!1262 = !DILocation(line: 224, column: 46, scope: !936)
!1263 = !DILocation(line: 224, column: 37, scope: !936, atomGroup: 71, atomRank: 2)
!1264 = !DILocation(line: 225, column: 46, scope: !936)
!1265 = !DILocation(line: 225, column: 37, scope: !936, atomGroup: 72, atomRank: 2)
!1266 = !DILocation(line: 226, column: 10, scope: !936)
!1267 = !DILocation(line: 226, column: 24, scope: !936, atomGroup: 73, atomRank: 1)
!1268 = !DILocation(line: 227, column: 36, scope: !936, atomGroup: 74, atomRank: 2)
!1269 = !DILocation(line: 227, column: 10, scope: !936)
!1270 = !DILocation(line: 227, column: 27, scope: !936, atomGroup: 74, atomRank: 1)
!1271 = !DILocation(line: 228, column: 29, scope: !936)
!1272 = !DILocation(line: 228, column: 63, scope: !936)
!1273 = !DILocation(line: 228, column: 54, scope: !936)
!1274 = !DILocation(line: 228, column: 68, scope: !936, atomGroup: 75, atomRank: 2)
!1275 = !DILocation(line: 228, column: 10, scope: !936)
!1276 = !DILocation(line: 228, column: 26, scope: !936, atomGroup: 75, atomRank: 1)
!1277 = !DILocation(line: 229, column: 19, scope: !936)
!1278 = !DILocation(line: 229, column: 14, scope: !936)
!1279 = !DILocation(line: 229, column: 32, scope: !936)
!1280 = !DILocation(line: 229, column: 30, scope: !936, atomGroup: 76, atomRank: 2)
!1281 = distinct !DIAssignID()
!1282 = !DILocation(line: 230, column: 19, scope: !936)
!1283 = !DILocation(line: 230, column: 14, scope: !936)
!1284 = !DILocation(line: 230, column: 33, scope: !936)
!1285 = !DILocation(line: 230, column: 31, scope: !936, atomGroup: 77, atomRank: 2)
!1286 = distinct !DIAssignID()
!1287 = !DILocation(line: 231, column: 45, scope: !936)
!1288 = !DILocation(line: 231, column: 36, scope: !936)
!1289 = !DILocation(line: 231, column: 50, scope: !936, atomGroup: 78, atomRank: 2)
!1290 = !DILocation(line: 231, column: 10, scope: !936)
!1291 = !DILocation(line: 231, column: 17, scope: !936, atomGroup: 78, atomRank: 1)
!1292 = !DILocation(line: 232, column: 21, scope: !936)
!1293 = !DILocation(line: 232, column: 47, scope: !936)
!1294 = !DILocation(line: 232, column: 38, scope: !936)
!1295 = !DILocation(line: 232, column: 52, scope: !936, atomGroup: 79, atomRank: 2)
!1296 = !DILocation(line: 232, column: 10, scope: !936)
!1297 = !DILocation(line: 232, column: 18, scope: !936, atomGroup: 79, atomRank: 1)
!1298 = !DILocation(line: 233, column: 19, scope: !936)
!1299 = !DILocation(line: 233, column: 14, scope: !936)
!1300 = !DILocation(line: 233, column: 31, scope: !936)
!1301 = !DILocation(line: 233, column: 29, scope: !936, atomGroup: 80, atomRank: 2)
!1302 = distinct !DIAssignID()
!1303 = !DILocation(line: 234, column: 19, scope: !936)
!1304 = !DILocation(line: 234, column: 14, scope: !936)
!1305 = !DILocation(line: 234, column: 33, scope: !936)
!1306 = !DILocation(line: 234, column: 31, scope: !936, atomGroup: 81, atomRank: 2)
!1307 = distinct !DIAssignID()
!1308 = !DILocation(line: 235, column: 42, scope: !936)
!1309 = !DILocation(line: 235, column: 33, scope: !936, atomGroup: 82, atomRank: 2)
!1310 = !DILocation(line: 235, column: 10, scope: !936)
!1311 = !DILocation(line: 235, column: 16, scope: !936, atomGroup: 82, atomRank: 1)
!1312 = !DILocation(line: 236, column: 20, scope: !936)
!1313 = !DILocation(line: 236, column: 46, scope: !936)
!1314 = !DILocation(line: 236, column: 37, scope: !936, atomGroup: 83, atomRank: 2)
!1315 = !DILocation(line: 236, column: 10, scope: !936)
!1316 = !DILocation(line: 236, column: 18, scope: !936, atomGroup: 83, atomRank: 1)
!1317 = !DILocation(line: 237, column: 19, scope: !936)
!1318 = !DILocation(line: 237, column: 14, scope: !936)
!1319 = !DILocation(line: 237, column: 32, scope: !936)
!1320 = !DILocation(line: 237, column: 30, scope: !936, atomGroup: 84, atomRank: 2)
!1321 = distinct !DIAssignID()
!1322 = !DILocation(line: 238, column: 19, scope: !936)
!1323 = !DILocation(line: 238, column: 14, scope: !936)
!1324 = !DILocation(line: 238, column: 37, scope: !936)
!1325 = !DILocation(line: 238, column: 35, scope: !936, atomGroup: 85, atomRank: 2)
!1326 = distinct !DIAssignID()
!1327 = !DILocation(line: 239, column: 44, scope: !936)
!1328 = !DILocation(line: 239, column: 35, scope: !936, atomGroup: 86, atomRank: 2)
!1329 = !DILocation(line: 239, column: 10, scope: !936)
!1330 = !DILocation(line: 239, column: 17, scope: !936, atomGroup: 86, atomRank: 1)
!1331 = !DILocation(line: 240, column: 24, scope: !936)
!1332 = !DILocation(line: 240, column: 54, scope: !936)
!1333 = !DILocation(line: 240, column: 45, scope: !936, atomGroup: 87, atomRank: 2)
!1334 = !DILocation(line: 240, column: 10, scope: !936)
!1335 = !DILocation(line: 240, column: 22, scope: !936, atomGroup: 87, atomRank: 1)
!1336 = !DILocation(line: 241, column: 19, scope: !936)
!1337 = !DILocation(line: 241, column: 14, scope: !936)
!1338 = !DILocation(line: 241, column: 30, scope: !936)
!1339 = !DILocation(line: 241, column: 28, scope: !936, atomGroup: 88, atomRank: 2)
!1340 = distinct !DIAssignID()
!1341 = !DILocation(line: 242, column: 19, scope: !936)
!1342 = !DILocation(line: 242, column: 14, scope: !936)
!1343 = !DILocation(line: 242, column: 35, scope: !936)
!1344 = !DILocation(line: 242, column: 33, scope: !936, atomGroup: 89, atomRank: 2)
!1345 = distinct !DIAssignID()
!1346 = !DILocation(line: 243, column: 40, scope: !936)
!1347 = !DILocation(line: 243, column: 31, scope: !936, atomGroup: 90, atomRank: 2)
!1348 = !DILocation(line: 243, column: 10, scope: !936)
!1349 = !DILocation(line: 243, column: 15, scope: !936, atomGroup: 90, atomRank: 1)
!1350 = !DILocation(line: 244, column: 22, scope: !936)
!1351 = !DILocation(line: 244, column: 50, scope: !936)
!1352 = !DILocation(line: 244, column: 41, scope: !936, atomGroup: 91, atomRank: 2)
!1353 = !DILocation(line: 244, column: 10, scope: !936)
!1354 = !DILocation(line: 244, column: 20, scope: !936, atomGroup: 91, atomRank: 1)
!1355 = !DILocation(line: 245, column: 19, scope: !936)
!1356 = !DILocation(line: 245, column: 14, scope: !936)
!1357 = !DILocation(line: 245, column: 31, scope: !936)
!1358 = !DILocation(line: 245, column: 29, scope: !936, atomGroup: 92, atomRank: 2)
!1359 = distinct !DIAssignID()
!1360 = !DILocation(line: 246, column: 42, scope: !936)
!1361 = !DILocation(line: 246, column: 33, scope: !936, atomGroup: 93, atomRank: 2)
!1362 = !DILocation(line: 246, column: 10, scope: !936)
!1363 = !DILocation(line: 246, column: 16, scope: !936, atomGroup: 93, atomRank: 1)
!1364 = !DILocation(line: 247, column: 19, scope: !936)
!1365 = !DILocation(line: 247, column: 14, scope: !936)
!1366 = !DILocation(line: 247, column: 31, scope: !936)
!1367 = !DILocation(line: 247, column: 29, scope: !936, atomGroup: 94, atomRank: 2)
!1368 = distinct !DIAssignID()
!1369 = !DILocation(line: 248, column: 19, scope: !936)
!1370 = !DILocation(line: 248, column: 14, scope: !936)
!1371 = !DILocation(line: 248, column: 31, scope: !936)
!1372 = !DILocation(line: 248, column: 29, scope: !936, atomGroup: 95, atomRank: 2)
!1373 = distinct !DIAssignID()
!1374 = !DILocation(line: 249, column: 43, scope: !936)
!1375 = !DILocation(line: 249, column: 34, scope: !936)
!1376 = !DILocation(line: 249, column: 48, scope: !936, atomGroup: 96, atomRank: 2)
!1377 = !DILocation(line: 249, column: 10, scope: !936)
!1378 = !DILocation(line: 249, column: 16, scope: !936, atomGroup: 96, atomRank: 1)
!1379 = !DILocation(line: 250, column: 19, scope: !936)
!1380 = !DILocation(line: 250, column: 43, scope: !936)
!1381 = !DILocation(line: 250, column: 34, scope: !936)
!1382 = !DILocation(line: 250, column: 48, scope: !936, atomGroup: 97, atomRank: 2)
!1383 = !DILocation(line: 250, column: 10, scope: !936)
!1384 = !DILocation(line: 250, column: 16, scope: !936, atomGroup: 97, atomRank: 1)
!1385 = !DILocation(line: 251, column: 19, scope: !936)
!1386 = !DILocation(line: 251, column: 14, scope: !936)
!1387 = !DILocation(line: 251, column: 30, scope: !936)
!1388 = !DILocation(line: 251, column: 28, scope: !936, atomGroup: 98, atomRank: 2)
!1389 = distinct !DIAssignID()
!1390 = !DILocation(line: 252, column: 19, scope: !936)
!1391 = !DILocation(line: 252, column: 14, scope: !936)
!1392 = !DILocation(line: 252, column: 35, scope: !936)
!1393 = !DILocation(line: 252, column: 33, scope: !936, atomGroup: 99, atomRank: 2)
!1394 = distinct !DIAssignID()
!1395 = !DILocation(line: 253, column: 41, scope: !936)
!1396 = !DILocation(line: 253, column: 32, scope: !936)
!1397 = !DILocation(line: 253, column: 46, scope: !936, atomGroup: 100, atomRank: 2)
!1398 = !DILocation(line: 253, column: 10, scope: !936)
!1399 = !DILocation(line: 253, column: 15, scope: !936, atomGroup: 100, atomRank: 1)
!1400 = !DILocation(line: 254, column: 23, scope: !936)
!1401 = !DILocation(line: 254, column: 51, scope: !936)
!1402 = !DILocation(line: 254, column: 42, scope: !936)
!1403 = !DILocation(line: 254, column: 56, scope: !936, atomGroup: 101, atomRank: 2)
!1404 = !DILocation(line: 254, column: 10, scope: !936)
!1405 = !DILocation(line: 254, column: 20, scope: !936, atomGroup: 101, atomRank: 1)
!1406 = !DILocation(line: 255, column: 19, scope: !936)
!1407 = !DILocation(line: 255, column: 14, scope: !936)
!1408 = !DILocation(line: 255, column: 35, scope: !936)
!1409 = !DILocation(line: 255, column: 33, scope: !936, atomGroup: 102, atomRank: 2)
!1410 = distinct !DIAssignID()
!1411 = !DILocation(line: 256, column: 19, scope: !936)
!1412 = !DILocation(line: 256, column: 14, scope: !936)
!1413 = !DILocation(line: 256, column: 40, scope: !936)
!1414 = !DILocation(line: 256, column: 38, scope: !936, atomGroup: 103, atomRank: 2)
!1415 = distinct !DIAssignID()
!1416 = !DILocation(line: 257, column: 50, scope: !936)
!1417 = !DILocation(line: 257, column: 41, scope: !936, atomGroup: 104, atomRank: 2)
!1418 = !DILocation(line: 257, column: 10, scope: !936)
!1419 = !DILocation(line: 257, column: 20, scope: !936, atomGroup: 104, atomRank: 1)
!1420 = !DILocation(line: 258, column: 27, scope: !936)
!1421 = !DILocation(line: 258, column: 60, scope: !936)
!1422 = !DILocation(line: 258, column: 51, scope: !936, atomGroup: 105, atomRank: 2)
!1423 = !DILocation(line: 258, column: 10, scope: !936)
!1424 = !DILocation(line: 258, column: 25, scope: !936, atomGroup: 105, atomRank: 1)
!1425 = !DILocation(line: 259, column: 19, scope: !936)
!1426 = !DILocation(line: 259, column: 14, scope: !936)
!1427 = !DILocation(line: 259, column: 33, scope: !936)
!1428 = !DILocation(line: 259, column: 31, scope: !936, atomGroup: 106, atomRank: 2)
!1429 = distinct !DIAssignID()
!1430 = !DILocation(line: 260, column: 46, scope: !936)
!1431 = !DILocation(line: 260, column: 37, scope: !936, atomGroup: 107, atomRank: 2)
!1432 = !DILocation(line: 260, column: 10, scope: !936)
!1433 = !DILocation(line: 260, column: 18, scope: !936, atomGroup: 107, atomRank: 1)
!1434 = !DILocation(line: 261, column: 19, scope: !936)
!1435 = !DILocation(line: 261, column: 14, scope: !936)
!1436 = !DILocation(line: 261, column: 29, scope: !936)
!1437 = !DILocation(line: 261, column: 27, scope: !936, atomGroup: 108, atomRank: 2)
!1438 = distinct !DIAssignID()
!1439 = !DILocation(line: 262, column: 19, scope: !936)
!1440 = !DILocation(line: 262, column: 14, scope: !936)
!1441 = !DILocation(line: 262, column: 34, scope: !936)
!1442 = !DILocation(line: 262, column: 32, scope: !936, atomGroup: 109, atomRank: 2)
!1443 = distinct !DIAssignID()
!1444 = !DILocation(line: 263, column: 39, scope: !936)
!1445 = !DILocation(line: 263, column: 30, scope: !936)
!1446 = !DILocation(line: 263, column: 44, scope: !936, atomGroup: 110, atomRank: 2)
!1447 = !DILocation(line: 263, column: 10, scope: !936)
!1448 = !DILocation(line: 263, column: 14, scope: !936, atomGroup: 110, atomRank: 1)
!1449 = !DILocation(line: 264, column: 22, scope: !936)
!1450 = !DILocation(line: 264, column: 49, scope: !936)
!1451 = !DILocation(line: 264, column: 40, scope: !936)
!1452 = !DILocation(line: 264, column: 54, scope: !936, atomGroup: 111, atomRank: 2)
!1453 = !DILocation(line: 264, column: 10, scope: !936)
!1454 = !DILocation(line: 264, column: 19, scope: !936, atomGroup: 111, atomRank: 1)
!1455 = !DILocation(line: 265, column: 19, scope: !936)
!1456 = !DILocation(line: 265, column: 14, scope: !936)
!1457 = !DILocation(line: 265, column: 30, scope: !936)
!1458 = !DILocation(line: 265, column: 28, scope: !936, atomGroup: 112, atomRank: 2)
!1459 = distinct !DIAssignID()
!1460 = !DILocation(line: 266, column: 19, scope: !936)
!1461 = !DILocation(line: 266, column: 14, scope: !936)
!1462 = !DILocation(line: 266, column: 35, scope: !936)
!1463 = !DILocation(line: 266, column: 33, scope: !936, atomGroup: 113, atomRank: 2)
!1464 = distinct !DIAssignID()
!1465 = !DILocation(line: 267, column: 41, scope: !936)
!1466 = !DILocation(line: 267, column: 32, scope: !936)
!1467 = !DILocation(line: 267, column: 46, scope: !936, atomGroup: 114, atomRank: 2)
!1468 = !DILocation(line: 267, column: 10, scope: !936)
!1469 = !DILocation(line: 267, column: 15, scope: !936, atomGroup: 114, atomRank: 1)
!1470 = !DILocation(line: 268, column: 23, scope: !936)
!1471 = !DILocation(line: 268, column: 51, scope: !936)
!1472 = !DILocation(line: 268, column: 42, scope: !936)
!1473 = !DILocation(line: 268, column: 56, scope: !936, atomGroup: 115, atomRank: 2)
!1474 = !DILocation(line: 268, column: 10, scope: !936)
!1475 = !DILocation(line: 268, column: 20, scope: !936, atomGroup: 115, atomRank: 1)
!1476 = !DILocation(line: 269, column: 19, scope: !936)
!1477 = !DILocation(line: 269, column: 14, scope: !936)
!1478 = !DILocation(line: 269, column: 31, scope: !936)
!1479 = !DILocation(line: 269, column: 29, scope: !936, atomGroup: 116, atomRank: 2)
!1480 = distinct !DIAssignID()
!1481 = !DILocation(line: 270, column: 19, scope: !936)
!1482 = !DILocation(line: 270, column: 14, scope: !936)
!1483 = !DILocation(line: 270, column: 36, scope: !936)
!1484 = !DILocation(line: 270, column: 34, scope: !936, atomGroup: 117, atomRank: 2)
!1485 = distinct !DIAssignID()
!1486 = !DILocation(line: 271, column: 43, scope: !936)
!1487 = !DILocation(line: 271, column: 34, scope: !936)
!1488 = !DILocation(line: 271, column: 48, scope: !936, atomGroup: 118, atomRank: 2)
!1489 = !DILocation(line: 271, column: 10, scope: !936)
!1490 = !DILocation(line: 271, column: 16, scope: !936, atomGroup: 118, atomRank: 1)
!1491 = !DILocation(line: 272, column: 24, scope: !936)
!1492 = !DILocation(line: 272, column: 53, scope: !936)
!1493 = !DILocation(line: 272, column: 44, scope: !936)
!1494 = !DILocation(line: 272, column: 58, scope: !936, atomGroup: 119, atomRank: 2)
!1495 = !DILocation(line: 272, column: 10, scope: !936)
!1496 = !DILocation(line: 272, column: 21, scope: !936, atomGroup: 119, atomRank: 1)
!1497 = !DILocation(line: 273, column: 1, scope: !936)
!1498 = !DILocation(line: 273, column: 1, scope: !936, atomGroup: 120, atomRank: 1)
!1499 = !DISubprogram(name: "Vec4_Sub", scope: !315, file: !315, line: 26, type: !1500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1500 = !DISubroutineType(types: !1501)
!1501 = !{null, !935, !935, !935}
!1502 = !DISubprogram(name: "Vec4_Scale", scope: !315, file: !315, line: 28, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1503 = !DISubroutineType(types: !1504)
!1504 = !{null, !935, !935, !16}
!1505 = !DISubprogram(name: "Vec4_Add", scope: !315, file: !315, line: 24, type: !1500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = distinct !DISubprogram(name: "EftPtcl_AllocPtcl", scope: !315, file: !315, line: 277, type: !1507, scopeLine: 277, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1510, keyInstructions: true)
!1507 = !DISubroutineType(types: !1508)
!1508 = !{!1509, !318}
!1509 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !502, size: 64)
!1510 = !{!1511, !1512, !1513, !1514}
!1511 = !DILocalVariable(name: "w", arg: 1, scope: !1506, file: !315, line: 277, type: !318)
!1512 = !DILocalVariable(name: "p", scope: !1506, file: !315, line: 278, type: !501)
!1513 = !DILocalVariable(name: "i", scope: !1506, file: !315, line: 279, type: !76)
!1514 = !DILocalVariable(name: "n", scope: !1506, file: !315, line: 280, type: !76)
!1515 = !DILocation(line: 0, scope: !1506)
!1516 = !DILocation(line: 282, column: 9, scope: !1506)
!1517 = !DILocation(line: 282, column: 19, scope: !1506)
!1518 = !DILocation(line: 282, column: 19, scope: !1506, atomGroup: 2, atomRank: 2)
!1519 = !DILocation(line: 283, column: 5, scope: !1506, atomGroup: 177, atomRank: 1)
!1520 = !DILocation(line: 284, column: 13, scope: !1521)
!1521 = distinct !DILexicalBlock(scope: !1522, file: !315, line: 284, column: 13)
!1522 = distinct !DILexicalBlock(scope: !1523, file: !315, line: 283, column: 31)
!1523 = distinct !DILexicalBlock(scope: !1506, file: !315, line: 283, column: 5)
!1524 = !DILocation(line: 284, column: 31, scope: !1521)
!1525 = !DILocation(line: 284, column: 37, scope: !1521, atomGroup: 6, atomRank: 2)
!1526 = !DILocation(line: 284, column: 37, scope: !1521, atomGroup: 6, atomRank: 1)
!1527 = !DILocation(line: 286, column: 20, scope: !1528)
!1528 = distinct !DILexicalBlock(scope: !1521, file: !315, line: 284, column: 43)
!1529 = !DILocation(line: 286, column: 13, scope: !1528)
!1530 = !DILocation(line: 287, column: 32, scope: !1528, atomGroup: 8, atomRank: 2)
!1531 = !DILocation(line: 287, column: 13, scope: !1528)
!1532 = !DILocation(line: 287, column: 23, scope: !1528)
!1533 = !DILocation(line: 287, column: 28, scope: !1528, atomGroup: 8, atomRank: 1)
!1534 = !DILocation(line: 288, column: 17, scope: !1535)
!1535 = distinct !DILexicalBlock(scope: !1528, file: !315, line: 288, column: 17)
!1536 = !DILocation(line: 288, column: 27, scope: !1535)
!1537 = !DILocation(line: 288, column: 32, scope: !1535, atomGroup: 9, atomRank: 2)
!1538 = !DILocation(line: 288, column: 32, scope: !1535, atomGroup: 9, atomRank: 1)
!1539 = !DILocation(line: 289, column: 32, scope: !1540, atomGroup: 10, atomRank: 1)
!1540 = distinct !DILexicalBlock(scope: !1535, file: !315, line: 288, column: 40)
!1541 = !DILocation(line: 291, column: 13, scope: !1528)
!1542 = !DILocation(line: 290, column: 13, scope: !1540)
!1543 = !DILocation(line: 294, column: 10, scope: !1522, atomGroup: 13, atomRank: 2)
!1544 = !DILocation(line: 295, column: 15, scope: !1545, atomGroup: 14, atomRank: 2)
!1545 = distinct !DILexicalBlock(scope: !1522, file: !315, line: 295, column: 13)
!1546 = !DILocation(line: 295, column: 15, scope: !1545, atomGroup: 14, atomRank: 1)
!1547 = !DILocation(line: 284, column: 37, scope: !1521, atomGroup: 350, atomRank: 2)
!1548 = !DILocation(line: 284, column: 37, scope: !1521, atomGroup: 350, atomRank: 1)
!1549 = !DILocation(line: 294, column: 10, scope: !1522, atomGroup: 351, atomRank: 2)
!1550 = !DILocation(line: 295, column: 15, scope: !1545, atomGroup: 352, atomRank: 2)
!1551 = !DILocation(line: 295, column: 15, scope: !1545, atomGroup: 352, atomRank: 1)
!1552 = !DILocation(line: 283, column: 27, scope: !1523, atomGroup: 353, atomRank: 2)
!1553 = !DILocation(line: 283, column: 19, scope: !1523, atomGroup: 354, atomRank: 1)
!1554 = !DILocation(line: 283, column: 5, scope: !1506, atomGroup: 355, atomRank: 1)
!1555 = distinct !{!1555, !1556, !1557}
!1556 = !DILocation(line: 283, column: 5, scope: !1506)
!1557 = !DILocation(line: 298, column: 5, scope: !1506)
!1558 = !DILocation(line: 291, column: 23, scope: !1528)
!1559 = !DILocation(line: 291, column: 27, scope: !1528)
!1560 = !DILocation(line: 291, column: 27, scope: !1528, atomGroup: 11, atomRank: 2)
!1561 = !DILocation(line: 291, column: 27, scope: !1528, atomGroup: 11, atomRank: 1)
!1562 = !DILocation(line: 299, column: 11, scope: !1563, atomGroup: 18, atomRank: 2)
!1563 = distinct !DILexicalBlock(scope: !1506, file: !315, line: 299, column: 9)
!1564 = !DILocation(line: 299, column: 11, scope: !1563, atomGroup: 18, atomRank: 1)
!1565 = !DILocation(line: 300, column: 16, scope: !1566)
!1566 = distinct !DILexicalBlock(scope: !1567, file: !315, line: 300, column: 13)
!1567 = distinct !DILexicalBlock(scope: !1563, file: !315, line: 299, column: 17)
!1568 = !DILocation(line: 300, column: 21, scope: !1566, atomGroup: 19, atomRank: 2)
!1569 = !DILocation(line: 300, column: 21, scope: !1566, atomGroup: 19, atomRank: 1)
!1570 = !DILocation(line: 301, column: 21, scope: !1571, atomGroup: 20, atomRank: 1)
!1571 = distinct !DILexicalBlock(scope: !1566, file: !315, line: 300, column: 27)
!1572 = !DILocation(line: 302, column: 9, scope: !1571)
!1573 = !DILocation(line: 303, column: 16, scope: !1574)
!1574 = distinct !DILexicalBlock(scope: !1567, file: !315, line: 303, column: 13)
!1575 = !DILocation(line: 303, column: 21, scope: !1574, atomGroup: 21, atomRank: 2)
!1576 = !DILocation(line: 303, column: 21, scope: !1574, atomGroup: 21, atomRank: 1)
!1577 = !DILocation(line: 306, column: 16, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1574, file: !315, line: 305, column: 16)
!1579 = !DILocation(line: 306, column: 21, scope: !1578, atomGroup: 23, atomRank: 1)
!1580 = !DILocation(line: 307, column: 16, scope: !1578)
!1581 = !DILocation(line: 307, column: 22, scope: !1578)
!1582 = !DILocation(line: 307, column: 27, scope: !1578, atomGroup: 24, atomRank: 1)
!1583 = !DILocation(line: 0, scope: !1574)
!1584 = !DILocation(line: 311, column: 12, scope: !1506, atomGroup: 27, atomRank: 2)
!1585 = !DILocation(line: 311, column: 5, scope: !1506, atomGroup: 27, atomRank: 1)
!1586 = !DISubprogram(name: "memset", scope: !315, file: !315, line: 20, type: !1587, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1587 = !DISubroutineType(types: !1588)
!1588 = !{!299, !299, !76, !230}
!1589 = distinct !DISubprogram(name: "EftPtcl_UnlinkPtcl", scope: !315, file: !315, line: 315, type: !1590, scopeLine: 315, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1592, keyInstructions: true)
!1590 = !DISubroutineType(types: !1591)
!1591 = !{null, !318, !1509}
!1592 = !{!1593, !1594}
!1593 = !DILocalVariable(name: "w", arg: 1, scope: !1589, file: !315, line: 315, type: !318)
!1594 = !DILocalVariable(name: "p", arg: 2, scope: !1589, file: !315, line: 315, type: !1509)
!1595 = !DILocation(line: 0, scope: !1589)
!1596 = !DILocation(line: 316, column: 12, scope: !1597)
!1597 = distinct !DILexicalBlock(scope: !1589, file: !315, line: 316, column: 9)
!1598 = !DILocation(line: 316, column: 17, scope: !1597, atomGroup: 1, atomRank: 2)
!1599 = !DILocation(line: 0, scope: !1597)
!1600 = !DILocation(line: 316, column: 17, scope: !1597, atomGroup: 1, atomRank: 1)
!1601 = !DILocation(line: 317, column: 18, scope: !1602)
!1602 = distinct !DILexicalBlock(scope: !1597, file: !315, line: 316, column: 23)
!1603 = !DILocation(line: 317, column: 23, scope: !1602, atomGroup: 2, atomRank: 1)
!1604 = !DILocation(line: 318, column: 5, scope: !1602)
!1605 = !DILocation(line: 319, column: 12, scope: !1606)
!1606 = distinct !DILexicalBlock(scope: !1597, file: !315, line: 318, column: 12)
!1607 = !DILocation(line: 319, column: 17, scope: !1606, atomGroup: 3, atomRank: 1)
!1608 = !DILocation(line: 321, column: 17, scope: !1609, atomGroup: 4, atomRank: 2)
!1609 = distinct !DILexicalBlock(scope: !1589, file: !315, line: 321, column: 9)
!1610 = !DILocation(line: 0, scope: !1609)
!1611 = !DILocation(line: 321, column: 17, scope: !1609, atomGroup: 4, atomRank: 1)
!1612 = !DILocation(line: 322, column: 18, scope: !1613)
!1613 = distinct !DILexicalBlock(scope: !1609, file: !315, line: 321, column: 23)
!1614 = !DILocation(line: 322, column: 23, scope: !1613, atomGroup: 5, atomRank: 1)
!1615 = !DILocation(line: 323, column: 5, scope: !1613)
!1616 = !DILocation(line: 324, column: 12, scope: !1617)
!1617 = distinct !DILexicalBlock(scope: !1609, file: !315, line: 323, column: 12)
!1618 = !DILocation(line: 324, column: 17, scope: !1617, atomGroup: 6, atomRank: 1)
!1619 = !DILocation(line: 326, column: 5, scope: !1589)
!1620 = !DILocation(line: 326, column: 15, scope: !1589)
!1621 = !DILocation(line: 326, column: 19, scope: !1589)
!1622 = !DILocation(line: 326, column: 19, scope: !1589, atomGroup: 7, atomRank: 2)
!1623 = !DILocation(line: 326, column: 19, scope: !1589, atomGroup: 7, atomRank: 1)
!1624 = !DILocation(line: 327, column: 1, scope: !1589, atomGroup: 8, atomRank: 1)
!1625 = distinct !DISubprogram(name: "EftPtcl_FreePtcls", scope: !315, file: !315, line: 330, type: !937, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1626, keyInstructions: true)
!1626 = !{!1627, !1628, !1629}
!1627 = !DILocalVariable(name: "w", arg: 1, scope: !1625, file: !315, line: 330, type: !318)
!1628 = !DILocalVariable(name: "p", scope: !1625, file: !315, line: 331, type: !501)
!1629 = !DILocalVariable(name: "next", scope: !1625, file: !315, line: 332, type: !501)
!1630 = !DILocation(line: 0, scope: !1625)
!1631 = !DILocation(line: 334, column: 12, scope: !1625)
!1632 = !DILocation(line: 334, column: 12, scope: !1625, atomGroup: 1, atomRank: 2)
!1633 = !DILocation(line: 335, column: 11, scope: !1634, atomGroup: 2, atomRank: 2)
!1634 = distinct !DILexicalBlock(scope: !1625, file: !315, line: 335, column: 9)
!1635 = !DILocation(line: 335, column: 11, scope: !1634, atomGroup: 2, atomRank: 1)
!1636 = !DILocation(line: 337, column: 16, scope: !1637)
!1637 = distinct !DILexicalBlock(scope: !1638, file: !315, line: 336, column: 12)
!1638 = distinct !DILexicalBlock(scope: !1634, file: !315, line: 335, column: 17)
!1639 = !DILocation(line: 337, column: 22, scope: !1637, atomGroup: 3, atomRank: 1)
!1640 = !DILocation(line: 338, column: 13, scope: !1637)
!1641 = !DILocation(line: 338, column: 23, scope: !1637)
!1642 = !DILocation(line: 338, column: 27, scope: !1637)
!1643 = !DILocation(line: 338, column: 27, scope: !1637, atomGroup: 4, atomRank: 2)
!1644 = !DILocation(line: 338, column: 27, scope: !1637, atomGroup: 4, atomRank: 1)
!1645 = !DILocation(line: 339, column: 23, scope: !1637)
!1646 = !DILocation(line: 339, column: 23, scope: !1637, atomGroup: 5, atomRank: 2)
!1647 = !DILocation(line: 341, column: 23, scope: !1638, atomGroup: 7, atomRank: 1)
!1648 = !DILocation(line: 341, column: 9, scope: !1637, atomGroup: 8, atomRank: 1)
!1649 = distinct !{!1649, !1650, !1651}
!1650 = !DILocation(line: 336, column: 9, scope: !1638)
!1651 = !DILocation(line: 341, column: 27, scope: !1638)
!1652 = !DILocation(line: 343, column: 13, scope: !1625, atomGroup: 9, atomRank: 1)
!1653 = !DILocation(line: 344, column: 8, scope: !1625)
!1654 = !DILocation(line: 344, column: 13, scope: !1625, atomGroup: 10, atomRank: 1)
!1655 = !DILocation(line: 345, column: 1, scope: !1625, atomGroup: 11, atomRank: 1)
!1656 = distinct !DISubprogram(name: "EftPtcl_Spawn", scope: !315, file: !315, line: 350, type: !1657, scopeLine: 350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1659, keyInstructions: true)
!1657 = !DISubroutineType(types: !1658)
!1658 = !{!76, !318, !318, !76}
!1659 = !{!1660, !1661, !1662, !1663, !1664, !1665, !1666, !1667, !1668, !1669, !1670, !1671, !1672, !1673, !1674, !1675, !1676, !1677, !1678, !1679, !1683, !1684, !1685}
!1660 = !DILocalVariable(name: "w", arg: 1, scope: !1656, file: !315, line: 350, type: !318)
!1661 = !DILocalVariable(name: "w2", arg: 2, scope: !1656, file: !315, line: 350, type: !318)
!1662 = !DILocalVariable(name: "count", arg: 3, scope: !1656, file: !315, line: 350, type: !76)
!1663 = !DILocalVariable(name: "m", scope: !1656, file: !315, line: 351, type: !493)
!1664 = !DILocalVariable(name: "tmp", scope: !1656, file: !315, line: 352, type: !328)
!1665 = !DILocalVariable(name: "step", scope: !1656, file: !315, line: 353, type: !328)
!1666 = !DILocalVariable(name: "cur", scope: !1656, file: !315, line: 354, type: !948)
!1667 = !DILocalVariable(name: "def", scope: !1656, file: !315, line: 355, type: !359)
!1668 = !DILocalVariable(name: "n", scope: !1656, file: !315, line: 356, type: !76)
!1669 = !DILocalVariable(name: "p", scope: !1656, file: !315, line: 357, type: !501)
!1670 = !DILocalVariable(name: "a", scope: !1656, file: !315, line: 358, type: !16)
!1671 = !DILocalVariable(name: "t", scope: !1656, file: !315, line: 359, type: !16)
!1672 = !DILocalVariable(name: "d", scope: !1656, file: !315, line: 360, type: !16)
!1673 = !DILocalVariable(name: "spd", scope: !1656, file: !315, line: 361, type: !16)
!1674 = !DILocalVariable(name: "k", scope: !1656, file: !315, line: 362, type: !16)
!1675 = !DILocalVariable(name: "from", scope: !1656, file: !315, line: 363, type: !16)
!1676 = !DILocalVariable(name: "to", scope: !1656, file: !315, line: 364, type: !16)
!1677 = !DILocalVariable(name: "life", scope: !1656, file: !315, line: 365, type: !16)
!1678 = !DILocalVariable(name: "i", scope: !1656, file: !315, line: 366, type: !76)
!1679 = !DILocalVariable(name: "__r2l1", scope: !1680, file: !315, line: 455, type: !12)
!1680 = distinct !DILexicalBlock(scope: !1681, file: !315, line: 455, column: 14)
!1681 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 437, column: 34)
!1682 = distinct !DILexicalBlock(scope: !1656, file: !315, line: 368, column: 19)
!1683 = !DILocalVariable(name: "__r2l2", scope: !1680, file: !315, line: 455, type: !6)
!1684 = !DILocalVariable(name: "__r2l3", scope: !1680, file: !315, line: 455, type: !6)
!1685 = !DILocalVariable(name: "__r2l4", scope: !1680, file: !315, line: 455, type: !6)
!1686 = distinct !DIAssignID()
!1687 = !DILocation(line: 0, scope: !1656)
!1688 = distinct !DIAssignID()
!1689 = distinct !DIAssignID()
!1690 = !DILocation(line: 351, column: 5, scope: !1656)
!1691 = !DILocation(line: 352, column: 5, scope: !1656)
!1692 = !DILocation(line: 353, column: 5, scope: !1656)
!1693 = !DILocation(line: 354, column: 44, scope: !1656, atomGroup: 1, atomRank: 3)
!1694 = !DILocation(line: 354, column: 40, scope: !1656, atomGroup: 1, atomRank: 2)
!1695 = !DILocation(line: 355, column: 48, scope: !1656)
!1696 = !DILocation(line: 355, column: 48, scope: !1656, atomGroup: 2, atomRank: 2)
!1697 = !DILocation(line: 368, column: 14, scope: !1656, atomGroup: 184, atomRank: 1)
!1698 = !DILocation(line: 368, column: 5, scope: !1656, atomGroup: 185, atomRank: 1)
!1699 = !DILocation(line: 0, scope: !1506, inlinedAt: !1700)
!1700 = distinct !DILocation(line: 369, column: 13, scope: !1682)
!1701 = !DILocation(line: 282, column: 9, scope: !1506, inlinedAt: !1700)
!1702 = !DILocation(line: 282, column: 19, scope: !1506, inlinedAt: !1700)
!1703 = !DILocation(line: 282, column: 19, scope: !1506, inlinedAt: !1700, atomGroup: 2, atomRank: 2)
!1704 = !DILocation(line: 283, column: 5, scope: !1506, inlinedAt: !1700, atomGroup: 177, atomRank: 1)
!1705 = !DILocation(line: 284, column: 13, scope: !1521, inlinedAt: !1700)
!1706 = !DILocation(line: 284, column: 31, scope: !1521, inlinedAt: !1700)
!1707 = !DILocation(line: 284, column: 37, scope: !1521, inlinedAt: !1700, atomGroup: 6, atomRank: 2)
!1708 = !DILocation(line: 284, column: 37, scope: !1521, inlinedAt: !1700, atomGroup: 6, atomRank: 1)
!1709 = !DILocation(line: 286, column: 20, scope: !1528, inlinedAt: !1700)
!1710 = !DILocation(line: 286, column: 13, scope: !1528, inlinedAt: !1700)
!1711 = !DILocation(line: 287, column: 32, scope: !1528, inlinedAt: !1700, atomGroup: 8, atomRank: 2)
!1712 = !DILocation(line: 287, column: 13, scope: !1528, inlinedAt: !1700)
!1713 = !DILocation(line: 287, column: 23, scope: !1528, inlinedAt: !1700)
!1714 = !DILocation(line: 287, column: 28, scope: !1528, inlinedAt: !1700, atomGroup: 8, atomRank: 1)
!1715 = !DILocation(line: 288, column: 17, scope: !1535, inlinedAt: !1700)
!1716 = !DILocation(line: 288, column: 27, scope: !1535, inlinedAt: !1700)
!1717 = !DILocation(line: 288, column: 32, scope: !1535, inlinedAt: !1700, atomGroup: 9, atomRank: 2)
!1718 = !DILocation(line: 288, column: 32, scope: !1535, inlinedAt: !1700, atomGroup: 9, atomRank: 1)
!1719 = !DILocation(line: 289, column: 32, scope: !1540, inlinedAt: !1700, atomGroup: 10, atomRank: 1)
!1720 = !DILocation(line: 291, column: 13, scope: !1528, inlinedAt: !1700)
!1721 = !DILocation(line: 290, column: 13, scope: !1540, inlinedAt: !1700)
!1722 = !DILocation(line: 294, column: 10, scope: !1522, inlinedAt: !1700, atomGroup: 13, atomRank: 2)
!1723 = !DILocation(line: 295, column: 15, scope: !1545, inlinedAt: !1700, atomGroup: 14, atomRank: 2)
!1724 = !DILocation(line: 295, column: 15, scope: !1545, inlinedAt: !1700, atomGroup: 14, atomRank: 1)
!1725 = !DILocation(line: 284, column: 37, scope: !1521, inlinedAt: !1700, atomGroup: 356, atomRank: 2)
!1726 = !DILocation(line: 284, column: 37, scope: !1521, inlinedAt: !1700, atomGroup: 356, atomRank: 1)
!1727 = !DILocation(line: 294, column: 10, scope: !1522, inlinedAt: !1700, atomGroup: 357, atomRank: 2)
!1728 = !DILocation(line: 295, column: 15, scope: !1545, inlinedAt: !1700, atomGroup: 358, atomRank: 2)
!1729 = !DILocation(line: 295, column: 15, scope: !1545, inlinedAt: !1700, atomGroup: 358, atomRank: 1)
!1730 = !DILocation(line: 283, column: 27, scope: !1523, inlinedAt: !1700, atomGroup: 359, atomRank: 2)
!1731 = !DILocation(line: 283, column: 19, scope: !1523, inlinedAt: !1700, atomGroup: 360, atomRank: 1)
!1732 = !DILocation(line: 283, column: 5, scope: !1506, inlinedAt: !1700, atomGroup: 361, atomRank: 1)
!1733 = distinct !{!1733, !1734, !1735}
!1734 = !DILocation(line: 283, column: 5, scope: !1506, inlinedAt: !1700)
!1735 = !DILocation(line: 298, column: 5, scope: !1506, inlinedAt: !1700)
!1736 = !DILocation(line: 291, column: 23, scope: !1528, inlinedAt: !1700)
!1737 = !DILocation(line: 291, column: 27, scope: !1528, inlinedAt: !1700)
!1738 = !DILocation(line: 291, column: 27, scope: !1528, inlinedAt: !1700, atomGroup: 11, atomRank: 2)
!1739 = !DILocation(line: 291, column: 27, scope: !1528, inlinedAt: !1700, atomGroup: 11, atomRank: 1)
!1740 = !DILocation(line: 299, column: 11, scope: !1563, inlinedAt: !1700, atomGroup: 18, atomRank: 2)
!1741 = !DILocation(line: 299, column: 11, scope: !1563, inlinedAt: !1700, atomGroup: 18, atomRank: 1)
!1742 = !DILocation(line: 300, column: 16, scope: !1566, inlinedAt: !1700)
!1743 = !DILocation(line: 300, column: 21, scope: !1566, inlinedAt: !1700, atomGroup: 19, atomRank: 2)
!1744 = !DILocation(line: 300, column: 21, scope: !1566, inlinedAt: !1700, atomGroup: 19, atomRank: 1)
!1745 = !DILocation(line: 301, column: 21, scope: !1571, inlinedAt: !1700, atomGroup: 20, atomRank: 1)
!1746 = !DILocation(line: 302, column: 9, scope: !1571, inlinedAt: !1700)
!1747 = !DILocation(line: 303, column: 16, scope: !1574, inlinedAt: !1700)
!1748 = !DILocation(line: 303, column: 21, scope: !1574, inlinedAt: !1700, atomGroup: 21, atomRank: 2)
!1749 = !DILocation(line: 303, column: 21, scope: !1574, inlinedAt: !1700, atomGroup: 21, atomRank: 1)
!1750 = !DILocation(line: 306, column: 16, scope: !1578, inlinedAt: !1700)
!1751 = !DILocation(line: 306, column: 21, scope: !1578, inlinedAt: !1700, atomGroup: 23, atomRank: 1)
!1752 = !DILocation(line: 307, column: 16, scope: !1578, inlinedAt: !1700)
!1753 = !DILocation(line: 307, column: 22, scope: !1578, inlinedAt: !1700)
!1754 = !DILocation(line: 307, column: 27, scope: !1578, inlinedAt: !1700, atomGroup: 24, atomRank: 1)
!1755 = !DILocation(line: 0, scope: !1574, inlinedAt: !1700)
!1756 = !DILocation(line: 373, column: 18, scope: !1682)
!1757 = !DILocation(line: 373, column: 18, scope: !1682, atomGroup: 9, atomRank: 2)
!1758 = !DILocation(line: 373, column: 18, scope: !1682, atomGroup: 9, atomRank: 1)
!1759 = !DILocation(line: 374, column: 21, scope: !1682)
!1760 = !DILocation(line: 374, column: 33, scope: !1682)
!1761 = !DILocation(line: 374, column: 51, scope: !1682)
!1762 = !DILocation(line: 374, column: 46, scope: !1682)
!1763 = !DILocation(line: 374, column: 63, scope: !1682)
!1764 = !DILocation(line: 374, column: 43, scope: !1682)
!1765 = !DILocation(line: 374, column: 26, scope: !1682, atomGroup: 10, atomRank: 2)
!1766 = !DILocation(line: 375, column: 12, scope: !1682)
!1767 = !DILocation(line: 375, column: 16, scope: !1682, atomGroup: 11, atomRank: 1)
!1768 = !DILocation(line: 376, column: 12, scope: !1682)
!1769 = !DILocation(line: 376, column: 17, scope: !1682, atomGroup: 12, atomRank: 1)
!1770 = !DILocation(line: 377, column: 35, scope: !1682)
!1771 = !DILocation(line: 377, column: 28, scope: !1682, atomGroup: 13, atomRank: 2)
!1772 = !DILocation(line: 377, column: 12, scope: !1682)
!1773 = !DILocation(line: 377, column: 18, scope: !1682, atomGroup: 13, atomRank: 1)
!1774 = !DILocation(line: 378, column: 39, scope: !1682)
!1775 = !DILocation(line: 378, column: 32, scope: !1682, atomGroup: 14, atomRank: 2)
!1776 = !DILocation(line: 378, column: 12, scope: !1682)
!1777 = !DILocation(line: 379, column: 26, scope: !1778, atomGroup: 15, atomRank: 2)
!1778 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 379, column: 13)
!1779 = !DILocation(line: 379, column: 26, scope: !1778, atomGroup: 15, atomRank: 1)
!1780 = !DILocation(line: 0, scope: !1682)
!1781 = !DILocation(line: 382, column: 18, scope: !1782)
!1782 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 382, column: 13)
!1783 = !DILocation(line: 382, column: 24, scope: !1782)
!1784 = !DILocation(line: 382, column: 24, scope: !1782, atomGroup: 17, atomRank: 2)
!1785 = !DILocation(line: 382, column: 24, scope: !1782, atomGroup: 17, atomRank: 1)
!1786 = !DILocation(line: 383, column: 19, scope: !1787)
!1787 = distinct !DILexicalBlock(scope: !1788, file: !315, line: 383, column: 17)
!1788 = distinct !DILexicalBlock(scope: !1782, file: !315, line: 382, column: 32)
!1789 = !DILocation(line: 383, column: 31, scope: !1787)
!1790 = !DILocation(line: 383, column: 31, scope: !1787, atomGroup: 18, atomRank: 2)
!1791 = !DILocation(line: 383, column: 17, scope: !1787, atomGroup: 18, atomRank: 1)
!1792 = !DILocation(line: 384, column: 26, scope: !1793)
!1793 = distinct !DILexicalBlock(scope: !1787, file: !315, line: 383, column: 37)
!1794 = !DILocation(line: 384, column: 26, scope: !1793, atomGroup: 19, atomRank: 2)
!1795 = !DILocation(line: 384, column: 26, scope: !1793, atomGroup: 19, atomRank: 1)
!1796 = !DILocation(line: 385, column: 13, scope: !1793)
!1797 = !DILocation(line: 387, column: 23, scope: !1682)
!1798 = !DILocation(line: 387, column: 34, scope: !1682)
!1799 = !DILocation(line: 387, column: 51, scope: !1682)
!1800 = !DILocation(line: 387, column: 46, scope: !1682)
!1801 = !DILocation(line: 387, column: 63, scope: !1682)
!1802 = !DILocation(line: 387, column: 43, scope: !1682)
!1803 = !DILocation(line: 387, column: 27, scope: !1682, atomGroup: 20, atomRank: 2)
!1804 = !DILocation(line: 387, column: 12, scope: !1682)
!1805 = !DILocation(line: 387, column: 16, scope: !1682, atomGroup: 20, atomRank: 1)
!1806 = !DILocation(line: 388, column: 18, scope: !1682, atomGroup: 21, atomRank: 2)
!1807 = !DILocation(line: 388, column: 16, scope: !1682, atomGroup: 21, atomRank: 1)
!1808 = !DILocation(line: 389, column: 24, scope: !1682)
!1809 = !DILocation(line: 389, column: 36, scope: !1682)
!1810 = !DILocation(line: 389, column: 54, scope: !1682)
!1811 = !DILocation(line: 389, column: 49, scope: !1682)
!1812 = !DILocation(line: 389, column: 66, scope: !1682)
!1813 = !DILocation(line: 389, column: 46, scope: !1682)
!1814 = !DILocation(line: 389, column: 29, scope: !1682, atomGroup: 22, atomRank: 2)
!1815 = !DILocation(line: 389, column: 12, scope: !1682)
!1816 = !DILocation(line: 389, column: 17, scope: !1682, atomGroup: 22, atomRank: 1)
!1817 = !DILocation(line: 390, column: 19, scope: !1682, atomGroup: 23, atomRank: 2)
!1818 = !DILocation(line: 390, column: 17, scope: !1682, atomGroup: 23, atomRank: 1)
!1819 = !DILocation(line: 391, column: 16, scope: !1820)
!1820 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 391, column: 13)
!1821 = !DILocation(line: 391, column: 22, scope: !1820)
!1822 = !DILocation(line: 391, column: 22, scope: !1820, atomGroup: 24, atomRank: 2)
!1823 = !DILocation(line: 391, column: 22, scope: !1820, atomGroup: 24, atomRank: 1)
!1824 = !DILocation(line: 392, column: 23, scope: !1825, atomGroup: 25, atomRank: 2)
!1825 = distinct !DILexicalBlock(scope: !1820, file: !315, line: 391, column: 31)
!1826 = !DILocation(line: 392, column: 21, scope: !1825, atomGroup: 25, atomRank: 1)
!1827 = !DILocation(line: 393, column: 9, scope: !1825)
!1828 = !DILocation(line: 394, column: 18, scope: !1829)
!1829 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 394, column: 13)
!1830 = !DILocation(line: 394, column: 24, scope: !1829)
!1831 = !DILocation(line: 394, column: 24, scope: !1829, atomGroup: 26, atomRank: 2)
!1832 = !DILocation(line: 394, column: 24, scope: !1829, atomGroup: 26, atomRank: 1)
!1833 = !DILocation(line: 395, column: 16, scope: !1834)
!1834 = distinct !DILexicalBlock(scope: !1829, file: !315, line: 394, column: 29)
!1835 = !DILocation(line: 395, column: 28, scope: !1834, atomGroup: 27, atomRank: 1)
!1836 = !DILocation(line: 396, column: 38, scope: !1834, atomGroup: 28, atomRank: 2)
!1837 = !DILocation(line: 396, column: 16, scope: !1834)
!1838 = !DILocation(line: 396, column: 31, scope: !1834, atomGroup: 28, atomRank: 1)
!1839 = !DILocation(line: 397, column: 39, scope: !1834, atomGroup: 29, atomRank: 2)
!1840 = !DILocation(line: 397, column: 16, scope: !1834)
!1841 = !DILocation(line: 397, column: 32, scope: !1834, atomGroup: 29, atomRank: 1)
!1842 = !DILocation(line: 398, column: 22, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1834, file: !315, line: 398, column: 17)
!1844 = !DILocation(line: 398, column: 28, scope: !1843)
!1845 = !DILocation(line: 398, column: 28, scope: !1843, atomGroup: 30, atomRank: 2)
!1846 = !DILocation(line: 398, column: 28, scope: !1843, atomGroup: 30, atomRank: 1)
!1847 = !DILocation(line: 399, column: 39, scope: !1848)
!1848 = distinct !DILexicalBlock(scope: !1843, file: !315, line: 398, column: 36)
!1849 = !DILocation(line: 399, column: 62, scope: !1848)
!1850 = !DILocation(line: 399, column: 57, scope: !1848)
!1851 = !DILocation(line: 399, column: 74, scope: !1848)
!1852 = !DILocation(line: 399, column: 54, scope: !1848, atomGroup: 31, atomRank: 2)
!1853 = !DILocation(line: 399, column: 32, scope: !1848, atomGroup: 31, atomRank: 1)
!1854 = !DILocation(line: 400, column: 13, scope: !1848)
!1855 = !DILocation(line: 401, column: 16, scope: !1834)
!1856 = !DILocation(line: 401, column: 29, scope: !1834, atomGroup: 32, atomRank: 1)
!1857 = !DILocation(line: 402, column: 39, scope: !1834, atomGroup: 33, atomRank: 2)
!1858 = !DILocation(line: 402, column: 16, scope: !1834)
!1859 = !DILocation(line: 402, column: 32, scope: !1834, atomGroup: 33, atomRank: 1)
!1860 = !DILocation(line: 403, column: 40, scope: !1834, atomGroup: 34, atomRank: 2)
!1861 = !DILocation(line: 403, column: 16, scope: !1834)
!1862 = !DILocation(line: 403, column: 33, scope: !1834, atomGroup: 34, atomRank: 1)
!1863 = !DILocation(line: 404, column: 22, scope: !1864)
!1864 = distinct !DILexicalBlock(scope: !1834, file: !315, line: 404, column: 17)
!1865 = !DILocation(line: 404, column: 28, scope: !1864)
!1866 = !DILocation(line: 404, column: 28, scope: !1864, atomGroup: 35, atomRank: 2)
!1867 = !DILocation(line: 404, column: 28, scope: !1864, atomGroup: 35, atomRank: 1)
!1868 = !DILocation(line: 405, column: 40, scope: !1869)
!1869 = distinct !DILexicalBlock(scope: !1864, file: !315, line: 404, column: 36)
!1870 = !DILocation(line: 405, column: 64, scope: !1869)
!1871 = !DILocation(line: 405, column: 59, scope: !1869)
!1872 = !DILocation(line: 405, column: 76, scope: !1869)
!1873 = !DILocation(line: 405, column: 56, scope: !1869, atomGroup: 36, atomRank: 2)
!1874 = !DILocation(line: 405, column: 33, scope: !1869, atomGroup: 36, atomRank: 1)
!1875 = !DILocation(line: 406, column: 13, scope: !1869)
!1876 = !DILocation(line: 409, column: 30, scope: !1877)
!1877 = distinct !DILexicalBlock(scope: !1878, file: !315, line: 408, column: 33)
!1878 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 408, column: 9)
!1879 = !DILocation(line: 409, column: 46, scope: !1877)
!1880 = !DILocation(line: 409, column: 73, scope: !1877)
!1881 = !DILocation(line: 409, column: 68, scope: !1877)
!1882 = !DILocation(line: 409, column: 85, scope: !1877)
!1883 = !DILocation(line: 409, column: 65, scope: !1877)
!1884 = !DILocation(line: 409, column: 44, scope: !1877, atomGroup: 40, atomRank: 2)
!1885 = !DILocation(line: 409, column: 28, scope: !1877, atomGroup: 40, atomRank: 1)
!1886 = !DILocation(line: 410, column: 30, scope: !1877)
!1887 = !DILocation(line: 410, column: 46, scope: !1877)
!1888 = !DILocation(line: 410, column: 73, scope: !1877)
!1889 = !DILocation(line: 410, column: 68, scope: !1877)
!1890 = !DILocation(line: 410, column: 85, scope: !1877)
!1891 = !DILocation(line: 410, column: 65, scope: !1877)
!1892 = !DILocation(line: 410, column: 44, scope: !1877, atomGroup: 41, atomRank: 2)
!1893 = !DILocation(line: 410, column: 28, scope: !1877, atomGroup: 41, atomRank: 1)
!1894 = !DILocation(line: 411, column: 31, scope: !1877)
!1895 = !DILocation(line: 411, column: 48, scope: !1877)
!1896 = !DILocation(line: 411, column: 76, scope: !1877)
!1897 = !DILocation(line: 411, column: 71, scope: !1877)
!1898 = !DILocation(line: 411, column: 88, scope: !1877)
!1899 = !DILocation(line: 411, column: 68, scope: !1877)
!1900 = !DILocation(line: 411, column: 46, scope: !1877, atomGroup: 42, atomRank: 2)
!1901 = !DILocation(line: 411, column: 29, scope: !1877, atomGroup: 42, atomRank: 1)
!1902 = !DILocation(line: 409, column: 44, scope: !1877, atomGroup: 186, atomRank: 2)
!1903 = !DILocation(line: 409, column: 13, scope: !1877)
!1904 = !DILocation(line: 409, column: 28, scope: !1877, atomGroup: 186, atomRank: 1)
!1905 = !DILocation(line: 410, column: 44, scope: !1877, atomGroup: 187, atomRank: 2)
!1906 = !DILocation(line: 410, column: 13, scope: !1877)
!1907 = !DILocation(line: 410, column: 28, scope: !1877, atomGroup: 187, atomRank: 1)
!1908 = !DILocation(line: 411, column: 46, scope: !1877, atomGroup: 188, atomRank: 2)
!1909 = !DILocation(line: 411, column: 13, scope: !1877)
!1910 = !DILocation(line: 411, column: 29, scope: !1877, atomGroup: 188, atomRank: 1)
!1911 = !DILocation(line: 409, column: 44, scope: !1877, atomGroup: 192, atomRank: 2)
!1912 = !DILocation(line: 409, column: 28, scope: !1877, atomGroup: 192, atomRank: 1)
!1913 = !DILocation(line: 410, column: 44, scope: !1877, atomGroup: 193, atomRank: 2)
!1914 = !DILocation(line: 410, column: 28, scope: !1877, atomGroup: 193, atomRank: 1)
!1915 = !DILocation(line: 411, column: 46, scope: !1877, atomGroup: 194, atomRank: 2)
!1916 = !DILocation(line: 411, column: 29, scope: !1877, atomGroup: 194, atomRank: 1)
!1917 = !DILocation(line: 413, column: 20, scope: !1682, atomGroup: 45, atomRank: 2)
!1918 = !DILocation(line: 413, column: 12, scope: !1682)
!1919 = !DILocation(line: 413, column: 18, scope: !1682, atomGroup: 45, atomRank: 1)
!1920 = !DILocation(line: 414, column: 20, scope: !1682, atomGroup: 46, atomRank: 2)
!1921 = !DILocation(line: 414, column: 12, scope: !1682)
!1922 = !DILocation(line: 414, column: 18, scope: !1682, atomGroup: 46, atomRank: 1)
!1923 = !DILocation(line: 415, column: 21, scope: !1682, atomGroup: 47, atomRank: 2)
!1924 = !DILocation(line: 415, column: 12, scope: !1682)
!1925 = !DILocation(line: 415, column: 19, scope: !1682, atomGroup: 47, atomRank: 1)
!1926 = !DILocation(line: 416, column: 18, scope: !1927)
!1927 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 416, column: 13)
!1928 = !DILocation(line: 416, column: 24, scope: !1927)
!1929 = !DILocation(line: 416, column: 24, scope: !1927, atomGroup: 48, atomRank: 2)
!1930 = !DILocation(line: 416, column: 24, scope: !1927, atomGroup: 48, atomRank: 1)
!1931 = !DILocation(line: 417, column: 52, scope: !1932)
!1932 = distinct !DILexicalBlock(scope: !1927, file: !315, line: 416, column: 33)
!1933 = !DILocation(line: 417, column: 22, scope: !1932)
!1934 = !DILocation(line: 417, column: 73, scope: !1932)
!1935 = !DILocation(line: 417, column: 13, scope: !1932)
!1936 = !DILocation(line: 418, column: 13, scope: !1932)
!1937 = !DILocation(line: 419, column: 9, scope: !1932)
!1938 = !DILocation(line: 420, column: 23, scope: !1939)
!1939 = distinct !DILexicalBlock(scope: !1927, file: !315, line: 419, column: 16)
!1940 = !DILocation(line: 420, column: 36, scope: !1939)
!1941 = !DILocation(line: 420, column: 29, scope: !1939)
!1942 = !DILocation(line: 420, column: 51, scope: !1939)
!1943 = !DILocation(line: 420, column: 46, scope: !1939)
!1944 = !DILocation(line: 420, column: 63, scope: !1939)
!1945 = !DILocation(line: 420, column: 43, scope: !1939, atomGroup: 49, atomRank: 2)
!1946 = !DILocation(line: 421, column: 44, scope: !1939)
!1947 = !DILocation(line: 421, column: 37, scope: !1939)
!1948 = !DILocation(line: 421, column: 17, scope: !1939, atomGroup: 50, atomRank: 2)
!1949 = !DILocation(line: 422, column: 52, scope: !1939)
!1950 = !DILocation(line: 422, column: 22, scope: !1939)
!1951 = !DILocation(line: 422, column: 13, scope: !1939)
!1952 = !DILocation(line: 423, column: 86, scope: !1939)
!1953 = !DILocation(line: 423, column: 58, scope: !1939)
!1954 = !DILocation(line: 423, column: 13, scope: !1939)
!1955 = !DILocation(line: 424, column: 94, scope: !1939)
!1956 = !DILocation(line: 424, column: 13, scope: !1939)
!1957 = !DILocation(line: 425, column: 13, scope: !1939)
!1958 = !DILocation(line: 426, column: 31, scope: !1939)
!1959 = !DILocation(line: 426, column: 39, scope: !1939)
!1960 = !DILocation(line: 426, column: 23, scope: !1939)
!1961 = !DILocation(line: 426, column: 23, scope: !1939, atomGroup: 51, atomRank: 2)
!1962 = !DILocation(line: 426, column: 23, scope: !1939, atomGroup: 51, atomRank: 1)
!1963 = !DILocation(line: 427, column: 13, scope: !1939)
!1964 = !DILocation(line: 428, column: 13, scope: !1939)
!1965 = !DILocation(line: 431, column: 60, scope: !1682)
!1966 = !DILocation(line: 430, column: 18, scope: !1682)
!1967 = !DILocation(line: 430, column: 35, scope: !1682)
!1968 = !DILocation(line: 430, column: 58, scope: !1682)
!1969 = !DILocation(line: 430, column: 53, scope: !1682)
!1970 = !DILocation(line: 430, column: 70, scope: !1682)
!1971 = !DILocation(line: 430, column: 50, scope: !1682)
!1972 = !DILocation(line: 430, column: 28, scope: !1682, atomGroup: 52, atomRank: 2)
!1973 = !DILocation(line: 431, column: 110, scope: !1682)
!1974 = !DILocation(line: 431, column: 100, scope: !1682)
!1975 = !DILocation(line: 431, column: 9, scope: !1682)
!1976 = !DILocation(line: 432, column: 19, scope: !1682)
!1977 = !DILocation(line: 432, column: 21, scope: !1682, atomGroup: 53, atomRank: 1)
!1978 = !DILocation(line: 433, column: 48, scope: !1682)
!1979 = !DILocation(line: 433, column: 18, scope: !1682)
!1980 = !DILocation(line: 433, column: 9, scope: !1682)
!1981 = !DILocation(line: 434, column: 19, scope: !1682)
!1982 = !DILocation(line: 434, column: 33, scope: !1682)
!1983 = !DILocation(line: 434, column: 53, scope: !1682)
!1984 = !DILocation(line: 434, column: 48, scope: !1682)
!1985 = !DILocation(line: 434, column: 65, scope: !1682)
!1986 = !DILocation(line: 434, column: 45, scope: !1682)
!1987 = !DILocation(line: 434, column: 26, scope: !1682)
!1988 = !DILocation(line: 434, column: 89, scope: !1682)
!1989 = !DILocation(line: 434, column: 84, scope: !1682)
!1990 = !DILocation(line: 434, column: 101, scope: !1682)
!1991 = !DILocation(line: 434, column: 81, scope: !1682, atomGroup: 54, atomRank: 2)
!1992 = !DILocation(line: 435, column: 19, scope: !1682)
!1993 = !DILocation(line: 435, column: 31, scope: !1682)
!1994 = !DILocation(line: 435, column: 49, scope: !1682)
!1995 = !DILocation(line: 435, column: 44, scope: !1682)
!1996 = !DILocation(line: 435, column: 61, scope: !1682)
!1997 = !DILocation(line: 435, column: 41, scope: !1682)
!1998 = !DILocation(line: 435, column: 24, scope: !1682)
!1999 = !DILocation(line: 435, column: 11, scope: !1682, atomGroup: 55, atomRank: 2)
!2000 = !DILocation(line: 436, column: 22, scope: !1682)
!2001 = !DILocation(line: 436, column: 11, scope: !1682, atomGroup: 56, atomRank: 2)
!2002 = !DILocation(line: 437, column: 22, scope: !1682, atomGroup: 57, atomRank: 3)
!2003 = !DILocation(line: 437, column: 9, scope: !1682, atomGroup: 57, atomRank: 1)
!2004 = !DILocation(line: 439, column: 13, scope: !1681)
!2005 = !DILocation(line: 440, column: 86, scope: !1681)
!2006 = !DILocation(line: 440, column: 58, scope: !1681)
!2007 = !DILocation(line: 440, column: 115, scope: !1681)
!2008 = !DILocation(line: 440, column: 13, scope: !1681)
!2009 = !DILocation(line: 441, column: 98, scope: !1681)
!2010 = !DILocation(line: 441, column: 13, scope: !1681)
!2011 = !DILocation(line: 442, column: 13, scope: !1681)
!2012 = !DILocation(line: 443, column: 13, scope: !1681, atomGroup: 58, atomRank: 1)
!2013 = !DILocation(line: 445, column: 13, scope: !1681)
!2014 = !DILocation(line: 446, column: 86, scope: !1681)
!2015 = !DILocation(line: 446, column: 58, scope: !1681)
!2016 = !DILocation(line: 446, column: 115, scope: !1681)
!2017 = !DILocation(line: 446, column: 13, scope: !1681)
!2018 = !DILocation(line: 447, column: 13, scope: !1681)
!2019 = !DILocation(line: 448, column: 13, scope: !1681, atomGroup: 59, atomRank: 1)
!2020 = !DILocation(line: 450, column: 13, scope: !1681)
!2021 = !DILocation(line: 451, column: 86, scope: !1681)
!2022 = !DILocation(line: 451, column: 58, scope: !1681)
!2023 = !DILocation(line: 451, column: 115, scope: !1681)
!2024 = !DILocation(line: 451, column: 13, scope: !1681)
!2025 = !DILocation(line: 452, column: 98, scope: !1681)
!2026 = !DILocation(line: 452, column: 13, scope: !1681)
!2027 = !DILocation(line: 453, column: 13, scope: !1681)
!2028 = !DILocation(line: 454, column: 13, scope: !1681)
!2029 = !DILocation(line: 455, column: 43, scope: !1680)
!2030 = !DILocation(line: 455, column: 57, scope: !1680)
!2031 = !DILocation(line: 455, column: 52, scope: !1680)
!2032 = !DILocation(line: 455, column: 69, scope: !1680)
!2033 = !DILocation(line: 455, column: 49, scope: !1680, atomGroup: 60, atomRank: 2)
!2034 = !DILocation(line: 0, scope: !1680)
!2035 = !DILocation(line: 455, column: 277, scope: !1680)
!2036 = !DILocation(line: 456, column: 13, scope: !1681, atomGroup: 64, atomRank: 1)
!2037 = !DILocation(line: 458, column: 22, scope: !1682, atomGroup: 65, atomRank: 3)
!2038 = !DILocation(line: 458, column: 9, scope: !1682, atomGroup: 65, atomRank: 1)
!2039 = !DILocation(line: 473, column: 13, scope: !2040)
!2040 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 458, column: 33)
!2041 = !DILocation(line: 474, column: 13, scope: !2040)
!2042 = !DILocation(line: 480, column: 13, scope: !2040, atomGroup: 71, atomRank: 1)
!2043 = !DILocation(line: 0, scope: !2040)
!2044 = !DILocation(line: 482, column: 28, scope: !1682)
!2045 = !DILocation(line: 482, column: 18, scope: !1682)
!2046 = !DILocation(line: 482, column: 20, scope: !1682)
!2047 = !DILocation(line: 482, column: 20, scope: !1682, atomGroup: 72, atomRank: 2)
!2048 = !DILocation(line: 482, column: 20, scope: !1682, atomGroup: 72, atomRank: 1)
!2049 = !DILocation(line: 483, column: 46, scope: !1682)
!2050 = !DILocation(line: 483, column: 18, scope: !1682)
!2051 = !DILocation(line: 483, column: 9, scope: !1682)
!2052 = !DILocation(line: 484, column: 38, scope: !1682)
!2053 = !DILocation(line: 484, column: 58, scope: !1682)
!2054 = !DILocation(line: 484, column: 68, scope: !1682)
!2055 = !DILocation(line: 484, column: 63, scope: !1682)
!2056 = !DILocation(line: 484, column: 80, scope: !1682)
!2057 = !DILocation(line: 484, column: 60, scope: !1682)
!2058 = !DILocation(line: 484, column: 40, scope: !1682, atomGroup: 73, atomRank: 2)
!2059 = !DILocation(line: 484, column: 12, scope: !1682)
!2060 = !DILocation(line: 484, column: 25, scope: !1682, atomGroup: 73, atomRank: 1)
!2061 = !DILocation(line: 485, column: 38, scope: !1682)
!2062 = !DILocation(line: 485, column: 58, scope: !1682)
!2063 = !DILocation(line: 485, column: 68, scope: !1682)
!2064 = !DILocation(line: 485, column: 63, scope: !1682)
!2065 = !DILocation(line: 485, column: 80, scope: !1682)
!2066 = !DILocation(line: 485, column: 60, scope: !1682)
!2067 = !DILocation(line: 485, column: 40, scope: !1682, atomGroup: 74, atomRank: 2)
!2068 = !DILocation(line: 485, column: 23, scope: !1682)
!2069 = !DILocation(line: 485, column: 25, scope: !1682, atomGroup: 74, atomRank: 1)
!2070 = !DILocation(line: 486, column: 38, scope: !1682)
!2071 = !DILocation(line: 486, column: 58, scope: !1682)
!2072 = !DILocation(line: 486, column: 68, scope: !1682)
!2073 = !DILocation(line: 486, column: 63, scope: !1682)
!2074 = !DILocation(line: 486, column: 80, scope: !1682)
!2075 = !DILocation(line: 486, column: 60, scope: !1682)
!2076 = !DILocation(line: 486, column: 40, scope: !1682, atomGroup: 75, atomRank: 2)
!2077 = !DILocation(line: 486, column: 23, scope: !1682)
!2078 = !DILocation(line: 486, column: 25, scope: !1682, atomGroup: 75, atomRank: 1)
!2079 = !DILocation(line: 487, column: 38, scope: !1682)
!2080 = !DILocation(line: 487, column: 58, scope: !1682)
!2081 = !DILocation(line: 487, column: 68, scope: !1682)
!2082 = !DILocation(line: 487, column: 63, scope: !1682)
!2083 = !DILocation(line: 487, column: 80, scope: !1682)
!2084 = !DILocation(line: 487, column: 60, scope: !1682)
!2085 = !DILocation(line: 487, column: 40, scope: !1682, atomGroup: 76, atomRank: 2)
!2086 = !DILocation(line: 487, column: 23, scope: !1682)
!2087 = !DILocation(line: 487, column: 25, scope: !1682, atomGroup: 76, atomRank: 1)
!2088 = !DILocation(line: 488, column: 41, scope: !1682)
!2089 = !DILocation(line: 488, column: 64, scope: !1682)
!2090 = !DILocation(line: 488, column: 74, scope: !1682)
!2091 = !DILocation(line: 488, column: 69, scope: !1682)
!2092 = !DILocation(line: 488, column: 86, scope: !1682)
!2093 = !DILocation(line: 488, column: 66, scope: !1682)
!2094 = !DILocation(line: 488, column: 43, scope: !1682, atomGroup: 77, atomRank: 2)
!2095 = !DILocation(line: 488, column: 12, scope: !1682)
!2096 = !DILocation(line: 488, column: 25, scope: !1682, atomGroup: 77, atomRank: 1)
!2097 = !DILocation(line: 489, column: 41, scope: !1682)
!2098 = !DILocation(line: 489, column: 64, scope: !1682)
!2099 = !DILocation(line: 489, column: 74, scope: !1682)
!2100 = !DILocation(line: 489, column: 69, scope: !1682)
!2101 = !DILocation(line: 489, column: 86, scope: !1682)
!2102 = !DILocation(line: 489, column: 66, scope: !1682)
!2103 = !DILocation(line: 489, column: 43, scope: !1682, atomGroup: 78, atomRank: 2)
!2104 = !DILocation(line: 489, column: 23, scope: !1682)
!2105 = !DILocation(line: 489, column: 25, scope: !1682, atomGroup: 78, atomRank: 1)
!2106 = !DILocation(line: 490, column: 41, scope: !1682)
!2107 = !DILocation(line: 490, column: 64, scope: !1682)
!2108 = !DILocation(line: 490, column: 74, scope: !1682)
!2109 = !DILocation(line: 490, column: 69, scope: !1682)
!2110 = !DILocation(line: 490, column: 86, scope: !1682)
!2111 = !DILocation(line: 490, column: 66, scope: !1682)
!2112 = !DILocation(line: 490, column: 43, scope: !1682, atomGroup: 79, atomRank: 2)
!2113 = !DILocation(line: 490, column: 23, scope: !1682)
!2114 = !DILocation(line: 490, column: 25, scope: !1682, atomGroup: 79, atomRank: 1)
!2115 = !DILocation(line: 491, column: 41, scope: !1682)
!2116 = !DILocation(line: 491, column: 64, scope: !1682)
!2117 = !DILocation(line: 491, column: 74, scope: !1682)
!2118 = !DILocation(line: 491, column: 69, scope: !1682)
!2119 = !DILocation(line: 491, column: 86, scope: !1682)
!2120 = !DILocation(line: 491, column: 66, scope: !1682)
!2121 = !DILocation(line: 491, column: 43, scope: !1682, atomGroup: 80, atomRank: 2)
!2122 = !DILocation(line: 491, column: 23, scope: !1682)
!2123 = !DILocation(line: 491, column: 25, scope: !1682, atomGroup: 80, atomRank: 1)
!2124 = !DILocation(line: 492, column: 18, scope: !1682)
!2125 = !DILocation(line: 492, column: 106, scope: !1682)
!2126 = !DILocation(line: 492, column: 9, scope: !1682)
!2127 = !DILocation(line: 493, column: 49, scope: !1682)
!2128 = !DILocation(line: 493, column: 19, scope: !1682)
!2129 = !DILocation(line: 493, column: 9, scope: !1682)
!2130 = !DILocation(line: 494, column: 12, scope: !1682)
!2131 = !DILocation(line: 494, column: 24, scope: !1682, atomGroup: 81, atomRank: 1)
!2132 = !DILocation(line: 495, column: 26, scope: !1682, atomGroup: 82, atomRank: 2)
!2133 = !DILocation(line: 495, column: 12, scope: !1682)
!2134 = !DILocation(line: 495, column: 19, scope: !1682, atomGroup: 82, atomRank: 1)
!2135 = !DILocation(line: 496, column: 23, scope: !2136, atomGroup: 83, atomRank: 2)
!2136 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 496, column: 13)
!2137 = !DILocation(line: 496, column: 23, scope: !2136, atomGroup: 83, atomRank: 1)
!2138 = !DILocation(line: 497, column: 22, scope: !2139)
!2139 = distinct !DILexicalBlock(scope: !2136, file: !315, line: 496, column: 34)
!2140 = !DILocation(line: 497, column: 22, scope: !2139, atomGroup: 84, atomRank: 2)
!2141 = !DILocation(line: 497, column: 22, scope: !2139, atomGroup: 84, atomRank: 1)
!2142 = !DILocation(line: 498, column: 9, scope: !2139)
!2143 = !DILocation(line: 499, column: 27, scope: !1682, atomGroup: 85, atomRank: 2)
!2144 = !DILocation(line: 499, column: 12, scope: !1682)
!2145 = !DILocation(line: 499, column: 20, scope: !1682, atomGroup: 85, atomRank: 1)
!2146 = !DILocation(line: 500, column: 16, scope: !2147)
!2147 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 500, column: 13)
!2148 = !DILocation(line: 503, column: 24, scope: !2149, atomGroup: 88, atomRank: 2)
!2149 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 503, column: 13)
!2150 = !DILocation(line: 503, column: 24, scope: !2149, atomGroup: 88, atomRank: 1)
!2151 = !DILocation(line: 504, column: 22, scope: !2152)
!2152 = distinct !DILexicalBlock(scope: !2149, file: !315, line: 503, column: 35)
!2153 = !DILocation(line: 504, column: 22, scope: !2152, atomGroup: 89, atomRank: 2)
!2154 = !DILocation(line: 504, column: 22, scope: !2152, atomGroup: 89, atomRank: 1)
!2155 = !DILocation(line: 505, column: 9, scope: !2152)
!2156 = !DILocation(line: 506, column: 16, scope: !2157)
!2157 = distinct !DILexicalBlock(scope: !2149, file: !315, line: 505, column: 16)
!2158 = !DILocation(line: 506, column: 25, scope: !2157, atomGroup: 90, atomRank: 1)
!2159 = !DILocation(line: 508, column: 18, scope: !2160)
!2160 = distinct !DILexicalBlock(scope: !1682, file: !315, line: 508, column: 13)
!2161 = !DILocation(line: 508, column: 26, scope: !2160, atomGroup: 91, atomRank: 2)
!2162 = !DILocation(line: 508, column: 26, scope: !2160, atomGroup: 91, atomRank: 1)
!2163 = !DILocation(line: 510, column: 30, scope: !2164)
!2164 = distinct !DILexicalBlock(scope: !2160, file: !315, line: 508, column: 32)
!2165 = !DILocation(line: 510, column: 25, scope: !2164, atomGroup: 93, atomRank: 2)
!2166 = !DILocation(line: 511, column: 32, scope: !2167, atomGroup: 182, atomRank: 1)
!2167 = distinct !DILexicalBlock(scope: !2164, file: !315, line: 511, column: 13)
!2168 = !DILocation(line: 511, column: 13, scope: !2164, atomGroup: 183, atomRank: 1)
!2169 = !DILocation(line: 512, column: 17, scope: !2170)
!2170 = distinct !DILexicalBlock(scope: !2167, file: !315, line: 511, column: 63)
!2171 = !DILocation(line: 513, column: 17, scope: !2170)
!2172 = !DILocation(line: 514, column: 29, scope: !2173)
!2173 = distinct !DILexicalBlock(scope: !2170, file: !315, line: 514, column: 21)
!2174 = !DILocation(line: 514, column: 23, scope: !2173, atomGroup: 97, atomRank: 2)
!2175 = !DILocation(line: 0, scope: !2173)
!2176 = !DILocation(line: 514, column: 23, scope: !2173, atomGroup: 97, atomRank: 1)
!2177 = !DILocation(line: 515, column: 28, scope: !2178)
!2178 = distinct !DILexicalBlock(scope: !2173, file: !315, line: 514, column: 36)
!2179 = !DILocation(line: 515, column: 40, scope: !2178, atomGroup: 98, atomRank: 2)
!2180 = !DILocation(line: 516, column: 45, scope: !2178)
!2181 = !DILocation(line: 516, column: 60, scope: !2178)
!2182 = !DILocation(line: 516, column: 78, scope: !2178)
!2183 = !DILocation(line: 516, column: 42, scope: !2178, atomGroup: 99, atomRank: 2)
!2184 = !DILocation(line: 517, column: 17, scope: !2178)
!2185 = !DILocation(line: 518, column: 27, scope: !2186, atomGroup: 100, atomRank: 2)
!2186 = distinct !DILexicalBlock(scope: !2173, file: !315, line: 517, column: 24)
!2187 = !DILocation(line: 519, column: 27, scope: !2186)
!2188 = !DILocation(line: 519, column: 60, scope: !2186)
!2189 = !DILocation(line: 519, column: 78, scope: !2186)
!2190 = !DILocation(line: 519, column: 42, scope: !2186, atomGroup: 101, atomRank: 2)
!2191 = !DILocation(line: 521, column: 32, scope: !2170)
!2192 = !DILocation(line: 521, column: 21, scope: !2170, atomGroup: 102, atomRank: 2)
!2193 = !DILocation(line: 511, column: 45, scope: !2167, atomGroup: 103, atomRank: 2)
!2194 = !DILocation(line: 511, column: 37, scope: !2167)
!2195 = !DILocation(line: 511, column: 32, scope: !2167, atomGroup: 95, atomRank: 1)
!2196 = !DILocation(line: 511, column: 13, scope: !2164, atomGroup: 96, atomRank: 1)
!2197 = distinct !{!2197, !2198, !2199}
!2198 = !DILocation(line: 511, column: 13, scope: !2164)
!2199 = !DILocation(line: 522, column: 13, scope: !2164)
!2200 = !DILocation(line: 523, column: 13, scope: !2164)
!2201 = !DILocation(line: 524, column: 9, scope: !2164)
!2202 = !DILocation(line: 525, column: 25, scope: !1682)
!2203 = !DILocation(line: 525, column: 37, scope: !1682)
!2204 = !DILocation(line: 525, column: 55, scope: !1682)
!2205 = !DILocation(line: 525, column: 50, scope: !1682)
!2206 = !DILocation(line: 525, column: 67, scope: !1682)
!2207 = !DILocation(line: 525, column: 47, scope: !1682)
!2208 = !DILocation(line: 525, column: 30, scope: !1682)
!2209 = !DILocation(line: 525, column: 17, scope: !1682)
!2210 = !DILocation(line: 525, column: 17, scope: !1682, atomGroup: 105, atomRank: 2)
!2211 = !DILocation(line: 525, column: 17, scope: !1682, atomGroup: 105, atomRank: 1)
!2212 = !DILocation(line: 526, column: 10, scope: !1682, atomGroup: 106, atomRank: 2)
!2213 = !DILocation(line: 527, column: 19, scope: !1682, atomGroup: 107, atomRank: 2)
!2214 = !DILocation(line: 527, column: 17, scope: !1682, atomGroup: 107, atomRank: 1)
!2215 = !DILocation(line: 528, column: 9, scope: !1682)
!2216 = !DILocation(line: 529, column: 45, scope: !1682)
!2217 = !DILocation(line: 529, column: 20, scope: !1682, atomGroup: 108, atomRank: 2)
!2218 = !DILocation(line: 529, column: 18, scope: !1682, atomGroup: 108, atomRank: 1)
!2219 = !DILocation(line: 530, column: 45, scope: !1682)
!2220 = !DILocation(line: 530, column: 20, scope: !1682, atomGroup: 109, atomRank: 2)
!2221 = !DILocation(line: 530, column: 18, scope: !1682, atomGroup: 109, atomRank: 1)
!2222 = !DILocation(line: 531, column: 45, scope: !1682)
!2223 = !DILocation(line: 531, column: 20, scope: !1682, atomGroup: 110, atomRank: 2)
!2224 = !DILocation(line: 531, column: 18, scope: !1682, atomGroup: 110, atomRank: 1)
!2225 = !DILocation(line: 532, column: 17, scope: !1682)
!2226 = !DILocation(line: 532, column: 17, scope: !1682, atomGroup: 111, atomRank: 2)
!2227 = !DILocation(line: 532, column: 17, scope: !1682, atomGroup: 111, atomRank: 1)
!2228 = !DILocation(line: 368, column: 14, scope: !1656, atomGroup: 4, atomRank: 1)
!2229 = !DILocation(line: 368, column: 5, scope: !1656, atomGroup: 5, atomRank: 1)
!2230 = distinct !{!2230, !2231, !2232}
!2231 = !DILocation(line: 368, column: 5, scope: !1656)
!2232 = !DILocation(line: 533, column: 5, scope: !1656)
!2233 = !DILocation(line: 535, column: 1, scope: !1656)
!2234 = !DILocation(line: 535, column: 1, scope: !1656, atomGroup: 113, atomRank: 1)
!2235 = !DISubprogram(name: "Port_Rand", scope: !315, file: !315, line: 19, type: !2236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2236 = !DISubroutineType(types: !2237)
!2237 = !{!76}
!2238 = !DISubprogram(name: "EftMath_WrapAngle", scope: !315, file: !315, line: 21, type: !2239, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2239 = !DISubroutineType(types: !2240)
!2240 = !{!16, !16}
!2241 = !DISubprogram(name: "Vec4_Set", scope: !315, file: !315, line: 22, type: !2242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2242 = !DISubroutineType(types: !2243)
!2243 = !{null, !935, !16, !16, !16, !16}
!2244 = !DISubprogram(name: "Vec3_Normalize", scope: !315, file: !315, line: 30, type: !933, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2245 = !DISubprogram(name: "Mtx_RotateX", scope: !315, file: !315, line: 35, type: !2246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2246 = !DISubroutineType(types: !2247)
!2247 = !{null, !2248, !2248, !16}
!2248 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!2249 = !DISubprogram(name: "Mtx_RotateZ", scope: !315, file: !315, line: 34, type: !2246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2250 = !DISubprogram(name: "Mtx_MulVec4", scope: !315, file: !315, line: 31, type: !2251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2251 = !DISubroutineType(types: !2252)
!2252 = !{null, !935, !2248, !935}
!2253 = !DISubprogram(name: "Vec3_Scale", scope: !315, file: !315, line: 29, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2254 = !DISubprogram(name: "Mtx_RotateY", scope: !315, file: !315, line: 36, type: !2246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2255 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !315, file: !315, line: 33, type: !2256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2256 = !DISubroutineType(types: !2257)
!2257 = !{null, !935, !935, !935, !16}
!2258 = !DISubprogram(name: "Vec3_Sub", scope: !315, file: !315, line: 27, type: !1500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2259 = !DISubprogram(name: "Vec3_Add", scope: !315, file: !315, line: 25, type: !1500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2260 = distinct !DISubprogram(name: "EftPtcl_StepPtcls", scope: !315, file: !315, line: 540, type: !591, scopeLine: 540, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2261, keyInstructions: true)
!2261 = !{!2262, !2263, !2264, !2265, !2266, !2267, !2269, !2270, !2271, !2272, !2273}
!2262 = !DILocalVariable(name: "w", arg: 1, scope: !2260, file: !315, line: 540, type: !318)
!2263 = !DILocalVariable(name: "w2", arg: 2, scope: !2260, file: !315, line: 540, type: !318)
!2264 = !DILocalVariable(name: "cur", scope: !2260, file: !315, line: 541, type: !948)
!2265 = !DILocalVariable(name: "def", scope: !2260, file: !315, line: 542, type: !359)
!2266 = !DILocalVariable(name: "p", scope: !2260, file: !315, line: 543, type: !501)
!2267 = !DILocalVariable(name: "link", scope: !2260, file: !315, line: 544, type: !2268)
!2268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !501, size: 32)
!2269 = !DILocalVariable(name: "next", scope: !2260, file: !315, line: 545, type: !501)
!2270 = !DILocalVariable(name: "t", scope: !2260, file: !315, line: 546, type: !16)
!2271 = !DILocalVariable(name: "k", scope: !2260, file: !315, line: 547, type: !16)
!2272 = !DILocalVariable(name: "s", scope: !2260, file: !315, line: 548, type: !16)
!2273 = !DILocalVariable(name: "frame", scope: !2260, file: !315, line: 549, type: !76)
!2274 = !DILocation(line: 0, scope: !2260)
!2275 = !DILocation(line: 542, column: 48, scope: !2260)
!2276 = !DILocation(line: 542, column: 48, scope: !2260, atomGroup: 2, atomRank: 2)
!2277 = !DILocation(line: 551, column: 12, scope: !2260)
!2278 = !DILocation(line: 551, column: 12, scope: !2260, atomGroup: 3, atomRank: 2)
!2279 = !DILocation(line: 552, column: 11, scope: !2280, atomGroup: 4, atomRank: 2)
!2280 = distinct !DILexicalBlock(scope: !2260, file: !315, line: 552, column: 9)
!2281 = !DILocation(line: 552, column: 11, scope: !2280, atomGroup: 4, atomRank: 1)
!2282 = !DILocation(line: 541, column: 44, scope: !2260, atomGroup: 1, atomRank: 3)
!2283 = !DILocation(line: 541, column: 40, scope: !2260, atomGroup: 1, atomRank: 2)
!2284 = !DILocation(line: 555, column: 5, scope: !2260)
!2285 = !DILocation(line: 556, column: 16, scope: !2286)
!2286 = distinct !DILexicalBlock(scope: !2287, file: !315, line: 556, column: 13)
!2287 = distinct !DILexicalBlock(scope: !2260, file: !315, line: 555, column: 8)
!2288 = !DILocation(line: 556, column: 25, scope: !2286)
!2289 = !DILocation(line: 556, column: 20, scope: !2286, atomGroup: 6, atomRank: 2)
!2290 = !DILocation(line: 556, column: 20, scope: !2286, atomGroup: 6, atomRank: 1)
!2291 = !DILocation(line: 557, column: 24, scope: !2292, atomGroup: 7, atomRank: 2)
!2292 = distinct !DILexicalBlock(scope: !2286, file: !315, line: 556, column: 31)
!2293 = !DILocation(line: 558, column: 19, scope: !2294, atomGroup: 8, atomRank: 2)
!2294 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 558, column: 17)
!2295 = !DILocation(line: 558, column: 19, scope: !2294, atomGroup: 8, atomRank: 1)
!2296 = !DILocation(line: 561, column: 22, scope: !2297)
!2297 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 561, column: 17)
!2298 = !DILocation(line: 561, column: 28, scope: !2297)
!2299 = !DILocation(line: 561, column: 28, scope: !2297, atomGroup: 10, atomRank: 2)
!2300 = !DILocation(line: 561, column: 37, scope: !2297, atomGroup: 10, atomRank: 1)
!2301 = !DILocation(line: 561, column: 53, scope: !2297)
!2302 = !DILocation(line: 561, column: 47, scope: !2297, atomGroup: 11, atomRank: 2)
!2303 = !DILocation(line: 561, column: 37, scope: !2297, atomGroup: 11, atomRank: 1)
!2304 = !DILocation(line: 562, column: 26, scope: !2305, atomGroup: 12, atomRank: 2)
!2305 = distinct !DILexicalBlock(scope: !2297, file: !315, line: 561, column: 60)
!2306 = !DILocation(line: 562, column: 26, scope: !2305, atomGroup: 12, atomRank: 1)
!2307 = !DILocation(line: 563, column: 32, scope: !2305)
!2308 = !DILocation(line: 563, column: 45, scope: !2305)
!2309 = !DILocation(line: 563, column: 64, scope: !2305)
!2310 = !DILocation(line: 563, column: 59, scope: !2305)
!2311 = !DILocation(line: 563, column: 76, scope: !2305)
!2312 = !DILocation(line: 563, column: 56, scope: !2305)
!2313 = !DILocation(line: 563, column: 38, scope: !2305, atomGroup: 13, atomRank: 2)
!2314 = !DILocation(line: 563, column: 20, scope: !2305)
!2315 = !DILocation(line: 563, column: 25, scope: !2305, atomGroup: 13, atomRank: 1)
!2316 = !DILocation(line: 564, column: 27, scope: !2305, atomGroup: 14, atomRank: 2)
!2317 = !DILocation(line: 564, column: 25, scope: !2305, atomGroup: 14, atomRank: 1)
!2318 = !DILocation(line: 565, column: 24, scope: !2319)
!2319 = distinct !DILexicalBlock(scope: !2305, file: !315, line: 565, column: 21)
!2320 = !DILocation(line: 565, column: 30, scope: !2319)
!2321 = !DILocation(line: 565, column: 30, scope: !2319, atomGroup: 15, atomRank: 2)
!2322 = !DILocation(line: 565, column: 30, scope: !2319, atomGroup: 15, atomRank: 1)
!2323 = !DILocation(line: 566, column: 31, scope: !2324, atomGroup: 16, atomRank: 2)
!2324 = distinct !DILexicalBlock(scope: !2319, file: !315, line: 565, column: 39)
!2325 = !DILocation(line: 566, column: 29, scope: !2324, atomGroup: 16, atomRank: 1)
!2326 = !DILocation(line: 567, column: 17, scope: !2324)
!2327 = !DILocation(line: 569, column: 26, scope: !2292)
!2328 = !DILocation(line: 569, column: 16, scope: !2292)
!2329 = !DILocation(line: 569, column: 20, scope: !2292)
!2330 = !DILocation(line: 569, column: 20, scope: !2292, atomGroup: 17, atomRank: 2)
!2331 = !DILocation(line: 569, column: 20, scope: !2292, atomGroup: 17, atomRank: 1)
!2332 = !DILocation(line: 570, column: 22, scope: !2292, atomGroup: 18, atomRank: 2)
!2333 = !DILocation(line: 570, column: 20, scope: !2292, atomGroup: 18, atomRank: 1)
!2334 = !DILocation(line: 571, column: 22, scope: !2335)
!2335 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 571, column: 17)
!2336 = !DILocation(line: 571, column: 28, scope: !2335)
!2337 = !DILocation(line: 571, column: 28, scope: !2335, atomGroup: 19, atomRank: 2)
!2338 = !DILocation(line: 0, scope: !2335)
!2339 = !DILocation(line: 571, column: 17, scope: !2335, atomGroup: 19, atomRank: 1)
!2340 = !DILocation(line: 572, column: 28, scope: !2341, atomGroup: 20, atomRank: 2)
!2341 = distinct !DILexicalBlock(scope: !2335, file: !315, line: 571, column: 38)
!2342 = !DILocation(line: 576, column: 13, scope: !2341)
!2343 = !DILocation(line: 577, column: 29, scope: !2344)
!2344 = distinct !DILexicalBlock(scope: !2335, file: !315, line: 576, column: 20)
!2345 = !DILocation(line: 577, column: 47, scope: !2344)
!2346 = !DILocation(line: 577, column: 52, scope: !2344)
!2347 = !DILocation(line: 577, column: 41, scope: !2344, atomGroup: 24, atomRank: 2)
!2348 = !DILocation(line: 582, column: 33, scope: !2292)
!2349 = !DILocation(line: 582, column: 22, scope: !2292, atomGroup: 28, atomRank: 2)
!2350 = !DILocation(line: 582, column: 22, scope: !2292, atomGroup: 28, atomRank: 1)
!2351 = !DILocation(line: 583, column: 33, scope: !2292)
!2352 = !DILocation(line: 583, column: 22, scope: !2292, atomGroup: 29, atomRank: 2)
!2353 = !DILocation(line: 583, column: 22, scope: !2292, atomGroup: 29, atomRank: 1)
!2354 = !DILocation(line: 584, column: 34, scope: !2292)
!2355 = !DILocation(line: 584, column: 23, scope: !2292, atomGroup: 30, atomRank: 2)
!2356 = !DILocation(line: 584, column: 23, scope: !2292, atomGroup: 30, atomRank: 1)
!2357 = !DILocation(line: 585, column: 22, scope: !2358)
!2358 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 585, column: 17)
!2359 = !DILocation(line: 585, column: 28, scope: !2358)
!2360 = !DILocation(line: 585, column: 28, scope: !2358, atomGroup: 31, atomRank: 2)
!2361 = !DILocation(line: 585, column: 28, scope: !2358, atomGroup: 31, atomRank: 1)
!2362 = !DILocation(line: 586, column: 26, scope: !2363)
!2363 = distinct !DILexicalBlock(scope: !2364, file: !315, line: 586, column: 21)
!2364 = distinct !DILexicalBlock(scope: !2358, file: !315, line: 585, column: 33)
!2365 = !DILocation(line: 586, column: 41, scope: !2363, atomGroup: 32, atomRank: 2)
!2366 = !DILocation(line: 586, column: 41, scope: !2363, atomGroup: 32, atomRank: 1)
!2367 = !DILocation(line: 587, column: 28, scope: !2368)
!2368 = distinct !DILexicalBlock(scope: !2363, file: !315, line: 586, column: 51)
!2369 = !DILocation(line: 587, column: 40, scope: !2368, atomGroup: 33, atomRank: 2)
!2370 = !DILocation(line: 588, column: 30, scope: !2368)
!2371 = !DILocation(line: 588, column: 50, scope: !2368)
!2372 = !DILocation(line: 588, column: 66, scope: !2368)
!2373 = !DILocation(line: 588, column: 43, scope: !2368, atomGroup: 34, atomRank: 2)
!2374 = !DILocation(line: 589, column: 30, scope: !2368, atomGroup: 35, atomRank: 2)
!2375 = !DILocation(line: 589, column: 30, scope: !2368, atomGroup: 35, atomRank: 1)
!2376 = !DILocation(line: 590, column: 36, scope: !2377)
!2377 = distinct !DILexicalBlock(scope: !2368, file: !315, line: 590, column: 25)
!2378 = !DILocation(line: 590, column: 36, scope: !2377, atomGroup: 36, atomRank: 2)
!2379 = !DILocation(line: 590, column: 25, scope: !2377, atomGroup: 36, atomRank: 1)
!2380 = !DILocation(line: 591, column: 40, scope: !2381, atomGroup: 37, atomRank: 2)
!2381 = distinct !DILexicalBlock(scope: !2377, file: !315, line: 590, column: 46)
!2382 = !DILocation(line: 591, column: 40, scope: !2381, atomGroup: 37, atomRank: 1)
!2383 = !DILocation(line: 592, column: 52, scope: !2384)
!2384 = distinct !DILexicalBlock(scope: !2381, file: !315, line: 592, column: 29)
!2385 = !DILocation(line: 592, column: 44, scope: !2384, atomGroup: 38, atomRank: 2)
!2386 = !DILocation(line: 592, column: 44, scope: !2384, atomGroup: 38, atomRank: 1)
!2387 = !DILocation(line: 593, column: 44, scope: !2388, atomGroup: 39, atomRank: 1)
!2388 = distinct !DILexicalBlock(scope: !2384, file: !315, line: 592, column: 68)
!2389 = !DILocation(line: 594, column: 38, scope: !2388, atomGroup: 40, atomRank: 2)
!2390 = !DILocation(line: 595, column: 25, scope: !2388)
!2391 = !DILocation(line: 597, column: 40, scope: !2392, atomGroup: 41, atomRank: 2)
!2392 = distinct !DILexicalBlock(scope: !2377, file: !315, line: 596, column: 28)
!2393 = !DILocation(line: 597, column: 40, scope: !2392, atomGroup: 41, atomRank: 1)
!2394 = !DILocation(line: 598, column: 44, scope: !2395, atomGroup: 42, atomRank: 2)
!2395 = distinct !DILexicalBlock(scope: !2392, file: !315, line: 598, column: 29)
!2396 = !DILocation(line: 598, column: 44, scope: !2395, atomGroup: 42, atomRank: 1)
!2397 = !DILocation(line: 599, column: 44, scope: !2398, atomGroup: 43, atomRank: 1)
!2398 = distinct !DILexicalBlock(scope: !2395, file: !315, line: 598, column: 55)
!2399 = !DILocation(line: 600, column: 38, scope: !2398, atomGroup: 44, atomRank: 2)
!2400 = !DILocation(line: 601, column: 25, scope: !2398)
!2401 = !DILocation(line: 0, scope: !2377)
!2402 = !DILocation(line: 604, column: 26, scope: !2403)
!2403 = distinct !DILexicalBlock(scope: !2364, file: !315, line: 604, column: 21)
!2404 = !DILocation(line: 604, column: 42, scope: !2403, atomGroup: 45, atomRank: 2)
!2405 = !DILocation(line: 604, column: 42, scope: !2403, atomGroup: 45, atomRank: 1)
!2406 = !DILocation(line: 605, column: 28, scope: !2407)
!2407 = distinct !DILexicalBlock(scope: !2403, file: !315, line: 604, column: 52)
!2408 = !DILocation(line: 605, column: 41, scope: !2407, atomGroup: 46, atomRank: 2)
!2409 = !DILocation(line: 606, column: 30, scope: !2407)
!2410 = !DILocation(line: 606, column: 51, scope: !2407)
!2411 = !DILocation(line: 606, column: 68, scope: !2407)
!2412 = !DILocation(line: 606, column: 44, scope: !2407, atomGroup: 47, atomRank: 2)
!2413 = !DILocation(line: 607, column: 31, scope: !2407, atomGroup: 48, atomRank: 2)
!2414 = !DILocation(line: 607, column: 31, scope: !2407, atomGroup: 48, atomRank: 1)
!2415 = !DILocation(line: 608, column: 36, scope: !2416)
!2416 = distinct !DILexicalBlock(scope: !2407, file: !315, line: 608, column: 25)
!2417 = !DILocation(line: 608, column: 36, scope: !2416, atomGroup: 49, atomRank: 2)
!2418 = !DILocation(line: 608, column: 25, scope: !2416, atomGroup: 49, atomRank: 1)
!2419 = !DILocation(line: 609, column: 41, scope: !2420, atomGroup: 50, atomRank: 2)
!2420 = distinct !DILexicalBlock(scope: !2416, file: !315, line: 608, column: 46)
!2421 = !DILocation(line: 609, column: 41, scope: !2420, atomGroup: 50, atomRank: 1)
!2422 = !DILocation(line: 610, column: 53, scope: !2423)
!2423 = distinct !DILexicalBlock(scope: !2420, file: !315, line: 610, column: 29)
!2424 = !DILocation(line: 610, column: 45, scope: !2423, atomGroup: 51, atomRank: 2)
!2425 = !DILocation(line: 610, column: 45, scope: !2423, atomGroup: 51, atomRank: 1)
!2426 = !DILocation(line: 611, column: 45, scope: !2427, atomGroup: 52, atomRank: 1)
!2427 = distinct !DILexicalBlock(scope: !2423, file: !315, line: 610, column: 70)
!2428 = !DILocation(line: 612, column: 38, scope: !2427, atomGroup: 53, atomRank: 2)
!2429 = !DILocation(line: 613, column: 25, scope: !2427)
!2430 = !DILocation(line: 615, column: 41, scope: !2431, atomGroup: 54, atomRank: 2)
!2431 = distinct !DILexicalBlock(scope: !2416, file: !315, line: 614, column: 28)
!2432 = !DILocation(line: 615, column: 41, scope: !2431, atomGroup: 54, atomRank: 1)
!2433 = !DILocation(line: 616, column: 45, scope: !2434, atomGroup: 55, atomRank: 2)
!2434 = distinct !DILexicalBlock(scope: !2431, file: !315, line: 616, column: 29)
!2435 = !DILocation(line: 616, column: 45, scope: !2434, atomGroup: 55, atomRank: 1)
!2436 = !DILocation(line: 617, column: 45, scope: !2437, atomGroup: 56, atomRank: 1)
!2437 = distinct !DILexicalBlock(scope: !2434, file: !315, line: 616, column: 56)
!2438 = !DILocation(line: 618, column: 38, scope: !2437, atomGroup: 57, atomRank: 2)
!2439 = !DILocation(line: 619, column: 25, scope: !2437)
!2440 = !DILocation(line: 0, scope: !2416)
!2441 = !DILocation(line: 623, column: 27, scope: !2292)
!2442 = !DILocation(line: 623, column: 97, scope: !2292)
!2443 = !DILocation(line: 623, column: 67, scope: !2292)
!2444 = !DILocation(line: 623, column: 13, scope: !2292)
!2445 = !DILocation(line: 624, column: 22, scope: !2446)
!2446 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 624, column: 17)
!2447 = !DILocation(line: 624, column: 28, scope: !2446)
!2448 = !DILocation(line: 624, column: 28, scope: !2446, atomGroup: 58, atomRank: 2)
!2449 = !DILocation(line: 0, scope: !2446)
!2450 = !DILocation(line: 624, column: 17, scope: !2446, atomGroup: 58, atomRank: 1)
!2451 = !DILocation(line: 625, column: 56, scope: !2452)
!2452 = distinct !DILexicalBlock(scope: !2446, file: !315, line: 624, column: 38)
!2453 = !DILocation(line: 625, column: 26, scope: !2452)
!2454 = !DILocation(line: 625, column: 17, scope: !2452)
!2455 = !DILocation(line: 626, column: 56, scope: !2452)
!2456 = !DILocation(line: 626, column: 26, scope: !2452)
!2457 = !DILocation(line: 626, column: 17, scope: !2452)
!2458 = !DILocation(line: 627, column: 13, scope: !2452)
!2459 = !DILocation(line: 628, column: 56, scope: !2460)
!2460 = distinct !DILexicalBlock(scope: !2446, file: !315, line: 627, column: 20)
!2461 = !DILocation(line: 628, column: 26, scope: !2460)
!2462 = !DILocation(line: 628, column: 17, scope: !2460)
!2463 = !DILocation(line: 629, column: 130, scope: !2460)
!2464 = !DILocation(line: 629, column: 100, scope: !2460)
!2465 = !DILocation(line: 629, column: 17, scope: !2460)
!2466 = !DILocation(line: 631, column: 128, scope: !2292)
!2467 = !DILocation(line: 631, column: 98, scope: !2292)
!2468 = !DILocation(line: 631, column: 13, scope: !2292)
!2469 = !DILocation(line: 632, column: 13, scope: !2292)
!2470 = !DILocation(line: 633, column: 21, scope: !2471)
!2471 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 633, column: 17)
!2472 = !DILocation(line: 633, column: 27, scope: !2471)
!2473 = !DILocation(line: 633, column: 27, scope: !2471, atomGroup: 59, atomRank: 2)
!2474 = !DILocation(line: 633, column: 35, scope: !2471, atomGroup: 59, atomRank: 1)
!2475 = !DILocation(line: 633, column: 43, scope: !2471)
!2476 = !DILocation(line: 633, column: 49, scope: !2471)
!2477 = !DILocation(line: 633, column: 49, scope: !2471, atomGroup: 60, atomRank: 2)
!2478 = !DILocation(line: 633, column: 35, scope: !2471, atomGroup: 60, atomRank: 1)
!2479 = !DILocation(line: 634, column: 57, scope: !2480)
!2480 = distinct !DILexicalBlock(scope: !2471, file: !315, line: 633, column: 59)
!2481 = !DILocation(line: 634, column: 27, scope: !2480)
!2482 = !DILocation(line: 634, column: 17, scope: !2480)
!2483 = !DILocation(line: 635, column: 26, scope: !2480)
!2484 = !DILocation(line: 635, column: 26, scope: !2480, atomGroup: 61, atomRank: 2)
!2485 = !DILocation(line: 635, column: 26, scope: !2480, atomGroup: 61, atomRank: 1)
!2486 = !DILocation(line: 637, column: 20, scope: !2487)
!2487 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 637, column: 17)
!2488 = !DILocation(line: 636, column: 13, scope: !2480)
!2489 = !DILocation(line: 637, column: 26, scope: !2487)
!2490 = !DILocation(line: 637, column: 26, scope: !2487, atomGroup: 62, atomRank: 2)
!2491 = !DILocation(line: 637, column: 26, scope: !2487, atomGroup: 62, atomRank: 1)
!2492 = !DILocation(line: 638, column: 24, scope: !2493)
!2493 = distinct !DILexicalBlock(scope: !2487, file: !315, line: 637, column: 34)
!2494 = !DILocation(line: 638, column: 35, scope: !2493)
!2495 = !DILocation(line: 638, column: 30, scope: !2493, atomGroup: 63, atomRank: 2)
!2496 = !DILocation(line: 639, column: 30, scope: !2493, atomGroup: 64, atomRank: 2)
!2497 = !DILocation(line: 640, column: 28, scope: !2493)
!2498 = !DILocation(line: 640, column: 25, scope: !2493)
!2499 = !DILocation(line: 640, column: 35, scope: !2493, atomGroup: 65, atomRank: 3)
!2500 = !DILocation(line: 640, column: 25, scope: !2493, atomGroup: 65, atomRank: 2)
!2501 = !DILocation(line: 641, column: 39, scope: !2493)
!2502 = !DILocation(line: 641, column: 34, scope: !2493)
!2503 = !DILocation(line: 641, column: 32, scope: !2493)
!2504 = !DILocation(line: 641, column: 25, scope: !2493)
!2505 = !DILocation(line: 641, column: 50, scope: !2493)
!2506 = !DILocation(line: 641, column: 45, scope: !2493, atomGroup: 66, atomRank: 2)
!2507 = !DILocation(line: 641, column: 20, scope: !2493)
!2508 = !DILocation(line: 641, column: 23, scope: !2493, atomGroup: 66, atomRank: 1)
!2509 = !DILocation(line: 642, column: 36, scope: !2493)
!2510 = !DILocation(line: 642, column: 31, scope: !2493, atomGroup: 67, atomRank: 2)
!2511 = !DILocation(line: 642, column: 20, scope: !2493)
!2512 = !DILocation(line: 642, column: 23, scope: !2493, atomGroup: 67, atomRank: 1)
!2513 = !DILocation(line: 643, column: 39, scope: !2493)
!2514 = !DILocation(line: 643, column: 34, scope: !2493)
!2515 = !DILocation(line: 643, column: 32, scope: !2493)
!2516 = !DILocation(line: 643, column: 25, scope: !2493)
!2517 = !DILocation(line: 643, column: 50, scope: !2493)
!2518 = !DILocation(line: 643, column: 45, scope: !2493, atomGroup: 68, atomRank: 2)
!2519 = !DILocation(line: 643, column: 20, scope: !2493)
!2520 = !DILocation(line: 643, column: 23, scope: !2493, atomGroup: 68, atomRank: 1)
!2521 = !DILocation(line: 644, column: 36, scope: !2493)
!2522 = !DILocation(line: 644, column: 31, scope: !2493, atomGroup: 69, atomRank: 2)
!2523 = !DILocation(line: 644, column: 20, scope: !2493)
!2524 = !DILocation(line: 644, column: 23, scope: !2493, atomGroup: 69, atomRank: 1)
!2525 = !DILocation(line: 645, column: 26, scope: !2493, atomGroup: 70, atomRank: 1)
!2526 = !DILocation(line: 646, column: 29, scope: !2527)
!2527 = distinct !DILexicalBlock(scope: !2493, file: !315, line: 646, column: 21)
!2528 = !DILocation(line: 646, column: 23, scope: !2527, atomGroup: 71, atomRank: 2)
!2529 = !DILocation(line: 646, column: 23, scope: !2527, atomGroup: 71, atomRank: 1)
!2530 = !DILocation(line: 647, column: 34, scope: !2531, atomGroup: 72, atomRank: 2)
!2531 = distinct !DILexicalBlock(scope: !2527, file: !315, line: 646, column: 41)
!2532 = !DILocation(line: 647, column: 30, scope: !2531, atomGroup: 72, atomRank: 1)
!2533 = !DILocation(line: 648, column: 17, scope: !2531)
!2534 = !DILocation(line: 650, column: 20, scope: !2535)
!2535 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 650, column: 17)
!2536 = !DILocation(line: 650, column: 26, scope: !2535)
!2537 = !DILocation(line: 650, column: 26, scope: !2535, atomGroup: 73, atomRank: 2)
!2538 = !DILocation(line: 0, scope: !2535)
!2539 = !DILocation(line: 650, column: 26, scope: !2535, atomGroup: 73, atomRank: 1)
!2540 = !DILocation(line: 651, column: 97, scope: !2541)
!2541 = distinct !DILexicalBlock(scope: !2535, file: !315, line: 650, column: 35)
!2542 = !DILocation(line: 651, column: 67, scope: !2541)
!2543 = !DILocation(line: 651, column: 17, scope: !2541)
!2544 = !DILocation(line: 652, column: 134, scope: !2541)
!2545 = !DILocation(line: 652, column: 104, scope: !2541)
!2546 = !DILocation(line: 652, column: 17, scope: !2541)
!2547 = !DILocation(line: 653, column: 13, scope: !2541)
!2548 = !DILocation(line: 654, column: 96, scope: !2549)
!2549 = distinct !DILexicalBlock(scope: !2535, file: !315, line: 653, column: 20)
!2550 = !DILocation(line: 654, column: 66, scope: !2549)
!2551 = !DILocation(line: 654, column: 17, scope: !2549)
!2552 = !DILocation(line: 656, column: 54, scope: !2292)
!2553 = !DILocation(line: 656, column: 13, scope: !2292)
!2554 = !DILocation(line: 657, column: 22, scope: !2555)
!2555 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 657, column: 17)
!2556 = !DILocation(line: 657, column: 28, scope: !2555)
!2557 = !DILocation(line: 657, column: 28, scope: !2555, atomGroup: 74, atomRank: 2)
!2558 = !DILocation(line: 657, column: 17, scope: !2555, atomGroup: 74, atomRank: 1)
!2559 = !DILocation(line: 658, column: 24, scope: !2560)
!2560 = distinct !DILexicalBlock(scope: !2555, file: !315, line: 657, column: 38)
!2561 = !DILocation(line: 658, column: 37, scope: !2560)
!2562 = !DILocation(line: 659, column: 28, scope: !2560, atomGroup: 76, atomRank: 2)
!2563 = !DILocation(line: 659, column: 28, scope: !2560, atomGroup: 76, atomRank: 1)
!2564 = !DILocation(line: 660, column: 32, scope: !2565, atomGroup: 77, atomRank: 2)
!2565 = distinct !DILexicalBlock(scope: !2560, file: !315, line: 660, column: 21)
!2566 = !DILocation(line: 660, column: 32, scope: !2565, atomGroup: 77, atomRank: 1)
!2567 = !DILocation(line: 661, column: 30, scope: !2568, atomGroup: 78, atomRank: 2)
!2568 = distinct !DILexicalBlock(scope: !2565, file: !315, line: 660, column: 46)
!2569 = !DILocation(line: 661, column: 30, scope: !2568, atomGroup: 78, atomRank: 1)
!2570 = !DILocation(line: 662, column: 17, scope: !2568)
!2571 = !DILocation(line: 658, column: 32, scope: !2560, atomGroup: 75, atomRank: 2)
!2572 = !DILocation(line: 663, column: 30, scope: !2573)
!2573 = distinct !DILexicalBlock(scope: !2565, file: !315, line: 662, column: 24)
!2574 = !DILocation(line: 663, column: 32, scope: !2573)
!2575 = !DILocation(line: 663, column: 32, scope: !2573, atomGroup: 79, atomRank: 2)
!2576 = !DILocation(line: 663, column: 32, scope: !2573, atomGroup: 79, atomRank: 1)
!2577 = !DILocation(line: 666, column: 20, scope: !2578)
!2578 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 666, column: 17)
!2579 = !DILocation(line: 666, column: 30, scope: !2578)
!2580 = !DILocation(line: 666, column: 24, scope: !2578, atomGroup: 80, atomRank: 2)
!2581 = !DILocation(line: 666, column: 24, scope: !2578, atomGroup: 80, atomRank: 1)
!2582 = !DILocation(line: 667, column: 32, scope: !2583)
!2583 = distinct !DILexicalBlock(scope: !2584, file: !315, line: 667, column: 21)
!2584 = distinct !DILexicalBlock(scope: !2578, file: !315, line: 666, column: 41)
!2585 = !DILocation(line: 667, column: 32, scope: !2583, atomGroup: 81, atomRank: 2)
!2586 = !DILocation(line: 667, column: 21, scope: !2583, atomGroup: 81, atomRank: 1)
!2587 = !DILocation(line: 668, column: 28, scope: !2588)
!2588 = distinct !DILexicalBlock(scope: !2583, file: !315, line: 667, column: 42)
!2589 = !DILocation(line: 668, column: 42, scope: !2588)
!2590 = !DILocation(line: 669, column: 33, scope: !2588, atomGroup: 83, atomRank: 2)
!2591 = !DILocation(line: 669, column: 33, scope: !2588, atomGroup: 83, atomRank: 1)
!2592 = !DILocation(line: 670, column: 37, scope: !2593, atomGroup: 84, atomRank: 2)
!2593 = distinct !DILexicalBlock(scope: !2588, file: !315, line: 670, column: 25)
!2594 = !DILocation(line: 670, column: 37, scope: !2593, atomGroup: 84, atomRank: 1)
!2595 = !DILocation(line: 671, column: 34, scope: !2596)
!2596 = distinct !DILexicalBlock(scope: !2593, file: !315, line: 670, column: 48)
!2597 = !DILocation(line: 671, column: 36, scope: !2596, atomGroup: 85, atomRank: 1)
!2598 = !DILocation(line: 672, column: 34, scope: !2596, atomGroup: 86, atomRank: 2)
!2599 = !DILocation(line: 672, column: 34, scope: !2596, atomGroup: 86, atomRank: 1)
!2600 = !DILocation(line: 673, column: 21, scope: !2596)
!2601 = !DILocation(line: 668, column: 37, scope: !2588, atomGroup: 82, atomRank: 2)
!2602 = !DILocation(line: 674, column: 34, scope: !2603)
!2603 = distinct !DILexicalBlock(scope: !2593, file: !315, line: 673, column: 28)
!2604 = !DILocation(line: 674, column: 36, scope: !2603)
!2605 = !DILocation(line: 674, column: 36, scope: !2603, atomGroup: 87, atomRank: 2)
!2606 = !DILocation(line: 674, column: 36, scope: !2603, atomGroup: 87, atomRank: 1)
!2607 = !DILocation(line: 677, column: 30, scope: !2608)
!2608 = distinct !DILexicalBlock(scope: !2583, file: !315, line: 676, column: 24)
!2609 = !DILocation(line: 677, column: 32, scope: !2608, atomGroup: 88, atomRank: 1)
!2610 = !DILocation(line: 680, column: 22, scope: !2611)
!2611 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 680, column: 17)
!2612 = !DILocation(line: 680, column: 28, scope: !2611)
!2613 = !DILocation(line: 680, column: 28, scope: !2611, atomGroup: 89, atomRank: 2)
!2614 = !DILocation(line: 680, column: 28, scope: !2611, atomGroup: 89, atomRank: 1)
!2615 = !DILocation(line: 681, column: 26, scope: !2616)
!2616 = distinct !DILexicalBlock(scope: !2617, file: !315, line: 681, column: 21)
!2617 = distinct !DILexicalBlock(scope: !2611, file: !315, line: 680, column: 36)
!2618 = !DILocation(line: 681, column: 36, scope: !2616, atomGroup: 90, atomRank: 2)
!2619 = !DILocation(line: 681, column: 36, scope: !2616, atomGroup: 90, atomRank: 1)
!2620 = !DILocation(line: 682, column: 28, scope: !2621)
!2621 = distinct !DILexicalBlock(scope: !2616, file: !315, line: 681, column: 46)
!2622 = !DILocation(line: 682, column: 40, scope: !2621, atomGroup: 91, atomRank: 2)
!2623 = !DILocation(line: 683, column: 25, scope: !2621)
!2624 = !DILocation(line: 683, column: 43, scope: !2621)
!2625 = !DILocation(line: 683, column: 62, scope: !2621)
!2626 = !DILocation(line: 683, column: 41, scope: !2621, atomGroup: 92, atomRank: 2)
!2627 = !DILocation(line: 684, column: 32, scope: !2621)
!2628 = !DILocation(line: 684, column: 32, scope: !2621, atomGroup: 93, atomRank: 2)
!2629 = !DILocation(line: 684, column: 32, scope: !2621, atomGroup: 93, atomRank: 1)
!2630 = !DILocation(line: 685, column: 25, scope: !2621)
!2631 = !DILocation(line: 685, column: 43, scope: !2621)
!2632 = !DILocation(line: 685, column: 62, scope: !2621)
!2633 = !DILocation(line: 685, column: 41, scope: !2621, atomGroup: 94, atomRank: 2)
!2634 = !DILocation(line: 686, column: 30, scope: !2621)
!2635 = !DILocation(line: 686, column: 32, scope: !2621)
!2636 = !DILocation(line: 686, column: 32, scope: !2621, atomGroup: 95, atomRank: 2)
!2637 = !DILocation(line: 686, column: 32, scope: !2621, atomGroup: 95, atomRank: 1)
!2638 = !DILocation(line: 687, column: 25, scope: !2621)
!2639 = !DILocation(line: 687, column: 43, scope: !2621)
!2640 = !DILocation(line: 687, column: 62, scope: !2621)
!2641 = !DILocation(line: 687, column: 41, scope: !2621, atomGroup: 96, atomRank: 2)
!2642 = !DILocation(line: 688, column: 30, scope: !2621)
!2643 = !DILocation(line: 688, column: 32, scope: !2621)
!2644 = !DILocation(line: 688, column: 32, scope: !2621, atomGroup: 97, atomRank: 2)
!2645 = !DILocation(line: 688, column: 32, scope: !2621, atomGroup: 97, atomRank: 1)
!2646 = !DILocation(line: 689, column: 36, scope: !2647)
!2647 = distinct !DILexicalBlock(scope: !2621, file: !315, line: 689, column: 25)
!2648 = !DILocation(line: 689, column: 36, scope: !2647, atomGroup: 98, atomRank: 2)
!2649 = !DILocation(line: 689, column: 25, scope: !2647, atomGroup: 98, atomRank: 1)
!2650 = !DILocation(line: 690, column: 40, scope: !2651, atomGroup: 99, atomRank: 2)
!2651 = distinct !DILexicalBlock(scope: !2647, file: !315, line: 689, column: 46)
!2652 = !DILocation(line: 690, column: 40, scope: !2651, atomGroup: 99, atomRank: 1)
!2653 = !DILocation(line: 691, column: 52, scope: !2654)
!2654 = distinct !DILexicalBlock(scope: !2651, file: !315, line: 691, column: 29)
!2655 = !DILocation(line: 691, column: 44, scope: !2654, atomGroup: 100, atomRank: 2)
!2656 = !DILocation(line: 691, column: 44, scope: !2654, atomGroup: 100, atomRank: 1)
!2657 = !DILocation(line: 692, column: 44, scope: !2658, atomGroup: 101, atomRank: 1)
!2658 = distinct !DILexicalBlock(scope: !2654, file: !315, line: 691, column: 63)
!2659 = !DILocation(line: 693, column: 38, scope: !2658, atomGroup: 102, atomRank: 2)
!2660 = !DILocation(line: 694, column: 25, scope: !2658)
!2661 = !DILocation(line: 696, column: 40, scope: !2662, atomGroup: 103, atomRank: 2)
!2662 = distinct !DILexicalBlock(scope: !2647, file: !315, line: 695, column: 28)
!2663 = !DILocation(line: 696, column: 40, scope: !2662, atomGroup: 103, atomRank: 1)
!2664 = !DILocation(line: 697, column: 44, scope: !2665, atomGroup: 104, atomRank: 2)
!2665 = distinct !DILexicalBlock(scope: !2662, file: !315, line: 697, column: 29)
!2666 = !DILocation(line: 697, column: 44, scope: !2665, atomGroup: 104, atomRank: 1)
!2667 = !DILocation(line: 698, column: 44, scope: !2668, atomGroup: 105, atomRank: 1)
!2668 = distinct !DILexicalBlock(scope: !2665, file: !315, line: 697, column: 55)
!2669 = !DILocation(line: 699, column: 38, scope: !2668, atomGroup: 106, atomRank: 2)
!2670 = !DILocation(line: 700, column: 25, scope: !2668)
!2671 = !DILocation(line: 704, column: 26, scope: !2672)
!2672 = distinct !DILexicalBlock(scope: !2292, file: !315, line: 704, column: 17)
!2673 = !DILocation(line: 704, column: 28, scope: !2672, atomGroup: 107, atomRank: 2)
!2674 = !DILocation(line: 704, column: 38, scope: !2672, atomGroup: 107, atomRank: 1)
!2675 = !DILocation(line: 704, column: 44, scope: !2672)
!2676 = !DILocation(line: 704, column: 50, scope: !2672, atomGroup: 108, atomRank: 2)
!2677 = !DILocation(line: 704, column: 60, scope: !2672, atomGroup: 108, atomRank: 1)
!2678 = !DILocation(line: 704, column: 66, scope: !2672)
!2679 = !DILocation(line: 704, column: 73, scope: !2672, atomGroup: 109, atomRank: 2)
!2680 = !DILocation(line: 704, column: 60, scope: !2672, atomGroup: 109, atomRank: 1)
!2681 = !DILocation(line: 705, column: 26, scope: !2682, atomGroup: 110, atomRank: 2)
!2682 = distinct !DILexicalBlock(scope: !2672, file: !315, line: 704, column: 84)
!2683 = !DILocation(line: 705, column: 26, scope: !2682, atomGroup: 110, atomRank: 1)
!2684 = !DILocation(line: 706, column: 13, scope: !2682)
!2685 = !DILocation(line: 707, column: 26, scope: !2686, atomGroup: 111, atomRank: 2)
!2686 = distinct !DILexicalBlock(scope: !2672, file: !315, line: 706, column: 20)
!2687 = !DILocation(line: 707, column: 26, scope: !2686, atomGroup: 111, atomRank: 1)
!2688 = !DILocation(line: 708, column: 30, scope: !2686, atomGroup: 112, atomRank: 3)
!2689 = !DILocation(line: 708, column: 17, scope: !2686, atomGroup: 112, atomRank: 1)
!2690 = !DILocation(line: 710, column: 30, scope: !2691, atomGroup: 113, atomRank: 2)
!2691 = distinct !DILexicalBlock(scope: !2686, file: !315, line: 708, column: 37)
!2692 = !DILocation(line: 710, column: 30, scope: !2691, atomGroup: 113, atomRank: 1)
!2693 = !DILocation(line: 711, column: 30, scope: !2694)
!2694 = distinct !DILexicalBlock(scope: !2691, file: !315, line: 711, column: 25)
!2695 = !DILocation(line: 711, column: 38, scope: !2694, atomGroup: 114, atomRank: 2)
!2696 = !DILocation(line: 711, column: 38, scope: !2694, atomGroup: 114, atomRank: 1)
!2697 = !DILocation(line: 712, column: 35, scope: !2698, atomGroup: 115, atomRank: 2)
!2698 = distinct !DILexicalBlock(scope: !2694, file: !315, line: 711, column: 44)
!2699 = !DILocation(line: 712, column: 35, scope: !2698, atomGroup: 115, atomRank: 1)
!2700 = !DILocation(line: 713, column: 21, scope: !2698)
!2701 = !DILocation(line: 717, column: 30, scope: !2691, atomGroup: 117, atomRank: 2)
!2702 = !DILocation(line: 717, column: 30, scope: !2691, atomGroup: 117, atomRank: 1)
!2703 = !DILocation(line: 718, column: 31, scope: !2691, atomGroup: 118, atomRank: 2)
!2704 = !DILocation(line: 718, column: 31, scope: !2691, atomGroup: 118, atomRank: 1)
!2705 = !DILocation(line: 719, column: 32, scope: !2706)
!2706 = distinct !DILexicalBlock(scope: !2691, file: !315, line: 719, column: 25)
!2707 = !DILocation(line: 719, column: 38, scope: !2706)
!2708 = !DILocation(line: 719, column: 38, scope: !2706, atomGroup: 119, atomRank: 2)
!2709 = !DILocation(line: 719, column: 25, scope: !2706, atomGroup: 119, atomRank: 1)
!2710 = !DILocation(line: 720, column: 34, scope: !2711, atomGroup: 120, atomRank: 2)
!2711 = distinct !DILexicalBlock(scope: !2706, file: !315, line: 719, column: 44)
!2712 = !DILocation(line: 720, column: 34, scope: !2711, atomGroup: 120, atomRank: 1)
!2713 = !DILocation(line: 721, column: 35, scope: !2711, atomGroup: 121, atomRank: 2)
!2714 = !DILocation(line: 721, column: 35, scope: !2711, atomGroup: 121, atomRank: 1)
!2715 = !DILocation(line: 722, column: 21, scope: !2711)
!2716 = !DILocation(line: 726, column: 20, scope: !2292, atomGroup: 123, atomRank: 2)
!2717 = !DILocation(line: 726, column: 20, scope: !2292, atomGroup: 123, atomRank: 1)
!2718 = !DILocation(line: 728, column: 9, scope: !2292)
!2719 = !DILocation(line: 729, column: 35, scope: !2720)
!2720 = distinct !DILexicalBlock(scope: !2286, file: !315, line: 728, column: 16)
!2721 = !DILocation(line: 0, scope: !1589, inlinedAt: !2722)
!2722 = distinct !DILocation(line: 729, column: 13, scope: !2720)
!2723 = !DILocation(line: 316, column: 12, scope: !1597, inlinedAt: !2722)
!2724 = !DILocation(line: 316, column: 17, scope: !1597, inlinedAt: !2722, atomGroup: 1, atomRank: 2)
!2725 = !DILocation(line: 0, scope: !1597, inlinedAt: !2722)
!2726 = !DILocation(line: 316, column: 17, scope: !1597, inlinedAt: !2722, atomGroup: 1, atomRank: 1)
!2727 = !DILocation(line: 317, column: 18, scope: !1602, inlinedAt: !2722)
!2728 = !DILocation(line: 317, column: 23, scope: !1602, inlinedAt: !2722, atomGroup: 2, atomRank: 1)
!2729 = !DILocation(line: 318, column: 5, scope: !1602, inlinedAt: !2722)
!2730 = !DILocation(line: 319, column: 17, scope: !1606, inlinedAt: !2722, atomGroup: 3, atomRank: 1)
!2731 = !DILocation(line: 321, column: 17, scope: !1609, inlinedAt: !2722, atomGroup: 4, atomRank: 2)
!2732 = !DILocation(line: 0, scope: !1609, inlinedAt: !2722)
!2733 = !DILocation(line: 321, column: 17, scope: !1609, inlinedAt: !2722, atomGroup: 4, atomRank: 1)
!2734 = !DILocation(line: 322, column: 18, scope: !1613, inlinedAt: !2722)
!2735 = !DILocation(line: 322, column: 23, scope: !1613, inlinedAt: !2722, atomGroup: 5, atomRank: 1)
!2736 = !DILocation(line: 323, column: 5, scope: !1613, inlinedAt: !2722)
!2737 = !DILocation(line: 324, column: 17, scope: !1617, inlinedAt: !2722, atomGroup: 6, atomRank: 1)
!2738 = !DILocation(line: 326, column: 5, scope: !1589, inlinedAt: !2722)
!2739 = !DILocation(line: 326, column: 15, scope: !1589, inlinedAt: !2722)
!2740 = !DILocation(line: 326, column: 19, scope: !1589, inlinedAt: !2722)
!2741 = !DILocation(line: 326, column: 19, scope: !1589, inlinedAt: !2722, atomGroup: 7, atomRank: 2)
!2742 = !DILocation(line: 326, column: 19, scope: !1589, inlinedAt: !2722, atomGroup: 7, atomRank: 1)
!2743 = !DILocation(line: 730, column: 16, scope: !2720)
!2744 = !DILocation(line: 730, column: 22, scope: !2720, atomGroup: 125, atomRank: 1)
!2745 = !DILocation(line: 732, column: 22, scope: !2720)
!2746 = !DILocation(line: 732, column: 22, scope: !2720, atomGroup: 127, atomRank: 3)
!2747 = !DILocation(line: 732, column: 22, scope: !2720, atomGroup: 127, atomRank: 1)
!2748 = !DILocation(line: 0, scope: !2286)
!2749 = !DILocation(line: 734, column: 16, scope: !2287, atomGroup: 128, atomRank: 2)
!2750 = !DILocation(line: 736, column: 19, scope: !2260, atomGroup: 130, atomRank: 1)
!2751 = !DILocation(line: 736, column: 5, scope: !2287, atomGroup: 131, atomRank: 1)
!2752 = distinct !{!2752, !2284, !2753}
!2753 = !DILocation(line: 736, column: 23, scope: !2260)
!2754 = !DILocation(line: 737, column: 1, scope: !2260, atomGroup: 132, atomRank: 1)
!2755 = !DISubprogram(name: "Vec4_Clamp", scope: !315, file: !315, line: 32, type: !2756, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2756 = !DISubroutineType(types: !2757)
!2757 = !{null, !935, !935, !16, !16}
!2758 = distinct !DISubprogram(name: "EftPtcl_Emit", scope: !315, file: !315, line: 823, type: !304, scopeLine: 823, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2759, keyInstructions: true)
!2759 = !{!2760, !2761, !2762, !2764, !2765, !2767}
!2760 = !DILocalVariable(name: "w", arg: 1, scope: !2758, file: !315, line: 823, type: !100)
!2761 = !DILocalVariable(name: "w2", arg: 2, scope: !2758, file: !315, line: 823, type: !100)
!2762 = !DILocalVariable(name: "cur", scope: !2758, file: !315, line: 824, type: !2763)
!2763 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!2764 = !DILocalVariable(name: "n", scope: !2758, file: !315, line: 825, type: !76)
!2765 = !DILocalVariable(name: "free", scope: !2766, file: !315, line: 828, type: !76)
!2766 = distinct !DILexicalBlock(scope: !2758, file: !315, line: 827, column: 36)
!2767 = !DILocalVariable(name: "any", scope: !2766, file: !315, line: 829, type: !76)
!2768 = !DILocation(line: 0, scope: !2758)
!2769 = !DILocation(line: 827, column: 15, scope: !2758)
!2770 = !DILocation(line: 827, column: 25, scope: !2758, atomGroup: 198, atomRank: 1)
!2771 = !DILocation(line: 827, column: 5, scope: !2758, atomGroup: 199, atomRank: 1)
!2772 = !DILocation(line: 824, column: 43, scope: !2758, atomGroup: 1, atomRank: 3)
!2773 = !DILocation(line: 824, column: 39, scope: !2758, atomGroup: 1, atomRank: 2)
!2774 = !DILocation(line: 828, column: 27, scope: !2766)
!2775 = !DILocation(line: 828, column: 87, scope: !2766)
!2776 = !DILocation(line: 831, column: 18, scope: !2777, atomGroup: 363, atomRank: 2)
!2777 = distinct !DILexicalBlock(scope: !2766, file: !315, line: 831, column: 13)
!2778 = !DILocation(line: 831, column: 18, scope: !2777, atomGroup: 363, atomRank: 1)
!2779 = !DILocation(line: 0, scope: !2766)
!2780 = !DILocation(line: 831, column: 18, scope: !2777, atomGroup: 7, atomRank: 2)
!2781 = !DILocation(line: 831, column: 18, scope: !2777, atomGroup: 7, atomRank: 1)
!2782 = !DILocation(line: 828, column: 24, scope: !2766, atomGroup: 5, atomRank: 2)
!2783 = !DILocation(line: 832, column: 22, scope: !2784, atomGroup: 8, atomRank: 3)
!2784 = distinct !DILexicalBlock(scope: !2777, file: !315, line: 831, column: 23)
!2785 = !DILocation(line: 832, column: 17, scope: !2784, atomGroup: 8, atomRank: 2)
!2786 = !DILocation(line: 833, column: 22, scope: !2787)
!2787 = distinct !DILexicalBlock(scope: !2784, file: !315, line: 833, column: 17)
!2788 = !DILocation(line: 833, column: 33, scope: !2787, atomGroup: 9, atomRank: 2)
!2789 = !DILocation(line: 833, column: 33, scope: !2787, atomGroup: 9, atomRank: 1)
!2790 = !DILocation(line: 834, column: 21, scope: !2791)
!2791 = distinct !DILexicalBlock(scope: !2787, file: !315, line: 833, column: 43)
!2792 = !DILocation(line: 834, column: 49, scope: !2791)
!2793 = !DILocation(line: 834, column: 44, scope: !2791)
!2794 = !DILocation(line: 834, column: 61, scope: !2791)
!2795 = !DILocation(line: 834, column: 41, scope: !2791)
!2796 = !DILocation(line: 834, column: 23, scope: !2791, atomGroup: 10, atomRank: 3)
!2797 = !DILocation(line: 834, column: 21, scope: !2791, atomGroup: 10, atomRank: 2)
!2798 = !DILocation(line: 835, column: 13, scope: !2791)
!2799 = !DILocation(line: 0, scope: !2784)
!2800 = !DILocation(line: 837, column: 22, scope: !2801, atomGroup: 12, atomRank: 1)
!2801 = distinct !DILexicalBlock(scope: !2784, file: !315, line: 837, column: 17)
!2802 = !DILocation(line: 842, column: 13, scope: !2803)
!2803 = distinct !DILexicalBlock(scope: !2804, file: !315, line: 841, column: 18)
!2804 = distinct !DILexicalBlock(scope: !2766, file: !315, line: 841, column: 13)
!2805 = !DILocation(line: 844, column: 30, scope: !2766)
!2806 = !DILocation(line: 844, column: 22, scope: !2766)
!2807 = !DILocation(line: 844, column: 22, scope: !2766, atomGroup: 15, atomRank: 2)
!2808 = !DILocation(line: 844, column: 22, scope: !2766, atomGroup: 15, atomRank: 1)
!2809 = !DILocation(line: 827, column: 25, scope: !2758, atomGroup: 3, atomRank: 1)
!2810 = !DILocation(line: 827, column: 5, scope: !2758, atomGroup: 4, atomRank: 1)
!2811 = !DILocation(line: 844, column: 22, scope: !2766, atomGroup: 133, atomRank: 2)
!2812 = !DILocation(line: 844, column: 22, scope: !2766, atomGroup: 133, atomRank: 1)
!2813 = !DILocation(line: 849, column: 1, scope: !2758, atomGroup: 18, atomRank: 1)
!2814 = distinct !DISubprogram(name: "EftPtcl_DrawSquares", scope: !315, file: !315, line: 852, type: !304, scopeLine: 852, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2815, keyInstructions: true)
!2815 = !{!2816, !2817, !2818, !2819, !2821}
!2816 = !DILocalVariable(name: "w", arg: 1, scope: !2814, file: !315, line: 852, type: !100)
!2817 = !DILocalVariable(name: "w2", arg: 2, scope: !2814, file: !315, line: 852, type: !100)
!2818 = !DILocalVariable(name: "def", scope: !2814, file: !315, line: 853, type: !117)
!2819 = !DILocalVariable(name: "list", scope: !2814, file: !315, line: 854, type: !2820)
!2820 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!2821 = !DILocalVariable(name: "p", scope: !2814, file: !315, line: 855, type: !51)
!2822 = !DILocation(line: 0, scope: !2814)
!2823 = !DILocation(line: 853, column: 47, scope: !2814)
!2824 = !DILocation(line: 853, column: 47, scope: !2814, atomGroup: 1, atomRank: 2)
!2825 = !DILocation(line: 854, column: 58, scope: !2814, atomGroup: 2, atomRank: 3)
!2826 = !DILocation(line: 854, column: 54, scope: !2814, atomGroup: 2, atomRank: 2)
!2827 = !DILocation(line: 857, column: 14, scope: !2828)
!2828 = distinct !DILexicalBlock(scope: !2814, file: !315, line: 857, column: 9)
!2829 = !DILocation(line: 857, column: 20, scope: !2828)
!2830 = !DILocation(line: 857, column: 20, scope: !2828, atomGroup: 3, atomRank: 2)
!2831 = !DILocation(line: 0, scope: !2828)
!2832 = !DILocation(line: 857, column: 20, scope: !2828, atomGroup: 3, atomRank: 1)
!2833 = !DILocation(line: 858, column: 9, scope: !2834, atomGroup: 202, atomRank: 1)
!2834 = distinct !DILexicalBlock(scope: !2828, file: !315, line: 857, column: 25)
!2835 = !DILocation(line: 865, column: 9, scope: !2836, atomGroup: 204, atomRank: 1)
!2836 = distinct !DILexicalBlock(scope: !2828, file: !315, line: 864, column: 12)
!2837 = !DILocation(line: 859, column: 20, scope: !2838)
!2838 = distinct !DILexicalBlock(scope: !2839, file: !315, line: 859, column: 17)
!2839 = distinct !DILexicalBlock(scope: !2840, file: !315, line: 858, column: 46)
!2840 = distinct !DILexicalBlock(scope: !2834, file: !315, line: 858, column: 9)
!2841 = !DILocation(line: 859, column: 26, scope: !2838)
!2842 = !DILocation(line: 859, column: 26, scope: !2838, atomGroup: 7, atomRank: 2)
!2843 = !DILocation(line: 859, column: 26, scope: !2838, atomGroup: 7, atomRank: 1)
!2844 = !DILocation(line: 860, column: 43, scope: !2845)
!2845 = distinct !DILexicalBlock(scope: !2838, file: !315, line: 859, column: 35)
!2846 = !DILocation(line: 860, column: 39, scope: !2845)
!2847 = !DILocation(line: 860, column: 52, scope: !2845)
!2848 = !DILocation(line: 860, column: 48, scope: !2845)
!2849 = !DILocation(line: 860, column: 64, scope: !2845)
!2850 = !DILocation(line: 860, column: 59, scope: !2845)
!2851 = !DILocation(line: 860, column: 75, scope: !2845)
!2852 = !DILocation(line: 860, column: 81, scope: !2845)
!2853 = !DILocation(line: 860, column: 87, scope: !2845)
!2854 = !DILocation(line: 860, column: 95, scope: !2845)
!2855 = !DILocation(line: 860, column: 104, scope: !2845)
!2856 = !DILocation(line: 861, column: 53, scope: !2845)
!2857 = !DILocation(line: 861, column: 60, scope: !2845)
!2858 = !DILocation(line: 861, column: 67, scope: !2845)
!2859 = !DILocation(line: 861, column: 74, scope: !2845)
!2860 = !DILocation(line: 861, column: 81, scope: !2845)
!2861 = !DILocation(line: 860, column: 17, scope: !2845)
!2862 = !DILocation(line: 862, column: 13, scope: !2845)
!2863 = !DILocation(line: 858, column: 40, scope: !2840)
!2864 = !DILocation(line: 858, scope: !2834, atomGroup: 4, atomRank: 2)
!2865 = !DILocation(line: 858, column: 27, scope: !2840, atomGroup: 5, atomRank: 1)
!2866 = !DILocation(line: 858, column: 9, scope: !2834, atomGroup: 6, atomRank: 1)
!2867 = distinct !{!2867, !2868, !2869}
!2868 = !DILocation(line: 858, column: 9, scope: !2834)
!2869 = !DILocation(line: 863, column: 9, scope: !2834)
!2870 = !DILocation(line: 867, column: 20, scope: !2871)
!2871 = distinct !DILexicalBlock(scope: !2872, file: !315, line: 867, column: 17)
!2872 = distinct !DILexicalBlock(scope: !2836, file: !315, line: 865, column: 28)
!2873 = !DILocation(line: 867, column: 26, scope: !2871)
!2874 = !DILocation(line: 867, column: 26, scope: !2871, atomGroup: 13, atomRank: 2)
!2875 = !DILocation(line: 867, column: 26, scope: !2871, atomGroup: 13, atomRank: 1)
!2876 = !DILocation(line: 868, column: 39, scope: !2877)
!2877 = distinct !DILexicalBlock(scope: !2871, file: !315, line: 867, column: 35)
!2878 = !DILocation(line: 868, column: 35, scope: !2877)
!2879 = !DILocation(line: 868, column: 48, scope: !2877)
!2880 = !DILocation(line: 868, column: 44, scope: !2877)
!2881 = !DILocation(line: 868, column: 58, scope: !2877)
!2882 = !DILocation(line: 868, column: 80, scope: !2877)
!2883 = !DILocation(line: 868, column: 87, scope: !2877)
!2884 = !DILocation(line: 868, column: 94, scope: !2877)
!2885 = !DILocation(line: 869, column: 38, scope: !2877)
!2886 = !DILocation(line: 869, column: 45, scope: !2877)
!2887 = !DILocation(line: 869, column: 55, scope: !2877)
!2888 = !DILocation(line: 869, column: 50, scope: !2877)
!2889 = !DILocation(line: 869, column: 66, scope: !2877)
!2890 = !DILocation(line: 869, column: 72, scope: !2877)
!2891 = !DILocation(line: 869, column: 78, scope: !2877)
!2892 = !DILocation(line: 869, column: 86, scope: !2877)
!2893 = !DILocation(line: 868, column: 17, scope: !2877)
!2894 = !DILocation(line: 870, column: 13, scope: !2877)
!2895 = !DILocation(line: 871, column: 24, scope: !2872, atomGroup: 14, atomRank: 2)
!2896 = !DILocation(line: 865, column: 16, scope: !2836)
!2897 = !DILocation(line: 865, column: 22, scope: !2836, atomGroup: 10, atomRank: 1)
!2898 = !DILocation(line: 865, column: 9, scope: !2836, atomGroup: 11, atomRank: 1)
!2899 = distinct !{!2899, !2900, !2901}
!2900 = !DILocation(line: 865, column: 9, scope: !2836)
!2901 = !DILocation(line: 872, column: 9, scope: !2836)
!2902 = !DILocation(line: 874, column: 1, scope: !2814, atomGroup: 15, atomRank: 1)
!2903 = !DISubprogram(name: "EftPrim_DrawQuadDepth", scope: !2904, file: !2904, line: 55, type: !2905, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2904 = !DIFile(filename: "include/battle/eft_v_ext.h", directory: "/src")
!2905 = !DISubroutineType(types: !2906)
!2906 = !{null, !213, !213, !76, !76, !3, !16, !16, !16, !16, !16, !16, !16}
!2907 = !DISubprogram(name: "EftGfx_DrawSprite", scope: !2904, file: !2904, line: 57, type: !2908, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2908 = !DISubroutineType(types: !2909)
!2909 = !{null, !213, !213, !16, !16, !16, !16, !16, !16, !16, !76, !76, !3}
!2910 = distinct !DISubprogram(name: "EftPtcl_DrawSprites", scope: !315, file: !315, line: 877, type: !304, scopeLine: 877, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2911, keyInstructions: true)
!2911 = !{!2912, !2913, !2914, !2915, !2916}
!2912 = !DILocalVariable(name: "w", arg: 1, scope: !2910, file: !315, line: 877, type: !100)
!2913 = !DILocalVariable(name: "w2", arg: 2, scope: !2910, file: !315, line: 877, type: !100)
!2914 = !DILocalVariable(name: "def", scope: !2910, file: !315, line: 878, type: !117)
!2915 = !DILocalVariable(name: "list", scope: !2910, file: !315, line: 879, type: !2820)
!2916 = !DILocalVariable(name: "p", scope: !2910, file: !315, line: 880, type: !51)
!2917 = !DILocation(line: 0, scope: !2910)
!2918 = !DILocation(line: 878, column: 47, scope: !2910)
!2919 = !DILocation(line: 878, column: 47, scope: !2910, atomGroup: 1, atomRank: 2)
!2920 = !DILocation(line: 879, column: 58, scope: !2910, atomGroup: 2, atomRank: 3)
!2921 = !DILocation(line: 879, column: 54, scope: !2910, atomGroup: 2, atomRank: 2)
!2922 = !DILocation(line: 882, column: 14, scope: !2923)
!2923 = distinct !DILexicalBlock(scope: !2910, file: !315, line: 882, column: 9)
!2924 = !DILocation(line: 882, column: 20, scope: !2923)
!2925 = !DILocation(line: 882, column: 20, scope: !2923, atomGroup: 3, atomRank: 2)
!2926 = !DILocation(line: 0, scope: !2923)
!2927 = !DILocation(line: 882, column: 20, scope: !2923, atomGroup: 3, atomRank: 1)
!2928 = !DILocation(line: 883, column: 9, scope: !2929, atomGroup: 207, atomRank: 1)
!2929 = distinct !DILexicalBlock(scope: !2923, file: !315, line: 882, column: 25)
!2930 = !DILocation(line: 890, column: 9, scope: !2931, atomGroup: 209, atomRank: 1)
!2931 = distinct !DILexicalBlock(scope: !2923, file: !315, line: 889, column: 12)
!2932 = !DILocation(line: 884, column: 20, scope: !2933)
!2933 = distinct !DILexicalBlock(scope: !2934, file: !315, line: 884, column: 17)
!2934 = distinct !DILexicalBlock(scope: !2935, file: !315, line: 883, column: 46)
!2935 = distinct !DILexicalBlock(scope: !2929, file: !315, line: 883, column: 9)
!2936 = !DILocation(line: 884, column: 26, scope: !2933)
!2937 = !DILocation(line: 884, column: 26, scope: !2933, atomGroup: 7, atomRank: 2)
!2938 = !DILocation(line: 884, column: 26, scope: !2933, atomGroup: 7, atomRank: 1)
!2939 = !DILocation(line: 885, column: 43, scope: !2940)
!2940 = distinct !DILexicalBlock(scope: !2933, file: !315, line: 884, column: 35)
!2941 = !DILocation(line: 885, column: 39, scope: !2940)
!2942 = !DILocation(line: 885, column: 52, scope: !2940)
!2943 = !DILocation(line: 885, column: 48, scope: !2940)
!2944 = !DILocation(line: 885, column: 64, scope: !2940)
!2945 = !DILocation(line: 885, column: 59, scope: !2940)
!2946 = !DILocation(line: 885, column: 75, scope: !2940)
!2947 = !DILocation(line: 885, column: 81, scope: !2940)
!2948 = !DILocation(line: 885, column: 87, scope: !2940)
!2949 = !DILocation(line: 885, column: 95, scope: !2940)
!2950 = !DILocation(line: 885, column: 104, scope: !2940)
!2951 = !DILocation(line: 886, column: 42, scope: !2940)
!2952 = !DILocation(line: 886, column: 53, scope: !2940)
!2953 = !DILocation(line: 886, column: 60, scope: !2940)
!2954 = !DILocation(line: 886, column: 67, scope: !2940)
!2955 = !DILocation(line: 886, column: 74, scope: !2940)
!2956 = !DILocation(line: 886, column: 81, scope: !2940)
!2957 = !DILocation(line: 885, column: 17, scope: !2940)
!2958 = !DILocation(line: 887, column: 13, scope: !2940)
!2959 = !DILocation(line: 883, column: 40, scope: !2935)
!2960 = !DILocation(line: 883, scope: !2929, atomGroup: 4, atomRank: 2)
!2961 = !DILocation(line: 883, column: 27, scope: !2935, atomGroup: 5, atomRank: 1)
!2962 = !DILocation(line: 883, column: 9, scope: !2929, atomGroup: 6, atomRank: 1)
!2963 = distinct !{!2963, !2964, !2965}
!2964 = !DILocation(line: 883, column: 9, scope: !2929)
!2965 = !DILocation(line: 888, column: 9, scope: !2929)
!2966 = !DILocation(line: 892, column: 20, scope: !2967)
!2967 = distinct !DILexicalBlock(scope: !2968, file: !315, line: 892, column: 17)
!2968 = distinct !DILexicalBlock(scope: !2931, file: !315, line: 890, column: 28)
!2969 = !DILocation(line: 892, column: 26, scope: !2967)
!2970 = !DILocation(line: 892, column: 26, scope: !2967, atomGroup: 13, atomRank: 2)
!2971 = !DILocation(line: 892, column: 26, scope: !2967, atomGroup: 13, atomRank: 1)
!2972 = !DILocation(line: 893, column: 39, scope: !2973)
!2973 = distinct !DILexicalBlock(scope: !2967, file: !315, line: 892, column: 35)
!2974 = !DILocation(line: 893, column: 35, scope: !2973)
!2975 = !DILocation(line: 893, column: 48, scope: !2973)
!2976 = !DILocation(line: 893, column: 44, scope: !2973)
!2977 = !DILocation(line: 893, column: 58, scope: !2973)
!2978 = !DILocation(line: 893, column: 68, scope: !2973)
!2979 = !DILocation(line: 893, column: 79, scope: !2973)
!2980 = !DILocation(line: 893, column: 86, scope: !2973)
!2981 = !DILocation(line: 893, column: 93, scope: !2973)
!2982 = !DILocation(line: 894, column: 38, scope: !2973)
!2983 = !DILocation(line: 894, column: 45, scope: !2973)
!2984 = !DILocation(line: 894, column: 55, scope: !2973)
!2985 = !DILocation(line: 894, column: 50, scope: !2973)
!2986 = !DILocation(line: 894, column: 66, scope: !2973)
!2987 = !DILocation(line: 894, column: 72, scope: !2973)
!2988 = !DILocation(line: 894, column: 78, scope: !2973)
!2989 = !DILocation(line: 894, column: 86, scope: !2973)
!2990 = !DILocation(line: 893, column: 17, scope: !2973)
!2991 = !DILocation(line: 895, column: 13, scope: !2973)
!2992 = !DILocation(line: 896, column: 24, scope: !2968, atomGroup: 14, atomRank: 2)
!2993 = !DILocation(line: 890, column: 16, scope: !2931)
!2994 = !DILocation(line: 890, column: 22, scope: !2931, atomGroup: 10, atomRank: 1)
!2995 = !DILocation(line: 890, column: 9, scope: !2931, atomGroup: 11, atomRank: 1)
!2996 = distinct !{!2996, !2997, !2998}
!2997 = !DILocation(line: 890, column: 9, scope: !2931)
!2998 = !DILocation(line: 897, column: 9, scope: !2931)
!2999 = !DILocation(line: 899, column: 1, scope: !2910, atomGroup: 15, atomRank: 1)
!3000 = distinct !DISubprogram(name: "EftPtcl_DrawAxisQuads", scope: !315, file: !315, line: 916, type: !304, scopeLine: 916, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3001, keyInstructions: true)
!3001 = !{!3002, !3003, !3004, !3005, !3006, !3007, !3008, !3009, !3010, !3011, !3020, !3021, !3022, !3023, !3024, !3025, !3032, !3033, !3034, !3035, !3038, !3046, !3047}
!3002 = !DILocalVariable(name: "w", arg: 1, scope: !3000, file: !315, line: 916, type: !100)
!3003 = !DILocalVariable(name: "w2", arg: 2, scope: !3000, file: !315, line: 916, type: !100)
!3004 = !DILocalVariable(name: "quad", scope: !3000, file: !315, line: 917, type: !36)
!3005 = !DILocalVariable(name: "cam", scope: !3000, file: !315, line: 918, type: !37)
!3006 = !DILocalVariable(name: "side", scope: !3000, file: !315, line: 919, type: !37)
!3007 = !DILocalVariable(name: "uv", scope: !3000, file: !315, line: 920, type: !36)
!3008 = !DILocalVariable(name: "st", scope: !3000, file: !315, line: 921, type: !36)
!3009 = !DILocalVariable(name: "half", scope: !3000, file: !315, line: 922, type: !37)
!3010 = !DILocalVariable(name: "len", scope: !3000, file: !315, line: 923, type: !37)
!3011 = !DILocalVariable(name: "scr", scope: !3000, file: !315, line: 924, type: !3012)
!3012 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3013, size: 512, align: 128, elements: !49)
!3013 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVIVec", file: !28, line: 59, baseType: !3014)
!3014 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVIVec", file: !28, line: 54, size: 128, align: 128, elements: !3015)
!3015 = !{!3016, !3017, !3018, !3019}
!3016 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !3014, file: !28, line: 55, baseType: !76, size: 32)
!3017 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !3014, file: !28, line: 56, baseType: !76, size: 32, offset: 32)
!3018 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !3014, file: !28, line: 57, baseType: !76, size: 32, offset: 64)
!3019 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !3014, file: !28, line: 58, baseType: !76, size: 32, offset: 96)
!3020 = !DILocalVariable(name: "col", scope: !3000, file: !315, line: 925, type: !3013)
!3021 = !DILocalVariable(name: "def", scope: !3000, file: !315, line: 926, type: !117)
!3022 = !DILocalVariable(name: "link", scope: !3000, file: !315, line: 927, type: !2820)
!3023 = !DILocalVariable(name: "p", scope: !3000, file: !315, line: 928, type: !51)
!3024 = !DILocalVariable(name: "pkt", scope: !3000, file: !315, line: 929, type: !225)
!3025 = !DILocalVariable(name: "e", scope: !3000, file: !315, line: 930, type: !3026)
!3026 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3027, size: 32)
!3027 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !277, line: 30, baseType: !3028)
!3028 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !277, line: 27, size: 64, elements: !3029)
!3029 = !{!3030, !3031}
!3030 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !3028, file: !277, line: 28, baseType: !275, size: 32)
!3031 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !3028, file: !277, line: 29, baseType: !275, size: 32, offset: 32)
!3032 = !DILocalVariable(name: "i", scope: !3000, file: !315, line: 931, type: !76)
!3033 = !DILocalVariable(name: "z", scope: !3000, file: !315, line: 932, type: !76)
!3034 = !DILocalVariable(name: "layer", scope: !3000, file: !315, line: 933, type: !76)
!3035 = !DILocalVariable(name: "o", scope: !3036, file: !315, line: 937, type: !76)
!3036 = distinct !DILexicalBlock(scope: !3037, file: !315, line: 936, column: 29)
!3037 = distinct !DILexicalBlock(scope: !3000, file: !315, line: 936, column: 5)
!3038 = !DILocalVariable(name: "o", scope: !3039, file: !315, line: 1002, type: !76)
!3039 = distinct !DILexicalBlock(scope: !3040, file: !315, line: 1001, column: 41)
!3040 = distinct !DILexicalBlock(scope: !3041, file: !315, line: 1001, column: 17)
!3041 = distinct !DILexicalBlock(scope: !3042, file: !315, line: 978, column: 53)
!3042 = distinct !DILexicalBlock(scope: !3043, file: !315, line: 978, column: 17)
!3043 = distinct !DILexicalBlock(scope: !3044, file: !315, line: 946, column: 31)
!3044 = distinct !DILexicalBlock(scope: !3045, file: !315, line: 946, column: 13)
!3045 = distinct !DILexicalBlock(scope: !3000, file: !315, line: 944, column: 24)
!3046 = !DILocalVariable(name: "q", scope: !3039, file: !315, line: 1003, type: !16)
!3047 = !DILocalVariable(name: "o", scope: !3048, file: !315, line: 1013, type: !76)
!3048 = distinct !DILexicalBlock(scope: !3049, file: !315, line: 1012, column: 45)
!3049 = distinct !DILexicalBlock(scope: !3050, file: !315, line: 1012, column: 21)
!3050 = distinct !DILexicalBlock(scope: !3051, file: !315, line: 1011, column: 39)
!3051 = distinct !DILexicalBlock(scope: !3041, file: !315, line: 1011, column: 21)
!3052 = distinct !DIAssignID()
!3053 = !DILocation(line: 0, scope: !3000)
!3054 = distinct !DIAssignID()
!3055 = distinct !DIAssignID()
!3056 = distinct !DIAssignID()
!3057 = distinct !DIAssignID()
!3058 = distinct !DIAssignID()
!3059 = distinct !DIAssignID()
!3060 = distinct !DIAssignID()
!3061 = distinct !DIAssignID()
!3062 = !DILocation(line: 917, column: 5, scope: !3000)
!3063 = !DILocation(line: 918, column: 5, scope: !3000)
!3064 = !DILocation(line: 919, column: 5, scope: !3000)
!3065 = !DILocation(line: 920, column: 5, scope: !3000)
!3066 = !DILocation(line: 921, column: 5, scope: !3000)
!3067 = !DILocation(line: 922, column: 5, scope: !3000)
!3068 = !DILocation(line: 923, column: 5, scope: !3000)
!3069 = !DILocation(line: 924, column: 5, scope: !3000)
!3070 = !DILocation(line: 925, column: 5, scope: !3000)
!3071 = !DILocation(line: 926, column: 47, scope: !3000)
!3072 = !DILocation(line: 926, column: 47, scope: !3000, atomGroup: 1, atomRank: 2)
!3073 = !DILocation(line: 935, column: 166, scope: !3000)
!3074 = !DILocation(line: 935, column: 179, scope: !3000)
!3075 = !DILocation(line: 935, column: 165, scope: !3000)
!3076 = !DILocation(line: 935, column: 5, scope: !3000)
!3077 = !DILocation(line: 0, scope: !3036)
!3078 = !DILocation(line: 939, column: 76, scope: !3036, atomGroup: 6, atomRank: 1)
!3079 = !DILocation(line: 940, column: 76, scope: !3036, atomGroup: 7, atomRank: 1)
!3080 = !DILocation(line: 941, column: 9, scope: !3036)
!3081 = !DILocation(line: 939, column: 10, scope: !3036)
!3082 = !DILocation(line: 939, column: 76, scope: !3036, atomGroup: 219, atomRank: 1)
!3083 = !DILocation(line: 940, column: 10, scope: !3036)
!3084 = !DILocation(line: 940, column: 76, scope: !3036, atomGroup: 220, atomRank: 1)
!3085 = !DILocation(line: 941, column: 190, scope: !3036)
!3086 = !DILocation(line: 939, column: 76, scope: !3036, atomGroup: 225, atomRank: 1)
!3087 = !DILocation(line: 940, column: 76, scope: !3036, atomGroup: 226, atomRank: 1)
!3088 = !DILocation(line: 939, column: 76, scope: !3036, atomGroup: 231, atomRank: 1)
!3089 = !DILocation(line: 940, column: 76, scope: !3036, atomGroup: 232, atomRank: 1)
!3090 = !DILocation(line: 943, column: 16, scope: !3000, atomGroup: 10, atomRank: 3)
!3091 = !DILocation(line: 943, column: 12, scope: !3000, atomGroup: 10, atomRank: 2)
!3092 = !DILocation(line: 944, column: 12, scope: !3000)
!3093 = !DILocation(line: 944, column: 18, scope: !3000, atomGroup: 216, atomRank: 1)
!3094 = !DILocation(line: 944, column: 5, scope: !3000, atomGroup: 217, atomRank: 1)
!3095 = !DILocation(line: 946, column: 16, scope: !3044)
!3096 = !DILocation(line: 946, column: 22, scope: !3044)
!3097 = !DILocation(line: 946, column: 22, scope: !3044, atomGroup: 14, atomRank: 2)
!3098 = !DILocation(line: 946, column: 22, scope: !3044, atomGroup: 14, atomRank: 1)
!3099 = !DILocation(line: 947, column: 196, scope: !3043)
!3100 = !DILocation(line: 947, column: 192, scope: !3043)
!3101 = !DILocation(line: 947, column: 13, scope: !3043)
!3102 = !DILocation(line: 948, column: 35, scope: !3043)
!3103 = !DILocation(line: 948, column: 31, scope: !3043)
!3104 = !DILocation(line: 948, column: 13, scope: !3043)
!3105 = !DILocation(line: 949, column: 13, scope: !3043)
!3106 = !DILocation(line: 950, column: 200, scope: !3043)
!3107 = !DILocation(line: 950, column: 13, scope: !3043)
!3108 = !DILocation(line: 951, column: 22, scope: !3109)
!3109 = distinct !DILexicalBlock(scope: !3043, file: !315, line: 951, column: 17)
!3110 = !DILocation(line: 951, column: 28, scope: !3109)
!3111 = !DILocation(line: 951, column: 28, scope: !3109, atomGroup: 15, atomRank: 2)
!3112 = !DILocation(line: 0, scope: !3109)
!3113 = !DILocation(line: 951, column: 28, scope: !3109, atomGroup: 15, atomRank: 1)
!3114 = !DILocation(line: 952, column: 17, scope: !3115)
!3115 = distinct !DILexicalBlock(scope: !3109, file: !315, line: 951, column: 36)
!3116 = !DILocation(line: 953, column: 17, scope: !3115)
!3117 = !DILocation(line: 954, column: 206, scope: !3115)
!3118 = !DILocation(line: 954, column: 17, scope: !3115)
!3119 = !DILocation(line: 955, column: 26, scope: !3120)
!3120 = distinct !DILexicalBlock(scope: !3115, file: !315, line: 955, column: 21)
!3121 = !DILocation(line: 955, column: 34, scope: !3120, atomGroup: 16, atomRank: 2)
!3122 = !DILocation(line: 0, scope: !3120)
!3123 = !DILocation(line: 955, column: 34, scope: !3120, atomGroup: 16, atomRank: 1)
!3124 = !DILocation(line: 961, column: 21, scope: !3125)
!3125 = distinct !DILexicalBlock(scope: !3120, file: !315, line: 958, column: 24)
!3126 = !DILocation(line: 962, column: 21, scope: !3125)
!3127 = !DILocation(line: 965, column: 17, scope: !3128)
!3128 = distinct !DILexicalBlock(scope: !3109, file: !315, line: 964, column: 20)
!3129 = !DILocation(line: 966, column: 17, scope: !3128)
!3130 = !DILocation(line: 967, column: 206, scope: !3128)
!3131 = !DILocation(line: 967, column: 17, scope: !3128)
!3132 = !DILocation(line: 968, column: 26, scope: !3133)
!3133 = distinct !DILexicalBlock(scope: !3128, file: !315, line: 968, column: 21)
!3134 = !DILocation(line: 968, column: 34, scope: !3133, atomGroup: 17, atomRank: 2)
!3135 = !DILocation(line: 0, scope: !3133)
!3136 = !DILocation(line: 968, column: 34, scope: !3133, atomGroup: 17, atomRank: 1)
!3137 = !DILocation(line: 974, column: 21, scope: !3138)
!3138 = distinct !DILexicalBlock(scope: !3133, file: !315, line: 971, column: 24)
!3139 = !DILocation(line: 975, column: 21, scope: !3138)
!3140 = !DILocation(line: 978, column: 17, scope: !3042)
!3141 = !DILocation(line: 978, column: 17, scope: !3042, atomGroup: 18, atomRank: 2)
!3142 = !DILocation(line: 978, column: 17, scope: !3042, atomGroup: 18, atomRank: 1)
!3143 = !DILocation(line: 979, column: 55, scope: !3041, atomGroup: 19, atomRank: 2)
!3144 = !DILocation(line: 980, column: 54, scope: !3041, atomGroup: 20, atomRank: 2)
!3145 = !DILocation(line: 980, column: 24, scope: !3041, atomGroup: 20, atomRank: 1)
!3146 = !DILocation(line: 981, column: 25, scope: !3147, atomGroup: 21, atomRank: 2)
!3147 = distinct !DILexicalBlock(scope: !3041, file: !315, line: 981, column: 21)
!3148 = !DILocation(line: 981, column: 25, scope: !3147, atomGroup: 21, atomRank: 1)
!3149 = !DILocation(line: 984, column: 26, scope: !3150)
!3150 = distinct !DILexicalBlock(scope: !3041, file: !315, line: 984, column: 21)
!3151 = !DILocation(line: 984, column: 32, scope: !3150, atomGroup: 23, atomRank: 2)
!3152 = !DILocation(line: 984, column: 32, scope: !3150, atomGroup: 23, atomRank: 1)
!3153 = !DILocation(line: 0, scope: !3150)
!3154 = !DILocation(line: 0, scope: !3039)
!3155 = !DILocation(line: 1003, column: 45, scope: !3039)
!3156 = !DILocation(line: 1003, column: 43, scope: !3039, atomGroup: 42, atomRank: 2)
!3157 = !DILocation(line: 1005, column: 103, scope: !3039)
!3158 = !DILocation(line: 1005, column: 98, scope: !3039)
!3159 = !DILocation(line: 1005, column: 111, scope: !3039)
!3160 = !DILocation(line: 1005, column: 106, scope: !3039, atomGroup: 43, atomRank: 2)
!3161 = !DILocation(line: 1005, column: 88, scope: !3039, atomGroup: 43, atomRank: 1)
!3162 = !DILocation(line: 1006, column: 103, scope: !3039)
!3163 = !DILocation(line: 1006, column: 98, scope: !3039)
!3164 = !DILocation(line: 1006, column: 111, scope: !3039)
!3165 = !DILocation(line: 1006, column: 106, scope: !3039, atomGroup: 44, atomRank: 2)
!3166 = !DILocation(line: 1006, column: 88, scope: !3039, atomGroup: 44, atomRank: 1)
!3167 = !DILocation(line: 1007, column: 21, scope: !3039)
!3168 = !DILocation(line: 1003, column: 43, scope: !3039, atomGroup: 237, atomRank: 2)
!3169 = !DILocation(line: 1005, column: 106, scope: !3039, atomGroup: 238, atomRank: 2)
!3170 = !DILocation(line: 1005, column: 88, scope: !3039, atomGroup: 238, atomRank: 1)
!3171 = !DILocation(line: 1006, column: 106, scope: !3039, atomGroup: 239, atomRank: 2)
!3172 = !DILocation(line: 1006, column: 88, scope: !3039, atomGroup: 239, atomRank: 1)
!3173 = !DILocation(line: 1003, column: 43, scope: !3039, atomGroup: 244, atomRank: 2)
!3174 = !DILocation(line: 1005, column: 106, scope: !3039, atomGroup: 245, atomRank: 2)
!3175 = !DILocation(line: 1005, column: 88, scope: !3039, atomGroup: 245, atomRank: 1)
!3176 = !DILocation(line: 1006, column: 106, scope: !3039, atomGroup: 246, atomRank: 2)
!3177 = !DILocation(line: 1006, column: 88, scope: !3039, atomGroup: 246, atomRank: 1)
!3178 = !DILocation(line: 1003, column: 43, scope: !3039, atomGroup: 251, atomRank: 2)
!3179 = !DILocation(line: 1005, column: 106, scope: !3039, atomGroup: 252, atomRank: 2)
!3180 = !DILocation(line: 1005, column: 88, scope: !3039, atomGroup: 252, atomRank: 1)
!3181 = !DILocation(line: 1006, column: 106, scope: !3039, atomGroup: 253, atomRank: 2)
!3182 = !DILocation(line: 1006, column: 88, scope: !3039, atomGroup: 253, atomRank: 1)
!3183 = !DILocation(line: 1009, column: 38, scope: !3041)
!3184 = !DILocation(line: 1009, column: 34, scope: !3041)
!3185 = !DILocation(line: 1009, column: 17, scope: !3041)
!3186 = !DILocation(line: 1010, column: 29, scope: !3041)
!3187 = !DILocation(line: 1010, column: 40, scope: !3041)
!3188 = !DILocation(line: 1010, column: 31, scope: !3041)
!3189 = !DILocation(line: 1010, column: 51, scope: !3041)
!3190 = !DILocation(line: 1010, column: 42, scope: !3041)
!3191 = !DILocation(line: 1010, column: 62, scope: !3041)
!3192 = !DILocation(line: 1010, column: 53, scope: !3041)
!3193 = !DILocation(line: 1010, column: 65, scope: !3041, atomGroup: 47, atomRank: 2)
!3194 = !DILocation(line: 1011, column: 24, scope: !3051)
!3195 = !DILocation(line: 1011, column: 30, scope: !3051)
!3196 = !DILocation(line: 1011, column: 30, scope: !3051, atomGroup: 48, atomRank: 2)
!3197 = !DILocation(line: 1011, column: 30, scope: !3051, atomGroup: 48, atomRank: 1)
!3198 = !DILocation(line: 0, scope: !3048)
!3199 = !DILocation(line: 1015, column: 87, scope: !3048, atomGroup: 53, atomRank: 1)
!3200 = !DILocation(line: 1015, column: 87, scope: !3048, atomGroup: 258, atomRank: 1)
!3201 = !DILocation(line: 1015, column: 87, scope: !3048, atomGroup: 263, atomRank: 1)
!3202 = !DILocation(line: 1015, column: 87, scope: !3048, atomGroup: 268, atomRank: 1)
!3203 = !DILocation(line: 1018, column: 37, scope: !3041, atomGroup: 56, atomRank: 3)
!3204 = !DILocation(line: 1018, column: 33, scope: !3041, atomGroup: 56, atomRank: 2)
!3205 = !DILocation(line: 1018, column: 22, scope: !3041)
!3206 = !DILocation(line: 1018, column: 31, scope: !3041, atomGroup: 56, atomRank: 1)
!3207 = !DILocation(line: 1019, column: 37, scope: !3041, atomGroup: 57, atomRank: 3)
!3208 = !DILocation(line: 1019, column: 33, scope: !3041, atomGroup: 57, atomRank: 2)
!3209 = !DILocation(line: 1019, column: 29, scope: !3041)
!3210 = !DILocation(line: 1019, column: 31, scope: !3041, atomGroup: 57, atomRank: 1)
!3211 = !DILocation(line: 1020, column: 37, scope: !3041, atomGroup: 58, atomRank: 3)
!3212 = !DILocation(line: 1020, column: 33, scope: !3041, atomGroup: 58, atomRank: 2)
!3213 = !DILocation(line: 1020, column: 29, scope: !3041)
!3214 = !DILocation(line: 1020, column: 31, scope: !3041, atomGroup: 58, atomRank: 1)
!3215 = !DILocation(line: 1021, column: 37, scope: !3041, atomGroup: 59, atomRank: 3)
!3216 = !DILocation(line: 1021, column: 33, scope: !3041, atomGroup: 59, atomRank: 2)
!3217 = !DILocation(line: 1021, column: 29, scope: !3041)
!3218 = !DILocation(line: 1021, column: 31, scope: !3041, atomGroup: 59, atomRank: 1)
!3219 = !DILocation(line: 1022, column: 39, scope: !3041, atomGroup: 60, atomRank: 2)
!3220 = !DILocation(line: 1022, column: 29, scope: !3041)
!3221 = !DILocation(line: 1022, column: 31, scope: !3041, atomGroup: 60, atomRank: 1)
!3222 = !DILocation(line: 1023, column: 37, scope: !3041, atomGroup: 61, atomRank: 3)
!3223 = !DILocation(line: 1023, column: 33, scope: !3041, atomGroup: 61, atomRank: 2)
!3224 = !DILocation(line: 1023, column: 22, scope: !3041)
!3225 = !DILocation(line: 1023, column: 31, scope: !3041, atomGroup: 61, atomRank: 1)
!3226 = !DILocation(line: 1024, column: 37, scope: !3041, atomGroup: 62, atomRank: 3)
!3227 = !DILocation(line: 1024, column: 33, scope: !3041, atomGroup: 62, atomRank: 2)
!3228 = !DILocation(line: 1024, column: 29, scope: !3041)
!3229 = !DILocation(line: 1024, column: 31, scope: !3041, atomGroup: 62, atomRank: 1)
!3230 = !DILocation(line: 1025, column: 37, scope: !3041, atomGroup: 63, atomRank: 3)
!3231 = !DILocation(line: 1025, column: 33, scope: !3041, atomGroup: 63, atomRank: 2)
!3232 = !DILocation(line: 1025, column: 29, scope: !3041)
!3233 = !DILocation(line: 1025, column: 31, scope: !3041, atomGroup: 63, atomRank: 1)
!3234 = !DILocation(line: 1026, column: 37, scope: !3041, atomGroup: 64, atomRank: 3)
!3235 = !DILocation(line: 1026, column: 33, scope: !3041, atomGroup: 64, atomRank: 2)
!3236 = !DILocation(line: 1026, column: 29, scope: !3041)
!3237 = !DILocation(line: 1026, column: 31, scope: !3041, atomGroup: 64, atomRank: 1)
!3238 = !DILocation(line: 1027, column: 39, scope: !3041, atomGroup: 65, atomRank: 2)
!3239 = !DILocation(line: 1027, column: 29, scope: !3041)
!3240 = !DILocation(line: 1027, column: 31, scope: !3041, atomGroup: 65, atomRank: 1)
!3241 = !DILocation(line: 1028, column: 37, scope: !3041, atomGroup: 66, atomRank: 3)
!3242 = !DILocation(line: 1028, column: 33, scope: !3041, atomGroup: 66, atomRank: 2)
!3243 = !DILocation(line: 1028, column: 22, scope: !3041)
!3244 = !DILocation(line: 1028, column: 31, scope: !3041, atomGroup: 66, atomRank: 1)
!3245 = !DILocation(line: 1029, column: 37, scope: !3041, atomGroup: 67, atomRank: 3)
!3246 = !DILocation(line: 1029, column: 33, scope: !3041, atomGroup: 67, atomRank: 2)
!3247 = !DILocation(line: 1029, column: 29, scope: !3041)
!3248 = !DILocation(line: 1029, column: 31, scope: !3041, atomGroup: 67, atomRank: 1)
!3249 = !DILocation(line: 1030, column: 37, scope: !3041, atomGroup: 68, atomRank: 3)
!3250 = !DILocation(line: 1030, column: 33, scope: !3041, atomGroup: 68, atomRank: 2)
!3251 = !DILocation(line: 1030, column: 29, scope: !3041)
!3252 = !DILocation(line: 1030, column: 31, scope: !3041, atomGroup: 68, atomRank: 1)
!3253 = !DILocation(line: 1031, column: 37, scope: !3041, atomGroup: 69, atomRank: 3)
!3254 = !DILocation(line: 1031, column: 33, scope: !3041, atomGroup: 69, atomRank: 2)
!3255 = !DILocation(line: 1031, column: 29, scope: !3041)
!3256 = !DILocation(line: 1031, column: 31, scope: !3041, atomGroup: 69, atomRank: 1)
!3257 = !DILocation(line: 1032, column: 39, scope: !3041, atomGroup: 70, atomRank: 2)
!3258 = !DILocation(line: 1032, column: 29, scope: !3041)
!3259 = !DILocation(line: 1032, column: 31, scope: !3041, atomGroup: 70, atomRank: 1)
!3260 = !DILocation(line: 1033, column: 37, scope: !3041, atomGroup: 71, atomRank: 3)
!3261 = !DILocation(line: 1033, column: 33, scope: !3041, atomGroup: 71, atomRank: 2)
!3262 = !DILocation(line: 1033, column: 22, scope: !3041)
!3263 = !DILocation(line: 1033, column: 31, scope: !3041, atomGroup: 71, atomRank: 1)
!3264 = !DILocation(line: 1034, column: 37, scope: !3041, atomGroup: 72, atomRank: 3)
!3265 = !DILocation(line: 1034, column: 33, scope: !3041, atomGroup: 72, atomRank: 2)
!3266 = !DILocation(line: 1034, column: 29, scope: !3041)
!3267 = !DILocation(line: 1034, column: 31, scope: !3041, atomGroup: 72, atomRank: 1)
!3268 = !DILocation(line: 1035, column: 37, scope: !3041, atomGroup: 73, atomRank: 3)
!3269 = !DILocation(line: 1035, column: 33, scope: !3041, atomGroup: 73, atomRank: 2)
!3270 = !DILocation(line: 1035, column: 29, scope: !3041)
!3271 = !DILocation(line: 1035, column: 31, scope: !3041, atomGroup: 73, atomRank: 1)
!3272 = !DILocation(line: 1036, column: 37, scope: !3041, atomGroup: 74, atomRank: 3)
!3273 = !DILocation(line: 1036, column: 33, scope: !3041, atomGroup: 74, atomRank: 2)
!3274 = !DILocation(line: 1036, column: 29, scope: !3041)
!3275 = !DILocation(line: 1036, column: 31, scope: !3041, atomGroup: 74, atomRank: 1)
!3276 = !DILocation(line: 1037, column: 39, scope: !3041, atomGroup: 75, atomRank: 2)
!3277 = !DILocation(line: 1037, column: 29, scope: !3041)
!3278 = !DILocation(line: 1037, column: 31, scope: !3041, atomGroup: 75, atomRank: 1)
!3279 = !DILocation(line: 1038, column: 36, scope: !3041, atomGroup: 76, atomRank: 2)
!3280 = !DILocation(line: 1038, column: 22, scope: !3041)
!3281 = !DILocation(line: 1038, column: 28, scope: !3041, atomGroup: 76, atomRank: 1)
!3282 = !DILocation(line: 1039, column: 36, scope: !3041, atomGroup: 77, atomRank: 2)
!3283 = !DILocation(line: 1039, column: 26, scope: !3041)
!3284 = !DILocation(line: 1039, column: 28, scope: !3041, atomGroup: 77, atomRank: 1)
!3285 = !DILocation(line: 1040, column: 36, scope: !3041, atomGroup: 78, atomRank: 2)
!3286 = !DILocation(line: 1040, column: 22, scope: !3041)
!3287 = !DILocation(line: 1040, column: 28, scope: !3041, atomGroup: 78, atomRank: 1)
!3288 = !DILocation(line: 1041, column: 36, scope: !3041, atomGroup: 79, atomRank: 2)
!3289 = !DILocation(line: 1041, column: 26, scope: !3041)
!3290 = !DILocation(line: 1041, column: 28, scope: !3041, atomGroup: 79, atomRank: 1)
!3291 = !DILocation(line: 1042, column: 36, scope: !3041, atomGroup: 80, atomRank: 2)
!3292 = !DILocation(line: 1042, column: 22, scope: !3041)
!3293 = !DILocation(line: 1042, column: 28, scope: !3041, atomGroup: 80, atomRank: 1)
!3294 = !DILocation(line: 1043, column: 36, scope: !3041, atomGroup: 81, atomRank: 2)
!3295 = !DILocation(line: 1043, column: 26, scope: !3041)
!3296 = !DILocation(line: 1043, column: 28, scope: !3041, atomGroup: 81, atomRank: 1)
!3297 = !DILocation(line: 1044, column: 36, scope: !3041, atomGroup: 82, atomRank: 2)
!3298 = !DILocation(line: 1044, column: 22, scope: !3041)
!3299 = !DILocation(line: 1044, column: 28, scope: !3041, atomGroup: 82, atomRank: 1)
!3300 = !DILocation(line: 1045, column: 36, scope: !3041, atomGroup: 83, atomRank: 2)
!3301 = !DILocation(line: 1045, column: 26, scope: !3041)
!3302 = !DILocation(line: 1045, column: 28, scope: !3041, atomGroup: 83, atomRank: 1)
!3303 = !DILocation(line: 1046, column: 38, scope: !3041)
!3304 = !DILocation(line: 1046, column: 22, scope: !3041)
!3305 = !DILocation(line: 1046, column: 29, scope: !3041)
!3306 = !DILocation(line: 1046, column: 29, scope: !3041, atomGroup: 84, atomRank: 2)
!3307 = !DILocation(line: 1046, column: 29, scope: !3041, atomGroup: 84, atomRank: 1)
!3308 = !DILocation(line: 1047, column: 38, scope: !3041)
!3309 = !DILocation(line: 1047, column: 29, scope: !3041)
!3310 = !DILocation(line: 1047, column: 29, scope: !3041, atomGroup: 85, atomRank: 2)
!3311 = !DILocation(line: 1047, column: 29, scope: !3041, atomGroup: 85, atomRank: 1)
!3312 = !DILocation(line: 1048, column: 38, scope: !3041)
!3313 = !DILocation(line: 1048, column: 29, scope: !3041)
!3314 = !DILocation(line: 1048, column: 29, scope: !3041, atomGroup: 86, atomRank: 2)
!3315 = !DILocation(line: 1049, column: 29, scope: !3041, atomGroup: 87, atomRank: 2)
!3316 = !DILocation(line: 1049, column: 29, scope: !3041, atomGroup: 87, atomRank: 1)
!3317 = !DILocation(line: 1050, column: 38, scope: !3041)
!3318 = !DILocation(line: 1050, column: 22, scope: !3041)
!3319 = !DILocation(line: 1050, column: 29, scope: !3041)
!3320 = !DILocation(line: 1050, column: 29, scope: !3041, atomGroup: 88, atomRank: 2)
!3321 = !DILocation(line: 1050, column: 29, scope: !3041, atomGroup: 88, atomRank: 1)
!3322 = !DILocation(line: 1051, column: 38, scope: !3041)
!3323 = !DILocation(line: 1051, column: 29, scope: !3041)
!3324 = !DILocation(line: 1051, column: 29, scope: !3041, atomGroup: 89, atomRank: 2)
!3325 = !DILocation(line: 1051, column: 29, scope: !3041, atomGroup: 89, atomRank: 1)
!3326 = !DILocation(line: 1052, column: 38, scope: !3041)
!3327 = !DILocation(line: 1052, column: 29, scope: !3041)
!3328 = !DILocation(line: 1052, column: 29, scope: !3041, atomGroup: 90, atomRank: 2)
!3329 = !DILocation(line: 1053, column: 29, scope: !3041, atomGroup: 91, atomRank: 2)
!3330 = !DILocation(line: 1053, column: 29, scope: !3041, atomGroup: 91, atomRank: 1)
!3331 = !DILocation(line: 1054, column: 38, scope: !3041)
!3332 = !DILocation(line: 1054, column: 22, scope: !3041)
!3333 = !DILocation(line: 1054, column: 29, scope: !3041)
!3334 = !DILocation(line: 1054, column: 29, scope: !3041, atomGroup: 92, atomRank: 2)
!3335 = !DILocation(line: 1054, column: 29, scope: !3041, atomGroup: 92, atomRank: 1)
!3336 = !DILocation(line: 1055, column: 38, scope: !3041)
!3337 = !DILocation(line: 1055, column: 29, scope: !3041)
!3338 = !DILocation(line: 1055, column: 29, scope: !3041, atomGroup: 93, atomRank: 2)
!3339 = !DILocation(line: 1055, column: 29, scope: !3041, atomGroup: 93, atomRank: 1)
!3340 = !DILocation(line: 1056, column: 38, scope: !3041)
!3341 = !DILocation(line: 1056, column: 29, scope: !3041)
!3342 = !DILocation(line: 1056, column: 29, scope: !3041, atomGroup: 94, atomRank: 2)
!3343 = !DILocation(line: 1057, column: 29, scope: !3041, atomGroup: 95, atomRank: 2)
!3344 = !DILocation(line: 1057, column: 29, scope: !3041, atomGroup: 95, atomRank: 1)
!3345 = !DILocation(line: 1058, column: 38, scope: !3041)
!3346 = !DILocation(line: 1058, column: 22, scope: !3041)
!3347 = !DILocation(line: 1058, column: 29, scope: !3041)
!3348 = !DILocation(line: 1058, column: 29, scope: !3041, atomGroup: 96, atomRank: 2)
!3349 = !DILocation(line: 1058, column: 29, scope: !3041, atomGroup: 96, atomRank: 1)
!3350 = !DILocation(line: 1059, column: 38, scope: !3041)
!3351 = !DILocation(line: 1059, column: 29, scope: !3041)
!3352 = !DILocation(line: 1059, column: 29, scope: !3041, atomGroup: 97, atomRank: 2)
!3353 = !DILocation(line: 1059, column: 29, scope: !3041, atomGroup: 97, atomRank: 1)
!3354 = !DILocation(line: 1060, column: 38, scope: !3041)
!3355 = !DILocation(line: 1060, column: 29, scope: !3041)
!3356 = !DILocation(line: 1060, column: 29, scope: !3041, atomGroup: 98, atomRank: 2)
!3357 = !DILocation(line: 1061, column: 29, scope: !3041, atomGroup: 99, atomRank: 2)
!3358 = !DILocation(line: 1061, column: 29, scope: !3041, atomGroup: 99, atomRank: 1)
!3359 = !DILocation(line: 1062, column: 32, scope: !3041, atomGroup: 100, atomRank: 2)
!3360 = !DILocation(line: 1062, column: 22, scope: !3041)
!3361 = !DILocation(line: 1062, column: 27, scope: !3041, atomGroup: 100, atomRank: 1)
!3362 = !DILocation(line: 1063, column: 30, scope: !3041, atomGroup: 101, atomRank: 3)
!3363 = !DILocation(line: 1063, column: 25, scope: !3041, atomGroup: 101, atomRank: 2)
!3364 = !DILocation(line: 1064, column: 27, scope: !3365, atomGroup: 102, atomRank: 2)
!3365 = distinct !DILexicalBlock(scope: !3041, file: !315, line: 1064, column: 21)
!3366 = !DILocation(line: 1064, column: 27, scope: !3365, atomGroup: 102, atomRank: 1)
!3367 = !DILocation(line: 1067, column: 23, scope: !3368, atomGroup: 104, atomRank: 2)
!3368 = distinct !DILexicalBlock(scope: !3041, file: !315, line: 1067, column: 21)
!3369 = !DILocation(line: 1067, column: 23, scope: !3368, atomGroup: 104, atomRank: 1)
!3370 = !DILocation(line: 1068, column: 26, scope: !3371)
!3371 = distinct !DILexicalBlock(scope: !3368, file: !315, line: 1067, column: 28)
!3372 = !DILocation(line: 1069, column: 17, scope: !3371)
!3373 = !DILocation(line: 1069, column: 30, scope: !3374, atomGroup: 106, atomRank: 2)
!3374 = distinct !DILexicalBlock(scope: !3368, file: !315, line: 1069, column: 28)
!3375 = !DILocation(line: 0, scope: !3374)
!3376 = !DILocation(line: 1069, column: 30, scope: !3374, atomGroup: 106, atomRank: 1)
!3377 = !DILocation(line: 1070, column: 26, scope: !3378)
!3378 = distinct !DILexicalBlock(scope: !3374, file: !315, line: 1069, column: 41)
!3379 = !DILocation(line: 1071, column: 17, scope: !3378)
!3380 = !DILocation(line: 1072, column: 26, scope: !3381)
!3381 = distinct !DILexicalBlock(scope: !3374, file: !315, line: 1071, column: 24)
!3382 = !DILocation(line: 0, scope: !3368)
!3383 = !DILocation(line: 1074, column: 20, scope: !3041)
!3384 = !DILocation(line: 1074, column: 26, scope: !3041)
!3385 = !DILocation(line: 1074, column: 31, scope: !3041, atomGroup: 109, atomRank: 1)
!3386 = !DILocation(line: 1075, column: 25, scope: !3041, atomGroup: 110, atomRank: 1)
!3387 = !DILocation(line: 1076, column: 13, scope: !3041)
!3388 = !DILocation(line: 1078, column: 20, scope: !3045, atomGroup: 111, atomRank: 2)
!3389 = !DILocation(line: 944, column: 18, scope: !3000, atomGroup: 11, atomRank: 1)
!3390 = !DILocation(line: 944, column: 5, scope: !3000, atomGroup: 12, atomRank: 1)
!3391 = distinct !{!3391, !3392, !3393}
!3392 = !DILocation(line: 944, column: 5, scope: !3000)
!3393 = !DILocation(line: 1079, column: 5, scope: !3000)
!3394 = !DILocation(line: 1080, column: 1, scope: !3000)
!3395 = !DILocation(line: 1080, column: 1, scope: !3000, atomGroup: 112, atomRank: 1)
!3396 = !DISubprogram(name: "Vec3_Cross", scope: !2904, file: !2904, line: 37, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3397 = !DISubprogram(name: "Vu0Cur_ProjectPoints", scope: !2904, file: !2904, line: 48, type: !3398, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3398 = !DISubroutineType(types: !3399)
!3399 = !{!76, !3400, !213, !76}
!3400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3013, size: 64)
!3401 = !DISubprogram(name: "Vec4_ToInt", scope: !2904, file: !2904, line: 51, type: !3402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3402 = !DISubroutineType(types: !3403)
!3403 = !{null, !3400, !213}
!3404 = distinct !DISubprogram(name: "EftPtcl_DrawAxisPolys", scope: !315, file: !315, line: 1083, type: !304, scopeLine: 1083, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3405, keyInstructions: true)
!3405 = !{!3406, !3407, !3408, !3409, !3410, !3411, !3412, !3413, !3414, !3415, !3425, !3426, !3427, !3428, !3429, !3432}
!3406 = !DILocalVariable(name: "w", arg: 1, scope: !3404, file: !315, line: 1083, type: !100)
!3407 = !DILocalVariable(name: "w2", arg: 2, scope: !3404, file: !315, line: 1083, type: !100)
!3408 = !DILocalVariable(name: "quad", scope: !3404, file: !315, line: 1084, type: !36)
!3409 = !DILocalVariable(name: "cam", scope: !3404, file: !315, line: 1085, type: !37)
!3410 = !DILocalVariable(name: "side", scope: !3404, file: !315, line: 1086, type: !37)
!3411 = !DILocalVariable(name: "uv", scope: !3404, file: !315, line: 1087, type: !36)
!3412 = !DILocalVariable(name: "half", scope: !3404, file: !315, line: 1088, type: !37)
!3413 = !DILocalVariable(name: "len", scope: !3404, file: !315, line: 1089, type: !37)
!3414 = !DILocalVariable(name: "scr", scope: !3404, file: !315, line: 1090, type: !3012)
!3415 = !DILocalVariable(name: "vert", scope: !3404, file: !315, line: 1091, type: !3416)
!3416 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3417, size: 3456, elements: !3423)
!3417 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVVert", file: !28, line: 131, baseType: !3418)
!3418 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVVert", file: !28, line: 127, size: 384, elements: !3419)
!3419 = !{!3420, !3421, !3422}
!3420 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3418, file: !28, line: 128, baseType: !37, size: 128, align: 128)
!3421 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !3418, file: !28, line: 129, baseType: !37, size: 128, align: 128, offset: 128)
!3422 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !3418, file: !28, line: 130, baseType: !37, size: 128, align: 128, offset: 256)
!3423 = !{!3424}
!3424 = !DISubrange(count: 9)
!3425 = !DILocalVariable(name: "def", scope: !3404, file: !315, line: 1092, type: !117)
!3426 = !DILocalVariable(name: "link", scope: !3404, file: !315, line: 1093, type: !2820)
!3427 = !DILocalVariable(name: "p", scope: !3404, file: !315, line: 1094, type: !51)
!3428 = !DILocalVariable(name: "i", scope: !3404, file: !315, line: 1095, type: !76)
!3429 = !DILocalVariable(name: "o", scope: !3430, file: !315, line: 1099, type: !76)
!3430 = distinct !DILexicalBlock(scope: !3431, file: !315, line: 1098, column: 29)
!3431 = distinct !DILexicalBlock(scope: !3404, file: !315, line: 1098, column: 5)
!3432 = !DILocalVariable(name: "o", scope: !3433, file: !315, line: 1141, type: !76)
!3433 = distinct !DILexicalBlock(scope: !3434, file: !315, line: 1140, column: 37)
!3434 = distinct !DILexicalBlock(scope: !3435, file: !315, line: 1140, column: 13)
!3435 = distinct !DILexicalBlock(scope: !3436, file: !315, line: 1108, column: 31)
!3436 = distinct !DILexicalBlock(scope: !3437, file: !315, line: 1108, column: 13)
!3437 = distinct !DILexicalBlock(scope: !3404, file: !315, line: 1106, column: 24)
!3438 = distinct !DIAssignID()
!3439 = !DILocation(line: 0, scope: !3404)
!3440 = distinct !DIAssignID()
!3441 = distinct !DIAssignID()
!3442 = distinct !DIAssignID()
!3443 = distinct !DIAssignID()
!3444 = distinct !DIAssignID()
!3445 = distinct !DIAssignID()
!3446 = distinct !DIAssignID()
!3447 = !DILocation(line: 1084, column: 5, scope: !3404)
!3448 = !DILocation(line: 1085, column: 5, scope: !3404)
!3449 = !DILocation(line: 1086, column: 5, scope: !3404)
!3450 = !DILocation(line: 1087, column: 5, scope: !3404)
!3451 = !DILocation(line: 1088, column: 5, scope: !3404)
!3452 = !DILocation(line: 1089, column: 5, scope: !3404)
!3453 = !DILocation(line: 1090, column: 5, scope: !3404)
!3454 = !DILocation(line: 1091, column: 5, scope: !3404)
!3455 = !DILocation(line: 1092, column: 47, scope: !3404)
!3456 = !DILocation(line: 1092, column: 47, scope: !3404, atomGroup: 1, atomRank: 2)
!3457 = !DILocation(line: 1097, column: 166, scope: !3404)
!3458 = !DILocation(line: 1097, column: 179, scope: !3404)
!3459 = !DILocation(line: 1097, column: 165, scope: !3404)
!3460 = !DILocation(line: 1097, column: 5, scope: !3404)
!3461 = !DILocation(line: 0, scope: !3430)
!3462 = !DILocation(line: 1101, column: 76, scope: !3430, atomGroup: 6, atomRank: 1)
!3463 = !DILocation(line: 1102, column: 76, scope: !3430, atomGroup: 7, atomRank: 1)
!3464 = !DILocation(line: 1103, column: 9, scope: !3430)
!3465 = !DILocation(line: 1101, column: 10, scope: !3430)
!3466 = !DILocation(line: 1101, column: 76, scope: !3430, atomGroup: 281, atomRank: 1)
!3467 = !DILocation(line: 1102, column: 10, scope: !3430)
!3468 = !DILocation(line: 1102, column: 76, scope: !3430, atomGroup: 282, atomRank: 1)
!3469 = !DILocation(line: 1103, column: 190, scope: !3430)
!3470 = !DILocation(line: 1101, column: 76, scope: !3430, atomGroup: 287, atomRank: 1)
!3471 = !DILocation(line: 1102, column: 76, scope: !3430, atomGroup: 288, atomRank: 1)
!3472 = !DILocation(line: 1101, column: 76, scope: !3430, atomGroup: 293, atomRank: 1)
!3473 = !DILocation(line: 1102, column: 76, scope: !3430, atomGroup: 294, atomRank: 1)
!3474 = !DILocation(line: 1105, column: 16, scope: !3404, atomGroup: 10, atomRank: 3)
!3475 = !DILocation(line: 1105, column: 12, scope: !3404, atomGroup: 10, atomRank: 2)
!3476 = !DILocation(line: 1106, column: 12, scope: !3404)
!3477 = !DILocation(line: 1106, column: 18, scope: !3404, atomGroup: 278, atomRank: 1)
!3478 = !DILocation(line: 1106, column: 5, scope: !3404, atomGroup: 279, atomRank: 1)
!3479 = !DILocation(line: 1108, column: 16, scope: !3436)
!3480 = !DILocation(line: 1108, column: 22, scope: !3436)
!3481 = !DILocation(line: 1108, column: 22, scope: !3436, atomGroup: 14, atomRank: 2)
!3482 = !DILocation(line: 1108, column: 22, scope: !3436, atomGroup: 14, atomRank: 1)
!3483 = !DILocation(line: 1109, column: 196, scope: !3435)
!3484 = !DILocation(line: 1109, column: 192, scope: !3435)
!3485 = !DILocation(line: 1109, column: 13, scope: !3435)
!3486 = !DILocation(line: 1110, column: 35, scope: !3435)
!3487 = !DILocation(line: 1110, column: 31, scope: !3435)
!3488 = !DILocation(line: 1110, column: 13, scope: !3435)
!3489 = !DILocation(line: 1111, column: 13, scope: !3435)
!3490 = !DILocation(line: 1112, column: 200, scope: !3435)
!3491 = !DILocation(line: 1112, column: 13, scope: !3435)
!3492 = !DILocation(line: 1113, column: 22, scope: !3493)
!3493 = distinct !DILexicalBlock(scope: !3435, file: !315, line: 1113, column: 17)
!3494 = !DILocation(line: 1113, column: 28, scope: !3493)
!3495 = !DILocation(line: 1113, column: 28, scope: !3493, atomGroup: 15, atomRank: 2)
!3496 = !DILocation(line: 0, scope: !3493)
!3497 = !DILocation(line: 1113, column: 28, scope: !3493, atomGroup: 15, atomRank: 1)
!3498 = !DILocation(line: 1114, column: 17, scope: !3499)
!3499 = distinct !DILexicalBlock(scope: !3493, file: !315, line: 1113, column: 36)
!3500 = !DILocation(line: 1115, column: 17, scope: !3499)
!3501 = !DILocation(line: 1116, column: 206, scope: !3499)
!3502 = !DILocation(line: 1116, column: 17, scope: !3499)
!3503 = !DILocation(line: 1117, column: 26, scope: !3504)
!3504 = distinct !DILexicalBlock(scope: !3499, file: !315, line: 1117, column: 21)
!3505 = !DILocation(line: 1117, column: 34, scope: !3504, atomGroup: 16, atomRank: 2)
!3506 = !DILocation(line: 0, scope: !3504)
!3507 = !DILocation(line: 1117, column: 34, scope: !3504, atomGroup: 16, atomRank: 1)
!3508 = !DILocation(line: 1123, column: 21, scope: !3509)
!3509 = distinct !DILexicalBlock(scope: !3504, file: !315, line: 1120, column: 24)
!3510 = !DILocation(line: 1124, column: 21, scope: !3509)
!3511 = !DILocation(line: 1127, column: 17, scope: !3512)
!3512 = distinct !DILexicalBlock(scope: !3493, file: !315, line: 1126, column: 20)
!3513 = !DILocation(line: 1128, column: 17, scope: !3512)
!3514 = !DILocation(line: 1129, column: 206, scope: !3512)
!3515 = !DILocation(line: 1129, column: 17, scope: !3512)
!3516 = !DILocation(line: 1130, column: 26, scope: !3517)
!3517 = distinct !DILexicalBlock(scope: !3512, file: !315, line: 1130, column: 21)
!3518 = !DILocation(line: 1130, column: 34, scope: !3517, atomGroup: 17, atomRank: 2)
!3519 = !DILocation(line: 0, scope: !3517)
!3520 = !DILocation(line: 1130, column: 34, scope: !3517, atomGroup: 17, atomRank: 1)
!3521 = !DILocation(line: 1136, column: 21, scope: !3522)
!3522 = distinct !DILexicalBlock(scope: !3517, file: !315, line: 1133, column: 24)
!3523 = !DILocation(line: 1137, column: 21, scope: !3522)
!3524 = !DILocation(line: 0, scope: !3433)
!3525 = !DILocation(line: 1143, column: 94, scope: !3433)
!3526 = !DILocation(line: 1143, column: 107, scope: !3433)
!3527 = !DILocation(line: 1143, column: 102, scope: !3433, atomGroup: 22, atomRank: 2)
!3528 = !DILocation(line: 1143, column: 84, scope: !3433, atomGroup: 22, atomRank: 1)
!3529 = !DILocation(line: 1144, column: 94, scope: !3433)
!3530 = !DILocation(line: 1144, column: 107, scope: !3433)
!3531 = !DILocation(line: 1144, column: 102, scope: !3433, atomGroup: 23, atomRank: 2)
!3532 = !DILocation(line: 1144, column: 84, scope: !3433, atomGroup: 23, atomRank: 1)
!3533 = !DILocation(line: 1143, column: 102, scope: !3433, atomGroup: 299, atomRank: 2)
!3534 = !DILocation(line: 1143, column: 84, scope: !3433, atomGroup: 299, atomRank: 1)
!3535 = !DILocation(line: 1144, column: 102, scope: !3433, atomGroup: 300, atomRank: 2)
!3536 = !DILocation(line: 1144, column: 84, scope: !3433, atomGroup: 300, atomRank: 1)
!3537 = !DILocation(line: 1143, column: 102, scope: !3433, atomGroup: 305, atomRank: 2)
!3538 = !DILocation(line: 1143, column: 84, scope: !3433, atomGroup: 305, atomRank: 1)
!3539 = !DILocation(line: 1144, column: 102, scope: !3433, atomGroup: 306, atomRank: 2)
!3540 = !DILocation(line: 1144, column: 84, scope: !3433, atomGroup: 306, atomRank: 1)
!3541 = !DILocation(line: 1143, column: 102, scope: !3433, atomGroup: 311, atomRank: 2)
!3542 = !DILocation(line: 1143, column: 84, scope: !3433, atomGroup: 311, atomRank: 1)
!3543 = !DILocation(line: 1144, column: 102, scope: !3433, atomGroup: 312, atomRank: 2)
!3544 = !DILocation(line: 1144, column: 84, scope: !3433, atomGroup: 312, atomRank: 1)
!3545 = !DILocation(line: 1146, column: 13, scope: !3435)
!3546 = !DILocation(line: 1148, column: 17, scope: !3547)
!3547 = distinct !DILexicalBlock(scope: !3548, file: !315, line: 1147, column: 37)
!3548 = distinct !DILexicalBlock(scope: !3435, file: !315, line: 1147, column: 13)
!3549 = !DILocation(line: 1149, column: 17, scope: !3547)
!3550 = !DILocation(line: 1150, column: 17, scope: !3547)
!3551 = !DILocation(line: 1151, column: 51, scope: !3547)
!3552 = !DILocation(line: 1151, column: 46, scope: !3547)
!3553 = !DILocation(line: 1151, column: 68, scope: !3547)
!3554 = !DILocation(line: 1151, column: 74, scope: !3547)
!3555 = !DILocation(line: 1151, column: 80, scope: !3547)
!3556 = !DILocation(line: 1151, column: 91, scope: !3547)
!3557 = !DILocation(line: 1151, column: 17, scope: !3547)
!3558 = !DILocation(line: 1154, column: 20, scope: !3437, atomGroup: 31, atomRank: 2)
!3559 = !DILocation(line: 1106, column: 18, scope: !3404, atomGroup: 11, atomRank: 1)
!3560 = !DILocation(line: 1106, column: 5, scope: !3404, atomGroup: 12, atomRank: 1)
!3561 = distinct !{!3561, !3562, !3563}
!3562 = !DILocation(line: 1106, column: 5, scope: !3404)
!3563 = !DILocation(line: 1155, column: 5, scope: !3404)
!3564 = !DILocation(line: 1156, column: 1, scope: !3404)
!3565 = !DILocation(line: 1156, column: 1, scope: !3404, atomGroup: 32, atomRank: 1)
!3566 = !DISubprogram(name: "ClipVtx_Set", scope: !2904, file: !2904, line: 49, type: !3567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3567 = !DISubroutineType(types: !3568)
!3568 = !{null, !3569, !213, !213, !213}
!3569 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3417, size: 64)
!3570 = !DISubprogram(name: "EftGfx_DrawPolyScaledZ", scope: !2904, file: !2904, line: 59, type: !3571, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3571 = !DISubroutineType(types: !3572)
!3572 = !{null, !3569, !76, !76, !76, !76, !76, !3, !16}
!3573 = distinct !DISubprogram(name: "EftPtcl_Init", scope: !315, file: !315, line: 1159, type: !3574, scopeLine: 1159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3589, keyInstructions: true)
!3574 = !DISubroutineType(types: !3575)
!3575 = !{null, !3576, !3588}
!3576 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3577, size: 64)
!3577 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVTask", file: !28, line: 67, baseType: !3578)
!3578 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVTask", file: !28, line: 62, size: 480, elements: !3579)
!3579 = !{!3580, !3584, !3586, !3587}
!3580 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3578, file: !28, line: 63, baseType: !3581, size: 320)
!3581 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 320, elements: !3582)
!3582 = !{!3583}
!3583 = !DISubrange(count: 40)
!3584 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !3578, file: !28, line: 64, baseType: !3585, size: 32, offset: 320)
!3585 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 32)
!3586 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !3578, file: !28, line: 65, baseType: !84, size: 96, offset: 352)
!3587 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !3578, file: !28, line: 66, baseType: !115, size: 32, offset: 448)
!3588 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!3589 = !{!3590, !3591, !3592, !3594, !3595}
!3590 = !DILocalVariable(name: "task", arg: 1, scope: !3573, file: !315, line: 1159, type: !3576)
!3591 = !DILocalVariable(name: "arg", arg: 2, scope: !3573, file: !315, line: 1159, type: !3588)
!3592 = !DILocalVariable(name: "w", scope: !3573, file: !315, line: 1160, type: !3593)
!3593 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!3594 = !DILocalVariable(name: "def", scope: !3573, file: !315, line: 1161, type: !117)
!3595 = !DILocalVariable(name: "cur", scope: !3573, file: !315, line: 1162, type: !2763)
!3596 = !DILocation(line: 0, scope: !3573)
!3597 = !DILocation(line: 1160, column: 44, scope: !3573)
!3598 = !DILocation(line: 1160, column: 44, scope: !3573, atomGroup: 1, atomRank: 2)
!3599 = !DILocation(line: 1161, column: 44, scope: !3573)
!3600 = !DILocation(line: 1161, column: 44, scope: !3573, atomGroup: 2, atomRank: 2)
!3601 = !DILocation(line: 1164, column: 12, scope: !3573)
!3602 = !DILocation(line: 1164, column: 5, scope: !3573)
!3603 = !DILocation(line: 1165, column: 15, scope: !3573, atomGroup: 3, atomRank: 2)
!3604 = !DILocation(line: 1166, column: 14, scope: !3573, atomGroup: 4, atomRank: 1)
!3605 = !DILocation(line: 1167, column: 8, scope: !3573)
!3606 = !DILocation(line: 1167, column: 14, scope: !3573)
!3607 = !DILocation(line: 1167, column: 14, scope: !3573, atomGroup: 5, atomRank: 2)
!3608 = !DILocation(line: 1167, column: 14, scope: !3573, atomGroup: 5, atomRank: 1)
!3609 = !DILocation(line: 1168, column: 18, scope: !3573)
!3610 = !DILocation(line: 1168, column: 18, scope: !3573, atomGroup: 6, atomRank: 3)
!3611 = !DILocation(line: 1168, column: 5, scope: !3573, atomGroup: 6, atomRank: 1)
!3612 = !DILocation(line: 1170, column: 18, scope: !3613, atomGroup: 7, atomRank: 2)
!3613 = distinct !DILexicalBlock(scope: !3573, file: !315, line: 1168, column: 24)
!3614 = !DILocation(line: 1171, column: 9, scope: !3613, atomGroup: 8, atomRank: 1)
!3615 = !DILocation(line: 1173, column: 15, scope: !3616)
!3616 = distinct !DILexicalBlock(scope: !3613, file: !315, line: 1173, column: 13)
!3617 = !DILocation(line: 1173, column: 27, scope: !3616)
!3618 = !DILocation(line: 1173, column: 27, scope: !3616, atomGroup: 9, atomRank: 2)
!3619 = !DILocation(line: 1173, column: 13, scope: !3616, atomGroup: 9, atomRank: 1)
!3620 = !DILocation(line: 1174, column: 22, scope: !3621)
!3621 = distinct !DILexicalBlock(scope: !3616, file: !315, line: 1173, column: 33)
!3622 = !DILocation(line: 1174, column: 22, scope: !3621, atomGroup: 10, atomRank: 2)
!3623 = !DILocation(line: 1175, column: 9, scope: !3621)
!3624 = !DILocation(line: 0, scope: !3613)
!3625 = !DILocation(line: 1180, column: 14, scope: !3626)
!3626 = distinct !DILexicalBlock(scope: !3573, file: !315, line: 1180, column: 9)
!3627 = !DILocation(line: 1180, column: 19, scope: !3626, atomGroup: 12, atomRank: 2)
!3628 = !DILocation(line: 1180, column: 19, scope: !3626, atomGroup: 12, atomRank: 1)
!3629 = !DILocation(line: 1181, column: 18, scope: !3630)
!3630 = distinct !DILexicalBlock(scope: !3626, file: !315, line: 1180, column: 30)
!3631 = !DILocation(line: 1181, column: 18, scope: !3630, atomGroup: 13, atomRank: 2)
!3632 = !DILocation(line: 1181, column: 18, scope: !3630, atomGroup: 13, atomRank: 1)
!3633 = !DILocation(line: 1182, column: 5, scope: !3630)
!3634 = !DILocation(line: 1183, column: 29, scope: !3635, atomGroup: 14, atomRank: 2)
!3635 = distinct !DILexicalBlock(scope: !3626, file: !315, line: 1182, column: 12)
!3636 = !DILocation(line: 1183, column: 12, scope: !3635)
!3637 = !DILocation(line: 1183, column: 17, scope: !3635, atomGroup: 14, atomRank: 1)
!3638 = !DILocation(line: 1185, column: 14, scope: !3639)
!3639 = distinct !DILexicalBlock(scope: !3573, file: !315, line: 1185, column: 9)
!3640 = !DILocation(line: 1185, column: 20, scope: !3639)
!3641 = !DILocation(line: 1185, column: 20, scope: !3639, atomGroup: 15, atomRank: 2)
!3642 = !DILocation(line: 1185, column: 20, scope: !3639, atomGroup: 15, atomRank: 1)
!3643 = !DILocation(line: 1186, column: 26, scope: !3644)
!3644 = distinct !DILexicalBlock(scope: !3639, file: !315, line: 1185, column: 25)
!3645 = !DILocation(line: 1186, column: 34, scope: !3644, atomGroup: 16, atomRank: 2)
!3646 = !DILocation(line: 1186, column: 12, scope: !3644)
!3647 = !DILocation(line: 1186, column: 19, scope: !3644, atomGroup: 16, atomRank: 1)
!3648 = !DILocation(line: 1187, column: 40, scope: !3644)
!3649 = !DILocation(line: 1187, column: 33, scope: !3644, atomGroup: 17, atomRank: 2)
!3650 = !DILocation(line: 1187, column: 12, scope: !3644)
!3651 = !DILocation(line: 1187, column: 21, scope: !3644, atomGroup: 17, atomRank: 1)
!3652 = !DILocation(line: 1189, column: 5, scope: !3644)
!3653 = !DILocation(line: 0, scope: !3639)
!3654 = !DILocation(line: 1192, column: 22, scope: !3573)
!3655 = !DILocation(line: 1192, column: 5, scope: !3573)
!3656 = !DILocation(line: 1193, column: 37, scope: !3573)
!3657 = !DILocation(line: 1193, column: 27, scope: !3573)
!3658 = !DILocation(line: 1193, column: 16, scope: !3573, atomGroup: 18, atomRank: 2)
!3659 = !DILocation(line: 1193, column: 8, scope: !3573)
!3660 = !DILocation(line: 1193, column: 14, scope: !3573, atomGroup: 18, atomRank: 1)
!3661 = !DILocation(line: 1194, column: 35, scope: !3573)
!3662 = !DILocation(line: 1194, column: 47, scope: !3573)
!3663 = !DILocation(line: 1194, column: 14, scope: !3573, atomGroup: 19, atomRank: 2)
!3664 = !DILocation(line: 1194, column: 8, scope: !3573)
!3665 = !DILocation(line: 1194, column: 12, scope: !3573, atomGroup: 19, atomRank: 1)
!3666 = !DILocation(line: 1195, column: 189, scope: !3573)
!3667 = !DILocation(line: 1195, column: 185, scope: !3573)
!3668 = !DILocation(line: 1195, column: 196, scope: !3573)
!3669 = !DILocation(line: 1195, column: 194, scope: !3573)
!3670 = !DILocation(line: 1195, column: 269, scope: !3573)
!3671 = !DILocation(line: 1195, column: 5, scope: !3573)
!3672 = !DILocation(line: 1196, column: 206, scope: !3573)
!3673 = !DILocation(line: 1196, column: 5, scope: !3573)
!3674 = !DILocation(line: 1197, column: 20, scope: !3573)
!3675 = !DILocation(line: 1197, column: 32, scope: !3573)
!3676 = !DILocation(line: 1197, column: 50, scope: !3573)
!3677 = !DILocation(line: 1197, column: 45, scope: !3573)
!3678 = !DILocation(line: 1197, column: 62, scope: !3573)
!3679 = !DILocation(line: 1197, column: 42, scope: !3573)
!3680 = !DILocation(line: 1197, column: 25, scope: !3573, atomGroup: 20, atomRank: 2)
!3681 = !DILocation(line: 1197, column: 8, scope: !3573)
!3682 = !DILocation(line: 1197, column: 13, scope: !3573, atomGroup: 20, atomRank: 1)
!3683 = !DILocation(line: 1198, column: 15, scope: !3573, atomGroup: 21, atomRank: 2)
!3684 = !DILocation(line: 1198, column: 13, scope: !3573, atomGroup: 21, atomRank: 1)
!3685 = !DILocation(line: 1199, column: 22, scope: !3573)
!3686 = !DILocation(line: 1199, column: 34, scope: !3573)
!3687 = !DILocation(line: 1199, column: 52, scope: !3573)
!3688 = !DILocation(line: 1199, column: 47, scope: !3573)
!3689 = !DILocation(line: 1199, column: 64, scope: !3573)
!3690 = !DILocation(line: 1199, column: 44, scope: !3573)
!3691 = !DILocation(line: 1199, column: 27, scope: !3573)
!3692 = !DILocation(line: 1199, column: 80, scope: !3573, atomGroup: 22, atomRank: 2)
!3693 = !DILocation(line: 1199, column: 8, scope: !3573)
!3694 = !DILocation(line: 1199, column: 14, scope: !3573, atomGroup: 22, atomRank: 1)
!3695 = !DILocation(line: 1200, column: 16, scope: !3573, atomGroup: 23, atomRank: 2)
!3696 = !DILocation(line: 1200, column: 14, scope: !3573, atomGroup: 23, atomRank: 1)
!3697 = !DILocation(line: 1201, column: 23, scope: !3573)
!3698 = !DILocation(line: 1201, column: 36, scope: !3573)
!3699 = !DILocation(line: 1201, column: 55, scope: !3573)
!3700 = !DILocation(line: 1201, column: 50, scope: !3573)
!3701 = !DILocation(line: 1201, column: 67, scope: !3573)
!3702 = !DILocation(line: 1201, column: 47, scope: !3573)
!3703 = !DILocation(line: 1201, column: 29, scope: !3573)
!3704 = !DILocation(line: 1201, column: 83, scope: !3573, atomGroup: 24, atomRank: 2)
!3705 = !DILocation(line: 1201, column: 8, scope: !3573)
!3706 = !DILocation(line: 1201, column: 15, scope: !3573, atomGroup: 24, atomRank: 1)
!3707 = !DILocation(line: 1202, column: 17, scope: !3573, atomGroup: 25, atomRank: 2)
!3708 = !DILocation(line: 1202, column: 15, scope: !3573, atomGroup: 25, atomRank: 1)
!3709 = !DILocation(line: 1203, column: 22, scope: !3573)
!3710 = !DILocation(line: 1203, column: 34, scope: !3573)
!3711 = !DILocation(line: 1203, column: 52, scope: !3573)
!3712 = !DILocation(line: 1203, column: 47, scope: !3573)
!3713 = !DILocation(line: 1203, column: 64, scope: !3573)
!3714 = !DILocation(line: 1203, column: 44, scope: !3573)
!3715 = !DILocation(line: 1203, column: 27, scope: !3573)
!3716 = !DILocation(line: 1203, column: 80, scope: !3573, atomGroup: 26, atomRank: 2)
!3717 = !DILocation(line: 1203, column: 12, scope: !3573)
!3718 = !DILocation(line: 1203, column: 14, scope: !3573, atomGroup: 26, atomRank: 1)
!3719 = !DILocation(line: 1204, column: 16, scope: !3573, atomGroup: 27, atomRank: 2)
!3720 = !DILocation(line: 1204, column: 14, scope: !3573, atomGroup: 27, atomRank: 1)
!3721 = !DILocation(line: 1205, column: 23, scope: !3573)
!3722 = !DILocation(line: 1205, column: 36, scope: !3573)
!3723 = !DILocation(line: 1205, column: 55, scope: !3573)
!3724 = !DILocation(line: 1205, column: 50, scope: !3573)
!3725 = !DILocation(line: 1205, column: 67, scope: !3573)
!3726 = !DILocation(line: 1205, column: 47, scope: !3573)
!3727 = !DILocation(line: 1205, column: 29, scope: !3573)
!3728 = !DILocation(line: 1205, column: 83, scope: !3573, atomGroup: 28, atomRank: 2)
!3729 = !DILocation(line: 1205, column: 13, scope: !3573)
!3730 = !DILocation(line: 1205, column: 15, scope: !3573, atomGroup: 28, atomRank: 1)
!3731 = !DILocation(line: 1206, column: 17, scope: !3573, atomGroup: 29, atomRank: 2)
!3732 = !DILocation(line: 1206, column: 15, scope: !3573, atomGroup: 29, atomRank: 1)
!3733 = !DILocation(line: 1207, column: 22, scope: !3573)
!3734 = !DILocation(line: 1207, column: 34, scope: !3573)
!3735 = !DILocation(line: 1207, column: 52, scope: !3573)
!3736 = !DILocation(line: 1207, column: 47, scope: !3573)
!3737 = !DILocation(line: 1207, column: 64, scope: !3573)
!3738 = !DILocation(line: 1207, column: 44, scope: !3573)
!3739 = !DILocation(line: 1207, column: 27, scope: !3573)
!3740 = !DILocation(line: 1207, column: 80, scope: !3573, atomGroup: 30, atomRank: 2)
!3741 = !DILocation(line: 1207, column: 12, scope: !3573)
!3742 = !DILocation(line: 1207, column: 14, scope: !3573, atomGroup: 30, atomRank: 1)
!3743 = !DILocation(line: 1208, column: 16, scope: !3573, atomGroup: 31, atomRank: 2)
!3744 = !DILocation(line: 1208, column: 14, scope: !3573, atomGroup: 31, atomRank: 1)
!3745 = !DILocation(line: 1209, column: 23, scope: !3573)
!3746 = !DILocation(line: 1209, column: 36, scope: !3573)
!3747 = !DILocation(line: 1209, column: 55, scope: !3573)
!3748 = !DILocation(line: 1209, column: 50, scope: !3573)
!3749 = !DILocation(line: 1209, column: 67, scope: !3573)
!3750 = !DILocation(line: 1209, column: 47, scope: !3573)
!3751 = !DILocation(line: 1209, column: 29, scope: !3573)
!3752 = !DILocation(line: 1209, column: 83, scope: !3573, atomGroup: 32, atomRank: 2)
!3753 = !DILocation(line: 1209, column: 13, scope: !3573)
!3754 = !DILocation(line: 1209, column: 15, scope: !3573, atomGroup: 32, atomRank: 1)
!3755 = !DILocation(line: 1210, column: 17, scope: !3573, atomGroup: 33, atomRank: 2)
!3756 = !DILocation(line: 1210, column: 15, scope: !3573, atomGroup: 33, atomRank: 1)
!3757 = !DILocation(line: 1211, column: 14, scope: !3758)
!3758 = distinct !DILexicalBlock(scope: !3573, file: !315, line: 1211, column: 9)
!3759 = !DILocation(line: 1211, column: 20, scope: !3758)
!3760 = !DILocation(line: 1211, column: 20, scope: !3758, atomGroup: 34, atomRank: 2)
!3761 = !DILocation(line: 1211, column: 20, scope: !3758, atomGroup: 34, atomRank: 1)
!3762 = !DILocation(line: 1214, column: 12, scope: !3763)
!3763 = distinct !DILexicalBlock(scope: !3573, file: !315, line: 1214, column: 9)
!3764 = !DILocation(line: 1212, column: 26, scope: !3765)
!3765 = distinct !DILexicalBlock(scope: !3758, file: !315, line: 1211, column: 25)
!3766 = !DILocation(line: 1212, column: 21, scope: !3765)
!3767 = !DILocation(line: 1212, column: 38, scope: !3765)
!3768 = !DILocation(line: 1212, column: 33, scope: !3765)
!3769 = !DILocation(line: 1212, column: 31, scope: !3765, atomGroup: 35, atomRank: 2)
!3770 = !DILocation(line: 1212, column: 12, scope: !3765)
!3771 = !DILocation(line: 1212, column: 19, scope: !3765, atomGroup: 35, atomRank: 1)
!3772 = !DILocation(line: 1213, column: 5, scope: !3765)
!3773 = !DILocation(line: 1214, column: 19, scope: !3763, atomGroup: 36, atomRank: 2)
!3774 = !DILocation(line: 1214, column: 19, scope: !3763, atomGroup: 36, atomRank: 1)
!3775 = !DILocation(line: 1215, column: 18, scope: !3776)
!3776 = distinct !DILexicalBlock(scope: !3763, file: !315, line: 1214, column: 25)
!3777 = !DILocation(line: 1215, column: 18, scope: !3776, atomGroup: 37, atomRank: 2)
!3778 = !DILocation(line: 1215, column: 18, scope: !3776, atomGroup: 37, atomRank: 1)
!3779 = !DILocation(line: 1216, column: 38, scope: !3776)
!3780 = !DILocation(line: 1216, column: 33, scope: !3776)
!3781 = !DILocation(line: 1216, column: 31, scope: !3776, atomGroup: 38, atomRank: 2)
!3782 = !DILocation(line: 1216, column: 12, scope: !3776)
!3783 = !DILocation(line: 1216, column: 15, scope: !3776, atomGroup: 38, atomRank: 1)
!3784 = !DILocation(line: 1217, column: 38, scope: !3776)
!3785 = !DILocation(line: 1217, column: 33, scope: !3776)
!3786 = !DILocation(line: 1217, column: 31, scope: !3776, atomGroup: 39, atomRank: 2)
!3787 = !DILocation(line: 1217, column: 12, scope: !3776)
!3788 = !DILocation(line: 1217, column: 15, scope: !3776, atomGroup: 39, atomRank: 1)
!3789 = !DILocation(line: 1218, column: 30, scope: !3776)
!3790 = !DILocation(line: 1218, column: 41, scope: !3776)
!3791 = !DILocation(line: 1218, column: 39, scope: !3776)
!3792 = !DILocation(line: 1218, column: 51, scope: !3776, atomGroup: 40, atomRank: 2)
!3793 = !DILocation(line: 1218, column: 12, scope: !3776)
!3794 = !DILocation(line: 1218, column: 23, scope: !3776, atomGroup: 40, atomRank: 1)
!3795 = !DILocation(line: 1219, column: 27, scope: !3796, atomGroup: 41, atomRank: 2)
!3796 = distinct !DILexicalBlock(scope: !3776, file: !315, line: 1219, column: 13)
!3797 = !DILocation(line: 1219, column: 27, scope: !3796, atomGroup: 41, atomRank: 1)
!3798 = !DILocation(line: 1220, column: 27, scope: !3799, atomGroup: 42, atomRank: 1)
!3799 = distinct !DILexicalBlock(scope: !3796, file: !315, line: 1219, column: 40)
!3800 = !DILocation(line: 1221, column: 9, scope: !3799)
!3801 = !DILocation(line: 1223, column: 12, scope: !3802)
!3802 = distinct !DILexicalBlock(scope: !3763, file: !315, line: 1222, column: 12)
!3803 = !DILocation(line: 1223, column: 15, scope: !3802, atomGroup: 43, atomRank: 1)
!3804 = !DILocation(line: 1224, column: 12, scope: !3802)
!3805 = !DILocation(line: 1224, column: 15, scope: !3802, atomGroup: 44, atomRank: 1)
!3806 = !DILocation(line: 1226, column: 213, scope: !3573)
!3807 = !DILocation(line: 1226, column: 208, scope: !3573)
!3808 = !DILocation(line: 1226, column: 223, scope: !3573)
!3809 = !DILocation(line: 0, scope: !314, inlinedAt: !3810)
!3810 = distinct !DILocation(line: 1226, column: 5, scope: !3573)
!3811 = !DILocation(line: 42, column: 8, scope: !314, inlinedAt: !3810)
!3812 = !DILocation(line: 42, column: 15, scope: !314, inlinedAt: !3810)
!3813 = !DILocation(line: 42, column: 15, scope: !314, inlinedAt: !3810, atomGroup: 1, atomRank: 1)
!3814 = !DILocation(line: 43, column: 8, scope: !314, inlinedAt: !3810)
!3815 = !DILocation(line: 43, column: 15, scope: !314, inlinedAt: !3810, atomGroup: 2, atomRank: 1)
!3816 = !DILocation(line: 44, column: 12, scope: !314, inlinedAt: !3810)
!3817 = !DILocation(line: 44, column: 19, scope: !314, inlinedAt: !3810, atomGroup: 3, atomRank: 1)
!3818 = !DILocation(line: 1227, column: 1, scope: !3573, atomGroup: 45, atomRank: 1)
!3819 = !DISubprogram(name: "Vec3_Clamp", scope: !2904, file: !2904, line: 52, type: !3820, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3820 = !DISubroutineType(types: !3821)
!3821 = !{null, !213, !213, !16, !16}
!3822 = !DISubprogram(name: "Mathf_Asin", scope: !2904, file: !2904, line: 27, type: !2239, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3823 = !DISubprogram(name: "Port_atan2f", scope: !2904, file: !2904, line: 25, type: !3824, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3824 = !DISubroutineType(types: !3825)
!3825 = !{!12, !16, !16}
!3826 = distinct !DISubprogram(name: "EftPtcl_Term", scope: !315, file: !315, line: 1230, type: !3827, scopeLine: 1230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3829, keyInstructions: true)
!3827 = !DISubroutineType(types: !3828)
!3828 = !{null, !3576}
!3829 = !{!3830, !3831}
!3830 = !DILocalVariable(name: "task", arg: 1, scope: !3826, file: !315, line: 1230, type: !3576)
!3831 = !DILocalVariable(name: "w", scope: !3826, file: !315, line: 1231, type: !3593)
!3832 = !DILocation(line: 0, scope: !3826)
!3833 = !DILocation(line: 1231, column: 44, scope: !3826)
!3834 = !DILocation(line: 1231, column: 44, scope: !3826, atomGroup: 1, atomRank: 2)
!3835 = !DILocation(line: 1233, column: 8, scope: !3826)
!3836 = !DILocation(line: 1233, column: 14, scope: !3826, atomGroup: 2, atomRank: 1)
!3837 = !DILocation(line: 1234, column: 151, scope: !3826)
!3838 = !DILocation(line: 0, scope: !1625, inlinedAt: !3839)
!3839 = distinct !DILocation(line: 1234, column: 5, scope: !3826)
!3840 = !DILocation(line: 334, column: 12, scope: !1625, inlinedAt: !3839)
!3841 = !DILocation(line: 334, column: 12, scope: !1625, inlinedAt: !3839, atomGroup: 1, atomRank: 2)
!3842 = !DILocation(line: 335, column: 11, scope: !1634, inlinedAt: !3839, atomGroup: 2, atomRank: 2)
!3843 = !DILocation(line: 335, column: 11, scope: !1634, inlinedAt: !3839, atomGroup: 2, atomRank: 1)
!3844 = !DILocation(line: 337, column: 16, scope: !1637, inlinedAt: !3839)
!3845 = !DILocation(line: 337, column: 22, scope: !1637, inlinedAt: !3839, atomGroup: 3, atomRank: 1)
!3846 = !DILocation(line: 338, column: 13, scope: !1637, inlinedAt: !3839)
!3847 = !DILocation(line: 338, column: 23, scope: !1637, inlinedAt: !3839)
!3848 = !DILocation(line: 338, column: 27, scope: !1637, inlinedAt: !3839)
!3849 = !DILocation(line: 338, column: 27, scope: !1637, inlinedAt: !3839, atomGroup: 4, atomRank: 2)
!3850 = !DILocation(line: 338, column: 27, scope: !1637, inlinedAt: !3839, atomGroup: 4, atomRank: 1)
!3851 = !DILocation(line: 339, column: 23, scope: !1637, inlinedAt: !3839)
!3852 = !DILocation(line: 339, column: 23, scope: !1637, inlinedAt: !3839, atomGroup: 5, atomRank: 2)
!3853 = !DILocation(line: 341, column: 23, scope: !1638, inlinedAt: !3839, atomGroup: 7, atomRank: 1)
!3854 = !DILocation(line: 341, column: 9, scope: !1637, inlinedAt: !3839, atomGroup: 8, atomRank: 1)
!3855 = distinct !{!3855, !3856, !3857}
!3856 = !DILocation(line: 336, column: 9, scope: !1638, inlinedAt: !3839)
!3857 = !DILocation(line: 341, column: 27, scope: !1638, inlinedAt: !3839)
!3858 = !DILocation(line: 343, column: 13, scope: !1625, inlinedAt: !3839, atomGroup: 9, atomRank: 1)
!3859 = !DILocation(line: 344, column: 8, scope: !1625, inlinedAt: !3839)
!3860 = !DILocation(line: 344, column: 13, scope: !1625, inlinedAt: !3839, atomGroup: 10, atomRank: 1)
!3861 = !DILocation(line: 1235, column: 1, scope: !3826, atomGroup: 3, atomRank: 1)
!3862 = distinct !DISubprogram(name: "EftPtcl_Update", scope: !315, file: !315, line: 1238, type: !3827, scopeLine: 1238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3863, keyInstructions: true)
!3863 = !{!3864, !3865, !3866, !3867}
!3864 = !DILocalVariable(name: "task", arg: 1, scope: !3862, file: !315, line: 1238, type: !3576)
!3865 = !DILocalVariable(name: "w", scope: !3862, file: !315, line: 1239, type: !3593)
!3866 = !DILocalVariable(name: "cur", scope: !3862, file: !315, line: 1240, type: !2763)
!3867 = !DILocalVariable(name: "def", scope: !3862, file: !315, line: 1241, type: !117)
!3868 = !DILocation(line: 0, scope: !3862)
!3869 = !DILocation(line: 1239, column: 44, scope: !3862)
!3870 = !DILocation(line: 1239, column: 44, scope: !3862, atomGroup: 1, atomRank: 2)
!3871 = !DILocation(line: 1240, column: 43, scope: !3862, atomGroup: 2, atomRank: 2)
!3872 = !DILocation(line: 1241, column: 46, scope: !3862)
!3873 = !DILocation(line: 1241, column: 46, scope: !3862, atomGroup: 3, atomRank: 2)
!3874 = !DILocation(line: 1243, column: 42, scope: !3875)
!3875 = distinct !DILexicalBlock(scope: !3862, file: !315, line: 1243, column: 9)
!3876 = !DILocation(line: 1243, column: 52, scope: !3875)
!3877 = !DILocation(line: 1243, column: 49, scope: !3875)
!3878 = !DILocation(line: 1243, column: 10, scope: !3875)
!3879 = !DILocation(line: 1243, column: 10, scope: !3875, atomGroup: 4, atomRank: 2)
!3880 = !DILocation(line: 1243, column: 9, scope: !3875, atomGroup: 4, atomRank: 1)
!3881 = !DILocation(line: 1244, column: 22, scope: !3882)
!3882 = distinct !DILexicalBlock(scope: !3883, file: !315, line: 1244, column: 13)
!3883 = distinct !DILexicalBlock(scope: !3875, file: !315, line: 1243, column: 59)
!3884 = !DILocation(line: 1244, column: 22, scope: !3882, atomGroup: 5, atomRank: 2)
!3885 = !DILocation(line: 1244, column: 22, scope: !3882, atomGroup: 5, atomRank: 1)
!3886 = !DILocation(line: 1245, column: 20, scope: !3887)
!3887 = distinct !DILexicalBlock(scope: !3888, file: !315, line: 1245, column: 17)
!3888 = distinct !DILexicalBlock(scope: !3882, file: !315, line: 1244, column: 31)
!3889 = !DILocation(line: 1245, column: 30, scope: !3887, atomGroup: 6, atomRank: 2)
!3890 = !DILocation(line: 1245, column: 30, scope: !3887, atomGroup: 6, atomRank: 1)
!3891 = !DILocation(line: 1246, column: 30, scope: !3892)
!3892 = distinct !DILexicalBlock(scope: !3893, file: !315, line: 1246, column: 21)
!3893 = distinct !DILexicalBlock(scope: !3887, file: !315, line: 1245, column: 41)
!3894 = !DILocation(line: 1246, column: 30, scope: !3892, atomGroup: 7, atomRank: 2)
!3895 = !DILocation(line: 1246, column: 30, scope: !3892, atomGroup: 7, atomRank: 1)
!3896 = !DILocation(line: 1247, column: 24, scope: !3897)
!3897 = distinct !DILexicalBlock(scope: !3892, file: !315, line: 1246, column: 39)
!3898 = !DILocation(line: 1247, column: 31, scope: !3897)
!3899 = !DILocation(line: 1247, column: 31, scope: !3897, atomGroup: 8, atomRank: 2)
!3900 = !DILocation(line: 1247, column: 31, scope: !3897, atomGroup: 8, atomRank: 1)
!3901 = !DILocation(line: 1248, column: 35, scope: !3902, atomGroup: 9, atomRank: 2)
!3902 = distinct !DILexicalBlock(scope: !3897, file: !315, line: 1248, column: 25)
!3903 = !DILocation(line: 1248, column: 35, scope: !3902, atomGroup: 9, atomRank: 1)
!3904 = !DILocation(line: 1249, column: 35, scope: !3905, atomGroup: 10, atomRank: 1)
!3905 = distinct !DILexicalBlock(scope: !3902, file: !315, line: 1248, column: 46)
!3906 = !DILocation(line: 1251, column: 21, scope: !3905)
!3907 = !DILocation(line: 1252, column: 31, scope: !3908)
!3908 = distinct !DILexicalBlock(scope: !3892, file: !315, line: 1252, column: 28)
!3909 = !DILocation(line: 1252, column: 37, scope: !3908, atomGroup: 12, atomRank: 2)
!3910 = !DILocation(line: 1252, column: 37, scope: !3908, atomGroup: 12, atomRank: 1)
!3911 = !DILocation(line: 0, scope: !3892)
!3912 = !DILocation(line: 1257, column: 16, scope: !3913)
!3913 = distinct !DILexicalBlock(scope: !3883, file: !315, line: 1257, column: 13)
!3914 = !DILocation(line: 1257, column: 27, scope: !3913, atomGroup: 14, atomRank: 2)
!3915 = !DILocation(line: 1257, column: 27, scope: !3913, atomGroup: 14, atomRank: 1)
!3916 = !DILocation(line: 1258, column: 20, scope: !3917)
!3917 = distinct !DILexicalBlock(scope: !3918, file: !315, line: 1258, column: 17)
!3918 = distinct !DILexicalBlock(scope: !3913, file: !315, line: 1257, column: 38)
!3919 = !DILocation(line: 1258, column: 30, scope: !3917, atomGroup: 15, atomRank: 2)
!3920 = !DILocation(line: 1258, column: 30, scope: !3917, atomGroup: 15, atomRank: 1)
!3921 = !DILocation(line: 1259, column: 32, scope: !3922)
!3922 = distinct !DILexicalBlock(scope: !3923, file: !315, line: 1259, column: 21)
!3923 = distinct !DILexicalBlock(scope: !3917, file: !315, line: 1258, column: 41)
!3924 = !DILocation(line: 1259, column: 32, scope: !3922, atomGroup: 16, atomRank: 2)
!3925 = !DILocation(line: 1259, column: 41, scope: !3922, atomGroup: 16, atomRank: 1)
!3926 = !DILocation(line: 1259, column: 47, scope: !3922)
!3927 = !DILocation(line: 1259, column: 57, scope: !3922, atomGroup: 17, atomRank: 2)
!3928 = !DILocation(line: 1259, column: 66, scope: !3922, atomGroup: 17, atomRank: 1)
!3929 = !DILocation(line: 1259, column: 72, scope: !3922)
!3930 = !DILocation(line: 1259, column: 79, scope: !3922, atomGroup: 18, atomRank: 2)
!3931 = !DILocation(line: 1259, column: 66, scope: !3922, atomGroup: 18, atomRank: 1)
!3932 = !DILocation(line: 1260, column: 34, scope: !3933)
!3933 = distinct !DILexicalBlock(scope: !3922, file: !315, line: 1259, column: 89)
!3934 = !DILocation(line: 1260, column: 21, scope: !3933)
!3935 = !DILocation(line: 1261, column: 17, scope: !3933)
!3936 = !DILocation(line: 1263, column: 30, scope: !3937, atomGroup: 19, atomRank: 2)
!3937 = distinct !DILexicalBlock(scope: !3917, file: !315, line: 1262, column: 20)
!3938 = !DILocation(line: 1263, column: 30, scope: !3937, atomGroup: 19, atomRank: 1)
!3939 = !DILocation(line: 1265, column: 193, scope: !3918)
!3940 = !DILocation(line: 1265, column: 13, scope: !3918)
!3941 = !DILocation(line: 1266, column: 23, scope: !3942)
!3942 = distinct !DILexicalBlock(scope: !3918, file: !315, line: 1266, column: 17)
!3943 = !DILocation(line: 1266, column: 29, scope: !3942)
!3944 = !DILocation(line: 1266, column: 29, scope: !3942, atomGroup: 20, atomRank: 2)
!3945 = !DILocation(line: 1266, column: 34, scope: !3942, atomGroup: 20, atomRank: 1)
!3946 = !DILocation(line: 1266, column: 40, scope: !3942)
!3947 = !DILocation(line: 1266, column: 54, scope: !3942)
!3948 = !DILocation(line: 1266, column: 48, scope: !3942, atomGroup: 21, atomRank: 2)
!3949 = !DILocation(line: 1266, column: 34, scope: !3942, atomGroup: 21, atomRank: 1)
!3950 = !DILocation(line: 1267, column: 17, scope: !3951)
!3951 = distinct !DILexicalBlock(scope: !3942, file: !315, line: 1266, column: 62)
!3952 = !DILocation(line: 1268, column: 28, scope: !3951)
!3953 = !DILocation(line: 1268, column: 28, scope: !3951, atomGroup: 22, atomRank: 2)
!3954 = !DILocation(line: 1268, column: 28, scope: !3951, atomGroup: 22, atomRank: 1)
!3955 = !DILocation(line: 1269, column: 24, scope: !3956)
!3956 = distinct !DILexicalBlock(scope: !3951, file: !315, line: 1269, column: 21)
!3957 = !DILocation(line: 1269, column: 31, scope: !3956, atomGroup: 23, atomRank: 2)
!3958 = !DILocation(line: 1269, column: 31, scope: !3956, atomGroup: 23, atomRank: 1)
!3959 = !DILocation(line: 1270, column: 213, scope: !3960)
!3960 = distinct !DILexicalBlock(scope: !3956, file: !315, line: 1269, column: 46)
!3961 = !DILocation(line: 1270, column: 21, scope: !3960)
!3962 = !DILocation(line: 1271, column: 17, scope: !3960)
!3963 = !DILocation(line: 1273, column: 22, scope: !3964)
!3964 = distinct !DILexicalBlock(scope: !3918, file: !315, line: 1273, column: 17)
!3965 = !DILocation(line: 1273, column: 28, scope: !3964)
!3966 = !DILocation(line: 1273, column: 28, scope: !3964, atomGroup: 24, atomRank: 2)
!3967 = !DILocation(line: 1273, column: 17, scope: !3964, atomGroup: 24, atomRank: 1)
!3968 = !DILocation(line: 1274, column: 20, scope: !3969)
!3969 = distinct !DILexicalBlock(scope: !3964, file: !315, line: 1273, column: 38)
!3970 = !DILocation(line: 1274, column: 25, scope: !3969)
!3971 = !DILocation(line: 1274, column: 25, scope: !3969, atomGroup: 25, atomRank: 2)
!3972 = !DILocation(line: 1274, column: 25, scope: !3969, atomGroup: 25, atomRank: 1)
!3973 = !DILocation(line: 1275, column: 29, scope: !3974, atomGroup: 26, atomRank: 2)
!3974 = distinct !DILexicalBlock(scope: !3969, file: !315, line: 1275, column: 21)
!3975 = !DILocation(line: 1275, column: 29, scope: !3974, atomGroup: 26, atomRank: 1)
!3976 = !DILocation(line: 1276, column: 30, scope: !3977, atomGroup: 27, atomRank: 2)
!3977 = distinct !DILexicalBlock(scope: !3974, file: !315, line: 1275, column: 40)
!3978 = !DILocation(line: 1276, column: 30, scope: !3977, atomGroup: 27, atomRank: 1)
!3979 = !DILocation(line: 1277, column: 28, scope: !3980)
!3980 = distinct !DILexicalBlock(scope: !3977, file: !315, line: 1277, column: 25)
!3981 = !DILocation(line: 1277, column: 39, scope: !3980, atomGroup: 28, atomRank: 2)
!3982 = !DILocation(line: 1277, column: 39, scope: !3980, atomGroup: 28, atomRank: 1)
!3983 = !DILocation(line: 1278, column: 34, scope: !3984, atomGroup: 29, atomRank: 2)
!3984 = distinct !DILexicalBlock(scope: !3980, file: !315, line: 1277, column: 49)
!3985 = !DILocation(line: 1278, column: 34, scope: !3984, atomGroup: 29, atomRank: 1)
!3986 = !DILocation(line: 1279, column: 21, scope: !3984)
!3987 = !DILocation(line: 1283, column: 27, scope: !3988, atomGroup: 30, atomRank: 2)
!3988 = distinct !DILexicalBlock(scope: !3913, file: !315, line: 1282, column: 16)
!3989 = !DILocation(line: 1283, column: 27, scope: !3988, atomGroup: 30, atomRank: 1)
!3990 = !DILocation(line: 1285, column: 17, scope: !3991)
!3991 = distinct !DILexicalBlock(scope: !3883, file: !315, line: 1285, column: 13)
!3992 = !DILocation(line: 1285, column: 23, scope: !3991)
!3993 = !DILocation(line: 1285, column: 23, scope: !3991, atomGroup: 31, atomRank: 2)
!3994 = !DILocation(line: 1285, column: 32, scope: !3991, atomGroup: 31, atomRank: 1)
!3995 = !DILocation(line: 1285, column: 38, scope: !3991)
!3996 = !DILocation(line: 1285, column: 48, scope: !3991, atomGroup: 32, atomRank: 2)
!3997 = !DILocation(line: 1285, column: 32, scope: !3991, atomGroup: 32, atomRank: 1)
!3998 = !DILocation(line: 1286, column: 26, scope: !3999, atomGroup: 33, atomRank: 2)
!3999 = distinct !DILexicalBlock(scope: !3991, file: !315, line: 1285, column: 58)
!4000 = !DILocation(line: 1286, column: 26, scope: !3999, atomGroup: 33, atomRank: 1)
!4001 = !DILocation(line: 1287, column: 9, scope: !3999)
!4002 = !DILocation(line: 1289, column: 12, scope: !4003)
!4003 = distinct !DILexicalBlock(scope: !3862, file: !315, line: 1289, column: 9)
!4004 = !DILocation(line: 1289, column: 18, scope: !4003)
!4005 = !DILocation(line: 1289, column: 18, scope: !4003, atomGroup: 34, atomRank: 2)
!4006 = !DILocation(line: 1289, column: 18, scope: !4003, atomGroup: 34, atomRank: 1)
!4007 = !DILocation(line: 1290, column: 9, scope: !4008)
!4008 = distinct !DILexicalBlock(scope: !4003, file: !315, line: 1289, column: 27)
!4009 = !DILocation(line: 1291, column: 5, scope: !4008)
!4010 = !DILocation(line: 1292, column: 197, scope: !4011)
!4011 = distinct !DILexicalBlock(scope: !4003, file: !315, line: 1291, column: 12)
!4012 = !DILocation(line: 0, scope: !590, inlinedAt: !4013)
!4013 = distinct !DILocation(line: 1292, column: 9, scope: !4011)
!4014 = !DILocation(line: 50, column: 19, scope: !598, inlinedAt: !4013)
!4015 = !DILocation(line: 50, column: 24, scope: !598, inlinedAt: !4013)
!4016 = !DILocation(line: 50, column: 50, scope: !598, inlinedAt: !4013)
!4017 = !DILocation(line: 50, column: 39, scope: !598, inlinedAt: !4013)
!4018 = !DILocation(line: 50, column: 33, scope: !598, inlinedAt: !4013)
!4019 = !DILocation(line: 50, column: 33, scope: !598, inlinedAt: !4013, atomGroup: 1, atomRank: 2)
!4020 = !DILocation(line: 0, scope: !598, inlinedAt: !4013)
!4021 = !DILocation(line: 50, column: 9, scope: !598, inlinedAt: !4013, atomGroup: 1, atomRank: 1)
!4022 = !DILocation(line: 51, column: 40, scope: !607, inlinedAt: !4013)
!4023 = !DILocation(line: 51, column: 19, scope: !607, inlinedAt: !4013, atomGroup: 2, atomRank: 2)
!4024 = !DILocation(line: 51, column: 17, scope: !607, inlinedAt: !4013, atomGroup: 2, atomRank: 1)
!4025 = !DILocation(line: 52, column: 45, scope: !607, inlinedAt: !4013)
!4026 = !DILocation(line: 52, column: 25, scope: !607, inlinedAt: !4013)
!4027 = !DILocation(line: 52, column: 51, scope: !607, inlinedAt: !4013)
!4028 = !DILocation(line: 52, column: 17, scope: !607, inlinedAt: !4013)
!4029 = !DILocation(line: 52, column: 17, scope: !607, inlinedAt: !4013, atomGroup: 3, atomRank: 2)
!4030 = !DILocation(line: 52, column: 17, scope: !607, inlinedAt: !4013, atomGroup: 3, atomRank: 1)
!4031 = !DILocation(line: 53, column: 17, scope: !607, inlinedAt: !4013)
!4032 = !DILocation(line: 53, column: 34, scope: !607, inlinedAt: !4013)
!4033 = !DILocation(line: 53, column: 9, scope: !607, inlinedAt: !4013)
!4034 = !DILocation(line: 53, column: 47, scope: !607, inlinedAt: !4013, atomGroup: 4, atomRank: 1)
!4035 = !DILocation(line: 54, column: 48, scope: !607, inlinedAt: !4013)
!4036 = !DILocation(line: 54, column: 37, scope: !607, inlinedAt: !4013)
!4037 = !DILocation(line: 54, column: 17, scope: !607, inlinedAt: !4013)
!4038 = !DILocation(line: 54, column: 22, scope: !607, inlinedAt: !4013)
!4039 = !DILocation(line: 54, column: 31, scope: !607, inlinedAt: !4013)
!4040 = !DILocation(line: 54, column: 31, scope: !607, inlinedAt: !4013, atomGroup: 5, atomRank: 2)
!4041 = !DILocation(line: 54, column: 31, scope: !607, inlinedAt: !4013, atomGroup: 5, atomRank: 1)
!4042 = !DILocation(line: 55, column: 5, scope: !607, inlinedAt: !4013)
!4043 = !DILocation(line: 56, column: 19, scope: !629, inlinedAt: !4013)
!4044 = !DILocation(line: 56, column: 52, scope: !629, inlinedAt: !4013, atomGroup: 6, atomRank: 2)
!4045 = !DILocation(line: 56, column: 17, scope: !629, inlinedAt: !4013, atomGroup: 6, atomRank: 1)
!4046 = !DILocation(line: 1294, column: 1, scope: !3862, atomGroup: 35, atomRank: 1)
!4047 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !2904, file: !2904, line: 67, type: !4048, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4048 = !DISubroutineType(types: !4049)
!4049 = !{!76, !76, !76}
!4050 = !DISubprogram(name: "BtlTask_SetDead", scope: !2904, file: !2904, line: 66, type: !3827, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4051 = distinct !DISubprogram(name: "EftPtcl_PostUpdate", scope: !315, file: !315, line: 1297, type: !3827, scopeLine: 1297, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4052, keyInstructions: true)
!4052 = !{!4053}
!4053 = !DILocalVariable(name: "task", arg: 1, scope: !4051, file: !315, line: 1297, type: !3576)
!4054 = !DILocation(line: 0, scope: !4051)
!4055 = !DILocation(line: 1298, column: 1, scope: !4051, atomGroup: 1, atomRank: 1)
!4056 = distinct !DISubprogram(name: "EftPtcl_Reset", scope: !315, file: !315, line: 1301, type: !3827, scopeLine: 1301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4057, keyInstructions: true)
!4057 = !{!4058}
!4058 = !DILocalVariable(name: "task", arg: 1, scope: !4056, file: !315, line: 1301, type: !3576)
!4059 = !DILocation(line: 0, scope: !4056)
!4060 = !DILocation(line: 1302, column: 5, scope: !4056)
!4061 = !DILocation(line: 1303, column: 1, scope: !4056, atomGroup: 1, atomRank: 1)
!4062 = distinct !DISubprogram(name: "EftPtcl_Draw", scope: !315, file: !315, line: 1306, type: !3827, scopeLine: 1306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4063, keyInstructions: true)
!4063 = !{!4064, !4065, !4066}
!4064 = !DILocalVariable(name: "task", arg: 1, scope: !4062, file: !315, line: 1306, type: !3576)
!4065 = !DILocalVariable(name: "w", scope: !4062, file: !315, line: 1307, type: !3593)
!4066 = !DILocalVariable(name: "def", scope: !4062, file: !315, line: 1308, type: !117)
!4067 = !DILocation(line: 0, scope: !4062)
!4068 = !DILocation(line: 1307, column: 44, scope: !4062)
!4069 = !DILocation(line: 1307, column: 44, scope: !4062, atomGroup: 1, atomRank: 2)
!4070 = !DILocation(line: 1308, column: 46, scope: !4062)
!4071 = !DILocation(line: 1308, column: 46, scope: !4062, atomGroup: 2, atomRank: 2)
!4072 = !DILocation(line: 1310, column: 40, scope: !4073)
!4073 = distinct !DILexicalBlock(scope: !4062, file: !315, line: 1310, column: 9)
!4074 = !DILocation(line: 1310, column: 50, scope: !4073)
!4075 = !DILocation(line: 1310, column: 47, scope: !4073)
!4076 = !DILocation(line: 1310, column: 9, scope: !4073)
!4077 = !DILocation(line: 1310, column: 9, scope: !4073, atomGroup: 3, atomRank: 2)
!4078 = !DILocation(line: 1310, column: 9, scope: !4073, atomGroup: 3, atomRank: 1)
!4079 = !DILocation(line: 1313, column: 13, scope: !4080)
!4080 = distinct !DILexicalBlock(scope: !4062, file: !315, line: 1313, column: 9)
!4081 = !DILocation(line: 1313, column: 19, scope: !4080)
!4082 = !DILocation(line: 1313, column: 19, scope: !4080, atomGroup: 5, atomRank: 2)
!4083 = !DILocation(line: 1313, column: 28, scope: !4080, atomGroup: 5, atomRank: 1)
!4084 = !DILocation(line: 1313, column: 61, scope: !4080)
!4085 = !DILocation(line: 1313, column: 32, scope: !4080)
!4086 = !DILocation(line: 1313, column: 32, scope: !4080, atomGroup: 6, atomRank: 2)
!4087 = !DILocation(line: 1313, column: 28, scope: !4080, atomGroup: 6, atomRank: 1)
!4088 = !DILocation(line: 1316, column: 5, scope: !4062)
!4089 = !DILocation(line: 1317, column: 21, scope: !4062)
!4090 = !DILocation(line: 1317, column: 34, scope: !4062)
!4091 = !DILocation(line: 1317, column: 20, scope: !4062)
!4092 = !DILocation(line: 1317, column: 5, scope: !4062)
!4093 = !DILocation(line: 1318, column: 18, scope: !4062)
!4094 = !DILocation(line: 1318, column: 18, scope: !4062, atomGroup: 8, atomRank: 3)
!4095 = !DILocation(line: 1318, column: 5, scope: !4062, atomGroup: 8, atomRank: 1)
!4096 = !DILocation(line: 1320, column: 18, scope: !4097)
!4097 = distinct !DILexicalBlock(scope: !4098, file: !315, line: 1320, column: 13)
!4098 = distinct !DILexicalBlock(scope: !4062, file: !315, line: 1318, column: 25)
!4099 = !DILocation(line: 1320, column: 24, scope: !4097)
!4100 = !DILocation(line: 1320, column: 24, scope: !4097, atomGroup: 9, atomRank: 2)
!4101 = !DILocation(line: 0, scope: !4097)
!4102 = !DILocation(line: 1320, column: 24, scope: !4097, atomGroup: 9, atomRank: 1)
!4103 = !DILocation(line: 1321, column: 13, scope: !4104)
!4104 = distinct !DILexicalBlock(scope: !4097, file: !315, line: 1320, column: 29)
!4105 = !DILocation(line: 1322, column: 9, scope: !4104)
!4106 = !DILocation(line: 1323, column: 13, scope: !4107)
!4107 = distinct !DILexicalBlock(scope: !4097, file: !315, line: 1322, column: 16)
!4108 = !DILocation(line: 1327, column: 29, scope: !4098)
!4109 = !DILocation(line: 1327, column: 9, scope: !4098)
!4110 = !DILocation(line: 1328, column: 9, scope: !4098, atomGroup: 11, atomRank: 1)
!4111 = !DILocation(line: 1330, column: 29, scope: !4098)
!4112 = !DILocation(line: 1330, column: 9, scope: !4098)
!4113 = !DILocation(line: 1331, column: 9, scope: !4098, atomGroup: 12, atomRank: 1)
!4114 = !DILocation(line: 1333, column: 5, scope: !4062)
!4115 = !DILocation(line: 1334, column: 1, scope: !4062)
!4116 = !DILocation(line: 1334, column: 1, scope: !4062, atomGroup: 13, atomRank: 1)
!4117 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !2904, file: !2904, line: 68, type: !4048, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4118 = !DISubprogram(name: "BtlScene_IsCharInView", scope: !2904, file: !2904, line: 69, type: !4119, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4119 = !DISubroutineType(types: !4120)
!4120 = !{!76, !76}
!4121 = !DISubprogram(name: "Vu0Cur_Push", scope: !2904, file: !2904, line: 45, type: !4122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4122 = !DISubroutineType(types: !4123)
!4123 = !{null}
!4124 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !2904, file: !2904, line: 47, type: !4125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4125 = !DISubroutineType(types: !4126)
!4126 = !{null, !295}
!4127 = !DISubprogram(name: "Vu0Cur_Pop", scope: !2904, file: !2904, line: 46, type: !4122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4128 = distinct !DISubprogram(name: "EftPtclMgr_Init", scope: !315, file: !315, line: 1337, type: !3827, scopeLine: 1337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4129, keyInstructions: true)
!4129 = !{!4130, !4131, !4133, !4134, !4136}
!4130 = !DILocalVariable(name: "task", arg: 1, scope: !4128, file: !315, line: 1337, type: !3576)
!4131 = !DILocalVariable(name: "__r2l5", scope: !4132, file: !315, line: 1338, type: !5)
!4132 = distinct !DILexicalBlock(scope: !4128, file: !315, line: 1338, column: 68)
!4133 = !DILocalVariable(name: "__r2l6", scope: !4132, file: !315, line: 1338, type: !76)
!4134 = !DILocalVariable(name: "__r2l7", scope: !4135, file: !315, line: 1340, type: !5)
!4135 = distinct !DILexicalBlock(scope: !4128, file: !315, line: 1340, column: 74)
!4136 = !DILocalVariable(name: "__r2l8", scope: !4135, file: !315, line: 1340, type: !76)
!4137 = !DILocation(line: 0, scope: !4128)
!4138 = !DILocation(line: 0, scope: !4132)
!4139 = !DILocation(line: 1338, column: 135, scope: !4132, atomGroup: 3, atomRank: 2)
!4140 = !DILocation(line: 1338, column: 158, scope: !4132, atomGroup: 1, atomRank: 2)
!4141 = !DILocation(line: 1338, column: 67, scope: !4128, atomGroup: 1, atomRank: 2)
!4142 = !DILocation(line: 1338, column: 65, scope: !4128, atomGroup: 1, atomRank: 1)
!4143 = !DILocation(line: 1339, column: 5, scope: !4128)
!4144 = !DILocation(line: 0, scope: !4135)
!4145 = !DILocation(line: 1340, column: 144, scope: !4135, atomGroup: 6, atomRank: 2)
!4146 = !DILocation(line: 1340, column: 167, scope: !4135, atomGroup: 4, atomRank: 2)
!4147 = !DILocation(line: 1340, column: 73, scope: !4128, atomGroup: 4, atomRank: 2)
!4148 = !DILocation(line: 1340, column: 6, scope: !4128)
!4149 = !DILocation(line: 1340, column: 66, scope: !4128)
!4150 = !DILocation(line: 1340, column: 71, scope: !4128, atomGroup: 4, atomRank: 1)
!4151 = !DILocation(line: 1341, column: 13, scope: !4128)
!4152 = !DILocation(line: 1341, column: 73, scope: !4128)
!4153 = !DILocation(line: 1341, column: 12, scope: !4128)
!4154 = !DILocation(line: 1341, column: 5, scope: !4128)
!4155 = !DILocation(line: 1342, column: 25, scope: !4128)
!4156 = !DILocation(line: 1342, column: 23, scope: !4128)
!4157 = !DILocation(line: 1342, column: 5, scope: !4128)
!4158 = !DILocation(line: 1343, column: 20, scope: !4128, atomGroup: 7, atomRank: 3)
!4159 = !DILocation(line: 1343, column: 20, scope: !4128, atomGroup: 7, atomRank: 2)
!4160 = !DILocation(line: 1343, column: 18, scope: !4128, atomGroup: 7, atomRank: 1)
!4161 = !DILocation(line: 1344, column: 1, scope: !4128, atomGroup: 8, atomRank: 1)
!4162 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !2904, file: !2904, line: 61, type: !2236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4163 = !DISubprogram(name: "BtlPool_Alloc", scope: !2904, file: !2904, line: 62, type: !4164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4164 = !DISubroutineType(types: !4165)
!4165 = !{!299, !76, !76}
!4166 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !2904, file: !2904, line: 40, type: !4125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4167 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !2904, file: !2904, line: 64, type: !4168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4168 = !DISubroutineType(types: !4169)
!4169 = !{!299, !3576, !76, !76}
!4170 = distinct !DISubprogram(name: "EftPtclMgr_Term", scope: !315, file: !315, line: 1347, type: !3827, scopeLine: 1347, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4171, keyInstructions: true)
!4171 = !{!4172, !4173, !4175, !4176, !4178}
!4172 = !DILocalVariable(name: "task", arg: 1, scope: !4170, file: !315, line: 1347, type: !3576)
!4173 = !DILocalVariable(name: "__r2l9", scope: !4174, file: !315, line: 1348, type: !51)
!4174 = distinct !DILexicalBlock(scope: !4170, file: !315, line: 1348, column: 6)
!4175 = !DILocalVariable(name: "__r2l10", scope: !4174, file: !315, line: 1348, type: !76)
!4176 = !DILocalVariable(name: "__r2l11", scope: !4177, file: !315, line: 1349, type: !26)
!4177 = distinct !DILexicalBlock(scope: !4170, file: !315, line: 1349, column: 6)
!4178 = !DILocalVariable(name: "__r2l12", scope: !4177, file: !315, line: 1349, type: !76)
!4179 = !DILocation(line: 0, scope: !4170)
!4180 = !DILocation(line: 1348, column: 31, scope: !4174)
!4181 = !DILocation(line: 1348, column: 91, scope: !4174)
!4182 = !DILocation(line: 1348, column: 91, scope: !4174, atomGroup: 1, atomRank: 2)
!4183 = !DILocation(line: 0, scope: !4174)
!4184 = !DILocation(line: 1348, column: 121, scope: !4174, atomGroup: 2, atomRank: 2)
!4185 = !DILocation(line: 1348, column: 166, scope: !4174)
!4186 = !DILocation(line: 1348, column: 144, scope: !4174)
!4187 = !DILocation(line: 1349, column: 32, scope: !4177, atomGroup: 3, atomRank: 2)
!4188 = !DILocation(line: 0, scope: !4177)
!4189 = !DILocation(line: 1349, column: 116, scope: !4177, atomGroup: 4, atomRank: 2)
!4190 = !DILocation(line: 1349, column: 161, scope: !4177)
!4191 = !DILocation(line: 1349, column: 139, scope: !4177)
!4192 = !DILocation(line: 1350, column: 65, scope: !4170, atomGroup: 5, atomRank: 1)
!4193 = !DILocation(line: 1351, column: 1, scope: !4170, atomGroup: 6, atomRank: 1)
!4194 = !DISubprogram(name: "BtlPool_Free", scope: !2904, file: !2904, line: 63, type: !4195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4195 = !DISubroutineType(types: !4196)
!4196 = !{null, !76, !299}
!4197 = distinct !DISubprogram(name: "EftPtclMgr_Update", scope: !315, file: !315, line: 1354, type: !3827, scopeLine: 1354, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4198, keyInstructions: true)
!4198 = !{!4199}
!4199 = !DILocalVariable(name: "task", arg: 1, scope: !4197, file: !315, line: 1354, type: !3576)
!4200 = !DILocation(line: 0, scope: !4197)
!4201 = !DILocation(line: 1355, column: 1, scope: !4197, atomGroup: 1, atomRank: 1)
!4202 = distinct !DISubprogram(name: "EftPtclMgr_Reset", scope: !315, file: !315, line: 1358, type: !3827, scopeLine: 1358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4203, keyInstructions: true)
!4203 = !{!4204}
!4204 = !DILocalVariable(name: "task", arg: 1, scope: !4202, file: !315, line: 1358, type: !3576)
!4205 = !DILocation(line: 0, scope: !4202)
!4206 = !DILocation(line: 1359, column: 1, scope: !4202, atomGroup: 1, atomRank: 1)
!4207 = distinct !DISubprogram(name: "EftPtcl_Create", scope: !315, file: !315, line: 1362, type: !4208, scopeLine: 1362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4210, keyInstructions: true)
!4208 = !DISubroutineType(types: !4209)
!4209 = !{!3576, !3588}
!4210 = !{!4211, !4212}
!4211 = !DILocalVariable(name: "arg", arg: 1, scope: !4207, file: !315, line: 1362, type: !3588)
!4212 = !DILocalVariable(name: "a", scope: !4207, file: !315, line: 1363, type: !105)
!4213 = distinct !DIAssignID()
!4214 = !DILocation(line: 0, scope: !4207)
!4215 = !DILocation(line: 1363, column: 5, scope: !4207)
!4216 = !DILocation(line: 1363, column: 20, scope: !4207, atomGroup: 1, atomRank: 1)
!4217 = distinct !DIAssignID()
!4218 = !DILocation(line: 1365, column: 32, scope: !4207)
!4219 = !DILocation(line: 1365, column: 12, scope: !4207, atomGroup: 3, atomRank: 2)
!4220 = !DILocation(line: 1366, column: 1, scope: !4207)
!4221 = !DILocation(line: 1365, column: 5, scope: !4207, atomGroup: 3, atomRank: 1)
!4222 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !2904, file: !2904, line: 65, type: !4223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4223 = !DISubroutineType(types: !4224)
!4224 = !{!3576, !299, !299, !299}
!4225 = distinct !DISubprogram(name: "EftPtcl_Stop", scope: !315, file: !315, line: 1369, type: !4226, scopeLine: 1369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4228, keyInstructions: true)
!4226 = !DISubroutineType(types: !4227)
!4227 = !{!76, !3576}
!4228 = !{!4229, !4230}
!4229 = !DILocalVariable(name: "task", arg: 1, scope: !4225, file: !315, line: 1369, type: !3576)
!4230 = !DILocalVariable(name: "w", scope: !4225, file: !315, line: 1370, type: !3593)
!4231 = !DILocation(line: 0, scope: !4225)
!4232 = !DILocation(line: 1372, column: 14, scope: !4233, atomGroup: 1, atomRank: 2)
!4233 = distinct !DILexicalBlock(scope: !4225, file: !315, line: 1372, column: 9)
!4234 = !DILocation(line: 1372, column: 14, scope: !4233, atomGroup: 1, atomRank: 1)
!4235 = !DILocation(line: 1375, column: 15, scope: !4236)
!4236 = distinct !DILexicalBlock(scope: !4225, file: !315, line: 1375, column: 9)
!4237 = !DILocation(line: 1375, column: 9, scope: !4236)
!4238 = !DILocation(line: 1375, column: 22, scope: !4236, atomGroup: 3, atomRank: 2)
!4239 = !DILocation(line: 1375, column: 22, scope: !4236, atomGroup: 3, atomRank: 1)
!4240 = !DILocation(line: 1378, column: 15, scope: !4225)
!4241 = !DILocation(line: 1378, column: 15, scope: !4225, atomGroup: 5, atomRank: 2)
!4242 = !DILocation(line: 1379, column: 14, scope: !4243)
!4243 = distinct !DILexicalBlock(scope: !4225, file: !315, line: 1379, column: 9)
!4244 = !DILocation(line: 1379, column: 20, scope: !4243)
!4245 = !DILocation(line: 1379, column: 20, scope: !4243, atomGroup: 6, atomRank: 2)
!4246 = !DILocation(line: 1379, column: 9, scope: !4243, atomGroup: 6, atomRank: 1)
!4247 = !DILocation(line: 1382, column: 14, scope: !4225, atomGroup: 8, atomRank: 2)
!4248 = !DILocation(line: 1382, column: 14, scope: !4225, atomGroup: 8, atomRank: 1)
!4249 = !DILocation(line: 1383, column: 12, scope: !4250)
!4250 = distinct !DILexicalBlock(scope: !4225, file: !315, line: 1383, column: 9)
!4251 = !DILocation(line: 1383, column: 23, scope: !4250, atomGroup: 9, atomRank: 2)
!4252 = !DILocation(line: 1383, column: 23, scope: !4250, atomGroup: 9, atomRank: 1)
!4253 = !DILocation(line: 1384, column: 18, scope: !4254, atomGroup: 10, atomRank: 2)
!4254 = distinct !DILexicalBlock(scope: !4250, file: !315, line: 1383, column: 33)
!4255 = !DILocation(line: 1384, column: 18, scope: !4254, atomGroup: 10, atomRank: 1)
!4256 = !DILocation(line: 1385, column: 5, scope: !4254)
!4257 = !DILocation(line: 1387, column: 1, scope: !4225, atomGroup: 12, atomRank: 1)
!4258 = distinct !DISubprogram(name: "EftPtcl_Kill", scope: !315, file: !315, line: 1390, type: !4226, scopeLine: 1390, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4259, keyInstructions: true)
!4259 = !{!4260, !4261}
!4260 = !DILocalVariable(name: "task", arg: 1, scope: !4258, file: !315, line: 1390, type: !3576)
!4261 = !DILocalVariable(name: "w", scope: !4258, file: !315, line: 1391, type: !3593)
!4262 = !DILocation(line: 0, scope: !4258)
!4263 = !DILocation(line: 1393, column: 14, scope: !4264, atomGroup: 1, atomRank: 2)
!4264 = distinct !DILexicalBlock(scope: !4258, file: !315, line: 1393, column: 9)
!4265 = !DILocation(line: 1393, column: 14, scope: !4264, atomGroup: 1, atomRank: 1)
!4266 = !DILocation(line: 1396, column: 15, scope: !4267)
!4267 = distinct !DILexicalBlock(scope: !4258, file: !315, line: 1396, column: 9)
!4268 = !DILocation(line: 1396, column: 9, scope: !4267)
!4269 = !DILocation(line: 1396, column: 22, scope: !4267, atomGroup: 3, atomRank: 2)
!4270 = !DILocation(line: 1396, column: 22, scope: !4267, atomGroup: 3, atomRank: 1)
!4271 = !DILocation(line: 1399, column: 15, scope: !4258)
!4272 = !DILocation(line: 1399, column: 15, scope: !4258, atomGroup: 5, atomRank: 2)
!4273 = !DILocation(line: 1400, column: 14, scope: !4274)
!4274 = distinct !DILexicalBlock(scope: !4258, file: !315, line: 1400, column: 9)
!4275 = !DILocation(line: 1400, column: 20, scope: !4274)
!4276 = !DILocation(line: 1400, column: 20, scope: !4274, atomGroup: 6, atomRank: 2)
!4277 = !DILocation(line: 1400, column: 9, scope: !4274, atomGroup: 6, atomRank: 1)
!4278 = !DILocation(line: 1403, column: 14, scope: !4258, atomGroup: 8, atomRank: 2)
!4279 = !DILocation(line: 1403, column: 14, scope: !4258, atomGroup: 8, atomRank: 1)
!4280 = !DILocation(line: 1404, column: 5, scope: !4258, atomGroup: 9, atomRank: 1)
!4281 = !DILocation(line: 1405, column: 1, scope: !4258, atomGroup: 10, atomRank: 1)
!4282 = distinct !DISubprogram(name: "EftPtcl_IsAlive", scope: !315, file: !315, line: 1408, type: !4226, scopeLine: 1408, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4283, keyInstructions: true)
!4283 = !{!4284, !4285}
!4284 = !DILocalVariable(name: "task", arg: 1, scope: !4282, file: !315, line: 1408, type: !3576)
!4285 = !DILocalVariable(name: "w", scope: !4282, file: !315, line: 1409, type: !3593)
!4286 = !DILocation(line: 0, scope: !4282)
!4287 = !DILocation(line: 1411, column: 14, scope: !4288, atomGroup: 1, atomRank: 2)
!4288 = distinct !DILexicalBlock(scope: !4282, file: !315, line: 1411, column: 9)
!4289 = !DILocation(line: 1411, column: 14, scope: !4288, atomGroup: 1, atomRank: 1)
!4290 = !DILocation(line: 1414, column: 15, scope: !4291)
!4291 = distinct !DILexicalBlock(scope: !4282, file: !315, line: 1414, column: 9)
!4292 = !DILocation(line: 1414, column: 9, scope: !4291)
!4293 = !DILocation(line: 1414, column: 22, scope: !4291, atomGroup: 3, atomRank: 2)
!4294 = !DILocation(line: 1414, column: 22, scope: !4291, atomGroup: 3, atomRank: 1)
!4295 = !DILocation(line: 1417, column: 15, scope: !4282)
!4296 = !DILocation(line: 1417, column: 15, scope: !4282, atomGroup: 5, atomRank: 2)
!4297 = !DILocation(line: 1418, column: 14, scope: !4298)
!4298 = distinct !DILexicalBlock(scope: !4282, file: !315, line: 1418, column: 9)
!4299 = !DILocation(line: 1418, column: 20, scope: !4298)
!4300 = !DILocation(line: 1422, column: 1, scope: !4282, atomGroup: 9, atomRank: 1)
!4301 = distinct !DISubprogram(name: "EftPtcl_SetPos", scope: !315, file: !315, line: 1425, type: !4302, scopeLine: 1425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4304, keyInstructions: true)
!4302 = !DISubroutineType(types: !4303)
!4303 = !{!76, !3576, !213}
!4304 = !{!4305, !4306, !4307}
!4305 = !DILocalVariable(name: "task", arg: 1, scope: !4301, file: !315, line: 1425, type: !3576)
!4306 = !DILocalVariable(name: "pos", arg: 2, scope: !4301, file: !315, line: 1425, type: !213)
!4307 = !DILocalVariable(name: "w", scope: !4301, file: !315, line: 1426, type: !3593)
!4308 = !DILocation(line: 0, scope: !4301)
!4309 = !DILocation(line: 1428, column: 14, scope: !4310, atomGroup: 1, atomRank: 2)
!4310 = distinct !DILexicalBlock(scope: !4301, file: !315, line: 1428, column: 9)
!4311 = !DILocation(line: 1428, column: 14, scope: !4310, atomGroup: 1, atomRank: 1)
!4312 = !DILocation(line: 1431, column: 15, scope: !4313)
!4313 = distinct !DILexicalBlock(scope: !4301, file: !315, line: 1431, column: 9)
!4314 = !DILocation(line: 1431, column: 9, scope: !4313)
!4315 = !DILocation(line: 1431, column: 22, scope: !4313, atomGroup: 3, atomRank: 2)
!4316 = !DILocation(line: 1431, column: 22, scope: !4313, atomGroup: 3, atomRank: 1)
!4317 = !DILocation(line: 1434, column: 15, scope: !4301)
!4318 = !DILocation(line: 1434, column: 15, scope: !4301, atomGroup: 5, atomRank: 2)
!4319 = !DILocation(line: 1435, column: 14, scope: !4320)
!4320 = distinct !DILexicalBlock(scope: !4301, file: !315, line: 1435, column: 9)
!4321 = !DILocation(line: 1435, column: 20, scope: !4320)
!4322 = !DILocation(line: 1435, column: 20, scope: !4320, atomGroup: 6, atomRank: 2)
!4323 = !DILocation(line: 1435, column: 9, scope: !4320, atomGroup: 6, atomRank: 1)
!4324 = !DILocation(line: 1438, column: 15, scope: !4301)
!4325 = !DILocation(line: 1438, column: 5, scope: !4301)
!4326 = !DILocation(line: 1439, column: 5, scope: !4301, atomGroup: 8, atomRank: 1)
!4327 = !DILocation(line: 1440, column: 1, scope: !4301, atomGroup: 9, atomRank: 1)
!4328 = !DISubprogram(name: "Vec3_Copy", scope: !2904, file: !2904, line: 50, type: !211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4329 = distinct !DISubprogram(name: "EftPtcl_Warp", scope: !315, file: !315, line: 1443, type: !4302, scopeLine: 1443, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4330, keyInstructions: true)
!4330 = !{!4331, !4332, !4333, !4334, !4335}
!4331 = !DILocalVariable(name: "task", arg: 1, scope: !4329, file: !315, line: 1443, type: !3576)
!4332 = !DILocalVariable(name: "pos", arg: 2, scope: !4329, file: !315, line: 1443, type: !213)
!4333 = !DILocalVariable(name: "w", scope: !4329, file: !315, line: 1444, type: !3593)
!4334 = !DILocalVariable(name: "link", scope: !4329, file: !315, line: 1445, type: !2820)
!4335 = !DILocalVariable(name: "p", scope: !4329, file: !315, line: 1446, type: !51)
!4336 = !DILocation(line: 0, scope: !4329)
!4337 = !DILocation(line: 1448, column: 14, scope: !4338, atomGroup: 1, atomRank: 2)
!4338 = distinct !DILexicalBlock(scope: !4329, file: !315, line: 1448, column: 9)
!4339 = !DILocation(line: 1448, column: 14, scope: !4338, atomGroup: 1, atomRank: 1)
!4340 = !DILocation(line: 1451, column: 15, scope: !4341)
!4341 = distinct !DILexicalBlock(scope: !4329, file: !315, line: 1451, column: 9)
!4342 = !DILocation(line: 1451, column: 9, scope: !4341)
!4343 = !DILocation(line: 1451, column: 22, scope: !4341, atomGroup: 3, atomRank: 2)
!4344 = !DILocation(line: 1451, column: 22, scope: !4341, atomGroup: 3, atomRank: 1)
!4345 = !DILocation(line: 1454, column: 15, scope: !4329)
!4346 = !DILocation(line: 1454, column: 15, scope: !4329, atomGroup: 5, atomRank: 2)
!4347 = !DILocation(line: 1455, column: 14, scope: !4348)
!4348 = distinct !DILexicalBlock(scope: !4329, file: !315, line: 1455, column: 9)
!4349 = !DILocation(line: 1455, column: 20, scope: !4348)
!4350 = !DILocation(line: 1455, column: 20, scope: !4348, atomGroup: 6, atomRank: 2)
!4351 = !DILocation(line: 1455, column: 9, scope: !4348, atomGroup: 6, atomRank: 1)
!4352 = !DILocation(line: 1458, column: 15, scope: !4329)
!4353 = !DILocation(line: 1458, column: 5, scope: !4329)
!4354 = !DILocation(line: 1459, column: 16, scope: !4329, atomGroup: 8, atomRank: 2)
!4355 = !DILocation(line: 1460, column: 12, scope: !4329)
!4356 = !DILocation(line: 1460, column: 18, scope: !4329, atomGroup: 318, atomRank: 1)
!4357 = !DILocation(line: 1460, column: 5, scope: !4329, atomGroup: 319, atomRank: 1)
!4358 = !DILocation(line: 1462, column: 18, scope: !4359)
!4359 = distinct !DILexicalBlock(scope: !4360, file: !315, line: 1462, column: 13)
!4360 = distinct !DILexicalBlock(scope: !4329, file: !315, line: 1460, column: 24)
!4361 = !DILocation(line: 1462, column: 24, scope: !4359)
!4362 = !DILocation(line: 1462, column: 24, scope: !4359, atomGroup: 12, atomRank: 2)
!4363 = !DILocation(line: 0, scope: !4359)
!4364 = !DILocation(line: 1462, column: 13, scope: !4359, atomGroup: 12, atomRank: 1)
!4365 = !DILocation(line: 1463, column: 189, scope: !4366)
!4366 = distinct !DILexicalBlock(scope: !4359, file: !315, line: 1462, column: 34)
!4367 = !DILocation(line: 1463, column: 185, scope: !4366)
!4368 = !DILocation(line: 1463, column: 13, scope: !4366)
!4369 = !DILocation(line: 1464, column: 189, scope: !4366)
!4370 = !DILocation(line: 1464, column: 185, scope: !4366)
!4371 = !DILocation(line: 1464, column: 13, scope: !4366)
!4372 = !DILocation(line: 1465, column: 9, scope: !4366)
!4373 = !DILocation(line: 1466, column: 189, scope: !4374)
!4374 = distinct !DILexicalBlock(scope: !4359, file: !315, line: 1465, column: 16)
!4375 = !DILocation(line: 1466, column: 185, scope: !4374)
!4376 = !DILocation(line: 1466, column: 13, scope: !4374)
!4377 = !DILocation(line: 1467, column: 207, scope: !4374)
!4378 = !DILocation(line: 1467, column: 203, scope: !4374)
!4379 = !DILocation(line: 1467, column: 13, scope: !4374)
!4380 = !DILocation(line: 1469, column: 20, scope: !4360, atomGroup: 13, atomRank: 2)
!4381 = !DILocation(line: 1460, column: 18, scope: !4329, atomGroup: 9, atomRank: 1)
!4382 = !DILocation(line: 1460, column: 5, scope: !4329, atomGroup: 10, atomRank: 1)
!4383 = distinct !{!4383, !4384, !4385}
!4384 = !DILocation(line: 1460, column: 5, scope: !4329)
!4385 = !DILocation(line: 1470, column: 5, scope: !4329)
!4386 = !DILocation(line: 1472, column: 1, scope: !4329, atomGroup: 15, atomRank: 1)
!4387 = distinct !DISubprogram(name: "EftPtcl_SetDir", scope: !315, file: !315, line: 1475, type: !4302, scopeLine: 1475, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4388, keyInstructions: true)
!4388 = !{!4389, !4390, !4391, !4392, !4393}
!4389 = !DILocalVariable(name: "task", arg: 1, scope: !4387, file: !315, line: 1475, type: !3576)
!4390 = !DILocalVariable(name: "dir", arg: 2, scope: !4387, file: !315, line: 1475, type: !213)
!4391 = !DILocalVariable(name: "w", scope: !4387, file: !315, line: 1476, type: !3593)
!4392 = !DILocalVariable(name: "d", scope: !4387, file: !315, line: 1477, type: !274)
!4393 = !DILocalVariable(name: "m", scope: !4387, file: !315, line: 1478, type: !4394)
!4394 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!4395 = !DILocation(line: 0, scope: !4387)
!4396 = !DILocation(line: 1480, column: 14, scope: !4397, atomGroup: 1, atomRank: 2)
!4397 = distinct !DILexicalBlock(scope: !4387, file: !315, line: 1480, column: 9)
!4398 = !DILocation(line: 1480, column: 14, scope: !4397, atomGroup: 1, atomRank: 1)
!4399 = !DILocation(line: 1483, column: 15, scope: !4400)
!4400 = distinct !DILexicalBlock(scope: !4387, file: !315, line: 1483, column: 9)
!4401 = !DILocation(line: 1483, column: 9, scope: !4400)
!4402 = !DILocation(line: 1483, column: 22, scope: !4400, atomGroup: 3, atomRank: 2)
!4403 = !DILocation(line: 1483, column: 22, scope: !4400, atomGroup: 3, atomRank: 1)
!4404 = !DILocation(line: 1486, column: 15, scope: !4387)
!4405 = !DILocation(line: 1486, column: 15, scope: !4387, atomGroup: 5, atomRank: 2)
!4406 = !DILocation(line: 1489, column: 14, scope: !4407)
!4407 = distinct !DILexicalBlock(scope: !4387, file: !315, line: 1489, column: 9)
!4408 = !DILocation(line: 1489, column: 20, scope: !4407)
!4409 = !DILocation(line: 1489, column: 20, scope: !4407, atomGroup: 8, atomRank: 2)
!4410 = !DILocation(line: 1489, column: 9, scope: !4407, atomGroup: 8, atomRank: 1)
!4411 = !DILocation(line: 1488, column: 13, scope: !4387, atomGroup: 7, atomRank: 2)
!4412 = !DILocation(line: 1487, column: 17, scope: !4387, atomGroup: 6, atomRank: 2)
!4413 = !DILocation(line: 1492, column: 169, scope: !4387)
!4414 = !DILocation(line: 1492, column: 5, scope: !4387)
!4415 = !DILocation(line: 1493, column: 16, scope: !4387)
!4416 = !DILocation(line: 1493, column: 18, scope: !4387, atomGroup: 10, atomRank: 1)
!4417 = !DILocation(line: 1494, column: 39, scope: !4387)
!4418 = !DILocation(line: 1494, column: 27, scope: !4387)
!4419 = !DILocation(line: 1494, column: 16, scope: !4387, atomGroup: 11, atomRank: 2)
!4420 = !DILocation(line: 1494, column: 8, scope: !4387)
!4421 = !DILocation(line: 1494, column: 14, scope: !4387, atomGroup: 11, atomRank: 1)
!4422 = !DILocation(line: 1495, column: 29, scope: !4387)
!4423 = !DILocation(line: 1495, column: 43, scope: !4387)
!4424 = !DILocation(line: 1495, column: 14, scope: !4387, atomGroup: 12, atomRank: 2)
!4425 = !DILocation(line: 1495, column: 8, scope: !4387)
!4426 = !DILocation(line: 1495, column: 12, scope: !4387, atomGroup: 12, atomRank: 1)
!4427 = !DILocation(line: 1496, column: 185, scope: !4387)
!4428 = !DILocation(line: 1496, column: 190, scope: !4387)
!4429 = !DILocation(line: 1496, column: 188, scope: !4387)
!4430 = !DILocation(line: 1496, column: 263, scope: !4387)
!4431 = !DILocation(line: 1496, column: 5, scope: !4387)
!4432 = !DILocation(line: 1497, column: 194, scope: !4387)
!4433 = !DILocation(line: 1497, column: 5, scope: !4387)
!4434 = !DILocation(line: 1498, column: 5, scope: !4387, atomGroup: 13, atomRank: 1)
!4435 = !DILocation(line: 1499, column: 1, scope: !4387, atomGroup: 14, atomRank: 1)
!4436 = distinct !DISubprogram(name: "EftPtcl_SetSize", scope: !315, file: !315, line: 1502, type: !4437, scopeLine: 1502, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4439, keyInstructions: true)
!4437 = !DISubroutineType(types: !4438)
!4438 = !{!76, !3576, !16}
!4439 = !{!4440, !4441, !4442}
!4440 = !DILocalVariable(name: "task", arg: 1, scope: !4436, file: !315, line: 1502, type: !3576)
!4441 = !DILocalVariable(name: "size", arg: 2, scope: !4436, file: !315, line: 1502, type: !16)
!4442 = !DILocalVariable(name: "w", scope: !4436, file: !315, line: 1503, type: !3593)
!4443 = !DILocation(line: 0, scope: !4436)
!4444 = !DILocation(line: 1505, column: 14, scope: !4445, atomGroup: 1, atomRank: 2)
!4445 = distinct !DILexicalBlock(scope: !4436, file: !315, line: 1505, column: 9)
!4446 = !DILocation(line: 1505, column: 14, scope: !4445, atomGroup: 1, atomRank: 1)
!4447 = !DILocation(line: 1508, column: 15, scope: !4448)
!4448 = distinct !DILexicalBlock(scope: !4436, file: !315, line: 1508, column: 9)
!4449 = !DILocation(line: 1508, column: 9, scope: !4448)
!4450 = !DILocation(line: 1508, column: 22, scope: !4448, atomGroup: 3, atomRank: 2)
!4451 = !DILocation(line: 1508, column: 22, scope: !4448, atomGroup: 3, atomRank: 1)
!4452 = !DILocation(line: 1511, column: 15, scope: !4436)
!4453 = !DILocation(line: 1511, column: 15, scope: !4436, atomGroup: 5, atomRank: 2)
!4454 = !DILocation(line: 1512, column: 14, scope: !4455)
!4455 = distinct !DILexicalBlock(scope: !4436, file: !315, line: 1512, column: 9)
!4456 = !DILocation(line: 1512, column: 20, scope: !4455)
!4457 = !DILocation(line: 1512, column: 20, scope: !4455, atomGroup: 6, atomRank: 2)
!4458 = !DILocation(line: 1512, column: 9, scope: !4455, atomGroup: 6, atomRank: 1)
!4459 = !DILocation(line: 1515, column: 12, scope: !4436)
!4460 = !DILocation(line: 1515, column: 17, scope: !4436, atomGroup: 8, atomRank: 1)
!4461 = !DILocation(line: 1516, column: 5, scope: !4436, atomGroup: 9, atomRank: 1)
!4462 = !DILocation(line: 1517, column: 1, scope: !4436, atomGroup: 10, atomRank: 1)
!4463 = distinct !DISubprogram(name: "EftPtcl_SetStartDelay", scope: !315, file: !315, line: 1520, type: !4437, scopeLine: 1520, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4464, keyInstructions: true)
!4464 = !{!4465, !4466, !4467}
!4465 = !DILocalVariable(name: "task", arg: 1, scope: !4463, file: !315, line: 1520, type: !3576)
!4466 = !DILocalVariable(name: "frames", arg: 2, scope: !4463, file: !315, line: 1520, type: !16)
!4467 = !DILocalVariable(name: "w", scope: !4463, file: !315, line: 1521, type: !3593)
!4468 = !DILocation(line: 0, scope: !4463)
!4469 = !DILocation(line: 1523, column: 14, scope: !4470, atomGroup: 1, atomRank: 2)
!4470 = distinct !DILexicalBlock(scope: !4463, file: !315, line: 1523, column: 9)
!4471 = !DILocation(line: 1523, column: 14, scope: !4470, atomGroup: 1, atomRank: 1)
!4472 = !DILocation(line: 1526, column: 15, scope: !4473)
!4473 = distinct !DILexicalBlock(scope: !4463, file: !315, line: 1526, column: 9)
!4474 = !DILocation(line: 1526, column: 9, scope: !4473)
!4475 = !DILocation(line: 1526, column: 22, scope: !4473, atomGroup: 3, atomRank: 2)
!4476 = !DILocation(line: 1526, column: 22, scope: !4473, atomGroup: 3, atomRank: 1)
!4477 = !DILocation(line: 1529, column: 15, scope: !4463)
!4478 = !DILocation(line: 1529, column: 15, scope: !4463, atomGroup: 5, atomRank: 2)
!4479 = !DILocation(line: 1530, column: 14, scope: !4480)
!4480 = distinct !DILexicalBlock(scope: !4463, file: !315, line: 1530, column: 9)
!4481 = !DILocation(line: 1530, column: 20, scope: !4480)
!4482 = !DILocation(line: 1530, column: 20, scope: !4480, atomGroup: 6, atomRank: 2)
!4483 = !DILocation(line: 1530, column: 9, scope: !4480, atomGroup: 6, atomRank: 1)
!4484 = !DILocation(line: 1533, column: 8, scope: !4463)
!4485 = !DILocation(line: 1533, column: 19, scope: !4463, atomGroup: 8, atomRank: 1)
!4486 = !DILocation(line: 1534, column: 5, scope: !4463, atomGroup: 9, atomRank: 1)
!4487 = !DILocation(line: 1535, column: 1, scope: !4463, atomGroup: 10, atomRank: 1)
!4488 = distinct !DISubprogram(name: "EftPtcl_SetStopDelay", scope: !315, file: !315, line: 1538, type: !4437, scopeLine: 1538, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4489, keyInstructions: true)
!4489 = !{!4490, !4491, !4492}
!4490 = !DILocalVariable(name: "task", arg: 1, scope: !4488, file: !315, line: 1538, type: !3576)
!4491 = !DILocalVariable(name: "frames", arg: 2, scope: !4488, file: !315, line: 1538, type: !16)
!4492 = !DILocalVariable(name: "w", scope: !4488, file: !315, line: 1539, type: !3593)
!4493 = !DILocation(line: 0, scope: !4488)
!4494 = !DILocation(line: 1541, column: 14, scope: !4495, atomGroup: 1, atomRank: 2)
!4495 = distinct !DILexicalBlock(scope: !4488, file: !315, line: 1541, column: 9)
!4496 = !DILocation(line: 1541, column: 14, scope: !4495, atomGroup: 1, atomRank: 1)
!4497 = !DILocation(line: 1544, column: 15, scope: !4498)
!4498 = distinct !DILexicalBlock(scope: !4488, file: !315, line: 1544, column: 9)
!4499 = !DILocation(line: 1544, column: 9, scope: !4498)
!4500 = !DILocation(line: 1544, column: 22, scope: !4498, atomGroup: 3, atomRank: 2)
!4501 = !DILocation(line: 1544, column: 22, scope: !4498, atomGroup: 3, atomRank: 1)
!4502 = !DILocation(line: 1547, column: 15, scope: !4488)
!4503 = !DILocation(line: 1547, column: 15, scope: !4488, atomGroup: 5, atomRank: 2)
!4504 = !DILocation(line: 1548, column: 14, scope: !4505)
!4505 = distinct !DILexicalBlock(scope: !4488, file: !315, line: 1548, column: 9)
!4506 = !DILocation(line: 1548, column: 20, scope: !4505)
!4507 = !DILocation(line: 1548, column: 20, scope: !4505, atomGroup: 6, atomRank: 2)
!4508 = !DILocation(line: 1548, column: 9, scope: !4505, atomGroup: 6, atomRank: 1)
!4509 = !DILocation(line: 1551, column: 8, scope: !4488)
!4510 = !DILocation(line: 1551, column: 18, scope: !4488, atomGroup: 8, atomRank: 1)
!4511 = !DILocation(line: 1552, column: 5, scope: !4488, atomGroup: 9, atomRank: 1)
!4512 = !DILocation(line: 1553, column: 1, scope: !4488, atomGroup: 10, atomRank: 1)
!4513 = distinct !DISubprogram(name: "EftPtcl_SetLinger", scope: !315, file: !315, line: 1556, type: !4437, scopeLine: 1556, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4514, keyInstructions: true)
!4514 = !{!4515, !4516, !4517}
!4515 = !DILocalVariable(name: "task", arg: 1, scope: !4513, file: !315, line: 1556, type: !3576)
!4516 = !DILocalVariable(name: "frames", arg: 2, scope: !4513, file: !315, line: 1556, type: !16)
!4517 = !DILocalVariable(name: "w", scope: !4513, file: !315, line: 1557, type: !3593)
!4518 = !DILocation(line: 0, scope: !4513)
!4519 = !DILocation(line: 1559, column: 14, scope: !4520, atomGroup: 1, atomRank: 2)
!4520 = distinct !DILexicalBlock(scope: !4513, file: !315, line: 1559, column: 9)
!4521 = !DILocation(line: 1559, column: 14, scope: !4520, atomGroup: 1, atomRank: 1)
!4522 = !DILocation(line: 1562, column: 15, scope: !4523)
!4523 = distinct !DILexicalBlock(scope: !4513, file: !315, line: 1562, column: 9)
!4524 = !DILocation(line: 1562, column: 9, scope: !4523)
!4525 = !DILocation(line: 1562, column: 22, scope: !4523, atomGroup: 3, atomRank: 2)
!4526 = !DILocation(line: 1562, column: 22, scope: !4523, atomGroup: 3, atomRank: 1)
!4527 = !DILocation(line: 1565, column: 15, scope: !4513)
!4528 = !DILocation(line: 1565, column: 15, scope: !4513, atomGroup: 5, atomRank: 2)
!4529 = !DILocation(line: 1566, column: 14, scope: !4530)
!4530 = distinct !DILexicalBlock(scope: !4513, file: !315, line: 1566, column: 9)
!4531 = !DILocation(line: 1566, column: 20, scope: !4530)
!4532 = !DILocation(line: 1566, column: 20, scope: !4530, atomGroup: 6, atomRank: 2)
!4533 = !DILocation(line: 1566, column: 9, scope: !4530, atomGroup: 6, atomRank: 1)
!4534 = !DILocation(line: 1569, column: 8, scope: !4513)
!4535 = !DILocation(line: 1569, column: 15, scope: !4513, atomGroup: 8, atomRank: 1)
!4536 = !DILocation(line: 1570, column: 8, scope: !4513)
!4537 = !DILocation(line: 1570, column: 19, scope: !4513, atomGroup: 9, atomRank: 1)
!4538 = !DILocation(line: 1571, column: 5, scope: !4513, atomGroup: 10, atomRank: 1)
!4539 = !DILocation(line: 1572, column: 1, scope: !4513, atomGroup: 11, atomRank: 1)
!4540 = distinct !DISubprogram(name: "EftPtcl_SetTexture", scope: !315, file: !315, line: 1578, type: !4541, scopeLine: 1578, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4543, keyInstructions: true)
!4541 = !DISubroutineType(types: !4542)
!4542 = !{!76, !3576, !299, !76, !76}
!4543 = !{!4544, !4545, !4546, !4547, !4548}
!4544 = !DILocalVariable(name: "task", arg: 1, scope: !4540, file: !315, line: 1578, type: !3576)
!4545 = !DILocalVariable(name: "res", arg: 2, scope: !4540, file: !315, line: 1578, type: !299)
!4546 = !DILocalVariable(name: "a", arg: 3, scope: !4540, file: !315, line: 1578, type: !76)
!4547 = !DILocalVariable(name: "b", arg: 4, scope: !4540, file: !315, line: 1578, type: !76)
!4548 = !DILocalVariable(name: "w", scope: !4540, file: !315, line: 1579, type: !3593)
!4549 = !DILocation(line: 0, scope: !4540)
!4550 = !DILocation(line: 1581, column: 14, scope: !4551, atomGroup: 1, atomRank: 2)
!4551 = distinct !DILexicalBlock(scope: !4540, file: !315, line: 1581, column: 9)
!4552 = !DILocation(line: 1581, column: 14, scope: !4551, atomGroup: 1, atomRank: 1)
!4553 = !DILocation(line: 1584, column: 15, scope: !4554)
!4554 = distinct !DILexicalBlock(scope: !4540, file: !315, line: 1584, column: 9)
!4555 = !DILocation(line: 1584, column: 9, scope: !4554)
!4556 = !DILocation(line: 1584, column: 22, scope: !4554, atomGroup: 3, atomRank: 2)
!4557 = !DILocation(line: 1584, column: 22, scope: !4554, atomGroup: 3, atomRank: 1)
!4558 = !DILocation(line: 1587, column: 15, scope: !4540)
!4559 = !DILocation(line: 1587, column: 15, scope: !4540, atomGroup: 5, atomRank: 2)
!4560 = !DILocation(line: 1588, column: 14, scope: !4561)
!4561 = distinct !DILexicalBlock(scope: !4540, file: !315, line: 1588, column: 9)
!4562 = !DILocation(line: 1588, column: 20, scope: !4561)
!4563 = !DILocation(line: 1588, column: 20, scope: !4561, atomGroup: 6, atomRank: 2)
!4564 = !DILocation(line: 1588, column: 9, scope: !4561, atomGroup: 6, atomRank: 1)
!4565 = !DILocation(line: 1591, column: 205, scope: !4540)
!4566 = !DILocation(line: 0, scope: !314, inlinedAt: !4567)
!4567 = distinct !DILocation(line: 1591, column: 5, scope: !4540)
!4568 = !DILocation(line: 42, column: 8, scope: !314, inlinedAt: !4567)
!4569 = !DILocation(line: 42, column: 15, scope: !314, inlinedAt: !4567)
!4570 = !DILocation(line: 42, column: 15, scope: !314, inlinedAt: !4567, atomGroup: 1, atomRank: 1)
!4571 = !DILocation(line: 43, column: 8, scope: !314, inlinedAt: !4567)
!4572 = !DILocation(line: 43, column: 15, scope: !314, inlinedAt: !4567)
!4573 = !DILocation(line: 43, column: 15, scope: !314, inlinedAt: !4567, atomGroup: 2, atomRank: 1)
!4574 = !DILocation(line: 44, column: 12, scope: !314, inlinedAt: !4567)
!4575 = !DILocation(line: 44, column: 19, scope: !314, inlinedAt: !4567, atomGroup: 3, atomRank: 1)
!4576 = !DILocation(line: 1592, column: 5, scope: !4540, atomGroup: 8, atomRank: 1)
!4577 = !DILocation(line: 1593, column: 1, scope: !4540, atomGroup: 9, atomRank: 1)
!4578 = distinct !DISubprogram(name: "EftPtcl_SetFront", scope: !315, file: !315, line: 1596, type: !4226, scopeLine: 1596, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4579, keyInstructions: true)
!4579 = !{!4580, !4581}
!4580 = !DILocalVariable(name: "task", arg: 1, scope: !4578, file: !315, line: 1596, type: !3576)
!4581 = !DILocalVariable(name: "w", scope: !4578, file: !315, line: 1597, type: !3593)
!4582 = !DILocation(line: 0, scope: !4578)
!4583 = !DILocation(line: 1599, column: 14, scope: !4584, atomGroup: 1, atomRank: 2)
!4584 = distinct !DILexicalBlock(scope: !4578, file: !315, line: 1599, column: 9)
!4585 = !DILocation(line: 1599, column: 14, scope: !4584, atomGroup: 1, atomRank: 1)
!4586 = !DILocation(line: 1602, column: 15, scope: !4587)
!4587 = distinct !DILexicalBlock(scope: !4578, file: !315, line: 1602, column: 9)
!4588 = !DILocation(line: 1602, column: 9, scope: !4587)
!4589 = !DILocation(line: 1602, column: 22, scope: !4587, atomGroup: 3, atomRank: 2)
!4590 = !DILocation(line: 1602, column: 22, scope: !4587, atomGroup: 3, atomRank: 1)
!4591 = !DILocation(line: 1605, column: 15, scope: !4578)
!4592 = !DILocation(line: 1605, column: 15, scope: !4578, atomGroup: 5, atomRank: 2)
!4593 = !DILocation(line: 1606, column: 14, scope: !4594)
!4594 = distinct !DILexicalBlock(scope: !4578, file: !315, line: 1606, column: 9)
!4595 = !DILocation(line: 1606, column: 20, scope: !4594)
!4596 = !DILocation(line: 1606, column: 20, scope: !4594, atomGroup: 6, atomRank: 2)
!4597 = !DILocation(line: 1606, column: 9, scope: !4594, atomGroup: 6, atomRank: 1)
!4598 = !DILocation(line: 1609, column: 14, scope: !4578, atomGroup: 8, atomRank: 2)
!4599 = !DILocation(line: 1609, column: 14, scope: !4578, atomGroup: 8, atomRank: 1)
!4600 = !DILocation(line: 1610, column: 5, scope: !4578, atomGroup: 9, atomRank: 1)
!4601 = !DILocation(line: 1611, column: 1, scope: !4578, atomGroup: 10, atomRank: 1)
!4602 = distinct !DISubprogram(name: "EftPtcl_SetFlag40", scope: !315, file: !315, line: 1614, type: !4603, scopeLine: 1614, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4605, keyInstructions: true)
!4603 = !DISubroutineType(types: !4604)
!4604 = !{!76, !3576, !76}
!4605 = !{!4606, !4607, !4608}
!4606 = !DILocalVariable(name: "task", arg: 1, scope: !4602, file: !315, line: 1614, type: !3576)
!4607 = !DILocalVariable(name: "on", arg: 2, scope: !4602, file: !315, line: 1614, type: !76)
!4608 = !DILocalVariable(name: "w", scope: !4602, file: !315, line: 1615, type: !3593)
!4609 = !DILocation(line: 0, scope: !4602)
!4610 = !DILocation(line: 1617, column: 14, scope: !4611, atomGroup: 1, atomRank: 2)
!4611 = distinct !DILexicalBlock(scope: !4602, file: !315, line: 1617, column: 9)
!4612 = !DILocation(line: 1617, column: 14, scope: !4611, atomGroup: 1, atomRank: 1)
!4613 = !DILocation(line: 1620, column: 15, scope: !4614)
!4614 = distinct !DILexicalBlock(scope: !4602, file: !315, line: 1620, column: 9)
!4615 = !DILocation(line: 1620, column: 9, scope: !4614)
!4616 = !DILocation(line: 1620, column: 22, scope: !4614, atomGroup: 3, atomRank: 2)
!4617 = !DILocation(line: 1620, column: 22, scope: !4614, atomGroup: 3, atomRank: 1)
!4618 = !DILocation(line: 1623, column: 15, scope: !4602)
!4619 = !DILocation(line: 1623, column: 15, scope: !4602, atomGroup: 5, atomRank: 2)
!4620 = !DILocation(line: 1624, column: 14, scope: !4621)
!4621 = distinct !DILexicalBlock(scope: !4602, file: !315, line: 1624, column: 9)
!4622 = !DILocation(line: 1624, column: 20, scope: !4621)
!4623 = !DILocation(line: 1624, column: 20, scope: !4621, atomGroup: 6, atomRank: 2)
!4624 = !DILocation(line: 1624, column: 9, scope: !4621, atomGroup: 6, atomRank: 1)
!4625 = !DILocation(line: 1627, column: 9, scope: !4626, atomGroup: 8, atomRank: 2)
!4626 = distinct !DILexicalBlock(scope: !4602, file: !315, line: 1627, column: 9)
!4627 = !DILocation(line: 1627, column: 9, scope: !4626, atomGroup: 8, atomRank: 1)
!4628 = !DILocation(line: 0, scope: !4626)
!4629 = !DILocation(line: 1632, column: 5, scope: !4602, atomGroup: 11, atomRank: 1)
!4630 = !DILocation(line: 1633, column: 1, scope: !4602, atomGroup: 12, atomRank: 1)
!4631 = distinct !DISubprogram(name: "EftPtcl_SetFlag80", scope: !315, file: !315, line: 1636, type: !4603, scopeLine: 1636, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4632, keyInstructions: true)
!4632 = !{!4633, !4634, !4635}
!4633 = !DILocalVariable(name: "task", arg: 1, scope: !4631, file: !315, line: 1636, type: !3576)
!4634 = !DILocalVariable(name: "on", arg: 2, scope: !4631, file: !315, line: 1636, type: !76)
!4635 = !DILocalVariable(name: "w", scope: !4631, file: !315, line: 1637, type: !3593)
!4636 = !DILocation(line: 0, scope: !4631)
!4637 = !DILocation(line: 1639, column: 14, scope: !4638, atomGroup: 1, atomRank: 2)
!4638 = distinct !DILexicalBlock(scope: !4631, file: !315, line: 1639, column: 9)
!4639 = !DILocation(line: 1639, column: 14, scope: !4638, atomGroup: 1, atomRank: 1)
!4640 = !DILocation(line: 1642, column: 15, scope: !4641)
!4641 = distinct !DILexicalBlock(scope: !4631, file: !315, line: 1642, column: 9)
!4642 = !DILocation(line: 1642, column: 9, scope: !4641)
!4643 = !DILocation(line: 1642, column: 22, scope: !4641, atomGroup: 3, atomRank: 2)
!4644 = !DILocation(line: 1642, column: 22, scope: !4641, atomGroup: 3, atomRank: 1)
!4645 = !DILocation(line: 1645, column: 15, scope: !4631)
!4646 = !DILocation(line: 1645, column: 15, scope: !4631, atomGroup: 5, atomRank: 2)
!4647 = !DILocation(line: 1646, column: 14, scope: !4648)
!4648 = distinct !DILexicalBlock(scope: !4631, file: !315, line: 1646, column: 9)
!4649 = !DILocation(line: 1646, column: 20, scope: !4648)
!4650 = !DILocation(line: 1646, column: 20, scope: !4648, atomGroup: 6, atomRank: 2)
!4651 = !DILocation(line: 1646, column: 9, scope: !4648, atomGroup: 6, atomRank: 1)
!4652 = !DILocation(line: 1649, column: 9, scope: !4653, atomGroup: 8, atomRank: 2)
!4653 = distinct !DILexicalBlock(scope: !4631, file: !315, line: 1649, column: 9)
!4654 = !DILocation(line: 1649, column: 9, scope: !4653, atomGroup: 8, atomRank: 1)
!4655 = !DILocation(line: 0, scope: !4653)
!4656 = !DILocation(line: 1654, column: 5, scope: !4631, atomGroup: 11, atomRank: 1)
!4657 = !DILocation(line: 1655, column: 1, scope: !4631, atomGroup: 12, atomRank: 1)
!4658 = distinct !DISubprogram(name: "EftPtcl_SetType", scope: !315, file: !315, line: 1658, type: !4603, scopeLine: 1658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4659, keyInstructions: true)
!4659 = !{!4660, !4661, !4662}
!4660 = !DILocalVariable(name: "task", arg: 1, scope: !4658, file: !315, line: 1658, type: !3576)
!4661 = !DILocalVariable(name: "type", arg: 2, scope: !4658, file: !315, line: 1658, type: !76)
!4662 = !DILocalVariable(name: "w", scope: !4658, file: !315, line: 1659, type: !3593)
!4663 = !DILocation(line: 0, scope: !4658)
!4664 = !DILocation(line: 1661, column: 14, scope: !4665, atomGroup: 1, atomRank: 2)
!4665 = distinct !DILexicalBlock(scope: !4658, file: !315, line: 1661, column: 9)
!4666 = !DILocation(line: 1661, column: 14, scope: !4665, atomGroup: 1, atomRank: 1)
!4667 = !DILocation(line: 1664, column: 15, scope: !4668)
!4668 = distinct !DILexicalBlock(scope: !4658, file: !315, line: 1664, column: 9)
!4669 = !DILocation(line: 1664, column: 9, scope: !4668)
!4670 = !DILocation(line: 1664, column: 22, scope: !4668, atomGroup: 3, atomRank: 2)
!4671 = !DILocation(line: 1664, column: 22, scope: !4668, atomGroup: 3, atomRank: 1)
!4672 = !DILocation(line: 1667, column: 15, scope: !4658)
!4673 = !DILocation(line: 1667, column: 15, scope: !4658, atomGroup: 5, atomRank: 2)
!4674 = !DILocation(line: 1668, column: 14, scope: !4675)
!4675 = distinct !DILexicalBlock(scope: !4658, file: !315, line: 1668, column: 9)
!4676 = !DILocation(line: 1668, column: 20, scope: !4675)
!4677 = !DILocation(line: 1668, column: 20, scope: !4675, atomGroup: 6, atomRank: 2)
!4678 = !DILocation(line: 1668, column: 9, scope: !4675, atomGroup: 6, atomRank: 1)
!4679 = !DILocation(line: 1671, column: 15, scope: !4658, atomGroup: 8, atomRank: 2)
!4680 = !DILocation(line: 1671, column: 8, scope: !4658)
!4681 = !DILocation(line: 1671, column: 13, scope: !4658, atomGroup: 8, atomRank: 1)
!4682 = !DILocation(line: 1672, column: 5, scope: !4658, atomGroup: 9, atomRank: 1)
!4683 = !DILocation(line: 1673, column: 1, scope: !4658, atomGroup: 10, atomRank: 1)

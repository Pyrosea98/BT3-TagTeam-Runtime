; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftShotClassRow = type { i32, i32, i32 }
%struct.EftHTaskClass = type { i32, i32, i32, i32, i32, i32 }
%struct.Vec4A = type { float, float, float, float }
%struct.EftHChar = type { [6 x %struct.EftHSlot], [6 x %struct.EftShotParam], i32, i32, i32, [12 x i8] }
%struct.EftHSlot = type { %struct.EftHStartArg, i32, i32, i32, i32, [20 x i8], i32, [12 x i8] }
%struct.EftHStartArg = type { i32, i32, i32, i32, float, float, float }
%struct.EftShotParam = type { i16, i16, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, [6 x i8], i8, i8, [6 x i16], i16, i16, i16, i32, float, float, float, float, i32, i16, i16, i16, i16, i16, i16, float, float, float, [8 x i8], [8 x float], i16, i16, float, float }
%struct.EftVolleyShotArg = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, float, float, float }
%struct.EftVolleyPose = type { [32 x i8], %struct.Vec4, [32 x i8], i32, [12 x i8], %struct.Vec4, [480 x i8] }
%struct.Vec4 = type { float, float, float, float }
%struct.EftVolleyShot = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, i32, float, i32, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftSetGroup = type { i32, i32, i8, i8, i8, i8, i8, [3 x i8] }
%struct.EftSetDef = type { i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, [5 x i8], float, float, float, float, [20 x i8], i8, i8, i8, [9 x i8] }
%struct.EftSetGroupDef = type { i8, i8, i8, [29 x i8] }
%struct.EftSetPair = type { i32, i32 }
%struct.EftEmitLightArg = type { %struct.Vec4Q, [4 x i32], float, float, float, float, float, i32, i32, i32, i32, i32, i32, i32, i32, [12 x i8] }
%struct.Vec4Q = type { float, float, float, float }
%struct.EftEmitArg2 = type { i8, i8, i8, i8, i32, i32, float }
%struct.EftEmitArgA = type { %struct.Vec4Q, %struct.Vec4Q, i32, i32, float, float, i32, i32, i32, [4 x i8] }
%struct.EftEmitArg17 = type { %struct.Vec4Q, %struct.Vec4Q, i32, i32, i32, float, float, i32, i32, i32 }
%struct.EftEmitArg14 = type { i32, i32, float, [4 x i8], %struct.Vec4Q, %struct.Vec4Q, float, i32, i32, [4 x i8] }

@gEftShot = external local_unnamed_addr global i32, align 4
@gEftShotClass = external local_unnamed_addr global [11 x %struct.EftShotClassRow], align 16
@.str = private unnamed_addr constant [31 x i8] c"story borrowed projectile type\00", align 1, !dbg !0
@gEftShotCharClass = external global %struct.EftHTaskClass, align 4
@__const.EftVolley_Aim.fwd = private unnamed_addr constant %struct.Vec4A { float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 1.000000e+00 }, align 8
@switch.table.EftEmit_TypeToResKind = private unnamed_addr constant [17 x i32] [i32 3, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 2, i32 1, i32 0, i32 1, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_BuildParam(i32 noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !431 {
    #dbg_value(i32 %0, !436, !DIExpression(), !534)
    #dbg_value(i32 %1, !437, !DIExpression(), !534)
    #dbg_value(ptr %2, !438, !DIExpression(), !534)
    #dbg_value(i32 %3, !439, !DIExpression(), !534)
  %5 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 140) #12, !dbg !535
  %6 = icmp eq i32 %3, 0, !dbg !536
  br i1 %6, label %67, label %7, !dbg !537

7:                                                ; preds = %4
  store i16 0, ptr %2, align 4, !dbg !538
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 2, !dbg !540
  store i16 100, ptr %8, align 2, !dbg !541
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !542
  store i8 1, ptr %9, align 4, !dbg !543
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 5, !dbg !544
  store i8 0, ptr %10, align 1, !dbg !545
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 6, !dbg !546
  store i8 0, ptr %11, align 2, !dbg !547
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 7, !dbg !548
  store i8 0, ptr %12, align 1, !dbg !549
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !550
  store i8 0, ptr %13, align 4, !dbg !551
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 9, !dbg !552
  store i8 1, ptr %14, align 1, !dbg !553
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 10, !dbg !554
  store i8 0, ptr %15, align 2, !dbg !555
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 11, !dbg !556
  store i8 0, ptr %16, align 1, !dbg !557
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !558
  store i8 0, ptr %17, align 4, !dbg !559
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 13, !dbg !560
  store i8 0, ptr %18, align 1, !dbg !561
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 14, !dbg !562
  store i8 3, ptr %19, align 2, !dbg !563
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 15, !dbg !564
  store i8 3, ptr %20, align 1, !dbg !565
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !566
  store i8 3, ptr %21, align 4, !dbg !567
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 17, !dbg !568
  store i8 3, ptr %22, align 1, !dbg !569
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 18, !dbg !570
  store i8 3, ptr %23, align 2, !dbg !571
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 19, !dbg !572
  store i8 3, ptr %24, align 1, !dbg !573
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 22, !dbg !574
  store i16 0, ptr %25, align 2, !dbg !575
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !576
  store i16 10, ptr %26, align 4, !dbg !577
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 26, !dbg !578
  store i16 20, ptr %27, align 2, !dbg !579
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !580
  store i16 -1, ptr %28, align 4, !dbg !581
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 30, !dbg !582
  store i16 -1, ptr %29, align 2, !dbg !583
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !584
  store i16 -1, ptr %30, align 4, !dbg !585
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 34, !dbg !586
  store i16 0, ptr %31, align 2, !dbg !587
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !588
  store i16 0, ptr %32, align 4, !dbg !589
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !590
  store i32 120, ptr %33, align 4, !dbg !591
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !592
  store float 0.000000e+00, ptr %34, align 4, !dbg !593
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !594
  store float 1.000000e+00, ptr %35, align 4, !dbg !595
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !596
  store float 4.000000e+01, ptr %36, align 4, !dbg !597
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !598
  store float 0.000000e+00, ptr %37, align 4, !dbg !599
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !600
  store i32 0, ptr %38, align 4, !dbg !601
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !602
  store i16 0, ptr %39, align 4, !dbg !603
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 66, !dbg !604
  store i16 0, ptr %40, align 2, !dbg !605
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !606
  store i16 1, ptr %41, align 4, !dbg !607
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !608
  store float 1.000000e+00, ptr %42, align 4, !dbg !609
  %43 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !610
  store i8 -1, ptr %43, align 4, !dbg !611
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !612
  store i16 0, ptr %44, align 4, !dbg !613
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 74, !dbg !614
  store i16 0, ptr %45, align 2, !dbg !615
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !616
  store float 0.000000e+00, ptr %46, align 4, !dbg !617
  %47 = getelementptr inbounds nuw i8, ptr %2, i64 84, !dbg !618
  store float 1.000000e+00, ptr %47, align 4, !dbg !619
    #dbg_value(i32 0, !440, !DIExpression(), !534)
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 88
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 96
    #dbg_value(i32 0, !440, !DIExpression(), !534)
    #dbg_value(i64 0, !440, !DIExpression(), !534)
  store i8 -1, ptr %48, align 4, !dbg !620
  store float 0.000000e+00, ptr %49, align 4, !dbg !623
    #dbg_value(i64 1, !440, !DIExpression(), !534)
  %50 = getelementptr inbounds nuw i8, ptr %2, i64 89, !dbg !624
  store i8 -1, ptr %50, align 1, !dbg !625
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 100, !dbg !626
  store float 0.000000e+00, ptr %51, align 4, !dbg !627
    #dbg_value(i64 2, !440, !DIExpression(), !534)
  %52 = getelementptr inbounds nuw i8, ptr %2, i64 90, !dbg !624
  store i8 -1, ptr %52, align 2, !dbg !628
  %53 = getelementptr inbounds nuw i8, ptr %2, i64 104, !dbg !626
  store float 0.000000e+00, ptr %53, align 4, !dbg !629
    #dbg_value(i64 3, !440, !DIExpression(), !534)
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 91, !dbg !624
  store i8 -1, ptr %54, align 1, !dbg !630
  %55 = getelementptr inbounds nuw i8, ptr %2, i64 108, !dbg !626
  store float 0.000000e+00, ptr %55, align 4, !dbg !631
    #dbg_value(i64 4, !440, !DIExpression(), !534)
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 92, !dbg !624
  store i8 -1, ptr %56, align 4, !dbg !632
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !626
  store float 0.000000e+00, ptr %57, align 4, !dbg !633
    #dbg_value(i64 5, !440, !DIExpression(), !534)
  %58 = getelementptr inbounds nuw i8, ptr %2, i64 93, !dbg !624
  store i8 -1, ptr %58, align 1, !dbg !634
  %59 = getelementptr inbounds nuw i8, ptr %2, i64 116, !dbg !626
  store float 0.000000e+00, ptr %59, align 4, !dbg !635
    #dbg_value(i64 6, !440, !DIExpression(), !534)
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 94, !dbg !624
  store i8 -1, ptr %60, align 2, !dbg !636
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 120, !dbg !626
  store float 0.000000e+00, ptr %61, align 4, !dbg !637
    #dbg_value(i64 7, !440, !DIExpression(), !534)
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 95, !dbg !624
  store i8 -1, ptr %62, align 1, !dbg !638
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 124, !dbg !626
  store float 0.000000e+00, ptr %63, align 4, !dbg !639
    #dbg_value(i64 8, !440, !DIExpression(), !534)
  %64 = getelementptr inbounds nuw i8, ptr %2, i64 132, !dbg !640
  store float 0x3FB9999980000000, ptr %64, align 4, !dbg !641
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 136, !dbg !642
  store float 1.000000e+00, ptr %65, align 4, !dbg !643
  %66 = getelementptr inbounds nuw i8, ptr %2, i64 128, !dbg !644
  store i16 0, ptr %66, align 4, !dbg !645
  br label %441, !dbg !646

67:                                               ; preds = %4
  %68 = icmp slt i32 %1, 2, !dbg !647
  br i1 %68, label %69, label %236, !dbg !648

69:                                               ; preds = %67
  %70 = tail call ptr @BtlCharApi_GetPlayerSkillData(i32 noundef %0) #12, !dbg !649
  %71 = addrspacecast ptr %70 to ptr addrspace(271), !dbg !650
    #dbg_value(ptr addrspace(271) %71, !441, !DIExpression(), !651)
    #dbg_value(i32 %1, !479, !DIExpression(), !651)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 16, !dbg !652
  %73 = getelementptr inbounds i16, ptr addrspace(271) %72, i32 %1, !dbg !653
  %74 = load i16, ptr addrspace(271) %73, align 2, !dbg !654
  store i16 %74, ptr %2, align 4, !dbg !655
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 20, !dbg !656
  %76 = getelementptr inbounds i16, ptr addrspace(271) %75, i32 %1, !dbg !657
  %77 = load i16, ptr addrspace(271) %76, align 2, !dbg !658
  %78 = getelementptr inbounds nuw i8, ptr %2, i64 2, !dbg !659
  store i16 %77, ptr %78, align 2, !dbg !660
  %79 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !661
  store i8 0, ptr %79, align 4, !dbg !662
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 98, !dbg !663
  %81 = getelementptr inbounds i8, ptr addrspace(271) %80, i32 %1, !dbg !664
  %82 = load i8, ptr addrspace(271) %81, align 1, !dbg !665
  %83 = getelementptr inbounds nuw i8, ptr %2, i64 5, !dbg !666
  store i8 %82, ptr %83, align 1, !dbg !667
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 56, !dbg !668
  %85 = getelementptr inbounds i8, ptr addrspace(271) %84, i32 %1, !dbg !669
  %86 = load i8, ptr addrspace(271) %85, align 1, !dbg !670
  %87 = getelementptr inbounds nuw i8, ptr %2, i64 6, !dbg !671
  store i8 %86, ptr %87, align 2, !dbg !672
  %88 = getelementptr inbounds nuw i8, ptr %2, i64 7, !dbg !673
  store i8 0, ptr %88, align 1, !dbg !674
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 62, !dbg !675
  %90 = getelementptr inbounds i8, ptr addrspace(271) %89, i32 %1, !dbg !676
  %91 = load i8, ptr addrspace(271) %90, align 1, !dbg !677
  %92 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !678
  store i8 %91, ptr %92, align 4, !dbg !679
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 58, !dbg !680
  %94 = getelementptr inbounds i8, ptr addrspace(271) %93, i32 %1, !dbg !681
  %95 = load i8, ptr addrspace(271) %94, align 1, !dbg !682
  %96 = getelementptr inbounds nuw i8, ptr %2, i64 9, !dbg !683
  store i8 %95, ptr %96, align 1, !dbg !684
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 64, !dbg !685
  %98 = getelementptr inbounds i8, ptr addrspace(271) %97, i32 %1, !dbg !686
  %99 = load i8, ptr addrspace(271) %98, align 1, !dbg !687
  %100 = getelementptr inbounds nuw i8, ptr %2, i64 10, !dbg !688
  store i8 %99, ptr %100, align 2, !dbg !689
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 66, !dbg !690
  %102 = getelementptr inbounds i8, ptr addrspace(271) %101, i32 %1, !dbg !691
  %103 = load i8, ptr addrspace(271) %102, align 1, !dbg !692
  %104 = getelementptr inbounds nuw i8, ptr %2, i64 11, !dbg !693
  store i8 %103, ptr %104, align 1, !dbg !694
  %105 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !695
  store i8 0, ptr %105, align 4, !dbg !696
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 96, !dbg !697
  %107 = getelementptr inbounds i8, ptr addrspace(271) %106, i32 %1, !dbg !698
  %108 = load i8, ptr addrspace(271) %107, align 1, !dbg !699
  %109 = getelementptr inbounds nuw i8, ptr %2, i64 13, !dbg !700
  store i8 %108, ptr %109, align 1, !dbg !701
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 72, !dbg !702
  %111 = getelementptr inbounds i8, ptr addrspace(271) %110, i32 %1, !dbg !703
  %112 = load i8, ptr addrspace(271) %111, align 1, !dbg !704
  %113 = getelementptr inbounds nuw i8, ptr %2, i64 14, !dbg !705
  store i8 %112, ptr %113, align 2, !dbg !706
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 74, !dbg !707
  %115 = getelementptr inbounds i8, ptr addrspace(271) %114, i32 %1, !dbg !707
  %116 = load i8, ptr addrspace(271) %115, align 1, !dbg !708
  %117 = getelementptr inbounds nuw i8, ptr %2, i64 15, !dbg !709
  store i8 %116, ptr %117, align 1, !dbg !710
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 76, !dbg !711
  %119 = getelementptr inbounds i8, ptr addrspace(271) %118, i32 %1, !dbg !711
  %120 = load i8, ptr addrspace(271) %119, align 1, !dbg !712
  %121 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !713
  store i8 %120, ptr %121, align 4, !dbg !714
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 78, !dbg !715
  %123 = getelementptr inbounds i8, ptr addrspace(271) %122, i32 %1, !dbg !715
  %124 = load i8, ptr addrspace(271) %123, align 1, !dbg !716
  %125 = getelementptr inbounds nuw i8, ptr %2, i64 17, !dbg !717
  store i8 %124, ptr %125, align 1, !dbg !718
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 80, !dbg !719
  %127 = getelementptr inbounds i8, ptr addrspace(271) %126, i32 %1, !dbg !719
  %128 = load i8, ptr addrspace(271) %127, align 1, !dbg !720
  %129 = getelementptr inbounds nuw i8, ptr %2, i64 18, !dbg !721
  store i8 %128, ptr %129, align 2, !dbg !722
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 82, !dbg !723
  %131 = getelementptr inbounds i8, ptr addrspace(271) %130, i32 %1, !dbg !723
  %132 = load i8, ptr addrspace(271) %131, align 1, !dbg !724
  %133 = getelementptr inbounds nuw i8, ptr %2, i64 19, !dbg !725
  store i8 %132, ptr %133, align 1, !dbg !726
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 84, !dbg !727
  %135 = getelementptr inbounds i8, ptr addrspace(271) %134, i32 %1, !dbg !728
  %136 = load i8, ptr addrspace(271) %135, align 1, !dbg !729
  %137 = sext i8 %136 to i16, !dbg !730
  %138 = getelementptr inbounds nuw i8, ptr %2, i64 22, !dbg !731
  store i16 %137, ptr %138, align 2, !dbg !732
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 86, !dbg !733
  %140 = getelementptr inbounds i8, ptr addrspace(271) %139, i32 %1, !dbg !733
  %141 = load i8, ptr addrspace(271) %140, align 1, !dbg !734
  %142 = sext i8 %141 to i16, !dbg !735
  %143 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !736
  store i16 %142, ptr %143, align 4, !dbg !737
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 88, !dbg !738
  %145 = getelementptr inbounds i8, ptr addrspace(271) %144, i32 %1, !dbg !738
  %146 = load i8, ptr addrspace(271) %145, align 1, !dbg !739
  %147 = sext i8 %146 to i16, !dbg !740
  %148 = getelementptr inbounds nuw i8, ptr %2, i64 26, !dbg !741
  store i16 %147, ptr %148, align 2, !dbg !742
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 90, !dbg !743
  %150 = getelementptr inbounds i8, ptr addrspace(271) %149, i32 %1, !dbg !743
  %151 = load i8, ptr addrspace(271) %150, align 1, !dbg !744
  %152 = sext i8 %151 to i16, !dbg !745
  %153 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !746
  store i16 %152, ptr %153, align 4, !dbg !747
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 92, !dbg !748
  %155 = getelementptr inbounds i8, ptr addrspace(271) %154, i32 %1, !dbg !748
  %156 = load i8, ptr addrspace(271) %155, align 1, !dbg !749
  %157 = sext i8 %156 to i16, !dbg !750
  %158 = getelementptr inbounds nuw i8, ptr %2, i64 30, !dbg !751
  store i16 %157, ptr %158, align 2, !dbg !752
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 94, !dbg !753
  %160 = getelementptr inbounds i8, ptr addrspace(271) %159, i32 %1, !dbg !753
  %161 = load i8, ptr addrspace(271) %160, align 1, !dbg !754
  %162 = sext i8 %161 to i16, !dbg !755
  %163 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !756
  store i16 %162, ptr %163, align 4, !dbg !757
  %164 = getelementptr inbounds nuw i8, ptr %2, i64 34, !dbg !758
  store i16 0, ptr %164, align 2, !dbg !759
  %165 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !760
  store i16 0, ptr %165, align 4, !dbg !761
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 24, !dbg !762
  %167 = getelementptr inbounds float, ptr addrspace(271) %166, i32 %1, !dbg !763
  %168 = load float, ptr addrspace(271) %167, align 4, !dbg !763
  %169 = fmul float %168, 3.000000e+01, !dbg !764
  %170 = fptosi float %169 to i32, !dbg !765
  %171 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !766
  store i32 %170, ptr %171, align 4, !dbg !767
  %172 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !768
  store float 0.000000e+00, ptr %172, align 4, !dbg !769
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 48, !dbg !770
  %174 = getelementptr inbounds float, ptr addrspace(271) %173, i32 %1, !dbg !771
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !772
  %176 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !773
  store float %175, ptr %176, align 4, !dbg !774
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 32, !dbg !775
  %178 = getelementptr inbounds float, ptr addrspace(271) %177, i32 %1, !dbg !776
  %179 = load float, ptr addrspace(271) %178, align 4, !dbg !777
  %180 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !778
  store float %179, ptr %180, align 4, !dbg !779
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 40, !dbg !780
  %182 = getelementptr inbounds float, ptr addrspace(271) %181, i32 %1, !dbg !781
  %183 = load float, ptr addrspace(271) %182, align 4, !dbg !782
  %184 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !783
  store float %183, ptr %184, align 4, !dbg !784
  %185 = getelementptr inbounds i32, ptr addrspace(271) %71, i32 %1, !dbg !785
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !786
  %187 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !787
  store i32 %186, ptr %187, align 4, !dbg !788
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 70, !dbg !789
  %189 = getelementptr inbounds i8, ptr addrspace(271) %188, i32 %1, !dbg !790
  %190 = load i8, ptr addrspace(271) %189, align 1, !dbg !791
  %191 = sext i8 %190 to i16, !dbg !792
  %192 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !793
  store i16 %191, ptr %192, align 4, !dbg !794
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 68, !dbg !795
  %194 = getelementptr inbounds i8, ptr addrspace(271) %193, i32 %1, !dbg !796
  %195 = load i8, ptr addrspace(271) %194, align 1, !dbg !797
  %196 = sext i8 %195 to i16, !dbg !798
  %197 = getelementptr inbounds nuw i8, ptr %2, i64 66, !dbg !799
  store i16 %196, ptr %197, align 2, !dbg !800
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 60, !dbg !801
  %199 = getelementptr inbounds i8, ptr addrspace(271) %198, i32 %1, !dbg !802
  %200 = load i8, ptr addrspace(271) %199, align 1, !dbg !803
  %201 = sext i8 %200 to i16, !dbg !804
  %202 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !805
  store i16 %201, ptr %202, align 4, !dbg !806
  %203 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !807
  store float 0.000000e+00, ptr %203, align 4, !dbg !808
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 110, !dbg !809
  %205 = getelementptr inbounds i8, ptr addrspace(271) %204, i32 %1, !dbg !810
  %206 = load i8, ptr addrspace(271) %205, align 1, !dbg !811
  %207 = sext i8 %206 to i16, !dbg !812
  %208 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !813
  store i16 %207, ptr %208, align 4, !dbg !814
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 112, !dbg !815
  %210 = getelementptr inbounds i8, ptr addrspace(271) %209, i32 %1, !dbg !816
  %211 = load i8, ptr addrspace(271) %210, align 1, !dbg !817
  %212 = sext i8 %211 to i16, !dbg !818
  %213 = getelementptr inbounds nuw i8, ptr %2, i64 74, !dbg !819
  store i16 %212, ptr %213, align 2, !dbg !820
  %214 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !821
  store float 1.000000e+00, ptr %214, align 4, !dbg !822
  %215 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !823
  store i8 -1, ptr %215, align 4, !dbg !824
  %216 = getelementptr inbounds nuw i8, ptr %2, i64 84, !dbg !825
  store float 1.000000e+00, ptr %216, align 4, !dbg !826
    #dbg_value(i32 0, !440, !DIExpression(), !534)
  %217 = getelementptr inbounds nuw i8, ptr %2, i64 88
  %218 = getelementptr inbounds nuw i8, ptr %2, i64 96
    #dbg_value(i32 0, !440, !DIExpression(), !534)
    #dbg_value(i64 0, !440, !DIExpression(), !534)
  store i8 -1, ptr %217, align 4, !dbg !827
  store float 0.000000e+00, ptr %218, align 4, !dbg !830
    #dbg_value(i64 1, !440, !DIExpression(), !534)
  %219 = getelementptr inbounds nuw i8, ptr %2, i64 89, !dbg !831
  store i8 -1, ptr %219, align 1, !dbg !832
  %220 = getelementptr inbounds nuw i8, ptr %2, i64 100, !dbg !833
  store float 0.000000e+00, ptr %220, align 4, !dbg !834
    #dbg_value(i64 2, !440, !DIExpression(), !534)
  %221 = getelementptr inbounds nuw i8, ptr %2, i64 90, !dbg !831
  store i8 -1, ptr %221, align 2, !dbg !835
  %222 = getelementptr inbounds nuw i8, ptr %2, i64 104, !dbg !833
  store float 0.000000e+00, ptr %222, align 4, !dbg !836
    #dbg_value(i64 3, !440, !DIExpression(), !534)
  %223 = getelementptr inbounds nuw i8, ptr %2, i64 91, !dbg !831
  store i8 -1, ptr %223, align 1, !dbg !837
  %224 = getelementptr inbounds nuw i8, ptr %2, i64 108, !dbg !833
  store float 0.000000e+00, ptr %224, align 4, !dbg !838
    #dbg_value(i64 4, !440, !DIExpression(), !534)
  %225 = getelementptr inbounds nuw i8, ptr %2, i64 92, !dbg !831
  store i8 -1, ptr %225, align 4, !dbg !839
  %226 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !833
  store float 0.000000e+00, ptr %226, align 4, !dbg !840
    #dbg_value(i64 5, !440, !DIExpression(), !534)
  %227 = getelementptr inbounds nuw i8, ptr %2, i64 93, !dbg !831
  store i8 -1, ptr %227, align 1, !dbg !841
  %228 = getelementptr inbounds nuw i8, ptr %2, i64 116, !dbg !833
  store float 0.000000e+00, ptr %228, align 4, !dbg !842
    #dbg_value(i64 6, !440, !DIExpression(), !534)
  %229 = getelementptr inbounds nuw i8, ptr %2, i64 94, !dbg !831
  store i8 -1, ptr %229, align 2, !dbg !843
  %230 = getelementptr inbounds nuw i8, ptr %2, i64 120, !dbg !833
  store float 0.000000e+00, ptr %230, align 4, !dbg !844
    #dbg_value(i64 7, !440, !DIExpression(), !534)
  %231 = getelementptr inbounds nuw i8, ptr %2, i64 95, !dbg !831
  store i8 -1, ptr %231, align 1, !dbg !845
  %232 = getelementptr inbounds nuw i8, ptr %2, i64 124, !dbg !833
  store float 0.000000e+00, ptr %232, align 4, !dbg !846
    #dbg_value(i64 8, !440, !DIExpression(), !534)
  %233 = getelementptr inbounds nuw i8, ptr %2, i64 132, !dbg !847
  store float 0x3FB9999980000000, ptr %233, align 4, !dbg !848
  %234 = getelementptr inbounds nuw i8, ptr %2, i64 136, !dbg !849
  store float 1.000000e+00, ptr %234, align 4, !dbg !850
  %235 = getelementptr inbounds nuw i8, ptr %2, i64 128, !dbg !851
  store i16 0, ptr %235, align 4, !dbg !852
  br label %441, !dbg !853

236:                                              ; preds = %67
  %237 = tail call ptr @BtlCharApi_GetPlayerSuperData(i32 noundef %0) #12, !dbg !854
  %238 = addrspacecast ptr %237 to ptr addrspace(271), !dbg !855
    #dbg_value(ptr addrspace(271) %238, !480, !DIExpression(), !856)
  %239 = add nsw i32 %1, -2, !dbg !857
    #dbg_value(i32 %239, !533, !DIExpression(), !856)
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 24, !dbg !858
  %241 = getelementptr inbounds nuw i16, ptr addrspace(271) %240, i32 %239, !dbg !859
  %242 = load i16, ptr addrspace(271) %241, align 2, !dbg !860
  store i16 %242, ptr %2, align 4, !dbg !861
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 30, !dbg !862
  %244 = getelementptr inbounds nuw i16, ptr addrspace(271) %243, i32 %239, !dbg !863
  %245 = load i16, ptr addrspace(271) %244, align 2, !dbg !864
  %246 = getelementptr inbounds nuw i8, ptr %2, i64 2, !dbg !865
  store i16 %245, ptr %246, align 2, !dbg !866
  %247 = icmp eq i32 %1, 4, !dbg !867
  %248 = select i1 %247, i8 2, i8 1, !dbg !868
  %249 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !869
  store i8 %248, ptr %249, align 4, !dbg !870
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 315, !dbg !871
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 %239, !dbg !872
  %252 = load i8, ptr addrspace(271) %251, align 1, !dbg !873
  %253 = getelementptr inbounds nuw i8, ptr %2, i64 5, !dbg !874
  store i8 %252, ptr %253, align 1, !dbg !875
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 144, !dbg !876
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 %239, !dbg !877
  %256 = load i8, ptr addrspace(271) %255, align 1, !dbg !878
  %257 = getelementptr inbounds nuw i8, ptr %2, i64 6, !dbg !879
  store i8 %256, ptr %257, align 2, !dbg !880
  %258 = getelementptr inbounds nuw i8, ptr %2, i64 7, !dbg !881
  store i8 0, ptr %258, align 1, !dbg !882
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 153, !dbg !883
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 %239, !dbg !884
  %261 = load i8, ptr addrspace(271) %260, align 1, !dbg !885
  %262 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !886
  store i8 %261, ptr %262, align 4, !dbg !887
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 147, !dbg !888
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 %239, !dbg !889
  %265 = load i8, ptr addrspace(271) %264, align 1, !dbg !890
  %266 = getelementptr inbounds nuw i8, ptr %2, i64 9, !dbg !891
  store i8 %265, ptr %266, align 1, !dbg !892
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 156, !dbg !893
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 %239, !dbg !894
  %269 = load i8, ptr addrspace(271) %268, align 1, !dbg !895
  %270 = getelementptr inbounds nuw i8, ptr %2, i64 10, !dbg !896
  store i8 %269, ptr %270, align 2, !dbg !897
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 159, !dbg !898
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %271, i32 %239, !dbg !899
  %273 = load i8, ptr addrspace(271) %272, align 1, !dbg !900
  %274 = getelementptr inbounds nuw i8, ptr %2, i64 11, !dbg !901
  store i8 %273, ptr %274, align 1, !dbg !902
  %275 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !903
  store i8 0, ptr %275, align 4, !dbg !904
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 312, !dbg !905
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 %239, !dbg !906
  %278 = load i8, ptr addrspace(271) %277, align 1, !dbg !907
  %279 = getelementptr inbounds nuw i8, ptr %2, i64 13, !dbg !908
  store i8 %278, ptr %279, align 1, !dbg !909
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 168, !dbg !910
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 %239, !dbg !911
  %282 = load i8, ptr addrspace(271) %281, align 1, !dbg !912
  %283 = getelementptr inbounds nuw i8, ptr %2, i64 14, !dbg !913
  store i8 %282, ptr %283, align 2, !dbg !914
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 171, !dbg !915
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 %239, !dbg !915
  %286 = load i8, ptr addrspace(271) %285, align 1, !dbg !916
  %287 = getelementptr inbounds nuw i8, ptr %2, i64 15, !dbg !917
  store i8 %286, ptr %287, align 1, !dbg !918
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 174, !dbg !919
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 %239, !dbg !919
  %290 = load i8, ptr addrspace(271) %289, align 1, !dbg !920
  %291 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !921
  store i8 %290, ptr %291, align 4, !dbg !922
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 177, !dbg !923
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 %239, !dbg !923
  %294 = load i8, ptr addrspace(271) %293, align 1, !dbg !924
  %295 = getelementptr inbounds nuw i8, ptr %2, i64 17, !dbg !925
  store i8 %294, ptr %295, align 1, !dbg !926
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 180, !dbg !927
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 %239, !dbg !927
  %298 = load i8, ptr addrspace(271) %297, align 1, !dbg !928
  %299 = getelementptr inbounds nuw i8, ptr %2, i64 18, !dbg !929
  store i8 %298, ptr %299, align 2, !dbg !930
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 183, !dbg !931
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 %239, !dbg !931
  %302 = load i8, ptr addrspace(271) %301, align 1, !dbg !932
  %303 = getelementptr inbounds nuw i8, ptr %2, i64 19, !dbg !933
  store i8 %302, ptr %303, align 1, !dbg !934
  %304 = getelementptr inbounds nuw i8, ptr %2, i64 22, !dbg !935
  store i16 -1, ptr %304, align 2, !dbg !936
  %305 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !937
  store i16 -1, ptr %305, align 4, !dbg !938
  %306 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !939
  store i16 -1, ptr %306, align 4, !dbg !940
  %307 = getelementptr inbounds nuw i8, ptr %2, i64 26, !dbg !941
  store i16 -1, ptr %307, align 2, !dbg !942
  %308 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !943
  store i16 -1, ptr %308, align 4, !dbg !944
  %309 = getelementptr inbounds nuw i8, ptr %2, i64 30, !dbg !945
  store i16 -1, ptr %309, align 2, !dbg !946
  %310 = getelementptr inbounds nuw i8, ptr %2, i64 34, !dbg !947
  store i16 0, ptr %310, align 2, !dbg !948
  %311 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !949
  store i16 0, ptr %311, align 4, !dbg !950
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 36, !dbg !951
  %313 = getelementptr inbounds nuw float, ptr addrspace(271) %312, i32 %239, !dbg !952
  %314 = load float, ptr addrspace(271) %313, align 4, !dbg !952
  %315 = fmul float %314, 3.000000e+01, !dbg !953
  %316 = fptosi float %315 to i32, !dbg !954
  %317 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !955
  store i32 %316, ptr %317, align 4, !dbg !956
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 48, !dbg !957
  %319 = getelementptr inbounds nuw float, ptr addrspace(271) %318, i32 %239, !dbg !958
  %320 = load float, ptr addrspace(271) %319, align 4, !dbg !959
  %321 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !960
  store float %320, ptr %321, align 4, !dbg !961
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 108, !dbg !962
  %323 = getelementptr inbounds nuw float, ptr addrspace(271) %322, i32 %239, !dbg !963
  %324 = load float, ptr addrspace(271) %323, align 4, !dbg !964
  %325 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !965
  store float %324, ptr %325, align 4, !dbg !966
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 84, !dbg !967
  %327 = getelementptr inbounds nuw float, ptr addrspace(271) %326, i32 %239, !dbg !968
  %328 = load float, ptr addrspace(271) %327, align 4, !dbg !969
  %329 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !970
  store float %328, ptr %329, align 4, !dbg !971
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 96, !dbg !972
  %331 = getelementptr inbounds nuw float, ptr addrspace(271) %330, i32 %239, !dbg !973
  %332 = load float, ptr addrspace(271) %331, align 4, !dbg !974
  %333 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !975
  store float %332, ptr %333, align 4, !dbg !976
  %334 = getelementptr inbounds nuw i32, ptr addrspace(271) %238, i32 %239, !dbg !977
  %335 = load i32, ptr addrspace(271) %334, align 4, !dbg !978
  %336 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !979
  store i32 %335, ptr %336, align 4, !dbg !980
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 165, !dbg !981
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 %239, !dbg !982
  %339 = load i8, ptr addrspace(271) %338, align 1, !dbg !983
  %340 = sext i8 %339 to i16, !dbg !984
  %341 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !985
  store i16 %340, ptr %341, align 4, !dbg !986
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 162, !dbg !987
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %342, i32 %239, !dbg !988
  %344 = load i8, ptr addrspace(271) %343, align 1, !dbg !989
  %345 = sext i8 %344 to i16, !dbg !990
  %346 = getelementptr inbounds nuw i8, ptr %2, i64 66, !dbg !991
  store i16 %345, ptr %346, align 2, !dbg !992
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 150, !dbg !993
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 %239, !dbg !994
  %349 = load i8, ptr addrspace(271) %348, align 1, !dbg !995
  %350 = sext i8 %349 to i16, !dbg !996
  %351 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !997
  store i16 %350, ptr %351, align 4, !dbg !998
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 532, !dbg !999
  %353 = getelementptr inbounds nuw float, ptr addrspace(271) %352, i32 %239, !dbg !1000
  %354 = load float, ptr addrspace(271) %353, align 4, !dbg !1001
  %355 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !1002
  store float %354, ptr %355, align 4, !dbg !1003
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 348, !dbg !1004
  %357 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 %239, !dbg !1005
  %358 = load i8, ptr addrspace(271) %357, align 1, !dbg !1006
  %359 = sext i8 %358 to i16, !dbg !1007
  %360 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !1008
  store i16 %359, ptr %360, align 4, !dbg !1009
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 351, !dbg !1010
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 %239, !dbg !1011
  %363 = load i8, ptr addrspace(271) %362, align 1, !dbg !1012
  %364 = sext i8 %363 to i16, !dbg !1013
  %365 = getelementptr inbounds nuw i8, ptr %2, i64 74, !dbg !1014
  store i16 %364, ptr %365, align 2, !dbg !1015
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 120, !dbg !1016
  %367 = getelementptr inbounds nuw float, ptr addrspace(271) %366, i32 %239, !dbg !1017
  %368 = load float, ptr addrspace(271) %367, align 4, !dbg !1018
  %369 = getelementptr inbounds nuw i8, ptr %2, i64 84, !dbg !1019
  store float %368, ptr %369, align 4, !dbg !1020
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 132, !dbg !1021
  %371 = getelementptr inbounds nuw float, ptr addrspace(271) %370, i32 %239, !dbg !1022
  %372 = load float, ptr addrspace(271) %371, align 4, !dbg !1023
  %373 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !1024
  store float %372, ptr %373, align 4, !dbg !1025
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 354, !dbg !1026
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %374, i32 %239, !dbg !1027
  %376 = load i8, ptr addrspace(271) %375, align 1, !dbg !1028
  %377 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1029
  store i8 %376, ptr %377, align 4, !dbg !1030
    #dbg_value(i32 0, !440, !DIExpression(), !534)
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 186
  %379 = getelementptr i8, ptr addrspace(271) %378, i32 %239, !dbg !1031
  %380 = getelementptr inbounds nuw i8, ptr %2, i64 88
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 212
  %382 = getelementptr float, ptr addrspace(271) %381, i32 %239, !dbg !1031
  %383 = getelementptr inbounds nuw i8, ptr %2, i64 96
    #dbg_value(i32 0, !440, !DIExpression(), !534)
    #dbg_value(i64 0, !440, !DIExpression(), !534)
  %384 = load i8, ptr addrspace(271) %379, align 1, !dbg !1032
  store i8 %384, ptr %380, align 4, !dbg !1035
  %385 = load float, ptr addrspace(271) %382, align 4, !dbg !1036
  store float %385, ptr %383, align 4, !dbg !1037
    #dbg_value(i64 1, !440, !DIExpression(), !534)
  %386 = getelementptr i8, ptr addrspace(271) %379, i32 3, !dbg !1038
  %387 = load i8, ptr addrspace(271) %386, align 1, !dbg !1039
  %388 = getelementptr inbounds nuw i8, ptr %2, i64 89, !dbg !1040
  store i8 %387, ptr %388, align 1, !dbg !1041
  %389 = getelementptr i8, ptr addrspace(271) %382, i32 12, !dbg !1042
  %390 = load float, ptr addrspace(271) %389, align 4, !dbg !1043
  %391 = getelementptr inbounds nuw i8, ptr %2, i64 100, !dbg !1044
  store float %390, ptr %391, align 4, !dbg !1045
    #dbg_value(i64 2, !440, !DIExpression(), !534)
  %392 = getelementptr i8, ptr addrspace(271) %379, i32 6, !dbg !1038
  %393 = load i8, ptr addrspace(271) %392, align 1, !dbg !1046
  %394 = getelementptr inbounds nuw i8, ptr %2, i64 90, !dbg !1040
  store i8 %393, ptr %394, align 2, !dbg !1047
  %395 = getelementptr i8, ptr addrspace(271) %382, i32 24, !dbg !1042
  %396 = load float, ptr addrspace(271) %395, align 4, !dbg !1048
  %397 = getelementptr inbounds nuw i8, ptr %2, i64 104, !dbg !1044
  store float %396, ptr %397, align 4, !dbg !1049
    #dbg_value(i64 3, !440, !DIExpression(), !534)
  %398 = getelementptr i8, ptr addrspace(271) %379, i32 9, !dbg !1038
  %399 = load i8, ptr addrspace(271) %398, align 1, !dbg !1050
  %400 = getelementptr inbounds nuw i8, ptr %2, i64 91, !dbg !1040
  store i8 %399, ptr %400, align 1, !dbg !1051
  %401 = getelementptr i8, ptr addrspace(271) %382, i32 36, !dbg !1042
  %402 = load float, ptr addrspace(271) %401, align 4, !dbg !1052
  %403 = getelementptr inbounds nuw i8, ptr %2, i64 108, !dbg !1044
  store float %402, ptr %403, align 4, !dbg !1053
    #dbg_value(i64 4, !440, !DIExpression(), !534)
  %404 = getelementptr i8, ptr addrspace(271) %379, i32 12, !dbg !1038
  %405 = load i8, ptr addrspace(271) %404, align 1, !dbg !1054
  %406 = getelementptr inbounds nuw i8, ptr %2, i64 92, !dbg !1040
  store i8 %405, ptr %406, align 4, !dbg !1055
  %407 = getelementptr i8, ptr addrspace(271) %382, i32 48, !dbg !1042
  %408 = load float, ptr addrspace(271) %407, align 4, !dbg !1056
  %409 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !1044
  store float %408, ptr %409, align 4, !dbg !1057
    #dbg_value(i64 5, !440, !DIExpression(), !534)
  %410 = getelementptr i8, ptr addrspace(271) %379, i32 15, !dbg !1038
  %411 = load i8, ptr addrspace(271) %410, align 1, !dbg !1058
  %412 = getelementptr inbounds nuw i8, ptr %2, i64 93, !dbg !1040
  store i8 %411, ptr %412, align 1, !dbg !1059
  %413 = getelementptr i8, ptr addrspace(271) %382, i32 60, !dbg !1042
  %414 = load float, ptr addrspace(271) %413, align 4, !dbg !1060
  %415 = getelementptr inbounds nuw i8, ptr %2, i64 116, !dbg !1044
  store float %414, ptr %415, align 4, !dbg !1061
    #dbg_value(i64 6, !440, !DIExpression(), !534)
  %416 = getelementptr i8, ptr addrspace(271) %379, i32 18, !dbg !1038
  %417 = load i8, ptr addrspace(271) %416, align 1, !dbg !1062
  %418 = getelementptr inbounds nuw i8, ptr %2, i64 94, !dbg !1040
  store i8 %417, ptr %418, align 2, !dbg !1063
  %419 = getelementptr i8, ptr addrspace(271) %382, i32 72, !dbg !1042
  %420 = load float, ptr addrspace(271) %419, align 4, !dbg !1064
  %421 = getelementptr inbounds nuw i8, ptr %2, i64 120, !dbg !1044
  store float %420, ptr %421, align 4, !dbg !1065
    #dbg_value(i64 7, !440, !DIExpression(), !534)
  %422 = getelementptr i8, ptr addrspace(271) %379, i32 21, !dbg !1038
  %423 = load i8, ptr addrspace(271) %422, align 1, !dbg !1066
  %424 = getelementptr inbounds nuw i8, ptr %2, i64 95, !dbg !1040
  store i8 %423, ptr %424, align 1, !dbg !1067
  %425 = getelementptr i8, ptr addrspace(271) %382, i32 84, !dbg !1042
  %426 = load float, ptr addrspace(271) %425, align 4, !dbg !1068
  %427 = getelementptr inbounds nuw i8, ptr %2, i64 124, !dbg !1044
  store float %426, ptr %427, align 4, !dbg !1069
    #dbg_value(i64 8, !440, !DIExpression(), !534)
  %428 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 308, !dbg !1070
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 %239, !dbg !1071
  %430 = load i8, ptr addrspace(271) %429, align 1, !dbg !1072
  %431 = sext i8 %430 to i16, !dbg !1073
  %432 = getelementptr inbounds nuw i8, ptr %2, i64 128, !dbg !1074
  store i16 %431, ptr %432, align 4, !dbg !1075
  %433 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 72, !dbg !1076
  %434 = getelementptr inbounds nuw float, ptr addrspace(271) %433, i32 %239, !dbg !1077
  %435 = load float, ptr addrspace(271) %434, align 4, !dbg !1078
  %436 = getelementptr inbounds nuw i8, ptr %2, i64 132, !dbg !1079
  store float %435, ptr %436, align 4, !dbg !1080
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 60, !dbg !1081
  %438 = getelementptr inbounds nuw float, ptr addrspace(271) %437, i32 %239, !dbg !1082
  %439 = load float, ptr addrspace(271) %438, align 4, !dbg !1083
  %440 = getelementptr inbounds nuw i8, ptr %2, i64 136, !dbg !1084
  store float %439, ptr %440, align 4, !dbg !1085
  br label %441

441:                                              ; preds = %69, %236, %7
  ret void, !dbg !1086
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !1087 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1091 dso_local ptr @BtlCharApi_GetPlayerSkillData(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !1094 dso_local ptr @BtlCharApi_GetPlayerSuperData(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftShot_GetSlot(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1095 {
    #dbg_value(i32 %0, !1100, !DIExpression(), !1117)
    #dbg_value(i32 %1, !1101, !DIExpression(), !1117)
  %3 = tail call i32 @Port_StoryTechniqueDonor(i32 noundef %0) #12, !dbg !1118
    #dbg_value(i32 %3, !1102, !DIExpression(), !1119)
  %4 = icmp sgt i32 %3, -1, !dbg !1120
  %5 = icmp eq i32 %1, 4
  %6 = and i1 %5, %4, !dbg !1122
  %7 = select i1 %6, i32 %3, i32 %0, !dbg !1122
    #dbg_value(i32 %7, !1100, !DIExpression(), !1117)
  %8 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !1123
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1124
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1124
  %11 = getelementptr inbounds %struct.EftHChar, ptr addrspace(271) %10, i32 %7, !dbg !1125
    #dbg_value(ptr addrspace(271) %11, !1104, !DIExpression(), !1117)
  %12 = getelementptr inbounds %struct.EftHSlot, ptr addrspace(271) %11, i32 %1, !dbg !1126
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1127
  ret ptr %13, !dbg !1128
}

; Function Attrs: noimplicitfloat
declare !dbg !1129 dso_local i32 @Port_StoryTechniqueDonor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_CreateSlotTask(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1132 {
    #dbg_value(i32 %0, !1136, !DIExpression(), !1151)
    #dbg_value(i32 %1, !1137, !DIExpression(), !1151)
  %3 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !1152
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1153
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1153
  %6 = getelementptr inbounds %struct.EftHChar, ptr addrspace(271) %5, i32 %0, !dbg !1154
    #dbg_value(ptr addrspace(271) %6, !1138, !DIExpression(), !1151)
  %7 = getelementptr inbounds %struct.EftHSlot, ptr addrspace(271) %6, i32 %1, !dbg !1155
    #dbg_value(ptr addrspace(271) %7, !1139, !DIExpression(), !1151)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !1156
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1156
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 13, !dbg !1157
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !1157
  %12 = sext i8 %11 to i64, !dbg !1158
  %13 = getelementptr %struct.EftShotClassRow, ptr @gEftShotClass, i64 %12, !dbg !1159
  %14 = getelementptr i8, ptr %13, i64 12, !dbg !1159
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !1160
    #dbg_value(ptr addrspace(271) %15, !1140, !DIExpression(), !1151)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1161
  br i1 %16, label %27, label %17, !dbg !1163

17:                                               ; preds = %2
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !1164
  store i32 %0, ptr addrspace(271) %18, align 4, !dbg !1166
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1320, !dbg !1167
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !1167
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1168
  %22 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1169
  %23 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1170
  %24 = tail call ptr @BtlTaskList_AddTail(ptr noundef %21, ptr noundef %22, ptr noundef %23) #12, !dbg !1171
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !1172
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !1173
  store ptr addrspace(271) %25, ptr addrspace(271) %26, align 4, !dbg !1174
  br label %27, !dbg !1175

27:                                               ; preds = %17, %2
  ret void, !dbg !1176
}

; Function Attrs: noimplicitfloat
declare !dbg !1177 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_Start(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1181 {
    #dbg_value(ptr %0, !1186, !DIExpression(), !1194)
  %2 = load i32, ptr %0, align 4, !dbg !1195
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1196
  %4 = load i32, ptr %3, align 4, !dbg !1196
    #dbg_value(i32 %2, !1100, !DIExpression(), !1197)
    #dbg_value(i32 %4, !1101, !DIExpression(), !1197)
  %5 = tail call i32 @Port_StoryTechniqueDonor(i32 noundef %2) #12, !dbg !1199
    #dbg_value(i32 %5, !1102, !DIExpression(), !1200)
  %6 = icmp sgt i32 %5, -1, !dbg !1201
  %7 = icmp eq i32 %4, 4
  %8 = and i1 %7, %6, !dbg !1202
  %9 = select i1 %8, i32 %5, i32 %2, !dbg !1202
    #dbg_value(i32 %9, !1100, !DIExpression(), !1197)
  %10 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !1203
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1204
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1204
  %13 = getelementptr inbounds %struct.EftHChar, ptr addrspace(271) %12, i32 %9, !dbg !1205
    #dbg_value(ptr addrspace(271) %13, !1104, !DIExpression(), !1197)
  %14 = getelementptr inbounds %struct.EftHSlot, ptr addrspace(271) %13, i32 %4, !dbg !1206
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1207
    #dbg_value(ptr addrspace(271) %14, !1187, !DIExpression(), !1194)
  %16 = icmp eq ptr addrspace(271) %14, null, !dbg !1208
  br i1 %16, label %114, label %17, !dbg !1210

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !1211
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !1211
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1213
  br i1 %20, label %114, label %21, !dbg !1214

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 36, !dbg !1215
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1215
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 13, !dbg !1216
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !1216
  %26 = sext i8 %25 to i64, !dbg !1217
  %27 = getelementptr %struct.EftShotClassRow, ptr @gEftShotClass, i64 %26, !dbg !1218
  %28 = getelementptr i8, ptr %27, i64 16, !dbg !1219
  %29 = load ptr addrspace(271), ptr %28, align 4, !dbg !1220
    #dbg_value(ptr addrspace(271) %29, !1188, !DIExpression(), !1194)
  %30 = load i32, ptr %0, align 4, !dbg !1221
  %31 = tail call i32 @Port_StoryTechniqueDonor(i32 noundef %30) #12, !dbg !1224
  %32 = icmp sgt i32 %31, -1, !dbg !1225
  br i1 %32, label %33, label %42, !dbg !1226

33:                                               ; preds = %21
  %34 = load i32, ptr %0, align 4, !dbg !1227
  %35 = load i32, ptr %3, align 4, !dbg !1228
  %36 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1229
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 13, !dbg !1230
  %38 = load i8, ptr addrspace(271) %37, align 1, !dbg !1230
  %39 = sext i8 %38 to i32, !dbg !1231
  %40 = load i16, ptr addrspace(271) %36, align 4, !dbg !1232
  %41 = sext i16 %40 to i32, !dbg !1233
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %34, i32 noundef %35, i32 noundef %39, i32 noundef %41) #12, !dbg !1234
  br label %42, !dbg !1234

42:                                               ; preds = %33, %21
  %43 = icmp eq ptr addrspace(271) %29, null, !dbg !1235
  br i1 %43, label %114, label %44, !dbg !1237

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 40, !dbg !1238
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !1239
    #dbg_value(ptr addrspace(271) %46, !1189, !DIExpression(), !1194)
  %p32fix.1 = addrspacecast ptr addrspace(271) %14 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %p32fix.1, ptr noundef nonnull align 4 dereferenceable(28) %0, i64 28, i1 false), !dbg !1240
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !1241
  store i32 0, ptr addrspace(271) %47, align 4, !dbg !1242
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1243
  %49 = load float, ptr %48, align 4, !dbg !1243
  %50 = fmul float %49, 3.000000e+01, !dbg !1244
  %51 = fptosi float %50 to i32, !dbg !1245
  %52 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1246
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 40, !dbg !1247
  store i32 %51, ptr addrspace(271) %53, align 4, !dbg !1248
  %54 = load i32, ptr %0, align 4, !dbg !1249
  %55 = tail call i32 @Port_StoryTechniqueDonor(i32 noundef %54) #12, !dbg !1252
  %56 = icmp sgt i32 %55, -1, !dbg !1253
  %57 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1254
  br i1 %56, label %58, label %64, !dbg !1255

58:                                               ; preds = %44
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 40, !dbg !1256
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1256
  %61 = icmp slt i32 %60, 1200, !dbg !1257
  br i1 %61, label %62, label %64, !dbg !1258

62:                                               ; preds = %58
  store i32 1200, ptr addrspace(271) %59, align 4, !dbg !1259
  %63 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1254
  br label %64, !dbg !1260

64:                                               ; preds = %62, %58, %44
  %65 = phi ptr addrspace(271) [ %63, %62 ], [ %57, %58 ], [ %57, %44 ], !dbg !1254
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1261
  %67 = load float, ptr %66, align 4, !dbg !1262
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 52, !dbg !1263
  store float %67, ptr addrspace(271) %68, align 4, !dbg !1264
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1265
  %70 = load float, ptr %69, align 4, !dbg !1266
  %71 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1267
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 56, !dbg !1268
  store float %70, ptr addrspace(271) %72, align 4, !dbg !1269
  %73 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1270
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 4, !dbg !1272
  %75 = load i8, ptr addrspace(271) %74, align 4, !dbg !1272
  %76 = icmp eq i8 %75, 0, !dbg !1273
  br i1 %76, label %77, label %79, !dbg !1274

77:                                               ; preds = %64
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 40, !dbg !1275
  store i32 60, ptr addrspace(271) %78, align 4, !dbg !1277
  br label %79, !dbg !1278

79:                                               ; preds = %77, %64
  %80 = load i32, ptr %0, align 4, !dbg !1279
  %81 = load i32, ptr %3, align 4, !dbg !1280
  tail call void @EftShot_SetCurSlot(i32 noundef %80, i32 noundef %81) #12, !dbg !1281
  %82 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1282
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 40, !dbg !1283
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1284
    #dbg_value(i32 %84, !1190, !DIExpression(), !1285)
    #dbg_value(ptr %15, !1286, !DIExpression(), !1293)
    #dbg_value(float 0x40397FFFE0000000, !1291, !DIExpression(), !1293)
  %85 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !1295
  %86 = load ptr addrspace(271), ptr %85, align 4, !dbg !1296
    #dbg_value(ptr addrspace(271) %86, !1292, !DIExpression(), !1293)
  %87 = icmp eq ptr addrspace(271) %86, null, !dbg !1297
  br i1 %87, label %106, label %88, !dbg !1299

88:                                               ; preds = %79
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 4, !dbg !1300
  %90 = load i8, ptr addrspace(271) %89, align 4, !dbg !1301
  switch i8 %90, label %106 [
    i8 2, label %96
    i8 1, label %91
  ], !dbg !1302

91:                                               ; preds = %88
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 5, !dbg !1303
  %93 = load i8, ptr addrspace(271) %92, align 1, !dbg !1303
  %94 = icmp eq i8 %93, 5, !dbg !1306
  %95 = select i1 %94, float 0x4037FFFFE0000000, float 0x40397FFFE0000000, !dbg !1307
  br label %106, !dbg !1307

96:                                               ; preds = %88
    #dbg_value(float 0x4037FFFFE0000000, !1291, !DIExpression(), !1293)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 5, !dbg !1308
  %98 = load i8, ptr addrspace(271) %97, align 1, !dbg !1308
  %99 = icmp eq i8 %98, 5, !dbg !1310
  %100 = select i1 %99, float 0x4037FFFFE0000000, float 0x40437FFFE0000000, !dbg !1311
    #dbg_value(float %100, !1291, !DIExpression(), !1293)
  %101 = load i16, ptr addrspace(271) %86, align 4, !dbg !1312
  %102 = icmp eq i16 %101, 616, !dbg !1314
  %103 = select i1 %102, float 0x4034FFFFE0000000, float %100, !dbg !1315
    #dbg_value(float %103, !1291, !DIExpression(), !1293)
  %104 = icmp eq i16 %101, 656, !dbg !1316
  %105 = select i1 %104, float 0.000000e+00, float %103, !dbg !1318
    #dbg_value(float %105, !1291, !DIExpression(), !1293)
  br label %106, !dbg !1318

106:                                              ; preds = %79, %88, %91, %96
  %107 = phi float [ 0x40397FFFE0000000, %79 ], [ 0x40397FFFE0000000, %88 ], [ %105, %96 ], [ %95, %91 ], !dbg !1293
    #dbg_value(float %107, !1192, !DIExpression(), !1285)
    #dbg_value(ptr addrspace(271) %14, !1193, !DIExpression(), !1285)
  %108 = fptosi float %107 to i32, !dbg !1319
  tail call void @EftTechEvt_Start(ptr noundef nonnull %15, i32 noundef %108, i32 noundef %84) #12, !dbg !1320
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 36, !dbg !1321
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !1321
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !1322
  %112 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1323
  %113 = tail call ptr @BtlTaskList_AddTail(ptr noundef %111, ptr noundef %112, ptr noundef nonnull %15) #12, !dbg !1324
  br label %114, !dbg !1325

114:                                              ; preds = %42, %17, %1, %106
  ret void, !dbg !1326
}

; Function Attrs: noimplicitfloat
declare !dbg !1327 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !1332 dso_local void @EftShot_SetCurSlot(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftShot_GetLeadTime(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !1287 {
    #dbg_value(ptr %0, !1286, !DIExpression(), !1333)
    #dbg_value(float 0x40397FFFE0000000, !1291, !DIExpression(), !1333)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1334
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1335
    #dbg_value(ptr addrspace(271) %3, !1292, !DIExpression(), !1333)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1336
  br i1 %4, label %23, label %5, !dbg !1337

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1338
  %7 = load i8, ptr addrspace(271) %6, align 4, !dbg !1339
  switch i8 %7, label %23 [
    i8 2, label %13
    i8 1, label %8
  ], !dbg !1340

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5, !dbg !1341
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !1341
  %11 = icmp eq i8 %10, 5, !dbg !1342
  %12 = select i1 %11, float 0x4037FFFFE0000000, float 0x40397FFFE0000000, !dbg !1343
  br label %23, !dbg !1343

13:                                               ; preds = %5
    #dbg_value(float 0x4037FFFFE0000000, !1291, !DIExpression(), !1333)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5, !dbg !1344
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !1344
  %16 = icmp eq i8 %15, 5, !dbg !1345
  %17 = select i1 %16, float 0x4037FFFFE0000000, float 0x40437FFFE0000000, !dbg !1346
    #dbg_value(float %17, !1291, !DIExpression(), !1333)
  %18 = load i16, ptr addrspace(271) %3, align 4, !dbg !1347
  %19 = icmp eq i16 %18, 616, !dbg !1348
  %20 = select i1 %19, float 0x4034FFFFE0000000, float %17, !dbg !1349
    #dbg_value(float %20, !1291, !DIExpression(), !1333)
  %21 = icmp eq i16 %18, 656, !dbg !1350
  %22 = select i1 %21, float 0.000000e+00, float %20, !dbg !1351
    #dbg_value(float %22, !1291, !DIExpression(), !1333)
  br label %23, !dbg !1351

23:                                               ; preds = %8, %5, %13, %1
  %24 = phi float [ 0x40397FFFE0000000, %1 ], [ 0x40397FFFE0000000, %5 ], [ %22, %13 ], [ %12, %8 ], !dbg !1333
  ret float %24, !dbg !1352
}

; Function Attrs: noimplicitfloat
declare !dbg !1353 dso_local void @EftTechEvt_Start(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_DestroyChar(i32 noundef %0) local_unnamed_addr #0 !dbg !1356 {
    #dbg_value(i32 %0, !1360, !DIExpression(), !1362)
  %2 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !1363
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !1364
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1364
  %5 = getelementptr inbounds %struct.EftHChar, ptr addrspace(271) %4, i32 %0, !dbg !1365
    #dbg_value(ptr addrspace(271) %5, !1361, !DIExpression(), !1362)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1324, !dbg !1366
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1366
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1368
  br i1 %8, label %18, label %9, !dbg !1369

9:                                                ; preds = %1
  %10 = icmp eq i32 %0, 0, !dbg !1370
  %11 = add i32 %0, -2, !dbg !1372
  %12 = icmp ult i32 %11, 14, !dbg !1372
  %13 = add nuw nsw i32 %0, 3, !dbg !1372
  %14 = select i1 %12, i32 %13, i32 3, !dbg !1372
  %15 = select i1 %10, i32 2, i32 %14, !dbg !1372
  tail call void @BtlScene_Reset(i32 noundef %15) #12, !dbg !1373
  tail call void @EftShot_SetCharPool(i32 noundef %0) #12, !dbg !1374
  %16 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1375
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1376
  tail call void @BtlTask_Kill(ptr noundef %17) #12, !dbg !1377
  store ptr addrspace(271) null, ptr addrspace(271) %6, align 4, !dbg !1378
  br label %18, !dbg !1379

18:                                               ; preds = %9, %1
  ret void, !dbg !1380
}

; Function Attrs: noimplicitfloat
declare !dbg !1381 dso_local void @BtlScene_Reset(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1382 dso_local void @EftShot_SetCharPool(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1383 dso_local void @BtlTask_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_CreateChar(i32 noundef %0) local_unnamed_addr #0 !dbg !1386 {
  %2 = alloca i32, align 4, !DIAssignID !1391
    #dbg_assign(i1 poison, !1390, !DIExpression(), !1391, ptr %2, !DIExpression(), !1392)
    #dbg_value(i32 %0, !1388, !DIExpression(), !1392)
  %3 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !1393
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1394
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1394
  %6 = getelementptr inbounds %struct.EftHChar, ptr addrspace(271) %5, i32 %0, !dbg !1395
    #dbg_value(ptr addrspace(271) %6, !1389, !DIExpression(), !1392)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1396
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1324, !dbg !1397
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1397
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1399
  br i1 %9, label %10, label %15, !dbg !1400

10:                                               ; preds = %1
  store i32 %0, ptr %2, align 4, !dbg !1401, !DIAssignID !1403
    #dbg_assign(i32 %0, !1390, !DIExpression(), !1403, ptr %2, !DIExpression(), !1392)
  %11 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1404
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1405
  %13 = call ptr @BtlTaskList_AddTail(ptr noundef %12, ptr noundef nonnull @gEftShotCharClass, ptr noundef nonnull %2) #12, !dbg !1406
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !1407
  store ptr addrspace(271) %14, ptr addrspace(271) %7, align 4, !dbg !1408
  br label %15, !dbg !1409

15:                                               ; preds = %10, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1410
  ret void, !dbg !1411
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftShot_GetCharPack(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1412 {
    #dbg_value(i32 %0, !1416, !DIExpression(), !1418)
    #dbg_value(i32 %1, !1417, !DIExpression(), !1418)
  %3 = tail call i32 @BtlCharApi_GetPlayerObjUnk9C(i32 noundef %0, i32 noundef %1) #12, !dbg !1419
  ret i32 %3, !dbg !1420
}

; Function Attrs: noimplicitfloat
declare !dbg !1421 dso_local i32 @BtlCharApi_GetPlayerObjUnk9C(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotNullGroup_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1424 {
    #dbg_value(ptr %0, !1426, !DIExpression(), !1427)
  %2 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 8) #12, !dbg !1428
  ret void, !dbg !1429
}

; Function Attrs: noimplicitfloat
declare !dbg !1430 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftShotNullGroup_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #5 !dbg !1433 {
    #dbg_value(ptr %0, !1435, !DIExpression(), !1436)
  ret void, !dbg !1437
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftShotNullGroup_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #5 !dbg !1438 {
    #dbg_value(ptr %0, !1440, !DIExpression(), !1441)
  ret void, !dbg !1442
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotNull_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1443 {
    #dbg_value(ptr %0, !1447, !DIExpression(), !1450)
    #dbg_value(ptr %1, !1448, !DIExpression(), !1450)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1451
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1452
    #dbg_value(ptr addrspace(271) %4, !1449, !DIExpression(), !1450)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1453
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 8) #12, !dbg !1454
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1455
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1456
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 4, !dbg !1457
  ret void, !dbg !1458
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftShotNull_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #5 !dbg !1459 {
    #dbg_value(ptr %0, !1461, !DIExpression(), !1462)
  ret void, !dbg !1463
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotNull_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1464 {
    #dbg_value(ptr %0, !1466, !DIExpression(), !1467)
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !1468
  ret void, !dbg !1469
}

; Function Attrs: noimplicitfloat
declare !dbg !1470 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotNull_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1471 {
    #dbg_value(ptr %0, !1473, !DIExpression(), !1475)
    #dbg_value(ptr addrspace(271) poison, !1474, !DIExpression(), !1475)
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !1475
  ret void, !dbg !1476
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftShotNull_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #5 !dbg !1477 {
    #dbg_value(ptr %0, !1479, !DIExpression(), !1480)
  ret void, !dbg !1481
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftShotNull_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #5 !dbg !1482 {
    #dbg_value(ptr %0, !1484, !DIExpression(), !1485)
  ret void, !dbg !1486
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftVolley_AllocShot(ptr noundef %0) local_unnamed_addr #0 !dbg !1487 {
    #dbg_value(ptr %0, !1493, !DIExpression(), !1498)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1472, !dbg !1499
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1500
    #dbg_value(ptr addrspace(271) %3, !1494, !DIExpression(), !1498)
    #dbg_value(ptr addrspace(271) null, !1496, !DIExpression(), !1498)
    #dbg_value(i32 0, !1497, !DIExpression(), !1498)
  br label %4, !dbg !1501

4:                                                ; preds = %1, %14
  %5 = phi i32 [ 0, %1 ], [ %16, %14 ]
  %6 = phi ptr addrspace(271) [ null, %1 ], [ %15, %14 ]
  %7 = phi ptr addrspace(271) [ %3, %1 ], [ %17, %14 ]
    #dbg_value(i32 %5, !1497, !DIExpression(), !1498)
    #dbg_value(ptr addrspace(271) %6, !1496, !DIExpression(), !1498)
    #dbg_value(ptr addrspace(271) %7, !1494, !DIExpression(), !1498)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !1502
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1502
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1506
  br i1 %10, label %11, label %14, !dbg !1507

11:                                               ; preds = %4
    #dbg_value(ptr addrspace(271) %7, !1496, !DIExpression(), !1498)
  %12 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1508
  %13 = tail call ptr @memset(ptr noundef %12, i32 noundef 0, i32 noundef 80) #12, !dbg !1510
  br label %14, !dbg !1511

14:                                               ; preds = %4, %11
  %15 = phi ptr addrspace(271) [ %7, %11 ], [ %6, %4 ], !dbg !1498
    #dbg_value(ptr addrspace(271) %15, !1496, !DIExpression(), !1498)
  %16 = add nuw nsw i32 %5, 1, !dbg !1512
    #dbg_value(i32 %16, !1497, !DIExpression(), !1498)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !1513
    #dbg_value(ptr addrspace(271) %17, !1494, !DIExpression(), !1498)
  %18 = icmp eq i32 %16, 30, !dbg !1514
  br i1 %18, label %19, label %4, !dbg !1515, !llvm.loop !1516

19:                                               ; preds = %14
  %20 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1519
  ret ptr %20, !dbg !1520
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolley_Fire(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !1521 {
  %5 = alloca %struct.EftVolleyShotArg, align 4, !DIAssignID !1577
    #dbg_assign(i1 poison, !1539, !DIExpression(), !1577, ptr %5, !DIExpression(), !1578)
    #dbg_value(i32 %0, !1525, !DIExpression(), !1579)
    #dbg_value(ptr %1, !1526, !DIExpression(), !1579)
    #dbg_value(i32 %2, !1527, !DIExpression(), !1579)
    #dbg_value(i32 %3, !1528, !DIExpression(), !1579)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1580
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1581
    #dbg_value(ptr addrspace(271) %7, !1529, !DIExpression(), !1579)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144, !dbg !1582
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !1583
    #dbg_value(ptr addrspace(271) %9, !1530, !DIExpression(), !1579)
    #dbg_value(i32 1, !1531, !DIExpression(), !1579)
  %10 = icmp eq i32 %2, 1, !dbg !1584
  br i1 %10, label %11, label %18, !dbg !1586

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36, !dbg !1587
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1587
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 68, !dbg !1589
  %15 = load i16, ptr addrspace(271) %14, align 4, !dbg !1590
    #dbg_value(i16 %15, !1531, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1579)
  %16 = tail call i16 @llvm.smax.i16(i16 %15, i16 1), !dbg !1591
  %17 = zext nneg i16 %16 to i32, !dbg !1591
    #dbg_value(i32 %17, !1531, !DIExpression(), !1579)
  br label %18, !dbg !1593

18:                                               ; preds = %11, %4
  %19 = phi i32 [ %17, %11 ], [ 1, %4 ], !dbg !1579
    #dbg_value(i32 %19, !1531, !DIExpression(), !1579)
    #dbg_value(i32 0, !1532, !DIExpression(), !1579)
  %20 = addrspacecast ptr addrspace(271) %7 to ptr
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 1472
  %22 = addrspacecast ptr %21 to ptr addrspace(271)
    #dbg_value(i32 0, !1532, !DIExpression(), !1579)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1456
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 864
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 20
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 5056
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 28
  %34 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %35 = getelementptr inbounds nuw i8, ptr %5, i64 36
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16
  %38 = getelementptr inbounds nuw i8, ptr %5, i64 44
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3872
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 944
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48
  %43 = addrspacecast ptr addrspace(271) %42 to ptr
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 5064
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 5060
  br label %47, !dbg !1594

47:                                               ; preds = %18, %205
  %48 = phi i32 [ 0, %18 ], [ %206, %205 ]
    #dbg_value(i32 %48, !1532, !DIExpression(), !1579)
    #dbg_value(ptr %20, !1493, !DIExpression(), !1595)
    #dbg_value(ptr addrspace(271) %22, !1494, !DIExpression(), !1595)
    #dbg_value(ptr addrspace(271) null, !1496, !DIExpression(), !1595)
    #dbg_value(i32 0, !1497, !DIExpression(), !1595)
  br label %49, !dbg !1597

49:                                               ; preds = %59, %47
  %50 = phi i32 [ 0, %47 ], [ %61, %59 ]
  %51 = phi ptr addrspace(271) [ null, %47 ], [ %60, %59 ]
  %52 = phi ptr addrspace(271) [ %22, %47 ], [ %62, %59 ]
    #dbg_value(i32 %50, !1497, !DIExpression(), !1595)
    #dbg_value(ptr addrspace(271) %51, !1496, !DIExpression(), !1595)
    #dbg_value(ptr addrspace(271) %52, !1494, !DIExpression(), !1595)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 72, !dbg !1598
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !1598
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !1599
  br i1 %55, label %56, label %59, !dbg !1600

56:                                               ; preds = %49
    #dbg_value(ptr addrspace(271) %52, !1496, !DIExpression(), !1595)
  %57 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1601
  %58 = call ptr @memset(ptr noundef %57, i32 noundef 0, i32 noundef 80) #12, !dbg !1602
  br label %59, !dbg !1603

59:                                               ; preds = %56, %49
  %60 = phi ptr addrspace(271) [ %52, %56 ], [ %51, %49 ], !dbg !1595
    #dbg_value(ptr addrspace(271) %60, !1496, !DIExpression(), !1595)
  %61 = add nuw nsw i32 %50, 1, !dbg !1604
    #dbg_value(i32 %61, !1497, !DIExpression(), !1595)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 80, !dbg !1605
    #dbg_value(ptr addrspace(271) %62, !1494, !DIExpression(), !1595)
  %63 = icmp eq i32 %61, 30, !dbg !1606
  br i1 %63, label %64, label %49, !dbg !1607, !llvm.loop !1608

64:                                               ; preds = %59
  %65 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1611
    #dbg_value(ptr addrspace(271) %60, !1533, !DIExpression(), !1612)
  %66 = icmp eq ptr addrspace(271) %60, null, !dbg !1613
  br i1 %66, label %205, label %67, !dbg !1614

67:                                               ; preds = %64
  %68 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !1615
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 9, !dbg !1616
  %70 = load i8, ptr addrspace(271) %69, align 1, !dbg !1617
  %71 = sext i8 %70 to i32, !dbg !1618
    #dbg_value(i32 %71, !1536, !DIExpression(), !1578)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1619
  store ptr addrspace(271) %9, ptr %5, align 4, !dbg !1620, !DIAssignID !1621
    #dbg_assign(ptr addrspace(271) %9, !1539, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1621, ptr %5, !DIExpression(), !1578)
  %72 = load ptr addrspace(271), ptr addrspace(271) %25, align 8, !dbg !1622
  store ptr addrspace(271) %72, ptr %24, align 4, !dbg !1620, !DIAssignID !1623
    #dbg_assign(ptr addrspace(271) %72, !1539, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1623, ptr %24, !DIExpression(), !1578)
  store ptr addrspace(271) %27, ptr %26, align 4, !dbg !1620, !DIAssignID !1624
    #dbg_assign(ptr addrspace(271) %27, !1539, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1624, ptr %26, !DIExpression(), !1578)
  store ptr addrspace(271) %60, ptr %28, align 4, !dbg !1620, !DIAssignID !1625
    #dbg_assign(ptr addrspace(271) %60, !1539, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1625, ptr %28, !DIExpression(), !1578)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 16, !dbg !1626
  store ptr addrspace(271) %73, ptr %29, align 4, !dbg !1620, !DIAssignID !1627
    #dbg_assign(ptr addrspace(271) %73, !1539, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1627, ptr %29, !DIExpression(), !1578)
  %74 = load i32, ptr addrspace(271) %31, align 8, !dbg !1628
  store i32 %74, ptr %30, align 4, !dbg !1620, !DIAssignID !1629
    #dbg_assign(i32 %74, !1539, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1629, ptr %30, !DIExpression(), !1578)
  store i32 %71, ptr %32, align 4, !dbg !1620, !DIAssignID !1630
    #dbg_assign(i32 %71, !1539, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1630, ptr %32, !DIExpression(), !1578)
  store i32 %2, ptr %33, align 4, !dbg !1620, !DIAssignID !1631
    #dbg_assign(i32 %2, !1539, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1631, ptr %33, !DIExpression(), !1578)
  store i32 %3, ptr %34, align 4, !dbg !1620, !DIAssignID !1632
    #dbg_assign(i32 %3, !1539, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1632, ptr %34, !DIExpression(), !1578)
  store float 0.000000e+00, ptr %35, align 4, !dbg !1620, !DIAssignID !1633
    #dbg_assign(float 0.000000e+00, !1539, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1633, ptr %35, !DIExpression(), !1578)
  %75 = load float, ptr addrspace(271) %37, align 8, !dbg !1634
  store float %75, ptr %36, align 4, !dbg !1620, !DIAssignID !1635
    #dbg_assign(float %75, !1539, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1635, ptr %36, !DIExpression(), !1578)
  %76 = load float, ptr addrspace(271) %39, align 4, !dbg !1636
  store float %76, ptr %38, align 4, !dbg !1620, !DIAssignID !1637
    #dbg_assign(float %76, !1539, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1637, ptr %38, !DIExpression(), !1578)
  %77 = load i32, ptr addrspace(271) %7, align 8, !dbg !1638
  %78 = and i32 %77, 512, !dbg !1640
  %79 = icmp eq i32 %78, 0, !dbg !1641
  br i1 %79, label %90, label %80, !dbg !1642

80:                                               ; preds = %67
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 64, !dbg !1643
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1645
  %83 = or i32 %82, 2, !dbg !1646
  store i32 %83, ptr addrspace(271) %81, align 4, !dbg !1647
  %84 = icmp eq i32 %48, 0, !dbg !1648
  %85 = select i1 %84, i32 31, i32 45, !dbg !1649
    #dbg_value(i32 %85, !1556, !DIExpression(), !1578)
  %86 = getelementptr inbounds nuw %struct.EftVolleyPose, ptr addrspace(271) %40, i32 %48, !dbg !1650
    #dbg_value(ptr addrspace(271) %86, !1557, !DIExpression(), !1578)
  %p32fix.2 = addrspacecast ptr addrspace(271) %86 to ptr
  %p32fix.3 = addrspacecast ptr addrspace(271) %27 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(592) %p32fix.2, ptr noundef nonnull align 8 dereferenceable(592) %p32fix.3, i64 592, i1 false), !dbg !1651
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 80, !dbg !1652
  store i32 %85, ptr addrspace(271) %87, align 8, !dbg !1653
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 96, !dbg !1654
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !1655
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %85, ptr noundef %89) #12, !dbg !1656
  store ptr addrspace(271) %86, ptr %26, align 4, !dbg !1657, !DIAssignID !1658
    #dbg_assign(ptr addrspace(271) %86, !1539, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1658, ptr %26, !DIExpression(), !1578)
  br label %99, !dbg !1659

90:                                               ; preds = %67
  %91 = call i32 @BtlCharApi_ObjQuery24D610(i32 noundef %0, i32 noundef 1024, i32 noundef 4) #12, !dbg !1660
  %92 = icmp slt i32 %91, 1, !dbg !1663
  br i1 %92, label %93, label %97, !dbg !1664

93:                                               ; preds = %90
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 64, !dbg !1665
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1667
  %96 = or i32 %95, 2, !dbg !1668
  store i32 %96, ptr addrspace(271) %94, align 4, !dbg !1669
  br label %97, !dbg !1670

97:                                               ; preds = %93, %90
  %98 = load i32, ptr addrspace(271) %41, align 8, !dbg !1671
    #dbg_value(i32 %98, !1556, !DIExpression(), !1578)
  br label %99

99:                                               ; preds = %97, %80
  %100 = phi i32 [ %85, %80 ], [ %98, %97 ], !dbg !1672
    #dbg_value(i32 %100, !1556, !DIExpression(), !1578)
  %101 = load i32, ptr addrspace(271) %7, align 8, !dbg !1673
  %102 = and i32 %101, 4096, !dbg !1675
  %103 = icmp eq i32 %102, 0, !dbg !1676
  %104 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !1677
  br i1 %103, label %107, label %105, !dbg !1678

105:                                              ; preds = %99
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef 54, ptr noundef %65) #12, !dbg !1679
  call void @Vec4_Copy(ptr noundef %104, ptr noundef %43) #12, !dbg !1681
  %106 = load i32, ptr addrspace(271) %31, align 8, !dbg !1682
  call void @EftVolleyAim_Spread(i32 noundef %0, ptr noundef %104, i32 noundef 11, i32 noundef 1, i32 noundef 0, i32 noundef %106, i32 noundef %71) #12, !dbg !1683
  br label %108, !dbg !1684

107:                                              ; preds = %99
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %100, ptr noundef %65) #12, !dbg !1685
  call void @Vec4_Copy(ptr noundef %104, ptr noundef %43) #12, !dbg !1687
  br label %108

108:                                              ; preds = %107, %105
  %109 = load i32, ptr addrspace(271) %7, align 8, !dbg !1688
  br i1 %10, label %110, label %141, !dbg !1689

110:                                              ; preds = %108
  %111 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !1690
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 40, !dbg !1691
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !1691
  %114 = sitofp i32 %113 to float, !dbg !1692
  %115 = fdiv float %114, 3.000000e+01, !dbg !1693
  store float %115, ptr %35, align 4, !dbg !1694, !DIAssignID !1695
    #dbg_assign(float %115, !1539, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1695, ptr %35, !DIExpression(), !1578)
  %116 = and i32 %109, 512, !dbg !1696
  %117 = icmp eq i32 %116, 0, !dbg !1697
  br i1 %117, label %118, label %141, !dbg !1698

118:                                              ; preds = %110
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 64, !dbg !1699
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !1699
  %121 = and i32 %120, 4, !dbg !1701
  %122 = icmp eq i32 %121, 0, !dbg !1702
  br i1 %122, label %123, label %127, !dbg !1703

123:                                              ; preds = %118
  %124 = load i32, ptr addrspace(271) %41, align 8, !dbg !1704
  %125 = call i32 @EftVolleyAim_GetNodeSide(i32 noundef %124) #12, !dbg !1706
  store i32 %125, ptr addrspace(271) %44, align 8, !dbg !1707
  %126 = load i32, ptr addrspace(271) %119, align 4, !dbg !1708
  br label %127, !dbg !1709

127:                                              ; preds = %123, %118
  %128 = phi i32 [ %126, %123 ], [ %120, %118 ], !dbg !1708
  %129 = or i32 %128, 4, !dbg !1710
  store i32 %129, ptr addrspace(271) %119, align 4, !dbg !1711
  %130 = load float, ptr addrspace(271) %45, align 8, !dbg !1712
    #dbg_value(float %130, !1558, !DIExpression(), !1713)
  %131 = load float, ptr addrspace(271) %39, align 4, !dbg !1714
    #dbg_value(float %131, !1564, !DIExpression(), !1713)
    #dbg_value(i32 %71, !1565, !DIExpression(), !1713)
  %132 = load i32, ptr addrspace(271) %31, align 8, !dbg !1715
    #dbg_value(i32 %132, !1566, !DIExpression(), !1713)
  %133 = load i32, ptr addrspace(271) %44, align 8, !dbg !1716
    #dbg_value(i32 %133, !1567, !DIExpression(), !1713)
  %134 = load ptr addrspace(271), ptr addrspace(271) %25, align 8, !dbg !1717
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !1718
    #dbg_value(ptr %135, !1719, !DIExpression(), !1724)
  %136 = load ptr addrspace(271), ptr %135, align 4, !dbg !1726
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 6, !dbg !1727
  %138 = load i8, ptr addrspace(271) %137, align 2, !dbg !1728
  %139 = zext i8 %138 to i32, !dbg !1729
    #dbg_value(i32 %139, !1568, !DIExpression(), !1713)
    #dbg_value(ptr addrspace(271) %60, !1569, !DIExpression(), !1713)
    #dbg_value(i32 %0, !1570, !DIExpression(), !1713)
  call void @EftVolleyAim_InitShot(i32 noundef %0, ptr noundef %65, i32 noundef %139, i32 noundef %133, i32 noundef %132, i32 noundef %71, float noundef %131, float noundef %130) #12, !dbg !1730
  %140 = load i32, ptr addrspace(271) %7, align 8, !dbg !1688
  br label %141, !dbg !1731

141:                                              ; preds = %110, %127, %108
  %142 = phi i32 [ %109, %110 ], [ %140, %127 ], [ %109, %108 ], !dbg !1688
  %143 = and i32 %142, 1024, !dbg !1732
  %144 = icmp eq i32 %143, 0, !dbg !1733
  br i1 %144, label %153, label %145, !dbg !1734

145:                                              ; preds = %141
  %146 = call ptr @BtlTask_GetParent(ptr noundef %1) #12, !dbg !1735
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 56, !dbg !1736
  %148 = load ptr addrspace(271), ptr %147, align 4, !dbg !1736
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 800, !dbg !1737
  %150 = load ptr addrspace(271), ptr addrspace(271) %149, align 4, !dbg !1738
    #dbg_value(ptr addrspace(271) %150, !1571, !DIExpression(), !1739)
    #dbg_value(ptr %5, !1575, !DIExpression(), !1739)
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !1740
  %152 = call ptr @EftBlastObj_CreateWithModel(ptr noundef nonnull %5, ptr noundef %151) #12, !dbg !1741
  br label %155, !dbg !1742

153:                                              ; preds = %141
  %154 = call ptr @EftBlastObj_Create(ptr noundef nonnull %5) #12, !dbg !1743
  br label %155

155:                                              ; preds = %153, %145
  %156 = phi ptr [ %154, %153 ], [ %152, %145 ]
  %157 = addrspacecast ptr %156 to ptr addrspace(271), !dbg !1745
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 72, !dbg !1745
  store ptr addrspace(271) %157, ptr addrspace(271) %158, align 4, !dbg !1745
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 64, !dbg !1746
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !1747
  %161 = or i32 %160, 1, !dbg !1748
  store i32 %161, ptr addrspace(271) %159, align 4, !dbg !1749
  %162 = load i32, ptr addrspace(271) %7, align 8, !dbg !1750
  %163 = and i32 %162, 2048, !dbg !1752
  %164 = icmp eq i32 %163, 0, !dbg !1753
  br i1 %164, label %167, label %165, !dbg !1754

165:                                              ; preds = %155
  call void @EftBlastObj_SetSel(ptr noundef %156, i32 noundef 1, i32 noundef 5, i32 noundef 4) #12, !dbg !1755
  %166 = load i32, ptr addrspace(271) %7, align 8, !dbg !1757
  br label %167, !dbg !1759

167:                                              ; preds = %165, %155
  %168 = phi i32 [ %166, %165 ], [ %162, %155 ], !dbg !1757
  %169 = and i32 %168, 4096, !dbg !1760
  %170 = icmp eq i32 %169, 0, !dbg !1761
  br i1 %170, label %180, label %171, !dbg !1762

171:                                              ; preds = %167
  %172 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !1763
  %173 = addrspacecast ptr addrspace(271) %172 to ptr, !dbg !1765
  call void @EftBlastObj_SetModelAnim(ptr noundef %173, i32 noundef 1) #12, !dbg !1766
  %174 = load i32, ptr addrspace(271) %31, align 8, !dbg !1767
  %175 = add nsw i32 %71, -1, !dbg !1769
  %176 = icmp slt i32 %174, %175, !dbg !1770
  br i1 %176, label %180, label %177, !dbg !1771

177:                                              ; preds = %171
  %178 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !1772
  %179 = addrspacecast ptr addrspace(271) %178 to ptr, !dbg !1774
  call void @EftBlastObj_MarkLast(ptr noundef %179) #12, !dbg !1775
  br label %180, !dbg !1776

180:                                              ; preds = %171, %177, %167
  br i1 %10, label %181, label %188, !dbg !1777

181:                                              ; preds = %180
  %182 = load i32, ptr addrspace(271) %159, align 4, !dbg !1779
  %183 = and i32 %182, 2, !dbg !1782
  %184 = icmp eq i32 %183, 0, !dbg !1783
  br i1 %184, label %197, label %185, !dbg !1784

185:                                              ; preds = %181
  %186 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !1785
  %187 = addrspacecast ptr addrspace(271) %186 to ptr, !dbg !1787
  call void @EftBlastObj_MarkLast(ptr noundef %187) #12, !dbg !1788
  br label %197, !dbg !1789

188:                                              ; preds = %180
  %189 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !1790
  %190 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !1792
  call void @EftBlastObj_SetNoHit(ptr noundef %190, i32 noundef 1) #12, !dbg !1793
  %191 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !1794
  %192 = addrspacecast ptr addrspace(271) %191 to ptr, !dbg !1795
  call void @EftBlastObj_SetFrozen(ptr noundef %192, i32 noundef 1) #12, !dbg !1796
  %193 = load i32, ptr addrspace(271) %7, align 8, !dbg !1797
  %194 = or i32 %193, 256, !dbg !1798
  store i32 %194, ptr addrspace(271) %7, align 8, !dbg !1799
  %195 = load i32, ptr addrspace(271) %31, align 8, !dbg !1800
  %196 = add nsw i32 %195, 1, !dbg !1801
  store i32 %196, ptr addrspace(271) %31, align 8, !dbg !1802
  br label %204, !dbg !1803

197:                                              ; preds = %181, %185
  %198 = load i32, ptr addrspace(271) %7, align 8, !dbg !1797
  %199 = or i32 %198, 256, !dbg !1805
  store i32 %199, ptr addrspace(271) %7, align 8, !dbg !1806
  %200 = load i32, ptr addrspace(271) %31, align 8, !dbg !1800
  %201 = add nsw i32 %200, 1, !dbg !1807
  store i32 %201, ptr addrspace(271) %31, align 8, !dbg !1808
  %202 = load i32, ptr addrspace(271) %46, align 4, !dbg !1809
  %203 = add nsw i32 %202, 1, !dbg !1811
  store i32 %203, ptr addrspace(271) %46, align 4, !dbg !1812
  br label %204, !dbg !1813

204:                                              ; preds = %188, %197
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1814
  br label %205, !dbg !1815

205:                                              ; preds = %204, %64
  %206 = add nuw nsw i32 %48, 1, !dbg !1816
    #dbg_value(i32 %206, !1532, !DIExpression(), !1579)
  %207 = icmp eq i32 %206, %19, !dbg !1817
  br i1 %207, label %208, label %47, !dbg !1818, !llvm.loop !1819

208:                                              ; preds = %205
  ret void, !dbg !1822
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !1823 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1827 dso_local i32 @BtlCharApi_ObjQuery24D610(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1830 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1833 dso_local void @EftVolleyAim_Spread(i32 noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1836 dso_local i32 @EftVolleyAim_GetNodeSide(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @EftEmit_GetAimKind(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !1720 {
    #dbg_value(ptr %0, !1719, !DIExpression(), !1839)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !1840
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 6, !dbg !1841
  %4 = load i8, ptr addrspace(271) %3, align 2, !dbg !1842
  %5 = zext i8 %4 to i32, !dbg !1843
  ret i32 %5, !dbg !1844
}

; Function Attrs: noimplicitfloat
declare !dbg !1845 dso_local void @EftVolleyAim_InitShot(i32 noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1848 dso_local ptr @BtlTask_GetParent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1851 dso_local ptr @EftBlastObj_CreateWithModel(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1855 dso_local ptr @EftBlastObj_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1858 dso_local void @EftBlastObj_SetSel(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1861 dso_local void @EftBlastObj_SetModelAnim(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1864 dso_local void @EftBlastObj_MarkLast(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1867 dso_local void @EftBlastObj_SetNoHit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1868 dso_local void @EftBlastObj_SetFrozen(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftVolley_PruneShots(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1869 {
    #dbg_value(ptr %0, !1873, !DIExpression(), !1877)
    #dbg_value(i32 0, !1874, !DIExpression(), !1877)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1878
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1878
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1472, !dbg !1879
    #dbg_value(ptr addrspace(271) %4, !1875, !DIExpression(), !1877)
    #dbg_value(i32 0, !1876, !DIExpression(), !1877)
    #dbg_value(i32 0, !1874, !DIExpression(), !1877)
  br label %5, !dbg !1880

5:                                                ; preds = %1, %15
  %6 = phi i32 [ 0, %1 ], [ %17, %15 ]
  %7 = phi ptr addrspace(271) [ %4, %1 ], [ %18, %15 ]
  %8 = phi i32 [ 0, %1 ], [ %16, %15 ]
    #dbg_value(i32 %6, !1876, !DIExpression(), !1877)
    #dbg_value(ptr addrspace(271) %7, !1875, !DIExpression(), !1877)
    #dbg_value(i32 %8, !1874, !DIExpression(), !1877)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !1881
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1881
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1885
  %12 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %11) #12, !dbg !1886
  %13 = icmp eq i32 %12, 0, !dbg !1887
  br i1 %13, label %14, label %15, !dbg !1888

14:                                               ; preds = %5
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 4, !dbg !1889
  br label %15

15:                                               ; preds = %5, %14
  %16 = phi i32 [ %8, %14 ], [ 1, %5 ], !dbg !1877
    #dbg_value(i32 %16, !1874, !DIExpression(), !1877)
  %17 = add nuw nsw i32 %6, 1, !dbg !1891
    #dbg_value(i32 %17, !1876, !DIExpression(), !1877)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !1892
    #dbg_value(ptr addrspace(271) %18, !1875, !DIExpression(), !1877)
  %19 = icmp eq i32 %17, 30, !dbg !1893
  br i1 %19, label %20, label %5, !dbg !1894, !llvm.loop !1895

20:                                               ; preds = %15
  ret i32 %16, !dbg !1898
}

; Function Attrs: noimplicitfloat
declare !dbg !1899 dso_local i32 @EftBlastObj_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftVolley_UpdateShots(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1902 {
    #dbg_value(i32 %0, !1906, !DIExpression(), !1917)
    #dbg_value(ptr %1, !1907, !DIExpression(), !1917)
    #dbg_value(i32 -1, !1908, !DIExpression(), !1917)
    #dbg_value(i32 0, !1909, !DIExpression(), !1917)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1918
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1919
    #dbg_value(ptr addrspace(271) %4, !1910, !DIExpression(), !1917)
  %5 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 2) #12, !dbg !1920
  %6 = icmp eq i32 %5, 0, !dbg !1922
  br i1 %6, label %7, label %20, !dbg !1923

7:                                                ; preds = %2
  %8 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 4) #12, !dbg !1924
  %9 = icmp eq i32 %8, 0, !dbg !1926
  br i1 %9, label %11, label %10, !dbg !1927

10:                                               ; preds = %7
    #dbg_value(i32 1, !1908, !DIExpression(), !1917)
    #dbg_value(i32 1, !1909, !DIExpression(), !1917)
  tail call void @EftTechEvt_RequestRestart(i32 noundef %0) #12, !dbg !1928
  br label %20, !dbg !1930

11:                                               ; preds = %7
  %12 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 16) #12, !dbg !1931
  %13 = icmp eq i32 %12, 0, !dbg !1933
  br i1 %13, label %14, label %20, !dbg !1934

14:                                               ; preds = %11
  %15 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 32) #12, !dbg !1935
  %16 = icmp eq i32 %15, 0, !dbg !1937
  br i1 %16, label %17, label %20, !dbg !1938

17:                                               ; preds = %14
  %18 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 64) #12, !dbg !1939
  %19 = icmp eq i32 %18, 0, !dbg !1941
  br i1 %19, label %34, label %20, !dbg !1942

20:                                               ; preds = %17, %10, %2, %11, %14
  %21 = phi i32 [ 3, %14 ], [ 1, %10 ], [ 0, %2 ], [ 2, %11 ], [ 4, %17 ], !dbg !1917
  %22 = phi i32 [ 4, %14 ], [ 1, %10 ], [ 0, %2 ], [ 3, %11 ], [ 5, %17 ], !dbg !1917
    #dbg_value(i32 %22, !1908, !DIExpression(), !1917)
    #dbg_value(i32 %21, !1909, !DIExpression(), !1917)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1456, !dbg !1943
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 8, !dbg !1943
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1945
    #dbg_value(ptr %25, !1946, !DIExpression(), !1949)
  %26 = load ptr addrspace(271), ptr %25, align 4, !dbg !1951
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 39, !dbg !1952
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !1953
  %29 = zext i8 %28 to i32, !dbg !1954
  %30 = shl nuw nsw i32 1, %22, !dbg !1955
  %31 = and i32 %30, %29, !dbg !1955
  %32 = icmp eq i32 %31, 0, !dbg !1955
  br i1 %32, label %34, label %33, !dbg !1956

33:                                               ; preds = %20
  tail call void @EftVolley_Fire(i32 noundef %0, ptr noundef nonnull %1, i32 noundef %22, i32 noundef %21) #14, !dbg !1957
  br label %34, !dbg !1959

34:                                               ; preds = %17, %33, %20
    #dbg_value(i32 0, !1909, !DIExpression(), !1917)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1472
    #dbg_value(i32 0, !1909, !DIExpression(), !1917)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8
  br label %38, !dbg !1960

38:                                               ; preds = %34, %74
  %39 = phi i32 [ 0, %34 ], [ %75, %74 ]
    #dbg_value(i32 %39, !1909, !DIExpression(), !1917)
  %40 = getelementptr inbounds nuw %struct.EftVolleyShot, ptr addrspace(271) %35, i32 %39, !dbg !1961
    #dbg_value(ptr addrspace(271) %40, !1911, !DIExpression(), !1962)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 72, !dbg !1963
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !1963
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !1964
  %44 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %43) #12, !dbg !1965
  %45 = icmp eq i32 %44, 0, !dbg !1966
  br i1 %45, label %74, label %46, !dbg !1967

46:                                               ; preds = %38
    #dbg_value(i32 0, !1914, !DIExpression(), !1968)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 64, !dbg !1969
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1969
    #dbg_value(i32 poison, !1914, !DIExpression(), !1968)
  %49 = and i32 %48, 4, !dbg !1971
  %50 = icmp eq i32 %49, 0, !dbg !1973
  br i1 %50, label %63, label %51, !dbg !1974

51:                                               ; preds = %46
  %52 = lshr i32 %48, 1, !dbg !1975
  %53 = and i32 %52, 1, !dbg !1975
    #dbg_value(i32 %53, !1914, !DIExpression(), !1968)
  %54 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1976
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 48, !dbg !1978
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !1979
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 68, !dbg !1980
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !1980
  %59 = load float, ptr addrspace(271) %36, align 4, !dbg !1981
  %60 = load float, ptr addrspace(271) %37, align 8, !dbg !1982
  tail call void @EftVolleyAim_Update(i32 noundef %0, ptr noundef %54, ptr noundef %56, i32 noundef %53, float noundef %58, float noundef %59, float noundef %60) #12, !dbg !1983
  %61 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !1984
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1985
  tail call void @EftBlastObj_SetTarget(ptr noundef %62, i32 noundef 1, ptr noundef %54) #12, !dbg !1986
  br label %63, !dbg !1987

63:                                               ; preds = %51, %46
  %64 = load i32, ptr addrspace(271) %4, align 8, !dbg !1988
  %65 = and i32 %64, 1, !dbg !1990
  %66 = icmp eq i32 %65, 0, !dbg !1991
  br i1 %66, label %70, label %67, !dbg !1992

67:                                               ; preds = %63
  %68 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !1993
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1995
  tail call void @EftBlastObj_Stop(ptr noundef %69) #12, !dbg !1996
  br label %70, !dbg !1997

70:                                               ; preds = %67, %63
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 68, !dbg !1998
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !1999
  %73 = fadd float %72, 1.000000e+00, !dbg !2000
  store float %73, ptr addrspace(271) %71, align 4, !dbg !2001
  br label %74, !dbg !2002

74:                                               ; preds = %70, %38
  %75 = add nuw nsw i32 %39, 1, !dbg !2003
    #dbg_value(i32 %75, !1909, !DIExpression(), !1917)
  %76 = icmp eq i32 %75, 30, !dbg !2004
  br i1 %76, label %77, label %38, !dbg !2005, !llvm.loop !2006

77:                                               ; preds = %74
    #dbg_value(ptr %1, !1873, !DIExpression(), !2009)
    #dbg_value(i32 0, !1874, !DIExpression(), !2009)
  %78 = load ptr addrspace(271), ptr %3, align 4, !dbg !2011
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 1472, !dbg !2012
    #dbg_value(ptr addrspace(271) %79, !1875, !DIExpression(), !2009)
    #dbg_value(i32 0, !1876, !DIExpression(), !2009)
    #dbg_value(i32 0, !1874, !DIExpression(), !2009)
  br label %80, !dbg !2013

80:                                               ; preds = %90, %77
  %81 = phi i32 [ 0, %77 ], [ %92, %90 ]
  %82 = phi ptr addrspace(271) [ %79, %77 ], [ %93, %90 ]
  %83 = phi i32 [ 0, %77 ], [ %91, %90 ]
    #dbg_value(i32 %81, !1876, !DIExpression(), !2009)
    #dbg_value(ptr addrspace(271) %82, !1875, !DIExpression(), !2009)
    #dbg_value(i32 %83, !1874, !DIExpression(), !2009)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 72, !dbg !2014
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !2014
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !2015
  %87 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %86) #12, !dbg !2016
  %88 = icmp eq i32 %87, 0, !dbg !2017
  br i1 %88, label %89, label %90, !dbg !2018

89:                                               ; preds = %80
  store ptr addrspace(271) null, ptr addrspace(271) %84, align 4, !dbg !2019
  br label %90

90:                                               ; preds = %89, %80
  %91 = phi i32 [ %83, %89 ], [ 1, %80 ], !dbg !2009
    #dbg_value(i32 %91, !1874, !DIExpression(), !2009)
  %92 = add nuw nsw i32 %81, 1, !dbg !2020
    #dbg_value(i32 %92, !1876, !DIExpression(), !2009)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 80, !dbg !2021
    #dbg_value(ptr addrspace(271) %93, !1875, !DIExpression(), !2009)
  %94 = icmp eq i32 %92, 30, !dbg !2022
  br i1 %94, label %95, label %80, !dbg !2023, !llvm.loop !2024

95:                                               ; preds = %90
  ret i32 %91, !dbg !2027
}

; Function Attrs: noimplicitfloat
declare !dbg !2028 dso_local i32 @EftShot_TestBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2029 dso_local void @EftTechEvt_RequestRestart(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @EftEmit_GetPhaseMask(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !1947 {
    #dbg_value(ptr %0, !1946, !DIExpression(), !2030)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !2031
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 39, !dbg !2032
  %4 = load i8, ptr addrspace(271) %3, align 1, !dbg !2033
  %5 = zext i8 %4 to i32, !dbg !2034
  ret i32 %5, !dbg !2035
}

; Function Attrs: noimplicitfloat
declare !dbg !2036 dso_local void @EftVolleyAim_Update(i32 noundef, ptr noundef, ptr noundef, i32 noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2039 dso_local void @EftBlastObj_SetTarget(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2042 dso_local void @EftBlastObj_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolley_Aim(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !2043 {
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !2073
    #dbg_assign(i1 poison, !2054, !DIExpression(), !2073, ptr %5, !DIExpression(), !2074)
  %6 = alloca %struct.Vec4A, align 8, !DIAssignID !2075
    #dbg_assign(i1 poison, !2063, !DIExpression(), !2075, ptr %6, !DIExpression(), !2074)
    #dbg_value(i32 %0, !2047, !DIExpression(), !2076)
    #dbg_value(ptr %1, !2048, !DIExpression(), !2076)
    #dbg_value(ptr %2, !2049, !DIExpression(), !2076)
    #dbg_value(i32 %3, !2050, !DIExpression(), !2076)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2077
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2078
    #dbg_value(ptr addrspace(271) %8, !2051, !DIExpression(), !2076)
    #dbg_value(ptr addrspace(271) poison, !2052, !DIExpression(), !2076)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1456, !dbg !2079
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !2079
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2080
    #dbg_value(ptr %11, !1719, !DIExpression(), !2081)
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !2083
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 6, !dbg !2084
  %14 = load i8, ptr addrspace(271) %13, align 2, !dbg !2085
    #dbg_value(i8 %14, !2053, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2076)
  %15 = icmp eq i32 %3, 0, !dbg !2086
  br i1 %15, label %22, label %16, !dbg !2088

16:                                               ; preds = %4
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 144, !dbg !2089
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 8, !dbg !2090
    #dbg_value(ptr addrspace(271) %18, !2052, !DIExpression(), !2076)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2091
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !2093
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2094
  tail call void @EftAim_GetDirKeep(ptr noundef %19, ptr noundef %21, ptr noundef %2, i32 noundef %0) #12, !dbg !2095
  br label %25, !dbg !2096

22:                                               ; preds = %4
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !2097
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2099
  tail call void @EftAim_GetDir(ptr noundef %24, ptr noundef %2, i32 noundef %0) #12, !dbg !2100
  br label %25

25:                                               ; preds = %22, %16
  %26 = phi ptr [ %24, %22 ], [ %21, %16 ], !dbg !2101
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !2102
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !2103
  tail call void @Vec4_Copy(ptr noundef %28, ptr noundef %26) #12, !dbg !2104
  switch i8 %14, label %43 [
    i8 7, label %29
    i8 8, label %30
  ], !dbg !2105

29:                                               ; preds = %25
  tail call void @Vec4_Set(ptr noundef %28, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !2106
  br label %43, !dbg !2107

30:                                               ; preds = %25
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !2108
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !2109
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(16) @__const.EftVolley_Aim.fwd, i64 16, i1 false), !dbg !2110, !DIAssignID !2111
    #dbg_assign(i1 poison, !2063, !DIExpression(), !2111, ptr %6, !DIExpression(), !2074)
  tail call void @Vec3_Clamp(ptr noundef %28, ptr noundef %28, float noundef -1.000000e+00, float noundef 1.000000e+00) #12, !dbg !2112
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 68, !dbg !2113
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !2113
  %33 = fneg float %32, !dbg !2114
  %34 = tail call float @Mathf_Asin(float noundef %33) #12, !dbg !2115
    #dbg_value(float %34, !2071, !DIExpression(), !2074)
  %35 = load float, ptr addrspace(271) %27, align 8, !dbg !2116
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !2117
  %37 = load float, ptr addrspace(271) %36, align 8, !dbg !2117
  %38 = tail call float @Port_atan2f(float noundef %35, float noundef %37) #12, !dbg !2118
    #dbg_value(float %38, !2072, !DIExpression(), !2074)
  %39 = fadd float %34, 0x3FE921FB40000000, !dbg !2119
  %40 = tail call float @EftMath_WrapAngle(float noundef %39) #12, !dbg !2120
    #dbg_value(float %40, !2071, !DIExpression(), !2074)
  %41 = tail call float @EftMath_WrapAngle(float noundef %38) #12, !dbg !2121
    #dbg_value(float %41, !2072, !DIExpression(), !2074)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %5) #12, !dbg !2122
  call void @Mtx_RotateX(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %40) #12, !dbg !2123
  call void @Mtx_RotateY(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %41) #12, !dbg !2124
  call void @Mtx_MulVec4(ptr noundef %28, ptr noundef nonnull %5, ptr noundef nonnull %6) #12, !dbg !2125
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 76, !dbg !2126
  store float 1.000000e+00, ptr addrspace(271) %42, align 4, !dbg !2127
  call void @Vec3_Normalize(ptr noundef %28, ptr noundef %28) #12, !dbg !2128
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !2129
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !2129
  br label %43

43:                                               ; preds = %25, %30, %29
  ret void, !dbg !2130
}

; Function Attrs: noimplicitfloat
declare !dbg !2131 dso_local void @EftAim_GetDirKeep(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2134 dso_local void @EftAim_GetDir(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2137 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !2140 dso_local void @Vec3_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2143 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2146 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2149 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2150 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2154 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2157 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2158 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2161 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolley_UpdateParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !2162 {
    #dbg_value(i32 %0, !2166, !DIExpression(), !2182)
    #dbg_value(ptr %1, !2167, !DIExpression(), !2182)
    #dbg_value(ptr %2, !2168, !DIExpression(), !2182)
    #dbg_value(i32 %3, !2169, !DIExpression(), !2182)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2183
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2184
    #dbg_value(ptr addrspace(271) %6, !2170, !DIExpression(), !2182)
    #dbg_value(i32 0, !2171, !DIExpression(), !2182)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %9 = icmp eq i32 %3, 0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 148
  %11 = addrspacecast ptr addrspace(271) %10 to ptr
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 320
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 864
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64
  %18 = addrspacecast ptr addrspace(271) %17 to ptr
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16
  br label %20, !dbg !2185

20:                                               ; preds = %4, %150
  %21 = phi i64 [ 0, %4 ], [ %151, %150 ]
    #dbg_value(i64 %21, !2171, !DIExpression(), !2182)
  %22 = load ptr addrspace(271), ptr %2, align 4, !dbg !2186
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2187
  %24 = trunc nuw nsw i64 %21 to i32, !dbg !2188
  %25 = shl nuw nsw i32 1, %24, !dbg !2188
  %26 = and i32 %23, %25, !dbg !2189
  %27 = icmp eq i32 %26, 0, !dbg !2190
  br i1 %27, label %150, label %28, !dbg !2191

28:                                               ; preds = %20
  %29 = getelementptr inbounds nuw %struct.EftSetGroup, ptr %7, i64 %21, !dbg !2192
  %30 = load ptr addrspace(271), ptr %29, align 4, !dbg !2193
    #dbg_value(ptr addrspace(271) %30, !2173, !DIExpression(), !2194)
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !2195
  br i1 %31, label %150, label %32, !dbg !2197

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1
    #dbg_value(i32 0, !2172, !DIExpression(), !2182)
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !2198
  %35 = icmp eq i8 %34, 0, !dbg !2199
  br i1 %35, label %150, label %36, !dbg !2200

36:                                               ; preds = %32
  %37 = getelementptr %struct.EftSetGroup, ptr %2, i64 %21
  %38 = getelementptr i8, ptr %37, i64 20
  %39 = icmp ne i64 %21, 17
  br label %40, !dbg !2200

40:                                               ; preds = %36, %145
  %41 = phi i32 [ 0, %36 ], [ %146, %145 ]
    #dbg_value(i32 %41, !2172, !DIExpression(), !2182)
  %42 = load i8, ptr addrspace(271) %30, align 1, !dbg !2201
    #dbg_value(ptr %2, !2203, !DIExpression(), !2214)
    #dbg_value(i32 %41, !2209, !DIExpression(), !2214)
  %43 = zext i8 %42 to i64, !dbg !2216
    #dbg_value(i64 %43, !2208, !DIExpression(), !2214)
  %44 = getelementptr %struct.EftSetGroup, ptr %2, i64 %43, !dbg !2216
  %45 = getelementptr i8, ptr %44, i64 20, !dbg !2217
  %46 = load i8, ptr %45, align 4, !dbg !2217
  %47 = zext i8 %46 to i32, !dbg !2216
    #dbg_value(!DIArgList(i32 %41, i32 %47), !2210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2214)
    #dbg_value(i32 0, !2211, !DIExpression(), !2214)
  %48 = load ptr addrspace(271), ptr %8, align 4, !dbg !2218
  %49 = getelementptr %struct.EftSetDef, ptr addrspace(271) %48, i32 %41, !dbg !2219
  %50 = getelementptr %struct.EftSetDef, ptr addrspace(271) %49, i32 %47, !dbg !2219
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8, !dbg !2220
  %52 = load i8, ptr addrspace(271) %51, align 4, !dbg !2221
  %53 = zext nneg i8 %52 to i32, !dbg !2222
    #dbg_value(i32 %53, !2212, !DIExpression(), !2214)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 10, !dbg !2223
  %55 = load i8, ptr addrspace(271) %54, align 2, !dbg !2224
    #dbg_value(i8 %55, !2213, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2214)
  %56 = load ptr addrspace(271), ptr %2, align 4, !dbg !2225
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 39, !dbg !2227
  %58 = load i8, ptr addrspace(271) %57, align 1, !dbg !2227
  %59 = zext i8 %58 to i32, !dbg !2228
  %60 = shl nuw i32 1, %53, !dbg !2229
  %61 = and i32 %60, %59, !dbg !2229
  %62 = icmp eq i32 %61, 0, !dbg !2229
  br i1 %62, label %76, label %63, !dbg !2230

63:                                               ; preds = %40
  %64 = icmp eq i8 %55, 5, !dbg !2231
  br i1 %64, label %145, label %65, !dbg !2234

65:                                               ; preds = %63
  switch i8 %52, label %76 [
    i8 0, label %66
    i8 1, label %68
    i8 3, label %70
    i8 4, label %74
    i8 5, label %72
  ], !dbg !2235

66:                                               ; preds = %65
  %67 = icmp eq i8 %55, 0, !dbg !2237
    #dbg_value(i1 %67, !2211, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2214)
  br i1 %67, label %145, label %76, !dbg !2240

68:                                               ; preds = %65
  %69 = icmp eq i8 %55, 1, !dbg !2241
    #dbg_value(i1 %69, !2211, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2214)
  br i1 %69, label %145, label %76, !dbg !2243

70:                                               ; preds = %65
  %71 = icmp eq i8 %55, 2, !dbg !2244
    #dbg_value(i1 %71, !2211, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2214)
  br i1 %71, label %145, label %76, !dbg !2246

72:                                               ; preds = %65
  %73 = icmp eq i8 %55, 4, !dbg !2247
    #dbg_value(i1 %73, !2211, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2214)
  br i1 %73, label %145, label %82, !dbg !2248

74:                                               ; preds = %65
  %75 = icmp eq i8 %55, 3, !dbg !2249
    #dbg_value(i1 %75, !2211, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2214)
  br i1 %75, label %145, label %76, !dbg !2251

76:                                               ; preds = %70, %66, %68, %65, %40, %74
  %77 = load i32, ptr addrspace(271) %6, align 8, !dbg !2252
    #dbg_value(i32 %77, !2181, !DIExpression(), !2253)
  %78 = and i32 %77, 2048, !dbg !2254
  %79 = icmp ne i32 %78, 0, !dbg !2256
  %80 = icmp eq i8 %52, 5
  %81 = and i1 %79, %80, !dbg !2257
  br i1 %81, label %145, label %86, !dbg !2257

82:                                               ; preds = %72
  %83 = load i32, ptr addrspace(271) %6, align 8, !dbg !2258
    #dbg_value(i32 %83, !2181, !DIExpression(), !2253)
  %84 = and i32 %83, 2048, !dbg !2254
  %85 = icmp eq i32 %84, 0, !dbg !2259
  br i1 %85, label %86, label %145, !dbg !2260

86:                                               ; preds = %82, %76
  %87 = phi i32 [ %83, %82 ], [ %77, %76 ]
  br i1 %9, label %88, label %116, !dbg !2261

88:                                               ; preds = %86
  %89 = and i32 %87, 1, !dbg !2263
  %90 = and i32 %87, 4, !dbg !2265
    #dbg_value(ptr %2, !2266, !DIExpression(), !2279)
    #dbg_value(ptr %11, !2272, !DIExpression(), !2279)
    #dbg_value(i32 %0, !2273, !DIExpression(), !2279)
    #dbg_value(i64 %21, !2274, !DIExpression(), !2279)
    #dbg_value(i32 %41, !2275, !DIExpression(), !2279)
    #dbg_value(i32 %89, !2276, !DIExpression(), !2279)
    #dbg_value(i32 %90, !2277, !DIExpression(), !2279)
    #dbg_value(i32 2, !2278, !DIExpression(), !2279)
  %91 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 2) #12, !dbg !2281
  %92 = icmp eq i32 %91, 0, !dbg !2283
  %93 = select i1 %92, i32 0, i32 2, !dbg !2284
    #dbg_value(i32 %93, !2278, !DIExpression(), !2279)
  %94 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 4) #12, !dbg !2285
  %95 = icmp eq i32 %94, 0, !dbg !2287
  %96 = or disjoint i32 %93, 4, !dbg !2288
  %97 = select i1 %95, i32 %93, i32 %96, !dbg !2288
    #dbg_value(i32 %97, !2278, !DIExpression(), !2279)
  %98 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 8) #12, !dbg !2289
  %99 = icmp eq i32 %98, 0, !dbg !2291
  %100 = or disjoint i32 %97, 8, !dbg !2292
  %101 = select i1 %99, i32 %97, i32 %100, !dbg !2292
    #dbg_value(i32 %101, !2278, !DIExpression(), !2279)
  %102 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 16) #12, !dbg !2293
  %103 = icmp eq i32 %102, 0, !dbg !2295
  %104 = or disjoint i32 %101, 16, !dbg !2296
  %105 = select i1 %103, i32 %101, i32 %104, !dbg !2296
    #dbg_value(i32 %105, !2278, !DIExpression(), !2279)
  %106 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 32) #12, !dbg !2297
  %107 = icmp eq i32 %106, 0, !dbg !2299
  %108 = or i32 %105, 32, !dbg !2300
  %109 = select i1 %107, i32 %105, i32 %108, !dbg !2300
    #dbg_value(i32 %109, !2278, !DIExpression(), !2279)
  %110 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 64) #12, !dbg !2301
  %111 = icmp eq i32 %110, 0, !dbg !2303
  %112 = or i32 %109, 64, !dbg !2304
  %113 = select i1 %111, i32 %109, i32 %112, !dbg !2304
    #dbg_value(i32 %113, !2278, !DIExpression(), !2279)
  %114 = tail call range(i32 0, 1024) i32 @EftEmit_GetFlags(ptr noundef nonnull readonly %2, ptr noundef %11, i32 poison, i32 noundef %24, i32 noundef %41, i32 noundef %89, i32 noundef %90, i32 noundef %113) #14, !dbg !2305
    #dbg_value(i32 %114, !2178, !DIExpression(), !2253)
  %115 = load i32, ptr addrspace(271) %6, align 8, !dbg !2306
  br label %136, !dbg !2308

116:                                              ; preds = %86
    #dbg_value(ptr %2, !2309, !DIExpression(), !2326)
    #dbg_value(ptr %11, !2314, !DIExpression(), !2326)
    #dbg_value(i64 %21, !2315, !DIExpression(), !2326)
    #dbg_value(i32 %41, !2316, !DIExpression(), !2326)
  %117 = load i8, ptr %38, align 4, !dbg !2329
  %118 = zext i8 %117 to i32, !dbg !2330
  %119 = add nuw nsw i32 %41, %118, !dbg !2331
    #dbg_value(i32 %119, !2317, !DIExpression(), !2326)
    #dbg_value(i32 0, !2318, !DIExpression(), !2326)
  %120 = zext nneg i32 %119 to i64, !dbg !2332
  %121 = getelementptr inbounds nuw i8, ptr %12, i64 %120, !dbg !2332
  %122 = load i8, ptr %121, align 1, !dbg !2333
  %123 = zext i8 %122 to i32, !dbg !2334
    #dbg_value(i32 %123, !2319, !DIExpression(), !2326)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !2320, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2326)
  %124 = and i32 %123, 6, !dbg !2335
  %125 = icmp eq i32 %124, 2, !dbg !2335
  br i1 %125, label %126, label %136, !dbg !2335

126:                                              ; preds = %116
    #dbg_value(!DIArgList(ptr addrspace(271) %48, i32 %119), !2320, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2326)
  %127 = getelementptr inbounds nuw %struct.EftSetDef, ptr addrspace(271) %48, i32 %119, !dbg !2336
    #dbg_value(ptr addrspace(271) %127, !2320, !DIExpression(), !2326)
    #dbg_value(i8 poison, !2321, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2337)
  %128 = and i32 %123, 32, !dbg !2338
  %129 = icmp eq i32 %128, 0, !dbg !2340
  %130 = select i1 %129, i32 10, i32 54, !dbg !2341
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 %130, !dbg !2341
  %132 = load i8, ptr addrspace(271) %131, align 2, !dbg !2337
    #dbg_value(i8 %132, !2321, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2337)
    #dbg_value(i32 48, !2318, !DIExpression(), !2326)
  %133 = icmp ne i8 %132, 5
  %134 = select i1 %39, i1 %133, i1 false, !dbg !2342
  %135 = select i1 %134, i32 0, i32 48, !dbg !2342
    #dbg_value(i32 %135, !2318, !DIExpression(), !2326)
  br label %136, !dbg !2344

136:                                              ; preds = %126, %116, %88
  %137 = phi i32 [ %115, %88 ], [ %87, %116 ], [ %87, %126 ], !dbg !2306
  %138 = phi i32 [ %114, %88 ], [ 0, %116 ], [ %135, %126 ], !dbg !2345
    #dbg_value(i32 %138, !2178, !DIExpression(), !2253)
  %139 = and i32 %137, 128, !dbg !2346
  %140 = icmp eq i32 %139, 0, !dbg !2347
  %141 = select i1 %140, i32 %138, i32 2, !dbg !2348
    #dbg_value(i32 %141, !2178, !DIExpression(), !2253)
  %142 = icmp eq i32 %141, 0, !dbg !2349
  br i1 %142, label %145, label %143, !dbg !2351

143:                                              ; preds = %136
  %144 = load float, ptr addrspace(271) %19, align 8, !dbg !2352
  tail call void @EftEmit_SpawnOwn(ptr noundef nonnull %2, ptr noundef %11, ptr noundef %14, ptr noundef %16, ptr noundef %18, i32 noundef %24, i32 noundef %41, i32 noundef %141, float noundef %144) #12, !dbg !2354
  br label %145, !dbg !2355

145:                                              ; preds = %76, %82, %72, %70, %66, %68, %63, %136, %143, %74
  %146 = add nuw nsw i32 %41, 1, !dbg !2356
    #dbg_value(i32 %146, !2172, !DIExpression(), !2182)
  %147 = load i8, ptr addrspace(271) %33, align 1, !dbg !2198
  %148 = zext i8 %147 to i32, !dbg !2357
  %149 = icmp samesign ult i32 %146, %148, !dbg !2358
  br i1 %149, label %40, label %150, !dbg !2359, !llvm.loop !2360

150:                                              ; preds = %145, %32, %28, %20
  %151 = add nuw nsw i64 %21, 1, !dbg !2363
    #dbg_value(i64 %151, !2171, !DIExpression(), !2182)
  %152 = icmp eq i64 %151, 19, !dbg !2364
  br i1 %152, label %153, label %20, !dbg !2365, !llvm.loop !2366

153:                                              ; preds = %150
  ret void, !dbg !2369
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftEmit_IsPartDeferred(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #4 !dbg !2204 {
    #dbg_value(ptr %0, !2203, !DIExpression(), !2370)
    #dbg_value(i32 %1, !2208, !DIExpression(), !2370)
    #dbg_value(i32 %2, !2209, !DIExpression(), !2370)
  %4 = sext i32 %1 to i64, !dbg !2371
  %5 = getelementptr %struct.EftSetGroup, ptr %0, i64 %4, !dbg !2371
  %6 = getelementptr i8, ptr %5, i64 20, !dbg !2372
  %7 = load i8, ptr %6, align 4, !dbg !2372
  %8 = zext i8 %7 to i32, !dbg !2371
    #dbg_value(!DIArgList(i32 %2, i32 %8), !2210, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2370)
    #dbg_value(i32 0, !2211, !DIExpression(), !2370)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2373
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2373
  %11 = getelementptr %struct.EftSetDef, ptr addrspace(271) %10, i32 %2, !dbg !2374
  %12 = getelementptr %struct.EftSetDef, ptr addrspace(271) %11, i32 %8, !dbg !2374
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !2375
  %14 = load i8, ptr addrspace(271) %13, align 4, !dbg !2376
  %15 = zext nneg i8 %14 to i32, !dbg !2377
    #dbg_value(i32 %15, !2212, !DIExpression(), !2370)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 10, !dbg !2378
  %17 = load i8, ptr addrspace(271) %16, align 2, !dbg !2379
    #dbg_value(i8 %17, !2213, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2370)
  %18 = load ptr addrspace(271), ptr %0, align 4, !dbg !2380
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 39, !dbg !2381
  %20 = load i8, ptr addrspace(271) %19, align 1, !dbg !2381
  %21 = zext i8 %20 to i32, !dbg !2382
  %22 = shl nuw i32 1, %15, !dbg !2383
  %23 = and i32 %22, %21, !dbg !2383
  %24 = icmp eq i32 %23, 0, !dbg !2383
  br i1 %24, label %38, label %25, !dbg !2384

25:                                               ; preds = %3
  %26 = icmp eq i8 %17, 5, !dbg !2385
  br i1 %26, label %38, label %27, !dbg !2386

27:                                               ; preds = %25
  switch i8 %14, label %38 [
    i8 0, label %28
    i8 1, label %30
    i8 3, label %32
    i8 4, label %34
    i8 5, label %36
  ], !dbg !2387

28:                                               ; preds = %27
  %29 = icmp eq i8 %17, 0, !dbg !2388
  br label %38, !dbg !2389

30:                                               ; preds = %27
  %31 = icmp eq i8 %17, 1, !dbg !2390
  br label %38, !dbg !2391

32:                                               ; preds = %27
  %33 = icmp eq i8 %17, 2, !dbg !2392
  br label %38, !dbg !2393

34:                                               ; preds = %27
  %35 = icmp eq i8 %17, 3, !dbg !2394
  br label %38, !dbg !2395

36:                                               ; preds = %27
  %37 = icmp eq i8 %17, 4, !dbg !2396
    #dbg_value(i1 %37, !2211, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2370)
  br label %38, !dbg !2397

38:                                               ; preds = %34, %32, %30, %28, %25, %27, %36, %3
  %39 = phi i1 [ false, %3 ], [ false, %27 ], [ true, %25 ], [ %33, %32 ], [ %29, %28 ], [ %37, %36 ], [ %31, %30 ], [ %35, %34 ]
  %40 = zext i1 %39 to i32, !dbg !2370
    #dbg_value(i32 %40, !2211, !DIExpression(), !2370)
  ret i32 %40, !dbg !2398
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 1024) i32 @EftEmit_GetFlagsFromReq(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #0 !dbg !2267 {
    #dbg_value(ptr %0, !2266, !DIExpression(), !2399)
    #dbg_value(ptr %1, !2272, !DIExpression(), !2399)
    #dbg_value(i32 %2, !2273, !DIExpression(), !2399)
    #dbg_value(i32 %3, !2274, !DIExpression(), !2399)
    #dbg_value(i32 %4, !2275, !DIExpression(), !2399)
    #dbg_value(i32 %5, !2276, !DIExpression(), !2399)
    #dbg_value(i32 %6, !2277, !DIExpression(), !2399)
    #dbg_value(i32 2, !2278, !DIExpression(), !2399)
  %8 = tail call i32 @EftShot_TestBits(i32 noundef %2, i32 noundef 2) #12, !dbg !2400
  %9 = icmp eq i32 %8, 0, !dbg !2401
  %10 = select i1 %9, i32 0, i32 2, !dbg !2402
    #dbg_value(i32 %10, !2278, !DIExpression(), !2399)
  %11 = tail call i32 @EftShot_TestBits(i32 noundef %2, i32 noundef 4) #12, !dbg !2403
  %12 = icmp eq i32 %11, 0, !dbg !2404
  %13 = or disjoint i32 %10, 4, !dbg !2405
  %14 = select i1 %12, i32 %10, i32 %13, !dbg !2405
    #dbg_value(i32 %14, !2278, !DIExpression(), !2399)
  %15 = tail call i32 @EftShot_TestBits(i32 noundef %2, i32 noundef 8) #12, !dbg !2406
  %16 = icmp eq i32 %15, 0, !dbg !2407
  %17 = or disjoint i32 %14, 8, !dbg !2408
  %18 = select i1 %16, i32 %14, i32 %17, !dbg !2408
    #dbg_value(i32 %18, !2278, !DIExpression(), !2399)
  %19 = tail call i32 @EftShot_TestBits(i32 noundef %2, i32 noundef 16) #12, !dbg !2409
  %20 = icmp eq i32 %19, 0, !dbg !2410
  %21 = or disjoint i32 %18, 16, !dbg !2411
  %22 = select i1 %20, i32 %18, i32 %21, !dbg !2411
    #dbg_value(i32 %22, !2278, !DIExpression(), !2399)
  %23 = tail call i32 @EftShot_TestBits(i32 noundef %2, i32 noundef 32) #12, !dbg !2412
  %24 = icmp eq i32 %23, 0, !dbg !2413
  %25 = or i32 %22, 32, !dbg !2414
  %26 = select i1 %24, i32 %22, i32 %25, !dbg !2414
    #dbg_value(i32 %26, !2278, !DIExpression(), !2399)
  %27 = tail call i32 @EftShot_TestBits(i32 noundef %2, i32 noundef 64) #12, !dbg !2415
  %28 = icmp eq i32 %27, 0, !dbg !2416
  %29 = or i32 %26, 64, !dbg !2417
  %30 = select i1 %28, i32 %26, i32 %29, !dbg !2417
    #dbg_value(i32 %30, !2278, !DIExpression(), !2399)
  %31 = tail call i32 @EftEmit_GetFlags(ptr noundef %0, ptr noundef %1, i32 poison, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %30) #14, !dbg !2418
  ret i32 %31, !dbg !2419
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 49) i32 @EftEmit_GetResetFlags(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #4 !dbg !2310 {
    #dbg_value(ptr %0, !2309, !DIExpression(), !2420)
    #dbg_value(ptr %1, !2314, !DIExpression(), !2420)
    #dbg_value(i32 %2, !2315, !DIExpression(), !2420)
    #dbg_value(i32 %3, !2316, !DIExpression(), !2420)
  %5 = sext i32 %2 to i64, !dbg !2421
  %6 = getelementptr %struct.EftSetGroup, ptr %0, i64 %5, !dbg !2421
  %7 = getelementptr i8, ptr %6, i64 20, !dbg !2422
  %8 = load i8, ptr %7, align 4, !dbg !2422
  %9 = zext i8 %8 to i32, !dbg !2421
  %10 = add nsw i32 %3, %9, !dbg !2423
    #dbg_value(i32 %10, !2317, !DIExpression(), !2420)
    #dbg_value(i32 0, !2318, !DIExpression(), !2420)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !2424
  %12 = sext i32 %10 to i64, !dbg !2425
  %13 = getelementptr inbounds i8, ptr %11, i64 %12, !dbg !2425
  %14 = load i8, ptr %13, align 1, !dbg !2426
  %15 = zext i8 %14 to i32, !dbg !2427
    #dbg_value(i32 %15, !2319, !DIExpression(), !2420)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !2320, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2420)
  %16 = and i32 %15, 6, !dbg !2428
  %17 = icmp eq i32 %16, 2, !dbg !2428
  br i1 %17, label %18, label %31, !dbg !2428

18:                                               ; preds = %4
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2429
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !2429
    #dbg_value(!DIArgList(ptr addrspace(271) %20, i32 %10), !2320, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2420)
  %21 = getelementptr inbounds %struct.EftSetDef, ptr addrspace(271) %20, i32 %10, !dbg !2430
    #dbg_value(ptr addrspace(271) %21, !2320, !DIExpression(), !2420)
    #dbg_value(i8 poison, !2321, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2431)
  %22 = and i32 %15, 32, !dbg !2432
  %23 = icmp eq i32 %22, 0, !dbg !2433
  %24 = select i1 %23, i32 10, i32 54, !dbg !2434
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !2434
  %26 = load i8, ptr addrspace(271) %25, align 2, !dbg !2431
    #dbg_value(i8 %26, !2321, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2431)
    #dbg_value(i32 48, !2318, !DIExpression(), !2420)
  %27 = icmp ne i32 %2, 17, !dbg !2435
  %28 = icmp ne i8 %26, 5
  %29 = select i1 %27, i1 %28, i1 false, !dbg !2436
  %30 = select i1 %29, i32 0, i32 48, !dbg !2436
    #dbg_value(i32 %30, !2318, !DIExpression(), !2420)
  br label %31, !dbg !2437

31:                                               ; preds = %18, %4
  %32 = phi i32 [ 0, %4 ], [ %30, %18 ], !dbg !2420
    #dbg_value(i32 %32, !2318, !DIExpression(), !2420)
  ret i32 %32, !dbg !2438
}

; Function Attrs: noimplicitfloat
declare !dbg !2439 dso_local void @EftEmit_SpawnOwn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolley_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2443 {
    #dbg_value(ptr %0, !2445, !DIExpression(), !2452)
    #dbg_value(ptr %1, !2446, !DIExpression(), !2452)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #12, !dbg !2453
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !2454
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2455
    #dbg_value(ptr addrspace(271) %5, !2447, !DIExpression(), !2452)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2456
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !2457
    #dbg_value(ptr addrspace(271) %7, !2448, !DIExpression(), !2452)
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2458
    #dbg_value(ptr addrspace(271) %8, !2449, !DIExpression(), !2452)
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2459
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 5072) #12, !dbg !2460
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144, !dbg !2461
  store ptr addrspace(271) %8, ptr addrspace(271) %11, align 8, !dbg !2462
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 36, !dbg !2463
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2464
    #dbg_value(ptr addrspace(271) %13, !2450, !DIExpression(), !2452)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 52, !dbg !2465
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !2466
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !2467
  store float %15, ptr addrspace(271) %16, align 4, !dbg !2468
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 56, !dbg !2469
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !2470
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !2471
  store float %18, ptr addrspace(271) %19, align 8, !dbg !2472
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !2473
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2474
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !2475
  store float %21, ptr addrspace(271) %22, align 4, !dbg !2476
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !2477
  store float %21, ptr addrspace(271) %23, align 8, !dbg !2478
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !2479
  store float %21, ptr addrspace(271) %24, align 4, !dbg !2480
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1456, !dbg !2481
  store ptr addrspace(271) %5, ptr addrspace(271) %25, align 8, !dbg !2482
  %26 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2483
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 148, !dbg !2484
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !2485
  tail call void @EftEmit_InitState(ptr noundef %26, ptr noundef %28) #14, !dbg !2486
  %29 = load ptr addrspace(271), ptr addrspace(271) %25, align 8, !dbg !2487
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !2488
    #dbg_value(ptr %30, !2489, !DIExpression(), !2492)
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !2494
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 32, !dbg !2495
  %33 = load i8, ptr addrspace(271) %32, align 4, !dbg !2496
  %34 = uitofp i8 %33 to float, !dbg !2497
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !2498
  store float %34, ptr addrspace(271) %35, align 8, !dbg !2499
  %36 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2500
  %37 = load i16, ptr addrspace(271) %36, align 4, !dbg !2501
    #dbg_value(i16 %37, !2451, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2452)
  %38 = icmp eq i16 %37, 454, !dbg !2502
  br i1 %38, label %39, label %43, !dbg !2504

39:                                               ; preds = %2
  %40 = load i32, ptr addrspace(271) %7, align 8, !dbg !2505
  %41 = or i32 %40, 512, !dbg !2507
  store i32 %41, ptr addrspace(271) %7, align 8, !dbg !2508
  %42 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2509
  br label %43, !dbg !2511

43:                                               ; preds = %39, %2
  %44 = phi ptr addrspace(271) [ %42, %39 ], [ %36, %2 ], !dbg !2509
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 60, !dbg !2512
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !2512
  %47 = and i32 %46, 131072, !dbg !2513
  %48 = icmp eq i32 %47, 0, !dbg !2514
  br i1 %48, label %53, label %49, !dbg !2515

49:                                               ; preds = %43
  %50 = load i32, ptr addrspace(271) %7, align 8, !dbg !2516
  %51 = or i32 %50, 1024, !dbg !2518
  store i32 %51, ptr addrspace(271) %7, align 8, !dbg !2519
  %52 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2520
  br label %53, !dbg !2522

53:                                               ; preds = %49, %43
  %54 = phi ptr addrspace(271) [ %52, %49 ], [ %44, %43 ], !dbg !2520
  %55 = load i16, ptr addrspace(271) %54, align 4, !dbg !2523
  %56 = and i16 %55, -2, !dbg !2524
  %57 = icmp eq i16 %56, 622, !dbg !2524
  br i1 %57, label %58, label %61, !dbg !2525

58:                                               ; preds = %53
  %59 = load i32, ptr addrspace(271) %7, align 8, !dbg !2526
  %60 = or i32 %59, 6144, !dbg !2528
  store i32 %60, ptr addrspace(271) %7, align 8, !dbg !2529
  br label %61, !dbg !2530

61:                                               ; preds = %58, %53
  %62 = load i32, ptr addrspace(271) %8, align 4, !dbg !2531
  %63 = icmp eq i32 %62, 0, !dbg !2532
  br i1 %63, label %70, label %64, !dbg !2533

64:                                               ; preds = %61
  %65 = add i32 %62, -2, !dbg !2534
  %66 = icmp ult i32 %65, 14, !dbg !2535
  br i1 %66, label %67, label %70, !dbg !2536

67:                                               ; preds = %64
  %68 = shl nuw nsw i32 %62, 20, !dbg !2537
  %69 = add nsw i32 %68, -1048576, !dbg !2537
  br label %70, !dbg !2538

70:                                               ; preds = %67, %64, %61
  %71 = phi i32 [ 2048, %61 ], [ %69, %67 ], [ 4096, %64 ], !dbg !2539
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %71) #12, !dbg !2540
  ret void, !dbg !2541
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftEmit_InitState(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) initializes((712, 716)) %1) local_unnamed_addr #6 !dbg !2542 {
    #dbg_value(ptr %0, !2546, !DIExpression(), !2554)
    #dbg_value(ptr %1, !2547, !DIExpression(), !2554)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 796, !dbg !2555
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2556
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 712, !dbg !2557
  store ptr addrspace(271) %4, ptr %5, align 4, !dbg !2558
  %6 = load ptr addrspace(271), ptr %0, align 4, !dbg !2559
    #dbg_value(ptr addrspace(271) %6, !2549, !DIExpression(), !2554)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2560
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2561
    #dbg_value(ptr addrspace(271) %8, !2550, !DIExpression(), !2554)
    #dbg_value(i32 0, !2548, !DIExpression(), !2554)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !2562
  %11 = icmp eq i8 %10, 0, !dbg !2564
  br i1 %11, label %27, label %12, !dbg !2565

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 320
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 360
  br label %15, !dbg !2565

15:                                               ; preds = %12, %15
  %16 = phi i64 [ 0, %12 ], [ %23, %15 ]
    #dbg_value(i64 %16, !2548, !DIExpression(), !2554)
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 %16, !dbg !2566
  store i8 0, ptr %17, align 1, !dbg !2568
  %18 = trunc nuw nsw i64 %16 to i32, !dbg !2569
  %19 = getelementptr inbounds nuw %struct.EftSetDef, ptr addrspace(271) %8, i32 %18, !dbg !2569
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 28, !dbg !2570
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2571
  %22 = getelementptr inbounds nuw float, ptr %14, i64 %16, !dbg !2572
  store float %21, ptr %22, align 4, !dbg !2573
  %23 = add nuw nsw i64 %16, 1, !dbg !2574
    #dbg_value(i64 %23, !2548, !DIExpression(), !2554)
  %24 = load i8, ptr addrspace(271) %9, align 1, !dbg !2562
  %25 = zext i8 %24 to i64, !dbg !2575
  %26 = icmp samesign ult i64 %23, %25, !dbg !2575
  br i1 %26, label %15, label %27, !dbg !2576, !llvm.loop !2577

27:                                               ; preds = %15, %2
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !2580
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !2581
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 680, !dbg !2582
  store float %29, ptr %30, align 4, !dbg !2583
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !2584
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !2584
  %33 = fmul float %32, 3.000000e+01, !dbg !2585
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 688, !dbg !2586
  store float %33, ptr %34, align 4, !dbg !2587
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !2588
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !2588
  %37 = fmul float %33, %36, !dbg !2589
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 684, !dbg !2590
  store float %37, ptr %38, align 4, !dbg !2591
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 692, !dbg !2592
  store float 0.000000e+00, ptr %39, align 4, !dbg !2593
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 44, !dbg !2594
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !2595
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 696, !dbg !2596
  store float %41, ptr %42, align 4, !dbg !2597
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !2598
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !2598
  %45 = fmul float %44, 3.000000e+01, !dbg !2599
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 704, !dbg !2600
  store float %45, ptr %46, align 4, !dbg !2601
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 60, !dbg !2602
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !2602
  %49 = fmul float %45, %48, !dbg !2603
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 700, !dbg !2604
  store float %49, ptr %50, align 4, !dbg !2605
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 708, !dbg !2606
  store float 0.000000e+00, ptr %51, align 4, !dbg !2607
  %52 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2608
    #dbg_value(i32 0, !2553, !DIExpression(), !2554)
    #dbg_value(ptr addrspace(271) %52, !2551, !DIExpression(), !2554)
    #dbg_value(i32 39, !2548, !DIExpression(), !2554)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 156, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %53, align 4, !dbg !2614
    #dbg_value(i32 38, !2548, !DIExpression(), !2554)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 152, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %54, align 4, !dbg !2615
    #dbg_value(i32 37, !2548, !DIExpression(), !2554)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 148, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %55, align 4, !dbg !2616
    #dbg_value(i32 36, !2548, !DIExpression(), !2554)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 144, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %56, align 4, !dbg !2617
    #dbg_value(i32 35, !2548, !DIExpression(), !2554)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 140, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %57, align 4, !dbg !2618
    #dbg_value(i32 34, !2548, !DIExpression(), !2554)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 136, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %58, align 4, !dbg !2619
    #dbg_value(i32 33, !2548, !DIExpression(), !2554)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 132, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %59, align 4, !dbg !2620
    #dbg_value(i32 32, !2548, !DIExpression(), !2554)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 128, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %60, align 4, !dbg !2621
    #dbg_value(i32 31, !2548, !DIExpression(), !2554)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 124, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %61, align 4, !dbg !2622
    #dbg_value(i32 30, !2548, !DIExpression(), !2554)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 120, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %62, align 4, !dbg !2623
    #dbg_value(i32 29, !2548, !DIExpression(), !2554)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 116, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %63, align 4, !dbg !2624
    #dbg_value(i32 28, !2548, !DIExpression(), !2554)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 112, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %64, align 4, !dbg !2625
    #dbg_value(i32 27, !2548, !DIExpression(), !2554)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 108, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %65, align 4, !dbg !2626
    #dbg_value(i32 26, !2548, !DIExpression(), !2554)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 104, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %66, align 4, !dbg !2627
    #dbg_value(i32 25, !2548, !DIExpression(), !2554)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 100, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %67, align 4, !dbg !2628
    #dbg_value(i32 24, !2548, !DIExpression(), !2554)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 96, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %68, align 4, !dbg !2629
    #dbg_value(i32 23, !2548, !DIExpression(), !2554)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 92, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %69, align 4, !dbg !2630
    #dbg_value(i32 22, !2548, !DIExpression(), !2554)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 88, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %70, align 4, !dbg !2631
    #dbg_value(i32 21, !2548, !DIExpression(), !2554)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 84, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %71, align 4, !dbg !2632
    #dbg_value(i32 20, !2548, !DIExpression(), !2554)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 80, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %72, align 4, !dbg !2633
    #dbg_value(i32 19, !2548, !DIExpression(), !2554)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 76, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %73, align 4, !dbg !2634
    #dbg_value(i32 18, !2548, !DIExpression(), !2554)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 72, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %74, align 4, !dbg !2635
    #dbg_value(i32 17, !2548, !DIExpression(), !2554)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 68, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %75, align 4, !dbg !2636
    #dbg_value(i32 16, !2548, !DIExpression(), !2554)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 64, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %76, align 4, !dbg !2637
    #dbg_value(i32 15, !2548, !DIExpression(), !2554)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 60, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %77, align 4, !dbg !2638
    #dbg_value(i32 14, !2548, !DIExpression(), !2554)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 56, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %78, align 4, !dbg !2639
    #dbg_value(i32 13, !2548, !DIExpression(), !2554)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 52, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %79, align 4, !dbg !2640
    #dbg_value(i32 12, !2548, !DIExpression(), !2554)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 48, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %80, align 4, !dbg !2641
    #dbg_value(i32 11, !2548, !DIExpression(), !2554)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 44, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %81, align 4, !dbg !2642
    #dbg_value(i32 10, !2548, !DIExpression(), !2554)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 40, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %82, align 4, !dbg !2643
    #dbg_value(i32 9, !2548, !DIExpression(), !2554)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 36, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %83, align 4, !dbg !2644
    #dbg_value(i32 8, !2548, !DIExpression(), !2554)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 32, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %84, align 4, !dbg !2645
    #dbg_value(i32 7, !2548, !DIExpression(), !2554)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 28, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %85, align 4, !dbg !2646
    #dbg_value(i32 6, !2548, !DIExpression(), !2554)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 24, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %86, align 4, !dbg !2647
    #dbg_value(i32 5, !2548, !DIExpression(), !2554)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 20, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %87, align 4, !dbg !2648
    #dbg_value(i32 4, !2548, !DIExpression(), !2554)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 16, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %88, align 4, !dbg !2649
    #dbg_value(i32 3, !2548, !DIExpression(), !2554)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 12, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %89, align 4, !dbg !2650
    #dbg_value(i32 2, !2548, !DIExpression(), !2554)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 8, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %90, align 4, !dbg !2651
    #dbg_value(i32 1, !2548, !DIExpression(), !2554)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %91, align 4, !dbg !2652
    #dbg_value(i32 0, !2548, !DIExpression(), !2554)
  store ptr addrspace(271) null, ptr addrspace(271) %52, align 4, !dbg !2653
    #dbg_value(i32 -1, !2548, !DIExpression(), !2554)
    #dbg_value(i32 1, !2553, !DIExpression(), !2554)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 160, !dbg !2654
    #dbg_value(ptr addrspace(271) %92, !2551, !DIExpression(), !2554)
    #dbg_value(i32 39, !2548, !DIExpression(), !2554)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 316, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %93, align 4, !dbg !2655
    #dbg_value(i32 38, !2548, !DIExpression(), !2554)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 312, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %94, align 4, !dbg !2656
    #dbg_value(i32 37, !2548, !DIExpression(), !2554)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 308, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %95, align 4, !dbg !2657
    #dbg_value(i32 36, !2548, !DIExpression(), !2554)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 304, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %96, align 4, !dbg !2658
    #dbg_value(i32 35, !2548, !DIExpression(), !2554)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 300, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %97, align 4, !dbg !2659
    #dbg_value(i32 34, !2548, !DIExpression(), !2554)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 296, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %98, align 4, !dbg !2660
    #dbg_value(i32 33, !2548, !DIExpression(), !2554)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 292, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %99, align 4, !dbg !2661
    #dbg_value(i32 32, !2548, !DIExpression(), !2554)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 288, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %100, align 4, !dbg !2662
    #dbg_value(i32 31, !2548, !DIExpression(), !2554)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 284, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %101, align 4, !dbg !2663
    #dbg_value(i32 30, !2548, !DIExpression(), !2554)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 280, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %102, align 4, !dbg !2664
    #dbg_value(i32 29, !2548, !DIExpression(), !2554)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 276, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %103, align 4, !dbg !2665
    #dbg_value(i32 28, !2548, !DIExpression(), !2554)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 272, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %104, align 4, !dbg !2666
    #dbg_value(i32 27, !2548, !DIExpression(), !2554)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 268, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %105, align 4, !dbg !2667
    #dbg_value(i32 26, !2548, !DIExpression(), !2554)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 264, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %106, align 4, !dbg !2668
    #dbg_value(i32 25, !2548, !DIExpression(), !2554)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 260, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %107, align 4, !dbg !2669
    #dbg_value(i32 24, !2548, !DIExpression(), !2554)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 256, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %108, align 4, !dbg !2670
    #dbg_value(i32 23, !2548, !DIExpression(), !2554)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 252, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %109, align 4, !dbg !2671
    #dbg_value(i32 22, !2548, !DIExpression(), !2554)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 248, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %110, align 4, !dbg !2672
    #dbg_value(i32 21, !2548, !DIExpression(), !2554)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 244, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %111, align 4, !dbg !2673
    #dbg_value(i32 20, !2548, !DIExpression(), !2554)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 240, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %112, align 4, !dbg !2674
    #dbg_value(i32 19, !2548, !DIExpression(), !2554)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 236, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %113, align 4, !dbg !2675
    #dbg_value(i32 18, !2548, !DIExpression(), !2554)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 232, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %114, align 4, !dbg !2676
    #dbg_value(i32 17, !2548, !DIExpression(), !2554)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 228, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %115, align 4, !dbg !2677
    #dbg_value(i32 16, !2548, !DIExpression(), !2554)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 224, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %116, align 4, !dbg !2678
    #dbg_value(i32 15, !2548, !DIExpression(), !2554)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 220, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %117, align 4, !dbg !2679
    #dbg_value(i32 14, !2548, !DIExpression(), !2554)
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 216, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %118, align 4, !dbg !2680
    #dbg_value(i32 13, !2548, !DIExpression(), !2554)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 212, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %119, align 4, !dbg !2681
    #dbg_value(i32 12, !2548, !DIExpression(), !2554)
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 208, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %120, align 4, !dbg !2682
    #dbg_value(i32 11, !2548, !DIExpression(), !2554)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 204, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %121, align 4, !dbg !2683
    #dbg_value(i32 10, !2548, !DIExpression(), !2554)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 200, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %122, align 4, !dbg !2684
    #dbg_value(i32 9, !2548, !DIExpression(), !2554)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 196, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %123, align 4, !dbg !2685
    #dbg_value(i32 8, !2548, !DIExpression(), !2554)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 192, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %124, align 4, !dbg !2686
    #dbg_value(i32 7, !2548, !DIExpression(), !2554)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 188, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %125, align 4, !dbg !2687
    #dbg_value(i32 6, !2548, !DIExpression(), !2554)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 184, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %126, align 4, !dbg !2688
    #dbg_value(i32 5, !2548, !DIExpression(), !2554)
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 180, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %127, align 4, !dbg !2689
    #dbg_value(i32 4, !2548, !DIExpression(), !2554)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 176, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %128, align 4, !dbg !2690
    #dbg_value(i32 3, !2548, !DIExpression(), !2554)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 172, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %129, align 4, !dbg !2691
    #dbg_value(i32 2, !2548, !DIExpression(), !2554)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 168, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %130, align 4, !dbg !2692
    #dbg_value(i32 1, !2548, !DIExpression(), !2554)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 164, !dbg !2609
  store ptr addrspace(271) null, ptr addrspace(271) %131, align 4, !dbg !2693
    #dbg_value(i32 0, !2548, !DIExpression(), !2554)
  store ptr addrspace(271) null, ptr addrspace(271) %92, align 4, !dbg !2694
    #dbg_value(i32 -1, !2548, !DIExpression(), !2554)
    #dbg_value(i32 2, !2553, !DIExpression(), !2554)
    #dbg_value(ptr addrspace(271) %92, !2551, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !2554)
  ret void, !dbg !2695
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @EftEmit_GetEndFrames(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !2490 {
    #dbg_value(ptr %0, !2489, !DIExpression(), !2696)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !2697
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !2698
  %4 = load i8, ptr addrspace(271) %3, align 4, !dbg !2699
  %5 = zext i8 %4 to i32, !dbg !2700
  ret i32 %5, !dbg !2701
}

; Function Attrs: noimplicitfloat
declare !dbg !2702 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolley_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2703 {
    #dbg_value(ptr %0, !2705, !DIExpression(), !2708)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2709
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2710
    #dbg_value(ptr addrspace(271) %3, !2706, !DIExpression(), !2708)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2711
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !2712
    #dbg_value(ptr addrspace(271) %5, !2707, !DIExpression(), !2708)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !2713
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2713
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !2715
  %9 = load i8, ptr addrspace(271) %8, align 4, !dbg !2715
  %10 = icmp eq i8 %9, 0, !dbg !2716
  br i1 %10, label %13, label %11, !dbg !2717

11:                                               ; preds = %1
  %12 = load i32, ptr addrspace(271) %5, align 4, !dbg !2718
  tail call void @EftShot_SetHeldFlagA8(i32 noundef %12) #12, !dbg !2720
  br label %13, !dbg !2721

13:                                               ; preds = %11, %1
  ret void, !dbg !2722
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftEmit_TermState(ptr noundef readnone captures(none) %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #5 !dbg !2723 {
    #dbg_value(ptr %0, !2725, !DIExpression(), !2727)
    #dbg_value(ptr %1, !2726, !DIExpression(), !2727)
  ret void, !dbg !2728
}

; Function Attrs: noimplicitfloat
declare !dbg !2729 dso_local void @EftShot_SetHeldFlagA8(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolley_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !2730 {
    #dbg_value(ptr %0, !2732, !DIExpression(), !2737)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2738
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2739
    #dbg_value(ptr addrspace(271) %3, !2733, !DIExpression(), !2737)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2740
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !2741
    #dbg_value(ptr addrspace(271) %5, !2734, !DIExpression(), !2737)
    #dbg_value(i32 0, !2735, !DIExpression(), !2737)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2742
  %7 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %6) #12, !dbg !2744
  %8 = icmp eq i32 %7, 0, !dbg !2745
  br i1 %8, label %9, label %166, !dbg !2746

9:                                                ; preds = %1
  %10 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2747
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 864, !dbg !2748
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2749
  tail call void @EftEmit_UpdateNodesReq(ptr noundef %10, ptr noundef %12) #12, !dbg !2750
  %13 = load i32, ptr addrspace(271) %3, align 8, !dbg !2751
  %14 = and i32 %13, 64, !dbg !2753
  %15 = icmp eq i32 %14, 0, !dbg !2754
  br i1 %15, label %16, label %36, !dbg !2755

16:                                               ; preds = %9
  %17 = load i32, ptr addrspace(271) %5, align 4, !dbg !2756
  %18 = tail call i32 @EftShot_TestBits(i32 noundef %17, i32 noundef 2) #12, !dbg !2759
  %19 = icmp eq i32 %18, 0, !dbg !2760
  %20 = load i32, ptr addrspace(271) %5, align 4, !dbg !2761
  br i1 %19, label %27, label %21, !dbg !2762

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 896, !dbg !2763
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2765
  tail call void @EftVolley_Aim(i32 noundef %20, ptr noundef nonnull %0, ptr noundef %23, i32 noundef 0) #14, !dbg !2766
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2767
  store i8 0, ptr %24, align 1, !dbg !2768
  %25 = load i32, ptr addrspace(271) %3, align 8, !dbg !2769
  %26 = or i32 %25, 64, !dbg !2770
  store i32 %26, ptr addrspace(271) %3, align 8, !dbg !2771
  br label %36, !dbg !2772

27:                                               ; preds = %16
  %28 = tail call i32 @EftShot_TestBits(i32 noundef %20, i32 noundef 4) #12, !dbg !2773
  %29 = icmp eq i32 %28, 0, !dbg !2775
  br i1 %29, label %30, label %32, !dbg !2776

30:                                               ; preds = %27
  %31 = load i32, ptr addrspace(271) %3, align 8, !dbg !2777
  br label %36, !dbg !2776

32:                                               ; preds = %27
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2779
  store i8 0, ptr %33, align 1, !dbg !2781
  %34 = load i32, ptr addrspace(271) %3, align 8, !dbg !2782
  %35 = or i32 %34, 64, !dbg !2783
  store i32 %35, ptr addrspace(271) %3, align 8, !dbg !2784
  br label %36, !dbg !2785

36:                                               ; preds = %30, %21, %32, %9
  %37 = phi i32 [ %31, %30 ], [ %26, %21 ], [ %35, %32 ], [ %13, %9 ], !dbg !2777
  %38 = and i32 %37, 64, !dbg !2786
  %39 = icmp eq i32 %38, 0, !dbg !2787
  br i1 %39, label %84, label %40, !dbg !2788

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2789
  %42 = load i8, ptr %41, align 1, !dbg !2791
  switch i8 %42, label %84 [
    i8 0, label %43
    i8 1, label %57
    i8 2, label %58
    i8 3, label %57
  ], !dbg !2792

43:                                               ; preds = %40
  %44 = load i32, ptr addrspace(271) %5, align 4, !dbg !2793
  %45 = tail call i32 @EftShot_TestBits(i32 noundef %44, i32 noundef 4) #12, !dbg !2796
  %46 = icmp eq i32 %45, 0, !dbg !2797
  br i1 %46, label %84, label %47, !dbg !2798

47:                                               ; preds = %43
  %48 = load i32, ptr addrspace(271) %3, align 8, !dbg !2799
  %49 = or i32 %48, 16, !dbg !2801
  store i32 %49, ptr addrspace(271) %3, align 8, !dbg !2802
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !2803
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !2804
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 960, !dbg !2805
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !2806
  tail call void @Vec4_Copy(ptr noundef %51, ptr noundef %53) #12, !dbg !2807
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !2808
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !2809
  tail call void @Vec4_Copy(ptr noundef %55, ptr noundef %51) #12, !dbg !2810
  %56 = load i32, ptr addrspace(271) %5, align 4, !dbg !2811
  tail call void @EftVolley_Aim(i32 noundef %56, ptr noundef nonnull %0, ptr noundef %55, i32 noundef 1) #14, !dbg !2812
  store i8 1, ptr %41, align 1, !dbg !2813
  br label %84, !dbg !2814

57:                                               ; preds = %40, %40
    #dbg_value(i32 1, !2735, !DIExpression(), !2737)
  br label %84, !dbg !2815

58:                                               ; preds = %40
  %59 = load i32, ptr addrspace(271) %5, align 4, !dbg !2816
  %60 = tail call i32 @EftShot_TestBits(i32 noundef %59, i32 noundef 4) #12, !dbg !2818
  %61 = icmp eq i32 %60, 0, !dbg !2819
  br i1 %61, label %77, label %62, !dbg !2820

62:                                               ; preds = %58
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !2821
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !2821
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 60, !dbg !2822
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !2822
  %67 = and i32 %66, 2048, !dbg !2823
  %68 = icmp eq i32 %67, 0, !dbg !2824
  br i1 %68, label %77, label %69, !dbg !2825

69:                                               ; preds = %62
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !2826
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !2828
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 960, !dbg !2829
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !2830
  tail call void @Vec4_Copy(ptr noundef %71, ptr noundef %73) #12, !dbg !2831
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !2832
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !2833
  tail call void @Vec4_Copy(ptr noundef %75, ptr noundef %71) #12, !dbg !2834
  %76 = load i32, ptr addrspace(271) %5, align 4, !dbg !2835
  tail call void @EftVolley_Aim(i32 noundef %76, ptr noundef nonnull %0, ptr noundef %75, i32 noundef 1) #14, !dbg !2836
  br label %77, !dbg !2837

77:                                               ; preds = %69, %62, %58
  %78 = load i32, ptr addrspace(271) %5, align 4, !dbg !2838
  %79 = tail call i32 @EftShot_TestBits(i32 noundef %78, i32 noundef 8) #12, !dbg !2840
  %80 = icmp eq i32 %79, 0, !dbg !2841
  br i1 %80, label %84, label %81, !dbg !2842

81:                                               ; preds = %77
  %82 = load i32, ptr addrspace(271) %3, align 8, !dbg !2843
  %83 = or i32 %82, 9, !dbg !2845
  store i32 %83, ptr addrspace(271) %3, align 8, !dbg !2846
  store i8 3, ptr %41, align 1, !dbg !2847
  br label %84, !dbg !2848

84:                                               ; preds = %57, %40, %47, %43, %81, %77, %36
  %85 = phi i1 [ true, %40 ], [ true, %47 ], [ true, %43 ], [ false, %57 ], [ true, %81 ], [ true, %77 ], [ true, %36 ], !dbg !2737
    #dbg_value(i32 poison, !2735, !DIExpression(), !2737)
  %86 = load i32, ptr addrspace(271) %5, align 4, !dbg !2849
  %87 = tail call i32 @EftVolley_UpdateShots(i32 noundef %86, ptr noundef nonnull %0) #14, !dbg !2850
    #dbg_value(i32 %87, !2736, !DIExpression(), !2737)
  %88 = icmp ne i32 %87, 0, !dbg !2851
  br i1 %88, label %104, label %89, !dbg !2853

89:                                               ; preds = %84
  %90 = load i32, ptr addrspace(271) %3, align 8, !dbg !2854
  %91 = and i32 %90, 256, !dbg !2855
  %92 = icmp eq i32 %91, 0, !dbg !2856
  br i1 %92, label %104, label %93, !dbg !2857

93:                                               ; preds = %89
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5060, !dbg !2858
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !2858
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !2859
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !2859
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 9, !dbg !2860
  %99 = load i8, ptr addrspace(271) %98, align 1, !dbg !2860
  %100 = sext i8 %99 to i32, !dbg !2861
  %101 = icmp slt i32 %95, %100, !dbg !2862
  br i1 %101, label %104, label %102, !dbg !2863

102:                                              ; preds = %93
  %103 = or i32 %90, 1, !dbg !2864
  store i32 %103, ptr addrspace(271) %3, align 8, !dbg !2866
  br label %104, !dbg !2867

104:                                              ; preds = %102, %93, %89, %84
  %105 = load i32, ptr addrspace(271) %5, align 4, !dbg !2868
  %106 = tail call i32 @EftShot_TestBits(i32 noundef %105, i32 noundef 1024) #12, !dbg !2870
  %107 = icmp eq i32 %106, 0, !dbg !2871
  br i1 %107, label %115, label %108, !dbg !2872

108:                                              ; preds = %104
  %109 = load i32, ptr addrspace(271) %3, align 8, !dbg !2873
  %110 = lshr i32 %109, 1, !dbg !2876
  %111 = and i32 %110, 4, !dbg !2876
  %112 = xor i32 %111, 4, !dbg !2876
  %113 = or i32 %109, %112, !dbg !2876
  %114 = or i32 %113, 1, !dbg !2877
  store i32 %114, ptr addrspace(271) %3, align 8, !dbg !2878
  br label %115, !dbg !2879

115:                                              ; preds = %108, %104
  %116 = load i32, ptr addrspace(271) %5, align 4, !dbg !2880
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !2881
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 8, !dbg !2881
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !2882
  tail call void @EftVolley_UpdateParts(i32 noundef %116, ptr noundef nonnull %0, ptr noundef %119, i32 noundef 0) #14, !dbg !2883
  br i1 %85, label %124, label %120, !dbg !2884

120:                                              ; preds = %115
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2886
  %122 = load i8, ptr %121, align 1, !dbg !2888
  %123 = add i8 %122, 1, !dbg !2889
  store i8 %123, ptr %121, align 1, !dbg !2890
  br label %124, !dbg !2891

124:                                              ; preds = %120, %115
  %125 = load i32, ptr addrspace(271) %3, align 8, !dbg !2892
  %126 = and i32 %125, 1, !dbg !2894
  %127 = icmp eq i32 %126, 0, !dbg !2895
  br i1 %127, label %128, label %132, !dbg !2896

128:                                              ; preds = %124
  %129 = and i32 %125, 2
  %130 = icmp eq i32 %129, 0
  %131 = or i1 %88, %130, !dbg !2897
  br i1 %131, label %151, label %139, !dbg !2897

132:                                              ; preds = %124
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !2899
  %134 = load float, ptr addrspace(271) %133, align 4, !dbg !2901
  %135 = fadd float %134, 1.000000e+00, !dbg !2902
  store float %135, ptr addrspace(271) %133, align 4, !dbg !2903
  %136 = and i32 %125, 2
  %137 = icmp eq i32 %136, 0
  %138 = or i1 %88, %137, !dbg !2904
  br i1 %138, label %140, label %139, !dbg !2904

139:                                              ; preds = %132, %128
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !2905
  br label %166, !dbg !2907

140:                                              ; preds = %132
  %141 = and i32 %125, 4, !dbg !2908
  %142 = icmp eq i32 %141, 0, !dbg !2912
  br i1 %142, label %143, label %149, !dbg !2913

143:                                              ; preds = %140
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !2914
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !2914
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !2915
  %147 = load float, ptr addrspace(271) %146, align 8, !dbg !2915
  %148 = fcmp ult float %145, %147, !dbg !2916
  br i1 %148, label %166, label %149, !dbg !2917

149:                                              ; preds = %143, %140
  %150 = or i32 %125, 2, !dbg !2918
  store i32 %150, ptr addrspace(271) %3, align 8, !dbg !2920
  br label %166, !dbg !2921

151:                                              ; preds = %128
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !2922
  %153 = load ptr addrspace(271), ptr addrspace(271) %152, align 4, !dbg !2922
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 60, !dbg !2924
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !2924
  %156 = and i32 %155, 1, !dbg !2925
  %157 = icmp eq i32 %156, 0, !dbg !2926
  %158 = and i32 %125, 16
  %159 = icmp eq i32 %158, 0
  %160 = or i1 %159, %157, !dbg !2927
  br i1 %160, label %166, label %161, !dbg !2927

161:                                              ; preds = %151
  %162 = load ptr addrspace(271), ptr addrspace(271) %117, align 8, !dbg !2928
  %163 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !2932
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !2933
  %165 = addrspacecast ptr addrspace(271) %164 to ptr, !dbg !2934
  tail call void @EftEmit_UpdateTrailWidth(ptr noundef %163, ptr noundef %165) #12, !dbg !2935
  br label %166, !dbg !2936

166:                                              ; preds = %139, %151, %161, %143, %149, %1
  ret void, !dbg !2937
}

; Function Attrs: noimplicitfloat
declare !dbg !2938 dso_local i32 @BtlScene_IsCharStopped(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2939 dso_local void @EftEmit_UpdateNodesReq(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2942 dso_local void @EftEmit_UpdateTrailWidth(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolley_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2943 {
    #dbg_value(ptr %0, !2945, !DIExpression(), !2947)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2948
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2949
    #dbg_value(ptr addrspace(271) %3, !2946, !DIExpression(), !2947)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2950
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !2950
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2952
  %7 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %6) #12, !dbg !2953
  %8 = icmp eq i32 %7, 0, !dbg !2954
  br i1 %8, label %9, label %39, !dbg !2955

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !2956
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 8, !dbg !2956
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2957
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !2958
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2959
  %15 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %12, ptr noundef %14) #12, !dbg !2960
    #dbg_value(ptr %0, !1873, !DIExpression(), !2961)
    #dbg_value(i32 0, !1874, !DIExpression(), !2961)
  %16 = load ptr addrspace(271), ptr %2, align 4, !dbg !2963
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1472, !dbg !2964
    #dbg_value(ptr addrspace(271) %17, !1875, !DIExpression(), !2961)
    #dbg_value(i32 0, !1876, !DIExpression(), !2961)
    #dbg_value(i32 0, !1874, !DIExpression(), !2961)
  br label %18, !dbg !2965

18:                                               ; preds = %27, %9
  %19 = phi i32 [ 0, %9 ], [ %28, %27 ]
  %20 = phi ptr addrspace(271) [ %17, %9 ], [ %29, %27 ]
    #dbg_value(i32 %19, !1876, !DIExpression(), !2961)
    #dbg_value(ptr addrspace(271) %20, !1875, !DIExpression(), !2961)
    #dbg_value(i32 poison, !1874, !DIExpression(), !2961)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 72, !dbg !2966
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2966
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2967
  %24 = tail call i32 @EftBlastObj_IsAlive(ptr noundef %23) #12, !dbg !2968
  %25 = icmp eq i32 %24, 0, !dbg !2969
  br i1 %25, label %26, label %27, !dbg !2970

26:                                               ; preds = %18
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !2971
  br label %27

27:                                               ; preds = %26, %18
    #dbg_value(i32 poison, !1874, !DIExpression(), !2961)
  %28 = add nuw nsw i32 %19, 1, !dbg !2972
    #dbg_value(i32 %28, !1876, !DIExpression(), !2961)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 80, !dbg !2973
    #dbg_value(ptr addrspace(271) %29, !1875, !DIExpression(), !2961)
  %30 = icmp eq i32 %28, 30, !dbg !2974
  br i1 %30, label %31, label %18, !dbg !2975, !llvm.loop !2976

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2979
  %33 = load i16, ptr %32, align 4, !dbg !2979
  %34 = and i16 %33, 4, !dbg !2981
  %35 = icmp eq i16 %34, 0, !dbg !2982
  br i1 %35, label %39, label %36, !dbg !2983

36:                                               ; preds = %31
  %37 = load i32, ptr addrspace(271) %3, align 8, !dbg !2984
  %38 = or i32 %37, 1, !dbg !2986
  store i32 %38, ptr addrspace(271) %3, align 8, !dbg !2987
  br label %39, !dbg !2988

39:                                               ; preds = %31, %36, %1
  ret void, !dbg !2989
}

; Function Attrs: noimplicitfloat
declare !dbg !2990 dso_local i32 @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolley_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !2993 {
    #dbg_value(ptr %0, !2995, !DIExpression(), !2997)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2998
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2999
    #dbg_value(ptr addrspace(271) %3, !2996, !DIExpression(), !2997)
  %4 = load i32, ptr addrspace(271) %3, align 8, !dbg !3000
  %5 = and i32 %4, 128, !dbg !3002
  %6 = icmp eq i32 %5, 0, !dbg !3003
  br i1 %6, label %7, label %14, !dbg !3004

7:                                                ; preds = %1
  %8 = or disjoint i32 %4, 128, !dbg !3005
  store i32 %8, ptr addrspace(271) %3, align 8, !dbg !3007
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !3008
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !3008
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3009
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !3010
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3011
  tail call void @EftEmit_KillAll(ptr noundef %11, ptr noundef %13) #12, !dbg !3012
  br label %14, !dbg !3013

14:                                               ; preds = %7, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !3014
  ret void, !dbg !3015
}

; Function Attrs: noimplicitfloat
declare !dbg !3016 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftVolley_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #5 !dbg !3017 {
    #dbg_value(ptr %0, !3019, !DIExpression(), !3020)
  ret void, !dbg !3021
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolleyGroup_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3022 {
    #dbg_value(ptr %0, !3024, !DIExpression(), !3027)
    #dbg_value(ptr %1, !3025, !DIExpression(), !3027)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3028
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3029
    #dbg_value(ptr addrspace(271) %4, !3026, !DIExpression(), !3027)
  tail call void @EftShot_Nop(i32 noundef 804) #12, !dbg !3030
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3031
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 804) #12, !dbg !3032
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3033
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3033
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3034
  tail call void @EftEmit_LoadSet(ptr noundef %1, ptr noundef %5, ptr noundef null, ptr noundef %9, i32 noundef 0, i32 noundef 4) #14, !dbg !3035
  %10 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 5072) #12, !dbg !3036
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3037
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !3037
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 60, !dbg !3039
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !3039
  %15 = and i32 %14, 131072, !dbg !3040
  %16 = icmp eq i32 %15, 0, !dbg !3041
  br i1 %16, label %23, label %17, !dbg !3042

17:                                               ; preds = %2
  %18 = load ptr addrspace(271), ptr %7, align 4, !dbg !3043
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3045
  %20 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %19, i32 noundef 1) #12, !dbg !3046
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !3047
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !3048
  store ptr addrspace(271) %21, ptr addrspace(271) %22, align 4, !dbg !3049
  br label %23, !dbg !3050

23:                                               ; preds = %17, %2
  ret void, !dbg !3051
}

; Function Attrs: noimplicitfloat
declare !dbg !3052 dso_local void @EftShot_Nop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_LoadSet(ptr noundef %0, ptr noundef captures(none) initializes((0, 12), (780, 800)) %1, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !3053 {
    #dbg_value(ptr %0, !3058, !DIExpression(), !3131)
    #dbg_value(ptr %1, !3059, !DIExpression(), !3131)
    #dbg_value(ptr %2, !3060, !DIExpression(), !3131)
    #dbg_value(ptr %3, !3061, !DIExpression(), !3131)
    #dbg_value(i32 %4, !3062, !DIExpression(), !3131)
    #dbg_value(i32 %5, !3063, !DIExpression(), !3131)
    #dbg_value(i32 0, !3064, !DIExpression(), !3131)
    #dbg_value(i32 0, !3065, !DIExpression(), !3131)
    #dbg_value(i32 0, !3066, !DIExpression(), !3131)
  %7 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3132
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 796, !dbg !3133
  store ptr addrspace(271) %7, ptr %8, align 4, !dbg !3134
  %9 = icmp eq ptr %2, null, !dbg !3135
  br i1 %9, label %10, label %16, !dbg !3137

10:                                               ; preds = %6
  %11 = icmp eq i32 %4, 1, !dbg !3138
    #dbg_value(ptr addrspace(271) poison, !3068, !DIExpression(), !3131)
    #dbg_value(ptr addrspace(271) poison, !3068, !DIExpression(), !3131)
  br i1 %11, label %12, label %14, !dbg !3140

12:                                               ; preds = %10
  %13 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef %5) #12, !dbg !3141
  br label %16, !dbg !3143

14:                                               ; preds = %10
  %15 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %3, i32 noundef %5) #12, !dbg !3144
  br label %16

16:                                               ; preds = %6, %12, %14
  %17 = phi ptr [ %15, %14 ], [ %13, %12 ], [ %2, %6 ]
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !3146
    #dbg_value(ptr addrspace(271) %18, !3068, !DIExpression(), !3131)
    #dbg_value(i32 64, !3070, !DIExpression(), !3131)
  store ptr addrspace(271) %18, ptr %1, align 4, !dbg !3147
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 64, !dbg !3148
    #dbg_value(ptr addrspace(271) %19, !3069, !DIExpression(), !3131)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3149
  store ptr addrspace(271) %19, ptr %20, align 4, !dbg !3150
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !3151
  %22 = load i8, ptr addrspace(271) %21, align 4, !dbg !3151
  %23 = zext i8 %22 to i32, !dbg !3152
  %24 = shl nuw nsw i32 %23, 5, !dbg !3153
    #dbg_value(i32 %24, !3070, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !3131)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 %24, !dbg !3154
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 64, !dbg !3154
    #dbg_value(ptr addrspace(271) %26, !3071, !DIExpression(), !3131)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3155
  store ptr addrspace(271) %26, ptr %27, align 4, !dbg !3156
    #dbg_value(ptr addrspace(271) %33, !3075, !DIExpression(), !3131)
    #dbg_value(i32 3, !3067, !DIExpression(), !3131)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 780
    #dbg_value(i64 3, !3067, !DIExpression(), !3131)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 792, !dbg !3157
  store i32 0, ptr %29, align 4, !dbg !3160
    #dbg_value(i64 2, !3067, !DIExpression(), !3131)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 788, !dbg !3157
  store i32 0, ptr %30, align 4, !dbg !3161
    #dbg_value(i64 1, !3067, !DIExpression(), !3131)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 784, !dbg !3157
  store i32 0, ptr %31, align 4, !dbg !3162
    #dbg_value(i64 0, !3067, !DIExpression(), !3131)
  store i32 0, ptr %28, align 4, !dbg !3163
    #dbg_value(i64 -1, !3067, !DIExpression(), !3131)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3164
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !3165
    #dbg_value(i32 0, !3064, !DIExpression(), !3131)
    #dbg_value(i32 poison, !3065, !DIExpression(), !3131)
    #dbg_value(i32 poison, !3066, !DIExpression(), !3131)
    #dbg_value(i32 0, !3067, !DIExpression(), !3131)
  %34 = load i8, ptr addrspace(271) %21, align 4, !dbg !3166
  %35 = icmp eq i8 %34, 0, !dbg !3167
  br i1 %35, label %91, label %36, !dbg !3168

36:                                               ; preds = %16, %84
  %37 = phi i32 [ %73, %84 ], [ 0, %16 ]
  %38 = phi i8 [ %86, %84 ], [ 0, %16 ]
  %39 = phi i8 [ %85, %84 ], [ 0, %16 ]
  %40 = phi i32 [ %87, %84 ], [ 0, %16 ]
    #dbg_value(i32 %37, !3064, !DIExpression(), !3131)
    #dbg_value(i32 %40, !3067, !DIExpression(), !3131)
  %41 = getelementptr inbounds nuw %struct.EftSetGroupDef, ptr addrspace(271) %19, i32 %40, !dbg !3169
    #dbg_value(ptr addrspace(271) %41, !3077, !DIExpression(), !3170)
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !3171
  %43 = zext i8 %42 to i64, !dbg !3172
  %44 = getelementptr inbounds nuw %struct.EftSetGroup, ptr %32, i64 %43, !dbg !3173
  %45 = addrspacecast ptr %44 to ptr addrspace(271), !dbg !3174
    #dbg_value(ptr addrspace(271) %45, !3072, !DIExpression(), !3131)
  %46 = getelementptr inbounds nuw %struct.EftSetDef, ptr addrspace(271) %26, i32 %37, !dbg !3175
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !3176
  store ptr addrspace(271) %46, ptr addrspace(271) %47, align 4, !dbg !3177
  store ptr addrspace(271) %41, ptr addrspace(271) %45, align 4, !dbg !3178
  %48 = trunc i32 %37 to i8, !dbg !3179
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 8, !dbg !3180
  store i8 %48, ptr addrspace(271) %49, align 4, !dbg !3181
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 9, !dbg !3182
  store i8 %38, ptr addrspace(271) %50, align 1, !dbg !3183
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 10, !dbg !3184
  store i8 %39, ptr addrspace(271) %51, align 2, !dbg !3185
  %52 = load i8, ptr addrspace(271) %41, align 1, !dbg !3186
    #dbg_value(i8 %52, !3187, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3191)
    #dbg_value(i32 0, !3190, !DIExpression(), !3191)
  %53 = add i8 %52, -2, !dbg !3193
  %54 = icmp ult i8 %53, 17, !dbg !3193
  br i1 %54, label %55, label %59, !dbg !3193

55:                                               ; preds = %36
  %56 = zext nneg i8 %53 to i64, !dbg !3193
  %57 = getelementptr inbounds nuw i32, ptr @switch.table.EftEmit_TypeToResKind, i64 %56, !dbg !3193
  %58 = load i32, ptr %57, align 4, !dbg !3193
  br label %59, !dbg !3193

59:                                               ; preds = %55, %36
  %60 = phi i32 [ 0, %36 ], [ %58, %55 ], !dbg !3191
    #dbg_value(i32 %60, !3190, !DIExpression(), !3191)
  %61 = trunc nuw nsw i32 %60 to i8, !dbg !3194
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 11, !dbg !3195
  store i8 %61, ptr addrspace(271) %62, align 1, !dbg !3196
  %63 = shl nuw nsw i32 %60, 2, !dbg !3197
    #dbg_value(i32 %63, !3081, !DIExpression(DW_OP_constu, 768, DW_OP_or, DW_OP_stack_value), !3170)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 %63, !dbg !3198
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 768, !dbg !3198
    #dbg_value(ptr addrspace(271) %65, !3080, !DIExpression(), !3170)
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !3199
  %67 = trunc i32 %66 to i8, !dbg !3200
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 12, !dbg !3201
  store i8 %67, ptr addrspace(271) %68, align 4, !dbg !3202
  %69 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !3203
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1, !dbg !3204
  %71 = load i8, ptr addrspace(271) %70, align 1, !dbg !3205
  %72 = zext i8 %71 to i32, !dbg !3206
    #dbg_value(i32 %72, !3082, !DIExpression(), !3170)
  %73 = add nuw nsw i32 %37, %72, !dbg !3207
    #dbg_value(i32 %73, !3064, !DIExpression(), !3131)
  %74 = load i8, ptr addrspace(271) %41, align 1, !dbg !3208
  %75 = icmp eq i8 %74, 0, !dbg !3210
  br i1 %75, label %84, label %76, !dbg !3211

76:                                               ; preds = %59
  %77 = add i8 %71, %38, !dbg !3212
    #dbg_value(i32 poison, !3065, !DIExpression(), !3131)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 2, !dbg !3214
  %79 = load i8, ptr addrspace(271) %78, align 1, !dbg !3214
  %80 = zext i8 %79 to i32, !dbg !3215
  %81 = add i8 %79, %39, !dbg !3216
    #dbg_value(i32 poison, !3066, !DIExpression(), !3131)
  %82 = load i32, ptr addrspace(271) %65, align 4, !dbg !3217
  %83 = add nsw i32 %82, %80, !dbg !3218
  store i32 %83, ptr addrspace(271) %65, align 4, !dbg !3219
  br label %84, !dbg !3220

84:                                               ; preds = %76, %59
  %85 = phi i8 [ %81, %76 ], [ %39, %59 ], !dbg !3131
  %86 = phi i8 [ %77, %76 ], [ %38, %59 ], !dbg !3131
    #dbg_value(i32 poison, !3065, !DIExpression(), !3131)
    #dbg_value(i32 poison, !3066, !DIExpression(), !3131)
  %87 = add nuw nsw i32 %40, 1, !dbg !3221
    #dbg_value(i32 %73, !3064, !DIExpression(), !3131)
    #dbg_value(i32 %87, !3067, !DIExpression(), !3131)
  %88 = load i8, ptr addrspace(271) %21, align 4, !dbg !3166
  %89 = zext i8 %88 to i32, !dbg !3222
  %90 = icmp samesign ult i32 %87, %89, !dbg !3223
  br i1 %90, label %36, label %91, !dbg !3224, !llvm.loop !3225

91:                                               ; preds = %84, %16
  br i1 %9, label %92, label %252, !dbg !3228

92:                                               ; preds = %91
  %93 = add nsw i32 %5, 1, !dbg !3230
    #dbg_value(i32 %93, !3074, !DIExpression(), !3131)
  %94 = load i32, ptr %28, align 4, !dbg !3231
  %95 = icmp sgt i32 %94, 0, !dbg !3232
  br i1 %95, label %96, label %102, !dbg !3233

96:                                               ; preds = %92
  %97 = mul nuw nsw i32 %94, 520, !dbg !3234
    #dbg_value(i32 %97, !3083, !DIExpression(), !3235)
  %98 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3236
    #dbg_value(i32 %98, !3087, !DIExpression(), !3235)
  %99 = tail call ptr @BtlPool_Alloc(i32 noundef %98, i32 noundef %97) #12, !dbg !3237
  %100 = addrspacecast ptr %99 to ptr addrspace(271), !dbg !3238
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 764, !dbg !3239
  store ptr addrspace(271) %100, ptr %101, align 4, !dbg !3240
  br label %102, !dbg !3241

102:                                              ; preds = %96, %92
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 784, !dbg !3242
  %104 = load i32, ptr %103, align 4, !dbg !3242
  %105 = icmp sgt i32 %104, 0, !dbg !3243
  br i1 %105, label %106, label %112, !dbg !3244

106:                                              ; preds = %102
  %107 = mul nuw nsw i32 %104, 264, !dbg !3245
    #dbg_value(i32 %107, !3088, !DIExpression(), !3246)
  %108 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3247
    #dbg_value(i32 %108, !3092, !DIExpression(), !3246)
  %109 = tail call ptr @BtlPool_Alloc(i32 noundef %108, i32 noundef %107) #12, !dbg !3248
  %110 = addrspacecast ptr %109 to ptr addrspace(271), !dbg !3249
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 768, !dbg !3250
  store ptr addrspace(271) %110, ptr %111, align 4, !dbg !3251
  br label %112, !dbg !3252

112:                                              ; preds = %106, %102
  %113 = getelementptr inbounds nuw i8, ptr %1, i64 788, !dbg !3253
  %114 = load i32, ptr %113, align 4, !dbg !3253
  %115 = icmp sgt i32 %114, 0, !dbg !3254
  br i1 %115, label %116, label %122, !dbg !3255

116:                                              ; preds = %112
  %117 = mul nuw nsw i32 %114, 136, !dbg !3256
    #dbg_value(i32 %117, !3093, !DIExpression(), !3257)
  %118 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3258
    #dbg_value(i32 %118, !3097, !DIExpression(), !3257)
  %119 = tail call ptr @BtlPool_Alloc(i32 noundef %118, i32 noundef %117) #12, !dbg !3259
  %120 = addrspacecast ptr %119 to ptr addrspace(271), !dbg !3260
  %121 = getelementptr inbounds nuw i8, ptr %1, i64 772, !dbg !3261
  store ptr addrspace(271) %120, ptr %121, align 4, !dbg !3262
  br label %122, !dbg !3263

122:                                              ; preds = %116, %112
  %123 = getelementptr inbounds nuw i8, ptr %1, i64 792, !dbg !3264
  %124 = load i32, ptr %123, align 4, !dbg !3264
  %125 = icmp sgt i32 %124, 0, !dbg !3265
  br i1 %125, label %126, label %132, !dbg !3266

126:                                              ; preds = %122
  %127 = mul nuw nsw i32 %124, 72, !dbg !3267
    #dbg_value(i32 %127, !3098, !DIExpression(), !3268)
  %128 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3269
    #dbg_value(i32 %128, !3102, !DIExpression(), !3268)
  %129 = tail call ptr @BtlPool_Alloc(i32 noundef %128, i32 noundef %127) #12, !dbg !3270
  %130 = addrspacecast ptr %129 to ptr addrspace(271), !dbg !3271
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 776, !dbg !3272
  store ptr addrspace(271) %130, ptr %131, align 4, !dbg !3273
  br label %132, !dbg !3274

132:                                              ; preds = %126, %122
    #dbg_value(i32 0, !3067, !DIExpression(), !3131)
    #dbg_value(i32 %93, !3074, !DIExpression(), !3131)
  %133 = load i8, ptr addrspace(271) %21, align 4, !dbg !3275
  %134 = icmp eq i8 %133, 0, !dbg !3276
  br i1 %134, label %252, label %135, !dbg !3277

135:                                              ; preds = %132
  %136 = icmp eq i32 %4, 1
  %137 = getelementptr inbounds nuw i8, ptr %1, i64 776
  %138 = getelementptr inbounds nuw i8, ptr %1, i64 772
  %139 = getelementptr inbounds nuw i8, ptr %1, i64 768
  %140 = getelementptr inbounds nuw i8, ptr %1, i64 764
  br label %141, !dbg !3277

141:                                              ; preds = %135, %246
  %142 = phi i32 [ 0, %135 ], [ %248, %246 ]
  %143 = phi i32 [ %93, %135 ], [ %247, %246 ]
    #dbg_value(i32 %142, !3067, !DIExpression(), !3131)
    #dbg_value(i32 %143, !3074, !DIExpression(), !3131)
  %144 = getelementptr inbounds nuw %struct.EftSetGroupDef, ptr addrspace(271) %19, i32 %142, !dbg !3278
    #dbg_value(ptr addrspace(271) %144, !3103, !DIExpression(), !3279)
  %145 = load i8, ptr addrspace(271) %144, align 1, !dbg !3280
  %146 = icmp eq i8 %145, 0, !dbg !3282
  br i1 %146, label %246, label %147, !dbg !3283

147:                                              ; preds = %141
    #dbg_value(i32 1, !3106, !DIExpression(), !3279)
  %148 = zext i8 %145 to i64, !dbg !3284
  %149 = getelementptr inbounds nuw %struct.EftSetGroup, ptr %32, i64 %148, !dbg !3285
  %150 = addrspacecast ptr %149 to ptr addrspace(271), !dbg !3286
    #dbg_value(ptr addrspace(271) %150, !3072, !DIExpression(), !3131)
    #dbg_value(i32 poison, !3106, !DIExpression(), !3279)
    #dbg_value(i32 0, !3076, !DIExpression(), !3131)
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 2
    #dbg_value(i32 %143, !3074, !DIExpression(), !3131)
  %152 = load i8, ptr addrspace(271) %151, align 1, !dbg !3287
  %153 = icmp eq i8 %152, 0, !dbg !3288
  br i1 %153, label %158, label %154, !dbg !3289

154:                                              ; preds = %147
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 10
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 12
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 11
  br label %165, !dbg !3289

158:                                              ; preds = %206, %147
  %159 = phi i32 [ %143, %147 ], [ %181, %206 ], !dbg !3131
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 1
    #dbg_value(i32 %159, !3074, !DIExpression(), !3131)
    #dbg_value(i32 0, !3076, !DIExpression(), !3131)
  %161 = load i8, ptr addrspace(271) %160, align 1, !dbg !3290
  %162 = icmp eq i8 %161, 0, !dbg !3291
  br i1 %162, label %246, label %163, !dbg !3292

163:                                              ; preds = %158
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 9
  br label %211, !dbg !3292

165:                                              ; preds = %154, %206
  %166 = phi i32 [ %143, %154 ], [ %181, %206 ]
  %167 = phi i32 [ 0, %154 ], [ %207, %206 ]
    #dbg_value(i32 %166, !3074, !DIExpression(), !3131)
    #dbg_value(i32 %167, !3076, !DIExpression(), !3131)
  %168 = load i8, ptr addrspace(271) %155, align 2, !dbg !3293
  %169 = zext i8 %168 to i32, !dbg !3294
  %170 = add nuw nsw i32 %167, %169, !dbg !3295
    #dbg_value(i32 %170, !3107, !DIExpression(), !3296)
  %171 = zext nneg i32 %170 to i64, !dbg !3297
  %172 = getelementptr inbounds nuw ptr addrspace(271), ptr %32, i64 %171, !dbg !3297
  %173 = getelementptr inbounds nuw i8, ptr %172, i64 304, !dbg !3297
  br i1 %136, label %174, label %176, !dbg !3298

174:                                              ; preds = %165
    #dbg_value(i32 %166, !3074, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3131)
  %175 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef %166) #12, !dbg !3299
  br label %178, !dbg !3301

176:                                              ; preds = %165
    #dbg_value(i32 %166, !3074, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3131)
    #dbg_value(i32 %166, !3111, !DIExpression(), !3302)
    #dbg_value(ptr %3, !3115, !DIExpression(), !3302)
  %177 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %3, i32 noundef %166) #12, !dbg !3303
  br label %178

178:                                              ; preds = %176, %174
  %179 = phi ptr [ %177, %176 ], [ %175, %174 ]
  %180 = addrspacecast ptr %179 to ptr addrspace(271), !dbg !3297
  store ptr addrspace(271) %180, ptr %173, align 4, !dbg !3297
  %181 = add nsw i32 %166, 1, !dbg !3297
    #dbg_value(i32 %181, !3074, !DIExpression(), !3131)
  %182 = load i8, ptr addrspace(271) %156, align 4, !dbg !3304
  %183 = zext i8 %182 to i32, !dbg !3305
  %184 = add nuw nsw i32 %167, %183, !dbg !3306
    #dbg_value(i32 %184, !3110, !DIExpression(), !3296)
  %185 = load i8, ptr addrspace(271) %157, align 1, !dbg !3307
  switch i8 %185, label %206 [
    i8 0, label %186
    i8 1, label %191
    i8 2, label %196
    i8 3, label %201
  ], !dbg !3308

186:                                              ; preds = %178
  %187 = load ptr addrspace(271), ptr %140, align 4, !dbg !3309
  %188 = mul nuw nsw i32 %184, 520, !dbg !3311
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 %188, !dbg !3312
  %190 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !3309
  tail call void @EftTexSet_Load32(ptr noundef %190, ptr noundef %179) #12, !dbg !3313
  br label %206, !dbg !3314

191:                                              ; preds = %178
  %192 = load ptr addrspace(271), ptr %139, align 4, !dbg !3315
  %193 = mul nuw nsw i32 %184, 264, !dbg !3316
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 %193, !dbg !3317
  %195 = addrspacecast ptr addrspace(271) %194 to ptr, !dbg !3315
  tail call void @EftTexSet_Load16(ptr noundef %195, ptr noundef %179) #12, !dbg !3318
  br label %206, !dbg !3319

196:                                              ; preds = %178
  %197 = load ptr addrspace(271), ptr %138, align 4, !dbg !3320
  %198 = mul nuw nsw i32 %184, 136, !dbg !3321
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 %198, !dbg !3322
  %200 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !3320
  tail call void @EftTexSet_Load8(ptr noundef %200, ptr noundef %179) #12, !dbg !3323
  br label %206, !dbg !3324

201:                                              ; preds = %178
  %202 = load ptr addrspace(271), ptr %137, align 4, !dbg !3325
  %203 = mul nuw nsw i32 %184, 72, !dbg !3326
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 %203, !dbg !3327
  %205 = addrspacecast ptr addrspace(271) %204 to ptr, !dbg !3325
  tail call void @EftTexSet_Load4(ptr noundef %205, ptr noundef %179) #12, !dbg !3328
  br label %206, !dbg !3329

206:                                              ; preds = %178, %201, %196, %191, %186
  %207 = add nuw nsw i32 %167, 1, !dbg !3330
    #dbg_value(i32 %181, !3074, !DIExpression(), !3131)
    #dbg_value(i32 %207, !3076, !DIExpression(), !3131)
  %208 = load i8, ptr addrspace(271) %151, align 1, !dbg !3287
  %209 = zext i8 %208 to i32, !dbg !3331
  %210 = icmp samesign ult i32 %207, %209, !dbg !3332
  br i1 %210, label %165, label %158, !dbg !3333, !llvm.loop !3334

211:                                              ; preds = %163, %240
  %212 = phi i32 [ %159, %163 ], [ %241, %240 ]
  %213 = phi i32 [ 0, %163 ], [ %242, %240 ]
    #dbg_value(i32 %212, !3074, !DIExpression(), !3131)
    #dbg_value(i32 %213, !3076, !DIExpression(), !3131)
  %214 = load i8, ptr addrspace(271) %164, align 1, !dbg !3337
  %215 = zext i8 %214 to i32, !dbg !3338
  %216 = add nuw nsw i32 %213, %215, !dbg !3339
    #dbg_value(i32 %216, !3116, !DIExpression(), !3340)
  %217 = zext nneg i32 %216 to i64, !dbg !3341
  %218 = getelementptr inbounds nuw %struct.EftSetPair, ptr %32, i64 %217, !dbg !3341
  %219 = getelementptr inbounds nuw i8, ptr %218, i64 432, !dbg !3341
  br i1 %136, label %220, label %222, !dbg !3342

220:                                              ; preds = %211
    #dbg_value(i32 %212, !3074, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3131)
  %221 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef %212) #12, !dbg !3343
  br label %224, !dbg !3345

222:                                              ; preds = %211
    #dbg_value(i32 %212, !3074, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3131)
    #dbg_value(i32 %212, !3119, !DIExpression(), !3346)
    #dbg_value(ptr %3, !3123, !DIExpression(), !3346)
  %223 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %3, i32 noundef %212) #12, !dbg !3347
  br label %224

224:                                              ; preds = %222, %220
  %225 = phi ptr [ %223, %222 ], [ %221, %220 ]
  %226 = addrspacecast ptr %225 to ptr addrspace(271), !dbg !3341
  store ptr addrspace(271) %226, ptr %219, align 4, !dbg !3341
  %227 = add nsw i32 %212, 1, !dbg !3341
    #dbg_value(i32 %227, !3074, !DIExpression(), !3131)
  switch i8 %145, label %228 [
    i8 14, label %240
    i8 2, label %240
  ], !dbg !3348

228:                                              ; preds = %224
  %229 = add nsw i32 %212, 2, !dbg !3349
  %230 = zext nneg i32 %216 to i64, !dbg !3349
  %231 = getelementptr inbounds nuw %struct.EftSetPair, ptr %32, i64 %230, !dbg !3349
  %232 = getelementptr inbounds nuw i8, ptr %231, i64 436, !dbg !3349
  br i1 %136, label %233, label %235, !dbg !3350

233:                                              ; preds = %228
    #dbg_value(i32 %229, !3074, !DIExpression(), !3131)
  %234 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef %227) #12, !dbg !3351
  br label %237, !dbg !3353

235:                                              ; preds = %228
    #dbg_value(i32 %229, !3074, !DIExpression(), !3131)
    #dbg_value(i32 %227, !3124, !DIExpression(), !3354)
    #dbg_value(ptr %3, !3130, !DIExpression(), !3354)
  %236 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %3, i32 noundef %227) #12, !dbg !3355
  br label %237

237:                                              ; preds = %235, %233
  %238 = phi ptr [ %234, %233 ], [ %236, %235 ]
  %239 = addrspacecast ptr %238 to ptr addrspace(271), !dbg !3349
  store ptr addrspace(271) %239, ptr %232, align 4, !dbg !3349
  br label %240, !dbg !3356

240:                                              ; preds = %237, %224, %224
  %241 = phi i32 [ %227, %224 ], [ %227, %224 ], [ %229, %237 ], !dbg !3340
    #dbg_value(i32 %241, !3074, !DIExpression(), !3131)
  %242 = add nuw nsw i32 %213, 1, !dbg !3356
    #dbg_value(i32 %242, !3076, !DIExpression(), !3131)
  %243 = load i8, ptr addrspace(271) %160, align 1, !dbg !3290
  %244 = zext i8 %243 to i32, !dbg !3357
  %245 = icmp samesign ult i32 %242, %244, !dbg !3358
  br i1 %245, label %211, label %246, !dbg !3359, !llvm.loop !3360

246:                                              ; preds = %240, %158, %141
  %247 = phi i32 [ %143, %141 ], [ %159, %158 ], [ %241, %240 ], !dbg !3363
    #dbg_value(i32 %247, !3074, !DIExpression(), !3131)
  %248 = add nuw nsw i32 %142, 1, !dbg !3364
    #dbg_value(i32 %248, !3067, !DIExpression(), !3131)
  %249 = load i8, ptr addrspace(271) %21, align 4, !dbg !3275
  %250 = zext i8 %249 to i32, !dbg !3365
  %251 = icmp samesign ult i32 %248, %250, !dbg !3366
  br i1 %251, label %141, label %252, !dbg !3367, !llvm.loop !3368

252:                                              ; preds = %246, %132, %91
  ret void, !dbg !3371
}

; Function Attrs: noimplicitfloat
declare !dbg !3372 dso_local ptr @BtlScene_GetPackEntry(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolleyGroup_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3375 {
    #dbg_value(ptr %0, !3377, !DIExpression(), !3378)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3379
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3379
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3380
  tail call void @EftEmit_FreeSet(ptr noundef %4) #14, !dbg !3381
  ret void, !dbg !3382
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_FreeSet(ptr noundef captures(none) initializes((0, 12)) %0) local_unnamed_addr #0 !dbg !3383 {
    #dbg_value(ptr %0, !3387, !DIExpression(), !3408)
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !3409
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3410
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !3411
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3412
  store ptr addrspace(271) null, ptr %3, align 4, !dbg !3413
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 780, !dbg !3414
  %5 = load i32, ptr %4, align 4, !dbg !3415
  %6 = icmp sgt i32 %5, 0, !dbg !3416
  br i1 %6, label %7, label %12, !dbg !3417

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 764, !dbg !3418
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3419
    #dbg_value(ptr addrspace(271) %9, !3388, !DIExpression(), !3420)
  %10 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3421
    #dbg_value(i32 %10, !3392, !DIExpression(), !3420)
  %11 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !3422
  tail call void @BtlPool_Free(i32 noundef %10, ptr noundef %11) #12, !dbg !3423
  br label %12, !dbg !3424

12:                                               ; preds = %7, %1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 784, !dbg !3425
  %14 = load i32, ptr %13, align 4, !dbg !3425
  %15 = icmp sgt i32 %14, 0, !dbg !3426
  br i1 %15, label %16, label %21, !dbg !3427

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 768, !dbg !3428
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !3429
    #dbg_value(ptr addrspace(271) %18, !3393, !DIExpression(), !3430)
  %19 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3431
    #dbg_value(i32 %19, !3397, !DIExpression(), !3430)
  %20 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3432
  tail call void @BtlPool_Free(i32 noundef %19, ptr noundef %20) #12, !dbg !3433
  br label %21, !dbg !3434

21:                                               ; preds = %16, %12
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 788, !dbg !3435
  %23 = load i32, ptr %22, align 4, !dbg !3435
  %24 = icmp sgt i32 %23, 0, !dbg !3436
  br i1 %24, label %25, label %30, !dbg !3437

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 772, !dbg !3438
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !3439
    #dbg_value(ptr addrspace(271) %27, !3398, !DIExpression(), !3440)
  %28 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3441
    #dbg_value(i32 %28, !3402, !DIExpression(), !3440)
  %29 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !3442
  tail call void @BtlPool_Free(i32 noundef %28, ptr noundef %29) #12, !dbg !3443
  br label %30, !dbg !3444

30:                                               ; preds = %25, %21
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 792, !dbg !3445
  %32 = load i32, ptr %31, align 4, !dbg !3445
  %33 = icmp sgt i32 %32, 0, !dbg !3446
  br i1 %33, label %34, label %39, !dbg !3447

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 776, !dbg !3448
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !3449
    #dbg_value(ptr addrspace(271) %36, !3403, !DIExpression(), !3450)
  %37 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3451
    #dbg_value(i32 %37, !3407, !DIExpression(), !3450)
  %38 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3452
  tail call void @BtlPool_Free(i32 noundef %37, ptr noundef %38) #12, !dbg !3453
  br label %39, !dbg !3454

39:                                               ; preds = %34, %30
  ret void, !dbg !3455
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftVolleyGroup_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !3456 {
    #dbg_value(ptr %0, !3458, !DIExpression(), !3459)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3460
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3460
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3461
    #dbg_value(ptr %4, !3462, !DIExpression(), !3467)
    #dbg_value(i32 0, !3465, !DIExpression(), !3467)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 780
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 776
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 772
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 768
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 764
    #dbg_value(i64 0, !3465, !DIExpression(), !3467)
    #dbg_value(i32 0, !3466, !DIExpression(), !3467)
  %10 = load i32, ptr %5, align 4, !dbg !3469
  %11 = icmp sgt i32 %10, 0, !dbg !3473
  br i1 %11, label %12, label %26, !dbg !3474

12:                                               ; preds = %1, %22
  %13 = phi i32 [ %23, %22 ], [ %10, %1 ]
  %14 = phi i32 [ %24, %22 ], [ 0, %1 ]
    #dbg_value(i32 %14, !3466, !DIExpression(), !3467)
  %15 = load ptr addrspace(271), ptr %9, align 4, !dbg !3475
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !3479
  br i1 %16, label %22, label %17, !dbg !3480

17:                                               ; preds = %12
  %18 = mul nuw nsw i32 %14, 520, !dbg !3481
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %18, !dbg !3483
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 516, !dbg !3483
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !3484
  %21 = load i32, ptr %5, align 4, !dbg !3469
  br label %22, !dbg !3485

22:                                               ; preds = %17, %12
  %23 = phi i32 [ %21, %17 ], [ %13, %12 ], !dbg !3469
  %24 = add nuw nsw i32 %14, 1, !dbg !3486
    #dbg_value(i32 %24, !3466, !DIExpression(), !3467)
  %25 = icmp slt i32 %24, %23, !dbg !3487
  br i1 %25, label %12, label %26, !dbg !3488, !llvm.loop !3489

26:                                               ; preds = %22, %1
    #dbg_value(i64 1, !3465, !DIExpression(), !3467)
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 784
    #dbg_value(i32 0, !3466, !DIExpression(), !3467)
  %28 = load i32, ptr %27, align 4, !dbg !3469
  %29 = icmp sgt i32 %28, 0, !dbg !3492
  br i1 %29, label %30, label %44, !dbg !3493

30:                                               ; preds = %26, %40
  %31 = phi i32 [ %41, %40 ], [ %28, %26 ]
  %32 = phi i32 [ %42, %40 ], [ 0, %26 ]
    #dbg_value(i32 %32, !3466, !DIExpression(), !3467)
  %33 = load ptr addrspace(271), ptr %8, align 4, !dbg !3494
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !3496
  br i1 %34, label %40, label %35, !dbg !3497

35:                                               ; preds = %30
  %36 = mul nuw nsw i32 %32, 264, !dbg !3498
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 %36, !dbg !3500
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 260, !dbg !3500
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !3501
  %39 = load i32, ptr %27, align 4, !dbg !3469
  br label %40, !dbg !3502

40:                                               ; preds = %35, %30
  %41 = phi i32 [ %39, %35 ], [ %31, %30 ], !dbg !3469
  %42 = add nuw nsw i32 %32, 1, !dbg !3503
    #dbg_value(i32 %42, !3466, !DIExpression(), !3467)
  %43 = icmp slt i32 %42, %41, !dbg !3504
  br i1 %43, label %30, label %44, !dbg !3505, !llvm.loop !3506

44:                                               ; preds = %40, %26
    #dbg_value(i64 2, !3465, !DIExpression(), !3467)
  %45 = getelementptr inbounds nuw i8, ptr %4, i64 788
    #dbg_value(i32 0, !3466, !DIExpression(), !3467)
  %46 = load i32, ptr %45, align 4, !dbg !3469
  %47 = icmp sgt i32 %46, 0, !dbg !3507
  br i1 %47, label %48, label %62, !dbg !3508

48:                                               ; preds = %44, %58
  %49 = phi i32 [ %59, %58 ], [ %46, %44 ]
  %50 = phi i32 [ %60, %58 ], [ 0, %44 ]
    #dbg_value(i32 %50, !3466, !DIExpression(), !3467)
  %51 = load ptr addrspace(271), ptr %7, align 4, !dbg !3509
  %52 = icmp eq ptr addrspace(271) %51, null, !dbg !3511
  br i1 %52, label %58, label %53, !dbg !3512

53:                                               ; preds = %48
  %54 = mul nuw nsw i32 %50, 136, !dbg !3513
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 %54, !dbg !3515
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 132, !dbg !3515
  store i32 0, ptr addrspace(271) %56, align 4, !dbg !3516
  %57 = load i32, ptr %45, align 4, !dbg !3469
  br label %58, !dbg !3517

58:                                               ; preds = %53, %48
  %59 = phi i32 [ %57, %53 ], [ %49, %48 ], !dbg !3469
  %60 = add nuw nsw i32 %50, 1, !dbg !3518
    #dbg_value(i32 %60, !3466, !DIExpression(), !3467)
  %61 = icmp slt i32 %60, %59, !dbg !3519
  br i1 %61, label %48, label %62, !dbg !3520, !llvm.loop !3521

62:                                               ; preds = %58, %44
    #dbg_value(i64 3, !3465, !DIExpression(), !3467)
  %63 = getelementptr inbounds nuw i8, ptr %4, i64 792
    #dbg_value(i32 0, !3466, !DIExpression(), !3467)
  %64 = load i32, ptr %63, align 4, !dbg !3469
  %65 = icmp sgt i32 %64, 0, !dbg !3522
  br i1 %65, label %66, label %80, !dbg !3523

66:                                               ; preds = %62, %76
  %67 = phi i32 [ %77, %76 ], [ %64, %62 ]
  %68 = phi i32 [ %78, %76 ], [ 0, %62 ]
    #dbg_value(i32 %68, !3466, !DIExpression(), !3467)
  %69 = load ptr addrspace(271), ptr %6, align 4, !dbg !3524
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !3526
  br i1 %70, label %76, label %71, !dbg !3527

71:                                               ; preds = %66
  %72 = mul nuw nsw i32 %68, 72, !dbg !3528
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 %72, !dbg !3530
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 68, !dbg !3530
  store i32 0, ptr addrspace(271) %74, align 4, !dbg !3531
  %75 = load i32, ptr %63, align 4, !dbg !3469
  br label %76, !dbg !3532

76:                                               ; preds = %71, %66
  %77 = phi i32 [ %75, %71 ], [ %67, %66 ], !dbg !3469
  %78 = add nuw nsw i32 %68, 1, !dbg !3533
    #dbg_value(i32 %78, !3466, !DIExpression(), !3467)
  %79 = icmp slt i32 %78, %77, !dbg !3534
  br i1 %79, label %66, label %80, !dbg !3535, !llvm.loop !3536

80:                                               ; preds = %76, %62
    #dbg_value(i64 4, !3465, !DIExpression(), !3467)
  ret void, !dbg !3537
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftEmit_BeginFrame(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !3463 {
    #dbg_value(ptr %0, !3462, !DIExpression(), !3538)
    #dbg_value(i32 0, !3465, !DIExpression(), !3538)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 780
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 776
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 772
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 768
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 764
    #dbg_value(i64 0, !3465, !DIExpression(), !3538)
    #dbg_value(i32 0, !3466, !DIExpression(), !3538)
  %7 = load i32, ptr %2, align 4, !dbg !3539
  %8 = icmp sgt i32 %7, 0, !dbg !3540
  br i1 %8, label %9, label %21, !dbg !3541

9:                                                ; preds = %1, %17
  %10 = phi i32 [ %18, %17 ], [ 0, %1 ]
    #dbg_value(i32 %10, !3466, !DIExpression(), !3538)
  %11 = load ptr addrspace(271), ptr %6, align 4, !dbg !3542
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !3543
  br i1 %12, label %17, label %13, !dbg !3544

13:                                               ; preds = %9
  %14 = mul nuw nsw i32 %10, 520, !dbg !3545
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 %14, !dbg !3546
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 516, !dbg !3546
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !3547
  br label %17, !dbg !3548

17:                                               ; preds = %13, %9
  %18 = add nuw nsw i32 %10, 1, !dbg !3549
    #dbg_value(i32 %18, !3466, !DIExpression(), !3538)
  %19 = load i32, ptr %2, align 4, !dbg !3539
  %20 = icmp slt i32 %18, %19, !dbg !3550
  br i1 %20, label %9, label %21, !dbg !3551, !llvm.loop !3552

21:                                               ; preds = %17, %1
    #dbg_value(i64 1, !3465, !DIExpression(), !3538)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 784
    #dbg_value(i32 0, !3466, !DIExpression(), !3538)
  %23 = load i32, ptr %22, align 4, !dbg !3539
  %24 = icmp sgt i32 %23, 0, !dbg !3555
  br i1 %24, label %25, label %37, !dbg !3556

25:                                               ; preds = %21, %33
  %26 = phi i32 [ %34, %33 ], [ 0, %21 ]
    #dbg_value(i32 %26, !3466, !DIExpression(), !3538)
  %27 = load ptr addrspace(271), ptr %5, align 4, !dbg !3557
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !3558
  br i1 %28, label %33, label %29, !dbg !3559

29:                                               ; preds = %25
  %30 = mul nuw nsw i32 %26, 264, !dbg !3560
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 %30, !dbg !3561
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 260, !dbg !3561
  store i32 0, ptr addrspace(271) %32, align 4, !dbg !3562
  br label %33, !dbg !3563

33:                                               ; preds = %29, %25
  %34 = add nuw nsw i32 %26, 1, !dbg !3564
    #dbg_value(i32 %34, !3466, !DIExpression(), !3538)
  %35 = load i32, ptr %22, align 4, !dbg !3539
  %36 = icmp slt i32 %34, %35, !dbg !3565
  br i1 %36, label %25, label %37, !dbg !3566, !llvm.loop !3552

37:                                               ; preds = %33, %21
    #dbg_value(i64 2, !3465, !DIExpression(), !3538)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 788
    #dbg_value(i32 0, !3466, !DIExpression(), !3538)
  %39 = load i32, ptr %38, align 4, !dbg !3539
  %40 = icmp sgt i32 %39, 0, !dbg !3567
  br i1 %40, label %41, label %53, !dbg !3568

41:                                               ; preds = %37, %49
  %42 = phi i32 [ %50, %49 ], [ 0, %37 ]
    #dbg_value(i32 %42, !3466, !DIExpression(), !3538)
  %43 = load ptr addrspace(271), ptr %4, align 4, !dbg !3569
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !3570
  br i1 %44, label %49, label %45, !dbg !3571

45:                                               ; preds = %41
  %46 = mul nuw nsw i32 %42, 136, !dbg !3572
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 %46, !dbg !3573
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 132, !dbg !3573
  store i32 0, ptr addrspace(271) %48, align 4, !dbg !3574
  br label %49, !dbg !3575

49:                                               ; preds = %45, %41
  %50 = add nuw nsw i32 %42, 1, !dbg !3576
    #dbg_value(i32 %50, !3466, !DIExpression(), !3538)
  %51 = load i32, ptr %38, align 4, !dbg !3539
  %52 = icmp slt i32 %50, %51, !dbg !3577
  br i1 %52, label %41, label %53, !dbg !3578, !llvm.loop !3552

53:                                               ; preds = %49, %37
    #dbg_value(i64 3, !3465, !DIExpression(), !3538)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 792
    #dbg_value(i32 0, !3466, !DIExpression(), !3538)
  %55 = load i32, ptr %54, align 4, !dbg !3539
  %56 = icmp sgt i32 %55, 0, !dbg !3579
  br i1 %56, label %57, label %69, !dbg !3580

57:                                               ; preds = %53, %65
  %58 = phi i32 [ %66, %65 ], [ 0, %53 ]
    #dbg_value(i32 %58, !3466, !DIExpression(), !3538)
  %59 = load ptr addrspace(271), ptr %3, align 4, !dbg !3581
  %60 = icmp eq ptr addrspace(271) %59, null, !dbg !3582
  br i1 %60, label %65, label %61, !dbg !3583

61:                                               ; preds = %57
  %62 = mul nuw nsw i32 %58, 72, !dbg !3584
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 %62, !dbg !3585
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 68, !dbg !3585
  store i32 0, ptr addrspace(271) %64, align 4, !dbg !3586
  br label %65, !dbg !3587

65:                                               ; preds = %61, %57
  %66 = add nuw nsw i32 %58, 1, !dbg !3588
    #dbg_value(i32 %66, !3466, !DIExpression(), !3538)
  %67 = load i32, ptr %54, align 4, !dbg !3539
  %68 = icmp slt i32 %66, %67, !dbg !3589
  br i1 %68, label %57, label %69, !dbg !3590, !llvm.loop !3552

69:                                               ; preds = %65, %53
    #dbg_value(i64 4, !3465, !DIExpression(), !3538)
  ret void, !dbg !3591
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftVolleyGroup_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #5 !dbg !3592 {
    #dbg_value(ptr %0, !3594, !DIExpression(), !3595)
  ret void, !dbg !3596
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 4) i32 @EftEmit_TypeToResKind(i32 noundef %0) local_unnamed_addr #5 !dbg !3188 {
    #dbg_value(i32 %0, !3187, !DIExpression(), !3597)
    #dbg_value(i32 0, !3190, !DIExpression(), !3597)
  %2 = add i32 %0, -2, !dbg !3598
  %3 = icmp ult i32 %2, 17, !dbg !3598
  br i1 %3, label %4, label %8, !dbg !3598

4:                                                ; preds = %1
  %5 = zext nneg i32 %2 to i64, !dbg !3598
  %6 = getelementptr inbounds nuw i32, ptr @switch.table.EftEmit_TypeToResKind, i64 %5, !dbg !3598
  %7 = load i32, ptr %6, align 4, !dbg !3598
  br label %8, !dbg !3598

8:                                                ; preds = %4, %1
  %9 = phi i32 [ 0, %1 ], [ %7, %4 ], !dbg !3597
    #dbg_value(i32 %9, !3190, !DIExpression(), !3597)
  ret i32 %9, !dbg !3599
}

; Function Attrs: noimplicitfloat
declare !dbg !3600 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3603 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3606 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3609 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3613 dso_local void @EftTexSet_Load16(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3614 dso_local void @EftTexSet_Load8(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3615 dso_local void @EftTexSet_Load4(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3616 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @EftEmit_GetHead21(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !3619 {
    #dbg_value(ptr %0, !3621, !DIExpression(), !3622)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !3623
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 33, !dbg !3624
  %4 = load i8, ptr addrspace(271) %3, align 1, !dbg !3625
  %5 = zext i8 %4 to i32, !dbg !3626
  ret i32 %5, !dbg !3627
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @EftEmit_GetHead26(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !3628 {
    #dbg_value(ptr %0, !3630, !DIExpression(), !3631)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !3632
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 38, !dbg !3633
  %4 = load i8, ptr addrspace(271) %3, align 2, !dbg !3634
  %5 = zext i8 %4 to i32, !dbg !3635
  ret i32 %5, !dbg !3636
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @EftEmit_GetHead22(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !3637 {
    #dbg_value(ptr %0, !3639, !DIExpression(), !3640)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !3641
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 34, !dbg !3642
  %4 = load i8, ptr addrspace(271) %3, align 2, !dbg !3643
  %5 = zext i8 %4 to i32, !dbg !3644
  ret i32 %5, !dbg !3645
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @EftEmit_GetHead25(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !3646 {
    #dbg_value(ptr %0, !3648, !DIExpression(), !3649)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !3650
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 37, !dbg !3651
  %4 = load i8, ptr addrspace(271) %3, align 1, !dbg !3652
  %5 = zext i8 %4 to i32, !dbg !3653
  ret i32 %5, !dbg !3654
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftEmit_GetHead28(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !3655 {
    #dbg_value(ptr %0, !3659, !DIExpression(), !3660)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !3661
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !3662
  %4 = load float, ptr addrspace(271) %3, align 4, !dbg !3663
  ret float %4, !dbg !3664
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @EftEmit_GetPartFlags(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #4 !dbg !3665 {
    #dbg_value(ptr %0, !3667, !DIExpression(), !3670)
    #dbg_value(i32 %1, !3668, !DIExpression(), !3670)
    #dbg_value(i32 %2, !3669, !DIExpression(), !3670)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3671
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3671
  %6 = sext i32 %1 to i64, !dbg !3672
  %7 = getelementptr %struct.EftSetGroup, ptr %0, i64 %6, !dbg !3672
  %8 = getelementptr i8, ptr %7, i64 20, !dbg !3673
  %9 = load i8, ptr %8, align 4, !dbg !3673
  %10 = zext i8 %9 to i32, !dbg !3672
  %11 = getelementptr %struct.EftSetDef, ptr addrspace(271) %5, i32 %2, !dbg !3674
  %12 = getelementptr %struct.EftSetDef, ptr addrspace(271) %11, i32 %10, !dbg !3674
  %13 = load i8, ptr addrspace(271) %12, align 4, !dbg !3675
  %14 = zext i8 %13 to i32, !dbg !3676
  ret i32 %14, !dbg !3677
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 1024) i32 @EftEmit_GetFlags(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #9 !dbg !3678 {
    #dbg_value(ptr %0, !3682, !DIExpression(), !3705)
    #dbg_value(ptr %1, !3683, !DIExpression(), !3705)
    #dbg_value(i32 poison, !3684, !DIExpression(), !3705)
    #dbg_value(i32 %3, !3685, !DIExpression(), !3705)
    #dbg_value(i32 %4, !3686, !DIExpression(), !3705)
    #dbg_value(i32 %5, !3687, !DIExpression(), !3705)
    #dbg_value(i32 %6, !3688, !DIExpression(), !3705)
    #dbg_value(i32 %7, !3689, !DIExpression(), !3705)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3706
  %10 = sext i32 %3 to i64, !dbg !3707
  %11 = getelementptr inbounds %struct.EftSetGroup, ptr %9, i64 %10, !dbg !3708
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !3709
    #dbg_value(ptr addrspace(271) %12, !3690, !DIExpression(), !3705)
    #dbg_value(i32 0, !3691, !DIExpression(), !3705)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !3710
  %14 = load i8, ptr addrspace(271) %13, align 4, !dbg !3710
  %15 = zext i8 %14 to i32, !dbg !3711
  %16 = add nsw i32 %4, %15, !dbg !3712
    #dbg_value(i32 %16, !3694, !DIExpression(), !3705)
  %17 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3713
    #dbg_value(ptr addrspace(271) %17, !3692, !DIExpression(), !3705)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3714
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !3714
  %20 = sext i32 %16 to i64, !dbg !3715
  %21 = getelementptr inbounds %struct.EftSetDef, ptr addrspace(271) %19, i32 %16, !dbg !3716
    #dbg_value(ptr addrspace(271) %21, !3693, !DIExpression(), !3705)
  %22 = icmp eq i32 %6, 0, !dbg !3717
  br i1 %22, label %27, label %23, !dbg !3719

23:                                               ; preds = %8
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 320
  %25 = getelementptr inbounds i8, ptr %24, i64 %20
  %26 = load i8, ptr %25, align 1, !dbg !3720
  br label %127, !dbg !3719

27:                                               ; preds = %8
  %28 = and i32 %7, 2, !dbg !3721
  %29 = icmp eq i32 %28, 0, !dbg !3724
  br i1 %29, label %40, label %30, !dbg !3725

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !3726
  %32 = load i8, ptr addrspace(271) %31, align 4, !dbg !3726
  %33 = icmp eq i8 %32, 0, !dbg !3728
  %34 = zext i1 %33 to i32, !dbg !3729
    #dbg_value(i32 %34, !3691, !DIExpression(), !3705)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 9, !dbg !3730
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !3730
  %37 = icmp eq i8 %36, 1, !dbg !3732
  %38 = or disjoint i32 %34, 2
  %39 = select i1 %37, i32 %38, i32 %34, !dbg !3733
  br label %40, !dbg !3733

40:                                               ; preds = %30, %27
  %41 = phi i32 [ 0, %27 ], [ %39, %30 ], !dbg !3705
    #dbg_value(i32 %41, !3691, !DIExpression(), !3705)
  %42 = and i32 %7, 4, !dbg !3734
  %43 = icmp eq i32 %42, 0, !dbg !3736
  br i1 %43, label %55, label %44, !dbg !3737

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !3738
  %46 = load i8, ptr addrspace(271) %45, align 4, !dbg !3738
  %47 = icmp eq i8 %46, 1, !dbg !3741
  %48 = zext i1 %47 to i32, !dbg !3742
  %49 = or i32 %41, %48, !dbg !3742
    #dbg_value(i32 %49, !3691, !DIExpression(), !3705)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 9, !dbg !3743
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !3743
  %52 = icmp eq i8 %51, 2, !dbg !3745
  %53 = or i32 %49, 2
  %54 = select i1 %52, i32 %53, i32 %49, !dbg !3746
  br label %55, !dbg !3746

55:                                               ; preds = %44, %40
  %56 = phi i32 [ %41, %40 ], [ %54, %44 ], !dbg !3747
    #dbg_value(i32 %56, !3691, !DIExpression(), !3705)
  %57 = and i32 %7, 16, !dbg !3748
  %58 = icmp eq i32 %57, 0, !dbg !3750
  br i1 %58, label %70, label %59, !dbg !3751

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !3752
  %61 = load i8, ptr addrspace(271) %60, align 4, !dbg !3752
  %62 = icmp eq i8 %61, 3, !dbg !3755
  %63 = zext i1 %62 to i32, !dbg !3756
  %64 = or i32 %56, %63, !dbg !3756
    #dbg_value(i32 %64, !3691, !DIExpression(), !3705)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 9, !dbg !3757
  %66 = load i8, ptr addrspace(271) %65, align 1, !dbg !3757
  %67 = icmp eq i8 %66, 4, !dbg !3759
  %68 = or i32 %64, 2
  %69 = select i1 %67, i32 %68, i32 %64, !dbg !3760
  br label %70, !dbg !3760

70:                                               ; preds = %59, %55
  %71 = phi i32 [ %56, %55 ], [ %69, %59 ], !dbg !3747
    #dbg_value(i32 %71, !3691, !DIExpression(), !3705)
  %72 = and i32 %7, 32, !dbg !3761
  %73 = icmp eq i32 %72, 0, !dbg !3763
  br i1 %73, label %85, label %74, !dbg !3764

74:                                               ; preds = %70
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !3765
  %76 = load i8, ptr addrspace(271) %75, align 4, !dbg !3765
  %77 = icmp eq i8 %76, 4, !dbg !3768
  %78 = zext i1 %77 to i32, !dbg !3769
  %79 = or i32 %71, %78, !dbg !3769
    #dbg_value(i32 %79, !3691, !DIExpression(), !3705)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 9, !dbg !3770
  %81 = load i8, ptr addrspace(271) %80, align 1, !dbg !3770
  %82 = icmp eq i8 %81, 5, !dbg !3772
  %83 = or i32 %79, 2
  %84 = select i1 %82, i32 %83, i32 %79, !dbg !3773
  br label %85, !dbg !3773

85:                                               ; preds = %74, %70
  %86 = phi i32 [ %71, %70 ], [ %84, %74 ], !dbg !3747
    #dbg_value(i32 %86, !3691, !DIExpression(), !3705)
  %87 = and i32 %7, 64, !dbg !3774
  %88 = icmp eq i32 %87, 0, !dbg !3776
  br i1 %88, label %100, label %89, !dbg !3777

89:                                               ; preds = %85
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !3778
  %91 = load i8, ptr addrspace(271) %90, align 4, !dbg !3778
  %92 = icmp eq i8 %91, 5, !dbg !3781
  %93 = zext i1 %92 to i32, !dbg !3782
  %94 = or i32 %86, %93, !dbg !3782
    #dbg_value(i32 %94, !3691, !DIExpression(), !3705)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 9, !dbg !3783
  %96 = load i8, ptr addrspace(271) %95, align 1, !dbg !3783
  %97 = icmp eq i8 %96, 6, !dbg !3785
  %98 = or i32 %94, 2
  %99 = select i1 %97, i32 %98, i32 %94, !dbg !3786
  br label %100, !dbg !3786

100:                                              ; preds = %89, %85
  %101 = phi i32 [ %86, %85 ], [ %99, %89 ], !dbg !3747
    #dbg_value(i32 %101, !3691, !DIExpression(), !3705)
  %102 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !3787
  %103 = getelementptr inbounds i8, ptr %102, i64 %20, !dbg !3789
  %104 = load i8, ptr %103, align 1, !dbg !3789
  %105 = lshr i8 %104, 6, !dbg !3790
  %106 = and i8 %105, 1, !dbg !3790
  %107 = zext nneg i8 %106 to i32, !dbg !3790
  %108 = or i32 %101, %107, !dbg !3790
    #dbg_value(i32 %108, !3691, !DIExpression(), !3705)
  %109 = icmp sgt i8 %104, -1, !dbg !3791
  br i1 %109, label %116, label %110, !dbg !3793

110:                                              ; preds = %100
  %111 = load i8, ptr addrspace(271) %17, align 1, !dbg !3794
  %112 = icmp eq i8 %111, 17, !dbg !3795
  br i1 %112, label %113, label %116, !dbg !3796

113:                                              ; preds = %110
  %114 = or i32 %108, 256, !dbg !3797
    #dbg_value(i32 %114, !3691, !DIExpression(), !3705)
  %115 = and i8 %104, 127, !dbg !3799
  store i8 %115, ptr %103, align 1, !dbg !3800
  br label %116, !dbg !3801

116:                                              ; preds = %100, %110, %113
  %117 = phi i8 [ %104, %100 ], [ %104, %110 ], [ %115, %113 ]
  %118 = phi i32 [ %108, %100 ], [ %108, %110 ], [ %114, %113 ]
    #dbg_value(i32 %118, !3691, !DIExpression(), !3705)
  %119 = icmp eq i32 %5, 0, !dbg !3802
  br i1 %119, label %127, label %120, !dbg !3805

120:                                              ; preds = %116
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !3806
  %122 = load i8, ptr addrspace(271) %121, align 4, !dbg !3806
  switch i8 %122, label %125 [
    i8 2, label %123
    i8 6, label %127
  ], !dbg !3809

123:                                              ; preds = %120
  %124 = or i32 %118, 1, !dbg !3810
    #dbg_value(i32 %124, !3691, !DIExpression(), !3705)
  br label %127, !dbg !3812

125:                                              ; preds = %120
  %126 = or i32 %118, 2, !dbg !3813
    #dbg_value(i32 %126, !3691, !DIExpression(), !3705)
  br label %127, !dbg !3816

127:                                              ; preds = %23, %120, %116, %125, %123
  %128 = phi i8 [ %117, %116 ], [ %117, %123 ], [ %117, %125 ], [ %117, %120 ], [ %26, %23 ], !dbg !3720
  %129 = phi i32 [ %118, %116 ], [ %124, %123 ], [ %126, %125 ], [ %118, %120 ], [ 6, %23 ], !dbg !3705
    #dbg_value(i32 %129, !3691, !DIExpression(), !3705)
  %130 = zext i8 %128 to i32, !dbg !3817
    #dbg_value(i32 %130, !3695, !DIExpression(), !3705)
  %131 = and i32 %130, 2, !dbg !3818
    #dbg_value(i32 %131, !3696, !DIExpression(), !3705)
  %132 = icmp eq i32 %131, 0, !dbg !3819
  %133 = and i32 %129, -2
  %134 = select i1 %132, i32 %129, i32 %133, !dbg !3821
    #dbg_value(i32 %134, !3691, !DIExpression(), !3705)
  %135 = and i32 %130, 4, !dbg !3822
  %136 = icmp eq i32 %135, 0, !dbg !3824
  %137 = and i32 %134, -3, !dbg !3825
  %138 = select i1 %136, i32 %134, i32 %137, !dbg !3825
    #dbg_value(i32 %138, !3691, !DIExpression(), !3705)
  %139 = load i8, ptr addrspace(271) %21, align 4, !dbg !3826
    #dbg_value(i8 %139, !3697, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3705)
  %140 = and i8 %139, 2, !dbg !3827
  %141 = icmp eq i8 %140, 0, !dbg !3829
  br i1 %141, label %149, label %142, !dbg !3830

142:                                              ; preds = %127
  %143 = load i8, ptr addrspace(271) %17, align 1, !dbg !3831
  switch i8 %143, label %147 [
    i8 17, label %144
    i8 15, label %144
  ], !dbg !3834

144:                                              ; preds = %142, %142
  %145 = and i32 %138, -529, !dbg !3835
    #dbg_value(i32 %138, !3691, !DIExpression(DW_OP_constu, 18446744073709551087, DW_OP_and, DW_OP_stack_value), !3705)
  %146 = or disjoint i32 %145, 512, !dbg !3837
    #dbg_value(i32 %146, !3691, !DIExpression(), !3705)
  br label %156, !dbg !3838

147:                                              ; preds = %142
  %148 = and i32 %138, -17, !dbg !3839
    #dbg_value(i32 %148, !3691, !DIExpression(), !3705)
  br label %156

149:                                              ; preds = %127
  br i1 %132, label %173, label %150, !dbg !3841

150:                                              ; preds = %149
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !3844
  %152 = load i8, ptr addrspace(271) %151, align 4, !dbg !3844
  %153 = icmp eq i8 %152, 2, !dbg !3846
  %154 = or i32 %138, 16
  %155 = select i1 %153, i32 %138, i32 %154, !dbg !3847
    #dbg_value(i32 %155, !3691, !DIExpression(), !3705)
    #dbg_value(i32 %130, !3698, !DIExpression(), !3705)
  br label %158, !dbg !3848

156:                                              ; preds = %144, %147
  %157 = phi i32 [ %146, %144 ], [ %148, %147 ], !dbg !3705
    #dbg_value(i32 %157, !3691, !DIExpression(), !3705)
    #dbg_value(i32 %130, !3698, !DIExpression(), !3705)
  br i1 %132, label %173, label %158, !dbg !3848

158:                                              ; preds = %150, %156
  %159 = phi i32 [ %155, %150 ], [ %157, %156 ]
    #dbg_value(i32 poison, !3691, !DIExpression(), !3705)
  br i1 %136, label %160, label %173, !dbg !3849

160:                                              ; preds = %158
    #dbg_value(i8 poison, !3699, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3850)
  %161 = and i32 %130, 32, !dbg !3851
  %162 = icmp eq i32 %161, 0, !dbg !3853
  %163 = select i1 %162, i32 10, i32 54, !dbg !3854
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %163, !dbg !3854
  %165 = load i8, ptr addrspace(271) %164, align 2, !dbg !3850
    #dbg_value(i8 %165, !3699, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3850)
  %166 = icmp eq i8 %165, 5, !dbg !3855
  br i1 %166, label %167, label %169, !dbg !3857

167:                                              ; preds = %160
  %168 = or i32 %159, 192, !dbg !3858
    #dbg_value(i32 %168, !3691, !DIExpression(), !3705)
  br label %173, !dbg !3860

169:                                              ; preds = %160
  %170 = icmp slt i8 %139, 0, !dbg !3861
  %171 = select i1 %170, i32 192, i32 64, !dbg !3861
  %172 = or i32 %159, %171, !dbg !3861
  br label %173, !dbg !3861

173:                                              ; preds = %169, %167, %156, %158, %149
  %174 = phi i32 [ %159, %158 ], [ %138, %149 ], [ %157, %156 ], [ %168, %167 ], [ %172, %169 ], !dbg !3705
    #dbg_value(i32 %174, !3691, !DIExpression(), !3705)
    #dbg_label(!3704, !3863)
  ret i32 %174, !dbg !3864
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 1024) i32 @EftEmit_GetFlagsFromMask(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #9 !dbg !3865 {
    #dbg_value(ptr %0, !3867, !DIExpression(), !3876)
    #dbg_value(ptr %1, !3868, !DIExpression(), !3876)
    #dbg_value(i32 %2, !3869, !DIExpression(), !3876)
    #dbg_value(i32 %3, !3870, !DIExpression(), !3876)
    #dbg_value(i32 %4, !3871, !DIExpression(), !3876)
    #dbg_value(i32 %5, !3872, !DIExpression(), !3876)
    #dbg_value(i32 %6, !3873, !DIExpression(), !3876)
    #dbg_value(i32 %7, !3874, !DIExpression(), !3876)
  %9 = shl i32 %7, 1, !dbg !3877
    #dbg_value(i32 %9, !3875, !DIExpression(DW_OP_constu, 2, DW_OP_and, DW_OP_stack_value), !3876)
    #dbg_value(i32 %9, !3875, !DIExpression(DW_OP_constu, 6, DW_OP_and, DW_OP_stack_value), !3876)
    #dbg_value(i32 %9, !3875, !DIExpression(DW_OP_constu, 14, DW_OP_and, DW_OP_stack_value), !3876)
    #dbg_value(i32 %9, !3875, !DIExpression(DW_OP_constu, 30, DW_OP_and, DW_OP_stack_value), !3876)
    #dbg_value(i32 %9, !3875, !DIExpression(DW_OP_constu, 62, DW_OP_and, DW_OP_stack_value), !3876)
  %10 = and i32 %9, 126, !dbg !3878
    #dbg_value(i32 %10, !3875, !DIExpression(), !3876)
  %11 = tail call i32 @EftEmit_GetFlags(ptr noundef %0, ptr noundef %1, i32 poison, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %10) #14, !dbg !3880
  ret i32 %11, !dbg !3881
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_TagTask(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !3882 {
    #dbg_value(ptr %0, !3886, !DIExpression(), !3890)
    #dbg_value(i32 %1, !3887, !DIExpression(), !3890)
    #dbg_value(i32 %2, !3888, !DIExpression(), !3890)
  %4 = icmp eq ptr %0, null, !dbg !3891
  br i1 %4, label %16, label %5, !dbg !3893

5:                                                ; preds = %3
  switch i32 %2, label %6 [
    i32 5, label %16
    i32 2, label %16
  ], !dbg !3894

6:                                                ; preds = %5
  %7 = icmp eq i32 %1, 0, !dbg !3895
  br i1 %7, label %14, label %8, !dbg !3897

8:                                                ; preds = %6
  %9 = add i32 %1, -2, !dbg !3898
  %10 = icmp ult i32 %9, 14, !dbg !3899
  %11 = shl nuw nsw i32 %1, 20, !dbg !3900
  %12 = add nsw i32 %11, -1048576, !dbg !3900
  %13 = select i1 %10, i32 %12, i32 4096, !dbg !3900
  br label %14, !dbg !3901

14:                                               ; preds = %6, %8
  %15 = phi i32 [ %13, %8 ], [ 2048, %6 ], !dbg !3902
    #dbg_value(i32 %15, !3889, !DIExpression(), !3890)
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %15) #12, !dbg !3903
    #dbg_value(i32 0, !3889, !DIExpression(), !3890)
  br label %16, !dbg !3904

16:                                               ; preds = %5, %5, %3, %14
  ret void, !dbg !3905
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType0(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6, float noundef %7, float noundef %8, float noundef %9) local_unnamed_addr #0 !dbg !3906 {
  %11 = alloca %struct.EftEmitLightArg, align 16, !DIAssignID !3938
    #dbg_assign(i1 poison, !3930, !DIExpression(), !3938, ptr %11, !DIExpression(), !3939)
  %12 = alloca %struct.EftEmitLightArg, align 16, !DIAssignID !3940
    #dbg_assign(i1 poison, !3934, !DIExpression(), !3940, ptr %12, !DIExpression(), !3941)
  %13 = alloca %struct.EftEmitLightArg, align 16
  %14 = alloca %struct.Vec4, align 4
    #dbg_value(ptr %0, !3916, !DIExpression(), !3942)
    #dbg_value(ptr %1, !3917, !DIExpression(), !3942)
    #dbg_value(i32 %2, !3918, !DIExpression(), !3942)
    #dbg_value(i32 %3, !3919, !DIExpression(), !3942)
    #dbg_value(i32 %4, !3920, !DIExpression(), !3942)
    #dbg_value(i32 %5, !3921, !DIExpression(), !3942)
    #dbg_value(ptr %6, !3922, !DIExpression(), !3942)
    #dbg_value(float %7, !3923, !DIExpression(), !3942)
    #dbg_value(float %8, !3924, !DIExpression(), !3942)
    #dbg_value(float %9, !3925, !DIExpression(), !3942)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3943
  %16 = load i8, ptr %15, align 4, !dbg !3943
  %17 = zext i8 %16 to i32, !dbg !3944
  %18 = add nsw i32 %5, %17, !dbg !3945
    #dbg_value(i32 %18, !3926, !DIExpression(), !3942)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3946
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !3946
  %21 = sext i32 %18 to i64, !dbg !3947
  %22 = getelementptr inbounds %struct.EftSetDef, ptr addrspace(271) %20, i32 %18, !dbg !3948
    #dbg_value(ptr addrspace(271) %22, !3927, !DIExpression(), !3942)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !3949
  %24 = load i8, ptr addrspace(271) %23, align 4, !dbg !3950
    #dbg_value(i8 %24, !3928, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3942)
  switch i8 %24, label %152 [
    i8 0, label %25
    i8 1, label %75
  ], !dbg !3951

25:                                               ; preds = %10
  %26 = and i32 %2, 1, !dbg !3952
  %27 = icmp eq i32 %26, 0, !dbg !3953
  br i1 %27, label %137, label %28, !dbg !3954

28:                                               ; preds = %25
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !3955
  store float 0.000000e+00, ptr %11, align 16, !dbg !3956, !DIAssignID !3957
    #dbg_assign(float 0.000000e+00, !3930, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3957, ptr %11, !DIExpression(), !3939)
  %29 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !3958
  store float 0.000000e+00, ptr %29, align 4, !dbg !3956, !DIAssignID !3959
    #dbg_assign(float 0.000000e+00, !3930, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3959, ptr %29, !DIExpression(), !3939)
  %30 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !3958
  store float 0.000000e+00, ptr %30, align 8, !dbg !3956, !DIAssignID !3960
    #dbg_assign(float 0.000000e+00, !3930, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3960, ptr %30, !DIExpression(), !3939)
  %31 = getelementptr inbounds nuw i8, ptr %11, i64 12, !dbg !3958
  store float 0.000000e+00, ptr %31, align 4, !dbg !3956, !DIAssignID !3961
    #dbg_assign(float 0.000000e+00, !3930, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3961, ptr %31, !DIExpression(), !3939)
  %32 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !3962
  store i32 192, ptr %32, align 16, !dbg !3963, !DIAssignID !3964
    #dbg_assign(i32 192, !3930, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3964, ptr %32, !DIExpression(), !3939)
  %33 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !3965
  store i32 192, ptr %33, align 4, !dbg !3963, !DIAssignID !3966
    #dbg_assign(i32 192, !3930, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3966, ptr %33, !DIExpression(), !3939)
  %34 = getelementptr inbounds nuw i8, ptr %11, i64 24, !dbg !3965
  store i32 192, ptr %34, align 8, !dbg !3963, !DIAssignID !3967
    #dbg_assign(i32 192, !3930, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3967, ptr %34, !DIExpression(), !3939)
  %35 = getelementptr inbounds nuw i8, ptr %11, i64 28, !dbg !3965
  store i32 112, ptr %35, align 4, !dbg !3963, !DIAssignID !3968
    #dbg_assign(i32 112, !3930, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3968, ptr %35, !DIExpression(), !3939)
  %36 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !3962
  store float %9, ptr %36, align 16, !dbg !3969, !DIAssignID !3970
    #dbg_assign(float %9, !3930, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3970, ptr %36, !DIExpression(), !3939)
  %37 = getelementptr inbounds nuw i8, ptr %11, i64 36, !dbg !3962
  %38 = fmul float %8, 1.000000e+02, !dbg !3971
  store float %38, ptr %37, align 4, !dbg !3969, !DIAssignID !3972
    #dbg_assign(float %38, !3930, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3972, ptr %37, !DIExpression(), !3939)
  %39 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !3962
  store float %7, ptr %39, align 8, !dbg !3969, !DIAssignID !3973
    #dbg_assign(float %7, !3930, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3973, ptr %39, !DIExpression(), !3939)
  %40 = getelementptr inbounds nuw i8, ptr %11, i64 44, !dbg !3962
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !3974
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !3974
  %43 = fmul float %8, %42, !dbg !3975
  store float %43, ptr %40, align 4, !dbg !3969, !DIAssignID !3976
    #dbg_assign(float %43, !3930, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3976, ptr %40, !DIExpression(), !3939)
  %44 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !3962
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 20, !dbg !3977
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !3977
  %47 = fmul float %8, %46, !dbg !3978
  store float %47, ptr %44, align 16, !dbg !3969, !DIAssignID !3979
    #dbg_assign(float %47, !3930, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3979, ptr %44, !DIExpression(), !3939)
  %48 = getelementptr inbounds nuw i8, ptr %11, i64 52, !dbg !3962
  store i32 1, ptr %48, align 4, !dbg !3969, !DIAssignID !3980
    #dbg_assign(i32 1, !3930, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !3980, ptr %48, !DIExpression(), !3939)
  %49 = getelementptr inbounds nuw i8, ptr %11, i64 56, !dbg !3962
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 3, !dbg !3981
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !3982
  %52 = zext i8 %51 to i32, !dbg !3983
  store i32 %52, ptr %49, align 8, !dbg !3969, !DIAssignID !3984
    #dbg_assign(i32 %52, !3930, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !3984, ptr %49, !DIExpression(), !3939)
  %53 = getelementptr inbounds nuw i8, ptr %11, i64 60, !dbg !3962
  store i32 %4, ptr %53, align 4, !dbg !3969, !DIAssignID !3985
    #dbg_assign(i32 %4, !3930, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !3985, ptr %53, !DIExpression(), !3939)
  %54 = getelementptr inbounds nuw i8, ptr %11, i64 64, !dbg !3962
  store i32 1, ptr %54, align 16, !dbg !3969, !DIAssignID !3986
    #dbg_assign(i32 1, !3930, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !3986, ptr %54, !DIExpression(), !3939)
  %55 = getelementptr inbounds nuw i8, ptr %11, i64 68, !dbg !3962
  store i32 0, ptr %55, align 4, !dbg !3969, !DIAssignID !3987
    #dbg_assign(i32 0, !3930, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !3987, ptr %55, !DIExpression(), !3939)
  %56 = getelementptr inbounds nuw i8, ptr %11, i64 72, !dbg !3962
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 5, !dbg !3988
  %58 = load i8, ptr addrspace(271) %57, align 1, !dbg !3989
  %59 = zext i8 %58 to i32, !dbg !3990
  store i32 %59, ptr %56, align 8, !dbg !3969, !DIAssignID !3991
    #dbg_assign(i32 %59, !3930, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !3991, ptr %56, !DIExpression(), !3939)
  %60 = getelementptr inbounds nuw i8, ptr %11, i64 76, !dbg !3962
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 6, !dbg !3992
  %62 = load i8, ptr addrspace(271) %61, align 2, !dbg !3993
  %63 = zext i8 %62 to i32, !dbg !3994
  store i32 %63, ptr %60, align 4, !dbg !3969, !DIAssignID !3995
    #dbg_assign(i32 %63, !3930, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !3995, ptr %60, !DIExpression(), !3939)
  %64 = getelementptr inbounds nuw i8, ptr %11, i64 80, !dbg !3962
  store i32 0, ptr %64, align 16, !dbg !3969, !DIAssignID !3996
    #dbg_assign(i32 0, !3930, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !3996, ptr %64, !DIExpression(), !3939)
  %65 = getelementptr inbounds nuw i8, ptr %11, i64 84, !dbg !3962
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %65, i8 0, i64 12, i1 false), !dbg !3962, !DIAssignID !3997
    #dbg_assign(i8 0, !3930, !DIExpression(DW_OP_LLVM_fragment, 672, 96), !3997, ptr %65, !DIExpression(), !3939)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !3998
  %67 = load i8, ptr addrspace(271) %66, align 4, !dbg !3998
  %68 = icmp eq i8 %67, 2, !dbg !4000
  br i1 %68, label %69, label %70, !dbg !4001

69:                                               ; preds = %28
  store i32 1, ptr %64, align 16, !dbg !4002, !DIAssignID !4004
    #dbg_assign(i32 1, !3930, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !4004, ptr %64, !DIExpression(), !3939)
  br label %70, !dbg !4005

70:                                               ; preds = %69, %28
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef %6) #12, !dbg !4006
  %71 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %21, !dbg !4007
  %72 = addrspacecast ptr %71 to ptr addrspace(271), !dbg !4008
    #dbg_value(ptr addrspace(271) %72, !3929, !DIExpression(), !3942)
  %73 = call ptr @EftRay_Create(ptr noundef nonnull %11) #12, !dbg !4009
  %74 = addrspacecast ptr %73 to ptr addrspace(271), !dbg !4010
  store ptr addrspace(271) %74, ptr addrspace(271) %72, align 4, !dbg !4011
  call void @EftRay_SetType(ptr noundef %73, i32 noundef %3) #12, !dbg !4012
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !4013
  br label %121

75:                                               ; preds = %10
  %76 = and i32 %2, 1, !dbg !4014
  %77 = icmp eq i32 %76, 0, !dbg !4015
  br i1 %77, label %137, label %78, !dbg !4016

78:                                               ; preds = %75
  store float 0.000000e+00, ptr %12, align 16, !dbg !4017, !DIAssignID !4018
    #dbg_assign(float 0.000000e+00, !3934, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4018, ptr %12, !DIExpression(), !3941)
  %79 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !4019
  store float 0.000000e+00, ptr %79, align 4, !dbg !4017, !DIAssignID !4020
    #dbg_assign(float 0.000000e+00, !3934, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4020, ptr %79, !DIExpression(), !3941)
  %80 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !4019
  store float 0.000000e+00, ptr %80, align 8, !dbg !4017, !DIAssignID !4021
    #dbg_assign(float 0.000000e+00, !3934, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4021, ptr %80, !DIExpression(), !3941)
  %81 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !4019
  store float 1.000000e+00, ptr %81, align 4, !dbg !4017, !DIAssignID !4022
    #dbg_assign(float 1.000000e+00, !3934, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4022, ptr %81, !DIExpression(), !3941)
  %82 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !4023
  store i32 128, ptr %82, align 16, !dbg !4024, !DIAssignID !4025
    #dbg_assign(i32 128, !3934, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4025, ptr %82, !DIExpression(), !3941)
  %83 = getelementptr inbounds nuw i8, ptr %12, i64 20, !dbg !4026
  store i32 128, ptr %83, align 4, !dbg !4024, !DIAssignID !4027
    #dbg_assign(i32 128, !3934, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4027, ptr %83, !DIExpression(), !3941)
  %84 = getelementptr inbounds nuw i8, ptr %12, i64 24, !dbg !4026
  store i32 128, ptr %84, align 8, !dbg !4024, !DIAssignID !4028
    #dbg_assign(i32 128, !3934, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4028, ptr %84, !DIExpression(), !3941)
  %85 = getelementptr inbounds nuw i8, ptr %12, i64 28, !dbg !4026
  store i32 128, ptr %85, align 4, !dbg !4024, !DIAssignID !4029
    #dbg_assign(i32 128, !3934, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4029, ptr %85, !DIExpression(), !3941)
  %86 = getelementptr inbounds nuw i8, ptr %12, i64 32, !dbg !4023
  store float %9, ptr %86, align 16, !dbg !4030, !DIAssignID !4031
    #dbg_assign(float %9, !3934, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4031, ptr %86, !DIExpression(), !3941)
  %87 = getelementptr inbounds nuw i8, ptr %12, i64 36, !dbg !4023
  %88 = fmul float %8, 8.000000e+02, !dbg !4032
  store float %88, ptr %87, align 4, !dbg !4030, !DIAssignID !4033
    #dbg_assign(float %88, !3934, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4033, ptr %87, !DIExpression(), !3941)
  %89 = getelementptr inbounds nuw i8, ptr %12, i64 40, !dbg !4023
  store float 2.000000e+00, ptr %89, align 8, !dbg !4030, !DIAssignID !4034
    #dbg_assign(float 2.000000e+00, !3934, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4034, ptr %89, !DIExpression(), !3941)
  %90 = getelementptr inbounds nuw i8, ptr %12, i64 44, !dbg !4023
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !4035
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !4035
  %93 = fmul float %8, %92, !dbg !4036
  store float %93, ptr %90, align 4, !dbg !4030, !DIAssignID !4037
    #dbg_assign(float %93, !3934, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4037, ptr %90, !DIExpression(), !3941)
  %94 = getelementptr inbounds nuw i8, ptr %12, i64 48, !dbg !4023
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 20, !dbg !4038
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !4038
  %97 = fmul float %8, %96, !dbg !4039
  store float %97, ptr %94, align 16, !dbg !4030, !DIAssignID !4040
    #dbg_assign(float %97, !3934, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !4040, ptr %94, !DIExpression(), !3941)
  %98 = getelementptr inbounds nuw i8, ptr %12, i64 52, !dbg !4023
  store i32 3, ptr %98, align 4, !dbg !4030, !DIAssignID !4041
    #dbg_assign(i32 3, !3934, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !4041, ptr %98, !DIExpression(), !3941)
  %99 = getelementptr inbounds nuw i8, ptr %12, i64 56, !dbg !4023
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 3, !dbg !4042
  %101 = load i8, ptr addrspace(271) %100, align 1, !dbg !4043
  %102 = zext i8 %101 to i32, !dbg !4044
  store i32 %102, ptr %99, align 8, !dbg !4030, !DIAssignID !4045
    #dbg_assign(i32 %102, !3934, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !4045, ptr %99, !DIExpression(), !3941)
  %103 = getelementptr inbounds nuw i8, ptr %12, i64 60, !dbg !4023
  store i32 %4, ptr %103, align 4, !dbg !4030, !DIAssignID !4046
    #dbg_assign(i32 %4, !3934, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !4046, ptr %103, !DIExpression(), !3941)
  %104 = getelementptr inbounds nuw i8, ptr %12, i64 64, !dbg !4023
  store i32 1, ptr %104, align 16, !dbg !4030, !DIAssignID !4047
    #dbg_assign(i32 1, !3934, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !4047, ptr %104, !DIExpression(), !3941)
  %105 = getelementptr inbounds nuw i8, ptr %12, i64 68, !dbg !4023
  store i32 1, ptr %105, align 4, !dbg !4030, !DIAssignID !4048
    #dbg_assign(i32 1, !3934, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !4048, ptr %105, !DIExpression(), !3941)
  %106 = getelementptr inbounds nuw i8, ptr %12, i64 72, !dbg !4023
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 5, !dbg !4049
  %108 = load i8, ptr addrspace(271) %107, align 1, !dbg !4050
  %109 = zext i8 %108 to i32, !dbg !4051
  store i32 %109, ptr %106, align 8, !dbg !4030, !DIAssignID !4052
    #dbg_assign(i32 %109, !3934, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !4052, ptr %106, !DIExpression(), !3941)
  %110 = getelementptr inbounds nuw i8, ptr %12, i64 76, !dbg !4023
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 6, !dbg !4053
  %112 = load i8, ptr addrspace(271) %111, align 2, !dbg !4054
  %113 = zext i8 %112 to i32, !dbg !4055
  store i32 %113, ptr %110, align 4, !dbg !4030, !DIAssignID !4056
    #dbg_assign(i32 %113, !3934, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !4056, ptr %110, !DIExpression(), !3941)
  %114 = getelementptr inbounds nuw i8, ptr %12, i64 80, !dbg !4023
  store i32 1, ptr %114, align 16, !dbg !4030, !DIAssignID !4057
    #dbg_assign(i32 1, !3934, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !4057, ptr %114, !DIExpression(), !3941)
  %115 = getelementptr inbounds nuw i8, ptr %12, i64 84, !dbg !4023
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %115, i8 0, i64 12, i1 false), !dbg !4023, !DIAssignID !4058
    #dbg_assign(i8 0, !3934, !DIExpression(DW_OP_LLVM_fragment, 672, 96), !4058, ptr %115, !DIExpression(), !3941)
  %116 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !4059
  call void @Vec4_Copy(ptr noundef nonnull %12, ptr noundef %6) #12, !dbg !4060
  %117 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %21, !dbg !4061
  %118 = addrspacecast ptr %117 to ptr addrspace(271), !dbg !4062
    #dbg_value(ptr addrspace(271) %118, !3929, !DIExpression(), !3942)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !4063
  %p32fix.4 = addrspacecast ptr addrspace(271) %116 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %13, ptr noundef align 16 dereferenceable(96) %p32fix.4, i64 96, i1 false), !dbg !4064
  %119 = call ptr @EftRay_CreateByValue(ptr dead_on_return noundef nonnull %13) #12, !dbg !4065
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !4063
  %120 = addrspacecast ptr %119 to ptr addrspace(271), !dbg !4066
  store ptr addrspace(271) %120, ptr addrspace(271) %118, align 4, !dbg !4067
  call void @EftRay_SetType(ptr noundef %119, i32 noundef %3) #12, !dbg !4068
  br label %121, !dbg !4068

121:                                              ; preds = %70, %78
  %122 = phi ptr addrspace(271) [ %72, %70 ], [ %118, %78 ], !dbg !4069
    #dbg_value(ptr addrspace(271) %122, !3929, !DIExpression(), !3942)
    #dbg_label(!3937, !4070)
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !4071
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !4071
    #dbg_value(ptr %124, !3886, !DIExpression(), !4072)
    #dbg_value(i32 %4, !3887, !DIExpression(), !4072)
    #dbg_value(i32 %3, !3888, !DIExpression(), !4072)
  %125 = icmp eq ptr %124, null, !dbg !4074
  br i1 %125, label %137, label %126, !dbg !4075

126:                                              ; preds = %121
  switch i32 %3, label %127 [
    i32 5, label %137
    i32 2, label %137
  ], !dbg !4076

127:                                              ; preds = %126
  %128 = icmp eq i32 %4, 0, !dbg !4077
  br i1 %128, label %135, label %129, !dbg !4078

129:                                              ; preds = %127
  %130 = add i32 %4, -2, !dbg !4079
  %131 = icmp ult i32 %130, 14, !dbg !4080
  %132 = shl nuw nsw i32 %4, 20, !dbg !4081
  %133 = add nsw i32 %132, -1048576, !dbg !4081
  %134 = select i1 %131, i32 %133, i32 4096, !dbg !4081
  br label %135, !dbg !4082

135:                                              ; preds = %129, %127
  %136 = phi i32 [ %134, %129 ], [ 2048, %127 ], !dbg !4083
    #dbg_value(i32 %136, !3889, !DIExpression(), !4072)
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %124, i32 noundef %136) #12, !dbg !4084
    #dbg_value(i32 0, !3889, !DIExpression(), !4072)
  br label %137, !dbg !4085

137:                                              ; preds = %135, %126, %126, %121, %75, %25
  %138 = and i32 %2, 18, !dbg !4086
  %139 = icmp eq i32 %138, 0, !dbg !4088
  br i1 %139, label %145, label %140, !dbg !4089

140:                                              ; preds = %137
  %141 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %21, !dbg !4090
  %142 = load ptr addrspace(271), ptr %141, align 4, !dbg !4090
  %143 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !4092
  %144 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4093
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !4094
  %p32fix.5 = addrspacecast ptr addrspace(271) %144 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %14, ptr noundef align 4 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !4094
  call void @EftRay_SetPos(ptr noundef %143, ptr dead_on_return noundef nonnull %14) #12, !dbg !4094
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !4094
  br label %145, !dbg !4095

145:                                              ; preds = %140, %137
  %146 = and i32 %2, 2, !dbg !4096
  %147 = icmp eq i32 %146, 0, !dbg !4098
  br i1 %147, label %152, label %148, !dbg !4099

148:                                              ; preds = %145
  %149 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %21, !dbg !4100
  %150 = load ptr addrspace(271), ptr %149, align 4, !dbg !4100
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !4102
  call void @EftRay_Kill(ptr noundef %151) #12, !dbg !4103
  store ptr addrspace(271) null, ptr %149, align 4, !dbg !4104
  br label %152, !dbg !4105

152:                                              ; preds = %145, %148, %10
  ret void, !dbg !4106
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #10

; Function Attrs: noimplicitfloat
declare !dbg !4107 dso_local ptr @EftRay_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4111 dso_local void @EftRay_SetType(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4112 dso_local ptr @EftRay_CreateByValue(ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !4115 dso_local void @EftRay_SetPos(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4118 dso_local void @EftRay_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType2(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6, ptr noundef %7, float noundef %8, float noundef %9, float noundef %10) local_unnamed_addr #0 !dbg !4119 {
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !4155
    #dbg_assign(i1 poison, !4137, !DIExpression(), !4155, ptr %12, !DIExpression(), !4156)
  %13 = alloca %struct.EftEmitArg2, align 4, !DIAssignID !4157
    #dbg_assign(i1 poison, !4144, !DIExpression(), !4157, ptr %13, !DIExpression(), !4158)
    #dbg_value(ptr %0, !4123, !DIExpression(), !4156)
    #dbg_value(ptr %1, !4124, !DIExpression(), !4156)
    #dbg_value(i32 %2, !4125, !DIExpression(), !4156)
    #dbg_value(i32 %3, !4126, !DIExpression(), !4156)
    #dbg_value(i32 %4, !4127, !DIExpression(), !4156)
    #dbg_value(i32 %5, !4128, !DIExpression(), !4156)
    #dbg_value(ptr %6, !4129, !DIExpression(), !4156)
    #dbg_value(ptr %7, !4130, !DIExpression(), !4156)
    #dbg_value(float %8, !4131, !DIExpression(), !4156)
    #dbg_value(float %9, !4132, !DIExpression(), !4156)
    #dbg_value(float %10, !4133, !DIExpression(), !4156)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !4159
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !4160
    #dbg_value(ptr addrspace(271) %15, !4134, !DIExpression(), !4156)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !4161
  %17 = load i8, ptr addrspace(271) %16, align 4, !dbg !4161
  %18 = zext i8 %17 to i32, !dbg !4162
  %19 = add nsw i32 %5, %18, !dbg !4163
    #dbg_value(i32 %19, !4135, !DIExpression(), !4156)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4164
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !4164
  %22 = sext i32 %19 to i64, !dbg !4165
  %23 = getelementptr inbounds %struct.EftSetDef, ptr addrspace(271) %21, i32 %19, !dbg !4166
    #dbg_value(ptr addrspace(271) %23, !4136, !DIExpression(), !4156)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !4167
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !4168
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !4168
  %26 = fmul float %9, %25, !dbg !4169
  call void @Vec3_ScaleAdd(ptr noundef nonnull %12, ptr noundef %7, ptr noundef %6, float noundef %26) #12, !dbg !4170
  %27 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !4171
  store float 1.000000e+00, ptr %27, align 4, !dbg !4172, !DIAssignID !4173
    #dbg_assign(float 1.000000e+00, !4137, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4173, ptr %27, !DIExpression(), !4156)
  %28 = and i32 %2, 1, !dbg !4174
  %29 = icmp eq i32 %28, 0, !dbg !4175
  br i1 %29, label %102, label %30, !dbg !4176

30:                                               ; preds = %11
  %31 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %22, !dbg !4177
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !4177
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !4178
  br i1 %33, label %34, label %102, !dbg !4179

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 776, !dbg !4180
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !4180
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !4181
  %38 = load i8, ptr addrspace(271) %37, align 4, !dbg !4181
  %39 = zext i8 %38 to i32, !dbg !4182
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1, !dbg !4183
  %41 = load i8, ptr addrspace(271) %40, align 1, !dbg !4183
  %42 = zext i8 %41 to i32, !dbg !4184
  %43 = add nuw nsw i32 %42, %39, !dbg !4185
  %44 = mul nuw nsw i32 %43, 72, !dbg !4186
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 %44, !dbg !4187
    #dbg_value(ptr addrspace(271) %45, !4138, !DIExpression(), !4158)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 444, !dbg !4188
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 9, !dbg !4189
  %48 = load i8, ptr addrspace(271) %47, align 1, !dbg !4189
  %49 = zext i8 %48 to i32, !dbg !4190
  %50 = add nsw i32 %5, %49, !dbg !4191
  %51 = sext i32 %50 to i64, !dbg !4192
  %52 = getelementptr inbounds %struct.EftSetPair, ptr %46, i64 %51, !dbg !4192
  %53 = load ptr addrspace(271), ptr %52, align 4, !dbg !4193
    #dbg_value(ptr addrspace(271) %53, !4143, !DIExpression(), !4158)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !4194
  %54 = trunc i32 %4 to i8, !dbg !4195
  store i8 %54, ptr %13, align 4, !dbg !4196, !DIAssignID !4197
    #dbg_assign(i8 %54, !4144, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !4197, ptr %13, !DIExpression(), !4158)
  %55 = getelementptr inbounds nuw i8, ptr %13, i64 1, !dbg !4198
  %56 = trunc i32 %3 to i8, !dbg !4199
  store i8 %56, ptr %55, align 1, !dbg !4196, !DIAssignID !4200
    #dbg_assign(i8 %56, !4144, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !4200, ptr %55, !DIExpression(), !4158)
  %57 = getelementptr inbounds nuw i8, ptr %13, i64 2, !dbg !4198
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2, !dbg !4201
  %59 = load i8, ptr addrspace(271) %58, align 2, !dbg !4202
  store i8 %59, ptr %57, align 2, !dbg !4196, !DIAssignID !4203
    #dbg_assign(i8 %59, !4144, !DIExpression(DW_OP_LLVM_fragment, 16, 8), !4203, ptr %57, !DIExpression(), !4158)
  %60 = getelementptr inbounds nuw i8, ptr %13, i64 3, !dbg !4198
  store i8 0, ptr %60, align 1, !dbg !4196, !DIAssignID !4204
    #dbg_assign(i8 0, !4144, !DIExpression(DW_OP_LLVM_fragment, 24, 8), !4204, ptr %60, !DIExpression(), !4158)
  %61 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !4198
  store ptr addrspace(271) %53, ptr %61, align 4, !dbg !4196, !DIAssignID !4205
    #dbg_assign(ptr addrspace(271) %53, !4144, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4205, ptr %61, !DIExpression(), !4158)
  %62 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !4198
  store ptr addrspace(271) %45, ptr %62, align 4, !dbg !4196, !DIAssignID !4206
    #dbg_assign(ptr addrspace(271) %45, !4144, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4206, ptr %62, !DIExpression(), !4158)
  %63 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !4198
  store float %10, ptr %63, align 4, !dbg !4196, !DIAssignID !4207
    #dbg_assign(float %10, !4144, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4207, ptr %63, !DIExpression(), !4158)
  %64 = call ptr @EftRays_Create(ptr noundef nonnull %13) #12, !dbg !4208
  %65 = addrspacecast ptr %64 to ptr addrspace(271), !dbg !4209
  store ptr addrspace(271) %65, ptr %31, align 4, !dbg !4210
  call void @EftRays_SetSize(ptr noundef %64, float noundef %8) #12, !dbg !4211
  %66 = load i8, ptr addrspace(271) %23, align 4, !dbg !4212
  %67 = and i8 %66, 64, !dbg !4214
  %68 = icmp eq i8 %67, 0, !dbg !4215
  %69 = load ptr addrspace(271), ptr %31, align 4, !dbg !4216
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !4216
  %71 = select i1 %68, ptr %12, ptr %6
  call void @EftRays_SetPos(ptr noundef %70, ptr noundef %71) #12, !dbg !4216
  %72 = load ptr addrspace(271), ptr %31, align 4, !dbg !4217
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !4218
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 5, !dbg !4219
  %75 = load i8, ptr addrspace(271) %74, align 1, !dbg !4219
  %76 = uitofp i8 %75 to float, !dbg !4220
  call void @EftRays_SetDelay(ptr noundef %73, float noundef %76) #12, !dbg !4221
  %77 = load ptr addrspace(271), ptr %31, align 4, !dbg !4222
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !4223
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 6, !dbg !4224
  %80 = load i8, ptr addrspace(271) %79, align 2, !dbg !4224
  %81 = uitofp i8 %80 to float, !dbg !4225
  call void @EftRays_SetHold(ptr noundef %78, float noundef %81) #12, !dbg !4226
  %82 = load ptr addrspace(271), ptr %31, align 4, !dbg !4227
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !4228
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 7, !dbg !4229
  %85 = load i8, ptr addrspace(271) %84, align 1, !dbg !4229
  %86 = uitofp i8 %85 to float, !dbg !4230
  call void @EftRays_SetFade(ptr noundef %83, float noundef %86) #12, !dbg !4231
  %87 = load ptr addrspace(271), ptr %31, align 4, !dbg !4232
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !4233
    #dbg_value(ptr %88, !3886, !DIExpression(), !4234)
    #dbg_value(i32 %4, !3887, !DIExpression(), !4234)
    #dbg_value(i32 %3, !3888, !DIExpression(), !4234)
  %89 = icmp eq ptr %88, null, !dbg !4236
  br i1 %89, label %101, label %90, !dbg !4237

90:                                               ; preds = %34
  switch i32 %3, label %91 [
    i32 5, label %101
    i32 2, label %101
  ], !dbg !4238

91:                                               ; preds = %90
  %92 = icmp eq i32 %4, 0, !dbg !4239
  br i1 %92, label %99, label %93, !dbg !4240

93:                                               ; preds = %91
  %94 = add i32 %4, -2, !dbg !4241
  %95 = icmp ult i32 %94, 14, !dbg !4242
  %96 = shl nuw nsw i32 %4, 20, !dbg !4243
  %97 = add nsw i32 %96, -1048576, !dbg !4243
  %98 = select i1 %95, i32 %97, i32 4096, !dbg !4243
  br label %99, !dbg !4244

99:                                               ; preds = %93, %91
  %100 = phi i32 [ %98, %93 ], [ 2048, %91 ], !dbg !4245
    #dbg_value(i32 %100, !3889, !DIExpression(), !4234)
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %88, i32 noundef %100) #12, !dbg !4246
    #dbg_value(i32 0, !3889, !DIExpression(), !4234)
  br label %101, !dbg !4247

101:                                              ; preds = %34, %90, %90, %99
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !4248
  br label %102, !dbg !4249

102:                                              ; preds = %30, %101, %11
  %103 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %22, !dbg !4250
  %104 = load ptr addrspace(271), ptr %103, align 4, !dbg !4250
  %105 = icmp eq ptr addrspace(271) %104, null, !dbg !4252
  br i1 %105, label %129, label %106, !dbg !4253

106:                                              ; preds = %102
  %107 = and i32 %2, 18, !dbg !4254
  %108 = icmp eq i32 %107, 0, !dbg !4257
  br i1 %108, label %111, label %109, !dbg !4258

109:                                              ; preds = %106
  %110 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !4259
  call void @EftRays_SetPos(ptr noundef %110, ptr noundef nonnull %12) #12, !dbg !4261
  br label %111, !dbg !4262

111:                                              ; preds = %109, %106
  %112 = and i32 %2, 64, !dbg !4263
  %113 = icmp eq i32 %112, 0, !dbg !4265
  br i1 %113, label %117, label %114, !dbg !4266

114:                                              ; preds = %111
  %115 = load ptr addrspace(271), ptr %103, align 4, !dbg !4267
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !4269
  call void @EftRays_SetSize(ptr noundef %116, float noundef %8) #12, !dbg !4270
  br label %117, !dbg !4271

117:                                              ; preds = %114, %111
  %118 = and i32 %2, 8, !dbg !4272
  %119 = icmp eq i32 %118, 0, !dbg !4274
  br i1 %119, label %123, label %120, !dbg !4275

120:                                              ; preds = %117
  %121 = load ptr addrspace(271), ptr %103, align 4, !dbg !4276
  %122 = addrspacecast ptr addrspace(271) %121 to ptr, !dbg !4278
  call void @EftRays_Kill(ptr noundef %122) #12, !dbg !4279
  br label %129, !dbg !4280

123:                                              ; preds = %117
  %124 = and i32 %2, 2, !dbg !4281
  %125 = icmp eq i32 %124, 0, !dbg !4283
  br i1 %125, label %129, label %126, !dbg !4284

126:                                              ; preds = %123
  %127 = load ptr addrspace(271), ptr %103, align 4, !dbg !4285
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !4287
  call void @EftRays_Stop(ptr noundef %128) #12, !dbg !4288
  br label %129, !dbg !4289

129:                                              ; preds = %120, %126, %123, %102
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !4290
  ret void, !dbg !4291
}

; Function Attrs: noimplicitfloat
declare !dbg !4292 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4295 dso_local ptr @EftRays_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4299 dso_local void @EftRays_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4302 dso_local void @EftRays_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4305 dso_local void @EftRays_SetDelay(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4306 dso_local void @EftRays_SetHold(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4307 dso_local void @EftRays_SetFade(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4308 dso_local void @EftRays_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4309 dso_local void @EftRays_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType16(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6, ptr noundef %7, float noundef %8, float noundef %9, float noundef %10) local_unnamed_addr #0 !dbg !4310 {
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !4337
    #dbg_assign(i1 poison, !4326, !DIExpression(), !4337, ptr %12, !DIExpression(), !4338)
  %13 = alloca %struct.EftEmitArgA, align 16, !DIAssignID !4339
    #dbg_assign(i1 poison, !4335, !DIExpression(), !4339, ptr %13, !DIExpression(), !4340)
    #dbg_value(ptr %0, !4312, !DIExpression(), !4338)
    #dbg_value(ptr %1, !4313, !DIExpression(), !4338)
    #dbg_value(i32 %2, !4314, !DIExpression(), !4338)
    #dbg_value(i32 %3, !4315, !DIExpression(), !4338)
    #dbg_value(i32 %4, !4316, !DIExpression(), !4338)
    #dbg_value(i32 %5, !4317, !DIExpression(), !4338)
    #dbg_value(ptr %6, !4318, !DIExpression(), !4338)
    #dbg_value(ptr %7, !4319, !DIExpression(), !4338)
    #dbg_value(float %8, !4320, !DIExpression(), !4338)
    #dbg_value(float %9, !4321, !DIExpression(), !4338)
    #dbg_value(float %10, !4322, !DIExpression(), !4338)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4341
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !4342
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !4343
    #dbg_value(ptr addrspace(271) %16, !4323, !DIExpression(), !4338)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !4344
  %18 = load i8, ptr addrspace(271) %17, align 4, !dbg !4344
  %19 = zext i8 %18 to i32, !dbg !4345
  %20 = add nsw i32 %5, %19, !dbg !4346
    #dbg_value(i32 %20, !4324, !DIExpression(), !4338)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4347
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !4347
  %23 = sext i32 %20 to i64, !dbg !4348
  %24 = getelementptr inbounds %struct.EftSetDef, ptr addrspace(271) %22, i32 %20, !dbg !4349
    #dbg_value(ptr addrspace(271) %24, !4325, !DIExpression(), !4338)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !4350
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !4351
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !4351
  %27 = fmul float %9, %26, !dbg !4352
  call void @Vec3_ScaleAdd(ptr noundef nonnull %12, ptr noundef %7, ptr noundef %6, float noundef %27) #12, !dbg !4353
  %28 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !4354
  store float 1.000000e+00, ptr %28, align 4, !dbg !4355, !DIAssignID !4356
    #dbg_assign(float 1.000000e+00, !4326, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4356, ptr %28, !DIExpression(), !4338)
  %29 = and i32 %2, 1, !dbg !4357
  %30 = icmp eq i32 %29, 0, !dbg !4358
  br i1 %30, label %117, label %31, !dbg !4359

31:                                               ; preds = %11
  %32 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %23, !dbg !4360
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !4360
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !4361
  br i1 %34, label %35, label %117, !dbg !4362

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 768, !dbg !4363
  %37 = load ptr addrspace(271), ptr %36, align 4, !dbg !4364
    #dbg_value(ptr addrspace(271) %37, !4327, !DIExpression(), !4365)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !4366
  %39 = load i8, ptr addrspace(271) %38, align 4, !dbg !4366
  %40 = zext i8 %39 to i32, !dbg !4367
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1, !dbg !4368
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !4368
  %43 = zext i8 %42 to i32, !dbg !4369
  %44 = add nuw nsw i32 %43, %40, !dbg !4370
    #dbg_value(i32 %44, !4332, !DIExpression(), !4365)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 9, !dbg !4371
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !4371
  %47 = zext i8 %46 to i32, !dbg !4372
  %48 = add i32 %5, 54, !dbg !4373
  %49 = add i32 %48, %47, !dbg !4374
  %50 = sext i32 %49 to i64, !dbg !4375
  %51 = getelementptr inbounds %struct.EftSetPair, ptr %14, i64 %50, !dbg !4375
  %52 = load ptr addrspace(271), ptr %51, align 4, !dbg !4376
    #dbg_value(ptr addrspace(271) %52, !4333, !DIExpression(), !4365)
  %53 = mul nuw nsw i32 %44, 264, !dbg !4377
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 %53, !dbg !4378
    #dbg_value(ptr addrspace(271) %54, !4327, !DIExpression(), !4365)
  %55 = getelementptr inbounds nuw i8, ptr %51, i64 4, !dbg !4379
  %56 = load ptr addrspace(271), ptr %55, align 4, !dbg !4380
    #dbg_value(ptr addrspace(271) %56, !4334, !DIExpression(), !4365)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !4381
  store float 0.000000e+00, ptr %13, align 16, !dbg !4382, !DIAssignID !4383
    #dbg_assign(float 0.000000e+00, !4335, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4383, ptr %13, !DIExpression(), !4340)
  %57 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !4384
  store float 0.000000e+00, ptr %57, align 4, !dbg !4382, !DIAssignID !4385
    #dbg_assign(float 0.000000e+00, !4335, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4385, ptr %57, !DIExpression(), !4340)
  %58 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !4384
  store float 0.000000e+00, ptr %58, align 8, !dbg !4382, !DIAssignID !4386
    #dbg_assign(float 0.000000e+00, !4335, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4386, ptr %58, !DIExpression(), !4340)
  %59 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !4384
  store float 0.000000e+00, ptr %59, align 4, !dbg !4382, !DIAssignID !4387
    #dbg_assign(float 0.000000e+00, !4335, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4387, ptr %59, !DIExpression(), !4340)
  %60 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !4388
  store float 0.000000e+00, ptr %60, align 16, !dbg !4389, !DIAssignID !4390
    #dbg_assign(float 0.000000e+00, !4335, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4390, ptr %60, !DIExpression(), !4340)
  %61 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !4391
  store float 0.000000e+00, ptr %61, align 4, !dbg !4389, !DIAssignID !4392
    #dbg_assign(float 0.000000e+00, !4335, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4392, ptr %61, !DIExpression(), !4340)
  %62 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !4391
  store float 0.000000e+00, ptr %62, align 8, !dbg !4389, !DIAssignID !4393
    #dbg_assign(float 0.000000e+00, !4335, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4393, ptr %62, !DIExpression(), !4340)
  %63 = getelementptr inbounds nuw i8, ptr %13, i64 28, !dbg !4391
  store float 0.000000e+00, ptr %63, align 4, !dbg !4389, !DIAssignID !4394
    #dbg_assign(float 0.000000e+00, !4335, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4394, ptr %63, !DIExpression(), !4340)
  %64 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !4388
  store i32 %4, ptr %64, align 16, !dbg !4395, !DIAssignID !4396
    #dbg_assign(i32 %4, !4335, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4396, ptr %64, !DIExpression(), !4340)
  %65 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !4388
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 2, !dbg !4397
  %67 = load i8, ptr addrspace(271) %66, align 2, !dbg !4398
  %68 = zext i8 %67 to i32, !dbg !4399
  store i32 %68, ptr %65, align 4, !dbg !4395, !DIAssignID !4400
    #dbg_assign(i32 %68, !4335, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4400, ptr %65, !DIExpression(), !4340)
  %69 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !4388
  store float %10, ptr %69, align 8, !dbg !4395, !DIAssignID !4401
    #dbg_assign(float %10, !4335, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4401, ptr %69, !DIExpression(), !4340)
  %70 = getelementptr inbounds nuw i8, ptr %13, i64 44, !dbg !4388
  store float %8, ptr %70, align 4, !dbg !4395, !DIAssignID !4402
    #dbg_assign(float %8, !4335, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4402, ptr %70, !DIExpression(), !4340)
  %71 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !4388
  store ptr addrspace(271) %54, ptr %71, align 16, !dbg !4395, !DIAssignID !4403
    #dbg_assign(ptr addrspace(271) %54, !4335, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !4403, ptr %71, !DIExpression(), !4340)
  %72 = getelementptr inbounds nuw i8, ptr %13, i64 52, !dbg !4388
  store ptr addrspace(271) %52, ptr %72, align 4, !dbg !4395, !DIAssignID !4404
    #dbg_assign(ptr addrspace(271) %52, !4335, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !4404, ptr %72, !DIExpression(), !4340)
  %73 = getelementptr inbounds nuw i8, ptr %13, i64 56, !dbg !4388
  store ptr addrspace(271) %56, ptr %73, align 8, !dbg !4395, !DIAssignID !4405
    #dbg_assign(ptr addrspace(271) %56, !4335, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !4405, ptr %73, !DIExpression(), !4340)
  %74 = getelementptr inbounds nuw i8, ptr %13, i64 60, !dbg !4388
  store i32 0, ptr %74, align 4, !dbg !4388, !DIAssignID !4406
    #dbg_assign(i32 0, !4335, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !4406, ptr %74, !DIExpression(), !4340)
  %75 = load i8, ptr addrspace(271) %24, align 4, !dbg !4407
  %76 = and i8 %75, 64, !dbg !4409
  %77 = icmp eq i8 %76, 0, !dbg !4410
  %78 = select i1 %77, ptr %12, ptr %6
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef %78) #12, !dbg !4411
  call void @Vec4_Copy(ptr noundef nonnull %60, ptr noundef %7) #12, !dbg !4412
  %79 = call ptr @EftBill_Create(ptr noundef nonnull %13) #12, !dbg !4413
  %80 = addrspacecast ptr %79 to ptr addrspace(271), !dbg !4414
  store ptr addrspace(271) %80, ptr %32, align 4, !dbg !4415
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 5, !dbg !4416
  %82 = load i8, ptr addrspace(271) %81, align 1, !dbg !4416
  %83 = uitofp i8 %82 to float, !dbg !4417
  %84 = call i32 @EftBill_SetDelay(ptr noundef %79, float noundef %83) #12, !dbg !4418
  %85 = load ptr addrspace(271), ptr %32, align 4, !dbg !4419
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !4420
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 6, !dbg !4421
  %88 = load i8, ptr addrspace(271) %87, align 2, !dbg !4421
  %89 = uitofp i8 %88 to float, !dbg !4422
  %90 = call i32 @EftBill_SetEndDelay(ptr noundef %86, float noundef %89) #12, !dbg !4423
  %91 = load i8, ptr addrspace(271) %24, align 4, !dbg !4424
  %92 = and i8 %91, 32, !dbg !4426
  %93 = icmp eq i8 %92, 0, !dbg !4427
  br i1 %93, label %98, label %94, !dbg !4428

94:                                               ; preds = %35
  %95 = load ptr addrspace(271), ptr %32, align 4, !dbg !4429
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !4431
  %97 = call i32 @EftBill_SetFront(ptr noundef %96) #12, !dbg !4432
  br label %98, !dbg !4433

98:                                               ; preds = %94, %35
  %99 = load ptr addrspace(271), ptr %32, align 4, !dbg !4434
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !4435
  %101 = call i32 @EftBill_SetType(ptr noundef %100, i32 noundef %3) #12, !dbg !4436
  %102 = load ptr addrspace(271), ptr %32, align 4, !dbg !4437
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !4438
    #dbg_value(ptr %103, !3886, !DIExpression(), !4439)
    #dbg_value(i32 %4, !3887, !DIExpression(), !4439)
    #dbg_value(i32 %3, !3888, !DIExpression(), !4439)
  %104 = icmp eq ptr %103, null, !dbg !4441
  br i1 %104, label %116, label %105, !dbg !4442

105:                                              ; preds = %98
  switch i32 %3, label %106 [
    i32 5, label %116
    i32 2, label %116
  ], !dbg !4443

106:                                              ; preds = %105
  %107 = icmp eq i32 %4, 0, !dbg !4444
  br i1 %107, label %114, label %108, !dbg !4445

108:                                              ; preds = %106
  %109 = add i32 %4, -2, !dbg !4446
  %110 = icmp ult i32 %109, 14, !dbg !4447
  %111 = shl nuw nsw i32 %4, 20, !dbg !4448
  %112 = add nsw i32 %111, -1048576, !dbg !4448
  %113 = select i1 %110, i32 %112, i32 4096, !dbg !4448
  br label %114, !dbg !4449

114:                                              ; preds = %108, %106
  %115 = phi i32 [ %113, %108 ], [ 2048, %106 ], !dbg !4450
    #dbg_value(i32 %115, !3889, !DIExpression(), !4439)
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %103, i32 noundef %115) #12, !dbg !4451
    #dbg_value(i32 0, !3889, !DIExpression(), !4439)
  br label %116, !dbg !4452

116:                                              ; preds = %98, %105, %105, %114
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !4453
  br label %117, !dbg !4454

117:                                              ; preds = %31, %116, %11
  %118 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %23, !dbg !4455
  %119 = load ptr addrspace(271), ptr %118, align 4, !dbg !4455
  %120 = icmp eq ptr addrspace(271) %119, null, !dbg !4457
  br i1 %120, label %163, label %121, !dbg !4458

121:                                              ; preds = %117
  %122 = and i32 %2, 16, !dbg !4459
  %123 = icmp eq i32 %122, 0, !dbg !4462
  br i1 %123, label %127, label %124, !dbg !4463

124:                                              ; preds = %121
  %125 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !4464
  %126 = call i32 @EftBill_SetPos(ptr noundef %125, ptr noundef nonnull %12) #12, !dbg !4466
  br label %127, !dbg !4467

127:                                              ; preds = %124, %121
  %128 = and i32 %2, 64, !dbg !4468
  %129 = icmp eq i32 %128, 0, !dbg !4470
  br i1 %129, label %134, label %130, !dbg !4471

130:                                              ; preds = %127
  %131 = load ptr addrspace(271), ptr %118, align 4, !dbg !4472
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !4474
  %133 = call i32 @EftBill_SetSize(ptr noundef %132, float noundef %8) #12, !dbg !4475
  br label %134, !dbg !4476

134:                                              ; preds = %130, %127
  %135 = and i32 %2, 128, !dbg !4477
  %136 = icmp eq i32 %135, 0, !dbg !4479
  br i1 %136, label %141, label %137, !dbg !4480

137:                                              ; preds = %134
  %138 = load ptr addrspace(271), ptr %118, align 4, !dbg !4481
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !4483
  %140 = call i32 @EftBill_SetDir(ptr noundef %139, ptr noundef %7) #12, !dbg !4484
  br label %141, !dbg !4485

141:                                              ; preds = %137, %134
  %142 = and i32 %2, 8, !dbg !4486
  %143 = icmp eq i32 %142, 0, !dbg !4488
  br i1 %143, label %148, label %144, !dbg !4489

144:                                              ; preds = %141
  %145 = load ptr addrspace(271), ptr %118, align 4, !dbg !4490
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !4492
  %147 = call i32 @EftBill_Kill(ptr noundef %146) #12, !dbg !4493
  store ptr addrspace(271) null, ptr %118, align 4, !dbg !4494
  br label %163, !dbg !4495

148:                                              ; preds = %141
  %149 = and i32 %2, 2, !dbg !4496
  %150 = icmp eq i32 %149, 0, !dbg !4498
  br i1 %150, label %163, label %151, !dbg !4499

151:                                              ; preds = %148
  %152 = and i32 %2, 4, !dbg !4500
  %153 = icmp eq i32 %152, 0, !dbg !4503
  %154 = load ptr addrspace(271), ptr %118, align 4, !dbg !4504
  br i1 %153, label %159, label %155, !dbg !4505

155:                                              ; preds = %151
  %156 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !4506
  %157 = call i32 @EftBill_SetEndDelay(ptr noundef %156, float noundef 0.000000e+00) #12, !dbg !4508
  %158 = load ptr addrspace(271), ptr %118, align 4, !dbg !4504
  br label %159, !dbg !4509

159:                                              ; preds = %155, %151
  %160 = phi ptr addrspace(271) [ %158, %155 ], [ %154, %151 ], !dbg !4504
  %161 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !4510
  %162 = call i32 @EftBill_Stop(ptr noundef %161) #12, !dbg !4511
  br label %163, !dbg !4512

163:                                              ; preds = %144, %159, %148, %117
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !4513
  ret void, !dbg !4514
}

; Function Attrs: noimplicitfloat
declare !dbg !4515 dso_local ptr @EftBill_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4519 dso_local i32 @EftBill_SetDelay(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4522 dso_local i32 @EftBill_SetEndDelay(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4523 dso_local i32 @EftBill_SetFront(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4524 dso_local i32 @EftBill_SetType(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4527 dso_local i32 @EftBill_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4530 dso_local i32 @EftBill_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4531 dso_local i32 @EftBill_SetDir(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4532 dso_local i32 @EftBill_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4533 dso_local i32 @EftBill_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType17(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9, float noundef %10, float noundef %11, float noundef %12) local_unnamed_addr #0 !dbg !4534 {
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !4579
    #dbg_assign(i1 poison, !4555, !DIExpression(), !4579, ptr %14, !DIExpression(), !4580)
  %15 = alloca %struct.Vec4, align 4, !DIAssignID !4581
    #dbg_assign(i1 poison, !4556, !DIExpression(), !4581, ptr %15, !DIExpression(), !4580)
  %16 = alloca %struct.EftEmitArg17, align 16, !DIAssignID !4582
    #dbg_assign(i1 poison, !4562, !DIExpression(), !4582, ptr %16, !DIExpression(), !4583)
    #dbg_value(ptr %0, !4538, !DIExpression(), !4580)
    #dbg_value(ptr %1, !4539, !DIExpression(), !4580)
    #dbg_value(i32 %2, !4540, !DIExpression(), !4580)
    #dbg_value(i32 %3, !4541, !DIExpression(), !4580)
    #dbg_value(i32 %4, !4542, !DIExpression(), !4580)
    #dbg_value(i32 %5, !4543, !DIExpression(), !4580)
    #dbg_value(i32 %6, !4544, !DIExpression(), !4580)
    #dbg_value(ptr %7, !4545, !DIExpression(), !4580)
    #dbg_value(ptr %8, !4546, !DIExpression(), !4580)
    #dbg_value(ptr %9, !4547, !DIExpression(), !4580)
    #dbg_value(float %10, !4548, !DIExpression(), !4580)
    #dbg_value(float %11, !4549, !DIExpression(), !4580)
    #dbg_value(float %12, !4550, !DIExpression(), !4580)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4584
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !4585
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !4586
    #dbg_value(ptr addrspace(271) %19, !4551, !DIExpression(), !4580)
    #dbg_value(i32 0, !4552, !DIExpression(), !4580)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !4587
  %21 = load i8, ptr addrspace(271) %20, align 4, !dbg !4587
  %22 = zext i8 %21 to i32, !dbg !4588
  %23 = add nsw i32 %6, %22, !dbg !4589
    #dbg_value(i32 %23, !4553, !DIExpression(), !4580)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4590
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !4590
  %26 = sext i32 %23 to i64, !dbg !4591
  %27 = getelementptr inbounds %struct.EftSetDef, ptr addrspace(271) %25, i32 %23, !dbg !4592
    #dbg_value(ptr addrspace(271) %27, !4554, !DIExpression(), !4580)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !4593
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #13, !dbg !4594
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !4595
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !4595
  %30 = fmul float %11, %29, !dbg !4596
  call void @Vec3_ScaleAdd(ptr noundef nonnull %14, ptr noundef %9, ptr noundef %7, float noundef %30) #12, !dbg !4597
  %31 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !4598
  store float 1.000000e+00, ptr %31, align 4, !dbg !4599, !DIAssignID !4600
    #dbg_assign(float 1.000000e+00, !4555, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4600, ptr %31, !DIExpression(), !4580)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 20, !dbg !4601
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !4601
  %34 = fmul float %11, %33, !dbg !4602
  call void @Vec3_ScaleAdd(ptr noundef nonnull %15, ptr noundef %9, ptr noundef %8, float noundef %34) #12, !dbg !4603
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !4604
  store float 1.000000e+00, ptr %35, align 4, !dbg !4605, !DIAssignID !4606
    #dbg_assign(float 1.000000e+00, !4556, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4606, ptr %35, !DIExpression(), !4580)
  %36 = and i32 %2, 1, !dbg !4607
  %37 = icmp eq i32 %36, 0, !dbg !4609
  br i1 %37, label %42, label %38, !dbg !4610

38:                                               ; preds = %13
  %39 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %26, !dbg !4611
  %40 = load ptr addrspace(271), ptr %39, align 4, !dbg !4611
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !4612
  br i1 %41, label %52, label %42, !dbg !4613

42:                                               ; preds = %38, %13
  %43 = and i32 %2, 256, !dbg !4614
  %44 = icmp eq i32 %43, 0, !dbg !4616
  br i1 %44, label %145, label %45, !dbg !4617

45:                                               ; preds = %42
  %46 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %26, !dbg !4618
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !4618
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !4621
  br i1 %48, label %145, label %49, !dbg !4622

49:                                               ; preds = %45
  %50 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !4623
  %51 = call i32 @EftRibbon_Kill(ptr noundef %50) #12, !dbg !4625
    #dbg_value(i32 1, !4552, !DIExpression(), !4580)
  store ptr addrspace(271) null, ptr %46, align 4, !dbg !4626
  br label %52, !dbg !4627

52:                                               ; preds = %49, %38
    #dbg_value(i32 poison, !4552, !DIExpression(), !4580)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 768, !dbg !4628
  %54 = load ptr addrspace(271), ptr %53, align 4, !dbg !4628
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !4629
  %56 = load i8, ptr addrspace(271) %55, align 4, !dbg !4629
  %57 = zext i8 %56 to i32, !dbg !4630
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1, !dbg !4631
  %59 = load i8, ptr addrspace(271) %58, align 1, !dbg !4631
  %60 = zext i8 %59 to i32, !dbg !4632
  %61 = add nuw nsw i32 %60, %57, !dbg !4633
  %62 = mul nuw nsw i32 %61, 264, !dbg !4634
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 %62, !dbg !4635
    #dbg_value(ptr addrspace(271) %63, !4557, !DIExpression(), !4583)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 9, !dbg !4636
  %65 = load i8, ptr addrspace(271) %64, align 1, !dbg !4636
  %66 = zext i8 %65 to i32, !dbg !4637
  %67 = add i32 %6, 54, !dbg !4638
  %68 = add i32 %67, %66, !dbg !4639
  %69 = sext i32 %68 to i64, !dbg !4640
  %70 = getelementptr inbounds %struct.EftSetPair, ptr %17, i64 %69, !dbg !4640
  %71 = load ptr addrspace(271), ptr %70, align 4, !dbg !4641
    #dbg_value(ptr addrspace(271) %71, !4560, !DIExpression(), !4583)
  %72 = getelementptr inbounds nuw i8, ptr %70, i64 4, !dbg !4642
  %73 = load ptr addrspace(271), ptr %72, align 4, !dbg !4643
    #dbg_value(ptr addrspace(271) %73, !4561, !DIExpression(), !4583)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #13, !dbg !4644
  store float 0.000000e+00, ptr %16, align 16, !dbg !4645, !DIAssignID !4646
    #dbg_assign(float 0.000000e+00, !4562, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4646, ptr %16, !DIExpression(), !4583)
  %74 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !4647
  store float 0.000000e+00, ptr %74, align 4, !dbg !4645, !DIAssignID !4648
    #dbg_assign(float 0.000000e+00, !4562, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4648, ptr %74, !DIExpression(), !4583)
  %75 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !4647
  store float 0.000000e+00, ptr %75, align 8, !dbg !4645, !DIAssignID !4649
    #dbg_assign(float 0.000000e+00, !4562, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4649, ptr %75, !DIExpression(), !4583)
  %76 = getelementptr inbounds nuw i8, ptr %16, i64 12, !dbg !4647
  store float 0.000000e+00, ptr %76, align 4, !dbg !4645, !DIAssignID !4650
    #dbg_assign(float 0.000000e+00, !4562, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4650, ptr %76, !DIExpression(), !4583)
  %77 = getelementptr inbounds nuw i8, ptr %16, i64 16, !dbg !4651
  store float 0.000000e+00, ptr %77, align 16, !dbg !4652, !DIAssignID !4653
    #dbg_assign(float 0.000000e+00, !4562, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4653, ptr %77, !DIExpression(), !4583)
  %78 = getelementptr inbounds nuw i8, ptr %16, i64 20, !dbg !4654
  store float 0.000000e+00, ptr %78, align 4, !dbg !4652, !DIAssignID !4655
    #dbg_assign(float 0.000000e+00, !4562, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4655, ptr %78, !DIExpression(), !4583)
  %79 = getelementptr inbounds nuw i8, ptr %16, i64 24, !dbg !4654
  store float 0.000000e+00, ptr %79, align 8, !dbg !4652, !DIAssignID !4656
    #dbg_assign(float 0.000000e+00, !4562, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4656, ptr %79, !DIExpression(), !4583)
  %80 = getelementptr inbounds nuw i8, ptr %16, i64 28, !dbg !4654
  store float 0.000000e+00, ptr %80, align 4, !dbg !4652, !DIAssignID !4657
    #dbg_assign(float 0.000000e+00, !4562, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4657, ptr %80, !DIExpression(), !4583)
  %81 = getelementptr inbounds nuw i8, ptr %16, i64 32, !dbg !4651
  store i32 %3, ptr %81, align 16, !dbg !4658, !DIAssignID !4659
    #dbg_assign(i32 %3, !4562, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4659, ptr %81, !DIExpression(), !4583)
  %82 = getelementptr inbounds nuw i8, ptr %16, i64 36, !dbg !4651
  store i32 %4, ptr %82, align 4, !dbg !4658, !DIAssignID !4660
    #dbg_assign(i32 %4, !4562, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4660, ptr %82, !DIExpression(), !4583)
  %83 = getelementptr inbounds nuw i8, ptr %16, i64 40, !dbg !4651
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 2, !dbg !4661
  %85 = load i8, ptr addrspace(271) %84, align 2, !dbg !4662
  %86 = zext i8 %85 to i32, !dbg !4663
  store i32 %86, ptr %83, align 8, !dbg !4658, !DIAssignID !4664
    #dbg_assign(i32 %86, !4562, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4664, ptr %83, !DIExpression(), !4583)
  %87 = getelementptr inbounds nuw i8, ptr %16, i64 44, !dbg !4651
  store float %12, ptr %87, align 4, !dbg !4658, !DIAssignID !4665
    #dbg_assign(float %12, !4562, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4665, ptr %87, !DIExpression(), !4583)
  %88 = getelementptr inbounds nuw i8, ptr %16, i64 48, !dbg !4651
  store float %10, ptr %88, align 16, !dbg !4658, !DIAssignID !4666
    #dbg_assign(float %10, !4562, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !4666, ptr %88, !DIExpression(), !4583)
  %89 = getelementptr inbounds nuw i8, ptr %16, i64 52, !dbg !4651
  store ptr addrspace(271) %63, ptr %89, align 4, !dbg !4658, !DIAssignID !4667
    #dbg_assign(ptr addrspace(271) %63, !4562, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !4667, ptr %89, !DIExpression(), !4583)
  %90 = getelementptr inbounds nuw i8, ptr %16, i64 56, !dbg !4651
  store ptr addrspace(271) %71, ptr %90, align 8, !dbg !4658, !DIAssignID !4668
    #dbg_assign(ptr addrspace(271) %71, !4562, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !4668, ptr %90, !DIExpression(), !4583)
  %91 = getelementptr inbounds nuw i8, ptr %16, i64 60, !dbg !4651
  store ptr addrspace(271) %73, ptr %91, align 4, !dbg !4658, !DIAssignID !4669
    #dbg_assign(ptr addrspace(271) %73, !4562, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !4669, ptr %91, !DIExpression(), !4583)
  call void @Vec4_Copy(ptr noundef nonnull %77, ptr noundef %9) #12, !dbg !4670
  %92 = load i8, ptr addrspace(271) %27, align 4, !dbg !4671
  %93 = and i8 %92, 64, !dbg !4673
  %94 = icmp eq i8 %93, 0, !dbg !4674
  %95 = select i1 %94, ptr %14, ptr %7
  call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef %95) #12, !dbg !4675
  %96 = call ptr @EftRibbon_Create(ptr noundef nonnull %16) #12, !dbg !4676
  %97 = addrspacecast ptr %96 to ptr addrspace(271), !dbg !4677
  %98 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %26, !dbg !4678
  store ptr addrspace(271) %97, ptr %98, align 4, !dbg !4679
  %99 = call i32 @EftRibbon_SetUnkD8(ptr noundef %96, i32 noundef %5) #12, !dbg !4680
  %100 = load ptr addrspace(271), ptr %98, align 4, !dbg !4681
  %101 = addrspacecast ptr addrspace(271) %100 to ptr, !dbg !4682
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 5, !dbg !4683
  %103 = load i8, ptr addrspace(271) %102, align 1, !dbg !4683
  %104 = uitofp i8 %103 to float, !dbg !4684
  %105 = call i32 @EftRibbon_SetDelay(ptr noundef %101, float noundef %104) #12, !dbg !4685
  %106 = load ptr addrspace(271), ptr %98, align 4, !dbg !4686
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !4687
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 6, !dbg !4688
  %109 = load i8, ptr addrspace(271) %108, align 2, !dbg !4688
  %110 = uitofp i8 %109 to float, !dbg !4689
  %111 = call i32 @EftRibbon_SetFadeDelay(ptr noundef %107, float noundef %110) #12, !dbg !4690
  %112 = load ptr addrspace(271), ptr %98, align 4, !dbg !4691
  %113 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !4692
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 7, !dbg !4693
  %115 = load i8, ptr addrspace(271) %114, align 1, !dbg !4693
  %116 = uitofp i8 %115 to float, !dbg !4694
  %117 = call i32 @EftRibbon_SetFadeTime(ptr noundef %113, float noundef %116) #12, !dbg !4695
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 52, !dbg !4696
  %119 = load i8, ptr addrspace(271) %118, align 4, !dbg !4696
  %120 = and i8 %119, 2, !dbg !4698
  %121 = icmp eq i8 %120, 0, !dbg !4699
  br i1 %121, label %129, label %122, !dbg !4700

122:                                              ; preds = %52
  %123 = load ptr addrspace(271), ptr %98, align 4, !dbg !4701
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !4703
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 3, !dbg !4704
  %126 = load i8, ptr addrspace(271) %125, align 1, !dbg !4704
  %127 = zext i8 %126 to i32, !dbg !4705
  %128 = call i32 @EftRibbon_SetMaxNodes(ptr noundef %124, i32 noundef %127) #12, !dbg !4706
  br label %129, !dbg !4707

129:                                              ; preds = %122, %52
  %130 = load ptr addrspace(271), ptr %98, align 4, !dbg !4708
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !4709
    #dbg_value(ptr %131, !3886, !DIExpression(), !4710)
    #dbg_value(i32 %4, !3887, !DIExpression(), !4710)
    #dbg_value(i32 %3, !3888, !DIExpression(), !4710)
  %132 = icmp eq ptr %131, null, !dbg !4712
  br i1 %132, label %144, label %133, !dbg !4713

133:                                              ; preds = %129
  switch i32 %3, label %134 [
    i32 5, label %144
    i32 2, label %144
  ], !dbg !4714

134:                                              ; preds = %133
  %135 = icmp eq i32 %4, 0, !dbg !4715
  br i1 %135, label %142, label %136, !dbg !4716

136:                                              ; preds = %134
  %137 = add i32 %4, -2, !dbg !4717
  %138 = icmp ult i32 %137, 14, !dbg !4718
  %139 = shl nuw nsw i32 %4, 20, !dbg !4719
  %140 = add nsw i32 %139, -1048576, !dbg !4719
  %141 = select i1 %138, i32 %140, i32 4096, !dbg !4719
  br label %142, !dbg !4720

142:                                              ; preds = %136, %134
  %143 = phi i32 [ %141, %136 ], [ 2048, %134 ], !dbg !4721
    #dbg_value(i32 %143, !3889, !DIExpression(), !4710)
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %131, i32 noundef %143) #12, !dbg !4722
    #dbg_value(i32 0, !3889, !DIExpression(), !4710)
  br label %144, !dbg !4723

144:                                              ; preds = %129, %133, %133, %142
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #13, !dbg !4724
  br label %145, !dbg !4725

145:                                              ; preds = %42, %45, %144
  %146 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %26, !dbg !4726
  %147 = load ptr addrspace(271), ptr %146, align 4, !dbg !4726
  %148 = icmp eq ptr addrspace(271) %147, null, !dbg !4727
  br i1 %148, label %188, label %149, !dbg !4728

149:                                              ; preds = %145
    #dbg_value(i32 0, !4576, !DIExpression(), !4729)
  %150 = and i32 %2, 16, !dbg !4730
  %151 = icmp eq i32 %150, 0, !dbg !4732
  br i1 %151, label %159, label %152, !dbg !4733

152:                                              ; preds = %149
  %153 = and i32 %2, 32, !dbg !4734
  %154 = icmp eq i32 %153, 0, !dbg !4737
  br i1 %154, label %155, label %162, !dbg !4738

155:                                              ; preds = %152
  %156 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !4739
  %157 = call i32 @EftRibbon_SetPos(ptr noundef %156, ptr noundef nonnull %14) #12, !dbg !4741
  %158 = load ptr addrspace(271), ptr %146, align 4, !dbg !4742
  br label %162, !dbg !4743

159:                                              ; preds = %149
  %160 = and i32 %2, 512, !dbg !4744
  %161 = icmp eq i32 %160, 0, !dbg !4746
  br i1 %161, label %167, label %162, !dbg !4747

162:                                              ; preds = %159, %155, %152
  %163 = phi ptr addrspace(271) [ %147, %152 ], [ %158, %155 ], [ %147, %159 ]
  %164 = phi i32 [ 1, %152 ], [ 0, %155 ], [ 0, %159 ]
  %165 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !4748
  %166 = call i32 @EftRibbon_SetEnd(ptr noundef %165, ptr noundef nonnull %15, i32 noundef %164) #12, !dbg !4748
  br label %167, !dbg !4749

167:                                              ; preds = %162, %159
  %168 = and i32 %2, 64, !dbg !4749
  %169 = icmp eq i32 %168, 0, !dbg !4751
  br i1 %169, label %174, label %170, !dbg !4752

170:                                              ; preds = %167
  %171 = load ptr addrspace(271), ptr %146, align 4, !dbg !4753
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !4755
  %173 = call i32 @EftRibbon_SetSize(ptr noundef %172, float noundef %10) #12, !dbg !4756
  br label %174, !dbg !4757

174:                                              ; preds = %170, %167
  %175 = and i32 %2, 8, !dbg !4758
  %176 = icmp eq i32 %175, 0, !dbg !4760
  br i1 %176, label %181, label %177, !dbg !4761

177:                                              ; preds = %174
  %178 = load ptr addrspace(271), ptr %146, align 4, !dbg !4762
  %179 = addrspacecast ptr addrspace(271) %178 to ptr, !dbg !4764
  %180 = call i32 @EftRibbon_Kill(ptr noundef %179) #12, !dbg !4765
  store ptr addrspace(271) null, ptr %146, align 4, !dbg !4766
  br label %188, !dbg !4767

181:                                              ; preds = %174
  %182 = and i32 %2, 2, !dbg !4768
  %183 = icmp eq i32 %182, 0, !dbg !4770
  br i1 %183, label %188, label %184, !dbg !4771

184:                                              ; preds = %181
  %185 = load ptr addrspace(271), ptr %146, align 4, !dbg !4772
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !4774
  %187 = call i32 @EftRibbon_Stop(ptr noundef %186) #12, !dbg !4775
  br label %188, !dbg !4776

188:                                              ; preds = %177, %184, %181, %145
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #13, !dbg !4777
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !4777
  ret void, !dbg !4778
}

; Function Attrs: noimplicitfloat
declare !dbg !4779 dso_local i32 @EftRibbon_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4780 dso_local ptr @EftRibbon_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4784 dso_local i32 @EftRibbon_SetUnkD8(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4785 dso_local i32 @EftRibbon_SetDelay(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4786 dso_local i32 @EftRibbon_SetFadeDelay(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4787 dso_local i32 @EftRibbon_SetFadeTime(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4788 dso_local i32 @EftRibbon_SetMaxNodes(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4789 dso_local i32 @EftRibbon_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4790 dso_local i32 @EftRibbon_SetEnd(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4793 dso_local i32 @EftRibbon_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4794 dso_local i32 @EftRibbon_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType18(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7, ptr noundef %8, float noundef %9, float noundef %10, float noundef %11) local_unnamed_addr #0 !dbg !4795 {
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !4823
    #dbg_assign(i1 poison, !4814, !DIExpression(), !4823, ptr %13, !DIExpression(), !4824)
  %14 = alloca %struct.EftEmitArgA, align 16, !DIAssignID !4825
    #dbg_assign(i1 poison, !4822, !DIExpression(), !4825, ptr %14, !DIExpression(), !4826)
  %15 = alloca %struct.EftEmitArgA, align 16
    #dbg_value(ptr %0, !4799, !DIExpression(), !4824)
    #dbg_value(ptr %1, !4800, !DIExpression(), !4824)
    #dbg_value(i32 %2, !4801, !DIExpression(), !4824)
    #dbg_value(i32 %3, !4802, !DIExpression(), !4824)
    #dbg_value(i32 %4, !4803, !DIExpression(), !4824)
    #dbg_value(i32 %5, !4804, !DIExpression(), !4824)
    #dbg_value(i32 %6, !4805, !DIExpression(), !4824)
    #dbg_value(ptr %7, !4806, !DIExpression(), !4824)
    #dbg_value(ptr %8, !4807, !DIExpression(), !4824)
    #dbg_value(float %9, !4808, !DIExpression(), !4824)
    #dbg_value(float %10, !4809, !DIExpression(), !4824)
    #dbg_value(float %11, !4810, !DIExpression(), !4824)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4827
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !4828
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !4829
    #dbg_value(ptr addrspace(271) %18, !4811, !DIExpression(), !4824)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !4830
  %20 = load i8, ptr addrspace(271) %19, align 4, !dbg !4830
  %21 = zext i8 %20 to i32, !dbg !4831
  %22 = add nsw i32 %6, %21, !dbg !4832
    #dbg_value(i32 %22, !4812, !DIExpression(), !4824)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4833
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !4833
  %25 = sext i32 %22 to i64, !dbg !4834
  %26 = getelementptr inbounds %struct.EftSetDef, ptr addrspace(271) %24, i32 %22, !dbg !4835
    #dbg_value(ptr addrspace(271) %26, !4813, !DIExpression(), !4824)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !4836
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !4837
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !4837
  %29 = fmul float %10, %28, !dbg !4838
  call void @Vec3_ScaleAdd(ptr noundef nonnull %13, ptr noundef %8, ptr noundef %7, float noundef %29) #12, !dbg !4839
  %30 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !4840
  store float 1.000000e+00, ptr %30, align 4, !dbg !4841, !DIAssignID !4842
    #dbg_assign(float 1.000000e+00, !4814, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4842, ptr %30, !DIExpression(), !4824)
  %31 = and i32 %2, 1, !dbg !4843
  %32 = icmp eq i32 %31, 0, !dbg !4844
  br i1 %32, label %126, label %33, !dbg !4845

33:                                               ; preds = %12
  %34 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %25, !dbg !4846
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !4846
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !4847
  br i1 %36, label %37, label %126, !dbg !4848

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 768, !dbg !4849
  %39 = load ptr addrspace(271), ptr %38, align 4, !dbg !4849
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !4850
  %41 = load i8, ptr addrspace(271) %40, align 4, !dbg !4850
  %42 = zext i8 %41 to i32, !dbg !4851
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1, !dbg !4852
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !4852
  %45 = zext i8 %44 to i32, !dbg !4853
  %46 = add nuw nsw i32 %45, %42, !dbg !4854
  %47 = mul nuw nsw i32 %46, 264, !dbg !4855
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 %47, !dbg !4856
    #dbg_value(ptr addrspace(271) %48, !4815, !DIExpression(), !4826)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 9, !dbg !4857
  %50 = load i8, ptr addrspace(271) %49, align 1, !dbg !4857
  %51 = zext i8 %50 to i32, !dbg !4858
  %52 = add i32 %6, 54, !dbg !4859
  %53 = add i32 %52, %51, !dbg !4860
  %54 = sext i32 %53 to i64, !dbg !4861
  %55 = getelementptr inbounds %struct.EftSetPair, ptr %16, i64 %54, !dbg !4861
  %56 = load ptr addrspace(271), ptr %55, align 4, !dbg !4862
    #dbg_value(ptr addrspace(271) %56, !4820, !DIExpression(), !4826)
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 4, !dbg !4863
  %58 = load ptr addrspace(271), ptr %57, align 4, !dbg !4864
    #dbg_value(ptr addrspace(271) %58, !4821, !DIExpression(), !4826)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !4865
  store float 0.000000e+00, ptr %14, align 16, !dbg !4866, !DIAssignID !4867
    #dbg_assign(float 0.000000e+00, !4822, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4867, ptr %14, !DIExpression(), !4826)
  %59 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !4868
  store float 0.000000e+00, ptr %59, align 4, !dbg !4866, !DIAssignID !4869
    #dbg_assign(float 0.000000e+00, !4822, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4869, ptr %59, !DIExpression(), !4826)
  %60 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !4868
  store float 0.000000e+00, ptr %60, align 8, !dbg !4866, !DIAssignID !4870
    #dbg_assign(float 0.000000e+00, !4822, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4870, ptr %60, !DIExpression(), !4826)
  %61 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !4868
  store float 0.000000e+00, ptr %61, align 4, !dbg !4866, !DIAssignID !4871
    #dbg_assign(float 0.000000e+00, !4822, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4871, ptr %61, !DIExpression(), !4826)
  %62 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !4872
  store float 0.000000e+00, ptr %62, align 16, !dbg !4873, !DIAssignID !4874
    #dbg_assign(float 0.000000e+00, !4822, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4874, ptr %62, !DIExpression(), !4826)
  %63 = getelementptr inbounds nuw i8, ptr %14, i64 20, !dbg !4875
  store float 0.000000e+00, ptr %63, align 4, !dbg !4873, !DIAssignID !4876
    #dbg_assign(float 0.000000e+00, !4822, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4876, ptr %63, !DIExpression(), !4826)
  %64 = getelementptr inbounds nuw i8, ptr %14, i64 24, !dbg !4875
  store float 0.000000e+00, ptr %64, align 8, !dbg !4873, !DIAssignID !4877
    #dbg_assign(float 0.000000e+00, !4822, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4877, ptr %64, !DIExpression(), !4826)
  %65 = getelementptr inbounds nuw i8, ptr %14, i64 28, !dbg !4875
  store float 0.000000e+00, ptr %65, align 4, !dbg !4873, !DIAssignID !4878
    #dbg_assign(float 0.000000e+00, !4822, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4878, ptr %65, !DIExpression(), !4826)
  %66 = getelementptr inbounds nuw i8, ptr %14, i64 32, !dbg !4872
  store i32 %4, ptr %66, align 16, !dbg !4879, !DIAssignID !4880
    #dbg_assign(i32 %4, !4822, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4880, ptr %66, !DIExpression(), !4826)
  %67 = getelementptr inbounds nuw i8, ptr %14, i64 36, !dbg !4872
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 2, !dbg !4881
  %69 = load i8, ptr addrspace(271) %68, align 2, !dbg !4882
  %70 = zext i8 %69 to i32, !dbg !4883
  store i32 %70, ptr %67, align 4, !dbg !4879, !DIAssignID !4884
    #dbg_assign(i32 %70, !4822, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4884, ptr %67, !DIExpression(), !4826)
  %71 = getelementptr inbounds nuw i8, ptr %14, i64 40, !dbg !4872
  store float %11, ptr %71, align 8, !dbg !4879, !DIAssignID !4885
    #dbg_assign(float %11, !4822, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4885, ptr %71, !DIExpression(), !4826)
  %72 = getelementptr inbounds nuw i8, ptr %14, i64 44, !dbg !4872
  store float %9, ptr %72, align 4, !dbg !4879, !DIAssignID !4886
    #dbg_assign(float %9, !4822, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4886, ptr %72, !DIExpression(), !4826)
  %73 = getelementptr inbounds nuw i8, ptr %14, i64 48, !dbg !4872
  store ptr addrspace(271) %48, ptr %73, align 16, !dbg !4879, !DIAssignID !4887
    #dbg_assign(ptr addrspace(271) %48, !4822, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !4887, ptr %73, !DIExpression(), !4826)
  %74 = getelementptr inbounds nuw i8, ptr %14, i64 52, !dbg !4872
  store ptr addrspace(271) %56, ptr %74, align 4, !dbg !4879, !DIAssignID !4888
    #dbg_assign(ptr addrspace(271) %56, !4822, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !4888, ptr %74, !DIExpression(), !4826)
  %75 = getelementptr inbounds nuw i8, ptr %14, i64 56, !dbg !4872
  store ptr addrspace(271) %58, ptr %75, align 8, !dbg !4879, !DIAssignID !4889
    #dbg_assign(ptr addrspace(271) %58, !4822, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !4889, ptr %75, !DIExpression(), !4826)
  %76 = getelementptr inbounds nuw i8, ptr %14, i64 60, !dbg !4872
  store i32 0, ptr %76, align 4, !dbg !4872, !DIAssignID !4890
    #dbg_assign(i32 0, !4822, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !4890, ptr %76, !DIExpression(), !4826)
  call void @Vec4_Copy(ptr noundef nonnull %62, ptr noundef %8) #12, !dbg !4891
  %77 = load i8, ptr addrspace(271) %26, align 4, !dbg !4892
  %78 = and i8 %77, 64, !dbg !4894
  %79 = icmp eq i8 %78, 0, !dbg !4895
  %80 = select i1 %79, ptr %13, ptr %7
  call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef %80) #12, !dbg !4896
  %81 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !4897
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #13, !dbg !4898
  %p32fix.6 = addrspacecast ptr addrspace(271) %81 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %15, ptr noundef align 16 dereferenceable(64) %p32fix.6, i64 64, i1 false), !dbg !4899
  %82 = call ptr @EftChain_Create(ptr dead_on_return noundef nonnull %15) #12, !dbg !4900
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #13, !dbg !4898
  %83 = addrspacecast ptr %82 to ptr addrspace(271), !dbg !4901
  store ptr addrspace(271) %83, ptr %34, align 4, !dbg !4902
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 3, !dbg !4903
  %85 = load i8, ptr addrspace(271) %84, align 1, !dbg !4903
  %86 = zext i8 %85 to i32, !dbg !4904
  %87 = call i32 @EftChain_SetParam3(ptr noundef %82, i32 noundef %86) #12, !dbg !4905
  %88 = load ptr addrspace(271), ptr %34, align 4, !dbg !4906
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !4907
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 5, !dbg !4908
  %91 = load i8, ptr addrspace(271) %90, align 1, !dbg !4908
  %92 = uitofp i8 %91 to float, !dbg !4909
  %93 = call i32 @EftChain_SetParam5(ptr noundef %89, float noundef %92) #12, !dbg !4910
  %94 = load ptr addrspace(271), ptr %34, align 4, !dbg !4911
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !4912
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 6, !dbg !4913
  %97 = load i8, ptr addrspace(271) %96, align 2, !dbg !4913
  %98 = uitofp i8 %97 to float, !dbg !4914
  %99 = call i32 @EftChain_SetParam6(ptr noundef %95, float noundef %98) #12, !dbg !4915
  %100 = load i8, ptr addrspace(271) %26, align 4, !dbg !4916
  %101 = and i8 %100, 32, !dbg !4918
  %102 = icmp eq i8 %101, 0, !dbg !4919
  br i1 %102, label %107, label %103, !dbg !4920

103:                                              ; preds = %37
  %104 = load ptr addrspace(271), ptr %34, align 4, !dbg !4921
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !4923
  %106 = call i32 @EftChain_SetViewOnly(ptr noundef %105) #12, !dbg !4924
  br label %107, !dbg !4925

107:                                              ; preds = %103, %37
  %108 = load ptr addrspace(271), ptr %34, align 4, !dbg !4926
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !4927
  %110 = call i32 @EftChain_SetType(ptr noundef %109, i32 noundef %3) #12, !dbg !4928
  %111 = load ptr addrspace(271), ptr %34, align 4, !dbg !4929
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !4930
    #dbg_value(ptr %112, !3886, !DIExpression(), !4931)
    #dbg_value(i32 %4, !3887, !DIExpression(), !4931)
    #dbg_value(i32 %3, !3888, !DIExpression(), !4931)
  %113 = icmp eq ptr %112, null, !dbg !4933
  br i1 %113, label %125, label %114, !dbg !4934

114:                                              ; preds = %107
  switch i32 %3, label %115 [
    i32 5, label %125
    i32 2, label %125
  ], !dbg !4935

115:                                              ; preds = %114
  %116 = icmp eq i32 %4, 0, !dbg !4936
  br i1 %116, label %123, label %117, !dbg !4937

117:                                              ; preds = %115
  %118 = add i32 %4, -2, !dbg !4938
  %119 = icmp ult i32 %118, 14, !dbg !4939
  %120 = shl nuw nsw i32 %4, 20, !dbg !4940
  %121 = add nsw i32 %120, -1048576, !dbg !4940
  %122 = select i1 %119, i32 %121, i32 4096, !dbg !4940
  br label %123, !dbg !4941

123:                                              ; preds = %117, %115
  %124 = phi i32 [ %122, %117 ], [ 2048, %115 ], !dbg !4942
    #dbg_value(i32 %124, !3889, !DIExpression(), !4931)
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %112, i32 noundef %124) #12, !dbg !4943
    #dbg_value(i32 0, !3889, !DIExpression(), !4931)
  br label %125, !dbg !4944

125:                                              ; preds = %107, %114, %114, %123
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !4945
  br label %126, !dbg !4946

126:                                              ; preds = %33, %125, %12
  %127 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %25, !dbg !4947
  %128 = load ptr addrspace(271), ptr %127, align 4, !dbg !4947
  %129 = icmp eq ptr addrspace(271) %128, null, !dbg !4949
  br i1 %129, label %177, label %130, !dbg !4950

130:                                              ; preds = %126
  %131 = and i32 %2, 16, !dbg !4951
  %132 = icmp eq i32 %131, 0, !dbg !4954
  br i1 %132, label %141, label %133, !dbg !4955

133:                                              ; preds = %130
  %134 = and i32 %2, 32, !dbg !4956
  %135 = icmp eq i32 %134, 0, !dbg !4959
  %136 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !4960
  br i1 %135, label %139, label %137, !dbg !4961

137:                                              ; preds = %133
  %138 = call i32 @EftChain_Warp(ptr noundef %136, ptr noundef nonnull %13) #12, !dbg !4962
  br label %141, !dbg !4964

139:                                              ; preds = %133
  %140 = call i32 @EftChain_SetPos(ptr noundef %136, ptr noundef nonnull %13) #12, !dbg !4965
  br label %141

141:                                              ; preds = %137, %139, %130
  %142 = and i32 %2, 64, !dbg !4967
  %143 = icmp eq i32 %142, 0, !dbg !4969
  br i1 %143, label %148, label %144, !dbg !4970

144:                                              ; preds = %141
  %145 = load ptr addrspace(271), ptr %127, align 4, !dbg !4971
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !4973
  %147 = call i32 @EftChain_SetSize(ptr noundef %146, float noundef %9) #12, !dbg !4974
  br label %148, !dbg !4975

148:                                              ; preds = %144, %141
  %149 = and i32 %2, 128, !dbg !4976
  %150 = icmp eq i32 %149, 0, !dbg !4978
  br i1 %150, label %155, label %151, !dbg !4979

151:                                              ; preds = %148
  %152 = load ptr addrspace(271), ptr %127, align 4, !dbg !4980
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !4982
  %154 = call i32 @EftChain_SetDir(ptr noundef %153, ptr noundef %8) #12, !dbg !4983
  br label %155, !dbg !4984

155:                                              ; preds = %151, %148
  %156 = and i32 %2, 8, !dbg !4985
  %157 = icmp eq i32 %156, 0, !dbg !4987
  br i1 %157, label %162, label %158, !dbg !4988

158:                                              ; preds = %155
  %159 = load ptr addrspace(271), ptr %127, align 4, !dbg !4989
  %160 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !4991
  %161 = call i32 @EftChain_Kill(ptr noundef %160) #12, !dbg !4992
  store ptr addrspace(271) null, ptr %127, align 4, !dbg !4993
  br label %177, !dbg !4994

162:                                              ; preds = %155
  %163 = and i32 %2, 2, !dbg !4995
  %164 = icmp eq i32 %163, 0, !dbg !4997
  br i1 %164, label %177, label %165, !dbg !4998

165:                                              ; preds = %162
  %166 = and i32 %2, 4, !dbg !4999
  %167 = icmp eq i32 %166, 0, !dbg !5002
  %168 = load ptr addrspace(271), ptr %127, align 4, !dbg !5003
  br i1 %167, label %173, label %169, !dbg !5004

169:                                              ; preds = %165
  %170 = addrspacecast ptr addrspace(271) %168 to ptr, !dbg !5005
  %171 = call i32 @EftChain_SetParam6(ptr noundef %170, float noundef 0.000000e+00) #12, !dbg !5007
  %172 = load ptr addrspace(271), ptr %127, align 4, !dbg !5003
  br label %173, !dbg !5008

173:                                              ; preds = %169, %165
  %174 = phi ptr addrspace(271) [ %172, %169 ], [ %168, %165 ], !dbg !5003
  %175 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !5009
  %176 = call i32 @EftChain_Stop(ptr noundef %175) #12, !dbg !5010
  br label %177, !dbg !5011

177:                                              ; preds = %158, %173, %162, %126
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !5012
  ret void, !dbg !5013
}

; Function Attrs: noimplicitfloat
declare !dbg !5014 dso_local ptr @EftChain_Create(ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5017 dso_local i32 @EftChain_SetParam3(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5018 dso_local i32 @EftChain_SetParam5(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5019 dso_local i32 @EftChain_SetParam6(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5020 dso_local i32 @EftChain_SetViewOnly(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5021 dso_local i32 @EftChain_SetType(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5022 dso_local i32 @EftChain_Warp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5023 dso_local i32 @EftChain_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5024 dso_local i32 @EftChain_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5025 dso_local i32 @EftChain_SetDir(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5026 dso_local i32 @EftChain_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5027 dso_local i32 @EftChain_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType14(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6, ptr noundef %7, float noundef %8, float noundef %9, float noundef %10) local_unnamed_addr #0 !dbg !5028 {
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !5067
    #dbg_assign(i1 poison, !5044, !DIExpression(), !5067, ptr %12, !DIExpression(), !5068)
  %13 = alloca %struct.EftEmitArg14, align 16, !DIAssignID !5069
    #dbg_assign(i1 poison, !5051, !DIExpression(), !5069, ptr %13, !DIExpression(), !5070)
    #dbg_value(ptr %0, !5030, !DIExpression(), !5068)
    #dbg_value(ptr %1, !5031, !DIExpression(), !5068)
    #dbg_value(i32 %2, !5032, !DIExpression(), !5068)
    #dbg_value(i32 %3, !5033, !DIExpression(), !5068)
    #dbg_value(i32 %4, !5034, !DIExpression(), !5068)
    #dbg_value(i32 %5, !5035, !DIExpression(), !5068)
    #dbg_value(ptr %6, !5036, !DIExpression(), !5068)
    #dbg_value(ptr %7, !5037, !DIExpression(), !5068)
    #dbg_value(float %8, !5038, !DIExpression(), !5068)
    #dbg_value(float %9, !5039, !DIExpression(), !5068)
    #dbg_value(float %10, !5040, !DIExpression(), !5068)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !5071
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !5072
    #dbg_value(ptr addrspace(271) %15, !5041, !DIExpression(), !5068)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !5073
  %17 = load i8, ptr addrspace(271) %16, align 4, !dbg !5073
  %18 = zext i8 %17 to i32, !dbg !5074
  %19 = add nsw i32 %5, %18, !dbg !5075
    #dbg_value(i32 %19, !5042, !DIExpression(), !5068)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !5076
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !5076
  %22 = sext i32 %19 to i64, !dbg !5077
  %23 = getelementptr inbounds %struct.EftSetDef, ptr addrspace(271) %21, i32 %19, !dbg !5078
    #dbg_value(ptr addrspace(271) %23, !5043, !DIExpression(), !5068)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !5079
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !5080
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !5080
  %26 = fmul float %9, %25, !dbg !5081
  call void @Vec3_ScaleAdd(ptr noundef nonnull %12, ptr noundef %7, ptr noundef %6, float noundef %26) #12, !dbg !5082
  %27 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !5083
  store float 1.000000e+00, ptr %27, align 4, !dbg !5084, !DIAssignID !5085
    #dbg_assign(float 1.000000e+00, !5044, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5085, ptr %27, !DIExpression(), !5068)
  %28 = and i32 %2, 1, !dbg !5086
  %29 = icmp eq i32 %28, 0, !dbg !5087
  br i1 %29, label %164, label %30, !dbg !5088

30:                                               ; preds = %11
  %31 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %22, !dbg !5089
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !5089
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !5090
  br i1 %33, label %34, label %164, !dbg !5091

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 764, !dbg !5092
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !5093
    #dbg_value(ptr addrspace(271) %36, !5045, !DIExpression(), !5094)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !5095
  %38 = load i8, ptr addrspace(271) %37, align 4, !dbg !5095
  %39 = zext i8 %38 to i32, !dbg !5096
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1, !dbg !5097
  %41 = load i8, ptr addrspace(271) %40, align 1, !dbg !5097
  %42 = zext i8 %41 to i32, !dbg !5098
  %43 = add nuw nsw i32 %42, %39, !dbg !5099
  %44 = mul nuw nsw i32 %43, 520, !dbg !5100
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 %44, !dbg !5101
    #dbg_value(ptr addrspace(271) %45, !5045, !DIExpression(), !5094)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 444, !dbg !5102
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 9, !dbg !5103
  %48 = load i8, ptr addrspace(271) %47, align 1, !dbg !5103
  %49 = zext i8 %48 to i32, !dbg !5104
  %50 = add nsw i32 %5, %49, !dbg !5105
  %51 = sext i32 %50 to i64, !dbg !5106
  %52 = getelementptr inbounds %struct.EftSetPair, ptr %46, i64 %51, !dbg !5106
  %53 = load ptr addrspace(271), ptr %52, align 4, !dbg !5107
    #dbg_value(ptr addrspace(271) %53, !5050, !DIExpression(), !5094)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !5108
  store i32 %4, ptr %13, align 16, !dbg !5109, !DIAssignID !5110
    #dbg_assign(i32 %4, !5051, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5110, ptr %13, !DIExpression(), !5070)
  %54 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !5111
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !5112
  %56 = load i8, ptr addrspace(271) %55, align 4, !dbg !5113
  %57 = zext i8 %56 to i32, !dbg !5114
  store i32 %57, ptr %54, align 4, !dbg !5109, !DIAssignID !5115
    #dbg_assign(i32 %57, !5051, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5115, ptr %54, !DIExpression(), !5070)
  %58 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !5111
  store float %10, ptr %58, align 8, !dbg !5109, !DIAssignID !5116
    #dbg_assign(float %10, !5051, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5116, ptr %58, !DIExpression(), !5070)
  %59 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !5111
  store i32 0, ptr %59, align 4, !dbg !5111, !DIAssignID !5117
    #dbg_assign(i32 0, !5051, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5117, ptr %59, !DIExpression(), !5070)
  %60 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !5111
  store float 0.000000e+00, ptr %60, align 16, !dbg !5118, !DIAssignID !5119
    #dbg_assign(float 0.000000e+00, !5051, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !5119, ptr %60, !DIExpression(), !5070)
  %61 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !5120
  store float 0.000000e+00, ptr %61, align 4, !dbg !5118, !DIAssignID !5121
    #dbg_assign(float 0.000000e+00, !5051, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !5121, ptr %61, !DIExpression(), !5070)
  %62 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !5120
  store float 0.000000e+00, ptr %62, align 8, !dbg !5118, !DIAssignID !5122
    #dbg_assign(float 0.000000e+00, !5051, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5122, ptr %62, !DIExpression(), !5070)
  %63 = getelementptr inbounds nuw i8, ptr %13, i64 28, !dbg !5120
  store float 0.000000e+00, ptr %63, align 4, !dbg !5118, !DIAssignID !5123
    #dbg_assign(float 0.000000e+00, !5051, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !5123, ptr %63, !DIExpression(), !5070)
  %64 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !5111
  store float 0.000000e+00, ptr %64, align 16, !dbg !5124, !DIAssignID !5125
    #dbg_assign(float 0.000000e+00, !5051, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5125, ptr %64, !DIExpression(), !5070)
  %65 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !5126
  store float 0.000000e+00, ptr %65, align 4, !dbg !5124, !DIAssignID !5127
    #dbg_assign(float 0.000000e+00, !5051, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5127, ptr %65, !DIExpression(), !5070)
  %66 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !5126
  store float 0.000000e+00, ptr %66, align 8, !dbg !5124, !DIAssignID !5128
    #dbg_assign(float 0.000000e+00, !5051, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5128, ptr %66, !DIExpression(), !5070)
  %67 = getelementptr inbounds nuw i8, ptr %13, i64 44, !dbg !5126
  store float 0.000000e+00, ptr %67, align 4, !dbg !5124, !DIAssignID !5129
    #dbg_assign(float 0.000000e+00, !5051, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !5129, ptr %67, !DIExpression(), !5070)
  %68 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !5111
  store float %8, ptr %68, align 16, !dbg !5109, !DIAssignID !5130
    #dbg_assign(float %8, !5051, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !5130, ptr %68, !DIExpression(), !5070)
  %69 = getelementptr inbounds nuw i8, ptr %13, i64 52, !dbg !5111
  store ptr addrspace(271) %53, ptr %69, align 4, !dbg !5109, !DIAssignID !5131
    #dbg_assign(ptr addrspace(271) %53, !5051, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !5131, ptr %69, !DIExpression(), !5070)
  %70 = getelementptr inbounds nuw i8, ptr %13, i64 56, !dbg !5111
  store ptr addrspace(271) %45, ptr %70, align 8, !dbg !5109, !DIAssignID !5132
    #dbg_assign(ptr addrspace(271) %45, !5051, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !5132, ptr %70, !DIExpression(), !5070)
  %71 = getelementptr inbounds nuw i8, ptr %13, i64 60, !dbg !5111
  store i32 0, ptr %71, align 4, !dbg !5111, !DIAssignID !5133
    #dbg_assign(i32 0, !5051, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !5133, ptr %71, !DIExpression(), !5070)
  %72 = load i8, ptr addrspace(271) %23, align 4, !dbg !5134
  %73 = and i8 %72, 64, !dbg !5136
  %74 = icmp eq i8 %73, 0, !dbg !5137
  %75 = select i1 %74, ptr %12, ptr %6
  call void @Vec4_Copy(ptr noundef nonnull %60, ptr noundef %75) #12, !dbg !5138
  call void @Vec4_Copy(ptr noundef nonnull %64, ptr noundef %7) #12, !dbg !5139
  %76 = call ptr @EftAnimPart_Create(ptr noundef nonnull %13) #12, !dbg !5140
  %77 = addrspacecast ptr %76 to ptr addrspace(271), !dbg !5141
  store ptr addrspace(271) %77, ptr %31, align 4, !dbg !5142
    #dbg_value(ptr %0, !408, !DIExpression(), !5143)
    #dbg_value(i32 %4, !409, !DIExpression(), !5143)
    #dbg_value(i32 %5, !410, !DIExpression(), !5143)
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 796, !dbg !5145
  %79 = load ptr addrspace(271), ptr %78, align 4, !dbg !5146
    #dbg_value(ptr addrspace(271) %79, !411, !DIExpression(), !5143)
  %80 = icmp eq ptr addrspace(271) %79, null, !dbg !5147
  br i1 %80, label %127, label %81, !dbg !5149

81:                                               ; preds = %34
    #dbg_value(i32 0, !414, !DIExpression(), !5143)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 36
    #dbg_value(i64 0, !414, !DIExpression(), !5143)
  switch i32 %5, label %127 [
    i32 0, label %83
    i32 3, label %103
  ], !dbg !5150

83:                                               ; preds = %81
    #dbg_value(i32 %4, !1100, !DIExpression(), !5154)
    #dbg_value(i32 4, !1101, !DIExpression(), !5154)
  %84 = call i32 @Port_StoryTechniqueDonor(i32 noundef %4) #12, !dbg !5156
    #dbg_value(i32 %84, !1102, !DIExpression(), !5157)
  %85 = icmp slt i32 %84, 0, !dbg !5158
  %86 = select i1 %85, i32 %4, i32 %84, !dbg !5158
    #dbg_value(i32 %86, !1100, !DIExpression(), !5154)
  %87 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !5159
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 4, !dbg !5160
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !5160
  %90 = getelementptr inbounds %struct.EftHChar, ptr addrspace(271) %89, i32 %86, !dbg !5161
    #dbg_value(ptr addrspace(271) %90, !1104, !DIExpression(), !5154)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 320, !dbg !5162
  %92 = icmp eq ptr addrspace(271) %79, %91, !dbg !5163
  br i1 %92, label %93, label %127, !dbg !5164

93:                                               ; preds = %83
  %94 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !5165
  %95 = icmp eq ptr addrspace(271) %94, null, !dbg !5166
  br i1 %95, label %127, label %96, !dbg !5167

96:                                               ; preds = %93
  %97 = load i16, ptr addrspace(271) %94, align 4, !dbg !5168
  %98 = icmp eq i16 %97, 614, !dbg !5169
  br i1 %98, label %99, label %127, !dbg !5170

99:                                               ; preds = %96
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 13, !dbg !5171
  %101 = load i8, ptr addrspace(271) %100, align 1, !dbg !5171
  %102 = icmp eq i8 %101, 2, !dbg !5172
  br i1 %102, label %123, label %127, !dbg !5173

103:                                              ; preds = %81
    #dbg_value(i32 %4, !1100, !DIExpression(), !5154)
    #dbg_value(i32 4, !1101, !DIExpression(), !5154)
  %104 = call i32 @Port_StoryTechniqueDonor(i32 noundef %4) #12, !dbg !5174
    #dbg_value(i32 %104, !1102, !DIExpression(), !5157)
  %105 = icmp slt i32 %104, 0, !dbg !5175
  %106 = select i1 %105, i32 %4, i32 %104, !dbg !5175
    #dbg_value(i32 %106, !1100, !DIExpression(), !5154)
  %107 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !5159
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 4, !dbg !5160
  %109 = load ptr addrspace(271), ptr addrspace(271) %108, align 4, !dbg !5160
  %110 = getelementptr inbounds %struct.EftHChar, ptr addrspace(271) %109, i32 %106, !dbg !5176
    #dbg_value(ptr addrspace(271) %110, !1104, !DIExpression(), !5154)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 320, !dbg !5177
  %112 = icmp eq ptr addrspace(271) %79, %111, !dbg !5178
  br i1 %112, label %113, label %127, !dbg !5179

113:                                              ; preds = %103
  %114 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !5165
  %115 = icmp eq ptr addrspace(271) %114, null, !dbg !5180
  br i1 %115, label %127, label %116, !dbg !5181

116:                                              ; preds = %113
  %117 = load i16, ptr addrspace(271) %114, align 4, !dbg !5168
  %118 = icmp eq i16 %117, 698, !dbg !5182
  br i1 %118, label %119, label %127, !dbg !5183

119:                                              ; preds = %116
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 13, !dbg !5171
  %121 = load i8, ptr addrspace(271) %120, align 1, !dbg !5171
  %122 = icmp eq i8 %121, 2, !dbg !5184
  br i1 %122, label %123, label %127, !dbg !5185

123:                                              ; preds = %119, %99
  %124 = phi i32 [ 614, %99 ], [ 698, %119 ], !dbg !5143
    #dbg_value(i32 %124, !5064, !DIExpression(), !5186)
  %125 = load ptr addrspace(271), ptr %31, align 4, !dbg !5187
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !5189
  call void @Port_EftAnimPartSetTerrainSphere(ptr noundef %126, i32 noundef %124) #12, !dbg !5190
  br label %127, !dbg !5190

127:                                              ; preds = %83, %93, %96, %99, %103, %113, %116, %119, %81, %34, %123
  %128 = load ptr addrspace(271), ptr %31, align 4, !dbg !5191
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !5192
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 5, !dbg !5193
  %131 = load i8, ptr addrspace(271) %130, align 1, !dbg !5193
  %132 = uitofp i8 %131 to float, !dbg !5194
  %133 = call i32 @EftAnimPart_SetDelay(ptr noundef %129, float noundef %132) #12, !dbg !5195
  %134 = load ptr addrspace(271), ptr %31, align 4, !dbg !5196
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !5197
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 6, !dbg !5198
  %137 = load i8, ptr addrspace(271) %136, align 2, !dbg !5198
  %138 = uitofp i8 %137 to float, !dbg !5199
  %139 = call i32 @EftAnimPart_SetHold(ptr noundef %135, float noundef %138) #12, !dbg !5200
  %140 = load ptr addrspace(271), ptr %31, align 4, !dbg !5201
  %141 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !5202
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 7, !dbg !5203
  %143 = load i8, ptr addrspace(271) %142, align 1, !dbg !5203
  %144 = uitofp i8 %143 to float, !dbg !5204
  %145 = call i32 @EftAnimPart_SetFade(ptr noundef %141, float noundef %144) #12, !dbg !5205
  %146 = load ptr addrspace(271), ptr %31, align 4, !dbg !5206
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !5207
  %148 = call i32 @EftAnimPart_SetType(ptr noundef %147, i32 noundef %3) #12, !dbg !5208
  %149 = load ptr addrspace(271), ptr %31, align 4, !dbg !5209
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !5210
    #dbg_value(ptr %150, !3886, !DIExpression(), !5211)
    #dbg_value(i32 %4, !3887, !DIExpression(), !5211)
    #dbg_value(i32 %3, !3888, !DIExpression(), !5211)
  %151 = icmp eq ptr %150, null, !dbg !5213
  br i1 %151, label %163, label %152, !dbg !5214

152:                                              ; preds = %127
  switch i32 %3, label %153 [
    i32 5, label %163
    i32 2, label %163
  ], !dbg !5215

153:                                              ; preds = %152
  %154 = icmp eq i32 %4, 0, !dbg !5216
  br i1 %154, label %161, label %155, !dbg !5217

155:                                              ; preds = %153
  %156 = add i32 %4, -2, !dbg !5218
  %157 = icmp ult i32 %156, 14, !dbg !5219
  %158 = shl nuw nsw i32 %4, 20, !dbg !5220
  %159 = add nsw i32 %158, -1048576, !dbg !5220
  %160 = select i1 %157, i32 %159, i32 4096, !dbg !5220
  br label %161, !dbg !5221

161:                                              ; preds = %155, %153
  %162 = phi i32 [ %160, %155 ], [ 2048, %153 ], !dbg !5222
    #dbg_value(i32 %162, !3889, !DIExpression(), !5211)
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %150, i32 noundef %162) #12, !dbg !5223
    #dbg_value(i32 0, !3889, !DIExpression(), !5211)
  br label %163, !dbg !5224

163:                                              ; preds = %127, %152, %152, %161
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !5225
  br label %164, !dbg !5226

164:                                              ; preds = %30, %163, %11
  %165 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %22, !dbg !5227
  %166 = load ptr addrspace(271), ptr %165, align 4, !dbg !5227
  %167 = icmp eq ptr addrspace(271) %166, null, !dbg !5229
  br i1 %167, label %210, label %168, !dbg !5230

168:                                              ; preds = %164
  %169 = and i32 %2, 16, !dbg !5231
  %170 = icmp eq i32 %169, 0, !dbg !5234
  br i1 %170, label %174, label %171, !dbg !5235

171:                                              ; preds = %168
  %172 = addrspacecast ptr addrspace(271) %166 to ptr, !dbg !5236
  %173 = call i32 @EftAnimPart_SetPos(ptr noundef %172, ptr noundef nonnull %12) #12, !dbg !5238
  br label %174, !dbg !5239

174:                                              ; preds = %171, %168
  %175 = and i32 %2, 64, !dbg !5240
  %176 = icmp eq i32 %175, 0, !dbg !5242
  br i1 %176, label %181, label %177, !dbg !5243

177:                                              ; preds = %174
  %178 = load ptr addrspace(271), ptr %165, align 4, !dbg !5244
  %179 = addrspacecast ptr addrspace(271) %178 to ptr, !dbg !5246
  %180 = call i32 @EftAnimPart_SetSize(ptr noundef %179, float noundef %8) #12, !dbg !5247
  br label %181, !dbg !5248

181:                                              ; preds = %177, %174
  %182 = and i32 %2, 128, !dbg !5249
  %183 = icmp eq i32 %182, 0, !dbg !5251
  br i1 %183, label %188, label %184, !dbg !5252

184:                                              ; preds = %181
  %185 = load ptr addrspace(271), ptr %165, align 4, !dbg !5253
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !5255
  %187 = call i32 @EftAnimPart_SetDir(ptr noundef %186, ptr noundef %7) #12, !dbg !5256
  br label %188, !dbg !5257

188:                                              ; preds = %184, %181
  %189 = and i32 %2, 8, !dbg !5258
  %190 = icmp eq i32 %189, 0, !dbg !5260
  br i1 %190, label %195, label %191, !dbg !5261

191:                                              ; preds = %188
  %192 = load ptr addrspace(271), ptr %165, align 4, !dbg !5262
  %193 = addrspacecast ptr addrspace(271) %192 to ptr, !dbg !5264
  %194 = call i32 @EftAnimPart_Kill(ptr noundef %193) #12, !dbg !5265
  store ptr addrspace(271) null, ptr %165, align 4, !dbg !5266
  br label %210, !dbg !5267

195:                                              ; preds = %188
  %196 = and i32 %2, 2, !dbg !5268
  %197 = icmp eq i32 %196, 0, !dbg !5270
  br i1 %197, label %210, label %198, !dbg !5271

198:                                              ; preds = %195
  %199 = and i32 %2, 4, !dbg !5272
  %200 = icmp eq i32 %199, 0, !dbg !5275
  %201 = load ptr addrspace(271), ptr %165, align 4, !dbg !5276
  br i1 %200, label %206, label %202, !dbg !5277

202:                                              ; preds = %198
  %203 = addrspacecast ptr addrspace(271) %201 to ptr, !dbg !5278
  %204 = call i32 @EftAnimPart_SetHold(ptr noundef %203, float noundef 0.000000e+00) #12, !dbg !5280
  %205 = load ptr addrspace(271), ptr %165, align 4, !dbg !5276
  br label %206, !dbg !5281

206:                                              ; preds = %202, %198
  %207 = phi ptr addrspace(271) [ %205, %202 ], [ %201, %198 ], !dbg !5276
  %208 = addrspacecast ptr addrspace(271) %207 to ptr, !dbg !5282
  %209 = call i32 @EftAnimPart_Stop(ptr noundef %208) #12, !dbg !5283
  br label %210, !dbg !5284

210:                                              ; preds = %191, %206, %195, %164
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !5285
  ret void, !dbg !5286
}

; Function Attrs: noimplicitfloat
declare !dbg !5287 dso_local ptr @EftAnimPart_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5291 dso_local void @Port_EftAnimPartSetTerrainSphere(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5294 dso_local i32 @EftAnimPart_SetDelay(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5295 dso_local i32 @EftAnimPart_SetHold(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5296 dso_local i32 @EftAnimPart_SetFade(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5297 dso_local i32 @EftAnimPart_SetType(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5298 dso_local i32 @EftAnimPart_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5299 dso_local i32 @EftAnimPart_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5300 dso_local i32 @EftAnimPart_SetDir(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5301 dso_local i32 @EftAnimPart_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5302 dso_local i32 @EftAnimPart_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType5(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6, ptr noundef %7, float noundef %8, float noundef %9, float noundef %10) local_unnamed_addr #0 !dbg !5303 {
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !5330
    #dbg_assign(i1 poison, !5319, !DIExpression(), !5330, ptr %12, !DIExpression(), !5331)
  %13 = alloca %struct.EftEmitArgA, align 16, !DIAssignID !5332
    #dbg_assign(i1 poison, !5328, !DIExpression(), !5332, ptr %13, !DIExpression(), !5333)
    #dbg_value(ptr %0, !5305, !DIExpression(), !5331)
    #dbg_value(ptr %1, !5306, !DIExpression(), !5331)
    #dbg_value(i32 %2, !5307, !DIExpression(), !5331)
    #dbg_value(i32 %3, !5308, !DIExpression(), !5331)
    #dbg_value(i32 %4, !5309, !DIExpression(), !5331)
    #dbg_value(i32 %5, !5310, !DIExpression(), !5331)
    #dbg_value(ptr %6, !5311, !DIExpression(), !5331)
    #dbg_value(ptr %7, !5312, !DIExpression(), !5331)
    #dbg_value(float %8, !5313, !DIExpression(), !5331)
    #dbg_value(float %9, !5314, !DIExpression(), !5331)
    #dbg_value(float %10, !5315, !DIExpression(), !5331)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5334
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !5335
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !5336
    #dbg_value(ptr addrspace(271) %16, !5316, !DIExpression(), !5331)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !5337
  %18 = load i8, ptr addrspace(271) %17, align 4, !dbg !5337
  %19 = zext i8 %18 to i32, !dbg !5338
  %20 = add nsw i32 %5, %19, !dbg !5339
    #dbg_value(i32 %20, !5317, !DIExpression(), !5331)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !5340
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !5340
  %23 = sext i32 %20 to i64, !dbg !5341
  %24 = getelementptr inbounds %struct.EftSetDef, ptr addrspace(271) %22, i32 %20, !dbg !5342
    #dbg_value(ptr addrspace(271) %24, !5318, !DIExpression(), !5331)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !5343
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !5344
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !5344
  %27 = fmul float %9, %26, !dbg !5345
  call void @Vec3_ScaleAdd(ptr noundef nonnull %12, ptr noundef %7, ptr noundef %6, float noundef %27) #12, !dbg !5346
  %28 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !5347
  store float 1.000000e+00, ptr %28, align 4, !dbg !5348, !DIAssignID !5349
    #dbg_assign(float 1.000000e+00, !5319, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5349, ptr %28, !DIExpression(), !5331)
  %29 = and i32 %2, 1, !dbg !5350
  %30 = icmp eq i32 %29, 0, !dbg !5351
  br i1 %30, label %132, label %31, !dbg !5352

31:                                               ; preds = %11
  %32 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %23, !dbg !5353
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !5353
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !5354
  br i1 %34, label %35, label %132, !dbg !5355

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 768, !dbg !5356
  %37 = load ptr addrspace(271), ptr %36, align 4, !dbg !5357
    #dbg_value(ptr addrspace(271) %37, !5320, !DIExpression(), !5358)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !5359
  %39 = load i8, ptr addrspace(271) %38, align 4, !dbg !5359
  %40 = zext i8 %39 to i32, !dbg !5360
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1, !dbg !5361
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !5361
  %43 = zext i8 %42 to i32, !dbg !5362
  %44 = add nuw nsw i32 %43, %40, !dbg !5363
    #dbg_value(i32 %44, !5325, !DIExpression(), !5358)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 9, !dbg !5364
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !5364
  %47 = zext i8 %46 to i32, !dbg !5365
  %48 = add i32 %5, 54, !dbg !5366
  %49 = add i32 %48, %47, !dbg !5367
  %50 = sext i32 %49 to i64, !dbg !5368
  %51 = getelementptr inbounds %struct.EftSetPair, ptr %14, i64 %50, !dbg !5368
  %52 = load ptr addrspace(271), ptr %51, align 4, !dbg !5369
    #dbg_value(ptr addrspace(271) %52, !5326, !DIExpression(), !5358)
  %53 = mul nuw nsw i32 %44, 264, !dbg !5370
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 %53, !dbg !5371
    #dbg_value(ptr addrspace(271) %54, !5320, !DIExpression(), !5358)
  %55 = getelementptr inbounds nuw i8, ptr %51, i64 4, !dbg !5372
  %56 = load ptr addrspace(271), ptr %55, align 4, !dbg !5373
    #dbg_value(ptr addrspace(271) %56, !5327, !DIExpression(), !5358)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !5374
  store float 0.000000e+00, ptr %13, align 16, !dbg !5375, !DIAssignID !5376
    #dbg_assign(float 0.000000e+00, !5328, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5376, ptr %13, !DIExpression(), !5333)
  %57 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !5377
  store float 0.000000e+00, ptr %57, align 4, !dbg !5375, !DIAssignID !5378
    #dbg_assign(float 0.000000e+00, !5328, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5378, ptr %57, !DIExpression(), !5333)
  %58 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !5377
  store float 0.000000e+00, ptr %58, align 8, !dbg !5375, !DIAssignID !5379
    #dbg_assign(float 0.000000e+00, !5328, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5379, ptr %58, !DIExpression(), !5333)
  %59 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !5377
  store float 0.000000e+00, ptr %59, align 4, !dbg !5375, !DIAssignID !5380
    #dbg_assign(float 0.000000e+00, !5328, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5380, ptr %59, !DIExpression(), !5333)
  %60 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !5381
  store float 0.000000e+00, ptr %60, align 16, !dbg !5382, !DIAssignID !5383
    #dbg_assign(float 0.000000e+00, !5328, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !5383, ptr %60, !DIExpression(), !5333)
  %61 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !5384
  store float 0.000000e+00, ptr %61, align 4, !dbg !5382, !DIAssignID !5385
    #dbg_assign(float 0.000000e+00, !5328, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !5385, ptr %61, !DIExpression(), !5333)
  %62 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !5384
  store float 0.000000e+00, ptr %62, align 8, !dbg !5382, !DIAssignID !5386
    #dbg_assign(float 0.000000e+00, !5328, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5386, ptr %62, !DIExpression(), !5333)
  %63 = getelementptr inbounds nuw i8, ptr %13, i64 28, !dbg !5384
  store float 0.000000e+00, ptr %63, align 4, !dbg !5382, !DIAssignID !5387
    #dbg_assign(float 0.000000e+00, !5328, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !5387, ptr %63, !DIExpression(), !5333)
  %64 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !5381
  store i32 %4, ptr %64, align 16, !dbg !5388, !DIAssignID !5389
    #dbg_assign(i32 %4, !5328, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5389, ptr %64, !DIExpression(), !5333)
  %65 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !5381
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 2, !dbg !5390
  %67 = load i8, ptr addrspace(271) %66, align 2, !dbg !5391
  %68 = zext i8 %67 to i32, !dbg !5392
  store i32 %68, ptr %65, align 4, !dbg !5388, !DIAssignID !5393
    #dbg_assign(i32 %68, !5328, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5393, ptr %65, !DIExpression(), !5333)
  %69 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !5381
  store float %10, ptr %69, align 8, !dbg !5388, !DIAssignID !5394
    #dbg_assign(float %10, !5328, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5394, ptr %69, !DIExpression(), !5333)
  %70 = getelementptr inbounds nuw i8, ptr %13, i64 44, !dbg !5381
  store float %8, ptr %70, align 4, !dbg !5388, !DIAssignID !5395
    #dbg_assign(float %8, !5328, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !5395, ptr %70, !DIExpression(), !5333)
  %71 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !5381
  store ptr addrspace(271) %54, ptr %71, align 16, !dbg !5388, !DIAssignID !5396
    #dbg_assign(ptr addrspace(271) %54, !5328, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !5396, ptr %71, !DIExpression(), !5333)
  %72 = getelementptr inbounds nuw i8, ptr %13, i64 52, !dbg !5381
  store ptr addrspace(271) %52, ptr %72, align 4, !dbg !5388, !DIAssignID !5397
    #dbg_assign(ptr addrspace(271) %52, !5328, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !5397, ptr %72, !DIExpression(), !5333)
  %73 = getelementptr inbounds nuw i8, ptr %13, i64 56, !dbg !5381
  store ptr addrspace(271) %56, ptr %73, align 8, !dbg !5388, !DIAssignID !5398
    #dbg_assign(ptr addrspace(271) %56, !5328, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !5398, ptr %73, !DIExpression(), !5333)
  %74 = getelementptr inbounds nuw i8, ptr %13, i64 60, !dbg !5381
  store i32 0, ptr %74, align 4, !dbg !5381, !DIAssignID !5399
    #dbg_assign(i32 0, !5328, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !5399, ptr %74, !DIExpression(), !5333)
  %75 = load i8, ptr addrspace(271) %24, align 4, !dbg !5400
  %76 = and i8 %75, 64, !dbg !5402
  %77 = icmp eq i8 %76, 0, !dbg !5403
  %78 = select i1 %77, ptr %12, ptr %6
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef %78) #12, !dbg !5404
  call void @Vec4_Copy(ptr noundef nonnull %60, ptr noundef %7) #12, !dbg !5405
  %79 = call ptr @EftPtcl_Create(ptr noundef nonnull %13) #12, !dbg !5406
  %80 = addrspacecast ptr %79 to ptr addrspace(271), !dbg !5407
  store ptr addrspace(271) %80, ptr %32, align 4, !dbg !5408
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 5, !dbg !5409
  %82 = load i8, ptr addrspace(271) %81, align 1, !dbg !5409
  %83 = uitofp i8 %82 to float, !dbg !5410
  %84 = call i32 @EftPtcl_SetStartDelay(ptr noundef %79, float noundef %83) #12, !dbg !5411
  %85 = load ptr addrspace(271), ptr %32, align 4, !dbg !5412
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !5413
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 6, !dbg !5414
  %88 = load i8, ptr addrspace(271) %87, align 2, !dbg !5414
  %89 = uitofp i8 %88 to float, !dbg !5415
  %90 = call i32 @EftPtcl_SetStopDelay(ptr noundef %86, float noundef %89) #12, !dbg !5416
  %91 = load ptr addrspace(271), ptr %32, align 4, !dbg !5417
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !5418
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 7, !dbg !5419
  %94 = load i8, ptr addrspace(271) %93, align 1, !dbg !5419
  %95 = uitofp i8 %94 to float, !dbg !5420
  %96 = call i32 @EftPtcl_SetLinger(ptr noundef %92, float noundef %95) #12, !dbg !5421
  %97 = load i8, ptr addrspace(271) %24, align 4, !dbg !5422
  %98 = and i8 %97, 32, !dbg !5424
  %99 = icmp eq i8 %98, 0, !dbg !5425
  br i1 %99, label %104, label %100, !dbg !5426

100:                                              ; preds = %35
  %101 = load ptr addrspace(271), ptr %32, align 4, !dbg !5427
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !5429
  %103 = call i32 @EftPtcl_SetFront(ptr noundef %102) #12, !dbg !5430
  br label %104, !dbg !5431

104:                                              ; preds = %100, %35
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 52, !dbg !5432
  %106 = load i8, ptr addrspace(271) %105, align 4, !dbg !5432
  %107 = and i8 %106, 8, !dbg !5434
  %108 = icmp eq i8 %107, 0, !dbg !5435
  br i1 %108, label %113, label %109, !dbg !5436

109:                                              ; preds = %104
  %110 = load ptr addrspace(271), ptr %32, align 4, !dbg !5437
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !5439
  %112 = call i32 @EftPtcl_SetFlag40(ptr noundef %111, i32 noundef 1) #12, !dbg !5440
  br label %113, !dbg !5441

113:                                              ; preds = %109, %104
  %114 = load ptr addrspace(271), ptr %32, align 4, !dbg !5442
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !5443
  %116 = call i32 @EftPtcl_SetType(ptr noundef %115, i32 noundef %3) #12, !dbg !5444
  %117 = load ptr addrspace(271), ptr %32, align 4, !dbg !5445
  %118 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !5446
    #dbg_value(ptr %118, !3886, !DIExpression(), !5447)
    #dbg_value(i32 %4, !3887, !DIExpression(), !5447)
    #dbg_value(i32 %3, !3888, !DIExpression(), !5447)
  %119 = icmp eq ptr %118, null, !dbg !5449
  br i1 %119, label %131, label %120, !dbg !5450

120:                                              ; preds = %113
  switch i32 %3, label %121 [
    i32 5, label %131
    i32 2, label %131
  ], !dbg !5451

121:                                              ; preds = %120
  %122 = icmp eq i32 %4, 0, !dbg !5452
  br i1 %122, label %129, label %123, !dbg !5453

123:                                              ; preds = %121
  %124 = add i32 %4, -2, !dbg !5454
  %125 = icmp ult i32 %124, 14, !dbg !5455
  %126 = shl nuw nsw i32 %4, 20, !dbg !5456
  %127 = add nsw i32 %126, -1048576, !dbg !5456
  %128 = select i1 %125, i32 %127, i32 4096, !dbg !5456
  br label %129, !dbg !5457

129:                                              ; preds = %123, %121
  %130 = phi i32 [ %128, %123 ], [ 2048, %121 ], !dbg !5458
    #dbg_value(i32 %130, !3889, !DIExpression(), !5447)
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %118, i32 noundef %130) #12, !dbg !5459
    #dbg_value(i32 0, !3889, !DIExpression(), !5447)
  br label %131, !dbg !5460

131:                                              ; preds = %113, %120, %120, %129
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !5461
  br label %132, !dbg !5462

132:                                              ; preds = %31, %131, %11
  %133 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %23, !dbg !5463
  %134 = load ptr addrspace(271), ptr %133, align 4, !dbg !5463
  %135 = icmp eq ptr addrspace(271) %134, null, !dbg !5465
  br i1 %135, label %183, label %136, !dbg !5466

136:                                              ; preds = %132
  %137 = and i32 %2, 16, !dbg !5467
  %138 = icmp eq i32 %137, 0, !dbg !5470
  br i1 %138, label %147, label %139, !dbg !5471

139:                                              ; preds = %136
  %140 = and i32 %2, 32, !dbg !5472
  %141 = icmp eq i32 %140, 0, !dbg !5475
  %142 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !5476
  br i1 %141, label %145, label %143, !dbg !5477

143:                                              ; preds = %139
  %144 = call i32 @EftPtcl_Warp(ptr noundef %142, ptr noundef nonnull %12) #12, !dbg !5478
  br label %147, !dbg !5480

145:                                              ; preds = %139
  %146 = call i32 @EftPtcl_SetPos(ptr noundef %142, ptr noundef nonnull %12) #12, !dbg !5481
  br label %147

147:                                              ; preds = %143, %145, %136
  %148 = and i32 %2, 64, !dbg !5483
  %149 = icmp eq i32 %148, 0, !dbg !5485
  br i1 %149, label %154, label %150, !dbg !5486

150:                                              ; preds = %147
  %151 = load ptr addrspace(271), ptr %133, align 4, !dbg !5487
  %152 = addrspacecast ptr addrspace(271) %151 to ptr, !dbg !5489
  %153 = call i32 @EftPtcl_SetSize(ptr noundef %152, float noundef %8) #12, !dbg !5490
  br label %154, !dbg !5491

154:                                              ; preds = %150, %147
  %155 = and i32 %2, 128, !dbg !5492
  %156 = icmp eq i32 %155, 0, !dbg !5494
  br i1 %156, label %161, label %157, !dbg !5495

157:                                              ; preds = %154
  %158 = load ptr addrspace(271), ptr %133, align 4, !dbg !5496
  %159 = addrspacecast ptr addrspace(271) %158 to ptr, !dbg !5498
  %160 = call i32 @EftPtcl_SetDir(ptr noundef %159, ptr noundef %7) #12, !dbg !5499
  br label %161, !dbg !5500

161:                                              ; preds = %157, %154
  %162 = and i32 %2, 8, !dbg !5501
  %163 = icmp eq i32 %162, 0, !dbg !5503
  br i1 %163, label %168, label %164, !dbg !5504

164:                                              ; preds = %161
  %165 = load ptr addrspace(271), ptr %133, align 4, !dbg !5505
  %166 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !5507
  %167 = call i32 @EftPtcl_Kill(ptr noundef %166) #12, !dbg !5508
  store ptr addrspace(271) null, ptr %133, align 4, !dbg !5509
  br label %183, !dbg !5510

168:                                              ; preds = %161
  %169 = and i32 %2, 2, !dbg !5511
  %170 = icmp eq i32 %169, 0, !dbg !5513
  br i1 %170, label %183, label %171, !dbg !5514

171:                                              ; preds = %168
  %172 = and i32 %2, 4, !dbg !5515
  %173 = icmp eq i32 %172, 0, !dbg !5518
  %174 = load ptr addrspace(271), ptr %133, align 4, !dbg !5519
  br i1 %173, label %179, label %175, !dbg !5520

175:                                              ; preds = %171
  %176 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !5521
  %177 = call i32 @EftPtcl_SetStopDelay(ptr noundef %176, float noundef 0.000000e+00) #12, !dbg !5523
  %178 = load ptr addrspace(271), ptr %133, align 4, !dbg !5519
  br label %179, !dbg !5524

179:                                              ; preds = %175, %171
  %180 = phi ptr addrspace(271) [ %178, %175 ], [ %174, %171 ], !dbg !5519
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !5525
  %182 = call i32 @EftPtcl_Stop(ptr noundef %181) #12, !dbg !5526
  br label %183, !dbg !5527

183:                                              ; preds = %164, %179, %168, %132
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !5528
  ret void, !dbg !5529
}

; Function Attrs: noimplicitfloat
declare !dbg !5530 dso_local ptr @EftPtcl_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5531 dso_local i32 @EftPtcl_SetStartDelay(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5532 dso_local i32 @EftPtcl_SetStopDelay(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5533 dso_local i32 @EftPtcl_SetLinger(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5534 dso_local i32 @EftPtcl_SetFront(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5535 dso_local i32 @EftPtcl_SetFlag40(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5536 dso_local i32 @EftPtcl_SetType(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5537 dso_local i32 @EftPtcl_Warp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5538 dso_local i32 @EftPtcl_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5539 dso_local i32 @EftPtcl_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5540 dso_local i32 @EftPtcl_SetDir(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5541 dso_local i32 @EftPtcl_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5542 dso_local i32 @EftPtcl_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.smax.i16(i16, i16) #11

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #11 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!423, !424, !425, !426, !427, !428, !429}
!llvm.ident = !{!430}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 337, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/build/gen/src/src/battle/eft_h.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 248, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 31)
!7 = distinct !DICompileUnit(language: DW_LANG_C89, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !9, globals: !400, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!9 = !{!10, !13, !14, !36, !137, !270, !360, !113, !142, !171, !253, !183, !41, !361, !387}
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !11, line: 13, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!12 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!13 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotNullWork", file: !16, line: 532, baseType: !17)
!16 = !DIFile(filename: "include/battle/eft_h.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotNullWork", file: !16, line: 529, size: 64, elements: !18)
!18 = !{!19, !22}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !17, file: !16, line: 530, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !21)
!21 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !17, file: !16, line: 531, baseType: !23, size: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftHSlot", file: !16, line: 129, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftHSlot", file: !16, line: 120, size: 640, elements: !26)
!26 = !{!27, !40, !42, !43, !98, !128, !132, !133}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !25, file: !16, line: 121, baseType: !28, size: 224)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftHStartArg", file: !16, line: 117, baseType: !29)
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftHStartArg", file: !16, line: 109, size: 224, elements: !30)
!30 = !{!31, !32, !33, !34, !35, !38, !39}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !29, file: !16, line: 110, baseType: !20, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !29, file: !16, line: 111, baseType: !20, size: 32, offset: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !29, file: !16, line: 112, baseType: !20, size: 32, offset: 64)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !29, file: !16, line: 113, baseType: !20, size: 32, offset: 96)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !29, file: !16, line: 114, baseType: !36, size: 32, offset: 128)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !37)
!37 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !29, file: !16, line: 115, baseType: !36, size: 32, offset: 160)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !29, file: !16, line: 116, baseType: !36, size: 32, offset: 192)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !25, file: !16, line: 122, baseType: !41, size: 32, offset: 224)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !25, file: !16, line: 123, baseType: !20, size: 32, offset: 256)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !25, file: !16, line: 124, baseType: !44, size: 32, offset: 288)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotParam", file: !16, line: 106, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotParam", file: !16, line: 65, size: 1120, elements: !47)
!47 = !{!48, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !66, !67, !68, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !92, !94, !95, !96, !97}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !46, file: !16, line: 66, baseType: !49, size: 16)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !11, line: 15, baseType: !50)
!50 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !46, file: !16, line: 67, baseType: !49, size: 16, offset: 16)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !46, file: !16, line: 68, baseType: !10, size: 8, offset: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !46, file: !16, line: 69, baseType: !10, size: 8, offset: 40)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !46, file: !16, line: 70, baseType: !10, size: 8, offset: 48)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk7", scope: !46, file: !16, line: 71, baseType: !10, size: 8, offset: 56)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !46, file: !16, line: 72, baseType: !10, size: 8, offset: 64)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "shots", scope: !46, file: !16, line: 73, baseType: !10, size: 8, offset: 72)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !46, file: !16, line: 74, baseType: !10, size: 8, offset: 80)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unkB", scope: !46, file: !16, line: 75, baseType: !10, size: 8, offset: 88)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !46, file: !16, line: 76, baseType: !10, size: 8, offset: 96)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !46, file: !16, line: 77, baseType: !10, size: 8, offset: 104)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !46, file: !16, line: 78, baseType: !63, size: 48, offset: 112)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 48, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 6)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !46, file: !16, line: 79, baseType: !10, size: 8, offset: 160)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk15", scope: !46, file: !16, line: 80, baseType: !10, size: 8, offset: 168)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !46, file: !16, line: 81, baseType: !69, size: 96, offset: 176)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 96, elements: !64)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk22", scope: !46, file: !16, line: 82, baseType: !49, size: 16, offset: 272)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !46, file: !16, line: 83, baseType: !49, size: 16, offset: 288)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk26", scope: !46, file: !16, line: 84, baseType: !49, size: 16, offset: 304)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !46, file: !16, line: 85, baseType: !20, size: 32, offset: 320)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !46, file: !16, line: 86, baseType: !36, size: 32, offset: 352)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !46, file: !16, line: 87, baseType: !36, size: 32, offset: 384)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !46, file: !16, line: 88, baseType: !36, size: 32, offset: 416)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !46, file: !16, line: 89, baseType: !36, size: 32, offset: 448)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !46, file: !16, line: 90, baseType: !20, size: 32, offset: 480)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !46, file: !16, line: 91, baseType: !49, size: 16, offset: 512)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk42", scope: !46, file: !16, line: 92, baseType: !49, size: 16, offset: 528)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "volley", scope: !46, file: !16, line: 93, baseType: !49, size: 16, offset: 544)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk46", scope: !46, file: !16, line: 94, baseType: !49, size: 16, offset: 560)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !46, file: !16, line: 95, baseType: !49, size: 16, offset: 576)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A", scope: !46, file: !16, line: 96, baseType: !49, size: 16, offset: 592)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !46, file: !16, line: 97, baseType: !36, size: 32, offset: 608)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !46, file: !16, line: 98, baseType: !36, size: 32, offset: 640)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !46, file: !16, line: 99, baseType: !36, size: 32, offset: 672)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !46, file: !16, line: 100, baseType: !89, size: 64, offset: 704)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 8)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !46, file: !16, line: 101, baseType: !93, size: 256, offset: 768)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 256, elements: !90)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !46, file: !16, line: 102, baseType: !49, size: 16, offset: 1024)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk82", scope: !46, file: !16, line: 103, baseType: !49, size: 16, offset: 1040)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !46, file: !16, line: 104, baseType: !36, size: 32, offset: 1056)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk88", scope: !46, file: !16, line: 105, baseType: !36, size: 32, offset: 1088)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !25, file: !16, line: 125, baseType: !99, size: 32, offset: 320)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftHTask", file: !16, line: 61, baseType: !101)
!101 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftHTask", file: !16, line: 49, size: 512, elements: !102)
!102 = !{!103, !106, !107, !111, !112, !115, !119, !121, !122, !126, !127}
!103 = !DIDerivedType(tag: DW_TAG_member, name: "kill", scope: !101, file: !16, line: 50, baseType: !104, size: 8)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !105)
!105 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !101, file: !16, line: 51, baseType: !104, size: 8, offset: 8)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !101, file: !16, line: 52, baseType: !108, size: 16, offset: 16)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 16, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 2)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !101, file: !16, line: 53, baseType: !20, size: 32, offset: 32)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !101, file: !16, line: 54, baseType: !113, size: 16, offset: 64)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !11, line: 16, baseType: !114)
!114 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !101, file: !16, line: 55, baseType: !116, size: 176, offset: 80)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 176, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 22)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !101, file: !16, line: 56, baseType: !120, size: 32, offset: 256)
!120 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !101, file: !16, line: 57, baseType: !120, size: 32, offset: 288)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !101, file: !16, line: 58, baseType: !123, size: 128, offset: 320)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !120, size: 128, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 4)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !101, file: !16, line: 59, baseType: !120, size: 32, offset: 448)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !101, file: !16, line: 60, baseType: !20, size: 32, offset: 480)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !25, file: !16, line: 126, baseType: !129, size: 160, offset: 352)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 160, elements: !130)
!130 = !{!131}
!131 = !DISubrange(count: 20)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !25, file: !16, line: 127, baseType: !20, size: 32, offset: 512)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !25, file: !16, line: 128, baseType: !134, size: 96, offset: 544)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 96, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 12)
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 32)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSet", file: !16, line: 324, baseType: !139)
!139 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSet", file: !16, line: 306, size: 6432, elements: !140)
!140 = !{!141, !170, !182, !214, !268, !269}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !139, file: !16, line: 307, baseType: !142, size: 32)
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !143, size: 32)
!143 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSetHead", file: !16, line: 248, baseType: !144)
!144 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSetHead", file: !16, line: 225, size: 512, elements: !145)
!145 = !{!146, !148, !149, !150, !151, !152, !153, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169}
!146 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !144, file: !16, line: 226, baseType: !147, size: 32)
!147 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !13)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "nGroups", scope: !144, file: !16, line: 227, baseType: !104, size: 8, offset: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "nParts", scope: !144, file: !16, line: 228, baseType: !104, size: 8, offset: 40)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !144, file: !16, line: 229, baseType: !104, size: 8, offset: 48)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk7", scope: !144, file: !16, line: 230, baseType: !104, size: 8, offset: 56)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !144, file: !16, line: 231, baseType: !36, size: 32, offset: 64)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !144, file: !16, line: 232, baseType: !154, size: 64, offset: 96)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 64, elements: !109)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !144, file: !16, line: 233, baseType: !36, size: 32, offset: 160)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !144, file: !16, line: 234, baseType: !36, size: 32, offset: 192)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !144, file: !16, line: 235, baseType: !36, size: 32, offset: 224)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !144, file: !16, line: 236, baseType: !104, size: 8, offset: 256)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk21", scope: !144, file: !16, line: 237, baseType: !104, size: 8, offset: 264)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk22", scope: !144, file: !16, line: 238, baseType: !104, size: 8, offset: 272)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "unk23", scope: !144, file: !16, line: 239, baseType: !108, size: 16, offset: 280)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unk25", scope: !144, file: !16, line: 240, baseType: !104, size: 8, offset: 296)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unk26", scope: !144, file: !16, line: 241, baseType: !104, size: 8, offset: 304)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "phaseMask", scope: !144, file: !16, line: 242, baseType: !104, size: 8, offset: 312)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !144, file: !16, line: 243, baseType: !36, size: 32, offset: 320)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !144, file: !16, line: 244, baseType: !36, size: 32, offset: 352)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !144, file: !16, line: 245, baseType: !154, size: 64, offset: 384)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !144, file: !16, line: 246, baseType: !36, size: 32, offset: 448)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !144, file: !16, line: 247, baseType: !36, size: 32, offset: 480)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "entries", scope: !139, file: !16, line: 308, baseType: !171, size: 32, offset: 32)
!171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !172, size: 32)
!172 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSetGroupDef", file: !16, line: 256, baseType: !173)
!173 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSetGroupDef", file: !16, line: 251, size: 256, elements: !174)
!174 = !{!175, !176, !177, !178}
!175 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !173, file: !16, line: 252, baseType: !104, size: 8)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "nParts", scope: !173, file: !16, line: 253, baseType: !104, size: 8, offset: 8)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "nRes", scope: !173, file: !16, line: 254, baseType: !104, size: 8, offset: 16)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unk3", scope: !173, file: !16, line: 255, baseType: !179, size: 232, offset: 24)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 232, elements: !180)
!180 = !{!181}
!181 = !DISubrange(count: 29)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !139, file: !16, line: 309, baseType: !183, size: 32, offset: 64)
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 32)
!184 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSetDef", file: !16, line: 281, baseType: !185)
!185 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSetDef", file: !16, line: 259, size: 512, elements: !186)
!186 = !{!187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !202, !203, !204, !205, !206, !207, !208, !209, !210}
!187 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !185, file: !16, line: 260, baseType: !104, size: 8)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !185, file: !16, line: 261, baseType: !104, size: 8, offset: 8)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !185, file: !16, line: 262, baseType: !104, size: 8, offset: 16)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unk3", scope: !185, file: !16, line: 263, baseType: !104, size: 8, offset: 24)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !185, file: !16, line: 264, baseType: !104, size: 8, offset: 32)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !185, file: !16, line: 265, baseType: !104, size: 8, offset: 40)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !185, file: !16, line: 266, baseType: !104, size: 8, offset: 48)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk7", scope: !185, file: !16, line: 267, baseType: !104, size: 8, offset: 56)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !185, file: !16, line: 268, baseType: !104, size: 8, offset: 64)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "endPhase", scope: !185, file: !16, line: 269, baseType: !104, size: 8, offset: 72)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !185, file: !16, line: 270, baseType: !104, size: 8, offset: 80)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "unkB", scope: !185, file: !16, line: 271, baseType: !199, size: 40, offset: 88)
!199 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 40, elements: !200)
!200 = !{!201}
!201 = !DISubrange(count: 5)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !185, file: !16, line: 272, baseType: !36, size: 32, offset: 128)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !185, file: !16, line: 273, baseType: !36, size: 32, offset: 160)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !185, file: !16, line: 274, baseType: !36, size: 32, offset: 192)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !185, file: !16, line: 275, baseType: !36, size: 32, offset: 224)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !185, file: !16, line: 276, baseType: !129, size: 160, offset: 256)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !185, file: !16, line: 277, baseType: !104, size: 8, offset: 416)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "unk35", scope: !185, file: !16, line: 278, baseType: !104, size: 8, offset: 424)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "unk36", scope: !185, file: !16, line: 279, baseType: !104, size: 8, offset: 432)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "unk37", scope: !185, file: !16, line: 280, baseType: !211, size: 72, offset: 440)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 72, elements: !212)
!212 = !{!213}
!213 = !DISubrange(count: 9)
!214 = !DIDerivedType(tag: DW_TAG_member, scope: !139, file: !16, line: 310, baseType: !215, size: 6272, offset: 96)
!215 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !139, file: !16, line: 310, size: 6272, elements: !216)
!216 = !{!217, !256, !260, !264}
!217 = !DIDerivedType(tag: DW_TAG_member, scope: !215, file: !16, line: 311, baseType: !218, size: 6272)
!218 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !215, file: !16, line: 311, size: 6272, elements: !219)
!219 = !{!220, !238, !242, !251, !254}
!220 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !218, file: !16, line: 312, baseType: !221, size: 2432)
!221 = !DICompositeType(tag: DW_TAG_array_type, baseType: !222, size: 2432, elements: !236)
!222 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSetGroup", file: !16, line: 292, baseType: !223)
!223 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSetGroup", file: !16, line: 283, size: 128, elements: !224)
!224 = !{!225, !226, !227, !228, !229, !230, !231, !232}
!225 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !223, file: !16, line: 284, baseType: !171, size: 32)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !223, file: !16, line: 285, baseType: !183, size: 32, offset: 32)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "firstPart", scope: !223, file: !16, line: 286, baseType: !104, size: 8, offset: 64)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "firstPair", scope: !223, file: !16, line: 287, baseType: !104, size: 8, offset: 72)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "firstRes", scope: !223, file: !16, line: 288, baseType: !104, size: 8, offset: 80)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "cat", scope: !223, file: !16, line: 289, baseType: !104, size: 8, offset: 88)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "catFirst", scope: !223, file: !16, line: 290, baseType: !104, size: 8, offset: 96)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unkD", scope: !223, file: !16, line: 291, baseType: !233, size: 24, offset: 104)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 24, elements: !234)
!234 = !{!235}
!235 = !DISubrange(count: 3)
!236 = !{!237}
!237 = !DISubrange(count: 19)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !218, file: !16, line: 313, baseType: !239, size: 1024, offset: 2432)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 1024, elements: !240)
!240 = !{!241}
!241 = !DISubrange(count: 32)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "pair", scope: !218, file: !16, line: 314, baseType: !243, size: 2560, offset: 3456)
!243 = !DICompositeType(tag: DW_TAG_array_type, baseType: !244, size: 2560, elements: !249)
!244 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSetPair", file: !16, line: 297, baseType: !245)
!245 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSetPair", file: !16, line: 294, size: 64, elements: !246)
!246 = !{!247, !248}
!247 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !245, file: !16, line: 295, baseType: !41, size: 32)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !245, file: !16, line: 296, baseType: !41, size: 32, offset: 32)
!249 = !{!250}
!250 = !DISubrange(count: 40)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "array", scope: !218, file: !16, line: 315, baseType: !252, size: 128, offset: 6016)
!252 = !DICompositeType(tag: DW_TAG_array_type, baseType: !253, size: 128, elements: !124)
!253 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !218, file: !16, line: 316, baseType: !255, size: 128, offset: 6144)
!255 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !124)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "resAt", scope: !215, file: !16, line: 318, baseType: !257, size: 3456)
!257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 3456, elements: !258)
!258 = !{!259}
!259 = !DISubrange(count: 108)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "pairAt", scope: !215, file: !16, line: 319, baseType: !261, size: 6016)
!261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !244, size: 6016, elements: !262)
!262 = !{!263}
!263 = !DISubrange(count: 94)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "countAt", scope: !215, file: !16, line: 320, baseType: !265, size: 6272)
!265 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 6272, elements: !266)
!266 = !{!267}
!267 = !DISubrange(count: 196)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !139, file: !16, line: 322, baseType: !120, size: 32, offset: 6368)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "extra", scope: !139, file: !16, line: 323, baseType: !41, size: 32, offset: 6400)
!270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !271, size: 32)
!271 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVolleyWork", file: !16, line: 526, baseType: !272)
!272 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVolleyWork", file: !16, line: 499, size: 40576, elements: !273)
!273 = !{!274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !293, !294, !295, !296, !298, !299, !323, !337, !338, !339, !354, !356, !357, !358, !359}
!274 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !272, file: !16, line: 500, baseType: !20, size: 32)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !272, file: !16, line: 501, baseType: !36, size: 32, offset: 32)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !272, file: !16, line: 502, baseType: !36, size: 32, offset: 64)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !272, file: !16, line: 503, baseType: !36, size: 32, offset: 96)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !272, file: !16, line: 504, baseType: !36, size: 32, offset: 128)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !272, file: !16, line: 505, baseType: !36, size: 32, offset: 160)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !272, file: !16, line: 506, baseType: !36, size: 32, offset: 192)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "endTime", scope: !272, file: !16, line: 507, baseType: !36, size: 32, offset: 224)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "endLimit", scope: !272, file: !16, line: 508, baseType: !36, size: 32, offset: 256)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !272, file: !16, line: 509, baseType: !134, size: 96, offset: 288)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "aim", scope: !272, file: !16, line: 510, baseType: !285, size: 128, offset: 384)
!285 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !286, line: 13, baseType: !287)
!286 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!287 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !286, line: 8, size: 128, elements: !288)
!288 = !{!289, !290, !291, !292}
!289 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !287, file: !286, line: 9, baseType: !37, size: 32)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !287, file: !286, line: 10, baseType: !37, size: 32, offset: 32)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !287, file: !286, line: 11, baseType: !37, size: 32, offset: 64)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !287, file: !286, line: 12, baseType: !37, size: 32, offset: 96)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !272, file: !16, line: 511, baseType: !285, size: 128, offset: 512)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !272, file: !16, line: 512, baseType: !285, size: 128, offset: 640)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !272, file: !16, line: 513, baseType: !285, size: 128, offset: 768)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !272, file: !16, line: 514, baseType: !297, size: 256, offset: 896)
!297 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 256, elements: !240)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !272, file: !16, line: 515, baseType: !23, size: 32, offset: 1152)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !272, file: !16, line: 516, baseType: !300, size: 5728, offset: 1184)
!300 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSetState", file: !16, line: 341, baseType: !301)
!301 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSetState", file: !16, line: 327, size: 5728, elements: !302)
!302 = !{!303, !306, !308, !310, !314, !315, !316, !317, !318, !319, !320, !321, !322}
!303 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !301, file: !16, line: 328, baseType: !304, size: 2560)
!304 = !DICompositeType(tag: DW_TAG_array_type, baseType: !120, size: 2560, elements: !305)
!305 = !{!110, !250}
!306 = !DIDerivedType(tag: DW_TAG_member, name: "flag", scope: !301, file: !16, line: 329, baseType: !307, size: 320, offset: 2560)
!307 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 320, elements: !249)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !301, file: !16, line: 330, baseType: !309, size: 1280, offset: 2880)
!309 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 1280, elements: !249)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "unk208", scope: !301, file: !16, line: 331, baseType: !311, size: 1280, offset: 4160)
!311 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 1280, elements: !312)
!312 = !{!313}
!313 = !DISubrange(count: 160)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "unk2A8", scope: !301, file: !16, line: 332, baseType: !36, size: 32, offset: 5440)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unk2AC", scope: !301, file: !16, line: 333, baseType: !36, size: 32, offset: 5472)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "unk2B0", scope: !301, file: !16, line: 334, baseType: !36, size: 32, offset: 5504)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "unk2B4", scope: !301, file: !16, line: 335, baseType: !36, size: 32, offset: 5536)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "unk2B8", scope: !301, file: !16, line: 336, baseType: !36, size: 32, offset: 5568)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "unk2BC", scope: !301, file: !16, line: 337, baseType: !36, size: 32, offset: 5600)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C0", scope: !301, file: !16, line: 338, baseType: !36, size: 32, offset: 5632)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C4", scope: !301, file: !16, line: 339, baseType: !36, size: 32, offset: 5664)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !301, file: !16, line: 340, baseType: !120, size: 32, offset: 5696)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !272, file: !16, line: 517, baseType: !324, size: 4736, align: 64, offset: 6912)
!324 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVolleyPose", file: !16, line: 455, baseType: !325)
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVolleyPose", file: !16, line: 447, size: 4736, align: 64, elements: !326)
!326 = !{!327, !328, !329, !330, !331, !332, !333}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !325, file: !16, line: 448, baseType: !297, size: 256)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !325, file: !16, line: 449, baseType: !285, size: 128, offset: 256)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !325, file: !16, line: 450, baseType: !297, size: 256, offset: 384)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !325, file: !16, line: 451, baseType: !20, size: 32, offset: 640)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !325, file: !16, line: 452, baseType: !134, size: 96, offset: 672)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "nodePos", scope: !325, file: !16, line: 453, baseType: !285, size: 128, offset: 768)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !325, file: !16, line: 454, baseType: !334, size: 3840, offset: 896)
!334 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 3840, elements: !335)
!335 = !{!336}
!336 = !DISubrange(count: 480)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !272, file: !16, line: 518, baseType: !137, size: 32, offset: 11648)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "unk5B4", scope: !272, file: !16, line: 519, baseType: !134, size: 96, offset: 11680)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "shot", scope: !272, file: !16, line: 520, baseType: !340, size: 19200, offset: 11776)
!340 = !DICompositeType(tag: DW_TAG_array_type, baseType: !341, size: 19200, elements: !352)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVolleyShot", file: !16, line: 466, baseType: !342)
!342 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVolleyShot", file: !16, line: 457, size: 640, elements: !343)
!343 = !{!344, !345, !346, !347, !348, !349, !350, !351}
!344 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !342, file: !16, line: 458, baseType: !285, size: 128)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !342, file: !16, line: 459, baseType: !285, size: 128, offset: 128)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !342, file: !16, line: 460, baseType: !285, size: 128, offset: 256)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !342, file: !16, line: 461, baseType: !285, size: 128, offset: 384)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !342, file: !16, line: 462, baseType: !20, size: 32, offset: 512)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !342, file: !16, line: 463, baseType: !36, size: 32, offset: 544)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !342, file: !16, line: 464, baseType: !120, size: 32, offset: 576)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !342, file: !16, line: 465, baseType: !20, size: 32, offset: 608)
!352 = !{!353}
!353 = !DISubrange(count: 30)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "shotPose", scope: !272, file: !16, line: 521, baseType: !355, size: 9472, align: 64, offset: 30976)
!355 = !DICompositeType(tag: DW_TAG_array_type, baseType: !324, size: 9472, align: 64, elements: !109)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "fired", scope: !272, file: !16, line: 522, baseType: !20, size: 32, offset: 40448)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "volleys", scope: !272, file: !16, line: 523, baseType: !20, size: 32, offset: 40480)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C8", scope: !272, file: !16, line: 524, baseType: !20, size: 32, offset: 40512)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "unk13CC", scope: !272, file: !16, line: 525, baseType: !20, size: 32, offset: 40544)
!360 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !285, size: 32)
!361 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !362, size: 32)
!362 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitLightArg", file: !16, line: 387, baseType: !363)
!363 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitLightArg", file: !16, line: 371, size: 768, elements: !364)
!364 = !{!365, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386}
!365 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !363, file: !16, line: 372, baseType: !366, size: 128, align: 128)
!366 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4Q", file: !16, line: 368, baseType: !367)
!367 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4Q", file: !16, line: 366, size: 128, align: 128, elements: !368)
!368 = !{!369, !370, !371, !372}
!369 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !367, file: !16, line: 367, baseType: !36, size: 32)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !367, file: !16, line: 367, baseType: !36, size: 32, offset: 32)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !367, file: !16, line: 367, baseType: !36, size: 32, offset: 64)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !367, file: !16, line: 367, baseType: !36, size: 32, offset: 96)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !363, file: !16, line: 373, baseType: !255, size: 128, offset: 128)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !363, file: !16, line: 374, baseType: !36, size: 32, offset: 256)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !363, file: !16, line: 375, baseType: !36, size: 32, offset: 288)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !363, file: !16, line: 376, baseType: !36, size: 32, offset: 320)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !363, file: !16, line: 377, baseType: !36, size: 32, offset: 352)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !363, file: !16, line: 378, baseType: !36, size: 32, offset: 384)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !363, file: !16, line: 379, baseType: !20, size: 32, offset: 416)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !363, file: !16, line: 380, baseType: !20, size: 32, offset: 448)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !363, file: !16, line: 381, baseType: !20, size: 32, offset: 480)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !363, file: !16, line: 382, baseType: !20, size: 32, offset: 512)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !363, file: !16, line: 383, baseType: !20, size: 32, offset: 544)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !363, file: !16, line: 384, baseType: !20, size: 32, offset: 576)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !363, file: !16, line: 385, baseType: !20, size: 32, offset: 608)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !363, file: !16, line: 386, baseType: !20, size: 32, offset: 640)
!387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !388, size: 32)
!388 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitArgA", file: !16, line: 411, baseType: !389)
!389 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitArgA", file: !16, line: 401, size: 512, elements: !390)
!390 = !{!391, !392, !393, !394, !395, !396, !397, !398, !399}
!391 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !389, file: !16, line: 402, baseType: !366, size: 128, align: 128)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !389, file: !16, line: 403, baseType: !366, size: 128, align: 128, offset: 128)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !389, file: !16, line: 404, baseType: !20, size: 32, offset: 256)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !389, file: !16, line: 405, baseType: !20, size: 32, offset: 288)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !389, file: !16, line: 406, baseType: !36, size: 32, offset: 320)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !389, file: !16, line: 407, baseType: !36, size: 32, offset: 352)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !389, file: !16, line: 408, baseType: !253, size: 32, offset: 384)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !389, file: !16, line: 409, baseType: !41, size: 32, offset: 416)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !389, file: !16, line: 410, baseType: !41, size: 32, offset: 448)
!400 = !{!0, !401}
!401 = !DIGlobalVariableExpression(var: !402, expr: !DIExpression())
!402 = distinct !DIGlobalVariable(name: "profiles", scope: !403, file: !2, line: 1890, type: !415, isLocal: true, isDefinition: true)
!403 = distinct !DISubprogram(name: "terrain_sphere_emitter", scope: !2, file: !2, line: 1884, type: !404, scopeLine: 1884, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !407, keyInstructions: true)
!404 = !DISubroutineType(types: !405)
!405 = !{!21, !406, !20, !20}
!406 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 64)
!407 = !{!408, !409, !410, !411, !414}
!408 = !DILocalVariable(name: "set", arg: 1, scope: !403, file: !2, line: 1884, type: !406)
!409 = !DILocalVariable(name: "actor", arg: 2, scope: !403, file: !2, line: 1884, type: !20)
!410 = !DILocalVariable(name: "emitter", arg: 3, scope: !403, file: !2, line: 1884, type: !20)
!411 = !DILocalVariable(name: "owner", scope: !403, file: !2, line: 1894, type: !412)
!412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !413, size: 32)
!413 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!414 = !DILocalVariable(name: "i", scope: !403, file: !2, line: 1895, type: !13)
!415 = !DICompositeType(tag: DW_TAG_array_type, baseType: !416, size: 96, elements: !109)
!416 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !417)
!417 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !403, file: !2, line: 1885, size: 48, elements: !418)
!418 = !{!419, !420, !421, !422}
!419 = !DIDerivedType(tag: DW_TAG_member, name: "technique", scope: !417, file: !2, line: 1886, baseType: !49, size: 16)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !417, file: !2, line: 1887, baseType: !104, size: 8, offset: 16)
!421 = !DIDerivedType(tag: DW_TAG_member, name: "effectType", scope: !417, file: !2, line: 1888, baseType: !104, size: 8, offset: 24)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "emitter", scope: !417, file: !2, line: 1889, baseType: !104, size: 8, offset: 32)
!423 = !{i32 7, !"Dwarf Version", i32 4}
!424 = !{i32 2, !"Debug Info Version", i32 3}
!425 = !{i32 1, !"wchar_size", i32 2}
!426 = !{i32 8, !"PIC Level", i32 2}
!427 = !{i32 7, !"uwtable", i32 2}
!428 = !{i32 1, !"MaxTLSAlign", i32 65536}
!429 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!430 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!431 = distinct !DISubprogram(name: "EftShot_BuildParam", scope: !2, file: !2, line: 134, type: !432, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !435, keyInstructions: true)
!432 = !DISubroutineType(types: !433)
!433 = !{null, !20, !20, !434, !20}
!434 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!435 = !{!436, !437, !438, !439, !440, !441, !479, !480, !533}
!436 = !DILocalVariable(name: "chr", arg: 1, scope: !431, file: !2, line: 134, type: !20)
!437 = !DILocalVariable(name: "slot", arg: 2, scope: !431, file: !2, line: 134, type: !20)
!438 = !DILocalVariable(name: "p", arg: 3, scope: !431, file: !2, line: 134, type: !434)
!439 = !DILocalVariable(name: "blank", arg: 4, scope: !431, file: !2, line: 134, type: !20)
!440 = !DILocalVariable(name: "i", scope: !431, file: !2, line: 135, type: !20)
!441 = !DILocalVariable(name: "d", scope: !442, file: !2, line: 188, type: !445)
!442 = distinct !DILexicalBlock(scope: !443, file: !2, line: 187, column: 26)
!443 = distinct !DILexicalBlock(scope: !444, file: !2, line: 187, column: 16)
!444 = distinct !DILexicalBlock(scope: !431, file: !2, line: 138, column: 9)
!445 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !446, size: 32)
!446 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSkillSrc", file: !16, line: 179, baseType: !447)
!447 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSkillSrc", file: !16, line: 155, size: 928, elements: !448)
!448 = !{!449, !451, !452, !454, !455, !456, !457, !458, !459, !460, !461, !462, !463, !464, !465, !466, !467, !470, !471, !472, !473, !477, !478}
!449 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !447, file: !16, line: 156, baseType: !450, size: 64)
!450 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 64, elements: !109)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !447, file: !16, line: 157, baseType: !450, size: 64, offset: 64)
!452 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !447, file: !16, line: 158, baseType: !453, size: 32, offset: 128)
!453 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 32, elements: !109)
!454 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !447, file: !16, line: 159, baseType: !453, size: 32, offset: 160)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !447, file: !16, line: 160, baseType: !154, size: 64, offset: 192)
!456 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !447, file: !16, line: 161, baseType: !154, size: 64, offset: 256)
!457 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !447, file: !16, line: 162, baseType: !154, size: 64, offset: 320)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !447, file: !16, line: 163, baseType: !154, size: 64, offset: 384)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !447, file: !16, line: 164, baseType: !108, size: 16, offset: 448)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "unk3A", scope: !447, file: !16, line: 165, baseType: !108, size: 16, offset: 464)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !447, file: !16, line: 166, baseType: !108, size: 16, offset: 480)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "unk3E", scope: !447, file: !16, line: 167, baseType: !108, size: 16, offset: 496)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !447, file: !16, line: 168, baseType: !108, size: 16, offset: 512)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "unk42", scope: !447, file: !16, line: 169, baseType: !108, size: 16, offset: 528)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !447, file: !16, line: 170, baseType: !108, size: 16, offset: 544)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "unk46", scope: !447, file: !16, line: 171, baseType: !108, size: 16, offset: 560)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !447, file: !16, line: 172, baseType: !468, size: 96, offset: 576)
!468 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 96, elements: !469)
!469 = !{!65, !110}
!470 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !447, file: !16, line: 173, baseType: !468, size: 96, offset: 672)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !447, file: !16, line: 174, baseType: !108, size: 16, offset: 768)
!472 = !DIDerivedType(tag: DW_TAG_member, name: "unk62", scope: !447, file: !16, line: 175, baseType: !108, size: 16, offset: 784)
!473 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !447, file: !16, line: 176, baseType: !474, size: 80, offset: 800)
!474 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 80, elements: !475)
!475 = !{!476}
!476 = !DISubrange(count: 10)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "unk6E", scope: !447, file: !16, line: 177, baseType: !108, size: 16, offset: 880)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !447, file: !16, line: 178, baseType: !108, size: 16, offset: 896)
!479 = !DILocalVariable(name: "n", scope: !442, file: !2, line: 189, type: !20)
!480 = !DILocalVariable(name: "d", scope: !481, file: !2, line: 240, type: !482)
!481 = distinct !DILexicalBlock(scope: !443, file: !2, line: 239, column: 12)
!482 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !483, size: 32)
!483 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSuperSrc", file: !16, line: 217, baseType: !484)
!484 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSuperSrc", file: !16, line: 181, size: 4352, elements: !485)
!485 = !{!486, !488, !489, !491, !492, !494, !495, !496, !497, !498, !499, !500, !501, !502, !503, !504, !505, !506, !507, !508, !509, !510, !513, !516, !517, !519, !520, !521, !522, !523, !525, !526, !527, !528, !532}
!486 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !484, file: !16, line: 182, baseType: !487, size: 96)
!487 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 96, elements: !234)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !484, file: !16, line: 183, baseType: !487, size: 96, offset: 96)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !484, file: !16, line: 184, baseType: !490, size: 48, offset: 192)
!490 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 48, elements: !234)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "unk1E", scope: !484, file: !16, line: 185, baseType: !490, size: 48, offset: 240)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !484, file: !16, line: 186, baseType: !493, size: 96, offset: 288)
!493 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 96, elements: !234)
!494 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !484, file: !16, line: 187, baseType: !493, size: 96, offset: 384)
!495 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !484, file: !16, line: 188, baseType: !493, size: 96, offset: 480)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !484, file: !16, line: 189, baseType: !493, size: 96, offset: 576)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !484, file: !16, line: 190, baseType: !493, size: 96, offset: 672)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !484, file: !16, line: 191, baseType: !493, size: 96, offset: 768)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !484, file: !16, line: 192, baseType: !493, size: 96, offset: 864)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !484, file: !16, line: 193, baseType: !493, size: 96, offset: 960)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !484, file: !16, line: 194, baseType: !493, size: 96, offset: 1056)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !484, file: !16, line: 195, baseType: !233, size: 24, offset: 1152)
!503 = !DIDerivedType(tag: DW_TAG_member, name: "unk93", scope: !484, file: !16, line: 196, baseType: !233, size: 24, offset: 1176)
!504 = !DIDerivedType(tag: DW_TAG_member, name: "unk96", scope: !484, file: !16, line: 197, baseType: !233, size: 24, offset: 1200)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "unk99", scope: !484, file: !16, line: 198, baseType: !233, size: 24, offset: 1224)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !484, file: !16, line: 199, baseType: !233, size: 24, offset: 1248)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "unk9F", scope: !484, file: !16, line: 200, baseType: !233, size: 24, offset: 1272)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "unkA2", scope: !484, file: !16, line: 201, baseType: !233, size: 24, offset: 1296)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "unkA5", scope: !484, file: !16, line: 202, baseType: !233, size: 24, offset: 1320)
!510 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !484, file: !16, line: 203, baseType: !511, size: 144, offset: 1344)
!511 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 144, elements: !512)
!512 = !{!65, !235}
!513 = !DIDerivedType(tag: DW_TAG_member, name: "unkBA", scope: !484, file: !16, line: 204, baseType: !514, size: 192, offset: 1488)
!514 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 192, elements: !515)
!515 = !{!91, !235}
!516 = !DIDerivedType(tag: DW_TAG_member, name: "unkD2", scope: !484, file: !16, line: 205, baseType: !108, size: 16, offset: 1680)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "unkD4", scope: !484, file: !16, line: 206, baseType: !518, size: 768, offset: 1696)
!518 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 768, elements: !515)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "unk134", scope: !484, file: !16, line: 207, baseType: !233, size: 24, offset: 2464)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "unk137", scope: !484, file: !16, line: 208, baseType: !104, size: 8, offset: 2488)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !484, file: !16, line: 209, baseType: !233, size: 24, offset: 2496)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "unk13B", scope: !484, file: !16, line: 210, baseType: !233, size: 24, offset: 2520)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "unk13E", scope: !484, file: !16, line: 211, baseType: !524, size: 240, offset: 2544)
!524 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 240, elements: !352)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "unk15C", scope: !484, file: !16, line: 212, baseType: !233, size: 24, offset: 2784)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "unk15F", scope: !484, file: !16, line: 213, baseType: !233, size: 24, offset: 2808)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "unk162", scope: !484, file: !16, line: 214, baseType: !233, size: 24, offset: 2832)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "unk165", scope: !484, file: !16, line: 215, baseType: !529, size: 1400, offset: 2856)
!529 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 1400, elements: !530)
!530 = !{!531}
!531 = !DISubrange(count: 175)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "unk214", scope: !484, file: !16, line: 216, baseType: !493, size: 96, offset: 4256)
!533 = !DILocalVariable(name: "n", scope: !481, file: !2, line: 241, type: !20)
!534 = !DILocation(line: 0, scope: !431)
!535 = !DILocation(line: 137, column: 5, scope: !431)
!536 = !DILocation(line: 138, column: 9, scope: !444, atomGroup: 1, atomRank: 2)
!537 = !DILocation(line: 138, column: 9, scope: !444, atomGroup: 1, atomRank: 1)
!538 = !DILocation(line: 139, column: 15, scope: !539, atomGroup: 2, atomRank: 1)
!539 = distinct !DILexicalBlock(scope: !444, file: !2, line: 138, column: 16)
!540 = !DILocation(line: 140, column: 12, scope: !539)
!541 = !DILocation(line: 140, column: 17, scope: !539, atomGroup: 3, atomRank: 1)
!542 = !DILocation(line: 141, column: 12, scope: !539)
!543 = !DILocation(line: 141, column: 17, scope: !539, atomGroup: 4, atomRank: 1)
!544 = !DILocation(line: 142, column: 12, scope: !539)
!545 = !DILocation(line: 142, column: 17, scope: !539, atomGroup: 5, atomRank: 1)
!546 = !DILocation(line: 143, column: 12, scope: !539)
!547 = !DILocation(line: 143, column: 17, scope: !539, atomGroup: 6, atomRank: 1)
!548 = !DILocation(line: 144, column: 12, scope: !539)
!549 = !DILocation(line: 144, column: 17, scope: !539, atomGroup: 7, atomRank: 1)
!550 = !DILocation(line: 145, column: 12, scope: !539)
!551 = !DILocation(line: 145, column: 17, scope: !539, atomGroup: 8, atomRank: 1)
!552 = !DILocation(line: 146, column: 12, scope: !539)
!553 = !DILocation(line: 146, column: 18, scope: !539, atomGroup: 9, atomRank: 1)
!554 = !DILocation(line: 147, column: 12, scope: !539)
!555 = !DILocation(line: 147, column: 17, scope: !539, atomGroup: 10, atomRank: 1)
!556 = !DILocation(line: 148, column: 12, scope: !539)
!557 = !DILocation(line: 148, column: 17, scope: !539, atomGroup: 11, atomRank: 1)
!558 = !DILocation(line: 149, column: 12, scope: !539)
!559 = !DILocation(line: 149, column: 17, scope: !539, atomGroup: 12, atomRank: 1)
!560 = !DILocation(line: 150, column: 12, scope: !539)
!561 = !DILocation(line: 150, column: 17, scope: !539, atomGroup: 13, atomRank: 1)
!562 = !DILocation(line: 151, column: 12, scope: !539)
!563 = !DILocation(line: 151, column: 20, scope: !539, atomGroup: 14, atomRank: 1)
!564 = !DILocation(line: 152, column: 9, scope: !539)
!565 = !DILocation(line: 152, column: 20, scope: !539, atomGroup: 15, atomRank: 1)
!566 = !DILocation(line: 153, column: 9, scope: !539)
!567 = !DILocation(line: 153, column: 20, scope: !539, atomGroup: 16, atomRank: 1)
!568 = !DILocation(line: 154, column: 9, scope: !539)
!569 = !DILocation(line: 154, column: 20, scope: !539, atomGroup: 17, atomRank: 1)
!570 = !DILocation(line: 155, column: 9, scope: !539)
!571 = !DILocation(line: 155, column: 20, scope: !539, atomGroup: 18, atomRank: 1)
!572 = !DILocation(line: 156, column: 9, scope: !539)
!573 = !DILocation(line: 156, column: 20, scope: !539, atomGroup: 19, atomRank: 1)
!574 = !DILocation(line: 157, column: 12, scope: !539)
!575 = !DILocation(line: 157, column: 21, scope: !539, atomGroup: 20, atomRank: 1)
!576 = !DILocation(line: 158, column: 9, scope: !539)
!577 = !DILocation(line: 158, column: 21, scope: !539, atomGroup: 21, atomRank: 1)
!578 = !DILocation(line: 159, column: 9, scope: !539)
!579 = !DILocation(line: 159, column: 21, scope: !539, atomGroup: 22, atomRank: 1)
!580 = !DILocation(line: 160, column: 9, scope: !539)
!581 = !DILocation(line: 160, column: 21, scope: !539, atomGroup: 23, atomRank: 1)
!582 = !DILocation(line: 161, column: 9, scope: !539)
!583 = !DILocation(line: 161, column: 21, scope: !539, atomGroup: 24, atomRank: 1)
!584 = !DILocation(line: 162, column: 9, scope: !539)
!585 = !DILocation(line: 162, column: 21, scope: !539, atomGroup: 25, atomRank: 1)
!586 = !DILocation(line: 163, column: 12, scope: !539)
!587 = !DILocation(line: 163, column: 18, scope: !539, atomGroup: 26, atomRank: 1)
!588 = !DILocation(line: 164, column: 12, scope: !539)
!589 = !DILocation(line: 164, column: 18, scope: !539, atomGroup: 27, atomRank: 1)
!590 = !DILocation(line: 165, column: 12, scope: !539)
!591 = !DILocation(line: 165, column: 17, scope: !539, atomGroup: 28, atomRank: 1)
!592 = !DILocation(line: 166, column: 12, scope: !539)
!593 = !DILocation(line: 166, column: 18, scope: !539, atomGroup: 29, atomRank: 1)
!594 = !DILocation(line: 167, column: 12, scope: !539)
!595 = !DILocation(line: 167, column: 18, scope: !539, atomGroup: 30, atomRank: 1)
!596 = !DILocation(line: 168, column: 12, scope: !539)
!597 = !DILocation(line: 168, column: 18, scope: !539, atomGroup: 31, atomRank: 1)
!598 = !DILocation(line: 169, column: 12, scope: !539)
!599 = !DILocation(line: 169, column: 18, scope: !539, atomGroup: 32, atomRank: 1)
!600 = !DILocation(line: 170, column: 12, scope: !539)
!601 = !DILocation(line: 170, column: 18, scope: !539, atomGroup: 33, atomRank: 1)
!602 = !DILocation(line: 171, column: 12, scope: !539)
!603 = !DILocation(line: 171, column: 18, scope: !539, atomGroup: 34, atomRank: 1)
!604 = !DILocation(line: 172, column: 12, scope: !539)
!605 = !DILocation(line: 172, column: 18, scope: !539, atomGroup: 35, atomRank: 1)
!606 = !DILocation(line: 173, column: 12, scope: !539)
!607 = !DILocation(line: 173, column: 19, scope: !539, atomGroup: 36, atomRank: 1)
!608 = !DILocation(line: 174, column: 12, scope: !539)
!609 = !DILocation(line: 174, column: 18, scope: !539, atomGroup: 37, atomRank: 1)
!610 = !DILocation(line: 175, column: 12, scope: !539)
!611 = !DILocation(line: 175, column: 18, scope: !539, atomGroup: 38, atomRank: 1)
!612 = !DILocation(line: 176, column: 12, scope: !539)
!613 = !DILocation(line: 176, column: 18, scope: !539, atomGroup: 39, atomRank: 1)
!614 = !DILocation(line: 177, column: 12, scope: !539)
!615 = !DILocation(line: 177, column: 18, scope: !539, atomGroup: 40, atomRank: 1)
!616 = !DILocation(line: 178, column: 12, scope: !539)
!617 = !DILocation(line: 178, column: 18, scope: !539, atomGroup: 41, atomRank: 1)
!618 = !DILocation(line: 179, column: 12, scope: !539)
!619 = !DILocation(line: 179, column: 18, scope: !539, atomGroup: 42, atomRank: 1)
!620 = !DILocation(line: 181, column: 25, scope: !621, atomGroup: 46, atomRank: 1)
!621 = distinct !DILexicalBlock(scope: !622, file: !2, line: 180, column: 33)
!622 = distinct !DILexicalBlock(scope: !539, file: !2, line: 180, column: 9)
!623 = !DILocation(line: 182, column: 25, scope: !621, atomGroup: 47, atomRank: 1)
!624 = !DILocation(line: 181, column: 13, scope: !621)
!625 = !DILocation(line: 181, column: 25, scope: !621, atomGroup: 167, atomRank: 1)
!626 = !DILocation(line: 182, column: 13, scope: !621)
!627 = !DILocation(line: 182, column: 25, scope: !621, atomGroup: 168, atomRank: 1)
!628 = !DILocation(line: 181, column: 25, scope: !621, atomGroup: 172, atomRank: 1)
!629 = !DILocation(line: 182, column: 25, scope: !621, atomGroup: 173, atomRank: 1)
!630 = !DILocation(line: 181, column: 25, scope: !621, atomGroup: 177, atomRank: 1)
!631 = !DILocation(line: 182, column: 25, scope: !621, atomGroup: 178, atomRank: 1)
!632 = !DILocation(line: 181, column: 25, scope: !621, atomGroup: 182, atomRank: 1)
!633 = !DILocation(line: 182, column: 25, scope: !621, atomGroup: 183, atomRank: 1)
!634 = !DILocation(line: 181, column: 25, scope: !621, atomGroup: 187, atomRank: 1)
!635 = !DILocation(line: 182, column: 25, scope: !621, atomGroup: 188, atomRank: 1)
!636 = !DILocation(line: 181, column: 25, scope: !621, atomGroup: 192, atomRank: 1)
!637 = !DILocation(line: 182, column: 25, scope: !621, atomGroup: 193, atomRank: 1)
!638 = !DILocation(line: 181, column: 25, scope: !621, atomGroup: 197, atomRank: 1)
!639 = !DILocation(line: 182, column: 25, scope: !621, atomGroup: 198, atomRank: 1)
!640 = !DILocation(line: 184, column: 12, scope: !539)
!641 = !DILocation(line: 184, column: 18, scope: !539, atomGroup: 50, atomRank: 1)
!642 = !DILocation(line: 185, column: 12, scope: !539)
!643 = !DILocation(line: 185, column: 18, scope: !539, atomGroup: 51, atomRank: 1)
!644 = !DILocation(line: 186, column: 12, scope: !539)
!645 = !DILocation(line: 186, column: 18, scope: !539, atomGroup: 52, atomRank: 1)
!646 = !DILocation(line: 187, column: 5, scope: !539)
!647 = !DILocation(line: 187, column: 21, scope: !443, atomGroup: 53, atomRank: 2)
!648 = !DILocation(line: 187, column: 21, scope: !443, atomGroup: 53, atomRank: 1)
!649 = !DILocation(line: 188, column: 42, scope: !442, atomGroup: 54, atomRank: 3)
!650 = !DILocation(line: 188, column: 42, scope: !442, atomGroup: 54, atomRank: 2)
!651 = !DILocation(line: 0, scope: !442)
!652 = !DILocation(line: 191, column: 20, scope: !442)
!653 = !DILocation(line: 191, column: 17, scope: !442)
!654 = !DILocation(line: 191, column: 17, scope: !442, atomGroup: 56, atomRank: 2)
!655 = !DILocation(line: 191, column: 15, scope: !442, atomGroup: 56, atomRank: 1)
!656 = !DILocation(line: 192, column: 22, scope: !442)
!657 = !DILocation(line: 192, column: 19, scope: !442)
!658 = !DILocation(line: 192, column: 19, scope: !442, atomGroup: 57, atomRank: 2)
!659 = !DILocation(line: 192, column: 12, scope: !442)
!660 = !DILocation(line: 192, column: 17, scope: !442, atomGroup: 57, atomRank: 1)
!661 = !DILocation(line: 193, column: 12, scope: !442)
!662 = !DILocation(line: 193, column: 17, scope: !442, atomGroup: 58, atomRank: 1)
!663 = !DILocation(line: 194, column: 22, scope: !442)
!664 = !DILocation(line: 194, column: 19, scope: !442)
!665 = !DILocation(line: 194, column: 19, scope: !442, atomGroup: 59, atomRank: 2)
!666 = !DILocation(line: 194, column: 12, scope: !442)
!667 = !DILocation(line: 194, column: 17, scope: !442, atomGroup: 59, atomRank: 1)
!668 = !DILocation(line: 195, column: 22, scope: !442)
!669 = !DILocation(line: 195, column: 19, scope: !442)
!670 = !DILocation(line: 195, column: 19, scope: !442, atomGroup: 60, atomRank: 2)
!671 = !DILocation(line: 195, column: 12, scope: !442)
!672 = !DILocation(line: 195, column: 17, scope: !442, atomGroup: 60, atomRank: 1)
!673 = !DILocation(line: 196, column: 12, scope: !442)
!674 = !DILocation(line: 196, column: 17, scope: !442, atomGroup: 61, atomRank: 1)
!675 = !DILocation(line: 197, column: 22, scope: !442)
!676 = !DILocation(line: 197, column: 19, scope: !442)
!677 = !DILocation(line: 197, column: 19, scope: !442, atomGroup: 62, atomRank: 2)
!678 = !DILocation(line: 197, column: 12, scope: !442)
!679 = !DILocation(line: 197, column: 17, scope: !442, atomGroup: 62, atomRank: 1)
!680 = !DILocation(line: 198, column: 23, scope: !442)
!681 = !DILocation(line: 198, column: 20, scope: !442)
!682 = !DILocation(line: 198, column: 20, scope: !442, atomGroup: 63, atomRank: 2)
!683 = !DILocation(line: 198, column: 12, scope: !442)
!684 = !DILocation(line: 198, column: 18, scope: !442, atomGroup: 63, atomRank: 1)
!685 = !DILocation(line: 199, column: 22, scope: !442)
!686 = !DILocation(line: 199, column: 19, scope: !442)
!687 = !DILocation(line: 199, column: 19, scope: !442, atomGroup: 64, atomRank: 2)
!688 = !DILocation(line: 199, column: 12, scope: !442)
!689 = !DILocation(line: 199, column: 17, scope: !442, atomGroup: 64, atomRank: 1)
!690 = !DILocation(line: 200, column: 22, scope: !442)
!691 = !DILocation(line: 200, column: 19, scope: !442)
!692 = !DILocation(line: 200, column: 19, scope: !442, atomGroup: 65, atomRank: 2)
!693 = !DILocation(line: 200, column: 12, scope: !442)
!694 = !DILocation(line: 200, column: 17, scope: !442, atomGroup: 65, atomRank: 1)
!695 = !DILocation(line: 201, column: 12, scope: !442)
!696 = !DILocation(line: 201, column: 17, scope: !442, atomGroup: 66, atomRank: 1)
!697 = !DILocation(line: 202, column: 22, scope: !442)
!698 = !DILocation(line: 202, column: 19, scope: !442)
!699 = !DILocation(line: 202, column: 19, scope: !442, atomGroup: 67, atomRank: 2)
!700 = !DILocation(line: 202, column: 12, scope: !442)
!701 = !DILocation(line: 202, column: 17, scope: !442, atomGroup: 67, atomRank: 1)
!702 = !DILocation(line: 203, column: 25, scope: !442)
!703 = !DILocation(line: 203, column: 22, scope: !442)
!704 = !DILocation(line: 203, column: 22, scope: !442, atomGroup: 68, atomRank: 2)
!705 = !DILocation(line: 203, column: 12, scope: !442)
!706 = !DILocation(line: 203, column: 20, scope: !442, atomGroup: 68, atomRank: 1)
!707 = !DILocation(line: 204, column: 22, scope: !442)
!708 = !DILocation(line: 204, column: 22, scope: !442, atomGroup: 69, atomRank: 2)
!709 = !DILocation(line: 204, column: 9, scope: !442)
!710 = !DILocation(line: 204, column: 20, scope: !442, atomGroup: 69, atomRank: 1)
!711 = !DILocation(line: 205, column: 22, scope: !442)
!712 = !DILocation(line: 205, column: 22, scope: !442, atomGroup: 70, atomRank: 2)
!713 = !DILocation(line: 205, column: 9, scope: !442)
!714 = !DILocation(line: 205, column: 20, scope: !442, atomGroup: 70, atomRank: 1)
!715 = !DILocation(line: 206, column: 22, scope: !442)
!716 = !DILocation(line: 206, column: 22, scope: !442, atomGroup: 71, atomRank: 2)
!717 = !DILocation(line: 206, column: 9, scope: !442)
!718 = !DILocation(line: 206, column: 20, scope: !442, atomGroup: 71, atomRank: 1)
!719 = !DILocation(line: 207, column: 22, scope: !442)
!720 = !DILocation(line: 207, column: 22, scope: !442, atomGroup: 72, atomRank: 2)
!721 = !DILocation(line: 207, column: 9, scope: !442)
!722 = !DILocation(line: 207, column: 20, scope: !442, atomGroup: 72, atomRank: 1)
!723 = !DILocation(line: 208, column: 22, scope: !442)
!724 = !DILocation(line: 208, column: 22, scope: !442, atomGroup: 73, atomRank: 2)
!725 = !DILocation(line: 208, column: 9, scope: !442)
!726 = !DILocation(line: 208, column: 20, scope: !442, atomGroup: 73, atomRank: 1)
!727 = !DILocation(line: 209, column: 30, scope: !442)
!728 = !DILocation(line: 209, column: 27, scope: !442)
!729 = !DILocation(line: 209, column: 27, scope: !442, atomGroup: 74, atomRank: 3)
!730 = !DILocation(line: 209, column: 23, scope: !442, atomGroup: 74, atomRank: 2)
!731 = !DILocation(line: 209, column: 12, scope: !442)
!732 = !DILocation(line: 209, column: 21, scope: !442, atomGroup: 74, atomRank: 1)
!733 = !DILocation(line: 210, column: 27, scope: !442)
!734 = !DILocation(line: 210, column: 27, scope: !442, atomGroup: 75, atomRank: 3)
!735 = !DILocation(line: 210, column: 23, scope: !442, atomGroup: 75, atomRank: 2)
!736 = !DILocation(line: 210, column: 9, scope: !442)
!737 = !DILocation(line: 210, column: 21, scope: !442, atomGroup: 75, atomRank: 1)
!738 = !DILocation(line: 211, column: 27, scope: !442)
!739 = !DILocation(line: 211, column: 27, scope: !442, atomGroup: 76, atomRank: 3)
!740 = !DILocation(line: 211, column: 23, scope: !442, atomGroup: 76, atomRank: 2)
!741 = !DILocation(line: 211, column: 9, scope: !442)
!742 = !DILocation(line: 211, column: 21, scope: !442, atomGroup: 76, atomRank: 1)
!743 = !DILocation(line: 212, column: 27, scope: !442)
!744 = !DILocation(line: 212, column: 27, scope: !442, atomGroup: 77, atomRank: 3)
!745 = !DILocation(line: 212, column: 23, scope: !442, atomGroup: 77, atomRank: 2)
!746 = !DILocation(line: 212, column: 9, scope: !442)
!747 = !DILocation(line: 212, column: 21, scope: !442, atomGroup: 77, atomRank: 1)
!748 = !DILocation(line: 213, column: 27, scope: !442)
!749 = !DILocation(line: 213, column: 27, scope: !442, atomGroup: 78, atomRank: 3)
!750 = !DILocation(line: 213, column: 23, scope: !442, atomGroup: 78, atomRank: 2)
!751 = !DILocation(line: 213, column: 9, scope: !442)
!752 = !DILocation(line: 213, column: 21, scope: !442, atomGroup: 78, atomRank: 1)
!753 = !DILocation(line: 214, column: 27, scope: !442)
!754 = !DILocation(line: 214, column: 27, scope: !442, atomGroup: 79, atomRank: 3)
!755 = !DILocation(line: 214, column: 23, scope: !442, atomGroup: 79, atomRank: 2)
!756 = !DILocation(line: 214, column: 9, scope: !442)
!757 = !DILocation(line: 214, column: 21, scope: !442, atomGroup: 79, atomRank: 1)
!758 = !DILocation(line: 215, column: 12, scope: !442)
!759 = !DILocation(line: 215, column: 18, scope: !442, atomGroup: 80, atomRank: 1)
!760 = !DILocation(line: 216, column: 12, scope: !442)
!761 = !DILocation(line: 216, column: 18, scope: !442, atomGroup: 81, atomRank: 1)
!762 = !DILocation(line: 217, column: 22, scope: !442)
!763 = !DILocation(line: 217, column: 19, scope: !442)
!764 = !DILocation(line: 217, column: 30, scope: !442, atomGroup: 82, atomRank: 3)
!765 = !DILocation(line: 217, column: 19, scope: !442, atomGroup: 82, atomRank: 2)
!766 = !DILocation(line: 217, column: 12, scope: !442)
!767 = !DILocation(line: 217, column: 17, scope: !442, atomGroup: 82, atomRank: 1)
!768 = !DILocation(line: 218, column: 12, scope: !442)
!769 = !DILocation(line: 218, column: 18, scope: !442, atomGroup: 83, atomRank: 1)
!770 = !DILocation(line: 219, column: 23, scope: !442)
!771 = !DILocation(line: 219, column: 20, scope: !442)
!772 = !DILocation(line: 219, column: 20, scope: !442, atomGroup: 84, atomRank: 2)
!773 = !DILocation(line: 219, column: 12, scope: !442)
!774 = !DILocation(line: 219, column: 18, scope: !442, atomGroup: 84, atomRank: 1)
!775 = !DILocation(line: 220, column: 23, scope: !442)
!776 = !DILocation(line: 220, column: 20, scope: !442)
!777 = !DILocation(line: 220, column: 20, scope: !442, atomGroup: 85, atomRank: 2)
!778 = !DILocation(line: 220, column: 12, scope: !442)
!779 = !DILocation(line: 220, column: 18, scope: !442, atomGroup: 85, atomRank: 1)
!780 = !DILocation(line: 221, column: 23, scope: !442)
!781 = !DILocation(line: 221, column: 20, scope: !442)
!782 = !DILocation(line: 221, column: 20, scope: !442, atomGroup: 86, atomRank: 2)
!783 = !DILocation(line: 221, column: 12, scope: !442)
!784 = !DILocation(line: 221, column: 18, scope: !442, atomGroup: 86, atomRank: 1)
!785 = !DILocation(line: 222, column: 20, scope: !442)
!786 = !DILocation(line: 222, column: 20, scope: !442, atomGroup: 87, atomRank: 2)
!787 = !DILocation(line: 222, column: 12, scope: !442)
!788 = !DILocation(line: 222, column: 18, scope: !442, atomGroup: 87, atomRank: 1)
!789 = !DILocation(line: 223, column: 27, scope: !442)
!790 = !DILocation(line: 223, column: 24, scope: !442)
!791 = !DILocation(line: 223, column: 24, scope: !442, atomGroup: 88, atomRank: 3)
!792 = !DILocation(line: 223, column: 20, scope: !442, atomGroup: 88, atomRank: 2)
!793 = !DILocation(line: 223, column: 12, scope: !442)
!794 = !DILocation(line: 223, column: 18, scope: !442, atomGroup: 88, atomRank: 1)
!795 = !DILocation(line: 224, column: 27, scope: !442)
!796 = !DILocation(line: 224, column: 24, scope: !442)
!797 = !DILocation(line: 224, column: 24, scope: !442, atomGroup: 89, atomRank: 3)
!798 = !DILocation(line: 224, column: 20, scope: !442, atomGroup: 89, atomRank: 2)
!799 = !DILocation(line: 224, column: 12, scope: !442)
!800 = !DILocation(line: 224, column: 18, scope: !442, atomGroup: 89, atomRank: 1)
!801 = !DILocation(line: 225, column: 28, scope: !442)
!802 = !DILocation(line: 225, column: 25, scope: !442)
!803 = !DILocation(line: 225, column: 25, scope: !442, atomGroup: 90, atomRank: 3)
!804 = !DILocation(line: 225, column: 21, scope: !442, atomGroup: 90, atomRank: 2)
!805 = !DILocation(line: 225, column: 12, scope: !442)
!806 = !DILocation(line: 225, column: 19, scope: !442, atomGroup: 90, atomRank: 1)
!807 = !DILocation(line: 226, column: 12, scope: !442)
!808 = !DILocation(line: 226, column: 18, scope: !442, atomGroup: 91, atomRank: 1)
!809 = !DILocation(line: 227, column: 27, scope: !442)
!810 = !DILocation(line: 227, column: 24, scope: !442)
!811 = !DILocation(line: 227, column: 24, scope: !442, atomGroup: 92, atomRank: 3)
!812 = !DILocation(line: 227, column: 20, scope: !442, atomGroup: 92, atomRank: 2)
!813 = !DILocation(line: 227, column: 12, scope: !442)
!814 = !DILocation(line: 227, column: 18, scope: !442, atomGroup: 92, atomRank: 1)
!815 = !DILocation(line: 228, column: 27, scope: !442)
!816 = !DILocation(line: 228, column: 24, scope: !442)
!817 = !DILocation(line: 228, column: 24, scope: !442, atomGroup: 93, atomRank: 3)
!818 = !DILocation(line: 228, column: 20, scope: !442, atomGroup: 93, atomRank: 2)
!819 = !DILocation(line: 228, column: 12, scope: !442)
!820 = !DILocation(line: 228, column: 18, scope: !442, atomGroup: 93, atomRank: 1)
!821 = !DILocation(line: 229, column: 12, scope: !442)
!822 = !DILocation(line: 229, column: 18, scope: !442, atomGroup: 94, atomRank: 1)
!823 = !DILocation(line: 230, column: 12, scope: !442)
!824 = !DILocation(line: 230, column: 18, scope: !442, atomGroup: 95, atomRank: 1)
!825 = !DILocation(line: 231, column: 12, scope: !442)
!826 = !DILocation(line: 231, column: 18, scope: !442, atomGroup: 96, atomRank: 1)
!827 = !DILocation(line: 233, column: 25, scope: !828, atomGroup: 100, atomRank: 1)
!828 = distinct !DILexicalBlock(scope: !829, file: !2, line: 232, column: 33)
!829 = distinct !DILexicalBlock(scope: !442, file: !2, line: 232, column: 9)
!830 = !DILocation(line: 234, column: 25, scope: !828, atomGroup: 101, atomRank: 1)
!831 = !DILocation(line: 233, column: 13, scope: !828)
!832 = !DILocation(line: 233, column: 25, scope: !828, atomGroup: 237, atomRank: 1)
!833 = !DILocation(line: 234, column: 13, scope: !828)
!834 = !DILocation(line: 234, column: 25, scope: !828, atomGroup: 238, atomRank: 1)
!835 = !DILocation(line: 233, column: 25, scope: !828, atomGroup: 242, atomRank: 1)
!836 = !DILocation(line: 234, column: 25, scope: !828, atomGroup: 243, atomRank: 1)
!837 = !DILocation(line: 233, column: 25, scope: !828, atomGroup: 247, atomRank: 1)
!838 = !DILocation(line: 234, column: 25, scope: !828, atomGroup: 248, atomRank: 1)
!839 = !DILocation(line: 233, column: 25, scope: !828, atomGroup: 252, atomRank: 1)
!840 = !DILocation(line: 234, column: 25, scope: !828, atomGroup: 253, atomRank: 1)
!841 = !DILocation(line: 233, column: 25, scope: !828, atomGroup: 257, atomRank: 1)
!842 = !DILocation(line: 234, column: 25, scope: !828, atomGroup: 258, atomRank: 1)
!843 = !DILocation(line: 233, column: 25, scope: !828, atomGroup: 262, atomRank: 1)
!844 = !DILocation(line: 234, column: 25, scope: !828, atomGroup: 263, atomRank: 1)
!845 = !DILocation(line: 233, column: 25, scope: !828, atomGroup: 267, atomRank: 1)
!846 = !DILocation(line: 234, column: 25, scope: !828, atomGroup: 268, atomRank: 1)
!847 = !DILocation(line: 236, column: 12, scope: !442)
!848 = !DILocation(line: 236, column: 18, scope: !442, atomGroup: 104, atomRank: 1)
!849 = !DILocation(line: 237, column: 12, scope: !442)
!850 = !DILocation(line: 237, column: 18, scope: !442, atomGroup: 105, atomRank: 1)
!851 = !DILocation(line: 238, column: 12, scope: !442)
!852 = !DILocation(line: 238, column: 18, scope: !442, atomGroup: 106, atomRank: 1)
!853 = !DILocation(line: 239, column: 5, scope: !442)
!854 = !DILocation(line: 240, column: 42, scope: !481, atomGroup: 107, atomRank: 3)
!855 = !DILocation(line: 240, column: 42, scope: !481, atomGroup: 107, atomRank: 2)
!856 = !DILocation(line: 0, scope: !481)
!857 = !DILocation(line: 241, column: 22, scope: !481, atomGroup: 108, atomRank: 2)
!858 = !DILocation(line: 243, column: 20, scope: !481)
!859 = !DILocation(line: 243, column: 17, scope: !481)
!860 = !DILocation(line: 243, column: 17, scope: !481, atomGroup: 109, atomRank: 2)
!861 = !DILocation(line: 243, column: 15, scope: !481, atomGroup: 109, atomRank: 1)
!862 = !DILocation(line: 244, column: 22, scope: !481)
!863 = !DILocation(line: 244, column: 19, scope: !481)
!864 = !DILocation(line: 244, column: 19, scope: !481, atomGroup: 110, atomRank: 2)
!865 = !DILocation(line: 244, column: 12, scope: !481)
!866 = !DILocation(line: 244, column: 17, scope: !481, atomGroup: 110, atomRank: 1)
!867 = !DILocation(line: 245, column: 24, scope: !481)
!868 = !DILocation(line: 245, column: 19, scope: !481, atomGroup: 111, atomRank: 3)
!869 = !DILocation(line: 245, column: 12, scope: !481)
!870 = !DILocation(line: 245, column: 17, scope: !481, atomGroup: 111, atomRank: 1)
!871 = !DILocation(line: 246, column: 22, scope: !481)
!872 = !DILocation(line: 246, column: 19, scope: !481)
!873 = !DILocation(line: 246, column: 19, scope: !481, atomGroup: 112, atomRank: 2)
!874 = !DILocation(line: 246, column: 12, scope: !481)
!875 = !DILocation(line: 246, column: 17, scope: !481, atomGroup: 112, atomRank: 1)
!876 = !DILocation(line: 247, column: 22, scope: !481)
!877 = !DILocation(line: 247, column: 19, scope: !481)
!878 = !DILocation(line: 247, column: 19, scope: !481, atomGroup: 113, atomRank: 2)
!879 = !DILocation(line: 247, column: 12, scope: !481)
!880 = !DILocation(line: 247, column: 17, scope: !481, atomGroup: 113, atomRank: 1)
!881 = !DILocation(line: 248, column: 12, scope: !481)
!882 = !DILocation(line: 248, column: 17, scope: !481, atomGroup: 114, atomRank: 1)
!883 = !DILocation(line: 249, column: 22, scope: !481)
!884 = !DILocation(line: 249, column: 19, scope: !481)
!885 = !DILocation(line: 249, column: 19, scope: !481, atomGroup: 115, atomRank: 2)
!886 = !DILocation(line: 249, column: 12, scope: !481)
!887 = !DILocation(line: 249, column: 17, scope: !481, atomGroup: 115, atomRank: 1)
!888 = !DILocation(line: 250, column: 23, scope: !481)
!889 = !DILocation(line: 250, column: 20, scope: !481)
!890 = !DILocation(line: 250, column: 20, scope: !481, atomGroup: 116, atomRank: 2)
!891 = !DILocation(line: 250, column: 12, scope: !481)
!892 = !DILocation(line: 250, column: 18, scope: !481, atomGroup: 116, atomRank: 1)
!893 = !DILocation(line: 251, column: 22, scope: !481)
!894 = !DILocation(line: 251, column: 19, scope: !481)
!895 = !DILocation(line: 251, column: 19, scope: !481, atomGroup: 117, atomRank: 2)
!896 = !DILocation(line: 251, column: 12, scope: !481)
!897 = !DILocation(line: 251, column: 17, scope: !481, atomGroup: 117, atomRank: 1)
!898 = !DILocation(line: 252, column: 22, scope: !481)
!899 = !DILocation(line: 252, column: 19, scope: !481)
!900 = !DILocation(line: 252, column: 19, scope: !481, atomGroup: 118, atomRank: 2)
!901 = !DILocation(line: 252, column: 12, scope: !481)
!902 = !DILocation(line: 252, column: 17, scope: !481, atomGroup: 118, atomRank: 1)
!903 = !DILocation(line: 253, column: 12, scope: !481)
!904 = !DILocation(line: 253, column: 17, scope: !481, atomGroup: 119, atomRank: 1)
!905 = !DILocation(line: 254, column: 22, scope: !481)
!906 = !DILocation(line: 254, column: 19, scope: !481)
!907 = !DILocation(line: 254, column: 19, scope: !481, atomGroup: 120, atomRank: 2)
!908 = !DILocation(line: 254, column: 12, scope: !481)
!909 = !DILocation(line: 254, column: 17, scope: !481, atomGroup: 120, atomRank: 1)
!910 = !DILocation(line: 255, column: 25, scope: !481)
!911 = !DILocation(line: 255, column: 22, scope: !481)
!912 = !DILocation(line: 255, column: 22, scope: !481, atomGroup: 121, atomRank: 2)
!913 = !DILocation(line: 255, column: 12, scope: !481)
!914 = !DILocation(line: 255, column: 20, scope: !481, atomGroup: 121, atomRank: 1)
!915 = !DILocation(line: 256, column: 22, scope: !481)
!916 = !DILocation(line: 256, column: 22, scope: !481, atomGroup: 122, atomRank: 2)
!917 = !DILocation(line: 256, column: 9, scope: !481)
!918 = !DILocation(line: 256, column: 20, scope: !481, atomGroup: 122, atomRank: 1)
!919 = !DILocation(line: 257, column: 22, scope: !481)
!920 = !DILocation(line: 257, column: 22, scope: !481, atomGroup: 123, atomRank: 2)
!921 = !DILocation(line: 257, column: 9, scope: !481)
!922 = !DILocation(line: 257, column: 20, scope: !481, atomGroup: 123, atomRank: 1)
!923 = !DILocation(line: 258, column: 22, scope: !481)
!924 = !DILocation(line: 258, column: 22, scope: !481, atomGroup: 124, atomRank: 2)
!925 = !DILocation(line: 258, column: 9, scope: !481)
!926 = !DILocation(line: 258, column: 20, scope: !481, atomGroup: 124, atomRank: 1)
!927 = !DILocation(line: 259, column: 22, scope: !481)
!928 = !DILocation(line: 259, column: 22, scope: !481, atomGroup: 125, atomRank: 2)
!929 = !DILocation(line: 259, column: 9, scope: !481)
!930 = !DILocation(line: 259, column: 20, scope: !481, atomGroup: 125, atomRank: 1)
!931 = !DILocation(line: 260, column: 22, scope: !481)
!932 = !DILocation(line: 260, column: 22, scope: !481, atomGroup: 126, atomRank: 2)
!933 = !DILocation(line: 260, column: 9, scope: !481)
!934 = !DILocation(line: 260, column: 20, scope: !481, atomGroup: 126, atomRank: 1)
!935 = !DILocation(line: 261, column: 12, scope: !481)
!936 = !DILocation(line: 261, column: 21, scope: !481, atomGroup: 127, atomRank: 1)
!937 = !DILocation(line: 262, column: 9, scope: !481)
!938 = !DILocation(line: 262, column: 21, scope: !481, atomGroup: 128, atomRank: 1)
!939 = !DILocation(line: 263, column: 9, scope: !481)
!940 = !DILocation(line: 263, column: 21, scope: !481, atomGroup: 129, atomRank: 1)
!941 = !DILocation(line: 264, column: 9, scope: !481)
!942 = !DILocation(line: 264, column: 21, scope: !481, atomGroup: 130, atomRank: 1)
!943 = !DILocation(line: 265, column: 9, scope: !481)
!944 = !DILocation(line: 265, column: 21, scope: !481, atomGroup: 131, atomRank: 1)
!945 = !DILocation(line: 266, column: 9, scope: !481)
!946 = !DILocation(line: 266, column: 21, scope: !481, atomGroup: 132, atomRank: 1)
!947 = !DILocation(line: 267, column: 12, scope: !481)
!948 = !DILocation(line: 267, column: 18, scope: !481, atomGroup: 133, atomRank: 1)
!949 = !DILocation(line: 268, column: 12, scope: !481)
!950 = !DILocation(line: 268, column: 18, scope: !481, atomGroup: 134, atomRank: 1)
!951 = !DILocation(line: 269, column: 22, scope: !481)
!952 = !DILocation(line: 269, column: 19, scope: !481)
!953 = !DILocation(line: 269, column: 30, scope: !481, atomGroup: 135, atomRank: 3)
!954 = !DILocation(line: 269, column: 19, scope: !481, atomGroup: 135, atomRank: 2)
!955 = !DILocation(line: 269, column: 12, scope: !481)
!956 = !DILocation(line: 269, column: 17, scope: !481, atomGroup: 135, atomRank: 1)
!957 = !DILocation(line: 270, column: 23, scope: !481)
!958 = !DILocation(line: 270, column: 20, scope: !481)
!959 = !DILocation(line: 270, column: 20, scope: !481, atomGroup: 136, atomRank: 2)
!960 = !DILocation(line: 270, column: 12, scope: !481)
!961 = !DILocation(line: 270, column: 18, scope: !481, atomGroup: 136, atomRank: 1)
!962 = !DILocation(line: 271, column: 23, scope: !481)
!963 = !DILocation(line: 271, column: 20, scope: !481)
!964 = !DILocation(line: 271, column: 20, scope: !481, atomGroup: 137, atomRank: 2)
!965 = !DILocation(line: 271, column: 12, scope: !481)
!966 = !DILocation(line: 271, column: 18, scope: !481, atomGroup: 137, atomRank: 1)
!967 = !DILocation(line: 272, column: 23, scope: !481)
!968 = !DILocation(line: 272, column: 20, scope: !481)
!969 = !DILocation(line: 272, column: 20, scope: !481, atomGroup: 138, atomRank: 2)
!970 = !DILocation(line: 272, column: 12, scope: !481)
!971 = !DILocation(line: 272, column: 18, scope: !481, atomGroup: 138, atomRank: 1)
!972 = !DILocation(line: 273, column: 23, scope: !481)
!973 = !DILocation(line: 273, column: 20, scope: !481)
!974 = !DILocation(line: 273, column: 20, scope: !481, atomGroup: 139, atomRank: 2)
!975 = !DILocation(line: 273, column: 12, scope: !481)
!976 = !DILocation(line: 273, column: 18, scope: !481, atomGroup: 139, atomRank: 1)
!977 = !DILocation(line: 274, column: 20, scope: !481)
!978 = !DILocation(line: 274, column: 20, scope: !481, atomGroup: 140, atomRank: 2)
!979 = !DILocation(line: 274, column: 12, scope: !481)
!980 = !DILocation(line: 274, column: 18, scope: !481, atomGroup: 140, atomRank: 1)
!981 = !DILocation(line: 275, column: 27, scope: !481)
!982 = !DILocation(line: 275, column: 24, scope: !481)
!983 = !DILocation(line: 275, column: 24, scope: !481, atomGroup: 141, atomRank: 3)
!984 = !DILocation(line: 275, column: 20, scope: !481, atomGroup: 141, atomRank: 2)
!985 = !DILocation(line: 275, column: 12, scope: !481)
!986 = !DILocation(line: 275, column: 18, scope: !481, atomGroup: 141, atomRank: 1)
!987 = !DILocation(line: 276, column: 27, scope: !481)
!988 = !DILocation(line: 276, column: 24, scope: !481)
!989 = !DILocation(line: 276, column: 24, scope: !481, atomGroup: 142, atomRank: 3)
!990 = !DILocation(line: 276, column: 20, scope: !481, atomGroup: 142, atomRank: 2)
!991 = !DILocation(line: 276, column: 12, scope: !481)
!992 = !DILocation(line: 276, column: 18, scope: !481, atomGroup: 142, atomRank: 1)
!993 = !DILocation(line: 277, column: 28, scope: !481)
!994 = !DILocation(line: 277, column: 25, scope: !481)
!995 = !DILocation(line: 277, column: 25, scope: !481, atomGroup: 143, atomRank: 3)
!996 = !DILocation(line: 277, column: 21, scope: !481, atomGroup: 143, atomRank: 2)
!997 = !DILocation(line: 277, column: 12, scope: !481)
!998 = !DILocation(line: 277, column: 19, scope: !481, atomGroup: 143, atomRank: 1)
!999 = !DILocation(line: 278, column: 23, scope: !481)
!1000 = !DILocation(line: 278, column: 20, scope: !481)
!1001 = !DILocation(line: 278, column: 20, scope: !481, atomGroup: 144, atomRank: 2)
!1002 = !DILocation(line: 278, column: 12, scope: !481)
!1003 = !DILocation(line: 278, column: 18, scope: !481, atomGroup: 144, atomRank: 1)
!1004 = !DILocation(line: 279, column: 27, scope: !481)
!1005 = !DILocation(line: 279, column: 24, scope: !481)
!1006 = !DILocation(line: 279, column: 24, scope: !481, atomGroup: 145, atomRank: 3)
!1007 = !DILocation(line: 279, column: 20, scope: !481, atomGroup: 145, atomRank: 2)
!1008 = !DILocation(line: 279, column: 12, scope: !481)
!1009 = !DILocation(line: 279, column: 18, scope: !481, atomGroup: 145, atomRank: 1)
!1010 = !DILocation(line: 280, column: 27, scope: !481)
!1011 = !DILocation(line: 280, column: 24, scope: !481)
!1012 = !DILocation(line: 280, column: 24, scope: !481, atomGroup: 146, atomRank: 3)
!1013 = !DILocation(line: 280, column: 20, scope: !481, atomGroup: 146, atomRank: 2)
!1014 = !DILocation(line: 280, column: 12, scope: !481)
!1015 = !DILocation(line: 280, column: 18, scope: !481, atomGroup: 146, atomRank: 1)
!1016 = !DILocation(line: 281, column: 23, scope: !481)
!1017 = !DILocation(line: 281, column: 20, scope: !481)
!1018 = !DILocation(line: 281, column: 20, scope: !481, atomGroup: 147, atomRank: 2)
!1019 = !DILocation(line: 281, column: 12, scope: !481)
!1020 = !DILocation(line: 281, column: 18, scope: !481, atomGroup: 147, atomRank: 1)
!1021 = !DILocation(line: 282, column: 23, scope: !481)
!1022 = !DILocation(line: 282, column: 20, scope: !481)
!1023 = !DILocation(line: 282, column: 20, scope: !481, atomGroup: 148, atomRank: 2)
!1024 = !DILocation(line: 282, column: 12, scope: !481)
!1025 = !DILocation(line: 282, column: 18, scope: !481, atomGroup: 148, atomRank: 1)
!1026 = !DILocation(line: 283, column: 23, scope: !481)
!1027 = !DILocation(line: 283, column: 20, scope: !481)
!1028 = !DILocation(line: 283, column: 20, scope: !481, atomGroup: 149, atomRank: 2)
!1029 = !DILocation(line: 283, column: 12, scope: !481)
!1030 = !DILocation(line: 283, column: 18, scope: !481, atomGroup: 149, atomRank: 1)
!1031 = !DILocation(line: 284, column: 14, scope: !481)
!1032 = !DILocation(line: 285, column: 27, scope: !1033, atomGroup: 153, atomRank: 2)
!1033 = distinct !DILexicalBlock(scope: !1034, file: !2, line: 284, column: 33)
!1034 = distinct !DILexicalBlock(scope: !481, file: !2, line: 284, column: 9)
!1035 = !DILocation(line: 285, column: 25, scope: !1033, atomGroup: 153, atomRank: 1)
!1036 = !DILocation(line: 286, column: 27, scope: !1033, atomGroup: 154, atomRank: 2)
!1037 = !DILocation(line: 286, column: 25, scope: !1033, atomGroup: 154, atomRank: 1)
!1038 = !DILocation(line: 285, column: 27, scope: !1033)
!1039 = !DILocation(line: 285, column: 27, scope: !1033, atomGroup: 202, atomRank: 2)
!1040 = !DILocation(line: 285, column: 13, scope: !1033)
!1041 = !DILocation(line: 285, column: 25, scope: !1033, atomGroup: 202, atomRank: 1)
!1042 = !DILocation(line: 286, column: 27, scope: !1033)
!1043 = !DILocation(line: 286, column: 27, scope: !1033, atomGroup: 203, atomRank: 2)
!1044 = !DILocation(line: 286, column: 13, scope: !1033)
!1045 = !DILocation(line: 286, column: 25, scope: !1033, atomGroup: 203, atomRank: 1)
!1046 = !DILocation(line: 285, column: 27, scope: !1033, atomGroup: 207, atomRank: 2)
!1047 = !DILocation(line: 285, column: 25, scope: !1033, atomGroup: 207, atomRank: 1)
!1048 = !DILocation(line: 286, column: 27, scope: !1033, atomGroup: 208, atomRank: 2)
!1049 = !DILocation(line: 286, column: 25, scope: !1033, atomGroup: 208, atomRank: 1)
!1050 = !DILocation(line: 285, column: 27, scope: !1033, atomGroup: 212, atomRank: 2)
!1051 = !DILocation(line: 285, column: 25, scope: !1033, atomGroup: 212, atomRank: 1)
!1052 = !DILocation(line: 286, column: 27, scope: !1033, atomGroup: 213, atomRank: 2)
!1053 = !DILocation(line: 286, column: 25, scope: !1033, atomGroup: 213, atomRank: 1)
!1054 = !DILocation(line: 285, column: 27, scope: !1033, atomGroup: 217, atomRank: 2)
!1055 = !DILocation(line: 285, column: 25, scope: !1033, atomGroup: 217, atomRank: 1)
!1056 = !DILocation(line: 286, column: 27, scope: !1033, atomGroup: 218, atomRank: 2)
!1057 = !DILocation(line: 286, column: 25, scope: !1033, atomGroup: 218, atomRank: 1)
!1058 = !DILocation(line: 285, column: 27, scope: !1033, atomGroup: 222, atomRank: 2)
!1059 = !DILocation(line: 285, column: 25, scope: !1033, atomGroup: 222, atomRank: 1)
!1060 = !DILocation(line: 286, column: 27, scope: !1033, atomGroup: 223, atomRank: 2)
!1061 = !DILocation(line: 286, column: 25, scope: !1033, atomGroup: 223, atomRank: 1)
!1062 = !DILocation(line: 285, column: 27, scope: !1033, atomGroup: 227, atomRank: 2)
!1063 = !DILocation(line: 285, column: 25, scope: !1033, atomGroup: 227, atomRank: 1)
!1064 = !DILocation(line: 286, column: 27, scope: !1033, atomGroup: 228, atomRank: 2)
!1065 = !DILocation(line: 286, column: 25, scope: !1033, atomGroup: 228, atomRank: 1)
!1066 = !DILocation(line: 285, column: 27, scope: !1033, atomGroup: 232, atomRank: 2)
!1067 = !DILocation(line: 285, column: 25, scope: !1033, atomGroup: 232, atomRank: 1)
!1068 = !DILocation(line: 286, column: 27, scope: !1033, atomGroup: 233, atomRank: 2)
!1069 = !DILocation(line: 286, column: 25, scope: !1033, atomGroup: 233, atomRank: 1)
!1070 = !DILocation(line: 288, column: 27, scope: !481)
!1071 = !DILocation(line: 288, column: 24, scope: !481)
!1072 = !DILocation(line: 288, column: 24, scope: !481, atomGroup: 157, atomRank: 3)
!1073 = !DILocation(line: 288, column: 20, scope: !481, atomGroup: 157, atomRank: 2)
!1074 = !DILocation(line: 288, column: 12, scope: !481)
!1075 = !DILocation(line: 288, column: 18, scope: !481, atomGroup: 157, atomRank: 1)
!1076 = !DILocation(line: 289, column: 23, scope: !481)
!1077 = !DILocation(line: 289, column: 20, scope: !481)
!1078 = !DILocation(line: 289, column: 20, scope: !481, atomGroup: 158, atomRank: 2)
!1079 = !DILocation(line: 289, column: 12, scope: !481)
!1080 = !DILocation(line: 289, column: 18, scope: !481, atomGroup: 158, atomRank: 1)
!1081 = !DILocation(line: 290, column: 23, scope: !481)
!1082 = !DILocation(line: 290, column: 20, scope: !481)
!1083 = !DILocation(line: 290, column: 20, scope: !481, atomGroup: 159, atomRank: 2)
!1084 = !DILocation(line: 290, column: 12, scope: !481)
!1085 = !DILocation(line: 290, column: 18, scope: !481, atomGroup: 159, atomRank: 1)
!1086 = !DILocation(line: 292, column: 1, scope: !431, atomGroup: 160, atomRank: 1)
!1087 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 14, type: !1088, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1088 = !DISubroutineType(types: !1089)
!1089 = !{!1090, !1090, !20, !147}
!1090 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1091 = !DISubprogram(name: "BtlCharApi_GetPlayerSkillData", scope: !2, file: !2, line: 49, type: !1092, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1092 = !DISubroutineType(types: !1093)
!1093 = !{!1090, !20}
!1094 = !DISubprogram(name: "BtlCharApi_GetPlayerSuperData", scope: !2, file: !2, line: 48, type: !1092, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1095 = distinct !DISubprogram(name: "EftShot_GetSlot", scope: !2, file: !2, line: 297, type: !1096, scopeLine: 297, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1099, keyInstructions: true)
!1096 = !DISubroutineType(types: !1097)
!1097 = !{!1098, !20, !20}
!1098 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!1099 = !{!1100, !1101, !1102, !1104}
!1100 = !DILocalVariable(name: "chr", arg: 1, scope: !1095, file: !2, line: 297, type: !20)
!1101 = !DILocalVariable(name: "slot", arg: 2, scope: !1095, file: !2, line: 297, type: !20)
!1102 = !DILocalVariable(name: "donor", scope: !1103, file: !2, line: 301, type: !21)
!1103 = distinct !DILexicalBlock(scope: !1095, file: !2, line: 301, column: 5)
!1104 = !DILocalVariable(name: "c", scope: !1095, file: !2, line: 304, type: !1105)
!1105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1106, size: 32)
!1106 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftHChar", file: !16, line: 139, baseType: !1107)
!1107 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftHChar", file: !16, line: 132, size: 10752, elements: !1108)
!1108 = !{!1109, !1111, !1113, !1114, !1115, !1116}
!1109 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !1107, file: !16, line: 133, baseType: !1110, size: 3840)
!1110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 3840, elements: !64)
!1111 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !1107, file: !16, line: 134, baseType: !1112, size: 6720, offset: 3840)
!1112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 6720, elements: !64)
!1113 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1107, file: !16, line: 135, baseType: !120, size: 32, offset: 10560)
!1114 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1107, file: !16, line: 136, baseType: !99, size: 32, offset: 10592)
!1115 = !DIDerivedType(tag: DW_TAG_member, name: "unk530", scope: !1107, file: !16, line: 137, baseType: !20, size: 32, offset: 10624)
!1116 = !DIDerivedType(tag: DW_TAG_member, name: "unk534", scope: !1107, file: !16, line: 138, baseType: !134, size: 96, offset: 10656)
!1117 = !DILocation(line: 0, scope: !1095)
!1118 = !DILocation(line: 301, column: 57, scope: !1103, atomGroup: 1, atomRank: 2)
!1119 = !DILocation(line: 0, scope: !1103)
!1120 = !DILocation(line: 302, column: 14, scope: !1121, atomGroup: 2, atomRank: 2)
!1121 = distinct !DILexicalBlock(scope: !1103, file: !2, line: 302, column: 9)
!1122 = !DILocation(line: 302, column: 17, scope: !1121, atomGroup: 2, atomRank: 1)
!1123 = !DILocation(line: 304, column: 36, scope: !1095)
!1124 = !DILocation(line: 304, column: 46, scope: !1095)
!1125 = !DILocation(line: 304, column: 36, scope: !1095, atomGroup: 5, atomRank: 2)
!1126 = !DILocation(line: 306, column: 13, scope: !1095, atomGroup: 7, atomRank: 3)
!1127 = !DILocation(line: 306, column: 12, scope: !1095, atomGroup: 7, atomRank: 2)
!1128 = !DILocation(line: 306, column: 5, scope: !1095, atomGroup: 7, atomRank: 1)
!1129 = !DISubprogram(name: "Port_StoryTechniqueDonor", scope: !2, file: !2, line: 301, type: !1130, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1130 = !DISubroutineType(types: !1131)
!1131 = !{!21, !21}
!1132 = distinct !DISubprogram(name: "EftShot_CreateSlotTask", scope: !2, file: !2, line: 310, type: !1133, scopeLine: 310, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1135, keyInstructions: true)
!1133 = !DISubroutineType(types: !1134)
!1134 = !{null, !20, !20}
!1135 = !{!1136, !1137, !1138, !1139, !1140}
!1136 = !DILocalVariable(name: "chr", arg: 1, scope: !1132, file: !2, line: 310, type: !20)
!1137 = !DILocalVariable(name: "slot", arg: 2, scope: !1132, file: !2, line: 310, type: !20)
!1138 = !DILocalVariable(name: "c", scope: !1132, file: !2, line: 311, type: !1105)
!1139 = !DILocalVariable(name: "s", scope: !1132, file: !2, line: 312, type: !23)
!1140 = !DILocalVariable(name: "cls", scope: !1132, file: !2, line: 313, type: !1141)
!1141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1142, size: 32)
!1142 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftHTaskClass", file: !16, line: 46, baseType: !1143)
!1143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftHTaskClass", file: !16, line: 39, size: 192, elements: !1144)
!1144 = !{!1145, !1146, !1147, !1148, !1149, !1150}
!1145 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !1143, file: !16, line: 40, baseType: !120, size: 32)
!1146 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !1143, file: !16, line: 41, baseType: !120, size: 32, offset: 32)
!1147 = !DIDerivedType(tag: DW_TAG_member, name: "term", scope: !1143, file: !16, line: 42, baseType: !120, size: 32, offset: 64)
!1148 = !DIDerivedType(tag: DW_TAG_member, name: "postUpdate", scope: !1143, file: !16, line: 43, baseType: !120, size: 32, offset: 96)
!1149 = !DIDerivedType(tag: DW_TAG_member, name: "reset", scope: !1143, file: !16, line: 44, baseType: !120, size: 32, offset: 128)
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !1143, file: !16, line: 45, baseType: !120, size: 32, offset: 160)
!1151 = !DILocation(line: 0, scope: !1132)
!1152 = !DILocation(line: 311, column: 36, scope: !1132)
!1153 = !DILocation(line: 311, column: 46, scope: !1132)
!1154 = !DILocation(line: 311, column: 36, scope: !1132, atomGroup: 1, atomRank: 2)
!1155 = !DILocation(line: 312, column: 36, scope: !1132, atomGroup: 2, atomRank: 2)
!1156 = !DILocation(line: 313, column: 75, scope: !1132)
!1157 = !DILocation(line: 313, column: 82, scope: !1132)
!1158 = !DILocation(line: 313, column: 72, scope: !1132)
!1159 = !DILocation(line: 313, column: 42, scope: !1132)
!1160 = !DILocation(line: 313, column: 89, scope: !1132, atomGroup: 3, atomRank: 2)
!1161 = !DILocation(line: 315, column: 13, scope: !1162, atomGroup: 4, atomRank: 2)
!1162 = distinct !DILexicalBlock(scope: !1132, file: !2, line: 315, column: 9)
!1163 = !DILocation(line: 315, column: 13, scope: !1162, atomGroup: 4, atomRank: 1)
!1164 = !DILocation(line: 316, column: 12, scope: !1165)
!1165 = distinct !DILexicalBlock(scope: !1162, file: !2, line: 315, column: 19)
!1166 = !DILocation(line: 316, column: 16, scope: !1165, atomGroup: 5, atomRank: 1)
!1167 = !DILocation(line: 317, column: 42, scope: !1165)
!1168 = !DILocation(line: 317, column: 39, scope: !1165)
!1169 = !DILocation(line: 317, column: 48, scope: !1165)
!1170 = !DILocation(line: 317, column: 53, scope: !1165)
!1171 = !DILocation(line: 317, column: 19, scope: !1165, atomGroup: 6, atomRank: 3)
!1172 = !DILocation(line: 317, column: 19, scope: !1165, atomGroup: 6, atomRank: 2)
!1173 = !DILocation(line: 317, column: 12, scope: !1165)
!1174 = !DILocation(line: 317, column: 17, scope: !1165, atomGroup: 6, atomRank: 1)
!1175 = !DILocation(line: 318, column: 5, scope: !1165)
!1176 = !DILocation(line: 319, column: 1, scope: !1132, atomGroup: 7, atomRank: 1)
!1177 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !2, file: !2, line: 41, type: !1178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1178 = !DISubroutineType(types: !1179)
!1179 = !{!1180, !1090, !1090, !1090}
!1180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 64)
!1181 = distinct !DISubprogram(name: "EftShot_Start", scope: !2, file: !2, line: 323, type: !1182, scopeLine: 323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1185, keyInstructions: true)
!1182 = !DISubroutineType(types: !1183)
!1183 = !{null, !1184}
!1184 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!1185 = !{!1186, !1187, !1188, !1189, !1190, !1192, !1193}
!1186 = !DILocalVariable(name: "arg", arg: 1, scope: !1181, file: !2, line: 323, type: !1184)
!1187 = !DILocalVariable(name: "s", scope: !1181, file: !2, line: 324, type: !23)
!1188 = !DILocalVariable(name: "cls", scope: !1181, file: !2, line: 325, type: !1141)
!1189 = !DILocalVariable(name: "group", scope: !1181, file: !2, line: 326, type: !99)
!1190 = !DILocalVariable(name: "__r2l1", scope: !1191, file: !2, line: 356, type: !20)
!1191 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 356, column: 6)
!1192 = !DILocalVariable(name: "__r2l2", scope: !1191, file: !2, line: 356, type: !36)
!1193 = !DILocalVariable(name: "__r2l3", scope: !1191, file: !2, line: 356, type: !23)
!1194 = !DILocation(line: 0, scope: !1181)
!1195 = !DILocation(line: 324, column: 56, scope: !1181)
!1196 = !DILocation(line: 324, column: 66, scope: !1181)
!1197 = !DILocation(line: 0, scope: !1095, inlinedAt: !1198)
!1198 = distinct !DILocation(line: 324, column: 35, scope: !1181)
!1199 = !DILocation(line: 301, column: 57, scope: !1103, inlinedAt: !1198, atomGroup: 1, atomRank: 2)
!1200 = !DILocation(line: 0, scope: !1103, inlinedAt: !1198)
!1201 = !DILocation(line: 302, column: 14, scope: !1121, inlinedAt: !1198, atomGroup: 2, atomRank: 2)
!1202 = !DILocation(line: 302, column: 17, scope: !1121, inlinedAt: !1198, atomGroup: 2, atomRank: 1)
!1203 = !DILocation(line: 304, column: 36, scope: !1095, inlinedAt: !1198)
!1204 = !DILocation(line: 304, column: 46, scope: !1095, inlinedAt: !1198)
!1205 = !DILocation(line: 304, column: 36, scope: !1095, inlinedAt: !1198, atomGroup: 5, atomRank: 2)
!1206 = !DILocation(line: 306, column: 13, scope: !1095, inlinedAt: !1198, atomGroup: 7, atomRank: 3)
!1207 = !DILocation(line: 306, column: 12, scope: !1095, inlinedAt: !1198, atomGroup: 7, atomRank: 2)
!1208 = !DILocation(line: 328, column: 11, scope: !1209, atomGroup: 2, atomRank: 2)
!1209 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 328, column: 9)
!1210 = !DILocation(line: 328, column: 11, scope: !1209, atomGroup: 2, atomRank: 1)
!1211 = !DILocation(line: 331, column: 12, scope: !1212)
!1212 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 331, column: 9)
!1213 = !DILocation(line: 331, column: 17, scope: !1212, atomGroup: 4, atomRank: 2)
!1214 = !DILocation(line: 331, column: 17, scope: !1212, atomGroup: 4, atomRank: 1)
!1215 = !DILocation(line: 334, column: 44, scope: !1181)
!1216 = !DILocation(line: 334, column: 51, scope: !1181)
!1217 = !DILocation(line: 334, column: 41, scope: !1181)
!1218 = !DILocation(line: 334, column: 11, scope: !1181)
!1219 = !DILocation(line: 334, column: 58, scope: !1181)
!1220 = !DILocation(line: 334, column: 58, scope: !1181, atomGroup: 6, atomRank: 2)
!1221 = !DILocation(line: 337, column: 39, scope: !1222)
!1222 = distinct !DILexicalBlock(scope: !1223, file: !2, line: 337, column: 9)
!1223 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 336, column: 5)
!1224 = !DILocation(line: 337, column: 9, scope: !1222)
!1225 = !DILocation(line: 337, column: 43, scope: !1222, atomGroup: 7, atomRank: 2)
!1226 = !DILocation(line: 337, column: 43, scope: !1222, atomGroup: 7, atomRank: 1)
!1227 = !DILocation(line: 337, column: 95, scope: !1222)
!1228 = !DILocation(line: 337, column: 104, scope: !1222)
!1229 = !DILocation(line: 337, column: 112, scope: !1222)
!1230 = !DILocation(line: 337, column: 119, scope: !1222)
!1231 = !DILocation(line: 337, column: 109, scope: !1222)
!1232 = !DILocation(line: 337, column: 134, scope: !1222)
!1233 = !DILocation(line: 337, column: 124, scope: !1222)
!1234 = !DILocation(line: 337, column: 47, scope: !1222)
!1235 = !DILocation(line: 339, column: 13, scope: !1236, atomGroup: 8, atomRank: 2)
!1236 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 339, column: 9)
!1237 = !DILocation(line: 339, column: 13, scope: !1236, atomGroup: 8, atomRank: 1)
!1238 = !DILocation(line: 342, column: 16, scope: !1181)
!1239 = !DILocation(line: 342, column: 16, scope: !1181, atomGroup: 10, atomRank: 2)
!1240 = !DILocation(line: 343, column: 14, scope: !1181, atomGroup: 11, atomRank: 1)
!1241 = !DILocation(line: 344, column: 8, scope: !1181)
!1242 = !DILocation(line: 344, column: 14, scope: !1181, atomGroup: 12, atomRank: 1)
!1243 = !DILocation(line: 345, column: 27, scope: !1181)
!1244 = !DILocation(line: 345, column: 32, scope: !1181, atomGroup: 13, atomRank: 3)
!1245 = !DILocation(line: 345, column: 22, scope: !1181, atomGroup: 13, atomRank: 2)
!1246 = !DILocation(line: 345, column: 8, scope: !1181)
!1247 = !DILocation(line: 345, column: 15, scope: !1181)
!1248 = !DILocation(line: 345, column: 20, scope: !1181, atomGroup: 13, atomRank: 1)
!1249 = !DILocation(line: 348, column: 39, scope: !1250)
!1250 = distinct !DILexicalBlock(scope: !1251, file: !2, line: 348, column: 9)
!1251 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 347, column: 5)
!1252 = !DILocation(line: 348, column: 9, scope: !1250)
!1253 = !DILocation(line: 348, column: 43, scope: !1250, atomGroup: 14, atomRank: 2)
!1254 = !DILocation(line: 350, column: 8, scope: !1181)
!1255 = !DILocation(line: 348, column: 46, scope: !1250, atomGroup: 14, atomRank: 1)
!1256 = !DILocation(line: 348, column: 58, scope: !1250)
!1257 = !DILocation(line: 348, column: 62, scope: !1250, atomGroup: 15, atomRank: 2)
!1258 = !DILocation(line: 348, column: 46, scope: !1250, atomGroup: 15, atomRank: 1)
!1259 = !DILocation(line: 348, column: 91, scope: !1250, atomGroup: 16, atomRank: 1)
!1260 = !DILocation(line: 348, column: 77, scope: !1250)
!1261 = !DILocation(line: 350, column: 28, scope: !1181)
!1262 = !DILocation(line: 350, column: 28, scope: !1181, atomGroup: 17, atomRank: 2)
!1263 = !DILocation(line: 350, column: 15, scope: !1181)
!1264 = !DILocation(line: 350, column: 21, scope: !1181, atomGroup: 17, atomRank: 1)
!1265 = !DILocation(line: 351, column: 28, scope: !1181)
!1266 = !DILocation(line: 351, column: 28, scope: !1181, atomGroup: 18, atomRank: 2)
!1267 = !DILocation(line: 351, column: 8, scope: !1181)
!1268 = !DILocation(line: 351, column: 15, scope: !1181)
!1269 = !DILocation(line: 351, column: 21, scope: !1181, atomGroup: 18, atomRank: 1)
!1270 = !DILocation(line: 352, column: 12, scope: !1271)
!1271 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 352, column: 9)
!1272 = !DILocation(line: 352, column: 19, scope: !1271)
!1273 = !DILocation(line: 352, column: 24, scope: !1271, atomGroup: 19, atomRank: 2)
!1274 = !DILocation(line: 352, column: 24, scope: !1271, atomGroup: 19, atomRank: 1)
!1275 = !DILocation(line: 353, column: 19, scope: !1276)
!1276 = distinct !DILexicalBlock(scope: !1271, file: !2, line: 352, column: 30)
!1277 = !DILocation(line: 353, column: 24, scope: !1276, atomGroup: 20, atomRank: 1)
!1278 = !DILocation(line: 354, column: 5, scope: !1276)
!1279 = !DILocation(line: 355, column: 29, scope: !1181)
!1280 = !DILocation(line: 355, column: 39, scope: !1181)
!1281 = !DILocation(line: 355, column: 5, scope: !1181)
!1282 = !DILocation(line: 356, column: 33, scope: !1191)
!1283 = !DILocation(line: 356, column: 40, scope: !1191)
!1284 = !DILocation(line: 356, column: 40, scope: !1191, atomGroup: 21, atomRank: 2)
!1285 = !DILocation(line: 0, scope: !1191)
!1286 = !DILocalVariable(name: "slot", arg: 1, scope: !1287, file: !2, line: 387, type: !1098)
!1287 = distinct !DISubprogram(name: "EftShot_GetLeadTime", scope: !2, file: !2, line: 387, type: !1288, scopeLine: 387, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1290, keyInstructions: true)
!1288 = !DISubroutineType(types: !1289)
!1289 = !{!36, !1098}
!1290 = !{!1286, !1291, !1292}
!1291 = !DILocalVariable(name: "t", scope: !1287, file: !2, line: 388, type: !36)
!1292 = !DILocalVariable(name: "p", scope: !1287, file: !2, line: 389, type: !44)
!1293 = !DILocation(line: 0, scope: !1287, inlinedAt: !1294)
!1294 = distinct !DILocation(line: 356, column: 69, scope: !1191)
!1295 = !DILocation(line: 389, column: 45, scope: !1287, inlinedAt: !1294)
!1296 = !DILocation(line: 389, column: 45, scope: !1287, inlinedAt: !1294, atomGroup: 2, atomRank: 2)
!1297 = !DILocation(line: 391, column: 11, scope: !1298, inlinedAt: !1294, atomGroup: 3, atomRank: 2)
!1298 = distinct !DILexicalBlock(scope: !1287, file: !2, line: 391, column: 9)
!1299 = !DILocation(line: 391, column: 11, scope: !1298, inlinedAt: !1294, atomGroup: 3, atomRank: 1)
!1300 = !DILocation(line: 394, column: 20, scope: !1287, inlinedAt: !1294)
!1301 = !DILocation(line: 394, column: 20, scope: !1287, inlinedAt: !1294, atomGroup: 5, atomRank: 3)
!1302 = !DILocation(line: 394, column: 9, scope: !1287, inlinedAt: !1294, atomGroup: 5, atomRank: 1)
!1303 = !DILocation(line: 398, column: 20, scope: !1304, inlinedAt: !1294)
!1304 = distinct !DILexicalBlock(scope: !1305, file: !2, line: 398, column: 17)
!1305 = distinct !DILexicalBlock(scope: !1287, file: !2, line: 394, column: 26)
!1306 = !DILocation(line: 398, column: 25, scope: !1304, inlinedAt: !1294, atomGroup: 6, atomRank: 2)
!1307 = !DILocation(line: 398, column: 25, scope: !1304, inlinedAt: !1294, atomGroup: 6, atomRank: 1)
!1308 = !DILocation(line: 404, column: 20, scope: !1309, inlinedAt: !1294)
!1309 = distinct !DILexicalBlock(scope: !1305, file: !2, line: 404, column: 17)
!1310 = !DILocation(line: 404, column: 25, scope: !1309, inlinedAt: !1294, atomGroup: 10, atomRank: 2)
!1311 = !DILocation(line: 404, column: 25, scope: !1309, inlinedAt: !1294, atomGroup: 10, atomRank: 1)
!1312 = !DILocation(line: 407, column: 20, scope: !1313, inlinedAt: !1294)
!1313 = distinct !DILexicalBlock(scope: !1305, file: !2, line: 407, column: 17)
!1314 = !DILocation(line: 407, column: 23, scope: !1313, inlinedAt: !1294, atomGroup: 12, atomRank: 2)
!1315 = !DILocation(line: 407, column: 23, scope: !1313, inlinedAt: !1294, atomGroup: 12, atomRank: 1)
!1316 = !DILocation(line: 410, column: 23, scope: !1317, inlinedAt: !1294, atomGroup: 14, atomRank: 2)
!1317 = distinct !DILexicalBlock(scope: !1305, file: !2, line: 410, column: 17)
!1318 = !DILocation(line: 410, column: 23, scope: !1317, inlinedAt: !1294, atomGroup: 14, atomRank: 1)
!1319 = !DILocation(line: 356, column: 145, scope: !1191)
!1320 = !DILocation(line: 356, column: 120, scope: !1191)
!1321 = !DILocation(line: 357, column: 32, scope: !1181)
!1322 = !DILocation(line: 357, column: 25, scope: !1181)
!1323 = !DILocation(line: 357, column: 42, scope: !1181)
!1324 = !DILocation(line: 357, column: 5, scope: !1181)
!1325 = !DILocation(line: 358, column: 1, scope: !1181)
!1326 = !DILocation(line: 358, column: 1, scope: !1181, atomGroup: 24, atomRank: 1)
!1327 = !DISubprogram(name: "Port_Dbg3", scope: !2, file: !2, line: 336, type: !1328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1328 = !DISubroutineType(types: !1329)
!1329 = !{null, !1330, !21, !21, !21, !21}
!1330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1331, size: 64)
!1331 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!1332 = !DISubprogram(name: "EftShot_SetCurSlot", scope: !2, file: !2, line: 57, type: !1133, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1333 = !DILocation(line: 0, scope: !1287)
!1334 = !DILocation(line: 389, column: 45, scope: !1287)
!1335 = !DILocation(line: 389, column: 45, scope: !1287, atomGroup: 2, atomRank: 2)
!1336 = !DILocation(line: 391, column: 11, scope: !1298, atomGroup: 3, atomRank: 2)
!1337 = !DILocation(line: 391, column: 11, scope: !1298, atomGroup: 3, atomRank: 1)
!1338 = !DILocation(line: 394, column: 20, scope: !1287)
!1339 = !DILocation(line: 394, column: 20, scope: !1287, atomGroup: 5, atomRank: 3)
!1340 = !DILocation(line: 394, column: 9, scope: !1287, atomGroup: 5, atomRank: 1)
!1341 = !DILocation(line: 398, column: 20, scope: !1304)
!1342 = !DILocation(line: 398, column: 25, scope: !1304, atomGroup: 6, atomRank: 2)
!1343 = !DILocation(line: 398, column: 25, scope: !1304, atomGroup: 6, atomRank: 1)
!1344 = !DILocation(line: 404, column: 20, scope: !1309)
!1345 = !DILocation(line: 404, column: 25, scope: !1309, atomGroup: 10, atomRank: 2)
!1346 = !DILocation(line: 404, column: 25, scope: !1309, atomGroup: 10, atomRank: 1)
!1347 = !DILocation(line: 407, column: 20, scope: !1313)
!1348 = !DILocation(line: 407, column: 23, scope: !1313, atomGroup: 12, atomRank: 2)
!1349 = !DILocation(line: 407, column: 23, scope: !1313, atomGroup: 12, atomRank: 1)
!1350 = !DILocation(line: 410, column: 23, scope: !1317, atomGroup: 14, atomRank: 2)
!1351 = !DILocation(line: 410, column: 23, scope: !1317, atomGroup: 14, atomRank: 1)
!1352 = !DILocation(line: 416, column: 1, scope: !1287, atomGroup: 18, atomRank: 1)
!1353 = !DISubprogram(name: "EftTechEvt_Start", scope: !2, file: !2, line: 69, type: !1354, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1354 = !DISubroutineType(types: !1355)
!1355 = !{null, !1098, !20, !20}
!1356 = distinct !DISubprogram(name: "EftShot_DestroyChar", scope: !2, file: !2, line: 361, type: !1357, scopeLine: 361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1359, keyInstructions: true)
!1357 = !DISubroutineType(types: !1358)
!1358 = !{null, !20}
!1359 = !{!1360, !1361}
!1360 = !DILocalVariable(name: "chr", arg: 1, scope: !1356, file: !2, line: 361, type: !20)
!1361 = !DILocalVariable(name: "c", scope: !1356, file: !2, line: 362, type: !1105)
!1362 = !DILocation(line: 0, scope: !1356)
!1363 = !DILocation(line: 362, column: 36, scope: !1356)
!1364 = !DILocation(line: 362, column: 46, scope: !1356)
!1365 = !DILocation(line: 362, column: 36, scope: !1356, atomGroup: 1, atomRank: 2)
!1366 = !DILocation(line: 364, column: 12, scope: !1367)
!1367 = distinct !DILexicalBlock(scope: !1356, file: !2, line: 364, column: 9)
!1368 = !DILocation(line: 364, column: 17, scope: !1367, atomGroup: 2, atomRank: 2)
!1369 = !DILocation(line: 364, column: 17, scope: !1367, atomGroup: 2, atomRank: 1)
!1370 = !DILocation(line: 365, column: 30, scope: !1371, atomGroup: 3, atomRank: 2)
!1371 = distinct !DILexicalBlock(scope: !1367, file: !2, line: 364, column: 23)
!1372 = !DILocation(line: 365, column: 25, scope: !1371, atomGroup: 3, atomRank: 1)
!1373 = !DILocation(line: 365, column: 9, scope: !1371)
!1374 = !DILocation(line: 366, column: 9, scope: !1371)
!1375 = !DILocation(line: 367, column: 25, scope: !1371)
!1376 = !DILocation(line: 367, column: 22, scope: !1371)
!1377 = !DILocation(line: 367, column: 9, scope: !1371)
!1378 = !DILocation(line: 368, column: 17, scope: !1371, atomGroup: 5, atomRank: 1)
!1379 = !DILocation(line: 369, column: 5, scope: !1371)
!1380 = !DILocation(line: 370, column: 1, scope: !1356, atomGroup: 6, atomRank: 1)
!1381 = !DISubprogram(name: "BtlScene_Reset", scope: !2, file: !2, line: 35, type: !1357, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1382 = !DISubprogram(name: "EftShot_SetCharPool", scope: !2, file: !2, line: 58, type: !1357, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1383 = !DISubprogram(name: "BtlTask_Kill", scope: !2, file: !2, line: 42, type: !1384, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1384 = !DISubroutineType(types: !1385)
!1385 = !{null, !1180}
!1386 = distinct !DISubprogram(name: "EftShot_CreateChar", scope: !2, file: !2, line: 373, type: !1357, scopeLine: 373, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1387, keyInstructions: true)
!1387 = !{!1388, !1389, !1390}
!1388 = !DILocalVariable(name: "chr", arg: 1, scope: !1386, file: !2, line: 373, type: !20)
!1389 = !DILocalVariable(name: "c", scope: !1386, file: !2, line: 374, type: !1105)
!1390 = !DILocalVariable(name: "arg", scope: !1386, file: !2, line: 375, type: !20)
!1391 = distinct !DIAssignID()
!1392 = !DILocation(line: 0, scope: !1386)
!1393 = !DILocation(line: 374, column: 36, scope: !1386)
!1394 = !DILocation(line: 374, column: 46, scope: !1386)
!1395 = !DILocation(line: 374, column: 36, scope: !1386, atomGroup: 1, atomRank: 2)
!1396 = !DILocation(line: 375, column: 5, scope: !1386)
!1397 = !DILocation(line: 377, column: 12, scope: !1398)
!1398 = distinct !DILexicalBlock(scope: !1386, file: !2, line: 377, column: 9)
!1399 = !DILocation(line: 377, column: 17, scope: !1398, atomGroup: 2, atomRank: 2)
!1400 = !DILocation(line: 377, column: 17, scope: !1398, atomGroup: 2, atomRank: 1)
!1401 = !DILocation(line: 378, column: 13, scope: !1402, atomGroup: 3, atomRank: 1)
!1402 = distinct !DILexicalBlock(scope: !1398, file: !2, line: 377, column: 23)
!1403 = distinct !DIAssignID()
!1404 = !DILocation(line: 379, column: 49, scope: !1402)
!1405 = !DILocation(line: 379, column: 39, scope: !1402)
!1406 = !DILocation(line: 379, column: 19, scope: !1402, atomGroup: 4, atomRank: 3)
!1407 = !DILocation(line: 379, column: 19, scope: !1402, atomGroup: 4, atomRank: 2)
!1408 = !DILocation(line: 379, column: 17, scope: !1402, atomGroup: 4, atomRank: 1)
!1409 = !DILocation(line: 380, column: 5, scope: !1402)
!1410 = !DILocation(line: 381, column: 1, scope: !1386)
!1411 = !DILocation(line: 381, column: 1, scope: !1386, atomGroup: 5, atomRank: 1)
!1412 = distinct !DISubprogram(name: "EftShot_GetCharPack", scope: !2, file: !2, line: 419, type: !1413, scopeLine: 419, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1415, keyInstructions: true)
!1413 = !DISubroutineType(types: !1414)
!1414 = !{!20, !20, !20}
!1415 = !{!1416, !1417}
!1416 = !DILocalVariable(name: "chr", arg: 1, scope: !1412, file: !2, line: 419, type: !20)
!1417 = !DILocalVariable(name: "slot", arg: 2, scope: !1412, file: !2, line: 419, type: !20)
!1418 = !DILocation(line: 0, scope: !1412)
!1419 = !DILocation(line: 420, column: 12, scope: !1412, atomGroup: 1, atomRank: 2)
!1420 = !DILocation(line: 420, column: 5, scope: !1412, atomGroup: 1, atomRank: 1)
!1421 = !DISubprogram(name: "BtlCharApi_GetPlayerObjUnk9C", scope: !2, file: !2, line: 47, type: !1422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1422 = !DISubroutineType(types: !1423)
!1423 = !{!20, !20, !147}
!1424 = distinct !DISubprogram(name: "EftShotNullGroup_Init", scope: !2, file: !2, line: 426, type: !1384, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1425, keyInstructions: true)
!1425 = !{!1426}
!1426 = !DILocalVariable(name: "task", arg: 1, scope: !1424, file: !2, line: 426, type: !1180)
!1427 = !DILocation(line: 0, scope: !1424)
!1428 = !DILocation(line: 427, column: 5, scope: !1424)
!1429 = !DILocation(line: 428, column: 1, scope: !1424, atomGroup: 1, atomRank: 1)
!1430 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !2, file: !2, line: 40, type: !1431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1431 = !DISubroutineType(types: !1432)
!1432 = !{!1090, !1180, !20, !20}
!1433 = distinct !DISubprogram(name: "EftShotNullGroup_Term", scope: !2, file: !2, line: 431, type: !1384, scopeLine: 431, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1434, keyInstructions: true)
!1434 = !{!1435}
!1435 = !DILocalVariable(name: "task", arg: 1, scope: !1433, file: !2, line: 431, type: !1180)
!1436 = !DILocation(line: 0, scope: !1433)
!1437 = !DILocation(line: 432, column: 1, scope: !1433, atomGroup: 1, atomRank: 1)
!1438 = distinct !DISubprogram(name: "EftShotNullGroup_Update", scope: !2, file: !2, line: 435, type: !1384, scopeLine: 435, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1439, keyInstructions: true)
!1439 = !{!1440}
!1440 = !DILocalVariable(name: "task", arg: 1, scope: !1438, file: !2, line: 435, type: !1180)
!1441 = !DILocation(line: 0, scope: !1438)
!1442 = !DILocation(line: 436, column: 1, scope: !1438, atomGroup: 1, atomRank: 1)
!1443 = distinct !DISubprogram(name: "EftShotNull_Init", scope: !2, file: !2, line: 439, type: !1444, scopeLine: 439, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1446, keyInstructions: true)
!1444 = !DISubroutineType(types: !1445)
!1445 = !{null, !1180, !1098}
!1446 = !{!1447, !1448, !1449}
!1447 = !DILocalVariable(name: "task", arg: 1, scope: !1443, file: !2, line: 439, type: !1180)
!1448 = !DILocalVariable(name: "slot", arg: 2, scope: !1443, file: !2, line: 439, type: !1098)
!1449 = !DILocalVariable(name: "w", scope: !1443, file: !2, line: 440, type: !14)
!1450 = !DILocation(line: 0, scope: !1443)
!1451 = !DILocation(line: 440, column: 48, scope: !1443)
!1452 = !DILocation(line: 440, column: 48, scope: !1443, atomGroup: 1, atomRank: 2)
!1453 = !DILocation(line: 442, column: 12, scope: !1443)
!1454 = !DILocation(line: 442, column: 5, scope: !1443)
!1455 = !DILocation(line: 443, column: 15, scope: !1443, atomGroup: 2, atomRank: 2)
!1456 = !DILocation(line: 443, column: 8, scope: !1443)
!1457 = !DILocation(line: 443, column: 13, scope: !1443, atomGroup: 2, atomRank: 1)
!1458 = !DILocation(line: 444, column: 1, scope: !1443, atomGroup: 3, atomRank: 1)
!1459 = distinct !DISubprogram(name: "EftShotNull_Term", scope: !2, file: !2, line: 447, type: !1384, scopeLine: 447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1460, keyInstructions: true)
!1460 = !{!1461}
!1461 = !DILocalVariable(name: "task", arg: 1, scope: !1459, file: !2, line: 447, type: !1180)
!1462 = !DILocation(line: 0, scope: !1459)
!1463 = !DILocation(line: 448, column: 1, scope: !1459, atomGroup: 1, atomRank: 1)
!1464 = distinct !DISubprogram(name: "EftShotNull_Reset", scope: !2, file: !2, line: 451, type: !1384, scopeLine: 451, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1465, keyInstructions: true)
!1465 = !{!1466}
!1466 = !DILocalVariable(name: "task", arg: 1, scope: !1464, file: !2, line: 451, type: !1180)
!1467 = !DILocation(line: 0, scope: !1464)
!1468 = !DILocation(line: 452, column: 5, scope: !1464)
!1469 = !DILocation(line: 453, column: 1, scope: !1464, atomGroup: 1, atomRank: 1)
!1470 = !DISubprogram(name: "BtlTask_SetDead", scope: !2, file: !2, line: 43, type: !1384, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1471 = distinct !DISubprogram(name: "EftShotNull_Update", scope: !2, file: !2, line: 456, type: !1384, scopeLine: 456, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1472, keyInstructions: true)
!1472 = !{!1473, !1474}
!1473 = !DILocalVariable(name: "task", arg: 1, scope: !1471, file: !2, line: 456, type: !1180)
!1474 = !DILocalVariable(name: "slot", scope: !1471, file: !2, line: 457, type: !23)
!1475 = !DILocation(line: 0, scope: !1471)
!1476 = !DILocation(line: 468, column: 1, scope: !1471, atomGroup: 6, atomRank: 1)
!1477 = distinct !DISubprogram(name: "EftShotNull_PostUpdate", scope: !2, file: !2, line: 471, type: !1384, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1478, keyInstructions: true)
!1478 = !{!1479}
!1479 = !DILocalVariable(name: "task", arg: 1, scope: !1477, file: !2, line: 471, type: !1180)
!1480 = !DILocation(line: 0, scope: !1477)
!1481 = !DILocation(line: 472, column: 1, scope: !1477, atomGroup: 1, atomRank: 1)
!1482 = distinct !DISubprogram(name: "EftShotNull_Draw", scope: !2, file: !2, line: 475, type: !1384, scopeLine: 475, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1483, keyInstructions: true)
!1483 = !{!1484}
!1484 = !DILocalVariable(name: "task", arg: 1, scope: !1482, file: !2, line: 475, type: !1180)
!1485 = !DILocation(line: 0, scope: !1482)
!1486 = !DILocation(line: 476, column: 1, scope: !1482, atomGroup: 1, atomRank: 1)
!1487 = distinct !DISubprogram(name: "EftVolley_AllocShot", scope: !2, file: !2, line: 481, type: !1488, scopeLine: 481, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1492, keyInstructions: true)
!1488 = !DISubroutineType(types: !1489)
!1489 = !{!1490, !1491}
!1490 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 64)
!1491 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !271, size: 64)
!1492 = !{!1493, !1494, !1496, !1497}
!1493 = !DILocalVariable(name: "w", arg: 1, scope: !1487, file: !2, line: 481, type: !1491)
!1494 = !DILocalVariable(name: "shot", scope: !1487, file: !2, line: 482, type: !1495)
!1495 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 32)
!1496 = !DILocalVariable(name: "found", scope: !1487, file: !2, line: 483, type: !1495)
!1497 = !DILocalVariable(name: "i", scope: !1487, file: !2, line: 484, type: !20)
!1498 = !DILocation(line: 0, scope: !1487)
!1499 = !DILocation(line: 482, column: 46, scope: !1487)
!1500 = !DILocation(line: 482, column: 43, scope: !1487, atomGroup: 1, atomRank: 2)
!1501 = !DILocation(line: 486, column: 5, scope: !1487, atomGroup: 273, atomRank: 1)
!1502 = !DILocation(line: 487, column: 19, scope: !1503)
!1503 = distinct !DILexicalBlock(scope: !1504, file: !2, line: 487, column: 13)
!1504 = distinct !DILexicalBlock(scope: !1505, file: !2, line: 486, column: 38)
!1505 = distinct !DILexicalBlock(scope: !1487, file: !2, line: 486, column: 5)
!1506 = !DILocation(line: 487, column: 26, scope: !1503, atomGroup: 6, atomRank: 2)
!1507 = !DILocation(line: 487, column: 26, scope: !1503, atomGroup: 6, atomRank: 1)
!1508 = !DILocation(line: 489, column: 20, scope: !1509)
!1509 = distinct !DILexicalBlock(scope: !1503, file: !2, line: 487, column: 32)
!1510 = !DILocation(line: 489, column: 13, scope: !1509)
!1511 = !DILocation(line: 490, column: 9, scope: !1509)
!1512 = !DILocation(line: 486, column: 26, scope: !1505, atomGroup: 8, atomRank: 2)
!1513 = !DILocation(line: 486, column: 34, scope: !1505, atomGroup: 9, atomRank: 2)
!1514 = !DILocation(line: 486, column: 19, scope: !1505, atomGroup: 4, atomRank: 1)
!1515 = !DILocation(line: 486, column: 5, scope: !1487, atomGroup: 5, atomRank: 1)
!1516 = distinct !{!1516, !1517, !1518}
!1517 = !DILocation(line: 486, column: 5, scope: !1487)
!1518 = !DILocation(line: 491, column: 5, scope: !1487)
!1519 = !DILocation(line: 492, column: 12, scope: !1487, atomGroup: 12, atomRank: 2)
!1520 = !DILocation(line: 492, column: 5, scope: !1487, atomGroup: 12, atomRank: 1)
!1521 = distinct !DISubprogram(name: "EftVolley_Fire", scope: !2, file: !2, line: 496, type: !1522, scopeLine: 496, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1524, keyInstructions: true)
!1522 = !DISubroutineType(types: !1523)
!1523 = !{null, !20, !1180, !20, !20}
!1524 = !{!1525, !1526, !1527, !1528, !1529, !1530, !1531, !1532, !1533, !1536, !1539, !1556, !1557, !1558, !1564, !1565, !1566, !1567, !1568, !1569, !1570, !1571, !1575}
!1525 = !DILocalVariable(name: "objId", arg: 1, scope: !1521, file: !2, line: 496, type: !20)
!1526 = !DILocalVariable(name: "task", arg: 2, scope: !1521, file: !2, line: 496, type: !1180)
!1527 = !DILocalVariable(name: "phase", arg: 3, scope: !1521, file: !2, line: 496, type: !20)
!1528 = !DILocalVariable(name: "sub", arg: 4, scope: !1521, file: !2, line: 496, type: !20)
!1529 = !DILocalVariable(name: "w", scope: !1521, file: !2, line: 497, type: !270)
!1530 = !DILocalVariable(name: "slot", scope: !1521, file: !2, line: 498, type: !23)
!1531 = !DILocalVariable(name: "n", scope: !1521, file: !2, line: 499, type: !20)
!1532 = !DILocalVariable(name: "i", scope: !1521, file: !2, line: 500, type: !20)
!1533 = !DILocalVariable(name: "shot", scope: !1534, file: !2, line: 509, type: !1495)
!1534 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 508, column: 29)
!1535 = distinct !DILexicalBlock(scope: !1521, file: !2, line: 508, column: 5)
!1536 = !DILocalVariable(name: "count", scope: !1537, file: !2, line: 512, type: !20)
!1537 = distinct !DILexicalBlock(scope: !1538, file: !2, line: 511, column: 24)
!1538 = distinct !DILexicalBlock(scope: !1534, file: !2, line: 511, column: 13)
!1539 = !DILocalVariable(name: "arg", scope: !1537, file: !2, line: 513, type: !1540)
!1540 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVolleyShotArg", file: !16, line: 482, baseType: !1541)
!1541 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVolleyShotArg", file: !16, line: 469, size: 384, elements: !1542)
!1542 = !{!1543, !1544, !1545, !1547, !1548, !1549, !1550, !1551, !1552, !1553, !1554, !1555}
!1543 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !1541, file: !16, line: 470, baseType: !23, size: 32)
!1544 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !1541, file: !16, line: 471, baseType: !137, size: 32, offset: 32)
!1545 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !1541, file: !16, line: 472, baseType: !1546, size: 32, offset: 64)
!1546 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !324, size: 32)
!1547 = !DIDerivedType(tag: DW_TAG_member, name: "shot", scope: !1541, file: !16, line: 473, baseType: !1495, size: 32, offset: 96)
!1548 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1541, file: !16, line: 474, baseType: !360, size: 32, offset: 128)
!1549 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !1541, file: !16, line: 475, baseType: !20, size: 32, offset: 160)
!1550 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1541, file: !16, line: 476, baseType: !20, size: 32, offset: 192)
!1551 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !1541, file: !16, line: 477, baseType: !20, size: 32, offset: 224)
!1552 = !DIDerivedType(tag: DW_TAG_member, name: "sub", scope: !1541, file: !16, line: 478, baseType: !20, size: 32, offset: 256)
!1553 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1541, file: !16, line: 479, baseType: !36, size: 32, offset: 288)
!1554 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !1541, file: !16, line: 480, baseType: !36, size: 32, offset: 320)
!1555 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !1541, file: !16, line: 481, baseType: !36, size: 32, offset: 352)
!1556 = !DILocalVariable(name: "node", scope: !1537, file: !2, line: 515, type: !20)
!1557 = !DILocalVariable(name: "sp", scope: !1537, file: !2, line: 516, type: !1546)
!1558 = !DILocalVariable(name: "__r2l4", scope: !1559, file: !2, line: 547, type: !36)
!1559 = distinct !DILexicalBlock(scope: !1560, file: !2, line: 547, column: 22)
!1560 = distinct !DILexicalBlock(scope: !1561, file: !2, line: 542, column: 43)
!1561 = distinct !DILexicalBlock(scope: !1562, file: !2, line: 542, column: 21)
!1562 = distinct !DILexicalBlock(scope: !1563, file: !2, line: 540, column: 29)
!1563 = distinct !DILexicalBlock(scope: !1537, file: !2, line: 540, column: 17)
!1564 = !DILocalVariable(name: "__r2l5", scope: !1559, file: !2, line: 547, type: !36)
!1565 = !DILocalVariable(name: "__r2l6", scope: !1559, file: !2, line: 547, type: !20)
!1566 = !DILocalVariable(name: "__r2l7", scope: !1559, file: !2, line: 547, type: !20)
!1567 = !DILocalVariable(name: "__r2l8", scope: !1559, file: !2, line: 547, type: !20)
!1568 = !DILocalVariable(name: "__r2l9", scope: !1559, file: !2, line: 547, type: !20)
!1569 = !DILocalVariable(name: "__r2l10", scope: !1559, file: !2, line: 547, type: !1495)
!1570 = !DILocalVariable(name: "__r2l11", scope: !1559, file: !2, line: 547, type: !20)
!1571 = !DILocalVariable(name: "__r2l12", scope: !1572, file: !2, line: 551, type: !41)
!1572 = distinct !DILexicalBlock(scope: !1573, file: !2, line: 551, column: 33)
!1573 = distinct !DILexicalBlock(scope: !1574, file: !2, line: 550, column: 36)
!1574 = distinct !DILexicalBlock(scope: !1537, file: !2, line: 550, column: 17)
!1575 = !DILocalVariable(name: "__r2l13", scope: !1572, file: !2, line: 551, type: !1576)
!1576 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1540, size: 64)
!1577 = distinct !DIAssignID()
!1578 = !DILocation(line: 0, scope: !1537)
!1579 = !DILocation(line: 0, scope: !1521)
!1580 = !DILocation(line: 497, column: 46, scope: !1521)
!1581 = !DILocation(line: 497, column: 46, scope: !1521, atomGroup: 1, atomRank: 2)
!1582 = !DILocation(line: 498, column: 41, scope: !1521)
!1583 = !DILocation(line: 498, column: 41, scope: !1521, atomGroup: 2, atomRank: 2)
!1584 = !DILocation(line: 502, column: 15, scope: !1585, atomGroup: 4, atomRank: 2)
!1585 = distinct !DILexicalBlock(scope: !1521, file: !2, line: 502, column: 9)
!1586 = !DILocation(line: 502, column: 15, scope: !1585, atomGroup: 4, atomRank: 1)
!1587 = !DILocation(line: 503, column: 19, scope: !1588)
!1588 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 502, column: 21)
!1589 = !DILocation(line: 503, column: 26, scope: !1588)
!1590 = !DILocation(line: 503, column: 26, scope: !1588, atomGroup: 5, atomRank: 3)
!1591 = !DILocation(line: 504, column: 15, scope: !1592, atomGroup: 6, atomRank: 1)
!1592 = distinct !DILexicalBlock(scope: !1588, file: !2, line: 504, column: 13)
!1593 = !DILocation(line: 507, column: 5, scope: !1588)
!1594 = !DILocation(line: 508, column: 5, scope: !1521, atomGroup: 277, atomRank: 1)
!1595 = !DILocation(line: 0, scope: !1487, inlinedAt: !1596)
!1596 = distinct !DILocation(line: 509, column: 47, scope: !1534)
!1597 = !DILocation(line: 486, column: 5, scope: !1487, inlinedAt: !1596, atomGroup: 273, atomRank: 1)
!1598 = !DILocation(line: 487, column: 19, scope: !1503, inlinedAt: !1596)
!1599 = !DILocation(line: 487, column: 26, scope: !1503, inlinedAt: !1596, atomGroup: 6, atomRank: 2)
!1600 = !DILocation(line: 487, column: 26, scope: !1503, inlinedAt: !1596, atomGroup: 6, atomRank: 1)
!1601 = !DILocation(line: 489, column: 20, scope: !1509, inlinedAt: !1596)
!1602 = !DILocation(line: 489, column: 13, scope: !1509, inlinedAt: !1596)
!1603 = !DILocation(line: 490, column: 9, scope: !1509, inlinedAt: !1596)
!1604 = !DILocation(line: 486, column: 26, scope: !1505, inlinedAt: !1596, atomGroup: 8, atomRank: 2)
!1605 = !DILocation(line: 486, column: 34, scope: !1505, inlinedAt: !1596, atomGroup: 9, atomRank: 2)
!1606 = !DILocation(line: 486, column: 19, scope: !1505, inlinedAt: !1596, atomGroup: 4, atomRank: 1)
!1607 = !DILocation(line: 486, column: 5, scope: !1487, inlinedAt: !1596, atomGroup: 5, atomRank: 1)
!1608 = distinct !{!1608, !1609, !1610}
!1609 = !DILocation(line: 486, column: 5, scope: !1487, inlinedAt: !1596)
!1610 = !DILocation(line: 491, column: 5, scope: !1487, inlinedAt: !1596)
!1611 = !DILocation(line: 492, column: 12, scope: !1487, inlinedAt: !1596, atomGroup: 12, atomRank: 2)
!1612 = !DILocation(line: 0, scope: !1534)
!1613 = !DILocation(line: 511, column: 18, scope: !1538, atomGroup: 12, atomRank: 2)
!1614 = !DILocation(line: 511, column: 18, scope: !1538, atomGroup: 12, atomRank: 1)
!1615 = !DILocation(line: 512, column: 31, scope: !1537)
!1616 = !DILocation(line: 512, column: 38, scope: !1537)
!1617 = !DILocation(line: 512, column: 38, scope: !1537, atomGroup: 13, atomRank: 3)
!1618 = !DILocation(line: 512, column: 25, scope: !1537, atomGroup: 13, atomRank: 2)
!1619 = !DILocation(line: 513, column: 13, scope: !1537)
!1620 = !DILocation(line: 513, column: 36, scope: !1537, atomGroup: 14, atomRank: 1)
!1621 = distinct !DIAssignID()
!1622 = !DILocation(line: 513, column: 47, scope: !1537, atomGroup: 14, atomRank: 2)
!1623 = distinct !DIAssignID()
!1624 = distinct !DIAssignID()
!1625 = distinct !DIAssignID()
!1626 = !DILocation(line: 513, column: 76, scope: !1537, atomGroup: 14, atomRank: 2)
!1627 = distinct !DIAssignID()
!1628 = !DILocation(line: 513, column: 84, scope: !1537, atomGroup: 14, atomRank: 2)
!1629 = distinct !DIAssignID()
!1630 = distinct !DIAssignID()
!1631 = distinct !DIAssignID()
!1632 = distinct !DIAssignID()
!1633 = distinct !DIAssignID()
!1634 = !DILocation(line: 514, column: 68, scope: !1537, atomGroup: 14, atomRank: 2)
!1635 = distinct !DIAssignID()
!1636 = !DILocation(line: 514, column: 78, scope: !1537, atomGroup: 14, atomRank: 2)
!1637 = distinct !DIAssignID()
!1638 = !DILocation(line: 518, column: 20, scope: !1639)
!1639 = distinct !DILexicalBlock(scope: !1537, file: !2, line: 518, column: 17)
!1640 = !DILocation(line: 518, column: 26, scope: !1639)
!1641 = !DILocation(line: 518, column: 26, scope: !1639, atomGroup: 15, atomRank: 2)
!1642 = !DILocation(line: 518, column: 26, scope: !1639, atomGroup: 15, atomRank: 1)
!1643 = !DILocation(line: 519, column: 23, scope: !1644)
!1644 = distinct !DILexicalBlock(scope: !1639, file: !2, line: 518, column: 36)
!1645 = !DILocation(line: 519, column: 29, scope: !1644)
!1646 = !DILocation(line: 519, column: 29, scope: !1644, atomGroup: 16, atomRank: 2)
!1647 = !DILocation(line: 519, column: 29, scope: !1644, atomGroup: 16, atomRank: 1)
!1648 = !DILocation(line: 520, column: 26, scope: !1644)
!1649 = !DILocation(line: 520, column: 24, scope: !1644, atomGroup: 17, atomRank: 2)
!1650 = !DILocation(line: 521, column: 23, scope: !1644, atomGroup: 18, atomRank: 2)
!1651 = !DILocation(line: 522, column: 26, scope: !1644, atomGroup: 19, atomRank: 1)
!1652 = !DILocation(line: 523, column: 32, scope: !1644)
!1653 = !DILocation(line: 523, column: 37, scope: !1644, atomGroup: 20, atomRank: 1)
!1654 = !DILocation(line: 524, column: 68, scope: !1644)
!1655 = !DILocation(line: 524, column: 52, scope: !1644)
!1656 = !DILocation(line: 524, column: 17, scope: !1644)
!1657 = !DILocation(line: 525, column: 26, scope: !1644, atomGroup: 21, atomRank: 1)
!1658 = distinct !DIAssignID()
!1659 = !DILocation(line: 526, column: 13, scope: !1644)
!1660 = !DILocation(line: 527, column: 21, scope: !1661)
!1661 = distinct !DILexicalBlock(scope: !1662, file: !2, line: 527, column: 21)
!1662 = distinct !DILexicalBlock(scope: !1639, file: !2, line: 526, column: 20)
!1663 = !DILocation(line: 527, column: 64, scope: !1661, atomGroup: 22, atomRank: 2)
!1664 = !DILocation(line: 527, column: 64, scope: !1661, atomGroup: 22, atomRank: 1)
!1665 = !DILocation(line: 528, column: 27, scope: !1666)
!1666 = distinct !DILexicalBlock(scope: !1661, file: !2, line: 527, column: 70)
!1667 = !DILocation(line: 528, column: 33, scope: !1666)
!1668 = !DILocation(line: 528, column: 33, scope: !1666, atomGroup: 23, atomRank: 2)
!1669 = !DILocation(line: 528, column: 33, scope: !1666, atomGroup: 23, atomRank: 1)
!1670 = !DILocation(line: 529, column: 17, scope: !1666)
!1671 = !DILocation(line: 530, column: 32, scope: !1662, atomGroup: 24, atomRank: 2)
!1672 = !DILocation(line: 0, scope: !1639)
!1673 = !DILocation(line: 532, column: 20, scope: !1674)
!1674 = distinct !DILexicalBlock(scope: !1537, file: !2, line: 532, column: 17)
!1675 = !DILocation(line: 532, column: 26, scope: !1674)
!1676 = !DILocation(line: 532, column: 26, scope: !1674, atomGroup: 25, atomRank: 2)
!1677 = !DILocation(line: 0, scope: !1674)
!1678 = !DILocation(line: 532, column: 26, scope: !1674, atomGroup: 25, atomRank: 1)
!1679 = !DILocation(line: 533, column: 17, scope: !1680)
!1680 = distinct !DILexicalBlock(scope: !1674, file: !2, line: 532, column: 36)
!1681 = !DILocation(line: 534, column: 17, scope: !1680)
!1682 = !DILocation(line: 535, column: 70, scope: !1680)
!1683 = !DILocation(line: 535, column: 17, scope: !1680)
!1684 = !DILocation(line: 536, column: 13, scope: !1680)
!1685 = !DILocation(line: 537, column: 17, scope: !1686)
!1686 = distinct !DILexicalBlock(scope: !1674, file: !2, line: 536, column: 20)
!1687 = !DILocation(line: 538, column: 17, scope: !1686)
!1688 = !DILocation(line: 550, column: 20, scope: !1574)
!1689 = !DILocation(line: 540, column: 23, scope: !1563, atomGroup: 26, atomRank: 1)
!1690 = !DILocation(line: 541, column: 39, scope: !1562)
!1691 = !DILocation(line: 541, column: 46, scope: !1562)
!1692 = !DILocation(line: 541, column: 28, scope: !1562)
!1693 = !DILocation(line: 541, column: 51, scope: !1562, atomGroup: 27, atomRank: 2)
!1694 = !DILocation(line: 541, column: 26, scope: !1562, atomGroup: 27, atomRank: 1)
!1695 = distinct !DIAssignID()
!1696 = !DILocation(line: 542, column: 32, scope: !1561)
!1697 = !DILocation(line: 542, column: 32, scope: !1561, atomGroup: 28, atomRank: 2)
!1698 = !DILocation(line: 542, column: 21, scope: !1561, atomGroup: 28, atomRank: 1)
!1699 = !DILocation(line: 543, column: 33, scope: !1700)
!1700 = distinct !DILexicalBlock(scope: !1560, file: !2, line: 543, column: 25)
!1701 = !DILocation(line: 543, column: 39, scope: !1700)
!1702 = !DILocation(line: 543, column: 39, scope: !1700, atomGroup: 29, atomRank: 2)
!1703 = !DILocation(line: 543, column: 25, scope: !1700, atomGroup: 29, atomRank: 1)
!1704 = !DILocation(line: 544, column: 71, scope: !1705)
!1705 = distinct !DILexicalBlock(scope: !1700, file: !2, line: 543, column: 45)
!1706 = !DILocation(line: 544, column: 38, scope: !1705, atomGroup: 30, atomRank: 2)
!1707 = !DILocation(line: 544, column: 36, scope: !1705, atomGroup: 30, atomRank: 1)
!1708 = !DILocation(line: 546, column: 33, scope: !1560)
!1709 = !DILocation(line: 545, column: 21, scope: !1705)
!1710 = !DILocation(line: 546, column: 33, scope: !1560, atomGroup: 31, atomRank: 2)
!1711 = !DILocation(line: 546, column: 33, scope: !1560, atomGroup: 31, atomRank: 1)
!1712 = !DILocation(line: 547, column: 49, scope: !1559, atomGroup: 32, atomRank: 2)
!1713 = !DILocation(line: 0, scope: !1559)
!1714 = !DILocation(line: 547, column: 81, scope: !1559, atomGroup: 33, atomRank: 2)
!1715 = !DILocation(line: 547, column: 143, scope: !1559, atomGroup: 35, atomRank: 2)
!1716 = !DILocation(line: 547, column: 176, scope: !1559, atomGroup: 36, atomRank: 2)
!1717 = !DILocation(line: 547, column: 230, scope: !1559)
!1718 = !DILocation(line: 547, column: 227, scope: !1559)
!1719 = !DILocalVariable(name: "set", arg: 1, scope: !1720, file: !2, line: 1140, type: !406)
!1720 = distinct !DISubprogram(name: "EftEmit_GetAimKind", scope: !2, file: !2, line: 1140, type: !1721, scopeLine: 1140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1723, keyInstructions: true)
!1721 = !DISubroutineType(types: !1722)
!1722 = !{!20, !406}
!1723 = !{!1719}
!1724 = !DILocation(line: 0, scope: !1720, inlinedAt: !1725)
!1725 = distinct !DILocation(line: 547, column: 208, scope: !1559)
!1726 = !DILocation(line: 1141, column: 17, scope: !1720, inlinedAt: !1725)
!1727 = !DILocation(line: 1141, column: 23, scope: !1720, inlinedAt: !1725)
!1728 = !DILocation(line: 1141, column: 23, scope: !1720, inlinedAt: !1725, atomGroup: 1, atomRank: 3)
!1729 = !DILocation(line: 1141, column: 12, scope: !1720, inlinedAt: !1725, atomGroup: 1, atomRank: 2)
!1730 = !DILocation(line: 547, column: 299, scope: !1559)
!1731 = !DILocation(line: 548, column: 17, scope: !1560)
!1732 = !DILocation(line: 550, column: 26, scope: !1574)
!1733 = !DILocation(line: 550, column: 26, scope: !1574, atomGroup: 40, atomRank: 2)
!1734 = !DILocation(line: 550, column: 26, scope: !1574, atomGroup: 40, atomRank: 1)
!1735 = !DILocation(line: 551, column: 85, scope: !1572)
!1736 = !DILocation(line: 551, column: 110, scope: !1572)
!1737 = !DILocation(line: 551, column: 117, scope: !1572)
!1738 = !DILocation(line: 551, column: 117, scope: !1572, atomGroup: 42, atomRank: 2)
!1739 = !DILocation(line: 0, scope: !1572)
!1740 = !DILocation(line: 551, column: 192, scope: !1572)
!1741 = !DILocation(line: 551, column: 155, scope: !1572, atomGroup: 41, atomRank: 2)
!1742 = !DILocation(line: 552, column: 13, scope: !1573)
!1743 = !DILocation(line: 553, column: 32, scope: !1744, atomGroup: 44, atomRank: 3)
!1744 = distinct !DILexicalBlock(scope: !1574, file: !2, line: 552, column: 20)
!1745 = !DILocation(line: 0, scope: !1574)
!1746 = !DILocation(line: 555, column: 19, scope: !1537)
!1747 = !DILocation(line: 555, column: 25, scope: !1537)
!1748 = !DILocation(line: 555, column: 25, scope: !1537, atomGroup: 45, atomRank: 2)
!1749 = !DILocation(line: 555, column: 25, scope: !1537, atomGroup: 45, atomRank: 1)
!1750 = !DILocation(line: 556, column: 20, scope: !1751)
!1751 = distinct !DILexicalBlock(scope: !1537, file: !2, line: 556, column: 17)
!1752 = !DILocation(line: 556, column: 26, scope: !1751)
!1753 = !DILocation(line: 556, column: 26, scope: !1751, atomGroup: 46, atomRank: 2)
!1754 = !DILocation(line: 556, column: 26, scope: !1751, atomGroup: 46, atomRank: 1)
!1755 = !DILocation(line: 557, column: 17, scope: !1756)
!1756 = distinct !DILexicalBlock(scope: !1751, file: !2, line: 556, column: 36)
!1757 = !DILocation(line: 559, column: 20, scope: !1758)
!1758 = distinct !DILexicalBlock(scope: !1537, file: !2, line: 559, column: 17)
!1759 = !DILocation(line: 558, column: 13, scope: !1756)
!1760 = !DILocation(line: 559, column: 26, scope: !1758)
!1761 = !DILocation(line: 559, column: 26, scope: !1758, atomGroup: 47, atomRank: 2)
!1762 = !DILocation(line: 559, column: 26, scope: !1758, atomGroup: 47, atomRank: 1)
!1763 = !DILocation(line: 560, column: 48, scope: !1764)
!1764 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 559, column: 36)
!1765 = !DILocation(line: 560, column: 42, scope: !1764)
!1766 = !DILocation(line: 560, column: 17, scope: !1764)
!1767 = !DILocation(line: 561, column: 26, scope: !1768)
!1768 = distinct !DILexicalBlock(scope: !1764, file: !2, line: 561, column: 21)
!1769 = !DILocation(line: 561, column: 40, scope: !1768)
!1770 = !DILocation(line: 561, column: 32, scope: !1768, atomGroup: 48, atomRank: 2)
!1771 = !DILocation(line: 561, column: 21, scope: !1768, atomGroup: 48, atomRank: 1)
!1772 = !DILocation(line: 562, column: 48, scope: !1773)
!1773 = distinct !DILexicalBlock(scope: !1768, file: !2, line: 561, column: 46)
!1774 = !DILocation(line: 562, column: 42, scope: !1773)
!1775 = !DILocation(line: 562, column: 21, scope: !1773)
!1776 = !DILocation(line: 563, column: 17, scope: !1773)
!1777 = !DILocation(line: 565, column: 23, scope: !1778, atomGroup: 49, atomRank: 1)
!1778 = distinct !DILexicalBlock(scope: !1537, file: !2, line: 565, column: 17)
!1779 = !DILocation(line: 566, column: 27, scope: !1780)
!1780 = distinct !DILexicalBlock(scope: !1781, file: !2, line: 566, column: 21)
!1781 = distinct !DILexicalBlock(scope: !1778, file: !2, line: 565, column: 29)
!1782 = !DILocation(line: 566, column: 33, scope: !1780)
!1783 = !DILocation(line: 566, column: 33, scope: !1780, atomGroup: 50, atomRank: 2)
!1784 = !DILocation(line: 566, column: 33, scope: !1780, atomGroup: 50, atomRank: 1)
!1785 = !DILocation(line: 567, column: 48, scope: !1786)
!1786 = distinct !DILexicalBlock(scope: !1780, file: !2, line: 566, column: 38)
!1787 = !DILocation(line: 567, column: 42, scope: !1786)
!1788 = !DILocation(line: 567, column: 21, scope: !1786)
!1789 = !DILocation(line: 568, column: 17, scope: !1786)
!1790 = !DILocation(line: 570, column: 44, scope: !1791)
!1791 = distinct !DILexicalBlock(scope: !1778, file: !2, line: 569, column: 20)
!1792 = !DILocation(line: 570, column: 38, scope: !1791)
!1793 = !DILocation(line: 570, column: 17, scope: !1791)
!1794 = !DILocation(line: 571, column: 45, scope: !1791)
!1795 = !DILocation(line: 571, column: 39, scope: !1791)
!1796 = !DILocation(line: 571, column: 17, scope: !1791)
!1797 = !DILocation(line: 573, column: 22, scope: !1537)
!1798 = !DILocation(line: 573, column: 22, scope: !1537, atomGroup: 51, atomRank: 2)
!1799 = !DILocation(line: 573, column: 22, scope: !1537, atomGroup: 51, atomRank: 1)
!1800 = !DILocation(line: 574, column: 21, scope: !1537)
!1801 = !DILocation(line: 574, column: 21, scope: !1537, atomGroup: 52, atomRank: 2)
!1802 = !DILocation(line: 574, column: 21, scope: !1537, atomGroup: 52, atomRank: 1)
!1803 = !DILocation(line: 575, column: 23, scope: !1804, atomGroup: 53, atomRank: 1)
!1804 = distinct !DILexicalBlock(scope: !1537, file: !2, line: 575, column: 17)
!1805 = !DILocation(line: 573, column: 22, scope: !1537, atomGroup: 274, atomRank: 2)
!1806 = !DILocation(line: 573, column: 22, scope: !1537, atomGroup: 274, atomRank: 1)
!1807 = !DILocation(line: 574, column: 21, scope: !1537, atomGroup: 275, atomRank: 2)
!1808 = !DILocation(line: 574, column: 21, scope: !1537, atomGroup: 275, atomRank: 1)
!1809 = !DILocation(line: 576, column: 27, scope: !1810)
!1810 = distinct !DILexicalBlock(scope: !1804, file: !2, line: 575, column: 29)
!1811 = !DILocation(line: 576, column: 27, scope: !1810, atomGroup: 54, atomRank: 2)
!1812 = !DILocation(line: 576, column: 27, scope: !1810, atomGroup: 54, atomRank: 1)
!1813 = !DILocation(line: 577, column: 13, scope: !1810)
!1814 = !DILocation(line: 578, column: 9, scope: !1538)
!1815 = !DILocation(line: 578, column: 9, scope: !1537)
!1816 = !DILocation(line: 508, column: 25, scope: !1535, atomGroup: 55, atomRank: 2)
!1817 = !DILocation(line: 508, column: 19, scope: !1535, atomGroup: 9, atomRank: 1)
!1818 = !DILocation(line: 508, column: 5, scope: !1521, atomGroup: 10, atomRank: 1)
!1819 = distinct !{!1819, !1820, !1821}
!1820 = !DILocation(line: 508, column: 5, scope: !1521)
!1821 = !DILocation(line: 579, column: 5, scope: !1521)
!1822 = !DILocation(line: 580, column: 1, scope: !1521, atomGroup: 57, atomRank: 1)
!1823 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !2, file: !2, line: 50, type: !1824, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1824 = !DISubroutineType(types: !1825)
!1825 = !{null, !20, !20, !1826}
!1826 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !285, size: 64)
!1827 = !DISubprogram(name: "BtlCharApi_ObjQuery24D610", scope: !2, file: !2, line: 51, type: !1828, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1828 = !DISubroutineType(types: !1829)
!1829 = !{!20, !20, !20, !20}
!1830 = !DISubprogram(name: "Vec4_Copy", scope: !2, file: !2, line: 19, type: !1831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1831 = !DISubroutineType(types: !1832)
!1832 = !{null, !1826, !1826}
!1833 = !DISubprogram(name: "EftVolleyAim_Spread", scope: !2, file: !2, line: 90, type: !1834, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1834 = !DISubroutineType(types: !1835)
!1835 = !{null, !20, !1826, !20, !20, !20, !20, !20}
!1836 = !DISubprogram(name: "EftVolleyAim_GetNodeSide", scope: !2, file: !2, line: 88, type: !1837, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1837 = !DISubroutineType(types: !1838)
!1838 = !{!20, !20}
!1839 = !DILocation(line: 0, scope: !1720)
!1840 = !DILocation(line: 1141, column: 17, scope: !1720)
!1841 = !DILocation(line: 1141, column: 23, scope: !1720)
!1842 = !DILocation(line: 1141, column: 23, scope: !1720, atomGroup: 1, atomRank: 3)
!1843 = !DILocation(line: 1141, column: 12, scope: !1720, atomGroup: 1, atomRank: 2)
!1844 = !DILocation(line: 1141, column: 5, scope: !1720, atomGroup: 1, atomRank: 1)
!1845 = !DISubprogram(name: "EftVolleyAim_InitShot", scope: !2, file: !2, line: 89, type: !1846, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1846 = !DISubroutineType(types: !1847)
!1847 = !{null, !20, !1490, !20, !20, !20, !20, !36, !36}
!1848 = !DISubprogram(name: "BtlTask_GetParent", scope: !2, file: !2, line: 45, type: !1849, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1849 = !DISubroutineType(types: !1850)
!1850 = !{!1180, !1180}
!1851 = !DISubprogram(name: "EftBlastObj_CreateWithModel", scope: !2, file: !2, line: 74, type: !1852, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1852 = !DISubroutineType(types: !1853)
!1853 = !{!1090, !1576, !1854}
!1854 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!1855 = !DISubprogram(name: "EftBlastObj_Create", scope: !2, file: !2, line: 73, type: !1856, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1856 = !DISubroutineType(types: !1857)
!1857 = !{!1090, !1576}
!1858 = !DISubprogram(name: "EftBlastObj_SetSel", scope: !2, file: !2, line: 77, type: !1859, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1859 = !DISubroutineType(types: !1860)
!1860 = !{null, !1090, !20, !20, !20}
!1861 = !DISubprogram(name: "EftBlastObj_SetModelAnim", scope: !2, file: !2, line: 81, type: !1862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1862 = !DISubroutineType(types: !1863)
!1863 = !{null, !1090, !20}
!1864 = !DISubprogram(name: "EftBlastObj_MarkLast", scope: !2, file: !2, line: 82, type: !1865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1865 = !DISubroutineType(types: !1866)
!1866 = !{null, !1090}
!1867 = !DISubprogram(name: "EftBlastObj_SetNoHit", scope: !2, file: !2, line: 80, type: !1862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1868 = !DISubprogram(name: "EftBlastObj_SetFrozen", scope: !2, file: !2, line: 79, type: !1862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1869 = distinct !DISubprogram(name: "EftVolley_PruneShots", scope: !2, file: !2, line: 583, type: !1870, scopeLine: 583, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1872, keyInstructions: true)
!1870 = !DISubroutineType(types: !1871)
!1871 = !{!20, !1180}
!1872 = !{!1873, !1874, !1875, !1876}
!1873 = !DILocalVariable(name: "task", arg: 1, scope: !1869, file: !2, line: 583, type: !1180)
!1874 = !DILocalVariable(name: "alive", scope: !1869, file: !2, line: 584, type: !20)
!1875 = !DILocalVariable(name: "shot", scope: !1869, file: !2, line: 585, type: !1495)
!1876 = !DILocalVariable(name: "i", scope: !1869, file: !2, line: 586, type: !20)
!1877 = !DILocation(line: 0, scope: !1869)
!1878 = !DILocation(line: 585, column: 83, scope: !1869)
!1879 = !DILocation(line: 585, column: 90, scope: !1869)
!1880 = !DILocation(line: 588, column: 5, scope: !1869, atomGroup: 279, atomRank: 1)
!1881 = !DILocation(line: 589, column: 39, scope: !1882)
!1882 = distinct !DILexicalBlock(scope: !1883, file: !2, line: 589, column: 13)
!1883 = distinct !DILexicalBlock(scope: !1884, file: !2, line: 588, column: 38)
!1884 = distinct !DILexicalBlock(scope: !1869, file: !2, line: 588, column: 5)
!1885 = !DILocation(line: 589, column: 33, scope: !1882)
!1886 = !DILocation(line: 589, column: 13, scope: !1882)
!1887 = !DILocation(line: 589, column: 13, scope: !1882, atomGroup: 6, atomRank: 2)
!1888 = !DILocation(line: 589, column: 13, scope: !1882, atomGroup: 6, atomRank: 1)
!1889 = !DILocation(line: 592, column: 26, scope: !1890, atomGroup: 8, atomRank: 1)
!1890 = distinct !DILexicalBlock(scope: !1882, file: !2, line: 591, column: 16)
!1891 = !DILocation(line: 588, column: 26, scope: !1884, atomGroup: 9, atomRank: 2)
!1892 = !DILocation(line: 588, column: 34, scope: !1884, atomGroup: 10, atomRank: 2)
!1893 = !DILocation(line: 588, column: 19, scope: !1884, atomGroup: 4, atomRank: 1)
!1894 = !DILocation(line: 588, column: 5, scope: !1869, atomGroup: 5, atomRank: 1)
!1895 = distinct !{!1895, !1896, !1897}
!1896 = !DILocation(line: 588, column: 5, scope: !1869)
!1897 = !DILocation(line: 594, column: 5, scope: !1869)
!1898 = !DILocation(line: 595, column: 5, scope: !1869, atomGroup: 13, atomRank: 1)
!1899 = !DISubprogram(name: "EftBlastObj_IsAlive", scope: !2, file: !2, line: 76, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1900 = !DISubroutineType(types: !1901)
!1901 = !{!20, !1090}
!1902 = distinct !DISubprogram(name: "EftVolley_UpdateShots", scope: !2, file: !2, line: 599, type: !1903, scopeLine: 599, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1905, keyInstructions: true)
!1903 = !DISubroutineType(types: !1904)
!1904 = !{!20, !20, !1180}
!1905 = !{!1906, !1907, !1908, !1909, !1910, !1911, !1914}
!1906 = !DILocalVariable(name: "objId", arg: 1, scope: !1902, file: !2, line: 599, type: !20)
!1907 = !DILocalVariable(name: "task", arg: 2, scope: !1902, file: !2, line: 599, type: !1180)
!1908 = !DILocalVariable(name: "phase", scope: !1902, file: !2, line: 600, type: !20)
!1909 = !DILocalVariable(name: "i", scope: !1902, file: !2, line: 601, type: !20)
!1910 = !DILocalVariable(name: "w", scope: !1902, file: !2, line: 602, type: !270)
!1911 = !DILocalVariable(name: "shot", scope: !1912, file: !2, line: 625, type: !1495)
!1912 = distinct !DILexicalBlock(scope: !1913, file: !2, line: 624, column: 30)
!1913 = distinct !DILexicalBlock(scope: !1902, file: !2, line: 624, column: 5)
!1914 = !DILocalVariable(name: "flag2", scope: !1915, file: !2, line: 628, type: !20)
!1915 = distinct !DILexicalBlock(scope: !1916, file: !2, line: 627, column: 48)
!1916 = distinct !DILexicalBlock(scope: !1912, file: !2, line: 627, column: 13)
!1917 = !DILocation(line: 0, scope: !1902)
!1918 = !DILocation(line: 602, column: 46, scope: !1902)
!1919 = !DILocation(line: 602, column: 46, scope: !1902, atomGroup: 3, atomRank: 2)
!1920 = !DILocation(line: 605, column: 9, scope: !1921)
!1921 = distinct !DILexicalBlock(scope: !1902, file: !2, line: 605, column: 9)
!1922 = !DILocation(line: 605, column: 9, scope: !1921, atomGroup: 4, atomRank: 2)
!1923 = !DILocation(line: 605, column: 9, scope: !1921, atomGroup: 4, atomRank: 1)
!1924 = !DILocation(line: 607, column: 16, scope: !1925)
!1925 = distinct !DILexicalBlock(scope: !1921, file: !2, line: 607, column: 16)
!1926 = !DILocation(line: 607, column: 16, scope: !1925, atomGroup: 6, atomRank: 2)
!1927 = !DILocation(line: 607, column: 16, scope: !1925, atomGroup: 6, atomRank: 1)
!1928 = !DILocation(line: 610, column: 9, scope: !1929)
!1929 = distinct !DILexicalBlock(scope: !1925, file: !2, line: 607, column: 44)
!1930 = !DILocation(line: 611, column: 5, scope: !1929)
!1931 = !DILocation(line: 611, column: 16, scope: !1932)
!1932 = distinct !DILexicalBlock(scope: !1925, file: !2, line: 611, column: 16)
!1933 = !DILocation(line: 611, column: 16, scope: !1932, atomGroup: 9, atomRank: 2)
!1934 = !DILocation(line: 611, column: 16, scope: !1932, atomGroup: 9, atomRank: 1)
!1935 = !DILocation(line: 614, column: 16, scope: !1936)
!1936 = distinct !DILexicalBlock(scope: !1932, file: !2, line: 614, column: 16)
!1937 = !DILocation(line: 614, column: 16, scope: !1936, atomGroup: 12, atomRank: 2)
!1938 = !DILocation(line: 614, column: 16, scope: !1936, atomGroup: 12, atomRank: 1)
!1939 = !DILocation(line: 617, column: 16, scope: !1940)
!1940 = distinct !DILexicalBlock(scope: !1936, file: !2, line: 617, column: 16)
!1941 = !DILocation(line: 617, column: 16, scope: !1940, atomGroup: 15, atomRank: 2)
!1942 = !DILocation(line: 617, column: 16, scope: !1940, atomGroup: 15, atomRank: 1)
!1943 = !DILocation(line: 621, column: 49, scope: !1944)
!1944 = distinct !DILexicalBlock(scope: !1902, file: !2, line: 621, column: 9)
!1945 = !DILocation(line: 621, column: 46, scope: !1944)
!1946 = !DILocalVariable(name: "set", arg: 1, scope: !1947, file: !2, line: 1165, type: !406)
!1947 = distinct !DISubprogram(name: "EftEmit_GetPhaseMask", scope: !2, file: !2, line: 1165, type: !1721, scopeLine: 1165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1948, keyInstructions: true)
!1948 = !{!1946}
!1949 = !DILocation(line: 0, scope: !1947, inlinedAt: !1950)
!1950 = distinct !DILocation(line: 621, column: 25, scope: !1944)
!1951 = !DILocation(line: 1166, column: 17, scope: !1947, inlinedAt: !1950)
!1952 = !DILocation(line: 1166, column: 23, scope: !1947, inlinedAt: !1950)
!1953 = !DILocation(line: 1166, column: 23, scope: !1947, inlinedAt: !1950, atomGroup: 1, atomRank: 3)
!1954 = !DILocation(line: 1166, column: 12, scope: !1947, inlinedAt: !1950, atomGroup: 1, atomRank: 2)
!1955 = !DILocation(line: 621, column: 65, scope: !1944, atomGroup: 19, atomRank: 2)
!1956 = !DILocation(line: 621, column: 20, scope: !1944, atomGroup: 19, atomRank: 1)
!1957 = !DILocation(line: 622, column: 9, scope: !1958)
!1958 = distinct !DILexicalBlock(scope: !1944, file: !2, line: 621, column: 71)
!1959 = !DILocation(line: 623, column: 5, scope: !1958)
!1960 = !DILocation(line: 624, column: 5, scope: !1902, atomGroup: 281, atomRank: 1)
!1961 = !DILocation(line: 625, column: 48, scope: !1912, atomGroup: 23, atomRank: 2)
!1962 = !DILocation(line: 0, scope: !1912)
!1963 = !DILocation(line: 627, column: 39, scope: !1916)
!1964 = !DILocation(line: 627, column: 33, scope: !1916)
!1965 = !DILocation(line: 627, column: 13, scope: !1916)
!1966 = !DILocation(line: 627, column: 13, scope: !1916, atomGroup: 24, atomRank: 2)
!1967 = !DILocation(line: 627, column: 13, scope: !1916, atomGroup: 24, atomRank: 1)
!1968 = !DILocation(line: 0, scope: !1915)
!1969 = !DILocation(line: 630, column: 23, scope: !1970)
!1970 = distinct !DILexicalBlock(scope: !1915, file: !2, line: 630, column: 17)
!1971 = !DILocation(line: 633, column: 29, scope: !1972)
!1972 = distinct !DILexicalBlock(scope: !1915, file: !2, line: 633, column: 17)
!1973 = !DILocation(line: 633, column: 29, scope: !1972, atomGroup: 28, atomRank: 2)
!1974 = !DILocation(line: 633, column: 29, scope: !1972, atomGroup: 28, atomRank: 1)
!1975 = !DILocation(line: 630, column: 29, scope: !1970, atomGroup: 26, atomRank: 1)
!1976 = !DILocation(line: 634, column: 44, scope: !1977)
!1977 = distinct !DILexicalBlock(scope: !1972, file: !2, line: 633, column: 34)
!1978 = !DILocation(line: 634, column: 57, scope: !1977)
!1979 = !DILocation(line: 634, column: 50, scope: !1977)
!1980 = !DILocation(line: 634, column: 77, scope: !1977)
!1981 = !DILocation(line: 634, column: 86, scope: !1977)
!1982 = !DILocation(line: 634, column: 95, scope: !1977)
!1983 = !DILocation(line: 634, column: 17, scope: !1977)
!1984 = !DILocation(line: 635, column: 45, scope: !1977)
!1985 = !DILocation(line: 635, column: 39, scope: !1977)
!1986 = !DILocation(line: 635, column: 17, scope: !1977)
!1987 = !DILocation(line: 636, column: 13, scope: !1977)
!1988 = !DILocation(line: 637, column: 20, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1915, file: !2, line: 637, column: 17)
!1990 = !DILocation(line: 637, column: 26, scope: !1989)
!1991 = !DILocation(line: 637, column: 26, scope: !1989, atomGroup: 29, atomRank: 2)
!1992 = !DILocation(line: 637, column: 26, scope: !1989, atomGroup: 29, atomRank: 1)
!1993 = !DILocation(line: 638, column: 40, scope: !1994)
!1994 = distinct !DILexicalBlock(scope: !1989, file: !2, line: 637, column: 36)
!1995 = !DILocation(line: 638, column: 34, scope: !1994)
!1996 = !DILocation(line: 638, column: 17, scope: !1994)
!1997 = !DILocation(line: 639, column: 13, scope: !1994)
!1998 = !DILocation(line: 640, column: 19, scope: !1915)
!1999 = !DILocation(line: 640, column: 24, scope: !1915)
!2000 = !DILocation(line: 640, column: 24, scope: !1915, atomGroup: 30, atomRank: 2)
!2001 = !DILocation(line: 640, column: 24, scope: !1915, atomGroup: 30, atomRank: 1)
!2002 = !DILocation(line: 641, column: 9, scope: !1915)
!2003 = !DILocation(line: 624, column: 26, scope: !1913, atomGroup: 31, atomRank: 2)
!2004 = !DILocation(line: 624, column: 19, scope: !1913, atomGroup: 21, atomRank: 1)
!2005 = !DILocation(line: 624, column: 5, scope: !1902, atomGroup: 22, atomRank: 1)
!2006 = distinct !{!2006, !2007, !2008}
!2007 = !DILocation(line: 624, column: 5, scope: !1902)
!2008 = !DILocation(line: 642, column: 5, scope: !1902)
!2009 = !DILocation(line: 0, scope: !1869, inlinedAt: !2010)
!2010 = distinct !DILocation(line: 643, column: 12, scope: !1902)
!2011 = !DILocation(line: 585, column: 83, scope: !1869, inlinedAt: !2010)
!2012 = !DILocation(line: 585, column: 90, scope: !1869, inlinedAt: !2010)
!2013 = !DILocation(line: 588, column: 5, scope: !1869, inlinedAt: !2010, atomGroup: 279, atomRank: 1)
!2014 = !DILocation(line: 589, column: 39, scope: !1882, inlinedAt: !2010)
!2015 = !DILocation(line: 589, column: 33, scope: !1882, inlinedAt: !2010)
!2016 = !DILocation(line: 589, column: 13, scope: !1882, inlinedAt: !2010)
!2017 = !DILocation(line: 589, column: 13, scope: !1882, inlinedAt: !2010, atomGroup: 6, atomRank: 2)
!2018 = !DILocation(line: 589, column: 13, scope: !1882, inlinedAt: !2010, atomGroup: 6, atomRank: 1)
!2019 = !DILocation(line: 592, column: 26, scope: !1890, inlinedAt: !2010, atomGroup: 8, atomRank: 1)
!2020 = !DILocation(line: 588, column: 26, scope: !1884, inlinedAt: !2010, atomGroup: 9, atomRank: 2)
!2021 = !DILocation(line: 588, column: 34, scope: !1884, inlinedAt: !2010, atomGroup: 10, atomRank: 2)
!2022 = !DILocation(line: 588, column: 19, scope: !1884, inlinedAt: !2010, atomGroup: 4, atomRank: 1)
!2023 = !DILocation(line: 588, column: 5, scope: !1869, inlinedAt: !2010, atomGroup: 5, atomRank: 1)
!2024 = distinct !{!2024, !2025, !2026}
!2025 = !DILocation(line: 588, column: 5, scope: !1869, inlinedAt: !2010)
!2026 = !DILocation(line: 594, column: 5, scope: !1869, inlinedAt: !2010)
!2027 = !DILocation(line: 643, column: 5, scope: !1902, atomGroup: 34, atomRank: 1)
!2028 = !DISubprogram(name: "EftShot_TestBits", scope: !2, file: !2, line: 54, type: !1413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2029 = !DISubprogram(name: "EftTechEvt_RequestRestart", scope: !2, file: !2, line: 70, type: !1357, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2030 = !DILocation(line: 0, scope: !1947)
!2031 = !DILocation(line: 1166, column: 17, scope: !1947)
!2032 = !DILocation(line: 1166, column: 23, scope: !1947)
!2033 = !DILocation(line: 1166, column: 23, scope: !1947, atomGroup: 1, atomRank: 3)
!2034 = !DILocation(line: 1166, column: 12, scope: !1947, atomGroup: 1, atomRank: 2)
!2035 = !DILocation(line: 1166, column: 5, scope: !1947, atomGroup: 1, atomRank: 1)
!2036 = !DISubprogram(name: "EftVolleyAim_Update", scope: !2, file: !2, line: 91, type: !2037, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2037 = !DISubroutineType(types: !2038)
!2038 = !{null, !20, !1490, !1826, !20, !36, !36, !36}
!2039 = !DISubprogram(name: "EftBlastObj_SetTarget", scope: !2, file: !2, line: 78, type: !2040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2040 = !DISubroutineType(types: !2041)
!2041 = !{null, !1090, !20, !1490}
!2042 = !DISubprogram(name: "EftBlastObj_Stop", scope: !2, file: !2, line: 75, type: !1865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2043 = distinct !DISubprogram(name: "EftVolley_Aim", scope: !2, file: !2, line: 651, type: !2044, scopeLine: 651, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2046, keyInstructions: true)
!2044 = !DISubroutineType(types: !2045)
!2045 = !{null, !20, !1180, !1826, !20}
!2046 = !{!2047, !2048, !2049, !2050, !2051, !2052, !2053, !2054, !2063, !2071, !2072}
!2047 = !DILocalVariable(name: "objId", arg: 1, scope: !2043, file: !2, line: 651, type: !20)
!2048 = !DILocalVariable(name: "task", arg: 2, scope: !2043, file: !2, line: 651, type: !1180)
!2049 = !DILocalVariable(name: "target", arg: 3, scope: !2043, file: !2, line: 651, type: !1826)
!2050 = !DILocalVariable(name: "bySlot", arg: 4, scope: !2043, file: !2, line: 651, type: !20)
!2051 = !DILocalVariable(name: "w", scope: !2043, file: !2, line: 652, type: !270)
!2052 = !DILocalVariable(name: "slot", scope: !2043, file: !2, line: 653, type: !23)
!2053 = !DILocalVariable(name: "kind", scope: !2043, file: !2, line: 654, type: !20)
!2054 = !DILocalVariable(name: "m", scope: !2055, file: !2, line: 667, type: !2057)
!2055 = distinct !DILexicalBlock(scope: !2056, file: !2, line: 666, column: 13)
!2056 = distinct !DILexicalBlock(scope: !2043, file: !2, line: 662, column: 19)
!2057 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !286, line: 27, baseType: !2058)
!2058 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !286, line: 25, size: 512, elements: !2059)
!2059 = !{!2060}
!2060 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !2058, file: !286, line: 26, baseType: !2061, size: 512)
!2061 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 512, elements: !2062)
!2062 = !{!125, !125}
!2063 = !DILocalVariable(name: "fwd", scope: !2055, file: !2, line: 668, type: !2064)
!2064 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4A", file: !16, line: 442, baseType: !2065)
!2065 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4A", file: !16, line: 440, size: 128, align: 64, elements: !2066)
!2066 = !{!2067, !2068, !2069, !2070}
!2067 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2065, file: !16, line: 441, baseType: !36, size: 32)
!2068 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2065, file: !16, line: 441, baseType: !36, size: 32, offset: 32)
!2069 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !2065, file: !16, line: 441, baseType: !36, size: 32, offset: 64)
!2070 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2065, file: !16, line: 441, baseType: !36, size: 32, offset: 96)
!2071 = !DILocalVariable(name: "pitch", scope: !2055, file: !2, line: 669, type: !36)
!2072 = !DILocalVariable(name: "yaw", scope: !2055, file: !2, line: 670, type: !36)
!2073 = distinct !DIAssignID()
!2074 = !DILocation(line: 0, scope: !2055)
!2075 = distinct !DIAssignID()
!2076 = !DILocation(line: 0, scope: !2043)
!2077 = !DILocation(line: 652, column: 46, scope: !2043)
!2078 = !DILocation(line: 652, column: 46, scope: !2043, atomGroup: 1, atomRank: 2)
!2079 = !DILocation(line: 654, column: 38, scope: !2043)
!2080 = !DILocation(line: 654, column: 35, scope: !2043)
!2081 = !DILocation(line: 0, scope: !1720, inlinedAt: !2082)
!2082 = distinct !DILocation(line: 654, column: 16, scope: !2043)
!2083 = !DILocation(line: 1141, column: 17, scope: !1720, inlinedAt: !2082)
!2084 = !DILocation(line: 1141, column: 23, scope: !1720, inlinedAt: !2082)
!2085 = !DILocation(line: 1141, column: 23, scope: !1720, inlinedAt: !2082, atomGroup: 1, atomRank: 3)
!2086 = !DILocation(line: 656, column: 9, scope: !2087, atomGroup: 4, atomRank: 2)
!2087 = distinct !DILexicalBlock(scope: !2043, file: !2, line: 656, column: 9)
!2088 = !DILocation(line: 656, column: 9, scope: !2087, atomGroup: 4, atomRank: 1)
!2089 = !DILocation(line: 653, column: 41, scope: !2043)
!2090 = !DILocation(line: 653, column: 41, scope: !2043, atomGroup: 2, atomRank: 2)
!2091 = !DILocation(line: 657, column: 27, scope: !2092)
!2092 = distinct !DILexicalBlock(scope: !2087, file: !2, line: 656, column: 17)
!2093 = !DILocation(line: 657, column: 37, scope: !2092)
!2094 = !DILocation(line: 657, column: 33, scope: !2092)
!2095 = !DILocation(line: 657, column: 9, scope: !2092)
!2096 = !DILocation(line: 658, column: 5, scope: !2092)
!2097 = !DILocation(line: 659, column: 27, scope: !2098)
!2098 = distinct !DILexicalBlock(scope: !2087, file: !2, line: 658, column: 12)
!2099 = !DILocation(line: 659, column: 23, scope: !2098)
!2100 = !DILocation(line: 659, column: 9, scope: !2098)
!2101 = !DILocation(line: 661, column: 24, scope: !2043)
!2102 = !DILocation(line: 661, column: 19, scope: !2043)
!2103 = !DILocation(line: 661, column: 15, scope: !2043)
!2104 = !DILocation(line: 661, column: 5, scope: !2043)
!2105 = !DILocation(line: 662, column: 5, scope: !2043, atomGroup: 5, atomRank: 1)
!2106 = !DILocation(line: 664, column: 9, scope: !2056)
!2107 = !DILocation(line: 665, column: 9, scope: !2056, atomGroup: 6, atomRank: 1)
!2108 = !DILocation(line: 667, column: 9, scope: !2055)
!2109 = !DILocation(line: 668, column: 9, scope: !2055)
!2110 = !DILocation(line: 668, column: 15, scope: !2055, atomGroup: 7, atomRank: 1)
!2111 = distinct !DIAssignID()
!2112 = !DILocation(line: 672, column: 9, scope: !2055)
!2113 = !DILocation(line: 673, column: 36, scope: !2055)
!2114 = !DILocation(line: 673, column: 28, scope: !2055)
!2115 = !DILocation(line: 673, column: 17, scope: !2055, atomGroup: 8, atomRank: 2)
!2116 = !DILocation(line: 674, column: 34, scope: !2055)
!2117 = !DILocation(line: 674, column: 44, scope: !2055)
!2118 = !DILocation(line: 674, column: 15, scope: !2055, atomGroup: 9, atomRank: 2)
!2119 = !DILocation(line: 675, column: 41, scope: !2055)
!2120 = !DILocation(line: 675, column: 17, scope: !2055, atomGroup: 10, atomRank: 2)
!2121 = !DILocation(line: 676, column: 15, scope: !2055, atomGroup: 11, atomRank: 2)
!2122 = !DILocation(line: 677, column: 9, scope: !2055)
!2123 = !DILocation(line: 678, column: 9, scope: !2055)
!2124 = !DILocation(line: 679, column: 9, scope: !2055)
!2125 = !DILocation(line: 680, column: 9, scope: !2055)
!2126 = !DILocation(line: 681, column: 16, scope: !2055)
!2127 = !DILocation(line: 681, column: 18, scope: !2055, atomGroup: 12, atomRank: 1)
!2128 = !DILocation(line: 682, column: 9, scope: !2055)
!2129 = !DILocation(line: 684, column: 5, scope: !2056)
!2130 = !DILocation(line: 686, column: 1, scope: !2043, atomGroup: 14, atomRank: 1)
!2131 = !DISubprogram(name: "EftAim_GetDirKeep", scope: !2, file: !2, line: 29, type: !2132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2132 = !DISubroutineType(types: !2133)
!2133 = !{null, !1098, !1826, !1826, !20}
!2134 = !DISubprogram(name: "EftAim_GetDir", scope: !2, file: !2, line: 28, type: !2135, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2135 = !DISubroutineType(types: !2136)
!2136 = !{null, !1826, !1826, !20}
!2137 = !DISubprogram(name: "Vec4_Set", scope: !2, file: !2, line: 18, type: !2138, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2138 = !DISubroutineType(types: !2139)
!2139 = !{null, !1826, !36, !36, !36, !36}
!2140 = !DISubprogram(name: "Vec3_Clamp", scope: !2, file: !2, line: 25, type: !2141, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2141 = !DISubroutineType(types: !2142)
!2142 = !{null, !1826, !1826, !36, !36}
!2143 = !DISubprogram(name: "Mathf_Asin", scope: !2, file: !2, line: 16, type: !2144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2144 = !DISubroutineType(types: !2145)
!2145 = !{!36, !36}
!2146 = !DISubprogram(name: "Port_atan2f", scope: !2, file: !2, line: 15, type: !2147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2147 = !DISubroutineType(types: !2148)
!2148 = !{!37, !36, !36}
!2149 = !DISubprogram(name: "EftMath_WrapAngle", scope: !2, file: !2, line: 27, type: !2144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2150 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !2, file: !2, line: 21, type: !2151, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2151 = !DISubroutineType(types: !2152)
!2152 = !{null, !2153}
!2153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2057, size: 64)
!2154 = !DISubprogram(name: "Mtx_RotateX", scope: !2, file: !2, line: 23, type: !2155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2155 = !DISubroutineType(types: !2156)
!2156 = !{null, !2153, !2153, !36}
!2157 = !DISubprogram(name: "Mtx_RotateY", scope: !2, file: !2, line: 24, type: !2155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2158 = !DISubprogram(name: "Mtx_MulVec4", scope: !2, file: !2, line: 22, type: !2159, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2159 = !DISubroutineType(types: !2160)
!2160 = !{null, !1826, !2153, !1826}
!2161 = !DISubprogram(name: "Vec3_Normalize", scope: !2, file: !2, line: 20, type: !1831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2162 = distinct !DISubprogram(name: "EftVolley_UpdateParts", scope: !2, file: !2, line: 690, type: !2163, scopeLine: 690, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2165, keyInstructions: true)
!2163 = !DISubroutineType(types: !2164)
!2164 = !{null, !20, !1180, !406, !20}
!2165 = !{!2166, !2167, !2168, !2169, !2170, !2171, !2172, !2173, !2178, !2181}
!2166 = !DILocalVariable(name: "objId", arg: 1, scope: !2162, file: !2, line: 690, type: !20)
!2167 = !DILocalVariable(name: "task", arg: 2, scope: !2162, file: !2, line: 690, type: !1180)
!2168 = !DILocalVariable(name: "set", arg: 3, scope: !2162, file: !2, line: 690, type: !406)
!2169 = !DILocalVariable(name: "reset", arg: 4, scope: !2162, file: !2, line: 690, type: !20)
!2170 = !DILocalVariable(name: "w", scope: !2162, file: !2, line: 691, type: !270)
!2171 = !DILocalVariable(name: "type", scope: !2162, file: !2, line: 692, type: !20)
!2172 = !DILocalVariable(name: "i", scope: !2162, file: !2, line: 693, type: !20)
!2173 = !DILocalVariable(name: "def", scope: !2174, file: !2, line: 697, type: !171)
!2174 = distinct !DILexicalBlock(scope: !2175, file: !2, line: 696, column: 45)
!2175 = distinct !DILexicalBlock(scope: !2176, file: !2, line: 696, column: 13)
!2176 = distinct !DILexicalBlock(scope: !2177, file: !2, line: 695, column: 39)
!2177 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 695, column: 5)
!2178 = !DILocalVariable(name: "flags", scope: !2179, file: !2, line: 704, type: !20)
!2179 = distinct !DILexicalBlock(scope: !2180, file: !2, line: 703, column: 47)
!2180 = distinct !DILexicalBlock(scope: !2174, file: !2, line: 703, column: 13)
!2181 = !DILocalVariable(name: "wf", scope: !2179, file: !2, line: 705, type: !20)
!2182 = !DILocation(line: 0, scope: !2162)
!2183 = !DILocation(line: 691, column: 46, scope: !2162)
!2184 = !DILocation(line: 691, column: 46, scope: !2162, atomGroup: 1, atomRank: 2)
!2185 = !DILocation(line: 695, column: 5, scope: !2162, atomGroup: 287, atomRank: 1)
!2186 = !DILocation(line: 696, column: 18, scope: !2175)
!2187 = !DILocation(line: 696, column: 24, scope: !2175)
!2188 = !DILocation(line: 696, column: 35, scope: !2175)
!2189 = !DILocation(line: 696, column: 29, scope: !2175)
!2190 = !DILocation(line: 696, column: 29, scope: !2175, atomGroup: 5, atomRank: 2)
!2191 = !DILocation(line: 696, column: 29, scope: !2175, atomGroup: 5, atomRank: 1)
!2192 = !DILocation(line: 697, column: 51, scope: !2174)
!2193 = !DILocation(line: 697, column: 68, scope: !2174, atomGroup: 6, atomRank: 2)
!2194 = !DILocation(line: 0, scope: !2174)
!2195 = !DILocation(line: 700, column: 21, scope: !2196, atomGroup: 7, atomRank: 2)
!2196 = distinct !DILexicalBlock(scope: !2174, file: !2, line: 700, column: 17)
!2197 = !DILocation(line: 700, column: 21, scope: !2196, atomGroup: 7, atomRank: 1)
!2198 = !DILocation(line: 703, column: 34, scope: !2180)
!2199 = !DILocation(line: 703, column: 27, scope: !2180, atomGroup: 284, atomRank: 1)
!2200 = !DILocation(line: 703, column: 13, scope: !2174, atomGroup: 285, atomRank: 1)
!2201 = !DILocation(line: 707, column: 54, scope: !2202)
!2202 = distinct !DILexicalBlock(scope: !2179, file: !2, line: 707, column: 21)
!2203 = !DILocalVariable(name: "set", arg: 1, scope: !2204, file: !2, line: 1176, type: !406)
!2204 = distinct !DISubprogram(name: "EftEmit_IsPartDeferred", scope: !2, file: !2, line: 1176, type: !2205, scopeLine: 1176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2207, keyInstructions: true)
!2205 = !DISubroutineType(types: !2206)
!2206 = !{!20, !406, !20, !20}
!2207 = !{!2203, !2208, !2209, !2210, !2211, !2212, !2213}
!2208 = !DILocalVariable(name: "type", arg: 2, scope: !2204, file: !2, line: 1176, type: !20)
!2209 = !DILocalVariable(name: "idx", arg: 3, scope: !2204, file: !2, line: 1176, type: !20)
!2210 = !DILocalVariable(name: "n", scope: !2204, file: !2, line: 1177, type: !20)
!2211 = !DILocalVariable(name: "ret", scope: !2204, file: !2, line: 1178, type: !20)
!2212 = !DILocalVariable(name: "phase", scope: !2204, file: !2, line: 1179, type: !20)
!2213 = !DILocalVariable(name: "a", scope: !2204, file: !2, line: 1180, type: !20)
!2214 = !DILocation(line: 0, scope: !2204, inlinedAt: !2215)
!2215 = distinct !DILocation(line: 707, column: 21, scope: !2202)
!2216 = !DILocation(line: 1177, column: 13, scope: !2204, inlinedAt: !2215)
!2217 = !DILocation(line: 1177, column: 30, scope: !2204, inlinedAt: !2215)
!2218 = !DILocation(line: 1179, column: 22, scope: !2204, inlinedAt: !2215)
!2219 = !DILocation(line: 1179, column: 17, scope: !2204, inlinedAt: !2215)
!2220 = !DILocation(line: 1179, column: 31, scope: !2204, inlinedAt: !2215)
!2221 = !DILocation(line: 1179, column: 31, scope: !2204, inlinedAt: !2215, atomGroup: 3, atomRank: 3)
!2222 = !DILocation(line: 1179, column: 17, scope: !2204, inlinedAt: !2215, atomGroup: 3, atomRank: 2)
!2223 = !DILocation(line: 1180, column: 27, scope: !2204, inlinedAt: !2215)
!2224 = !DILocation(line: 1180, column: 27, scope: !2204, inlinedAt: !2215, atomGroup: 4, atomRank: 3)
!2225 = !DILocation(line: 1182, column: 15, scope: !2226, inlinedAt: !2215)
!2226 = distinct !DILexicalBlock(scope: !2204, file: !2, line: 1182, column: 9)
!2227 = !DILocation(line: 1182, column: 21, scope: !2226, inlinedAt: !2215)
!2228 = !DILocation(line: 1182, column: 10, scope: !2226, inlinedAt: !2215)
!2229 = !DILocation(line: 1182, column: 41, scope: !2226, inlinedAt: !2215, atomGroup: 5, atomRank: 2)
!2230 = !DILocation(line: 1182, column: 41, scope: !2226, inlinedAt: !2215, atomGroup: 5, atomRank: 1)
!2231 = !DILocation(line: 1183, column: 15, scope: !2232, inlinedAt: !2215, atomGroup: 6, atomRank: 2)
!2232 = distinct !DILexicalBlock(scope: !2233, file: !2, line: 1183, column: 13)
!2233 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1182, column: 46)
!2234 = !DILocation(line: 1183, column: 15, scope: !2232, inlinedAt: !2215, atomGroup: 6, atomRank: 1)
!2235 = !DILocation(line: 1186, column: 13, scope: !2236, inlinedAt: !2215, atomGroup: 8, atomRank: 1)
!2236 = distinct !DILexicalBlock(scope: !2232, file: !2, line: 1185, column: 16)
!2237 = !DILocation(line: 1188, column: 23, scope: !2238, inlinedAt: !2215, atomGroup: 9, atomRank: 2)
!2238 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1188, column: 21)
!2239 = distinct !DILexicalBlock(scope: !2236, file: !2, line: 1186, column: 28)
!2240 = !DILocation(line: 707, column: 21, scope: !2202, atomGroup: 289, atomRank: 1)
!2241 = !DILocation(line: 1193, column: 23, scope: !2242, inlinedAt: !2215, atomGroup: 12, atomRank: 2)
!2242 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1193, column: 21)
!2243 = !DILocation(line: 707, column: 21, scope: !2202, atomGroup: 288, atomRank: 1)
!2244 = !DILocation(line: 1198, column: 23, scope: !2245, inlinedAt: !2215, atomGroup: 15, atomRank: 2)
!2245 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1198, column: 21)
!2246 = !DILocation(line: 707, column: 21, scope: !2202, atomGroup: 290, atomRank: 1)
!2247 = !DILocation(line: 1208, column: 25, scope: !2239, inlinedAt: !2215, atomGroup: 21, atomRank: 3)
!2248 = !DILocation(line: 707, column: 21, scope: !2202, atomGroup: 291, atomRank: 1)
!2249 = !DILocation(line: 1203, column: 23, scope: !2250, inlinedAt: !2215, atomGroup: 18, atomRank: 2)
!2250 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1203, column: 21)
!2251 = !DILocation(line: 707, column: 21, scope: !2202, atomGroup: 12, atomRank: 1)
!2252 = !DILocation(line: 710, column: 25, scope: !2179, atomGroup: 14, atomRank: 2)
!2253 = !DILocation(line: 0, scope: !2179)
!2254 = !DILocation(line: 711, column: 25, scope: !2255)
!2255 = distinct !DILexicalBlock(scope: !2179, file: !2, line: 711, column: 21)
!2256 = !DILocation(line: 711, column: 25, scope: !2255, atomGroup: 15, atomRank: 2)
!2257 = !DILocation(line: 711, column: 35, scope: !2255, atomGroup: 15, atomRank: 1)
!2258 = !DILocation(line: 710, column: 25, scope: !2179, atomGroup: 292, atomRank: 2)
!2259 = !DILocation(line: 711, column: 25, scope: !2255, atomGroup: 293, atomRank: 2)
!2260 = !DILocation(line: 711, column: 35, scope: !2255, atomGroup: 293, atomRank: 1)
!2261 = !DILocation(line: 714, column: 27, scope: !2262, atomGroup: 18, atomRank: 1)
!2262 = distinct !DILexicalBlock(scope: !2179, file: !2, line: 714, column: 21)
!2263 = !DILocation(line: 715, column: 88, scope: !2264)
!2264 = distinct !DILexicalBlock(scope: !2262, file: !2, line: 714, column: 33)
!2265 = !DILocation(line: 716, column: 56, scope: !2264)
!2266 = !DILocalVariable(name: "set", arg: 1, scope: !2267, file: !2, line: 1252, type: !406)
!2267 = distinct !DISubprogram(name: "EftEmit_GetFlagsFromReq", scope: !2, file: !2, line: 1252, type: !2268, scopeLine: 1252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2271, keyInstructions: true)
!2268 = !DISubroutineType(types: !2269)
!2269 = !{!20, !406, !2270, !20, !20, !20, !20, !20}
!2270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !300, size: 64)
!2271 = !{!2266, !2272, !2273, !2274, !2275, !2276, !2277, !2278}
!2272 = !DILocalVariable(name: "st", arg: 2, scope: !2267, file: !2, line: 1252, type: !2270)
!2273 = !DILocalVariable(name: "objId", arg: 3, scope: !2267, file: !2, line: 1252, type: !20)
!2274 = !DILocalVariable(name: "type", arg: 4, scope: !2267, file: !2, line: 1252, type: !20)
!2275 = !DILocalVariable(name: "idx", arg: 5, scope: !2267, file: !2, line: 1252, type: !20)
!2276 = !DILocalVariable(name: "ending", arg: 6, scope: !2267, file: !2, line: 1252, type: !20)
!2277 = !DILocalVariable(name: "kill", arg: 7, scope: !2267, file: !2, line: 1252, type: !20)
!2278 = !DILocalVariable(name: "req", scope: !2267, file: !2, line: 1253, type: !20)
!2279 = !DILocation(line: 0, scope: !2267, inlinedAt: !2280)
!2280 = distinct !DILocation(line: 715, column: 29, scope: !2264)
!2281 = !DILocation(line: 1255, column: 10, scope: !2282, inlinedAt: !2280)
!2282 = distinct !DILexicalBlock(scope: !2267, file: !2, line: 1255, column: 9)
!2283 = !DILocation(line: 1255, column: 10, scope: !2282, inlinedAt: !2280, atomGroup: 2, atomRank: 2)
!2284 = !DILocation(line: 1255, column: 9, scope: !2282, inlinedAt: !2280, atomGroup: 2, atomRank: 1)
!2285 = !DILocation(line: 1258, column: 9, scope: !2286, inlinedAt: !2280)
!2286 = distinct !DILexicalBlock(scope: !2267, file: !2, line: 1258, column: 9)
!2287 = !DILocation(line: 1258, column: 9, scope: !2286, inlinedAt: !2280, atomGroup: 4, atomRank: 2)
!2288 = !DILocation(line: 1258, column: 9, scope: !2286, inlinedAt: !2280, atomGroup: 4, atomRank: 1)
!2289 = !DILocation(line: 1261, column: 9, scope: !2290, inlinedAt: !2280)
!2290 = distinct !DILexicalBlock(scope: !2267, file: !2, line: 1261, column: 9)
!2291 = !DILocation(line: 1261, column: 9, scope: !2290, inlinedAt: !2280, atomGroup: 6, atomRank: 2)
!2292 = !DILocation(line: 1261, column: 9, scope: !2290, inlinedAt: !2280, atomGroup: 6, atomRank: 1)
!2293 = !DILocation(line: 1264, column: 9, scope: !2294, inlinedAt: !2280)
!2294 = distinct !DILexicalBlock(scope: !2267, file: !2, line: 1264, column: 9)
!2295 = !DILocation(line: 1264, column: 9, scope: !2294, inlinedAt: !2280, atomGroup: 8, atomRank: 2)
!2296 = !DILocation(line: 1264, column: 9, scope: !2294, inlinedAt: !2280, atomGroup: 8, atomRank: 1)
!2297 = !DILocation(line: 1267, column: 9, scope: !2298, inlinedAt: !2280)
!2298 = distinct !DILexicalBlock(scope: !2267, file: !2, line: 1267, column: 9)
!2299 = !DILocation(line: 1267, column: 9, scope: !2298, inlinedAt: !2280, atomGroup: 10, atomRank: 2)
!2300 = !DILocation(line: 1267, column: 9, scope: !2298, inlinedAt: !2280, atomGroup: 10, atomRank: 1)
!2301 = !DILocation(line: 1270, column: 9, scope: !2302, inlinedAt: !2280)
!2302 = distinct !DILexicalBlock(scope: !2267, file: !2, line: 1270, column: 9)
!2303 = !DILocation(line: 1270, column: 9, scope: !2302, inlinedAt: !2280, atomGroup: 12, atomRank: 2)
!2304 = !DILocation(line: 1270, column: 9, scope: !2302, inlinedAt: !2280, atomGroup: 12, atomRank: 1)
!2305 = !DILocation(line: 1273, column: 12, scope: !2267, inlinedAt: !2280, atomGroup: 15, atomRank: 2)
!2306 = !DILocation(line: 720, column: 24, scope: !2307)
!2307 = distinct !DILexicalBlock(scope: !2179, file: !2, line: 720, column: 21)
!2308 = !DILocation(line: 717, column: 17, scope: !2264)
!2309 = !DILocalVariable(name: "set", arg: 1, scope: !2310, file: !2, line: 1422, type: !406)
!2310 = distinct !DISubprogram(name: "EftEmit_GetResetFlags", scope: !2, file: !2, line: 1422, type: !2311, scopeLine: 1422, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2313, keyInstructions: true)
!2311 = !DISubroutineType(types: !2312)
!2312 = !{!20, !406, !2270, !20, !20}
!2313 = !{!2309, !2314, !2315, !2316, !2317, !2318, !2319, !2320, !2321}
!2314 = !DILocalVariable(name: "st", arg: 2, scope: !2310, file: !2, line: 1422, type: !2270)
!2315 = !DILocalVariable(name: "type", arg: 3, scope: !2310, file: !2, line: 1422, type: !20)
!2316 = !DILocalVariable(name: "idx", arg: 4, scope: !2310, file: !2, line: 1422, type: !20)
!2317 = !DILocalVariable(name: "n", scope: !2310, file: !2, line: 1423, type: !20)
!2318 = !DILocalVariable(name: "flags", scope: !2310, file: !2, line: 1424, type: !20)
!2319 = !DILocalVariable(name: "f", scope: !2310, file: !2, line: 1425, type: !20)
!2320 = !DILocalVariable(name: "part", scope: !2310, file: !2, line: 1426, type: !183)
!2321 = !DILocalVariable(name: "a", scope: !2322, file: !2, line: 1430, type: !20)
!2322 = distinct !DILexicalBlock(scope: !2323, file: !2, line: 1429, column: 23)
!2323 = distinct !DILexicalBlock(scope: !2324, file: !2, line: 1429, column: 13)
!2324 = distinct !DILexicalBlock(scope: !2325, file: !2, line: 1428, column: 16)
!2325 = distinct !DILexicalBlock(scope: !2310, file: !2, line: 1428, column: 9)
!2326 = !DILocation(line: 0, scope: !2310, inlinedAt: !2327)
!2327 = distinct !DILocation(line: 718, column: 29, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2262, file: !2, line: 717, column: 24)
!2329 = !DILocation(line: 1423, column: 30, scope: !2310, inlinedAt: !2327)
!2330 = !DILocation(line: 1423, column: 13, scope: !2310, inlinedAt: !2327)
!2331 = !DILocation(line: 1423, column: 40, scope: !2310, inlinedAt: !2327, atomGroup: 1, atomRank: 2)
!2332 = !DILocation(line: 1425, column: 13, scope: !2310, inlinedAt: !2327)
!2333 = !DILocation(line: 1425, column: 13, scope: !2310, inlinedAt: !2327, atomGroup: 3, atomRank: 3)
!2334 = !DILocation(line: 1425, column: 13, scope: !2310, inlinedAt: !2327, atomGroup: 3, atomRank: 2)
!2335 = !DILocation(line: 1428, column: 11, scope: !2325, inlinedAt: !2327, atomGroup: 5, atomRank: 1)
!2336 = !DILocation(line: 1426, column: 40, scope: !2310, inlinedAt: !2327, atomGroup: 4, atomRank: 2)
!2337 = !DILocation(line: 0, scope: !2322, inlinedAt: !2327)
!2338 = !DILocation(line: 1432, column: 19, scope: !2339, inlinedAt: !2327)
!2339 = distinct !DILexicalBlock(scope: !2322, file: !2, line: 1432, column: 17)
!2340 = !DILocation(line: 1432, column: 19, scope: !2339, inlinedAt: !2327, atomGroup: 8, atomRank: 2)
!2341 = !DILocation(line: 1432, column: 19, scope: !2339, inlinedAt: !2327, atomGroup: 8, atomRank: 1)
!2342 = !DILocation(line: 1436, column: 30, scope: !2343, inlinedAt: !2327, atomGroup: 11, atomRank: 1)
!2343 = distinct !DILexicalBlock(scope: !2322, file: !2, line: 1436, column: 17)
!2344 = !DILocation(line: 1439, column: 9, scope: !2322, inlinedAt: !2327)
!2345 = !DILocation(line: 0, scope: !2262)
!2346 = !DILocation(line: 720, column: 30, scope: !2307)
!2347 = !DILocation(line: 720, column: 30, scope: !2307, atomGroup: 21, atomRank: 2)
!2348 = !DILocation(line: 720, column: 30, scope: !2307, atomGroup: 21, atomRank: 1)
!2349 = !DILocation(line: 723, column: 27, scope: !2350, atomGroup: 23, atomRank: 2)
!2350 = distinct !DILexicalBlock(scope: !2179, file: !2, line: 723, column: 21)
!2351 = !DILocation(line: 723, column: 27, scope: !2350, atomGroup: 23, atomRank: 1)
!2352 = !DILocation(line: 724, column: 103, scope: !2353)
!2353 = distinct !DILexicalBlock(scope: !2350, file: !2, line: 723, column: 33)
!2354 = !DILocation(line: 724, column: 21, scope: !2353)
!2355 = !DILocation(line: 725, column: 17, scope: !2353)
!2356 = !DILocation(line: 703, column: 43, scope: !2180, atomGroup: 24, atomRank: 2)
!2357 = !DILocation(line: 703, column: 29, scope: !2180)
!2358 = !DILocation(line: 703, column: 27, scope: !2180, atomGroup: 10, atomRank: 1)
!2359 = !DILocation(line: 703, column: 13, scope: !2174, atomGroup: 11, atomRank: 1)
!2360 = distinct !{!2360, !2361, !2362}
!2361 = !DILocation(line: 703, column: 13, scope: !2174)
!2362 = !DILocation(line: 726, column: 13, scope: !2174)
!2363 = !DILocation(line: 695, column: 35, scope: !2177, atomGroup: 26, atomRank: 2)
!2364 = !DILocation(line: 695, column: 25, scope: !2177, atomGroup: 3, atomRank: 1)
!2365 = !DILocation(line: 695, column: 5, scope: !2162, atomGroup: 4, atomRank: 1)
!2366 = distinct !{!2366, !2367, !2368}
!2367 = !DILocation(line: 695, column: 5, scope: !2162)
!2368 = !DILocation(line: 728, column: 5, scope: !2162)
!2369 = !DILocation(line: 729, column: 1, scope: !2162, atomGroup: 28, atomRank: 1)
!2370 = !DILocation(line: 0, scope: !2204)
!2371 = !DILocation(line: 1177, column: 13, scope: !2204)
!2372 = !DILocation(line: 1177, column: 30, scope: !2204)
!2373 = !DILocation(line: 1179, column: 22, scope: !2204)
!2374 = !DILocation(line: 1179, column: 17, scope: !2204)
!2375 = !DILocation(line: 1179, column: 31, scope: !2204)
!2376 = !DILocation(line: 1179, column: 31, scope: !2204, atomGroup: 3, atomRank: 3)
!2377 = !DILocation(line: 1179, column: 17, scope: !2204, atomGroup: 3, atomRank: 2)
!2378 = !DILocation(line: 1180, column: 27, scope: !2204)
!2379 = !DILocation(line: 1180, column: 27, scope: !2204, atomGroup: 4, atomRank: 3)
!2380 = !DILocation(line: 1182, column: 15, scope: !2226)
!2381 = !DILocation(line: 1182, column: 21, scope: !2226)
!2382 = !DILocation(line: 1182, column: 10, scope: !2226)
!2383 = !DILocation(line: 1182, column: 41, scope: !2226, atomGroup: 5, atomRank: 2)
!2384 = !DILocation(line: 1182, column: 41, scope: !2226, atomGroup: 5, atomRank: 1)
!2385 = !DILocation(line: 1183, column: 15, scope: !2232, atomGroup: 6, atomRank: 2)
!2386 = !DILocation(line: 1183, column: 15, scope: !2232, atomGroup: 6, atomRank: 1)
!2387 = !DILocation(line: 1186, column: 13, scope: !2236, atomGroup: 8, atomRank: 1)
!2388 = !DILocation(line: 1188, column: 23, scope: !2238, atomGroup: 9, atomRank: 2)
!2389 = !DILocation(line: 1188, column: 23, scope: !2238, atomGroup: 9, atomRank: 1)
!2390 = !DILocation(line: 1193, column: 23, scope: !2242, atomGroup: 12, atomRank: 2)
!2391 = !DILocation(line: 1193, column: 23, scope: !2242, atomGroup: 12, atomRank: 1)
!2392 = !DILocation(line: 1198, column: 23, scope: !2245, atomGroup: 15, atomRank: 2)
!2393 = !DILocation(line: 1198, column: 23, scope: !2245, atomGroup: 15, atomRank: 1)
!2394 = !DILocation(line: 1203, column: 23, scope: !2250, atomGroup: 18, atomRank: 2)
!2395 = !DILocation(line: 1203, column: 23, scope: !2250, atomGroup: 18, atomRank: 1)
!2396 = !DILocation(line: 1208, column: 25, scope: !2239, atomGroup: 21, atomRank: 3)
!2397 = !DILocation(line: 1209, column: 17, scope: !2239, atomGroup: 22, atomRank: 1)
!2398 = !DILocation(line: 1213, column: 5, scope: !2204, atomGroup: 24, atomRank: 1)
!2399 = !DILocation(line: 0, scope: !2267)
!2400 = !DILocation(line: 1255, column: 10, scope: !2282)
!2401 = !DILocation(line: 1255, column: 10, scope: !2282, atomGroup: 2, atomRank: 2)
!2402 = !DILocation(line: 1255, column: 9, scope: !2282, atomGroup: 2, atomRank: 1)
!2403 = !DILocation(line: 1258, column: 9, scope: !2286)
!2404 = !DILocation(line: 1258, column: 9, scope: !2286, atomGroup: 4, atomRank: 2)
!2405 = !DILocation(line: 1258, column: 9, scope: !2286, atomGroup: 4, atomRank: 1)
!2406 = !DILocation(line: 1261, column: 9, scope: !2290)
!2407 = !DILocation(line: 1261, column: 9, scope: !2290, atomGroup: 6, atomRank: 2)
!2408 = !DILocation(line: 1261, column: 9, scope: !2290, atomGroup: 6, atomRank: 1)
!2409 = !DILocation(line: 1264, column: 9, scope: !2294)
!2410 = !DILocation(line: 1264, column: 9, scope: !2294, atomGroup: 8, atomRank: 2)
!2411 = !DILocation(line: 1264, column: 9, scope: !2294, atomGroup: 8, atomRank: 1)
!2412 = !DILocation(line: 1267, column: 9, scope: !2298)
!2413 = !DILocation(line: 1267, column: 9, scope: !2298, atomGroup: 10, atomRank: 2)
!2414 = !DILocation(line: 1267, column: 9, scope: !2298, atomGroup: 10, atomRank: 1)
!2415 = !DILocation(line: 1270, column: 9, scope: !2302)
!2416 = !DILocation(line: 1270, column: 9, scope: !2302, atomGroup: 12, atomRank: 2)
!2417 = !DILocation(line: 1270, column: 9, scope: !2302, atomGroup: 12, atomRank: 1)
!2418 = !DILocation(line: 1273, column: 12, scope: !2267, atomGroup: 15, atomRank: 2)
!2419 = !DILocation(line: 1273, column: 5, scope: !2267, atomGroup: 15, atomRank: 1)
!2420 = !DILocation(line: 0, scope: !2310)
!2421 = !DILocation(line: 1423, column: 13, scope: !2310)
!2422 = !DILocation(line: 1423, column: 30, scope: !2310)
!2423 = !DILocation(line: 1423, column: 40, scope: !2310, atomGroup: 1, atomRank: 2)
!2424 = !DILocation(line: 1425, column: 17, scope: !2310)
!2425 = !DILocation(line: 1425, column: 13, scope: !2310)
!2426 = !DILocation(line: 1425, column: 13, scope: !2310, atomGroup: 3, atomRank: 3)
!2427 = !DILocation(line: 1425, column: 13, scope: !2310, atomGroup: 3, atomRank: 2)
!2428 = !DILocation(line: 1428, column: 11, scope: !2325, atomGroup: 5, atomRank: 1)
!2429 = !DILocation(line: 1426, column: 45, scope: !2310)
!2430 = !DILocation(line: 1426, column: 40, scope: !2310, atomGroup: 4, atomRank: 2)
!2431 = !DILocation(line: 0, scope: !2322)
!2432 = !DILocation(line: 1432, column: 19, scope: !2339)
!2433 = !DILocation(line: 1432, column: 19, scope: !2339, atomGroup: 8, atomRank: 2)
!2434 = !DILocation(line: 1432, column: 19, scope: !2339, atomGroup: 8, atomRank: 1)
!2435 = !DILocation(line: 1436, column: 22, scope: !2343, atomGroup: 11, atomRank: 2)
!2436 = !DILocation(line: 1436, column: 30, scope: !2343, atomGroup: 11, atomRank: 1)
!2437 = !DILocation(line: 1439, column: 9, scope: !2322)
!2438 = !DILocation(line: 1441, column: 5, scope: !2310, atomGroup: 15, atomRank: 1)
!2439 = !DISubprogram(name: "EftEmit_SpawnOwn", scope: !2, file: !2, line: 61, type: !2440, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2440 = !DISubroutineType(types: !2441)
!2441 = !{null, !406, !2270, !2442, !1826, !1826, !20, !20, !20, !36}
!2442 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !324, size: 64)
!2443 = distinct !DISubprogram(name: "EftVolley_Init", scope: !2, file: !2, line: 739, type: !1444, scopeLine: 739, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2444, keyInstructions: true)
!2444 = !{!2445, !2446, !2447, !2448, !2449, !2450, !2451}
!2445 = !DILocalVariable(name: "task", arg: 1, scope: !2443, file: !2, line: 739, type: !1180)
!2446 = !DILocalVariable(name: "arg", arg: 2, scope: !2443, file: !2, line: 739, type: !1098)
!2447 = !DILocalVariable(name: "set", scope: !2443, file: !2, line: 740, type: !137)
!2448 = !DILocalVariable(name: "w", scope: !2443, file: !2, line: 741, type: !270)
!2449 = !DILocalVariable(name: "slot", scope: !2443, file: !2, line: 742, type: !23)
!2450 = !DILocalVariable(name: "p", scope: !2443, file: !2, line: 743, type: !44)
!2451 = !DILocalVariable(name: "id", scope: !2443, file: !2, line: 744, type: !20)
!2452 = !DILocation(line: 0, scope: !2443)
!2453 = !DILocation(line: 740, column: 35, scope: !2443)
!2454 = !DILocation(line: 740, column: 60, scope: !2443)
!2455 = !DILocation(line: 740, column: 60, scope: !2443, atomGroup: 1, atomRank: 2)
!2456 = !DILocation(line: 741, column: 46, scope: !2443)
!2457 = !DILocation(line: 741, column: 46, scope: !2443, atomGroup: 2, atomRank: 2)
!2458 = !DILocation(line: 742, column: 38, scope: !2443, atomGroup: 3, atomRank: 2)
!2459 = !DILocation(line: 746, column: 12, scope: !2443)
!2460 = !DILocation(line: 746, column: 5, scope: !2443)
!2461 = !DILocation(line: 747, column: 8, scope: !2443)
!2462 = !DILocation(line: 747, column: 13, scope: !2443, atomGroup: 4, atomRank: 1)
!2463 = !DILocation(line: 748, column: 15, scope: !2443)
!2464 = !DILocation(line: 748, column: 15, scope: !2443, atomGroup: 5, atomRank: 2)
!2465 = !DILocation(line: 749, column: 18, scope: !2443)
!2466 = !DILocation(line: 749, column: 18, scope: !2443, atomGroup: 6, atomRank: 2)
!2467 = !DILocation(line: 749, column: 8, scope: !2443)
!2468 = !DILocation(line: 749, column: 13, scope: !2443, atomGroup: 6, atomRank: 1)
!2469 = !DILocation(line: 750, column: 18, scope: !2443)
!2470 = !DILocation(line: 750, column: 18, scope: !2443, atomGroup: 7, atomRank: 2)
!2471 = !DILocation(line: 750, column: 8, scope: !2443)
!2472 = !DILocation(line: 750, column: 13, scope: !2443, atomGroup: 7, atomRank: 1)
!2473 = !DILocation(line: 751, column: 18, scope: !2443)
!2474 = !DILocation(line: 751, column: 18, scope: !2443, atomGroup: 8, atomRank: 2)
!2475 = !DILocation(line: 751, column: 8, scope: !2443)
!2476 = !DILocation(line: 751, column: 13, scope: !2443, atomGroup: 8, atomRank: 1)
!2477 = !DILocation(line: 752, column: 8, scope: !2443)
!2478 = !DILocation(line: 752, column: 14, scope: !2443, atomGroup: 9, atomRank: 1)
!2479 = !DILocation(line: 753, column: 8, scope: !2443)
!2480 = !DILocation(line: 753, column: 14, scope: !2443, atomGroup: 10, atomRank: 1)
!2481 = !DILocation(line: 754, column: 8, scope: !2443)
!2482 = !DILocation(line: 754, column: 13, scope: !2443, atomGroup: 11, atomRank: 1)
!2483 = !DILocation(line: 755, column: 23, scope: !2443)
!2484 = !DILocation(line: 755, column: 32, scope: !2443)
!2485 = !DILocation(line: 755, column: 28, scope: !2443)
!2486 = !DILocation(line: 755, column: 5, scope: !2443)
!2487 = !DILocation(line: 756, column: 43, scope: !2443)
!2488 = !DILocation(line: 756, column: 40, scope: !2443)
!2489 = !DILocalVariable(name: "set", arg: 1, scope: !2490, file: !2, line: 1160, type: !406)
!2490 = distinct !DISubprogram(name: "EftEmit_GetEndFrames", scope: !2, file: !2, line: 1160, type: !1721, scopeLine: 1160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2491, keyInstructions: true)
!2491 = !{!2489}
!2492 = !DILocation(line: 0, scope: !2490, inlinedAt: !2493)
!2493 = distinct !DILocation(line: 756, column: 19, scope: !2443)
!2494 = !DILocation(line: 1161, column: 17, scope: !2490, inlinedAt: !2493)
!2495 = !DILocation(line: 1161, column: 23, scope: !2490, inlinedAt: !2493)
!2496 = !DILocation(line: 1161, column: 23, scope: !2490, inlinedAt: !2493, atomGroup: 1, atomRank: 3)
!2497 = !DILocation(line: 756, column: 19, scope: !2443, atomGroup: 12, atomRank: 2)
!2498 = !DILocation(line: 756, column: 8, scope: !2443)
!2499 = !DILocation(line: 756, column: 17, scope: !2443, atomGroup: 12, atomRank: 1)
!2500 = !DILocation(line: 757, column: 16, scope: !2443)
!2501 = !DILocation(line: 757, column: 23, scope: !2443, atomGroup: 13, atomRank: 3)
!2502 = !DILocation(line: 758, column: 12, scope: !2503, atomGroup: 14, atomRank: 2)
!2503 = distinct !DILexicalBlock(scope: !2443, file: !2, line: 758, column: 9)
!2504 = !DILocation(line: 758, column: 12, scope: !2503, atomGroup: 14, atomRank: 1)
!2505 = !DILocation(line: 759, column: 18, scope: !2506)
!2506 = distinct !DILexicalBlock(scope: !2503, file: !2, line: 758, column: 22)
!2507 = !DILocation(line: 759, column: 18, scope: !2506, atomGroup: 15, atomRank: 2)
!2508 = !DILocation(line: 759, column: 18, scope: !2506, atomGroup: 15, atomRank: 1)
!2509 = !DILocation(line: 761, column: 15, scope: !2510)
!2510 = distinct !DILexicalBlock(scope: !2443, file: !2, line: 761, column: 9)
!2511 = !DILocation(line: 760, column: 5, scope: !2506)
!2512 = !DILocation(line: 761, column: 22, scope: !2510)
!2513 = !DILocation(line: 761, column: 28, scope: !2510)
!2514 = !DILocation(line: 761, column: 28, scope: !2510, atomGroup: 16, atomRank: 2)
!2515 = !DILocation(line: 761, column: 28, scope: !2510, atomGroup: 16, atomRank: 1)
!2516 = !DILocation(line: 762, column: 18, scope: !2517)
!2517 = distinct !DILexicalBlock(scope: !2510, file: !2, line: 761, column: 39)
!2518 = !DILocation(line: 762, column: 18, scope: !2517, atomGroup: 17, atomRank: 2)
!2519 = !DILocation(line: 762, column: 18, scope: !2517, atomGroup: 17, atomRank: 1)
!2520 = !DILocation(line: 764, column: 20, scope: !2521)
!2521 = distinct !DILexicalBlock(scope: !2443, file: !2, line: 764, column: 9)
!2522 = !DILocation(line: 763, column: 5, scope: !2517)
!2523 = !DILocation(line: 764, column: 27, scope: !2521)
!2524 = !DILocation(line: 764, column: 38, scope: !2521, atomGroup: 18, atomRank: 2)
!2525 = !DILocation(line: 764, column: 38, scope: !2521, atomGroup: 18, atomRank: 1)
!2526 = !DILocation(line: 765, column: 18, scope: !2527)
!2527 = distinct !DILexicalBlock(scope: !2521, file: !2, line: 764, column: 44)
!2528 = !DILocation(line: 765, column: 18, scope: !2527, atomGroup: 19, atomRank: 2)
!2529 = !DILocation(line: 765, column: 18, scope: !2527, atomGroup: 19, atomRank: 1)
!2530 = !DILocation(line: 766, column: 5, scope: !2527)
!2531 = !DILocation(line: 767, column: 43, scope: !2443)
!2532 = !DILocation(line: 767, column: 47, scope: !2443, atomGroup: 20, atomRank: 2)
!2533 = !DILocation(line: 767, column: 32, scope: !2443, atomGroup: 20, atomRank: 1)
!2534 = !DILocation(line: 767, column: 88, scope: !2443)
!2535 = !DILocation(line: 767, column: 90, scope: !2443, atomGroup: 21, atomRank: 2)
!2536 = !DILocation(line: 767, column: 62, scope: !2443, atomGroup: 21, atomRank: 1)
!2537 = !DILocation(line: 767, column: 127, scope: !2443)
!2538 = !DILocation(line: 767, column: 62, scope: !2443)
!2539 = !DILocation(line: 767, column: 32, scope: !2443)
!2540 = !DILocation(line: 767, column: 5, scope: !2443)
!2541 = !DILocation(line: 768, column: 1, scope: !2443, atomGroup: 22, atomRank: 1)
!2542 = distinct !DISubprogram(name: "EftEmit_InitState", scope: !2, file: !2, line: 1217, type: !2543, scopeLine: 1217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2545, keyInstructions: true)
!2543 = !DISubroutineType(types: !2544)
!2544 = !{null, !406, !2270}
!2545 = !{!2546, !2547, !2548, !2549, !2550, !2551, !2553}
!2546 = !DILocalVariable(name: "set", arg: 1, scope: !2542, file: !2, line: 1217, type: !406)
!2547 = !DILocalVariable(name: "st", arg: 2, scope: !2542, file: !2, line: 1217, type: !2270)
!2548 = !DILocalVariable(name: "i", scope: !2542, file: !2, line: 1218, type: !20)
!2549 = !DILocalVariable(name: "head", scope: !2542, file: !2, line: 1219, type: !142)
!2550 = !DILocalVariable(name: "parts", scope: !2542, file: !2, line: 1220, type: !183)
!2551 = !DILocalVariable(name: "h", scope: !2542, file: !2, line: 1221, type: !2552)
!2552 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 32)
!2553 = !DILocalVariable(name: "j", scope: !2542, file: !2, line: 1222, type: !20)
!2554 = !DILocation(line: 0, scope: !2542)
!2555 = !DILocation(line: 1224, column: 22, scope: !2542)
!2556 = !DILocation(line: 1224, column: 22, scope: !2542, atomGroup: 1, atomRank: 2)
!2557 = !DILocation(line: 1224, column: 9, scope: !2542)
!2558 = !DILocation(line: 1224, column: 15, scope: !2542, atomGroup: 1, atomRank: 1)
!2559 = !DILocation(line: 1225, column: 17, scope: !2542, atomGroup: 2, atomRank: 2)
!2560 = !DILocation(line: 1226, column: 18, scope: !2542)
!2561 = !DILocation(line: 1226, column: 18, scope: !2542, atomGroup: 3, atomRank: 2)
!2562 = !DILocation(line: 1227, column: 27, scope: !2563)
!2563 = distinct !DILexicalBlock(scope: !2542, file: !2, line: 1227, column: 5)
!2564 = !DILocation(line: 1227, column: 19, scope: !2563, atomGroup: 295, atomRank: 1)
!2565 = !DILocation(line: 1227, column: 5, scope: !2542, atomGroup: 296, atomRank: 1)
!2566 = !DILocation(line: 1228, column: 9, scope: !2567)
!2567 = distinct !DILexicalBlock(scope: !2563, file: !2, line: 1227, column: 40)
!2568 = !DILocation(line: 1228, column: 21, scope: !2567, atomGroup: 7, atomRank: 1)
!2569 = !DILocation(line: 1229, column: 25, scope: !2567)
!2570 = !DILocation(line: 1229, column: 34, scope: !2567)
!2571 = !DILocation(line: 1229, column: 34, scope: !2567, atomGroup: 8, atomRank: 2)
!2572 = !DILocation(line: 1229, column: 9, scope: !2567)
!2573 = !DILocation(line: 1229, column: 23, scope: !2567, atomGroup: 8, atomRank: 1)
!2574 = !DILocation(line: 1227, column: 36, scope: !2563, atomGroup: 9, atomRank: 2)
!2575 = !DILocation(line: 1227, column: 19, scope: !2563, atomGroup: 5, atomRank: 1)
!2576 = !DILocation(line: 1227, column: 5, scope: !2542, atomGroup: 6, atomRank: 1)
!2577 = distinct !{!2577, !2578, !2579}
!2578 = !DILocation(line: 1227, column: 5, scope: !2542)
!2579 = !DILocation(line: 1230, column: 5, scope: !2542)
!2580 = !DILocation(line: 1231, column: 24, scope: !2542)
!2581 = !DILocation(line: 1231, column: 24, scope: !2542, atomGroup: 11, atomRank: 2)
!2582 = !DILocation(line: 1231, column: 9, scope: !2542)
!2583 = !DILocation(line: 1231, column: 16, scope: !2542, atomGroup: 11, atomRank: 1)
!2584 = !DILocation(line: 1232, column: 24, scope: !2542)
!2585 = !DILocation(line: 1232, column: 30, scope: !2542, atomGroup: 12, atomRank: 2)
!2586 = !DILocation(line: 1232, column: 9, scope: !2542)
!2587 = !DILocation(line: 1232, column: 16, scope: !2542, atomGroup: 12, atomRank: 1)
!2588 = !DILocation(line: 1233, column: 37, scope: !2542)
!2589 = !DILocation(line: 1233, column: 29, scope: !2542, atomGroup: 13, atomRank: 2)
!2590 = !DILocation(line: 1233, column: 9, scope: !2542)
!2591 = !DILocation(line: 1233, column: 16, scope: !2542, atomGroup: 13, atomRank: 1)
!2592 = !DILocation(line: 1234, column: 9, scope: !2542)
!2593 = !DILocation(line: 1234, column: 16, scope: !2542, atomGroup: 14, atomRank: 1)
!2594 = !DILocation(line: 1235, column: 24, scope: !2542)
!2595 = !DILocation(line: 1235, column: 24, scope: !2542, atomGroup: 15, atomRank: 2)
!2596 = !DILocation(line: 1235, column: 9, scope: !2542)
!2597 = !DILocation(line: 1235, column: 16, scope: !2542, atomGroup: 15, atomRank: 1)
!2598 = !DILocation(line: 1236, column: 24, scope: !2542)
!2599 = !DILocation(line: 1236, column: 30, scope: !2542, atomGroup: 16, atomRank: 2)
!2600 = !DILocation(line: 1236, column: 9, scope: !2542)
!2601 = !DILocation(line: 1236, column: 16, scope: !2542, atomGroup: 16, atomRank: 1)
!2602 = !DILocation(line: 1237, column: 37, scope: !2542)
!2603 = !DILocation(line: 1237, column: 29, scope: !2542, atomGroup: 17, atomRank: 2)
!2604 = !DILocation(line: 1237, column: 9, scope: !2542)
!2605 = !DILocation(line: 1237, column: 16, scope: !2542, atomGroup: 17, atomRank: 1)
!2606 = !DILocation(line: 1238, column: 9, scope: !2542)
!2607 = !DILocation(line: 1238, column: 16, scope: !2542, atomGroup: 18, atomRank: 1)
!2608 = !DILocation(line: 1239, column: 9, scope: !2542, atomGroup: 19, atomRank: 2)
!2609 = !DILocation(line: 1242, column: 13, scope: !2610)
!2610 = distinct !DILexicalBlock(scope: !2611, file: !2, line: 1241, column: 35)
!2611 = distinct !DILexicalBlock(scope: !2612, file: !2, line: 1241, column: 9)
!2612 = distinct !DILexicalBlock(scope: !2613, file: !2, line: 1240, column: 38)
!2613 = distinct !DILexicalBlock(scope: !2542, file: !2, line: 1240, column: 5)
!2614 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 26, atomRank: 1)
!2615 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 301, atomRank: 1)
!2616 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 305, atomRank: 1)
!2617 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 309, atomRank: 1)
!2618 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 313, atomRank: 1)
!2619 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 317, atomRank: 1)
!2620 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 321, atomRank: 1)
!2621 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 325, atomRank: 1)
!2622 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 329, atomRank: 1)
!2623 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 333, atomRank: 1)
!2624 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 337, atomRank: 1)
!2625 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 341, atomRank: 1)
!2626 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 345, atomRank: 1)
!2627 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 349, atomRank: 1)
!2628 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 353, atomRank: 1)
!2629 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 357, atomRank: 1)
!2630 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 361, atomRank: 1)
!2631 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 365, atomRank: 1)
!2632 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 369, atomRank: 1)
!2633 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 373, atomRank: 1)
!2634 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 377, atomRank: 1)
!2635 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 381, atomRank: 1)
!2636 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 385, atomRank: 1)
!2637 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 389, atomRank: 1)
!2638 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 393, atomRank: 1)
!2639 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 397, atomRank: 1)
!2640 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 401, atomRank: 1)
!2641 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 405, atomRank: 1)
!2642 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 409, atomRank: 1)
!2643 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 413, atomRank: 1)
!2644 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 417, atomRank: 1)
!2645 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 421, atomRank: 1)
!2646 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 425, atomRank: 1)
!2647 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 429, atomRank: 1)
!2648 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 433, atomRank: 1)
!2649 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 437, atomRank: 1)
!2650 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 441, atomRank: 1)
!2651 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 445, atomRank: 1)
!2652 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 449, atomRank: 1)
!2653 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 453, atomRank: 1)
!2654 = !DILocation(line: 1240, column: 31, scope: !2613, atomGroup: 30, atomRank: 2)
!2655 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 458, atomRank: 1)
!2656 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 459, atomRank: 1)
!2657 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 460, atomRank: 1)
!2658 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 461, atomRank: 1)
!2659 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 462, atomRank: 1)
!2660 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 463, atomRank: 1)
!2661 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 464, atomRank: 1)
!2662 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 465, atomRank: 1)
!2663 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 466, atomRank: 1)
!2664 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 467, atomRank: 1)
!2665 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 468, atomRank: 1)
!2666 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 469, atomRank: 1)
!2667 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 470, atomRank: 1)
!2668 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 471, atomRank: 1)
!2669 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 472, atomRank: 1)
!2670 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 473, atomRank: 1)
!2671 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 474, atomRank: 1)
!2672 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 475, atomRank: 1)
!2673 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 476, atomRank: 1)
!2674 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 477, atomRank: 1)
!2675 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 478, atomRank: 1)
!2676 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 479, atomRank: 1)
!2677 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 480, atomRank: 1)
!2678 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 481, atomRank: 1)
!2679 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 482, atomRank: 1)
!2680 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 483, atomRank: 1)
!2681 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 484, atomRank: 1)
!2682 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 485, atomRank: 1)
!2683 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 486, atomRank: 1)
!2684 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 487, atomRank: 1)
!2685 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 488, atomRank: 1)
!2686 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 489, atomRank: 1)
!2687 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 490, atomRank: 1)
!2688 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 491, atomRank: 1)
!2689 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 492, atomRank: 1)
!2690 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 493, atomRank: 1)
!2691 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 494, atomRank: 1)
!2692 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 495, atomRank: 1)
!2693 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 496, atomRank: 1)
!2694 = !DILocation(line: 1242, column: 18, scope: !2610, atomGroup: 497, atomRank: 1)
!2695 = !DILocation(line: 1245, column: 1, scope: !2542, atomGroup: 32, atomRank: 1)
!2696 = !DILocation(line: 0, scope: !2490)
!2697 = !DILocation(line: 1161, column: 17, scope: !2490)
!2698 = !DILocation(line: 1161, column: 23, scope: !2490)
!2699 = !DILocation(line: 1161, column: 23, scope: !2490, atomGroup: 1, atomRank: 3)
!2700 = !DILocation(line: 1161, column: 12, scope: !2490, atomGroup: 1, atomRank: 2)
!2701 = !DILocation(line: 1161, column: 5, scope: !2490, atomGroup: 1, atomRank: 1)
!2702 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !2, file: !2, line: 44, type: !1862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2703 = distinct !DISubprogram(name: "EftVolley_Term", scope: !2, file: !2, line: 771, type: !1384, scopeLine: 771, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2704, keyInstructions: true)
!2704 = !{!2705, !2706, !2707}
!2705 = !DILocalVariable(name: "task", arg: 1, scope: !2703, file: !2, line: 771, type: !1180)
!2706 = !DILocalVariable(name: "w", scope: !2703, file: !2, line: 772, type: !270)
!2707 = !DILocalVariable(name: "slot", scope: !2703, file: !2, line: 773, type: !23)
!2708 = !DILocation(line: 0, scope: !2703)
!2709 = !DILocation(line: 772, column: 46, scope: !2703)
!2710 = !DILocation(line: 772, column: 46, scope: !2703, atomGroup: 1, atomRank: 2)
!2711 = !DILocation(line: 773, column: 41, scope: !2703)
!2712 = !DILocation(line: 773, column: 41, scope: !2703, atomGroup: 2, atomRank: 2)
!2713 = !DILocation(line: 776, column: 15, scope: !2714)
!2714 = distinct !DILexicalBlock(scope: !2703, file: !2, line: 776, column: 9)
!2715 = !DILocation(line: 776, column: 22, scope: !2714)
!2716 = !DILocation(line: 776, column: 27, scope: !2714, atomGroup: 3, atomRank: 2)
!2717 = !DILocation(line: 776, column: 27, scope: !2714, atomGroup: 3, atomRank: 1)
!2718 = !DILocation(line: 777, column: 41, scope: !2719)
!2719 = distinct !DILexicalBlock(scope: !2714, file: !2, line: 776, column: 33)
!2720 = !DILocation(line: 777, column: 9, scope: !2719)
!2721 = !DILocation(line: 778, column: 5, scope: !2719)
!2722 = !DILocation(line: 779, column: 1, scope: !2703, atomGroup: 4, atomRank: 1)
!2723 = distinct !DISubprogram(name: "EftEmit_TermState", scope: !2, file: !2, line: 1248, type: !2543, scopeLine: 1248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2724, keyInstructions: true)
!2724 = !{!2725, !2726}
!2725 = !DILocalVariable(name: "set", arg: 1, scope: !2723, file: !2, line: 1248, type: !406)
!2726 = !DILocalVariable(name: "st", arg: 2, scope: !2723, file: !2, line: 1248, type: !2270)
!2727 = !DILocation(line: 0, scope: !2723)
!2728 = !DILocation(line: 1249, column: 1, scope: !2723, atomGroup: 1, atomRank: 1)
!2729 = !DISubprogram(name: "EftShot_SetHeldFlagA8", scope: !2, file: !2, line: 55, type: !1357, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2730 = distinct !DISubprogram(name: "EftVolley_Update", scope: !2, file: !2, line: 782, type: !1384, scopeLine: 782, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2731, keyInstructions: true)
!2731 = !{!2732, !2733, !2734, !2735, !2736}
!2732 = !DILocalVariable(name: "task", arg: 1, scope: !2730, file: !2, line: 782, type: !1180)
!2733 = !DILocalVariable(name: "w", scope: !2730, file: !2, line: 783, type: !270)
!2734 = !DILocalVariable(name: "slot", scope: !2730, file: !2, line: 784, type: !23)
!2735 = !DILocalVariable(name: "next", scope: !2730, file: !2, line: 785, type: !20)
!2736 = !DILocalVariable(name: "alive", scope: !2730, file: !2, line: 786, type: !20)
!2737 = !DILocation(line: 0, scope: !2730)
!2738 = !DILocation(line: 783, column: 46, scope: !2730)
!2739 = !DILocation(line: 783, column: 46, scope: !2730, atomGroup: 1, atomRank: 2)
!2740 = !DILocation(line: 784, column: 41, scope: !2730)
!2741 = !DILocation(line: 784, column: 41, scope: !2730, atomGroup: 2, atomRank: 2)
!2742 = !DILocation(line: 788, column: 42, scope: !2743)
!2743 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 788, column: 9)
!2744 = !DILocation(line: 788, column: 9, scope: !2743)
!2745 = !DILocation(line: 788, column: 9, scope: !2743, atomGroup: 4, atomRank: 2)
!2746 = !DILocation(line: 788, column: 9, scope: !2743, atomGroup: 4, atomRank: 1)
!2747 = !DILocation(line: 791, column: 28, scope: !2730)
!2748 = !DILocation(line: 791, column: 38, scope: !2730)
!2749 = !DILocation(line: 791, column: 34, scope: !2730)
!2750 = !DILocation(line: 791, column: 5, scope: !2730)
!2751 = !DILocation(line: 792, column: 14, scope: !2752)
!2752 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 792, column: 9)
!2753 = !DILocation(line: 792, column: 20, scope: !2752)
!2754 = !DILocation(line: 792, column: 20, scope: !2752, atomGroup: 6, atomRank: 2)
!2755 = !DILocation(line: 792, column: 9, scope: !2752, atomGroup: 6, atomRank: 1)
!2756 = !DILocation(line: 793, column: 40, scope: !2757)
!2757 = distinct !DILexicalBlock(scope: !2758, file: !2, line: 793, column: 13)
!2758 = distinct !DILexicalBlock(scope: !2752, file: !2, line: 792, column: 31)
!2759 = !DILocation(line: 793, column: 13, scope: !2757)
!2760 = !DILocation(line: 793, column: 13, scope: !2757, atomGroup: 7, atomRank: 2)
!2761 = !DILocation(line: 0, scope: !2757)
!2762 = !DILocation(line: 793, column: 13, scope: !2757, atomGroup: 7, atomRank: 1)
!2763 = !DILocation(line: 794, column: 57, scope: !2764)
!2764 = distinct !DILexicalBlock(scope: !2757, file: !2, line: 793, column: 49)
!2765 = !DILocation(line: 794, column: 48, scope: !2764)
!2766 = !DILocation(line: 794, column: 13, scope: !2764)
!2767 = !DILocation(line: 795, column: 19, scope: !2764)
!2768 = !DILocation(line: 795, column: 25, scope: !2764, atomGroup: 8, atomRank: 1)
!2769 = !DILocation(line: 796, column: 22, scope: !2764)
!2770 = !DILocation(line: 796, column: 22, scope: !2764, atomGroup: 9, atomRank: 2)
!2771 = !DILocation(line: 796, column: 22, scope: !2764, atomGroup: 9, atomRank: 1)
!2772 = !DILocation(line: 797, column: 9, scope: !2764)
!2773 = !DILocation(line: 797, column: 20, scope: !2774)
!2774 = distinct !DILexicalBlock(scope: !2757, file: !2, line: 797, column: 20)
!2775 = !DILocation(line: 797, column: 20, scope: !2774, atomGroup: 10, atomRank: 2)
!2776 = !DILocation(line: 797, column: 20, scope: !2774, atomGroup: 10, atomRank: 1)
!2777 = !DILocation(line: 802, column: 12, scope: !2778)
!2778 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 802, column: 9)
!2779 = !DILocation(line: 798, column: 19, scope: !2780)
!2780 = distinct !DILexicalBlock(scope: !2774, file: !2, line: 797, column: 56)
!2781 = !DILocation(line: 798, column: 25, scope: !2780, atomGroup: 11, atomRank: 1)
!2782 = !DILocation(line: 799, column: 22, scope: !2780)
!2783 = !DILocation(line: 799, column: 22, scope: !2780, atomGroup: 12, atomRank: 2)
!2784 = !DILocation(line: 799, column: 22, scope: !2780, atomGroup: 12, atomRank: 1)
!2785 = !DILocation(line: 800, column: 9, scope: !2780)
!2786 = !DILocation(line: 802, column: 18, scope: !2778)
!2787 = !DILocation(line: 802, column: 18, scope: !2778, atomGroup: 13, atomRank: 2)
!2788 = !DILocation(line: 802, column: 18, scope: !2778, atomGroup: 13, atomRank: 1)
!2789 = !DILocation(line: 803, column: 23, scope: !2790)
!2790 = distinct !DILexicalBlock(scope: !2778, file: !2, line: 802, column: 28)
!2791 = !DILocation(line: 803, column: 23, scope: !2790, atomGroup: 14, atomRank: 3)
!2792 = !DILocation(line: 803, column: 9, scope: !2790, atomGroup: 14, atomRank: 1)
!2793 = !DILocation(line: 805, column: 44, scope: !2794)
!2794 = distinct !DILexicalBlock(scope: !2795, file: !2, line: 805, column: 17)
!2795 = distinct !DILexicalBlock(scope: !2790, file: !2, line: 803, column: 30)
!2796 = !DILocation(line: 805, column: 17, scope: !2794)
!2797 = !DILocation(line: 805, column: 17, scope: !2794, atomGroup: 15, atomRank: 2)
!2798 = !DILocation(line: 805, column: 17, scope: !2794, atomGroup: 15, atomRank: 1)
!2799 = !DILocation(line: 806, column: 26, scope: !2800)
!2800 = distinct !DILexicalBlock(scope: !2794, file: !2, line: 805, column: 53)
!2801 = !DILocation(line: 806, column: 26, scope: !2800, atomGroup: 16, atomRank: 2)
!2802 = !DILocation(line: 806, column: 26, scope: !2800, atomGroup: 16, atomRank: 1)
!2803 = !DILocation(line: 807, column: 31, scope: !2800)
!2804 = !DILocation(line: 807, column: 27, scope: !2800)
!2805 = !DILocation(line: 807, column: 47, scope: !2800)
!2806 = !DILocation(line: 807, column: 38, scope: !2800)
!2807 = !DILocation(line: 807, column: 17, scope: !2800)
!2808 = !DILocation(line: 808, column: 31, scope: !2800)
!2809 = !DILocation(line: 808, column: 27, scope: !2800)
!2810 = !DILocation(line: 808, column: 17, scope: !2800)
!2811 = !DILocation(line: 809, column: 41, scope: !2800)
!2812 = !DILocation(line: 809, column: 17, scope: !2800)
!2813 = !DILocation(line: 810, column: 29, scope: !2800, atomGroup: 17, atomRank: 1)
!2814 = !DILocation(line: 811, column: 13, scope: !2800)
!2815 = !DILocation(line: 815, column: 13, scope: !2795, atomGroup: 20, atomRank: 1)
!2816 = !DILocation(line: 817, column: 44, scope: !2817)
!2817 = distinct !DILexicalBlock(scope: !2795, file: !2, line: 817, column: 17)
!2818 = !DILocation(line: 817, column: 17, scope: !2817)
!2819 = !DILocation(line: 817, column: 17, scope: !2817, atomGroup: 21, atomRank: 2)
!2820 = !DILocation(line: 817, column: 52, scope: !2817, atomGroup: 21, atomRank: 1)
!2821 = !DILocation(line: 817, column: 62, scope: !2817)
!2822 = !DILocation(line: 817, column: 69, scope: !2817)
!2823 = !DILocation(line: 817, column: 75, scope: !2817)
!2824 = !DILocation(line: 817, column: 75, scope: !2817, atomGroup: 22, atomRank: 2)
!2825 = !DILocation(line: 817, column: 52, scope: !2817, atomGroup: 22, atomRank: 1)
!2826 = !DILocation(line: 818, column: 31, scope: !2827)
!2827 = distinct !DILexicalBlock(scope: !2817, file: !2, line: 817, column: 85)
!2828 = !DILocation(line: 818, column: 27, scope: !2827)
!2829 = !DILocation(line: 818, column: 47, scope: !2827)
!2830 = !DILocation(line: 818, column: 38, scope: !2827)
!2831 = !DILocation(line: 818, column: 17, scope: !2827)
!2832 = !DILocation(line: 819, column: 31, scope: !2827)
!2833 = !DILocation(line: 819, column: 27, scope: !2827)
!2834 = !DILocation(line: 819, column: 17, scope: !2827)
!2835 = !DILocation(line: 820, column: 41, scope: !2827)
!2836 = !DILocation(line: 820, column: 17, scope: !2827)
!2837 = !DILocation(line: 821, column: 13, scope: !2827)
!2838 = !DILocation(line: 822, column: 44, scope: !2839)
!2839 = distinct !DILexicalBlock(scope: !2795, file: !2, line: 822, column: 17)
!2840 = !DILocation(line: 822, column: 17, scope: !2839)
!2841 = !DILocation(line: 822, column: 17, scope: !2839, atomGroup: 23, atomRank: 2)
!2842 = !DILocation(line: 822, column: 17, scope: !2839, atomGroup: 23, atomRank: 1)
!2843 = !DILocation(line: 823, column: 26, scope: !2844)
!2844 = distinct !DILexicalBlock(scope: !2839, file: !2, line: 822, column: 53)
!2845 = !DILocation(line: 823, column: 26, scope: !2844, atomGroup: 24, atomRank: 2)
!2846 = !DILocation(line: 823, column: 26, scope: !2844, atomGroup: 24, atomRank: 1)
!2847 = !DILocation(line: 824, column: 29, scope: !2844, atomGroup: 25, atomRank: 1)
!2848 = !DILocation(line: 825, column: 13, scope: !2844)
!2849 = !DILocation(line: 832, column: 45, scope: !2730)
!2850 = !DILocation(line: 832, column: 13, scope: !2730, atomGroup: 29, atomRank: 2)
!2851 = !DILocation(line: 833, column: 15, scope: !2852, atomGroup: 30, atomRank: 2)
!2852 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 833, column: 9)
!2853 = !DILocation(line: 833, column: 20, scope: !2852, atomGroup: 30, atomRank: 1)
!2854 = !DILocation(line: 833, column: 27, scope: !2852)
!2855 = !DILocation(line: 833, column: 33, scope: !2852)
!2856 = !DILocation(line: 833, column: 33, scope: !2852, atomGroup: 31, atomRank: 2)
!2857 = !DILocation(line: 833, column: 43, scope: !2852, atomGroup: 31, atomRank: 1)
!2858 = !DILocation(line: 833, column: 51, scope: !2852)
!2859 = !DILocation(line: 833, column: 67, scope: !2852)
!2860 = !DILocation(line: 833, column: 74, scope: !2852)
!2861 = !DILocation(line: 833, column: 61, scope: !2852)
!2862 = !DILocation(line: 833, column: 59, scope: !2852, atomGroup: 32, atomRank: 2)
!2863 = !DILocation(line: 833, column: 43, scope: !2852, atomGroup: 32, atomRank: 1)
!2864 = !DILocation(line: 834, column: 18, scope: !2865, atomGroup: 33, atomRank: 2)
!2865 = distinct !DILexicalBlock(scope: !2852, file: !2, line: 833, column: 82)
!2866 = !DILocation(line: 834, column: 18, scope: !2865, atomGroup: 33, atomRank: 1)
!2867 = !DILocation(line: 835, column: 5, scope: !2865)
!2868 = !DILocation(line: 836, column: 36, scope: !2869)
!2869 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 836, column: 9)
!2870 = !DILocation(line: 836, column: 9, scope: !2869)
!2871 = !DILocation(line: 836, column: 9, scope: !2869, atomGroup: 34, atomRank: 2)
!2872 = !DILocation(line: 836, column: 9, scope: !2869, atomGroup: 34, atomRank: 1)
!2873 = !DILocation(line: 837, column: 18, scope: !2874)
!2874 = distinct !DILexicalBlock(scope: !2875, file: !2, line: 837, column: 13)
!2875 = distinct !DILexicalBlock(scope: !2869, file: !2, line: 836, column: 49)
!2876 = !DILocation(line: 837, column: 13, scope: !2874, atomGroup: 35, atomRank: 1)
!2877 = !DILocation(line: 840, column: 18, scope: !2875, atomGroup: 37, atomRank: 2)
!2878 = !DILocation(line: 840, column: 18, scope: !2875, atomGroup: 37, atomRank: 1)
!2879 = !DILocation(line: 841, column: 5, scope: !2875)
!2880 = !DILocation(line: 842, column: 37, scope: !2730)
!2881 = !DILocation(line: 842, column: 51, scope: !2730)
!2882 = !DILocation(line: 842, column: 48, scope: !2730)
!2883 = !DILocation(line: 842, column: 5, scope: !2730)
!2884 = !DILocation(line: 843, column: 9, scope: !2885, atomGroup: 38, atomRank: 1)
!2885 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 843, column: 9)
!2886 = !DILocation(line: 844, column: 15, scope: !2887)
!2887 = distinct !DILexicalBlock(scope: !2885, file: !2, line: 843, column: 15)
!2888 = !DILocation(line: 844, column: 20, scope: !2887)
!2889 = !DILocation(line: 844, column: 20, scope: !2887, atomGroup: 39, atomRank: 2)
!2890 = !DILocation(line: 844, column: 20, scope: !2887, atomGroup: 39, atomRank: 1)
!2891 = !DILocation(line: 845, column: 5, scope: !2887)
!2892 = !DILocation(line: 846, column: 12, scope: !2893)
!2893 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 846, column: 9)
!2894 = !DILocation(line: 846, column: 18, scope: !2893)
!2895 = !DILocation(line: 846, column: 18, scope: !2893, atomGroup: 40, atomRank: 2)
!2896 = !DILocation(line: 846, column: 18, scope: !2893, atomGroup: 40, atomRank: 1)
!2897 = !DILocation(line: 849, column: 20, scope: !2898, atomGroup: 42, atomRank: 1)
!2898 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 849, column: 9)
!2899 = !DILocation(line: 847, column: 12, scope: !2900)
!2900 = distinct !DILexicalBlock(scope: !2893, file: !2, line: 846, column: 28)
!2901 = !DILocation(line: 847, column: 20, scope: !2900)
!2902 = !DILocation(line: 847, column: 20, scope: !2900, atomGroup: 41, atomRank: 2)
!2903 = !DILocation(line: 847, column: 20, scope: !2900, atomGroup: 41, atomRank: 1)
!2904 = !DILocation(line: 849, column: 20, scope: !2898, atomGroup: 502, atomRank: 1)
!2905 = !DILocation(line: 850, column: 9, scope: !2906)
!2906 = distinct !DILexicalBlock(scope: !2898, file: !2, line: 849, column: 44)
!2907 = !DILocation(line: 851, column: 5, scope: !2906)
!2908 = !DILocation(line: 852, column: 23, scope: !2909)
!2909 = distinct !DILexicalBlock(scope: !2910, file: !2, line: 852, column: 13)
!2910 = distinct !DILexicalBlock(scope: !2911, file: !2, line: 851, column: 35)
!2911 = distinct !DILexicalBlock(scope: !2898, file: !2, line: 851, column: 16)
!2912 = !DILocation(line: 852, column: 23, scope: !2909, atomGroup: 45, atomRank: 2)
!2913 = !DILocation(line: 852, column: 33, scope: !2909, atomGroup: 45, atomRank: 1)
!2914 = !DILocation(line: 852, column: 39, scope: !2909)
!2915 = !DILocation(line: 852, column: 53, scope: !2909)
!2916 = !DILocation(line: 852, column: 47, scope: !2909, atomGroup: 46, atomRank: 2)
!2917 = !DILocation(line: 852, column: 33, scope: !2909, atomGroup: 46, atomRank: 1)
!2918 = !DILocation(line: 853, column: 22, scope: !2919, atomGroup: 47, atomRank: 2)
!2919 = distinct !DILexicalBlock(scope: !2909, file: !2, line: 852, column: 63)
!2920 = !DILocation(line: 853, column: 22, scope: !2919, atomGroup: 47, atomRank: 1)
!2921 = !DILocation(line: 854, column: 9, scope: !2919)
!2922 = !DILocation(line: 855, column: 22, scope: !2923)
!2923 = distinct !DILexicalBlock(scope: !2911, file: !2, line: 855, column: 16)
!2924 = !DILocation(line: 855, column: 29, scope: !2923)
!2925 = !DILocation(line: 855, column: 35, scope: !2923)
!2926 = !DILocation(line: 855, column: 35, scope: !2923, atomGroup: 48, atomRank: 2)
!2927 = !DILocation(line: 855, column: 35, scope: !2923, atomGroup: 48, atomRank: 1)
!2928 = !DILocation(line: 857, column: 41, scope: !2929)
!2929 = distinct !DILexicalBlock(scope: !2930, file: !2, line: 856, column: 32)
!2930 = distinct !DILexicalBlock(scope: !2931, file: !2, line: 856, column: 13)
!2931 = distinct !DILexicalBlock(scope: !2923, file: !2, line: 855, column: 40)
!2932 = !DILocation(line: 857, column: 38, scope: !2929)
!2933 = !DILocation(line: 857, column: 51, scope: !2929)
!2934 = !DILocation(line: 857, column: 47, scope: !2929)
!2935 = !DILocation(line: 857, column: 13, scope: !2929)
!2936 = !DILocation(line: 858, column: 9, scope: !2929)
!2937 = !DILocation(line: 860, column: 1, scope: !2730, atomGroup: 50, atomRank: 1)
!2938 = !DISubprogram(name: "BtlScene_IsCharStopped", scope: !2, file: !2, line: 36, type: !1837, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2939 = !DISubprogram(name: "EftEmit_UpdateNodesReq", scope: !2, file: !2, line: 65, type: !2940, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2940 = !DISubroutineType(types: !2941)
!2941 = !{null, !1098, !2442}
!2942 = !DISubprogram(name: "EftEmit_UpdateTrailWidth", scope: !2, file: !2, line: 66, type: !2543, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2943 = distinct !DISubprogram(name: "EftVolley_PostUpdate", scope: !2, file: !2, line: 863, type: !1384, scopeLine: 863, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2944, keyInstructions: true)
!2944 = !{!2945, !2946}
!2945 = !DILocalVariable(name: "task", arg: 1, scope: !2943, file: !2, line: 863, type: !1180)
!2946 = !DILocalVariable(name: "w", scope: !2943, file: !2, line: 864, type: !270)
!2947 = !DILocation(line: 0, scope: !2943)
!2948 = !DILocation(line: 864, column: 46, scope: !2943)
!2949 = !DILocation(line: 864, column: 46, scope: !2943, atomGroup: 1, atomRank: 2)
!2950 = !DILocation(line: 866, column: 35, scope: !2951)
!2951 = distinct !DILexicalBlock(scope: !2943, file: !2, line: 866, column: 9)
!2952 = !DILocation(line: 866, column: 45, scope: !2951)
!2953 = !DILocation(line: 866, column: 9, scope: !2951)
!2954 = !DILocation(line: 866, column: 9, scope: !2951, atomGroup: 2, atomRank: 2)
!2955 = !DILocation(line: 866, column: 9, scope: !2951, atomGroup: 2, atomRank: 1)
!2956 = !DILocation(line: 869, column: 28, scope: !2943)
!2957 = !DILocation(line: 869, column: 25, scope: !2943)
!2958 = !DILocation(line: 869, column: 38, scope: !2943)
!2959 = !DILocation(line: 869, column: 34, scope: !2943)
!2960 = !DILocation(line: 869, column: 5, scope: !2943)
!2961 = !DILocation(line: 0, scope: !1869, inlinedAt: !2962)
!2962 = distinct !DILocation(line: 870, column: 5, scope: !2943)
!2963 = !DILocation(line: 585, column: 83, scope: !1869, inlinedAt: !2962)
!2964 = !DILocation(line: 585, column: 90, scope: !1869, inlinedAt: !2962)
!2965 = !DILocation(line: 588, column: 5, scope: !1869, inlinedAt: !2962, atomGroup: 279, atomRank: 1)
!2966 = !DILocation(line: 589, column: 39, scope: !1882, inlinedAt: !2962)
!2967 = !DILocation(line: 589, column: 33, scope: !1882, inlinedAt: !2962)
!2968 = !DILocation(line: 589, column: 13, scope: !1882, inlinedAt: !2962)
!2969 = !DILocation(line: 589, column: 13, scope: !1882, inlinedAt: !2962, atomGroup: 6, atomRank: 2)
!2970 = !DILocation(line: 589, column: 13, scope: !1882, inlinedAt: !2962, atomGroup: 6, atomRank: 1)
!2971 = !DILocation(line: 592, column: 26, scope: !1890, inlinedAt: !2962, atomGroup: 8, atomRank: 1)
!2972 = !DILocation(line: 588, column: 26, scope: !1884, inlinedAt: !2962, atomGroup: 9, atomRank: 2)
!2973 = !DILocation(line: 588, column: 34, scope: !1884, inlinedAt: !2962, atomGroup: 10, atomRank: 2)
!2974 = !DILocation(line: 588, column: 19, scope: !1884, inlinedAt: !2962, atomGroup: 4, atomRank: 1)
!2975 = !DILocation(line: 588, column: 5, scope: !1869, inlinedAt: !2962, atomGroup: 5, atomRank: 1)
!2976 = distinct !{!2976, !2977, !2978}
!2977 = !DILocation(line: 588, column: 5, scope: !1869, inlinedAt: !2962)
!2978 = !DILocation(line: 594, column: 5, scope: !1869, inlinedAt: !2962)
!2979 = !DILocation(line: 871, column: 15, scope: !2980)
!2980 = distinct !DILexicalBlock(scope: !2943, file: !2, line: 871, column: 9)
!2981 = !DILocation(line: 871, column: 20, scope: !2980)
!2982 = !DILocation(line: 871, column: 20, scope: !2980, atomGroup: 4, atomRank: 2)
!2983 = !DILocation(line: 871, column: 20, scope: !2980, atomGroup: 4, atomRank: 1)
!2984 = !DILocation(line: 872, column: 18, scope: !2985)
!2985 = distinct !DILexicalBlock(scope: !2980, file: !2, line: 871, column: 25)
!2986 = !DILocation(line: 872, column: 18, scope: !2985, atomGroup: 5, atomRank: 2)
!2987 = !DILocation(line: 872, column: 18, scope: !2985, atomGroup: 5, atomRank: 1)
!2988 = !DILocation(line: 873, column: 5, scope: !2985)
!2989 = !DILocation(line: 874, column: 1, scope: !2943, atomGroup: 6, atomRank: 1)
!2990 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !2, file: !2, line: 64, type: !2991, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2991 = !DISubroutineType(types: !2992)
!2992 = !{!20, !406, !2270}
!2993 = distinct !DISubprogram(name: "EftVolley_Reset", scope: !2, file: !2, line: 877, type: !1384, scopeLine: 877, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2994, keyInstructions: true)
!2994 = !{!2995, !2996}
!2995 = !DILocalVariable(name: "task", arg: 1, scope: !2993, file: !2, line: 877, type: !1180)
!2996 = !DILocalVariable(name: "w", scope: !2993, file: !2, line: 878, type: !270)
!2997 = !DILocation(line: 0, scope: !2993)
!2998 = !DILocation(line: 878, column: 46, scope: !2993)
!2999 = !DILocation(line: 878, column: 46, scope: !2993, atomGroup: 1, atomRank: 2)
!3000 = !DILocation(line: 880, column: 14, scope: !3001)
!3001 = distinct !DILexicalBlock(scope: !2993, file: !2, line: 880, column: 9)
!3002 = !DILocation(line: 880, column: 20, scope: !3001)
!3003 = !DILocation(line: 880, column: 20, scope: !3001, atomGroup: 2, atomRank: 2)
!3004 = !DILocation(line: 880, column: 9, scope: !3001, atomGroup: 2, atomRank: 1)
!3005 = !DILocation(line: 881, column: 18, scope: !3006, atomGroup: 3, atomRank: 2)
!3006 = distinct !DILexicalBlock(scope: !3001, file: !2, line: 880, column: 31)
!3007 = !DILocation(line: 881, column: 18, scope: !3006, atomGroup: 3, atomRank: 1)
!3008 = !DILocation(line: 882, column: 28, scope: !3006)
!3009 = !DILocation(line: 882, column: 25, scope: !3006)
!3010 = !DILocation(line: 882, column: 38, scope: !3006)
!3011 = !DILocation(line: 882, column: 34, scope: !3006)
!3012 = !DILocation(line: 882, column: 9, scope: !3006)
!3013 = !DILocation(line: 883, column: 5, scope: !3006)
!3014 = !DILocation(line: 884, column: 5, scope: !2993)
!3015 = !DILocation(line: 885, column: 1, scope: !2993, atomGroup: 4, atomRank: 1)
!3016 = !DISubprogram(name: "EftEmit_KillAll", scope: !2, file: !2, line: 63, type: !2543, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3017 = distinct !DISubprogram(name: "EftVolley_Draw", scope: !2, file: !2, line: 888, type: !1384, scopeLine: 888, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3018, keyInstructions: true)
!3018 = !{!3019}
!3019 = !DILocalVariable(name: "task", arg: 1, scope: !3017, file: !2, line: 888, type: !1180)
!3020 = !DILocation(line: 0, scope: !3017)
!3021 = !DILocation(line: 889, column: 1, scope: !3017, atomGroup: 1, atomRank: 1)
!3022 = distinct !DISubprogram(name: "EftVolleyGroup_Init", scope: !2, file: !2, line: 893, type: !1444, scopeLine: 893, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3023, keyInstructions: true)
!3023 = !{!3024, !3025, !3026}
!3024 = !DILocalVariable(name: "task", arg: 1, scope: !3022, file: !2, line: 893, type: !1180)
!3025 = !DILocalVariable(name: "slot", arg: 2, scope: !3022, file: !2, line: 893, type: !1098)
!3026 = !DILocalVariable(name: "set", scope: !3022, file: !2, line: 894, type: !137)
!3027 = !DILocation(line: 0, scope: !3022)
!3028 = !DILocation(line: 894, column: 41, scope: !3022)
!3029 = !DILocation(line: 894, column: 41, scope: !3022, atomGroup: 1, atomRank: 2)
!3030 = !DILocation(line: 896, column: 5, scope: !3022)
!3031 = !DILocation(line: 897, column: 12, scope: !3022)
!3032 = !DILocation(line: 897, column: 5, scope: !3022)
!3033 = !DILocation(line: 898, column: 41, scope: !3022)
!3034 = !DILocation(line: 898, column: 35, scope: !3022)
!3035 = !DILocation(line: 898, column: 5, scope: !3022)
!3036 = !DILocation(line: 899, column: 5, scope: !3022)
!3037 = !DILocation(line: 900, column: 15, scope: !3038)
!3038 = distinct !DILexicalBlock(scope: !3022, file: !2, line: 900, column: 9)
!3039 = !DILocation(line: 900, column: 22, scope: !3038)
!3040 = !DILocation(line: 900, column: 28, scope: !3038)
!3041 = !DILocation(line: 900, column: 28, scope: !3038, atomGroup: 2, atomRank: 2)
!3042 = !DILocation(line: 900, column: 28, scope: !3038, atomGroup: 2, atomRank: 1)
!3043 = !DILocation(line: 901, column: 50, scope: !3044)
!3044 = distinct !DILexicalBlock(scope: !3038, file: !2, line: 900, column: 39)
!3045 = !DILocation(line: 901, column: 44, scope: !3044)
!3046 = !DILocation(line: 901, column: 22, scope: !3044, atomGroup: 3, atomRank: 3)
!3047 = !DILocation(line: 901, column: 22, scope: !3044, atomGroup: 3, atomRank: 2)
!3048 = !DILocation(line: 901, column: 14, scope: !3044)
!3049 = !DILocation(line: 901, column: 20, scope: !3044, atomGroup: 3, atomRank: 1)
!3050 = !DILocation(line: 902, column: 5, scope: !3044)
!3051 = !DILocation(line: 903, column: 1, scope: !3022, atomGroup: 4, atomRank: 1)
!3052 = !DISubprogram(name: "EftShot_Nop", scope: !2, file: !2, line: 56, type: !1357, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3053 = distinct !DISubprogram(name: "EftEmit_LoadSet", scope: !2, file: !2, line: 948, type: !3054, scopeLine: 948, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3057, keyInstructions: true)
!3054 = !DISubroutineType(types: !3055)
!3055 = !{null, !1090, !406, !3056, !1854, !20, !20}
!3056 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !143, size: 64)
!3057 = !{!3058, !3059, !3060, !3061, !3062, !3063, !3064, !3065, !3066, !3067, !3068, !3069, !3070, !3071, !3072, !3074, !3075, !3076, !3077, !3080, !3081, !3082, !3083, !3087, !3088, !3092, !3093, !3097, !3098, !3102, !3103, !3106, !3107, !3110, !3111, !3115, !3116, !3119, !3123, !3124, !3130}
!3058 = !DILocalVariable(name: "owner", arg: 1, scope: !3053, file: !2, line: 948, type: !1090)
!3059 = !DILocalVariable(name: "set", arg: 2, scope: !3053, file: !2, line: 948, type: !406)
!3060 = !DILocalVariable(name: "given", arg: 3, scope: !3053, file: !2, line: 948, type: !3056)
!3061 = !DILocalVariable(name: "base", arg: 4, scope: !3053, file: !2, line: 948, type: !1854)
!3062 = !DILocalVariable(name: "common", arg: 5, scope: !3053, file: !2, line: 948, type: !20)
!3063 = !DILocalVariable(name: "idx", arg: 6, scope: !3053, file: !2, line: 948, type: !20)
!3064 = !DILocalVariable(name: "nPart", scope: !3053, file: !2, line: 949, type: !20)
!3065 = !DILocalVariable(name: "nPair", scope: !3053, file: !2, line: 950, type: !20)
!3066 = !DILocalVariable(name: "nRes", scope: !3053, file: !2, line: 951, type: !20)
!3067 = !DILocalVariable(name: "i", scope: !3053, file: !2, line: 952, type: !20)
!3068 = !DILocalVariable(name: "head", scope: !3053, file: !2, line: 953, type: !142)
!3069 = !DILocalVariable(name: "defs", scope: !3053, file: !2, line: 954, type: !171)
!3070 = !DILocalVariable(name: "off", scope: !3053, file: !2, line: 955, type: !20)
!3071 = !DILocalVariable(name: "parts", scope: !3053, file: !2, line: 956, type: !183)
!3072 = !DILocalVariable(name: "g", scope: !3053, file: !2, line: 957, type: !3073)
!3073 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 32)
!3074 = !DILocalVariable(name: "next", scope: !3053, file: !2, line: 958, type: !20)
!3075 = !DILocalVariable(name: "tbl", scope: !3053, file: !2, line: 959, type: !41)
!3076 = !DILocalVariable(name: "j", scope: !3053, file: !2, line: 960, type: !20)
!3077 = !DILocalVariable(name: "def", scope: !3078, file: !2, line: 982, type: !171)
!3078 = distinct !DILexicalBlock(scope: !3079, file: !2, line: 981, column: 41)
!3079 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 981, column: 5)
!3080 = !DILocalVariable(name: "count", scope: !3078, file: !2, line: 983, type: !41)
!3081 = !DILocalVariable(name: "cOff", scope: !3078, file: !2, line: 984, type: !20)
!3082 = !DILocalVariable(name: "n", scope: !3078, file: !2, line: 985, type: !20)
!3083 = !DILocalVariable(name: "__r2l14", scope: !3084, file: !2, line: 1010, type: !21)
!3084 = distinct !DILexicalBlock(scope: !3085, file: !2, line: 1010, column: 26)
!3085 = distinct !DILexicalBlock(scope: !3086, file: !2, line: 1009, column: 28)
!3086 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 1009, column: 9)
!3087 = !DILocalVariable(name: "__r2l15", scope: !3084, file: !2, line: 1010, type: !20)
!3088 = !DILocalVariable(name: "__r2l16", scope: !3089, file: !2, line: 1013, type: !21)
!3089 = distinct !DILexicalBlock(scope: !3090, file: !2, line: 1013, column: 26)
!3090 = distinct !DILexicalBlock(scope: !3091, file: !2, line: 1012, column: 28)
!3091 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 1012, column: 9)
!3092 = !DILocalVariable(name: "__r2l17", scope: !3089, file: !2, line: 1013, type: !20)
!3093 = !DILocalVariable(name: "__r2l18", scope: !3094, file: !2, line: 1016, type: !21)
!3094 = distinct !DILexicalBlock(scope: !3095, file: !2, line: 1016, column: 26)
!3095 = distinct !DILexicalBlock(scope: !3096, file: !2, line: 1015, column: 28)
!3096 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 1015, column: 9)
!3097 = !DILocalVariable(name: "__r2l19", scope: !3094, file: !2, line: 1016, type: !20)
!3098 = !DILocalVariable(name: "__r2l20", scope: !3099, file: !2, line: 1019, type: !21)
!3099 = distinct !DILexicalBlock(scope: !3100, file: !2, line: 1019, column: 26)
!3100 = distinct !DILexicalBlock(scope: !3101, file: !2, line: 1018, column: 28)
!3101 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 1018, column: 9)
!3102 = !DILocalVariable(name: "__r2l21", scope: !3099, file: !2, line: 1019, type: !20)
!3103 = !DILocalVariable(name: "def", scope: !3104, file: !2, line: 1022, type: !171)
!3104 = distinct !DILexicalBlock(scope: !3105, file: !2, line: 1021, column: 41)
!3105 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 1021, column: 5)
!3106 = !DILocalVariable(name: "two", scope: !3104, file: !2, line: 1023, type: !20)
!3107 = !DILocalVariable(name: "n", scope: !3108, file: !2, line: 1034, type: !20)
!3108 = distinct !DILexicalBlock(scope: !3109, file: !2, line: 1033, column: 41)
!3109 = distinct !DILexicalBlock(scope: !3104, file: !2, line: 1033, column: 9)
!3110 = !DILocalVariable(name: "m", scope: !3108, file: !2, line: 1035, type: !20)
!3111 = !DILocalVariable(name: "__r2l22", scope: !3112, file: !2, line: 1040, type: !20)
!3112 = distinct !DILexicalBlock(scope: !3113, file: !2, line: 1040, column: 39)
!3113 = distinct !DILexicalBlock(scope: !3114, file: !2, line: 1039, column: 20)
!3114 = distinct !DILexicalBlock(scope: !3108, file: !2, line: 1037, column: 17)
!3115 = !DILocalVariable(name: "__r2l23", scope: !3112, file: !2, line: 1040, type: !1854)
!3116 = !DILocalVariable(name: "n", scope: !3117, file: !2, line: 1059, type: !20)
!3117 = distinct !DILexicalBlock(scope: !3118, file: !2, line: 1058, column: 43)
!3118 = distinct !DILexicalBlock(scope: !3104, file: !2, line: 1058, column: 9)
!3119 = !DILocalVariable(name: "__r2l24", scope: !3120, file: !2, line: 1064, type: !20)
!3120 = distinct !DILexicalBlock(scope: !3121, file: !2, line: 1064, column: 42)
!3121 = distinct !DILexicalBlock(scope: !3122, file: !2, line: 1063, column: 20)
!3122 = distinct !DILexicalBlock(scope: !3117, file: !2, line: 1061, column: 17)
!3123 = !DILocalVariable(name: "__r2l25", scope: !3120, file: !2, line: 1064, type: !1854)
!3124 = !DILocalVariable(name: "__r2l26", scope: !3125, file: !2, line: 1070, type: !20)
!3125 = distinct !DILexicalBlock(scope: !3126, file: !2, line: 1070, column: 46)
!3126 = distinct !DILexicalBlock(scope: !3127, file: !2, line: 1069, column: 24)
!3127 = distinct !DILexicalBlock(scope: !3128, file: !2, line: 1067, column: 21)
!3128 = distinct !DILexicalBlock(scope: !3129, file: !2, line: 1066, column: 22)
!3129 = distinct !DILexicalBlock(scope: !3117, file: !2, line: 1066, column: 17)
!3130 = !DILocalVariable(name: "__r2l27", scope: !3125, file: !2, line: 1070, type: !1854)
!3131 = !DILocation(line: 0, scope: !3053)
!3132 = !DILocation(line: 962, column: 18, scope: !3053, atomGroup: 4, atomRank: 2)
!3133 = !DILocation(line: 962, column: 10, scope: !3053)
!3134 = !DILocation(line: 962, column: 16, scope: !3053, atomGroup: 4, atomRank: 1)
!3135 = !DILocation(line: 963, column: 15, scope: !3136, atomGroup: 5, atomRank: 2)
!3136 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 963, column: 9)
!3137 = !DILocation(line: 963, column: 15, scope: !3136, atomGroup: 5, atomRank: 1)
!3138 = !DILocation(line: 965, column: 23, scope: !3139, atomGroup: 7, atomRank: 2)
!3139 = distinct !DILexicalBlock(scope: !3136, file: !2, line: 965, column: 16)
!3140 = !DILocation(line: 965, column: 23, scope: !3139, atomGroup: 7, atomRank: 1)
!3141 = !DILocation(line: 966, column: 46, scope: !3142, atomGroup: 8, atomRank: 3)
!3142 = distinct !DILexicalBlock(scope: !3139, file: !2, line: 965, column: 29)
!3143 = !DILocation(line: 967, column: 5, scope: !3142)
!3144 = !DILocation(line: 968, column: 46, scope: !3145, atomGroup: 9, atomRank: 3)
!3145 = distinct !DILexicalBlock(scope: !3139, file: !2, line: 967, column: 12)
!3146 = !DILocation(line: 0, scope: !3136)
!3147 = !DILocation(line: 971, column: 15, scope: !3053, atomGroup: 11, atomRank: 1)
!3148 = !DILocation(line: 972, column: 74, scope: !3053, atomGroup: 12, atomRank: 2)
!3149 = !DILocation(line: 973, column: 10, scope: !3053)
!3150 = !DILocation(line: 973, column: 18, scope: !3053, atomGroup: 13, atomRank: 1)
!3151 = !DILocation(line: 974, column: 17, scope: !3053)
!3152 = !DILocation(line: 974, column: 11, scope: !3053)
!3153 = !DILocation(line: 974, column: 25, scope: !3053)
!3154 = !DILocation(line: 975, column: 70, scope: !3053, atomGroup: 15, atomRank: 2)
!3155 = !DILocation(line: 976, column: 10, scope: !3053)
!3156 = !DILocation(line: 976, column: 16, scope: !3053, atomGroup: 16, atomRank: 1)
!3157 = !DILocation(line: 979, column: 9, scope: !3158)
!3158 = distinct !DILexicalBlock(scope: !3159, file: !2, line: 978, column: 30)
!3159 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 978, column: 5)
!3160 = !DILocation(line: 979, column: 23, scope: !3158, atomGroup: 21, atomRank: 1)
!3161 = !DILocation(line: 979, column: 23, scope: !3158, atomGroup: 513, atomRank: 1)
!3162 = !DILocation(line: 979, column: 23, scope: !3158, atomGroup: 517, atomRank: 1)
!3163 = !DILocation(line: 979, column: 23, scope: !3158, atomGroup: 521, atomRank: 1)
!3164 = !DILocation(line: 977, column: 16, scope: !3053)
!3165 = !DILocation(line: 977, column: 11, scope: !3053, atomGroup: 17, atomRank: 2)
!3166 = !DILocation(line: 981, column: 27, scope: !3079)
!3167 = !DILocation(line: 981, column: 19, scope: !3079, atomGroup: 505, atomRank: 1)
!3168 = !DILocation(line: 981, column: 5, scope: !3053, atomGroup: 506, atomRank: 1)
!3169 = !DILocation(line: 982, column: 48, scope: !3078, atomGroup: 27, atomRank: 2)
!3170 = !DILocation(line: 0, scope: !3078)
!3171 = !DILocation(line: 987, column: 30, scope: !3078)
!3172 = !DILocation(line: 987, column: 14, scope: !3078)
!3173 = !DILocation(line: 987, column: 14, scope: !3078, atomGroup: 28, atomRank: 3)
!3174 = !DILocation(line: 987, column: 13, scope: !3078, atomGroup: 28, atomRank: 2)
!3175 = !DILocation(line: 988, column: 21, scope: !3078, atomGroup: 29, atomRank: 2)
!3176 = !DILocation(line: 988, column: 12, scope: !3078)
!3177 = !DILocation(line: 988, column: 18, scope: !3078, atomGroup: 29, atomRank: 1)
!3178 = !DILocation(line: 989, column: 18, scope: !3078, atomGroup: 30, atomRank: 1)
!3179 = !DILocation(line: 990, column: 24, scope: !3078, atomGroup: 31, atomRank: 2)
!3180 = !DILocation(line: 990, column: 12, scope: !3078)
!3181 = !DILocation(line: 990, column: 22, scope: !3078, atomGroup: 31, atomRank: 1)
!3182 = !DILocation(line: 991, column: 12, scope: !3078)
!3183 = !DILocation(line: 991, column: 22, scope: !3078, atomGroup: 32, atomRank: 1)
!3184 = !DILocation(line: 992, column: 12, scope: !3078)
!3185 = !DILocation(line: 992, column: 21, scope: !3078, atomGroup: 33, atomRank: 1)
!3186 = !DILocation(line: 993, column: 45, scope: !3078)
!3187 = !DILocalVariable(name: "type", arg: 1, scope: !3188, file: !2, line: 922, type: !20)
!3188 = distinct !DISubprogram(name: "EftEmit_TypeToResKind", scope: !2, file: !2, line: 922, type: !1837, scopeLine: 922, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3189, keyInstructions: true)
!3189 = !{!3187, !3190}
!3190 = !DILocalVariable(name: "kind", scope: !3188, file: !2, line: 923, type: !20)
!3191 = !DILocation(line: 0, scope: !3188, inlinedAt: !3192)
!3192 = distinct !DILocation(line: 993, column: 18, scope: !3078)
!3193 = !DILocation(line: 925, column: 5, scope: !3188, inlinedAt: !3192, atomGroup: 2, atomRank: 1)
!3194 = !DILocation(line: 993, column: 18, scope: !3078, atomGroup: 34, atomRank: 2)
!3195 = !DILocation(line: 993, column: 12, scope: !3078)
!3196 = !DILocation(line: 993, column: 16, scope: !3078, atomGroup: 34, atomRank: 1)
!3197 = !DILocation(line: 994, column: 23, scope: !3078)
!3198 = !DILocation(line: 995, column: 67, scope: !3078, atomGroup: 36, atomRank: 2)
!3199 = !DILocation(line: 996, column: 23, scope: !3078, atomGroup: 37, atomRank: 3)
!3200 = !DILocation(line: 996, column: 23, scope: !3078, atomGroup: 37, atomRank: 2)
!3201 = !DILocation(line: 996, column: 12, scope: !3078)
!3202 = !DILocation(line: 996, column: 21, scope: !3078, atomGroup: 37, atomRank: 1)
!3203 = !DILocation(line: 997, column: 16, scope: !3078)
!3204 = !DILocation(line: 997, column: 23, scope: !3078)
!3205 = !DILocation(line: 997, column: 23, scope: !3078, atomGroup: 38, atomRank: 3)
!3206 = !DILocation(line: 997, column: 13, scope: !3078, atomGroup: 38, atomRank: 2)
!3207 = !DILocation(line: 998, column: 15, scope: !3078, atomGroup: 39, atomRank: 2)
!3208 = !DILocation(line: 999, column: 18, scope: !3209)
!3209 = distinct !DILexicalBlock(scope: !3078, file: !2, line: 999, column: 13)
!3210 = !DILocation(line: 999, column: 23, scope: !3209, atomGroup: 40, atomRank: 2)
!3211 = !DILocation(line: 999, column: 23, scope: !3209, atomGroup: 40, atomRank: 1)
!3212 = !DILocation(line: 1000, column: 19, scope: !3213, atomGroup: 41, atomRank: 2)
!3213 = distinct !DILexicalBlock(scope: !3209, file: !2, line: 999, column: 29)
!3214 = !DILocation(line: 1001, column: 31, scope: !3213)
!3215 = !DILocation(line: 1001, column: 21, scope: !3213)
!3216 = !DILocation(line: 1001, column: 18, scope: !3213, atomGroup: 42, atomRank: 2)
!3217 = !DILocation(line: 1002, column: 20, scope: !3213)
!3218 = !DILocation(line: 1002, column: 20, scope: !3213, atomGroup: 43, atomRank: 2)
!3219 = !DILocation(line: 1002, column: 20, scope: !3213, atomGroup: 43, atomRank: 1)
!3220 = !DILocation(line: 1003, column: 9, scope: !3213)
!3221 = !DILocation(line: 981, column: 37, scope: !3079, atomGroup: 44, atomRank: 2)
!3222 = !DILocation(line: 981, column: 21, scope: !3079)
!3223 = !DILocation(line: 981, column: 19, scope: !3079, atomGroup: 25, atomRank: 1)
!3224 = !DILocation(line: 981, column: 5, scope: !3053, atomGroup: 26, atomRank: 1)
!3225 = distinct !{!3225, !3226, !3227}
!3226 = !DILocation(line: 981, column: 5, scope: !3053)
!3227 = !DILocation(line: 1004, column: 5, scope: !3053)
!3228 = !DILocation(line: 1005, column: 15, scope: !3229, atomGroup: 46, atomRank: 1)
!3229 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 1005, column: 9)
!3230 = !DILocation(line: 1008, column: 16, scope: !3053, atomGroup: 48, atomRank: 2)
!3231 = !DILocation(line: 1009, column: 9, scope: !3086)
!3232 = !DILocation(line: 1009, column: 23, scope: !3086, atomGroup: 49, atomRank: 2)
!3233 = !DILocation(line: 1009, column: 23, scope: !3086, atomGroup: 49, atomRank: 1)
!3234 = !DILocation(line: 1010, column: 65, scope: !3084, atomGroup: 51, atomRank: 2)
!3235 = !DILocation(line: 0, scope: !3084)
!3236 = !DILocation(line: 1010, column: 98, scope: !3084, atomGroup: 52, atomRank: 2)
!3237 = !DILocation(line: 1010, column: 121, scope: !3084, atomGroup: 50, atomRank: 2)
!3238 = !DILocation(line: 1010, column: 25, scope: !3085, atomGroup: 50, atomRank: 2)
!3239 = !DILocation(line: 1010, column: 14, scope: !3085)
!3240 = !DILocation(line: 1010, column: 23, scope: !3085, atomGroup: 50, atomRank: 1)
!3241 = !DILocation(line: 1011, column: 5, scope: !3085)
!3242 = !DILocation(line: 1012, column: 9, scope: !3091)
!3243 = !DILocation(line: 1012, column: 23, scope: !3091, atomGroup: 53, atomRank: 2)
!3244 = !DILocation(line: 1012, column: 23, scope: !3091, atomGroup: 53, atomRank: 1)
!3245 = !DILocation(line: 1013, column: 65, scope: !3089, atomGroup: 55, atomRank: 2)
!3246 = !DILocation(line: 0, scope: !3089)
!3247 = !DILocation(line: 1013, column: 98, scope: !3089, atomGroup: 56, atomRank: 2)
!3248 = !DILocation(line: 1013, column: 121, scope: !3089, atomGroup: 54, atomRank: 2)
!3249 = !DILocation(line: 1013, column: 25, scope: !3090, atomGroup: 54, atomRank: 2)
!3250 = !DILocation(line: 1013, column: 9, scope: !3090)
!3251 = !DILocation(line: 1013, column: 23, scope: !3090, atomGroup: 54, atomRank: 1)
!3252 = !DILocation(line: 1014, column: 5, scope: !3090)
!3253 = !DILocation(line: 1015, column: 9, scope: !3096)
!3254 = !DILocation(line: 1015, column: 23, scope: !3096, atomGroup: 57, atomRank: 2)
!3255 = !DILocation(line: 1015, column: 23, scope: !3096, atomGroup: 57, atomRank: 1)
!3256 = !DILocation(line: 1016, column: 65, scope: !3094, atomGroup: 59, atomRank: 2)
!3257 = !DILocation(line: 0, scope: !3094)
!3258 = !DILocation(line: 1016, column: 97, scope: !3094, atomGroup: 60, atomRank: 2)
!3259 = !DILocation(line: 1016, column: 120, scope: !3094, atomGroup: 58, atomRank: 2)
!3260 = !DILocation(line: 1016, column: 25, scope: !3095, atomGroup: 58, atomRank: 2)
!3261 = !DILocation(line: 1016, column: 9, scope: !3095)
!3262 = !DILocation(line: 1016, column: 23, scope: !3095, atomGroup: 58, atomRank: 1)
!3263 = !DILocation(line: 1017, column: 5, scope: !3095)
!3264 = !DILocation(line: 1018, column: 9, scope: !3101)
!3265 = !DILocation(line: 1018, column: 23, scope: !3101, atomGroup: 61, atomRank: 2)
!3266 = !DILocation(line: 1018, column: 23, scope: !3101, atomGroup: 61, atomRank: 1)
!3267 = !DILocation(line: 1019, column: 65, scope: !3099, atomGroup: 63, atomRank: 2)
!3268 = !DILocation(line: 0, scope: !3099)
!3269 = !DILocation(line: 1019, column: 97, scope: !3099, atomGroup: 64, atomRank: 2)
!3270 = !DILocation(line: 1019, column: 120, scope: !3099, atomGroup: 62, atomRank: 2)
!3271 = !DILocation(line: 1019, column: 25, scope: !3100, atomGroup: 62, atomRank: 2)
!3272 = !DILocation(line: 1019, column: 9, scope: !3100)
!3273 = !DILocation(line: 1019, column: 23, scope: !3100, atomGroup: 62, atomRank: 1)
!3274 = !DILocation(line: 1020, column: 5, scope: !3100)
!3275 = !DILocation(line: 1021, column: 27, scope: !3105)
!3276 = !DILocation(line: 1021, column: 19, scope: !3105, atomGroup: 511, atomRank: 1)
!3277 = !DILocation(line: 1021, column: 5, scope: !3053, atomGroup: 512, atomRank: 1)
!3278 = !DILocation(line: 1022, column: 48, scope: !3104, atomGroup: 68, atomRank: 2)
!3279 = !DILocation(line: 0, scope: !3104)
!3280 = !DILocation(line: 1025, column: 18, scope: !3281)
!3281 = distinct !DILexicalBlock(scope: !3104, file: !2, line: 1025, column: 13)
!3282 = !DILocation(line: 1025, column: 23, scope: !3281, atomGroup: 69, atomRank: 2)
!3283 = !DILocation(line: 1025, column: 23, scope: !3281, atomGroup: 69, atomRank: 1)
!3284 = !DILocation(line: 1029, column: 14, scope: !3104)
!3285 = !DILocation(line: 1029, column: 14, scope: !3104, atomGroup: 72, atomRank: 3)
!3286 = !DILocation(line: 1029, column: 13, scope: !3104, atomGroup: 72, atomRank: 2)
!3287 = !DILocation(line: 1033, column: 30, scope: !3109)
!3288 = !DILocation(line: 1033, column: 23, scope: !3109, atomGroup: 507, atomRank: 1)
!3289 = !DILocation(line: 1033, column: 9, scope: !3104, atomGroup: 508, atomRank: 1)
!3290 = !DILocation(line: 1058, column: 30, scope: !3118)
!3291 = !DILocation(line: 1058, column: 23, scope: !3118, atomGroup: 509, atomRank: 1)
!3292 = !DILocation(line: 1058, column: 9, scope: !3104, atomGroup: 510, atomRank: 1)
!3293 = !DILocation(line: 1034, column: 24, scope: !3108)
!3294 = !DILocation(line: 1034, column: 21, scope: !3108)
!3295 = !DILocation(line: 1034, column: 33, scope: !3108, atomGroup: 79, atomRank: 2)
!3296 = !DILocation(line: 0, scope: !3108)
!3297 = !DILocation(line: 0, scope: !3114)
!3298 = !DILocation(line: 1037, column: 24, scope: !3114, atomGroup: 80, atomRank: 1)
!3299 = !DILocation(line: 1038, column: 38, scope: !3300, atomGroup: 81, atomRank: 3)
!3300 = distinct !DILexicalBlock(scope: !3114, file: !2, line: 1037, column: 30)
!3301 = !DILocation(line: 1039, column: 13, scope: !3300)
!3302 = !DILocation(line: 0, scope: !3112)
!3303 = !DILocation(line: 1040, column: 103, scope: !3112, atomGroup: 83, atomRank: 2)
!3304 = !DILocation(line: 1042, column: 20, scope: !3108)
!3305 = !DILocation(line: 1042, column: 17, scope: !3108)
!3306 = !DILocation(line: 1042, column: 29, scope: !3108, atomGroup: 87, atomRank: 2)
!3307 = !DILocation(line: 1043, column: 24, scope: !3108, atomGroup: 88, atomRank: 3)
!3308 = !DILocation(line: 1043, column: 13, scope: !3108, atomGroup: 88, atomRank: 1)
!3309 = !DILocation(line: 1045, column: 34, scope: !3310)
!3310 = distinct !DILexicalBlock(scope: !3108, file: !2, line: 1043, column: 29)
!3311 = !DILocation(line: 1045, column: 52, scope: !3310)
!3312 = !DILocation(line: 1045, column: 48, scope: !3310)
!3313 = !DILocation(line: 1045, column: 17, scope: !3310)
!3314 = !DILocation(line: 1046, column: 17, scope: !3310, atomGroup: 89, atomRank: 1)
!3315 = !DILocation(line: 1048, column: 34, scope: !3310)
!3316 = !DILocation(line: 1048, column: 52, scope: !3310)
!3317 = !DILocation(line: 1048, column: 48, scope: !3310)
!3318 = !DILocation(line: 1048, column: 17, scope: !3310)
!3319 = !DILocation(line: 1049, column: 17, scope: !3310, atomGroup: 90, atomRank: 1)
!3320 = !DILocation(line: 1051, column: 33, scope: !3310)
!3321 = !DILocation(line: 1051, column: 51, scope: !3310)
!3322 = !DILocation(line: 1051, column: 47, scope: !3310)
!3323 = !DILocation(line: 1051, column: 17, scope: !3310)
!3324 = !DILocation(line: 1052, column: 17, scope: !3310, atomGroup: 91, atomRank: 1)
!3325 = !DILocation(line: 1054, column: 33, scope: !3310)
!3326 = !DILocation(line: 1054, column: 51, scope: !3310)
!3327 = !DILocation(line: 1054, column: 47, scope: !3310)
!3328 = !DILocation(line: 1054, column: 17, scope: !3310)
!3329 = !DILocation(line: 1055, column: 17, scope: !3310, atomGroup: 92, atomRank: 1)
!3330 = !DILocation(line: 1033, column: 37, scope: !3109, atomGroup: 93, atomRank: 2)
!3331 = !DILocation(line: 1033, column: 25, scope: !3109)
!3332 = !DILocation(line: 1033, column: 23, scope: !3109, atomGroup: 77, atomRank: 1)
!3333 = !DILocation(line: 1033, column: 9, scope: !3104, atomGroup: 78, atomRank: 1)
!3334 = distinct !{!3334, !3335, !3336}
!3335 = !DILocation(line: 1033, column: 9, scope: !3104)
!3336 = !DILocation(line: 1057, column: 9, scope: !3104)
!3337 = !DILocation(line: 1059, column: 24, scope: !3117)
!3338 = !DILocation(line: 1059, column: 21, scope: !3117)
!3339 = !DILocation(line: 1059, column: 34, scope: !3117, atomGroup: 98, atomRank: 2)
!3340 = !DILocation(line: 0, scope: !3117)
!3341 = !DILocation(line: 0, scope: !3122)
!3342 = !DILocation(line: 1061, column: 24, scope: !3122, atomGroup: 99, atomRank: 1)
!3343 = !DILocation(line: 1062, column: 41, scope: !3344, atomGroup: 100, atomRank: 3)
!3344 = distinct !DILexicalBlock(scope: !3122, file: !2, line: 1061, column: 30)
!3345 = !DILocation(line: 1063, column: 13, scope: !3344)
!3346 = !DILocation(line: 0, scope: !3120)
!3347 = !DILocation(line: 1064, column: 106, scope: !3120, atomGroup: 102, atomRank: 2)
!3348 = !DILocation(line: 1066, column: 17, scope: !3129, atomGroup: 106, atomRank: 1)
!3349 = !DILocation(line: 0, scope: !3127)
!3350 = !DILocation(line: 1067, column: 28, scope: !3127, atomGroup: 107, atomRank: 1)
!3351 = !DILocation(line: 1068, column: 45, scope: !3352, atomGroup: 108, atomRank: 3)
!3352 = distinct !DILexicalBlock(scope: !3127, file: !2, line: 1067, column: 34)
!3353 = !DILocation(line: 1069, column: 17, scope: !3352)
!3354 = !DILocation(line: 0, scope: !3125)
!3355 = !DILocation(line: 1070, column: 110, scope: !3125, atomGroup: 110, atomRank: 2)
!3356 = !DILocation(line: 1058, column: 39, scope: !3118, atomGroup: 114, atomRank: 2)
!3357 = !DILocation(line: 1058, column: 25, scope: !3118)
!3358 = !DILocation(line: 1058, column: 23, scope: !3118, atomGroup: 96, atomRank: 1)
!3359 = !DILocation(line: 1058, column: 9, scope: !3104, atomGroup: 97, atomRank: 1)
!3360 = distinct !{!3360, !3361, !3362}
!3361 = !DILocation(line: 1058, column: 9, scope: !3104)
!3362 = !DILocation(line: 1073, column: 9, scope: !3104)
!3363 = !DILocation(line: 1008, column: 10, scope: !3053, atomGroup: 48, atomRank: 1)
!3364 = !DILocation(line: 1021, column: 37, scope: !3105, atomGroup: 116, atomRank: 2)
!3365 = !DILocation(line: 1021, column: 21, scope: !3105)
!3366 = !DILocation(line: 1021, column: 19, scope: !3105, atomGroup: 66, atomRank: 1)
!3367 = !DILocation(line: 1021, column: 5, scope: !3053, atomGroup: 67, atomRank: 1)
!3368 = distinct !{!3368, !3369, !3370}
!3369 = !DILocation(line: 1021, column: 5, scope: !3053)
!3370 = !DILocation(line: 1074, column: 5, scope: !3053)
!3371 = !DILocation(line: 1075, column: 1, scope: !3053, atomGroup: 118, atomRank: 1)
!3372 = !DISubprogram(name: "BtlScene_GetPackEntry", scope: !2, file: !2, line: 38, type: !3373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3373 = !DISubroutineType(types: !3374)
!3374 = !{!1854, !1854, !20}
!3375 = distinct !DISubprogram(name: "EftVolleyGroup_Term", scope: !2, file: !2, line: 906, type: !1384, scopeLine: 906, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3376, keyInstructions: true)
!3376 = !{!3377}
!3377 = !DILocalVariable(name: "task", arg: 1, scope: !3375, file: !2, line: 906, type: !1180)
!3378 = !DILocation(line: 0, scope: !3375)
!3379 = !DILocation(line: 907, column: 27, scope: !3375)
!3380 = !DILocation(line: 907, column: 21, scope: !3375)
!3381 = !DILocation(line: 907, column: 5, scope: !3375)
!3382 = !DILocation(line: 908, column: 1, scope: !3375, atomGroup: 1, atomRank: 1)
!3383 = distinct !DISubprogram(name: "EftEmit_FreeSet", scope: !2, file: !2, line: 1078, type: !3384, scopeLine: 1078, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3386, keyInstructions: true)
!3384 = !DISubroutineType(types: !3385)
!3385 = !{null, !406}
!3386 = !{!3387, !3388, !3392, !3393, !3397, !3398, !3402, !3403, !3407}
!3387 = !DILocalVariable(name: "set", arg: 1, scope: !3383, file: !2, line: 1078, type: !406)
!3388 = !DILocalVariable(name: "__r2l28", scope: !3389, file: !2, line: 1083, type: !253)
!3389 = distinct !DILexicalBlock(scope: !3390, file: !2, line: 1083, column: 10)
!3390 = distinct !DILexicalBlock(scope: !3391, file: !2, line: 1082, column: 28)
!3391 = distinct !DILexicalBlock(scope: !3383, file: !2, line: 1082, column: 9)
!3392 = !DILocalVariable(name: "__r2l29", scope: !3389, file: !2, line: 1083, type: !20)
!3393 = !DILocalVariable(name: "__r2l30", scope: !3394, file: !2, line: 1086, type: !253)
!3394 = distinct !DILexicalBlock(scope: !3395, file: !2, line: 1086, column: 10)
!3395 = distinct !DILexicalBlock(scope: !3396, file: !2, line: 1085, column: 28)
!3396 = distinct !DILexicalBlock(scope: !3383, file: !2, line: 1085, column: 9)
!3397 = !DILocalVariable(name: "__r2l31", scope: !3394, file: !2, line: 1086, type: !20)
!3398 = !DILocalVariable(name: "__r2l32", scope: !3399, file: !2, line: 1089, type: !253)
!3399 = distinct !DILexicalBlock(scope: !3400, file: !2, line: 1089, column: 10)
!3400 = distinct !DILexicalBlock(scope: !3401, file: !2, line: 1088, column: 28)
!3401 = distinct !DILexicalBlock(scope: !3383, file: !2, line: 1088, column: 9)
!3402 = !DILocalVariable(name: "__r2l33", scope: !3399, file: !2, line: 1089, type: !20)
!3403 = !DILocalVariable(name: "__r2l34", scope: !3404, file: !2, line: 1092, type: !253)
!3404 = distinct !DILexicalBlock(scope: !3405, file: !2, line: 1092, column: 10)
!3405 = distinct !DILexicalBlock(scope: !3406, file: !2, line: 1091, column: 28)
!3406 = distinct !DILexicalBlock(scope: !3383, file: !2, line: 1091, column: 9)
!3407 = !DILocalVariable(name: "__r2l35", scope: !3404, file: !2, line: 1092, type: !20)
!3408 = !DILocation(line: 0, scope: !3383)
!3409 = !DILocation(line: 1079, column: 15, scope: !3383, atomGroup: 1, atomRank: 1)
!3410 = !DILocation(line: 1080, column: 10, scope: !3383)
!3411 = !DILocation(line: 1080, column: 18, scope: !3383, atomGroup: 2, atomRank: 1)
!3412 = !DILocation(line: 1081, column: 10, scope: !3383)
!3413 = !DILocation(line: 1081, column: 16, scope: !3383, atomGroup: 3, atomRank: 1)
!3414 = !DILocation(line: 1082, column: 14, scope: !3391)
!3415 = !DILocation(line: 1082, column: 9, scope: !3391)
!3416 = !DILocation(line: 1082, column: 23, scope: !3391, atomGroup: 4, atomRank: 2)
!3417 = !DILocation(line: 1082, column: 23, scope: !3391, atomGroup: 4, atomRank: 1)
!3418 = !DILocation(line: 1083, column: 40, scope: !3389)
!3419 = !DILocation(line: 1083, column: 35, scope: !3389, atomGroup: 5, atomRank: 2)
!3420 = !DILocation(line: 0, scope: !3389)
!3421 = !DILocation(line: 1083, column: 74, scope: !3389, atomGroup: 6, atomRank: 2)
!3422 = !DILocation(line: 1083, column: 119, scope: !3389)
!3423 = !DILocation(line: 1083, column: 97, scope: !3389)
!3424 = !DILocation(line: 1084, column: 5, scope: !3390)
!3425 = !DILocation(line: 1085, column: 9, scope: !3396)
!3426 = !DILocation(line: 1085, column: 23, scope: !3396, atomGroup: 7, atomRank: 2)
!3427 = !DILocation(line: 1085, column: 23, scope: !3396, atomGroup: 7, atomRank: 1)
!3428 = !DILocation(line: 1086, column: 35, scope: !3394)
!3429 = !DILocation(line: 1086, column: 35, scope: !3394, atomGroup: 8, atomRank: 2)
!3430 = !DILocation(line: 0, scope: !3394)
!3431 = !DILocation(line: 1086, column: 74, scope: !3394, atomGroup: 9, atomRank: 2)
!3432 = !DILocation(line: 1086, column: 119, scope: !3394)
!3433 = !DILocation(line: 1086, column: 97, scope: !3394)
!3434 = !DILocation(line: 1087, column: 5, scope: !3395)
!3435 = !DILocation(line: 1088, column: 9, scope: !3401)
!3436 = !DILocation(line: 1088, column: 23, scope: !3401, atomGroup: 10, atomRank: 2)
!3437 = !DILocation(line: 1088, column: 23, scope: !3401, atomGroup: 10, atomRank: 1)
!3438 = !DILocation(line: 1089, column: 35, scope: !3399)
!3439 = !DILocation(line: 1089, column: 35, scope: !3399, atomGroup: 11, atomRank: 2)
!3440 = !DILocation(line: 0, scope: !3399)
!3441 = !DILocation(line: 1089, column: 74, scope: !3399, atomGroup: 12, atomRank: 2)
!3442 = !DILocation(line: 1089, column: 119, scope: !3399)
!3443 = !DILocation(line: 1089, column: 97, scope: !3399)
!3444 = !DILocation(line: 1090, column: 5, scope: !3400)
!3445 = !DILocation(line: 1091, column: 9, scope: !3406)
!3446 = !DILocation(line: 1091, column: 23, scope: !3406, atomGroup: 13, atomRank: 2)
!3447 = !DILocation(line: 1091, column: 23, scope: !3406, atomGroup: 13, atomRank: 1)
!3448 = !DILocation(line: 1092, column: 35, scope: !3404)
!3449 = !DILocation(line: 1092, column: 35, scope: !3404, atomGroup: 14, atomRank: 2)
!3450 = !DILocation(line: 0, scope: !3404)
!3451 = !DILocation(line: 1092, column: 74, scope: !3404, atomGroup: 15, atomRank: 2)
!3452 = !DILocation(line: 1092, column: 119, scope: !3404)
!3453 = !DILocation(line: 1092, column: 97, scope: !3404)
!3454 = !DILocation(line: 1093, column: 5, scope: !3405)
!3455 = !DILocation(line: 1094, column: 1, scope: !3383, atomGroup: 16, atomRank: 1)
!3456 = distinct !DISubprogram(name: "EftVolleyGroup_Update", scope: !2, file: !2, line: 911, type: !1384, scopeLine: 911, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3457, keyInstructions: true)
!3457 = !{!3458}
!3458 = !DILocalVariable(name: "task", arg: 1, scope: !3456, file: !2, line: 911, type: !1180)
!3459 = !DILocation(line: 0, scope: !3456)
!3460 = !DILocation(line: 912, column: 30, scope: !3456)
!3461 = !DILocation(line: 912, column: 24, scope: !3456)
!3462 = !DILocalVariable(name: "set", arg: 1, scope: !3463, file: !2, line: 1097, type: !406)
!3463 = distinct !DISubprogram(name: "EftEmit_BeginFrame", scope: !2, file: !2, line: 1097, type: !3384, scopeLine: 1097, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3464, keyInstructions: true)
!3464 = !{!3462, !3465, !3466}
!3465 = !DILocalVariable(name: "kind", scope: !3463, file: !2, line: 1098, type: !20)
!3466 = !DILocalVariable(name: "i", scope: !3463, file: !2, line: 1099, type: !20)
!3467 = !DILocation(line: 0, scope: !3463, inlinedAt: !3468)
!3468 = distinct !DILocation(line: 912, column: 5, scope: !3456)
!3469 = !DILocation(line: 1102, column: 25, scope: !3470, inlinedAt: !3468)
!3470 = distinct !DILexicalBlock(scope: !3471, file: !2, line: 1102, column: 9)
!3471 = distinct !DILexicalBlock(scope: !3472, file: !2, line: 1101, column: 38)
!3472 = distinct !DILexicalBlock(scope: !3463, file: !2, line: 1101, column: 5)
!3473 = !DILocation(line: 1102, column: 23, scope: !3470, inlinedAt: !3468, atomGroup: 525, atomRank: 1)
!3474 = !DILocation(line: 1102, column: 9, scope: !3471, inlinedAt: !3468, atomGroup: 526, atomRank: 1)
!3475 = !DILocation(line: 1105, column: 21, scope: !3476, inlinedAt: !3468)
!3476 = distinct !DILexicalBlock(scope: !3477, file: !2, line: 1105, column: 21)
!3477 = distinct !DILexicalBlock(scope: !3478, file: !2, line: 1103, column: 27)
!3478 = distinct !DILexicalBlock(scope: !3470, file: !2, line: 1102, column: 48)
!3479 = !DILocation(line: 1105, column: 35, scope: !3476, inlinedAt: !3468, atomGroup: 8, atomRank: 2)
!3480 = !DILocation(line: 1105, column: 35, scope: !3476, inlinedAt: !3468, atomGroup: 8, atomRank: 1)
!3481 = !DILocation(line: 1106, column: 64, scope: !3482, inlinedAt: !3468)
!3482 = distinct !DILexicalBlock(scope: !3476, file: !2, line: 1105, column: 41)
!3483 = !DILocation(line: 1106, column: 21, scope: !3482, inlinedAt: !3468)
!3484 = !DILocation(line: 1106, column: 81, scope: !3482, inlinedAt: !3468, atomGroup: 9, atomRank: 1)
!3485 = !DILocation(line: 1107, column: 17, scope: !3482, inlinedAt: !3468)
!3486 = !DILocation(line: 1102, column: 44, scope: !3470, inlinedAt: !3468, atomGroup: 20, atomRank: 2)
!3487 = !DILocation(line: 1102, column: 23, scope: !3470, inlinedAt: !3468, atomGroup: 5, atomRank: 1)
!3488 = !DILocation(line: 1102, column: 9, scope: !3471, inlinedAt: !3468, atomGroup: 6, atomRank: 1)
!3489 = distinct !{!3489, !3490, !3491}
!3490 = !DILocation(line: 1102, column: 9, scope: !3471, inlinedAt: !3468)
!3491 = !DILocation(line: 1125, column: 9, scope: !3471, inlinedAt: !3468)
!3492 = !DILocation(line: 1102, column: 23, scope: !3470, inlinedAt: !3468, atomGroup: 529, atomRank: 1)
!3493 = !DILocation(line: 1102, column: 9, scope: !3471, inlinedAt: !3468, atomGroup: 530, atomRank: 1)
!3494 = !DILocation(line: 1110, column: 21, scope: !3495, inlinedAt: !3468)
!3495 = distinct !DILexicalBlock(scope: !3477, file: !2, line: 1110, column: 21)
!3496 = !DILocation(line: 1110, column: 35, scope: !3495, inlinedAt: !3468, atomGroup: 536, atomRank: 2)
!3497 = !DILocation(line: 1110, column: 35, scope: !3495, inlinedAt: !3468, atomGroup: 536, atomRank: 1)
!3498 = !DILocation(line: 1111, column: 64, scope: !3499, inlinedAt: !3468)
!3499 = distinct !DILexicalBlock(scope: !3495, file: !2, line: 1110, column: 41)
!3500 = !DILocation(line: 1111, column: 21, scope: !3499, inlinedAt: !3468)
!3501 = !DILocation(line: 1111, column: 81, scope: !3499, inlinedAt: !3468, atomGroup: 537, atomRank: 1)
!3502 = !DILocation(line: 1112, column: 17, scope: !3499, inlinedAt: !3468)
!3503 = !DILocation(line: 1102, column: 44, scope: !3470, inlinedAt: !3468, atomGroup: 540, atomRank: 2)
!3504 = !DILocation(line: 1102, column: 23, scope: !3470, inlinedAt: !3468, atomGroup: 541, atomRank: 1)
!3505 = !DILocation(line: 1102, column: 9, scope: !3471, inlinedAt: !3468, atomGroup: 542, atomRank: 1)
!3506 = distinct !{!3506, !3490, !3491}
!3507 = !DILocation(line: 1102, column: 23, scope: !3470, inlinedAt: !3468, atomGroup: 547, atomRank: 1)
!3508 = !DILocation(line: 1102, column: 9, scope: !3471, inlinedAt: !3468, atomGroup: 548, atomRank: 1)
!3509 = !DILocation(line: 1115, column: 21, scope: !3510, inlinedAt: !3468)
!3510 = distinct !DILexicalBlock(scope: !3477, file: !2, line: 1115, column: 21)
!3511 = !DILocation(line: 1115, column: 35, scope: !3510, inlinedAt: !3468, atomGroup: 552, atomRank: 2)
!3512 = !DILocation(line: 1115, column: 35, scope: !3510, inlinedAt: !3468, atomGroup: 552, atomRank: 1)
!3513 = !DILocation(line: 1116, column: 64, scope: !3514, inlinedAt: !3468)
!3514 = distinct !DILexicalBlock(scope: !3510, file: !2, line: 1115, column: 41)
!3515 = !DILocation(line: 1116, column: 21, scope: !3514, inlinedAt: !3468)
!3516 = !DILocation(line: 1116, column: 79, scope: !3514, inlinedAt: !3468, atomGroup: 553, atomRank: 1)
!3517 = !DILocation(line: 1117, column: 17, scope: !3514, inlinedAt: !3468)
!3518 = !DILocation(line: 1102, column: 44, scope: !3470, inlinedAt: !3468, atomGroup: 558, atomRank: 2)
!3519 = !DILocation(line: 1102, column: 23, scope: !3470, inlinedAt: !3468, atomGroup: 559, atomRank: 1)
!3520 = !DILocation(line: 1102, column: 9, scope: !3471, inlinedAt: !3468, atomGroup: 560, atomRank: 1)
!3521 = distinct !{!3521, !3490, !3491}
!3522 = !DILocation(line: 1102, column: 23, scope: !3470, inlinedAt: !3468, atomGroup: 565, atomRank: 1)
!3523 = !DILocation(line: 1102, column: 9, scope: !3471, inlinedAt: !3468, atomGroup: 566, atomRank: 1)
!3524 = !DILocation(line: 1120, column: 21, scope: !3525, inlinedAt: !3468)
!3525 = distinct !DILexicalBlock(scope: !3477, file: !2, line: 1120, column: 21)
!3526 = !DILocation(line: 1120, column: 35, scope: !3525, inlinedAt: !3468, atomGroup: 568, atomRank: 2)
!3527 = !DILocation(line: 1120, column: 35, scope: !3525, inlinedAt: !3468, atomGroup: 568, atomRank: 1)
!3528 = !DILocation(line: 1121, column: 64, scope: !3529, inlinedAt: !3468)
!3529 = distinct !DILexicalBlock(scope: !3525, file: !2, line: 1120, column: 41)
!3530 = !DILocation(line: 1121, column: 21, scope: !3529, inlinedAt: !3468)
!3531 = !DILocation(line: 1121, column: 79, scope: !3529, inlinedAt: !3468, atomGroup: 569, atomRank: 1)
!3532 = !DILocation(line: 1122, column: 17, scope: !3529, inlinedAt: !3468)
!3533 = !DILocation(line: 1102, column: 44, scope: !3470, inlinedAt: !3468, atomGroup: 576, atomRank: 2)
!3534 = !DILocation(line: 1102, column: 23, scope: !3470, inlinedAt: !3468, atomGroup: 577, atomRank: 1)
!3535 = !DILocation(line: 1102, column: 9, scope: !3471, inlinedAt: !3468, atomGroup: 578, atomRank: 1)
!3536 = distinct !{!3536, !3490, !3491}
!3537 = !DILocation(line: 913, column: 1, scope: !3456, atomGroup: 1, atomRank: 1)
!3538 = !DILocation(line: 0, scope: !3463)
!3539 = !DILocation(line: 1102, column: 25, scope: !3470)
!3540 = !DILocation(line: 1102, column: 23, scope: !3470, atomGroup: 525, atomRank: 1)
!3541 = !DILocation(line: 1102, column: 9, scope: !3471, atomGroup: 526, atomRank: 1)
!3542 = !DILocation(line: 1105, column: 21, scope: !3476)
!3543 = !DILocation(line: 1105, column: 35, scope: !3476, atomGroup: 8, atomRank: 2)
!3544 = !DILocation(line: 1105, column: 35, scope: !3476, atomGroup: 8, atomRank: 1)
!3545 = !DILocation(line: 1106, column: 64, scope: !3482)
!3546 = !DILocation(line: 1106, column: 21, scope: !3482)
!3547 = !DILocation(line: 1106, column: 81, scope: !3482, atomGroup: 9, atomRank: 1)
!3548 = !DILocation(line: 1107, column: 17, scope: !3482)
!3549 = !DILocation(line: 1102, column: 44, scope: !3470, atomGroup: 20, atomRank: 2)
!3550 = !DILocation(line: 1102, column: 23, scope: !3470, atomGroup: 5, atomRank: 1)
!3551 = !DILocation(line: 1102, column: 9, scope: !3471, atomGroup: 6, atomRank: 1)
!3552 = distinct !{!3552, !3553, !3554}
!3553 = !DILocation(line: 1102, column: 9, scope: !3471)
!3554 = !DILocation(line: 1125, column: 9, scope: !3471)
!3555 = !DILocation(line: 1102, column: 23, scope: !3470, atomGroup: 529, atomRank: 1)
!3556 = !DILocation(line: 1102, column: 9, scope: !3471, atomGroup: 530, atomRank: 1)
!3557 = !DILocation(line: 1110, column: 21, scope: !3495)
!3558 = !DILocation(line: 1110, column: 35, scope: !3495, atomGroup: 536, atomRank: 2)
!3559 = !DILocation(line: 1110, column: 35, scope: !3495, atomGroup: 536, atomRank: 1)
!3560 = !DILocation(line: 1111, column: 64, scope: !3499)
!3561 = !DILocation(line: 1111, column: 21, scope: !3499)
!3562 = !DILocation(line: 1111, column: 81, scope: !3499, atomGroup: 537, atomRank: 1)
!3563 = !DILocation(line: 1112, column: 17, scope: !3499)
!3564 = !DILocation(line: 1102, column: 44, scope: !3470, atomGroup: 540, atomRank: 2)
!3565 = !DILocation(line: 1102, column: 23, scope: !3470, atomGroup: 541, atomRank: 1)
!3566 = !DILocation(line: 1102, column: 9, scope: !3471, atomGroup: 542, atomRank: 1)
!3567 = !DILocation(line: 1102, column: 23, scope: !3470, atomGroup: 547, atomRank: 1)
!3568 = !DILocation(line: 1102, column: 9, scope: !3471, atomGroup: 548, atomRank: 1)
!3569 = !DILocation(line: 1115, column: 21, scope: !3510)
!3570 = !DILocation(line: 1115, column: 35, scope: !3510, atomGroup: 552, atomRank: 2)
!3571 = !DILocation(line: 1115, column: 35, scope: !3510, atomGroup: 552, atomRank: 1)
!3572 = !DILocation(line: 1116, column: 64, scope: !3514)
!3573 = !DILocation(line: 1116, column: 21, scope: !3514)
!3574 = !DILocation(line: 1116, column: 79, scope: !3514, atomGroup: 553, atomRank: 1)
!3575 = !DILocation(line: 1117, column: 17, scope: !3514)
!3576 = !DILocation(line: 1102, column: 44, scope: !3470, atomGroup: 558, atomRank: 2)
!3577 = !DILocation(line: 1102, column: 23, scope: !3470, atomGroup: 559, atomRank: 1)
!3578 = !DILocation(line: 1102, column: 9, scope: !3471, atomGroup: 560, atomRank: 1)
!3579 = !DILocation(line: 1102, column: 23, scope: !3470, atomGroup: 565, atomRank: 1)
!3580 = !DILocation(line: 1102, column: 9, scope: !3471, atomGroup: 566, atomRank: 1)
!3581 = !DILocation(line: 1120, column: 21, scope: !3525)
!3582 = !DILocation(line: 1120, column: 35, scope: !3525, atomGroup: 568, atomRank: 2)
!3583 = !DILocation(line: 1120, column: 35, scope: !3525, atomGroup: 568, atomRank: 1)
!3584 = !DILocation(line: 1121, column: 64, scope: !3529)
!3585 = !DILocation(line: 1121, column: 21, scope: !3529)
!3586 = !DILocation(line: 1121, column: 79, scope: !3529, atomGroup: 569, atomRank: 1)
!3587 = !DILocation(line: 1122, column: 17, scope: !3529)
!3588 = !DILocation(line: 1102, column: 44, scope: !3470, atomGroup: 576, atomRank: 2)
!3589 = !DILocation(line: 1102, column: 23, scope: !3470, atomGroup: 577, atomRank: 1)
!3590 = !DILocation(line: 1102, column: 9, scope: !3471, atomGroup: 578, atomRank: 1)
!3591 = !DILocation(line: 1127, column: 1, scope: !3463, atomGroup: 24, atomRank: 1)
!3592 = distinct !DISubprogram(name: "EftVolleyGroup_Reset", scope: !2, file: !2, line: 916, type: !1384, scopeLine: 916, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3593, keyInstructions: true)
!3593 = !{!3594}
!3594 = !DILocalVariable(name: "task", arg: 1, scope: !3592, file: !2, line: 916, type: !1180)
!3595 = !DILocation(line: 0, scope: !3592)
!3596 = !DILocation(line: 917, column: 1, scope: !3592, atomGroup: 1, atomRank: 1)
!3597 = !DILocation(line: 0, scope: !3188)
!3598 = !DILocation(line: 925, column: 5, scope: !3188, atomGroup: 2, atomRank: 1)
!3599 = !DILocation(line: 942, column: 5, scope: !3188, atomGroup: 10, atomRank: 1)
!3600 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !2, file: !2, line: 37, type: !3601, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3601 = !DISubroutineType(types: !3602)
!3602 = !{!1854, !20}
!3603 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !2, file: !2, line: 33, type: !3604, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3604 = !DISubroutineType(types: !3605)
!3605 = !{!20}
!3606 = !DISubprogram(name: "BtlPool_Alloc", scope: !2, file: !2, line: 31, type: !3607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3607 = !DISubroutineType(types: !3608)
!3608 = !{!1090, !20, !20}
!3609 = !DISubprogram(name: "EftTexSet_Load32", scope: !2, file: !2, line: 84, type: !3610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3610 = !DISubroutineType(types: !3611)
!3611 = !{null, !3612, !1854}
!3612 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!3613 = !DISubprogram(name: "EftTexSet_Load16", scope: !2, file: !2, line: 87, type: !3610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3614 = !DISubprogram(name: "EftTexSet_Load8", scope: !2, file: !2, line: 86, type: !3610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3615 = !DISubprogram(name: "EftTexSet_Load4", scope: !2, file: !2, line: 85, type: !3610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3616 = !DISubprogram(name: "BtlPool_Free", scope: !2, file: !2, line: 32, type: !3617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3617 = !DISubroutineType(types: !3618)
!3618 = !{null, !20, !1090}
!3619 = distinct !DISubprogram(name: "EftEmit_GetHead21", scope: !2, file: !2, line: 1130, type: !1721, scopeLine: 1130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3620, keyInstructions: true)
!3620 = !{!3621}
!3621 = !DILocalVariable(name: "set", arg: 1, scope: !3619, file: !2, line: 1130, type: !406)
!3622 = !DILocation(line: 0, scope: !3619)
!3623 = !DILocation(line: 1131, column: 17, scope: !3619)
!3624 = !DILocation(line: 1131, column: 23, scope: !3619)
!3625 = !DILocation(line: 1131, column: 23, scope: !3619, atomGroup: 1, atomRank: 3)
!3626 = !DILocation(line: 1131, column: 12, scope: !3619, atomGroup: 1, atomRank: 2)
!3627 = !DILocation(line: 1131, column: 5, scope: !3619, atomGroup: 1, atomRank: 1)
!3628 = distinct !DISubprogram(name: "EftEmit_GetHead26", scope: !2, file: !2, line: 1135, type: !1721, scopeLine: 1135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3629, keyInstructions: true)
!3629 = !{!3630}
!3630 = !DILocalVariable(name: "set", arg: 1, scope: !3628, file: !2, line: 1135, type: !406)
!3631 = !DILocation(line: 0, scope: !3628)
!3632 = !DILocation(line: 1136, column: 17, scope: !3628)
!3633 = !DILocation(line: 1136, column: 23, scope: !3628)
!3634 = !DILocation(line: 1136, column: 23, scope: !3628, atomGroup: 1, atomRank: 3)
!3635 = !DILocation(line: 1136, column: 12, scope: !3628, atomGroup: 1, atomRank: 2)
!3636 = !DILocation(line: 1136, column: 5, scope: !3628, atomGroup: 1, atomRank: 1)
!3637 = distinct !DISubprogram(name: "EftEmit_GetHead22", scope: !2, file: !2, line: 1145, type: !1721, scopeLine: 1145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3638, keyInstructions: true)
!3638 = !{!3639}
!3639 = !DILocalVariable(name: "set", arg: 1, scope: !3637, file: !2, line: 1145, type: !406)
!3640 = !DILocation(line: 0, scope: !3637)
!3641 = !DILocation(line: 1146, column: 17, scope: !3637)
!3642 = !DILocation(line: 1146, column: 23, scope: !3637)
!3643 = !DILocation(line: 1146, column: 23, scope: !3637, atomGroup: 1, atomRank: 3)
!3644 = !DILocation(line: 1146, column: 12, scope: !3637, atomGroup: 1, atomRank: 2)
!3645 = !DILocation(line: 1146, column: 5, scope: !3637, atomGroup: 1, atomRank: 1)
!3646 = distinct !DISubprogram(name: "EftEmit_GetHead25", scope: !2, file: !2, line: 1150, type: !1721, scopeLine: 1150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3647, keyInstructions: true)
!3647 = !{!3648}
!3648 = !DILocalVariable(name: "set", arg: 1, scope: !3646, file: !2, line: 1150, type: !406)
!3649 = !DILocation(line: 0, scope: !3646)
!3650 = !DILocation(line: 1151, column: 17, scope: !3646)
!3651 = !DILocation(line: 1151, column: 23, scope: !3646)
!3652 = !DILocation(line: 1151, column: 23, scope: !3646, atomGroup: 1, atomRank: 3)
!3653 = !DILocation(line: 1151, column: 12, scope: !3646, atomGroup: 1, atomRank: 2)
!3654 = !DILocation(line: 1151, column: 5, scope: !3646, atomGroup: 1, atomRank: 1)
!3655 = distinct !DISubprogram(name: "EftEmit_GetHead28", scope: !2, file: !2, line: 1155, type: !3656, scopeLine: 1155, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3658, keyInstructions: true)
!3656 = !DISubroutineType(types: !3657)
!3657 = !{!36, !406}
!3658 = !{!3659}
!3659 = !DILocalVariable(name: "set", arg: 1, scope: !3655, file: !2, line: 1155, type: !406)
!3660 = !DILocation(line: 0, scope: !3655)
!3661 = !DILocation(line: 1156, column: 17, scope: !3655)
!3662 = !DILocation(line: 1156, column: 23, scope: !3655)
!3663 = !DILocation(line: 1156, column: 23, scope: !3655, atomGroup: 1, atomRank: 2)
!3664 = !DILocation(line: 1156, column: 5, scope: !3655, atomGroup: 1, atomRank: 1)
!3665 = distinct !DISubprogram(name: "EftEmit_GetPartFlags", scope: !2, file: !2, line: 1170, type: !2205, scopeLine: 1170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3666, keyInstructions: true)
!3666 = !{!3667, !3668, !3669}
!3667 = !DILocalVariable(name: "set", arg: 1, scope: !3665, file: !2, line: 1170, type: !406)
!3668 = !DILocalVariable(name: "type", arg: 2, scope: !3665, file: !2, line: 1170, type: !20)
!3669 = !DILocalVariable(name: "idx", arg: 3, scope: !3665, file: !2, line: 1170, type: !20)
!3670 = !DILocation(line: 0, scope: !3665)
!3671 = !DILocation(line: 1171, column: 17, scope: !3665)
!3672 = !DILocation(line: 1171, column: 23, scope: !3665)
!3673 = !DILocation(line: 1171, column: 40, scope: !3665)
!3674 = !DILocation(line: 1171, column: 12, scope: !3665)
!3675 = !DILocation(line: 1171, column: 57, scope: !3665, atomGroup: 1, atomRank: 3)
!3676 = !DILocation(line: 1171, column: 12, scope: !3665, atomGroup: 1, atomRank: 2)
!3677 = !DILocation(line: 1171, column: 5, scope: !3665, atomGroup: 1, atomRank: 1)
!3678 = distinct !DISubprogram(name: "EftEmit_GetFlags", scope: !2, file: !2, line: 1302, type: !3679, scopeLine: 1302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3681, keyInstructions: true)
!3679 = !DISubroutineType(types: !3680)
!3680 = !{!20, !406, !2270, !20, !20, !20, !20, !20, !20}
!3681 = !{!3682, !3683, !3684, !3685, !3686, !3687, !3688, !3689, !3690, !3691, !3692, !3693, !3694, !3695, !3696, !3697, !3698, !3699, !3704}
!3682 = !DILocalVariable(name: "set", arg: 1, scope: !3678, file: !2, line: 1302, type: !406)
!3683 = !DILocalVariable(name: "st", arg: 2, scope: !3678, file: !2, line: 1302, type: !2270)
!3684 = !DILocalVariable(name: "objId", arg: 3, scope: !3678, file: !2, line: 1302, type: !20)
!3685 = !DILocalVariable(name: "type", arg: 4, scope: !3678, file: !2, line: 1302, type: !20)
!3686 = !DILocalVariable(name: "idx", arg: 5, scope: !3678, file: !2, line: 1302, type: !20)
!3687 = !DILocalVariable(name: "ending", arg: 6, scope: !3678, file: !2, line: 1302, type: !20)
!3688 = !DILocalVariable(name: "kill", arg: 7, scope: !3678, file: !2, line: 1302, type: !20)
!3689 = !DILocalVariable(name: "req", arg: 8, scope: !3678, file: !2, line: 1302, type: !20)
!3690 = !DILocalVariable(name: "g", scope: !3678, file: !2, line: 1303, type: !3073)
!3691 = !DILocalVariable(name: "flags", scope: !3678, file: !2, line: 1304, type: !20)
!3692 = !DILocalVariable(name: "def", scope: !3678, file: !2, line: 1305, type: !171)
!3693 = !DILocalVariable(name: "part", scope: !3678, file: !2, line: 1306, type: !183)
!3694 = !DILocalVariable(name: "n", scope: !3678, file: !2, line: 1307, type: !20)
!3695 = !DILocalVariable(name: "f", scope: !3678, file: !2, line: 1308, type: !20)
!3696 = !DILocalVariable(name: "started", scope: !3678, file: !2, line: 1309, type: !20)
!3697 = !DILocalVariable(name: "pf", scope: !3678, file: !2, line: 1310, type: !20)
!3698 = !DILocalVariable(name: "f2", scope: !3678, file: !2, line: 1311, type: !20)
!3699 = !DILocalVariable(name: "a", scope: !3700, file: !2, line: 1404, type: !20)
!3700 = distinct !DILexicalBlock(scope: !3701, file: !2, line: 1403, column: 24)
!3701 = distinct !DILexicalBlock(scope: !3702, file: !2, line: 1403, column: 13)
!3702 = distinct !DILexicalBlock(scope: !3703, file: !2, line: 1399, column: 17)
!3703 = distinct !DILexicalBlock(scope: !3678, file: !2, line: 1399, column: 9)
!3704 = !DILabel(scope: !3678, name: "end", file: !2, line: 1416, column: 1)
!3705 = !DILocation(line: 0, scope: !3678)
!3706 = !DILocation(line: 1303, column: 44, scope: !3678)
!3707 = !DILocation(line: 1303, column: 39, scope: !3678)
!3708 = !DILocation(line: 1303, column: 39, scope: !3678, atomGroup: 1, atomRank: 3)
!3709 = !DILocation(line: 1303, column: 38, scope: !3678, atomGroup: 1, atomRank: 2)
!3710 = !DILocation(line: 1313, column: 12, scope: !3678)
!3711 = !DILocation(line: 1313, column: 9, scope: !3678)
!3712 = !DILocation(line: 1313, column: 22, scope: !3678, atomGroup: 3, atomRank: 2)
!3713 = !DILocation(line: 1314, column: 14, scope: !3678, atomGroup: 4, atomRank: 2)
!3714 = !DILocation(line: 1315, column: 18, scope: !3678)
!3715 = !DILocation(line: 1315, column: 13, scope: !3678)
!3716 = !DILocation(line: 1315, column: 13, scope: !3678, atomGroup: 5, atomRank: 2)
!3717 = !DILocation(line: 1316, column: 14, scope: !3718, atomGroup: 6, atomRank: 2)
!3718 = distinct !DILexicalBlock(scope: !3678, file: !2, line: 1316, column: 9)
!3719 = !DILocation(line: 1316, column: 14, scope: !3718, atomGroup: 6, atomRank: 1)
!3720 = !DILocation(line: 1374, column: 9, scope: !3678, atomGroup: 45, atomRank: 3)
!3721 = !DILocation(line: 1317, column: 17, scope: !3722)
!3722 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1317, column: 13)
!3723 = distinct !DILexicalBlock(scope: !3718, file: !2, line: 1316, column: 20)
!3724 = !DILocation(line: 1317, column: 17, scope: !3722, atomGroup: 7, atomRank: 2)
!3725 = !DILocation(line: 1317, column: 17, scope: !3722, atomGroup: 7, atomRank: 1)
!3726 = !DILocation(line: 1318, column: 27, scope: !3727)
!3727 = distinct !DILexicalBlock(scope: !3722, file: !2, line: 1317, column: 22)
!3728 = !DILocation(line: 1318, column: 33, scope: !3727, atomGroup: 8, atomRank: 3)
!3729 = !DILocation(line: 1318, column: 33, scope: !3727, atomGroup: 8, atomRank: 2)
!3730 = !DILocation(line: 1319, column: 23, scope: !3731)
!3731 = distinct !DILexicalBlock(scope: !3727, file: !2, line: 1319, column: 17)
!3732 = !DILocation(line: 1319, column: 32, scope: !3731, atomGroup: 9, atomRank: 2)
!3733 = !DILocation(line: 1319, column: 32, scope: !3731, atomGroup: 9, atomRank: 1)
!3734 = !DILocation(line: 1323, column: 17, scope: !3735)
!3735 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1323, column: 13)
!3736 = !DILocation(line: 1323, column: 17, scope: !3735, atomGroup: 11, atomRank: 2)
!3737 = !DILocation(line: 1323, column: 17, scope: !3735, atomGroup: 11, atomRank: 1)
!3738 = !DILocation(line: 1324, column: 23, scope: !3739)
!3739 = distinct !DILexicalBlock(scope: !3740, file: !2, line: 1324, column: 17)
!3740 = distinct !DILexicalBlock(scope: !3735, file: !2, line: 1323, column: 22)
!3741 = !DILocation(line: 1324, column: 29, scope: !3739, atomGroup: 12, atomRank: 2)
!3742 = !DILocation(line: 1324, column: 29, scope: !3739, atomGroup: 12, atomRank: 1)
!3743 = !DILocation(line: 1327, column: 23, scope: !3744)
!3744 = distinct !DILexicalBlock(scope: !3740, file: !2, line: 1327, column: 17)
!3745 = !DILocation(line: 1327, column: 32, scope: !3744, atomGroup: 14, atomRank: 2)
!3746 = !DILocation(line: 1327, column: 32, scope: !3744, atomGroup: 14, atomRank: 1)
!3747 = !DILocation(line: 0, scope: !3723)
!3748 = !DILocation(line: 1331, column: 17, scope: !3749)
!3749 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1331, column: 13)
!3750 = !DILocation(line: 1331, column: 17, scope: !3749, atomGroup: 16, atomRank: 2)
!3751 = !DILocation(line: 1331, column: 17, scope: !3749, atomGroup: 16, atomRank: 1)
!3752 = !DILocation(line: 1332, column: 23, scope: !3753)
!3753 = distinct !DILexicalBlock(scope: !3754, file: !2, line: 1332, column: 17)
!3754 = distinct !DILexicalBlock(scope: !3749, file: !2, line: 1331, column: 25)
!3755 = !DILocation(line: 1332, column: 29, scope: !3753, atomGroup: 17, atomRank: 2)
!3756 = !DILocation(line: 1332, column: 29, scope: !3753, atomGroup: 17, atomRank: 1)
!3757 = !DILocation(line: 1335, column: 23, scope: !3758)
!3758 = distinct !DILexicalBlock(scope: !3754, file: !2, line: 1335, column: 17)
!3759 = !DILocation(line: 1335, column: 32, scope: !3758, atomGroup: 19, atomRank: 2)
!3760 = !DILocation(line: 1335, column: 32, scope: !3758, atomGroup: 19, atomRank: 1)
!3761 = !DILocation(line: 1339, column: 17, scope: !3762)
!3762 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1339, column: 13)
!3763 = !DILocation(line: 1339, column: 17, scope: !3762, atomGroup: 21, atomRank: 2)
!3764 = !DILocation(line: 1339, column: 17, scope: !3762, atomGroup: 21, atomRank: 1)
!3765 = !DILocation(line: 1340, column: 23, scope: !3766)
!3766 = distinct !DILexicalBlock(scope: !3767, file: !2, line: 1340, column: 17)
!3767 = distinct !DILexicalBlock(scope: !3762, file: !2, line: 1339, column: 25)
!3768 = !DILocation(line: 1340, column: 29, scope: !3766, atomGroup: 22, atomRank: 2)
!3769 = !DILocation(line: 1340, column: 29, scope: !3766, atomGroup: 22, atomRank: 1)
!3770 = !DILocation(line: 1343, column: 23, scope: !3771)
!3771 = distinct !DILexicalBlock(scope: !3767, file: !2, line: 1343, column: 17)
!3772 = !DILocation(line: 1343, column: 32, scope: !3771, atomGroup: 24, atomRank: 2)
!3773 = !DILocation(line: 1343, column: 32, scope: !3771, atomGroup: 24, atomRank: 1)
!3774 = !DILocation(line: 1347, column: 17, scope: !3775)
!3775 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1347, column: 13)
!3776 = !DILocation(line: 1347, column: 17, scope: !3775, atomGroup: 26, atomRank: 2)
!3777 = !DILocation(line: 1347, column: 17, scope: !3775, atomGroup: 26, atomRank: 1)
!3778 = !DILocation(line: 1348, column: 23, scope: !3779)
!3779 = distinct !DILexicalBlock(scope: !3780, file: !2, line: 1348, column: 17)
!3780 = distinct !DILexicalBlock(scope: !3775, file: !2, line: 1347, column: 25)
!3781 = !DILocation(line: 1348, column: 29, scope: !3779, atomGroup: 27, atomRank: 2)
!3782 = !DILocation(line: 1348, column: 29, scope: !3779, atomGroup: 27, atomRank: 1)
!3783 = !DILocation(line: 1351, column: 23, scope: !3784)
!3784 = distinct !DILexicalBlock(scope: !3780, file: !2, line: 1351, column: 17)
!3785 = !DILocation(line: 1351, column: 32, scope: !3784, atomGroup: 29, atomRank: 2)
!3786 = !DILocation(line: 1351, column: 32, scope: !3784, atomGroup: 29, atomRank: 1)
!3787 = !DILocation(line: 1355, column: 17, scope: !3788)
!3788 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1355, column: 13)
!3789 = !DILocation(line: 1355, column: 13, scope: !3788)
!3790 = !DILocation(line: 1355, column: 25, scope: !3788, atomGroup: 31, atomRank: 1)
!3791 = !DILocation(line: 1358, column: 26, scope: !3792, atomGroup: 33, atomRank: 2)
!3792 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1358, column: 13)
!3793 = !DILocation(line: 1358, column: 34, scope: !3792, atomGroup: 33, atomRank: 1)
!3794 = !DILocation(line: 1358, column: 42, scope: !3792)
!3795 = !DILocation(line: 1358, column: 47, scope: !3792, atomGroup: 34, atomRank: 2)
!3796 = !DILocation(line: 1358, column: 34, scope: !3792, atomGroup: 34, atomRank: 1)
!3797 = !DILocation(line: 1359, column: 19, scope: !3798, atomGroup: 35, atomRank: 2)
!3798 = distinct !DILexicalBlock(scope: !3792, file: !2, line: 1358, column: 56)
!3799 = !DILocation(line: 1360, column: 25, scope: !3798, atomGroup: 36, atomRank: 3)
!3800 = !DILocation(line: 1360, column: 25, scope: !3798, atomGroup: 36, atomRank: 1)
!3801 = !DILocation(line: 1361, column: 9, scope: !3798)
!3802 = !DILocation(line: 1367, column: 23, scope: !3803, atomGroup: 40, atomRank: 2)
!3803 = distinct !DILexicalBlock(scope: !3804, file: !2, line: 1367, column: 16)
!3804 = distinct !DILexicalBlock(scope: !3678, file: !2, line: 1365, column: 9)
!3805 = !DILocation(line: 1367, column: 23, scope: !3803, atomGroup: 40, atomRank: 1)
!3806 = !DILocation(line: 1368, column: 19, scope: !3807)
!3807 = distinct !DILexicalBlock(scope: !3808, file: !2, line: 1368, column: 13)
!3808 = distinct !DILexicalBlock(scope: !3803, file: !2, line: 1367, column: 29)
!3809 = !DILocation(line: 1368, column: 25, scope: !3807, atomGroup: 41, atomRank: 1)
!3810 = !DILocation(line: 1369, column: 19, scope: !3811, atomGroup: 42, atomRank: 2)
!3811 = distinct !DILexicalBlock(scope: !3807, file: !2, line: 1368, column: 31)
!3812 = !DILocation(line: 1370, column: 9, scope: !3811)
!3813 = !DILocation(line: 1371, column: 19, scope: !3814, atomGroup: 44, atomRank: 2)
!3814 = distinct !DILexicalBlock(scope: !3815, file: !2, line: 1370, column: 38)
!3815 = distinct !DILexicalBlock(scope: !3807, file: !2, line: 1370, column: 20)
!3816 = !DILocation(line: 1372, column: 9, scope: !3814)
!3817 = !DILocation(line: 1374, column: 9, scope: !3678, atomGroup: 45, atomRank: 2)
!3818 = !DILocation(line: 1375, column: 17, scope: !3678, atomGroup: 46, atomRank: 2)
!3819 = !DILocation(line: 1376, column: 9, scope: !3820, atomGroup: 47, atomRank: 2)
!3820 = distinct !DILexicalBlock(scope: !3678, file: !2, line: 1376, column: 9)
!3821 = !DILocation(line: 1376, column: 9, scope: !3820, atomGroup: 47, atomRank: 1)
!3822 = !DILocation(line: 1379, column: 11, scope: !3823)
!3823 = distinct !DILexicalBlock(scope: !3678, file: !2, line: 1379, column: 9)
!3824 = !DILocation(line: 1379, column: 11, scope: !3823, atomGroup: 49, atomRank: 2)
!3825 = !DILocation(line: 1379, column: 11, scope: !3823, atomGroup: 49, atomRank: 1)
!3826 = !DILocation(line: 1382, column: 16, scope: !3678, atomGroup: 51, atomRank: 3)
!3827 = !DILocation(line: 1383, column: 12, scope: !3828)
!3828 = distinct !DILexicalBlock(scope: !3678, file: !2, line: 1383, column: 9)
!3829 = !DILocation(line: 1383, column: 12, scope: !3828, atomGroup: 52, atomRank: 2)
!3830 = !DILocation(line: 1383, column: 12, scope: !3828, atomGroup: 52, atomRank: 1)
!3831 = !DILocation(line: 1384, column: 18, scope: !3832)
!3832 = distinct !DILexicalBlock(scope: !3833, file: !2, line: 1384, column: 13)
!3833 = distinct !DILexicalBlock(scope: !3828, file: !2, line: 1383, column: 17)
!3834 = !DILocation(line: 1384, column: 31, scope: !3832, atomGroup: 53, atomRank: 1)
!3835 = !DILocation(line: 1385, column: 19, scope: !3836, atomGroup: 55, atomRank: 2)
!3836 = distinct !DILexicalBlock(scope: !3832, file: !2, line: 1384, column: 52)
!3837 = !DILocation(line: 1386, column: 19, scope: !3836, atomGroup: 56, atomRank: 2)
!3838 = !DILocation(line: 1387, column: 9, scope: !3836)
!3839 = !DILocation(line: 1388, column: 19, scope: !3840, atomGroup: 57, atomRank: 2)
!3840 = distinct !DILexicalBlock(scope: !3832, file: !2, line: 1387, column: 16)
!3841 = !DILocation(line: 1391, column: 13, scope: !3842, atomGroup: 58, atomRank: 1)
!3842 = distinct !DILexicalBlock(scope: !3843, file: !2, line: 1391, column: 13)
!3843 = distinct !DILexicalBlock(scope: !3828, file: !2, line: 1390, column: 12)
!3844 = !DILocation(line: 1394, column: 19, scope: !3845)
!3845 = distinct !DILexicalBlock(scope: !3843, file: !2, line: 1394, column: 13)
!3846 = !DILocation(line: 1394, column: 25, scope: !3845, atomGroup: 60, atomRank: 2)
!3847 = !DILocation(line: 1394, column: 25, scope: !3845, atomGroup: 60, atomRank: 1)
!3848 = !DILocation(line: 1399, column: 12, scope: !3703, atomGroup: 63, atomRank: 1)
!3849 = !DILocation(line: 1403, column: 13, scope: !3701, atomGroup: 66, atomRank: 1)
!3850 = !DILocation(line: 0, scope: !3700)
!3851 = !DILocation(line: 1406, column: 20, scope: !3852)
!3852 = distinct !DILexicalBlock(scope: !3700, file: !2, line: 1406, column: 17)
!3853 = !DILocation(line: 1406, column: 20, scope: !3852, atomGroup: 68, atomRank: 2)
!3854 = !DILocation(line: 1406, column: 20, scope: !3852, atomGroup: 68, atomRank: 1)
!3855 = !DILocation(line: 1409, column: 19, scope: !3856, atomGroup: 70, atomRank: 2)
!3856 = distinct !DILexicalBlock(scope: !3700, file: !2, line: 1409, column: 17)
!3857 = !DILocation(line: 1409, column: 19, scope: !3856, atomGroup: 70, atomRank: 1)
!3858 = !DILocation(line: 1410, column: 23, scope: !3859, atomGroup: 71, atomRank: 2)
!3859 = distinct !DILexicalBlock(scope: !3856, file: !2, line: 1409, column: 25)
!3860 = !DILocation(line: 1411, column: 13, scope: !3859)
!3861 = !DILocation(line: 1411, column: 27, scope: !3862, atomGroup: 72, atomRank: 1)
!3862 = distinct !DILexicalBlock(scope: !3856, file: !2, line: 1411, column: 24)
!3863 = !DILocation(line: 1416, column: 1, scope: !3678)
!3864 = !DILocation(line: 1417, column: 5, scope: !3678, atomGroup: 75, atomRank: 1)
!3865 = distinct !DISubprogram(name: "EftEmit_GetFlagsFromMask", scope: !2, file: !2, line: 1277, type: !3679, scopeLine: 1278, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3866, keyInstructions: true)
!3866 = !{!3867, !3868, !3869, !3870, !3871, !3872, !3873, !3874, !3875}
!3867 = !DILocalVariable(name: "set", arg: 1, scope: !3865, file: !2, line: 1277, type: !406)
!3868 = !DILocalVariable(name: "st", arg: 2, scope: !3865, file: !2, line: 1277, type: !2270)
!3869 = !DILocalVariable(name: "objId", arg: 3, scope: !3865, file: !2, line: 1277, type: !20)
!3870 = !DILocalVariable(name: "type", arg: 4, scope: !3865, file: !2, line: 1277, type: !20)
!3871 = !DILocalVariable(name: "idx", arg: 5, scope: !3865, file: !2, line: 1277, type: !20)
!3872 = !DILocalVariable(name: "ending", arg: 6, scope: !3865, file: !2, line: 1277, type: !20)
!3873 = !DILocalVariable(name: "kill", arg: 7, scope: !3865, file: !2, line: 1277, type: !20)
!3874 = !DILocalVariable(name: "mask", arg: 8, scope: !3865, file: !2, line: 1278, type: !20)
!3875 = !DILocalVariable(name: "req", scope: !3865, file: !2, line: 1279, type: !20)
!3876 = !DILocation(line: 0, scope: !3865)
!3877 = !DILocation(line: 1279, column: 26, scope: !3865, atomGroup: 1, atomRank: 2)
!3878 = !DILocation(line: 1293, column: 14, scope: !3879, atomGroup: 10, atomRank: 1)
!3879 = distinct !DILexicalBlock(scope: !3865, file: !2, line: 1293, column: 9)
!3880 = !DILocation(line: 1296, column: 12, scope: !3865, atomGroup: 13, atomRank: 2)
!3881 = !DILocation(line: 1296, column: 5, scope: !3865, atomGroup: 13, atomRank: 1)
!3882 = distinct !DISubprogram(name: "EftEmit_TagTask", scope: !2, file: !2, line: 1446, type: !3883, scopeLine: 1446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3885, keyInstructions: true)
!3883 = !DISubroutineType(types: !3884)
!3884 = !{null, !1090, !20, !20}
!3885 = !{!3886, !3887, !3888, !3889}
!3886 = !DILocalVariable(name: "task", arg: 1, scope: !3882, file: !2, line: 1446, type: !1090)
!3887 = !DILocalVariable(name: "chr", arg: 2, scope: !3882, file: !2, line: 1446, type: !20)
!3888 = !DILocalVariable(name: "type", arg: 3, scope: !3882, file: !2, line: 1446, type: !20)
!3889 = !DILocalVariable(name: "flags", scope: !3882, file: !2, line: 1447, type: !20)
!3890 = !DILocation(line: 0, scope: !3882)
!3891 = !DILocation(line: 1449, column: 14, scope: !3892, atomGroup: 1, atomRank: 2)
!3892 = distinct !DILexicalBlock(scope: !3882, file: !2, line: 1449, column: 9)
!3893 = !DILocation(line: 1449, column: 19, scope: !3892)
!3894 = !DILocation(line: 1449, column: 19, scope: !3892, atomGroup: 1, atomRank: 1)
!3895 = !DILocation(line: 1450, column: 23, scope: !3896, atomGroup: 5, atomRank: 2)
!3896 = distinct !DILexicalBlock(scope: !3892, file: !2, line: 1449, column: 46)
!3897 = !DILocation(line: 1450, column: 18, scope: !3896, atomGroup: 5, atomRank: 1)
!3898 = !DILocation(line: 1450, column: 54, scope: !3896)
!3899 = !DILocation(line: 1450, column: 56, scope: !3896, atomGroup: 6, atomRank: 2)
!3900 = !DILocation(line: 1450, column: 38, scope: !3896, atomGroup: 6, atomRank: 1)
!3901 = !DILocation(line: 1450, column: 18, scope: !3896)
!3902 = !DILocation(line: 1450, column: 18, scope: !3896, atomGroup: 4, atomRank: 2)
!3903 = !DILocation(line: 1451, column: 9, scope: !3896)
!3904 = !DILocation(line: 1453, column: 5, scope: !3896)
!3905 = !DILocation(line: 1454, column: 1, scope: !3882, atomGroup: 8, atomRank: 1)
!3906 = distinct !DISubprogram(name: "EftEmit_SpawnType0", scope: !2, file: !2, line: 1501, type: !3907, scopeLine: 1502, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3915, keyInstructions: true)
!3907 = !DISubroutineType(types: !3908)
!3908 = !{null, !406, !3909, !20, !20, !20, !20, !1826, !36, !36, !36}
!3909 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3910, size: 64)
!3910 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSetHandles", file: !16, line: 347, baseType: !3911)
!3911 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSetHandles", file: !16, line: 345, size: 1280, elements: !3912)
!3912 = !{!3913}
!3913 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !3911, file: !16, line: 346, baseType: !3914, size: 1280)
!3914 = !DICompositeType(tag: DW_TAG_array_type, baseType: !120, size: 1280, elements: !249)
!3915 = !{!3916, !3917, !3918, !3919, !3920, !3921, !3922, !3923, !3924, !3925, !3926, !3927, !3928, !3929, !3930, !3934, !3937}
!3916 = !DILocalVariable(name: "set", arg: 1, scope: !3906, file: !2, line: 1501, type: !406)
!3917 = !DILocalVariable(name: "handles", arg: 2, scope: !3906, file: !2, line: 1501, type: !3909)
!3918 = !DILocalVariable(name: "flags", arg: 3, scope: !3906, file: !2, line: 1501, type: !20)
!3919 = !DILocalVariable(name: "type", arg: 4, scope: !3906, file: !2, line: 1501, type: !20)
!3920 = !DILocalVariable(name: "chr", arg: 5, scope: !3906, file: !2, line: 1501, type: !20)
!3921 = !DILocalVariable(name: "idx", arg: 6, scope: !3906, file: !2, line: 1501, type: !20)
!3922 = !DILocalVariable(name: "pos", arg: 7, scope: !3906, file: !2, line: 1501, type: !1826)
!3923 = !DILocalVariable(name: "size", arg: 8, scope: !3906, file: !2, line: 1502, type: !36)
!3924 = !DILocalVariable(name: "scale", arg: 9, scope: !3906, file: !2, line: 1502, type: !36)
!3925 = !DILocalVariable(name: "rate", arg: 10, scope: !3906, file: !2, line: 1502, type: !36)
!3926 = !DILocalVariable(name: "n", scope: !3906, file: !2, line: 1503, type: !20)
!3927 = !DILocalVariable(name: "part", scope: !3906, file: !2, line: 1504, type: !183)
!3928 = !DILocalVariable(name: "kind", scope: !3906, file: !2, line: 1505, type: !20)
!3929 = !DILocalVariable(name: "h", scope: !3906, file: !2, line: 1506, type: !2552)
!3930 = !DILocalVariable(name: "arg", scope: !3931, file: !2, line: 1511, type: !362)
!3931 = distinct !DILexicalBlock(scope: !3932, file: !2, line: 1510, column: 28)
!3932 = distinct !DILexicalBlock(scope: !3933, file: !2, line: 1510, column: 13)
!3933 = distinct !DILexicalBlock(scope: !3906, file: !2, line: 1508, column: 19)
!3934 = !DILocalVariable(name: "arg", scope: !3935, file: !2, line: 1539, type: !362)
!3935 = distinct !DILexicalBlock(scope: !3936, file: !2, line: 1538, column: 28)
!3936 = distinct !DILexicalBlock(scope: !3933, file: !2, line: 1538, column: 13)
!3937 = !DILabel(scope: !3935, name: "tag", file: !2, line: 1559, column: 9)
!3938 = distinct !DIAssignID()
!3939 = !DILocation(line: 0, scope: !3931)
!3940 = distinct !DIAssignID()
!3941 = !DILocation(line: 0, scope: !3935)
!3942 = !DILocation(line: 0, scope: !3906)
!3943 = !DILocation(line: 1503, column: 27, scope: !3906)
!3944 = !DILocation(line: 1503, column: 13, scope: !3906)
!3945 = !DILocation(line: 1503, column: 37, scope: !3906, atomGroup: 1, atomRank: 2)
!3946 = !DILocation(line: 1504, column: 45, scope: !3906)
!3947 = !DILocation(line: 1504, column: 40, scope: !3906)
!3948 = !DILocation(line: 1504, column: 40, scope: !3906, atomGroup: 2, atomRank: 2)
!3949 = !DILocation(line: 1505, column: 22, scope: !3906)
!3950 = !DILocation(line: 1505, column: 22, scope: !3906, atomGroup: 3, atomRank: 3)
!3951 = !DILocation(line: 1508, column: 5, scope: !3906, atomGroup: 4, atomRank: 1)
!3952 = !DILocation(line: 1510, column: 19, scope: !3932)
!3953 = !DILocation(line: 1510, column: 19, scope: !3932, atomGroup: 5, atomRank: 2)
!3954 = !DILocation(line: 1510, column: 19, scope: !3932, atomGroup: 5, atomRank: 1)
!3955 = !DILocation(line: 1511, column: 13, scope: !3931)
!3956 = !DILocation(line: 1511, column: 37, scope: !3931, atomGroup: 6, atomRank: 1)
!3957 = distinct !DIAssignID()
!3958 = !DILocation(line: 1511, column: 37, scope: !3931)
!3959 = distinct !DIAssignID()
!3960 = distinct !DIAssignID()
!3961 = distinct !DIAssignID()
!3962 = !DILocation(line: 1511, column: 35, scope: !3931)
!3963 = !DILocation(line: 1512, column: 37, scope: !3931, atomGroup: 6, atomRank: 1)
!3964 = distinct !DIAssignID()
!3965 = !DILocation(line: 1512, column: 37, scope: !3931)
!3966 = distinct !DIAssignID()
!3967 = distinct !DIAssignID()
!3968 = distinct !DIAssignID()
!3969 = !DILocation(line: 1511, column: 35, scope: !3931, atomGroup: 6, atomRank: 1)
!3970 = distinct !DIAssignID()
!3971 = !DILocation(line: 1514, column: 43, scope: !3931, atomGroup: 6, atomRank: 2)
!3972 = distinct !DIAssignID()
!3973 = distinct !DIAssignID()
!3974 = !DILocation(line: 1516, column: 43, scope: !3931)
!3975 = !DILocation(line: 1516, column: 49, scope: !3931, atomGroup: 6, atomRank: 2)
!3976 = distinct !DIAssignID()
!3977 = !DILocation(line: 1517, column: 43, scope: !3931)
!3978 = !DILocation(line: 1517, column: 49, scope: !3931, atomGroup: 6, atomRank: 2)
!3979 = distinct !DIAssignID()
!3980 = distinct !DIAssignID()
!3981 = !DILocation(line: 1519, column: 43, scope: !3931)
!3982 = !DILocation(line: 1519, column: 43, scope: !3931, atomGroup: 6, atomRank: 3)
!3983 = !DILocation(line: 1519, column: 37, scope: !3931, atomGroup: 6, atomRank: 2)
!3984 = distinct !DIAssignID()
!3985 = distinct !DIAssignID()
!3986 = distinct !DIAssignID()
!3987 = distinct !DIAssignID()
!3988 = !DILocation(line: 1523, column: 48, scope: !3931)
!3989 = !DILocation(line: 1523, column: 48, scope: !3931, atomGroup: 6, atomRank: 4)
!3990 = !DILocation(line: 1523, column: 37, scope: !3931, atomGroup: 6, atomRank: 2)
!3991 = distinct !DIAssignID()
!3992 = !DILocation(line: 1524, column: 48, scope: !3931)
!3993 = !DILocation(line: 1524, column: 48, scope: !3931, atomGroup: 6, atomRank: 4)
!3994 = !DILocation(line: 1524, column: 37, scope: !3931, atomGroup: 6, atomRank: 2)
!3995 = distinct !DIAssignID()
!3996 = distinct !DIAssignID()
!3997 = distinct !DIAssignID()
!3998 = !DILocation(line: 1527, column: 23, scope: !3999)
!3999 = distinct !DILexicalBlock(scope: !3931, file: !2, line: 1527, column: 17)
!4000 = !DILocation(line: 1527, column: 29, scope: !3999, atomGroup: 7, atomRank: 2)
!4001 = !DILocation(line: 1527, column: 29, scope: !3999, atomGroup: 7, atomRank: 1)
!4002 = !DILocation(line: 1528, column: 27, scope: !4003, atomGroup: 8, atomRank: 1)
!4003 = distinct !DILexicalBlock(scope: !3999, file: !2, line: 1527, column: 35)
!4004 = distinct !DIAssignID()
!4005 = !DILocation(line: 1529, column: 13, scope: !4003)
!4006 = !DILocation(line: 1530, column: 13, scope: !3931)
!4007 = !DILocation(line: 1531, column: 19, scope: !3931, atomGroup: 9, atomRank: 3)
!4008 = !DILocation(line: 1531, column: 17, scope: !3931, atomGroup: 9, atomRank: 2)
!4009 = !DILocation(line: 1532, column: 18, scope: !3931, atomGroup: 10, atomRank: 3)
!4010 = !DILocation(line: 1532, column: 18, scope: !3931, atomGroup: 10, atomRank: 2)
!4011 = !DILocation(line: 1532, column: 16, scope: !3931, atomGroup: 10, atomRank: 1)
!4012 = !DILocation(line: 1533, column: 13, scope: !3931)
!4013 = !DILocation(line: 1535, column: 9, scope: !3932)
!4014 = !DILocation(line: 1538, column: 19, scope: !3936)
!4015 = !DILocation(line: 1538, column: 19, scope: !3936, atomGroup: 13, atomRank: 2)
!4016 = !DILocation(line: 1538, column: 19, scope: !3936, atomGroup: 13, atomRank: 1)
!4017 = !DILocation(line: 1539, column: 37, scope: !3935, atomGroup: 14, atomRank: 1)
!4018 = distinct !DIAssignID()
!4019 = !DILocation(line: 1539, column: 37, scope: !3935)
!4020 = distinct !DIAssignID()
!4021 = distinct !DIAssignID()
!4022 = distinct !DIAssignID()
!4023 = !DILocation(line: 1539, column: 35, scope: !3935)
!4024 = !DILocation(line: 1540, column: 37, scope: !3935, atomGroup: 14, atomRank: 1)
!4025 = distinct !DIAssignID()
!4026 = !DILocation(line: 1540, column: 37, scope: !3935)
!4027 = distinct !DIAssignID()
!4028 = distinct !DIAssignID()
!4029 = distinct !DIAssignID()
!4030 = !DILocation(line: 1539, column: 35, scope: !3935, atomGroup: 14, atomRank: 1)
!4031 = distinct !DIAssignID()
!4032 = !DILocation(line: 1542, column: 43, scope: !3935, atomGroup: 14, atomRank: 2)
!4033 = distinct !DIAssignID()
!4034 = distinct !DIAssignID()
!4035 = !DILocation(line: 1544, column: 43, scope: !3935)
!4036 = !DILocation(line: 1544, column: 49, scope: !3935, atomGroup: 14, atomRank: 2)
!4037 = distinct !DIAssignID()
!4038 = !DILocation(line: 1545, column: 43, scope: !3935)
!4039 = !DILocation(line: 1545, column: 49, scope: !3935, atomGroup: 14, atomRank: 2)
!4040 = distinct !DIAssignID()
!4041 = distinct !DIAssignID()
!4042 = !DILocation(line: 1547, column: 43, scope: !3935)
!4043 = !DILocation(line: 1547, column: 43, scope: !3935, atomGroup: 14, atomRank: 3)
!4044 = !DILocation(line: 1547, column: 37, scope: !3935, atomGroup: 14, atomRank: 2)
!4045 = distinct !DIAssignID()
!4046 = distinct !DIAssignID()
!4047 = distinct !DIAssignID()
!4048 = distinct !DIAssignID()
!4049 = !DILocation(line: 1551, column: 48, scope: !3935)
!4050 = !DILocation(line: 1551, column: 48, scope: !3935, atomGroup: 14, atomRank: 4)
!4051 = !DILocation(line: 1551, column: 37, scope: !3935, atomGroup: 14, atomRank: 2)
!4052 = distinct !DIAssignID()
!4053 = !DILocation(line: 1552, column: 48, scope: !3935)
!4054 = !DILocation(line: 1552, column: 48, scope: !3935, atomGroup: 14, atomRank: 4)
!4055 = !DILocation(line: 1552, column: 37, scope: !3935, atomGroup: 14, atomRank: 2)
!4056 = distinct !DIAssignID()
!4057 = distinct !DIAssignID()
!4058 = distinct !DIAssignID()
!4059 = !DILocation(line: 1555, column: 23, scope: !3935)
!4060 = !DILocation(line: 1555, column: 13, scope: !3935)
!4061 = !DILocation(line: 1556, column: 19, scope: !3935, atomGroup: 15, atomRank: 3)
!4062 = !DILocation(line: 1556, column: 17, scope: !3935, atomGroup: 15, atomRank: 2)
!4063 = !DILocation(line: 1557, column: 18, scope: !3935)
!4064 = !DILocation(line: 1557, column: 18, scope: !3935, atomGroup: 16, atomRank: 1)
!4065 = !DILocation(line: 1557, column: 18, scope: !3935, atomGroup: 16, atomRank: 3)
!4066 = !DILocation(line: 1557, column: 18, scope: !3935, atomGroup: 16, atomRank: 2)
!4067 = !DILocation(line: 1557, column: 16, scope: !3935, atomGroup: 16, atomRank: 1)
!4068 = !DILocation(line: 1558, column: 13, scope: !3935)
!4069 = !DILocation(line: 0, scope: !3933)
!4070 = !DILocation(line: 1559, column: 9, scope: !3935)
!4071 = !DILocation(line: 1560, column: 29, scope: !3935)
!4072 = !DILocation(line: 0, scope: !3882, inlinedAt: !4073)
!4073 = distinct !DILocation(line: 1560, column: 13, scope: !3935)
!4074 = !DILocation(line: 1449, column: 14, scope: !3892, inlinedAt: !4073, atomGroup: 1, atomRank: 2)
!4075 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4073)
!4076 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4073, atomGroup: 1, atomRank: 1)
!4077 = !DILocation(line: 1450, column: 23, scope: !3896, inlinedAt: !4073, atomGroup: 5, atomRank: 2)
!4078 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4073, atomGroup: 5, atomRank: 1)
!4079 = !DILocation(line: 1450, column: 54, scope: !3896, inlinedAt: !4073)
!4080 = !DILocation(line: 1450, column: 56, scope: !3896, inlinedAt: !4073, atomGroup: 6, atomRank: 2)
!4081 = !DILocation(line: 1450, column: 38, scope: !3896, inlinedAt: !4073, atomGroup: 6, atomRank: 1)
!4082 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4073)
!4083 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4073, atomGroup: 4, atomRank: 2)
!4084 = !DILocation(line: 1451, column: 9, scope: !3896, inlinedAt: !4073)
!4085 = !DILocation(line: 1453, column: 5, scope: !3896, inlinedAt: !4073)
!4086 = !DILocation(line: 1566, column: 15, scope: !4087)
!4087 = distinct !DILexicalBlock(scope: !3906, file: !2, line: 1566, column: 9)
!4088 = !DILocation(line: 1566, column: 15, scope: !4087, atomGroup: 19, atomRank: 2)
!4089 = !DILocation(line: 1566, column: 15, scope: !4087, atomGroup: 19, atomRank: 1)
!4090 = !DILocation(line: 1567, column: 24, scope: !4091)
!4091 = distinct !DILexicalBlock(scope: !4087, file: !2, line: 1566, column: 34)
!4092 = !DILocation(line: 1567, column: 23, scope: !4091)
!4093 = !DILocation(line: 1567, column: 40, scope: !4091)
!4094 = !DILocation(line: 1567, column: 9, scope: !4091)
!4095 = !DILocation(line: 1568, column: 5, scope: !4091)
!4096 = !DILocation(line: 1569, column: 15, scope: !4097)
!4097 = distinct !DILexicalBlock(scope: !3906, file: !2, line: 1569, column: 9)
!4098 = !DILocation(line: 1569, column: 15, scope: !4097, atomGroup: 20, atomRank: 2)
!4099 = !DILocation(line: 1569, column: 15, scope: !4097, atomGroup: 20, atomRank: 1)
!4100 = !DILocation(line: 1570, column: 22, scope: !4101)
!4101 = distinct !DILexicalBlock(scope: !4097, file: !2, line: 1569, column: 24)
!4102 = !DILocation(line: 1570, column: 21, scope: !4101)
!4103 = !DILocation(line: 1570, column: 9, scope: !4101)
!4104 = !DILocation(line: 1571, column: 25, scope: !4101, atomGroup: 21, atomRank: 1)
!4105 = !DILocation(line: 1572, column: 5, scope: !4101)
!4106 = !DILocation(line: 1573, column: 1, scope: !3906, atomGroup: 22, atomRank: 1)
!4107 = !DISubprogram(name: "EftRay_Create", scope: !2, file: !2, line: 1466, type: !4108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4108 = !DISubroutineType(types: !4109)
!4109 = !{!1090, !4110}
!4110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !362, size: 64)
!4111 = !DISubprogram(name: "EftRay_SetType", scope: !2, file: !2, line: 1480, type: !1862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4112 = !DISubprogram(name: "EftRay_CreateByValue", scope: !2, file: !2, line: 1468, type: !4113, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4113 = !DISubroutineType(types: !4114)
!4114 = !{!1090, !362}
!4115 = !DISubprogram(name: "EftRay_SetPos", scope: !2, file: !2, line: 1474, type: !4116, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4116 = !DISubroutineType(types: !4117)
!4117 = !{null, !1090, !285}
!4118 = !DISubprogram(name: "EftRay_Kill", scope: !2, file: !2, line: 1479, type: !1865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4119 = distinct !DISubprogram(name: "EftEmit_SpawnType2", scope: !2, file: !2, line: 1587, type: !4120, scopeLine: 1588, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4122, keyInstructions: true)
!4120 = !DISubroutineType(types: !4121)
!4121 = !{null, !406, !3909, !20, !20, !20, !20, !1826, !1826, !36, !36, !36}
!4122 = !{!4123, !4124, !4125, !4126, !4127, !4128, !4129, !4130, !4131, !4132, !4133, !4134, !4135, !4136, !4137, !4138, !4143, !4144}
!4123 = !DILocalVariable(name: "set", arg: 1, scope: !4119, file: !2, line: 1587, type: !406)
!4124 = !DILocalVariable(name: "handles", arg: 2, scope: !4119, file: !2, line: 1587, type: !3909)
!4125 = !DILocalVariable(name: "flags", arg: 3, scope: !4119, file: !2, line: 1587, type: !20)
!4126 = !DILocalVariable(name: "type", arg: 4, scope: !4119, file: !2, line: 1587, type: !20)
!4127 = !DILocalVariable(name: "chr", arg: 5, scope: !4119, file: !2, line: 1587, type: !20)
!4128 = !DILocalVariable(name: "idx", arg: 6, scope: !4119, file: !2, line: 1587, type: !20)
!4129 = !DILocalVariable(name: "pos", arg: 7, scope: !4119, file: !2, line: 1587, type: !1826)
!4130 = !DILocalVariable(name: "dir", arg: 8, scope: !4119, file: !2, line: 1588, type: !1826)
!4131 = !DILocalVariable(name: "size", arg: 9, scope: !4119, file: !2, line: 1588, type: !36)
!4132 = !DILocalVariable(name: "scale", arg: 10, scope: !4119, file: !2, line: 1588, type: !36)
!4133 = !DILocalVariable(name: "rate", arg: 11, scope: !4119, file: !2, line: 1588, type: !36)
!4134 = !DILocalVariable(name: "g", scope: !4119, file: !2, line: 1589, type: !3073)
!4135 = !DILocalVariable(name: "n", scope: !4119, file: !2, line: 1590, type: !20)
!4136 = !DILocalVariable(name: "part", scope: !4119, file: !2, line: 1591, type: !183)
!4137 = !DILocalVariable(name: "p", scope: !4119, file: !2, line: 1592, type: !285)
!4138 = !DILocalVariable(name: "res", scope: !4139, file: !2, line: 1598, type: !253)
!4139 = distinct !DILexicalBlock(scope: !4140, file: !2, line: 1597, column: 35)
!4140 = distinct !DILexicalBlock(scope: !4141, file: !2, line: 1597, column: 13)
!4141 = distinct !DILexicalBlock(scope: !4142, file: !2, line: 1596, column: 24)
!4142 = distinct !DILexicalBlock(scope: !4119, file: !2, line: 1596, column: 9)
!4143 = !DILocalVariable(name: "tex", scope: !4139, file: !2, line: 1599, type: !41)
!4144 = !DILocalVariable(name: "arg", scope: !4139, file: !2, line: 1600, type: !4145)
!4145 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitArg2", file: !16, line: 398, baseType: !4146)
!4146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitArg2", file: !16, line: 390, size: 128, elements: !4147)
!4147 = !{!4148, !4149, !4150, !4151, !4152, !4153, !4154}
!4148 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !4146, file: !16, line: 391, baseType: !104, size: 8)
!4149 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4146, file: !16, line: 392, baseType: !104, size: 8, offset: 8)
!4150 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !4146, file: !16, line: 393, baseType: !104, size: 8, offset: 16)
!4151 = !DIDerivedType(tag: DW_TAG_member, name: "unk3", scope: !4146, file: !16, line: 394, baseType: !104, size: 8, offset: 24)
!4152 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !4146, file: !16, line: 395, baseType: !41, size: 32, offset: 32)
!4153 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !4146, file: !16, line: 396, baseType: !253, size: 32, offset: 64)
!4154 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !4146, file: !16, line: 397, baseType: !36, size: 32, offset: 96)
!4155 = distinct !DIAssignID()
!4156 = !DILocation(line: 0, scope: !4119)
!4157 = distinct !DIAssignID()
!4158 = !DILocation(line: 0, scope: !4139)
!4159 = !DILocation(line: 1589, column: 39, scope: !4119, atomGroup: 1, atomRank: 3)
!4160 = !DILocation(line: 1589, column: 38, scope: !4119, atomGroup: 1, atomRank: 2)
!4161 = !DILocation(line: 1590, column: 16, scope: !4119)
!4162 = !DILocation(line: 1590, column: 13, scope: !4119)
!4163 = !DILocation(line: 1590, column: 26, scope: !4119, atomGroup: 2, atomRank: 2)
!4164 = !DILocation(line: 1591, column: 45, scope: !4119)
!4165 = !DILocation(line: 1591, column: 40, scope: !4119)
!4166 = !DILocation(line: 1591, column: 40, scope: !4119, atomGroup: 3, atomRank: 2)
!4167 = !DILocation(line: 1592, column: 5, scope: !4119)
!4168 = !DILocation(line: 1594, column: 39, scope: !4119)
!4169 = !DILocation(line: 1594, column: 45, scope: !4119)
!4170 = !DILocation(line: 1594, column: 5, scope: !4119)
!4171 = !DILocation(line: 1595, column: 7, scope: !4119)
!4172 = !DILocation(line: 1595, column: 9, scope: !4119, atomGroup: 4, atomRank: 1)
!4173 = distinct !DIAssignID()
!4174 = !DILocation(line: 1596, column: 15, scope: !4142)
!4175 = !DILocation(line: 1596, column: 15, scope: !4142, atomGroup: 5, atomRank: 2)
!4176 = !DILocation(line: 1596, column: 15, scope: !4142, atomGroup: 5, atomRank: 1)
!4177 = !DILocation(line: 1597, column: 14, scope: !4140)
!4178 = !DILocation(line: 1597, column: 29, scope: !4140, atomGroup: 6, atomRank: 2)
!4179 = !DILocation(line: 1597, column: 29, scope: !4140, atomGroup: 6, atomRank: 1)
!4180 = !DILocation(line: 1598, column: 39, scope: !4139)
!4181 = !DILocation(line: 1598, column: 59, scope: !4139)
!4182 = !DILocation(line: 1598, column: 56, scope: !4139)
!4183 = !DILocation(line: 1598, column: 76, scope: !4139)
!4184 = !DILocation(line: 1598, column: 70, scope: !4139)
!4185 = !DILocation(line: 1598, column: 68, scope: !4139)
!4186 = !DILocation(line: 1598, column: 81, scope: !4139)
!4187 = !DILocation(line: 1598, column: 53, scope: !4139, atomGroup: 7, atomRank: 2)
!4188 = !DILocation(line: 1599, column: 45, scope: !4139)
!4189 = !DILocation(line: 1599, column: 53, scope: !4139)
!4190 = !DILocation(line: 1599, column: 50, scope: !4139)
!4191 = !DILocation(line: 1599, column: 63, scope: !4139)
!4192 = !DILocation(line: 1599, column: 40, scope: !4139)
!4193 = !DILocation(line: 1599, column: 70, scope: !4139, atomGroup: 8, atomRank: 2)
!4194 = !DILocation(line: 1600, column: 13, scope: !4139)
!4195 = !DILocation(line: 1600, column: 33, scope: !4139, atomGroup: 9, atomRank: 2)
!4196 = !DILocation(line: 1600, column: 31, scope: !4139, atomGroup: 9, atomRank: 1)
!4197 = distinct !DIAssignID()
!4198 = !DILocation(line: 1600, column: 31, scope: !4139)
!4199 = !DILocation(line: 1600, column: 38, scope: !4139, atomGroup: 9, atomRank: 2)
!4200 = distinct !DIAssignID()
!4201 = !DILocation(line: 1600, column: 50, scope: !4139)
!4202 = !DILocation(line: 1600, column: 50, scope: !4139, atomGroup: 9, atomRank: 2)
!4203 = distinct !DIAssignID()
!4204 = distinct !DIAssignID()
!4205 = distinct !DIAssignID()
!4206 = distinct !DIAssignID()
!4207 = distinct !DIAssignID()
!4208 = !DILocation(line: 1602, column: 31, scope: !4139, atomGroup: 10, atomRank: 3)
!4209 = !DILocation(line: 1602, column: 31, scope: !4139, atomGroup: 10, atomRank: 2)
!4210 = !DILocation(line: 1602, column: 29, scope: !4139, atomGroup: 10, atomRank: 1)
!4211 = !DILocation(line: 1603, column: 13, scope: !4139)
!4212 = !DILocation(line: 1604, column: 23, scope: !4213)
!4213 = distinct !DILexicalBlock(scope: !4139, file: !2, line: 1604, column: 17)
!4214 = !DILocation(line: 1604, column: 29, scope: !4213)
!4215 = !DILocation(line: 1604, column: 29, scope: !4213, atomGroup: 11, atomRank: 2)
!4216 = !DILocation(line: 0, scope: !4213)
!4217 = !DILocation(line: 1609, column: 31, scope: !4139)
!4218 = !DILocation(line: 1609, column: 30, scope: !4139)
!4219 = !DILocation(line: 1609, column: 53, scope: !4139)
!4220 = !DILocation(line: 1609, column: 47, scope: !4139)
!4221 = !DILocation(line: 1609, column: 13, scope: !4139)
!4222 = !DILocation(line: 1610, column: 30, scope: !4139)
!4223 = !DILocation(line: 1610, column: 29, scope: !4139)
!4224 = !DILocation(line: 1610, column: 52, scope: !4139)
!4225 = !DILocation(line: 1610, column: 46, scope: !4139)
!4226 = !DILocation(line: 1610, column: 13, scope: !4139)
!4227 = !DILocation(line: 1611, column: 30, scope: !4139)
!4228 = !DILocation(line: 1611, column: 29, scope: !4139)
!4229 = !DILocation(line: 1611, column: 52, scope: !4139)
!4230 = !DILocation(line: 1611, column: 46, scope: !4139)
!4231 = !DILocation(line: 1611, column: 13, scope: !4139)
!4232 = !DILocation(line: 1612, column: 30, scope: !4139)
!4233 = !DILocation(line: 1612, column: 29, scope: !4139)
!4234 = !DILocation(line: 0, scope: !3882, inlinedAt: !4235)
!4235 = distinct !DILocation(line: 1612, column: 13, scope: !4139)
!4236 = !DILocation(line: 1449, column: 14, scope: !3892, inlinedAt: !4235, atomGroup: 1, atomRank: 2)
!4237 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4235)
!4238 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4235, atomGroup: 1, atomRank: 1)
!4239 = !DILocation(line: 1450, column: 23, scope: !3896, inlinedAt: !4235, atomGroup: 5, atomRank: 2)
!4240 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4235, atomGroup: 5, atomRank: 1)
!4241 = !DILocation(line: 1450, column: 54, scope: !3896, inlinedAt: !4235)
!4242 = !DILocation(line: 1450, column: 56, scope: !3896, inlinedAt: !4235, atomGroup: 6, atomRank: 2)
!4243 = !DILocation(line: 1450, column: 38, scope: !3896, inlinedAt: !4235, atomGroup: 6, atomRank: 1)
!4244 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4235)
!4245 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4235, atomGroup: 4, atomRank: 2)
!4246 = !DILocation(line: 1451, column: 9, scope: !3896, inlinedAt: !4235)
!4247 = !DILocation(line: 1453, column: 5, scope: !3896, inlinedAt: !4235)
!4248 = !DILocation(line: 1613, column: 9, scope: !4140)
!4249 = !DILocation(line: 1613, column: 9, scope: !4139)
!4250 = !DILocation(line: 1615, column: 10, scope: !4251)
!4251 = distinct !DILexicalBlock(scope: !4119, file: !2, line: 1615, column: 9)
!4252 = !DILocation(line: 1615, column: 25, scope: !4251, atomGroup: 12, atomRank: 2)
!4253 = !DILocation(line: 1615, column: 25, scope: !4251, atomGroup: 12, atomRank: 1)
!4254 = !DILocation(line: 1616, column: 19, scope: !4255)
!4255 = distinct !DILexicalBlock(scope: !4256, file: !2, line: 1616, column: 13)
!4256 = distinct !DILexicalBlock(scope: !4251, file: !2, line: 1615, column: 31)
!4257 = !DILocation(line: 1616, column: 19, scope: !4255, atomGroup: 13, atomRank: 2)
!4258 = !DILocation(line: 1616, column: 19, scope: !4255, atomGroup: 13, atomRank: 1)
!4259 = !DILocation(line: 1617, column: 28, scope: !4260)
!4260 = distinct !DILexicalBlock(scope: !4255, file: !2, line: 1616, column: 38)
!4261 = !DILocation(line: 1617, column: 13, scope: !4260)
!4262 = !DILocation(line: 1618, column: 9, scope: !4260)
!4263 = !DILocation(line: 1619, column: 19, scope: !4264)
!4264 = distinct !DILexicalBlock(scope: !4256, file: !2, line: 1619, column: 13)
!4265 = !DILocation(line: 1619, column: 19, scope: !4264, atomGroup: 14, atomRank: 2)
!4266 = !DILocation(line: 1619, column: 19, scope: !4264, atomGroup: 14, atomRank: 1)
!4267 = !DILocation(line: 1620, column: 30, scope: !4268)
!4268 = distinct !DILexicalBlock(scope: !4264, file: !2, line: 1619, column: 28)
!4269 = !DILocation(line: 1620, column: 29, scope: !4268)
!4270 = !DILocation(line: 1620, column: 13, scope: !4268)
!4271 = !DILocation(line: 1621, column: 9, scope: !4268)
!4272 = !DILocation(line: 1622, column: 19, scope: !4273)
!4273 = distinct !DILexicalBlock(scope: !4256, file: !2, line: 1622, column: 13)
!4274 = !DILocation(line: 1622, column: 19, scope: !4273, atomGroup: 15, atomRank: 2)
!4275 = !DILocation(line: 1622, column: 19, scope: !4273, atomGroup: 15, atomRank: 1)
!4276 = !DILocation(line: 1623, column: 27, scope: !4277)
!4277 = distinct !DILexicalBlock(scope: !4273, file: !2, line: 1622, column: 28)
!4278 = !DILocation(line: 1623, column: 26, scope: !4277)
!4279 = !DILocation(line: 1623, column: 13, scope: !4277)
!4280 = !DILocation(line: 1624, column: 9, scope: !4277)
!4281 = !DILocation(line: 1624, column: 26, scope: !4282)
!4282 = distinct !DILexicalBlock(scope: !4273, file: !2, line: 1624, column: 20)
!4283 = !DILocation(line: 1624, column: 26, scope: !4282, atomGroup: 16, atomRank: 2)
!4284 = !DILocation(line: 1624, column: 26, scope: !4282, atomGroup: 16, atomRank: 1)
!4285 = !DILocation(line: 1625, column: 27, scope: !4286)
!4286 = distinct !DILexicalBlock(scope: !4282, file: !2, line: 1624, column: 35)
!4287 = !DILocation(line: 1625, column: 26, scope: !4286)
!4288 = !DILocation(line: 1625, column: 13, scope: !4286)
!4289 = !DILocation(line: 1626, column: 9, scope: !4286)
!4290 = !DILocation(line: 1628, column: 1, scope: !4119)
!4291 = !DILocation(line: 1628, column: 1, scope: !4119, atomGroup: 17, atomRank: 1)
!4292 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !2, file: !2, line: 26, type: !4293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4293 = !DISubroutineType(types: !4294)
!4294 = !{null, !1826, !1826, !1826, !36}
!4295 = !DISubprogram(name: "EftRays_Create", scope: !2, file: !2, line: 1577, type: !4296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4296 = !DISubroutineType(types: !4297)
!4297 = !{!1090, !4298}
!4298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4145, size: 64)
!4299 = !DISubprogram(name: "EftRays_SetSize", scope: !2, file: !2, line: 1584, type: !4300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4300 = !DISubroutineType(types: !4301)
!4301 = !{null, !1090, !36}
!4302 = !DISubprogram(name: "EftRays_SetPos", scope: !2, file: !2, line: 1580, type: !4303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4303 = !DISubroutineType(types: !4304)
!4304 = !{null, !1090, !1826}
!4305 = !DISubprogram(name: "EftRays_SetDelay", scope: !2, file: !2, line: 1581, type: !4300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4306 = !DISubprogram(name: "EftRays_SetHold", scope: !2, file: !2, line: 1582, type: !4300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4307 = !DISubprogram(name: "EftRays_SetFade", scope: !2, file: !2, line: 1583, type: !4300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4308 = !DISubprogram(name: "EftRays_Kill", scope: !2, file: !2, line: 1579, type: !1865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4309 = !DISubprogram(name: "EftRays_Stop", scope: !2, file: !2, line: 1578, type: !1865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4310 = distinct !DISubprogram(name: "EftEmit_SpawnType16", scope: !2, file: !2, line: 1649, type: !4120, scopeLine: 1650, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4311, keyInstructions: true)
!4311 = !{!4312, !4313, !4314, !4315, !4316, !4317, !4318, !4319, !4320, !4321, !4322, !4323, !4324, !4325, !4326, !4327, !4332, !4333, !4334, !4335}
!4312 = !DILocalVariable(name: "set", arg: 1, scope: !4310, file: !2, line: 1649, type: !406)
!4313 = !DILocalVariable(name: "handles", arg: 2, scope: !4310, file: !2, line: 1649, type: !3909)
!4314 = !DILocalVariable(name: "flags", arg: 3, scope: !4310, file: !2, line: 1649, type: !20)
!4315 = !DILocalVariable(name: "type", arg: 4, scope: !4310, file: !2, line: 1649, type: !20)
!4316 = !DILocalVariable(name: "chr", arg: 5, scope: !4310, file: !2, line: 1649, type: !20)
!4317 = !DILocalVariable(name: "idx", arg: 6, scope: !4310, file: !2, line: 1649, type: !20)
!4318 = !DILocalVariable(name: "pos", arg: 7, scope: !4310, file: !2, line: 1649, type: !1826)
!4319 = !DILocalVariable(name: "dir", arg: 8, scope: !4310, file: !2, line: 1650, type: !1826)
!4320 = !DILocalVariable(name: "size", arg: 9, scope: !4310, file: !2, line: 1650, type: !36)
!4321 = !DILocalVariable(name: "scale", arg: 10, scope: !4310, file: !2, line: 1650, type: !36)
!4322 = !DILocalVariable(name: "rate", arg: 11, scope: !4310, file: !2, line: 1650, type: !36)
!4323 = !DILocalVariable(name: "g", scope: !4310, file: !2, line: 1651, type: !3073)
!4324 = !DILocalVariable(name: "n", scope: !4310, file: !2, line: 1652, type: !20)
!4325 = !DILocalVariable(name: "part", scope: !4310, file: !2, line: 1653, type: !183)
!4326 = !DILocalVariable(name: "p", scope: !4310, file: !2, line: 1654, type: !285)
!4327 = !DILocalVariable(name: "res", scope: !4328, file: !2, line: 1660, type: !253)
!4328 = distinct !DILexicalBlock(scope: !4329, file: !2, line: 1659, column: 35)
!4329 = distinct !DILexicalBlock(scope: !4330, file: !2, line: 1659, column: 13)
!4330 = distinct !DILexicalBlock(scope: !4331, file: !2, line: 1658, column: 24)
!4331 = distinct !DILexicalBlock(scope: !4310, file: !2, line: 1658, column: 9)
!4332 = !DILocalVariable(name: "ri", scope: !4328, file: !2, line: 1661, type: !20)
!4333 = !DILocalVariable(name: "texA", scope: !4328, file: !2, line: 1662, type: !41)
!4334 = !DILocalVariable(name: "texB", scope: !4328, file: !2, line: 1663, type: !41)
!4335 = !DILocalVariable(name: "arg", scope: !4336, file: !2, line: 1668, type: !388)
!4336 = distinct !DILexicalBlock(scope: !4328, file: !2, line: 1667, column: 13)
!4337 = distinct !DIAssignID()
!4338 = !DILocation(line: 0, scope: !4310)
!4339 = distinct !DIAssignID()
!4340 = !DILocation(line: 0, scope: !4336)
!4341 = !DILocation(line: 1651, column: 44, scope: !4310)
!4342 = !DILocation(line: 1651, column: 39, scope: !4310, atomGroup: 1, atomRank: 3)
!4343 = !DILocation(line: 1651, column: 38, scope: !4310, atomGroup: 1, atomRank: 2)
!4344 = !DILocation(line: 1652, column: 16, scope: !4310)
!4345 = !DILocation(line: 1652, column: 13, scope: !4310)
!4346 = !DILocation(line: 1652, column: 26, scope: !4310, atomGroup: 2, atomRank: 2)
!4347 = !DILocation(line: 1653, column: 45, scope: !4310)
!4348 = !DILocation(line: 1653, column: 40, scope: !4310)
!4349 = !DILocation(line: 1653, column: 40, scope: !4310, atomGroup: 3, atomRank: 2)
!4350 = !DILocation(line: 1654, column: 5, scope: !4310)
!4351 = !DILocation(line: 1656, column: 39, scope: !4310)
!4352 = !DILocation(line: 1656, column: 45, scope: !4310)
!4353 = !DILocation(line: 1656, column: 5, scope: !4310)
!4354 = !DILocation(line: 1657, column: 7, scope: !4310)
!4355 = !DILocation(line: 1657, column: 9, scope: !4310, atomGroup: 4, atomRank: 1)
!4356 = distinct !DIAssignID()
!4357 = !DILocation(line: 1658, column: 15, scope: !4331)
!4358 = !DILocation(line: 1658, column: 15, scope: !4331, atomGroup: 5, atomRank: 2)
!4359 = !DILocation(line: 1658, column: 15, scope: !4331, atomGroup: 5, atomRank: 1)
!4360 = !DILocation(line: 1659, column: 14, scope: !4329)
!4361 = !DILocation(line: 1659, column: 29, scope: !4329, atomGroup: 6, atomRank: 2)
!4362 = !DILocation(line: 1659, column: 29, scope: !4329, atomGroup: 6, atomRank: 1)
!4363 = !DILocation(line: 1660, column: 39, scope: !4328)
!4364 = !DILocation(line: 1660, column: 39, scope: !4328, atomGroup: 7, atomRank: 2)
!4365 = !DILocation(line: 0, scope: !4328)
!4366 = !DILocation(line: 1661, column: 25, scope: !4328)
!4367 = !DILocation(line: 1661, column: 22, scope: !4328)
!4368 = !DILocation(line: 1661, column: 42, scope: !4328)
!4369 = !DILocation(line: 1661, column: 36, scope: !4328)
!4370 = !DILocation(line: 1661, column: 34, scope: !4328, atomGroup: 8, atomRank: 2)
!4371 = !DILocation(line: 1662, column: 61, scope: !4328)
!4372 = !DILocation(line: 1662, column: 58, scope: !4328)
!4373 = !DILocation(line: 1662, column: 56, scope: !4328)
!4374 = !DILocation(line: 1662, column: 71, scope: !4328)
!4375 = !DILocation(line: 1662, column: 41, scope: !4328)
!4376 = !DILocation(line: 1662, column: 78, scope: !4328, atomGroup: 9, atomRank: 2)
!4377 = !DILocation(line: 1665, column: 23, scope: !4328)
!4378 = !DILocation(line: 1665, column: 17, scope: !4328, atomGroup: 10, atomRank: 2)
!4379 = !DILocation(line: 1666, column: 57, scope: !4328)
!4380 = !DILocation(line: 1666, column: 57, scope: !4328, atomGroup: 11, atomRank: 2)
!4381 = !DILocation(line: 1668, column: 17, scope: !4336)
!4382 = !DILocation(line: 1668, column: 37, scope: !4336, atomGroup: 12, atomRank: 1)
!4383 = distinct !DIAssignID()
!4384 = !DILocation(line: 1668, column: 37, scope: !4336)
!4385 = distinct !DIAssignID()
!4386 = distinct !DIAssignID()
!4387 = distinct !DIAssignID()
!4388 = !DILocation(line: 1668, column: 35, scope: !4336)
!4389 = !DILocation(line: 1668, column: 73, scope: !4336, atomGroup: 12, atomRank: 1)
!4390 = distinct !DIAssignID()
!4391 = !DILocation(line: 1668, column: 73, scope: !4336)
!4392 = distinct !DIAssignID()
!4393 = distinct !DIAssignID()
!4394 = distinct !DIAssignID()
!4395 = !DILocation(line: 1668, column: 35, scope: !4336, atomGroup: 12, atomRank: 1)
!4396 = distinct !DIAssignID()
!4397 = !DILocation(line: 1668, column: 120, scope: !4336)
!4398 = !DILocation(line: 1668, column: 120, scope: !4336, atomGroup: 12, atomRank: 3)
!4399 = !DILocation(line: 1668, column: 114, scope: !4336, atomGroup: 12, atomRank: 2)
!4400 = distinct !DIAssignID()
!4401 = distinct !DIAssignID()
!4402 = distinct !DIAssignID()
!4403 = distinct !DIAssignID()
!4404 = distinct !DIAssignID()
!4405 = distinct !DIAssignID()
!4406 = distinct !DIAssignID()
!4407 = !DILocation(line: 1670, column: 27, scope: !4408)
!4408 = distinct !DILexicalBlock(scope: !4336, file: !2, line: 1670, column: 21)
!4409 = !DILocation(line: 1670, column: 33, scope: !4408)
!4410 = !DILocation(line: 1670, column: 33, scope: !4408, atomGroup: 13, atomRank: 2)
!4411 = !DILocation(line: 0, scope: !4408)
!4412 = !DILocation(line: 1675, column: 17, scope: !4336)
!4413 = !DILocation(line: 1676, column: 35, scope: !4336, atomGroup: 14, atomRank: 3)
!4414 = !DILocation(line: 1676, column: 35, scope: !4336, atomGroup: 14, atomRank: 2)
!4415 = !DILocation(line: 1676, column: 33, scope: !4336, atomGroup: 14, atomRank: 1)
!4416 = !DILocation(line: 1677, column: 57, scope: !4336)
!4417 = !DILocation(line: 1677, column: 51, scope: !4336)
!4418 = !DILocation(line: 1677, column: 17, scope: !4336)
!4419 = !DILocation(line: 1678, column: 38, scope: !4336)
!4420 = !DILocation(line: 1678, column: 37, scope: !4336)
!4421 = !DILocation(line: 1678, column: 60, scope: !4336)
!4422 = !DILocation(line: 1678, column: 54, scope: !4336)
!4423 = !DILocation(line: 1678, column: 17, scope: !4336)
!4424 = !DILocation(line: 1679, column: 27, scope: !4425)
!4425 = distinct !DILexicalBlock(scope: !4336, file: !2, line: 1679, column: 21)
!4426 = !DILocation(line: 1679, column: 33, scope: !4425)
!4427 = !DILocation(line: 1679, column: 33, scope: !4425, atomGroup: 15, atomRank: 2)
!4428 = !DILocation(line: 1679, column: 33, scope: !4425, atomGroup: 15, atomRank: 1)
!4429 = !DILocation(line: 1680, column: 39, scope: !4430)
!4430 = distinct !DILexicalBlock(scope: !4425, file: !2, line: 1679, column: 41)
!4431 = !DILocation(line: 1680, column: 38, scope: !4430)
!4432 = !DILocation(line: 1680, column: 21, scope: !4430)
!4433 = !DILocation(line: 1681, column: 17, scope: !4430)
!4434 = !DILocation(line: 1682, column: 34, scope: !4336)
!4435 = !DILocation(line: 1682, column: 33, scope: !4336)
!4436 = !DILocation(line: 1682, column: 17, scope: !4336)
!4437 = !DILocation(line: 1683, column: 34, scope: !4336)
!4438 = !DILocation(line: 1683, column: 33, scope: !4336)
!4439 = !DILocation(line: 0, scope: !3882, inlinedAt: !4440)
!4440 = distinct !DILocation(line: 1683, column: 17, scope: !4336)
!4441 = !DILocation(line: 1449, column: 14, scope: !3892, inlinedAt: !4440, atomGroup: 1, atomRank: 2)
!4442 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4440)
!4443 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4440, atomGroup: 1, atomRank: 1)
!4444 = !DILocation(line: 1450, column: 23, scope: !3896, inlinedAt: !4440, atomGroup: 5, atomRank: 2)
!4445 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4440, atomGroup: 5, atomRank: 1)
!4446 = !DILocation(line: 1450, column: 54, scope: !3896, inlinedAt: !4440)
!4447 = !DILocation(line: 1450, column: 56, scope: !3896, inlinedAt: !4440, atomGroup: 6, atomRank: 2)
!4448 = !DILocation(line: 1450, column: 38, scope: !3896, inlinedAt: !4440, atomGroup: 6, atomRank: 1)
!4449 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4440)
!4450 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4440, atomGroup: 4, atomRank: 2)
!4451 = !DILocation(line: 1451, column: 9, scope: !3896, inlinedAt: !4440)
!4452 = !DILocation(line: 1453, column: 5, scope: !3896, inlinedAt: !4440)
!4453 = !DILocation(line: 1684, column: 13, scope: !4328)
!4454 = !DILocation(line: 1685, column: 9, scope: !4328)
!4455 = !DILocation(line: 1687, column: 10, scope: !4456)
!4456 = distinct !DILexicalBlock(scope: !4310, file: !2, line: 1687, column: 9)
!4457 = !DILocation(line: 1687, column: 25, scope: !4456, atomGroup: 16, atomRank: 2)
!4458 = !DILocation(line: 1687, column: 25, scope: !4456, atomGroup: 16, atomRank: 1)
!4459 = !DILocation(line: 1688, column: 19, scope: !4460)
!4460 = distinct !DILexicalBlock(scope: !4461, file: !2, line: 1688, column: 13)
!4461 = distinct !DILexicalBlock(scope: !4456, file: !2, line: 1687, column: 31)
!4462 = !DILocation(line: 1688, column: 19, scope: !4460, atomGroup: 17, atomRank: 2)
!4463 = !DILocation(line: 1688, column: 19, scope: !4460, atomGroup: 17, atomRank: 1)
!4464 = !DILocation(line: 1689, column: 28, scope: !4465)
!4465 = distinct !DILexicalBlock(scope: !4460, file: !2, line: 1688, column: 28)
!4466 = !DILocation(line: 1689, column: 13, scope: !4465)
!4467 = !DILocation(line: 1690, column: 9, scope: !4465)
!4468 = !DILocation(line: 1691, column: 19, scope: !4469)
!4469 = distinct !DILexicalBlock(scope: !4461, file: !2, line: 1691, column: 13)
!4470 = !DILocation(line: 1691, column: 19, scope: !4469, atomGroup: 18, atomRank: 2)
!4471 = !DILocation(line: 1691, column: 19, scope: !4469, atomGroup: 18, atomRank: 1)
!4472 = !DILocation(line: 1692, column: 30, scope: !4473)
!4473 = distinct !DILexicalBlock(scope: !4469, file: !2, line: 1691, column: 28)
!4474 = !DILocation(line: 1692, column: 29, scope: !4473)
!4475 = !DILocation(line: 1692, column: 13, scope: !4473)
!4476 = !DILocation(line: 1693, column: 9, scope: !4473)
!4477 = !DILocation(line: 1694, column: 19, scope: !4478)
!4478 = distinct !DILexicalBlock(scope: !4461, file: !2, line: 1694, column: 13)
!4479 = !DILocation(line: 1694, column: 19, scope: !4478, atomGroup: 19, atomRank: 2)
!4480 = !DILocation(line: 1694, column: 19, scope: !4478, atomGroup: 19, atomRank: 1)
!4481 = !DILocation(line: 1695, column: 29, scope: !4482)
!4482 = distinct !DILexicalBlock(scope: !4478, file: !2, line: 1694, column: 28)
!4483 = !DILocation(line: 1695, column: 28, scope: !4482)
!4484 = !DILocation(line: 1695, column: 13, scope: !4482)
!4485 = !DILocation(line: 1696, column: 9, scope: !4482)
!4486 = !DILocation(line: 1697, column: 19, scope: !4487)
!4487 = distinct !DILexicalBlock(scope: !4461, file: !2, line: 1697, column: 13)
!4488 = !DILocation(line: 1697, column: 19, scope: !4487, atomGroup: 20, atomRank: 2)
!4489 = !DILocation(line: 1697, column: 19, scope: !4487, atomGroup: 20, atomRank: 1)
!4490 = !DILocation(line: 1698, column: 27, scope: !4491)
!4491 = distinct !DILexicalBlock(scope: !4487, file: !2, line: 1697, column: 28)
!4492 = !DILocation(line: 1698, column: 26, scope: !4491)
!4493 = !DILocation(line: 1698, column: 13, scope: !4491)
!4494 = !DILocation(line: 1699, column: 29, scope: !4491, atomGroup: 21, atomRank: 1)
!4495 = !DILocation(line: 1700, column: 9, scope: !4491)
!4496 = !DILocation(line: 1700, column: 26, scope: !4497)
!4497 = distinct !DILexicalBlock(scope: !4487, file: !2, line: 1700, column: 20)
!4498 = !DILocation(line: 1700, column: 26, scope: !4497, atomGroup: 22, atomRank: 2)
!4499 = !DILocation(line: 1700, column: 26, scope: !4497, atomGroup: 22, atomRank: 1)
!4500 = !DILocation(line: 1701, column: 23, scope: !4501)
!4501 = distinct !DILexicalBlock(scope: !4502, file: !2, line: 1701, column: 17)
!4502 = distinct !DILexicalBlock(scope: !4497, file: !2, line: 1700, column: 35)
!4503 = !DILocation(line: 1701, column: 23, scope: !4501, atomGroup: 23, atomRank: 2)
!4504 = !DILocation(line: 1704, column: 27, scope: !4502)
!4505 = !DILocation(line: 1701, column: 23, scope: !4501, atomGroup: 23, atomRank: 1)
!4506 = !DILocation(line: 1702, column: 37, scope: !4507)
!4507 = distinct !DILexicalBlock(scope: !4501, file: !2, line: 1701, column: 32)
!4508 = !DILocation(line: 1702, column: 17, scope: !4507)
!4509 = !DILocation(line: 1703, column: 13, scope: !4507)
!4510 = !DILocation(line: 1704, column: 26, scope: !4502)
!4511 = !DILocation(line: 1704, column: 13, scope: !4502)
!4512 = !DILocation(line: 1705, column: 9, scope: !4502)
!4513 = !DILocation(line: 1707, column: 1, scope: !4310)
!4514 = !DILocation(line: 1707, column: 1, scope: !4310, atomGroup: 24, atomRank: 1)
!4515 = !DISubprogram(name: "EftBill_Create", scope: !2, file: !2, line: 1630, type: !4516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4516 = !DISubroutineType(types: !4517)
!4517 = !{!1090, !4518}
!4518 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !388, size: 64)
!4519 = !DISubprogram(name: "EftBill_SetDelay", scope: !2, file: !2, line: 1636, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4520 = !DISubroutineType(types: !4521)
!4521 = !{!20, !1090, !36}
!4522 = !DISubprogram(name: "EftBill_SetEndDelay", scope: !2, file: !2, line: 1637, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4523 = !DISubprogram(name: "EftBill_SetFront", scope: !2, file: !2, line: 1638, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4524 = !DISubprogram(name: "EftBill_SetType", scope: !2, file: !2, line: 1639, type: !4525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4525 = !DISubroutineType(types: !4526)
!4526 = !{!20, !1090, !20}
!4527 = !DISubprogram(name: "EftBill_SetPos", scope: !2, file: !2, line: 1633, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4528 = !DISubroutineType(types: !4529)
!4529 = !{!20, !1090, !1826}
!4530 = !DISubprogram(name: "EftBill_SetSize", scope: !2, file: !2, line: 1635, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4531 = !DISubprogram(name: "EftBill_SetDir", scope: !2, file: !2, line: 1634, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4532 = !DISubprogram(name: "EftBill_Kill", scope: !2, file: !2, line: 1632, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4533 = !DISubprogram(name: "EftBill_Stop", scope: !2, file: !2, line: 1631, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4534 = distinct !DISubprogram(name: "EftEmit_SpawnType17", scope: !2, file: !2, line: 1723, type: !4535, scopeLine: 1724, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4537, keyInstructions: true)
!4535 = !DISubroutineType(types: !4536)
!4536 = !{null, !406, !3909, !20, !20, !20, !20, !20, !1826, !1826, !1826, !36, !36, !36}
!4537 = !{!4538, !4539, !4540, !4541, !4542, !4543, !4544, !4545, !4546, !4547, !4548, !4549, !4550, !4551, !4552, !4553, !4554, !4555, !4556, !4557, !4560, !4561, !4562, !4576}
!4538 = !DILocalVariable(name: "set", arg: 1, scope: !4534, file: !2, line: 1723, type: !406)
!4539 = !DILocalVariable(name: "handles", arg: 2, scope: !4534, file: !2, line: 1723, type: !3909)
!4540 = !DILocalVariable(name: "flags", arg: 3, scope: !4534, file: !2, line: 1723, type: !20)
!4541 = !DILocalVariable(name: "type", arg: 4, scope: !4534, file: !2, line: 1723, type: !20)
!4542 = !DILocalVariable(name: "chr", arg: 5, scope: !4534, file: !2, line: 1723, type: !20)
!4543 = !DILocalVariable(name: "arg5", arg: 6, scope: !4534, file: !2, line: 1723, type: !20)
!4544 = !DILocalVariable(name: "idx", arg: 7, scope: !4534, file: !2, line: 1723, type: !20)
!4545 = !DILocalVariable(name: "pos", arg: 8, scope: !4534, file: !2, line: 1724, type: !1826)
!4546 = !DILocalVariable(name: "pos2", arg: 9, scope: !4534, file: !2, line: 1724, type: !1826)
!4547 = !DILocalVariable(name: "dir", arg: 10, scope: !4534, file: !2, line: 1724, type: !1826)
!4548 = !DILocalVariable(name: "size", arg: 11, scope: !4534, file: !2, line: 1724, type: !36)
!4549 = !DILocalVariable(name: "scale", arg: 12, scope: !4534, file: !2, line: 1724, type: !36)
!4550 = !DILocalVariable(name: "rate", arg: 13, scope: !4534, file: !2, line: 1724, type: !36)
!4551 = !DILocalVariable(name: "g", scope: !4534, file: !2, line: 1725, type: !3073)
!4552 = !DILocalVariable(name: "create", scope: !4534, file: !2, line: 1726, type: !20)
!4553 = !DILocalVariable(name: "n", scope: !4534, file: !2, line: 1727, type: !20)
!4554 = !DILocalVariable(name: "part", scope: !4534, file: !2, line: 1728, type: !183)
!4555 = !DILocalVariable(name: "p", scope: !4534, file: !2, line: 1729, type: !285)
!4556 = !DILocalVariable(name: "p2", scope: !4534, file: !2, line: 1730, type: !285)
!4557 = !DILocalVariable(name: "res", scope: !4558, file: !2, line: 1746, type: !253)
!4558 = distinct !DILexicalBlock(scope: !4559, file: !2, line: 1745, column: 17)
!4559 = distinct !DILexicalBlock(scope: !4534, file: !2, line: 1745, column: 9)
!4560 = !DILocalVariable(name: "texA", scope: !4558, file: !2, line: 1747, type: !41)
!4561 = !DILocalVariable(name: "texB", scope: !4558, file: !2, line: 1748, type: !41)
!4562 = !DILocalVariable(name: "arg", scope: !4558, file: !2, line: 1749, type: !4563)
!4563 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitArg17", file: !16, line: 425, baseType: !4564)
!4564 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitArg17", file: !16, line: 414, size: 512, elements: !4565)
!4565 = !{!4566, !4567, !4568, !4569, !4570, !4571, !4572, !4573, !4574, !4575}
!4566 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !4564, file: !16, line: 415, baseType: !366, size: 128, align: 128)
!4567 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !4564, file: !16, line: 416, baseType: !366, size: 128, align: 128, offset: 128)
!4568 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4564, file: !16, line: 417, baseType: !20, size: 32, offset: 256)
!4569 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !4564, file: !16, line: 418, baseType: !20, size: 32, offset: 288)
!4570 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !4564, file: !16, line: 419, baseType: !20, size: 32, offset: 320)
!4571 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !4564, file: !16, line: 420, baseType: !36, size: 32, offset: 352)
!4572 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !4564, file: !16, line: 421, baseType: !36, size: 32, offset: 384)
!4573 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !4564, file: !16, line: 422, baseType: !253, size: 32, offset: 416)
!4574 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !4564, file: !16, line: 423, baseType: !41, size: 32, offset: 448)
!4575 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !4564, file: !16, line: 424, baseType: !41, size: 32, offset: 480)
!4576 = !DILocalVariable(name: "warp", scope: !4577, file: !2, line: 1768, type: !20)
!4577 = distinct !DILexicalBlock(scope: !4578, file: !2, line: 1767, column: 31)
!4578 = distinct !DILexicalBlock(scope: !4534, file: !2, line: 1767, column: 9)
!4579 = distinct !DIAssignID()
!4580 = !DILocation(line: 0, scope: !4534)
!4581 = distinct !DIAssignID()
!4582 = distinct !DIAssignID()
!4583 = !DILocation(line: 0, scope: !4558)
!4584 = !DILocation(line: 1725, column: 44, scope: !4534)
!4585 = !DILocation(line: 1725, column: 39, scope: !4534, atomGroup: 1, atomRank: 3)
!4586 = !DILocation(line: 1725, column: 38, scope: !4534, atomGroup: 1, atomRank: 2)
!4587 = !DILocation(line: 1727, column: 16, scope: !4534)
!4588 = !DILocation(line: 1727, column: 13, scope: !4534)
!4589 = !DILocation(line: 1727, column: 26, scope: !4534, atomGroup: 3, atomRank: 2)
!4590 = !DILocation(line: 1728, column: 45, scope: !4534)
!4591 = !DILocation(line: 1728, column: 40, scope: !4534)
!4592 = !DILocation(line: 1728, column: 40, scope: !4534, atomGroup: 4, atomRank: 2)
!4593 = !DILocation(line: 1729, column: 5, scope: !4534)
!4594 = !DILocation(line: 1730, column: 5, scope: !4534)
!4595 = !DILocation(line: 1732, column: 39, scope: !4534)
!4596 = !DILocation(line: 1732, column: 45, scope: !4534)
!4597 = !DILocation(line: 1732, column: 5, scope: !4534)
!4598 = !DILocation(line: 1733, column: 7, scope: !4534)
!4599 = !DILocation(line: 1733, column: 9, scope: !4534, atomGroup: 5, atomRank: 1)
!4600 = distinct !DIAssignID()
!4601 = !DILocation(line: 1734, column: 41, scope: !4534)
!4602 = !DILocation(line: 1734, column: 47, scope: !4534)
!4603 = !DILocation(line: 1734, column: 5, scope: !4534)
!4604 = !DILocation(line: 1735, column: 8, scope: !4534)
!4605 = !DILocation(line: 1735, column: 10, scope: !4534, atomGroup: 6, atomRank: 1)
!4606 = distinct !DIAssignID()
!4607 = !DILocation(line: 1736, column: 16, scope: !4608)
!4608 = distinct !DILexicalBlock(scope: !4534, file: !2, line: 1736, column: 9)
!4609 = !DILocation(line: 1736, column: 16, scope: !4608, atomGroup: 7, atomRank: 2)
!4610 = !DILocation(line: 1736, column: 25, scope: !4608, atomGroup: 7, atomRank: 1)
!4611 = !DILocation(line: 1736, column: 29, scope: !4608)
!4612 = !DILocation(line: 1736, column: 44, scope: !4608, atomGroup: 8, atomRank: 2)
!4613 = !DILocation(line: 1736, column: 25, scope: !4608, atomGroup: 8, atomRank: 1)
!4614 = !DILocation(line: 1738, column: 22, scope: !4615)
!4615 = distinct !DILexicalBlock(scope: !4608, file: !2, line: 1738, column: 16)
!4616 = !DILocation(line: 1738, column: 22, scope: !4615, atomGroup: 10, atomRank: 2)
!4617 = !DILocation(line: 1738, column: 22, scope: !4615, atomGroup: 10, atomRank: 1)
!4618 = !DILocation(line: 1739, column: 14, scope: !4619)
!4619 = distinct !DILexicalBlock(scope: !4620, file: !2, line: 1739, column: 13)
!4620 = distinct !DILexicalBlock(scope: !4615, file: !2, line: 1738, column: 31)
!4621 = !DILocation(line: 1739, column: 29, scope: !4619, atomGroup: 11, atomRank: 2)
!4622 = !DILocation(line: 1739, column: 29, scope: !4619, atomGroup: 11, atomRank: 1)
!4623 = !DILocation(line: 1740, column: 28, scope: !4624)
!4624 = distinct !DILexicalBlock(scope: !4619, file: !2, line: 1739, column: 35)
!4625 = !DILocation(line: 1740, column: 13, scope: !4624)
!4626 = !DILocation(line: 1742, column: 29, scope: !4624, atomGroup: 13, atomRank: 1)
!4627 = !DILocation(line: 1743, column: 9, scope: !4624)
!4628 = !DILocation(line: 1746, column: 35, scope: !4558)
!4629 = !DILocation(line: 1746, column: 55, scope: !4558)
!4630 = !DILocation(line: 1746, column: 52, scope: !4558)
!4631 = !DILocation(line: 1746, column: 72, scope: !4558)
!4632 = !DILocation(line: 1746, column: 66, scope: !4558)
!4633 = !DILocation(line: 1746, column: 64, scope: !4558)
!4634 = !DILocation(line: 1746, column: 77, scope: !4558)
!4635 = !DILocation(line: 1746, column: 49, scope: !4558, atomGroup: 15, atomRank: 2)
!4636 = !DILocation(line: 1747, column: 57, scope: !4558)
!4637 = !DILocation(line: 1747, column: 54, scope: !4558)
!4638 = !DILocation(line: 1747, column: 52, scope: !4558)
!4639 = !DILocation(line: 1747, column: 67, scope: !4558)
!4640 = !DILocation(line: 1747, column: 37, scope: !4558)
!4641 = !DILocation(line: 1747, column: 74, scope: !4558, atomGroup: 16, atomRank: 2)
!4642 = !DILocation(line: 1748, column: 74, scope: !4558)
!4643 = !DILocation(line: 1748, column: 74, scope: !4558, atomGroup: 17, atomRank: 2)
!4644 = !DILocation(line: 1749, column: 9, scope: !4558)
!4645 = !DILocation(line: 1749, column: 30, scope: !4558, atomGroup: 18, atomRank: 1)
!4646 = distinct !DIAssignID()
!4647 = !DILocation(line: 1749, column: 30, scope: !4558)
!4648 = distinct !DIAssignID()
!4649 = distinct !DIAssignID()
!4650 = distinct !DIAssignID()
!4651 = !DILocation(line: 1749, column: 28, scope: !4558)
!4652 = !DILocation(line: 1749, column: 66, scope: !4558, atomGroup: 18, atomRank: 1)
!4653 = distinct !DIAssignID()
!4654 = !DILocation(line: 1749, column: 66, scope: !4558)
!4655 = distinct !DIAssignID()
!4656 = distinct !DIAssignID()
!4657 = distinct !DIAssignID()
!4658 = !DILocation(line: 1749, column: 28, scope: !4558, atomGroup: 18, atomRank: 1)
!4659 = distinct !DIAssignID()
!4660 = distinct !DIAssignID()
!4661 = !DILocation(line: 1749, column: 119, scope: !4558)
!4662 = !DILocation(line: 1749, column: 119, scope: !4558, atomGroup: 18, atomRank: 3)
!4663 = !DILocation(line: 1749, column: 113, scope: !4558, atomGroup: 18, atomRank: 2)
!4664 = distinct !DIAssignID()
!4665 = distinct !DIAssignID()
!4666 = distinct !DIAssignID()
!4667 = distinct !DIAssignID()
!4668 = distinct !DIAssignID()
!4669 = distinct !DIAssignID()
!4670 = !DILocation(line: 1751, column: 9, scope: !4558)
!4671 = !DILocation(line: 1752, column: 19, scope: !4672)
!4672 = distinct !DILexicalBlock(scope: !4558, file: !2, line: 1752, column: 13)
!4673 = !DILocation(line: 1752, column: 25, scope: !4672)
!4674 = !DILocation(line: 1752, column: 25, scope: !4672, atomGroup: 19, atomRank: 2)
!4675 = !DILocation(line: 0, scope: !4672)
!4676 = !DILocation(line: 1757, column: 27, scope: !4558, atomGroup: 20, atomRank: 3)
!4677 = !DILocation(line: 1757, column: 27, scope: !4558, atomGroup: 20, atomRank: 2)
!4678 = !DILocation(line: 1757, column: 10, scope: !4558)
!4679 = !DILocation(line: 1757, column: 25, scope: !4558, atomGroup: 20, atomRank: 1)
!4680 = !DILocation(line: 1758, column: 9, scope: !4558)
!4681 = !DILocation(line: 1759, column: 29, scope: !4558)
!4682 = !DILocation(line: 1759, column: 28, scope: !4558)
!4683 = !DILocation(line: 1759, column: 51, scope: !4558)
!4684 = !DILocation(line: 1759, column: 45, scope: !4558)
!4685 = !DILocation(line: 1759, column: 9, scope: !4558)
!4686 = !DILocation(line: 1760, column: 33, scope: !4558)
!4687 = !DILocation(line: 1760, column: 32, scope: !4558)
!4688 = !DILocation(line: 1760, column: 55, scope: !4558)
!4689 = !DILocation(line: 1760, column: 49, scope: !4558)
!4690 = !DILocation(line: 1760, column: 9, scope: !4558)
!4691 = !DILocation(line: 1761, column: 32, scope: !4558)
!4692 = !DILocation(line: 1761, column: 31, scope: !4558)
!4693 = !DILocation(line: 1761, column: 54, scope: !4558)
!4694 = !DILocation(line: 1761, column: 48, scope: !4558)
!4695 = !DILocation(line: 1761, column: 9, scope: !4558)
!4696 = !DILocation(line: 1762, column: 19, scope: !4697)
!4697 = distinct !DILexicalBlock(scope: !4558, file: !2, line: 1762, column: 13)
!4698 = !DILocation(line: 1762, column: 25, scope: !4697)
!4699 = !DILocation(line: 1762, column: 25, scope: !4697, atomGroup: 21, atomRank: 2)
!4700 = !DILocation(line: 1762, column: 25, scope: !4697, atomGroup: 21, atomRank: 1)
!4701 = !DILocation(line: 1763, column: 36, scope: !4702)
!4702 = distinct !DILexicalBlock(scope: !4697, file: !2, line: 1762, column: 30)
!4703 = !DILocation(line: 1763, column: 35, scope: !4702)
!4704 = !DILocation(line: 1763, column: 58, scope: !4702)
!4705 = !DILocation(line: 1763, column: 52, scope: !4702)
!4706 = !DILocation(line: 1763, column: 13, scope: !4702)
!4707 = !DILocation(line: 1764, column: 9, scope: !4702)
!4708 = !DILocation(line: 1765, column: 26, scope: !4558)
!4709 = !DILocation(line: 1765, column: 25, scope: !4558)
!4710 = !DILocation(line: 0, scope: !3882, inlinedAt: !4711)
!4711 = distinct !DILocation(line: 1765, column: 9, scope: !4558)
!4712 = !DILocation(line: 1449, column: 14, scope: !3892, inlinedAt: !4711, atomGroup: 1, atomRank: 2)
!4713 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4711)
!4714 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4711, atomGroup: 1, atomRank: 1)
!4715 = !DILocation(line: 1450, column: 23, scope: !3896, inlinedAt: !4711, atomGroup: 5, atomRank: 2)
!4716 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4711, atomGroup: 5, atomRank: 1)
!4717 = !DILocation(line: 1450, column: 54, scope: !3896, inlinedAt: !4711)
!4718 = !DILocation(line: 1450, column: 56, scope: !3896, inlinedAt: !4711, atomGroup: 6, atomRank: 2)
!4719 = !DILocation(line: 1450, column: 38, scope: !3896, inlinedAt: !4711, atomGroup: 6, atomRank: 1)
!4720 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4711)
!4721 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4711, atomGroup: 4, atomRank: 2)
!4722 = !DILocation(line: 1451, column: 9, scope: !3896, inlinedAt: !4711)
!4723 = !DILocation(line: 1453, column: 5, scope: !3896, inlinedAt: !4711)
!4724 = !DILocation(line: 1766, column: 5, scope: !4559)
!4725 = !DILocation(line: 1766, column: 5, scope: !4558)
!4726 = !DILocation(line: 1767, column: 10, scope: !4578)
!4727 = !DILocation(line: 1767, column: 25, scope: !4578, atomGroup: 22, atomRank: 2)
!4728 = !DILocation(line: 1767, column: 25, scope: !4578, atomGroup: 22, atomRank: 1)
!4729 = !DILocation(line: 0, scope: !4577)
!4730 = !DILocation(line: 1770, column: 19, scope: !4731)
!4731 = distinct !DILexicalBlock(scope: !4577, file: !2, line: 1770, column: 13)
!4732 = !DILocation(line: 1770, column: 19, scope: !4731, atomGroup: 24, atomRank: 2)
!4733 = !DILocation(line: 1770, column: 19, scope: !4731, atomGroup: 24, atomRank: 1)
!4734 = !DILocation(line: 1771, column: 25, scope: !4735)
!4735 = distinct !DILexicalBlock(scope: !4736, file: !2, line: 1771, column: 17)
!4736 = distinct !DILexicalBlock(scope: !4731, file: !2, line: 1770, column: 28)
!4737 = !DILocation(line: 1771, column: 25, scope: !4735, atomGroup: 25, atomRank: 2)
!4738 = !DILocation(line: 1771, column: 17, scope: !4735, atomGroup: 25, atomRank: 1)
!4739 = !DILocation(line: 1772, column: 34, scope: !4740)
!4740 = distinct !DILexicalBlock(scope: !4735, file: !2, line: 1771, column: 35)
!4741 = !DILocation(line: 1772, column: 17, scope: !4740)
!4742 = !DILocation(line: 1776, column: 31, scope: !4736)
!4743 = !DILocation(line: 1773, column: 13, scope: !4740)
!4744 = !DILocation(line: 1777, column: 26, scope: !4745)
!4745 = distinct !DILexicalBlock(scope: !4731, file: !2, line: 1777, column: 20)
!4746 = !DILocation(line: 1777, column: 26, scope: !4745, atomGroup: 27, atomRank: 2)
!4747 = !DILocation(line: 1777, column: 26, scope: !4745, atomGroup: 27, atomRank: 1)
!4748 = !DILocation(line: 0, scope: !4731)
!4749 = !DILocation(line: 1780, column: 19, scope: !4750)
!4750 = distinct !DILexicalBlock(scope: !4577, file: !2, line: 1780, column: 13)
!4751 = !DILocation(line: 1780, column: 19, scope: !4750, atomGroup: 28, atomRank: 2)
!4752 = !DILocation(line: 1780, column: 19, scope: !4750, atomGroup: 28, atomRank: 1)
!4753 = !DILocation(line: 1781, column: 32, scope: !4754)
!4754 = distinct !DILexicalBlock(scope: !4750, file: !2, line: 1780, column: 28)
!4755 = !DILocation(line: 1781, column: 31, scope: !4754)
!4756 = !DILocation(line: 1781, column: 13, scope: !4754)
!4757 = !DILocation(line: 1782, column: 9, scope: !4754)
!4758 = !DILocation(line: 1783, column: 19, scope: !4759)
!4759 = distinct !DILexicalBlock(scope: !4577, file: !2, line: 1783, column: 13)
!4760 = !DILocation(line: 1783, column: 19, scope: !4759, atomGroup: 29, atomRank: 2)
!4761 = !DILocation(line: 1783, column: 19, scope: !4759, atomGroup: 29, atomRank: 1)
!4762 = !DILocation(line: 1784, column: 29, scope: !4763)
!4763 = distinct !DILexicalBlock(scope: !4759, file: !2, line: 1783, column: 28)
!4764 = !DILocation(line: 1784, column: 28, scope: !4763)
!4765 = !DILocation(line: 1784, column: 13, scope: !4763)
!4766 = !DILocation(line: 1785, column: 29, scope: !4763, atomGroup: 30, atomRank: 1)
!4767 = !DILocation(line: 1786, column: 9, scope: !4763)
!4768 = !DILocation(line: 1786, column: 26, scope: !4769)
!4769 = distinct !DILexicalBlock(scope: !4759, file: !2, line: 1786, column: 20)
!4770 = !DILocation(line: 1786, column: 26, scope: !4769, atomGroup: 31, atomRank: 2)
!4771 = !DILocation(line: 1786, column: 26, scope: !4769, atomGroup: 31, atomRank: 1)
!4772 = !DILocation(line: 1787, column: 29, scope: !4773)
!4773 = distinct !DILexicalBlock(scope: !4769, file: !2, line: 1786, column: 35)
!4774 = !DILocation(line: 1787, column: 28, scope: !4773)
!4775 = !DILocation(line: 1787, column: 13, scope: !4773)
!4776 = !DILocation(line: 1788, column: 9, scope: !4773)
!4777 = !DILocation(line: 1790, column: 1, scope: !4534)
!4778 = !DILocation(line: 1790, column: 1, scope: !4534, atomGroup: 32, atomRank: 1)
!4779 = !DISubprogram(name: "EftRibbon_Kill", scope: !2, file: !2, line: 1711, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4780 = !DISubprogram(name: "EftRibbon_Create", scope: !2, file: !2, line: 1709, type: !4781, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4781 = !DISubroutineType(types: !4782)
!4782 = !{!1090, !4783}
!4783 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4563, size: 64)
!4784 = !DISubprogram(name: "EftRibbon_SetUnkD8", scope: !2, file: !2, line: 1719, type: !4525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4785 = !DISubprogram(name: "EftRibbon_SetDelay", scope: !2, file: !2, line: 1716, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4786 = !DISubprogram(name: "EftRibbon_SetFadeDelay", scope: !2, file: !2, line: 1717, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4787 = !DISubprogram(name: "EftRibbon_SetFadeTime", scope: !2, file: !2, line: 1718, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4788 = !DISubprogram(name: "EftRibbon_SetMaxNodes", scope: !2, file: !2, line: 1715, type: !4525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4789 = !DISubprogram(name: "EftRibbon_SetPos", scope: !2, file: !2, line: 1712, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4790 = !DISubprogram(name: "EftRibbon_SetEnd", scope: !2, file: !2, line: 1713, type: !4791, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4791 = !DISubroutineType(types: !4792)
!4792 = !{!20, !1090, !1826, !20}
!4793 = !DISubprogram(name: "EftRibbon_SetSize", scope: !2, file: !2, line: 1714, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4794 = !DISubprogram(name: "EftRibbon_Stop", scope: !2, file: !2, line: 1710, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4795 = distinct !DISubprogram(name: "EftEmit_SpawnType18", scope: !2, file: !2, line: 1811, type: !4796, scopeLine: 1812, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4798, keyInstructions: true)
!4796 = !DISubroutineType(types: !4797)
!4797 = !{null, !406, !3909, !20, !20, !20, !20, !20, !1826, !1826, !36, !36, !36}
!4798 = !{!4799, !4800, !4801, !4802, !4803, !4804, !4805, !4806, !4807, !4808, !4809, !4810, !4811, !4812, !4813, !4814, !4815, !4820, !4821, !4822}
!4799 = !DILocalVariable(name: "set", arg: 1, scope: !4795, file: !2, line: 1811, type: !406)
!4800 = !DILocalVariable(name: "handles", arg: 2, scope: !4795, file: !2, line: 1811, type: !3909)
!4801 = !DILocalVariable(name: "flags", arg: 3, scope: !4795, file: !2, line: 1811, type: !20)
!4802 = !DILocalVariable(name: "type", arg: 4, scope: !4795, file: !2, line: 1811, type: !20)
!4803 = !DILocalVariable(name: "chr", arg: 5, scope: !4795, file: !2, line: 1811, type: !20)
!4804 = !DILocalVariable(name: "arg5", arg: 6, scope: !4795, file: !2, line: 1811, type: !20)
!4805 = !DILocalVariable(name: "idx", arg: 7, scope: !4795, file: !2, line: 1811, type: !20)
!4806 = !DILocalVariable(name: "pos", arg: 8, scope: !4795, file: !2, line: 1812, type: !1826)
!4807 = !DILocalVariable(name: "dir", arg: 9, scope: !4795, file: !2, line: 1812, type: !1826)
!4808 = !DILocalVariable(name: "size", arg: 10, scope: !4795, file: !2, line: 1812, type: !36)
!4809 = !DILocalVariable(name: "scale", arg: 11, scope: !4795, file: !2, line: 1812, type: !36)
!4810 = !DILocalVariable(name: "rate", arg: 12, scope: !4795, file: !2, line: 1812, type: !36)
!4811 = !DILocalVariable(name: "g", scope: !4795, file: !2, line: 1813, type: !3073)
!4812 = !DILocalVariable(name: "n", scope: !4795, file: !2, line: 1814, type: !20)
!4813 = !DILocalVariable(name: "part", scope: !4795, file: !2, line: 1815, type: !183)
!4814 = !DILocalVariable(name: "p", scope: !4795, file: !2, line: 1816, type: !285)
!4815 = !DILocalVariable(name: "res", scope: !4816, file: !2, line: 1822, type: !253)
!4816 = distinct !DILexicalBlock(scope: !4817, file: !2, line: 1821, column: 35)
!4817 = distinct !DILexicalBlock(scope: !4818, file: !2, line: 1821, column: 13)
!4818 = distinct !DILexicalBlock(scope: !4819, file: !2, line: 1820, column: 24)
!4819 = distinct !DILexicalBlock(scope: !4795, file: !2, line: 1820, column: 9)
!4820 = !DILocalVariable(name: "texA", scope: !4816, file: !2, line: 1823, type: !41)
!4821 = !DILocalVariable(name: "texB", scope: !4816, file: !2, line: 1824, type: !41)
!4822 = !DILocalVariable(name: "arg", scope: !4816, file: !2, line: 1825, type: !388)
!4823 = distinct !DIAssignID()
!4824 = !DILocation(line: 0, scope: !4795)
!4825 = distinct !DIAssignID()
!4826 = !DILocation(line: 0, scope: !4816)
!4827 = !DILocation(line: 1813, column: 44, scope: !4795)
!4828 = !DILocation(line: 1813, column: 39, scope: !4795, atomGroup: 1, atomRank: 3)
!4829 = !DILocation(line: 1813, column: 38, scope: !4795, atomGroup: 1, atomRank: 2)
!4830 = !DILocation(line: 1814, column: 16, scope: !4795)
!4831 = !DILocation(line: 1814, column: 13, scope: !4795)
!4832 = !DILocation(line: 1814, column: 26, scope: !4795, atomGroup: 2, atomRank: 2)
!4833 = !DILocation(line: 1815, column: 45, scope: !4795)
!4834 = !DILocation(line: 1815, column: 40, scope: !4795)
!4835 = !DILocation(line: 1815, column: 40, scope: !4795, atomGroup: 3, atomRank: 2)
!4836 = !DILocation(line: 1816, column: 5, scope: !4795)
!4837 = !DILocation(line: 1818, column: 39, scope: !4795)
!4838 = !DILocation(line: 1818, column: 45, scope: !4795)
!4839 = !DILocation(line: 1818, column: 5, scope: !4795)
!4840 = !DILocation(line: 1819, column: 7, scope: !4795)
!4841 = !DILocation(line: 1819, column: 9, scope: !4795, atomGroup: 4, atomRank: 1)
!4842 = distinct !DIAssignID()
!4843 = !DILocation(line: 1820, column: 15, scope: !4819)
!4844 = !DILocation(line: 1820, column: 15, scope: !4819, atomGroup: 5, atomRank: 2)
!4845 = !DILocation(line: 1820, column: 15, scope: !4819, atomGroup: 5, atomRank: 1)
!4846 = !DILocation(line: 1821, column: 14, scope: !4817)
!4847 = !DILocation(line: 1821, column: 29, scope: !4817, atomGroup: 6, atomRank: 2)
!4848 = !DILocation(line: 1821, column: 29, scope: !4817, atomGroup: 6, atomRank: 1)
!4849 = !DILocation(line: 1822, column: 39, scope: !4816)
!4850 = !DILocation(line: 1822, column: 59, scope: !4816)
!4851 = !DILocation(line: 1822, column: 56, scope: !4816)
!4852 = !DILocation(line: 1822, column: 76, scope: !4816)
!4853 = !DILocation(line: 1822, column: 70, scope: !4816)
!4854 = !DILocation(line: 1822, column: 68, scope: !4816)
!4855 = !DILocation(line: 1822, column: 81, scope: !4816)
!4856 = !DILocation(line: 1822, column: 53, scope: !4816, atomGroup: 7, atomRank: 2)
!4857 = !DILocation(line: 1823, column: 61, scope: !4816)
!4858 = !DILocation(line: 1823, column: 58, scope: !4816)
!4859 = !DILocation(line: 1823, column: 56, scope: !4816)
!4860 = !DILocation(line: 1823, column: 71, scope: !4816)
!4861 = !DILocation(line: 1823, column: 41, scope: !4816)
!4862 = !DILocation(line: 1823, column: 78, scope: !4816, atomGroup: 8, atomRank: 2)
!4863 = !DILocation(line: 1824, column: 78, scope: !4816)
!4864 = !DILocation(line: 1824, column: 78, scope: !4816, atomGroup: 9, atomRank: 2)
!4865 = !DILocation(line: 1825, column: 13, scope: !4816)
!4866 = !DILocation(line: 1825, column: 33, scope: !4816, atomGroup: 10, atomRank: 1)
!4867 = distinct !DIAssignID()
!4868 = !DILocation(line: 1825, column: 33, scope: !4816)
!4869 = distinct !DIAssignID()
!4870 = distinct !DIAssignID()
!4871 = distinct !DIAssignID()
!4872 = !DILocation(line: 1825, column: 31, scope: !4816)
!4873 = !DILocation(line: 1825, column: 69, scope: !4816, atomGroup: 10, atomRank: 1)
!4874 = distinct !DIAssignID()
!4875 = !DILocation(line: 1825, column: 69, scope: !4816)
!4876 = distinct !DIAssignID()
!4877 = distinct !DIAssignID()
!4878 = distinct !DIAssignID()
!4879 = !DILocation(line: 1825, column: 31, scope: !4816, atomGroup: 10, atomRank: 1)
!4880 = distinct !DIAssignID()
!4881 = !DILocation(line: 1825, column: 116, scope: !4816)
!4882 = !DILocation(line: 1825, column: 116, scope: !4816, atomGroup: 10, atomRank: 3)
!4883 = !DILocation(line: 1825, column: 110, scope: !4816, atomGroup: 10, atomRank: 2)
!4884 = distinct !DIAssignID()
!4885 = distinct !DIAssignID()
!4886 = distinct !DIAssignID()
!4887 = distinct !DIAssignID()
!4888 = distinct !DIAssignID()
!4889 = distinct !DIAssignID()
!4890 = distinct !DIAssignID()
!4891 = !DILocation(line: 1827, column: 13, scope: !4816)
!4892 = !DILocation(line: 1828, column: 23, scope: !4893)
!4893 = distinct !DILexicalBlock(scope: !4816, file: !2, line: 1828, column: 17)
!4894 = !DILocation(line: 1828, column: 29, scope: !4893)
!4895 = !DILocation(line: 1828, column: 29, scope: !4893, atomGroup: 11, atomRank: 2)
!4896 = !DILocation(line: 0, scope: !4893)
!4897 = !DILocation(line: 1833, column: 47, scope: !4816)
!4898 = !DILocation(line: 1833, column: 31, scope: !4816)
!4899 = !DILocation(line: 1833, column: 31, scope: !4816, atomGroup: 12, atomRank: 1)
!4900 = !DILocation(line: 1833, column: 31, scope: !4816, atomGroup: 12, atomRank: 3)
!4901 = !DILocation(line: 1833, column: 31, scope: !4816, atomGroup: 12, atomRank: 2)
!4902 = !DILocation(line: 1833, column: 29, scope: !4816, atomGroup: 12, atomRank: 1)
!4903 = !DILocation(line: 1834, column: 55, scope: !4816)
!4904 = !DILocation(line: 1834, column: 49, scope: !4816)
!4905 = !DILocation(line: 1834, column: 13, scope: !4816)
!4906 = !DILocation(line: 1835, column: 33, scope: !4816)
!4907 = !DILocation(line: 1835, column: 32, scope: !4816)
!4908 = !DILocation(line: 1835, column: 55, scope: !4816)
!4909 = !DILocation(line: 1835, column: 49, scope: !4816)
!4910 = !DILocation(line: 1835, column: 13, scope: !4816)
!4911 = !DILocation(line: 1836, column: 33, scope: !4816)
!4912 = !DILocation(line: 1836, column: 32, scope: !4816)
!4913 = !DILocation(line: 1836, column: 55, scope: !4816)
!4914 = !DILocation(line: 1836, column: 49, scope: !4816)
!4915 = !DILocation(line: 1836, column: 13, scope: !4816)
!4916 = !DILocation(line: 1837, column: 23, scope: !4917)
!4917 = distinct !DILexicalBlock(scope: !4816, file: !2, line: 1837, column: 17)
!4918 = !DILocation(line: 1837, column: 29, scope: !4917)
!4919 = !DILocation(line: 1837, column: 29, scope: !4917, atomGroup: 13, atomRank: 2)
!4920 = !DILocation(line: 1837, column: 29, scope: !4917, atomGroup: 13, atomRank: 1)
!4921 = !DILocation(line: 1838, column: 39, scope: !4922)
!4922 = distinct !DILexicalBlock(scope: !4917, file: !2, line: 1837, column: 37)
!4923 = !DILocation(line: 1838, column: 38, scope: !4922)
!4924 = !DILocation(line: 1838, column: 17, scope: !4922)
!4925 = !DILocation(line: 1839, column: 13, scope: !4922)
!4926 = !DILocation(line: 1840, column: 31, scope: !4816)
!4927 = !DILocation(line: 1840, column: 30, scope: !4816)
!4928 = !DILocation(line: 1840, column: 13, scope: !4816)
!4929 = !DILocation(line: 1841, column: 30, scope: !4816)
!4930 = !DILocation(line: 1841, column: 29, scope: !4816)
!4931 = !DILocation(line: 0, scope: !3882, inlinedAt: !4932)
!4932 = distinct !DILocation(line: 1841, column: 13, scope: !4816)
!4933 = !DILocation(line: 1449, column: 14, scope: !3892, inlinedAt: !4932, atomGroup: 1, atomRank: 2)
!4934 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4932)
!4935 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !4932, atomGroup: 1, atomRank: 1)
!4936 = !DILocation(line: 1450, column: 23, scope: !3896, inlinedAt: !4932, atomGroup: 5, atomRank: 2)
!4937 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4932, atomGroup: 5, atomRank: 1)
!4938 = !DILocation(line: 1450, column: 54, scope: !3896, inlinedAt: !4932)
!4939 = !DILocation(line: 1450, column: 56, scope: !3896, inlinedAt: !4932, atomGroup: 6, atomRank: 2)
!4940 = !DILocation(line: 1450, column: 38, scope: !3896, inlinedAt: !4932, atomGroup: 6, atomRank: 1)
!4941 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4932)
!4942 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !4932, atomGroup: 4, atomRank: 2)
!4943 = !DILocation(line: 1451, column: 9, scope: !3896, inlinedAt: !4932)
!4944 = !DILocation(line: 1453, column: 5, scope: !3896, inlinedAt: !4932)
!4945 = !DILocation(line: 1842, column: 9, scope: !4817)
!4946 = !DILocation(line: 1842, column: 9, scope: !4816)
!4947 = !DILocation(line: 1844, column: 10, scope: !4948)
!4948 = distinct !DILexicalBlock(scope: !4795, file: !2, line: 1844, column: 9)
!4949 = !DILocation(line: 1844, column: 25, scope: !4948, atomGroup: 14, atomRank: 2)
!4950 = !DILocation(line: 1844, column: 25, scope: !4948, atomGroup: 14, atomRank: 1)
!4951 = !DILocation(line: 1845, column: 19, scope: !4952)
!4952 = distinct !DILexicalBlock(scope: !4953, file: !2, line: 1845, column: 13)
!4953 = distinct !DILexicalBlock(scope: !4948, file: !2, line: 1844, column: 31)
!4954 = !DILocation(line: 1845, column: 19, scope: !4952, atomGroup: 15, atomRank: 2)
!4955 = !DILocation(line: 1845, column: 19, scope: !4952, atomGroup: 15, atomRank: 1)
!4956 = !DILocation(line: 1846, column: 23, scope: !4957)
!4957 = distinct !DILexicalBlock(scope: !4958, file: !2, line: 1846, column: 17)
!4958 = distinct !DILexicalBlock(scope: !4952, file: !2, line: 1845, column: 28)
!4959 = !DILocation(line: 1846, column: 23, scope: !4957, atomGroup: 16, atomRank: 2)
!4960 = !DILocation(line: 0, scope: !4957)
!4961 = !DILocation(line: 1846, column: 23, scope: !4957, atomGroup: 16, atomRank: 1)
!4962 = !DILocation(line: 1847, column: 17, scope: !4963)
!4963 = distinct !DILexicalBlock(scope: !4957, file: !2, line: 1846, column: 32)
!4964 = !DILocation(line: 1848, column: 13, scope: !4963)
!4965 = !DILocation(line: 1849, column: 17, scope: !4966)
!4966 = distinct !DILexicalBlock(scope: !4957, file: !2, line: 1848, column: 20)
!4967 = !DILocation(line: 1852, column: 19, scope: !4968)
!4968 = distinct !DILexicalBlock(scope: !4953, file: !2, line: 1852, column: 13)
!4969 = !DILocation(line: 1852, column: 19, scope: !4968, atomGroup: 17, atomRank: 2)
!4970 = !DILocation(line: 1852, column: 19, scope: !4968, atomGroup: 17, atomRank: 1)
!4971 = !DILocation(line: 1853, column: 31, scope: !4972)
!4972 = distinct !DILexicalBlock(scope: !4968, file: !2, line: 1852, column: 28)
!4973 = !DILocation(line: 1853, column: 30, scope: !4972)
!4974 = !DILocation(line: 1853, column: 13, scope: !4972)
!4975 = !DILocation(line: 1854, column: 9, scope: !4972)
!4976 = !DILocation(line: 1855, column: 19, scope: !4977)
!4977 = distinct !DILexicalBlock(scope: !4953, file: !2, line: 1855, column: 13)
!4978 = !DILocation(line: 1855, column: 19, scope: !4977, atomGroup: 18, atomRank: 2)
!4979 = !DILocation(line: 1855, column: 19, scope: !4977, atomGroup: 18, atomRank: 1)
!4980 = !DILocation(line: 1856, column: 30, scope: !4981)
!4981 = distinct !DILexicalBlock(scope: !4977, file: !2, line: 1855, column: 28)
!4982 = !DILocation(line: 1856, column: 29, scope: !4981)
!4983 = !DILocation(line: 1856, column: 13, scope: !4981)
!4984 = !DILocation(line: 1857, column: 9, scope: !4981)
!4985 = !DILocation(line: 1858, column: 19, scope: !4986)
!4986 = distinct !DILexicalBlock(scope: !4953, file: !2, line: 1858, column: 13)
!4987 = !DILocation(line: 1858, column: 19, scope: !4986, atomGroup: 19, atomRank: 2)
!4988 = !DILocation(line: 1858, column: 19, scope: !4986, atomGroup: 19, atomRank: 1)
!4989 = !DILocation(line: 1859, column: 28, scope: !4990)
!4990 = distinct !DILexicalBlock(scope: !4986, file: !2, line: 1858, column: 28)
!4991 = !DILocation(line: 1859, column: 27, scope: !4990)
!4992 = !DILocation(line: 1859, column: 13, scope: !4990)
!4993 = !DILocation(line: 1860, column: 29, scope: !4990, atomGroup: 20, atomRank: 1)
!4994 = !DILocation(line: 1861, column: 9, scope: !4990)
!4995 = !DILocation(line: 1861, column: 26, scope: !4996)
!4996 = distinct !DILexicalBlock(scope: !4986, file: !2, line: 1861, column: 20)
!4997 = !DILocation(line: 1861, column: 26, scope: !4996, atomGroup: 21, atomRank: 2)
!4998 = !DILocation(line: 1861, column: 26, scope: !4996, atomGroup: 21, atomRank: 1)
!4999 = !DILocation(line: 1862, column: 23, scope: !5000)
!5000 = distinct !DILexicalBlock(scope: !5001, file: !2, line: 1862, column: 17)
!5001 = distinct !DILexicalBlock(scope: !4996, file: !2, line: 1861, column: 35)
!5002 = !DILocation(line: 1862, column: 23, scope: !5000, atomGroup: 22, atomRank: 2)
!5003 = !DILocation(line: 1865, column: 28, scope: !5001)
!5004 = !DILocation(line: 1862, column: 23, scope: !5000, atomGroup: 22, atomRank: 1)
!5005 = !DILocation(line: 1863, column: 36, scope: !5006)
!5006 = distinct !DILexicalBlock(scope: !5000, file: !2, line: 1862, column: 32)
!5007 = !DILocation(line: 1863, column: 17, scope: !5006)
!5008 = !DILocation(line: 1864, column: 13, scope: !5006)
!5009 = !DILocation(line: 1865, column: 27, scope: !5001)
!5010 = !DILocation(line: 1865, column: 13, scope: !5001)
!5011 = !DILocation(line: 1866, column: 9, scope: !5001)
!5012 = !DILocation(line: 1868, column: 1, scope: !4795)
!5013 = !DILocation(line: 1868, column: 1, scope: !4795, atomGroup: 23, atomRank: 1)
!5014 = !DISubprogram(name: "EftChain_Create", scope: !2, file: !2, line: 1793, type: !5015, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5015 = !DISubroutineType(types: !5016)
!5016 = !{!1090, !388}
!5017 = !DISubprogram(name: "EftChain_SetParam3", scope: !2, file: !2, line: 1804, type: !4525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5018 = !DISubprogram(name: "EftChain_SetParam5", scope: !2, file: !2, line: 1805, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5019 = !DISubprogram(name: "EftChain_SetParam6", scope: !2, file: !2, line: 1806, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5020 = !DISubprogram(name: "EftChain_SetViewOnly", scope: !2, file: !2, line: 1807, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5021 = !DISubprogram(name: "EftChain_SetType", scope: !2, file: !2, line: 1808, type: !4525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5022 = !DISubprogram(name: "EftChain_Warp", scope: !2, file: !2, line: 1801, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5023 = !DISubprogram(name: "EftChain_SetPos", scope: !2, file: !2, line: 1800, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5024 = !DISubprogram(name: "EftChain_SetSize", scope: !2, file: !2, line: 1803, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5025 = !DISubprogram(name: "EftChain_SetDir", scope: !2, file: !2, line: 1802, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5026 = !DISubprogram(name: "EftChain_Kill", scope: !2, file: !2, line: 1799, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5027 = !DISubprogram(name: "EftChain_Stop", scope: !2, file: !2, line: 1798, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5028 = distinct !DISubprogram(name: "EftEmit_SpawnType14", scope: !2, file: !2, line: 1912, type: !4120, scopeLine: 1913, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !5029, keyInstructions: true)
!5029 = !{!5030, !5031, !5032, !5033, !5034, !5035, !5036, !5037, !5038, !5039, !5040, !5041, !5042, !5043, !5044, !5045, !5050, !5051, !5064}
!5030 = !DILocalVariable(name: "set", arg: 1, scope: !5028, file: !2, line: 1912, type: !406)
!5031 = !DILocalVariable(name: "handles", arg: 2, scope: !5028, file: !2, line: 1912, type: !3909)
!5032 = !DILocalVariable(name: "flags", arg: 3, scope: !5028, file: !2, line: 1912, type: !20)
!5033 = !DILocalVariable(name: "type", arg: 4, scope: !5028, file: !2, line: 1912, type: !20)
!5034 = !DILocalVariable(name: "chr", arg: 5, scope: !5028, file: !2, line: 1912, type: !20)
!5035 = !DILocalVariable(name: "idx", arg: 6, scope: !5028, file: !2, line: 1912, type: !20)
!5036 = !DILocalVariable(name: "pos", arg: 7, scope: !5028, file: !2, line: 1912, type: !1826)
!5037 = !DILocalVariable(name: "dir", arg: 8, scope: !5028, file: !2, line: 1913, type: !1826)
!5038 = !DILocalVariable(name: "size", arg: 9, scope: !5028, file: !2, line: 1913, type: !36)
!5039 = !DILocalVariable(name: "scale", arg: 10, scope: !5028, file: !2, line: 1913, type: !36)
!5040 = !DILocalVariable(name: "rate", arg: 11, scope: !5028, file: !2, line: 1913, type: !36)
!5041 = !DILocalVariable(name: "g", scope: !5028, file: !2, line: 1914, type: !3073)
!5042 = !DILocalVariable(name: "n", scope: !5028, file: !2, line: 1915, type: !20)
!5043 = !DILocalVariable(name: "part", scope: !5028, file: !2, line: 1916, type: !183)
!5044 = !DILocalVariable(name: "p", scope: !5028, file: !2, line: 1917, type: !285)
!5045 = !DILocalVariable(name: "res", scope: !5046, file: !2, line: 1923, type: !253)
!5046 = distinct !DILexicalBlock(scope: !5047, file: !2, line: 1922, column: 35)
!5047 = distinct !DILexicalBlock(scope: !5048, file: !2, line: 1922, column: 13)
!5048 = distinct !DILexicalBlock(scope: !5049, file: !2, line: 1921, column: 24)
!5049 = distinct !DILexicalBlock(scope: !5028, file: !2, line: 1921, column: 9)
!5050 = !DILocalVariable(name: "tex", scope: !5046, file: !2, line: 1924, type: !41)
!5051 = !DILocalVariable(name: "arg", scope: !5052, file: !2, line: 1929, type: !5053)
!5052 = distinct !DILexicalBlock(scope: !5046, file: !2, line: 1928, column: 13)
!5053 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitArg14", file: !16, line: 437, baseType: !5054)
!5054 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitArg14", file: !16, line: 428, size: 512, elements: !5055)
!5055 = !{!5056, !5057, !5058, !5059, !5060, !5061, !5062, !5063}
!5056 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !5054, file: !16, line: 429, baseType: !20, size: 32)
!5057 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !5054, file: !16, line: 430, baseType: !20, size: 32, offset: 32)
!5058 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !5054, file: !16, line: 431, baseType: !36, size: 32, offset: 64)
!5059 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !5054, file: !16, line: 432, baseType: !366, size: 128, align: 128, offset: 128)
!5060 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !5054, file: !16, line: 433, baseType: !366, size: 128, align: 128, offset: 256)
!5061 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !5054, file: !16, line: 434, baseType: !36, size: 32, offset: 384)
!5062 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !5054, file: !16, line: 435, baseType: !41, size: 32, offset: 416)
!5063 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !5054, file: !16, line: 436, baseType: !253, size: 32, offset: 448)
!5064 = !DILocalVariable(name: "technique", scope: !5065, file: !2, line: 1940, type: !5066)
!5065 = distinct !DILexicalBlock(scope: !5052, file: !2, line: 1939, column: 17)
!5066 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!5067 = distinct !DIAssignID()
!5068 = !DILocation(line: 0, scope: !5028)
!5069 = distinct !DIAssignID()
!5070 = !DILocation(line: 0, scope: !5052)
!5071 = !DILocation(line: 1914, column: 39, scope: !5028, atomGroup: 1, atomRank: 3)
!5072 = !DILocation(line: 1914, column: 38, scope: !5028, atomGroup: 1, atomRank: 2)
!5073 = !DILocation(line: 1915, column: 16, scope: !5028)
!5074 = !DILocation(line: 1915, column: 13, scope: !5028)
!5075 = !DILocation(line: 1915, column: 26, scope: !5028, atomGroup: 2, atomRank: 2)
!5076 = !DILocation(line: 1916, column: 45, scope: !5028)
!5077 = !DILocation(line: 1916, column: 40, scope: !5028)
!5078 = !DILocation(line: 1916, column: 40, scope: !5028, atomGroup: 3, atomRank: 2)
!5079 = !DILocation(line: 1917, column: 5, scope: !5028)
!5080 = !DILocation(line: 1919, column: 39, scope: !5028)
!5081 = !DILocation(line: 1919, column: 45, scope: !5028)
!5082 = !DILocation(line: 1919, column: 5, scope: !5028)
!5083 = !DILocation(line: 1920, column: 7, scope: !5028)
!5084 = !DILocation(line: 1920, column: 9, scope: !5028, atomGroup: 4, atomRank: 1)
!5085 = distinct !DIAssignID()
!5086 = !DILocation(line: 1921, column: 15, scope: !5049)
!5087 = !DILocation(line: 1921, column: 15, scope: !5049, atomGroup: 5, atomRank: 2)
!5088 = !DILocation(line: 1921, column: 15, scope: !5049, atomGroup: 5, atomRank: 1)
!5089 = !DILocation(line: 1922, column: 14, scope: !5047)
!5090 = !DILocation(line: 1922, column: 29, scope: !5047, atomGroup: 6, atomRank: 2)
!5091 = !DILocation(line: 1922, column: 29, scope: !5047, atomGroup: 6, atomRank: 1)
!5092 = !DILocation(line: 1923, column: 44, scope: !5046)
!5093 = !DILocation(line: 1923, column: 39, scope: !5046, atomGroup: 7, atomRank: 2)
!5094 = !DILocation(line: 0, scope: !5046)
!5095 = !DILocation(line: 1926, column: 24, scope: !5046)
!5096 = !DILocation(line: 1926, column: 21, scope: !5046)
!5097 = !DILocation(line: 1926, column: 41, scope: !5046)
!5098 = !DILocation(line: 1926, column: 35, scope: !5046)
!5099 = !DILocation(line: 1926, column: 33, scope: !5046)
!5100 = !DILocation(line: 1926, column: 46, scope: !5046)
!5101 = !DILocation(line: 1926, column: 17, scope: !5046, atomGroup: 8, atomRank: 2)
!5102 = !DILocation(line: 1927, column: 24, scope: !5046)
!5103 = !DILocation(line: 1927, column: 32, scope: !5046)
!5104 = !DILocation(line: 1927, column: 29, scope: !5046)
!5105 = !DILocation(line: 1927, column: 42, scope: !5046)
!5106 = !DILocation(line: 1927, column: 19, scope: !5046)
!5107 = !DILocation(line: 1927, column: 49, scope: !5046, atomGroup: 9, atomRank: 2)
!5108 = !DILocation(line: 1929, column: 17, scope: !5052)
!5109 = !DILocation(line: 1929, column: 36, scope: !5052, atomGroup: 10, atomRank: 1)
!5110 = distinct !DIAssignID()
!5111 = !DILocation(line: 1929, column: 36, scope: !5052)
!5112 = !DILocation(line: 1929, column: 49, scope: !5052)
!5113 = !DILocation(line: 1929, column: 49, scope: !5052, atomGroup: 10, atomRank: 3)
!5114 = !DILocation(line: 1929, column: 43, scope: !5052, atomGroup: 10, atomRank: 2)
!5115 = distinct !DIAssignID()
!5116 = distinct !DIAssignID()
!5117 = distinct !DIAssignID()
!5118 = !DILocation(line: 1929, column: 61, scope: !5052, atomGroup: 10, atomRank: 1)
!5119 = distinct !DIAssignID()
!5120 = !DILocation(line: 1929, column: 61, scope: !5052)
!5121 = distinct !DIAssignID()
!5122 = distinct !DIAssignID()
!5123 = distinct !DIAssignID()
!5124 = !DILocation(line: 1929, column: 97, scope: !5052, atomGroup: 10, atomRank: 1)
!5125 = distinct !DIAssignID()
!5126 = !DILocation(line: 1929, column: 97, scope: !5052)
!5127 = distinct !DIAssignID()
!5128 = distinct !DIAssignID()
!5129 = distinct !DIAssignID()
!5130 = distinct !DIAssignID()
!5131 = distinct !DIAssignID()
!5132 = distinct !DIAssignID()
!5133 = distinct !DIAssignID()
!5134 = !DILocation(line: 1931, column: 27, scope: !5135)
!5135 = distinct !DILexicalBlock(scope: !5052, file: !2, line: 1931, column: 21)
!5136 = !DILocation(line: 1931, column: 33, scope: !5135)
!5137 = !DILocation(line: 1931, column: 33, scope: !5135, atomGroup: 11, atomRank: 2)
!5138 = !DILocation(line: 0, scope: !5135)
!5139 = !DILocation(line: 1936, column: 17, scope: !5052)
!5140 = !DILocation(line: 1937, column: 35, scope: !5052, atomGroup: 12, atomRank: 3)
!5141 = !DILocation(line: 1937, column: 35, scope: !5052, atomGroup: 12, atomRank: 2)
!5142 = !DILocation(line: 1937, column: 33, scope: !5052, atomGroup: 12, atomRank: 1)
!5143 = !DILocation(line: 0, scope: !403, inlinedAt: !5144)
!5144 = distinct !DILocation(line: 1940, column: 43, scope: !5065)
!5145 = !DILocation(line: 1894, column: 50, scope: !403, inlinedAt: !5144)
!5146 = !DILocation(line: 1894, column: 50, scope: !403, inlinedAt: !5144, atomGroup: 1, atomRank: 2)
!5147 = !DILocation(line: 1897, column: 10, scope: !5148, inlinedAt: !5144, atomGroup: 2, atomRank: 2)
!5148 = distinct !DILexicalBlock(scope: !403, file: !2, line: 1897, column: 9)
!5149 = !DILocation(line: 1897, column: 9, scope: !5148, inlinedAt: !5144, atomGroup: 2, atomRank: 1)
!5150 = !DILocation(line: 1900, column: 44, scope: !5151, inlinedAt: !5144, atomGroup: 7, atomRank: 1)
!5151 = distinct !DILexicalBlock(scope: !5152, file: !2, line: 1900, column: 13)
!5152 = distinct !DILexicalBlock(scope: !5153, file: !2, line: 1899, column: 66)
!5153 = distinct !DILexicalBlock(scope: !403, file: !2, line: 1899, column: 5)
!5154 = !DILocation(line: 0, scope: !1095, inlinedAt: !5155)
!5155 = distinct !DILocation(line: 1900, column: 56, scope: !5151, inlinedAt: !5144)
!5156 = !DILocation(line: 301, column: 57, scope: !1103, inlinedAt: !5155, atomGroup: 1, atomRank: 2)
!5157 = !DILocation(line: 0, scope: !1103, inlinedAt: !5155)
!5158 = !DILocation(line: 302, column: 17, scope: !1121, inlinedAt: !5155, atomGroup: 2, atomRank: 1)
!5159 = !DILocation(line: 304, column: 36, scope: !1095, inlinedAt: !5155)
!5160 = !DILocation(line: 304, column: 46, scope: !1095, inlinedAt: !5155)
!5161 = !DILocation(line: 304, column: 36, scope: !1095, inlinedAt: !5155, atomGroup: 5, atomRank: 2)
!5162 = !DILocation(line: 306, column: 13, scope: !1095, inlinedAt: !5155, atomGroup: 7, atomRank: 3)
!5163 = !DILocation(line: 1900, column: 53, scope: !5151, inlinedAt: !5144, atomGroup: 8, atomRank: 2)
!5164 = !DILocation(line: 1900, column: 97, scope: !5151, inlinedAt: !5144, atomGroup: 8, atomRank: 1)
!5165 = !DILocation(line: 1901, column: 20, scope: !5151, inlinedAt: !5144)
!5166 = !DILocation(line: 1901, column: 13, scope: !5151, inlinedAt: !5144, atomGroup: 9, atomRank: 2)
!5167 = !DILocation(line: 1901, column: 26, scope: !5151, inlinedAt: !5144, atomGroup: 9, atomRank: 1)
!5168 = !DILocation(line: 1901, column: 43, scope: !5151, inlinedAt: !5144)
!5169 = !DILocation(line: 1901, column: 46, scope: !5151, inlinedAt: !5144, atomGroup: 10, atomRank: 2)
!5170 = !DILocation(line: 1901, column: 71, scope: !5151, inlinedAt: !5144, atomGroup: 10, atomRank: 1)
!5171 = !DILocation(line: 1902, column: 27, scope: !5151, inlinedAt: !5144)
!5172 = !DILocation(line: 1902, column: 32, scope: !5151, inlinedAt: !5144, atomGroup: 11, atomRank: 2)
!5173 = !DILocation(line: 1901, column: 71, scope: !5151, inlinedAt: !5144, atomGroup: 11, atomRank: 1)
!5174 = !DILocation(line: 301, column: 57, scope: !1103, inlinedAt: !5155, atomGroup: 586, atomRank: 2)
!5175 = !DILocation(line: 302, column: 17, scope: !1121, inlinedAt: !5155, atomGroup: 587, atomRank: 1)
!5176 = !DILocation(line: 304, column: 36, scope: !1095, inlinedAt: !5155, atomGroup: 588, atomRank: 2)
!5177 = !DILocation(line: 306, column: 13, scope: !1095, inlinedAt: !5155, atomGroup: 589, atomRank: 3)
!5178 = !DILocation(line: 1900, column: 53, scope: !5151, inlinedAt: !5144, atomGroup: 590, atomRank: 2)
!5179 = !DILocation(line: 1900, column: 97, scope: !5151, inlinedAt: !5144, atomGroup: 590, atomRank: 1)
!5180 = !DILocation(line: 1901, column: 13, scope: !5151, inlinedAt: !5144, atomGroup: 591, atomRank: 2)
!5181 = !DILocation(line: 1901, column: 26, scope: !5151, inlinedAt: !5144, atomGroup: 591, atomRank: 1)
!5182 = !DILocation(line: 1901, column: 46, scope: !5151, inlinedAt: !5144, atomGroup: 592, atomRank: 2)
!5183 = !DILocation(line: 1901, column: 71, scope: !5151, inlinedAt: !5144, atomGroup: 592, atomRank: 1)
!5184 = !DILocation(line: 1902, column: 32, scope: !5151, inlinedAt: !5144, atomGroup: 593, atomRank: 2)
!5185 = !DILocation(line: 1901, column: 71, scope: !5151, inlinedAt: !5144, atomGroup: 593, atomRank: 1)
!5186 = !DILocation(line: 0, scope: !5065)
!5187 = !DILocation(line: 1943, column: 59, scope: !5188)
!5188 = distinct !DILexicalBlock(scope: !5065, file: !2, line: 1942, column: 25)
!5189 = !DILocation(line: 1943, column: 58, scope: !5188)
!5190 = !DILocation(line: 1943, column: 25, scope: !5188)
!5191 = !DILocation(line: 1946, column: 39, scope: !5052)
!5192 = !DILocation(line: 1946, column: 38, scope: !5052)
!5193 = !DILocation(line: 1946, column: 61, scope: !5052)
!5194 = !DILocation(line: 1946, column: 55, scope: !5052)
!5195 = !DILocation(line: 1946, column: 17, scope: !5052)
!5196 = !DILocation(line: 1947, column: 38, scope: !5052)
!5197 = !DILocation(line: 1947, column: 37, scope: !5052)
!5198 = !DILocation(line: 1947, column: 60, scope: !5052)
!5199 = !DILocation(line: 1947, column: 54, scope: !5052)
!5200 = !DILocation(line: 1947, column: 17, scope: !5052)
!5201 = !DILocation(line: 1948, column: 38, scope: !5052)
!5202 = !DILocation(line: 1948, column: 37, scope: !5052)
!5203 = !DILocation(line: 1948, column: 60, scope: !5052)
!5204 = !DILocation(line: 1948, column: 54, scope: !5052)
!5205 = !DILocation(line: 1948, column: 17, scope: !5052)
!5206 = !DILocation(line: 1949, column: 38, scope: !5052)
!5207 = !DILocation(line: 1949, column: 37, scope: !5052)
!5208 = !DILocation(line: 1949, column: 17, scope: !5052)
!5209 = !DILocation(line: 1950, column: 34, scope: !5052)
!5210 = !DILocation(line: 1950, column: 33, scope: !5052)
!5211 = !DILocation(line: 0, scope: !3882, inlinedAt: !5212)
!5212 = distinct !DILocation(line: 1950, column: 17, scope: !5052)
!5213 = !DILocation(line: 1449, column: 14, scope: !3892, inlinedAt: !5212, atomGroup: 1, atomRank: 2)
!5214 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !5212)
!5215 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !5212, atomGroup: 1, atomRank: 1)
!5216 = !DILocation(line: 1450, column: 23, scope: !3896, inlinedAt: !5212, atomGroup: 5, atomRank: 2)
!5217 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !5212, atomGroup: 5, atomRank: 1)
!5218 = !DILocation(line: 1450, column: 54, scope: !3896, inlinedAt: !5212)
!5219 = !DILocation(line: 1450, column: 56, scope: !3896, inlinedAt: !5212, atomGroup: 6, atomRank: 2)
!5220 = !DILocation(line: 1450, column: 38, scope: !3896, inlinedAt: !5212, atomGroup: 6, atomRank: 1)
!5221 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !5212)
!5222 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !5212, atomGroup: 4, atomRank: 2)
!5223 = !DILocation(line: 1451, column: 9, scope: !3896, inlinedAt: !5212)
!5224 = !DILocation(line: 1453, column: 5, scope: !3896, inlinedAt: !5212)
!5225 = !DILocation(line: 1951, column: 13, scope: !5046)
!5226 = !DILocation(line: 1952, column: 9, scope: !5046)
!5227 = !DILocation(line: 1954, column: 10, scope: !5228)
!5228 = distinct !DILexicalBlock(scope: !5028, file: !2, line: 1954, column: 9)
!5229 = !DILocation(line: 1954, column: 25, scope: !5228, atomGroup: 15, atomRank: 2)
!5230 = !DILocation(line: 1954, column: 25, scope: !5228, atomGroup: 15, atomRank: 1)
!5231 = !DILocation(line: 1955, column: 19, scope: !5232)
!5232 = distinct !DILexicalBlock(scope: !5233, file: !2, line: 1955, column: 13)
!5233 = distinct !DILexicalBlock(scope: !5228, file: !2, line: 1954, column: 31)
!5234 = !DILocation(line: 1955, column: 19, scope: !5232, atomGroup: 16, atomRank: 2)
!5235 = !DILocation(line: 1955, column: 19, scope: !5232, atomGroup: 16, atomRank: 1)
!5236 = !DILocation(line: 1956, column: 32, scope: !5237)
!5237 = distinct !DILexicalBlock(scope: !5232, file: !2, line: 1955, column: 28)
!5238 = !DILocation(line: 1956, column: 13, scope: !5237)
!5239 = !DILocation(line: 1957, column: 9, scope: !5237)
!5240 = !DILocation(line: 1958, column: 19, scope: !5241)
!5241 = distinct !DILexicalBlock(scope: !5233, file: !2, line: 1958, column: 13)
!5242 = !DILocation(line: 1958, column: 19, scope: !5241, atomGroup: 17, atomRank: 2)
!5243 = !DILocation(line: 1958, column: 19, scope: !5241, atomGroup: 17, atomRank: 1)
!5244 = !DILocation(line: 1959, column: 34, scope: !5245)
!5245 = distinct !DILexicalBlock(scope: !5241, file: !2, line: 1958, column: 28)
!5246 = !DILocation(line: 1959, column: 33, scope: !5245)
!5247 = !DILocation(line: 1959, column: 13, scope: !5245)
!5248 = !DILocation(line: 1960, column: 9, scope: !5245)
!5249 = !DILocation(line: 1961, column: 19, scope: !5250)
!5250 = distinct !DILexicalBlock(scope: !5233, file: !2, line: 1961, column: 13)
!5251 = !DILocation(line: 1961, column: 19, scope: !5250, atomGroup: 18, atomRank: 2)
!5252 = !DILocation(line: 1961, column: 19, scope: !5250, atomGroup: 18, atomRank: 1)
!5253 = !DILocation(line: 1962, column: 33, scope: !5254)
!5254 = distinct !DILexicalBlock(scope: !5250, file: !2, line: 1961, column: 28)
!5255 = !DILocation(line: 1962, column: 32, scope: !5254)
!5256 = !DILocation(line: 1962, column: 13, scope: !5254)
!5257 = !DILocation(line: 1963, column: 9, scope: !5254)
!5258 = !DILocation(line: 1964, column: 19, scope: !5259)
!5259 = distinct !DILexicalBlock(scope: !5233, file: !2, line: 1964, column: 13)
!5260 = !DILocation(line: 1964, column: 19, scope: !5259, atomGroup: 19, atomRank: 2)
!5261 = !DILocation(line: 1964, column: 19, scope: !5259, atomGroup: 19, atomRank: 1)
!5262 = !DILocation(line: 1965, column: 31, scope: !5263)
!5263 = distinct !DILexicalBlock(scope: !5259, file: !2, line: 1964, column: 28)
!5264 = !DILocation(line: 1965, column: 30, scope: !5263)
!5265 = !DILocation(line: 1965, column: 13, scope: !5263)
!5266 = !DILocation(line: 1966, column: 29, scope: !5263, atomGroup: 20, atomRank: 1)
!5267 = !DILocation(line: 1967, column: 9, scope: !5263)
!5268 = !DILocation(line: 1967, column: 26, scope: !5269)
!5269 = distinct !DILexicalBlock(scope: !5259, file: !2, line: 1967, column: 20)
!5270 = !DILocation(line: 1967, column: 26, scope: !5269, atomGroup: 21, atomRank: 2)
!5271 = !DILocation(line: 1967, column: 26, scope: !5269, atomGroup: 21, atomRank: 1)
!5272 = !DILocation(line: 1968, column: 23, scope: !5273)
!5273 = distinct !DILexicalBlock(scope: !5274, file: !2, line: 1968, column: 17)
!5274 = distinct !DILexicalBlock(scope: !5269, file: !2, line: 1967, column: 35)
!5275 = !DILocation(line: 1968, column: 23, scope: !5273, atomGroup: 22, atomRank: 2)
!5276 = !DILocation(line: 1971, column: 31, scope: !5274)
!5277 = !DILocation(line: 1968, column: 23, scope: !5273, atomGroup: 22, atomRank: 1)
!5278 = !DILocation(line: 1969, column: 37, scope: !5279)
!5279 = distinct !DILexicalBlock(scope: !5273, file: !2, line: 1968, column: 32)
!5280 = !DILocation(line: 1969, column: 17, scope: !5279)
!5281 = !DILocation(line: 1970, column: 13, scope: !5279)
!5282 = !DILocation(line: 1971, column: 30, scope: !5274)
!5283 = !DILocation(line: 1971, column: 13, scope: !5274)
!5284 = !DILocation(line: 1972, column: 9, scope: !5274)
!5285 = !DILocation(line: 1974, column: 1, scope: !5028)
!5286 = !DILocation(line: 1974, column: 1, scope: !5028, atomGroup: 23, atomRank: 1)
!5287 = !DISubprogram(name: "EftAnimPart_Create", scope: !2, file: !2, line: 1870, type: !5288, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5288 = !DISubroutineType(types: !5289)
!5289 = !{!1090, !5290}
!5290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5053, size: 64)
!5291 = !DISubprogram(name: "Port_EftAnimPartSetTerrainSphere", scope: !2, file: !2, line: 1941, type: !5292, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5292 = !DISubroutineType(types: !5293)
!5293 = !{null, !1090, !21}
!5294 = !DISubprogram(name: "EftAnimPart_SetDelay", scope: !2, file: !2, line: 1877, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5295 = !DISubprogram(name: "EftAnimPart_SetHold", scope: !2, file: !2, line: 1878, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5296 = !DISubprogram(name: "EftAnimPart_SetFade", scope: !2, file: !2, line: 1879, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5297 = !DISubprogram(name: "EftAnimPart_SetType", scope: !2, file: !2, line: 1873, type: !4525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5298 = !DISubprogram(name: "EftAnimPart_SetPos", scope: !2, file: !2, line: 1874, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5299 = !DISubprogram(name: "EftAnimPart_SetSize", scope: !2, file: !2, line: 1875, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5300 = !DISubprogram(name: "EftAnimPart_SetDir", scope: !2, file: !2, line: 1876, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5301 = !DISubprogram(name: "EftAnimPart_Kill", scope: !2, file: !2, line: 1872, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5302 = !DISubprogram(name: "EftAnimPart_Stop", scope: !2, file: !2, line: 1871, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5303 = distinct !DISubprogram(name: "EftEmit_SpawnType5", scope: !2, file: !2, line: 1992, type: !4120, scopeLine: 1993, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !5304, keyInstructions: true)
!5304 = !{!5305, !5306, !5307, !5308, !5309, !5310, !5311, !5312, !5313, !5314, !5315, !5316, !5317, !5318, !5319, !5320, !5325, !5326, !5327, !5328}
!5305 = !DILocalVariable(name: "set", arg: 1, scope: !5303, file: !2, line: 1992, type: !406)
!5306 = !DILocalVariable(name: "handles", arg: 2, scope: !5303, file: !2, line: 1992, type: !3909)
!5307 = !DILocalVariable(name: "flags", arg: 3, scope: !5303, file: !2, line: 1992, type: !20)
!5308 = !DILocalVariable(name: "type", arg: 4, scope: !5303, file: !2, line: 1992, type: !20)
!5309 = !DILocalVariable(name: "chr", arg: 5, scope: !5303, file: !2, line: 1992, type: !20)
!5310 = !DILocalVariable(name: "idx", arg: 6, scope: !5303, file: !2, line: 1992, type: !20)
!5311 = !DILocalVariable(name: "pos", arg: 7, scope: !5303, file: !2, line: 1992, type: !1826)
!5312 = !DILocalVariable(name: "dir", arg: 8, scope: !5303, file: !2, line: 1993, type: !1826)
!5313 = !DILocalVariable(name: "size", arg: 9, scope: !5303, file: !2, line: 1993, type: !36)
!5314 = !DILocalVariable(name: "scale", arg: 10, scope: !5303, file: !2, line: 1993, type: !36)
!5315 = !DILocalVariable(name: "rate", arg: 11, scope: !5303, file: !2, line: 1993, type: !36)
!5316 = !DILocalVariable(name: "g", scope: !5303, file: !2, line: 1994, type: !3073)
!5317 = !DILocalVariable(name: "n", scope: !5303, file: !2, line: 1995, type: !20)
!5318 = !DILocalVariable(name: "part", scope: !5303, file: !2, line: 1996, type: !183)
!5319 = !DILocalVariable(name: "p", scope: !5303, file: !2, line: 1997, type: !285)
!5320 = !DILocalVariable(name: "res", scope: !5321, file: !2, line: 2003, type: !253)
!5321 = distinct !DILexicalBlock(scope: !5322, file: !2, line: 2002, column: 35)
!5322 = distinct !DILexicalBlock(scope: !5323, file: !2, line: 2002, column: 13)
!5323 = distinct !DILexicalBlock(scope: !5324, file: !2, line: 2001, column: 24)
!5324 = distinct !DILexicalBlock(scope: !5303, file: !2, line: 2001, column: 9)
!5325 = !DILocalVariable(name: "ri", scope: !5321, file: !2, line: 2004, type: !20)
!5326 = !DILocalVariable(name: "texA", scope: !5321, file: !2, line: 2005, type: !41)
!5327 = !DILocalVariable(name: "texB", scope: !5321, file: !2, line: 2006, type: !41)
!5328 = !DILocalVariable(name: "arg", scope: !5329, file: !2, line: 2011, type: !388)
!5329 = distinct !DILexicalBlock(scope: !5321, file: !2, line: 2010, column: 13)
!5330 = distinct !DIAssignID()
!5331 = !DILocation(line: 0, scope: !5303)
!5332 = distinct !DIAssignID()
!5333 = !DILocation(line: 0, scope: !5329)
!5334 = !DILocation(line: 1994, column: 44, scope: !5303)
!5335 = !DILocation(line: 1994, column: 39, scope: !5303, atomGroup: 1, atomRank: 3)
!5336 = !DILocation(line: 1994, column: 38, scope: !5303, atomGroup: 1, atomRank: 2)
!5337 = !DILocation(line: 1995, column: 16, scope: !5303)
!5338 = !DILocation(line: 1995, column: 13, scope: !5303)
!5339 = !DILocation(line: 1995, column: 26, scope: !5303, atomGroup: 2, atomRank: 2)
!5340 = !DILocation(line: 1996, column: 45, scope: !5303)
!5341 = !DILocation(line: 1996, column: 40, scope: !5303)
!5342 = !DILocation(line: 1996, column: 40, scope: !5303, atomGroup: 3, atomRank: 2)
!5343 = !DILocation(line: 1997, column: 5, scope: !5303)
!5344 = !DILocation(line: 1999, column: 39, scope: !5303)
!5345 = !DILocation(line: 1999, column: 45, scope: !5303)
!5346 = !DILocation(line: 1999, column: 5, scope: !5303)
!5347 = !DILocation(line: 2000, column: 7, scope: !5303)
!5348 = !DILocation(line: 2000, column: 9, scope: !5303, atomGroup: 4, atomRank: 1)
!5349 = distinct !DIAssignID()
!5350 = !DILocation(line: 2001, column: 15, scope: !5324)
!5351 = !DILocation(line: 2001, column: 15, scope: !5324, atomGroup: 5, atomRank: 2)
!5352 = !DILocation(line: 2001, column: 15, scope: !5324, atomGroup: 5, atomRank: 1)
!5353 = !DILocation(line: 2002, column: 14, scope: !5322)
!5354 = !DILocation(line: 2002, column: 29, scope: !5322, atomGroup: 6, atomRank: 2)
!5355 = !DILocation(line: 2002, column: 29, scope: !5322, atomGroup: 6, atomRank: 1)
!5356 = !DILocation(line: 2003, column: 39, scope: !5321)
!5357 = !DILocation(line: 2003, column: 39, scope: !5321, atomGroup: 7, atomRank: 2)
!5358 = !DILocation(line: 0, scope: !5321)
!5359 = !DILocation(line: 2004, column: 25, scope: !5321)
!5360 = !DILocation(line: 2004, column: 22, scope: !5321)
!5361 = !DILocation(line: 2004, column: 42, scope: !5321)
!5362 = !DILocation(line: 2004, column: 36, scope: !5321)
!5363 = !DILocation(line: 2004, column: 34, scope: !5321, atomGroup: 8, atomRank: 2)
!5364 = !DILocation(line: 2005, column: 61, scope: !5321)
!5365 = !DILocation(line: 2005, column: 58, scope: !5321)
!5366 = !DILocation(line: 2005, column: 56, scope: !5321)
!5367 = !DILocation(line: 2005, column: 71, scope: !5321)
!5368 = !DILocation(line: 2005, column: 41, scope: !5321)
!5369 = !DILocation(line: 2005, column: 78, scope: !5321, atomGroup: 9, atomRank: 2)
!5370 = !DILocation(line: 2008, column: 23, scope: !5321)
!5371 = !DILocation(line: 2008, column: 17, scope: !5321, atomGroup: 10, atomRank: 2)
!5372 = !DILocation(line: 2009, column: 57, scope: !5321)
!5373 = !DILocation(line: 2009, column: 57, scope: !5321, atomGroup: 11, atomRank: 2)
!5374 = !DILocation(line: 2011, column: 17, scope: !5329)
!5375 = !DILocation(line: 2011, column: 37, scope: !5329, atomGroup: 12, atomRank: 1)
!5376 = distinct !DIAssignID()
!5377 = !DILocation(line: 2011, column: 37, scope: !5329)
!5378 = distinct !DIAssignID()
!5379 = distinct !DIAssignID()
!5380 = distinct !DIAssignID()
!5381 = !DILocation(line: 2011, column: 35, scope: !5329)
!5382 = !DILocation(line: 2011, column: 73, scope: !5329, atomGroup: 12, atomRank: 1)
!5383 = distinct !DIAssignID()
!5384 = !DILocation(line: 2011, column: 73, scope: !5329)
!5385 = distinct !DIAssignID()
!5386 = distinct !DIAssignID()
!5387 = distinct !DIAssignID()
!5388 = !DILocation(line: 2011, column: 35, scope: !5329, atomGroup: 12, atomRank: 1)
!5389 = distinct !DIAssignID()
!5390 = !DILocation(line: 2011, column: 120, scope: !5329)
!5391 = !DILocation(line: 2011, column: 120, scope: !5329, atomGroup: 12, atomRank: 3)
!5392 = !DILocation(line: 2011, column: 114, scope: !5329, atomGroup: 12, atomRank: 2)
!5393 = distinct !DIAssignID()
!5394 = distinct !DIAssignID()
!5395 = distinct !DIAssignID()
!5396 = distinct !DIAssignID()
!5397 = distinct !DIAssignID()
!5398 = distinct !DIAssignID()
!5399 = distinct !DIAssignID()
!5400 = !DILocation(line: 2013, column: 27, scope: !5401)
!5401 = distinct !DILexicalBlock(scope: !5329, file: !2, line: 2013, column: 21)
!5402 = !DILocation(line: 2013, column: 33, scope: !5401)
!5403 = !DILocation(line: 2013, column: 33, scope: !5401, atomGroup: 13, atomRank: 2)
!5404 = !DILocation(line: 0, scope: !5401)
!5405 = !DILocation(line: 2018, column: 17, scope: !5329)
!5406 = !DILocation(line: 2019, column: 35, scope: !5329, atomGroup: 14, atomRank: 3)
!5407 = !DILocation(line: 2019, column: 35, scope: !5329, atomGroup: 14, atomRank: 2)
!5408 = !DILocation(line: 2019, column: 33, scope: !5329, atomGroup: 14, atomRank: 1)
!5409 = !DILocation(line: 2020, column: 62, scope: !5329)
!5410 = !DILocation(line: 2020, column: 56, scope: !5329)
!5411 = !DILocation(line: 2020, column: 17, scope: !5329)
!5412 = !DILocation(line: 2021, column: 39, scope: !5329)
!5413 = !DILocation(line: 2021, column: 38, scope: !5329)
!5414 = !DILocation(line: 2021, column: 61, scope: !5329)
!5415 = !DILocation(line: 2021, column: 55, scope: !5329)
!5416 = !DILocation(line: 2021, column: 17, scope: !5329)
!5417 = !DILocation(line: 2022, column: 36, scope: !5329)
!5418 = !DILocation(line: 2022, column: 35, scope: !5329)
!5419 = !DILocation(line: 2022, column: 58, scope: !5329)
!5420 = !DILocation(line: 2022, column: 52, scope: !5329)
!5421 = !DILocation(line: 2022, column: 17, scope: !5329)
!5422 = !DILocation(line: 2023, column: 27, scope: !5423)
!5423 = distinct !DILexicalBlock(scope: !5329, file: !2, line: 2023, column: 21)
!5424 = !DILocation(line: 2023, column: 33, scope: !5423)
!5425 = !DILocation(line: 2023, column: 33, scope: !5423, atomGroup: 15, atomRank: 2)
!5426 = !DILocation(line: 2023, column: 33, scope: !5423, atomGroup: 15, atomRank: 1)
!5427 = !DILocation(line: 2024, column: 39, scope: !5428)
!5428 = distinct !DILexicalBlock(scope: !5423, file: !2, line: 2023, column: 41)
!5429 = !DILocation(line: 2024, column: 38, scope: !5428)
!5430 = !DILocation(line: 2024, column: 21, scope: !5428)
!5431 = !DILocation(line: 2025, column: 17, scope: !5428)
!5432 = !DILocation(line: 2026, column: 27, scope: !5433)
!5433 = distinct !DILexicalBlock(scope: !5329, file: !2, line: 2026, column: 21)
!5434 = !DILocation(line: 2026, column: 33, scope: !5433)
!5435 = !DILocation(line: 2026, column: 33, scope: !5433, atomGroup: 16, atomRank: 2)
!5436 = !DILocation(line: 2026, column: 33, scope: !5433, atomGroup: 16, atomRank: 1)
!5437 = !DILocation(line: 2027, column: 40, scope: !5438)
!5438 = distinct !DILexicalBlock(scope: !5433, file: !2, line: 2026, column: 38)
!5439 = !DILocation(line: 2027, column: 39, scope: !5438)
!5440 = !DILocation(line: 2027, column: 21, scope: !5438)
!5441 = !DILocation(line: 2028, column: 17, scope: !5438)
!5442 = !DILocation(line: 2029, column: 34, scope: !5329)
!5443 = !DILocation(line: 2029, column: 33, scope: !5329)
!5444 = !DILocation(line: 2029, column: 17, scope: !5329)
!5445 = !DILocation(line: 2030, column: 34, scope: !5329)
!5446 = !DILocation(line: 2030, column: 33, scope: !5329)
!5447 = !DILocation(line: 0, scope: !3882, inlinedAt: !5448)
!5448 = distinct !DILocation(line: 2030, column: 17, scope: !5329)
!5449 = !DILocation(line: 1449, column: 14, scope: !3892, inlinedAt: !5448, atomGroup: 1, atomRank: 2)
!5450 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !5448)
!5451 = !DILocation(line: 1449, column: 19, scope: !3892, inlinedAt: !5448, atomGroup: 1, atomRank: 1)
!5452 = !DILocation(line: 1450, column: 23, scope: !3896, inlinedAt: !5448, atomGroup: 5, atomRank: 2)
!5453 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !5448, atomGroup: 5, atomRank: 1)
!5454 = !DILocation(line: 1450, column: 54, scope: !3896, inlinedAt: !5448)
!5455 = !DILocation(line: 1450, column: 56, scope: !3896, inlinedAt: !5448, atomGroup: 6, atomRank: 2)
!5456 = !DILocation(line: 1450, column: 38, scope: !3896, inlinedAt: !5448, atomGroup: 6, atomRank: 1)
!5457 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !5448)
!5458 = !DILocation(line: 1450, column: 18, scope: !3896, inlinedAt: !5448, atomGroup: 4, atomRank: 2)
!5459 = !DILocation(line: 1451, column: 9, scope: !3896, inlinedAt: !5448)
!5460 = !DILocation(line: 1453, column: 5, scope: !3896, inlinedAt: !5448)
!5461 = !DILocation(line: 2031, column: 13, scope: !5321)
!5462 = !DILocation(line: 2032, column: 9, scope: !5321)
!5463 = !DILocation(line: 2034, column: 10, scope: !5464)
!5464 = distinct !DILexicalBlock(scope: !5303, file: !2, line: 2034, column: 9)
!5465 = !DILocation(line: 2034, column: 25, scope: !5464, atomGroup: 17, atomRank: 2)
!5466 = !DILocation(line: 2034, column: 25, scope: !5464, atomGroup: 17, atomRank: 1)
!5467 = !DILocation(line: 2035, column: 19, scope: !5468)
!5468 = distinct !DILexicalBlock(scope: !5469, file: !2, line: 2035, column: 13)
!5469 = distinct !DILexicalBlock(scope: !5464, file: !2, line: 2034, column: 31)
!5470 = !DILocation(line: 2035, column: 19, scope: !5468, atomGroup: 18, atomRank: 2)
!5471 = !DILocation(line: 2035, column: 19, scope: !5468, atomGroup: 18, atomRank: 1)
!5472 = !DILocation(line: 2036, column: 23, scope: !5473)
!5473 = distinct !DILexicalBlock(scope: !5474, file: !2, line: 2036, column: 17)
!5474 = distinct !DILexicalBlock(scope: !5468, file: !2, line: 2035, column: 28)
!5475 = !DILocation(line: 2036, column: 23, scope: !5473, atomGroup: 19, atomRank: 2)
!5476 = !DILocation(line: 0, scope: !5473)
!5477 = !DILocation(line: 2036, column: 23, scope: !5473, atomGroup: 19, atomRank: 1)
!5478 = !DILocation(line: 2037, column: 17, scope: !5479)
!5479 = distinct !DILexicalBlock(scope: !5473, file: !2, line: 2036, column: 32)
!5480 = !DILocation(line: 2038, column: 13, scope: !5479)
!5481 = !DILocation(line: 2039, column: 17, scope: !5482)
!5482 = distinct !DILexicalBlock(scope: !5473, file: !2, line: 2038, column: 20)
!5483 = !DILocation(line: 2042, column: 19, scope: !5484)
!5484 = distinct !DILexicalBlock(scope: !5469, file: !2, line: 2042, column: 13)
!5485 = !DILocation(line: 2042, column: 19, scope: !5484, atomGroup: 20, atomRank: 2)
!5486 = !DILocation(line: 2042, column: 19, scope: !5484, atomGroup: 20, atomRank: 1)
!5487 = !DILocation(line: 2043, column: 30, scope: !5488)
!5488 = distinct !DILexicalBlock(scope: !5484, file: !2, line: 2042, column: 28)
!5489 = !DILocation(line: 2043, column: 29, scope: !5488)
!5490 = !DILocation(line: 2043, column: 13, scope: !5488)
!5491 = !DILocation(line: 2044, column: 9, scope: !5488)
!5492 = !DILocation(line: 2045, column: 19, scope: !5493)
!5493 = distinct !DILexicalBlock(scope: !5469, file: !2, line: 2045, column: 13)
!5494 = !DILocation(line: 2045, column: 19, scope: !5493, atomGroup: 21, atomRank: 2)
!5495 = !DILocation(line: 2045, column: 19, scope: !5493, atomGroup: 21, atomRank: 1)
!5496 = !DILocation(line: 2046, column: 29, scope: !5497)
!5497 = distinct !DILexicalBlock(scope: !5493, file: !2, line: 2045, column: 28)
!5498 = !DILocation(line: 2046, column: 28, scope: !5497)
!5499 = !DILocation(line: 2046, column: 13, scope: !5497)
!5500 = !DILocation(line: 2047, column: 9, scope: !5497)
!5501 = !DILocation(line: 2048, column: 19, scope: !5502)
!5502 = distinct !DILexicalBlock(scope: !5469, file: !2, line: 2048, column: 13)
!5503 = !DILocation(line: 2048, column: 19, scope: !5502, atomGroup: 22, atomRank: 2)
!5504 = !DILocation(line: 2048, column: 19, scope: !5502, atomGroup: 22, atomRank: 1)
!5505 = !DILocation(line: 2049, column: 27, scope: !5506)
!5506 = distinct !DILexicalBlock(scope: !5502, file: !2, line: 2048, column: 28)
!5507 = !DILocation(line: 2049, column: 26, scope: !5506)
!5508 = !DILocation(line: 2049, column: 13, scope: !5506)
!5509 = !DILocation(line: 2050, column: 29, scope: !5506, atomGroup: 23, atomRank: 1)
!5510 = !DILocation(line: 2051, column: 9, scope: !5506)
!5511 = !DILocation(line: 2051, column: 26, scope: !5512)
!5512 = distinct !DILexicalBlock(scope: !5502, file: !2, line: 2051, column: 20)
!5513 = !DILocation(line: 2051, column: 26, scope: !5512, atomGroup: 24, atomRank: 2)
!5514 = !DILocation(line: 2051, column: 26, scope: !5512, atomGroup: 24, atomRank: 1)
!5515 = !DILocation(line: 2052, column: 23, scope: !5516)
!5516 = distinct !DILexicalBlock(scope: !5517, file: !2, line: 2052, column: 17)
!5517 = distinct !DILexicalBlock(scope: !5512, file: !2, line: 2051, column: 35)
!5518 = !DILocation(line: 2052, column: 23, scope: !5516, atomGroup: 25, atomRank: 2)
!5519 = !DILocation(line: 2055, column: 27, scope: !5517)
!5520 = !DILocation(line: 2052, column: 23, scope: !5516, atomGroup: 25, atomRank: 1)
!5521 = !DILocation(line: 2053, column: 38, scope: !5522)
!5522 = distinct !DILexicalBlock(scope: !5516, file: !2, line: 2052, column: 32)
!5523 = !DILocation(line: 2053, column: 17, scope: !5522)
!5524 = !DILocation(line: 2054, column: 13, scope: !5522)
!5525 = !DILocation(line: 2055, column: 26, scope: !5517)
!5526 = !DILocation(line: 2055, column: 13, scope: !5517)
!5527 = !DILocation(line: 2056, column: 9, scope: !5517)
!5528 = !DILocation(line: 2058, column: 1, scope: !5303)
!5529 = !DILocation(line: 2058, column: 1, scope: !5303, atomGroup: 26, atomRank: 1)
!5530 = !DISubprogram(name: "EftPtcl_Create", scope: !2, file: !2, line: 1976, type: !4516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5531 = !DISubprogram(name: "EftPtcl_SetStartDelay", scope: !2, file: !2, line: 1983, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5532 = !DISubprogram(name: "EftPtcl_SetStopDelay", scope: !2, file: !2, line: 1984, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5533 = !DISubprogram(name: "EftPtcl_SetLinger", scope: !2, file: !2, line: 1985, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5534 = !DISubprogram(name: "EftPtcl_SetFront", scope: !2, file: !2, line: 1986, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5535 = !DISubprogram(name: "EftPtcl_SetFlag40", scope: !2, file: !2, line: 1987, type: !4525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5536 = !DISubprogram(name: "EftPtcl_SetType", scope: !2, file: !2, line: 1988, type: !4525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5537 = !DISubprogram(name: "EftPtcl_Warp", scope: !2, file: !2, line: 1980, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5538 = !DISubprogram(name: "EftPtcl_SetPos", scope: !2, file: !2, line: 1979, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5539 = !DISubprogram(name: "EftPtcl_SetSize", scope: !2, file: !2, line: 1982, type: !4520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5540 = !DISubprogram(name: "EftPtcl_SetDir", scope: !2, file: !2, line: 1981, type: !4528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5541 = !DISubprogram(name: "EftPtcl_Kill", scope: !2, file: !2, line: 1978, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5542 = !DISubprogram(name: "EftPtcl_Stop", scope: !2, file: !2, line: 1977, type: !1900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

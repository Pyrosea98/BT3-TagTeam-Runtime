; ModuleID = '/src/src/battle/btl_ai_cond.c'
source_filename = "/src/src/battle/btl_ai_cond.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.AiThRoll = type { i32, i32 }
%struct.AiThVec = type { float, float, float, float }
%struct.AiThRule = type { i16, [2 x i8], [8 x i8], [8 x i8], i8, [3 x i8], i8, [3 x i8] }
%struct.AiThWork = type { i32, i32, i32, i32, i32, i32, i32, [2 x i32], i32, %struct.AiThSeq, %struct.AiThRange, [88 x i8], %struct.AiThStatus, %struct.AiThPlan }
%struct.AiThSeq = type { i32, i32, i32, i32, i32, [8 x %struct.AiThSeqEntry], i32, i32, [3 x i32], i32, i32, i32, float, float, i32, i32, i32, i32, i32, [2 x i32] }
%struct.AiThSeqEntry = type { i32, i8 }
%struct.AiThRange = type { [5 x float], [404 x i8] }
%struct.AiThStatus = type { i64, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.AiThPlan = type { i32, i32, i32, i32, i32, [8 x %struct.AiThRoll], i32, [14 x i8], [3 x i8], [4 x [14 x i8]], [3 x i8], i32, i8, i8, i8, i8, [14 x i32], [14 x [6 x i32]], i32 }

@gBtlAi = external local_unnamed_addr global i32, align 4
@gPortTarget = external local_unnamed_addr global [0 x i32], align 4
@__const.BtlAiCond_React.guard = private unnamed_addr constant [5 x i32] [i32 20, i32 40, i32 60, i32 80, i32 95], align 16
@__const.BtlAiCond_React.evade = private unnamed_addr constant [5 x i32] [i32 10, i32 20, i32 30, i32 40, i32 50], align 16
@__const.BtlAiCond_React.blastA = private unnamed_addr constant [5 x i32] [i32 0, i32 4, i32 8, i32 12, i32 15], align 16
@__const.BtlAiCond_React.blastB = private unnamed_addr constant [5 x i32] [i32 0, i32 3, i32 5, i32 8, i32 10], align 16
@__const.BtlAiCond_React.blastC = private unnamed_addr constant [5 x i32] [i32 0, i32 2, i32 3, i32 4, i32 5], align 16
@__const.BtlAiCond_React40000.tbl = private unnamed_addr constant [5 x i32] [i32 40, i32 55, i32 70, i32 85, i32 95], align 16
@D_002EDA70 = external local_unnamed_addr global [0 x i32], align 4
@D_002EDC70 = external local_unnamed_addr global [0 x i8], align 1
@__const.AiThink_FindWeightColumn.count = private unnamed_addr constant [6 x i32] [i32 8, i32 8, i32 4, i32 8, i32 4, i32 8], align 16
@D_002EDCE0 = external global [0 x i8], align 1
@D_002EDD50 = external global [0 x i8], align 1
@D_002EDDD8 = external global [0 x i8], align 1
@D_002EDE10 = external local_unnamed_addr global [0 x i8], align 1
@D_002EDEB0 = external local_unnamed_addr global [0 x i8], align 1
@D_002EDEE8 = external local_unnamed_addr global [0 x i8], align 1
@D_002EDDC0 = external local_unnamed_addr global [0 x i8], align 1
@D_002C4768 = external local_unnamed_addr global [0 x i32], align 4
@__const.AiThink_Think.next = private unnamed_addr constant [6 x i32] [i32 1, i32 2, i32 3, i32 5, i32 6, i32 7], align 16
@gCommonRes = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [24 x i8] c"tpChar->data.pparam_com\00", align 1, !dbg !0
@switch.table.AiThink_EvalRules = private unnamed_addr constant [18 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 14, i32 6, i32 14, i32 7, i32 8, i32 9, i32 10, i32 11, i32 14, i32 14, i32 12, i32 13], align 4
@switch.table.AiThink_EvalRules.1 = private unnamed_addr constant [10 x i32] [i32 0, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 1, i32 3, i32 2], align 4
@switch.table.AiThink_EvalRules.2 = private unnamed_addr constant [3 x i32] [i32 2048, i32 4096, i32 8192], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAi_NoteOpponent(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !483 {
    #dbg_value(ptr %0, !488, !DIExpression(), !506)
    #dbg_value(i32 %1, !489, !DIExpression(), !506)
  %3 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !507
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !508
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164, !dbg !509
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !510
    #dbg_value(ptr addrspace(271) %6, !490, !DIExpression(), !506)
  %7 = load i32, ptr %0, align 8, !dbg !511
  %8 = sext i32 %7 to i64, !dbg !512
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !512
  %10 = load i32, ptr %9, align 4, !dbg !512
  %11 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %10) #12, !dbg !513
    #dbg_value(i32 %11, !502, !DIExpression(), !506)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !514
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !515
    #dbg_value(ptr addrspace(271) %13, !503, !DIExpression(), !506)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 904, !dbg !516
  %15 = getelementptr inbounds i8, ptr addrspace(271) %14, i32 %11, !dbg !517
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !518
  %17 = sext i8 %16 to i32, !dbg !519
    #dbg_value(i32 %17, !505, !DIExpression(), !506)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !520
  store i32 %11, ptr addrspace(271) %18, align 8, !dbg !521
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !522
  store i32 %17, ptr addrspace(271) %19, align 4, !dbg !523
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !524
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !525
  %22 = or i32 %21, %1, !dbg !526
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !527
  ret void, !dbg !528
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !529 dso_local i32 @BtlCharApi_GetUnk974(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @BtlAiCond_False(ptr noundef readnone captures(none) %0, i8 noundef %1) local_unnamed_addr #3 !dbg !533 {
    #dbg_value(ptr %0, !537, !DIExpression(), !539)
    #dbg_value(i8 %1, !538, !DIExpression(), !539)
  ret i32 0, !dbg !540
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @BtlAiCond_True(ptr noundef readnone captures(none) %0, i8 noundef %1) local_unnamed_addr #3 !dbg !541 {
    #dbg_value(ptr %0, !543, !DIExpression(), !545)
    #dbg_value(i8 %1, !544, !DIExpression(), !545)
  ret i32 1, !dbg !546
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Percent(ptr noundef writeonly captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !547 {
    #dbg_value(ptr %0, !549, !DIExpression(), !554)
    #dbg_value(i8 %1, !550, !DIExpression(), !554)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !555
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !556
    #dbg_value(ptr addrspace(271) %4, !551, !DIExpression(), !554)
  %5 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !557
    #dbg_value(i32 %5, !553, !DIExpression(), !554)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !558
  store i32 %5, ptr addrspace(271) %6, align 4, !dbg !559
  %7 = zext i8 %1 to i32, !dbg !560
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !561
  store i32 %7, ptr addrspace(271) %8, align 4, !dbg !562
  %9 = icmp slt i32 %5, %7, !dbg !563
  %10 = zext i1 %9 to i32, !dbg !564
  ret i32 %10, !dbg !565
}

; Function Attrs: noimplicitfloat
declare !dbg !566 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Idle(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !570 {
    #dbg_value(ptr %0, !572, !DIExpression(), !574)
    #dbg_value(i8 %1, !573, !DIExpression(), !574)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !575
  %4 = load i32, ptr %3, align 4, !dbg !575
  %5 = icmp eq i32 %4, 0, !dbg !576
  %6 = zext i1 %5 to i32, !dbg !577
  ret i32 %6, !dbg !578
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_LevelAtLeast(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !579 {
    #dbg_value(ptr %0, !581, !DIExpression(), !583)
    #dbg_value(i8 %1, !582, !DIExpression(), !583)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !584
  %4 = load i32, ptr %3, align 8, !dbg !584
  %5 = zext i8 %1 to i32, !dbg !586
  %6 = icmp sge i32 %4, %5, !dbg !587
  %7 = zext i1 %6 to i32, !dbg !583
  ret i32 %7, !dbg !588
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_LevelBelow(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !589 {
    #dbg_value(ptr %0, !591, !DIExpression(), !593)
    #dbg_value(i8 %1, !592, !DIExpression(), !593)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !594
  %4 = load i32, ptr %3, align 8, !dbg !594
  %5 = zext i8 %1 to i32, !dbg !595
  %6 = icmp slt i32 %4, %5, !dbg !596
  %7 = zext i1 %6 to i32, !dbg !597
  ret i32 %7, !dbg !598
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Status4(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !599 {
    #dbg_value(ptr %0, !601, !DIExpression(), !603)
    #dbg_value(i8 %1, !602, !DIExpression(), !603)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !604
  %4 = load i64, ptr %3, align 8, !dbg !605
  %5 = trunc i64 %4 to i32, !dbg !606
  %6 = lshr i32 %5, 4, !dbg !606
  %7 = and i32 %6, 1, !dbg !607
  %8 = zext i8 %1 to i32, !dbg !608
  %9 = icmp eq i32 %7, %8, !dbg !609
  %10 = zext i1 %9 to i32, !dbg !610
  ret i32 %10, !dbg !611
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_GaugeAPercent(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !612 {
    #dbg_value(ptr %0, !614, !DIExpression(), !616)
    #dbg_value(i8 %1, !615, !DIExpression(), !616)
  %3 = load i32, ptr %0, align 8, !dbg !617
  %4 = tail call i32 @BtlSide_GetKi(i32 noundef %3) #12, !dbg !619
  %5 = sitofp i32 %4 to float, !dbg !620
  %6 = fdiv float %5, 1.000000e+05, !dbg !621
  %7 = fmul float %6, 1.000000e+02, !dbg !622
  %8 = uitofp i8 %1 to float, !dbg !623
  %9 = fcmp oge float %7, %8, !dbg !624
  %10 = zext i1 %9 to i32, !dbg !616
  ret i32 %10, !dbg !625
}

; Function Attrs: noimplicitfloat
declare !dbg !626 dso_local i32 @BtlSide_GetKi(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_GaugeBStock(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !627 {
    #dbg_value(ptr %0, !629, !DIExpression(), !631)
    #dbg_value(i8 %1, !630, !DIExpression(), !631)
  %3 = load i32, ptr %0, align 8, !dbg !632
  %4 = tail call i32 @BtlSide_GetBlast(i32 noundef %3) #12, !dbg !634
  %5 = sdiv i32 %4, 100000, !dbg !635
  %6 = zext i8 %1 to i32, !dbg !636
  %7 = icmp sge i32 %5, %6, !dbg !637
  %8 = zext i1 %7 to i32, !dbg !631
  ret i32 %8, !dbg !638
}

; Function Attrs: noimplicitfloat
declare !dbg !639 dso_local i32 @BtlSide_GetBlast(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Flag6(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !640 {
    #dbg_value(ptr %0, !642, !DIExpression(), !644)
    #dbg_value(i8 %1, !643, !DIExpression(), !644)
    #dbg_value(ptr %0, !645, !DIExpression(), !649)
    #dbg_value(i8 %1, !648, !DIExpression(), !649)
  %3 = load i32, ptr %0, align 8, !dbg !651
  %4 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %3) #12, !dbg !652
  %5 = zext i8 %1 to i32, !dbg !653
  %6 = icmp eq i32 %4, %5, !dbg !654
  %7 = zext i1 %6 to i32, !dbg !655
  ret i32 %7, !dbg !656
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Status6(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !657 {
    #dbg_value(ptr %0, !659, !DIExpression(), !661)
    #dbg_value(i8 %1, !660, !DIExpression(), !661)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !662
  %4 = load i64, ptr %3, align 8, !dbg !663
  %5 = trunc i64 %4 to i32, !dbg !664
  %6 = lshr i32 %5, 6, !dbg !664
  %7 = and i32 %6, 1, !dbg !665
  %8 = zext i8 %1 to i32, !dbg !666
  %9 = icmp eq i32 %7, %8, !dbg !667
  %10 = zext i1 %9 to i32, !dbg !668
  ret i32 %10, !dbg !669
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Unk11(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !670 {
    #dbg_value(ptr %0, !672, !DIExpression(), !675)
    #dbg_value(i8 %1, !673, !DIExpression(), !675)
  %3 = tail call i32 @BtlChar_IsStage4Or27() #12, !dbg !676
  %4 = icmp eq i32 %3, 0, !dbg !678
  br i1 %4, label %10, label %5, !dbg !679

5:                                                ; preds = %2
  %6 = load i32, ptr %0, align 8, !dbg !680
  %7 = tail call i32 @BtlCharApi_TestPoseBit80(i32 noundef %6, i32 noundef 1) #12, !dbg !682
  %8 = icmp eq i32 %7, 0, !dbg !683
  %9 = zext i1 %8 to i32, !dbg !684
    #dbg_value(i32 %9, !674, !DIExpression(), !675)
  br label %10

10:                                               ; preds = %2, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %2 ], !dbg !685
    #dbg_value(i32 %11, !674, !DIExpression(), !675)
  %12 = zext i8 %1 to i32, !dbg !686
  %13 = icmp eq i32 %11, %12, !dbg !687
  %14 = zext i1 %13 to i32, !dbg !688
  ret i32 %14, !dbg !689
}

; Function Attrs: noimplicitfloat
declare !dbg !690 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local i32 @BtlCharApi_TestPoseBit80(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Unk12(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !694 {
    #dbg_value(ptr %0, !696, !DIExpression(), !698)
    #dbg_value(i8 %1, !697, !DIExpression(), !698)
  %3 = load i32, ptr %0, align 8, !dbg !699
  %4 = tail call i32 @BtlCharApi_TestOppSkillFlags(i32 noundef %3) #12, !dbg !700
  %5 = zext i8 %1 to i32, !dbg !701
  %6 = icmp eq i32 %4, %5, !dbg !702
  %7 = zext i1 %6 to i32, !dbg !703
  ret i32 %7, !dbg !704
}

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local i32 @BtlCharApi_TestOppSkillFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Plan8Is2(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !706 {
    #dbg_value(ptr %0, !708, !DIExpression(), !710)
    #dbg_value(i8 %1, !709, !DIExpression(), !710)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 752, !dbg !711
  %4 = load i32, ptr %3, align 8, !dbg !711
  %5 = icmp eq i32 %4, 2, !dbg !712
  %6 = zext i1 %5 to i8, !dbg !713
  %7 = icmp eq i8 %1, %6, !dbg !713
  %8 = zext i1 %7 to i32, !dbg !714
  ret i32 %8, !dbg !715
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_WorkBit0(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !716 {
    #dbg_value(ptr %0, !718, !DIExpression(), !720)
    #dbg_value(i8 %1, !719, !DIExpression(), !720)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !721
  %4 = load i32, ptr %3, align 4, !dbg !721
  %5 = and i32 %4, 1, !dbg !722
  %6 = zext i8 %1 to i32, !dbg !723
  %7 = icmp eq i32 %5, %6, !dbg !724
  %8 = zext i1 %7 to i32, !dbg !725
  ret i32 %8, !dbg !726
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_WorkBit1(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !727 {
    #dbg_value(ptr %0, !729, !DIExpression(), !731)
    #dbg_value(i8 %1, !730, !DIExpression(), !731)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !732
  %4 = load i32, ptr %3, align 4, !dbg !732
  %5 = lshr i32 %4, 1, !dbg !733
  %6 = and i32 %5, 1, !dbg !734
  %7 = zext i8 %1 to i32, !dbg !735
  %8 = icmp eq i32 %6, %7, !dbg !736
  %9 = zext i1 %8 to i32, !dbg !737
  ret i32 %9, !dbg !738
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_WorkBit2(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !739 {
    #dbg_value(ptr %0, !741, !DIExpression(), !743)
    #dbg_value(i8 %1, !742, !DIExpression(), !743)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !744
  %4 = load i32, ptr %3, align 4, !dbg !744
  %5 = lshr i32 %4, 2, !dbg !745
  %6 = and i32 %5, 1, !dbg !746
  %7 = zext i8 %1 to i32, !dbg !747
  %8 = icmp eq i32 %6, %7, !dbg !748
  %9 = zext i1 %8 to i32, !dbg !749
  ret i32 %9, !dbg !750
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local noundef i32 @BtlAiCond_SetPlan54(ptr noundef writeonly captures(none) initializes((828, 832)) %0, i8 noundef %1) local_unnamed_addr #5 !dbg !751 {
    #dbg_value(ptr %0, !753, !DIExpression(), !755)
    #dbg_value(i8 %1, !754, !DIExpression(), !755)
  %3 = zext i8 %1 to i32, !dbg !756
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 828, !dbg !757
  store i32 %3, ptr %4, align 4, !dbg !758
  ret i32 1, !dbg !759
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_SeqFlag2(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #6 !dbg !760 {
    #dbg_value(ptr %0, !762, !DIExpression(), !789)
    #dbg_value(i8 %1, !763, !DIExpression(), !789)
    #dbg_value(ptr addrspace(271) poison, !764, !DIExpression(), !789)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !790
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !791
    #dbg_value(ptr addrspace(271) %4, !787, !DIExpression(), !789)
    #dbg_value(ptr addrspace(271) poison, !788, !DIExpression(), !789)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !792
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !792
  %7 = icmp eq i32 %6, 0, !dbg !794
  br i1 %7, label %25, label %8, !dbg !795

8:                                                ; preds = %2
  %9 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !796
    #dbg_value(ptr addrspace(271) %9, !764, !DIExpression(), !789)
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !797
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 164, !dbg !798
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !799
    #dbg_value(ptr addrspace(271) %12, !788, !DIExpression(), !789)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 648, !dbg !800
  %14 = shl i32 %6, 3, !dbg !801
  %15 = getelementptr inbounds i8, ptr addrspace(271) %4, i32 %14, !dbg !802
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !802
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !803
  %18 = getelementptr inbounds nuw i16, ptr addrspace(271) %13, i32 %17, !dbg !804
  %19 = load i16, ptr addrspace(271) %18, align 2, !dbg !804
  %20 = lshr i16 %19, 2, !dbg !805
  %21 = and i16 %20, 1, !dbg !806
  %22 = zext i8 %1 to i16, !dbg !807
  %23 = icmp eq i16 %21, %22, !dbg !807
  %24 = zext i1 %23 to i32, !dbg !808
  br label %25, !dbg !809

25:                                               ; preds = %2, %8
  %26 = phi i32 [ %24, %8 ], [ 0, %2 ], !dbg !789
  ret i32 %26, !dbg !810
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_LevelBelowDummy(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #4 !dbg !811 {
    #dbg_value(ptr %0, !813, !DIExpression(), !815)
    #dbg_value(i8 %1, !814, !DIExpression(), !815)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !816
  %4 = load i32, ptr %3, align 8, !dbg !816
  %5 = icmp slt i32 %4, -1, !dbg !817
  %6 = zext i1 %5 to i8, !dbg !818
  %7 = icmp eq i8 %1, %6, !dbg !818
  %8 = zext i1 %7 to i32, !dbg !819
  ret i32 %8, !dbg !820
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_GuardRoll(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !821 {
    #dbg_value(ptr %0, !825, !DIExpression(), !829)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !830
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !831
    #dbg_value(ptr addrspace(271) %3, !826, !DIExpression(), !829)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !832
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !833
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !834
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !834
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 904, !dbg !835
  %9 = load i32, ptr %0, align 8, !dbg !836
  %10 = sext i32 %9 to i64, !dbg !837
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !837
  %12 = load i32, ptr %11, align 4, !dbg !837
  %13 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %12) #12, !dbg !838
  %14 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %13, !dbg !832
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !839
    #dbg_value(i8 %15, !827, !DIExpression(), !829)
  %16 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !840
    #dbg_value(i32 %16, !828, !DIExpression(), !829)
  %17 = sext i8 %15 to i32, !dbg !841
  %18 = add nsw i32 %17, -8, !dbg !843
  %19 = icmp ult i32 %18, -7, !dbg !843
  %20 = add i8 %15, -24, !dbg !844
  %21 = icmp ult i8 %20, -2, !dbg !844
  %22 = select i1 %19, i1 %21, i1 false, !dbg !844
  br i1 %22, label %33, label %23, !dbg !844

23:                                               ; preds = %1
  %24 = load i64, ptr addrspace(271) %3, align 8, !dbg !845
  %25 = and i64 %24, 16777216, !dbg !847
  %26 = icmp ne i64 %25, 0, !dbg !848
  %27 = icmp slt i32 %16, 25
  %28 = select i1 %26, i1 true, i1 %27, !dbg !849
  br i1 %28, label %33, label %29, !dbg !849

29:                                               ; preds = %23
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !850
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !851
  %32 = and i32 %31, -65537, !dbg !852
  store i32 %32, ptr addrspace(271) %30, align 4, !dbg !853
  br label %33, !dbg !854

33:                                               ; preds = %23, %1, %29
  %34 = phi i32 [ 1, %29 ], [ 0, %1 ], [ 0, %23 ], !dbg !829
  ret i32 %34, !dbg !855
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_React(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !856 {
    #dbg_value(ptr %0, !858, !DIExpression(), !870)
    #dbg_value(i8 %1, !859, !DIExpression(), !870)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !871
    #dbg_value(i32 poison, !866, !DIExpression(), !870)
  %4 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !872
    #dbg_value(i32 %4, !867, !DIExpression(), !870)
  %5 = load i32, ptr %0, align 8, !dbg !873
  %6 = sext i32 %5 to i64, !dbg !874
  %7 = getelementptr inbounds i32, ptr @gPortTarget, i64 %6, !dbg !874
  %8 = load i32, ptr %7, align 4, !dbg !874
  %9 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %8) #12, !dbg !875
    #dbg_value(i32 %9, !868, !DIExpression(), !870)
  switch i8 %1, label %147 [
    i8 0, label %10
    i8 1, label %64
    i8 2, label %67
    i8 3, label %90
  ], !dbg !876

10:                                               ; preds = %2
    #dbg_value(ptr %0, !488, !DIExpression(), !877)
    #dbg_value(i32 65536, !489, !DIExpression(), !877)
  %11 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !880
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !881
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 164, !dbg !882
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !883
    #dbg_value(ptr addrspace(271) %14, !490, !DIExpression(), !877)
  %15 = load i32, ptr %0, align 8, !dbg !884
  %16 = sext i32 %15 to i64, !dbg !885
  %17 = getelementptr inbounds i32, ptr @gPortTarget, i64 %16, !dbg !885
  %18 = load i32, ptr %17, align 4, !dbg !885
  %19 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %18) #12, !dbg !886
    #dbg_value(i32 %19, !502, !DIExpression(), !877)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !887
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !888
    #dbg_value(ptr addrspace(271) %21, !503, !DIExpression(), !877)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 904, !dbg !889
  %23 = getelementptr inbounds i8, ptr addrspace(271) %22, i32 %19, !dbg !890
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !891
  %25 = sext i8 %24 to i32, !dbg !892
    #dbg_value(i32 %25, !505, !DIExpression(), !877)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !893
  store i32 %19, ptr addrspace(271) %26, align 8, !dbg !894
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !895
  store i32 %25, ptr addrspace(271) %27, align 4, !dbg !896
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 20, !dbg !897
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !898
  %30 = or i32 %29, 65536, !dbg !899
  store i32 %30, ptr addrspace(271) %28, align 4, !dbg !900
  %31 = load i32, ptr %0, align 8, !dbg !901
  %32 = tail call i32 @BtlCharApi_GetPromptButtons(i32 noundef %31) #12, !dbg !903
  %33 = and i32 %32, 4, !dbg !904
  %34 = icmp eq i32 %33, 0, !dbg !905
  br i1 %34, label %64, label %35, !dbg !906

35:                                               ; preds = %10
    #dbg_value(ptr %0, !825, !DIExpression(), !907)
    #dbg_value(ptr addrspace(271) %21, !826, !DIExpression(), !907)
  %36 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !910
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 8, !dbg !911
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 164, !dbg !912
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !912
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 904, !dbg !913
  %41 = load i32, ptr %0, align 8, !dbg !914
  %42 = sext i32 %41 to i64, !dbg !915
  %43 = getelementptr inbounds i32, ptr @gPortTarget, i64 %42, !dbg !915
  %44 = load i32, ptr %43, align 4, !dbg !915
  %45 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %44) #12, !dbg !916
  %46 = getelementptr inbounds i8, ptr addrspace(271) %40, i32 %45, !dbg !910
  %47 = load i8, ptr addrspace(271) %46, align 1, !dbg !917
    #dbg_value(i8 %47, !827, !DIExpression(), !907)
  %48 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !918
    #dbg_value(i32 %48, !828, !DIExpression(), !907)
  %49 = sext i8 %47 to i32, !dbg !919
  %50 = add nsw i32 %49, -8, !dbg !920
  %51 = icmp ult i32 %50, -7, !dbg !920
  %52 = add i8 %47, -24, !dbg !921
  %53 = icmp ult i8 %52, -2, !dbg !921
  %54 = select i1 %51, i1 %53, i1 false, !dbg !921
  br i1 %54, label %147, label %55, !dbg !921

55:                                               ; preds = %35
  %56 = load i64, ptr addrspace(271) %21, align 8, !dbg !922
  %57 = and i64 %56, 16777216, !dbg !923
  %58 = icmp ne i64 %57, 0, !dbg !924
  %59 = icmp slt i32 %48, 25
  %60 = select i1 %58, i1 true, i1 %59, !dbg !925
  br i1 %60, label %147, label %61, !dbg !925

61:                                               ; preds = %55
  %62 = load i32, ptr addrspace(271) %28, align 4, !dbg !926
  %63 = and i32 %62, -65537, !dbg !927
  store i32 %63, ptr addrspace(271) %28, align 4, !dbg !928
  br label %147, !dbg !929

64:                                               ; preds = %10, %2
  %65 = load i32, ptr %3, align 8, !dbg !930
  %66 = icmp slt i32 %65, 0, !dbg !931
  br i1 %66, label %143, label %136, !dbg !932

67:                                               ; preds = %2
    #dbg_value(ptr %0, !488, !DIExpression(), !933)
    #dbg_value(i32 524288, !489, !DIExpression(), !933)
  %68 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !935
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 8, !dbg !936
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 164, !dbg !937
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !938
    #dbg_value(ptr addrspace(271) %71, !490, !DIExpression(), !933)
  %72 = load i32, ptr %0, align 8, !dbg !939
  %73 = sext i32 %72 to i64, !dbg !940
  %74 = getelementptr inbounds i32, ptr @gPortTarget, i64 %73, !dbg !940
  %75 = load i32, ptr %74, align 4, !dbg !940
  %76 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %75) #12, !dbg !941
    #dbg_value(i32 %76, !502, !DIExpression(), !933)
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !942
  %78 = addrspacecast ptr %77 to ptr addrspace(271), !dbg !943
    #dbg_value(ptr addrspace(271) %78, !503, !DIExpression(), !933)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 904, !dbg !944
  %80 = getelementptr inbounds i8, ptr addrspace(271) %79, i32 %76, !dbg !945
  %81 = load i8, ptr addrspace(271) %80, align 1, !dbg !946
  %82 = sext i8 %81 to i32, !dbg !947
    #dbg_value(i32 %82, !505, !DIExpression(), !933)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 16, !dbg !948
  store i32 %76, ptr addrspace(271) %83, align 8, !dbg !949
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 12, !dbg !950
  store i32 %82, ptr addrspace(271) %84, align 4, !dbg !951
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 20, !dbg !952
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !953
  %87 = or i32 %86, 524288, !dbg !954
  store i32 %87, ptr addrspace(271) %85, align 4, !dbg !955
  %88 = load i32, ptr %3, align 8, !dbg !956
  %89 = icmp slt i32 %88, 0, !dbg !957
  br i1 %89, label %143, label %136, !dbg !958

90:                                               ; preds = %2
    #dbg_value(ptr %0, !488, !DIExpression(), !959)
    #dbg_value(i32 1048576, !489, !DIExpression(), !959)
  %91 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !961
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 8, !dbg !962
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 164, !dbg !963
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !964
    #dbg_value(ptr addrspace(271) %94, !490, !DIExpression(), !959)
  %95 = load i32, ptr %0, align 8, !dbg !965
  %96 = sext i32 %95 to i64, !dbg !966
  %97 = getelementptr inbounds i32, ptr @gPortTarget, i64 %96, !dbg !966
  %98 = load i32, ptr %97, align 4, !dbg !966
  %99 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %98) #12, !dbg !967
    #dbg_value(i32 %99, !502, !DIExpression(), !959)
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !968
  %101 = addrspacecast ptr %100 to ptr addrspace(271), !dbg !969
    #dbg_value(ptr addrspace(271) %101, !503, !DIExpression(), !959)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 904, !dbg !970
  %103 = getelementptr inbounds i8, ptr addrspace(271) %102, i32 %99, !dbg !971
  %104 = load i8, ptr addrspace(271) %103, align 1, !dbg !972
  %105 = sext i8 %104 to i32, !dbg !973
    #dbg_value(i32 %105, !505, !DIExpression(), !959)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 16, !dbg !974
  store i32 %99, ptr addrspace(271) %106, align 8, !dbg !975
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 12, !dbg !976
  store i32 %105, ptr addrspace(271) %107, align 4, !dbg !977
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 20, !dbg !978
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !979
  %110 = or i32 %109, 1048576, !dbg !980
  store i32 %110, ptr addrspace(271) %108, align 4, !dbg !981
  switch i32 %9, label %120 [
    i32 60, label %111
    i32 55, label %111
    i32 61, label %114
    i32 56, label %114
    i32 62, label %117
    i32 57, label %117
  ], !dbg !982

111:                                              ; preds = %90, %90
  %112 = load i32, ptr %3, align 8, !dbg !984
  %113 = icmp slt i32 %112, 0, !dbg !986
  br i1 %113, label %143, label %136, !dbg !987

114:                                              ; preds = %90, %90
  %115 = load i32, ptr %3, align 8, !dbg !988
  %116 = icmp slt i32 %115, 0, !dbg !991
  br i1 %116, label %143, label %136, !dbg !992

117:                                              ; preds = %90, %90
  %118 = load i32, ptr %3, align 8, !dbg !993
  %119 = icmp slt i32 %118, 0, !dbg !996
  br i1 %119, label %143, label %136, !dbg !997

120:                                              ; preds = %90
    #dbg_value(ptr %0, !488, !DIExpression(), !998)
    #dbg_value(i32 16, !489, !DIExpression(), !998)
  %121 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1001
  %122 = load ptr addrspace(271), ptr addrspace(271) %121, align 8, !dbg !1002
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 164, !dbg !1003
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !1004
    #dbg_value(ptr addrspace(271) %124, !490, !DIExpression(), !998)
  %125 = load i32, ptr %0, align 8, !dbg !1005
  %126 = sext i32 %125 to i64, !dbg !1006
  %127 = getelementptr inbounds i32, ptr @gPortTarget, i64 %126, !dbg !1006
  %128 = load i32, ptr %127, align 4, !dbg !1006
  %129 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %128) #12, !dbg !1007
    #dbg_value(i32 %129, !502, !DIExpression(), !998)
    #dbg_value(ptr addrspace(271) %101, !503, !DIExpression(), !998)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 904, !dbg !1008
  %131 = getelementptr inbounds i8, ptr addrspace(271) %130, i32 %129, !dbg !1009
  %132 = load i8, ptr addrspace(271) %131, align 1, !dbg !1010
  %133 = sext i8 %132 to i32, !dbg !1011
    #dbg_value(i32 %133, !505, !DIExpression(), !998)
  store i32 %129, ptr addrspace(271) %106, align 8, !dbg !1012
  store i32 %133, ptr addrspace(271) %107, align 4, !dbg !1013
  %134 = load i32, ptr addrspace(271) %108, align 4, !dbg !1014
  %135 = or i32 %134, 16, !dbg !1015
  store i32 %135, ptr addrspace(271) %108, align 4, !dbg !1016
  br label %147, !dbg !1017

136:                                              ; preds = %117, %114, %111, %67, %64
  %137 = phi i32 [ %115, %114 ], [ %112, %111 ], [ %88, %67 ], [ %65, %64 ], [ %118, %117 ]
  %138 = phi ptr [ @__const.BtlAiCond_React.blastB, %114 ], [ @__const.BtlAiCond_React.blastA, %111 ], [ @__const.BtlAiCond_React.evade, %67 ], [ @__const.BtlAiCond_React.guard, %64 ], [ @__const.BtlAiCond_React.blastC, %117 ]
  %139 = udiv i32 %137, 6, !dbg !1018
  %140 = zext nneg i32 %139 to i64, !dbg !1018
  %141 = getelementptr inbounds nuw i32, ptr %138, i64 %140, !dbg !1018
  %142 = load i32, ptr %141, align 4, !dbg !1018
  br label %143, !dbg !1019

143:                                              ; preds = %136, %117, %114, %111, %67, %64
  %144 = phi i32 [ 0, %114 ], [ 0, %64 ], [ 0, %67 ], [ 0, %111 ], [ 0, %117 ], [ %142, %136 ], !dbg !1018
    #dbg_value(i32 %144, !869, !DIExpression(), !870)
  %145 = icmp slt i32 %4, %144, !dbg !1019
  %146 = zext i1 %145 to i32, !dbg !1020
  br label %147, !dbg !1021

147:                                              ; preds = %61, %55, %35, %2, %143, %120
  %148 = phi i32 [ 0, %120 ], [ 0, %2 ], [ %146, %143 ], [ 1, %61 ], [ 0, %35 ], [ 0, %55 ], !dbg !870
  ret i32 %148, !dbg !1022
}

; Function Attrs: noimplicitfloat
declare !dbg !1023 dso_local i32 @BtlCharApi_GetPromptButtons(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_SeqReady(ptr noundef readnone captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1024 {
    #dbg_value(ptr %0, !1026, !DIExpression(), !1028)
    #dbg_value(i8 %1, !1027, !DIExpression(), !1028)
  %3 = tail call i32 @BtlSeq_GetState() #12, !dbg !1029
  %4 = icmp eq i32 %3, 2, !dbg !1030
  %5 = zext i1 %4 to i8, !dbg !1031
  %6 = icmp eq i8 %1, %5, !dbg !1031
  %7 = zext i1 %6 to i32, !dbg !1032
  ret i32 %7, !dbg !1033
}

; Function Attrs: noimplicitfloat
declare !dbg !1034 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Stage4Or27(ptr noundef readnone captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1035 {
    #dbg_value(ptr %0, !1037, !DIExpression(), !1039)
    #dbg_value(i8 %1, !1038, !DIExpression(), !1039)
  %3 = tail call i32 @BtlChar_IsStage4Or27() #12, !dbg !1040
  %4 = zext i8 %1 to i32, !dbg !1041
  %5 = icmp eq i32 %3, %4, !dbg !1042
  %6 = zext i1 %5 to i32, !dbg !1043
  ret i32 %6, !dbg !1044
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_React40000(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1045 {
    #dbg_assign(i1 poison, !1049, !DIExpression(), !1052, ptr @__const.BtlAiCond_React40000.tbl, !DIExpression(), !1053)
    #dbg_value(ptr %0, !1047, !DIExpression(), !1053)
    #dbg_value(i8 %1, !1048, !DIExpression(), !1053)
    #dbg_assign(i1 poison, !1049, !DIExpression(), !1054, ptr @__const.BtlAiCond_React40000.tbl, !DIExpression(), !1053)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1055
  %4 = load i32, ptr %3, align 8, !dbg !1055
  %5 = icmp slt i32 %4, 0, !dbg !1056
  br i1 %5, label %11, label %6, !dbg !1057

6:                                                ; preds = %2
  %7 = udiv i32 %4, 6, !dbg !1058
  %8 = zext nneg i32 %7 to i64, !dbg !1059
  %9 = getelementptr inbounds nuw i32, ptr @__const.BtlAiCond_React40000.tbl, i64 %8, !dbg !1059
  %10 = load i32, ptr %9, align 4, !dbg !1059
  br label %11, !dbg !1060

11:                                               ; preds = %2, %6
  %12 = phi i32 [ %10, %6 ], [ 0, %2 ], !dbg !1061
    #dbg_value(i32 %12, !1050, !DIExpression(), !1053)
  %13 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1062
    #dbg_value(i32 %13, !1051, !DIExpression(), !1053)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 724, !dbg !1063
  %15 = load i32, ptr %14, align 4, !dbg !1063
  %16 = and i32 %15, 262144, !dbg !1065
  %17 = icmp eq i32 %16, 0, !dbg !1066
  br i1 %17, label %18, label %41, !dbg !1067

18:                                               ; preds = %11
    #dbg_value(ptr %0, !488, !DIExpression(), !1068)
    #dbg_value(i32 262144, !489, !DIExpression(), !1068)
  %19 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1070
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !1071
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 164, !dbg !1072
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !1073
    #dbg_value(ptr addrspace(271) %22, !490, !DIExpression(), !1068)
  %23 = load i32, ptr %0, align 8, !dbg !1074
  %24 = sext i32 %23 to i64, !dbg !1075
  %25 = getelementptr inbounds i32, ptr @gPortTarget, i64 %24, !dbg !1075
  %26 = load i32, ptr %25, align 4, !dbg !1075
  %27 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %26) #12, !dbg !1076
    #dbg_value(i32 %27, !502, !DIExpression(), !1068)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1077
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !1078
    #dbg_value(ptr addrspace(271) %29, !503, !DIExpression(), !1068)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 904, !dbg !1079
  %31 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %27, !dbg !1080
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !1081
  %33 = sext i8 %32 to i32, !dbg !1082
    #dbg_value(i32 %33, !505, !DIExpression(), !1068)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !1083
  store i32 %27, ptr addrspace(271) %34, align 8, !dbg !1084
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !1085
  store i32 %33, ptr addrspace(271) %35, align 4, !dbg !1086
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 20, !dbg !1087
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1088
  %38 = or i32 %37, 262144, !dbg !1089
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !1090
  %39 = icmp slt i32 %13, %12, !dbg !1091
  %40 = zext i1 %39 to i32, !dbg !1092
  br label %41, !dbg !1093

41:                                               ; preds = %11, %18
  %42 = phi i32 [ %40, %18 ], [ 0, %11 ], !dbg !1053
  ret i32 %42, !dbg !1094
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Unk24(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1095 {
    #dbg_value(ptr %0, !1097, !DIExpression(), !1099)
    #dbg_value(i8 %1, !1098, !DIExpression(), !1099)
  %3 = load i32, ptr %0, align 8, !dbg !1100
  %4 = tail call i32 @BtlCharApi_HasBlastLimit(i32 noundef %3) #12, !dbg !1101
  %5 = zext i8 %1 to i32, !dbg !1102
  %6 = icmp eq i32 %4, %5, !dbg !1103
  %7 = zext i1 %6 to i32, !dbg !1104
  ret i32 %7, !dbg !1105
}

; Function Attrs: noimplicitfloat
declare !dbg !1106 dso_local i32 @BtlCharApi_HasBlastLimit(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Rate0(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1107 {
    #dbg_value(ptr %0, !1109, !DIExpression(), !1116)
    #dbg_value(i8 %1, !1110, !DIExpression(), !1116)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1117
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !1117
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1118
    #dbg_value(ptr addrspace(271) %5, !1111, !DIExpression(), !1116)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 256, !dbg !1119
    #dbg_value(ptr addrspace(271) %6, !1112, !DIExpression(), !1116)
  %7 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1120
    #dbg_value(i32 %7, !1113, !DIExpression(), !1116)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1121
  %9 = load i32, ptr %8, align 8, !dbg !1121
  %10 = load i8, ptr addrspace(271) %5, align 1, !dbg !1122
  %11 = sext i8 %10 to i32, !dbg !1122
  %12 = load i8, ptr addrspace(271) %6, align 1, !dbg !1123
  %13 = sext i8 %12 to i32, !dbg !1123
  %14 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %9, i32 noundef %11, i32 noundef %13) #12, !dbg !1124
    #dbg_value(i32 %14, !1114, !DIExpression(), !1116)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1125
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1126
    #dbg_value(ptr addrspace(271) %16, !1115, !DIExpression(), !1116)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 132, !dbg !1127
  store i32 %7, ptr addrspace(271) %17, align 4, !dbg !1128
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 136, !dbg !1129
  store i32 %14, ptr addrspace(271) %18, align 8, !dbg !1130
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 724, !dbg !1131
  %20 = load i32, ptr %19, align 4, !dbg !1131
  %21 = and i32 %20, 2, !dbg !1133
  %22 = icmp eq i32 %21, 0, !dbg !1134
  br i1 %22, label %44, label %23, !dbg !1135

23:                                               ; preds = %2
    #dbg_value(ptr %0, !488, !DIExpression(), !1136)
    #dbg_value(i32 32, !489, !DIExpression(), !1136)
  %24 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1139
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 8, !dbg !1140
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 164, !dbg !1141
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !1142
    #dbg_value(ptr addrspace(271) %27, !490, !DIExpression(), !1136)
  %28 = load i32, ptr %0, align 8, !dbg !1143
  %29 = sext i32 %28 to i64, !dbg !1144
  %30 = getelementptr inbounds i32, ptr @gPortTarget, i64 %29, !dbg !1144
  %31 = load i32, ptr %30, align 4, !dbg !1144
  %32 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %31) #12, !dbg !1145
    #dbg_value(i32 %32, !502, !DIExpression(), !1136)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1146
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !1147
    #dbg_value(ptr addrspace(271) %34, !503, !DIExpression(), !1136)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 904, !dbg !1148
  %36 = getelementptr inbounds i8, ptr addrspace(271) %35, i32 %32, !dbg !1149
  %37 = load i8, ptr addrspace(271) %36, align 1, !dbg !1150
  %38 = sext i8 %37 to i32, !dbg !1151
    #dbg_value(i32 %38, !505, !DIExpression(), !1136)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !1152
  store i32 %32, ptr addrspace(271) %39, align 8, !dbg !1153
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 12, !dbg !1154
  store i32 %38, ptr addrspace(271) %40, align 4, !dbg !1155
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 20, !dbg !1156
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1157
  %43 = or i32 %42, 32, !dbg !1158
  store i32 %43, ptr addrspace(271) %41, align 4, !dbg !1159
  br label %44, !dbg !1160

44:                                               ; preds = %23, %2
  %45 = icmp slt i32 %7, %14, !dbg !1161
  %46 = zext i1 %45 to i32, !dbg !1162
  ret i32 %46, !dbg !1163
}

; Function Attrs: noimplicitfloat
declare !dbg !1164 dso_local i32 @BtlAi_ScaleByLevel(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Rate5(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1167 {
    #dbg_value(ptr %0, !1169, !DIExpression(), !1177)
    #dbg_value(i8 %1, !1170, !DIExpression(), !1177)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1178
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !1178
    #dbg_value(ptr addrspace(271) %4, !1171, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1177)
    #dbg_value(ptr addrspace(271) %4, !1172, !DIExpression(DW_OP_plus_uconst, 256, DW_OP_stack_value), !1177)
  %5 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1179
    #dbg_value(i32 %5, !1173, !DIExpression(), !1177)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1180
  %7 = load i32, ptr %6, align 8, !dbg !1180
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 13, !dbg !1181
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !1181
  %10 = sext i8 %9 to i32, !dbg !1181
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 261, !dbg !1182
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !1182
  %13 = sext i8 %12 to i32, !dbg !1182
  %14 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %7, i32 noundef %10, i32 noundef %13) #12, !dbg !1183
    #dbg_value(i32 %14, !1174, !DIExpression(), !1177)
  %15 = load i32, ptr %0, align 8, !dbg !1184
  %16 = tail call i32 @BtlCharApi_GetParamUnk14(i32 noundef %15) #12, !dbg !1185
    #dbg_value(i32 %16, !1175, !DIExpression(), !1177)
  %17 = load i32, ptr %0, align 8, !dbg !1186
  %18 = tail call i32 @BtlCharApi_GetParamFlags(i32 noundef %17) #12, !dbg !1187
    #dbg_value(i32 %18, !1176, !DIExpression(), !1177)
  %19 = and i32 %16, 32, !dbg !1188
  %20 = icmp ne i32 %19, 0, !dbg !1190
  %21 = and i32 %18, 2
  %22 = icmp ne i32 %21, 0
  %23 = select i1 %20, i1 true, i1 %22, !dbg !1191
  %24 = icmp slt i32 %5, %14, !dbg !1191
  %25 = select i1 %23, i1 %24, i1 false, !dbg !1191
  %26 = zext i1 %25 to i32, !dbg !1191
  ret i32 %26, !dbg !1192
}

; Function Attrs: noimplicitfloat
declare !dbg !1193 dso_local i32 @BtlCharApi_GetParamUnk14(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1194 dso_local i32 @BtlCharApi_GetParamFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Unk27(ptr noundef readonly captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1195 {
    #dbg_value(ptr %0, !1197, !DIExpression(), !1199)
    #dbg_value(i8 %1, !1198, !DIExpression(), !1199)
  %3 = load i32, ptr %0, align 8, !dbg !1200
  %4 = tail call i32 @BtlCharApi_FindIncomingBlast(i32 noundef %3, i32 noundef 1) #12, !dbg !1202
  %5 = icmp eq i32 %4, 2, !dbg !1203
  %6 = icmp eq i8 %1, 1
  %7 = and i1 %6, %5, !dbg !1204
  %8 = zext i1 %7 to i32, !dbg !1199
  ret i32 %8, !dbg !1205
}

; Function Attrs: noimplicitfloat
declare !dbg !1206 dso_local i32 @BtlCharApi_FindIncomingBlast(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Rate6(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1207 {
    #dbg_value(ptr %0, !1209, !DIExpression(), !1215)
    #dbg_value(i8 %1, !1210, !DIExpression(), !1215)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1216
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !1216
    #dbg_value(ptr addrspace(271) %4, !1211, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1215)
    #dbg_value(ptr addrspace(271) %4, !1212, !DIExpression(DW_OP_plus_uconst, 256, DW_OP_stack_value), !1215)
  %5 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1217
    #dbg_value(i32 %5, !1213, !DIExpression(), !1215)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1218
  %7 = load i32, ptr %6, align 8, !dbg !1218
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 14, !dbg !1219
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !1219
  %10 = sext i8 %9 to i32, !dbg !1219
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 262, !dbg !1220
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !1220
  %13 = sext i8 %12 to i32, !dbg !1220
  %14 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %7, i32 noundef %10, i32 noundef %13) #12, !dbg !1221
    #dbg_value(i32 %14, !1214, !DIExpression(), !1215)
    #dbg_value(ptr %0, !488, !DIExpression(), !1222)
    #dbg_value(i32 128, !489, !DIExpression(), !1222)
  %15 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1224
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 8, !dbg !1225
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 164, !dbg !1226
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !1227
    #dbg_value(ptr addrspace(271) %18, !490, !DIExpression(), !1222)
  %19 = load i32, ptr %0, align 8, !dbg !1228
  %20 = sext i32 %19 to i64, !dbg !1229
  %21 = getelementptr inbounds i32, ptr @gPortTarget, i64 %20, !dbg !1229
  %22 = load i32, ptr %21, align 4, !dbg !1229
  %23 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %22) #12, !dbg !1230
    #dbg_value(i32 %23, !502, !DIExpression(), !1222)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1231
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !1232
    #dbg_value(ptr addrspace(271) %25, !503, !DIExpression(), !1222)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 904, !dbg !1233
  %27 = getelementptr inbounds i8, ptr addrspace(271) %26, i32 %23, !dbg !1234
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !1235
  %29 = sext i8 %28 to i32, !dbg !1236
    #dbg_value(i32 %29, !505, !DIExpression(), !1222)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !1237
  store i32 %23, ptr addrspace(271) %30, align 8, !dbg !1238
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 12, !dbg !1239
  store i32 %29, ptr addrspace(271) %31, align 4, !dbg !1240
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 20, !dbg !1241
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1242
  %34 = or i32 %33, 128, !dbg !1243
  store i32 %34, ptr addrspace(271) %32, align 4, !dbg !1244
  %35 = icmp slt i32 %5, %14, !dbg !1245
  %36 = zext i1 %35 to i32, !dbg !1246
  ret i32 %36, !dbg !1247
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Rate1(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1248 {
    #dbg_value(ptr %0, !1250, !DIExpression(), !1257)
    #dbg_value(i8 %1, !1251, !DIExpression(), !1257)
    #dbg_value(ptr addrspace(271) poison, !1252, !DIExpression(), !1257)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1258
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !1258
    #dbg_value(ptr addrspace(271) %4, !1253, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1257)
    #dbg_value(ptr addrspace(271) %4, !1254, !DIExpression(DW_OP_plus_uconst, 256, DW_OP_stack_value), !1257)
  %5 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1259
    #dbg_value(i32 %5, !1255, !DIExpression(), !1257)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1260
  %7 = load i32, ptr %6, align 8, !dbg !1260
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 9, !dbg !1261
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !1261
  %10 = sext i8 %9 to i32, !dbg !1261
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 257, !dbg !1262
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !1262
  %13 = sext i8 %12 to i32, !dbg !1262
  %14 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %7, i32 noundef %10, i32 noundef %13) #12, !dbg !1263
    #dbg_value(i32 %14, !1256, !DIExpression(), !1257)
  %15 = load i32, ptr %0, align 8, !dbg !1264
  %16 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %15) #12, !dbg !1266
  %17 = icmp eq i32 %16, -1, !dbg !1267
  br i1 %17, label %18, label %39, !dbg !1268

18:                                               ; preds = %2
    #dbg_value(ptr %0, !488, !DIExpression(), !1269)
    #dbg_value(i32 64, !489, !DIExpression(), !1269)
  %19 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1272
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !1273
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 164, !dbg !1274
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !1275
    #dbg_value(ptr addrspace(271) %22, !490, !DIExpression(), !1269)
  %23 = load i32, ptr %0, align 8, !dbg !1276
  %24 = sext i32 %23 to i64, !dbg !1277
  %25 = getelementptr inbounds i32, ptr @gPortTarget, i64 %24, !dbg !1277
  %26 = load i32, ptr %25, align 4, !dbg !1277
  %27 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %26) #12, !dbg !1278
    #dbg_value(i32 %27, !502, !DIExpression(), !1269)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1279
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !1280
    #dbg_value(ptr addrspace(271) %29, !503, !DIExpression(), !1269)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 904, !dbg !1281
  %31 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %27, !dbg !1282
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !1283
  %33 = sext i8 %32 to i32, !dbg !1284
    #dbg_value(i32 %33, !505, !DIExpression(), !1269)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !1285
  store i32 %27, ptr addrspace(271) %34, align 8, !dbg !1286
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !1287
  store i32 %33, ptr addrspace(271) %35, align 4, !dbg !1288
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 20, !dbg !1289
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1290
  %38 = or i32 %37, 64, !dbg !1291
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !1292
  br label %39, !dbg !1293

39:                                               ; preds = %18, %2
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1294
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !1295
    #dbg_value(ptr addrspace(271) %41, !1252, !DIExpression(), !1257)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 132, !dbg !1296
  store i32 %5, ptr addrspace(271) %42, align 4, !dbg !1297
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 136, !dbg !1298
  store i32 %14, ptr addrspace(271) %43, align 4, !dbg !1299
  %44 = icmp slt i32 %5, %14, !dbg !1300
  %45 = zext i1 %44 to i32, !dbg !1301
  ret i32 %45, !dbg !1302
}

; Function Attrs: noimplicitfloat
declare !dbg !1303 dso_local i32 @BtlCharApi_GetOppSkillKind(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Rate4(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1304 {
    #dbg_value(ptr %0, !1306, !DIExpression(), !1312)
    #dbg_value(i8 %1, !1307, !DIExpression(), !1312)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1313
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !1313
    #dbg_value(ptr addrspace(271) %4, !1308, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1312)
    #dbg_value(ptr addrspace(271) %4, !1309, !DIExpression(DW_OP_plus_uconst, 256, DW_OP_stack_value), !1312)
  %5 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1314
    #dbg_value(i32 %5, !1310, !DIExpression(), !1312)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1315
  %7 = load i32, ptr %6, align 8, !dbg !1315
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1316
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !1316
  %10 = sext i8 %9 to i32, !dbg !1316
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 260, !dbg !1317
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !1317
  %13 = sext i8 %12 to i32, !dbg !1317
  %14 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %7, i32 noundef %10, i32 noundef %13) #12, !dbg !1318
    #dbg_value(i32 %14, !1311, !DIExpression(), !1312)
    #dbg_value(ptr %0, !488, !DIExpression(), !1319)
    #dbg_value(i32 256, !489, !DIExpression(), !1319)
  %15 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1321
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 8, !dbg !1322
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 164, !dbg !1323
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !1324
    #dbg_value(ptr addrspace(271) %18, !490, !DIExpression(), !1319)
  %19 = load i32, ptr %0, align 8, !dbg !1325
  %20 = sext i32 %19 to i64, !dbg !1326
  %21 = getelementptr inbounds i32, ptr @gPortTarget, i64 %20, !dbg !1326
  %22 = load i32, ptr %21, align 4, !dbg !1326
  %23 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %22) #12, !dbg !1327
    #dbg_value(i32 %23, !502, !DIExpression(), !1319)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1328
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !1329
    #dbg_value(ptr addrspace(271) %25, !503, !DIExpression(), !1319)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 904, !dbg !1330
  %27 = getelementptr inbounds i8, ptr addrspace(271) %26, i32 %23, !dbg !1331
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !1332
  %29 = sext i8 %28 to i32, !dbg !1333
    #dbg_value(i32 %29, !505, !DIExpression(), !1319)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !1334
  store i32 %23, ptr addrspace(271) %30, align 8, !dbg !1335
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 12, !dbg !1336
  store i32 %29, ptr addrspace(271) %31, align 4, !dbg !1337
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 20, !dbg !1338
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1339
  %34 = or i32 %33, 256, !dbg !1340
  store i32 %34, ptr addrspace(271) %32, align 4, !dbg !1341
  %35 = icmp slt i32 %5, %14, !dbg !1342
  %36 = zext i1 %35 to i32, !dbg !1343
  ret i32 %36, !dbg !1344
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_TypeRateByOppAction(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1345 {
    #dbg_value(ptr %0, !1347, !DIExpression(), !1357)
    #dbg_value(i8 %1, !1348, !DIExpression(), !1357)
    #dbg_value(ptr addrspace(271) poison, !1349, !DIExpression(), !1357)
  %3 = load i32, ptr %0, align 8, !dbg !1358
  %4 = sext i32 %3 to i64, !dbg !1359
  %5 = getelementptr inbounds i32, ptr @gPortTarget, i64 %4, !dbg !1359
  %6 = load i32, ptr %5, align 4, !dbg !1359
  %7 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %6) #12, !dbg !1360
    #dbg_value(i32 %7, !1350, !DIExpression(), !1357)
  %8 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1361
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !1362
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 200, !dbg !1363
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1364
  %12 = load i32, ptr %11, align 4, !dbg !1364
  %13 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %10, i32 %12, !dbg !1361
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1365
    #dbg_value(ptr addrspace(271) %14, !1351, !DIExpression(), !1357)
    #dbg_value(ptr addrspace(271) %14, !1352, !DIExpression(DW_OP_plus_uconst, 680, DW_OP_stack_value), !1357)
    #dbg_value(ptr addrspace(271) %14, !1353, !DIExpression(DW_OP_plus_uconst, 1384, DW_OP_stack_value), !1357)
  %15 = icmp slt i32 %7, 60, !dbg !1366
  %16 = select i1 %15, i32 -55, i32 -60, !dbg !1367
  %17 = add nsw i32 %16, %7, !dbg !1367
    #dbg_value(i32 %17, !1354, !DIExpression(), !1357)
  %18 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1368
    #dbg_value(i32 %18, !1355, !DIExpression(), !1357)
  %19 = icmp ugt i32 %17, 3, !dbg !1369
  br i1 %19, label %38, label %20, !dbg !1371

20:                                               ; preds = %2
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1384, !dbg !1372
    #dbg_value(ptr addrspace(271) %21, !1353, !DIExpression(), !1357)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 680, !dbg !1373
    #dbg_value(ptr addrspace(271) %22, !1352, !DIExpression(), !1357)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1374
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !1375
    #dbg_value(ptr addrspace(271) %24, !1349, !DIExpression(), !1357)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1376
  %26 = load i32, ptr %25, align 8, !dbg !1376
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 %17, !dbg !1377
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !1377
  %29 = sext i8 %28 to i32, !dbg !1377
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %17, !dbg !1378
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !1378
  %32 = sext i8 %31 to i32, !dbg !1378
  %33 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %26, i32 noundef %29, i32 noundef %32) #12, !dbg !1379
    #dbg_value(i32 %33, !1356, !DIExpression(), !1357)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 132, !dbg !1380
  store i32 %18, ptr addrspace(271) %34, align 4, !dbg !1381
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 136, !dbg !1382
  store i32 %33, ptr addrspace(271) %35, align 8, !dbg !1383
  %36 = icmp slt i32 %18, %33, !dbg !1384
  %37 = zext i1 %36 to i32, !dbg !1385
  br label %38, !dbg !1386

38:                                               ; preds = %2, %20
  %39 = phi i32 [ %37, %20 ], [ 0, %2 ], !dbg !1357
  ret i32 %39, !dbg !1387
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Rate2(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1388 {
    #dbg_value(ptr %0, !1390, !DIExpression(), !1398)
    #dbg_value(i8 %1, !1391, !DIExpression(), !1398)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1399
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !1399
    #dbg_value(ptr addrspace(271) %4, !1392, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1398)
    #dbg_value(ptr addrspace(271) %4, !1393, !DIExpression(DW_OP_plus_uconst, 256, DW_OP_stack_value), !1398)
  %5 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1400
    #dbg_value(i32 %5, !1394, !DIExpression(), !1398)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1401
  %7 = load i32, ptr %6, align 8, !dbg !1401
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10, !dbg !1402
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !1402
  %10 = sext i8 %9 to i32, !dbg !1402
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 258, !dbg !1403
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !1403
  %13 = sext i8 %12 to i32, !dbg !1403
  %14 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %7, i32 noundef %10, i32 noundef %13) #12, !dbg !1404
    #dbg_value(i32 %14, !1395, !DIExpression(), !1398)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1405
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1406
    #dbg_value(ptr addrspace(271) %16, !1396, !DIExpression(), !1398)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 132, !dbg !1407
  store i32 %5, ptr addrspace(271) %17, align 4, !dbg !1408
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 136, !dbg !1409
  store i32 %14, ptr addrspace(271) %18, align 8, !dbg !1410
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1411
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !1412
    #dbg_value(ptr addrspace(271) %20, !1397, !DIExpression(), !1398)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 20, !dbg !1413
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1414
  %23 = or i32 %22, 1024, !dbg !1415
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !1416
  %24 = icmp slt i32 %5, %14, !dbg !1417
  %25 = zext i1 %24 to i32, !dbg !1418
  ret i32 %25, !dbg !1419
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_Rate8(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1420 {
    #dbg_value(ptr %0, !1422, !DIExpression(), !1431)
    #dbg_value(i8 %1, !1423, !DIExpression(), !1431)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1432
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1433
    #dbg_value(ptr addrspace(271) %4, !1424, !DIExpression(), !1431)
    #dbg_value(ptr addrspace(271) poison, !1425, !DIExpression(), !1431)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1434
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !1434
    #dbg_value(ptr addrspace(271) %6, !1426, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1431)
    #dbg_value(ptr addrspace(271) %6, !1427, !DIExpression(DW_OP_plus_uconst, 256, DW_OP_stack_value), !1431)
  %7 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1435
    #dbg_value(i32 %7, !1428, !DIExpression(), !1431)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1436
  %9 = load i32, ptr %8, align 8, !dbg !1436
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !1437
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !1437
  %12 = sext i8 %11 to i32, !dbg !1437
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 264, !dbg !1438
  %14 = load i8, ptr addrspace(271) %13, align 1, !dbg !1438
  %15 = sext i8 %14 to i32, !dbg !1438
  %16 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %9, i32 noundef %12, i32 noundef %15) #12, !dbg !1439
    #dbg_value(i32 %16, !1429, !DIExpression(), !1431)
  %17 = load i32, ptr %0, align 8, !dbg !1440
  %18 = tail call i32 @BtlCharApi_GetUnk1290(i32 noundef %17) #12, !dbg !1441
    #dbg_value(i32 %18, !1430, !DIExpression(), !1431)
  switch i8 %1, label %24 [
    i8 0, label %19
    i8 1, label %21
  ], !dbg !1442

19:                                               ; preds = %2
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !1444
  store i32 90, ptr addrspace(271) %20, align 8, !dbg !1446
  br label %24, !dbg !1447

21:                                               ; preds = %2
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !1448
  store i32 90, ptr addrspace(271) %22, align 4, !dbg !1451
  %23 = add nsw i32 %16, 20, !dbg !1452
    #dbg_value(i32 %23, !1429, !DIExpression(), !1431)
  br label %24, !dbg !1453

24:                                               ; preds = %2, %21, %19
  %25 = phi i32 [ %16, %19 ], [ %23, %21 ], [ %16, %2 ], !dbg !1431
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1454
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !1455
    #dbg_value(ptr addrspace(271) %27, !1425, !DIExpression(), !1431)
    #dbg_value(i32 %25, !1429, !DIExpression(), !1431)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 132, !dbg !1456
  store i32 %7, ptr addrspace(271) %28, align 4, !dbg !1457
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 136, !dbg !1458
  store i32 %25, ptr addrspace(271) %29, align 4, !dbg !1459
  %30 = icmp slt i32 %7, %25, !dbg !1460
  %31 = icmp ne i32 %18, 0
  %32 = select i1 %30, i1 true, i1 %31, !dbg !1462
  %33 = zext i1 %32 to i32, !dbg !1431
  ret i32 %33, !dbg !1463
}

; Function Attrs: noimplicitfloat
declare !dbg !1464 dso_local i32 @BtlCharApi_GetUnk1290(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiCond_TenPercent(ptr noundef captures(none) initializes((736, 740)) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !1465 {
    #dbg_value(ptr %0, !1467, !DIExpression(), !1470)
    #dbg_value(i8 %1, !1468, !DIExpression(), !1470)
  %3 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !1471
    #dbg_value(i32 %3, !1469, !DIExpression(), !1470)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1472
  store i32 90, ptr %4, align 8, !dbg !1473
    #dbg_value(ptr %0, !645, !DIExpression(), !1474)
    #dbg_value(i8 0, !648, !DIExpression(), !1474)
  %5 = load i32, ptr %0, align 8, !dbg !1477
  %6 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %5) #12, !dbg !1478
  %7 = icmp eq i32 %6, 0, !dbg !1479
  %8 = icmp slt i32 %3, 10, !dbg !1480
  %9 = select i1 %7, i1 %8, i1 false, !dbg !1480
  %10 = zext i1 %9 to i32, !dbg !1480
  ret i32 %10, !dbg !1481
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAi_ScaleByGauge(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, ptr noundef captures(none) %2) local_unnamed_addr #0 !dbg !1482 {
    #dbg_value(ptr %0, !1487, !DIExpression(), !1498)
    #dbg_value(ptr %1, !1488, !DIExpression(), !1498)
    #dbg_value(ptr %2, !1489, !DIExpression(), !1498)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1499
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !1500
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 200, !dbg !1501
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1502
  %8 = load i32, ptr %7, align 4, !dbg !1502
  %9 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %8, !dbg !1499
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1503
    #dbg_value(ptr addrspace(271) %10, !1490, !DIExpression(), !1498)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1504
  %12 = load i32, ptr %11, align 8, !dbg !1504
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 684, !dbg !1505
  %14 = load i8, ptr addrspace(271) %13, align 1, !dbg !1505
  %15 = zext i8 %14 to i32, !dbg !1505
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1388, !dbg !1506
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !1506
  %18 = zext i8 %17 to i32, !dbg !1506
  %19 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %12, i32 noundef %15, i32 noundef %18) #12, !dbg !1507
  %20 = sitofp i32 %19 to float, !dbg !1508
    #dbg_value(float %20, !1491, !DIExpression(), !1498)
  %21 = load i32, ptr %0, align 8, !dbg !1509
  %22 = tail call i32 @BtlCharApi_GetMaxPower(i32 noundef %21) #12, !dbg !1510
  %23 = sitofp i32 %22 to float, !dbg !1511
  %24 = fdiv float %23, 3.000000e+04, !dbg !1512
  %25 = fmul float %24, 1.000000e+02, !dbg !1513
    #dbg_value(float %25, !1492, !DIExpression(), !1498)
    #dbg_value(i32 poison, !1493, !DIExpression(), !1498)
    #dbg_value(i32 poison, !1494, !DIExpression(), !1498)
  %26 = fcmp ogt float %25, %20, !dbg !1514
  br i1 %26, label %27, label %40, !dbg !1515

27:                                               ; preds = %3
  %28 = load i32, ptr %2, align 4, !dbg !1516
    #dbg_value(i32 %28, !1494, !DIExpression(), !1498)
  %29 = load i32, ptr %1, align 4, !dbg !1517
    #dbg_value(i32 %29, !1493, !DIExpression(), !1498)
  %30 = fsub float %25, %20, !dbg !1518
  %31 = fsub float 1.000000e+02, %20, !dbg !1519
  %32 = fdiv float %30, %31, !dbg !1520
  %33 = fsub float 1.000000e+00, %32, !dbg !1521
    #dbg_value(float %33, !1495, !DIExpression(), !1522)
  %34 = sitofp i32 %29 to float, !dbg !1523
  %35 = fmul float %33, %34, !dbg !1524
  %36 = fptosi float %35 to i32, !dbg !1525
  store i32 %36, ptr %1, align 4, !dbg !1526
  %37 = sitofp i32 %28 to float, !dbg !1527
  %38 = fmul float %33, %37, !dbg !1528
  %39 = fptosi float %38 to i32, !dbg !1529
  store i32 %39, ptr %2, align 4, !dbg !1530
  br label %40, !dbg !1531

40:                                               ; preds = %27, %3
  ret void, !dbg !1532
}

; Function Attrs: noimplicitfloat
declare !dbg !1533 dso_local i32 @BtlCharApi_GetMaxPower(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAi_GetLowGaugeFactor(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1534 {
    #dbg_value(ptr %0, !1538, !DIExpression(), !1544)
  %2 = load i32, ptr %0, align 8, !dbg !1545
  %3 = tail call i32 @BtlSide_GetKi(i32 noundef %2) #12, !dbg !1546
  %4 = sitofp i32 %3 to float, !dbg !1547
  %5 = fdiv float %4, 1.000000e+05, !dbg !1548
  %6 = fmul float %5, 1.000000e+02, !dbg !1549
    #dbg_value(float %6, !1539, !DIExpression(), !1544)
  %7 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1550
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !1551
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 200, !dbg !1552
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1553
  %11 = load i32, ptr %10, align 4, !dbg !1553
  %12 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %9, i32 %11, !dbg !1550
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1554
    #dbg_value(ptr addrspace(271) %13, !1540, !DIExpression(), !1544)
    #dbg_value(float 1.000000e+00, !1541, !DIExpression(), !1544)
  %14 = fcmp olt float %6, 2.000000e+01, !dbg !1555
  br i1 %14, label %17, label %15, !dbg !1557

15:                                               ; preds = %1
  %16 = fcmp olt float %6, 4.000000e+01, !dbg !1558
  br i1 %16, label %17, label %31, !dbg !1560

17:                                               ; preds = %15, %1
  %18 = phi i32 [ 695, %1 ], [ 694, %15 ]
  %19 = phi i32 [ 1399, %1 ], [ 1398, %15 ]
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 %18, !dbg !1561
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 %19, !dbg !1561
  %22 = load i8, ptr addrspace(271) %21, align 1, !dbg !1561
  %23 = zext i8 %22 to i32, !dbg !1561
  %24 = load i8, ptr addrspace(271) %20, align 1, !dbg !1561
  %25 = zext i8 %24 to i32, !dbg !1561
    #dbg_value(i32 %23, !1543, !DIExpression(), !1544)
    #dbg_value(i32 %25, !1542, !DIExpression(), !1544)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1562
  %27 = load i32, ptr %26, align 8, !dbg !1562
  %28 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %27, i32 noundef %25, i32 noundef %23) #12, !dbg !1563
  %29 = sitofp i32 %28 to float, !dbg !1564
  %30 = fmul float %29, 0x3FB9999980000000, !dbg !1565
  br label %31, !dbg !1566

31:                                               ; preds = %15, %17
  %32 = phi float [ %30, %17 ], [ 1.000000e+00, %15 ], !dbg !1544
  ret float %32, !dbg !1567
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAi_GetPairRate(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !1568 {
  %7 = alloca i32, align 4, !DIAssignID !1611
    #dbg_assign(i1 poison, !1581, !DIExpression(), !1611, ptr %7, !DIExpression(), !1612)
  %8 = alloca i32, align 4, !DIAssignID !1613
    #dbg_assign(i1 poison, !1582, !DIExpression(), !1613, ptr %8, !DIExpression(), !1612)
    #dbg_value(ptr %0, !1573, !DIExpression(), !1612)
    #dbg_value(i32 %1, !1574, !DIExpression(), !1612)
    #dbg_value(i32 %2, !1575, !DIExpression(), !1612)
    #dbg_value(ptr %3, !1576, !DIExpression(), !1612)
    #dbg_value(ptr %4, !1577, !DIExpression(), !1612)
    #dbg_value(i32 %5, !1578, !DIExpression(), !1612)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !1614
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1615
    #dbg_value(ptr addrspace(271) %10, !1579, !DIExpression(), !1612)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !1616
    #dbg_assign(i32 0, !1581, !DIExpression(), !1617, ptr %7, !DIExpression(), !1612)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !1618
    #dbg_assign(i32 0, !1582, !DIExpression(), !1619, ptr %8, !DIExpression(), !1612)
  switch i32 %1, label %181 [
    i32 0, label %11
    i32 1, label %19
    i32 2, label %29
    i32 3, label %38
    i32 4, label %49
    i32 5, label %58
    i32 6, label %69
    i32 7, label %78
    i32 8, label %89
    i32 9, label %98
    i32 10, label %109
    i32 11, label %118
    i32 12, label %129
    i32 13, label %138
  ], !dbg !1620

11:                                               ; preds = %6
  %12 = sext i32 %2 to i64, !dbg !1621
  %13 = getelementptr inbounds i8, ptr %3, i64 %12, !dbg !1621
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !1621
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !1622
  %16 = sext i8 %15 to i32, !dbg !1623
  store i32 %16, ptr %7, align 4, !dbg !1624, !DIAssignID !1625
    #dbg_assign(i32 %16, !1581, !DIExpression(), !1625, ptr %7, !DIExpression(), !1612)
  %17 = getelementptr inbounds i8, ptr %4, i64 %12, !dbg !1626
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1626
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149, !dbg !1628

19:                                               ; preds = %6
  %20 = sext i32 %2 to i64, !dbg !1629
  %21 = getelementptr inbounds i8, ptr %3, i64 %20, !dbg !1629
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !1629
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !1629
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !1630
  %25 = sext i8 %24 to i32, !dbg !1631
  store i32 %25, ptr %7, align 4, !dbg !1632, !DIAssignID !1633
    #dbg_assign(i32 %25, !1581, !DIExpression(), !1633, ptr %7, !DIExpression(), !1612)
  %26 = getelementptr inbounds i8, ptr %4, i64 %20, !dbg !1634
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !1634
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !1634
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149, !dbg !1635

29:                                               ; preds = %6
  %30 = add nsw i32 %2, 16, !dbg !1636
    #dbg_value(i32 %30, !1583, !DIExpression(), !1637)
  %31 = sext i32 %30 to i64, !dbg !1638
  %32 = getelementptr inbounds i8, ptr %3, i64 %31, !dbg !1638
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !1638
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !1639
  %35 = sext i8 %34 to i32, !dbg !1640
  store i32 %35, ptr %7, align 4, !dbg !1641, !DIAssignID !1642
    #dbg_assign(i32 %35, !1581, !DIExpression(), !1642, ptr %7, !DIExpression(), !1612)
  %36 = getelementptr inbounds i8, ptr %4, i64 %31, !dbg !1643
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !1643
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

38:                                               ; preds = %6
  %39 = add nsw i32 %2, 16, !dbg !1644
    #dbg_value(i32 %39, !1586, !DIExpression(), !1645)
  %40 = sext i32 %39 to i64, !dbg !1646
  %41 = getelementptr inbounds i8, ptr %3, i64 %40, !dbg !1646
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !1646
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !1646
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !1647
  %45 = sext i8 %44 to i32, !dbg !1648
  store i32 %45, ptr %7, align 4, !dbg !1649, !DIAssignID !1650
    #dbg_assign(i32 %45, !1581, !DIExpression(), !1650, ptr %7, !DIExpression(), !1612)
  %46 = getelementptr inbounds i8, ptr %4, i64 %40, !dbg !1651
  %47 = addrspacecast ptr %46 to ptr addrspace(271), !dbg !1651
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 8, !dbg !1651
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

49:                                               ; preds = %6
  %50 = add nsw i32 %2, 32, !dbg !1652
    #dbg_value(i32 %50, !1588, !DIExpression(), !1653)
  %51 = sext i32 %50 to i64, !dbg !1654
  %52 = getelementptr inbounds i8, ptr %3, i64 %51, !dbg !1654
  %53 = addrspacecast ptr %52 to ptr addrspace(271), !dbg !1654
  %54 = load i8, ptr addrspace(271) %53, align 1, !dbg !1655
  %55 = sext i8 %54 to i32, !dbg !1656
  store i32 %55, ptr %7, align 4, !dbg !1657, !DIAssignID !1658
    #dbg_assign(i32 %55, !1581, !DIExpression(), !1658, ptr %7, !DIExpression(), !1612)
  %56 = getelementptr inbounds i8, ptr %4, i64 %51, !dbg !1659
  %57 = addrspacecast ptr %56 to ptr addrspace(271), !dbg !1659
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

58:                                               ; preds = %6
  %59 = add nsw i32 %2, 32, !dbg !1660
    #dbg_value(i32 %59, !1590, !DIExpression(), !1661)
  %60 = sext i32 %59 to i64, !dbg !1662
  %61 = getelementptr inbounds i8, ptr %3, i64 %60, !dbg !1662
  %62 = addrspacecast ptr %61 to ptr addrspace(271), !dbg !1662
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 8, !dbg !1662
  %64 = load i8, ptr addrspace(271) %63, align 1, !dbg !1663
  %65 = sext i8 %64 to i32, !dbg !1664
  store i32 %65, ptr %7, align 4, !dbg !1665, !DIAssignID !1666
    #dbg_assign(i32 %65, !1581, !DIExpression(), !1666, ptr %7, !DIExpression(), !1612)
  %66 = getelementptr inbounds i8, ptr %4, i64 %60, !dbg !1667
  %67 = addrspacecast ptr %66 to ptr addrspace(271), !dbg !1667
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 8, !dbg !1667
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

69:                                               ; preds = %6
  %70 = add nsw i32 %2, 48, !dbg !1668
    #dbg_value(i32 %70, !1592, !DIExpression(), !1669)
  %71 = sext i32 %70 to i64, !dbg !1670
  %72 = getelementptr inbounds i8, ptr %3, i64 %71, !dbg !1670
  %73 = addrspacecast ptr %72 to ptr addrspace(271), !dbg !1670
  %74 = load i8, ptr addrspace(271) %73, align 1, !dbg !1671
  %75 = sext i8 %74 to i32, !dbg !1672
  store i32 %75, ptr %7, align 4, !dbg !1673, !DIAssignID !1674
    #dbg_assign(i32 %75, !1581, !DIExpression(), !1674, ptr %7, !DIExpression(), !1612)
  %76 = getelementptr inbounds i8, ptr %4, i64 %71, !dbg !1675
  %77 = addrspacecast ptr %76 to ptr addrspace(271), !dbg !1675
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

78:                                               ; preds = %6
  %79 = add nsw i32 %2, 48, !dbg !1676
    #dbg_value(i32 %79, !1594, !DIExpression(), !1677)
  %80 = sext i32 %79 to i64, !dbg !1678
  %81 = getelementptr inbounds i8, ptr %3, i64 %80, !dbg !1678
  %82 = addrspacecast ptr %81 to ptr addrspace(271), !dbg !1678
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 8, !dbg !1678
  %84 = load i8, ptr addrspace(271) %83, align 1, !dbg !1679
  %85 = sext i8 %84 to i32, !dbg !1680
  store i32 %85, ptr %7, align 4, !dbg !1681, !DIAssignID !1682
    #dbg_assign(i32 %85, !1581, !DIExpression(), !1682, ptr %7, !DIExpression(), !1612)
  %86 = getelementptr inbounds i8, ptr %4, i64 %80, !dbg !1683
  %87 = addrspacecast ptr %86 to ptr addrspace(271), !dbg !1683
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 8, !dbg !1683
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

89:                                               ; preds = %6
  %90 = add nsw i32 %2, 64, !dbg !1684
    #dbg_value(i32 %90, !1596, !DIExpression(), !1685)
  %91 = sext i32 %90 to i64, !dbg !1686
  %92 = getelementptr inbounds i8, ptr %3, i64 %91, !dbg !1686
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !1686
  %94 = load i8, ptr addrspace(271) %93, align 1, !dbg !1687
  %95 = sext i8 %94 to i32, !dbg !1688
  store i32 %95, ptr %7, align 4, !dbg !1689, !DIAssignID !1690
    #dbg_assign(i32 %95, !1581, !DIExpression(), !1690, ptr %7, !DIExpression(), !1612)
  %96 = getelementptr inbounds i8, ptr %4, i64 %91, !dbg !1691
  %97 = addrspacecast ptr %96 to ptr addrspace(271), !dbg !1691
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

98:                                               ; preds = %6
  %99 = add nsw i32 %2, 64, !dbg !1692
    #dbg_value(i32 %99, !1598, !DIExpression(), !1693)
  %100 = sext i32 %99 to i64, !dbg !1694
  %101 = getelementptr inbounds i8, ptr %3, i64 %100, !dbg !1694
  %102 = addrspacecast ptr %101 to ptr addrspace(271), !dbg !1694
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 8, !dbg !1694
  %104 = load i8, ptr addrspace(271) %103, align 1, !dbg !1695
  %105 = sext i8 %104 to i32, !dbg !1696
  store i32 %105, ptr %7, align 4, !dbg !1697, !DIAssignID !1698
    #dbg_assign(i32 %105, !1581, !DIExpression(), !1698, ptr %7, !DIExpression(), !1612)
  %106 = getelementptr inbounds i8, ptr %4, i64 %100, !dbg !1699
  %107 = addrspacecast ptr %106 to ptr addrspace(271), !dbg !1699
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 8, !dbg !1699
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

109:                                              ; preds = %6
  %110 = add nsw i32 %2, 80, !dbg !1700
    #dbg_value(i32 %110, !1600, !DIExpression(), !1701)
  %111 = sext i32 %110 to i64, !dbg !1702
  %112 = getelementptr inbounds i8, ptr %3, i64 %111, !dbg !1702
  %113 = addrspacecast ptr %112 to ptr addrspace(271), !dbg !1702
  %114 = load i8, ptr addrspace(271) %113, align 1, !dbg !1703
  %115 = sext i8 %114 to i32, !dbg !1704
  store i32 %115, ptr %7, align 4, !dbg !1705, !DIAssignID !1706
    #dbg_assign(i32 %115, !1581, !DIExpression(), !1706, ptr %7, !DIExpression(), !1612)
  %116 = getelementptr inbounds i8, ptr %4, i64 %111, !dbg !1707
  %117 = addrspacecast ptr %116 to ptr addrspace(271), !dbg !1707
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

118:                                              ; preds = %6
  %119 = add nsw i32 %2, 80, !dbg !1708
    #dbg_value(i32 %119, !1602, !DIExpression(), !1709)
  %120 = sext i32 %119 to i64, !dbg !1710
  %121 = getelementptr inbounds i8, ptr %3, i64 %120, !dbg !1710
  %122 = addrspacecast ptr %121 to ptr addrspace(271), !dbg !1710
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 8, !dbg !1710
  %124 = load i8, ptr addrspace(271) %123, align 1, !dbg !1711
  %125 = sext i8 %124 to i32, !dbg !1712
  store i32 %125, ptr %7, align 4, !dbg !1713, !DIAssignID !1714
    #dbg_assign(i32 %125, !1581, !DIExpression(), !1714, ptr %7, !DIExpression(), !1612)
  %126 = getelementptr inbounds i8, ptr %4, i64 %120, !dbg !1715
  %127 = addrspacecast ptr %126 to ptr addrspace(271), !dbg !1715
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 8, !dbg !1715
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

129:                                              ; preds = %6
  %130 = add nsw i32 %2, 96, !dbg !1716
    #dbg_value(i32 %130, !1604, !DIExpression(), !1717)
  %131 = sext i32 %130 to i64, !dbg !1718
  %132 = getelementptr inbounds i8, ptr %3, i64 %131, !dbg !1718
  %133 = addrspacecast ptr %132 to ptr addrspace(271), !dbg !1718
  %134 = load i8, ptr addrspace(271) %133, align 1, !dbg !1719
  %135 = sext i8 %134 to i32, !dbg !1720
  store i32 %135, ptr %7, align 4, !dbg !1721, !DIAssignID !1722
    #dbg_assign(i32 %135, !1581, !DIExpression(), !1722, ptr %7, !DIExpression(), !1612)
  %136 = getelementptr inbounds i8, ptr %4, i64 %131, !dbg !1723
  %137 = addrspacecast ptr %136 to ptr addrspace(271), !dbg !1723
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

138:                                              ; preds = %6
  %139 = add nsw i32 %2, 96, !dbg !1724
    #dbg_value(i32 %139, !1606, !DIExpression(), !1725)
  %140 = sext i32 %139 to i64, !dbg !1726
  %141 = getelementptr inbounds i8, ptr %3, i64 %140, !dbg !1726
  %142 = addrspacecast ptr %141 to ptr addrspace(271), !dbg !1726
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 8, !dbg !1726
  %144 = load i8, ptr addrspace(271) %143, align 1, !dbg !1727
  %145 = sext i8 %144 to i32, !dbg !1728
  store i32 %145, ptr %7, align 4, !dbg !1729, !DIAssignID !1730
    #dbg_assign(i32 %145, !1581, !DIExpression(), !1730, ptr %7, !DIExpression(), !1612)
  %146 = getelementptr inbounds i8, ptr %4, i64 %140, !dbg !1731
  %147 = addrspacecast ptr %146 to ptr addrspace(271), !dbg !1731
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 8, !dbg !1731
    #dbg_assign(i32 %152, !1582, !DIExpression(), !1627, ptr %8, !DIExpression(), !1612)
  br label %149

149:                                              ; preds = %138, %129, %118, %109, %98, %89, %78, %69, %58, %49, %38, %29, %19, %11
  %150 = phi ptr addrspace(271) [ %148, %138 ], [ %137, %129 ], [ %128, %118 ], [ %117, %109 ], [ %108, %98 ], [ %97, %89 ], [ %88, %78 ], [ %77, %69 ], [ %68, %58 ], [ %57, %49 ], [ %48, %38 ], [ %37, %29 ], [ %28, %19 ], [ %18, %11 ]
  %151 = load i8, ptr addrspace(271) %150, align 1, !dbg !1732
  %152 = sext i8 %151 to i32, !dbg !1732
  store i32 %152, ptr %8, align 4, !dbg !1732, !DIAssignID !1627
  %153 = icmp eq i32 %5, 1, !dbg !1733
  br i1 %153, label %154, label %155, !dbg !1735

154:                                              ; preds = %149
  call void @BtlAi_ScaleByGauge(ptr noundef %0, ptr noundef nonnull %7, ptr noundef nonnull %8) #14, !dbg !1736
  br label %155, !dbg !1738

155:                                              ; preds = %154, %149
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !1739
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !1739
  %158 = sext i32 %157 to i64, !dbg !1740
  %159 = getelementptr inbounds i32, ptr @D_002EDA70, i64 %158, !dbg !1740
  %160 = load i32, ptr %159, align 4, !dbg !1740
  %161 = icmp eq i32 %160, 38, !dbg !1741
  br i1 %161, label %165, label %162, !dbg !1742

162:                                              ; preds = %155
  %163 = load i32, ptr %7, align 4, !dbg !1743
  %164 = load i32, ptr %8, align 4, !dbg !1744
  br label %175, !dbg !1742

165:                                              ; preds = %155
  %166 = tail call float @BtlAi_GetLowGaugeFactor(ptr noundef %0) #14, !dbg !1745
    #dbg_value(float %166, !1608, !DIExpression(), !1746)
  %167 = load i32, ptr %7, align 4, !dbg !1747
  %168 = sitofp i32 %167 to float, !dbg !1748
  %169 = fmul float %166, %168, !dbg !1749
  %170 = fptosi float %169 to i32, !dbg !1750
    #dbg_assign(i32 %170, !1581, !DIExpression(), !1751, ptr %7, !DIExpression(), !1612)
  %171 = load i32, ptr %8, align 4, !dbg !1752
  %172 = sitofp i32 %171 to float, !dbg !1753
  %173 = fmul float %166, %172, !dbg !1754
  %174 = fptosi float %173 to i32, !dbg !1755
    #dbg_assign(i32 %174, !1582, !DIExpression(), !1756, ptr %8, !DIExpression(), !1612)
  br label %175, !dbg !1757

175:                                              ; preds = %162, %165
  %176 = phi i32 [ %164, %162 ], [ %174, %165 ], !dbg !1744
  %177 = phi i32 [ %163, %162 ], [ %170, %165 ], !dbg !1743
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1758
  %179 = load i32, ptr %178, align 8, !dbg !1758
  %180 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %179, i32 noundef %177, i32 noundef %176) #12, !dbg !1759
  br label %181, !dbg !1760

181:                                              ; preds = %6, %175
  %182 = phi i32 [ %180, %175 ], [ 0, %6 ], !dbg !1612
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !1761
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !1761
  ret i32 %182, !dbg !1762
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAi_GetQuadRate(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !1763 {
  %7 = alloca i32, align 4, !DIAssignID !1794
    #dbg_assign(i1 poison, !1771, !DIExpression(), !1794, ptr %7, !DIExpression(), !1795)
  %8 = alloca i32, align 4, !DIAssignID !1796
    #dbg_assign(i1 poison, !1772, !DIExpression(), !1796, ptr %8, !DIExpression(), !1795)
    #dbg_value(ptr %0, !1765, !DIExpression(), !1795)
    #dbg_value(i32 %1, !1766, !DIExpression(), !1795)
    #dbg_value(i32 %2, !1767, !DIExpression(), !1795)
    #dbg_value(ptr %3, !1768, !DIExpression(), !1795)
    #dbg_value(ptr %4, !1769, !DIExpression(), !1795)
    #dbg_value(i32 %5, !1770, !DIExpression(), !1795)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !1797
    #dbg_assign(i32 0, !1771, !DIExpression(), !1798, ptr %7, !DIExpression(), !1795)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !1799
    #dbg_assign(i32 0, !1772, !DIExpression(), !1800, ptr %8, !DIExpression(), !1795)
  switch i32 %1, label %166 [
    i32 0, label %9
    i32 1, label %17
    i32 2, label %27
    i32 3, label %37
    i32 4, label %47
    i32 5, label %56
    i32 6, label %67
    i32 7, label %78
    i32 8, label %89
    i32 9, label %98
    i32 10, label %109
    i32 11, label %120
    i32 12, label %131
    i32 13, label %140
  ], !dbg !1801

9:                                                ; preds = %6
  %10 = sext i32 %2 to i64, !dbg !1802
  %11 = getelementptr inbounds i8, ptr %3, i64 %10, !dbg !1802
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !1802
  %13 = load i8, ptr addrspace(271) %12, align 1, !dbg !1803
  %14 = sext i8 %13 to i32, !dbg !1804
  store i32 %14, ptr %7, align 4, !dbg !1805, !DIAssignID !1806
    #dbg_assign(i32 %14, !1771, !DIExpression(), !1806, ptr %7, !DIExpression(), !1795)
  %15 = getelementptr inbounds i8, ptr %4, i64 %10, !dbg !1807
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1807
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151, !dbg !1809

17:                                               ; preds = %6
  %18 = sext i32 %2 to i64, !dbg !1810
  %19 = getelementptr inbounds i8, ptr %3, i64 %18, !dbg !1810
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !1810
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !1810
  %22 = load i8, ptr addrspace(271) %21, align 1, !dbg !1811
  %23 = sext i8 %22 to i32, !dbg !1812
  store i32 %23, ptr %7, align 4, !dbg !1813, !DIAssignID !1814
    #dbg_assign(i32 %23, !1771, !DIExpression(), !1814, ptr %7, !DIExpression(), !1795)
  %24 = getelementptr inbounds i8, ptr %4, i64 %18, !dbg !1815
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !1815
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !1815
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151, !dbg !1816

27:                                               ; preds = %6
  %28 = sext i32 %2 to i64, !dbg !1817
  %29 = getelementptr inbounds i8, ptr %3, i64 %28, !dbg !1817
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !1817
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !1817
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !1818
  %33 = sext i8 %32 to i32, !dbg !1819
  store i32 %33, ptr %7, align 4, !dbg !1820, !DIAssignID !1821
    #dbg_assign(i32 %33, !1771, !DIExpression(), !1821, ptr %7, !DIExpression(), !1795)
  %34 = getelementptr inbounds i8, ptr %4, i64 %28, !dbg !1822
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !1822
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !1822
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151, !dbg !1823

37:                                               ; preds = %6
  %38 = sext i32 %2 to i64, !dbg !1824
  %39 = getelementptr inbounds i8, ptr %3, i64 %38, !dbg !1824
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !1824
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 12, !dbg !1824
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !1825
  %43 = sext i8 %42 to i32, !dbg !1826
  store i32 %43, ptr %7, align 4, !dbg !1827, !DIAssignID !1828
    #dbg_assign(i32 %43, !1771, !DIExpression(), !1828, ptr %7, !DIExpression(), !1795)
  %44 = getelementptr inbounds i8, ptr %4, i64 %38, !dbg !1829
  %45 = addrspacecast ptr %44 to ptr addrspace(271), !dbg !1829
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 12, !dbg !1829
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151, !dbg !1830

47:                                               ; preds = %6
  %48 = add nsw i32 %2, 16, !dbg !1831
    #dbg_value(i32 %48, !1773, !DIExpression(), !1832)
  %49 = sext i32 %48 to i64, !dbg !1833
  %50 = getelementptr inbounds i8, ptr %3, i64 %49, !dbg !1833
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !1833
  %52 = load i8, ptr addrspace(271) %51, align 1, !dbg !1834
  %53 = sext i8 %52 to i32, !dbg !1835
  store i32 %53, ptr %7, align 4, !dbg !1836, !DIAssignID !1837
    #dbg_assign(i32 %53, !1771, !DIExpression(), !1837, ptr %7, !DIExpression(), !1795)
  %54 = getelementptr inbounds i8, ptr %4, i64 %49, !dbg !1838
  %55 = addrspacecast ptr %54 to ptr addrspace(271), !dbg !1838
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

56:                                               ; preds = %6
  %57 = add nsw i32 %2, 16, !dbg !1839
    #dbg_value(i32 %57, !1776, !DIExpression(), !1840)
  %58 = sext i32 %57 to i64, !dbg !1841
  %59 = getelementptr inbounds i8, ptr %3, i64 %58, !dbg !1841
  %60 = addrspacecast ptr %59 to ptr addrspace(271), !dbg !1841
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !1841
  %62 = load i8, ptr addrspace(271) %61, align 1, !dbg !1842
  %63 = sext i8 %62 to i32, !dbg !1843
  store i32 %63, ptr %7, align 4, !dbg !1844, !DIAssignID !1845
    #dbg_assign(i32 %63, !1771, !DIExpression(), !1845, ptr %7, !DIExpression(), !1795)
  %64 = getelementptr inbounds i8, ptr %4, i64 %58, !dbg !1846
  %65 = addrspacecast ptr %64 to ptr addrspace(271), !dbg !1846
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !1846
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

67:                                               ; preds = %6
  %68 = add nsw i32 %2, 16, !dbg !1847
    #dbg_value(i32 %68, !1778, !DIExpression(), !1848)
  %69 = sext i32 %68 to i64, !dbg !1849
  %70 = getelementptr inbounds i8, ptr %3, i64 %69, !dbg !1849
  %71 = addrspacecast ptr %70 to ptr addrspace(271), !dbg !1849
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 8, !dbg !1849
  %73 = load i8, ptr addrspace(271) %72, align 1, !dbg !1850
  %74 = sext i8 %73 to i32, !dbg !1851
  store i32 %74, ptr %7, align 4, !dbg !1852, !DIAssignID !1853
    #dbg_assign(i32 %74, !1771, !DIExpression(), !1853, ptr %7, !DIExpression(), !1795)
  %75 = getelementptr inbounds i8, ptr %4, i64 %69, !dbg !1854
  %76 = addrspacecast ptr %75 to ptr addrspace(271), !dbg !1854
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 8, !dbg !1854
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

78:                                               ; preds = %6
  %79 = add nsw i32 %2, 16, !dbg !1855
    #dbg_value(i32 %79, !1780, !DIExpression(), !1856)
  %80 = sext i32 %79 to i64, !dbg !1857
  %81 = getelementptr inbounds i8, ptr %3, i64 %80, !dbg !1857
  %82 = addrspacecast ptr %81 to ptr addrspace(271), !dbg !1857
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 12, !dbg !1857
  %84 = load i8, ptr addrspace(271) %83, align 1, !dbg !1858
  %85 = sext i8 %84 to i32, !dbg !1859
  store i32 %85, ptr %7, align 4, !dbg !1860, !DIAssignID !1861
    #dbg_assign(i32 %85, !1771, !DIExpression(), !1861, ptr %7, !DIExpression(), !1795)
  %86 = getelementptr inbounds i8, ptr %4, i64 %80, !dbg !1862
  %87 = addrspacecast ptr %86 to ptr addrspace(271), !dbg !1862
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 12, !dbg !1862
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

89:                                               ; preds = %6
  %90 = add nsw i32 %2, 32, !dbg !1863
    #dbg_value(i32 %90, !1782, !DIExpression(), !1864)
  %91 = sext i32 %90 to i64, !dbg !1865
  %92 = getelementptr inbounds i8, ptr %3, i64 %91, !dbg !1865
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !1865
  %94 = load i8, ptr addrspace(271) %93, align 1, !dbg !1866
  %95 = sext i8 %94 to i32, !dbg !1867
  store i32 %95, ptr %7, align 4, !dbg !1868, !DIAssignID !1869
    #dbg_assign(i32 %95, !1771, !DIExpression(), !1869, ptr %7, !DIExpression(), !1795)
  %96 = getelementptr inbounds i8, ptr %4, i64 %91, !dbg !1870
  %97 = addrspacecast ptr %96 to ptr addrspace(271), !dbg !1870
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

98:                                               ; preds = %6
  %99 = add nsw i32 %2, 32, !dbg !1871
    #dbg_value(i32 %99, !1784, !DIExpression(), !1872)
  %100 = sext i32 %99 to i64, !dbg !1873
  %101 = getelementptr inbounds i8, ptr %3, i64 %100, !dbg !1873
  %102 = addrspacecast ptr %101 to ptr addrspace(271), !dbg !1873
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !1873
  %104 = load i8, ptr addrspace(271) %103, align 1, !dbg !1874
  %105 = sext i8 %104 to i32, !dbg !1875
  store i32 %105, ptr %7, align 4, !dbg !1876, !DIAssignID !1877
    #dbg_assign(i32 %105, !1771, !DIExpression(), !1877, ptr %7, !DIExpression(), !1795)
  %106 = getelementptr inbounds i8, ptr %4, i64 %100, !dbg !1878
  %107 = addrspacecast ptr %106 to ptr addrspace(271), !dbg !1878
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 4, !dbg !1878
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

109:                                              ; preds = %6
  %110 = add nsw i32 %2, 32, !dbg !1879
    #dbg_value(i32 %110, !1786, !DIExpression(), !1880)
  %111 = sext i32 %110 to i64, !dbg !1881
  %112 = getelementptr inbounds i8, ptr %3, i64 %111, !dbg !1881
  %113 = addrspacecast ptr %112 to ptr addrspace(271), !dbg !1881
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 8, !dbg !1881
  %115 = load i8, ptr addrspace(271) %114, align 1, !dbg !1882
  %116 = sext i8 %115 to i32, !dbg !1883
  store i32 %116, ptr %7, align 4, !dbg !1884, !DIAssignID !1885
    #dbg_assign(i32 %116, !1771, !DIExpression(), !1885, ptr %7, !DIExpression(), !1795)
  %117 = getelementptr inbounds i8, ptr %4, i64 %111, !dbg !1886
  %118 = addrspacecast ptr %117 to ptr addrspace(271), !dbg !1886
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 8, !dbg !1886
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

120:                                              ; preds = %6
  %121 = add nsw i32 %2, 32, !dbg !1887
    #dbg_value(i32 %121, !1788, !DIExpression(), !1888)
  %122 = sext i32 %121 to i64, !dbg !1889
  %123 = getelementptr inbounds i8, ptr %3, i64 %122, !dbg !1889
  %124 = addrspacecast ptr %123 to ptr addrspace(271), !dbg !1889
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 12, !dbg !1889
  %126 = load i8, ptr addrspace(271) %125, align 1, !dbg !1890
  %127 = sext i8 %126 to i32, !dbg !1891
  store i32 %127, ptr %7, align 4, !dbg !1892, !DIAssignID !1893
    #dbg_assign(i32 %127, !1771, !DIExpression(), !1893, ptr %7, !DIExpression(), !1795)
  %128 = getelementptr inbounds i8, ptr %4, i64 %122, !dbg !1894
  %129 = addrspacecast ptr %128 to ptr addrspace(271), !dbg !1894
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 12, !dbg !1894
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

131:                                              ; preds = %6
  %132 = add nsw i32 %2, 48, !dbg !1895
    #dbg_value(i32 %132, !1790, !DIExpression(), !1896)
  %133 = sext i32 %132 to i64, !dbg !1897
  %134 = getelementptr inbounds i8, ptr %3, i64 %133, !dbg !1897
  %135 = addrspacecast ptr %134 to ptr addrspace(271), !dbg !1897
  %136 = load i8, ptr addrspace(271) %135, align 1, !dbg !1898
  %137 = sext i8 %136 to i32, !dbg !1899
  store i32 %137, ptr %7, align 4, !dbg !1900, !DIAssignID !1901
    #dbg_assign(i32 %137, !1771, !DIExpression(), !1901, ptr %7, !DIExpression(), !1795)
  %138 = getelementptr inbounds i8, ptr %4, i64 %133, !dbg !1902
  %139 = addrspacecast ptr %138 to ptr addrspace(271), !dbg !1902
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

140:                                              ; preds = %6
  %141 = add nsw i32 %2, 48, !dbg !1903
    #dbg_value(i32 %141, !1792, !DIExpression(), !1904)
  %142 = sext i32 %141 to i64, !dbg !1905
  %143 = getelementptr inbounds i8, ptr %3, i64 %142, !dbg !1905
  %144 = addrspacecast ptr %143 to ptr addrspace(271), !dbg !1905
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 4, !dbg !1905
  %146 = load i8, ptr addrspace(271) %145, align 1, !dbg !1906
  %147 = sext i8 %146 to i32, !dbg !1907
  store i32 %147, ptr %7, align 4, !dbg !1908, !DIAssignID !1909
    #dbg_assign(i32 %147, !1771, !DIExpression(), !1909, ptr %7, !DIExpression(), !1795)
  %148 = getelementptr inbounds i8, ptr %4, i64 %142, !dbg !1910
  %149 = addrspacecast ptr %148 to ptr addrspace(271), !dbg !1910
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 4, !dbg !1910
    #dbg_assign(i32 %155, !1772, !DIExpression(), !1808, ptr %8, !DIExpression(), !1795)
  br label %151

151:                                              ; preds = %140, %131, %120, %109, %98, %89, %78, %67, %56, %47, %37, %27, %17, %9
  %152 = phi ptr addrspace(271) [ %150, %140 ], [ %139, %131 ], [ %130, %120 ], [ %119, %109 ], [ %108, %98 ], [ %97, %89 ], [ %88, %78 ], [ %77, %67 ], [ %66, %56 ], [ %55, %47 ], [ %46, %37 ], [ %36, %27 ], [ %26, %17 ], [ %16, %9 ]
  %153 = phi i32 [ %147, %140 ], [ %137, %131 ], [ %127, %120 ], [ %116, %109 ], [ %105, %98 ], [ %95, %89 ], [ %85, %78 ], [ %74, %67 ], [ %63, %56 ], [ %53, %47 ], [ %43, %37 ], [ %33, %27 ], [ %23, %17 ], [ %14, %9 ]
  %154 = load i8, ptr addrspace(271) %152, align 1, !dbg !1911
  %155 = sext i8 %154 to i32, !dbg !1911
  store i32 %155, ptr %8, align 4, !dbg !1911, !DIAssignID !1808
  %156 = icmp eq i32 %5, 1, !dbg !1912
  br i1 %156, label %157, label %160, !dbg !1914

157:                                              ; preds = %151
  call void @BtlAi_ScaleByGauge(ptr noundef %0, ptr noundef nonnull %7, ptr noundef nonnull %8) #14, !dbg !1915
  %158 = load i32, ptr %7, align 4, !dbg !1917
  %159 = load i32, ptr %8, align 4, !dbg !1918
  br label %160, !dbg !1919

160:                                              ; preds = %157, %151
  %161 = phi i32 [ %159, %157 ], [ %155, %151 ], !dbg !1918
  %162 = phi i32 [ %158, %157 ], [ %153, %151 ], !dbg !1917
  %163 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1920
  %164 = load i32, ptr %163, align 8, !dbg !1920
  %165 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %164, i32 noundef %162, i32 noundef %161) #12, !dbg !1921
  br label %166, !dbg !1922

166:                                              ; preds = %6, %160
  %167 = phi i32 [ %165, %160 ], [ 0, %6 ], !dbg !1795
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !1923
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !1923
  ret i32 %167, !dbg !1924
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @AiThink_GetSubRate(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !1925 {
    #dbg_value(ptr %0, !1929, !DIExpression(), !1936)
    #dbg_value(i32 %1, !1930, !DIExpression(), !1936)
    #dbg_value(ptr %2, !1931, !DIExpression(), !1936)
    #dbg_value(ptr %3, !1932, !DIExpression(), !1936)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 828, !dbg !1937
  %6 = load i32, ptr %5, align 4, !dbg !1938
  switch i32 %6, label %57 [
    i32 0, label %45
    i32 1, label %7
    i32 2, label %9
    i32 3, label %11
    i32 4, label %13
    i32 5, label %15
    i32 6, label %17
    i32 7, label %19
    i32 8, label %21
    i32 9, label %23
    i32 10, label %25
    i32 11, label %27
    i32 12, label %29
    i32 13, label %31
    i32 14, label %33
    i32 15, label %35
    i32 16, label %37
    i32 17, label %39
    i32 18, label %41
    i32 19, label %43
  ], !dbg !1939

7:                                                ; preds = %4
  %8 = add nsw i32 %1, 8, !dbg !1940
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1942

9:                                                ; preds = %4
  %10 = add nsw i32 %1, 16, !dbg !1943
    #dbg_value(i32 %10, !1935, !DIExpression(), !1936)
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1944

11:                                               ; preds = %4
    #dbg_value(i32 %1, !1935, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !1936)
  %12 = add nsw i32 %1, 24, !dbg !1945
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1946

13:                                               ; preds = %4
  %14 = add nsw i32 %1, 32, !dbg !1947
    #dbg_value(i32 %14, !1935, !DIExpression(), !1936)
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1948

15:                                               ; preds = %4
    #dbg_value(i32 %1, !1935, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1936)
  %16 = add nsw i32 %1, 40, !dbg !1949
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1950

17:                                               ; preds = %4
  %18 = add nsw i32 %1, 48, !dbg !1951
    #dbg_value(i32 %18, !1935, !DIExpression(), !1936)
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1952

19:                                               ; preds = %4
    #dbg_value(i32 %1, !1935, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !1936)
  %20 = add nsw i32 %1, 56, !dbg !1953
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1954

21:                                               ; preds = %4
  %22 = add nsw i32 %1, 64, !dbg !1955
    #dbg_value(i32 %22, !1935, !DIExpression(), !1936)
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1956

23:                                               ; preds = %4
    #dbg_value(i32 %1, !1935, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1936)
  %24 = add nsw i32 %1, 72, !dbg !1957
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1958

25:                                               ; preds = %4
  %26 = add nsw i32 %1, 80, !dbg !1959
    #dbg_value(i32 %26, !1935, !DIExpression(), !1936)
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1960

27:                                               ; preds = %4
    #dbg_value(i32 %1, !1935, !DIExpression(DW_OP_plus_uconst, 80, DW_OP_stack_value), !1936)
  %28 = add nsw i32 %1, 88, !dbg !1961
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1962

29:                                               ; preds = %4
  %30 = add nsw i32 %1, 96, !dbg !1963
    #dbg_value(i32 %30, !1935, !DIExpression(), !1936)
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1964

31:                                               ; preds = %4
    #dbg_value(i32 %1, !1935, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !1936)
  %32 = add nsw i32 %1, 104, !dbg !1965
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1966

33:                                               ; preds = %4
  %34 = add nsw i32 %1, 112, !dbg !1967
    #dbg_value(i32 %34, !1935, !DIExpression(), !1936)
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1968

35:                                               ; preds = %4
    #dbg_value(i32 %1, !1935, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !1936)
  %36 = add nsw i32 %1, 120, !dbg !1969
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1970

37:                                               ; preds = %4
  %38 = add nsw i32 %1, 128, !dbg !1971
    #dbg_value(i32 %38, !1935, !DIExpression(), !1936)
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1972

39:                                               ; preds = %4
    #dbg_value(i32 %1, !1935, !DIExpression(DW_OP_plus_uconst, 128, DW_OP_stack_value), !1936)
  %40 = add nsw i32 %1, 136, !dbg !1973
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1974

41:                                               ; preds = %4
  %42 = add nsw i32 %1, 144, !dbg !1975
    #dbg_value(i32 %42, !1935, !DIExpression(), !1936)
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1976

43:                                               ; preds = %4
    #dbg_value(i32 %1, !1935, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !1936)
  %44 = add nsw i32 %1, 152, !dbg !1977
    #dbg_value(i8 poison, !1933, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
    #dbg_value(i8 poison, !1934, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1936)
  br label %45, !dbg !1978

45:                                               ; preds = %4, %43, %41, %39, %37, %35, %33, %31, %29, %27, %25, %23, %21, %19, %17, %15, %13, %11, %9, %7
  %46 = phi i32 [ %44, %43 ], [ %42, %41 ], [ %40, %39 ], [ %38, %37 ], [ %36, %35 ], [ %34, %33 ], [ %32, %31 ], [ %30, %29 ], [ %28, %27 ], [ %26, %25 ], [ %24, %23 ], [ %22, %21 ], [ %20, %19 ], [ %18, %17 ], [ %16, %15 ], [ %14, %13 ], [ %12, %11 ], [ %10, %9 ], [ %8, %7 ], [ %1, %4 ]
  %47 = sext i32 %46 to i64, !dbg !1979
  %48 = getelementptr inbounds i8, ptr %2, i64 %47, !dbg !1979
  %49 = getelementptr inbounds i8, ptr %3, i64 %47, !dbg !1979
  %50 = load i8, ptr %49, align 1, !dbg !1979
  %51 = sext i8 %50 to i32, !dbg !1979
  %52 = load i8, ptr %48, align 1, !dbg !1979
  %53 = sext i8 %52 to i32, !dbg !1979
    #dbg_value(i32 %51, !1934, !DIExpression(), !1936)
    #dbg_value(i32 %53, !1933, !DIExpression(), !1936)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1980
  %55 = load i32, ptr %54, align 8, !dbg !1980
  %56 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %55, i32 noundef %53, i32 noundef %51) #12, !dbg !1981
  br label %57, !dbg !1982

57:                                               ; preds = %4, %45
  %58 = phi i32 [ %56, %45 ], [ 0, %4 ], !dbg !1936
  ret i32 %58, !dbg !1983
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @AiThink_GetSubRate4(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !1984 {
    #dbg_value(ptr %0, !1986, !DIExpression(), !1993)
    #dbg_value(i32 %1, !1987, !DIExpression(), !1993)
    #dbg_value(ptr %2, !1988, !DIExpression(), !1993)
    #dbg_value(ptr %3, !1989, !DIExpression(), !1993)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 828, !dbg !1994
  %6 = load i32, ptr %5, align 4, !dbg !1995
  switch i32 %6, label %25 [
    i32 0, label %13
    i32 1, label %7
    i32 2, label %9
    i32 3, label %11
  ], !dbg !1996

7:                                                ; preds = %4
  %8 = add nsw i32 %1, 8, !dbg !1997
    #dbg_value(i8 poison, !1990, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1993)
    #dbg_value(i8 poison, !1991, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1993)
  br label %13, !dbg !1999

9:                                                ; preds = %4
  %10 = add nsw i32 %1, 16, !dbg !2000
    #dbg_value(i32 %10, !1992, !DIExpression(), !1993)
    #dbg_value(i8 poison, !1990, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1993)
    #dbg_value(i8 poison, !1991, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1993)
  br label %13, !dbg !2001

11:                                               ; preds = %4
    #dbg_value(i32 %1, !1992, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !1993)
  %12 = add nsw i32 %1, 24, !dbg !2002
    #dbg_value(i8 poison, !1990, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1993)
    #dbg_value(i8 poison, !1991, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1993)
  br label %13, !dbg !2003

13:                                               ; preds = %4, %11, %9, %7
  %14 = phi i32 [ %12, %11 ], [ %10, %9 ], [ %8, %7 ], [ %1, %4 ]
  %15 = sext i32 %14 to i64, !dbg !2004
  %16 = getelementptr inbounds i8, ptr %2, i64 %15, !dbg !2004
  %17 = getelementptr inbounds i8, ptr %3, i64 %15, !dbg !2004
  %18 = load i8, ptr %17, align 1, !dbg !2004
  %19 = sext i8 %18 to i32, !dbg !2004
  %20 = load i8, ptr %16, align 1, !dbg !2004
  %21 = sext i8 %20 to i32, !dbg !2004
    #dbg_value(i32 %19, !1991, !DIExpression(), !1993)
    #dbg_value(i32 %21, !1990, !DIExpression(), !1993)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2005
  %23 = load i32, ptr %22, align 8, !dbg !2005
  %24 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %23, i32 noundef %21, i32 noundef %19) #12, !dbg !2006
  br label %25, !dbg !2007

25:                                               ; preds = %4, %13
  %26 = phi i32 [ %24, %13 ], [ 0, %4 ], !dbg !1993
  ret i32 %26, !dbg !2008
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2, 8) i32 @AiThink_FindBasicColumn(i32 noundef %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2009 {
    #dbg_value(i32 %0, !2011, !DIExpression(), !2015)
    #dbg_value(i32 %1, !2012, !DIExpression(), !2015)
  %3 = icmp eq i32 %0, 14, !dbg !2016
  br i1 %3, label %50, label %4, !dbg !2018

4:                                                ; preds = %2
    #dbg_value(ptr addrspace(271) poison, !2013, !DIExpression(), !2015)
  %5 = icmp slt i32 %1, 0, !dbg !2019
  br i1 %5, label %50, label %6, !dbg !2021

6:                                                ; preds = %4
  %7 = shl nsw i32 %0, 3, !dbg !2022
  %8 = sext i32 %7 to i64, !dbg !2023
  %9 = getelementptr inbounds i8, ptr @D_002EDC70, i64 %8, !dbg !2024
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2025
    #dbg_value(i32 0, !2014, !DIExpression(), !2015)
    #dbg_value(ptr addrspace(271) %10, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2015)
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !2026
  %12 = zext i8 %11 to i32, !dbg !2026
  %13 = icmp eq i32 %1, %12, !dbg !2030
  br i1 %13, label %50, label %14, !dbg !2031

14:                                               ; preds = %6
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1, !dbg !2032
    #dbg_value(i32 1, !2014, !DIExpression(), !2015)
    #dbg_value(ptr addrspace(271) %15, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2015)
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !2026
  %17 = zext i8 %16 to i32, !dbg !2026
  %18 = icmp eq i32 %1, %17, !dbg !2033
  br i1 %18, label %50, label %19, !dbg !2034

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2, !dbg !2035
    #dbg_value(i32 2, !2014, !DIExpression(), !2015)
    #dbg_value(ptr addrspace(271) %20, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2015)
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !2026
  %22 = zext i8 %21 to i32, !dbg !2026
  %23 = icmp eq i32 %1, %22, !dbg !2036
  br i1 %23, label %50, label %24, !dbg !2037

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 3, !dbg !2038
    #dbg_value(i32 3, !2014, !DIExpression(), !2015)
    #dbg_value(ptr addrspace(271) %25, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2015)
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !2026
  %27 = zext i8 %26 to i32, !dbg !2026
  %28 = icmp eq i32 %1, %27, !dbg !2039
  br i1 %28, label %50, label %29, !dbg !2040

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2041
    #dbg_value(i32 4, !2014, !DIExpression(), !2015)
    #dbg_value(ptr addrspace(271) %30, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2015)
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !2026
  %32 = zext i8 %31 to i32, !dbg !2026
  %33 = icmp eq i32 %1, %32, !dbg !2042
  br i1 %33, label %50, label %34, !dbg !2043

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 5, !dbg !2044
    #dbg_value(i32 5, !2014, !DIExpression(), !2015)
    #dbg_value(ptr addrspace(271) %35, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2015)
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !2026
  %37 = zext i8 %36 to i32, !dbg !2026
  %38 = icmp eq i32 %1, %37, !dbg !2045
  br i1 %38, label %50, label %39, !dbg !2046

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 6, !dbg !2047
    #dbg_value(i32 6, !2014, !DIExpression(), !2015)
    #dbg_value(ptr addrspace(271) %40, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2015)
  %41 = load i8, ptr addrspace(271) %40, align 1, !dbg !2026
  %42 = zext i8 %41 to i32, !dbg !2026
  %43 = icmp eq i32 %1, %42, !dbg !2048
  br i1 %43, label %50, label %44, !dbg !2049

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 7, !dbg !2050
    #dbg_value(i32 7, !2014, !DIExpression(), !2015)
    #dbg_value(ptr addrspace(271) %45, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2015)
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !2026
  %47 = zext i8 %46 to i32, !dbg !2026
  %48 = icmp eq i32 %1, %47, !dbg !2051
  %49 = select i1 %48, i32 7, i32 -1, !dbg !2052
  br label %50, !dbg !2052

50:                                               ; preds = %44, %6, %14, %19, %24, %29, %34, %39, %4, %2
  %51 = phi i32 [ -1, %4 ], [ -2, %2 ], [ 0, %6 ], [ 4, %29 ], [ 1, %14 ], [ %49, %44 ], [ 2, %19 ], [ 5, %34 ], [ 3, %24 ], [ 6, %39 ], !dbg !2015
  ret i32 %51, !dbg !2053
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_TestBasic(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2054 {
    #dbg_value(ptr %0, !2058, !DIExpression(), !2067)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !2068
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2069
    #dbg_value(ptr addrspace(271) %3, !2059, !DIExpression(), !2067)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2070
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2071
    #dbg_value(ptr addrspace(271) %5, !2061, !DIExpression(), !2067)
  %6 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2072
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !2073
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 200, !dbg !2074
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2075
  %10 = load i32, ptr %9, align 4, !dbg !2075
  %11 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %8, i32 %10, !dbg !2076
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2077
    #dbg_value(ptr addrspace(271) %12, !2063, !DIExpression(), !2067)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2078
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2079
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2079
  %16 = getelementptr inbounds %struct.AiThRoll, ptr addrspace(271) %13, i32 %15, !dbg !2080
    #dbg_value(ptr addrspace(271) %16, !2064, !DIExpression(), !2067)
  %17 = load i32, ptr addrspace(271) %3, align 4, !dbg !2081
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !2082
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2082
  %20 = add nsw i32 %19, -35, !dbg !2083
    #dbg_value(i32 %17, !2011, !DIExpression(), !2084)
    #dbg_value(i32 %20, !2012, !DIExpression(), !2084)
  %21 = icmp eq i32 %17, 14, !dbg !2086
    #dbg_value(ptr addrspace(271) poison, !2013, !DIExpression(), !2084)
  %22 = icmp slt i32 %19, 35
  %23 = select i1 %21, i1 true, i1 %22, !dbg !2087
  br i1 %23, label %86, label %24, !dbg !2087

24:                                               ; preds = %1
  %25 = shl nsw i32 %17, 3, !dbg !2088
  %26 = sext i32 %25 to i64, !dbg !2089
  %27 = getelementptr inbounds i8, ptr @D_002EDC70, i64 %26, !dbg !2090
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !2091
    #dbg_value(i32 0, !2014, !DIExpression(), !2084)
    #dbg_value(ptr addrspace(271) %28, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2084)
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !2092
  %30 = zext i8 %29 to i32, !dbg !2092
  %31 = icmp eq i32 %20, %30, !dbg !2093
  br i1 %31, label %67, label %32, !dbg !2094

32:                                               ; preds = %24
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1, !dbg !2095
    #dbg_value(i32 1, !2014, !DIExpression(), !2084)
    #dbg_value(ptr addrspace(271) %33, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2084)
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !2092
  %35 = zext i8 %34 to i32, !dbg !2092
  %36 = icmp eq i32 %20, %35, !dbg !2096
  br i1 %36, label %67, label %37, !dbg !2097

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 2, !dbg !2098
    #dbg_value(i32 2, !2014, !DIExpression(), !2084)
    #dbg_value(ptr addrspace(271) %38, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2084)
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !2092
  %40 = zext i8 %39 to i32, !dbg !2092
  %41 = icmp eq i32 %20, %40, !dbg !2099
  br i1 %41, label %67, label %42, !dbg !2100

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 3, !dbg !2101
    #dbg_value(i32 3, !2014, !DIExpression(), !2084)
    #dbg_value(ptr addrspace(271) %43, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2084)
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !2092
  %45 = zext i8 %44 to i32, !dbg !2092
  %46 = icmp eq i32 %20, %45, !dbg !2102
  br i1 %46, label %67, label %47, !dbg !2103

47:                                               ; preds = %42
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !2104
    #dbg_value(i32 4, !2014, !DIExpression(), !2084)
    #dbg_value(ptr addrspace(271) %48, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2084)
  %49 = load i8, ptr addrspace(271) %48, align 1, !dbg !2092
  %50 = zext i8 %49 to i32, !dbg !2092
  %51 = icmp eq i32 %20, %50, !dbg !2105
  br i1 %51, label %67, label %52, !dbg !2106

52:                                               ; preds = %47
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 5, !dbg !2107
    #dbg_value(i32 5, !2014, !DIExpression(), !2084)
    #dbg_value(ptr addrspace(271) %53, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2084)
  %54 = load i8, ptr addrspace(271) %53, align 1, !dbg !2092
  %55 = zext i8 %54 to i32, !dbg !2092
  %56 = icmp eq i32 %20, %55, !dbg !2108
  br i1 %56, label %67, label %57, !dbg !2109

57:                                               ; preds = %52
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 6, !dbg !2110
    #dbg_value(i32 6, !2014, !DIExpression(), !2084)
    #dbg_value(ptr addrspace(271) %58, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2084)
  %59 = load i8, ptr addrspace(271) %58, align 1, !dbg !2092
  %60 = zext i8 %59 to i32, !dbg !2092
  %61 = icmp eq i32 %20, %60, !dbg !2111
  br i1 %61, label %67, label %62, !dbg !2112

62:                                               ; preds = %57
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 7, !dbg !2113
    #dbg_value(i32 7, !2014, !DIExpression(), !2084)
    #dbg_value(ptr addrspace(271) %63, !2013, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2084)
  %64 = load i8, ptr addrspace(271) %63, align 1, !dbg !2092
  %65 = zext i8 %64 to i32, !dbg !2092
  %66 = icmp eq i32 %20, %65, !dbg !2114
    #dbg_value(i32 poison, !2066, !DIExpression(), !2067)
  br i1 %66, label %67, label %86, !dbg !2115

67:                                               ; preds = %57, %42, %52, %37, %32, %47, %24, %62
  %68 = phi i32 [ 7, %62 ], [ 6, %57 ], [ 3, %42 ], [ 5, %52 ], [ 2, %37 ], [ 1, %32 ], [ 4, %47 ], [ 0, %24 ]
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !2117
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !2118
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 708, !dbg !2119
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2120
  %73 = tail call i32 @BtlAi_GetPairRate(ptr noundef nonnull %0, i32 noundef %17, i32 noundef %68, ptr noundef %70, ptr noundef %72, i32 noundef 0) #14, !dbg !2121
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !2122
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !2123
  %76 = add nsw i32 %75, %73, !dbg !2124
  store i32 %76, ptr addrspace(271) %74, align 4, !dbg !2125
  %77 = load i32, ptr addrspace(271) %16, align 4, !dbg !2126
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 132, !dbg !2127
  store i32 %77, ptr addrspace(271) %78, align 4, !dbg !2128
  %79 = load i32, ptr addrspace(271) %74, align 4, !dbg !2129
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !2130
  store i32 %79, ptr addrspace(271) %80, align 4, !dbg !2131
  %81 = load i32, ptr addrspace(271) %16, align 4, !dbg !2132
  %82 = icmp slt i32 %81, %79, !dbg !2134
  br i1 %82, label %83, label %86, !dbg !2135

83:                                               ; preds = %67
  %84 = trunc i32 %81 to i8, !dbg !2136
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 169, !dbg !2138
  store i8 %84, ptr addrspace(271) %85, align 1, !dbg !2139
  br label %86, !dbg !2140

86:                                               ; preds = %1, %62, %67, %83
  %87 = phi i32 [ 0, %67 ], [ 0, %62 ], [ 1, %83 ], [ 0, %1 ], !dbg !2067
  ret i32 %87, !dbg !2141
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_BasicNoFlag6(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !2142 {
    #dbg_value(ptr %0, !2144, !DIExpression(), !2146)
    #dbg_value(i8 %1, !2145, !DIExpression(), !2146)
  %3 = load i32, ptr %0, align 8, !dbg !2147
  %4 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %3) #12, !dbg !2149
  %5 = icmp eq i32 %4, 0, !dbg !2150
  br i1 %5, label %6, label %12, !dbg !2151

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8, !dbg !2152
  %8 = tail call i32 @BtlCharApi_TestFlag98(i32 noundef %7) #12, !dbg !2154
  %9 = icmp eq i32 %8, 0, !dbg !2155
  br i1 %9, label %10, label %12, !dbg !2156

10:                                               ; preds = %6
  %11 = tail call i32 @AiThink_TestBasic(ptr noundef nonnull %0) #14, !dbg !2157
  br label %12, !dbg !2158

12:                                               ; preds = %6, %2, %10
  %13 = phi i32 [ %11, %10 ], [ 0, %2 ], [ 0, %6 ], !dbg !2146
  ret i32 %13, !dbg !2159
}

; Function Attrs: noimplicitfloat
declare !dbg !2160 dso_local i32 @BtlSide_IsPoweredUp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2161 dso_local i32 @BtlCharApi_TestFlag98(i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @AiThink_FindWeightColumn(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !2162 {
    #dbg_value(ptr %0, !2167, !DIExpression(), !2176)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2177
  %3 = load i32, ptr %2, align 4, !dbg !2177
  %4 = add nsw i32 %3, -40, !dbg !2178
    #dbg_value(i32 %4, !2171, !DIExpression(), !2176)
  %5 = icmp slt i32 %3, 40, !dbg !2179
  br i1 %5, label %48, label %6, !dbg !2181

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %8 = load i32, ptr %7, align 4
    #dbg_value(i32 0, !2172, !DIExpression(), !2176)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 84
  %10 = icmp ult i32 %8, 6, !dbg !2182
  br i1 %10, label %11, label %48, !dbg !2182

11:                                               ; preds = %6
  %12 = zext nneg i32 %8 to i64
  %13 = getelementptr inbounds nuw i32, ptr @__const.AiThink_FindWeightColumn.count, i64 %12
  %14 = load i32, ptr %13, align 4
  %15 = tail call i32 @llvm.smax.i32(i32 %14, i32 1), !dbg !2183
  br label %19, !dbg !2183

16:                                               ; preds = %39
  %17 = add nuw nsw i32 %20, 1, !dbg !2184
    #dbg_value(i32 poison, !2172, !DIExpression(), !2176)
  %18 = icmp eq i32 %17, %15, !dbg !2185
  br i1 %18, label %48, label %19, !dbg !2186, !llvm.loop !2187

19:                                               ; preds = %11, %16
  %20 = phi i32 [ %17, %16 ], [ 0, %11 ]
    #dbg_value(i32 %20, !2172, !DIExpression(), !2176)
    #dbg_value(i8 poison, !2173, !DIExpression(), !2189)
    #dbg_value(i8 poison, !2173, !DIExpression(), !2189)
    #dbg_value(i8 poison, !2173, !DIExpression(), !2189)
    #dbg_value(i8 poison, !2173, !DIExpression(), !2189)
    #dbg_value(i8 poison, !2173, !DIExpression(), !2189)
    #dbg_value(i8 poison, !2173, !DIExpression(), !2189)
  switch i32 %8, label %36 [
    i32 0, label %21
    i32 1, label %24
    i32 2, label %27
    i32 3, label %30
    i32 4, label %33
  ], !dbg !2182

21:                                               ; preds = %19
  %22 = load i32, ptr %0, align 4, !dbg !2190
  %23 = shl nsw i32 %22, 3, !dbg !2192
  br label %39, !dbg !2193

24:                                               ; preds = %19
  %25 = load i32, ptr %0, align 4, !dbg !2194
  %26 = shl nsw i32 %25, 3, !dbg !2195
  br label %39, !dbg !2196

27:                                               ; preds = %19
  %28 = load i32, ptr %0, align 4, !dbg !2197
  %29 = shl nsw i32 %28, 2, !dbg !2198
  br label %39, !dbg !2199

30:                                               ; preds = %19
  %31 = load i32, ptr %9, align 4, !dbg !2200
  %32 = shl nsw i32 %31, 3, !dbg !2201
  br label %39, !dbg !2202

33:                                               ; preds = %19
  %34 = load i32, ptr %0, align 4, !dbg !2203
  %35 = shl nsw i32 %34, 2, !dbg !2204
  br label %39, !dbg !2205

36:                                               ; preds = %19
  %37 = load i32, ptr %9, align 4, !dbg !2206
  %38 = shl nsw i32 %37, 3, !dbg !2207
  br label %39, !dbg !2208

39:                                               ; preds = %21, %24, %27, %30, %33, %36
  %40 = phi i32 [ %23, %21 ], [ %26, %24 ], [ %29, %27 ], [ %32, %30 ], [ %35, %33 ], [ %38, %36 ]
  %41 = phi ptr [ @D_002EDCE0, %21 ], [ @D_002EDD50, %24 ], [ @D_002EDDD8, %27 ], [ @D_002EDE10, %30 ], [ @D_002EDEB0, %33 ], [ @D_002EDEE8, %36 ]
  %42 = add nsw i32 %40, %20, !dbg !2209
  %43 = sext i32 %42 to i64, !dbg !2209
  %44 = getelementptr inbounds i8, ptr %41, i64 %43, !dbg !2209
  %45 = load i8, ptr %44, align 1, !dbg !2209
    #dbg_value(i8 %45, !2173, !DIExpression(), !2189)
  %46 = zext i8 %45 to i32, !dbg !2210
  %47 = icmp eq i32 %4, %46, !dbg !2212
    #dbg_value(i32 %20, !2172, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2176)
  br i1 %47, label %48, label %16

48:                                               ; preds = %39, %16, %6, %1
  %49 = phi i32 [ -1, %1 ], [ -1, %6 ], [ -1, %16 ], [ %20, %39 ], !dbg !2176
  ret i32 %49, !dbg !2213
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_TestWeighted(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2214 {
    #dbg_value(ptr %0, !2218, !DIExpression(), !2232)
    #dbg_value(i32 %1, !2219, !DIExpression(), !2232)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !2233
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2234
    #dbg_value(ptr addrspace(271) %4, !2220, !DIExpression(), !2232)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2235
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2236
    #dbg_value(ptr addrspace(271) %6, !2221, !DIExpression(), !2232)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2237
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2238
    #dbg_value(ptr addrspace(271) %8, !2223, !DIExpression(), !2232)
  %9 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2239
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !2240
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 200, !dbg !2241
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2242
  %13 = load i32, ptr %12, align 4, !dbg !2242
  %14 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %11, i32 %13, !dbg !2243
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2244
    #dbg_value(ptr addrspace(271) %15, !2224, !DIExpression(), !2232)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !2245
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2246
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2246
  %19 = getelementptr inbounds %struct.AiThRoll, ptr addrspace(271) %16, i32 %18, !dbg !2247
    #dbg_value(ptr addrspace(271) %19, !2225, !DIExpression(), !2232)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !2248
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2248
  %22 = sext i32 %21 to i64, !dbg !2249
  %23 = getelementptr inbounds i32, ptr @D_002EDA70, i64 %22, !dbg !2249
  %24 = load i32, ptr %23, align 4, !dbg !2250
    #dbg_value(i32 %24, !2226, !DIExpression(), !2232)
  %25 = load i32, ptr %0, align 8, !dbg !2251
  %26 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %25) #12, !dbg !2252
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !2253
    #dbg_value(ptr addrspace(271) %27, !2227, !DIExpression(), !2232)
  %28 = load i32, ptr %0, align 8, !dbg !2254
  %29 = tail call i32 @BtlCharApi_GetHp(i32 noundef %28) #12, !dbg !2255
    #dbg_value(i32 %29, !2228, !DIExpression(), !2232)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2256
  %31 = load i32, ptr %30, align 8, !dbg !2256
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 686, !dbg !2257
  %33 = load i8, ptr addrspace(271) %32, align 1, !dbg !2257
  %34 = zext i8 %33 to i32, !dbg !2257
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1390, !dbg !2258
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !2258
  %37 = zext i8 %36 to i32, !dbg !2258
  %38 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %31, i32 noundef %34, i32 noundef %37) #12, !dbg !2259
    #dbg_value(i32 %38, !2229, !DIExpression(), !2232)
    #dbg_value(ptr %3, !2167, !DIExpression(), !2260)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 756, !dbg !2262
  %40 = load i32, ptr %39, align 4, !dbg !2262
  %41 = add nsw i32 %40, -40, !dbg !2263
    #dbg_value(i32 %41, !2171, !DIExpression(), !2260)
  %42 = icmp slt i32 %40, 40, !dbg !2264
  br i1 %42, label %195, label %43, !dbg !2265

43:                                               ; preds = %2
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 748
  %45 = load i32, ptr %44, align 4
    #dbg_value(i32 0, !2172, !DIExpression(), !2260)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 828
  %47 = icmp ult i32 %45, 6, !dbg !2266
  br i1 %47, label %48, label %195, !dbg !2266

48:                                               ; preds = %43
  %49 = zext nneg i32 %45 to i64
  %50 = getelementptr inbounds nuw i32, ptr @__const.AiThink_FindWeightColumn.count, i64 %49
  %51 = load i32, ptr %50, align 4
  %52 = tail call i32 @llvm.smax.i32(i32 %51, i32 1), !dbg !2267
  br label %56, !dbg !2267

53:                                               ; preds = %76
  %54 = add nuw nsw i32 %57, 1, !dbg !2268
    #dbg_value(i32 poison, !2172, !DIExpression(), !2260)
  %55 = icmp eq i32 %54, %52, !dbg !2269
  br i1 %55, label %195, label %56, !dbg !2270, !llvm.loop !2271

56:                                               ; preds = %53, %48
  %57 = phi i32 [ %54, %53 ], [ 0, %48 ]
    #dbg_value(i32 %57, !2172, !DIExpression(), !2260)
    #dbg_value(i8 poison, !2173, !DIExpression(), !2273)
  switch i32 %45, label %73 [
    i32 0, label %58
    i32 1, label %61
    i32 2, label %64
    i32 3, label %67
    i32 4, label %70
  ], !dbg !2266

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !2274
  %60 = shl nsw i32 %59, 3, !dbg !2275
  br label %76, !dbg !2276

61:                                               ; preds = %56
  %62 = load i32, ptr %3, align 4, !dbg !2277
  %63 = shl nsw i32 %62, 3, !dbg !2278
  br label %76, !dbg !2279

64:                                               ; preds = %56
  %65 = load i32, ptr %3, align 4, !dbg !2280
  %66 = shl nsw i32 %65, 2, !dbg !2281
  br label %76, !dbg !2282

67:                                               ; preds = %56
  %68 = load i32, ptr %46, align 4, !dbg !2283
  %69 = shl nsw i32 %68, 3, !dbg !2284
  br label %76, !dbg !2285

70:                                               ; preds = %56
  %71 = load i32, ptr %3, align 4, !dbg !2286
  %72 = shl nsw i32 %71, 2, !dbg !2287
  br label %76, !dbg !2288

73:                                               ; preds = %56
  %74 = load i32, ptr %46, align 4, !dbg !2289
  %75 = shl nsw i32 %74, 3, !dbg !2290
  br label %76, !dbg !2291

76:                                               ; preds = %73, %70, %67, %64, %61, %58
  %77 = phi i32 [ %60, %58 ], [ %63, %61 ], [ %66, %64 ], [ %69, %67 ], [ %72, %70 ], [ %75, %73 ]
  %78 = phi ptr [ @D_002EDCE0, %58 ], [ @D_002EDD50, %61 ], [ @D_002EDDD8, %64 ], [ @D_002EDE10, %67 ], [ @D_002EDEB0, %70 ], [ @D_002EDEE8, %73 ]
  %79 = add nsw i32 %77, %57, !dbg !2292
  %80 = sext i32 %79 to i64, !dbg !2292
  %81 = getelementptr inbounds i8, ptr %78, i64 %80, !dbg !2292
  %82 = load i8, ptr %81, align 1, !dbg !2292
    #dbg_value(i8 %82, !2173, !DIExpression(), !2273)
  %83 = zext i8 %82 to i32, !dbg !2293
  %84 = icmp eq i32 %41, %83, !dbg !2294
    #dbg_value(i32 %57, !2172, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2260)
  br i1 %84, label %85, label %53

85:                                               ; preds = %76
    #dbg_value(i32 %57, !2230, !DIExpression(), !2232)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2295
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !2296
  switch i32 %87, label %195 [
    i32 0, label %88
    i32 1, label %95
    i32 2, label %102
    i32 3, label %109
    i32 4, label %115
    i32 5, label %122
  ], !dbg !2297

88:                                               ; preds = %85
  %89 = load i32, ptr addrspace(271) %4, align 4, !dbg !2298
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 116, !dbg !2300
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !2301
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 820, !dbg !2302
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !2303
  %94 = tail call i32 @BtlAi_GetPairRate(ptr noundef nonnull %0, i32 noundef %89, i32 noundef %57, ptr noundef %91, ptr noundef %93, i32 noundef %1) #14, !dbg !2304
    #dbg_value(i32 %94, !2231, !DIExpression(), !2232)
  br label %145, !dbg !2305

95:                                               ; preds = %85
  %96 = load i32, ptr addrspace(271) %4, align 4, !dbg !2306
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 228, !dbg !2307
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !2308
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 932, !dbg !2309
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !2310
  %101 = tail call i32 @BtlAi_GetPairRate(ptr noundef nonnull %0, i32 noundef %96, i32 noundef %57, ptr noundef %98, ptr noundef %100, i32 noundef %1) #14, !dbg !2311
    #dbg_value(i32 %101, !2231, !DIExpression(), !2232)
  br label %145, !dbg !2312

102:                                              ; preds = %85
  %103 = load i32, ptr addrspace(271) %4, align 4, !dbg !2313
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 376, !dbg !2314
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !2315
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1080, !dbg !2316
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !2317
  %108 = tail call i32 @BtlAi_GetQuadRate(ptr noundef nonnull %0, i32 noundef %103, i32 noundef %57, ptr noundef %105, ptr noundef %107, i32 noundef %1) #14, !dbg !2318
    #dbg_value(i32 %108, !2231, !DIExpression(), !2232)
  br label %145, !dbg !2319

109:                                              ; preds = %85
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 432, !dbg !2320
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !2321
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1136, !dbg !2322
  %113 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !2323
  %114 = tail call i32 @AiThink_GetSubRate(ptr noundef nonnull %0, i32 noundef %57, ptr noundef %111, ptr noundef %113) #14, !dbg !2324
    #dbg_value(i32 %114, !2231, !DIExpression(), !2232)
  br label %145, !dbg !2325

115:                                              ; preds = %85
  %116 = load i32, ptr addrspace(271) %4, align 4, !dbg !2326
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 592, !dbg !2327
  %118 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !2328
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1296, !dbg !2329
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !2330
  %121 = tail call i32 @BtlAi_GetQuadRate(ptr noundef nonnull %0, i32 noundef %116, i32 noundef %57, ptr noundef %118, ptr noundef %120, i32 noundef %1) #14, !dbg !2331
    #dbg_value(i32 %121, !2231, !DIExpression(), !2232)
  br label %145, !dbg !2332

122:                                              ; preds = %85
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 648, !dbg !2333
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !2334
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1352, !dbg !2335
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !2336
    #dbg_value(ptr %0, !1986, !DIExpression(), !2337)
    #dbg_value(i32 %57, !1987, !DIExpression(), !2337)
    #dbg_value(ptr %124, !1988, !DIExpression(), !2337)
    #dbg_value(ptr %126, !1989, !DIExpression(), !2337)
  %127 = load i32, ptr %46, align 4, !dbg !2339
  switch i32 %127, label %145 [
    i32 0, label %134
    i32 1, label %128
    i32 2, label %130
    i32 3, label %132
  ], !dbg !2340

128:                                              ; preds = %122
  %129 = add nuw nsw i32 %57, 8, !dbg !2341
    #dbg_value(i8 poison, !1990, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2337)
    #dbg_value(i8 poison, !1991, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2337)
  br label %134, !dbg !2342

130:                                              ; preds = %122
  %131 = add nuw nsw i32 %57, 16, !dbg !2343
    #dbg_value(i32 %131, !1992, !DIExpression(), !2337)
    #dbg_value(i8 poison, !1990, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2337)
    #dbg_value(i8 poison, !1991, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2337)
  br label %134, !dbg !2344

132:                                              ; preds = %122
    #dbg_value(i32 %57, !1992, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !2337)
  %133 = add nuw nsw i32 %57, 24, !dbg !2345
    #dbg_value(i8 poison, !1990, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2337)
    #dbg_value(i8 poison, !1991, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2337)
  br label %134, !dbg !2346

134:                                              ; preds = %132, %130, %128, %122
  %135 = phi i32 [ %133, %132 ], [ %131, %130 ], [ %129, %128 ], [ %57, %122 ]
  %136 = sext i32 %135 to i64, !dbg !2347
  %137 = getelementptr inbounds i8, ptr %124, i64 %136, !dbg !2347
  %138 = getelementptr inbounds i8, ptr %126, i64 %136, !dbg !2347
  %139 = load i8, ptr %138, align 1, !dbg !2347
  %140 = sext i8 %139 to i32, !dbg !2347
  %141 = load i8, ptr %137, align 1, !dbg !2347
  %142 = sext i8 %141 to i32, !dbg !2347
    #dbg_value(i32 %140, !1991, !DIExpression(), !2337)
    #dbg_value(i32 %142, !1990, !DIExpression(), !2337)
  %143 = load i32, ptr %30, align 8, !dbg !2348
  %144 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %143, i32 noundef %142, i32 noundef %140) #12, !dbg !2349
  br label %145, !dbg !2350

145:                                              ; preds = %134, %122, %115, %109, %102, %95, %88
  %146 = phi i32 [ %94, %88 ], [ %101, %95 ], [ %108, %102 ], [ %114, %109 ], [ %121, %115 ], [ %144, %134 ], [ 0, %122 ], !dbg !2351
    #dbg_value(i32 %146, !2231, !DIExpression(), !2232)
  %147 = load i64, ptr addrspace(271) %6, align 8, !dbg !2352
  %148 = and i64 %147, 3458764513820540928, !dbg !2354
  %149 = icmp eq i64 %148, 0, !dbg !2355
  br i1 %149, label %177, label %150, !dbg !2356

150:                                              ; preds = %145
  switch i32 %24, label %155 [
    i32 81, label %151
    i32 49, label %151
  ], !dbg !2357

151:                                              ; preds = %150, %150
  %152 = sitofp i32 %146 to float, !dbg !2360
  %153 = fmul float %152, 5.000000e-01, !dbg !2362
  %154 = fptosi float %153 to i32, !dbg !2363
    #dbg_value(i32 %154, !2231, !DIExpression(), !2232)
  br label %155, !dbg !2364

155:                                              ; preds = %150, %151
  %156 = phi i32 [ %154, %151 ], [ %146, %150 ], !dbg !2232
    #dbg_value(i32 %156, !2231, !DIExpression(), !2232)
  %157 = and i64 %147, 2305843009213693952, !dbg !2365
  %158 = icmp eq i64 %157, 0, !dbg !2367
  br i1 %158, label %177, label %159, !dbg !2368

159:                                              ; preds = %155
  switch i32 %24, label %160 [
    i32 94, label %177
    i32 51, label %177
  ], !dbg !2369

160:                                              ; preds = %159
    #dbg_value(i32 %156, !2231, !DIExpression(), !2232)
  %161 = add nsw i32 %24, -95, !dbg !2372
  %162 = icmp ult i32 %161, 2, !dbg !2374
  br i1 %162, label %163, label %177, !dbg !2375

163:                                              ; preds = %160
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2376
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !2376
  %166 = icmp eq i32 %165, -1, !dbg !2379
  br i1 %166, label %195, label %167, !dbg !2380

167:                                              ; preds = %163
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 12, !dbg !2381
  %169 = getelementptr inbounds i32, ptr addrspace(271) %168, i32 %165, !dbg !2383
  %170 = load i32, ptr addrspace(271) %169, align 4, !dbg !2383
  %171 = and i32 %170, 134217728, !dbg !2384
  %172 = icmp eq i32 %171, 0, !dbg !2385
  br i1 %172, label %173, label %177, !dbg !2386

173:                                              ; preds = %167
  %174 = sitofp i32 %156 to float, !dbg !2387
  %175 = fmul float %174, 5.000000e-01, !dbg !2389
  %176 = fptosi float %175 to i32, !dbg !2390
    #dbg_value(i32 %176, !2231, !DIExpression(), !2232)
  br label %177, !dbg !2391

177:                                              ; preds = %159, %159, %155, %167, %173, %160, %145
  %178 = phi i32 [ %156, %167 ], [ %176, %173 ], [ %156, %160 ], [ %156, %155 ], [ %146, %145 ], [ 0, %159 ], [ 0, %159 ], !dbg !2232
    #dbg_value(i32 %178, !2231, !DIExpression(), !2232)
  %179 = icmp slt i32 %29, 10000, !dbg !2392
  %180 = icmp ne i32 %38, 0, !dbg !2394
  %181 = icmp eq i32 %24, 93, !dbg !2394
  %182 = select i1 %179, i1 %180, i1 false, !dbg !2394
  %183 = select i1 %182, i1 %181, i1 false, !dbg !2394
  %184 = select i1 %183, i32 %38, i32 %178, !dbg !2394
    #dbg_value(i32 %184, !2231, !DIExpression(), !2232)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !2395
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !2396
  %187 = add nsw i32 %186, %184, !dbg !2397
  store i32 %187, ptr addrspace(271) %185, align 4, !dbg !2398
  %188 = load i32, ptr addrspace(271) %19, align 4, !dbg !2399
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 132, !dbg !2400
  store i32 %188, ptr addrspace(271) %189, align 4, !dbg !2401
  %190 = load i32, ptr addrspace(271) %185, align 4, !dbg !2402
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 136, !dbg !2403
  store i32 %190, ptr addrspace(271) %191, align 4, !dbg !2404
  %192 = load i32, ptr addrspace(271) %19, align 4, !dbg !2405
  %193 = icmp slt i32 %192, %190, !dbg !2406
  %194 = zext i1 %193 to i32, !dbg !2407
  br label %195, !dbg !2408

195:                                              ; preds = %53, %43, %2, %163, %85, %177
  %196 = phi i32 [ %194, %177 ], [ 0, %163 ], [ 0, %85 ], [ 0, %2 ], [ 0, %43 ], [ 0, %53 ], !dbg !2232
  ret i32 %196, !dbg !2409
}

; Function Attrs: noimplicitfloat
declare !dbg !2410 dso_local ptr @BtlCharApi_GetSkillTable(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2431 dso_local i32 @BtlCharApi_GetHp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_TestMove(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2432 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !2446
    #dbg_assign(i1 poison, !2435, !DIExpression(), !2446, ptr %2, !DIExpression(), !2447)
    #dbg_value(ptr %0, !2434, !DIExpression(), !2447)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2448
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !2449
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2450
    #dbg_value(ptr addrspace(271) %4, !2437, !DIExpression(), !2447)
    #dbg_value(i32 0, !2438, !DIExpression(), !2447)
  %5 = load i32, ptr %0, align 8, !dbg !2451
  %6 = tail call ptr @BtlCharApi_GetMoveTable(i32 noundef %5) #12, !dbg !2452
    #dbg_value(ptr addrspace(271) poison, !2439, !DIExpression(), !2447)
  %7 = load i32, ptr %0, align 8, !dbg !2453
  %8 = tail call i32 @BtlSide_GetBlast(i32 noundef %7) #12, !dbg !2454
  %9 = sdiv i32 %8, 100000, !dbg !2455
    #dbg_value(i32 %9, !2440, !DIExpression(), !2447)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !2456
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2456
  %12 = add nsw i32 %11, -92, !dbg !2457
    #dbg_value(i32 %12, !2441, !DIExpression(), !2447)
  %13 = load i32, ptr %0, align 8, !dbg !2458
  %14 = tail call i32 @BtlCharApi_GetHp(i32 noundef %13) #12, !dbg !2459
    #dbg_value(i32 %14, !2442, !DIExpression(), !2447)
  %15 = load i32, ptr %0, align 8, !dbg !2460
  %16 = sext i32 %15 to i64, !dbg !2461
  %17 = getelementptr inbounds i32, ptr @gPortTarget, i64 %16, !dbg !2461
  %18 = load i32, ptr %17, align 4, !dbg !2461
  %19 = tail call i32 @BtlCharApi_GetStunTimer(i32 noundef %18) #12, !dbg !2462
    #dbg_value(i32 %19, !2443, !DIExpression(), !2447)
  %20 = icmp ugt i32 %12, 8, !dbg !2463
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2465
  br i1 %20, label %129, label %22, !dbg !2465

22:                                               ; preds = %1
  %23 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2466
    #dbg_value(ptr addrspace(271) %23, !2439, !DIExpression(), !2447)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2467
  store i32 -1, ptr addrspace(271) %24, align 4, !dbg !2468
    #dbg_value(i32 0, !2444, !DIExpression(), !2447)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 158
    #dbg_value(i32 0, !2438, !DIExpression(), !2447)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16
  %28 = icmp slt i32 %19, 31
  %29 = icmp slt i32 %14, 10000
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 148
  %31 = load i8, ptr addrspace(271) %25, align 1, !dbg !2469
  %32 = sext i8 %31 to i32, !dbg !2469
  %33 = icmp eq i32 %12, %32, !dbg !2473
  br i1 %33, label %34, label %70, !dbg !2474

34:                                               ; preds = %22
  %35 = load i32, ptr addrspace(271) %26, align 4, !dbg !2475
  %36 = icmp sgt i32 %35, 0, !dbg !2477
  br i1 %36, label %70, label %37, !dbg !2478

37:                                               ; preds = %34
    #dbg_value(i32 0, !2445, !DIExpression(), !2447)
  switch i32 %11, label %61 [
    i32 92, label %38
    i32 98, label %53
    i32 97, label %49
  ], !dbg !2479

38:                                               ; preds = %37
  %39 = load i16, ptr addrspace(271) %27, align 2, !dbg !2480
  %40 = icmp eq i16 %39, 1, !dbg !2483
  br i1 %40, label %41, label %48, !dbg !2484

41:                                               ; preds = %38
  %42 = load i32, ptr %0, align 8, !dbg !2485
  %43 = sext i32 %42 to i64, !dbg !2488
  %44 = getelementptr inbounds i32, ptr @gPortTarget, i64 %43, !dbg !2488
  %45 = load i32, ptr %44, align 4, !dbg !2488
  %46 = tail call i32 @BtlCharApi_TestFlag05(i32 noundef %45) #12, !dbg !2489
  %47 = icmp eq i32 %46, 0, !dbg !2490
    #dbg_value(i32 poison, !2445, !DIExpression(), !2447)
  br i1 %47, label %70, label %61, !dbg !2491

48:                                               ; preds = %38
    #dbg_value(i32 poison, !2445, !DIExpression(), !2447)
  br i1 %28, label %61, label %70, !dbg !2493

49:                                               ; preds = %37
  %50 = load i32, ptr %0, align 8, !dbg !2494
  %51 = tail call i32 @BtlCharApi_IsMoveFlag100(i32 noundef %50, i32 noundef 0) #12, !dbg !2496
  %52 = icmp eq i32 %51, 0, !dbg !2497
  br i1 %52, label %57, label %61, !dbg !2498

53:                                               ; preds = %37
  %54 = load i32, ptr %0, align 8, !dbg !2499
  %55 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %54) #12, !dbg !2500
  %56 = icmp eq i32 %55, 0, !dbg !2501
    #dbg_value(i32 poison, !2445, !DIExpression(), !2447)
  br i1 %56, label %61, label %70, !dbg !2502

57:                                               ; preds = %49
  %58 = load i32, ptr %0, align 8, !dbg !2503
  %59 = tail call i32 @BtlCharApi_IsMoveSlotActive(i32 noundef %58, i32 noundef 0) #12, !dbg !2506
  %60 = icmp eq i32 %59, 0, !dbg !2507
    #dbg_value(i32 poison, !2445, !DIExpression(), !2447)
  br i1 %60, label %61, label %70, !dbg !2508

61:                                               ; preds = %53, %48, %41, %37, %49, %57
  %62 = load i16, ptr addrspace(271) %27, align 2, !dbg !2509
  %63 = icmp eq i16 %62, 23, !dbg !2511
  %64 = select i1 %63, i1 %29, i1 false, !dbg !2512
  br i1 %64, label %70, label %65, !dbg !2512

65:                                               ; preds = %61
  %66 = load i8, ptr addrspace(271) %30, align 1, !dbg !2513
  %67 = sext i8 %66 to i32, !dbg !2513
  %68 = icmp slt i32 %9, %67, !dbg !2515
  br i1 %68, label %70, label %69, !dbg !2516

69:                                               ; preds = %65
    #dbg_value(i32 1, !2438, !DIExpression(), !2447)
  store i32 0, ptr %2, align 16, !dbg !2517
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !2518
  br label %70, !dbg !2519

70:                                               ; preds = %53, %48, %41, %65, %61, %57, %34, %22, %69
  %71 = phi i1 [ true, %22 ], [ true, %34 ], [ true, %57 ], [ true, %61 ], [ true, %65 ], [ false, %69 ], [ true, %41 ], [ true, %48 ], [ true, %53 ], !dbg !2447
  %72 = phi ptr [ %2, %22 ], [ %2, %34 ], [ %2, %57 ], [ %2, %61 ], [ %2, %65 ], [ %21, %69 ], [ %2, %41 ], [ %2, %48 ], [ %2, %53 ], !dbg !2447
    #dbg_value(i64 poison, !2438, !DIExpression(), !2447)
    #dbg_value(i32 1, !2444, !DIExpression(), !2447)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 159, !dbg !2469
  %74 = load i8, ptr addrspace(271) %73, align 1, !dbg !2469
  %75 = sext i8 %74 to i32, !dbg !2469
  %76 = icmp eq i32 %12, %75, !dbg !2520
  br i1 %76, label %77, label %116, !dbg !2521

77:                                               ; preds = %70
  %78 = load i32, ptr addrspace(271) %26, align 4, !dbg !2475
  %79 = icmp sgt i32 %78, 0, !dbg !2522
  br i1 %79, label %116, label %80, !dbg !2523

80:                                               ; preds = %77
    #dbg_value(i32 0, !2445, !DIExpression(), !2447)
  switch i32 %11, label %105 [
    i32 92, label %93
    i32 98, label %89
    i32 97, label %81
  ], !dbg !2524

81:                                               ; preds = %80
  %82 = load i32, ptr %0, align 8, !dbg !2494
  %83 = tail call i32 @BtlCharApi_IsMoveFlag100(i32 noundef %82, i32 noundef 1) #12, !dbg !2496
  %84 = icmp eq i32 %83, 0, !dbg !2525
  br i1 %84, label %85, label %105, !dbg !2526

85:                                               ; preds = %81
  %86 = load i32, ptr %0, align 8, !dbg !2503
  %87 = tail call i32 @BtlCharApi_IsMoveSlotActive(i32 noundef %86, i32 noundef 1) #12, !dbg !2506
  %88 = icmp eq i32 %87, 0, !dbg !2527
    #dbg_value(i32 poison, !2445, !DIExpression(), !2447)
  br i1 %88, label %105, label %116, !dbg !2528

89:                                               ; preds = %80
  %90 = load i32, ptr %0, align 8, !dbg !2499
  %91 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %90) #12, !dbg !2500
  %92 = icmp eq i32 %91, 0, !dbg !2529
    #dbg_value(i32 poison, !2445, !DIExpression(), !2447)
  br i1 %92, label %105, label %116, !dbg !2530

93:                                               ; preds = %80
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 18, !dbg !2480
  %95 = load i16, ptr addrspace(271) %94, align 2, !dbg !2480
  %96 = icmp eq i16 %95, 1, !dbg !2531
  br i1 %96, label %98, label %97, !dbg !2532

97:                                               ; preds = %93
    #dbg_value(i32 poison, !2445, !DIExpression(), !2447)
  br i1 %28, label %105, label %116, !dbg !2533

98:                                               ; preds = %93
  %99 = load i32, ptr %0, align 8, !dbg !2485
  %100 = sext i32 %99 to i64, !dbg !2488
  %101 = getelementptr inbounds i32, ptr @gPortTarget, i64 %100, !dbg !2488
  %102 = load i32, ptr %101, align 4, !dbg !2488
  %103 = tail call i32 @BtlCharApi_TestFlag05(i32 noundef %102) #12, !dbg !2489
  %104 = icmp eq i32 %103, 0, !dbg !2534
    #dbg_value(i32 poison, !2445, !DIExpression(), !2447)
  br i1 %104, label %116, label %105, !dbg !2535

105:                                              ; preds = %98, %97, %89, %85, %81, %80
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 18, !dbg !2509
  %107 = load i16, ptr addrspace(271) %106, align 2, !dbg !2509
  %108 = icmp eq i16 %107, 23, !dbg !2536
  %109 = select i1 %108, i1 %29, i1 false, !dbg !2537
  br i1 %109, label %116, label %110, !dbg !2537

110:                                              ; preds = %105
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 149, !dbg !2513
  %112 = load i8, ptr addrspace(271) %111, align 1, !dbg !2513
  %113 = sext i8 %112 to i32, !dbg !2513
  %114 = icmp slt i32 %9, %113, !dbg !2538
  br i1 %114, label %116, label %115, !dbg !2539

115:                                              ; preds = %110
    #dbg_value(i64 poison, !2438, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2447)
  store i32 1, ptr %72, align 4, !dbg !2540
  store i32 1, ptr addrspace(271) %24, align 4, !dbg !2541
    #dbg_value(i32 2, !2444, !DIExpression(), !2447)
  br label %117, !dbg !2542

116:                                              ; preds = %110, %105, %98, %97, %89, %85, %77, %70
    #dbg_value(i64 poison, !2438, !DIExpression(), !2447)
    #dbg_value(i32 2, !2444, !DIExpression(), !2447)
  br i1 %71, label %129, label %117, !dbg !2544

117:                                              ; preds = %115, %116
  %118 = phi i1 [ %71, %115 ], [ true, %116 ]
  %119 = tail call i32 @AiThink_TestWeighted(ptr noundef nonnull %0, i32 noundef 0) #14, !dbg !2545
  %120 = icmp eq i32 %119, 0, !dbg !2547
  br i1 %120, label %129, label %121, !dbg !2548

121:                                              ; preds = %117
  br i1 %118, label %126, label %122, !dbg !2549

122:                                              ; preds = %121
  %123 = tail call i32 @Rand_Range(i32 noundef 2) #12, !dbg !2551
  %124 = zext i32 %123 to i64, !dbg !2553
  %125 = getelementptr inbounds nuw i32, ptr %2, i64 %124, !dbg !2553
  br label %126

126:                                              ; preds = %121, %122
  %127 = phi ptr [ %125, %122 ], [ %2, %121 ]
  %128 = load i32, ptr %127, align 4, !dbg !2554
  store i32 %128, ptr addrspace(271) %24, align 4, !dbg !2554
  br label %129, !dbg !2555

129:                                              ; preds = %117, %116, %1, %126
  %130 = phi i32 [ 1, %126 ], [ 0, %1 ], [ 0, %116 ], [ 0, %117 ], !dbg !2447
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2556
  ret i32 %130, !dbg !2557
}

; Function Attrs: noimplicitfloat
declare !dbg !2558 dso_local ptr @BtlCharApi_GetMoveTable(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2571 dso_local i32 @BtlCharApi_GetStunTimer(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2572 dso_local i32 @BtlCharApi_TestFlag05(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2573 dso_local i32 @BtlCharApi_IsMoveFlag100(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare dso_local i32 @BtlCharApi_IsMoveSlotActive(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_TestSkill(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2574 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !2595
    #dbg_assign(i1 poison, !2577, !DIExpression(), !2595, ptr %2, !DIExpression(), !2596)
    #dbg_value(ptr %0, !2576, !DIExpression(), !2596)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2597
    #dbg_value(i32 2, !2589, !DIExpression(), !2596)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !2598
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2599
    #dbg_value(ptr addrspace(271) %4, !2579, !DIExpression(), !2596)
    #dbg_value(i32 0, !2581, !DIExpression(), !2596)
    #dbg_value(i32 0, !2582, !DIExpression(), !2596)
  %5 = load i32, ptr %0, align 8, !dbg !2600
  %6 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %5) #12, !dbg !2601
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2602
    #dbg_value(ptr addrspace(271) %7, !2586, !DIExpression(), !2596)
    #dbg_value(i32 0, !2583, !DIExpression(), !2596)
    #dbg_value(i32 1, !2585, !DIExpression(), !2596)
  %8 = load i32, ptr %0, align 8, !dbg !2603
  %9 = tail call i32 @BtlSide_GetKi(i32 noundef %8) #12, !dbg !2604
    #dbg_value(i32 %9, !2578, !DIExpression(), !2596)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !2605
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2605
  %12 = add nsw i32 %11, -101, !dbg !2606
    #dbg_value(i32 %12, !2580, !DIExpression(), !2596)
  %13 = load i32, ptr %0, align 8, !dbg !2607
  %14 = tail call i32 @BtlCharApi_GetHp(i32 noundef %13) #12, !dbg !2608
    #dbg_value(i32 %14, !2584, !DIExpression(), !2596)
  %15 = load i32, ptr %0, align 8, !dbg !2609
  %16 = tail call i32 @BtlCharApi_GetOppSkillClass(i32 noundef %15) #12, !dbg !2610
    #dbg_value(i32 %16, !2588, !DIExpression(), !2596)
  %17 = load i32, ptr %0, align 8, !dbg !2611
  %18 = sext i32 %17 to i64, !dbg !2612
  %19 = getelementptr inbounds i32, ptr @gPortTarget, i64 %18, !dbg !2612
  %20 = load i32, ptr %19, align 4, !dbg !2612
  %21 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %20) #12, !dbg !2613
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !2614
    #dbg_value(ptr addrspace(271) %22, !2587, !DIExpression(), !2596)
  %23 = load i32, ptr %0, align 8, !dbg !2615
  %24 = tail call i32 @BtlCharApi_GetUnkE40(i32 noundef %23) #12, !dbg !2617
  %25 = icmp eq i32 %24, 0, !dbg !2618
  br i1 %25, label %26, label %181, !dbg !2619

26:                                               ; preds = %1
  %27 = load i32, ptr addrspace(271) %10, align 4, !dbg !2620
  %28 = sext i32 %27 to i64, !dbg !2622
  %29 = getelementptr inbounds i32, ptr @D_002EDA70, i64 %28, !dbg !2622
  %30 = load i32, ptr %29, align 4, !dbg !2622
  %31 = icmp ne i32 %30, 107, !dbg !2623
  %32 = icmp eq i32 %30, 106
  br i1 %32, label %33, label %40, !dbg !2624

33:                                               ; preds = %26
    #dbg_value(i32 1, !2583, !DIExpression(), !2596)
  %34 = icmp eq i32 %16, -1, !dbg !2625
  br i1 %34, label %43, label %35, !dbg !2629

35:                                               ; preds = %33
  %36 = getelementptr inbounds i32, ptr addrspace(271) %22, i32 %16, !dbg !2630
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !2630
  %38 = and i32 %37, 256, !dbg !2633
  %39 = icmp eq i32 %38, 0, !dbg !2634
  br label %43

40:                                               ; preds = %26
    #dbg_value(i32 poison, !2582, !DIExpression(), !2596)
    #dbg_value(i32 poison, !2583, !DIExpression(), !2596)
    #dbg_value(i32 poison, !2585, !DIExpression(), !2596)
  %41 = icmp ugt i32 %12, 6, !dbg !2635
  %42 = and i1 %41, %31, !dbg !2637
  br i1 %42, label %181, label %43, !dbg !2637

43:                                               ; preds = %33, %35, %40
  %44 = phi i1 [ true, %40 ], [ %39, %35 ], [ true, %33 ]
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2638
  store i32 -1, ptr addrspace(271) %45, align 4, !dbg !2639
  %46 = load i32, ptr %29, align 4, !dbg !2640
  %47 = icmp eq i32 %46, 94, !dbg !2642
  br i1 %47, label %48, label %56, !dbg !2643

48:                                               ; preds = %43
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !2644
  %50 = load float, ptr %49, align 8, !dbg !2647
  %51 = fmul float %50, 1.500000e+00, !dbg !2648
  %52 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2649
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !2650
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !2650
  %55 = fcmp olt float %51, %54, !dbg !2651
  br i1 %55, label %181, label %56, !dbg !2652

56:                                               ; preds = %48, %43
  %57 = load i32, ptr %0, align 8, !dbg !2653
  %58 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %57) #12, !dbg !2655
  %59 = icmp eq i32 %58, 0, !dbg !2656
  %60 = select i1 %59, i32 1, i32 2, !dbg !2657
    #dbg_value(i32 %60, !2589, !DIExpression(), !2596)
    #dbg_value(i32 %60, !2590, !DIExpression(), !2596)
    #dbg_value(i32 0, !2581, !DIExpression(), !2596)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 357
  %62 = icmp eq i32 %16, -1
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 30
  %64 = getelementptr inbounds i16, ptr addrspace(271) %63, i32 %16
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 30
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 147
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 147
  %68 = getelementptr inbounds i8, ptr addrspace(271) %67, i32 %16
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12
  %70 = icmp sgt i32 %14, 10000
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 412
  br label %73, !dbg !2658

73:                                               ; preds = %56, %153
  %74 = phi i32 [ 0, %56 ], [ %154, %153 ]
  %75 = phi i32 [ %60, %56 ], [ %155, %153 ]
    #dbg_value(i32 %74, !2581, !DIExpression(), !2596)
    #dbg_value(i32 %75, !2590, !DIExpression(), !2596)
  br i1 %31, label %81, label %76, !dbg !2659

76:                                               ; preds = %73
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %75, !dbg !2663
  %78 = load i8, ptr addrspace(271) %77, align 1, !dbg !2663
  %79 = add i8 %78, -1, !dbg !2666
  %80 = icmp ult i8 %79, 2, !dbg !2666
  br i1 %80, label %116, label %153, !dbg !2666

81:                                               ; preds = %73
  br i1 %32, label %82, label %111, !dbg !2667

82:                                               ; preds = %81
  br i1 %44, label %83, label %101, !dbg !2669

83:                                               ; preds = %82
  %84 = getelementptr inbounds nuw i32, ptr addrspace(271) %7, i32 %75, !dbg !2672
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !2672
  %86 = and i32 %85, 256, !dbg !2675
  %87 = icmp eq i32 %86, 0, !dbg !2676
  br i1 %87, label %88, label %153, !dbg !2677

88:                                               ; preds = %83
  br i1 %62, label %116, label %89, !dbg !2678

89:                                               ; preds = %88
  %90 = load i16, ptr addrspace(271) %64, align 2, !dbg !2680
  %91 = getelementptr inbounds nuw i16, ptr addrspace(271) %65, i32 %75, !dbg !2683
  %92 = load i16, ptr addrspace(271) %91, align 2, !dbg !2683
  %93 = icmp sgt i16 %90, %92, !dbg !2684
  br i1 %93, label %153, label %94, !dbg !2685

94:                                               ; preds = %89
  %95 = icmp eq i16 %90, %92, !dbg !2686
  br i1 %95, label %96, label %116, !dbg !2688

96:                                               ; preds = %94
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 %75, !dbg !2689
  %98 = load i8, ptr addrspace(271) %97, align 1, !dbg !2689
  %99 = load i8, ptr addrspace(271) %68, align 1, !dbg !2690
  %100 = icmp slt i8 %98, %99, !dbg !2691
  br i1 %100, label %153, label %116, !dbg !2692

101:                                              ; preds = %82
  br i1 %62, label %107, label %102, !dbg !2693

102:                                              ; preds = %101
  %103 = load i16, ptr addrspace(271) %64, align 2, !dbg !2695
  %104 = getelementptr inbounds nuw i16, ptr addrspace(271) %65, i32 %75, !dbg !2698
  %105 = load i16, ptr addrspace(271) %104, align 2, !dbg !2698
  %106 = icmp sgt i16 %103, %105, !dbg !2699
  br i1 %106, label %153, label %116, !dbg !2700

107:                                              ; preds = %101
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %75, !dbg !2701
  %109 = load i8, ptr addrspace(271) %108, align 1, !dbg !2701
  %110 = icmp eq i8 %109, 3, !dbg !2703
  br i1 %110, label %116, label %153, !dbg !2704

111:                                              ; preds = %81
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %75, !dbg !2705
  %113 = load i8, ptr addrspace(271) %112, align 1, !dbg !2705
  %114 = sext i8 %113 to i32, !dbg !2705
  %115 = icmp eq i32 %12, %114, !dbg !2707
  br i1 %115, label %116, label %153, !dbg !2708

116:                                              ; preds = %76, %102, %107, %88, %96, %94, %111
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %75, !dbg !2709
  %118 = load i8, ptr addrspace(271) %117, align 1, !dbg !2709
  %119 = icmp eq i8 %118, 5, !dbg !2711
  br i1 %119, label %120, label %134, !dbg !2712

120:                                              ; preds = %116
  %121 = tail call i32 @BtlChar_IsStage4Or27() #12, !dbg !2713
  %122 = icmp eq i32 %121, 0, !dbg !2714
  br i1 %122, label %134, label %123, !dbg !2715

123:                                              ; preds = %120
  %124 = load i32, ptr %0, align 8, !dbg !2716
  %125 = tail call i32 @BtlCharApi_TestPoseBit80(i32 noundef %124, i32 noundef 1) #12, !dbg !2719
  %126 = icmp eq i32 %125, 0, !dbg !2720
  br i1 %126, label %153, label %127, !dbg !2721

127:                                              ; preds = %123
  %128 = load i32, ptr %0, align 8, !dbg !2722
  %129 = sext i32 %128 to i64, !dbg !2724
  %130 = getelementptr inbounds i32, ptr @gPortTarget, i64 %129, !dbg !2724
  %131 = load i32, ptr %130, align 4, !dbg !2724
  %132 = tail call i32 @BtlCharApi_TestPoseBit80(i32 noundef %131, i32 noundef 1) #12, !dbg !2725
  %133 = icmp eq i32 %132, 0, !dbg !2726
  br i1 %133, label %153, label %134, !dbg !2727

134:                                              ; preds = %127, %120, %116
  %135 = getelementptr inbounds nuw i32, ptr addrspace(271) %69, i32 %75, !dbg !2728
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !2728
  %137 = and i32 %136, 8192, !dbg !2730
  %138 = icmp eq i32 %137, 0, !dbg !2731
  br i1 %138, label %139, label %144, !dbg !2732

139:                                              ; preds = %134
  %140 = getelementptr inbounds nuw i16, ptr addrspace(271) %71, i32 %75, !dbg !2733
  %141 = load i16, ptr addrspace(271) %140, align 2, !dbg !2733
  %142 = icmp eq i16 %141, 640, !dbg !2734
  %143 = select i1 %142, i1 %70, i1 false, !dbg !2735
  br i1 %143, label %153, label %145, !dbg !2735

144:                                              ; preds = %134
  br i1 %70, label %153, label %145, !dbg !2736

145:                                              ; preds = %144, %139
  %146 = getelementptr inbounds nuw i32, ptr addrspace(271) %72, i32 %75, !dbg !2739
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !2739
  %148 = icmp slt i32 %9, %147, !dbg !2741
  br i1 %148, label %153, label %149, !dbg !2742

149:                                              ; preds = %145
  %150 = add nsw i32 %74, 1, !dbg !2743
    #dbg_value(i32 %150, !2581, !DIExpression(), !2596)
  %151 = sext i32 %74 to i64, !dbg !2744
  %152 = getelementptr inbounds i32, ptr %2, i64 %151, !dbg !2744
  store i32 %75, ptr %152, align 4, !dbg !2745
  br label %153, !dbg !2746

153:                                              ; preds = %76, %139, %145, %144, %127, %123, %111, %107, %102, %96, %89, %83, %149
  %154 = phi i32 [ %74, %76 ], [ %74, %123 ], [ %74, %127 ], [ %74, %144 ], [ %74, %145 ], [ %150, %149 ], [ %74, %139 ], [ %74, %83 ], [ %74, %89 ], [ %74, %96 ], [ %74, %102 ], [ %74, %107 ], [ %74, %111 ], !dbg !2596
    #dbg_value(i32 %154, !2581, !DIExpression(), !2596)
  %155 = add nsw i32 %75, -1, !dbg !2747
    #dbg_value(i32 %155, !2590, !DIExpression(), !2596)
  %156 = icmp sgt i32 %75, 0, !dbg !2748
  br i1 %156, label %73, label %157, !dbg !2749, !llvm.loop !2750

157:                                              ; preds = %153
  switch i32 %154, label %160 [
    i32 0, label %181
    i32 1, label %158
  ], !dbg !2753

158:                                              ; preds = %157
  %159 = load i32, ptr %2, align 16, !dbg !2755
  br label %173, !dbg !2758

160:                                              ; preds = %157
  %161 = icmp sgt i32 %154, 1, !dbg !2760
  br i1 %161, label %162, label %175, !dbg !2761

162:                                              ; preds = %160
  %163 = load i32, ptr %2, align 16, !dbg !2762
  %164 = icmp eq i32 %163, 2, !dbg !2765
  br i1 %164, label %165, label %168, !dbg !2766

165:                                              ; preds = %162
  %166 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !2767
  %167 = icmp slt i32 %166, 50, !dbg !2768
  br i1 %167, label %173, label %168, !dbg !2769

168:                                              ; preds = %165, %162
  %169 = tail call i32 @Rand_Range(i32 noundef %154) #12, !dbg !2770
  %170 = zext i32 %169 to i64, !dbg !2772
  %171 = getelementptr inbounds nuw i32, ptr %2, i64 %170, !dbg !2772
  %172 = load i32, ptr %171, align 4, !dbg !2773
  br label %173

173:                                              ; preds = %165, %168, %158
  %174 = phi i32 [ %159, %158 ], [ %172, %168 ], [ 2, %165 ]
  store i32 %174, ptr addrspace(271) %45, align 4, !dbg !2596
  br label %175, !dbg !2774

175:                                              ; preds = %173, %160
  %176 = load i32, ptr %0, align 8, !dbg !2774
  %177 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %176) #12, !dbg !2775
    #dbg_value(i32 %177, !2591, !DIExpression(), !2776)
    #dbg_value(ptr %0, !2594, !DIExpression(), !2776)
  %178 = tail call i32 @AiThink_TestWeighted(ptr noundef nonnull %0, i32 noundef %177) #14, !dbg !2777
  %179 = icmp eq i32 %178, 0, !dbg !2778
  br i1 %179, label %180, label %181, !dbg !2779

180:                                              ; preds = %175
  store i32 -1, ptr addrspace(271) %45, align 4, !dbg !2780
  br label %181, !dbg !2782

181:                                              ; preds = %175, %157, %48, %40, %1, %180
  %182 = phi i32 [ %154, %157 ], [ 0, %1 ], [ 0, %40 ], [ 0, %48 ], [ 0, %180 ], [ 1, %175 ], !dbg !2596
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2783
  ret i32 %182, !dbg !2784
}

; Function Attrs: noimplicitfloat
declare !dbg !2785 dso_local i32 @BtlCharApi_GetOppSkillClass(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2786 dso_local i32 @BtlCharApi_GetUnkE40(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_WeightedIfBit0(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !2787 {
    #dbg_value(ptr %0, !2789, !DIExpression(), !2791)
    #dbg_value(i8 %1, !2790, !DIExpression(), !2791)
  %3 = load i32, ptr %0, align 8, !dbg !2792
  %4 = tail call i32 @BtlCharApi_GetParamUnk14(i32 noundef %3) #12, !dbg !2794
  %5 = and i32 %4, 1, !dbg !2795
  %6 = icmp eq i32 %5, 0, !dbg !2796
  br i1 %6, label %9, label %7, !dbg !2797

7:                                                ; preds = %2
  %8 = tail call i32 @AiThink_TestWeighted(ptr noundef nonnull %0, i32 noundef 0) #14, !dbg !2798
  br label %9, !dbg !2800

9:                                                ; preds = %2, %7
  %10 = phi i32 [ %8, %7 ], [ 0, %2 ], !dbg !2791
  ret i32 %10, !dbg !2801
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_MiscRate0Or3(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !2802 {
    #dbg_value(ptr %0, !2804, !DIExpression(), !2813)
    #dbg_value(i8 %1, !2805, !DIExpression(), !2813)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2814
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2815
    #dbg_value(ptr addrspace(271) %4, !2806, !DIExpression(), !2813)
  %5 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2816
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !2817
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !2818
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2819
  %9 = load i32, ptr %8, align 4, !dbg !2819
  %10 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %7, i32 %9, !dbg !2820
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2821
    #dbg_value(ptr addrspace(271) %11, !2807, !DIExpression(), !2813)
    #dbg_value(ptr addrspace(271) %11, !2808, !DIExpression(DW_OP_plus_uconst, 696, DW_OP_stack_value), !2813)
    #dbg_value(ptr addrspace(271) %11, !2809, !DIExpression(DW_OP_plus_uconst, 1400, DW_OP_stack_value), !2813)
  %12 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !2822
    #dbg_value(i32 %12, !2810, !DIExpression(), !2813)
  %13 = tail call i32 @BtlChar_IsStage4Or27() #12, !dbg !2823
    #dbg_value(i32 %13, !2811, !DIExpression(), !2813)
  switch i8 %1, label %34 [
    i8 0, label %14
    i8 1, label %24
  ], !dbg !2824

14:                                               ; preds = %2
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1400, !dbg !2825
    #dbg_value(ptr addrspace(271) %15, !2809, !DIExpression(), !2813)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 696, !dbg !2826
    #dbg_value(ptr addrspace(271) %16, !2808, !DIExpression(), !2813)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2827
  %18 = load i32, ptr %17, align 8, !dbg !2827
  %19 = load i8, ptr addrspace(271) %16, align 1, !dbg !2829
  %20 = zext i8 %19 to i32, !dbg !2829
  %21 = load i8, ptr addrspace(271) %15, align 1, !dbg !2830
  %22 = zext i8 %21 to i32, !dbg !2830
  %23 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %18, i32 noundef %20, i32 noundef %22) #12, !dbg !2831
    #dbg_value(i32 %23, !2812, !DIExpression(), !2813)
  br label %34, !dbg !2832

24:                                               ; preds = %2
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2833
  %26 = load i32, ptr %25, align 8, !dbg !2833
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 699, !dbg !2834
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !2834
  %29 = zext i8 %28 to i32, !dbg !2834
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1403, !dbg !2835
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !2835
  %32 = zext i8 %31 to i32, !dbg !2835
  %33 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %26, i32 noundef %29, i32 noundef %32) #12, !dbg !2836
    #dbg_value(i32 %33, !2812, !DIExpression(), !2813)
  br label %34, !dbg !2837

34:                                               ; preds = %2, %24, %14
  %35 = phi i32 [ %33, %24 ], [ %23, %14 ], [ 0, %2 ], !dbg !2838
    #dbg_value(i32 %35, !2812, !DIExpression(), !2813)
  %36 = icmp eq i32 %13, 0, !dbg !2839
  br i1 %36, label %44, label %37, !dbg !2841

37:                                               ; preds = %34
  %38 = load i32, ptr %0, align 8, !dbg !2842
  %39 = sext i32 %38 to i64, !dbg !2843
  %40 = getelementptr inbounds i32, ptr @gPortTarget, i64 %39, !dbg !2843
  %41 = load i32, ptr %40, align 4, !dbg !2843
  %42 = tail call i32 @BtlCharApi_TestPoseBit80(i32 noundef %41, i32 noundef 1) #12, !dbg !2844
  %43 = icmp eq i32 %42, 0, !dbg !2845
  br i1 %43, label %49, label %44, !dbg !2846

44:                                               ; preds = %37, %34
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !2847
  store i32 %12, ptr addrspace(271) %45, align 4, !dbg !2848
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !2849
  store i32 %35, ptr addrspace(271) %46, align 4, !dbg !2850
  %47 = icmp slt i32 %12, %35, !dbg !2851
  %48 = zext i1 %47 to i32, !dbg !2852
  br label %49, !dbg !2853

49:                                               ; preds = %37, %44
  %50 = phi i32 [ %48, %44 ], [ 0, %37 ], !dbg !2813
  ret i32 %50, !dbg !2854
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_MiscRate1(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !2855 {
    #dbg_value(ptr %0, !2857, !DIExpression(), !2863)
    #dbg_value(i8 %1, !2858, !DIExpression(), !2863)
  %3 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2864
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2865
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !2866
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2867
  %7 = load i32, ptr %6, align 4, !dbg !2867
  %8 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %5, i32 %7, !dbg !2868
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2869
    #dbg_value(ptr addrspace(271) %9, !2859, !DIExpression(), !2863)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2870
  %11 = load i32, ptr %10, align 8, !dbg !2870
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 697, !dbg !2871
  %13 = load i8, ptr addrspace(271) %12, align 1, !dbg !2871
  %14 = zext i8 %13 to i32, !dbg !2871
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1401, !dbg !2872
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !2872
  %17 = zext i8 %16 to i32, !dbg !2872
  %18 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %11, i32 noundef %14, i32 noundef %17) #12, !dbg !2873
    #dbg_value(i32 %18, !2860, !DIExpression(), !2863)
  %19 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !2874
    #dbg_value(i32 %19, !2861, !DIExpression(), !2863)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2875
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !2876
    #dbg_value(ptr addrspace(271) %21, !2862, !DIExpression(), !2863)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 132, !dbg !2877
  store i32 %19, ptr addrspace(271) %22, align 4, !dbg !2878
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 136, !dbg !2879
  store i32 %18, ptr addrspace(271) %23, align 8, !dbg !2880
  %24 = icmp slt i32 %19, %18, !dbg !2881
  %25 = zext i1 %24 to i32, !dbg !2882
  ret i32 %25, !dbg !2883
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_MiscRate2(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !2884 {
    #dbg_value(ptr %0, !2886, !DIExpression(), !2892)
    #dbg_value(i8 %1, !2887, !DIExpression(), !2892)
  %3 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2893
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2894
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !2895
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2896
  %7 = load i32, ptr %6, align 4, !dbg !2896
  %8 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %5, i32 %7, !dbg !2897
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2898
    #dbg_value(ptr addrspace(271) %9, !2888, !DIExpression(), !2892)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2899
  %11 = load i32, ptr %10, align 8, !dbg !2899
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 698, !dbg !2900
  %13 = load i8, ptr addrspace(271) %12, align 1, !dbg !2900
  %14 = zext i8 %13 to i32, !dbg !2900
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1402, !dbg !2901
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !2901
  %17 = zext i8 %16 to i32, !dbg !2901
  %18 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %11, i32 noundef %14, i32 noundef %17) #12, !dbg !2902
    #dbg_value(i32 %18, !2889, !DIExpression(), !2892)
  %19 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !2903
    #dbg_value(i32 %19, !2890, !DIExpression(), !2892)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2904
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !2905
    #dbg_value(ptr addrspace(271) %21, !2891, !DIExpression(), !2892)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 132, !dbg !2906
  store i32 %19, ptr addrspace(271) %22, align 4, !dbg !2907
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 136, !dbg !2908
  store i32 %18, ptr addrspace(271) %23, align 8, !dbg !2909
  %24 = icmp slt i32 %19, %18, !dbg !2910
  %25 = zext i1 %24 to i32, !dbg !2911
  ret i32 %25, !dbg !2912
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_MiscRate4(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !2913 {
    #dbg_value(ptr %0, !2915, !DIExpression(), !2921)
    #dbg_value(i8 %1, !2916, !DIExpression(), !2921)
  %3 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2922
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !2923
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !2924
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2925
  %7 = load i32, ptr %6, align 4, !dbg !2925
  %8 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %5, i32 %7, !dbg !2926
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2927
    #dbg_value(ptr addrspace(271) %9, !2917, !DIExpression(), !2921)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2928
  %11 = load i32, ptr %10, align 8, !dbg !2928
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 700, !dbg !2929
  %13 = load i8, ptr addrspace(271) %12, align 1, !dbg !2929
  %14 = zext i8 %13 to i32, !dbg !2929
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1404, !dbg !2930
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !2930
  %17 = zext i8 %16 to i32, !dbg !2930
  %18 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %11, i32 noundef %14, i32 noundef %17) #12, !dbg !2931
    #dbg_value(i32 %18, !2918, !DIExpression(), !2921)
  %19 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !2932
    #dbg_value(i32 %19, !2919, !DIExpression(), !2921)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2933
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !2934
    #dbg_value(ptr addrspace(271) %21, !2920, !DIExpression(), !2921)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 132, !dbg !2935
  store i32 %19, ptr addrspace(271) %22, align 4, !dbg !2936
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 136, !dbg !2937
  store i32 %18, ptr addrspace(271) %23, align 8, !dbg !2938
  %24 = icmp slt i32 %19, %18, !dbg !2939
  %25 = zext i1 %24 to i32, !dbg !2940
  ret i32 %25, !dbg !2941
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_React4000(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !2942 {
    #dbg_value(ptr %0, !2944, !DIExpression(), !2950)
    #dbg_value(i8 %1, !2945, !DIExpression(), !2950)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2951
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2952
    #dbg_value(ptr addrspace(271) %4, !2946, !DIExpression(), !2950)
  %5 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2953
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !2954
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !2955
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2956
  %9 = load i32, ptr %8, align 4, !dbg !2956
  %10 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %7, i32 %9, !dbg !2957
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2958
    #dbg_value(ptr addrspace(271) %11, !2947, !DIExpression(), !2950)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2959
  %13 = load i32, ptr %12, align 8, !dbg !2959
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 692, !dbg !2960
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !2960
  %16 = zext i8 %15 to i32, !dbg !2960
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1396, !dbg !2961
  %18 = load i8, ptr addrspace(271) %17, align 1, !dbg !2961
  %19 = zext i8 %18 to i32, !dbg !2961
  %20 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %13, i32 noundef %16, i32 noundef %19) #12, !dbg !2962
    #dbg_value(i32 %20, !2948, !DIExpression(), !2950)
  %21 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !2963
    #dbg_value(i32 %21, !2949, !DIExpression(), !2950)
    #dbg_value(ptr %0, !488, !DIExpression(), !2964)
    #dbg_value(i32 16384, !489, !DIExpression(), !2964)
  %22 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2966
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !2967
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 164, !dbg !2968
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !2969
    #dbg_value(ptr addrspace(271) %25, !490, !DIExpression(), !2964)
  %26 = load i32, ptr %0, align 8, !dbg !2970
  %27 = sext i32 %26 to i64, !dbg !2971
  %28 = getelementptr inbounds i32, ptr @gPortTarget, i64 %27, !dbg !2971
  %29 = load i32, ptr %28, align 4, !dbg !2971
  %30 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %29) #12, !dbg !2972
    #dbg_value(i32 %30, !502, !DIExpression(), !2964)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2973
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !2974
    #dbg_value(ptr addrspace(271) %32, !503, !DIExpression(), !2964)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 904, !dbg !2975
  %34 = getelementptr inbounds i8, ptr addrspace(271) %33, i32 %30, !dbg !2976
  %35 = load i8, ptr addrspace(271) %34, align 1, !dbg !2977
  %36 = sext i8 %35 to i32, !dbg !2978
    #dbg_value(i32 %36, !505, !DIExpression(), !2964)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16, !dbg !2979
  store i32 %30, ptr addrspace(271) %37, align 8, !dbg !2980
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 12, !dbg !2981
  store i32 %36, ptr addrspace(271) %38, align 4, !dbg !2982
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 20, !dbg !2983
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !2984
  %41 = or i32 %40, 16384, !dbg !2985
  store i32 %41, ptr addrspace(271) %39, align 4, !dbg !2986
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !2987
  store i32 %21, ptr addrspace(271) %42, align 4, !dbg !2988
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !2989
  store i32 %20, ptr addrspace(271) %43, align 8, !dbg !2990
  %44 = icmp slt i32 %21, %20, !dbg !2991
  %45 = zext i1 %44 to i32, !dbg !2992
  ret i32 %45, !dbg !2993
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_React8000(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !2994 {
    #dbg_value(ptr %0, !2996, !DIExpression(), !3002)
    #dbg_value(i8 %1, !2997, !DIExpression(), !3002)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3003
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3004
    #dbg_value(ptr addrspace(271) %4, !2998, !DIExpression(), !3002)
  %5 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3005
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !3006
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !3007
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3008
  %9 = load i32, ptr %8, align 4, !dbg !3008
  %10 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %7, i32 %9, !dbg !3009
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3010
    #dbg_value(ptr addrspace(271) %11, !2999, !DIExpression(), !3002)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3011
  %13 = load i32, ptr %12, align 8, !dbg !3011
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 693, !dbg !3012
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !3012
  %16 = zext i8 %15 to i32, !dbg !3012
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1397, !dbg !3013
  %18 = load i8, ptr addrspace(271) %17, align 1, !dbg !3013
  %19 = zext i8 %18 to i32, !dbg !3013
  %20 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %13, i32 noundef %16, i32 noundef %19) #12, !dbg !3014
    #dbg_value(i32 %20, !3000, !DIExpression(), !3002)
  %21 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !3015
    #dbg_value(i32 %21, !3001, !DIExpression(), !3002)
    #dbg_value(ptr %0, !488, !DIExpression(), !3016)
    #dbg_value(i32 32768, !489, !DIExpression(), !3016)
  %22 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3018
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !3019
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 164, !dbg !3020
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !3021
    #dbg_value(ptr addrspace(271) %25, !490, !DIExpression(), !3016)
  %26 = load i32, ptr %0, align 8, !dbg !3022
  %27 = sext i32 %26 to i64, !dbg !3023
  %28 = getelementptr inbounds i32, ptr @gPortTarget, i64 %27, !dbg !3023
  %29 = load i32, ptr %28, align 4, !dbg !3023
  %30 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %29) #12, !dbg !3024
    #dbg_value(i32 %30, !502, !DIExpression(), !3016)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3025
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !3026
    #dbg_value(ptr addrspace(271) %32, !503, !DIExpression(), !3016)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 904, !dbg !3027
  %34 = getelementptr inbounds i8, ptr addrspace(271) %33, i32 %30, !dbg !3028
  %35 = load i8, ptr addrspace(271) %34, align 1, !dbg !3029
  %36 = sext i8 %35 to i32, !dbg !3030
    #dbg_value(i32 %36, !505, !DIExpression(), !3016)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16, !dbg !3031
  store i32 %30, ptr addrspace(271) %37, align 8, !dbg !3032
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 12, !dbg !3033
  store i32 %36, ptr addrspace(271) %38, align 4, !dbg !3034
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 20, !dbg !3035
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !3036
  %41 = or i32 %40, 32768, !dbg !3037
  store i32 %41, ptr addrspace(271) %39, align 4, !dbg !3038
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !3039
  store i32 %21, ptr addrspace(271) %42, align 4, !dbg !3040
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !3041
  store i32 %20, ptr addrspace(271) %43, align 8, !dbg !3042
  %44 = icmp slt i32 %21, %20, !dbg !3043
  %45 = zext i1 %44 to i32, !dbg !3044
  ret i32 %45, !dbg !3045
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_Basic(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !3046 {
    #dbg_value(ptr %0, !3048, !DIExpression(), !3050)
    #dbg_value(i8 %1, !3049, !DIExpression(), !3050)
  %3 = tail call i32 @AiThink_TestBasic(ptr noundef %0) #14, !dbg !3051
  ret i32 %3, !dbg !3052
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_Weighted(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !3053 {
    #dbg_value(ptr %0, !3055, !DIExpression(), !3057)
    #dbg_value(i8 %1, !3056, !DIExpression(), !3057)
  %3 = tail call i32 @AiThink_TestWeighted(ptr noundef %0, i32 noundef 0) #14, !dbg !3058
  ret i32 %3, !dbg !3059
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_WeightedByHeight(ptr noundef %0, i8 noundef %1) local_unnamed_addr #0 !dbg !3060 {
  %3 = alloca %struct.AiThVec, align 8, !DIAssignID !3077
    #dbg_assign(i1 poison, !3067, !DIExpression(), !3077, ptr %3, !DIExpression(), !3078)
  %4 = alloca %struct.AiThVec, align 8, !DIAssignID !3079
    #dbg_assign(i1 poison, !3075, !DIExpression(), !3079, ptr %4, !DIExpression(), !3078)
    #dbg_value(ptr %0, !3062, !DIExpression(), !3078)
    #dbg_value(i8 %1, !3063, !DIExpression(), !3078)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3080
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3081
    #dbg_value(ptr addrspace(271) %6, !3064, !DIExpression(), !3078)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !3082
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !3083
    #dbg_value(ptr addrspace(271) %8, !3065, !DIExpression(), !3078)
  %9 = load i32, ptr %0, align 8, !dbg !3084
  %10 = tail call float @BtlCharApi_GetHeight(i32 noundef %9) #12, !dbg !3085
    #dbg_value(float %10, !3066, !DIExpression(), !3078)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3086
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3087
  %11 = load i32, ptr %0, align 8, !dbg !3088
  call void @BtlCharApi_GetPos(i32 noundef %11, ptr noundef nonnull %3) #12, !dbg !3089
  %12 = load i32, ptr %0, align 8, !dbg !3090
  %13 = sext i32 %12 to i64, !dbg !3091
  %14 = getelementptr inbounds i32, ptr @gPortTarget, i64 %13, !dbg !3091
  %15 = load i32, ptr %14, align 4, !dbg !3091
  call void @BtlCharApi_GetPos(i32 noundef %15, ptr noundef nonnull %4) #12, !dbg !3092
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3093
  %17 = load float, ptr %16, align 4, !dbg !3093
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3094
  %19 = load float, ptr %18, align 4, !dbg !3094
  %20 = fsub float %17, %19, !dbg !3095
    #dbg_value(float %20, !3076, !DIExpression(), !3078)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !3096
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3096
  %23 = sext i32 %22 to i64, !dbg !3097
  %24 = getelementptr inbounds i32, ptr @D_002EDA70, i64 %23, !dbg !3097
  %25 = load i32, ptr %24, align 4, !dbg !3098
  switch i32 %25, label %63 [
    i32 54, label %26
    i32 83, label %26
    i32 84, label %33
    i32 55, label %40
  ], !dbg !3099

26:                                               ; preds = %2, %2
  %27 = fsub float %19, %10, !dbg !3100
  %28 = fcmp olt float %17, %27, !dbg !3103
  br i1 %28, label %65, label %29, !dbg !3104

29:                                               ; preds = %26
  %30 = load i64, ptr addrspace(271) %6, align 8, !dbg !3105
  %31 = and i64 %30, 48, !dbg !3107
  %32 = icmp eq i64 %31, 0, !dbg !3108
  br i1 %32, label %65, label %63, !dbg !3109

33:                                               ; preds = %2
  %34 = fsub float %19, %10, !dbg !3110
  %35 = fcmp olt float %17, %34, !dbg !3112
  br i1 %35, label %65, label %36, !dbg !3113

36:                                               ; preds = %33
  %37 = load i64, ptr addrspace(271) %6, align 8, !dbg !3114
  %38 = and i64 %37, 32, !dbg !3116
  %39 = icmp eq i64 %38, 0, !dbg !3117
  br i1 %39, label %65, label %63, !dbg !3118

40:                                               ; preds = %2
  %41 = load i32, ptr %0, align 8, !dbg !3119
  %42 = sext i32 %41 to i64, !dbg !3121
  %43 = getelementptr inbounds i32, ptr @gPortTarget, i64 %42, !dbg !3121
  %44 = load i32, ptr %43, align 4, !dbg !3121
  %45 = call i32 @BtlCharApi_IsAnimFlag2800(i32 noundef %44) #12, !dbg !3122
  %46 = icmp eq i32 %45, 0, !dbg !3123
  br i1 %46, label %65, label %47, !dbg !3124

47:                                               ; preds = %40
  %48 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3125
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !3127
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !3127
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 8, !dbg !3128
  %52 = load float, ptr addrspace(271) %51, align 8, !dbg !3128
  %53 = load i32, ptr %0, align 8, !dbg !3129
  %54 = call float @BtlCharApi_GetRadius(i32 noundef %53) #12, !dbg !3130
  %55 = fadd float %52, %54, !dbg !3131
  %56 = fcmp ogt float %50, %55, !dbg !3132
  %57 = call float @llvm.fabs.f32(float %20)
  %58 = fcmp ogt float %57, %10
  %59 = select i1 %56, i1 true, i1 %58, !dbg !3133
  br i1 %59, label %65, label %60, !dbg !3133

60:                                               ; preds = %47
  %61 = call i32 @BtlAiSense_IsBehindOpponent(ptr noundef nonnull %0) #12, !dbg !3134
  %62 = icmp eq i32 %61, 0, !dbg !3136
  br i1 %62, label %63, label %65, !dbg !3137

63:                                               ; preds = %60, %36, %29, %2
  %64 = call i32 @AiThink_TestWeighted(ptr noundef nonnull %0, i32 noundef 0) #14, !dbg !3138
  br label %65, !dbg !3139

65:                                               ; preds = %60, %47, %40, %36, %33, %29, %26, %63
  %66 = phi i32 [ %64, %63 ], [ 0, %60 ], [ 0, %26 ], [ 0, %29 ], [ 0, %33 ], [ 0, %36 ], [ 0, %40 ], [ 0, %47 ], !dbg !3078
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3140
  ret i32 %66, !dbg !3141
}

; Function Attrs: noimplicitfloat
declare !dbg !3142 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3145 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3149 dso_local i32 @BtlCharApi_IsAnimFlag2800(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3150 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3151 dso_local i32 @BtlAiSense_IsBehindOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_ActRateByFlags(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !3152 {
    #dbg_value(ptr %0, !3154, !DIExpression(), !3168)
    #dbg_value(i8 %1, !3155, !DIExpression(), !3168)
    #dbg_value(i32 -1, !3156, !DIExpression(), !3168)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3169
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3170
    #dbg_value(ptr addrspace(271) %4, !3157, !DIExpression(), !3168)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !3171
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3172
    #dbg_value(ptr addrspace(271) %6, !3158, !DIExpression(), !3168)
  %7 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !3173
    #dbg_value(i32 %7, !3159, !DIExpression(), !3168)
  %8 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3174
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !3175
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 200, !dbg !3176
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3177
  %12 = load i32, ptr %11, align 4, !dbg !3177
  %13 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %10, i32 %12, !dbg !3178
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !3179
    #dbg_value(ptr addrspace(271) %14, !3160, !DIExpression(), !3168)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !3180
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !3180
    #dbg_value(i32 %16, !3161, !DIExpression(DW_OP_constu, 40, DW_OP_minus, DW_OP_stack_value), !3168)
  %17 = load i32, ptr %0, align 8, !dbg !3181
  %18 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %17) #12, !dbg !3182
    #dbg_value(i64 %18, !3162, !DIExpression(), !3168)
  %19 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3183
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !3184
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 164, !dbg !3185
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !3186
    #dbg_value(ptr addrspace(271) %22, !3163, !DIExpression(), !3168)
  %23 = icmp slt i32 %16, 40, !dbg !3187
  br i1 %23, label %217, label %24, !dbg !3189

24:                                               ; preds = %2
  %25 = add nsw i32 %16, -40, !dbg !3190
    #dbg_value(i32 %25, !3161, !DIExpression(), !3168)
    #dbg_value(i64 0, !3167, !DIExpression(), !3168)
    #dbg_value(i32 -1, !3156, !DIExpression(), !3168)
  %26 = load i8, ptr @D_002EDDC0, align 1, !dbg !3191
  %27 = zext i8 %26 to i32, !dbg !3191
  %28 = icmp ne i32 %25, %27, !dbg !3195
  %29 = sext i1 %28 to i32, !dbg !3196
    #dbg_value(i32 %29, !3156, !DIExpression(), !3168)
    #dbg_value(i64 1, !3167, !DIExpression(), !3168)
  %30 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 1), align 1, !dbg !3191
  %31 = zext i8 %30 to i32, !dbg !3191
  %32 = icmp eq i32 %25, %31, !dbg !3197
  %33 = select i1 %32, i32 1, i32 %29, !dbg !3198
    #dbg_value(i32 %33, !3156, !DIExpression(), !3168)
    #dbg_value(i64 2, !3167, !DIExpression(), !3168)
  %34 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 2), align 1, !dbg !3191
  %35 = zext i8 %34 to i32, !dbg !3191
  %36 = icmp eq i32 %25, %35, !dbg !3199
  %37 = select i1 %36, i32 2, i32 %33, !dbg !3200
    #dbg_value(i32 %37, !3156, !DIExpression(), !3168)
    #dbg_value(i64 3, !3167, !DIExpression(), !3168)
  %38 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 3), align 1, !dbg !3191
  %39 = zext i8 %38 to i32, !dbg !3191
  %40 = icmp eq i32 %25, %39, !dbg !3201
  %41 = select i1 %40, i32 3, i32 %37, !dbg !3202
    #dbg_value(i32 %41, !3156, !DIExpression(), !3168)
    #dbg_value(i64 4, !3167, !DIExpression(), !3168)
  %42 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 4), align 1, !dbg !3191
  %43 = zext i8 %42 to i32, !dbg !3191
  %44 = icmp eq i32 %25, %43, !dbg !3203
  %45 = select i1 %44, i32 4, i32 %41, !dbg !3204
    #dbg_value(i32 %45, !3156, !DIExpression(), !3168)
    #dbg_value(i64 5, !3167, !DIExpression(), !3168)
  %46 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 5), align 1, !dbg !3191
  %47 = zext i8 %46 to i32, !dbg !3191
  %48 = icmp eq i32 %25, %47, !dbg !3205
  %49 = select i1 %48, i32 5, i32 %45, !dbg !3206
    #dbg_value(i32 %49, !3156, !DIExpression(), !3168)
    #dbg_value(i64 6, !3167, !DIExpression(), !3168)
  %50 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 6), align 1, !dbg !3191
  %51 = zext i8 %50 to i32, !dbg !3191
  %52 = icmp eq i32 %25, %51, !dbg !3207
  %53 = select i1 %52, i32 6, i32 %49, !dbg !3208
    #dbg_value(i32 %53, !3156, !DIExpression(), !3168)
    #dbg_value(i64 7, !3167, !DIExpression(), !3168)
  %54 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 7), align 1, !dbg !3191
  %55 = zext i8 %54 to i32, !dbg !3191
  %56 = icmp eq i32 %25, %55, !dbg !3209
  %57 = select i1 %56, i32 7, i32 %53, !dbg !3210
    #dbg_value(i32 %57, !3156, !DIExpression(), !3168)
    #dbg_value(i64 8, !3167, !DIExpression(), !3168)
  %58 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 8), align 1, !dbg !3191
  %59 = zext i8 %58 to i32, !dbg !3191
  %60 = icmp eq i32 %25, %59, !dbg !3211
  %61 = select i1 %60, i32 8, i32 %57, !dbg !3212
    #dbg_value(i32 %61, !3156, !DIExpression(), !3168)
    #dbg_value(i64 9, !3167, !DIExpression(), !3168)
  %62 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 9), align 1, !dbg !3191
  %63 = zext i8 %62 to i32, !dbg !3191
  %64 = icmp eq i32 %25, %63, !dbg !3213
  %65 = select i1 %64, i32 9, i32 %61, !dbg !3214
    #dbg_value(i32 %65, !3156, !DIExpression(), !3168)
    #dbg_value(i64 10, !3167, !DIExpression(), !3168)
  %66 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 10), align 1, !dbg !3191
  %67 = zext i8 %66 to i32, !dbg !3191
  %68 = icmp eq i32 %25, %67, !dbg !3215
  %69 = select i1 %68, i32 10, i32 %65, !dbg !3216
    #dbg_value(i32 %69, !3156, !DIExpression(), !3168)
    #dbg_value(i64 11, !3167, !DIExpression(), !3168)
  %70 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 11), align 1, !dbg !3191
  %71 = zext i8 %70 to i32, !dbg !3191
  %72 = icmp eq i32 %25, %71, !dbg !3217
  %73 = select i1 %72, i32 11, i32 %69, !dbg !3218
    #dbg_value(i32 %73, !3156, !DIExpression(), !3168)
    #dbg_value(i64 12, !3167, !DIExpression(), !3168)
  %74 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 12), align 1, !dbg !3191
  %75 = zext i8 %74 to i32, !dbg !3191
  %76 = icmp eq i32 %25, %75, !dbg !3219
  %77 = select i1 %76, i32 12, i32 %73, !dbg !3220
    #dbg_value(i32 %77, !3156, !DIExpression(), !3168)
    #dbg_value(i64 13, !3167, !DIExpression(), !3168)
  %78 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 13), align 1, !dbg !3191
  %79 = zext i8 %78 to i32, !dbg !3191
  %80 = icmp eq i32 %25, %79, !dbg !3221
  %81 = select i1 %80, i32 13, i32 %77, !dbg !3222
    #dbg_value(i32 %81, !3156, !DIExpression(), !3168)
    #dbg_value(i64 14, !3167, !DIExpression(), !3168)
  %82 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 14), align 1, !dbg !3191
  %83 = zext i8 %82 to i32, !dbg !3191
  %84 = icmp eq i32 %25, %83, !dbg !3223
  %85 = select i1 %84, i32 14, i32 %81, !dbg !3224
    #dbg_value(i32 %85, !3156, !DIExpression(), !3168)
    #dbg_value(i64 15, !3167, !DIExpression(), !3168)
  %86 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 15), align 1, !dbg !3191
  %87 = zext i8 %86 to i32, !dbg !3191
  %88 = icmp eq i32 %25, %87, !dbg !3225
  %89 = select i1 %88, i32 15, i32 %85, !dbg !3226
    #dbg_value(i32 %89, !3156, !DIExpression(), !3168)
    #dbg_value(i64 16, !3167, !DIExpression(), !3168)
  %90 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 16), align 1, !dbg !3191
  %91 = zext i8 %90 to i32, !dbg !3191
  %92 = icmp eq i32 %25, %91, !dbg !3227
  %93 = select i1 %92, i32 16, i32 %89, !dbg !3228
    #dbg_value(i32 %93, !3156, !DIExpression(), !3168)
    #dbg_value(i64 17, !3167, !DIExpression(), !3168)
  %94 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 17), align 1, !dbg !3191
  %95 = zext i8 %94 to i32, !dbg !3191
  %96 = icmp eq i32 %25, %95, !dbg !3229
  %97 = select i1 %96, i32 17, i32 %93, !dbg !3230
    #dbg_value(i32 %97, !3156, !DIExpression(), !3168)
    #dbg_value(i64 18, !3167, !DIExpression(), !3168)
  %98 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 18), align 1, !dbg !3191
  %99 = zext i8 %98 to i32, !dbg !3191
  %100 = icmp eq i32 %25, %99, !dbg !3231
  %101 = select i1 %100, i32 18, i32 %97, !dbg !3232
    #dbg_value(i32 %101, !3156, !DIExpression(), !3168)
    #dbg_value(i64 19, !3167, !DIExpression(), !3168)
  %102 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 19), align 1, !dbg !3191
  %103 = zext i8 %102 to i32, !dbg !3191
  %104 = icmp eq i32 %25, %103, !dbg !3233
  %105 = select i1 %104, i32 19, i32 %101, !dbg !3234
    #dbg_value(i32 %105, !3156, !DIExpression(), !3168)
    #dbg_value(i64 20, !3167, !DIExpression(), !3168)
  %106 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 20), align 1, !dbg !3191
  %107 = zext i8 %106 to i32, !dbg !3191
  %108 = icmp eq i32 %25, %107, !dbg !3235
  %109 = select i1 %108, i32 20, i32 %105, !dbg !3236
    #dbg_value(i32 %109, !3156, !DIExpression(), !3168)
    #dbg_value(i64 21, !3167, !DIExpression(), !3168)
  %110 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 21), align 1, !dbg !3191
  %111 = zext i8 %110 to i32, !dbg !3191
  %112 = icmp eq i32 %25, %111, !dbg !3237
  %113 = select i1 %112, i32 21, i32 %109, !dbg !3238
    #dbg_value(i32 %113, !3156, !DIExpression(), !3168)
    #dbg_value(i64 22, !3167, !DIExpression(), !3168)
  %114 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 22), align 1, !dbg !3191
  %115 = zext i8 %114 to i32, !dbg !3191
  %116 = icmp eq i32 %25, %115, !dbg !3239
  %117 = select i1 %116, i32 22, i32 %113, !dbg !3240
    #dbg_value(i32 %117, !3156, !DIExpression(), !3168)
    #dbg_value(i64 23, !3167, !DIExpression(), !3168)
  %118 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 23), align 1, !dbg !3191
  %119 = zext i8 %118 to i32, !dbg !3191
  %120 = icmp eq i32 %25, %119, !dbg !3241
  %121 = select i1 %120, i32 23, i32 %117, !dbg !3242
    #dbg_value(i32 %121, !3156, !DIExpression(), !3168)
    #dbg_value(i64 24, !3167, !DIExpression(), !3168)
  %122 = icmp eq i32 %121, -1, !dbg !3243
  br i1 %122, label %217, label %123, !dbg !3245

123:                                              ; preds = %24
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3246
  %125 = load i32, ptr %124, align 8, !dbg !3246
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 340, !dbg !3247
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 %121, !dbg !3248
  %128 = load i8, ptr addrspace(271) %127, align 1, !dbg !3248
  %129 = zext i8 %128 to i32, !dbg !3248
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1044, !dbg !3249
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 %121, !dbg !3250
  %132 = load i8, ptr addrspace(271) %131, align 1, !dbg !3250
  %133 = zext i8 %132 to i32, !dbg !3250
  %134 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %125, i32 noundef %129, i32 noundef %133) #12, !dbg !3251
    #dbg_value(i32 %134, !3166, !DIExpression(), !3168)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !3252
  store i32 %7, ptr addrspace(271) %135, align 4, !dbg !3253
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !3254
  store i32 %134, ptr addrspace(271) %136, align 8, !dbg !3255
  %137 = icmp slt i32 %134, %7, !dbg !3256
  br i1 %137, label %217, label %138, !dbg !3258

138:                                              ; preds = %123
  %139 = load i32, ptr %0, align 8, !dbg !3259
  %140 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %139) #12, !dbg !3260
    #dbg_value(i32 %140, !3164, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3168)
  %141 = load i32, ptr %0, align 8, !dbg !3261
  %142 = sext i32 %141 to i64, !dbg !3262
  %143 = getelementptr inbounds i32, ptr @gPortTarget, i64 %142, !dbg !3262
  %144 = load i32, ptr %143, align 4, !dbg !3262
  %145 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %144) #12, !dbg !3263
    #dbg_value(i32 %145, !3164, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3168)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 904, !dbg !3264
    #dbg_value(i8 poison, !3165, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !3168)
    #dbg_value(i8 poison, !3165, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !3168)
  %147 = load i32, ptr addrspace(271) %15, align 4, !dbg !3265
  %148 = sext i32 %147 to i64, !dbg !3266
  %149 = getelementptr inbounds i32, ptr @D_002EDA70, i64 %148, !dbg !3266
  %150 = load i32, ptr %149, align 4, !dbg !3267
  switch i32 %150, label %217 [
    i32 56, label %151
    i32 57, label %154
    i32 58, label %157
    i32 59, label %160
    i32 60, label %163
    i32 61, label %166
    i32 63, label %169
    i32 73, label %172
    i32 64, label %175
    i32 65, label %175
    i32 66, label %178
    i32 67, label %181
    i32 68, label %184
    i32 69, label %187
    i32 70, label %190
    i32 71, label %193
    i32 72, label %200
    i32 74, label %203
    i32 75, label %206
    i32 62, label %209
  ], !dbg !3268

151:                                              ; preds = %138
  %152 = and i64 %18, 128, !dbg !3269
  %153 = icmp eq i64 %152, 0, !dbg !3272
  br i1 %153, label %217, label %216, !dbg !3273

154:                                              ; preds = %138
  %155 = and i64 %18, 256, !dbg !3274
  %156 = icmp eq i64 %155, 0, !dbg !3276
  br i1 %156, label %217, label %216, !dbg !3277

157:                                              ; preds = %138
  %158 = and i64 %18, 268435456, !dbg !3278
  %159 = icmp eq i64 %158, 0, !dbg !3280
  br i1 %159, label %217, label %216, !dbg !3281

160:                                              ; preds = %138
  %161 = and i64 %18, 4, !dbg !3282
  %162 = icmp eq i64 %161, 0, !dbg !3284
  br i1 %162, label %217, label %216, !dbg !3285

163:                                              ; preds = %138
  %164 = and i64 %18, 16, !dbg !3286
  %165 = icmp eq i64 %164, 0, !dbg !3288
  br i1 %165, label %217, label %216, !dbg !3289

166:                                              ; preds = %138
  %167 = and i64 %18, 536870912, !dbg !3290
  %168 = icmp eq i64 %167, 0, !dbg !3292
  br i1 %168, label %217, label %216, !dbg !3293

169:                                              ; preds = %138
  %170 = and i64 %18, 2147483648, !dbg !3294
  %171 = icmp eq i64 %170, 0, !dbg !3296
  br i1 %171, label %217, label %216, !dbg !3297

172:                                              ; preds = %138
  %173 = and i64 %18, 4294967296, !dbg !3298
  %174 = icmp eq i64 %173, 0, !dbg !3300
  br i1 %174, label %217, label %216, !dbg !3301

175:                                              ; preds = %138, %138
  %176 = and i64 %18, 8, !dbg !3302
  %177 = icmp eq i64 %176, 0, !dbg !3304
  br i1 %177, label %217, label %216, !dbg !3305

178:                                              ; preds = %138
  %179 = and i64 %18, 8589934592, !dbg !3306
  %180 = icmp eq i64 %179, 0, !dbg !3308
  br i1 %180, label %217, label %216, !dbg !3309

181:                                              ; preds = %138
  %182 = and i64 %18, 17179869184, !dbg !3310
  %183 = icmp eq i64 %182, 0, !dbg !3312
  br i1 %183, label %217, label %216, !dbg !3313

184:                                              ; preds = %138
  %185 = and i64 %18, 2, !dbg !3314
  %186 = icmp eq i64 %185, 0, !dbg !3316
  br i1 %186, label %217, label %216, !dbg !3317

187:                                              ; preds = %138
  %188 = and i64 %18, 1, !dbg !3318
  %189 = icmp eq i64 %188, 0, !dbg !3320
  br i1 %189, label %217, label %216, !dbg !3321

190:                                              ; preds = %138
  %191 = and i64 %18, 32, !dbg !3322
  %192 = icmp eq i64 %191, 0, !dbg !3324
  br i1 %192, label %217, label %216, !dbg !3325

193:                                              ; preds = %138
  %194 = getelementptr inbounds i8, ptr addrspace(271) %146, i32 %140, !dbg !3326
  %195 = load i8, ptr addrspace(271) %194, align 1, !dbg !3327
    #dbg_value(i8 %195, !3165, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !3168)
  %196 = and i64 %18, 524288, !dbg !3328
  %197 = icmp ne i64 %196, 0, !dbg !3330
  %198 = icmp eq i8 %195, 16
  %199 = select i1 %197, i1 %198, i1 false, !dbg !3331
  br i1 %199, label %216, label %217, !dbg !3331

200:                                              ; preds = %138
  %201 = and i64 %18, 64, !dbg !3332
  %202 = icmp eq i64 %201, 0, !dbg !3334
  br i1 %202, label %217, label %216, !dbg !3335

203:                                              ; preds = %138
  %204 = and i64 %18, 68719476736, !dbg !3336
  %205 = icmp eq i64 %204, 0, !dbg !3338
  br i1 %205, label %217, label %216, !dbg !3339

206:                                              ; preds = %138
  %207 = and i64 %18, 34359738368, !dbg !3340
  %208 = icmp eq i64 %207, 0, !dbg !3342
  br i1 %208, label %217, label %216, !dbg !3343

209:                                              ; preds = %138
  %210 = getelementptr inbounds i8, ptr addrspace(271) %146, i32 %145, !dbg !3344
  %211 = load i8, ptr addrspace(271) %210, align 1, !dbg !3345
    #dbg_value(i8 %211, !3165, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !3168)
  %212 = and i64 %18, 128, !dbg !3346
  %213 = icmp ne i64 %212, 0, !dbg !3348
  %214 = icmp eq i8 %211, 3
  %215 = select i1 %213, i1 %214, i1 false, !dbg !3349
  br i1 %215, label %216, label %217, !dbg !3349

216:                                              ; preds = %209, %206, %203, %200, %193, %190, %187, %184, %181, %178, %175, %172, %169, %166, %163, %160, %157, %154, %151
  br label %217, !dbg !3350

217:                                              ; preds = %209, %138, %206, %203, %200, %193, %190, %187, %184, %181, %178, %175, %172, %169, %166, %163, %160, %157, %154, %151, %123, %24, %2, %216
  %218 = phi i32 [ 0, %138 ], [ 0, %2 ], [ 0, %24 ], [ 0, %206 ], [ 1, %216 ], [ 0, %123 ], [ 0, %151 ], [ 0, %154 ], [ 0, %157 ], [ 0, %160 ], [ 0, %163 ], [ 0, %166 ], [ 0, %169 ], [ 0, %172 ], [ 0, %175 ], [ 0, %178 ], [ 0, %181 ], [ 0, %184 ], [ 0, %187 ], [ 0, %190 ], [ 0, %193 ], [ 0, %200 ], [ 0, %203 ], [ 0, %209 ], !dbg !3168
  ret i32 %218, !dbg !3351
}

; Function Attrs: noimplicitfloat
declare !dbg !3352 dso_local i64 @BtlCharApi_GetUnk1288(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_RollActRate(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3355 {
    #dbg_value(ptr %0, !3357, !DIExpression(), !3364)
    #dbg_value(i32 %1, !3358, !DIExpression(), !3364)
  %3 = add nsw i32 %1, -40, !dbg !3365
    #dbg_value(i32 %3, !3359, !DIExpression(), !3364)
  %4 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !3366
    #dbg_value(i32 %4, !3360, !DIExpression(), !3364)
    #dbg_value(ptr addrspace(271) poison, !3361, !DIExpression(), !3364)
    #dbg_value(i32 -1, !3362, !DIExpression(), !3364)
    #dbg_value(i32 0, !3363, !DIExpression(), !3364)
    #dbg_value(i64 0, !3363, !DIExpression(), !3364)
    #dbg_value(i32 -1, !3362, !DIExpression(), !3364)
  %5 = load i8, ptr @D_002EDDC0, align 1, !dbg !3367
  %6 = zext i8 %5 to i32, !dbg !3367
  %7 = icmp ne i32 %3, %6, !dbg !3371
  %8 = sext i1 %7 to i32, !dbg !3372
    #dbg_value(i32 %8, !3362, !DIExpression(), !3364)
    #dbg_value(i64 1, !3363, !DIExpression(), !3364)
  %9 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 1), align 1, !dbg !3367
  %10 = zext i8 %9 to i32, !dbg !3367
  %11 = icmp eq i32 %3, %10, !dbg !3373
  %12 = select i1 %11, i32 1, i32 %8, !dbg !3374
    #dbg_value(i32 %12, !3362, !DIExpression(), !3364)
    #dbg_value(i64 2, !3363, !DIExpression(), !3364)
  %13 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 2), align 1, !dbg !3367
  %14 = zext i8 %13 to i32, !dbg !3367
  %15 = icmp eq i32 %3, %14, !dbg !3375
  %16 = select i1 %15, i32 2, i32 %12, !dbg !3376
    #dbg_value(i32 %16, !3362, !DIExpression(), !3364)
    #dbg_value(i64 3, !3363, !DIExpression(), !3364)
  %17 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 3), align 1, !dbg !3367
  %18 = zext i8 %17 to i32, !dbg !3367
  %19 = icmp eq i32 %3, %18, !dbg !3377
  %20 = select i1 %19, i32 3, i32 %16, !dbg !3378
    #dbg_value(i32 %20, !3362, !DIExpression(), !3364)
    #dbg_value(i64 4, !3363, !DIExpression(), !3364)
  %21 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 4), align 1, !dbg !3367
  %22 = zext i8 %21 to i32, !dbg !3367
  %23 = icmp eq i32 %3, %22, !dbg !3379
  %24 = select i1 %23, i32 4, i32 %20, !dbg !3380
    #dbg_value(i32 %24, !3362, !DIExpression(), !3364)
    #dbg_value(i64 5, !3363, !DIExpression(), !3364)
  %25 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 5), align 1, !dbg !3367
  %26 = zext i8 %25 to i32, !dbg !3367
  %27 = icmp eq i32 %3, %26, !dbg !3381
  %28 = select i1 %27, i32 5, i32 %24, !dbg !3382
    #dbg_value(i32 %28, !3362, !DIExpression(), !3364)
    #dbg_value(i64 6, !3363, !DIExpression(), !3364)
  %29 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 6), align 1, !dbg !3367
  %30 = zext i8 %29 to i32, !dbg !3367
  %31 = icmp eq i32 %3, %30, !dbg !3383
  %32 = select i1 %31, i32 6, i32 %28, !dbg !3384
    #dbg_value(i32 %32, !3362, !DIExpression(), !3364)
    #dbg_value(i64 7, !3363, !DIExpression(), !3364)
  %33 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 7), align 1, !dbg !3367
  %34 = zext i8 %33 to i32, !dbg !3367
  %35 = icmp eq i32 %3, %34, !dbg !3385
  %36 = select i1 %35, i32 7, i32 %32, !dbg !3386
    #dbg_value(i32 %36, !3362, !DIExpression(), !3364)
    #dbg_value(i64 8, !3363, !DIExpression(), !3364)
  %37 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 8), align 1, !dbg !3367
  %38 = zext i8 %37 to i32, !dbg !3367
  %39 = icmp eq i32 %3, %38, !dbg !3387
  %40 = select i1 %39, i32 8, i32 %36, !dbg !3388
    #dbg_value(i32 %40, !3362, !DIExpression(), !3364)
    #dbg_value(i64 9, !3363, !DIExpression(), !3364)
  %41 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 9), align 1, !dbg !3367
  %42 = zext i8 %41 to i32, !dbg !3367
  %43 = icmp eq i32 %3, %42, !dbg !3389
  %44 = select i1 %43, i32 9, i32 %40, !dbg !3390
    #dbg_value(i32 %44, !3362, !DIExpression(), !3364)
    #dbg_value(i64 10, !3363, !DIExpression(), !3364)
  %45 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 10), align 1, !dbg !3367
  %46 = zext i8 %45 to i32, !dbg !3367
  %47 = icmp eq i32 %3, %46, !dbg !3391
  %48 = select i1 %47, i32 10, i32 %44, !dbg !3392
    #dbg_value(i32 %48, !3362, !DIExpression(), !3364)
    #dbg_value(i64 11, !3363, !DIExpression(), !3364)
  %49 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 11), align 1, !dbg !3367
  %50 = zext i8 %49 to i32, !dbg !3367
  %51 = icmp eq i32 %3, %50, !dbg !3393
  %52 = select i1 %51, i32 11, i32 %48, !dbg !3394
    #dbg_value(i32 %52, !3362, !DIExpression(), !3364)
    #dbg_value(i64 12, !3363, !DIExpression(), !3364)
  %53 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 12), align 1, !dbg !3367
  %54 = zext i8 %53 to i32, !dbg !3367
  %55 = icmp eq i32 %3, %54, !dbg !3395
  %56 = select i1 %55, i32 12, i32 %52, !dbg !3396
    #dbg_value(i32 %56, !3362, !DIExpression(), !3364)
    #dbg_value(i64 13, !3363, !DIExpression(), !3364)
  %57 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 13), align 1, !dbg !3367
  %58 = zext i8 %57 to i32, !dbg !3367
  %59 = icmp eq i32 %3, %58, !dbg !3397
  %60 = select i1 %59, i32 13, i32 %56, !dbg !3398
    #dbg_value(i32 %60, !3362, !DIExpression(), !3364)
    #dbg_value(i64 14, !3363, !DIExpression(), !3364)
  %61 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 14), align 1, !dbg !3367
  %62 = zext i8 %61 to i32, !dbg !3367
  %63 = icmp eq i32 %3, %62, !dbg !3399
  %64 = select i1 %63, i32 14, i32 %60, !dbg !3400
    #dbg_value(i32 %64, !3362, !DIExpression(), !3364)
    #dbg_value(i64 15, !3363, !DIExpression(), !3364)
  %65 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 15), align 1, !dbg !3367
  %66 = zext i8 %65 to i32, !dbg !3367
  %67 = icmp eq i32 %3, %66, !dbg !3401
  %68 = select i1 %67, i32 15, i32 %64, !dbg !3402
    #dbg_value(i32 %68, !3362, !DIExpression(), !3364)
    #dbg_value(i64 16, !3363, !DIExpression(), !3364)
  %69 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 16), align 1, !dbg !3367
  %70 = zext i8 %69 to i32, !dbg !3367
  %71 = icmp eq i32 %3, %70, !dbg !3403
  %72 = select i1 %71, i32 16, i32 %68, !dbg !3404
    #dbg_value(i32 %72, !3362, !DIExpression(), !3364)
    #dbg_value(i64 17, !3363, !DIExpression(), !3364)
  %73 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 17), align 1, !dbg !3367
  %74 = zext i8 %73 to i32, !dbg !3367
  %75 = icmp eq i32 %3, %74, !dbg !3405
  %76 = select i1 %75, i32 17, i32 %72, !dbg !3406
    #dbg_value(i32 %76, !3362, !DIExpression(), !3364)
    #dbg_value(i64 18, !3363, !DIExpression(), !3364)
  %77 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 18), align 1, !dbg !3367
  %78 = zext i8 %77 to i32, !dbg !3367
  %79 = icmp eq i32 %3, %78, !dbg !3407
  %80 = select i1 %79, i32 18, i32 %76, !dbg !3408
    #dbg_value(i32 %80, !3362, !DIExpression(), !3364)
    #dbg_value(i64 19, !3363, !DIExpression(), !3364)
  %81 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 19), align 1, !dbg !3367
  %82 = zext i8 %81 to i32, !dbg !3367
  %83 = icmp eq i32 %3, %82, !dbg !3409
  %84 = select i1 %83, i32 19, i32 %80, !dbg !3410
    #dbg_value(i32 %84, !3362, !DIExpression(), !3364)
    #dbg_value(i64 20, !3363, !DIExpression(), !3364)
  %85 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 20), align 1, !dbg !3367
  %86 = zext i8 %85 to i32, !dbg !3367
  %87 = icmp eq i32 %3, %86, !dbg !3411
  %88 = select i1 %87, i32 20, i32 %84, !dbg !3412
    #dbg_value(i32 %88, !3362, !DIExpression(), !3364)
    #dbg_value(i64 21, !3363, !DIExpression(), !3364)
  %89 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 21), align 1, !dbg !3367
  %90 = zext i8 %89 to i32, !dbg !3367
  %91 = icmp eq i32 %3, %90, !dbg !3413
  %92 = select i1 %91, i32 21, i32 %88, !dbg !3414
    #dbg_value(i32 %92, !3362, !DIExpression(), !3364)
    #dbg_value(i64 22, !3363, !DIExpression(), !3364)
  %93 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 22), align 1, !dbg !3367
  %94 = zext i8 %93 to i32, !dbg !3367
  %95 = icmp eq i32 %3, %94, !dbg !3415
  %96 = select i1 %95, i32 22, i32 %92, !dbg !3416
    #dbg_value(i32 %96, !3362, !DIExpression(), !3364)
    #dbg_value(i64 23, !3363, !DIExpression(), !3364)
  %97 = load i8, ptr getelementptr inbounds nuw (i8, ptr @D_002EDDC0, i64 23), align 1, !dbg !3367
  %98 = zext i8 %97 to i32, !dbg !3367
  %99 = icmp eq i32 %3, %98, !dbg !3417
  %100 = select i1 %99, i32 23, i32 %96, !dbg !3418
    #dbg_value(i32 %100, !3362, !DIExpression(), !3364)
    #dbg_value(i64 24, !3363, !DIExpression(), !3364)
  %101 = icmp eq i32 %100, -1, !dbg !3419
  br i1 %101, label %123, label %102, !dbg !3421

102:                                              ; preds = %2
  %103 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3422
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 8, !dbg !3423
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 200, !dbg !3424
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3425
  %107 = load i32, ptr %106, align 4, !dbg !3425
  %108 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %105, i32 %107, !dbg !3426
  %109 = load ptr addrspace(271), ptr addrspace(271) %108, align 4, !dbg !3427
    #dbg_value(ptr addrspace(271) %109, !3361, !DIExpression(), !3364)
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3428
  %111 = load i32, ptr %110, align 8, !dbg !3428
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 340, !dbg !3429
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 %100, !dbg !3430
  %114 = load i8, ptr addrspace(271) %113, align 1, !dbg !3430
  %115 = zext i8 %114 to i32, !dbg !3430
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 1044, !dbg !3431
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 %100, !dbg !3432
  %118 = load i8, ptr addrspace(271) %117, align 1, !dbg !3432
  %119 = zext i8 %118 to i32, !dbg !3432
  %120 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %111, i32 noundef %115, i32 noundef %119) #12, !dbg !3433
  %121 = icmp slt i32 %4, %120, !dbg !3434
  %122 = zext i1 %121 to i32, !dbg !3435
  br label %123, !dbg !3436

123:                                              ; preds = %2, %102
  %124 = phi i32 [ %122, %102 ], [ 0, %2 ], !dbg !3364
  ret i32 %124, !dbg !3437
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_WeightedIfAbility(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !3438 {
    #dbg_value(ptr %0, !3440, !DIExpression(), !3444)
    #dbg_value(i8 %1, !3441, !DIExpression(), !3444)
  %3 = load i32, ptr %0, align 8, !dbg !3445
  %4 = tail call i32 @BtlCharApi_GetParamUnk18(i32 noundef %3) #12, !dbg !3446
    #dbg_value(i32 %4, !3442, !DIExpression(), !3444)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 756, !dbg !3447
  %6 = load i32, ptr %5, align 4, !dbg !3447
  %7 = sext i32 %6 to i64, !dbg !3448
  %8 = getelementptr inbounds i32, ptr @D_002EDA70, i64 %7, !dbg !3448
  %9 = load i32, ptr %8, align 4, !dbg !3449
    #dbg_value(i32 %9, !3443, !DIExpression(), !3444)
  %10 = load i32, ptr %0, align 8, !dbg !3450
  %11 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %10) #12, !dbg !3452
  %12 = icmp eq i32 %11, 0, !dbg !3453
  br i1 %12, label %25, label %13, !dbg !3454

13:                                               ; preds = %2
  switch i32 %9, label %23 [
    i32 115, label %14
    i32 114, label %17
    i32 117, label %20
  ], !dbg !3455

14:                                               ; preds = %13
  %15 = and i32 %4, 512, !dbg !3456
  %16 = icmp eq i32 %15, 0, !dbg !3459
  br i1 %16, label %25, label %23, !dbg !3460

17:                                               ; preds = %13
  %18 = and i32 %4, 16, !dbg !3461
  %19 = icmp eq i32 %18, 0, !dbg !3463
  br i1 %19, label %25, label %23, !dbg !3464

20:                                               ; preds = %13
  %21 = and i32 %4, 8, !dbg !3465
  %22 = icmp eq i32 %21, 0, !dbg !3467
  br i1 %22, label %25, label %23, !dbg !3468

23:                                               ; preds = %20, %17, %14, %13
  %24 = tail call i32 @AiThink_TestWeighted(ptr noundef nonnull %0, i32 noundef 0) #14, !dbg !3469
  br label %25, !dbg !3470

25:                                               ; preds = %20, %17, %14, %2, %23
  %26 = phi i32 [ 0, %17 ], [ %24, %23 ], [ 0, %2 ], [ 0, %14 ], [ 0, %20 ], !dbg !3444
  ret i32 %26, !dbg !3471
}

; Function Attrs: noimplicitfloat
declare !dbg !3472 dso_local i32 @BtlCharApi_GetParamUnk18(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_Move(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !3473 {
    #dbg_value(ptr %0, !3475, !DIExpression(), !3477)
    #dbg_value(i8 %1, !3476, !DIExpression(), !3477)
  %3 = tail call i32 @AiThink_TestMove(ptr noundef %0) #14, !dbg !3478
  ret i32 %3, !dbg !3479
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThCond_Skill(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !3480 {
    #dbg_value(ptr %0, !3482, !DIExpression(), !3484)
    #dbg_value(i8 %1, !3483, !DIExpression(), !3484)
  %3 = tail call i32 @AiThink_TestSkill(ptr noundef %0) #14, !dbg !3485
  ret i32 %3, !dbg !3486
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 15) i32 @AiThink_GetGroupClass(i32 noundef %0) local_unnamed_addr #3 !dbg !3487 {
    #dbg_value(i32 %0, !3489, !DIExpression(), !3490)
  %2 = add i32 %0, -7, !dbg !3491
  %3 = icmp ult i32 %2, 18, !dbg !3491
  br i1 %3, label %4, label %8, !dbg !3491

4:                                                ; preds = %1
  %5 = zext nneg i32 %2 to i64, !dbg !3491
  %6 = getelementptr inbounds nuw i32, ptr @switch.table.AiThink_EvalRules, i64 %5, !dbg !3491
  %7 = load i32, ptr %6, align 4, !dbg !3491
  br label %8, !dbg !3491

8:                                                ; preds = %1, %4
  %9 = phi i32 [ %7, %4 ], [ 14, %1 ], !dbg !3492
  ret i32 %9, !dbg !3494
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_HasMoveKind(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3495 {
    #dbg_value(ptr %0, !3497, !DIExpression(), !3502)
    #dbg_value(i32 %1, !3498, !DIExpression(), !3502)
  %3 = load i32, ptr %0, align 8, !dbg !3503
  %4 = tail call ptr @BtlCharApi_GetMoveTable(i32 noundef %3) #12, !dbg !3504
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3505
    #dbg_value(ptr addrspace(271) %5, !3499, !DIExpression(), !3502)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 158, !dbg !3506
    #dbg_value(ptr addrspace(271) %6, !3501, !DIExpression(), !3502)
    #dbg_value(i32 0, !3500, !DIExpression(), !3502)
    #dbg_value(i32 0, !3500, !DIExpression(), !3502)
    #dbg_value(ptr addrspace(271) %6, !3501, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3502)
  %7 = load i8, ptr addrspace(271) %6, align 1, !dbg !3507
  %8 = sext i8 %7 to i32, !dbg !3507
  %9 = icmp eq i32 %1, %8, !dbg !3511
  br i1 %9, label %16, label %10, !dbg !3512

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 159, !dbg !3513
    #dbg_value(ptr addrspace(271) %11, !3501, !DIExpression(), !3502)
    #dbg_value(i32 1, !3500, !DIExpression(), !3502)
    #dbg_value(ptr addrspace(271) %11, !3501, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3502)
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !3507
  %13 = sext i8 %12 to i32, !dbg !3507
  %14 = icmp eq i32 %1, %13, !dbg !3514
  %15 = zext i1 %14 to i32, !dbg !3515
  br label %16, !dbg !3515

16:                                               ; preds = %10, %2
  %17 = phi i32 [ 1, %2 ], [ %15, %10 ], !dbg !3502
  ret i32 %17, !dbg !3516
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_HasSkillKind(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3517 {
    #dbg_value(ptr %0, !3519, !DIExpression(), !3524)
    #dbg_value(i32 %1, !3520, !DIExpression(), !3524)
  %3 = load i32, ptr %0, align 8, !dbg !3525
  %4 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %3) #12, !dbg !3526
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3527
    #dbg_value(ptr addrspace(271) %5, !3521, !DIExpression(), !3524)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 357, !dbg !3528
    #dbg_value(ptr addrspace(271) %6, !3523, !DIExpression(), !3524)
    #dbg_value(i32 0, !3522, !DIExpression(), !3524)
    #dbg_value(i32 0, !3522, !DIExpression(), !3524)
    #dbg_value(ptr addrspace(271) %6, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3524)
  %7 = load i8, ptr addrspace(271) %6, align 1, !dbg !3529
  %8 = sext i8 %7 to i32, !dbg !3529
  %9 = icmp eq i32 %1, %8, !dbg !3533
  br i1 %9, label %21, label %10, !dbg !3534

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 358, !dbg !3535
    #dbg_value(ptr addrspace(271) %11, !3523, !DIExpression(), !3524)
    #dbg_value(i32 1, !3522, !DIExpression(), !3524)
    #dbg_value(ptr addrspace(271) %11, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3524)
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !3529
  %13 = sext i8 %12 to i32, !dbg !3529
  %14 = icmp eq i32 %1, %13, !dbg !3536
  br i1 %14, label %21, label %15, !dbg !3537

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 359, !dbg !3538
    #dbg_value(ptr addrspace(271) %16, !3523, !DIExpression(), !3524)
    #dbg_value(i32 2, !3522, !DIExpression(), !3524)
    #dbg_value(ptr addrspace(271) %16, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3524)
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !3529
  %18 = sext i8 %17 to i32, !dbg !3529
  %19 = icmp eq i32 %1, %18, !dbg !3539
  %20 = zext i1 %19 to i32, !dbg !3540
  br label %21, !dbg !3540

21:                                               ; preds = %15, %10, %2
  %22 = phi i32 [ 1, %2 ], [ %20, %15 ], [ 1, %10 ], !dbg !3524
  ret i32 %22, !dbg !3541
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_HasAbility(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3542 {
    #dbg_value(ptr %0, !3544, !DIExpression(), !3546)
    #dbg_value(i32 %1, !3545, !DIExpression(), !3546)
  %3 = load i32, ptr %0, align 8, !dbg !3547
  %4 = tail call i32 @BtlCharApi_GetParamUnk18(i32 noundef %3) #12, !dbg !3548
  %5 = and i32 %4, %1, !dbg !3549
  %6 = icmp ne i32 %5, 0, !dbg !3550
  %7 = zext i1 %6 to i32, !dbg !3551
  ret i32 %7, !dbg !3552
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_IsCodeUsable(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3553 {
    #dbg_value(ptr %0, !3555, !DIExpression(), !3558)
    #dbg_value(i32 %1, !3556, !DIExpression(), !3558)
  %3 = load i32, ptr %0, align 8, !dbg !3559
  %4 = tail call i32 @BtlCharApi_GetParamUnk14(i32 noundef %3) #12, !dbg !3560
    #dbg_value(i32 %4, !3557, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !3558)
  %5 = icmp eq i32 %1, 0, !dbg !3561
  br i1 %5, label %6, label %8, !dbg !3563

6:                                                ; preds = %2
  %7 = and i32 %4, 1, !dbg !3564
    #dbg_value(i32 %7, !3557, !DIExpression(), !3558)
  br label %120, !dbg !3565

8:                                                ; preds = %2
  %9 = add nsw i32 %1, -52, !dbg !3567
  %10 = icmp ult i32 %9, 9, !dbg !3569
  br i1 %10, label %11, label %25, !dbg !3570

11:                                               ; preds = %8
    #dbg_value(ptr %0, !3497, !DIExpression(), !3571)
    #dbg_value(i32 %9, !3498, !DIExpression(), !3571)
  %12 = load i32, ptr %0, align 8, !dbg !3574
  %13 = tail call ptr @BtlCharApi_GetMoveTable(i32 noundef %12) #12, !dbg !3575
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !3576
    #dbg_value(ptr addrspace(271) %14, !3499, !DIExpression(), !3571)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 158, !dbg !3577
    #dbg_value(i32 0, !3500, !DIExpression(), !3571)
    #dbg_value(ptr addrspace(271) %15, !3501, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3571)
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !3578
  %17 = sext i8 %16 to i32, !dbg !3578
  %18 = icmp eq i32 %9, %17, !dbg !3579
  br i1 %18, label %120, label %19, !dbg !3580

19:                                               ; preds = %11
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 159, !dbg !3581
    #dbg_value(i32 1, !3500, !DIExpression(), !3571)
    #dbg_value(ptr addrspace(271) %20, !3501, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3571)
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !3578
  %22 = sext i8 %21 to i32, !dbg !3578
  %23 = icmp eq i32 %9, %22, !dbg !3582
  %24 = zext i1 %23 to i32, !dbg !3583
  br label %120, !dbg !3583

25:                                               ; preds = %8
  %26 = add nsw i32 %1, -61, !dbg !3584
  %27 = icmp ult i32 %26, 7, !dbg !3586
  br i1 %27, label %28, label %47, !dbg !3587

28:                                               ; preds = %25
    #dbg_value(ptr %0, !3519, !DIExpression(), !3588)
    #dbg_value(i32 %26, !3520, !DIExpression(), !3588)
  %29 = load i32, ptr %0, align 8, !dbg !3591
  %30 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %29) #12, !dbg !3592
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !3593
    #dbg_value(ptr addrspace(271) %31, !3521, !DIExpression(), !3588)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 357, !dbg !3594
    #dbg_value(i32 0, !3522, !DIExpression(), !3588)
    #dbg_value(ptr addrspace(271) %32, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3588)
  %33 = load i8, ptr addrspace(271) %32, align 1, !dbg !3595
  %34 = sext i8 %33 to i32, !dbg !3595
  %35 = icmp eq i32 %26, %34, !dbg !3596
  br i1 %35, label %120, label %36, !dbg !3597

36:                                               ; preds = %28
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 358, !dbg !3598
    #dbg_value(i32 1, !3522, !DIExpression(), !3588)
    #dbg_value(ptr addrspace(271) %37, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3588)
  %38 = load i8, ptr addrspace(271) %37, align 1, !dbg !3595
  %39 = sext i8 %38 to i32, !dbg !3595
  %40 = icmp eq i32 %26, %39, !dbg !3599
  br i1 %40, label %120, label %41, !dbg !3600

41:                                               ; preds = %36
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 359, !dbg !3601
    #dbg_value(i32 2, !3522, !DIExpression(), !3588)
    #dbg_value(ptr addrspace(271) %42, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3588)
  %43 = load i8, ptr addrspace(271) %42, align 1, !dbg !3595
  %44 = sext i8 %43 to i32, !dbg !3595
  %45 = icmp eq i32 %26, %44, !dbg !3602
  %46 = zext i1 %45 to i32, !dbg !3603
  br label %120, !dbg !3603

47:                                               ; preds = %25
  switch i32 %1, label %120 [
    i32 73, label %48
    i32 74, label %64
    i32 82, label %100
    i32 83, label %105
    i32 84, label %110
    i32 85, label %115
  ], !dbg !3604

48:                                               ; preds = %47
    #dbg_value(ptr %0, !3519, !DIExpression(), !3606)
    #dbg_value(i32 3, !3520, !DIExpression(), !3606)
  %49 = load i32, ptr %0, align 8, !dbg !3609
  %50 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %49) #12, !dbg !3610
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !3611
    #dbg_value(ptr addrspace(271) %51, !3521, !DIExpression(), !3606)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 357, !dbg !3612
    #dbg_value(i32 0, !3522, !DIExpression(), !3606)
    #dbg_value(ptr addrspace(271) %52, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3606)
  %53 = load i8, ptr addrspace(271) %52, align 1, !dbg !3613
  %54 = icmp eq i8 %53, 3, !dbg !3614
  br i1 %54, label %120, label %55, !dbg !3615

55:                                               ; preds = %48
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 358, !dbg !3616
    #dbg_value(i32 1, !3522, !DIExpression(), !3606)
    #dbg_value(ptr addrspace(271) %56, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3606)
  %57 = load i8, ptr addrspace(271) %56, align 1, !dbg !3613
  %58 = icmp eq i8 %57, 3, !dbg !3617
  br i1 %58, label %120, label %59, !dbg !3618

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 359, !dbg !3619
    #dbg_value(i32 2, !3522, !DIExpression(), !3606)
    #dbg_value(ptr addrspace(271) %60, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3606)
  %61 = load i8, ptr addrspace(271) %60, align 1, !dbg !3613
  %62 = icmp eq i8 %61, 3, !dbg !3620
  %63 = zext i1 %62 to i32, !dbg !3621
  br label %120, !dbg !3621

64:                                               ; preds = %47
    #dbg_value(ptr %0, !3519, !DIExpression(), !3622)
    #dbg_value(i32 1, !3520, !DIExpression(), !3622)
  %65 = load i32, ptr %0, align 8, !dbg !3626
  %66 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %65) #12, !dbg !3627
  %67 = addrspacecast ptr %66 to ptr addrspace(271), !dbg !3628
    #dbg_value(ptr addrspace(271) %67, !3521, !DIExpression(), !3622)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 357, !dbg !3629
    #dbg_value(i32 0, !3522, !DIExpression(), !3622)
    #dbg_value(ptr addrspace(271) %68, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3622)
  %69 = load i8, ptr addrspace(271) %68, align 1, !dbg !3630
  %70 = icmp eq i8 %69, 1, !dbg !3631
  br i1 %70, label %80, label %71, !dbg !3632

71:                                               ; preds = %64
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 358, !dbg !3633
    #dbg_value(i32 1, !3522, !DIExpression(), !3622)
    #dbg_value(ptr addrspace(271) %72, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3622)
  %73 = load i8, ptr addrspace(271) %72, align 1, !dbg !3630
  %74 = icmp eq i8 %73, 1, !dbg !3634
  br i1 %74, label %80, label %75, !dbg !3635

75:                                               ; preds = %71
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 359, !dbg !3636
    #dbg_value(i32 2, !3522, !DIExpression(), !3622)
    #dbg_value(ptr addrspace(271) %76, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3622)
  %77 = load i8, ptr addrspace(271) %76, align 1, !dbg !3630
  %78 = icmp eq i8 %77, 1, !dbg !3637
  %79 = zext i1 %78 to i32, !dbg !3638
  br label %80, !dbg !3638

80:                                               ; preds = %64, %71, %75
  %81 = phi i32 [ 1, %64 ], [ %79, %75 ], [ 1, %71 ], !dbg !3622
    #dbg_value(ptr %0, !3519, !DIExpression(), !3639)
    #dbg_value(i32 2, !3520, !DIExpression(), !3639)
  %82 = load i32, ptr %0, align 8, !dbg !3641
  %83 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %82) #12, !dbg !3642
  %84 = addrspacecast ptr %83 to ptr addrspace(271), !dbg !3643
    #dbg_value(ptr addrspace(271) %84, !3521, !DIExpression(), !3639)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 357, !dbg !3644
    #dbg_value(i32 0, !3522, !DIExpression(), !3639)
    #dbg_value(ptr addrspace(271) %85, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3639)
  %86 = load i8, ptr addrspace(271) %85, align 1, !dbg !3645
  %87 = icmp eq i8 %86, 2, !dbg !3646
  br i1 %87, label %97, label %88, !dbg !3647

88:                                               ; preds = %80
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 358, !dbg !3648
    #dbg_value(i32 1, !3522, !DIExpression(), !3639)
    #dbg_value(ptr addrspace(271) %89, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3639)
  %90 = load i8, ptr addrspace(271) %89, align 1, !dbg !3645
  %91 = icmp eq i8 %90, 2, !dbg !3649
  br i1 %91, label %97, label %92, !dbg !3650

92:                                               ; preds = %88
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 359, !dbg !3651
    #dbg_value(i32 2, !3522, !DIExpression(), !3639)
    #dbg_value(ptr addrspace(271) %93, !3523, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3639)
  %94 = load i8, ptr addrspace(271) %93, align 1, !dbg !3645
  %95 = icmp eq i8 %94, 2, !dbg !3652
  %96 = zext i1 %95 to i32, !dbg !3653
  br label %97, !dbg !3653

97:                                               ; preds = %80, %88, %92
  %98 = phi i32 [ 1, %80 ], [ %96, %92 ], [ 1, %88 ], !dbg !3639
  %99 = or i32 %98, %81, !dbg !3654
  br label %120, !dbg !3655

100:                                              ; preds = %47
    #dbg_value(ptr %0, !3544, !DIExpression(), !3656)
    #dbg_value(i32 16, !3545, !DIExpression(), !3656)
  %101 = load i32, ptr %0, align 8, !dbg !3659
  %102 = tail call i32 @BtlCharApi_GetParamUnk18(i32 noundef %101) #12, !dbg !3660
  %103 = lshr i32 %102, 4, !dbg !3661
  %104 = and i32 %103, 1, !dbg !3661
  br label %120, !dbg !3662

105:                                              ; preds = %47
    #dbg_value(ptr %0, !3544, !DIExpression(), !3663)
    #dbg_value(i32 512, !3545, !DIExpression(), !3663)
  %106 = load i32, ptr %0, align 8, !dbg !3665
  %107 = tail call i32 @BtlCharApi_GetParamUnk18(i32 noundef %106) #12, !dbg !3666
  %108 = lshr i32 %107, 9, !dbg !3667
  %109 = and i32 %108, 1, !dbg !3667
  br label %120, !dbg !3668

110:                                              ; preds = %47
    #dbg_value(ptr %0, !3544, !DIExpression(), !3669)
    #dbg_value(i32 32, !3545, !DIExpression(), !3669)
  %111 = load i32, ptr %0, align 8, !dbg !3671
  %112 = tail call i32 @BtlCharApi_GetParamUnk18(i32 noundef %111) #12, !dbg !3672
  %113 = lshr i32 %112, 5, !dbg !3673
  %114 = and i32 %113, 1, !dbg !3673
  br label %120, !dbg !3674

115:                                              ; preds = %47
    #dbg_value(ptr %0, !3544, !DIExpression(), !3675)
    #dbg_value(i32 8, !3545, !DIExpression(), !3675)
  %116 = load i32, ptr %0, align 8, !dbg !3677
  %117 = tail call i32 @BtlCharApi_GetParamUnk18(i32 noundef %116) #12, !dbg !3678
  %118 = lshr i32 %117, 3, !dbg !3679
  %119 = and i32 %118, 1, !dbg !3679
  br label %120, !dbg !3680

120:                                              ; preds = %59, %55, %48, %41, %36, %28, %19, %11, %47, %115, %110, %105, %100, %97, %6
  %121 = phi i32 [ %7, %6 ], [ 1, %47 ], [ %24, %19 ], [ 1, %36 ], [ %99, %97 ], [ %119, %115 ], [ %104, %100 ], [ %109, %105 ], [ %114, %110 ], [ 1, %11 ], [ 1, %28 ], [ %46, %41 ], [ 1, %48 ], [ %63, %59 ], [ 1, %55 ], !dbg !3558
  ret i32 %121, !dbg !3681
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @AiThink_SumPairRates(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4) local_unnamed_addr #0 !dbg !3682 {
    #dbg_value(ptr %0, !3687, !DIExpression(), !3695)
    #dbg_value(i32 %1, !3688, !DIExpression(), !3695)
    #dbg_value(ptr %2, !3689, !DIExpression(), !3695)
    #dbg_value(ptr %3, !3690, !DIExpression(), !3695)
    #dbg_value(ptr %4, !3691, !DIExpression(), !3695)
    #dbg_value(i32 0, !3692, !DIExpression(), !3695)
    #dbg_value(i32 0, !3693, !DIExpression(), !3695)
  %6 = shl i32 %1, 3
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 %7
    #dbg_value(i32 0, !3693, !DIExpression(), !3695)
    #dbg_value(i32 0, !3692, !DIExpression(), !3695)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %10, !dbg !3696

10:                                               ; preds = %5, %56
  %11 = phi i64 [ 0, %5 ], [ %58, %56 ]
  %12 = phi i32 [ 0, %5 ], [ %57, %56 ]
    #dbg_value(i64 %11, !3693, !DIExpression(), !3695)
    #dbg_value(i32 %12, !3692, !DIExpression(), !3695)
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 %11, !dbg !3697
  %14 = load i8, ptr %13, align 1, !dbg !3697
  %15 = zext i8 %14 to i32, !dbg !3697
  %16 = tail call i32 @AiThink_IsCodeUsable(ptr noundef %0, i32 noundef %15) #14, !dbg !3701
  %17 = icmp eq i32 %16, 0, !dbg !3702
  br i1 %17, label %56, label %18, !dbg !3703

18:                                               ; preds = %10
  switch i32 %1, label %56 [
    i32 0, label %45
    i32 1, label %19
    i32 2, label %21
    i32 3, label %23
    i32 4, label %25
    i32 5, label %27
    i32 6, label %29
    i32 7, label %31
    i32 8, label %33
    i32 9, label %35
    i32 10, label %37
    i32 11, label %39
    i32 12, label %41
    i32 13, label %43
  ], !dbg !3704

19:                                               ; preds = %18
  %20 = or disjoint i64 %11, 8, !dbg !3706
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3708

21:                                               ; preds = %18
  %22 = or disjoint i64 %11, 16, !dbg !3709
    #dbg_value(i64 %22, !3694, !DIExpression(), !3695)
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3710

23:                                               ; preds = %18
    #dbg_value(i64 %11, !3694, !DIExpression(DW_OP_constu, 16, DW_OP_or, DW_OP_stack_value), !3695)
  %24 = or disjoint i64 %11, 24, !dbg !3711
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3712

25:                                               ; preds = %18
  %26 = or disjoint i64 %11, 32, !dbg !3713
    #dbg_value(i64 %26, !3694, !DIExpression(), !3695)
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3714

27:                                               ; preds = %18
    #dbg_value(i64 %11, !3694, !DIExpression(DW_OP_constu, 32, DW_OP_or, DW_OP_stack_value), !3695)
  %28 = or disjoint i64 %11, 40, !dbg !3715
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3716

29:                                               ; preds = %18
  %30 = or disjoint i64 %11, 48, !dbg !3717
    #dbg_value(i64 %30, !3694, !DIExpression(), !3695)
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3718

31:                                               ; preds = %18
    #dbg_value(i64 %11, !3694, !DIExpression(DW_OP_constu, 48, DW_OP_or, DW_OP_stack_value), !3695)
  %32 = or disjoint i64 %11, 56, !dbg !3719
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3720

33:                                               ; preds = %18
  %34 = or disjoint i64 %11, 64, !dbg !3721
    #dbg_value(i64 %34, !3694, !DIExpression(), !3695)
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3722

35:                                               ; preds = %18
    #dbg_value(i64 %11, !3694, !DIExpression(DW_OP_constu, 64, DW_OP_or, DW_OP_stack_value), !3695)
  %36 = or disjoint i64 %11, 72, !dbg !3723
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3724

37:                                               ; preds = %18
  %38 = or disjoint i64 %11, 80, !dbg !3725
    #dbg_value(i64 %38, !3694, !DIExpression(), !3695)
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3726

39:                                               ; preds = %18
    #dbg_value(i64 %11, !3694, !DIExpression(DW_OP_constu, 80, DW_OP_or, DW_OP_stack_value), !3695)
  %40 = or disjoint i64 %11, 88, !dbg !3727
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3728

41:                                               ; preds = %18
  %42 = or disjoint i64 %11, 96, !dbg !3729
    #dbg_value(i64 %42, !3694, !DIExpression(), !3695)
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3730

43:                                               ; preds = %18
    #dbg_value(i64 %11, !3694, !DIExpression(DW_OP_constu, 96, DW_OP_or, DW_OP_stack_value), !3695)
  %44 = or disjoint i64 %11, 104, !dbg !3731
    #dbg_value(i32 %55, !3692, !DIExpression(), !3695)
  br label %45, !dbg !3732

45:                                               ; preds = %18, %19, %21, %23, %25, %27, %29, %31, %33, %35, %37, %39, %41, %43
  %46 = phi i64 [ %44, %43 ], [ %42, %41 ], [ %40, %39 ], [ %38, %37 ], [ %36, %35 ], [ %34, %33 ], [ %32, %31 ], [ %30, %29 ], [ %28, %27 ], [ %26, %25 ], [ %24, %23 ], [ %22, %21 ], [ %20, %19 ], [ %11, %18 ]
  %47 = load i32, ptr %9, align 8, !dbg !3733
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 %46, !dbg !3733
  %49 = load i8, ptr %48, align 1, !dbg !3733
  %50 = sext i8 %49 to i32, !dbg !3733
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 %46, !dbg !3733
  %52 = load i8, ptr %51, align 1, !dbg !3733
  %53 = sext i8 %52 to i32, !dbg !3733
  %54 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %47, i32 noundef %50, i32 noundef %53) #12, !dbg !3733
  %55 = add nsw i32 %54, %12, !dbg !3733
  br label %56, !dbg !3734

56:                                               ; preds = %45, %10, %18
  %57 = phi i32 [ %12, %18 ], [ %12, %10 ], [ %55, %45 ], !dbg !3695
    #dbg_value(i32 %57, !3692, !DIExpression(), !3695)
  %58 = add nuw nsw i64 %11, 1, !dbg !3734
    #dbg_value(i64 %58, !3693, !DIExpression(), !3695)
  %59 = icmp eq i64 %58, 8, !dbg !3735
  br i1 %59, label %60, label %10, !dbg !3736, !llvm.loop !3737

60:                                               ; preds = %56
  ret i32 %57, !dbg !3740
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @AiThink_SumQuadRates(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4) local_unnamed_addr #0 !dbg !3741 {
    #dbg_value(ptr %0, !3743, !DIExpression(), !3751)
    #dbg_value(i32 %1, !3744, !DIExpression(), !3751)
    #dbg_value(ptr %2, !3745, !DIExpression(), !3751)
    #dbg_value(ptr %3, !3746, !DIExpression(), !3751)
    #dbg_value(ptr %4, !3747, !DIExpression(), !3751)
    #dbg_value(i32 0, !3748, !DIExpression(), !3751)
    #dbg_value(i32 0, !3749, !DIExpression(), !3751)
  %6 = shl i32 %1, 2
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 %7
    #dbg_value(i32 0, !3749, !DIExpression(), !3751)
    #dbg_value(i32 0, !3748, !DIExpression(), !3751)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %10, !dbg !3752

10:                                               ; preds = %5, %56
  %11 = phi i64 [ 0, %5 ], [ %58, %56 ]
  %12 = phi i32 [ 0, %5 ], [ %57, %56 ]
    #dbg_value(i64 %11, !3749, !DIExpression(), !3751)
    #dbg_value(i32 %12, !3748, !DIExpression(), !3751)
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 %11, !dbg !3753
  %14 = load i8, ptr %13, align 1, !dbg !3753
  %15 = zext i8 %14 to i32, !dbg !3753
  %16 = tail call i32 @AiThink_IsCodeUsable(ptr noundef %0, i32 noundef %15) #14, !dbg !3757
  %17 = icmp eq i32 %16, 0, !dbg !3758
  br i1 %17, label %56, label %18, !dbg !3759

18:                                               ; preds = %10
  switch i32 %1, label %56 [
    i32 0, label %45
    i32 1, label %19
    i32 2, label %21
    i32 3, label %23
    i32 4, label %25
    i32 5, label %27
    i32 6, label %29
    i32 7, label %31
    i32 8, label %33
    i32 9, label %35
    i32 10, label %37
    i32 11, label %39
    i32 12, label %41
    i32 13, label %43
  ], !dbg !3760

19:                                               ; preds = %18
  %20 = or disjoint i64 %11, 4, !dbg !3762
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3764

21:                                               ; preds = %18
  %22 = or disjoint i64 %11, 8, !dbg !3765
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3766

23:                                               ; preds = %18
  %24 = or disjoint i64 %11, 12, !dbg !3767
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3768

25:                                               ; preds = %18
  %26 = or disjoint i64 %11, 16, !dbg !3769
    #dbg_value(i64 %26, !3750, !DIExpression(), !3751)
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3770

27:                                               ; preds = %18
    #dbg_value(i64 %11, !3750, !DIExpression(DW_OP_constu, 16, DW_OP_or, DW_OP_stack_value), !3751)
  %28 = or disjoint i64 %11, 20, !dbg !3771
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3772

29:                                               ; preds = %18
    #dbg_value(i64 %11, !3750, !DIExpression(DW_OP_constu, 16, DW_OP_or, DW_OP_stack_value), !3751)
  %30 = or disjoint i64 %11, 24, !dbg !3773
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3774

31:                                               ; preds = %18
    #dbg_value(i64 %11, !3750, !DIExpression(DW_OP_constu, 16, DW_OP_or, DW_OP_stack_value), !3751)
  %32 = or disjoint i64 %11, 28, !dbg !3775
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3776

33:                                               ; preds = %18
  %34 = or disjoint i64 %11, 32, !dbg !3777
    #dbg_value(i64 %34, !3750, !DIExpression(), !3751)
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3778

35:                                               ; preds = %18
    #dbg_value(i64 %11, !3750, !DIExpression(DW_OP_constu, 32, DW_OP_or, DW_OP_stack_value), !3751)
  %36 = or disjoint i64 %11, 36, !dbg !3779
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3780

37:                                               ; preds = %18
    #dbg_value(i64 %11, !3750, !DIExpression(DW_OP_constu, 32, DW_OP_or, DW_OP_stack_value), !3751)
  %38 = or disjoint i64 %11, 40, !dbg !3781
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3782

39:                                               ; preds = %18
    #dbg_value(i64 %11, !3750, !DIExpression(DW_OP_constu, 32, DW_OP_or, DW_OP_stack_value), !3751)
  %40 = or disjoint i64 %11, 44, !dbg !3783
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3784

41:                                               ; preds = %18
  %42 = or disjoint i64 %11, 48, !dbg !3785
    #dbg_value(i64 %42, !3750, !DIExpression(), !3751)
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3786

43:                                               ; preds = %18
    #dbg_value(i64 %11, !3750, !DIExpression(DW_OP_constu, 48, DW_OP_or, DW_OP_stack_value), !3751)
  %44 = or disjoint i64 %11, 52, !dbg !3787
    #dbg_value(i32 %55, !3748, !DIExpression(), !3751)
  br label %45, !dbg !3788

45:                                               ; preds = %18, %19, %21, %23, %25, %27, %29, %31, %33, %35, %37, %39, %41, %43
  %46 = phi i64 [ %44, %43 ], [ %42, %41 ], [ %40, %39 ], [ %38, %37 ], [ %36, %35 ], [ %34, %33 ], [ %32, %31 ], [ %30, %29 ], [ %28, %27 ], [ %26, %25 ], [ %24, %23 ], [ %22, %21 ], [ %20, %19 ], [ %11, %18 ]
  %47 = load i32, ptr %9, align 8, !dbg !3789
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 %46, !dbg !3789
  %49 = load i8, ptr %48, align 1, !dbg !3789
  %50 = sext i8 %49 to i32, !dbg !3789
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 %46, !dbg !3789
  %52 = load i8, ptr %51, align 1, !dbg !3789
  %53 = sext i8 %52 to i32, !dbg !3789
  %54 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %47, i32 noundef %50, i32 noundef %53) #12, !dbg !3789
  %55 = add nsw i32 %54, %12, !dbg !3789
  br label %56, !dbg !3790

56:                                               ; preds = %45, %10, %18
  %57 = phi i32 [ %12, %18 ], [ %12, %10 ], [ %55, %45 ], !dbg !3751
    #dbg_value(i32 %57, !3748, !DIExpression(), !3751)
  %58 = add nuw nsw i64 %11, 1, !dbg !3790
    #dbg_value(i64 %58, !3749, !DIExpression(), !3751)
  %59 = icmp eq i64 %58, 4, !dbg !3791
  br i1 %59, label %60, label %10, !dbg !3792, !llvm.loop !3793

60:                                               ; preds = %56
  ret i32 %57, !dbg !3796
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @AiThink_SumSubRates(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3797 {
    #dbg_value(ptr %0, !3799, !DIExpression(), !3810)
    #dbg_value(i32 %1, !3800, !DIExpression(), !3810)
    #dbg_value(i32 0, !3801, !DIExpression(), !3810)
  %3 = shl nsw i32 %1, 3, !dbg !3811
  %4 = sext i32 %3 to i64, !dbg !3812
  %5 = getelementptr inbounds i8, ptr @D_002EDEE8, i64 %4, !dbg !3813
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3814
    #dbg_value(ptr addrspace(271) %6, !3804, !DIExpression(), !3810)
  %7 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3815
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !3816
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 200, !dbg !3817
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3818
  %11 = load i32, ptr %10, align 4, !dbg !3818
  %12 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %9, i32 %11, !dbg !3819
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3820
    #dbg_value(ptr addrspace(271) %13, !3805, !DIExpression(), !3810)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 648, !dbg !3821
    #dbg_value(ptr addrspace(271) %14, !3806, !DIExpression(), !3810)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1352, !dbg !3822
    #dbg_value(ptr addrspace(271) %15, !3807, !DIExpression(), !3810)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 656, !dbg !3823
    #dbg_value(ptr addrspace(271) %16, !3808, !DIExpression(), !3810)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1360, !dbg !3824
    #dbg_value(ptr addrspace(271) %17, !3809, !DIExpression(), !3810)
    #dbg_value(i32 16, !3803, !DIExpression(), !3810)
    #dbg_value(i32 0, !3802, !DIExpression(), !3810)
    #dbg_value(i32 0, !3801, !DIExpression(), !3810)
    #dbg_value(ptr addrspace(271) %6, !3804, !DIExpression(), !3810)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %19, !dbg !3825

19:                                               ; preds = %2, %69
  %20 = phi i32 [ 0, %2 ], [ %70, %69 ]
  %21 = phi i32 [ 0, %2 ], [ %71, %69 ]
  %22 = phi i32 [ 16, %2 ], [ %72, %69 ]
  %23 = phi ptr addrspace(271) [ %6, %2 ], [ %73, %69 ]
    #dbg_value(i32 %20, !3801, !DIExpression(), !3810)
    #dbg_value(i32 %21, !3802, !DIExpression(), !3810)
    #dbg_value(i32 %22, !3803, !DIExpression(), !3810)
    #dbg_value(ptr addrspace(271) %23, !3804, !DIExpression(), !3810)
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !3826
  %25 = zext i8 %24 to i32, !dbg !3826
  %26 = tail call i32 @AiThink_IsCodeUsable(ptr noundef %0, i32 noundef %25) #14, !dbg !3830
  %27 = icmp eq i32 %26, 0, !dbg !3831
  br i1 %27, label %69, label %28, !dbg !3832

28:                                               ; preds = %19
  switch i32 %1, label %69 [
    i32 0, label %29
    i32 1, label %39
    i32 2, label %49
    i32 3, label %59
  ], !dbg !3833

29:                                               ; preds = %28
  %30 = load i32, ptr %18, align 8, !dbg !3835
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %21, !dbg !3837
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !3837
  %33 = sext i8 %32 to i32, !dbg !3837
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %21, !dbg !3838
  %35 = load i8, ptr addrspace(271) %34, align 1, !dbg !3838
  %36 = sext i8 %35 to i32, !dbg !3838
  %37 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %30, i32 noundef %33, i32 noundef %36) #12, !dbg !3839
  %38 = add nsw i32 %37, %20, !dbg !3840
    #dbg_value(i32 %38, !3801, !DIExpression(), !3810)
  br label %69, !dbg !3841

39:                                               ; preds = %28
  %40 = load i32, ptr %18, align 8, !dbg !3842
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 %21, !dbg !3843
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !3843
  %43 = sext i8 %42 to i32, !dbg !3843
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 %21, !dbg !3844
  %45 = load i8, ptr addrspace(271) %44, align 1, !dbg !3844
  %46 = sext i8 %45 to i32, !dbg !3844
  %47 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %40, i32 noundef %43, i32 noundef %46) #12, !dbg !3845
  %48 = add nsw i32 %47, %20, !dbg !3846
    #dbg_value(i32 %48, !3801, !DIExpression(), !3810)
  br label %69, !dbg !3847

49:                                               ; preds = %28
  %50 = load i32, ptr %18, align 8, !dbg !3848
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %22, !dbg !3849
  %52 = load i8, ptr addrspace(271) %51, align 1, !dbg !3849
  %53 = sext i8 %52 to i32, !dbg !3849
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %22, !dbg !3850
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !3850
  %56 = sext i8 %55 to i32, !dbg !3850
  %57 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %50, i32 noundef %53, i32 noundef %56) #12, !dbg !3851
  %58 = add nsw i32 %57, %20, !dbg !3852
    #dbg_value(i32 %58, !3801, !DIExpression(), !3810)
  br label %69, !dbg !3853

59:                                               ; preds = %28
  %60 = load i32, ptr %18, align 8, !dbg !3854
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 %22, !dbg !3855
  %62 = load i8, ptr addrspace(271) %61, align 1, !dbg !3855
  %63 = sext i8 %62 to i32, !dbg !3855
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 %22, !dbg !3856
  %65 = load i8, ptr addrspace(271) %64, align 1, !dbg !3856
  %66 = sext i8 %65 to i32, !dbg !3856
  %67 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %60, i32 noundef %63, i32 noundef %66) #12, !dbg !3857
  %68 = add nsw i32 %67, %20, !dbg !3858
    #dbg_value(i32 %68, !3801, !DIExpression(), !3810)
  br label %69, !dbg !3859

69:                                               ; preds = %19, %28, %59, %49, %39, %29
  %70 = phi i32 [ %20, %28 ], [ %38, %29 ], [ %48, %39 ], [ %58, %49 ], [ %68, %59 ], [ %20, %19 ], !dbg !3810
    #dbg_value(i32 %70, !3801, !DIExpression(), !3810)
  %71 = add nuw nsw i32 %21, 1, !dbg !3860
    #dbg_value(i32 %71, !3802, !DIExpression(), !3810)
  %72 = add nuw nsw i32 %22, 1, !dbg !3861
    #dbg_value(i32 %72, !3803, !DIExpression(), !3810)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1, !dbg !3862
    #dbg_value(ptr addrspace(271) %73, !3804, !DIExpression(), !3810)
  %74 = icmp eq i32 %71, 8, !dbg !3863
  br i1 %74, label %75, label %19, !dbg !3864, !llvm.loop !3865

75:                                               ; preds = %69
  ret i32 %70, !dbg !3868
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @AiThink_BuildTotals(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !3869 {
    #dbg_value(ptr %0, !3873, !DIExpression(), !3878)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !3879
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3880
    #dbg_value(ptr addrspace(271) %3, !3874, !DIExpression(), !3878)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3881
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !3882
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 200, !dbg !3883
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3884
  %8 = load i32, ptr %7, align 4, !dbg !3884
  %9 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %8, !dbg !3885
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3886
    #dbg_value(ptr addrspace(271) %10, !3875, !DIExpression(), !3878)
    #dbg_value(i32 0, !3876, !DIExpression(), !3878)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 116
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 820
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
    #dbg_value(i32 0, !3876, !DIExpression(), !3878)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 105
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 228
  %17 = addrspacecast ptr addrspace(271) %16 to ptr
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 932
  %19 = addrspacecast ptr addrspace(271) %18 to ptr
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 119
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 376
  %22 = addrspacecast ptr addrspace(271) %21 to ptr
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1080
  %24 = addrspacecast ptr addrspace(271) %23 to ptr
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 133
  br label %39, !dbg !3887

26:                                               ; preds = %39
    #dbg_value(i32 0, !3877, !DIExpression(), !3878)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 147
    #dbg_value(i32 0, !3877, !DIExpression(), !3878)
  %28 = tail call i32 @AiThink_SumSubRates(ptr noundef nonnull %0, i32 noundef 0) #14, !dbg !3888
  %29 = trunc i32 %28 to i8, !dbg !3891
  store i8 %29, ptr addrspace(271) %27, align 1, !dbg !3892
    #dbg_value(i32 1, !3877, !DIExpression(), !3878)
  %30 = tail call i32 @AiThink_SumSubRates(ptr noundef nonnull %0, i32 noundef 1) #14, !dbg !3893
  %31 = trunc i32 %30 to i8, !dbg !3894
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !3895
  store i8 %31, ptr addrspace(271) %32, align 1, !dbg !3896
    #dbg_value(i32 2, !3877, !DIExpression(), !3878)
  %33 = tail call i32 @AiThink_SumSubRates(ptr noundef nonnull %0, i32 noundef 2) #14, !dbg !3897
  %34 = trunc i32 %33 to i8, !dbg !3898
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 149, !dbg !3895
  store i8 %34, ptr addrspace(271) %35, align 1, !dbg !3899
    #dbg_value(i32 3, !3877, !DIExpression(), !3878)
  %36 = tail call i32 @AiThink_SumSubRates(ptr noundef nonnull %0, i32 noundef 3) #14, !dbg !3900
  %37 = trunc i32 %36 to i8, !dbg !3901
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 150, !dbg !3895
  store i8 %37, ptr addrspace(271) %38, align 1, !dbg !3902
    #dbg_value(i32 4, !3877, !DIExpression(), !3878)
  ret void, !dbg !3903

39:                                               ; preds = %1, %39
  %40 = phi i32 [ 0, %1 ], [ %50, %39 ]
    #dbg_value(i32 %40, !3876, !DIExpression(), !3878)
  %41 = tail call i32 @AiThink_SumPairRates(ptr noundef nonnull %0, i32 noundef %40, ptr noundef %12, ptr noundef %14, ptr noundef nonnull @D_002EDCE0) #14, !dbg !3904
  %42 = trunc i32 %41 to i8, !dbg !3907
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %40, !dbg !3908
  store i8 %42, ptr addrspace(271) %43, align 1, !dbg !3909
  %44 = tail call i32 @AiThink_SumPairRates(ptr noundef nonnull %0, i32 noundef %40, ptr noundef %17, ptr noundef %19, ptr noundef nonnull @D_002EDD50) #14, !dbg !3910
  %45 = trunc i32 %44 to i8, !dbg !3911
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 %40, !dbg !3912
  store i8 %45, ptr addrspace(271) %46, align 1, !dbg !3913
  %47 = tail call i32 @AiThink_SumQuadRates(ptr noundef nonnull %0, i32 noundef %40, ptr noundef %22, ptr noundef %24, ptr noundef nonnull @D_002EDDD8) #14, !dbg !3914
  %48 = trunc i32 %47 to i8, !dbg !3915
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 %40, !dbg !3916
  store i8 %48, ptr addrspace(271) %49, align 1, !dbg !3917
  %50 = add nuw nsw i32 %40, 1, !dbg !3918
    #dbg_value(i32 %50, !3876, !DIExpression(), !3878)
  %51 = icmp eq i32 %50, 14, !dbg !3919
  br i1 %51, label %26, label %39, !dbg !3920, !llvm.loop !3921
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @AiThink_GetRollRange(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3924 {
    #dbg_value(ptr %0, !3926, !DIExpression(), !3933)
    #dbg_value(i32 %1, !3927, !DIExpression(), !3933)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !3934
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3935
    #dbg_value(ptr addrspace(271) %4, !3928, !DIExpression(), !3933)
  %5 = icmp eq i32 %1, 3, !dbg !3936
  %6 = select i1 %5, i32 84, i32 0, !dbg !3938
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %6, !dbg !3938
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !3939
    #dbg_value(i32 %8, !3929, !DIExpression(), !3933)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 105, !dbg !3940
  %10 = getelementptr inbounds [14 x i8], ptr addrspace(271) %9, i32 %1, !dbg !3941
  %11 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 %8, !dbg !3941
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !3942
    #dbg_value(i8 %12, !3930, !DIExpression(), !3933)
  %13 = load i32, ptr %0, align 8, !dbg !3943
  %14 = tail call i32 @BtlCharApi_GetHp(i32 noundef %13) #12, !dbg !3944
    #dbg_value(i32 %14, !3931, !DIExpression(), !3933)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3945
  %16 = load i32, ptr %15, align 8, !dbg !3945
  %17 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3946
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 8, !dbg !3947
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 200, !dbg !3948
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3949
  %21 = load i32, ptr %20, align 4, !dbg !3949
  %22 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %19, i32 %21, !dbg !3950
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !3950
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 686, !dbg !3951
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !3951
  %26 = zext i8 %25 to i32, !dbg !3951
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1390, !dbg !3952
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !3952
  %29 = zext i8 %28 to i32, !dbg !3952
  %30 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %16, i32 noundef %26, i32 noundef %29) #12, !dbg !3953
    #dbg_value(i32 %30, !3932, !DIExpression(), !3933)
  %31 = sext i8 %12 to i32, !dbg !3954
  %32 = icmp eq i8 %12, 0, !dbg !3956
  br i1 %32, label %43, label %33, !dbg !3957

33:                                               ; preds = %2
  %34 = icmp ne i32 %30, 0, !dbg !3958
  %35 = icmp eq i32 %1, 1
  %36 = and i1 %35, %34, !dbg !3960
  br i1 %36, label %37, label %43, !dbg !3960

37:                                               ; preds = %33
  %38 = load i32, ptr addrspace(271) %4, align 4, !dbg !3961
  switch i32 %38, label %43 [
    i32 8, label %39
    i32 9, label %39
    i32 13, label %39
  ], !dbg !3962

39:                                               ; preds = %37, %37, %37
  %40 = icmp slt i32 %14, 10001, !dbg !3963
  %41 = select i1 %40, i32 %30, i32 0, !dbg !3965
  %42 = add nsw i32 %41, %31, !dbg !3965
  br label %43, !dbg !3965

43:                                               ; preds = %39, %37, %33, %2
  %44 = phi i32 [ %31, %37 ], [ 100, %2 ], [ %31, %33 ], [ %42, %39 ], !dbg !3933
  ret i32 %44, !dbg !3966
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -2147483548, -2147483648) i32 @AiThink_GetCond38Range(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3967 {
    #dbg_value(ptr %0, !3969, !DIExpression(), !3973)
  %2 = tail call float @BtlAi_GetLowGaugeFactor(ptr noundef %0) #14, !dbg !3974
    #dbg_value(float %2, !3970, !DIExpression(), !3973)
    #dbg_value(ptr addrspace(271) poison, !3971, !DIExpression(), !3973)
  %3 = fcmp oeq float %2, 1.000000e+00, !dbg !3975
  br i1 %3, label %17, label %4, !dbg !3977

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !3978
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3979
    #dbg_value(ptr addrspace(271) %6, !3971, !DIExpression(), !3973)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 832, !dbg !3980
  %8 = load i32, ptr addrspace(271) %6, align 4, !dbg !3981
  %9 = sext i32 %8 to i64, !dbg !3982
  %10 = getelementptr inbounds i8, ptr %7, i64 %9, !dbg !3982
  %11 = load i8, ptr %10, align 1, !dbg !3983
  %12 = sitofp i8 %11 to float, !dbg !3984
    #dbg_value(float %12, !3972, !DIExpression(), !3973)
  %13 = fmul float %2, %12, !dbg !3985
  %14 = fsub float %13, %12, !dbg !3986
  %15 = fptosi float %14 to i32, !dbg !3987
  %16 = add nsw i32 %15, 100, !dbg !3988
  br label %17, !dbg !3989

17:                                               ; preds = %1, %4
  %18 = phi i32 [ %16, %4 ], [ 100, %1 ], !dbg !3973
  ret i32 %18, !dbg !3990
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @AiThink_RollGroupGate(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !3991 {
    #dbg_value(ptr %0, !3993, !DIExpression(), !4005)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !4006
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4007
    #dbg_value(ptr addrspace(271) %3, !3994, !DIExpression(), !4005)
    #dbg_value(i32 0, !3995, !DIExpression(), !4005)
    #dbg_value(i32 0, !3996, !DIExpression(), !4005)
  %4 = tail call i32 @Rand_Range(i32 noundef 100) #12, !dbg !4008
    #dbg_value(i32 %4, !3999, !DIExpression(), !4005)
  %5 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4009
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !4010
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !4011
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4012
  %9 = load i32, ptr %8, align 4, !dbg !4012
  %10 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %7, i32 %9, !dbg !4013
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4014
    #dbg_value(ptr addrspace(271) %11, !4000, !DIExpression(), !4005)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 648, !dbg !4015
    #dbg_value(ptr addrspace(271) %12, !4001, !DIExpression(), !4005)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1352, !dbg !4016
    #dbg_value(ptr addrspace(271) %13, !4002, !DIExpression(), !4005)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 656, !dbg !4017
    #dbg_value(ptr addrspace(271) %14, !4003, !DIExpression(), !4005)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1360, !dbg !4018
    #dbg_value(ptr addrspace(271) %15, !4004, !DIExpression(), !4005)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %18, !dbg !4019

18:                                               ; preds = %1, %50
  %19 = phi i32 [ 0, %1 ], [ %52, %50 ]
  %20 = phi i32 [ 0, %1 ], [ %53, %50 ]
    #dbg_value(i32 %19, !3995, !DIExpression(), !4005)
    #dbg_value(i32 %20, !3996, !DIExpression(), !4005)
  %21 = load i32, ptr addrspace(271) %16, align 4, !dbg !4020
    #dbg_value(i32 %21, !3998, !DIExpression(), !4005)
  switch i32 %21, label %83 [
    i32 0, label %22
    i32 1, label %31
    i32 3, label %40
  ], !dbg !4023

22:                                               ; preds = %18
  %23 = load i32, ptr %17, align 8, !dbg !4024
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 %20, !dbg !4026
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !4026
  %26 = sext i8 %25 to i32, !dbg !4026
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 %20, !dbg !4027
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !4027
  %29 = sext i8 %28 to i32, !dbg !4027
  %30 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %23, i32 noundef %26, i32 noundef %29) #12, !dbg !4028
    #dbg_value(!DIArgList(i32 %19, i32 %30), !3995, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !4005)
  br label %50, !dbg !4029

31:                                               ; preds = %18
  %32 = load i32, ptr %17, align 8, !dbg !4030
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %20, !dbg !4031
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !4031
  %35 = sext i8 %34 to i32, !dbg !4031
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %20, !dbg !4032
  %37 = load i8, ptr addrspace(271) %36, align 1, !dbg !4032
  %38 = sext i8 %37 to i32, !dbg !4032
  %39 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %32, i32 noundef %35, i32 noundef %38) #12, !dbg !4033
    #dbg_value(!DIArgList(i32 %19, i32 %39), !3995, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !4005)
  br label %50, !dbg !4034

40:                                               ; preds = %18
  %41 = or disjoint i32 %20, 16, !dbg !4035
    #dbg_value(i32 %41, !3997, !DIExpression(), !4005)
  %42 = load i32, ptr %17, align 8, !dbg !4036
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %41, !dbg !4037
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !4037
  %45 = sext i8 %44 to i32, !dbg !4037
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %41, !dbg !4038
  %47 = load i8, ptr addrspace(271) %46, align 1, !dbg !4038
  %48 = sext i8 %47 to i32, !dbg !4038
  %49 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %42, i32 noundef %45, i32 noundef %48) #12, !dbg !4039
    #dbg_value(!DIArgList(i32 %19, i32 %49), !3995, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !4005)
  br label %50, !dbg !4040

50:                                               ; preds = %22, %31, %40
  %51 = phi i32 [ %30, %22 ], [ %39, %31 ], [ %49, %40 ]
  %52 = add nsw i32 %51, %19, !dbg !4041
    #dbg_value(i32 %52, !3995, !DIExpression(), !4005)
  %53 = add nuw nsw i32 %20, 1, !dbg !4042
    #dbg_value(i32 %53, !3996, !DIExpression(), !4005)
  %54 = icmp eq i32 %53, 8, !dbg !4043
  br i1 %54, label %55, label %18, !dbg !4044, !llvm.loop !4045

55:                                               ; preds = %50
  %56 = icmp slt i32 %4, %52, !dbg !4048
  br i1 %56, label %83, label %57, !dbg !4050

57:                                               ; preds = %55
  %58 = load i32, ptr addrspace(271) %16, align 4, !dbg !4051
    #dbg_value(i32 %58, !3998, !DIExpression(), !4005)
  switch i32 %58, label %83 [
    i32 0, label %61
    i32 1, label %59
    i32 3, label %60
  ], !dbg !4052

59:                                               ; preds = %57
    #dbg_value(ptr %0, !488, !DIExpression(), !4053)
    #dbg_value(i32 2048, !489, !DIExpression(), !4053)
    #dbg_value(ptr addrspace(271) %66, !490, !DIExpression(), !4053)
    #dbg_value(i32 %71, !502, !DIExpression(), !4053)
    #dbg_value(ptr addrspace(271) %73, !503, !DIExpression(), !4053)
    #dbg_value(i32 %77, !505, !DIExpression(), !4053)
  br label %61, !dbg !4056

60:                                               ; preds = %57
    #dbg_value(ptr %0, !488, !DIExpression(), !4057)
    #dbg_value(i32 4096, !489, !DIExpression(), !4057)
    #dbg_value(ptr addrspace(271) %66, !490, !DIExpression(), !4057)
    #dbg_value(i32 %71, !502, !DIExpression(), !4057)
    #dbg_value(ptr addrspace(271) %73, !503, !DIExpression(), !4057)
    #dbg_value(i32 %77, !505, !DIExpression(), !4057)
  br label %61, !dbg !4059

61:                                               ; preds = %57, %60, %59
  %62 = phi i32 [ 4096, %60 ], [ 2048, %59 ], [ 512, %57 ]
  %63 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4060
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 8, !dbg !4062
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 164, !dbg !4063
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !4064
  %67 = load i32, ptr %0, align 8, !dbg !4065
  %68 = sext i32 %67 to i64, !dbg !4066
  %69 = getelementptr inbounds i32, ptr @gPortTarget, i64 %68, !dbg !4066
  %70 = load i32, ptr %69, align 4, !dbg !4066
  %71 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %70) #12, !dbg !4067
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !4068
  %73 = addrspacecast ptr %72 to ptr addrspace(271), !dbg !4069
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 904, !dbg !4070
  %75 = getelementptr inbounds i8, ptr addrspace(271) %74, i32 %71, !dbg !4071
  %76 = load i8, ptr addrspace(271) %75, align 1, !dbg !4072
  %77 = sext i8 %76 to i32, !dbg !4073
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 16, !dbg !4074
  store i32 %71, ptr addrspace(271) %78, align 8, !dbg !4075
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 12, !dbg !4076
  store i32 %77, ptr addrspace(271) %79, align 4, !dbg !4077
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 20, !dbg !4078
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !4079
  %82 = or i32 %81, %62, !dbg !4080
  store i32 %82, ptr addrspace(271) %80, align 4, !dbg !4081
  br label %83, !dbg !4082

83:                                               ; preds = %18, %61, %57, %55
  %84 = phi i32 [ 0, %55 ], [ 1, %61 ], [ 1, %57 ], [ 0, %18 ], !dbg !4005
  ret i32 %84, !dbg !4082
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @AiThink_EvalRules(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !4083 {
  %3 = alloca [8 x i32], align 16, !DIAssignID !4110
    #dbg_assign(i1 poison, !4090, !DIExpression(), !4110, ptr %3, !DIExpression(), !4111)
    #dbg_value(ptr %0, !4088, !DIExpression(), !4111)
    #dbg_value(ptr %1, !4089, !DIExpression(), !4111)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4112
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4113
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !4114
    #dbg_value(ptr addrspace(271) %5, !4092, !DIExpression(), !4111)
    #dbg_value(i32 -1, !4094, !DIExpression(), !4111)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !4115
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4116
    #dbg_value(ptr addrspace(271) %7, !4095, !DIExpression(), !4111)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !4117
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !4118
    #dbg_value(ptr addrspace(271) %9, !4096, !DIExpression(), !4111)
    #dbg_value(i32 -1, !4097, !DIExpression(), !4111)
    #dbg_value(i32 0, !4093, !DIExpression(), !4111)
  %10 = load i16, ptr %1, align 4, !dbg !4119
  %11 = icmp sgt i16 %10, 0, !dbg !4120
  br i1 %11, label %12, label %380, !dbg !4121

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 168
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 147
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 105
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 832
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 171
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 28
  br label %40, !dbg !4121

40:                                               ; preds = %12, %373
  %41 = phi i32 [ 0, %12 ], [ %376, %373 ]
  %42 = phi i32 [ -1, %12 ], [ %375, %373 ]
  %43 = phi i32 [ -1, %12 ], [ %374, %373 ]
    #dbg_value(i32 %41, !4093, !DIExpression(), !4111)
    #dbg_value(i32 %42, !4094, !DIExpression(), !4111)
    #dbg_value(i32 %43, !4097, !DIExpression(), !4111)
  %44 = trunc i32 %41 to i8, !dbg !4122
  store i8 %44, ptr addrspace(271) %13, align 4, !dbg !4123
  %45 = load ptr addrspace(271), ptr %14, align 4, !dbg !4124
  %46 = getelementptr inbounds nuw %struct.AiThRule, ptr addrspace(271) %45, i32 %41, !dbg !4125
    #dbg_value(ptr addrspace(271) %46, !4098, !DIExpression(), !4111)
  %47 = load i16, ptr addrspace(271) %46, align 2, !dbg !4126
  %48 = sext i16 %47 to i32, !dbg !4128
  %49 = icmp eq i32 %43, %48, !dbg !4129
  br i1 %49, label %373, label %50, !dbg !4130

50:                                               ; preds = %40
  %51 = load i64, ptr addrspace(271) %7, align 8, !dbg !4131
  %52 = zext nneg i32 %48 to i64, !dbg !4133
  %53 = shl nuw i64 1, %52, !dbg !4134
  %54 = and i64 %51, %53, !dbg !4134
  %55 = icmp eq i64 %54, 0, !dbg !4134
  br i1 %55, label %373, label %56, !dbg !4135

56:                                               ; preds = %50
    #dbg_value(i32 %48, !3489, !DIExpression(), !4136)
  %57 = add i16 %47, -7, !dbg !4138
  %58 = icmp ult i16 %57, 18, !dbg !4138
  br i1 %58, label %59, label %63, !dbg !4138

59:                                               ; preds = %56
  %60 = zext nneg i16 %57 to i64, !dbg !4138
  %61 = getelementptr inbounds nuw i32, ptr @switch.table.AiThink_EvalRules, i64 %60, !dbg !4138
  %62 = load i32, ptr %61, align 4, !dbg !4138
  br label %63, !dbg !4138

63:                                               ; preds = %56, %59
  %64 = phi i32 [ %62, %59 ], [ 14, %56 ], !dbg !4139
  store i32 %64, ptr addrspace(271) %9, align 4, !dbg !4140
  %65 = load i16, ptr addrspace(271) %46, align 2, !dbg !4141
  %66 = add i16 %65, -29, !dbg !4143
  %67 = icmp ult i16 %66, 10, !dbg !4143
  %68 = lshr i16 897, %66, !dbg !4144
  %69 = trunc i16 %68 to i1, !dbg !4144
  %70 = select i1 %67, i1 %69, i1 false, !dbg !4143
  br i1 %70, label %71, label %76, !dbg !4143

71:                                               ; preds = %63
  %72 = zext nneg i16 %66 to i64, !dbg !4143
  %73 = getelementptr inbounds nuw i32, ptr @switch.table.AiThink_EvalRules.1, i64 %72, !dbg !4143
  %74 = load i32, ptr %73, align 4, !dbg !4143
  store i32 %74, ptr addrspace(271) %15, align 4, !dbg !4145
  %75 = load i16, ptr addrspace(271) %46, align 2, !dbg !4146
  br label %76, !dbg !4146

76:                                               ; preds = %63, %71
  %77 = phi i16 [ %75, %71 ], [ %65, %63 ], !dbg !4146
  %78 = sext i16 %77 to i32, !dbg !4148
  %79 = icmp eq i32 %42, %78, !dbg !4149
  br i1 %79, label %187, label %80, !dbg !4150

80:                                               ; preds = %76
  switch i16 %77, label %87 [
    i16 29, label %81
    i16 36, label %81
    i16 37, label %81
  ], !dbg !4151

81:                                               ; preds = %80, %80, %80
  %82 = tail call i32 @AiThink_RollGroupGate(ptr noundef %0) #14, !dbg !4154
  %83 = icmp eq i32 %82, 0, !dbg !4157
  br i1 %83, label %87, label %84, !dbg !4158

84:                                               ; preds = %81
  %85 = load i16, ptr addrspace(271) %46, align 2, !dbg !4159
  %86 = sext i16 %85 to i32, !dbg !4161
    #dbg_value(i32 %86, !4097, !DIExpression(), !4111)
  br label %373, !dbg !4162

87:                                               ; preds = %80, %81
    #dbg_value(i32 0, !4100, !DIExpression(), !4111)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4
  br label %89, !dbg !4163

89:                                               ; preds = %87, %175
  %90 = phi i64 [ 0, %87 ], [ %182, %175 ]
    #dbg_value(i64 %90, !4100, !DIExpression(), !4111)
    #dbg_value(i32 100, !4102, !DIExpression(), !4111)
  %91 = getelementptr inbounds nuw i32, ptr %3, i64 %90, !dbg !4164
  store i32 0, ptr %91, align 4, !dbg !4167
  %92 = load i32, ptr addrspace(271) %16, align 4, !dbg !4168
  %93 = add nsw i32 %92, -1, !dbg !4170
  %94 = icmp ult i32 %93, 3, !dbg !4171
  br i1 %94, label %95, label %128, !dbg !4172

95:                                               ; preds = %89
    #dbg_value(ptr %0, !3926, !DIExpression(), !4173)
    #dbg_value(i32 %93, !3927, !DIExpression(), !4173)
    #dbg_value(ptr addrspace(271) %9, !3928, !DIExpression(), !4173)
  %96 = load i32, ptr addrspace(271) %9, align 4, !dbg !4176
    #dbg_value(i32 %96, !3929, !DIExpression(), !4173)
  %97 = getelementptr inbounds nuw [14 x i8], ptr addrspace(271) %20, i32 %93, !dbg !4177
  %98 = getelementptr inbounds i8, ptr addrspace(271) %97, i32 %96, !dbg !4177
  %99 = load i8, ptr addrspace(271) %98, align 1, !dbg !4178
    #dbg_value(i8 %99, !3930, !DIExpression(), !4173)
  %100 = load i32, ptr %0, align 8, !dbg !4179
  %101 = tail call i32 @BtlCharApi_GetHp(i32 noundef %100) #12, !dbg !4180
    #dbg_value(i32 %101, !3931, !DIExpression(), !4173)
  %102 = load i32, ptr %18, align 8, !dbg !4181
  %103 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4182
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 8, !dbg !4183
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 200, !dbg !4184
  %106 = load i32, ptr %19, align 4, !dbg !4185
  %107 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %105, i32 %106, !dbg !4186
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !4186
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 686, !dbg !4187
  %110 = load i8, ptr addrspace(271) %109, align 1, !dbg !4187
  %111 = zext i8 %110 to i32, !dbg !4187
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 1390, !dbg !4188
  %113 = load i8, ptr addrspace(271) %112, align 1, !dbg !4188
  %114 = zext i8 %113 to i32, !dbg !4188
  %115 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %102, i32 noundef %111, i32 noundef %114) #12, !dbg !4189
    #dbg_value(i32 %115, !3932, !DIExpression(), !4173)
  %116 = sext i8 %99 to i32, !dbg !4190
  %117 = icmp eq i8 %99, 0, !dbg !4191
  br i1 %117, label %155, label %118, !dbg !4192

118:                                              ; preds = %95
  %119 = icmp ne i32 %115, 0, !dbg !4193
  %120 = icmp eq i32 %93, 1
  %121 = and i1 %120, %119, !dbg !4194
  br i1 %121, label %122, label %155, !dbg !4194

122:                                              ; preds = %118
  %123 = load i32, ptr addrspace(271) %9, align 4, !dbg !4195
  switch i32 %123, label %155 [
    i32 8, label %124
    i32 9, label %124
    i32 13, label %124
  ], !dbg !4196

124:                                              ; preds = %122, %122, %122
  %125 = icmp slt i32 %101, 10001, !dbg !4197
  %126 = select i1 %125, i32 %115, i32 0, !dbg !4198
  %127 = add nsw i32 %126, %116, !dbg !4198
  br label %155, !dbg !4198

128:                                              ; preds = %89
  %129 = icmp eq i32 %92, 7, !dbg !4199
  br i1 %129, label %130, label %155, !dbg !4201

130:                                              ; preds = %128
  %131 = load i32, ptr addrspace(271) %15, align 4, !dbg !4202
  %132 = icmp ult i32 %131, 4, !dbg !4205
  br i1 %132, label %133, label %155, !dbg !4205

133:                                              ; preds = %130
    #dbg_value(ptr %0, !3926, !DIExpression(), !4206)
    #dbg_value(i32 3, !3927, !DIExpression(), !4206)
    #dbg_value(ptr addrspace(271) %9, !3928, !DIExpression(), !4206)
    #dbg_value(i32 %131, !3929, !DIExpression(), !4206)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 %131, !dbg !4211
  %135 = load i8, ptr addrspace(271) %134, align 1, !dbg !4212
    #dbg_value(i8 %135, !3930, !DIExpression(), !4206)
  %136 = load i32, ptr %0, align 8, !dbg !4213
  %137 = tail call i32 @BtlCharApi_GetHp(i32 noundef %136) #12, !dbg !4214
    #dbg_value(i32 %137, !3931, !DIExpression(), !4206)
  %138 = load i32, ptr %18, align 8, !dbg !4215
  %139 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4216
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 8, !dbg !4217
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 200, !dbg !4218
  %142 = load i32, ptr %19, align 4, !dbg !4219
  %143 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %141, i32 %142, !dbg !4220
  %144 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !4220
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 686, !dbg !4221
  %146 = load i8, ptr addrspace(271) %145, align 1, !dbg !4221
  %147 = zext i8 %146 to i32, !dbg !4221
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 1390, !dbg !4222
  %149 = load i8, ptr addrspace(271) %148, align 1, !dbg !4222
  %150 = zext i8 %149 to i32, !dbg !4222
  %151 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %138, i32 noundef %147, i32 noundef %150) #12, !dbg !4223
    #dbg_value(i32 %151, !3932, !DIExpression(), !4206)
  %152 = icmp eq i8 %135, 0, !dbg !4224
  %153 = select i1 %152, i8 100, i8 %135, !dbg !4225
  %154 = sext i8 %153 to i32, !dbg !4225
  br label %155, !dbg !4225

155:                                              ; preds = %133, %124, %122, %118, %95, %128, %130
  %156 = phi i32 [ 100, %130 ], [ %127, %124 ], [ 100, %128 ], [ %116, %122 ], [ 100, %95 ], [ %116, %118 ], [ %154, %133 ], !dbg !4226
    #dbg_value(i32 %156, !4102, !DIExpression(), !4111)
  %157 = load i8, ptr addrspace(271) %88, align 2, !dbg !4227
  %158 = zext i8 %157 to i64, !dbg !4229
  %159 = getelementptr inbounds nuw i32, ptr @D_002EDA70, i64 %158, !dbg !4229
  %160 = load i32, ptr %159, align 4, !dbg !4229
  %161 = icmp eq i32 %160, 38, !dbg !4230
  br i1 %161, label %162, label %175, !dbg !4231

162:                                              ; preds = %155
    #dbg_value(ptr %0, !3969, !DIExpression(), !4232)
  %163 = tail call float @BtlAi_GetLowGaugeFactor(ptr noundef readonly %0) #14, !dbg !4235
    #dbg_value(float %163, !3970, !DIExpression(), !4232)
    #dbg_value(ptr addrspace(271) poison, !3971, !DIExpression(), !4232)
  %164 = fcmp oeq float %163, 1.000000e+00, !dbg !4236
  br i1 %164, label %175, label %165, !dbg !4237

165:                                              ; preds = %162
    #dbg_value(ptr addrspace(271) %9, !3971, !DIExpression(), !4232)
  %166 = load i32, ptr addrspace(271) %9, align 4, !dbg !4238
  %167 = sext i32 %166 to i64, !dbg !4239
  %168 = getelementptr inbounds i8, ptr %21, i64 %167, !dbg !4239
  %169 = load i8, ptr %168, align 1, !dbg !4240
  %170 = sitofp i8 %169 to float, !dbg !4241
    #dbg_value(float %170, !3972, !DIExpression(), !4232)
  %171 = fmul float %163, %170, !dbg !4242
  %172 = fsub float %171, %170, !dbg !4243
  %173 = fptosi float %172 to i32, !dbg !4244
  %174 = add nsw i32 %173, 100, !dbg !4245
  br label %175, !dbg !4246

175:                                              ; preds = %165, %162, %155
  %176 = phi i32 [ %156, %155 ], [ %174, %165 ], [ 100, %162 ], !dbg !4226
    #dbg_value(i32 %176, !4102, !DIExpression(), !4111)
  %177 = trunc i32 %176 to i8, !dbg !4247
  store i8 %177, ptr addrspace(271) %22, align 1, !dbg !4248
  %178 = trunc nuw nsw i64 %90 to i32, !dbg !4249
  %179 = getelementptr inbounds nuw %struct.AiThRoll, ptr addrspace(271) %23, i32 %178, !dbg !4249
    #dbg_value(ptr addrspace(271) %179, !4099, !DIExpression(), !4111)
  %180 = tail call i32 @Rand_Range(i32 noundef %176) #12, !dbg !4250
  store i32 %180, ptr addrspace(271) %179, align 4, !dbg !4251
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 4, !dbg !4252
  store i32 0, ptr addrspace(271) %181, align 4, !dbg !4253
  %182 = add nuw nsw i64 %90, 1, !dbg !4254
    #dbg_value(i64 %182, !4100, !DIExpression(), !4111)
  %183 = icmp eq i64 %182, 8, !dbg !4255
  br i1 %183, label %184, label %89, !dbg !4256, !llvm.loop !4257

184:                                              ; preds = %175
  %185 = load i16, ptr addrspace(271) %46, align 2, !dbg !4260
  %186 = sext i16 %185 to i32, !dbg !4261
  br label %187, !dbg !4260

187:                                              ; preds = %184, %76
  %188 = phi i32 [ %186, %184 ], [ %78, %76 ], !dbg !4261
    #dbg_value(i32 %188, !4094, !DIExpression(), !4111)
    #dbg_value(i32 0, !4100, !DIExpression(), !4111)
    #dbg_value(i32 poison, !4101, !DIExpression(), !4111)
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4
    #dbg_value(i64 0, !4100, !DIExpression(), !4111)
  %190 = load i8, ptr addrspace(271) %189, align 1, !dbg !4262
  switch i8 %190, label %194 [
    i8 -2, label %191
    i8 -1, label %373
  ], !dbg !4266

191:                                              ; preds = %187
  %192 = load i32, ptr %3, align 16, !dbg !4267
    #dbg_value(i32 %192, !4101, !DIExpression(), !4111)
  %193 = icmp eq i32 %192, 0, !dbg !4269
  br i1 %193, label %373, label %206, !dbg !4271

194:                                              ; preds = %187
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 12
  %196 = zext i8 %190 to i32, !dbg !4262
    #dbg_value(i32 %196, !4101, !DIExpression(), !4111)
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !4272
  store i32 %196, ptr addrspace(271) %25, align 4, !dbg !4273
  %197 = zext i8 %190 to i64, !dbg !4274
  %198 = getelementptr inbounds nuw i32, ptr @D_002EDA70, i64 %197, !dbg !4274
  %199 = load i32, ptr %198, align 4, !dbg !4274
  %200 = sext i32 %199 to i64, !dbg !4275
  %201 = getelementptr inbounds ptr addrspace(271), ptr @D_002C4768, i64 %200, !dbg !4275
  %202 = load ptr addrspace(271), ptr %201, align 4, !dbg !4275
  %203 = load i8, ptr addrspace(271) %195, align 1, !dbg !4276
  %p32fix.3 = addrspacecast ptr addrspace(271) %202 to ptr
  %204 = tail call i32 %p32fix.3(ptr noundef %0, i8 noundef %203) #12, !dbg !4277
    #dbg_value(i32 %204, !4101, !DIExpression(), !4111)
  store i32 %204, ptr %3, align 16, !dbg !4278
  %205 = icmp eq i32 %204, 0, !dbg !4279
  br i1 %205, label %373, label %206, !dbg !4281

206:                                              ; preds = %194, %191
    #dbg_value(i64 1, !4100, !DIExpression(), !4111)
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 5, !dbg !4262
  %208 = load i8, ptr addrspace(271) %207, align 1, !dbg !4262
  switch i8 %208, label %212 [
    i8 -2, label %209
    i8 -1, label %332
  ], !dbg !4282

209:                                              ; preds = %206
  %210 = load i32, ptr %26, align 4, !dbg !4283
    #dbg_value(i32 %210, !4101, !DIExpression(), !4111)
  %211 = icmp eq i32 %210, 0, !dbg !4284
  br i1 %211, label %373, label %224, !dbg !4285

212:                                              ; preds = %206
  %213 = zext i8 %208 to i32, !dbg !4262
    #dbg_value(i32 %213, !4101, !DIExpression(), !4111)
  store i32 1, ptr addrspace(271) %24, align 4, !dbg !4286
  store i32 %213, ptr addrspace(271) %25, align 4, !dbg !4287
  %214 = zext i8 %208 to i64, !dbg !4274
  %215 = getelementptr inbounds nuw i32, ptr @D_002EDA70, i64 %214, !dbg !4274
  %216 = load i32, ptr %215, align 4, !dbg !4274
  %217 = sext i32 %216 to i64, !dbg !4275
  %218 = getelementptr inbounds ptr addrspace(271), ptr @D_002C4768, i64 %217, !dbg !4275
  %219 = load ptr addrspace(271), ptr %218, align 4, !dbg !4275
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 13, !dbg !4276
  %221 = load i8, ptr addrspace(271) %220, align 1, !dbg !4276
  %p32fix.4 = addrspacecast ptr addrspace(271) %219 to ptr
  %222 = tail call i32 %p32fix.4(ptr noundef %0, i8 noundef %221) #12, !dbg !4288
    #dbg_value(i32 %222, !4101, !DIExpression(), !4111)
  store i32 %222, ptr %27, align 4, !dbg !4289
  %223 = icmp eq i32 %222, 0, !dbg !4290
  br i1 %223, label %373, label %224, !dbg !4291

224:                                              ; preds = %212, %209
    #dbg_value(i32 poison, !4101, !DIExpression(), !4111)
    #dbg_value(i64 2, !4100, !DIExpression(), !4111)
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 6, !dbg !4262
  %226 = load i8, ptr addrspace(271) %225, align 1, !dbg !4262
  switch i8 %226, label %230 [
    i8 -2, label %227
    i8 -1, label %332
  ], !dbg !4292

227:                                              ; preds = %224
  %228 = load i32, ptr %28, align 8, !dbg !4293
    #dbg_value(i32 %228, !4101, !DIExpression(), !4111)
  %229 = icmp eq i32 %228, 0, !dbg !4294
  br i1 %229, label %373, label %242, !dbg !4295

230:                                              ; preds = %224
  %231 = zext i8 %226 to i32, !dbg !4262
    #dbg_value(i32 %231, !4101, !DIExpression(), !4111)
  store i32 2, ptr addrspace(271) %24, align 4, !dbg !4296
  store i32 %231, ptr addrspace(271) %25, align 4, !dbg !4297
  %232 = zext i8 %226 to i64, !dbg !4274
  %233 = getelementptr inbounds nuw i32, ptr @D_002EDA70, i64 %232, !dbg !4274
  %234 = load i32, ptr %233, align 4, !dbg !4274
  %235 = sext i32 %234 to i64, !dbg !4275
  %236 = getelementptr inbounds ptr addrspace(271), ptr @D_002C4768, i64 %235, !dbg !4275
  %237 = load ptr addrspace(271), ptr %236, align 4, !dbg !4275
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 14, !dbg !4276
  %239 = load i8, ptr addrspace(271) %238, align 1, !dbg !4276
  %p32fix.5 = addrspacecast ptr addrspace(271) %237 to ptr
  %240 = tail call i32 %p32fix.5(ptr noundef %0, i8 noundef %239) #12, !dbg !4298
    #dbg_value(i32 %240, !4101, !DIExpression(), !4111)
  store i32 %240, ptr %29, align 8, !dbg !4299
  %241 = icmp eq i32 %240, 0, !dbg !4300
  br i1 %241, label %373, label %242, !dbg !4301

242:                                              ; preds = %230, %227
    #dbg_value(i32 poison, !4101, !DIExpression(), !4111)
    #dbg_value(i64 3, !4100, !DIExpression(), !4111)
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 7, !dbg !4262
  %244 = load i8, ptr addrspace(271) %243, align 1, !dbg !4262
  switch i8 %244, label %248 [
    i8 -2, label %245
    i8 -1, label %332
  ], !dbg !4302

245:                                              ; preds = %242
  %246 = load i32, ptr %30, align 4, !dbg !4303
    #dbg_value(i32 %246, !4101, !DIExpression(), !4111)
  %247 = icmp eq i32 %246, 0, !dbg !4304
  br i1 %247, label %373, label %260, !dbg !4305

248:                                              ; preds = %242
  %249 = zext i8 %244 to i32, !dbg !4262
    #dbg_value(i32 %249, !4101, !DIExpression(), !4111)
  store i32 3, ptr addrspace(271) %24, align 4, !dbg !4306
  store i32 %249, ptr addrspace(271) %25, align 4, !dbg !4307
  %250 = zext i8 %244 to i64, !dbg !4274
  %251 = getelementptr inbounds nuw i32, ptr @D_002EDA70, i64 %250, !dbg !4274
  %252 = load i32, ptr %251, align 4, !dbg !4274
  %253 = sext i32 %252 to i64, !dbg !4275
  %254 = getelementptr inbounds ptr addrspace(271), ptr @D_002C4768, i64 %253, !dbg !4275
  %255 = load ptr addrspace(271), ptr %254, align 4, !dbg !4275
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 15, !dbg !4276
  %257 = load i8, ptr addrspace(271) %256, align 1, !dbg !4276
  %p32fix.6 = addrspacecast ptr addrspace(271) %255 to ptr
  %258 = tail call i32 %p32fix.6(ptr noundef %0, i8 noundef %257) #12, !dbg !4308
    #dbg_value(i32 %258, !4101, !DIExpression(), !4111)
  store i32 %258, ptr %31, align 4, !dbg !4309
  %259 = icmp eq i32 %258, 0, !dbg !4310
  br i1 %259, label %373, label %260, !dbg !4311

260:                                              ; preds = %248, %245
    #dbg_value(i32 poison, !4101, !DIExpression(), !4111)
    #dbg_value(i64 4, !4100, !DIExpression(), !4111)
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 8, !dbg !4262
  %262 = load i8, ptr addrspace(271) %261, align 1, !dbg !4262
  switch i8 %262, label %266 [
    i8 -2, label %263
    i8 -1, label %332
  ], !dbg !4312

263:                                              ; preds = %260
  %264 = load i32, ptr %32, align 16, !dbg !4313
    #dbg_value(i32 %264, !4101, !DIExpression(), !4111)
  %265 = icmp eq i32 %264, 0, !dbg !4314
  br i1 %265, label %373, label %278, !dbg !4315

266:                                              ; preds = %260
  %267 = zext i8 %262 to i32, !dbg !4262
    #dbg_value(i32 %267, !4101, !DIExpression(), !4111)
  store i32 4, ptr addrspace(271) %24, align 4, !dbg !4316
  store i32 %267, ptr addrspace(271) %25, align 4, !dbg !4317
  %268 = zext i8 %262 to i64, !dbg !4274
  %269 = getelementptr inbounds nuw i32, ptr @D_002EDA70, i64 %268, !dbg !4274
  %270 = load i32, ptr %269, align 4, !dbg !4274
  %271 = sext i32 %270 to i64, !dbg !4275
  %272 = getelementptr inbounds ptr addrspace(271), ptr @D_002C4768, i64 %271, !dbg !4275
  %273 = load ptr addrspace(271), ptr %272, align 4, !dbg !4275
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !4276
  %275 = load i8, ptr addrspace(271) %274, align 1, !dbg !4276
  %p32fix.7 = addrspacecast ptr addrspace(271) %273 to ptr
  %276 = tail call i32 %p32fix.7(ptr noundef %0, i8 noundef %275) #12, !dbg !4318
    #dbg_value(i32 %276, !4101, !DIExpression(), !4111)
  store i32 %276, ptr %33, align 16, !dbg !4319
  %277 = icmp eq i32 %276, 0, !dbg !4320
  br i1 %277, label %373, label %278, !dbg !4321

278:                                              ; preds = %266, %263
    #dbg_value(i32 poison, !4101, !DIExpression(), !4111)
    #dbg_value(i64 5, !4100, !DIExpression(), !4111)
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 9, !dbg !4262
  %280 = load i8, ptr addrspace(271) %279, align 1, !dbg !4262
  switch i8 %280, label %284 [
    i8 -2, label %281
    i8 -1, label %332
  ], !dbg !4322

281:                                              ; preds = %278
  %282 = load i32, ptr %34, align 4, !dbg !4323
    #dbg_value(i32 %282, !4101, !DIExpression(), !4111)
  %283 = icmp eq i32 %282, 0, !dbg !4324
  br i1 %283, label %373, label %296, !dbg !4325

284:                                              ; preds = %278
  %285 = zext i8 %280 to i32, !dbg !4262
    #dbg_value(i32 %285, !4101, !DIExpression(), !4111)
  store i32 5, ptr addrspace(271) %24, align 4, !dbg !4326
  store i32 %285, ptr addrspace(271) %25, align 4, !dbg !4327
  %286 = zext i8 %280 to i64, !dbg !4274
  %287 = getelementptr inbounds nuw i32, ptr @D_002EDA70, i64 %286, !dbg !4274
  %288 = load i32, ptr %287, align 4, !dbg !4274
  %289 = sext i32 %288 to i64, !dbg !4275
  %290 = getelementptr inbounds ptr addrspace(271), ptr @D_002C4768, i64 %289, !dbg !4275
  %291 = load ptr addrspace(271), ptr %290, align 4, !dbg !4275
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 17, !dbg !4276
  %293 = load i8, ptr addrspace(271) %292, align 1, !dbg !4276
  %p32fix.8 = addrspacecast ptr addrspace(271) %291 to ptr
  %294 = tail call i32 %p32fix.8(ptr noundef %0, i8 noundef %293) #12, !dbg !4328
    #dbg_value(i32 %294, !4101, !DIExpression(), !4111)
  store i32 %294, ptr %35, align 4, !dbg !4329
  %295 = icmp eq i32 %294, 0, !dbg !4330
  br i1 %295, label %373, label %296, !dbg !4331

296:                                              ; preds = %284, %281
    #dbg_value(i32 poison, !4101, !DIExpression(), !4111)
    #dbg_value(i64 6, !4100, !DIExpression(), !4111)
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 10, !dbg !4262
  %298 = load i8, ptr addrspace(271) %297, align 1, !dbg !4262
  switch i8 %298, label %302 [
    i8 -2, label %299
    i8 -1, label %332
  ], !dbg !4332

299:                                              ; preds = %296
  %300 = load i32, ptr %36, align 8, !dbg !4333
    #dbg_value(i32 %300, !4101, !DIExpression(), !4111)
  %301 = icmp eq i32 %300, 0, !dbg !4334
  br i1 %301, label %373, label %314, !dbg !4335

302:                                              ; preds = %296
  %303 = zext i8 %298 to i32, !dbg !4262
    #dbg_value(i32 %303, !4101, !DIExpression(), !4111)
  store i32 6, ptr addrspace(271) %24, align 4, !dbg !4336
  store i32 %303, ptr addrspace(271) %25, align 4, !dbg !4337
  %304 = zext i8 %298 to i64, !dbg !4274
  %305 = getelementptr inbounds nuw i32, ptr @D_002EDA70, i64 %304, !dbg !4274
  %306 = load i32, ptr %305, align 4, !dbg !4274
  %307 = sext i32 %306 to i64, !dbg !4275
  %308 = getelementptr inbounds ptr addrspace(271), ptr @D_002C4768, i64 %307, !dbg !4275
  %309 = load ptr addrspace(271), ptr %308, align 4, !dbg !4275
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 18, !dbg !4276
  %311 = load i8, ptr addrspace(271) %310, align 1, !dbg !4276
  %p32fix.9 = addrspacecast ptr addrspace(271) %309 to ptr
  %312 = tail call i32 %p32fix.9(ptr noundef %0, i8 noundef %311) #12, !dbg !4338
    #dbg_value(i32 %312, !4101, !DIExpression(), !4111)
  store i32 %312, ptr %37, align 8, !dbg !4339
  %313 = icmp eq i32 %312, 0, !dbg !4340
  br i1 %313, label %373, label %314, !dbg !4341

314:                                              ; preds = %302, %299
    #dbg_value(i32 poison, !4101, !DIExpression(), !4111)
    #dbg_value(i64 7, !4100, !DIExpression(), !4111)
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 11, !dbg !4262
  %316 = load i8, ptr addrspace(271) %315, align 1, !dbg !4262
  switch i8 %316, label %320 [
    i8 -2, label %317
    i8 -1, label %332
  ], !dbg !4342

317:                                              ; preds = %314
  %318 = load i32, ptr %38, align 4, !dbg !4343
    #dbg_value(i32 %318, !4101, !DIExpression(), !4111)
  %319 = icmp eq i32 %318, 0, !dbg !4344
  br i1 %319, label %373, label %332, !dbg !4345

320:                                              ; preds = %314
  %321 = zext i8 %316 to i32, !dbg !4262
    #dbg_value(i32 %321, !4101, !DIExpression(), !4111)
  store i32 7, ptr addrspace(271) %24, align 4, !dbg !4346
  store i32 %321, ptr addrspace(271) %25, align 4, !dbg !4347
  %322 = zext i8 %316 to i64, !dbg !4274
  %323 = getelementptr inbounds nuw i32, ptr @D_002EDA70, i64 %322, !dbg !4274
  %324 = load i32, ptr %323, align 4, !dbg !4274
  %325 = sext i32 %324 to i64, !dbg !4275
  %326 = getelementptr inbounds ptr addrspace(271), ptr @D_002C4768, i64 %325, !dbg !4275
  %327 = load ptr addrspace(271), ptr %326, align 4, !dbg !4275
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 19, !dbg !4276
  %329 = load i8, ptr addrspace(271) %328, align 1, !dbg !4276
  %p32fix.10 = addrspacecast ptr addrspace(271) %327 to ptr
  %330 = tail call i32 %p32fix.10(ptr noundef %0, i8 noundef %329) #12, !dbg !4348
    #dbg_value(i32 %330, !4101, !DIExpression(), !4111)
  store i32 %330, ptr %39, align 4, !dbg !4349
  %331 = icmp eq i32 %330, 0, !dbg !4350
  br i1 %331, label %373, label %332, !dbg !4351

332:                                              ; preds = %314, %296, %278, %260, %242, %224, %206, %317, %320
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 20, !dbg !4352
  %334 = load i8, ptr addrspace(271) %333, align 2, !dbg !4352
  switch i8 %334, label %357 [
    i8 0, label %380
    i8 4, label %335
  ], !dbg !4354

335:                                              ; preds = %332
  %336 = load i32, ptr addrspace(271) %9, align 4, !dbg !4355
    #dbg_value(i32 %336, !4103, !DIExpression(), !4356)
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 24, !dbg !4357
  %338 = load i8, ptr addrspace(271) %337, align 2, !dbg !4357
  %339 = zext i8 %338 to i32, !dbg !4358
  %340 = add nsw i32 %339, -127, !dbg !4359
    #dbg_value(i32 %340, !4108, !DIExpression(), !4356)
  %341 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !4360
  store i32 %340, ptr addrspace(271) %341, align 4, !dbg !4361
  %342 = load i16, ptr addrspace(271) %46, align 2, !dbg !4362
  %343 = trunc i16 %342 to i8, !dbg !4363
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 170, !dbg !4364
  store i8 %343, ptr addrspace(271) %344, align 2, !dbg !4365
  %345 = icmp eq i32 %336, 14, !dbg !4366
  br i1 %345, label %380, label %346, !dbg !4368

346:                                              ; preds = %335
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 228, !dbg !4369
  %348 = getelementptr inbounds [6 x i32], ptr addrspace(271) %347, i32 %336, !dbg !4370
  %349 = getelementptr inbounds i32, ptr addrspace(271) %348, i32 %340, !dbg !4370
  %350 = load i32, ptr addrspace(271) %349, align 4, !dbg !4371
  %351 = add nsw i32 %350, 1, !dbg !4372
  store i32 %351, ptr addrspace(271) %349, align 4, !dbg !4373
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 172, !dbg !4374
  %353 = load i32, ptr addrspace(271) %9, align 4, !dbg !4375
  %354 = getelementptr inbounds i32, ptr addrspace(271) %352, i32 %353, !dbg !4376
  %355 = load i32, ptr addrspace(271) %354, align 4, !dbg !4377
  %356 = add nsw i32 %355, 1, !dbg !4378
  store i32 %356, ptr addrspace(271) %354, align 4, !dbg !4379
  br label %380, !dbg !4380

357:                                              ; preds = %332
  %358 = load i16, ptr addrspace(271) %46, align 2, !dbg !4381
  %359 = add i16 %358, -36, !dbg !4383
  %360 = icmp ult i16 %359, 3, !dbg !4383
  br i1 %360, label %361, label %365, !dbg !4383

361:                                              ; preds = %357
  %362 = zext nneg i16 %359 to i64, !dbg !4383
  %363 = getelementptr inbounds nuw i32, ptr @switch.table.AiThink_EvalRules.2, i64 %362, !dbg !4383
  %364 = load i32, ptr %363, align 4, !dbg !4383
  tail call void @BtlAi_NoteOpponent(ptr noundef %0, i32 noundef %364) #14, !dbg !4384
  br label %365, !dbg !4385

365:                                              ; preds = %357, %361
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !4385
  store i32 %41, ptr addrspace(271) %366, align 4, !dbg !4386
  %367 = load i16, ptr addrspace(271) %46, align 2, !dbg !4387
  %368 = sext i16 %367 to i32, !dbg !4388
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 140, !dbg !4389
  store i32 %368, ptr addrspace(271) %369, align 4, !dbg !4390
  %370 = load i32, ptr addrspace(271) %16, align 4, !dbg !4391
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 108, !dbg !4392
  store i32 %370, ptr addrspace(271) %371, align 4, !dbg !4393
  %372 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !4394
  tail call void @BtlAiSeq_PushRule(ptr noundef %0, ptr noundef %372) #12, !dbg !4395
  br label %380, !dbg !4396

373:                                              ; preds = %209, %212, %227, %230, %245, %248, %263, %266, %281, %284, %299, %302, %317, %320, %187, %191, %194, %50, %40, %84
  %374 = phi i32 [ %43, %40 ], [ %86, %84 ], [ %43, %191 ], [ %43, %50 ], [ %43, %194 ], [ %43, %187 ], [ %43, %320 ], [ %43, %317 ], [ %43, %302 ], [ %43, %299 ], [ %43, %284 ], [ %43, %281 ], [ %43, %266 ], [ %43, %263 ], [ %43, %248 ], [ %43, %245 ], [ %43, %230 ], [ %43, %227 ], [ %43, %212 ], [ %43, %209 ], !dbg !4111
  %375 = phi i32 [ %42, %40 ], [ %42, %84 ], [ %188, %191 ], [ %42, %50 ], [ %188, %194 ], [ %188, %187 ], [ %188, %320 ], [ %188, %317 ], [ %188, %302 ], [ %188, %299 ], [ %188, %284 ], [ %188, %281 ], [ %188, %266 ], [ %188, %263 ], [ %188, %248 ], [ %188, %245 ], [ %188, %230 ], [ %188, %227 ], [ %188, %212 ], [ %188, %209 ], !dbg !4111
    #dbg_value(i32 %375, !4094, !DIExpression(), !4111)
    #dbg_value(i32 %374, !4097, !DIExpression(), !4111)
  %376 = add nuw nsw i32 %41, 1, !dbg !4397
    #dbg_value(i32 %376, !4093, !DIExpression(), !4111)
  %377 = load i16, ptr %1, align 4, !dbg !4119
  %378 = sext i16 %377 to i32, !dbg !4398
  %379 = icmp slt i32 %376, %378, !dbg !4399
  br i1 %379, label %40, label %380, !dbg !4400, !llvm.loop !4401

380:                                              ; preds = %373, %2, %346, %335, %332, %365
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4404
  ret void, !dbg !4405
}

; Function Attrs: noimplicitfloat
declare !dbg !4406 dso_local void @BtlAiSeq_PushRule(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 6) i32 @AiThink_GetBlastStep(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4410 {
    #dbg_value(ptr %0, !4412, !DIExpression(), !4417)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4418
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !4419
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !4420
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4421
    #dbg_value(ptr addrspace(271) %5, !4413, !DIExpression(), !4417)
  %6 = load i32, ptr %0, align 8, !dbg !4422
  %7 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %6) #12, !dbg !4423
    #dbg_value(i32 %7, !4414, !DIExpression(), !4417)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4424
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !4425
    #dbg_value(ptr addrspace(271) %9, !4415, !DIExpression(), !4417)
    #dbg_value(i32 %7, !4416, !DIExpression(DW_OP_constu, 60, DW_OP_minus, DW_OP_stack_value), !4417)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !4426
  %11 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 %7, !dbg !4428
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !4428
  %13 = icmp eq i8 %12, 15, !dbg !4429
  br i1 %13, label %25, label %14, !dbg !4430

14:                                               ; preds = %1
    #dbg_value(i32 %7, !4416, !DIExpression(DW_OP_constu, 60, DW_OP_minus, DW_OP_stack_value), !4417)
  %15 = and i32 %7, -4, !dbg !4431
  %16 = icmp eq i32 %15, 60, !dbg !4431
  br i1 %16, label %17, label %25, !dbg !4433

17:                                               ; preds = %14
  %18 = load i32, ptr addrspace(271) %9, align 4, !dbg !4434
  %19 = and i32 %18, 256, !dbg !4436
  %20 = icmp eq i32 %19, 0, !dbg !4437
  br i1 %20, label %23, label %21, !dbg !4438

21:                                               ; preds = %17
  %22 = add nsw i32 %7, -58, !dbg !4439
  br label %25, !dbg !4441

23:                                               ; preds = %17
  %24 = add nsw i32 %7, -59, !dbg !4442
  br label %25, !dbg !4443

25:                                               ; preds = %14, %1, %23, %21
  %26 = phi i32 [ %24, %23 ], [ 1, %1 ], [ %22, %21 ], [ 0, %14 ], !dbg !4417
  ret i32 %26, !dbg !4444
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @AiThink_TickCooldown(ptr noundef captures(none) %0) local_unnamed_addr #9 !dbg !4445 {
    #dbg_value(ptr %0, !4447, !DIExpression(), !4449)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !4450
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4451
    #dbg_value(ptr addrspace(271) %3, !4448, !DIExpression(), !4449)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !4452
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !4452
  %6 = icmp sgt i32 %5, 0, !dbg !4454
  br i1 %6, label %7, label %9, !dbg !4455

7:                                                ; preds = %1
  %8 = add nsw i32 %5, -1, !dbg !4456
  store i32 %8, ptr addrspace(271) %4, align 4, !dbg !4458
  br label %9, !dbg !4459

9:                                                ; preds = %7, %1
  ret void, !dbg !4460
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @AiThink_Think(ptr noundef %0) local_unnamed_addr #0 !dbg !4461 {
    #dbg_assign(i1 poison, !4466, !DIExpression(), !4468, ptr @__const.AiThink_Think.next, !DIExpression(), !4469)
    #dbg_value(ptr %0, !4463, !DIExpression(), !4469)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4470
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4471
    #dbg_value(ptr addrspace(271) %3, !4464, !DIExpression(), !4469)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4472
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !4473
    #dbg_value(ptr addrspace(271) %5, !4465, !DIExpression(), !4469)
    #dbg_assign(i1 poison, !4466, !DIExpression(), !4474, ptr @__const.AiThink_Think.next, !DIExpression(), !4469)
    #dbg_value(ptr %0, !4447, !DIExpression(), !4475)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !4477
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4478
    #dbg_value(ptr addrspace(271) %7, !4448, !DIExpression(), !4475)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 164, !dbg !4479
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !4479
  %10 = icmp sgt i32 %9, 0, !dbg !4480
  br i1 %10, label %11, label %13, !dbg !4481

11:                                               ; preds = %1
  %12 = add nsw i32 %9, -1, !dbg !4482
  store i32 %12, ptr addrspace(271) %8, align 4, !dbg !4483
  br label %13, !dbg !4484

13:                                               ; preds = %1, %11
    #dbg_value(ptr addrspace(271) %7, !4467, !DIExpression(), !4469)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !4485
  store i32 7, ptr addrspace(271) %14, align 4, !dbg !4486
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !4487
  store i32 5, ptr addrspace(271) %15, align 4, !dbg !4488
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 168, !dbg !4489
  %17 = load i32, ptr addrspace(271) %14, align 4, !dbg !4490
  %18 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %16, i32 %17, !dbg !4491
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !4491
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !4491
  tail call void @AiThink_EvalRules(ptr noundef %0, ptr noundef %20) #14, !dbg !4492
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !4493
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !4493
  %23 = icmp eq i32 %22, 0, !dbg !4495
  br i1 %23, label %24, label %44, !dbg !4496

24:                                               ; preds = %13
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4497
  %26 = load i32, ptr %25, align 8, !dbg !4497
  %27 = icmp slt i32 %26, 0, !dbg !4499
  br i1 %27, label %44, label %28, !dbg !4500

28:                                               ; preds = %24
  store i32 4, ptr addrspace(271) %14, align 4, !dbg !4501
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 184, !dbg !4502
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !4502
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !4502
  tail call void @AiThink_EvalRules(ptr noundef nonnull %0, ptr noundef %31) #14, !dbg !4503
  %32 = load i32, ptr addrspace(271) %21, align 4, !dbg !4504
  %33 = icmp eq i32 %32, 0, !dbg !4506
  br i1 %33, label %34, label %44, !dbg !4507

34:                                               ; preds = %28
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !4508
  %35 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !4509
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !4509
  tail call void @AiThink_EvalRules(ptr noundef nonnull %0, ptr noundef %36) #14, !dbg !4510
  %37 = load i32, ptr addrspace(271) %15, align 4, !dbg !4511
  %38 = sext i32 %37 to i64, !dbg !4512
  %39 = getelementptr inbounds i32, ptr @__const.AiThink_Think.next, i64 %38, !dbg !4512
  %40 = load i32, ptr %39, align 4, !dbg !4513
  store i32 %40, ptr addrspace(271) %14, align 4, !dbg !4514
  %41 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %16, i32 %40, !dbg !4515
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !4515
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !4515
  tail call void @AiThink_EvalRules(ptr noundef nonnull %0, ptr noundef %43) #14, !dbg !4516
  br label %44, !dbg !4517

44:                                               ; preds = %28, %24, %13, %34
  ret void, !dbg !4518
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @AiThink_BindData(i32 noundef %0) local_unnamed_addr #10 !dbg !4519 {
    #dbg_value(i32 %0, !4523, !DIExpression(), !4531)
    #dbg_value(ptr addrspace(271) null, !4524, !DIExpression(), !4531)
  %2 = icmp eq i32 %0, 1, !dbg !4532
  br i1 %2, label %112, label %3, !dbg !4533

3:                                                ; preds = %1
  %4 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !4534
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !4535
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4536
    #dbg_value(ptr addrspace(271) %6, !4527, !DIExpression(), !4537)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !4538
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !4538
  %9 = and i32 %8, -4, !dbg !4539
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !4540
    #dbg_value(ptr addrspace(271) %10, !4524, !DIExpression(), !4531)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !4541
  br i1 %11, label %112, label %12, !dbg !4543

12:                                               ; preds = %3
    #dbg_value(ptr addrspace(271) %10, !4525, !DIExpression(), !4531)
  %13 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4544
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 21008, !dbg !4545
  store i32 0, ptr addrspace(271) %14, align 8, !dbg !4546
  %15 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4547
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 21012, !dbg !4548
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !4549
  %18 = and i32 %17, -2, !dbg !4550
  store i32 %18, ptr addrspace(271) %16, align 4, !dbg !4551
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 328, !dbg !4552
    #dbg_value(ptr addrspace(271) %19, !4524, !DIExpression(), !4531)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 164, !dbg !4553
  store ptr addrspace(271) %19, ptr addrspace(271) %20, align 4, !dbg !4554
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2256, !dbg !4555
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 332, !dbg !4556
  store ptr addrspace(271) %21, ptr addrspace(271) %22, align 4, !dbg !4557
  %23 = load i32, ptr addrspace(271) %10, align 4, !dbg !4558
  %24 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %23, !dbg !4559
    #dbg_value(ptr addrspace(271) %24, !4524, !DIExpression(), !4531)
    #dbg_value(i32 0, !4526, !DIExpression(), !4531)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 168
    #dbg_value(ptr addrspace(271) %24, !4524, !DIExpression(), !4531)
    #dbg_value(i32 0, !4526, !DIExpression(), !4531)
    #dbg_value(ptr addrspace(271) %24, !4524, !DIExpression(), !4531)
    #dbg_value(i32 0, !4526, !DIExpression(), !4531)
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 4, !dbg !4560
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !4563
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !4564
  store ptr addrspace(271) %26, ptr addrspace(271) %27, align 4, !dbg !4565
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !4566
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !4566
  %30 = getelementptr inbounds i8, ptr addrspace(271) %24, i32 %29, !dbg !4567
    #dbg_value(ptr addrspace(271) %30, !4524, !DIExpression(), !4531)
    #dbg_value(i32 1, !4526, !DIExpression(), !4531)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 172, !dbg !4568
  store ptr addrspace(271) %30, ptr addrspace(271) %31, align 4, !dbg !4569
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !4570
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !4564
  store ptr addrspace(271) %32, ptr addrspace(271) %33, align 4, !dbg !4571
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !4566
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !4566
  %36 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %35, !dbg !4572
    #dbg_value(ptr addrspace(271) %36, !4524, !DIExpression(), !4531)
    #dbg_value(i32 2, !4526, !DIExpression(), !4531)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 176, !dbg !4568
  store ptr addrspace(271) %36, ptr addrspace(271) %37, align 4, !dbg !4573
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 8, !dbg !4574
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !4564
  store ptr addrspace(271) %38, ptr addrspace(271) %39, align 4, !dbg !4575
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !4566
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !4566
  %42 = getelementptr inbounds i8, ptr addrspace(271) %36, i32 %41, !dbg !4576
    #dbg_value(ptr addrspace(271) %42, !4524, !DIExpression(), !4531)
    #dbg_value(i32 3, !4526, !DIExpression(), !4531)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 180, !dbg !4568
  store ptr addrspace(271) %42, ptr addrspace(271) %43, align 4, !dbg !4577
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !4578
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !4564
  store ptr addrspace(271) %44, ptr addrspace(271) %45, align 4, !dbg !4579
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !4566
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !4566
  %48 = getelementptr inbounds i8, ptr addrspace(271) %42, i32 %47, !dbg !4580
    #dbg_value(ptr addrspace(271) %48, !4524, !DIExpression(), !4531)
    #dbg_value(i32 4, !4526, !DIExpression(), !4531)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 184, !dbg !4568
  store ptr addrspace(271) %48, ptr addrspace(271) %49, align 4, !dbg !4581
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 8, !dbg !4582
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !4564
  store ptr addrspace(271) %50, ptr addrspace(271) %51, align 4, !dbg !4583
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !4566
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !4566
  %54 = getelementptr inbounds i8, ptr addrspace(271) %48, i32 %53, !dbg !4584
    #dbg_value(ptr addrspace(271) %54, !4524, !DIExpression(), !4531)
    #dbg_value(i32 5, !4526, !DIExpression(), !4531)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 188, !dbg !4568
  store ptr addrspace(271) %54, ptr addrspace(271) %55, align 4, !dbg !4585
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 8, !dbg !4586
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 4, !dbg !4564
  store ptr addrspace(271) %56, ptr addrspace(271) %57, align 4, !dbg !4587
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !4566
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !4566
  %60 = getelementptr inbounds i8, ptr addrspace(271) %54, i32 %59, !dbg !4588
    #dbg_value(ptr addrspace(271) %60, !4524, !DIExpression(), !4531)
    #dbg_value(i32 6, !4526, !DIExpression(), !4531)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 192, !dbg !4568
  store ptr addrspace(271) %60, ptr addrspace(271) %61, align 4, !dbg !4589
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 8, !dbg !4590
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !4564
  store ptr addrspace(271) %62, ptr addrspace(271) %63, align 4, !dbg !4591
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !4566
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !4566
  %66 = getelementptr inbounds i8, ptr addrspace(271) %60, i32 %65, !dbg !4592
    #dbg_value(ptr addrspace(271) %66, !4524, !DIExpression(), !4531)
    #dbg_value(i32 7, !4526, !DIExpression(), !4531)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 196, !dbg !4568
  store ptr addrspace(271) %66, ptr addrspace(271) %67, align 4, !dbg !4593
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 8, !dbg !4594
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 4, !dbg !4564
  store ptr addrspace(271) %68, ptr addrspace(271) %69, align 4, !dbg !4595
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !4566
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !4566
  %72 = getelementptr inbounds i8, ptr addrspace(271) %66, i32 %71, !dbg !4596
    #dbg_value(ptr addrspace(271) %72, !4524, !DIExpression(), !4531)
    #dbg_value(i32 8, !4526, !DIExpression(), !4531)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 200
    #dbg_value(i32 0, !4526, !DIExpression(), !4531)
  br label %74, !dbg !4597

74:                                               ; preds = %74, %12
  %75 = phi ptr addrspace(271) [ %72, %12 ], [ %107, %74 ]
  %76 = phi i32 [ 0, %12 ], [ %108, %74 ]
    #dbg_value(ptr addrspace(271) %75, !4524, !DIExpression(), !4531)
    #dbg_value(i32 %76, !4526, !DIExpression(), !4531)
  %77 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %73, i32 %76, !dbg !4598
  %78 = getelementptr inbounds nuw i32, ptr addrspace(271) %10, i32 %76, !dbg !4601
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 36, !dbg !4601
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !4601
  %81 = icmp eq i32 %80, 0, !dbg !4603
  %82 = select i1 %81, ptr addrspace(271) null, ptr addrspace(271) %75, !dbg !4604
  store ptr addrspace(271) %82, ptr addrspace(271) %77, align 4, !dbg !4605
  %83 = getelementptr inbounds i8, ptr addrspace(271) %75, i32 %80, !dbg !4606
    #dbg_value(ptr addrspace(271) %83, !4524, !DIExpression(), !4531)
  %84 = or disjoint i32 %76, 1, !dbg !4607
    #dbg_value(i32 %84, !4526, !DIExpression(), !4531)
  %85 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %73, i32 %84, !dbg !4598
  %86 = getelementptr inbounds nuw i32, ptr addrspace(271) %10, i32 %84, !dbg !4601
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 36, !dbg !4601
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !4601
  %89 = icmp eq i32 %88, 0, !dbg !4608
  %90 = select i1 %89, ptr addrspace(271) null, ptr addrspace(271) %83, !dbg !4609
  store ptr addrspace(271) %90, ptr addrspace(271) %85, align 4, !dbg !4605
  %91 = getelementptr inbounds i8, ptr addrspace(271) %83, i32 %88, !dbg !4610
    #dbg_value(ptr addrspace(271) %91, !4524, !DIExpression(), !4531)
  %92 = or disjoint i32 %76, 2, !dbg !4611
    #dbg_value(i32 %92, !4526, !DIExpression(), !4531)
  %93 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %73, i32 %92, !dbg !4598
  %94 = getelementptr inbounds nuw i32, ptr addrspace(271) %10, i32 %92, !dbg !4601
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 36, !dbg !4601
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !4601
  %97 = icmp eq i32 %96, 0, !dbg !4612
  %98 = select i1 %97, ptr addrspace(271) null, ptr addrspace(271) %91, !dbg !4613
  store ptr addrspace(271) %98, ptr addrspace(271) %93, align 4, !dbg !4605
  %99 = getelementptr inbounds i8, ptr addrspace(271) %91, i32 %96, !dbg !4614
    #dbg_value(ptr addrspace(271) %99, !4524, !DIExpression(), !4531)
  %100 = or disjoint i32 %76, 3, !dbg !4615
    #dbg_value(i32 %100, !4526, !DIExpression(), !4531)
  %101 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %73, i32 %100, !dbg !4598
  %102 = getelementptr inbounds nuw i32, ptr addrspace(271) %10, i32 %100, !dbg !4601
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 36, !dbg !4601
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !4601
  %105 = icmp eq i32 %104, 0, !dbg !4616
  %106 = select i1 %105, ptr addrspace(271) null, ptr addrspace(271) %99, !dbg !4617
  store ptr addrspace(271) %106, ptr addrspace(271) %101, align 4, !dbg !4605
  %107 = getelementptr inbounds i8, ptr addrspace(271) %99, i32 %104, !dbg !4618
    #dbg_value(ptr addrspace(271) %107, !4524, !DIExpression(), !4531)
  %108 = add nuw nsw i32 %76, 4, !dbg !4619
    #dbg_value(i32 %108, !4526, !DIExpression(), !4531)
  %109 = icmp eq i32 %108, 32, !dbg !4620
  br i1 %109, label %110, label %74, !dbg !4621, !llvm.loop !4622

110:                                              ; preds = %74
  %111 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4625
  store ptr addrspace(271) %10, ptr addrspace(271) %111, align 8, !dbg !4626
  br label %112, !dbg !4627

112:                                              ; preds = %110, %1, %3
  ret void, !dbg !4629
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @AiThink_ReadKit(ptr noundef captures(none) initializes((12, 24)) %0) local_unnamed_addr #0 !dbg !4630 {
    #dbg_value(ptr %0, !4632, !DIExpression(), !4636)
  %2 = load i32, ptr %0, align 8, !dbg !4637
  %3 = tail call ptr @BtlCharApi_GetMoveTable(i32 noundef %2) #12, !dbg !4638
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4639
    #dbg_value(ptr addrspace(271) %4, !4633, !DIExpression(), !4636)
  %5 = load i32, ptr %0, align 8, !dbg !4640
  %6 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %5) #12, !dbg !4641
    #dbg_value(ptr addrspace(271) poison, !4634, !DIExpression(), !4636)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4642
  store i32 0, ptr %7, align 4, !dbg !4643
    #dbg_value(i32 0, !4635, !DIExpression(), !4636)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 158
    #dbg_value(i32 0, !4635, !DIExpression(), !4636)
    #dbg_value(i32 0, !4635, !DIExpression(), !4636)
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !4644
  %10 = icmp eq i8 %9, 6, !dbg !4648
  br i1 %10, label %11, label %13, !dbg !4649

11:                                               ; preds = %1
  store i32 1, ptr %7, align 4, !dbg !4650
  %12 = load i8, ptr addrspace(271) %8, align 1, !dbg !4652
  br label %13, !dbg !4654

13:                                               ; preds = %11, %1
  %14 = phi i32 [ 1, %11 ], [ 0, %1 ]
  %15 = phi i8 [ %12, %11 ], [ %9, %1 ], !dbg !4652
  %16 = icmp eq i8 %15, 7, !dbg !4655
  br i1 %16, label %17, label %19, !dbg !4656

17:                                               ; preds = %13
  %18 = or disjoint i32 %14, 2, !dbg !4657
  store i32 %18, ptr %7, align 4, !dbg !4659
  br label %19, !dbg !4660

19:                                               ; preds = %13, %17
  %20 = phi i32 [ %14, %13 ], [ %18, %17 ]
    #dbg_value(i32 1, !4635, !DIExpression(), !4636)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 159, !dbg !4644
  %22 = load i8, ptr addrspace(271) %21, align 1, !dbg !4644
  %23 = icmp eq i8 %22, 6, !dbg !4661
  br i1 %23, label %24, label %27, !dbg !4662

24:                                               ; preds = %19
  %25 = or i32 %20, 1, !dbg !4663
  store i32 %25, ptr %7, align 4, !dbg !4664
  %26 = load i8, ptr addrspace(271) %21, align 1, !dbg !4652
  br label %27, !dbg !4654

27:                                               ; preds = %24, %19
  %28 = phi i32 [ %25, %24 ], [ %20, %19 ]
  %29 = phi i8 [ %26, %24 ], [ %22, %19 ], !dbg !4652
  %30 = icmp eq i8 %29, 7, !dbg !4665
  %31 = or i32 %28, 2, !dbg !4666
  %32 = select i1 %30, i32 %31, i32 %28, !dbg !4666
    #dbg_value(i32 2, !4635, !DIExpression(), !4636)
  %33 = icmp eq i32 %32, 3, !dbg !4667
  %34 = or i1 %30, %33, !dbg !4669
  br i1 %34, label %35, label %37, !dbg !4669

35:                                               ; preds = %27
  %36 = select i1 %33, i32 1, i32 %32, !dbg !4671
  store i32 %36, ptr %7, align 4, !dbg !4669
  br label %37, !dbg !4669

37:                                               ; preds = %27, %35
  %38 = load i32, ptr %0, align 8, !dbg !4669
  %39 = tail call i32 @BtlCharApi_HasParamBit80(i32 noundef %38) #12, !dbg !4672
  %40 = icmp eq i32 %39, 0, !dbg !4673
  br i1 %40, label %44, label %41, !dbg !4674

41:                                               ; preds = %37
  %42 = load i32, ptr %7, align 4, !dbg !4675
  %43 = or i32 %42, 4, !dbg !4677
  store i32 %43, ptr %7, align 4, !dbg !4678
  br label %44, !dbg !4679

44:                                               ; preds = %41, %37
  %45 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4680
    #dbg_value(ptr addrspace(271) %45, !4634, !DIExpression(), !4636)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 412, !dbg !4681
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !4682
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 416, !dbg !4683
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !4683
  %50 = tail call i32 @llvm.smin.i32(i32 %47, i32 %49), !dbg !4682
  %51 = sdiv i32 %50, 1000, !dbg !4684
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4685
  store i32 %51, ptr %52, align 8, !dbg !4686
  %53 = load i32, ptr addrspace(271) %46, align 4, !dbg !4687
  %54 = load i32, ptr addrspace(271) %48, align 4, !dbg !4688
  %55 = tail call i32 @llvm.smax.i32(i32 %53, i32 %54), !dbg !4689
  %56 = sdiv i32 %55, 1000, !dbg !4690
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4691
  store i32 %56, ptr %57, align 4, !dbg !4692
  ret void, !dbg !4693
}

; Function Attrs: noimplicitfloat
declare !dbg !4694 dso_local i32 @BtlCharApi_HasParamBit80(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @AiThink_ResetSide(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4695 {
  %3 = alloca [256 x i8], align 16, !DIAssignID !4734
    #dbg_assign(i1 poison, !4701, !DIExpression(), !4734, ptr %3, !DIExpression(), !4735)
    #dbg_value(i32 %0, !4699, !DIExpression(), !4735)
    #dbg_value(i32 %1, !4700, !DIExpression(), !4735)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4736
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4737
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !4738
  %6 = getelementptr inbounds %struct.AiThWork, ptr addrspace(271) %5, i32 %0, !dbg !4739
    #dbg_value(ptr addrspace(271) %6, !4705, !DIExpression(), !4735)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192, !dbg !4740
    #dbg_value(ptr addrspace(271) %7, !4707, !DIExpression(), !4735)
    #dbg_value(ptr addrspace(271) null, !4709, !DIExpression(), !4735)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !4741
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !4741
  %10 = and i32 %9, 1, !dbg !4743
  %11 = icmp eq i32 %10, 0, !dbg !4744
  br i1 %11, label %18, label %12, !dbg !4745

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !4746
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 8, !dbg !4746
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !4749
  br i1 %15, label %18, label %16, !dbg !4750

16:                                               ; preds = %12
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !4751
  tail call void @Heap_Free(ptr noundef %17) #12, !dbg !4753
  store ptr addrspace(271) null, ptr addrspace(271) %13, align 8, !dbg !4754
  br label %18, !dbg !4755

18:                                               ; preds = %12, %16, %2
  %19 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4756
  %20 = tail call ptr @memset(ptr noundef %19, i32 noundef 0, i32 noundef 1312) #12, !dbg !4757
  %21 = icmp eq i32 %1, 0, !dbg !4758
  br i1 %21, label %22, label %39, !dbg !4759

22:                                               ; preds = %18
  %23 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !4760
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !4761
    #dbg_value(ptr addrspace(271) %24, !4711, !DIExpression(), !4762)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !4763
  br i1 %25, label %28, label %26, !dbg !4764

26:                                               ; preds = %22
  %27 = tail call ptr @BtlChar_GetObj(ptr noundef %23) #12, !dbg !4765
  br label %28, !dbg !4766

28:                                               ; preds = %22, %26
  %29 = phi ptr [ %27, %26 ], [ null, %22 ], !dbg !4767
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !4768
    #dbg_value(ptr addrspace(271) %30, !4715, !DIExpression(), !4762)
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !4769
  br i1 %31, label %32, label %34, !dbg !4770

32:                                               ; preds = %28
    #dbg_value(ptr addrspace(271) null, !4709, !DIExpression(), !4735)
  %33 = call ptr @strcpy(ptr noundef nonnull %3, ptr noundef nonnull @.str) #12, !dbg !4771
  br label %39, !dbg !4772

34:                                               ; preds = %28
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 2356, !dbg !4774
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !4774
    #dbg_value(ptr addrspace(271) %36, !4709, !DIExpression(), !4735)
  %37 = call ptr @strcpy(ptr noundef nonnull %3, ptr noundef nonnull @.str) #12, !dbg !4771
  %38 = icmp eq ptr addrspace(271) %36, null, !dbg !4775
  br i1 %38, label %39, label %41, !dbg !4776

39:                                               ; preds = %18, %32, %34
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !4777
  store ptr addrspace(271) null, ptr addrspace(271) %40, align 8, !dbg !4779
  br label %88, !dbg !4780

41:                                               ; preds = %34
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !4781
  store ptr addrspace(271) %36, ptr addrspace(271) %42, align 8, !dbg !4782
  store i32 %0, ptr addrspace(271) %6, align 8, !dbg !4783
  %43 = load i32, ptr addrspace(271) %8, align 4, !dbg !4784
  %44 = and i32 %43, -2, !dbg !4785
  store i32 %44, ptr addrspace(271) %8, align 4, !dbg !4786
  %45 = call i32 @BtlCharApi_GetCpuLevel(i32 noundef %0) #12, !dbg !4787
    #dbg_value(i32 %45, !4725, !DIExpression(), !4788)
  %46 = load i32, ptr addrspace(271) %6, align 8, !dbg !4789
    #dbg_value(i32 %46, !4727, !DIExpression(), !4788)
  call void @BtlAiMgr_SetLevel(i32 noundef %46, i32 noundef %45) #12, !dbg !4790
  %47 = load i32, ptr addrspace(271) %6, align 8, !dbg !4791
  %48 = call i32 @BtlCharApi_GetAiType(i32 noundef %47) #12, !dbg !4792
    #dbg_value(i32 %48, !4728, !DIExpression(), !4793)
  %49 = load i32, ptr addrspace(271) %6, align 8, !dbg !4794
    #dbg_value(i32 %49, !4730, !DIExpression(), !4793)
  call void @BtlAiMgr_SetType(i32 noundef %49, i32 noundef %48) #12, !dbg !4795
  %50 = icmp sgt i32 %0, 1, !dbg !4796
  br i1 %50, label %51, label %63, !dbg !4797

51:                                               ; preds = %41
  %52 = add nsw i32 %0, -2, !dbg !4798
  %53 = call i32 @Port_FightLevel(i32 noundef %52) #12, !dbg !4799
    #dbg_value(i32 %53, !4731, !DIExpression(), !4800)
  %54 = icmp slt i32 %53, 0, !dbg !4801
  br i1 %54, label %55, label %60, !dbg !4803

55:                                               ; preds = %51
  %56 = call i32 @BtlCharApi_GetCpuLevel(i32 noundef 1) #12, !dbg !4804
  %57 = icmp sgt i32 %56, -1, !dbg !4806
  br i1 %57, label %58, label %60, !dbg !4807

58:                                               ; preds = %55
  %59 = call i32 @BtlCharApi_GetCpuLevel(i32 noundef 1) #12, !dbg !4808
  br label %60, !dbg !4804

60:                                               ; preds = %58, %55, %51
  %61 = phi i32 [ %53, %51 ], [ %59, %58 ], [ 13, %55 ], !dbg !4800
    #dbg_value(i32 %61, !4731, !DIExpression(), !4800)
  %62 = load i32, ptr addrspace(271) %6, align 8, !dbg !4809
  call void @BtlAiMgr_SetLevel(i32 noundef %62, i32 noundef %61) #12, !dbg !4810
  br label %63, !dbg !4811

63:                                               ; preds = %60, %41
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !4812
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !4813
  call void @BtlAiSeq_Reset(ptr noundef %65) #12, !dbg !4814
  %66 = load i32, ptr addrspace(271) %6, align 8, !dbg !4815
  %67 = call float @BtlCharApi_GetRadius(i32 noundef %66) #12, !dbg !4816
  %68 = load i32, ptr addrspace(271) %6, align 8, !dbg !4817
  %69 = sext i32 %68 to i64, !dbg !4818
  %70 = getelementptr inbounds i32, ptr @gPortTarget, i64 %69, !dbg !4818
  %71 = load i32, ptr %70, align 4, !dbg !4818
  %72 = call float @BtlCharApi_GetRadius(i32 noundef %71) #12, !dbg !4819
  %73 = fadd float %67, %72, !dbg !4820
  %74 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4821
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 8, !dbg !4822
  store float %73, ptr addrspace(271) %75, align 8, !dbg !4823
  %76 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !4824
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 8, !dbg !4825
  %78 = load float, ptr addrspace(271) %77, align 8, !dbg !4826
  store float %78, ptr addrspace(271) %7, align 8, !dbg !4827
  %79 = call float @BtlCharApi_GetCloseRange(i32 noundef %0) #12, !dbg !4828
  %80 = call float @BtlCharApi_GetRadius(i32 noundef %0) #12, !dbg !4829
  %81 = fsub float %79, %80, !dbg !4830
    #dbg_value(float %81, !4710, !DIExpression(), !4735)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 196, !dbg !4831
  store float %81, ptr addrspace(271) %82, align 4, !dbg !4832
  %83 = fmul float %81, 5.000000e+00, !dbg !4833
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !4834
  store float %83, ptr addrspace(271) %84, align 8, !dbg !4835
  %85 = fmul float %81, 1.000000e+01, !dbg !4836
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 204, !dbg !4837
  store float %85, ptr addrspace(271) %86, align 4, !dbg !4838
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 208, !dbg !4839
  store float %85, ptr addrspace(271) %87, align 8, !dbg !4840
  call void @AiThink_ReadKit(ptr noundef %19) #14, !dbg !4841
  br label %88, !dbg !4842

88:                                               ; preds = %63, %39
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4844
  ret void, !dbg !4845
}

; Function Attrs: noimplicitfloat
declare !dbg !4846 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4851 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4854 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4857 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4861 dso_local ptr @strcpy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4867 dso_local i32 @BtlCharApi_GetCpuLevel(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4868 dso_local void @BtlAiMgr_SetLevel(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4869 dso_local i32 @BtlCharApi_GetAiType(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4870 dso_local void @BtlAiMgr_SetType(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4871 dso_local i32 @Port_FightLevel(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4874 dso_local void @BtlAiSeq_Reset(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4878 dso_local float @BtlCharApi_GetCloseRange(i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #11

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!475, !476, !477, !478, !479, !480, !481}
!llvm.ident = !{!482}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2337, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/btl_ai_cond.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 192, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 24)
!7 = distinct !DICompileUnit(language: DW_LANG_C89, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !9, globals: !474, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/src/src/battle/btl_ai_cond.c", directory: "/src")
!9 = !{!10, !13, !15, !32, !21, !33, !34, !47, !244, !386, !411, !425, !428, !461, !470, !53, !62, !89, !101}
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !14)
!14 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeqEntry", file: !17, line: 38, baseType: !18)
!17 = !DIFile(filename: "include/battle/btl_ai.h", directory: "/src")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeqEntry", file: !17, line: 33, size: 64, elements: !19)
!19 = !{!20, !23, !26}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !18, file: !17, line: 34, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !22)
!22 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !18, file: !17, line: 36, baseType: !24, size: 8, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !11, line: 13, baseType: !25)
!25 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "pad05", scope: !18, file: !17, line: 37, baseType: !27, size: 24, offset: 40)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 24, elements: !30)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !29)
!29 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!30 = !{!31}
!31 = !DISubrange(count: 3)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiRateRow", file: !2, line: 476, baseType: !36)
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiRateRow", file: !2, line: 467, size: 128, elements: !37)
!37 = !{!38, !39, !41, !42, !43, !44, !45, !46}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "c0", scope: !36, file: !2, line: 468, baseType: !24, size: 8)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "pad1", scope: !36, file: !2, line: 469, baseType: !40, size: 24, offset: 8)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 24, elements: !30)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "c4", scope: !36, file: !2, line: 470, baseType: !24, size: 8, offset: 32)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "pad5", scope: !36, file: !2, line: 471, baseType: !40, size: 24, offset: 40)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "c8", scope: !36, file: !2, line: 472, baseType: !24, size: 8, offset: 64)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "pad9", scope: !36, file: !2, line: 473, baseType: !40, size: 24, offset: 72)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "c12", scope: !36, file: !2, line: 474, baseType: !24, size: 8, offset: 96)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "padD", scope: !36, file: !2, line: 475, baseType: !40, size: 24, offset: 104)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThMgr", file: !49, line: 212, baseType: !50)
!49 = !DIFile(filename: "include/battle/btl_ai_think.h", directory: "/src")
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThMgr", file: !49, line: 203, size: 168192, elements: !51)
!51 = !{!52, !120, !121, !122, !123, !241, !242, !243}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !50, file: !49, line: 204, baseType: !53, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThData", file: !49, line: 193, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThData", file: !49, line: 188, size: 2624, elements: !56)
!56 = !{!57, !61, !87, !116}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !55, file: !49, line: 189, baseType: !58, size: 1312)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 1312, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 41)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "act", scope: !55, file: !49, line: 190, baseType: !62, size: 32, offset: 1312)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThActTable", file: !49, line: 157, baseType: !64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThActTable", file: !49, line: 150, size: 15456, elements: !65)
!65 = !{!66, !67, !69, !73, !79, !83}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !64, file: !49, line: 151, baseType: !10, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !64, file: !49, line: 152, baseType: !68, size: 32, offset: 32)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !64, file: !49, line: 153, baseType: !70, size: 5120, offset: 64)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 5120, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 640)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "seqFlags", scope: !64, file: !49, line: 154, baseType: !74, size: 2048, offset: 5184)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !75, size: 2048, elements: !77)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !11, line: 16, baseType: !76)
!76 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!77 = !{!78}
!78 = !DISubrange(count: 128)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "actClass", scope: !64, file: !49, line: 155, baseType: !80, size: 8192, offset: 7232)
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 8192, elements: !81)
!81 = !{!82}
!82 = !DISubrange(count: 1024)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk788", scope: !64, file: !49, line: 156, baseType: !84, size: 8, offset: 15424)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 8, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 1)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "rules", scope: !55, file: !49, line: 191, baseType: !88, size: 256, offset: 1344)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !89, size: 256, elements: !109)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 32)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThRuleList", file: !49, line: 147, baseType: !91)
!91 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThRuleList", file: !49, line: 143, size: 64, elements: !92)
!92 = !{!93, !96, !100}
!93 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !91, file: !49, line: 144, baseType: !94, size: 16)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !11, line: 15, baseType: !95)
!95 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "pad02", scope: !91, file: !49, line: 145, baseType: !97, size: 16, offset: 16)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 16, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 2)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "rules", scope: !91, file: !49, line: 146, baseType: !101, size: 32, offset: 32)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 32)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThRule", file: !49, line: 137, baseType: !103)
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThRule", file: !49, line: 128, size: 224, elements: !104)
!104 = !{!105, !106, !107, !111, !112, !113, !114, !115}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !103, file: !49, line: 129, baseType: !94, size: 16)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "pad02", scope: !103, file: !49, line: 130, baseType: !97, size: 16, offset: 16)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "cond", scope: !103, file: !49, line: 131, baseType: !108, size: 64, offset: 32)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 64, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 8)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !103, file: !49, line: 132, baseType: !108, size: 64, offset: 96)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !103, file: !49, line: 133, baseType: !28, size: 8, offset: 160)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "pad15", scope: !103, file: !49, line: 134, baseType: !27, size: 24, offset: 168)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !103, file: !49, line: 135, baseType: !28, size: 8, offset: 192)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "pad19", scope: !103, file: !49, line: 136, baseType: !27, size: 24, offset: 200)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !55, file: !49, line: 192, baseType: !117, size: 1024, offset: 1600)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 1024, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 32)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "distance", scope: !50, file: !49, line: 205, baseType: !13, size: 32, offset: 32)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "radiusSum", scope: !50, file: !49, line: 206, baseType: !13, size: 32, offset: 64)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "sight", scope: !50, file: !49, line: 207, baseType: !10, size: 32, offset: 96)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !50, file: !49, line: 208, baseType: !124, size: 167936, offset: 128)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !125, size: 167936, elements: !239)
!125 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThWork", file: !49, line: 119, baseType: !126)
!126 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThWork", file: !49, line: 104, size: 10496, elements: !127)
!127 = !{!128, !129, !130, !131, !132, !133, !134, !135, !137, !138, !169, !181, !185, !200}
!128 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !126, file: !49, line: 105, baseType: !10, size: 32)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !126, file: !49, line: 106, baseType: !10, size: 32, offset: 32)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !126, file: !49, line: 107, baseType: !10, size: 32, offset: 64)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "kit", scope: !126, file: !49, line: 108, baseType: !10, size: 32, offset: 96)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "costMin", scope: !126, file: !49, line: 109, baseType: !10, size: 32, offset: 128)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "costMax", scope: !126, file: !49, line: 110, baseType: !10, size: 32, offset: 160)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !126, file: !49, line: 111, baseType: !68, size: 32, offset: 192)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !126, file: !49, line: 112, baseType: !136, size: 64, offset: 224)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !98)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "own", scope: !126, file: !49, line: 113, baseType: !10, size: 32, offset: 288)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !126, file: !49, line: 114, baseType: !139, size: 1216, offset: 320)
!139 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThSeq", file: !49, line: 51, baseType: !140)
!140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThSeq", file: !49, line: 30, size: 1216, elements: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !154, !155, !156, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168}
!142 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !140, file: !49, line: 31, baseType: !10, size: 32)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !140, file: !49, line: 32, baseType: !10, size: 32, offset: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !140, file: !49, line: 33, baseType: !10, size: 32, offset: 64)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "stepCount", scope: !140, file: !49, line: 34, baseType: !10, size: 32, offset: 96)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !140, file: !49, line: 35, baseType: !10, size: 32, offset: 128)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !140, file: !49, line: 36, baseType: !148, size: 512, offset: 160)
!148 = !DICompositeType(tag: DW_TAG_array_type, baseType: !149, size: 512, elements: !109)
!149 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThSeqEntry", file: !49, line: 27, baseType: !150)
!150 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThSeqEntry", file: !49, line: 24, size: 64, elements: !151)
!151 = !{!152, !153}
!152 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !150, file: !49, line: 25, baseType: !21, size: 32)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !150, file: !49, line: 26, baseType: !24, size: 8, offset: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !140, file: !49, line: 37, baseType: !10, size: 32, offset: 672)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !140, file: !49, line: 38, baseType: !10, size: 32, offset: 704)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !140, file: !49, line: 39, baseType: !157, size: 96, offset: 736)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 96, elements: !30)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "ruleSet", scope: !140, file: !49, line: 40, baseType: !10, size: 32, offset: 832)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "firedSet", scope: !140, file: !49, line: 41, baseType: !10, size: 32, offset: 864)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !140, file: !49, line: 42, baseType: !10, size: 32, offset: 896)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "dirX", scope: !140, file: !49, line: 43, baseType: !13, size: 32, offset: 928)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "dirZ", scope: !140, file: !49, line: 44, baseType: !13, size: 32, offset: 960)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unk7C", scope: !140, file: !49, line: 45, baseType: !10, size: 32, offset: 992)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "firedRule", scope: !140, file: !49, line: 46, baseType: !10, size: 32, offset: 1024)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !140, file: !49, line: 47, baseType: !10, size: 32, offset: 1056)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "threshold", scope: !140, file: !49, line: 48, baseType: !10, size: 32, offset: 1088)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "firedGroup", scope: !140, file: !49, line: 49, baseType: !10, size: 32, offset: 1120)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !140, file: !49, line: 50, baseType: !136, size: 64, offset: 1152)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "range", scope: !126, file: !49, line: 115, baseType: !170, size: 3392, offset: 1536)
!170 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThRange", file: !49, line: 57, baseType: !171)
!171 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThRange", file: !49, line: 54, size: 3392, elements: !172)
!172 = !{!173, !177}
!173 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !171, file: !49, line: 55, baseType: !174, size: 160)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 160, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 5)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !171, file: !49, line: 56, baseType: !178, size: 3232, offset: 160)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 3232, elements: !179)
!179 = !{!180}
!180 = !DISubrange(count: 404)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !126, file: !49, line: 116, baseType: !182, size: 704, offset: 4928)
!182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 704, elements: !183)
!183 = !{!184}
!184 = !DISubrange(count: 88)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !126, file: !49, line: 117, baseType: !186, size: 320, offset: 5632)
!186 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThStatus", file: !49, line: 70, baseType: !187)
!187 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThStatus", file: !49, line: 60, size: 320, elements: !188)
!188 = !{!189, !192, !193, !194, !195, !196, !197, !198, !199}
!189 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !187, file: !49, line: 61, baseType: !190, size: 64)
!190 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !11, line: 20, baseType: !191)
!191 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !187, file: !49, line: 62, baseType: !10, size: 32, offset: 64)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "oppClass", scope: !187, file: !49, line: 63, baseType: !10, size: 32, offset: 96)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "oppAction", scope: !187, file: !49, line: 64, baseType: !10, size: 32, offset: 128)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !187, file: !49, line: 65, baseType: !10, size: 32, offset: 160)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "timer18", scope: !187, file: !49, line: 66, baseType: !10, size: 32, offset: 192)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "timer1C", scope: !187, file: !49, line: 67, baseType: !10, size: 32, offset: 224)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "timer20", scope: !187, file: !49, line: 68, baseType: !10, size: 32, offset: 256)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !187, file: !49, line: 69, baseType: !10, size: 32, offset: 288)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "plan", scope: !126, file: !49, line: 118, baseType: !201, size: 4544, offset: 5952)
!201 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThPlan", file: !49, line: 101, baseType: !202)
!202 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThPlan", file: !49, line: 79, size: 4544, elements: !203)
!203 = !{!204, !205, !206, !207, !208, !209, !216, !217, !221, !222, !226, !227, !228, !229, !230, !231, !232, !234, !238}
!204 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !202, file: !49, line: 80, baseType: !10, size: 32)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !202, file: !49, line: 81, baseType: !10, size: 32, offset: 32)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !202, file: !49, line: 82, baseType: !10, size: 32, offset: 64)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "cond", scope: !202, file: !49, line: 83, baseType: !10, size: 32, offset: 96)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "condNo", scope: !202, file: !49, line: 84, baseType: !10, size: 32, offset: 128)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "rolls", scope: !202, file: !49, line: 85, baseType: !210, size: 512, offset: 160)
!210 = !DICompositeType(tag: DW_TAG_array_type, baseType: !211, size: 512, elements: !109)
!211 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThRoll", file: !49, line: 76, baseType: !212)
!212 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThRoll", file: !49, line: 73, size: 64, elements: !213)
!213 = !{!214, !215}
!214 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !212, file: !49, line: 74, baseType: !10, size: 32)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "acc", scope: !212, file: !49, line: 75, baseType: !10, size: 32, offset: 32)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "sub", scope: !202, file: !49, line: 86, baseType: !10, size: 32, offset: 672)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !202, file: !49, line: 87, baseType: !218, size: 112, offset: 704)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 112, elements: !219)
!219 = !{!220}
!220 = !DISubrange(count: 14)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "pad66", scope: !202, file: !49, line: 88, baseType: !27, size: 24, offset: 816)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !202, file: !49, line: 89, baseType: !223, size: 448, offset: 840)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 448, elements: !224)
!224 = !{!225, !220}
!225 = !DISubrange(count: 4)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "padA1", scope: !202, file: !49, line: 92, baseType: !27, size: 24, offset: 1288)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "cooldown", scope: !202, file: !49, line: 93, baseType: !10, size: 32, offset: 1312)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "ruleNo", scope: !202, file: !49, line: 94, baseType: !28, size: 8, offset: 1344)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "unkA9", scope: !202, file: !49, line: 95, baseType: !28, size: 8, offset: 1352)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "unkAA", scope: !202, file: !49, line: 96, baseType: !28, size: 8, offset: 1360)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "range", scope: !202, file: !49, line: 97, baseType: !28, size: 8, offset: 1368)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "clsCount", scope: !202, file: !49, line: 98, baseType: !233, size: 448, offset: 1376)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 448, elements: !219)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "nextCount", scope: !202, file: !49, line: 99, baseType: !235, size: 2688, offset: 1824)
!235 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 2688, elements: !236)
!236 = !{!220, !237}
!237 = !DISubrange(count: 6)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "unk234", scope: !202, file: !49, line: 100, baseType: !10, size: 32, offset: 4512)
!239 = !{!240}
!240 = !DISubrange(count: 16)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !50, file: !49, line: 209, baseType: !10, size: 32, offset: 168064)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "own", scope: !50, file: !49, line: 210, baseType: !10, size: 32, offset: 168096)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "unkA58", scope: !50, file: !49, line: 211, baseType: !136, size: 64, offset: 168128)
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 32)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiWork", file: !17, line: 162, baseType: !246)
!246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiWork", file: !17, line: 148, size: 10496, elements: !247)
!247 = !{!248, !249, !250, !251, !252, !253, !254, !255, !256, !279, !327, !340, !353}
!248 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !246, file: !17, line: 149, baseType: !10, size: 32)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !246, file: !17, line: 150, baseType: !10, size: 32, offset: 32)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !246, file: !17, line: 151, baseType: !10, size: 32, offset: 64)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !246, file: !17, line: 152, baseType: !10, size: 32, offset: 96)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !246, file: !17, line: 153, baseType: !136, size: 64, offset: 128)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !246, file: !17, line: 154, baseType: !32, size: 32, offset: 192)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !246, file: !17, line: 155, baseType: !136, size: 64, offset: 224)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !246, file: !17, line: 156, baseType: !10, size: 32, offset: 288)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !246, file: !17, line: 157, baseType: !257, size: 1216, offset: 320)
!257 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeq", file: !17, line: 63, baseType: !258)
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeq", file: !17, line: 41, size: 1216, elements: !259)
!259 = !{!260, !261, !262, !263, !264, !265, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !258, file: !17, line: 42, baseType: !10, size: 32)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !258, file: !17, line: 44, baseType: !10, size: 32, offset: 32)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !258, file: !17, line: 46, baseType: !10, size: 32, offset: 64)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "stepCount", scope: !258, file: !17, line: 47, baseType: !10, size: 32, offset: 96)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !258, file: !17, line: 48, baseType: !10, size: 32, offset: 128)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !258, file: !17, line: 50, baseType: !266, size: 512, offset: 160)
!266 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 512, elements: !109)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !258, file: !17, line: 51, baseType: !10, size: 32, offset: 672)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !258, file: !17, line: 52, baseType: !10, size: 32, offset: 704)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !258, file: !17, line: 53, baseType: !157, size: 96, offset: 736)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "ruleSet", scope: !258, file: !17, line: 54, baseType: !10, size: 32, offset: 832)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !258, file: !17, line: 55, baseType: !136, size: 64, offset: 864)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "dirX", scope: !258, file: !17, line: 56, baseType: !13, size: 32, offset: 928)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "dirZ", scope: !258, file: !17, line: 57, baseType: !13, size: 32, offset: 960)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "unk7C", scope: !258, file: !17, line: 58, baseType: !10, size: 32, offset: 992)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !258, file: !17, line: 59, baseType: !10, size: 32, offset: 1024)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !258, file: !17, line: 60, baseType: !10, size: 32, offset: 1056)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "threshold", scope: !258, file: !17, line: 61, baseType: !10, size: 32, offset: 1088)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !258, file: !17, line: 62, baseType: !157, size: 96, offset: 1120)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !246, file: !17, line: 158, baseType: !280, size: 3392, offset: 1536)
!280 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMoveWork", file: !17, line: 95, baseType: !281)
!281 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMoveWork", file: !17, line: 77, size: 3392, elements: !282)
!282 = !{!283, !284, !288, !302, !303, !304, !305, !306, !314, !315, !316, !317, !318, !322, !323}
!283 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !281, file: !17, line: 78, baseType: !174, size: 160)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "unk014", scope: !281, file: !17, line: 81, baseType: !285, size: 96, offset: 160)
!285 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 96, elements: !286)
!286 = !{!287}
!287 = !DISubrange(count: 12)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "path", scope: !281, file: !17, line: 82, baseType: !289, size: 2080, offset: 256)
!289 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMovePath", file: !17, line: 74, baseType: !290)
!290 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMovePath", file: !17, line: 71, size: 2080, elements: !291)
!291 = !{!292, !301}
!292 = !DIDerivedType(tag: DW_TAG_member, name: "pts", scope: !290, file: !17, line: 72, baseType: !293, size: 2048)
!293 = !DICompositeType(tag: DW_TAG_array_type, baseType: !294, size: 2048, elements: !239)
!294 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMovePoint", file: !17, line: 30, baseType: !295)
!295 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMovePoint", file: !17, line: 25, size: 128, elements: !296)
!296 = !{!297, !298, !299, !300}
!297 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !295, file: !17, line: 26, baseType: !13, size: 32)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !295, file: !17, line: 27, baseType: !13, size: 32, offset: 32)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !295, file: !17, line: 28, baseType: !13, size: 32, offset: 64)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !295, file: !17, line: 29, baseType: !13, size: 32, offset: 96)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !290, file: !17, line: 73, baseType: !10, size: 32, offset: 2048)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "unk124", scope: !281, file: !17, line: 83, baseType: !285, size: 96, offset: 2336)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "pathTimer", scope: !281, file: !17, line: 84, baseType: !10, size: 32, offset: 2432)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !281, file: !17, line: 85, baseType: !10, size: 32, offset: 2464)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "unk138", scope: !281, file: !17, line: 86, baseType: !108, size: 64, offset: 2496)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !281, file: !17, line: 87, baseType: !307, size: 128, align: 64, offset: 2560)
!307 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiVec", file: !17, line: 21, baseType: !308)
!308 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiVec", file: !17, line: 16, size: 128, align: 64, elements: !309)
!309 = !{!310, !311, !312, !313}
!310 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !308, file: !17, line: 17, baseType: !13, size: 32)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !308, file: !17, line: 18, baseType: !13, size: 32, offset: 32)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !308, file: !17, line: 19, baseType: !13, size: 32, offset: 64)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !308, file: !17, line: 20, baseType: !13, size: 32, offset: 96)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "remain", scope: !281, file: !17, line: 88, baseType: !13, size: 32, offset: 2688)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !281, file: !17, line: 89, baseType: !10, size: 32, offset: 2720)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !281, file: !17, line: 90, baseType: !10, size: 32, offset: 2752)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !281, file: !17, line: 91, baseType: !10, size: 32, offset: 2784)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "unk160", scope: !281, file: !17, line: 92, baseType: !319, size: 160, offset: 2816)
!319 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 160, elements: !320)
!320 = !{!321}
!321 = !DISubrange(count: 20)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "stuckTimer", scope: !281, file: !17, line: 93, baseType: !10, size: 32, offset: 2976)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "unk178", scope: !281, file: !17, line: 94, baseType: !324, size: 384, offset: 3008)
!324 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 384, elements: !325)
!325 = !{!326}
!326 = !DISubrange(count: 48)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !246, file: !17, line: 159, baseType: !328, size: 704, offset: 4928)
!328 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiOutput", file: !17, line: 109, baseType: !329)
!329 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiOutput", file: !17, line: 99, size: 704, elements: !330)
!330 = !{!331, !332, !333, !334, !335, !336, !337, !338, !339}
!331 = !DIDerivedType(tag: DW_TAG_member, name: "buttons", scope: !329, file: !17, line: 100, baseType: !21, size: 32)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "stickX", scope: !329, file: !17, line: 101, baseType: !13, size: 32, offset: 32)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "stickY", scope: !329, file: !17, line: 102, baseType: !13, size: 32, offset: 64)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "toggle", scope: !329, file: !17, line: 103, baseType: !233, size: 448, offset: 96)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "toggle44", scope: !329, file: !17, line: 104, baseType: !10, size: 32, offset: 544)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !329, file: !17, line: 105, baseType: !10, size: 32, offset: 576)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !329, file: !17, line: 106, baseType: !10, size: 32, offset: 608)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !329, file: !17, line: 107, baseType: !10, size: 32, offset: 640)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !329, file: !17, line: 108, baseType: !10, size: 32, offset: 672)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !246, file: !17, line: 160, baseType: !341, size: 320, offset: 5632)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiStatus", file: !17, line: 122, baseType: !342)
!342 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiStatus", file: !17, line: 112, size: 320, elements: !343)
!343 = !{!344, !345, !346, !347, !348, !349, !350, !351, !352}
!344 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !342, file: !17, line: 113, baseType: !190, size: 64)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !342, file: !17, line: 114, baseType: !10, size: 32, offset: 64)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "oppClass", scope: !342, file: !17, line: 115, baseType: !10, size: 32, offset: 96)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "oppAction", scope: !342, file: !17, line: 116, baseType: !10, size: 32, offset: 128)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !342, file: !17, line: 117, baseType: !10, size: 32, offset: 160)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "timer18", scope: !342, file: !17, line: 118, baseType: !10, size: 32, offset: 192)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "timer1C", scope: !342, file: !17, line: 119, baseType: !10, size: 32, offset: 224)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "timer20", scope: !342, file: !17, line: 120, baseType: !10, size: 32, offset: 256)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !342, file: !17, line: 121, baseType: !10, size: 32, offset: 288)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "plan", scope: !246, file: !17, line: 161, baseType: !354, size: 4544, offset: 5952)
!354 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiPlan", file: !17, line: 145, baseType: !355)
!355 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiPlan", file: !17, line: 125, size: 4544, elements: !356)
!356 = !{!357, !358, !359, !360, !361, !362, !368, !369, !370, !374, !375, !376, !377, !378, !379, !383}
!357 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !355, file: !17, line: 126, baseType: !10, size: 32)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !355, file: !17, line: 127, baseType: !10, size: 32, offset: 32)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !355, file: !17, line: 128, baseType: !10, size: 32, offset: 64)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "cond", scope: !355, file: !17, line: 129, baseType: !10, size: 32, offset: 96)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "condNo", scope: !355, file: !17, line: 130, baseType: !10, size: 32, offset: 128)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "rolls", scope: !355, file: !17, line: 134, baseType: !363, size: 512, offset: 160)
!363 = !DICompositeType(tag: DW_TAG_array_type, baseType: !364, size: 512, elements: !109)
!364 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !355, file: !17, line: 131, size: 64, elements: !365)
!365 = !{!366, !367}
!366 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !364, file: !17, line: 132, baseType: !10, size: 32)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !364, file: !17, line: 133, baseType: !10, size: 32, offset: 32)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !355, file: !17, line: 135, baseType: !10, size: 32, offset: 672)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !355, file: !17, line: 136, baseType: !218, size: 112, offset: 704)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "unk66", scope: !355, file: !17, line: 137, baseType: !371, size: 496, offset: 816)
!371 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 496, elements: !372)
!372 = !{!373}
!373 = !DISubrange(count: 62)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "cooldown", scope: !355, file: !17, line: 138, baseType: !10, size: 32, offset: 1312)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "ruleNo", scope: !355, file: !17, line: 139, baseType: !28, size: 8, offset: 1344)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "unkA9", scope: !355, file: !17, line: 140, baseType: !28, size: 8, offset: 1352)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "unkAA", scope: !355, file: !17, line: 141, baseType: !28, size: 8, offset: 1360)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "unkAB", scope: !355, file: !17, line: 142, baseType: !28, size: 8, offset: 1368)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "scratch", scope: !355, file: !17, line: 143, baseType: !380, size: 3136, offset: 1376)
!380 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 3136, elements: !381)
!381 = !{!382}
!382 = !DISubrange(count: 392)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "unk234", scope: !355, file: !17, line: 144, baseType: !384, size: 32, offset: 4512)
!384 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 32, elements: !385)
!385 = !{!225}
!386 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !387, size: 32)
!387 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThChrSkills", file: !49, line: 236, baseType: !388)
!388 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThChrSkills", file: !49, line: 225, size: 3392, elements: !389)
!389 = !{!390, !392, !393, !395, !396, !400, !401, !405, !406, !410}
!390 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !388, file: !49, line: 226, baseType: !391, size: 96)
!391 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 96, elements: !30)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !388, file: !49, line: 227, baseType: !391, size: 96, offset: 96)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !388, file: !49, line: 228, baseType: !394, size: 48, offset: 192)
!394 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 48, elements: !30)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "power", scope: !388, file: !49, line: 229, baseType: !394, size: 48, offset: 240)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !388, file: !49, line: 230, baseType: !397, size: 888, offset: 288)
!397 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 888, elements: !398)
!398 = !{!399}
!399 = !DISubrange(count: 111)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !388, file: !49, line: 231, baseType: !40, size: 24, offset: 1176)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "unk96", scope: !388, file: !49, line: 232, baseType: !402, size: 1656, offset: 1200)
!402 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 1656, elements: !403)
!403 = !{!404}
!404 = !DISubrange(count: 207)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !388, file: !49, line: 233, baseType: !40, size: 24, offset: 2856)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !388, file: !49, line: 234, baseType: !407, size: 416, offset: 2880)
!407 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 416, elements: !408)
!408 = !{!409}
!409 = !DISubrange(count: 52)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "cost", scope: !388, file: !49, line: 235, baseType: !157, size: 96, offset: 3296)
!411 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !412, size: 32)
!412 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThChrMoves", file: !49, line: 222, baseType: !413)
!413 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThChrMoves", file: !49, line: 215, size: 1280, elements: !414)
!414 = !{!415, !417, !419, !421, !423, !424}
!415 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !413, file: !49, line: 216, baseType: !416, size: 128)
!416 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 128, elements: !239)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !413, file: !49, line: 217, baseType: !418, size: 32, offset: 128)
!418 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 32, elements: !98)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !413, file: !49, line: 218, baseType: !420, size: 1024, offset: 160)
!420 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 1024, elements: !77)
!421 = !DIDerivedType(tag: DW_TAG_member, name: "stock", scope: !413, file: !49, line: 219, baseType: !422, size: 16, offset: 1184)
!422 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 16, elements: !98)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "unk96", scope: !413, file: !49, line: 220, baseType: !108, size: 64, offset: 1200)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !413, file: !49, line: 221, baseType: !422, size: 16, offset: 1264)
!425 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !426, size: 32)
!426 = !DISubroutineType(types: !427)
!427 = !{!10, !10, !10}
!428 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !429, size: 32)
!429 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThProfile", file: !49, line: 185, baseType: !430)
!430 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThProfile", file: !49, line: 181, size: 11296, elements: !431)
!431 = !{!432, !433, !460}
!432 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !430, file: !49, line: 182, baseType: !10, size: 32)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "lo", scope: !430, file: !49, line: 183, baseType: !434, size: 5632, offset: 32)
!434 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThRates", file: !49, line: 179, baseType: !435)
!435 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThRates", file: !49, line: 169, size: 5632, elements: !436)
!436 = !{!437, !440, !441, !442, !446, !449, !452, !453, !456}
!437 = !DIDerivedType(tag: DW_TAG_member, name: "basic", scope: !435, file: !49, line: 170, baseType: !438, size: 896)
!438 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 896, elements: !439)
!439 = !{!220, !110}
!440 = !DIDerivedType(tag: DW_TAG_member, name: "tblA", scope: !435, file: !49, line: 171, baseType: !438, size: 896, offset: 896)
!441 = !DIDerivedType(tag: DW_TAG_member, name: "tblB", scope: !435, file: !49, line: 172, baseType: !438, size: 896, offset: 1792)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "act", scope: !435, file: !49, line: 173, baseType: !443, size: 288, offset: 2688)
!443 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 288, elements: !444)
!444 = !{!445}
!445 = !DISubrange(count: 36)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "tblC", scope: !435, file: !49, line: 174, baseType: !447, size: 448, offset: 2976)
!447 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 448, elements: !448)
!448 = !{!220, !225}
!449 = !DIDerivedType(tag: DW_TAG_member, name: "tblD", scope: !435, file: !49, line: 175, baseType: !450, size: 1280, offset: 3424)
!450 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 1280, elements: !451)
!451 = !{!321, !110}
!452 = !DIDerivedType(tag: DW_TAG_member, name: "tblE", scope: !435, file: !49, line: 176, baseType: !447, size: 448, offset: 4704)
!453 = !DIDerivedType(tag: DW_TAG_member, name: "tblF", scope: !435, file: !49, line: 177, baseType: !454, size: 256, offset: 5152)
!454 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 256, elements: !455)
!455 = !{!225, !110}
!456 = !DIDerivedType(tag: DW_TAG_member, name: "misc", scope: !435, file: !49, line: 178, baseType: !457, size: 224, offset: 5408)
!457 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 224, elements: !458)
!458 = !{!459}
!459 = !DISubrange(count: 28)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "hi", scope: !430, file: !49, line: 184, baseType: !434, size: 5632, offset: 5664)
!461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !462, size: 32)
!462 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThActBody", file: !49, line: 163, baseType: !463)
!463 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThActBody", file: !49, line: 160, size: 7176, elements: !464)
!464 = !{!465, !469}
!465 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !463, file: !49, line: 161, baseType: !466, size: 7168)
!466 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 7168, elements: !467)
!467 = !{!468}
!468 = !DISubrange(count: 896)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "actClass", scope: !463, file: !49, line: 162, baseType: !84, size: 8, offset: 7168)
!470 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !471, size: 32)
!471 = !DISubroutineType(types: !472)
!472 = !{!10, !473, !28}
!473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !125, size: 64)
!474 = !{!0}
!475 = !{i32 7, !"Dwarf Version", i32 4}
!476 = !{i32 2, !"Debug Info Version", i32 3}
!477 = !{i32 1, !"wchar_size", i32 2}
!478 = !{i32 8, !"PIC Level", i32 2}
!479 = !{i32 7, !"uwtable", i32 2}
!480 = !{i32 1, !"MaxTLSAlign", i32 65536}
!481 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!482 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!483 = distinct !DISubprogram(name: "BtlAi_NoteOpponent", scope: !2, file: !2, line: 43, type: !484, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !487, keyInstructions: true)
!484 = !DISubroutineType(types: !485)
!485 = !{null, !486, !10}
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 64)
!487 = !{!488, !489, !490, !502, !503, !505}
!488 = !DILocalVariable(name: "ai", arg: 1, scope: !483, file: !2, line: 43, type: !486)
!489 = !DILocalVariable(name: "react", arg: 2, scope: !483, file: !2, line: 43, type: !10)
!490 = !DILocalVariable(name: "act", scope: !483, file: !2, line: 44, type: !491)
!491 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !492, size: 32)
!492 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiActTable", file: !17, line: 169, baseType: !493)
!493 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiActTable", file: !17, line: 165, size: 7248, elements: !494)
!494 = !{!495, !499, !500}
!495 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !493, file: !17, line: 166, baseType: !496, size: 5184)
!496 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 5184, elements: !497)
!497 = !{!498}
!498 = !DISubrange(count: 648)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "seqFlags", scope: !493, file: !17, line: 167, baseType: !74, size: 2048, offset: 5184)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "actClass", scope: !493, file: !17, line: 168, baseType: !501, size: 8, offset: 7232)
!501 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 8, elements: !85)
!502 = !DILocalVariable(name: "action", scope: !483, file: !2, line: 45, type: !10)
!503 = !DILocalVariable(name: "st", scope: !483, file: !2, line: 46, type: !504)
!504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 32)
!505 = !DILocalVariable(name: "cls", scope: !483, file: !2, line: 47, type: !10)
!506 = !DILocation(line: 0, scope: !483)
!507 = !DILocation(line: 44, column: 42, scope: !483)
!508 = !DILocation(line: 44, column: 50, scope: !483)
!509 = !DILocation(line: 44, column: 56, scope: !483)
!510 = !DILocation(line: 44, column: 56, scope: !483, atomGroup: 1, atomRank: 2)
!511 = !DILocation(line: 45, column: 56, scope: !483)
!512 = !DILocation(line: 45, column: 40, scope: !483)
!513 = !DILocation(line: 45, column: 18, scope: !483, atomGroup: 2, atomRank: 2)
!514 = !DILocation(line: 46, column: 44, scope: !483, atomGroup: 3, atomRank: 3)
!515 = !DILocation(line: 46, column: 39, scope: !483, atomGroup: 3, atomRank: 2)
!516 = !DILocation(line: 47, column: 20, scope: !483)
!517 = !DILocation(line: 47, column: 15, scope: !483)
!518 = !DILocation(line: 47, column: 15, scope: !483, atomGroup: 4, atomRank: 3)
!519 = !DILocation(line: 47, column: 15, scope: !483, atomGroup: 4, atomRank: 2)
!520 = !DILocation(line: 49, column: 9, scope: !483)
!521 = !DILocation(line: 49, column: 19, scope: !483, atomGroup: 5, atomRank: 1)
!522 = !DILocation(line: 50, column: 9, scope: !483)
!523 = !DILocation(line: 50, column: 18, scope: !483, atomGroup: 6, atomRank: 1)
!524 = !DILocation(line: 51, column: 9, scope: !483)
!525 = !DILocation(line: 51, column: 15, scope: !483)
!526 = !DILocation(line: 51, column: 15, scope: !483, atomGroup: 7, atomRank: 2)
!527 = !DILocation(line: 51, column: 15, scope: !483, atomGroup: 7, atomRank: 1)
!528 = !DILocation(line: 52, column: 1, scope: !483, atomGroup: 8, atomRank: 1)
!529 = !DISubprogram(name: "BtlCharApi_GetUnk974", scope: !530, file: !530, line: 38, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!530 = !DIFile(filename: "include/battle/btl_ai_int.h", directory: "/src")
!531 = !DISubroutineType(types: !532)
!532 = !{!10, !10}
!533 = distinct !DISubprogram(name: "BtlAiCond_False", scope: !2, file: !2, line: 55, type: !534, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !536, keyInstructions: true)
!534 = !DISubroutineType(types: !535)
!535 = !{!10, !486, !28}
!536 = !{!537, !538}
!537 = !DILocalVariable(name: "ai", arg: 1, scope: !533, file: !2, line: 55, type: !486)
!538 = !DILocalVariable(name: "arg", arg: 2, scope: !533, file: !2, line: 55, type: !28)
!539 = !DILocation(line: 0, scope: !533)
!540 = !DILocation(line: 56, column: 5, scope: !533, atomGroup: 1, atomRank: 1)
!541 = distinct !DISubprogram(name: "BtlAiCond_True", scope: !2, file: !2, line: 60, type: !534, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !542, keyInstructions: true)
!542 = !{!543, !544}
!543 = !DILocalVariable(name: "ai", arg: 1, scope: !541, file: !2, line: 60, type: !486)
!544 = !DILocalVariable(name: "arg", arg: 2, scope: !541, file: !2, line: 60, type: !28)
!545 = !DILocation(line: 0, scope: !541)
!546 = !DILocation(line: 61, column: 5, scope: !541, atomGroup: 1, atomRank: 1)
!547 = distinct !DISubprogram(name: "BtlAiCond_Percent", scope: !2, file: !2, line: 65, type: !534, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !548, keyInstructions: true)
!548 = !{!549, !550, !551, !553}
!549 = !DILocalVariable(name: "ai", arg: 1, scope: !547, file: !2, line: 65, type: !486)
!550 = !DILocalVariable(name: "arg", arg: 2, scope: !547, file: !2, line: 65, type: !28)
!551 = !DILocalVariable(name: "seq", scope: !547, file: !2, line: 66, type: !552)
!552 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 32)
!553 = !DILocalVariable(name: "roll", scope: !547, file: !2, line: 67, type: !10)
!554 = !DILocation(line: 0, scope: !547)
!555 = !DILocation(line: 66, column: 42, scope: !547, atomGroup: 1, atomRank: 3)
!556 = !DILocation(line: 66, column: 37, scope: !547, atomGroup: 1, atomRank: 2)
!557 = !DILocation(line: 67, column: 16, scope: !547, atomGroup: 2, atomRank: 2)
!558 = !DILocation(line: 69, column: 10, scope: !547)
!559 = !DILocation(line: 69, column: 15, scope: !547, atomGroup: 3, atomRank: 1)
!560 = !DILocation(line: 70, column: 22, scope: !547, atomGroup: 4, atomRank: 2)
!561 = !DILocation(line: 70, column: 10, scope: !547)
!562 = !DILocation(line: 70, column: 20, scope: !547, atomGroup: 4, atomRank: 1)
!563 = !DILocation(line: 71, column: 17, scope: !547, atomGroup: 6, atomRank: 3)
!564 = !DILocation(line: 71, column: 17, scope: !547, atomGroup: 6, atomRank: 2)
!565 = !DILocation(line: 71, column: 5, scope: !547, atomGroup: 6, atomRank: 1)
!566 = !DISubprogram(name: "Rand_Range", scope: !567, file: !567, line: 17, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!567 = !DIFile(filename: "include/sys/rand.h", directory: "/src")
!568 = !DISubroutineType(types: !569)
!569 = !{!21, !21}
!570 = distinct !DISubprogram(name: "BtlAiCond_Idle", scope: !2, file: !2, line: 75, type: !534, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !571, keyInstructions: true)
!571 = !{!572, !573}
!572 = !DILocalVariable(name: "ai", arg: 1, scope: !570, file: !2, line: 75, type: !486)
!573 = !DILocalVariable(name: "arg", arg: 2, scope: !570, file: !2, line: 75, type: !28)
!574 = !DILocation(line: 0, scope: !570)
!575 = !DILocation(line: 76, column: 20, scope: !570)
!576 = !DILocation(line: 76, column: 26, scope: !570, atomGroup: 1, atomRank: 3)
!577 = !DILocation(line: 76, column: 26, scope: !570, atomGroup: 1, atomRank: 2)
!578 = !DILocation(line: 76, column: 5, scope: !570, atomGroup: 1, atomRank: 1)
!579 = distinct !DISubprogram(name: "BtlAiCond_LevelAtLeast", scope: !2, file: !2, line: 80, type: !534, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !580, keyInstructions: true)
!580 = !{!581, !582}
!581 = !DILocalVariable(name: "ai", arg: 1, scope: !579, file: !2, line: 80, type: !486)
!582 = !DILocalVariable(name: "arg", arg: 2, scope: !579, file: !2, line: 80, type: !28)
!583 = !DILocation(line: 0, scope: !579)
!584 = !DILocation(line: 81, column: 13, scope: !585)
!585 = distinct !DILexicalBlock(scope: !579, file: !2, line: 81, column: 9)
!586 = !DILocation(line: 81, column: 21, scope: !585)
!587 = !DILocation(line: 81, column: 19, scope: !585, atomGroup: 1, atomRank: 2)
!588 = !DILocation(line: 85, column: 1, scope: !579, atomGroup: 4, atomRank: 1)
!589 = distinct !DISubprogram(name: "BtlAiCond_LevelBelow", scope: !2, file: !2, line: 88, type: !534, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !590, keyInstructions: true)
!590 = !{!591, !592}
!591 = !DILocalVariable(name: "ai", arg: 1, scope: !589, file: !2, line: 88, type: !486)
!592 = !DILocalVariable(name: "arg", arg: 2, scope: !589, file: !2, line: 88, type: !28)
!593 = !DILocation(line: 0, scope: !589)
!594 = !DILocation(line: 89, column: 16, scope: !589)
!595 = !DILocation(line: 89, column: 24, scope: !589)
!596 = !DILocation(line: 89, column: 22, scope: !589, atomGroup: 1, atomRank: 3)
!597 = !DILocation(line: 89, column: 22, scope: !589, atomGroup: 1, atomRank: 2)
!598 = !DILocation(line: 89, column: 5, scope: !589, atomGroup: 1, atomRank: 1)
!599 = distinct !DISubprogram(name: "BtlAiCond_Status4", scope: !2, file: !2, line: 93, type: !534, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !600, keyInstructions: true)
!600 = !{!601, !602}
!601 = !DILocalVariable(name: "ai", arg: 1, scope: !599, file: !2, line: 93, type: !486)
!602 = !DILocalVariable(name: "arg", arg: 2, scope: !599, file: !2, line: 93, type: !28)
!603 = !DILocation(line: 0, scope: !599)
!604 = !DILocation(line: 94, column: 23, scope: !599)
!605 = !DILocation(line: 94, column: 30, scope: !599)
!606 = !DILocation(line: 94, column: 13, scope: !599)
!607 = !DILocation(line: 94, column: 42, scope: !599)
!608 = !DILocation(line: 94, column: 50, scope: !599)
!609 = !DILocation(line: 94, column: 47, scope: !599, atomGroup: 1, atomRank: 3)
!610 = !DILocation(line: 94, column: 47, scope: !599, atomGroup: 1, atomRank: 2)
!611 = !DILocation(line: 94, column: 5, scope: !599, atomGroup: 1, atomRank: 1)
!612 = distinct !DISubprogram(name: "BtlAiCond_GaugeAPercent", scope: !2, file: !2, line: 98, type: !534, scopeLine: 98, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !613, keyInstructions: true)
!613 = !{!614, !615}
!614 = !DILocalVariable(name: "ai", arg: 1, scope: !612, file: !2, line: 98, type: !486)
!615 = !DILocalVariable(name: "arg", arg: 2, scope: !612, file: !2, line: 98, type: !28)
!616 = !DILocation(line: 0, scope: !612)
!617 = !DILocation(line: 99, column: 32, scope: !618)
!618 = distinct !DILexicalBlock(scope: !612, file: !2, line: 99, column: 9)
!619 = !DILocation(line: 99, column: 14, scope: !618)
!620 = !DILocation(line: 99, column: 9, scope: !618)
!621 = !DILocation(line: 99, column: 39, scope: !618)
!622 = !DILocation(line: 99, column: 54, scope: !618)
!623 = !DILocation(line: 99, column: 73, scope: !618)
!624 = !DILocation(line: 99, column: 70, scope: !618, atomGroup: 1, atomRank: 2)
!625 = !DILocation(line: 103, column: 1, scope: !612, atomGroup: 4, atomRank: 1)
!626 = !DISubprogram(name: "BtlSide_GetKi", scope: !530, file: !530, line: 70, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!627 = distinct !DISubprogram(name: "BtlAiCond_GaugeBStock", scope: !2, file: !2, line: 106, type: !534, scopeLine: 106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !628, keyInstructions: true)
!628 = !{!629, !630}
!629 = !DILocalVariable(name: "ai", arg: 1, scope: !627, file: !2, line: 106, type: !486)
!630 = !DILocalVariable(name: "arg", arg: 2, scope: !627, file: !2, line: 106, type: !28)
!631 = !DILocation(line: 0, scope: !627)
!632 = !DILocation(line: 107, column: 30, scope: !633)
!633 = distinct !DILexicalBlock(scope: !627, file: !2, line: 107, column: 9)
!634 = !DILocation(line: 107, column: 9, scope: !633)
!635 = !DILocation(line: 107, column: 37, scope: !633)
!636 = !DILocation(line: 107, column: 48, scope: !633)
!637 = !DILocation(line: 107, column: 46, scope: !633, atomGroup: 1, atomRank: 2)
!638 = !DILocation(line: 111, column: 1, scope: !627, atomGroup: 4, atomRank: 1)
!639 = !DISubprogram(name: "BtlSide_GetBlast", scope: !530, file: !530, line: 71, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!640 = distinct !DISubprogram(name: "BtlAiCond_Flag6", scope: !2, file: !2, line: 121, type: !534, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !641, keyInstructions: true)
!641 = !{!642, !643}
!642 = !DILocalVariable(name: "ai", arg: 1, scope: !640, file: !2, line: 121, type: !486)
!643 = !DILocalVariable(name: "arg", arg: 2, scope: !640, file: !2, line: 121, type: !28)
!644 = !DILocation(line: 0, scope: !640)
!645 = !DILocalVariable(name: "ai", arg: 1, scope: !646, file: !2, line: 116, type: !486)
!646 = distinct !DISubprogram(name: "BtlAiCond_TestFlag6", scope: !2, file: !2, line: 116, type: !534, scopeLine: 116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !647, keyInstructions: true)
!647 = !{!645, !648}
!648 = !DILocalVariable(name: "arg", arg: 2, scope: !646, file: !2, line: 116, type: !28)
!649 = !DILocation(line: 0, scope: !646, inlinedAt: !650)
!650 = distinct !DILocation(line: 122, column: 12, scope: !640)
!651 = !DILocation(line: 117, column: 36, scope: !646, inlinedAt: !650)
!652 = !DILocation(line: 117, column: 12, scope: !646, inlinedAt: !650)
!653 = !DILocation(line: 117, column: 46, scope: !646, inlinedAt: !650)
!654 = !DILocation(line: 117, column: 43, scope: !646, inlinedAt: !650, atomGroup: 1, atomRank: 3)
!655 = !DILocation(line: 117, column: 43, scope: !646, inlinedAt: !650, atomGroup: 1, atomRank: 2)
!656 = !DILocation(line: 122, column: 5, scope: !640, atomGroup: 1, atomRank: 1)
!657 = distinct !DISubprogram(name: "BtlAiCond_Status6", scope: !2, file: !2, line: 126, type: !534, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !658, keyInstructions: true)
!658 = !{!659, !660}
!659 = !DILocalVariable(name: "ai", arg: 1, scope: !657, file: !2, line: 126, type: !486)
!660 = !DILocalVariable(name: "arg", arg: 2, scope: !657, file: !2, line: 126, type: !28)
!661 = !DILocation(line: 0, scope: !657)
!662 = !DILocation(line: 127, column: 23, scope: !657)
!663 = !DILocation(line: 127, column: 30, scope: !657)
!664 = !DILocation(line: 127, column: 13, scope: !657)
!665 = !DILocation(line: 127, column: 42, scope: !657)
!666 = !DILocation(line: 127, column: 50, scope: !657)
!667 = !DILocation(line: 127, column: 47, scope: !657, atomGroup: 1, atomRank: 3)
!668 = !DILocation(line: 127, column: 47, scope: !657, atomGroup: 1, atomRank: 2)
!669 = !DILocation(line: 127, column: 5, scope: !657, atomGroup: 1, atomRank: 1)
!670 = distinct !DISubprogram(name: "BtlAiCond_Unk11", scope: !2, file: !2, line: 131, type: !534, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !671, keyInstructions: true)
!671 = !{!672, !673, !674}
!672 = !DILocalVariable(name: "ai", arg: 1, scope: !670, file: !2, line: 131, type: !486)
!673 = !DILocalVariable(name: "arg", arg: 2, scope: !670, file: !2, line: 131, type: !28)
!674 = !DILocalVariable(name: "r", scope: !670, file: !2, line: 132, type: !10)
!675 = !DILocation(line: 0, scope: !670)
!676 = !DILocation(line: 134, column: 9, scope: !677)
!677 = distinct !DILexicalBlock(scope: !670, file: !2, line: 134, column: 9)
!678 = !DILocation(line: 134, column: 32, scope: !677, atomGroup: 1, atomRank: 2)
!679 = !DILocation(line: 134, column: 32, scope: !677, atomGroup: 1, atomRank: 1)
!680 = !DILocation(line: 137, column: 42, scope: !681)
!681 = distinct !DILexicalBlock(scope: !677, file: !2, line: 136, column: 12)
!682 = !DILocation(line: 137, column: 13, scope: !681)
!683 = !DILocation(line: 137, column: 52, scope: !681, atomGroup: 3, atomRank: 3)
!684 = !DILocation(line: 137, column: 52, scope: !681, atomGroup: 3, atomRank: 2)
!685 = !DILocation(line: 0, scope: !677)
!686 = !DILocation(line: 139, column: 17, scope: !670)
!687 = !DILocation(line: 139, column: 14, scope: !670, atomGroup: 5, atomRank: 3)
!688 = !DILocation(line: 139, column: 14, scope: !670, atomGroup: 5, atomRank: 2)
!689 = !DILocation(line: 139, column: 5, scope: !670, atomGroup: 5, atomRank: 1)
!690 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !530, file: !530, line: 36, type: !691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!691 = !DISubroutineType(types: !692)
!692 = !{!10}
!693 = !DISubprogram(name: "BtlCharApi_TestPoseBit80", scope: !530, file: !530, line: 67, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = distinct !DISubprogram(name: "BtlAiCond_Unk12", scope: !2, file: !2, line: 143, type: !534, scopeLine: 143, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !695, keyInstructions: true)
!695 = !{!696, !697}
!696 = !DILocalVariable(name: "ai", arg: 1, scope: !694, file: !2, line: 143, type: !486)
!697 = !DILocalVariable(name: "arg", arg: 2, scope: !694, file: !2, line: 143, type: !28)
!698 = !DILocation(line: 0, scope: !694)
!699 = !DILocation(line: 144, column: 45, scope: !694)
!700 = !DILocation(line: 144, column: 12, scope: !694)
!701 = !DILocation(line: 144, column: 55, scope: !694)
!702 = !DILocation(line: 144, column: 52, scope: !694, atomGroup: 1, atomRank: 3)
!703 = !DILocation(line: 144, column: 52, scope: !694, atomGroup: 1, atomRank: 2)
!704 = !DILocation(line: 144, column: 5, scope: !694, atomGroup: 1, atomRank: 1)
!705 = !DISubprogram(name: "BtlCharApi_TestOppSkillFlags", scope: !530, file: !530, line: 59, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = distinct !DISubprogram(name: "BtlAiCond_Plan8Is2", scope: !2, file: !2, line: 148, type: !534, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !707, keyInstructions: true)
!707 = !{!708, !709}
!708 = !DILocalVariable(name: "ai", arg: 1, scope: !706, file: !2, line: 148, type: !486)
!709 = !DILocalVariable(name: "arg", arg: 2, scope: !706, file: !2, line: 148, type: !28)
!710 = !DILocation(line: 0, scope: !706)
!711 = !DILocation(line: 149, column: 22, scope: !706)
!712 = !DILocation(line: 149, column: 27, scope: !706)
!713 = !DILocation(line: 149, column: 33, scope: !706, atomGroup: 1, atomRank: 3)
!714 = !DILocation(line: 149, column: 33, scope: !706, atomGroup: 1, atomRank: 2)
!715 = !DILocation(line: 149, column: 5, scope: !706, atomGroup: 1, atomRank: 1)
!716 = distinct !DISubprogram(name: "BtlAiCond_WorkBit0", scope: !2, file: !2, line: 153, type: !534, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !717, keyInstructions: true)
!717 = !{!718, !719}
!718 = !DILocalVariable(name: "ai", arg: 1, scope: !716, file: !2, line: 153, type: !486)
!719 = !DILocalVariable(name: "arg", arg: 2, scope: !716, file: !2, line: 153, type: !28)
!720 = !DILocation(line: 0, scope: !716)
!721 = !DILocation(line: 154, column: 17, scope: !716)
!722 = !DILocation(line: 154, column: 22, scope: !716)
!723 = !DILocation(line: 154, column: 30, scope: !716)
!724 = !DILocation(line: 154, column: 27, scope: !716, atomGroup: 1, atomRank: 3)
!725 = !DILocation(line: 154, column: 27, scope: !716, atomGroup: 1, atomRank: 2)
!726 = !DILocation(line: 154, column: 5, scope: !716, atomGroup: 1, atomRank: 1)
!727 = distinct !DISubprogram(name: "BtlAiCond_WorkBit1", scope: !2, file: !2, line: 157, type: !534, scopeLine: 157, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !728, keyInstructions: true)
!728 = !{!729, !730}
!729 = !DILocalVariable(name: "ai", arg: 1, scope: !727, file: !2, line: 157, type: !486)
!730 = !DILocalVariable(name: "arg", arg: 2, scope: !727, file: !2, line: 157, type: !28)
!731 = !DILocation(line: 0, scope: !727)
!732 = !DILocation(line: 158, column: 18, scope: !727)
!733 = !DILocation(line: 158, column: 23, scope: !727)
!734 = !DILocation(line: 158, column: 29, scope: !727)
!735 = !DILocation(line: 158, column: 37, scope: !727)
!736 = !DILocation(line: 158, column: 34, scope: !727, atomGroup: 1, atomRank: 3)
!737 = !DILocation(line: 158, column: 34, scope: !727, atomGroup: 1, atomRank: 2)
!738 = !DILocation(line: 158, column: 5, scope: !727, atomGroup: 1, atomRank: 1)
!739 = distinct !DISubprogram(name: "BtlAiCond_WorkBit2", scope: !2, file: !2, line: 161, type: !534, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !740, keyInstructions: true)
!740 = !{!741, !742}
!741 = !DILocalVariable(name: "ai", arg: 1, scope: !739, file: !2, line: 161, type: !486)
!742 = !DILocalVariable(name: "arg", arg: 2, scope: !739, file: !2, line: 161, type: !28)
!743 = !DILocation(line: 0, scope: !739)
!744 = !DILocation(line: 162, column: 18, scope: !739)
!745 = !DILocation(line: 162, column: 23, scope: !739)
!746 = !DILocation(line: 162, column: 29, scope: !739)
!747 = !DILocation(line: 162, column: 37, scope: !739)
!748 = !DILocation(line: 162, column: 34, scope: !739, atomGroup: 1, atomRank: 3)
!749 = !DILocation(line: 162, column: 34, scope: !739, atomGroup: 1, atomRank: 2)
!750 = !DILocation(line: 162, column: 5, scope: !739, atomGroup: 1, atomRank: 1)
!751 = distinct !DISubprogram(name: "BtlAiCond_SetPlan54", scope: !2, file: !2, line: 166, type: !534, scopeLine: 166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !752, keyInstructions: true)
!752 = !{!753, !754}
!753 = !DILocalVariable(name: "ai", arg: 1, scope: !751, file: !2, line: 166, type: !486)
!754 = !DILocalVariable(name: "arg", arg: 2, scope: !751, file: !2, line: 166, type: !28)
!755 = !DILocation(line: 0, scope: !751)
!756 = !DILocation(line: 167, column: 22, scope: !751, atomGroup: 1, atomRank: 2)
!757 = !DILocation(line: 167, column: 14, scope: !751)
!758 = !DILocation(line: 167, column: 20, scope: !751, atomGroup: 1, atomRank: 1)
!759 = !DILocation(line: 168, column: 5, scope: !751, atomGroup: 2, atomRank: 1)
!760 = distinct !DISubprogram(name: "BtlAiCond_SeqFlag2", scope: !2, file: !2, line: 172, type: !534, scopeLine: 172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !761, keyInstructions: true)
!761 = !{!762, !763, !764, !787, !788}
!762 = !DILocalVariable(name: "ai", arg: 1, scope: !760, file: !2, line: 172, type: !486)
!763 = !DILocalVariable(name: "arg", arg: 2, scope: !760, file: !2, line: 172, type: !28)
!764 = !DILocalVariable(name: "mgr", scope: !760, file: !2, line: 173, type: !765)
!765 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !766, size: 32)
!766 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAi", file: !17, line: 196, baseType: !767)
!767 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAi", file: !17, line: 181, size: 168192, elements: !768)
!768 = !{!769, !779, !780, !781, !782, !784, !785, !786}
!769 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !767, file: !17, line: 182, baseType: !770, size: 32)
!770 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !771, size: 32)
!771 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiData", file: !17, line: 178, baseType: !772)
!772 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiData", file: !17, line: 172, size: 2624, elements: !773)
!773 = !{!774, !775, !776, !778}
!774 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !772, file: !17, line: 173, baseType: !58, size: 1312)
!775 = !DIDerivedType(tag: DW_TAG_member, name: "act", scope: !772, file: !17, line: 174, baseType: !491, size: 32, offset: 1312)
!776 = !DIDerivedType(tag: DW_TAG_member, name: "rules", scope: !772, file: !17, line: 175, baseType: !777, size: 256, offset: 1344)
!777 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 256, elements: !109)
!778 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !772, file: !17, line: 176, baseType: !117, size: 1024, offset: 1600)
!779 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !767, file: !17, line: 183, baseType: !13, size: 32, offset: 32)
!780 = !DIDerivedType(tag: DW_TAG_member, name: "radiusSum", scope: !767, file: !17, line: 184, baseType: !13, size: 32, offset: 64)
!781 = !DIDerivedType(tag: DW_TAG_member, name: "sight", scope: !767, file: !17, line: 185, baseType: !10, size: 32, offset: 96)
!782 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !767, file: !17, line: 192, baseType: !783, size: 167936, offset: 128)
!783 = !DICompositeType(tag: DW_TAG_array_type, baseType: !245, size: 167936, elements: !239)
!784 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !767, file: !17, line: 193, baseType: !10, size: 32, offset: 168064)
!785 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !767, file: !17, line: 194, baseType: !10, size: 32, offset: 168096)
!786 = !DIDerivedType(tag: DW_TAG_member, name: "unkA58", scope: !767, file: !17, line: 195, baseType: !136, size: 64, offset: 168128)
!787 = !DILocalVariable(name: "seq", scope: !760, file: !2, line: 174, type: !552)
!788 = !DILocalVariable(name: "act", scope: !760, file: !2, line: 175, type: !491)
!789 = !DILocation(line: 0, scope: !760)
!790 = !DILocation(line: 174, column: 42, scope: !760, atomGroup: 2, atomRank: 3)
!791 = !DILocation(line: 174, column: 37, scope: !760, atomGroup: 2, atomRank: 2)
!792 = !DILocation(line: 177, column: 14, scope: !793)
!793 = distinct !DILexicalBlock(scope: !760, file: !2, line: 177, column: 9)
!794 = !DILocation(line: 177, column: 20, scope: !793, atomGroup: 4, atomRank: 2)
!795 = !DILocation(line: 177, column: 20, scope: !793, atomGroup: 4, atomRank: 1)
!796 = !DILocation(line: 173, column: 34, scope: !760, atomGroup: 1, atomRank: 2)
!797 = !DILocation(line: 175, column: 47, scope: !760)
!798 = !DILocation(line: 175, column: 53, scope: !760)
!799 = !DILocation(line: 175, column: 53, scope: !760, atomGroup: 3, atomRank: 2)
!800 = !DILocation(line: 180, column: 19, scope: !760)
!801 = !DILocation(line: 180, column: 108, scope: !760)
!802 = !DILocation(line: 180, column: 29, scope: !760)
!803 = !DILocation(line: 180, column: 122, scope: !760)
!804 = !DILocation(line: 180, column: 14, scope: !760)
!805 = !DILocation(line: 180, column: 126, scope: !760)
!806 = !DILocation(line: 180, column: 132, scope: !760)
!807 = !DILocation(line: 180, column: 137, scope: !760, atomGroup: 6, atomRank: 3)
!808 = !DILocation(line: 180, column: 137, scope: !760, atomGroup: 6, atomRank: 2)
!809 = !DILocation(line: 180, column: 5, scope: !760, atomGroup: 6, atomRank: 1)
!810 = !DILocation(line: 181, column: 1, scope: !760, atomGroup: 7, atomRank: 1)
!811 = distinct !DISubprogram(name: "BtlAiCond_LevelBelowDummy", scope: !2, file: !2, line: 184, type: !534, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !812, keyInstructions: true)
!812 = !{!813, !814}
!813 = !DILocalVariable(name: "ai", arg: 1, scope: !811, file: !2, line: 184, type: !486)
!814 = !DILocalVariable(name: "arg", arg: 2, scope: !811, file: !2, line: 184, type: !28)
!815 = !DILocation(line: 0, scope: !811)
!816 = !DILocation(line: 185, column: 17, scope: !811)
!817 = !DILocation(line: 185, column: 23, scope: !811)
!818 = !DILocation(line: 185, column: 29, scope: !811, atomGroup: 1, atomRank: 3)
!819 = !DILocation(line: 185, column: 29, scope: !811, atomGroup: 1, atomRank: 2)
!820 = !DILocation(line: 185, column: 5, scope: !811, atomGroup: 1, atomRank: 1)
!821 = distinct !DISubprogram(name: "BtlAiCond_GuardRoll", scope: !2, file: !2, line: 189, type: !822, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !824, keyInstructions: true)
!822 = !DISubroutineType(types: !823)
!823 = !{!10, !486}
!824 = !{!825, !826, !827, !828}
!825 = !DILocalVariable(name: "ai", arg: 1, scope: !821, file: !2, line: 189, type: !486)
!826 = !DILocalVariable(name: "st", scope: !821, file: !2, line: 190, type: !504)
!827 = !DILocalVariable(name: "cls", scope: !821, file: !2, line: 191, type: !24)
!828 = !DILocalVariable(name: "roll", scope: !821, file: !2, line: 192, type: !10)
!829 = !DILocation(line: 0, scope: !821)
!830 = !DILocation(line: 190, column: 44, scope: !821, atomGroup: 1, atomRank: 3)
!831 = !DILocation(line: 190, column: 39, scope: !821, atomGroup: 1, atomRank: 2)
!832 = !DILocation(line: 191, column: 14, scope: !821)
!833 = !DILocation(line: 191, column: 22, scope: !821)
!834 = !DILocation(line: 191, column: 28, scope: !821)
!835 = !DILocation(line: 191, column: 33, scope: !821)
!836 = !DILocation(line: 191, column: 80, scope: !821)
!837 = !DILocation(line: 191, column: 64, scope: !821)
!838 = !DILocation(line: 191, column: 42, scope: !821)
!839 = !DILocation(line: 191, column: 14, scope: !821, atomGroup: 2, atomRank: 2)
!840 = !DILocation(line: 192, column: 16, scope: !821, atomGroup: 3, atomRank: 2)
!841 = !DILocation(line: 194, column: 17, scope: !842)
!842 = distinct !DILexicalBlock(scope: !821, file: !2, line: 194, column: 9)
!843 = !DILocation(line: 194, column: 26, scope: !842, atomGroup: 4, atomRank: 2)
!844 = !DILocation(line: 194, column: 31, scope: !842, atomGroup: 4, atomRank: 1)
!845 = !DILocation(line: 197, column: 13, scope: !846)
!846 = distinct !DILexicalBlock(scope: !821, file: !2, line: 197, column: 9)
!847 = !DILocation(line: 197, column: 19, scope: !846)
!848 = !DILocation(line: 197, column: 19, scope: !846, atomGroup: 8, atomRank: 2)
!849 = !DILocation(line: 197, column: 19, scope: !846, atomGroup: 8, atomRank: 1)
!850 = !DILocation(line: 203, column: 9, scope: !821)
!851 = !DILocation(line: 203, column: 15, scope: !821)
!852 = !DILocation(line: 203, column: 15, scope: !821, atomGroup: 12, atomRank: 2)
!853 = !DILocation(line: 203, column: 15, scope: !821, atomGroup: 12, atomRank: 1)
!854 = !DILocation(line: 204, column: 5, scope: !821, atomGroup: 13, atomRank: 1)
!855 = !DILocation(line: 205, column: 1, scope: !821, atomGroup: 14, atomRank: 1)
!856 = distinct !DISubprogram(name: "BtlAiCond_React", scope: !2, file: !2, line: 208, type: !534, scopeLine: 208, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !857, keyInstructions: true)
!857 = !{!858, !859, !860, !862, !863, !864, !865, !866, !867, !868, !869}
!858 = !DILocalVariable(name: "ai", arg: 1, scope: !856, file: !2, line: 208, type: !486)
!859 = !DILocalVariable(name: "arg", arg: 2, scope: !856, file: !2, line: 208, type: !28)
!860 = !DILocalVariable(name: "guard", scope: !856, file: !2, line: 209, type: !861)
!861 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 160, elements: !175)
!862 = !DILocalVariable(name: "evade", scope: !856, file: !2, line: 210, type: !861)
!863 = !DILocalVariable(name: "blastA", scope: !856, file: !2, line: 211, type: !861)
!864 = !DILocalVariable(name: "blastB", scope: !856, file: !2, line: 212, type: !861)
!865 = !DILocalVariable(name: "blastC", scope: !856, file: !2, line: 213, type: !861)
!866 = !DILocalVariable(name: "step", scope: !856, file: !2, line: 214, type: !10)
!867 = !DILocalVariable(name: "roll", scope: !856, file: !2, line: 215, type: !10)
!868 = !DILocalVariable(name: "action", scope: !856, file: !2, line: 216, type: !10)
!869 = !DILocalVariable(name: "chance", scope: !856, file: !2, line: 217, type: !10)
!870 = !DILocation(line: 0, scope: !856)
!871 = !DILocation(line: 214, column: 23, scope: !856)
!872 = !DILocation(line: 215, column: 16, scope: !856, atomGroup: 8, atomRank: 2)
!873 = !DILocation(line: 216, column: 56, scope: !856)
!874 = !DILocation(line: 216, column: 40, scope: !856)
!875 = !DILocation(line: 216, column: 18, scope: !856, atomGroup: 9, atomRank: 2)
!876 = !DILocation(line: 219, column: 5, scope: !856, atomGroup: 10, atomRank: 1)
!877 = !DILocation(line: 0, scope: !483, inlinedAt: !878)
!878 = distinct !DILocation(line: 221, column: 9, scope: !879)
!879 = distinct !DILexicalBlock(scope: !856, file: !2, line: 219, column: 18)
!880 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !878)
!881 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !878)
!882 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !878)
!883 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !878, atomGroup: 1, atomRank: 2)
!884 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !878)
!885 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !878)
!886 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !878, atomGroup: 2, atomRank: 2)
!887 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !878, atomGroup: 3, atomRank: 3)
!888 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !878, atomGroup: 3, atomRank: 2)
!889 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !878)
!890 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !878)
!891 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !878, atomGroup: 4, atomRank: 3)
!892 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !878, atomGroup: 4, atomRank: 2)
!893 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !878)
!894 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !878, atomGroup: 5, atomRank: 1)
!895 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !878)
!896 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !878, atomGroup: 6, atomRank: 1)
!897 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !878)
!898 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !878)
!899 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !878, atomGroup: 7, atomRank: 2)
!900 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !878, atomGroup: 7, atomRank: 1)
!901 = !DILocation(line: 222, column: 45, scope: !902)
!902 = distinct !DILexicalBlock(scope: !879, file: !2, line: 222, column: 13)
!903 = !DILocation(line: 222, column: 13, scope: !902)
!904 = !DILocation(line: 222, column: 52, scope: !902)
!905 = !DILocation(line: 222, column: 52, scope: !902, atomGroup: 11, atomRank: 2)
!906 = !DILocation(line: 222, column: 52, scope: !902, atomGroup: 11, atomRank: 1)
!907 = !DILocation(line: 0, scope: !821, inlinedAt: !908)
!908 = distinct !DILocation(line: 223, column: 20, scope: !909)
!909 = distinct !DILexicalBlock(scope: !902, file: !2, line: 222, column: 57)
!910 = !DILocation(line: 191, column: 14, scope: !821, inlinedAt: !908)
!911 = !DILocation(line: 191, column: 22, scope: !821, inlinedAt: !908)
!912 = !DILocation(line: 191, column: 28, scope: !821, inlinedAt: !908)
!913 = !DILocation(line: 191, column: 33, scope: !821, inlinedAt: !908)
!914 = !DILocation(line: 191, column: 80, scope: !821, inlinedAt: !908)
!915 = !DILocation(line: 191, column: 64, scope: !821, inlinedAt: !908)
!916 = !DILocation(line: 191, column: 42, scope: !821, inlinedAt: !908)
!917 = !DILocation(line: 191, column: 14, scope: !821, inlinedAt: !908, atomGroup: 2, atomRank: 2)
!918 = !DILocation(line: 192, column: 16, scope: !821, inlinedAt: !908, atomGroup: 3, atomRank: 2)
!919 = !DILocation(line: 194, column: 17, scope: !842, inlinedAt: !908)
!920 = !DILocation(line: 194, column: 26, scope: !842, inlinedAt: !908, atomGroup: 4, atomRank: 2)
!921 = !DILocation(line: 194, column: 31, scope: !842, inlinedAt: !908, atomGroup: 4, atomRank: 1)
!922 = !DILocation(line: 197, column: 13, scope: !846, inlinedAt: !908)
!923 = !DILocation(line: 197, column: 19, scope: !846, inlinedAt: !908)
!924 = !DILocation(line: 197, column: 19, scope: !846, inlinedAt: !908, atomGroup: 8, atomRank: 2)
!925 = !DILocation(line: 197, column: 19, scope: !846, inlinedAt: !908, atomGroup: 8, atomRank: 1)
!926 = !DILocation(line: 203, column: 15, scope: !821, inlinedAt: !908)
!927 = !DILocation(line: 203, column: 15, scope: !821, inlinedAt: !908, atomGroup: 12, atomRank: 2)
!928 = !DILocation(line: 203, column: 15, scope: !821, inlinedAt: !908, atomGroup: 12, atomRank: 1)
!929 = !DILocation(line: 204, column: 5, scope: !821, inlinedAt: !908, atomGroup: 13, atomRank: 1)
!930 = !DILocation(line: 226, column: 25, scope: !879)
!931 = !DILocation(line: 226, column: 31, scope: !879, atomGroup: 14, atomRank: 2)
!932 = !DILocation(line: 226, column: 19, scope: !879, atomGroup: 14, atomRank: 1)
!933 = !DILocation(line: 0, scope: !483, inlinedAt: !934)
!934 = distinct !DILocation(line: 229, column: 9, scope: !879)
!935 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !934)
!936 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !934)
!937 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !934)
!938 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !934, atomGroup: 1, atomRank: 2)
!939 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !934)
!940 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !934)
!941 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !934, atomGroup: 2, atomRank: 2)
!942 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !934, atomGroup: 3, atomRank: 3)
!943 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !934, atomGroup: 3, atomRank: 2)
!944 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !934)
!945 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !934)
!946 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !934, atomGroup: 4, atomRank: 3)
!947 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !934, atomGroup: 4, atomRank: 2)
!948 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !934)
!949 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !934, atomGroup: 5, atomRank: 1)
!950 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !934)
!951 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !934, atomGroup: 6, atomRank: 1)
!952 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !934)
!953 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !934)
!954 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !934, atomGroup: 7, atomRank: 2)
!955 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !934, atomGroup: 7, atomRank: 1)
!956 = !DILocation(line: 230, column: 25, scope: !879)
!957 = !DILocation(line: 230, column: 31, scope: !879, atomGroup: 17, atomRank: 2)
!958 = !DILocation(line: 230, column: 19, scope: !879, atomGroup: 17, atomRank: 1)
!959 = !DILocation(line: 0, scope: !483, inlinedAt: !960)
!960 = distinct !DILocation(line: 233, column: 9, scope: !879)
!961 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !960)
!962 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !960)
!963 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !960)
!964 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !960, atomGroup: 1, atomRank: 2)
!965 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !960)
!966 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !960)
!967 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !960, atomGroup: 2, atomRank: 2)
!968 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !960, atomGroup: 3, atomRank: 3)
!969 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !960, atomGroup: 3, atomRank: 2)
!970 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !960)
!971 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !960)
!972 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !960, atomGroup: 4, atomRank: 3)
!973 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !960, atomGroup: 4, atomRank: 2)
!974 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !960)
!975 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !960, atomGroup: 5, atomRank: 1)
!976 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !960)
!977 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !960, atomGroup: 6, atomRank: 1)
!978 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !960)
!979 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !960)
!980 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !960, atomGroup: 7, atomRank: 2)
!981 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !960, atomGroup: 7, atomRank: 1)
!982 = !DILocation(line: 234, column: 28, scope: !983, atomGroup: 19, atomRank: 1)
!983 = distinct !DILexicalBlock(scope: !879, file: !2, line: 234, column: 13)
!984 = !DILocation(line: 235, column: 29, scope: !985)
!985 = distinct !DILexicalBlock(scope: !983, file: !2, line: 234, column: 47)
!986 = !DILocation(line: 235, column: 35, scope: !985, atomGroup: 22, atomRank: 2)
!987 = !DILocation(line: 235, column: 23, scope: !985, atomGroup: 22, atomRank: 1)
!988 = !DILocation(line: 237, column: 29, scope: !989)
!989 = distinct !DILexicalBlock(scope: !990, file: !2, line: 236, column: 54)
!990 = distinct !DILexicalBlock(scope: !983, file: !2, line: 236, column: 20)
!991 = !DILocation(line: 237, column: 35, scope: !989, atomGroup: 26, atomRank: 2)
!992 = !DILocation(line: 237, column: 23, scope: !989, atomGroup: 26, atomRank: 1)
!993 = !DILocation(line: 239, column: 29, scope: !994)
!994 = distinct !DILexicalBlock(scope: !995, file: !2, line: 238, column: 54)
!995 = distinct !DILexicalBlock(scope: !990, file: !2, line: 238, column: 20)
!996 = !DILocation(line: 239, column: 35, scope: !994, atomGroup: 30, atomRank: 2)
!997 = !DILocation(line: 239, column: 23, scope: !994, atomGroup: 30, atomRank: 1)
!998 = !DILocation(line: 0, scope: !483, inlinedAt: !999)
!999 = distinct !DILocation(line: 241, column: 13, scope: !1000)
!1000 = distinct !DILexicalBlock(scope: !995, file: !2, line: 240, column: 16)
!1001 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !999)
!1002 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !999)
!1003 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !999)
!1004 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !999, atomGroup: 1, atomRank: 2)
!1005 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !999)
!1006 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !999)
!1007 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !999, atomGroup: 2, atomRank: 2)
!1008 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !999)
!1009 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !999)
!1010 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !999, atomGroup: 4, atomRank: 3)
!1011 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !999, atomGroup: 4, atomRank: 2)
!1012 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !999, atomGroup: 5, atomRank: 1)
!1013 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !999, atomGroup: 6, atomRank: 1)
!1014 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !999)
!1015 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !999, atomGroup: 7, atomRank: 2)
!1016 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !999, atomGroup: 7, atomRank: 1)
!1017 = !DILocation(line: 242, column: 13, scope: !1000, atomGroup: 31, atomRank: 1)
!1018 = !DILocation(line: 0, scope: !879)
!1019 = !DILocation(line: 248, column: 17, scope: !856, atomGroup: 34, atomRank: 3)
!1020 = !DILocation(line: 248, column: 17, scope: !856, atomGroup: 34, atomRank: 2)
!1021 = !DILocation(line: 248, column: 5, scope: !856, atomGroup: 34, atomRank: 1)
!1022 = !DILocation(line: 249, column: 1, scope: !856, atomGroup: 35, atomRank: 1)
!1023 = !DISubprogram(name: "BtlCharApi_GetPromptButtons", scope: !530, file: !530, line: 64, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1024 = distinct !DISubprogram(name: "BtlAiCond_SeqReady", scope: !2, file: !2, line: 252, type: !534, scopeLine: 252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1025, keyInstructions: true)
!1025 = !{!1026, !1027}
!1026 = !DILocalVariable(name: "ai", arg: 1, scope: !1024, file: !2, line: 252, type: !486)
!1027 = !DILocalVariable(name: "arg", arg: 2, scope: !1024, file: !2, line: 252, type: !28)
!1028 = !DILocation(line: 0, scope: !1024)
!1029 = !DILocation(line: 253, column: 13, scope: !1024)
!1030 = !DILocation(line: 253, column: 31, scope: !1024)
!1031 = !DILocation(line: 253, column: 37, scope: !1024, atomGroup: 1, atomRank: 3)
!1032 = !DILocation(line: 253, column: 37, scope: !1024, atomGroup: 1, atomRank: 2)
!1033 = !DILocation(line: 253, column: 5, scope: !1024, atomGroup: 1, atomRank: 1)
!1034 = !DISubprogram(name: "BtlSeq_GetState", scope: !530, file: !530, line: 35, type: !691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1035 = distinct !DISubprogram(name: "BtlAiCond_Stage4Or27", scope: !2, file: !2, line: 257, type: !534, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1036, keyInstructions: true)
!1036 = !{!1037, !1038}
!1037 = !DILocalVariable(name: "ai", arg: 1, scope: !1035, file: !2, line: 257, type: !486)
!1038 = !DILocalVariable(name: "arg", arg: 2, scope: !1035, file: !2, line: 257, type: !28)
!1039 = !DILocation(line: 0, scope: !1035)
!1040 = !DILocation(line: 258, column: 12, scope: !1035)
!1041 = !DILocation(line: 258, column: 38, scope: !1035)
!1042 = !DILocation(line: 258, column: 35, scope: !1035, atomGroup: 1, atomRank: 3)
!1043 = !DILocation(line: 258, column: 35, scope: !1035, atomGroup: 1, atomRank: 2)
!1044 = !DILocation(line: 258, column: 5, scope: !1035, atomGroup: 1, atomRank: 1)
!1045 = distinct !DISubprogram(name: "BtlAiCond_React40000", scope: !2, file: !2, line: 262, type: !534, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1046, keyInstructions: true)
!1046 = !{!1047, !1048, !1049, !1050, !1051}
!1047 = !DILocalVariable(name: "ai", arg: 1, scope: !1045, file: !2, line: 262, type: !486)
!1048 = !DILocalVariable(name: "arg", arg: 2, scope: !1045, file: !2, line: 262, type: !28)
!1049 = !DILocalVariable(name: "tbl", scope: !1045, file: !2, line: 263, type: !861)
!1050 = !DILocalVariable(name: "chance", scope: !1045, file: !2, line: 264, type: !10)
!1051 = !DILocalVariable(name: "roll", scope: !1045, file: !2, line: 265, type: !10)
!1052 = distinct !DIAssignID()
!1053 = !DILocation(line: 0, scope: !1045)
!1054 = distinct !DIAssignID()
!1055 = !DILocation(line: 264, column: 25, scope: !1045)
!1056 = !DILocation(line: 264, column: 31, scope: !1045, atomGroup: 3, atomRank: 2)
!1057 = !DILocation(line: 264, column: 19, scope: !1045, atomGroup: 3, atomRank: 1)
!1058 = !DILocation(line: 264, column: 59, scope: !1045)
!1059 = !DILocation(line: 264, column: 41, scope: !1045)
!1060 = !DILocation(line: 264, column: 19, scope: !1045)
!1061 = !DILocation(line: 264, column: 19, scope: !1045, atomGroup: 2, atomRank: 2)
!1062 = !DILocation(line: 265, column: 16, scope: !1045, atomGroup: 4, atomRank: 2)
!1063 = !DILocation(line: 267, column: 20, scope: !1064)
!1064 = distinct !DILexicalBlock(scope: !1045, file: !2, line: 267, column: 9)
!1065 = !DILocation(line: 267, column: 26, scope: !1064)
!1066 = !DILocation(line: 267, column: 26, scope: !1064, atomGroup: 5, atomRank: 2)
!1067 = !DILocation(line: 267, column: 26, scope: !1064, atomGroup: 5, atomRank: 1)
!1068 = !DILocation(line: 0, scope: !483, inlinedAt: !1069)
!1069 = distinct !DILocation(line: 270, column: 5, scope: !1045)
!1070 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !1069)
!1071 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !1069)
!1072 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1069)
!1073 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1069, atomGroup: 1, atomRank: 2)
!1074 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !1069)
!1075 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !1069)
!1076 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !1069, atomGroup: 2, atomRank: 2)
!1077 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !1069, atomGroup: 3, atomRank: 3)
!1078 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !1069, atomGroup: 3, atomRank: 2)
!1079 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !1069)
!1080 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1069)
!1081 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1069, atomGroup: 4, atomRank: 3)
!1082 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1069, atomGroup: 4, atomRank: 2)
!1083 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !1069)
!1084 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !1069, atomGroup: 5, atomRank: 1)
!1085 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !1069)
!1086 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !1069, atomGroup: 6, atomRank: 1)
!1087 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !1069)
!1088 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1069)
!1089 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1069, atomGroup: 7, atomRank: 2)
!1090 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1069, atomGroup: 7, atomRank: 1)
!1091 = !DILocation(line: 271, column: 17, scope: !1045, atomGroup: 7, atomRank: 3)
!1092 = !DILocation(line: 271, column: 17, scope: !1045, atomGroup: 7, atomRank: 2)
!1093 = !DILocation(line: 271, column: 5, scope: !1045, atomGroup: 7, atomRank: 1)
!1094 = !DILocation(line: 272, column: 1, scope: !1045, atomGroup: 8, atomRank: 1)
!1095 = distinct !DISubprogram(name: "BtlAiCond_Unk24", scope: !2, file: !2, line: 275, type: !534, scopeLine: 275, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1096, keyInstructions: true)
!1096 = !{!1097, !1098}
!1097 = !DILocalVariable(name: "ai", arg: 1, scope: !1095, file: !2, line: 275, type: !486)
!1098 = !DILocalVariable(name: "arg", arg: 2, scope: !1095, file: !2, line: 275, type: !28)
!1099 = !DILocation(line: 0, scope: !1095)
!1100 = !DILocation(line: 276, column: 41, scope: !1095)
!1101 = !DILocation(line: 276, column: 12, scope: !1095)
!1102 = !DILocation(line: 276, column: 51, scope: !1095)
!1103 = !DILocation(line: 276, column: 48, scope: !1095, atomGroup: 1, atomRank: 3)
!1104 = !DILocation(line: 276, column: 48, scope: !1095, atomGroup: 1, atomRank: 2)
!1105 = !DILocation(line: 276, column: 5, scope: !1095, atomGroup: 1, atomRank: 1)
!1106 = !DISubprogram(name: "BtlCharApi_HasBlastLimit", scope: !530, file: !530, line: 52, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1107 = distinct !DISubprogram(name: "BtlAiCond_Rate0", scope: !2, file: !2, line: 280, type: !534, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1108, keyInstructions: true)
!1108 = !{!1109, !1110, !1111, !1112, !1113, !1114, !1115}
!1109 = !DILocalVariable(name: "ai", arg: 1, scope: !1107, file: !2, line: 280, type: !486)
!1110 = !DILocalVariable(name: "arg", arg: 2, scope: !1107, file: !2, line: 280, type: !28)
!1111 = !DILocalVariable(name: "lo", scope: !1107, file: !2, line: 281, type: !33)
!1112 = !DILocalVariable(name: "hi", scope: !1107, file: !2, line: 282, type: !33)
!1113 = !DILocalVariable(name: "roll", scope: !1107, file: !2, line: 283, type: !10)
!1114 = !DILocalVariable(name: "chance", scope: !1107, file: !2, line: 284, type: !10)
!1115 = !DILocalVariable(name: "seq", scope: !1107, file: !2, line: 285, type: !552)
!1116 = !DILocation(line: 0, scope: !1107)
!1117 = !DILocation(line: 281, column: 56, scope: !1107)
!1118 = !DILocation(line: 281, column: 62, scope: !1107, atomGroup: 1, atomRank: 2)
!1119 = !DILocation(line: 282, column: 62, scope: !1107, atomGroup: 2, atomRank: 2)
!1120 = !DILocation(line: 283, column: 16, scope: !1107, atomGroup: 3, atomRank: 2)
!1121 = !DILocation(line: 284, column: 43, scope: !1107)
!1122 = !DILocation(line: 284, column: 50, scope: !1107)
!1123 = !DILocation(line: 284, column: 57, scope: !1107)
!1124 = !DILocation(line: 284, column: 18, scope: !1107, atomGroup: 4, atomRank: 2)
!1125 = !DILocation(line: 285, column: 42, scope: !1107, atomGroup: 5, atomRank: 3)
!1126 = !DILocation(line: 285, column: 37, scope: !1107, atomGroup: 5, atomRank: 2)
!1127 = !DILocation(line: 287, column: 10, scope: !1107)
!1128 = !DILocation(line: 287, column: 15, scope: !1107, atomGroup: 6, atomRank: 1)
!1129 = !DILocation(line: 288, column: 10, scope: !1107)
!1130 = !DILocation(line: 288, column: 20, scope: !1107, atomGroup: 7, atomRank: 1)
!1131 = !DILocation(line: 289, column: 20, scope: !1132)
!1132 = distinct !DILexicalBlock(scope: !1107, file: !2, line: 289, column: 9)
!1133 = !DILocation(line: 289, column: 26, scope: !1132)
!1134 = !DILocation(line: 289, column: 26, scope: !1132, atomGroup: 8, atomRank: 2)
!1135 = !DILocation(line: 289, column: 26, scope: !1132, atomGroup: 8, atomRank: 1)
!1136 = !DILocation(line: 0, scope: !483, inlinedAt: !1137)
!1137 = distinct !DILocation(line: 290, column: 9, scope: !1138)
!1138 = distinct !DILexicalBlock(scope: !1132, file: !2, line: 289, column: 31)
!1139 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !1137)
!1140 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !1137)
!1141 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1137)
!1142 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1137, atomGroup: 1, atomRank: 2)
!1143 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !1137)
!1144 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !1137)
!1145 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !1137, atomGroup: 2, atomRank: 2)
!1146 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !1137, atomGroup: 3, atomRank: 3)
!1147 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !1137, atomGroup: 3, atomRank: 2)
!1148 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !1137)
!1149 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1137)
!1150 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1137, atomGroup: 4, atomRank: 3)
!1151 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1137, atomGroup: 4, atomRank: 2)
!1152 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !1137)
!1153 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !1137, atomGroup: 5, atomRank: 1)
!1154 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !1137)
!1155 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !1137, atomGroup: 6, atomRank: 1)
!1156 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !1137)
!1157 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1137)
!1158 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1137, atomGroup: 7, atomRank: 2)
!1159 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1137, atomGroup: 7, atomRank: 1)
!1160 = !DILocation(line: 291, column: 5, scope: !1138)
!1161 = !DILocation(line: 292, column: 17, scope: !1107, atomGroup: 10, atomRank: 3)
!1162 = !DILocation(line: 292, column: 17, scope: !1107, atomGroup: 10, atomRank: 2)
!1163 = !DILocation(line: 292, column: 5, scope: !1107, atomGroup: 10, atomRank: 1)
!1164 = !DISubprogram(name: "BtlAi_ScaleByLevel", scope: !17, file: !17, line: 210, type: !1165, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1165 = !DISubroutineType(types: !1166)
!1166 = !{!10, !10, !10, !10}
!1167 = distinct !DISubprogram(name: "BtlAiCond_Rate5", scope: !2, file: !2, line: 296, type: !534, scopeLine: 296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1168, keyInstructions: true)
!1168 = !{!1169, !1170, !1171, !1172, !1173, !1174, !1175, !1176}
!1169 = !DILocalVariable(name: "ai", arg: 1, scope: !1167, file: !2, line: 296, type: !486)
!1170 = !DILocalVariable(name: "arg", arg: 2, scope: !1167, file: !2, line: 296, type: !28)
!1171 = !DILocalVariable(name: "lo", scope: !1167, file: !2, line: 297, type: !33)
!1172 = !DILocalVariable(name: "hi", scope: !1167, file: !2, line: 298, type: !33)
!1173 = !DILocalVariable(name: "roll", scope: !1167, file: !2, line: 299, type: !10)
!1174 = !DILocalVariable(name: "chance", scope: !1167, file: !2, line: 300, type: !10)
!1175 = !DILocalVariable(name: "a", scope: !1167, file: !2, line: 301, type: !10)
!1176 = !DILocalVariable(name: "b", scope: !1167, file: !2, line: 302, type: !10)
!1177 = !DILocation(line: 0, scope: !1167)
!1178 = !DILocation(line: 297, column: 56, scope: !1167)
!1179 = !DILocation(line: 299, column: 16, scope: !1167, atomGroup: 3, atomRank: 2)
!1180 = !DILocation(line: 300, column: 43, scope: !1167)
!1181 = !DILocation(line: 300, column: 50, scope: !1167)
!1182 = !DILocation(line: 300, column: 57, scope: !1167)
!1183 = !DILocation(line: 300, column: 18, scope: !1167, atomGroup: 4, atomRank: 2)
!1184 = !DILocation(line: 301, column: 42, scope: !1167)
!1185 = !DILocation(line: 301, column: 13, scope: !1167, atomGroup: 5, atomRank: 2)
!1186 = !DILocation(line: 302, column: 42, scope: !1167)
!1187 = !DILocation(line: 302, column: 13, scope: !1167, atomGroup: 6, atomRank: 2)
!1188 = !DILocation(line: 304, column: 13, scope: !1189)
!1189 = distinct !DILexicalBlock(scope: !1167, file: !2, line: 304, column: 9)
!1190 = !DILocation(line: 304, column: 13, scope: !1189, atomGroup: 7, atomRank: 2)
!1191 = !DILocation(line: 304, column: 21, scope: !1189, atomGroup: 7, atomRank: 1)
!1192 = !DILocation(line: 308, column: 1, scope: !1167, atomGroup: 11, atomRank: 1)
!1193 = !DISubprogram(name: "BtlCharApi_GetParamUnk14", scope: !530, file: !530, line: 55, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1194 = !DISubprogram(name: "BtlCharApi_GetParamFlags", scope: !530, file: !530, line: 56, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1195 = distinct !DISubprogram(name: "BtlAiCond_Unk27", scope: !2, file: !2, line: 311, type: !534, scopeLine: 311, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1196, keyInstructions: true)
!1196 = !{!1197, !1198}
!1197 = !DILocalVariable(name: "ai", arg: 1, scope: !1195, file: !2, line: 311, type: !486)
!1198 = !DILocalVariable(name: "arg", arg: 2, scope: !1195, file: !2, line: 311, type: !28)
!1199 = !DILocation(line: 0, scope: !1195)
!1200 = !DILocation(line: 312, column: 42, scope: !1201)
!1201 = distinct !DILexicalBlock(scope: !1195, file: !2, line: 312, column: 9)
!1202 = !DILocation(line: 312, column: 9, scope: !1201)
!1203 = !DILocation(line: 312, column: 52, scope: !1201, atomGroup: 1, atomRank: 2)
!1204 = !DILocation(line: 312, column: 57, scope: !1201, atomGroup: 1, atomRank: 1)
!1205 = !DILocation(line: 316, column: 1, scope: !1195, atomGroup: 5, atomRank: 1)
!1206 = !DISubprogram(name: "BtlCharApi_FindIncomingBlast", scope: !530, file: !530, line: 48, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1207 = distinct !DISubprogram(name: "BtlAiCond_Rate6", scope: !2, file: !2, line: 319, type: !534, scopeLine: 319, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1208, keyInstructions: true)
!1208 = !{!1209, !1210, !1211, !1212, !1213, !1214}
!1209 = !DILocalVariable(name: "ai", arg: 1, scope: !1207, file: !2, line: 319, type: !486)
!1210 = !DILocalVariable(name: "arg", arg: 2, scope: !1207, file: !2, line: 319, type: !28)
!1211 = !DILocalVariable(name: "lo", scope: !1207, file: !2, line: 320, type: !33)
!1212 = !DILocalVariable(name: "hi", scope: !1207, file: !2, line: 321, type: !33)
!1213 = !DILocalVariable(name: "roll", scope: !1207, file: !2, line: 322, type: !10)
!1214 = !DILocalVariable(name: "chance", scope: !1207, file: !2, line: 323, type: !10)
!1215 = !DILocation(line: 0, scope: !1207)
!1216 = !DILocation(line: 320, column: 56, scope: !1207)
!1217 = !DILocation(line: 322, column: 16, scope: !1207, atomGroup: 3, atomRank: 2)
!1218 = !DILocation(line: 323, column: 43, scope: !1207)
!1219 = !DILocation(line: 323, column: 50, scope: !1207)
!1220 = !DILocation(line: 323, column: 57, scope: !1207)
!1221 = !DILocation(line: 323, column: 18, scope: !1207, atomGroup: 4, atomRank: 2)
!1222 = !DILocation(line: 0, scope: !483, inlinedAt: !1223)
!1223 = distinct !DILocation(line: 325, column: 5, scope: !1207)
!1224 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !1223)
!1225 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !1223)
!1226 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1223)
!1227 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1223, atomGroup: 1, atomRank: 2)
!1228 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !1223)
!1229 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !1223)
!1230 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !1223, atomGroup: 2, atomRank: 2)
!1231 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !1223, atomGroup: 3, atomRank: 3)
!1232 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !1223, atomGroup: 3, atomRank: 2)
!1233 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !1223)
!1234 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1223)
!1235 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1223, atomGroup: 4, atomRank: 3)
!1236 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1223, atomGroup: 4, atomRank: 2)
!1237 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !1223)
!1238 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !1223, atomGroup: 5, atomRank: 1)
!1239 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !1223)
!1240 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !1223, atomGroup: 6, atomRank: 1)
!1241 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !1223)
!1242 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1223)
!1243 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1223, atomGroup: 7, atomRank: 2)
!1244 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1223, atomGroup: 7, atomRank: 1)
!1245 = !DILocation(line: 326, column: 17, scope: !1207, atomGroup: 6, atomRank: 3)
!1246 = !DILocation(line: 326, column: 17, scope: !1207, atomGroup: 6, atomRank: 2)
!1247 = !DILocation(line: 326, column: 5, scope: !1207, atomGroup: 6, atomRank: 1)
!1248 = distinct !DISubprogram(name: "BtlAiCond_Rate1", scope: !2, file: !2, line: 330, type: !534, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1249, keyInstructions: true)
!1249 = !{!1250, !1251, !1252, !1253, !1254, !1255, !1256}
!1250 = !DILocalVariable(name: "ai", arg: 1, scope: !1248, file: !2, line: 330, type: !486)
!1251 = !DILocalVariable(name: "arg", arg: 2, scope: !1248, file: !2, line: 330, type: !28)
!1252 = !DILocalVariable(name: "seq", scope: !1248, file: !2, line: 331, type: !552)
!1253 = !DILocalVariable(name: "lo", scope: !1248, file: !2, line: 332, type: !33)
!1254 = !DILocalVariable(name: "hi", scope: !1248, file: !2, line: 333, type: !33)
!1255 = !DILocalVariable(name: "roll", scope: !1248, file: !2, line: 334, type: !10)
!1256 = !DILocalVariable(name: "chance", scope: !1248, file: !2, line: 335, type: !10)
!1257 = !DILocation(line: 0, scope: !1248)
!1258 = !DILocation(line: 332, column: 56, scope: !1248)
!1259 = !DILocation(line: 334, column: 16, scope: !1248, atomGroup: 4, atomRank: 2)
!1260 = !DILocation(line: 335, column: 43, scope: !1248)
!1261 = !DILocation(line: 335, column: 50, scope: !1248)
!1262 = !DILocation(line: 335, column: 57, scope: !1248)
!1263 = !DILocation(line: 335, column: 18, scope: !1248, atomGroup: 5, atomRank: 2)
!1264 = !DILocation(line: 337, column: 40, scope: !1265)
!1265 = distinct !DILexicalBlock(scope: !1248, file: !2, line: 337, column: 9)
!1266 = !DILocation(line: 337, column: 9, scope: !1265)
!1267 = !DILocation(line: 337, column: 47, scope: !1265, atomGroup: 6, atomRank: 2)
!1268 = !DILocation(line: 337, column: 47, scope: !1265, atomGroup: 6, atomRank: 1)
!1269 = !DILocation(line: 0, scope: !483, inlinedAt: !1270)
!1270 = distinct !DILocation(line: 338, column: 9, scope: !1271)
!1271 = distinct !DILexicalBlock(scope: !1265, file: !2, line: 337, column: 54)
!1272 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !1270)
!1273 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !1270)
!1274 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1270)
!1275 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1270, atomGroup: 1, atomRank: 2)
!1276 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !1270)
!1277 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !1270)
!1278 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !1270, atomGroup: 2, atomRank: 2)
!1279 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !1270, atomGroup: 3, atomRank: 3)
!1280 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !1270, atomGroup: 3, atomRank: 2)
!1281 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !1270)
!1282 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1270)
!1283 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1270, atomGroup: 4, atomRank: 3)
!1284 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1270, atomGroup: 4, atomRank: 2)
!1285 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !1270)
!1286 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !1270, atomGroup: 5, atomRank: 1)
!1287 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !1270)
!1288 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !1270, atomGroup: 6, atomRank: 1)
!1289 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !1270)
!1290 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1270)
!1291 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1270, atomGroup: 7, atomRank: 2)
!1292 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1270, atomGroup: 7, atomRank: 1)
!1293 = !DILocation(line: 339, column: 5, scope: !1271)
!1294 = !DILocation(line: 331, column: 42, scope: !1248, atomGroup: 1, atomRank: 3)
!1295 = !DILocation(line: 331, column: 37, scope: !1248, atomGroup: 1, atomRank: 2)
!1296 = !DILocation(line: 340, column: 10, scope: !1248)
!1297 = !DILocation(line: 340, column: 15, scope: !1248, atomGroup: 7, atomRank: 1)
!1298 = !DILocation(line: 341, column: 10, scope: !1248)
!1299 = !DILocation(line: 341, column: 20, scope: !1248, atomGroup: 8, atomRank: 1)
!1300 = !DILocation(line: 342, column: 17, scope: !1248, atomGroup: 10, atomRank: 3)
!1301 = !DILocation(line: 342, column: 17, scope: !1248, atomGroup: 10, atomRank: 2)
!1302 = !DILocation(line: 342, column: 5, scope: !1248, atomGroup: 10, atomRank: 1)
!1303 = !DISubprogram(name: "BtlCharApi_GetOppSkillKind", scope: !530, file: !530, line: 57, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1304 = distinct !DISubprogram(name: "BtlAiCond_Rate4", scope: !2, file: !2, line: 346, type: !534, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1305, keyInstructions: true)
!1305 = !{!1306, !1307, !1308, !1309, !1310, !1311}
!1306 = !DILocalVariable(name: "ai", arg: 1, scope: !1304, file: !2, line: 346, type: !486)
!1307 = !DILocalVariable(name: "arg", arg: 2, scope: !1304, file: !2, line: 346, type: !28)
!1308 = !DILocalVariable(name: "lo", scope: !1304, file: !2, line: 347, type: !33)
!1309 = !DILocalVariable(name: "hi", scope: !1304, file: !2, line: 348, type: !33)
!1310 = !DILocalVariable(name: "roll", scope: !1304, file: !2, line: 349, type: !10)
!1311 = !DILocalVariable(name: "chance", scope: !1304, file: !2, line: 350, type: !10)
!1312 = !DILocation(line: 0, scope: !1304)
!1313 = !DILocation(line: 347, column: 56, scope: !1304)
!1314 = !DILocation(line: 349, column: 16, scope: !1304, atomGroup: 3, atomRank: 2)
!1315 = !DILocation(line: 350, column: 43, scope: !1304)
!1316 = !DILocation(line: 350, column: 50, scope: !1304)
!1317 = !DILocation(line: 350, column: 57, scope: !1304)
!1318 = !DILocation(line: 350, column: 18, scope: !1304, atomGroup: 4, atomRank: 2)
!1319 = !DILocation(line: 0, scope: !483, inlinedAt: !1320)
!1320 = distinct !DILocation(line: 352, column: 5, scope: !1304)
!1321 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !1320)
!1322 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !1320)
!1323 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1320)
!1324 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !1320, atomGroup: 1, atomRank: 2)
!1325 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !1320)
!1326 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !1320)
!1327 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !1320, atomGroup: 2, atomRank: 2)
!1328 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !1320, atomGroup: 3, atomRank: 3)
!1329 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !1320, atomGroup: 3, atomRank: 2)
!1330 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !1320)
!1331 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1320)
!1332 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1320, atomGroup: 4, atomRank: 3)
!1333 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !1320, atomGroup: 4, atomRank: 2)
!1334 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !1320)
!1335 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !1320, atomGroup: 5, atomRank: 1)
!1336 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !1320)
!1337 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !1320, atomGroup: 6, atomRank: 1)
!1338 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !1320)
!1339 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1320)
!1340 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1320, atomGroup: 7, atomRank: 2)
!1341 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !1320, atomGroup: 7, atomRank: 1)
!1342 = !DILocation(line: 353, column: 17, scope: !1304, atomGroup: 6, atomRank: 3)
!1343 = !DILocation(line: 353, column: 17, scope: !1304, atomGroup: 6, atomRank: 2)
!1344 = !DILocation(line: 353, column: 5, scope: !1304, atomGroup: 6, atomRank: 1)
!1345 = distinct !DISubprogram(name: "BtlAiCond_TypeRateByOppAction", scope: !2, file: !2, line: 357, type: !534, scopeLine: 357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1346, keyInstructions: true)
!1346 = !{!1347, !1348, !1349, !1350, !1351, !1352, !1353, !1354, !1355, !1356}
!1347 = !DILocalVariable(name: "ai", arg: 1, scope: !1345, file: !2, line: 357, type: !486)
!1348 = !DILocalVariable(name: "arg", arg: 2, scope: !1345, file: !2, line: 357, type: !28)
!1349 = !DILocalVariable(name: "seq", scope: !1345, file: !2, line: 358, type: !552)
!1350 = !DILocalVariable(name: "action", scope: !1345, file: !2, line: 359, type: !10)
!1351 = !DILocalVariable(name: "prof", scope: !1345, file: !2, line: 360, type: !32)
!1352 = !DILocalVariable(name: "lo", scope: !1345, file: !2, line: 361, type: !33)
!1353 = !DILocalVariable(name: "hi", scope: !1345, file: !2, line: 362, type: !33)
!1354 = !DILocalVariable(name: "idx", scope: !1345, file: !2, line: 363, type: !10)
!1355 = !DILocalVariable(name: "roll", scope: !1345, file: !2, line: 364, type: !10)
!1356 = !DILocalVariable(name: "chance", scope: !1345, file: !2, line: 365, type: !10)
!1357 = !DILocation(line: 0, scope: !1345)
!1358 = !DILocation(line: 359, column: 56, scope: !1345)
!1359 = !DILocation(line: 359, column: 40, scope: !1345)
!1360 = !DILocation(line: 359, column: 18, scope: !1345, atomGroup: 2, atomRank: 2)
!1361 = !DILocation(line: 360, column: 32, scope: !1345)
!1362 = !DILocation(line: 360, column: 40, scope: !1345)
!1363 = !DILocation(line: 360, column: 46, scope: !1345)
!1364 = !DILocation(line: 360, column: 58, scope: !1345)
!1365 = !DILocation(line: 360, column: 32, scope: !1345, atomGroup: 3, atomRank: 2)
!1366 = !DILocation(line: 363, column: 22, scope: !1345, atomGroup: 7, atomRank: 2)
!1367 = !DILocation(line: 363, column: 15, scope: !1345, atomGroup: 7, atomRank: 1)
!1368 = !DILocation(line: 364, column: 16, scope: !1345, atomGroup: 8, atomRank: 2)
!1369 = !DILocation(line: 367, column: 18, scope: !1370, atomGroup: 9, atomRank: 2)
!1370 = distinct !DILexicalBlock(scope: !1345, file: !2, line: 367, column: 9)
!1371 = !DILocation(line: 367, column: 18, scope: !1370, atomGroup: 9, atomRank: 1)
!1372 = !DILocation(line: 362, column: 57, scope: !1345, atomGroup: 5, atomRank: 2)
!1373 = !DILocation(line: 361, column: 57, scope: !1345, atomGroup: 4, atomRank: 2)
!1374 = !DILocation(line: 358, column: 42, scope: !1345, atomGroup: 1, atomRank: 3)
!1375 = !DILocation(line: 358, column: 37, scope: !1345, atomGroup: 1, atomRank: 2)
!1376 = !DILocation(line: 370, column: 39, scope: !1345)
!1377 = !DILocation(line: 370, column: 46, scope: !1345)
!1378 = !DILocation(line: 370, column: 55, scope: !1345)
!1379 = !DILocation(line: 370, column: 14, scope: !1345, atomGroup: 11, atomRank: 2)
!1380 = !DILocation(line: 371, column: 10, scope: !1345)
!1381 = !DILocation(line: 371, column: 15, scope: !1345, atomGroup: 12, atomRank: 1)
!1382 = !DILocation(line: 372, column: 10, scope: !1345)
!1383 = !DILocation(line: 372, column: 20, scope: !1345, atomGroup: 13, atomRank: 1)
!1384 = !DILocation(line: 373, column: 17, scope: !1345, atomGroup: 14, atomRank: 3)
!1385 = !DILocation(line: 373, column: 17, scope: !1345, atomGroup: 14, atomRank: 2)
!1386 = !DILocation(line: 373, column: 5, scope: !1345, atomGroup: 14, atomRank: 1)
!1387 = !DILocation(line: 374, column: 1, scope: !1345, atomGroup: 15, atomRank: 1)
!1388 = distinct !DISubprogram(name: "BtlAiCond_Rate2", scope: !2, file: !2, line: 377, type: !534, scopeLine: 377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1389, keyInstructions: true)
!1389 = !{!1390, !1391, !1392, !1393, !1394, !1395, !1396, !1397}
!1390 = !DILocalVariable(name: "ai", arg: 1, scope: !1388, file: !2, line: 377, type: !486)
!1391 = !DILocalVariable(name: "arg", arg: 2, scope: !1388, file: !2, line: 377, type: !28)
!1392 = !DILocalVariable(name: "lo", scope: !1388, file: !2, line: 378, type: !33)
!1393 = !DILocalVariable(name: "hi", scope: !1388, file: !2, line: 379, type: !33)
!1394 = !DILocalVariable(name: "roll", scope: !1388, file: !2, line: 380, type: !10)
!1395 = !DILocalVariable(name: "chance", scope: !1388, file: !2, line: 381, type: !10)
!1396 = !DILocalVariable(name: "seq", scope: !1388, file: !2, line: 382, type: !552)
!1397 = !DILocalVariable(name: "st", scope: !1388, file: !2, line: 383, type: !504)
!1398 = !DILocation(line: 0, scope: !1388)
!1399 = !DILocation(line: 378, column: 56, scope: !1388)
!1400 = !DILocation(line: 380, column: 16, scope: !1388, atomGroup: 3, atomRank: 2)
!1401 = !DILocation(line: 381, column: 43, scope: !1388)
!1402 = !DILocation(line: 381, column: 50, scope: !1388)
!1403 = !DILocation(line: 381, column: 57, scope: !1388)
!1404 = !DILocation(line: 381, column: 18, scope: !1388, atomGroup: 4, atomRank: 2)
!1405 = !DILocation(line: 382, column: 42, scope: !1388, atomGroup: 5, atomRank: 3)
!1406 = !DILocation(line: 382, column: 37, scope: !1388, atomGroup: 5, atomRank: 2)
!1407 = !DILocation(line: 385, column: 10, scope: !1388)
!1408 = !DILocation(line: 385, column: 15, scope: !1388, atomGroup: 6, atomRank: 1)
!1409 = !DILocation(line: 386, column: 10, scope: !1388)
!1410 = !DILocation(line: 386, column: 20, scope: !1388, atomGroup: 7, atomRank: 1)
!1411 = !DILocation(line: 387, column: 15, scope: !1388, atomGroup: 8, atomRank: 3)
!1412 = !DILocation(line: 387, column: 10, scope: !1388, atomGroup: 8, atomRank: 2)
!1413 = !DILocation(line: 388, column: 9, scope: !1388)
!1414 = !DILocation(line: 388, column: 15, scope: !1388)
!1415 = !DILocation(line: 388, column: 15, scope: !1388, atomGroup: 9, atomRank: 2)
!1416 = !DILocation(line: 388, column: 15, scope: !1388, atomGroup: 9, atomRank: 1)
!1417 = !DILocation(line: 389, column: 17, scope: !1388, atomGroup: 11, atomRank: 3)
!1418 = !DILocation(line: 389, column: 17, scope: !1388, atomGroup: 11, atomRank: 2)
!1419 = !DILocation(line: 389, column: 5, scope: !1388, atomGroup: 11, atomRank: 1)
!1420 = distinct !DISubprogram(name: "BtlAiCond_Rate8", scope: !2, file: !2, line: 393, type: !534, scopeLine: 393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1421, keyInstructions: true)
!1421 = !{!1422, !1423, !1424, !1425, !1426, !1427, !1428, !1429, !1430}
!1422 = !DILocalVariable(name: "ai", arg: 1, scope: !1420, file: !2, line: 393, type: !486)
!1423 = !DILocalVariable(name: "arg", arg: 2, scope: !1420, file: !2, line: 393, type: !28)
!1424 = !DILocalVariable(name: "st", scope: !1420, file: !2, line: 394, type: !504)
!1425 = !DILocalVariable(name: "seq", scope: !1420, file: !2, line: 395, type: !552)
!1426 = !DILocalVariable(name: "lo", scope: !1420, file: !2, line: 396, type: !33)
!1427 = !DILocalVariable(name: "hi", scope: !1420, file: !2, line: 397, type: !33)
!1428 = !DILocalVariable(name: "roll", scope: !1420, file: !2, line: 398, type: !10)
!1429 = !DILocalVariable(name: "chance", scope: !1420, file: !2, line: 399, type: !10)
!1430 = !DILocalVariable(name: "force", scope: !1420, file: !2, line: 400, type: !10)
!1431 = !DILocation(line: 0, scope: !1420)
!1432 = !DILocation(line: 394, column: 44, scope: !1420, atomGroup: 1, atomRank: 3)
!1433 = !DILocation(line: 394, column: 39, scope: !1420, atomGroup: 1, atomRank: 2)
!1434 = !DILocation(line: 396, column: 56, scope: !1420)
!1435 = !DILocation(line: 398, column: 16, scope: !1420, atomGroup: 5, atomRank: 2)
!1436 = !DILocation(line: 399, column: 43, scope: !1420)
!1437 = !DILocation(line: 399, column: 50, scope: !1420)
!1438 = !DILocation(line: 399, column: 57, scope: !1420)
!1439 = !DILocation(line: 399, column: 18, scope: !1420, atomGroup: 6, atomRank: 2)
!1440 = !DILocation(line: 400, column: 43, scope: !1420)
!1441 = !DILocation(line: 400, column: 17, scope: !1420, atomGroup: 7, atomRank: 2)
!1442 = !DILocation(line: 402, column: 13, scope: !1443, atomGroup: 8, atomRank: 1)
!1443 = distinct !DILexicalBlock(scope: !1420, file: !2, line: 402, column: 9)
!1444 = !DILocation(line: 403, column: 13, scope: !1445)
!1445 = distinct !DILexicalBlock(scope: !1443, file: !2, line: 402, column: 19)
!1446 = !DILocation(line: 403, column: 21, scope: !1445, atomGroup: 9, atomRank: 1)
!1447 = !DILocation(line: 404, column: 5, scope: !1445)
!1448 = !DILocation(line: 405, column: 13, scope: !1449)
!1449 = distinct !DILexicalBlock(scope: !1450, file: !2, line: 404, column: 26)
!1450 = distinct !DILexicalBlock(scope: !1443, file: !2, line: 404, column: 16)
!1451 = !DILocation(line: 405, column: 21, scope: !1449, atomGroup: 11, atomRank: 1)
!1452 = !DILocation(line: 406, column: 16, scope: !1449, atomGroup: 12, atomRank: 2)
!1453 = !DILocation(line: 407, column: 5, scope: !1449)
!1454 = !DILocation(line: 395, column: 42, scope: !1420, atomGroup: 2, atomRank: 3)
!1455 = !DILocation(line: 395, column: 37, scope: !1420, atomGroup: 2, atomRank: 2)
!1456 = !DILocation(line: 408, column: 10, scope: !1420)
!1457 = !DILocation(line: 408, column: 15, scope: !1420, atomGroup: 13, atomRank: 1)
!1458 = !DILocation(line: 409, column: 10, scope: !1420)
!1459 = !DILocation(line: 409, column: 20, scope: !1420, atomGroup: 14, atomRank: 1)
!1460 = !DILocation(line: 410, column: 14, scope: !1461, atomGroup: 15, atomRank: 2)
!1461 = distinct !DILexicalBlock(scope: !1420, file: !2, line: 410, column: 9)
!1462 = !DILocation(line: 410, column: 23, scope: !1461, atomGroup: 15, atomRank: 1)
!1463 = !DILocation(line: 414, column: 1, scope: !1420, atomGroup: 19, atomRank: 1)
!1464 = !DISubprogram(name: "BtlCharApi_GetUnk1290", scope: !530, file: !530, line: 65, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1465 = distinct !DISubprogram(name: "BtlAiCond_TenPercent", scope: !2, file: !2, line: 417, type: !534, scopeLine: 417, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1466, keyInstructions: true)
!1466 = !{!1467, !1468, !1469}
!1467 = !DILocalVariable(name: "ai", arg: 1, scope: !1465, file: !2, line: 417, type: !486)
!1468 = !DILocalVariable(name: "arg", arg: 2, scope: !1465, file: !2, line: 417, type: !28)
!1469 = !DILocalVariable(name: "roll", scope: !1465, file: !2, line: 418, type: !10)
!1470 = !DILocation(line: 0, scope: !1465)
!1471 = !DILocation(line: 418, column: 16, scope: !1465, atomGroup: 1, atomRank: 2)
!1472 = !DILocation(line: 420, column: 16, scope: !1465)
!1473 = !DILocation(line: 420, column: 24, scope: !1465, atomGroup: 2, atomRank: 1)
!1474 = !DILocation(line: 0, scope: !646, inlinedAt: !1475)
!1475 = distinct !DILocation(line: 421, column: 9, scope: !1476)
!1476 = distinct !DILexicalBlock(scope: !1465, file: !2, line: 421, column: 9)
!1477 = !DILocation(line: 117, column: 36, scope: !646, inlinedAt: !1475)
!1478 = !DILocation(line: 117, column: 12, scope: !646, inlinedAt: !1475)
!1479 = !DILocation(line: 117, column: 43, scope: !646, inlinedAt: !1475, atomGroup: 1, atomRank: 3)
!1480 = !DILocation(line: 421, column: 9, scope: !1476, atomGroup: 3, atomRank: 1)
!1481 = !DILocation(line: 425, column: 1, scope: !1465, atomGroup: 6, atomRank: 1)
!1482 = distinct !DISubprogram(name: "BtlAi_ScaleByGauge", scope: !2, file: !2, line: 428, type: !1483, scopeLine: 428, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1486, keyInstructions: true)
!1483 = !DISubroutineType(types: !1484)
!1484 = !{null, !486, !1485, !1485}
!1485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!1486 = !{!1487, !1488, !1489, !1490, !1491, !1492, !1493, !1494, !1495}
!1487 = !DILocalVariable(name: "ai", arg: 1, scope: !1482, file: !2, line: 428, type: !486)
!1488 = !DILocalVariable(name: "lo", arg: 2, scope: !1482, file: !2, line: 428, type: !1485)
!1489 = !DILocalVariable(name: "hi", arg: 3, scope: !1482, file: !2, line: 428, type: !1485)
!1490 = !DILocalVariable(name: "prof", scope: !1482, file: !2, line: 429, type: !32)
!1491 = !DILocalVariable(name: "limit", scope: !1482, file: !2, line: 430, type: !13)
!1492 = !DILocalVariable(name: "pct", scope: !1482, file: !2, line: 431, type: !13)
!1493 = !DILocalVariable(name: "a", scope: !1482, file: !2, line: 433, type: !10)
!1494 = !DILocalVariable(name: "b", scope: !1482, file: !2, line: 434, type: !10)
!1495 = !DILocalVariable(name: "k", scope: !1496, file: !2, line: 437, type: !13)
!1496 = distinct !DILexicalBlock(scope: !1497, file: !2, line: 436, column: 22)
!1497 = distinct !DILexicalBlock(scope: !1482, file: !2, line: 436, column: 9)
!1498 = !DILocation(line: 0, scope: !1482)
!1499 = !DILocation(line: 429, column: 32, scope: !1482)
!1500 = !DILocation(line: 429, column: 40, scope: !1482)
!1501 = !DILocation(line: 429, column: 46, scope: !1482)
!1502 = !DILocation(line: 429, column: 58, scope: !1482)
!1503 = !DILocation(line: 429, column: 32, scope: !1482, atomGroup: 1, atomRank: 2)
!1504 = !DILocation(line: 430, column: 45, scope: !1482)
!1505 = !DILocation(line: 430, column: 52, scope: !1482)
!1506 = !DILocation(line: 430, column: 65, scope: !1482)
!1507 = !DILocation(line: 430, column: 22, scope: !1482, atomGroup: 2, atomRank: 3)
!1508 = !DILocation(line: 430, column: 17, scope: !1482, atomGroup: 2, atomRank: 2)
!1509 = !DILocation(line: 431, column: 47, scope: !1482)
!1510 = !DILocation(line: 431, column: 20, scope: !1482)
!1511 = !DILocation(line: 431, column: 15, scope: !1482)
!1512 = !DILocation(line: 431, column: 54, scope: !1482)
!1513 = !DILocation(line: 431, column: 69, scope: !1482, atomGroup: 3, atomRank: 2)
!1514 = !DILocation(line: 436, column: 15, scope: !1497, atomGroup: 6, atomRank: 2)
!1515 = !DILocation(line: 436, column: 15, scope: !1497, atomGroup: 6, atomRank: 1)
!1516 = !DILocation(line: 434, column: 13, scope: !1482, atomGroup: 5, atomRank: 2)
!1517 = !DILocation(line: 433, column: 13, scope: !1482, atomGroup: 4, atomRank: 2)
!1518 = !DILocation(line: 437, column: 38, scope: !1496)
!1519 = !DILocation(line: 437, column: 64, scope: !1496)
!1520 = !DILocation(line: 437, column: 47, scope: !1496)
!1521 = !DILocation(line: 437, column: 31, scope: !1496, atomGroup: 7, atomRank: 2)
!1522 = !DILocation(line: 0, scope: !1496)
!1523 = !DILocation(line: 439, column: 21, scope: !1496)
!1524 = !DILocation(line: 439, column: 28, scope: !1496, atomGroup: 8, atomRank: 3)
!1525 = !DILocation(line: 439, column: 15, scope: !1496, atomGroup: 8, atomRank: 2)
!1526 = !DILocation(line: 439, column: 13, scope: !1496, atomGroup: 8, atomRank: 1)
!1527 = !DILocation(line: 440, column: 21, scope: !1496)
!1528 = !DILocation(line: 440, column: 28, scope: !1496, atomGroup: 9, atomRank: 3)
!1529 = !DILocation(line: 440, column: 15, scope: !1496, atomGroup: 9, atomRank: 2)
!1530 = !DILocation(line: 440, column: 13, scope: !1496, atomGroup: 9, atomRank: 1)
!1531 = !DILocation(line: 441, column: 5, scope: !1496)
!1532 = !DILocation(line: 442, column: 1, scope: !1482, atomGroup: 10, atomRank: 1)
!1533 = !DISubprogram(name: "BtlCharApi_GetMaxPower", scope: !530, file: !530, line: 54, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1534 = distinct !DISubprogram(name: "BtlAi_GetLowGaugeFactor", scope: !2, file: !2, line: 445, type: !1535, scopeLine: 445, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1537, keyInstructions: true)
!1535 = !DISubroutineType(types: !1536)
!1536 = !{!13, !486}
!1537 = !{!1538, !1539, !1540, !1541, !1542, !1543}
!1538 = !DILocalVariable(name: "ai", arg: 1, scope: !1534, file: !2, line: 445, type: !486)
!1539 = !DILocalVariable(name: "pct", scope: !1534, file: !2, line: 446, type: !13)
!1540 = !DILocalVariable(name: "prof", scope: !1534, file: !2, line: 447, type: !32)
!1541 = !DILocalVariable(name: "r", scope: !1534, file: !2, line: 448, type: !13)
!1542 = !DILocalVariable(name: "lo", scope: !1534, file: !2, line: 449, type: !10)
!1543 = !DILocalVariable(name: "hi", scope: !1534, file: !2, line: 450, type: !10)
!1544 = !DILocation(line: 0, scope: !1534)
!1545 = !DILocation(line: 446, column: 38, scope: !1534)
!1546 = !DILocation(line: 446, column: 20, scope: !1534)
!1547 = !DILocation(line: 446, column: 15, scope: !1534)
!1548 = !DILocation(line: 446, column: 45, scope: !1534)
!1549 = !DILocation(line: 446, column: 60, scope: !1534, atomGroup: 1, atomRank: 2)
!1550 = !DILocation(line: 447, column: 32, scope: !1534)
!1551 = !DILocation(line: 447, column: 40, scope: !1534)
!1552 = !DILocation(line: 447, column: 46, scope: !1534)
!1553 = !DILocation(line: 447, column: 58, scope: !1534)
!1554 = !DILocation(line: 447, column: 32, scope: !1534, atomGroup: 2, atomRank: 2)
!1555 = !DILocation(line: 452, column: 13, scope: !1556, atomGroup: 4, atomRank: 2)
!1556 = distinct !DILexicalBlock(scope: !1534, file: !2, line: 452, column: 9)
!1557 = !DILocation(line: 452, column: 13, scope: !1556, atomGroup: 4, atomRank: 1)
!1558 = !DILocation(line: 455, column: 20, scope: !1559, atomGroup: 7, atomRank: 2)
!1559 = distinct !DILexicalBlock(scope: !1556, file: !2, line: 455, column: 16)
!1560 = !DILocation(line: 455, column: 20, scope: !1559, atomGroup: 7, atomRank: 1)
!1561 = !DILocation(line: 0, scope: !1556)
!1562 = !DILocation(line: 461, column: 40, scope: !1534)
!1563 = !DILocation(line: 461, column: 17, scope: !1534)
!1564 = !DILocation(line: 461, column: 12, scope: !1534)
!1565 = !DILocation(line: 461, column: 55, scope: !1534, atomGroup: 11, atomRank: 2)
!1566 = !DILocation(line: 461, column: 5, scope: !1534, atomGroup: 11, atomRank: 1)
!1567 = !DILocation(line: 462, column: 1, scope: !1534, atomGroup: 12, atomRank: 1)
!1568 = distinct !DISubprogram(name: "BtlAi_GetPairRate", scope: !2, file: !2, line: 480, type: !1569, scopeLine: 480, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1572, keyInstructions: true)
!1569 = !DISubroutineType(types: !1570)
!1570 = !{!10, !486, !21, !10, !1571, !1571, !10}
!1571 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!1572 = !{!1573, !1574, !1575, !1576, !1577, !1578, !1579, !1581, !1582, !1583, !1586, !1588, !1590, !1592, !1594, !1596, !1598, !1600, !1602, !1604, !1606, !1608}
!1573 = !DILocalVariable(name: "ai", arg: 1, scope: !1568, file: !2, line: 480, type: !486)
!1574 = !DILocalVariable(name: "kind", arg: 2, scope: !1568, file: !2, line: 480, type: !21)
!1575 = !DILocalVariable(name: "off", arg: 3, scope: !1568, file: !2, line: 480, type: !10)
!1576 = !DILocalVariable(name: "base_lo", arg: 4, scope: !1568, file: !2, line: 480, type: !1571)
!1577 = !DILocalVariable(name: "base_hi", arg: 5, scope: !1568, file: !2, line: 480, type: !1571)
!1578 = !DILocalVariable(name: "byGauge", arg: 6, scope: !1568, file: !2, line: 480, type: !10)
!1579 = !DILocalVariable(name: "plan", scope: !1568, file: !2, line: 481, type: !1580)
!1580 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !354, size: 32)
!1581 = !DILocalVariable(name: "lo", scope: !1568, file: !2, line: 482, type: !10)
!1582 = !DILocalVariable(name: "hi", scope: !1568, file: !2, line: 483, type: !10)
!1583 = !DILocalVariable(name: "i", scope: !1584, file: !2, line: 495, type: !10)
!1584 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 494, column: 13)
!1585 = distinct !DILexicalBlock(scope: !1568, file: !2, line: 485, column: 19)
!1586 = !DILocalVariable(name: "i", scope: !1587, file: !2, line: 502, type: !10)
!1587 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 501, column: 13)
!1588 = !DILocalVariable(name: "i", scope: !1589, file: !2, line: 509, type: !10)
!1589 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 508, column: 13)
!1590 = !DILocalVariable(name: "i", scope: !1591, file: !2, line: 516, type: !10)
!1591 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 515, column: 13)
!1592 = !DILocalVariable(name: "i", scope: !1593, file: !2, line: 523, type: !10)
!1593 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 522, column: 13)
!1594 = !DILocalVariable(name: "i", scope: !1595, file: !2, line: 530, type: !10)
!1595 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 529, column: 13)
!1596 = !DILocalVariable(name: "i", scope: !1597, file: !2, line: 537, type: !10)
!1597 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 536, column: 13)
!1598 = !DILocalVariable(name: "i", scope: !1599, file: !2, line: 544, type: !10)
!1599 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 543, column: 13)
!1600 = !DILocalVariable(name: "i", scope: !1601, file: !2, line: 551, type: !10)
!1601 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 550, column: 14)
!1602 = !DILocalVariable(name: "i", scope: !1603, file: !2, line: 558, type: !10)
!1603 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 557, column: 14)
!1604 = !DILocalVariable(name: "i", scope: !1605, file: !2, line: 565, type: !10)
!1605 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 564, column: 14)
!1606 = !DILocalVariable(name: "i", scope: !1607, file: !2, line: 572, type: !10)
!1607 = distinct !DILexicalBlock(scope: !1585, file: !2, line: 571, column: 14)
!1608 = !DILocalVariable(name: "k", scope: !1609, file: !2, line: 585, type: !13)
!1609 = distinct !DILexicalBlock(scope: !1610, file: !2, line: 584, column: 41)
!1610 = distinct !DILexicalBlock(scope: !1568, file: !2, line: 584, column: 9)
!1611 = distinct !DIAssignID()
!1612 = !DILocation(line: 0, scope: !1568)
!1613 = distinct !DIAssignID()
!1614 = !DILocation(line: 481, column: 44, scope: !1568, atomGroup: 1, atomRank: 3)
!1615 = !DILocation(line: 481, column: 39, scope: !1568, atomGroup: 1, atomRank: 2)
!1616 = !DILocation(line: 482, column: 5, scope: !1568)
!1617 = distinct !DIAssignID()
!1618 = !DILocation(line: 483, column: 5, scope: !1568)
!1619 = distinct !DIAssignID()
!1620 = !DILocation(line: 485, column: 5, scope: !1568, atomGroup: 4, atomRank: 1)
!1621 = !DILocation(line: 487, column: 62, scope: !1585)
!1622 = !DILocation(line: 487, column: 62, scope: !1585, atomGroup: 5, atomRank: 3)
!1623 = !DILocation(line: 487, column: 14, scope: !1585, atomGroup: 5, atomRank: 2)
!1624 = !DILocation(line: 487, column: 12, scope: !1585, atomGroup: 5, atomRank: 1)
!1625 = distinct !DIAssignID()
!1626 = !DILocation(line: 488, column: 62, scope: !1585)
!1627 = distinct !DIAssignID()
!1628 = !DILocation(line: 489, column: 9, scope: !1585, atomGroup: 7, atomRank: 1)
!1629 = !DILocation(line: 491, column: 62, scope: !1585)
!1630 = !DILocation(line: 491, column: 62, scope: !1585, atomGroup: 8, atomRank: 3)
!1631 = !DILocation(line: 491, column: 14, scope: !1585, atomGroup: 8, atomRank: 2)
!1632 = !DILocation(line: 491, column: 12, scope: !1585, atomGroup: 8, atomRank: 1)
!1633 = distinct !DIAssignID()
!1634 = !DILocation(line: 492, column: 62, scope: !1585)
!1635 = !DILocation(line: 493, column: 9, scope: !1585, atomGroup: 10, atomRank: 1)
!1636 = !DILocation(line: 495, column: 21, scope: !1584, atomGroup: 11, atomRank: 2)
!1637 = !DILocation(line: 0, scope: !1584)
!1638 = !DILocation(line: 497, column: 60, scope: !1584)
!1639 = !DILocation(line: 497, column: 60, scope: !1584, atomGroup: 12, atomRank: 3)
!1640 = !DILocation(line: 497, column: 14, scope: !1584, atomGroup: 12, atomRank: 2)
!1641 = !DILocation(line: 497, column: 12, scope: !1584, atomGroup: 12, atomRank: 1)
!1642 = distinct !DIAssignID()
!1643 = !DILocation(line: 498, column: 60, scope: !1584)
!1644 = !DILocation(line: 502, column: 21, scope: !1587, atomGroup: 15, atomRank: 2)
!1645 = !DILocation(line: 0, scope: !1587)
!1646 = !DILocation(line: 504, column: 60, scope: !1587)
!1647 = !DILocation(line: 504, column: 60, scope: !1587, atomGroup: 16, atomRank: 3)
!1648 = !DILocation(line: 504, column: 14, scope: !1587, atomGroup: 16, atomRank: 2)
!1649 = !DILocation(line: 504, column: 12, scope: !1587, atomGroup: 16, atomRank: 1)
!1650 = distinct !DIAssignID()
!1651 = !DILocation(line: 505, column: 60, scope: !1587)
!1652 = !DILocation(line: 509, column: 21, scope: !1589, atomGroup: 19, atomRank: 2)
!1653 = !DILocation(line: 0, scope: !1589)
!1654 = !DILocation(line: 511, column: 60, scope: !1589)
!1655 = !DILocation(line: 511, column: 60, scope: !1589, atomGroup: 20, atomRank: 3)
!1656 = !DILocation(line: 511, column: 14, scope: !1589, atomGroup: 20, atomRank: 2)
!1657 = !DILocation(line: 511, column: 12, scope: !1589, atomGroup: 20, atomRank: 1)
!1658 = distinct !DIAssignID()
!1659 = !DILocation(line: 512, column: 60, scope: !1589)
!1660 = !DILocation(line: 516, column: 21, scope: !1591, atomGroup: 23, atomRank: 2)
!1661 = !DILocation(line: 0, scope: !1591)
!1662 = !DILocation(line: 518, column: 60, scope: !1591)
!1663 = !DILocation(line: 518, column: 60, scope: !1591, atomGroup: 24, atomRank: 3)
!1664 = !DILocation(line: 518, column: 14, scope: !1591, atomGroup: 24, atomRank: 2)
!1665 = !DILocation(line: 518, column: 12, scope: !1591, atomGroup: 24, atomRank: 1)
!1666 = distinct !DIAssignID()
!1667 = !DILocation(line: 519, column: 60, scope: !1591)
!1668 = !DILocation(line: 523, column: 21, scope: !1593, atomGroup: 27, atomRank: 2)
!1669 = !DILocation(line: 0, scope: !1593)
!1670 = !DILocation(line: 525, column: 60, scope: !1593)
!1671 = !DILocation(line: 525, column: 60, scope: !1593, atomGroup: 28, atomRank: 3)
!1672 = !DILocation(line: 525, column: 14, scope: !1593, atomGroup: 28, atomRank: 2)
!1673 = !DILocation(line: 525, column: 12, scope: !1593, atomGroup: 28, atomRank: 1)
!1674 = distinct !DIAssignID()
!1675 = !DILocation(line: 526, column: 60, scope: !1593)
!1676 = !DILocation(line: 530, column: 21, scope: !1595, atomGroup: 31, atomRank: 2)
!1677 = !DILocation(line: 0, scope: !1595)
!1678 = !DILocation(line: 532, column: 60, scope: !1595)
!1679 = !DILocation(line: 532, column: 60, scope: !1595, atomGroup: 32, atomRank: 3)
!1680 = !DILocation(line: 532, column: 14, scope: !1595, atomGroup: 32, atomRank: 2)
!1681 = !DILocation(line: 532, column: 12, scope: !1595, atomGroup: 32, atomRank: 1)
!1682 = distinct !DIAssignID()
!1683 = !DILocation(line: 533, column: 60, scope: !1595)
!1684 = !DILocation(line: 537, column: 21, scope: !1597, atomGroup: 35, atomRank: 2)
!1685 = !DILocation(line: 0, scope: !1597)
!1686 = !DILocation(line: 539, column: 60, scope: !1597)
!1687 = !DILocation(line: 539, column: 60, scope: !1597, atomGroup: 36, atomRank: 3)
!1688 = !DILocation(line: 539, column: 14, scope: !1597, atomGroup: 36, atomRank: 2)
!1689 = !DILocation(line: 539, column: 12, scope: !1597, atomGroup: 36, atomRank: 1)
!1690 = distinct !DIAssignID()
!1691 = !DILocation(line: 540, column: 60, scope: !1597)
!1692 = !DILocation(line: 544, column: 21, scope: !1599, atomGroup: 39, atomRank: 2)
!1693 = !DILocation(line: 0, scope: !1599)
!1694 = !DILocation(line: 546, column: 60, scope: !1599)
!1695 = !DILocation(line: 546, column: 60, scope: !1599, atomGroup: 40, atomRank: 3)
!1696 = !DILocation(line: 546, column: 14, scope: !1599, atomGroup: 40, atomRank: 2)
!1697 = !DILocation(line: 546, column: 12, scope: !1599, atomGroup: 40, atomRank: 1)
!1698 = distinct !DIAssignID()
!1699 = !DILocation(line: 547, column: 60, scope: !1599)
!1700 = !DILocation(line: 551, column: 21, scope: !1601, atomGroup: 43, atomRank: 2)
!1701 = !DILocation(line: 0, scope: !1601)
!1702 = !DILocation(line: 553, column: 60, scope: !1601)
!1703 = !DILocation(line: 553, column: 60, scope: !1601, atomGroup: 44, atomRank: 3)
!1704 = !DILocation(line: 553, column: 14, scope: !1601, atomGroup: 44, atomRank: 2)
!1705 = !DILocation(line: 553, column: 12, scope: !1601, atomGroup: 44, atomRank: 1)
!1706 = distinct !DIAssignID()
!1707 = !DILocation(line: 554, column: 60, scope: !1601)
!1708 = !DILocation(line: 558, column: 21, scope: !1603, atomGroup: 47, atomRank: 2)
!1709 = !DILocation(line: 0, scope: !1603)
!1710 = !DILocation(line: 560, column: 60, scope: !1603)
!1711 = !DILocation(line: 560, column: 60, scope: !1603, atomGroup: 48, atomRank: 3)
!1712 = !DILocation(line: 560, column: 14, scope: !1603, atomGroup: 48, atomRank: 2)
!1713 = !DILocation(line: 560, column: 12, scope: !1603, atomGroup: 48, atomRank: 1)
!1714 = distinct !DIAssignID()
!1715 = !DILocation(line: 561, column: 60, scope: !1603)
!1716 = !DILocation(line: 565, column: 21, scope: !1605, atomGroup: 51, atomRank: 2)
!1717 = !DILocation(line: 0, scope: !1605)
!1718 = !DILocation(line: 567, column: 60, scope: !1605)
!1719 = !DILocation(line: 567, column: 60, scope: !1605, atomGroup: 52, atomRank: 3)
!1720 = !DILocation(line: 567, column: 14, scope: !1605, atomGroup: 52, atomRank: 2)
!1721 = !DILocation(line: 567, column: 12, scope: !1605, atomGroup: 52, atomRank: 1)
!1722 = distinct !DIAssignID()
!1723 = !DILocation(line: 568, column: 60, scope: !1605)
!1724 = !DILocation(line: 572, column: 21, scope: !1607, atomGroup: 55, atomRank: 2)
!1725 = !DILocation(line: 0, scope: !1607)
!1726 = !DILocation(line: 574, column: 60, scope: !1607)
!1727 = !DILocation(line: 574, column: 60, scope: !1607, atomGroup: 56, atomRank: 3)
!1728 = !DILocation(line: 574, column: 14, scope: !1607, atomGroup: 56, atomRank: 2)
!1729 = !DILocation(line: 574, column: 12, scope: !1607, atomGroup: 56, atomRank: 1)
!1730 = distinct !DIAssignID()
!1731 = !DILocation(line: 575, column: 60, scope: !1607)
!1732 = !DILocation(line: 0, scope: !1585)
!1733 = !DILocation(line: 581, column: 17, scope: !1734, atomGroup: 60, atomRank: 2)
!1734 = distinct !DILexicalBlock(scope: !1568, file: !2, line: 581, column: 9)
!1735 = !DILocation(line: 581, column: 17, scope: !1734, atomGroup: 60, atomRank: 1)
!1736 = !DILocation(line: 582, column: 9, scope: !1737)
!1737 = distinct !DILexicalBlock(scope: !1734, file: !2, line: 581, column: 23)
!1738 = !DILocation(line: 583, column: 5, scope: !1737)
!1739 = !DILocation(line: 584, column: 26, scope: !1610)
!1740 = !DILocation(line: 584, column: 9, scope: !1610)
!1741 = !DILocation(line: 584, column: 32, scope: !1610, atomGroup: 61, atomRank: 2)
!1742 = !DILocation(line: 584, column: 32, scope: !1610, atomGroup: 61, atomRank: 1)
!1743 = !DILocation(line: 590, column: 42, scope: !1568)
!1744 = !DILocation(line: 590, column: 46, scope: !1568)
!1745 = !DILocation(line: 585, column: 17, scope: !1609, atomGroup: 62, atomRank: 2)
!1746 = !DILocation(line: 0, scope: !1609)
!1747 = !DILocation(line: 587, column: 25, scope: !1609)
!1748 = !DILocation(line: 587, column: 20, scope: !1609)
!1749 = !DILocation(line: 587, column: 28, scope: !1609, atomGroup: 63, atomRank: 3)
!1750 = !DILocation(line: 587, column: 14, scope: !1609, atomGroup: 63, atomRank: 2)
!1751 = distinct !DIAssignID()
!1752 = !DILocation(line: 588, column: 25, scope: !1609)
!1753 = !DILocation(line: 588, column: 20, scope: !1609)
!1754 = !DILocation(line: 588, column: 28, scope: !1609, atomGroup: 64, atomRank: 3)
!1755 = !DILocation(line: 588, column: 14, scope: !1609, atomGroup: 64, atomRank: 2)
!1756 = distinct !DIAssignID()
!1757 = !DILocation(line: 589, column: 5, scope: !1609)
!1758 = !DILocation(line: 590, column: 35, scope: !1568)
!1759 = !DILocation(line: 590, column: 12, scope: !1568, atomGroup: 65, atomRank: 2)
!1760 = !DILocation(line: 590, column: 5, scope: !1568, atomGroup: 65, atomRank: 1)
!1761 = !DILocation(line: 591, column: 1, scope: !1568)
!1762 = !DILocation(line: 591, column: 1, scope: !1568, atomGroup: 66, atomRank: 1)
!1763 = distinct !DISubprogram(name: "BtlAi_GetQuadRate", scope: !2, file: !2, line: 594, type: !1569, scopeLine: 594, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1764, keyInstructions: true)
!1764 = !{!1765, !1766, !1767, !1768, !1769, !1770, !1771, !1772, !1773, !1776, !1778, !1780, !1782, !1784, !1786, !1788, !1790, !1792}
!1765 = !DILocalVariable(name: "ai", arg: 1, scope: !1763, file: !2, line: 594, type: !486)
!1766 = !DILocalVariable(name: "kind", arg: 2, scope: !1763, file: !2, line: 594, type: !21)
!1767 = !DILocalVariable(name: "off", arg: 3, scope: !1763, file: !2, line: 594, type: !10)
!1768 = !DILocalVariable(name: "base_lo", arg: 4, scope: !1763, file: !2, line: 594, type: !1571)
!1769 = !DILocalVariable(name: "base_hi", arg: 5, scope: !1763, file: !2, line: 594, type: !1571)
!1770 = !DILocalVariable(name: "byGauge", arg: 6, scope: !1763, file: !2, line: 594, type: !10)
!1771 = !DILocalVariable(name: "lo", scope: !1763, file: !2, line: 595, type: !10)
!1772 = !DILocalVariable(name: "hi", scope: !1763, file: !2, line: 596, type: !10)
!1773 = !DILocalVariable(name: "i", scope: !1774, file: !2, line: 616, type: !10)
!1774 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 615, column: 13)
!1775 = distinct !DILexicalBlock(scope: !1763, file: !2, line: 598, column: 19)
!1776 = !DILocalVariable(name: "i", scope: !1777, file: !2, line: 623, type: !10)
!1777 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 622, column: 13)
!1778 = !DILocalVariable(name: "i", scope: !1779, file: !2, line: 630, type: !10)
!1779 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 629, column: 13)
!1780 = !DILocalVariable(name: "i", scope: !1781, file: !2, line: 637, type: !10)
!1781 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 636, column: 13)
!1782 = !DILocalVariable(name: "i", scope: !1783, file: !2, line: 644, type: !10)
!1783 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 643, column: 13)
!1784 = !DILocalVariable(name: "i", scope: !1785, file: !2, line: 651, type: !10)
!1785 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 650, column: 13)
!1786 = !DILocalVariable(name: "i", scope: !1787, file: !2, line: 658, type: !10)
!1787 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 657, column: 14)
!1788 = !DILocalVariable(name: "i", scope: !1789, file: !2, line: 665, type: !10)
!1789 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 664, column: 14)
!1790 = !DILocalVariable(name: "i", scope: !1791, file: !2, line: 672, type: !10)
!1791 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 671, column: 14)
!1792 = !DILocalVariable(name: "i", scope: !1793, file: !2, line: 679, type: !10)
!1793 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 678, column: 14)
!1794 = distinct !DIAssignID()
!1795 = !DILocation(line: 0, scope: !1763)
!1796 = distinct !DIAssignID()
!1797 = !DILocation(line: 595, column: 5, scope: !1763)
!1798 = distinct !DIAssignID()
!1799 = !DILocation(line: 596, column: 5, scope: !1763)
!1800 = distinct !DIAssignID()
!1801 = !DILocation(line: 598, column: 5, scope: !1763, atomGroup: 3, atomRank: 1)
!1802 = !DILocation(line: 600, column: 62, scope: !1775)
!1803 = !DILocation(line: 600, column: 62, scope: !1775, atomGroup: 4, atomRank: 3)
!1804 = !DILocation(line: 600, column: 14, scope: !1775, atomGroup: 4, atomRank: 2)
!1805 = !DILocation(line: 600, column: 12, scope: !1775, atomGroup: 4, atomRank: 1)
!1806 = distinct !DIAssignID()
!1807 = !DILocation(line: 601, column: 62, scope: !1775)
!1808 = distinct !DIAssignID()
!1809 = !DILocation(line: 602, column: 9, scope: !1775, atomGroup: 6, atomRank: 1)
!1810 = !DILocation(line: 604, column: 62, scope: !1775)
!1811 = !DILocation(line: 604, column: 62, scope: !1775, atomGroup: 7, atomRank: 3)
!1812 = !DILocation(line: 604, column: 14, scope: !1775, atomGroup: 7, atomRank: 2)
!1813 = !DILocation(line: 604, column: 12, scope: !1775, atomGroup: 7, atomRank: 1)
!1814 = distinct !DIAssignID()
!1815 = !DILocation(line: 605, column: 62, scope: !1775)
!1816 = !DILocation(line: 606, column: 9, scope: !1775, atomGroup: 9, atomRank: 1)
!1817 = !DILocation(line: 608, column: 62, scope: !1775)
!1818 = !DILocation(line: 608, column: 62, scope: !1775, atomGroup: 10, atomRank: 3)
!1819 = !DILocation(line: 608, column: 14, scope: !1775, atomGroup: 10, atomRank: 2)
!1820 = !DILocation(line: 608, column: 12, scope: !1775, atomGroup: 10, atomRank: 1)
!1821 = distinct !DIAssignID()
!1822 = !DILocation(line: 609, column: 62, scope: !1775)
!1823 = !DILocation(line: 610, column: 9, scope: !1775, atomGroup: 12, atomRank: 1)
!1824 = !DILocation(line: 612, column: 62, scope: !1775)
!1825 = !DILocation(line: 612, column: 62, scope: !1775, atomGroup: 13, atomRank: 3)
!1826 = !DILocation(line: 612, column: 14, scope: !1775, atomGroup: 13, atomRank: 2)
!1827 = !DILocation(line: 612, column: 12, scope: !1775, atomGroup: 13, atomRank: 1)
!1828 = distinct !DIAssignID()
!1829 = !DILocation(line: 613, column: 62, scope: !1775)
!1830 = !DILocation(line: 614, column: 9, scope: !1775, atomGroup: 15, atomRank: 1)
!1831 = !DILocation(line: 616, column: 21, scope: !1774, atomGroup: 16, atomRank: 2)
!1832 = !DILocation(line: 0, scope: !1774)
!1833 = !DILocation(line: 618, column: 60, scope: !1774)
!1834 = !DILocation(line: 618, column: 60, scope: !1774, atomGroup: 17, atomRank: 3)
!1835 = !DILocation(line: 618, column: 14, scope: !1774, atomGroup: 17, atomRank: 2)
!1836 = !DILocation(line: 618, column: 12, scope: !1774, atomGroup: 17, atomRank: 1)
!1837 = distinct !DIAssignID()
!1838 = !DILocation(line: 619, column: 60, scope: !1774)
!1839 = !DILocation(line: 623, column: 21, scope: !1777, atomGroup: 20, atomRank: 2)
!1840 = !DILocation(line: 0, scope: !1777)
!1841 = !DILocation(line: 625, column: 60, scope: !1777)
!1842 = !DILocation(line: 625, column: 60, scope: !1777, atomGroup: 21, atomRank: 3)
!1843 = !DILocation(line: 625, column: 14, scope: !1777, atomGroup: 21, atomRank: 2)
!1844 = !DILocation(line: 625, column: 12, scope: !1777, atomGroup: 21, atomRank: 1)
!1845 = distinct !DIAssignID()
!1846 = !DILocation(line: 626, column: 60, scope: !1777)
!1847 = !DILocation(line: 630, column: 21, scope: !1779, atomGroup: 24, atomRank: 2)
!1848 = !DILocation(line: 0, scope: !1779)
!1849 = !DILocation(line: 632, column: 60, scope: !1779)
!1850 = !DILocation(line: 632, column: 60, scope: !1779, atomGroup: 25, atomRank: 3)
!1851 = !DILocation(line: 632, column: 14, scope: !1779, atomGroup: 25, atomRank: 2)
!1852 = !DILocation(line: 632, column: 12, scope: !1779, atomGroup: 25, atomRank: 1)
!1853 = distinct !DIAssignID()
!1854 = !DILocation(line: 633, column: 60, scope: !1779)
!1855 = !DILocation(line: 637, column: 21, scope: !1781, atomGroup: 28, atomRank: 2)
!1856 = !DILocation(line: 0, scope: !1781)
!1857 = !DILocation(line: 639, column: 60, scope: !1781)
!1858 = !DILocation(line: 639, column: 60, scope: !1781, atomGroup: 29, atomRank: 3)
!1859 = !DILocation(line: 639, column: 14, scope: !1781, atomGroup: 29, atomRank: 2)
!1860 = !DILocation(line: 639, column: 12, scope: !1781, atomGroup: 29, atomRank: 1)
!1861 = distinct !DIAssignID()
!1862 = !DILocation(line: 640, column: 60, scope: !1781)
!1863 = !DILocation(line: 644, column: 21, scope: !1783, atomGroup: 32, atomRank: 2)
!1864 = !DILocation(line: 0, scope: !1783)
!1865 = !DILocation(line: 646, column: 60, scope: !1783)
!1866 = !DILocation(line: 646, column: 60, scope: !1783, atomGroup: 33, atomRank: 3)
!1867 = !DILocation(line: 646, column: 14, scope: !1783, atomGroup: 33, atomRank: 2)
!1868 = !DILocation(line: 646, column: 12, scope: !1783, atomGroup: 33, atomRank: 1)
!1869 = distinct !DIAssignID()
!1870 = !DILocation(line: 647, column: 60, scope: !1783)
!1871 = !DILocation(line: 651, column: 21, scope: !1785, atomGroup: 36, atomRank: 2)
!1872 = !DILocation(line: 0, scope: !1785)
!1873 = !DILocation(line: 653, column: 60, scope: !1785)
!1874 = !DILocation(line: 653, column: 60, scope: !1785, atomGroup: 37, atomRank: 3)
!1875 = !DILocation(line: 653, column: 14, scope: !1785, atomGroup: 37, atomRank: 2)
!1876 = !DILocation(line: 653, column: 12, scope: !1785, atomGroup: 37, atomRank: 1)
!1877 = distinct !DIAssignID()
!1878 = !DILocation(line: 654, column: 60, scope: !1785)
!1879 = !DILocation(line: 658, column: 21, scope: !1787, atomGroup: 40, atomRank: 2)
!1880 = !DILocation(line: 0, scope: !1787)
!1881 = !DILocation(line: 660, column: 60, scope: !1787)
!1882 = !DILocation(line: 660, column: 60, scope: !1787, atomGroup: 41, atomRank: 3)
!1883 = !DILocation(line: 660, column: 14, scope: !1787, atomGroup: 41, atomRank: 2)
!1884 = !DILocation(line: 660, column: 12, scope: !1787, atomGroup: 41, atomRank: 1)
!1885 = distinct !DIAssignID()
!1886 = !DILocation(line: 661, column: 60, scope: !1787)
!1887 = !DILocation(line: 665, column: 21, scope: !1789, atomGroup: 44, atomRank: 2)
!1888 = !DILocation(line: 0, scope: !1789)
!1889 = !DILocation(line: 667, column: 60, scope: !1789)
!1890 = !DILocation(line: 667, column: 60, scope: !1789, atomGroup: 45, atomRank: 3)
!1891 = !DILocation(line: 667, column: 14, scope: !1789, atomGroup: 45, atomRank: 2)
!1892 = !DILocation(line: 667, column: 12, scope: !1789, atomGroup: 45, atomRank: 1)
!1893 = distinct !DIAssignID()
!1894 = !DILocation(line: 668, column: 60, scope: !1789)
!1895 = !DILocation(line: 672, column: 21, scope: !1791, atomGroup: 48, atomRank: 2)
!1896 = !DILocation(line: 0, scope: !1791)
!1897 = !DILocation(line: 674, column: 60, scope: !1791)
!1898 = !DILocation(line: 674, column: 60, scope: !1791, atomGroup: 49, atomRank: 3)
!1899 = !DILocation(line: 674, column: 14, scope: !1791, atomGroup: 49, atomRank: 2)
!1900 = !DILocation(line: 674, column: 12, scope: !1791, atomGroup: 49, atomRank: 1)
!1901 = distinct !DIAssignID()
!1902 = !DILocation(line: 675, column: 60, scope: !1791)
!1903 = !DILocation(line: 679, column: 21, scope: !1793, atomGroup: 52, atomRank: 2)
!1904 = !DILocation(line: 0, scope: !1793)
!1905 = !DILocation(line: 681, column: 60, scope: !1793)
!1906 = !DILocation(line: 681, column: 60, scope: !1793, atomGroup: 53, atomRank: 3)
!1907 = !DILocation(line: 681, column: 14, scope: !1793, atomGroup: 53, atomRank: 2)
!1908 = !DILocation(line: 681, column: 12, scope: !1793, atomGroup: 53, atomRank: 1)
!1909 = distinct !DIAssignID()
!1910 = !DILocation(line: 682, column: 60, scope: !1793)
!1911 = !DILocation(line: 0, scope: !1775)
!1912 = !DILocation(line: 688, column: 17, scope: !1913, atomGroup: 57, atomRank: 2)
!1913 = distinct !DILexicalBlock(scope: !1763, file: !2, line: 688, column: 9)
!1914 = !DILocation(line: 688, column: 17, scope: !1913, atomGroup: 57, atomRank: 1)
!1915 = !DILocation(line: 689, column: 9, scope: !1916)
!1916 = distinct !DILexicalBlock(scope: !1913, file: !2, line: 688, column: 23)
!1917 = !DILocation(line: 691, column: 42, scope: !1763)
!1918 = !DILocation(line: 691, column: 46, scope: !1763)
!1919 = !DILocation(line: 690, column: 5, scope: !1916)
!1920 = !DILocation(line: 691, column: 35, scope: !1763)
!1921 = !DILocation(line: 691, column: 12, scope: !1763, atomGroup: 58, atomRank: 2)
!1922 = !DILocation(line: 691, column: 5, scope: !1763, atomGroup: 58, atomRank: 1)
!1923 = !DILocation(line: 692, column: 1, scope: !1763)
!1924 = !DILocation(line: 692, column: 1, scope: !1763, atomGroup: 59, atomRank: 1)
!1925 = distinct !DISubprogram(name: "AiThink_GetSubRate", scope: !2, file: !2, line: 788, type: !1926, scopeLine: 788, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1928, keyInstructions: true)
!1926 = !DISubroutineType(types: !1927)
!1927 = !{!10, !473, !10, !1571, !1571}
!1928 = !{!1929, !1930, !1931, !1932, !1933, !1934, !1935}
!1929 = !DILocalVariable(name: "ai", arg: 1, scope: !1925, file: !2, line: 788, type: !473)
!1930 = !DILocalVariable(name: "col", arg: 2, scope: !1925, file: !2, line: 788, type: !10)
!1931 = !DILocalVariable(name: "base_lo", arg: 3, scope: !1925, file: !2, line: 788, type: !1571)
!1932 = !DILocalVariable(name: "base_hi", arg: 4, scope: !1925, file: !2, line: 788, type: !1571)
!1933 = !DILocalVariable(name: "lo", scope: !1925, file: !2, line: 789, type: !10)
!1934 = !DILocalVariable(name: "hi", scope: !1925, file: !2, line: 790, type: !10)
!1935 = !DILocalVariable(name: "i", scope: !1925, file: !2, line: 791, type: !10)
!1936 = !DILocation(line: 0, scope: !1925)
!1937 = !DILocation(line: 793, column: 22, scope: !1925)
!1938 = !DILocation(line: 793, column: 22, scope: !1925, atomGroup: 1, atomRank: 2)
!1939 = !DILocation(line: 793, column: 5, scope: !1925, atomGroup: 1, atomRank: 1)
!1940 = !DILocation(line: 799, column: 26, scope: !1941)
!1941 = distinct !DILexicalBlock(scope: !1925, file: !2, line: 793, column: 27)
!1942 = !DILocation(line: 801, column: 9, scope: !1941, atomGroup: 7, atomRank: 1)
!1943 = !DILocation(line: 803, column: 17, scope: !1941, atomGroup: 8, atomRank: 2)
!1944 = !DILocation(line: 806, column: 9, scope: !1941, atomGroup: 11, atomRank: 1)
!1945 = !DILocation(line: 809, column: 24, scope: !1941)
!1946 = !DILocation(line: 811, column: 9, scope: !1941, atomGroup: 15, atomRank: 1)
!1947 = !DILocation(line: 813, column: 17, scope: !1941, atomGroup: 16, atomRank: 2)
!1948 = !DILocation(line: 816, column: 9, scope: !1941, atomGroup: 19, atomRank: 1)
!1949 = !DILocation(line: 819, column: 24, scope: !1941)
!1950 = !DILocation(line: 821, column: 9, scope: !1941, atomGroup: 23, atomRank: 1)
!1951 = !DILocation(line: 823, column: 17, scope: !1941, atomGroup: 24, atomRank: 2)
!1952 = !DILocation(line: 826, column: 9, scope: !1941, atomGroup: 27, atomRank: 1)
!1953 = !DILocation(line: 829, column: 24, scope: !1941)
!1954 = !DILocation(line: 831, column: 9, scope: !1941, atomGroup: 31, atomRank: 1)
!1955 = !DILocation(line: 833, column: 17, scope: !1941, atomGroup: 32, atomRank: 2)
!1956 = !DILocation(line: 836, column: 9, scope: !1941, atomGroup: 35, atomRank: 1)
!1957 = !DILocation(line: 839, column: 24, scope: !1941)
!1958 = !DILocation(line: 841, column: 9, scope: !1941, atomGroup: 39, atomRank: 1)
!1959 = !DILocation(line: 843, column: 17, scope: !1941, atomGroup: 40, atomRank: 2)
!1960 = !DILocation(line: 846, column: 9, scope: !1941, atomGroup: 43, atomRank: 1)
!1961 = !DILocation(line: 849, column: 24, scope: !1941)
!1962 = !DILocation(line: 851, column: 9, scope: !1941, atomGroup: 47, atomRank: 1)
!1963 = !DILocation(line: 853, column: 17, scope: !1941, atomGroup: 48, atomRank: 2)
!1964 = !DILocation(line: 856, column: 9, scope: !1941, atomGroup: 51, atomRank: 1)
!1965 = !DILocation(line: 859, column: 24, scope: !1941)
!1966 = !DILocation(line: 861, column: 9, scope: !1941, atomGroup: 55, atomRank: 1)
!1967 = !DILocation(line: 863, column: 17, scope: !1941, atomGroup: 56, atomRank: 2)
!1968 = !DILocation(line: 866, column: 9, scope: !1941, atomGroup: 59, atomRank: 1)
!1969 = !DILocation(line: 869, column: 24, scope: !1941)
!1970 = !DILocation(line: 871, column: 9, scope: !1941, atomGroup: 63, atomRank: 1)
!1971 = !DILocation(line: 873, column: 17, scope: !1941, atomGroup: 64, atomRank: 2)
!1972 = !DILocation(line: 876, column: 9, scope: !1941, atomGroup: 67, atomRank: 1)
!1973 = !DILocation(line: 879, column: 24, scope: !1941)
!1974 = !DILocation(line: 881, column: 9, scope: !1941, atomGroup: 71, atomRank: 1)
!1975 = !DILocation(line: 883, column: 17, scope: !1941, atomGroup: 72, atomRank: 2)
!1976 = !DILocation(line: 886, column: 9, scope: !1941, atomGroup: 75, atomRank: 1)
!1977 = !DILocation(line: 889, column: 24, scope: !1941)
!1978 = !DILocation(line: 891, column: 9, scope: !1941, atomGroup: 79, atomRank: 1)
!1979 = !DILocation(line: 0, scope: !1941)
!1980 = !DILocation(line: 895, column: 35, scope: !1925)
!1981 = !DILocation(line: 895, column: 12, scope: !1925, atomGroup: 81, atomRank: 2)
!1982 = !DILocation(line: 895, column: 5, scope: !1925, atomGroup: 81, atomRank: 1)
!1983 = !DILocation(line: 896, column: 1, scope: !1925, atomGroup: 82, atomRank: 1)
!1984 = distinct !DISubprogram(name: "AiThink_GetSubRate4", scope: !2, file: !2, line: 899, type: !1926, scopeLine: 899, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1985, keyInstructions: true)
!1985 = !{!1986, !1987, !1988, !1989, !1990, !1991, !1992}
!1986 = !DILocalVariable(name: "ai", arg: 1, scope: !1984, file: !2, line: 899, type: !473)
!1987 = !DILocalVariable(name: "col", arg: 2, scope: !1984, file: !2, line: 899, type: !10)
!1988 = !DILocalVariable(name: "base_lo", arg: 3, scope: !1984, file: !2, line: 899, type: !1571)
!1989 = !DILocalVariable(name: "base_hi", arg: 4, scope: !1984, file: !2, line: 899, type: !1571)
!1990 = !DILocalVariable(name: "lo", scope: !1984, file: !2, line: 900, type: !10)
!1991 = !DILocalVariable(name: "hi", scope: !1984, file: !2, line: 901, type: !10)
!1992 = !DILocalVariable(name: "i", scope: !1984, file: !2, line: 902, type: !10)
!1993 = !DILocation(line: 0, scope: !1984)
!1994 = !DILocation(line: 904, column: 22, scope: !1984)
!1995 = !DILocation(line: 904, column: 22, scope: !1984, atomGroup: 1, atomRank: 2)
!1996 = !DILocation(line: 904, column: 5, scope: !1984, atomGroup: 1, atomRank: 1)
!1997 = !DILocation(line: 910, column: 26, scope: !1998)
!1998 = distinct !DILexicalBlock(scope: !1984, file: !2, line: 904, column: 27)
!1999 = !DILocation(line: 912, column: 9, scope: !1998, atomGroup: 7, atomRank: 1)
!2000 = !DILocation(line: 914, column: 17, scope: !1998, atomGroup: 8, atomRank: 2)
!2001 = !DILocation(line: 917, column: 9, scope: !1998, atomGroup: 11, atomRank: 1)
!2002 = !DILocation(line: 920, column: 24, scope: !1998)
!2003 = !DILocation(line: 922, column: 9, scope: !1998, atomGroup: 15, atomRank: 1)
!2004 = !DILocation(line: 0, scope: !1998)
!2005 = !DILocation(line: 926, column: 35, scope: !1984)
!2006 = !DILocation(line: 926, column: 12, scope: !1984, atomGroup: 17, atomRank: 2)
!2007 = !DILocation(line: 926, column: 5, scope: !1984, atomGroup: 17, atomRank: 1)
!2008 = !DILocation(line: 927, column: 1, scope: !1984, atomGroup: 18, atomRank: 1)
!2009 = distinct !DISubprogram(name: "AiThink_FindBasicColumn", scope: !2, file: !2, line: 930, type: !426, scopeLine: 930, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2010, keyInstructions: true)
!2010 = !{!2011, !2012, !2013, !2014}
!2011 = !DILocalVariable(name: "cls", arg: 1, scope: !2009, file: !2, line: 930, type: !10)
!2012 = !DILocalVariable(name: "code", arg: 2, scope: !2009, file: !2, line: 930, type: !10)
!2013 = !DILocalVariable(name: "p", scope: !2009, file: !2, line: 931, type: !32)
!2014 = !DILocalVariable(name: "i", scope: !2009, file: !2, line: 932, type: !10)
!2015 = !DILocation(line: 0, scope: !2009)
!2016 = !DILocation(line: 934, column: 13, scope: !2017, atomGroup: 1, atomRank: 2)
!2017 = distinct !DILexicalBlock(scope: !2009, file: !2, line: 934, column: 9)
!2018 = !DILocation(line: 934, column: 13, scope: !2017, atomGroup: 1, atomRank: 1)
!2019 = !DILocation(line: 938, column: 14, scope: !2020, atomGroup: 4, atomRank: 2)
!2020 = distinct !DILexicalBlock(scope: !2009, file: !2, line: 938, column: 9)
!2021 = !DILocation(line: 938, column: 14, scope: !2020, atomGroup: 4, atomRank: 1)
!2022 = !DILocation(line: 937, column: 25, scope: !2009)
!2023 = !DILocation(line: 937, column: 10, scope: !2009)
!2024 = !DILocation(line: 937, column: 10, scope: !2009, atomGroup: 3, atomRank: 3)
!2025 = !DILocation(line: 937, column: 9, scope: !2009, atomGroup: 3, atomRank: 2)
!2026 = !DILocation(line: 942, column: 21, scope: !2027)
!2027 = distinct !DILexicalBlock(scope: !2028, file: !2, line: 942, column: 13)
!2028 = distinct !DILexicalBlock(scope: !2029, file: !2, line: 941, column: 29)
!2029 = distinct !DILexicalBlock(scope: !2009, file: !2, line: 941, column: 5)
!2030 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 10, atomRank: 2)
!2031 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 10, atomRank: 1)
!2032 = !DILocation(line: 942, column: 23, scope: !2027, atomGroup: 9, atomRank: 2)
!2033 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 97, atomRank: 2)
!2034 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 97, atomRank: 1)
!2035 = !DILocation(line: 942, column: 23, scope: !2027, atomGroup: 98, atomRank: 2)
!2036 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 102, atomRank: 2)
!2037 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 102, atomRank: 1)
!2038 = !DILocation(line: 942, column: 23, scope: !2027, atomGroup: 103, atomRank: 2)
!2039 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 107, atomRank: 2)
!2040 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 107, atomRank: 1)
!2041 = !DILocation(line: 942, column: 23, scope: !2027, atomGroup: 108, atomRank: 2)
!2042 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 112, atomRank: 2)
!2043 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 112, atomRank: 1)
!2044 = !DILocation(line: 942, column: 23, scope: !2027, atomGroup: 113, atomRank: 2)
!2045 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 117, atomRank: 2)
!2046 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 117, atomRank: 1)
!2047 = !DILocation(line: 942, column: 23, scope: !2027, atomGroup: 118, atomRank: 2)
!2048 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 122, atomRank: 2)
!2049 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 122, atomRank: 1)
!2050 = !DILocation(line: 942, column: 23, scope: !2027, atomGroup: 123, atomRank: 2)
!2051 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 127, atomRank: 2)
!2052 = !DILocation(line: 942, column: 18, scope: !2027, atomGroup: 127, atomRank: 1)
!2053 = !DILocation(line: 947, column: 1, scope: !2009, atomGroup: 15, atomRank: 1)
!2054 = distinct !DISubprogram(name: "AiThink_TestBasic", scope: !2, file: !2, line: 950, type: !2055, scopeLine: 950, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2057, keyInstructions: true)
!2055 = !DISubroutineType(types: !2056)
!2056 = !{!10, !473}
!2057 = !{!2058, !2059, !2061, !2063, !2064, !2066}
!2058 = !DILocalVariable(name: "ai", arg: 1, scope: !2054, file: !2, line: 950, type: !473)
!2059 = !DILocalVariable(name: "plan", scope: !2054, file: !2, line: 951, type: !2060)
!2060 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !201, size: 32)
!2061 = !DILocalVariable(name: "seq", scope: !2054, file: !2, line: 952, type: !2062)
!2062 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 32)
!2063 = !DILocalVariable(name: "prof", scope: !2054, file: !2, line: 953, type: !32)
!2064 = !DILocalVariable(name: "r", scope: !2054, file: !2, line: 954, type: !2065)
!2065 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !211, size: 32)
!2066 = !DILocalVariable(name: "col", scope: !2054, file: !2, line: 955, type: !10)
!2067 = !DILocation(line: 0, scope: !2054)
!2068 = !DILocation(line: 951, column: 43, scope: !2054, atomGroup: 1, atomRank: 3)
!2069 = !DILocation(line: 951, column: 38, scope: !2054, atomGroup: 1, atomRank: 2)
!2070 = !DILocation(line: 952, column: 41, scope: !2054, atomGroup: 2, atomRank: 3)
!2071 = !DILocation(line: 952, column: 36, scope: !2054, atomGroup: 2, atomRank: 2)
!2072 = !DILocation(line: 953, column: 61, scope: !2054)
!2073 = !DILocation(line: 953, column: 70, scope: !2054)
!2074 = !DILocation(line: 953, column: 76, scope: !2054)
!2075 = !DILocation(line: 953, column: 90, scope: !2054)
!2076 = !DILocation(line: 953, column: 33, scope: !2054)
!2077 = !DILocation(line: 953, column: 33, scope: !2054, atomGroup: 3, atomRank: 2)
!2078 = !DILocation(line: 954, column: 42, scope: !2054)
!2079 = !DILocation(line: 954, column: 54, scope: !2054)
!2080 = !DILocation(line: 954, column: 36, scope: !2054, atomGroup: 4, atomRank: 2)
!2081 = !DILocation(line: 955, column: 45, scope: !2054)
!2082 = !DILocation(line: 955, column: 56, scope: !2054)
!2083 = !DILocation(line: 955, column: 61, scope: !2054)
!2084 = !DILocation(line: 0, scope: !2009, inlinedAt: !2085)
!2085 = distinct !DILocation(line: 955, column: 15, scope: !2054)
!2086 = !DILocation(line: 934, column: 13, scope: !2017, inlinedAt: !2085, atomGroup: 1, atomRank: 2)
!2087 = !DILocation(line: 934, column: 13, scope: !2017, inlinedAt: !2085, atomGroup: 1, atomRank: 1)
!2088 = !DILocation(line: 937, column: 25, scope: !2009, inlinedAt: !2085)
!2089 = !DILocation(line: 937, column: 10, scope: !2009, inlinedAt: !2085)
!2090 = !DILocation(line: 937, column: 10, scope: !2009, inlinedAt: !2085, atomGroup: 3, atomRank: 3)
!2091 = !DILocation(line: 937, column: 9, scope: !2009, inlinedAt: !2085, atomGroup: 3, atomRank: 2)
!2092 = !DILocation(line: 942, column: 21, scope: !2027, inlinedAt: !2085)
!2093 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 10, atomRank: 2)
!2094 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 10, atomRank: 1)
!2095 = !DILocation(line: 942, column: 23, scope: !2027, inlinedAt: !2085, atomGroup: 9, atomRank: 2)
!2096 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 97, atomRank: 2)
!2097 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 97, atomRank: 1)
!2098 = !DILocation(line: 942, column: 23, scope: !2027, inlinedAt: !2085, atomGroup: 98, atomRank: 2)
!2099 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 102, atomRank: 2)
!2100 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 102, atomRank: 1)
!2101 = !DILocation(line: 942, column: 23, scope: !2027, inlinedAt: !2085, atomGroup: 103, atomRank: 2)
!2102 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 107, atomRank: 2)
!2103 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 107, atomRank: 1)
!2104 = !DILocation(line: 942, column: 23, scope: !2027, inlinedAt: !2085, atomGroup: 108, atomRank: 2)
!2105 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 112, atomRank: 2)
!2106 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 112, atomRank: 1)
!2107 = !DILocation(line: 942, column: 23, scope: !2027, inlinedAt: !2085, atomGroup: 113, atomRank: 2)
!2108 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 117, atomRank: 2)
!2109 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 117, atomRank: 1)
!2110 = !DILocation(line: 942, column: 23, scope: !2027, inlinedAt: !2085, atomGroup: 118, atomRank: 2)
!2111 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 122, atomRank: 2)
!2112 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 122, atomRank: 1)
!2113 = !DILocation(line: 942, column: 23, scope: !2027, inlinedAt: !2085, atomGroup: 123, atomRank: 2)
!2114 = !DILocation(line: 942, column: 18, scope: !2027, inlinedAt: !2085, atomGroup: 127, atomRank: 2)
!2115 = !DILocation(line: 957, column: 13, scope: !2116, atomGroup: 6, atomRank: 1)
!2116 = distinct !DILexicalBlock(scope: !2054, file: !2, line: 957, column: 9)
!2117 = !DILocation(line: 963, column: 111, scope: !2054)
!2118 = !DILocation(line: 963, column: 84, scope: !2054)
!2119 = !DILocation(line: 963, column: 143, scope: !2054)
!2120 = !DILocation(line: 963, column: 116, scope: !2054)
!2121 = !DILocation(line: 963, column: 15, scope: !2054)
!2122 = !DILocation(line: 963, column: 8, scope: !2054)
!2123 = !DILocation(line: 963, column: 12, scope: !2054)
!2124 = !DILocation(line: 963, column: 12, scope: !2054, atomGroup: 10, atomRank: 2)
!2125 = !DILocation(line: 963, column: 12, scope: !2054, atomGroup: 10, atomRank: 1)
!2126 = !DILocation(line: 964, column: 20, scope: !2054, atomGroup: 11, atomRank: 2)
!2127 = !DILocation(line: 964, column: 10, scope: !2054)
!2128 = !DILocation(line: 964, column: 15, scope: !2054, atomGroup: 11, atomRank: 1)
!2129 = !DILocation(line: 965, column: 25, scope: !2054, atomGroup: 12, atomRank: 2)
!2130 = !DILocation(line: 965, column: 10, scope: !2054)
!2131 = !DILocation(line: 965, column: 20, scope: !2054, atomGroup: 12, atomRank: 1)
!2132 = !DILocation(line: 966, column: 12, scope: !2133)
!2133 = distinct !DILexicalBlock(scope: !2054, file: !2, line: 966, column: 9)
!2134 = !DILocation(line: 966, column: 17, scope: !2133, atomGroup: 13, atomRank: 2)
!2135 = !DILocation(line: 966, column: 17, scope: !2133, atomGroup: 13, atomRank: 1)
!2136 = !DILocation(line: 967, column: 23, scope: !2137, atomGroup: 14, atomRank: 2)
!2137 = distinct !DILexicalBlock(scope: !2133, file: !2, line: 966, column: 27)
!2138 = !DILocation(line: 967, column: 15, scope: !2137)
!2139 = !DILocation(line: 967, column: 21, scope: !2137, atomGroup: 14, atomRank: 1)
!2140 = !DILocation(line: 968, column: 9, scope: !2137, atomGroup: 15, atomRank: 1)
!2141 = !DILocation(line: 971, column: 1, scope: !2054, atomGroup: 17, atomRank: 1)
!2142 = distinct !DISubprogram(name: "AiThCond_BasicNoFlag6", scope: !2, file: !2, line: 974, type: !471, scopeLine: 974, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2143, keyInstructions: true)
!2143 = !{!2144, !2145}
!2144 = !DILocalVariable(name: "ai", arg: 1, scope: !2142, file: !2, line: 974, type: !473)
!2145 = !DILocalVariable(name: "arg", arg: 2, scope: !2142, file: !2, line: 974, type: !28)
!2146 = !DILocation(line: 0, scope: !2142)
!2147 = !DILocation(line: 975, column: 33, scope: !2148)
!2148 = distinct !DILexicalBlock(scope: !2142, file: !2, line: 975, column: 9)
!2149 = !DILocation(line: 975, column: 9, scope: !2148)
!2150 = !DILocation(line: 975, column: 40, scope: !2148, atomGroup: 1, atomRank: 2)
!2151 = !DILocation(line: 975, column: 40, scope: !2148, atomGroup: 1, atomRank: 1)
!2152 = !DILocation(line: 978, column: 35, scope: !2153)
!2153 = distinct !DILexicalBlock(scope: !2142, file: !2, line: 978, column: 9)
!2154 = !DILocation(line: 978, column: 9, scope: !2153)
!2155 = !DILocation(line: 978, column: 42, scope: !2153, atomGroup: 3, atomRank: 2)
!2156 = !DILocation(line: 978, column: 42, scope: !2153, atomGroup: 3, atomRank: 1)
!2157 = !DILocation(line: 981, column: 12, scope: !2142, atomGroup: 5, atomRank: 2)
!2158 = !DILocation(line: 981, column: 5, scope: !2142, atomGroup: 5, atomRank: 1)
!2159 = !DILocation(line: 982, column: 1, scope: !2142, atomGroup: 6, atomRank: 1)
!2160 = !DISubprogram(name: "BtlSide_IsPoweredUp", scope: !2, file: !2, line: 768, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2161 = !DISubprogram(name: "BtlCharApi_TestFlag98", scope: !2, file: !2, line: 764, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2162 = distinct !DISubprogram(name: "AiThink_FindWeightColumn", scope: !2, file: !2, line: 987, type: !2163, scopeLine: 987, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2166, keyInstructions: true)
!2163 = !DISubroutineType(types: !2164)
!2164 = !{!10, !2165}
!2165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !201, size: 64)
!2166 = !{!2167, !2168, !2171, !2172, !2173}
!2167 = !DILocalVariable(name: "plan", arg: 1, scope: !2162, file: !2, line: 987, type: !2165)
!2168 = !DILocalVariable(name: "count", scope: !2162, file: !2, line: 988, type: !2169)
!2169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 192, elements: !2170)
!2170 = !{!237}
!2171 = !DILocalVariable(name: "code", scope: !2162, file: !2, line: 989, type: !10)
!2172 = !DILocalVariable(name: "i", scope: !2162, file: !2, line: 990, type: !10)
!2173 = !DILocalVariable(name: "v", scope: !2174, file: !2, line: 996, type: !28)
!2174 = distinct !DILexicalBlock(scope: !2175, file: !2, line: 995, column: 45)
!2175 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 995, column: 5)
!2176 = !DILocation(line: 0, scope: !2162)
!2177 = !DILocation(line: 989, column: 22, scope: !2162)
!2178 = !DILocation(line: 989, column: 27, scope: !2162, atomGroup: 2, atomRank: 2)
!2179 = !DILocation(line: 992, column: 14, scope: !2180, atomGroup: 3, atomRank: 2)
!2180 = distinct !DILexicalBlock(scope: !2162, file: !2, line: 992, column: 9)
!2181 = !DILocation(line: 992, column: 14, scope: !2180, atomGroup: 3, atomRank: 1)
!2182 = !DILocation(line: 998, column: 9, scope: !2174, atomGroup: 8, atomRank: 1)
!2183 = !DILocation(line: 995, column: 5, scope: !2162)
!2184 = !DILocation(line: 995, column: 41, scope: !2175, atomGroup: 24, atomRank: 2)
!2185 = !DILocation(line: 995, column: 19, scope: !2175, atomGroup: 6, atomRank: 1)
!2186 = !DILocation(line: 995, column: 5, scope: !2162, atomGroup: 7, atomRank: 1)
!2187 = distinct !{!2187, !2183, !2188}
!2188 = !DILocation(line: 1023, column: 5, scope: !2162)
!2189 = !DILocation(line: 0, scope: !2174)
!2190 = !DILocation(line: 1000, column: 38, scope: !2191)
!2191 = distinct !DILexicalBlock(scope: !2174, file: !2, line: 998, column: 29)
!2192 = !DILocation(line: 1000, column: 42, scope: !2191)
!2193 = !DILocation(line: 1001, column: 13, scope: !2191, atomGroup: 10, atomRank: 1)
!2194 = !DILocation(line: 1003, column: 38, scope: !2191)
!2195 = !DILocation(line: 1003, column: 42, scope: !2191)
!2196 = !DILocation(line: 1004, column: 13, scope: !2191, atomGroup: 12, atomRank: 1)
!2197 = !DILocation(line: 1006, column: 38, scope: !2191)
!2198 = !DILocation(line: 1006, column: 42, scope: !2191)
!2199 = !DILocation(line: 1007, column: 13, scope: !2191, atomGroup: 14, atomRank: 1)
!2200 = !DILocation(line: 1009, column: 38, scope: !2191)
!2201 = !DILocation(line: 1009, column: 42, scope: !2191)
!2202 = !DILocation(line: 1010, column: 13, scope: !2191, atomGroup: 16, atomRank: 1)
!2203 = !DILocation(line: 1012, column: 38, scope: !2191)
!2204 = !DILocation(line: 1012, column: 42, scope: !2191)
!2205 = !DILocation(line: 1013, column: 13, scope: !2191, atomGroup: 18, atomRank: 1)
!2206 = !DILocation(line: 1015, column: 38, scope: !2191)
!2207 = !DILocation(line: 1015, column: 42, scope: !2191)
!2208 = !DILocation(line: 1016, column: 13, scope: !2191, atomGroup: 20, atomRank: 1)
!2209 = !DILocation(line: 0, scope: !2191)
!2210 = !DILocation(line: 1020, column: 21, scope: !2211)
!2211 = distinct !DILexicalBlock(scope: !2174, file: !2, line: 1020, column: 13)
!2212 = !DILocation(line: 1020, column: 18, scope: !2211, atomGroup: 22, atomRank: 2)
!2213 = !DILocation(line: 1025, column: 1, scope: !2162, atomGroup: 27, atomRank: 1)
!2214 = distinct !DISubprogram(name: "AiThink_TestWeighted", scope: !2, file: !2, line: 1029, type: !2215, scopeLine: 1029, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2217, keyInstructions: true)
!2215 = !DISubroutineType(types: !2216)
!2216 = !{!10, !473, !10}
!2217 = !{!2218, !2219, !2220, !2221, !2223, !2224, !2225, !2226, !2227, !2228, !2229, !2230, !2231}
!2218 = !DILocalVariable(name: "ai", arg: 1, scope: !2214, file: !2, line: 1029, type: !473)
!2219 = !DILocalVariable(name: "byGauge", arg: 2, scope: !2214, file: !2, line: 1029, type: !10)
!2220 = !DILocalVariable(name: "plan", scope: !2214, file: !2, line: 1030, type: !2060)
!2221 = !DILocalVariable(name: "st", scope: !2214, file: !2, line: 1031, type: !2222)
!2222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !186, size: 32)
!2223 = !DILocalVariable(name: "seq", scope: !2214, file: !2, line: 1032, type: !2062)
!2224 = !DILocalVariable(name: "prof", scope: !2214, file: !2, line: 1033, type: !32)
!2225 = !DILocalVariable(name: "r", scope: !2214, file: !2, line: 1034, type: !2065)
!2226 = !DILocalVariable(name: "fn", scope: !2214, file: !2, line: 1035, type: !10)
!2227 = !DILocalVariable(name: "skills", scope: !2214, file: !2, line: 1036, type: !386)
!2228 = !DILocalVariable(name: "dist", scope: !2214, file: !2, line: 1037, type: !10)
!2229 = !DILocalVariable(name: "near", scope: !2214, file: !2, line: 1038, type: !10)
!2230 = !DILocalVariable(name: "col", scope: !2214, file: !2, line: 1039, type: !10)
!2231 = !DILocalVariable(name: "rate", scope: !2214, file: !2, line: 1040, type: !10)
!2232 = !DILocation(line: 0, scope: !2214)
!2233 = !DILocation(line: 1030, column: 43, scope: !2214, atomGroup: 1, atomRank: 3)
!2234 = !DILocation(line: 1030, column: 38, scope: !2214, atomGroup: 1, atomRank: 2)
!2235 = !DILocation(line: 1031, column: 43, scope: !2214, atomGroup: 2, atomRank: 3)
!2236 = !DILocation(line: 1031, column: 38, scope: !2214, atomGroup: 2, atomRank: 2)
!2237 = !DILocation(line: 1032, column: 41, scope: !2214, atomGroup: 3, atomRank: 3)
!2238 = !DILocation(line: 1032, column: 36, scope: !2214, atomGroup: 3, atomRank: 2)
!2239 = !DILocation(line: 1033, column: 61, scope: !2214)
!2240 = !DILocation(line: 1033, column: 70, scope: !2214)
!2241 = !DILocation(line: 1033, column: 76, scope: !2214)
!2242 = !DILocation(line: 1033, column: 90, scope: !2214)
!2243 = !DILocation(line: 1033, column: 33, scope: !2214)
!2244 = !DILocation(line: 1033, column: 33, scope: !2214, atomGroup: 4, atomRank: 2)
!2245 = !DILocation(line: 1034, column: 42, scope: !2214)
!2246 = !DILocation(line: 1034, column: 54, scope: !2214)
!2247 = !DILocation(line: 1034, column: 36, scope: !2214, atomGroup: 5, atomRank: 2)
!2248 = !DILocation(line: 1035, column: 31, scope: !2214)
!2249 = !DILocation(line: 1035, column: 14, scope: !2214)
!2250 = !DILocation(line: 1035, column: 14, scope: !2214, atomGroup: 6, atomRank: 2)
!2251 = !DILocation(line: 1036, column: 108, scope: !2214)
!2252 = !DILocation(line: 1036, column: 79, scope: !2214, atomGroup: 7, atomRank: 3)
!2253 = !DILocation(line: 1036, column: 46, scope: !2214, atomGroup: 7, atomRank: 2)
!2254 = !DILocation(line: 1037, column: 37, scope: !2214)
!2255 = !DILocation(line: 1037, column: 16, scope: !2214, atomGroup: 8, atomRank: 2)
!2256 = !DILocation(line: 1038, column: 39, scope: !2214)
!2257 = !DILocation(line: 1038, column: 46, scope: !2214)
!2258 = !DILocation(line: 1038, column: 59, scope: !2214)
!2259 = !DILocation(line: 1038, column: 16, scope: !2214, atomGroup: 9, atomRank: 2)
!2260 = !DILocation(line: 0, scope: !2162, inlinedAt: !2261)
!2261 = distinct !DILocation(line: 1039, column: 15, scope: !2214)
!2262 = !DILocation(line: 989, column: 22, scope: !2162, inlinedAt: !2261)
!2263 = !DILocation(line: 989, column: 27, scope: !2162, inlinedAt: !2261, atomGroup: 2, atomRank: 2)
!2264 = !DILocation(line: 992, column: 14, scope: !2180, inlinedAt: !2261, atomGroup: 3, atomRank: 2)
!2265 = !DILocation(line: 992, column: 14, scope: !2180, inlinedAt: !2261, atomGroup: 3, atomRank: 1)
!2266 = !DILocation(line: 998, column: 9, scope: !2174, inlinedAt: !2261, atomGroup: 8, atomRank: 1)
!2267 = !DILocation(line: 995, column: 5, scope: !2162, inlinedAt: !2261)
!2268 = !DILocation(line: 995, column: 41, scope: !2175, inlinedAt: !2261, atomGroup: 24, atomRank: 2)
!2269 = !DILocation(line: 995, column: 19, scope: !2175, inlinedAt: !2261, atomGroup: 6, atomRank: 1)
!2270 = !DILocation(line: 995, column: 5, scope: !2162, inlinedAt: !2261, atomGroup: 7, atomRank: 1)
!2271 = distinct !{!2271, !2267, !2272}
!2272 = !DILocation(line: 1023, column: 5, scope: !2162, inlinedAt: !2261)
!2273 = !DILocation(line: 0, scope: !2174, inlinedAt: !2261)
!2274 = !DILocation(line: 1000, column: 38, scope: !2191, inlinedAt: !2261)
!2275 = !DILocation(line: 1000, column: 42, scope: !2191, inlinedAt: !2261)
!2276 = !DILocation(line: 1001, column: 13, scope: !2191, inlinedAt: !2261, atomGroup: 10, atomRank: 1)
!2277 = !DILocation(line: 1003, column: 38, scope: !2191, inlinedAt: !2261)
!2278 = !DILocation(line: 1003, column: 42, scope: !2191, inlinedAt: !2261)
!2279 = !DILocation(line: 1004, column: 13, scope: !2191, inlinedAt: !2261, atomGroup: 12, atomRank: 1)
!2280 = !DILocation(line: 1006, column: 38, scope: !2191, inlinedAt: !2261)
!2281 = !DILocation(line: 1006, column: 42, scope: !2191, inlinedAt: !2261)
!2282 = !DILocation(line: 1007, column: 13, scope: !2191, inlinedAt: !2261, atomGroup: 14, atomRank: 1)
!2283 = !DILocation(line: 1009, column: 38, scope: !2191, inlinedAt: !2261)
!2284 = !DILocation(line: 1009, column: 42, scope: !2191, inlinedAt: !2261)
!2285 = !DILocation(line: 1010, column: 13, scope: !2191, inlinedAt: !2261, atomGroup: 16, atomRank: 1)
!2286 = !DILocation(line: 1012, column: 38, scope: !2191, inlinedAt: !2261)
!2287 = !DILocation(line: 1012, column: 42, scope: !2191, inlinedAt: !2261)
!2288 = !DILocation(line: 1013, column: 13, scope: !2191, inlinedAt: !2261, atomGroup: 18, atomRank: 1)
!2289 = !DILocation(line: 1015, column: 38, scope: !2191, inlinedAt: !2261)
!2290 = !DILocation(line: 1015, column: 42, scope: !2191, inlinedAt: !2261)
!2291 = !DILocation(line: 1016, column: 13, scope: !2191, inlinedAt: !2261, atomGroup: 20, atomRank: 1)
!2292 = !DILocation(line: 0, scope: !2191, inlinedAt: !2261)
!2293 = !DILocation(line: 1020, column: 21, scope: !2211, inlinedAt: !2261)
!2294 = !DILocation(line: 1020, column: 18, scope: !2211, inlinedAt: !2261, atomGroup: 22, atomRank: 2)
!2295 = !DILocation(line: 1045, column: 19, scope: !2214)
!2296 = !DILocation(line: 1045, column: 19, scope: !2214, atomGroup: 13, atomRank: 2)
!2297 = !DILocation(line: 1045, column: 5, scope: !2214, atomGroup: 13, atomRank: 1)
!2298 = !DILocation(line: 1047, column: 75, scope: !2299)
!2299 = distinct !DILexicalBlock(scope: !2214, file: !2, line: 1045, column: 25)
!2300 = !DILocation(line: 1047, column: 112, scope: !2299)
!2301 = !DILocation(line: 1047, column: 85, scope: !2299)
!2302 = !DILocation(line: 1047, column: 147, scope: !2299)
!2303 = !DILocation(line: 1047, column: 120, scope: !2299)
!2304 = !DILocation(line: 1047, column: 16, scope: !2299, atomGroup: 14, atomRank: 2)
!2305 = !DILocation(line: 1048, column: 9, scope: !2299, atomGroup: 15, atomRank: 1)
!2306 = !DILocation(line: 1050, column: 75, scope: !2299)
!2307 = !DILocation(line: 1050, column: 112, scope: !2299)
!2308 = !DILocation(line: 1050, column: 85, scope: !2299)
!2309 = !DILocation(line: 1050, column: 147, scope: !2299)
!2310 = !DILocation(line: 1050, column: 120, scope: !2299)
!2311 = !DILocation(line: 1050, column: 16, scope: !2299, atomGroup: 16, atomRank: 2)
!2312 = !DILocation(line: 1051, column: 9, scope: !2299, atomGroup: 17, atomRank: 1)
!2313 = !DILocation(line: 1053, column: 75, scope: !2299)
!2314 = !DILocation(line: 1053, column: 112, scope: !2299)
!2315 = !DILocation(line: 1053, column: 85, scope: !2299)
!2316 = !DILocation(line: 1053, column: 148, scope: !2299)
!2317 = !DILocation(line: 1053, column: 121, scope: !2299)
!2318 = !DILocation(line: 1053, column: 16, scope: !2299, atomGroup: 18, atomRank: 2)
!2319 = !DILocation(line: 1054, column: 9, scope: !2299, atomGroup: 19, atomRank: 1)
!2320 = !DILocation(line: 1056, column: 71, scope: !2299)
!2321 = !DILocation(line: 1056, column: 44, scope: !2299)
!2322 = !DILocation(line: 1056, column: 107, scope: !2299)
!2323 = !DILocation(line: 1056, column: 80, scope: !2299)
!2324 = !DILocation(line: 1056, column: 16, scope: !2299, atomGroup: 20, atomRank: 2)
!2325 = !DILocation(line: 1057, column: 9, scope: !2299, atomGroup: 21, atomRank: 1)
!2326 = !DILocation(line: 1059, column: 75, scope: !2299)
!2327 = !DILocation(line: 1059, column: 112, scope: !2299)
!2328 = !DILocation(line: 1059, column: 85, scope: !2299)
!2329 = !DILocation(line: 1059, column: 148, scope: !2299)
!2330 = !DILocation(line: 1059, column: 121, scope: !2299)
!2331 = !DILocation(line: 1059, column: 16, scope: !2299, atomGroup: 22, atomRank: 2)
!2332 = !DILocation(line: 1060, column: 9, scope: !2299, atomGroup: 23, atomRank: 1)
!2333 = !DILocation(line: 1062, column: 72, scope: !2299)
!2334 = !DILocation(line: 1062, column: 45, scope: !2299)
!2335 = !DILocation(line: 1062, column: 108, scope: !2299)
!2336 = !DILocation(line: 1062, column: 81, scope: !2299)
!2337 = !DILocation(line: 0, scope: !1984, inlinedAt: !2338)
!2338 = distinct !DILocation(line: 1062, column: 16, scope: !2299)
!2339 = !DILocation(line: 904, column: 22, scope: !1984, inlinedAt: !2338, atomGroup: 1, atomRank: 2)
!2340 = !DILocation(line: 904, column: 5, scope: !1984, inlinedAt: !2338, atomGroup: 1, atomRank: 1)
!2341 = !DILocation(line: 910, column: 26, scope: !1998, inlinedAt: !2338)
!2342 = !DILocation(line: 912, column: 9, scope: !1998, inlinedAt: !2338, atomGroup: 7, atomRank: 1)
!2343 = !DILocation(line: 914, column: 17, scope: !1998, inlinedAt: !2338, atomGroup: 8, atomRank: 2)
!2344 = !DILocation(line: 917, column: 9, scope: !1998, inlinedAt: !2338, atomGroup: 11, atomRank: 1)
!2345 = !DILocation(line: 920, column: 24, scope: !1998, inlinedAt: !2338)
!2346 = !DILocation(line: 922, column: 9, scope: !1998, inlinedAt: !2338, atomGroup: 15, atomRank: 1)
!2347 = !DILocation(line: 0, scope: !1998, inlinedAt: !2338)
!2348 = !DILocation(line: 926, column: 35, scope: !1984, inlinedAt: !2338)
!2349 = !DILocation(line: 926, column: 12, scope: !1984, inlinedAt: !2338, atomGroup: 17, atomRank: 2)
!2350 = !DILocation(line: 926, column: 5, scope: !1984, inlinedAt: !2338, atomGroup: 17, atomRank: 1)
!2351 = !DILocation(line: 0, scope: !2299)
!2352 = !DILocation(line: 1067, column: 13, scope: !2353)
!2353 = distinct !DILexicalBlock(scope: !2214, file: !2, line: 1067, column: 9)
!2354 = !DILocation(line: 1067, column: 19, scope: !2353)
!2355 = !DILocation(line: 1067, column: 19, scope: !2353, atomGroup: 27, atomRank: 2)
!2356 = !DILocation(line: 1067, column: 19, scope: !2353, atomGroup: 27, atomRank: 1)
!2357 = !DILocation(line: 1068, column: 24, scope: !2358, atomGroup: 28, atomRank: 1)
!2358 = distinct !DILexicalBlock(scope: !2359, file: !2, line: 1068, column: 13)
!2359 = distinct !DILexicalBlock(scope: !2353, file: !2, line: 1067, column: 41)
!2360 = !DILocation(line: 1069, column: 26, scope: !2361)
!2361 = distinct !DILexicalBlock(scope: !2358, file: !2, line: 1068, column: 39)
!2362 = !DILocation(line: 1069, column: 36, scope: !2361, atomGroup: 30, atomRank: 3)
!2363 = !DILocation(line: 1069, column: 20, scope: !2361, atomGroup: 30, atomRank: 2)
!2364 = !DILocation(line: 1070, column: 9, scope: !2361)
!2365 = !DILocation(line: 1071, column: 23, scope: !2366)
!2366 = distinct !DILexicalBlock(scope: !2359, file: !2, line: 1071, column: 13)
!2367 = !DILocation(line: 1071, column: 23, scope: !2366, atomGroup: 31, atomRank: 2)
!2368 = !DILocation(line: 1071, column: 23, scope: !2366, atomGroup: 31, atomRank: 1)
!2369 = !DILocation(line: 1072, column: 28, scope: !2370, atomGroup: 32, atomRank: 1)
!2370 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1072, column: 17)
!2371 = distinct !DILexicalBlock(scope: !2366, file: !2, line: 1071, column: 45)
!2372 = !DILocation(line: 1075, column: 26, scope: !2373)
!2373 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 1075, column: 17)
!2374 = !DILocation(line: 1075, column: 34, scope: !2373, atomGroup: 35, atomRank: 2)
!2375 = !DILocation(line: 1075, column: 34, scope: !2373, atomGroup: 35, atomRank: 1)
!2376 = !DILocation(line: 1076, column: 27, scope: !2377)
!2377 = distinct !DILexicalBlock(scope: !2378, file: !2, line: 1076, column: 21)
!2378 = distinct !DILexicalBlock(scope: !2373, file: !2, line: 1075, column: 39)
!2379 = !DILocation(line: 1076, column: 32, scope: !2377, atomGroup: 36, atomRank: 2)
!2380 = !DILocation(line: 1076, column: 32, scope: !2377, atomGroup: 36, atomRank: 1)
!2381 = !DILocation(line: 1079, column: 31, scope: !2382)
!2382 = distinct !DILexicalBlock(scope: !2378, file: !2, line: 1079, column: 21)
!2383 = !DILocation(line: 1079, column: 23, scope: !2382)
!2384 = !DILocation(line: 1079, column: 49, scope: !2382)
!2385 = !DILocation(line: 1079, column: 49, scope: !2382, atomGroup: 38, atomRank: 2)
!2386 = !DILocation(line: 1079, column: 21, scope: !2382, atomGroup: 38, atomRank: 1)
!2387 = !DILocation(line: 1080, column: 34, scope: !2388)
!2388 = distinct !DILexicalBlock(scope: !2382, file: !2, line: 1079, column: 63)
!2389 = !DILocation(line: 1080, column: 44, scope: !2388, atomGroup: 39, atomRank: 3)
!2390 = !DILocation(line: 1080, column: 28, scope: !2388, atomGroup: 39, atomRank: 2)
!2391 = !DILocation(line: 1081, column: 17, scope: !2388)
!2392 = !DILocation(line: 1085, column: 14, scope: !2393, atomGroup: 40, atomRank: 2)
!2393 = distinct !DILexicalBlock(scope: !2214, file: !2, line: 1085, column: 9)
!2394 = !DILocation(line: 1085, column: 14, scope: !2393, atomGroup: 40, atomRank: 1)
!2395 = !DILocation(line: 1090, column: 8, scope: !2214)
!2396 = !DILocation(line: 1090, column: 12, scope: !2214)
!2397 = !DILocation(line: 1090, column: 12, scope: !2214, atomGroup: 44, atomRank: 2)
!2398 = !DILocation(line: 1090, column: 12, scope: !2214, atomGroup: 44, atomRank: 1)
!2399 = !DILocation(line: 1091, column: 20, scope: !2214, atomGroup: 45, atomRank: 2)
!2400 = !DILocation(line: 1091, column: 10, scope: !2214)
!2401 = !DILocation(line: 1091, column: 15, scope: !2214, atomGroup: 45, atomRank: 1)
!2402 = !DILocation(line: 1092, column: 25, scope: !2214, atomGroup: 46, atomRank: 2)
!2403 = !DILocation(line: 1092, column: 10, scope: !2214)
!2404 = !DILocation(line: 1092, column: 20, scope: !2214, atomGroup: 46, atomRank: 1)
!2405 = !DILocation(line: 1093, column: 15, scope: !2214)
!2406 = !DILocation(line: 1093, column: 20, scope: !2214, atomGroup: 47, atomRank: 3)
!2407 = !DILocation(line: 1093, column: 20, scope: !2214, atomGroup: 47, atomRank: 2)
!2408 = !DILocation(line: 1093, column: 5, scope: !2214, atomGroup: 47, atomRank: 1)
!2409 = !DILocation(line: 1094, column: 1, scope: !2214, atomGroup: 48, atomRank: 1)
!2410 = !DISubprogram(name: "BtlCharApi_GetSkillTable", scope: !530, file: !530, line: 50, type: !2411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2411 = !DISubroutineType(types: !2412)
!2412 = !{!2413, !10}
!2413 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2414, size: 64)
!2414 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiChrSkills", file: !530, line: 27, baseType: !2415)
!2415 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiChrSkills", file: !530, line: 22, size: 3328, elements: !2416)
!2416 = !{!2417, !2421, !2425, !2429}
!2417 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2415, file: !530, line: 23, baseType: !2418, size: 2544)
!2418 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 2544, elements: !2419)
!2419 = !{!2420}
!2420 = !DISubrange(count: 318)
!2421 = !DIDerivedType(tag: DW_TAG_member, name: "unk13E", scope: !2415, file: !530, line: 24, baseType: !2422, size: 312, offset: 2544)
!2422 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 312, elements: !2423)
!2423 = !{!2424}
!2424 = !DISubrange(count: 39)
!2425 = !DIDerivedType(tag: DW_TAG_member, name: "unk165", scope: !2415, file: !530, line: 25, baseType: !2426, size: 440, offset: 2856)
!2426 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 440, elements: !2427)
!2427 = !{!2428}
!2428 = !DISubrange(count: 55)
!2429 = !DIDerivedType(tag: DW_TAG_member, name: "cost", scope: !2415, file: !530, line: 26, baseType: !2430, size: 32, offset: 3296)
!2430 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 32, elements: !85)
!2431 = !DISubprogram(name: "BtlCharApi_GetHp", scope: !2, file: !2, line: 753, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2432 = distinct !DISubprogram(name: "AiThink_TestMove", scope: !2, file: !2, line: 1098, type: !2055, scopeLine: 1098, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2433, keyInstructions: true)
!2433 = !{!2434, !2435, !2437, !2438, !2439, !2440, !2441, !2442, !2443, !2444, !2445}
!2434 = !DILocalVariable(name: "ai", arg: 1, scope: !2432, file: !2, line: 1098, type: !473)
!2435 = !DILocalVariable(name: "list", scope: !2432, file: !2, line: 1099, type: !2436)
!2436 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !385)
!2437 = !DILocalVariable(name: "plan", scope: !2432, file: !2, line: 1100, type: !2060)
!2438 = !DILocalVariable(name: "count", scope: !2432, file: !2, line: 1101, type: !10)
!2439 = !DILocalVariable(name: "moves", scope: !2432, file: !2, line: 1102, type: !411)
!2440 = !DILocalVariable(name: "stock", scope: !2432, file: !2, line: 1103, type: !10)
!2441 = !DILocalVariable(name: "kind", scope: !2432, file: !2, line: 1104, type: !10)
!2442 = !DILocalVariable(name: "dist", scope: !2432, file: !2, line: 1105, type: !10)
!2443 = !DILocalVariable(name: "oppVal", scope: !2432, file: !2, line: 1106, type: !10)
!2444 = !DILocalVariable(name: "i", scope: !2432, file: !2, line: 1107, type: !10)
!2445 = !DILocalVariable(name: "blocked", scope: !2432, file: !2, line: 1108, type: !10)
!2446 = distinct !DIAssignID()
!2447 = !DILocation(line: 0, scope: !2432)
!2448 = !DILocation(line: 1099, column: 5, scope: !2432)
!2449 = !DILocation(line: 1100, column: 43, scope: !2432, atomGroup: 1, atomRank: 3)
!2450 = !DILocation(line: 1100, column: 38, scope: !2432, atomGroup: 1, atomRank: 2)
!2451 = !DILocation(line: 1102, column: 104, scope: !2432)
!2452 = !DILocation(line: 1102, column: 76, scope: !2432, atomGroup: 3, atomRank: 3)
!2453 = !DILocation(line: 1103, column: 38, scope: !2432)
!2454 = !DILocation(line: 1103, column: 17, scope: !2432)
!2455 = !DILocation(line: 1103, column: 45, scope: !2432, atomGroup: 4, atomRank: 2)
!2456 = !DILocation(line: 1104, column: 22, scope: !2432)
!2457 = !DILocation(line: 1104, column: 27, scope: !2432, atomGroup: 5, atomRank: 2)
!2458 = !DILocation(line: 1105, column: 37, scope: !2432)
!2459 = !DILocation(line: 1105, column: 16, scope: !2432, atomGroup: 6, atomRank: 2)
!2460 = !DILocation(line: 1106, column: 59, scope: !2432)
!2461 = !DILocation(line: 1106, column: 43, scope: !2432)
!2462 = !DILocation(line: 1106, column: 18, scope: !2432, atomGroup: 7, atomRank: 2)
!2463 = !DILocation(line: 1110, column: 19, scope: !2464, atomGroup: 8, atomRank: 2)
!2464 = distinct !DILexicalBlock(scope: !2432, file: !2, line: 1110, column: 9)
!2465 = !DILocation(line: 1110, column: 19, scope: !2464, atomGroup: 8, atomRank: 1)
!2466 = !DILocation(line: 1102, column: 44, scope: !2432, atomGroup: 3, atomRank: 2)
!2467 = !DILocation(line: 1113, column: 11, scope: !2432)
!2468 = !DILocation(line: 1113, column: 16, scope: !2432, atomGroup: 10, atomRank: 1)
!2469 = !DILocation(line: 1115, column: 21, scope: !2470)
!2470 = distinct !DILexicalBlock(scope: !2471, file: !2, line: 1115, column: 13)
!2471 = distinct !DILexicalBlock(scope: !2472, file: !2, line: 1114, column: 29)
!2472 = distinct !DILexicalBlock(scope: !2432, file: !2, line: 1114, column: 5)
!2473 = !DILocation(line: 1115, column: 18, scope: !2470, atomGroup: 14, atomRank: 2)
!2474 = !DILocation(line: 1115, column: 18, scope: !2470, atomGroup: 14, atomRank: 1)
!2475 = !DILocation(line: 1118, column: 19, scope: !2476)
!2476 = distinct !DILexicalBlock(scope: !2471, file: !2, line: 1118, column: 13)
!2477 = !DILocation(line: 1118, column: 28, scope: !2476, atomGroup: 16, atomRank: 2)
!2478 = !DILocation(line: 1118, column: 28, scope: !2476, atomGroup: 16, atomRank: 1)
!2479 = !DILocation(line: 1122, column: 9, scope: !2471, atomGroup: 19, atomRank: 1)
!2480 = !DILocation(line: 1124, column: 17, scope: !2481)
!2481 = distinct !DILexicalBlock(scope: !2482, file: !2, line: 1124, column: 17)
!2482 = distinct !DILexicalBlock(scope: !2471, file: !2, line: 1122, column: 23)
!2483 = !DILocation(line: 1124, column: 30, scope: !2481, atomGroup: 20, atomRank: 2)
!2484 = !DILocation(line: 1124, column: 30, scope: !2481, atomGroup: 20, atomRank: 1)
!2485 = !DILocation(line: 1125, column: 60, scope: !2486)
!2486 = distinct !DILexicalBlock(scope: !2487, file: !2, line: 1125, column: 21)
!2487 = distinct !DILexicalBlock(scope: !2481, file: !2, line: 1124, column: 36)
!2488 = !DILocation(line: 1125, column: 44, scope: !2486)
!2489 = !DILocation(line: 1125, column: 21, scope: !2486)
!2490 = !DILocation(line: 1125, column: 69, scope: !2486, atomGroup: 21, atomRank: 2)
!2491 = !DILocation(line: 1151, column: 13, scope: !2492, atomGroup: 138, atomRank: 1)
!2492 = distinct !DILexicalBlock(scope: !2471, file: !2, line: 1151, column: 13)
!2493 = !DILocation(line: 1151, column: 13, scope: !2492, atomGroup: 139, atomRank: 1)
!2494 = !DILocation(line: 1138, column: 46, scope: !2495)
!2495 = distinct !DILexicalBlock(scope: !2482, file: !2, line: 1138, column: 17)
!2496 = !DILocation(line: 1138, column: 17, scope: !2495)
!2497 = !DILocation(line: 1138, column: 56, scope: !2495, atomGroup: 27, atomRank: 2)
!2498 = !DILocation(line: 1138, column: 56, scope: !2495, atomGroup: 27, atomRank: 1)
!2499 = !DILocation(line: 1145, column: 47, scope: !2482)
!2500 = !DILocation(line: 1145, column: 23, scope: !2482)
!2501 = !DILocation(line: 1145, column: 54, scope: !2482, atomGroup: 31, atomRank: 3)
!2502 = !DILocation(line: 1151, column: 13, scope: !2492, atomGroup: 140, atomRank: 1)
!2503 = !DILocation(line: 1139, column: 178, scope: !2504)
!2504 = distinct !DILexicalBlock(scope: !2505, file: !2, line: 1139, column: 21)
!2505 = distinct !DILexicalBlock(scope: !2495, file: !2, line: 1138, column: 62)
!2506 = !DILocation(line: 1139, column: 22, scope: !2504)
!2507 = !DILocation(line: 1139, column: 189, scope: !2504, atomGroup: 28, atomRank: 2)
!2508 = !DILocation(line: 1151, column: 13, scope: !2492, atomGroup: 34, atomRank: 1)
!2509 = !DILocation(line: 1154, column: 13, scope: !2510)
!2510 = distinct !DILexicalBlock(scope: !2471, file: !2, line: 1154, column: 13)
!2511 = !DILocation(line: 1154, column: 26, scope: !2510, atomGroup: 36, atomRank: 2)
!2512 = !DILocation(line: 1154, column: 34, scope: !2510, atomGroup: 36, atomRank: 1)
!2513 = !DILocation(line: 1157, column: 21, scope: !2514)
!2514 = distinct !DILexicalBlock(scope: !2471, file: !2, line: 1157, column: 13)
!2515 = !DILocation(line: 1157, column: 19, scope: !2514, atomGroup: 39, atomRank: 2)
!2516 = !DILocation(line: 1157, column: 19, scope: !2514, atomGroup: 39, atomRank: 1)
!2517 = !DILocation(line: 1160, column: 23, scope: !2471, atomGroup: 41, atomRank: 1)
!2518 = !DILocation(line: 1161, column: 20, scope: !2471, atomGroup: 43, atomRank: 1)
!2519 = !DILocation(line: 1162, column: 5, scope: !2471, atomGroup: 45, atomRank: 1)
!2520 = !DILocation(line: 1115, column: 18, scope: !2470, atomGroup: 143, atomRank: 2)
!2521 = !DILocation(line: 1115, column: 18, scope: !2470, atomGroup: 143, atomRank: 1)
!2522 = !DILocation(line: 1118, column: 28, scope: !2476, atomGroup: 144, atomRank: 2)
!2523 = !DILocation(line: 1118, column: 28, scope: !2476, atomGroup: 144, atomRank: 1)
!2524 = !DILocation(line: 1122, column: 9, scope: !2471, atomGroup: 145, atomRank: 1)
!2525 = !DILocation(line: 1138, column: 56, scope: !2495, atomGroup: 146, atomRank: 2)
!2526 = !DILocation(line: 1138, column: 56, scope: !2495, atomGroup: 146, atomRank: 1)
!2527 = !DILocation(line: 1139, column: 189, scope: !2504, atomGroup: 147, atomRank: 2)
!2528 = !DILocation(line: 1151, column: 13, scope: !2492, atomGroup: 148, atomRank: 1)
!2529 = !DILocation(line: 1145, column: 54, scope: !2482, atomGroup: 149, atomRank: 3)
!2530 = !DILocation(line: 1151, column: 13, scope: !2492, atomGroup: 150, atomRank: 1)
!2531 = !DILocation(line: 1124, column: 30, scope: !2481, atomGroup: 151, atomRank: 2)
!2532 = !DILocation(line: 1124, column: 30, scope: !2481, atomGroup: 151, atomRank: 1)
!2533 = !DILocation(line: 1151, column: 13, scope: !2492, atomGroup: 152, atomRank: 1)
!2534 = !DILocation(line: 1125, column: 69, scope: !2486, atomGroup: 153, atomRank: 2)
!2535 = !DILocation(line: 1151, column: 13, scope: !2492, atomGroup: 154, atomRank: 1)
!2536 = !DILocation(line: 1154, column: 26, scope: !2510, atomGroup: 155, atomRank: 2)
!2537 = !DILocation(line: 1154, column: 34, scope: !2510, atomGroup: 155, atomRank: 1)
!2538 = !DILocation(line: 1157, column: 19, scope: !2514, atomGroup: 156, atomRank: 2)
!2539 = !DILocation(line: 1157, column: 19, scope: !2514, atomGroup: 156, atomRank: 1)
!2540 = !DILocation(line: 1160, column: 23, scope: !2471, atomGroup: 158, atomRank: 1)
!2541 = !DILocation(line: 1161, column: 20, scope: !2471, atomGroup: 159, atomRank: 1)
!2542 = !DILocation(line: 1163, column: 15, scope: !2543, atomGroup: 164, atomRank: 1)
!2543 = distinct !DILexicalBlock(scope: !2432, file: !2, line: 1163, column: 9)
!2544 = !DILocation(line: 1163, column: 15, scope: !2543, atomGroup: 46, atomRank: 1)
!2545 = !DILocation(line: 1166, column: 9, scope: !2546)
!2546 = distinct !DILexicalBlock(scope: !2432, file: !2, line: 1166, column: 9)
!2547 = !DILocation(line: 1166, column: 37, scope: !2546, atomGroup: 48, atomRank: 2)
!2548 = !DILocation(line: 1166, column: 37, scope: !2546, atomGroup: 48, atomRank: 1)
!2549 = !DILocation(line: 1169, column: 15, scope: !2550, atomGroup: 50, atomRank: 1)
!2550 = distinct !DILexicalBlock(scope: !2432, file: !2, line: 1169, column: 9)
!2551 = !DILocation(line: 1172, column: 27, scope: !2552)
!2552 = distinct !DILexicalBlock(scope: !2550, file: !2, line: 1171, column: 12)
!2553 = !DILocation(line: 1172, column: 22, scope: !2552)
!2554 = !DILocation(line: 0, scope: !2550)
!2555 = !DILocation(line: 1174, column: 5, scope: !2432, atomGroup: 53, atomRank: 1)
!2556 = !DILocation(line: 1175, column: 1, scope: !2432)
!2557 = !DILocation(line: 1175, column: 1, scope: !2432, atomGroup: 54, atomRank: 1)
!2558 = !DISubprogram(name: "BtlCharApi_GetMoveTable", scope: !530, file: !530, line: 51, type: !2559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2559 = !DISubroutineType(types: !2560)
!2560 = !{!2561, !10}
!2561 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2562, size: 64)
!2562 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiChrMoves", file: !530, line: 19, baseType: !2563)
!2563 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiChrMoves", file: !530, line: 15, size: 1280, elements: !2564)
!2564 = !{!2565, !2566, !2570}
!2565 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2563, file: !530, line: 16, baseType: !416, size: 128)
!2566 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !2563, file: !530, line: 17, baseType: !2567, size: 1136, offset: 128)
!2567 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 1136, elements: !2568)
!2568 = !{!2569}
!2569 = !DISubrange(count: 71)
!2570 = !DIDerivedType(tag: DW_TAG_member, name: "unk9E", scope: !2563, file: !530, line: 18, baseType: !422, size: 16, offset: 1264)
!2571 = !DISubprogram(name: "BtlCharApi_GetStunTimer", scope: !2, file: !2, line: 761, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2572 = !DISubprogram(name: "BtlCharApi_TestFlag05", scope: !2, file: !2, line: 741, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2573 = !DISubprogram(name: "BtlCharApi_IsMoveFlag100", scope: !2, file: !2, line: 760, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2574 = distinct !DISubprogram(name: "AiThink_TestSkill", scope: !2, file: !2, line: 1185, type: !2055, scopeLine: 1185, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2575, keyInstructions: true)
!2575 = !{!2576, !2577, !2578, !2579, !2580, !2581, !2582, !2583, !2584, !2585, !2586, !2587, !2588, !2589, !2590, !2591, !2594}
!2576 = !DILocalVariable(name: "ai", arg: 1, scope: !2574, file: !2, line: 1185, type: !473)
!2577 = !DILocalVariable(name: "list", scope: !2574, file: !2, line: 1186, type: !2436)
!2578 = !DILocalVariable(name: "gauge", scope: !2574, file: !2, line: 1187, type: !10)
!2579 = !DILocalVariable(name: "plan", scope: !2574, file: !2, line: 1188, type: !2060)
!2580 = !DILocalVariable(name: "kind", scope: !2574, file: !2, line: 1189, type: !10)
!2581 = !DILocalVariable(name: "count", scope: !2574, file: !2, line: 1190, type: !10)
!2582 = !DILocalVariable(name: "anyBasic", scope: !2574, file: !2, line: 1191, type: !10)
!2583 = !DILocalVariable(name: "beatOpp", scope: !2574, file: !2, line: 1192, type: !10)
!2584 = !DILocalVariable(name: "dist", scope: !2574, file: !2, line: 1193, type: !10)
!2585 = !DILocalVariable(name: "strict", scope: !2574, file: !2, line: 1194, type: !10)
!2586 = !DILocalVariable(name: "skills", scope: !2574, file: !2, line: 1195, type: !386)
!2587 = !DILocalVariable(name: "opp", scope: !2574, file: !2, line: 1196, type: !386)
!2588 = !DILocalVariable(name: "oppSlot", scope: !2574, file: !2, line: 1197, type: !10)
!2589 = !DILocalVariable(name: "n", scope: !2574, file: !2, line: 1198, type: !10)
!2590 = !DILocalVariable(name: "i", scope: !2574, file: !2, line: 1199, type: !10)
!2591 = !DILocalVariable(name: "__r2l1", scope: !2592, file: !2, line: 1299, type: !10)
!2592 = distinct !DILexicalBlock(scope: !2593, file: !2, line: 1299, column: 10)
!2593 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1299, column: 9)
!2594 = !DILocalVariable(name: "__r2l2", scope: !2592, file: !2, line: 1299, type: !473)
!2595 = distinct !DIAssignID()
!2596 = !DILocation(line: 0, scope: !2574)
!2597 = !DILocation(line: 1186, column: 5, scope: !2574)
!2598 = !DILocation(line: 1202, column: 17, scope: !2574, atomGroup: 2, atomRank: 3)
!2599 = !DILocation(line: 1202, column: 12, scope: !2574, atomGroup: 2, atomRank: 2)
!2600 = !DILocation(line: 1205, column: 77, scope: !2574)
!2601 = !DILocation(line: 1205, column: 48, scope: !2574, atomGroup: 5, atomRank: 3)
!2602 = !DILocation(line: 1205, column: 15, scope: !2574, atomGroup: 5, atomRank: 2)
!2603 = !DILocation(line: 1208, column: 31, scope: !2574)
!2604 = !DILocation(line: 1208, column: 13, scope: !2574, atomGroup: 8, atomRank: 2)
!2605 = !DILocation(line: 1209, column: 18, scope: !2574)
!2606 = !DILocation(line: 1209, column: 23, scope: !2574, atomGroup: 9, atomRank: 2)
!2607 = !DILocation(line: 1210, column: 33, scope: !2574)
!2608 = !DILocation(line: 1210, column: 12, scope: !2574, atomGroup: 10, atomRank: 2)
!2609 = !DILocation(line: 1211, column: 47, scope: !2574)
!2610 = !DILocation(line: 1211, column: 15, scope: !2574, atomGroup: 11, atomRank: 2)
!2611 = !DILocation(line: 1212, column: 87, scope: !2574)
!2612 = !DILocation(line: 1212, column: 71, scope: !2574)
!2613 = !DILocation(line: 1212, column: 45, scope: !2574, atomGroup: 12, atomRank: 3)
!2614 = !DILocation(line: 1212, column: 12, scope: !2574, atomGroup: 12, atomRank: 2)
!2615 = !DILocation(line: 1213, column: 34, scope: !2616)
!2616 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1213, column: 9)
!2617 = !DILocation(line: 1213, column: 9, scope: !2616)
!2618 = !DILocation(line: 1213, column: 41, scope: !2616, atomGroup: 13, atomRank: 2)
!2619 = !DILocation(line: 1213, column: 41, scope: !2616, atomGroup: 13, atomRank: 1)
!2620 = !DILocation(line: 1216, column: 26, scope: !2621)
!2621 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1216, column: 9)
!2622 = !DILocation(line: 1216, column: 9, scope: !2621)
!2623 = !DILocation(line: 1216, column: 32, scope: !2621, atomGroup: 15, atomRank: 2)
!2624 = !DILocation(line: 1216, column: 32, scope: !2621, atomGroup: 15, atomRank: 1)
!2625 = !DILocation(line: 1220, column: 21, scope: !2626, atomGroup: 19, atomRank: 2)
!2626 = distinct !DILexicalBlock(scope: !2627, file: !2, line: 1220, column: 13)
!2627 = distinct !DILexicalBlock(scope: !2628, file: !2, line: 1218, column: 48)
!2628 = distinct !DILexicalBlock(scope: !2621, file: !2, line: 1218, column: 16)
!2629 = !DILocation(line: 1220, column: 21, scope: !2626, atomGroup: 19, atomRank: 1)
!2630 = !DILocation(line: 1221, column: 17, scope: !2631)
!2631 = distinct !DILexicalBlock(scope: !2632, file: !2, line: 1221, column: 17)
!2632 = distinct !DILexicalBlock(scope: !2626, file: !2, line: 1220, column: 28)
!2633 = !DILocation(line: 1221, column: 37, scope: !2631)
!2634 = !DILocation(line: 1221, column: 37, scope: !2631, atomGroup: 20, atomRank: 2)
!2635 = !DILocation(line: 1228, column: 19, scope: !2636, atomGroup: 23, atomRank: 2)
!2636 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1228, column: 9)
!2637 = !DILocation(line: 1228, column: 24, scope: !2636, atomGroup: 23, atomRank: 1)
!2638 = !DILocation(line: 1231, column: 11, scope: !2574)
!2639 = !DILocation(line: 1231, column: 16, scope: !2574, atomGroup: 27, atomRank: 1)
!2640 = !DILocation(line: 1232, column: 9, scope: !2641)
!2641 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1232, column: 9)
!2642 = !DILocation(line: 1232, column: 32, scope: !2641, atomGroup: 28, atomRank: 2)
!2643 = !DILocation(line: 1232, column: 32, scope: !2641, atomGroup: 28, atomRank: 1)
!2644 = !DILocation(line: 1233, column: 17, scope: !2645)
!2645 = distinct !DILexicalBlock(scope: !2646, file: !2, line: 1233, column: 13)
!2646 = distinct !DILexicalBlock(scope: !2641, file: !2, line: 1232, column: 41)
!2647 = !DILocation(line: 1233, column: 13, scope: !2645)
!2648 = !DILocation(line: 1233, column: 31, scope: !2645)
!2649 = !DILocation(line: 1233, column: 77, scope: !2645)
!2650 = !DILocation(line: 1233, column: 86, scope: !2645)
!2651 = !DILocation(line: 1233, column: 47, scope: !2645, atomGroup: 29, atomRank: 2)
!2652 = !DILocation(line: 1233, column: 47, scope: !2645, atomGroup: 29, atomRank: 1)
!2653 = !DILocation(line: 1237, column: 33, scope: !2654)
!2654 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1237, column: 9)
!2655 = !DILocation(line: 1237, column: 9, scope: !2654)
!2656 = !DILocation(line: 1237, column: 40, scope: !2654, atomGroup: 31, atomRank: 2)
!2657 = !DILocation(line: 1237, column: 40, scope: !2654, atomGroup: 31, atomRank: 1)
!2658 = !DILocation(line: 1240, column: 5, scope: !2574, atomGroup: 168, atomRank: 1)
!2659 = !DILocation(line: 1241, column: 22, scope: !2660, atomGroup: 36, atomRank: 1)
!2660 = distinct !DILexicalBlock(scope: !2661, file: !2, line: 1241, column: 13)
!2661 = distinct !DILexicalBlock(scope: !2662, file: !2, line: 1240, column: 34)
!2662 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1240, column: 5)
!2663 = !DILocation(line: 1242, column: 17, scope: !2664)
!2664 = distinct !DILexicalBlock(scope: !2665, file: !2, line: 1242, column: 17)
!2665 = distinct !DILexicalBlock(scope: !2660, file: !2, line: 1241, column: 28)
!2666 = !DILocation(line: 1242, column: 38, scope: !2664, atomGroup: 37, atomRank: 1)
!2667 = !DILocation(line: 1245, column: 28, scope: !2668, atomGroup: 40, atomRank: 1)
!2668 = distinct !DILexicalBlock(scope: !2660, file: !2, line: 1245, column: 20)
!2669 = !DILocation(line: 1246, column: 24, scope: !2670, atomGroup: 41, atomRank: 1)
!2670 = distinct !DILexicalBlock(scope: !2671, file: !2, line: 1246, column: 17)
!2671 = distinct !DILexicalBlock(scope: !2668, file: !2, line: 1245, column: 34)
!2672 = !DILocation(line: 1247, column: 21, scope: !2673)
!2673 = distinct !DILexicalBlock(scope: !2674, file: !2, line: 1247, column: 21)
!2674 = distinct !DILexicalBlock(scope: !2670, file: !2, line: 1246, column: 30)
!2675 = !DILocation(line: 1247, column: 38, scope: !2673)
!2676 = !DILocation(line: 1247, column: 38, scope: !2673, atomGroup: 42, atomRank: 2)
!2677 = !DILocation(line: 1247, column: 38, scope: !2673, atomGroup: 42, atomRank: 1)
!2678 = !DILocation(line: 1250, column: 29, scope: !2679, atomGroup: 44, atomRank: 1)
!2679 = distinct !DILexicalBlock(scope: !2674, file: !2, line: 1250, column: 21)
!2680 = !DILocation(line: 1251, column: 25, scope: !2681)
!2681 = distinct !DILexicalBlock(scope: !2682, file: !2, line: 1251, column: 25)
!2682 = distinct !DILexicalBlock(scope: !2679, file: !2, line: 1250, column: 36)
!2683 = !DILocation(line: 1251, column: 47, scope: !2681)
!2684 = !DILocation(line: 1251, column: 45, scope: !2681, atomGroup: 45, atomRank: 2)
!2685 = !DILocation(line: 1251, column: 45, scope: !2681, atomGroup: 45, atomRank: 1)
!2686 = !DILocation(line: 1254, column: 45, scope: !2687, atomGroup: 47, atomRank: 2)
!2687 = distinct !DILexicalBlock(scope: !2682, file: !2, line: 1254, column: 25)
!2688 = !DILocation(line: 1254, column: 65, scope: !2687, atomGroup: 47, atomRank: 1)
!2689 = !DILocation(line: 1254, column: 68, scope: !2687)
!2690 = !DILocation(line: 1254, column: 86, scope: !2687)
!2691 = !DILocation(line: 1254, column: 84, scope: !2687, atomGroup: 48, atomRank: 2)
!2692 = !DILocation(line: 1254, column: 65, scope: !2687, atomGroup: 48, atomRank: 1)
!2693 = !DILocation(line: 1258, column: 32, scope: !2694, atomGroup: 50, atomRank: 1)
!2694 = distinct !DILexicalBlock(scope: !2670, file: !2, line: 1258, column: 24)
!2695 = !DILocation(line: 1259, column: 21, scope: !2696)
!2696 = distinct !DILexicalBlock(scope: !2697, file: !2, line: 1259, column: 21)
!2697 = distinct !DILexicalBlock(scope: !2694, file: !2, line: 1258, column: 39)
!2698 = !DILocation(line: 1259, column: 43, scope: !2696)
!2699 = !DILocation(line: 1259, column: 41, scope: !2696, atomGroup: 51, atomRank: 2)
!2700 = !DILocation(line: 1259, column: 41, scope: !2696, atomGroup: 51, atomRank: 1)
!2701 = !DILocation(line: 1262, column: 24, scope: !2702)
!2702 = distinct !DILexicalBlock(scope: !2694, file: !2, line: 1262, column: 24)
!2703 = !DILocation(line: 1262, column: 40, scope: !2702, atomGroup: 53, atomRank: 2)
!2704 = !DILocation(line: 1262, column: 40, scope: !2702, atomGroup: 53, atomRank: 1)
!2705 = !DILocation(line: 1265, column: 28, scope: !2706)
!2706 = distinct !DILexicalBlock(scope: !2668, file: !2, line: 1265, column: 20)
!2707 = !DILocation(line: 1265, column: 25, scope: !2706, atomGroup: 55, atomRank: 2)
!2708 = !DILocation(line: 1265, column: 25, scope: !2706, atomGroup: 55, atomRank: 1)
!2709 = !DILocation(line: 1268, column: 13, scope: !2710)
!2710 = distinct !DILexicalBlock(scope: !2661, file: !2, line: 1268, column: 13)
!2711 = !DILocation(line: 1268, column: 29, scope: !2710, atomGroup: 57, atomRank: 2)
!2712 = !DILocation(line: 1268, column: 34, scope: !2710, atomGroup: 57, atomRank: 1)
!2713 = !DILocation(line: 1268, column: 37, scope: !2710)
!2714 = !DILocation(line: 1268, column: 60, scope: !2710, atomGroup: 58, atomRank: 2)
!2715 = !DILocation(line: 1268, column: 34, scope: !2710, atomGroup: 58, atomRank: 1)
!2716 = !DILocation(line: 1269, column: 46, scope: !2717)
!2717 = distinct !DILexicalBlock(scope: !2718, file: !2, line: 1269, column: 17)
!2718 = distinct !DILexicalBlock(scope: !2710, file: !2, line: 1268, column: 66)
!2719 = !DILocation(line: 1269, column: 17, scope: !2717)
!2720 = !DILocation(line: 1269, column: 56, scope: !2717, atomGroup: 59, atomRank: 2)
!2721 = !DILocation(line: 1269, column: 56, scope: !2717, atomGroup: 59, atomRank: 1)
!2722 = !DILocation(line: 1272, column: 59, scope: !2723)
!2723 = distinct !DILexicalBlock(scope: !2718, file: !2, line: 1272, column: 17)
!2724 = !DILocation(line: 1272, column: 43, scope: !2723)
!2725 = !DILocation(line: 1272, column: 17, scope: !2723)
!2726 = !DILocation(line: 1272, column: 71, scope: !2723, atomGroup: 61, atomRank: 2)
!2727 = !DILocation(line: 1272, column: 71, scope: !2723, atomGroup: 61, atomRank: 1)
!2728 = !DILocation(line: 1276, column: 14, scope: !2729)
!2729 = distinct !DILexicalBlock(scope: !2661, file: !2, line: 1276, column: 13)
!2730 = !DILocation(line: 1276, column: 31, scope: !2729)
!2731 = !DILocation(line: 1276, column: 31, scope: !2729, atomGroup: 63, atomRank: 2)
!2732 = !DILocation(line: 1276, column: 41, scope: !2729, atomGroup: 63, atomRank: 1)
!2733 = !DILocation(line: 1276, column: 44, scope: !2729)
!2734 = !DILocation(line: 1276, column: 61, scope: !2729, atomGroup: 64, atomRank: 2)
!2735 = !DILocation(line: 1276, column: 41, scope: !2729, atomGroup: 64, atomRank: 1)
!2736 = !DILocation(line: 1277, column: 22, scope: !2737, atomGroup: 65, atomRank: 1)
!2737 = distinct !DILexicalBlock(scope: !2738, file: !2, line: 1277, column: 17)
!2738 = distinct !DILexicalBlock(scope: !2729, file: !2, line: 1276, column: 71)
!2739 = !DILocation(line: 1281, column: 21, scope: !2740)
!2740 = distinct !DILexicalBlock(scope: !2661, file: !2, line: 1281, column: 13)
!2741 = !DILocation(line: 1281, column: 19, scope: !2740, atomGroup: 67, atomRank: 2)
!2742 = !DILocation(line: 1281, column: 19, scope: !2740, atomGroup: 67, atomRank: 1)
!2743 = !DILocation(line: 1284, column: 19, scope: !2661, atomGroup: 70, atomRank: 2)
!2744 = !DILocation(line: 1284, column: 9, scope: !2661)
!2745 = !DILocation(line: 1284, column: 23, scope: !2661, atomGroup: 69, atomRank: 1)
!2746 = !DILocation(line: 1285, column: 5, scope: !2661, atomGroup: 72, atomRank: 1)
!2747 = !DILocation(line: 1240, column: 30, scope: !2662, atomGroup: 71, atomRank: 2)
!2748 = !DILocation(line: 1240, column: 23, scope: !2662, atomGroup: 34, atomRank: 1)
!2749 = !DILocation(line: 1240, column: 5, scope: !2574, atomGroup: 35, atomRank: 1)
!2750 = distinct !{!2750, !2751, !2752}
!2751 = !DILocation(line: 1240, column: 5, scope: !2574)
!2752 = !DILocation(line: 1285, column: 5, scope: !2574)
!2753 = !DILocation(line: 1286, column: 15, scope: !2754, atomGroup: 73, atomRank: 1)
!2754 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1286, column: 9)
!2755 = !DILocation(line: 1290, column: 22, scope: !2756, atomGroup: 76, atomRank: 2)
!2756 = distinct !DILexicalBlock(scope: !2757, file: !2, line: 1289, column: 21)
!2757 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1289, column: 9)
!2758 = !DILocation(line: 1292, column: 15, scope: !2759, atomGroup: 166, atomRank: 1)
!2759 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1292, column: 9)
!2760 = !DILocation(line: 1292, column: 15, scope: !2759, atomGroup: 77, atomRank: 2)
!2761 = !DILocation(line: 1292, column: 15, scope: !2759, atomGroup: 77, atomRank: 1)
!2762 = !DILocation(line: 1293, column: 13, scope: !2763)
!2763 = distinct !DILexicalBlock(scope: !2764, file: !2, line: 1293, column: 13)
!2764 = distinct !DILexicalBlock(scope: !2759, file: !2, line: 1292, column: 21)
!2765 = !DILocation(line: 1293, column: 21, scope: !2763, atomGroup: 78, atomRank: 2)
!2766 = !DILocation(line: 1293, column: 26, scope: !2763, atomGroup: 78, atomRank: 1)
!2767 = !DILocation(line: 1293, column: 34, scope: !2763)
!2768 = !DILocation(line: 1293, column: 50, scope: !2763, atomGroup: 79, atomRank: 2)
!2769 = !DILocation(line: 1293, column: 26, scope: !2763, atomGroup: 79, atomRank: 1)
!2770 = !DILocation(line: 1296, column: 31, scope: !2771)
!2771 = distinct !DILexicalBlock(scope: !2763, file: !2, line: 1295, column: 16)
!2772 = !DILocation(line: 1296, column: 26, scope: !2771)
!2773 = !DILocation(line: 1296, column: 26, scope: !2771, atomGroup: 81, atomRank: 2)
!2774 = !DILocation(line: 1299, column: 58, scope: !2592)
!2775 = !DILocation(line: 1299, column: 34, scope: !2592, atomGroup: 82, atomRank: 2)
!2776 = !DILocation(line: 0, scope: !2592)
!2777 = !DILocation(line: 1299, column: 94, scope: !2592)
!2778 = !DILocation(line: 1299, column: 135, scope: !2593, atomGroup: 84, atomRank: 2)
!2779 = !DILocation(line: 1299, column: 135, scope: !2593, atomGroup: 84, atomRank: 1)
!2780 = !DILocation(line: 1300, column: 20, scope: !2781, atomGroup: 85, atomRank: 1)
!2781 = distinct !DILexicalBlock(scope: !2593, file: !2, line: 1299, column: 141)
!2782 = !DILocation(line: 1301, column: 9, scope: !2781, atomGroup: 86, atomRank: 1)
!2783 = !DILocation(line: 1304, column: 1, scope: !2574)
!2784 = !DILocation(line: 1304, column: 1, scope: !2574, atomGroup: 88, atomRank: 1)
!2785 = !DISubprogram(name: "BtlCharApi_GetOppSkillClass", scope: !2, file: !2, line: 759, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2786 = !DISubprogram(name: "BtlCharApi_GetUnkE40", scope: !2, file: !2, line: 765, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2787 = distinct !DISubprogram(name: "AiThCond_WeightedIfBit0", scope: !2, file: !2, line: 1307, type: !471, scopeLine: 1307, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2788, keyInstructions: true)
!2788 = !{!2789, !2790}
!2789 = !DILocalVariable(name: "ai", arg: 1, scope: !2787, file: !2, line: 1307, type: !473)
!2790 = !DILocalVariable(name: "arg", arg: 2, scope: !2787, file: !2, line: 1307, type: !28)
!2791 = !DILocation(line: 0, scope: !2787)
!2792 = !DILocation(line: 1308, column: 38, scope: !2793)
!2793 = distinct !DILexicalBlock(scope: !2787, file: !2, line: 1308, column: 9)
!2794 = !DILocation(line: 1308, column: 9, scope: !2793)
!2795 = !DILocation(line: 1308, column: 45, scope: !2793)
!2796 = !DILocation(line: 1308, column: 45, scope: !2793, atomGroup: 1, atomRank: 2)
!2797 = !DILocation(line: 1308, column: 45, scope: !2793, atomGroup: 1, atomRank: 1)
!2798 = !DILocation(line: 1309, column: 16, scope: !2799, atomGroup: 2, atomRank: 2)
!2799 = distinct !DILexicalBlock(scope: !2793, file: !2, line: 1308, column: 50)
!2800 = !DILocation(line: 1309, column: 9, scope: !2799, atomGroup: 2, atomRank: 1)
!2801 = !DILocation(line: 1312, column: 1, scope: !2787, atomGroup: 4, atomRank: 1)
!2802 = distinct !DISubprogram(name: "AiThCond_MiscRate0Or3", scope: !2, file: !2, line: 1316, type: !471, scopeLine: 1316, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2803, keyInstructions: true)
!2803 = !{!2804, !2805, !2806, !2807, !2808, !2809, !2810, !2811, !2812}
!2804 = !DILocalVariable(name: "ai", arg: 1, scope: !2802, file: !2, line: 1316, type: !473)
!2805 = !DILocalVariable(name: "arg", arg: 2, scope: !2802, file: !2, line: 1316, type: !28)
!2806 = !DILocalVariable(name: "seq", scope: !2802, file: !2, line: 1317, type: !2062)
!2807 = !DILocalVariable(name: "prof", scope: !2802, file: !2, line: 1318, type: !32)
!2808 = !DILocalVariable(name: "lo", scope: !2802, file: !2, line: 1319, type: !32)
!2809 = !DILocalVariable(name: "hi", scope: !2802, file: !2, line: 1320, type: !32)
!2810 = !DILocalVariable(name: "roll", scope: !2802, file: !2, line: 1321, type: !10)
!2811 = !DILocalVariable(name: "stage", scope: !2802, file: !2, line: 1322, type: !10)
!2812 = !DILocalVariable(name: "chance", scope: !2802, file: !2, line: 1323, type: !10)
!2813 = !DILocation(line: 0, scope: !2802)
!2814 = !DILocation(line: 1317, column: 41, scope: !2802, atomGroup: 1, atomRank: 3)
!2815 = !DILocation(line: 1317, column: 36, scope: !2802, atomGroup: 1, atomRank: 2)
!2816 = !DILocation(line: 1318, column: 61, scope: !2802)
!2817 = !DILocation(line: 1318, column: 70, scope: !2802)
!2818 = !DILocation(line: 1318, column: 76, scope: !2802)
!2819 = !DILocation(line: 1318, column: 90, scope: !2802)
!2820 = !DILocation(line: 1318, column: 33, scope: !2802)
!2821 = !DILocation(line: 1318, column: 33, scope: !2802, atomGroup: 2, atomRank: 2)
!2822 = !DILocation(line: 1321, column: 16, scope: !2802, atomGroup: 5, atomRank: 2)
!2823 = !DILocation(line: 1322, column: 17, scope: !2802, atomGroup: 6, atomRank: 2)
!2824 = !DILocation(line: 1325, column: 5, scope: !2802, atomGroup: 7, atomRank: 1)
!2825 = !DILocation(line: 1320, column: 35, scope: !2802, atomGroup: 4, atomRank: 2)
!2826 = !DILocation(line: 1319, column: 35, scope: !2802, atomGroup: 3, atomRank: 2)
!2827 = !DILocation(line: 1327, column: 41, scope: !2828)
!2828 = distinct !DILexicalBlock(scope: !2802, file: !2, line: 1325, column: 18)
!2829 = !DILocation(line: 1327, column: 48, scope: !2828)
!2830 = !DILocation(line: 1327, column: 55, scope: !2828)
!2831 = !DILocation(line: 1327, column: 18, scope: !2828, atomGroup: 8, atomRank: 2)
!2832 = !DILocation(line: 1328, column: 9, scope: !2828, atomGroup: 9, atomRank: 1)
!2833 = !DILocation(line: 1330, column: 41, scope: !2828)
!2834 = !DILocation(line: 1330, column: 48, scope: !2828)
!2835 = !DILocation(line: 1330, column: 55, scope: !2828)
!2836 = !DILocation(line: 1330, column: 18, scope: !2828, atomGroup: 10, atomRank: 2)
!2837 = !DILocation(line: 1331, column: 9, scope: !2828, atomGroup: 11, atomRank: 1)
!2838 = !DILocation(line: 0, scope: !2828)
!2839 = !DILocation(line: 1336, column: 15, scope: !2840, atomGroup: 14, atomRank: 2)
!2840 = distinct !DILexicalBlock(scope: !2802, file: !2, line: 1336, column: 9)
!2841 = !DILocation(line: 1336, column: 20, scope: !2840, atomGroup: 14, atomRank: 1)
!2842 = !DILocation(line: 1336, column: 65, scope: !2840)
!2843 = !DILocation(line: 1336, column: 49, scope: !2840)
!2844 = !DILocation(line: 1336, column: 23, scope: !2840)
!2845 = !DILocation(line: 1336, column: 77, scope: !2840, atomGroup: 15, atomRank: 2)
!2846 = !DILocation(line: 1336, column: 20, scope: !2840, atomGroup: 15, atomRank: 1)
!2847 = !DILocation(line: 1339, column: 10, scope: !2802)
!2848 = !DILocation(line: 1339, column: 15, scope: !2802, atomGroup: 17, atomRank: 1)
!2849 = !DILocation(line: 1340, column: 10, scope: !2802)
!2850 = !DILocation(line: 1340, column: 20, scope: !2802, atomGroup: 18, atomRank: 1)
!2851 = !DILocation(line: 1341, column: 17, scope: !2802, atomGroup: 19, atomRank: 3)
!2852 = !DILocation(line: 1341, column: 17, scope: !2802, atomGroup: 19, atomRank: 2)
!2853 = !DILocation(line: 1341, column: 5, scope: !2802, atomGroup: 19, atomRank: 1)
!2854 = !DILocation(line: 1342, column: 1, scope: !2802, atomGroup: 20, atomRank: 1)
!2855 = distinct !DISubprogram(name: "AiThCond_MiscRate1", scope: !2, file: !2, line: 1345, type: !471, scopeLine: 1345, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2856, keyInstructions: true)
!2856 = !{!2857, !2858, !2859, !2860, !2861, !2862}
!2857 = !DILocalVariable(name: "ai", arg: 1, scope: !2855, file: !2, line: 1345, type: !473)
!2858 = !DILocalVariable(name: "arg", arg: 2, scope: !2855, file: !2, line: 1345, type: !28)
!2859 = !DILocalVariable(name: "prof", scope: !2855, file: !2, line: 1346, type: !32)
!2860 = !DILocalVariable(name: "chance", scope: !2855, file: !2, line: 1347, type: !10)
!2861 = !DILocalVariable(name: "roll", scope: !2855, file: !2, line: 1348, type: !10)
!2862 = !DILocalVariable(name: "seq", scope: !2855, file: !2, line: 1349, type: !2062)
!2863 = !DILocation(line: 0, scope: !2855)
!2864 = !DILocation(line: 1346, column: 61, scope: !2855)
!2865 = !DILocation(line: 1346, column: 70, scope: !2855)
!2866 = !DILocation(line: 1346, column: 76, scope: !2855)
!2867 = !DILocation(line: 1346, column: 90, scope: !2855)
!2868 = !DILocation(line: 1346, column: 33, scope: !2855)
!2869 = !DILocation(line: 1346, column: 33, scope: !2855, atomGroup: 1, atomRank: 2)
!2870 = !DILocation(line: 1347, column: 41, scope: !2855)
!2871 = !DILocation(line: 1347, column: 48, scope: !2855)
!2872 = !DILocation(line: 1347, column: 61, scope: !2855)
!2873 = !DILocation(line: 1347, column: 18, scope: !2855, atomGroup: 2, atomRank: 2)
!2874 = !DILocation(line: 1348, column: 16, scope: !2855, atomGroup: 3, atomRank: 2)
!2875 = !DILocation(line: 1349, column: 41, scope: !2855, atomGroup: 4, atomRank: 3)
!2876 = !DILocation(line: 1349, column: 36, scope: !2855, atomGroup: 4, atomRank: 2)
!2877 = !DILocation(line: 1351, column: 10, scope: !2855)
!2878 = !DILocation(line: 1351, column: 15, scope: !2855, atomGroup: 5, atomRank: 1)
!2879 = !DILocation(line: 1352, column: 10, scope: !2855)
!2880 = !DILocation(line: 1352, column: 20, scope: !2855, atomGroup: 6, atomRank: 1)
!2881 = !DILocation(line: 1353, column: 17, scope: !2855, atomGroup: 8, atomRank: 3)
!2882 = !DILocation(line: 1353, column: 17, scope: !2855, atomGroup: 8, atomRank: 2)
!2883 = !DILocation(line: 1353, column: 5, scope: !2855, atomGroup: 8, atomRank: 1)
!2884 = distinct !DISubprogram(name: "AiThCond_MiscRate2", scope: !2, file: !2, line: 1357, type: !471, scopeLine: 1357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2885, keyInstructions: true)
!2885 = !{!2886, !2887, !2888, !2889, !2890, !2891}
!2886 = !DILocalVariable(name: "ai", arg: 1, scope: !2884, file: !2, line: 1357, type: !473)
!2887 = !DILocalVariable(name: "arg", arg: 2, scope: !2884, file: !2, line: 1357, type: !28)
!2888 = !DILocalVariable(name: "prof", scope: !2884, file: !2, line: 1358, type: !32)
!2889 = !DILocalVariable(name: "chance", scope: !2884, file: !2, line: 1359, type: !10)
!2890 = !DILocalVariable(name: "roll", scope: !2884, file: !2, line: 1360, type: !10)
!2891 = !DILocalVariable(name: "seq", scope: !2884, file: !2, line: 1361, type: !2062)
!2892 = !DILocation(line: 0, scope: !2884)
!2893 = !DILocation(line: 1358, column: 61, scope: !2884)
!2894 = !DILocation(line: 1358, column: 70, scope: !2884)
!2895 = !DILocation(line: 1358, column: 76, scope: !2884)
!2896 = !DILocation(line: 1358, column: 90, scope: !2884)
!2897 = !DILocation(line: 1358, column: 33, scope: !2884)
!2898 = !DILocation(line: 1358, column: 33, scope: !2884, atomGroup: 1, atomRank: 2)
!2899 = !DILocation(line: 1359, column: 41, scope: !2884)
!2900 = !DILocation(line: 1359, column: 48, scope: !2884)
!2901 = !DILocation(line: 1359, column: 61, scope: !2884)
!2902 = !DILocation(line: 1359, column: 18, scope: !2884, atomGroup: 2, atomRank: 2)
!2903 = !DILocation(line: 1360, column: 16, scope: !2884, atomGroup: 3, atomRank: 2)
!2904 = !DILocation(line: 1361, column: 41, scope: !2884, atomGroup: 4, atomRank: 3)
!2905 = !DILocation(line: 1361, column: 36, scope: !2884, atomGroup: 4, atomRank: 2)
!2906 = !DILocation(line: 1363, column: 10, scope: !2884)
!2907 = !DILocation(line: 1363, column: 15, scope: !2884, atomGroup: 5, atomRank: 1)
!2908 = !DILocation(line: 1364, column: 10, scope: !2884)
!2909 = !DILocation(line: 1364, column: 20, scope: !2884, atomGroup: 6, atomRank: 1)
!2910 = !DILocation(line: 1365, column: 17, scope: !2884, atomGroup: 8, atomRank: 3)
!2911 = !DILocation(line: 1365, column: 17, scope: !2884, atomGroup: 8, atomRank: 2)
!2912 = !DILocation(line: 1365, column: 5, scope: !2884, atomGroup: 8, atomRank: 1)
!2913 = distinct !DISubprogram(name: "AiThCond_MiscRate4", scope: !2, file: !2, line: 1369, type: !471, scopeLine: 1369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2914, keyInstructions: true)
!2914 = !{!2915, !2916, !2917, !2918, !2919, !2920}
!2915 = !DILocalVariable(name: "ai", arg: 1, scope: !2913, file: !2, line: 1369, type: !473)
!2916 = !DILocalVariable(name: "arg", arg: 2, scope: !2913, file: !2, line: 1369, type: !28)
!2917 = !DILocalVariable(name: "prof", scope: !2913, file: !2, line: 1370, type: !32)
!2918 = !DILocalVariable(name: "chance", scope: !2913, file: !2, line: 1371, type: !10)
!2919 = !DILocalVariable(name: "roll", scope: !2913, file: !2, line: 1372, type: !10)
!2920 = !DILocalVariable(name: "seq", scope: !2913, file: !2, line: 1373, type: !2062)
!2921 = !DILocation(line: 0, scope: !2913)
!2922 = !DILocation(line: 1370, column: 61, scope: !2913)
!2923 = !DILocation(line: 1370, column: 70, scope: !2913)
!2924 = !DILocation(line: 1370, column: 76, scope: !2913)
!2925 = !DILocation(line: 1370, column: 90, scope: !2913)
!2926 = !DILocation(line: 1370, column: 33, scope: !2913)
!2927 = !DILocation(line: 1370, column: 33, scope: !2913, atomGroup: 1, atomRank: 2)
!2928 = !DILocation(line: 1371, column: 41, scope: !2913)
!2929 = !DILocation(line: 1371, column: 48, scope: !2913)
!2930 = !DILocation(line: 1371, column: 61, scope: !2913)
!2931 = !DILocation(line: 1371, column: 18, scope: !2913, atomGroup: 2, atomRank: 2)
!2932 = !DILocation(line: 1372, column: 16, scope: !2913, atomGroup: 3, atomRank: 2)
!2933 = !DILocation(line: 1373, column: 41, scope: !2913, atomGroup: 4, atomRank: 3)
!2934 = !DILocation(line: 1373, column: 36, scope: !2913, atomGroup: 4, atomRank: 2)
!2935 = !DILocation(line: 1375, column: 10, scope: !2913)
!2936 = !DILocation(line: 1375, column: 15, scope: !2913, atomGroup: 5, atomRank: 1)
!2937 = !DILocation(line: 1376, column: 10, scope: !2913)
!2938 = !DILocation(line: 1376, column: 20, scope: !2913, atomGroup: 6, atomRank: 1)
!2939 = !DILocation(line: 1377, column: 17, scope: !2913, atomGroup: 8, atomRank: 3)
!2940 = !DILocation(line: 1377, column: 17, scope: !2913, atomGroup: 8, atomRank: 2)
!2941 = !DILocation(line: 1377, column: 5, scope: !2913, atomGroup: 8, atomRank: 1)
!2942 = distinct !DISubprogram(name: "AiThCond_React4000", scope: !2, file: !2, line: 1381, type: !471, scopeLine: 1381, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2943, keyInstructions: true)
!2943 = !{!2944, !2945, !2946, !2947, !2948, !2949}
!2944 = !DILocalVariable(name: "ai", arg: 1, scope: !2942, file: !2, line: 1381, type: !473)
!2945 = !DILocalVariable(name: "arg", arg: 2, scope: !2942, file: !2, line: 1381, type: !28)
!2946 = !DILocalVariable(name: "seq", scope: !2942, file: !2, line: 1382, type: !2062)
!2947 = !DILocalVariable(name: "prof", scope: !2942, file: !2, line: 1383, type: !32)
!2948 = !DILocalVariable(name: "chance", scope: !2942, file: !2, line: 1384, type: !10)
!2949 = !DILocalVariable(name: "roll", scope: !2942, file: !2, line: 1385, type: !10)
!2950 = !DILocation(line: 0, scope: !2942)
!2951 = !DILocation(line: 1382, column: 41, scope: !2942, atomGroup: 1, atomRank: 3)
!2952 = !DILocation(line: 1382, column: 36, scope: !2942, atomGroup: 1, atomRank: 2)
!2953 = !DILocation(line: 1383, column: 61, scope: !2942)
!2954 = !DILocation(line: 1383, column: 70, scope: !2942)
!2955 = !DILocation(line: 1383, column: 76, scope: !2942)
!2956 = !DILocation(line: 1383, column: 90, scope: !2942)
!2957 = !DILocation(line: 1383, column: 33, scope: !2942)
!2958 = !DILocation(line: 1383, column: 33, scope: !2942, atomGroup: 2, atomRank: 2)
!2959 = !DILocation(line: 1384, column: 41, scope: !2942)
!2960 = !DILocation(line: 1384, column: 48, scope: !2942)
!2961 = !DILocation(line: 1384, column: 61, scope: !2942)
!2962 = !DILocation(line: 1384, column: 18, scope: !2942, atomGroup: 3, atomRank: 2)
!2963 = !DILocation(line: 1385, column: 16, scope: !2942, atomGroup: 4, atomRank: 2)
!2964 = !DILocation(line: 0, scope: !483, inlinedAt: !2965)
!2965 = distinct !DILocation(line: 1387, column: 5, scope: !2942)
!2966 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !2965)
!2967 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !2965)
!2968 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !2965)
!2969 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !2965, atomGroup: 1, atomRank: 2)
!2970 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !2965)
!2971 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !2965)
!2972 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !2965, atomGroup: 2, atomRank: 2)
!2973 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !2965, atomGroup: 3, atomRank: 3)
!2974 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !2965, atomGroup: 3, atomRank: 2)
!2975 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !2965)
!2976 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !2965)
!2977 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !2965, atomGroup: 4, atomRank: 3)
!2978 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !2965, atomGroup: 4, atomRank: 2)
!2979 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !2965)
!2980 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !2965, atomGroup: 5, atomRank: 1)
!2981 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !2965)
!2982 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !2965, atomGroup: 6, atomRank: 1)
!2983 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !2965)
!2984 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !2965)
!2985 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !2965, atomGroup: 7, atomRank: 2)
!2986 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !2965, atomGroup: 7, atomRank: 1)
!2987 = !DILocation(line: 1388, column: 10, scope: !2942)
!2988 = !DILocation(line: 1388, column: 15, scope: !2942, atomGroup: 5, atomRank: 1)
!2989 = !DILocation(line: 1389, column: 10, scope: !2942)
!2990 = !DILocation(line: 1389, column: 20, scope: !2942, atomGroup: 6, atomRank: 1)
!2991 = !DILocation(line: 1390, column: 17, scope: !2942, atomGroup: 8, atomRank: 3)
!2992 = !DILocation(line: 1390, column: 17, scope: !2942, atomGroup: 8, atomRank: 2)
!2993 = !DILocation(line: 1390, column: 5, scope: !2942, atomGroup: 8, atomRank: 1)
!2994 = distinct !DISubprogram(name: "AiThCond_React8000", scope: !2, file: !2, line: 1394, type: !471, scopeLine: 1394, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2995, keyInstructions: true)
!2995 = !{!2996, !2997, !2998, !2999, !3000, !3001}
!2996 = !DILocalVariable(name: "ai", arg: 1, scope: !2994, file: !2, line: 1394, type: !473)
!2997 = !DILocalVariable(name: "arg", arg: 2, scope: !2994, file: !2, line: 1394, type: !28)
!2998 = !DILocalVariable(name: "seq", scope: !2994, file: !2, line: 1395, type: !2062)
!2999 = !DILocalVariable(name: "prof", scope: !2994, file: !2, line: 1396, type: !32)
!3000 = !DILocalVariable(name: "chance", scope: !2994, file: !2, line: 1397, type: !10)
!3001 = !DILocalVariable(name: "roll", scope: !2994, file: !2, line: 1398, type: !10)
!3002 = !DILocation(line: 0, scope: !2994)
!3003 = !DILocation(line: 1395, column: 41, scope: !2994, atomGroup: 1, atomRank: 3)
!3004 = !DILocation(line: 1395, column: 36, scope: !2994, atomGroup: 1, atomRank: 2)
!3005 = !DILocation(line: 1396, column: 61, scope: !2994)
!3006 = !DILocation(line: 1396, column: 70, scope: !2994)
!3007 = !DILocation(line: 1396, column: 76, scope: !2994)
!3008 = !DILocation(line: 1396, column: 90, scope: !2994)
!3009 = !DILocation(line: 1396, column: 33, scope: !2994)
!3010 = !DILocation(line: 1396, column: 33, scope: !2994, atomGroup: 2, atomRank: 2)
!3011 = !DILocation(line: 1397, column: 41, scope: !2994)
!3012 = !DILocation(line: 1397, column: 48, scope: !2994)
!3013 = !DILocation(line: 1397, column: 61, scope: !2994)
!3014 = !DILocation(line: 1397, column: 18, scope: !2994, atomGroup: 3, atomRank: 2)
!3015 = !DILocation(line: 1398, column: 16, scope: !2994, atomGroup: 4, atomRank: 2)
!3016 = !DILocation(line: 0, scope: !483, inlinedAt: !3017)
!3017 = distinct !DILocation(line: 1400, column: 5, scope: !2994)
!3018 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !3017)
!3019 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !3017)
!3020 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !3017)
!3021 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !3017, atomGroup: 1, atomRank: 2)
!3022 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !3017)
!3023 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !3017)
!3024 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !3017, atomGroup: 2, atomRank: 2)
!3025 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !3017, atomGroup: 3, atomRank: 3)
!3026 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !3017, atomGroup: 3, atomRank: 2)
!3027 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !3017)
!3028 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !3017)
!3029 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !3017, atomGroup: 4, atomRank: 3)
!3030 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !3017, atomGroup: 4, atomRank: 2)
!3031 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !3017)
!3032 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !3017, atomGroup: 5, atomRank: 1)
!3033 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !3017)
!3034 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !3017, atomGroup: 6, atomRank: 1)
!3035 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !3017)
!3036 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !3017)
!3037 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !3017, atomGroup: 7, atomRank: 2)
!3038 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !3017, atomGroup: 7, atomRank: 1)
!3039 = !DILocation(line: 1401, column: 10, scope: !2994)
!3040 = !DILocation(line: 1401, column: 15, scope: !2994, atomGroup: 5, atomRank: 1)
!3041 = !DILocation(line: 1402, column: 10, scope: !2994)
!3042 = !DILocation(line: 1402, column: 20, scope: !2994, atomGroup: 6, atomRank: 1)
!3043 = !DILocation(line: 1403, column: 17, scope: !2994, atomGroup: 8, atomRank: 3)
!3044 = !DILocation(line: 1403, column: 17, scope: !2994, atomGroup: 8, atomRank: 2)
!3045 = !DILocation(line: 1403, column: 5, scope: !2994, atomGroup: 8, atomRank: 1)
!3046 = distinct !DISubprogram(name: "AiThCond_Basic", scope: !2, file: !2, line: 1407, type: !471, scopeLine: 1407, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3047, keyInstructions: true)
!3047 = !{!3048, !3049}
!3048 = !DILocalVariable(name: "ai", arg: 1, scope: !3046, file: !2, line: 1407, type: !473)
!3049 = !DILocalVariable(name: "arg", arg: 2, scope: !3046, file: !2, line: 1407, type: !28)
!3050 = !DILocation(line: 0, scope: !3046)
!3051 = !DILocation(line: 1408, column: 12, scope: !3046, atomGroup: 1, atomRank: 2)
!3052 = !DILocation(line: 1408, column: 5, scope: !3046, atomGroup: 1, atomRank: 1)
!3053 = distinct !DISubprogram(name: "AiThCond_Weighted", scope: !2, file: !2, line: 1412, type: !471, scopeLine: 1412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3054, keyInstructions: true)
!3054 = !{!3055, !3056}
!3055 = !DILocalVariable(name: "ai", arg: 1, scope: !3053, file: !2, line: 1412, type: !473)
!3056 = !DILocalVariable(name: "arg", arg: 2, scope: !3053, file: !2, line: 1412, type: !28)
!3057 = !DILocation(line: 0, scope: !3053)
!3058 = !DILocation(line: 1413, column: 12, scope: !3053, atomGroup: 1, atomRank: 2)
!3059 = !DILocation(line: 1413, column: 5, scope: !3053, atomGroup: 1, atomRank: 1)
!3060 = distinct !DISubprogram(name: "AiThCond_WeightedByHeight", scope: !2, file: !2, line: 1417, type: !471, scopeLine: 1417, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3061, keyInstructions: true)
!3061 = !{!3062, !3063, !3064, !3065, !3066, !3067, !3075, !3076}
!3062 = !DILocalVariable(name: "ai", arg: 1, scope: !3060, file: !2, line: 1417, type: !473)
!3063 = !DILocalVariable(name: "arg", arg: 2, scope: !3060, file: !2, line: 1417, type: !28)
!3064 = !DILocalVariable(name: "st", scope: !3060, file: !2, line: 1418, type: !2222)
!3065 = !DILocalVariable(name: "plan", scope: !3060, file: !2, line: 1419, type: !2060)
!3066 = !DILocalVariable(name: "height", scope: !3060, file: !2, line: 1420, type: !13)
!3067 = !DILocalVariable(name: "pos", scope: !3060, file: !2, line: 1421, type: !3068)
!3068 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThVec", file: !49, line: 21, baseType: !3069)
!3069 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThVec", file: !49, line: 16, size: 128, align: 64, elements: !3070)
!3070 = !{!3071, !3072, !3073, !3074}
!3071 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !3069, file: !49, line: 17, baseType: !13, size: 32)
!3072 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !3069, file: !49, line: 18, baseType: !13, size: 32, offset: 32)
!3073 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !3069, file: !49, line: 19, baseType: !13, size: 32, offset: 64)
!3074 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !3069, file: !49, line: 20, baseType: !13, size: 32, offset: 96)
!3075 = !DILocalVariable(name: "opp", scope: !3060, file: !2, line: 1422, type: !3068)
!3076 = !DILocalVariable(name: "dy", scope: !3060, file: !2, line: 1423, type: !13)
!3077 = distinct !DIAssignID()
!3078 = !DILocation(line: 0, scope: !3060)
!3079 = distinct !DIAssignID()
!3080 = !DILocation(line: 1418, column: 43, scope: !3060, atomGroup: 1, atomRank: 3)
!3081 = !DILocation(line: 1418, column: 38, scope: !3060, atomGroup: 1, atomRank: 2)
!3082 = !DILocation(line: 1419, column: 43, scope: !3060, atomGroup: 2, atomRank: 3)
!3083 = !DILocation(line: 1419, column: 38, scope: !3060, atomGroup: 2, atomRank: 2)
!3084 = !DILocation(line: 1420, column: 43, scope: !3060)
!3085 = !DILocation(line: 1420, column: 18, scope: !3060, atomGroup: 3, atomRank: 2)
!3086 = !DILocation(line: 1421, column: 5, scope: !3060)
!3087 = !DILocation(line: 1422, column: 5, scope: !3060)
!3088 = !DILocation(line: 1425, column: 27, scope: !3060)
!3089 = !DILocation(line: 1425, column: 5, scope: !3060)
!3090 = !DILocation(line: 1426, column: 40, scope: !3060)
!3091 = !DILocation(line: 1426, column: 24, scope: !3060)
!3092 = !DILocation(line: 1426, column: 5, scope: !3060)
!3093 = !DILocation(line: 1427, column: 14, scope: !3060)
!3094 = !DILocation(line: 1427, column: 22, scope: !3060)
!3095 = !DILocation(line: 1427, column: 16, scope: !3060, atomGroup: 4, atomRank: 2)
!3096 = !DILocation(line: 1428, column: 30, scope: !3060)
!3097 = !DILocation(line: 1428, column: 13, scope: !3060)
!3098 = !DILocation(line: 1428, column: 13, scope: !3060, atomGroup: 5, atomRank: 2)
!3099 = !DILocation(line: 1428, column: 5, scope: !3060, atomGroup: 5, atomRank: 1)
!3100 = !DILocation(line: 1431, column: 27, scope: !3101)
!3101 = distinct !DILexicalBlock(scope: !3102, file: !2, line: 1431, column: 13)
!3102 = distinct !DILexicalBlock(scope: !3060, file: !2, line: 1428, column: 37)
!3103 = !DILocation(line: 1431, column: 19, scope: !3101, atomGroup: 6, atomRank: 2)
!3104 = !DILocation(line: 1431, column: 19, scope: !3101, atomGroup: 6, atomRank: 1)
!3105 = !DILocation(line: 1434, column: 19, scope: !3106)
!3106 = distinct !DILexicalBlock(scope: !3102, file: !2, line: 1434, column: 13)
!3107 = !DILocation(line: 1434, column: 25, scope: !3106)
!3108 = !DILocation(line: 1434, column: 25, scope: !3106, atomGroup: 8, atomRank: 2)
!3109 = !DILocation(line: 1434, column: 13, scope: !3106, atomGroup: 8, atomRank: 1)
!3110 = !DILocation(line: 1439, column: 27, scope: !3111)
!3111 = distinct !DILexicalBlock(scope: !3102, file: !2, line: 1439, column: 13)
!3112 = !DILocation(line: 1439, column: 19, scope: !3111, atomGroup: 11, atomRank: 2)
!3113 = !DILocation(line: 1439, column: 19, scope: !3111, atomGroup: 11, atomRank: 1)
!3114 = !DILocation(line: 1442, column: 19, scope: !3115)
!3115 = distinct !DILexicalBlock(scope: !3102, file: !2, line: 1442, column: 13)
!3116 = !DILocation(line: 1442, column: 25, scope: !3115)
!3117 = !DILocation(line: 1442, column: 25, scope: !3115, atomGroup: 13, atomRank: 2)
!3118 = !DILocation(line: 1442, column: 13, scope: !3115, atomGroup: 13, atomRank: 1)
!3119 = !DILocation(line: 1447, column: 56, scope: !3120)
!3120 = distinct !DILexicalBlock(scope: !3102, file: !2, line: 1447, column: 13)
!3121 = !DILocation(line: 1447, column: 40, scope: !3120)
!3122 = !DILocation(line: 1447, column: 13, scope: !3120)
!3123 = !DILocation(line: 1447, column: 65, scope: !3120, atomGroup: 16, atomRank: 2)
!3124 = !DILocation(line: 1447, column: 65, scope: !3120, atomGroup: 16, atomRank: 1)
!3125 = !DILocation(line: 1450, column: 41, scope: !3126)
!3126 = distinct !DILexicalBlock(scope: !3102, file: !2, line: 1450, column: 13)
!3127 = !DILocation(line: 1450, column: 50, scope: !3126)
!3128 = !DILocation(line: 1450, column: 98, scope: !3126)
!3129 = !DILocation(line: 1450, column: 135, scope: !3126)
!3130 = !DILocation(line: 1450, column: 110, scope: !3126)
!3131 = !DILocation(line: 1450, column: 108, scope: !3126)
!3132 = !DILocation(line: 1450, column: 59, scope: !3126, atomGroup: 18, atomRank: 2)
!3133 = !DILocation(line: 1450, column: 59, scope: !3126, atomGroup: 18, atomRank: 1)
!3134 = !DILocation(line: 1456, column: 13, scope: !3135)
!3135 = distinct !DILexicalBlock(scope: !3102, file: !2, line: 1456, column: 13)
!3136 = !DILocation(line: 1456, column: 45, scope: !3135, atomGroup: 23, atomRank: 2)
!3137 = !DILocation(line: 1456, column: 45, scope: !3135, atomGroup: 23, atomRank: 1)
!3138 = !DILocation(line: 1461, column: 12, scope: !3060, atomGroup: 26, atomRank: 2)
!3139 = !DILocation(line: 1461, column: 5, scope: !3060, atomGroup: 26, atomRank: 1)
!3140 = !DILocation(line: 1462, column: 1, scope: !3060)
!3141 = !DILocation(line: 1462, column: 1, scope: !3060, atomGroup: 27, atomRank: 1)
!3142 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !2, file: !2, line: 749, type: !3143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3143 = !DISubroutineType(types: !3144)
!3144 = !{!13, !10}
!3145 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !2, file: !2, line: 750, type: !3146, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3146 = !DISubroutineType(types: !3147)
!3147 = !{null, !10, !3148}
!3148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3068, size: 64)
!3149 = !DISubprogram(name: "BtlCharApi_IsAnimFlag2800", scope: !2, file: !2, line: 762, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3150 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !2, file: !2, line: 752, type: !3143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3151 = !DISubprogram(name: "BtlAiSense_IsBehindOpponent", scope: !2, file: !2, line: 748, type: !2055, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3152 = distinct !DISubprogram(name: "AiThCond_ActRateByFlags", scope: !2, file: !2, line: 1466, type: !471, scopeLine: 1466, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3153, keyInstructions: true)
!3153 = !{!3154, !3155, !3156, !3157, !3158, !3159, !3160, !3161, !3162, !3163, !3164, !3165, !3166, !3167}
!3154 = !DILocalVariable(name: "ai", arg: 1, scope: !3152, file: !2, line: 1466, type: !473)
!3155 = !DILocalVariable(name: "arg", arg: 2, scope: !3152, file: !2, line: 1466, type: !28)
!3156 = !DILocalVariable(name: "idx", scope: !3152, file: !2, line: 1467, type: !10)
!3157 = !DILocalVariable(name: "seq", scope: !3152, file: !2, line: 1468, type: !2062)
!3158 = !DILocalVariable(name: "plan", scope: !3152, file: !2, line: 1469, type: !2060)
!3159 = !DILocalVariable(name: "roll", scope: !3152, file: !2, line: 1470, type: !10)
!3160 = !DILocalVariable(name: "prof", scope: !3152, file: !2, line: 1471, type: !428)
!3161 = !DILocalVariable(name: "code", scope: !3152, file: !2, line: 1472, type: !10)
!3162 = !DILocalVariable(name: "f", scope: !3152, file: !2, line: 1473, type: !190)
!3163 = !DILocalVariable(name: "act", scope: !3152, file: !2, line: 1474, type: !62)
!3164 = !DILocalVariable(name: "action", scope: !3152, file: !2, line: 1475, type: !136)
!3165 = !DILocalVariable(name: "cls", scope: !3152, file: !2, line: 1476, type: !422)
!3166 = !DILocalVariable(name: "chance", scope: !3152, file: !2, line: 1477, type: !10)
!3167 = !DILocalVariable(name: "i", scope: !3152, file: !2, line: 1478, type: !10)
!3168 = !DILocation(line: 0, scope: !3152)
!3169 = !DILocation(line: 1468, column: 41, scope: !3152, atomGroup: 2, atomRank: 3)
!3170 = !DILocation(line: 1468, column: 36, scope: !3152, atomGroup: 2, atomRank: 2)
!3171 = !DILocation(line: 1469, column: 43, scope: !3152, atomGroup: 3, atomRank: 3)
!3172 = !DILocation(line: 1469, column: 38, scope: !3152, atomGroup: 3, atomRank: 2)
!3173 = !DILocation(line: 1470, column: 16, scope: !3152, atomGroup: 4, atomRank: 2)
!3174 = !DILocation(line: 1471, column: 101, scope: !3152)
!3175 = !DILocation(line: 1471, column: 110, scope: !3152)
!3176 = !DILocation(line: 1471, column: 116, scope: !3152)
!3177 = !DILocation(line: 1471, column: 130, scope: !3152)
!3178 = !DILocation(line: 1471, column: 73, scope: !3152)
!3179 = !DILocation(line: 1471, column: 73, scope: !3152, atomGroup: 5, atomRank: 2)
!3180 = !DILocation(line: 1472, column: 22, scope: !3152)
!3181 = !DILocation(line: 1473, column: 39, scope: !3152)
!3182 = !DILocation(line: 1473, column: 13, scope: !3152, atomGroup: 7, atomRank: 2)
!3183 = !DILocation(line: 1474, column: 69, scope: !3152)
!3184 = !DILocation(line: 1474, column: 78, scope: !3152)
!3185 = !DILocation(line: 1474, column: 84, scope: !3152)
!3186 = !DILocation(line: 1474, column: 84, scope: !3152, atomGroup: 8, atomRank: 2)
!3187 = !DILocation(line: 1480, column: 14, scope: !3188, atomGroup: 9, atomRank: 2)
!3188 = distinct !DILexicalBlock(scope: !3152, file: !2, line: 1480, column: 9)
!3189 = !DILocation(line: 1480, column: 14, scope: !3188, atomGroup: 9, atomRank: 1)
!3190 = !DILocation(line: 1472, column: 27, scope: !3152, atomGroup: 6, atomRank: 2)
!3191 = !DILocation(line: 1484, column: 21, scope: !3192)
!3192 = distinct !DILexicalBlock(scope: !3193, file: !2, line: 1484, column: 13)
!3193 = distinct !DILexicalBlock(scope: !3194, file: !2, line: 1483, column: 30)
!3194 = distinct !DILexicalBlock(scope: !3152, file: !2, line: 1483, column: 5)
!3195 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 14, atomRank: 2)
!3196 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 14, atomRank: 1)
!3197 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 171, atomRank: 2)
!3198 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 171, atomRank: 1)
!3199 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 175, atomRank: 2)
!3200 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 175, atomRank: 1)
!3201 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 179, atomRank: 2)
!3202 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 179, atomRank: 1)
!3203 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 183, atomRank: 2)
!3204 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 183, atomRank: 1)
!3205 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 187, atomRank: 2)
!3206 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 187, atomRank: 1)
!3207 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 191, atomRank: 2)
!3208 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 191, atomRank: 1)
!3209 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 195, atomRank: 2)
!3210 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 195, atomRank: 1)
!3211 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 199, atomRank: 2)
!3212 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 199, atomRank: 1)
!3213 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 203, atomRank: 2)
!3214 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 203, atomRank: 1)
!3215 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 207, atomRank: 2)
!3216 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 207, atomRank: 1)
!3217 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 211, atomRank: 2)
!3218 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 211, atomRank: 1)
!3219 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 215, atomRank: 2)
!3220 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 215, atomRank: 1)
!3221 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 219, atomRank: 2)
!3222 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 219, atomRank: 1)
!3223 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 223, atomRank: 2)
!3224 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 223, atomRank: 1)
!3225 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 227, atomRank: 2)
!3226 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 227, atomRank: 1)
!3227 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 231, atomRank: 2)
!3228 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 231, atomRank: 1)
!3229 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 235, atomRank: 2)
!3230 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 235, atomRank: 1)
!3231 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 239, atomRank: 2)
!3232 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 239, atomRank: 1)
!3233 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 243, atomRank: 2)
!3234 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 243, atomRank: 1)
!3235 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 247, atomRank: 2)
!3236 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 247, atomRank: 1)
!3237 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 251, atomRank: 2)
!3238 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 251, atomRank: 1)
!3239 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 255, atomRank: 2)
!3240 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 255, atomRank: 1)
!3241 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 259, atomRank: 2)
!3242 = !DILocation(line: 1484, column: 18, scope: !3192, atomGroup: 259, atomRank: 1)
!3243 = !DILocation(line: 1488, column: 13, scope: !3244, atomGroup: 18, atomRank: 2)
!3244 = distinct !DILexicalBlock(scope: !3152, file: !2, line: 1488, column: 9)
!3245 = !DILocation(line: 1488, column: 13, scope: !3244, atomGroup: 18, atomRank: 1)
!3246 = !DILocation(line: 1491, column: 37, scope: !3152)
!3247 = !DILocation(line: 1491, column: 53, scope: !3152)
!3248 = !DILocation(line: 1491, column: 44, scope: !3152)
!3249 = !DILocation(line: 1491, column: 72, scope: !3152)
!3250 = !DILocation(line: 1491, column: 63, scope: !3152)
!3251 = !DILocation(line: 1491, column: 14, scope: !3152, atomGroup: 20, atomRank: 2)
!3252 = !DILocation(line: 1492, column: 10, scope: !3152)
!3253 = !DILocation(line: 1492, column: 15, scope: !3152, atomGroup: 21, atomRank: 1)
!3254 = !DILocation(line: 1493, column: 10, scope: !3152)
!3255 = !DILocation(line: 1493, column: 20, scope: !3152, atomGroup: 22, atomRank: 1)
!3256 = !DILocation(line: 1494, column: 16, scope: !3257, atomGroup: 23, atomRank: 2)
!3257 = distinct !DILexicalBlock(scope: !3152, file: !2, line: 1494, column: 9)
!3258 = !DILocation(line: 1494, column: 16, scope: !3257, atomGroup: 23, atomRank: 1)
!3259 = !DILocation(line: 1497, column: 42, scope: !3152)
!3260 = !DILocation(line: 1497, column: 17, scope: !3152, atomGroup: 25, atomRank: 2)
!3261 = !DILocation(line: 1498, column: 55, scope: !3152)
!3262 = !DILocation(line: 1498, column: 39, scope: !3152)
!3263 = !DILocation(line: 1498, column: 17, scope: !3152, atomGroup: 26, atomRank: 2)
!3264 = !DILocation(line: 1499, column: 80, scope: !3152)
!3265 = !DILocation(line: 1501, column: 30, scope: !3152)
!3266 = !DILocation(line: 1501, column: 13, scope: !3152)
!3267 = !DILocation(line: 1501, column: 13, scope: !3152, atomGroup: 29, atomRank: 2)
!3268 = !DILocation(line: 1501, column: 5, scope: !3152, atomGroup: 29, atomRank: 1)
!3269 = !DILocation(line: 1503, column: 17, scope: !3270)
!3270 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1503, column: 13)
!3271 = distinct !DILexicalBlock(scope: !3152, file: !2, line: 1501, column: 37)
!3272 = !DILocation(line: 1503, column: 17, scope: !3270, atomGroup: 30, atomRank: 2)
!3273 = !DILocation(line: 1503, column: 13, scope: !3270, atomGroup: 30, atomRank: 1)
!3274 = !DILocation(line: 1508, column: 17, scope: !3275)
!3275 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1508, column: 13)
!3276 = !DILocation(line: 1508, column: 17, scope: !3275, atomGroup: 33, atomRank: 2)
!3277 = !DILocation(line: 1508, column: 13, scope: !3275, atomGroup: 33, atomRank: 1)
!3278 = !DILocation(line: 1513, column: 17, scope: !3279)
!3279 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1513, column: 13)
!3280 = !DILocation(line: 1513, column: 17, scope: !3279, atomGroup: 36, atomRank: 2)
!3281 = !DILocation(line: 1513, column: 13, scope: !3279, atomGroup: 36, atomRank: 1)
!3282 = !DILocation(line: 1518, column: 17, scope: !3283)
!3283 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1518, column: 13)
!3284 = !DILocation(line: 1518, column: 17, scope: !3283, atomGroup: 39, atomRank: 2)
!3285 = !DILocation(line: 1518, column: 13, scope: !3283, atomGroup: 39, atomRank: 1)
!3286 = !DILocation(line: 1523, column: 17, scope: !3287)
!3287 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1523, column: 13)
!3288 = !DILocation(line: 1523, column: 17, scope: !3287, atomGroup: 42, atomRank: 2)
!3289 = !DILocation(line: 1523, column: 13, scope: !3287, atomGroup: 42, atomRank: 1)
!3290 = !DILocation(line: 1528, column: 17, scope: !3291)
!3291 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1528, column: 13)
!3292 = !DILocation(line: 1528, column: 17, scope: !3291, atomGroup: 45, atomRank: 2)
!3293 = !DILocation(line: 1528, column: 13, scope: !3291, atomGroup: 45, atomRank: 1)
!3294 = !DILocation(line: 1533, column: 17, scope: !3295)
!3295 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1533, column: 13)
!3296 = !DILocation(line: 1533, column: 17, scope: !3295, atomGroup: 48, atomRank: 2)
!3297 = !DILocation(line: 1533, column: 13, scope: !3295, atomGroup: 48, atomRank: 1)
!3298 = !DILocation(line: 1538, column: 17, scope: !3299)
!3299 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1538, column: 13)
!3300 = !DILocation(line: 1538, column: 17, scope: !3299, atomGroup: 51, atomRank: 2)
!3301 = !DILocation(line: 1538, column: 13, scope: !3299, atomGroup: 51, atomRank: 1)
!3302 = !DILocation(line: 1544, column: 17, scope: !3303)
!3303 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1544, column: 13)
!3304 = !DILocation(line: 1544, column: 17, scope: !3303, atomGroup: 54, atomRank: 2)
!3305 = !DILocation(line: 1544, column: 13, scope: !3303, atomGroup: 54, atomRank: 1)
!3306 = !DILocation(line: 1549, column: 17, scope: !3307)
!3307 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1549, column: 13)
!3308 = !DILocation(line: 1549, column: 17, scope: !3307, atomGroup: 57, atomRank: 2)
!3309 = !DILocation(line: 1549, column: 13, scope: !3307, atomGroup: 57, atomRank: 1)
!3310 = !DILocation(line: 1554, column: 17, scope: !3311)
!3311 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1554, column: 13)
!3312 = !DILocation(line: 1554, column: 17, scope: !3311, atomGroup: 60, atomRank: 2)
!3313 = !DILocation(line: 1554, column: 13, scope: !3311, atomGroup: 60, atomRank: 1)
!3314 = !DILocation(line: 1559, column: 17, scope: !3315)
!3315 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1559, column: 13)
!3316 = !DILocation(line: 1559, column: 17, scope: !3315, atomGroup: 63, atomRank: 2)
!3317 = !DILocation(line: 1559, column: 13, scope: !3315, atomGroup: 63, atomRank: 1)
!3318 = !DILocation(line: 1564, column: 17, scope: !3319)
!3319 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1564, column: 13)
!3320 = !DILocation(line: 1564, column: 17, scope: !3319, atomGroup: 66, atomRank: 2)
!3321 = !DILocation(line: 1564, column: 13, scope: !3319, atomGroup: 66, atomRank: 1)
!3322 = !DILocation(line: 1569, column: 17, scope: !3323)
!3323 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1569, column: 13)
!3324 = !DILocation(line: 1569, column: 17, scope: !3323, atomGroup: 69, atomRank: 2)
!3325 = !DILocation(line: 1569, column: 13, scope: !3323, atomGroup: 69, atomRank: 1)
!3326 = !DILocation(line: 1499, column: 14, scope: !3152)
!3327 = !DILocation(line: 1499, column: 14, scope: !3152, atomGroup: 27, atomRank: 2)
!3328 = !DILocation(line: 1574, column: 16, scope: !3329)
!3329 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1574, column: 13)
!3330 = !DILocation(line: 1574, column: 16, scope: !3329, atomGroup: 72, atomRank: 2)
!3331 = !DILocation(line: 1574, column: 27, scope: !3329, atomGroup: 72, atomRank: 1)
!3332 = !DILocation(line: 1579, column: 17, scope: !3333)
!3333 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1579, column: 13)
!3334 = !DILocation(line: 1579, column: 17, scope: !3333, atomGroup: 76, atomRank: 2)
!3335 = !DILocation(line: 1579, column: 13, scope: !3333, atomGroup: 76, atomRank: 1)
!3336 = !DILocation(line: 1584, column: 17, scope: !3337)
!3337 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1584, column: 13)
!3338 = !DILocation(line: 1584, column: 17, scope: !3337, atomGroup: 79, atomRank: 2)
!3339 = !DILocation(line: 1584, column: 13, scope: !3337, atomGroup: 79, atomRank: 1)
!3340 = !DILocation(line: 1589, column: 17, scope: !3341)
!3341 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1589, column: 13)
!3342 = !DILocation(line: 1589, column: 17, scope: !3341, atomGroup: 82, atomRank: 2)
!3343 = !DILocation(line: 1589, column: 13, scope: !3341, atomGroup: 82, atomRank: 1)
!3344 = !DILocation(line: 1500, column: 14, scope: !3152)
!3345 = !DILocation(line: 1500, column: 14, scope: !3152, atomGroup: 28, atomRank: 2)
!3346 = !DILocation(line: 1596, column: 16, scope: !3347)
!3347 = distinct !DILexicalBlock(scope: !3271, file: !2, line: 1596, column: 13)
!3348 = !DILocation(line: 1596, column: 16, scope: !3347, atomGroup: 86, atomRank: 2)
!3349 = !DILocation(line: 1596, column: 24, scope: !3347, atomGroup: 86, atomRank: 1)
!3350 = !DILocation(line: 1601, column: 5, scope: !3152, atomGroup: 90, atomRank: 1)
!3351 = !DILocation(line: 1602, column: 1, scope: !3152, atomGroup: 91, atomRank: 1)
!3352 = !DISubprogram(name: "BtlCharApi_GetUnk1288", scope: !2, file: !2, line: 742, type: !3353, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3353 = !DISubroutineType(types: !3354)
!3354 = !{!190, !10}
!3355 = distinct !DISubprogram(name: "AiThink_RollActRate", scope: !2, file: !2, line: 1606, type: !2215, scopeLine: 1606, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3356, keyInstructions: true)
!3356 = !{!3357, !3358, !3359, !3360, !3361, !3362, !3363}
!3357 = !DILocalVariable(name: "ai", arg: 1, scope: !3355, file: !2, line: 1606, type: !473)
!3358 = !DILocalVariable(name: "cond", arg: 2, scope: !3355, file: !2, line: 1606, type: !10)
!3359 = !DILocalVariable(name: "code", scope: !3355, file: !2, line: 1607, type: !10)
!3360 = !DILocalVariable(name: "roll", scope: !3355, file: !2, line: 1608, type: !10)
!3361 = !DILocalVariable(name: "prof", scope: !3355, file: !2, line: 1609, type: !428)
!3362 = !DILocalVariable(name: "idx", scope: !3355, file: !2, line: 1610, type: !10)
!3363 = !DILocalVariable(name: "i", scope: !3355, file: !2, line: 1611, type: !10)
!3364 = !DILocation(line: 0, scope: !3355)
!3365 = !DILocation(line: 1607, column: 21, scope: !3355, atomGroup: 1, atomRank: 2)
!3366 = !DILocation(line: 1608, column: 16, scope: !3355, atomGroup: 2, atomRank: 2)
!3367 = !DILocation(line: 1614, column: 21, scope: !3368)
!3368 = distinct !DILexicalBlock(scope: !3369, file: !2, line: 1614, column: 13)
!3369 = distinct !DILexicalBlock(scope: !3370, file: !2, line: 1613, column: 30)
!3370 = distinct !DILexicalBlock(scope: !3355, file: !2, line: 1613, column: 5)
!3371 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 8, atomRank: 2)
!3372 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 8, atomRank: 1)
!3373 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 265, atomRank: 2)
!3374 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 265, atomRank: 1)
!3375 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 269, atomRank: 2)
!3376 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 269, atomRank: 1)
!3377 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 273, atomRank: 2)
!3378 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 273, atomRank: 1)
!3379 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 277, atomRank: 2)
!3380 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 277, atomRank: 1)
!3381 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 281, atomRank: 2)
!3382 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 281, atomRank: 1)
!3383 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 285, atomRank: 2)
!3384 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 285, atomRank: 1)
!3385 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 289, atomRank: 2)
!3386 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 289, atomRank: 1)
!3387 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 293, atomRank: 2)
!3388 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 293, atomRank: 1)
!3389 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 297, atomRank: 2)
!3390 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 297, atomRank: 1)
!3391 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 301, atomRank: 2)
!3392 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 301, atomRank: 1)
!3393 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 305, atomRank: 2)
!3394 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 305, atomRank: 1)
!3395 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 309, atomRank: 2)
!3396 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 309, atomRank: 1)
!3397 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 313, atomRank: 2)
!3398 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 313, atomRank: 1)
!3399 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 317, atomRank: 2)
!3400 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 317, atomRank: 1)
!3401 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 321, atomRank: 2)
!3402 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 321, atomRank: 1)
!3403 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 325, atomRank: 2)
!3404 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 325, atomRank: 1)
!3405 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 329, atomRank: 2)
!3406 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 329, atomRank: 1)
!3407 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 333, atomRank: 2)
!3408 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 333, atomRank: 1)
!3409 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 337, atomRank: 2)
!3410 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 337, atomRank: 1)
!3411 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 341, atomRank: 2)
!3412 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 341, atomRank: 1)
!3413 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 345, atomRank: 2)
!3414 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 345, atomRank: 1)
!3415 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 349, atomRank: 2)
!3416 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 349, atomRank: 1)
!3417 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 353, atomRank: 2)
!3418 = !DILocation(line: 1614, column: 18, scope: !3368, atomGroup: 353, atomRank: 1)
!3419 = !DILocation(line: 1618, column: 13, scope: !3420, atomGroup: 12, atomRank: 2)
!3420 = distinct !DILexicalBlock(scope: !3355, file: !2, line: 1618, column: 9)
!3421 = !DILocation(line: 1618, column: 13, scope: !3420, atomGroup: 12, atomRank: 1)
!3422 = !DILocation(line: 1609, column: 101, scope: !3355)
!3423 = !DILocation(line: 1609, column: 110, scope: !3355)
!3424 = !DILocation(line: 1609, column: 116, scope: !3355)
!3425 = !DILocation(line: 1609, column: 130, scope: !3355)
!3426 = !DILocation(line: 1609, column: 73, scope: !3355)
!3427 = !DILocation(line: 1609, column: 73, scope: !3355, atomGroup: 3, atomRank: 2)
!3428 = !DILocation(line: 1621, column: 42, scope: !3355)
!3429 = !DILocation(line: 1621, column: 58, scope: !3355)
!3430 = !DILocation(line: 1621, column: 49, scope: !3355)
!3431 = !DILocation(line: 1621, column: 77, scope: !3355)
!3432 = !DILocation(line: 1621, column: 68, scope: !3355)
!3433 = !DILocation(line: 1621, column: 19, scope: !3355)
!3434 = !DILocation(line: 1621, column: 17, scope: !3355, atomGroup: 14, atomRank: 3)
!3435 = !DILocation(line: 1621, column: 17, scope: !3355, atomGroup: 14, atomRank: 2)
!3436 = !DILocation(line: 1621, column: 5, scope: !3355, atomGroup: 14, atomRank: 1)
!3437 = !DILocation(line: 1622, column: 1, scope: !3355, atomGroup: 15, atomRank: 1)
!3438 = distinct !DISubprogram(name: "AiThCond_WeightedIfAbility", scope: !2, file: !2, line: 1625, type: !471, scopeLine: 1625, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3439, keyInstructions: true)
!3439 = !{!3440, !3441, !3442, !3443}
!3440 = !DILocalVariable(name: "ai", arg: 1, scope: !3438, file: !2, line: 1625, type: !473)
!3441 = !DILocalVariable(name: "arg", arg: 2, scope: !3438, file: !2, line: 1625, type: !28)
!3442 = !DILocalVariable(name: "ab", scope: !3438, file: !2, line: 1626, type: !10)
!3443 = !DILocalVariable(name: "fn", scope: !3438, file: !2, line: 1627, type: !10)
!3444 = !DILocation(line: 0, scope: !3438)
!3445 = !DILocation(line: 1626, column: 43, scope: !3438)
!3446 = !DILocation(line: 1626, column: 14, scope: !3438, atomGroup: 1, atomRank: 2)
!3447 = !DILocation(line: 1627, column: 34, scope: !3438)
!3448 = !DILocation(line: 1627, column: 14, scope: !3438)
!3449 = !DILocation(line: 1627, column: 14, scope: !3438, atomGroup: 2, atomRank: 2)
!3450 = !DILocation(line: 1629, column: 33, scope: !3451)
!3451 = distinct !DILexicalBlock(scope: !3438, file: !2, line: 1629, column: 9)
!3452 = !DILocation(line: 1629, column: 9, scope: !3451)
!3453 = !DILocation(line: 1629, column: 40, scope: !3451, atomGroup: 3, atomRank: 2)
!3454 = !DILocation(line: 1629, column: 40, scope: !3451, atomGroup: 3, atomRank: 1)
!3455 = !DILocation(line: 1632, column: 5, scope: !3438, atomGroup: 5, atomRank: 1)
!3456 = !DILocation(line: 1634, column: 16, scope: !3457)
!3457 = distinct !DILexicalBlock(scope: !3458, file: !2, line: 1634, column: 13)
!3458 = distinct !DILexicalBlock(scope: !3438, file: !2, line: 1632, column: 17)
!3459 = !DILocation(line: 1634, column: 16, scope: !3457, atomGroup: 6, atomRank: 2)
!3460 = !DILocation(line: 1634, column: 16, scope: !3457, atomGroup: 6, atomRank: 1)
!3461 = !DILocation(line: 1639, column: 16, scope: !3462)
!3462 = distinct !DILexicalBlock(scope: !3458, file: !2, line: 1639, column: 13)
!3463 = !DILocation(line: 1639, column: 16, scope: !3462, atomGroup: 9, atomRank: 2)
!3464 = !DILocation(line: 1639, column: 16, scope: !3462, atomGroup: 9, atomRank: 1)
!3465 = !DILocation(line: 1644, column: 18, scope: !3466)
!3466 = distinct !DILexicalBlock(scope: !3458, file: !2, line: 1644, column: 13)
!3467 = !DILocation(line: 1644, column: 18, scope: !3466, atomGroup: 12, atomRank: 2)
!3468 = !DILocation(line: 1644, column: 13, scope: !3466, atomGroup: 12, atomRank: 1)
!3469 = !DILocation(line: 1649, column: 12, scope: !3438, atomGroup: 15, atomRank: 2)
!3470 = !DILocation(line: 1649, column: 5, scope: !3438, atomGroup: 15, atomRank: 1)
!3471 = !DILocation(line: 1650, column: 1, scope: !3438, atomGroup: 16, atomRank: 1)
!3472 = !DISubprogram(name: "BtlCharApi_GetParamUnk18", scope: !2, file: !2, line: 758, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3473 = distinct !DISubprogram(name: "AiThCond_Move", scope: !2, file: !2, line: 1653, type: !471, scopeLine: 1653, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3474, keyInstructions: true)
!3474 = !{!3475, !3476}
!3475 = !DILocalVariable(name: "ai", arg: 1, scope: !3473, file: !2, line: 1653, type: !473)
!3476 = !DILocalVariable(name: "arg", arg: 2, scope: !3473, file: !2, line: 1653, type: !28)
!3477 = !DILocation(line: 0, scope: !3473)
!3478 = !DILocation(line: 1654, column: 12, scope: !3473, atomGroup: 1, atomRank: 2)
!3479 = !DILocation(line: 1654, column: 5, scope: !3473, atomGroup: 1, atomRank: 1)
!3480 = distinct !DISubprogram(name: "AiThCond_Skill", scope: !2, file: !2, line: 1658, type: !471, scopeLine: 1658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3481, keyInstructions: true)
!3481 = !{!3482, !3483}
!3482 = !DILocalVariable(name: "ai", arg: 1, scope: !3480, file: !2, line: 1658, type: !473)
!3483 = !DILocalVariable(name: "arg", arg: 2, scope: !3480, file: !2, line: 1658, type: !28)
!3484 = !DILocation(line: 0, scope: !3480)
!3485 = !DILocation(line: 1659, column: 12, scope: !3480, atomGroup: 1, atomRank: 2)
!3486 = !DILocation(line: 1659, column: 5, scope: !3480, atomGroup: 1, atomRank: 1)
!3487 = distinct !DISubprogram(name: "AiThink_GetGroupClass", scope: !2, file: !2, line: 1663, type: !531, scopeLine: 1663, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3488, keyInstructions: true)
!3488 = !{!3489}
!3489 = !DILocalVariable(name: "group", arg: 1, scope: !3487, file: !2, line: 1663, type: !10)
!3490 = !DILocation(line: 0, scope: !3487)
!3491 = !DILocation(line: 1664, column: 5, scope: !3487, atomGroup: 1, atomRank: 1)
!3492 = !DILocation(line: 0, scope: !3493)
!3493 = distinct !DILexicalBlock(scope: !3487, file: !2, line: 1664, column: 20)
!3494 = !DILocation(line: 1696, column: 1, scope: !3487, atomGroup: 17, atomRank: 1)
!3495 = distinct !DISubprogram(name: "AiThink_HasMoveKind", scope: !2, file: !2, line: 1699, type: !2215, scopeLine: 1699, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3496, keyInstructions: true)
!3496 = !{!3497, !3498, !3499, !3500, !3501}
!3497 = !DILocalVariable(name: "ai", arg: 1, scope: !3495, file: !2, line: 1699, type: !473)
!3498 = !DILocalVariable(name: "kind", arg: 2, scope: !3495, file: !2, line: 1699, type: !10)
!3499 = !DILocalVariable(name: "moves", scope: !3495, file: !2, line: 1700, type: !411)
!3500 = !DILocalVariable(name: "i", scope: !3495, file: !2, line: 1701, type: !10)
!3501 = !DILocalVariable(name: "p", scope: !3495, file: !2, line: 1702, type: !33)
!3502 = !DILocation(line: 0, scope: !3495)
!3503 = !DILocation(line: 1700, column: 104, scope: !3495)
!3504 = !DILocation(line: 1700, column: 76, scope: !3495, atomGroup: 1, atomRank: 3)
!3505 = !DILocation(line: 1700, column: 44, scope: !3495, atomGroup: 1, atomRank: 2)
!3506 = !DILocation(line: 1704, column: 16, scope: !3495)
!3507 = !DILocation(line: 1706, column: 21, scope: !3508)
!3508 = distinct !DILexicalBlock(scope: !3509, file: !2, line: 1706, column: 13)
!3509 = distinct !DILexicalBlock(scope: !3510, file: !2, line: 1705, column: 29)
!3510 = distinct !DILexicalBlock(scope: !3495, file: !2, line: 1705, column: 5)
!3511 = !DILocation(line: 1706, column: 18, scope: !3508, atomGroup: 7, atomRank: 2)
!3512 = !DILocation(line: 1706, column: 18, scope: !3508, atomGroup: 7, atomRank: 1)
!3513 = !DILocation(line: 1706, column: 23, scope: !3508, atomGroup: 6, atomRank: 2)
!3514 = !DILocation(line: 1706, column: 18, scope: !3508, atomGroup: 359, atomRank: 2)
!3515 = !DILocation(line: 1706, column: 18, scope: !3508, atomGroup: 359, atomRank: 1)
!3516 = !DILocation(line: 1711, column: 1, scope: !3495, atomGroup: 12, atomRank: 1)
!3517 = distinct !DISubprogram(name: "AiThink_HasSkillKind", scope: !2, file: !2, line: 1714, type: !2215, scopeLine: 1714, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3518, keyInstructions: true)
!3518 = !{!3519, !3520, !3521, !3522, !3523}
!3519 = !DILocalVariable(name: "ai", arg: 1, scope: !3517, file: !2, line: 1714, type: !473)
!3520 = !DILocalVariable(name: "kind", arg: 2, scope: !3517, file: !2, line: 1714, type: !10)
!3521 = !DILocalVariable(name: "skills", scope: !3517, file: !2, line: 1715, type: !386)
!3522 = !DILocalVariable(name: "i", scope: !3517, file: !2, line: 1716, type: !10)
!3523 = !DILocalVariable(name: "p", scope: !3517, file: !2, line: 1717, type: !33)
!3524 = !DILocation(line: 0, scope: !3517)
!3525 = !DILocation(line: 1715, column: 108, scope: !3517)
!3526 = !DILocation(line: 1715, column: 79, scope: !3517, atomGroup: 1, atomRank: 3)
!3527 = !DILocation(line: 1715, column: 46, scope: !3517, atomGroup: 1, atomRank: 2)
!3528 = !DILocation(line: 1719, column: 17, scope: !3517)
!3529 = !DILocation(line: 1721, column: 21, scope: !3530)
!3530 = distinct !DILexicalBlock(scope: !3531, file: !2, line: 1721, column: 13)
!3531 = distinct !DILexicalBlock(scope: !3532, file: !2, line: 1720, column: 29)
!3532 = distinct !DILexicalBlock(scope: !3517, file: !2, line: 1720, column: 5)
!3533 = !DILocation(line: 1721, column: 18, scope: !3530, atomGroup: 7, atomRank: 2)
!3534 = !DILocation(line: 1721, column: 18, scope: !3530, atomGroup: 7, atomRank: 1)
!3535 = !DILocation(line: 1721, column: 23, scope: !3530, atomGroup: 6, atomRank: 2)
!3536 = !DILocation(line: 1721, column: 18, scope: !3530, atomGroup: 366, atomRank: 2)
!3537 = !DILocation(line: 1721, column: 18, scope: !3530, atomGroup: 366, atomRank: 1)
!3538 = !DILocation(line: 1721, column: 23, scope: !3530, atomGroup: 367, atomRank: 2)
!3539 = !DILocation(line: 1721, column: 18, scope: !3530, atomGroup: 371, atomRank: 2)
!3540 = !DILocation(line: 1721, column: 18, scope: !3530, atomGroup: 371, atomRank: 1)
!3541 = !DILocation(line: 1726, column: 1, scope: !3517, atomGroup: 12, atomRank: 1)
!3542 = distinct !DISubprogram(name: "AiThink_HasAbility", scope: !2, file: !2, line: 1729, type: !2215, scopeLine: 1729, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3543, keyInstructions: true)
!3543 = !{!3544, !3545}
!3544 = !DILocalVariable(name: "ai", arg: 1, scope: !3542, file: !2, line: 1729, type: !473)
!3545 = !DILocalVariable(name: "mask", arg: 2, scope: !3542, file: !2, line: 1729, type: !10)
!3546 = !DILocation(line: 0, scope: !3542)
!3547 = !DILocation(line: 1730, column: 42, scope: !3542)
!3548 = !DILocation(line: 1730, column: 13, scope: !3542)
!3549 = !DILocation(line: 1730, column: 49, scope: !3542)
!3550 = !DILocation(line: 1730, column: 57, scope: !3542, atomGroup: 1, atomRank: 3)
!3551 = !DILocation(line: 1730, column: 57, scope: !3542, atomGroup: 1, atomRank: 2)
!3552 = !DILocation(line: 1730, column: 5, scope: !3542, atomGroup: 1, atomRank: 1)
!3553 = distinct !DISubprogram(name: "AiThink_IsCodeUsable", scope: !2, file: !2, line: 1734, type: !2215, scopeLine: 1734, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3554, keyInstructions: true)
!3554 = !{!3555, !3556, !3557}
!3555 = !DILocalVariable(name: "ai", arg: 1, scope: !3553, file: !2, line: 1734, type: !473)
!3556 = !DILocalVariable(name: "code", arg: 2, scope: !3553, file: !2, line: 1734, type: !10)
!3557 = !DILocalVariable(name: "r", scope: !3553, file: !2, line: 1735, type: !10)
!3558 = !DILocation(line: 0, scope: !3553)
!3559 = !DILocation(line: 1735, column: 42, scope: !3553)
!3560 = !DILocation(line: 1735, column: 13, scope: !3553)
!3561 = !DILocation(line: 1737, column: 14, scope: !3562, atomGroup: 2, atomRank: 2)
!3562 = distinct !DILexicalBlock(scope: !3553, file: !2, line: 1737, column: 9)
!3563 = !DILocation(line: 1737, column: 14, scope: !3562, atomGroup: 2, atomRank: 1)
!3564 = !DILocation(line: 1735, column: 49, scope: !3553, atomGroup: 1, atomRank: 2)
!3565 = !DILocation(line: 1738, column: 9, scope: !3566, atomGroup: 3, atomRank: 1)
!3566 = distinct !DILexicalBlock(scope: !3562, file: !2, line: 1737, column: 20)
!3567 = !DILocation(line: 1740, column: 20, scope: !3568)
!3568 = distinct !DILexicalBlock(scope: !3553, file: !2, line: 1740, column: 9)
!3569 = !DILocation(line: 1740, column: 28, scope: !3568, atomGroup: 4, atomRank: 2)
!3570 = !DILocation(line: 1740, column: 28, scope: !3568, atomGroup: 4, atomRank: 1)
!3571 = !DILocation(line: 0, scope: !3495, inlinedAt: !3572)
!3572 = distinct !DILocation(line: 1741, column: 16, scope: !3573)
!3573 = distinct !DILexicalBlock(scope: !3568, file: !2, line: 1740, column: 33)
!3574 = !DILocation(line: 1700, column: 104, scope: !3495, inlinedAt: !3572)
!3575 = !DILocation(line: 1700, column: 76, scope: !3495, inlinedAt: !3572, atomGroup: 1, atomRank: 3)
!3576 = !DILocation(line: 1700, column: 44, scope: !3495, inlinedAt: !3572, atomGroup: 1, atomRank: 2)
!3577 = !DILocation(line: 1704, column: 16, scope: !3495, inlinedAt: !3572)
!3578 = !DILocation(line: 1706, column: 21, scope: !3508, inlinedAt: !3572)
!3579 = !DILocation(line: 1706, column: 18, scope: !3508, inlinedAt: !3572, atomGroup: 7, atomRank: 2)
!3580 = !DILocation(line: 1706, column: 18, scope: !3508, inlinedAt: !3572, atomGroup: 7, atomRank: 1)
!3581 = !DILocation(line: 1706, column: 23, scope: !3508, inlinedAt: !3572, atomGroup: 6, atomRank: 2)
!3582 = !DILocation(line: 1706, column: 18, scope: !3508, inlinedAt: !3572, atomGroup: 359, atomRank: 2)
!3583 = !DILocation(line: 1706, column: 18, scope: !3508, inlinedAt: !3572, atomGroup: 359, atomRank: 1)
!3584 = !DILocation(line: 1743, column: 20, scope: !3585)
!3585 = distinct !DILexicalBlock(scope: !3553, file: !2, line: 1743, column: 9)
!3586 = !DILocation(line: 1743, column: 28, scope: !3585, atomGroup: 6, atomRank: 2)
!3587 = !DILocation(line: 1743, column: 28, scope: !3585, atomGroup: 6, atomRank: 1)
!3588 = !DILocation(line: 0, scope: !3517, inlinedAt: !3589)
!3589 = distinct !DILocation(line: 1744, column: 16, scope: !3590)
!3590 = distinct !DILexicalBlock(scope: !3585, file: !2, line: 1743, column: 33)
!3591 = !DILocation(line: 1715, column: 108, scope: !3517, inlinedAt: !3589)
!3592 = !DILocation(line: 1715, column: 79, scope: !3517, inlinedAt: !3589, atomGroup: 1, atomRank: 3)
!3593 = !DILocation(line: 1715, column: 46, scope: !3517, inlinedAt: !3589, atomGroup: 1, atomRank: 2)
!3594 = !DILocation(line: 1719, column: 17, scope: !3517, inlinedAt: !3589)
!3595 = !DILocation(line: 1721, column: 21, scope: !3530, inlinedAt: !3589)
!3596 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3589, atomGroup: 7, atomRank: 2)
!3597 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3589, atomGroup: 7, atomRank: 1)
!3598 = !DILocation(line: 1721, column: 23, scope: !3530, inlinedAt: !3589, atomGroup: 6, atomRank: 2)
!3599 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3589, atomGroup: 366, atomRank: 2)
!3600 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3589, atomGroup: 366, atomRank: 1)
!3601 = !DILocation(line: 1721, column: 23, scope: !3530, inlinedAt: !3589, atomGroup: 367, atomRank: 2)
!3602 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3589, atomGroup: 371, atomRank: 2)
!3603 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3589, atomGroup: 371, atomRank: 1)
!3604 = !DILocation(line: 1746, column: 14, scope: !3605, atomGroup: 8, atomRank: 1)
!3605 = distinct !DILexicalBlock(scope: !3553, file: !2, line: 1746, column: 9)
!3606 = !DILocation(line: 0, scope: !3517, inlinedAt: !3607)
!3607 = distinct !DILocation(line: 1747, column: 16, scope: !3608)
!3608 = distinct !DILexicalBlock(scope: !3605, file: !2, line: 1746, column: 23)
!3609 = !DILocation(line: 1715, column: 108, scope: !3517, inlinedAt: !3607)
!3610 = !DILocation(line: 1715, column: 79, scope: !3517, inlinedAt: !3607, atomGroup: 1, atomRank: 3)
!3611 = !DILocation(line: 1715, column: 46, scope: !3517, inlinedAt: !3607, atomGroup: 1, atomRank: 2)
!3612 = !DILocation(line: 1719, column: 17, scope: !3517, inlinedAt: !3607)
!3613 = !DILocation(line: 1721, column: 21, scope: !3530, inlinedAt: !3607)
!3614 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3607, atomGroup: 7, atomRank: 2)
!3615 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3607, atomGroup: 7, atomRank: 1)
!3616 = !DILocation(line: 1721, column: 23, scope: !3530, inlinedAt: !3607, atomGroup: 6, atomRank: 2)
!3617 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3607, atomGroup: 366, atomRank: 2)
!3618 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3607, atomGroup: 366, atomRank: 1)
!3619 = !DILocation(line: 1721, column: 23, scope: !3530, inlinedAt: !3607, atomGroup: 367, atomRank: 2)
!3620 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3607, atomGroup: 371, atomRank: 2)
!3621 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3607, atomGroup: 371, atomRank: 1)
!3622 = !DILocation(line: 0, scope: !3517, inlinedAt: !3623)
!3623 = distinct !DILocation(line: 1750, column: 16, scope: !3624)
!3624 = distinct !DILexicalBlock(scope: !3625, file: !2, line: 1749, column: 23)
!3625 = distinct !DILexicalBlock(scope: !3553, file: !2, line: 1749, column: 9)
!3626 = !DILocation(line: 1715, column: 108, scope: !3517, inlinedAt: !3623)
!3627 = !DILocation(line: 1715, column: 79, scope: !3517, inlinedAt: !3623, atomGroup: 1, atomRank: 3)
!3628 = !DILocation(line: 1715, column: 46, scope: !3517, inlinedAt: !3623, atomGroup: 1, atomRank: 2)
!3629 = !DILocation(line: 1719, column: 17, scope: !3517, inlinedAt: !3623)
!3630 = !DILocation(line: 1721, column: 21, scope: !3530, inlinedAt: !3623)
!3631 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3623, atomGroup: 7, atomRank: 2)
!3632 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3623, atomGroup: 7, atomRank: 1)
!3633 = !DILocation(line: 1721, column: 23, scope: !3530, inlinedAt: !3623, atomGroup: 6, atomRank: 2)
!3634 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3623, atomGroup: 366, atomRank: 2)
!3635 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3623, atomGroup: 366, atomRank: 1)
!3636 = !DILocation(line: 1721, column: 23, scope: !3530, inlinedAt: !3623, atomGroup: 367, atomRank: 2)
!3637 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3623, atomGroup: 371, atomRank: 2)
!3638 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3623, atomGroup: 371, atomRank: 1)
!3639 = !DILocation(line: 0, scope: !3517, inlinedAt: !3640)
!3640 = distinct !DILocation(line: 1750, column: 46, scope: !3624)
!3641 = !DILocation(line: 1715, column: 108, scope: !3517, inlinedAt: !3640)
!3642 = !DILocation(line: 1715, column: 79, scope: !3517, inlinedAt: !3640, atomGroup: 1, atomRank: 3)
!3643 = !DILocation(line: 1715, column: 46, scope: !3517, inlinedAt: !3640, atomGroup: 1, atomRank: 2)
!3644 = !DILocation(line: 1719, column: 17, scope: !3517, inlinedAt: !3640)
!3645 = !DILocation(line: 1721, column: 21, scope: !3530, inlinedAt: !3640)
!3646 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3640, atomGroup: 7, atomRank: 2)
!3647 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3640, atomGroup: 7, atomRank: 1)
!3648 = !DILocation(line: 1721, column: 23, scope: !3530, inlinedAt: !3640, atomGroup: 6, atomRank: 2)
!3649 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3640, atomGroup: 366, atomRank: 2)
!3650 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3640, atomGroup: 366, atomRank: 1)
!3651 = !DILocation(line: 1721, column: 23, scope: !3530, inlinedAt: !3640, atomGroup: 367, atomRank: 2)
!3652 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3640, atomGroup: 371, atomRank: 2)
!3653 = !DILocation(line: 1721, column: 18, scope: !3530, inlinedAt: !3640, atomGroup: 371, atomRank: 1)
!3654 = !DILocation(line: 1750, column: 44, scope: !3624, atomGroup: 11, atomRank: 2)
!3655 = !DILocation(line: 1750, column: 9, scope: !3624, atomGroup: 11, atomRank: 1)
!3656 = !DILocation(line: 0, scope: !3542, inlinedAt: !3657)
!3657 = distinct !DILocation(line: 1754, column: 16, scope: !3658)
!3658 = distinct !DILexicalBlock(scope: !3553, file: !2, line: 1752, column: 19)
!3659 = !DILocation(line: 1730, column: 42, scope: !3542, inlinedAt: !3657)
!3660 = !DILocation(line: 1730, column: 13, scope: !3542, inlinedAt: !3657)
!3661 = !DILocation(line: 1730, column: 57, scope: !3542, inlinedAt: !3657, atomGroup: 1, atomRank: 2)
!3662 = !DILocation(line: 1754, column: 9, scope: !3658, atomGroup: 13, atomRank: 1)
!3663 = !DILocation(line: 0, scope: !3542, inlinedAt: !3664)
!3664 = distinct !DILocation(line: 1756, column: 16, scope: !3658)
!3665 = !DILocation(line: 1730, column: 42, scope: !3542, inlinedAt: !3664)
!3666 = !DILocation(line: 1730, column: 13, scope: !3542, inlinedAt: !3664)
!3667 = !DILocation(line: 1730, column: 57, scope: !3542, inlinedAt: !3664, atomGroup: 1, atomRank: 2)
!3668 = !DILocation(line: 1756, column: 9, scope: !3658, atomGroup: 14, atomRank: 1)
!3669 = !DILocation(line: 0, scope: !3542, inlinedAt: !3670)
!3670 = distinct !DILocation(line: 1758, column: 16, scope: !3658)
!3671 = !DILocation(line: 1730, column: 42, scope: !3542, inlinedAt: !3670)
!3672 = !DILocation(line: 1730, column: 13, scope: !3542, inlinedAt: !3670)
!3673 = !DILocation(line: 1730, column: 57, scope: !3542, inlinedAt: !3670, atomGroup: 1, atomRank: 2)
!3674 = !DILocation(line: 1758, column: 9, scope: !3658, atomGroup: 15, atomRank: 1)
!3675 = !DILocation(line: 0, scope: !3542, inlinedAt: !3676)
!3676 = distinct !DILocation(line: 1760, column: 16, scope: !3658)
!3677 = !DILocation(line: 1730, column: 42, scope: !3542, inlinedAt: !3676)
!3678 = !DILocation(line: 1730, column: 13, scope: !3542, inlinedAt: !3676)
!3679 = !DILocation(line: 1730, column: 57, scope: !3542, inlinedAt: !3676, atomGroup: 1, atomRank: 2)
!3680 = !DILocation(line: 1760, column: 9, scope: !3658, atomGroup: 16, atomRank: 1)
!3681 = !DILocation(line: 1763, column: 1, scope: !3553, atomGroup: 18, atomRank: 1)
!3682 = distinct !DISubprogram(name: "AiThink_SumPairRates", scope: !2, file: !2, line: 1766, type: !3683, scopeLine: 1766, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3686, keyInstructions: true)
!3683 = !DISubroutineType(types: !3684)
!3684 = !{!10, !473, !21, !1571, !1571, !3685}
!3685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!3686 = !{!3687, !3688, !3689, !3690, !3691, !3692, !3693, !3694}
!3687 = !DILocalVariable(name: "ai", arg: 1, scope: !3682, file: !2, line: 1766, type: !473)
!3688 = !DILocalVariable(name: "cls", arg: 2, scope: !3682, file: !2, line: 1766, type: !21)
!3689 = !DILocalVariable(name: "lo", arg: 3, scope: !3682, file: !2, line: 1766, type: !1571)
!3690 = !DILocalVariable(name: "hi", arg: 4, scope: !3682, file: !2, line: 1766, type: !1571)
!3691 = !DILocalVariable(name: "codes", arg: 5, scope: !3682, file: !2, line: 1766, type: !3685)
!3692 = !DILocalVariable(name: "sum", scope: !3682, file: !2, line: 1767, type: !10)
!3693 = !DILocalVariable(name: "c", scope: !3682, file: !2, line: 1768, type: !10)
!3694 = !DILocalVariable(name: "i", scope: !3682, file: !2, line: 1769, type: !10)
!3695 = !DILocation(line: 0, scope: !3682)
!3696 = !DILocation(line: 1771, column: 5, scope: !3682, atomGroup: 377, atomRank: 1)
!3697 = !DILocation(line: 1772, column: 38, scope: !3698)
!3698 = distinct !DILexicalBlock(scope: !3699, file: !2, line: 1772, column: 13)
!3699 = distinct !DILexicalBlock(scope: !3700, file: !2, line: 1771, column: 29)
!3700 = distinct !DILexicalBlock(scope: !3682, file: !2, line: 1771, column: 5)
!3701 = !DILocation(line: 1772, column: 13, scope: !3698)
!3702 = !DILocation(line: 1772, column: 60, scope: !3698, atomGroup: 5, atomRank: 2)
!3703 = !DILocation(line: 1772, column: 60, scope: !3698, atomGroup: 5, atomRank: 1)
!3704 = !DILocation(line: 1773, column: 13, scope: !3705, atomGroup: 6, atomRank: 1)
!3705 = distinct !DILexicalBlock(scope: !3698, file: !2, line: 1772, column: 66)
!3706 = !DILocation(line: 1778, column: 59, scope: !3707)
!3707 = distinct !DILexicalBlock(scope: !3705, file: !2, line: 1773, column: 26)
!3708 = !DILocation(line: 1779, column: 17, scope: !3707, atomGroup: 10, atomRank: 1)
!3709 = !DILocation(line: 1781, column: 23, scope: !3707, atomGroup: 11, atomRank: 2)
!3710 = !DILocation(line: 1783, column: 17, scope: !3707, atomGroup: 13, atomRank: 1)
!3711 = !DILocation(line: 1786, column: 59, scope: !3707)
!3712 = !DILocation(line: 1787, column: 17, scope: !3707, atomGroup: 16, atomRank: 1)
!3713 = !DILocation(line: 1789, column: 23, scope: !3707, atomGroup: 17, atomRank: 2)
!3714 = !DILocation(line: 1791, column: 17, scope: !3707, atomGroup: 19, atomRank: 1)
!3715 = !DILocation(line: 1794, column: 59, scope: !3707)
!3716 = !DILocation(line: 1795, column: 17, scope: !3707, atomGroup: 22, atomRank: 1)
!3717 = !DILocation(line: 1797, column: 23, scope: !3707, atomGroup: 23, atomRank: 2)
!3718 = !DILocation(line: 1799, column: 17, scope: !3707, atomGroup: 25, atomRank: 1)
!3719 = !DILocation(line: 1802, column: 59, scope: !3707)
!3720 = !DILocation(line: 1803, column: 17, scope: !3707, atomGroup: 28, atomRank: 1)
!3721 = !DILocation(line: 1805, column: 23, scope: !3707, atomGroup: 29, atomRank: 2)
!3722 = !DILocation(line: 1807, column: 17, scope: !3707, atomGroup: 31, atomRank: 1)
!3723 = !DILocation(line: 1810, column: 59, scope: !3707)
!3724 = !DILocation(line: 1811, column: 17, scope: !3707, atomGroup: 34, atomRank: 1)
!3725 = !DILocation(line: 1813, column: 23, scope: !3707, atomGroup: 35, atomRank: 2)
!3726 = !DILocation(line: 1815, column: 17, scope: !3707, atomGroup: 37, atomRank: 1)
!3727 = !DILocation(line: 1818, column: 59, scope: !3707)
!3728 = !DILocation(line: 1819, column: 17, scope: !3707, atomGroup: 40, atomRank: 1)
!3729 = !DILocation(line: 1821, column: 23, scope: !3707, atomGroup: 41, atomRank: 2)
!3730 = !DILocation(line: 1823, column: 17, scope: !3707, atomGroup: 43, atomRank: 1)
!3731 = !DILocation(line: 1826, column: 59, scope: !3707)
!3732 = !DILocation(line: 1827, column: 17, scope: !3707, atomGroup: 46, atomRank: 1)
!3733 = !DILocation(line: 0, scope: !3707)
!3734 = !DILocation(line: 1771, column: 25, scope: !3700, atomGroup: 47, atomRank: 2)
!3735 = !DILocation(line: 1771, column: 19, scope: !3700, atomGroup: 3, atomRank: 1)
!3736 = !DILocation(line: 1771, column: 5, scope: !3682, atomGroup: 4, atomRank: 1)
!3737 = distinct !{!3737, !3738, !3739}
!3738 = !DILocation(line: 1771, column: 5, scope: !3682)
!3739 = !DILocation(line: 1830, column: 5, scope: !3682)
!3740 = !DILocation(line: 1831, column: 5, scope: !3682, atomGroup: 50, atomRank: 1)
!3741 = distinct !DISubprogram(name: "AiThink_SumQuadRates", scope: !2, file: !2, line: 1835, type: !3683, scopeLine: 1835, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3742, keyInstructions: true)
!3742 = !{!3743, !3744, !3745, !3746, !3747, !3748, !3749, !3750}
!3743 = !DILocalVariable(name: "ai", arg: 1, scope: !3741, file: !2, line: 1835, type: !473)
!3744 = !DILocalVariable(name: "cls", arg: 2, scope: !3741, file: !2, line: 1835, type: !21)
!3745 = !DILocalVariable(name: "lo", arg: 3, scope: !3741, file: !2, line: 1835, type: !1571)
!3746 = !DILocalVariable(name: "hi", arg: 4, scope: !3741, file: !2, line: 1835, type: !1571)
!3747 = !DILocalVariable(name: "codes", arg: 5, scope: !3741, file: !2, line: 1835, type: !3685)
!3748 = !DILocalVariable(name: "sum", scope: !3741, file: !2, line: 1836, type: !10)
!3749 = !DILocalVariable(name: "c", scope: !3741, file: !2, line: 1837, type: !10)
!3750 = !DILocalVariable(name: "i", scope: !3741, file: !2, line: 1838, type: !10)
!3751 = !DILocation(line: 0, scope: !3741)
!3752 = !DILocation(line: 1840, column: 5, scope: !3741, atomGroup: 379, atomRank: 1)
!3753 = !DILocation(line: 1841, column: 38, scope: !3754)
!3754 = distinct !DILexicalBlock(scope: !3755, file: !2, line: 1841, column: 13)
!3755 = distinct !DILexicalBlock(scope: !3756, file: !2, line: 1840, column: 29)
!3756 = distinct !DILexicalBlock(scope: !3741, file: !2, line: 1840, column: 5)
!3757 = !DILocation(line: 1841, column: 13, scope: !3754)
!3758 = !DILocation(line: 1841, column: 60, scope: !3754, atomGroup: 5, atomRank: 2)
!3759 = !DILocation(line: 1841, column: 60, scope: !3754, atomGroup: 5, atomRank: 1)
!3760 = !DILocation(line: 1842, column: 13, scope: !3761, atomGroup: 6, atomRank: 1)
!3761 = distinct !DILexicalBlock(scope: !3754, file: !2, line: 1841, column: 66)
!3762 = !DILocation(line: 1847, column: 59, scope: !3763)
!3763 = distinct !DILexicalBlock(scope: !3761, file: !2, line: 1842, column: 26)
!3764 = !DILocation(line: 1848, column: 17, scope: !3763, atomGroup: 10, atomRank: 1)
!3765 = !DILocation(line: 1850, column: 59, scope: !3763)
!3766 = !DILocation(line: 1851, column: 17, scope: !3763, atomGroup: 12, atomRank: 1)
!3767 = !DILocation(line: 1853, column: 59, scope: !3763)
!3768 = !DILocation(line: 1854, column: 17, scope: !3763, atomGroup: 14, atomRank: 1)
!3769 = !DILocation(line: 1856, column: 23, scope: !3763, atomGroup: 15, atomRank: 2)
!3770 = !DILocation(line: 1858, column: 17, scope: !3763, atomGroup: 17, atomRank: 1)
!3771 = !DILocation(line: 1861, column: 59, scope: !3763)
!3772 = !DILocation(line: 1862, column: 17, scope: !3763, atomGroup: 20, atomRank: 1)
!3773 = !DILocation(line: 1865, column: 59, scope: !3763)
!3774 = !DILocation(line: 1866, column: 17, scope: !3763, atomGroup: 23, atomRank: 1)
!3775 = !DILocation(line: 1869, column: 59, scope: !3763)
!3776 = !DILocation(line: 1870, column: 17, scope: !3763, atomGroup: 26, atomRank: 1)
!3777 = !DILocation(line: 1872, column: 23, scope: !3763, atomGroup: 27, atomRank: 2)
!3778 = !DILocation(line: 1874, column: 17, scope: !3763, atomGroup: 29, atomRank: 1)
!3779 = !DILocation(line: 1877, column: 59, scope: !3763)
!3780 = !DILocation(line: 1878, column: 17, scope: !3763, atomGroup: 32, atomRank: 1)
!3781 = !DILocation(line: 1881, column: 59, scope: !3763)
!3782 = !DILocation(line: 1882, column: 17, scope: !3763, atomGroup: 35, atomRank: 1)
!3783 = !DILocation(line: 1885, column: 59, scope: !3763)
!3784 = !DILocation(line: 1886, column: 17, scope: !3763, atomGroup: 38, atomRank: 1)
!3785 = !DILocation(line: 1888, column: 23, scope: !3763, atomGroup: 39, atomRank: 2)
!3786 = !DILocation(line: 1890, column: 17, scope: !3763, atomGroup: 41, atomRank: 1)
!3787 = !DILocation(line: 1893, column: 59, scope: !3763)
!3788 = !DILocation(line: 1894, column: 17, scope: !3763, atomGroup: 44, atomRank: 1)
!3789 = !DILocation(line: 0, scope: !3763)
!3790 = !DILocation(line: 1840, column: 25, scope: !3756, atomGroup: 45, atomRank: 2)
!3791 = !DILocation(line: 1840, column: 19, scope: !3756, atomGroup: 3, atomRank: 1)
!3792 = !DILocation(line: 1840, column: 5, scope: !3741, atomGroup: 4, atomRank: 1)
!3793 = distinct !{!3793, !3794, !3795}
!3794 = !DILocation(line: 1840, column: 5, scope: !3741)
!3795 = !DILocation(line: 1897, column: 5, scope: !3741)
!3796 = !DILocation(line: 1898, column: 5, scope: !3741, atomGroup: 48, atomRank: 1)
!3797 = distinct !DISubprogram(name: "AiThink_SumSubRates", scope: !2, file: !2, line: 1902, type: !2215, scopeLine: 1902, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3798, keyInstructions: true)
!3798 = !{!3799, !3800, !3801, !3802, !3803, !3804, !3805, !3806, !3807, !3808, !3809}
!3799 = !DILocalVariable(name: "ai", arg: 1, scope: !3797, file: !2, line: 1902, type: !473)
!3800 = !DILocalVariable(name: "sub", arg: 2, scope: !3797, file: !2, line: 1902, type: !10)
!3801 = !DILocalVariable(name: "sum", scope: !3797, file: !2, line: 1903, type: !10)
!3802 = !DILocalVariable(name: "c", scope: !3797, file: !2, line: 1904, type: !10)
!3803 = !DILocalVariable(name: "i", scope: !3797, file: !2, line: 1905, type: !10)
!3804 = !DILocalVariable(name: "codes", scope: !3797, file: !2, line: 1906, type: !32)
!3805 = !DILocalVariable(name: "prof", scope: !3797, file: !2, line: 1907, type: !32)
!3806 = !DILocalVariable(name: "lo0", scope: !3797, file: !2, line: 1908, type: !33)
!3807 = !DILocalVariable(name: "hi0", scope: !3797, file: !2, line: 1909, type: !33)
!3808 = !DILocalVariable(name: "lo1", scope: !3797, file: !2, line: 1910, type: !33)
!3809 = !DILocalVariable(name: "hi1", scope: !3797, file: !2, line: 1911, type: !33)
!3810 = !DILocation(line: 0, scope: !3797)
!3811 = !DILocation(line: 1906, column: 49, scope: !3797)
!3812 = !DILocation(line: 1906, column: 34, scope: !3797)
!3813 = !DILocation(line: 1906, column: 34, scope: !3797, atomGroup: 2, atomRank: 3)
!3814 = !DILocation(line: 1906, column: 33, scope: !3797, atomGroup: 2, atomRank: 2)
!3815 = !DILocation(line: 1907, column: 61, scope: !3797)
!3816 = !DILocation(line: 1907, column: 70, scope: !3797)
!3817 = !DILocation(line: 1907, column: 76, scope: !3797)
!3818 = !DILocation(line: 1907, column: 90, scope: !3797)
!3819 = !DILocation(line: 1907, column: 33, scope: !3797)
!3820 = !DILocation(line: 1907, column: 33, scope: !3797, atomGroup: 3, atomRank: 2)
!3821 = !DILocation(line: 1908, column: 58, scope: !3797, atomGroup: 4, atomRank: 2)
!3822 = !DILocation(line: 1909, column: 58, scope: !3797, atomGroup: 5, atomRank: 2)
!3823 = !DILocation(line: 1910, column: 58, scope: !3797, atomGroup: 6, atomRank: 2)
!3824 = !DILocation(line: 1911, column: 58, scope: !3797, atomGroup: 7, atomRank: 2)
!3825 = !DILocation(line: 1914, column: 5, scope: !3797, atomGroup: 381, atomRank: 1)
!3826 = !DILocation(line: 1915, column: 38, scope: !3827)
!3827 = distinct !DILexicalBlock(scope: !3828, file: !2, line: 1915, column: 13)
!3828 = distinct !DILexicalBlock(scope: !3829, file: !2, line: 1914, column: 43)
!3829 = distinct !DILexicalBlock(scope: !3797, file: !2, line: 1914, column: 5)
!3830 = !DILocation(line: 1915, column: 13, scope: !3827)
!3831 = !DILocation(line: 1915, column: 46, scope: !3827, atomGroup: 12, atomRank: 2)
!3832 = !DILocation(line: 1915, column: 46, scope: !3827, atomGroup: 12, atomRank: 1)
!3833 = !DILocation(line: 1916, column: 13, scope: !3834, atomGroup: 13, atomRank: 1)
!3834 = distinct !DILexicalBlock(scope: !3827, file: !2, line: 1915, column: 52)
!3835 = !DILocation(line: 1918, column: 47, scope: !3836)
!3836 = distinct !DILexicalBlock(scope: !3834, file: !2, line: 1916, column: 26)
!3837 = !DILocation(line: 1918, column: 54, scope: !3836)
!3838 = !DILocation(line: 1918, column: 62, scope: !3836)
!3839 = !DILocation(line: 1918, column: 24, scope: !3836)
!3840 = !DILocation(line: 1918, column: 21, scope: !3836, atomGroup: 14, atomRank: 2)
!3841 = !DILocation(line: 1919, column: 17, scope: !3836, atomGroup: 15, atomRank: 1)
!3842 = !DILocation(line: 1921, column: 47, scope: !3836)
!3843 = !DILocation(line: 1921, column: 54, scope: !3836)
!3844 = !DILocation(line: 1921, column: 62, scope: !3836)
!3845 = !DILocation(line: 1921, column: 24, scope: !3836)
!3846 = !DILocation(line: 1921, column: 21, scope: !3836, atomGroup: 16, atomRank: 2)
!3847 = !DILocation(line: 1922, column: 17, scope: !3836, atomGroup: 17, atomRank: 1)
!3848 = !DILocation(line: 1924, column: 47, scope: !3836)
!3849 = !DILocation(line: 1924, column: 54, scope: !3836)
!3850 = !DILocation(line: 1924, column: 62, scope: !3836)
!3851 = !DILocation(line: 1924, column: 24, scope: !3836)
!3852 = !DILocation(line: 1924, column: 21, scope: !3836, atomGroup: 18, atomRank: 2)
!3853 = !DILocation(line: 1925, column: 17, scope: !3836, atomGroup: 19, atomRank: 1)
!3854 = !DILocation(line: 1927, column: 47, scope: !3836)
!3855 = !DILocation(line: 1927, column: 54, scope: !3836)
!3856 = !DILocation(line: 1927, column: 62, scope: !3836)
!3857 = !DILocation(line: 1927, column: 24, scope: !3836)
!3858 = !DILocation(line: 1927, column: 21, scope: !3836, atomGroup: 20, atomRank: 2)
!3859 = !DILocation(line: 1928, column: 17, scope: !3836, atomGroup: 21, atomRank: 1)
!3860 = !DILocation(line: 1914, column: 25, scope: !3829, atomGroup: 22, atomRank: 2)
!3861 = !DILocation(line: 1914, column: 30, scope: !3829, atomGroup: 23, atomRank: 2)
!3862 = !DILocation(line: 1914, column: 39, scope: !3829, atomGroup: 24, atomRank: 2)
!3863 = !DILocation(line: 1914, column: 19, scope: !3829, atomGroup: 10, atomRank: 1)
!3864 = !DILocation(line: 1914, column: 5, scope: !3797, atomGroup: 11, atomRank: 1)
!3865 = distinct !{!3865, !3866, !3867}
!3866 = !DILocation(line: 1914, column: 5, scope: !3797)
!3867 = !DILocation(line: 1931, column: 5, scope: !3797)
!3868 = !DILocation(line: 1932, column: 5, scope: !3797, atomGroup: 27, atomRank: 1)
!3869 = distinct !DISubprogram(name: "AiThink_BuildTotals", scope: !2, file: !2, line: 1939, type: !3870, scopeLine: 1939, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3872, keyInstructions: true)
!3870 = !DISubroutineType(types: !3871)
!3871 = !{null, !473}
!3872 = !{!3873, !3874, !3875, !3876, !3877}
!3873 = !DILocalVariable(name: "ai", arg: 1, scope: !3869, file: !2, line: 1939, type: !473)
!3874 = !DILocalVariable(name: "plan", scope: !3869, file: !2, line: 1940, type: !2060)
!3875 = !DILocalVariable(name: "prof", scope: !3869, file: !2, line: 1941, type: !32)
!3876 = !DILocalVariable(name: "i", scope: !3869, file: !2, line: 1942, type: !10)
!3877 = !DILocalVariable(name: "j", scope: !3869, file: !2, line: 1943, type: !10)
!3878 = !DILocation(line: 0, scope: !3869)
!3879 = !DILocation(line: 1940, column: 43, scope: !3869, atomGroup: 1, atomRank: 3)
!3880 = !DILocation(line: 1940, column: 38, scope: !3869, atomGroup: 1, atomRank: 2)
!3881 = !DILocation(line: 1941, column: 61, scope: !3869)
!3882 = !DILocation(line: 1941, column: 70, scope: !3869)
!3883 = !DILocation(line: 1941, column: 76, scope: !3869)
!3884 = !DILocation(line: 1941, column: 90, scope: !3869)
!3885 = !DILocation(line: 1941, column: 33, scope: !3869)
!3886 = !DILocation(line: 1941, column: 33, scope: !3869, atomGroup: 2, atomRank: 2)
!3887 = !DILocation(line: 1945, column: 5, scope: !3869, atomGroup: 383, atomRank: 1)
!3888 = !DILocation(line: 1951, column: 29, scope: !3889, atomGroup: 14, atomRank: 3)
!3889 = distinct !DILexicalBlock(scope: !3890, file: !2, line: 1950, column: 29)
!3890 = distinct !DILexicalBlock(scope: !3869, file: !2, line: 1950, column: 5)
!3891 = !DILocation(line: 1951, column: 29, scope: !3889, atomGroup: 14, atomRank: 2)
!3892 = !DILocation(line: 1951, column: 27, scope: !3889, atomGroup: 14, atomRank: 1)
!3893 = !DILocation(line: 1951, column: 29, scope: !3889, atomGroup: 386, atomRank: 3)
!3894 = !DILocation(line: 1951, column: 29, scope: !3889, atomGroup: 386, atomRank: 2)
!3895 = !DILocation(line: 1951, column: 9, scope: !3889)
!3896 = !DILocation(line: 1951, column: 27, scope: !3889, atomGroup: 386, atomRank: 1)
!3897 = !DILocation(line: 1951, column: 29, scope: !3889, atomGroup: 390, atomRank: 3)
!3898 = !DILocation(line: 1951, column: 29, scope: !3889, atomGroup: 390, atomRank: 2)
!3899 = !DILocation(line: 1951, column: 27, scope: !3889, atomGroup: 390, atomRank: 1)
!3900 = !DILocation(line: 1951, column: 29, scope: !3889, atomGroup: 394, atomRank: 3)
!3901 = !DILocation(line: 1951, column: 29, scope: !3889, atomGroup: 394, atomRank: 2)
!3902 = !DILocation(line: 1951, column: 27, scope: !3889, atomGroup: 394, atomRank: 1)
!3903 = !DILocation(line: 1953, column: 1, scope: !3869, atomGroup: 17, atomRank: 1)
!3904 = !DILocation(line: 1946, column: 29, scope: !3905, atomGroup: 6, atomRank: 3)
!3905 = distinct !DILexicalBlock(scope: !3906, file: !2, line: 1945, column: 30)
!3906 = distinct !DILexicalBlock(scope: !3869, file: !2, line: 1945, column: 5)
!3907 = !DILocation(line: 1946, column: 29, scope: !3905, atomGroup: 6, atomRank: 2)
!3908 = !DILocation(line: 1946, column: 9, scope: !3905)
!3909 = !DILocation(line: 1946, column: 27, scope: !3905, atomGroup: 6, atomRank: 1)
!3910 = !DILocation(line: 1947, column: 29, scope: !3905, atomGroup: 7, atomRank: 3)
!3911 = !DILocation(line: 1947, column: 29, scope: !3905, atomGroup: 7, atomRank: 2)
!3912 = !DILocation(line: 1947, column: 9, scope: !3905)
!3913 = !DILocation(line: 1947, column: 27, scope: !3905, atomGroup: 7, atomRank: 1)
!3914 = !DILocation(line: 1948, column: 29, scope: !3905, atomGroup: 8, atomRank: 3)
!3915 = !DILocation(line: 1948, column: 29, scope: !3905, atomGroup: 8, atomRank: 2)
!3916 = !DILocation(line: 1948, column: 9, scope: !3905)
!3917 = !DILocation(line: 1948, column: 27, scope: !3905, atomGroup: 8, atomRank: 1)
!3918 = !DILocation(line: 1945, column: 26, scope: !3906, atomGroup: 9, atomRank: 2)
!3919 = !DILocation(line: 1945, column: 19, scope: !3906, atomGroup: 4, atomRank: 1)
!3920 = !DILocation(line: 1945, column: 5, scope: !3869, atomGroup: 5, atomRank: 1)
!3921 = distinct !{!3921, !3922, !3923}
!3922 = !DILocation(line: 1945, column: 5, scope: !3869)
!3923 = !DILocation(line: 1949, column: 5, scope: !3869)
!3924 = distinct !DISubprogram(name: "AiThink_GetRollRange", scope: !2, file: !2, line: 1957, type: !2215, scopeLine: 1957, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3925, keyInstructions: true)
!3925 = !{!3926, !3927, !3928, !3929, !3930, !3931, !3932}
!3926 = !DILocalVariable(name: "ai", arg: 1, scope: !3924, file: !2, line: 1957, type: !473)
!3927 = !DILocalVariable(name: "tbl", arg: 2, scope: !3924, file: !2, line: 1957, type: !10)
!3928 = !DILocalVariable(name: "plan", scope: !3924, file: !2, line: 1958, type: !2060)
!3929 = !DILocalVariable(name: "idx", scope: !3924, file: !2, line: 1959, type: !10)
!3930 = !DILocalVariable(name: "total", scope: !3924, file: !2, line: 1960, type: !24)
!3931 = !DILocalVariable(name: "dist", scope: !3924, file: !2, line: 1961, type: !10)
!3932 = !DILocalVariable(name: "near", scope: !3924, file: !2, line: 1962, type: !10)
!3933 = !DILocation(line: 0, scope: !3924)
!3934 = !DILocation(line: 1958, column: 43, scope: !3924, atomGroup: 1, atomRank: 3)
!3935 = !DILocation(line: 1958, column: 38, scope: !3924, atomGroup: 1, atomRank: 2)
!3936 = !DILocation(line: 1964, column: 13, scope: !3937, atomGroup: 2, atomRank: 2)
!3937 = distinct !DILexicalBlock(scope: !3924, file: !2, line: 1964, column: 9)
!3938 = !DILocation(line: 1964, column: 13, scope: !3937, atomGroup: 2, atomRank: 1)
!3939 = !DILocation(line: 0, scope: !3937)
!3940 = !DILocation(line: 1969, column: 19, scope: !3924)
!3941 = !DILocation(line: 1969, column: 13, scope: !3924)
!3942 = !DILocation(line: 1969, column: 13, scope: !3924, atomGroup: 5, atomRank: 2)
!3943 = !DILocation(line: 1970, column: 33, scope: !3924)
!3944 = !DILocation(line: 1970, column: 12, scope: !3924, atomGroup: 6, atomRank: 2)
!3945 = !DILocation(line: 1971, column: 35, scope: !3924)
!3946 = !DILocation(line: 1971, column: 71, scope: !3924)
!3947 = !DILocation(line: 1971, column: 80, scope: !3924)
!3948 = !DILocation(line: 1971, column: 86, scope: !3924)
!3949 = !DILocation(line: 1971, column: 100, scope: !3924)
!3950 = !DILocation(line: 1971, column: 43, scope: !3924)
!3951 = !DILocation(line: 1971, column: 42, scope: !3924)
!3952 = !DILocation(line: 1971, column: 115, scope: !3924)
!3953 = !DILocation(line: 1971, column: 12, scope: !3924, atomGroup: 7, atomRank: 2)
!3954 = !DILocation(line: 1972, column: 9, scope: !3955)
!3955 = distinct !DILexicalBlock(scope: !3924, file: !2, line: 1972, column: 9)
!3956 = !DILocation(line: 1972, column: 15, scope: !3955, atomGroup: 8, atomRank: 2)
!3957 = !DILocation(line: 1972, column: 15, scope: !3955, atomGroup: 8, atomRank: 1)
!3958 = !DILocation(line: 1975, column: 14, scope: !3959, atomGroup: 10, atomRank: 2)
!3959 = distinct !DILexicalBlock(scope: !3924, file: !2, line: 1975, column: 9)
!3960 = !DILocation(line: 1975, column: 14, scope: !3959, atomGroup: 10, atomRank: 1)
!3961 = !DILocation(line: 1981, column: 24, scope: !3924, atomGroup: 14, atomRank: 2)
!3962 = !DILocation(line: 1981, column: 5, scope: !3924, atomGroup: 14, atomRank: 1)
!3963 = !DILocation(line: 1989, column: 14, scope: !3964, atomGroup: 17, atomRank: 2)
!3964 = distinct !DILexicalBlock(scope: !3924, file: !2, line: 1989, column: 9)
!3965 = !DILocation(line: 1989, column: 14, scope: !3964, atomGroup: 17, atomRank: 1)
!3966 = !DILocation(line: 1993, column: 1, scope: !3924, atomGroup: 20, atomRank: 1)
!3967 = distinct !DISubprogram(name: "AiThink_GetCond38Range", scope: !2, file: !2, line: 1996, type: !2055, scopeLine: 1996, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3968, keyInstructions: true)
!3968 = !{!3969, !3970, !3971, !3972}
!3969 = !DILocalVariable(name: "ai", arg: 1, scope: !3967, file: !2, line: 1996, type: !473)
!3970 = !DILocalVariable(name: "k", scope: !3967, file: !2, line: 1997, type: !13)
!3971 = !DILocalVariable(name: "plan", scope: !3967, file: !2, line: 1998, type: !2060)
!3972 = !DILocalVariable(name: "rate", scope: !3967, file: !2, line: 1999, type: !13)
!3973 = !DILocation(line: 0, scope: !3967)
!3974 = !DILocation(line: 1997, column: 13, scope: !3967, atomGroup: 1, atomRank: 2)
!3975 = !DILocation(line: 2001, column: 11, scope: !3976, atomGroup: 3, atomRank: 2)
!3976 = distinct !DILexicalBlock(scope: !3967, file: !2, line: 2001, column: 9)
!3977 = !DILocation(line: 2001, column: 11, scope: !3976, atomGroup: 3, atomRank: 1)
!3978 = !DILocation(line: 1998, column: 43, scope: !3967, atomGroup: 2, atomRank: 3)
!3979 = !DILocation(line: 1998, column: 38, scope: !3967, atomGroup: 2, atomRank: 2)
!3980 = !DILocation(line: 2004, column: 26, scope: !3967)
!3981 = !DILocation(line: 2004, column: 37, scope: !3967)
!3982 = !DILocation(line: 2004, column: 17, scope: !3967)
!3983 = !DILocation(line: 2004, column: 17, scope: !3967, atomGroup: 5, atomRank: 3)
!3984 = !DILocation(line: 2004, column: 12, scope: !3967, atomGroup: 5, atomRank: 2)
!3985 = !DILocation(line: 2005, column: 23, scope: !3967)
!3986 = !DILocation(line: 2005, column: 27, scope: !3967)
!3987 = !DILocation(line: 2005, column: 12, scope: !3967)
!3988 = !DILocation(line: 2005, column: 35, scope: !3967, atomGroup: 6, atomRank: 2)
!3989 = !DILocation(line: 2005, column: 5, scope: !3967, atomGroup: 6, atomRank: 1)
!3990 = !DILocation(line: 2006, column: 1, scope: !3967, atomGroup: 7, atomRank: 1)
!3991 = distinct !DISubprogram(name: "AiThink_RollGroupGate", scope: !2, file: !2, line: 2012, type: !2055, scopeLine: 2012, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !3992, keyInstructions: true)
!3992 = !{!3993, !3994, !3995, !3996, !3997, !3998, !3999, !4000, !4001, !4002, !4003, !4004}
!3993 = !DILocalVariable(name: "ai", arg: 1, scope: !3991, file: !2, line: 2012, type: !473)
!3994 = !DILocalVariable(name: "plan", scope: !3991, file: !2, line: 2013, type: !2060)
!3995 = !DILocalVariable(name: "sum", scope: !3991, file: !2, line: 2014, type: !10)
!3996 = !DILocalVariable(name: "c", scope: !3991, file: !2, line: 2015, type: !10)
!3997 = !DILocalVariable(name: "i", scope: !3991, file: !2, line: 2016, type: !10)
!3998 = !DILocalVariable(name: "sub", scope: !3991, file: !2, line: 2017, type: !10)
!3999 = !DILocalVariable(name: "roll", scope: !3991, file: !2, line: 2018, type: !10)
!4000 = !DILocalVariable(name: "prof", scope: !3991, file: !2, line: 2019, type: !32)
!4001 = !DILocalVariable(name: "lo0", scope: !3991, file: !2, line: 2020, type: !33)
!4002 = !DILocalVariable(name: "hi0", scope: !3991, file: !2, line: 2021, type: !33)
!4003 = !DILocalVariable(name: "lo1", scope: !3991, file: !2, line: 2022, type: !33)
!4004 = !DILocalVariable(name: "hi1", scope: !3991, file: !2, line: 2023, type: !33)
!4005 = !DILocation(line: 0, scope: !3991)
!4006 = !DILocation(line: 2013, column: 43, scope: !3991, atomGroup: 1, atomRank: 3)
!4007 = !DILocation(line: 2013, column: 38, scope: !3991, atomGroup: 1, atomRank: 2)
!4008 = !DILocation(line: 2018, column: 16, scope: !3991, atomGroup: 4, atomRank: 2)
!4009 = !DILocation(line: 2019, column: 61, scope: !3991)
!4010 = !DILocation(line: 2019, column: 70, scope: !3991)
!4011 = !DILocation(line: 2019, column: 76, scope: !3991)
!4012 = !DILocation(line: 2019, column: 90, scope: !3991)
!4013 = !DILocation(line: 2019, column: 33, scope: !3991)
!4014 = !DILocation(line: 2019, column: 33, scope: !3991, atomGroup: 5, atomRank: 2)
!4015 = !DILocation(line: 2020, column: 58, scope: !3991, atomGroup: 6, atomRank: 2)
!4016 = !DILocation(line: 2021, column: 58, scope: !3991, atomGroup: 7, atomRank: 2)
!4017 = !DILocation(line: 2022, column: 58, scope: !3991, atomGroup: 8, atomRank: 2)
!4018 = !DILocation(line: 2023, column: 58, scope: !3991, atomGroup: 9, atomRank: 2)
!4019 = !DILocation(line: 2025, column: 5, scope: !3991, atomGroup: 399, atomRank: 1)
!4020 = !DILocation(line: 2026, column: 21, scope: !4021, atomGroup: 12, atomRank: 2)
!4021 = distinct !DILexicalBlock(scope: !4022, file: !2, line: 2025, column: 24)
!4022 = distinct !DILexicalBlock(scope: !3991, file: !2, line: 2025, column: 5)
!4023 = !DILocation(line: 2027, column: 9, scope: !4021, atomGroup: 13, atomRank: 1)
!4024 = !DILocation(line: 2029, column: 43, scope: !4025)
!4025 = distinct !DILexicalBlock(scope: !4021, file: !2, line: 2027, column: 22)
!4026 = !DILocation(line: 2029, column: 50, scope: !4025)
!4027 = !DILocation(line: 2029, column: 58, scope: !4025)
!4028 = !DILocation(line: 2029, column: 20, scope: !4025)
!4029 = !DILocation(line: 2030, column: 13, scope: !4025, atomGroup: 15, atomRank: 1)
!4030 = !DILocation(line: 2032, column: 43, scope: !4025)
!4031 = !DILocation(line: 2032, column: 50, scope: !4025)
!4032 = !DILocation(line: 2032, column: 58, scope: !4025)
!4033 = !DILocation(line: 2032, column: 20, scope: !4025)
!4034 = !DILocation(line: 2033, column: 13, scope: !4025, atomGroup: 17, atomRank: 1)
!4035 = !DILocation(line: 2035, column: 19, scope: !4025, atomGroup: 18, atomRank: 2)
!4036 = !DILocation(line: 2036, column: 43, scope: !4025)
!4037 = !DILocation(line: 2036, column: 50, scope: !4025)
!4038 = !DILocation(line: 2036, column: 58, scope: !4025)
!4039 = !DILocation(line: 2036, column: 20, scope: !4025)
!4040 = !DILocation(line: 2037, column: 13, scope: !4025, atomGroup: 20, atomRank: 1)
!4041 = !DILocation(line: 0, scope: !4025)
!4042 = !DILocation(line: 2025, column: 20, scope: !4022, atomGroup: 22, atomRank: 2)
!4043 = !DILocation(line: 2025, column: 14, scope: !4022, atomGroup: 10, atomRank: 1)
!4044 = !DILocation(line: 2025, column: 5, scope: !3991, atomGroup: 11, atomRank: 1)
!4045 = distinct !{!4045, !4046, !4047}
!4046 = !DILocation(line: 2025, column: 5, scope: !3991)
!4047 = !DILocation(line: 2041, column: 5, scope: !3991)
!4048 = !DILocation(line: 2042, column: 14, scope: !4049, atomGroup: 24, atomRank: 2)
!4049 = distinct !DILexicalBlock(scope: !3991, file: !2, line: 2042, column: 9)
!4050 = !DILocation(line: 2042, column: 14, scope: !4049, atomGroup: 24, atomRank: 1)
!4051 = !DILocation(line: 2045, column: 17, scope: !3991, atomGroup: 26, atomRank: 2)
!4052 = !DILocation(line: 2046, column: 5, scope: !3991, atomGroup: 27, atomRank: 1)
!4053 = !DILocation(line: 0, scope: !483, inlinedAt: !4054)
!4054 = distinct !DILocation(line: 2051, column: 9, scope: !4055)
!4055 = distinct !DILexicalBlock(scope: !3991, file: !2, line: 2046, column: 18)
!4056 = !DILocation(line: 2052, column: 9, scope: !4055, atomGroup: 29, atomRank: 1)
!4057 = !DILocation(line: 0, scope: !483, inlinedAt: !4058)
!4058 = distinct !DILocation(line: 2054, column: 9, scope: !4055)
!4059 = !DILocation(line: 2055, column: 9, scope: !4055, atomGroup: 30, atomRank: 1)
!4060 = !DILocation(line: 44, column: 42, scope: !483, inlinedAt: !4061)
!4061 = !DILocation(line: 0, scope: !4055)
!4062 = !DILocation(line: 44, column: 50, scope: !483, inlinedAt: !4061)
!4063 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !4061)
!4064 = !DILocation(line: 44, column: 56, scope: !483, inlinedAt: !4061, atomGroup: 419, atomRank: 1)
!4065 = !DILocation(line: 45, column: 56, scope: !483, inlinedAt: !4061)
!4066 = !DILocation(line: 45, column: 40, scope: !483, inlinedAt: !4061)
!4067 = !DILocation(line: 45, column: 18, scope: !483, inlinedAt: !4061, atomGroup: 417, atomRank: 1)
!4068 = !DILocation(line: 46, column: 44, scope: !483, inlinedAt: !4061, atomGroup: 415, atomRank: 1)
!4069 = !DILocation(line: 46, column: 39, scope: !483, inlinedAt: !4061, atomGroup: 413, atomRank: 1)
!4070 = !DILocation(line: 47, column: 20, scope: !483, inlinedAt: !4061)
!4071 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !4061)
!4072 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !4061, atomGroup: 411, atomRank: 1)
!4073 = !DILocation(line: 47, column: 15, scope: !483, inlinedAt: !4061, atomGroup: 409, atomRank: 1)
!4074 = !DILocation(line: 49, column: 9, scope: !483, inlinedAt: !4061)
!4075 = !DILocation(line: 49, column: 19, scope: !483, inlinedAt: !4061, atomGroup: 407, atomRank: 1)
!4076 = !DILocation(line: 50, column: 9, scope: !483, inlinedAt: !4061)
!4077 = !DILocation(line: 50, column: 18, scope: !483, inlinedAt: !4061, atomGroup: 405, atomRank: 1)
!4078 = !DILocation(line: 51, column: 9, scope: !483, inlinedAt: !4061)
!4079 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !4061)
!4080 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !4061, atomGroup: 403, atomRank: 1)
!4081 = !DILocation(line: 51, column: 15, scope: !483, inlinedAt: !4061, atomGroup: 401, atomRank: 1)
!4082 = !DILocation(line: 2058, column: 1, scope: !3991, atomGroup: 32, atomRank: 1)
!4083 = distinct !DISubprogram(name: "AiThink_EvalRules", scope: !2, file: !2, line: 2065, type: !4084, scopeLine: 2065, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4087, keyInstructions: true)
!4084 = !DISubroutineType(types: !4085)
!4085 = !{null, !473, !4086}
!4086 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 64)
!4087 = !{!4088, !4089, !4090, !4092, !4093, !4094, !4095, !4096, !4097, !4098, !4099, !4100, !4101, !4102, !4103, !4108, !4109}
!4088 = !DILocalVariable(name: "ai", arg: 1, scope: !4083, file: !2, line: 2065, type: !473)
!4089 = !DILocalVariable(name: "list", arg: 2, scope: !4083, file: !2, line: 2065, type: !4086)
!4090 = !DILocalVariable(name: "res", scope: !4083, file: !2, line: 2066, type: !4091)
!4091 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 256, elements: !109)
!4092 = !DILocalVariable(name: "seq", scope: !4083, file: !2, line: 2067, type: !2062)
!4093 = !DILocalVariable(name: "n", scope: !4083, file: !2, line: 2068, type: !10)
!4094 = !DILocalVariable(name: "lastGroup", scope: !4083, file: !2, line: 2069, type: !10)
!4095 = !DILocalVariable(name: "st", scope: !4083, file: !2, line: 2070, type: !2222)
!4096 = !DILocalVariable(name: "plan", scope: !4083, file: !2, line: 2071, type: !2060)
!4097 = !DILocalVariable(name: "skipGroup", scope: !4083, file: !2, line: 2072, type: !10)
!4098 = !DILocalVariable(name: "rule", scope: !4083, file: !2, line: 2073, type: !101)
!4099 = !DILocalVariable(name: "r", scope: !4083, file: !2, line: 2074, type: !2065)
!4100 = !DILocalVariable(name: "i", scope: !4083, file: !2, line: 2075, type: !10)
!4101 = !DILocalVariable(name: "pass", scope: !4083, file: !2, line: 2076, type: !10)
!4102 = !DILocalVariable(name: "range", scope: !4083, file: !2, line: 2077, type: !10)
!4103 = !DILocalVariable(name: "cls", scope: !4104, file: !2, line: 2155, type: !10)
!4104 = distinct !DILexicalBlock(scope: !4105, file: !2, line: 2154, column: 30)
!4105 = distinct !DILexicalBlock(scope: !4106, file: !2, line: 2154, column: 13)
!4106 = distinct !DILexicalBlock(scope: !4107, file: !2, line: 2079, column: 39)
!4107 = distinct !DILexicalBlock(scope: !4083, file: !2, line: 2079, column: 5)
!4108 = !DILocalVariable(name: "next", scope: !4104, file: !2, line: 2156, type: !10)
!4109 = !DILabel(scope: !4106, name: "next", file: !2, line: 2179, column: 5)
!4110 = distinct !DIAssignID()
!4111 = !DILocation(line: 0, scope: !4083)
!4112 = !DILocation(line: 2066, column: 5, scope: !4083)
!4113 = !DILocation(line: 2067, column: 41, scope: !4083, atomGroup: 1, atomRank: 3)
!4114 = !DILocation(line: 2067, column: 36, scope: !4083, atomGroup: 1, atomRank: 2)
!4115 = !DILocation(line: 2070, column: 43, scope: !4083, atomGroup: 3, atomRank: 3)
!4116 = !DILocation(line: 2070, column: 38, scope: !4083, atomGroup: 3, atomRank: 2)
!4117 = !DILocation(line: 2071, column: 43, scope: !4083, atomGroup: 4, atomRank: 3)
!4118 = !DILocation(line: 2071, column: 38, scope: !4083, atomGroup: 4, atomRank: 2)
!4119 = !DILocation(line: 2079, column: 27, scope: !4107)
!4120 = !DILocation(line: 2079, column: 19, scope: !4107, atomGroup: 425, atomRank: 1)
!4121 = !DILocation(line: 2079, column: 5, scope: !4083, atomGroup: 426, atomRank: 1)
!4122 = !DILocation(line: 2080, column: 24, scope: !4106, atomGroup: 9, atomRank: 2)
!4123 = !DILocation(line: 2080, column: 22, scope: !4106, atomGroup: 9, atomRank: 1)
!4124 = !DILocation(line: 2081, column: 23, scope: !4106)
!4125 = !DILocation(line: 2081, column: 17, scope: !4106, atomGroup: 10, atomRank: 2)
!4126 = !DILocation(line: 2082, column: 32, scope: !4127)
!4127 = distinct !DILexicalBlock(scope: !4106, file: !2, line: 2082, column: 13)
!4128 = !DILocation(line: 2082, column: 26, scope: !4127)
!4129 = !DILocation(line: 2082, column: 23, scope: !4127, atomGroup: 11, atomRank: 2)
!4130 = !DILocation(line: 2082, column: 23, scope: !4127, atomGroup: 11, atomRank: 1)
!4131 = !DILocation(line: 2085, column: 20, scope: !4132)
!4132 = distinct !DILexicalBlock(scope: !4106, file: !2, line: 2085, column: 13)
!4133 = !DILocation(line: 2085, column: 26, scope: !4132)
!4134 = !DILocation(line: 2085, column: 42, scope: !4132, atomGroup: 13, atomRank: 2)
!4135 = !DILocation(line: 2085, column: 13, scope: !4132, atomGroup: 13, atomRank: 1)
!4136 = !DILocation(line: 0, scope: !3487, inlinedAt: !4137)
!4137 = distinct !DILocation(line: 2088, column: 21, scope: !4106)
!4138 = !DILocation(line: 1664, column: 5, scope: !3487, inlinedAt: !4137, atomGroup: 1, atomRank: 1)
!4139 = !DILocation(line: 0, scope: !3493, inlinedAt: !4137)
!4140 = !DILocation(line: 2088, column: 19, scope: !4106, atomGroup: 15, atomRank: 1)
!4141 = !DILocation(line: 2089, column: 19, scope: !4142)
!4142 = distinct !DILexicalBlock(scope: !4106, file: !2, line: 2089, column: 13)
!4143 = !DILocation(line: 2089, column: 25, scope: !4142, atomGroup: 16, atomRank: 1)
!4144 = !DILocation(line: 2089, column: 25, scope: !4142, atomGroup: 490, atomRank: 1)
!4145 = !DILocation(line: 0, scope: !4142)
!4146 = !DILocation(line: 2098, column: 32, scope: !4147)
!4147 = distinct !DILexicalBlock(scope: !4106, file: !2, line: 2098, column: 13)
!4148 = !DILocation(line: 2098, column: 26, scope: !4147)
!4149 = !DILocation(line: 2098, column: 23, scope: !4147, atomGroup: 24, atomRank: 2)
!4150 = !DILocation(line: 2098, column: 23, scope: !4147, atomGroup: 24, atomRank: 1)
!4151 = !DILocation(line: 2099, column: 37, scope: !4152, atomGroup: 25, atomRank: 1)
!4152 = distinct !DILexicalBlock(scope: !4153, file: !2, line: 2099, column: 17)
!4153 = distinct !DILexicalBlock(scope: !4147, file: !2, line: 2098, column: 39)
!4154 = !DILocation(line: 2100, column: 21, scope: !4155)
!4155 = distinct !DILexicalBlock(scope: !4156, file: !2, line: 2100, column: 21)
!4156 = distinct !DILexicalBlock(scope: !4152, file: !2, line: 2099, column: 84)
!4157 = !DILocation(line: 2100, column: 47, scope: !4155, atomGroup: 28, atomRank: 2)
!4158 = !DILocation(line: 2100, column: 47, scope: !4155, atomGroup: 28, atomRank: 1)
!4159 = !DILocation(line: 2101, column: 39, scope: !4160, atomGroup: 29, atomRank: 3)
!4160 = distinct !DILexicalBlock(scope: !4155, file: !2, line: 2100, column: 53)
!4161 = !DILocation(line: 2101, column: 33, scope: !4160, atomGroup: 29, atomRank: 2)
!4162 = !DILocation(line: 2102, column: 21, scope: !4160, atomGroup: 30, atomRank: 1)
!4163 = !DILocation(line: 2105, column: 13, scope: !4153, atomGroup: 422, atomRank: 1)
!4164 = !DILocation(line: 2107, column: 17, scope: !4165)
!4165 = distinct !DILexicalBlock(scope: !4166, file: !2, line: 2105, column: 37)
!4166 = distinct !DILexicalBlock(scope: !4153, file: !2, line: 2105, column: 13)
!4167 = !DILocation(line: 2107, column: 24, scope: !4165, atomGroup: 35, atomRank: 1)
!4168 = !DILocation(line: 2108, column: 32, scope: !4169)
!4169 = distinct !DILexicalBlock(scope: !4165, file: !2, line: 2108, column: 21)
!4170 = !DILocation(line: 2108, column: 40, scope: !4169)
!4171 = !DILocation(line: 2108, column: 45, scope: !4169, atomGroup: 36, atomRank: 2)
!4172 = !DILocation(line: 2108, column: 45, scope: !4169, atomGroup: 36, atomRank: 1)
!4173 = !DILocation(line: 0, scope: !3924, inlinedAt: !4174)
!4174 = distinct !DILocation(line: 2109, column: 29, scope: !4175)
!4175 = distinct !DILexicalBlock(scope: !4169, file: !2, line: 2108, column: 50)
!4176 = !DILocation(line: 0, scope: !3937, inlinedAt: !4174)
!4177 = !DILocation(line: 1969, column: 13, scope: !3924, inlinedAt: !4174)
!4178 = !DILocation(line: 1969, column: 13, scope: !3924, inlinedAt: !4174, atomGroup: 5, atomRank: 2)
!4179 = !DILocation(line: 1970, column: 33, scope: !3924, inlinedAt: !4174)
!4180 = !DILocation(line: 1970, column: 12, scope: !3924, inlinedAt: !4174, atomGroup: 6, atomRank: 2)
!4181 = !DILocation(line: 1971, column: 35, scope: !3924, inlinedAt: !4174)
!4182 = !DILocation(line: 1971, column: 71, scope: !3924, inlinedAt: !4174)
!4183 = !DILocation(line: 1971, column: 80, scope: !3924, inlinedAt: !4174)
!4184 = !DILocation(line: 1971, column: 86, scope: !3924, inlinedAt: !4174)
!4185 = !DILocation(line: 1971, column: 100, scope: !3924, inlinedAt: !4174)
!4186 = !DILocation(line: 1971, column: 43, scope: !3924, inlinedAt: !4174)
!4187 = !DILocation(line: 1971, column: 42, scope: !3924, inlinedAt: !4174)
!4188 = !DILocation(line: 1971, column: 115, scope: !3924, inlinedAt: !4174)
!4189 = !DILocation(line: 1971, column: 12, scope: !3924, inlinedAt: !4174, atomGroup: 7, atomRank: 2)
!4190 = !DILocation(line: 1972, column: 9, scope: !3955, inlinedAt: !4174)
!4191 = !DILocation(line: 1972, column: 15, scope: !3955, inlinedAt: !4174, atomGroup: 8, atomRank: 2)
!4192 = !DILocation(line: 1972, column: 15, scope: !3955, inlinedAt: !4174, atomGroup: 8, atomRank: 1)
!4193 = !DILocation(line: 1975, column: 14, scope: !3959, inlinedAt: !4174, atomGroup: 10, atomRank: 2)
!4194 = !DILocation(line: 1975, column: 14, scope: !3959, inlinedAt: !4174, atomGroup: 10, atomRank: 1)
!4195 = !DILocation(line: 1981, column: 24, scope: !3924, inlinedAt: !4174, atomGroup: 14, atomRank: 2)
!4196 = !DILocation(line: 1981, column: 5, scope: !3924, inlinedAt: !4174, atomGroup: 14, atomRank: 1)
!4197 = !DILocation(line: 1989, column: 14, scope: !3964, inlinedAt: !4174, atomGroup: 17, atomRank: 2)
!4198 = !DILocation(line: 1989, column: 14, scope: !3964, inlinedAt: !4174, atomGroup: 17, atomRank: 1)
!4199 = !DILocation(line: 2110, column: 41, scope: !4200, atomGroup: 38, atomRank: 2)
!4200 = distinct !DILexicalBlock(scope: !4169, file: !2, line: 2110, column: 28)
!4201 = !DILocation(line: 2110, column: 41, scope: !4200, atomGroup: 38, atomRank: 1)
!4202 = !DILocation(line: 2111, column: 31, scope: !4203)
!4203 = distinct !DILexicalBlock(scope: !4204, file: !2, line: 2111, column: 25)
!4204 = distinct !DILexicalBlock(scope: !4200, file: !2, line: 2110, column: 47)
!4205 = !DILocation(line: 2111, column: 35, scope: !4203, atomGroup: 39, atomRank: 1)
!4206 = !DILocation(line: 0, scope: !3924, inlinedAt: !4207)
!4207 = distinct !DILocation(line: 2113, column: 37, scope: !4208)
!4208 = distinct !DILexicalBlock(scope: !4209, file: !2, line: 2112, column: 44)
!4209 = distinct !DILexicalBlock(scope: !4210, file: !2, line: 2112, column: 29)
!4210 = distinct !DILexicalBlock(scope: !4203, file: !2, line: 2111, column: 41)
!4211 = !DILocation(line: 1969, column: 13, scope: !3924, inlinedAt: !4207)
!4212 = !DILocation(line: 1969, column: 13, scope: !3924, inlinedAt: !4207, atomGroup: 5, atomRank: 2)
!4213 = !DILocation(line: 1970, column: 33, scope: !3924, inlinedAt: !4207)
!4214 = !DILocation(line: 1970, column: 12, scope: !3924, inlinedAt: !4207, atomGroup: 6, atomRank: 2)
!4215 = !DILocation(line: 1971, column: 35, scope: !3924, inlinedAt: !4207)
!4216 = !DILocation(line: 1971, column: 71, scope: !3924, inlinedAt: !4207)
!4217 = !DILocation(line: 1971, column: 80, scope: !3924, inlinedAt: !4207)
!4218 = !DILocation(line: 1971, column: 86, scope: !3924, inlinedAt: !4207)
!4219 = !DILocation(line: 1971, column: 100, scope: !3924, inlinedAt: !4207)
!4220 = !DILocation(line: 1971, column: 43, scope: !3924, inlinedAt: !4207)
!4221 = !DILocation(line: 1971, column: 42, scope: !3924, inlinedAt: !4207)
!4222 = !DILocation(line: 1971, column: 115, scope: !3924, inlinedAt: !4207)
!4223 = !DILocation(line: 1971, column: 12, scope: !3924, inlinedAt: !4207, atomGroup: 7, atomRank: 2)
!4224 = !DILocation(line: 1972, column: 15, scope: !3955, inlinedAt: !4207, atomGroup: 8, atomRank: 2)
!4225 = !DILocation(line: 1972, column: 15, scope: !3955, inlinedAt: !4207, atomGroup: 8, atomRank: 1)
!4226 = !DILocation(line: 0, scope: !4165)
!4227 = !DILocation(line: 2117, column: 32, scope: !4228)
!4228 = distinct !DILexicalBlock(scope: !4165, file: !2, line: 2117, column: 21)
!4229 = !DILocation(line: 2117, column: 21, scope: !4228)
!4230 = !DILocation(line: 2117, column: 47, scope: !4228, atomGroup: 42, atomRank: 2)
!4231 = !DILocation(line: 2117, column: 47, scope: !4228, atomGroup: 42, atomRank: 1)
!4232 = !DILocation(line: 0, scope: !3967, inlinedAt: !4233)
!4233 = distinct !DILocation(line: 2118, column: 29, scope: !4234)
!4234 = distinct !DILexicalBlock(scope: !4228, file: !2, line: 2117, column: 56)
!4235 = !DILocation(line: 1997, column: 13, scope: !3967, inlinedAt: !4233, atomGroup: 1, atomRank: 2)
!4236 = !DILocation(line: 2001, column: 11, scope: !3976, inlinedAt: !4233, atomGroup: 3, atomRank: 2)
!4237 = !DILocation(line: 2001, column: 11, scope: !3976, inlinedAt: !4233, atomGroup: 3, atomRank: 1)
!4238 = !DILocation(line: 2004, column: 37, scope: !3967, inlinedAt: !4233)
!4239 = !DILocation(line: 2004, column: 17, scope: !3967, inlinedAt: !4233)
!4240 = !DILocation(line: 2004, column: 17, scope: !3967, inlinedAt: !4233, atomGroup: 5, atomRank: 3)
!4241 = !DILocation(line: 2004, column: 12, scope: !3967, inlinedAt: !4233, atomGroup: 5, atomRank: 2)
!4242 = !DILocation(line: 2005, column: 23, scope: !3967, inlinedAt: !4233)
!4243 = !DILocation(line: 2005, column: 27, scope: !3967, inlinedAt: !4233)
!4244 = !DILocation(line: 2005, column: 12, scope: !3967, inlinedAt: !4233)
!4245 = !DILocation(line: 2005, column: 35, scope: !3967, inlinedAt: !4233, atomGroup: 6, atomRank: 2)
!4246 = !DILocation(line: 2005, column: 5, scope: !3967, inlinedAt: !4233, atomGroup: 6, atomRank: 1)
!4247 = !DILocation(line: 2120, column: 31, scope: !4165, atomGroup: 44, atomRank: 2)
!4248 = !DILocation(line: 2120, column: 29, scope: !4165, atomGroup: 44, atomRank: 1)
!4249 = !DILocation(line: 2121, column: 22, scope: !4165, atomGroup: 45, atomRank: 2)
!4250 = !DILocation(line: 2122, column: 27, scope: !4165, atomGroup: 46, atomRank: 2)
!4251 = !DILocation(line: 2122, column: 25, scope: !4165, atomGroup: 46, atomRank: 1)
!4252 = !DILocation(line: 2123, column: 20, scope: !4165)
!4253 = !DILocation(line: 2123, column: 24, scope: !4165, atomGroup: 47, atomRank: 1)
!4254 = !DILocation(line: 2105, column: 33, scope: !4166, atomGroup: 48, atomRank: 2)
!4255 = !DILocation(line: 2105, column: 27, scope: !4166, atomGroup: 32, atomRank: 1)
!4256 = !DILocation(line: 2105, column: 13, scope: !4153, atomGroup: 33, atomRank: 1)
!4257 = distinct !{!4257, !4258, !4259}
!4258 = !DILocation(line: 2105, column: 13, scope: !4153)
!4259 = !DILocation(line: 2124, column: 13, scope: !4153)
!4260 = !DILocation(line: 2126, column: 27, scope: !4106, atomGroup: 50, atomRank: 3)
!4261 = !DILocation(line: 2126, column: 21, scope: !4106, atomGroup: 50, atomRank: 2)
!4262 = !DILocation(line: 2129, column: 17, scope: !4263)
!4263 = distinct !DILexicalBlock(scope: !4264, file: !2, line: 2129, column: 17)
!4264 = distinct !DILexicalBlock(scope: !4265, file: !2, line: 2128, column: 33)
!4265 = distinct !DILexicalBlock(scope: !4106, file: !2, line: 2128, column: 9)
!4266 = !DILocation(line: 2129, column: 31, scope: !4263, atomGroup: 427, atomRank: 1)
!4267 = !DILocation(line: 2130, column: 24, scope: !4268, atomGroup: 428, atomRank: 2)
!4268 = distinct !DILexicalBlock(scope: !4263, file: !2, line: 2129, column: 40)
!4269 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 429, atomRank: 2)
!4270 = distinct !DILexicalBlock(scope: !4268, file: !2, line: 2131, column: 21)
!4271 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 429, atomRank: 1)
!4272 = !DILocation(line: 2140, column: 26, scope: !4264, atomGroup: 430, atomRank: 1)
!4273 = !DILocation(line: 2141, column: 24, scope: !4264, atomGroup: 431, atomRank: 1)
!4274 = !DILocation(line: 2142, column: 80, scope: !4264)
!4275 = !DILocation(line: 2142, column: 69, scope: !4264)
!4276 = !DILocation(line: 2142, column: 104, scope: !4264)
!4277 = !DILocation(line: 2142, column: 20, scope: !4264, atomGroup: 432, atomRank: 2)
!4278 = !DILocation(line: 2143, column: 20, scope: !4264, atomGroup: 433, atomRank: 1)
!4279 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 434, atomRank: 2)
!4280 = distinct !DILexicalBlock(scope: !4264, file: !2, line: 2144, column: 17)
!4281 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 434, atomRank: 1)
!4282 = !DILocation(line: 2129, column: 31, scope: !4263, atomGroup: 55, atomRank: 1)
!4283 = !DILocation(line: 2130, column: 24, scope: !4268, atomGroup: 56, atomRank: 2)
!4284 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 57, atomRank: 2)
!4285 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 57, atomRank: 1)
!4286 = !DILocation(line: 2140, column: 26, scope: !4264, atomGroup: 63, atomRank: 1)
!4287 = !DILocation(line: 2141, column: 24, scope: !4264, atomGroup: 64, atomRank: 1)
!4288 = !DILocation(line: 2142, column: 20, scope: !4264, atomGroup: 65, atomRank: 2)
!4289 = !DILocation(line: 2143, column: 20, scope: !4264, atomGroup: 66, atomRank: 1)
!4290 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 67, atomRank: 2)
!4291 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 67, atomRank: 1)
!4292 = !DILocation(line: 2129, column: 31, scope: !4263, atomGroup: 491, atomRank: 1)
!4293 = !DILocation(line: 2130, column: 24, scope: !4268, atomGroup: 492, atomRank: 2)
!4294 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 493, atomRank: 2)
!4295 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 493, atomRank: 1)
!4296 = !DILocation(line: 2140, column: 26, scope: !4264, atomGroup: 494, atomRank: 1)
!4297 = !DILocation(line: 2141, column: 24, scope: !4264, atomGroup: 495, atomRank: 1)
!4298 = !DILocation(line: 2142, column: 20, scope: !4264, atomGroup: 496, atomRank: 2)
!4299 = !DILocation(line: 2143, column: 20, scope: !4264, atomGroup: 497, atomRank: 1)
!4300 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 498, atomRank: 2)
!4301 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 498, atomRank: 1)
!4302 = !DILocation(line: 2129, column: 31, scope: !4263, atomGroup: 502, atomRank: 1)
!4303 = !DILocation(line: 2130, column: 24, scope: !4268, atomGroup: 503, atomRank: 2)
!4304 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 504, atomRank: 2)
!4305 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 504, atomRank: 1)
!4306 = !DILocation(line: 2140, column: 26, scope: !4264, atomGroup: 505, atomRank: 1)
!4307 = !DILocation(line: 2141, column: 24, scope: !4264, atomGroup: 506, atomRank: 1)
!4308 = !DILocation(line: 2142, column: 20, scope: !4264, atomGroup: 507, atomRank: 2)
!4309 = !DILocation(line: 2143, column: 20, scope: !4264, atomGroup: 508, atomRank: 1)
!4310 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 509, atomRank: 2)
!4311 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 509, atomRank: 1)
!4312 = !DILocation(line: 2129, column: 31, scope: !4263, atomGroup: 513, atomRank: 1)
!4313 = !DILocation(line: 2130, column: 24, scope: !4268, atomGroup: 514, atomRank: 2)
!4314 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 515, atomRank: 2)
!4315 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 515, atomRank: 1)
!4316 = !DILocation(line: 2140, column: 26, scope: !4264, atomGroup: 516, atomRank: 1)
!4317 = !DILocation(line: 2141, column: 24, scope: !4264, atomGroup: 517, atomRank: 1)
!4318 = !DILocation(line: 2142, column: 20, scope: !4264, atomGroup: 518, atomRank: 2)
!4319 = !DILocation(line: 2143, column: 20, scope: !4264, atomGroup: 519, atomRank: 1)
!4320 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 520, atomRank: 2)
!4321 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 520, atomRank: 1)
!4322 = !DILocation(line: 2129, column: 31, scope: !4263, atomGroup: 524, atomRank: 1)
!4323 = !DILocation(line: 2130, column: 24, scope: !4268, atomGroup: 525, atomRank: 2)
!4324 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 526, atomRank: 2)
!4325 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 526, atomRank: 1)
!4326 = !DILocation(line: 2140, column: 26, scope: !4264, atomGroup: 527, atomRank: 1)
!4327 = !DILocation(line: 2141, column: 24, scope: !4264, atomGroup: 528, atomRank: 1)
!4328 = !DILocation(line: 2142, column: 20, scope: !4264, atomGroup: 529, atomRank: 2)
!4329 = !DILocation(line: 2143, column: 20, scope: !4264, atomGroup: 530, atomRank: 1)
!4330 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 531, atomRank: 2)
!4331 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 531, atomRank: 1)
!4332 = !DILocation(line: 2129, column: 31, scope: !4263, atomGroup: 535, atomRank: 1)
!4333 = !DILocation(line: 2130, column: 24, scope: !4268, atomGroup: 536, atomRank: 2)
!4334 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 537, atomRank: 2)
!4335 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 537, atomRank: 1)
!4336 = !DILocation(line: 2140, column: 26, scope: !4264, atomGroup: 538, atomRank: 1)
!4337 = !DILocation(line: 2141, column: 24, scope: !4264, atomGroup: 539, atomRank: 1)
!4338 = !DILocation(line: 2142, column: 20, scope: !4264, atomGroup: 540, atomRank: 2)
!4339 = !DILocation(line: 2143, column: 20, scope: !4264, atomGroup: 541, atomRank: 1)
!4340 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 542, atomRank: 2)
!4341 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 542, atomRank: 1)
!4342 = !DILocation(line: 2129, column: 31, scope: !4263, atomGroup: 546, atomRank: 1)
!4343 = !DILocation(line: 2130, column: 24, scope: !4268, atomGroup: 547, atomRank: 2)
!4344 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 548, atomRank: 2)
!4345 = !DILocation(line: 2131, column: 26, scope: !4270, atomGroup: 548, atomRank: 1)
!4346 = !DILocation(line: 2140, column: 26, scope: !4264, atomGroup: 549, atomRank: 1)
!4347 = !DILocation(line: 2141, column: 24, scope: !4264, atomGroup: 550, atomRank: 1)
!4348 = !DILocation(line: 2142, column: 20, scope: !4264, atomGroup: 551, atomRank: 2)
!4349 = !DILocation(line: 2143, column: 20, scope: !4264, atomGroup: 552, atomRank: 1)
!4350 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 553, atomRank: 2)
!4351 = !DILocation(line: 2144, column: 22, scope: !4280, atomGroup: 553, atomRank: 1)
!4352 = !DILocation(line: 2151, column: 19, scope: !4353)
!4353 = distinct !DILexicalBlock(scope: !4106, file: !2, line: 2151, column: 13)
!4354 = !DILocation(line: 2151, column: 24, scope: !4353, atomGroup: 73, atomRank: 1)
!4355 = !DILocation(line: 2155, column: 29, scope: !4104, atomGroup: 76, atomRank: 2)
!4356 = !DILocation(line: 0, scope: !4104)
!4357 = !DILocation(line: 2156, column: 30, scope: !4104)
!4358 = !DILocation(line: 2156, column: 24, scope: !4104)
!4359 = !DILocation(line: 2156, column: 36, scope: !4104, atomGroup: 77, atomRank: 2)
!4360 = !DILocation(line: 2158, column: 19, scope: !4104)
!4361 = !DILocation(line: 2158, column: 24, scope: !4104, atomGroup: 78, atomRank: 1)
!4362 = !DILocation(line: 2159, column: 33, scope: !4104, atomGroup: 79, atomRank: 3)
!4363 = !DILocation(line: 2159, column: 27, scope: !4104, atomGroup: 79, atomRank: 2)
!4364 = !DILocation(line: 2159, column: 19, scope: !4104)
!4365 = !DILocation(line: 2159, column: 25, scope: !4104, atomGroup: 79, atomRank: 1)
!4366 = !DILocation(line: 2160, column: 21, scope: !4367, atomGroup: 80, atomRank: 2)
!4367 = distinct !DILexicalBlock(scope: !4104, file: !2, line: 2160, column: 17)
!4368 = !DILocation(line: 2160, column: 21, scope: !4367, atomGroup: 80, atomRank: 1)
!4369 = !DILocation(line: 2163, column: 19, scope: !4104)
!4370 = !DILocation(line: 2163, column: 13, scope: !4104)
!4371 = !DILocation(line: 2163, column: 39, scope: !4104)
!4372 = !DILocation(line: 2163, column: 39, scope: !4104, atomGroup: 82, atomRank: 2)
!4373 = !DILocation(line: 2163, column: 39, scope: !4104, atomGroup: 82, atomRank: 1)
!4374 = !DILocation(line: 2164, column: 19, scope: !4104)
!4375 = !DILocation(line: 2164, column: 34, scope: !4104)
!4376 = !DILocation(line: 2164, column: 13, scope: !4104)
!4377 = !DILocation(line: 2164, column: 38, scope: !4104)
!4378 = !DILocation(line: 2164, column: 38, scope: !4104, atomGroup: 83, atomRank: 2)
!4379 = !DILocation(line: 2164, column: 38, scope: !4104, atomGroup: 83, atomRank: 1)
!4380 = !DILocation(line: 2165, column: 13, scope: !4104, atomGroup: 84, atomRank: 1)
!4381 = !DILocation(line: 2167, column: 19, scope: !4382)
!4382 = distinct !DILexicalBlock(scope: !4106, file: !2, line: 2167, column: 13)
!4383 = !DILocation(line: 2167, column: 25, scope: !4382, atomGroup: 85, atomRank: 1)
!4384 = !DILocation(line: 0, scope: !4382)
!4385 = !DILocation(line: 2174, column: 14, scope: !4106)
!4386 = !DILocation(line: 2174, column: 24, scope: !4106, atomGroup: 88, atomRank: 1)
!4387 = !DILocation(line: 2175, column: 33, scope: !4106, atomGroup: 89, atomRank: 3)
!4388 = !DILocation(line: 2175, column: 27, scope: !4106, atomGroup: 89, atomRank: 2)
!4389 = !DILocation(line: 2175, column: 14, scope: !4106)
!4390 = !DILocation(line: 2175, column: 25, scope: !4106, atomGroup: 89, atomRank: 1)
!4391 = !DILocation(line: 2176, column: 30, scope: !4106, atomGroup: 90, atomRank: 2)
!4392 = !DILocation(line: 2176, column: 14, scope: !4106)
!4393 = !DILocation(line: 2176, column: 23, scope: !4106, atomGroup: 90, atomRank: 1)
!4394 = !DILocation(line: 2177, column: 31, scope: !4106)
!4395 = !DILocation(line: 2177, column: 9, scope: !4106)
!4396 = !DILocation(line: 2178, column: 9, scope: !4106, atomGroup: 91, atomRank: 1)
!4397 = !DILocation(line: 2079, column: 35, scope: !4107, atomGroup: 92, atomRank: 2)
!4398 = !DILocation(line: 2079, column: 21, scope: !4107)
!4399 = !DILocation(line: 2079, column: 19, scope: !4107, atomGroup: 7, atomRank: 1)
!4400 = !DILocation(line: 2079, column: 5, scope: !4083, atomGroup: 8, atomRank: 1)
!4401 = distinct !{!4401, !4402, !4403}
!4402 = !DILocation(line: 2079, column: 5, scope: !4083)
!4403 = !DILocation(line: 2180, column: 5, scope: !4083)
!4404 = !DILocation(line: 2181, column: 1, scope: !4083)
!4405 = !DILocation(line: 2181, column: 1, scope: !4083, atomGroup: 94, atomRank: 1)
!4406 = !DISubprogram(name: "BtlAiSeq_PushRule", scope: !2, file: !2, line: 747, type: !4407, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4407 = !DISubroutineType(types: !4408)
!4408 = !{null, !473, !4409}
!4409 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!4410 = distinct !DISubprogram(name: "AiThink_GetBlastStep", scope: !2, file: !2, line: 2188, type: !2055, scopeLine: 2188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4411, keyInstructions: true)
!4411 = !{!4412, !4413, !4414, !4415, !4416}
!4412 = !DILocalVariable(name: "ai", arg: 1, scope: !4410, file: !2, line: 2188, type: !473)
!4413 = !DILocalVariable(name: "act", scope: !4410, file: !2, line: 2189, type: !62)
!4414 = !DILocalVariable(name: "action", scope: !4410, file: !2, line: 2190, type: !10)
!4415 = !DILocalVariable(name: "seq", scope: !4410, file: !2, line: 2191, type: !2062)
!4416 = !DILocalVariable(name: "k", scope: !4410, file: !2, line: 2192, type: !10)
!4417 = !DILocation(line: 0, scope: !4410)
!4418 = !DILocation(line: 2189, column: 69, scope: !4410)
!4419 = !DILocation(line: 2189, column: 78, scope: !4410)
!4420 = !DILocation(line: 2189, column: 84, scope: !4410)
!4421 = !DILocation(line: 2189, column: 84, scope: !4410, atomGroup: 1, atomRank: 2)
!4422 = !DILocation(line: 2190, column: 43, scope: !4410)
!4423 = !DILocation(line: 2190, column: 18, scope: !4410, atomGroup: 2, atomRank: 2)
!4424 = !DILocation(line: 2191, column: 41, scope: !4410, atomGroup: 3, atomRank: 3)
!4425 = !DILocation(line: 2191, column: 36, scope: !4410, atomGroup: 3, atomRank: 2)
!4426 = !DILocation(line: 2194, column: 14, scope: !4427)
!4427 = distinct !DILexicalBlock(scope: !4410, file: !2, line: 2194, column: 9)
!4428 = !DILocation(line: 2194, column: 9, scope: !4427)
!4429 = !DILocation(line: 2194, column: 31, scope: !4427, atomGroup: 5, atomRank: 2)
!4430 = !DILocation(line: 2194, column: 31, scope: !4427, atomGroup: 5, atomRank: 1)
!4431 = !DILocation(line: 2197, column: 16, scope: !4432, atomGroup: 7, atomRank: 2)
!4432 = distinct !DILexicalBlock(scope: !4410, file: !2, line: 2197, column: 9)
!4433 = !DILocation(line: 2197, column: 16, scope: !4432, atomGroup: 7, atomRank: 1)
!4434 = !DILocation(line: 2200, column: 14, scope: !4435)
!4435 = distinct !DILexicalBlock(scope: !4410, file: !2, line: 2200, column: 9)
!4436 = !DILocation(line: 2200, column: 20, scope: !4435)
!4437 = !DILocation(line: 2200, column: 20, scope: !4435, atomGroup: 9, atomRank: 2)
!4438 = !DILocation(line: 2200, column: 20, scope: !4435, atomGroup: 9, atomRank: 1)
!4439 = !DILocation(line: 2201, column: 23, scope: !4440, atomGroup: 10, atomRank: 2)
!4440 = distinct !DILexicalBlock(scope: !4435, file: !2, line: 2200, column: 29)
!4441 = !DILocation(line: 2201, column: 9, scope: !4440, atomGroup: 10, atomRank: 1)
!4442 = !DILocation(line: 2203, column: 19, scope: !4410, atomGroup: 11, atomRank: 2)
!4443 = !DILocation(line: 2203, column: 5, scope: !4410, atomGroup: 11, atomRank: 1)
!4444 = !DILocation(line: 2204, column: 1, scope: !4410, atomGroup: 12, atomRank: 1)
!4445 = distinct !DISubprogram(name: "AiThink_TickCooldown", scope: !2, file: !2, line: 2207, type: !3870, scopeLine: 2207, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4446, keyInstructions: true)
!4446 = !{!4447, !4448}
!4447 = !DILocalVariable(name: "ai", arg: 1, scope: !4445, file: !2, line: 2207, type: !473)
!4448 = !DILocalVariable(name: "plan", scope: !4445, file: !2, line: 2208, type: !2060)
!4449 = !DILocation(line: 0, scope: !4445)
!4450 = !DILocation(line: 2208, column: 43, scope: !4445, atomGroup: 1, atomRank: 3)
!4451 = !DILocation(line: 2208, column: 38, scope: !4445, atomGroup: 1, atomRank: 2)
!4452 = !DILocation(line: 2210, column: 15, scope: !4453)
!4453 = distinct !DILexicalBlock(scope: !4445, file: !2, line: 2210, column: 9)
!4454 = !DILocation(line: 2210, column: 24, scope: !4453, atomGroup: 2, atomRank: 2)
!4455 = !DILocation(line: 2210, column: 24, scope: !4453, atomGroup: 2, atomRank: 1)
!4456 = !DILocation(line: 2211, column: 23, scope: !4457, atomGroup: 3, atomRank: 2)
!4457 = distinct !DILexicalBlock(scope: !4453, file: !2, line: 2210, column: 29)
!4458 = !DILocation(line: 2211, column: 23, scope: !4457, atomGroup: 3, atomRank: 1)
!4459 = !DILocation(line: 2212, column: 5, scope: !4457)
!4460 = !DILocation(line: 2213, column: 1, scope: !4445, atomGroup: 4, atomRank: 1)
!4461 = distinct !DISubprogram(name: "AiThink_Think", scope: !2, file: !2, line: 2216, type: !3870, scopeLine: 2216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4462, keyInstructions: true)
!4462 = !{!4463, !4464, !4465, !4466, !4467}
!4463 = !DILocalVariable(name: "ai", arg: 1, scope: !4461, file: !2, line: 2216, type: !473)
!4464 = !DILocalVariable(name: "seq", scope: !4461, file: !2, line: 2217, type: !2062)
!4465 = !DILocalVariable(name: "data", scope: !4461, file: !2, line: 2218, type: !53)
!4466 = !DILocalVariable(name: "next", scope: !4461, file: !2, line: 2219, type: !2169)
!4467 = !DILocalVariable(name: "plan", scope: !4461, file: !2, line: 2220, type: !2060)
!4468 = distinct !DIAssignID()
!4469 = !DILocation(line: 0, scope: !4461)
!4470 = !DILocation(line: 2217, column: 41, scope: !4461, atomGroup: 1, atomRank: 3)
!4471 = !DILocation(line: 2217, column: 36, scope: !4461, atomGroup: 1, atomRank: 2)
!4472 = !DILocation(line: 2218, column: 66, scope: !4461)
!4473 = !DILocation(line: 2218, column: 75, scope: !4461, atomGroup: 2, atomRank: 2)
!4474 = distinct !DIAssignID()
!4475 = !DILocation(line: 0, scope: !4445, inlinedAt: !4476)
!4476 = distinct !DILocation(line: 2222, column: 5, scope: !4461)
!4477 = !DILocation(line: 2208, column: 43, scope: !4445, inlinedAt: !4476, atomGroup: 1, atomRank: 3)
!4478 = !DILocation(line: 2208, column: 38, scope: !4445, inlinedAt: !4476, atomGroup: 1, atomRank: 2)
!4479 = !DILocation(line: 2210, column: 15, scope: !4453, inlinedAt: !4476)
!4480 = !DILocation(line: 2210, column: 24, scope: !4453, inlinedAt: !4476, atomGroup: 2, atomRank: 2)
!4481 = !DILocation(line: 2210, column: 24, scope: !4453, inlinedAt: !4476, atomGroup: 2, atomRank: 1)
!4482 = !DILocation(line: 2211, column: 23, scope: !4457, inlinedAt: !4476, atomGroup: 3, atomRank: 2)
!4483 = !DILocation(line: 2211, column: 23, scope: !4457, inlinedAt: !4476, atomGroup: 3, atomRank: 1)
!4484 = !DILocation(line: 2212, column: 5, scope: !4457, inlinedAt: !4476)
!4485 = !DILocation(line: 2224, column: 10, scope: !4461)
!4486 = !DILocation(line: 2224, column: 18, scope: !4461, atomGroup: 5, atomRank: 1)
!4487 = !DILocation(line: 2225, column: 11, scope: !4461)
!4488 = !DILocation(line: 2225, column: 16, scope: !4461, atomGroup: 6, atomRank: 1)
!4489 = !DILocation(line: 2226, column: 33, scope: !4461)
!4490 = !DILocation(line: 2226, column: 44, scope: !4461)
!4491 = !DILocation(line: 2226, column: 27, scope: !4461)
!4492 = !DILocation(line: 2226, column: 5, scope: !4461)
!4493 = !DILocation(line: 2227, column: 14, scope: !4494)
!4494 = distinct !DILexicalBlock(scope: !4461, file: !2, line: 2227, column: 9)
!4495 = !DILocation(line: 2227, column: 20, scope: !4494, atomGroup: 7, atomRank: 2)
!4496 = !DILocation(line: 2227, column: 20, scope: !4494, atomGroup: 7, atomRank: 1)
!4497 = !DILocation(line: 2230, column: 13, scope: !4498)
!4498 = distinct !DILexicalBlock(scope: !4461, file: !2, line: 2230, column: 9)
!4499 = !DILocation(line: 2230, column: 19, scope: !4498, atomGroup: 9, atomRank: 2)
!4500 = !DILocation(line: 2230, column: 19, scope: !4498, atomGroup: 9, atomRank: 1)
!4501 = !DILocation(line: 2233, column: 18, scope: !4461, atomGroup: 11, atomRank: 1)
!4502 = !DILocation(line: 2234, column: 27, scope: !4461)
!4503 = !DILocation(line: 2234, column: 5, scope: !4461)
!4504 = !DILocation(line: 2235, column: 14, scope: !4505)
!4505 = distinct !DILexicalBlock(scope: !4461, file: !2, line: 2235, column: 9)
!4506 = !DILocation(line: 2235, column: 20, scope: !4505, atomGroup: 12, atomRank: 2)
!4507 = !DILocation(line: 2235, column: 20, scope: !4505, atomGroup: 12, atomRank: 1)
!4508 = !DILocation(line: 2238, column: 18, scope: !4461, atomGroup: 14, atomRank: 1)
!4509 = !DILocation(line: 2239, column: 27, scope: !4461)
!4510 = !DILocation(line: 2239, column: 5, scope: !4461)
!4511 = !DILocation(line: 2240, column: 31, scope: !4461)
!4512 = !DILocation(line: 2240, column: 20, scope: !4461)
!4513 = !DILocation(line: 2240, column: 20, scope: !4461, atomGroup: 15, atomRank: 2)
!4514 = !DILocation(line: 2240, column: 18, scope: !4461, atomGroup: 15, atomRank: 1)
!4515 = !DILocation(line: 2241, column: 27, scope: !4461)
!4516 = !DILocation(line: 2241, column: 5, scope: !4461)
!4517 = !DILocation(line: 2242, column: 1, scope: !4461)
!4518 = !DILocation(line: 2242, column: 1, scope: !4461, atomGroup: 16, atomRank: 1)
!4519 = distinct !DISubprogram(name: "AiThink_BindData", scope: !2, file: !2, line: 2246, type: !4520, scopeLine: 2246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4522, keyInstructions: true)
!4520 = !DISubroutineType(types: !4521)
!4521 = !{null, !10}
!4522 = !{!4523, !4524, !4525, !4526, !4527}
!4523 = !DILocalVariable(name: "owned", arg: 1, scope: !4519, file: !2, line: 2246, type: !10)
!4524 = !DILocalVariable(name: "p", scope: !4519, file: !2, line: 2247, type: !32)
!4525 = !DILocalVariable(name: "data", scope: !4519, file: !2, line: 2248, type: !53)
!4526 = !DILocalVariable(name: "i", scope: !4519, file: !2, line: 2249, type: !10)
!4527 = !DILocalVariable(name: "file", scope: !4528, file: !2, line: 2252, type: !4530)
!4528 = distinct !DILexicalBlock(scope: !4529, file: !2, line: 2251, column: 21)
!4529 = distinct !DILexicalBlock(scope: !4519, file: !2, line: 2251, column: 9)
!4530 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!4531 = !DILocation(line: 0, scope: !4519)
!4532 = !DILocation(line: 2251, column: 15, scope: !4529, atomGroup: 2, atomRank: 2)
!4533 = !DILocation(line: 2251, column: 15, scope: !4529, atomGroup: 2, atomRank: 1)
!4534 = !DILocation(line: 2252, column: 37, scope: !4528)
!4535 = !DILocation(line: 2252, column: 49, scope: !4528)
!4536 = !DILocation(line: 2252, column: 37, scope: !4528, atomGroup: 3, atomRank: 2)
!4537 = !DILocation(line: 0, scope: !4528)
!4538 = !DILocation(line: 2254, column: 44, scope: !4528)
!4539 = !DILocation(line: 2254, column: 58, scope: !4528)
!4540 = !DILocation(line: 2254, column: 40, scope: !4528, atomGroup: 4, atomRank: 2)
!4541 = !DILocation(line: 2256, column: 11, scope: !4542, atomGroup: 5, atomRank: 2)
!4542 = distinct !DILexicalBlock(scope: !4519, file: !2, line: 2256, column: 9)
!4543 = !DILocation(line: 2256, column: 11, scope: !4542, atomGroup: 5, atomRank: 1)
!4544 = !DILocation(line: 2260, column: 33, scope: !4519)
!4545 = !DILocation(line: 2260, column: 42, scope: !4519)
!4546 = !DILocation(line: 2260, column: 48, scope: !4519, atomGroup: 8, atomRank: 1)
!4547 = !DILocation(line: 2261, column: 33, scope: !4519)
!4548 = !DILocation(line: 2261, column: 42, scope: !4519)
!4549 = !DILocation(line: 2261, column: 46, scope: !4519)
!4550 = !DILocation(line: 2261, column: 46, scope: !4519, atomGroup: 9, atomRank: 2)
!4551 = !DILocation(line: 2261, column: 46, scope: !4519, atomGroup: 9, atomRank: 1)
!4552 = !DILocation(line: 2262, column: 36, scope: !4519, atomGroup: 10, atomRank: 2)
!4553 = !DILocation(line: 2263, column: 11, scope: !4519)
!4554 = !DILocation(line: 2263, column: 15, scope: !4519, atomGroup: 11, atomRank: 1)
!4555 = !DILocation(line: 2264, column: 76, scope: !4519, atomGroup: 12, atomRank: 2)
!4556 = !DILocation(line: 2264, column: 42, scope: !4519)
!4557 = !DILocation(line: 2264, column: 47, scope: !4519, atomGroup: 12, atomRank: 1)
!4558 = !DILocation(line: 2265, column: 10, scope: !4519)
!4559 = !DILocation(line: 2265, column: 7, scope: !4519, atomGroup: 13, atomRank: 2)
!4560 = !DILocation(line: 2267, column: 24, scope: !4561, atomGroup: 17, atomRank: 1)
!4561 = distinct !DILexicalBlock(scope: !4562, file: !2, line: 2266, column: 29)
!4562 = distinct !DILexicalBlock(scope: !4519, file: !2, line: 2266, column: 5)
!4563 = !DILocation(line: 2268, column: 85, scope: !4561, atomGroup: 18, atomRank: 2)
!4564 = !DILocation(line: 2268, column: 46, scope: !4561)
!4565 = !DILocation(line: 2268, column: 52, scope: !4561, atomGroup: 18, atomRank: 1)
!4566 = !DILocation(line: 2269, column: 14, scope: !4561)
!4567 = !DILocation(line: 2269, column: 11, scope: !4561, atomGroup: 19, atomRank: 2)
!4568 = !DILocation(line: 2267, column: 9, scope: !4561)
!4569 = !DILocation(line: 2267, column: 24, scope: !4561, atomGroup: 443, atomRank: 1)
!4570 = !DILocation(line: 2268, column: 85, scope: !4561, atomGroup: 444, atomRank: 2)
!4571 = !DILocation(line: 2268, column: 52, scope: !4561, atomGroup: 444, atomRank: 1)
!4572 = !DILocation(line: 2269, column: 11, scope: !4561, atomGroup: 445, atomRank: 2)
!4573 = !DILocation(line: 2267, column: 24, scope: !4561, atomGroup: 448, atomRank: 1)
!4574 = !DILocation(line: 2268, column: 85, scope: !4561, atomGroup: 449, atomRank: 2)
!4575 = !DILocation(line: 2268, column: 52, scope: !4561, atomGroup: 449, atomRank: 1)
!4576 = !DILocation(line: 2269, column: 11, scope: !4561, atomGroup: 450, atomRank: 2)
!4577 = !DILocation(line: 2267, column: 24, scope: !4561, atomGroup: 453, atomRank: 1)
!4578 = !DILocation(line: 2268, column: 85, scope: !4561, atomGroup: 454, atomRank: 2)
!4579 = !DILocation(line: 2268, column: 52, scope: !4561, atomGroup: 454, atomRank: 1)
!4580 = !DILocation(line: 2269, column: 11, scope: !4561, atomGroup: 455, atomRank: 2)
!4581 = !DILocation(line: 2267, column: 24, scope: !4561, atomGroup: 458, atomRank: 1)
!4582 = !DILocation(line: 2268, column: 85, scope: !4561, atomGroup: 459, atomRank: 2)
!4583 = !DILocation(line: 2268, column: 52, scope: !4561, atomGroup: 459, atomRank: 1)
!4584 = !DILocation(line: 2269, column: 11, scope: !4561, atomGroup: 460, atomRank: 2)
!4585 = !DILocation(line: 2267, column: 24, scope: !4561, atomGroup: 463, atomRank: 1)
!4586 = !DILocation(line: 2268, column: 85, scope: !4561, atomGroup: 464, atomRank: 2)
!4587 = !DILocation(line: 2268, column: 52, scope: !4561, atomGroup: 464, atomRank: 1)
!4588 = !DILocation(line: 2269, column: 11, scope: !4561, atomGroup: 465, atomRank: 2)
!4589 = !DILocation(line: 2267, column: 24, scope: !4561, atomGroup: 468, atomRank: 1)
!4590 = !DILocation(line: 2268, column: 85, scope: !4561, atomGroup: 469, atomRank: 2)
!4591 = !DILocation(line: 2268, column: 52, scope: !4561, atomGroup: 469, atomRank: 1)
!4592 = !DILocation(line: 2269, column: 11, scope: !4561, atomGroup: 470, atomRank: 2)
!4593 = !DILocation(line: 2267, column: 24, scope: !4561, atomGroup: 473, atomRank: 1)
!4594 = !DILocation(line: 2268, column: 85, scope: !4561, atomGroup: 474, atomRank: 2)
!4595 = !DILocation(line: 2268, column: 52, scope: !4561, atomGroup: 474, atomRank: 1)
!4596 = !DILocation(line: 2269, column: 11, scope: !4561, atomGroup: 475, atomRank: 2)
!4597 = !DILocation(line: 2271, column: 5, scope: !4519, atomGroup: 442, atomRank: 1)
!4598 = !DILocation(line: 2272, column: 9, scope: !4599)
!4599 = distinct !DILexicalBlock(scope: !4600, file: !2, line: 2271, column: 30)
!4600 = distinct !DILexicalBlock(scope: !4519, file: !2, line: 2271, column: 5)
!4601 = !DILocation(line: 2273, column: 13, scope: !4602)
!4602 = distinct !DILexicalBlock(scope: !4599, file: !2, line: 2273, column: 13)
!4603 = !DILocation(line: 2273, column: 31, scope: !4602, atomGroup: 26, atomRank: 2)
!4604 = !DILocation(line: 2273, column: 31, scope: !4602, atomGroup: 26, atomRank: 1)
!4605 = !DILocation(line: 0, scope: !4602)
!4606 = !DILocation(line: 2276, column: 11, scope: !4599, atomGroup: 28, atomRank: 2)
!4607 = !DILocation(line: 2271, column: 26, scope: !4600, atomGroup: 29, atomRank: 2)
!4608 = !DILocation(line: 2273, column: 31, scope: !4602, atomGroup: 557, atomRank: 2)
!4609 = !DILocation(line: 2273, column: 31, scope: !4602, atomGroup: 557, atomRank: 1)
!4610 = !DILocation(line: 2276, column: 11, scope: !4599, atomGroup: 558, atomRank: 2)
!4611 = !DILocation(line: 2271, column: 26, scope: !4600, atomGroup: 559, atomRank: 2)
!4612 = !DILocation(line: 2273, column: 31, scope: !4602, atomGroup: 562, atomRank: 2)
!4613 = !DILocation(line: 2273, column: 31, scope: !4602, atomGroup: 562, atomRank: 1)
!4614 = !DILocation(line: 2276, column: 11, scope: !4599, atomGroup: 563, atomRank: 2)
!4615 = !DILocation(line: 2271, column: 26, scope: !4600, atomGroup: 564, atomRank: 2)
!4616 = !DILocation(line: 2273, column: 31, scope: !4602, atomGroup: 567, atomRank: 2)
!4617 = !DILocation(line: 2273, column: 31, scope: !4602, atomGroup: 567, atomRank: 1)
!4618 = !DILocation(line: 2276, column: 11, scope: !4599, atomGroup: 568, atomRank: 2)
!4619 = !DILocation(line: 2271, column: 26, scope: !4600, atomGroup: 569, atomRank: 2)
!4620 = !DILocation(line: 2271, column: 19, scope: !4600, atomGroup: 570, atomRank: 1)
!4621 = !DILocation(line: 2271, column: 5, scope: !4519, atomGroup: 571, atomRank: 1)
!4622 = distinct !{!4622, !4623, !4624}
!4623 = !DILocation(line: 2271, column: 5, scope: !4519)
!4624 = !DILocation(line: 2277, column: 5, scope: !4519)
!4625 = !DILocation(line: 2278, column: 33, scope: !4519)
!4626 = !DILocation(line: 2278, column: 47, scope: !4519, atomGroup: 31, atomRank: 1)
!4627 = !DILocation(line: 2279, column: 15, scope: !4628, atomGroup: 32, atomRank: 1)
!4628 = distinct !DILexicalBlock(scope: !4519, file: !2, line: 2279, column: 9)
!4629 = !DILocation(line: 2282, column: 1, scope: !4519, atomGroup: 34, atomRank: 1)
!4630 = distinct !DISubprogram(name: "AiThink_ReadKit", scope: !2, file: !2, line: 2286, type: !3870, scopeLine: 2286, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4631, keyInstructions: true)
!4631 = !{!4632, !4633, !4634, !4635}
!4632 = !DILocalVariable(name: "ai", arg: 1, scope: !4630, file: !2, line: 2286, type: !473)
!4633 = !DILocalVariable(name: "moves", scope: !4630, file: !2, line: 2287, type: !411)
!4634 = !DILocalVariable(name: "skills", scope: !4630, file: !2, line: 2288, type: !386)
!4635 = !DILocalVariable(name: "i", scope: !4630, file: !2, line: 2289, type: !10)
!4636 = !DILocation(line: 0, scope: !4630)
!4637 = !DILocation(line: 2287, column: 104, scope: !4630)
!4638 = !DILocation(line: 2287, column: 76, scope: !4630, atomGroup: 1, atomRank: 3)
!4639 = !DILocation(line: 2287, column: 44, scope: !4630, atomGroup: 1, atomRank: 2)
!4640 = !DILocation(line: 2288, column: 108, scope: !4630)
!4641 = !DILocation(line: 2288, column: 79, scope: !4630, atomGroup: 2, atomRank: 3)
!4642 = !DILocation(line: 2291, column: 9, scope: !4630)
!4643 = !DILocation(line: 2291, column: 13, scope: !4630, atomGroup: 3, atomRank: 1)
!4644 = !DILocation(line: 2293, column: 13, scope: !4645)
!4645 = distinct !DILexicalBlock(scope: !4646, file: !2, line: 2293, column: 13)
!4646 = distinct !DILexicalBlock(scope: !4647, file: !2, line: 2292, column: 29)
!4647 = distinct !DILexicalBlock(scope: !4630, file: !2, line: 2292, column: 5)
!4648 = !DILocation(line: 2293, column: 28, scope: !4645, atomGroup: 7, atomRank: 2)
!4649 = !DILocation(line: 2293, column: 28, scope: !4645, atomGroup: 7, atomRank: 1)
!4650 = !DILocation(line: 2294, column: 21, scope: !4651, atomGroup: 8, atomRank: 1)
!4651 = distinct !DILexicalBlock(scope: !4645, file: !2, line: 2293, column: 34)
!4652 = !DILocation(line: 2296, column: 13, scope: !4653)
!4653 = distinct !DILexicalBlock(scope: !4646, file: !2, line: 2296, column: 13)
!4654 = !DILocation(line: 2295, column: 9, scope: !4651)
!4655 = !DILocation(line: 2296, column: 28, scope: !4653, atomGroup: 9, atomRank: 2)
!4656 = !DILocation(line: 2296, column: 28, scope: !4653, atomGroup: 9, atomRank: 1)
!4657 = !DILocation(line: 2297, column: 21, scope: !4658, atomGroup: 10, atomRank: 2)
!4658 = distinct !DILexicalBlock(scope: !4653, file: !2, line: 2296, column: 34)
!4659 = !DILocation(line: 2297, column: 21, scope: !4658, atomGroup: 10, atomRank: 1)
!4660 = !DILocation(line: 2298, column: 9, scope: !4658)
!4661 = !DILocation(line: 2293, column: 28, scope: !4645, atomGroup: 480, atomRank: 2)
!4662 = !DILocation(line: 2293, column: 28, scope: !4645, atomGroup: 480, atomRank: 1)
!4663 = !DILocation(line: 2294, column: 21, scope: !4651, atomGroup: 481, atomRank: 2)
!4664 = !DILocation(line: 2294, column: 21, scope: !4651, atomGroup: 481, atomRank: 1)
!4665 = !DILocation(line: 2296, column: 28, scope: !4653, atomGroup: 482, atomRank: 2)
!4666 = !DILocation(line: 2296, column: 28, scope: !4653, atomGroup: 482, atomRank: 1)
!4667 = !DILocation(line: 2300, column: 23, scope: !4668, atomGroup: 13, atomRank: 2)
!4668 = distinct !DILexicalBlock(scope: !4630, file: !2, line: 2300, column: 9)
!4669 = !DILocation(line: 2303, column: 38, scope: !4670)
!4670 = distinct !DILexicalBlock(scope: !4630, file: !2, line: 2303, column: 9)
!4671 = !DILocation(line: 2300, column: 23, scope: !4668, atomGroup: 13, atomRank: 1)
!4672 = !DILocation(line: 2303, column: 9, scope: !4670)
!4673 = !DILocation(line: 2303, column: 45, scope: !4670, atomGroup: 15, atomRank: 2)
!4674 = !DILocation(line: 2303, column: 45, scope: !4670, atomGroup: 15, atomRank: 1)
!4675 = !DILocation(line: 2304, column: 17, scope: !4676)
!4676 = distinct !DILexicalBlock(scope: !4670, file: !2, line: 2303, column: 51)
!4677 = !DILocation(line: 2304, column: 17, scope: !4676, atomGroup: 16, atomRank: 2)
!4678 = !DILocation(line: 2304, column: 17, scope: !4676, atomGroup: 16, atomRank: 1)
!4679 = !DILocation(line: 2305, column: 5, scope: !4676)
!4680 = !DILocation(line: 2288, column: 46, scope: !4630, atomGroup: 2, atomRank: 2)
!4681 = !DILocation(line: 2306, column: 28, scope: !4630)
!4682 = !DILocation(line: 2306, column: 20, scope: !4630)
!4683 = !DILocation(line: 2306, column: 38, scope: !4630)
!4684 = !DILocation(line: 2306, column: 91, scope: !4630, atomGroup: 17, atomRank: 2)
!4685 = !DILocation(line: 2306, column: 9, scope: !4630)
!4686 = !DILocation(line: 2306, column: 17, scope: !4630, atomGroup: 17, atomRank: 1)
!4687 = !DILocation(line: 2307, column: 20, scope: !4630)
!4688 = !DILocation(line: 2307, column: 38, scope: !4630)
!4689 = !DILocation(line: 2307, column: 20, scope: !4630, atomGroup: 20, atomRank: 1)
!4690 = !DILocation(line: 2307, column: 91, scope: !4630, atomGroup: 19, atomRank: 2)
!4691 = !DILocation(line: 2307, column: 9, scope: !4630)
!4692 = !DILocation(line: 2307, column: 17, scope: !4630, atomGroup: 19, atomRank: 1)
!4693 = !DILocation(line: 2308, column: 1, scope: !4630, atomGroup: 21, atomRank: 1)
!4694 = !DISubprogram(name: "BtlCharApi_HasParamBit80", scope: !2, file: !2, line: 754, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4695 = distinct !DISubprogram(name: "AiThink_ResetSide", scope: !2, file: !2, line: 2313, type: !4696, scopeLine: 2313, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !4698, keyInstructions: true)
!4696 = !DISubroutineType(types: !4697)
!4697 = !{null, !10, !10}
!4698 = !{!4699, !4700, !4701, !4705, !4707, !4709, !4710, !4711, !4715, !4725, !4727, !4728, !4730, !4731}
!4699 = !DILocalVariable(name: "side", arg: 1, scope: !4695, file: !2, line: 2313, type: !10)
!4700 = !DILocalVariable(name: "owned", arg: 2, scope: !4695, file: !2, line: 2313, type: !10)
!4701 = !DILocalVariable(name: "name", scope: !4695, file: !2, line: 2314, type: !4702)
!4702 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2048, elements: !4703)
!4703 = !{!4704}
!4704 = !DISubrange(count: 256)
!4705 = !DILocalVariable(name: "ai", scope: !4695, file: !2, line: 2315, type: !4706)
!4706 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !125, size: 32)
!4707 = !DILocalVariable(name: "range", scope: !4695, file: !2, line: 2316, type: !4708)
!4708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 32)
!4709 = !DILocalVariable(name: "param", scope: !4695, file: !2, line: 2317, type: !68)
!4710 = !DILocalVariable(name: "d", scope: !4695, file: !2, line: 2318, type: !13)
!4711 = !DILocalVariable(name: "c", scope: !4712, file: !2, line: 2332, type: !68)
!4712 = distinct !DILexicalBlock(scope: !4713, file: !2, line: 2331, column: 9)
!4713 = distinct !DILexicalBlock(scope: !4714, file: !2, line: 2327, column: 21)
!4714 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2327, column: 9)
!4715 = !DILocalVariable(name: "obj", scope: !4712, file: !2, line: 2332, type: !4716)
!4716 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4717, size: 32)
!4717 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiThObj", file: !49, line: 242, baseType: !4718)
!4718 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiThObj", file: !49, line: 239, size: 18880, elements: !4719)
!4719 = !{!4720, !4724}
!4720 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !4718, file: !49, line: 240, baseType: !4721, size: 18848)
!4721 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 18848, elements: !4722)
!4722 = !{!4723}
!4723 = !DISubrange(count: 2356)
!4724 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !4718, file: !49, line: 241, baseType: !68, size: 32, offset: 18848)
!4725 = !DILocalVariable(name: "__r2l3", scope: !4726, file: !2, line: 2346, type: !10)
!4726 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2346, column: 6)
!4727 = !DILocalVariable(name: "__r2l4", scope: !4726, file: !2, line: 2346, type: !10)
!4728 = !DILocalVariable(name: "__r2l5", scope: !4729, file: !2, line: 2347, type: !10)
!4729 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2347, column: 6)
!4730 = !DILocalVariable(name: "__r2l6", scope: !4729, file: !2, line: 2347, type: !10)
!4731 = !DILocalVariable(name: "level", scope: !4732, file: !2, line: 2355, type: !10)
!4732 = distinct !DILexicalBlock(scope: !4733, file: !2, line: 2349, column: 20)
!4733 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2349, column: 9)
!4734 = distinct !DIAssignID()
!4735 = !DILocation(line: 0, scope: !4695)
!4736 = !DILocation(line: 2314, column: 5, scope: !4695)
!4737 = !DILocation(line: 2315, column: 65, scope: !4695)
!4738 = !DILocation(line: 2315, column: 74, scope: !4695)
!4739 = !DILocation(line: 2315, column: 37, scope: !4695, atomGroup: 1, atomRank: 2)
!4740 = !DILocation(line: 2316, column: 45, scope: !4695, atomGroup: 2, atomRank: 2)
!4741 = !DILocation(line: 2320, column: 13, scope: !4742)
!4742 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2320, column: 9)
!4743 = !DILocation(line: 2320, column: 17, scope: !4742)
!4744 = !DILocation(line: 2320, column: 17, scope: !4742, atomGroup: 4, atomRank: 2)
!4745 = !DILocation(line: 2320, column: 17, scope: !4742, atomGroup: 4, atomRank: 1)
!4746 = !DILocation(line: 2321, column: 17, scope: !4747)
!4747 = distinct !DILexicalBlock(scope: !4748, file: !2, line: 2321, column: 13)
!4748 = distinct !DILexicalBlock(scope: !4742, file: !2, line: 2320, column: 22)
!4749 = !DILocation(line: 2321, column: 23, scope: !4747, atomGroup: 5, atomRank: 2)
!4750 = !DILocation(line: 2321, column: 23, scope: !4747, atomGroup: 5, atomRank: 1)
!4751 = !DILocation(line: 2322, column: 23, scope: !4752)
!4752 = distinct !DILexicalBlock(scope: !4747, file: !2, line: 2321, column: 29)
!4753 = !DILocation(line: 2322, column: 13, scope: !4752)
!4754 = !DILocation(line: 2323, column: 23, scope: !4752, atomGroup: 6, atomRank: 1)
!4755 = !DILocation(line: 2324, column: 9, scope: !4752)
!4756 = !DILocation(line: 2326, column: 12, scope: !4695)
!4757 = !DILocation(line: 2326, column: 5, scope: !4695)
!4758 = !DILocation(line: 2327, column: 15, scope: !4714, atomGroup: 7, atomRank: 2)
!4759 = !DILocation(line: 2327, column: 15, scope: !4714, atomGroup: 7, atomRank: 1)
!4760 = !DILocation(line: 2332, column: 33, scope: !4712, atomGroup: 8, atomRank: 3)
!4761 = !DILocation(line: 2332, column: 33, scope: !4712, atomGroup: 8, atomRank: 2)
!4762 = !DILocation(line: 0, scope: !4712)
!4763 = !DILocation(line: 2332, column: 79, scope: !4712, atomGroup: 10, atomRank: 2)
!4764 = !DILocation(line: 2332, column: 79, scope: !4712, atomGroup: 10, atomRank: 1)
!4765 = !DILocation(line: 2332, column: 81, scope: !4712)
!4766 = !DILocation(line: 2332, column: 79, scope: !4712)
!4767 = !DILocation(line: 2332, column: 79, scope: !4712, atomGroup: 9, atomRank: 3)
!4768 = !DILocation(line: 2332, column: 79, scope: !4712, atomGroup: 9, atomRank: 2)
!4769 = !DILocation(line: 2333, column: 16, scope: !4712, atomGroup: 12, atomRank: 2)
!4770 = !DILocation(line: 2333, column: 16, scope: !4712, atomGroup: 12, atomRank: 1)
!4771 = !DILocation(line: 2337, column: 9, scope: !4713)
!4772 = !DILocation(line: 2339, column: 15, scope: !4773, atomGroup: 489, atomRank: 1)
!4773 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2339, column: 9)
!4774 = !DILocation(line: 2333, column: 25, scope: !4712)
!4775 = !DILocation(line: 2339, column: 15, scope: !4773, atomGroup: 13, atomRank: 2)
!4776 = !DILocation(line: 2339, column: 15, scope: !4773, atomGroup: 13, atomRank: 1)
!4777 = !DILocation(line: 2340, column: 13, scope: !4778)
!4778 = distinct !DILexicalBlock(scope: !4773, file: !2, line: 2339, column: 21)
!4779 = !DILocation(line: 2340, column: 19, scope: !4778, atomGroup: 14, atomRank: 1)
!4780 = !DILocation(line: 2341, column: 9, scope: !4778, atomGroup: 15, atomRank: 1)
!4781 = !DILocation(line: 2343, column: 9, scope: !4695)
!4782 = !DILocation(line: 2343, column: 15, scope: !4695, atomGroup: 16, atomRank: 1)
!4783 = !DILocation(line: 2344, column: 15, scope: !4695, atomGroup: 17, atomRank: 1)
!4784 = !DILocation(line: 2345, column: 13, scope: !4695)
!4785 = !DILocation(line: 2345, column: 13, scope: !4695, atomGroup: 18, atomRank: 2)
!4786 = !DILocation(line: 2345, column: 13, scope: !4695, atomGroup: 18, atomRank: 1)
!4787 = !DILocation(line: 2346, column: 30, scope: !4726, atomGroup: 19, atomRank: 2)
!4788 = !DILocation(line: 0, scope: !4726)
!4789 = !DILocation(line: 2346, column: 87, scope: !4726, atomGroup: 20, atomRank: 2)
!4790 = !DILocation(line: 2346, column: 95, scope: !4726)
!4791 = !DILocation(line: 2347, column: 55, scope: !4729)
!4792 = !DILocation(line: 2347, column: 30, scope: !4729, atomGroup: 21, atomRank: 2)
!4793 = !DILocation(line: 0, scope: !4729)
!4794 = !DILocation(line: 2347, column: 90, scope: !4729, atomGroup: 22, atomRank: 2)
!4795 = !DILocation(line: 2347, column: 98, scope: !4729)
!4796 = !DILocation(line: 2349, column: 14, scope: !4733, atomGroup: 23, atomRank: 2)
!4797 = !DILocation(line: 2349, column: 14, scope: !4733, atomGroup: 23, atomRank: 1)
!4798 = !DILocation(line: 2355, column: 42, scope: !4732)
!4799 = !DILocation(line: 2355, column: 21, scope: !4732, atomGroup: 24, atomRank: 2)
!4800 = !DILocation(line: 0, scope: !4732)
!4801 = !DILocation(line: 2356, column: 19, scope: !4802, atomGroup: 25, atomRank: 2)
!4802 = distinct !DILexicalBlock(scope: !4732, file: !2, line: 2356, column: 13)
!4803 = !DILocation(line: 2356, column: 19, scope: !4802, atomGroup: 25, atomRank: 1)
!4804 = !DILocation(line: 2358, column: 21, scope: !4805)
!4805 = distinct !DILexicalBlock(scope: !4802, file: !2, line: 2356, column: 24)
!4806 = !DILocation(line: 2358, column: 47, scope: !4805, atomGroup: 27, atomRank: 2)
!4807 = !DILocation(line: 2358, column: 21, scope: !4805, atomGroup: 27, atomRank: 1)
!4808 = !DILocation(line: 2358, column: 54, scope: !4805)
!4809 = !DILocation(line: 2360, column: 31, scope: !4732)
!4810 = !DILocation(line: 2360, column: 9, scope: !4732)
!4811 = !DILocation(line: 2361, column: 5, scope: !4732)
!4812 = !DILocation(line: 2363, column: 25, scope: !4695)
!4813 = !DILocation(line: 2363, column: 20, scope: !4695)
!4814 = !DILocation(line: 2363, column: 5, scope: !4695)
!4815 = !DILocation(line: 2364, column: 79, scope: !4695)
!4816 = !DILocation(line: 2364, column: 54, scope: !4695)
!4817 = !DILocation(line: 2364, column: 126, scope: !4695)
!4818 = !DILocation(line: 2364, column: 110, scope: !4695)
!4819 = !DILocation(line: 2364, column: 88, scope: !4695)
!4820 = !DILocation(line: 2364, column: 86, scope: !4695, atomGroup: 28, atomRank: 2)
!4821 = !DILocation(line: 2364, column: 33, scope: !4695)
!4822 = !DILocation(line: 2364, column: 42, scope: !4695)
!4823 = !DILocation(line: 2364, column: 52, scope: !4695, atomGroup: 28, atomRank: 1)
!4824 = !DILocation(line: 2365, column: 50, scope: !4695)
!4825 = !DILocation(line: 2365, column: 59, scope: !4695)
!4826 = !DILocation(line: 2365, column: 59, scope: !4695, atomGroup: 29, atomRank: 2)
!4827 = !DILocation(line: 2365, column: 20, scope: !4695, atomGroup: 29, atomRank: 1)
!4828 = !DILocation(line: 2366, column: 9, scope: !4695)
!4829 = !DILocation(line: 2366, column: 42, scope: !4695)
!4830 = !DILocation(line: 2366, column: 40, scope: !4695, atomGroup: 30, atomRank: 2)
!4831 = !DILocation(line: 2367, column: 5, scope: !4695)
!4832 = !DILocation(line: 2367, column: 20, scope: !4695, atomGroup: 31, atomRank: 1)
!4833 = !DILocation(line: 2368, column: 24, scope: !4695, atomGroup: 32, atomRank: 2)
!4834 = !DILocation(line: 2368, column: 5, scope: !4695)
!4835 = !DILocation(line: 2368, column: 20, scope: !4695, atomGroup: 32, atomRank: 1)
!4836 = !DILocation(line: 2369, column: 41, scope: !4695, atomGroup: 33, atomRank: 2)
!4837 = !DILocation(line: 2369, column: 22, scope: !4695)
!4838 = !DILocation(line: 2369, column: 37, scope: !4695, atomGroup: 34, atomRank: 1)
!4839 = !DILocation(line: 2369, column: 5, scope: !4695)
!4840 = !DILocation(line: 2369, column: 20, scope: !4695, atomGroup: 33, atomRank: 1)
!4841 = !DILocation(line: 2370, column: 5, scope: !4695)
!4842 = !DILocation(line: 2371, column: 15, scope: !4843, atomGroup: 35, atomRank: 1)
!4843 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2371, column: 9)
!4844 = !DILocation(line: 2374, column: 1, scope: !4695)
!4845 = !DILocation(line: 2374, column: 1, scope: !4695, atomGroup: 37, atomRank: 1)
!4846 = !DISubprogram(name: "Heap_Free", scope: !4847, file: !4847, line: 24, type: !4848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4847 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!4848 = !DISubroutineType(types: !4849)
!4849 = !{null, !4850}
!4850 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!4851 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 736, type: !4852, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4852 = !DISubroutineType(types: !4853)
!4853 = !{!4850, !4850, !10, !21}
!4854 = !DISubprogram(name: "BtlChar_Get", scope: !2, file: !2, line: 2331, type: !4855, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4855 = !DISubroutineType(types: !4856)
!4856 = !{!4850, !10}
!4857 = !DISubprogram(name: "BtlChar_GetObj", scope: !2, file: !2, line: 2331, type: !4858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4858 = !DISubroutineType(types: !4859)
!4859 = !{!4860, !4850}
!4860 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4717, size: 64)
!4861 = !DISubprogram(name: "strcpy", scope: !2, file: !2, line: 737, type: !4862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4862 = !DISubroutineType(types: !4863)
!4863 = !{!4864, !4864, !4865}
!4864 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!4865 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4866, size: 64)
!4866 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!4867 = !DISubprogram(name: "BtlCharApi_GetCpuLevel", scope: !2, file: !2, line: 755, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4868 = !DISubprogram(name: "BtlAiMgr_SetLevel", scope: !2, file: !2, line: 745, type: !4696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4869 = !DISubprogram(name: "BtlCharApi_GetAiType", scope: !2, file: !2, line: 756, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4870 = !DISubprogram(name: "BtlAiMgr_SetType", scope: !2, file: !2, line: 744, type: !4696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4871 = !DISubprogram(name: "Port_FightLevel", scope: !2, file: !2, line: 2354, type: !4872, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4872 = !DISubroutineType(types: !4873)
!4873 = !{!12, !12}
!4874 = !DISubprogram(name: "BtlAiSeq_Reset", scope: !2, file: !2, line: 746, type: !4875, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4875 = !DISubroutineType(types: !4876)
!4876 = !{null, !4877}
!4877 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 64)
!4878 = !DISubprogram(name: "BtlCharApi_GetCloseRange", scope: !2, file: !2, line: 751, type: !3143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

; ModuleID = '/src/src/battle/btl_capi_b.c'
source_filename = "/src/src/battle/btl_capi_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.BtlCapiBBlastRec = type { i32, [8 x i8], i32, [16 x i8], [2 x i64], %struct.Vec4, [20 x i8], i32, [12 x i8], i32, i32, [276 x i8], i32, [12 x i8] }
%struct.BtlCapiBPrompt = type { [2 x i8], i8, [17 x i8] }

@gBtlChars = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [24 x i8] c"story transform no slot\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [25 x i8] c"story transform rejected\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [23 x i8] c"story direct technique\00", align 1, !dbg !12
@Port_StoryResumeCombatActor.wait = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !17
@Port_StoryResumeCombatActor.last = internal unnamed_addr global [16 x %struct.Vec4] zeroinitializer, align 16, !dbg !46
@.str.3 = private unnamed_addr constant [34 x i8] c"story stationary CPU plan resumed\00", align 1, !dbg !51
@.str.4 = private unnamed_addr constant [16 x i8] c"story actor pos\00", align 1, !dbg !56
@.str.5 = private unnamed_addr constant [18 x i8] c"story actor state\00", align 1, !dbg !59
@.str.6 = private unnamed_addr constant [16 x i8] c"story beam pair\00", align 1, !dbg !64
@.str.7 = private unnamed_addr constant [19 x i8] c"story hero control\00", align 1, !dbg !66
@.str.8 = private unnamed_addr constant [15 x i8] c"story hero pad\00", align 1, !dbg !71
@Port_StoryClipReady.on = internal unnamed_addr global i32 -1, align 4, !dbg !76
@.str.9 = private unnamed_addr constant [18 x i8] c"BT3_STORY_LIBRARY\00", align 1, !dbg !84
@Port_StoryFaceFrame.owned = internal unnamed_addr global i32 0, align 4, !dbg !86
@Port_StoryFaceFrame.eyeOwned = internal unnamed_addr global i32 0, align 4, !dbg !218
@st_cpu_idle_report.ticks = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !220
@st_cpu_idle_report.reports = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !261
@.str.10 = private unnamed_addr constant [121 x i8] c"bt3: story CPU neutral actor%d target%d action%d request%d inject%d frozen%d pair%d assist%d flags11E%d/11F%d/B1%d/FA%d\0A\00", align 1, !dbg !263
@switch.table.BtlCharApi_GetPromptButtons = private unnamed_addr constant [4 x i32] [i32 24, i32 40, i32 72, i32 136], align 4
@switch.table.BtlCharApi_GetButtonIcon = private unnamed_addr constant [4 x i32] [i32 0, i32 2, i32 3, i32 1], align 4
@switch.table.Port_StoryFaceFrame = private unnamed_addr constant [3 x i32] [i32 3, i32 10, i32 9], align 4
@switch.table.Port_StoryDiscPalette = private unnamed_addr constant [5 x i32] [i32 1, i32 0, i32 2, i32 0, i32 3], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsUnkCACPaired(i32 noundef %0) local_unnamed_addr #0 !dbg !283 {
    #dbg_value(i32 %0, !287, !DIExpression(), !402)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !403
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !404
    #dbg_value(ptr addrspace(271) %3, !288, !DIExpression(), !402)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !405
  br i1 %4, label %17, label %5, !dbg !407

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #9, !dbg !408
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !410
    #dbg_value(ptr addrspace(271) %7, !289, !DIExpression(), !402)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !411
  br i1 %8, label %17, label %9, !dbg !413

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3245, !dbg !414
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !414
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3244, !dbg !416
  %13 = load i8, ptr addrspace(271) %12, align 4, !dbg !416
  %14 = xor i8 %13, %11, !dbg !417
  %15 = icmp eq i8 %14, -1, !dbg !417
  %16 = zext i1 %15 to i32, !dbg !418
  br label %17, !dbg !419

17:                                               ; preds = %1, %5, %9
  %18 = phi i32 [ %16, %9 ], [ 0, %5 ], [ 0, %1 ], !dbg !402
  ret i32 %18, !dbg !420
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !421 dso_local ptr @BtlChar_FindByObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !424 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetAction(i32 noundef %0) local_unnamed_addr #0 !dbg !428 {
    #dbg_value(i32 %0, !430, !DIExpression(), !432)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !433
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !434
    #dbg_value(ptr addrspace(271) %3, !431, !DIExpression(), !432)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !435
  br i1 %4, label %7, label %5, !dbg !437

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #9, !dbg !438
  br label %7, !dbg !440

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !432
  ret i32 %8, !dbg !441
}

; Function Attrs: noimplicitfloat
declare !dbg !442 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetBlastShots(i32 noundef %0) local_unnamed_addr #0 !dbg !445 {
    #dbg_value(i32 %0, !447, !DIExpression(), !449)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !450
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !451
    #dbg_value(ptr addrspace(271) %3, !448, !DIExpression(), !449)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !452
  br i1 %4, label %8, label %5, !dbg !454

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3552, !dbg !455
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !457
  br label %8, !dbg !458

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !449
  ret i32 %9, !dbg !459
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetBlastRoom(i32 noundef %0) local_unnamed_addr #0 !dbg !460 {
  %2 = alloca i32, align 4, !DIAssignID !467
    #dbg_assign(i1 poison, !464, !DIExpression(), !467, ptr %2, !DIExpression(), !468)
    #dbg_value(i32 %0, !462, !DIExpression(), !468)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !469
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !470
    #dbg_value(ptr addrspace(271) %4, !463, !DIExpression(), !468)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !471
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !472
  br i1 %5, label %16, label %6, !dbg !474

6:                                                ; preds = %1
  %7 = tail call i32 @BtlParam_GetCount80(ptr noundef %3) #9, !dbg !475
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3552, !dbg !477
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !477
  %10 = sub nsw i32 %7, %9, !dbg !478
    #dbg_value(i32 %10, !465, !DIExpression(), !468)
  %11 = call i32 @BtlMove_CanFireBlast(ptr noundef %3, i32 noundef 0, ptr noundef nonnull %2) #9, !dbg !479
  %12 = call i32 @BtlParam_GetCount80(ptr noundef %3) #9, !dbg !480
  %13 = load i32, ptr %2, align 4, !dbg !481
  %14 = sub nsw i32 %12, %13, !dbg !482
    #dbg_value(i32 %14, !466, !DIExpression(), !468)
  %15 = call i32 @llvm.smin.i32(i32 %10, i32 %14), !dbg !483
    #dbg_value(i32 %15, !466, !DIExpression(), !468)
  br label %16, !dbg !485

16:                                               ; preds = %1, %6
  %17 = phi i32 [ %15, %6 ], [ 0, %1 ], !dbg !468
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !486
  ret i32 %17, !dbg !487
}

; Function Attrs: noimplicitfloat
declare !dbg !488 dso_local i32 @BtlParam_GetCount80(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !489 dso_local i32 @BtlMove_CanFireBlast(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_HasBlastLimit(i32 noundef %0) local_unnamed_addr #0 !dbg !493 {
    #dbg_value(i32 %0, !495, !DIExpression(), !497)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !498
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !499
    #dbg_value(ptr addrspace(271) %3, !496, !DIExpression(), !497)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !500
  br i1 %4, label %9, label %5, !dbg !502

5:                                                ; preds = %1
  %6 = tail call i32 @BtlParam_GetCount80(ptr noundef %2) #9, !dbg !503
  %7 = icmp sgt i32 %6, 0, !dbg !505
  %8 = zext i1 %7 to i32, !dbg !506
  br label %9, !dbg !507

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !497
  ret i32 %10, !dbg !508
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetBlastRoomB(i32 noundef %0) local_unnamed_addr #0 !dbg !509 {
  %2 = alloca i32, align 4, !DIAssignID !516
    #dbg_assign(i1 poison, !513, !DIExpression(), !516, ptr %2, !DIExpression(), !517)
    #dbg_value(i32 %0, !511, !DIExpression(), !517)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !518
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !519
    #dbg_value(ptr addrspace(271) %4, !512, !DIExpression(), !517)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !520
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !521
  br i1 %5, label %16, label %6, !dbg !523

6:                                                ; preds = %1
  %7 = tail call i32 @BtlParam_GetCount80(ptr noundef %3) #9, !dbg !524
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3552, !dbg !526
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !526
  %10 = sub nsw i32 %7, %9, !dbg !527
    #dbg_value(i32 %10, !514, !DIExpression(), !517)
  %11 = call i32 @BtlMove_CanFireBlast(ptr noundef %3, i32 noundef 1, ptr noundef nonnull %2) #9, !dbg !528
  %12 = call i32 @BtlParam_GetUnk82(ptr noundef %3) #9, !dbg !529
  %13 = load i32, ptr %2, align 4, !dbg !530
  %14 = sub nsw i32 %12, %13, !dbg !531
    #dbg_value(i32 %14, !515, !DIExpression(), !517)
  %15 = call i32 @llvm.smin.i32(i32 %10, i32 %14), !dbg !532
    #dbg_value(i32 %15, !515, !DIExpression(), !517)
  br label %16, !dbg !534

16:                                               ; preds = %1, %6
  %17 = phi i32 [ %15, %6 ], [ 0, %1 ], !dbg !517
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !535
  ret i32 %17, !dbg !536
}

; Function Attrs: noimplicitfloat
declare !dbg !537 dso_local i32 @BtlParam_GetUnk82(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestFlag66(i32 noundef %0) local_unnamed_addr #0 !dbg !538 {
    #dbg_value(i32 %0, !540, !DIExpression(), !542)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !543
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !544
    #dbg_value(ptr addrspace(271) %3, !541, !DIExpression(), !542)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !545
  br i1 %4, label %7, label %5, !dbg !547

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 102) #9, !dbg !548
  br label %7, !dbg !550

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !542
  ret i32 %8, !dbg !551
}

; Function Attrs: noimplicitfloat
declare !dbg !552 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_SkipBlastRec(i32 noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #3 !dbg !555 {
    #dbg_value(i32 %0, !600, !DIExpression(), !603)
    #dbg_value(ptr %1, !601, !DIExpression(), !603)
    #dbg_value(i32 %2, !602, !DIExpression(), !603)
  %4 = icmp slt i32 %2, 2, !dbg !604
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !606
  %6 = load i32, ptr %5, align 4, !dbg !606
  br i1 %4, label %7, label %16, !dbg !607

7:                                                ; preds = %3
  %8 = icmp eq i32 %6, 0, !dbg !608
  br i1 %8, label %9, label %34, !dbg !611

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !612
  %11 = load ptr addrspace(271), ptr %10, align 8, !dbg !612
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !614
  br i1 %12, label %34, label %13, !dbg !615

13:                                               ; preds = %9
  %14 = load i32, ptr %1, align 8, !dbg !616
  %15 = icmp eq i32 %0, %14, !dbg !618
  br i1 %15, label %34, label %25, !dbg !619

16:                                               ; preds = %3
  %17 = icmp eq i32 %6, 1, !dbg !620
  br i1 %17, label %18, label %34, !dbg !623

18:                                               ; preds = %16
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !624
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !624
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !626
  br i1 %21, label %34, label %22, !dbg !627

22:                                               ; preds = %18
  %23 = load i32, ptr addrspace(271) %20, align 4, !dbg !628
  %24 = icmp eq i32 %0, %23, !dbg !630
  br i1 %24, label %34, label %25, !dbg !631

25:                                               ; preds = %22, %13
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !632
  %27 = load i32, ptr %26, align 4, !dbg !632
  %28 = icmp eq i32 %27, 1, !dbg !634
  br i1 %28, label %34, label %29, !dbg !635

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 384, !dbg !636
  %31 = load i32, ptr %30, align 8, !dbg !636
  %32 = icmp eq i32 %31, 1, !dbg !637
  %33 = zext i1 %32 to i32, !dbg !638
  br label %34, !dbg !639

34:                                               ; preds = %25, %22, %18, %16, %13, %9, %7, %29
  %35 = phi i32 [ 1, %18 ], [ 1, %7 ], [ 1, %9 ], [ 1, %22 ], [ %33, %29 ], [ 1, %13 ], [ 1, %16 ], [ 1, %25 ], !dbg !603
  ret i32 %35, !dbg !640
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -2147483648, 2147483647) i32 @BtlCharApi_FindIncomingBlast(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !641 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !668
    #dbg_assign(i1 poison, !647, !DIExpression(), !668, ptr %3, !DIExpression(), !669)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !670
    #dbg_assign(i1 poison, !648, !DIExpression(), !670, ptr %4, !DIExpression(), !669)
  %5 = alloca [2 x i64], align 16, !DIAssignID !671
    #dbg_assign(i1 poison, !649, !DIExpression(), !671, ptr %5, !DIExpression(), !669)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !672
    #dbg_assign(i1 poison, !650, !DIExpression(), !672, ptr %6, !DIExpression(), !669)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !673
    #dbg_assign(i1 poison, !651, !DIExpression(), !673, ptr %7, !DIExpression(), !669)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !674
    #dbg_assign(i1 poison, !652, !DIExpression(), !674, ptr %8, !DIExpression(), !669)
    #dbg_value(i32 %0, !645, !DIExpression(), !669)
    #dbg_value(i32 %1, !646, !DIExpression(), !669)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !675
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !676
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !677
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !678
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !679
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !680
  %9 = icmp slt i32 %1, 2, !dbg !681
  %10 = select i1 %9, float 5.000000e+00, float 0x3FFE666660000000
    #dbg_value(float %10, !667, !DIExpression(), !669)
  call void @BtlCharApi_GetPos(i32 noundef %0, ptr noundef nonnull %3) #9, !dbg !683
  %11 = call ptr @EftHit_GetList() #9, !dbg !684
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !685
    #dbg_value(ptr addrspace(271) %12, !653, !DIExpression(), !669)
    #dbg_value(i32 0, !665, !DIExpression(), !669)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 25600
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !686
  %15 = icmp sgt i32 %14, 0, !dbg !688
  br i1 %15, label %16, label %83, !dbg !689

16:                                               ; preds = %2
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 8
  br label %18, !dbg !689

18:                                               ; preds = %16, %79
  %19 = phi i32 [ 0, %16 ], [ %80, %79 ]
    #dbg_value(i32 %19, !665, !DIExpression(), !669)
  %20 = getelementptr inbounds nuw %struct.BtlCapiBBlastRec, ptr addrspace(271) %12, i32 %19, !dbg !690
    #dbg_value(ptr addrspace(271) %20, !663, !DIExpression(), !669)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !692
    #dbg_value(i32 %0, !600, !DIExpression(), !694)
    #dbg_value(ptr %21, !601, !DIExpression(), !694)
    #dbg_value(i32 %1, !602, !DIExpression(), !694)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 12, !dbg !696
  %23 = load i32, ptr %22, align 4, !dbg !696
  br i1 %9, label %24, label %33, !dbg !697

24:                                               ; preds = %18
  %25 = icmp eq i32 %23, 0, !dbg !698
  br i1 %25, label %26, label %79, !dbg !699

26:                                               ; preds = %24
  %27 = getelementptr inbounds nuw i8, ptr %21, i64 104, !dbg !700
  %28 = load ptr addrspace(271), ptr %27, align 8, !dbg !700
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !701
  br i1 %29, label %79, label %30, !dbg !702

30:                                               ; preds = %26
  %31 = load i32, ptr %21, align 8, !dbg !703
  %32 = icmp eq i32 %0, %31, !dbg !704
  br i1 %32, label %79, label %42, !dbg !705

33:                                               ; preds = %18
  %34 = icmp eq i32 %23, 1, !dbg !706
  br i1 %34, label %35, label %79, !dbg !707

35:                                               ; preds = %33
  %36 = getelementptr inbounds nuw i8, ptr %21, i64 100, !dbg !708
  %37 = load ptr addrspace(271), ptr %36, align 4, !dbg !708
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !709
  br i1 %38, label %79, label %39, !dbg !710

39:                                               ; preds = %35
  %40 = load i32, ptr addrspace(271) %37, align 4, !dbg !711
  %41 = icmp eq i32 %0, %40, !dbg !712
  br i1 %41, label %79, label %42, !dbg !713

42:                                               ; preds = %39, %30
  %43 = getelementptr inbounds nuw i8, ptr %21, i64 84, !dbg !714
  %44 = load i32, ptr %43, align 4, !dbg !714
  %45 = icmp eq i32 %44, 1, !dbg !715
  br i1 %45, label %79, label %46, !dbg !716

46:                                               ; preds = %42
  %47 = getelementptr inbounds nuw i8, ptr %21, i64 384, !dbg !717
  %48 = load i32, ptr %47, align 8, !dbg !717
  %49 = icmp eq i32 %48, 1, !dbg !718
  br i1 %49, label %79, label %50, !dbg !719

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !720
  %52 = load i64, ptr addrspace(271) %51, align 8, !dbg !721
  store i64 %52, ptr %5, align 16, !dbg !722, !DIAssignID !723
    #dbg_assign(i64 %52, !649, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !723, ptr %5, !DIExpression(), !669)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 40, !dbg !724
  %54 = load i64, ptr addrspace(271) %53, align 8, !dbg !725
  store i64 %54, ptr %17, align 8, !dbg !726, !DIAssignID !727
    #dbg_assign(i64 %54, !649, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !727, ptr %17, !DIExpression(), !669)
  %55 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !728
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef %55, ptr noundef nonnull %3) #9, !dbg !729
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #9, !dbg !730
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 48, !dbg !731
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !732
  call void @Vec3_Sub(ptr noundef nonnull %8, ptr noundef %55, ptr noundef %57) #9, !dbg !733
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %8) #9, !dbg !734
  %58 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %6) #9, !dbg !735
  %59 = fcmp ogt float %58, 0.000000e+00, !dbg !737
  br i1 %59, label %79, label %60, !dbg !738

60:                                               ; preds = %50
  call void @Vec3_Sub(ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull %3) #9, !dbg !739
  %61 = call float @Vec3_Length(ptr noundef nonnull %7) #9, !dbg !740
  %62 = call float @BtlCharApi_GetRadius(i32 noundef %0) #9, !dbg !741
  %63 = fsub float %61, %62, !dbg !742
  %64 = fadd float %63, -1.000000e+01, !dbg !743
    #dbg_value(float %64, !666, !DIExpression(), !669)
  %65 = call float @Vec3_Length(ptr noundef nonnull %8) #9, !dbg !744
  %66 = fmul float %10, %65, !dbg !746
  %67 = fcmp olt float %66, %64, !dbg !747
  br i1 %67, label %79, label %68, !dbg !748

68:                                               ; preds = %60
  %69 = icmp eq i32 %1, 1, !dbg !749
  br i1 %69, label %70, label %83, !dbg !751

70:                                               ; preds = %68
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 104, !dbg !752
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 8, !dbg !752
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 24, !dbg !753
  %74 = load i16, ptr addrspace(271) %73, align 2, !dbg !754
  switch i16 %74, label %75 [
    i16 0, label %83
    i16 4, label %83
    i16 8, label %83
  ], !dbg !755

75:                                               ; preds = %70
  %76 = call i32 @BtlKiBlast_GetFlagsOfHit(ptr noundef nonnull %21) #9, !dbg !756
  %77 = and i32 %76, 1, !dbg !757
  %78 = add nuw nsw i32 %77, 1, !dbg !758
  br label %83, !dbg !759

79:                                               ; preds = %42, %33, %30, %39, %26, %24, %35, %60, %50, %46
  %80 = add nuw nsw i32 %19, 1, !dbg !760
    #dbg_value(i32 %80, !665, !DIExpression(), !669)
  %81 = load i32, ptr addrspace(271) %13, align 8, !dbg !686
  %82 = icmp slt i32 %80, %81, !dbg !761
  br i1 %82, label %18, label %83, !dbg !762, !llvm.loop !763

83:                                               ; preds = %79, %2, %70, %70, %70, %68, %75
  %84 = phi i32 [ 0, %70 ], [ %78, %75 ], [ %19, %68 ], [ 0, %70 ], [ 0, %70 ], [ -1, %2 ], [ -1, %79 ], !dbg !669
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !766
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !766
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !766
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !766
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !766
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !766
  ret i32 %84, !dbg !767
}

; Function Attrs: noimplicitfloat
declare !dbg !768 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !772 dso_local ptr @EftHit_GetList() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !776 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !779 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !782 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !785 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !788 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !791 dso_local i32 @BtlKiBlast_GetFlagsOfHit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsBlastPassing(i32 noundef %0) local_unnamed_addr #0 !dbg !794 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !804
    #dbg_assign(i1 poison, !797, !DIExpression(), !804, ptr %2, !DIExpression(), !805)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !806
    #dbg_assign(i1 poison, !798, !DIExpression(), !806, ptr %3, !DIExpression(), !805)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !807
    #dbg_assign(i1 poison, !799, !DIExpression(), !807, ptr %4, !DIExpression(), !805)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !808
    #dbg_assign(i1 poison, !800, !DIExpression(), !808, ptr %5, !DIExpression(), !805)
    #dbg_value(i32 %0, !796, !DIExpression(), !805)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !809
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !810
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !811
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !812
  %6 = tail call ptr @EftHit_GetList() #9, !dbg !813
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !814
    #dbg_value(ptr addrspace(271) %7, !801, !DIExpression(), !805)
  call void @BtlCharApi_GetPos(i32 noundef %0, ptr noundef nonnull %2) #9, !dbg !815
    #dbg_value(i32 0, !803, !DIExpression(), !805)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 25600
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !816
  %10 = icmp sgt i32 %9, 0, !dbg !818
  br i1 %10, label %11, label %47, !dbg !819

11:                                               ; preds = %1, %43
  %12 = phi i32 [ %44, %43 ], [ %9, %1 ]
  %13 = phi i32 [ %45, %43 ], [ 0, %1 ]
    #dbg_value(i32 %13, !803, !DIExpression(), !805)
  %14 = getelementptr inbounds nuw %struct.BtlCapiBBlastRec, ptr addrspace(271) %7, i32 %13, !dbg !820
    #dbg_value(ptr addrspace(271) %14, !802, !DIExpression(), !805)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !822
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !822
  %17 = icmp eq i32 %16, 0, !dbg !824
  br i1 %17, label %18, label %25, !dbg !825

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 104, !dbg !826
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !826
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !829
  %22 = load i16, ptr addrspace(271) %21, align 2, !dbg !829
  %23 = sext i16 %22 to i32, !dbg !830
  %24 = icmp eq i32 %0, %23, !dbg !831
  br i1 %24, label %43, label %30, !dbg !832

25:                                               ; preds = %11
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 100, !dbg !833
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !833
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !836
  %29 = icmp eq i32 %0, %28, !dbg !837
  br i1 %29, label %43, label %30, !dbg !838

30:                                               ; preds = %25, %18
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 84, !dbg !839
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !839
  %33 = icmp eq i32 %32, 1, !dbg !841
  br i1 %33, label %43, label %34, !dbg !842

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 32, !dbg !843
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !844
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef %36, ptr noundef nonnull %2) #9, !dbg !845
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #9, !dbg !846
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !847
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !848
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef %36, ptr noundef %38) #9, !dbg !849
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %5) #9, !dbg !850
  %39 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !851
  %40 = fcmp ogt float %39, 0.000000e+00, !dbg !853
  br i1 %40, label %41, label %47, !dbg !854

41:                                               ; preds = %34
  %42 = load i32, ptr addrspace(271) %8, align 8, !dbg !816
  br label %43, !dbg !854

43:                                               ; preds = %41, %30, %25, %18
  %44 = phi i32 [ %42, %41 ], [ %12, %30 ], [ %12, %25 ], [ %12, %18 ], !dbg !816
  %45 = add nuw nsw i32 %13, 1, !dbg !855
    #dbg_value(i32 %45, !803, !DIExpression(), !805)
  %46 = icmp slt i32 %45, %44, !dbg !856
  br i1 %46, label %11, label %47, !dbg !857, !llvm.loop !858

47:                                               ; preds = %34, %43, %1
  %48 = phi i32 [ 0, %1 ], [ 0, %43 ], [ 1, %34 ], !dbg !805
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !861
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !861
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !861
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !861
  ret i32 %48, !dbg !862
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_MarkIncomingBlast(i32 noundef %0) local_unnamed_addr #0 !dbg !863 {
    #dbg_value(i32 %0, !867, !DIExpression(), !871)
  %2 = tail call ptr @EftHit_GetList() #9, !dbg !872
    #dbg_value(ptr addrspace(271) poison, !868, !DIExpression(), !871)
  %3 = tail call i32 @BtlCharApi_FindIncomingBlast(i32 noundef %0, i32 noundef 0) #11, !dbg !873
    #dbg_value(i32 %3, !869, !DIExpression(), !871)
  %4 = icmp sgt i32 %3, -1, !dbg !874
  br i1 %4, label %5, label %9, !dbg !876

5:                                                ; preds = %1
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !877
    #dbg_value(ptr addrspace(271) %6, !868, !DIExpression(), !871)
    #dbg_value(ptr addrspace(271) %6, !870, !DIExpression(), !871)
  %7 = getelementptr inbounds nuw %struct.BtlCapiBBlastRec, ptr addrspace(271) %6, i32 %3, !dbg !878
    #dbg_value(ptr addrspace(271) %7, !870, !DIExpression(), !871)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 384, !dbg !880
  store i32 1, ptr addrspace(271) %8, align 8, !dbg !881
  br label %9, !dbg !882

9:                                                ; preds = %5, %1
  ret void, !dbg !883
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetTechniqueProgress(i32 noundef %0) local_unnamed_addr #0 !dbg !884 {
    #dbg_value(i32 %0, !886, !DIExpression(), !891)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !892
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !893
    #dbg_value(ptr addrspace(271) %3, !887, !DIExpression(), !891)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !894
  br i1 %4, label %22, label %5, !dbg !896

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4756, !dbg !897
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !897
  %8 = icmp sgt i32 %7, -1, !dbg !899
  br i1 %8, label %9, label %11, !dbg !900

9:                                                ; preds = %5
  %10 = uitofp nneg i32 %7 to float, !dbg !901
  br label %22, !dbg !903

11:                                               ; preds = %5
  %12 = tail call i32 @BtlCharApi_ObjQuery24D610(i32 noundef %0, i32 noundef 1, i32 noundef 1) #9, !dbg !904
    #dbg_value(i32 %12, !888, !DIExpression(), !891)
  %13 = icmp slt i32 %12, 0, !dbg !905
  br i1 %13, label %22, label %14, !dbg !907

14:                                               ; preds = %11
  %15 = tail call float @BtlCharApi_ObjGetUnkC78(i32 noundef %0) #9, !dbg !908
    #dbg_value(float %15, !889, !DIExpression(), !891)
  %16 = tail call float @BtlCharApi_ObjGetUnkC80(i32 noundef %0) #9, !dbg !909
    #dbg_value(float %16, !890, !DIExpression(), !891)
  %17 = fcmp ogt float %16, 0x3F847AE140000000, !dbg !910
  br i1 %17, label %18, label %22, !dbg !912

18:                                               ; preds = %14
  %19 = uitofp nneg i32 %12 to float, !dbg !913
  %20 = fsub float %19, %15, !dbg !915
  %21 = fdiv float %20, %16, !dbg !916
  br label %22, !dbg !917

22:                                               ; preds = %14, %11, %1, %18, %9
  %23 = phi float [ -1.000000e+00, %11 ], [ %10, %9 ], [ 0.000000e+00, %1 ], [ %21, %18 ], [ -1.000000e+00, %14 ], !dbg !891
  ret float %23, !dbg !918
}

; Function Attrs: noimplicitfloat
declare !dbg !919 dso_local i32 @BtlCharApi_ObjQuery24D610(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !922 dso_local float @BtlCharApi_ObjGetUnkC78(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !923 dso_local float @BtlCharApi_ObjGetUnkC80(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlCharApi_GetSkillTable(i32 noundef %0) local_unnamed_addr #0 !dbg !924 {
    #dbg_value(i32 %0, !929, !DIExpression(), !932)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !933
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !934
    #dbg_value(ptr addrspace(271) %3, !930, !DIExpression(), !932)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !935
  br i1 %4, label %13, label %5, !dbg !937

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #9, !dbg !938
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !940
    #dbg_value(ptr addrspace(271) %7, !931, !DIExpression(), !932)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !941
  br i1 %8, label %13, label %9, !dbg !943

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2348, !dbg !944
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !946
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !947
  br label %13, !dbg !948

13:                                               ; preds = %1, %5, %9
  %14 = phi ptr [ %12, %9 ], [ null, %5 ], [ null, %1 ], !dbg !932
  ret ptr %14, !dbg !949
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlCharApi_GetMoveTable(i32 noundef %0) local_unnamed_addr #0 !dbg !950 {
    #dbg_value(i32 %0, !955, !DIExpression(), !958)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !959
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !960
    #dbg_value(ptr addrspace(271) %3, !956, !DIExpression(), !958)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !961
  br i1 %4, label %13, label %5, !dbg !963

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #9, !dbg !964
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !966
    #dbg_value(ptr addrspace(271) %7, !957, !DIExpression(), !958)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !967
  br i1 %8, label %13, label %9, !dbg !969

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2352, !dbg !970
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !972
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !973
  br label %13, !dbg !974

13:                                               ; preds = %1, %5, %9
  %14 = phi ptr [ %12, %9 ], [ null, %5 ], [ null, %1 ], !dbg !958
  ret ptr %14, !dbg !975
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetAttackAttr(i32 noundef %0) local_unnamed_addr #0 !dbg !976 {
    #dbg_value(i32 %0, !978, !DIExpression(), !980)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !981
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !982
    #dbg_value(ptr addrspace(271) %3, !979, !DIExpression(), !980)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !983
  br i1 %4, label %10, label %5, !dbg !985

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAtk_GetId(ptr noundef %2) #9, !dbg !986
  %7 = icmp ult i32 %6, 163, !dbg !989
  br i1 %7, label %8, label %10, !dbg !990

8:                                                ; preds = %5
  %9 = tail call i32 @BtlAtk_GetFlags(ptr noundef %2) #9, !dbg !991
  br label %10, !dbg !993

10:                                               ; preds = %1, %5, %8
  %11 = phi i32 [ %9, %8 ], [ 0, %5 ], [ 0, %1 ], !dbg !980
  ret i32 %11, !dbg !994
}

; Function Attrs: noimplicitfloat
declare !dbg !995 dso_local i32 @BtlAtk_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !998 dso_local i32 @BtlAtk_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetHp(i32 noundef %0) local_unnamed_addr #0 !dbg !999 {
    #dbg_value(i32 %0, !1001, !DIExpression(), !1003)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1004
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1005
    #dbg_value(ptr addrspace(271) %3, !1002, !DIExpression(), !1003)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1006
  br i1 %4, label %8, label %5, !dbg !1008

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !1009
  %7 = load i32, ptr %6, align 4, !dbg !1011
  br label %8, !dbg !1012

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !1003
  ret i32 %9, !dbg !1013
}

; Function Attrs: noimplicitfloat
declare !dbg !1014 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetHpMax(i32 noundef %0) local_unnamed_addr #0 !dbg !1029 {
    #dbg_value(i32 %0, !1031, !DIExpression(), !1033)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1034
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1035
    #dbg_value(ptr addrspace(271) %3, !1032, !DIExpression(), !1033)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1036
  br i1 %4, label %9, label %5, !dbg !1038

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !1039
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1041
  %8 = load i32, ptr %7, align 4, !dbg !1042
  br label %9, !dbg !1043

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1033
  ret i32 %10, !dbg !1044
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetKi(i32 noundef %0) local_unnamed_addr #0 !dbg !1045 {
    #dbg_value(i32 %0, !1047, !DIExpression(), !1049)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1050
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1051
    #dbg_value(ptr addrspace(271) %3, !1048, !DIExpression(), !1049)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1052
  br i1 %4, label %9, label %5, !dbg !1054

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !1055
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1057
  %8 = load i32, ptr %7, align 4, !dbg !1058
  br label %9, !dbg !1059

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1049
  ret i32 %10, !dbg !1060
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetBlast(i32 noundef %0) local_unnamed_addr #0 !dbg !1061 {
    #dbg_value(i32 %0, !1063, !DIExpression(), !1065)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1066
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1067
    #dbg_value(ptr addrspace(271) %3, !1064, !DIExpression(), !1065)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1068
  br i1 %4, label %9, label %5, !dbg !1070

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !1071
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !1073
  %8 = load i32, ptr %7, align 4, !dbg !1074
  br label %9, !dbg !1075

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1065
  ret i32 %10, !dbg !1076
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetBlastMax(i32 noundef %0) local_unnamed_addr #0 !dbg !1077 {
    #dbg_value(i32 %0, !1079, !DIExpression(), !1081)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1082
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1083
    #dbg_value(ptr addrspace(271) %3, !1080, !DIExpression(), !1081)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1084
  br i1 %4, label %9, label %5, !dbg !1086

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !1087
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !1089
  %8 = load i32, ptr %7, align 4, !dbg !1090
  br label %9, !dbg !1091

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1081
  ret i32 %10, !dbg !1092
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetMaxPower(i32 noundef %0) local_unnamed_addr #0 !dbg !1093 {
    #dbg_value(i32 %0, !1095, !DIExpression(), !1097)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1098
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1099
    #dbg_value(ptr addrspace(271) %3, !1096, !DIExpression(), !1097)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1100
  br i1 %4, label %9, label %5, !dbg !1102

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !1103
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !1105
  %8 = load i32, ptr %7, align 4, !dbg !1106
  br label %9, !dbg !1107

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1097
  ret i32 %10, !dbg !1108
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetSwitchGauge(i32 noundef %0) local_unnamed_addr #0 !dbg !1109 {
    #dbg_value(i32 %0, !1111, !DIExpression(), !1113)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1114
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1115
    #dbg_value(ptr addrspace(271) %3, !1112, !DIExpression(), !1113)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1116
  br i1 %4, label %8, label %5, !dbg !1118

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2460, !dbg !1119
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1121
  br label %8, !dbg !1122

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !1113
  ret i32 %9, !dbg !1123
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsBlockedByOpponent(i32 noundef %0) local_unnamed_addr #0 !dbg !1124 {
    #dbg_value(i32 %0, !1126, !DIExpression(), !1128)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1129
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1130
    #dbg_value(ptr addrspace(271) %3, !1127, !DIExpression(), !1128)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1131
  br i1 %4, label %7, label %5, !dbg !1133

5:                                                ; preds = %1
  %6 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %2) #9, !dbg !1134
  br label %7, !dbg !1136

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1128
  ret i32 %8, !dbg !1137
}

; Function Attrs: noimplicitfloat
declare !dbg !1138 dso_local i32 @BtlMove_IsBlockedByOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_HasParamBit80(i32 noundef %0) local_unnamed_addr #0 !dbg !1139 {
    #dbg_value(i32 %0, !1141, !DIExpression(), !1143)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1144
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1145
    #dbg_value(ptr addrspace(271) %3, !1142, !DIExpression(), !1143)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1146
  br i1 %4, label %9, label %5, !dbg !1148

5:                                                ; preds = %1
  %6 = tail call i32 @BtlParam_GetUnk0(ptr noundef %2) #9, !dbg !1149
  %7 = lshr i32 %6, 7, !dbg !1151
  %8 = and i32 %7, 1, !dbg !1152
  br label %9, !dbg !1153

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1143
  ret i32 %10, !dbg !1154
}

; Function Attrs: noimplicitfloat
declare !dbg !1155 dso_local i32 @BtlParam_GetUnk0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_CanTransform(i32 noundef %0) local_unnamed_addr #0 !dbg !1156 {
    #dbg_value(i32 %0, !1158, !DIExpression(), !1161)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1162
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1163
    #dbg_value(ptr addrspace(271) %3, !1159, !DIExpression(), !1161)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1164
  br i1 %4, label %12, label %5, !dbg !1166

5:                                                ; preds = %1
  %6 = tail call i32 @BtlParam_GetUnkAC(ptr noundef %2) #9, !dbg !1167
    #dbg_value(i32 %6, !1160, !DIExpression(), !1161)
  %7 = icmp slt i32 %6, 0, !dbg !1169
  br i1 %7, label %12, label %8, !dbg !1171

8:                                                ; preds = %5
  %9 = tail call i32 @BtlAct_CanTransform(ptr noundef %2, i32 noundef %6, i32 noundef 1, i32 noundef 1) #9, !dbg !1172
  %10 = icmp ne i32 %9, 0, !dbg !1173
  %11 = zext i1 %10 to i32, !dbg !1174
  br label %12, !dbg !1175

12:                                               ; preds = %1, %5, %8
  %13 = phi i32 [ 0, %5 ], [ %11, %8 ], [ 0, %1 ], !dbg !1161
  ret i32 %13, !dbg !1176
}

; Function Attrs: noimplicitfloat
declare !dbg !1177 dso_local i32 @BtlParam_GetUnkAC(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1178 dso_local i32 @BtlAct_CanTransform(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_CanFuse(i32 noundef %0) local_unnamed_addr #0 !dbg !1181 {
    #dbg_value(i32 %0, !1183, !DIExpression(), !1186)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1187
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1188
    #dbg_value(ptr addrspace(271) %3, !1184, !DIExpression(), !1186)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1189
  br i1 %4, label %15, label %5, !dbg !1191

5:                                                ; preds = %1
    #dbg_value(i32 0, !1185, !DIExpression(), !1186)
  %6 = tail call i32 @BtlAct_CanFuse(ptr noundef %2, i32 noundef 0, i32 noundef 1, i32 noundef 1, ptr noundef null) #9, !dbg !1192
  %7 = icmp eq i32 %6, 0, !dbg !1196
    #dbg_value(i32 0, !1185, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1186)
  br i1 %7, label %8, label %15, !dbg !1197

8:                                                ; preds = %5
    #dbg_value(i32 1, !1185, !DIExpression(), !1186)
  %9 = tail call i32 @BtlAct_CanFuse(ptr noundef %2, i32 noundef 1, i32 noundef 1, i32 noundef 1, ptr noundef null) #9, !dbg !1192
  %10 = icmp eq i32 %9, 0, !dbg !1198
    #dbg_value(i32 1, !1185, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1186)
  br i1 %10, label %11, label %15, !dbg !1199

11:                                               ; preds = %8
    #dbg_value(i32 2, !1185, !DIExpression(), !1186)
  %12 = tail call i32 @BtlAct_CanFuse(ptr noundef %2, i32 noundef 2, i32 noundef 1, i32 noundef 1, ptr noundef null) #9, !dbg !1192
  %13 = icmp ne i32 %12, 0, !dbg !1200
    #dbg_value(i32 2, !1185, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1186)
  %14 = zext i1 %13 to i32, !dbg !1201
  br label %15, !dbg !1201

15:                                               ; preds = %11, %5, %8, %1
  %16 = phi i32 [ 0, %1 ], [ 1, %5 ], [ %14, %11 ], [ 1, %8 ], !dbg !1186
  ret i32 %16, !dbg !1202
}

; Function Attrs: noimplicitfloat
declare !dbg !1203 dso_local i32 @BtlAct_CanFuse(ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_CanSwitch(i32 noundef %0) local_unnamed_addr #0 !dbg !1206 {
    #dbg_value(i32 %0, !1208, !DIExpression(), !1210)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1211
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1212
    #dbg_value(ptr addrspace(271) %3, !1209, !DIExpression(), !1210)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1213
  br i1 %4, label %9, label %5, !dbg !1215

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_CanSwitch(ptr noundef %2, i32 noundef 1, i32 noundef 1) #9, !dbg !1216
  %7 = icmp ne i32 %6, 0, !dbg !1218
  %8 = zext i1 %7 to i32, !dbg !1219
  br label %9, !dbg !1220

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1210
  ret i32 %10, !dbg !1221
}

; Function Attrs: noimplicitfloat
declare !dbg !1222 dso_local i32 @BtlAct_CanSwitch(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetCpuLevel(i32 noundef %0) local_unnamed_addr #0 !dbg !1225 {
    #dbg_value(i32 %0, !1227, !DIExpression(), !1229)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1230
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1231
    #dbg_value(ptr addrspace(271) %3, !1228, !DIExpression(), !1229)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1232
  br i1 %4, label %9, label %5, !dbg !1234

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActive(ptr noundef %2) #9, !dbg !1235
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 56, !dbg !1237
  %8 = load i32, ptr %7, align 4, !dbg !1238
  br label %9, !dbg !1239

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1229
  ret i32 %10, !dbg !1240
}

; Function Attrs: noimplicitfloat
declare !dbg !1241 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetAiType(i32 noundef %0) local_unnamed_addr #0 !dbg !1255 {
    #dbg_value(i32 %0, !1257, !DIExpression(), !1259)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1260
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1261
    #dbg_value(ptr addrspace(271) %3, !1258, !DIExpression(), !1259)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1262
  br i1 %4, label %9, label %5, !dbg !1264

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActive(ptr noundef %2) #9, !dbg !1265
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 60, !dbg !1267
  %8 = load i32, ptr %7, align 4, !dbg !1268
  br label %9, !dbg !1269

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1259
  ret i32 %10, !dbg !1270
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsUnk1070Set(i32 noundef %0) local_unnamed_addr #0 !dbg !1271 {
    #dbg_value(i32 %0, !1273, !DIExpression(), !1275)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1276
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1277
    #dbg_value(ptr addrspace(271) %3, !1274, !DIExpression(), !1275)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1278
  br i1 %4, label %10, label %5, !dbg !1280

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4208, !dbg !1281
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1281
  %8 = icmp ne i32 %7, -30, !dbg !1283
  %9 = zext i1 %8 to i32, !dbg !1284
  br label %10, !dbg !1285

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !1275
  ret i32 %11, !dbg !1286
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetTransformCost(i32 noundef %0) local_unnamed_addr #0 !dbg !1287 {
    #dbg_value(i32 %0, !1289, !DIExpression(), !1292)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1293
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1294
    #dbg_value(ptr addrspace(271) %3, !1290, !DIExpression(), !1292)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1295
  br i1 %4, label %13, label %5, !dbg !1297

5:                                                ; preds = %1
  %6 = tail call i32 @BtlParam_CountSlots(ptr noundef %2) #9, !dbg !1298
  %7 = icmp eq i32 %6, 0, !dbg !1301
  br i1 %7, label %13, label %8, !dbg !1302

8:                                                ; preds = %5
  %9 = tail call i32 @BtlParam_GetUnkAC(ptr noundef %2) #9, !dbg !1303
    #dbg_value(i32 %9, !1291, !DIExpression(), !1292)
  %10 = icmp eq i32 %9, -1, !dbg !1305
  br i1 %10, label %13, label %11, !dbg !1307

11:                                               ; preds = %8
  %12 = tail call i32 @BtlParam_GetSlotCost(ptr noundef %2, i32 noundef %9) #9, !dbg !1308
  br label %13, !dbg !1309

13:                                               ; preds = %1, %5, %8, %11
  %14 = phi i32 [ 0, %5 ], [ %12, %11 ], [ 0, %8 ], [ 0, %1 ], !dbg !1292
  ret i32 %14, !dbg !1310
}

; Function Attrs: noimplicitfloat
declare !dbg !1311 dso_local i32 @BtlParam_CountSlots(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1312 dso_local i32 @BtlParam_GetSlotCost(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_PickFusionSlot(i32 noundef %0) local_unnamed_addr #0 !dbg !1313 {
  %2 = alloca [3 x i32], align 4, !DIAssignID !1324
    #dbg_assign(i1 poison, !1316, !DIExpression(), !1324, ptr %2, !DIExpression(), !1325)
    #dbg_value(i32 %0, !1315, !DIExpression(), !1325)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1326
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1327
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1328
    #dbg_value(ptr addrspace(271) %4, !1318, !DIExpression(), !1325)
    #dbg_value(i32 0, !1319, !DIExpression(), !1325)
    #dbg_value(i32 %0, !1329, !DIExpression(), !1333)
  %5 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !1335
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1336
    #dbg_value(ptr addrspace(271) %6, !1332, !DIExpression(), !1333)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1337
  br i1 %7, label %12, label %8, !dbg !1339

8:                                                ; preds = %1
  %9 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %5) #9, !dbg !1340
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !1342
  %11 = load i32, ptr %10, align 4, !dbg !1343
  br label %12, !dbg !1344

12:                                               ; preds = %1, %8
  %13 = phi i32 [ %11, %8 ], [ 0, %1 ], !dbg !1333
    #dbg_value(i32 %13, !1320, !DIExpression(), !1325)
  %14 = tail call i32 @Rand_Range(i32 noundef 100) #9, !dbg !1345
    #dbg_value(i32 %14, !1321, !DIExpression(), !1325)
  %15 = icmp eq ptr addrspace(271) %4, null, !dbg !1346
  br i1 %15, label %56, label %16, !dbg !1348

16:                                               ; preds = %12
    #dbg_value(i32 0, !1322, !DIExpression(), !1325)
    #dbg_value(i32 0, !1319, !DIExpression(), !1325)
  %17 = tail call i32 @BtlParam_GetCostAE(ptr noundef %3, i32 noundef 0) #9, !dbg !1349
    #dbg_value(i32 %17, !1323, !DIExpression(), !1325)
  %18 = icmp eq i32 %17, 0, !dbg !1352
  %19 = icmp slt i32 %13, %17
  %20 = select i1 %18, i1 true, i1 %19, !dbg !1354
  br i1 %20, label %22, label %21, !dbg !1354

21:                                               ; preds = %16
  store i32 0, ptr %2, align 4, !dbg !1355
    #dbg_value(i32 1, !1319, !DIExpression(), !1325)
  br label %22, !dbg !1357

22:                                               ; preds = %16, %21
  %23 = phi i32 [ 0, %16 ], [ 1, %21 ], !dbg !1325
    #dbg_value(i32 %23, !1319, !DIExpression(), !1325)
    #dbg_value(i32 1, !1322, !DIExpression(), !1325)
  %24 = tail call i32 @BtlParam_GetCostAE(ptr noundef %3, i32 noundef 1) #9, !dbg !1358
    #dbg_value(i32 %24, !1323, !DIExpression(), !1325)
  %25 = icmp eq i32 %24, 0, !dbg !1359
  %26 = icmp slt i32 %13, %24
  %27 = select i1 %25, i1 true, i1 %26, !dbg !1360
  br i1 %27, label %32, label %28, !dbg !1360

28:                                               ; preds = %22
  %29 = zext nneg i32 %23 to i64, !dbg !1361
  %30 = getelementptr inbounds nuw i32, ptr %2, i64 %29, !dbg !1361
  store i32 1, ptr %30, align 4, !dbg !1362
  %31 = add nuw nsw i32 %23, 1, !dbg !1363
    #dbg_value(i32 %31, !1319, !DIExpression(), !1325)
  br label %32, !dbg !1357

32:                                               ; preds = %28, %22
  %33 = phi i32 [ %23, %22 ], [ %31, %28 ], !dbg !1325
    #dbg_value(i32 %33, !1319, !DIExpression(), !1325)
    #dbg_value(i32 2, !1322, !DIExpression(), !1325)
  %34 = tail call i32 @BtlParam_GetCostAE(ptr noundef %3, i32 noundef 2) #9, !dbg !1364
    #dbg_value(i32 %34, !1323, !DIExpression(), !1325)
  %35 = icmp eq i32 %34, 0, !dbg !1365
  %36 = icmp slt i32 %13, %34
  %37 = select i1 %35, i1 true, i1 %36, !dbg !1366
  br i1 %37, label %42, label %38, !dbg !1366

38:                                               ; preds = %32
  %39 = zext nneg i32 %33 to i64, !dbg !1361
  %40 = getelementptr inbounds nuw i32, ptr %2, i64 %39, !dbg !1361
  store i32 2, ptr %40, align 4, !dbg !1367
  %41 = add nuw nsw i32 %33, 1, !dbg !1368
    #dbg_value(i32 %41, !1319, !DIExpression(), !1325)
  br label %42, !dbg !1357

42:                                               ; preds = %38, %32
  %43 = phi i32 [ %33, %32 ], [ %41, %38 ], !dbg !1325
    #dbg_value(i32 %43, !1319, !DIExpression(), !1325)
    #dbg_value(i32 3, !1322, !DIExpression(), !1325)
  switch i32 %43, label %56 [
    i32 1, label %44
    i32 3, label %51
    i32 2, label %46
  ], !dbg !1369

44:                                               ; preds = %42
  %45 = load i32, ptr %2, align 4, !dbg !1370
  br label %56, !dbg !1372

46:                                               ; preds = %42
  %47 = tail call i32 @Rand_Range(i32 noundef 2) #9, !dbg !1373
  %48 = sext i32 %47 to i64, !dbg !1374
  %49 = getelementptr inbounds i32, ptr %2, i64 %48, !dbg !1374
  %50 = load i32, ptr %49, align 4, !dbg !1375
  br label %56, !dbg !1376

51:                                               ; preds = %42
  %52 = icmp slt i32 %14, 35, !dbg !1377
  br i1 %52, label %56, label %53, !dbg !1379

53:                                               ; preds = %51
  %54 = icmp samesign ult i32 %14, 55, !dbg !1380
  %55 = select i1 %54, i32 1, i32 2, !dbg !1381
  br label %56, !dbg !1382

56:                                               ; preds = %42, %51, %12, %53, %46, %44
  %57 = phi i32 [ %55, %53 ], [ 0, %51 ], [ %45, %44 ], [ 0, %12 ], [ %50, %46 ], [ -1, %42 ], !dbg !1325
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1383
  ret i32 %57, !dbg !1384
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetBlast(i32 noundef %0) local_unnamed_addr #0 !dbg !1330 {
    #dbg_value(i32 %0, !1329, !DIExpression(), !1385)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !1386
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1387
    #dbg_value(ptr addrspace(271) %3, !1332, !DIExpression(), !1385)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1388
  br i1 %4, label %9, label %5, !dbg !1389

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !1390
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !1391
  %8 = load i32, ptr %7, align 4, !dbg !1392
  br label %9, !dbg !1393

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1385
  ret i32 %10, !dbg !1394
}

; Function Attrs: noimplicitfloat
declare !dbg !1395 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1396 dso_local i32 @BtlParam_GetCostAE(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_PickTransformSlot(i32 noundef %0) local_unnamed_addr #0 !dbg !1397 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !1409
    #dbg_assign(i1 poison, !1400, !DIExpression(), !1409, ptr %2, !DIExpression(), !1410)
    #dbg_value(i32 %0, !1399, !DIExpression(), !1410)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1411
    #dbg_value(i32 0, !1402, !DIExpression(), !1410)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1412
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1413
    #dbg_value(ptr addrspace(271) %4, !1403, !DIExpression(), !1410)
    #dbg_value(i32 0, !1404, !DIExpression(), !1410)
    #dbg_value(i32 %0, !1329, !DIExpression(), !1414)
  %5 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !1416
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1417
    #dbg_value(ptr addrspace(271) %6, !1332, !DIExpression(), !1414)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1418
  br i1 %7, label %12, label %8, !dbg !1419

8:                                                ; preds = %1
  %9 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %5) #9, !dbg !1420
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !1421
  %11 = load i32, ptr %10, align 4, !dbg !1422
  br label %12, !dbg !1423

12:                                               ; preds = %1, %8
  %13 = phi i32 [ %11, %8 ], [ 0, %1 ], !dbg !1414
    #dbg_value(i32 %13, !1405, !DIExpression(), !1410)
  %14 = tail call i32 @Rand_Range(i32 noundef 100) #9, !dbg !1424
    #dbg_value(i32 %14, !1406, !DIExpression(), !1410)
  %15 = icmp eq ptr addrspace(271) %4, null, !dbg !1425
  br i1 %15, label %101, label %16, !dbg !1427

16:                                               ; preds = %12
    #dbg_value(i32 0, !1407, !DIExpression(), !1410)
    #dbg_value(i32 0, !1402, !DIExpression(), !1410)
    #dbg_value(i32 0, !1404, !DIExpression(), !1410)
  %17 = tail call i32 @BtlParam_GetSlotCost(ptr noundef %3, i32 noundef 0) #9, !dbg !1428
    #dbg_value(i32 %17, !1408, !DIExpression(), !1410)
  %18 = icmp eq i32 %17, 0, !dbg !1431
  %19 = icmp slt i32 %13, %17
  %20 = select i1 %18, i1 true, i1 %19, !dbg !1433
  br i1 %20, label %22, label %21, !dbg !1433

21:                                               ; preds = %16
  store i32 0, ptr %2, align 16, !dbg !1434
    #dbg_value(i32 0, !1404, !DIExpression(), !1410)
    #dbg_value(i32 1, !1402, !DIExpression(), !1410)
  br label %22, !dbg !1435

22:                                               ; preds = %16, %21
  %23 = phi i32 [ 0, %16 ], [ 1, %21 ], !dbg !1410
    #dbg_value(i32 %23, !1402, !DIExpression(), !1410)
    #dbg_value(i32 0, !1404, !DIExpression(), !1410)
    #dbg_value(i32 1, !1407, !DIExpression(), !1410)
  %24 = tail call i32 @BtlParam_GetSlotCost(ptr noundef %3, i32 noundef 1) #9, !dbg !1436
    #dbg_value(i32 %24, !1408, !DIExpression(), !1410)
  %25 = icmp eq i32 %24, 0, !dbg !1437
  %26 = icmp slt i32 %13, %24
  %27 = select i1 %25, i1 true, i1 %26, !dbg !1438
  br i1 %27, label %32, label %28, !dbg !1438

28:                                               ; preds = %22
  %29 = zext nneg i32 %23 to i64, !dbg !1439
  %30 = getelementptr inbounds nuw i32, ptr %2, i64 %29, !dbg !1439
  store i32 1, ptr %30, align 4, !dbg !1440
    #dbg_value(i32 0, !1404, !DIExpression(), !1410)
  %31 = add nuw nsw i32 %23, 1, !dbg !1441
    #dbg_value(i32 %31, !1402, !DIExpression(), !1410)
  br label %32, !dbg !1442

32:                                               ; preds = %28, %22
  %33 = phi i32 [ %23, %22 ], [ %31, %28 ], !dbg !1410
    #dbg_value(i32 %33, !1402, !DIExpression(), !1410)
    #dbg_value(i32 0, !1404, !DIExpression(), !1410)
    #dbg_value(i32 2, !1407, !DIExpression(), !1410)
  %34 = tail call i32 @BtlParam_GetSlotCost(ptr noundef %3, i32 noundef 2) #9, !dbg !1443
    #dbg_value(i32 %34, !1408, !DIExpression(), !1410)
  %35 = icmp eq i32 %34, 0, !dbg !1444
  %36 = icmp slt i32 %13, %34
  %37 = select i1 %35, i1 true, i1 %36, !dbg !1445
  br i1 %37, label %42, label %38, !dbg !1445

38:                                               ; preds = %32
  %39 = zext nneg i32 %33 to i64, !dbg !1439
  %40 = getelementptr inbounds nuw i32, ptr %2, i64 %39, !dbg !1439
  store i32 2, ptr %40, align 4, !dbg !1446
    #dbg_value(i32 0, !1404, !DIExpression(), !1410)
  %41 = add nuw nsw i32 %33, 1, !dbg !1447
    #dbg_value(i32 %41, !1402, !DIExpression(), !1410)
  br label %42, !dbg !1448

42:                                               ; preds = %38, %32
  %43 = phi i32 [ %33, %32 ], [ %41, %38 ], !dbg !1410
    #dbg_value(i32 %43, !1402, !DIExpression(), !1410)
    #dbg_value(i32 0, !1404, !DIExpression(), !1410)
    #dbg_value(i32 3, !1407, !DIExpression(), !1410)
  %44 = tail call i32 @BtlParam_GetSlotCost(ptr noundef %3, i32 noundef 3) #9, !dbg !1449
    #dbg_value(i32 %44, !1408, !DIExpression(), !1410)
  %45 = icmp slt i32 %13, %44
  br i1 %45, label %50, label %46, !dbg !1450

46:                                               ; preds = %42
  %47 = zext nneg i32 %43 to i64, !dbg !1439
  %48 = getelementptr inbounds nuw i32, ptr %2, i64 %47, !dbg !1439
  store i32 3, ptr %48, align 4, !dbg !1451
    #dbg_value(i32 1, !1404, !DIExpression(), !1410)
  %49 = add nuw nsw i32 %43, 1, !dbg !1452
    #dbg_value(i32 %49, !1402, !DIExpression(), !1410)
  br label %50, !dbg !1453

50:                                               ; preds = %46, %42
  %51 = phi i32 [ %43, %42 ], [ %49, %46 ], !dbg !1410
    #dbg_value(i32 %51, !1402, !DIExpression(), !1410)
    #dbg_value(i32 poison, !1404, !DIExpression(), !1410)
    #dbg_value(i32 4, !1407, !DIExpression(), !1410)
  switch i32 %51, label %101 [
    i32 4, label %86
    i32 1, label %52
    i32 2, label %54
    i32 3, label %64
  ], !dbg !1454

52:                                               ; preds = %50
  %53 = load i32, ptr %2, align 16, !dbg !1455
  br label %101, !dbg !1457

54:                                               ; preds = %50
  br i1 %45, label %59, label %55, !dbg !1458

55:                                               ; preds = %54
  %56 = icmp slt i32 %14, 2, !dbg !1460
  %57 = load i32, ptr %2, align 16
  %58 = select i1 %56, i32 3, i32 %57, !dbg !1463
  br label %101, !dbg !1463

59:                                               ; preds = %54
  %60 = tail call i32 @Rand_Range(i32 noundef 2) #9, !dbg !1464
  %61 = sext i32 %60 to i64, !dbg !1465
  %62 = getelementptr inbounds i32, ptr %2, i64 %61, !dbg !1465
  %63 = load i32, ptr %62, align 4, !dbg !1466
  br label %101, !dbg !1467

64:                                               ; preds = %50
  br i1 %45, label %74, label %65, !dbg !1468

65:                                               ; preds = %64
  %66 = icmp slt i32 %14, 2, !dbg !1470
  br i1 %66, label %101, label %67, !dbg !1473

67:                                               ; preds = %65
  %68 = icmp samesign ult i32 %14, 60, !dbg !1474
  br i1 %68, label %69, label %71, !dbg !1476

69:                                               ; preds = %67
  %70 = load i32, ptr %2, align 16, !dbg !1477
  br label %101, !dbg !1479

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1480
  %73 = load i32, ptr %72, align 4, !dbg !1481
  br label %101, !dbg !1482

74:                                               ; preds = %64
  %75 = icmp slt i32 %14, 60, !dbg !1483
  br i1 %75, label %76, label %78, !dbg !1485

76:                                               ; preds = %74
  %77 = load i32, ptr %2, align 16, !dbg !1486
  br label %101, !dbg !1488

78:                                               ; preds = %74
  %79 = icmp samesign ult i32 %14, 90, !dbg !1489
  br i1 %79, label %80, label %83, !dbg !1491

80:                                               ; preds = %78
  %81 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1492
  %82 = load i32, ptr %81, align 4, !dbg !1494
  br label %101, !dbg !1495

83:                                               ; preds = %78
  %84 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1496
  %85 = load i32, ptr %84, align 8, !dbg !1497
  br label %101, !dbg !1498

86:                                               ; preds = %50
  br i1 %45, label %101, label %87, !dbg !1499

87:                                               ; preds = %86
  %88 = icmp slt i32 %14, 2, !dbg !1501
  br i1 %88, label %101, label %89, !dbg !1504

89:                                               ; preds = %87
  %90 = icmp samesign ult i32 %14, 60, !dbg !1505
  br i1 %90, label %91, label %93, !dbg !1507

91:                                               ; preds = %89
  %92 = load i32, ptr %2, align 16, !dbg !1508
  br label %101, !dbg !1510

93:                                               ; preds = %89
  %94 = icmp samesign ult i32 %14, 90, !dbg !1511
  br i1 %94, label %95, label %98, !dbg !1513

95:                                               ; preds = %93
  %96 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1514
  %97 = load i32, ptr %96, align 4, !dbg !1516
  br label %101, !dbg !1517

98:                                               ; preds = %93
  %99 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1518
  %100 = load i32, ptr %99, align 8, !dbg !1519
  br label %101, !dbg !1520

101:                                              ; preds = %55, %50, %86, %87, %65, %12, %98, %95, %91, %83, %80, %76, %71, %69, %59, %52
  %102 = phi i32 [ %85, %83 ], [ 3, %87 ], [ 3, %65 ], [ %92, %91 ], [ %97, %95 ], [ %100, %98 ], [ %53, %52 ], [ 0, %12 ], [ -1, %50 ], [ %63, %59 ], [ %58, %55 ], [ %70, %69 ], [ %73, %71 ], [ %77, %76 ], [ %82, %80 ], [ -1, %86 ], !dbg !1410
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1521
  ret i32 %102, !dbg !1522
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsChangingForm(i32 noundef %0) local_unnamed_addr #0 !dbg !1523 {
    #dbg_value(i32 %0, !1525, !DIExpression(), !1528)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1529
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1530
    #dbg_value(ptr addrspace(271) %3, !1526, !DIExpression(), !1528)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1531
  br i1 %4, label %10, label %5, !dbg !1533

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #9, !dbg !1534
    #dbg_value(i32 %6, !1527, !DIExpression(), !1528)
  %7 = add i32 %6, -236, !dbg !1536
  %8 = icmp ult i32 %7, 7, !dbg !1536
  %9 = zext i1 %8 to i32, !dbg !1537
  br label %10, !dbg !1537

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !1528
  ret i32 %11, !dbg !1538
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetParamUnk14(i32 noundef %0) local_unnamed_addr #0 !dbg !1539 {
    #dbg_value(i32 %0, !1541, !DIExpression(), !1543)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1544
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1545
    #dbg_value(ptr addrspace(271) %3, !1542, !DIExpression(), !1543)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1546
  br i1 %4, label %11, label %5, !dbg !1548

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #9, !dbg !1549
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 2332, !dbg !1551
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1551
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !1552
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1553
  br label %11, !dbg !1554

11:                                               ; preds = %1, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %1 ], !dbg !1543
  ret i32 %12, !dbg !1555
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetParamFlags(i32 noundef %0) local_unnamed_addr #0 !dbg !1556 {
    #dbg_value(i32 %0, !1558, !DIExpression(), !1560)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1561
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1562
    #dbg_value(ptr addrspace(271) %3, !1559, !DIExpression(), !1560)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1563
  br i1 %4, label %11, label %5, !dbg !1565

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #9, !dbg !1566
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 2332, !dbg !1568
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1568
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !1569
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1570
  br label %11, !dbg !1571

11:                                               ; preds = %1, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %1 ], !dbg !1560
  ret i32 %12, !dbg !1572
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetParamUnk18(i32 noundef %0) local_unnamed_addr #0 !dbg !1573 {
    #dbg_value(i32 %0, !1575, !DIExpression(), !1577)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1578
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1579
    #dbg_value(ptr addrspace(271) %3, !1576, !DIExpression(), !1577)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1580
  br i1 %4, label %11, label %5, !dbg !1582

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #9, !dbg !1583
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 2332, !dbg !1585
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1585
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !1586
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1587
  br label %11, !dbg !1588

11:                                               ; preds = %1, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %1 ], !dbg !1577
  ret i32 %12, !dbg !1589
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetMemberCount(i32 noundef %0) local_unnamed_addr #0 !dbg !1590 {
    #dbg_value(i32 %0, !1592, !DIExpression(), !1594)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1595
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1596
    #dbg_value(ptr addrspace(271) %3, !1593, !DIExpression(), !1594)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1597
  br i1 %4, label %8, label %5, !dbg !1599

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2456, !dbg !1600
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1602
  br label %8, !dbg !1603

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !1594
  ret i32 %9, !dbg !1604
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetActiveMember(i32 noundef %0) local_unnamed_addr #0 !dbg !1605 {
    #dbg_value(i32 %0, !1607, !DIExpression(), !1609)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1610
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1611
    #dbg_value(ptr addrspace(271) %3, !1608, !DIExpression(), !1609)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1612
  br i1 %4, label %7, label %5, !dbg !1614

5:                                                ; preds = %1
  %6 = tail call i32 @BtlMember_GetActiveIndex(ptr noundef %2) #9, !dbg !1615
  br label %7, !dbg !1617

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1609
  ret i32 %8, !dbg !1618
}

; Function Attrs: noimplicitfloat
declare !dbg !1619 dso_local i32 @BtlMember_GetActiveIndex(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetSwitchTarget(i32 noundef %0) local_unnamed_addr #0 !dbg !1620 {
    #dbg_value(i32 %0, !1622, !DIExpression(), !1624)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1625
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1626
    #dbg_value(ptr addrspace(271) %3, !1623, !DIExpression(), !1624)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1627
  br i1 %4, label %7, label %5, !dbg !1629

5:                                                ; preds = %1
  %6 = tail call i32 @BtlMember_GetSwitchTarget(ptr noundef %2) #9, !dbg !1630
  br label %7, !dbg !1632

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1624
  ret i32 %8, !dbg !1633
}

; Function Attrs: noimplicitfloat
declare !dbg !1634 dso_local i32 @BtlMember_GetSwitchTarget(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetMemberHpPercent(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1635 {
    #dbg_value(i32 %0, !1637, !DIExpression(), !1643)
    #dbg_value(i32 %1, !1638, !DIExpression(), !1643)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1644
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1645
    #dbg_value(ptr addrspace(271) %4, !1639, !DIExpression(), !1643)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1646
  br i1 %5, label %22, label %6, !dbg !1648

6:                                                ; preds = %2
  %7 = tail call ptr @BtlMember_GetGauge(ptr noundef %3, i32 noundef %1) #9, !dbg !1649
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1651
    #dbg_value(ptr addrspace(271) %8, !1640, !DIExpression(), !1643)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1652
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1652
  %11 = icmp sgt i32 %10, 0, !dbg !1654
  br i1 %11, label %12, label %22, !dbg !1655

12:                                               ; preds = %6
  %13 = load i32, ptr addrspace(271) %8, align 4, !dbg !1656
  %14 = sitofp i32 %13 to float, !dbg !1658
  %15 = uitofp nneg i32 %10 to float, !dbg !1659
  %16 = fdiv float %14, %15, !dbg !1660
  %17 = fmul float %16, 1.000000e+02, !dbg !1661
  %18 = fptosi float %17 to i32, !dbg !1662
    #dbg_value(i32 %18, !1642, !DIExpression(), !1643)
  %19 = icmp sgt i32 %13, 0
  %20 = tail call i32 @llvm.smax.i32(i32 %18, i32 1), !dbg !1663
  %21 = select i1 %19, i32 %20, i32 %18, !dbg !1663
    #dbg_value(i32 %21, !1642, !DIExpression(), !1643)
  br label %22, !dbg !1665

22:                                               ; preds = %2, %6, %12
  %23 = phi i32 [ %21, %12 ], [ 0, %6 ], [ 0, %2 ], !dbg !1643
  ret i32 %23, !dbg !1666
}

; Function Attrs: noimplicitfloat
declare !dbg !1667 dso_local ptr @BtlMember_GetGauge(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetMemberKiPercent(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1670 {
    #dbg_value(i32 %0, !1672, !DIExpression(), !1677)
    #dbg_value(i32 %1, !1673, !DIExpression(), !1677)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1678
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1679
    #dbg_value(ptr addrspace(271) %4, !1674, !DIExpression(), !1677)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1680
  br i1 %5, label %23, label %6, !dbg !1682

6:                                                ; preds = %2
  %7 = tail call ptr @BtlMember_GetGauge(ptr noundef %3, i32 noundef %1) #9, !dbg !1683
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1685
    #dbg_value(ptr addrspace(271) %8, !1675, !DIExpression(), !1677)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !1686
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1686
  %11 = icmp sgt i32 %10, 0, !dbg !1688
  br i1 %11, label %12, label %23, !dbg !1689

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !1690
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1690
  %15 = sitofp i32 %14 to float, !dbg !1692
  %16 = uitofp nneg i32 %10 to float, !dbg !1693
  %17 = fdiv float %15, %16, !dbg !1694
  %18 = fmul float %17, 1.000000e+02, !dbg !1695
  %19 = fptosi float %18 to i32, !dbg !1696
    #dbg_value(i32 %19, !1676, !DIExpression(), !1677)
  %20 = icmp sgt i32 %14, 0
  %21 = tail call i32 @llvm.smax.i32(i32 %19, i32 1), !dbg !1697
  %22 = select i1 %20, i32 %21, i32 %19, !dbg !1697
    #dbg_value(i32 %22, !1676, !DIExpression(), !1677)
  br label %23, !dbg !1699

23:                                               ; preds = %2, %6, %12
  %24 = phi i32 [ %22, %12 ], [ 0, %6 ], [ 0, %2 ], !dbg !1677
  ret i32 %24, !dbg !1700
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetOppSkillKind(i32 noundef %0) local_unnamed_addr #0 !dbg !1701 {
    #dbg_value(i32 %0, !1703, !DIExpression(), !1709)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1710
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1711
    #dbg_value(ptr addrspace(271) %3, !1704, !DIExpression(), !1709)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1712
  br i1 %4, label %14, label %5, !dbg !1714

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !1715
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !1716
    #dbg_value(ptr addrspace(271) poison, !1705, !DIExpression(), !1709)
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #9, !dbg !1717
  %9 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %8) #9, !dbg !1719
  %10 = icmp eq i32 %9, 0, !dbg !1720
  br i1 %10, label %14, label %11, !dbg !1721

11:                                               ; preds = %5
  %12 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %7) #9, !dbg !1722
    #dbg_value(i32 %12, !1706, !DIExpression(), !1723)
    #dbg_value(ptr addrspace(271) poison, !1708, !DIExpression(), !1723)
  %13 = tail call i32 @BtlSuper_GetUnk165(ptr noundef %7, i32 noundef %12) #9, !dbg !1724
  br label %14, !dbg !1725

14:                                               ; preds = %5, %1, %11
  %15 = phi i32 [ -1, %1 ], [ %13, %11 ], [ -1, %5 ], !dbg !1709
  ret i32 %15, !dbg !1726
}

; Function Attrs: noimplicitfloat
declare !dbg !1727 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1728 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1729 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1730 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1731 dso_local i32 @BtlSuper_GetUnk165(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsOppSkillFlag4(i32 noundef %0) local_unnamed_addr #0 !dbg !1732 {
    #dbg_value(i32 %0, !1734, !DIExpression(), !1744)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1745
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1746
    #dbg_value(ptr addrspace(271) %3, !1735, !DIExpression(), !1744)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1747
  br i1 %4, label %16, label %5, !dbg !1748

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !1749
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !1750
    #dbg_value(ptr addrspace(271) poison, !1736, !DIExpression(), !1744)
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #9, !dbg !1751
  %9 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %8) #9, !dbg !1752
  %10 = icmp eq i32 %9, 0, !dbg !1753
  br i1 %10, label %16, label %11, !dbg !1754

11:                                               ; preds = %5
  %12 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %7) #9, !dbg !1755
    #dbg_value(i32 %12, !1737, !DIExpression(), !1756)
    #dbg_value(ptr addrspace(271) poison, !1743, !DIExpression(), !1756)
  %13 = tail call i32 @BtlSuper_GetFlags(ptr noundef %7, i32 noundef %12) #9, !dbg !1757
  %14 = lshr i32 %13, 2, !dbg !1758
  %15 = and i32 %14, 1, !dbg !1759
  br label %16, !dbg !1760

16:                                               ; preds = %1, %5, %11
  %17 = phi i32 [ %15, %11 ], [ 0, %5 ], [ 0, %1 ], !dbg !1744
  ret i32 %17, !dbg !1761
}

; Function Attrs: noimplicitfloat
declare !dbg !1762 dso_local i32 @BtlSuper_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_TestOppSkillFlags(i32 noundef %0) local_unnamed_addr #0 !dbg !1763 {
    #dbg_value(i32 %0, !1765, !DIExpression(), !1771)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1772
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1773
    #dbg_value(ptr addrspace(271) %3, !1766, !DIExpression(), !1771)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1774
  br i1 %4, label %27, label %5, !dbg !1776

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !1777
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !1779
    #dbg_value(ptr addrspace(271) poison, !1767, !DIExpression(), !1771)
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #9, !dbg !1780
  %9 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %8) #9, !dbg !1782
  %10 = icmp eq i32 %9, 0, !dbg !1783
  br i1 %10, label %27, label %11, !dbg !1784

11:                                               ; preds = %5
  %12 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %7) #9, !dbg !1785
    #dbg_value(i32 %12, !1768, !DIExpression(), !1771)
  %13 = tail call i32 @BtlSuper_GetFlags(ptr noundef %7, i32 noundef %12) #9, !dbg !1787
    #dbg_value(i32 %13, !1769, !DIExpression(), !1771)
  %14 = tail call i32 @BtlSuper_GetType(ptr noundef %7, i32 noundef %12) #9, !dbg !1788
    #dbg_value(i32 %14, !1770, !DIExpression(), !1771)
  %15 = and i32 %13, 1, !dbg !1789
  %16 = icmp eq i32 %15, 0, !dbg !1791
  br i1 %16, label %17, label %27, !dbg !1792

17:                                               ; preds = %11
  %18 = and i32 %13, 2, !dbg !1793
  %19 = icmp eq i32 %18, 0, !dbg !1795
  br i1 %19, label %24, label %20, !dbg !1796

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3652, !dbg !1797
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !1797
  %23 = fcmp ogt float %22, 0x3FECCCCCC0000000, !dbg !1798
  br i1 %23, label %27, label %24, !dbg !1799

24:                                               ; preds = %20, %17
  %25 = icmp eq i32 %14, 1, !dbg !1800
  %26 = zext i1 %25 to i32, !dbg !1801
  br label %27, !dbg !1802

27:                                               ; preds = %1, %5, %20, %11, %24
  %28 = phi i32 [ 0, %5 ], [ 1, %11 ], [ %26, %24 ], [ 1, %20 ], [ 0, %1 ], !dbg !1771
  ret i32 %28, !dbg !1803
}

; Function Attrs: noimplicitfloat
declare !dbg !1804 dso_local i32 @BtlSuper_GetType(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetOppSkillClass(i32 noundef %0) local_unnamed_addr #0 !dbg !1805 {
    #dbg_value(i32 %0, !1807, !DIExpression(), !1810)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1811
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1812
    #dbg_value(ptr addrspace(271) %3, !1808, !DIExpression(), !1810)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1813
  br i1 %4, label %13, label %5, !dbg !1815

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !1816
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !1817
    #dbg_value(ptr addrspace(271) poison, !1809, !DIExpression(), !1810)
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #9, !dbg !1818
  %9 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %8) #9, !dbg !1820
  %10 = icmp eq i32 %9, 0, !dbg !1821
  br i1 %10, label %13, label %11, !dbg !1822

11:                                               ; preds = %5
  %12 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %7) #9, !dbg !1823
  br label %13, !dbg !1824

13:                                               ; preds = %5, %1, %11
  %14 = phi i32 [ -1, %1 ], [ %12, %11 ], [ -1, %5 ], !dbg !1810
  ret i32 %14, !dbg !1825
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetOppMoveKind(i32 noundef %0) local_unnamed_addr #0 !dbg !1826 {
    #dbg_value(i32 %0, !1828, !DIExpression(), !1834)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1835
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1836
    #dbg_value(ptr addrspace(271) %3, !1829, !DIExpression(), !1834)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1837
  br i1 %4, label %14, label %5, !dbg !1839

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !1840
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !1841
    #dbg_value(ptr addrspace(271) poison, !1830, !DIExpression(), !1834)
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #9, !dbg !1842
  %9 = add i32 %8, -259, !dbg !1844
  %10 = icmp ult i32 %9, -6, !dbg !1844
  br i1 %10, label %14, label %11, !dbg !1845

11:                                               ; preds = %5
  %12 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %7) #9, !dbg !1846
    #dbg_value(i32 %12, !1831, !DIExpression(), !1847)
    #dbg_value(ptr addrspace(271) poison, !1833, !DIExpression(), !1847)
  %13 = tail call i32 @BtlSkill_GetUnk9E(ptr noundef %7, i32 noundef %12) #9, !dbg !1848
  br label %14, !dbg !1849

14:                                               ; preds = %5, %1, %11
  %15 = phi i32 [ %13, %11 ], [ -1, %1 ], [ -1, %5 ], !dbg !1834
  ret i32 %15, !dbg !1850
}

; Function Attrs: noimplicitfloat
declare !dbg !1851 dso_local i32 @BtlSkill_GetUnk9E(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetClashCountB(i32 noundef %0) local_unnamed_addr #0 !dbg !1852 {
    #dbg_value(i32 %0, !1854, !DIExpression(), !1856)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1857
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1858
    #dbg_value(ptr addrspace(271) %3, !1855, !DIExpression(), !1856)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1859
  br i1 %4, label %8, label %5, !dbg !1861

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3664, !dbg !1862
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1864
  br label %8, !dbg !1865

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !1856
  ret i32 %9, !dbg !1866
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetClashCountA(i32 noundef %0) local_unnamed_addr #0 !dbg !1867 {
    #dbg_value(i32 %0, !1869, !DIExpression(), !1871)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1872
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1873
    #dbg_value(ptr addrspace(271) %3, !1870, !DIExpression(), !1871)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1874
  br i1 %4, label %8, label %5, !dbg !1876

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3660, !dbg !1877
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1879
  br label %8, !dbg !1880

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !1871
  ret i32 %9, !dbg !1881
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsMoveSlotActive(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1882 {
    #dbg_value(i32 %0, !1886, !DIExpression(), !1890)
    #dbg_value(i32 %1, !1887, !DIExpression(), !1890)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1891
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1892
    #dbg_value(ptr addrspace(271) %4, !1888, !DIExpression(), !1890)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1893
  %6 = icmp ugt i32 %1, 1
  %7 = or i1 %6, %5, !dbg !1895
  br i1 %7, label %24, label %8, !dbg !1895

8:                                                ; preds = %2
    #dbg_value(i32 %1, !1889, !DIExpression(), !1890)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3596, !dbg !1896
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1896
  %11 = icmp eq i32 %10, %1, !dbg !1898
  br i1 %11, label %12, label %20, !dbg !1899

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3584, !dbg !1900
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1900
  %15 = icmp sgt i32 %14, 0, !dbg !1903
  br i1 %15, label %24, label %16, !dbg !1904

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3588, !dbg !1905
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1905
  %19 = icmp sgt i32 %18, 0, !dbg !1907
  br i1 %19, label %24, label %20, !dbg !1908

20:                                               ; preds = %16, %8
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3640, !dbg !1909
  %22 = getelementptr inbounds nuw i32, ptr addrspace(271) %21, i32 %1, !dbg !1910
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1911
  br label %24, !dbg !1912

24:                                               ; preds = %16, %12, %2, %20
  %25 = phi i32 [ %23, %20 ], [ 0, %2 ], [ 1, %16 ], [ 1, %12 ], !dbg !1890
  ret i32 %25, !dbg !1913
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsMoveFlag100(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1914 {
    #dbg_value(i32 %0, !1916, !DIExpression(), !1919)
    #dbg_value(i32 %1, !1917, !DIExpression(), !1919)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1920
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1921
    #dbg_value(ptr addrspace(271) %4, !1918, !DIExpression(), !1919)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1922
  %6 = icmp ugt i32 %1, 1
  %7 = or i1 %6, %5, !dbg !1924
  br i1 %7, label %12, label %8, !dbg !1924

8:                                                ; preds = %2
  %9 = tail call i32 @BtlSkill_GetFlags(ptr noundef %3, i32 noundef %1) #9, !dbg !1925
  %10 = lshr i32 %9, 8, !dbg !1926
  %11 = and i32 %10, 1, !dbg !1927
  br label %12, !dbg !1928

12:                                               ; preds = %2, %8
  %13 = phi i32 [ %11, %8 ], [ 0, %2 ], !dbg !1919
  ret i32 %13, !dbg !1929
}

; Function Attrs: noimplicitfloat
declare !dbg !1930 dso_local i32 @BtlSkill_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetStunTimer(i32 noundef %0) local_unnamed_addr #0 !dbg !1931 {
    #dbg_value(i32 %0, !1933, !DIExpression(), !1935)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1936
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1937
    #dbg_value(ptr addrspace(271) %3, !1934, !DIExpression(), !1935)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1938
  br i1 %4, label %8, label %5, !dbg !1940

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4064, !dbg !1941
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1943
  br label %8, !dbg !1944

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !1935
  ret i32 %9, !dbg !1945
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 137) i32 @BtlCharApi_GetPromptButtons(i32 noundef %0) local_unnamed_addr #0 !dbg !1946 {
    #dbg_value(i32 %0, !1948, !DIExpression(), !1962)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1963
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1964
    #dbg_value(ptr addrspace(271) %3, !1949, !DIExpression(), !1962)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1965
  br i1 %4, label %28, label %5, !dbg !1967

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5524, !dbg !1968
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1968
  %8 = icmp slt i32 %7, 2, !dbg !1970
  br i1 %8, label %28, label %9, !dbg !1971

9:                                                ; preds = %5
  %10 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1972
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52, !dbg !1973
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1973
  %13 = tail call i32 @BtlSuper_GetPromptRowIndex(ptr noundef %2, i32 noundef %7) #9, !dbg !1974
  %14 = getelementptr inbounds %struct.BtlCapiBPrompt, ptr addrspace(271) %12, i32 %13, !dbg !1975
    #dbg_value(ptr addrspace(271) %14, !1950, !DIExpression(), !1962)
  %15 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 162) #9, !dbg !1976
  %16 = icmp eq i32 %15, 0, !dbg !1978
  br i1 %16, label %17, label %28, !dbg !1979

17:                                               ; preds = %9
  %18 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 163) #9, !dbg !1980
  %19 = icmp eq i32 %18, 0, !dbg !1982
  br i1 %19, label %20, label %28, !dbg !1983

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 2, !dbg !1984
  %22 = load i8, ptr addrspace(271) %21, align 1, !dbg !1985
  %23 = icmp ult i8 %22, 4, !dbg !1986
  br i1 %23, label %24, label %28, !dbg !1986

24:                                               ; preds = %20
  %25 = zext nneg i8 %22 to i64, !dbg !1986
  %26 = getelementptr inbounds nuw i32, ptr @switch.table.BtlCharApi_GetPromptButtons, i64 %25, !dbg !1986
  %27 = load i32, ptr %26, align 4, !dbg !1986
  br label %28, !dbg !1986

28:                                               ; preds = %20, %24, %17, %9, %5, %1
  %29 = phi i32 [ %27, %24 ], [ 0, %1 ], [ 0, %5 ], [ 0, %9 ], [ 4, %17 ], [ 0, %20 ], !dbg !1962
  ret i32 %29, !dbg !1987
}

; Function Attrs: noimplicitfloat
declare !dbg !1988 dso_local i32 @BtlSuper_GetPromptRowIndex(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetUnk1290(i32 noundef %0) local_unnamed_addr #0 !dbg !1989 {
    #dbg_value(i32 %0, !1991, !DIExpression(), !1993)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !1994
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1995
    #dbg_value(ptr addrspace(271) %3, !1992, !DIExpression(), !1993)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1996
  br i1 %4, label %11, label %5, !dbg !1998

5:                                                ; preds = %1
  %6 = tail call i32 @Battle_GetMode() #9, !dbg !1999
  %7 = icmp eq i32 %6, 1, !dbg !2002
  br i1 %7, label %8, label %11, !dbg !2003

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4752, !dbg !2004
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2005
  br label %11, !dbg !2006

11:                                               ; preds = %1, %5, %8
  %12 = phi i32 [ 0, %5 ], [ %10, %8 ], [ 0, %1 ], !dbg !1993
  ret i32 %12, !dbg !2007
}

; Function Attrs: noimplicitfloat
declare !dbg !2008 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsUnk106CLow(i32 noundef %0) local_unnamed_addr #0 !dbg !2011 {
    #dbg_value(i32 %0, !2013, !DIExpression(), !2015)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2016
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2017
    #dbg_value(ptr addrspace(271) %3, !2014, !DIExpression(), !2015)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2018
  br i1 %4, label %10, label %5, !dbg !2020

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4204, !dbg !2021
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2021
  %8 = icmp slt i32 %7, -29, !dbg !2023
  %9 = zext i1 %8 to i32, !dbg !2024
  br label %10, !dbg !2025

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !2015
  ret i32 %11, !dbg !2026
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 5) i32 @BtlCharApi_GetArmorBreakLevel(i32 noundef %0) local_unnamed_addr #0 !dbg !2027 {
    #dbg_value(i32 %0, !2029, !DIExpression(), !2034)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2035
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2036
    #dbg_value(ptr addrspace(271) %3, !2030, !DIExpression(), !2034)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2037
  br i1 %4, label %70, label %5, !dbg !2039

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !2040
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !2041
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2042
    #dbg_value(ptr addrspace(271) %8, !2031, !DIExpression(), !2034)
    #dbg_value(i32 0, !2032, !DIExpression(), !2034)
  %9 = tail call i32 @BtlParam_GetFlags(ptr noundef %7) #9, !dbg !2043
  %10 = lshr i32 %9, 2, !dbg !2045
  %11 = and i32 %10, 1, !dbg !2045
    #dbg_value(i32 %11, !2032, !DIExpression(), !2034)
  %12 = tail call i32 @BtlParam_GetFlags(ptr noundef %7) #9, !dbg !2046
  %13 = shl i32 %12, 28, !dbg !2048
  %14 = ashr i32 %13, 31, !dbg !2048
  %15 = add nsw i32 %14, %11, !dbg !2048
    #dbg_value(i32 %15, !2032, !DIExpression(), !2034)
  %16 = tail call i32 @BtlParam_GetFlags(ptr noundef %2) #9, !dbg !2049
  %17 = shl i32 %16, 29, !dbg !2051
  %18 = ashr i32 %17, 31, !dbg !2051
  %19 = add nsw i32 %15, %18, !dbg !2051
    #dbg_value(i32 %19, !2032, !DIExpression(), !2034)
  %20 = tail call i32 @BtlParam_GetFlags(ptr noundef %2) #9, !dbg !2052
  %21 = lshr i32 %20, 3, !dbg !2054
  %22 = and i32 %21, 1, !dbg !2054
  %23 = add nsw i32 %19, %22, !dbg !2054
    #dbg_value(i32 %23, !2032, !DIExpression(), !2034)
  %24 = tail call i32 @BtlAct_TestPoweredSkill(ptr noundef %7, i32 noundef 64) #9, !dbg !2055
  %25 = icmp ne i32 %24, 0, !dbg !2057
  %26 = zext i1 %25 to i32, !dbg !2058
  %27 = add nsw i32 %23, %26, !dbg !2058
    #dbg_value(i32 %27, !2032, !DIExpression(), !2034)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 3604, !dbg !2059
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !2059
  %30 = icmp sgt i32 %29, 0, !dbg !2060
  %31 = zext i1 %30 to i32, !dbg !2060
  %32 = add nsw i32 %27, %31, !dbg !2061
    #dbg_value(i32 %32, !2032, !DIExpression(), !2034)
  %33 = tail call i32 @BtlMember_HasAbility(ptr noundef %7, i32 noundef 70) #9, !dbg !2062
  %34 = icmp ne i32 %33, 0, !dbg !2064
  %35 = zext i1 %34 to i32, !dbg !2065
  %36 = add nsw i32 %32, %35, !dbg !2065
    #dbg_value(i32 %36, !2032, !DIExpression(), !2034)
  %37 = tail call i32 @BtlAct_TestPoweredSkill(ptr noundef %2, i32 noundef 256) #9, !dbg !2066
  %38 = icmp ne i32 %37, 0, !dbg !2068
  %39 = sext i1 %38 to i32, !dbg !2069
  %40 = add nsw i32 %36, %39, !dbg !2069
    #dbg_value(i32 %40, !2032, !DIExpression(), !2034)
  %41 = tail call i32 @BtlMember_HasAbility(ptr noundef %2, i32 noundef 71) #9, !dbg !2070
  %42 = icmp eq i32 %41, 0, !dbg !2072
  br i1 %42, label %45, label %43, !dbg !2073

43:                                               ; preds = %5
  %44 = add nsw i32 %40, -1, !dbg !2074
    #dbg_value(i32 %44, !2032, !DIExpression(), !2034)
  br label %53, !dbg !2076

45:                                               ; preds = %5
  %46 = tail call i32 @BtlMember_HasAbility(ptr noundef %2, i32 noundef 112) #9, !dbg !2077
  %47 = icmp eq i32 %46, 0, !dbg !2079
  br i1 %47, label %53, label %48, !dbg !2080

48:                                               ; preds = %45
  %49 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 6) #9, !dbg !2081
  %50 = icmp ne i32 %49, 0, !dbg !2084
  %51 = sext i1 %50 to i32, !dbg !2085
  %52 = add nsw i32 %40, %51, !dbg !2085
  br label %53, !dbg !2085

53:                                               ; preds = %48, %45, %43
  %54 = phi i32 [ %44, %43 ], [ %40, %45 ], [ %52, %48 ], !dbg !2034
    #dbg_value(i32 %54, !2032, !DIExpression(), !2034)
    #dbg_value(i32 0, !2033, !DIExpression(), !2034)
  %55 = tail call i32 @BtlAtk_GetUnk2COf(ptr noundef %2, i32 noundef 0) #9, !dbg !2086
  %56 = icmp sgt i32 %54, %55, !dbg !2090
  br i1 %56, label %57, label %70, !dbg !2091

57:                                               ; preds = %53
    #dbg_value(i32 1, !2033, !DIExpression(), !2034)
  %58 = tail call i32 @BtlAtk_GetUnk2COf(ptr noundef %2, i32 noundef 1) #9, !dbg !2086
  %59 = icmp sgt i32 %54, %58, !dbg !2092
  br i1 %59, label %60, label %70, !dbg !2093

60:                                               ; preds = %57
    #dbg_value(i32 2, !2033, !DIExpression(), !2034)
  %61 = tail call i32 @BtlAtk_GetUnk2COf(ptr noundef %2, i32 noundef 2) #9, !dbg !2086
  %62 = icmp sgt i32 %54, %61, !dbg !2094
  br i1 %62, label %63, label %70, !dbg !2095

63:                                               ; preds = %60
    #dbg_value(i32 3, !2033, !DIExpression(), !2034)
  %64 = tail call i32 @BtlAtk_GetUnk2COf(ptr noundef %2, i32 noundef 3) #9, !dbg !2086
  %65 = icmp sgt i32 %54, %64, !dbg !2096
  br i1 %65, label %66, label %70, !dbg !2097

66:                                               ; preds = %63
    #dbg_value(i32 4, !2033, !DIExpression(), !2034)
  %67 = tail call i32 @BtlAtk_GetUnk2COf(ptr noundef %2, i32 noundef 4) #9, !dbg !2086
  %68 = icmp sgt i32 %54, %67, !dbg !2098
  %69 = select i1 %68, i32 4, i32 3, !dbg !2099
  br label %70, !dbg !2099

70:                                               ; preds = %66, %53, %57, %60, %63, %1
  %71 = phi i32 [ %69, %66 ], [ 4, %1 ], [ 0, %53 ], [ 0, %57 ], [ 1, %60 ], [ 2, %63 ], !dbg !2034
  ret i32 %71, !dbg !2100
}

; Function Attrs: noimplicitfloat
declare !dbg !2101 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2102 dso_local i32 @BtlAct_TestPoweredSkill(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2105 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2106 dso_local i32 @BtlAtk_GetUnk2COf(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -128, 128) i32 @BtlCharApi_GetParamByte2(i32 noundef %0) local_unnamed_addr #0 !dbg !2107 {
    #dbg_value(i32 %0, !2109, !DIExpression(), !2111)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2112
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2113
    #dbg_value(ptr addrspace(271) %3, !2110, !DIExpression(), !2111)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2114
  br i1 %4, label %12, label %5, !dbg !2116

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #9, !dbg !2117
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 2332, !dbg !2119
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2119
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2, !dbg !2120
  %10 = load i8, ptr addrspace(271) %9, align 2, !dbg !2121
  %11 = sext i8 %10 to i32, !dbg !2122
  br label %12, !dbg !2123

12:                                               ; preds = %1, %5
  %13 = phi i32 [ %11, %5 ], [ 0, %1 ], !dbg !2111
  ret i32 %13, !dbg !2124
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetUnkE44B(i32 noundef %0) local_unnamed_addr #0 !dbg !2125 {
    #dbg_value(i32 %0, !2127, !DIExpression(), !2129)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2130
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2131
    #dbg_value(ptr addrspace(271) %3, !2128, !DIExpression(), !2129)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2132
  br i1 %4, label %8, label %5, !dbg !2134

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3652, !dbg !2135
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !2137
  br label %8, !dbg !2138

8:                                                ; preds = %1, %5
  %9 = phi float [ %7, %5 ], [ 0.000000e+00, %1 ], !dbg !2129
  ret float %9, !dbg !2139
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetUnkD74Diff(i32 noundef %0) local_unnamed_addr #0 !dbg !2140 {
    #dbg_value(i32 %0, !2142, !DIExpression(), !2144)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2145
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2146
    #dbg_value(ptr addrspace(271) %3, !2143, !DIExpression(), !2144)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2147
  br i1 %4, label %13, label %5, !dbg !2149

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3444, !dbg !2150
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2150
  %8 = icmp eq i32 %7, 0, !dbg !2153
  br i1 %8, label %13, label %9, !dbg !2154

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3440, !dbg !2155
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2155
  %12 = sub nsw i32 %7, %11, !dbg !2156
  br label %13, !dbg !2157

13:                                               ; preds = %1, %5, %9
  %14 = phi i32 [ -1, %5 ], [ %12, %9 ], [ 0, %1 ], !dbg !2144
  ret i32 %14, !dbg !2158
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsAnimFlag2800(i32 noundef %0) local_unnamed_addr #0 !dbg !2159 {
    #dbg_value(i32 %0, !2161, !DIExpression(), !2164)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2165
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2166
    #dbg_value(ptr addrspace(271) %3, !2162, !DIExpression(), !2164)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2167
  br i1 %4, label %14, label %5, !dbg !2169

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAnim_GetId(ptr noundef %2) #9, !dbg !2170
  %7 = tail call i32 @BtlAnim_GetFlags(i32 noundef %6) #9, !dbg !2172
    #dbg_value(i32 %7, !2163, !DIExpression(), !2164)
  %8 = and i32 %7, 10240, !dbg !2173
  %9 = icmp eq i32 %8, 0, !dbg !2175
  br i1 %9, label %14, label %10, !dbg !2176

10:                                               ; preds = %5
  %11 = lshr i32 %7, 15, !dbg !2177
  %12 = and i32 %11, 1, !dbg !2177
  %13 = xor i32 %12, 1, !dbg !2177
  br label %14, !dbg !2177

14:                                               ; preds = %1, %10, %5
  %15 = phi i32 [ %13, %10 ], [ 0, %5 ], [ 0, %1 ], !dbg !2164
  ret i32 %15, !dbg !2178
}

; Function Attrs: noimplicitfloat
declare !dbg !2179 dso_local i32 @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2180 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_TestPoseBit80(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2181 {
    #dbg_value(i32 %0, !2183, !DIExpression(), !2186)
    #dbg_value(i32 %1, !2184, !DIExpression(), !2186)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2187
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2188
    #dbg_value(ptr addrspace(271) %4, !2185, !DIExpression(), !2186)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2189
  br i1 %5, label %17, label %6, !dbg !2191

6:                                                ; preds = %2
  %7 = icmp eq i32 %1, 0, !dbg !2192
  br i1 %7, label %8, label %11, !dbg !2194

8:                                                ; preds = %6
  %9 = tail call i32 @BtlChar_IsStage4Or27() #9, !dbg !2195
  %10 = icmp eq i32 %9, 0, !dbg !2196
  br i1 %10, label %17, label %11, !dbg !2197

11:                                               ; preds = %8, %6
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #9, !dbg !2198
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 208, !dbg !2199
  %14 = load i8, ptr %13, align 4, !dbg !2199
  %15 = lshr i8 %14, 7, !dbg !2200
  %16 = zext nneg i8 %15 to i32, !dbg !2201
  br label %17, !dbg !2202

17:                                               ; preds = %8, %2, %11
  %18 = phi i32 [ 0, %2 ], [ %16, %11 ], [ 0, %8 ], !dbg !2186
  ret i32 %18, !dbg !2203
}

; Function Attrs: noimplicitfloat
declare !dbg !2204 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2205 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestFlag98(i32 noundef %0) local_unnamed_addr #0 !dbg !2209 {
    #dbg_value(i32 %0, !2211, !DIExpression(), !2213)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2214
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2215
    #dbg_value(ptr addrspace(271) %3, !2212, !DIExpression(), !2213)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2216
  br i1 %4, label %7, label %5, !dbg !2218

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 152) #9, !dbg !2219
  br label %7, !dbg !2221

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2213
  ret i32 %8, !dbg !2222
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestFlagBE(i32 noundef %0) local_unnamed_addr #0 !dbg !2223 {
    #dbg_value(i32 %0, !2225, !DIExpression(), !2227)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2228
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2229
    #dbg_value(ptr addrspace(271) %3, !2226, !DIExpression(), !2227)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2230
  br i1 %4, label %7, label %5, !dbg !2232

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 190) #9, !dbg !2233
  br label %7, !dbg !2235

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2227
  ret i32 %8, !dbg !2236
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetUnkE40(i32 noundef %0) local_unnamed_addr #0 !dbg !2237 {
    #dbg_value(i32 %0, !2239, !DIExpression(), !2241)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2242
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2243
    #dbg_value(ptr addrspace(271) %3, !2240, !DIExpression(), !2241)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2244
  br i1 %4, label %8, label %5, !dbg !2246

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3648, !dbg !2247
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2249
  br label %8, !dbg !2250

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !2241
  ret i32 %9, !dbg !2251
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetParamByte8F(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2252 {
    #dbg_value(i32 %0, !2254, !DIExpression(), !2257)
    #dbg_value(i32 %1, !2255, !DIExpression(), !2257)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #9, !dbg !2258
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2259
    #dbg_value(ptr addrspace(271) %4, !2256, !DIExpression(), !2257)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2260
  br i1 %5, label %8, label %6, !dbg !2262

6:                                                ; preds = %2
  %7 = tail call i32 @BtlParam_GetUnk8F(ptr noundef %3, i32 noundef %1) #9, !dbg !2263
  br label %8, !dbg !2265

8:                                                ; preds = %2, %6
  %9 = phi i32 [ %7, %6 ], [ 0, %2 ], !dbg !2257
  ret i32 %9, !dbg !2266
}

; Function Attrs: noimplicitfloat
declare !dbg !2267 dso_local i32 @BtlParam_GetUnk8F(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_StartEntrance(i32 noundef %0) local_unnamed_addr #0 !dbg !2268 {
    #dbg_value(i32 %0, !2270, !DIExpression(), !2272)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2273
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2274
    #dbg_value(ptr addrspace(271) %3, !2271, !DIExpression(), !2272)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2275
  br i1 %4, label %6, label %5, !dbg !2277

5:                                                ; preds = %1
  tail call void @BtlChar_SetFlag(ptr noundef %2, i32 noundef 239) #9, !dbg !2278
  br label %6, !dbg !2280

6:                                                ; preds = %5, %1
  ret void, !dbg !2281
}

; Function Attrs: noimplicitfloat
declare !dbg !2282 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_EndEntrance(i32 noundef %0) local_unnamed_addr #0 !dbg !2285 {
    #dbg_value(i32 %0, !2287, !DIExpression(), !2289)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2290
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2291
    #dbg_value(ptr addrspace(271) %3, !2288, !DIExpression(), !2289)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2292
  br i1 %4, label %6, label %5, !dbg !2294

5:                                                ; preds = %1
  tail call void @BtlChar_SetFlag(ptr noundef %2, i32 noundef 240) #9, !dbg !2295
  br label %6, !dbg !2297

6:                                                ; preds = %5, %1
  ret void, !dbg !2298
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_StartWinPose(i32 noundef %0) local_unnamed_addr #0 !dbg !2299 {
    #dbg_value(i32 %0, !2301, !DIExpression(), !2303)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2304
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2305
    #dbg_value(ptr addrspace(271) %3, !2302, !DIExpression(), !2303)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2306
  br i1 %4, label %6, label %5, !dbg !2308

5:                                                ; preds = %1
  tail call void @BtlChar_SetFlag(ptr noundef %2, i32 noundef 241) #9, !dbg !2309
  br label %6, !dbg !2311

6:                                                ; preds = %5, %1
  ret void, !dbg !2312
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_StartLosePose(i32 noundef %0) local_unnamed_addr #0 !dbg !2313 {
    #dbg_value(i32 %0, !2315, !DIExpression(), !2317)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2318
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2319
    #dbg_value(ptr addrspace(271) %3, !2316, !DIExpression(), !2317)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2320
  br i1 %4, label %6, label %5, !dbg !2322

5:                                                ; preds = %1
  tail call void @BtlChar_SetFlag(ptr noundef %2, i32 noundef 242) #9, !dbg !2323
  br label %6, !dbg !2325

6:                                                ; preds = %5, %1
  ret void, !dbg !2326
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_IsPoseReached(i32 noundef %0) local_unnamed_addr #0 !dbg !2327 {
    #dbg_value(i32 %0, !2329, !DIExpression(), !2331)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2332
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2333
    #dbg_value(ptr addrspace(271) %3, !2330, !DIExpression(), !2331)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2334
  br i1 %4, label %11, label %5, !dbg !2336

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAnim_GetId(ptr noundef %2) #9, !dbg !2337
  switch i32 %6, label %10 [
    i32 385, label %11
    i32 387, label %11
    i32 388, label %7
  ], !dbg !2338

7:                                                ; preds = %5
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 49) #9, !dbg !2339
  %9 = icmp eq i32 %8, 0, !dbg !2342
  br i1 %9, label %10, label %11, !dbg !2343

10:                                               ; preds = %7, %5
  br label %11, !dbg !2344

11:                                               ; preds = %7, %5, %5, %1, %10
  %12 = phi i32 [ 1, %5 ], [ 0, %10 ], [ 0, %1 ], [ 1, %5 ], [ 1, %7 ], !dbg !2331
  ret i32 %12, !dbg !2345
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_PlayMotion(i32 noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !2346 {
    #dbg_value(i32 %0, !2350, !DIExpression(), !2355)
    #dbg_value(i32 %1, !2351, !DIExpression(), !2355)
    #dbg_value(i32 %2, !2352, !DIExpression(), !2355)
    #dbg_value(float %3, !2353, !DIExpression(), !2355)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2356
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2357
    #dbg_value(ptr addrspace(271) %6, !2354, !DIExpression(), !2355)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2358
  br i1 %7, label %16, label %8, !dbg !2360

8:                                                ; preds = %4
  %9 = tail call i32 @Port_StoryActive() #9, !dbg !2361
  %10 = icmp eq i32 %9, 0, !dbg !2365
  br i1 %10, label %12, label %11, !dbg !2366

11:                                               ; preds = %8
  tail call void @BtlChar_ClearFlag(ptr noundef %5, i32 noundef 251) #9, !dbg !2367
  br label %12, !dbg !2367

12:                                               ; preds = %11, %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5456, !dbg !2368
  store i32 %1, ptr addrspace(271) %13, align 4, !dbg !2369
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5460, !dbg !2370
  store float %3, ptr addrspace(271) %14, align 4, !dbg !2371
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5464, !dbg !2372
  store i32 %2, ptr addrspace(271) %15, align 4, !dbg !2373
  tail call void @BtlChar_SetHeldFlag(ptr noundef %5, i32 noundef 250) #9, !dbg !2374
  br label %16, !dbg !2375

16:                                               ; preds = %12, %4
  ret void, !dbg !2376
}

; Function Attrs: noimplicitfloat
declare !dbg !2377 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2380 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2381 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_SetPos(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2382 {
    #dbg_value(i32 %0, !2384, !DIExpression(), !2400)
    #dbg_value(ptr %1, !2385, !DIExpression(), !2400)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2401
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2402
    #dbg_value(ptr addrspace(271) %4, !2386, !DIExpression(), !2400)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2403
  br i1 %5, label %29, label %6, !dbg !2404

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5472, !dbg !2405
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2406
  tail call void @Vec4_Copy(ptr noundef %8, ptr noundef %1) #9, !dbg !2407
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 252) #9, !dbg !2408
  %9 = tail call i32 @Port_StoryActive() #9, !dbg !2409
  %10 = icmp eq i32 %9, 0, !dbg !2410
  br i1 %10, label %29, label %11, !dbg !2411

11:                                               ; preds = %6
  %12 = tail call i32 @Port_StoryChapter() #9, !dbg !2412
  %13 = icmp eq i32 %12, 6, !dbg !2413
  br i1 %13, label %20, label %14, !dbg !2414

14:                                               ; preds = %11
  %15 = tail call i32 @Port_StoryGroundedBody(i32 noundef %0) #9, !dbg !2415
  %16 = icmp eq i32 %15, 0, !dbg !2416
  br i1 %16, label %17, label %20, !dbg !2417

17:                                               ; preds = %14
  %18 = tail call i32 @Port_StorySceneOwns(i32 noundef %0) #9, !dbg !2418
  %19 = icmp eq i32 %18, 0, !dbg !2419
  br i1 %19, label %25, label %20, !dbg !2420

20:                                               ; preds = %17, %14, %11
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2421
    #dbg_value(ptr addrspace(271) %21, !2387, !DIExpression(), !2422)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 60, !dbg !2423
  store float 0.000000e+00, ptr addrspace(271) %22, align 4, !dbg !2424
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !2425
  store float 0.000000e+00, ptr addrspace(271) %23, align 4, !dbg !2426
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !2427
  store float 0.000000e+00, ptr addrspace(271) %24, align 4, !dbg !2428
  store float 0.000000e+00, ptr addrspace(271) %21, align 4, !dbg !2429
  br label %25, !dbg !2430

25:                                               ; preds = %20, %17
  %26 = tail call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef %1) #9, !dbg !2431
    #dbg_value(i32 %26, !2395, !DIExpression(), !2432)
  %27 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #9, !dbg !2433
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16, !dbg !2434
    #dbg_value(ptr %28, !2397, !DIExpression(), !2432)
    #dbg_value(ptr %1, !2398, !DIExpression(), !2432)
    #dbg_value(ptr addrspace(271) %4, !2399, !DIExpression(), !2432)
  tail call void @BtlChar_Place(ptr noundef %3, ptr noundef %1, ptr noundef nonnull %28, i32 noundef %26) #9, !dbg !2435
  tail call void @BtlChar_ClearSnapshots(ptr noundef %3) #9, !dbg !2436
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 252) #9, !dbg !2438
  br label %29, !dbg !2439

29:                                               ; preds = %6, %25, %2
  ret void, !dbg !2440
}

; Function Attrs: noimplicitfloat
declare !dbg !2441 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2442 dso_local i32 @Port_StoryChapter() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2443 dso_local i32 @Port_StoryGroundedBody(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2446 dso_local i32 @Port_StorySceneOwns(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2447 dso_local i32 @BtlStage_FindZoneNear(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2450 dso_local void @BtlChar_Place(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2454 dso_local void @BtlChar_ClearSnapshots(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_GetPos(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2457 {
    #dbg_value(i32 %0, !2459, !DIExpression(), !2467)
    #dbg_value(ptr %1, !2460, !DIExpression(), !2467)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2468
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2469
    #dbg_value(ptr addrspace(271) %4, !2461, !DIExpression(), !2467)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2470
  br i1 %5, label %8, label %6, !dbg !2471

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #9, !dbg !2472
    #dbg_value(ptr %7, !2462, !DIExpression(), !2473)
    #dbg_value(ptr %1, !2466, !DIExpression(), !2473)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %7) #9, !dbg !2474
  br label %8, !dbg !2475

8:                                                ; preds = %6, %2
  ret void, !dbg !2476
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_SetRot(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2477 {
    #dbg_value(i32 %0, !2479, !DIExpression(), !2493)
    #dbg_value(ptr %1, !2480, !DIExpression(), !2493)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2494
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2495
    #dbg_value(ptr addrspace(271) %4, !2481, !DIExpression(), !2493)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2496
  br i1 %5, label %14, label %6, !dbg !2497

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5488, !dbg !2498
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2499
  tail call void @Vec4_Copy(ptr noundef %8, ptr noundef %1) #9, !dbg !2500
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 253) #9, !dbg !2501
  %9 = tail call i32 @Port_StoryActive() #9, !dbg !2502
  %10 = icmp eq i32 %9, 0, !dbg !2503
  br i1 %10, label %14, label %11, !dbg !2504

11:                                               ; preds = %6
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #9, !dbg !2505
    #dbg_value(ptr addrspace(271) poison, !2482, !DIExpression(), !2506)
  %13 = tail call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef %12) #9, !dbg !2507
    #dbg_value(i32 %13, !2488, !DIExpression(), !2508)
    #dbg_value(ptr %1, !2490, !DIExpression(), !2508)
    #dbg_value(ptr addrspace(271) poison, !2491, !DIExpression(), !2508)
    #dbg_value(ptr addrspace(271) %4, !2492, !DIExpression(), !2508)
  tail call void @BtlChar_Place(ptr noundef %3, ptr noundef %12, ptr noundef %1, i32 noundef %13) #9, !dbg !2509
  tail call void @BtlChar_ClearSnapshots(ptr noundef %3) #9, !dbg !2510
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 253) #9, !dbg !2512
  br label %14, !dbg !2513

14:                                               ; preds = %6, %11, %2
  ret void, !dbg !2514
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_GetRot(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2515 {
    #dbg_value(i32 %0, !2517, !DIExpression(), !2525)
    #dbg_value(ptr %1, !2518, !DIExpression(), !2525)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2526
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2527
    #dbg_value(ptr addrspace(271) %4, !2519, !DIExpression(), !2525)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2528
  br i1 %5, label %9, label %6, !dbg !2529

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #9, !dbg !2530
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !2531
    #dbg_value(ptr %8, !2520, !DIExpression(), !2532)
    #dbg_value(ptr %1, !2524, !DIExpression(), !2532)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %8) #9, !dbg !2533
  br label %9, !dbg !2534

9:                                                ; preds = %6, %2
  ret void, !dbg !2535
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCtrl_GetActiveMember(i32 noundef %0) local_unnamed_addr #0 !dbg !2536 {
    #dbg_value(i32 %0, !2538, !DIExpression(), !2540)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2541
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2542
    #dbg_value(ptr addrspace(271) %3, !2539, !DIExpression(), !2540)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2543
  br i1 %4, label %7, label %5, !dbg !2545

5:                                                ; preds = %1
  %6 = tail call i32 @BtlMember_GetActiveIndex(ptr noundef %2) #9, !dbg !2546
  br label %7, !dbg !2548

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2540
  ret i32 %8, !dbg !2549
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_IsAction4(i32 noundef %0) local_unnamed_addr #0 !dbg !2550 {
    #dbg_value(i32 %0, !2552, !DIExpression(), !2554)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2555
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2556
    #dbg_value(ptr addrspace(271) %3, !2553, !DIExpression(), !2554)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2557
  br i1 %4, label %9, label %5, !dbg !2559

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #9, !dbg !2560
  %7 = icmp eq i32 %6, 4, !dbg !2562
  %8 = zext i1 %7 to i32, !dbg !2563
  br label %9, !dbg !2564

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !2554
  ret i32 %10, !dbg !2565
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_IsMotionPlaying(i32 noundef %0) local_unnamed_addr #0 !dbg !2566 {
    #dbg_value(i32 %0, !2568, !DIExpression(), !2570)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2571
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2572
    #dbg_value(ptr addrspace(271) %3, !2569, !DIExpression(), !2570)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2573
  br i1 %4, label %13, label %5, !dbg !2575

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5464, !dbg !2576
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2576
  %8 = icmp eq i32 %7, 1, !dbg !2579
  br i1 %8, label %13, label %9, !dbg !2580

9:                                                ; preds = %5
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 49) #9, !dbg !2581
  %11 = icmp eq i32 %10, 0, !dbg !2582
  %12 = zext i1 %11 to i32, !dbg !2583
  br label %13, !dbg !2584

13:                                               ; preds = %1, %5, %9
  %14 = phi i32 [ 1, %5 ], [ %12, %9 ], [ 0, %1 ], !dbg !2570
  ret i32 %14, !dbg !2585
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_StopMotion(i32 noundef %0) local_unnamed_addr #0 !dbg !2586 {
    #dbg_value(i32 %0, !2588, !DIExpression(), !2590)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2591
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2592
    #dbg_value(ptr addrspace(271) %3, !2589, !DIExpression(), !2590)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2593
  br i1 %4, label %6, label %5, !dbg !2595

5:                                                ; preds = %1
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 250) #9, !dbg !2596
  tail call void @BtlChar_SetFlag(ptr noundef %2, i32 noundef 251) #9, !dbg !2598
  br label %6, !dbg !2599

6:                                                ; preds = %5, %1
  ret void, !dbg !2600
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_SetAuraOn(i32 noundef %0) local_unnamed_addr #0 !dbg !2601 {
    #dbg_value(i32 %0, !2603, !DIExpression(), !2605)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2606
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2607
    #dbg_value(ptr addrspace(271) %3, !2604, !DIExpression(), !2605)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2608
  br i1 %4, label %6, label %5, !dbg !2610

5:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 254) #9, !dbg !2611
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 255) #9, !dbg !2613
  br label %6, !dbg !2614

6:                                                ; preds = %5, %1
  ret void, !dbg !2615
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_SetAuraOff(i32 noundef %0) local_unnamed_addr #0 !dbg !2616 {
    #dbg_value(i32 %0, !2618, !DIExpression(), !2620)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2621
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2622
    #dbg_value(ptr addrspace(271) %3, !2619, !DIExpression(), !2620)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2623
  br i1 %4, label %6, label %5, !dbg !2625

5:                                                ; preds = %1
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 254) #9, !dbg !2626
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 255) #9, !dbg !2628
  br label %6, !dbg !2629

6:                                                ; preds = %5, %1
  ret void, !dbg !2630
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCtrl_SetChargeFx(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2631 {
    #dbg_value(i32 %0, !2633, !DIExpression(), !2636)
    #dbg_value(i32 %1, !2634, !DIExpression(), !2636)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2637
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2638
    #dbg_value(ptr addrspace(271) %4, !2635, !DIExpression(), !2636)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2639
  br i1 %5, label %10, label %6, !dbg !2641

6:                                                ; preds = %2
  %7 = icmp eq i32 %1, 0, !dbg !2642
  br i1 %7, label %9, label %8, !dbg !2645

8:                                                ; preds = %6
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 257) #9, !dbg !2646
  br label %10, !dbg !2648

9:                                                ; preds = %6
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 257) #9, !dbg !2649
  br label %10

10:                                               ; preds = %8, %9, %2
  ret i32 undef, !dbg !2651
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_BurstChargeFx(i32 noundef %0) local_unnamed_addr #0 !dbg !2652 {
    #dbg_value(i32 %0, !2654, !DIExpression(), !2656)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2657
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2658
    #dbg_value(ptr addrspace(271) %3, !2655, !DIExpression(), !2656)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2659
  br i1 %4, label %6, label %5, !dbg !2661

5:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 258) #9, !dbg !2662
  br label %6, !dbg !2664

6:                                                ; preds = %5, %1
  ret void, !dbg !2665
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_ClearHidden(i32 noundef %0) local_unnamed_addr #0 !dbg !2666 {
    #dbg_value(i32 %0, !2668, !DIExpression(), !2670)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2671
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2672
    #dbg_value(ptr addrspace(271) %3, !2669, !DIExpression(), !2670)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2673
  br i1 %4, label %6, label %5, !dbg !2675

5:                                                ; preds = %1
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 256) #9, !dbg !2676
  br label %6, !dbg !2678

6:                                                ; preds = %5, %1
  ret void, !dbg !2679
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_SetHidden(i32 noundef %0) local_unnamed_addr #0 !dbg !2680 {
    #dbg_value(i32 %0, !2682, !DIExpression(), !2684)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2685
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2686
    #dbg_value(ptr addrspace(271) %3, !2683, !DIExpression(), !2684)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2687
  br i1 %4, label %6, label %5, !dbg !2689

5:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 256) #9, !dbg !2690
  br label %6, !dbg !2692

6:                                                ; preds = %5, %1
  ret void, !dbg !2693
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_ReloadMemberBonus(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2694 {
    #dbg_value(i32 %0, !2698, !DIExpression(), !2701)
    #dbg_value(i32 %1, !2699, !DIExpression(), !2701)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2702
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2703
    #dbg_value(ptr addrspace(271) %4, !2700, !DIExpression(), !2701)
  %5 = icmp ne ptr addrspace(271) %4, null, !dbg !2704
  %6 = icmp ult i32 %1, 5
  %7 = and i1 %6, %5, !dbg !2706
  br i1 %7, label %8, label %10, !dbg !2706

8:                                                ; preds = %2
  %9 = add nuw nsw i32 %1, 259, !dbg !2707
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef %9) #9, !dbg !2709
  br label %10, !dbg !2710

10:                                               ; preds = %8, %2
  ret void, !dbg !2711
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_ReloadMemberAbilities(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2712 {
    #dbg_value(i32 %0, !2714, !DIExpression(), !2717)
    #dbg_value(i32 %1, !2715, !DIExpression(), !2717)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2718
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2719
    #dbg_value(ptr addrspace(271) %4, !2716, !DIExpression(), !2717)
  %5 = icmp ne ptr addrspace(271) %4, null, !dbg !2720
  %6 = icmp ult i32 %1, 5
  %7 = and i1 %6, %5, !dbg !2722
  br i1 %7, label %8, label %10, !dbg !2722

8:                                                ; preds = %2
  %9 = or disjoint i32 %1, 264, !dbg !2723
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef %9) #9, !dbg !2725
  br label %10, !dbg !2726

10:                                               ; preds = %8, %2
  ret void, !dbg !2727
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_SetFlag10D(i32 noundef %0) local_unnamed_addr #0 !dbg !2728 {
    #dbg_value(i32 %0, !2730, !DIExpression(), !2732)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2733
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2734
    #dbg_value(ptr addrspace(271) %3, !2731, !DIExpression(), !2732)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2735
  br i1 %4, label %6, label %5, !dbg !2737

5:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 269) #9, !dbg !2738
  br label %6, !dbg !2740

6:                                                ; preds = %5, %1
  ret void, !dbg !2741
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_ClearFlag10D(i32 noundef %0) local_unnamed_addr #0 !dbg !2742 {
    #dbg_value(i32 %0, !2744, !DIExpression(), !2746)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2747
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2748
    #dbg_value(ptr addrspace(271) %3, !2745, !DIExpression(), !2746)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2749
  br i1 %4, label %6, label %5, !dbg !2751

5:                                                ; preds = %1
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 269) #9, !dbg !2752
  br label %6, !dbg !2754

6:                                                ; preds = %5, %1
  ret void, !dbg !2755
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCtrl_AddHp(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !2756 {
    #dbg_value(i32 %0, !2760, !DIExpression(), !2766)
    #dbg_value(i32 %1, !2761, !DIExpression(), !2766)
    #dbg_value(float %2, !2762, !DIExpression(), !2766)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2767
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2768
    #dbg_value(ptr addrspace(271) %5, !2763, !DIExpression(), !2766)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2769
  br i1 %6, label %29, label %7, !dbg !2771

7:                                                ; preds = %3
  %8 = tail call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %1) #9, !dbg !2772
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2774
    #dbg_value(ptr addrspace(271) %9, !2764, !DIExpression(), !2766)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !2775
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2775
  %12 = sitofp i32 %11 to float, !dbg !2776
  %13 = fmul float %2, %12, !dbg !2777
  %14 = fmul float %13, 0x3F847AE140000000, !dbg !2778
  %15 = fptosi float %14 to i32, !dbg !2779
    #dbg_value(i32 %15, !2765, !DIExpression(), !2766)
  %16 = tail call i32 @BtlMember_GetActiveIndex(ptr noundef %4) #9, !dbg !2780
  %17 = icmp eq i32 %1, %16, !dbg !2782
  br i1 %17, label %18, label %24, !dbg !2783

18:                                               ; preds = %7
  %19 = icmp sgt i32 %15, -1, !dbg !2784
  br i1 %19, label %20, label %21, !dbg !2787

20:                                               ; preds = %18
  tail call void @BtlMember_AddHealth(ptr noundef %4, i32 noundef %15) #9, !dbg !2788
  br label %29, !dbg !2790

21:                                               ; preds = %18
  %22 = sub nsw i32 0, %15, !dbg !2791
  %23 = tail call i32 @BtlMember_Damage(ptr noundef %4, i32 noundef %22, i32 noundef 1067) #9, !dbg !2793
  br label %29

24:                                               ; preds = %7
  %25 = load i32, ptr addrspace(271) %9, align 4, !dbg !2794
  %26 = add nsw i32 %25, %15, !dbg !2796
  %27 = load i32, ptr addrspace(271) %10, align 4, !dbg !2797
  %28 = tail call i32 @BtlUtil_Clamp(i32 noundef %26, i32 noundef 0, i32 noundef %27) #9, !dbg !2798
  store i32 %28, ptr addrspace(271) %9, align 4, !dbg !2799
  br label %29

29:                                               ; preds = %24, %21, %20, %3
  ret i32 undef, !dbg !2800
}

; Function Attrs: noimplicitfloat
declare !dbg !2801 dso_local void @BtlMember_AddHealth(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2802 dso_local i32 @BtlMember_Damage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2803 dso_local i32 @BtlUtil_Clamp(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_RaiseHp(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !2804 {
    #dbg_value(i32 %0, !2808, !DIExpression(), !2815)
    #dbg_value(i32 %1, !2809, !DIExpression(), !2815)
    #dbg_value(float %2, !2810, !DIExpression(), !2815)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2816
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2817
    #dbg_value(ptr addrspace(271) %5, !2811, !DIExpression(), !2815)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2818
  br i1 %6, label %21, label %7, !dbg !2820

7:                                                ; preds = %3
  %8 = tail call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %1) #9, !dbg !2821
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2823
    #dbg_value(ptr addrspace(271) %9, !2812, !DIExpression(), !2815)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !2824
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2825
    #dbg_value(i32 %11, !2814, !DIExpression(), !2815)
  %12 = sitofp i32 %11 to float, !dbg !2826
  %13 = fmul float %2, %12, !dbg !2827
  %14 = fmul float %13, 0x3F847AE140000000, !dbg !2828
  %15 = fptosi float %14 to i32, !dbg !2829
    #dbg_value(i32 %15, !2813, !DIExpression(), !2815)
  %16 = fcmp ogt float %2, 0.000000e+00
  %17 = tail call i32 @llvm.smax.i32(i32 %15, i32 1), !dbg !2830
  %18 = select i1 %16, i32 %17, i32 %15, !dbg !2830
    #dbg_value(i32 %18, !2813, !DIExpression(), !2815)
  %19 = load i32, ptr addrspace(271) %9, align 4, !dbg !2832
  %20 = tail call i32 @BtlUtil_Clamp(i32 noundef %18, i32 noundef %19, i32 noundef %11) #9, !dbg !2833
  store i32 %20, ptr addrspace(271) %9, align 4, !dbg !2834
  br label %21, !dbg !2835

21:                                               ; preds = %7, %3
  ret void, !dbg !2836
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_LowerHp(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !2837 {
    #dbg_value(i32 %0, !2839, !DIExpression(), !2845)
    #dbg_value(i32 %1, !2840, !DIExpression(), !2845)
    #dbg_value(float %2, !2841, !DIExpression(), !2845)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2846
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2847
    #dbg_value(ptr addrspace(271) %5, !2842, !DIExpression(), !2845)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2848
  br i1 %6, label %21, label %7, !dbg !2850

7:                                                ; preds = %3
  %8 = tail call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %1) #9, !dbg !2851
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2853
    #dbg_value(ptr addrspace(271) %9, !2843, !DIExpression(), !2845)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !2854
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2854
  %12 = sitofp i32 %11 to float, !dbg !2855
  %13 = fmul float %2, %12, !dbg !2856
  %14 = fmul float %13, 0x3F847AE140000000, !dbg !2857
  %15 = fptosi float %14 to i32, !dbg !2858
    #dbg_value(i32 %15, !2844, !DIExpression(), !2845)
  %16 = fcmp ogt float %2, 0.000000e+00
  %17 = tail call i32 @llvm.smax.i32(i32 %15, i32 1), !dbg !2859
  %18 = select i1 %16, i32 %17, i32 %15, !dbg !2859
    #dbg_value(i32 %18, !2844, !DIExpression(), !2845)
  %19 = load i32, ptr addrspace(271) %9, align 4, !dbg !2861
  %20 = tail call i32 @BtlUtil_Clamp(i32 noundef %18, i32 noundef 0, i32 noundef %19) #9, !dbg !2862
  store i32 %20, ptr addrspace(271) %9, align 4, !dbg !2863
  br label %21, !dbg !2864

21:                                               ; preds = %7, %3
  ret void, !dbg !2865
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCtrl_AddKi(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2866 {
    #dbg_value(i32 %0, !2868, !DIExpression(), !2874)
    #dbg_value(i32 %1, !2869, !DIExpression(), !2874)
    #dbg_value(i32 %2, !2870, !DIExpression(), !2874)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2875
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2876
    #dbg_value(ptr addrspace(271) %5, !2871, !DIExpression(), !2874)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2877
  br i1 %6, label %26, label %7, !dbg !2879

7:                                                ; preds = %3
  %8 = tail call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %1) #9, !dbg !2880
    #dbg_value(ptr addrspace(271) poison, !2872, !DIExpression(), !2874)
  %9 = mul nsw i32 %2, 20000, !dbg !2882
    #dbg_value(i32 %9, !2873, !DIExpression(), !2874)
  %10 = tail call i32 @BtlMember_GetActiveIndex(ptr noundef %4) #9, !dbg !2883
  %11 = icmp eq i32 %1, %10, !dbg !2885
  br i1 %11, label %12, label %18, !dbg !2886

12:                                               ; preds = %7
  %13 = icmp sgt i32 %2, -1, !dbg !2887
  br i1 %13, label %14, label %15, !dbg !2890

14:                                               ; preds = %12
  tail call void @BtlMember_AddKi(ptr noundef %4, i32 noundef %9) #9, !dbg !2891
  br label %26, !dbg !2893

15:                                               ; preds = %12
  %16 = sub nsw i32 0, %9, !dbg !2894
  %17 = tail call i32 @BtlMember_DrainKi(ptr noundef %4, i32 noundef %16) #9, !dbg !2896
  br label %26

18:                                               ; preds = %7
  %19 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2897
    #dbg_value(ptr addrspace(271) %19, !2872, !DIExpression(), !2874)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !2898
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2898
  %22 = add nsw i32 %21, %9, !dbg !2900
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !2901
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2901
  %25 = tail call i32 @BtlUtil_Clamp(i32 noundef %22, i32 noundef 0, i32 noundef %24) #9, !dbg !2902
  store i32 %25, ptr addrspace(271) %20, align 4, !dbg !2903
  br label %26

26:                                               ; preds = %18, %15, %14, %3
  ret i32 undef, !dbg !2904
}

; Function Attrs: noimplicitfloat
declare !dbg !2905 dso_local void @BtlMember_AddKi(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2906 dso_local i32 @BtlMember_DrainKi(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_RaiseKi(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2907 {
    #dbg_value(i32 %0, !2911, !DIExpression(), !2916)
    #dbg_value(i32 %1, !2912, !DIExpression(), !2916)
    #dbg_value(i32 %2, !2913, !DIExpression(), !2916)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2917
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2918
    #dbg_value(ptr addrspace(271) %5, !2914, !DIExpression(), !2916)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2919
  br i1 %6, label %16, label %7, !dbg !2921

7:                                                ; preds = %3
  %8 = tail call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %1) #9, !dbg !2922
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2924
    #dbg_value(ptr addrspace(271) %9, !2915, !DIExpression(), !2916)
  %10 = mul nsw i32 %2, 20000, !dbg !2925
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2926
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2926
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !2927
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2927
  %15 = tail call i32 @BtlUtil_Clamp(i32 noundef %10, i32 noundef %12, i32 noundef %14) #9, !dbg !2928
  store i32 %15, ptr addrspace(271) %11, align 4, !dbg !2929
  br label %16, !dbg !2930

16:                                               ; preds = %7, %3
  ret void, !dbg !2931
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_LowerKi(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2932 {
    #dbg_value(i32 %0, !2934, !DIExpression(), !2939)
    #dbg_value(i32 %1, !2935, !DIExpression(), !2939)
    #dbg_value(i32 %2, !2936, !DIExpression(), !2939)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2940
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2941
    #dbg_value(ptr addrspace(271) %5, !2937, !DIExpression(), !2939)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2942
  br i1 %6, label %14, label %7, !dbg !2944

7:                                                ; preds = %3
  %8 = tail call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %1) #9, !dbg !2945
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2947
    #dbg_value(ptr addrspace(271) %9, !2938, !DIExpression(), !2939)
  %10 = mul nsw i32 %2, 20000, !dbg !2948
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2949
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2949
  %13 = tail call i32 @BtlUtil_Clamp(i32 noundef %10, i32 noundef 0, i32 noundef %12) #9, !dbg !2950
  store i32 %13, ptr addrspace(271) %11, align 4, !dbg !2951
  br label %14, !dbg !2952

14:                                               ; preds = %7, %3
  ret void, !dbg !2953
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCtrl_AddBlast(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2954 {
    #dbg_value(i32 %0, !2956, !DIExpression(), !2962)
    #dbg_value(i32 %1, !2957, !DIExpression(), !2962)
    #dbg_value(i32 %2, !2958, !DIExpression(), !2962)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !2963
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2964
    #dbg_value(ptr addrspace(271) %5, !2959, !DIExpression(), !2962)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2965
  br i1 %6, label %25, label %7, !dbg !2967

7:                                                ; preds = %3
  %8 = tail call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %1) #9, !dbg !2968
    #dbg_value(ptr addrspace(271) poison, !2960, !DIExpression(), !2962)
  %9 = mul nsw i32 %2, 100000, !dbg !2970
    #dbg_value(i32 %9, !2961, !DIExpression(), !2962)
  %10 = tail call i32 @BtlMember_GetActiveIndex(ptr noundef %4) #9, !dbg !2971
  %11 = icmp eq i32 %1, %10, !dbg !2973
  br i1 %11, label %12, label %17, !dbg !2974

12:                                               ; preds = %7
  %13 = icmp sgt i32 %2, -1, !dbg !2975
  br i1 %13, label %14, label %15, !dbg !2978

14:                                               ; preds = %12
  tail call void @BtlMember_AddBlast(ptr noundef %4, i32 noundef %9) #9, !dbg !2979
  br label %25, !dbg !2981

15:                                               ; preds = %12
  %16 = sub nsw i32 0, %9, !dbg !2982
  tail call void @BtlMember_SubBlast(ptr noundef %4, i32 noundef %16) #9, !dbg !2984
  br label %25

17:                                               ; preds = %7
  %18 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2985
    #dbg_value(ptr addrspace(271) %18, !2960, !DIExpression(), !2962)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 20, !dbg !2986
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2986
  %21 = add nsw i32 %20, %9, !dbg !2988
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !2989
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2989
  %24 = tail call i32 @BtlUtil_Clamp(i32 noundef %21, i32 noundef 0, i32 noundef %23) #9, !dbg !2990
  store i32 %24, ptr addrspace(271) %19, align 4, !dbg !2991
  br label %25

25:                                               ; preds = %17, %15, %14, %3
  ret i32 undef, !dbg !2992
}

; Function Attrs: noimplicitfloat
declare !dbg !2993 dso_local void @BtlMember_AddBlast(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2994 dso_local void @BtlMember_SubBlast(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_RaiseBlast(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2995 {
    #dbg_value(i32 %0, !2997, !DIExpression(), !3002)
    #dbg_value(i32 %1, !2998, !DIExpression(), !3002)
    #dbg_value(i32 %2, !2999, !DIExpression(), !3002)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3003
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3004
    #dbg_value(ptr addrspace(271) %5, !3000, !DIExpression(), !3002)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3005
  br i1 %6, label %16, label %7, !dbg !3007

7:                                                ; preds = %3
  %8 = tail call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %1) #9, !dbg !3008
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3010
    #dbg_value(ptr addrspace(271) %9, !3001, !DIExpression(), !3002)
  %10 = mul nsw i32 %2, 100000, !dbg !3011
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !3012
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3012
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !3013
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !3013
  %15 = tail call i32 @BtlUtil_Clamp(i32 noundef %10, i32 noundef %12, i32 noundef %14) #9, !dbg !3014
  store i32 %15, ptr addrspace(271) %11, align 4, !dbg !3015
  br label %16, !dbg !3016

16:                                               ; preds = %7, %3
  ret void, !dbg !3017
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_LowerBlast(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !3018 {
    #dbg_value(i32 %0, !3020, !DIExpression(), !3025)
    #dbg_value(i32 %1, !3021, !DIExpression(), !3025)
    #dbg_value(i32 %2, !3022, !DIExpression(), !3025)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3026
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3027
    #dbg_value(ptr addrspace(271) %5, !3023, !DIExpression(), !3025)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3028
  br i1 %6, label %14, label %7, !dbg !3030

7:                                                ; preds = %3
  %8 = tail call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %1) #9, !dbg !3031
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3033
    #dbg_value(ptr addrspace(271) %9, !3024, !DIExpression(), !3025)
  %10 = mul nsw i32 %2, 100000, !dbg !3034
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !3035
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3035
  %13 = tail call i32 @BtlUtil_Clamp(i32 noundef %10, i32 noundef 0, i32 noundef %12) #9, !dbg !3036
  store i32 %13, ptr addrspace(271) %11, align 4, !dbg !3037
  br label %14, !dbg !3038

14:                                               ; preds = %7, %3
  ret void, !dbg !3039
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCtrl_SetMaxPower(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3040 {
    #dbg_value(i32 %0, !3042, !DIExpression(), !3045)
    #dbg_value(i32 %1, !3043, !DIExpression(), !3045)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3046
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3047
    #dbg_value(ptr addrspace(271) %4, !3044, !DIExpression(), !3045)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3048
  br i1 %5, label %10, label %6, !dbg !3050

6:                                                ; preds = %2
  %7 = icmp eq i32 %1, 0, !dbg !3051
  br i1 %7, label %9, label %8, !dbg !3054

8:                                                ; preds = %6
  tail call void @BtlMember_AddKi(ptr noundef %3, i32 noundef 100000) #9, !dbg !3055
  tail call void @BtlMember_AddMaxPower(ptr noundef %3, i32 noundef 30000) #9, !dbg !3057
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 6) #9, !dbg !3058
  br label %10, !dbg !3059

9:                                                ; preds = %6
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 6) #9, !dbg !3060
  br label %10

10:                                               ; preds = %8, %9, %2
  ret i32 undef, !dbg !3062
}

; Function Attrs: noimplicitfloat
declare !dbg !3063 dso_local void @BtlMember_AddMaxPower(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_Transform(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3064 {
    #dbg_value(i32 %0, !3066, !DIExpression(), !3102)
    #dbg_value(i32 %1, !3067, !DIExpression(), !3102)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3103
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3104
    #dbg_value(ptr addrspace(271) %4, !3068, !DIExpression(), !3102)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3105
  br i1 %5, label %46, label %6, !dbg !3106

6:                                                ; preds = %2
    #dbg_value(i32 0, !3070, !DIExpression(), !3102)
  %7 = tail call i32 @BtlParam_GetSlotId(ptr noundef %3, i32 noundef 0) #9, !dbg !3107
  %8 = icmp eq i32 %7, %1, !dbg !3111
  br i1 %8, label %21, label %9, !dbg !3112

9:                                                ; preds = %6
    #dbg_value(i32 1, !3070, !DIExpression(), !3102)
  %10 = tail call i32 @BtlParam_GetSlotId(ptr noundef %3, i32 noundef 1) #9, !dbg !3107
  %11 = icmp eq i32 %10, %1, !dbg !3113
  br i1 %11, label %21, label %12, !dbg !3114

12:                                               ; preds = %9
    #dbg_value(i32 2, !3070, !DIExpression(), !3102)
  %13 = tail call i32 @BtlParam_GetSlotId(ptr noundef %3, i32 noundef 2) #9, !dbg !3107
  %14 = icmp eq i32 %13, %1, !dbg !3115
  br i1 %14, label %21, label %15, !dbg !3116

15:                                               ; preds = %12
    #dbg_value(i32 3, !3070, !DIExpression(), !3102)
  %16 = tail call i32 @BtlParam_GetSlotId(ptr noundef %3, i32 noundef 3) #9, !dbg !3107
  %17 = icmp eq i32 %16, %1, !dbg !3117
  br i1 %17, label %21, label %18, !dbg !3118

18:                                               ; preds = %15
    #dbg_value(i32 4, !3070, !DIExpression(), !3102)
    #dbg_value(i32 -1, !3069, !DIExpression(), !3102)
  %19 = tail call i32 @BtlParam_GetSlotId(ptr noundef %3, i32 noundef 3) #9, !dbg !3119
    #dbg_value(i32 %19, !3072, !DIExpression(), !3120)
  %20 = tail call i32 @BtlParam_GetSlotId(ptr noundef %3, i32 noundef 0) #9, !dbg !3121
    #dbg_value(i32 %20, !3079, !DIExpression(), !3120)
    #dbg_value(i32 %1, !3080, !DIExpression(), !3120)
    #dbg_value(i32 %0, !3081, !DIExpression(), !3120)
    #dbg_value(ptr @.str, !3082, !DIExpression(), !3120)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %0, i32 noundef %1, i32 noundef %20, i32 noundef %19) #9, !dbg !3122
  br label %46, !dbg !3123

21:                                               ; preds = %15, %12, %9, %6
  %22 = phi i32 [ 0, %6 ], [ 1, %9 ], [ 2, %12 ], [ 3, %15 ]
    #dbg_value(i32 %22, !3069, !DIExpression(), !3102)
  %23 = tail call i32 @BtlAct_CanTransform(ptr noundef %3, i32 noundef %22, i32 noundef 0, i32 noundef 0) #9, !dbg !3124
  %24 = icmp eq i32 %23, 0, !dbg !3125
  br i1 %24, label %25, label %27, !dbg !3126

25:                                               ; preds = %21
  %26 = tail call i32 @BtlAct_GetCurrent(ptr noundef %3) #9, !dbg !3127
    #dbg_value(i32 %26, !3083, !DIExpression(), !3128)
    #dbg_value(i32 %22, !3088, !DIExpression(), !3128)
    #dbg_value(i32 %1, !3089, !DIExpression(), !3128)
    #dbg_value(i32 %0, !3090, !DIExpression(), !3128)
    #dbg_value(ptr @.str.1, !3091, !DIExpression(), !3128)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %0, i32 noundef %1, i32 noundef %22, i32 noundef %26) #9, !dbg !3129
  br label %46, !dbg !3130

27:                                               ; preds = %21
  %28 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %3) #9, !dbg !3131
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !3132
    #dbg_value(ptr addrspace(271) %29, !3071, !DIExpression(), !3102)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 24, !dbg !3133
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !3134
    #dbg_value(i32 %31, !3092, !DIExpression(), !3135)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 20, !dbg !3136
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !3137
    #dbg_value(i32 %33, !3094, !DIExpression(), !3135)
  %34 = tail call i32 @BtlParam_GetSlotCost(ptr noundef %3, i32 noundef %22) #9, !dbg !3138
    #dbg_value(i32 %34, !3095, !DIExpression(), !3135)
  %35 = tail call i32 @BtlUtil_Clamp(i32 noundef %34, i32 noundef %33, i32 noundef %31) #9, !dbg !3139
  store i32 %35, ptr addrspace(271) %32, align 4, !dbg !3140
  %36 = tail call i32 @Port_StoryFormGranted(i32 noundef %0, i32 noundef %1) #9, !dbg !3141
  %37 = icmp eq i32 %36, 0, !dbg !3142
  br i1 %37, label %43, label %38, !dbg !3143

38:                                               ; preds = %27
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 250) #9, !dbg !3144
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 251) #9, !dbg !3145
  %39 = tail call i32 @BtlAct_QueueTransform(ptr addrspace(271) noundef nonnull %4, i32 noundef %22) #9, !dbg !3146
  %40 = icmp eq i32 %39, 0, !dbg !3148
  br i1 %40, label %46, label %41, !dbg !3149

41:                                               ; preds = %38
  %42 = tail call i32 @BtlAct_GetQueued(ptr noundef %3) #9, !dbg !3150
    #dbg_value(i32 %42, !3096, !DIExpression(), !3151)
    #dbg_value(ptr addrspace(271) %4, !3101, !DIExpression(), !3151)
  tail call void @BtlAct_Request(ptr noundef %3, i32 noundef %42) #9, !dbg !3152
  br label %46, !dbg !3153

43:                                               ; preds = %27
  %44 = add nuw nsw i32 %22, 278, !dbg !3154
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef %44) #9, !dbg !3155
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 190) #9, !dbg !3156
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4064, !dbg !3157
  store i32 0, ptr addrspace(271) %45, align 4, !dbg !3158
  br label %46, !dbg !3159

46:                                               ; preds = %2, %38, %43, %41, %25, %18
  %47 = phi i32 [ 0, %18 ], [ 1, %41 ], [ 0, %38 ], [ 1, %43 ], [ 0, %25 ], [ 0, %2 ], !dbg !3102
  ret i32 %47, !dbg !3160
}

; Function Attrs: noimplicitfloat
declare !dbg !3161 dso_local i32 @BtlParam_GetSlotId(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3162 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3167 dso_local i32 @Port_StoryFormGranted(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3168 dso_local i32 @BtlAct_QueueTransform(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3169 dso_local i32 @BtlAct_GetQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3172 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_Fuse(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3175 {
  %3 = alloca i32, align 4, !DIAssignID !3190
    #dbg_assign(i1 poison, !3179, !DIExpression(), !3190, ptr %3, !DIExpression(), !3191)
    #dbg_value(i32 %0, !3177, !DIExpression(), !3191)
    #dbg_value(i32 %1, !3178, !DIExpression(), !3191)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3192
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3193
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3194
    #dbg_value(ptr addrspace(271) %5, !3180, !DIExpression(), !3191)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3195
  br i1 %6, label %39, label %7, !dbg !3196

7:                                                ; preds = %2
    #dbg_value(i32 0, !3182, !DIExpression(), !3191)
  %8 = tail call i32 @BtlParam_GetUnkB4(ptr noundef %4, i32 noundef 0) #9, !dbg !3197
  %9 = icmp eq i32 %8, %1, !dbg !3201
  br i1 %9, label %16, label %10, !dbg !3202

10:                                               ; preds = %7
    #dbg_value(i32 1, !3182, !DIExpression(), !3191)
  %11 = tail call i32 @BtlParam_GetUnkB4(ptr noundef %4, i32 noundef 1) #9, !dbg !3197
  %12 = icmp eq i32 %11, %1, !dbg !3203
  br i1 %12, label %16, label %13, !dbg !3204

13:                                               ; preds = %10
    #dbg_value(i32 2, !3182, !DIExpression(), !3191)
  %14 = tail call i32 @BtlParam_GetUnkB4(ptr noundef %4, i32 noundef 2) #9, !dbg !3197
  %15 = icmp eq i32 %14, %1, !dbg !3205
  br i1 %15, label %16, label %39, !dbg !3206

16:                                               ; preds = %13, %10, %7
  %17 = phi i32 [ 0, %7 ], [ 1, %10 ], [ 2, %13 ]
    #dbg_value(i32 %17, !3181, !DIExpression(), !3191)
  %18 = call i32 @BtlAct_CanFuse(ptr noundef %4, i32 noundef %17, i32 noundef 0, i32 noundef 0, ptr noundef nonnull %3) #9, !dbg !3207
  %19 = icmp eq i32 %18, 0, !dbg !3209
  br i1 %19, label %39, label %20, !dbg !3210

20:                                               ; preds = %16
  %21 = call ptr @BtlMember_GetActiveGauge(ptr noundef %4) #9, !dbg !3211
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !3212
    #dbg_value(ptr addrspace(271) %22, !3183, !DIExpression(), !3191)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 24, !dbg !3213
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !3214
    #dbg_value(i32 %24, !3184, !DIExpression(), !3215)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 20, !dbg !3216
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3217
    #dbg_value(i32 %26, !3188, !DIExpression(), !3215)
  %27 = call i32 @BtlParam_GetCostAE(ptr noundef %4, i32 noundef %17) #9, !dbg !3218
    #dbg_value(i32 %27, !3189, !DIExpression(), !3215)
  %28 = call i32 @BtlUtil_Clamp(i32 noundef %27, i32 noundef %26, i32 noundef %24) #9, !dbg !3219
  store i32 %28, ptr addrspace(271) %25, align 4, !dbg !3220
  %29 = add nuw nsw i32 %17, 282, !dbg !3221
  call void @BtlChar_SetHeldFlag(ptr noundef %4, i32 noundef %29) #9, !dbg !3222
  call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 190) #9, !dbg !3223
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4064, !dbg !3224
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !3225
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !3226
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !3227
  store i32 %32, ptr addrspace(271) %22, align 4, !dbg !3228
  %33 = load i32, ptr %3, align 4, !dbg !3229
  %34 = call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %33) #9, !dbg !3230
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 4, !dbg !3231
  %36 = load i32, ptr %35, align 4, !dbg !3232
  %37 = load i32, ptr %3, align 4, !dbg !3233
  %38 = call ptr @BtlMember_GetGauge(ptr noundef %4, i32 noundef %37) #9, !dbg !3234
  store i32 %36, ptr %38, align 4, !dbg !3235
  br label %39, !dbg !3236

39:                                               ; preds = %13, %2, %16, %20
  %40 = phi i32 [ 0, %16 ], [ 1, %20 ], [ 0, %2 ], [ 0, %13 ], !dbg !3191
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3237
  ret i32 %40, !dbg !3238
}

; Function Attrs: noimplicitfloat
declare !dbg !3239 dso_local i32 @BtlParam_GetUnkB4(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_ChangeMember(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3240 {
    #dbg_value(i32 %0, !3242, !DIExpression(), !3245)
    #dbg_value(i32 %1, !3243, !DIExpression(), !3245)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3246
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3247
    #dbg_value(ptr addrspace(271) %4, !3244, !DIExpression(), !3245)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3248
  br i1 %5, label %25, label %6, !dbg !3250

6:                                                ; preds = %2
  %7 = tail call i32 @BtlMember_GetActiveIndex(ptr noundef %3) #9, !dbg !3251
  %8 = icmp eq i32 %1, %7, !dbg !3253
  br i1 %8, label %25, label %9, !dbg !3254

9:                                                ; preds = %6
  %10 = tail call i32 @BtlChar_IsDead(ptr noundef %3) #9, !dbg !3255
  %11 = icmp eq i32 %10, 0, !dbg !3257
  br i1 %11, label %12, label %15, !dbg !3258

12:                                               ; preds = %9
  %13 = tail call i32 @BtlAct_CanSwitch(ptr noundef %3, i32 noundef 0, i32 noundef 0) #9, !dbg !3259
  %14 = icmp eq i32 %13, 0, !dbg !3262
  br i1 %14, label %25, label %15, !dbg !3263

15:                                               ; preds = %12, %9
  %16 = tail call i32 @BtlMember_SetSwitchTarget(ptr noundef %3, i32 noundef %1) #9, !dbg !3264
  %17 = icmp eq i32 %16, 0, !dbg !3266
  br i1 %17, label %25, label %18, !dbg !3267

18:                                               ; preds = %15
  %19 = tail call i32 @BtlChar_IsDead(ptr noundef %3) #9, !dbg !3268
  %20 = icmp eq i32 %19, 0, !dbg !3270
  br i1 %20, label %21, label %24, !dbg !3271

21:                                               ; preds = %18
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2460, !dbg !3272
  store i32 100000, ptr addrspace(271) %22, align 4, !dbg !3274
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 285) #9, !dbg !3275
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 190) #9, !dbg !3276
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4064, !dbg !3277
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !3278
  br label %25, !dbg !3279

24:                                               ; preds = %18
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 270) #9, !dbg !3280
  br label %25

25:                                               ; preds = %21, %24, %15, %12, %6, %2
  %26 = phi i32 [ 0, %6 ], [ 0, %2 ], [ 0, %15 ], [ 0, %12 ], [ 1, %24 ], [ 1, %21 ], !dbg !3245
  ret i32 %26, !dbg !3282
}

; Function Attrs: noimplicitfloat
declare !dbg !3283 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3284 dso_local i32 @BtlMember_SetSwitchTarget(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_ForceFlag11x(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3285 {
    #dbg_value(i32 %0, !3287, !DIExpression(), !3291)
    #dbg_value(i32 %1, !3288, !DIExpression(), !3291)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3292
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3293
    #dbg_value(ptr addrspace(271) %4, !3289, !DIExpression(), !3291)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3294
  br i1 %5, label %10, label %6, !dbg !3296

6:                                                ; preds = %2
  %7 = icmp eq i32 %1, 1, !dbg !3297
  %8 = select i1 %7, i32 273, i32 272, !dbg !3297
    #dbg_value(i32 %8, !3290, !DIExpression(), !3291)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef %8) #9, !dbg !3299
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 190) #9, !dbg !3300
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4064, !dbg !3301
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !3302
  br label %10, !dbg !3303

10:                                               ; preds = %2, %6
  %11 = phi i32 [ 1, %6 ], [ 0, %2 ], !dbg !3291
  ret i32 %11, !dbg !3304
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_UseTechnique(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3305 {
    #dbg_value(i32 %0, !3307, !DIExpression(), !3320)
    #dbg_value(i32 %1, !3308, !DIExpression(), !3320)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3321
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3322
    #dbg_value(ptr addrspace(271) %4, !3309, !DIExpression(), !3320)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3323
  br i1 %5, label %36, label %6, !dbg !3325

6:                                                ; preds = %2
  %7 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %3) #9, !dbg !3326
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !3327
    #dbg_value(ptr addrspace(271) %8, !3310, !DIExpression(), !3320)
  switch i32 %1, label %36 [
    i32 0, label %9
    i32 1, label %9
    i32 2, label %19
    i32 3, label %19
    i32 4, label %19
  ], !dbg !3328

9:                                                ; preds = %6, %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !3329
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !3330
    #dbg_value(i32 %11, !3311, !DIExpression(), !3331)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !3332
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3333
    #dbg_value(i32 %13, !3314, !DIExpression(), !3331)
  %14 = tail call i32 @BtlSkill_GetBlastCost(ptr noundef %3, i32 noundef %1) #9, !dbg !3334
    #dbg_value(i32 %14, !3315, !DIExpression(), !3331)
  %15 = tail call i32 @BtlUtil_Clamp(i32 noundef %14, i32 noundef %13, i32 noundef %11) #9, !dbg !3335
  store i32 %15, ptr addrspace(271) %12, align 4, !dbg !3336
  %16 = tail call i32 @BtlSkill_GetFlags(ptr noundef %3, i32 noundef %1) #9, !dbg !3337
  %17 = and i32 %16, 1, !dbg !3339
  %18 = icmp eq i32 %17, 0, !dbg !3340
  br i1 %18, label %32, label %31, !dbg !3341

19:                                               ; preds = %6, %6, %6
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !3342
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !3343
    #dbg_value(i32 %21, !3316, !DIExpression(), !3344)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !3345
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !3346
    #dbg_value(i32 %23, !3318, !DIExpression(), !3344)
  %24 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %3, i32 noundef %1) #9, !dbg !3347
    #dbg_value(i32 %24, !3319, !DIExpression(), !3344)
  %25 = tail call i32 @BtlUtil_Clamp(i32 noundef %24, i32 noundef %23, i32 noundef %21) #9, !dbg !3348
  store i32 %25, ptr addrspace(271) %22, align 4, !dbg !3349
  %26 = icmp eq i32 %1, 4, !dbg !3350
  br i1 %26, label %27, label %30, !dbg !3352

27:                                               ; preds = %19
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 6) #9, !dbg !3353
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !3355
  store i32 30000, ptr addrspace(271) %28, align 4, !dbg !3356
  %29 = load i32, ptr addrspace(271) %20, align 4, !dbg !3357
  store i32 %29, ptr addrspace(271) %22, align 4, !dbg !3358
  br label %30, !dbg !3359

30:                                               ; preds = %27, %19
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 287) #9, !dbg !3360
  br label %31, !dbg !3361

31:                                               ; preds = %9, %30
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 5) #9, !dbg !3362
  br label %32, !dbg !3363

32:                                               ; preds = %31, %9
  %33 = add nuw nsw i32 %1, 288, !dbg !3363
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef %33) #9, !dbg !3364
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 286) #9, !dbg !3365
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 190) #9, !dbg !3366
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4064, !dbg !3367
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !3368
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3648, !dbg !3369
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !3370
  br label %36, !dbg !3371

36:                                               ; preds = %6, %2, %32
  %37 = phi i32 [ 1, %32 ], [ 0, %2 ], [ 0, %6 ], !dbg !3320
  ret i32 %37, !dbg !3372
}

; Function Attrs: noimplicitfloat
declare !dbg !3373 dso_local i32 @BtlSkill_GetBlastCost(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3374 dso_local i32 @BtlSuper_GetKiCost(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_ForceReaction(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3375 {
    #dbg_value(i32 %0, !3377, !DIExpression(), !3380)
    #dbg_value(i32 %1, !3378, !DIExpression(), !3380)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3381
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3382
    #dbg_value(ptr addrspace(271) %4, !3379, !DIExpression(), !3380)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3383
  %6 = icmp ugt i32 %1, 3
  %7 = or i1 %6, %5, !dbg !3385
  br i1 %7, label %11, label %8, !dbg !3385

8:                                                ; preds = %2
  %9 = add nuw nsw i32 %1, 274, !dbg !3386
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef %9) #9, !dbg !3387
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 190) #9, !dbg !3388
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4064, !dbg !3389
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !3390
  br label %11, !dbg !3391

11:                                               ; preds = %2, %8
  %12 = phi i32 [ 1, %8 ], [ 0, %2 ], !dbg !3380
  ret i32 %12, !dbg !3392
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_IsInterruptible(i32 noundef %0) local_unnamed_addr #0 !dbg !3393 {
    #dbg_value(i32 %0, !3395, !DIExpression(), !3398)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3399
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3400
    #dbg_value(ptr addrspace(271) %3, !3396, !DIExpression(), !3398)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3401
  br i1 %4, label %17, label %5, !dbg !3403

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #9, !dbg !3404
    #dbg_value(i32 %6, !3397, !DIExpression(), !3398)
  switch i32 %6, label %7 [
    i32 183, label %17
    i32 184, label %17
    i32 185, label %17
    i32 186, label %17
    i32 187, label %17
    i32 188, label %17
    i32 190, label %17
    i32 191, label %17
    i32 250, label %17
    i32 251, label %17
    i32 252, label %17
    i32 260, label %17
    i32 261, label %17
    i32 304, label %17
    i32 305, label %17
    i32 306, label %17
  ], !dbg !3406

7:                                                ; preds = %5
  %8 = add nsw i32 %6, -253, !dbg !3407
  %9 = icmp ult i32 %8, 6, !dbg !3409
  %10 = add nsw i32 %6, -262
  %11 = icmp ult i32 %10, 54
  %12 = select i1 %9, i1 true, i1 %11, !dbg !3410
  br i1 %12, label %17, label %13, !dbg !3410

13:                                               ; preds = %7
  %14 = add i32 %6, -250, !dbg !3411
  %15 = icmp ult i32 %14, -14, !dbg !3411
  %16 = zext i1 %15 to i32, !dbg !3413
  br label %17, !dbg !3413

17:                                               ; preds = %1, %13, %7, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5
  %18 = phi i32 [ 0, %5 ], [ 0, %7 ], [ %16, %13 ], [ 0, %1 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], [ 0, %5 ], !dbg !3398
  ret i32 %18, !dbg !3414
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_CanAct(i32 noundef %0) local_unnamed_addr #0 !dbg !3415 {
    #dbg_value(i32 %0, !3417, !DIExpression(), !3420)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3421
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3422
    #dbg_value(ptr addrspace(271) %3, !3418, !DIExpression(), !3420)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3423
  br i1 %4, label %32, label %5, !dbg !3425

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_IsFrozen(ptr noundef %2) #9, !dbg !3426
  %7 = icmp eq i32 %6, 0, !dbg !3428
  br i1 %7, label %8, label %32, !dbg !3429

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4064, !dbg !3430
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3430
  %11 = icmp sgt i32 %10, 0, !dbg !3432
  br i1 %11, label %32, label %12, !dbg !3433

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4016, !dbg !3434
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !3434
  %15 = icmp sgt i32 %14, 2, !dbg !3436
  br i1 %15, label %32, label %16, !dbg !3437

16:                                               ; preds = %12
  %17 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 175) #9, !dbg !3438
  %18 = icmp eq i32 %17, 0, !dbg !3440
  br i1 %18, label %19, label %32, !dbg !3441

19:                                               ; preds = %16
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 185) #9, !dbg !3442
  %21 = icmp eq i32 %20, 0, !dbg !3444
  br i1 %21, label %22, label %32, !dbg !3445

22:                                               ; preds = %19
  %23 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #9, !dbg !3446
    #dbg_value(i32 %23, !3419, !DIExpression(), !3420)
  switch i32 %23, label %24 [
    i32 11, label %32
    i32 13, label %32
    i32 14, label %32
    i32 54, label %32
  ], !dbg !3447

24:                                               ; preds = %22
  %25 = tail call i32 @BtlChar_IsDead(ptr noundef %2) #9, !dbg !3448
  %26 = icmp eq i32 %25, 0, !dbg !3451
  br i1 %26, label %32, label %27, !dbg !3452

27:                                               ; preds = %24
  %28 = icmp eq i32 %23, 216, !dbg !3453
  %29 = icmp eq i32 %23, 235, !dbg !3453
  %30 = or i1 %28, %29, !dbg !3453
  %31 = zext i1 %30 to i32, !dbg !3453
  br label %32, !dbg !3453

32:                                               ; preds = %24, %27, %22, %22, %22, %22, %19, %16, %12, %8, %5, %1
  %33 = phi i32 [ 0, %19 ], [ 0, %1 ], [ 0, %5 ], [ 0, %8 ], [ 0, %12 ], [ 0, %16 ], [ 1, %22 ], [ %31, %27 ], [ 1, %22 ], [ 1, %22 ], [ 1, %22 ], [ 0, %24 ], !dbg !3420
  ret i32 %33, !dbg !3455
}

; Function Attrs: noimplicitfloat
declare !dbg !3456 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlChange_IsPendingType0(i32 noundef %0) local_unnamed_addr #3 !dbg !3457 {
    #dbg_value(i32 %0, !3459, !DIExpression(), !3482)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !3483
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3485
  br i1 %3, label %20, label %4, !dbg !3486

4:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %2, !3460, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !3482)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 600, !dbg !3487
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3487
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3489
  br i1 %7, label %20, label %8, !dbg !3490

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !3491
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3491
  %11 = icmp eq i32 %10, 0, !dbg !3493
  br i1 %11, label %12, label %20, !dbg !3494

12:                                               ; preds = %8
  %13 = load i32, ptr addrspace(271) %6, align 4, !dbg !3495
  %14 = icmp eq i32 %13, %0, !dbg !3497
  br i1 %14, label %15, label %20, !dbg !3498

15:                                               ; preds = %12
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 612, !dbg !3499
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3499
  %18 = icmp eq i32 %17, 1, !dbg !3500
  %19 = zext i1 %18 to i32, !dbg !3501
  br label %20, !dbg !3502

20:                                               ; preds = %12, %8, %4, %1, %15
  %21 = phi i32 [ %19, %15 ], [ 0, %1 ], [ 0, %4 ], [ 0, %8 ], [ 0, %12 ], !dbg !3482
  ret i32 %21, !dbg !3503
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlChange_IsPendingType1(i32 noundef %0) local_unnamed_addr #3 !dbg !3504 {
    #dbg_value(i32 %0, !3506, !DIExpression(), !3509)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !3510
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3512
  br i1 %3, label %20, label %4, !dbg !3513

4:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %2, !3507, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !3509)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 600, !dbg !3514
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3514
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3516
  br i1 %7, label %20, label %8, !dbg !3517

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !3518
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3519
    #dbg_value(i32 %10, !3508, !DIExpression(), !3509)
  %11 = icmp eq i32 %10, 1, !dbg !3520
  br i1 %11, label %12, label %20, !dbg !3522

12:                                               ; preds = %8
  %13 = load i32, ptr addrspace(271) %6, align 4, !dbg !3523
  %14 = icmp eq i32 %13, %0, !dbg !3525
  br i1 %14, label %15, label %20, !dbg !3526

15:                                               ; preds = %12
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 612, !dbg !3527
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3527
  %18 = icmp eq i32 %17, 1, !dbg !3528
  %19 = zext i1 %18 to i32, !dbg !3529
  br label %20, !dbg !3530

20:                                               ; preds = %12, %8, %4, %1, %15
  %21 = phi i32 [ %19, %15 ], [ 0, %1 ], [ 0, %4 ], [ 0, %8 ], [ 0, %12 ], !dbg !3509
  ret i32 %21, !dbg !3531
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlChange_GetArgs(ptr noundef writeonly captures(address_is_null) %0, ptr noundef writeonly captures(address_is_null) %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef writeonly captures(address_is_null) %3, ptr noundef writeonly captures(address_is_null) %4, ptr noundef writeonly captures(address_is_null) %5, ptr noundef writeonly captures(address_is_null) %6) local_unnamed_addr #4 !dbg !3532 {
    #dbg_value(ptr %0, !3536, !DIExpression(), !3544)
    #dbg_value(ptr %1, !3537, !DIExpression(), !3544)
    #dbg_value(ptr %2, !3538, !DIExpression(), !3544)
    #dbg_value(ptr %3, !3539, !DIExpression(), !3544)
    #dbg_value(ptr %4, !3540, !DIExpression(), !3544)
    #dbg_value(ptr %5, !3541, !DIExpression(), !3544)
    #dbg_value(ptr %6, !3542, !DIExpression(), !3544)
  %8 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !3545
    #dbg_value(ptr addrspace(271) %8, !3543, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !3544)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 600, !dbg !3546
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3546
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !3548
  br i1 %11, label %53, label %12, !dbg !3549

12:                                               ; preds = %7
  %13 = icmp eq ptr %0, null, !dbg !3550
  br i1 %13, label %17, label %14, !dbg !3552

14:                                               ; preds = %12
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !3553
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !3555
  store i32 %16, ptr %0, align 4, !dbg !3556
  br label %17, !dbg !3557

17:                                               ; preds = %14, %12
  %18 = icmp eq ptr %1, null, !dbg !3558
  br i1 %18, label %23, label %19, !dbg !3560

19:                                               ; preds = %17
  %20 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3561
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !3563
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3564
  store i32 %22, ptr %1, align 4, !dbg !3565
  br label %23, !dbg !3566

23:                                               ; preds = %19, %17
  %24 = icmp eq ptr %2, null, !dbg !3567
  br i1 %24, label %29, label %25, !dbg !3569

25:                                               ; preds = %23
  %26 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3570
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !3572
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !3573
  store i32 %28, ptr %2, align 4, !dbg !3574
  br label %29, !dbg !3575

29:                                               ; preds = %25, %23
  %30 = icmp eq ptr %3, null, !dbg !3576
  br i1 %30, label %35, label %31, !dbg !3578

31:                                               ; preds = %29
  %32 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3579
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 20, !dbg !3581
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !3582
  store i32 %34, ptr %3, align 4, !dbg !3583
  br label %35, !dbg !3584

35:                                               ; preds = %31, %29
  %36 = icmp eq ptr %4, null, !dbg !3585
  br i1 %36, label %41, label %37, !dbg !3587

37:                                               ; preds = %35
  %38 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3588
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 24, !dbg !3590
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !3591
  store i32 %40, ptr %4, align 4, !dbg !3592
  br label %41, !dbg !3593

41:                                               ; preds = %37, %35
  %42 = icmp eq ptr %5, null, !dbg !3594
  br i1 %42, label %47, label %43, !dbg !3596

43:                                               ; preds = %41
  %44 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3597
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 28, !dbg !3599
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !3600
  store i32 %46, ptr %5, align 4, !dbg !3601
  br label %47, !dbg !3602

47:                                               ; preds = %43, %41
  %48 = icmp eq ptr %6, null, !dbg !3603
  br i1 %48, label %53, label %49, !dbg !3605

49:                                               ; preds = %47
  %50 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3606
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 32, !dbg !3608
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !3609
  store i32 %52, ptr %6, align 4, !dbg !3610
  br label %53, !dbg !3611

53:                                               ; preds = %47, %49, %7
  ret void, !dbg !3612
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChange_NotifyTaken() local_unnamed_addr #0 !dbg !3613 {
  tail call void @BtlChange_SetTaken() #9, !dbg !3616
  ret void, !dbg !3617
}

; Function Attrs: noimplicitfloat
declare !dbg !3618 dso_local void @BtlChange_SetTaken() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChange_NotifyLoaded() local_unnamed_addr #0 !dbg !3619 {
  tail call void @BtlChange_SetLoaded() #9, !dbg !3620
  ret void, !dbg !3621
}

; Function Attrs: noimplicitfloat
declare !dbg !3622 dso_local void @BtlChange_SetLoaded() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlChange_IsReady() local_unnamed_addr #0 !dbg !3623 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !3626
    #dbg_value(ptr addrspace(271) %1, !3625, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !3627)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 600, !dbg !3628
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !3628
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3630
  br i1 %4, label %16, label %5, !dbg !3631

5:                                                ; preds = %0
  %6 = tail call ptr @Battle_GetWork() #9, !dbg !3632
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 6640, !dbg !3634
  %8 = load i64, ptr %7, align 8, !dbg !3634
  %9 = and i64 %8, 256, !dbg !3635
  %10 = icmp eq i64 %9, 0, !dbg !3636
  br i1 %10, label %11, label %16, !dbg !3637

11:                                               ; preds = %5
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 612, !dbg !3638
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3638
  %14 = icmp eq i32 %13, 4, !dbg !3639
  %15 = zext i1 %14 to i32, !dbg !3640
  br label %16, !dbg !3641

16:                                               ; preds = %5, %0, %11
  %17 = phi i32 [ %15, %11 ], [ 0, %0 ], [ 0, %5 ], !dbg !3627
  ret i32 %17, !dbg !3642
}

; Function Attrs: noimplicitfloat
declare !dbg !3643 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCtrl_AttachPartner(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !3655 {
    #dbg_value(i32 %0, !3657, !DIExpression(), !3661)
    #dbg_value(i32 %1, !3658, !DIExpression(), !3661)
    #dbg_value(i32 %2, !3659, !DIExpression(), !3661)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3662
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3663
    #dbg_value(ptr addrspace(271) %5, !3660, !DIExpression(), !3661)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3664
  br i1 %6, label %8, label %7, !dbg !3666

7:                                                ; preds = %3
  tail call void @BtlPartner_Attach(ptr noundef %4, i32 noundef %1, i32 noundef %2) #9, !dbg !3667
  br label %8, !dbg !3669

8:                                                ; preds = %7, %3
  ret void, !dbg !3670
}

; Function Attrs: noimplicitfloat
declare !dbg !3671 dso_local void @BtlPartner_Attach(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -1, 20) i32 @BtlCharApi_GetButtonIcon(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !3674 {
    #dbg_value(ptr %0, !3676, !DIExpression(), !3680)
    #dbg_value(i32 %1, !3677, !DIExpression(), !3680)
  %3 = and i32 %1, -4, !dbg !3681
  %4 = icmp eq i32 %3, 4, !dbg !3681
  br i1 %4, label %16, label %5, !dbg !3681

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 1400, !dbg !3682
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3683
    #dbg_value(ptr addrspace(271) %7, !3678, !DIExpression(), !3680)
  %8 = getelementptr inbounds nuw i32, ptr addrspace(271) %7, i32 %1, !dbg !3684
    #dbg_value(ptr addrspace(271) %8, !3678, !DIExpression(), !3680)
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3685
  %10 = tail call range(i32 0, 33) i32 @llvm.ctpop.i32(i32 %9), !dbg !3686
  %11 = icmp eq i32 %10, 1, !dbg !3686
  br i1 %11, label %12, label %22, !dbg !3686

12:                                               ; preds = %5
  %13 = tail call range(i32 0, 33) i32 @llvm.cttz.i32(i32 %9, i1 true), !dbg !3686
  %14 = add nsw i32 %13, -12, !dbg !3686
  %15 = icmp ult i32 %14, 4, !dbg !3686
  br i1 %15, label %18, label %22, !dbg !3686

16:                                               ; preds = %2
  %17 = add nuw nsw i32 %1, 12, !dbg !3681
  br label %22, !dbg !3681

18:                                               ; preds = %12
  %19 = zext nneg i32 %14 to i64, !dbg !3686
  %20 = getelementptr inbounds nuw i32, ptr @switch.table.BtlCharApi_GetButtonIcon, i64 %19, !dbg !3686
  %21 = load i32, ptr %20, align 4, !dbg !3686
  br label %22, !dbg !3686

22:                                               ; preds = %5, %12, %18, %16
  %23 = phi i32 [ %21, %18 ], [ %17, %16 ], [ -1, %12 ], [ -1, %5 ], !dbg !3680
  ret i32 %23, !dbg !3687
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetHp(i32 noundef %0) local_unnamed_addr #0 !dbg !3688 {
    #dbg_value(i32 %0, !3690, !DIExpression(), !3692)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3693
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3694
    #dbg_value(ptr addrspace(271) %3, !3691, !DIExpression(), !3692)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3695
  br i1 %4, label %8, label %5, !dbg !3697

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !3698
  %7 = load i32, ptr %6, align 4, !dbg !3700
  br label %8, !dbg !3701

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !3692
  ret i32 %9, !dbg !3702
}

; Function Attrs: noimplicitfloat
declare !dbg !3703 dso_local ptr @BtlChar_FindBySide(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetKi(i32 noundef %0) local_unnamed_addr #0 !dbg !3704 {
    #dbg_value(i32 %0, !3706, !DIExpression(), !3708)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3709
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3710
    #dbg_value(ptr addrspace(271) %3, !3707, !DIExpression(), !3708)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3711
  br i1 %4, label %9, label %5, !dbg !3713

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !3714
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !3716
  %8 = load i32, ptr %7, align 4, !dbg !3717
  br label %9, !dbg !3718

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !3708
  ret i32 %10, !dbg !3719
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetBlastMax(i32 noundef %0) local_unnamed_addr #0 !dbg !3720 {
    #dbg_value(i32 %0, !3722, !DIExpression(), !3724)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3725
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3726
    #dbg_value(ptr addrspace(271) %3, !3723, !DIExpression(), !3724)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3727
  br i1 %4, label %9, label %5, !dbg !3729

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !3730
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !3732
  %8 = load i32, ptr %7, align 4, !dbg !3733
  br label %9, !dbg !3734

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !3724
  ret i32 %10, !dbg !3735
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetMaxPower(i32 noundef %0) local_unnamed_addr #0 !dbg !3736 {
    #dbg_value(i32 %0, !3738, !DIExpression(), !3740)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3741
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3742
    #dbg_value(ptr addrspace(271) %3, !3739, !DIExpression(), !3740)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3743
  br i1 %4, label %9, label %5, !dbg !3745

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #9, !dbg !3746
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !3748
  %8 = load i32, ptr %7, align 4, !dbg !3749
  br label %9, !dbg !3750

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !3740
  ret i32 %10, !dbg !3751
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetSwitchGauge(i32 noundef %0) local_unnamed_addr #0 !dbg !3752 {
    #dbg_value(i32 %0, !3754, !DIExpression(), !3756)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3757
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3758
    #dbg_value(ptr addrspace(271) %3, !3755, !DIExpression(), !3756)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3759
  br i1 %4, label %8, label %5, !dbg !3761

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2460, !dbg !3762
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !3764
  br label %8, !dbg !3765

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !3756
  ret i32 %9, !dbg !3766
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetActiveMember(i32 noundef %0) local_unnamed_addr #0 !dbg !3767 {
    #dbg_value(i32 %0, !3769, !DIExpression(), !3771)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3772
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3773
    #dbg_value(ptr addrspace(271) %3, !3770, !DIExpression(), !3771)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3774
  br i1 %4, label %7, label %5, !dbg !3776

5:                                                ; preds = %1
  %6 = tail call i32 @BtlMember_GetActiveIndex(ptr noundef %2) #9, !dbg !3777
  br label %7, !dbg !3778

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ -1, %1 ], !dbg !3771
  ret i32 %8, !dbg !3779
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetSwitchTarget(i32 noundef %0) local_unnamed_addr #0 !dbg !3780 {
    #dbg_value(i32 %0, !3782, !DIExpression(), !3784)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3785
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3786
    #dbg_value(ptr addrspace(271) %3, !3783, !DIExpression(), !3784)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3787
  br i1 %4, label %10, label %5, !dbg !3789

5:                                                ; preds = %1
  %6 = tail call i32 @BtlMember_CountAlive(ptr noundef %2) #9, !dbg !3790
  %7 = icmp slt i32 %6, 2, !dbg !3792
  br i1 %7, label %10, label %8, !dbg !3793

8:                                                ; preds = %5
  %9 = tail call i32 @BtlMember_GetSwitchTarget(ptr noundef %2) #9, !dbg !3794
  br label %10, !dbg !3795

10:                                               ; preds = %5, %1, %8
  %11 = phi i32 [ %9, %8 ], [ -1, %1 ], [ -1, %5 ], !dbg !3784
  ret i32 %11, !dbg !3796
}

; Function Attrs: noimplicitfloat
declare !dbg !3797 dso_local i32 @BtlMember_CountAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_CountAlive(i32 noundef %0) local_unnamed_addr #0 !dbg !3798 {
    #dbg_value(i32 %0, !3800, !DIExpression(), !3802)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3803
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3804
    #dbg_value(ptr addrspace(271) %3, !3801, !DIExpression(), !3802)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3805
  br i1 %4, label %7, label %5, !dbg !3807

5:                                                ; preds = %1
  %6 = tail call i32 @BtlMember_CountAlive(ptr noundef %2) #9, !dbg !3808
  br label %7, !dbg !3809

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ -1, %1 ], !dbg !3802
  ret i32 %8, !dbg !3810
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetSwitchTargetHp(i32 noundef %0) local_unnamed_addr #0 !dbg !3811 {
    #dbg_value(i32 %0, !3813, !DIExpression(), !3820)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3821
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3822
    #dbg_value(ptr addrspace(271) %3, !3814, !DIExpression(), !3820)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3823
  br i1 %4, label %12, label %5, !dbg !3824

5:                                                ; preds = %1
  %6 = tail call i32 @BtlMember_CountAlive(ptr noundef %2) #9, !dbg !3825
  %7 = icmp slt i32 %6, 2, !dbg !3827
  br i1 %7, label %12, label %8, !dbg !3828

8:                                                ; preds = %5
  %9 = tail call i32 @BtlMember_GetSwitchTarget(ptr noundef %2) #9, !dbg !3829
    #dbg_value(i32 %9, !3815, !DIExpression(), !3830)
    #dbg_value(ptr addrspace(271) %3, !3819, !DIExpression(), !3830)
  %10 = tail call ptr @BtlMember_GetGauge(ptr noundef %2, i32 noundef %9) #9, !dbg !3831
  %11 = load i32, ptr %10, align 4, !dbg !3832
  br label %12, !dbg !3833

12:                                               ; preds = %1, %5, %8
  %13 = phi i32 [ 0, %5 ], [ %11, %8 ], [ 0, %1 ], !dbg !3820
  ret i32 %13, !dbg !3834
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetSwitchTargetHpMax(i32 noundef %0) local_unnamed_addr #0 !dbg !3835 {
    #dbg_value(i32 %0, !3837, !DIExpression(), !3844)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3845
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3846
    #dbg_value(ptr addrspace(271) %3, !3838, !DIExpression(), !3844)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3847
  br i1 %4, label %13, label %5, !dbg !3848

5:                                                ; preds = %1
  %6 = tail call i32 @BtlMember_CountAlive(ptr noundef %2) #9, !dbg !3849
  %7 = icmp slt i32 %6, 2, !dbg !3851
  br i1 %7, label %13, label %8, !dbg !3852

8:                                                ; preds = %5
  %9 = tail call i32 @BtlMember_GetSwitchTarget(ptr noundef %2) #9, !dbg !3853
    #dbg_value(i32 %9, !3839, !DIExpression(), !3854)
    #dbg_value(ptr addrspace(271) %3, !3843, !DIExpression(), !3854)
  %10 = tail call ptr @BtlMember_GetGauge(ptr noundef %2, i32 noundef %9) #9, !dbg !3855
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !3856
  %12 = load i32, ptr %11, align 4, !dbg !3857
  br label %13, !dbg !3858

13:                                               ; preds = %1, %5, %8
  %14 = phi i32 [ 0, %5 ], [ %12, %8 ], [ 0, %1 ], !dbg !3844
  ret i32 %14, !dbg !3859
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetParamUnk2C(i32 noundef %0) local_unnamed_addr #0 !dbg !3860 {
    #dbg_value(i32 %0, !3862, !DIExpression(), !3864)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3865
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3866
    #dbg_value(ptr addrspace(271) %3, !3863, !DIExpression(), !3864)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3867
  br i1 %4, label %7, label %5, !dbg !3869

5:                                                ; preds = %1
  %6 = tail call i32 @BtlParam_GetGaugeB(ptr noundef %2) #9, !dbg !3870
  br label %7, !dbg !3872

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !3864
  ret i32 %8, !dbg !3873
}

; Function Attrs: noimplicitfloat
declare !dbg !3874 dso_local i32 @BtlParam_GetGaugeB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_IsPoweredUp(i32 noundef %0) local_unnamed_addr #0 !dbg !3875 {
    #dbg_value(i32 %0, !3877, !DIExpression(), !3879)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3880
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3881
    #dbg_value(ptr addrspace(271) %3, !3878, !DIExpression(), !3879)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3882
  br i1 %4, label %7, label %5, !dbg !3884

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 6) #9, !dbg !3885
  br label %7, !dbg !3887

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !3879
  ret i32 %8, !dbg !3888
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_TestFlagBE(i32 noundef %0) local_unnamed_addr #0 !dbg !3889 {
    #dbg_value(i32 %0, !3891, !DIExpression(), !3893)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3894
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3895
    #dbg_value(ptr addrspace(271) %3, !3892, !DIExpression(), !3893)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3896
  br i1 %4, label %7, label %5, !dbg !3898

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 190) #9, !dbg !3899
  br label %7, !dbg !3901

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !3893
  ret i32 %8, !dbg !3902
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCtrl_IsActiveDead(i32 noundef %0) local_unnamed_addr #0 !dbg !3903 {
    #dbg_value(i32 %0, !3905, !DIExpression(), !3907)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3908
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3909
    #dbg_value(ptr addrspace(271) %3, !3906, !DIExpression(), !3907)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3910
  br i1 %4, label %7, label %5, !dbg !3912

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_IsDead(ptr noundef %2) #9, !dbg !3913
  br label %7, !dbg !3915

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !3907
  ret i32 %8, !dbg !3916
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCtrl_IsTeamDead(i32 noundef %0) local_unnamed_addr #0 !dbg !3917 {
    #dbg_value(i32 %0, !3919, !DIExpression(), !3923)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3924
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3925
    #dbg_value(ptr addrspace(271) %3, !3920, !DIExpression(), !3923)
    #dbg_value(i32 1, !3921, !DIExpression(), !3923)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3926
  br i1 %4, label %18, label %5, !dbg !3928

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2456
    #dbg_value(i32 0, !3922, !DIExpression(), !3923)
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !3929
  %8 = icmp sgt i32 %7, 0, !dbg !3932
  br i1 %8, label %13, label %18, !dbg !3933

9:                                                ; preds = %13
  %10 = add nuw nsw i32 %14, 1, !dbg !3934
    #dbg_value(i32 %10, !3922, !DIExpression(), !3923)
  %11 = load i32, ptr addrspace(271) %6, align 4, !dbg !3929
  %12 = icmp slt i32 %10, %11, !dbg !3935
  br i1 %12, label %13, label %18, !dbg !3936, !llvm.loop !3937

13:                                               ; preds = %5, %9
  %14 = phi i32 [ %10, %9 ], [ 0, %5 ]
    #dbg_value(i32 %14, !3922, !DIExpression(), !3923)
  %15 = tail call ptr @BtlMember_GetGauge(ptr noundef %2, i32 noundef %14) #9, !dbg !3940
  %16 = load i32, ptr %15, align 4, !dbg !3943
  %17 = icmp sgt i32 %16, 0, !dbg !3944
    #dbg_value(i32 %14, !3922, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3923)
  br i1 %17, label %18, label %9, !dbg !3945

18:                                               ; preds = %13, %9, %5, %1
  %19 = phi i32 [ 0, %1 ], [ 1, %5 ], [ 0, %13 ], [ 1, %9 ], !dbg !3923
  ret i32 %19, !dbg !3946
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TestHealth() local_unnamed_addr #0 !dbg !3947 {
    #dbg_value(i32 0, !3949, !DIExpression(), !3953)
  %1 = tail call i32 @BtlChar_GetCount() #9, !dbg !3954
  %2 = icmp sgt i32 %1, 0, !dbg !3955
  br i1 %2, label %3, label %18, !dbg !3956

3:                                                ; preds = %0, %14
  %4 = phi i32 [ %15, %14 ], [ 0, %0 ]
    #dbg_value(i32 %4, !3949, !DIExpression(), !3953)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %4) #9, !dbg !3957
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3958
    #dbg_value(ptr addrspace(271) %6, !3950, !DIExpression(), !3959)
  %7 = tail call i32 @Port_TestHp(i32 noundef %4) #9, !dbg !3960
  %8 = icmp sgt i32 %7, 0, !dbg !3962
  %9 = icmp ne ptr addrspace(271) %6, null
  %10 = select i1 %8, i1 %9, i1 false, !dbg !3963
  br i1 %10, label %11, label %14, !dbg !3963

11:                                               ; preds = %3
  %12 = tail call i32 @Port_TestHp(i32 noundef %4) #9, !dbg !3964
  %13 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %5) #9, !dbg !3966
  store i32 %12, ptr %13, align 4, !dbg !3967
  br label %14, !dbg !3968

14:                                               ; preds = %11, %3
  %15 = add nuw nsw i32 %4, 1, !dbg !3969
    #dbg_value(i32 %15, !3949, !DIExpression(), !3953)
  %16 = tail call i32 @BtlChar_GetCount() #9, !dbg !3954
  %17 = icmp slt i32 %15, %16, !dbg !3970
  br i1 %17, label %3, label %18, !dbg !3971, !llvm.loop !3972

18:                                               ; preds = %14, %0
  ret void, !dbg !3975
}

; Function Attrs: noimplicitfloat
declare !dbg !3976 dso_local i32 @BtlChar_GetCount(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3977 dso_local i32 @Port_TestHp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCtrl_TestFlag7(i32 noundef %0) local_unnamed_addr #0 !dbg !3978 {
    #dbg_value(i32 %0, !3980, !DIExpression(), !3982)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !3983
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3984
    #dbg_value(ptr addrspace(271) %3, !3981, !DIExpression(), !3982)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3985
  br i1 %4, label %7, label %5, !dbg !3987

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 7) #9, !dbg !3988
  br label %7, !dbg !3990

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !3982
  ret i32 %8, !dbg !3991
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetComboHits(i32 noundef %0) local_unnamed_addr #0 !dbg !3992 {
    #dbg_value(i32 %0, !3994, !DIExpression(), !3996)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !3997
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3998
    #dbg_value(ptr addrspace(271) %3, !3995, !DIExpression(), !3996)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3999
  br i1 %4, label %10, label %5, !dbg !4001

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !4002
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !4004
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 3396, !dbg !4005
  %9 = load i32, ptr %8, align 4, !dbg !4006
  br label %10, !dbg !4007

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !3996
  ret i32 %11, !dbg !4008
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_GetComboDamage(i32 noundef %0) local_unnamed_addr #0 !dbg !4009 {
    #dbg_value(i32 %0, !4011, !DIExpression(), !4014)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !4015
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4016
    #dbg_value(ptr addrspace(271) %3, !4012, !DIExpression(), !4014)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !4017
  br i1 %4, label %14, label %5, !dbg !4019

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !4020
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !4022
    #dbg_value(ptr addrspace(271) poison, !4013, !DIExpression(), !4014)
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %7, i32 noundef 237) #9, !dbg !4023
  %9 = icmp eq i32 %8, 0, !dbg !4025
  br i1 %9, label %10, label %14, !dbg !4026

10:                                               ; preds = %5
  %11 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !4027
    #dbg_value(ptr addrspace(271) %11, !4013, !DIExpression(), !4014)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3392, !dbg !4028
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !4029
  br label %14, !dbg !4030

14:                                               ; preds = %1, %5, %10
  %15 = phi i32 [ -1, %5 ], [ %13, %10 ], [ 0, %1 ], !dbg !4014
  ret i32 %15, !dbg !4031
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlSide_IsComboShown(i32 noundef %0) local_unnamed_addr #0 !dbg !4032 {
    #dbg_value(i32 %0, !4034, !DIExpression(), !4036)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !4037
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4038
    #dbg_value(ptr addrspace(271) %3, !4035, !DIExpression(), !4036)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !4039
  br i1 %4, label %12, label %5, !dbg !4041

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !4042
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !4044
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 3400, !dbg !4045
  %9 = load i32, ptr %8, align 4, !dbg !4045
  %10 = icmp sgt i32 %9, 0, !dbg !4046
  %11 = zext i1 %10 to i32, !dbg !4047
  br label %12, !dbg !4048

12:                                               ; preds = %1, %5
  %13 = phi i32 [ %11, %5 ], [ 0, %1 ], !dbg !4036
  ret i32 %13, !dbg !4049
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlSide_IsComboHitNew(i32 noundef %0) local_unnamed_addr #0 !dbg !4050 {
    #dbg_value(i32 %0, !4052, !DIExpression(), !4055)
  %2 = tail call ptr @BtlChar_FindBySide(i32 noundef %0) #9, !dbg !4056
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4057
    #dbg_value(ptr addrspace(271) %3, !4053, !DIExpression(), !4055)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !4058
  br i1 %4, label %20, label %5, !dbg !4060

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %2) #9, !dbg !4061
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #9, !dbg !4063
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !4064
    #dbg_value(ptr addrspace(271) %8, !4054, !DIExpression(), !4055)
  %9 = tail call i32 @BtlChar_IsFrozen(ptr noundef %7) #9, !dbg !4065
  %10 = icmp eq i32 %9, 0, !dbg !4067
  br i1 %10, label %11, label %20, !dbg !4068

11:                                               ; preds = %5
  %12 = tail call ptr @Battle_GetWork() #9, !dbg !4069
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 6640, !dbg !4071
  %14 = load i64, ptr %13, align 8, !dbg !4071
  %15 = and i64 %14, 8192, !dbg !4072
  %16 = icmp eq i64 %15, 0, !dbg !4073
  br i1 %16, label %17, label %20, !dbg !4074

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 3404, !dbg !4075
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !4076
  br label %20, !dbg !4077

20:                                               ; preds = %1, %11, %5, %17
  %21 = phi i32 [ 0, %11 ], [ 0, %5 ], [ %19, %17 ], [ 0, %1 ], !dbg !4055
  ret i32 %21, !dbg !4078
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryUseTechnique(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4079 {
    #dbg_value(i32 %0, !4081, !DIExpression(), !4086)
    #dbg_value(i32 %1, !4082, !DIExpression(), !4086)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4087
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4088
    #dbg_value(ptr addrspace(271) %4, !4083, !DIExpression(), !4086)
  %5 = tail call i32 @Port_StoryActive() #9, !dbg !4089
  %6 = icmp eq i32 %5, 0, !dbg !4091
  %7 = icmp eq ptr addrspace(271) %4, null
  %8 = select i1 %6, i1 true, i1 %7, !dbg !4092
  %9 = add i32 %1, -5, !dbg !4092
  %10 = icmp ult i32 %9, -3, !dbg !4092
  %11 = or i1 %10, %8, !dbg !4092
  br i1 %11, label %24, label %12, !dbg !4092

12:                                               ; preds = %2
  %13 = tail call i32 @BtlCtrl_UseTechnique(i32 noundef %0, i32 noundef %1) #11, !dbg !4093
  %14 = icmp eq i32 %13, 0, !dbg !4095
  br i1 %14, label %24, label %15, !dbg !4096

15:                                               ; preds = %12
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 250) #9, !dbg !4097
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 251) #9, !dbg !4098
    #dbg_value(i32 288, !4084, !DIExpression(), !4086)
    #dbg_value(i32 288, !4084, !DIExpression(), !4086)
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 288) #9, !dbg !4099
    #dbg_value(i32 289, !4084, !DIExpression(), !4086)
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 289) #9, !dbg !4099
    #dbg_value(i32 290, !4084, !DIExpression(), !4086)
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 290) #9, !dbg !4099
    #dbg_value(i32 291, !4084, !DIExpression(), !4086)
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 291) #9, !dbg !4099
    #dbg_value(i32 292, !4084, !DIExpression(), !4086)
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 292) #9, !dbg !4099
    #dbg_value(i32 293, !4084, !DIExpression(), !4086)
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 286) #9, !dbg !4101
  %16 = tail call i32 @BtlAct_GetTechniqueAction(ptr noundef %3, i32 noundef %1) #9, !dbg !4102
    #dbg_value(i32 %16, !4085, !DIExpression(), !4086)
  %17 = icmp eq i32 %1, 4, !dbg !4103
  br i1 %17, label %18, label %22, !dbg !4106

18:                                               ; preds = %15
  %19 = tail call i32 @Port_StoryUltimatePrelude(i32 noundef %0) #9, !dbg !4107
  %20 = icmp eq i32 %19, 0, !dbg !4108
  br i1 %20, label %22, label %21, !dbg !4109

21:                                               ; preds = %18
  tail call void @BtlAct_SetQueue(ptr noundef %3, i32 noundef 0, i32 noundef 261) #9, !dbg !4110
  tail call void @BtlAct_SetQueue(ptr noundef %3, i32 noundef 1, i32 noundef %16) #9, !dbg !4112
  br label %22, !dbg !4113

22:                                               ; preds = %15, %18, %21
  %23 = phi i32 [ 261, %21 ], [ %16, %18 ], [ %16, %15 ]
  tail call void @BtlAct_Request(ptr noundef %3, i32 noundef %23) #9, !dbg !4114
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.2, i32 noundef %0, i32 noundef %1, i32 noundef %16, i32 noundef 0) #9, !dbg !4115
  br label %24, !dbg !4117

24:                                               ; preds = %12, %2, %22
  %25 = phi i32 [ 0, %2 ], [ 1, %22 ], [ 0, %12 ], !dbg !4086
  ret i32 %25, !dbg !4118
}

; Function Attrs: noimplicitfloat
declare !dbg !4119 dso_local i32 @BtlAct_GetTechniqueAction(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4122 dso_local i32 @Port_StoryUltimatePrelude(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4123 dso_local void @BtlAct_SetQueue(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryReleaseActor(i32 noundef %0) local_unnamed_addr #0 !dbg !4126 {
    #dbg_value(i32 %0, !4128, !DIExpression(), !4131)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4132
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4133
    #dbg_value(ptr addrspace(271) %3, !4129, !DIExpression(), !4131)
  %4 = tail call i32 @Port_StoryActive() #9, !dbg !4134
  %5 = icmp ne i32 %4, 0, !dbg !4136
  %6 = icmp ne ptr addrspace(271) %3, null
  %7 = select i1 %5, i1 %6, i1 false, !dbg !4137
  br i1 %7, label %8, label %24, !dbg !4137

8:                                                ; preds = %1
  %9 = tail call i32 @BtlChar_IsDead(ptr noundef %2) #9, !dbg !4138
  %10 = icmp eq i32 %9, 0, !dbg !4139
  br i1 %10, label %11, label %24, !dbg !4140

11:                                               ; preds = %8
    #dbg_value(i32 %0, !2588, !DIExpression(), !4141)
  %12 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4143
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !4144
    #dbg_value(ptr addrspace(271) %13, !2589, !DIExpression(), !4141)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !4145
  br i1 %14, label %16, label %15, !dbg !4146

15:                                               ; preds = %11
  tail call void @BtlChar_ClearFlag(ptr noundef %12, i32 noundef 250) #9, !dbg !4147
  tail call void @BtlChar_SetFlag(ptr noundef %12, i32 noundef 251) #9, !dbg !4148
  br label %16, !dbg !4149

16:                                               ; preds = %11, %15
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 286) #9, !dbg !4150
  %17 = tail call i32 @Port_TargetHuman(i32 noundef %0) #9, !dbg !4151
  %18 = icmp eq i32 %17, 0, !dbg !4153
  br i1 %18, label %19, label %20, !dbg !4154

19:                                               ; preds = %16
  tail call void @BtlAiMgr_ResetSide(i32 noundef %0) #9, !dbg !4155
  br label %20, !dbg !4157

20:                                               ; preds = %19, %16
  %21 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #9, !dbg !4158
  %22 = icmp eq i32 %21, 4, !dbg !4160
  br i1 %22, label %23, label %24, !dbg !4161

23:                                               ; preds = %20
  tail call void @BtlAct_Request(ptr noundef %2, i32 noundef 11) #9, !dbg !4162
    #dbg_value(i32 66, !4130, !DIExpression(), !4131)
    #dbg_value(i32 66, !4130, !DIExpression(), !4131)
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 66) #9, !dbg !4165
    #dbg_value(i32 67, !4130, !DIExpression(), !4131)
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 67) #9, !dbg !4165
    #dbg_value(i32 68, !4130, !DIExpression(), !4131)
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 68) #9, !dbg !4165
    #dbg_value(i32 69, !4130, !DIExpression(), !4131)
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 69) #9, !dbg !4165
    #dbg_value(i32 70, !4130, !DIExpression(), !4131)
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 70) #9, !dbg !4165
    #dbg_value(i32 71, !4130, !DIExpression(), !4131)
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 296) #9, !dbg !4167
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 48) #9, !dbg !4168
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 254) #9, !dbg !4169
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 255) #9, !dbg !4170
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 257) #9, !dbg !4171
  tail call void @BtlChar_ClearFlag(ptr noundef %2, i32 noundef 258) #9, !dbg !4172
  br label %24, !dbg !4173

24:                                               ; preds = %20, %23, %1, %8
  ret void, !dbg !4174
}

; Function Attrs: noimplicitfloat
declare !dbg !4175 dso_local i32 @Port_TargetHuman(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4178 dso_local void @BtlAiMgr_ResetSide(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryResumeCombatActor(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !19 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4179
    #dbg_assign(i1 poison, !272, !DIExpression(), !4179, ptr %3, !DIExpression(), !4180)
  %4 = alloca %struct.Vec4, align 4
    #dbg_value(i32 %0, !269, !DIExpression(), !4180)
    #dbg_value(i32 %1, !270, !DIExpression(), !4180)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !4181
  %5 = icmp ugt i32 %0, 15, !dbg !4182
  br i1 %5, label %103, label %6, !dbg !4184

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4185
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !4186
    #dbg_value(ptr addrspace(271) %8, !271, !DIExpression(), !4180)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !4187
  br i1 %9, label %56, label %10, !dbg !4189

10:                                               ; preds = %6
  %11 = tail call i32 @BtlChar_IsDead(ptr noundef %7) #9, !dbg !4190
  %12 = icmp eq i32 %11, 0, !dbg !4191
  br i1 %12, label %13, label %45, !dbg !4192

13:                                               ; preds = %10
  %14 = tail call i32 @Port_TargetHuman(i32 noundef %0) #9, !dbg !4193
  %15 = icmp eq i32 %14, 0, !dbg !4194
  br i1 %15, label %16, label %45, !dbg !4195

16:                                               ; preds = %13
    #dbg_value(i32 %0, !227, !DIExpression(), !4196)
    #dbg_value(i32 %1, !228, !DIExpression(), !4196)
    #dbg_value(ptr %7, !229, !DIExpression(), !4196)
  %17 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #9, !dbg !4198
    #dbg_value(i32 %17, !230, !DIExpression(), !4196)
  %18 = zext nneg i32 %0 to i64, !dbg !4199
  %19 = getelementptr inbounds nuw i32, ptr @st_cpu_idle_report.reports, i64 %18, !dbg !4199
  %20 = load i32, ptr %19, align 4, !dbg !4199
  %21 = icmp sgt i32 %20, 11, !dbg !4201
  br i1 %21, label %23, label %22, !dbg !4202

22:                                               ; preds = %16
  switch i32 %17, label %23 [
    i32 67, label %25
    i32 15, label %25
    i32 12, label %25
    i32 11, label %25
    i32 7, label %25
    i32 4, label %25
  ], !dbg !4203

23:                                               ; preds = %22, %16
  %24 = getelementptr inbounds nuw i32, ptr @st_cpu_idle_report.ticks, i64 %18, !dbg !4204
  store i32 0, ptr %24, align 4, !dbg !4206
  br label %45, !dbg !4207

25:                                               ; preds = %22, %22, %22, %22, %22, %22
  %26 = getelementptr inbounds nuw i32, ptr @st_cpu_idle_report.ticks, i64 %18, !dbg !4208
  %27 = load i32, ptr %26, align 4, !dbg !4210
  %28 = add nsw i32 %27, 1, !dbg !4211
  store i32 %28, ptr %26, align 4, !dbg !4212
  %29 = icmp slt i32 %27, 89, !dbg !4213
  br i1 %29, label %45, label %30, !dbg !4214

30:                                               ; preds = %25
  store i32 0, ptr %26, align 4, !dbg !4215
  %31 = add nsw i32 %20, 1, !dbg !4216
  store i32 %31, ptr %19, align 4, !dbg !4217
  tail call void @Port_StoryAiAudit(i32 noundef range(i32 0, 16) %0, i32 noundef -1, i32 noundef -1) #9, !dbg !4218
  %32 = tail call i32 @BtlChar_TestFlag(ptr noundef %7, i32 noundef 250) #9, !dbg !4220
    #dbg_value(i32 %32, !231, !DIExpression(), !4221)
  %33 = tail call i32 @BtlChar_TestFlag(ptr noundef %7, i32 noundef 177) #9, !dbg !4222
    #dbg_value(i32 %33, !233, !DIExpression(), !4221)
  %34 = tail call i32 @BtlChar_TestFlag(ptr noundef %7, i32 noundef 287) #9, !dbg !4223
    #dbg_value(i32 %34, !234, !DIExpression(), !4221)
  %35 = tail call i32 @BtlChar_TestFlag(ptr noundef %7, i32 noundef 286) #9, !dbg !4224
    #dbg_value(i32 %35, !235, !DIExpression(), !4221)
  %36 = tail call i32 @Port_AssistHolding(i32 noundef range(i32 0, 16) %0) #9, !dbg !4225
    #dbg_value(i32 %36, !236, !DIExpression(), !4221)
  %37 = tail call i32 @Port_SequencePartner(i32 noundef range(i32 0, 16) %0) #9, !dbg !4226
    #dbg_value(i32 %37, !237, !DIExpression(), !4221)
  %38 = tail call i32 @BtlChar_IsFrozen(ptr noundef %7) #9, !dbg !4227
    #dbg_value(i32 %38, !238, !DIExpression(), !4221)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4728, !dbg !4228
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !4229
    #dbg_value(i32 %40, !239, !DIExpression(), !4221)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2380, !dbg !4230
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !4231
    #dbg_value(i32 %42, !240, !DIExpression(), !4221)
    #dbg_value(i32 %17, !241, !DIExpression(), !4221)
    #dbg_value(i32 %1, !242, !DIExpression(), !4221)
    #dbg_value(i32 %0, !243, !DIExpression(), !4221)
    #dbg_value(ptr @.str.10, !244, !DIExpression(), !4221)
  %43 = tail call ptr @__acrt_iob_func(i32 noundef 2) #9, !dbg !4232
    #dbg_value(ptr %43, !246, !DIExpression(), !4221)
  %44 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %43, ptr noundef nonnull @.str.10, i32 noundef range(i32 0, 16) %0, i32 noundef %1, i32 noundef %17, i32 noundef %42, i32 noundef %40, i32 noundef %38, i32 noundef %37, i32 noundef %36, i32 noundef %35, i32 noundef %34, i32 noundef %33, i32 noundef %32) #9, !dbg !4233
  br label %45, !dbg !4234

45:                                               ; preds = %10, %13, %23, %25, %30
  %46 = tail call i32 @BtlChar_IsDead(ptr noundef %7) #9, !dbg !4235
  %47 = icmp eq i32 %46, 0, !dbg !4237
  br i1 %47, label %48, label %56, !dbg !4238

48:                                               ; preds = %45
  %49 = tail call i32 @Port_TargetHuman(i32 noundef %0) #9, !dbg !4239
  %50 = icmp ne i32 %49, 0, !dbg !4240
  %51 = icmp slt i32 %1, 0
  %52 = or i1 %51, %50, !dbg !4241
  br i1 %52, label %56, label %53, !dbg !4241

53:                                               ; preds = %48
  %54 = tail call i32 @Port_SequencePartner(i32 noundef %0) #9, !dbg !4242
  %55 = icmp sgt i32 %54, -1, !dbg !4243
  br i1 %55, label %56, label %59, !dbg !4244

56:                                               ; preds = %6, %53, %48, %45
  %57 = zext nneg i32 %0 to i64, !dbg !4245
  %58 = getelementptr inbounds nuw i32, ptr @Port_StoryResumeCombatActor.wait, i64 %57, !dbg !4245
  store i32 0, ptr %58, align 4, !dbg !4247
  br label %103, !dbg !4248

59:                                               ; preds = %53
  %60 = tail call i32 @BtlChar_IsFrozen(ptr noundef %7) #9, !dbg !4249
  %61 = icmp eq i32 %60, 0, !dbg !4251
  br i1 %61, label %62, label %103, !dbg !4252

62:                                               ; preds = %59
  %63 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #9, !dbg !4253
    #dbg_value(i32 %63, !273, !DIExpression(), !4180)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !4254
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !4254
  call void @BtlCharApi_GetPos(i32 noundef %65, ptr noundef nonnull %3) #9, !dbg !4255
  switch i32 %63, label %66 [
    i32 4, label %68
    i32 15, label %72
    i32 12, label %72
    i32 11, label %72
  ], !dbg !4256

66:                                               ; preds = %62
  %67 = zext nneg i32 %0 to i64, !dbg !4258
  br label %93, !dbg !4256

68:                                               ; preds = %62
  call void @Port_StoryReleaseActor(i32 noundef %0) #11, !dbg !4261
  %69 = zext nneg i32 %0 to i64, !dbg !4263
  %70 = getelementptr inbounds nuw i32, ptr @Port_StoryResumeCombatActor.wait, i64 %69, !dbg !4263
  store i32 0, ptr %70, align 4, !dbg !4264
  %71 = getelementptr inbounds nuw %struct.Vec4, ptr @Port_StoryResumeCombatActor.last, i64 %69, !dbg !4265
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %71, ptr noundef nonnull align 4 dereferenceable(16) %3, i64 16, i1 false), !dbg !4266
  br label %103, !dbg !4267

72:                                               ; preds = %62, %62, %62
  %73 = load float, ptr %3, align 4, !dbg !4268
  %74 = zext nneg i32 %0 to i64, !dbg !4269
  %75 = getelementptr inbounds nuw %struct.Vec4, ptr @Port_StoryResumeCombatActor.last, i64 %74, !dbg !4269
  %76 = load float, ptr %75, align 16, !dbg !4270
  %77 = fsub float %73, %76, !dbg !4271
  store float %77, ptr %4, align 4, !dbg !4272
  %78 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !4272
  %79 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4273
  %80 = load float, ptr %79, align 4, !dbg !4273
  %81 = getelementptr inbounds nuw i8, ptr %75, i64 4, !dbg !4274
  %82 = load float, ptr %81, align 4, !dbg !4274
  %83 = fsub float %80, %82, !dbg !4275
  store float %83, ptr %78, align 4, !dbg !4272
  %84 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !4272
  %85 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !4276
  %86 = load float, ptr %85, align 4, !dbg !4276
  %87 = getelementptr inbounds nuw i8, ptr %75, i64 8, !dbg !4277
  %88 = load float, ptr %87, align 8, !dbg !4277
  %89 = fsub float %86, %88, !dbg !4278
  store float %89, ptr %84, align 4, !dbg !4272
  %90 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !4272
  store float 0.000000e+00, ptr %90, align 4, !dbg !4272
  %91 = call float @Vec3_Length(ptr noundef nonnull %4) #9, !dbg !4279
  %92 = fcmp ogt float %91, 0x3FA9999980000000, !dbg !4280
  br i1 %92, label %93, label %97, !dbg !4281

93:                                               ; preds = %66, %72
  %94 = phi i64 [ %67, %66 ], [ %74, %72 ], !dbg !4258
  %95 = getelementptr inbounds nuw i32, ptr @Port_StoryResumeCombatActor.wait, i64 %94, !dbg !4258
  store i32 0, ptr %95, align 4, !dbg !4282
  %96 = getelementptr inbounds nuw %struct.Vec4, ptr @Port_StoryResumeCombatActor.last, i64 %94, !dbg !4283
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %96, ptr noundef nonnull align 4 dereferenceable(16) %3, i64 16, i1 false), !dbg !4284
  br label %103, !dbg !4285

97:                                               ; preds = %72
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %75, ptr noundef nonnull align 4 dereferenceable(16) %3, i64 16, i1 false), !dbg !4286
  %98 = getelementptr inbounds nuw i32, ptr @Port_StoryResumeCombatActor.wait, i64 %74, !dbg !4287
  %99 = load i32, ptr %98, align 4, !dbg !4289
  %100 = add nsw i32 %99, 1, !dbg !4290
  store i32 %100, ptr %98, align 4, !dbg !4291
  %101 = icmp sgt i32 %99, 88, !dbg !4292
  br i1 %101, label %102, label %103, !dbg !4293

102:                                              ; preds = %97
  store i32 0, ptr %98, align 4, !dbg !4294
  call void @BtlAiMgr_ResetSide(i32 noundef %0) #9, !dbg !4296
  call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %0, i32 noundef %1, i32 noundef %63, i32 noundef 0) #9, !dbg !4297
  br label %103, !dbg !4299

103:                                              ; preds = %97, %102, %59, %2, %93, %68, %56
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !4300
  ret void, !dbg !4301
}

; Function Attrs: noimplicitfloat
declare !dbg !4302 dso_local i32 @Port_SequencePartner(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryActorProbe(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4303 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4317
    #dbg_assign(i1 poison, !4309, !DIExpression(), !4317, ptr %3, !DIExpression(), !4318)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !4319
    #dbg_assign(i1 poison, !4310, !DIExpression(), !4319, ptr %4, !DIExpression(), !4318)
    #dbg_value(i32 %0, !4305, !DIExpression(), !4318)
    #dbg_value(i32 %1, !4306, !DIExpression(), !4318)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4320
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !4321
    #dbg_value(ptr addrspace(271) %6, !4307, !DIExpression(), !4318)
  %7 = tail call i32 @Port_FighterObjId(i32 noundef %0) #9, !dbg !4322
    #dbg_value(i32 %7, !4308, !DIExpression(), !4318)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !4323
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !4323
  %8 = icmp eq ptr addrspace(271) %6, null, !dbg !4324
  %9 = icmp slt i32 %7, 0
  %10 = select i1 %8, i1 true, i1 %9, !dbg !4326
  br i1 %10, label %39, label %11, !dbg !4326

11:                                               ; preds = %2
  call void @BtlCharApi_GetPos(i32 noundef %7, ptr noundef nonnull %3) #9, !dbg !4327
  call void @BtlCharApi_GetRot(i32 noundef %7, ptr noundef nonnull %4) #9, !dbg !4328
  %12 = shl i32 %1, 8, !dbg !4329
  %13 = or i32 %12, %0, !dbg !4330
  %14 = load float, ptr %3, align 4, !dbg !4331
  %15 = fmul float %14, 1.000000e+01, !dbg !4332
  %16 = fptosi float %15 to i32, !dbg !4333
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4334
  %18 = load float, ptr %17, align 4, !dbg !4334
  %19 = fmul float %18, 1.000000e+01, !dbg !4335
  %20 = fptosi float %19 to i32, !dbg !4336
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !4337
  %22 = load float, ptr %21, align 4, !dbg !4337
  %23 = fmul float %22, 1.000000e+01, !dbg !4338
  %24 = fptosi float %23 to i32, !dbg !4339
  call void @Port_Dbg3(ptr noundef nonnull @.str.4, i32 noundef %13, i32 noundef %16, i32 noundef %20, i32 noundef %24) #9, !dbg !4340
  %25 = call i32 @BtlAct_GetCurrent(ptr noundef %5) #9, !dbg !4341
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !4342
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !4342
  %28 = shl i32 %27, 16, !dbg !4343
  %29 = or i32 %28, %25, !dbg !4344
    #dbg_value(i32 %29, !4311, !DIExpression(), !4345)
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !4346
  %31 = load float, ptr %30, align 4, !dbg !4346
  %32 = fmul float %31, 1.000000e+03, !dbg !4347
  %33 = fptosi float %32 to i32, !dbg !4348
    #dbg_value(i32 %33, !4313, !DIExpression(), !4345)
  %34 = load float, ptr %17, align 4, !dbg !4349
  %35 = call float @BtlCharApi_GetGroundY(i32 noundef %7) #9, !dbg !4350
  %36 = fsub float %34, %35, !dbg !4351
  %37 = fmul float %36, 1.000000e+01, !dbg !4352
  %38 = fptosi float %37 to i32, !dbg !4353
    #dbg_value(i32 %38, !4314, !DIExpression(), !4345)
    #dbg_value(i32 %13, !4315, !DIExpression(), !4345)
    #dbg_value(ptr @.str.5, !4316, !DIExpression(), !4345)
  call void @Port_Dbg3(ptr noundef nonnull @.str.5, i32 noundef %13, i32 noundef %38, i32 noundef %33, i32 noundef %29) #9, !dbg !4354
  br label %39, !dbg !4355

39:                                               ; preds = %2, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !4355
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !4355
  ret void, !dbg !4356
}

; Function Attrs: noimplicitfloat
declare !dbg !4357 dso_local i32 @Port_FighterObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4358 dso_local void @BtlCharApi_GetRot(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4359 dso_local float @BtlCharApi_GetGroundY(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryBeamProbe(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !4360 {
    #dbg_value(i32 %0, !4362, !DIExpression(), !4373)
    #dbg_value(i32 %1, !4363, !DIExpression(), !4373)
    #dbg_value(i32 %2, !4364, !DIExpression(), !4373)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4374
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !4375
    #dbg_value(ptr addrspace(271) %5, !4365, !DIExpression(), !4373)
  %6 = tail call ptr @BtlChar_Get(i32 noundef %1) #9, !dbg !4376
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4377
    #dbg_value(ptr addrspace(271) %7, !4366, !DIExpression(), !4373)
  %8 = icmp ne ptr addrspace(271) %5, null, !dbg !4378
  %9 = icmp ne ptr addrspace(271) %7, null
  %10 = select i1 %8, i1 %9, i1 false, !dbg !4380
  br i1 %10, label %11, label %32, !dbg !4380

11:                                               ; preds = %3
  %12 = tail call i32 @BtlAct_GetCurrent(ptr noundef %4) #9, !dbg !4381
  %13 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %12) #9, !dbg !4382
  %14 = tail call i32 @BtlAct_GetCurrent(ptr noundef %6) #9, !dbg !4383
  %15 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %14) #9, !dbg !4384
  %16 = shl i32 %15, 1, !dbg !4385
  %17 = or i32 %16, %13, !dbg !4386
    #dbg_value(i32 %17, !4367, !DIExpression(), !4387)
  %18 = tail call i32 @BtlAct_GetCurrent(ptr noundef %6) #9, !dbg !4388
  %19 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %6) #9, !dbg !4389
  %20 = shl i32 %19, 12, !dbg !4390
  %21 = or i32 %20, %18, !dbg !4391
  %22 = tail call i32 @BtlChar_TestFlag(ptr noundef %6, i32 noundef 170) #9, !dbg !4392
  %23 = shl i32 %22, 16, !dbg !4393
  %24 = or i32 %21, %23, !dbg !4394
    #dbg_value(i32 %24, !4369, !DIExpression(), !4387)
  %25 = tail call i32 @BtlAct_GetCurrent(ptr noundef %4) #9, !dbg !4395
  %26 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %4) #9, !dbg !4396
  %27 = shl i32 %26, 12, !dbg !4397
  %28 = or i32 %27, %25, !dbg !4398
  %29 = tail call i32 @BtlChar_TestFlag(ptr noundef %4, i32 noundef 170) #9, !dbg !4399
  %30 = shl i32 %29, 16, !dbg !4400
  %31 = or i32 %28, %30, !dbg !4401
    #dbg_value(i32 %31, !4370, !DIExpression(), !4387)
    #dbg_value(i32 %2, !4371, !DIExpression(), !4387)
    #dbg_value(ptr @.str.6, !4372, !DIExpression(), !4387)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.6, i32 noundef %2, i32 noundef %31, i32 noundef %24, i32 noundef %17) #9, !dbg !4402
  br label %32, !dbg !4403

32:                                               ; preds = %3, %11
  ret void, !dbg !4404
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryControlProbe(i32 noundef %0) local_unnamed_addr #0 !dbg !4405 {
    #dbg_value(i32 %0, !4407, !DIExpression(), !4463)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4464
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4465
    #dbg_value(ptr addrspace(271) %3, !4408, !DIExpression(), !4463)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !4466
  br i1 %4, label %30, label %5, !dbg !4468

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetPad(ptr noundef %2) #9, !dbg !4469
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4470
    #dbg_value(ptr addrspace(271) %7, !4409, !DIExpression(), !4463)
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 286) #9, !dbg !4471
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 287) #9, !dbg !4472
  %10 = shl i32 %9, 1, !dbg !4473
  %11 = or i32 %10, %8, !dbg !4474
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 177) #9, !dbg !4475
  %13 = shl i32 %12, 2, !dbg !4476
  %14 = or i32 %11, %13, !dbg !4477
  %15 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 250) #9, !dbg !4478
  %16 = shl i32 %15, 3, !dbg !4479
  %17 = or i32 %14, %16, !dbg !4480
    #dbg_value(i32 %17, !4456, !DIExpression(), !4463)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !4481
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !4481
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4728, !dbg !4482
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !4482
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.7, i32 noundef %0, i32 noundef %19, i32 noundef %21, i32 noundef %17) #9, !dbg !4483
  %22 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #9, !dbg !4484
    #dbg_value(i32 %22, !4457, !DIExpression(), !4485)
  %23 = tail call i32 @BtlInput_IsHeld(ptr noundef %2, i32 noundef -1) #9, !dbg !4486
    #dbg_value(i32 %23, !4459, !DIExpression(), !4485)
  %24 = icmp eq ptr addrspace(271) %7, null, !dbg !4487
  br i1 %24, label %28, label %25, !dbg !4488

25:                                               ; preds = %5
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 328, !dbg !4489
  %27 = load i32, ptr addrspace(271) %26, align 8, !dbg !4489
  br label %28, !dbg !4490

28:                                               ; preds = %5, %25
  %29 = phi i32 [ %27, %25 ], [ 0, %5 ], !dbg !4491
    #dbg_value(i32 %29, !4460, !DIExpression(), !4485)
    #dbg_value(i32 %0, !4461, !DIExpression(), !4485)
    #dbg_value(ptr @.str.8, !4462, !DIExpression(), !4485)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.8, i32 noundef %0, i32 noundef %29, i32 noundef %23, i32 noundef %22) #9, !dbg !4492
  br label %30, !dbg !4493

30:                                               ; preds = %1, %28
  ret void, !dbg !4494
}

; Function Attrs: noimplicitfloat
declare !dbg !4495 dso_local ptr @BtlChar_GetPad(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4499 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryClipReady(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !78 {
    #dbg_value(i32 %0, !82, !DIExpression(), !4500)
    #dbg_value(i32 %1, !83, !DIExpression(), !4500)
  %3 = load i32, ptr @Port_StoryClipReady.on, align 4, !dbg !4501
  %4 = icmp slt i32 %3, 0, !dbg !4503
  br i1 %4, label %5, label %9, !dbg !4504

5:                                                ; preds = %2
  %6 = tail call ptr @getenv(ptr noundef nonnull @.str.9) #9, !dbg !4505
  %7 = icmp ne ptr %6, null, !dbg !4506
  %8 = zext i1 %7 to i32, !dbg !4507
  store i32 %8, ptr @Port_StoryClipReady.on, align 4, !dbg !4508
  br label %9, !dbg !4509

9:                                                ; preds = %5, %2
  %10 = phi i32 [ %8, %5 ], [ %3, %2 ], !dbg !4510
  ret i32 %10, !dbg !4511
}

; Function Attrs: noimplicitfloat
declare !dbg !4512 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryHoldPose(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4515 {
    #dbg_value(i32 %0, !4517, !DIExpression(), !4520)
    #dbg_value(i32 %1, !4518, !DIExpression(), !4520)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4521
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4522
    #dbg_value(ptr addrspace(271) %4, !4519, !DIExpression(), !4520)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !4523
  br i1 %5, label %29, label %6, !dbg !4525

6:                                                ; preds = %2
  %7 = tail call i32 @Port_StoryActive() #9, !dbg !4526
  %8 = icmp eq i32 %7, 0, !dbg !4527
  br i1 %8, label %29, label %9, !dbg !4528

9:                                                ; preds = %6
  %10 = tail call i32 @BtlAct_GetCurrent(ptr noundef %3) #9, !dbg !4529
  %11 = icmp eq i32 %10, 4, !dbg !4532
  br i1 %11, label %12, label %15, !dbg !4533

12:                                               ; preds = %9
  %13 = tail call i32 @BtlAnim_GetId(ptr noundef %3) #9, !dbg !4534
  %14 = icmp eq i32 %13, %1, !dbg !4535
  br i1 %14, label %27, label %15, !dbg !4536

15:                                               ; preds = %12, %9
    #dbg_value(i32 %0, !2350, !DIExpression(), !4537)
    #dbg_value(i32 %1, !2351, !DIExpression(), !4537)
    #dbg_value(i32 0, !2352, !DIExpression(), !4537)
    #dbg_value(float 0x3FB9999980000000, !2353, !DIExpression(), !4537)
  %16 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4539
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !4540
    #dbg_value(ptr addrspace(271) %17, !2354, !DIExpression(), !4537)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !4541
  br i1 %18, label %29, label %19, !dbg !4542

19:                                               ; preds = %15
  %20 = tail call i32 @Port_StoryActive() #9, !dbg !4543
  %21 = icmp eq i32 %20, 0, !dbg !4544
  br i1 %21, label %23, label %22, !dbg !4545

22:                                               ; preds = %19
  tail call void @BtlChar_ClearFlag(ptr noundef %16, i32 noundef 251) #9, !dbg !4546
  br label %23, !dbg !4546

23:                                               ; preds = %22, %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 5456, !dbg !4547
  store i32 %1, ptr addrspace(271) %24, align 4, !dbg !4548
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 5460, !dbg !4549
  store float 0x3FB9999980000000, ptr addrspace(271) %25, align 4, !dbg !4550
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 5464, !dbg !4551
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !4552
  tail call void @BtlChar_SetHeldFlag(ptr noundef %16, i32 noundef 250) #9, !dbg !4553
  br label %29, !dbg !4554

27:                                               ; preds = %12
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 251) #9, !dbg !4555
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 250) #9, !dbg !4557
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5464, !dbg !4558
  store i32 0, ptr addrspace(271) %28, align 4, !dbg !4559
  br label %29

29:                                               ; preds = %23, %15, %27, %6, %2
  ret void, !dbg !4560
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryCaptureActorPose(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4561 {
    #dbg_value(i32 %0, !4565, !DIExpression(), !4572)
    #dbg_value(ptr %1, !4566, !DIExpression(), !4572)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4573
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4574
    #dbg_value(ptr addrspace(271) %4, !4567, !DIExpression(), !4572)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !4575
  br i1 %5, label %8, label %6, !dbg !4576

6:                                                ; preds = %2
    #dbg_value(ptr %1, !4568, !DIExpression(), !4577)
  %7 = tail call ptr @BtlChar_GetObj(ptr noundef %3) #9, !dbg !4578
    #dbg_value(ptr %7, !4571, !DIExpression(), !4577)
  tail call void @Port_StoryCaptureBodyPose(ptr noundef %7, ptr noundef %1) #9, !dbg !4579
  br label %8, !dbg !4580

8:                                                ; preds = %6, %2
  ret void, !dbg !4581
}

; Function Attrs: noimplicitfloat
declare !dbg !4582 dso_local void @Port_StoryCaptureBodyPose(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryCaptureCinematicPose(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4585 {
    #dbg_value(i32 %0, !4587, !DIExpression(), !4593)
    #dbg_value(ptr %1, !4588, !DIExpression(), !4593)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4594
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4595
    #dbg_value(ptr addrspace(271) %4, !4589, !DIExpression(), !4593)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !4596
  br i1 %5, label %8, label %6, !dbg !4597

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetObj(ptr noundef %3) #9, !dbg !4598
    #dbg_value(ptr addrspace(271) poison, !4590, !DIExpression(), !4599)
  tail call void @BtlAnim_JumpToEnd(ptr noundef %3) #9, !dbg !4600
  tail call void @BtlObjAnim_SamplePose(ptr noundef %7) #9, !dbg !4601
  tail call void @BtlChar_PoseToObj(ptr noundef %3, i32 noundef 1) #9, !dbg !4602
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %7) #9, !dbg !4603
  tail call void @Port_StoryCaptureBodyPose(ptr noundef %7, ptr noundef %1) #9, !dbg !4604
  br label %8, !dbg !4605

8:                                                ; preds = %6, %2
  ret void, !dbg !4606
}

; Function Attrs: noimplicitfloat
declare !dbg !4607 dso_local void @BtlAnim_JumpToEnd(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4610 dso_local void @BtlObjAnim_SamplePose(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4611 dso_local void @BtlChar_PoseToObj(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4614 dso_local void @BtlObjPose_CalcMatrices(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryCaptureStillPose(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4615 {
    #dbg_value(i32 %0, !4617, !DIExpression(), !4623)
    #dbg_value(i32 %1, !4618, !DIExpression(), !4623)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4624
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4625
    #dbg_value(ptr addrspace(271) %4, !4619, !DIExpression(), !4623)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !4626
  br i1 %5, label %36, label %6, !dbg !4628

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAnim_GetId(ptr noundef %3) #9, !dbg !4629
    #dbg_value(i32 %7, !4620, !DIExpression(), !4623)
  %8 = icmp ne i32 %1, 0, !dbg !4630
  %9 = icmp ne i32 %7, 214
  %10 = select i1 %8, i1 %9, i1 false, !dbg !4632
  br i1 %10, label %11, label %23, !dbg !4632

11:                                               ; preds = %6
    #dbg_value(i32 %0, !2350, !DIExpression(), !4633)
    #dbg_value(i32 214, !2351, !DIExpression(), !4633)
    #dbg_value(i32 0, !2352, !DIExpression(), !4633)
    #dbg_value(float 0.000000e+00, !2353, !DIExpression(), !4633)
  %12 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4636
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !4637
    #dbg_value(ptr addrspace(271) %13, !2354, !DIExpression(), !4633)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !4638
  br i1 %14, label %36, label %15, !dbg !4639

15:                                               ; preds = %11
  %16 = tail call i32 @Port_StoryActive() #9, !dbg !4640
  %17 = icmp eq i32 %16, 0, !dbg !4641
  br i1 %17, label %19, label %18, !dbg !4642

18:                                               ; preds = %15
  tail call void @BtlChar_ClearFlag(ptr noundef %12, i32 noundef 251) #9, !dbg !4643
  br label %19, !dbg !4643

19:                                               ; preds = %18, %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 5456, !dbg !4644
  store i32 214, ptr addrspace(271) %20, align 4, !dbg !4645
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 5460, !dbg !4646
  store float 0.000000e+00, ptr addrspace(271) %21, align 4, !dbg !4647
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 5464, !dbg !4648
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !4649
  tail call void @BtlChar_SetHeldFlag(ptr noundef %12, i32 noundef 250) #9, !dbg !4650
  br label %36, !dbg !4651

23:                                               ; preds = %6
  br i1 %8, label %32, label %24, !dbg !4652

24:                                               ; preds = %23
  %25 = add i32 %7, -215, !dbg !4654
  %26 = icmp ult i32 %25, -2, !dbg !4654
  br i1 %26, label %36, label %27, !dbg !4654

27:                                               ; preds = %24
  %28 = tail call float @BtlAnim_GetFrame(ptr noundef %3) #9, !dbg !4655
  %29 = fcmp olt float %28, 1.200000e+01, !dbg !4656
  br i1 %29, label %36, label %30, !dbg !4657

30:                                               ; preds = %27
  %31 = tail call ptr @BtlChar_GetObj(ptr noundef %3) #9, !dbg !4658
    #dbg_value(ptr addrspace(271) poison, !4621, !DIExpression(), !4659)
  br label %34, !dbg !4660

32:                                               ; preds = %23
  %33 = tail call ptr @BtlChar_GetObj(ptr noundef %3) #9, !dbg !4662
    #dbg_value(ptr addrspace(271) poison, !4621, !DIExpression(), !4659)
  tail call void @BtlAnim_JumpToEnd(ptr noundef %3) #9, !dbg !4663
  br label %34, !dbg !4663

34:                                               ; preds = %30, %32
  %35 = phi ptr [ %33, %32 ], [ %31, %30 ]
  tail call void @BtlObjAnim_SamplePose(ptr noundef %35) #9, !dbg !4664
  tail call void @BtlChar_PoseToObj(ptr noundef %3, i32 noundef 1) #9, !dbg !4665
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %35) #9, !dbg !4666
  tail call void @Port_StoryCaptureStillBodyPose(ptr noundef %35, i32 noundef %0) #9, !dbg !4667
  br label %36, !dbg !4668

36:                                               ; preds = %19, %11, %27, %24, %2, %34
  %37 = phi i32 [ 0, %27 ], [ 1, %34 ], [ 0, %2 ], [ 0, %24 ], [ 0, %11 ], [ 0, %19 ], !dbg !4623
  ret i32 %37, !dbg !4669
}

; Function Attrs: noimplicitfloat
declare !dbg !4670 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4673 dso_local void @Port_StoryCaptureStillBodyPose(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryFaceFrame(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !88 {
    #dbg_value(i32 %0, !92, !DIExpression(), !4674)
    #dbg_value(i32 %1, !93, !DIExpression(), !4674)
  %3 = icmp ugt i32 %0, 15, !dbg !4675
  br i1 %3, label %78, label %4, !dbg !4675

4:                                                ; preds = %2
  %5 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4677
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !4678
    #dbg_value(ptr addrspace(271) %6, !94, !DIExpression(), !4674)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !4679
  br i1 %7, label %78, label %8, !dbg !4680

8:                                                ; preds = %4
  %9 = tail call ptr @BtlChar_GetObj(ptr noundef %5) #9, !dbg !4681
    #dbg_value(ptr addrspace(271) poison, !207, !DIExpression(), !4674)
  %10 = tail call i32 @Port_FighterObjId(i32 noundef %0) #9, !dbg !4682
    #dbg_value(i32 %10, !209, !DIExpression(), !4683)
  %11 = tail call i32 @Port_StoryVisualObjectId(i32 noundef %0, i32 noundef %10) #9, !dbg !4684
    #dbg_value(i32 %11, !211, !DIExpression(), !4683)
  %12 = icmp eq i32 %11, %10, !dbg !4685
  br i1 %12, label %18, label %13, !dbg !4686

13:                                               ; preds = %8
  %14 = tail call ptr @BtlObj_Get(i32 noundef %11) #9, !dbg !4687
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !4688
    #dbg_value(ptr addrspace(271) %15, !212, !DIExpression(), !4689)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !4690
  %17 = select i1 %16, ptr %9, ptr %14, !dbg !4692
    #dbg_value(ptr addrspace(271) poison, !207, !DIExpression(), !4674)
  br label %18, !dbg !4693

18:                                               ; preds = %13, %8
  %19 = phi ptr [ %17, %13 ], [ %9, %8 ], !dbg !4674
    #dbg_value(ptr addrspace(271) poison, !207, !DIExpression(), !4674)
  %20 = shl nuw nsw i32 1, %0, !dbg !4694
  switch i32 %1, label %26 [
    i32 29, label %21
    i32 28, label %21
    i32 27, label %21
    i32 24, label %21
    i32 23, label %21
    i32 22, label %21
    i32 21, label %21
  ], !dbg !4696

21:                                               ; preds = %18, %18, %18, %18, %18, %18, %18
  tail call void @BtlObj_SetEyeFrame(ptr noundef %19, i32 noundef 2) #9, !dbg !4697
  %22 = load i32, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4699
  %23 = or i32 %22, %20, !dbg !4700
  store i32 %23, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4701
  %24 = add i32 %1, -27, !dbg !4702
  %25 = icmp ult i32 %24, 3, !dbg !4702
  br i1 %25, label %58, label %62, !dbg !4702

26:                                               ; preds = %18
  %27 = load i32, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4703
  %28 = and i32 %27, %20, !dbg !4705
  %29 = icmp eq i32 %28, 0, !dbg !4706
  br i1 %29, label %34, label %30, !dbg !4707

30:                                               ; preds = %26
  tail call void @BtlObj_SetEyeFrame(ptr noundef %19, i32 noundef 9) #9, !dbg !4708
  %31 = xor i32 %20, -1, !dbg !4710
  %32 = load i32, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4711
  %33 = and i32 %32, %31, !dbg !4712
  store i32 %33, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4713
  br label %34, !dbg !4714

34:                                               ; preds = %26, %30
    #dbg_value(i32 %1, !93, !DIExpression(), !4674)
  switch i32 %1, label %44 [
    i32 25, label %35
    i32 26, label %38
    i32 30, label %41
    i32 20, label %62
  ], !dbg !4715

35:                                               ; preds = %34
  tail call void @BtlObj_SetEyeFrame(ptr noundef %19, i32 noundef 0) #9, !dbg !4717
  %36 = load i32, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4719
  %37 = or i32 %36, %20, !dbg !4720
  store i32 %37, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4721
    #dbg_value(i32 6, !93, !DIExpression(), !4674)
  br label %62, !dbg !4722

38:                                               ; preds = %34
  tail call void @BtlObj_SetEyeFrame(ptr noundef %19, i32 noundef 3) #9, !dbg !4723
  %39 = load i32, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4726
  %40 = or i32 %39, %20, !dbg !4727
  store i32 %40, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4728
    #dbg_value(i32 6, !93, !DIExpression(), !4674)
  br label %62, !dbg !4729

41:                                               ; preds = %34
  tail call void @BtlObj_SetEyeFrame(ptr noundef %19, i32 noundef 3) #9, !dbg !4730
  %42 = load i32, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4733
  %43 = or i32 %42, %20, !dbg !4734
  store i32 %43, ptr @Port_StoryFaceFrame.eyeOwned, align 4, !dbg !4735
    #dbg_value(i32 3, !93, !DIExpression(), !4674)
  br label %62, !dbg !4736

44:                                               ; preds = %34
    #dbg_value(i32 %1, !93, !DIExpression(), !4674)
  %45 = icmp slt i32 %1, 0, !dbg !4737
  br i1 %45, label %46, label %54, !dbg !4739

46:                                               ; preds = %44
  %47 = load i32, ptr @Port_StoryFaceFrame.owned, align 4, !dbg !4740
  %48 = and i32 %47, %20, !dbg !4743
  %49 = icmp eq i32 %48, 0, !dbg !4744
  br i1 %49, label %78, label %50, !dbg !4745

50:                                               ; preds = %46
  tail call void @BtlObj_SetSubState(ptr noundef %19, i32 noundef 0, i32 noundef 0) #9, !dbg !4746
  %51 = xor i32 %20, -1, !dbg !4748
  %52 = load i32, ptr @Port_StoryFaceFrame.owned, align 4, !dbg !4749
  %53 = and i32 %52, %51, !dbg !4750
  br label %76, !dbg !4751

54:                                               ; preds = %44
  switch i32 %1, label %55 [
    i32 3, label %62
    i32 0, label %62
  ], !dbg !4752

55:                                               ; preds = %54
  %56 = add nsw i32 %1, -13, !dbg !4754
  %57 = icmp ult i32 %56, -8, !dbg !4754
  br i1 %57, label %78, label %62, !dbg !4754

58:                                               ; preds = %21
  %59 = zext nneg i32 %24 to i64, !dbg !4702
  %60 = getelementptr inbounds nuw i32, ptr @switch.table.Port_StoryFaceFrame, i64 %59, !dbg !4702
  %61 = load i32, ptr %60, align 4, !dbg !4702
  br label %62, !dbg !4702

62:                                               ; preds = %21, %58, %34, %35, %38, %41, %54, %54, %55
  %63 = phi i32 [ %1, %54 ], [ %1, %54 ], [ %1, %55 ], [ %61, %58 ], [ 3, %41 ], [ 6, %35 ], [ 6, %38 ], [ 10, %34 ], [ 8, %21 ], !dbg !4755
  %64 = tail call i32 @BtlObj_GetMouthMode(ptr noundef %19) #9, !dbg !4755
  %65 = icmp eq i32 %64, %63, !dbg !4756
  br i1 %65, label %72, label %66, !dbg !4757

66:                                               ; preds = %62
  %67 = tail call i32 @BtlObj_GetMouthMode(ptr noundef %19) #9, !dbg !4758
    #dbg_value(i32 %67, !215, !DIExpression(), !4759)
  %68 = add i32 %67, -9, !dbg !4760
  %69 = icmp ult i32 %68, 4, !dbg !4760
  br i1 %69, label %70, label %71, !dbg !4760

70:                                               ; preds = %66
  tail call void @BtlObj_SetSubState(ptr noundef %19, i32 noundef 0, i32 noundef 0) #9, !dbg !4762
  br label %71, !dbg !4762

71:                                               ; preds = %70, %66
  tail call void @BtlObj_SetSubState(ptr noundef %19, i32 noundef %63, i32 noundef 0) #9, !dbg !4763
  br label %72, !dbg !4764

72:                                               ; preds = %71, %62
  %73 = shl nuw nsw i32 1, %0, !dbg !4765
  %74 = load i32, ptr @Port_StoryFaceFrame.owned, align 4, !dbg !4766
  %75 = or i32 %74, %73, !dbg !4767
  br label %76, !dbg !4768

76:                                               ; preds = %72, %50
  %77 = phi i32 [ %53, %50 ], [ %75, %72 ]
  store i32 %77, ptr @Port_StoryFaceFrame.owned, align 4, !dbg !4674
  br label %78, !dbg !4769

78:                                               ; preds = %76, %55, %46, %2, %4
  ret void, !dbg !4769
}

; Function Attrs: noimplicitfloat
declare !dbg !4770 dso_local i32 @Port_StoryVisualObjectId(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4771 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4774 dso_local void @BtlObj_SetEyeFrame(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4777 dso_local void @BtlObj_SetSubState(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4780 dso_local i32 @BtlObj_GetMouthMode(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryNativeMovieActive(i32 noundef %0) local_unnamed_addr #0 !dbg !4781 {
    #dbg_value(i32 %0, !4783, !DIExpression(), !4786)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4787
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4788
    #dbg_value(ptr addrspace(271) %3, !4784, !DIExpression(), !4786)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !4789
  br i1 %4, label %16, label %5, !dbg !4791

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #9, !dbg !4792
    #dbg_value(i32 %6, !4785, !DIExpression(), !4786)
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 114) #9, !dbg !4793
  %8 = icmp eq i32 %7, 0, !dbg !4794
  br i1 %8, label %9, label %16, !dbg !4795

9:                                                ; preds = %5
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 115) #9, !dbg !4796
  %11 = icmp eq i32 %10, 0, !dbg !4797
  br i1 %11, label %12, label %16, !dbg !4798

12:                                               ; preds = %9
  %13 = add i32 %6, -298, !dbg !4799
  %14 = icmp ult i32 %13, 6, !dbg !4799
  %15 = zext i1 %14 to i32, !dbg !4800
  br label %16, !dbg !4801

16:                                               ; preds = %5, %9, %12, %1
  %17 = phi i32 [ 0, %1 ], [ 1, %9 ], [ 1, %5 ], [ %15, %12 ], !dbg !4786
  ret i32 %17, !dbg !4802
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryAcceptNativeVictim(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4803 {
    #dbg_value(i32 %0, !4805, !DIExpression(), !4808)
    #dbg_value(i32 %1, !4806, !DIExpression(), !4808)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4809
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4810
    #dbg_value(ptr addrspace(271) %4, !4807, !DIExpression(), !4808)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !4811
  %6 = add i32 %1, -5, !dbg !4813
  %7 = icmp ult i32 %6, -3, !dbg !4813
  %8 = or i1 %7, %5, !dbg !4813
  br i1 %8, label %11, label %9, !dbg !4813

9:                                                ; preds = %2
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 250) #9, !dbg !4814
  tail call void @BtlChar_ClearFlag(ptr noundef %3, i32 noundef 251) #9, !dbg !4815
  %10 = add nuw nsw i32 %1, 311, !dbg !4816
  tail call void @BtlAct_Request(ptr noundef %3, i32 noundef %10) #9, !dbg !4817
  br label %11, !dbg !4818

11:                                               ; preds = %2, %9
  ret void, !dbg !4819
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryCommitGroundedBody(i32 noundef %0) local_unnamed_addr #0 !dbg !4820 {
    #dbg_value(i32 %0, !4824, !DIExpression(), !4826)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4827
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4828
    #dbg_value(ptr addrspace(271) %3, !4825, !DIExpression(), !4826)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !4829
  br i1 %4, label %10, label %5, !dbg !4831

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_IsFrozen(ptr noundef %2) #9, !dbg !4832
  %7 = icmp eq i32 %6, 0, !dbg !4833
  br i1 %7, label %10, label %8, !dbg !4834

8:                                                ; preds = %5
  tail call void @BtlChar_PoseToObj(ptr noundef %2, i32 noundef 0) #9, !dbg !4835
  %9 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #9, !dbg !4837
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %9) #9, !dbg !4838
  br label %10, !dbg !4839

10:                                               ; preds = %8, %5, %1
  ret void, !dbg !4840
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_StorySampleMotionQ8(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !4841 {
    #dbg_value(i32 %0, !4845, !DIExpression(), !4852)
    #dbg_value(i32 %1, !4846, !DIExpression(), !4852)
    #dbg_value(i32 %2, !4847, !DIExpression(), !4852)
  %4 = icmp ugt i32 %0, 15, !dbg !4853
  br i1 %4, label %36, label %5, !dbg !4853

5:                                                ; preds = %3
  %6 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4855
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4856
    #dbg_value(ptr addrspace(271) %7, !4848, !DIExpression(), !4852)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !4857
  br i1 %8, label %36, label %9, !dbg !4859

9:                                                ; preds = %5
  %10 = tail call i32 @BtlAct_GetCurrent(ptr noundef %6) #9, !dbg !4860
  %11 = icmp eq i32 %10, 4, !dbg !4863
  br i1 %11, label %24, label %12, !dbg !4864

12:                                               ; preds = %9
    #dbg_value(i32 %0, !2350, !DIExpression(), !4865)
    #dbg_value(i32 %1, !2351, !DIExpression(), !4865)
    #dbg_value(i32 0, !2352, !DIExpression(), !4865)
    #dbg_value(float 0.000000e+00, !2353, !DIExpression(), !4865)
  %13 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4867
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !4868
    #dbg_value(ptr addrspace(271) %14, !2354, !DIExpression(), !4865)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !4869
  br i1 %15, label %24, label %16, !dbg !4870

16:                                               ; preds = %12
  %17 = tail call i32 @Port_StoryActive() #9, !dbg !4871
  %18 = icmp eq i32 %17, 0, !dbg !4872
  br i1 %18, label %20, label %19, !dbg !4873

19:                                               ; preds = %16
  tail call void @BtlChar_ClearFlag(ptr noundef %13, i32 noundef 251) #9, !dbg !4874
  br label %20, !dbg !4874

20:                                               ; preds = %19, %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 5456, !dbg !4875
  store i32 %1, ptr addrspace(271) %21, align 4, !dbg !4876
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 5460, !dbg !4877
  store float 0.000000e+00, ptr addrspace(271) %22, align 4, !dbg !4878
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 5464, !dbg !4879
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !4880
  tail call void @BtlChar_SetHeldFlag(ptr noundef %13, i32 noundef 250) #9, !dbg !4881
  br label %24, !dbg !4882

24:                                               ; preds = %20, %12, %9
  %25 = tail call i32 @BtlAnim_GetId(ptr noundef %6) #9, !dbg !4883
  %26 = icmp eq i32 %25, %1, !dbg !4885
  br i1 %26, label %28, label %27, !dbg !4886

27:                                               ; preds = %24
  tail call void @BtlAnim_Play(ptr noundef %6, i32 noundef %1, float noundef 0.000000e+00) #9, !dbg !4887
  br label %28, !dbg !4887

28:                                               ; preds = %27, %24
  %29 = tail call i32 @BtlAct_GetCurrent(ptr noundef %6) #9, !dbg !4888
  %30 = icmp eq i32 %29, 4, !dbg !4890
  br i1 %30, label %31, label %32, !dbg !4891

31:                                               ; preds = %28
  tail call void @BtlChar_ClearFlag(ptr noundef %6, i32 noundef 250) #9, !dbg !4892
  br label %32, !dbg !4892

32:                                               ; preds = %31, %28
  tail call void @BtlChar_ClearFlag(ptr noundef %6, i32 noundef 251) #9, !dbg !4893
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 5464, !dbg !4894
  store i32 0, ptr addrspace(271) %33, align 4, !dbg !4895
  tail call void @BtlChar_PoseToObj(ptr noundef %6, i32 noundef 0) #9, !dbg !4896
    #dbg_value(i32 %2, !4849, !DIExpression(), !4897)
  %34 = tail call ptr @BtlChar_GetObj(ptr noundef %6) #9, !dbg !4898
    #dbg_value(ptr %34, !4851, !DIExpression(), !4897)
  %35 = tail call i32 @Port_StorySampleObjectFrameQ8(ptr noundef %34, i32 noundef %2) #9, !dbg !4899
  br label %36, !dbg !4900

36:                                               ; preds = %5, %3, %32
  %37 = phi i32 [ 0, %3 ], [ %35, %32 ], [ 0, %5 ], !dbg !4852
  ret i32 %37, !dbg !4901
}

; Function Attrs: noimplicitfloat
declare !dbg !4902 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4905 dso_local i32 @Port_StorySampleObjectFrameQ8(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_StorySampleMotion(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !4908 {
    #dbg_value(i32 %0, !4910, !DIExpression(), !4913)
    #dbg_value(i32 %1, !4911, !DIExpression(), !4913)
    #dbg_value(i32 %2, !4912, !DIExpression(), !4913)
  %4 = shl nsw i32 %2, 8, !dbg !4914
  %5 = tail call i32 @Port_StorySampleMotionQ8(i32 noundef %0, i32 noundef %1, i32 noundef %4) #11, !dbg !4915
  ret i32 %5, !dbg !4916
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryCarryArm(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4917 {
    #dbg_value(i32 %0, !4919, !DIExpression(), !4922)
    #dbg_value(i32 %1, !4920, !DIExpression(), !4922)
  %3 = icmp ugt i32 %0, 15, !dbg !4923
  br i1 %3, label %13, label %4, !dbg !4923

4:                                                ; preds = %2
  %5 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4925
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !4926
    #dbg_value(ptr addrspace(271) %6, !4921, !DIExpression(), !4922)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !4927
  br i1 %7, label %13, label %8, !dbg !4929

8:                                                ; preds = %4
  %9 = icmp eq i32 %1, 0, !dbg !4930
  %10 = tail call ptr @BtlChar_GetObj(ptr noundef %5) #9, !dbg !4933
  br i1 %9, label %12, label %11, !dbg !4934

11:                                               ; preds = %8
  tail call void @Port_StoryCaptureCarryArm(ptr noundef %10) #9, !dbg !4935
  br label %13, !dbg !4935

12:                                               ; preds = %8
  tail call void @Port_StoryApplyCarryArm(ptr noundef %10) #9, !dbg !4936
  br label %13

13:                                               ; preds = %4, %12, %11, %2
  ret void, !dbg !4937
}

; Function Attrs: noimplicitfloat
declare !dbg !4938 dso_local void @Port_StoryCaptureCarryArm(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4939 dso_local void @Port_StoryApplyCarryArm(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_StoryLoopMotion(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !4940 {
    #dbg_value(i32 %0, !4942, !DIExpression(), !4947)
    #dbg_value(i32 %1, !4943, !DIExpression(), !4947)
    #dbg_value(i32 %2, !4944, !DIExpression(), !4947)
  %4 = icmp ugt i32 %0, 15, !dbg !4948
  %5 = icmp slt i32 %2, 0
  %6 = or i1 %4, %5, !dbg !4948
  br i1 %6, label %21, label %7, !dbg !4948

7:                                                ; preds = %3
    #dbg_value(i32 %0, !4910, !DIExpression(), !4950)
    #dbg_value(i32 %1, !4911, !DIExpression(), !4950)
    #dbg_value(i32 0, !4912, !DIExpression(), !4950)
  %8 = tail call i32 @Port_StorySampleMotionQ8(i32 noundef %0, i32 noundef %1, i32 noundef 0) #11, !dbg !4952
  %9 = icmp eq i32 %8, 0, !dbg !4953
  br i1 %9, label %21, label %10, !dbg !4954

10:                                               ; preds = %7
  %11 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4955
    #dbg_value(ptr addrspace(271) poison, !4945, !DIExpression(), !4947)
  %12 = tail call float @BtlAnim_GetLength(ptr noundef %11) #9, !dbg !4956
    #dbg_value(float %12, !4946, !DIExpression(), !4947)
  %13 = fcmp oge float %12, 1.000000e+00, !dbg !4957
  %14 = fcmp olt float %12, 1.000000e+04
  %15 = and i1 %13, %14, !dbg !4959
  br i1 %15, label %16, label %21, !dbg !4959

16:                                               ; preds = %10
  %17 = fptosi float %12 to i32, !dbg !4960
  %18 = srem i32 %2, %17, !dbg !4961
    #dbg_value(i32 %0, !4910, !DIExpression(), !4962)
    #dbg_value(i32 %1, !4911, !DIExpression(), !4962)
    #dbg_value(i32 %18, !4912, !DIExpression(), !4962)
  %19 = shl nsw i32 %18, 8, !dbg !4964
  %20 = tail call i32 @Port_StorySampleMotionQ8(i32 noundef %0, i32 noundef %1, i32 noundef %19) #11, !dbg !4965
  br label %21, !dbg !4966

21:                                               ; preds = %10, %3, %7, %16
  %22 = phi i32 [ 0, %3 ], [ %20, %16 ], [ 0, %7 ], [ 0, %10 ], !dbg !4947
  ret i32 %22, !dbg !4967
}

; Function Attrs: noimplicitfloat
declare !dbg !4968 dso_local float @BtlAnim_GetLength(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryImpactSound(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4969 {
    #dbg_value(i32 %0, !4971, !DIExpression(), !4974)
    #dbg_value(i32 %1, !4972, !DIExpression(), !4974)
  %3 = icmp ugt i32 %0, 15, !dbg !4975
  br i1 %3, label %9, label %4, !dbg !4975

4:                                                ; preds = %2
  %5 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !4977
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !4978
    #dbg_value(ptr addrspace(271) %6, !4973, !DIExpression(), !4974)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !4979
  br i1 %7, label %9, label %8, !dbg !4981

8:                                                ; preds = %4
  tail call void @BtlCharSnd_PlayCommonFar(ptr noundef %5, i32 noundef %1) #9, !dbg !4982
  br label %9, !dbg !4982

9:                                                ; preds = %4, %8, %2
  ret void, !dbg !4983
}

; Function Attrs: noimplicitfloat
declare !dbg !4984 dso_local void @BtlCharSnd_PlayCommonFar(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_StoryObjectJawQ12(ptr noundef readnone captures(address) %0) local_unnamed_addr #0 !dbg !4987 {
    #dbg_value(ptr %0, !4991, !DIExpression(), !4997)
  %2 = icmp eq ptr %0, null, !dbg !4998
  br i1 %2, label %23, label %3, !dbg !5000

3:                                                ; preds = %1
  %4 = tail call i32 @Port_StoryActive() #9, !dbg !5001
  %5 = icmp eq i32 %4, 0, !dbg !5002
  br i1 %5, label %23, label %6, !dbg !5003

6:                                                ; preds = %3
  %7 = tail call i32 @BtlChar_GetCount() #9, !dbg !5004
    #dbg_value(i32 %7, !4993, !DIExpression(), !4997)
  %8 = tail call i32 @llvm.smin.i32(i32 %7, i32 16), !dbg !5005
    #dbg_value(i32 %8, !4993, !DIExpression(), !4997)
    #dbg_value(i32 0, !4992, !DIExpression(), !4997)
  %9 = icmp sgt i32 %7, 0, !dbg !5007
  br i1 %9, label %10, label %23, !dbg !5008

10:                                               ; preds = %6, %20
  %11 = phi i32 [ %21, %20 ], [ 0, %6 ]
    #dbg_value(i32 %11, !4992, !DIExpression(), !4997)
  %12 = tail call ptr @BtlChar_Get(i32 noundef %11) #9, !dbg !5009
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !5010
    #dbg_value(ptr addrspace(271) %13, !4994, !DIExpression(), !5011)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !5012
  br i1 %14, label %20, label %15, !dbg !5014

15:                                               ; preds = %10
  %16 = tail call ptr @BtlChar_GetObj(ptr noundef %12) #9, !dbg !5015
  %17 = icmp eq ptr %16, %0, !dbg !5016
  br i1 %17, label %18, label %20, !dbg !5017

18:                                               ; preds = %15
  %19 = tail call i32 @Port_StoryJawQ12(i32 noundef %11) #9, !dbg !5018
  br label %23

20:                                               ; preds = %15, %10
  %21 = add nuw nsw i32 %11, 1, !dbg !5019
    #dbg_value(i32 %21, !4992, !DIExpression(), !4997)
  %22 = icmp eq i32 %21, %8, !dbg !5020
  br i1 %22, label %23, label %10, !dbg !5021, !llvm.loop !5022

23:                                               ; preds = %20, %6, %18, %1, %3
  %24 = phi i32 [ %19, %18 ], [ 0, %1 ], [ 0, %3 ], [ 0, %6 ], [ 0, %20 ], !dbg !4997
  ret i32 %24, !dbg !5025
}

; Function Attrs: noimplicitfloat
declare !dbg !5026 dso_local i32 @Port_StoryJawQ12(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StorySbcContact(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5027 {
    #dbg_value(i32 %0, !5029, !DIExpression(), !5032)
    #dbg_value(i32 %1, !5030, !DIExpression(), !5032)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !5033
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !5034
    #dbg_value(ptr addrspace(271) %4, !5031, !DIExpression(), !5032)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !5035
  br i1 %5, label %14, label %6, !dbg !5036

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAnim_GetId(ptr noundef %3) #9, !dbg !5037
  %8 = icmp eq i32 %7, 358, !dbg !5038
  br i1 %8, label %9, label %14, !dbg !5039

9:                                                ; preds = %6
  %10 = tail call float @BtlAnim_GetFrame(ptr noundef %3) #9, !dbg !5040
  %11 = sitofp i32 %1 to float, !dbg !5041
  %12 = fcmp oge float %10, %11, !dbg !5042
  %13 = zext i1 %12 to i32, !dbg !5043
  br label %14

14:                                               ; preds = %9, %6, %2
  %15 = phi i32 [ 0, %6 ], [ 0, %2 ], [ %13, %9 ], !dbg !5032
  ret i32 %15, !dbg !5044
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryResetSceneOffset(i32 noundef %0) local_unnamed_addr #0 !dbg !5045 {
    #dbg_value(i32 %0, !5047, !DIExpression(), !5052)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !5053
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5054
    #dbg_value(ptr addrspace(271) %3, !5048, !DIExpression(), !5052)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5055
  br i1 %4, label %10, label %5, !dbg !5056

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !5057
    #dbg_value(ptr addrspace(271) %6, !5049, !DIExpression(), !5058)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !5059
  store float 0.000000e+00, ptr addrspace(271) %7, align 4, !dbg !5060
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !5061
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !5062
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !5063
  store float 0.000000e+00, ptr addrspace(271) %9, align 4, !dbg !5064
  store float 0.000000e+00, ptr addrspace(271) %6, align 4, !dbg !5065
  br label %10, !dbg !5066

10:                                               ; preds = %5, %1
  ret void, !dbg !5067
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TeamShotPlace(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !5068 {
    #dbg_value(i32 %0, !5072, !DIExpression(), !5084)
    #dbg_value(ptr %1, !5073, !DIExpression(), !5084)
    #dbg_value(ptr %2, !5074, !DIExpression(), !5084)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !5085
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !5086
    #dbg_value(ptr addrspace(271) %5, !5075, !DIExpression(), !5084)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !5087
  br i1 %6, label %13, label %7, !dbg !5088

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !5089
    #dbg_value(ptr addrspace(271) %8, !5076, !DIExpression(), !5090)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 60, !dbg !5091
  store float 0.000000e+00, ptr addrspace(271) %9, align 4, !dbg !5092
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !5093
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !5094
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 52, !dbg !5095
  store float 0.000000e+00, ptr addrspace(271) %11, align 4, !dbg !5096
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !5097
  %12 = tail call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef %1) #9, !dbg !5098
    #dbg_value(i32 %12, !5079, !DIExpression(), !5099)
    #dbg_value(ptr %2, !5081, !DIExpression(), !5099)
    #dbg_value(ptr %1, !5082, !DIExpression(), !5099)
    #dbg_value(ptr addrspace(271) %5, !5083, !DIExpression(), !5099)
  tail call void @BtlChar_Place(ptr noundef %4, ptr noundef %1, ptr noundef %2, i32 noundef %12) #9, !dbg !5100
  tail call void @BtlChar_ClearSnapshots(ptr noundef %4) #9, !dbg !5101
  br label %13, !dbg !5102

13:                                               ; preds = %7, %3
  ret void, !dbg !5103
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryCommitSampledRoot(i32 noundef %0) local_unnamed_addr #0 !dbg !5104 {
    #dbg_value(i32 %0, !5106, !DIExpression(), !5108)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !5109
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5110
    #dbg_value(ptr addrspace(271) %3, !5107, !DIExpression(), !5108)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5111
  br i1 %4, label %7, label %5, !dbg !5113

5:                                                ; preds = %1
  tail call void @BtlChar_PoseToObj(ptr noundef %2, i32 noundef 0) #9, !dbg !5114
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #9, !dbg !5116
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %6) #9, !dbg !5117
  br label %7, !dbg !5118

7:                                                ; preds = %5, %1
  ret void, !dbg !5119
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_StorySampleOwnMotionQ8(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !5120 {
    #dbg_value(i32 %0, !5122, !DIExpression(), !5128)
    #dbg_value(i32 %1, !5123, !DIExpression(), !5128)
    #dbg_value(i32 %2, !5124, !DIExpression(), !5128)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !5129
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !5130
    #dbg_value(ptr addrspace(271) %5, !5125, !DIExpression(), !5128)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !5131
  br i1 %6, label %15, label %7, !dbg !5133

7:                                                ; preds = %3
  %8 = tail call i32 @BtlAnim_GetId(ptr noundef %4) #9, !dbg !5134
  %9 = icmp eq i32 %8, %1, !dbg !5135
    #dbg_value(i1 %9, !5126, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5128)
  %10 = tail call i32 @Port_StorySampleMotionQ8(i32 noundef %0, i32 noundef %1, i32 noundef %2) #11, !dbg !5136
  %11 = tail call ptr @BtlChar_GetObj(ptr noundef %4) #9, !dbg !5137
    #dbg_value(ptr addrspace(271) poison, !5127, !DIExpression(), !5128)
  br i1 %9, label %13, label %12, !dbg !5138

12:                                               ; preds = %7
  tail call void @BtlObjAnim_Play(ptr noundef %11, i32 noundef 0, i32 noundef %1, i32 noundef 1) #9, !dbg !5140
  br label %13, !dbg !5140

13:                                               ; preds = %12, %7
  %14 = tail call i32 @Port_StorySampleObjectFrameQ8(ptr noundef %11, i32 noundef %2) #9, !dbg !5141
  br label %15, !dbg !5142

15:                                               ; preds = %3, %13
  %16 = phi i32 [ %14, %13 ], [ 0, %3 ], !dbg !5128
  ret i32 %16, !dbg !5143
}

; Function Attrs: noimplicitfloat
declare !dbg !5144 dso_local void @BtlObjAnim_Play(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryHurtVoice(i32 noundef %0) local_unnamed_addr #0 !dbg !5147 {
    #dbg_value(i32 %0, !5149, !DIExpression(), !5157)
  %2 = tail call ptr @BtlChar_GetVoiceEntry(i32 noundef 1) #9, !dbg !5158
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5159
    #dbg_value(ptr addrspace(271) %3, !5150, !DIExpression(), !5157)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !5160
  %5 = icmp ne ptr %4, null, !dbg !5162
  %6 = icmp ne ptr addrspace(271) %3, null
  %7 = select i1 %5, i1 %6, i1 false, !dbg !5163
  br i1 %7, label %8, label %16, !dbg !5163

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2, !dbg !5164
  %10 = load i16, ptr addrspace(271) %9, align 2, !dbg !5164
  %11 = icmp sgt i16 %10, 0, !dbg !5165
  br i1 %11, label %12, label %16, !dbg !5166

12:                                               ; preds = %8
  %13 = load i16, ptr addrspace(271) %3, align 4, !dbg !5167
  %14 = sext i16 %13 to i32, !dbg !5168
  %15 = tail call i32 @Port_StoryVoiceHurt(i32 noundef %14) #9, !dbg !5169
  br label %16, !dbg !5169

16:                                               ; preds = %12, %8, %1
  ret void, !dbg !5170
}

; Function Attrs: noimplicitfloat
declare !dbg !5171 dso_local ptr @BtlChar_GetVoiceEntry(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5175 dso_local i32 @Port_StoryVoiceHurt(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 4) i32 @Port_StoryDiscPalette(i32 noundef %0) local_unnamed_addr #0 !dbg !5176 {
    #dbg_value(i32 %0, !5178, !DIExpression(), !5181)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !5182
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5183
    #dbg_value(ptr addrspace(271) %3, !5179, !DIExpression(), !5181)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5184
  br i1 %4, label %13, label %5, !dbg !5185

5:                                                ; preds = %1
  %6 = tail call i32 @BtlKiBlast_GetUnk3(ptr noundef %2) #9, !dbg !5186
    #dbg_value(i32 %6, !5180, !DIExpression(), !5181)
  %7 = add i32 %6, -2, !dbg !5187
  %8 = icmp ult i32 %7, 5, !dbg !5187
  br i1 %8, label %9, label %13, !dbg !5187

9:                                                ; preds = %5
  %10 = zext nneg i32 %7 to i64, !dbg !5187
  %11 = getelementptr inbounds nuw i32, ptr @switch.table.Port_StoryDiscPalette, i64 %10, !dbg !5187
  %12 = load i32, ptr %11, align 4, !dbg !5187
  br label %13, !dbg !5187

13:                                               ; preds = %5, %9, %1
  %14 = phi i32 [ %12, %9 ], [ 1, %1 ], [ 0, %5 ], !dbg !5188
  ret i32 %14, !dbg !5189
}

; Function Attrs: noimplicitfloat
declare !dbg !5190 dso_local i32 @BtlKiBlast_GetUnk3(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5191 dso_local void @Port_StoryAiAudit(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5194 dso_local i32 @Port_AssistHolding(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5195 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5198 dso_local i32 @fprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.ctpop.i32(i32) #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.cttz.i32(i32, i1 immarg) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #7

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!25}
!llvm.module.flags = !{!275, !276, !277, !278, !279, !280, !281}
!llvm.ident = !{!282}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1639, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "/src/src/battle/btl_capi_b.c", directory: "")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 192, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 24)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1645, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 200, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 25)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2313, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 23)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "wait", scope: !19, file: !2, line: 2351, type: !274, isLocal: true, isDefinition: true)
!19 = distinct !DISubprogram(name: "Port_StoryResumeCombatActor", scope: !2, file: !2, line: 2350, type: !20, scopeLine: 2350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !268, keyInstructions: true)
!20 = !DISubroutineType(types: !21)
!21 = !{null, !22, !22}
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !23, line: 17, baseType: !24)
!23 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bulma-ref")
!24 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!25 = distinct !DICompileUnit(language: DW_LANG_C89, file: !26, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !27, globals: !45, splitDebugInlining: false, nameTableKind: None)
!26 = !DIFile(filename: "/src/src/battle/btl_capi_b.c", directory: "/tmp/bulma-ref")
!27 = !{!28, !38, !39, !24, !41, !42, !34}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !30, line: 13, baseType: !31)
!30 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bulma-ref")
!31 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !30, line: 8, size: 128, elements: !32)
!32 = !{!33, !35, !36, !37}
!33 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !31, file: !30, line: 9, baseType: !34, size: 32)
!34 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !31, file: !30, line: 10, baseType: !34, size: 32, offset: 32)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !31, file: !30, line: 11, baseType: !34, size: 32, offset: 64)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !31, file: !30, line: 12, baseType: !34, size: 32, offset: 96)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !23, line: 21, baseType: !34)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !23, line: 18, baseType: !40)
!40 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !23, line: 14, baseType: !44)
!44 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!45 = !{!0, !7, !12, !17, !46, !51, !56, !59, !64, !66, !71, !76, !84, !86, !218, !220, !261, !263}
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(name: "last", scope: !19, file: !2, line: 2351, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 2048, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 16)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2365, type: !53, isLocal: true, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 272, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 34)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2377, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !49)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2378, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 144, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 18)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2383, type: !58, isLocal: true, isDefinition: true)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2393, type: !68, isLocal: true, isDefinition: true)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 19)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2394, type: !73, isLocal: true, isDefinition: true)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 15)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(name: "on", scope: !78, file: !2, line: 2403, type: !24, isLocal: true, isDefinition: true)
!78 = distinct !DISubprogram(name: "Port_StoryClipReady", scope: !2, file: !2, line: 2401, type: !79, scopeLine: 2401, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !81, keyInstructions: true)
!79 = !DISubroutineType(types: !80)
!80 = !{!24, !24, !24}
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "player", arg: 1, scope: !78, file: !2, line: 2401, type: !24)
!83 = !DILocalVariable(name: "anim", arg: 2, scope: !78, file: !2, line: 2401, type: !24)
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2403, type: !61, isLocal: true, isDefinition: true)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(name: "owned", scope: !88, file: !2, line: 2447, type: !40, isLocal: true, isDefinition: true)
!88 = distinct !DISubprogram(name: "Port_StoryFaceFrame", scope: !2, file: !2, line: 2446, type: !89, scopeLine: 2446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !91, keyInstructions: true)
!89 = !DISubroutineType(types: !90)
!90 = !{null, !24, !24}
!91 = !{!92, !93, !94, !207, !209, !211, !212, !215}
!92 = !DILocalVariable(name: "actor", arg: 1, scope: !88, file: !2, line: 2446, type: !24)
!93 = !DILocalVariable(name: "mode", arg: 2, scope: !88, file: !2, line: 2446, type: !24)
!94 = !DILocalVariable(name: "c", scope: !88, file: !2, line: 2447, type: !95)
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBChr", file: !97, line: 107, baseType: !98)
!97 = !DIFile(filename: "include/battle/btl_capi_b.h", directory: "/tmp/bulma-ref")
!98 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBChr", file: !97, line: 52, size: 45056, elements: !99)
!99 = !{!100, !101, !102, !103, !104, !116, !120, !124, !128, !129, !130, !134, !135, !136, !137, !138, !142, !143, !144, !148, !149, !153, !154, !155, !156, !157, !158, !159, !160, !164, !165, !166, !167, !168, !169, !173, !174, !178, !179, !183, !184, !185, !189, !190, !191, !195, !196, !197, !198, !199, !200, !201, !205, !206}
!100 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !98, file: !97, line: 53, baseType: !22, size: 32)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !98, file: !97, line: 54, baseType: !22, size: 32, offset: 32)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !98, file: !97, line: 55, baseType: !22, size: 32, offset: 64)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !98, file: !97, line: 56, baseType: !22, size: 32, offset: 96)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !98, file: !97, line: 57, baseType: !105, size: 1696, offset: 128)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBPose", file: !97, line: 49, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBPose", file: !97, line: 43, size: 1696, elements: !107)
!107 = !{!108, !109, !110, !114, !115}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !106, file: !97, line: 44, baseType: !29, size: 128)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !106, file: !97, line: 45, baseType: !29, size: 128, offset: 128)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !106, file: !97, line: 46, baseType: !111, size: 1408, offset: 256)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1408, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 176)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0_0", scope: !106, file: !97, line: 47, baseType: !43, size: 7, offset: 1664, flags: DIFlagBitField, extraData: i64 1664)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0_7", scope: !106, file: !97, line: 48, baseType: !43, size: 1, offset: 1671, flags: DIFlagBitField, extraData: i64 1664)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unkE4", scope: !98, file: !97, line: 58, baseType: !117, size: 9376, offset: 1824)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 9376, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 1172)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "keyMask", scope: !98, file: !97, line: 59, baseType: !121, size: 256, offset: 11200)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 256, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 8)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk598", scope: !98, file: !97, line: 60, baseType: !125, size: 8192, offset: 11456)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 8192, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 1024)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !98, file: !97, line: 61, baseType: !22, size: 32, offset: 19648)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "switchGauge", scope: !98, file: !97, line: 62, baseType: !22, size: 32, offset: 19680)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unk9A0", scope: !98, file: !97, line: 63, baseType: !131, size: 7424, offset: 19712)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 7424, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 928)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "comboDamage", scope: !98, file: !97, line: 64, baseType: !22, size: 32, offset: 27136)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "comboHits", scope: !98, file: !97, line: 65, baseType: !22, size: 32, offset: 27168)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "comboTimer", scope: !98, file: !97, line: 66, baseType: !22, size: 32, offset: 27200)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "comboNewHit", scope: !98, file: !97, line: 67, baseType: !22, size: 32, offset: 27232)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unkD50", scope: !98, file: !97, line: 68, baseType: !139, size: 256, offset: 27264)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 256, elements: !140)
!140 = !{!141}
!141 = !DISubrange(count: 32)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unkD70", scope: !98, file: !97, line: 69, baseType: !22, size: 32, offset: 27520)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "unkD74", scope: !98, file: !97, line: 70, baseType: !22, size: 32, offset: 27552)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unkD78", scope: !98, file: !97, line: 71, baseType: !145, size: 832, offset: 27584)
!145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 832, elements: !146)
!146 = !{!147}
!147 = !DISubrange(count: 104)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "blastShots", scope: !98, file: !97, line: 72, baseType: !22, size: 32, offset: 28416)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE4", scope: !98, file: !97, line: 73, baseType: !150, size: 224, offset: 28448)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 224, elements: !151)
!151 = !{!152}
!152 = !DISubrange(count: 28)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "dodges", scope: !98, file: !97, line: 74, baseType: !22, size: 32, offset: 28672)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "dodgesB", scope: !98, file: !97, line: 75, baseType: !22, size: 32, offset: 28704)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unkE08", scope: !98, file: !97, line: 76, baseType: !22, size: 32, offset: 28736)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "dodgeKind", scope: !98, file: !97, line: 77, baseType: !22, size: 32, offset: 28768)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unkE10", scope: !98, file: !97, line: 78, baseType: !22, size: 32, offset: 28800)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unkE14", scope: !98, file: !97, line: 79, baseType: !22, size: 32, offset: 28832)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unkE18", scope: !98, file: !97, line: 80, baseType: !139, size: 256, offset: 28864)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "slotOn", scope: !98, file: !97, line: 81, baseType: !161, size: 64, offset: 29120)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 64, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 2)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "unkE40", scope: !98, file: !97, line: 82, baseType: !22, size: 32, offset: 29184)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "unkE44", scope: !98, file: !97, line: 83, baseType: !38, size: 32, offset: 29216)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unkE48", scope: !98, file: !97, line: 84, baseType: !22, size: 32, offset: 29248)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountA", scope: !98, file: !97, line: 85, baseType: !22, size: 32, offset: 29280)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountB", scope: !98, file: !97, line: 86, baseType: !22, size: 32, offset: 29312)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unkE54", scope: !98, file: !97, line: 87, baseType: !170, size: 2784, offset: 29344)
!170 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 2784, elements: !171)
!171 = !{!172}
!172 = !DISubrange(count: 348)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "reactId", scope: !98, file: !97, line: 88, baseType: !22, size: 32, offset: 32128)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB4", scope: !98, file: !97, line: 89, baseType: !175, size: 352, offset: 32160)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 352, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 44)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "stunTimer", scope: !98, file: !97, line: 90, baseType: !22, size: 32, offset: 32512)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE4", scope: !98, file: !97, line: 91, baseType: !180, size: 1088, offset: 32544)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1088, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 136)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "unk106C", scope: !98, file: !97, line: 92, baseType: !22, size: 32, offset: 33632)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unk1070", scope: !98, file: !97, line: 93, baseType: !22, size: 32, offset: 33664)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unk1074", scope: !98, file: !97, line: 94, baseType: !186, size: 4320, offset: 33696)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 4320, elements: !187)
!187 = !{!188}
!188 = !DISubrange(count: 540)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk1290", scope: !98, file: !97, line: 95, baseType: !22, size: 32, offset: 38016)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unk1294", scope: !98, file: !97, line: 96, baseType: !22, size: 32, offset: 38048)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "unk1298", scope: !98, file: !97, line: 97, baseType: !192, size: 5568, offset: 38080)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 5568, elements: !193)
!193 = !{!194}
!194 = !DISubrange(count: 696)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !98, file: !97, line: 98, baseType: !22, size: 32, offset: 43648)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "motionBlend", scope: !98, file: !97, line: 99, baseType: !38, size: 32, offset: 43680)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "motionLoop", scope: !98, file: !97, line: 100, baseType: !22, size: 32, offset: 43712)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "unk155C", scope: !98, file: !97, line: 101, baseType: !22, size: 32, offset: 43744)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "warpPos", scope: !98, file: !97, line: 102, baseType: !29, size: 128, offset: 43776)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "warpRot", scope: !98, file: !97, line: 103, baseType: !29, size: 128, offset: 43904)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "unk1580", scope: !98, file: !97, line: 104, baseType: !202, size: 160, offset: 44032)
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 160, elements: !203)
!203 = !{!204}
!204 = !DISubrange(count: 20)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "switchPrompt", scope: !98, file: !97, line: 105, baseType: !22, size: 32, offset: 44192)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk1598", scope: !98, file: !97, line: 106, baseType: !145, size: 832, offset: 44224)
!207 = !DILocalVariable(name: "o", scope: !88, file: !2, line: 2447, type: !208)
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!209 = !DILocalVariable(name: "id", scope: !210, file: !2, line: 2452, type: !24)
!210 = distinct !DILexicalBlock(scope: !88, file: !2, line: 2452, column: 2)
!211 = !DILocalVariable(name: "visual", scope: !210, file: !2, line: 2452, type: !24)
!212 = !DILocalVariable(name: "v", scope: !213, file: !2, line: 2452, type: !208)
!213 = distinct !DILexicalBlock(scope: !214, file: !2, line: 2452, column: 187)
!214 = distinct !DILexicalBlock(scope: !210, file: !2, line: 2452, column: 176)
!215 = !DILocalVariable(name: "old", scope: !216, file: !2, line: 2465, type: !24)
!216 = distinct !DILexicalBlock(scope: !217, file: !2, line: 2464, column: 34)
!217 = distinct !DILexicalBlock(scope: !88, file: !2, line: 2464, column: 5)
!218 = !DIGlobalVariableExpression(var: !219, expr: !DIExpression())
!219 = distinct !DIGlobalVariable(name: "eyeOwned", scope: !88, file: !2, line: 2447, type: !40, isLocal: true, isDefinition: true)
!220 = !DIGlobalVariableExpression(var: !221, expr: !DIExpression())
!221 = distinct !DIGlobalVariable(name: "ticks", scope: !222, file: !2, line: 2341, type: !260, isLocal: true, isDefinition: true)
!222 = distinct !DISubprogram(name: "st_cpu_idle_report", scope: !2, file: !2, line: 2340, type: !223, scopeLine: 2340, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !226, keyInstructions: true)
!223 = !DISubroutineType(types: !224)
!224 = !{null, !24, !24, !225}
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!226 = !{!227, !228, !229, !230, !231, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !246}
!227 = !DILocalVariable(name: "actor", arg: 1, scope: !222, file: !2, line: 2340, type: !24)
!228 = !DILocalVariable(name: "enemy", arg: 2, scope: !222, file: !2, line: 2340, type: !24)
!229 = !DILocalVariable(name: "c", arg: 3, scope: !222, file: !2, line: 2340, type: !225)
!230 = !DILocalVariable(name: "a", scope: !222, file: !2, line: 2341, type: !24)
!231 = !DILocalVariable(name: "__r2l47", scope: !232, file: !2, line: 2345, type: !22)
!232 = distinct !DILexicalBlock(scope: !222, file: !2, line: 2345, column: 3)
!233 = !DILocalVariable(name: "__r2l48", scope: !232, file: !2, line: 2345, type: !22)
!234 = !DILocalVariable(name: "__r2l49", scope: !232, file: !2, line: 2345, type: !22)
!235 = !DILocalVariable(name: "__r2l50", scope: !232, file: !2, line: 2345, type: !22)
!236 = !DILocalVariable(name: "__r2l51", scope: !232, file: !2, line: 2345, type: !24)
!237 = !DILocalVariable(name: "__r2l52", scope: !232, file: !2, line: 2345, type: !24)
!238 = !DILocalVariable(name: "__r2l53", scope: !232, file: !2, line: 2345, type: !22)
!239 = !DILocalVariable(name: "__r2l54", scope: !232, file: !2, line: 2345, type: !24)
!240 = !DILocalVariable(name: "__r2l55", scope: !232, file: !2, line: 2345, type: !24)
!241 = !DILocalVariable(name: "__r2l56", scope: !232, file: !2, line: 2345, type: !24)
!242 = !DILocalVariable(name: "__r2l57", scope: !232, file: !2, line: 2345, type: !24)
!243 = !DILocalVariable(name: "__r2l58", scope: !232, file: !2, line: 2345, type: !24)
!244 = !DILocalVariable(name: "__r2l59", scope: !232, file: !2, line: 2345, type: !245)
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!246 = !DILocalVariable(name: "__r2l60", scope: !232, file: !2, line: 2345, type: !247)
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !248, size: 64)
!248 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !249, line: 34, baseType: !250)
!249 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!250 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !249, line: 24, size: 384, align: 64, elements: !251)
!251 = !{!252, !253, !254, !255, !256, !257, !258, !259}
!252 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !250, file: !249, line: 25, baseType: !245, size: 64)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !250, file: !249, line: 26, baseType: !24, size: 32, offset: 64)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !250, file: !249, line: 27, baseType: !245, size: 64, offset: 128)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !250, file: !249, line: 28, baseType: !24, size: 32, offset: 192)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !250, file: !249, line: 29, baseType: !24, size: 32, offset: 224)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !250, file: !249, line: 30, baseType: !24, size: 32, offset: 256)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !250, file: !249, line: 31, baseType: !24, size: 32, offset: 288)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !250, file: !249, line: 32, baseType: !245, size: 64, offset: 320)
!260 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 512, elements: !49)
!261 = !DIGlobalVariableExpression(var: !262, expr: !DIExpression())
!262 = distinct !DIGlobalVariable(name: "reports", scope: !222, file: !2, line: 2341, type: !260, isLocal: true, isDefinition: true)
!263 = !DIGlobalVariableExpression(var: !264, expr: !DIExpression())
!264 = distinct !DIGlobalVariable(scope: null, file: !2, line: 2345, type: !265, isLocal: true, isDefinition: true)
!265 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 968, elements: !266)
!266 = !{!267}
!267 = !DISubrange(count: 121)
!268 = !{!269, !270, !271, !272, !273}
!269 = !DILocalVariable(name: "player", arg: 1, scope: !19, file: !2, line: 2350, type: !22)
!270 = !DILocalVariable(name: "enemy", arg: 2, scope: !19, file: !2, line: 2350, type: !22)
!271 = !DILocalVariable(name: "c", scope: !19, file: !2, line: 2352, type: !95)
!272 = !DILocalVariable(name: "p", scope: !19, file: !2, line: 2352, type: !29)
!273 = !DILocalVariable(name: "action", scope: !19, file: !2, line: 2352, type: !22)
!274 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 512, elements: !49)
!275 = !{i32 7, !"Dwarf Version", i32 4}
!276 = !{i32 2, !"Debug Info Version", i32 3}
!277 = !{i32 1, !"wchar_size", i32 2}
!278 = !{i32 8, !"PIC Level", i32 2}
!279 = !{i32 7, !"uwtable", i32 2}
!280 = !{i32 1, !"MaxTLSAlign", i32 65536}
!281 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!282 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!283 = distinct !DISubprogram(name: "BtlCharApi_IsUnkCACPaired", scope: !2, file: !2, line: 105, type: !284, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !286, keyInstructions: true)
!284 = !DISubroutineType(types: !285)
!285 = !{!22, !22}
!286 = !{!287, !288, !289}
!287 = !DILocalVariable(name: "objId", arg: 1, scope: !283, file: !2, line: 105, type: !22)
!288 = !DILocalVariable(name: "chr", scope: !283, file: !2, line: 106, type: !95)
!289 = !DILocalVariable(name: "obj", scope: !283, file: !2, line: 107, type: !290)
!290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 32)
!291 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBObj", file: !97, line: 170, baseType: !292)
!292 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBObj", file: !97, line: 161, size: 25984, elements: !293)
!293 = !{!294, !298, !349, !350, !377, !396, !400, !401}
!294 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !292, file: !97, line: 162, baseType: !295, size: 18656)
!295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 18656, elements: !296)
!296 = !{!297}
!297 = !DISubrange(count: 2332)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !292, file: !97, line: 163, baseType: !299, size: 32, offset: 18656)
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !300, size: 32)
!300 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBParam", file: !97, line: 131, baseType: !301)
!301 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBParam", file: !97, line: 111, size: 1472, elements: !302)
!302 = !{!303, !306, !309, !313, !314, !315, !316, !320, !323, !324, !328, !332, !336, !337, !341, !342, !343, !347, !348}
!303 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !301, file: !97, line: 112, baseType: !304, size: 16)
!304 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !23, line: 16, baseType: !305)
!305 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !301, file: !97, line: 113, baseType: !307, size: 8, offset: 16)
!307 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !23, line: 13, baseType: !308)
!308 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "unk3", scope: !301, file: !97, line: 114, baseType: !310, size: 104, offset: 24)
!310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 104, elements: !311)
!311 = !{!312}
!312 = !DISubrange(count: 13)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !301, file: !97, line: 115, baseType: !22, size: 32, offset: 128)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !301, file: !97, line: 116, baseType: !22, size: 32, offset: 160)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !301, file: !97, line: 117, baseType: !22, size: 32, offset: 192)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !301, file: !97, line: 118, baseType: !317, size: 800, offset: 224)
!317 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 800, elements: !318)
!318 = !{!319}
!319 = !DISubrange(count: 100)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "blastLimit", scope: !301, file: !97, line: 119, baseType: !321, size: 16, offset: 1024)
!321 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !23, line: 15, baseType: !322)
!322 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "blastLimitB", scope: !301, file: !97, line: 120, baseType: !321, size: 16, offset: 1040)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !301, file: !97, line: 121, baseType: !325, size: 88, offset: 1056)
!325 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 88, elements: !326)
!326 = !{!327}
!327 = !DISubrange(count: 11)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "unk8F", scope: !301, file: !97, line: 122, baseType: !329, size: 72, offset: 1144)
!329 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 72, elements: !330)
!330 = !{!331}
!331 = !DISubrange(count: 9)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "transformId", scope: !301, file: !97, line: 123, baseType: !333, size: 32, offset: 1216)
!333 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 32, elements: !334)
!334 = !{!335}
!335 = !DISubrange(count: 4)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "transformCost", scope: !301, file: !97, line: 124, baseType: !333, size: 32, offset: 1248)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !301, file: !97, line: 125, baseType: !338, size: 96, offset: 1280)
!338 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 96, elements: !339)
!339 = !{!340}
!340 = !DISubrange(count: 12)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "transformSlot", scope: !301, file: !97, line: 126, baseType: !307, size: 8, offset: 1376)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "unkAD", scope: !301, file: !97, line: 127, baseType: !43, size: 8, offset: 1384)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "fusionCost", scope: !301, file: !97, line: 128, baseType: !344, size: 24, offset: 1392)
!344 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 24, elements: !345)
!345 = !{!346}
!346 = !DISubrange(count: 3)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "unkB1", scope: !301, file: !97, line: 129, baseType: !344, size: 24, offset: 1416)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "fusionId", scope: !301, file: !97, line: 130, baseType: !344, size: 24, offset: 1440)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "unk920", scope: !292, file: !97, line: 164, baseType: !338, size: 96, offset: 18688)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "skills", scope: !292, file: !97, line: 165, baseType: !351, size: 32, offset: 18784)
!351 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !352, size: 32)
!352 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBSkills", file: !97, line: 147, baseType: !353)
!353 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBSkills", file: !97, line: 136, size: 4448, elements: !354)
!354 = !{!355, !357, !358, !362, !366, !368, !369, !370, !372, !376}
!355 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !353, file: !97, line: 137, baseType: !356, size: 96)
!356 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 96, elements: !345)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !353, file: !97, line: 138, baseType: !356, size: 96, offset: 96)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !353, file: !97, line: 139, baseType: !359, size: 2336, offset: 192)
!359 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 2336, elements: !360)
!360 = !{!361}
!361 = !DISubrange(count: 292)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !353, file: !97, line: 140, baseType: !363, size: 40, offset: 2528)
!363 = !DICompositeType(tag: DW_TAG_array_type, baseType: !307, size: 40, elements: !364)
!364 = !{!365}
!365 = !DISubrange(count: 5)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "unk141", scope: !353, file: !97, line: 141, baseType: !367, size: 272, offset: 2568)
!367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 272, elements: !54)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !353, file: !97, line: 142, baseType: !363, size: 40, offset: 2840)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !353, file: !97, line: 143, baseType: !175, size: 352, offset: 2880)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "cost", scope: !353, file: !97, line: 144, baseType: !371, size: 160, offset: 3232)
!371 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 160, elements: !364)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "unk1A8", scope: !353, file: !97, line: 145, baseType: !373, size: 1016, offset: 3392)
!373 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1016, elements: !374)
!374 = !{!375}
!375 = !DISubrange(count: 127)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "unk227", scope: !353, file: !97, line: 146, baseType: !363, size: 40, offset: 4408)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "moves", scope: !292, file: !97, line: 166, baseType: !378, size: 32, offset: 18816)
!378 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !379, size: 32)
!379 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBMoves", file: !97, line: 158, baseType: !380)
!380 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBMoves", file: !97, line: 150, size: 1280, elements: !381)
!381 = !{!382, !384, !386, !388, !392, !394, !395}
!382 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !380, file: !97, line: 151, baseType: !383, size: 64)
!383 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 64, elements: !122)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !380, file: !97, line: 152, baseType: !385, size: 64, offset: 64)
!385 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 64, elements: !162)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !380, file: !97, line: 153, baseType: !387, size: 32, offset: 128)
!387 = !DICompositeType(tag: DW_TAG_array_type, baseType: !321, size: 32, elements: !162)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !380, file: !97, line: 154, baseType: !389, size: 1024, offset: 160)
!389 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1024, elements: !390)
!390 = !{!391}
!391 = !DISubrange(count: 128)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "stock", scope: !380, file: !97, line: 155, baseType: !393, size: 16, offset: 1184)
!393 = !DICompositeType(tag: DW_TAG_array_type, baseType: !307, size: 16, elements: !162)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "unk96", scope: !380, file: !97, line: 156, baseType: !383, size: 64, offset: 1200)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !380, file: !97, line: 157, baseType: !393, size: 16, offset: 1264)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "unk934", scope: !292, file: !97, line: 167, baseType: !397, size: 7104, offset: 18848)
!397 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 7104, elements: !398)
!398 = !{!399}
!399 = !DISubrange(count: 888)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAC", scope: !292, file: !97, line: 168, baseType: !307, size: 8, offset: 25952)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAD", scope: !292, file: !97, line: 169, baseType: !307, size: 8, offset: 25960)
!402 = !DILocation(line: 0, scope: !283)
!403 = !DILocation(line: 106, column: 40, scope: !283, atomGroup: 1, atomRank: 3)
!404 = !DILocation(line: 106, column: 40, scope: !283, atomGroup: 1, atomRank: 2)
!405 = !DILocation(line: 109, column: 13, scope: !406, atomGroup: 2, atomRank: 2)
!406 = distinct !DILexicalBlock(scope: !283, file: !2, line: 109, column: 9)
!407 = !DILocation(line: 109, column: 13, scope: !406, atomGroup: 2, atomRank: 1)
!408 = !DILocation(line: 110, column: 15, scope: !409, atomGroup: 3, atomRank: 3)
!409 = distinct !DILexicalBlock(scope: !406, file: !2, line: 109, column: 19)
!410 = !DILocation(line: 110, column: 15, scope: !409, atomGroup: 3, atomRank: 2)
!411 = !DILocation(line: 111, column: 17, scope: !412, atomGroup: 4, atomRank: 2)
!412 = distinct !DILexicalBlock(scope: !409, file: !2, line: 111, column: 13)
!413 = !DILocation(line: 111, column: 17, scope: !412, atomGroup: 4, atomRank: 1)
!414 = !DILocation(line: 112, column: 25, scope: !415)
!415 = distinct !DILexicalBlock(scope: !412, file: !2, line: 111, column: 23)
!416 = !DILocation(line: 112, column: 41, scope: !415)
!417 = !DILocation(line: 112, column: 32, scope: !415, atomGroup: 5, atomRank: 3)
!418 = !DILocation(line: 112, column: 32, scope: !415, atomGroup: 5, atomRank: 2)
!419 = !DILocation(line: 112, column: 13, scope: !415, atomGroup: 5, atomRank: 1)
!420 = !DILocation(line: 117, column: 1, scope: !283, atomGroup: 8, atomRank: 1)
!421 = !DISubprogram(name: "BtlChar_FindByObjId", scope: !2, file: !2, line: 16, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!422 = !DISubroutineType(types: !423)
!423 = !{!225, !22}
!424 = !DISubprogram(name: "BtlChar_GetObj", scope: !2, file: !2, line: 18, type: !425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!425 = !DISubroutineType(types: !426)
!426 = !{!427, !225}
!427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 64)
!428 = distinct !DISubprogram(name: "BtlCharApi_GetAction", scope: !2, file: !2, line: 120, type: !284, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !429, keyInstructions: true)
!429 = !{!430, !431}
!430 = !DILocalVariable(name: "objId", arg: 1, scope: !428, file: !2, line: 120, type: !22)
!431 = !DILocalVariable(name: "chr", scope: !428, file: !2, line: 121, type: !95)
!432 = !DILocation(line: 0, scope: !428)
!433 = !DILocation(line: 121, column: 40, scope: !428, atomGroup: 1, atomRank: 3)
!434 = !DILocation(line: 121, column: 40, scope: !428, atomGroup: 1, atomRank: 2)
!435 = !DILocation(line: 123, column: 13, scope: !436, atomGroup: 2, atomRank: 2)
!436 = distinct !DILexicalBlock(scope: !428, file: !2, line: 123, column: 9)
!437 = !DILocation(line: 123, column: 13, scope: !436, atomGroup: 2, atomRank: 1)
!438 = !DILocation(line: 124, column: 16, scope: !439, atomGroup: 3, atomRank: 2)
!439 = distinct !DILexicalBlock(scope: !436, file: !2, line: 123, column: 19)
!440 = !DILocation(line: 124, column: 9, scope: !439, atomGroup: 3, atomRank: 1)
!441 = !DILocation(line: 127, column: 1, scope: !428, atomGroup: 5, atomRank: 1)
!442 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !2, file: !2, line: 30, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!443 = !DISubroutineType(types: !444)
!444 = !{!22, !225}
!445 = distinct !DISubprogram(name: "BtlCharApi_GetBlastShots", scope: !2, file: !2, line: 130, type: !284, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !446, keyInstructions: true)
!446 = !{!447, !448}
!447 = !DILocalVariable(name: "objId", arg: 1, scope: !445, file: !2, line: 130, type: !22)
!448 = !DILocalVariable(name: "chr", scope: !445, file: !2, line: 131, type: !95)
!449 = !DILocation(line: 0, scope: !445)
!450 = !DILocation(line: 131, column: 40, scope: !445, atomGroup: 1, atomRank: 3)
!451 = !DILocation(line: 131, column: 40, scope: !445, atomGroup: 1, atomRank: 2)
!452 = !DILocation(line: 133, column: 13, scope: !453, atomGroup: 2, atomRank: 2)
!453 = distinct !DILexicalBlock(scope: !445, file: !2, line: 133, column: 9)
!454 = !DILocation(line: 133, column: 13, scope: !453, atomGroup: 2, atomRank: 1)
!455 = !DILocation(line: 134, column: 21, scope: !456)
!456 = distinct !DILexicalBlock(scope: !453, file: !2, line: 133, column: 19)
!457 = !DILocation(line: 134, column: 21, scope: !456, atomGroup: 3, atomRank: 2)
!458 = !DILocation(line: 134, column: 9, scope: !456, atomGroup: 3, atomRank: 1)
!459 = !DILocation(line: 137, column: 1, scope: !445, atomGroup: 5, atomRank: 1)
!460 = distinct !DISubprogram(name: "BtlCharApi_GetBlastRoom", scope: !2, file: !2, line: 140, type: !284, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !461, keyInstructions: true)
!461 = !{!462, !463, !464, !465, !466}
!462 = !DILocalVariable(name: "objId", arg: 1, scope: !460, file: !2, line: 140, type: !22)
!463 = !DILocalVariable(name: "chr", scope: !460, file: !2, line: 141, type: !95)
!464 = !DILocalVariable(name: "count", scope: !460, file: !2, line: 142, type: !22)
!465 = !DILocalVariable(name: "left", scope: !460, file: !2, line: 143, type: !22)
!466 = !DILocalVariable(name: "room", scope: !460, file: !2, line: 144, type: !22)
!467 = distinct !DIAssignID()
!468 = !DILocation(line: 0, scope: !460)
!469 = !DILocation(line: 141, column: 40, scope: !460, atomGroup: 1, atomRank: 3)
!470 = !DILocation(line: 141, column: 40, scope: !460, atomGroup: 1, atomRank: 2)
!471 = !DILocation(line: 142, column: 5, scope: !460)
!472 = !DILocation(line: 146, column: 13, scope: !473, atomGroup: 2, atomRank: 2)
!473 = distinct !DILexicalBlock(scope: !460, file: !2, line: 146, column: 9)
!474 = !DILocation(line: 146, column: 13, scope: !473, atomGroup: 2, atomRank: 1)
!475 = !DILocation(line: 147, column: 16, scope: !476)
!476 = distinct !DILexicalBlock(scope: !473, file: !2, line: 146, column: 19)
!477 = !DILocation(line: 147, column: 48, scope: !476)
!478 = !DILocation(line: 147, column: 41, scope: !476, atomGroup: 3, atomRank: 2)
!479 = !DILocation(line: 148, column: 9, scope: !476)
!480 = !DILocation(line: 149, column: 16, scope: !476)
!481 = !DILocation(line: 149, column: 43, scope: !476)
!482 = !DILocation(line: 149, column: 41, scope: !476, atomGroup: 4, atomRank: 2)
!483 = !DILocation(line: 150, column: 18, scope: !484, atomGroup: 5, atomRank: 1)
!484 = distinct !DILexicalBlock(scope: !476, file: !2, line: 150, column: 13)
!485 = !DILocation(line: 153, column: 9, scope: !476, atomGroup: 7, atomRank: 1)
!486 = !DILocation(line: 156, column: 1, scope: !460)
!487 = !DILocation(line: 156, column: 1, scope: !460, atomGroup: 9, atomRank: 1)
!488 = !DISubprogram(name: "BtlParam_GetCount80", scope: !2, file: !2, line: 86, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!489 = !DISubprogram(name: "BtlMove_CanFireBlast", scope: !2, file: !2, line: 53, type: !490, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!490 = !DISubroutineType(types: !491)
!491 = !{!22, !225, !22, !492}
!492 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!493 = distinct !DISubprogram(name: "BtlCharApi_HasBlastLimit", scope: !2, file: !2, line: 159, type: !284, scopeLine: 159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !494, keyInstructions: true)
!494 = !{!495, !496}
!495 = !DILocalVariable(name: "objId", arg: 1, scope: !493, file: !2, line: 159, type: !22)
!496 = !DILocalVariable(name: "chr", scope: !493, file: !2, line: 160, type: !95)
!497 = !DILocation(line: 0, scope: !493)
!498 = !DILocation(line: 160, column: 40, scope: !493, atomGroup: 1, atomRank: 3)
!499 = !DILocation(line: 160, column: 40, scope: !493, atomGroup: 1, atomRank: 2)
!500 = !DILocation(line: 162, column: 13, scope: !501, atomGroup: 2, atomRank: 2)
!501 = distinct !DILexicalBlock(scope: !493, file: !2, line: 162, column: 9)
!502 = !DILocation(line: 162, column: 13, scope: !501, atomGroup: 2, atomRank: 1)
!503 = !DILocation(line: 163, column: 16, scope: !504)
!504 = distinct !DILexicalBlock(scope: !501, file: !2, line: 162, column: 19)
!505 = !DILocation(line: 163, column: 41, scope: !504, atomGroup: 3, atomRank: 3)
!506 = !DILocation(line: 163, column: 41, scope: !504, atomGroup: 3, atomRank: 2)
!507 = !DILocation(line: 163, column: 9, scope: !504, atomGroup: 3, atomRank: 1)
!508 = !DILocation(line: 166, column: 1, scope: !493, atomGroup: 5, atomRank: 1)
!509 = distinct !DISubprogram(name: "BtlCharApi_GetBlastRoomB", scope: !2, file: !2, line: 169, type: !284, scopeLine: 169, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !510, keyInstructions: true)
!510 = !{!511, !512, !513, !514, !515}
!511 = !DILocalVariable(name: "objId", arg: 1, scope: !509, file: !2, line: 169, type: !22)
!512 = !DILocalVariable(name: "chr", scope: !509, file: !2, line: 170, type: !95)
!513 = !DILocalVariable(name: "count", scope: !509, file: !2, line: 171, type: !22)
!514 = !DILocalVariable(name: "left", scope: !509, file: !2, line: 172, type: !22)
!515 = !DILocalVariable(name: "room", scope: !509, file: !2, line: 173, type: !22)
!516 = distinct !DIAssignID()
!517 = !DILocation(line: 0, scope: !509)
!518 = !DILocation(line: 170, column: 40, scope: !509, atomGroup: 1, atomRank: 3)
!519 = !DILocation(line: 170, column: 40, scope: !509, atomGroup: 1, atomRank: 2)
!520 = !DILocation(line: 171, column: 5, scope: !509)
!521 = !DILocation(line: 175, column: 13, scope: !522, atomGroup: 2, atomRank: 2)
!522 = distinct !DILexicalBlock(scope: !509, file: !2, line: 175, column: 9)
!523 = !DILocation(line: 175, column: 13, scope: !522, atomGroup: 2, atomRank: 1)
!524 = !DILocation(line: 176, column: 16, scope: !525)
!525 = distinct !DILexicalBlock(scope: !522, file: !2, line: 175, column: 19)
!526 = !DILocation(line: 176, column: 48, scope: !525)
!527 = !DILocation(line: 176, column: 41, scope: !525, atomGroup: 3, atomRank: 2)
!528 = !DILocation(line: 177, column: 9, scope: !525)
!529 = !DILocation(line: 178, column: 16, scope: !525)
!530 = !DILocation(line: 178, column: 41, scope: !525)
!531 = !DILocation(line: 178, column: 39, scope: !525, atomGroup: 4, atomRank: 2)
!532 = !DILocation(line: 179, column: 18, scope: !533, atomGroup: 5, atomRank: 1)
!533 = distinct !DILexicalBlock(scope: !525, file: !2, line: 179, column: 13)
!534 = !DILocation(line: 182, column: 9, scope: !525, atomGroup: 7, atomRank: 1)
!535 = !DILocation(line: 185, column: 1, scope: !509)
!536 = !DILocation(line: 185, column: 1, scope: !509, atomGroup: 9, atomRank: 1)
!537 = !DISubprogram(name: "BtlParam_GetUnk82", scope: !2, file: !2, line: 87, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!538 = distinct !DISubprogram(name: "BtlCharApi_TestFlag66", scope: !2, file: !2, line: 188, type: !284, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !539, keyInstructions: true)
!539 = !{!540, !541}
!540 = !DILocalVariable(name: "objId", arg: 1, scope: !538, file: !2, line: 188, type: !22)
!541 = !DILocalVariable(name: "chr", scope: !538, file: !2, line: 189, type: !95)
!542 = !DILocation(line: 0, scope: !538)
!543 = !DILocation(line: 189, column: 40, scope: !538, atomGroup: 1, atomRank: 3)
!544 = !DILocation(line: 189, column: 40, scope: !538, atomGroup: 1, atomRank: 2)
!545 = !DILocation(line: 191, column: 13, scope: !546, atomGroup: 2, atomRank: 2)
!546 = distinct !DILexicalBlock(scope: !538, file: !2, line: 191, column: 9)
!547 = !DILocation(line: 191, column: 13, scope: !546, atomGroup: 2, atomRank: 1)
!548 = !DILocation(line: 192, column: 16, scope: !549, atomGroup: 3, atomRank: 2)
!549 = distinct !DILexicalBlock(scope: !546, file: !2, line: 191, column: 19)
!550 = !DILocation(line: 192, column: 9, scope: !549, atomGroup: 3, atomRank: 1)
!551 = !DILocation(line: 195, column: 1, scope: !538, atomGroup: 5, atomRank: 1)
!552 = !DISubprogram(name: "BtlChar_TestFlag", scope: !2, file: !2, line: 20, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!553 = !DISubroutineType(types: !554)
!554 = !{!22, !225, !22}
!555 = distinct !DISubprogram(name: "BtlCharApi_SkipBlastRec", scope: !2, file: !2, line: 198, type: !556, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !599, keyInstructions: true)
!556 = !DISubroutineType(types: !557)
!557 = !{!22, !22, !558, !22}
!558 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !559, size: 64)
!559 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBBlastRec", file: !97, line: 199, baseType: !560)
!560 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBBlastRec", file: !97, line: 184, size: 3200, elements: !561)
!561 = !{!562, !563, !564, !565, !567, !571, !572, !573, !574, !575, !581, !593, !597, !598}
!562 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !560, file: !97, line: 185, baseType: !22, size: 32)
!563 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !560, file: !97, line: 186, baseType: !383, size: 64, offset: 32)
!564 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !560, file: !97, line: 187, baseType: !22, size: 32, offset: 96)
!565 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !560, file: !97, line: 188, baseType: !566, size: 128, offset: 128)
!566 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 128, elements: !49)
!567 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !560, file: !97, line: 189, baseType: !568, size: 128, offset: 256)
!568 = !DICompositeType(tag: DW_TAG_array_type, baseType: !569, size: 128, elements: !162)
!569 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !23, line: 20, baseType: !570)
!570 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!571 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !560, file: !97, line: 190, baseType: !29, size: 128, offset: 384)
!572 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !560, file: !97, line: 191, baseType: !202, size: 160, offset: 512)
!573 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !560, file: !97, line: 192, baseType: !22, size: 32, offset: 672)
!574 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !560, file: !97, line: 193, baseType: !338, size: 96, offset: 704)
!575 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !560, file: !97, line: 194, baseType: !576, size: 32, offset: 800)
!576 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !577, size: 32)
!577 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBBlastSrc", file: !97, line: 182, baseType: !578)
!578 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBBlastSrc", file: !97, line: 180, size: 32, elements: !579)
!579 = !{!580}
!580 = !DIDerivedType(tag: DW_TAG_member, name: "ownerId", scope: !578, file: !97, line: 181, baseType: !22, size: 32)
!581 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !560, file: !97, line: 195, baseType: !582, size: 32, offset: 832)
!582 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !583, size: 32)
!583 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBBlastDef", file: !97, line: 178, baseType: !584)
!584 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBBlastDef", file: !97, line: 173, size: 208, elements: !585)
!585 = !{!586, !587, !588, !592}
!586 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !584, file: !97, line: 174, baseType: !566, size: 128)
!587 = !DIDerivedType(tag: DW_TAG_member, name: "ownerId", scope: !584, file: !97, line: 175, baseType: !321, size: 16, offset: 128)
!588 = !DIDerivedType(tag: DW_TAG_member, name: "unk12", scope: !584, file: !97, line: 176, baseType: !589, size: 48, offset: 144)
!589 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 48, elements: !590)
!590 = !{!591}
!591 = !DISubrange(count: 6)
!592 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !584, file: !97, line: 177, baseType: !321, size: 16, offset: 192)
!593 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !560, file: !97, line: 196, baseType: !594, size: 2208, offset: 864)
!594 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 2208, elements: !595)
!595 = !{!596}
!596 = !DISubrange(count: 276)
!597 = !DIDerivedType(tag: DW_TAG_member, name: "seen", scope: !560, file: !97, line: 197, baseType: !22, size: 32, offset: 3072)
!598 = !DIDerivedType(tag: DW_TAG_member, name: "unk184", scope: !560, file: !97, line: 198, baseType: !338, size: 96, offset: 3104)
!599 = !{!600, !601, !602}
!600 = !DILocalVariable(name: "objId", arg: 1, scope: !555, file: !2, line: 198, type: !22)
!601 = !DILocalVariable(name: "rec", arg: 2, scope: !555, file: !2, line: 198, type: !558)
!602 = !DILocalVariable(name: "mode", arg: 3, scope: !555, file: !2, line: 198, type: !22)
!603 = !DILocation(line: 0, scope: !555)
!604 = !DILocation(line: 199, column: 14, scope: !605, atomGroup: 1, atomRank: 2)
!605 = distinct !DILexicalBlock(scope: !555, file: !2, line: 199, column: 9)
!606 = !DILocation(line: 0, scope: !605)
!607 = !DILocation(line: 199, column: 14, scope: !605, atomGroup: 1, atomRank: 1)
!608 = !DILocation(line: 200, column: 23, scope: !609, atomGroup: 2, atomRank: 2)
!609 = distinct !DILexicalBlock(scope: !610, file: !2, line: 200, column: 13)
!610 = distinct !DILexicalBlock(scope: !605, file: !2, line: 199, column: 19)
!611 = !DILocation(line: 200, column: 23, scope: !609, atomGroup: 2, atomRank: 1)
!612 = !DILocation(line: 203, column: 18, scope: !613)
!613 = distinct !DILexicalBlock(scope: !610, file: !2, line: 203, column: 13)
!614 = !DILocation(line: 203, column: 22, scope: !613, atomGroup: 4, atomRank: 2)
!615 = !DILocation(line: 203, column: 22, scope: !613, atomGroup: 4, atomRank: 1)
!616 = !DILocation(line: 206, column: 27, scope: !617)
!617 = distinct !DILexicalBlock(scope: !610, file: !2, line: 206, column: 13)
!618 = !DILocation(line: 206, column: 19, scope: !617, atomGroup: 6, atomRank: 2)
!619 = !DILocation(line: 206, column: 19, scope: !617, atomGroup: 6, atomRank: 1)
!620 = !DILocation(line: 210, column: 23, scope: !621, atomGroup: 8, atomRank: 2)
!621 = distinct !DILexicalBlock(scope: !622, file: !2, line: 210, column: 13)
!622 = distinct !DILexicalBlock(scope: !605, file: !2, line: 209, column: 12)
!623 = !DILocation(line: 210, column: 23, scope: !621, atomGroup: 8, atomRank: 1)
!624 = !DILocation(line: 213, column: 18, scope: !625)
!625 = distinct !DILexicalBlock(scope: !622, file: !2, line: 213, column: 13)
!626 = !DILocation(line: 213, column: 22, scope: !625, atomGroup: 10, atomRank: 2)
!627 = !DILocation(line: 213, column: 22, scope: !625, atomGroup: 10, atomRank: 1)
!628 = !DILocation(line: 216, column: 32, scope: !629)
!629 = distinct !DILexicalBlock(scope: !622, file: !2, line: 216, column: 13)
!630 = !DILocation(line: 216, column: 19, scope: !629, atomGroup: 12, atomRank: 2)
!631 = !DILocation(line: 216, column: 19, scope: !629, atomGroup: 12, atomRank: 1)
!632 = !DILocation(line: 220, column: 14, scope: !633)
!633 = distinct !DILexicalBlock(scope: !555, file: !2, line: 220, column: 9)
!634 = !DILocation(line: 220, column: 20, scope: !633, atomGroup: 14, atomRank: 2)
!635 = !DILocation(line: 220, column: 20, scope: !633, atomGroup: 14, atomRank: 1)
!636 = !DILocation(line: 223, column: 17, scope: !555)
!637 = !DILocation(line: 223, column: 22, scope: !555, atomGroup: 16, atomRank: 3)
!638 = !DILocation(line: 223, column: 22, scope: !555, atomGroup: 16, atomRank: 2)
!639 = !DILocation(line: 223, column: 5, scope: !555, atomGroup: 16, atomRank: 1)
!640 = !DILocation(line: 224, column: 1, scope: !555, atomGroup: 17, atomRank: 1)
!641 = distinct !DISubprogram(name: "BtlCharApi_FindIncomingBlast", scope: !2, file: !2, line: 229, type: !642, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !644, keyInstructions: true)
!642 = !DISubroutineType(types: !643)
!643 = !{!22, !22, !22}
!644 = !{!645, !646, !647, !648, !649, !650, !651, !652, !653, !663, !665, !666, !667}
!645 = !DILocalVariable(name: "objId", arg: 1, scope: !641, file: !2, line: 229, type: !22)
!646 = !DILocalVariable(name: "mode", arg: 2, scope: !641, file: !2, line: 229, type: !22)
!647 = !DILocalVariable(name: "pos", scope: !641, file: !2, line: 230, type: !29)
!648 = !DILocalVariable(name: "toBlast", scope: !641, file: !2, line: 231, type: !29)
!649 = !DILocalVariable(name: "blastPos", scope: !641, file: !2, line: 232, type: !568)
!650 = !DILocalVariable(name: "dir", scope: !641, file: !2, line: 233, type: !29)
!651 = !DILocalVariable(name: "diff", scope: !641, file: !2, line: 234, type: !29)
!652 = !DILocalVariable(name: "step", scope: !641, file: !2, line: 235, type: !29)
!653 = !DILocalVariable(name: "list", scope: !641, file: !2, line: 236, type: !654)
!654 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !655, size: 32)
!655 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBBlastList", file: !97, line: 204, baseType: !656)
!656 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBBlastList", file: !97, line: 201, size: 204864, elements: !657)
!657 = !{!658, !662}
!658 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !656, file: !97, line: 202, baseType: !659, size: 204800)
!659 = !DICompositeType(tag: DW_TAG_array_type, baseType: !559, size: 204800, elements: !660)
!660 = !{!661}
!661 = !DISubrange(count: 64)
!662 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !656, file: !97, line: 203, baseType: !22, size: 32, offset: 204800)
!663 = !DILocalVariable(name: "rec", scope: !641, file: !2, line: 237, type: !664)
!664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !559, size: 32)
!665 = !DILocalVariable(name: "i", scope: !641, file: !2, line: 238, type: !22)
!666 = !DILocalVariable(name: "dist", scope: !641, file: !2, line: 239, type: !38)
!667 = !DILocalVariable(name: "reach", scope: !641, file: !2, line: 240, type: !38)
!668 = distinct !DIAssignID()
!669 = !DILocation(line: 0, scope: !641)
!670 = distinct !DIAssignID()
!671 = distinct !DIAssignID()
!672 = distinct !DIAssignID()
!673 = distinct !DIAssignID()
!674 = distinct !DIAssignID()
!675 = !DILocation(line: 230, column: 5, scope: !641)
!676 = !DILocation(line: 231, column: 5, scope: !641)
!677 = !DILocation(line: 232, column: 5, scope: !641)
!678 = !DILocation(line: 233, column: 5, scope: !641)
!679 = !DILocation(line: 234, column: 5, scope: !641)
!680 = !DILocation(line: 235, column: 5, scope: !641)
!681 = !DILocation(line: 242, column: 14, scope: !682, atomGroup: 1, atomRank: 2)
!682 = distinct !DILexicalBlock(scope: !641, file: !2, line: 242, column: 9)
!683 = !DILocation(line: 247, column: 5, scope: !641)
!684 = !DILocation(line: 248, column: 12, scope: !641, atomGroup: 4, atomRank: 3)
!685 = !DILocation(line: 248, column: 12, scope: !641, atomGroup: 4, atomRank: 2)
!686 = !DILocation(line: 249, column: 27, scope: !687)
!687 = distinct !DILexicalBlock(scope: !641, file: !2, line: 249, column: 5)
!688 = !DILocation(line: 249, column: 19, scope: !687, atomGroup: 53, atomRank: 1)
!689 = !DILocation(line: 249, column: 5, scope: !641, atomGroup: 54, atomRank: 1)
!690 = !DILocation(line: 250, column: 16, scope: !691, atomGroup: 8, atomRank: 2)
!691 = distinct !DILexicalBlock(scope: !687, file: !2, line: 249, column: 39)
!692 = !DILocation(line: 251, column: 44, scope: !693)
!693 = distinct !DILexicalBlock(scope: !691, file: !2, line: 251, column: 13)
!694 = !DILocation(line: 0, scope: !555, inlinedAt: !695)
!695 = distinct !DILocation(line: 251, column: 13, scope: !693)
!696 = !DILocation(line: 0, scope: !605, inlinedAt: !695)
!697 = !DILocation(line: 199, column: 14, scope: !605, inlinedAt: !695, atomGroup: 1, atomRank: 1)
!698 = !DILocation(line: 200, column: 23, scope: !609, inlinedAt: !695, atomGroup: 2, atomRank: 2)
!699 = !DILocation(line: 200, column: 23, scope: !609, inlinedAt: !695, atomGroup: 2, atomRank: 1)
!700 = !DILocation(line: 203, column: 18, scope: !613, inlinedAt: !695)
!701 = !DILocation(line: 203, column: 22, scope: !613, inlinedAt: !695, atomGroup: 4, atomRank: 2)
!702 = !DILocation(line: 203, column: 22, scope: !613, inlinedAt: !695, atomGroup: 4, atomRank: 1)
!703 = !DILocation(line: 206, column: 27, scope: !617, inlinedAt: !695)
!704 = !DILocation(line: 206, column: 19, scope: !617, inlinedAt: !695, atomGroup: 6, atomRank: 2)
!705 = !DILocation(line: 206, column: 19, scope: !617, inlinedAt: !695, atomGroup: 6, atomRank: 1)
!706 = !DILocation(line: 210, column: 23, scope: !621, inlinedAt: !695, atomGroup: 8, atomRank: 2)
!707 = !DILocation(line: 210, column: 23, scope: !621, inlinedAt: !695, atomGroup: 8, atomRank: 1)
!708 = !DILocation(line: 213, column: 18, scope: !625, inlinedAt: !695)
!709 = !DILocation(line: 213, column: 22, scope: !625, inlinedAt: !695, atomGroup: 10, atomRank: 2)
!710 = !DILocation(line: 213, column: 22, scope: !625, inlinedAt: !695, atomGroup: 10, atomRank: 1)
!711 = !DILocation(line: 216, column: 32, scope: !629, inlinedAt: !695)
!712 = !DILocation(line: 216, column: 19, scope: !629, inlinedAt: !695, atomGroup: 12, atomRank: 2)
!713 = !DILocation(line: 216, column: 19, scope: !629, inlinedAt: !695, atomGroup: 12, atomRank: 1)
!714 = !DILocation(line: 220, column: 14, scope: !633, inlinedAt: !695)
!715 = !DILocation(line: 220, column: 20, scope: !633, inlinedAt: !695, atomGroup: 14, atomRank: 2)
!716 = !DILocation(line: 220, column: 20, scope: !633, inlinedAt: !695, atomGroup: 14, atomRank: 1)
!717 = !DILocation(line: 223, column: 17, scope: !555, inlinedAt: !695)
!718 = !DILocation(line: 223, column: 22, scope: !555, inlinedAt: !695, atomGroup: 16, atomRank: 3)
!719 = !DILocation(line: 251, column: 55, scope: !693, atomGroup: 9, atomRank: 1)
!720 = !DILocation(line: 254, column: 28, scope: !691)
!721 = !DILocation(line: 254, column: 23, scope: !691, atomGroup: 11, atomRank: 2)
!722 = !DILocation(line: 254, column: 21, scope: !691, atomGroup: 11, atomRank: 1)
!723 = distinct !DIAssignID()
!724 = !DILocation(line: 255, column: 23, scope: !691)
!725 = !DILocation(line: 255, column: 23, scope: !691, atomGroup: 12, atomRank: 2)
!726 = !DILocation(line: 255, column: 21, scope: !691, atomGroup: 12, atomRank: 1)
!727 = distinct !DIAssignID()
!728 = !DILocation(line: 256, column: 28, scope: !691)
!729 = !DILocation(line: 256, column: 9, scope: !691)
!730 = !DILocation(line: 257, column: 9, scope: !691)
!731 = !DILocation(line: 258, column: 65, scope: !691)
!732 = !DILocation(line: 258, column: 59, scope: !691)
!733 = !DILocation(line: 258, column: 9, scope: !691)
!734 = !DILocation(line: 259, column: 9, scope: !691)
!735 = !DILocation(line: 260, column: 22, scope: !736)
!736 = distinct !DILexicalBlock(scope: !691, file: !2, line: 260, column: 13)
!737 = !DILocation(line: 260, column: 20, scope: !736, atomGroup: 13, atomRank: 2)
!738 = !DILocation(line: 260, column: 20, scope: !736, atomGroup: 13, atomRank: 1)
!739 = !DILocation(line: 263, column: 9, scope: !691)
!740 = !DILocation(line: 264, column: 16, scope: !691)
!741 = !DILocation(line: 264, column: 37, scope: !691)
!742 = !DILocation(line: 264, column: 35, scope: !691)
!743 = !DILocation(line: 264, column: 65, scope: !691, atomGroup: 15, atomRank: 2)
!744 = !DILocation(line: 265, column: 13, scope: !745)
!745 = distinct !DILexicalBlock(scope: !691, file: !2, line: 265, column: 13)
!746 = !DILocation(line: 265, column: 32, scope: !745)
!747 = !DILocation(line: 265, column: 40, scope: !745, atomGroup: 16, atomRank: 2)
!748 = !DILocation(line: 265, column: 40, scope: !745, atomGroup: 16, atomRank: 1)
!749 = !DILocation(line: 268, column: 18, scope: !750, atomGroup: 18, atomRank: 2)
!750 = distinct !DILexicalBlock(scope: !691, file: !2, line: 268, column: 13)
!751 = !DILocation(line: 268, column: 18, scope: !750, atomGroup: 18, atomRank: 1)
!752 = !DILocation(line: 271, column: 22, scope: !691)
!753 = !DILocation(line: 271, column: 27, scope: !691)
!754 = !DILocation(line: 271, column: 27, scope: !691, atomGroup: 20, atomRank: 3)
!755 = !DILocation(line: 271, column: 9, scope: !691, atomGroup: 20, atomRank: 1)
!756 = !DILocation(line: 277, column: 17, scope: !691)
!757 = !DILocation(line: 277, column: 47, scope: !691)
!758 = !DILocation(line: 277, column: 16, scope: !691, atomGroup: 22, atomRank: 2)
!759 = !DILocation(line: 277, column: 9, scope: !691, atomGroup: 22, atomRank: 1)
!760 = !DILocation(line: 249, column: 35, scope: !687, atomGroup: 23, atomRank: 2)
!761 = !DILocation(line: 249, column: 19, scope: !687, atomGroup: 6, atomRank: 1)
!762 = !DILocation(line: 249, column: 5, scope: !641, atomGroup: 7, atomRank: 1)
!763 = distinct !{!763, !764, !765}
!764 = !DILocation(line: 249, column: 5, scope: !641)
!765 = !DILocation(line: 278, column: 5, scope: !641)
!766 = !DILocation(line: 280, column: 1, scope: !641)
!767 = !DILocation(line: 280, column: 1, scope: !641, atomGroup: 25, atomRank: 1)
!768 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !2, file: !2, line: 73, type: !769, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!769 = !DISubroutineType(types: !770)
!770 = !{null, !22, !771}
!771 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!772 = !DISubprogram(name: "EftHit_GetList", scope: !2, file: !2, line: 69, type: !773, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!773 = !DISubroutineType(types: !774)
!774 = !{!775}
!775 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !655, size: 64)
!776 = !DISubprogram(name: "Vec3_Sub", scope: !2, file: !2, line: 64, type: !777, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!777 = !DISubroutineType(types: !778)
!778 = !{null, !771, !771, !771}
!779 = !DISubprogram(name: "Vec3_Normalize", scope: !2, file: !2, line: 65, type: !780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!780 = !DISubroutineType(types: !781)
!781 = !{null, !771, !771}
!782 = !DISubprogram(name: "Vec3_Dot", scope: !2, file: !2, line: 66, type: !783, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!783 = !DISubroutineType(types: !784)
!784 = !{!38, !771, !771}
!785 = !DISubprogram(name: "Vec3_Length", scope: !2, file: !2, line: 67, type: !786, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!786 = !DISubroutineType(types: !787)
!787 = !{!38, !771}
!788 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !2, file: !2, line: 74, type: !789, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!789 = !DISubroutineType(types: !790)
!790 = !{!38, !22}
!791 = !DISubprogram(name: "BtlKiBlast_GetFlagsOfHit", scope: !2, file: !2, line: 90, type: !792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!792 = !DISubroutineType(types: !793)
!793 = !{!22, !558}
!794 = distinct !DISubprogram(name: "BtlCharApi_IsBlastPassing", scope: !2, file: !2, line: 283, type: !284, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !795, keyInstructions: true)
!795 = !{!796, !797, !798, !799, !800, !801, !802, !803}
!796 = !DILocalVariable(name: "objId", arg: 1, scope: !794, file: !2, line: 283, type: !22)
!797 = !DILocalVariable(name: "pos", scope: !794, file: !2, line: 284, type: !29)
!798 = !DILocalVariable(name: "toBlast", scope: !794, file: !2, line: 285, type: !29)
!799 = !DILocalVariable(name: "dir", scope: !794, file: !2, line: 286, type: !29)
!800 = !DILocalVariable(name: "step", scope: !794, file: !2, line: 287, type: !29)
!801 = !DILocalVariable(name: "list", scope: !794, file: !2, line: 288, type: !654)
!802 = !DILocalVariable(name: "rec", scope: !794, file: !2, line: 289, type: !664)
!803 = !DILocalVariable(name: "i", scope: !794, file: !2, line: 290, type: !22)
!804 = distinct !DIAssignID()
!805 = !DILocation(line: 0, scope: !794)
!806 = distinct !DIAssignID()
!807 = distinct !DIAssignID()
!808 = distinct !DIAssignID()
!809 = !DILocation(line: 284, column: 5, scope: !794)
!810 = !DILocation(line: 285, column: 5, scope: !794)
!811 = !DILocation(line: 286, column: 5, scope: !794)
!812 = !DILocation(line: 287, column: 5, scope: !794)
!813 = !DILocation(line: 292, column: 12, scope: !794, atomGroup: 1, atomRank: 3)
!814 = !DILocation(line: 292, column: 12, scope: !794, atomGroup: 1, atomRank: 2)
!815 = !DILocation(line: 293, column: 5, scope: !794)
!816 = !DILocation(line: 294, column: 27, scope: !817)
!817 = distinct !DILexicalBlock(scope: !794, file: !2, line: 294, column: 5)
!818 = !DILocation(line: 294, column: 19, scope: !817, atomGroup: 55, atomRank: 1)
!819 = !DILocation(line: 294, column: 5, scope: !794, atomGroup: 56, atomRank: 1)
!820 = !DILocation(line: 295, column: 16, scope: !821, atomGroup: 5, atomRank: 2)
!821 = distinct !DILexicalBlock(scope: !817, file: !2, line: 294, column: 39)
!822 = !DILocation(line: 296, column: 18, scope: !823)
!823 = distinct !DILexicalBlock(scope: !821, file: !2, line: 296, column: 13)
!824 = !DILocation(line: 296, column: 23, scope: !823, atomGroup: 6, atomRank: 2)
!825 = !DILocation(line: 296, column: 23, scope: !823, atomGroup: 6, atomRank: 1)
!826 = !DILocation(line: 297, column: 31, scope: !827)
!827 = distinct !DILexicalBlock(scope: !828, file: !2, line: 297, column: 17)
!828 = distinct !DILexicalBlock(scope: !823, file: !2, line: 296, column: 29)
!829 = !DILocation(line: 297, column: 36, scope: !827)
!830 = !DILocation(line: 297, column: 26, scope: !827)
!831 = !DILocation(line: 297, column: 23, scope: !827, atomGroup: 7, atomRank: 2)
!832 = !DILocation(line: 297, column: 23, scope: !827, atomGroup: 7, atomRank: 1)
!833 = !DILocation(line: 301, column: 31, scope: !834)
!834 = distinct !DILexicalBlock(scope: !835, file: !2, line: 301, column: 17)
!835 = distinct !DILexicalBlock(scope: !823, file: !2, line: 300, column: 16)
!836 = !DILocation(line: 301, column: 36, scope: !834)
!837 = !DILocation(line: 301, column: 23, scope: !834, atomGroup: 9, atomRank: 2)
!838 = !DILocation(line: 301, column: 23, scope: !834, atomGroup: 9, atomRank: 1)
!839 = !DILocation(line: 305, column: 18, scope: !840)
!840 = distinct !DILexicalBlock(scope: !821, file: !2, line: 305, column: 13)
!841 = !DILocation(line: 305, column: 24, scope: !840, atomGroup: 11, atomRank: 2)
!842 = !DILocation(line: 305, column: 24, scope: !840, atomGroup: 11, atomRank: 1)
!843 = !DILocation(line: 308, column: 57, scope: !821)
!844 = !DILocation(line: 308, column: 28, scope: !821)
!845 = !DILocation(line: 308, column: 9, scope: !821)
!846 = !DILocation(line: 309, column: 9, scope: !821)
!847 = !DILocation(line: 310, column: 65, scope: !821)
!848 = !DILocation(line: 310, column: 59, scope: !821)
!849 = !DILocation(line: 310, column: 9, scope: !821)
!850 = !DILocation(line: 311, column: 9, scope: !821)
!851 = !DILocation(line: 312, column: 24, scope: !852)
!852 = distinct !DILexicalBlock(scope: !821, file: !2, line: 312, column: 13)
!853 = !DILocation(line: 312, column: 22, scope: !852, atomGroup: 13, atomRank: 2)
!854 = !DILocation(line: 312, column: 13, scope: !852, atomGroup: 13, atomRank: 1)
!855 = !DILocation(line: 294, column: 35, scope: !817, atomGroup: 15, atomRank: 2)
!856 = !DILocation(line: 294, column: 19, scope: !817, atomGroup: 3, atomRank: 1)
!857 = !DILocation(line: 294, column: 5, scope: !794, atomGroup: 4, atomRank: 1)
!858 = distinct !{!858, !859, !860}
!859 = !DILocation(line: 294, column: 5, scope: !794)
!860 = !DILocation(line: 315, column: 5, scope: !794)
!861 = !DILocation(line: 317, column: 1, scope: !794)
!862 = !DILocation(line: 317, column: 1, scope: !794, atomGroup: 18, atomRank: 1)
!863 = distinct !DISubprogram(name: "BtlCharApi_MarkIncomingBlast", scope: !2, file: !2, line: 320, type: !864, scopeLine: 320, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !866, keyInstructions: true)
!864 = !DISubroutineType(types: !865)
!865 = !{null, !22}
!866 = !{!867, !868, !869, !870}
!867 = !DILocalVariable(name: "objId", arg: 1, scope: !863, file: !2, line: 320, type: !22)
!868 = !DILocalVariable(name: "list", scope: !863, file: !2, line: 321, type: !654)
!869 = !DILocalVariable(name: "i", scope: !863, file: !2, line: 322, type: !22)
!870 = !DILocalVariable(name: "rec", scope: !863, file: !2, line: 323, type: !664)
!871 = !DILocation(line: 0, scope: !863)
!872 = !DILocation(line: 321, column: 47, scope: !863, atomGroup: 1, atomRank: 3)
!873 = !DILocation(line: 322, column: 13, scope: !863, atomGroup: 2, atomRank: 2)
!874 = !DILocation(line: 325, column: 11, scope: !875, atomGroup: 3, atomRank: 2)
!875 = distinct !DILexicalBlock(scope: !863, file: !2, line: 325, column: 9)
!876 = !DILocation(line: 325, column: 11, scope: !875, atomGroup: 3, atomRank: 1)
!877 = !DILocation(line: 321, column: 47, scope: !863, atomGroup: 1, atomRank: 2)
!878 = !DILocation(line: 327, column: 13, scope: !879, atomGroup: 5, atomRank: 2)
!879 = distinct !DILexicalBlock(scope: !875, file: !2, line: 325, column: 17)
!880 = !DILocation(line: 328, column: 14, scope: !879)
!881 = !DILocation(line: 328, column: 19, scope: !879, atomGroup: 6, atomRank: 1)
!882 = !DILocation(line: 329, column: 5, scope: !879)
!883 = !DILocation(line: 330, column: 1, scope: !863, atomGroup: 7, atomRank: 1)
!884 = distinct !DISubprogram(name: "BtlCharApi_GetTechniqueProgress", scope: !2, file: !2, line: 334, type: !789, scopeLine: 334, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !885, keyInstructions: true)
!885 = !{!886, !887, !888, !889, !890}
!886 = !DILocalVariable(name: "objId", arg: 1, scope: !884, file: !2, line: 334, type: !22)
!887 = !DILocalVariable(name: "chr", scope: !884, file: !2, line: 335, type: !95)
!888 = !DILocalVariable(name: "frame", scope: !884, file: !2, line: 336, type: !22)
!889 = !DILocalVariable(name: "start", scope: !884, file: !2, line: 337, type: !38)
!890 = !DILocalVariable(name: "len", scope: !884, file: !2, line: 338, type: !38)
!891 = !DILocation(line: 0, scope: !884)
!892 = !DILocation(line: 335, column: 40, scope: !884, atomGroup: 1, atomRank: 3)
!893 = !DILocation(line: 335, column: 40, scope: !884, atomGroup: 1, atomRank: 2)
!894 = !DILocation(line: 340, column: 13, scope: !895, atomGroup: 2, atomRank: 2)
!895 = distinct !DILexicalBlock(scope: !884, file: !2, line: 340, column: 9)
!896 = !DILocation(line: 340, column: 13, scope: !895, atomGroup: 2, atomRank: 1)
!897 = !DILocation(line: 343, column: 14, scope: !898)
!898 = distinct !DILexicalBlock(scope: !884, file: !2, line: 343, column: 9)
!899 = !DILocation(line: 343, column: 22, scope: !898, atomGroup: 4, atomRank: 2)
!900 = !DILocation(line: 343, column: 22, scope: !898, atomGroup: 4, atomRank: 1)
!901 = !DILocation(line: 344, column: 16, scope: !902, atomGroup: 5, atomRank: 2)
!902 = distinct !DILexicalBlock(scope: !898, file: !2, line: 343, column: 28)
!903 = !DILocation(line: 344, column: 9, scope: !902, atomGroup: 5, atomRank: 1)
!904 = !DILocation(line: 346, column: 13, scope: !884, atomGroup: 6, atomRank: 2)
!905 = !DILocation(line: 347, column: 15, scope: !906, atomGroup: 7, atomRank: 2)
!906 = distinct !DILexicalBlock(scope: !884, file: !2, line: 347, column: 9)
!907 = !DILocation(line: 347, column: 15, scope: !906, atomGroup: 7, atomRank: 1)
!908 = !DILocation(line: 350, column: 13, scope: !884, atomGroup: 9, atomRank: 2)
!909 = !DILocation(line: 351, column: 11, scope: !884, atomGroup: 10, atomRank: 2)
!910 = !DILocation(line: 352, column: 23, scope: !911, atomGroup: 11, atomRank: 2)
!911 = distinct !DILexicalBlock(scope: !884, file: !2, line: 352, column: 9)
!912 = !DILocation(line: 352, column: 23, scope: !911, atomGroup: 11, atomRank: 1)
!913 = !DILocation(line: 353, column: 17, scope: !914)
!914 = distinct !DILexicalBlock(scope: !911, file: !2, line: 352, column: 30)
!915 = !DILocation(line: 353, column: 28, scope: !914)
!916 = !DILocation(line: 353, column: 37, scope: !914, atomGroup: 12, atomRank: 2)
!917 = !DILocation(line: 353, column: 9, scope: !914, atomGroup: 12, atomRank: 1)
!918 = !DILocation(line: 356, column: 1, scope: !884, atomGroup: 14, atomRank: 1)
!919 = !DISubprogram(name: "BtlCharApi_ObjQuery24D610", scope: !2, file: !2, line: 100, type: !920, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!920 = !DISubroutineType(types: !921)
!921 = !{!22, !22, !22, !22}
!922 = !DISubprogram(name: "BtlCharApi_ObjGetUnkC78", scope: !2, file: !2, line: 101, type: !789, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!923 = !DISubprogram(name: "BtlCharApi_ObjGetUnkC80", scope: !2, file: !2, line: 102, type: !789, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!924 = distinct !DISubprogram(name: "BtlCharApi_GetSkillTable", scope: !2, file: !2, line: 359, type: !925, scopeLine: 359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !928, keyInstructions: true)
!925 = !DISubroutineType(types: !926)
!926 = !{!927, !22}
!927 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !352, size: 64)
!928 = !{!929, !930, !931}
!929 = !DILocalVariable(name: "objId", arg: 1, scope: !924, file: !2, line: 359, type: !22)
!930 = !DILocalVariable(name: "chr", scope: !924, file: !2, line: 360, type: !95)
!931 = !DILocalVariable(name: "obj", scope: !924, file: !2, line: 361, type: !290)
!932 = !DILocation(line: 0, scope: !924)
!933 = !DILocation(line: 360, column: 40, scope: !924, atomGroup: 1, atomRank: 3)
!934 = !DILocation(line: 360, column: 40, scope: !924, atomGroup: 1, atomRank: 2)
!935 = !DILocation(line: 363, column: 13, scope: !936, atomGroup: 2, atomRank: 2)
!936 = distinct !DILexicalBlock(scope: !924, file: !2, line: 363, column: 9)
!937 = !DILocation(line: 363, column: 13, scope: !936, atomGroup: 2, atomRank: 1)
!938 = !DILocation(line: 364, column: 15, scope: !939, atomGroup: 3, atomRank: 3)
!939 = distinct !DILexicalBlock(scope: !936, file: !2, line: 363, column: 19)
!940 = !DILocation(line: 364, column: 15, scope: !939, atomGroup: 3, atomRank: 2)
!941 = !DILocation(line: 365, column: 17, scope: !942, atomGroup: 4, atomRank: 2)
!942 = distinct !DILexicalBlock(scope: !939, file: !2, line: 365, column: 13)
!943 = !DILocation(line: 365, column: 17, scope: !942, atomGroup: 4, atomRank: 1)
!944 = !DILocation(line: 366, column: 25, scope: !945)
!945 = distinct !DILexicalBlock(scope: !942, file: !2, line: 365, column: 23)
!946 = !DILocation(line: 366, column: 25, scope: !945, atomGroup: 5, atomRank: 3)
!947 = !DILocation(line: 366, column: 20, scope: !945, atomGroup: 5, atomRank: 2)
!948 = !DILocation(line: 366, column: 13, scope: !945, atomGroup: 5, atomRank: 1)
!949 = !DILocation(line: 371, column: 1, scope: !924, atomGroup: 8, atomRank: 1)
!950 = distinct !DISubprogram(name: "BtlCharApi_GetMoveTable", scope: !2, file: !2, line: 374, type: !951, scopeLine: 374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !954, keyInstructions: true)
!951 = !DISubroutineType(types: !952)
!952 = !{!953, !22}
!953 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !379, size: 64)
!954 = !{!955, !956, !957}
!955 = !DILocalVariable(name: "objId", arg: 1, scope: !950, file: !2, line: 374, type: !22)
!956 = !DILocalVariable(name: "chr", scope: !950, file: !2, line: 375, type: !95)
!957 = !DILocalVariable(name: "obj", scope: !950, file: !2, line: 376, type: !290)
!958 = !DILocation(line: 0, scope: !950)
!959 = !DILocation(line: 375, column: 40, scope: !950, atomGroup: 1, atomRank: 3)
!960 = !DILocation(line: 375, column: 40, scope: !950, atomGroup: 1, atomRank: 2)
!961 = !DILocation(line: 378, column: 13, scope: !962, atomGroup: 2, atomRank: 2)
!962 = distinct !DILexicalBlock(scope: !950, file: !2, line: 378, column: 9)
!963 = !DILocation(line: 378, column: 13, scope: !962, atomGroup: 2, atomRank: 1)
!964 = !DILocation(line: 379, column: 15, scope: !965, atomGroup: 3, atomRank: 3)
!965 = distinct !DILexicalBlock(scope: !962, file: !2, line: 378, column: 19)
!966 = !DILocation(line: 379, column: 15, scope: !965, atomGroup: 3, atomRank: 2)
!967 = !DILocation(line: 380, column: 17, scope: !968, atomGroup: 4, atomRank: 2)
!968 = distinct !DILexicalBlock(scope: !965, file: !2, line: 380, column: 13)
!969 = !DILocation(line: 380, column: 17, scope: !968, atomGroup: 4, atomRank: 1)
!970 = !DILocation(line: 381, column: 25, scope: !971)
!971 = distinct !DILexicalBlock(scope: !968, file: !2, line: 380, column: 23)
!972 = !DILocation(line: 381, column: 25, scope: !971, atomGroup: 5, atomRank: 3)
!973 = !DILocation(line: 381, column: 20, scope: !971, atomGroup: 5, atomRank: 2)
!974 = !DILocation(line: 381, column: 13, scope: !971, atomGroup: 5, atomRank: 1)
!975 = !DILocation(line: 386, column: 1, scope: !950, atomGroup: 8, atomRank: 1)
!976 = distinct !DISubprogram(name: "BtlCharApi_GetAttackAttr", scope: !2, file: !2, line: 389, type: !284, scopeLine: 389, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !977, keyInstructions: true)
!977 = !{!978, !979}
!978 = !DILocalVariable(name: "objId", arg: 1, scope: !976, file: !2, line: 389, type: !22)
!979 = !DILocalVariable(name: "chr", scope: !976, file: !2, line: 390, type: !95)
!980 = !DILocation(line: 0, scope: !976)
!981 = !DILocation(line: 390, column: 40, scope: !976, atomGroup: 1, atomRank: 3)
!982 = !DILocation(line: 390, column: 40, scope: !976, atomGroup: 1, atomRank: 2)
!983 = !DILocation(line: 392, column: 13, scope: !984, atomGroup: 2, atomRank: 2)
!984 = distinct !DILexicalBlock(scope: !976, file: !2, line: 392, column: 9)
!985 = !DILocation(line: 392, column: 13, scope: !984, atomGroup: 2, atomRank: 1)
!986 = !DILocation(line: 393, column: 13, scope: !987)
!987 = distinct !DILexicalBlock(scope: !988, file: !2, line: 393, column: 13)
!988 = distinct !DILexicalBlock(scope: !984, file: !2, line: 392, column: 19)
!989 = !DILocation(line: 393, column: 31, scope: !987, atomGroup: 3, atomRank: 2)
!990 = !DILocation(line: 393, column: 31, scope: !987, atomGroup: 3, atomRank: 1)
!991 = !DILocation(line: 394, column: 20, scope: !992, atomGroup: 4, atomRank: 2)
!992 = distinct !DILexicalBlock(scope: !987, file: !2, line: 393, column: 39)
!993 = !DILocation(line: 394, column: 13, scope: !992, atomGroup: 4, atomRank: 1)
!994 = !DILocation(line: 399, column: 1, scope: !976, atomGroup: 7, atomRank: 1)
!995 = !DISubprogram(name: "BtlAtk_GetId", scope: !2, file: !2, line: 75, type: !996, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!996 = !DISubroutineType(types: !997)
!997 = !{!39, !225}
!998 = !DISubprogram(name: "BtlAtk_GetFlags", scope: !2, file: !2, line: 76, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!999 = distinct !DISubprogram(name: "BtlCharApi_GetHp", scope: !2, file: !2, line: 402, type: !284, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1000, keyInstructions: true)
!1000 = !{!1001, !1002}
!1001 = !DILocalVariable(name: "objId", arg: 1, scope: !999, file: !2, line: 402, type: !22)
!1002 = !DILocalVariable(name: "chr", scope: !999, file: !2, line: 403, type: !95)
!1003 = !DILocation(line: 0, scope: !999)
!1004 = !DILocation(line: 403, column: 40, scope: !999, atomGroup: 1, atomRank: 3)
!1005 = !DILocation(line: 403, column: 40, scope: !999, atomGroup: 1, atomRank: 2)
!1006 = !DILocation(line: 405, column: 13, scope: !1007, atomGroup: 2, atomRank: 2)
!1007 = distinct !DILexicalBlock(scope: !999, file: !2, line: 405, column: 9)
!1008 = !DILocation(line: 405, column: 13, scope: !1007, atomGroup: 2, atomRank: 1)
!1009 = !DILocation(line: 406, column: 16, scope: !1010)
!1010 = distinct !DILexicalBlock(scope: !1007, file: !2, line: 405, column: 19)
!1011 = !DILocation(line: 406, column: 47, scope: !1010, atomGroup: 3, atomRank: 2)
!1012 = !DILocation(line: 406, column: 9, scope: !1010, atomGroup: 3, atomRank: 1)
!1013 = !DILocation(line: 409, column: 1, scope: !999, atomGroup: 5, atomRank: 1)
!1014 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !2, file: !2, line: 39, type: !1015, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1015 = !DISubroutineType(types: !1016)
!1016 = !{!1017, !225}
!1017 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1018, size: 64)
!1018 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBGauge", file: !97, line: 32, baseType: !1019)
!1019 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBGauge", file: !97, line: 23, size: 256, elements: !1020)
!1020 = !{!1021, !1022, !1023, !1024, !1025, !1026, !1027, !1028}
!1021 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !1019, file: !97, line: 24, baseType: !22, size: 32)
!1022 = !DIDerivedType(tag: DW_TAG_member, name: "hpMax", scope: !1019, file: !97, line: 25, baseType: !22, size: 32, offset: 32)
!1023 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1019, file: !97, line: 26, baseType: !22, size: 32, offset: 64)
!1024 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !1019, file: !97, line: 27, baseType: !22, size: 32, offset: 96)
!1025 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !1019, file: !97, line: 28, baseType: !22, size: 32, offset: 128)
!1026 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !1019, file: !97, line: 29, baseType: !22, size: 32, offset: 160)
!1027 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !1019, file: !97, line: 30, baseType: !22, size: 32, offset: 192)
!1028 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !1019, file: !97, line: 31, baseType: !22, size: 32, offset: 224)
!1029 = distinct !DISubprogram(name: "BtlCharApi_GetHpMax", scope: !2, file: !2, line: 412, type: !284, scopeLine: 412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1030, keyInstructions: true)
!1030 = !{!1031, !1032}
!1031 = !DILocalVariable(name: "objId", arg: 1, scope: !1029, file: !2, line: 412, type: !22)
!1032 = !DILocalVariable(name: "chr", scope: !1029, file: !2, line: 413, type: !95)
!1033 = !DILocation(line: 0, scope: !1029)
!1034 = !DILocation(line: 413, column: 40, scope: !1029, atomGroup: 1, atomRank: 3)
!1035 = !DILocation(line: 413, column: 40, scope: !1029, atomGroup: 1, atomRank: 2)
!1036 = !DILocation(line: 415, column: 13, scope: !1037, atomGroup: 2, atomRank: 2)
!1037 = distinct !DILexicalBlock(scope: !1029, file: !2, line: 415, column: 9)
!1038 = !DILocation(line: 415, column: 13, scope: !1037, atomGroup: 2, atomRank: 1)
!1039 = !DILocation(line: 416, column: 16, scope: !1040)
!1040 = distinct !DILexicalBlock(scope: !1037, file: !2, line: 415, column: 19)
!1041 = !DILocation(line: 416, column: 47, scope: !1040)
!1042 = !DILocation(line: 416, column: 47, scope: !1040, atomGroup: 3, atomRank: 2)
!1043 = !DILocation(line: 416, column: 9, scope: !1040, atomGroup: 3, atomRank: 1)
!1044 = !DILocation(line: 419, column: 1, scope: !1029, atomGroup: 5, atomRank: 1)
!1045 = distinct !DISubprogram(name: "BtlCharApi_GetKi", scope: !2, file: !2, line: 422, type: !284, scopeLine: 422, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1046, keyInstructions: true)
!1046 = !{!1047, !1048}
!1047 = !DILocalVariable(name: "objId", arg: 1, scope: !1045, file: !2, line: 422, type: !22)
!1048 = !DILocalVariable(name: "chr", scope: !1045, file: !2, line: 423, type: !95)
!1049 = !DILocation(line: 0, scope: !1045)
!1050 = !DILocation(line: 423, column: 40, scope: !1045, atomGroup: 1, atomRank: 3)
!1051 = !DILocation(line: 423, column: 40, scope: !1045, atomGroup: 1, atomRank: 2)
!1052 = !DILocation(line: 425, column: 13, scope: !1053, atomGroup: 2, atomRank: 2)
!1053 = distinct !DILexicalBlock(scope: !1045, file: !2, line: 425, column: 9)
!1054 = !DILocation(line: 425, column: 13, scope: !1053, atomGroup: 2, atomRank: 1)
!1055 = !DILocation(line: 426, column: 16, scope: !1056)
!1056 = distinct !DILexicalBlock(scope: !1053, file: !2, line: 425, column: 19)
!1057 = !DILocation(line: 426, column: 47, scope: !1056)
!1058 = !DILocation(line: 426, column: 47, scope: !1056, atomGroup: 3, atomRank: 2)
!1059 = !DILocation(line: 426, column: 9, scope: !1056, atomGroup: 3, atomRank: 1)
!1060 = !DILocation(line: 429, column: 1, scope: !1045, atomGroup: 5, atomRank: 1)
!1061 = distinct !DISubprogram(name: "BtlCharApi_GetBlast", scope: !2, file: !2, line: 432, type: !284, scopeLine: 432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1062, keyInstructions: true)
!1062 = !{!1063, !1064}
!1063 = !DILocalVariable(name: "objId", arg: 1, scope: !1061, file: !2, line: 432, type: !22)
!1064 = !DILocalVariable(name: "chr", scope: !1061, file: !2, line: 433, type: !95)
!1065 = !DILocation(line: 0, scope: !1061)
!1066 = !DILocation(line: 433, column: 40, scope: !1061, atomGroup: 1, atomRank: 3)
!1067 = !DILocation(line: 433, column: 40, scope: !1061, atomGroup: 1, atomRank: 2)
!1068 = !DILocation(line: 435, column: 13, scope: !1069, atomGroup: 2, atomRank: 2)
!1069 = distinct !DILexicalBlock(scope: !1061, file: !2, line: 435, column: 9)
!1070 = !DILocation(line: 435, column: 13, scope: !1069, atomGroup: 2, atomRank: 1)
!1071 = !DILocation(line: 436, column: 16, scope: !1072)
!1072 = distinct !DILexicalBlock(scope: !1069, file: !2, line: 435, column: 19)
!1073 = !DILocation(line: 436, column: 47, scope: !1072)
!1074 = !DILocation(line: 436, column: 47, scope: !1072, atomGroup: 3, atomRank: 2)
!1075 = !DILocation(line: 436, column: 9, scope: !1072, atomGroup: 3, atomRank: 1)
!1076 = !DILocation(line: 439, column: 1, scope: !1061, atomGroup: 5, atomRank: 1)
!1077 = distinct !DISubprogram(name: "BtlCharApi_GetBlastMax", scope: !2, file: !2, line: 442, type: !284, scopeLine: 442, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1078, keyInstructions: true)
!1078 = !{!1079, !1080}
!1079 = !DILocalVariable(name: "objId", arg: 1, scope: !1077, file: !2, line: 442, type: !22)
!1080 = !DILocalVariable(name: "chr", scope: !1077, file: !2, line: 443, type: !95)
!1081 = !DILocation(line: 0, scope: !1077)
!1082 = !DILocation(line: 443, column: 40, scope: !1077, atomGroup: 1, atomRank: 3)
!1083 = !DILocation(line: 443, column: 40, scope: !1077, atomGroup: 1, atomRank: 2)
!1084 = !DILocation(line: 445, column: 13, scope: !1085, atomGroup: 2, atomRank: 2)
!1085 = distinct !DILexicalBlock(scope: !1077, file: !2, line: 445, column: 9)
!1086 = !DILocation(line: 445, column: 13, scope: !1085, atomGroup: 2, atomRank: 1)
!1087 = !DILocation(line: 446, column: 16, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !1085, file: !2, line: 445, column: 19)
!1089 = !DILocation(line: 446, column: 47, scope: !1088)
!1090 = !DILocation(line: 446, column: 47, scope: !1088, atomGroup: 3, atomRank: 2)
!1091 = !DILocation(line: 446, column: 9, scope: !1088, atomGroup: 3, atomRank: 1)
!1092 = !DILocation(line: 449, column: 1, scope: !1077, atomGroup: 5, atomRank: 1)
!1093 = distinct !DISubprogram(name: "BtlCharApi_GetMaxPower", scope: !2, file: !2, line: 452, type: !284, scopeLine: 452, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1094, keyInstructions: true)
!1094 = !{!1095, !1096}
!1095 = !DILocalVariable(name: "objId", arg: 1, scope: !1093, file: !2, line: 452, type: !22)
!1096 = !DILocalVariable(name: "chr", scope: !1093, file: !2, line: 453, type: !95)
!1097 = !DILocation(line: 0, scope: !1093)
!1098 = !DILocation(line: 453, column: 40, scope: !1093, atomGroup: 1, atomRank: 3)
!1099 = !DILocation(line: 453, column: 40, scope: !1093, atomGroup: 1, atomRank: 2)
!1100 = !DILocation(line: 455, column: 13, scope: !1101, atomGroup: 2, atomRank: 2)
!1101 = distinct !DILexicalBlock(scope: !1093, file: !2, line: 455, column: 9)
!1102 = !DILocation(line: 455, column: 13, scope: !1101, atomGroup: 2, atomRank: 1)
!1103 = !DILocation(line: 456, column: 16, scope: !1104)
!1104 = distinct !DILexicalBlock(scope: !1101, file: !2, line: 455, column: 19)
!1105 = !DILocation(line: 456, column: 47, scope: !1104)
!1106 = !DILocation(line: 456, column: 47, scope: !1104, atomGroup: 3, atomRank: 2)
!1107 = !DILocation(line: 456, column: 9, scope: !1104, atomGroup: 3, atomRank: 1)
!1108 = !DILocation(line: 459, column: 1, scope: !1093, atomGroup: 5, atomRank: 1)
!1109 = distinct !DISubprogram(name: "BtlCharApi_GetSwitchGauge", scope: !2, file: !2, line: 462, type: !284, scopeLine: 462, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1110, keyInstructions: true)
!1110 = !{!1111, !1112}
!1111 = !DILocalVariable(name: "objId", arg: 1, scope: !1109, file: !2, line: 462, type: !22)
!1112 = !DILocalVariable(name: "chr", scope: !1109, file: !2, line: 463, type: !95)
!1113 = !DILocation(line: 0, scope: !1109)
!1114 = !DILocation(line: 463, column: 40, scope: !1109, atomGroup: 1, atomRank: 3)
!1115 = !DILocation(line: 463, column: 40, scope: !1109, atomGroup: 1, atomRank: 2)
!1116 = !DILocation(line: 465, column: 13, scope: !1117, atomGroup: 2, atomRank: 2)
!1117 = distinct !DILexicalBlock(scope: !1109, file: !2, line: 465, column: 9)
!1118 = !DILocation(line: 465, column: 13, scope: !1117, atomGroup: 2, atomRank: 1)
!1119 = !DILocation(line: 466, column: 21, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !1117, file: !2, line: 465, column: 19)
!1121 = !DILocation(line: 466, column: 21, scope: !1120, atomGroup: 3, atomRank: 2)
!1122 = !DILocation(line: 466, column: 9, scope: !1120, atomGroup: 3, atomRank: 1)
!1123 = !DILocation(line: 469, column: 1, scope: !1109, atomGroup: 5, atomRank: 1)
!1124 = distinct !DISubprogram(name: "BtlCharApi_IsBlockedByOpponent", scope: !2, file: !2, line: 472, type: !284, scopeLine: 472, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1125, keyInstructions: true)
!1125 = !{!1126, !1127}
!1126 = !DILocalVariable(name: "objId", arg: 1, scope: !1124, file: !2, line: 472, type: !22)
!1127 = !DILocalVariable(name: "chr", scope: !1124, file: !2, line: 473, type: !95)
!1128 = !DILocation(line: 0, scope: !1124)
!1129 = !DILocation(line: 473, column: 40, scope: !1124, atomGroup: 1, atomRank: 3)
!1130 = !DILocation(line: 473, column: 40, scope: !1124, atomGroup: 1, atomRank: 2)
!1131 = !DILocation(line: 475, column: 13, scope: !1132, atomGroup: 2, atomRank: 2)
!1132 = distinct !DILexicalBlock(scope: !1124, file: !2, line: 475, column: 9)
!1133 = !DILocation(line: 475, column: 13, scope: !1132, atomGroup: 2, atomRank: 1)
!1134 = !DILocation(line: 476, column: 16, scope: !1135, atomGroup: 3, atomRank: 2)
!1135 = distinct !DILexicalBlock(scope: !1132, file: !2, line: 475, column: 19)
!1136 = !DILocation(line: 476, column: 9, scope: !1135, atomGroup: 3, atomRank: 1)
!1137 = !DILocation(line: 479, column: 1, scope: !1124, atomGroup: 5, atomRank: 1)
!1138 = !DISubprogram(name: "BtlMove_IsBlockedByOpponent", scope: !2, file: !2, line: 54, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1139 = distinct !DISubprogram(name: "BtlCharApi_HasParamBit80", scope: !2, file: !2, line: 482, type: !284, scopeLine: 482, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1140, keyInstructions: true)
!1140 = !{!1141, !1142}
!1141 = !DILocalVariable(name: "objId", arg: 1, scope: !1139, file: !2, line: 482, type: !22)
!1142 = !DILocalVariable(name: "chr", scope: !1139, file: !2, line: 483, type: !95)
!1143 = !DILocation(line: 0, scope: !1139)
!1144 = !DILocation(line: 483, column: 40, scope: !1139, atomGroup: 1, atomRank: 3)
!1145 = !DILocation(line: 483, column: 40, scope: !1139, atomGroup: 1, atomRank: 2)
!1146 = !DILocation(line: 485, column: 13, scope: !1147, atomGroup: 2, atomRank: 2)
!1147 = distinct !DILexicalBlock(scope: !1139, file: !2, line: 485, column: 9)
!1148 = !DILocation(line: 485, column: 13, scope: !1147, atomGroup: 2, atomRank: 1)
!1149 = !DILocation(line: 486, column: 17, scope: !1150)
!1150 = distinct !DILexicalBlock(scope: !1147, file: !2, line: 485, column: 19)
!1151 = !DILocation(line: 486, column: 39, scope: !1150)
!1152 = !DILocation(line: 486, column: 45, scope: !1150, atomGroup: 3, atomRank: 2)
!1153 = !DILocation(line: 486, column: 9, scope: !1150, atomGroup: 3, atomRank: 1)
!1154 = !DILocation(line: 489, column: 1, scope: !1139, atomGroup: 5, atomRank: 1)
!1155 = !DISubprogram(name: "BtlParam_GetUnk0", scope: !2, file: !2, line: 79, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1156 = distinct !DISubprogram(name: "BtlCharApi_CanTransform", scope: !2, file: !2, line: 492, type: !284, scopeLine: 492, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1157, keyInstructions: true)
!1157 = !{!1158, !1159, !1160}
!1158 = !DILocalVariable(name: "objId", arg: 1, scope: !1156, file: !2, line: 492, type: !22)
!1159 = !DILocalVariable(name: "chr", scope: !1156, file: !2, line: 493, type: !95)
!1160 = !DILocalVariable(name: "slot", scope: !1156, file: !2, line: 494, type: !22)
!1161 = !DILocation(line: 0, scope: !1156)
!1162 = !DILocation(line: 493, column: 40, scope: !1156, atomGroup: 1, atomRank: 3)
!1163 = !DILocation(line: 493, column: 40, scope: !1156, atomGroup: 1, atomRank: 2)
!1164 = !DILocation(line: 496, column: 13, scope: !1165, atomGroup: 2, atomRank: 2)
!1165 = distinct !DILexicalBlock(scope: !1156, file: !2, line: 496, column: 9)
!1166 = !DILocation(line: 496, column: 13, scope: !1165, atomGroup: 2, atomRank: 1)
!1167 = !DILocation(line: 497, column: 16, scope: !1168, atomGroup: 3, atomRank: 2)
!1168 = distinct !DILexicalBlock(scope: !1165, file: !2, line: 496, column: 19)
!1169 = !DILocation(line: 498, column: 18, scope: !1170, atomGroup: 4, atomRank: 2)
!1170 = distinct !DILexicalBlock(scope: !1168, file: !2, line: 498, column: 13)
!1171 = !DILocation(line: 498, column: 18, scope: !1170, atomGroup: 4, atomRank: 1)
!1172 = !DILocation(line: 501, column: 16, scope: !1168)
!1173 = !DILocation(line: 501, column: 53, scope: !1168, atomGroup: 6, atomRank: 3)
!1174 = !DILocation(line: 501, column: 53, scope: !1168, atomGroup: 6, atomRank: 2)
!1175 = !DILocation(line: 501, column: 9, scope: !1168, atomGroup: 6, atomRank: 1)
!1176 = !DILocation(line: 504, column: 1, scope: !1156, atomGroup: 8, atomRank: 1)
!1177 = !DISubprogram(name: "BtlParam_GetUnkAC", scope: !2, file: !2, line: 80, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1178 = !DISubprogram(name: "BtlAct_CanTransform", scope: !2, file: !2, line: 70, type: !1179, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1179 = !DISubroutineType(types: !1180)
!1180 = !{!22, !225, !39, !22, !22}
!1181 = distinct !DISubprogram(name: "BtlCharApi_CanFuse", scope: !2, file: !2, line: 507, type: !284, scopeLine: 507, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1182, keyInstructions: true)
!1182 = !{!1183, !1184, !1185}
!1183 = !DILocalVariable(name: "objId", arg: 1, scope: !1181, file: !2, line: 507, type: !22)
!1184 = !DILocalVariable(name: "chr", scope: !1181, file: !2, line: 508, type: !95)
!1185 = !DILocalVariable(name: "i", scope: !1181, file: !2, line: 509, type: !22)
!1186 = !DILocation(line: 0, scope: !1181)
!1187 = !DILocation(line: 508, column: 40, scope: !1181, atomGroup: 1, atomRank: 3)
!1188 = !DILocation(line: 508, column: 40, scope: !1181, atomGroup: 1, atomRank: 2)
!1189 = !DILocation(line: 511, column: 13, scope: !1190, atomGroup: 2, atomRank: 2)
!1190 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 511, column: 9)
!1191 = !DILocation(line: 511, column: 13, scope: !1190, atomGroup: 2, atomRank: 1)
!1192 = !DILocation(line: 515, column: 13, scope: !1193)
!1193 = distinct !DILexicalBlock(scope: !1194, file: !2, line: 515, column: 13)
!1194 = distinct !DILexicalBlock(scope: !1195, file: !2, line: 514, column: 29)
!1195 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 514, column: 5)
!1196 = !DILocation(line: 515, column: 13, scope: !1193, atomGroup: 7, atomRank: 2)
!1197 = !DILocation(line: 515, column: 13, scope: !1193, atomGroup: 7, atomRank: 1)
!1198 = !DILocation(line: 515, column: 13, scope: !1193, atomGroup: 59, atomRank: 2)
!1199 = !DILocation(line: 515, column: 13, scope: !1193, atomGroup: 59, atomRank: 1)
!1200 = !DILocation(line: 515, column: 13, scope: !1193, atomGroup: 63, atomRank: 2)
!1201 = !DILocation(line: 515, column: 13, scope: !1193, atomGroup: 63, atomRank: 1)
!1202 = !DILocation(line: 520, column: 1, scope: !1181, atomGroup: 12, atomRank: 1)
!1203 = !DISubprogram(name: "BtlAct_CanFuse", scope: !2, file: !2, line: 71, type: !1204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1204 = !DISubroutineType(types: !1205)
!1205 = !{!22, !225, !22, !22, !22, !492}
!1206 = distinct !DISubprogram(name: "BtlCharApi_CanSwitch", scope: !2, file: !2, line: 523, type: !284, scopeLine: 523, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1207, keyInstructions: true)
!1207 = !{!1208, !1209}
!1208 = !DILocalVariable(name: "objId", arg: 1, scope: !1206, file: !2, line: 523, type: !22)
!1209 = !DILocalVariable(name: "chr", scope: !1206, file: !2, line: 524, type: !95)
!1210 = !DILocation(line: 0, scope: !1206)
!1211 = !DILocation(line: 524, column: 40, scope: !1206, atomGroup: 1, atomRank: 3)
!1212 = !DILocation(line: 524, column: 40, scope: !1206, atomGroup: 1, atomRank: 2)
!1213 = !DILocation(line: 526, column: 13, scope: !1214, atomGroup: 2, atomRank: 2)
!1214 = distinct !DILexicalBlock(scope: !1206, file: !2, line: 526, column: 9)
!1215 = !DILocation(line: 526, column: 13, scope: !1214, atomGroup: 2, atomRank: 1)
!1216 = !DILocation(line: 527, column: 16, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1214, file: !2, line: 526, column: 19)
!1218 = !DILocation(line: 527, column: 44, scope: !1217, atomGroup: 3, atomRank: 3)
!1219 = !DILocation(line: 527, column: 44, scope: !1217, atomGroup: 3, atomRank: 2)
!1220 = !DILocation(line: 527, column: 9, scope: !1217, atomGroup: 3, atomRank: 1)
!1221 = !DILocation(line: 530, column: 1, scope: !1206, atomGroup: 5, atomRank: 1)
!1222 = !DISubprogram(name: "BtlAct_CanSwitch", scope: !2, file: !2, line: 72, type: !1223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1223 = !DISubroutineType(types: !1224)
!1224 = !{!22, !225, !22, !22}
!1225 = distinct !DISubprogram(name: "BtlCharApi_GetCpuLevel", scope: !2, file: !2, line: 533, type: !284, scopeLine: 533, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1226, keyInstructions: true)
!1226 = !{!1227, !1228}
!1227 = !DILocalVariable(name: "objId", arg: 1, scope: !1225, file: !2, line: 533, type: !22)
!1228 = !DILocalVariable(name: "chr", scope: !1225, file: !2, line: 534, type: !95)
!1229 = !DILocation(line: 0, scope: !1225)
!1230 = !DILocation(line: 534, column: 40, scope: !1225, atomGroup: 1, atomRank: 3)
!1231 = !DILocation(line: 534, column: 40, scope: !1225, atomGroup: 1, atomRank: 2)
!1232 = !DILocation(line: 536, column: 13, scope: !1233, atomGroup: 2, atomRank: 2)
!1233 = distinct !DILexicalBlock(scope: !1225, file: !2, line: 536, column: 9)
!1234 = !DILocation(line: 536, column: 13, scope: !1233, atomGroup: 2, atomRank: 1)
!1235 = !DILocation(line: 537, column: 16, scope: !1236)
!1236 = distinct !DILexicalBlock(scope: !1233, file: !2, line: 536, column: 19)
!1237 = !DILocation(line: 537, column: 42, scope: !1236)
!1238 = !DILocation(line: 537, column: 42, scope: !1236, atomGroup: 3, atomRank: 2)
!1239 = !DILocation(line: 537, column: 9, scope: !1236, atomGroup: 3, atomRank: 1)
!1240 = !DILocation(line: 540, column: 1, scope: !1225, atomGroup: 5, atomRank: 1)
!1241 = !DISubprogram(name: "BtlMember_GetActive", scope: !2, file: !2, line: 37, type: !1242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1242 = !DISubroutineType(types: !1243)
!1243 = !{!1244, !225}
!1244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1245, size: 64)
!1245 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBMember", file: !97, line: 40, baseType: !1246)
!1246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBMember", file: !97, line: 35, size: 768, elements: !1247)
!1247 = !{!1248, !1252, !1253, !1254}
!1248 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1246, file: !97, line: 36, baseType: !1249, size: 448)
!1249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 448, elements: !1250)
!1250 = !{!1251}
!1251 = !DISubrange(count: 56)
!1252 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1246, file: !97, line: 37, baseType: !22, size: 32, offset: 448)
!1253 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1246, file: !97, line: 38, baseType: !22, size: 32, offset: 480)
!1254 = !DIDerivedType(tag: DW_TAG_member, name: "gauge", scope: !1246, file: !97, line: 39, baseType: !1018, size: 256, offset: 512)
!1255 = distinct !DISubprogram(name: "BtlCharApi_GetAiType", scope: !2, file: !2, line: 543, type: !284, scopeLine: 543, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1256, keyInstructions: true)
!1256 = !{!1257, !1258}
!1257 = !DILocalVariable(name: "objId", arg: 1, scope: !1255, file: !2, line: 543, type: !22)
!1258 = !DILocalVariable(name: "chr", scope: !1255, file: !2, line: 544, type: !95)
!1259 = !DILocation(line: 0, scope: !1255)
!1260 = !DILocation(line: 544, column: 40, scope: !1255, atomGroup: 1, atomRank: 3)
!1261 = !DILocation(line: 544, column: 40, scope: !1255, atomGroup: 1, atomRank: 2)
!1262 = !DILocation(line: 546, column: 13, scope: !1263, atomGroup: 2, atomRank: 2)
!1263 = distinct !DILexicalBlock(scope: !1255, file: !2, line: 546, column: 9)
!1264 = !DILocation(line: 546, column: 13, scope: !1263, atomGroup: 2, atomRank: 1)
!1265 = !DILocation(line: 547, column: 16, scope: !1266)
!1266 = distinct !DILexicalBlock(scope: !1263, file: !2, line: 546, column: 19)
!1267 = !DILocation(line: 547, column: 42, scope: !1266)
!1268 = !DILocation(line: 547, column: 42, scope: !1266, atomGroup: 3, atomRank: 2)
!1269 = !DILocation(line: 547, column: 9, scope: !1266, atomGroup: 3, atomRank: 1)
!1270 = !DILocation(line: 550, column: 1, scope: !1255, atomGroup: 5, atomRank: 1)
!1271 = distinct !DISubprogram(name: "BtlCharApi_IsUnk1070Set", scope: !2, file: !2, line: 553, type: !284, scopeLine: 553, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1272, keyInstructions: true)
!1272 = !{!1273, !1274}
!1273 = !DILocalVariable(name: "objId", arg: 1, scope: !1271, file: !2, line: 553, type: !22)
!1274 = !DILocalVariable(name: "chr", scope: !1271, file: !2, line: 554, type: !95)
!1275 = !DILocation(line: 0, scope: !1271)
!1276 = !DILocation(line: 554, column: 40, scope: !1271, atomGroup: 1, atomRank: 3)
!1277 = !DILocation(line: 554, column: 40, scope: !1271, atomGroup: 1, atomRank: 2)
!1278 = !DILocation(line: 556, column: 13, scope: !1279, atomGroup: 2, atomRank: 2)
!1279 = distinct !DILexicalBlock(scope: !1271, file: !2, line: 556, column: 9)
!1280 = !DILocation(line: 556, column: 13, scope: !1279, atomGroup: 2, atomRank: 1)
!1281 = !DILocation(line: 557, column: 21, scope: !1282)
!1282 = distinct !DILexicalBlock(scope: !1279, file: !2, line: 556, column: 19)
!1283 = !DILocation(line: 557, column: 29, scope: !1282, atomGroup: 3, atomRank: 3)
!1284 = !DILocation(line: 557, column: 29, scope: !1282, atomGroup: 3, atomRank: 2)
!1285 = !DILocation(line: 557, column: 9, scope: !1282, atomGroup: 3, atomRank: 1)
!1286 = !DILocation(line: 560, column: 1, scope: !1271, atomGroup: 5, atomRank: 1)
!1287 = distinct !DISubprogram(name: "BtlCharApi_GetTransformCost", scope: !2, file: !2, line: 563, type: !284, scopeLine: 563, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1288, keyInstructions: true)
!1288 = !{!1289, !1290, !1291}
!1289 = !DILocalVariable(name: "objId", arg: 1, scope: !1287, file: !2, line: 563, type: !22)
!1290 = !DILocalVariable(name: "chr", scope: !1287, file: !2, line: 564, type: !95)
!1291 = !DILocalVariable(name: "slot", scope: !1287, file: !2, line: 565, type: !22)
!1292 = !DILocation(line: 0, scope: !1287)
!1293 = !DILocation(line: 564, column: 40, scope: !1287, atomGroup: 1, atomRank: 3)
!1294 = !DILocation(line: 564, column: 40, scope: !1287, atomGroup: 1, atomRank: 2)
!1295 = !DILocation(line: 567, column: 13, scope: !1296, atomGroup: 2, atomRank: 2)
!1296 = distinct !DILexicalBlock(scope: !1287, file: !2, line: 567, column: 9)
!1297 = !DILocation(line: 567, column: 13, scope: !1296, atomGroup: 2, atomRank: 1)
!1298 = !DILocation(line: 568, column: 13, scope: !1299)
!1299 = distinct !DILexicalBlock(scope: !1300, file: !2, line: 568, column: 13)
!1300 = distinct !DILexicalBlock(scope: !1296, file: !2, line: 567, column: 19)
!1301 = !DILocation(line: 568, column: 38, scope: !1299, atomGroup: 3, atomRank: 2)
!1302 = !DILocation(line: 568, column: 38, scope: !1299, atomGroup: 3, atomRank: 1)
!1303 = !DILocation(line: 569, column: 20, scope: !1304, atomGroup: 4, atomRank: 2)
!1304 = distinct !DILexicalBlock(scope: !1299, file: !2, line: 568, column: 44)
!1305 = !DILocation(line: 570, column: 22, scope: !1306, atomGroup: 5, atomRank: 2)
!1306 = distinct !DILexicalBlock(scope: !1304, file: !2, line: 570, column: 17)
!1307 = !DILocation(line: 570, column: 22, scope: !1306, atomGroup: 5, atomRank: 1)
!1308 = !DILocation(line: 573, column: 20, scope: !1304, atomGroup: 7, atomRank: 2)
!1309 = !DILocation(line: 573, column: 13, scope: !1304, atomGroup: 7, atomRank: 1)
!1310 = !DILocation(line: 578, column: 1, scope: !1287, atomGroup: 10, atomRank: 1)
!1311 = !DISubprogram(name: "BtlParam_CountSlots", scope: !2, file: !2, line: 83, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1312 = !DISubprogram(name: "BtlParam_GetSlotCost", scope: !2, file: !2, line: 82, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1313 = distinct !DISubprogram(name: "BtlCharApi_PickFusionSlot", scope: !2, file: !2, line: 582, type: !284, scopeLine: 582, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1314, keyInstructions: true)
!1314 = !{!1315, !1316, !1318, !1319, !1320, !1321, !1322, !1323}
!1315 = !DILocalVariable(name: "objId", arg: 1, scope: !1313, file: !2, line: 582, type: !22)
!1316 = !DILocalVariable(name: "list", scope: !1313, file: !2, line: 583, type: !1317)
!1317 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !345)
!1318 = !DILocalVariable(name: "chr", scope: !1313, file: !2, line: 584, type: !95)
!1319 = !DILocalVariable(name: "n", scope: !1313, file: !2, line: 585, type: !22)
!1320 = !DILocalVariable(name: "blast", scope: !1313, file: !2, line: 586, type: !22)
!1321 = !DILocalVariable(name: "r", scope: !1313, file: !2, line: 587, type: !22)
!1322 = !DILocalVariable(name: "i", scope: !1313, file: !2, line: 588, type: !22)
!1323 = !DILocalVariable(name: "cost", scope: !1313, file: !2, line: 589, type: !22)
!1324 = distinct !DIAssignID()
!1325 = !DILocation(line: 0, scope: !1313)
!1326 = !DILocation(line: 583, column: 5, scope: !1313)
!1327 = !DILocation(line: 584, column: 40, scope: !1313, atomGroup: 1, atomRank: 3)
!1328 = !DILocation(line: 584, column: 40, scope: !1313, atomGroup: 1, atomRank: 2)
!1329 = !DILocalVariable(name: "side", arg: 1, scope: !1330, file: !2, line: 2056, type: !22)
!1330 = distinct !DISubprogram(name: "BtlSide_GetBlast", scope: !2, file: !2, line: 2056, type: !284, scopeLine: 2056, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1331, keyInstructions: true)
!1331 = !{!1329, !1332}
!1332 = !DILocalVariable(name: "chr", scope: !1330, file: !2, line: 2057, type: !95)
!1333 = !DILocation(line: 0, scope: !1330, inlinedAt: !1334)
!1334 = distinct !DILocation(line: 586, column: 17, scope: !1313)
!1335 = !DILocation(line: 2057, column: 40, scope: !1330, inlinedAt: !1334, atomGroup: 1, atomRank: 3)
!1336 = !DILocation(line: 2057, column: 40, scope: !1330, inlinedAt: !1334, atomGroup: 1, atomRank: 2)
!1337 = !DILocation(line: 2059, column: 13, scope: !1338, inlinedAt: !1334, atomGroup: 2, atomRank: 2)
!1338 = distinct !DILexicalBlock(scope: !1330, file: !2, line: 2059, column: 9)
!1339 = !DILocation(line: 2059, column: 13, scope: !1338, inlinedAt: !1334, atomGroup: 2, atomRank: 1)
!1340 = !DILocation(line: 2060, column: 16, scope: !1341, inlinedAt: !1334)
!1341 = distinct !DILexicalBlock(scope: !1338, file: !2, line: 2059, column: 19)
!1342 = !DILocation(line: 2060, column: 47, scope: !1341, inlinedAt: !1334)
!1343 = !DILocation(line: 2060, column: 47, scope: !1341, inlinedAt: !1334, atomGroup: 3, atomRank: 2)
!1344 = !DILocation(line: 2060, column: 9, scope: !1341, inlinedAt: !1334, atomGroup: 3, atomRank: 1)
!1345 = !DILocation(line: 587, column: 13, scope: !1313, atomGroup: 4, atomRank: 2)
!1346 = !DILocation(line: 591, column: 13, scope: !1347, atomGroup: 5, atomRank: 2)
!1347 = distinct !DILexicalBlock(scope: !1313, file: !2, line: 591, column: 9)
!1348 = !DILocation(line: 591, column: 13, scope: !1347, atomGroup: 5, atomRank: 1)
!1349 = !DILocation(line: 595, column: 16, scope: !1350, atomGroup: 10, atomRank: 2)
!1350 = distinct !DILexicalBlock(scope: !1351, file: !2, line: 594, column: 29)
!1351 = distinct !DILexicalBlock(scope: !1313, file: !2, line: 594, column: 5)
!1352 = !DILocation(line: 596, column: 18, scope: !1353, atomGroup: 11, atomRank: 2)
!1353 = distinct !DILexicalBlock(scope: !1350, file: !2, line: 596, column: 13)
!1354 = !DILocation(line: 596, column: 23, scope: !1353, atomGroup: 11, atomRank: 1)
!1355 = !DILocation(line: 597, column: 21, scope: !1356, atomGroup: 13, atomRank: 1)
!1356 = distinct !DILexicalBlock(scope: !1353, file: !2, line: 596, column: 43)
!1357 = !DILocation(line: 599, column: 9, scope: !1356)
!1358 = !DILocation(line: 595, column: 16, scope: !1350, atomGroup: 69, atomRank: 2)
!1359 = !DILocation(line: 596, column: 18, scope: !1353, atomGroup: 70, atomRank: 2)
!1360 = !DILocation(line: 596, column: 23, scope: !1353, atomGroup: 70, atomRank: 1)
!1361 = !DILocation(line: 597, column: 13, scope: !1356)
!1362 = !DILocation(line: 597, column: 21, scope: !1356, atomGroup: 71, atomRank: 1)
!1363 = !DILocation(line: 598, column: 14, scope: !1356, atomGroup: 72, atomRank: 2)
!1364 = !DILocation(line: 595, column: 16, scope: !1350, atomGroup: 76, atomRank: 2)
!1365 = !DILocation(line: 596, column: 18, scope: !1353, atomGroup: 77, atomRank: 2)
!1366 = !DILocation(line: 596, column: 23, scope: !1353, atomGroup: 77, atomRank: 1)
!1367 = !DILocation(line: 597, column: 21, scope: !1356, atomGroup: 78, atomRank: 1)
!1368 = !DILocation(line: 598, column: 14, scope: !1356, atomGroup: 79, atomRank: 2)
!1369 = !DILocation(line: 601, column: 5, scope: !1313, atomGroup: 17, atomRank: 1)
!1370 = !DILocation(line: 603, column: 16, scope: !1371, atomGroup: 18, atomRank: 2)
!1371 = distinct !DILexicalBlock(scope: !1313, file: !2, line: 601, column: 16)
!1372 = !DILocation(line: 603, column: 9, scope: !1371, atomGroup: 18, atomRank: 1)
!1373 = !DILocation(line: 607, column: 21, scope: !1371)
!1374 = !DILocation(line: 607, column: 16, scope: !1371)
!1375 = !DILocation(line: 607, column: 16, scope: !1371, atomGroup: 20, atomRank: 2)
!1376 = !DILocation(line: 607, column: 9, scope: !1371, atomGroup: 20, atomRank: 1)
!1377 = !DILocation(line: 609, column: 15, scope: !1378, atomGroup: 21, atomRank: 2)
!1378 = distinct !DILexicalBlock(scope: !1371, file: !2, line: 609, column: 13)
!1379 = !DILocation(line: 609, column: 15, scope: !1378, atomGroup: 21, atomRank: 1)
!1380 = !DILocation(line: 612, column: 18, scope: !1371)
!1381 = !DILocation(line: 612, column: 16, scope: !1371, atomGroup: 23, atomRank: 2)
!1382 = !DILocation(line: 612, column: 9, scope: !1371, atomGroup: 23, atomRank: 1)
!1383 = !DILocation(line: 615, column: 1, scope: !1313)
!1384 = !DILocation(line: 615, column: 1, scope: !1313, atomGroup: 25, atomRank: 1)
!1385 = !DILocation(line: 0, scope: !1330)
!1386 = !DILocation(line: 2057, column: 40, scope: !1330, atomGroup: 1, atomRank: 3)
!1387 = !DILocation(line: 2057, column: 40, scope: !1330, atomGroup: 1, atomRank: 2)
!1388 = !DILocation(line: 2059, column: 13, scope: !1338, atomGroup: 2, atomRank: 2)
!1389 = !DILocation(line: 2059, column: 13, scope: !1338, atomGroup: 2, atomRank: 1)
!1390 = !DILocation(line: 2060, column: 16, scope: !1341)
!1391 = !DILocation(line: 2060, column: 47, scope: !1341)
!1392 = !DILocation(line: 2060, column: 47, scope: !1341, atomGroup: 3, atomRank: 2)
!1393 = !DILocation(line: 2060, column: 9, scope: !1341, atomGroup: 3, atomRank: 1)
!1394 = !DILocation(line: 2063, column: 1, scope: !1330, atomGroup: 5, atomRank: 1)
!1395 = !DISubprogram(name: "Rand_Range", scope: !2, file: !2, line: 61, type: !284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1396 = !DISubprogram(name: "BtlParam_GetCostAE", scope: !2, file: !2, line: 85, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1397 = distinct !DISubprogram(name: "BtlCharApi_PickTransformSlot", scope: !2, file: !2, line: 619, type: !284, scopeLine: 619, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1398, keyInstructions: true)
!1398 = !{!1399, !1400, !1402, !1403, !1404, !1405, !1406, !1407, !1408}
!1399 = !DILocalVariable(name: "objId", arg: 1, scope: !1397, file: !2, line: 619, type: !22)
!1400 = !DILocalVariable(name: "list", scope: !1397, file: !2, line: 620, type: !1401)
!1401 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !334)
!1402 = !DILocalVariable(name: "n", scope: !1397, file: !2, line: 621, type: !22)
!1403 = !DILocalVariable(name: "chr", scope: !1397, file: !2, line: 622, type: !95)
!1404 = !DILocalVariable(name: "has3", scope: !1397, file: !2, line: 623, type: !22)
!1405 = !DILocalVariable(name: "blast", scope: !1397, file: !2, line: 624, type: !22)
!1406 = !DILocalVariable(name: "r", scope: !1397, file: !2, line: 625, type: !22)
!1407 = !DILocalVariable(name: "i", scope: !1397, file: !2, line: 626, type: !22)
!1408 = !DILocalVariable(name: "cost", scope: !1397, file: !2, line: 627, type: !22)
!1409 = distinct !DIAssignID()
!1410 = !DILocation(line: 0, scope: !1397)
!1411 = !DILocation(line: 620, column: 5, scope: !1397)
!1412 = !DILocation(line: 622, column: 40, scope: !1397, atomGroup: 2, atomRank: 3)
!1413 = !DILocation(line: 622, column: 40, scope: !1397, atomGroup: 2, atomRank: 2)
!1414 = !DILocation(line: 0, scope: !1330, inlinedAt: !1415)
!1415 = distinct !DILocation(line: 624, column: 17, scope: !1397)
!1416 = !DILocation(line: 2057, column: 40, scope: !1330, inlinedAt: !1415, atomGroup: 1, atomRank: 3)
!1417 = !DILocation(line: 2057, column: 40, scope: !1330, inlinedAt: !1415, atomGroup: 1, atomRank: 2)
!1418 = !DILocation(line: 2059, column: 13, scope: !1338, inlinedAt: !1415, atomGroup: 2, atomRank: 2)
!1419 = !DILocation(line: 2059, column: 13, scope: !1338, inlinedAt: !1415, atomGroup: 2, atomRank: 1)
!1420 = !DILocation(line: 2060, column: 16, scope: !1341, inlinedAt: !1415)
!1421 = !DILocation(line: 2060, column: 47, scope: !1341, inlinedAt: !1415)
!1422 = !DILocation(line: 2060, column: 47, scope: !1341, inlinedAt: !1415, atomGroup: 3, atomRank: 2)
!1423 = !DILocation(line: 2060, column: 9, scope: !1341, inlinedAt: !1415, atomGroup: 3, atomRank: 1)
!1424 = !DILocation(line: 625, column: 13, scope: !1397, atomGroup: 5, atomRank: 2)
!1425 = !DILocation(line: 629, column: 13, scope: !1426, atomGroup: 6, atomRank: 2)
!1426 = distinct !DILexicalBlock(scope: !1397, file: !2, line: 629, column: 9)
!1427 = !DILocation(line: 629, column: 13, scope: !1426, atomGroup: 6, atomRank: 1)
!1428 = !DILocation(line: 633, column: 16, scope: !1429, atomGroup: 11, atomRank: 2)
!1429 = distinct !DILexicalBlock(scope: !1430, file: !2, line: 632, column: 29)
!1430 = distinct !DILexicalBlock(scope: !1397, file: !2, line: 632, column: 5)
!1431 = !DILocation(line: 634, column: 18, scope: !1432, atomGroup: 12, atomRank: 2)
!1432 = distinct !DILexicalBlock(scope: !1429, file: !2, line: 634, column: 13)
!1433 = !DILocation(line: 634, column: 23, scope: !1432, atomGroup: 12, atomRank: 1)
!1434 = !DILocation(line: 640, column: 17, scope: !1429, atomGroup: 17, atomRank: 1)
!1435 = !DILocation(line: 645, column: 5, scope: !1429, atomGroup: 22, atomRank: 1)
!1436 = !DILocation(line: 633, column: 16, scope: !1429, atomGroup: 85, atomRank: 2)
!1437 = !DILocation(line: 634, column: 18, scope: !1432, atomGroup: 86, atomRank: 2)
!1438 = !DILocation(line: 634, column: 23, scope: !1432, atomGroup: 86, atomRank: 1)
!1439 = !DILocation(line: 640, column: 9, scope: !1429)
!1440 = !DILocation(line: 640, column: 17, scope: !1429, atomGroup: 87, atomRank: 1)
!1441 = !DILocation(line: 644, column: 10, scope: !1429, atomGroup: 89, atomRank: 2)
!1442 = !DILocation(line: 645, column: 5, scope: !1429, atomGroup: 90, atomRank: 1)
!1443 = !DILocation(line: 633, column: 16, scope: !1429, atomGroup: 94, atomRank: 2)
!1444 = !DILocation(line: 634, column: 18, scope: !1432, atomGroup: 95, atomRank: 2)
!1445 = !DILocation(line: 634, column: 23, scope: !1432, atomGroup: 95, atomRank: 1)
!1446 = !DILocation(line: 640, column: 17, scope: !1429, atomGroup: 96, atomRank: 1)
!1447 = !DILocation(line: 644, column: 10, scope: !1429, atomGroup: 98, atomRank: 2)
!1448 = !DILocation(line: 645, column: 5, scope: !1429, atomGroup: 99, atomRank: 1)
!1449 = !DILocation(line: 633, column: 16, scope: !1429, atomGroup: 103, atomRank: 2)
!1450 = !DILocation(line: 634, column: 23, scope: !1432, atomGroup: 104, atomRank: 1)
!1451 = !DILocation(line: 640, column: 17, scope: !1429, atomGroup: 105, atomRank: 1)
!1452 = !DILocation(line: 644, column: 10, scope: !1429, atomGroup: 107, atomRank: 2)
!1453 = !DILocation(line: 645, column: 5, scope: !1429, atomGroup: 108, atomRank: 1)
!1454 = !DILocation(line: 646, column: 5, scope: !1397, atomGroup: 23, atomRank: 1)
!1455 = !DILocation(line: 650, column: 16, scope: !1456, atomGroup: 24, atomRank: 2)
!1456 = distinct !DILexicalBlock(scope: !1397, file: !2, line: 646, column: 16)
!1457 = !DILocation(line: 650, column: 9, scope: !1456, atomGroup: 24, atomRank: 1)
!1458 = !DILocation(line: 652, column: 13, scope: !1459, atomGroup: 25, atomRank: 1)
!1459 = distinct !DILexicalBlock(scope: !1456, file: !2, line: 652, column: 13)
!1460 = !DILocation(line: 653, column: 19, scope: !1461, atomGroup: 26, atomRank: 2)
!1461 = distinct !DILexicalBlock(scope: !1462, file: !2, line: 653, column: 17)
!1462 = distinct !DILexicalBlock(scope: !1459, file: !2, line: 652, column: 19)
!1463 = !DILocation(line: 653, column: 19, scope: !1461, atomGroup: 26, atomRank: 1)
!1464 = !DILocation(line: 658, column: 21, scope: !1456)
!1465 = !DILocation(line: 658, column: 16, scope: !1456)
!1466 = !DILocation(line: 658, column: 16, scope: !1456, atomGroup: 29, atomRank: 2)
!1467 = !DILocation(line: 658, column: 9, scope: !1456, atomGroup: 29, atomRank: 1)
!1468 = !DILocation(line: 660, column: 13, scope: !1469, atomGroup: 30, atomRank: 1)
!1469 = distinct !DILexicalBlock(scope: !1456, file: !2, line: 660, column: 13)
!1470 = !DILocation(line: 661, column: 19, scope: !1471, atomGroup: 31, atomRank: 2)
!1471 = distinct !DILexicalBlock(scope: !1472, file: !2, line: 661, column: 17)
!1472 = distinct !DILexicalBlock(scope: !1469, file: !2, line: 660, column: 19)
!1473 = !DILocation(line: 661, column: 19, scope: !1471, atomGroup: 31, atomRank: 1)
!1474 = !DILocation(line: 664, column: 19, scope: !1475, atomGroup: 33, atomRank: 2)
!1475 = distinct !DILexicalBlock(scope: !1472, file: !2, line: 664, column: 17)
!1476 = !DILocation(line: 664, column: 19, scope: !1475, atomGroup: 33, atomRank: 1)
!1477 = !DILocation(line: 665, column: 24, scope: !1478, atomGroup: 34, atomRank: 2)
!1478 = distinct !DILexicalBlock(scope: !1475, file: !2, line: 664, column: 25)
!1479 = !DILocation(line: 665, column: 17, scope: !1478, atomGroup: 34, atomRank: 1)
!1480 = !DILocation(line: 667, column: 20, scope: !1472)
!1481 = !DILocation(line: 667, column: 20, scope: !1472, atomGroup: 35, atomRank: 2)
!1482 = !DILocation(line: 667, column: 13, scope: !1472, atomGroup: 35, atomRank: 1)
!1483 = !DILocation(line: 669, column: 15, scope: !1484, atomGroup: 36, atomRank: 2)
!1484 = distinct !DILexicalBlock(scope: !1456, file: !2, line: 669, column: 13)
!1485 = !DILocation(line: 669, column: 15, scope: !1484, atomGroup: 36, atomRank: 1)
!1486 = !DILocation(line: 670, column: 20, scope: !1487, atomGroup: 37, atomRank: 2)
!1487 = distinct !DILexicalBlock(scope: !1484, file: !2, line: 669, column: 21)
!1488 = !DILocation(line: 670, column: 13, scope: !1487, atomGroup: 37, atomRank: 1)
!1489 = !DILocation(line: 672, column: 15, scope: !1490, atomGroup: 38, atomRank: 2)
!1490 = distinct !DILexicalBlock(scope: !1456, file: !2, line: 672, column: 13)
!1491 = !DILocation(line: 672, column: 15, scope: !1490, atomGroup: 38, atomRank: 1)
!1492 = !DILocation(line: 673, column: 20, scope: !1493)
!1493 = distinct !DILexicalBlock(scope: !1490, file: !2, line: 672, column: 21)
!1494 = !DILocation(line: 673, column: 20, scope: !1493, atomGroup: 39, atomRank: 2)
!1495 = !DILocation(line: 673, column: 13, scope: !1493, atomGroup: 39, atomRank: 1)
!1496 = !DILocation(line: 675, column: 16, scope: !1456)
!1497 = !DILocation(line: 675, column: 16, scope: !1456, atomGroup: 40, atomRank: 2)
!1498 = !DILocation(line: 675, column: 9, scope: !1456, atomGroup: 40, atomRank: 1)
!1499 = !DILocation(line: 677, column: 13, scope: !1500, atomGroup: 41, atomRank: 1)
!1500 = distinct !DILexicalBlock(scope: !1456, file: !2, line: 677, column: 13)
!1501 = !DILocation(line: 678, column: 19, scope: !1502, atomGroup: 42, atomRank: 2)
!1502 = distinct !DILexicalBlock(scope: !1503, file: !2, line: 678, column: 17)
!1503 = distinct !DILexicalBlock(scope: !1500, file: !2, line: 677, column: 19)
!1504 = !DILocation(line: 678, column: 19, scope: !1502, atomGroup: 42, atomRank: 1)
!1505 = !DILocation(line: 681, column: 19, scope: !1506, atomGroup: 44, atomRank: 2)
!1506 = distinct !DILexicalBlock(scope: !1503, file: !2, line: 681, column: 17)
!1507 = !DILocation(line: 681, column: 19, scope: !1506, atomGroup: 44, atomRank: 1)
!1508 = !DILocation(line: 682, column: 24, scope: !1509, atomGroup: 45, atomRank: 2)
!1509 = distinct !DILexicalBlock(scope: !1506, file: !2, line: 681, column: 25)
!1510 = !DILocation(line: 682, column: 17, scope: !1509, atomGroup: 45, atomRank: 1)
!1511 = !DILocation(line: 684, column: 19, scope: !1512, atomGroup: 46, atomRank: 2)
!1512 = distinct !DILexicalBlock(scope: !1503, file: !2, line: 684, column: 17)
!1513 = !DILocation(line: 684, column: 19, scope: !1512, atomGroup: 46, atomRank: 1)
!1514 = !DILocation(line: 685, column: 24, scope: !1515)
!1515 = distinct !DILexicalBlock(scope: !1512, file: !2, line: 684, column: 25)
!1516 = !DILocation(line: 685, column: 24, scope: !1515, atomGroup: 47, atomRank: 2)
!1517 = !DILocation(line: 685, column: 17, scope: !1515, atomGroup: 47, atomRank: 1)
!1518 = !DILocation(line: 687, column: 20, scope: !1503)
!1519 = !DILocation(line: 687, column: 20, scope: !1503, atomGroup: 48, atomRank: 2)
!1520 = !DILocation(line: 687, column: 13, scope: !1503, atomGroup: 48, atomRank: 1)
!1521 = !DILocation(line: 692, column: 1, scope: !1397)
!1522 = !DILocation(line: 692, column: 1, scope: !1397, atomGroup: 51, atomRank: 1)
!1523 = distinct !DISubprogram(name: "BtlCharApi_IsChangingForm", scope: !2, file: !2, line: 695, type: !284, scopeLine: 695, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1524, keyInstructions: true)
!1524 = !{!1525, !1526, !1527}
!1525 = !DILocalVariable(name: "objId", arg: 1, scope: !1523, file: !2, line: 695, type: !22)
!1526 = !DILocalVariable(name: "chr", scope: !1523, file: !2, line: 696, type: !95)
!1527 = !DILocalVariable(name: "action", scope: !1523, file: !2, line: 697, type: !22)
!1528 = !DILocation(line: 0, scope: !1523)
!1529 = !DILocation(line: 696, column: 40, scope: !1523, atomGroup: 1, atomRank: 3)
!1530 = !DILocation(line: 696, column: 40, scope: !1523, atomGroup: 1, atomRank: 2)
!1531 = !DILocation(line: 699, column: 13, scope: !1532, atomGroup: 2, atomRank: 2)
!1532 = distinct !DILexicalBlock(scope: !1523, file: !2, line: 699, column: 9)
!1533 = !DILocation(line: 699, column: 13, scope: !1532, atomGroup: 2, atomRank: 1)
!1534 = !DILocation(line: 700, column: 18, scope: !1535, atomGroup: 3, atomRank: 2)
!1535 = distinct !DILexicalBlock(scope: !1532, file: !2, line: 699, column: 19)
!1536 = !DILocation(line: 701, column: 9, scope: !1535, atomGroup: 4, atomRank: 1)
!1537 = !DILocation(line: 0, scope: !1535)
!1538 = !DILocation(line: 714, column: 1, scope: !1523, atomGroup: 8, atomRank: 1)
!1539 = distinct !DISubprogram(name: "BtlCharApi_GetParamUnk14", scope: !2, file: !2, line: 717, type: !284, scopeLine: 717, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1540, keyInstructions: true)
!1540 = !{!1541, !1542}
!1541 = !DILocalVariable(name: "objId", arg: 1, scope: !1539, file: !2, line: 717, type: !22)
!1542 = !DILocalVariable(name: "chr", scope: !1539, file: !2, line: 718, type: !95)
!1543 = !DILocation(line: 0, scope: !1539)
!1544 = !DILocation(line: 718, column: 40, scope: !1539, atomGroup: 1, atomRank: 3)
!1545 = !DILocation(line: 718, column: 40, scope: !1539, atomGroup: 1, atomRank: 2)
!1546 = !DILocation(line: 720, column: 13, scope: !1547, atomGroup: 2, atomRank: 2)
!1547 = distinct !DILexicalBlock(scope: !1539, file: !2, line: 720, column: 9)
!1548 = !DILocation(line: 720, column: 13, scope: !1547, atomGroup: 2, atomRank: 1)
!1549 = !DILocation(line: 721, column: 16, scope: !1550)
!1550 = distinct !DILexicalBlock(scope: !1547, file: !2, line: 720, column: 19)
!1551 = !DILocation(line: 721, column: 37, scope: !1550)
!1552 = !DILocation(line: 721, column: 44, scope: !1550)
!1553 = !DILocation(line: 721, column: 44, scope: !1550, atomGroup: 3, atomRank: 2)
!1554 = !DILocation(line: 721, column: 9, scope: !1550, atomGroup: 3, atomRank: 1)
!1555 = !DILocation(line: 724, column: 1, scope: !1539, atomGroup: 5, atomRank: 1)
!1556 = distinct !DISubprogram(name: "BtlCharApi_GetParamFlags", scope: !2, file: !2, line: 727, type: !284, scopeLine: 727, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1557, keyInstructions: true)
!1557 = !{!1558, !1559}
!1558 = !DILocalVariable(name: "objId", arg: 1, scope: !1556, file: !2, line: 727, type: !22)
!1559 = !DILocalVariable(name: "chr", scope: !1556, file: !2, line: 728, type: !95)
!1560 = !DILocation(line: 0, scope: !1556)
!1561 = !DILocation(line: 728, column: 40, scope: !1556, atomGroup: 1, atomRank: 3)
!1562 = !DILocation(line: 728, column: 40, scope: !1556, atomGroup: 1, atomRank: 2)
!1563 = !DILocation(line: 730, column: 13, scope: !1564, atomGroup: 2, atomRank: 2)
!1564 = distinct !DILexicalBlock(scope: !1556, file: !2, line: 730, column: 9)
!1565 = !DILocation(line: 730, column: 13, scope: !1564, atomGroup: 2, atomRank: 1)
!1566 = !DILocation(line: 731, column: 16, scope: !1567)
!1567 = distinct !DILexicalBlock(scope: !1564, file: !2, line: 730, column: 19)
!1568 = !DILocation(line: 731, column: 37, scope: !1567)
!1569 = !DILocation(line: 731, column: 44, scope: !1567)
!1570 = !DILocation(line: 731, column: 44, scope: !1567, atomGroup: 3, atomRank: 2)
!1571 = !DILocation(line: 731, column: 9, scope: !1567, atomGroup: 3, atomRank: 1)
!1572 = !DILocation(line: 734, column: 1, scope: !1556, atomGroup: 5, atomRank: 1)
!1573 = distinct !DISubprogram(name: "BtlCharApi_GetParamUnk18", scope: !2, file: !2, line: 737, type: !284, scopeLine: 737, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1574, keyInstructions: true)
!1574 = !{!1575, !1576}
!1575 = !DILocalVariable(name: "objId", arg: 1, scope: !1573, file: !2, line: 737, type: !22)
!1576 = !DILocalVariable(name: "chr", scope: !1573, file: !2, line: 738, type: !95)
!1577 = !DILocation(line: 0, scope: !1573)
!1578 = !DILocation(line: 738, column: 40, scope: !1573, atomGroup: 1, atomRank: 3)
!1579 = !DILocation(line: 738, column: 40, scope: !1573, atomGroup: 1, atomRank: 2)
!1580 = !DILocation(line: 740, column: 13, scope: !1581, atomGroup: 2, atomRank: 2)
!1581 = distinct !DILexicalBlock(scope: !1573, file: !2, line: 740, column: 9)
!1582 = !DILocation(line: 740, column: 13, scope: !1581, atomGroup: 2, atomRank: 1)
!1583 = !DILocation(line: 741, column: 16, scope: !1584)
!1584 = distinct !DILexicalBlock(scope: !1581, file: !2, line: 740, column: 19)
!1585 = !DILocation(line: 741, column: 37, scope: !1584)
!1586 = !DILocation(line: 741, column: 44, scope: !1584)
!1587 = !DILocation(line: 741, column: 44, scope: !1584, atomGroup: 3, atomRank: 2)
!1588 = !DILocation(line: 741, column: 9, scope: !1584, atomGroup: 3, atomRank: 1)
!1589 = !DILocation(line: 744, column: 1, scope: !1573, atomGroup: 5, atomRank: 1)
!1590 = distinct !DISubprogram(name: "BtlCharApi_GetMemberCount", scope: !2, file: !2, line: 747, type: !284, scopeLine: 747, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1591, keyInstructions: true)
!1591 = !{!1592, !1593}
!1592 = !DILocalVariable(name: "objId", arg: 1, scope: !1590, file: !2, line: 747, type: !22)
!1593 = !DILocalVariable(name: "chr", scope: !1590, file: !2, line: 748, type: !95)
!1594 = !DILocation(line: 0, scope: !1590)
!1595 = !DILocation(line: 748, column: 40, scope: !1590, atomGroup: 1, atomRank: 3)
!1596 = !DILocation(line: 748, column: 40, scope: !1590, atomGroup: 1, atomRank: 2)
!1597 = !DILocation(line: 750, column: 13, scope: !1598, atomGroup: 2, atomRank: 2)
!1598 = distinct !DILexicalBlock(scope: !1590, file: !2, line: 750, column: 9)
!1599 = !DILocation(line: 750, column: 13, scope: !1598, atomGroup: 2, atomRank: 1)
!1600 = !DILocation(line: 751, column: 21, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1598, file: !2, line: 750, column: 19)
!1602 = !DILocation(line: 751, column: 21, scope: !1601, atomGroup: 3, atomRank: 2)
!1603 = !DILocation(line: 751, column: 9, scope: !1601, atomGroup: 3, atomRank: 1)
!1604 = !DILocation(line: 754, column: 1, scope: !1590, atomGroup: 5, atomRank: 1)
!1605 = distinct !DISubprogram(name: "BtlCharApi_GetActiveMember", scope: !2, file: !2, line: 757, type: !284, scopeLine: 757, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1606, keyInstructions: true)
!1606 = !{!1607, !1608}
!1607 = !DILocalVariable(name: "objId", arg: 1, scope: !1605, file: !2, line: 757, type: !22)
!1608 = !DILocalVariable(name: "chr", scope: !1605, file: !2, line: 758, type: !95)
!1609 = !DILocation(line: 0, scope: !1605)
!1610 = !DILocation(line: 758, column: 40, scope: !1605, atomGroup: 1, atomRank: 3)
!1611 = !DILocation(line: 758, column: 40, scope: !1605, atomGroup: 1, atomRank: 2)
!1612 = !DILocation(line: 760, column: 13, scope: !1613, atomGroup: 2, atomRank: 2)
!1613 = distinct !DILexicalBlock(scope: !1605, file: !2, line: 760, column: 9)
!1614 = !DILocation(line: 760, column: 13, scope: !1613, atomGroup: 2, atomRank: 1)
!1615 = !DILocation(line: 761, column: 16, scope: !1616, atomGroup: 3, atomRank: 2)
!1616 = distinct !DILexicalBlock(scope: !1613, file: !2, line: 760, column: 19)
!1617 = !DILocation(line: 761, column: 9, scope: !1616, atomGroup: 3, atomRank: 1)
!1618 = !DILocation(line: 764, column: 1, scope: !1605, atomGroup: 5, atomRank: 1)
!1619 = !DISubprogram(name: "BtlMember_GetActiveIndex", scope: !2, file: !2, line: 41, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1620 = distinct !DISubprogram(name: "BtlCharApi_GetSwitchTarget", scope: !2, file: !2, line: 767, type: !284, scopeLine: 767, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1621, keyInstructions: true)
!1621 = !{!1622, !1623}
!1622 = !DILocalVariable(name: "objId", arg: 1, scope: !1620, file: !2, line: 767, type: !22)
!1623 = !DILocalVariable(name: "chr", scope: !1620, file: !2, line: 768, type: !95)
!1624 = !DILocation(line: 0, scope: !1620)
!1625 = !DILocation(line: 768, column: 40, scope: !1620, atomGroup: 1, atomRank: 3)
!1626 = !DILocation(line: 768, column: 40, scope: !1620, atomGroup: 1, atomRank: 2)
!1627 = !DILocation(line: 770, column: 13, scope: !1628, atomGroup: 2, atomRank: 2)
!1628 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 770, column: 9)
!1629 = !DILocation(line: 770, column: 13, scope: !1628, atomGroup: 2, atomRank: 1)
!1630 = !DILocation(line: 771, column: 16, scope: !1631, atomGroup: 3, atomRank: 2)
!1631 = distinct !DILexicalBlock(scope: !1628, file: !2, line: 770, column: 19)
!1632 = !DILocation(line: 771, column: 9, scope: !1631, atomGroup: 3, atomRank: 1)
!1633 = !DILocation(line: 774, column: 1, scope: !1620, atomGroup: 5, atomRank: 1)
!1634 = !DISubprogram(name: "BtlMember_GetSwitchTarget", scope: !2, file: !2, line: 42, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1635 = distinct !DISubprogram(name: "BtlCharApi_GetMemberHpPercent", scope: !2, file: !2, line: 777, type: !642, scopeLine: 777, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1636, keyInstructions: true)
!1636 = !{!1637, !1638, !1639, !1640, !1642}
!1637 = !DILocalVariable(name: "objId", arg: 1, scope: !1635, file: !2, line: 777, type: !22)
!1638 = !DILocalVariable(name: "member", arg: 2, scope: !1635, file: !2, line: 777, type: !22)
!1639 = !DILocalVariable(name: "chr", scope: !1635, file: !2, line: 778, type: !95)
!1640 = !DILocalVariable(name: "g", scope: !1635, file: !2, line: 779, type: !1641)
!1641 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1018, size: 32)
!1642 = !DILocalVariable(name: "pct", scope: !1635, file: !2, line: 780, type: !22)
!1643 = !DILocation(line: 0, scope: !1635)
!1644 = !DILocation(line: 778, column: 40, scope: !1635, atomGroup: 1, atomRank: 3)
!1645 = !DILocation(line: 778, column: 40, scope: !1635, atomGroup: 1, atomRank: 2)
!1646 = !DILocation(line: 782, column: 13, scope: !1647, atomGroup: 2, atomRank: 2)
!1647 = distinct !DILexicalBlock(scope: !1635, file: !2, line: 782, column: 9)
!1648 = !DILocation(line: 782, column: 13, scope: !1647, atomGroup: 2, atomRank: 1)
!1649 = !DILocation(line: 783, column: 13, scope: !1650, atomGroup: 3, atomRank: 3)
!1650 = distinct !DILexicalBlock(scope: !1647, file: !2, line: 782, column: 19)
!1651 = !DILocation(line: 783, column: 13, scope: !1650, atomGroup: 3, atomRank: 2)
!1652 = !DILocation(line: 784, column: 16, scope: !1653)
!1653 = distinct !DILexicalBlock(scope: !1650, file: !2, line: 784, column: 13)
!1654 = !DILocation(line: 784, column: 22, scope: !1653, atomGroup: 4, atomRank: 2)
!1655 = !DILocation(line: 784, column: 22, scope: !1653, atomGroup: 4, atomRank: 1)
!1656 = !DILocation(line: 785, column: 27, scope: !1657)
!1657 = distinct !DILexicalBlock(scope: !1653, file: !2, line: 784, column: 27)
!1658 = !DILocation(line: 785, column: 19, scope: !1657)
!1659 = !DILocation(line: 785, column: 32, scope: !1657)
!1660 = !DILocation(line: 785, column: 30, scope: !1657)
!1661 = !DILocation(line: 785, column: 46, scope: !1657, atomGroup: 5, atomRank: 3)
!1662 = !DILocation(line: 785, column: 19, scope: !1657, atomGroup: 5, atomRank: 2)
!1663 = !DILocation(line: 786, column: 26, scope: !1664, atomGroup: 6, atomRank: 1)
!1664 = distinct !DILexicalBlock(scope: !1657, file: !2, line: 786, column: 17)
!1665 = !DILocation(line: 789, column: 13, scope: !1657, atomGroup: 9, atomRank: 1)
!1666 = !DILocation(line: 794, column: 1, scope: !1635, atomGroup: 12, atomRank: 1)
!1667 = !DISubprogram(name: "BtlMember_GetGauge", scope: !2, file: !2, line: 38, type: !1668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1668 = !DISubroutineType(types: !1669)
!1669 = !{!1017, !225, !22}
!1670 = distinct !DISubprogram(name: "BtlCharApi_GetMemberKiPercent", scope: !2, file: !2, line: 797, type: !642, scopeLine: 797, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1671, keyInstructions: true)
!1671 = !{!1672, !1673, !1674, !1675, !1676}
!1672 = !DILocalVariable(name: "objId", arg: 1, scope: !1670, file: !2, line: 797, type: !22)
!1673 = !DILocalVariable(name: "member", arg: 2, scope: !1670, file: !2, line: 797, type: !22)
!1674 = !DILocalVariable(name: "chr", scope: !1670, file: !2, line: 798, type: !95)
!1675 = !DILocalVariable(name: "g", scope: !1670, file: !2, line: 799, type: !1641)
!1676 = !DILocalVariable(name: "pct", scope: !1670, file: !2, line: 800, type: !22)
!1677 = !DILocation(line: 0, scope: !1670)
!1678 = !DILocation(line: 798, column: 40, scope: !1670, atomGroup: 1, atomRank: 3)
!1679 = !DILocation(line: 798, column: 40, scope: !1670, atomGroup: 1, atomRank: 2)
!1680 = !DILocation(line: 802, column: 13, scope: !1681, atomGroup: 2, atomRank: 2)
!1681 = distinct !DILexicalBlock(scope: !1670, file: !2, line: 802, column: 9)
!1682 = !DILocation(line: 802, column: 13, scope: !1681, atomGroup: 2, atomRank: 1)
!1683 = !DILocation(line: 803, column: 13, scope: !1684, atomGroup: 3, atomRank: 3)
!1684 = distinct !DILexicalBlock(scope: !1681, file: !2, line: 802, column: 19)
!1685 = !DILocation(line: 803, column: 13, scope: !1684, atomGroup: 3, atomRank: 2)
!1686 = !DILocation(line: 804, column: 16, scope: !1687)
!1687 = distinct !DILexicalBlock(scope: !1684, file: !2, line: 804, column: 13)
!1688 = !DILocation(line: 804, column: 22, scope: !1687, atomGroup: 4, atomRank: 2)
!1689 = !DILocation(line: 804, column: 22, scope: !1687, atomGroup: 4, atomRank: 1)
!1690 = !DILocation(line: 805, column: 27, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1687, file: !2, line: 804, column: 27)
!1692 = !DILocation(line: 805, column: 19, scope: !1691)
!1693 = !DILocation(line: 805, column: 32, scope: !1691)
!1694 = !DILocation(line: 805, column: 30, scope: !1691)
!1695 = !DILocation(line: 805, column: 46, scope: !1691, atomGroup: 5, atomRank: 3)
!1696 = !DILocation(line: 805, column: 19, scope: !1691, atomGroup: 5, atomRank: 2)
!1697 = !DILocation(line: 806, column: 26, scope: !1698, atomGroup: 6, atomRank: 1)
!1698 = distinct !DILexicalBlock(scope: !1691, file: !2, line: 806, column: 17)
!1699 = !DILocation(line: 809, column: 13, scope: !1691, atomGroup: 9, atomRank: 1)
!1700 = !DILocation(line: 814, column: 1, scope: !1670, atomGroup: 12, atomRank: 1)
!1701 = distinct !DISubprogram(name: "BtlCharApi_GetOppSkillKind", scope: !2, file: !2, line: 817, type: !284, scopeLine: 817, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1702, keyInstructions: true)
!1702 = !{!1703, !1704, !1705, !1706, !1708}
!1703 = !DILocalVariable(name: "objId", arg: 1, scope: !1701, file: !2, line: 817, type: !22)
!1704 = !DILocalVariable(name: "chr", scope: !1701, file: !2, line: 818, type: !95)
!1705 = !DILocalVariable(name: "opp", scope: !1701, file: !2, line: 819, type: !95)
!1706 = !DILocalVariable(name: "__r2l1", scope: !1707, file: !2, line: 828, type: !22)
!1707 = distinct !DILexicalBlock(scope: !1701, file: !2, line: 828, column: 13)
!1708 = !DILocalVariable(name: "__r2l2", scope: !1707, file: !2, line: 828, type: !95)
!1709 = !DILocation(line: 0, scope: !1701)
!1710 = !DILocation(line: 818, column: 40, scope: !1701, atomGroup: 1, atomRank: 3)
!1711 = !DILocation(line: 818, column: 40, scope: !1701, atomGroup: 1, atomRank: 2)
!1712 = !DILocation(line: 821, column: 13, scope: !1713, atomGroup: 2, atomRank: 2)
!1713 = distinct !DILexicalBlock(scope: !1701, file: !2, line: 821, column: 9)
!1714 = !DILocation(line: 821, column: 13, scope: !1713, atomGroup: 2, atomRank: 1)
!1715 = !DILocation(line: 824, column: 23, scope: !1701)
!1716 = !DILocation(line: 824, column: 11, scope: !1701, atomGroup: 4, atomRank: 3)
!1717 = !DILocation(line: 825, column: 31, scope: !1718)
!1718 = distinct !DILexicalBlock(scope: !1701, file: !2, line: 825, column: 9)
!1719 = !DILocation(line: 825, column: 10, scope: !1718)
!1720 = !DILocation(line: 825, column: 10, scope: !1718, atomGroup: 5, atomRank: 2)
!1721 = !DILocation(line: 825, column: 9, scope: !1718, atomGroup: 5, atomRank: 1)
!1722 = !DILocation(line: 828, column: 37, scope: !1707, atomGroup: 8, atomRank: 2)
!1723 = !DILocation(line: 0, scope: !1707)
!1724 = !DILocation(line: 828, column: 95, scope: !1707, atomGroup: 7, atomRank: 2)
!1725 = !DILocation(line: 828, column: 5, scope: !1701, atomGroup: 7, atomRank: 1)
!1726 = !DILocation(line: 829, column: 1, scope: !1701, atomGroup: 10, atomRank: 1)
!1727 = !DISubprogram(name: "BtlChar_Get", scope: !2, file: !2, line: 15, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1728 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !2, file: !2, line: 28, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1729 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !2, file: !2, line: 31, type: !284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1730 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !2, file: !2, line: 32, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1731 = !DISubprogram(name: "BtlSuper_GetUnk165", scope: !2, file: !2, line: 95, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1732 = distinct !DISubprogram(name: "BtlCharApi_IsOppSkillFlag4", scope: !2, file: !2, line: 832, type: !284, scopeLine: 832, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1733, keyInstructions: true)
!1733 = !{!1734, !1735, !1736, !1737, !1743}
!1734 = !DILocalVariable(name: "objId", arg: 1, scope: !1732, file: !2, line: 832, type: !22)
!1735 = !DILocalVariable(name: "chr", scope: !1732, file: !2, line: 833, type: !95)
!1736 = !DILocalVariable(name: "opp", scope: !1732, file: !2, line: 834, type: !95)
!1737 = !DILocalVariable(name: "__r2l3", scope: !1738, file: !2, line: 839, type: !22)
!1738 = distinct !DILexicalBlock(scope: !1739, file: !2, line: 839, column: 22)
!1739 = distinct !DILexicalBlock(scope: !1740, file: !2, line: 838, column: 59)
!1740 = distinct !DILexicalBlock(scope: !1741, file: !2, line: 838, column: 13)
!1741 = distinct !DILexicalBlock(scope: !1742, file: !2, line: 836, column: 19)
!1742 = distinct !DILexicalBlock(scope: !1732, file: !2, line: 836, column: 9)
!1743 = !DILocalVariable(name: "__r2l4", scope: !1738, file: !2, line: 839, type: !95)
!1744 = !DILocation(line: 0, scope: !1732)
!1745 = !DILocation(line: 833, column: 40, scope: !1732, atomGroup: 1, atomRank: 3)
!1746 = !DILocation(line: 833, column: 40, scope: !1732, atomGroup: 1, atomRank: 2)
!1747 = !DILocation(line: 836, column: 13, scope: !1742, atomGroup: 2, atomRank: 2)
!1748 = !DILocation(line: 836, column: 13, scope: !1742, atomGroup: 2, atomRank: 1)
!1749 = !DILocation(line: 837, column: 27, scope: !1741)
!1750 = !DILocation(line: 837, column: 15, scope: !1741, atomGroup: 3, atomRank: 3)
!1751 = !DILocation(line: 838, column: 34, scope: !1740)
!1752 = !DILocation(line: 838, column: 13, scope: !1740)
!1753 = !DILocation(line: 838, column: 13, scope: !1740, atomGroup: 4, atomRank: 2)
!1754 = !DILocation(line: 838, column: 13, scope: !1740, atomGroup: 4, atomRank: 1)
!1755 = !DILocation(line: 839, column: 46, scope: !1738, atomGroup: 6, atomRank: 2)
!1756 = !DILocation(line: 0, scope: !1738)
!1757 = !DILocation(line: 839, column: 104, scope: !1738, atomGroup: 5, atomRank: 2)
!1758 = !DILocation(line: 839, column: 142, scope: !1739)
!1759 = !DILocation(line: 839, column: 148, scope: !1739, atomGroup: 5, atomRank: 2)
!1760 = !DILocation(line: 839, column: 13, scope: !1739, atomGroup: 5, atomRank: 1)
!1761 = !DILocation(line: 844, column: 1, scope: !1732, atomGroup: 10, atomRank: 1)
!1762 = !DISubprogram(name: "BtlSuper_GetFlags", scope: !2, file: !2, line: 91, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1763 = distinct !DISubprogram(name: "BtlCharApi_TestOppSkillFlags", scope: !2, file: !2, line: 848, type: !284, scopeLine: 848, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1764, keyInstructions: true)
!1764 = !{!1765, !1766, !1767, !1768, !1769, !1770}
!1765 = !DILocalVariable(name: "objId", arg: 1, scope: !1763, file: !2, line: 848, type: !22)
!1766 = !DILocalVariable(name: "chr", scope: !1763, file: !2, line: 849, type: !95)
!1767 = !DILocalVariable(name: "opp", scope: !1763, file: !2, line: 850, type: !95)
!1768 = !DILocalVariable(name: "cls", scope: !1763, file: !2, line: 851, type: !22)
!1769 = !DILocalVariable(name: "flags", scope: !1763, file: !2, line: 852, type: !22)
!1770 = !DILocalVariable(name: "unk", scope: !1763, file: !2, line: 853, type: !22)
!1771 = !DILocation(line: 0, scope: !1763)
!1772 = !DILocation(line: 849, column: 40, scope: !1763, atomGroup: 1, atomRank: 3)
!1773 = !DILocation(line: 849, column: 40, scope: !1763, atomGroup: 1, atomRank: 2)
!1774 = !DILocation(line: 855, column: 13, scope: !1775, atomGroup: 2, atomRank: 2)
!1775 = distinct !DILexicalBlock(scope: !1763, file: !2, line: 855, column: 9)
!1776 = !DILocation(line: 855, column: 13, scope: !1775, atomGroup: 2, atomRank: 1)
!1777 = !DILocation(line: 856, column: 27, scope: !1778)
!1778 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 855, column: 19)
!1779 = !DILocation(line: 856, column: 15, scope: !1778, atomGroup: 3, atomRank: 3)
!1780 = !DILocation(line: 857, column: 34, scope: !1781)
!1781 = distinct !DILexicalBlock(scope: !1778, file: !2, line: 857, column: 13)
!1782 = !DILocation(line: 857, column: 13, scope: !1781)
!1783 = !DILocation(line: 857, column: 13, scope: !1781, atomGroup: 4, atomRank: 2)
!1784 = !DILocation(line: 857, column: 13, scope: !1781, atomGroup: 4, atomRank: 1)
!1785 = !DILocation(line: 858, column: 19, scope: !1786, atomGroup: 5, atomRank: 2)
!1786 = distinct !DILexicalBlock(scope: !1781, file: !2, line: 857, column: 59)
!1787 = !DILocation(line: 859, column: 21, scope: !1786, atomGroup: 6, atomRank: 2)
!1788 = !DILocation(line: 860, column: 19, scope: !1786, atomGroup: 7, atomRank: 2)
!1789 = !DILocation(line: 861, column: 23, scope: !1790)
!1790 = distinct !DILexicalBlock(scope: !1786, file: !2, line: 861, column: 17)
!1791 = !DILocation(line: 861, column: 23, scope: !1790, atomGroup: 8, atomRank: 2)
!1792 = !DILocation(line: 861, column: 23, scope: !1790, atomGroup: 8, atomRank: 1)
!1793 = !DILocation(line: 864, column: 24, scope: !1794)
!1794 = distinct !DILexicalBlock(scope: !1786, file: !2, line: 864, column: 17)
!1795 = !DILocation(line: 864, column: 24, scope: !1794, atomGroup: 10, atomRank: 2)
!1796 = !DILocation(line: 864, column: 29, scope: !1794, atomGroup: 10, atomRank: 1)
!1797 = !DILocation(line: 864, column: 53, scope: !1794)
!1798 = !DILocation(line: 864, column: 46, scope: !1794, atomGroup: 11, atomRank: 2)
!1799 = !DILocation(line: 864, column: 29, scope: !1794, atomGroup: 11, atomRank: 1)
!1800 = !DILocation(line: 867, column: 24, scope: !1786, atomGroup: 13, atomRank: 3)
!1801 = !DILocation(line: 867, column: 24, scope: !1786, atomGroup: 13, atomRank: 2)
!1802 = !DILocation(line: 867, column: 13, scope: !1786, atomGroup: 13, atomRank: 1)
!1803 = !DILocation(line: 872, column: 1, scope: !1763, atomGroup: 16, atomRank: 1)
!1804 = !DISubprogram(name: "BtlSuper_GetType", scope: !2, file: !2, line: 92, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1805 = distinct !DISubprogram(name: "BtlCharApi_GetOppSkillClass", scope: !2, file: !2, line: 875, type: !284, scopeLine: 875, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1806, keyInstructions: true)
!1806 = !{!1807, !1808, !1809}
!1807 = !DILocalVariable(name: "objId", arg: 1, scope: !1805, file: !2, line: 875, type: !22)
!1808 = !DILocalVariable(name: "chr", scope: !1805, file: !2, line: 876, type: !95)
!1809 = !DILocalVariable(name: "opp", scope: !1805, file: !2, line: 877, type: !95)
!1810 = !DILocation(line: 0, scope: !1805)
!1811 = !DILocation(line: 876, column: 40, scope: !1805, atomGroup: 1, atomRank: 3)
!1812 = !DILocation(line: 876, column: 40, scope: !1805, atomGroup: 1, atomRank: 2)
!1813 = !DILocation(line: 879, column: 13, scope: !1814, atomGroup: 2, atomRank: 2)
!1814 = distinct !DILexicalBlock(scope: !1805, file: !2, line: 879, column: 9)
!1815 = !DILocation(line: 879, column: 13, scope: !1814, atomGroup: 2, atomRank: 1)
!1816 = !DILocation(line: 882, column: 23, scope: !1805)
!1817 = !DILocation(line: 882, column: 11, scope: !1805, atomGroup: 4, atomRank: 3)
!1818 = !DILocation(line: 883, column: 31, scope: !1819)
!1819 = distinct !DILexicalBlock(scope: !1805, file: !2, line: 883, column: 9)
!1820 = !DILocation(line: 883, column: 10, scope: !1819)
!1821 = !DILocation(line: 883, column: 10, scope: !1819, atomGroup: 5, atomRank: 2)
!1822 = !DILocation(line: 883, column: 9, scope: !1819, atomGroup: 5, atomRank: 1)
!1823 = !DILocation(line: 886, column: 12, scope: !1805, atomGroup: 7, atomRank: 2)
!1824 = !DILocation(line: 886, column: 5, scope: !1805, atomGroup: 7, atomRank: 1)
!1825 = !DILocation(line: 887, column: 1, scope: !1805, atomGroup: 8, atomRank: 1)
!1826 = distinct !DISubprogram(name: "BtlCharApi_GetOppMoveKind", scope: !2, file: !2, line: 890, type: !284, scopeLine: 890, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1827, keyInstructions: true)
!1827 = !{!1828, !1829, !1830, !1831, !1833}
!1828 = !DILocalVariable(name: "objId", arg: 1, scope: !1826, file: !2, line: 890, type: !22)
!1829 = !DILocalVariable(name: "chr", scope: !1826, file: !2, line: 891, type: !95)
!1830 = !DILocalVariable(name: "opp", scope: !1826, file: !2, line: 892, type: !95)
!1831 = !DILocalVariable(name: "__r2l5", scope: !1832, file: !2, line: 901, type: !22)
!1832 = distinct !DILexicalBlock(scope: !1826, file: !2, line: 901, column: 13)
!1833 = !DILocalVariable(name: "__r2l6", scope: !1832, file: !2, line: 901, type: !95)
!1834 = !DILocation(line: 0, scope: !1826)
!1835 = !DILocation(line: 891, column: 40, scope: !1826, atomGroup: 1, atomRank: 3)
!1836 = !DILocation(line: 891, column: 40, scope: !1826, atomGroup: 1, atomRank: 2)
!1837 = !DILocation(line: 894, column: 13, scope: !1838, atomGroup: 2, atomRank: 2)
!1838 = distinct !DILexicalBlock(scope: !1826, file: !2, line: 894, column: 9)
!1839 = !DILocation(line: 894, column: 13, scope: !1838, atomGroup: 2, atomRank: 1)
!1840 = !DILocation(line: 897, column: 23, scope: !1826)
!1841 = !DILocation(line: 897, column: 11, scope: !1826, atomGroup: 4, atomRank: 3)
!1842 = !DILocation(line: 898, column: 15, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1826, file: !2, line: 898, column: 9)
!1844 = !DILocation(line: 898, column: 46, scope: !1843, atomGroup: 5, atomRank: 2)
!1845 = !DILocation(line: 898, column: 46, scope: !1843, atomGroup: 5, atomRank: 1)
!1846 = !DILocation(line: 901, column: 37, scope: !1832, atomGroup: 8, atomRank: 2)
!1847 = !DILocation(line: 0, scope: !1832)
!1848 = !DILocation(line: 901, column: 95, scope: !1832, atomGroup: 7, atomRank: 2)
!1849 = !DILocation(line: 901, column: 5, scope: !1826, atomGroup: 7, atomRank: 1)
!1850 = !DILocation(line: 902, column: 1, scope: !1826, atomGroup: 10, atomRank: 1)
!1851 = !DISubprogram(name: "BtlSkill_GetUnk9E", scope: !2, file: !2, line: 97, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1852 = distinct !DISubprogram(name: "BtlCharApi_GetClashCountB", scope: !2, file: !2, line: 905, type: !284, scopeLine: 905, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1853, keyInstructions: true)
!1853 = !{!1854, !1855}
!1854 = !DILocalVariable(name: "objId", arg: 1, scope: !1852, file: !2, line: 905, type: !22)
!1855 = !DILocalVariable(name: "chr", scope: !1852, file: !2, line: 906, type: !95)
!1856 = !DILocation(line: 0, scope: !1852)
!1857 = !DILocation(line: 906, column: 40, scope: !1852, atomGroup: 1, atomRank: 3)
!1858 = !DILocation(line: 906, column: 40, scope: !1852, atomGroup: 1, atomRank: 2)
!1859 = !DILocation(line: 908, column: 13, scope: !1860, atomGroup: 2, atomRank: 2)
!1860 = distinct !DILexicalBlock(scope: !1852, file: !2, line: 908, column: 9)
!1861 = !DILocation(line: 908, column: 13, scope: !1860, atomGroup: 2, atomRank: 1)
!1862 = !DILocation(line: 909, column: 21, scope: !1863)
!1863 = distinct !DILexicalBlock(scope: !1860, file: !2, line: 908, column: 19)
!1864 = !DILocation(line: 909, column: 21, scope: !1863, atomGroup: 3, atomRank: 2)
!1865 = !DILocation(line: 909, column: 9, scope: !1863, atomGroup: 3, atomRank: 1)
!1866 = !DILocation(line: 912, column: 1, scope: !1852, atomGroup: 5, atomRank: 1)
!1867 = distinct !DISubprogram(name: "BtlCharApi_GetClashCountA", scope: !2, file: !2, line: 915, type: !284, scopeLine: 915, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1868, keyInstructions: true)
!1868 = !{!1869, !1870}
!1869 = !DILocalVariable(name: "objId", arg: 1, scope: !1867, file: !2, line: 915, type: !22)
!1870 = !DILocalVariable(name: "chr", scope: !1867, file: !2, line: 916, type: !95)
!1871 = !DILocation(line: 0, scope: !1867)
!1872 = !DILocation(line: 916, column: 40, scope: !1867, atomGroup: 1, atomRank: 3)
!1873 = !DILocation(line: 916, column: 40, scope: !1867, atomGroup: 1, atomRank: 2)
!1874 = !DILocation(line: 918, column: 13, scope: !1875, atomGroup: 2, atomRank: 2)
!1875 = distinct !DILexicalBlock(scope: !1867, file: !2, line: 918, column: 9)
!1876 = !DILocation(line: 918, column: 13, scope: !1875, atomGroup: 2, atomRank: 1)
!1877 = !DILocation(line: 919, column: 21, scope: !1878)
!1878 = distinct !DILexicalBlock(scope: !1875, file: !2, line: 918, column: 19)
!1879 = !DILocation(line: 919, column: 21, scope: !1878, atomGroup: 3, atomRank: 2)
!1880 = !DILocation(line: 919, column: 9, scope: !1878, atomGroup: 3, atomRank: 1)
!1881 = !DILocation(line: 922, column: 1, scope: !1867, atomGroup: 5, atomRank: 1)
!1882 = distinct !DISubprogram(name: "BtlCharApi_IsMoveSlotActive", scope: !2, file: !2, line: 925, type: !1883, scopeLine: 925, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1885, keyInstructions: true)
!1883 = !DISubroutineType(types: !1884)
!1884 = !{!22, !22, !39}
!1885 = !{!1886, !1887, !1888, !1889}
!1886 = !DILocalVariable(name: "objId", arg: 1, scope: !1882, file: !2, line: 925, type: !22)
!1887 = !DILocalVariable(name: "slot", arg: 2, scope: !1882, file: !2, line: 925, type: !39)
!1888 = !DILocalVariable(name: "chr", scope: !1882, file: !2, line: 926, type: !95)
!1889 = !DILocalVariable(name: "n", scope: !1882, file: !2, line: 927, type: !22)
!1890 = !DILocation(line: 0, scope: !1882)
!1891 = !DILocation(line: 926, column: 40, scope: !1882, atomGroup: 1, atomRank: 3)
!1892 = !DILocation(line: 926, column: 40, scope: !1882, atomGroup: 1, atomRank: 2)
!1893 = !DILocation(line: 929, column: 13, scope: !1894, atomGroup: 2, atomRank: 2)
!1894 = distinct !DILexicalBlock(scope: !1882, file: !2, line: 929, column: 9)
!1895 = !DILocation(line: 929, column: 13, scope: !1894, atomGroup: 2, atomRank: 1)
!1896 = !DILocation(line: 936, column: 14, scope: !1897)
!1897 = distinct !DILexicalBlock(scope: !1882, file: !2, line: 936, column: 9)
!1898 = !DILocation(line: 936, column: 24, scope: !1897, atomGroup: 7, atomRank: 2)
!1899 = !DILocation(line: 936, column: 24, scope: !1897, atomGroup: 7, atomRank: 1)
!1900 = !DILocation(line: 937, column: 18, scope: !1901)
!1901 = distinct !DILexicalBlock(scope: !1902, file: !2, line: 937, column: 13)
!1902 = distinct !DILexicalBlock(scope: !1897, file: !2, line: 936, column: 33)
!1903 = !DILocation(line: 937, column: 25, scope: !1901, atomGroup: 8, atomRank: 2)
!1904 = !DILocation(line: 937, column: 25, scope: !1901, atomGroup: 8, atomRank: 1)
!1905 = !DILocation(line: 940, column: 18, scope: !1906)
!1906 = distinct !DILexicalBlock(scope: !1902, file: !2, line: 940, column: 13)
!1907 = !DILocation(line: 940, column: 26, scope: !1906, atomGroup: 10, atomRank: 2)
!1908 = !DILocation(line: 940, column: 26, scope: !1906, atomGroup: 10, atomRank: 1)
!1909 = !DILocation(line: 944, column: 17, scope: !1882)
!1910 = !DILocation(line: 944, column: 12, scope: !1882)
!1911 = !DILocation(line: 944, column: 12, scope: !1882, atomGroup: 12, atomRank: 2)
!1912 = !DILocation(line: 944, column: 5, scope: !1882, atomGroup: 12, atomRank: 1)
!1913 = !DILocation(line: 945, column: 1, scope: !1882, atomGroup: 13, atomRank: 1)
!1914 = distinct !DISubprogram(name: "BtlCharApi_IsMoveFlag100", scope: !2, file: !2, line: 948, type: !1883, scopeLine: 948, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1915, keyInstructions: true)
!1915 = !{!1916, !1917, !1918}
!1916 = !DILocalVariable(name: "objId", arg: 1, scope: !1914, file: !2, line: 948, type: !22)
!1917 = !DILocalVariable(name: "slot", arg: 2, scope: !1914, file: !2, line: 948, type: !39)
!1918 = !DILocalVariable(name: "chr", scope: !1914, file: !2, line: 949, type: !95)
!1919 = !DILocation(line: 0, scope: !1914)
!1920 = !DILocation(line: 949, column: 40, scope: !1914, atomGroup: 1, atomRank: 3)
!1921 = !DILocation(line: 949, column: 40, scope: !1914, atomGroup: 1, atomRank: 2)
!1922 = !DILocation(line: 951, column: 13, scope: !1923, atomGroup: 2, atomRank: 2)
!1923 = distinct !DILexicalBlock(scope: !1914, file: !2, line: 951, column: 9)
!1924 = !DILocation(line: 951, column: 13, scope: !1923, atomGroup: 2, atomRank: 1)
!1925 = !DILocation(line: 957, column: 13, scope: !1914)
!1926 = !DILocation(line: 957, column: 42, scope: !1914)
!1927 = !DILocation(line: 957, column: 48, scope: !1914, atomGroup: 6, atomRank: 2)
!1928 = !DILocation(line: 957, column: 5, scope: !1914, atomGroup: 6, atomRank: 1)
!1929 = !DILocation(line: 958, column: 1, scope: !1914, atomGroup: 7, atomRank: 1)
!1930 = !DISubprogram(name: "BtlSkill_GetFlags", scope: !2, file: !2, line: 96, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1931 = distinct !DISubprogram(name: "BtlCharApi_GetStunTimer", scope: !2, file: !2, line: 961, type: !284, scopeLine: 961, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1932, keyInstructions: true)
!1932 = !{!1933, !1934}
!1933 = !DILocalVariable(name: "objId", arg: 1, scope: !1931, file: !2, line: 961, type: !22)
!1934 = !DILocalVariable(name: "chr", scope: !1931, file: !2, line: 962, type: !95)
!1935 = !DILocation(line: 0, scope: !1931)
!1936 = !DILocation(line: 962, column: 40, scope: !1931, atomGroup: 1, atomRank: 3)
!1937 = !DILocation(line: 962, column: 40, scope: !1931, atomGroup: 1, atomRank: 2)
!1938 = !DILocation(line: 964, column: 13, scope: !1939, atomGroup: 2, atomRank: 2)
!1939 = distinct !DILexicalBlock(scope: !1931, file: !2, line: 964, column: 9)
!1940 = !DILocation(line: 964, column: 13, scope: !1939, atomGroup: 2, atomRank: 1)
!1941 = !DILocation(line: 965, column: 21, scope: !1942)
!1942 = distinct !DILexicalBlock(scope: !1939, file: !2, line: 964, column: 19)
!1943 = !DILocation(line: 965, column: 21, scope: !1942, atomGroup: 3, atomRank: 2)
!1944 = !DILocation(line: 965, column: 9, scope: !1942, atomGroup: 3, atomRank: 1)
!1945 = !DILocation(line: 968, column: 1, scope: !1931, atomGroup: 5, atomRank: 1)
!1946 = distinct !DISubprogram(name: "BtlCharApi_GetPromptButtons", scope: !2, file: !2, line: 972, type: !284, scopeLine: 972, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1947, keyInstructions: true)
!1947 = !{!1948, !1949, !1950}
!1948 = !DILocalVariable(name: "objId", arg: 1, scope: !1946, file: !2, line: 972, type: !22)
!1949 = !DILocalVariable(name: "chr", scope: !1946, file: !2, line: 973, type: !95)
!1950 = !DILocalVariable(name: "p", scope: !1946, file: !2, line: 974, type: !1951)
!1951 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1952, size: 32)
!1952 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBPrompt", file: !97, line: 225, baseType: !1953)
!1953 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBPrompt", file: !97, line: 221, size: 160, elements: !1954)
!1954 = !{!1955, !1957, !1958}
!1955 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1953, file: !97, line: 222, baseType: !1956, size: 16)
!1956 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 16, elements: !162)
!1957 = !DIDerivedType(tag: DW_TAG_member, name: "button", scope: !1953, file: !97, line: 223, baseType: !307, size: 8, offset: 16)
!1958 = !DIDerivedType(tag: DW_TAG_member, name: "unk3", scope: !1953, file: !97, line: 224, baseType: !1959, size: 136, offset: 24)
!1959 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 136, elements: !1960)
!1960 = !{!1961}
!1961 = !DISubrange(count: 17)
!1962 = !DILocation(line: 0, scope: !1946)
!1963 = !DILocation(line: 973, column: 40, scope: !1946, atomGroup: 1, atomRank: 3)
!1964 = !DILocation(line: 973, column: 40, scope: !1946, atomGroup: 1, atomRank: 2)
!1965 = !DILocation(line: 976, column: 13, scope: !1966, atomGroup: 2, atomRank: 2)
!1966 = distinct !DILexicalBlock(scope: !1946, file: !2, line: 976, column: 9)
!1967 = !DILocation(line: 976, column: 13, scope: !1966, atomGroup: 2, atomRank: 1)
!1968 = !DILocation(line: 979, column: 14, scope: !1969)
!1969 = distinct !DILexicalBlock(scope: !1946, file: !2, line: 979, column: 9)
!1970 = !DILocation(line: 979, column: 27, scope: !1969, atomGroup: 4, atomRank: 2)
!1971 = !DILocation(line: 979, column: 27, scope: !1969, atomGroup: 4, atomRank: 1)
!1972 = !DILocation(line: 982, column: 10, scope: !1946)
!1973 = !DILocation(line: 982, column: 21, scope: !1946)
!1974 = !DILocation(line: 982, column: 29, scope: !1946)
!1975 = !DILocation(line: 982, column: 10, scope: !1946, atomGroup: 6, atomRank: 2)
!1976 = !DILocation(line: 983, column: 9, scope: !1977)
!1977 = distinct !DILexicalBlock(scope: !1946, file: !2, line: 983, column: 9)
!1978 = !DILocation(line: 983, column: 9, scope: !1977, atomGroup: 7, atomRank: 2)
!1979 = !DILocation(line: 983, column: 9, scope: !1977, atomGroup: 7, atomRank: 1)
!1980 = !DILocation(line: 986, column: 9, scope: !1981)
!1981 = distinct !DILexicalBlock(scope: !1946, file: !2, line: 986, column: 9)
!1982 = !DILocation(line: 986, column: 9, scope: !1981, atomGroup: 9, atomRank: 2)
!1983 = !DILocation(line: 986, column: 9, scope: !1981, atomGroup: 9, atomRank: 1)
!1984 = !DILocation(line: 989, column: 16, scope: !1946)
!1985 = !DILocation(line: 989, column: 16, scope: !1946, atomGroup: 11, atomRank: 3)
!1986 = !DILocation(line: 989, column: 5, scope: !1946, atomGroup: 11, atomRank: 1)
!1987 = !DILocation(line: 1000, column: 1, scope: !1946, atomGroup: 17, atomRank: 1)
!1988 = !DISubprogram(name: "BtlSuper_GetPromptRowIndex", scope: !2, file: !2, line: 94, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1989 = distinct !DISubprogram(name: "BtlCharApi_GetUnk1290", scope: !2, file: !2, line: 1003, type: !284, scopeLine: 1003, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !1990, keyInstructions: true)
!1990 = !{!1991, !1992}
!1991 = !DILocalVariable(name: "objId", arg: 1, scope: !1989, file: !2, line: 1003, type: !22)
!1992 = !DILocalVariable(name: "chr", scope: !1989, file: !2, line: 1004, type: !95)
!1993 = !DILocation(line: 0, scope: !1989)
!1994 = !DILocation(line: 1004, column: 40, scope: !1989, atomGroup: 1, atomRank: 3)
!1995 = !DILocation(line: 1004, column: 40, scope: !1989, atomGroup: 1, atomRank: 2)
!1996 = !DILocation(line: 1006, column: 13, scope: !1997, atomGroup: 2, atomRank: 2)
!1997 = distinct !DILexicalBlock(scope: !1989, file: !2, line: 1006, column: 9)
!1998 = !DILocation(line: 1006, column: 13, scope: !1997, atomGroup: 2, atomRank: 1)
!1999 = !DILocation(line: 1007, column: 13, scope: !2000)
!2000 = distinct !DILexicalBlock(scope: !2001, file: !2, line: 1007, column: 13)
!2001 = distinct !DILexicalBlock(scope: !1997, file: !2, line: 1006, column: 19)
!2002 = !DILocation(line: 1007, column: 30, scope: !2000, atomGroup: 3, atomRank: 2)
!2003 = !DILocation(line: 1007, column: 30, scope: !2000, atomGroup: 3, atomRank: 1)
!2004 = !DILocation(line: 1010, column: 21, scope: !2001)
!2005 = !DILocation(line: 1010, column: 21, scope: !2001, atomGroup: 5, atomRank: 2)
!2006 = !DILocation(line: 1010, column: 9, scope: !2001, atomGroup: 5, atomRank: 1)
!2007 = !DILocation(line: 1013, column: 1, scope: !1989, atomGroup: 7, atomRank: 1)
!2008 = !DISubprogram(name: "Battle_GetMode", scope: !2, file: !2, line: 60, type: !2009, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2009 = !DISubroutineType(types: !2010)
!2010 = !{!22}
!2011 = distinct !DISubprogram(name: "BtlCharApi_IsUnk106CLow", scope: !2, file: !2, line: 1016, type: !284, scopeLine: 1016, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2012, keyInstructions: true)
!2012 = !{!2013, !2014}
!2013 = !DILocalVariable(name: "objId", arg: 1, scope: !2011, file: !2, line: 1016, type: !22)
!2014 = !DILocalVariable(name: "chr", scope: !2011, file: !2, line: 1017, type: !95)
!2015 = !DILocation(line: 0, scope: !2011)
!2016 = !DILocation(line: 1017, column: 40, scope: !2011, atomGroup: 1, atomRank: 3)
!2017 = !DILocation(line: 1017, column: 40, scope: !2011, atomGroup: 1, atomRank: 2)
!2018 = !DILocation(line: 1019, column: 13, scope: !2019, atomGroup: 2, atomRank: 2)
!2019 = distinct !DILexicalBlock(scope: !2011, file: !2, line: 1019, column: 9)
!2020 = !DILocation(line: 1019, column: 13, scope: !2019, atomGroup: 2, atomRank: 1)
!2021 = !DILocation(line: 1020, column: 21, scope: !2022)
!2022 = distinct !DILexicalBlock(scope: !2019, file: !2, line: 1019, column: 19)
!2023 = !DILocation(line: 1020, column: 29, scope: !2022, atomGroup: 3, atomRank: 3)
!2024 = !DILocation(line: 1020, column: 29, scope: !2022, atomGroup: 3, atomRank: 2)
!2025 = !DILocation(line: 1020, column: 9, scope: !2022, atomGroup: 3, atomRank: 1)
!2026 = !DILocation(line: 1023, column: 1, scope: !2011, atomGroup: 5, atomRank: 1)
!2027 = distinct !DISubprogram(name: "BtlCharApi_GetArmorBreakLevel", scope: !2, file: !2, line: 1029, type: !284, scopeLine: 1029, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2028, keyInstructions: true)
!2028 = !{!2029, !2030, !2031, !2032, !2033}
!2029 = !DILocalVariable(name: "objId", arg: 1, scope: !2027, file: !2, line: 1029, type: !22)
!2030 = !DILocalVariable(name: "chr", scope: !2027, file: !2, line: 1030, type: !95)
!2031 = !DILocalVariable(name: "opp", scope: !2027, file: !2, line: 1031, type: !95)
!2032 = !DILocalVariable(name: "level", scope: !2027, file: !2, line: 1032, type: !22)
!2033 = !DILocalVariable(name: "i", scope: !2027, file: !2, line: 1033, type: !22)
!2034 = !DILocation(line: 0, scope: !2027)
!2035 = !DILocation(line: 1030, column: 40, scope: !2027, atomGroup: 1, atomRank: 3)
!2036 = !DILocation(line: 1030, column: 40, scope: !2027, atomGroup: 1, atomRank: 2)
!2037 = !DILocation(line: 1035, column: 13, scope: !2038, atomGroup: 2, atomRank: 2)
!2038 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1035, column: 9)
!2039 = !DILocation(line: 1035, column: 13, scope: !2038, atomGroup: 2, atomRank: 1)
!2040 = !DILocation(line: 1038, column: 23, scope: !2027)
!2041 = !DILocation(line: 1038, column: 11, scope: !2027, atomGroup: 4, atomRank: 3)
!2042 = !DILocation(line: 1038, column: 11, scope: !2027, atomGroup: 4, atomRank: 2)
!2043 = !DILocation(line: 1040, column: 9, scope: !2044)
!2044 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1040, column: 9)
!2045 = !DILocation(line: 1040, column: 32, scope: !2044, atomGroup: 6, atomRank: 1)
!2046 = !DILocation(line: 1043, column: 9, scope: !2047)
!2047 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1043, column: 9)
!2048 = !DILocation(line: 1043, column: 32, scope: !2047, atomGroup: 8, atomRank: 1)
!2049 = !DILocation(line: 1046, column: 9, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1046, column: 9)
!2051 = !DILocation(line: 1046, column: 32, scope: !2050, atomGroup: 10, atomRank: 1)
!2052 = !DILocation(line: 1049, column: 9, scope: !2053)
!2053 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1049, column: 9)
!2054 = !DILocation(line: 1049, column: 32, scope: !2053, atomGroup: 12, atomRank: 1)
!2055 = !DILocation(line: 1052, column: 9, scope: !2056)
!2056 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1052, column: 9)
!2057 = !DILocation(line: 1052, column: 9, scope: !2056, atomGroup: 14, atomRank: 2)
!2058 = !DILocation(line: 1052, column: 9, scope: !2056, atomGroup: 14, atomRank: 1)
!2059 = !DILocation(line: 1055, column: 19, scope: !2027)
!2060 = !DILocation(line: 1055, column: 26, scope: !2027)
!2061 = !DILocation(line: 1055, column: 11, scope: !2027, atomGroup: 16, atomRank: 2)
!2062 = !DILocation(line: 1056, column: 9, scope: !2063)
!2063 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1056, column: 9)
!2064 = !DILocation(line: 1056, column: 9, scope: !2063, atomGroup: 17, atomRank: 2)
!2065 = !DILocation(line: 1056, column: 9, scope: !2063, atomGroup: 17, atomRank: 1)
!2066 = !DILocation(line: 1059, column: 9, scope: !2067)
!2067 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1059, column: 9)
!2068 = !DILocation(line: 1059, column: 9, scope: !2067, atomGroup: 19, atomRank: 2)
!2069 = !DILocation(line: 1059, column: 9, scope: !2067, atomGroup: 19, atomRank: 1)
!2070 = !DILocation(line: 1062, column: 9, scope: !2071)
!2071 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1062, column: 9)
!2072 = !DILocation(line: 1062, column: 9, scope: !2071, atomGroup: 21, atomRank: 2)
!2073 = !DILocation(line: 1062, column: 9, scope: !2071, atomGroup: 21, atomRank: 1)
!2074 = !DILocation(line: 1063, column: 14, scope: !2075, atomGroup: 22, atomRank: 2)
!2075 = distinct !DILexicalBlock(scope: !2071, file: !2, line: 1062, column: 42)
!2076 = !DILocation(line: 1064, column: 5, scope: !2075)
!2077 = !DILocation(line: 1064, column: 16, scope: !2078)
!2078 = distinct !DILexicalBlock(scope: !2071, file: !2, line: 1064, column: 16)
!2079 = !DILocation(line: 1064, column: 16, scope: !2078, atomGroup: 23, atomRank: 2)
!2080 = !DILocation(line: 1064, column: 16, scope: !2078, atomGroup: 23, atomRank: 1)
!2081 = !DILocation(line: 1065, column: 13, scope: !2082)
!2082 = distinct !DILexicalBlock(scope: !2083, file: !2, line: 1065, column: 13)
!2083 = distinct !DILexicalBlock(scope: !2078, file: !2, line: 1064, column: 49)
!2084 = !DILocation(line: 1065, column: 13, scope: !2082, atomGroup: 24, atomRank: 2)
!2085 = !DILocation(line: 1065, column: 13, scope: !2082, atomGroup: 24, atomRank: 1)
!2086 = !DILocation(line: 1070, column: 21, scope: !2087)
!2087 = distinct !DILexicalBlock(scope: !2088, file: !2, line: 1070, column: 13)
!2088 = distinct !DILexicalBlock(scope: !2089, file: !2, line: 1069, column: 29)
!2089 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1069, column: 5)
!2090 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 29, atomRank: 2)
!2091 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 29, atomRank: 1)
!2092 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 114, atomRank: 2)
!2093 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 114, atomRank: 1)
!2094 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 118, atomRank: 2)
!2095 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 118, atomRank: 1)
!2096 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 122, atomRank: 2)
!2097 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 122, atomRank: 1)
!2098 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 126, atomRank: 2)
!2099 = !DILocation(line: 1070, column: 47, scope: !2087, atomGroup: 126, atomRank: 1)
!2100 = !DILocation(line: 1078, column: 1, scope: !2027, atomGroup: 36, atomRank: 1)
!2101 = !DISubprogram(name: "BtlParam_GetFlags", scope: !2, file: !2, line: 78, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2102 = !DISubprogram(name: "BtlAct_TestPoweredSkill", scope: !2, file: !2, line: 33, type: !2103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2103 = !DISubroutineType(types: !2104)
!2104 = !{!22, !225, !39}
!2105 = !DISubprogram(name: "BtlMember_HasAbility", scope: !2, file: !2, line: 51, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2106 = !DISubprogram(name: "BtlAtk_GetUnk2COf", scope: !2, file: !2, line: 77, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2107 = distinct !DISubprogram(name: "BtlCharApi_GetParamByte2", scope: !2, file: !2, line: 1081, type: !284, scopeLine: 1081, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2108, keyInstructions: true)
!2108 = !{!2109, !2110}
!2109 = !DILocalVariable(name: "objId", arg: 1, scope: !2107, file: !2, line: 1081, type: !22)
!2110 = !DILocalVariable(name: "chr", scope: !2107, file: !2, line: 1082, type: !95)
!2111 = !DILocation(line: 0, scope: !2107)
!2112 = !DILocation(line: 1082, column: 40, scope: !2107, atomGroup: 1, atomRank: 3)
!2113 = !DILocation(line: 1082, column: 40, scope: !2107, atomGroup: 1, atomRank: 2)
!2114 = !DILocation(line: 1084, column: 13, scope: !2115, atomGroup: 2, atomRank: 2)
!2115 = distinct !DILexicalBlock(scope: !2107, file: !2, line: 1084, column: 9)
!2116 = !DILocation(line: 1084, column: 13, scope: !2115, atomGroup: 2, atomRank: 1)
!2117 = !DILocation(line: 1085, column: 16, scope: !2118)
!2118 = distinct !DILexicalBlock(scope: !2115, file: !2, line: 1084, column: 19)
!2119 = !DILocation(line: 1085, column: 37, scope: !2118)
!2120 = !DILocation(line: 1085, column: 44, scope: !2118)
!2121 = !DILocation(line: 1085, column: 44, scope: !2118, atomGroup: 3, atomRank: 3)
!2122 = !DILocation(line: 1085, column: 16, scope: !2118, atomGroup: 3, atomRank: 2)
!2123 = !DILocation(line: 1085, column: 9, scope: !2118, atomGroup: 3, atomRank: 1)
!2124 = !DILocation(line: 1088, column: 1, scope: !2107, atomGroup: 5, atomRank: 1)
!2125 = distinct !DISubprogram(name: "BtlCharApi_GetUnkE44B", scope: !2, file: !2, line: 1091, type: !789, scopeLine: 1091, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2126, keyInstructions: true)
!2126 = !{!2127, !2128}
!2127 = !DILocalVariable(name: "objId", arg: 1, scope: !2125, file: !2, line: 1091, type: !22)
!2128 = !DILocalVariable(name: "chr", scope: !2125, file: !2, line: 1092, type: !95)
!2129 = !DILocation(line: 0, scope: !2125)
!2130 = !DILocation(line: 1092, column: 40, scope: !2125, atomGroup: 1, atomRank: 3)
!2131 = !DILocation(line: 1092, column: 40, scope: !2125, atomGroup: 1, atomRank: 2)
!2132 = !DILocation(line: 1094, column: 13, scope: !2133, atomGroup: 2, atomRank: 2)
!2133 = distinct !DILexicalBlock(scope: !2125, file: !2, line: 1094, column: 9)
!2134 = !DILocation(line: 1094, column: 13, scope: !2133, atomGroup: 2, atomRank: 1)
!2135 = !DILocation(line: 1095, column: 21, scope: !2136)
!2136 = distinct !DILexicalBlock(scope: !2133, file: !2, line: 1094, column: 19)
!2137 = !DILocation(line: 1095, column: 21, scope: !2136, atomGroup: 3, atomRank: 2)
!2138 = !DILocation(line: 1095, column: 9, scope: !2136, atomGroup: 3, atomRank: 1)
!2139 = !DILocation(line: 1098, column: 1, scope: !2125, atomGroup: 5, atomRank: 1)
!2140 = distinct !DISubprogram(name: "BtlCharApi_GetUnkD74Diff", scope: !2, file: !2, line: 1101, type: !284, scopeLine: 1101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2141, keyInstructions: true)
!2141 = !{!2142, !2143}
!2142 = !DILocalVariable(name: "objId", arg: 1, scope: !2140, file: !2, line: 1101, type: !22)
!2143 = !DILocalVariable(name: "chr", scope: !2140, file: !2, line: 1102, type: !95)
!2144 = !DILocation(line: 0, scope: !2140)
!2145 = !DILocation(line: 1102, column: 40, scope: !2140, atomGroup: 1, atomRank: 3)
!2146 = !DILocation(line: 1102, column: 40, scope: !2140, atomGroup: 1, atomRank: 2)
!2147 = !DILocation(line: 1104, column: 13, scope: !2148, atomGroup: 2, atomRank: 2)
!2148 = distinct !DILexicalBlock(scope: !2140, file: !2, line: 1104, column: 9)
!2149 = !DILocation(line: 1104, column: 13, scope: !2148, atomGroup: 2, atomRank: 1)
!2150 = !DILocation(line: 1105, column: 18, scope: !2151)
!2151 = distinct !DILexicalBlock(scope: !2152, file: !2, line: 1105, column: 13)
!2152 = distinct !DILexicalBlock(scope: !2148, file: !2, line: 1104, column: 19)
!2153 = !DILocation(line: 1105, column: 25, scope: !2151, atomGroup: 3, atomRank: 2)
!2154 = !DILocation(line: 1105, column: 25, scope: !2151, atomGroup: 3, atomRank: 1)
!2155 = !DILocation(line: 1108, column: 35, scope: !2152)
!2156 = !DILocation(line: 1108, column: 28, scope: !2152, atomGroup: 5, atomRank: 2)
!2157 = !DILocation(line: 1108, column: 9, scope: !2152, atomGroup: 5, atomRank: 1)
!2158 = !DILocation(line: 1111, column: 1, scope: !2140, atomGroup: 7, atomRank: 1)
!2159 = distinct !DISubprogram(name: "BtlCharApi_IsAnimFlag2800", scope: !2, file: !2, line: 1114, type: !284, scopeLine: 1114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2160, keyInstructions: true)
!2160 = !{!2161, !2162, !2163}
!2161 = !DILocalVariable(name: "objId", arg: 1, scope: !2159, file: !2, line: 1114, type: !22)
!2162 = !DILocalVariable(name: "chr", scope: !2159, file: !2, line: 1115, type: !95)
!2163 = !DILocalVariable(name: "flags", scope: !2159, file: !2, line: 1116, type: !22)
!2164 = !DILocation(line: 0, scope: !2159)
!2165 = !DILocation(line: 1115, column: 40, scope: !2159, atomGroup: 1, atomRank: 3)
!2166 = !DILocation(line: 1115, column: 40, scope: !2159, atomGroup: 1, atomRank: 2)
!2167 = !DILocation(line: 1118, column: 13, scope: !2168, atomGroup: 2, atomRank: 2)
!2168 = distinct !DILexicalBlock(scope: !2159, file: !2, line: 1118, column: 9)
!2169 = !DILocation(line: 1118, column: 13, scope: !2168, atomGroup: 2, atomRank: 1)
!2170 = !DILocation(line: 1119, column: 34, scope: !2171)
!2171 = distinct !DILexicalBlock(scope: !2168, file: !2, line: 1118, column: 19)
!2172 = !DILocation(line: 1119, column: 17, scope: !2171, atomGroup: 3, atomRank: 2)
!2173 = !DILocation(line: 1120, column: 21, scope: !2174)
!2174 = distinct !DILexicalBlock(scope: !2171, file: !2, line: 1120, column: 13)
!2175 = !DILocation(line: 1120, column: 21, scope: !2174, atomGroup: 4, atomRank: 2)
!2176 = !DILocation(line: 1120, column: 13, scope: !2174, atomGroup: 4, atomRank: 1)
!2177 = !DILocation(line: 0, scope: !2171)
!2178 = !DILocation(line: 1129, column: 1, scope: !2159, atomGroup: 10, atomRank: 1)
!2179 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !2, file: !2, line: 35, type: !284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2180 = !DISubprogram(name: "BtlAnim_GetId", scope: !2, file: !2, line: 34, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2181 = distinct !DISubprogram(name: "BtlCharApi_TestPoseBit80", scope: !2, file: !2, line: 1132, type: !642, scopeLine: 1132, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2182, keyInstructions: true)
!2182 = !{!2183, !2184, !2185}
!2183 = !DILocalVariable(name: "objId", arg: 1, scope: !2181, file: !2, line: 1132, type: !22)
!2184 = !DILocalVariable(name: "always", arg: 2, scope: !2181, file: !2, line: 1132, type: !22)
!2185 = !DILocalVariable(name: "chr", scope: !2181, file: !2, line: 1133, type: !95)
!2186 = !DILocation(line: 0, scope: !2181)
!2187 = !DILocation(line: 1133, column: 40, scope: !2181, atomGroup: 1, atomRank: 3)
!2188 = !DILocation(line: 1133, column: 40, scope: !2181, atomGroup: 1, atomRank: 2)
!2189 = !DILocation(line: 1135, column: 13, scope: !2190, atomGroup: 2, atomRank: 2)
!2190 = distinct !DILexicalBlock(scope: !2181, file: !2, line: 1135, column: 9)
!2191 = !DILocation(line: 1135, column: 13, scope: !2190, atomGroup: 2, atomRank: 1)
!2192 = !DILocation(line: 1138, column: 16, scope: !2193, atomGroup: 4, atomRank: 2)
!2193 = distinct !DILexicalBlock(scope: !2181, file: !2, line: 1138, column: 9)
!2194 = !DILocation(line: 1138, column: 21, scope: !2193, atomGroup: 4, atomRank: 1)
!2195 = !DILocation(line: 1138, column: 25, scope: !2193)
!2196 = !DILocation(line: 1138, column: 25, scope: !2193, atomGroup: 5, atomRank: 2)
!2197 = !DILocation(line: 1138, column: 21, scope: !2193, atomGroup: 5, atomRank: 1)
!2198 = !DILocation(line: 1141, column: 12, scope: !2181)
!2199 = !DILocation(line: 1141, column: 33, scope: !2181)
!2200 = !DILocation(line: 1141, column: 33, scope: !2181, atomGroup: 7, atomRank: 3)
!2201 = !DILocation(line: 1141, column: 12, scope: !2181, atomGroup: 7, atomRank: 2)
!2202 = !DILocation(line: 1141, column: 5, scope: !2181, atomGroup: 7, atomRank: 1)
!2203 = !DILocation(line: 1142, column: 1, scope: !2181, atomGroup: 8, atomRank: 1)
!2204 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !2, file: !2, line: 26, type: !2009, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2205 = !DISubprogram(name: "BtlChar_GetPos", scope: !2, file: !2, line: 19, type: !2206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2206 = !DISubroutineType(types: !2207)
!2207 = !{!2208, !225}
!2208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!2209 = distinct !DISubprogram(name: "BtlCharApi_TestFlag98", scope: !2, file: !2, line: 1145, type: !284, scopeLine: 1145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2210, keyInstructions: true)
!2210 = !{!2211, !2212}
!2211 = !DILocalVariable(name: "objId", arg: 1, scope: !2209, file: !2, line: 1145, type: !22)
!2212 = !DILocalVariable(name: "chr", scope: !2209, file: !2, line: 1146, type: !95)
!2213 = !DILocation(line: 0, scope: !2209)
!2214 = !DILocation(line: 1146, column: 40, scope: !2209, atomGroup: 1, atomRank: 3)
!2215 = !DILocation(line: 1146, column: 40, scope: !2209, atomGroup: 1, atomRank: 2)
!2216 = !DILocation(line: 1148, column: 13, scope: !2217, atomGroup: 2, atomRank: 2)
!2217 = distinct !DILexicalBlock(scope: !2209, file: !2, line: 1148, column: 9)
!2218 = !DILocation(line: 1148, column: 13, scope: !2217, atomGroup: 2, atomRank: 1)
!2219 = !DILocation(line: 1149, column: 16, scope: !2220, atomGroup: 3, atomRank: 2)
!2220 = distinct !DILexicalBlock(scope: !2217, file: !2, line: 1148, column: 19)
!2221 = !DILocation(line: 1149, column: 9, scope: !2220, atomGroup: 3, atomRank: 1)
!2222 = !DILocation(line: 1152, column: 1, scope: !2209, atomGroup: 5, atomRank: 1)
!2223 = distinct !DISubprogram(name: "BtlCharApi_TestFlagBE", scope: !2, file: !2, line: 1155, type: !284, scopeLine: 1155, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2224, keyInstructions: true)
!2224 = !{!2225, !2226}
!2225 = !DILocalVariable(name: "objId", arg: 1, scope: !2223, file: !2, line: 1155, type: !22)
!2226 = !DILocalVariable(name: "chr", scope: !2223, file: !2, line: 1156, type: !95)
!2227 = !DILocation(line: 0, scope: !2223)
!2228 = !DILocation(line: 1156, column: 40, scope: !2223, atomGroup: 1, atomRank: 3)
!2229 = !DILocation(line: 1156, column: 40, scope: !2223, atomGroup: 1, atomRank: 2)
!2230 = !DILocation(line: 1158, column: 13, scope: !2231, atomGroup: 2, atomRank: 2)
!2231 = distinct !DILexicalBlock(scope: !2223, file: !2, line: 1158, column: 9)
!2232 = !DILocation(line: 1158, column: 13, scope: !2231, atomGroup: 2, atomRank: 1)
!2233 = !DILocation(line: 1159, column: 16, scope: !2234, atomGroup: 3, atomRank: 2)
!2234 = distinct !DILexicalBlock(scope: !2231, file: !2, line: 1158, column: 19)
!2235 = !DILocation(line: 1159, column: 9, scope: !2234, atomGroup: 3, atomRank: 1)
!2236 = !DILocation(line: 1162, column: 1, scope: !2223, atomGroup: 5, atomRank: 1)
!2237 = distinct !DISubprogram(name: "BtlCharApi_GetUnkE40", scope: !2, file: !2, line: 1165, type: !284, scopeLine: 1165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2238, keyInstructions: true)
!2238 = !{!2239, !2240}
!2239 = !DILocalVariable(name: "objId", arg: 1, scope: !2237, file: !2, line: 1165, type: !22)
!2240 = !DILocalVariable(name: "chr", scope: !2237, file: !2, line: 1166, type: !95)
!2241 = !DILocation(line: 0, scope: !2237)
!2242 = !DILocation(line: 1166, column: 40, scope: !2237, atomGroup: 1, atomRank: 3)
!2243 = !DILocation(line: 1166, column: 40, scope: !2237, atomGroup: 1, atomRank: 2)
!2244 = !DILocation(line: 1168, column: 13, scope: !2245, atomGroup: 2, atomRank: 2)
!2245 = distinct !DILexicalBlock(scope: !2237, file: !2, line: 1168, column: 9)
!2246 = !DILocation(line: 1168, column: 13, scope: !2245, atomGroup: 2, atomRank: 1)
!2247 = !DILocation(line: 1169, column: 21, scope: !2248)
!2248 = distinct !DILexicalBlock(scope: !2245, file: !2, line: 1168, column: 19)
!2249 = !DILocation(line: 1169, column: 21, scope: !2248, atomGroup: 3, atomRank: 2)
!2250 = !DILocation(line: 1169, column: 9, scope: !2248, atomGroup: 3, atomRank: 1)
!2251 = !DILocation(line: 1172, column: 1, scope: !2237, atomGroup: 5, atomRank: 1)
!2252 = distinct !DISubprogram(name: "BtlCharApi_GetParamByte8F", scope: !2, file: !2, line: 1175, type: !642, scopeLine: 1175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2253, keyInstructions: true)
!2253 = !{!2254, !2255, !2256}
!2254 = !DILocalVariable(name: "objId", arg: 1, scope: !2252, file: !2, line: 1175, type: !22)
!2255 = !DILocalVariable(name: "n", arg: 2, scope: !2252, file: !2, line: 1175, type: !22)
!2256 = !DILocalVariable(name: "chr", scope: !2252, file: !2, line: 1176, type: !95)
!2257 = !DILocation(line: 0, scope: !2252)
!2258 = !DILocation(line: 1176, column: 40, scope: !2252, atomGroup: 1, atomRank: 3)
!2259 = !DILocation(line: 1176, column: 40, scope: !2252, atomGroup: 1, atomRank: 2)
!2260 = !DILocation(line: 1178, column: 13, scope: !2261, atomGroup: 2, atomRank: 2)
!2261 = distinct !DILexicalBlock(scope: !2252, file: !2, line: 1178, column: 9)
!2262 = !DILocation(line: 1178, column: 13, scope: !2261, atomGroup: 2, atomRank: 1)
!2263 = !DILocation(line: 1179, column: 16, scope: !2264, atomGroup: 3, atomRank: 2)
!2264 = distinct !DILexicalBlock(scope: !2261, file: !2, line: 1178, column: 19)
!2265 = !DILocation(line: 1179, column: 9, scope: !2264, atomGroup: 3, atomRank: 1)
!2266 = !DILocation(line: 1182, column: 1, scope: !2252, atomGroup: 5, atomRank: 1)
!2267 = !DISubprogram(name: "BtlParam_GetUnk8F", scope: !2, file: !2, line: 89, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2268 = distinct !DISubprogram(name: "BtlCtrl_StartEntrance", scope: !2, file: !2, line: 1185, type: !864, scopeLine: 1185, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2269, keyInstructions: true)
!2269 = !{!2270, !2271}
!2270 = !DILocalVariable(name: "player", arg: 1, scope: !2268, file: !2, line: 1185, type: !22)
!2271 = !DILocalVariable(name: "chr", scope: !2268, file: !2, line: 1186, type: !95)
!2272 = !DILocation(line: 0, scope: !2268)
!2273 = !DILocation(line: 1186, column: 40, scope: !2268, atomGroup: 1, atomRank: 3)
!2274 = !DILocation(line: 1186, column: 40, scope: !2268, atomGroup: 1, atomRank: 2)
!2275 = !DILocation(line: 1188, column: 13, scope: !2276, atomGroup: 2, atomRank: 2)
!2276 = distinct !DILexicalBlock(scope: !2268, file: !2, line: 1188, column: 9)
!2277 = !DILocation(line: 1188, column: 13, scope: !2276, atomGroup: 2, atomRank: 1)
!2278 = !DILocation(line: 1189, column: 9, scope: !2279)
!2279 = distinct !DILexicalBlock(scope: !2276, file: !2, line: 1188, column: 19)
!2280 = !DILocation(line: 1190, column: 5, scope: !2279)
!2281 = !DILocation(line: 1191, column: 1, scope: !2268, atomGroup: 3, atomRank: 1)
!2282 = !DISubprogram(name: "BtlChar_SetFlag", scope: !2, file: !2, line: 21, type: !2283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2283 = !DISubroutineType(types: !2284)
!2284 = !{null, !225, !22}
!2285 = distinct !DISubprogram(name: "BtlCtrl_EndEntrance", scope: !2, file: !2, line: 1194, type: !864, scopeLine: 1194, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2286, keyInstructions: true)
!2286 = !{!2287, !2288}
!2287 = !DILocalVariable(name: "player", arg: 1, scope: !2285, file: !2, line: 1194, type: !22)
!2288 = !DILocalVariable(name: "chr", scope: !2285, file: !2, line: 1195, type: !95)
!2289 = !DILocation(line: 0, scope: !2285)
!2290 = !DILocation(line: 1195, column: 40, scope: !2285, atomGroup: 1, atomRank: 3)
!2291 = !DILocation(line: 1195, column: 40, scope: !2285, atomGroup: 1, atomRank: 2)
!2292 = !DILocation(line: 1197, column: 13, scope: !2293, atomGroup: 2, atomRank: 2)
!2293 = distinct !DILexicalBlock(scope: !2285, file: !2, line: 1197, column: 9)
!2294 = !DILocation(line: 1197, column: 13, scope: !2293, atomGroup: 2, atomRank: 1)
!2295 = !DILocation(line: 1198, column: 9, scope: !2296)
!2296 = distinct !DILexicalBlock(scope: !2293, file: !2, line: 1197, column: 19)
!2297 = !DILocation(line: 1199, column: 5, scope: !2296)
!2298 = !DILocation(line: 1200, column: 1, scope: !2285, atomGroup: 3, atomRank: 1)
!2299 = distinct !DISubprogram(name: "BtlCtrl_StartWinPose", scope: !2, file: !2, line: 1203, type: !864, scopeLine: 1203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2300, keyInstructions: true)
!2300 = !{!2301, !2302}
!2301 = !DILocalVariable(name: "player", arg: 1, scope: !2299, file: !2, line: 1203, type: !22)
!2302 = !DILocalVariable(name: "chr", scope: !2299, file: !2, line: 1204, type: !95)
!2303 = !DILocation(line: 0, scope: !2299)
!2304 = !DILocation(line: 1204, column: 40, scope: !2299, atomGroup: 1, atomRank: 3)
!2305 = !DILocation(line: 1204, column: 40, scope: !2299, atomGroup: 1, atomRank: 2)
!2306 = !DILocation(line: 1206, column: 13, scope: !2307, atomGroup: 2, atomRank: 2)
!2307 = distinct !DILexicalBlock(scope: !2299, file: !2, line: 1206, column: 9)
!2308 = !DILocation(line: 1206, column: 13, scope: !2307, atomGroup: 2, atomRank: 1)
!2309 = !DILocation(line: 1207, column: 9, scope: !2310)
!2310 = distinct !DILexicalBlock(scope: !2307, file: !2, line: 1206, column: 19)
!2311 = !DILocation(line: 1208, column: 5, scope: !2310)
!2312 = !DILocation(line: 1209, column: 1, scope: !2299, atomGroup: 3, atomRank: 1)
!2313 = distinct !DISubprogram(name: "BtlCtrl_StartLosePose", scope: !2, file: !2, line: 1212, type: !864, scopeLine: 1212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2314, keyInstructions: true)
!2314 = !{!2315, !2316}
!2315 = !DILocalVariable(name: "player", arg: 1, scope: !2313, file: !2, line: 1212, type: !22)
!2316 = !DILocalVariable(name: "chr", scope: !2313, file: !2, line: 1213, type: !95)
!2317 = !DILocation(line: 0, scope: !2313)
!2318 = !DILocation(line: 1213, column: 40, scope: !2313, atomGroup: 1, atomRank: 3)
!2319 = !DILocation(line: 1213, column: 40, scope: !2313, atomGroup: 1, atomRank: 2)
!2320 = !DILocation(line: 1215, column: 13, scope: !2321, atomGroup: 2, atomRank: 2)
!2321 = distinct !DILexicalBlock(scope: !2313, file: !2, line: 1215, column: 9)
!2322 = !DILocation(line: 1215, column: 13, scope: !2321, atomGroup: 2, atomRank: 1)
!2323 = !DILocation(line: 1216, column: 9, scope: !2324)
!2324 = distinct !DILexicalBlock(scope: !2321, file: !2, line: 1215, column: 19)
!2325 = !DILocation(line: 1217, column: 5, scope: !2324)
!2326 = !DILocation(line: 1218, column: 1, scope: !2313, atomGroup: 3, atomRank: 1)
!2327 = distinct !DISubprogram(name: "BtlCtrl_IsPoseReached", scope: !2, file: !2, line: 1221, type: !284, scopeLine: 1221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2328, keyInstructions: true)
!2328 = !{!2329, !2330}
!2329 = !DILocalVariable(name: "player", arg: 1, scope: !2327, file: !2, line: 1221, type: !22)
!2330 = !DILocalVariable(name: "chr", scope: !2327, file: !2, line: 1222, type: !95)
!2331 = !DILocation(line: 0, scope: !2327)
!2332 = !DILocation(line: 1222, column: 40, scope: !2327, atomGroup: 1, atomRank: 3)
!2333 = !DILocation(line: 1222, column: 40, scope: !2327, atomGroup: 1, atomRank: 2)
!2334 = !DILocation(line: 1224, column: 13, scope: !2335, atomGroup: 2, atomRank: 2)
!2335 = distinct !DILexicalBlock(scope: !2327, file: !2, line: 1224, column: 9)
!2336 = !DILocation(line: 1224, column: 13, scope: !2335, atomGroup: 2, atomRank: 1)
!2337 = !DILocation(line: 1227, column: 13, scope: !2327, atomGroup: 4, atomRank: 2)
!2338 = !DILocation(line: 1227, column: 5, scope: !2327, atomGroup: 4, atomRank: 1)
!2339 = !DILocation(line: 1232, column: 13, scope: !2340)
!2340 = distinct !DILexicalBlock(scope: !2341, file: !2, line: 1232, column: 13)
!2341 = distinct !DILexicalBlock(scope: !2327, file: !2, line: 1227, column: 33)
!2342 = !DILocation(line: 1232, column: 13, scope: !2340, atomGroup: 6, atomRank: 2)
!2343 = !DILocation(line: 1232, column: 13, scope: !2340, atomGroup: 6, atomRank: 1)
!2344 = !DILocation(line: 1237, column: 5, scope: !2327, atomGroup: 9, atomRank: 1)
!2345 = !DILocation(line: 1238, column: 1, scope: !2327, atomGroup: 10, atomRank: 1)
!2346 = distinct !DISubprogram(name: "BtlCtrl_PlayMotion", scope: !2, file: !2, line: 1242, type: !2347, scopeLine: 1242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2349, keyInstructions: true)
!2347 = !DISubroutineType(types: !2348)
!2348 = !{null, !22, !22, !22, !38}
!2349 = !{!2350, !2351, !2352, !2353, !2354}
!2350 = !DILocalVariable(name: "player", arg: 1, scope: !2346, file: !2, line: 1242, type: !22)
!2351 = !DILocalVariable(name: "motion", arg: 2, scope: !2346, file: !2, line: 1242, type: !22)
!2352 = !DILocalVariable(name: "loop", arg: 3, scope: !2346, file: !2, line: 1242, type: !22)
!2353 = !DILocalVariable(name: "blend", arg: 4, scope: !2346, file: !2, line: 1242, type: !38)
!2354 = !DILocalVariable(name: "chr", scope: !2346, file: !2, line: 1243, type: !95)
!2355 = !DILocation(line: 0, scope: !2346)
!2356 = !DILocation(line: 1243, column: 40, scope: !2346, atomGroup: 1, atomRank: 3)
!2357 = !DILocation(line: 1243, column: 40, scope: !2346, atomGroup: 1, atomRank: 2)
!2358 = !DILocation(line: 1245, column: 13, scope: !2359, atomGroup: 2, atomRank: 2)
!2359 = distinct !DILexicalBlock(scope: !2346, file: !2, line: 1245, column: 9)
!2360 = !DILocation(line: 1245, column: 13, scope: !2359, atomGroup: 2, atomRank: 1)
!2361 = !DILocation(line: 1247, column: 47, scope: !2362)
!2362 = distinct !DILexicalBlock(scope: !2363, file: !2, line: 1247, column: 47)
!2363 = distinct !DILexicalBlock(scope: !2364, file: !2, line: 1247, column: 9)
!2364 = distinct !DILexicalBlock(scope: !2359, file: !2, line: 1245, column: 19)
!2365 = !DILocation(line: 1247, column: 47, scope: !2362, atomGroup: 3, atomRank: 2)
!2366 = !DILocation(line: 1247, column: 47, scope: !2362, atomGroup: 3, atomRank: 1)
!2367 = !DILocation(line: 1247, column: 66, scope: !2362)
!2368 = !DILocation(line: 1249, column: 14, scope: !2364)
!2369 = !DILocation(line: 1249, column: 21, scope: !2364, atomGroup: 4, atomRank: 1)
!2370 = !DILocation(line: 1250, column: 14, scope: !2364)
!2371 = !DILocation(line: 1250, column: 26, scope: !2364, atomGroup: 5, atomRank: 1)
!2372 = !DILocation(line: 1251, column: 14, scope: !2364)
!2373 = !DILocation(line: 1251, column: 25, scope: !2364, atomGroup: 6, atomRank: 1)
!2374 = !DILocation(line: 1252, column: 9, scope: !2364)
!2375 = !DILocation(line: 1253, column: 5, scope: !2364)
!2376 = !DILocation(line: 1254, column: 1, scope: !2346, atomGroup: 7, atomRank: 1)
!2377 = !DISubprogram(name: "Port_StoryActive", scope: !2, file: !2, line: 1247, type: !2378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2378 = !DISubroutineType(types: !2379)
!2379 = !{!24}
!2380 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !2, file: !2, line: 23, type: !2283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2381 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !2, file: !2, line: 22, type: !2283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2382 = distinct !DISubprogram(name: "BtlCtrl_SetPos", scope: !2, file: !2, line: 1257, type: !769, scopeLine: 1257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2383, keyInstructions: true)
!2383 = !{!2384, !2385, !2386, !2387, !2395, !2397, !2398, !2399}
!2384 = !DILocalVariable(name: "player", arg: 1, scope: !2382, file: !2, line: 1257, type: !22)
!2385 = !DILocalVariable(name: "pos", arg: 2, scope: !2382, file: !2, line: 1257, type: !771)
!2386 = !DILocalVariable(name: "chr", scope: !2382, file: !2, line: 1258, type: !95)
!2387 = !DILocalVariable(name: "offset", scope: !2388, file: !2, line: 1274, type: !28)
!2388 = distinct !DILexicalBlock(scope: !2389, file: !2, line: 1274, column: 134)
!2389 = distinct !DILexicalBlock(scope: !2390, file: !2, line: 1274, column: 50)
!2390 = distinct !DILexicalBlock(scope: !2391, file: !2, line: 1268, column: 32)
!2391 = distinct !DILexicalBlock(scope: !2392, file: !2, line: 1268, column: 13)
!2392 = distinct !DILexicalBlock(scope: !2393, file: !2, line: 1266, column: 9)
!2393 = distinct !DILexicalBlock(scope: !2394, file: !2, line: 1260, column: 19)
!2394 = distinct !DILexicalBlock(scope: !2382, file: !2, line: 1260, column: 9)
!2395 = !DILocalVariable(name: "__r2l7", scope: !2396, file: !2, line: 1275, type: !22)
!2396 = distinct !DILexicalBlock(scope: !2390, file: !2, line: 1275, column: 12)
!2397 = !DILocalVariable(name: "__r2l8", scope: !2396, file: !2, line: 1275, type: !771)
!2398 = !DILocalVariable(name: "__r2l9", scope: !2396, file: !2, line: 1275, type: !771)
!2399 = !DILocalVariable(name: "__r2l10", scope: !2396, file: !2, line: 1275, type: !95)
!2400 = !DILocation(line: 0, scope: !2382)
!2401 = !DILocation(line: 1258, column: 40, scope: !2382, atomGroup: 1, atomRank: 3)
!2402 = !DILocation(line: 1258, column: 40, scope: !2382, atomGroup: 1, atomRank: 2)
!2403 = !DILocation(line: 1260, column: 13, scope: !2394, atomGroup: 2, atomRank: 2)
!2404 = !DILocation(line: 1260, column: 13, scope: !2394, atomGroup: 2, atomRank: 1)
!2405 = !DILocation(line: 1261, column: 25, scope: !2393)
!2406 = !DILocation(line: 1261, column: 19, scope: !2393)
!2407 = !DILocation(line: 1261, column: 9, scope: !2393)
!2408 = !DILocation(line: 1262, column: 9, scope: !2393)
!2409 = !DILocation(line: 1268, column: 13, scope: !2391)
!2410 = !DILocation(line: 1268, column: 13, scope: !2391, atomGroup: 3, atomRank: 2)
!2411 = !DILocation(line: 1268, column: 13, scope: !2391, atomGroup: 3, atomRank: 1)
!2412 = !DILocation(line: 1274, column: 50, scope: !2389)
!2413 = !DILocation(line: 1274, column: 69, scope: !2389, atomGroup: 4, atomRank: 2)
!2414 = !DILocation(line: 1274, column: 72, scope: !2389, atomGroup: 4, atomRank: 1)
!2415 = !DILocation(line: 1274, column: 74, scope: !2389)
!2416 = !DILocation(line: 1274, column: 74, scope: !2389, atomGroup: 5, atomRank: 2)
!2417 = !DILocation(line: 1274, column: 104, scope: !2389, atomGroup: 5, atomRank: 1)
!2418 = !DILocation(line: 1274, column: 106, scope: !2389)
!2419 = !DILocation(line: 1274, column: 106, scope: !2389, atomGroup: 6, atomRank: 2)
!2420 = !DILocation(line: 1274, column: 104, scope: !2389, atomGroup: 6, atomRank: 1)
!2421 = !DILocation(line: 1274, column: 196, scope: !2388)
!2422 = !DILocation(line: 0, scope: !2388)
!2423 = !DILocation(line: 1274, column: 240, scope: !2388)
!2424 = !DILocation(line: 1274, column: 241, scope: !2388, atomGroup: 11, atomRank: 1)
!2425 = !DILocation(line: 1274, column: 230, scope: !2388)
!2426 = !DILocation(line: 1274, column: 231, scope: !2388, atomGroup: 10, atomRank: 1)
!2427 = !DILocation(line: 1274, column: 220, scope: !2388)
!2428 = !DILocation(line: 1274, column: 221, scope: !2388, atomGroup: 9, atomRank: 1)
!2429 = !DILocation(line: 1274, column: 211, scope: !2388, atomGroup: 8, atomRank: 1)
!2430 = !DILocation(line: 1274, column: 244, scope: !2388)
!2431 = !DILocation(line: 1275, column: 36, scope: !2396, atomGroup: 12, atomRank: 2)
!2432 = !DILocation(line: 0, scope: !2396)
!2433 = !DILocation(line: 1275, column: 91, scope: !2396)
!2434 = !DILocation(line: 1275, column: 112, scope: !2396, atomGroup: 13, atomRank: 2)
!2435 = !DILocation(line: 1275, column: 175, scope: !2396)
!2436 = !DILocation(line: 1280, column: 61, scope: !2437)
!2437 = distinct !DILexicalBlock(scope: !2390, file: !2, line: 1280, column: 11)
!2438 = !DILocation(line: 1281, column: 11, scope: !2390)
!2439 = !DILocation(line: 1281, column: 39, scope: !2390)
!2440 = !DILocation(line: 1284, column: 1, scope: !2382, atomGroup: 16, atomRank: 1)
!2441 = !DISubprogram(name: "Vec4_Copy", scope: !2, file: !2, line: 63, type: !780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2442 = !DISubprogram(name: "Port_StoryChapter", scope: !2, file: !2, line: 1272, type: !2378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2443 = !DISubprogram(name: "Port_StoryGroundedBody", scope: !2, file: !2, line: 1273, type: !2444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2444 = !DISubroutineType(types: !2445)
!2445 = !{!24, !24}
!2446 = !DISubprogram(name: "Port_StorySceneOwns", scope: !2, file: !2, line: 1274, type: !2444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2447 = !DISubprogram(name: "BtlStage_FindZoneNear", scope: !2, file: !2, line: 1266, type: !2448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2448 = !DISubroutineType(types: !2449)
!2449 = !{!22, !22, !771}
!2450 = !DISubprogram(name: "BtlChar_Place", scope: !2, file: !2, line: 1267, type: !2451, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2451 = !DISubroutineType(types: !2452)
!2452 = !{null, !2453, !771, !771, !22}
!2453 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!2454 = !DISubprogram(name: "BtlChar_ClearSnapshots", scope: !2, file: !2, line: 1280, type: !2455, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2455 = !DISubroutineType(types: !2456)
!2456 = !{null, !225}
!2457 = distinct !DISubprogram(name: "BtlCtrl_GetPos", scope: !2, file: !2, line: 1287, type: !769, scopeLine: 1287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2458, keyInstructions: true)
!2458 = !{!2459, !2460, !2461, !2462, !2466}
!2459 = !DILocalVariable(name: "player", arg: 1, scope: !2457, file: !2, line: 1287, type: !22)
!2460 = !DILocalVariable(name: "out", arg: 2, scope: !2457, file: !2, line: 1287, type: !771)
!2461 = !DILocalVariable(name: "chr", scope: !2457, file: !2, line: 1288, type: !95)
!2462 = !DILocalVariable(name: "__r2l11", scope: !2463, file: !2, line: 1291, type: !771)
!2463 = distinct !DILexicalBlock(scope: !2464, file: !2, line: 1291, column: 10)
!2464 = distinct !DILexicalBlock(scope: !2465, file: !2, line: 1290, column: 19)
!2465 = distinct !DILexicalBlock(scope: !2457, file: !2, line: 1290, column: 9)
!2466 = !DILocalVariable(name: "__r2l12", scope: !2463, file: !2, line: 1291, type: !771)
!2467 = !DILocation(line: 0, scope: !2457)
!2468 = !DILocation(line: 1288, column: 40, scope: !2457, atomGroup: 1, atomRank: 3)
!2469 = !DILocation(line: 1288, column: 40, scope: !2457, atomGroup: 1, atomRank: 2)
!2470 = !DILocation(line: 1290, column: 13, scope: !2465, atomGroup: 2, atomRank: 2)
!2471 = !DILocation(line: 1290, column: 13, scope: !2465, atomGroup: 2, atomRank: 1)
!2472 = !DILocation(line: 1291, column: 36, scope: !2463)
!2473 = !DILocation(line: 0, scope: !2463)
!2474 = !DILocation(line: 1291, column: 92, scope: !2463)
!2475 = !DILocation(line: 1292, column: 5, scope: !2464)
!2476 = !DILocation(line: 1293, column: 1, scope: !2457, atomGroup: 5, atomRank: 1)
!2477 = distinct !DISubprogram(name: "BtlCtrl_SetRot", scope: !2, file: !2, line: 1296, type: !769, scopeLine: 1296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2478, keyInstructions: true)
!2478 = !{!2479, !2480, !2481, !2482, !2488, !2490, !2491, !2492}
!2479 = !DILocalVariable(name: "player", arg: 1, scope: !2477, file: !2, line: 1296, type: !22)
!2480 = !DILocalVariable(name: "rot", arg: 2, scope: !2477, file: !2, line: 1296, type: !771)
!2481 = !DILocalVariable(name: "chr", scope: !2477, file: !2, line: 1297, type: !95)
!2482 = !DILocalVariable(name: "p", scope: !2483, file: !2, line: 1305, type: !28)
!2483 = distinct !DILexicalBlock(scope: !2484, file: !2, line: 1305, column: 32)
!2484 = distinct !DILexicalBlock(scope: !2485, file: !2, line: 1305, column: 13)
!2485 = distinct !DILexicalBlock(scope: !2486, file: !2, line: 1303, column: 9)
!2486 = distinct !DILexicalBlock(scope: !2487, file: !2, line: 1299, column: 19)
!2487 = distinct !DILexicalBlock(scope: !2477, file: !2, line: 1299, column: 9)
!2488 = !DILocalVariable(name: "__r2l13", scope: !2489, file: !2, line: 1305, type: !22)
!2489 = distinct !DILexicalBlock(scope: !2483, file: !2, line: 1305, column: 83)
!2490 = !DILocalVariable(name: "__r2l14", scope: !2489, file: !2, line: 1305, type: !771)
!2491 = !DILocalVariable(name: "__r2l15", scope: !2489, file: !2, line: 1305, type: !28)
!2492 = !DILocalVariable(name: "__r2l16", scope: !2489, file: !2, line: 1305, type: !95)
!2493 = !DILocation(line: 0, scope: !2477)
!2494 = !DILocation(line: 1297, column: 40, scope: !2477, atomGroup: 1, atomRank: 3)
!2495 = !DILocation(line: 1297, column: 40, scope: !2477, atomGroup: 1, atomRank: 2)
!2496 = !DILocation(line: 1299, column: 13, scope: !2487, atomGroup: 2, atomRank: 2)
!2497 = !DILocation(line: 1299, column: 13, scope: !2487, atomGroup: 2, atomRank: 1)
!2498 = !DILocation(line: 1300, column: 25, scope: !2486)
!2499 = !DILocation(line: 1300, column: 19, scope: !2486)
!2500 = !DILocation(line: 1300, column: 9, scope: !2486)
!2501 = !DILocation(line: 1301, column: 9, scope: !2486)
!2502 = !DILocation(line: 1305, column: 13, scope: !2484)
!2503 = !DILocation(line: 1305, column: 13, scope: !2484, atomGroup: 3, atomRank: 2)
!2504 = !DILocation(line: 1305, column: 13, scope: !2484, atomGroup: 3, atomRank: 1)
!2505 = !DILocation(line: 1305, column: 57, scope: !2483)
!2506 = !DILocation(line: 0, scope: !2483)
!2507 = !DILocation(line: 1305, column: 108, scope: !2489, atomGroup: 5, atomRank: 2)
!2508 = !DILocation(line: 0, scope: !2489)
!2509 = !DILocation(line: 1305, column: 223, scope: !2489)
!2510 = !DILocation(line: 1306, column: 61, scope: !2511)
!2511 = distinct !DILexicalBlock(scope: !2483, file: !2, line: 1306, column: 11)
!2512 = !DILocation(line: 1307, column: 11, scope: !2483)
!2513 = !DILocation(line: 1307, column: 39, scope: !2483)
!2514 = !DILocation(line: 1310, column: 1, scope: !2477, atomGroup: 9, atomRank: 1)
!2515 = distinct !DISubprogram(name: "BtlCtrl_GetRot", scope: !2, file: !2, line: 1313, type: !769, scopeLine: 1313, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2516, keyInstructions: true)
!2516 = !{!2517, !2518, !2519, !2520, !2524}
!2517 = !DILocalVariable(name: "player", arg: 1, scope: !2515, file: !2, line: 1313, type: !22)
!2518 = !DILocalVariable(name: "out", arg: 2, scope: !2515, file: !2, line: 1313, type: !771)
!2519 = !DILocalVariable(name: "chr", scope: !2515, file: !2, line: 1314, type: !95)
!2520 = !DILocalVariable(name: "__r2l17", scope: !2521, file: !2, line: 1317, type: !771)
!2521 = distinct !DILexicalBlock(scope: !2522, file: !2, line: 1317, column: 10)
!2522 = distinct !DILexicalBlock(scope: !2523, file: !2, line: 1316, column: 19)
!2523 = distinct !DILexicalBlock(scope: !2515, file: !2, line: 1316, column: 9)
!2524 = !DILocalVariable(name: "__r2l18", scope: !2521, file: !2, line: 1317, type: !771)
!2525 = !DILocation(line: 0, scope: !2515)
!2526 = !DILocation(line: 1314, column: 40, scope: !2515, atomGroup: 1, atomRank: 3)
!2527 = !DILocation(line: 1314, column: 40, scope: !2515, atomGroup: 1, atomRank: 2)
!2528 = !DILocation(line: 1316, column: 13, scope: !2523, atomGroup: 2, atomRank: 2)
!2529 = !DILocation(line: 1316, column: 13, scope: !2523, atomGroup: 2, atomRank: 1)
!2530 = !DILocation(line: 1317, column: 36, scope: !2521)
!2531 = !DILocation(line: 1317, column: 57, scope: !2521, atomGroup: 3, atomRank: 2)
!2532 = !DILocation(line: 0, scope: !2521)
!2533 = !DILocation(line: 1317, column: 92, scope: !2521)
!2534 = !DILocation(line: 1318, column: 5, scope: !2522)
!2535 = !DILocation(line: 1319, column: 1, scope: !2515, atomGroup: 5, atomRank: 1)
!2536 = distinct !DISubprogram(name: "BtlCtrl_GetActiveMember", scope: !2, file: !2, line: 1322, type: !284, scopeLine: 1322, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2537, keyInstructions: true)
!2537 = !{!2538, !2539}
!2538 = !DILocalVariable(name: "player", arg: 1, scope: !2536, file: !2, line: 1322, type: !22)
!2539 = !DILocalVariable(name: "chr", scope: !2536, file: !2, line: 1323, type: !95)
!2540 = !DILocation(line: 0, scope: !2536)
!2541 = !DILocation(line: 1323, column: 40, scope: !2536, atomGroup: 1, atomRank: 3)
!2542 = !DILocation(line: 1323, column: 40, scope: !2536, atomGroup: 1, atomRank: 2)
!2543 = !DILocation(line: 1325, column: 13, scope: !2544, atomGroup: 2, atomRank: 2)
!2544 = distinct !DILexicalBlock(scope: !2536, file: !2, line: 1325, column: 9)
!2545 = !DILocation(line: 1325, column: 13, scope: !2544, atomGroup: 2, atomRank: 1)
!2546 = !DILocation(line: 1326, column: 16, scope: !2547, atomGroup: 3, atomRank: 2)
!2547 = distinct !DILexicalBlock(scope: !2544, file: !2, line: 1325, column: 19)
!2548 = !DILocation(line: 1326, column: 9, scope: !2547, atomGroup: 3, atomRank: 1)
!2549 = !DILocation(line: 1329, column: 1, scope: !2536, atomGroup: 5, atomRank: 1)
!2550 = distinct !DISubprogram(name: "BtlCtrl_IsAction4", scope: !2, file: !2, line: 1332, type: !284, scopeLine: 1332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2551, keyInstructions: true)
!2551 = !{!2552, !2553}
!2552 = !DILocalVariable(name: "player", arg: 1, scope: !2550, file: !2, line: 1332, type: !22)
!2553 = !DILocalVariable(name: "chr", scope: !2550, file: !2, line: 1333, type: !95)
!2554 = !DILocation(line: 0, scope: !2550)
!2555 = !DILocation(line: 1333, column: 40, scope: !2550, atomGroup: 1, atomRank: 3)
!2556 = !DILocation(line: 1333, column: 40, scope: !2550, atomGroup: 1, atomRank: 2)
!2557 = !DILocation(line: 1335, column: 13, scope: !2558, atomGroup: 2, atomRank: 2)
!2558 = distinct !DILexicalBlock(scope: !2550, file: !2, line: 1335, column: 9)
!2559 = !DILocation(line: 1335, column: 13, scope: !2558, atomGroup: 2, atomRank: 1)
!2560 = !DILocation(line: 1336, column: 16, scope: !2561)
!2561 = distinct !DILexicalBlock(scope: !2558, file: !2, line: 1335, column: 19)
!2562 = !DILocation(line: 1336, column: 39, scope: !2561, atomGroup: 3, atomRank: 3)
!2563 = !DILocation(line: 1336, column: 39, scope: !2561, atomGroup: 3, atomRank: 2)
!2564 = !DILocation(line: 1336, column: 9, scope: !2561, atomGroup: 3, atomRank: 1)
!2565 = !DILocation(line: 1339, column: 1, scope: !2550, atomGroup: 5, atomRank: 1)
!2566 = distinct !DISubprogram(name: "BtlCtrl_IsMotionPlaying", scope: !2, file: !2, line: 1342, type: !284, scopeLine: 1342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2567, keyInstructions: true)
!2567 = !{!2568, !2569}
!2568 = !DILocalVariable(name: "player", arg: 1, scope: !2566, file: !2, line: 1342, type: !22)
!2569 = !DILocalVariable(name: "chr", scope: !2566, file: !2, line: 1343, type: !95)
!2570 = !DILocation(line: 0, scope: !2566)
!2571 = !DILocation(line: 1343, column: 40, scope: !2566, atomGroup: 1, atomRank: 3)
!2572 = !DILocation(line: 1343, column: 40, scope: !2566, atomGroup: 1, atomRank: 2)
!2573 = !DILocation(line: 1345, column: 13, scope: !2574, atomGroup: 2, atomRank: 2)
!2574 = distinct !DILexicalBlock(scope: !2566, file: !2, line: 1345, column: 9)
!2575 = !DILocation(line: 1345, column: 13, scope: !2574, atomGroup: 2, atomRank: 1)
!2576 = !DILocation(line: 1346, column: 18, scope: !2577)
!2577 = distinct !DILexicalBlock(scope: !2578, file: !2, line: 1346, column: 13)
!2578 = distinct !DILexicalBlock(scope: !2574, file: !2, line: 1345, column: 19)
!2579 = !DILocation(line: 1346, column: 29, scope: !2577, atomGroup: 3, atomRank: 2)
!2580 = !DILocation(line: 1346, column: 29, scope: !2577, atomGroup: 3, atomRank: 1)
!2581 = !DILocation(line: 1349, column: 16, scope: !2578)
!2582 = !DILocation(line: 1349, column: 44, scope: !2578, atomGroup: 5, atomRank: 3)
!2583 = !DILocation(line: 1349, column: 44, scope: !2578, atomGroup: 5, atomRank: 2)
!2584 = !DILocation(line: 1349, column: 9, scope: !2578, atomGroup: 5, atomRank: 1)
!2585 = !DILocation(line: 1352, column: 1, scope: !2566, atomGroup: 7, atomRank: 1)
!2586 = distinct !DISubprogram(name: "BtlCtrl_StopMotion", scope: !2, file: !2, line: 1355, type: !864, scopeLine: 1355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2587, keyInstructions: true)
!2587 = !{!2588, !2589}
!2588 = !DILocalVariable(name: "player", arg: 1, scope: !2586, file: !2, line: 1355, type: !22)
!2589 = !DILocalVariable(name: "chr", scope: !2586, file: !2, line: 1356, type: !95)
!2590 = !DILocation(line: 0, scope: !2586)
!2591 = !DILocation(line: 1356, column: 40, scope: !2586, atomGroup: 1, atomRank: 3)
!2592 = !DILocation(line: 1356, column: 40, scope: !2586, atomGroup: 1, atomRank: 2)
!2593 = !DILocation(line: 1358, column: 13, scope: !2594, atomGroup: 2, atomRank: 2)
!2594 = distinct !DILexicalBlock(scope: !2586, file: !2, line: 1358, column: 9)
!2595 = !DILocation(line: 1358, column: 13, scope: !2594, atomGroup: 2, atomRank: 1)
!2596 = !DILocation(line: 1359, column: 9, scope: !2597)
!2597 = distinct !DILexicalBlock(scope: !2594, file: !2, line: 1358, column: 19)
!2598 = !DILocation(line: 1360, column: 9, scope: !2597)
!2599 = !DILocation(line: 1361, column: 5, scope: !2597)
!2600 = !DILocation(line: 1362, column: 1, scope: !2586, atomGroup: 3, atomRank: 1)
!2601 = distinct !DISubprogram(name: "BtlCtrl_SetAuraOn", scope: !2, file: !2, line: 1365, type: !864, scopeLine: 1365, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2602, keyInstructions: true)
!2602 = !{!2603, !2604}
!2603 = !DILocalVariable(name: "player", arg: 1, scope: !2601, file: !2, line: 1365, type: !22)
!2604 = !DILocalVariable(name: "chr", scope: !2601, file: !2, line: 1366, type: !95)
!2605 = !DILocation(line: 0, scope: !2601)
!2606 = !DILocation(line: 1366, column: 40, scope: !2601, atomGroup: 1, atomRank: 3)
!2607 = !DILocation(line: 1366, column: 40, scope: !2601, atomGroup: 1, atomRank: 2)
!2608 = !DILocation(line: 1368, column: 13, scope: !2609, atomGroup: 2, atomRank: 2)
!2609 = distinct !DILexicalBlock(scope: !2601, file: !2, line: 1368, column: 9)
!2610 = !DILocation(line: 1368, column: 13, scope: !2609, atomGroup: 2, atomRank: 1)
!2611 = !DILocation(line: 1369, column: 9, scope: !2612)
!2612 = distinct !DILexicalBlock(scope: !2609, file: !2, line: 1368, column: 19)
!2613 = !DILocation(line: 1370, column: 9, scope: !2612)
!2614 = !DILocation(line: 1371, column: 5, scope: !2612)
!2615 = !DILocation(line: 1372, column: 1, scope: !2601, atomGroup: 3, atomRank: 1)
!2616 = distinct !DISubprogram(name: "BtlCtrl_SetAuraOff", scope: !2, file: !2, line: 1375, type: !864, scopeLine: 1375, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2617, keyInstructions: true)
!2617 = !{!2618, !2619}
!2618 = !DILocalVariable(name: "player", arg: 1, scope: !2616, file: !2, line: 1375, type: !22)
!2619 = !DILocalVariable(name: "chr", scope: !2616, file: !2, line: 1376, type: !95)
!2620 = !DILocation(line: 0, scope: !2616)
!2621 = !DILocation(line: 1376, column: 40, scope: !2616, atomGroup: 1, atomRank: 3)
!2622 = !DILocation(line: 1376, column: 40, scope: !2616, atomGroup: 1, atomRank: 2)
!2623 = !DILocation(line: 1378, column: 13, scope: !2624, atomGroup: 2, atomRank: 2)
!2624 = distinct !DILexicalBlock(scope: !2616, file: !2, line: 1378, column: 9)
!2625 = !DILocation(line: 1378, column: 13, scope: !2624, atomGroup: 2, atomRank: 1)
!2626 = !DILocation(line: 1379, column: 9, scope: !2627)
!2627 = distinct !DILexicalBlock(scope: !2624, file: !2, line: 1378, column: 19)
!2628 = !DILocation(line: 1380, column: 9, scope: !2627)
!2629 = !DILocation(line: 1381, column: 5, scope: !2627)
!2630 = !DILocation(line: 1382, column: 1, scope: !2616, atomGroup: 3, atomRank: 1)
!2631 = distinct !DISubprogram(name: "BtlCtrl_SetChargeFx", scope: !2, file: !2, line: 1386, type: !642, scopeLine: 1386, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2632, keyInstructions: true)
!2632 = !{!2633, !2634, !2635}
!2633 = !DILocalVariable(name: "player", arg: 1, scope: !2631, file: !2, line: 1386, type: !22)
!2634 = !DILocalVariable(name: "on", arg: 2, scope: !2631, file: !2, line: 1386, type: !22)
!2635 = !DILocalVariable(name: "chr", scope: !2631, file: !2, line: 1387, type: !95)
!2636 = !DILocation(line: 0, scope: !2631)
!2637 = !DILocation(line: 1387, column: 40, scope: !2631, atomGroup: 1, atomRank: 3)
!2638 = !DILocation(line: 1387, column: 40, scope: !2631, atomGroup: 1, atomRank: 2)
!2639 = !DILocation(line: 1389, column: 13, scope: !2640, atomGroup: 2, atomRank: 2)
!2640 = distinct !DILexicalBlock(scope: !2631, file: !2, line: 1389, column: 9)
!2641 = !DILocation(line: 1389, column: 13, scope: !2640, atomGroup: 2, atomRank: 1)
!2642 = !DILocation(line: 1390, column: 13, scope: !2643, atomGroup: 3, atomRank: 2)
!2643 = distinct !DILexicalBlock(scope: !2644, file: !2, line: 1390, column: 13)
!2644 = distinct !DILexicalBlock(scope: !2640, file: !2, line: 1389, column: 19)
!2645 = !DILocation(line: 1390, column: 13, scope: !2643, atomGroup: 3, atomRank: 1)
!2646 = !DILocation(line: 1391, column: 13, scope: !2647)
!2647 = distinct !DILexicalBlock(scope: !2643, file: !2, line: 1390, column: 17)
!2648 = !DILocation(line: 1392, column: 9, scope: !2647)
!2649 = !DILocation(line: 1393, column: 13, scope: !2650)
!2650 = distinct !DILexicalBlock(scope: !2643, file: !2, line: 1392, column: 16)
!2651 = !DILocation(line: 1396, column: 1, scope: !2631, atomGroup: 4, atomRank: 1)
!2652 = distinct !DISubprogram(name: "BtlCtrl_BurstChargeFx", scope: !2, file: !2, line: 1400, type: !864, scopeLine: 1400, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2653, keyInstructions: true)
!2653 = !{!2654, !2655}
!2654 = !DILocalVariable(name: "player", arg: 1, scope: !2652, file: !2, line: 1400, type: !22)
!2655 = !DILocalVariable(name: "chr", scope: !2652, file: !2, line: 1401, type: !95)
!2656 = !DILocation(line: 0, scope: !2652)
!2657 = !DILocation(line: 1401, column: 40, scope: !2652, atomGroup: 1, atomRank: 3)
!2658 = !DILocation(line: 1401, column: 40, scope: !2652, atomGroup: 1, atomRank: 2)
!2659 = !DILocation(line: 1403, column: 13, scope: !2660, atomGroup: 2, atomRank: 2)
!2660 = distinct !DILexicalBlock(scope: !2652, file: !2, line: 1403, column: 9)
!2661 = !DILocation(line: 1403, column: 13, scope: !2660, atomGroup: 2, atomRank: 1)
!2662 = !DILocation(line: 1404, column: 9, scope: !2663)
!2663 = distinct !DILexicalBlock(scope: !2660, file: !2, line: 1403, column: 19)
!2664 = !DILocation(line: 1405, column: 5, scope: !2663)
!2665 = !DILocation(line: 1406, column: 1, scope: !2652, atomGroup: 3, atomRank: 1)
!2666 = distinct !DISubprogram(name: "BtlCtrl_ClearHidden", scope: !2, file: !2, line: 1410, type: !864, scopeLine: 1410, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2667, keyInstructions: true)
!2667 = !{!2668, !2669}
!2668 = !DILocalVariable(name: "player", arg: 1, scope: !2666, file: !2, line: 1410, type: !22)
!2669 = !DILocalVariable(name: "chr", scope: !2666, file: !2, line: 1411, type: !95)
!2670 = !DILocation(line: 0, scope: !2666)
!2671 = !DILocation(line: 1411, column: 40, scope: !2666, atomGroup: 1, atomRank: 3)
!2672 = !DILocation(line: 1411, column: 40, scope: !2666, atomGroup: 1, atomRank: 2)
!2673 = !DILocation(line: 1413, column: 13, scope: !2674, atomGroup: 2, atomRank: 2)
!2674 = distinct !DILexicalBlock(scope: !2666, file: !2, line: 1413, column: 9)
!2675 = !DILocation(line: 1413, column: 13, scope: !2674, atomGroup: 2, atomRank: 1)
!2676 = !DILocation(line: 1414, column: 9, scope: !2677)
!2677 = distinct !DILexicalBlock(scope: !2674, file: !2, line: 1413, column: 19)
!2678 = !DILocation(line: 1415, column: 5, scope: !2677)
!2679 = !DILocation(line: 1416, column: 1, scope: !2666, atomGroup: 3, atomRank: 1)
!2680 = distinct !DISubprogram(name: "BtlCtrl_SetHidden", scope: !2, file: !2, line: 1419, type: !864, scopeLine: 1419, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2681, keyInstructions: true)
!2681 = !{!2682, !2683}
!2682 = !DILocalVariable(name: "player", arg: 1, scope: !2680, file: !2, line: 1419, type: !22)
!2683 = !DILocalVariable(name: "chr", scope: !2680, file: !2, line: 1420, type: !95)
!2684 = !DILocation(line: 0, scope: !2680)
!2685 = !DILocation(line: 1420, column: 40, scope: !2680, atomGroup: 1, atomRank: 3)
!2686 = !DILocation(line: 1420, column: 40, scope: !2680, atomGroup: 1, atomRank: 2)
!2687 = !DILocation(line: 1422, column: 13, scope: !2688, atomGroup: 2, atomRank: 2)
!2688 = distinct !DILexicalBlock(scope: !2680, file: !2, line: 1422, column: 9)
!2689 = !DILocation(line: 1422, column: 13, scope: !2688, atomGroup: 2, atomRank: 1)
!2690 = !DILocation(line: 1423, column: 9, scope: !2691)
!2691 = distinct !DILexicalBlock(scope: !2688, file: !2, line: 1422, column: 19)
!2692 = !DILocation(line: 1424, column: 5, scope: !2691)
!2693 = !DILocation(line: 1425, column: 1, scope: !2680, atomGroup: 3, atomRank: 1)
!2694 = distinct !DISubprogram(name: "BtlCtrl_ReloadMemberBonus", scope: !2, file: !2, line: 1428, type: !2695, scopeLine: 1428, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2697, keyInstructions: true)
!2695 = !DISubroutineType(types: !2696)
!2696 = !{null, !22, !39}
!2697 = !{!2698, !2699, !2700}
!2698 = !DILocalVariable(name: "player", arg: 1, scope: !2694, file: !2, line: 1428, type: !22)
!2699 = !DILocalVariable(name: "member", arg: 2, scope: !2694, file: !2, line: 1428, type: !39)
!2700 = !DILocalVariable(name: "chr", scope: !2694, file: !2, line: 1429, type: !95)
!2701 = !DILocation(line: 0, scope: !2694)
!2702 = !DILocation(line: 1429, column: 40, scope: !2694, atomGroup: 1, atomRank: 3)
!2703 = !DILocation(line: 1429, column: 40, scope: !2694, atomGroup: 1, atomRank: 2)
!2704 = !DILocation(line: 1431, column: 13, scope: !2705, atomGroup: 2, atomRank: 2)
!2705 = distinct !DILexicalBlock(scope: !2694, file: !2, line: 1431, column: 9)
!2706 = !DILocation(line: 1431, column: 18, scope: !2705, atomGroup: 2, atomRank: 1)
!2707 = !DILocation(line: 1432, column: 41, scope: !2708)
!2708 = distinct !DILexicalBlock(scope: !2705, file: !2, line: 1431, column: 33)
!2709 = !DILocation(line: 1432, column: 9, scope: !2708)
!2710 = !DILocation(line: 1433, column: 5, scope: !2708)
!2711 = !DILocation(line: 1434, column: 1, scope: !2694, atomGroup: 4, atomRank: 1)
!2712 = distinct !DISubprogram(name: "BtlCtrl_ReloadMemberAbilities", scope: !2, file: !2, line: 1437, type: !2695, scopeLine: 1437, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2713, keyInstructions: true)
!2713 = !{!2714, !2715, !2716}
!2714 = !DILocalVariable(name: "player", arg: 1, scope: !2712, file: !2, line: 1437, type: !22)
!2715 = !DILocalVariable(name: "member", arg: 2, scope: !2712, file: !2, line: 1437, type: !39)
!2716 = !DILocalVariable(name: "chr", scope: !2712, file: !2, line: 1438, type: !95)
!2717 = !DILocation(line: 0, scope: !2712)
!2718 = !DILocation(line: 1438, column: 40, scope: !2712, atomGroup: 1, atomRank: 3)
!2719 = !DILocation(line: 1438, column: 40, scope: !2712, atomGroup: 1, atomRank: 2)
!2720 = !DILocation(line: 1440, column: 13, scope: !2721, atomGroup: 2, atomRank: 2)
!2721 = distinct !DILexicalBlock(scope: !2712, file: !2, line: 1440, column: 9)
!2722 = !DILocation(line: 1440, column: 18, scope: !2721, atomGroup: 2, atomRank: 1)
!2723 = !DILocation(line: 1441, column: 41, scope: !2724)
!2724 = distinct !DILexicalBlock(scope: !2721, file: !2, line: 1440, column: 33)
!2725 = !DILocation(line: 1441, column: 9, scope: !2724)
!2726 = !DILocation(line: 1442, column: 5, scope: !2724)
!2727 = !DILocation(line: 1443, column: 1, scope: !2712, atomGroup: 4, atomRank: 1)
!2728 = distinct !DISubprogram(name: "BtlCtrl_SetFlag10D", scope: !2, file: !2, line: 1446, type: !864, scopeLine: 1446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2729, keyInstructions: true)
!2729 = !{!2730, !2731}
!2730 = !DILocalVariable(name: "player", arg: 1, scope: !2728, file: !2, line: 1446, type: !22)
!2731 = !DILocalVariable(name: "chr", scope: !2728, file: !2, line: 1447, type: !95)
!2732 = !DILocation(line: 0, scope: !2728)
!2733 = !DILocation(line: 1447, column: 40, scope: !2728, atomGroup: 1, atomRank: 3)
!2734 = !DILocation(line: 1447, column: 40, scope: !2728, atomGroup: 1, atomRank: 2)
!2735 = !DILocation(line: 1449, column: 13, scope: !2736, atomGroup: 2, atomRank: 2)
!2736 = distinct !DILexicalBlock(scope: !2728, file: !2, line: 1449, column: 9)
!2737 = !DILocation(line: 1449, column: 13, scope: !2736, atomGroup: 2, atomRank: 1)
!2738 = !DILocation(line: 1450, column: 9, scope: !2739)
!2739 = distinct !DILexicalBlock(scope: !2736, file: !2, line: 1449, column: 19)
!2740 = !DILocation(line: 1451, column: 5, scope: !2739)
!2741 = !DILocation(line: 1452, column: 1, scope: !2728, atomGroup: 3, atomRank: 1)
!2742 = distinct !DISubprogram(name: "BtlCtrl_ClearFlag10D", scope: !2, file: !2, line: 1455, type: !864, scopeLine: 1455, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2743, keyInstructions: true)
!2743 = !{!2744, !2745}
!2744 = !DILocalVariable(name: "player", arg: 1, scope: !2742, file: !2, line: 1455, type: !22)
!2745 = !DILocalVariable(name: "chr", scope: !2742, file: !2, line: 1456, type: !95)
!2746 = !DILocation(line: 0, scope: !2742)
!2747 = !DILocation(line: 1456, column: 40, scope: !2742, atomGroup: 1, atomRank: 3)
!2748 = !DILocation(line: 1456, column: 40, scope: !2742, atomGroup: 1, atomRank: 2)
!2749 = !DILocation(line: 1458, column: 13, scope: !2750, atomGroup: 2, atomRank: 2)
!2750 = distinct !DILexicalBlock(scope: !2742, file: !2, line: 1458, column: 9)
!2751 = !DILocation(line: 1458, column: 13, scope: !2750, atomGroup: 2, atomRank: 1)
!2752 = !DILocation(line: 1459, column: 9, scope: !2753)
!2753 = distinct !DILexicalBlock(scope: !2750, file: !2, line: 1458, column: 19)
!2754 = !DILocation(line: 1460, column: 5, scope: !2753)
!2755 = !DILocation(line: 1461, column: 1, scope: !2742, atomGroup: 3, atomRank: 1)
!2756 = distinct !DISubprogram(name: "BtlCtrl_AddHp", scope: !2, file: !2, line: 1466, type: !2757, scopeLine: 1466, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2759, keyInstructions: true)
!2757 = !DISubroutineType(types: !2758)
!2758 = !{!22, !22, !22, !38}
!2759 = !{!2760, !2761, !2762, !2763, !2764, !2765}
!2760 = !DILocalVariable(name: "player", arg: 1, scope: !2756, file: !2, line: 1466, type: !22)
!2761 = !DILocalVariable(name: "member", arg: 2, scope: !2756, file: !2, line: 1466, type: !22)
!2762 = !DILocalVariable(name: "percent", arg: 3, scope: !2756, file: !2, line: 1466, type: !38)
!2763 = !DILocalVariable(name: "chr", scope: !2756, file: !2, line: 1467, type: !95)
!2764 = !DILocalVariable(name: "g", scope: !2756, file: !2, line: 1468, type: !1641)
!2765 = !DILocalVariable(name: "amount", scope: !2756, file: !2, line: 1469, type: !22)
!2766 = !DILocation(line: 0, scope: !2756)
!2767 = !DILocation(line: 1467, column: 40, scope: !2756, atomGroup: 1, atomRank: 3)
!2768 = !DILocation(line: 1467, column: 40, scope: !2756, atomGroup: 1, atomRank: 2)
!2769 = !DILocation(line: 1471, column: 13, scope: !2770, atomGroup: 2, atomRank: 2)
!2770 = distinct !DILexicalBlock(scope: !2756, file: !2, line: 1471, column: 9)
!2771 = !DILocation(line: 1471, column: 13, scope: !2770, atomGroup: 2, atomRank: 1)
!2772 = !DILocation(line: 1472, column: 13, scope: !2773, atomGroup: 3, atomRank: 3)
!2773 = distinct !DILexicalBlock(scope: !2770, file: !2, line: 1471, column: 19)
!2774 = !DILocation(line: 1472, column: 13, scope: !2773, atomGroup: 3, atomRank: 2)
!2775 = !DILocation(line: 1473, column: 21, scope: !2773)
!2776 = !DILocation(line: 1473, column: 18, scope: !2773)
!2777 = !DILocation(line: 1473, column: 27, scope: !2773)
!2778 = !DILocation(line: 1473, column: 37, scope: !2773, atomGroup: 4, atomRank: 3)
!2779 = !DILocation(line: 1473, column: 18, scope: !2773, atomGroup: 4, atomRank: 2)
!2780 = !DILocation(line: 1474, column: 23, scope: !2781)
!2781 = distinct !DILexicalBlock(scope: !2773, file: !2, line: 1474, column: 13)
!2782 = !DILocation(line: 1474, column: 20, scope: !2781, atomGroup: 5, atomRank: 2)
!2783 = !DILocation(line: 1474, column: 20, scope: !2781, atomGroup: 5, atomRank: 1)
!2784 = !DILocation(line: 1475, column: 24, scope: !2785, atomGroup: 6, atomRank: 2)
!2785 = distinct !DILexicalBlock(scope: !2786, file: !2, line: 1475, column: 17)
!2786 = distinct !DILexicalBlock(scope: !2781, file: !2, line: 1474, column: 54)
!2787 = !DILocation(line: 1475, column: 24, scope: !2785, atomGroup: 6, atomRank: 1)
!2788 = !DILocation(line: 1476, column: 17, scope: !2789)
!2789 = distinct !DILexicalBlock(scope: !2785, file: !2, line: 1475, column: 30)
!2790 = !DILocation(line: 1477, column: 13, scope: !2789)
!2791 = !DILocation(line: 1478, column: 39, scope: !2792)
!2792 = distinct !DILexicalBlock(scope: !2785, file: !2, line: 1477, column: 20)
!2793 = !DILocation(line: 1478, column: 17, scope: !2792)
!2794 = !DILocation(line: 1481, column: 38, scope: !2795)
!2795 = distinct !DILexicalBlock(scope: !2781, file: !2, line: 1480, column: 16)
!2796 = !DILocation(line: 1481, column: 41, scope: !2795)
!2797 = !DILocation(line: 1481, column: 57, scope: !2795)
!2798 = !DILocation(line: 1481, column: 21, scope: !2795, atomGroup: 7, atomRank: 2)
!2799 = !DILocation(line: 1481, column: 19, scope: !2795, atomGroup: 7, atomRank: 1)
!2800 = !DILocation(line: 1484, column: 1, scope: !2756, atomGroup: 8, atomRank: 1)
!2801 = !DISubprogram(name: "BtlMember_AddHealth", scope: !2, file: !2, line: 45, type: !2283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2802 = !DISubprogram(name: "BtlMember_Damage", scope: !2, file: !2, line: 44, type: !1223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2803 = !DISubprogram(name: "BtlUtil_Clamp", scope: !2, file: !2, line: 27, type: !920, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2804 = distinct !DISubprogram(name: "BtlCtrl_RaiseHp", scope: !2, file: !2, line: 1487, type: !2805, scopeLine: 1487, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2807, keyInstructions: true)
!2805 = !DISubroutineType(types: !2806)
!2806 = !{null, !22, !22, !38}
!2807 = !{!2808, !2809, !2810, !2811, !2812, !2813, !2814}
!2808 = !DILocalVariable(name: "player", arg: 1, scope: !2804, file: !2, line: 1487, type: !22)
!2809 = !DILocalVariable(name: "member", arg: 2, scope: !2804, file: !2, line: 1487, type: !22)
!2810 = !DILocalVariable(name: "percent", arg: 3, scope: !2804, file: !2, line: 1487, type: !38)
!2811 = !DILocalVariable(name: "chr", scope: !2804, file: !2, line: 1488, type: !95)
!2812 = !DILocalVariable(name: "g", scope: !2804, file: !2, line: 1489, type: !1641)
!2813 = !DILocalVariable(name: "target", scope: !2804, file: !2, line: 1490, type: !22)
!2814 = !DILocalVariable(name: "max", scope: !2804, file: !2, line: 1491, type: !22)
!2815 = !DILocation(line: 0, scope: !2804)
!2816 = !DILocation(line: 1488, column: 40, scope: !2804, atomGroup: 1, atomRank: 3)
!2817 = !DILocation(line: 1488, column: 40, scope: !2804, atomGroup: 1, atomRank: 2)
!2818 = !DILocation(line: 1493, column: 13, scope: !2819, atomGroup: 2, atomRank: 2)
!2819 = distinct !DILexicalBlock(scope: !2804, file: !2, line: 1493, column: 9)
!2820 = !DILocation(line: 1493, column: 13, scope: !2819, atomGroup: 2, atomRank: 1)
!2821 = !DILocation(line: 1494, column: 13, scope: !2822, atomGroup: 3, atomRank: 3)
!2822 = distinct !DILexicalBlock(scope: !2819, file: !2, line: 1493, column: 19)
!2823 = !DILocation(line: 1494, column: 13, scope: !2822, atomGroup: 3, atomRank: 2)
!2824 = !DILocation(line: 1495, column: 18, scope: !2822)
!2825 = !DILocation(line: 1495, column: 18, scope: !2822, atomGroup: 4, atomRank: 2)
!2826 = !DILocation(line: 1496, column: 18, scope: !2822)
!2827 = !DILocation(line: 1496, column: 22, scope: !2822)
!2828 = !DILocation(line: 1496, column: 32, scope: !2822, atomGroup: 5, atomRank: 3)
!2829 = !DILocation(line: 1496, column: 18, scope: !2822, atomGroup: 5, atomRank: 2)
!2830 = !DILocation(line: 1497, column: 25, scope: !2831, atomGroup: 6, atomRank: 1)
!2831 = distinct !DILexicalBlock(scope: !2822, file: !2, line: 1497, column: 13)
!2832 = !DILocation(line: 1500, column: 42, scope: !2822)
!2833 = !DILocation(line: 1500, column: 17, scope: !2822, atomGroup: 9, atomRank: 2)
!2834 = !DILocation(line: 1500, column: 15, scope: !2822, atomGroup: 9, atomRank: 1)
!2835 = !DILocation(line: 1501, column: 5, scope: !2822)
!2836 = !DILocation(line: 1502, column: 1, scope: !2804, atomGroup: 10, atomRank: 1)
!2837 = distinct !DISubprogram(name: "BtlCtrl_LowerHp", scope: !2, file: !2, line: 1505, type: !2805, scopeLine: 1505, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2838, keyInstructions: true)
!2838 = !{!2839, !2840, !2841, !2842, !2843, !2844}
!2839 = !DILocalVariable(name: "player", arg: 1, scope: !2837, file: !2, line: 1505, type: !22)
!2840 = !DILocalVariable(name: "member", arg: 2, scope: !2837, file: !2, line: 1505, type: !22)
!2841 = !DILocalVariable(name: "percent", arg: 3, scope: !2837, file: !2, line: 1505, type: !38)
!2842 = !DILocalVariable(name: "chr", scope: !2837, file: !2, line: 1506, type: !95)
!2843 = !DILocalVariable(name: "g", scope: !2837, file: !2, line: 1507, type: !1641)
!2844 = !DILocalVariable(name: "target", scope: !2837, file: !2, line: 1508, type: !22)
!2845 = !DILocation(line: 0, scope: !2837)
!2846 = !DILocation(line: 1506, column: 40, scope: !2837, atomGroup: 1, atomRank: 3)
!2847 = !DILocation(line: 1506, column: 40, scope: !2837, atomGroup: 1, atomRank: 2)
!2848 = !DILocation(line: 1510, column: 13, scope: !2849, atomGroup: 2, atomRank: 2)
!2849 = distinct !DILexicalBlock(scope: !2837, file: !2, line: 1510, column: 9)
!2850 = !DILocation(line: 1510, column: 13, scope: !2849, atomGroup: 2, atomRank: 1)
!2851 = !DILocation(line: 1511, column: 13, scope: !2852, atomGroup: 3, atomRank: 3)
!2852 = distinct !DILexicalBlock(scope: !2849, file: !2, line: 1510, column: 19)
!2853 = !DILocation(line: 1511, column: 13, scope: !2852, atomGroup: 3, atomRank: 2)
!2854 = !DILocation(line: 1512, column: 21, scope: !2852)
!2855 = !DILocation(line: 1512, column: 18, scope: !2852)
!2856 = !DILocation(line: 1512, column: 27, scope: !2852)
!2857 = !DILocation(line: 1512, column: 37, scope: !2852, atomGroup: 4, atomRank: 3)
!2858 = !DILocation(line: 1512, column: 18, scope: !2852, atomGroup: 4, atomRank: 2)
!2859 = !DILocation(line: 1513, column: 25, scope: !2860, atomGroup: 5, atomRank: 1)
!2860 = distinct !DILexicalBlock(scope: !2852, file: !2, line: 1513, column: 13)
!2861 = !DILocation(line: 1516, column: 45, scope: !2852)
!2862 = !DILocation(line: 1516, column: 17, scope: !2852, atomGroup: 8, atomRank: 2)
!2863 = !DILocation(line: 1516, column: 15, scope: !2852, atomGroup: 8, atomRank: 1)
!2864 = !DILocation(line: 1517, column: 5, scope: !2852)
!2865 = !DILocation(line: 1518, column: 1, scope: !2837, atomGroup: 9, atomRank: 1)
!2866 = distinct !DISubprogram(name: "BtlCtrl_AddKi", scope: !2, file: !2, line: 1521, type: !920, scopeLine: 1521, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2867, keyInstructions: true)
!2867 = !{!2868, !2869, !2870, !2871, !2872, !2873}
!2868 = !DILocalVariable(name: "player", arg: 1, scope: !2866, file: !2, line: 1521, type: !22)
!2869 = !DILocalVariable(name: "member", arg: 2, scope: !2866, file: !2, line: 1521, type: !22)
!2870 = !DILocalVariable(name: "bars", arg: 3, scope: !2866, file: !2, line: 1521, type: !22)
!2871 = !DILocalVariable(name: "chr", scope: !2866, file: !2, line: 1522, type: !95)
!2872 = !DILocalVariable(name: "g", scope: !2866, file: !2, line: 1523, type: !1641)
!2873 = !DILocalVariable(name: "amount", scope: !2866, file: !2, line: 1524, type: !22)
!2874 = !DILocation(line: 0, scope: !2866)
!2875 = !DILocation(line: 1522, column: 40, scope: !2866, atomGroup: 1, atomRank: 3)
!2876 = !DILocation(line: 1522, column: 40, scope: !2866, atomGroup: 1, atomRank: 2)
!2877 = !DILocation(line: 1526, column: 13, scope: !2878, atomGroup: 2, atomRank: 2)
!2878 = distinct !DILexicalBlock(scope: !2866, file: !2, line: 1526, column: 9)
!2879 = !DILocation(line: 1526, column: 13, scope: !2878, atomGroup: 2, atomRank: 1)
!2880 = !DILocation(line: 1527, column: 13, scope: !2881, atomGroup: 3, atomRank: 3)
!2881 = distinct !DILexicalBlock(scope: !2878, file: !2, line: 1526, column: 19)
!2882 = !DILocation(line: 1528, column: 23, scope: !2881, atomGroup: 4, atomRank: 2)
!2883 = !DILocation(line: 1529, column: 23, scope: !2884)
!2884 = distinct !DILexicalBlock(scope: !2881, file: !2, line: 1529, column: 13)
!2885 = !DILocation(line: 1529, column: 20, scope: !2884, atomGroup: 5, atomRank: 2)
!2886 = !DILocation(line: 1529, column: 20, scope: !2884, atomGroup: 5, atomRank: 1)
!2887 = !DILocation(line: 1530, column: 24, scope: !2888, atomGroup: 6, atomRank: 2)
!2888 = distinct !DILexicalBlock(scope: !2889, file: !2, line: 1530, column: 17)
!2889 = distinct !DILexicalBlock(scope: !2884, file: !2, line: 1529, column: 54)
!2890 = !DILocation(line: 1530, column: 24, scope: !2888, atomGroup: 6, atomRank: 1)
!2891 = !DILocation(line: 1531, column: 17, scope: !2892)
!2892 = distinct !DILexicalBlock(scope: !2888, file: !2, line: 1530, column: 30)
!2893 = !DILocation(line: 1532, column: 13, scope: !2892)
!2894 = !DILocation(line: 1533, column: 40, scope: !2895)
!2895 = distinct !DILexicalBlock(scope: !2888, file: !2, line: 1532, column: 20)
!2896 = !DILocation(line: 1533, column: 17, scope: !2895)
!2897 = !DILocation(line: 1527, column: 13, scope: !2881, atomGroup: 3, atomRank: 2)
!2898 = !DILocation(line: 1536, column: 38, scope: !2899)
!2899 = distinct !DILexicalBlock(scope: !2884, file: !2, line: 1535, column: 16)
!2900 = !DILocation(line: 1536, column: 41, scope: !2899)
!2901 = !DILocation(line: 1536, column: 57, scope: !2899)
!2902 = !DILocation(line: 1536, column: 21, scope: !2899, atomGroup: 7, atomRank: 2)
!2903 = !DILocation(line: 1536, column: 19, scope: !2899, atomGroup: 7, atomRank: 1)
!2904 = !DILocation(line: 1539, column: 1, scope: !2866, atomGroup: 8, atomRank: 1)
!2905 = !DISubprogram(name: "BtlMember_AddKi", scope: !2, file: !2, line: 46, type: !2283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2906 = !DISubprogram(name: "BtlMember_DrainKi", scope: !2, file: !2, line: 47, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2907 = distinct !DISubprogram(name: "BtlCtrl_RaiseKi", scope: !2, file: !2, line: 1542, type: !2908, scopeLine: 1542, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2910, keyInstructions: true)
!2908 = !DISubroutineType(types: !2909)
!2909 = !{null, !22, !22, !22}
!2910 = !{!2911, !2912, !2913, !2914, !2915}
!2911 = !DILocalVariable(name: "player", arg: 1, scope: !2907, file: !2, line: 1542, type: !22)
!2912 = !DILocalVariable(name: "member", arg: 2, scope: !2907, file: !2, line: 1542, type: !22)
!2913 = !DILocalVariable(name: "bars", arg: 3, scope: !2907, file: !2, line: 1542, type: !22)
!2914 = !DILocalVariable(name: "chr", scope: !2907, file: !2, line: 1543, type: !95)
!2915 = !DILocalVariable(name: "g", scope: !2907, file: !2, line: 1544, type: !1641)
!2916 = !DILocation(line: 0, scope: !2907)
!2917 = !DILocation(line: 1543, column: 40, scope: !2907, atomGroup: 1, atomRank: 3)
!2918 = !DILocation(line: 1543, column: 40, scope: !2907, atomGroup: 1, atomRank: 2)
!2919 = !DILocation(line: 1546, column: 13, scope: !2920, atomGroup: 2, atomRank: 2)
!2920 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1546, column: 9)
!2921 = !DILocation(line: 1546, column: 13, scope: !2920, atomGroup: 2, atomRank: 1)
!2922 = !DILocation(line: 1547, column: 13, scope: !2923, atomGroup: 3, atomRank: 3)
!2923 = distinct !DILexicalBlock(scope: !2920, file: !2, line: 1546, column: 19)
!2924 = !DILocation(line: 1547, column: 13, scope: !2923, atomGroup: 3, atomRank: 2)
!2925 = !DILocation(line: 1548, column: 36, scope: !2923)
!2926 = !DILocation(line: 1548, column: 48, scope: !2923)
!2927 = !DILocation(line: 1548, column: 55, scope: !2923)
!2928 = !DILocation(line: 1548, column: 17, scope: !2923, atomGroup: 4, atomRank: 2)
!2929 = !DILocation(line: 1548, column: 15, scope: !2923, atomGroup: 4, atomRank: 1)
!2930 = !DILocation(line: 1549, column: 5, scope: !2923)
!2931 = !DILocation(line: 1550, column: 1, scope: !2907, atomGroup: 5, atomRank: 1)
!2932 = distinct !DISubprogram(name: "BtlCtrl_LowerKi", scope: !2, file: !2, line: 1553, type: !2908, scopeLine: 1553, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2933, keyInstructions: true)
!2933 = !{!2934, !2935, !2936, !2937, !2938}
!2934 = !DILocalVariable(name: "player", arg: 1, scope: !2932, file: !2, line: 1553, type: !22)
!2935 = !DILocalVariable(name: "member", arg: 2, scope: !2932, file: !2, line: 1553, type: !22)
!2936 = !DILocalVariable(name: "bars", arg: 3, scope: !2932, file: !2, line: 1553, type: !22)
!2937 = !DILocalVariable(name: "chr", scope: !2932, file: !2, line: 1554, type: !95)
!2938 = !DILocalVariable(name: "g", scope: !2932, file: !2, line: 1555, type: !1641)
!2939 = !DILocation(line: 0, scope: !2932)
!2940 = !DILocation(line: 1554, column: 40, scope: !2932, atomGroup: 1, atomRank: 3)
!2941 = !DILocation(line: 1554, column: 40, scope: !2932, atomGroup: 1, atomRank: 2)
!2942 = !DILocation(line: 1557, column: 13, scope: !2943, atomGroup: 2, atomRank: 2)
!2943 = distinct !DILexicalBlock(scope: !2932, file: !2, line: 1557, column: 9)
!2944 = !DILocation(line: 1557, column: 13, scope: !2943, atomGroup: 2, atomRank: 1)
!2945 = !DILocation(line: 1558, column: 13, scope: !2946, atomGroup: 3, atomRank: 3)
!2946 = distinct !DILexicalBlock(scope: !2943, file: !2, line: 1557, column: 19)
!2947 = !DILocation(line: 1558, column: 13, scope: !2946, atomGroup: 3, atomRank: 2)
!2948 = !DILocation(line: 1559, column: 36, scope: !2946)
!2949 = !DILocation(line: 1559, column: 51, scope: !2946)
!2950 = !DILocation(line: 1559, column: 17, scope: !2946, atomGroup: 4, atomRank: 2)
!2951 = !DILocation(line: 1559, column: 15, scope: !2946, atomGroup: 4, atomRank: 1)
!2952 = !DILocation(line: 1560, column: 5, scope: !2946)
!2953 = !DILocation(line: 1561, column: 1, scope: !2932, atomGroup: 5, atomRank: 1)
!2954 = distinct !DISubprogram(name: "BtlCtrl_AddBlast", scope: !2, file: !2, line: 1564, type: !920, scopeLine: 1564, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2955, keyInstructions: true)
!2955 = !{!2956, !2957, !2958, !2959, !2960, !2961}
!2956 = !DILocalVariable(name: "player", arg: 1, scope: !2954, file: !2, line: 1564, type: !22)
!2957 = !DILocalVariable(name: "member", arg: 2, scope: !2954, file: !2, line: 1564, type: !22)
!2958 = !DILocalVariable(name: "stocks", arg: 3, scope: !2954, file: !2, line: 1564, type: !22)
!2959 = !DILocalVariable(name: "chr", scope: !2954, file: !2, line: 1565, type: !95)
!2960 = !DILocalVariable(name: "g", scope: !2954, file: !2, line: 1566, type: !1641)
!2961 = !DILocalVariable(name: "amount", scope: !2954, file: !2, line: 1567, type: !22)
!2962 = !DILocation(line: 0, scope: !2954)
!2963 = !DILocation(line: 1565, column: 40, scope: !2954, atomGroup: 1, atomRank: 3)
!2964 = !DILocation(line: 1565, column: 40, scope: !2954, atomGroup: 1, atomRank: 2)
!2965 = !DILocation(line: 1569, column: 13, scope: !2966, atomGroup: 2, atomRank: 2)
!2966 = distinct !DILexicalBlock(scope: !2954, file: !2, line: 1569, column: 9)
!2967 = !DILocation(line: 1569, column: 13, scope: !2966, atomGroup: 2, atomRank: 1)
!2968 = !DILocation(line: 1570, column: 13, scope: !2969, atomGroup: 3, atomRank: 3)
!2969 = distinct !DILexicalBlock(scope: !2966, file: !2, line: 1569, column: 19)
!2970 = !DILocation(line: 1571, column: 25, scope: !2969, atomGroup: 4, atomRank: 2)
!2971 = !DILocation(line: 1572, column: 23, scope: !2972)
!2972 = distinct !DILexicalBlock(scope: !2969, file: !2, line: 1572, column: 13)
!2973 = !DILocation(line: 1572, column: 20, scope: !2972, atomGroup: 5, atomRank: 2)
!2974 = !DILocation(line: 1572, column: 20, scope: !2972, atomGroup: 5, atomRank: 1)
!2975 = !DILocation(line: 1573, column: 24, scope: !2976, atomGroup: 6, atomRank: 2)
!2976 = distinct !DILexicalBlock(scope: !2977, file: !2, line: 1573, column: 17)
!2977 = distinct !DILexicalBlock(scope: !2972, file: !2, line: 1572, column: 54)
!2978 = !DILocation(line: 1573, column: 24, scope: !2976, atomGroup: 6, atomRank: 1)
!2979 = !DILocation(line: 1574, column: 17, scope: !2980)
!2980 = distinct !DILexicalBlock(scope: !2976, file: !2, line: 1573, column: 30)
!2981 = !DILocation(line: 1575, column: 13, scope: !2980)
!2982 = !DILocation(line: 1576, column: 41, scope: !2983)
!2983 = distinct !DILexicalBlock(scope: !2976, file: !2, line: 1575, column: 20)
!2984 = !DILocation(line: 1576, column: 17, scope: !2983)
!2985 = !DILocation(line: 1570, column: 13, scope: !2969, atomGroup: 3, atomRank: 2)
!2986 = !DILocation(line: 1579, column: 41, scope: !2987)
!2987 = distinct !DILexicalBlock(scope: !2972, file: !2, line: 1578, column: 16)
!2988 = !DILocation(line: 1579, column: 47, scope: !2987)
!2989 = !DILocation(line: 1579, column: 63, scope: !2987)
!2990 = !DILocation(line: 1579, column: 24, scope: !2987, atomGroup: 7, atomRank: 2)
!2991 = !DILocation(line: 1579, column: 22, scope: !2987, atomGroup: 7, atomRank: 1)
!2992 = !DILocation(line: 1582, column: 1, scope: !2954, atomGroup: 8, atomRank: 1)
!2993 = !DISubprogram(name: "BtlMember_AddBlast", scope: !2, file: !2, line: 48, type: !2283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2994 = !DISubprogram(name: "BtlMember_SubBlast", scope: !2, file: !2, line: 49, type: !2283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2995 = distinct !DISubprogram(name: "BtlCtrl_RaiseBlast", scope: !2, file: !2, line: 1585, type: !2908, scopeLine: 1585, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !2996, keyInstructions: true)
!2996 = !{!2997, !2998, !2999, !3000, !3001}
!2997 = !DILocalVariable(name: "player", arg: 1, scope: !2995, file: !2, line: 1585, type: !22)
!2998 = !DILocalVariable(name: "member", arg: 2, scope: !2995, file: !2, line: 1585, type: !22)
!2999 = !DILocalVariable(name: "stocks", arg: 3, scope: !2995, file: !2, line: 1585, type: !22)
!3000 = !DILocalVariable(name: "chr", scope: !2995, file: !2, line: 1586, type: !95)
!3001 = !DILocalVariable(name: "g", scope: !2995, file: !2, line: 1587, type: !1641)
!3002 = !DILocation(line: 0, scope: !2995)
!3003 = !DILocation(line: 1586, column: 40, scope: !2995, atomGroup: 1, atomRank: 3)
!3004 = !DILocation(line: 1586, column: 40, scope: !2995, atomGroup: 1, atomRank: 2)
!3005 = !DILocation(line: 1589, column: 13, scope: !3006, atomGroup: 2, atomRank: 2)
!3006 = distinct !DILexicalBlock(scope: !2995, file: !2, line: 1589, column: 9)
!3007 = !DILocation(line: 1589, column: 13, scope: !3006, atomGroup: 2, atomRank: 1)
!3008 = !DILocation(line: 1590, column: 13, scope: !3009, atomGroup: 3, atomRank: 3)
!3009 = distinct !DILexicalBlock(scope: !3006, file: !2, line: 1589, column: 19)
!3010 = !DILocation(line: 1590, column: 13, scope: !3009, atomGroup: 3, atomRank: 2)
!3011 = !DILocation(line: 1591, column: 41, scope: !3009)
!3012 = !DILocation(line: 1591, column: 54, scope: !3009)
!3013 = !DILocation(line: 1591, column: 64, scope: !3009)
!3014 = !DILocation(line: 1591, column: 20, scope: !3009, atomGroup: 4, atomRank: 2)
!3015 = !DILocation(line: 1591, column: 18, scope: !3009, atomGroup: 4, atomRank: 1)
!3016 = !DILocation(line: 1592, column: 5, scope: !3009)
!3017 = !DILocation(line: 1593, column: 1, scope: !2995, atomGroup: 5, atomRank: 1)
!3018 = distinct !DISubprogram(name: "BtlCtrl_LowerBlast", scope: !2, file: !2, line: 1596, type: !2908, scopeLine: 1596, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3019, keyInstructions: true)
!3019 = !{!3020, !3021, !3022, !3023, !3024}
!3020 = !DILocalVariable(name: "player", arg: 1, scope: !3018, file: !2, line: 1596, type: !22)
!3021 = !DILocalVariable(name: "member", arg: 2, scope: !3018, file: !2, line: 1596, type: !22)
!3022 = !DILocalVariable(name: "stocks", arg: 3, scope: !3018, file: !2, line: 1596, type: !22)
!3023 = !DILocalVariable(name: "chr", scope: !3018, file: !2, line: 1597, type: !95)
!3024 = !DILocalVariable(name: "g", scope: !3018, file: !2, line: 1598, type: !1641)
!3025 = !DILocation(line: 0, scope: !3018)
!3026 = !DILocation(line: 1597, column: 40, scope: !3018, atomGroup: 1, atomRank: 3)
!3027 = !DILocation(line: 1597, column: 40, scope: !3018, atomGroup: 1, atomRank: 2)
!3028 = !DILocation(line: 1600, column: 13, scope: !3029, atomGroup: 2, atomRank: 2)
!3029 = distinct !DILexicalBlock(scope: !3018, file: !2, line: 1600, column: 9)
!3030 = !DILocation(line: 1600, column: 13, scope: !3029, atomGroup: 2, atomRank: 1)
!3031 = !DILocation(line: 1601, column: 13, scope: !3032, atomGroup: 3, atomRank: 3)
!3032 = distinct !DILexicalBlock(scope: !3029, file: !2, line: 1600, column: 19)
!3033 = !DILocation(line: 1601, column: 13, scope: !3032, atomGroup: 3, atomRank: 2)
!3034 = !DILocation(line: 1602, column: 41, scope: !3032)
!3035 = !DILocation(line: 1602, column: 57, scope: !3032)
!3036 = !DILocation(line: 1602, column: 20, scope: !3032, atomGroup: 4, atomRank: 2)
!3037 = !DILocation(line: 1602, column: 18, scope: !3032, atomGroup: 4, atomRank: 1)
!3038 = !DILocation(line: 1603, column: 5, scope: !3032)
!3039 = !DILocation(line: 1604, column: 1, scope: !3018, atomGroup: 5, atomRank: 1)
!3040 = distinct !DISubprogram(name: "BtlCtrl_SetMaxPower", scope: !2, file: !2, line: 1607, type: !642, scopeLine: 1607, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3041, keyInstructions: true)
!3041 = !{!3042, !3043, !3044}
!3042 = !DILocalVariable(name: "player", arg: 1, scope: !3040, file: !2, line: 1607, type: !22)
!3043 = !DILocalVariable(name: "on", arg: 2, scope: !3040, file: !2, line: 1607, type: !22)
!3044 = !DILocalVariable(name: "chr", scope: !3040, file: !2, line: 1608, type: !95)
!3045 = !DILocation(line: 0, scope: !3040)
!3046 = !DILocation(line: 1608, column: 40, scope: !3040, atomGroup: 1, atomRank: 3)
!3047 = !DILocation(line: 1608, column: 40, scope: !3040, atomGroup: 1, atomRank: 2)
!3048 = !DILocation(line: 1610, column: 13, scope: !3049, atomGroup: 2, atomRank: 2)
!3049 = distinct !DILexicalBlock(scope: !3040, file: !2, line: 1610, column: 9)
!3050 = !DILocation(line: 1610, column: 13, scope: !3049, atomGroup: 2, atomRank: 1)
!3051 = !DILocation(line: 1611, column: 13, scope: !3052, atomGroup: 3, atomRank: 2)
!3052 = distinct !DILexicalBlock(scope: !3053, file: !2, line: 1611, column: 13)
!3053 = distinct !DILexicalBlock(scope: !3049, file: !2, line: 1610, column: 19)
!3054 = !DILocation(line: 1611, column: 13, scope: !3052, atomGroup: 3, atomRank: 1)
!3055 = !DILocation(line: 1612, column: 13, scope: !3056)
!3056 = distinct !DILexicalBlock(scope: !3052, file: !2, line: 1611, column: 17)
!3057 = !DILocation(line: 1613, column: 13, scope: !3056)
!3058 = !DILocation(line: 1614, column: 13, scope: !3056)
!3059 = !DILocation(line: 1615, column: 9, scope: !3056)
!3060 = !DILocation(line: 1616, column: 13, scope: !3061)
!3061 = distinct !DILexicalBlock(scope: !3052, file: !2, line: 1615, column: 16)
!3062 = !DILocation(line: 1619, column: 1, scope: !3040, atomGroup: 4, atomRank: 1)
!3063 = !DISubprogram(name: "BtlMember_AddMaxPower", scope: !2, file: !2, line: 50, type: !2283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3064 = distinct !DISubprogram(name: "BtlCtrl_Transform", scope: !2, file: !2, line: 1623, type: !642, scopeLine: 1623, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3065, keyInstructions: true)
!3065 = !{!3066, !3067, !3068, !3069, !3070, !3071, !3072, !3079, !3080, !3081, !3082, !3083, !3088, !3089, !3090, !3091, !3092, !3094, !3095, !3096, !3101}
!3066 = !DILocalVariable(name: "player", arg: 1, scope: !3064, file: !2, line: 1623, type: !22)
!3067 = !DILocalVariable(name: "id", arg: 2, scope: !3064, file: !2, line: 1623, type: !22)
!3068 = !DILocalVariable(name: "chr", scope: !3064, file: !2, line: 1624, type: !95)
!3069 = !DILocalVariable(name: "slot", scope: !3064, file: !2, line: 1625, type: !22)
!3070 = !DILocalVariable(name: "i", scope: !3064, file: !2, line: 1626, type: !22)
!3071 = !DILocalVariable(name: "g", scope: !3064, file: !2, line: 1627, type: !1641)
!3072 = !DILocalVariable(name: "__r2l19", scope: !3073, file: !2, line: 1639, type: !22)
!3073 = distinct !DILexicalBlock(scope: !3074, file: !2, line: 1639, column: 66)
!3074 = distinct !DILexicalBlock(scope: !3075, file: !2, line: 1639, column: 13)
!3075 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1637, column: 23)
!3076 = distinct !DILexicalBlock(scope: !3077, file: !2, line: 1637, column: 13)
!3077 = distinct !DILexicalBlock(scope: !3078, file: !2, line: 1629, column: 19)
!3078 = distinct !DILexicalBlock(scope: !3064, file: !2, line: 1629, column: 9)
!3079 = !DILocalVariable(name: "__r2l20", scope: !3073, file: !2, line: 1639, type: !22)
!3080 = !DILocalVariable(name: "__r2l21", scope: !3073, file: !2, line: 1639, type: !22)
!3081 = !DILocalVariable(name: "__r2l22", scope: !3073, file: !2, line: 1639, type: !22)
!3082 = !DILocalVariable(name: "__r2l23", scope: !3073, file: !2, line: 1639, type: !245)
!3083 = !DILocalVariable(name: "__r2l24", scope: !3084, file: !2, line: 1645, type: !22)
!3084 = distinct !DILexicalBlock(scope: !3085, file: !2, line: 1645, column: 66)
!3085 = distinct !DILexicalBlock(scope: !3086, file: !2, line: 1645, column: 13)
!3086 = distinct !DILexicalBlock(scope: !3087, file: !2, line: 1643, column: 52)
!3087 = distinct !DILexicalBlock(scope: !3077, file: !2, line: 1643, column: 13)
!3088 = !DILocalVariable(name: "__r2l25", scope: !3084, file: !2, line: 1645, type: !22)
!3089 = !DILocalVariable(name: "__r2l26", scope: !3084, file: !2, line: 1645, type: !22)
!3090 = !DILocalVariable(name: "__r2l27", scope: !3084, file: !2, line: 1645, type: !22)
!3091 = !DILocalVariable(name: "__r2l28", scope: !3084, file: !2, line: 1645, type: !245)
!3092 = !DILocalVariable(name: "__r2l29", scope: !3093, file: !2, line: 1650, type: !22)
!3093 = distinct !DILexicalBlock(scope: !3077, file: !2, line: 1650, column: 21)
!3094 = !DILocalVariable(name: "__r2l30", scope: !3093, file: !2, line: 1650, type: !22)
!3095 = !DILocalVariable(name: "__r2l31", scope: !3093, file: !2, line: 1650, type: !22)
!3096 = !DILocalVariable(name: "__r2l32", scope: !3097, file: !2, line: 1656, type: !22)
!3097 = distinct !DILexicalBlock(scope: !3098, file: !2, line: 1656, column: 14)
!3098 = distinct !DILexicalBlock(scope: !3099, file: !2, line: 1652, column: 88)
!3099 = distinct !DILexicalBlock(scope: !3100, file: !2, line: 1652, column: 55)
!3100 = distinct !DILexicalBlock(scope: !3077, file: !2, line: 1652, column: 9)
!3101 = !DILocalVariable(name: "__r2l33", scope: !3097, file: !2, line: 1656, type: !95)
!3102 = !DILocation(line: 0, scope: !3064)
!3103 = !DILocation(line: 1624, column: 40, scope: !3064, atomGroup: 1, atomRank: 3)
!3104 = !DILocation(line: 1624, column: 40, scope: !3064, atomGroup: 1, atomRank: 2)
!3105 = !DILocation(line: 1629, column: 13, scope: !3078, atomGroup: 2, atomRank: 2)
!3106 = !DILocation(line: 1629, column: 13, scope: !3078, atomGroup: 2, atomRank: 1)
!3107 = !DILocation(line: 1632, column: 17, scope: !3108)
!3108 = distinct !DILexicalBlock(scope: !3109, file: !2, line: 1632, column: 17)
!3109 = distinct !DILexicalBlock(scope: !3110, file: !2, line: 1631, column: 33)
!3110 = distinct !DILexicalBlock(scope: !3077, file: !2, line: 1631, column: 9)
!3111 = !DILocation(line: 1632, column: 44, scope: !3108, atomGroup: 7, atomRank: 2)
!3112 = !DILocation(line: 1632, column: 44, scope: !3108, atomGroup: 7, atomRank: 1)
!3113 = !DILocation(line: 1632, column: 44, scope: !3108, atomGroup: 133, atomRank: 2)
!3114 = !DILocation(line: 1632, column: 44, scope: !3108, atomGroup: 133, atomRank: 1)
!3115 = !DILocation(line: 1632, column: 44, scope: !3108, atomGroup: 137, atomRank: 2)
!3116 = !DILocation(line: 1632, column: 44, scope: !3108, atomGroup: 137, atomRank: 1)
!3117 = !DILocation(line: 1632, column: 44, scope: !3108, atomGroup: 141, atomRank: 2)
!3118 = !DILocation(line: 1632, column: 44, scope: !3108, atomGroup: 141, atomRank: 1)
!3119 = !DILocation(line: 1639, column: 91, scope: !3073, atomGroup: 13, atomRank: 2)
!3120 = !DILocation(line: 0, scope: !3073)
!3121 = !DILocation(line: 1639, column: 142, scope: !3073, atomGroup: 14, atomRank: 2)
!3122 = !DILocation(line: 1639, column: 281, scope: !3073)
!3123 = !DILocation(line: 1641, column: 13, scope: !3075, atomGroup: 18, atomRank: 1)
!3124 = !DILocation(line: 1643, column: 14, scope: !3087)
!3125 = !DILocation(line: 1643, column: 14, scope: !3087, atomGroup: 19, atomRank: 2)
!3126 = !DILocation(line: 1643, column: 13, scope: !3087, atomGroup: 19, atomRank: 1)
!3127 = !DILocation(line: 1645, column: 91, scope: !3084, atomGroup: 20, atomRank: 2)
!3128 = !DILocation(line: 0, scope: !3084)
!3129 = !DILocation(line: 1645, column: 258, scope: !3084)
!3130 = !DILocation(line: 1647, column: 13, scope: !3086, atomGroup: 25, atomRank: 1)
!3131 = !DILocation(line: 1649, column: 13, scope: !3077, atomGroup: 26, atomRank: 3)
!3132 = !DILocation(line: 1649, column: 13, scope: !3077, atomGroup: 26, atomRank: 2)
!3133 = !DILocation(line: 1650, column: 49, scope: !3093)
!3134 = !DILocation(line: 1650, column: 49, scope: !3093, atomGroup: 28, atomRank: 2)
!3135 = !DILocation(line: 0, scope: !3093)
!3136 = !DILocation(line: 1650, column: 86, scope: !3093)
!3137 = !DILocation(line: 1650, column: 86, scope: !3093, atomGroup: 29, atomRank: 2)
!3138 = !DILocation(line: 1650, column: 117, scope: !3093, atomGroup: 30, atomRank: 2)
!3139 = !DILocation(line: 1650, column: 151, scope: !3093, atomGroup: 27, atomRank: 2)
!3140 = !DILocation(line: 1650, column: 18, scope: !3077, atomGroup: 27, atomRank: 1)
!3141 = !DILocation(line: 1652, column: 55, scope: !3099)
!3142 = !DILocation(line: 1652, column: 55, scope: !3099, atomGroup: 31, atomRank: 2)
!3143 = !DILocation(line: 1652, column: 55, scope: !3099, atomGroup: 31, atomRank: 1)
!3144 = !DILocation(line: 1654, column: 13, scope: !3098)
!3145 = !DILocation(line: 1654, column: 41, scope: !3098)
!3146 = !DILocation(line: 1655, column: 17, scope: !3147)
!3147 = distinct !DILexicalBlock(scope: !3098, file: !2, line: 1655, column: 16)
!3148 = !DILocation(line: 1655, column: 17, scope: !3147, atomGroup: 32, atomRank: 2)
!3149 = !DILocation(line: 1655, column: 16, scope: !3147, atomGroup: 32, atomRank: 1)
!3150 = !DILocation(line: 1656, column: 39, scope: !3097, atomGroup: 34, atomRank: 2)
!3151 = !DILocation(line: 0, scope: !3097)
!3152 = !DILocation(line: 1656, column: 92, scope: !3097)
!3153 = !DILocation(line: 1656, column: 129, scope: !3098, atomGroup: 36, atomRank: 1)
!3154 = !DILocation(line: 1659, column: 39, scope: !3077)
!3155 = !DILocation(line: 1659, column: 9, scope: !3077)
!3156 = !DILocation(line: 1660, column: 9, scope: !3077)
!3157 = !DILocation(line: 1661, column: 14, scope: !3077)
!3158 = !DILocation(line: 1661, column: 24, scope: !3077, atomGroup: 37, atomRank: 1)
!3159 = !DILocation(line: 1662, column: 9, scope: !3077, atomGroup: 38, atomRank: 1)
!3160 = !DILocation(line: 1665, column: 1, scope: !3064, atomGroup: 40, atomRank: 1)
!3161 = !DISubprogram(name: "BtlParam_GetSlotId", scope: !2, file: !2, line: 81, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3162 = !DISubprogram(name: "Port_Dbg3", scope: !2, file: !2, line: 1639, type: !3163, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3163 = !DISubroutineType(types: !3164)
!3164 = !{null, !3165, !22, !22, !22, !22}
!3165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3166, size: 64)
!3166 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!3167 = !DISubprogram(name: "Port_StoryFormGranted", scope: !2, file: !2, line: 1652, type: !79, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3168 = !DISubprogram(name: "BtlAct_QueueTransform", scope: !2, file: !2, line: 1655, type: !2378, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!3169 = !DISubprogram(name: "BtlAct_GetQueued", scope: !2, file: !2, line: 1653, type: !3170, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3170 = !DISubroutineType(types: !3171)
!3171 = !{!22, !2453}
!3172 = !DISubprogram(name: "BtlAct_Request", scope: !2, file: !2, line: 1653, type: !3173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3173 = !DISubroutineType(types: !3174)
!3174 = !{null, !2453, !22}
!3175 = distinct !DISubprogram(name: "BtlCtrl_Fuse", scope: !2, file: !2, line: 1669, type: !642, scopeLine: 1669, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3176, keyInstructions: true)
!3176 = !{!3177, !3178, !3179, !3180, !3181, !3182, !3183, !3184, !3188, !3189}
!3177 = !DILocalVariable(name: "player", arg: 1, scope: !3175, file: !2, line: 1669, type: !22)
!3178 = !DILocalVariable(name: "id", arg: 2, scope: !3175, file: !2, line: 1669, type: !22)
!3179 = !DILocalVariable(name: "partner", scope: !3175, file: !2, line: 1670, type: !22)
!3180 = !DILocalVariable(name: "chr", scope: !3175, file: !2, line: 1671, type: !95)
!3181 = !DILocalVariable(name: "slot", scope: !3175, file: !2, line: 1672, type: !22)
!3182 = !DILocalVariable(name: "i", scope: !3175, file: !2, line: 1673, type: !22)
!3183 = !DILocalVariable(name: "g", scope: !3175, file: !2, line: 1674, type: !1641)
!3184 = !DILocalVariable(name: "__r2l34", scope: !3185, file: !2, line: 1691, type: !22)
!3185 = distinct !DILexicalBlock(scope: !3186, file: !2, line: 1691, column: 21)
!3186 = distinct !DILexicalBlock(scope: !3187, file: !2, line: 1676, column: 19)
!3187 = distinct !DILexicalBlock(scope: !3175, file: !2, line: 1676, column: 9)
!3188 = !DILocalVariable(name: "__r2l35", scope: !3185, file: !2, line: 1691, type: !22)
!3189 = !DILocalVariable(name: "__r2l36", scope: !3185, file: !2, line: 1691, type: !22)
!3190 = distinct !DIAssignID()
!3191 = !DILocation(line: 0, scope: !3175)
!3192 = !DILocation(line: 1670, column: 5, scope: !3175)
!3193 = !DILocation(line: 1671, column: 40, scope: !3175, atomGroup: 1, atomRank: 3)
!3194 = !DILocation(line: 1671, column: 40, scope: !3175, atomGroup: 1, atomRank: 2)
!3195 = !DILocation(line: 1676, column: 13, scope: !3187, atomGroup: 2, atomRank: 2)
!3196 = !DILocation(line: 1676, column: 13, scope: !3187, atomGroup: 2, atomRank: 1)
!3197 = !DILocation(line: 1679, column: 17, scope: !3198)
!3198 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 1679, column: 17)
!3199 = distinct !DILexicalBlock(scope: !3200, file: !2, line: 1678, column: 33)
!3200 = distinct !DILexicalBlock(scope: !3186, file: !2, line: 1678, column: 9)
!3201 = !DILocation(line: 1679, column: 43, scope: !3198, atomGroup: 7, atomRank: 2)
!3202 = !DILocation(line: 1679, column: 43, scope: !3198, atomGroup: 7, atomRank: 1)
!3203 = !DILocation(line: 1679, column: 43, scope: !3198, atomGroup: 148, atomRank: 2)
!3204 = !DILocation(line: 1679, column: 43, scope: !3198, atomGroup: 148, atomRank: 1)
!3205 = !DILocation(line: 1679, column: 43, scope: !3198, atomGroup: 152, atomRank: 2)
!3206 = !DILocation(line: 1679, column: 43, scope: !3198, atomGroup: 152, atomRank: 1)
!3207 = !DILocation(line: 1687, column: 14, scope: !3208)
!3208 = distinct !DILexicalBlock(scope: !3186, file: !2, line: 1687, column: 13)
!3209 = !DILocation(line: 1687, column: 14, scope: !3208, atomGroup: 14, atomRank: 2)
!3210 = !DILocation(line: 1687, column: 13, scope: !3208, atomGroup: 14, atomRank: 1)
!3211 = !DILocation(line: 1690, column: 13, scope: !3186, atomGroup: 16, atomRank: 3)
!3212 = !DILocation(line: 1690, column: 13, scope: !3186, atomGroup: 16, atomRank: 2)
!3213 = !DILocation(line: 1691, column: 49, scope: !3185)
!3214 = !DILocation(line: 1691, column: 49, scope: !3185, atomGroup: 18, atomRank: 2)
!3215 = !DILocation(line: 0, scope: !3185)
!3216 = !DILocation(line: 1691, column: 86, scope: !3185)
!3217 = !DILocation(line: 1691, column: 86, scope: !3185, atomGroup: 19, atomRank: 2)
!3218 = !DILocation(line: 1691, column: 117, scope: !3185, atomGroup: 20, atomRank: 2)
!3219 = !DILocation(line: 1691, column: 149, scope: !3185, atomGroup: 17, atomRank: 2)
!3220 = !DILocation(line: 1691, column: 18, scope: !3186, atomGroup: 17, atomRank: 1)
!3221 = !DILocation(line: 1692, column: 39, scope: !3186)
!3222 = !DILocation(line: 1692, column: 9, scope: !3186)
!3223 = !DILocation(line: 1693, column: 9, scope: !3186)
!3224 = !DILocation(line: 1694, column: 14, scope: !3186)
!3225 = !DILocation(line: 1694, column: 24, scope: !3186, atomGroup: 21, atomRank: 1)
!3226 = !DILocation(line: 1695, column: 20, scope: !3186)
!3227 = !DILocation(line: 1695, column: 20, scope: !3186, atomGroup: 22, atomRank: 2)
!3228 = !DILocation(line: 1695, column: 15, scope: !3186, atomGroup: 22, atomRank: 1)
!3229 = !DILocation(line: 1696, column: 72, scope: !3186)
!3230 = !DILocation(line: 1696, column: 48, scope: !3186)
!3231 = !DILocation(line: 1696, column: 82, scope: !3186)
!3232 = !DILocation(line: 1696, column: 82, scope: !3186, atomGroup: 23, atomRank: 2)
!3233 = !DILocation(line: 1696, column: 33, scope: !3186)
!3234 = !DILocation(line: 1696, column: 9, scope: !3186)
!3235 = !DILocation(line: 1696, column: 46, scope: !3186, atomGroup: 23, atomRank: 1)
!3236 = !DILocation(line: 1697, column: 9, scope: !3186, atomGroup: 24, atomRank: 1)
!3237 = !DILocation(line: 1700, column: 1, scope: !3175)
!3238 = !DILocation(line: 1700, column: 1, scope: !3175, atomGroup: 26, atomRank: 1)
!3239 = !DISubprogram(name: "BtlParam_GetUnkB4", scope: !2, file: !2, line: 84, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3240 = distinct !DISubprogram(name: "BtlCtrl_ChangeMember", scope: !2, file: !2, line: 1704, type: !642, scopeLine: 1704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3241, keyInstructions: true)
!3241 = !{!3242, !3243, !3244}
!3242 = !DILocalVariable(name: "player", arg: 1, scope: !3240, file: !2, line: 1704, type: !22)
!3243 = !DILocalVariable(name: "member", arg: 2, scope: !3240, file: !2, line: 1704, type: !22)
!3244 = !DILocalVariable(name: "chr", scope: !3240, file: !2, line: 1705, type: !95)
!3245 = !DILocation(line: 0, scope: !3240)
!3246 = !DILocation(line: 1705, column: 40, scope: !3240, atomGroup: 1, atomRank: 3)
!3247 = !DILocation(line: 1705, column: 40, scope: !3240, atomGroup: 1, atomRank: 2)
!3248 = !DILocation(line: 1707, column: 13, scope: !3249, atomGroup: 2, atomRank: 2)
!3249 = distinct !DILexicalBlock(scope: !3240, file: !2, line: 1707, column: 9)
!3250 = !DILocation(line: 1707, column: 13, scope: !3249, atomGroup: 2, atomRank: 1)
!3251 = !DILocation(line: 1710, column: 19, scope: !3252)
!3252 = distinct !DILexicalBlock(scope: !3240, file: !2, line: 1710, column: 9)
!3253 = !DILocation(line: 1710, column: 16, scope: !3252, atomGroup: 4, atomRank: 2)
!3254 = !DILocation(line: 1710, column: 16, scope: !3252, atomGroup: 4, atomRank: 1)
!3255 = !DILocation(line: 1713, column: 10, scope: !3256)
!3256 = distinct !DILexicalBlock(scope: !3240, file: !2, line: 1713, column: 9)
!3257 = !DILocation(line: 1713, column: 10, scope: !3256, atomGroup: 6, atomRank: 2)
!3258 = !DILocation(line: 1713, column: 9, scope: !3256, atomGroup: 6, atomRank: 1)
!3259 = !DILocation(line: 1714, column: 14, scope: !3260)
!3260 = distinct !DILexicalBlock(scope: !3261, file: !2, line: 1714, column: 13)
!3261 = distinct !DILexicalBlock(scope: !3256, file: !2, line: 1713, column: 31)
!3262 = !DILocation(line: 1714, column: 14, scope: !3260, atomGroup: 7, atomRank: 2)
!3263 = !DILocation(line: 1714, column: 13, scope: !3260, atomGroup: 7, atomRank: 1)
!3264 = !DILocation(line: 1718, column: 10, scope: !3265)
!3265 = distinct !DILexicalBlock(scope: !3240, file: !2, line: 1718, column: 9)
!3266 = !DILocation(line: 1718, column: 10, scope: !3265, atomGroup: 9, atomRank: 2)
!3267 = !DILocation(line: 1718, column: 9, scope: !3265, atomGroup: 9, atomRank: 1)
!3268 = !DILocation(line: 1721, column: 10, scope: !3269)
!3269 = distinct !DILexicalBlock(scope: !3240, file: !2, line: 1721, column: 9)
!3270 = !DILocation(line: 1721, column: 10, scope: !3269, atomGroup: 11, atomRank: 2)
!3271 = !DILocation(line: 1721, column: 9, scope: !3269, atomGroup: 11, atomRank: 1)
!3272 = !DILocation(line: 1722, column: 14, scope: !3273)
!3273 = distinct !DILexicalBlock(scope: !3269, file: !2, line: 1721, column: 31)
!3274 = !DILocation(line: 1722, column: 26, scope: !3273, atomGroup: 12, atomRank: 1)
!3275 = !DILocation(line: 1723, column: 9, scope: !3273)
!3276 = !DILocation(line: 1724, column: 9, scope: !3273)
!3277 = !DILocation(line: 1725, column: 14, scope: !3273)
!3278 = !DILocation(line: 1725, column: 24, scope: !3273, atomGroup: 13, atomRank: 1)
!3279 = !DILocation(line: 1726, column: 5, scope: !3273)
!3280 = !DILocation(line: 1727, column: 9, scope: !3281)
!3281 = distinct !DILexicalBlock(scope: !3269, file: !2, line: 1726, column: 12)
!3282 = !DILocation(line: 1730, column: 1, scope: !3240, atomGroup: 15, atomRank: 1)
!3283 = !DISubprogram(name: "BtlChar_IsDead", scope: !2, file: !2, line: 24, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3284 = !DISubprogram(name: "BtlMember_SetSwitchTarget", scope: !2, file: !2, line: 43, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3285 = distinct !DISubprogram(name: "BtlCtrl_ForceFlag11x", scope: !2, file: !2, line: 1733, type: !642, scopeLine: 1733, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3286, keyInstructions: true)
!3286 = !{!3287, !3288, !3289, !3290}
!3287 = !DILocalVariable(name: "player", arg: 1, scope: !3285, file: !2, line: 1733, type: !22)
!3288 = !DILocalVariable(name: "kind", arg: 2, scope: !3285, file: !2, line: 1733, type: !22)
!3289 = !DILocalVariable(name: "chr", scope: !3285, file: !2, line: 1734, type: !95)
!3290 = !DILocalVariable(name: "flag", scope: !3285, file: !2, line: 1735, type: !22)
!3291 = !DILocation(line: 0, scope: !3285)
!3292 = !DILocation(line: 1734, column: 40, scope: !3285, atomGroup: 1, atomRank: 3)
!3293 = !DILocation(line: 1734, column: 40, scope: !3285, atomGroup: 1, atomRank: 2)
!3294 = !DILocation(line: 1737, column: 13, scope: !3295, atomGroup: 2, atomRank: 2)
!3295 = distinct !DILexicalBlock(scope: !3285, file: !2, line: 1737, column: 9)
!3296 = !DILocation(line: 1737, column: 13, scope: !3295, atomGroup: 2, atomRank: 1)
!3297 = !DILocation(line: 1738, column: 9, scope: !3298, atomGroup: 3, atomRank: 1)
!3298 = distinct !DILexicalBlock(scope: !3295, file: !2, line: 1737, column: 19)
!3299 = !DILocation(line: 1749, column: 9, scope: !3298)
!3300 = !DILocation(line: 1750, column: 9, scope: !3298)
!3301 = !DILocation(line: 1751, column: 14, scope: !3298)
!3302 = !DILocation(line: 1751, column: 24, scope: !3298, atomGroup: 10, atomRank: 1)
!3303 = !DILocation(line: 1752, column: 9, scope: !3298, atomGroup: 11, atomRank: 1)
!3304 = !DILocation(line: 1755, column: 1, scope: !3285, atomGroup: 13, atomRank: 1)
!3305 = distinct !DISubprogram(name: "BtlCtrl_UseTechnique", scope: !2, file: !2, line: 1760, type: !642, scopeLine: 1760, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3306, keyInstructions: true)
!3306 = !{!3307, !3308, !3309, !3310, !3311, !3314, !3315, !3316, !3318, !3319}
!3307 = !DILocalVariable(name: "player", arg: 1, scope: !3305, file: !2, line: 1760, type: !22)
!3308 = !DILocalVariable(name: "kind", arg: 2, scope: !3305, file: !2, line: 1760, type: !22)
!3309 = !DILocalVariable(name: "chr", scope: !3305, file: !2, line: 1761, type: !95)
!3310 = !DILocalVariable(name: "g", scope: !3305, file: !2, line: 1762, type: !1641)
!3311 = !DILocalVariable(name: "__r2l37", scope: !3312, file: !2, line: 1771, type: !22)
!3312 = distinct !DILexicalBlock(scope: !3313, file: !2, line: 1771, column: 21)
!3313 = distinct !DILexicalBlock(scope: !3305, file: !2, line: 1768, column: 19)
!3314 = !DILocalVariable(name: "__r2l38", scope: !3312, file: !2, line: 1771, type: !22)
!3315 = !DILocalVariable(name: "__r2l39", scope: !3312, file: !2, line: 1771, type: !22)
!3316 = !DILocalVariable(name: "__r2l40", scope: !3317, file: !2, line: 1779, type: !22)
!3317 = distinct !DILexicalBlock(scope: !3313, file: !2, line: 1779, column: 18)
!3318 = !DILocalVariable(name: "__r2l41", scope: !3317, file: !2, line: 1779, type: !22)
!3319 = !DILocalVariable(name: "__r2l42", scope: !3317, file: !2, line: 1779, type: !22)
!3320 = !DILocation(line: 0, scope: !3305)
!3321 = !DILocation(line: 1761, column: 40, scope: !3305, atomGroup: 1, atomRank: 3)
!3322 = !DILocation(line: 1761, column: 40, scope: !3305, atomGroup: 1, atomRank: 2)
!3323 = !DILocation(line: 1764, column: 13, scope: !3324, atomGroup: 2, atomRank: 2)
!3324 = distinct !DILexicalBlock(scope: !3305, file: !2, line: 1764, column: 9)
!3325 = !DILocation(line: 1764, column: 13, scope: !3324, atomGroup: 2, atomRank: 1)
!3326 = !DILocation(line: 1767, column: 9, scope: !3305, atomGroup: 4, atomRank: 3)
!3327 = !DILocation(line: 1767, column: 9, scope: !3305, atomGroup: 4, atomRank: 2)
!3328 = !DILocation(line: 1768, column: 5, scope: !3305, atomGroup: 5, atomRank: 1)
!3329 = !DILocation(line: 1771, column: 49, scope: !3312)
!3330 = !DILocation(line: 1771, column: 49, scope: !3312, atomGroup: 7, atomRank: 2)
!3331 = !DILocation(line: 0, scope: !3312)
!3332 = !DILocation(line: 1771, column: 86, scope: !3312)
!3333 = !DILocation(line: 1771, column: 86, scope: !3312, atomGroup: 8, atomRank: 2)
!3334 = !DILocation(line: 1771, column: 117, scope: !3312, atomGroup: 9, atomRank: 2)
!3335 = !DILocation(line: 1771, column: 152, scope: !3312, atomGroup: 6, atomRank: 2)
!3336 = !DILocation(line: 1771, column: 18, scope: !3313, atomGroup: 6, atomRank: 1)
!3337 = !DILocation(line: 1772, column: 13, scope: !3338)
!3338 = distinct !DILexicalBlock(scope: !3313, file: !2, line: 1772, column: 13)
!3339 = !DILocation(line: 1772, column: 42, scope: !3338)
!3340 = !DILocation(line: 1772, column: 42, scope: !3338, atomGroup: 10, atomRank: 2)
!3341 = !DILocation(line: 1772, column: 42, scope: !3338, atomGroup: 10, atomRank: 1)
!3342 = !DILocation(line: 1779, column: 46, scope: !3317)
!3343 = !DILocation(line: 1779, column: 46, scope: !3317, atomGroup: 13, atomRank: 2)
!3344 = !DILocation(line: 0, scope: !3317)
!3345 = !DILocation(line: 1779, column: 80, scope: !3317)
!3346 = !DILocation(line: 1779, column: 80, scope: !3317, atomGroup: 14, atomRank: 2)
!3347 = !DILocation(line: 1779, column: 108, scope: !3317, atomGroup: 15, atomRank: 2)
!3348 = !DILocation(line: 1779, column: 140, scope: !3317, atomGroup: 12, atomRank: 2)
!3349 = !DILocation(line: 1779, column: 15, scope: !3313, atomGroup: 12, atomRank: 1)
!3350 = !DILocation(line: 1780, column: 18, scope: !3351, atomGroup: 16, atomRank: 2)
!3351 = distinct !DILexicalBlock(scope: !3313, file: !2, line: 1780, column: 13)
!3352 = !DILocation(line: 1780, column: 18, scope: !3351, atomGroup: 16, atomRank: 1)
!3353 = !DILocation(line: 1781, column: 13, scope: !3354)
!3354 = distinct !DILexicalBlock(scope: !3351, file: !2, line: 1780, column: 24)
!3355 = !DILocation(line: 1782, column: 16, scope: !3354)
!3356 = !DILocation(line: 1782, column: 25, scope: !3354, atomGroup: 17, atomRank: 1)
!3357 = !DILocation(line: 1783, column: 24, scope: !3354, atomGroup: 18, atomRank: 2)
!3358 = !DILocation(line: 1783, column: 19, scope: !3354, atomGroup: 18, atomRank: 1)
!3359 = !DILocation(line: 1784, column: 9, scope: !3354)
!3360 = !DILocation(line: 1785, column: 9, scope: !3313)
!3361 = !DILocation(line: 1787, column: 9, scope: !3313, atomGroup: 19, atomRank: 1)
!3362 = !DILocation(line: 0, scope: !3313)
!3363 = !DILocation(line: 1791, column: 35, scope: !3305)
!3364 = !DILocation(line: 1791, column: 5, scope: !3305)
!3365 = !DILocation(line: 1792, column: 5, scope: !3305)
!3366 = !DILocation(line: 1793, column: 5, scope: !3305)
!3367 = !DILocation(line: 1794, column: 10, scope: !3305)
!3368 = !DILocation(line: 1794, column: 20, scope: !3305, atomGroup: 21, atomRank: 1)
!3369 = !DILocation(line: 1795, column: 10, scope: !3305)
!3370 = !DILocation(line: 1795, column: 17, scope: !3305, atomGroup: 22, atomRank: 1)
!3371 = !DILocation(line: 1796, column: 5, scope: !3305, atomGroup: 23, atomRank: 1)
!3372 = !DILocation(line: 1797, column: 1, scope: !3305, atomGroup: 24, atomRank: 1)
!3373 = !DISubprogram(name: "BtlSkill_GetBlastCost", scope: !2, file: !2, line: 98, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3374 = !DISubprogram(name: "BtlSuper_GetKiCost", scope: !2, file: !2, line: 93, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3375 = distinct !DISubprogram(name: "BtlCtrl_ForceReaction", scope: !2, file: !2, line: 1800, type: !1883, scopeLine: 1800, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3376, keyInstructions: true)
!3376 = !{!3377, !3378, !3379}
!3377 = !DILocalVariable(name: "player", arg: 1, scope: !3375, file: !2, line: 1800, type: !22)
!3378 = !DILocalVariable(name: "kind", arg: 2, scope: !3375, file: !2, line: 1800, type: !39)
!3379 = !DILocalVariable(name: "chr", scope: !3375, file: !2, line: 1801, type: !95)
!3380 = !DILocation(line: 0, scope: !3375)
!3381 = !DILocation(line: 1801, column: 40, scope: !3375, atomGroup: 1, atomRank: 3)
!3382 = !DILocation(line: 1801, column: 40, scope: !3375, atomGroup: 1, atomRank: 2)
!3383 = !DILocation(line: 1803, column: 13, scope: !3384, atomGroup: 2, atomRank: 2)
!3384 = distinct !DILexicalBlock(scope: !3375, file: !2, line: 1803, column: 9)
!3385 = !DILocation(line: 1803, column: 13, scope: !3384, atomGroup: 2, atomRank: 1)
!3386 = !DILocation(line: 1809, column: 35, scope: !3375)
!3387 = !DILocation(line: 1809, column: 5, scope: !3375)
!3388 = !DILocation(line: 1810, column: 5, scope: !3375)
!3389 = !DILocation(line: 1811, column: 10, scope: !3375)
!3390 = !DILocation(line: 1811, column: 20, scope: !3375, atomGroup: 6, atomRank: 1)
!3391 = !DILocation(line: 1812, column: 5, scope: !3375, atomGroup: 7, atomRank: 1)
!3392 = !DILocation(line: 1813, column: 1, scope: !3375, atomGroup: 8, atomRank: 1)
!3393 = distinct !DISubprogram(name: "BtlCtrl_IsInterruptible", scope: !2, file: !2, line: 1817, type: !284, scopeLine: 1817, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3394, keyInstructions: true)
!3394 = !{!3395, !3396, !3397}
!3395 = !DILocalVariable(name: "player", arg: 1, scope: !3393, file: !2, line: 1817, type: !22)
!3396 = !DILocalVariable(name: "chr", scope: !3393, file: !2, line: 1818, type: !95)
!3397 = !DILocalVariable(name: "action", scope: !3393, file: !2, line: 1819, type: !22)
!3398 = !DILocation(line: 0, scope: !3393)
!3399 = !DILocation(line: 1818, column: 40, scope: !3393, atomGroup: 1, atomRank: 3)
!3400 = !DILocation(line: 1818, column: 40, scope: !3393, atomGroup: 1, atomRank: 2)
!3401 = !DILocation(line: 1821, column: 13, scope: !3402, atomGroup: 2, atomRank: 2)
!3402 = distinct !DILexicalBlock(scope: !3393, file: !2, line: 1821, column: 9)
!3403 = !DILocation(line: 1821, column: 13, scope: !3402, atomGroup: 2, atomRank: 1)
!3404 = !DILocation(line: 1822, column: 18, scope: !3405, atomGroup: 3, atomRank: 2)
!3405 = distinct !DILexicalBlock(scope: !3402, file: !2, line: 1821, column: 19)
!3406 = !DILocation(line: 1823, column: 9, scope: !3405, atomGroup: 4, atomRank: 1)
!3407 = !DILocation(line: 1842, column: 26, scope: !3408)
!3408 = distinct !DILexicalBlock(scope: !3405, file: !2, line: 1842, column: 13)
!3409 = !DILocation(line: 1842, column: 34, scope: !3408, atomGroup: 6, atomRank: 2)
!3410 = !DILocation(line: 1842, column: 34, scope: !3408, atomGroup: 6, atomRank: 1)
!3411 = !DILocation(line: 1848, column: 34, scope: !3412, atomGroup: 10, atomRank: 2)
!3412 = distinct !DILexicalBlock(scope: !3405, file: !2, line: 1848, column: 13)
!3413 = !DILocation(line: 0, scope: !3405)
!3414 = !DILocation(line: 1854, column: 1, scope: !3393, atomGroup: 14, atomRank: 1)
!3415 = distinct !DISubprogram(name: "BtlCtrl_CanAct", scope: !2, file: !2, line: 1858, type: !284, scopeLine: 1858, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3416, keyInstructions: true)
!3416 = !{!3417, !3418, !3419}
!3417 = !DILocalVariable(name: "player", arg: 1, scope: !3415, file: !2, line: 1858, type: !22)
!3418 = !DILocalVariable(name: "chr", scope: !3415, file: !2, line: 1859, type: !95)
!3419 = !DILocalVariable(name: "action", scope: !3415, file: !2, line: 1860, type: !22)
!3420 = !DILocation(line: 0, scope: !3415)
!3421 = !DILocation(line: 1859, column: 40, scope: !3415, atomGroup: 1, atomRank: 3)
!3422 = !DILocation(line: 1859, column: 40, scope: !3415, atomGroup: 1, atomRank: 2)
!3423 = !DILocation(line: 1862, column: 13, scope: !3424, atomGroup: 2, atomRank: 2)
!3424 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1862, column: 9)
!3425 = !DILocation(line: 1862, column: 13, scope: !3424, atomGroup: 2, atomRank: 1)
!3426 = !DILocation(line: 1865, column: 9, scope: !3427)
!3427 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1865, column: 9)
!3428 = !DILocation(line: 1865, column: 9, scope: !3427, atomGroup: 4, atomRank: 2)
!3429 = !DILocation(line: 1865, column: 9, scope: !3427, atomGroup: 4, atomRank: 1)
!3430 = !DILocation(line: 1868, column: 14, scope: !3431)
!3431 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1868, column: 9)
!3432 = !DILocation(line: 1868, column: 24, scope: !3431, atomGroup: 6, atomRank: 2)
!3433 = !DILocation(line: 1868, column: 24, scope: !3431, atomGroup: 6, atomRank: 1)
!3434 = !DILocation(line: 1871, column: 14, scope: !3435)
!3435 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1871, column: 9)
!3436 = !DILocation(line: 1871, column: 22, scope: !3435, atomGroup: 8, atomRank: 2)
!3437 = !DILocation(line: 1871, column: 22, scope: !3435, atomGroup: 8, atomRank: 1)
!3438 = !DILocation(line: 1874, column: 9, scope: !3439)
!3439 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1874, column: 9)
!3440 = !DILocation(line: 1874, column: 9, scope: !3439, atomGroup: 10, atomRank: 2)
!3441 = !DILocation(line: 1874, column: 9, scope: !3439, atomGroup: 10, atomRank: 1)
!3442 = !DILocation(line: 1877, column: 9, scope: !3443)
!3443 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1877, column: 9)
!3444 = !DILocation(line: 1877, column: 9, scope: !3443, atomGroup: 12, atomRank: 2)
!3445 = !DILocation(line: 1877, column: 9, scope: !3443, atomGroup: 12, atomRank: 1)
!3446 = !DILocation(line: 1880, column: 14, scope: !3415, atomGroup: 14, atomRank: 2)
!3447 = !DILocation(line: 1881, column: 5, scope: !3415, atomGroup: 15, atomRank: 1)
!3448 = !DILocation(line: 1888, column: 13, scope: !3449)
!3449 = distinct !DILexicalBlock(scope: !3450, file: !2, line: 1888, column: 13)
!3450 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1881, column: 21)
!3451 = !DILocation(line: 1888, column: 13, scope: !3449, atomGroup: 17, atomRank: 2)
!3452 = !DILocation(line: 1888, column: 13, scope: !3449, atomGroup: 17, atomRank: 1)
!3453 = !DILocation(line: 1889, column: 13, scope: !3454, atomGroup: 18, atomRank: 1)
!3454 = distinct !DILexicalBlock(scope: !3449, file: !2, line: 1888, column: 34)
!3455 = !DILocation(line: 1898, column: 1, scope: !3415, atomGroup: 22, atomRank: 1)
!3456 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !2, file: !2, line: 25, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3457 = distinct !DISubprogram(name: "BtlChange_IsPendingType0", scope: !2, file: !2, line: 1901, type: !284, scopeLine: 1901, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3458, keyInstructions: true)
!3458 = !{!3459, !3460}
!3459 = !DILocalVariable(name: "player", arg: 1, scope: !3457, file: !2, line: 1901, type: !22)
!3460 = !DILocalVariable(name: "q", scope: !3457, file: !2, line: 1902, type: !3461)
!3461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3462, size: 32)
!3462 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBChangeQueue", file: !97, line: 218, baseType: !3463)
!3463 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBChangeQueue", file: !97, line: 213, size: 2432, elements: !3464)
!3464 = !{!3465, !3469, !3480, !3481}
!3465 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3463, file: !97, line: 214, baseType: !3466, size: 2304)
!3466 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 2304, elements: !3467)
!3467 = !{!3468}
!3468 = !DISubrange(count: 288)
!3469 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !3463, file: !97, line: 215, baseType: !3470, size: 32, offset: 2304)
!3470 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3471, size: 32)
!3471 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBChange", file: !97, line: 211, baseType: !3472)
!3472 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBChange", file: !97, line: 207, size: 288, elements: !3473)
!3473 = !{!3474, !3475, !3476}
!3474 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !3472, file: !97, line: 208, baseType: !22, size: 32)
!3475 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3472, file: !97, line: 209, baseType: !22, size: 32, offset: 32)
!3476 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !3472, file: !97, line: 210, baseType: !3477, size: 224, offset: 64)
!3477 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 224, elements: !3478)
!3478 = !{!3479}
!3479 = !DISubrange(count: 7)
!3480 = !DIDerivedType(tag: DW_TAG_member, name: "unk124", scope: !3463, file: !97, line: 216, baseType: !383, size: 64, offset: 2336)
!3481 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !3463, file: !97, line: 217, baseType: !22, size: 32, offset: 2400)
!3482 = !DILocation(line: 0, scope: !3457)
!3483 = !DILocation(line: 1904, column: 9, scope: !3484)
!3484 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1904, column: 9)
!3485 = !DILocation(line: 1904, column: 19, scope: !3484, atomGroup: 1, atomRank: 2)
!3486 = !DILocation(line: 1904, column: 19, scope: !3484, atomGroup: 1, atomRank: 1)
!3487 = !DILocation(line: 1908, column: 12, scope: !3488)
!3488 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1908, column: 9)
!3489 = !DILocation(line: 1908, column: 16, scope: !3488, atomGroup: 4, atomRank: 2)
!3490 = !DILocation(line: 1908, column: 16, scope: !3488, atomGroup: 4, atomRank: 1)
!3491 = !DILocation(line: 1911, column: 17, scope: !3492)
!3492 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1911, column: 9)
!3493 = !DILocation(line: 1911, column: 22, scope: !3492, atomGroup: 6, atomRank: 2)
!3494 = !DILocation(line: 1911, column: 22, scope: !3492, atomGroup: 6, atomRank: 1)
!3495 = !DILocation(line: 1914, column: 17, scope: !3496)
!3496 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1914, column: 9)
!3497 = !DILocation(line: 1914, column: 24, scope: !3496, atomGroup: 8, atomRank: 2)
!3498 = !DILocation(line: 1914, column: 24, scope: !3496, atomGroup: 8, atomRank: 1)
!3499 = !DILocation(line: 1917, column: 15, scope: !3457)
!3500 = !DILocation(line: 1917, column: 21, scope: !3457, atomGroup: 10, atomRank: 3)
!3501 = !DILocation(line: 1917, column: 21, scope: !3457, atomGroup: 10, atomRank: 2)
!3502 = !DILocation(line: 1917, column: 5, scope: !3457, atomGroup: 10, atomRank: 1)
!3503 = !DILocation(line: 1918, column: 1, scope: !3457, atomGroup: 11, atomRank: 1)
!3504 = distinct !DISubprogram(name: "BtlChange_IsPendingType1", scope: !2, file: !2, line: 1921, type: !284, scopeLine: 1921, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3505, keyInstructions: true)
!3505 = !{!3506, !3507, !3508}
!3506 = !DILocalVariable(name: "player", arg: 1, scope: !3504, file: !2, line: 1921, type: !22)
!3507 = !DILocalVariable(name: "q", scope: !3504, file: !2, line: 1922, type: !3461)
!3508 = !DILocalVariable(name: "type", scope: !3504, file: !2, line: 1923, type: !22)
!3509 = !DILocation(line: 0, scope: !3504)
!3510 = !DILocation(line: 1925, column: 9, scope: !3511)
!3511 = distinct !DILexicalBlock(scope: !3504, file: !2, line: 1925, column: 9)
!3512 = !DILocation(line: 1925, column: 19, scope: !3511, atomGroup: 1, atomRank: 2)
!3513 = !DILocation(line: 1925, column: 19, scope: !3511, atomGroup: 1, atomRank: 1)
!3514 = !DILocation(line: 1929, column: 12, scope: !3515)
!3515 = distinct !DILexicalBlock(scope: !3504, file: !2, line: 1929, column: 9)
!3516 = !DILocation(line: 1929, column: 16, scope: !3515, atomGroup: 4, atomRank: 2)
!3517 = !DILocation(line: 1929, column: 16, scope: !3515, atomGroup: 4, atomRank: 1)
!3518 = !DILocation(line: 1932, column: 20, scope: !3504)
!3519 = !DILocation(line: 1932, column: 20, scope: !3504, atomGroup: 6, atomRank: 2)
!3520 = !DILocation(line: 1933, column: 14, scope: !3521, atomGroup: 7, atomRank: 2)
!3521 = distinct !DILexicalBlock(scope: !3504, file: !2, line: 1933, column: 9)
!3522 = !DILocation(line: 1933, column: 14, scope: !3521, atomGroup: 7, atomRank: 1)
!3523 = !DILocation(line: 1936, column: 17, scope: !3524)
!3524 = distinct !DILexicalBlock(scope: !3504, file: !2, line: 1936, column: 9)
!3525 = !DILocation(line: 1936, column: 24, scope: !3524, atomGroup: 9, atomRank: 2)
!3526 = !DILocation(line: 1936, column: 24, scope: !3524, atomGroup: 9, atomRank: 1)
!3527 = !DILocation(line: 1939, column: 15, scope: !3504)
!3528 = !DILocation(line: 1939, column: 21, scope: !3504, atomGroup: 11, atomRank: 3)
!3529 = !DILocation(line: 1939, column: 21, scope: !3504, atomGroup: 11, atomRank: 2)
!3530 = !DILocation(line: 1939, column: 5, scope: !3504, atomGroup: 11, atomRank: 1)
!3531 = !DILocation(line: 1940, column: 1, scope: !3504, atomGroup: 12, atomRank: 1)
!3532 = distinct !DISubprogram(name: "BtlChange_GetArgs", scope: !2, file: !2, line: 1943, type: !3533, scopeLine: 1943, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3535, keyInstructions: true)
!3533 = !DISubroutineType(types: !3534)
!3534 = !{null, !492, !492, !492, !492, !492, !492, !492}
!3535 = !{!3536, !3537, !3538, !3539, !3540, !3541, !3542, !3543}
!3536 = !DILocalVariable(name: "a", arg: 1, scope: !3532, file: !2, line: 1943, type: !492)
!3537 = !DILocalVariable(name: "b", arg: 2, scope: !3532, file: !2, line: 1943, type: !492)
!3538 = !DILocalVariable(name: "c", arg: 3, scope: !3532, file: !2, line: 1943, type: !492)
!3539 = !DILocalVariable(name: "d", arg: 4, scope: !3532, file: !2, line: 1943, type: !492)
!3540 = !DILocalVariable(name: "e", arg: 5, scope: !3532, file: !2, line: 1943, type: !492)
!3541 = !DILocalVariable(name: "f", arg: 6, scope: !3532, file: !2, line: 1943, type: !492)
!3542 = !DILocalVariable(name: "g", arg: 7, scope: !3532, file: !2, line: 1943, type: !492)
!3543 = !DILocalVariable(name: "q", scope: !3532, file: !2, line: 1944, type: !3461)
!3544 = !DILocation(line: 0, scope: !3532)
!3545 = !DILocation(line: 1944, column: 47, scope: !3532)
!3546 = !DILocation(line: 1946, column: 12, scope: !3547)
!3547 = distinct !DILexicalBlock(scope: !3532, file: !2, line: 1946, column: 9)
!3548 = !DILocation(line: 1946, column: 16, scope: !3547, atomGroup: 2, atomRank: 2)
!3549 = !DILocation(line: 1946, column: 16, scope: !3547, atomGroup: 2, atomRank: 1)
!3550 = !DILocation(line: 1949, column: 11, scope: !3551, atomGroup: 4, atomRank: 2)
!3551 = distinct !DILexicalBlock(scope: !3532, file: !2, line: 1949, column: 9)
!3552 = !DILocation(line: 1949, column: 11, scope: !3551, atomGroup: 4, atomRank: 1)
!3553 = !DILocation(line: 1950, column: 22, scope: !3554)
!3554 = distinct !DILexicalBlock(scope: !3551, file: !2, line: 1949, column: 17)
!3555 = !DILocation(line: 1950, column: 14, scope: !3554, atomGroup: 5, atomRank: 2)
!3556 = !DILocation(line: 1950, column: 12, scope: !3554, atomGroup: 5, atomRank: 1)
!3557 = !DILocation(line: 1951, column: 5, scope: !3554)
!3558 = !DILocation(line: 1952, column: 11, scope: !3559, atomGroup: 6, atomRank: 2)
!3559 = distinct !DILexicalBlock(scope: !3532, file: !2, line: 1952, column: 9)
!3560 = !DILocation(line: 1952, column: 11, scope: !3559, atomGroup: 6, atomRank: 1)
!3561 = !DILocation(line: 1953, column: 17, scope: !3562)
!3562 = distinct !DILexicalBlock(scope: !3559, file: !2, line: 1952, column: 17)
!3563 = !DILocation(line: 1953, column: 14, scope: !3562)
!3564 = !DILocation(line: 1953, column: 14, scope: !3562, atomGroup: 7, atomRank: 2)
!3565 = !DILocation(line: 1953, column: 12, scope: !3562, atomGroup: 7, atomRank: 1)
!3566 = !DILocation(line: 1954, column: 5, scope: !3562)
!3567 = !DILocation(line: 1955, column: 11, scope: !3568, atomGroup: 8, atomRank: 2)
!3568 = distinct !DILexicalBlock(scope: !3532, file: !2, line: 1955, column: 9)
!3569 = !DILocation(line: 1955, column: 11, scope: !3568, atomGroup: 8, atomRank: 1)
!3570 = !DILocation(line: 1956, column: 17, scope: !3571)
!3571 = distinct !DILexicalBlock(scope: !3568, file: !2, line: 1955, column: 17)
!3572 = !DILocation(line: 1956, column: 14, scope: !3571)
!3573 = !DILocation(line: 1956, column: 14, scope: !3571, atomGroup: 9, atomRank: 2)
!3574 = !DILocation(line: 1956, column: 12, scope: !3571, atomGroup: 9, atomRank: 1)
!3575 = !DILocation(line: 1957, column: 5, scope: !3571)
!3576 = !DILocation(line: 1958, column: 11, scope: !3577, atomGroup: 10, atomRank: 2)
!3577 = distinct !DILexicalBlock(scope: !3532, file: !2, line: 1958, column: 9)
!3578 = !DILocation(line: 1958, column: 11, scope: !3577, atomGroup: 10, atomRank: 1)
!3579 = !DILocation(line: 1959, column: 17, scope: !3580)
!3580 = distinct !DILexicalBlock(scope: !3577, file: !2, line: 1958, column: 17)
!3581 = !DILocation(line: 1959, column: 14, scope: !3580)
!3582 = !DILocation(line: 1959, column: 14, scope: !3580, atomGroup: 11, atomRank: 2)
!3583 = !DILocation(line: 1959, column: 12, scope: !3580, atomGroup: 11, atomRank: 1)
!3584 = !DILocation(line: 1960, column: 5, scope: !3580)
!3585 = !DILocation(line: 1961, column: 11, scope: !3586, atomGroup: 12, atomRank: 2)
!3586 = distinct !DILexicalBlock(scope: !3532, file: !2, line: 1961, column: 9)
!3587 = !DILocation(line: 1961, column: 11, scope: !3586, atomGroup: 12, atomRank: 1)
!3588 = !DILocation(line: 1962, column: 17, scope: !3589)
!3589 = distinct !DILexicalBlock(scope: !3586, file: !2, line: 1961, column: 17)
!3590 = !DILocation(line: 1962, column: 14, scope: !3589)
!3591 = !DILocation(line: 1962, column: 14, scope: !3589, atomGroup: 13, atomRank: 2)
!3592 = !DILocation(line: 1962, column: 12, scope: !3589, atomGroup: 13, atomRank: 1)
!3593 = !DILocation(line: 1963, column: 5, scope: !3589)
!3594 = !DILocation(line: 1964, column: 11, scope: !3595, atomGroup: 14, atomRank: 2)
!3595 = distinct !DILexicalBlock(scope: !3532, file: !2, line: 1964, column: 9)
!3596 = !DILocation(line: 1964, column: 11, scope: !3595, atomGroup: 14, atomRank: 1)
!3597 = !DILocation(line: 1965, column: 17, scope: !3598)
!3598 = distinct !DILexicalBlock(scope: !3595, file: !2, line: 1964, column: 17)
!3599 = !DILocation(line: 1965, column: 14, scope: !3598)
!3600 = !DILocation(line: 1965, column: 14, scope: !3598, atomGroup: 15, atomRank: 2)
!3601 = !DILocation(line: 1965, column: 12, scope: !3598, atomGroup: 15, atomRank: 1)
!3602 = !DILocation(line: 1966, column: 5, scope: !3598)
!3603 = !DILocation(line: 1967, column: 11, scope: !3604, atomGroup: 16, atomRank: 2)
!3604 = distinct !DILexicalBlock(scope: !3532, file: !2, line: 1967, column: 9)
!3605 = !DILocation(line: 1967, column: 11, scope: !3604, atomGroup: 16, atomRank: 1)
!3606 = !DILocation(line: 1968, column: 17, scope: !3607)
!3607 = distinct !DILexicalBlock(scope: !3604, file: !2, line: 1967, column: 17)
!3608 = !DILocation(line: 1968, column: 14, scope: !3607)
!3609 = !DILocation(line: 1968, column: 14, scope: !3607, atomGroup: 17, atomRank: 2)
!3610 = !DILocation(line: 1968, column: 12, scope: !3607, atomGroup: 17, atomRank: 1)
!3611 = !DILocation(line: 1969, column: 5, scope: !3607)
!3612 = !DILocation(line: 1970, column: 1, scope: !3532, atomGroup: 18, atomRank: 1)
!3613 = distinct !DISubprogram(name: "BtlChange_NotifyTaken", scope: !2, file: !2, line: 1973, type: !3614, scopeLine: 1973, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, keyInstructions: true)
!3614 = !DISubroutineType(types: !3615)
!3615 = !{null}
!3616 = !DILocation(line: 1974, column: 5, scope: !3613)
!3617 = !DILocation(line: 1975, column: 1, scope: !3613, atomGroup: 1, atomRank: 1)
!3618 = !DISubprogram(name: "BtlChange_SetTaken", scope: !2, file: !2, line: 55, type: !3614, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3619 = distinct !DISubprogram(name: "BtlChange_NotifyLoaded", scope: !2, file: !2, line: 1978, type: !3614, scopeLine: 1978, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, keyInstructions: true)
!3620 = !DILocation(line: 1979, column: 5, scope: !3619)
!3621 = !DILocation(line: 1980, column: 1, scope: !3619, atomGroup: 1, atomRank: 1)
!3622 = !DISubprogram(name: "BtlChange_SetLoaded", scope: !2, file: !2, line: 56, type: !3614, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3623 = distinct !DISubprogram(name: "BtlChange_IsReady", scope: !2, file: !2, line: 1983, type: !2009, scopeLine: 1983, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3624, keyInstructions: true)
!3624 = !{!3625}
!3625 = !DILocalVariable(name: "q", scope: !3623, file: !2, line: 1984, type: !3461)
!3626 = !DILocation(line: 1984, column: 47, scope: !3623)
!3627 = !DILocation(line: 0, scope: !3623)
!3628 = !DILocation(line: 1986, column: 12, scope: !3629)
!3629 = distinct !DILexicalBlock(scope: !3623, file: !2, line: 1986, column: 9)
!3630 = !DILocation(line: 1986, column: 16, scope: !3629, atomGroup: 2, atomRank: 2)
!3631 = !DILocation(line: 1986, column: 16, scope: !3629, atomGroup: 2, atomRank: 1)
!3632 = !DILocation(line: 1989, column: 9, scope: !3633)
!3633 = distinct !DILexicalBlock(scope: !3623, file: !2, line: 1989, column: 9)
!3634 = !DILocation(line: 1989, column: 27, scope: !3633)
!3635 = !DILocation(line: 1989, column: 33, scope: !3633)
!3636 = !DILocation(line: 1989, column: 33, scope: !3633, atomGroup: 4, atomRank: 2)
!3637 = !DILocation(line: 1989, column: 33, scope: !3633, atomGroup: 4, atomRank: 1)
!3638 = !DILocation(line: 1992, column: 15, scope: !3623)
!3639 = !DILocation(line: 1992, column: 21, scope: !3623, atomGroup: 6, atomRank: 3)
!3640 = !DILocation(line: 1992, column: 21, scope: !3623, atomGroup: 6, atomRank: 2)
!3641 = !DILocation(line: 1992, column: 5, scope: !3623, atomGroup: 6, atomRank: 1)
!3642 = !DILocation(line: 1993, column: 1, scope: !3623, atomGroup: 7, atomRank: 1)
!3643 = !DISubprogram(name: "Battle_GetWork", scope: !2, file: !2, line: 59, type: !3644, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3644 = !DISubroutineType(types: !3645)
!3645 = !{!3646}
!3646 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3647, size: 64)
!3647 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiBWork", file: !97, line: 239, baseType: !3648)
!3648 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiBWork", file: !97, line: 236, size: 53184, elements: !3649)
!3649 = !{!3650, !3654}
!3650 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3648, file: !97, line: 237, baseType: !3651, size: 53120)
!3651 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 53120, elements: !3652)
!3652 = !{!3653}
!3653 = !DISubrange(count: 6640)
!3654 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3648, file: !97, line: 238, baseType: !569, size: 64, offset: 53120)
!3655 = distinct !DISubprogram(name: "BtlCtrl_AttachPartner", scope: !2, file: !2, line: 1996, type: !2908, scopeLine: 1996, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3656, keyInstructions: true)
!3656 = !{!3657, !3658, !3659, !3660}
!3657 = !DILocalVariable(name: "player", arg: 1, scope: !3655, file: !2, line: 1996, type: !22)
!3658 = !DILocalVariable(name: "slot", arg: 2, scope: !3655, file: !2, line: 1996, type: !22)
!3659 = !DILocalVariable(name: "objId", arg: 3, scope: !3655, file: !2, line: 1996, type: !22)
!3660 = !DILocalVariable(name: "chr", scope: !3655, file: !2, line: 1997, type: !95)
!3661 = !DILocation(line: 0, scope: !3655)
!3662 = !DILocation(line: 1997, column: 40, scope: !3655, atomGroup: 1, atomRank: 3)
!3663 = !DILocation(line: 1997, column: 40, scope: !3655, atomGroup: 1, atomRank: 2)
!3664 = !DILocation(line: 1999, column: 13, scope: !3665, atomGroup: 2, atomRank: 2)
!3665 = distinct !DILexicalBlock(scope: !3655, file: !2, line: 1999, column: 9)
!3666 = !DILocation(line: 1999, column: 13, scope: !3665, atomGroup: 2, atomRank: 1)
!3667 = !DILocation(line: 2000, column: 9, scope: !3668)
!3668 = distinct !DILexicalBlock(scope: !3665, file: !2, line: 1999, column: 19)
!3669 = !DILocation(line: 2001, column: 5, scope: !3668)
!3670 = !DILocation(line: 2002, column: 1, scope: !3655, atomGroup: 3, atomRank: 1)
!3671 = !DISubprogram(name: "BtlPartner_Attach", scope: !2, file: !2, line: 57, type: !3672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3672 = !DISubroutineType(types: !3673)
!3673 = !{null, !225, !22, !22}
!3674 = distinct !DISubprogram(name: "BtlCharApi_GetButtonIcon", scope: !2, file: !2, line: 2007, type: !2103, scopeLine: 2007, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3675, keyInstructions: true)
!3675 = !{!3676, !3677, !3678}
!3676 = !DILocalVariable(name: "chr", arg: 1, scope: !3674, file: !2, line: 2007, type: !225)
!3677 = !DILocalVariable(name: "bit", arg: 2, scope: !3674, file: !2, line: 2007, type: !39)
!3678 = !DILocalVariable(name: "mask", scope: !3674, file: !2, line: 2008, type: !3679)
!3679 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 32)
!3680 = !DILocation(line: 0, scope: !3674)
!3681 = !DILocation(line: 2010, column: 5, scope: !3674, atomGroup: 1, atomRank: 1)
!3682 = !DILocation(line: 2020, column: 17, scope: !3674)
!3683 = !DILocation(line: 2020, column: 12, scope: !3674, atomGroup: 6, atomRank: 2)
!3684 = !DILocation(line: 2021, column: 10, scope: !3674, atomGroup: 7, atomRank: 2)
!3685 = !DILocation(line: 2022, column: 13, scope: !3674, atomGroup: 8, atomRank: 2)
!3686 = !DILocation(line: 2022, column: 5, scope: !3674, atomGroup: 8, atomRank: 1)
!3687 = !DILocation(line: 2033, column: 1, scope: !3674, atomGroup: 14, atomRank: 1)
!3688 = distinct !DISubprogram(name: "BtlSide_GetHp", scope: !2, file: !2, line: 2036, type: !284, scopeLine: 2036, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3689, keyInstructions: true)
!3689 = !{!3690, !3691}
!3690 = !DILocalVariable(name: "side", arg: 1, scope: !3688, file: !2, line: 2036, type: !22)
!3691 = !DILocalVariable(name: "chr", scope: !3688, file: !2, line: 2037, type: !95)
!3692 = !DILocation(line: 0, scope: !3688)
!3693 = !DILocation(line: 2037, column: 40, scope: !3688, atomGroup: 1, atomRank: 3)
!3694 = !DILocation(line: 2037, column: 40, scope: !3688, atomGroup: 1, atomRank: 2)
!3695 = !DILocation(line: 2039, column: 13, scope: !3696, atomGroup: 2, atomRank: 2)
!3696 = distinct !DILexicalBlock(scope: !3688, file: !2, line: 2039, column: 9)
!3697 = !DILocation(line: 2039, column: 13, scope: !3696, atomGroup: 2, atomRank: 1)
!3698 = !DILocation(line: 2040, column: 16, scope: !3699)
!3699 = distinct !DILexicalBlock(scope: !3696, file: !2, line: 2039, column: 19)
!3700 = !DILocation(line: 2040, column: 47, scope: !3699, atomGroup: 3, atomRank: 2)
!3701 = !DILocation(line: 2040, column: 9, scope: !3699, atomGroup: 3, atomRank: 1)
!3702 = !DILocation(line: 2043, column: 1, scope: !3688, atomGroup: 5, atomRank: 1)
!3703 = !DISubprogram(name: "BtlChar_FindBySide", scope: !2, file: !2, line: 17, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3704 = distinct !DISubprogram(name: "BtlSide_GetKi", scope: !2, file: !2, line: 2046, type: !284, scopeLine: 2046, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3705, keyInstructions: true)
!3705 = !{!3706, !3707}
!3706 = !DILocalVariable(name: "side", arg: 1, scope: !3704, file: !2, line: 2046, type: !22)
!3707 = !DILocalVariable(name: "chr", scope: !3704, file: !2, line: 2047, type: !95)
!3708 = !DILocation(line: 0, scope: !3704)
!3709 = !DILocation(line: 2047, column: 40, scope: !3704, atomGroup: 1, atomRank: 3)
!3710 = !DILocation(line: 2047, column: 40, scope: !3704, atomGroup: 1, atomRank: 2)
!3711 = !DILocation(line: 2049, column: 13, scope: !3712, atomGroup: 2, atomRank: 2)
!3712 = distinct !DILexicalBlock(scope: !3704, file: !2, line: 2049, column: 9)
!3713 = !DILocation(line: 2049, column: 13, scope: !3712, atomGroup: 2, atomRank: 1)
!3714 = !DILocation(line: 2050, column: 16, scope: !3715)
!3715 = distinct !DILexicalBlock(scope: !3712, file: !2, line: 2049, column: 19)
!3716 = !DILocation(line: 2050, column: 47, scope: !3715)
!3717 = !DILocation(line: 2050, column: 47, scope: !3715, atomGroup: 3, atomRank: 2)
!3718 = !DILocation(line: 2050, column: 9, scope: !3715, atomGroup: 3, atomRank: 1)
!3719 = !DILocation(line: 2053, column: 1, scope: !3704, atomGroup: 5, atomRank: 1)
!3720 = distinct !DISubprogram(name: "BtlSide_GetBlastMax", scope: !2, file: !2, line: 2066, type: !284, scopeLine: 2066, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3721, keyInstructions: true)
!3721 = !{!3722, !3723}
!3722 = !DILocalVariable(name: "side", arg: 1, scope: !3720, file: !2, line: 2066, type: !22)
!3723 = !DILocalVariable(name: "chr", scope: !3720, file: !2, line: 2067, type: !95)
!3724 = !DILocation(line: 0, scope: !3720)
!3725 = !DILocation(line: 2067, column: 40, scope: !3720, atomGroup: 1, atomRank: 3)
!3726 = !DILocation(line: 2067, column: 40, scope: !3720, atomGroup: 1, atomRank: 2)
!3727 = !DILocation(line: 2069, column: 13, scope: !3728, atomGroup: 2, atomRank: 2)
!3728 = distinct !DILexicalBlock(scope: !3720, file: !2, line: 2069, column: 9)
!3729 = !DILocation(line: 2069, column: 13, scope: !3728, atomGroup: 2, atomRank: 1)
!3730 = !DILocation(line: 2070, column: 16, scope: !3731)
!3731 = distinct !DILexicalBlock(scope: !3728, file: !2, line: 2069, column: 19)
!3732 = !DILocation(line: 2070, column: 47, scope: !3731)
!3733 = !DILocation(line: 2070, column: 47, scope: !3731, atomGroup: 3, atomRank: 2)
!3734 = !DILocation(line: 2070, column: 9, scope: !3731, atomGroup: 3, atomRank: 1)
!3735 = !DILocation(line: 2073, column: 1, scope: !3720, atomGroup: 5, atomRank: 1)
!3736 = distinct !DISubprogram(name: "BtlSide_GetMaxPower", scope: !2, file: !2, line: 2076, type: !284, scopeLine: 2076, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3737, keyInstructions: true)
!3737 = !{!3738, !3739}
!3738 = !DILocalVariable(name: "side", arg: 1, scope: !3736, file: !2, line: 2076, type: !22)
!3739 = !DILocalVariable(name: "chr", scope: !3736, file: !2, line: 2077, type: !95)
!3740 = !DILocation(line: 0, scope: !3736)
!3741 = !DILocation(line: 2077, column: 40, scope: !3736, atomGroup: 1, atomRank: 3)
!3742 = !DILocation(line: 2077, column: 40, scope: !3736, atomGroup: 1, atomRank: 2)
!3743 = !DILocation(line: 2079, column: 13, scope: !3744, atomGroup: 2, atomRank: 2)
!3744 = distinct !DILexicalBlock(scope: !3736, file: !2, line: 2079, column: 9)
!3745 = !DILocation(line: 2079, column: 13, scope: !3744, atomGroup: 2, atomRank: 1)
!3746 = !DILocation(line: 2080, column: 16, scope: !3747)
!3747 = distinct !DILexicalBlock(scope: !3744, file: !2, line: 2079, column: 19)
!3748 = !DILocation(line: 2080, column: 47, scope: !3747)
!3749 = !DILocation(line: 2080, column: 47, scope: !3747, atomGroup: 3, atomRank: 2)
!3750 = !DILocation(line: 2080, column: 9, scope: !3747, atomGroup: 3, atomRank: 1)
!3751 = !DILocation(line: 2083, column: 1, scope: !3736, atomGroup: 5, atomRank: 1)
!3752 = distinct !DISubprogram(name: "BtlSide_GetSwitchGauge", scope: !2, file: !2, line: 2086, type: !284, scopeLine: 2086, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3753, keyInstructions: true)
!3753 = !{!3754, !3755}
!3754 = !DILocalVariable(name: "side", arg: 1, scope: !3752, file: !2, line: 2086, type: !22)
!3755 = !DILocalVariable(name: "chr", scope: !3752, file: !2, line: 2087, type: !95)
!3756 = !DILocation(line: 0, scope: !3752)
!3757 = !DILocation(line: 2087, column: 40, scope: !3752, atomGroup: 1, atomRank: 3)
!3758 = !DILocation(line: 2087, column: 40, scope: !3752, atomGroup: 1, atomRank: 2)
!3759 = !DILocation(line: 2089, column: 13, scope: !3760, atomGroup: 2, atomRank: 2)
!3760 = distinct !DILexicalBlock(scope: !3752, file: !2, line: 2089, column: 9)
!3761 = !DILocation(line: 2089, column: 13, scope: !3760, atomGroup: 2, atomRank: 1)
!3762 = !DILocation(line: 2090, column: 21, scope: !3763)
!3763 = distinct !DILexicalBlock(scope: !3760, file: !2, line: 2089, column: 19)
!3764 = !DILocation(line: 2090, column: 21, scope: !3763, atomGroup: 3, atomRank: 2)
!3765 = !DILocation(line: 2090, column: 9, scope: !3763, atomGroup: 3, atomRank: 1)
!3766 = !DILocation(line: 2093, column: 1, scope: !3752, atomGroup: 5, atomRank: 1)
!3767 = distinct !DISubprogram(name: "BtlSide_GetActiveMember", scope: !2, file: !2, line: 2096, type: !284, scopeLine: 2096, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3768, keyInstructions: true)
!3768 = !{!3769, !3770}
!3769 = !DILocalVariable(name: "side", arg: 1, scope: !3767, file: !2, line: 2096, type: !22)
!3770 = !DILocalVariable(name: "chr", scope: !3767, file: !2, line: 2097, type: !95)
!3771 = !DILocation(line: 0, scope: !3767)
!3772 = !DILocation(line: 2097, column: 40, scope: !3767, atomGroup: 1, atomRank: 3)
!3773 = !DILocation(line: 2097, column: 40, scope: !3767, atomGroup: 1, atomRank: 2)
!3774 = !DILocation(line: 2099, column: 13, scope: !3775, atomGroup: 2, atomRank: 2)
!3775 = distinct !DILexicalBlock(scope: !3767, file: !2, line: 2099, column: 9)
!3776 = !DILocation(line: 2099, column: 13, scope: !3775, atomGroup: 2, atomRank: 1)
!3777 = !DILocation(line: 2102, column: 12, scope: !3767, atomGroup: 4, atomRank: 2)
!3778 = !DILocation(line: 2102, column: 5, scope: !3767, atomGroup: 4, atomRank: 1)
!3779 = !DILocation(line: 2103, column: 1, scope: !3767, atomGroup: 5, atomRank: 1)
!3780 = distinct !DISubprogram(name: "BtlSide_GetSwitchTarget", scope: !2, file: !2, line: 2106, type: !284, scopeLine: 2106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3781, keyInstructions: true)
!3781 = !{!3782, !3783}
!3782 = !DILocalVariable(name: "side", arg: 1, scope: !3780, file: !2, line: 2106, type: !22)
!3783 = !DILocalVariable(name: "chr", scope: !3780, file: !2, line: 2107, type: !95)
!3784 = !DILocation(line: 0, scope: !3780)
!3785 = !DILocation(line: 2107, column: 40, scope: !3780, atomGroup: 1, atomRank: 3)
!3786 = !DILocation(line: 2107, column: 40, scope: !3780, atomGroup: 1, atomRank: 2)
!3787 = !DILocation(line: 2109, column: 13, scope: !3788, atomGroup: 2, atomRank: 2)
!3788 = distinct !DILexicalBlock(scope: !3780, file: !2, line: 2109, column: 9)
!3789 = !DILocation(line: 2109, column: 13, scope: !3788, atomGroup: 2, atomRank: 1)
!3790 = !DILocation(line: 2112, column: 9, scope: !3791)
!3791 = distinct !DILexicalBlock(scope: !3780, file: !2, line: 2112, column: 9)
!3792 = !DILocation(line: 2112, column: 35, scope: !3791, atomGroup: 4, atomRank: 2)
!3793 = !DILocation(line: 2112, column: 35, scope: !3791, atomGroup: 4, atomRank: 1)
!3794 = !DILocation(line: 2115, column: 12, scope: !3780, atomGroup: 6, atomRank: 2)
!3795 = !DILocation(line: 2115, column: 5, scope: !3780, atomGroup: 6, atomRank: 1)
!3796 = !DILocation(line: 2116, column: 1, scope: !3780, atomGroup: 7, atomRank: 1)
!3797 = !DISubprogram(name: "BtlMember_CountAlive", scope: !2, file: !2, line: 40, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3798 = distinct !DISubprogram(name: "BtlSide_CountAlive", scope: !2, file: !2, line: 2119, type: !284, scopeLine: 2119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3799, keyInstructions: true)
!3799 = !{!3800, !3801}
!3800 = !DILocalVariable(name: "side", arg: 1, scope: !3798, file: !2, line: 2119, type: !22)
!3801 = !DILocalVariable(name: "chr", scope: !3798, file: !2, line: 2120, type: !95)
!3802 = !DILocation(line: 0, scope: !3798)
!3803 = !DILocation(line: 2120, column: 40, scope: !3798, atomGroup: 1, atomRank: 3)
!3804 = !DILocation(line: 2120, column: 40, scope: !3798, atomGroup: 1, atomRank: 2)
!3805 = !DILocation(line: 2122, column: 13, scope: !3806, atomGroup: 2, atomRank: 2)
!3806 = distinct !DILexicalBlock(scope: !3798, file: !2, line: 2122, column: 9)
!3807 = !DILocation(line: 2122, column: 13, scope: !3806, atomGroup: 2, atomRank: 1)
!3808 = !DILocation(line: 2125, column: 12, scope: !3798, atomGroup: 4, atomRank: 2)
!3809 = !DILocation(line: 2125, column: 5, scope: !3798, atomGroup: 4, atomRank: 1)
!3810 = !DILocation(line: 2126, column: 1, scope: !3798, atomGroup: 5, atomRank: 1)
!3811 = distinct !DISubprogram(name: "BtlSide_GetSwitchTargetHp", scope: !2, file: !2, line: 2129, type: !284, scopeLine: 2129, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3812, keyInstructions: true)
!3812 = !{!3813, !3814, !3815, !3819}
!3813 = !DILocalVariable(name: "side", arg: 1, scope: !3811, file: !2, line: 2129, type: !22)
!3814 = !DILocalVariable(name: "chr", scope: !3811, file: !2, line: 2130, type: !95)
!3815 = !DILocalVariable(name: "__r2l43", scope: !3816, file: !2, line: 2136, type: !22)
!3816 = distinct !DILexicalBlock(scope: !3817, file: !2, line: 2136, column: 17)
!3817 = distinct !DILexicalBlock(scope: !3818, file: !2, line: 2132, column: 19)
!3818 = distinct !DILexicalBlock(scope: !3811, file: !2, line: 2132, column: 9)
!3819 = !DILocalVariable(name: "__r2l44", scope: !3816, file: !2, line: 2136, type: !95)
!3820 = !DILocation(line: 0, scope: !3811)
!3821 = !DILocation(line: 2130, column: 40, scope: !3811, atomGroup: 1, atomRank: 3)
!3822 = !DILocation(line: 2130, column: 40, scope: !3811, atomGroup: 1, atomRank: 2)
!3823 = !DILocation(line: 2132, column: 13, scope: !3818, atomGroup: 2, atomRank: 2)
!3824 = !DILocation(line: 2132, column: 13, scope: !3818, atomGroup: 2, atomRank: 1)
!3825 = !DILocation(line: 2133, column: 13, scope: !3826)
!3826 = distinct !DILexicalBlock(scope: !3817, file: !2, line: 2133, column: 13)
!3827 = !DILocation(line: 2133, column: 39, scope: !3826, atomGroup: 3, atomRank: 2)
!3828 = !DILocation(line: 2133, column: 39, scope: !3826, atomGroup: 3, atomRank: 1)
!3829 = !DILocation(line: 2136, column: 42, scope: !3816, atomGroup: 6, atomRank: 2)
!3830 = !DILocation(line: 0, scope: !3816)
!3831 = !DILocation(line: 2136, column: 104, scope: !3816, atomGroup: 5, atomRank: 2)
!3832 = !DILocation(line: 2136, column: 146, scope: !3817, atomGroup: 5, atomRank: 2)
!3833 = !DILocation(line: 2136, column: 9, scope: !3817, atomGroup: 5, atomRank: 1)
!3834 = !DILocation(line: 2139, column: 1, scope: !3811, atomGroup: 9, atomRank: 1)
!3835 = distinct !DISubprogram(name: "BtlSide_GetSwitchTargetHpMax", scope: !2, file: !2, line: 2142, type: !284, scopeLine: 2142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3836, keyInstructions: true)
!3836 = !{!3837, !3838, !3839, !3843}
!3837 = !DILocalVariable(name: "side", arg: 1, scope: !3835, file: !2, line: 2142, type: !22)
!3838 = !DILocalVariable(name: "chr", scope: !3835, file: !2, line: 2143, type: !95)
!3839 = !DILocalVariable(name: "__r2l45", scope: !3840, file: !2, line: 2149, type: !22)
!3840 = distinct !DILexicalBlock(scope: !3841, file: !2, line: 2149, column: 17)
!3841 = distinct !DILexicalBlock(scope: !3842, file: !2, line: 2145, column: 19)
!3842 = distinct !DILexicalBlock(scope: !3835, file: !2, line: 2145, column: 9)
!3843 = !DILocalVariable(name: "__r2l46", scope: !3840, file: !2, line: 2149, type: !95)
!3844 = !DILocation(line: 0, scope: !3835)
!3845 = !DILocation(line: 2143, column: 40, scope: !3835, atomGroup: 1, atomRank: 3)
!3846 = !DILocation(line: 2143, column: 40, scope: !3835, atomGroup: 1, atomRank: 2)
!3847 = !DILocation(line: 2145, column: 13, scope: !3842, atomGroup: 2, atomRank: 2)
!3848 = !DILocation(line: 2145, column: 13, scope: !3842, atomGroup: 2, atomRank: 1)
!3849 = !DILocation(line: 2146, column: 13, scope: !3850)
!3850 = distinct !DILexicalBlock(scope: !3841, file: !2, line: 2146, column: 13)
!3851 = !DILocation(line: 2146, column: 39, scope: !3850, atomGroup: 3, atomRank: 2)
!3852 = !DILocation(line: 2146, column: 39, scope: !3850, atomGroup: 3, atomRank: 1)
!3853 = !DILocation(line: 2149, column: 42, scope: !3840, atomGroup: 6, atomRank: 2)
!3854 = !DILocation(line: 0, scope: !3840)
!3855 = !DILocation(line: 2149, column: 104, scope: !3840, atomGroup: 5, atomRank: 2)
!3856 = !DILocation(line: 2149, column: 146, scope: !3841)
!3857 = !DILocation(line: 2149, column: 146, scope: !3841, atomGroup: 5, atomRank: 2)
!3858 = !DILocation(line: 2149, column: 9, scope: !3841, atomGroup: 5, atomRank: 1)
!3859 = !DILocation(line: 2152, column: 1, scope: !3835, atomGroup: 9, atomRank: 1)
!3860 = distinct !DISubprogram(name: "BtlSide_GetParamUnk2C", scope: !2, file: !2, line: 2155, type: !284, scopeLine: 2155, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3861, keyInstructions: true)
!3861 = !{!3862, !3863}
!3862 = !DILocalVariable(name: "side", arg: 1, scope: !3860, file: !2, line: 2155, type: !22)
!3863 = !DILocalVariable(name: "chr", scope: !3860, file: !2, line: 2156, type: !95)
!3864 = !DILocation(line: 0, scope: !3860)
!3865 = !DILocation(line: 2156, column: 40, scope: !3860, atomGroup: 1, atomRank: 3)
!3866 = !DILocation(line: 2156, column: 40, scope: !3860, atomGroup: 1, atomRank: 2)
!3867 = !DILocation(line: 2158, column: 13, scope: !3868, atomGroup: 2, atomRank: 2)
!3868 = distinct !DILexicalBlock(scope: !3860, file: !2, line: 2158, column: 9)
!3869 = !DILocation(line: 2158, column: 13, scope: !3868, atomGroup: 2, atomRank: 1)
!3870 = !DILocation(line: 2159, column: 16, scope: !3871, atomGroup: 3, atomRank: 2)
!3871 = distinct !DILexicalBlock(scope: !3868, file: !2, line: 2158, column: 19)
!3872 = !DILocation(line: 2159, column: 9, scope: !3871, atomGroup: 3, atomRank: 1)
!3873 = !DILocation(line: 2162, column: 1, scope: !3860, atomGroup: 5, atomRank: 1)
!3874 = !DISubprogram(name: "BtlParam_GetGaugeB", scope: !2, file: !2, line: 88, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3875 = distinct !DISubprogram(name: "BtlSide_IsPoweredUp", scope: !2, file: !2, line: 2165, type: !284, scopeLine: 2165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3876, keyInstructions: true)
!3876 = !{!3877, !3878}
!3877 = !DILocalVariable(name: "side", arg: 1, scope: !3875, file: !2, line: 2165, type: !22)
!3878 = !DILocalVariable(name: "chr", scope: !3875, file: !2, line: 2166, type: !95)
!3879 = !DILocation(line: 0, scope: !3875)
!3880 = !DILocation(line: 2166, column: 40, scope: !3875, atomGroup: 1, atomRank: 3)
!3881 = !DILocation(line: 2166, column: 40, scope: !3875, atomGroup: 1, atomRank: 2)
!3882 = !DILocation(line: 2168, column: 13, scope: !3883, atomGroup: 2, atomRank: 2)
!3883 = distinct !DILexicalBlock(scope: !3875, file: !2, line: 2168, column: 9)
!3884 = !DILocation(line: 2168, column: 13, scope: !3883, atomGroup: 2, atomRank: 1)
!3885 = !DILocation(line: 2169, column: 16, scope: !3886, atomGroup: 3, atomRank: 2)
!3886 = distinct !DILexicalBlock(scope: !3883, file: !2, line: 2168, column: 19)
!3887 = !DILocation(line: 2169, column: 9, scope: !3886, atomGroup: 3, atomRank: 1)
!3888 = !DILocation(line: 2172, column: 1, scope: !3875, atomGroup: 5, atomRank: 1)
!3889 = distinct !DISubprogram(name: "BtlSide_TestFlagBE", scope: !2, file: !2, line: 2175, type: !284, scopeLine: 2175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3890, keyInstructions: true)
!3890 = !{!3891, !3892}
!3891 = !DILocalVariable(name: "side", arg: 1, scope: !3889, file: !2, line: 2175, type: !22)
!3892 = !DILocalVariable(name: "chr", scope: !3889, file: !2, line: 2176, type: !95)
!3893 = !DILocation(line: 0, scope: !3889)
!3894 = !DILocation(line: 2176, column: 40, scope: !3889, atomGroup: 1, atomRank: 3)
!3895 = !DILocation(line: 2176, column: 40, scope: !3889, atomGroup: 1, atomRank: 2)
!3896 = !DILocation(line: 2178, column: 13, scope: !3897, atomGroup: 2, atomRank: 2)
!3897 = distinct !DILexicalBlock(scope: !3889, file: !2, line: 2178, column: 9)
!3898 = !DILocation(line: 2178, column: 13, scope: !3897, atomGroup: 2, atomRank: 1)
!3899 = !DILocation(line: 2179, column: 16, scope: !3900, atomGroup: 3, atomRank: 2)
!3900 = distinct !DILexicalBlock(scope: !3897, file: !2, line: 2178, column: 19)
!3901 = !DILocation(line: 2179, column: 9, scope: !3900, atomGroup: 3, atomRank: 1)
!3902 = !DILocation(line: 2182, column: 1, scope: !3889, atomGroup: 5, atomRank: 1)
!3903 = distinct !DISubprogram(name: "BtlCtrl_IsActiveDead", scope: !2, file: !2, line: 2185, type: !284, scopeLine: 2185, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3904, keyInstructions: true)
!3904 = !{!3905, !3906}
!3905 = !DILocalVariable(name: "player", arg: 1, scope: !3903, file: !2, line: 2185, type: !22)
!3906 = !DILocalVariable(name: "chr", scope: !3903, file: !2, line: 2186, type: !95)
!3907 = !DILocation(line: 0, scope: !3903)
!3908 = !DILocation(line: 2186, column: 40, scope: !3903, atomGroup: 1, atomRank: 3)
!3909 = !DILocation(line: 2186, column: 40, scope: !3903, atomGroup: 1, atomRank: 2)
!3910 = !DILocation(line: 2188, column: 13, scope: !3911, atomGroup: 2, atomRank: 2)
!3911 = distinct !DILexicalBlock(scope: !3903, file: !2, line: 2188, column: 9)
!3912 = !DILocation(line: 2188, column: 13, scope: !3911, atomGroup: 2, atomRank: 1)
!3913 = !DILocation(line: 2189, column: 16, scope: !3914, atomGroup: 3, atomRank: 2)
!3914 = distinct !DILexicalBlock(scope: !3911, file: !2, line: 2188, column: 19)
!3915 = !DILocation(line: 2189, column: 9, scope: !3914, atomGroup: 3, atomRank: 1)
!3916 = !DILocation(line: 2192, column: 1, scope: !3903, atomGroup: 5, atomRank: 1)
!3917 = distinct !DISubprogram(name: "BtlCtrl_IsTeamDead", scope: !2, file: !2, line: 2195, type: !284, scopeLine: 2195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3918, keyInstructions: true)
!3918 = !{!3919, !3920, !3921, !3922}
!3919 = !DILocalVariable(name: "player", arg: 1, scope: !3917, file: !2, line: 2195, type: !22)
!3920 = !DILocalVariable(name: "chr", scope: !3917, file: !2, line: 2196, type: !95)
!3921 = !DILocalVariable(name: "dead", scope: !3917, file: !2, line: 2197, type: !22)
!3922 = !DILocalVariable(name: "i", scope: !3917, file: !2, line: 2198, type: !22)
!3923 = !DILocation(line: 0, scope: !3917)
!3924 = !DILocation(line: 2196, column: 40, scope: !3917, atomGroup: 1, atomRank: 3)
!3925 = !DILocation(line: 2196, column: 40, scope: !3917, atomGroup: 1, atomRank: 2)
!3926 = !DILocation(line: 2200, column: 13, scope: !3927, atomGroup: 3, atomRank: 2)
!3927 = distinct !DILexicalBlock(scope: !3917, file: !2, line: 2200, column: 9)
!3928 = !DILocation(line: 2200, column: 13, scope: !3927, atomGroup: 3, atomRank: 1)
!3929 = !DILocation(line: 2201, column: 30, scope: !3930)
!3930 = distinct !DILexicalBlock(scope: !3931, file: !2, line: 2201, column: 9)
!3931 = distinct !DILexicalBlock(scope: !3927, file: !2, line: 2200, column: 19)
!3932 = !DILocation(line: 2201, column: 23, scope: !3930, atomGroup: 156, atomRank: 1)
!3933 = !DILocation(line: 2201, column: 9, scope: !3931, atomGroup: 157, atomRank: 1)
!3934 = !DILocation(line: 2201, column: 44, scope: !3930, atomGroup: 10, atomRank: 2)
!3935 = !DILocation(line: 2201, column: 23, scope: !3930, atomGroup: 5, atomRank: 1)
!3936 = !DILocation(line: 2201, column: 9, scope: !3931, atomGroup: 6, atomRank: 1)
!3937 = distinct !{!3937, !3938, !3939}
!3938 = !DILocation(line: 2201, column: 9, scope: !3931)
!3939 = !DILocation(line: 2206, column: 9, scope: !3931)
!3940 = !DILocation(line: 2202, column: 17, scope: !3941)
!3941 = distinct !DILexicalBlock(scope: !3942, file: !2, line: 2202, column: 17)
!3942 = distinct !DILexicalBlock(scope: !3930, file: !2, line: 2201, column: 48)
!3943 = !DILocation(line: 2202, column: 45, scope: !3941)
!3944 = !DILocation(line: 2202, column: 48, scope: !3941, atomGroup: 7, atomRank: 2)
!3945 = !DILocation(line: 2202, column: 48, scope: !3941, atomGroup: 7, atomRank: 1)
!3946 = !DILocation(line: 2210, column: 1, scope: !3917, atomGroup: 14, atomRank: 1)
!3947 = distinct !DISubprogram(name: "Port_TestHealth", scope: !2, file: !2, line: 2215, type: !3614, scopeLine: 2215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3948, keyInstructions: true)
!3948 = !{!3949, !3950}
!3949 = !DILocalVariable(name: "i", scope: !3947, file: !2, line: 2217, type: !22)
!3950 = !DILocalVariable(name: "chr", scope: !3951, file: !2, line: 2220, type: !95)
!3951 = distinct !DILexicalBlock(scope: !3952, file: !2, line: 2219, column: 46)
!3952 = distinct !DILexicalBlock(scope: !3947, file: !2, line: 2219, column: 5)
!3953 = !DILocation(line: 0, scope: !3947)
!3954 = !DILocation(line: 2219, column: 21, scope: !3952)
!3955 = !DILocation(line: 2219, column: 19, scope: !3952, atomGroup: 158, atomRank: 1)
!3956 = !DILocation(line: 2219, column: 5, scope: !3947, atomGroup: 159, atomRank: 1)
!3957 = !DILocation(line: 2220, column: 44, scope: !3951, atomGroup: 4, atomRank: 3)
!3958 = !DILocation(line: 2220, column: 44, scope: !3951, atomGroup: 4, atomRank: 2)
!3959 = !DILocation(line: 0, scope: !3951)
!3960 = !DILocation(line: 2221, column: 13, scope: !3961)
!3961 = distinct !DILexicalBlock(scope: !3951, file: !2, line: 2221, column: 13)
!3962 = !DILocation(line: 2221, column: 28, scope: !3961, atomGroup: 5, atomRank: 2)
!3963 = !DILocation(line: 2221, column: 32, scope: !3961, atomGroup: 5, atomRank: 1)
!3964 = !DILocation(line: 2222, column: 49, scope: !3965, atomGroup: 7, atomRank: 2)
!3965 = distinct !DILexicalBlock(scope: !3961, file: !2, line: 2221, column: 45)
!3966 = !DILocation(line: 2222, column: 13, scope: !3965)
!3967 = !DILocation(line: 2222, column: 47, scope: !3965, atomGroup: 7, atomRank: 1)
!3968 = !DILocation(line: 2223, column: 9, scope: !3965)
!3969 = !DILocation(line: 2219, column: 42, scope: !3952, atomGroup: 8, atomRank: 2)
!3970 = !DILocation(line: 2219, column: 19, scope: !3952, atomGroup: 2, atomRank: 1)
!3971 = !DILocation(line: 2219, column: 5, scope: !3947, atomGroup: 3, atomRank: 1)
!3972 = distinct !{!3972, !3973, !3974}
!3973 = !DILocation(line: 2219, column: 5, scope: !3947)
!3974 = !DILocation(line: 2224, column: 5, scope: !3947)
!3975 = !DILocation(line: 2225, column: 1, scope: !3947, atomGroup: 10, atomRank: 1)
!3976 = !DISubprogram(name: "BtlChar_GetCount", scope: !2, file: !2, line: 2219, type: !2378, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!3977 = !DISubprogram(name: "Port_TestHp", scope: !2, file: !2, line: 2216, type: !2444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3978 = distinct !DISubprogram(name: "BtlCtrl_TestFlag7", scope: !2, file: !2, line: 2229, type: !284, scopeLine: 2229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3979, keyInstructions: true)
!3979 = !{!3980, !3981}
!3980 = !DILocalVariable(name: "player", arg: 1, scope: !3978, file: !2, line: 2229, type: !22)
!3981 = !DILocalVariable(name: "chr", scope: !3978, file: !2, line: 2230, type: !95)
!3982 = !DILocation(line: 0, scope: !3978)
!3983 = !DILocation(line: 2230, column: 40, scope: !3978, atomGroup: 1, atomRank: 3)
!3984 = !DILocation(line: 2230, column: 40, scope: !3978, atomGroup: 1, atomRank: 2)
!3985 = !DILocation(line: 2232, column: 13, scope: !3986, atomGroup: 2, atomRank: 2)
!3986 = distinct !DILexicalBlock(scope: !3978, file: !2, line: 2232, column: 9)
!3987 = !DILocation(line: 2232, column: 13, scope: !3986, atomGroup: 2, atomRank: 1)
!3988 = !DILocation(line: 2233, column: 16, scope: !3989, atomGroup: 3, atomRank: 2)
!3989 = distinct !DILexicalBlock(scope: !3986, file: !2, line: 2232, column: 19)
!3990 = !DILocation(line: 2233, column: 9, scope: !3989, atomGroup: 3, atomRank: 1)
!3991 = !DILocation(line: 2236, column: 1, scope: !3978, atomGroup: 5, atomRank: 1)
!3992 = distinct !DISubprogram(name: "BtlSide_GetComboHits", scope: !2, file: !2, line: 2239, type: !284, scopeLine: 2239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !3993, keyInstructions: true)
!3993 = !{!3994, !3995}
!3994 = !DILocalVariable(name: "side", arg: 1, scope: !3992, file: !2, line: 2239, type: !22)
!3995 = !DILocalVariable(name: "chr", scope: !3992, file: !2, line: 2240, type: !95)
!3996 = !DILocation(line: 0, scope: !3992)
!3997 = !DILocation(line: 2240, column: 40, scope: !3992, atomGroup: 1, atomRank: 3)
!3998 = !DILocation(line: 2240, column: 40, scope: !3992, atomGroup: 1, atomRank: 2)
!3999 = !DILocation(line: 2242, column: 13, scope: !4000, atomGroup: 2, atomRank: 2)
!4000 = distinct !DILexicalBlock(scope: !3992, file: !2, line: 2242, column: 9)
!4001 = !DILocation(line: 2242, column: 13, scope: !4000, atomGroup: 2, atomRank: 1)
!4002 = !DILocation(line: 2243, column: 28, scope: !4003)
!4003 = distinct !DILexicalBlock(scope: !4000, file: !2, line: 2242, column: 19)
!4004 = !DILocation(line: 2243, column: 16, scope: !4003)
!4005 = !DILocation(line: 2243, column: 52, scope: !4003)
!4006 = !DILocation(line: 2243, column: 52, scope: !4003, atomGroup: 3, atomRank: 2)
!4007 = !DILocation(line: 2243, column: 9, scope: !4003, atomGroup: 3, atomRank: 1)
!4008 = !DILocation(line: 2246, column: 1, scope: !3992, atomGroup: 5, atomRank: 1)
!4009 = distinct !DISubprogram(name: "BtlSide_GetComboDamage", scope: !2, file: !2, line: 2249, type: !284, scopeLine: 2249, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4010, keyInstructions: true)
!4010 = !{!4011, !4012, !4013}
!4011 = !DILocalVariable(name: "side", arg: 1, scope: !4009, file: !2, line: 2249, type: !22)
!4012 = !DILocalVariable(name: "chr", scope: !4009, file: !2, line: 2250, type: !95)
!4013 = !DILocalVariable(name: "opp", scope: !4009, file: !2, line: 2251, type: !95)
!4014 = !DILocation(line: 0, scope: !4009)
!4015 = !DILocation(line: 2250, column: 40, scope: !4009, atomGroup: 1, atomRank: 3)
!4016 = !DILocation(line: 2250, column: 40, scope: !4009, atomGroup: 1, atomRank: 2)
!4017 = !DILocation(line: 2253, column: 13, scope: !4018, atomGroup: 2, atomRank: 2)
!4018 = distinct !DILexicalBlock(scope: !4009, file: !2, line: 2253, column: 9)
!4019 = !DILocation(line: 2253, column: 13, scope: !4018, atomGroup: 2, atomRank: 1)
!4020 = !DILocation(line: 2254, column: 27, scope: !4021)
!4021 = distinct !DILexicalBlock(scope: !4018, file: !2, line: 2253, column: 19)
!4022 = !DILocation(line: 2254, column: 15, scope: !4021, atomGroup: 3, atomRank: 3)
!4023 = !DILocation(line: 2255, column: 13, scope: !4024)
!4024 = distinct !DILexicalBlock(scope: !4021, file: !2, line: 2255, column: 13)
!4025 = !DILocation(line: 2255, column: 13, scope: !4024, atomGroup: 4, atomRank: 2)
!4026 = !DILocation(line: 2255, column: 13, scope: !4024, atomGroup: 4, atomRank: 1)
!4027 = !DILocation(line: 2254, column: 15, scope: !4021, atomGroup: 3, atomRank: 2)
!4028 = !DILocation(line: 2258, column: 21, scope: !4021)
!4029 = !DILocation(line: 2258, column: 21, scope: !4021, atomGroup: 6, atomRank: 2)
!4030 = !DILocation(line: 2258, column: 9, scope: !4021, atomGroup: 6, atomRank: 1)
!4031 = !DILocation(line: 2261, column: 1, scope: !4009, atomGroup: 8, atomRank: 1)
!4032 = distinct !DISubprogram(name: "BtlSide_IsComboShown", scope: !2, file: !2, line: 2264, type: !284, scopeLine: 2264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4033, keyInstructions: true)
!4033 = !{!4034, !4035}
!4034 = !DILocalVariable(name: "side", arg: 1, scope: !4032, file: !2, line: 2264, type: !22)
!4035 = !DILocalVariable(name: "chr", scope: !4032, file: !2, line: 2265, type: !95)
!4036 = !DILocation(line: 0, scope: !4032)
!4037 = !DILocation(line: 2265, column: 40, scope: !4032, atomGroup: 1, atomRank: 3)
!4038 = !DILocation(line: 2265, column: 40, scope: !4032, atomGroup: 1, atomRank: 2)
!4039 = !DILocation(line: 2267, column: 13, scope: !4040, atomGroup: 2, atomRank: 2)
!4040 = distinct !DILexicalBlock(scope: !4032, file: !2, line: 2267, column: 9)
!4041 = !DILocation(line: 2267, column: 13, scope: !4040, atomGroup: 2, atomRank: 1)
!4042 = !DILocation(line: 2268, column: 28, scope: !4043)
!4043 = distinct !DILexicalBlock(scope: !4040, file: !2, line: 2267, column: 19)
!4044 = !DILocation(line: 2268, column: 16, scope: !4043)
!4045 = !DILocation(line: 2268, column: 52, scope: !4043)
!4046 = !DILocation(line: 2268, column: 63, scope: !4043, atomGroup: 3, atomRank: 3)
!4047 = !DILocation(line: 2268, column: 63, scope: !4043, atomGroup: 3, atomRank: 2)
!4048 = !DILocation(line: 2268, column: 9, scope: !4043, atomGroup: 3, atomRank: 1)
!4049 = !DILocation(line: 2271, column: 1, scope: !4032, atomGroup: 5, atomRank: 1)
!4050 = distinct !DISubprogram(name: "BtlSide_IsComboHitNew", scope: !2, file: !2, line: 2274, type: !284, scopeLine: 2274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4051, keyInstructions: true)
!4051 = !{!4052, !4053, !4054}
!4052 = !DILocalVariable(name: "side", arg: 1, scope: !4050, file: !2, line: 2274, type: !22)
!4053 = !DILocalVariable(name: "chr", scope: !4050, file: !2, line: 2275, type: !95)
!4054 = !DILocalVariable(name: "opp", scope: !4050, file: !2, line: 2276, type: !95)
!4055 = !DILocation(line: 0, scope: !4050)
!4056 = !DILocation(line: 2275, column: 40, scope: !4050, atomGroup: 1, atomRank: 3)
!4057 = !DILocation(line: 2275, column: 40, scope: !4050, atomGroup: 1, atomRank: 2)
!4058 = !DILocation(line: 2278, column: 13, scope: !4059, atomGroup: 2, atomRank: 2)
!4059 = distinct !DILexicalBlock(scope: !4050, file: !2, line: 2278, column: 9)
!4060 = !DILocation(line: 2278, column: 13, scope: !4059, atomGroup: 2, atomRank: 1)
!4061 = !DILocation(line: 2279, column: 27, scope: !4062)
!4062 = distinct !DILexicalBlock(scope: !4059, file: !2, line: 2278, column: 19)
!4063 = !DILocation(line: 2279, column: 15, scope: !4062, atomGroup: 3, atomRank: 3)
!4064 = !DILocation(line: 2279, column: 15, scope: !4062, atomGroup: 3, atomRank: 2)
!4065 = !DILocation(line: 2280, column: 13, scope: !4066)
!4066 = distinct !DILexicalBlock(scope: !4062, file: !2, line: 2280, column: 13)
!4067 = !DILocation(line: 2280, column: 13, scope: !4066, atomGroup: 4, atomRank: 2)
!4068 = !DILocation(line: 2280, column: 13, scope: !4066, atomGroup: 4, atomRank: 1)
!4069 = !DILocation(line: 2283, column: 13, scope: !4070)
!4070 = distinct !DILexicalBlock(scope: !4062, file: !2, line: 2283, column: 13)
!4071 = !DILocation(line: 2283, column: 31, scope: !4070)
!4072 = !DILocation(line: 2283, column: 37, scope: !4070)
!4073 = !DILocation(line: 2283, column: 37, scope: !4070, atomGroup: 6, atomRank: 2)
!4074 = !DILocation(line: 2283, column: 37, scope: !4070, atomGroup: 6, atomRank: 1)
!4075 = !DILocation(line: 2286, column: 21, scope: !4062)
!4076 = !DILocation(line: 2286, column: 21, scope: !4062, atomGroup: 8, atomRank: 2)
!4077 = !DILocation(line: 2286, column: 9, scope: !4062, atomGroup: 8, atomRank: 1)
!4078 = !DILocation(line: 2289, column: 1, scope: !4050, atomGroup: 10, atomRank: 1)
!4079 = distinct !DISubprogram(name: "Port_StoryUseTechnique", scope: !2, file: !2, line: 2294, type: !642, scopeLine: 2294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4080, keyInstructions: true)
!4080 = !{!4081, !4082, !4083, !4084, !4085}
!4081 = !DILocalVariable(name: "player", arg: 1, scope: !4079, file: !2, line: 2294, type: !22)
!4082 = !DILocalVariable(name: "slot", arg: 2, scope: !4079, file: !2, line: 2294, type: !22)
!4083 = !DILocalVariable(name: "c", scope: !4079, file: !2, line: 2295, type: !95)
!4084 = !DILocalVariable(name: "f", scope: !4079, file: !2, line: 2295, type: !22)
!4085 = !DILocalVariable(name: "action", scope: !4079, file: !2, line: 2295, type: !22)
!4086 = !DILocation(line: 0, scope: !4079)
!4087 = !DILocation(line: 2295, column: 35, scope: !4079, atomGroup: 1, atomRank: 3)
!4088 = !DILocation(line: 2295, column: 35, scope: !4079, atomGroup: 1, atomRank: 2)
!4089 = !DILocation(line: 2298, column: 9, scope: !4090)
!4090 = distinct !DILexicalBlock(scope: !4079, file: !2, line: 2298, column: 8)
!4091 = !DILocation(line: 2298, column: 9, scope: !4090, atomGroup: 2, atomRank: 2)
!4092 = !DILocation(line: 2298, column: 27, scope: !4090, atomGroup: 2, atomRank: 1)
!4093 = !DILocation(line: 2299, column: 9, scope: !4094)
!4094 = distinct !DILexicalBlock(scope: !4079, file: !2, line: 2299, column: 8)
!4095 = !DILocation(line: 2299, column: 9, scope: !4094, atomGroup: 7, atomRank: 2)
!4096 = !DILocation(line: 2299, column: 8, scope: !4094, atomGroup: 7, atomRank: 1)
!4097 = !DILocation(line: 2300, column: 5, scope: !4079)
!4098 = !DILocation(line: 2300, column: 31, scope: !4079)
!4099 = !DILocation(line: 2301, column: 30, scope: !4100)
!4100 = distinct !DILexicalBlock(scope: !4079, file: !2, line: 2301, column: 5)
!4101 = !DILocation(line: 2304, column: 5, scope: !4079)
!4102 = !DILocation(line: 2305, column: 12, scope: !4079, atomGroup: 14, atomRank: 2)
!4103 = !DILocation(line: 2307, column: 13, scope: !4104, atomGroup: 15, atomRank: 2)
!4104 = distinct !DILexicalBlock(scope: !4105, file: !2, line: 2307, column: 9)
!4105 = distinct !DILexicalBlock(scope: !4079, file: !2, line: 2306, column: 5)
!4106 = !DILocation(line: 2307, column: 16, scope: !4104, atomGroup: 15, atomRank: 1)
!4107 = !DILocation(line: 2307, column: 18, scope: !4104)
!4108 = !DILocation(line: 2307, column: 18, scope: !4104, atomGroup: 16, atomRank: 2)
!4109 = !DILocation(line: 2307, column: 16, scope: !4104, atomGroup: 16, atomRank: 1)
!4110 = !DILocation(line: 2310, column: 7, scope: !4111)
!4111 = distinct !DILexicalBlock(scope: !4104, file: !2, line: 2307, column: 52)
!4112 = !DILocation(line: 2310, column: 34, scope: !4111)
!4113 = !DILocation(line: 2311, column: 6, scope: !4111)
!4114 = !DILocation(line: 0, scope: !4104)
!4115 = !DILocation(line: 2313, column: 57, scope: !4116)
!4116 = distinct !DILexicalBlock(scope: !4079, file: !2, line: 2313, column: 5)
!4117 = !DILocation(line: 2314, column: 5, scope: !4079, atomGroup: 17, atomRank: 1)
!4118 = !DILocation(line: 2315, column: 1, scope: !4079, atomGroup: 18, atomRank: 1)
!4119 = !DISubprogram(name: "BtlAct_GetTechniqueAction", scope: !2, file: !2, line: 2296, type: !4120, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4120 = !DISubroutineType(types: !4121)
!4121 = !{!22, !2453, !22}
!4122 = !DISubprogram(name: "Port_StoryUltimatePrelude", scope: !2, file: !2, line: 2306, type: !2444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4123 = !DISubprogram(name: "BtlAct_SetQueue", scope: !2, file: !2, line: 2306, type: !4124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4124 = !DISubroutineType(types: !4125)
!4125 = !{null, !2453, !39, !22}
!4126 = distinct !DISubprogram(name: "Port_StoryReleaseActor", scope: !2, file: !2, line: 2320, type: !864, scopeLine: 2320, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4127, keyInstructions: true)
!4127 = !{!4128, !4129, !4130}
!4128 = !DILocalVariable(name: "player", arg: 1, scope: !4126, file: !2, line: 2320, type: !22)
!4129 = !DILocalVariable(name: "c", scope: !4126, file: !2, line: 2321, type: !95)
!4130 = !DILocalVariable(name: "f", scope: !4126, file: !2, line: 2321, type: !22)
!4131 = !DILocation(line: 0, scope: !4126)
!4132 = !DILocation(line: 2321, column: 32, scope: !4126, atomGroup: 1, atomRank: 3)
!4133 = !DILocation(line: 2321, column: 32, scope: !4126, atomGroup: 1, atomRank: 2)
!4134 = !DILocation(line: 2322, column: 6, scope: !4135)
!4135 = distinct !DILexicalBlock(scope: !4126, file: !2, line: 2322, column: 5)
!4136 = !DILocation(line: 2322, column: 6, scope: !4135, atomGroup: 2, atomRank: 2)
!4137 = !DILocation(line: 2322, column: 24, scope: !4135, atomGroup: 2, atomRank: 1)
!4138 = !DILocation(line: 2322, column: 30, scope: !4135)
!4139 = !DILocation(line: 2322, column: 30, scope: !4135, atomGroup: 4, atomRank: 2)
!4140 = !DILocation(line: 2322, column: 28, scope: !4135, atomGroup: 4, atomRank: 1)
!4141 = !DILocation(line: 0, scope: !2586, inlinedAt: !4142)
!4142 = distinct !DILocation(line: 2323, column: 2, scope: !4126)
!4143 = !DILocation(line: 1356, column: 40, scope: !2586, inlinedAt: !4142, atomGroup: 1, atomRank: 3)
!4144 = !DILocation(line: 1356, column: 40, scope: !2586, inlinedAt: !4142, atomGroup: 1, atomRank: 2)
!4145 = !DILocation(line: 1358, column: 13, scope: !2594, inlinedAt: !4142, atomGroup: 2, atomRank: 2)
!4146 = !DILocation(line: 1358, column: 13, scope: !2594, inlinedAt: !4142, atomGroup: 2, atomRank: 1)
!4147 = !DILocation(line: 1359, column: 9, scope: !2597, inlinedAt: !4142)
!4148 = !DILocation(line: 1360, column: 9, scope: !2597, inlinedAt: !4142)
!4149 = !DILocation(line: 1361, column: 5, scope: !2597, inlinedAt: !4142)
!4150 = !DILocation(line: 2323, column: 29, scope: !4126)
!4151 = !DILocation(line: 2326, column: 6, scope: !4152)
!4152 = distinct !DILexicalBlock(scope: !4126, file: !2, line: 2326, column: 5)
!4153 = !DILocation(line: 2326, column: 6, scope: !4152, atomGroup: 6, atomRank: 2)
!4154 = !DILocation(line: 2326, column: 5, scope: !4152, atomGroup: 6, atomRank: 1)
!4155 = !DILocation(line: 2326, column: 68, scope: !4156)
!4156 = distinct !DILexicalBlock(scope: !4152, file: !2, line: 2326, column: 31)
!4157 = !DILocation(line: 2326, column: 95, scope: !4156)
!4158 = !DILocation(line: 2327, column: 5, scope: !4159)
!4159 = distinct !DILexicalBlock(scope: !4126, file: !2, line: 2327, column: 5)
!4160 = !DILocation(line: 2327, column: 25, scope: !4159, atomGroup: 7, atomRank: 2)
!4161 = !DILocation(line: 2327, column: 25, scope: !4159, atomGroup: 7, atomRank: 1)
!4162 = !DILocation(line: 2330, column: 42, scope: !4163)
!4163 = distinct !DILexicalBlock(scope: !4164, file: !2, line: 2330, column: 3)
!4164 = distinct !DILexicalBlock(scope: !4159, file: !2, line: 2327, column: 29)
!4165 = !DILocation(line: 2331, column: 26, scope: !4166)
!4166 = distinct !DILexicalBlock(scope: !4164, file: !2, line: 2331, column: 3)
!4167 = !DILocation(line: 2332, column: 3, scope: !4164)
!4168 = !DILocation(line: 2332, column: 30, scope: !4164)
!4169 = !DILocation(line: 2333, column: 3, scope: !4164)
!4170 = !DILocation(line: 2333, column: 29, scope: !4164)
!4171 = !DILocation(line: 2333, column: 55, scope: !4164)
!4172 = !DILocation(line: 2333, column: 82, scope: !4164)
!4173 = !DILocation(line: 2334, column: 2, scope: !4164)
!4174 = !DILocation(line: 2335, column: 1, scope: !4126, atomGroup: 13, atomRank: 1)
!4175 = !DISubprogram(name: "Port_TargetHuman", scope: !2, file: !2, line: 2321, type: !4176, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4176 = !DISubroutineType(types: !4177)
!4177 = !{!24, !22}
!4178 = !DISubprogram(name: "BtlAiMgr_ResetSide", scope: !2, file: !2, line: 2326, type: !864, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4179 = distinct !DIAssignID()
!4180 = !DILocation(line: 0, scope: !19)
!4181 = !DILocation(line: 2352, column: 32, scope: !19)
!4182 = !DILocation(line: 2354, column: 16, scope: !4183, atomGroup: 1, atomRank: 2)
!4183 = distinct !DILexicalBlock(scope: !19, file: !2, line: 2354, column: 5)
!4184 = !DILocation(line: 2354, column: 16, scope: !4183, atomGroup: 1, atomRank: 1)
!4185 = !DILocation(line: 2354, column: 30, scope: !19, atomGroup: 3, atomRank: 3)
!4186 = !DILocation(line: 2354, column: 30, scope: !19, atomGroup: 3, atomRank: 2)
!4187 = !DILocation(line: 2355, column: 5, scope: !4188, atomGroup: 4, atomRank: 2)
!4188 = distinct !DILexicalBlock(scope: !19, file: !2, line: 2355, column: 5)
!4189 = !DILocation(line: 2355, column: 6, scope: !4188, atomGroup: 4, atomRank: 1)
!4190 = !DILocation(line: 2355, column: 9, scope: !4188)
!4191 = !DILocation(line: 2355, column: 9, scope: !4188, atomGroup: 5, atomRank: 2)
!4192 = !DILocation(line: 2355, column: 26, scope: !4188, atomGroup: 5, atomRank: 1)
!4193 = !DILocation(line: 2355, column: 29, scope: !4188)
!4194 = !DILocation(line: 2355, column: 29, scope: !4188, atomGroup: 6, atomRank: 2)
!4195 = !DILocation(line: 2355, column: 26, scope: !4188, atomGroup: 6, atomRank: 1)
!4196 = !DILocation(line: 0, scope: !222, inlinedAt: !4197)
!4197 = distinct !DILocation(line: 2355, column: 54, scope: !4188)
!4198 = !DILocation(line: 2341, column: 41, scope: !222, inlinedAt: !4197, atomGroup: 1, atomRank: 2)
!4199 = !DILocation(line: 2342, column: 5, scope: !4200, inlinedAt: !4197)
!4200 = distinct !DILexicalBlock(scope: !222, file: !2, line: 2342, column: 5)
!4201 = !DILocation(line: 2342, column: 19, scope: !4200, inlinedAt: !4197, atomGroup: 2, atomRank: 2)
!4202 = !DILocation(line: 2342, column: 23, scope: !4200, inlinedAt: !4197, atomGroup: 2, atomRank: 1)
!4203 = !DILocation(line: 2342, column: 33, scope: !4200, inlinedAt: !4197, atomGroup: 3, atomRank: 1)
!4204 = !DILocation(line: 2342, column: 80, scope: !4205, inlinedAt: !4197)
!4205 = distinct !DILexicalBlock(scope: !4200, file: !2, line: 2342, column: 79)
!4206 = !DILocation(line: 2342, column: 92, scope: !4205, inlinedAt: !4197, atomGroup: 9, atomRank: 1)
!4207 = !DILocation(line: 2342, column: 95, scope: !4205, inlinedAt: !4197, atomGroup: 10, atomRank: 1)
!4208 = !DILocation(line: 2343, column: 7, scope: !4209, inlinedAt: !4197)
!4209 = distinct !DILexicalBlock(scope: !222, file: !2, line: 2343, column: 5)
!4210 = !DILocation(line: 2343, column: 5, scope: !4209, inlinedAt: !4197)
!4211 = !DILocation(line: 2343, column: 5, scope: !4209, inlinedAt: !4197, atomGroup: 11, atomRank: 2)
!4212 = !DILocation(line: 2343, column: 5, scope: !4209, inlinedAt: !4197, atomGroup: 11, atomRank: 1)
!4213 = !DILocation(line: 2343, column: 19, scope: !4209, inlinedAt: !4197, atomGroup: 12, atomRank: 2)
!4214 = !DILocation(line: 2343, column: 19, scope: !4209, inlinedAt: !4197, atomGroup: 12, atomRank: 1)
!4215 = !DILocation(line: 2343, column: 42, scope: !222, inlinedAt: !4197, atomGroup: 14, atomRank: 1)
!4216 = !DILocation(line: 2343, column: 59, scope: !222, inlinedAt: !4197, atomGroup: 15, atomRank: 2)
!4217 = !DILocation(line: 2343, column: 59, scope: !222, inlinedAt: !4197, atomGroup: 15, atomRank: 1)
!4218 = !DILocation(line: 2344, column: 46, scope: !4219, inlinedAt: !4197)
!4219 = distinct !DILexicalBlock(scope: !222, file: !2, line: 2344, column: 2)
!4220 = !DILocation(line: 2345, column: 28, scope: !232, inlinedAt: !4197, atomGroup: 16, atomRank: 2)
!4221 = !DILocation(line: 0, scope: !232, inlinedAt: !4197)
!4222 = !DILocation(line: 2345, column: 78, scope: !232, inlinedAt: !4197, atomGroup: 17, atomRank: 2)
!4223 = !DILocation(line: 2345, column: 128, scope: !232, inlinedAt: !4197, atomGroup: 18, atomRank: 2)
!4224 = !DILocation(line: 2345, column: 179, scope: !232, inlinedAt: !4197, atomGroup: 19, atomRank: 2)
!4225 = !DILocation(line: 2345, column: 230, scope: !232, inlinedAt: !4197, atomGroup: 20, atomRank: 2)
!4226 = !DILocation(line: 2345, column: 281, scope: !232, inlinedAt: !4197, atomGroup: 21, atomRank: 2)
!4227 = !DILocation(line: 2345, column: 334, scope: !232, inlinedAt: !4197, atomGroup: 22, atomRank: 2)
!4228 = !DILocation(line: 2345, column: 379, scope: !232, inlinedAt: !4197)
!4229 = !DILocation(line: 2345, column: 379, scope: !232, inlinedAt: !4197, atomGroup: 23, atomRank: 2)
!4230 = !DILocation(line: 2345, column: 459, scope: !232, inlinedAt: !4197)
!4231 = !DILocation(line: 2345, column: 459, scope: !232, inlinedAt: !4197, atomGroup: 24, atomRank: 2)
!4232 = !DILocation(line: 2345, column: 777, scope: !232, inlinedAt: !4197, atomGroup: 29, atomRank: 2)
!4233 = !DILocation(line: 2345, column: 799, scope: !232, inlinedAt: !4197)
!4234 = !DILocation(line: 2346, column: 1, scope: !222, inlinedAt: !4197)
!4235 = !DILocation(line: 2356, column: 9, scope: !4236)
!4236 = distinct !DILexicalBlock(scope: !19, file: !2, line: 2356, column: 5)
!4237 = !DILocation(line: 2356, column: 9, scope: !4236, atomGroup: 8, atomRank: 2)
!4238 = !DILocation(line: 2356, column: 26, scope: !4236, atomGroup: 8, atomRank: 1)
!4239 = !DILocation(line: 2356, column: 28, scope: !4236)
!4240 = !DILocation(line: 2356, column: 28, scope: !4236, atomGroup: 9, atomRank: 2)
!4241 = !DILocation(line: 2356, column: 52, scope: !4236, atomGroup: 9, atomRank: 1)
!4242 = !DILocation(line: 2356, column: 63, scope: !4236)
!4243 = !DILocation(line: 2356, column: 91, scope: !4236, atomGroup: 11, atomRank: 2)
!4244 = !DILocation(line: 2356, column: 61, scope: !4236, atomGroup: 11, atomRank: 1)
!4245 = !DILocation(line: 2356, column: 96, scope: !4246)
!4246 = distinct !DILexicalBlock(scope: !4236, file: !2, line: 2356, column: 95)
!4247 = !DILocation(line: 2356, column: 108, scope: !4246, atomGroup: 12, atomRank: 1)
!4248 = !DILocation(line: 2356, column: 111, scope: !4246, atomGroup: 13, atomRank: 1)
!4249 = !DILocation(line: 2359, column: 5, scope: !4250)
!4250 = distinct !DILexicalBlock(scope: !19, file: !2, line: 2359, column: 5)
!4251 = !DILocation(line: 2359, column: 5, scope: !4250, atomGroup: 14, atomRank: 2)
!4252 = !DILocation(line: 2359, column: 5, scope: !4250, atomGroup: 14, atomRank: 1)
!4253 = !DILocation(line: 2360, column: 9, scope: !19, atomGroup: 16, atomRank: 2)
!4254 = !DILocation(line: 2360, column: 51, scope: !19)
!4255 = !DILocation(line: 2360, column: 30, scope: !19)
!4256 = !DILocation(line: 2361, column: 11, scope: !4257, atomGroup: 17, atomRank: 1)
!4257 = distinct !DILexicalBlock(scope: !19, file: !2, line: 2361, column: 5)
!4258 = !DILocation(line: 2362, column: 142, scope: !4259)
!4259 = distinct !DILexicalBlock(scope: !4260, file: !2, line: 2362, column: 141)
!4260 = distinct !DILexicalBlock(scope: !19, file: !2, line: 2362, column: 5)
!4261 = !DILocation(line: 2361, column: 16, scope: !4262)
!4262 = distinct !DILexicalBlock(scope: !4257, file: !2, line: 2361, column: 15)
!4263 = !DILocation(line: 2361, column: 47, scope: !4262)
!4264 = !DILocation(line: 2361, column: 59, scope: !4262, atomGroup: 18, atomRank: 1)
!4265 = !DILocation(line: 2361, column: 62, scope: !4262)
!4266 = !DILocation(line: 2361, column: 75, scope: !4262, atomGroup: 19, atomRank: 1)
!4267 = !DILocation(line: 2361, column: 77, scope: !4262, atomGroup: 20, atomRank: 1)
!4268 = !DILocation(line: 2362, column: 68, scope: !4260)
!4269 = !DILocation(line: 2362, column: 70, scope: !4260)
!4270 = !DILocation(line: 2362, column: 83, scope: !4260)
!4271 = !DILocation(line: 2362, column: 69, scope: !4260)
!4272 = !DILocation(line: 2362, column: 65, scope: !4260)
!4273 = !DILocation(line: 2362, column: 87, scope: !4260)
!4274 = !DILocation(line: 2362, column: 102, scope: !4260)
!4275 = !DILocation(line: 2362, column: 88, scope: !4260)
!4276 = !DILocation(line: 2362, column: 106, scope: !4260)
!4277 = !DILocation(line: 2362, column: 121, scope: !4260)
!4278 = !DILocation(line: 2362, column: 107, scope: !4260)
!4279 = !DILocation(line: 2362, column: 46, scope: !4260)
!4280 = !DILocation(line: 2362, column: 126, scope: !4260, atomGroup: 24, atomRank: 2)
!4281 = !DILocation(line: 2362, column: 44, scope: !4260, atomGroup: 24, atomRank: 1)
!4282 = !DILocation(line: 2362, column: 154, scope: !4259, atomGroup: 25, atomRank: 1)
!4283 = !DILocation(line: 2362, column: 157, scope: !4259)
!4284 = !DILocation(line: 2362, column: 170, scope: !4259, atomGroup: 26, atomRank: 1)
!4285 = !DILocation(line: 2362, column: 172, scope: !4259, atomGroup: 27, atomRank: 1)
!4286 = !DILocation(line: 2363, column: 15, scope: !19, atomGroup: 28, atomRank: 1)
!4287 = !DILocation(line: 2364, column: 7, scope: !4288)
!4288 = distinct !DILexicalBlock(scope: !19, file: !2, line: 2364, column: 5)
!4289 = !DILocation(line: 2364, column: 5, scope: !4288)
!4290 = !DILocation(line: 2364, column: 5, scope: !4288, atomGroup: 29, atomRank: 2)
!4291 = !DILocation(line: 2364, column: 5, scope: !4288, atomGroup: 29, atomRank: 1)
!4292 = !DILocation(line: 2364, column: 19, scope: !4288, atomGroup: 30, atomRank: 2)
!4293 = !DILocation(line: 2364, column: 19, scope: !4288, atomGroup: 30, atomRank: 1)
!4294 = !DILocation(line: 2364, column: 37, scope: !4295, atomGroup: 31, atomRank: 1)
!4295 = distinct !DILexicalBlock(scope: !4288, file: !2, line: 2364, column: 24)
!4296 = !DILocation(line: 2364, column: 40, scope: !4295)
!4297 = !DILocation(line: 2365, column: 55, scope: !4298)
!4298 = distinct !DILexicalBlock(scope: !4295, file: !2, line: 2365, column: 3)
!4299 = !DILocation(line: 2365, column: 125, scope: !4295)
!4300 = !DILocation(line: 2366, column: 1, scope: !19)
!4301 = !DILocation(line: 2366, column: 1, scope: !19, atomGroup: 32, atomRank: 1)
!4302 = !DISubprogram(name: "Port_SequencePartner", scope: !2, file: !2, line: 2352, type: !4176, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4303 = distinct !DISubprogram(name: "Port_StoryActorProbe", scope: !2, file: !2, line: 2374, type: !20, scopeLine: 2374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4304, keyInstructions: true)
!4304 = !{!4305, !4306, !4307, !4308, !4309, !4310, !4311, !4313, !4314, !4315, !4316}
!4305 = !DILocalVariable(name: "player", arg: 1, scope: !4303, file: !2, line: 2374, type: !22)
!4306 = !DILocalVariable(name: "frame", arg: 2, scope: !4303, file: !2, line: 2374, type: !22)
!4307 = !DILocalVariable(name: "c", scope: !4303, file: !2, line: 2375, type: !95)
!4308 = !DILocalVariable(name: "o", scope: !4303, file: !2, line: 2375, type: !22)
!4309 = !DILocalVariable(name: "p", scope: !4303, file: !2, line: 2375, type: !29)
!4310 = !DILocalVariable(name: "r", scope: !4303, file: !2, line: 2375, type: !29)
!4311 = !DILocalVariable(name: "__r2l61", scope: !4312, file: !2, line: 2378, type: !22)
!4312 = distinct !DILexicalBlock(scope: !4303, file: !2, line: 2378, column: 3)
!4313 = !DILocalVariable(name: "__r2l62", scope: !4312, file: !2, line: 2378, type: !24)
!4314 = !DILocalVariable(name: "__r2l63", scope: !4312, file: !2, line: 2378, type: !24)
!4315 = !DILocalVariable(name: "__r2l64", scope: !4312, file: !2, line: 2378, type: !22)
!4316 = !DILocalVariable(name: "__r2l65", scope: !4312, file: !2, line: 2378, type: !245)
!4317 = distinct !DIAssignID()
!4318 = !DILocation(line: 0, scope: !4303)
!4319 = distinct !DIAssignID()
!4320 = !DILocation(line: 2375, column: 32, scope: !4303, atomGroup: 1, atomRank: 3)
!4321 = !DILocation(line: 2375, column: 32, scope: !4303, atomGroup: 1, atomRank: 2)
!4322 = !DILocation(line: 2375, column: 58, scope: !4303, atomGroup: 2, atomRank: 2)
!4323 = !DILocation(line: 2375, column: 84, scope: !4303)
!4324 = !DILocation(line: 2376, column: 6, scope: !4325, atomGroup: 3, atomRank: 2)
!4325 = distinct !DILexicalBlock(scope: !4303, file: !2, line: 2376, column: 5)
!4326 = !DILocation(line: 2376, column: 7, scope: !4325, atomGroup: 3, atomRank: 1)
!4327 = !DILocation(line: 2376, column: 20, scope: !4303)
!4328 = !DILocation(line: 2376, column: 44, scope: !4303)
!4329 = !DILocation(line: 2377, column: 42, scope: !4303)
!4330 = !DILocation(line: 2377, column: 36, scope: !4303)
!4331 = !DILocation(line: 2377, column: 54, scope: !4303)
!4332 = !DILocation(line: 2377, column: 55, scope: !4303)
!4333 = !DILocation(line: 2377, column: 46, scope: !4303)
!4334 = !DILocation(line: 2377, column: 79, scope: !4303)
!4335 = !DILocation(line: 2377, column: 80, scope: !4303)
!4336 = !DILocation(line: 2377, column: 71, scope: !4303)
!4337 = !DILocation(line: 2377, column: 104, scope: !4303)
!4338 = !DILocation(line: 2377, column: 105, scope: !4303)
!4339 = !DILocation(line: 2377, column: 96, scope: !4303)
!4340 = !DILocation(line: 2377, column: 2, scope: !4303)
!4341 = !DILocation(line: 2378, column: 28, scope: !4312)
!4342 = !DILocation(line: 2378, column: 52, scope: !4312)
!4343 = !DILocation(line: 2378, column: 55, scope: !4312)
!4344 = !DILocation(line: 2378, column: 48, scope: !4312, atomGroup: 6, atomRank: 2)
!4345 = !DILocation(line: 0, scope: !4312)
!4346 = !DILocation(line: 2378, column: 93, scope: !4312)
!4347 = !DILocation(line: 2378, column: 94, scope: !4312, atomGroup: 7, atomRank: 3)
!4348 = !DILocation(line: 2378, column: 85, scope: !4312, atomGroup: 7, atomRank: 2)
!4349 = !DILocation(line: 2378, column: 144, scope: !4312)
!4350 = !DILocation(line: 2378, column: 146, scope: !4312)
!4351 = !DILocation(line: 2378, column: 145, scope: !4312)
!4352 = !DILocation(line: 2378, column: 171, scope: !4312, atomGroup: 8, atomRank: 3)
!4353 = !DILocation(line: 2378, column: 135, scope: !4312, atomGroup: 8, atomRank: 2)
!4354 = !DILocation(line: 2378, column: 275, scope: !4312)
!4355 = !DILocation(line: 2379, column: 1, scope: !4303)
!4356 = !DILocation(line: 2379, column: 1, scope: !4303, atomGroup: 11, atomRank: 1)
!4357 = !DISubprogram(name: "Port_FighterObjId", scope: !2, file: !2, line: 2373, type: !284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4358 = !DISubprogram(name: "BtlCharApi_GetRot", scope: !2, file: !2, line: 2372, type: !769, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4359 = !DISubprogram(name: "BtlCharApi_GetGroundY", scope: !2, file: !2, line: 2371, type: !789, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4360 = distinct !DISubprogram(name: "Port_StoryBeamProbe", scope: !2, file: !2, line: 2380, type: !2908, scopeLine: 2380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4361, keyInstructions: true)
!4361 = !{!4362, !4363, !4364, !4365, !4366, !4367, !4369, !4370, !4371, !4372}
!4362 = !DILocalVariable(name: "a", arg: 1, scope: !4360, file: !2, line: 2380, type: !22)
!4363 = !DILocalVariable(name: "b", arg: 2, scope: !4360, file: !2, line: 2380, type: !22)
!4364 = !DILocalVariable(name: "frame", arg: 3, scope: !4360, file: !2, line: 2380, type: !22)
!4365 = !DILocalVariable(name: "x", scope: !4360, file: !2, line: 2381, type: !95)
!4366 = !DILocalVariable(name: "y", scope: !4360, file: !2, line: 2381, type: !95)
!4367 = !DILocalVariable(name: "__r2l66", scope: !4368, file: !2, line: 2383, type: !22)
!4368 = distinct !DILexicalBlock(scope: !4360, file: !2, line: 2383, column: 3)
!4369 = !DILocalVariable(name: "__r2l67", scope: !4368, file: !2, line: 2383, type: !22)
!4370 = !DILocalVariable(name: "__r2l68", scope: !4368, file: !2, line: 2383, type: !22)
!4371 = !DILocalVariable(name: "__r2l69", scope: !4368, file: !2, line: 2383, type: !22)
!4372 = !DILocalVariable(name: "__r2l70", scope: !4368, file: !2, line: 2383, type: !245)
!4373 = !DILocation(line: 0, scope: !4360)
!4374 = !DILocation(line: 2381, column: 32, scope: !4360, atomGroup: 1, atomRank: 3)
!4375 = !DILocation(line: 2381, column: 32, scope: !4360, atomGroup: 1, atomRank: 2)
!4376 = !DILocation(line: 2381, column: 66, scope: !4360, atomGroup: 2, atomRank: 3)
!4377 = !DILocation(line: 2381, column: 66, scope: !4360, atomGroup: 2, atomRank: 2)
!4378 = !DILocation(line: 2382, column: 6, scope: !4379, atomGroup: 3, atomRank: 2)
!4379 = distinct !DILexicalBlock(scope: !4360, file: !2, line: 2382, column: 5)
!4380 = !DILocation(line: 2382, column: 7, scope: !4379, atomGroup: 3, atomRank: 1)
!4381 = !DILocation(line: 2383, column: 49, scope: !4368)
!4382 = !DILocation(line: 2383, column: 28, scope: !4368)
!4383 = !DILocation(line: 2383, column: 92, scope: !4368)
!4384 = !DILocation(line: 2383, column: 71, scope: !4368)
!4385 = !DILocation(line: 2383, column: 113, scope: !4368)
!4386 = !DILocation(line: 2383, column: 70, scope: !4368, atomGroup: 6, atomRank: 2)
!4387 = !DILocation(line: 0, scope: !4368)
!4388 = !DILocation(line: 2383, column: 142, scope: !4368)
!4389 = !DILocation(line: 2383, column: 163, scope: !4368)
!4390 = !DILocation(line: 2383, column: 188, scope: !4368)
!4391 = !DILocation(line: 2383, column: 162, scope: !4368)
!4392 = !DILocation(line: 2383, column: 193, scope: !4368)
!4393 = !DILocation(line: 2383, column: 217, scope: !4368)
!4394 = !DILocation(line: 2383, column: 192, scope: !4368, atomGroup: 7, atomRank: 2)
!4395 = !DILocation(line: 2383, column: 247, scope: !4368)
!4396 = !DILocation(line: 2383, column: 268, scope: !4368)
!4397 = !DILocation(line: 2383, column: 293, scope: !4368)
!4398 = !DILocation(line: 2383, column: 267, scope: !4368)
!4399 = !DILocation(line: 2383, column: 298, scope: !4368)
!4400 = !DILocation(line: 2383, column: 322, scope: !4368)
!4401 = !DILocation(line: 2383, column: 297, scope: !4368, atomGroup: 8, atomRank: 2)
!4402 = !DILocation(line: 2383, column: 403, scope: !4368)
!4403 = !DILocation(line: 2384, column: 1, scope: !4360)
!4404 = !DILocation(line: 2384, column: 1, scope: !4360, atomGroup: 11, atomRank: 1)
!4405 = distinct !DISubprogram(name: "Port_StoryControlProbe", scope: !2, file: !2, line: 2390, type: !864, scopeLine: 2390, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4406, keyInstructions: true)
!4406 = !{!4407, !4408, !4409, !4456, !4457, !4459, !4460, !4461, !4462}
!4407 = !DILocalVariable(name: "player", arg: 1, scope: !4405, file: !2, line: 2390, type: !22)
!4408 = !DILocalVariable(name: "c", scope: !4405, file: !2, line: 2390, type: !95)
!4409 = !DILocalVariable(name: "p", scope: !4405, file: !2, line: 2390, type: !4410)
!4410 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4411, size: 32)
!4411 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !4412, line: 129, baseType: !4413)
!4412 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bulma-ref")
!4413 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !4412, line: 93, size: 3584, align: 128, elements: !4414)
!4414 = !{!4415, !4419, !4420, !4421, !4422, !4423, !4424, !4426, !4427, !4428, !4429, !4431, !4432, !4433, !4434, !4435, !4436, !4437, !4438, !4439, !4440, !4441, !4442, !4444, !4445, !4446, !4447, !4448, !4449, !4450, !4451, !4452, !4453, !4454, !4455}
!4415 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !4413, file: !4412, line: 94, baseType: !4416, size: 2048)
!4416 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 2048, elements: !4417)
!4417 = !{!4418}
!4418 = !DISubrange(count: 256)
!4419 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !4413, file: !4412, line: 95, baseType: !22, size: 32, offset: 2048)
!4420 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !4413, file: !4412, line: 96, baseType: !22, size: 32, offset: 2080)
!4421 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !4413, file: !4412, line: 97, baseType: !22, size: 32, offset: 2112)
!4422 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !4413, file: !4412, line: 98, baseType: !333, size: 32, offset: 2144)
!4423 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !4413, file: !4412, line: 99, baseType: !22, size: 32, offset: 2176)
!4424 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !4413, file: !4412, line: 100, baseType: !4425, size: 144, offset: 2208)
!4425 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 144, elements: !62)
!4426 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !4413, file: !4412, line: 101, baseType: !22, size: 32, offset: 2368)
!4427 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !4413, file: !4412, line: 102, baseType: !304, size: 16, offset: 2400)
!4428 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !4413, file: !4412, line: 103, baseType: !1956, size: 16, offset: 2416)
!4429 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !4413, file: !4412, line: 104, baseType: !4430, size: 64, offset: 2432)
!4430 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 64, elements: !162)
!4431 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !4413, file: !4412, line: 105, baseType: !4430, size: 64, offset: 2496)
!4432 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !4413, file: !4412, line: 106, baseType: !22, size: 32, offset: 2560)
!4433 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !4413, file: !4412, line: 107, baseType: !22, size: 32, offset: 2592)
!4434 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !4413, file: !4412, line: 108, baseType: !39, size: 32, offset: 2624)
!4435 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !4413, file: !4412, line: 109, baseType: !39, size: 32, offset: 2656)
!4436 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !4413, file: !4412, line: 110, baseType: !39, size: 32, offset: 2688)
!4437 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !4413, file: !4412, line: 111, baseType: !39, size: 32, offset: 2720)
!4438 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !4413, file: !4412, line: 112, baseType: !22, size: 32, offset: 2752)
!4439 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !4413, file: !4412, line: 113, baseType: !39, size: 32, offset: 2784)
!4440 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !4413, file: !4412, line: 114, baseType: !38, size: 32, offset: 2816)
!4441 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !4413, file: !4412, line: 115, baseType: !22, size: 32, offset: 2848)
!4442 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !4413, file: !4412, line: 116, baseType: !4443, size: 192, offset: 2880)
!4443 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 192, elements: !5)
!4444 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !4413, file: !4412, line: 117, baseType: !22, size: 32, offset: 3072)
!4445 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !4413, file: !4412, line: 118, baseType: !22, size: 32, offset: 3104)
!4446 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !4413, file: !4412, line: 119, baseType: !39, size: 32, offset: 3136)
!4447 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !4413, file: !4412, line: 120, baseType: !39, size: 32, offset: 3168)
!4448 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !4413, file: !4412, line: 121, baseType: !39, size: 32, offset: 3200)
!4449 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !4413, file: !4412, line: 122, baseType: !22, size: 32, offset: 3232)
!4450 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !4413, file: !4412, line: 123, baseType: !39, size: 32, offset: 3264)
!4451 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !4413, file: !4412, line: 124, baseType: !22, size: 32, offset: 3296)
!4452 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !4413, file: !4412, line: 125, baseType: !22, size: 32, offset: 3328)
!4453 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !4413, file: !4412, line: 126, baseType: !4430, size: 64, offset: 3360)
!4454 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !4413, file: !4412, line: 127, baseType: !4430, size: 64, offset: 3424)
!4455 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !4413, file: !4412, line: 128, baseType: !338, size: 96, offset: 3488)
!4456 = !DILocalVariable(name: "f", scope: !4405, file: !2, line: 2390, type: !24)
!4457 = !DILocalVariable(name: "__r2l71", scope: !4458, file: !2, line: 2394, type: !22)
!4458 = distinct !DILexicalBlock(scope: !4405, file: !2, line: 2394, column: 3)
!4459 = !DILocalVariable(name: "__r2l72", scope: !4458, file: !2, line: 2394, type: !22)
!4460 = !DILocalVariable(name: "__r2l73", scope: !4458, file: !2, line: 2394, type: !39)
!4461 = !DILocalVariable(name: "__r2l74", scope: !4458, file: !2, line: 2394, type: !22)
!4462 = !DILocalVariable(name: "__r2l75", scope: !4458, file: !2, line: 2394, type: !245)
!4463 = !DILocation(line: 0, scope: !4405)
!4464 = !DILocation(line: 2390, column: 71, scope: !4405, atomGroup: 1, atomRank: 3)
!4465 = !DILocation(line: 2390, column: 71, scope: !4405, atomGroup: 1, atomRank: 2)
!4466 = !DILocation(line: 2392, column: 6, scope: !4467, atomGroup: 2, atomRank: 2)
!4467 = distinct !DILexicalBlock(scope: !4405, file: !2, line: 2392, column: 5)
!4468 = !DILocation(line: 2392, column: 5, scope: !4467, atomGroup: 2, atomRank: 1)
!4469 = !DILocation(line: 2392, column: 17, scope: !4405, atomGroup: 4, atomRank: 3)
!4470 = !DILocation(line: 2392, column: 17, scope: !4405, atomGroup: 4, atomRank: 2)
!4471 = !DILocation(line: 2392, column: 37, scope: !4405)
!4472 = !DILocation(line: 2392, column: 63, scope: !4405)
!4473 = !DILocation(line: 2392, column: 88, scope: !4405)
!4474 = !DILocation(line: 2392, column: 62, scope: !4405)
!4475 = !DILocation(line: 2392, column: 92, scope: !4405)
!4476 = !DILocation(line: 2392, column: 116, scope: !4405)
!4477 = !DILocation(line: 2392, column: 91, scope: !4405)
!4478 = !DILocation(line: 2392, column: 120, scope: !4405)
!4479 = !DILocation(line: 2392, column: 144, scope: !4405)
!4480 = !DILocation(line: 2392, column: 119, scope: !4405, atomGroup: 5, atomRank: 2)
!4481 = !DILocation(line: 2393, column: 43, scope: !4405)
!4482 = !DILocation(line: 2393, column: 47, scope: !4405)
!4483 = !DILocation(line: 2393, column: 2, scope: !4405)
!4484 = !DILocation(line: 2394, column: 28, scope: !4458, atomGroup: 6, atomRank: 2)
!4485 = !DILocation(line: 0, scope: !4458)
!4486 = !DILocation(line: 2394, column: 74, scope: !4458, atomGroup: 7, atomRank: 2)
!4487 = !DILocation(line: 2394, column: 130, scope: !4458, atomGroup: 9, atomRank: 2)
!4488 = !DILocation(line: 2394, column: 130, scope: !4458, atomGroup: 9, atomRank: 1)
!4489 = !DILocation(line: 2394, column: 135, scope: !4458)
!4490 = !DILocation(line: 2394, column: 130, scope: !4458)
!4491 = !DILocation(line: 2394, column: 130, scope: !4458, atomGroup: 8, atomRank: 2)
!4492 = !DILocation(line: 2394, column: 218, scope: !4458)
!4493 = !DILocation(line: 2395, column: 1, scope: !4405)
!4494 = !DILocation(line: 2395, column: 1, scope: !4405, atomGroup: 12, atomRank: 1)
!4495 = !DISubprogram(name: "BtlChar_GetPad", scope: !2, file: !2, line: 2391, type: !4496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4496 = !DISubroutineType(types: !4497)
!4497 = !{!4498, !225}
!4498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4411, size: 64)
!4499 = !DISubprogram(name: "BtlInput_IsHeld", scope: !2, file: !2, line: 2391, type: !2103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4500 = !DILocation(line: 0, scope: !78)
!4501 = !DILocation(line: 2403, column: 78, scope: !4502)
!4502 = distinct !DILexicalBlock(scope: !78, file: !2, line: 2403, column: 78)
!4503 = !DILocation(line: 2403, column: 80, scope: !4502, atomGroup: 1, atomRank: 2)
!4504 = !DILocation(line: 2403, column: 80, scope: !4502, atomGroup: 1, atomRank: 1)
!4505 = !DILocation(line: 2403, column: 86, scope: !4502)
!4506 = !DILocation(line: 2403, column: 113, scope: !4502, atomGroup: 2, atomRank: 3)
!4507 = !DILocation(line: 2403, column: 113, scope: !4502, atomGroup: 2, atomRank: 2)
!4508 = !DILocation(line: 2403, column: 85, scope: !4502, atomGroup: 2, atomRank: 1)
!4509 = !DILocation(line: 2403, column: 83, scope: !4502)
!4510 = !DILocation(line: 2403, column: 124, scope: !78, atomGroup: 3, atomRank: 2)
!4511 = !DILocation(line: 2403, column: 117, scope: !78, atomGroup: 3, atomRank: 1)
!4512 = !DISubprogram(name: "getenv", scope: !2, file: !2, line: 2403, type: !4513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4513 = !DISubroutineType(types: !4514)
!4514 = !{!245, !3165}
!4515 = distinct !DISubprogram(name: "Port_StoryHoldPose", scope: !2, file: !2, line: 2404, type: !20, scopeLine: 2404, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4516, keyInstructions: true)
!4516 = !{!4517, !4518, !4519}
!4517 = !DILocalVariable(name: "player", arg: 1, scope: !4515, file: !2, line: 2404, type: !22)
!4518 = !DILocalVariable(name: "motion", arg: 2, scope: !4515, file: !2, line: 2404, type: !22)
!4519 = !DILocalVariable(name: "c", scope: !4515, file: !2, line: 2404, type: !95)
!4520 = !DILocation(line: 0, scope: !4515)
!4521 = !DILocation(line: 2404, column: 78, scope: !4515, atomGroup: 1, atomRank: 3)
!4522 = !DILocation(line: 2404, column: 78, scope: !4515, atomGroup: 1, atomRank: 2)
!4523 = !DILocation(line: 2405, column: 5, scope: !4524, atomGroup: 2, atomRank: 2)
!4524 = distinct !DILexicalBlock(scope: !4515, file: !2, line: 2405, column: 5)
!4525 = !DILocation(line: 2405, column: 6, scope: !4524, atomGroup: 2, atomRank: 1)
!4526 = !DILocation(line: 2405, column: 8, scope: !4524)
!4527 = !DILocation(line: 2405, column: 8, scope: !4524, atomGroup: 3, atomRank: 2)
!4528 = !DILocation(line: 2405, column: 6, scope: !4524, atomGroup: 3, atomRank: 1)
!4529 = !DILocation(line: 2408, column: 8, scope: !4530)
!4530 = distinct !DILexicalBlock(scope: !4531, file: !2, line: 2408, column: 8)
!4531 = distinct !DILexicalBlock(scope: !4524, file: !2, line: 2405, column: 27)
!4532 = !DILocation(line: 2408, column: 28, scope: !4530, atomGroup: 4, atomRank: 2)
!4533 = !DILocation(line: 2408, column: 31, scope: !4530, atomGroup: 4, atomRank: 1)
!4534 = !DILocation(line: 2408, column: 33, scope: !4530)
!4535 = !DILocation(line: 2408, column: 49, scope: !4530, atomGroup: 5, atomRank: 2)
!4536 = !DILocation(line: 2408, column: 31, scope: !4530, atomGroup: 5, atomRank: 1)
!4537 = !DILocation(line: 0, scope: !2346, inlinedAt: !4538)
!4538 = distinct !DILocation(line: 2408, column: 58, scope: !4530)
!4539 = !DILocation(line: 1243, column: 40, scope: !2346, inlinedAt: !4538, atomGroup: 1, atomRank: 3)
!4540 = !DILocation(line: 1243, column: 40, scope: !2346, inlinedAt: !4538, atomGroup: 1, atomRank: 2)
!4541 = !DILocation(line: 1245, column: 13, scope: !2359, inlinedAt: !4538, atomGroup: 2, atomRank: 2)
!4542 = !DILocation(line: 1245, column: 13, scope: !2359, inlinedAt: !4538, atomGroup: 2, atomRank: 1)
!4543 = !DILocation(line: 1247, column: 47, scope: !2362, inlinedAt: !4538)
!4544 = !DILocation(line: 1247, column: 47, scope: !2362, inlinedAt: !4538, atomGroup: 3, atomRank: 2)
!4545 = !DILocation(line: 1247, column: 47, scope: !2362, inlinedAt: !4538, atomGroup: 3, atomRank: 1)
!4546 = !DILocation(line: 1247, column: 66, scope: !2362, inlinedAt: !4538)
!4547 = !DILocation(line: 1249, column: 14, scope: !2364, inlinedAt: !4538)
!4548 = !DILocation(line: 1249, column: 21, scope: !2364, inlinedAt: !4538, atomGroup: 4, atomRank: 1)
!4549 = !DILocation(line: 1250, column: 14, scope: !2364, inlinedAt: !4538)
!4550 = !DILocation(line: 1250, column: 26, scope: !2364, inlinedAt: !4538, atomGroup: 5, atomRank: 1)
!4551 = !DILocation(line: 1251, column: 14, scope: !2364, inlinedAt: !4538)
!4552 = !DILocation(line: 1251, column: 25, scope: !2364, inlinedAt: !4538, atomGroup: 6, atomRank: 1)
!4553 = !DILocation(line: 1252, column: 9, scope: !2364, inlinedAt: !4538)
!4554 = !DILocation(line: 1253, column: 5, scope: !2364, inlinedAt: !4538)
!4555 = !DILocation(line: 2409, column: 10, scope: !4556)
!4556 = distinct !DILexicalBlock(scope: !4530, file: !2, line: 2409, column: 9)
!4557 = !DILocation(line: 2409, column: 36, scope: !4556)
!4558 = !DILocation(line: 2409, column: 65, scope: !4556)
!4559 = !DILocation(line: 2409, column: 75, scope: !4556, atomGroup: 6, atomRank: 1)
!4560 = !DILocation(line: 2411, column: 1, scope: !4515, atomGroup: 7, atomRank: 1)
!4561 = distinct !DISubprogram(name: "Port_StoryCaptureActorPose", scope: !2, file: !2, line: 2415, type: !4562, scopeLine: 2415, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4564, keyInstructions: true)
!4562 = !DISubroutineType(types: !4563)
!4563 = !{null, !24, !2453}
!4564 = !{!4565, !4566, !4567, !4568, !4571}
!4565 = !DILocalVariable(name: "actor", arg: 1, scope: !4561, file: !2, line: 2415, type: !24)
!4566 = !DILocalVariable(name: "bottom", arg: 2, scope: !4561, file: !2, line: 2415, type: !2453)
!4567 = !DILocalVariable(name: "c", scope: !4561, file: !2, line: 2416, type: !95)
!4568 = !DILocalVariable(name: "__r2l76", scope: !4569, file: !2, line: 2417, type: !2453)
!4569 = distinct !DILexicalBlock(scope: !4570, file: !2, line: 2417, column: 8)
!4570 = distinct !DILexicalBlock(scope: !4561, file: !2, line: 2417, column: 5)
!4571 = !DILocalVariable(name: "__r2l77", scope: !4569, file: !2, line: 2417, type: !427)
!4572 = !DILocation(line: 0, scope: !4561)
!4573 = !DILocation(line: 2416, column: 32, scope: !4561, atomGroup: 1, atomRank: 3)
!4574 = !DILocation(line: 2416, column: 32, scope: !4561, atomGroup: 1, atomRank: 2)
!4575 = !DILocation(line: 2417, column: 5, scope: !4570, atomGroup: 2, atomRank: 2)
!4576 = !DILocation(line: 2417, column: 5, scope: !4570, atomGroup: 2, atomRank: 1)
!4577 = !DILocation(line: 0, scope: !4569)
!4578 = !DILocation(line: 2417, column: 65, scope: !4569, atomGroup: 4, atomRank: 2)
!4579 = !DILocation(line: 2417, column: 85, scope: !4569)
!4580 = !DILocation(line: 2417, column: 7, scope: !4570)
!4581 = !DILocation(line: 2418, column: 1, scope: !4561, atomGroup: 5, atomRank: 1)
!4582 = !DISubprogram(name: "Port_StoryCaptureBodyPose", scope: !2, file: !2, line: 2416, type: !4583, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4583 = !DISubroutineType(types: !4584)
!4584 = !{null, !2453, !2453}
!4585 = distinct !DISubprogram(name: "Port_StoryCaptureCinematicPose", scope: !2, file: !2, line: 2424, type: !4562, scopeLine: 2424, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4586, keyInstructions: true)
!4586 = !{!4587, !4588, !4589, !4590}
!4587 = !DILocalVariable(name: "actor", arg: 1, scope: !4585, file: !2, line: 2424, type: !24)
!4588 = !DILocalVariable(name: "bottom", arg: 2, scope: !4585, file: !2, line: 2424, type: !2453)
!4589 = !DILocalVariable(name: "c", scope: !4585, file: !2, line: 2425, type: !95)
!4590 = !DILocalVariable(name: "o", scope: !4591, file: !2, line: 2428, type: !208)
!4591 = distinct !DILexicalBlock(scope: !4592, file: !2, line: 2428, column: 7)
!4592 = distinct !DILexicalBlock(scope: !4585, file: !2, line: 2428, column: 5)
!4593 = !DILocation(line: 0, scope: !4585)
!4594 = !DILocation(line: 2425, column: 32, scope: !4585, atomGroup: 1, atomRank: 3)
!4595 = !DILocation(line: 2425, column: 32, scope: !4585, atomGroup: 1, atomRank: 2)
!4596 = !DILocation(line: 2428, column: 5, scope: !4592, atomGroup: 2, atomRank: 2)
!4597 = !DILocation(line: 2428, column: 5, scope: !4592, atomGroup: 2, atomRank: 1)
!4598 = !DILocation(line: 2428, column: 31, scope: !4591, atomGroup: 3, atomRank: 3)
!4599 = !DILocation(line: 0, scope: !4591)
!4600 = !DILocation(line: 2428, column: 49, scope: !4591)
!4601 = !DILocation(line: 2428, column: 70, scope: !4591)
!4602 = !DILocation(line: 2428, column: 95, scope: !4591)
!4603 = !DILocation(line: 2428, column: 118, scope: !4591)
!4604 = !DILocation(line: 2428, column: 145, scope: !4591)
!4605 = !DILocation(line: 2428, column: 181, scope: !4591)
!4606 = !DILocation(line: 2429, column: 1, scope: !4585, atomGroup: 4, atomRank: 1)
!4607 = !DISubprogram(name: "BtlAnim_JumpToEnd", scope: !2, file: !2, line: 2425, type: !4608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4608 = !DISubroutineType(types: !4609)
!4609 = !{null, !2453}
!4610 = !DISubprogram(name: "BtlObjAnim_SamplePose", scope: !2, file: !2, line: 2425, type: !4608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4611 = !DISubprogram(name: "BtlChar_PoseToObj", scope: !2, file: !2, line: 2426, type: !4612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4612 = !DISubroutineType(types: !4613)
!4613 = !{null, !2453, !24}
!4614 = !DISubprogram(name: "BtlObjPose_CalcMatrices", scope: !2, file: !2, line: 2426, type: !4608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4615 = distinct !DISubprogram(name: "Port_StoryCaptureStillPose", scope: !2, file: !2, line: 2432, type: !79, scopeLine: 2432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4616, keyInstructions: true)
!4616 = !{!4617, !4618, !4619, !4620, !4621}
!4617 = !DILocalVariable(name: "actor", arg: 1, scope: !4615, file: !2, line: 2432, type: !24)
!4618 = !DILocalVariable(name: "settle", arg: 2, scope: !4615, file: !2, line: 2432, type: !24)
!4619 = !DILocalVariable(name: "c", scope: !4615, file: !2, line: 2433, type: !95)
!4620 = !DILocalVariable(name: "anim", scope: !4615, file: !2, line: 2433, type: !24)
!4621 = !DILocalVariable(name: "o", scope: !4622, file: !2, line: 2439, type: !208)
!4622 = distinct !DILexicalBlock(scope: !4615, file: !2, line: 2439, column: 2)
!4623 = !DILocation(line: 0, scope: !4615)
!4624 = !DILocation(line: 2433, column: 32, scope: !4615, atomGroup: 1, atomRank: 3)
!4625 = !DILocation(line: 2433, column: 32, scope: !4615, atomGroup: 1, atomRank: 2)
!4626 = !DILocation(line: 2436, column: 6, scope: !4627, atomGroup: 2, atomRank: 2)
!4627 = distinct !DILexicalBlock(scope: !4615, file: !2, line: 2436, column: 5)
!4628 = !DILocation(line: 2436, column: 5, scope: !4627, atomGroup: 2, atomRank: 1)
!4629 = !DILocation(line: 2436, column: 22, scope: !4615, atomGroup: 4, atomRank: 2)
!4630 = !DILocation(line: 2437, column: 5, scope: !4631, atomGroup: 5, atomRank: 2)
!4631 = distinct !DILexicalBlock(scope: !4615, file: !2, line: 2437, column: 5)
!4632 = !DILocation(line: 2437, column: 11, scope: !4631, atomGroup: 5, atomRank: 1)
!4633 = !DILocation(line: 0, scope: !2346, inlinedAt: !4634)
!4634 = distinct !DILocation(line: 2437, column: 25, scope: !4635)
!4635 = distinct !DILexicalBlock(scope: !4631, file: !2, line: 2437, column: 24)
!4636 = !DILocation(line: 1243, column: 40, scope: !2346, inlinedAt: !4634, atomGroup: 1, atomRank: 3)
!4637 = !DILocation(line: 1243, column: 40, scope: !2346, inlinedAt: !4634, atomGroup: 1, atomRank: 2)
!4638 = !DILocation(line: 1245, column: 13, scope: !2359, inlinedAt: !4634, atomGroup: 2, atomRank: 2)
!4639 = !DILocation(line: 1245, column: 13, scope: !2359, inlinedAt: !4634, atomGroup: 2, atomRank: 1)
!4640 = !DILocation(line: 1247, column: 47, scope: !2362, inlinedAt: !4634)
!4641 = !DILocation(line: 1247, column: 47, scope: !2362, inlinedAt: !4634, atomGroup: 3, atomRank: 2)
!4642 = !DILocation(line: 1247, column: 47, scope: !2362, inlinedAt: !4634, atomGroup: 3, atomRank: 1)
!4643 = !DILocation(line: 1247, column: 66, scope: !2362, inlinedAt: !4634)
!4644 = !DILocation(line: 1249, column: 14, scope: !2364, inlinedAt: !4634)
!4645 = !DILocation(line: 1249, column: 21, scope: !2364, inlinedAt: !4634, atomGroup: 4, atomRank: 1)
!4646 = !DILocation(line: 1250, column: 14, scope: !2364, inlinedAt: !4634)
!4647 = !DILocation(line: 1250, column: 26, scope: !2364, inlinedAt: !4634, atomGroup: 5, atomRank: 1)
!4648 = !DILocation(line: 1251, column: 14, scope: !2364, inlinedAt: !4634)
!4649 = !DILocation(line: 1251, column: 25, scope: !2364, inlinedAt: !4634, atomGroup: 6, atomRank: 1)
!4650 = !DILocation(line: 1252, column: 9, scope: !2364, inlinedAt: !4634)
!4651 = !DILocation(line: 1253, column: 5, scope: !2364, inlinedAt: !4634)
!4652 = !DILocation(line: 2438, column: 12, scope: !4653, atomGroup: 8, atomRank: 1)
!4653 = distinct !DILexicalBlock(scope: !4615, file: !2, line: 2438, column: 5)
!4654 = !DILocation(line: 2438, column: 26, scope: !4653, atomGroup: 9, atomRank: 1)
!4655 = !DILocation(line: 2438, column: 41, scope: !4653)
!4656 = !DILocation(line: 2438, column: 60, scope: !4653, atomGroup: 11, atomRank: 2)
!4657 = !DILocation(line: 2438, column: 12, scope: !4653, atomGroup: 11, atomRank: 1)
!4658 = !DILocation(line: 2439, column: 26, scope: !4622, atomGroup: 13, atomRank: 3)
!4659 = !DILocation(line: 0, scope: !4622)
!4660 = !DILocation(line: 2439, column: 47, scope: !4661, atomGroup: 14, atomRank: 1)
!4661 = distinct !DILexicalBlock(scope: !4622, file: !2, line: 2439, column: 47)
!4662 = !DILocation(line: 2439, column: 26, scope: !4622, atomGroup: 188, atomRank: 3)
!4663 = !DILocation(line: 2439, column: 54, scope: !4661)
!4664 = !DILocation(line: 2439, column: 75, scope: !4622)
!4665 = !DILocation(line: 2439, column: 100, scope: !4622)
!4666 = !DILocation(line: 2439, column: 123, scope: !4622)
!4667 = !DILocation(line: 2439, column: 150, scope: !4622)
!4668 = !DILocation(line: 2440, column: 2, scope: !4615, atomGroup: 15, atomRank: 1)
!4669 = !DILocation(line: 2441, column: 1, scope: !4615, atomGroup: 16, atomRank: 1)
!4670 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !2, file: !2, line: 2433, type: !4671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4671 = !DISubroutineType(types: !4672)
!4672 = !{!34, !225}
!4673 = !DISubprogram(name: "Port_StoryCaptureStillBodyPose", scope: !2, file: !2, line: 2435, type: !4612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4674 = !DILocation(line: 0, scope: !88)
!4675 = !DILocation(line: 2450, column: 12, scope: !4676, atomGroup: 1, atomRank: 1)
!4676 = distinct !DILexicalBlock(scope: !88, file: !2, line: 2450, column: 5)
!4677 = !DILocation(line: 2450, column: 28, scope: !4676, atomGroup: 3, atomRank: 3)
!4678 = !DILocation(line: 2450, column: 28, scope: !4676, atomGroup: 3, atomRank: 2)
!4679 = !DILocation(line: 2450, column: 47, scope: !4676, atomGroup: 4, atomRank: 2)
!4680 = !DILocation(line: 2450, column: 23, scope: !4676, atomGroup: 4, atomRank: 1)
!4681 = !DILocation(line: 2451, column: 4, scope: !88, atomGroup: 6, atomRank: 3)
!4682 = !DILocation(line: 2452, column: 106, scope: !210, atomGroup: 7, atomRank: 2)
!4683 = !DILocation(line: 0, scope: !210)
!4684 = !DILocation(line: 2452, column: 138, scope: !210, atomGroup: 8, atomRank: 2)
!4685 = !DILocation(line: 2452, column: 182, scope: !214, atomGroup: 9, atomRank: 2)
!4686 = !DILocation(line: 2452, column: 182, scope: !214, atomGroup: 9, atomRank: 1)
!4687 = !DILocation(line: 2452, column: 211, scope: !213, atomGroup: 10, atomRank: 3)
!4688 = !DILocation(line: 2452, column: 211, scope: !213, atomGroup: 10, atomRank: 2)
!4689 = !DILocation(line: 0, scope: !213)
!4690 = !DILocation(line: 2452, column: 233, scope: !4691, atomGroup: 11, atomRank: 2)
!4691 = distinct !DILexicalBlock(scope: !213, file: !2, line: 2452, column: 233)
!4692 = !DILocation(line: 2452, column: 233, scope: !4691, atomGroup: 11, atomRank: 1)
!4693 = !DILocation(line: 2452, column: 239, scope: !213)
!4694 = !DILocation(line: 0, scope: !4695)
!4695 = distinct !DILexicalBlock(scope: !88, file: !2, line: 2455, column: 5)
!4696 = !DILocation(line: 2455, column: 13, scope: !4695, atomGroup: 13, atomRank: 1)
!4697 = !DILocation(line: 2455, column: 75, scope: !4698)
!4698 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2455, column: 74)
!4699 = !DILocation(line: 2455, column: 107, scope: !4698)
!4700 = !DILocation(line: 2455, column: 107, scope: !4698, atomGroup: 20, atomRank: 2)
!4701 = !DILocation(line: 2455, column: 107, scope: !4698, atomGroup: 20, atomRank: 1)
!4702 = !DILocation(line: 2455, column: 124, scope: !4698, atomGroup: 22, atomRank: 1)
!4703 = !DILocation(line: 2456, column: 10, scope: !4704)
!4704 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2456, column: 10)
!4705 = !DILocation(line: 2456, column: 18, scope: !4704)
!4706 = !DILocation(line: 2456, column: 18, scope: !4704, atomGroup: 24, atomRank: 2)
!4707 = !DILocation(line: 2456, column: 18, scope: !4704, atomGroup: 24, atomRank: 1)
!4708 = !DILocation(line: 2456, column: 32, scope: !4709)
!4709 = distinct !DILexicalBlock(scope: !4704, file: !2, line: 2456, column: 31)
!4710 = !DILocation(line: 2456, column: 66, scope: !4709)
!4711 = !DILocation(line: 2456, column: 64, scope: !4709)
!4712 = !DILocation(line: 2456, column: 64, scope: !4709, atomGroup: 25, atomRank: 2)
!4713 = !DILocation(line: 2456, column: 64, scope: !4709, atomGroup: 25, atomRank: 1)
!4714 = !DILocation(line: 2456, column: 79, scope: !4709)
!4715 = !DILocation(line: 2457, column: 9, scope: !4716, atomGroup: 26, atomRank: 1)
!4716 = distinct !DILexicalBlock(scope: !88, file: !2, line: 2457, column: 5)
!4717 = !DILocation(line: 2457, column: 15, scope: !4718)
!4718 = distinct !DILexicalBlock(scope: !4716, file: !2, line: 2457, column: 14)
!4719 = !DILocation(line: 2457, column: 47, scope: !4718)
!4720 = !DILocation(line: 2457, column: 47, scope: !4718, atomGroup: 27, atomRank: 2)
!4721 = !DILocation(line: 2457, column: 47, scope: !4718, atomGroup: 27, atomRank: 1)
!4722 = !DILocation(line: 2457, column: 66, scope: !4718)
!4723 = !DILocation(line: 2458, column: 15, scope: !4724)
!4724 = distinct !DILexicalBlock(scope: !4725, file: !2, line: 2458, column: 14)
!4725 = distinct !DILexicalBlock(scope: !88, file: !2, line: 2458, column: 5)
!4726 = !DILocation(line: 2458, column: 47, scope: !4724)
!4727 = !DILocation(line: 2458, column: 47, scope: !4724, atomGroup: 30, atomRank: 2)
!4728 = !DILocation(line: 2458, column: 47, scope: !4724, atomGroup: 30, atomRank: 1)
!4729 = !DILocation(line: 2458, column: 66, scope: !4724)
!4730 = !DILocation(line: 2459, column: 15, scope: !4731)
!4731 = distinct !DILexicalBlock(scope: !4732, file: !2, line: 2459, column: 14)
!4732 = distinct !DILexicalBlock(scope: !88, file: !2, line: 2459, column: 5)
!4733 = !DILocation(line: 2459, column: 47, scope: !4731)
!4734 = !DILocation(line: 2459, column: 47, scope: !4731, atomGroup: 33, atomRank: 2)
!4735 = !DILocation(line: 2459, column: 47, scope: !4731, atomGroup: 33, atomRank: 1)
!4736 = !DILocation(line: 2459, column: 66, scope: !4731)
!4737 = !DILocation(line: 2461, column: 9, scope: !4738, atomGroup: 37, atomRank: 2)
!4738 = distinct !DILexicalBlock(scope: !88, file: !2, line: 2461, column: 5)
!4739 = !DILocation(line: 2461, column: 9, scope: !4738, atomGroup: 37, atomRank: 1)
!4740 = !DILocation(line: 2461, column: 16, scope: !4741)
!4741 = distinct !DILexicalBlock(scope: !4742, file: !2, line: 2461, column: 16)
!4742 = distinct !DILexicalBlock(scope: !4738, file: !2, line: 2461, column: 12)
!4743 = !DILocation(line: 2461, column: 21, scope: !4741)
!4744 = !DILocation(line: 2461, column: 21, scope: !4741, atomGroup: 38, atomRank: 2)
!4745 = !DILocation(line: 2461, column: 21, scope: !4741, atomGroup: 38, atomRank: 1)
!4746 = !DILocation(line: 2461, column: 35, scope: !4747)
!4747 = distinct !DILexicalBlock(scope: !4741, file: !2, line: 2461, column: 34)
!4748 = !DILocation(line: 2461, column: 68, scope: !4747)
!4749 = !DILocation(line: 2461, column: 66, scope: !4747)
!4750 = !DILocation(line: 2461, column: 66, scope: !4747, atomGroup: 39, atomRank: 2)
!4751 = !DILocation(line: 2461, column: 81, scope: !4747)
!4752 = !DILocation(line: 2462, column: 12, scope: !4753, atomGroup: 41, atomRank: 1)
!4753 = distinct !DILexicalBlock(scope: !88, file: !2, line: 2462, column: 5)
!4754 = !DILocation(line: 2462, column: 30, scope: !4753, atomGroup: 43, atomRank: 1)
!4755 = !DILocation(line: 2464, column: 5, scope: !217)
!4756 = !DILocation(line: 2464, column: 27, scope: !217, atomGroup: 46, atomRank: 2)
!4757 = !DILocation(line: 2464, column: 27, scope: !217, atomGroup: 46, atomRank: 1)
!4758 = !DILocation(line: 2465, column: 11, scope: !216, atomGroup: 47, atomRank: 2)
!4759 = !DILocation(line: 0, scope: !216)
!4760 = !DILocation(line: 2467, column: 12, scope: !4761, atomGroup: 48, atomRank: 1)
!4761 = distinct !DILexicalBlock(scope: !216, file: !2, line: 2467, column: 6)
!4762 = !DILocation(line: 2467, column: 22, scope: !4761)
!4763 = !DILocation(line: 2468, column: 3, scope: !216)
!4764 = !DILocation(line: 2469, column: 2, scope: !216)
!4765 = !DILocation(line: 2470, column: 11, scope: !88)
!4766 = !DILocation(line: 2470, column: 7, scope: !88)
!4767 = !DILocation(line: 2470, column: 7, scope: !88, atomGroup: 50, atomRank: 2)
!4768 = !DILocation(line: 2471, column: 1, scope: !88)
!4769 = !DILocation(line: 2471, column: 1, scope: !88, atomGroup: 51, atomRank: 1)
!4770 = !DISubprogram(name: "Port_StoryVisualObjectId", scope: !2, file: !2, line: 2452, type: !79, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4771 = !DISubprogram(name: "BtlObj_Get", scope: !2, file: !2, line: 2452, type: !4772, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4772 = !DISubroutineType(types: !4773)
!4773 = !{!2453, !24}
!4774 = !DISubprogram(name: "BtlObj_SetEyeFrame", scope: !2, file: !2, line: 2448, type: !4775, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4775 = !DISubroutineType(types: !4776)
!4776 = !{null, !2453, !40}
!4777 = !DISubprogram(name: "BtlObj_SetSubState", scope: !2, file: !2, line: 2449, type: !4778, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4778 = !DISubroutineType(types: !4779)
!4779 = !{null, !2453, !22, !22}
!4780 = !DISubprogram(name: "BtlObj_GetMouthMode", scope: !2, file: !2, line: 2449, type: !3170, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4781 = distinct !DISubprogram(name: "Port_StoryNativeMovieActive", scope: !2, file: !2, line: 2475, type: !2444, scopeLine: 2475, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4782, keyInstructions: true)
!4782 = !{!4783, !4784, !4785}
!4783 = !DILocalVariable(name: "actor", arg: 1, scope: !4781, file: !2, line: 2475, type: !24)
!4784 = !DILocalVariable(name: "c", scope: !4781, file: !2, line: 2476, type: !95)
!4785 = !DILocalVariable(name: "a", scope: !4781, file: !2, line: 2476, type: !24)
!4786 = !DILocation(line: 0, scope: !4781)
!4787 = !DILocation(line: 2476, column: 32, scope: !4781, atomGroup: 1, atomRank: 3)
!4788 = !DILocation(line: 2476, column: 32, scope: !4781, atomGroup: 1, atomRank: 2)
!4789 = !DILocation(line: 2476, column: 61, scope: !4790, atomGroup: 2, atomRank: 2)
!4790 = distinct !DILexicalBlock(scope: !4781, file: !2, line: 2476, column: 60)
!4791 = !DILocation(line: 2476, column: 60, scope: !4790, atomGroup: 2, atomRank: 1)
!4792 = !DILocation(line: 2476, column: 74, scope: !4781, atomGroup: 4, atomRank: 2)
!4793 = !DILocation(line: 2477, column: 9, scope: !4781)
!4794 = !DILocation(line: 2477, column: 9, scope: !4781, atomGroup: 6, atomRank: 2)
!4795 = !DILocation(line: 2477, column: 33, scope: !4781, atomGroup: 6, atomRank: 1)
!4796 = !DILocation(line: 2477, column: 35, scope: !4781)
!4797 = !DILocation(line: 2477, column: 35, scope: !4781, atomGroup: 7, atomRank: 2)
!4798 = !DILocation(line: 2477, column: 59, scope: !4781, atomGroup: 7, atomRank: 1)
!4799 = !DILocation(line: 2477, column: 70, scope: !4781, atomGroup: 8, atomRank: 1)
!4800 = !DILocation(line: 2477, column: 59, scope: !4781, atomGroup: 5, atomRank: 2)
!4801 = !DILocation(line: 2477, column: 59, scope: !4781)
!4802 = !DILocation(line: 2478, column: 1, scope: !4781, atomGroup: 9, atomRank: 1)
!4803 = distinct !DISubprogram(name: "Port_StoryAcceptNativeVictim", scope: !2, file: !2, line: 2482, type: !89, scopeLine: 2482, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4804, keyInstructions: true)
!4804 = !{!4805, !4806, !4807}
!4805 = !DILocalVariable(name: "actor", arg: 1, scope: !4803, file: !2, line: 2482, type: !24)
!4806 = !DILocalVariable(name: "slot", arg: 2, scope: !4803, file: !2, line: 2482, type: !24)
!4807 = !DILocalVariable(name: "c", scope: !4803, file: !2, line: 2483, type: !95)
!4808 = !DILocation(line: 0, scope: !4803)
!4809 = !DILocation(line: 2483, column: 32, scope: !4803, atomGroup: 1, atomRank: 3)
!4810 = !DILocation(line: 2483, column: 32, scope: !4803, atomGroup: 1, atomRank: 2)
!4811 = !DILocation(line: 2484, column: 6, scope: !4812, atomGroup: 2, atomRank: 2)
!4812 = distinct !DILexicalBlock(scope: !4803, file: !2, line: 2484, column: 5)
!4813 = !DILocation(line: 2484, column: 7, scope: !4812, atomGroup: 2, atomRank: 1)
!4814 = !DILocation(line: 2487, column: 2, scope: !4803)
!4815 = !DILocation(line: 2487, column: 28, scope: !4803)
!4816 = !DILocation(line: 2488, column: 24, scope: !4803)
!4817 = !DILocation(line: 2488, column: 2, scope: !4803)
!4818 = !DILocation(line: 2489, column: 1, scope: !4803)
!4819 = !DILocation(line: 2489, column: 1, scope: !4803, atomGroup: 6, atomRank: 1)
!4820 = distinct !DISubprogram(name: "Port_StoryCommitGroundedBody", scope: !2, file: !2, line: 2495, type: !4821, scopeLine: 2495, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4823, keyInstructions: true)
!4821 = !DISubroutineType(types: !4822)
!4822 = !{null, !24}
!4823 = !{!4824, !4825}
!4824 = !DILocalVariable(name: "actor", arg: 1, scope: !4820, file: !2, line: 2495, type: !24)
!4825 = !DILocalVariable(name: "c", scope: !4820, file: !2, line: 2496, type: !95)
!4826 = !DILocation(line: 0, scope: !4820)
!4827 = !DILocation(line: 2496, column: 32, scope: !4820, atomGroup: 1, atomRank: 3)
!4828 = !DILocation(line: 2496, column: 32, scope: !4820, atomGroup: 1, atomRank: 2)
!4829 = !DILocation(line: 2498, column: 5, scope: !4830, atomGroup: 2, atomRank: 2)
!4830 = distinct !DILexicalBlock(scope: !4820, file: !2, line: 2498, column: 5)
!4831 = !DILocation(line: 2498, column: 6, scope: !4830, atomGroup: 2, atomRank: 1)
!4832 = !DILocation(line: 2498, column: 8, scope: !4830)
!4833 = !DILocation(line: 2498, column: 8, scope: !4830, atomGroup: 3, atomRank: 2)
!4834 = !DILocation(line: 2498, column: 6, scope: !4830, atomGroup: 3, atomRank: 1)
!4835 = !DILocation(line: 2498, column: 29, scope: !4836)
!4836 = distinct !DILexicalBlock(scope: !4830, file: !2, line: 2498, column: 28)
!4837 = !DILocation(line: 2498, column: 76, scope: !4836)
!4838 = !DILocation(line: 2498, column: 52, scope: !4836)
!4839 = !DILocation(line: 2498, column: 95, scope: !4836)
!4840 = !DILocation(line: 2499, column: 1, scope: !4820, atomGroup: 4, atomRank: 1)
!4841 = distinct !DISubprogram(name: "Port_StorySampleMotionQ8", scope: !2, file: !2, line: 2503, type: !4842, scopeLine: 2503, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4844, keyInstructions: true)
!4842 = !DISubroutineType(types: !4843)
!4843 = !{!24, !24, !24, !24}
!4844 = !{!4845, !4846, !4847, !4848, !4849, !4851}
!4845 = !DILocalVariable(name: "actor", arg: 1, scope: !4841, file: !2, line: 2503, type: !24)
!4846 = !DILocalVariable(name: "motion", arg: 2, scope: !4841, file: !2, line: 2503, type: !24)
!4847 = !DILocalVariable(name: "frameQ8", arg: 3, scope: !4841, file: !2, line: 2503, type: !24)
!4848 = !DILocalVariable(name: "c", scope: !4841, file: !2, line: 2504, type: !95)
!4849 = !DILocalVariable(name: "__r2l78", scope: !4850, file: !2, line: 2513, type: !24)
!4850 = distinct !DILexicalBlock(scope: !4841, file: !2, line: 2513, column: 33)
!4851 = !DILocalVariable(name: "__r2l79", scope: !4850, file: !2, line: 2513, type: !427)
!4852 = !DILocation(line: 0, scope: !4841)
!4853 = !DILocation(line: 2505, column: 53, scope: !4854, atomGroup: 1, atomRank: 1)
!4854 = distinct !DILexicalBlock(scope: !4841, file: !2, line: 2505, column: 46)
!4855 = !DILocation(line: 2506, column: 4, scope: !4841, atomGroup: 4, atomRank: 3)
!4856 = !DILocation(line: 2506, column: 4, scope: !4841, atomGroup: 4, atomRank: 2)
!4857 = !DILocation(line: 2506, column: 27, scope: !4858, atomGroup: 5, atomRank: 2)
!4858 = distinct !DILexicalBlock(scope: !4841, file: !2, line: 2506, column: 26)
!4859 = !DILocation(line: 2506, column: 26, scope: !4858, atomGroup: 5, atomRank: 1)
!4860 = !DILocation(line: 2508, column: 6, scope: !4861)
!4861 = distinct !DILexicalBlock(scope: !4862, file: !2, line: 2508, column: 6)
!4862 = distinct !DILexicalBlock(scope: !4841, file: !2, line: 2507, column: 2)
!4863 = !DILocation(line: 2508, column: 26, scope: !4861, atomGroup: 7, atomRank: 2)
!4864 = !DILocation(line: 2508, column: 26, scope: !4861, atomGroup: 7, atomRank: 1)
!4865 = !DILocation(line: 0, scope: !2346, inlinedAt: !4866)
!4866 = distinct !DILocation(line: 2508, column: 30, scope: !4861)
!4867 = !DILocation(line: 1243, column: 40, scope: !2346, inlinedAt: !4866, atomGroup: 1, atomRank: 3)
!4868 = !DILocation(line: 1243, column: 40, scope: !2346, inlinedAt: !4866, atomGroup: 1, atomRank: 2)
!4869 = !DILocation(line: 1245, column: 13, scope: !2359, inlinedAt: !4866, atomGroup: 2, atomRank: 2)
!4870 = !DILocation(line: 1245, column: 13, scope: !2359, inlinedAt: !4866, atomGroup: 2, atomRank: 1)
!4871 = !DILocation(line: 1247, column: 47, scope: !2362, inlinedAt: !4866)
!4872 = !DILocation(line: 1247, column: 47, scope: !2362, inlinedAt: !4866, atomGroup: 3, atomRank: 2)
!4873 = !DILocation(line: 1247, column: 47, scope: !2362, inlinedAt: !4866, atomGroup: 3, atomRank: 1)
!4874 = !DILocation(line: 1247, column: 66, scope: !2362, inlinedAt: !4866)
!4875 = !DILocation(line: 1249, column: 14, scope: !2364, inlinedAt: !4866)
!4876 = !DILocation(line: 1249, column: 21, scope: !2364, inlinedAt: !4866, atomGroup: 4, atomRank: 1)
!4877 = !DILocation(line: 1250, column: 14, scope: !2364, inlinedAt: !4866)
!4878 = !DILocation(line: 1250, column: 26, scope: !2364, inlinedAt: !4866, atomGroup: 5, atomRank: 1)
!4879 = !DILocation(line: 1251, column: 14, scope: !2364, inlinedAt: !4866)
!4880 = !DILocation(line: 1251, column: 25, scope: !2364, inlinedAt: !4866, atomGroup: 6, atomRank: 1)
!4881 = !DILocation(line: 1252, column: 9, scope: !2364, inlinedAt: !4866)
!4882 = !DILocation(line: 1253, column: 5, scope: !2364, inlinedAt: !4866)
!4883 = !DILocation(line: 2509, column: 6, scope: !4884)
!4884 = distinct !DILexicalBlock(scope: !4862, file: !2, line: 2509, column: 6)
!4885 = !DILocation(line: 2509, column: 22, scope: !4884, atomGroup: 8, atomRank: 2)
!4886 = !DILocation(line: 2509, column: 22, scope: !4884, atomGroup: 8, atomRank: 1)
!4887 = !DILocation(line: 2509, column: 31, scope: !4884)
!4888 = !DILocation(line: 2510, column: 6, scope: !4889)
!4889 = distinct !DILexicalBlock(scope: !4862, file: !2, line: 2510, column: 6)
!4890 = !DILocation(line: 2510, column: 26, scope: !4889, atomGroup: 9, atomRank: 2)
!4891 = !DILocation(line: 2510, column: 26, scope: !4889, atomGroup: 9, atomRank: 1)
!4892 = !DILocation(line: 2510, column: 30, scope: !4889)
!4893 = !DILocation(line: 2512, column: 2, scope: !4841)
!4894 = !DILocation(line: 2512, column: 31, scope: !4841)
!4895 = !DILocation(line: 2512, column: 41, scope: !4841, atomGroup: 10, atomRank: 1)
!4896 = !DILocation(line: 2513, column: 2, scope: !4841)
!4897 = !DILocation(line: 0, scope: !4850)
!4898 = !DILocation(line: 2513, column: 91, scope: !4850, atomGroup: 13, atomRank: 2)
!4899 = !DILocation(line: 2513, column: 111, scope: !4850, atomGroup: 11, atomRank: 2)
!4900 = !DILocation(line: 2513, column: 25, scope: !4841, atomGroup: 11, atomRank: 1)
!4901 = !DILocation(line: 2514, column: 1, scope: !4841, atomGroup: 14, atomRank: 1)
!4902 = !DISubprogram(name: "BtlAnim_Play", scope: !2, file: !2, line: 2507, type: !4903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4903 = !DISubroutineType(types: !4904)
!4904 = !{null, !225, !24, !34}
!4905 = !DISubprogram(name: "Port_StorySampleObjectFrameQ8", scope: !2, file: !2, line: 2504, type: !4906, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4906 = !DISubroutineType(types: !4907)
!4907 = !{!24, !2453, !24}
!4908 = distinct !DISubprogram(name: "Port_StorySampleMotion", scope: !2, file: !2, line: 2515, type: !4842, scopeLine: 2515, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4909, keyInstructions: true)
!4909 = !{!4910, !4911, !4912}
!4910 = !DILocalVariable(name: "actor", arg: 1, scope: !4908, file: !2, line: 2515, type: !24)
!4911 = !DILocalVariable(name: "motion", arg: 2, scope: !4908, file: !2, line: 2515, type: !24)
!4912 = !DILocalVariable(name: "frame", arg: 3, scope: !4908, file: !2, line: 2515, type: !24)
!4913 = !DILocation(line: 0, scope: !4908)
!4914 = !DILocation(line: 2515, column: 110, scope: !4908)
!4915 = !DILocation(line: 2515, column: 67, scope: !4908, atomGroup: 1, atomRank: 2)
!4916 = !DILocation(line: 2515, column: 60, scope: !4908, atomGroup: 1, atomRank: 1)
!4917 = distinct !DISubprogram(name: "Port_StoryCarryArm", scope: !2, file: !2, line: 2520, type: !89, scopeLine: 2520, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4918, keyInstructions: true)
!4918 = !{!4919, !4920, !4921}
!4919 = !DILocalVariable(name: "actor", arg: 1, scope: !4917, file: !2, line: 2520, type: !24)
!4920 = !DILocalVariable(name: "capture", arg: 2, scope: !4917, file: !2, line: 2520, type: !24)
!4921 = !DILocalVariable(name: "c", scope: !4917, file: !2, line: 2520, type: !95)
!4922 = !DILocation(line: 0, scope: !4917)
!4923 = !DILocation(line: 2520, column: 88, scope: !4924, atomGroup: 1, atomRank: 1)
!4924 = distinct !DILexicalBlock(scope: !4917, file: !2, line: 2520, column: 81)
!4925 = !DILocation(line: 2520, column: 109, scope: !4917, atomGroup: 4, atomRank: 3)
!4926 = !DILocation(line: 2520, column: 109, scope: !4917, atomGroup: 4, atomRank: 2)
!4927 = !DILocation(line: 2520, column: 131, scope: !4928, atomGroup: 5, atomRank: 2)
!4928 = distinct !DILexicalBlock(scope: !4917, file: !2, line: 2520, column: 131)
!4929 = !DILocation(line: 2520, column: 131, scope: !4928, atomGroup: 5, atomRank: 1)
!4930 = !DILocation(line: 2522, column: 5, scope: !4931, atomGroup: 6, atomRank: 2)
!4931 = distinct !DILexicalBlock(scope: !4932, file: !2, line: 2522, column: 5)
!4932 = distinct !DILexicalBlock(scope: !4928, file: !2, line: 2520, column: 133)
!4933 = !DILocation(line: 2522, scope: !4931)
!4934 = !DILocation(line: 2522, column: 5, scope: !4931, atomGroup: 6, atomRank: 1)
!4935 = !DILocation(line: 2522, column: 13, scope: !4931)
!4936 = !DILocation(line: 2522, column: 63, scope: !4931)
!4937 = !DILocation(line: 2522, column: 107, scope: !4917, atomGroup: 7, atomRank: 1)
!4938 = !DISubprogram(name: "Port_StoryCaptureCarryArm", scope: !2, file: !2, line: 2521, type: !4608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4939 = !DISubprogram(name: "Port_StoryApplyCarryArm", scope: !2, file: !2, line: 2521, type: !4608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4940 = distinct !DISubprogram(name: "Port_StoryLoopMotion", scope: !2, file: !2, line: 2526, type: !4842, scopeLine: 2526, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4941, keyInstructions: true)
!4941 = !{!4942, !4943, !4944, !4945, !4946}
!4942 = !DILocalVariable(name: "actor", arg: 1, scope: !4940, file: !2, line: 2526, type: !24)
!4943 = !DILocalVariable(name: "motion", arg: 2, scope: !4940, file: !2, line: 2526, type: !24)
!4944 = !DILocalVariable(name: "tick", arg: 3, scope: !4940, file: !2, line: 2526, type: !24)
!4945 = !DILocalVariable(name: "c", scope: !4940, file: !2, line: 2526, type: !95)
!4946 = !DILocalVariable(name: "len", scope: !4940, file: !2, line: 2526, type: !34)
!4947 = !DILocation(line: 0, scope: !4940)
!4948 = !DILocation(line: 2527, column: 12, scope: !4949, atomGroup: 1, atomRank: 1)
!4949 = distinct !DILexicalBlock(scope: !4940, file: !2, line: 2527, column: 5)
!4950 = !DILocation(line: 0, scope: !4908, inlinedAt: !4951)
!4951 = distinct !DILocation(line: 2527, column: 34, scope: !4949)
!4952 = !DILocation(line: 2515, column: 67, scope: !4908, inlinedAt: !4951, atomGroup: 1, atomRank: 2)
!4953 = !DILocation(line: 2527, column: 34, scope: !4949, atomGroup: 4, atomRank: 2)
!4954 = !DILocation(line: 2527, column: 31, scope: !4949, atomGroup: 4, atomRank: 1)
!4955 = !DILocation(line: 2527, column: 84, scope: !4940, atomGroup: 6, atomRank: 3)
!4956 = !DILocation(line: 2527, column: 107, scope: !4940, atomGroup: 7, atomRank: 2)
!4957 = !DILocation(line: 2528, column: 10, scope: !4958, atomGroup: 8, atomRank: 2)
!4958 = distinct !DILexicalBlock(scope: !4940, file: !2, line: 2528, column: 5)
!4959 = !DILocation(line: 2528, column: 25, scope: !4958, atomGroup: 8, atomRank: 1)
!4960 = !DILocation(line: 2528, column: 103, scope: !4940)
!4961 = !DILocation(line: 2528, column: 102, scope: !4940)
!4962 = !DILocation(line: 0, scope: !4908, inlinedAt: !4963)
!4963 = distinct !DILocation(line: 2528, column: 62, scope: !4940)
!4964 = !DILocation(line: 2515, column: 110, scope: !4908, inlinedAt: !4963)
!4965 = !DILocation(line: 2515, column: 67, scope: !4908, inlinedAt: !4963, atomGroup: 1, atomRank: 2)
!4966 = !DILocation(line: 2528, column: 55, scope: !4940, atomGroup: 11, atomRank: 1)
!4967 = !DILocation(line: 2528, column: 113, scope: !4940, atomGroup: 12, atomRank: 1)
!4968 = !DISubprogram(name: "BtlAnim_GetLength", scope: !2, file: !2, line: 2526, type: !4671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4969 = distinct !DISubprogram(name: "Port_StoryImpactSound", scope: !2, file: !2, line: 2529, type: !89, scopeLine: 2529, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4970, keyInstructions: true)
!4970 = !{!4971, !4972, !4973}
!4971 = !DILocalVariable(name: "actor", arg: 1, scope: !4969, file: !2, line: 2529, type: !24)
!4972 = !DILocalVariable(name: "sound", arg: 2, scope: !4969, file: !2, line: 2529, type: !24)
!4973 = !DILocalVariable(name: "c", scope: !4969, file: !2, line: 2529, type: !95)
!4974 = !DILocation(line: 0, scope: !4969)
!4975 = !DILocation(line: 2530, column: 12, scope: !4976, atomGroup: 1, atomRank: 1)
!4976 = distinct !DILexicalBlock(scope: !4969, file: !2, line: 2530, column: 5)
!4977 = !DILocation(line: 2530, column: 33, scope: !4969, atomGroup: 4, atomRank: 3)
!4978 = !DILocation(line: 2530, column: 33, scope: !4969, atomGroup: 4, atomRank: 2)
!4979 = !DILocation(line: 2530, column: 55, scope: !4980, atomGroup: 5, atomRank: 2)
!4980 = distinct !DILexicalBlock(scope: !4969, file: !2, line: 2530, column: 55)
!4981 = !DILocation(line: 2530, column: 55, scope: !4980, atomGroup: 5, atomRank: 1)
!4982 = !DILocation(line: 2530, column: 57, scope: !4980)
!4983 = !DILocation(line: 2530, column: 91, scope: !4969, atomGroup: 6, atomRank: 1)
!4984 = !DISubprogram(name: "BtlCharSnd_PlayCommonFar", scope: !2, file: !2, line: 2529, type: !4985, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4985 = !DISubroutineType(types: !4986)
!4986 = !{null, !225, !24}
!4987 = distinct !DISubprogram(name: "Port_StoryObjectJawQ12", scope: !2, file: !2, line: 2535, type: !4988, scopeLine: 2535, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !4990, keyInstructions: true)
!4988 = !DISubroutineType(types: !4989)
!4989 = !{!24, !2453}
!4990 = !{!4991, !4992, !4993, !4994}
!4991 = !DILocalVariable(name: "raw", arg: 1, scope: !4987, file: !2, line: 2535, type: !2453)
!4992 = !DILocalVariable(name: "a", scope: !4987, file: !2, line: 2536, type: !24)
!4993 = !DILocalVariable(name: "n", scope: !4987, file: !2, line: 2536, type: !24)
!4994 = !DILocalVariable(name: "c", scope: !4995, file: !2, line: 2539, type: !95)
!4995 = distinct !DILexicalBlock(scope: !4996, file: !2, line: 2539, column: 18)
!4996 = distinct !DILexicalBlock(scope: !4987, file: !2, line: 2539, column: 2)
!4997 = !DILocation(line: 0, scope: !4987)
!4998 = !DILocation(line: 2537, column: 6, scope: !4999, atomGroup: 1, atomRank: 2)
!4999 = distinct !DILexicalBlock(scope: !4987, file: !2, line: 2537, column: 5)
!5000 = !DILocation(line: 2537, column: 9, scope: !4999, atomGroup: 1, atomRank: 1)
!5001 = !DILocation(line: 2537, column: 12, scope: !4999)
!5002 = !DILocation(line: 2537, column: 12, scope: !4999, atomGroup: 2, atomRank: 2)
!5003 = !DILocation(line: 2537, column: 9, scope: !4999, atomGroup: 2, atomRank: 1)
!5004 = !DILocation(line: 2538, column: 4, scope: !4987, atomGroup: 4, atomRank: 2)
!5005 = !DILocation(line: 2538, column: 27, scope: !5006, atomGroup: 5, atomRank: 1)
!5006 = distinct !DILexicalBlock(scope: !4987, file: !2, line: 2538, column: 26)
!5007 = !DILocation(line: 2539, column: 11, scope: !4996, atomGroup: 196, atomRank: 1)
!5008 = !DILocation(line: 2539, column: 2, scope: !4987, atomGroup: 197, atomRank: 1)
!5009 = !DILocation(line: 2539, column: 49, scope: !4995, atomGroup: 10, atomRank: 3)
!5010 = !DILocation(line: 2539, column: 49, scope: !4995, atomGroup: 10, atomRank: 2)
!5011 = !DILocation(line: 0, scope: !4995)
!5012 = !DILocation(line: 2539, column: 67, scope: !5013, atomGroup: 11, atomRank: 2)
!5013 = distinct !DILexicalBlock(scope: !4995, file: !2, line: 2539, column: 67)
!5014 = !DILocation(line: 2539, column: 68, scope: !5013, atomGroup: 11, atomRank: 1)
!5015 = !DILocation(line: 2539, column: 70, scope: !5013)
!5016 = !DILocation(line: 2539, column: 87, scope: !5013, atomGroup: 12, atomRank: 2)
!5017 = !DILocation(line: 2539, column: 68, scope: !5013, atomGroup: 12, atomRank: 1)
!5018 = !DILocation(line: 2539, column: 100, scope: !5013, atomGroup: 13, atomRank: 2)
!5019 = !DILocation(line: 2539, column: 15, scope: !4996, atomGroup: 14, atomRank: 2)
!5020 = !DILocation(line: 2539, column: 11, scope: !4996, atomGroup: 8, atomRank: 1)
!5021 = !DILocation(line: 2539, column: 2, scope: !4987, atomGroup: 9, atomRank: 1)
!5022 = distinct !{!5022, !5023, !5024}
!5023 = !DILocation(line: 2539, column: 2, scope: !4987)
!5024 = !DILocation(line: 2539, column: 120, scope: !4987)
!5025 = !DILocation(line: 2541, column: 1, scope: !4987, atomGroup: 17, atomRank: 1)
!5026 = !DISubprogram(name: "Port_StoryJawQ12", scope: !2, file: !2, line: 2536, type: !2444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5027 = distinct !DISubprogram(name: "Port_StorySbcContact", scope: !2, file: !2, line: 2545, type: !79, scopeLine: 2545, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !5028, keyInstructions: true)
!5028 = !{!5029, !5030, !5031}
!5029 = !DILocalVariable(name: "actor", arg: 1, scope: !5027, file: !2, line: 2545, type: !24)
!5030 = !DILocalVariable(name: "frame", arg: 2, scope: !5027, file: !2, line: 2545, type: !24)
!5031 = !DILocalVariable(name: "c", scope: !5027, file: !2, line: 2546, type: !95)
!5032 = !DILocation(line: 0, scope: !5027)
!5033 = !DILocation(line: 2546, column: 32, scope: !5027, atomGroup: 1, atomRank: 3)
!5034 = !DILocation(line: 2546, column: 32, scope: !5027, atomGroup: 1, atomRank: 2)
!5035 = !DILocation(line: 2547, column: 9, scope: !5027, atomGroup: 3, atomRank: 2)
!5036 = !DILocation(line: 2547, column: 10, scope: !5027, atomGroup: 3, atomRank: 1)
!5037 = !DILocation(line: 2547, column: 12, scope: !5027)
!5038 = !DILocation(line: 2547, column: 28, scope: !5027, atomGroup: 4, atomRank: 2)
!5039 = !DILocation(line: 2547, column: 33, scope: !5027, atomGroup: 4, atomRank: 1)
!5040 = !DILocation(line: 2547, column: 35, scope: !5027)
!5041 = !DILocation(line: 2547, column: 56, scope: !5027)
!5042 = !DILocation(line: 2547, column: 54, scope: !5027)
!5043 = !DILocation(line: 2547, column: 33, scope: !5027, atomGroup: 5, atomRank: 2)
!5044 = !DILocation(line: 2547, column: 2, scope: !5027, atomGroup: 5, atomRank: 1)
!5045 = distinct !DISubprogram(name: "Port_StoryResetSceneOffset", scope: !2, file: !2, line: 2555, type: !4821, scopeLine: 2555, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !5046, keyInstructions: true)
!5046 = !{!5047, !5048, !5049}
!5047 = !DILocalVariable(name: "actor", arg: 1, scope: !5045, file: !2, line: 2555, type: !24)
!5048 = !DILocalVariable(name: "c", scope: !5045, file: !2, line: 2556, type: !95)
!5049 = !DILocalVariable(name: "offset", scope: !5050, file: !2, line: 2556, type: !28)
!5050 = distinct !DILexicalBlock(scope: !5051, file: !2, line: 2556, column: 56)
!5051 = distinct !DILexicalBlock(scope: !5045, file: !2, line: 2556, column: 54)
!5052 = !DILocation(line: 0, scope: !5045)
!5053 = !DILocation(line: 2556, column: 32, scope: !5045, atomGroup: 1, atomRank: 3)
!5054 = !DILocation(line: 2556, column: 32, scope: !5045, atomGroup: 1, atomRank: 2)
!5055 = !DILocation(line: 2556, column: 54, scope: !5051, atomGroup: 2, atomRank: 2)
!5056 = !DILocation(line: 2556, column: 54, scope: !5051, atomGroup: 2, atomRank: 1)
!5057 = !DILocation(line: 2556, column: 116, scope: !5050)
!5058 = !DILocation(line: 0, scope: !5050)
!5059 = !DILocation(line: 2557, column: 40, scope: !5050)
!5060 = !DILocation(line: 2557, column: 41, scope: !5050, atomGroup: 7, atomRank: 1)
!5061 = !DILocation(line: 2557, column: 30, scope: !5050)
!5062 = !DILocation(line: 2557, column: 31, scope: !5050, atomGroup: 6, atomRank: 1)
!5063 = !DILocation(line: 2557, column: 20, scope: !5050)
!5064 = !DILocation(line: 2557, column: 21, scope: !5050, atomGroup: 5, atomRank: 1)
!5065 = !DILocation(line: 2557, column: 11, scope: !5050, atomGroup: 4, atomRank: 1)
!5066 = !DILocation(line: 2557, column: 44, scope: !5050)
!5067 = !DILocation(line: 2558, column: 1, scope: !5045, atomGroup: 8, atomRank: 1)
!5068 = distinct !DISubprogram(name: "Port_TeamShotPlace", scope: !2, file: !2, line: 2560, type: !5069, scopeLine: 2560, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !5071, keyInstructions: true)
!5069 = !DISubroutineType(types: !5070)
!5070 = !{null, !24, !771, !771}
!5071 = !{!5072, !5073, !5074, !5075, !5076, !5079, !5081, !5082, !5083}
!5072 = !DILocalVariable(name: "actor", arg: 1, scope: !5068, file: !2, line: 2560, type: !24)
!5073 = !DILocalVariable(name: "pos", arg: 2, scope: !5068, file: !2, line: 2560, type: !771)
!5074 = !DILocalVariable(name: "rot", arg: 3, scope: !5068, file: !2, line: 2560, type: !771)
!5075 = !DILocalVariable(name: "chr", scope: !5068, file: !2, line: 2564, type: !95)
!5076 = !DILocalVariable(name: "offset", scope: !5077, file: !2, line: 2566, type: !28)
!5077 = distinct !DILexicalBlock(scope: !5078, file: !2, line: 2565, column: 19)
!5078 = distinct !DILexicalBlock(scope: !5068, file: !2, line: 2565, column: 9)
!5079 = !DILocalVariable(name: "__r2l80", scope: !5080, file: !2, line: 2568, type: !22)
!5080 = distinct !DILexicalBlock(scope: !5077, file: !2, line: 2568, column: 10)
!5081 = !DILocalVariable(name: "__r2l81", scope: !5080, file: !2, line: 2568, type: !771)
!5082 = !DILocalVariable(name: "__r2l82", scope: !5080, file: !2, line: 2568, type: !771)
!5083 = !DILocalVariable(name: "__r2l83", scope: !5080, file: !2, line: 2568, type: !95)
!5084 = !DILocation(line: 0, scope: !5068)
!5085 = !DILocation(line: 2564, column: 40, scope: !5068, atomGroup: 1, atomRank: 3)
!5086 = !DILocation(line: 2564, column: 40, scope: !5068, atomGroup: 1, atomRank: 2)
!5087 = !DILocation(line: 2565, column: 13, scope: !5078, atomGroup: 2, atomRank: 2)
!5088 = !DILocation(line: 2565, column: 13, scope: !5078, atomGroup: 2, atomRank: 1)
!5089 = !DILocation(line: 2566, column: 74, scope: !5077)
!5090 = !DILocation(line: 0, scope: !5077)
!5091 = !DILocation(line: 2567, column: 53, scope: !5077)
!5092 = !DILocation(line: 2567, column: 55, scope: !5077, atomGroup: 7, atomRank: 1)
!5093 = !DILocation(line: 2567, column: 41, scope: !5077)
!5094 = !DILocation(line: 2567, column: 43, scope: !5077, atomGroup: 6, atomRank: 1)
!5095 = !DILocation(line: 2567, column: 29, scope: !5077)
!5096 = !DILocation(line: 2567, column: 31, scope: !5077, atomGroup: 5, atomRank: 1)
!5097 = !DILocation(line: 2567, column: 19, scope: !5077, atomGroup: 4, atomRank: 1)
!5098 = !DILocation(line: 2568, column: 35, scope: !5080, atomGroup: 8, atomRank: 2)
!5099 = !DILocation(line: 0, scope: !5080)
!5100 = !DILocation(line: 2568, column: 155, scope: !5080)
!5101 = !DILocation(line: 2569, column: 9, scope: !5077)
!5102 = !DILocation(line: 2570, column: 5, scope: !5077)
!5103 = !DILocation(line: 2571, column: 1, scope: !5068, atomGroup: 12, atomRank: 1)
!5104 = distinct !DISubprogram(name: "Port_StoryCommitSampledRoot", scope: !2, file: !2, line: 2572, type: !4821, scopeLine: 2572, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !5105, keyInstructions: true)
!5105 = !{!5106, !5107}
!5106 = !DILocalVariable(name: "actor", arg: 1, scope: !5104, file: !2, line: 2572, type: !24)
!5107 = !DILocalVariable(name: "c", scope: !5104, file: !2, line: 2573, type: !95)
!5108 = !DILocation(line: 0, scope: !5104)
!5109 = !DILocation(line: 2573, column: 32, scope: !5104, atomGroup: 1, atomRank: 3)
!5110 = !DILocation(line: 2573, column: 32, scope: !5104, atomGroup: 1, atomRank: 2)
!5111 = !DILocation(line: 2574, column: 5, scope: !5112, atomGroup: 2, atomRank: 2)
!5112 = distinct !DILexicalBlock(scope: !5104, file: !2, line: 2574, column: 5)
!5113 = !DILocation(line: 2574, column: 5, scope: !5112, atomGroup: 2, atomRank: 1)
!5114 = !DILocation(line: 2574, column: 8, scope: !5115)
!5115 = distinct !DILexicalBlock(scope: !5112, file: !2, line: 2574, column: 7)
!5116 = !DILocation(line: 2574, column: 55, scope: !5115)
!5117 = !DILocation(line: 2574, column: 31, scope: !5115)
!5118 = !DILocation(line: 2574, column: 74, scope: !5115)
!5119 = !DILocation(line: 2575, column: 1, scope: !5104, atomGroup: 3, atomRank: 1)
!5120 = distinct !DISubprogram(name: "Port_StorySampleOwnMotionQ8", scope: !2, file: !2, line: 2582, type: !4842, scopeLine: 2582, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !5121, keyInstructions: true)
!5121 = !{!5122, !5123, !5124, !5125, !5126, !5127}
!5122 = !DILocalVariable(name: "actor", arg: 1, scope: !5120, file: !2, line: 2582, type: !24)
!5123 = !DILocalVariable(name: "motion", arg: 2, scope: !5120, file: !2, line: 2582, type: !24)
!5124 = !DILocalVariable(name: "frameQ8", arg: 3, scope: !5120, file: !2, line: 2582, type: !24)
!5125 = !DILocalVariable(name: "c", scope: !5120, file: !2, line: 2583, type: !95)
!5126 = !DILocalVariable(name: "changed", scope: !5120, file: !2, line: 2583, type: !24)
!5127 = !DILocalVariable(name: "o", scope: !5120, file: !2, line: 2583, type: !208)
!5128 = !DILocation(line: 0, scope: !5120)
!5129 = !DILocation(line: 2583, column: 32, scope: !5120, atomGroup: 1, atomRank: 3)
!5130 = !DILocation(line: 2583, column: 32, scope: !5120, atomGroup: 1, atomRank: 2)
!5131 = !DILocation(line: 2586, column: 6, scope: !5132, atomGroup: 2, atomRank: 2)
!5132 = distinct !DILexicalBlock(scope: !5120, file: !2, line: 2586, column: 5)
!5133 = !DILocation(line: 2586, column: 5, scope: !5132, atomGroup: 2, atomRank: 1)
!5134 = !DILocation(line: 2586, column: 25, scope: !5120)
!5135 = !DILocation(line: 2586, column: 41, scope: !5120, atomGroup: 4, atomRank: 3)
!5136 = !DILocation(line: 2587, column: 2, scope: !5120)
!5137 = !DILocation(line: 2587, column: 51, scope: !5120, atomGroup: 5, atomRank: 3)
!5138 = !DILocation(line: 2588, column: 5, scope: !5139, atomGroup: 6, atomRank: 1)
!5139 = distinct !DILexicalBlock(scope: !5120, file: !2, line: 2588, column: 5)
!5140 = !DILocation(line: 2588, column: 13, scope: !5139)
!5141 = !DILocation(line: 2589, column: 9, scope: !5120, atomGroup: 7, atomRank: 2)
!5142 = !DILocation(line: 2589, column: 2, scope: !5120, atomGroup: 7, atomRank: 1)
!5143 = !DILocation(line: 2590, column: 1, scope: !5120, atomGroup: 8, atomRank: 1)
!5144 = !DISubprogram(name: "BtlObjAnim_Play", scope: !2, file: !2, line: 2584, type: !5145, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5145 = !DISubroutineType(types: !5146)
!5146 = !{null, !2453, !24, !24, !24}
!5147 = distinct !DISubprogram(name: "Port_StoryHurtVoice", scope: !2, file: !2, line: 2594, type: !4821, scopeLine: 2594, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !5148, keyInstructions: true)
!5148 = !{!5149, !5150}
!5149 = !DILocalVariable(name: "actor", arg: 1, scope: !5147, file: !2, line: 2594, type: !24)
!5150 = !DILocalVariable(name: "ent", scope: !5147, file: !2, line: 2598, type: !5151)
!5151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5152, size: 32)
!5152 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StoryVoiceEntry", scope: !5147, file: !2, line: 2595, size: 64, elements: !5153)
!5153 = !{!5154, !5155, !5156}
!5154 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !5152, file: !2, line: 2595, baseType: !321, size: 16)
!5155 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !5152, file: !2, line: 2595, baseType: !321, size: 16, offset: 16)
!5156 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !5152, file: !2, line: 2595, baseType: !38, size: 32, offset: 32)
!5157 = !DILocation(line: 0, scope: !5147)
!5158 = !DILocation(line: 2598, column: 49, scope: !5147, atomGroup: 1, atomRank: 3)
!5159 = !DILocation(line: 2598, column: 49, scope: !5147, atomGroup: 1, atomRank: 2)
!5160 = !DILocation(line: 2599, column: 8, scope: !5161)
!5161 = distinct !DILexicalBlock(scope: !5147, file: !2, line: 2599, column: 8)
!5162 = !DILocation(line: 2599, column: 8, scope: !5161, atomGroup: 2, atomRank: 2)
!5163 = !DILocation(line: 2599, column: 27, scope: !5161, atomGroup: 2, atomRank: 1)
!5164 = !DILocation(line: 2599, column: 42, scope: !5161)
!5165 = !DILocation(line: 2599, column: 47, scope: !5161, atomGroup: 4, atomRank: 2)
!5166 = !DILocation(line: 2599, column: 34, scope: !5161, atomGroup: 4, atomRank: 1)
!5167 = !DILocation(line: 2599, column: 75, scope: !5161)
!5168 = !DILocation(line: 2599, column: 70, scope: !5161)
!5169 = !DILocation(line: 2599, column: 50, scope: !5161)
!5170 = !DILocation(line: 2600, column: 1, scope: !5147, atomGroup: 5, atomRank: 1)
!5171 = !DISubprogram(name: "BtlChar_GetVoiceEntry", scope: !2, file: !2, line: 2596, type: !5172, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5172 = !DISubroutineType(types: !5173)
!5173 = !{!5174, !24}
!5174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5152, size: 64)
!5175 = !DISubprogram(name: "Port_StoryVoiceHurt", scope: !2, file: !2, line: 2597, type: !2444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5176 = distinct !DISubprogram(name: "Port_StoryDiscPalette", scope: !2, file: !2, line: 2604, type: !2444, scopeLine: 2604, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !5177, keyInstructions: true)
!5177 = !{!5178, !5179, !5180}
!5178 = !DILocalVariable(name: "actor", arg: 1, scope: !5176, file: !2, line: 2604, type: !24)
!5179 = !DILocalVariable(name: "c", scope: !5176, file: !2, line: 2604, type: !95)
!5180 = !DILocalVariable(name: "kind", scope: !5176, file: !2, line: 2604, type: !24)
!5181 = !DILocation(line: 0, scope: !5176)
!5182 = !DILocation(line: 2604, column: 105, scope: !5176, atomGroup: 1, atomRank: 3)
!5183 = !DILocation(line: 2604, column: 105, scope: !5176, atomGroup: 1, atomRank: 2)
!5184 = !DILocation(line: 2604, column: 133, scope: !5176, atomGroup: 3, atomRank: 2)
!5185 = !DILocation(line: 2604, column: 133, scope: !5176, atomGroup: 3, atomRank: 1)
!5186 = !DILocation(line: 2604, column: 135, scope: !5176)
!5187 = !DILocation(line: 2604, column: 166, scope: !5176, atomGroup: 5, atomRank: 1)
!5188 = !DILocation(line: 2604, column: 166, scope: !5176, atomGroup: 7, atomRank: 2)
!5189 = !DILocation(line: 2604, column: 159, scope: !5176, atomGroup: 7, atomRank: 1)
!5190 = !DISubprogram(name: "BtlKiBlast_GetUnk3", scope: !2, file: !2, line: 2604, type: !4988, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5191 = !DISubprogram(name: "Port_StoryAiAudit", scope: !2, file: !2, line: 2344, type: !5192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5192 = !DISubroutineType(types: !5193)
!5193 = !{null, !24, !24, !24}
!5194 = !DISubprogram(name: "Port_AssistHolding", scope: !2, file: !2, line: 2341, type: !2444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5195 = !DISubprogram(name: "__acrt_iob_func", scope: !249, file: !249, line: 80, type: !5196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5196 = !DISubroutineType(types: !5197)
!5197 = !{!247, !40}
!5198 = !DISubprogram(name: "fprintf", scope: !249, file: !249, line: 561, type: !5199, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5199 = !DISubroutineType(types: !5200)
!5200 = !{!24, !5201, !5202, null}
!5201 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !247)
!5202 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !3165)
